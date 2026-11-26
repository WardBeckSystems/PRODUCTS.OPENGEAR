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
	.dbline 167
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
; char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 6, 0x02, 0x01, 0x02, 0x02, 0x03, 0x01, 0x03, 0x02,
; 	 					    0x03, 0x03, 0x03, 0x04}; 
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
	.dbline 168
;  if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
	lds R24,225
	andi R24,64
	cpi R24,64
	brne L4
X0:
	.dbline 168
	.dbline 169
;  	CANPAGE = (0x0E << 4);		// select MOb14
	ldi R24,224
	sts 237,R24
	.dbline 170
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 171
; 	CANRX(14);
	ldi R16,14
	xcall _CANRX
	.dbline 172
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 173
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 174
; 	}
	xjmp L5
L4:
	.dbline 175
;  else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
	lds R24,225
	andi R24,32
	cpi R24,32
	brne L6
X1:
	.dbline 175
	.dbline 176
;  	CANPAGE = (0x0D << 4);		// select MOb13
	ldi R24,208
	sts 237,R24
	.dbline 177
; 	CANSTMOB = 0x00;   			// reset MOb13 status
	clr R2
	sts 238,R2
	.dbline 178
; 	CANRX(13);
	ldi R16,13
	xcall _CANRX
	.dbline 179
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 180
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 181
; 	}
	xjmp L7
L6:
	.dbline 182
;  else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
	lds R24,225
	andi R24,16
	cpi R24,16
	brne L8
X2:
	.dbline 182
	.dbline 183
;  	CANPAGE = (0x0C << 4);		// select MOb12
	ldi R24,192
	sts 237,R24
	.dbline 184
; 	CANSTMOB = 0x00;   			// reset MOb12 status
	clr R2
	sts 238,R2
	.dbline 185
; 	CANRX(12);
	ldi R16,12
	xcall _CANRX
	.dbline 186
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 187
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 188
; 	}
	xjmp L9
L8:
	.dbline 189
;  else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
	lds R24,225
	andi R24,8
	cpi R24,8
	brne L10
X3:
	.dbline 189
	.dbline 190
;  	CANPAGE = (0x0B << 4);		// select MOb11
	ldi R24,176
	sts 237,R24
	.dbline 191
; 	CANSTMOB = 0x00;   			// reset MOb11 status
	clr R2
	sts 238,R2
	.dbline 192
; 	CANRX(11);
	ldi R16,11
	xcall _CANRX
	.dbline 193
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 194
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 195
; 	}
	xjmp L11
L10:
	.dbline 196
;  else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
	lds R24,225
	andi R24,4
	cpi R24,4
	brne L12
X4:
	.dbline 196
	.dbline 197
;  	CANPAGE = (0x0A << 4);		// select MOb10
	ldi R24,160
	sts 237,R24
	.dbline 198
; 	CANSTMOB = 0x00;   			// reset MOb10 status
	clr R2
	sts 238,R2
	.dbline 199
; 	CANRX(10);
	ldi R16,10
	xcall _CANRX
	.dbline 200
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 201
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 202
; 	}
	xjmp L13
L12:
	.dbline 210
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
	.dbline 210
	.dbline 211
;  	CANPAGE = (0x08 << 4);		// select MOb8
	ldi R24,128
	sts 237,R24
	.dbline 212
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 213
; 	CANRX(8);
	ldi R16,8
	xcall _CANRX
	.dbline 214
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 216
; 	//CANTX(9);
; 	}
	xjmp L15
L14:
	.dbline 217
;  else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
	lds R24,224
	andi R24,128
	cpi R24,128
	brne L16
X6:
	.dbline 217
	.dbline 218
;  	CANPAGE = (0x07 << 4);		// select MOb7
	ldi R24,112
	sts 237,R24
	.dbline 219
; 	CANSTMOB = 0x00;   			// reset MOb7 status
	clr R2
	sts 238,R2
	.dbline 220
; 	CANRX(7);
	ldi R16,7
	xcall _CANRX
	.dbline 221
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 223
; 	//CANTX(9);
; 	}
	xjmp L17
L16:
	.dbline 224
;  else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
	lds R24,224
	andi R24,64
	cpi R24,64
	brne L18
X7:
	.dbline 224
	.dbline 225
;  	CANPAGE = (0x06 << 4);		// select MOb6
	ldi R24,96
	sts 237,R24
	.dbline 226
; 	CANSTMOB = 0x00;   			// reset MOb6 status
	clr R2
	sts 238,R2
	.dbline 227
; 	CANRX(6);
	ldi R16,6
	xcall _CANRX
	.dbline 228
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 230
; 	//CANTX(9);
; 	}
	xjmp L19
L18:
	.dbline 231
;  else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
	lds R24,224
	andi R24,32
	cpi R24,32
	brne L20
X8:
	.dbline 231
	.dbline 232
;  	CANPAGE = (0x05 << 4);		// select MOb5
	ldi R24,80
	sts 237,R24
	.dbline 233
; 	CANSTMOB = 0x00;   			// reset MOb5 status
	clr R2
	sts 238,R2
	.dbline 234
; 	CANRX(5);
	ldi R16,5
	xcall _CANRX
	.dbline 235
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 237
; 	//CANTX(9);
; 	}
	xjmp L21
L20:
	.dbline 238
;  else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
	lds R24,224
	andi R24,16
	cpi R24,16
	brne L22
X9:
	.dbline 238
	.dbline 239
;  	CANPAGE = (0x04 << 4);		// select MOb4
	ldi R24,64
	sts 237,R24
	.dbline 240
; 	CANSTMOB = 0x00;   			// reset MOb4 status
	clr R2
	sts 238,R2
	.dbline 241
; 	CANRX(4);
	ldi R16,4
	xcall _CANRX
	.dbline 242
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 244
; 	//CANTX(9);
; 	}
	xjmp L23
L22:
	.dbline 245
;  else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
	lds R24,224
	andi R24,8
	cpi R24,8
	brne L24
X10:
	.dbline 245
	.dbline 246
;  	CANPAGE = (0x03 << 4);		// select MOb3
	ldi R24,48
	sts 237,R24
	.dbline 247
; 	CANSTMOB = 0x00;   			// reset MOb3 status
	clr R2
	sts 238,R2
	.dbline 248
; 	CANRX(3);
	ldi R16,3
	xcall _CANRX
	.dbline 249
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 251
; 	//CANTX(9);
; 	}
	xjmp L25
L24:
	.dbline 252
;  else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
	lds R24,224
	andi R24,4
	cpi R24,4
	brne L26
X11:
	.dbline 252
	.dbline 253
;  	CANPAGE = (0x02 << 4);		// select MOb2
	ldi R24,32
	sts 237,R24
	.dbline 254
; 	CANSTMOB = 0x00;   			// reset MOb2 status
	clr R2
	sts 238,R2
	.dbline 255
; 	CANRX(2);
	ldi R16,2
	xcall _CANRX
	.dbline 256
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 257
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 258
; 	}
	xjmp L27
L26:
	.dbline 259
;  else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	brne L28
X12:
	.dbline 259
	.dbline 260
;  	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 261
; 	CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 262
; 	CANRX(1);
	ldi R16,1
	xcall _CANRX
	.dbline 263
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 264
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 265
; 	}
	xjmp L29
L28:
	.dbline 266
;  else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	brne L30
X13:
	.dbline 266
	.dbline 267
;  	CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 268
; 	CANSTMOB = 0x00;   			// reset MOb0 status
	sts 238,R2
	.dbline 269
; 	CANRX(0);
	clr R16
	xcall _CANRX
	.dbline 270
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 271
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 272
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
	.dbline 277
; }
; 
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier)
; {
	.dbline 278
;  unsigned char message_length = 0;
	clr R22
	.dbline 279
;  unsigned char i = 0;
	clr R20
	.dbline 281
;   
;  message_length = (CANCDMOB & 0x0F);
	lds R22,239
	andi R22,15
	.dbline 282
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
	.dbline 284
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
	.dbline 284
	.dbline 286
;  //if (message_length != 0){
;   	 allow_tx = YES;
	ldi R24,1
	sts _allow_tx,R24
	.dbline 287
; 	 ERROR_LED_OFF;
	cbi 0x5,1
	.dbline 288
; 	 command_response = YES;
	sts _command_response,R24
	.dbline 289
; 	 COM_ACTIVITY_LED_ON;
	sbi 0x5,0
	.dbline 291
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
	.dbline 293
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
	.dbline 294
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
	.dbline 295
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
	.dbline 296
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
	.dbline 297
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
	.dbline 299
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
	.dbline 300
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
	.dbline 302
; 	 
; 	 message_test_buffer[message_index] = message_type;
	ldi R24,<_message_test_buffer
	ldi R25,>_message_test_buffer
	lds R30,_message_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 303
; 	 if (message_index < (sizeof(message_test_buffer)))
	lds R24,_message_index
	cpi R24,100
	brsh L44
X16:
	.dbline 304
; 	 	message_index++;
	subi R24,255    ; addi 1
	sts _message_index,R24
	xjmp L45
L44:
	.dbline 306
; 	 else
; 	 	 message_index = 0;
	clr R2
	sts _message_index,R2
L45:
	.dbline 308
; 	 
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	clr R20
	xjmp L49
L46:
	.dbline 308
	.dbline 309
; 	   	  WDR();
	wdr
	.dbline 310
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
	.dbline 311
; 		  }
L47:
	.dbline 308
	inc R20
L49:
	.dbline 308
	cpi R20,8
	brlo L46
X17:
	.dbline 312
; 	 for (i = 0; i < message_length; i++){
	clr R20
	xjmp L54
L51:
	.dbline 312
	.dbline 313
; 	   	  WDR();
	wdr
	.dbline 314
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R20
	sts 237,R2
	.dbline 315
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
	.dbline 316
; 		  }
L52:
	.dbline 312
	inc R20
L54:
	.dbline 312
	cp R20,R22
	brlo L51
X18:
	.dbline 318
; 	 
; 	 DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	mov R16,R10
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 319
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
	.dbline 342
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
	.dbline 346
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L60
L57:
	.dbline 346
	.dbline 347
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
	.dbline 348
; 	 temp = data[ix];
	movw R30,R20
	add R30,R12
	adc R31,R13
	ldd R22,z+0
	.dbline 349
; 	 }
L58:
	.dbline 346
	subi R20,255  ; offset = 1
	sbci R21,255
L60:
	.dbline 346
	cp R20,R14
	cpc R21,R15
	brlt L57
X21:
	.dbline 350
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
	.dbline 354
; }
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 355
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 355
	clr R18
	xjmp L63
L62:
	.dbline 356
;  while (i < 2){   //RX MObs
	.dbline 357
;  	 WDR();
	wdr
	.dbline 359
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 361
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 363
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 370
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
	.dbline 371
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
	.dbline 372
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
	.dbline 373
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
	.dbline 374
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
	.dbline 377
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
	.dbline 386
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
	.dbline 392
; 	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  //CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
; 	  	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 393
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 395
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 398
; 	 //CANIDM4 = 0xFF;
;  	 //CANIDM3 = 0xFF;
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 401
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 WDR();
	wdr
	.dbline 404
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 405
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 407
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 408
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 410
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 411
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 413
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L74
L71:
	.dbline 414
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L72:
	.dbline 413
	inc R18
L74:
	.dbline 413
	cpi R18,8
	brlo L71
X22:
	.dbline 415
;  	 i++;
	inc R16
	.dbline 416
; 	 }
L63:
	.dbline 356
	cpi R16,2
	brsh X30
	xjmp L62
X30:
X23:
	xjmp L76
L75:
	.dbline 419
