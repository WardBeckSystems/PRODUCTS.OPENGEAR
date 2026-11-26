	.module CAN.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
_CAN_FRAME_ID_LOW::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e CAN_FRAME_ID_LOW _CAN_FRAME_ID_LOW i
_CAN_FRAME_ID_HIGH::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e CAN_FRAME_ID_HIGH _CAN_FRAME_ID_HIGH i
_receptions::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e receptions _receptions c
_allow_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e allow_tx _allow_tx c
_command_response::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e command_response _command_response c
_initial_start::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e initial_start _initial_start c
_time_elasped::
	.blkb 4
	.area idata
	.word 8000,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e time_elasped _time_elasped l
_timer_constant::
	.blkb 4
	.area idata
	.word 8000,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e timer_constant _timer_constant l
_message_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e message_index _message_index c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e parameter_change _parameter_change c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e parameter_refresh _parameter_refresh c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
_MenuName_Message::
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,10
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'C,'a
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'r,'d
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 32,'I
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'n,'f
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'o,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e MenuName_Message _MenuName_Message A[14:14]c
_MenuName1_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,14
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'C,'a
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'r,'d
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 32,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'t
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 't,'i
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'n,'g
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 's,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e MenuName1_Message _MenuName1_Message A[18:18]c
_MenuName0_Message::
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 1,12
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'C,'a
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'r,'d
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 32,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 't,'a
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 't,'u
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 's,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e MenuName0_Message _MenuName0_Message A[16:16]c
_Menu1OID_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,4
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 3,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 3,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 3,3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 3,4
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e Menu1OID_Message _Menu1OID_Message A[12:12]c
_Menu0OID_Message::
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,4
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 1,5
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 1,6
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 1,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 1,8
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e Menu0OID_Message _Menu0OID_Message A[12:12]c
_MenuSet_Message::
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'S,'t
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'a,'t
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'u,'s
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e MenuSet_Message _MenuSet_Message A[11:11]c
_MenuSet1_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,8
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'C,'o
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'n,'t
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'r,'o
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e MenuSet1_Message _MenuSet1_Message A[12:12]c
_ParamOIDS_Message::
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,10
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 2,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 2,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 3,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 3,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 3,3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 3,4
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 1,5
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 1,6
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 1,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 1,8
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[24:24]c
_ParamProductName_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 5,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'D,54
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 50,48
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 49,'A
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e ParamProductName_Message _ParamProductName_Message A[11:11]c
_ParamManuName_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 6,18
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'W,'a
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'r,'d
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 45,'B
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'k,32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'S,'y
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 's,'t
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'m
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 's,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e ParamManuName_Message _ParamManuName_Message A[22:22]c
_ParamBoardRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 7,6
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'I,'s
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 's,46
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e ParamBoardRev_Message _ParamBoardRev_Message A[10:10]c
_ParamSoftwareRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 8,5
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 49,46
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 48,48
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e ParamSoftwareRev_Message _ParamSoftwareRev_Message A[9:9]c
_ParameterProduct_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 5,17
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 1,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 8,'P
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'r,'o
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'd,'u
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'c,'t
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e ParameterProduct_Message _ParameterProduct_Message A[21:21]c
_ParameterManu_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 6,21
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 1,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 13,'M
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'a,'n
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'u,'f
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'a,'c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 't,'u
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'r,'e
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'r,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e ParameterManu_Message _ParameterManu_Message A[26:26]c
_ParameterBoard_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 7,20
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 1,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 10,'B
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'o,'a
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'r,'d
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 32,'R
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'v
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e ParameterBoard_Message _ParameterBoard_Message A[23:23]c
_ParameterSoftware_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 8,22
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 1,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 13,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'o,'f
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 't,'w
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'a,'r
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'e,32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'R,'e
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'v,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e ParameterSoftware_Message _ParameterSoftware_Message A[26:26]c
_Parameter1_Message::
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 1,34
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 2,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 5,'A
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'E,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 2,20
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 2,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,8
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'N,'o
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 32,'L
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'o,'c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'k,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 5,'L
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'o,'c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'k,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e Parameter1_Message _Parameter1_Message A[38:38]c
_Parameter2_Message::
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 2,34
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 2,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 5,'A
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'E,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 2,20
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 2,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,8
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'N,'o
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 32,'L
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'o,'c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'k,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 5,'L
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'o,'c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'k,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e Parameter2_Message _Parameter2_Message A[38:38]c
_Parameter3_Message::
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 1,54
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 2,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 12,'A
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'E,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 49,32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'O,'u
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 't,'p
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'u,'t
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 33,4
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 5,'A
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'E,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 5,'A
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'E,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 5,'R
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'f
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 5,'R
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'f
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e Parameter3_Message _Parameter3_Message A[58:58]c
_Parameter4_Message::
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 2,54
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 2,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 12,'A
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'E,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 50,32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'O,'u
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 't,'p
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'u,'t
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 33,4
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 5,'A
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'E,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 5,'A
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'E,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 5,'R
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'f
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 5,'R
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'f
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e Parameter4_Message _Parameter4_Message A[58:58]c
_Parameter5_Message::
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 3,37
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 2,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 4,'E
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'Q,49
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 24,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 9,'D
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'i,'s
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'a,'b
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'l,'e
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'd,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 8,'E
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'n,'a
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'b,'l
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'d
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbsym e Parameter5_Message _Parameter5_Message A[41:41]c
_Parameter6_Message::
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 4,37
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 2,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 4,'E
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'Q,50
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 24,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 9,'D
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'i,'s
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'a,'b
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'l,'e
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'd,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 8,'E
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'n,'a
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'b,'l
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'d
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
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
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
	.dbfunc e can_rx_isr _can_rx_isr fV
	.even
_can_rx_isr::
	xcall push_lset
	.dbline -1
	.dbline 202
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
; //char ParamManuName_Message[] = {0x00, 0x01, 0x06, 18, chw, chw, chw, DOT, chw, cha, chr, chd, DASH, 
; //	 						   chb, che, chc, chk, DOT, chc, cho, chm, NULL};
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
	.dbline 203
;  if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
	lds R24,225
	andi R24,64
	cpi R24,64
	brne L4
X0:
	.dbline 203
	.dbline 204
;  	CANPAGE = (0x0E << 4);		// select MOb14
	ldi R24,224
	sts 237,R24
	.dbline 205
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 206
; 	CANRX(14);
	ldi R16,14
	xcall _CANRX
	.dbline 207
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 208
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 209
; 	}
	xjmp L5
L4:
	.dbline 210
;  else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
	lds R24,225
	andi R24,32
	cpi R24,32
	brne L6
X1:
	.dbline 210
	.dbline 211
;  	CANPAGE = (0x0D << 4);		// select MOb13
	ldi R24,208
	sts 237,R24
	.dbline 212
; 	CANSTMOB = 0x00;   			// reset MOb13 status
	clr R2
	sts 238,R2
	.dbline 213
; 	CANRX(13);
	ldi R16,13
	xcall _CANRX
	.dbline 214
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 215
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 216
; 	}
	xjmp L7
L6:
	.dbline 217
;  else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
	lds R24,225
	andi R24,16
	cpi R24,16
	brne L8
X2:
	.dbline 217
	.dbline 218
;  	CANPAGE = (0x0C << 4);		// select MOb12
	ldi R24,192
	sts 237,R24
	.dbline 219
; 	CANSTMOB = 0x00;   			// reset MOb12 status
	clr R2
	sts 238,R2
	.dbline 220
; 	CANRX(12);
	ldi R16,12
	xcall _CANRX
	.dbline 221
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 222
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 223
; 	}
	xjmp L9
L8:
	.dbline 224
;  else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
	lds R24,225
	andi R24,8
	cpi R24,8
	brne L10
X3:
	.dbline 224
	.dbline 225
;  	CANPAGE = (0x0B << 4);		// select MOb11
	ldi R24,176
	sts 237,R24
	.dbline 226
; 	CANSTMOB = 0x00;   			// reset MOb11 status
	clr R2
	sts 238,R2
	.dbline 227
; 	CANRX(11);
	ldi R16,11
	xcall _CANRX
	.dbline 228
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 229
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 230
; 	}
	xjmp L11
L10:
	.dbline 231
;  else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
	lds R24,225
	andi R24,4
	cpi R24,4
	brne L12
X4:
	.dbline 231
	.dbline 232
;  	CANPAGE = (0x0A << 4);		// select MOb10
	ldi R24,160
	sts 237,R24
	.dbline 233
; 	CANSTMOB = 0x00;   			// reset MOb10 status
	clr R2
	sts 238,R2
	.dbline 234
; 	CANRX(10);
	ldi R16,10
	xcall _CANRX
	.dbline 235
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 236
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 237
; 	}
	xjmp L13
L12:
	.dbline 245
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
	.dbline 245
	.dbline 246
;  	CANPAGE = (0x08 << 4);		// select MOb8
	ldi R24,128
	sts 237,R24
	.dbline 247
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 248
; 	CANRX(8);
	ldi R16,8
	xcall _CANRX
	.dbline 249
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 251
; 	//CANTX(9);
; 	}
	xjmp L15
L14:
	.dbline 252
;  else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
	lds R24,224
	andi R24,128
	cpi R24,128
	brne L16
X6:
	.dbline 252
	.dbline 253
;  	CANPAGE = (0x07 << 4);		// select MOb7
	ldi R24,112
	sts 237,R24
	.dbline 254
; 	CANSTMOB = 0x00;   			// reset MOb7 status
	clr R2
	sts 238,R2
	.dbline 255
; 	CANRX(7);
	ldi R16,7
	xcall _CANRX
	.dbline 256
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 258
; 	//CANTX(9);
; 	}
	xjmp L17
L16:
	.dbline 259
;  else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
	lds R24,224
	andi R24,64
	cpi R24,64
	brne L18
X7:
	.dbline 259
	.dbline 260
;  	CANPAGE = (0x06 << 4);		// select MOb6
	ldi R24,96
	sts 237,R24
	.dbline 261
; 	CANSTMOB = 0x00;   			// reset MOb6 status
	clr R2
	sts 238,R2
	.dbline 262
; 	CANRX(6);
	ldi R16,6
	xcall _CANRX
	.dbline 263
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 265
; 	//CANTX(9);
; 	}
	xjmp L19
L18:
	.dbline 266
;  else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
	lds R24,224
	andi R24,32
	cpi R24,32
	brne L20
X8:
	.dbline 266
	.dbline 267
;  	CANPAGE = (0x05 << 4);		// select MOb5
	ldi R24,80
	sts 237,R24
	.dbline 268
; 	CANSTMOB = 0x00;   			// reset MOb5 status
	clr R2
	sts 238,R2
	.dbline 269
; 	CANRX(5);
	ldi R16,5
	xcall _CANRX
	.dbline 270
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 272
; 	//CANTX(9);
; 	}
	xjmp L21
L20:
	.dbline 273
;  else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
	lds R24,224
	andi R24,16
	cpi R24,16
	brne L22
X9:
	.dbline 273
	.dbline 274
;  	CANPAGE = (0x04 << 4);		// select MOb4
	ldi R24,64
	sts 237,R24
	.dbline 275
; 	CANSTMOB = 0x00;   			// reset MOb4 status
	clr R2
	sts 238,R2
	.dbline 276
; 	CANRX(4);
	ldi R16,4
	xcall _CANRX
	.dbline 277
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 279
; 	//CANTX(9);
; 	}
	xjmp L23
L22:
	.dbline 280
;  else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
	lds R24,224
	andi R24,8
	cpi R24,8
	brne L24
X10:
	.dbline 280
	.dbline 281
;  	CANPAGE = (0x03 << 4);		// select MOb3
	ldi R24,48
	sts 237,R24
	.dbline 282
; 	CANSTMOB = 0x00;   			// reset MOb3 status
	clr R2
	sts 238,R2
	.dbline 283
; 	CANRX(3);
	ldi R16,3
	xcall _CANRX
	.dbline 284
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 286
; 	//CANTX(9);
; 	}
	xjmp L25
L24:
	.dbline 287
;  else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
	lds R24,224
	andi R24,4
	cpi R24,4
	brne L26
X11:
	.dbline 287
	.dbline 288
;  	CANPAGE = (0x02 << 4);		// select MOb2
	ldi R24,32
	sts 237,R24
	.dbline 289
; 	CANSTMOB = 0x00;   			// reset MOb2 status
	clr R2
	sts 238,R2
	.dbline 290
; 	CANRX(2);
	ldi R16,2
	xcall _CANRX
	.dbline 291
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 292
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 293
; 	}
	xjmp L27
L26:
	.dbline 294
;  else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	brne L28
X12:
	.dbline 294
	.dbline 295
;  	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 296
; 	CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 297
; 	CANRX(1);
	ldi R16,1
	xcall _CANRX
	.dbline 298
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 299
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 300
; 	}
	xjmp L29
L28:
	.dbline 301
;  else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	brne L30
X13:
	.dbline 301
	.dbline 302
;  	CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 303
; 	CANSTMOB = 0x00;   			// reset MOb0 status
	sts 238,R2
	.dbline 304
; 	CANRX(0);
	clr R16
	xcall _CANRX
	.dbline 305
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 306
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 307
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
	.dbline 312
; }
; 
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier)
; {
	.dbline 313
;  unsigned char message_length = 0;
	clr R22
	.dbline 314
;  unsigned char i = 0;
	clr R20
	.dbline 316
;   
;  message_length = (CANCDMOB & 0x0F);
	lds R22,239
	andi R22,15
	.dbline 317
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
	.dbline 319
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
	.dbline 319
	.dbline 321
;  //if (message_length != 0){
;   	 allow_tx = YES;
	ldi R24,1
	sts _allow_tx,R24
	.dbline 322
; 	 ERROR_LED_OFF;
	cbi 0x5,1
	.dbline 323
; 	 command_response = YES;
	sts _command_response,R24
	.dbline 324
; 	 COM_ACTIVITY_LED_ON;
	sbi 0x5,0
	.dbline 326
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
	.dbline 328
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
	.dbline 329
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
	.dbline 330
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
	.dbline 331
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
	.dbline 332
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
	.dbline 334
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
	.dbline 335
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
	.dbline 337
; 	 
; 	 message_test_buffer[message_index] = message_type;
	ldi R24,<_message_test_buffer
	ldi R25,>_message_test_buffer
	lds R30,_message_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 338
; 	 if (message_index < (sizeof(message_test_buffer)))
	lds R24,_message_index
	cpi R24,100
	brsh L44
X16:
	.dbline 339
; 	 	message_index++;
	subi R24,255    ; addi 1
	sts _message_index,R24
	xjmp L45
L44:
	.dbline 341
; 	 else
; 	 	 message_index = 0;
	clr R2
	sts _message_index,R2
L45:
	.dbline 343
; 	 
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	clr R20
	xjmp L49
L46:
	.dbline 343
	.dbline 344
; 	   	  WDR();
	wdr
	.dbline 345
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
	.dbline 346
; 		  }
L47:
	.dbline 343
	inc R20
L49:
	.dbline 343
	cpi R20,8
	brlo L46
X17:
	.dbline 347
; 	 for (i = 0; i < message_length; i++){
	clr R20
	xjmp L54
L51:
	.dbline 347
	.dbline 348
; 	   	  WDR();
	wdr
	.dbline 349
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R20
	sts 237,R2
	.dbline 350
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
	.dbline 351
; 		  }
L52:
	.dbline 347
	inc R20
L54:
	.dbline 347
	cp R20,R22
	brlo L51
X18:
	.dbline 353
; 	 
; 	 DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	mov R16,R10
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 354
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
	.dbline 377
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
	.dbline 381
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L60
L57:
	.dbline 381
	.dbline 382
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
	.dbline 383
; 	 temp = data[ix];
	movw R30,R20
	add R30,R12
	adc R31,R13
	ldd R22,z+0
	.dbline 384
; 	 }
L58:
	.dbline 381
	subi R20,255  ; offset = 1
	sbci R21,255
L60:
	.dbline 381
	cp R20,R14
	cpc R21,R15
	brlt L57
X21:
	.dbline 385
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
	.dbline 389
; }
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 390
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 390
	clr R18
	xjmp L63
L62:
	.dbline 391
;  while (i < 2){   //RX MObs
	.dbline 392
;  	 WDR();
	wdr
	.dbline 394
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 396
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 398
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 405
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
	.dbline 406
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
	.dbline 407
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
	.dbline 408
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
	.dbline 409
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
	.dbline 412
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
	.dbline 421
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
	.dbline 427
; 	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  //CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
; 	  	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 428
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 430
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 433
; 	 //CANIDM4 = 0xFF;
;  	 //CANIDM3 = 0xFF;
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 436
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 WDR();
	wdr
	.dbline 439
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 440
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 442
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 443
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 445
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 446
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 448
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L74
L71:
	.dbline 449
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L72:
	.dbline 448
	inc R18
L74:
	.dbline 448
	cpi R18,8
	brlo L71
X22:
	.dbline 450
;  	 i++;
	inc R16
	.dbline 451
; 	 }
L63:
	.dbline 391
	cpi R16,2
	brsh X30
	xjmp L62
X30:
X23:
	xjmp L76
L75:
	.dbline 454