;  
;  #ifdef RECEIVE_MOB
;  while (i < 10){  //TX MObs
	.dbline 420
;  	 WDR();
	wdr
	.dbline 422
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 424
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 426
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x46;
	ldi R24,70
	sts 239,R24
	.dbline 433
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
	.dbline 434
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
	.dbline 435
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
	.dbline 436
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 437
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
	.dbline 438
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
	.dbline 441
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
	.dbline 444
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
	.dbline 447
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
	.dbline 450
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
	.dbline 458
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
	.dbline 459
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 460
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 461
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 463
; 	 
; 	 WDR();
	wdr
	.dbline 466
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 467
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 469
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 470
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 472
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 473
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 475
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L92
L89:
	.dbline 476
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L90:
	.dbline 475
	inc R18
L92:
	.dbline 475
	cpi R18,8
	brlo L89
X24:
	.dbline 477
;      i++;
	inc R16
	.dbline 478
;  	 }
L76:
	.dbline 419
	cpi R16,10
	brsh X31
	xjmp L75
X31:
X25:
	xjmp L94
L93:
	.dbline 481
;   #endif
;   
;   while (i < (NO_MOb_buffers-1)){  //RX MObs
	.dbline 482
;  	 WDR();
	wdr
	.dbline 484
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 486
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 488
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 495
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
	.dbline 496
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
	.dbline 497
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
	.dbline 498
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
	.dbline 499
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
	.dbline 500
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 510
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
	.dbline 520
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
	.dbline 523
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 524
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 526
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 529
; 	 
; 	 
; 	 WDR();
	wdr
	.dbline 532
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 533
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 535
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 536
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 538
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 539
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 541
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L105
L102:
	.dbline 542
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L103:
	.dbline 541
	inc R18
L105:
	.dbline 541
	cpi R18,8
	brlo L102
X26:
	.dbline 543
;      i++;
	inc R16
	.dbline 544
;  	 }
L94:
	.dbline 481
	cpi R16,14
	brsh X32
	xjmp L93
X32:
X27:
	xjmp L107
L106:
	.dbline 546
; 	 
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 547
;  	 WDR();
	wdr
	.dbline 549
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 551
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 553
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 560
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
	.dbline 561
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
	.dbline 562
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
	.dbline 563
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
	.dbline 564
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
	.dbline 565
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 575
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
	.dbline 585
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
	.dbline 588
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 589
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 591
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 594
; 	 
; 	 
; 	 WDR();
	wdr
	.dbline 597
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 598
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 600
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 601
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 603
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 604
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 606
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L118
L115:
	.dbline 607
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L116:
	.dbline 606
	inc R18
L118:
	.dbline 606
	cpi R18,8
	brlo L115
X28:
	.dbline 608
;      i++;
	inc R16
	.dbline 609
;  	 }
L107:
	.dbline 546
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
	.dbline 614
; 
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 617
;  unsigned char temp;
;  
;  CANreset();
	xcall _CANreset
	.dbline 618
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 621
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 622
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 624
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 627
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 629
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 631
;  // CAN General Interrupt Table
;  CANGIT = 0x80;	//pg 253
	ldi R24,128
	sts 218,R24
	.dbline 633
;  // CAN General Interrupt Enable Register
;  CANGIE = 0xA0; 	//pg 253
	ldi R24,160
	sts 219,R24
	.dbline 635
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 636
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 637
;  CANBT3 = 0x13;
	ldi R24,19
	sts 228,R24
	.dbline 651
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
	.dbline 657
;    
;       
; }
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 660
;    unsigned char temp;
;    
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 661
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 662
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
	.dbline 664
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 665
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 666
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
	.dbline 668
;    
;    temp = sizeof(MenuName0_Message);
	ldi R20,16
	.dbline 669
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 670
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
	.dbline 672
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,18
	.dbline 673
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 674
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
	.dbline 676
;    
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 677
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 678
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
	.dbline 680
; 
;    temp = sizeof(Menu1OID_Message);
	.dbline 681
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 682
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
	.dbline 684
; 
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,16
	.dbline 685
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 686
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
	.dbline 688
;    
;    temp = sizeof(Parameter1_Message);
	ldi R20,38
	.dbline 689
;    Parameter1.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter1+1,R3
	sts _Parameter1,R2
	.dbline 690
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
	.dbline 692
;    
;    temp = sizeof(Parameter2_Message);
	.dbline 693
;    Parameter2.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2+1,R3
	sts _Parameter2,R2
	.dbline 694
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
	.dbline 696
;    
;    temp = sizeof(Parameter3_Message);
	ldi R20,58
	.dbline 697
;    Parameter3.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter3+1,R3
	sts _Parameter3,R2
	.dbline 698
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
	.dbline 700
;    
;    temp = sizeof(Parameter4_Message);
	.dbline 701
;    Parameter4.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter4+1,R3
	sts _Parameter4,R2
	.dbline 702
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
	.dbline 704
;    
;    temp = sizeof(Parameter5_Message);
	ldi R20,41
	.dbline 705
;    Parameter5.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter5+1,R3
	sts _Parameter5,R2
	.dbline 706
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
	.dbline 708
;    
;    temp = sizeof(Parameter6_Message);
	.dbline 709
;    Parameter6.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter6+1,R3
	sts _Parameter6,R2
	.dbline 710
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
	.dbline 797
;    
;  }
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
	.dbline 798
;  unsigned char message_length = 6;
	ldi R20,6
	.dbline 799
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 799
	clr R12
	.dbline 802
;  
; // j = NO_TX_MObs;
;  if (allow_tx == YES){
	lds R24,_allow_tx
	cpi R24,1
	breq X37
	xjmp L135
X37:
X34:
	.dbline 802
	.dbline 803
;  	 WDR();
	wdr
	.dbline 805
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
	.dbline 806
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
	.dbline 807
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
	.dbline 808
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
	.dbline 810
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
	.dbline 811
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
	.dbline 815
; 		
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 817
; 	 
;    	  for (i = 0; i < length; i++){
	xjmp L145
L142:
	.dbline 817
	.dbline 818
; 	   	  WDR();
	wdr
	.dbline 819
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
	.dbline 820
; 	  	  }
L143:
	.dbline 817
	inc R10
L145:
	.dbline 817
	lds R2,_length
	cp R10,R2
	brlo L142
X35:
	.dbline 823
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
	.dbline 826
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
	.dbline 829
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
	.dbline 832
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
	.dbline 837
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 838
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
	xjmp L154
L153:
	.dbline 841
; 	  
; 	  while ((CANSTMOB & BIT6) == 0x00)
; 	  		WDR();
	wdr
L154:
	.dbline 840
	lds R2,238
	sbrs R2,6
	rjmp L153
X36:
	.dbline 843
; 	
; 	  allow_tx = NO;
	clr R2
	sts _allow_tx,R2
	.dbline 844
; 	}
L135:
	.dbline -2
L134:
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
	.dbline 848
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 849
;  if (allow_tx == NO){
	lds R2,_allow_tx
	tst R2
	breq X50
	xjmp L157
X50:
X38:
	.dbline 849
	.dbline 851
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
	brsh X51
	xjmp L159
X51:
X39:
	.dbline 851
	.dbline 852
; 	   allow_tx = YES;
	ldi R24,1
	sts _allow_tx,R24
	.dbline 854
; 	   //if ((frame_count == 0) && (initial_start == NO)){
; 	   if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X52
	xjmp L161
X52:
X40:
	.dbline 854
	.dbline 855
;     		COM_ACTIVITY_LED_ON;
	sbi 0x5,0
	.dbline 856
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 858
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 860
; 			
; 			if (parameter_refresh == AES1_LOCK){ 
	lds R2,_parameter_refresh
	tst R2
	brne L163
X41:
	.dbline 860
	.dbline 861
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 862
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 863
; 		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 865
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[9].buffer[1] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+1,R24
	.dbline 866
; 			   MOb_buffer[9].buffer[2] = 0x01;
	ldi R24,1
	sts _MOb_buffer+126+6+2,R24
	.dbline 868
; 			   // data field length  = 2
; 		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 870
; 		 	   // value
; 		 	   if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L176
X42:
	.dbline 870
	.dbline 871
; 			   	  MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 872
; 			   	  MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 873
; 			   	  }
	xjmp L164
L176:
	.dbline 874
; 			   else{
	.dbline 875
; 			      MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 876
; 			   	  MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
	sts _MOb_buffer+126+6+5,R2
	.dbline 877
; 			   	  }
	.dbline 878
; 			   }
	xjmp L164
L163:
	.dbline 880
; 			
; 			else if (parameter_refresh == AES2_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,1
	brne L190
X43:
	.dbline 880
	.dbline 881
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 882
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 883
; 		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 885
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[9].buffer[1] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+1,R24
	.dbline 886
; 			   MOb_buffer[9].buffer[2] = 0x02;
	sts _MOb_buffer+126+6+2,R24
	.dbline 888
; 			   // data field length  = 2
; 		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	sts _MOb_buffer+126+6+3,R24
	.dbline 890
; 		 	   // value
; 		 	   if (aes2_lock != NO_LOCK){  // AES1
	lds R2,_aes2_lock
	tst R2
	breq L203
X44:
	.dbline 890
	.dbline 891
; 			   	  MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 892
; 			   	  MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 893
; 			   	  }
	xjmp L191
L203:
	.dbline 894
; 			   else{
	.dbline 895
; 			      MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 896
; 			   	  MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
	sts _MOb_buffer+126+6+5,R2
	.dbline 897
; 			   	  }
	.dbline 898
; 			   }
	xjmp L191
L190:
	.dbline 900
; 			
; 			else if (parameter_refresh == EQ1_ENABLE){ 
	lds R24,_parameter_refresh
	cpi R24,2
	brne L217
X45:
	.dbline 900
	.dbline 901
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 902
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 903
; 		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 905
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[9].buffer[1] = 0x03;
	ldi R24,3
	sts _MOb_buffer+126+6+1,R24
	.dbline 906
; 			   MOb_buffer[9].buffer[2] = 0x03;
	sts _MOb_buffer+126+6+2,R24
	.dbline 908
; 			   // data field length  = 2
; 		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 910
; 		 	   // value
; 		 	   if (eq1_active == YES){  // EQ1
	lds R24,_eq1_active
	cpi R24,1
	brne L230
X46:
	.dbline 910
	.dbline 911
; 			   	  MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 912
; 			   	  MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 913
; 			   	  }
	xjmp L218
L230:
	.dbline 914
; 			   else{
	.dbline 915
; 			      MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 916
; 			   	  MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 917
; 			   	  }
	.dbline 918
; 			   }
	xjmp L218
L217:
	.dbline 920
; 			
; 			else if (parameter_refresh == EQ2_ENABLE){ 
	lds R24,_parameter_refresh
	cpi R24,3
	brne L244
X47:
	.dbline 920
	.dbline 921
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 922
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 923
; 		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 925
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[9].buffer[1] = 0x03;
	ldi R24,3
	sts _MOb_buffer+126+6+1,R24
	.dbline 926
; 			   MOb_buffer[9].buffer[2] = 0x04;
	ldi R24,4
	sts _MOb_buffer+126+6+2,R24
	.dbline 928
; 			   // data field length  = 2
; 		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 930
; 		 	   // value
; 		 	   if (eq2_active == YES){  // EQ2
	lds R24,_eq2_active
	cpi R24,1
	brne L257
X48:
	.dbline 930
	.dbline 931
; 			   	  MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 932
; 			   	  MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 933
; 			   	  }
	xjmp L258
L257:
	.dbline 934
; 			   else{
	.dbline 935
; 			      MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 936
; 			   	  MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 937
; 			   	  }
L258:
	.dbline 938
; 			   }
L244:
L218:
L191:
L164:
	.dbline 940
; 			            
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 941
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 943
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
	.dbline 944
; 			initial_start = YES;
	sts _initial_start,R24
	.dbline 946
; 			
; 			CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 947
; 	   		time_elasped = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	sts _time_elasped+1,R21
	sts _time_elasped,R20
	sts _time_elasped+2+1,R23
	sts _time_elasped+2,R22
	.dbline 949
; 	   
; 	   		}
	xjmp L158
L161:
	.dbline 950
; 	   else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L158
X49:
	.dbline 950
	.dbline 951
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 953
; 			
; 			CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 954
; 	   		time_elasped = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	sts _time_elasped+1,R21
	sts _time_elasped,R20
	sts _time_elasped+2+1,R23
	sts _time_elasped+2,R22
	.dbline 956
; 	   
; 			}
	.dbline 975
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
	xjmp L158
L159:
	.dbline 976
;     else{
	.dbline 977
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
	.dbline 978
; 	   COM_ACTIVITY_LED_OFF;
	cbi 0x5,0
	.dbline 979
; 	   }
	.dbline 980
; 	}
	xjmp L158
L157:
	.dbline 982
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
L158:
	.dbline -2
L156:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
;      MOB_index -> R16
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset300C
	.dbline -1
	.dbline 986
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 987
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 988
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,69
	ldi R30,0
	cpc R21,R30
	breq L277
X53:
	cpi R20,70
	ldi R30,0
	cpc R21,R30
	brne X165
	xjmp L286
X165:
X54:
	cpi R20,71
	ldi R30,0
	cpc R21,R30
	brne X166
	xjmp L375
X166:
X55:
	cpi R20,73
	ldi R30,0
	cpc R21,R30
	brne X167
	xjmp L1638
X167:
X56:
	cpi R20,80
	ldi R30,0
	cpc R21,R30
	brne X168
	xjmp L1833
X168:
X57:
	cpi R20,81
	ldi R30,0
	cpc R21,R30
	brne X169
	xjmp L1966
X169:
X58:
	cpi R20,82
	ldi R30,0
	cpc R21,R30
	brne X170
	xjmp L1995
X170:
X59:
	cpi R20,83
	ldi R30,0
	cpc R21,R30
	brne X171
	xjmp L2260
X171:
X60:
	xjmp L274
L277:
	.dbline 990
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 991
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 994
; 		 
; 		 // return code
; 		 MOb_buffer[9].buffer[0] = 0x00; 
	sts _MOb_buffer+126+6,R2
	.dbline 996
; 		 // number of parameters = 0x0001
; 		 MOb_buffer[9].buffer[1] = 0x00; 
	sts _MOb_buffer+126+6+1,R2
	.dbline 997
; 		 MOb_buffer[9].buffer[2] = 0x06;
	ldi R24,6
	sts _MOb_buffer+126+6+2,R24
	.dbline 999
; 		 //MOb_buffer[9].buffer[2] = 0x02; 
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1001
; 		  
; 		 break;
	xjmp L275
L286:
	.dbline 1003
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1005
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
	breq X172
	xjmp L287
X172:
X61:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X173
	xjmp L287
X173:
X62:
	.dbline 1005
	.dbline 1021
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
	breq X174
	xjmp L293
X174:
X63:
	.dbline 1021
	.dbline 1022
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1023
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1025
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParamOIDS.length & 0xFF00) >> 8); 
	lds R24,_ParamOIDS
	lds R25,_ParamOIDS+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1026
; 		 	   MOb_buffer[9].buffer[1] = (ParamOIDS.length & 0x00FF);
	lds R24,_ParamOIDS
	lds R25,_ParamOIDS+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1028
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParamOIDS.CRC & 0xFF00) >> 8); 
	lds R24,_ParamOIDS+2
	lds R25,_ParamOIDS+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1029
; 		 	   MOb_buffer[9].buffer[3] = (ParamOIDS.CRC & 0x00FF);
	lds R24,_ParamOIDS+2
	lds R25,_ParamOIDS+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1031
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParamOIDS_Message+0);   //0x00
	lds R2,_ParamOIDS_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1033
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
	.dbline 1034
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
	.dbline 1036
; 			   // number of oids returned
; 		 	   MOb_buffer[9].buffer[7] = *(ParamOIDS_Message+3);   //6
	lds R2,_ParamOIDS_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1037
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1039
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
	.dbline 1040
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1042
; 			   
; 			   }
	xjmp L275
L293:
	.dbline 1043
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L325
X64:
	.dbline 1043
	.dbline 1044
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1045
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1047
; 		 	   
; 			   MOb_buffer[9].buffer[0] = *(ParamOIDS_Message+4); //0x02
	lds R2,_ParamOIDS_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1048
; 			   MOb_buffer[9].buffer[1] = *(ParamOIDS_Message+5); //0x01
	lds R2,_ParamOIDS_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1050
; 		 	   
; 			   MOb_buffer[9].buffer[2] = *(ParamOIDS_Message+6); //0x02
	lds R2,_ParamOIDS_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1051
; 			   MOb_buffer[9].buffer[3] = *(ParamOIDS_Message+7); //0x02
	lds R2,_ParamOIDS_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1053
; 		 	   
; 			   MOb_buffer[9].buffer[4] = *(ParamOIDS_Message+8); //0x03
	lds R2,_ParamOIDS_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1054
; 		 	   MOb_buffer[9].buffer[5] = *(ParamOIDS_Message+9); //0x01
	lds R2,_ParamOIDS_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1056
; 			   
; 			   MOb_buffer[9].buffer[6] = *(ParamOIDS_Message+10); //0x03
	lds R2,_ParamOIDS_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1057
; 			   MOb_buffer[9].buffer[7] = *(ParamOIDS_Message+11); //0x02
	lds R2,_ParamOIDS_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1058
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1060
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
	.dbline 1061
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1063
; 			   
; 			   }
	xjmp L275
L325:
	.dbline 1064
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	breq X175
	xjmp L275
X175:
X65:
	.dbline 1064
	.dbline 1065
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1066
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 1067
; 		 	   MOb_buffer[9].buffer[0] = *(ParamOIDS_Message+12); //0x03
	lds R2,_ParamOIDS_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1068
; 			   MOb_buffer[9].buffer[1] = *(ParamOIDS_Message+13); //0x03
	lds R2,_ParamOIDS_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1070
; 			   
; 			   MOb_buffer[9].buffer[2] = *(ParamOIDS_Message+14); //0x03
	lds R2,_ParamOIDS_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1071
; 			   MOb_buffer[9].buffer[3] = *(ParamOIDS_Message+15); //0x04
	lds R2,_ParamOIDS_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1073
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1075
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
	.dbline 1077
; 			   
; 			   }
	.dbline 1080
; 		    
; 			
; 			}
	xjmp L275
L287:
	.dbline 1082
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 1083
; 		 break;
	xjmp L275
L375:
	.dbline 1085
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1087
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
	breq X176
	xjmp L376
X176:
X66:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R2
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X177
	xjmp L376
X177:
X67:
	.dbline 1087
	.dbline 1088
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X178
	xjmp L382
X178:
X68:
	.dbline 1088
	.dbline 1089
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1090
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1092
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter1.length & 0xFF00) >> 8); 
	lds R24,_Parameter1
	lds R25,_Parameter1+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1093
; 		 	   MOb_buffer[9].buffer[1] = (Parameter1.length & 0x00FF);
	lds R24,_Parameter1
	lds R25,_Parameter1+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1095
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter1.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter1+2
	lds R25,_Parameter1+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1096
; 		 	   MOb_buffer[9].buffer[3] = (Parameter1.CRC & 0x00FF);
	lds R24,_Parameter1+2
	lds R25,_Parameter1+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1098
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+0);   //0x00
	lds R2,_Parameter1_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1100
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
	.dbline 1101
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
	.dbline 1103
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter1_Message+3);   //13
	lds R2,_Parameter1_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1104
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1106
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
	.dbline 1107
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1109
; 			   
; 			   }
	xjmp L275
L382:
	.dbline 1110
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L414
X69:
	.dbline 1110
	.dbline 1111
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1112
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1114
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter1_Message+4); //0x01
	lds R2,_Parameter1_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1116
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+5); //INT16_PARAM_TYPE
	lds R2,_Parameter1_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1118
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter1_Message+6); //INT16_PARAM_SIZE
	lds R2,_Parameter1_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1120
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter1_Message+7); //ACCESS_READONLY
	lds R2,_Parameter1_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1122
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+8); //0x00
	lds R2,_Parameter1_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1124
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+9); //WIDGET_NONE
	lds R2,_Parameter1_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1126
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+10); //5
	lds R2,_Parameter1_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1128
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+11); //chA
	lds R2,_Parameter1_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1129
; 			   frame_count = 2;
	ldi R24,2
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
	xjmp L275
L414:
	.dbline 1135
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L447
X70:
	.dbline 1135
	.dbline 1136
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1137
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1138
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter1_Message+12); //chE
	lds R2,_Parameter1_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1139
; 		 	   MOb_buffer[9].buffer[1] = *(Parameter1_Message+13); //chS
	lds R2,_Parameter1_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1140
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter1_Message+14); //NO1
	lds R2,_Parameter1_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1141
; 			   MOb_buffer[9].buffer[3] = *(Parameter1_Message+15); //NULL
	lds R2,_Parameter1_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1143
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+16); //CHOICE_CONSTRAINT
	lds R2,_Parameter1_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1145
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+17); //20
	lds R2,_Parameter1_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1147
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+18); //2
	lds R2,_Parameter1_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1149
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+19); //0x00
	lds R2,_Parameter1_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1151
; 		 	   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1152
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
	xjmp L275
L447:
	.dbline 1156
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L480
X71:
	.dbline 1156
	.dbline 1157
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1158
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1160
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[0] = *(Parameter1_Message+20); //0x00
	lds R2,_Parameter1_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1162
; 			   // length  = 5
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+21); //8
	lds R2,_Parameter1_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1164
; 		 	   // No Lock
; 			   MOb_buffer[9].buffer[2] = *(Parameter1_Message+22); //chN
	lds R2,_Parameter1_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1165
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter1_Message+23); //cho
	lds R2,_Parameter1_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1166
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+24); //SPACE
	lds R2,_Parameter1_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1167
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+25); //chL
	lds R2,_Parameter1_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1168
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+26); //cho
	lds R2,_Parameter1_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1169
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+27); //chc
	lds R2,_Parameter1_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1170
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1172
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
	.dbline 1173
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1175
; 			   
; 			   }
	xjmp L275
L480:
	.dbline 1176
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L513
X72:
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
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter1_Message+28); //chK
	lds R2,_Parameter1_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1180
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+29); //NULL
	lds R2,_Parameter1_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1182
; 		 	   // second choice
; 			   MOb_buffer[9].buffer[2] = *(Parameter1_Message+30); //0x00
	lds R2,_Parameter1_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1183
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter1_Message+31); //0x01
	lds R2,_Parameter1_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1185
; 			   //length = 5
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+32); //5
	lds R2,_Parameter1_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1187
; 			   // Lock
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+33); //chL
	lds R2,_Parameter1_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1188
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+34); //cho
	lds R2,_Parameter1_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1189
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+35); //chc
	lds R2,_Parameter1_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1190
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1192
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
	.dbline 1193
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1195
; 			   
; 			   }
	xjmp L275
L513:
	.dbline 1196
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	breq X179
	xjmp L275
X179:
X73:
	.dbline 1196
	.dbline 1197
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1198
; 			   length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 1199
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter1_Message+36); //chk
	lds R2,_Parameter1_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1200
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+37); //NULL
	lds R2,_Parameter1_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1202
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1204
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
	.dbline 1206