;  
;  #ifdef RECEIVE_MOB
;  while (i < 10){  //TX MObs
	.dbline 455
;  	 WDR();
	wdr
	.dbline 457
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 459
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 461
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x46;
	ldi R24,70
	sts 239,R24
	.dbline 468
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
	.dbline 469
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
	.dbline 470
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
	.dbline 471
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 472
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
	.dbline 473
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
	.dbline 476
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
	.dbline 479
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
	.dbline 482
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
	.dbline 485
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
	.dbline 493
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
	.dbline 494
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 495
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 496
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 498
; 	 
; 	 WDR();
	wdr
	.dbline 501
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 502
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 504
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 505
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 507
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 508
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 510
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L92
L89:
	.dbline 511
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L90:
	.dbline 510
	inc R18
L92:
	.dbline 510
	cpi R18,8
	brlo L89
X24:
	.dbline 512
;      i++;
	inc R16
	.dbline 513
;  	 }
L76:
	.dbline 454
	cpi R16,10
	brsh X31
	xjmp L75
X31:
X25:
	xjmp L94
L93:
	.dbline 516
;   #endif
;   
;   while (i < (NO_MOb_buffers-1)){  //RX MObs
	.dbline 517
;  	 WDR();
	wdr
	.dbline 519
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 521
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 523
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 530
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
	.dbline 531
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
	.dbline 532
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
	.dbline 533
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
	.dbline 534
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
	.dbline 535
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 545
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
	.dbline 555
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
	.dbline 558
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 559
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 561
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 564
; 	 
; 	 
; 	 WDR();
	wdr
	.dbline 567
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 568
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 570
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 571
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 573
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 574
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 576
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L105
L102:
	.dbline 577
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L103:
	.dbline 576
	inc R18
L105:
	.dbline 576
	cpi R18,8
	brlo L102
X26:
	.dbline 578
;      i++;
	inc R16
	.dbline 579
;  	 }
L94:
	.dbline 516
	cpi R16,14
	brsh X32
	xjmp L93
X32:
X27:
	xjmp L107
L106:
	.dbline 581
; 	 
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 582
;  	 WDR();
	wdr
	.dbline 584
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 586
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 588
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 595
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
	.dbline 596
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
	.dbline 597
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
	.dbline 598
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
	.dbline 599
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
	.dbline 600
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 610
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
	.dbline 620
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
	.dbline 623
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 624
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 626
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 629
; 	 
; 	 
; 	 WDR();
	wdr
	.dbline 632
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 633
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 635
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 636
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 638
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 639
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 641
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L118
L115:
	.dbline 642
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L116:
	.dbline 641
	inc R18
L118:
	.dbline 641
	cpi R18,8
	brlo L115
X28:
	.dbline 643
;      i++;
	inc R16
	.dbline 644
;  	 }
L107:
	.dbline 581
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
	.dbline 649
; 
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 652
;  unsigned char temp;
;  
;  CANreset();
	xcall _CANreset
	.dbline 653
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 656
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 657
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 659
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 662
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 664
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 666
;  // CAN General Interrupt Table
;  CANGIT = 0x80;	//pg 253
	ldi R24,128
	sts 218,R24
	.dbline 668
;  // CAN General Interrupt Enable Register
;  CANGIE = 0xA0; 	//pg 253
	ldi R24,160
	sts 219,R24
	.dbline 670
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 671
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 672
;  CANBT3 = 0x13;
	ldi R24,19
	sts 228,R24
	.dbline 686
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
	.dbline 692
;    
;       
; }
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 695
;    unsigned char temp;
;    
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 696
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 697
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
	.dbline 699
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 700
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 701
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
	.dbline 703
;    
;    temp = sizeof(MenuName0_Message);
	ldi R20,16
	.dbline 704
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 705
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
	.dbline 707
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,18
	.dbline 708
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 709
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
	.dbline 711
;    
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 712
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 713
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
	.dbline 715
; 
;    temp = sizeof(Menu0OID_Message);
	.dbline 716
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 717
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
	.dbline 719
; 
;    temp = sizeof(Menu1OID_Message);
	.dbline 720
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 721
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
	.dbline 723
; 
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,24
	.dbline 724
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 725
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
	.dbline 727
;    
;    temp = sizeof(Parameter1_Message);
	ldi R20,38
	.dbline 728
;    Parameter1.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter1+1,R3
	sts _Parameter1,R2
	.dbline 729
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
	.dbline 731
;    
;    temp = sizeof(Parameter2_Message);
	.dbline 732
;    Parameter2.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2+1,R3
	sts _Parameter2,R2
	.dbline 733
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
	.dbline 735
;    
;    temp = sizeof(Parameter3_Message);
	ldi R20,58
	.dbline 736
;    Parameter3.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter3+1,R3
	sts _Parameter3,R2
	.dbline 737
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
	.dbline 739
;    
;    temp = sizeof(Parameter4_Message);
	.dbline 740
;    Parameter4.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter4+1,R3
	sts _Parameter4,R2
	.dbline 741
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
	.dbline 743
;    
;    temp = sizeof(Parameter5_Message);
	ldi R20,41
	.dbline 744
;    Parameter5.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter5+1,R3
	sts _Parameter5,R2
	.dbline 745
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
	.dbline 747
;    
;    temp = sizeof(Parameter6_Message);
	.dbline 748
;    Parameter6.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter6+1,R3
	sts _Parameter6,R2
	.dbline 749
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
	.dbline 751
;    
;    temp = sizeof(ParameterProduct_Message);
	ldi R20,21
	.dbline 752
;    ParameterProduct.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterProduct+1,R3
	sts _ParameterProduct,R2
	.dbline 753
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
	.dbline 755
;    
;    temp = sizeof(ParameterBoard_Message);
	ldi R20,23
	.dbline 756
;    ParameterBoard.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterBoard+1,R3
	sts _ParameterBoard,R2
	.dbline 757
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
	.dbline 759
;    
;    temp = sizeof(ParameterSoftware_Message);
	ldi R20,26
	.dbline 760
;    ParameterSoftware.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterSoftware+1,R3
	sts _ParameterSoftware,R2
	.dbline 761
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
	.dbline 763
; 
;    temp = sizeof(ParameterManu_Message);
	.dbline 764
;    ParameterManu.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterManu+1,R3
	sts _ParameterManu,R2
	.dbline 765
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
	.dbline 767
;    
;    temp = sizeof(ParamProductName_Message);
	ldi R20,11
	.dbline 768
;    ParamProductName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamProductName+1,R3
	sts _ParamProductName,R2
	.dbline 769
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
	.dbline 771
;     
;    temp = sizeof(ParamManuName_Message);
	ldi R20,22
	.dbline 772
;    ParamManuName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamManuName+1,R3
	sts _ParamManuName,R2
	.dbline 773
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
	.dbline 775
;    
;    temp = sizeof(ParamBoardRev_Message);
	ldi R20,10
	.dbline 776
;    ParamBoardRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamBoardRev+1,R3
	sts _ParamBoardRev,R2
	.dbline 777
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
	.dbline 779
;   	
;    temp = sizeof(ParamSoftwareRev_Message);
	ldi R20,9
	.dbline 780
;    ParamSoftwareRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamSoftwareRev+1,R3
	sts _ParamSoftwareRev,R2
	.dbline 781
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
	.dbline 868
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
	.dbline 869
;  unsigned char message_length = 6;
	ldi R20,6
	.dbline 870
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 870
	clr R12
	.dbline 873
;  
; // j = NO_TX_MObs;
;  if (allow_tx == YES){
	lds R24,_allow_tx
	cpi R24,1
	breq X37
	xjmp L144
X37:
X34:
	.dbline 873
	.dbline 874
;  	 WDR();
	wdr
	.dbline 876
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
	.dbline 877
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
	.dbline 878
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
	.dbline 879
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
	.dbline 881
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
	.dbline 882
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
	.dbline 886
; 		
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 888
; 	 
;    	  for (i = 0; i < length; i++){
	xjmp L154
L151:
	.dbline 888
	.dbline 889
; 	   	  WDR();
	wdr
	.dbline 890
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
	.dbline 891
; 	  	  }
L152:
	.dbline 888
	inc R10
L154:
	.dbline 888
	lds R2,_length
	cp R10,R2
	brlo L151
X35:
	.dbline 894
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
	.dbline 897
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
	.dbline 900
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
	.dbline 903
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
	.dbline 908
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 909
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
	.dbline 912
; 	  
; 	  while ((CANSTMOB & BIT6) == 0x00)
; 	  		WDR();
	wdr
L163:
	.dbline 911
	lds R2,238
	sbrs R2,6
	rjmp L162
X36:
	.dbline 914
; 	
; 	  allow_tx = NO;
	clr R2
	sts _allow_tx,R2
	.dbline 915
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
	.dbline 919
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 920
;  if (allow_tx == NO){
	lds R2,_allow_tx
	tst R2
	breq X52
	xjmp L166
X52:
X38:
	.dbline 920
	.dbline 922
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
	.dbline 922
	.dbline 923
; 	   allow_tx = YES;
	ldi R24,1
	sts _allow_tx,R24
	.dbline 924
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
	.dbline 924
	.dbline 925
; 	   	  COM_ACTIVITY_LED_ON;
	sbi 0x5,0
	.dbline 926
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 928
; 		  //destination_address = GEAR_CONTROLLER;
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 930
; 			
; 		  message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 931
; 	   	  length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 932
; 		  MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 934
; 		  // OID for which the value will be provided
; 		  MOb_buffer[9].buffer[1] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+1,R24
	.dbline 935
; 		  MOb_buffer[9].buffer[2] = 0x01; // Device Name OID = 2.1
	ldi R24,1
	sts _MOb_buffer+126+6+2,R24
	.dbline 937
; 		  // data field length  = 1
; 		  MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 939
; 		  // value
; 		  MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 940
; 		  MOb_buffer[9].buffer[5] = 0x00;
	sts _MOb_buffer+126+6+5,R2
	.dbline 942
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
	.dbline 943
; 		  initial_start = YES;
	ldi R24,1
	sts _initial_start,R24
	.dbline 945
; 			
; 		  CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 946
; 	   	  time_elasped = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	sts _time_elasped+1,R21
	sts _time_elasped,R20
	sts _time_elasped+2+1,R23
	sts _time_elasped+2,R22
	.dbline 947
; 	   	  }
	xjmp L167
L170:
	.dbline 948
; 	   else if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X55
	xjmp L189
X55:
X42:
	.dbline 948
	.dbline 949
;     		COM_ACTIVITY_LED_ON;
	sbi 0x5,0
	.dbline 950
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 952
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 954
; 			
; 			if (parameter_refresh == AES1_LOCK){ 
	lds R2,_parameter_refresh
	tst R2
	brne L191
X43:
	.dbline 954
	.dbline 955
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 957
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 958
; 		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 960
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[9].buffer[1] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+1,R24
	.dbline 961
; 			   MOb_buffer[9].buffer[2] = 0x01;
	ldi R24,1
	sts _MOb_buffer+126+6+2,R24
	.dbline 963
; 			   // data field length  = 2
; 		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 965
; 		 	   // value
; 		 	   if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L204
X44:
	.dbline 965
	.dbline 966
; 			   	  MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 967
; 			   	  MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 968
; 			   	  }
	xjmp L192
L204:
	.dbline 969
; 			   else{
	.dbline 970
; 			      MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 971
; 			   	  MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
	sts _MOb_buffer+126+6+5,R2
	.dbline 972
; 			   	  }
	.dbline 973
; 			   }
	xjmp L192
L191:
	.dbline 975
; 			
; 			else if (parameter_refresh == AES2_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,1
	brne L218
X45:
	.dbline 975
	.dbline 976
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 977
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 978
; 		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 980
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[9].buffer[1] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+1,R24
	.dbline 981
; 			   MOb_buffer[9].buffer[2] = 0x02;
	sts _MOb_buffer+126+6+2,R24
	.dbline 983
; 			   // data field length  = 2
; 		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	sts _MOb_buffer+126+6+3,R24
	.dbline 985
; 		 	   // value
; 		 	   if (aes2_lock != NO_LOCK){  // AES1
	lds R2,_aes2_lock
	tst R2
	breq L231
X46:
	.dbline 985
	.dbline 986
; 			   	  MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 987
; 			   	  MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 988
; 			   	  }
	xjmp L219
L231:
	.dbline 989
; 			   else{
	.dbline 990
; 			      MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 991
; 			   	  MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
	sts _MOb_buffer+126+6+5,R2
	.dbline 992
; 			   	  }
	.dbline 993
; 			   }
	xjmp L219
L218:
	.dbline 995
; 			
; 			else if (parameter_refresh == EQ1_ENABLE){ 
	lds R24,_parameter_refresh
	cpi R24,2
	brne L245
X47:
	.dbline 995
	.dbline 996
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 997
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 998
; 		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 1000
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[9].buffer[1] = 0x03;
	ldi R24,3
	sts _MOb_buffer+126+6+1,R24
	.dbline 1001
; 			   MOb_buffer[9].buffer[2] = 0x03;
	sts _MOb_buffer+126+6+2,R24
	.dbline 1003
; 			   // data field length  = 2
; 		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 1005
; 		 	   // value
; 		 	   if (eq1_active == YES){  // EQ1
	lds R24,_eq1_active
	cpi R24,1
	brne L258
X48:
	.dbline 1005
	.dbline 1006
; 			   	  MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 1007
; 			   	  MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 1008
; 			   	  }
	xjmp L246
L258:
	.dbline 1009
; 			   else{
	.dbline 1010
; 			      MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 1011
; 			   	  MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 1012
; 			   	  }
	.dbline 1013
; 			   }
	xjmp L246
L245:
	.dbline 1015
; 			
; 			else if (parameter_refresh == EQ2_ENABLE){ 
	lds R24,_parameter_refresh
	cpi R24,3
	brne L272
X49:
	.dbline 1015
	.dbline 1016
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1017
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1018
; 		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 1020
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[9].buffer[1] = 0x03;
	ldi R24,3
	sts _MOb_buffer+126+6+1,R24
	.dbline 1021
; 			   MOb_buffer[9].buffer[2] = 0x04;
	ldi R24,4
	sts _MOb_buffer+126+6+2,R24
	.dbline 1023
; 			   // data field length  = 2
; 		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 1025
; 		 	   // value
; 		 	   if (eq2_active == YES){  // EQ2
	lds R24,_eq2_active
	cpi R24,1
	brne L285
X50:
	.dbline 1025
	.dbline 1026
; 			   	  MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 1027
; 			   	  MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 1028
; 			   	  }
	xjmp L286
L285:
	.dbline 1029
; 			   else{
	.dbline 1030
; 			      MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 1031
; 			   	  MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 1032
; 			   	  }
L286:
	.dbline 1033
; 			   }
L272:
L246:
L219:
L192:
	.dbline 1035
; 			            
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 1036
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 1038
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
	.dbline 1039
; 			initial_start = YES;
	sts _initial_start,R24
	.dbline 1041
; 			
; 			CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 1042
; 	   		time_elasped = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	sts _time_elasped+1,R21
	sts _time_elasped,R20
	sts _time_elasped+2+1,R23
	sts _time_elasped+2,R22
	.dbline 1044
; 	   
; 	   		}
	xjmp L167
L189:
	.dbline 1045
; 	   else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L167
X51:
	.dbline 1045
	.dbline 1046
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1048
; 			
; 			CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 1049
; 	   		time_elasped = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	sts _time_elasped+1,R21
	sts _time_elasped,R20
	sts _time_elasped+2+1,R23
	sts _time_elasped+2,R22
	.dbline 1051
; 	   
; 			}
	.dbline 1070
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
	.dbline 1071
;     else{
	.dbline 1072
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
	.dbline 1073
; 	   COM_ACTIVITY_LED_OFF;
	cbi 0x5,0
	.dbline 1074
; 	   }
	.dbline 1075
; 	}
	xjmp L167
L166:
	.dbline 1077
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
	.dbline 1081
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 1082
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 1083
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
	.dbline 1085
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1086
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1087
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1090
; 		 
; 		 // return code
; 		 MOb_buffer[9].buffer[0] = 0x00; 
	sts _MOb_buffer+126+6,R2
	.dbline 1092
; 		 // number of parameters = 10
; 		 MOb_buffer[9].buffer[1] = 0x00; 
	sts _MOb_buffer+126+6+1,R2
	.dbline 1093
; 		 MOb_buffer[9].buffer[2] = 10;
	ldi R24,10
	sts _MOb_buffer+126+6+2,R24
	.dbline 1096
; 		 //MOb_buffer[9].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L303
L314:
	.dbline 1098
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1100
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
	.dbline 1100
	.dbline 1116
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
	.dbline 1116
	.dbline 1117
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1118
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1120
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParamOIDS.length & 0xFF00) >> 8); 
	lds R24,_ParamOIDS
	lds R25,_ParamOIDS+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1121
; 		 	   MOb_buffer[9].buffer[1] = (ParamOIDS.length & 0x00FF);
	lds R24,_ParamOIDS
	lds R25,_ParamOIDS+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1123
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParamOIDS.CRC & 0xFF00) >> 8); 
	lds R24,_ParamOIDS+2
	lds R25,_ParamOIDS+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1124