; 			   
; 			   }
	.dbline 1208
; 		    
; 			}
	xjmp L275
L376:
	.dbline 1209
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
	breq X180
	xjmp L555
X180:
X74:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X181
	xjmp L555
X181:
X75:
	.dbline 1209
	.dbline 1210
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X182
	xjmp L561
X182:
X76:
	.dbline 1210
	.dbline 1211
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1212
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1214
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter2.length & 0xFF00) >> 8); 
	lds R24,_Parameter2
	lds R25,_Parameter2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1215
; 		 	   MOb_buffer[9].buffer[1] = (Parameter2.length & 0x00FF);
	lds R24,_Parameter2
	lds R25,_Parameter2+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1217
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter2.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter2+2
	lds R25,_Parameter2+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1218
; 		 	   MOb_buffer[9].buffer[3] = (Parameter2.CRC & 0x00FF);
	lds R24,_Parameter2+2
	lds R25,_Parameter2+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1220
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+0);   //0x00
	lds R2,_Parameter2_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1222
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
	.dbline 1223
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
	.dbline 1225
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter2_Message+3);   //13
	lds R2,_Parameter2_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1226
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1228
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
	.dbline 1229
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1231
; 			   
; 			   }
	xjmp L275
L561:
	.dbline 1232
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L593
X77:
	.dbline 1232
	.dbline 1233
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1234
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1236
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter2_Message+4); //0x01
	lds R2,_Parameter2_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1238
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+5); //INT16U_PARAM_TYPE
	lds R2,_Parameter2_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1240
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+6); //INT16U_PARAM_SIZE
	lds R2,_Parameter2_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1242
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+7); //ACCESS_READONLY
	lds R2,_Parameter2_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1244
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+8); //0x00
	lds R2,_Parameter2_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1246
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+9); //WIDGET_NONE
	lds R2,_Parameter2_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1248
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+10); //5
	lds R2,_Parameter2_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1250
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+11); //chA
	lds R2,_Parameter2_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1251
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1253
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
	.dbline 1254
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1256
; 			   
; 			   }
	xjmp L275
L593:
	.dbline 1257
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L626
X78:
	.dbline 1257
	.dbline 1258
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1259
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1260
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter2_Message+12); //chE
	lds R2,_Parameter2_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1261
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+13); //chS
	lds R2,_Parameter2_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1262
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+14); //NO2
	lds R2,_Parameter2_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1263
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+15); //NULL
	lds R2,_Parameter2_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1265
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+16); //CHOICE_CONSTRAINT
	lds R2,_Parameter2_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1267
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+17); //20
	lds R2,_Parameter2_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1269
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+18); //2
	lds R2,_Parameter2_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1271
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+19); //0x00
	lds R2,_Parameter2_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1272
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1274
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1276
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
	.dbline 1278
; 			   
; 			   }
	xjmp L275
L626:
	.dbline 1280
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L659
X79:
	.dbline 1280
	.dbline 1281
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1282
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1284
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[0] = *(Parameter2_Message+20); //0x00
	lds R2,_Parameter2_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1286
; 			   // length  = 5
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+21); //8
	lds R2,_Parameter2_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1288
; 		 	   // lock
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+22); //chN
	lds R2,_Parameter2_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1289
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+23); //cho
	lds R2,_Parameter2_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1290
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+24); //SPACE
	lds R2,_Parameter2_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1291
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+25); //chL
	lds R2,_Parameter2_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1292
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+26); //cho
	lds R2,_Parameter2_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1293
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+27); //chc
	lds R2,_Parameter2_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1294
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1296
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
	.dbline 1297
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1299
; 			   
; 			   }
	xjmp L275
L659:
	.dbline 1300
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L692
X80:
	.dbline 1300
	.dbline 1301
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1302
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1303
; 			   MOb_buffer[9].buffer[0] = *(Parameter2_Message+28); //chk
	lds R2,_Parameter2_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1304
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+29); //NULL
	lds R2,_Parameter2_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1306
; 		 	   // second choice
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+30); //0x00
	lds R2,_Parameter2_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1307
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+31); //0x01
	lds R2,_Parameter2_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1309
; 			   //length
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+32); //5
	lds R2,_Parameter2_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1311
; 			   //lock
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+33); //chL
	lds R2,_Parameter2_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1312
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+34); //cho
	lds R2,_Parameter2_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1313
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+35); //chc
	lds R2,_Parameter2_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1314
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1316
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
	.dbline 1317
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1319
; 			   
; 			   }
	xjmp L275
L692:
	.dbline 1320
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	breq X183
	xjmp L275
X183:
X81:
	.dbline 1320
	.dbline 1321
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1322
; 			   length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 1323
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter2_Message+36); //chk
	lds R2,_Parameter2_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1324
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+37); //NULL
	lds R2,_Parameter2_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1326
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1328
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
	.dbline 1329
; 			   }
	.dbline 1330
; 			}
	xjmp L275
L555:
	.dbline 1331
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
	breq X184
	xjmp L734
X184:
X82:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X185
	xjmp L734
X185:
X83:
	.dbline 1331
	.dbline 1332
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X186
	xjmp L740
X186:
X84:
	.dbline 1332
	.dbline 1333
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1334
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1336
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter3.length & 0xFF00) >> 8); 
	lds R24,_Parameter3
	lds R25,_Parameter3+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1337
; 		 	   MOb_buffer[9].buffer[1] = (Parameter3.length & 0x00FF);
	lds R24,_Parameter3
	lds R25,_Parameter3+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1339
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter3.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter3+2
	lds R25,_Parameter3+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1340
; 		 	   MOb_buffer[9].buffer[3] = (Parameter3.CRC & 0x00FF);
	lds R24,_Parameter3+2
	lds R25,_Parameter3+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1342
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+0);   //0x00
	lds R2,_Parameter3_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1344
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
	.dbline 1345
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
	.dbline 1347
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter3_Message+3);   //54
	lds R2,_Parameter3_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1348
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1350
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
	.dbline 1351
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1353
; 			   
; 			   }
	xjmp L275
L740:
	.dbline 1354
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L772
X85:
	.dbline 1354
	.dbline 1355
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1356
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1358
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+4); //0x00
	lds R2,_Parameter3_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1360
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+5); //INT16_PARAM_TYPE
	lds R2,_Parameter3_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1362
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+6); //INT16_PARAM_SIZE
	lds R2,_Parameter3_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1364
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter3_Message+7); //ACCESS_READWRITE
	lds R2,_Parameter3_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1366
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+8); //0x00
	lds R2,_Parameter3_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1368
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+9); //WIDGET_COMBO
	lds R2,_Parameter3_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1370
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+10); //5
	lds R2,_Parameter3_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1372
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+11); //chA
	lds R2,_Parameter3_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1373
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1375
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
	.dbline 1376
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1378
; 			   
; 			   }
	xjmp L275
L772:
	.dbline 1379
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L805
X86:
	.dbline 1379
	.dbline 1380
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1381
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1382
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter3_Message+12); //chE
	lds R2,_Parameter3_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1383
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+13); //chS
	lds R2,_Parameter3_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1384
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+14); //NO1
	lds R2,_Parameter3_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1385
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+15); //SPACE
	lds R2,_Parameter3_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1386
; 		 	   MOb_buffer[9].buffer[4] = *(Parameter3_Message+16); //chO
	lds R2,_Parameter3_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1387
; 		 	   MOb_buffer[9].buffer[5] = *(Parameter3_Message+17); //chu
	lds R2,_Parameter3_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1388
; 		 	   MOb_buffer[9].buffer[6] = *(Parameter3_Message+18); //cht
	lds R2,_Parameter3_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1389
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter3_Message+19); //chp
	lds R2,_Parameter3_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1390
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1392
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1394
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
	.dbline 1396
; 			   
; 			   }
	xjmp L275
L805:
	.dbline 1398
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L838
X87:
	.dbline 1398
	.dbline 1399
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1400
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1401
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter3_Message+20); //chu
	lds R2,_Parameter3_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1402
; 		 	   MOb_buffer[9].buffer[1] = *(Parameter3_Message+21); //cht
	lds R2,_Parameter3_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1403
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter3_Message+22); //NULL
	lds R2,_Parameter3_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1405
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+23); //CHOICE_CONSTRAINT
	lds R2,_Parameter3_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1407
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+24); //33
	lds R2,_Parameter3_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1409
; 		 	   // 4 choices
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+25); //4
	lds R2,_Parameter3_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1411
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+26); //0x00
	lds R2,_Parameter3_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1412
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter3_Message+27); //0x00
	lds R2,_Parameter3_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1413
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1415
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
	.dbline 1416
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1418
; 			   
; 			   }
	xjmp L275
L838:
	.dbline 1419
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L871
X88:
	.dbline 1419
	.dbline 1420
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1421
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1423
; 			   // length  = 5
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+28); //5
	lds R2,_Parameter3_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1425
; 		 	   // AES1
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+29); //chA
	lds R2,_Parameter3_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1426
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter3_Message+30); //chE
	lds R2,_Parameter3_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1427
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+31); //chS
	lds R2,_Parameter3_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1428
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+32); //NO1
	lds R2,_Parameter3_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1429
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+33); //NULL
	lds R2,_Parameter3_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1431
; 			   //second choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+34); //0x00
	lds R2,_Parameter3_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1432
; 			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+35); //0x01
	lds R2,_Parameter3_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1433
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1435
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
	.dbline 1436
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1438
; 			   
; 			   }
	xjmp L275
L871:
	.dbline 1439
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	brne L904
X89:
	.dbline 1439
	.dbline 1440
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1441
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1443
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+36); //5
	lds R2,_Parameter3_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1445
; 			   //AES2
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+37); //chA
	lds R2,_Parameter3_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1446
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+38); //chE
	lds R2,_Parameter3_Message+38
	sts _MOb_buffer+126+6+2,R2
	.dbline 1447
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+39); //chS
	lds R2,_Parameter3_Message+39
	sts _MOb_buffer+126+6+3,R2
	.dbline 1448
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+40); //NO2
	lds R2,_Parameter3_Message+40
	sts _MOb_buffer+126+6+4,R2
	.dbline 1449
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+41); //NULL
	lds R2,_Parameter3_Message+41
	sts _MOb_buffer+126+6+5,R2
	.dbline 1451
; 			   //third choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+42); //0x00
	lds R2,_Parameter3_Message+42
	sts _MOb_buffer+126+6+6,R2
	.dbline 1452
; 			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+43); //0x02
	lds R2,_Parameter3_Message+43
	sts _MOb_buffer+126+6+7,R2
	.dbline 1454
; 			   
; 			   frame_count = 6;
	ldi R24,6
	sts _frame_count,R24
	.dbline 1456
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
	.dbline 1457
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1458
; 			   }
	xjmp L275
L904:
	.dbline 1460
; 			
; 			else if (frame_count == 6){
	lds R24,_frame_count
	cpi R24,6
	brne L937
X90:
	.dbline 1460
	.dbline 1461
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1462
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1464
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+44); //5
	lds R2,_Parameter3_Message+44
	sts _MOb_buffer+126+6,R2
	.dbline 1466
; 			   //REF1
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+45); //chR
	lds R2,_Parameter3_Message+45
	sts _MOb_buffer+126+6+1,R2
	.dbline 1467
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+46); //che
	lds R2,_Parameter3_Message+46
	sts _MOb_buffer+126+6+2,R2
	.dbline 1468
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+47); //chf
	lds R2,_Parameter3_Message+47
	sts _MOb_buffer+126+6+3,R2
	.dbline 1469
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+48); //NO1
	lds R2,_Parameter3_Message+48
	sts _MOb_buffer+126+6+4,R2
	.dbline 1470
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+49); //NULL
	lds R2,_Parameter3_Message+49
	sts _MOb_buffer+126+6+5,R2
	.dbline 1472
; 			   //fourth choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+50); //0x00
	lds R2,_Parameter3_Message+50
	sts _MOb_buffer+126+6+6,R2
	.dbline 1473
; 			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+51); //0x03
	lds R2,_Parameter3_Message+51
	sts _MOb_buffer+126+6+7,R2
	.dbline 1475
; 			   
; 			   frame_count = 7;
	ldi R24,7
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
	.dbline 1479
; 			   }
	xjmp L275
L937:
	.dbline 1481
; 			
; 			else if (frame_count == 7){
	lds R24,_frame_count
	cpi R24,7
	breq X187
	xjmp L275
X187:
X91:
	.dbline 1481
	.dbline 1482
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1483
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1485
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+52); //5
	lds R2,_Parameter3_Message+52
	sts _MOb_buffer+126+6,R2
	.dbline 1487
; 			   //REF2
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+53); //chR
	lds R2,_Parameter3_Message+53
	sts _MOb_buffer+126+6+1,R2
	.dbline 1488
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+54); //che
	lds R2,_Parameter3_Message+54
	sts _MOb_buffer+126+6+2,R2
	.dbline 1489
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+55); //chf
	lds R2,_Parameter3_Message+55
	sts _MOb_buffer+126+6+3,R2
	.dbline 1490
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+56); //NO2
	lds R2,_Parameter3_Message+56
	sts _MOb_buffer+126+6+4,R2
	.dbline 1491
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+57); //NULL
	lds R2,_Parameter3_Message+57
	sts _MOb_buffer+126+6+5,R2
	.dbline 1493
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1495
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
	.dbline 1496
; 			   }
	.dbline 1499
; 			
; 			
; 			}
	xjmp L275
L734:
	.dbline 1501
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
	breq X188
	xjmp L995
X188:
X92:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X189
	xjmp L995
X189:
X93:
	.dbline 1501
	.dbline 1502
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X190
	xjmp L1001
X190:
X94:
	.dbline 1502
	.dbline 1503
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1504
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1506
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter4.length & 0xFF00) >> 8); 
	lds R24,_Parameter4
	lds R25,_Parameter4+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1507
; 		 	   MOb_buffer[9].buffer[1] = (Parameter4.length & 0x00FF);
	lds R24,_Parameter4
	lds R25,_Parameter4+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1509
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter4.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter4+2
	lds R25,_Parameter4+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1510
; 		 	   MOb_buffer[9].buffer[3] = (Parameter4.CRC & 0x00FF);
	lds R24,_Parameter4+2
	lds R25,_Parameter4+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1512
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+0);   //0x00
	lds R2,_Parameter4_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1514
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
	.dbline 1515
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
	.dbline 1517
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter4_Message+3);   //47
	lds R2,_Parameter4_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1518
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1520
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
	.dbline 1521
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1523
; 			   
; 			   }
	xjmp L275
L1001:
	.dbline 1524
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1033
X95:
	.dbline 1524
	.dbline 1525
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1526
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1528
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+4); //0x01
	lds R2,_Parameter4_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1530
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+5); //INT16U_PARAM_TYPE
	lds R2,_Parameter4_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1532
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+6); //INT16U_PARAM_SIZE
	lds R2,_Parameter4_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1534
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter4_Message+7); //ACCESS_READWRITE
	lds R2,_Parameter4_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1536
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+8); //0x00
	lds R2,_Parameter4_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1538
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+9); //WIDGET_NONE
	lds R2,_Parameter4_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1540
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+10); //5
	lds R2,_Parameter4_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1542
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+11); //chA
	lds R2,_Parameter4_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1543
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1545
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
	.dbline 1546
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1548
; 			   
; 			   }
	xjmp L275
L1033:
	.dbline 1549
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L1066
X96:
	.dbline 1549
	.dbline 1550
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1551
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1552
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter4_Message+12); //chE
	lds R2,_Parameter4_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1553
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+13); //chS
	lds R2,_Parameter4_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1554
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+14); //NO1
	lds R2,_Parameter4_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1555
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+15); //SPACE
	lds R2,_Parameter4_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1556
; 		 	   MOb_buffer[9].buffer[4] = *(Parameter4_Message+16); //chO
	lds R2,_Parameter4_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1557
; 		 	   MOb_buffer[9].buffer[5] = *(Parameter4_Message+17); //chu
	lds R2,_Parameter4_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1558
; 		 	   MOb_buffer[9].buffer[6] = *(Parameter4_Message+18); //cht
	lds R2,_Parameter4_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1559
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter4_Message+19); //chp
	lds R2,_Parameter4_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1560
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1562
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1564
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
	.dbline 1566
; 			   
; 			   }
	xjmp L275
L1066:
	.dbline 1568
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L1099
X97:
	.dbline 1568
	.dbline 1569
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1570
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1571
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter4_Message+20); //chu
	lds R2,_Parameter4_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1572
; 		 	   MOb_buffer[9].buffer[1] = *(Parameter4_Message+21); //cht
	lds R2,_Parameter4_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1573
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter4_Message+22); //NULL
	lds R2,_Parameter4_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1575
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+23); //CHOICE_CONSTRAINT
	lds R2,_Parameter4_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1577
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+24); //20
	lds R2,_Parameter4_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1579
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+25); //4
	lds R2,_Parameter4_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1581
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+26); //0x00
	lds R2,_Parameter4_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1582
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter4_Message+27); //0x00
	lds R2,_Parameter4_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1583
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1585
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
	.dbline 1586
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1588
; 			   
; 			   }
	xjmp L275
L1099:
	.dbline 1589
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L1132
X98:
	.dbline 1589
	.dbline 1590
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1591
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1593
; 			   // length  = 5
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+28); //5
	lds R2,_Parameter4_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1595
; 		 	   // AES1
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+29); //chA
	lds R2,_Parameter4_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1596
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter4_Message+30); //chE
	lds R2,_Parameter4_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1597
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+31); //chS
	lds R2,_Parameter4_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1598
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+32); //NO1
	lds R2,_Parameter4_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1599
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+33); //NULL
	lds R2,_Parameter4_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1601
; 			   //second choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+34); //0x00
	lds R2,_Parameter4_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1602
; 			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+35); //0x01
	lds R2,_Parameter4_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1603
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1605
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
	.dbline 1606
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1608
; 			   
; 			   }
	xjmp L275
L1132:
	.dbline 1609
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	brne L1165
X99:
	.dbline 1609
	.dbline 1610
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1611
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1613
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+36); //5
	lds R2,_Parameter4_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1615
; 			   //lock
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+37); //chA
	lds R2,_Parameter4_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1616
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+38); //chE
	lds R2,_Parameter4_Message+38
	sts _MOb_buffer+126+6+2,R2
	.dbline 1617
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+39); //chS
	lds R2,_Parameter4_Message+39
	sts _MOb_buffer+126+6+3,R2
	.dbline 1618
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+40); //NO2
	lds R2,_Parameter4_Message+40
	sts _MOb_buffer+126+6+4,R2
	.dbline 1619
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+41); //NULL
	lds R2,_Parameter4_Message+41
	sts _MOb_buffer+126+6+5,R2
	.dbline 1621
; 			   //third choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+42); //0x00
	lds R2,_Parameter4_Message+42
	sts _MOb_buffer+126+6+6,R2
	.dbline 1622
; 			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+43); //0x02
	lds R2,_Parameter4_Message+43
	sts _MOb_buffer+126+6+7,R2
	.dbline 1624
; 			   
; 			   frame_count = 6;
	ldi R24,6
	sts _frame_count,R24
	.dbline 1626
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
	.dbline 1627
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1628
; 			   }
	xjmp L275
L1165:
	.dbline 1630
; 			
; 			else if (frame_count == 6){
	lds R24,_frame_count
	cpi R24,6
	brne L1198
X100:
	.dbline 1630
	.dbline 1631
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1632
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1634
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+44); //5
	lds R2,_Parameter4_Message+44
	sts _MOb_buffer+126+6,R2
	.dbline 1636
; 			   //lock
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+45); //chR
	lds R2,_Parameter4_Message+45
	sts _MOb_buffer+126+6+1,R2
	.dbline 1637
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+46); //che
	lds R2,_Parameter4_Message+46
	sts _MOb_buffer+126+6+2,R2
	.dbline 1638
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+47); //chf
	lds R2,_Parameter4_Message+47
	sts _MOb_buffer+126+6+3,R2
	.dbline 1639
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+48); //NO1
	lds R2,_Parameter4_Message+48
	sts _MOb_buffer+126+6+4,R2
	.dbline 1640
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+49); //NULL
	lds R2,_Parameter4_Message+49
	sts _MOb_buffer+126+6+5,R2
	.dbline 1642
; 			   //fourth choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+50); //0x00
	lds R2,_Parameter4_Message+50
	sts _MOb_buffer+126+6+6,R2
	.dbline 1643
; 			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+51); //0x03
	lds R2,_Parameter4_Message+51
	sts _MOb_buffer+126+6+7,R2
	.dbline 1645
; 			   
; 			   frame_count = 7;
	ldi R24,7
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
	.dbline 1649
; 			   }
	xjmp L275
L1198:
	.dbline 1651
; 			
; 			else if (frame_count == 7){
	lds R24,_frame_count
	cpi R24,7
	breq X191
	xjmp L275
X191:
X101:
	.dbline 1651
	.dbline 1652
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1653
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1655
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+52); //5
	lds R2,_Parameter4_Message+52
	sts _MOb_buffer+126+6,R2
	.dbline 1657
; 			   //lock
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+53); //chR
	lds R2,_Parameter4_Message+53
	sts _MOb_buffer+126+6+1,R2
	.dbline 1658
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+54); //che
	lds R2,_Parameter4_Message+54
	sts _MOb_buffer+126+6+2,R2
	.dbline 1659
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+55); //chf
	lds R2,_Parameter4_Message+55
	sts _MOb_buffer+126+6+3,R2
	.dbline 1660
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+56); //NO2
	lds R2,_Parameter4_Message+56
	sts _MOb_buffer+126+6+4,R2
	.dbline 1661
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+57); //NULL
	lds R2,_Parameter4_Message+57
	sts _MOb_buffer+126+6+5,R2
	.dbline 1663
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1665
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
	.dbline 1666
; 			   }
	.dbline 1669
; 			
; 			
; 			}
	xjmp L275
L995:
	.dbline 1670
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
	breq X192
	xjmp L1256
X192:
X102:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X193
	xjmp L1256
X193:
X103:
	.dbline 1670
	.dbline 1671
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X194
	xjmp L1262
X194:
X104:
	.dbline 1671
	.dbline 1672
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1673
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1675
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter5.length & 0xFF00) >> 8); 
	lds R24,_Parameter5
	lds R25,_Parameter5+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1676
; 		 	   MOb_buffer[9].buffer[1] = (Parameter5.length & 0x00FF);
	lds R24,_Parameter5
	lds R25,_Parameter5+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1678
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter5.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter5+2
	lds R25,_Parameter5+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1679
; 		 	   MOb_buffer[9].buffer[3] = (Parameter5.CRC & 0x00FF);
	lds R24,_Parameter5+2
	lds R25,_Parameter5+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1681
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+0);   //0x00
	lds R2,_Parameter5_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1683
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
	.dbline 1684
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
	.dbline 1686
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter5_Message+3);   //13
	lds R2,_Parameter5_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1687
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1689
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
	.dbline 1690
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1692
; 			   
; 			   }
	xjmp L275