; 		 	   MOb_buffer[9].buffer[3] = (ParamOIDS.CRC & 0x00FF);
	lds R24,_ParamOIDS+2
	lds R25,_ParamOIDS+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1126
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParamOIDS_Message+0);   //0x00
	lds R2,_ParamOIDS_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1128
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
	.dbline 1129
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
	.dbline 1131
; 			   // number of oids returned
; 		 	   MOb_buffer[9].buffer[7] = *(ParamOIDS_Message+3);   //10
	lds R2,_ParamOIDS_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1132
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1134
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
	.dbline 1135
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1137
; 			   
; 			   }
	xjmp L303
L321:
	.dbline 1138
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L353
X69:
	.dbline 1138
	.dbline 1139
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1140
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1142
; 		 	   
; 			   MOb_buffer[9].buffer[0] = *(ParamOIDS_Message+4); //0x02
	lds R2,_ParamOIDS_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1143
; 			   MOb_buffer[9].buffer[1] = *(ParamOIDS_Message+5); //0x01
	lds R2,_ParamOIDS_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1145
; 		 	   
; 			   MOb_buffer[9].buffer[2] = *(ParamOIDS_Message+6); //0x02
	lds R2,_ParamOIDS_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1146
; 			   MOb_buffer[9].buffer[3] = *(ParamOIDS_Message+7); //0x02
	lds R2,_ParamOIDS_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1148
; 		 	   
; 			   MOb_buffer[9].buffer[4] = *(ParamOIDS_Message+8); //0x03
	lds R2,_ParamOIDS_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1149
; 		 	   MOb_buffer[9].buffer[5] = *(ParamOIDS_Message+9); //0x01
	lds R2,_ParamOIDS_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1151
; 			   
; 			   MOb_buffer[9].buffer[6] = *(ParamOIDS_Message+10); //0x03
	lds R2,_ParamOIDS_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1152
; 			   MOb_buffer[9].buffer[7] = *(ParamOIDS_Message+11); //0x02
	lds R2,_ParamOIDS_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1153
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1155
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
	.dbline 1156
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1158
; 			   
; 			   }
	xjmp L303
L353:
	.dbline 1176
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
	.dbline 1176
	.dbline 1177
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1178
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1179
; 		 	   MOb_buffer[9].buffer[0] = *(ParamOIDS_Message+12); //0x03
	lds R2,_ParamOIDS_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1180
; 			   MOb_buffer[9].buffer[1] = *(ParamOIDS_Message+13); //0x03
	lds R2,_ParamOIDS_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1182
; 			   
; 			   MOb_buffer[9].buffer[2] = *(ParamOIDS_Message+14); //0x03
	lds R2,_ParamOIDS_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1183
; 			   MOb_buffer[9].buffer[3] = *(ParamOIDS_Message+15); //0x04
	lds R2,_ParamOIDS_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1185
; 			   
; 			   MOb_buffer[9].buffer[4] = *(ParamOIDS_Message+16); //0x01
	lds R2,_ParamOIDS_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1186
; 			   MOb_buffer[9].buffer[5] = *(ParamOIDS_Message+17); //0x05
	lds R2,_ParamOIDS_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1188
; 			   
; 			   MOb_buffer[9].buffer[6] = *(ParamOIDS_Message+18); //0x01
	lds R2,_ParamOIDS_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1189
; 			   MOb_buffer[9].buffer[7] = *(ParamOIDS_Message+19); //0x06
	lds R2,_ParamOIDS_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1191
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1193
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
	.dbline 1194
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1196
; 			   
; 			   }
	xjmp L303
L386:
	.dbline 1198
; 		    
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	breq X251
	xjmp L303
X251:
X71:
	.dbline 1198
	.dbline 1199
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1200
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 1202
; 		 	   
; 			   MOb_buffer[9].buffer[0] = *(ParamOIDS_Message+20); //0x01
	lds R2,_ParamOIDS_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1203
; 			   MOb_buffer[9].buffer[1] = *(ParamOIDS_Message+21); //0x07
	lds R2,_ParamOIDS_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1205
; 			   
; 			   MOb_buffer[9].buffer[2] = *(ParamOIDS_Message+22); //0x01
	lds R2,_ParamOIDS_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1206
; 			   MOb_buffer[9].buffer[3] = *(ParamOIDS_Message+23); //0x08
	lds R2,_ParamOIDS_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1208
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1210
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
	.dbline 1212
; 			   
; 			   }
	.dbline 1215
; 		    
; 			
; 			}
	xjmp L303
L315:
	.dbline 1217
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 1218
; 		 break;
	xjmp L303
L436:
	.dbline 1220
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1222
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
	.dbline 1222
	.dbline 1223
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X254
	xjmp L443
X254:
X74:
	.dbline 1223
	.dbline 1224
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1225
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1227
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter1.length & 0xFF00) >> 8); 
	lds R24,_Parameter1
	lds R25,_Parameter1+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1228
; 		 	   MOb_buffer[9].buffer[1] = (Parameter1.length & 0x00FF);
	lds R24,_Parameter1
	lds R25,_Parameter1+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1230
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter1.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter1+2
	lds R25,_Parameter1+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1231
; 		 	   MOb_buffer[9].buffer[3] = (Parameter1.CRC & 0x00FF);
	lds R24,_Parameter1+2
	lds R25,_Parameter1+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1233
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+0);   //0x00
	lds R2,_Parameter1_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1235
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
	.dbline 1236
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
	.dbline 1238
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter1_Message+3);   //13
	lds R2,_Parameter1_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1239
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1241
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
	.dbline 1242
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1244
; 			   
; 			   }
	xjmp L303
L443:
	.dbline 1245
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L475
X75:
	.dbline 1245
	.dbline 1246
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1247
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1249
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter1_Message+4); //0x01
	lds R2,_Parameter1_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1251
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+5); //INT16_PARAM_TYPE
	lds R2,_Parameter1_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1253
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter1_Message+6); //INT16_PARAM_SIZE
	lds R2,_Parameter1_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1255
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter1_Message+7); //ACCESS_READONLY
	lds R2,_Parameter1_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1257
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+8); //0x00
	lds R2,_Parameter1_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1259
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+9); //WIDGET_NONE
	lds R2,_Parameter1_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1261
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+10); //5
	lds R2,_Parameter1_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1263
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+11); //chA
	lds R2,_Parameter1_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1264
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1266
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
	.dbline 1267
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1269
; 			   
; 			   }
	xjmp L303
L475:
	.dbline 1270
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L508
X76:
	.dbline 1270
	.dbline 1271
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1272
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1273
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter1_Message+12); //chE
	lds R2,_Parameter1_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1274
; 		 	   MOb_buffer[9].buffer[1] = *(Parameter1_Message+13); //chS
	lds R2,_Parameter1_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1275
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter1_Message+14); //NO1
	lds R2,_Parameter1_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1276
; 			   MOb_buffer[9].buffer[3] = *(Parameter1_Message+15); //NULL
	lds R2,_Parameter1_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1278
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+16); //CHOICE_CONSTRAINT
	lds R2,_Parameter1_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1280
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+17); //20
	lds R2,_Parameter1_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1282
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+18); //2
	lds R2,_Parameter1_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1284
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+19); //0x00
	lds R2,_Parameter1_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1286
; 		 	   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1287
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1288
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1290
; 			   
; 			   }
	xjmp L303
L508:
	.dbline 1291
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L541
X77:
	.dbline 1291
	.dbline 1292
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1293
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1295
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[0] = *(Parameter1_Message+20); //0x00
	lds R2,_Parameter1_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1297
; 			   // length  = 5
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+21); //8
	lds R2,_Parameter1_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1299
; 		 	   // No Lock
; 			   MOb_buffer[9].buffer[2] = *(Parameter1_Message+22); //chN
	lds R2,_Parameter1_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1300
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter1_Message+23); //cho
	lds R2,_Parameter1_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1301
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+24); //SPACE
	lds R2,_Parameter1_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1302
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+25); //chL
	lds R2,_Parameter1_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1303
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+26); //cho
	lds R2,_Parameter1_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1304
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+27); //chc
	lds R2,_Parameter1_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1305
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1307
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
	.dbline 1308
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1310
; 			   
; 			   }
	xjmp L303
L541:
	.dbline 1311
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L574
X78:
	.dbline 1311
	.dbline 1312
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1313
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1314
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter1_Message+28); //chK
	lds R2,_Parameter1_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1315
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+29); //NULL
	lds R2,_Parameter1_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1317
; 		 	   // second choice
; 			   MOb_buffer[9].buffer[2] = *(Parameter1_Message+30); //0x00
	lds R2,_Parameter1_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1318
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter1_Message+31); //0x01
	lds R2,_Parameter1_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1320
; 			   //length = 5
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+32); //5
	lds R2,_Parameter1_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1322
; 			   // Lock
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+33); //chL
	lds R2,_Parameter1_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1323
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+34); //cho
	lds R2,_Parameter1_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1324
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+35); //chc
	lds R2,_Parameter1_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1325
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1327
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
	.dbline 1328
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1330
; 			   
; 			   }
	xjmp L303
L574:
	.dbline 1331
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	breq X255
	xjmp L303
X255:
X79:
	.dbline 1331
	.dbline 1332
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1333
; 			   length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 1334
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter1_Message+36); //chk
	lds R2,_Parameter1_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1335
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+37); //NULL
	lds R2,_Parameter1_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1337
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1339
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
	.dbline 1341
; 			   
; 			   }
	.dbline 1343
; 		    
; 			}
	xjmp L303
L437:
	.dbline 1344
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
	.dbline 1344
	.dbline 1345
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X258
	xjmp L622
X258:
X82:
	.dbline 1345
	.dbline 1346
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1347
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1349
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter2.length & 0xFF00) >> 8); 
	lds R24,_Parameter2
	lds R25,_Parameter2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1350
; 		 	   MOb_buffer[9].buffer[1] = (Parameter2.length & 0x00FF);
	lds R24,_Parameter2
	lds R25,_Parameter2+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1352
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter2.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter2+2
	lds R25,_Parameter2+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1353
; 		 	   MOb_buffer[9].buffer[3] = (Parameter2.CRC & 0x00FF);
	lds R24,_Parameter2+2
	lds R25,_Parameter2+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1355
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+0);   //0x00
	lds R2,_Parameter2_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1357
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
	.dbline 1358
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
	.dbline 1360
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter2_Message+3);   //13
	lds R2,_Parameter2_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1361
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1363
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
	.dbline 1364
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1366
; 			   
; 			   }
	xjmp L303
L622:
	.dbline 1367
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L654
X83:
	.dbline 1367
	.dbline 1368
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1369
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1371
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter2_Message+4); //0x01
	lds R2,_Parameter2_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1373
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+5); //INT16U_PARAM_TYPE
	lds R2,_Parameter2_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1375
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+6); //INT16U_PARAM_SIZE
	lds R2,_Parameter2_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1377
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+7); //ACCESS_READONLY
	lds R2,_Parameter2_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1379
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+8); //0x00
	lds R2,_Parameter2_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1381
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+9); //WIDGET_NONE
	lds R2,_Parameter2_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1383
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+10); //5
	lds R2,_Parameter2_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1385
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+11); //chA
	lds R2,_Parameter2_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1386
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1388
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
	.dbline 1389
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1391
; 			   
; 			   }
	xjmp L303
L654:
	.dbline 1392
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L687
X84:
	.dbline 1392
	.dbline 1393
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1394
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1395
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter2_Message+12); //chE
	lds R2,_Parameter2_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1396
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+13); //chS
	lds R2,_Parameter2_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1397
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+14); //NO2
	lds R2,_Parameter2_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1398
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+15); //NULL
	lds R2,_Parameter2_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1400
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+16); //CHOICE_CONSTRAINT
	lds R2,_Parameter2_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1402
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+17); //20
	lds R2,_Parameter2_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1404
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+18); //2
	lds R2,_Parameter2_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1406
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+19); //0x00
	lds R2,_Parameter2_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1407
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1409
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1411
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
	.dbline 1413
; 			   
; 			   }
	xjmp L303
L687:
	.dbline 1415
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L720
X85:
	.dbline 1415
	.dbline 1416
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1417
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1419
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[0] = *(Parameter2_Message+20); //0x00
	lds R2,_Parameter2_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1421
; 			   // length  = 5
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+21); //8
	lds R2,_Parameter2_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1423
; 		 	   // lock
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+22); //chN
	lds R2,_Parameter2_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1424
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+23); //cho
	lds R2,_Parameter2_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1425
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+24); //SPACE
	lds R2,_Parameter2_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1426
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+25); //chL
	lds R2,_Parameter2_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1427
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+26); //cho
	lds R2,_Parameter2_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1428
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+27); //chc
	lds R2,_Parameter2_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1429
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1431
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
	.dbline 1432
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1434
; 			   
; 			   }
	xjmp L303
L720:
	.dbline 1435
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L753
X86:
	.dbline 1435
	.dbline 1436
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1437
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1438
; 			   MOb_buffer[9].buffer[0] = *(Parameter2_Message+28); //chk
	lds R2,_Parameter2_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1439
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+29); //NULL
	lds R2,_Parameter2_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1441
; 		 	   // second choice
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+30); //0x00
	lds R2,_Parameter2_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1442
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+31); //0x01
	lds R2,_Parameter2_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1444
; 			   //length
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+32); //5
	lds R2,_Parameter2_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1446
; 			   //lock
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+33); //chL
	lds R2,_Parameter2_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1447
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+34); //cho
	lds R2,_Parameter2_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1448
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+35); //chc
	lds R2,_Parameter2_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1449
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1451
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
	.dbline 1452
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1454
; 			   
; 			   }
	xjmp L303
L753:
	.dbline 1455
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	breq X259
	xjmp L303
X259:
X87:
	.dbline 1455
	.dbline 1456
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1457
; 			   length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 1458
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter2_Message+36); //chk
	lds R2,_Parameter2_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1459
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+37); //NULL
	lds R2,_Parameter2_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1461
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1463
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
	.dbline 1464
; 			   }
	.dbline 1465
; 			}
	xjmp L303
L616:
	.dbline 1466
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
	.dbline 1466
	.dbline 1467
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X262
	xjmp L801
X262:
X90:
	.dbline 1467
	.dbline 1468
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1469
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1471
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter3.length & 0xFF00) >> 8); 
	lds R24,_Parameter3
	lds R25,_Parameter3+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1472
; 		 	   MOb_buffer[9].buffer[1] = (Parameter3.length & 0x00FF);
	lds R24,_Parameter3
	lds R25,_Parameter3+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1474
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter3.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter3+2
	lds R25,_Parameter3+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1475
; 		 	   MOb_buffer[9].buffer[3] = (Parameter3.CRC & 0x00FF);
	lds R24,_Parameter3+2
	lds R25,_Parameter3+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1477
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+0);   //0x00
	lds R2,_Parameter3_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1479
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
	.dbline 1480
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
	.dbline 1482
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter3_Message+3);   //54
	lds R2,_Parameter3_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1483
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1485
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
	.dbline 1486
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1488
; 			   
; 			   }
	xjmp L303
L801:
	.dbline 1489
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L833
X91:
	.dbline 1489
	.dbline 1490
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1491
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1493
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+4); //0x00
	lds R2,_Parameter3_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1495
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+5); //INT16_PARAM_TYPE
	lds R2,_Parameter3_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1497
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+6); //INT16_PARAM_SIZE
	lds R2,_Parameter3_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1499
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter3_Message+7); //ACCESS_READWRITE
	lds R2,_Parameter3_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1501
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+8); //0x00
	lds R2,_Parameter3_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1503
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+9); //WIDGET_COMBO
	lds R2,_Parameter3_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1505
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+10); //5
	lds R2,_Parameter3_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1507
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+11); //chA
	lds R2,_Parameter3_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1508
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1510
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
	.dbline 1511
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1513
; 			   
; 			   }
	xjmp L303
L833:
	.dbline 1514
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L866
X92:
	.dbline 1514
	.dbline 1515
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1516
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1517
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter3_Message+12); //chE
	lds R2,_Parameter3_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1518
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+13); //chS
	lds R2,_Parameter3_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1519
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+14); //NO1
	lds R2,_Parameter3_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1520
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+15); //SPACE
	lds R2,_Parameter3_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1521
; 		 	   MOb_buffer[9].buffer[4] = *(Parameter3_Message+16); //chO
	lds R2,_Parameter3_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1522
; 		 	   MOb_buffer[9].buffer[5] = *(Parameter3_Message+17); //chu
	lds R2,_Parameter3_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1523
; 		 	   MOb_buffer[9].buffer[6] = *(Parameter3_Message+18); //cht
	lds R2,_Parameter3_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1524
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter3_Message+19); //chp
	lds R2,_Parameter3_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1525
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1527
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1529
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
	.dbline 1531
; 			   
; 			   }
	xjmp L303
L866:
	.dbline 1533
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L899
X93:
	.dbline 1533
	.dbline 1534
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1535
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1536
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter3_Message+20); //chu
	lds R2,_Parameter3_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1537
; 		 	   MOb_buffer[9].buffer[1] = *(Parameter3_Message+21); //cht
	lds R2,_Parameter3_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1538
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter3_Message+22); //NULL
	lds R2,_Parameter3_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1540
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+23); //CHOICE_CONSTRAINT
	lds R2,_Parameter3_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1542
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+24); //33
	lds R2,_Parameter3_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1544
; 		 	   // 4 choices
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+25); //4
	lds R2,_Parameter3_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1546
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+26); //0x00
	lds R2,_Parameter3_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1547
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter3_Message+27); //0x00
	lds R2,_Parameter3_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1548
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1550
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
	.dbline 1551
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1553
; 			   
; 			   }
	xjmp L303
L899:
	.dbline 1554
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L932
X94:
	.dbline 1554
	.dbline 1555
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1556
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1558
; 			   // length  = 5
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+28); //5
	lds R2,_Parameter3_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1560
; 		 	   // AES1
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+29); //chA
	lds R2,_Parameter3_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1561
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter3_Message+30); //chE
	lds R2,_Parameter3_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1562
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+31); //chS
	lds R2,_Parameter3_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1563
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+32); //NO1
	lds R2,_Parameter3_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1564
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+33); //NULL
	lds R2,_Parameter3_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1566
; 			   //second choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+34); //0x00
	lds R2,_Parameter3_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1567
; 			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+35); //0x01
	lds R2,_Parameter3_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1568
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1570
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
	.dbline 1571
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1573
; 			   
; 			   }
	xjmp L303
L932:
	.dbline 1574
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	brne L965
X95:
	.dbline 1574
	.dbline 1575
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1576
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1578
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+36); //5
	lds R2,_Parameter3_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1580
; 			   //AES2
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+37); //chA
	lds R2,_Parameter3_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1581
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+38); //chE
	lds R2,_Parameter3_Message+38
	sts _MOb_buffer+126+6+2,R2
	.dbline 1582
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+39); //chS
	lds R2,_Parameter3_Message+39
	sts _MOb_buffer+126+6+3,R2
	.dbline 1583
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+40); //NO2
	lds R2,_Parameter3_Message+40
	sts _MOb_buffer+126+6+4,R2
	.dbline 1584
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+41); //NULL
	lds R2,_Parameter3_Message+41
	sts _MOb_buffer+126+6+5,R2
	.dbline 1586
; 			   //third choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+42); //0x00
	lds R2,_Parameter3_Message+42
	sts _MOb_buffer+126+6+6,R2
	.dbline 1587
; 			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+43); //0x02
	lds R2,_Parameter3_Message+43
	sts _MOb_buffer+126+6+7,R2
	.dbline 1589
; 			   
; 			   frame_count = 6;
	ldi R24,6
	sts _frame_count,R24
	.dbline 1591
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
	.dbline 1592
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1593
; 			   }
	xjmp L303
L965:
	.dbline 1595
; 			
; 			else if (frame_count == 6){
	lds R24,_frame_count
	cpi R24,6
	brne L998
X96:
	.dbline 1595
	.dbline 1596
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1597
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1599
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+44); //5
	lds R2,_Parameter3_Message+44
	sts _MOb_buffer+126+6,R2
	.dbline 1601
; 			   //REF1
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+45); //chR
	lds R2,_Parameter3_Message+45
	sts _MOb_buffer+126+6+1,R2
	.dbline 1602
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+46); //che
	lds R2,_Parameter3_Message+46
	sts _MOb_buffer+126+6+2,R2
	.dbline 1603
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+47); //chf
	lds R2,_Parameter3_Message+47
	sts _MOb_buffer+126+6+3,R2
	.dbline 1604
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+48); //NO1
	lds R2,_Parameter3_Message+48
	sts _MOb_buffer+126+6+4,R2
	.dbline 1605
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+49); //NULL
	lds R2,_Parameter3_Message+49
	sts _MOb_buffer+126+6+5,R2
	.dbline 1607
; 			   //fourth choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+50); //0x00
	lds R2,_Parameter3_Message+50
	sts _MOb_buffer+126+6+6,R2
	.dbline 1608
; 			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+51); //0x03
	lds R2,_Parameter3_Message+51
	sts _MOb_buffer+126+6+7,R2
	.dbline 1610
; 			   
; 			   frame_count = 7;
	ldi R24,7
	sts _frame_count,R24
	.dbline 1612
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
	.dbline 1613
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1614
; 			   }
	xjmp L303
L998:
	.dbline 1616
; 			
; 			else if (frame_count == 7){
	lds R24,_frame_count
	cpi R24,7
	breq X263
	xjmp L303
X263:
X97:
	.dbline 1616
	.dbline 1617
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1618
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1620
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+52); //5
	lds R2,_Parameter3_Message+52
	sts _MOb_buffer+126+6,R2
	.dbline 1622
; 			   //REF2
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+53); //chR
	lds R2,_Parameter3_Message+53
	sts _MOb_buffer+126+6+1,R2
	.dbline 1623
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+54); //che
	lds R2,_Parameter3_Message+54
	sts _MOb_buffer+126+6+2,R2
	.dbline 1624
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+55); //chf
	lds R2,_Parameter3_Message+55
	sts _MOb_buffer+126+6+3,R2
	.dbline 1625
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+56); //NO2
	lds R2,_Parameter3_Message+56
	sts _MOb_buffer+126+6+4,R2
	.dbline 1626
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+57); //NULL
	lds R2,_Parameter3_Message+57
	sts _MOb_buffer+126+6+5,R2
	.dbline 1628
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1630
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
	.dbline 1631
; 			   }
	.dbline 1634
; 			
; 			
; 			}
	xjmp L303
L795:
	.dbline 1636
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
	.dbline 1636
	.dbline 1637
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X266
	xjmp L1062
X266:
X100:
	.dbline 1637
	.dbline 1638
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1639
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1641
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter4.length & 0xFF00) >> 8); 
	lds R24,_Parameter4
	lds R25,_Parameter4+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1642
; 		 	   MOb_buffer[9].buffer[1] = (Parameter4.length & 0x00FF);
	lds R24,_Parameter4
	lds R25,_Parameter4+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1644
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter4.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter4+2
	lds R25,_Parameter4+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1645
; 		 	   MOb_buffer[9].buffer[3] = (Parameter4.CRC & 0x00FF);
	lds R24,_Parameter4+2
	lds R25,_Parameter4+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1647
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+0);   //0x00
	lds R2,_Parameter4_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1649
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
	.dbline 1650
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
	.dbline 1652
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter4_Message+3);   //47
	lds R2,_Parameter4_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1653
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1655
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
	.dbline 1656
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1658
; 			   
; 			   }
	xjmp L303
L1062:
	.dbline 1659
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1094
X101:
	.dbline 1659
	.dbline 1660
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1661
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1663
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+4); //0x01
	lds R2,_Parameter4_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1665
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+5); //INT16U_PARAM_TYPE
	lds R2,_Parameter4_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1667
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+6); //INT16U_PARAM_SIZE
	lds R2,_Parameter4_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1669
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter4_Message+7); //ACCESS_READWRITE
	lds R2,_Parameter4_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1671
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+8); //0x00
	lds R2,_Parameter4_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1673
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+9); //WIDGET_NONE
	lds R2,_Parameter4_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1675
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+10); //5
	lds R2,_Parameter4_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1677
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+11); //chA
	lds R2,_Parameter4_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1678
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1680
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
	.dbline 1681
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1683
; 			   
; 			   }
	xjmp L303
L1094:
	.dbline 1684
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L1127
X102:
	.dbline 1684
	.dbline 1685
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1686
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1687
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter4_Message+12); //chE
	lds R2,_Parameter4_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1688
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+13); //chS
	lds R2,_Parameter4_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1689
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+14); //NO1
	lds R2,_Parameter4_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1690
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+15); //SPACE
	lds R2,_Parameter4_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1691
; 		 	   MOb_buffer[9].buffer[4] = *(Parameter4_Message+16); //chO
	lds R2,_Parameter4_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1692
; 		 	   MOb_buffer[9].buffer[5] = *(Parameter4_Message+17); //chu
	lds R2,_Parameter4_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1693
; 		 	   MOb_buffer[9].buffer[6] = *(Parameter4_Message+18); //cht
	lds R2,_Parameter4_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1694
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter4_Message+19); //chp
	lds R2,_Parameter4_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1695
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1697
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1699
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
	.dbline 1701
; 			   
; 			   }
	xjmp L303
L1127:
	.dbline 1703
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L1160
X103:
	.dbline 1703
	.dbline 1704
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1705
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1706
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter4_Message+20); //chu
	lds R2,_Parameter4_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1707
; 		 	   MOb_buffer[9].buffer[1] = *(Parameter4_Message+21); //cht
	lds R2,_Parameter4_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1708
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter4_Message+22); //NULL
	lds R2,_Parameter4_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1710
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+23); //CHOICE_CONSTRAINT
	lds R2,_Parameter4_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1712
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+24); //20
	lds R2,_Parameter4_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1714
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+25); //4
	lds R2,_Parameter4_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1716
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+26); //0x00
	lds R2,_Parameter4_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1717
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter4_Message+27); //0x00
	lds R2,_Parameter4_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1718
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1720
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
	.dbline 1721
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1723
; 			   
; 			   }
	xjmp L303
L1160:
	.dbline 1724
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L1193
X104:
	.dbline 1724
	.dbline 1725
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1726
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1728
; 			   // length  = 5
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+28); //5
	lds R2,_Parameter4_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1730
; 		 	   // AES1
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+29); //chA
	lds R2,_Parameter4_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1731
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter4_Message+30); //chE
	lds R2,_Parameter4_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1732
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+31); //chS
	lds R2,_Parameter4_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1733
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+32); //NO1
	lds R2,_Parameter4_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1734
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+33); //NULL
	lds R2,_Parameter4_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1736
; 			   //second choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+34); //0x00
	lds R2,_Parameter4_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1737
; 			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+35); //0x01
	lds R2,_Parameter4_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1738
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1740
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
	.dbline 1741
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1743
; 			   
; 			   }
	xjmp L303
L1193:
	.dbline 1744
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	brne L1226
X105:
	.dbline 1744
	.dbline 1745
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1746
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1748
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+36); //5
	lds R2,_Parameter4_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1750
; 			   //lock
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+37); //chA
	lds R2,_Parameter4_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1751
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+38); //chE
	lds R2,_Parameter4_Message+38
	sts _MOb_buffer+126+6+2,R2
	.dbline 1752
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+39); //chS
	lds R2,_Parameter4_Message+39
	sts _MOb_buffer+126+6+3,R2
	.dbline 1753
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+40); //NO2
	lds R2,_Parameter4_Message+40
	sts _MOb_buffer+126+6+4,R2
	.dbline 1754
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+41); //NULL
	lds R2,_Parameter4_Message+41
	sts _MOb_buffer+126+6+5,R2
	.dbline 1756
; 			   //third choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+42); //0x00
	lds R2,_Parameter4_Message+42
	sts _MOb_buffer+126+6+6,R2
	.dbline 1757
; 			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+43); //0x02
	lds R2,_Parameter4_Message+43
	sts _MOb_buffer+126+6+7,R2
	.dbline 1759
; 			   
; 			   frame_count = 6;
	ldi R24,6
	sts _frame_count,R24
	.dbline 1761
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
	.dbline 1762
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1763
; 			   }
	xjmp L303
L1226:
	.dbline 1765
; 			
; 			else if (frame_count == 6){
	lds R24,_frame_count
	cpi R24,6
	brne L1259
X106:
	.dbline 1765
	.dbline 1766
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1767
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1769
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+44); //5
	lds R2,_Parameter4_Message+44
	sts _MOb_buffer+126+6,R2
	.dbline 1771
; 			   //lock
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+45); //chR
	lds R2,_Parameter4_Message+45
	sts _MOb_buffer+126+6+1,R2
	.dbline 1772
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+46); //che
	lds R2,_Parameter4_Message+46
	sts _MOb_buffer+126+6+2,R2
	.dbline 1773
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+47); //chf
	lds R2,_Parameter4_Message+47
	sts _MOb_buffer+126+6+3,R2
	.dbline 1774
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+48); //NO1
	lds R2,_Parameter4_Message+48
	sts _MOb_buffer+126+6+4,R2
	.dbline 1775
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+49); //NULL
	lds R2,_Parameter4_Message+49
	sts _MOb_buffer+126+6+5,R2
	.dbline 1777
; 			   //fourth choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+50); //0x00
	lds R2,_Parameter4_Message+50
	sts _MOb_buffer+126+6+6,R2
	.dbline 1778
; 			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+51); //0x03
	lds R2,_Parameter4_Message+51
	sts _MOb_buffer+126+6+7,R2
	.dbline 1780
; 			   
; 			   frame_count = 7;
	ldi R24,7
	sts _frame_count,R24
	.dbline 1782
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
	.dbline 1783
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1784
; 			   }
	xjmp L303
L1259:
	.dbline 1786
; 			
; 			else if (frame_count == 7){
	lds R24,_frame_count
	cpi R24,7
	breq X267
	xjmp L303
X267:
X107:
	.dbline 1786
	.dbline 1787
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1788
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1790
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+52); //5
	lds R2,_Parameter4_Message+52
	sts _MOb_buffer+126+6,R2
	.dbline 1792
; 			   //lock
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+53); //chR
	lds R2,_Parameter4_Message+53
	sts _MOb_buffer+126+6+1,R2
	.dbline 1793
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+54); //che
	lds R2,_Parameter4_Message+54
	sts _MOb_buffer+126+6+2,R2
	.dbline 1794
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+55); //chf
	lds R2,_Parameter4_Message+55
	sts _MOb_buffer+126+6+3,R2
	.dbline 1795
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+56); //NO2
	lds R2,_Parameter4_Message+56
	sts _MOb_buffer+126+6+4,R2
	.dbline 1796
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+57); //NULL
	lds R2,_Parameter4_Message+57
	sts _MOb_buffer+126+6+5,R2
	.dbline 1798
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1800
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
	.dbline 1801
; 			   }
	.dbline 1804
; 			
; 			
; 			}
	xjmp L303
L1056:
	.dbline 1805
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
	.dbline 1805
	.dbline 1806
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X270
	xjmp L1323
X270:
X110:
	.dbline 1806
	.dbline 1807
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1808
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1810
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter5.length & 0xFF00) >> 8); 
	lds R24,_Parameter5
	lds R25,_Parameter5+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1811
; 		 	   MOb_buffer[9].buffer[1] = (Parameter5.length & 0x00FF);
	lds R24,_Parameter5
	lds R25,_Parameter5+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1813
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter5.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter5+2
	lds R25,_Parameter5+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1814
; 		 	   MOb_buffer[9].buffer[3] = (Parameter5.CRC & 0x00FF);
	lds R24,_Parameter5+2
	lds R25,_Parameter5+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1816
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+0);   //0x00
	lds R2,_Parameter5_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1818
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
	.dbline 1819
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
	.dbline 1821
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter5_Message+3);   //13
	lds R2,_Parameter5_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1822
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1824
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
	.dbline 1825
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1827
; 			   
; 			   }
	xjmp L303
L1323:
	.dbline 1828
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1355
X111:
	.dbline 1828
	.dbline 1829
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1830
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1832
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter5_Message+4); //0x01
	lds R2,_Parameter5_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1834
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+5); //INT16U_PARAM_TYPE
	lds R2,_Parameter5_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1836
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter5_Message+6); //INT16U_PARAM_SIZE
	lds R2,_Parameter5_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1838
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter5_Message+7); //ACCESS_READONLY
	lds R2,_Parameter5_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1840
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+8); //0x00
	lds R2,_Parameter5_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1842
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+9); //WIDGET_NONE
	lds R2,_Parameter5_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1844
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+10); //5
	lds R2,_Parameter5_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1846
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter5_Message+11); //chE
	lds R2,_Parameter5_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1847
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1849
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
	.dbline 1850
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1852
; 			   
; 			   }
	xjmp L303
L1355:
	.dbline 1853
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L1388
X112:
	.dbline 1853
	.dbline 1854
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1855
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1856
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter5_Message+12); //chQ
	lds R2,_Parameter5_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1857
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+13); //NO1
	lds R2,_Parameter5_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1858
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter5_Message+14); //NULL
	lds R2,_Parameter5_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1860
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[3] = *(Parameter5_Message+15); //CHOICE_CONSTRAINT
	lds R2,_Parameter5_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1862
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+16); //20
	lds R2,_Parameter5_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1864
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+17); //2
	lds R2,_Parameter5_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1866
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+18); //0x00
	lds R2,_Parameter5_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1867
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter5_Message+19); //0x00
	lds R2,_Parameter5_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1868
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1870
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1872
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
	.dbline 1874
; 			   
; 			   }
	xjmp L303
L1388:
	.dbline 1876
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L1421
X113:
	.dbline 1876
	.dbline 1877
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1878
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1880
; 		 	   // length  = 5
; 			   MOb_buffer[9].buffer[0] = *(Parameter5_Message+20); //9
	lds R2,_Parameter5_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1882
; 		 	   // disabled
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+21); //chD
	lds R2,_Parameter5_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1883
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter5_Message+22); //chi
	lds R2,_Parameter5_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1884