L1262:
	.dbline 1693
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1294
X105:
	.dbline 1693
	.dbline 1694
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1695
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1697
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter5_Message+4); //0x01
	lds R2,_Parameter5_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1699
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+5); //INT16U_PARAM_TYPE
	lds R2,_Parameter5_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1701
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter5_Message+6); //INT16U_PARAM_SIZE
	lds R2,_Parameter5_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1703
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter5_Message+7); //ACCESS_READONLY
	lds R2,_Parameter5_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1705
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+8); //0x00
	lds R2,_Parameter5_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1707
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+9); //WIDGET_NONE
	lds R2,_Parameter5_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1709
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+10); //5
	lds R2,_Parameter5_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1711
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter5_Message+11); //chE
	lds R2,_Parameter5_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1712
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1714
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
	.dbline 1715
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1717
; 			   
; 			   }
	xjmp L275
L1294:
	.dbline 1718
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L1327
X106:
	.dbline 1718
	.dbline 1719
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1720
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1721
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter5_Message+12); //chQ
	lds R2,_Parameter5_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1722
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+13); //NO1
	lds R2,_Parameter5_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1723
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter5_Message+14); //NULL
	lds R2,_Parameter5_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1725
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[3] = *(Parameter5_Message+15); //CHOICE_CONSTRAINT
	lds R2,_Parameter5_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1727
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+16); //20
	lds R2,_Parameter5_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1729
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+17); //2
	lds R2,_Parameter5_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1731
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+18); //0x00
	lds R2,_Parameter5_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1732
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter5_Message+19); //0x00
	lds R2,_Parameter5_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1733
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1735
; 			   
; 			   frame_count = 3;
	ldi R24,3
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
	.dbline 1739
; 			   
; 			   }
	xjmp L275
L1327:
	.dbline 1741
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L1360
X107:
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
; 		 	   // length  = 5
; 			   MOb_buffer[9].buffer[0] = *(Parameter5_Message+20); //9
	lds R2,_Parameter5_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1747
; 		 	   // disabled
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+21); //chD
	lds R2,_Parameter5_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1748
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter5_Message+22); //chi
	lds R2,_Parameter5_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1749
; 			   MOb_buffer[9].buffer[3] = *(Parameter5_Message+23); //chs
	lds R2,_Parameter5_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1750
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+24); //cha
	lds R2,_Parameter5_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1751
; 			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+25); //chb
	lds R2,_Parameter5_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1752
; 			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+26); //chl
	lds R2,_Parameter5_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1753
; 			   MOb_buffer[9].buffer[7] = *(Parameter5_Message+27); //che
	lds R2,_Parameter5_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1754
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1756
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
	.dbline 1757
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1759
; 			   
; 			   }
	xjmp L275
L1360:
	.dbline 1760
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L1393
X108:
	.dbline 1760
	.dbline 1761
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1762
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1763
; 			   MOb_buffer[9].buffer[0] = *(Parameter5_Message+28); //chd
	lds R2,_Parameter5_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1764
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+29); //NULL
	lds R2,_Parameter5_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1766
; 		 	   // second choice
; 			   MOb_buffer[9].buffer[2] = *(Parameter5_Message+30); //0x00
	lds R2,_Parameter5_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1767
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter5_Message+31); //0x01
	lds R2,_Parameter5_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1769
; 			   //length
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+32); //10
	lds R2,_Parameter5_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1771
; 			   //enabled
; 			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+33); //chE
	lds R2,_Parameter5_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1772
; 			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+34); //chn
	lds R2,_Parameter5_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1773
; 			   MOb_buffer[9].buffer[7] = *(Parameter5_Message+35); //cha
	lds R2,_Parameter5_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1774
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1776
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
	.dbline 1777
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1779
; 			   
; 			   }
	xjmp L275
L1393:
	.dbline 1780
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	breq X195
	xjmp L275
X195:
X109:
	.dbline 1780
	.dbline 1781
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1782
; 			   length = 5;
	ldi R24,5
	sts _length,R24
	.dbline 1783
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter5_Message+36); //chb
	lds R2,_Parameter5_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1784
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+37); //chl
	lds R2,_Parameter5_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1785
; 			   MOb_buffer[9].buffer[2] = *(Parameter5_Message+38); //che
	lds R2,_Parameter5_Message+38
	sts _MOb_buffer+126+6+2,R2
	.dbline 1786
; 			   MOb_buffer[9].buffer[3] = *(Parameter5_Message+39); //chd
	lds R2,_Parameter5_Message+39
	sts _MOb_buffer+126+6+3,R2
	.dbline 1787
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+40); //NULL
	lds R2,_Parameter5_Message+40
	sts _MOb_buffer+126+6+4,R2
	.dbline 1789
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1791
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
	.dbline 1792
; 			   }
	.dbline 1793
; 			}
	xjmp L275
L1256:
	.dbline 1794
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
	breq X196
	xjmp L1447
X196:
X110:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X197
	xjmp L1447
X197:
X111:
	.dbline 1794
	.dbline 1795
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X198
	xjmp L1453
X198:
X112:
	.dbline 1795
	.dbline 1796
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1797
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1799
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter6.length & 0xFF00) >> 8); 
	lds R24,_Parameter6
	lds R25,_Parameter6+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1800
; 		 	   MOb_buffer[9].buffer[1] = (Parameter6.length & 0x00FF);
	lds R24,_Parameter6
	lds R25,_Parameter6+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1802
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter6.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter6+2
	lds R25,_Parameter6+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1803
; 		 	   MOb_buffer[9].buffer[3] = (Parameter6.CRC & 0x00FF);
	lds R24,_Parameter6+2
	lds R25,_Parameter6+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1805
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+0);   //0x00
	lds R2,_Parameter6_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1807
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
	.dbline 1808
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
	.dbline 1810
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter6_Message+3);   //13
	lds R2,_Parameter6_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1811
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1813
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
	.dbline 1814
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1816
; 			   
; 			   }
	xjmp L275
L1453:
	.dbline 1817
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1485
X113:
	.dbline 1817
	.dbline 1818
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1819
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1821
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter6_Message+4); //0x01
	lds R2,_Parameter6_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1823
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+5); //INT16U_PARAM_TYPE
	lds R2,_Parameter6_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1825
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter6_Message+6); //INT16U_PARAM_SIZE
	lds R2,_Parameter6_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1827
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter6_Message+7); //ACCESS_READONLY
	lds R2,_Parameter6_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1829
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+8); //0x00
	lds R2,_Parameter6_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1831
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+9); //WIDGET_NONE
	lds R2,_Parameter6_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1833
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+10); //5
	lds R2,_Parameter6_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1835
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter6_Message+11); //chE
	lds R2,_Parameter6_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1836
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1838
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
	.dbline 1839
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1841
; 			   
; 			   }
	xjmp L275
L1485:
	.dbline 1842
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L1518
X114:
	.dbline 1842
	.dbline 1843
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1844
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1845
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter6_Message+12); //chQ
	lds R2,_Parameter6_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1846
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+13); //NO2
	lds R2,_Parameter6_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1847
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter6_Message+14); //NULL
	lds R2,_Parameter6_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1849
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[3] = *(Parameter6_Message+15); //CHOICE_CONSTRAINT
	lds R2,_Parameter6_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1851
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+16); //20
	lds R2,_Parameter6_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1853
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+17); //2
	lds R2,_Parameter6_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1855
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+18); //0x00
	lds R2,_Parameter6_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1856
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter6_Message+19); //0x00
	lds R2,_Parameter6_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1857
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1859
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1861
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
	.dbline 1863
; 			   
; 			   }
	xjmp L275
L1518:
	.dbline 1865
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L1551
X115:
	.dbline 1865
	.dbline 1866
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1867
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1869
; 		 	   // length  = 5
; 			   MOb_buffer[9].buffer[0] = *(Parameter6_Message+20); //9
	lds R2,_Parameter6_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1871
; 		 	   // disabled
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+21); //chD
	lds R2,_Parameter6_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1872
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter6_Message+22); //chi
	lds R2,_Parameter6_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1873
; 			   MOb_buffer[9].buffer[3] = *(Parameter6_Message+23); //chs
	lds R2,_Parameter6_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1874
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+24); //cha
	lds R2,_Parameter6_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1875
; 			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+25); //chb
	lds R2,_Parameter6_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1876
; 			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+26); //chl
	lds R2,_Parameter6_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1877
; 			   MOb_buffer[9].buffer[7] = *(Parameter6_Message+27); //che
	lds R2,_Parameter6_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1878
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1880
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
	.dbline 1881
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1883
; 			   
; 			   }
	xjmp L275
L1551:
	.dbline 1884
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L1584
X116:
	.dbline 1884
	.dbline 1885
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1886
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1887
; 			   MOb_buffer[9].buffer[0] = *(Parameter6_Message+28); //chd
	lds R2,_Parameter6_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1888
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+29); //NULL
	lds R2,_Parameter6_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1890
; 		 	   // second choice
; 			   MOb_buffer[9].buffer[2] = *(Parameter6_Message+30); //0x00
	lds R2,_Parameter6_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1891
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter6_Message+31); //0x01
	lds R2,_Parameter6_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1893
; 			   //length
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+32); //10
	lds R2,_Parameter6_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1895
; 			   //enabled
; 			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+33); //chE
	lds R2,_Parameter6_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1896
; 			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+34); //chn
	lds R2,_Parameter6_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1897
; 			   MOb_buffer[9].buffer[7] = *(Parameter6_Message+35); //cha
	lds R2,_Parameter6_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1898
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1900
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
	.dbline 1901
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1903
; 			   
; 			   }
	xjmp L275
L1584:
	.dbline 1904
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	breq X199
	xjmp L275
X199:
X117:
	.dbline 1904
	.dbline 1905
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1906
; 			   length = 5;
	ldi R24,5
	sts _length,R24
	.dbline 1907
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter6_Message+36); //chb
	lds R2,_Parameter6_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1908
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+37); //chl
	lds R2,_Parameter6_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1909
; 			   MOb_buffer[9].buffer[2] = *(Parameter6_Message+38); //che
	lds R2,_Parameter6_Message+38
	sts _MOb_buffer+126+6+2,R2
	.dbline 1910
; 			   MOb_buffer[9].buffer[3] = *(Parameter6_Message+39); //chd
	lds R2,_Parameter6_Message+39
	sts _MOb_buffer+126+6+3,R2
	.dbline 1911
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+40); //NULL
	lds R2,_Parameter6_Message+40
	sts _MOb_buffer+126+6+4,R2
	.dbline 1913
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1915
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
	.dbline 1916
; 			   }
	.dbline 1917
; 			}
	xjmp L275
L1447:
	.dbline 1921
; 		 
; 		 
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 1923
; 			 
; 		 break;
	xjmp L275
L1638:
	.dbline 1959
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
	.dbline 1960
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
	breq X200
	xjmp L1639
X200:
X118:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1639
X119:
	.dbline 1960
	.dbline 1961
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1962
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1963
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 1965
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
	.dbline 1966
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
	.dbline 1968
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 1970
; 		 	// value
; 		 	if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L1660
X120:
	.dbline 1970
	.dbline 1971
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 1972
; 			   MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 1973
; 			   }
	xjmp L275
L1660:
	.dbline 1974
; 			else{
	.dbline 1975
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 1976
; 			   MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
	sts _MOb_buffer+126+6+5,R2
	.dbline 1977
; 			   }
	.dbline 1978
; 			}
	xjmp L275
L1639:
	.dbline 1979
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
	breq X201
	xjmp L1674