; 			   MOb_buffer[9].buffer[3] = *(Parameter5_Message+23); //chs
	lds R2,_Parameter5_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1885
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+24); //cha
	lds R2,_Parameter5_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1886
; 			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+25); //chb
	lds R2,_Parameter5_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1887
; 			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+26); //chl
	lds R2,_Parameter5_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1888
; 			   MOb_buffer[9].buffer[7] = *(Parameter5_Message+27); //che
	lds R2,_Parameter5_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1889
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1891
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
	.dbline 1892
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1894
; 			   
; 			   }
	xjmp L303
L1421:
	.dbline 1895
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L1454
X114:
	.dbline 1895
	.dbline 1896
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1897
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1898
; 			   MOb_buffer[9].buffer[0] = *(Parameter5_Message+28); //chd
	lds R2,_Parameter5_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1899
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+29); //NULL
	lds R2,_Parameter5_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1901
; 		 	   // second choice
; 			   MOb_buffer[9].buffer[2] = *(Parameter5_Message+30); //0x00
	lds R2,_Parameter5_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1902
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter5_Message+31); //0x01
	lds R2,_Parameter5_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1904
; 			   //length
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+32); //10
	lds R2,_Parameter5_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1906
; 			   //enabled
; 			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+33); //chE
	lds R2,_Parameter5_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1907
; 			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+34); //chn
	lds R2,_Parameter5_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1908
; 			   MOb_buffer[9].buffer[7] = *(Parameter5_Message+35); //cha
	lds R2,_Parameter5_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1909
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1911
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
	.dbline 1912
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1914
; 			   
; 			   }
	xjmp L303
L1454:
	.dbline 1915
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	breq X271
	xjmp L303
X271:
X115:
	.dbline 1915
	.dbline 1916
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1917
; 			   length = 5;
	ldi R24,5
	sts _length,R24
	.dbline 1918
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter5_Message+36); //chb
	lds R2,_Parameter5_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1919
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+37); //chl
	lds R2,_Parameter5_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1920
; 			   MOb_buffer[9].buffer[2] = *(Parameter5_Message+38); //che
	lds R2,_Parameter5_Message+38
	sts _MOb_buffer+126+6+2,R2
	.dbline 1921
; 			   MOb_buffer[9].buffer[3] = *(Parameter5_Message+39); //chd
	lds R2,_Parameter5_Message+39
	sts _MOb_buffer+126+6+3,R2
	.dbline 1922
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+40); //NULL
	lds R2,_Parameter5_Message+40
	sts _MOb_buffer+126+6+4,R2
	.dbline 1924
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1926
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
	.dbline 1927
; 			   }
	.dbline 1928
; 			}
	xjmp L303
L1317:
	.dbline 1929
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
	.dbline 1929
	.dbline 1930
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X274
	xjmp L1514
X274:
X118:
	.dbline 1930
	.dbline 1931
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1932
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1934
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter6.length & 0xFF00) >> 8); 
	lds R24,_Parameter6
	lds R25,_Parameter6+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1935
; 		 	   MOb_buffer[9].buffer[1] = (Parameter6.length & 0x00FF);
	lds R24,_Parameter6
	lds R25,_Parameter6+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1937
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter6.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter6+2
	lds R25,_Parameter6+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1938
; 		 	   MOb_buffer[9].buffer[3] = (Parameter6.CRC & 0x00FF);
	lds R24,_Parameter6+2
	lds R25,_Parameter6+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1940
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+0);   //0x00
	lds R2,_Parameter6_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1942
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
	.dbline 1943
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
	.dbline 1945
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter6_Message+3);   //13
	lds R2,_Parameter6_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1946
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1948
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
	.dbline 1949
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1951
; 			   
; 			   }
	xjmp L303
L1514:
	.dbline 1952
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1546
X119:
	.dbline 1952
	.dbline 1953
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1954
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1956
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter6_Message+4); //0x01
	lds R2,_Parameter6_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1958
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+5); //INT16U_PARAM_TYPE
	lds R2,_Parameter6_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1960
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter6_Message+6); //INT16U_PARAM_SIZE
	lds R2,_Parameter6_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1962
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter6_Message+7); //ACCESS_READONLY
	lds R2,_Parameter6_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1964
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+8); //0x00
	lds R2,_Parameter6_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1966
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+9); //WIDGET_NONE
	lds R2,_Parameter6_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1968
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+10); //5
	lds R2,_Parameter6_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1970
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter6_Message+11); //chE
	lds R2,_Parameter6_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1971
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1973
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
	.dbline 1974
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1976
; 			   
; 			   }
	xjmp L303
L1546:
	.dbline 1977
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L1579
X120:
	.dbline 1977
	.dbline 1978
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1979
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1980
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter6_Message+12); //chQ
	lds R2,_Parameter6_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1981
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+13); //NO2
	lds R2,_Parameter6_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1982
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter6_Message+14); //NULL
	lds R2,_Parameter6_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1984
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[3] = *(Parameter6_Message+15); //CHOICE_CONSTRAINT
	lds R2,_Parameter6_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1986
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+16); //20
	lds R2,_Parameter6_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1988
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+17); //2
	lds R2,_Parameter6_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1990
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+18); //0x00
	lds R2,_Parameter6_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1991
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter6_Message+19); //0x00
	lds R2,_Parameter6_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1992
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1994
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1996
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
	.dbline 1998
; 			   
; 			   }
	xjmp L303
L1579:
	.dbline 2000
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L1612
X121:
	.dbline 2000
	.dbline 2001
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2002
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2004
; 		 	   // length  = 5
; 			   MOb_buffer[9].buffer[0] = *(Parameter6_Message+20); //9
	lds R2,_Parameter6_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 2006
; 		 	   // disabled
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+21); //chD
	lds R2,_Parameter6_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 2007
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter6_Message+22); //chi
	lds R2,_Parameter6_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 2008
; 			   MOb_buffer[9].buffer[3] = *(Parameter6_Message+23); //chs
	lds R2,_Parameter6_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 2009
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+24); //cha
	lds R2,_Parameter6_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 2010
; 			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+25); //chb
	lds R2,_Parameter6_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 2011
; 			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+26); //chl
	lds R2,_Parameter6_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 2012
; 			   MOb_buffer[9].buffer[7] = *(Parameter6_Message+27); //che
	lds R2,_Parameter6_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 2013
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 2015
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
	.dbline 2016
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2018
; 			   
; 			   }
	xjmp L303
L1612:
	.dbline 2019
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L1645
X122:
	.dbline 2019
	.dbline 2020
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2021
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2022
; 			   MOb_buffer[9].buffer[0] = *(Parameter6_Message+28); //chd
	lds R2,_Parameter6_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 2023
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+29); //NULL
	lds R2,_Parameter6_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 2025
; 		 	   // second choice
; 			   MOb_buffer[9].buffer[2] = *(Parameter6_Message+30); //0x00
	lds R2,_Parameter6_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 2026
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter6_Message+31); //0x01
	lds R2,_Parameter6_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 2028
; 			   //length
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+32); //10
	lds R2,_Parameter6_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 2030
; 			   //enabled
; 			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+33); //chE
	lds R2,_Parameter6_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 2031
; 			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+34); //chn
	lds R2,_Parameter6_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 2032
; 			   MOb_buffer[9].buffer[7] = *(Parameter6_Message+35); //cha
	lds R2,_Parameter6_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 2033
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 2035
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
	.dbline 2036
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2038
; 			   
; 			   }
	xjmp L303
L1645:
	.dbline 2039
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	breq X275
	xjmp L303
X275:
X123:
	.dbline 2039
	.dbline 2040
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2041
; 			   length = 5;
	ldi R24,5
	sts _length,R24
	.dbline 2042
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter6_Message+36); //chb
	lds R2,_Parameter6_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 2043
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+37); //chl
	lds R2,_Parameter6_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 2044
; 			   MOb_buffer[9].buffer[2] = *(Parameter6_Message+38); //che
	lds R2,_Parameter6_Message+38
	sts _MOb_buffer+126+6+2,R2
	.dbline 2045
; 			   MOb_buffer[9].buffer[3] = *(Parameter6_Message+39); //chd
	lds R2,_Parameter6_Message+39
	sts _MOb_buffer+126+6+3,R2
	.dbline 2046
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+40); //NULL
	lds R2,_Parameter6_Message+40
	sts _MOb_buffer+126+6+4,R2
	.dbline 2048
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2050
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
	.dbline 2051
; 			   }
	.dbline 2052
; 			}
	xjmp L303
L1508:
	.dbline 2053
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
	.dbline 2053
	.dbline 2054
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X278
	xjmp L1705
X278:
X126:
	.dbline 2054
	.dbline 2055
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2056
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2058
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParameterProduct.length & 0xFF00) >> 8); 
	lds R24,_ParameterProduct
	lds R25,_ParameterProduct+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2059
; 		 	   MOb_buffer[9].buffer[1] = (ParameterProduct.length & 0x00FF);
	lds R24,_ParameterProduct
	lds R25,_ParameterProduct+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2061
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParameterProduct.CRC & 0xFF00) >> 8); 
	lds R24,_ParameterProduct+2
	lds R25,_ParameterProduct+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2062
; 		 	   MOb_buffer[9].buffer[3] = (ParameterProduct.CRC & 0x00FF);
	lds R24,_ParameterProduct+2
	lds R25,_ParameterProduct+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2064
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParameterProduct_Message+0);   //0x00
	lds R2,_ParameterProduct_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2066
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
	.dbline 2067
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
	.dbline 2069
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParameterProduct_Message+3);   //17
	lds R2,_ParameterProduct_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2070
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2072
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
	.dbline 2073
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2075
; 			   
; 			   }
	xjmp L303
L1705:
	.dbline 2076
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1737
X127:
	.dbline 2076
	.dbline 2077
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2078
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2080
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(ParameterProduct_Message+4); //0x00
	lds R2,_ParameterProduct_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2082
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(ParameterProduct_Message+5); //STRING_PARAM_TYPE
	lds R2,_ParameterProduct_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2084
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(ParameterProduct_Message+6); //STRING_PARAM_SIZE
	lds R2,_ParameterProduct_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2086
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterProduct_Message+7); //ACCESS_READONLY
	lds R2,_ParameterProduct_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2088
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(ParameterProduct_Message+8); //0x00
	lds R2,_ParameterProduct_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2090
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(ParameterProduct_Message+9); //WIDGET_NONE
	lds R2,_ParameterProduct_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2092
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(ParameterProduct_Message+10); //8
	lds R2,_ParameterProduct_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2094
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(ParameterProduct_Message+11); //chP
	lds R2,_ParameterProduct_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2095
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 2097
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
	.dbline 2098
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2100
; 			   
; 			   }
	xjmp L303
L1737:
	.dbline 2101
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L1770
X128:
	.dbline 2101
	.dbline 2102
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2103
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2104
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterProduct_Message+12); //chr
	lds R2,_ParameterProduct_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 2105
; 			   MOb_buffer[9].buffer[1] = *(ParameterProduct_Message+13); //cho
	lds R2,_ParameterProduct_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 2106
; 			   MOb_buffer[9].buffer[2] = *(ParameterProduct_Message+14); //chd
	lds R2,_ParameterProduct_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 2107
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterProduct_Message+15); //chu
	lds R2,_ParameterProduct_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 2108
; 		 	   MOb_buffer[9].buffer[4] = *(ParameterProduct_Message+16); //chc
	lds R2,_ParameterProduct_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 2109
; 		 	   MOb_buffer[9].buffer[5] = *(ParameterProduct_Message+17); //cht
	lds R2,_ParameterProduct_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 2110
; 			   MOb_buffer[9].buffer[6] = *(ParameterProduct_Message+18); //NULL
	lds R2,_ParameterProduct_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 2112
; 			   // constraint type
; 			   MOb_buffer[9].buffer[7] = *(ParameterProduct_Message+19); //NULL_CONSTRAINT
	lds R2,_ParameterProduct_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 2113
; 		 	   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 2115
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
	.dbline 2116
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2118
; 			   
; 			   }
	xjmp L303
L1770:
	.dbline 2120
; 		       
; 		    else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	breq X279
	xjmp L303
X279:
X129:
	.dbline 2120
	.dbline 2121
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2122
; 			   length = 1;
	sts _length,R24
	.dbline 2124
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[0] = *(ParameterProduct_Message+20); //0
	lds R2,_ParameterProduct_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 2126
; 			     
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2128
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
	.dbline 2130
; 			   
; 			   }
	.dbline 2131
; 			}
	xjmp L303
L1699:
	.dbline 2133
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
	.dbline 2133
	.dbline 2134
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X282
	xjmp L1814
X282:
X132:
	.dbline 2134
	.dbline 2135
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2136
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2138
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParameterManu.length & 0xFF00) >> 8); 
	lds R24,_ParameterManu
	lds R25,_ParameterManu+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2139
; 		 	   MOb_buffer[9].buffer[1] = (ParameterManu.length & 0x00FF);
	lds R24,_ParameterManu
	lds R25,_ParameterManu+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2141
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParameterManu.CRC & 0xFF00) >> 8); 
	lds R24,_ParameterManu+2
	lds R25,_ParameterManu+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2142
; 		 	   MOb_buffer[9].buffer[3] = (ParameterManu.CRC & 0x00FF);
	lds R24,_ParameterManu+2
	lds R25,_ParameterManu+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2144
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParameterManu_Message+0);   //0x00
	lds R2,_ParameterManu_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2146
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
	.dbline 2147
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
	.dbline 2149
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParameterManu_Message+3);   //21
	lds R2,_ParameterManu_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2150
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2152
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
	.dbline 2153
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2155
; 			   
; 			   }
	xjmp L303
L1814:
	.dbline 2156
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1846
X133:
	.dbline 2156
	.dbline 2157
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2158
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2160
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(ParameterManu_Message+4); //0x00
	lds R2,_ParameterManu_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2162
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(ParameterManu_Message+5); //STRING_PARAM_TYPE
	lds R2,_ParameterManu_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2164
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(ParameterManu_Message+6); //STRING_PARAM_SIZE
	lds R2,_ParameterManu_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2166
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterManu_Message+7); //ACCESS_READONLY
	lds R2,_ParameterManu_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2168
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(ParameterManu_Message+8); //0x00
	lds R2,_ParameterManu_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2170
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(ParameterManu_Message+9); //WIDGET_NONE
	lds R2,_ParameterManu_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2172
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(ParameterManu_Message+10); //13
	lds R2,_ParameterManu_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2174
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(ParameterManu_Message+11); //chM
	lds R2,_ParameterManu_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2175
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 2177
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
	.dbline 2178
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2180
; 			   
; 			   }
	xjmp L303
L1846:
	.dbline 2181
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L1879
X134:
	.dbline 2181
	.dbline 2182
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2183
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2184
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterManu_Message+12); //cha
	lds R2,_ParameterManu_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 2185
; 			   MOb_buffer[9].buffer[1] = *(ParameterManu_Message+13); //chn
	lds R2,_ParameterManu_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 2186
; 			   MOb_buffer[9].buffer[2] = *(ParameterManu_Message+14); //chu
	lds R2,_ParameterManu_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 2187
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterManu_Message+15); //chf
	lds R2,_ParameterManu_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 2188
; 		 	   MOb_buffer[9].buffer[4] = *(ParameterManu_Message+16); //cha
	lds R2,_ParameterManu_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 2189
; 		 	   MOb_buffer[9].buffer[5] = *(ParameterManu_Message+17); //chc
	lds R2,_ParameterManu_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 2190
; 			   MOb_buffer[9].buffer[6] = *(ParameterManu_Message+18); //cht
	lds R2,_ParameterManu_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 2191
; 			   MOb_buffer[9].buffer[7] = *(ParameterManu_Message+19); //chu
	lds R2,_ParameterManu_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 2192
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 2194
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
	.dbline 2195
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2196
; 			   }
	xjmp L303
L1879:
	.dbline 2198
; 			   
; 			 else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	breq X283
	xjmp L303
X283:
X135:
	.dbline 2198
	.dbline 2199
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2200
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2201
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterManu_Message+20); //chr
	lds R2,_ParameterManu_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 2202
; 			   MOb_buffer[9].buffer[1] = *(ParameterManu_Message+21); //che
	lds R2,_ParameterManu_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 2203
; 			   MOb_buffer[9].buffer[2] = *(ParameterManu_Message+22); //chr
	lds R2,_ParameterManu_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 2204
; 			   MOb_buffer[9].buffer[3] = *(ParameterManu_Message+23); //NULL
	lds R2,_ParameterManu_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 2206
; 			   // constraint type
; 			   MOb_buffer[9].buffer[4] = *(ParameterManu_Message+24); //NULL_CONSTRAINT
	lds R2,_ParameterManu_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 2208
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[5] = *(ParameterManu_Message+25); //0
	lds R2,_ParameterManu_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 2210
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2212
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
	.dbline 2214
; 			   
; 			   }
	.dbline 2215
; 			}
	xjmp L303
L1808:
	.dbline 2218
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
	.dbline 2218
	.dbline 2219
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X286
	xjmp L1943
X286:
X138:
	.dbline 2219
	.dbline 2220
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2221
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2223
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParameterBoard.length & 0xFF00) >> 8); 
	lds R24,_ParameterBoard
	lds R25,_ParameterBoard+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2224
; 		 	   MOb_buffer[9].buffer[1] = (ParameterBoard.length & 0x00FF);
	lds R24,_ParameterBoard
	lds R25,_ParameterBoard+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2226
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParameterBoard.CRC & 0xFF00) >> 8); 
	lds R24,_ParameterBoard+2
	lds R25,_ParameterBoard+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2227
; 		 	   MOb_buffer[9].buffer[3] = (ParameterBoard.CRC & 0x00FF);
	lds R24,_ParameterBoard+2
	lds R25,_ParameterBoard+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2229
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParameterBoard_Message+0);   //0x00
	lds R2,_ParameterBoard_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2231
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
	.dbline 2232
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
	.dbline 2234
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParameterBoard_Message+3);   //20
	lds R2,_ParameterBoard_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2235
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2237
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
	.dbline 2238
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2240
; 			   
; 			   }
	xjmp L303
L1943:
	.dbline 2241
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1975
X139:
	.dbline 2241
	.dbline 2242
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2243
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2245
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(ParameterBoard_Message+4); //0x00
	lds R2,_ParameterBoard_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2247
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(ParameterBoard_Message+5); //STRING_PARAM_TYPE
	lds R2,_ParameterBoard_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2249
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(ParameterBoard_Message+6); //STRING_PARAM_SIZE
	lds R2,_ParameterBoard_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2251
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterBoard_Message+7); //ACCESS_READONLY
	lds R2,_ParameterBoard_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2253
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(ParameterBoard_Message+8); //0x00
	lds R2,_ParameterBoard_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2255
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(ParameterBoard_Message+9); //WIDGET_NONE
	lds R2,_ParameterBoard_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2257
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(ParameterBoard_Message+10); //8
	lds R2,_ParameterBoard_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2259
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(ParameterBoard_Message+11); //chB
	lds R2,_ParameterBoard_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2260
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 2262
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
	.dbline 2263
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2265
; 			   
; 			   }
	xjmp L303
L1975:
	.dbline 2266
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L2008
X140:
	.dbline 2266
	.dbline 2267
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2268
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2269
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterBoard_Message+12); //cho
	lds R2,_ParameterBoard_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 2270
; 			   MOb_buffer[9].buffer[1] = *(ParameterBoard_Message+13); //cha
	lds R2,_ParameterBoard_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 2271
; 			   MOb_buffer[9].buffer[2] = *(ParameterBoard_Message+14); //chr
	lds R2,_ParameterBoard_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 2272
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterBoard_Message+15); //chd
	lds R2,_ParameterBoard_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 2273
; 		 	   MOb_buffer[9].buffer[4] = *(ParameterBoard_Message+16); //SPACE
	lds R2,_ParameterBoard_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 2274
; 		 	   MOb_buffer[9].buffer[5] = *(ParameterBoard_Message+17); //chR
	lds R2,_ParameterBoard_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 2275
; 			   MOb_buffer[9].buffer[6] = *(ParameterBoard_Message+18); //che
	lds R2,_ParameterBoard_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 2276
; 			   MOb_buffer[9].buffer[7] = *(ParameterBoard_Message+19); //chv
	lds R2,_ParameterBoard_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 2277
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 2279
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
	.dbline 2280
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2281
; 			   }
	xjmp L303
L2008:
	.dbline 2283
; 			   
; 			 else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	breq X287
	xjmp L303
X287:
X141:
	.dbline 2283
	.dbline 2284
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2285
; 			   length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 2286
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterBoard_Message+20); //NULL
	lds R2,_ParameterBoard_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 2288
; 			   // constraint type
; 			   MOb_buffer[9].buffer[1] = *(ParameterBoard_Message+21); //NULL_CONSTRAINT
	lds R2,_ParameterBoard_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 2290
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[2] = *(ParameterBoard_Message+22); //0
	lds R2,_ParameterBoard_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 2291
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2293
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
	.dbline 2295
; 			   
; 			   }
	.dbline 2296
; 			}
	xjmp L303
L1937:
	.dbline 2297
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
	.dbline 2297
	.dbline 2298
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X290
	xjmp L2060
X290:
X144:
	.dbline 2298
	.dbline 2299
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2300
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2302
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParameterSoftware.length & 0xFF00) >> 8); 
	lds R24,_ParameterSoftware
	lds R25,_ParameterSoftware+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2303
; 		 	   MOb_buffer[9].buffer[1] = (ParameterSoftware.length & 0x00FF);
	lds R24,_ParameterSoftware
	lds R25,_ParameterSoftware+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2305
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParameterSoftware.CRC & 0xFF00) >> 8); 
	lds R24,_ParameterSoftware+2
	lds R25,_ParameterSoftware+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2306
; 		 	   MOb_buffer[9].buffer[3] = (ParameterSoftware.CRC & 0x00FF);
	lds R24,_ParameterSoftware+2
	lds R25,_ParameterSoftware+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2308
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParameterSoftware_Message+0);   //0x00
	lds R2,_ParameterSoftware_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2310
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
	.dbline 2311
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
	.dbline 2313
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParameterSoftware_Message+3);   //22
	lds R2,_ParameterSoftware_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2314
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2316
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
	.dbline 2317
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2319
; 			   
; 			   }
	xjmp L303
L2060:
	.dbline 2320
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L2092
X145:
	.dbline 2320
	.dbline 2321
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2322
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2324
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(ParameterSoftware_Message+4); //0x00
	lds R2,_ParameterSoftware_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2326
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(ParameterSoftware_Message+5); //STRING_PARAM_TYPE
	lds R2,_ParameterSoftware_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2328
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(ParameterSoftware_Message+6); //STRING_PARAM_SIZE
	lds R2,_ParameterSoftware_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2330
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterSoftware_Message+7); //ACCESS_READONLY
	lds R2,_ParameterSoftware_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2332
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(ParameterSoftware_Message+8); //0x00
	lds R2,_ParameterSoftware_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2334
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(ParameterSoftware_Message+9); //WIDGET_NONE
	lds R2,_ParameterSoftware_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2336
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(ParameterSoftware_Message+10); //8
	lds R2,_ParameterSoftware_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2338
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(ParameterSoftware_Message+11); //chS
	lds R2,_ParameterSoftware_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2339
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 2341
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
	.dbline 2342
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2344
; 			   
; 			   }
	xjmp L303
L2092:
	.dbline 2345
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L2125
X146:
	.dbline 2345
	.dbline 2346
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2347
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2348
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterSoftware_Message+12); //cho
	lds R2,_ParameterSoftware_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 2349
; 			   MOb_buffer[9].buffer[1] = *(ParameterSoftware_Message+13); //chf
	lds R2,_ParameterSoftware_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 2350
; 			   MOb_buffer[9].buffer[2] = *(ParameterSoftware_Message+14); //cht
	lds R2,_ParameterSoftware_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 2351
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterSoftware_Message+15); //chw
	lds R2,_ParameterSoftware_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 2352
; 		 	   MOb_buffer[9].buffer[4] = *(ParameterSoftware_Message+16); //cha
	lds R2,_ParameterSoftware_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 2353
; 		 	   MOb_buffer[9].buffer[5] = *(ParameterSoftware_Message+17); //chr
	lds R2,_ParameterSoftware_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 2354
; 			   MOb_buffer[9].buffer[6] = *(ParameterSoftware_Message+18); //che
	lds R2,_ParameterSoftware_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 2355
; 			   MOb_buffer[9].buffer[7] = *(ParameterSoftware_Message+19); //SPACE
	lds R2,_ParameterSoftware_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 2356
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 2358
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
	.dbline 2359
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2360
; 			   }
	xjmp L303
L2125:
	.dbline 2362
; 			   
; 			 else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	breq X291
	xjmp L303
X291:
X147:
	.dbline 2362
	.dbline 2363
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2364
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2365
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterSoftware_Message+20); //chR
	lds R2,_ParameterSoftware_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 2366
; 			   MOb_buffer[9].buffer[1] = *(ParameterSoftware_Message+21); //che
	lds R2,_ParameterSoftware_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 2367
; 			   MOb_buffer[9].buffer[2] = *(ParameterSoftware_Message+22); //chv
	lds R2,_ParameterSoftware_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 2368
; 			   MOb_buffer[9].buffer[3] = *(ParameterSoftware_Message+23); //NULL
	lds R2,_ParameterSoftware_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 2370
; 			   // constraint type
; 			   MOb_buffer[9].buffer[4] = *(ParameterSoftware_Message+24); //NULL_CONSTRAINT
	lds R2,_ParameterSoftware_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 2372
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[5] = *(ParameterSoftware_Message+25); //0
	lds R2,_ParameterSoftware_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 2375
; 			   
; 			   	   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2377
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
	.dbline 2379
; 			   
; 			   }
	.dbline 2380
; 			}
	xjmp L303
L2054:
	.dbline 2384
; 
; 		 
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 2386
; 			 
; 		 break;
	xjmp L303
L2183:
	.dbline 2422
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
	.dbline 2423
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
	.dbline 2423
	.dbline 2424
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2425
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2426
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2428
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
	.dbline 2429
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
	.dbline 2431
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2433
; 		 	// value
; 		 	if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L2205
X150:
	.dbline 2433
	.dbline 2434
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2435
; 			   MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2436
; 			   }
	xjmp L303
L2205:
	.dbline 2437
; 			else{
	.dbline 2438
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2439
; 			   MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
	sts _MOb_buffer+126+6+5,R2
	.dbline 2440
; 			   }
	.dbline 2441
; 			}
	xjmp L303
L2184:
	.dbline 2442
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
	.dbline 2442
	.dbline 2443
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2444
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2445
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2447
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
	.dbline 2448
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
	.dbline 2450
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2452
; 		 	// value
; 		 	if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L2240
X153:
	.dbline 2452
	.dbline 2453
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2454
; 			   MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2455
; 			   }
	xjmp L303
L2240:
	.dbline 2456
; 			else{
	.dbline 2457
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2458
; 			   MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
	sts _MOb_buffer+126+6+5,R2
	.dbline 2459
; 			   }
	.dbline 2460
; 			}
	xjmp L303
L2219:
	.dbline 2461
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
	.dbline 2461
	.dbline 2462
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2463
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2464
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2466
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
	.dbline 2467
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
	.dbline 2469
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2471
; 		 	// value
; 		 	if (select1 == OUTPUT1){  // AES1 SELECTOR
	lds R2,_select1
	tst R2
	brne L2275
X156:
	.dbline 2471
	.dbline 2472
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2473
; 			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
	sts _MOb_buffer+126+6+5,R2
	.dbline 2474
; 			   }
	xjmp L303
L2275:
	.dbline 2475
; 			else if (select1 == OUTPUT2){
	lds R24,_select1
	cpi R24,1
	brne L2283
X157:
	.dbline 2475
	.dbline 2476
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2477
; 			   MOb_buffer[9].buffer[5] = 0x01;  // OUTPUT2
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2478
; 			   }
	xjmp L303
L2283:
	.dbline 2479
; 			else{  
	.dbline 2480
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2481
; 			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
	sts _MOb_buffer+126+6+5,R2
	.dbline 2482
; 			   }
	.dbline 2484
; 			
; 			}
	xjmp L303
L2254:
	.dbline 2485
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
	.dbline 2485
	.dbline 2486
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2487
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2488
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2490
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
	.dbline 2491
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
	.dbline 2493
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2495
; 		 	// value
; 		 	if (select2 == OUTPUT1){  // AES1 SELECTOR
	lds R2,_select2
	tst R2
	brne L2318
X160:
	.dbline 2495
	.dbline 2496
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2497
; 			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
	sts _MOb_buffer+126+6+5,R2
	.dbline 2498
; 			   }
	xjmp L303
L2318:
	.dbline 2499
; 			else if (select2 == OUTPUT2){
	lds R24,_select2
	cpi R24,1
	brne L2326
X161:
	.dbline 2499
	.dbline 2500
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2501
; 			   MOb_buffer[9].buffer[5] = 0x01;  // OUTPUT2
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2502
; 			   }
	xjmp L303
L2326:
	.dbline 2503
; 			else{  
	.dbline 2504
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2505
; 			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
	sts _MOb_buffer+126+6+5,R2
	.dbline 2506
; 			   }
	.dbline 2508
; 			
; 			}
	xjmp L303
L2297:
	.dbline 2509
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
	.dbline 2509
	.dbline 2510
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2511
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2512
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2514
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
	.dbline 2515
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
	.dbline 2517
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2519
; 		 	// value
; 		 	if (eq1_active == YES){
	lds R24,_eq1_active
	cpi R24,1
	brne L2361
X164:
	.dbline 2519
	.dbline 2520
; 		   	   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2521
; 			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2522
; 			   }
	xjmp L303
L2361:
	.dbline 2523
; 			else{
	.dbline 2524
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2525
; 			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 2526
; 			   }
	.dbline 2527
; 			}
	xjmp L303
L2340:
	.dbline 2528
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
	.dbline 2528
	.dbline 2529
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2530
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2531
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2533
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
	.dbline 2534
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
	.dbline 2536
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2538
; 		 	// value
; 		 	if (eq2_active == YES){
	lds R24,_eq2_active
	cpi R24,1
	brne L2396
X167:
	.dbline 2538
	.dbline 2539
; 		   	   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2540
; 			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2541
; 			   }
	xjmp L303
L2396:
	.dbline 2542
; 			else{
	.dbline 2543
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2544
; 			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 2545
; 			   }
	.dbline 2546
; 			}
	xjmp L303
L2375:
	.dbline 2548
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
	.dbline 2548
	.dbline 2562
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
	.dbline 2562
	.dbline 2563
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2564
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2566
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParamProductName.length & 0xFF00) >> 8); 
	lds R24,_ParamProductName
	lds R25,_ParamProductName+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2567
; 		 	   MOb_buffer[9].buffer[1] = (ParamProductName.length & 0x00FF);
	lds R24,_ParamProductName
	lds R25,_ParamProductName+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2569
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParamProductName.CRC & 0xFF00) >> 8); 
	lds R24,_ParamProductName+2
	lds R25,_ParamProductName+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2570
; 		 	   MOb_buffer[9].buffer[3] = (ParamProductName.CRC & 0x00FF);
	lds R24,_ParamProductName+2
	lds R25,_ParamProductName+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2572
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParamProductName_Message+0);   //0x00
	lds R2,_ParamProductName_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2574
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
	.dbline 2575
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
	.dbline 2577
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParamProductName_Message+3);   //7
	lds R2,_ParamProductName_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2578
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2580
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
	.dbline 2581
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2583
; 			   
; 			   }
	xjmp L303
L2416:
	.dbline 2584
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X303
	xjmp L303
X303:
X171:
	.dbline 2584
	.dbline 2585
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2586
; 			   length = 7;
	ldi R24,7
	sts _length,R24
	.dbline 2587
; 		 	   MOb_buffer[9].buffer[0] = *(ParamProductName_Message+4); //chD
	lds R2,_ParamProductName_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2588
; 			   MOb_buffer[9].buffer[1] = *(ParamProductName_Message+5); //NO6
	lds R2,_ParamProductName_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2589
; 		 	   MOb_buffer[9].buffer[2] = *(ParamProductName_Message+6); //NO2
	lds R2,_ParamProductName_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2590
; 			   MOb_buffer[9].buffer[3] = *(ParamProductName_Message+7); //NO0
	lds R2,_ParamProductName_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2591
; 		 	   MOb_buffer[9].buffer[4] = *(ParamProductName_Message+8); //NO1
	lds R2,_ParamProductName_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2592
; 		 	   MOb_buffer[9].buffer[5] = *(ParamProductName_Message+9); //chA
	lds R2,_ParamProductName_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2593
; 			   MOb_buffer[9].buffer[6] = *(ParamProductName_Message+10); //NULL
	lds R2,_ParamProductName_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2594
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2596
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
	.dbline 2598
; 			   
; 			   }
	.dbline 2599
; 			}
	xjmp L303
L2410:
	.dbline 2601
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
	.dbline 2601
	.dbline 2615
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
	.dbline 2615
	.dbline 2616
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2617
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2619
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParamManuName.length & 0xFF00) >> 8); 
	lds R24,_ParamManuName
	lds R25,_ParamManuName+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2620
; 		 	   MOb_buffer[9].buffer[1] = (ParamManuName.length & 0x00FF);
	lds R24,_ParamManuName
	lds R25,_ParamManuName+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2622
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParamManuName.CRC & 0xFF00) >> 8); 
	lds R24,_ParamManuName+2
	lds R25,_ParamManuName+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2623
; 		 	   MOb_buffer[9].buffer[3] = (ParamManuName.CRC & 0x00FF);
	lds R24,_ParamManuName+2
	lds R25,_ParamManuName+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2625
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParamManuName_Message+0);   //0x00
	lds R2,_ParamManuName_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2627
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
	.dbline 2628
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
	.dbline 2630
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParamManuName_Message+3);   //8
	lds R2,_ParamManuName_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2631
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2633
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
	.dbline 2634
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2636
; 			   
; 			   }
	xjmp L303