X201:
X121:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1674
X122:
	.dbline 1979
	.dbline 1980
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1981
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1982
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 1984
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
	.dbline 1985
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
	.dbline 1987
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 1989
; 		 	// value
; 		 	if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L1695
X123:
	.dbline 1989
	.dbline 1990
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 1991
; 			   MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 1992
; 			   }
	xjmp L275
L1695:
	.dbline 1993
; 			else{
	.dbline 1994
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 1995
; 			   MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
	sts _MOb_buffer+126+6+5,R2
	.dbline 1996
; 			   }
	.dbline 1997
; 			}
	xjmp L275
L1674:
	.dbline 1998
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
	brne L1709
X124:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1709
X125:
	.dbline 1998
	.dbline 1999
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2000
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2001
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2003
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
	.dbline 2004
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
	.dbline 2006
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2009
; 		 	// value
; 		 	//if ((Astatus & BIT0) != NO_LOCK){  // AES1 SELECTOR
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2010
; 			   MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2016
; 			//   }
; 			//else{
; 			//   MOb_buffer[9].buffer[4] = 0x00;
; 			//   MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
; 			//   }
; 			}
	xjmp L275
L1709:
	.dbline 2017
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
	brne L1736
X126:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1736
X127:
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
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2022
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
	.dbline 2023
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
	.dbline 2025
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2028
; 		 	// value
; 		 	//if ((Astatus & BIT1) != NO_LOCK){  // AES2 SELECTOR
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2029
; 			   MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2035
; 			//   }
; 			//else{
; 			//   MOb_buffer[9].buffer[4] = 0x00;
; 			//   MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
; 			//   }
; 			}
	xjmp L275
L1736:
	.dbline 2036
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
	breq X202
	xjmp L1763
X202:
X128:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L1763
X129:
	.dbline 2036
	.dbline 2037
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2038
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2039
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2041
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
	.dbline 2042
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
	.dbline 2044
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2046
; 		 	// value
; 		 	if (eq1_active == YES){
	lds R24,_eq1_active
	cpi R24,1
	brne L1784
X130:
	.dbline 2046
	.dbline 2047
; 		   	   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2048
; 			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2049
; 			   }
	xjmp L275
L1784:
	.dbline 2050
; 			else{
	.dbline 2051
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2052
; 			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 2053
; 			   }
	.dbline 2054
; 			}
	xjmp L275
L1763:
	.dbline 2055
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
	breq X203
	xjmp L1798
X203:
X131:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1798
X132:
	.dbline 2055
	.dbline 2056
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2057
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2058
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2060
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
	.dbline 2061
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
	.dbline 2063
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2065
; 		 	// value
; 		 	if (eq2_active == YES){
	lds R24,_eq2_active
	cpi R24,1
	brne L1819
X133:
	.dbline 2065
	.dbline 2066
; 		   	   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2067
; 			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2068
; 			   }
	xjmp L275
L1819:
	.dbline 2069
; 			else{
	.dbline 2070
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2071
; 			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 2072
; 			   }
	.dbline 2073
; 			}
	xjmp L275
L1798:
	.dbline 2076
; 		 
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 2077
; 		 break;
	xjmp L275
L1833:
	.dbline 2079
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2080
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
	breq X204
	xjmp L1834
X204:
X134:
	.dbline 2080
	.dbline 2081
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X205
	xjmp L1838
X205:
X135:
	.dbline 2081
	.dbline 2082
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 2083
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2084
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2086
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
	.dbline 2087
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2090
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
	.dbline 2091
; 		 	   MOb_buffer[9].buffer[1] = (MenuSet.length & 0x00FF);
	lds R24,_MenuSet
	lds R25,_MenuSet+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2093
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuSet.CRC & 0xFF00) >> 8); 
	lds R24,_MenuSet+2
	lds R25,_MenuSet+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2094
; 		 	   MOb_buffer[9].buffer[3] = (MenuSet.CRC & 0x00FF);
	lds R24,_MenuSet+2
	lds R25,_MenuSet+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2096
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuSet_Message+0);   //0x00
	lds R2,_MenuSet_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2098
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
	.dbline 2100
; 			   // spare
; 			   MOb_buffer[9].buffer[6] = *(MenuSet_Message+2);   //0x00
	lds R2,_MenuSet_Message+2
	sts _MOb_buffer+126+6+6,R2
	.dbline 2102
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuSet_Message+3);   //7
	lds R2,_MenuSet_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2103
; 			   }
	xjmp L275
L1838:
	.dbline 2104
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X206
	xjmp L275
X206:
X136:
	.dbline 2104
	.dbline 2105
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2106
; 			   length = 7;
	ldi R24,7
	sts _length,R24
	.dbline 2107
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2109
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
	.dbline 2111
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuSet_Message+4); //chS
	lds R2,_MenuSet_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2112
; 			   MOb_buffer[9].buffer[1] = *(MenuSet_Message+5); //cht
	lds R2,_MenuSet_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2113
; 			   MOb_buffer[9].buffer[2] = *(MenuSet_Message+6); //cha
	lds R2,_MenuSet_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2114
; 			   MOb_buffer[9].buffer[3] = *(MenuSet_Message+7); //cht
	lds R2,_MenuSet_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2115
; 			   MOb_buffer[9].buffer[4] = *(MenuSet_Message+8); //chu
	lds R2,_MenuSet_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2116
; 			   MOb_buffer[9].buffer[5] = *(MenuSet_Message+9); //chs
	lds R2,_MenuSet_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2117
; 			   MOb_buffer[9].buffer[6] = *(MenuSet_Message+10); //NULL
	lds R2,_MenuSet_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2118
; 			   } 
	.dbline 2119
; 			}
	xjmp L275
L1834:
	.dbline 2121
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
	breq X207
	xjmp L1898
X207:
X137:
	.dbline 2121
	.dbline 2122
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X208
	xjmp L1902
X208:
X138:
	.dbline 2122
	.dbline 2123
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 2124
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2125
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2127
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
	.dbline 2128
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2131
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
	.dbline 2132
; 		 	   MOb_buffer[9].buffer[1] = (MenuSet1.length & 0x00FF);
	lds R24,_MenuSet1
	lds R25,_MenuSet1+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2134
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuSet1.CRC & 0xFF00) >> 8); 
	lds R24,_MenuSet1+2
	lds R25,_MenuSet1+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2135
; 		 	   MOb_buffer[9].buffer[3] = (MenuSet1.CRC & 0x00FF);
	lds R24,_MenuSet1+2
	lds R25,_MenuSet1+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2137
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuSet1_Message+0);   //0x00
	lds R2,_MenuSet1_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2139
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
	.dbline 2141
; 			   // spare
; 			   MOb_buffer[9].buffer[6] = *(MenuSet1_Message+2);   //0x00
	lds R2,_MenuSet1_Message+2
	sts _MOb_buffer+126+6+6,R2
	.dbline 2143
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuSet1_Message+3);   //8
	lds R2,_MenuSet1_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2144
; 			   }
	xjmp L275
L1902:
	.dbline 2145
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X209
	xjmp L275
X209:
X139:
	.dbline 2145
	.dbline 2146
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2147
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2148
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2150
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
	.dbline 2152
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuSet1_Message+4); //chC
	lds R2,_MenuSet1_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2153
; 			   MOb_buffer[9].buffer[1] = *(MenuSet1_Message+5); //cho
	lds R2,_MenuSet1_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2154
; 			   MOb_buffer[9].buffer[2] = *(MenuSet1_Message+6); //chn
	lds R2,_MenuSet1_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2155
; 		 	   MOb_buffer[9].buffer[3] = *(MenuSet1_Message+7); //cht
	lds R2,_MenuSet1_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2156
; 			   MOb_buffer[9].buffer[4] = *(MenuSet1_Message+8); //chr
	lds R2,_MenuSet1_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2157
; 			   MOb_buffer[9].buffer[5] = *(MenuSet1_Message+9); //cho
	lds R2,_MenuSet1_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2158
; 			   MOb_buffer[9].buffer[6] = *(MenuSet1_Message+10); //chl
	lds R2,_MenuSet1_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2159
; 			   MOb_buffer[9].buffer[7] = *(MenuSet1_Message+11); //NULL
	lds R2,_MenuSet1_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2160
; 			   } 
	.dbline 2161
; 			}
	xjmp L275
L1898:
	.dbline 2164
; 			
; 		 
; 		 else {
	.dbline 2165
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 2166
; 			  }
	.dbline 2167
; 		 break;
	xjmp L275
L1966:
	.dbline 2169
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2170
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 2171
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2173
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
	brne L1967
X140:
	.dbline 2173
	.dbline 2175
; 		 	// return code
; 		 	MOb_buffer[9].buffer[0] = 0x00; 
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 2177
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
	.dbline 2179
; 			// submenu count
; 		 	MOb_buffer[9].buffer[2] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+2,R24
	.dbline 2180
; 			}
	xjmp L275
L1967:
	.dbline 2181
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
	brne L1981
X141:
	.dbline 2181
	.dbline 2183
; 		 	// return code
; 		 	MOb_buffer[9].buffer[0] = 0x00; 
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 2185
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
	.dbline 2187
; 			// submenu count
; 		 	MOb_buffer[9].buffer[2] = 0x01;
	ldi R24,1
	sts _MOb_buffer+126+6+2,R24
	.dbline 2188
; 			}
	xjmp L275
L1981:
	.dbline 2190
; 		 
; 		 else {
	.dbline 2191
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 2192
; 			  }
	.dbline 2193
; 		 break;
	xjmp L275
L1995:
	.dbline 2195
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2196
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
	breq X210
	xjmp L1996
X210:
X142:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X211
	xjmp L1996
X211:
X143:
	.dbline 2196
	.dbline 2197
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X212
	xjmp L2002
X212:
X144:
	.dbline 2197
	.dbline 2198
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 2199
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2200
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2202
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
	.dbline 2203
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2206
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
	.dbline 2207
; 		 	   MOb_buffer[9].buffer[1] = (MenuName.length & 0x00FF);
	lds R24,_MenuName
	lds R25,_MenuName+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2209
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuName.CRC & 0xFF00) >> 8); 
	lds R24,_MenuName+2
	lds R25,_MenuName+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2210
; 		 	   MOb_buffer[9].buffer[3] = (MenuName.CRC & 0x00FF);
	lds R24,_MenuName+2
	lds R25,_MenuName+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2212
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuName_Message+0);   //0x00
	lds R2,_MenuName_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2214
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
	.dbline 2216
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
	.dbline 2218
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuName_Message+3);   //10
	lds R2,_MenuName_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2219
; 			   }
	xjmp L275
L2002:
	.dbline 2220
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L2034
X145:
	.dbline 2220
	.dbline 2221
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2222
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2223
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 2225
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
	.dbline 2226
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2228
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName_Message+4); //chC
	lds R2,_MenuName_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2229
; 			   MOb_buffer[9].buffer[1] = *(MenuName_Message+5); //cha
	lds R2,_MenuName_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2230
; 			   MOb_buffer[9].buffer[2] = *(MenuName_Message+6); //chr
	lds R2,_MenuName_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2231
; 		 	   MOb_buffer[9].buffer[3] = *(MenuName_Message+7); //chd
	lds R2,_MenuName_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2232
; 			   MOb_buffer[9].buffer[4] = *(MenuName_Message+8); //SPACE
	lds R2,_MenuName_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2233
; 			   MOb_buffer[9].buffer[5] = *(MenuName_Message+9); //chI
	lds R2,_MenuName_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2234
; 			   MOb_buffer[9].buffer[6] = *(MenuName_Message+10); //chn
	lds R2,_MenuName_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2235
; 			   MOb_buffer[9].buffer[7] = *(MenuName_Message+11); //chf
	lds R2,_MenuName_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2236
; 			   } 
	xjmp L275
L2034:
	.dbline 2237
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	breq X213
	xjmp L275