L2483:
	.dbline 2637
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L2515
X175:
	.dbline 2637
	.dbline 2638
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2639
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2640
; 		 	   MOb_buffer[9].buffer[0] = *(ParamManuName_Message+4); //chW
	lds R2,_ParamManuName_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2641
; 			   MOb_buffer[9].buffer[1] = *(ParamManuName_Message+5); //cha
	lds R2,_ParamManuName_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2642
; 			   MOb_buffer[9].buffer[2] = *(ParamManuName_Message+6); //chr
	lds R2,_ParamManuName_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2643
; 		 	   MOb_buffer[9].buffer[3] = *(ParamManuName_Message+7); //chd
	lds R2,_ParamManuName_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2644
; 			   MOb_buffer[9].buffer[4] = *(ParamManuName_Message+8); //DASH
	lds R2,_ParamManuName_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2645
; 			   MOb_buffer[9].buffer[5] = *(ParamManuName_Message+9); //chB
	lds R2,_ParamManuName_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2646
; 			   MOb_buffer[9].buffer[6] = *(ParamManuName_Message+10); //che
	lds R2,_ParamManuName_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2647
; 			   MOb_buffer[9].buffer[7] = *(ParamManuName_Message+11); //chc
	lds R2,_ParamManuName_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2648
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 2650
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
	.dbline 2651
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2653
; 			   
; 			   }
	xjmp L303
L2515:
	.dbline 2655
; 			
; 			else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L2548
X176:
	.dbline 2655
	.dbline 2656
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2657
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2658
; 		 	   MOb_buffer[9].buffer[0] = *(ParamManuName_Message+12); //chk
	lds R2,_ParamManuName_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 2659
; 			   MOb_buffer[9].buffer[1] = *(ParamManuName_Message+13); //SPACE
	lds R2,_ParamManuName_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 2660
; 			   MOb_buffer[9].buffer[2] = *(ParamManuName_Message+14); //chS
	lds R2,_ParamManuName_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 2661
; 		 	   MOb_buffer[9].buffer[3] = *(ParamManuName_Message+15); //chy
	lds R2,_ParamManuName_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 2662
; 			   MOb_buffer[9].buffer[4] = *(ParamManuName_Message+16); //chs
	lds R2,_ParamManuName_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 2663
; 			   MOb_buffer[9].buffer[5] = *(ParamManuName_Message+17); //cht
	lds R2,_ParamManuName_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 2664
; 			   MOb_buffer[9].buffer[6] = *(ParamManuName_Message+18); //che
	lds R2,_ParamManuName_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 2665
; 			   MOb_buffer[9].buffer[7] = *(ParamManuName_Message+19); //chm
	lds R2,_ParamManuName_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 2666
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 2668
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
	.dbline 2669
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2671
; 			   
; 			   }
	xjmp L303
L2548:
	.dbline 2672
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	breq X307
	xjmp L303
X307:
X177:
	.dbline 2672
	.dbline 2673
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2674
; 			   length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 2676
; 		 	   
; 			   MOb_buffer[9].buffer[0] = *(ParamManuName_Message+20); //chs
	lds R2,_ParamManuName_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 2677
; 			   MOb_buffer[9].buffer[1] = *(ParamManuName_Message+21); //NULL
	lds R2,_ParamManuName_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 2679
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2681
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
	.dbline 2683
; 			   
; 			   }
	.dbline 2686
; 			
; 			
; 			}
	xjmp L303
L2477:
	.dbline 2688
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
	.dbline 2688
	.dbline 2701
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
	.dbline 2701
	.dbline 2702
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2703
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2705
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParamBoardRev.length & 0xFF00) >> 8); 
	lds R24,_ParamBoardRev
	lds R25,_ParamBoardRev+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2706
; 		 	   MOb_buffer[9].buffer[1] = (ParamBoardRev.length & 0x00FF);
	lds R24,_ParamBoardRev
	lds R25,_ParamBoardRev+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2708
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParamBoardRev.CRC & 0xFF00) >> 8); 
	lds R24,_ParamBoardRev+2
	lds R25,_ParamBoardRev+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2709
; 		 	   MOb_buffer[9].buffer[3] = (ParamBoardRev.CRC & 0x00FF);
	lds R24,_ParamBoardRev+2
	lds R25,_ParamBoardRev+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2711
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParamBoardRev_Message+0);   //0x00
	lds R2,_ParamBoardRev_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2713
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
	.dbline 2714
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
	.dbline 2716
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParamBoardRev_Message+3);   //6
	lds R2,_ParamBoardRev_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2717
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2719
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
	.dbline 2720
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2722
; 			   
; 			   }
	xjmp L303
L2596:
	.dbline 2723
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X311
	xjmp L303
X311:
X181:
	.dbline 2723
	.dbline 2724
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2725
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2726
; 		 	   MOb_buffer[9].buffer[0] = *(ParamBoardRev_Message+4); //chI
	lds R2,_ParamBoardRev_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2727
; 			   MOb_buffer[9].buffer[1] = *(ParamBoardRev_Message+5); //chs
	lds R2,_ParamBoardRev_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2728
; 			   MOb_buffer[9].buffer[2] = *(ParamBoardRev_Message+6); //chs
	lds R2,_ParamBoardRev_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2729
; 		 	   MOb_buffer[9].buffer[3] = *(ParamBoardRev_Message+7); //DOT
	lds R2,_ParamBoardRev_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2730
; 			   MOb_buffer[9].buffer[4] = *(ParamBoardRev_Message+8); //0x30+ISSUE
	lds R2,_ParamBoardRev_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2731
; 			   MOb_buffer[9].buffer[5] = *(ParamBoardRev_Message+9); //NULL
	lds R2,_ParamBoardRev_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2732
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2734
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
	.dbline 2736
; 			   
; 			   }
	.dbline 2737
; 			}
	xjmp L303
L2590:
	.dbline 2739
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
	.dbline 2739
	.dbline 2753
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
	.dbline 2753
	.dbline 2754
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2755
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2757
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParamSoftwareRev.length & 0xFF00) >> 8); 
	lds R24,_ParamSoftwareRev
	lds R25,_ParamSoftwareRev+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2758
; 		 	   MOb_buffer[9].buffer[1] = (ParamSoftwareRev.length & 0x00FF);
	lds R24,_ParamSoftwareRev
	lds R25,_ParamSoftwareRev+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2760
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParamSoftwareRev.CRC & 0xFF00) >> 8); 
	lds R24,_ParamSoftwareRev+2
	lds R25,_ParamSoftwareRev+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2761
; 		 	   MOb_buffer[9].buffer[3] = (ParamSoftwareRev.CRC & 0x00FF);
	lds R24,_ParamSoftwareRev+2
	lds R25,_ParamSoftwareRev+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2763
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParamSoftwareRev_Message+0);   //0x00
	lds R2,_ParamSoftwareRev_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2765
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
	.dbline 2766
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
	.dbline 2768
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParamSoftwareRev_Message+3);   //5
	lds R2,_ParamSoftwareRev_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2769
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2771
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
	.dbline 2772
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2774
; 			   
; 			   }
	xjmp L303
L2659:
	.dbline 2775
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X315
	xjmp L303
X315:
X185:
	.dbline 2775
	.dbline 2776
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2777
; 			   length = 5;
	ldi R24,5
	sts _length,R24
	.dbline 2778
; 		 	   MOb_buffer[9].buffer[0] = *(ParamSoftwareRev_Message+4); //NO1
	lds R2,_ParamSoftwareRev_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2779
; 			   MOb_buffer[9].buffer[1] = *(ParamSoftwareRev_Message+5); //DOT
	lds R2,_ParamSoftwareRev_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2780
; 			   MOb_buffer[9].buffer[2] = *(ParamSoftwareRev_Message+6); //NO0
	lds R2,_ParamSoftwareRev_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2781
; 		 	   MOb_buffer[9].buffer[3] = *(ParamSoftwareRev_Message+7); //0x30+SOFTWARE_REVISION
	lds R2,_ParamSoftwareRev_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2782
; 			   MOb_buffer[9].buffer[4] = *(ParamSoftwareRev_Message+8); //NULL
	lds R2,_ParamSoftwareRev_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2783
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2785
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
	.dbline 2787
; 			   
; 			   }
	.dbline 2788
; 			}
	xjmp L303
L2653:
	.dbline 2790
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 2791
; 		 break;
	xjmp L303
L2712:
	.dbline 2793
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2794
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
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2799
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
	.dbline 2800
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
	.dbline 2802
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2804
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
	.dbline 2804
	.dbline 2805
; 		 	   select1 = OUTPUT1;
	clr R2
	sts _select1,R2
	.dbline 2806
; 			   MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 2807
; 			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
	sts _MOb_buffer+126+6+5,R2
	.dbline 2808
; 			   }
	xjmp L303
L2734:
	.dbline 2809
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
	.dbline 2809
	.dbline 2810
; 			   select1 = OUTPUT2;
	ldi R24,1
	sts _select1,R24
	.dbline 2811
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2812
; 			   MOb_buffer[9].buffer[5] = 0x01;  // OUTPUT2
	sts _MOb_buffer+126+6+5,R24
	.dbline 2813
; 			   }
	xjmp L303
L2746:
	.dbline 2814
; 			else{
	.dbline 2815
; 		 	   select1 = OUTPUT1;
	clr R2
	sts _select1,R2
	.dbline 2816
; 			   MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 2817
; 			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
	sts _MOb_buffer+126+6+5,R2
	.dbline 2818
; 			   }
	.dbline 2819
; 			}
	xjmp L303
L2713:
	.dbline 2820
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
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2825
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
	.dbline 2826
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
	.dbline 2828
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2830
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
	.dbline 2830
	.dbline 2831
; 		 	   select2 = OUTPUT1;
	clr R2
	sts _select2,R2
	.dbline 2832
; 			   MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 2833
; 			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
	sts _MOb_buffer+126+6+5,R2
	.dbline 2834
; 			   }
	xjmp L303
L2785:
	.dbline 2835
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
	.dbline 2835
	.dbline 2836
; 			   select2 = OUTPUT2;
	ldi R24,1
	sts _select2,R24
	.dbline 2837
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2838
; 			   MOb_buffer[9].buffer[5] = 0x01;  // OUTPUT2
	sts _MOb_buffer+126+6+5,R24
	.dbline 2839
; 			   }
	xjmp L303
L2797:
	.dbline 2840
; 			else{
	.dbline 2841
; 		 	   select2 = OUTPUT1;
	clr R2
	sts _select2,R2
	.dbline 2842
; 			   MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 2843
; 			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
	sts _MOb_buffer+126+6+5,R2
	.dbline 2844
; 			   }
	.dbline 2845
; 			}
	xjmp L303
L2764:
	.dbline 2846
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
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2851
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
	.dbline 2852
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
	.dbline 2854
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2856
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
	.dbline 2856
	.dbline 2857
; 		 	   eq1_active = NO;
	clr R2
	sts _eq1_active,R2
	.dbline 2858
; 			   peq1_active = NO;
	sts _peq1_active,R2
	.dbline 2859
; 			   MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 2860
; 			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 2861
; 			   }
	xjmp L303
L2836:
	.dbline 2862
; 			else{
	.dbline 2863
; 			   eq1_active = YES;
	ldi R24,1
	sts _eq1_active,R24
	.dbline 2864
; 			   peq1_active = YES;
	sts _peq1_active,R24
	.dbline 2865
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2866
; 			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	sts _MOb_buffer+126+6+5,R24
	.dbline 2867
; 			   }
	.dbline 2868
; 			}
	xjmp L303
L2815:
	.dbline 2869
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
	.dbline 2869
	.dbline 2870
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2871
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2872
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2874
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
	.dbline 2875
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
	.dbline 2877
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2879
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
	.dbline 2879
	.dbline 2880
; 		 	   eq2_active = NO;
	clr R2
	sts _eq2_active,R2
	.dbline 2881
; 			   peq2_active = NO;
	sts _peq2_active,R2
	.dbline 2882
; 			   MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 2883
; 			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 2884
; 			   }
	xjmp L303
L2875:
	.dbline 2885
; 			else{
	.dbline 2886
; 			   eq2_active = YES;
	ldi R24,1
	sts _eq2_active,R24
	.dbline 2887
; 			   peq2_active = YES;
	sts _peq2_active,R24
	.dbline 2888
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2889
; 			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	sts _MOb_buffer+126+6+5,R24
	.dbline 2890
; 			   }
	.dbline 2891
; 			}
	xjmp L303
L2854:
	.dbline 2893
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 2894
; 		 break;
	xjmp L303
L2893:
	.dbline 2897
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2898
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
	.dbline 2898
	.dbline 2899
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X325
	xjmp L2898
X325:
X207:
	.dbline 2899
	.dbline 2900
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 2901
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2902
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2904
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
	.dbline 2905
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2908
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
	.dbline 2909
; 		 	   MOb_buffer[9].buffer[1] = (MenuSet.length & 0x00FF);
	lds R24,_MenuSet
	lds R25,_MenuSet+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2911
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuSet.CRC & 0xFF00) >> 8); 
	lds R24,_MenuSet+2
	lds R25,_MenuSet+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2912
; 		 	   MOb_buffer[9].buffer[3] = (MenuSet.CRC & 0x00FF);
	lds R24,_MenuSet+2
	lds R25,_MenuSet+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2914
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuSet_Message+0);   //0x00
	lds R2,_MenuSet_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2916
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
	.dbline 2918
; 			   // spare
; 			   MOb_buffer[9].buffer[6] = *(MenuSet_Message+2);   //0x00
	lds R2,_MenuSet_Message+2
	sts _MOb_buffer+126+6+6,R2
	.dbline 2920
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuSet_Message+3);   //7
	lds R2,_MenuSet_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2921
; 			   }
	xjmp L303
L2898:
	.dbline 2922
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X326
	xjmp L303
X326:
X208:
	.dbline 2922
	.dbline 2923
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2924
; 			   length = 7;
	ldi R24,7
	sts _length,R24
	.dbline 2925
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2927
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
	.dbline 2929
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuSet_Message+4); //chS
	lds R2,_MenuSet_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2930
; 			   MOb_buffer[9].buffer[1] = *(MenuSet_Message+5); //cht
	lds R2,_MenuSet_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2931
; 			   MOb_buffer[9].buffer[2] = *(MenuSet_Message+6); //cha
	lds R2,_MenuSet_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2932
; 			   MOb_buffer[9].buffer[3] = *(MenuSet_Message+7); //cht
	lds R2,_MenuSet_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2933
; 			   MOb_buffer[9].buffer[4] = *(MenuSet_Message+8); //chu
	lds R2,_MenuSet_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2934
; 			   MOb_buffer[9].buffer[5] = *(MenuSet_Message+9); //chs
	lds R2,_MenuSet_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2935
; 			   MOb_buffer[9].buffer[6] = *(MenuSet_Message+10); //NULL
	lds R2,_MenuSet_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2936
; 			   } 
	.dbline 2937
; 			}
	xjmp L303
L2894:
	.dbline 2939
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
	.dbline 2939
	.dbline 2940
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X328
	xjmp L2962
X328:
X210:
	.dbline 2940
	.dbline 2941
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 2942
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2943
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2945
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
	.dbline 2946
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2949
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
	.dbline 2950
; 		 	   MOb_buffer[9].buffer[1] = (MenuSet1.length & 0x00FF);
	lds R24,_MenuSet1
	lds R25,_MenuSet1+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2952
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuSet1.CRC & 0xFF00) >> 8); 
	lds R24,_MenuSet1+2
	lds R25,_MenuSet1+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2953
; 		 	   MOb_buffer[9].buffer[3] = (MenuSet1.CRC & 0x00FF);
	lds R24,_MenuSet1+2
	lds R25,_MenuSet1+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2955
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuSet1_Message+0);   //0x00
	lds R2,_MenuSet1_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2957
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
	.dbline 2959
; 			   // spare
; 			   MOb_buffer[9].buffer[6] = *(MenuSet1_Message+2);   //0x00
	lds R2,_MenuSet1_Message+2
	sts _MOb_buffer+126+6+6,R2
	.dbline 2961
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuSet1_Message+3);   //8
	lds R2,_MenuSet1_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2962
; 			   }
	xjmp L303
L2962:
	.dbline 2963
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X329
	xjmp L303
X329:
X211:
	.dbline 2963
	.dbline 2964
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2965
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2966
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2968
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
	.dbline 2970
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuSet1_Message+4); //chC
	lds R2,_MenuSet1_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2971
; 			   MOb_buffer[9].buffer[1] = *(MenuSet1_Message+5); //cho
	lds R2,_MenuSet1_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2972
; 			   MOb_buffer[9].buffer[2] = *(MenuSet1_Message+6); //chn
	lds R2,_MenuSet1_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2973
; 		 	   MOb_buffer[9].buffer[3] = *(MenuSet1_Message+7); //cht
	lds R2,_MenuSet1_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2974
; 			   MOb_buffer[9].buffer[4] = *(MenuSet1_Message+8); //chr
	lds R2,_MenuSet1_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2975
; 			   MOb_buffer[9].buffer[5] = *(MenuSet1_Message+9); //cho
	lds R2,_MenuSet1_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2976
; 			   MOb_buffer[9].buffer[6] = *(MenuSet1_Message+10); //chl
	lds R2,_MenuSet1_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2977
; 			   MOb_buffer[9].buffer[7] = *(MenuSet1_Message+11); //NULL
	lds R2,_MenuSet1_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2978
; 			   } 
	.dbline 2979
; 			}
	xjmp L303
L2958:
	.dbline 2982
; 			
; 		 
; 		 else {
	.dbline 2983
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 2984
; 			  }
	.dbline 2985
; 		 break;
	xjmp L303
L3026:
	.dbline 2987
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2988
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 2989
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2991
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
	.dbline 2991
	.dbline 2993
; 		 	// return code
; 		 	MOb_buffer[9].buffer[0] = 0x00; 
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 2995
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
	.dbline 2997
; 			// submenu count
; 		 	MOb_buffer[9].buffer[2] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+2,R24
	.dbline 2998
; 			}
	xjmp L303
L3027:
	.dbline 2999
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
	.dbline 2999
	.dbline 3001
; 		 	// return code
; 		 	MOb_buffer[9].buffer[0] = 0x00; 
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 3003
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
	.dbline 3005
; 			// submenu count
; 		 	MOb_buffer[9].buffer[2] = 0x01;
	ldi R24,1
	sts _MOb_buffer+126+6+2,R24
	.dbline 3006
; 			}
	xjmp L303
L3041:
	.dbline 3008
; 		 
; 		 else {
	.dbline 3009
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 3010
; 			  }
	.dbline 3011
; 		 break;
	xjmp L303
L3055:
	.dbline 3013
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3014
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
	.dbline 3014
	.dbline 3015
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X332
	xjmp L3062
X332:
X216:
	.dbline 3015
	.dbline 3016
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 3017
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3018
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 3020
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
	.dbline 3021
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3024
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
	.dbline 3025
; 		 	   MOb_buffer[9].buffer[1] = (MenuName.length & 0x00FF);
	lds R24,_MenuName
	lds R25,_MenuName+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 3027
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuName.CRC & 0xFF00) >> 8); 
	lds R24,_MenuName+2
	lds R25,_MenuName+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 3028
; 		 	   MOb_buffer[9].buffer[3] = (MenuName.CRC & 0x00FF);
	lds R24,_MenuName+2
	lds R25,_MenuName+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 3030
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuName_Message+0);   //0x00
	lds R2,_MenuName_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 3032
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
	.dbline 3034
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
	.dbline 3036
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuName_Message+3);   //10
	lds R2,_MenuName_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 3037
; 			   }
	xjmp L303
L3062:
	.dbline 3038
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L3094
X217:
	.dbline 3038
	.dbline 3039
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 3040
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3041
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 3043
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
	.dbline 3044
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3046
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName_Message+4); //chC
	lds R2,_MenuName_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 3047
; 			   MOb_buffer[9].buffer[1] = *(MenuName_Message+5); //cha
	lds R2,_MenuName_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 3048
; 			   MOb_buffer[9].buffer[2] = *(MenuName_Message+6); //chr
	lds R2,_MenuName_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 3049
; 		 	   MOb_buffer[9].buffer[3] = *(MenuName_Message+7); //chd
	lds R2,_MenuName_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 3050
; 			   MOb_buffer[9].buffer[4] = *(MenuName_Message+8); //SPACE
	lds R2,_MenuName_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 3051
; 			   MOb_buffer[9].buffer[5] = *(MenuName_Message+9); //chI
	lds R2,_MenuName_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 3052
; 			   MOb_buffer[9].buffer[6] = *(MenuName_Message+10); //chn
	lds R2,_MenuName_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 3053
; 			   MOb_buffer[9].buffer[7] = *(MenuName_Message+11); //chf
	lds R2,_MenuName_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 3054
; 			   } 
	xjmp L303
L3094:
	.dbline 3055
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	breq X333
	xjmp L303
X333:
X218:
	.dbline 3055
	.dbline 3056
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 3057
; 			   length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 3058
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3060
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
	.dbline 3062
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName_Message+12); //cho
	lds R2,_MenuName_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 3063
; 			   MOb_buffer[9].buffer[1] = *(MenuName_Message+13); //NULL
	lds R2,_MenuName_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 3064
; 			   }
	.dbline 3065
; 			}
	xjmp L303
L3056:
	.dbline 3066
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
	.dbline 3066
	.dbline 3067
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X336
	xjmp L3142
X336:
X221:
	.dbline 3067
	.dbline 3068
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 3069
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3070
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 3072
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
	.dbline 3073
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3076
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
	.dbline 3077
; 		 	   MOb_buffer[9].buffer[1] = (MenuName1.length & 0x00FF);
	lds R24,_MenuName1
	lds R25,_MenuName1+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 3079
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuName1.CRC & 0xFF00) >> 8); 
	lds R24,_MenuName1+2
	lds R25,_MenuName1+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 3080
; 		 	   MOb_buffer[9].buffer[3] = (MenuName1.CRC & 0x00FF);
	lds R24,_MenuName1+2
	lds R25,_MenuName1+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 3082
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuName1_Message+0);   //0x00
	lds R2,_MenuName1_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 3084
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
	.dbline 3086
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
	.dbline 3088
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuName1_Message+3);   //14
	lds R2,_MenuName1_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 3089
; 			   }
	xjmp L303
L3142:
	.dbline 3090
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L3174
X222:
	.dbline 3090
	.dbline 3091
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 3092
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3093
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 3095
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
	.dbline 3096
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3098
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName1_Message+4); //chC
	lds R2,_MenuName1_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 3099
; 			   MOb_buffer[9].buffer[1] = *(MenuName1_Message+5); //cha
	lds R2,_MenuName1_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 3100
; 			   MOb_buffer[9].buffer[2] = *(MenuName1_Message+6); //chr
	lds R2,_MenuName1_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 3101
; 		 	   MOb_buffer[9].buffer[3] = *(MenuName1_Message+7); //chd
	lds R2,_MenuName1_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 3102
; 			   MOb_buffer[9].buffer[4] = *(MenuName1_Message+8); //SPACE
	lds R2,_MenuName1_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 3103
; 			   MOb_buffer[9].buffer[5] = *(MenuName1_Message+9); //chS
	lds R2,_MenuName1_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 3104
; 			   MOb_buffer[9].buffer[6] = *(MenuName1_Message+10); //che
	lds R2,_MenuName1_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 3105
; 			   MOb_buffer[9].buffer[7] = *(MenuName1_Message+11); //cht
	lds R2,_MenuName1_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 3106
; 			   } 
	xjmp L303
L3174:
	.dbline 3107
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	breq X337
	xjmp L303
X337:
X223:
	.dbline 3107
	.dbline 3108
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 3109
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3110
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3112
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
	.dbline 3114
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName1_Message+12); //cht
	lds R2,_MenuName1_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 3115
; 			   MOb_buffer[9].buffer[1] = *(MenuName1_Message+13); //chi
	lds R2,_MenuName1_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 3116
; 			   MOb_buffer[9].buffer[2] = *(MenuName1_Message+14); //chn
	lds R2,_MenuName1_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 3117
; 			   MOb_buffer[9].buffer[3] = *(MenuName1_Message+15); //chg
	lds R2,_MenuName1_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 3118
; 			   MOb_buffer[9].buffer[4] = *(MenuName1_Message+16); //chs
	lds R2,_MenuName1_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 3119
; 			   MOb_buffer[9].buffer[5] = *(MenuName1_Message+17); //NULL
	lds R2,_MenuName1_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 3120
; 			   }
	.dbline 3121
; 			}
	xjmp L303
L3136:
	.dbline 3123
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
	.dbline 3123
	.dbline 3124
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X340
	xjmp L3238
X340:
X226:
	.dbline 3124
	.dbline 3125
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 3126
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3127
; 			   frame_count = 1;
	ldi R24,1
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
	.dbline 3133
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
	.dbline 3134
; 		 	   MOb_buffer[9].buffer[1] = (MenuName0.length & 0x00FF);
	lds R24,_MenuName0
	lds R25,_MenuName0+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 3136
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuName0.CRC & 0xFF00) >> 8); 
	lds R24,_MenuName0+2
	lds R25,_MenuName0+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 3137
; 		 	   MOb_buffer[9].buffer[3] = (MenuName0.CRC & 0x00FF);
	lds R24,_MenuName0+2
	lds R25,_MenuName0+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 3139
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuName0_Message+0);   //0x00
	lds R2,_MenuName0_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 3141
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
	.dbline 3143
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
	.dbline 3145
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuName0_Message+3);   //12
	lds R2,_MenuName0_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 3146
; 			   }
	xjmp L303
L3238:
	.dbline 3147
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L3270
X227:
	.dbline 3147
	.dbline 3148
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 3149
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3150
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 3152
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
	.dbline 3153
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3155
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName0_Message+4); //chC
	lds R2,_MenuName0_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 3156
; 			   MOb_buffer[9].buffer[1] = *(MenuName0_Message+5); //cha
	lds R2,_MenuName0_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 3157
; 			   MOb_buffer[9].buffer[2] = *(MenuName0_Message+6); //chr
	lds R2,_MenuName0_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 3158
; 		 	   MOb_buffer[9].buffer[3] = *(MenuName0_Message+7); //chd
	lds R2,_MenuName0_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 3159
; 			   MOb_buffer[9].buffer[4] = *(MenuName0_Message+8); //SPACE
	lds R2,_MenuName0_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 3160
; 			   MOb_buffer[9].buffer[5] = *(MenuName0_Message+9); //chS
	lds R2,_MenuName0_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 3161
; 			   MOb_buffer[9].buffer[6] = *(MenuName0_Message+10); //cht
	lds R2,_MenuName0_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 3162
; 			   MOb_buffer[9].buffer[7] = *(MenuName0_Message+11); //cha
	lds R2,_MenuName0_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 3163
; 			   } 
	xjmp L303
L3270:
	.dbline 3164
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	breq X341
	xjmp L303
X341:
X228:
	.dbline 3164
	.dbline 3165
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 3166
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 3167
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3169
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
	.dbline 3171
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName0_Message+12); //cht
	lds R2,_MenuName0_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 3172
; 			   MOb_buffer[9].buffer[1] = *(MenuName0_Message+13); //chu
	lds R2,_MenuName0_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 3173
; 			   MOb_buffer[9].buffer[2] = *(MenuName0_Message+14); //chs
	lds R2,_MenuName0_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 3174
; 			   MOb_buffer[9].buffer[3] = *(MenuName0_Message+15); //NULL
	lds R2,_MenuName0_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 3175
; 			   }
	.dbline 3176
; 			}
	xjmp L303
L3232:
	.dbline 3179
; 		
; 		 
; 		 else{
	.dbline 3180
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 3181
; 			  }
	.dbline 3182
; 		 break;
	xjmp L303
L3320:
	.dbline 3184
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3185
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
	.dbline 3185
	.dbline 3186
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X344
	xjmp L3327
X344:
X231:
	.dbline 3186
	.dbline 3187
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 3188
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3189
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 3191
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
	.dbline 3192
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3195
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
	.dbline 3196
; 		 	   MOb_buffer[9].buffer[1] = (Menu0OID.length & 0x00FF);
	lds R24,_Menu0OID
	lds R25,_Menu0OID+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 3198
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Menu0OID.CRC & 0xFF00) >> 8); 
	lds R24,_Menu0OID+2
	lds R25,_Menu0OID+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 3199
; 		 	   MOb_buffer[9].buffer[3] = (Menu0OID.CRC & 0x00FF);
	lds R24,_Menu0OID+2
	lds R25,_Menu0OID+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 3201
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Menu0OID_Message+0);   //0x00
	lds R2,_Menu0OID_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 3203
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
	.dbline 3205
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
	.dbline 3207
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(Menu0OID_Message+3);   //4
	lds R2,_Menu0OID_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 3208
; 			   }
	xjmp L303
L3327:
	.dbline 3209
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X345
	xjmp L303
X345:
X232:
	.dbline 3209
	.dbline 3210
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 3211
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3212
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3214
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
	.dbline 3216
; 			  
; 			   MOb_buffer[9].buffer[0] = *(Menu0OID_Message+4); //0x01
	lds R2,_Menu0OID_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 3217
; 			   MOb_buffer[9].buffer[1] = *(Menu0OID_Message+5); //0x05
	lds R2,_Menu0OID_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 3218
; 			   MOb_buffer[9].buffer[2] = *(Menu0OID_Message+6); //0x01
	lds R2,_Menu0OID_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 3219
; 			   MOb_buffer[9].buffer[3] = *(Menu0OID_Message+7); //0x06
	lds R2,_Menu0OID_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 3220
; 			   MOb_buffer[9].buffer[4] = *(Menu0OID_Message+8); //0x01
	lds R2,_Menu0OID_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 3221
; 			   MOb_buffer[9].buffer[5] = *(Menu0OID_Message+9); //0x07
	lds R2,_Menu0OID_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 3222
; 			   MOb_buffer[9].buffer[6] = *(Menu0OID_Message+10); //0x01
	lds R2,_Menu0OID_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 3223
; 			   MOb_buffer[9].buffer[7] = *(Menu0OID_Message+11); //0x08
	lds R2,_Menu0OID_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 3224
; 			   }
	.dbline 3225
; 			}
	xjmp L303
L3321:
	.dbline 3226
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
	.dbline 3226
	.dbline 3227
; 		 	length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3228
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 3229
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
	.dbline 3230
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
	.dbline 3231
; 		 	MOb_buffer[9].buffer[3] = 0x02; // number of objects in submenu is 2
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 3232
; 			MOb_buffer[9].buffer[4] = 0x02;
	sts _MOb_buffer+126+6+4,R24
	.dbline 3233
; 		 	MOb_buffer[9].buffer[5] = 0x01; // the first 0x0201
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 3234
; 			MOb_buffer[9].buffer[6] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+6,R24
	.dbline 3235
; 		 	MOb_buffer[9].buffer[7] = 0x02; // the second 0x0202
	sts _MOb_buffer+126+6+7,R24
	.dbline 3236
; 			}
	xjmp L303
L3392:
	.dbline 3237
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
	.dbline 3237
	.dbline 3245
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
	.dbline 3245
	.dbline 3246
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 3247
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3248
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 3250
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
	.dbline 3251
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3254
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
	.dbline 3255
; 		 	   MOb_buffer[9].buffer[1] = (Menu1OID.length & 0x00FF);
	lds R24,_Menu1OID
	lds R25,_Menu1OID+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 3257
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Menu1OID.CRC & 0xFF00) >> 8); 
	lds R24,_Menu1OID+2
	lds R25,_Menu1OID+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 3258
; 		 	   MOb_buffer[9].buffer[3] = (Menu1OID.CRC & 0x00FF);
	lds R24,_Menu1OID+2
	lds R25,_Menu1OID+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 3260
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Menu1OID_Message+0);   //0x00
	lds R2,_Menu1OID_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 3262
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
	.dbline 3264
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
	.dbline 3266
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(Menu1OID_Message+3);   //4
	lds R2,_Menu1OID_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 3267
; 			   }
	xjmp L303
L3431:
	.dbline 3268
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X350
	xjmp L303
X350:
X238:
	.dbline 3268
	.dbline 3269
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 3270
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3271
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3273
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
	.dbline 3275
; 			  
; 			   MOb_buffer[9].buffer[0] = *(Menu1OID_Message+4); //0x03
	lds R2,_Menu1OID_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 3276
; 			   MOb_buffer[9].buffer[1] = *(Menu1OID_Message+5); //0x01
	lds R2,_Menu1OID_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 3277
; 			   MOb_buffer[9].buffer[2] = *(Menu1OID_Message+6); //0x03
	lds R2,_Menu1OID_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 3278
; 			   MOb_buffer[9].buffer[3] = *(Menu1OID_Message+7); //0x02
	lds R2,_Menu1OID_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 3279
; 			   MOb_buffer[9].buffer[4] = *(Menu1OID_Message+8); //0x03
	lds R2,_Menu1OID_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 3280
; 			   MOb_buffer[9].buffer[5] = *(Menu1OID_Message+9); //0x03
	lds R2,_Menu1OID_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 3281
; 			   MOb_buffer[9].buffer[6] = *(Menu1OID_Message+10); //0x03
	lds R2,_Menu1OID_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 3282
; 			   MOb_buffer[9].buffer[7] = *(Menu1OID_Message+11); //0x04
	lds R2,_Menu1OID_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 3283
; 			   }
	.dbline 3284
; 			}
	xjmp L303
L3425:
	.dbline 3286
; 		
; 		 else {
	.dbline 3287
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 3288
; 			  } 
	.dbline 3289
; 		 break;
	xjmp L303
L3496:
	.dbline 3291
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3292
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3293
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3295
; 		 // return code
; 		 MOb_buffer[9].buffer[0] = 0x00; 
	sts _MOb_buffer+126+6,R2
	.dbline 3296
; 		 reboot_device = YES;
	sts _reboot_device,R24
	.dbline 3297
; 		 break;
	xjmp L303
L302:
	.dbline 3300
; 	
; 	default:
; 	 	ERROR_LED_ON;
	sbi 0x5,1
	.dbline 3301
; 		}
L303:
	.dbline -2
L301:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r MOB_index 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\working\CAN.c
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