X213:
X146:
	.dbline 2237
	.dbline 2238
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2239
; 			   length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 2240
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2242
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
	.dbline 2244
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName_Message+12); //cho
	lds R2,_MenuName_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 2245
; 			   MOb_buffer[9].buffer[1] = *(MenuName_Message+13); //NULL
	lds R2,_MenuName_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 2246
; 			   }
	.dbline 2247
; 			}
	xjmp L275
L1996:
	.dbline 2248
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
	breq X214
	xjmp L2076
X214:
X147:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X215
	xjmp L2076
X215:
X148:
	.dbline 2248
	.dbline 2249
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X216
	xjmp L2082
X216:
X149:
	.dbline 2249
	.dbline 2250
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 2251
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2252
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2254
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
	.dbline 2255
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2258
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
	.dbline 2259
; 		 	   MOb_buffer[9].buffer[1] = (MenuName1.length & 0x00FF);
	lds R24,_MenuName1
	lds R25,_MenuName1+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2261
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuName1.CRC & 0xFF00) >> 8); 
	lds R24,_MenuName1+2
	lds R25,_MenuName1+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2262
; 		 	   MOb_buffer[9].buffer[3] = (MenuName1.CRC & 0x00FF);
	lds R24,_MenuName1+2
	lds R25,_MenuName1+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2264
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuName1_Message+0);   //0x00
	lds R2,_MenuName1_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2266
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
	.dbline 2268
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
	.dbline 2270
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuName1_Message+3);   //14
	lds R2,_MenuName1_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2271
; 			   }
	xjmp L275
L2082:
	.dbline 2272
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L2114
X150:
	.dbline 2272
	.dbline 2273
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2274
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2275
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 2277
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
	.dbline 2278
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2280
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName1_Message+4); //chC
	lds R2,_MenuName1_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2281
; 			   MOb_buffer[9].buffer[1] = *(MenuName1_Message+5); //cha
	lds R2,_MenuName1_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2282
; 			   MOb_buffer[9].buffer[2] = *(MenuName1_Message+6); //chr
	lds R2,_MenuName1_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2283
; 		 	   MOb_buffer[9].buffer[3] = *(MenuName1_Message+7); //chd
	lds R2,_MenuName1_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2284
; 			   MOb_buffer[9].buffer[4] = *(MenuName1_Message+8); //SPACE
	lds R2,_MenuName1_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2285
; 			   MOb_buffer[9].buffer[5] = *(MenuName1_Message+9); //chS
	lds R2,_MenuName1_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2286
; 			   MOb_buffer[9].buffer[6] = *(MenuName1_Message+10); //che
	lds R2,_MenuName1_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2287
; 			   MOb_buffer[9].buffer[7] = *(MenuName1_Message+11); //cht
	lds R2,_MenuName1_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2288
; 			   } 
	xjmp L275
L2114:
	.dbline 2289
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	breq X217
	xjmp L275
X217:
X151:
	.dbline 2289
	.dbline 2290
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2291
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2292
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2294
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
	.dbline 2296
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName1_Message+12); //cht
	lds R2,_MenuName1_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 2297
; 			   MOb_buffer[9].buffer[1] = *(MenuName1_Message+13); //chi
	lds R2,_MenuName1_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 2298
; 			   MOb_buffer[9].buffer[2] = *(MenuName1_Message+14); //chn
	lds R2,_MenuName1_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 2299
; 			   MOb_buffer[9].buffer[3] = *(MenuName1_Message+15); //chg
	lds R2,_MenuName1_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 2300
; 			   MOb_buffer[9].buffer[4] = *(MenuName1_Message+16); //chs
	lds R2,_MenuName1_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 2301
; 			   MOb_buffer[9].buffer[5] = *(MenuName1_Message+17); //NULL
	lds R2,_MenuName1_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 2302
; 			   }
	.dbline 2303
; 			}
	xjmp L275
L2076:
	.dbline 2305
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
	breq X218
	xjmp L2172
X218:
X152:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X219
	xjmp L2172
X219:
X153:
	.dbline 2305
	.dbline 2306
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X220
	xjmp L2178
X220:
X154:
	.dbline 2306
	.dbline 2307
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 2308
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2309
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2311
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
	.dbline 2312
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2315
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
	.dbline 2316
; 		 	   MOb_buffer[9].buffer[1] = (MenuName0.length & 0x00FF);
	lds R24,_MenuName0
	lds R25,_MenuName0+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2318
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuName0.CRC & 0xFF00) >> 8); 
	lds R24,_MenuName0+2
	lds R25,_MenuName0+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2319
; 		 	   MOb_buffer[9].buffer[3] = (MenuName0.CRC & 0x00FF);
	lds R24,_MenuName0+2
	lds R25,_MenuName0+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2321
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuName0_Message+0);   //0x00
	lds R2,_MenuName0_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2323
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
	.dbline 2325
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
	.dbline 2327
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuName0_Message+3);   //12
	lds R2,_MenuName0_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2328
; 			   }
	xjmp L275
L2178:
	.dbline 2329
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L2210
X155:
	.dbline 2329
	.dbline 2330
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2331
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2332
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 2334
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
	.dbline 2335
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2337
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName0_Message+4); //chC
	lds R2,_MenuName0_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2338
; 			   MOb_buffer[9].buffer[1] = *(MenuName0_Message+5); //cha
	lds R2,_MenuName0_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2339
; 			   MOb_buffer[9].buffer[2] = *(MenuName0_Message+6); //chr
	lds R2,_MenuName0_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2340
; 		 	   MOb_buffer[9].buffer[3] = *(MenuName0_Message+7); //chd
	lds R2,_MenuName0_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2341
; 			   MOb_buffer[9].buffer[4] = *(MenuName0_Message+8); //SPACE
	lds R2,_MenuName0_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2342
; 			   MOb_buffer[9].buffer[5] = *(MenuName0_Message+9); //chS
	lds R2,_MenuName0_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2343
; 			   MOb_buffer[9].buffer[6] = *(MenuName0_Message+10); //cht
	lds R2,_MenuName0_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2344
; 			   MOb_buffer[9].buffer[7] = *(MenuName0_Message+11); //cha
	lds R2,_MenuName0_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2345
; 			   } 
	xjmp L275
L2210:
	.dbline 2346
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	breq X221
	xjmp L275
X221:
X156:
	.dbline 2346
	.dbline 2347
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2348
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 2349
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2351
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
	.dbline 2353
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName0_Message+12); //cht
	lds R2,_MenuName0_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 2354
; 			   MOb_buffer[9].buffer[1] = *(MenuName0_Message+13); //chu
	lds R2,_MenuName0_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 2355
; 			   MOb_buffer[9].buffer[2] = *(MenuName0_Message+14); //chs
	lds R2,_MenuName0_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 2356
; 			   MOb_buffer[9].buffer[3] = *(MenuName0_Message+15); //NULL
	lds R2,_MenuName0_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 2357
; 			   }
	.dbline 2358
; 			}
	xjmp L275
L2172:
	.dbline 2361
; 		
; 		 
; 		 else{
	.dbline 2362
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 2363
; 			  }
	.dbline 2364
; 		 break;
	xjmp L275
L2260:
	.dbline 2366
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2367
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
	brne L2261
X157:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2261
X158:
	.dbline 2367
	.dbline 2368
; 		 	length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 2369
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 2370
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
	.dbline 2371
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
	.dbline 2372
; 		 	MOb_buffer[9].buffer[3] = 0x00; // number of objects in submenu is 0
	clr R2
	sts _MOb_buffer+126+6+3,R2
	.dbline 2375
; 		 	//MOb_buffer[9].buffer[4] = 0x01;
; 		 	//MOb_buffer[9].buffer[5] = 0x05; // the first 0x0105
; 			}
	xjmp L275
L2261:
	.dbline 2376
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
	breq X222
	xjmp L2282
X222:
X159:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L2282
X160:
	.dbline 2376
	.dbline 2377
; 		 	length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2378
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 2379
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
	.dbline 2380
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
	.dbline 2381
; 		 	MOb_buffer[9].buffer[3] = 0x02; // number of objects in submenu is 2
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2382
; 			MOb_buffer[9].buffer[4] = 0x02;
	sts _MOb_buffer+126+6+4,R24
	.dbline 2383
; 		 	MOb_buffer[9].buffer[5] = 0x01; // the first 0x0201
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2384
; 			MOb_buffer[9].buffer[6] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+6,R24
	.dbline 2385
; 		 	MOb_buffer[9].buffer[7] = 0x02; // the second 0x0202
	sts _MOb_buffer+126+6+7,R24
	.dbline 2386
; 			}
	xjmp L275
L2282:
	.dbline 2387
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
	breq X223
	xjmp L2315
X223:
X161:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X224
	xjmp L2315
X224:
X162:
	.dbline 2387
	.dbline 2395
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
	breq X225
	xjmp L2321
X225:
X163:
	.dbline 2395
	.dbline 2396
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 2397
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2398
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2400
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
	.dbline 2401
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2404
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
	.dbline 2405
; 		 	   MOb_buffer[9].buffer[1] = (Menu1OID.length & 0x00FF);
	lds R24,_Menu1OID
	lds R25,_Menu1OID+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2407
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Menu1OID.CRC & 0xFF00) >> 8); 
	lds R24,_Menu1OID+2
	lds R25,_Menu1OID+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2408
; 		 	   MOb_buffer[9].buffer[3] = (Menu1OID.CRC & 0x00FF);
	lds R24,_Menu1OID+2
	lds R25,_Menu1OID+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2410
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Menu1OID_Message+0);   //0x00
	lds R2,_Menu1OID_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2412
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
	.dbline 2414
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
	.dbline 2416
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(Menu1OID_Message+3);   //4
	lds R2,_Menu1OID_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2417
; 			   }
	xjmp L275
L2321:
	.dbline 2418
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L275
X164:
	.dbline 2418
	.dbline 2419
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2420
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2421
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2423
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
	.dbline 2425
; 			  
; 			   MOb_buffer[9].buffer[0] = *(Menu1OID_Message+4); //0x03
	lds R2,_Menu1OID_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2426
; 			   MOb_buffer[9].buffer[1] = *(Menu1OID_Message+5); //0x01
	lds R2,_Menu1OID_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2427
; 			   MOb_buffer[9].buffer[2] = *(Menu1OID_Message+6); //0x03
	lds R2,_Menu1OID_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2428
; 			   MOb_buffer[9].buffer[3] = *(Menu1OID_Message+7); //0x02
	lds R2,_Menu1OID_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2429
; 			   MOb_buffer[9].buffer[4] = *(Menu1OID_Message+8); //0x03
	lds R2,_Menu1OID_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2430
; 			   MOb_buffer[9].buffer[5] = *(Menu1OID_Message+9); //0x03
	lds R2,_Menu1OID_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2431
; 			   MOb_buffer[9].buffer[6] = *(Menu1OID_Message+10); //0x03
	lds R2,_Menu1OID_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2432
; 			   MOb_buffer[9].buffer[7] = *(Menu1OID_Message+11); //0x04
	lds R2,_Menu1OID_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2433
; 			   }
	.dbline 2434
; 			}
	xjmp L275
L2315:
	.dbline 2436
; 		
; 		 else {
	.dbline 2437
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 2438
; 			  } 
	.dbline 2439
; 		 break;
	xjmp L275
L274:
	.dbline 2441
; 	default:
; 	 	ERROR_LED_ON;
	sbi 0x5,1
	.dbline 2442
; 		}
L275:
	.dbline -2
L273:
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
_MenuName1::
	.blkb 4
	.dbstruct 0 4 .1
	.dbfield 0 length i
	.dbfield 2 CRC i
	.dbend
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
