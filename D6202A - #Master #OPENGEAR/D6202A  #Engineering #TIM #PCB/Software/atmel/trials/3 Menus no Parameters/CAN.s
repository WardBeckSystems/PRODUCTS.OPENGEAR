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
_MenuSet_Message::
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
	.byte 'P,'r
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'o,'d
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
	.dbsym e MenuSet_Message _MenuSet_Message A[14:14]c
_MenuSet1_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'A,'u
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'd,'i
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'o,'s
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e MenuSet1_Message _MenuSet1_Message A[11:11]c
_Parameter1_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,34
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,1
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
	.byte 0,5
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'L,'o
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'c,'k
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,8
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
	.dbsym e Parameter1_Message _Parameter1_Message A[38:38]c
_Parameter2_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 2,34
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,1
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
	.byte 0,5
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'L,'o
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'c,'k
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,8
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
	.dbsym e Parameter2_Message _Parameter2_Message A[38:38]c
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
	.dbline 128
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
; #define  FRAME_TIMER_CONSTANT 500
; 
; ///////////////////////////////////////////////////////////
; 
; unsigned int CAN_FRAME_ID_LOW = 0, CAN_FRAME_ID_HIGH = 0;
; unsigned char receptions = 0, destination_address, message_type, length;
; unsigned char flags, frame_count, mob_temp;
; unsigned char allow_tx = NO, command_response = NO, initial_start = NO;
; unsigned long time_elasped = TIMER_CONSTANT, timer_constant = TIMER_CONSTANT;
; unsigned char message_test_buffer[100], message_index = 0;
; 
; char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
; char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
; char MenuName0_Message[] = {0x00, 0x00, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL}; 
; 
; char MenuSet_Message[] = {0x00, 0x00, 0x00, 10, chP, chr, cho, chd, SPACE, chI, chn, chf, cho, NULL};
; char MenuSet1_Message[] = {0x00, 0x01, 0x00, 7, chA, chu, chd, chi, cho, chs, NULL};
; 
; // AES1 
; char Parameter1_Message[] = {0x00, 0x01, 0x01, 34, 0x00, INT8U_PARAM_TYPE, 2, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_NONE, 5, chA, chE, chS, NO1, NULL, CHOICE_CONSTRAINT, 20,
; 							2, 0x00, 0x00, 5, chL, cho, chc, chk, NULL, 0x00, 0x01, 8, chN, cho, 
; 							SPACE, chL, cho, chc, chk, NULL};
; // AES2
; char Parameter2_Message[] = {0x00, 0x01, 0x02, 34, 0x00, INT8U_PARAM_TYPE, 2, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_NONE, 5, chA, chE, chS, NO2, NULL, CHOICE_CONSTRAINT, 20,
; 							2, 0x00, 0x00, 5, chL, cho, chc, chk, NULL, 0x00, 0x01, 8, chN, cho, 
; 							SPACE, chL, cho, chc, chk, NULL};
; 
; extern unsigned char mod_address;
; typedef struct {
; 		unsigned int length;
; 		unsigned int CRC;
; 		} MultiFrameMessage;
; MultiFrameMessage Parameter1, Parameter2, MenuSet, MenuSet1, MenuName, MenuName0, MenuName1;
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
	.dbline 129
;  if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
	lds R24,225
	andi R24,64
	cpi R24,64
	brne L4
X0:
	.dbline 129
	.dbline 130
;  	CANPAGE = (0x0E << 4);		// select MOb14
	ldi R24,224
	sts 237,R24
	.dbline 131
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 132
; 	CANRX(14);
	ldi R16,14
	xcall _CANRX
	.dbline 133
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 134
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 135
; 	}
	xjmp L5
L4:
	.dbline 136
;  else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
	lds R24,225
	andi R24,32
	cpi R24,32
	brne L6
X1:
	.dbline 136
	.dbline 137
;  	CANPAGE = (0x0D << 4);		// select MOb13
	ldi R24,208
	sts 237,R24
	.dbline 138
; 	CANSTMOB = 0x00;   			// reset MOb13 status
	clr R2
	sts 238,R2
	.dbline 139
; 	CANRX(13);
	ldi R16,13
	xcall _CANRX
	.dbline 140
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 141
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 142
; 	}
	xjmp L7
L6:
	.dbline 143
;  else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
	lds R24,225
	andi R24,16
	cpi R24,16
	brne L8
X2:
	.dbline 143
	.dbline 144
;  	CANPAGE = (0x0C << 4);		// select MOb12
	ldi R24,192
	sts 237,R24
	.dbline 145
; 	CANSTMOB = 0x00;   			// reset MOb12 status
	clr R2
	sts 238,R2
	.dbline 146
; 	CANRX(12);
	ldi R16,12
	xcall _CANRX
	.dbline 147
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 148
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 149
; 	}
	xjmp L9
L8:
	.dbline 150
;  else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
	lds R24,225
	andi R24,8
	cpi R24,8
	brne L10
X3:
	.dbline 150
	.dbline 151
;  	CANPAGE = (0x0B << 4);		// select MOb11
	ldi R24,176
	sts 237,R24
	.dbline 152
; 	CANSTMOB = 0x00;   			// reset MOb11 status
	clr R2
	sts 238,R2
	.dbline 153
; 	CANRX(11);
	ldi R16,11
	xcall _CANRX
	.dbline 154
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 155
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 156
; 	}
	xjmp L11
L10:
	.dbline 157
;  else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
	lds R24,225
	andi R24,4
	cpi R24,4
	brne L12
X4:
	.dbline 157
	.dbline 158
;  	CANPAGE = (0x0A << 4);		// select MOb10
	ldi R24,160
	sts 237,R24
	.dbline 159
; 	CANSTMOB = 0x00;   			// reset MOb10 status
	clr R2
	sts 238,R2
	.dbline 160
; 	CANRX(10);
	ldi R16,10
	xcall _CANRX
	.dbline 161
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 162
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 163
; 	}
	xjmp L13
L12:
	.dbline 171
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
	.dbline 171
	.dbline 172
;  	CANPAGE = (0x08 << 4);		// select MOb8
	ldi R24,128
	sts 237,R24
	.dbline 173
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 174
; 	CANRX(8);
	ldi R16,8
	xcall _CANRX
	.dbline 175
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 177
; 	//CANTX(9);
; 	}
	xjmp L15
L14:
	.dbline 178
;  else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
	lds R24,224
	andi R24,128
	cpi R24,128
	brne L16
X6:
	.dbline 178
	.dbline 179
;  	CANPAGE = (0x07 << 4);		// select MOb7
	ldi R24,112
	sts 237,R24
	.dbline 180
; 	CANSTMOB = 0x00;   			// reset MOb7 status
	clr R2
	sts 238,R2
	.dbline 181
; 	CANRX(7);
	ldi R16,7
	xcall _CANRX
	.dbline 182
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 184
; 	//CANTX(9);
; 	}
	xjmp L17
L16:
	.dbline 185
;  else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
	lds R24,224
	andi R24,64
	cpi R24,64
	brne L18
X7:
	.dbline 185
	.dbline 186
;  	CANPAGE = (0x06 << 4);		// select MOb6
	ldi R24,96
	sts 237,R24
	.dbline 187
; 	CANSTMOB = 0x00;   			// reset MOb6 status
	clr R2
	sts 238,R2
	.dbline 188
; 	CANRX(6);
	ldi R16,6
	xcall _CANRX
	.dbline 189
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 191
; 	//CANTX(9);
; 	}
	xjmp L19
L18:
	.dbline 192
;  else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
	lds R24,224
	andi R24,32
	cpi R24,32
	brne L20
X8:
	.dbline 192
	.dbline 193
;  	CANPAGE = (0x05 << 4);		// select MOb5
	ldi R24,80
	sts 237,R24
	.dbline 194
; 	CANSTMOB = 0x00;   			// reset MOb5 status
	clr R2
	sts 238,R2
	.dbline 195
; 	CANRX(5);
	ldi R16,5
	xcall _CANRX
	.dbline 196
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 198
; 	//CANTX(9);
; 	}
	xjmp L21
L20:
	.dbline 199
;  else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
	lds R24,224
	andi R24,16
	cpi R24,16
	brne L22
X9:
	.dbline 199
	.dbline 200
;  	CANPAGE = (0x04 << 4);		// select MOb4
	ldi R24,64
	sts 237,R24
	.dbline 201
; 	CANSTMOB = 0x00;   			// reset MOb4 status
	clr R2
	sts 238,R2
	.dbline 202
; 	CANRX(4);
	ldi R16,4
	xcall _CANRX
	.dbline 203
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 205
; 	//CANTX(9);
; 	}
	xjmp L23
L22:
	.dbline 206
;  else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
	lds R24,224
	andi R24,8
	cpi R24,8
	brne L24
X10:
	.dbline 206
	.dbline 207
;  	CANPAGE = (0x03 << 4);		// select MOb3
	ldi R24,48
	sts 237,R24
	.dbline 208
; 	CANSTMOB = 0x00;   			// reset MOb3 status
	clr R2
	sts 238,R2
	.dbline 209
; 	CANRX(3);
	ldi R16,3
	xcall _CANRX
	.dbline 210
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 212
; 	//CANTX(9);
; 	}
	xjmp L25
L24:
	.dbline 213
;  else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
	lds R24,224
	andi R24,4
	cpi R24,4
	brne L26
X11:
	.dbline 213
	.dbline 214
;  	CANPAGE = (0x02 << 4);		// select MOb2
	ldi R24,32
	sts 237,R24
	.dbline 215
; 	CANSTMOB = 0x00;   			// reset MOb2 status
	clr R2
	sts 238,R2
	.dbline 216
; 	CANRX(2);
	ldi R16,2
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
	xjmp L27
L26:
	.dbline 220
;  else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	brne L28
X12:
	.dbline 220
	.dbline 221
;  	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 222
; 	CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 223
; 	CANRX(1);
	ldi R16,1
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
	xjmp L29
L28:
	.dbline 227
;  else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	brne L30
X13:
	.dbline 227
	.dbline 228
;  	CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 229
; 	CANSTMOB = 0x00;   			// reset MOb0 status
	sts 238,R2
	.dbline 230
; 	CANRX(0);
	clr R16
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
	.dbline 238
; }
; 
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier)
; {
	.dbline 239
;  unsigned char message_length = 0;
	clr R22
	.dbline 240
;  unsigned char i = 0;
	clr R20
	.dbline 242
;   
;  message_length = (CANCDMOB & 0x0F);
	lds R22,239
	andi R22,15
	.dbline 243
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
	.dbline 245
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
	.dbline 245
	.dbline 247
;  //if (message_length != 0){
;   	 allow_tx = YES;
	ldi R24,1
	sts _allow_tx,R24
	.dbline 248
; 	 ERROR_LED_OFF;
	cbi 0x5,1
	.dbline 249
; 	 command_response = YES;
	sts _command_response,R24
	.dbline 250
; 	 COM_ACTIVITY_LED_ON;
	sbi 0x5,0
	.dbline 252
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
	.dbline 254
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
	.dbline 255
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
	.dbline 256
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
	.dbline 257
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
	.dbline 258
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
	.dbline 260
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
	.dbline 261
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
	.dbline 263
; 	 
; 	 message_test_buffer[message_index] = message_type;
	ldi R24,<_message_test_buffer
	ldi R25,>_message_test_buffer
	lds R30,_message_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 264
; 	 if (message_index < (sizeof(message_test_buffer)))
	lds R24,_message_index
	cpi R24,100
	brsh L44
X16:
	.dbline 265
; 	 	message_index++;
	subi R24,255    ; addi 1
	sts _message_index,R24
	xjmp L45
L44:
	.dbline 267
; 	 else
; 	 	 message_index = 0;
	clr R2
	sts _message_index,R2
L45:
	.dbline 269
; 	 
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	clr R20
	xjmp L49
L46:
	.dbline 269
	.dbline 270
; 	   	  WDR();
	wdr
	.dbline 271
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
	.dbline 272
; 		  }
L47:
	.dbline 269
	inc R20
L49:
	.dbline 269
	cpi R20,8
	brlo L46
X17:
	.dbline 273
; 	 for (i = 0; i < message_length; i++){
	clr R20
	xjmp L54
L51:
	.dbline 273
	.dbline 274
; 	   	  WDR();
	wdr
	.dbline 275
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R20
	sts 237,R2
	.dbline 276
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
	.dbline 277
; 		  }
L52:
	.dbline 273
	inc R20
L54:
	.dbline 273
	cp R20,R22
	brlo L51
X18:
	.dbline 279
; 	 
; 	 DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	mov R16,R10
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 280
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
	.dbline 303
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
	.dbline 307
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L60
L57:
	.dbline 307
	.dbline 308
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
	.dbline 309
; 	 temp = data[ix];
	movw R30,R20
	add R30,R12
	adc R31,R13
	ldd R22,z+0
	.dbline 310
; 	 }
L58:
	.dbline 307
	subi R20,255  ; offset = 1
	sbci R21,255
L60:
	.dbline 307
	cp R20,R14
	cpc R21,R15
	brlt L57
X21:
	.dbline 311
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
	.dbline 315
; }
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 316
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 316
	clr R18
	xjmp L63
L62:
	.dbline 317
;  while (i < 2){   //RX MObs
	.dbline 318
;  	 WDR();
	wdr
	.dbline 320
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 322
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 324
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 331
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
	.dbline 332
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
	.dbline 333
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
	.dbline 334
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
	.dbline 335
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
	.dbline 338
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
	.dbline 347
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
	.dbline 353
; 	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  //CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
; 	  	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 354
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 356
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 359
; 	 //CANIDM4 = 0xFF;
;  	 //CANIDM3 = 0xFF;
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 362
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 WDR();
	wdr
	.dbline 365
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 366
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 368
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 369
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 371
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 372
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 374
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L74
L71:
	.dbline 375
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L72:
	.dbline 374
	inc R18
L74:
	.dbline 374
	cpi R18,8
	brlo L71
X22:
	.dbline 376
;  	 i++;
	inc R16
	.dbline 377
; 	 }
L63:
	.dbline 317
	cpi R16,2
	brsh X30
	xjmp L62
X30:
X23:
	xjmp L76
L75:
	.dbline 380
;  
;  #ifdef RECEIVE_MOB
;  while (i < 10){  //TX MObs
	.dbline 381
;  	 WDR();
	wdr
	.dbline 383
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 385
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 387
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x46;
	ldi R24,70
	sts 239,R24
	.dbline 394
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
	.dbline 395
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
	.dbline 396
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
	.dbline 397
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 398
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
	.dbline 399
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
	.dbline 402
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
	.dbline 405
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
	.dbline 408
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
	.dbline 411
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
	.dbline 419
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
	.dbline 420
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 421
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 422
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 424
; 	 
; 	 WDR();
	wdr
	.dbline 427
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 428
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 430
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 431
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 433
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 434
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 436
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L92
L89:
	.dbline 437
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L90:
	.dbline 436
	inc R18
L92:
	.dbline 436
	cpi R18,8
	brlo L89
X24:
	.dbline 438
;      i++;
	inc R16
	.dbline 439
;  	 }
L76:
	.dbline 380
	cpi R16,10
	brsh X31
	xjmp L75
X31:
X25:
	xjmp L94
L93:
	.dbline 442
;   #endif
;   
;   while (i < (NO_MOb_buffers-1)){  //RX MObs
	.dbline 443
;  	 WDR();
	wdr
	.dbline 445
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 447
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 449
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 456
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
	.dbline 457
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
	.dbline 458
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
	.dbline 459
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
	.dbline 460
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
	.dbline 461
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 471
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
	.dbline 481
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
	.dbline 484
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 485
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 487
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 490
; 	 
; 	 
; 	 WDR();
	wdr
	.dbline 493
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 494
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 496
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 497
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 499
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 500
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 502
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L105
L102:
	.dbline 503
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L103:
	.dbline 502
	inc R18
L105:
	.dbline 502
	cpi R18,8
	brlo L102
X26:
	.dbline 504
;      i++;
	inc R16
	.dbline 505
;  	 }
L94:
	.dbline 442
	cpi R16,14
	brsh X32
	xjmp L93
X32:
X27:
	xjmp L107
L106:
	.dbline 507
; 	 
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 508
;  	 WDR();
	wdr
	.dbline 510
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 512
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 514
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 521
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
	.dbline 522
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
	.dbline 523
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
	.dbline 524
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
	.dbline 525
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
	.dbline 526
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 536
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
	.dbline 546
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
	.dbline 549
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 550
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 552
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 555
; 	 
; 	 
; 	 WDR();
	wdr
	.dbline 558
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 559
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 561
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 562
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 564
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 565
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 567
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L118
L115:
	.dbline 568
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L116:
	.dbline 567
	inc R18
L118:
	.dbline 567
	cpi R18,8
	brlo L115
X28:
	.dbline 569
;      i++;
	inc R16
	.dbline 570
;  	 }
L107:
	.dbline 507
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
	.dbline 575
; 
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 578
;  unsigned char temp;
;  
;  CANreset();
	xcall _CANreset
	.dbline 579
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 582
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 583
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 585
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 588
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 590
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 592
;  // CAN General Interrupt Table
;  CANGIT = 0x80;	//pg 253
	ldi R24,128
	sts 218,R24
	.dbline 594
;  // CAN General Interrupt Enable Register
;  CANGIE = 0xA0; 	//pg 253
	ldi R24,160
	sts 219,R24
	.dbline 596
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 597
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 598
;  CANBT3 = 0x13;
	ldi R24,19
	sts 228,R24
	.dbline 612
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
	.dbline 618
;    
;       
; }
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 621
;    unsigned char temp;
;    
;    temp = sizeof(MenuSet_Message);
	ldi R20,14
	.dbline 622
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 623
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
	.dbline 625
;    
;    temp = sizeof(MenuName_Message);
	.dbline 626
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 627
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
	.dbline 629
;    
;    temp = sizeof(MenuName0_Message);
	ldi R20,16
	.dbline 630
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 631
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
	.dbline 633
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,18
	.dbline 634
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 635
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
	.dbline 637
;    
;    temp = sizeof(MenuSet1_Message);
	ldi R20,11
	.dbline 638
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 639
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
	.dbline 641
; 
;    temp = sizeof(Parameter1_Message);
	ldi R20,38
	.dbline 642
;    Parameter1.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter1+1,R3
	sts _Parameter1,R2
	.dbline 643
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
	.dbline 645
;    
;    temp = sizeof(Parameter2_Message);
	.dbline 646
;    Parameter2.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2+1,R3
	sts _Parameter2,R2
	.dbline 647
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
	.dbline 735
; 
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
	.dbline 736
;  unsigned char message_length = 6;
	ldi R20,6
	.dbline 737
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 737
	clr R12
	.dbline 740
;  
; // j = NO_TX_MObs;
;  if (allow_tx == YES){
	lds R24,_allow_tx
	cpi R24,1
	breq X37
	xjmp L129
X37:
X34:
	.dbline 740
	.dbline 741
;  	 WDR();
	wdr
	.dbline 743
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
	.dbline 744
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
	.dbline 745
; 	 MOb_buffer[MOB_identifier].message_type = (CANMSG_RESPONSE | message_type);
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	lds R24,_message_type
	ori R24,128
	std z+0,R24
	.dbline 746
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
	.dbline 748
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
	.dbline 749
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
	.dbline 753
; 		
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 755
; 	 
;    	  for (i = 0; i < length; i++){
	xjmp L139
L136:
	.dbline 755
	.dbline 756
; 	   	  WDR();
	wdr
	.dbline 757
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
	.dbline 758
; 	  	  }
L137:
	.dbline 755
	inc R10
L139:
	.dbline 755
	lds R2,_length
	cp R10,R2
	brlo L136
X35:
	.dbline 761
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
	.dbline 764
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
	.dbline 767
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
	.dbline 770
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
	.dbline 775
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 776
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
	xjmp L148
L147:
	.dbline 779
; 	  
; 	  while ((CANSTMOB & BIT6) == 0x00)
; 	  		WDR();
	wdr
L148:
	.dbline 778
	lds R2,238
	sbrs R2,6
	rjmp L147
X36:
	.dbline 781
; 	
; 	  allow_tx = NO;
	clr R2
	sts _allow_tx,R2
	.dbline 782
; 	}
L129:
	.dbline -2
L128:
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
	.dbline 786
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 787
;  if (allow_tx == NO){
	lds R2,_allow_tx
	tst R2
	breq X42
	xjmp L151
X42:
X38:
	.dbline 787
	.dbline 789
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
	brsh X43
	xjmp L153
X43:
X39:
	.dbline 789
	.dbline 790
; 	   allow_tx = YES;
	ldi R24,1
	sts _allow_tx,R24
	.dbline 792
; 	   //if ((frame_count == 0) && (initial_start == NO)){
; 	   if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L155
X40:
	.dbline 792
	.dbline 793
;     		COM_ACTIVITY_LED_OFF;
	cbi 0x5,0
	.dbline 794
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 801
; 			//destination_address = GEAR_CONTROLLER;
; 			//message_type = CANMSG_TRAP;
; 	   		//length = 1;
; 			//flags = 3;
; 			//MOb_buffer[9].buffer[0] = 0x00;
; 			
; 			message_type = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type,R24
	.dbline 802
; 	   		length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 803
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 804
; 			MOb_buffer[9].buffer[0] = 0x00; //rc = 0x00
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 805
; 			MOb_buffer[9].buffer[1] = 0x01; 
	ldi R24,1
	sts _MOb_buffer+126+6+1,R24
	.dbline 806
; 			MOb_buffer[9].buffer[2] = 0x01; //oid = 1.1
	sts _MOb_buffer+126+6+2,R24
	.dbline 807
; 			MOb_buffer[9].buffer[3] = 0x01; //data length = 2
	sts _MOb_buffer+126+6+3,R24
	.dbline 808
; 			MOb_buffer[9].buffer[4] = 0x00; 
	sts _MOb_buffer+126+6+4,R2
	.dbline 809
; 			MOb_buffer[9].buffer[5] = 0x00; //value = 0x0000
	sts _MOb_buffer+126+6+5,R2
	.dbline 811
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
	.dbline 812
; 			initial_start = YES;
	sts _initial_start,R24
	.dbline 814
; 			
; 			CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 815
; 	   		time_elasped = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	sts _time_elasped+1,R21
	sts _time_elasped,R20
	sts _time_elasped+2+1,R23
	sts _time_elasped+2,R22
	.dbline 817
; 	   
; 	   		}
	xjmp L152
L155:
	.dbline 818
; 	   else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L174
X41:
	.dbline 818
	.dbline 819
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 821
; 			
; 			CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 822
; 	   		time_elasped = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	sts _time_elasped+1,R21
	sts _time_elasped,R20
	sts _time_elasped+2+1,R23
	sts _time_elasped+2,R22
	.dbline 824
; 	   
; 			}
	xjmp L152
L174:
	.dbline 826
; 	   
; 	   else{
	.dbline 828
; 	   	    //COM_ACTIVITY_LED_OFF;
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 829
; 	   		message_type = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type,R24
	.dbline 830
; 	   		length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 831
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 832
; 			MOb_buffer[9].buffer[0] = 0x00;
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 833
; 			MOb_buffer[9].buffer[1] = 0x01;
	ldi R24,1
	sts _MOb_buffer+126+6+1,R24
	.dbline 834
; 			MOb_buffer[9].buffer[2] = 0x01;
	sts _MOb_buffer+126+6+2,R24
	.dbline 835
; 			MOb_buffer[9].buffer[3] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 836
; 			MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 837
; 			MOb_buffer[9].buffer[5] = 0x00;
	sts _MOb_buffer+126+6+5,R2
	.dbline 838
; 			timer_constant = TIMER_CONSTANT;
	ldi R20,64
	ldi R21,31
	ldi R22,0
	ldi R23,0
	sts _timer_constant+1,R21
	sts _timer_constant,R20
	sts _timer_constant+2+1,R23
	sts _timer_constant+2,R22
	.dbline 839
; 			}
	.dbline 843
; /*		   
; 	   CANTX(9);
; 	   time_elasped = 0;*/
; 	   }
	xjmp L152
L153:
	.dbline 845
;     else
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
	.dbline 846
; 	}
	xjmp L152
L151:
	.dbline 848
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
L152:
	.dbline -2
L150:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
;      MOB_index -> R16
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset300C
	.dbline -1
	.dbline 852
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 853
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 854
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,69
	ldi R30,0
	cpc R21,R30
	breq L197
X44:
	cpi R20,70
	ldi R30,0
	cpc R21,R30
	brne X111
	xjmp L206
X111:
X45:
	cpi R20,71
	ldi R30,0
	cpc R21,R30
	brne X112
	xjmp L267
X112:
X46:
	cpi R20,72
	ldi R30,0
	cpc R21,R30
	brne X113
	xjmp L626
X113:
X47:
	cpi R20,73
	ldi R30,0
	cpc R21,R30
	brne X114
	xjmp L687
X114:
X48:
	cpi R20,80
	ldi R30,0
	cpc R21,R30
	brne X115
	xjmp L736
X115:
X49:
	cpi R20,81
	ldi R30,0
	cpc R21,R30
	brne X116
	xjmp L878
X116:
X50:
	cpi R20,82
	ldi R30,0
	cpc R21,R30
	brne X117
	xjmp L907
X117:
X51:
	cpi R20,83
	ldi R30,0
	cpc R21,R30
	brne X118
	xjmp L1172
X118:
X52:
	xjmp L194
L197:
	.dbline 856
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 857
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 860
; 		 
; 		 // return code
; 		 MOb_buffer[9].buffer[0] = 0x00; 
	sts _MOb_buffer+126+6,R2
	.dbline 862
; 		 // number of parameters = 0x0001
; 		 MOb_buffer[9].buffer[1] = 0x00; 
	sts _MOb_buffer+126+6+1,R2
	.dbline 863
; 		 MOb_buffer[9].buffer[2] = 0x02; 
	ldi R24,2
	sts _MOb_buffer+126+6+2,R24
	.dbline 864
; 		 break;
	xjmp L195
L206:
	.dbline 866
; 	case CANMSG_GET_PARAM_OIDS:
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
	breq X119
	xjmp L207
X119:
X53:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L207
X54:
	.dbline 866
	.dbline 867
; 		 	length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 868
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 870
; 		 	// return code
; 		 	MOb_buffer[9].buffer[0] = 0x00; 
	sts _MOb_buffer+126+6,R2
	.dbline 872
; 		 	// index of first oid returned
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
	.dbline 873
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x00
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 875
; 			// number of oids returned
; 		 	MOb_buffer[9].buffer[3] = 0x02; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 877
; 		 	// array of object IDs
; 		 	MOb_buffer[9].buffer[4] = 0x01;
	ldi R24,1
	sts _MOb_buffer+126+6+4,R24
	.dbline 878
; 		 	MOb_buffer[9].buffer[5] = 0x01;
	sts _MOb_buffer+126+6+5,R24
	.dbline 879
; 			MOb_buffer[9].buffer[6] = 0x01;
	sts _MOb_buffer+126+6+6,R24
	.dbline 880
; 		 	MOb_buffer[9].buffer[7] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+7,R24
	.dbline 881
; 			}
	xjmp L195
L207:
	.dbline 882
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
	brne L240
X55:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L240
X56:
	.dbline 882
	.dbline 883
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 884
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 886
; 		 	// return code
; 		 	MOb_buffer[9].buffer[0] = 0x00; 
	sts _MOb_buffer+126+6,R2
	.dbline 888
; 		 	// index of first oid returned
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; 
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+1,R2
	.dbline 889
; 		 	MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; 
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 891
; 		 	// number of oids returned
; 		 	MOb_buffer[9].buffer[3] = 0x01; 
	ldi R24,1
	sts _MOb_buffer+126+6+3,R24
	.dbline 893
; 		 	// array of object IDs
; 		 	MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 894
; 		 	MOb_buffer[9].buffer[5] = 0x01;
	sts _MOb_buffer+126+6+5,R24
	.dbline 895
; 			}
	xjmp L195
L240:
	.dbline 897
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 898
; 		 break;
	xjmp L195
L267:
	.dbline 901
; 	case CANMSG_GET_DESCRIPTOR:
; 		 //OID for which descriptor
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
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
	breq X120
	xjmp L268
X120:
X57:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X121
	xjmp L268
X121:
X58:
	.dbline 901
	.dbline 902
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X122
	xjmp L274
X122:
X59:
	.dbline 902
	.dbline 903
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 904
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 906
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter1.length & 0xFF00) >> 8); 
	lds R24,_Parameter1
	lds R25,_Parameter1+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 907
; 		 	   MOb_buffer[9].buffer[1] = (Parameter1.length & 0x00FF);
	lds R24,_Parameter1
	lds R25,_Parameter1+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 909
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter1.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter1+2
	lds R25,_Parameter1+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 910
; 		 	   MOb_buffer[9].buffer[3] = (Parameter1.CRC & 0x00FF);
	lds R24,_Parameter1+2
	lds R25,_Parameter1+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 912
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+0);   //0x00
	lds R2,_Parameter1_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 914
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
	.dbline 915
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
	.dbline 917
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter1_Message+3);   //13
	lds R2,_Parameter1_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 918
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 920
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 921
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 923
; 			   
; 			   }
	xjmp L195
L274:
	.dbline 924
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L306
X60:
	.dbline 924
	.dbline 925
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 926
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 928
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter1_Message+4); //0x01
	lds R2,_Parameter1_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 930
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+5); //INT8U_PARAM_TYPE
	lds R2,_Parameter1_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 932
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter1_Message+6); //0x02
	lds R2,_Parameter1_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 934
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter1_Message+7); //ACCESS_READONLY
	lds R2,_Parameter1_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 936
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+8); //0x00
	lds R2,_Parameter1_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 938
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+9); //WIDGET_NONE
	lds R2,_Parameter1_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 940
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+10); //0x05
	lds R2,_Parameter1_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 942
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+11); //chA
	lds R2,_Parameter1_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 943
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 945
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 946
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 948
; 			   
; 			   }
	xjmp L195
L306:
	.dbline 949
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L339
X61:
	.dbline 949
	.dbline 950
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 951
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 952
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter1_Message+12); //chE
	lds R2,_Parameter1_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 953
; 		 	   MOb_buffer[9].buffer[1] = *(Parameter1_Message+13); //chS
	lds R2,_Parameter1_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 954
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter1_Message+14); //NO1
	lds R2,_Parameter1_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 955
; 			   MOb_buffer[9].buffer[3] = *(Parameter1_Message+15); //NULL
	lds R2,_Parameter1_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 957
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+16); //CHOICE_CONSTRAINT
	lds R2,_Parameter1_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 959
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+17); //20
	lds R2,_Parameter1_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 961
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+18); //2
	lds R2,_Parameter1_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 963
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+19); //0x00
	lds R2,_Parameter1_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 965
; 		 	   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 966
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 967
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 969
; 			   
; 			   }
	xjmp L195
L339:
	.dbline 970
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L372
X62:
	.dbline 970
	.dbline 971
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 972
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 974
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[0] = *(Parameter1_Message+20); //0x00
	lds R2,_Parameter1_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 976
; 			   // length  = 5
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+21); //5
	lds R2,_Parameter1_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 978
; 		 	   // lock
; 			   MOb_buffer[9].buffer[2] = *(Parameter1_Message+22); //chL
	lds R2,_Parameter1_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 979
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter1_Message+23); //cho
	lds R2,_Parameter1_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 980
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+24); //chc
	lds R2,_Parameter1_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 981
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+25); //chK
	lds R2,_Parameter1_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 982
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+26); //NULL
	lds R2,_Parameter1_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 984
; 			   // second choice
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+27); //0x00
	lds R2,_Parameter1_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 985
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 987
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 988
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 990
; 			   
; 			   }
	xjmp L195
L372:
	.dbline 991
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L405
X63:
	.dbline 991
	.dbline 992
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 993
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 995
; 		 	   // second choice
; 			   MOb_buffer[9].buffer[0] = *(Parameter1_Message+28); //0x01
	lds R2,_Parameter1_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 997
; 			   // length  = 8
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+29); //8
	lds R2,_Parameter1_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 999
; 		 	   // no lock
; 			   MOb_buffer[9].buffer[2] = *(Parameter1_Message+30); //chN
	lds R2,_Parameter1_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1000
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter1_Message+31); //cho
	lds R2,_Parameter1_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1001
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+32); //SPACE
	lds R2,_Parameter1_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1002
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+33); //chL
	lds R2,_Parameter1_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1003
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+34); //cho
	lds R2,_Parameter1_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1004
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+35); //chc
	lds R2,_Parameter1_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1005
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1007
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1008
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1010
; 			   
; 			   }
	xjmp L195
L405:
	.dbline 1011
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	breq X123
	xjmp L195
X123:
X64:
	.dbline 1011
	.dbline 1012
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1013
; 			   length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 1014
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter1_Message+36); //chk
	lds R2,_Parameter1_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1015
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+37); //NULL
	lds R2,_Parameter1_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1017
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1019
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
	.dbline 1021
; 			   
; 			   }
	.dbline 1023
; 		    
; 			}
	xjmp L195
L268:
	.dbline 1024
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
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
	breq X124
	xjmp L447
X124:
X65:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X125
	xjmp L447
X125:
X66:
	.dbline 1024
	.dbline 1025
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X126
	xjmp L453
X126:
X67:
	.dbline 1025
	.dbline 1026
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1027
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1029
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter2.length & 0xFF00) >> 8); 
	lds R24,_Parameter2
	lds R25,_Parameter2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1030
; 		 	   MOb_buffer[9].buffer[1] = (Parameter2.length & 0x00FF);
	lds R24,_Parameter2
	lds R25,_Parameter2+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1032
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter2.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter2+2
	lds R25,_Parameter2+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1033
; 		 	   MOb_buffer[9].buffer[3] = (Parameter2.CRC & 0x00FF);
	lds R24,_Parameter2+2
	lds R25,_Parameter2+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1035
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+0);   //0x00
	lds R2,_Parameter2_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1037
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
	.dbline 1038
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
	.dbline 1040
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter2_Message+3);   //13
	lds R2,_Parameter2_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1041
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1043
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1044
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1046
; 			   
; 			   }
	xjmp L195
L453:
	.dbline 1047
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L485
X68:
	.dbline 1047
	.dbline 1048
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1049
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1051
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter2_Message+4); //0x01
	lds R2,_Parameter2_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1053
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+5); //INT8U_PARAM_TYPE
	lds R2,_Parameter2_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1055
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+6); //0x02
	lds R2,_Parameter2_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1057
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+7); //ACCESS_READONLY
	lds R2,_Parameter2_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1059
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+8); //0x00
	lds R2,_Parameter2_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1061
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+9); //WIDGET_NONE
	lds R2,_Parameter2_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1063
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+10); //5
	lds R2,_Parameter2_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1065
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+11); //chA
	lds R2,_Parameter2_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1066
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1068
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1069
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1071
; 			   
; 			   }
	xjmp L195
L485:
	.dbline 1072
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L518
X69:
	.dbline 1072
	.dbline 1073
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1074
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1075
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter2_Message+12); //chE
	lds R2,_Parameter2_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1076
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+13); //chS
	lds R2,_Parameter2_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1077
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+14); //NO1
	lds R2,_Parameter2_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1078
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+15); //NULL
	lds R2,_Parameter2_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1080
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+16); //CHOICE_CONSTRAINT
	lds R2,_Parameter2_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1082
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+17); //20
	lds R2,_Parameter2_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1084
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+18); //2
	lds R2,_Parameter2_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1086
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+19); //0x00
	lds R2,_Parameter2_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1087
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1089
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1091
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1093
; 			   
; 			   }
	xjmp L195
L518:
	.dbline 1095
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L551
X70:
	.dbline 1095
	.dbline 1096
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1097
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1099
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[0] = *(Parameter2_Message+20); //0x00
	lds R2,_Parameter2_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1101
; 			   // length  = 5
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+21); //5
	lds R2,_Parameter2_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1103
; 		 	   // lock
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+22); //chL
	lds R2,_Parameter2_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1104
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+23); //cho
	lds R2,_Parameter2_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1105
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+24); //chc
	lds R2,_Parameter2_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1106
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+25); //chK
	lds R2,_Parameter2_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1107
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+26); //NULL
	lds R2,_Parameter2_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1109
; 			   // second choice
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+27); //0x00
	lds R2,_Parameter2_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1110
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1112
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1113
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1115
; 			   
; 			   }
	xjmp L195
L551:
	.dbline 1116
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L584
X71:
	.dbline 1116
	.dbline 1117
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1118
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1120
; 		 	   // second choice
; 			   MOb_buffer[9].buffer[0] = *(Parameter2_Message+28); //0x01
	lds R2,_Parameter2_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1122
; 			   // length  = 8
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+29); //8
	lds R2,_Parameter2_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1124
; 		 	   // no lock
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+30); //chN
	lds R2,_Parameter2_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1125
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+31); //cho
	lds R2,_Parameter2_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1126
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+32); //SPACE
	lds R2,_Parameter2_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1127
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+33); //chL
	lds R2,_Parameter2_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1128
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+34); //cho
	lds R2,_Parameter2_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1129
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+35); //chc
	lds R2,_Parameter2_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1130
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1132
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1133
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1135
; 			   
; 			   }
	xjmp L195
L584:
	.dbline 1136
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	breq X127
	xjmp L195
X127:
X72:
	.dbline 1136
	.dbline 1137
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1138
; 			   length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 1139
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter2_Message+36); //chk
	lds R2,_Parameter2_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1140
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+37); //NULL
	lds R2,_Parameter2_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1142
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1144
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
	.dbline 1145
; 			   }
	.dbline 1146
; 			}
	xjmp L195
L447:
	.dbline 1149
; 		
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 1151
; 			 
; 		 break;
	xjmp L195
L626:
	.dbline 1153
; 	case CANMSG_GET_PARAM_NAME:
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
	breq X128
	xjmp L627
X128:
X73:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L627
X74:
	.dbline 1153
	.dbline 1154
; 		 	length = 7;
	ldi R24,7
	sts _length,R24
	.dbline 1155
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1156
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 1158
; 		 	// OID for which the name will be provided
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
	.dbline 1159
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 1161
; 			// length including null = 3
; 		 	MOb_buffer[9].buffer[3] = 0x03; 
	ldi R24,3
	sts _MOb_buffer+126+6+3,R24
	.dbline 1163
; 		 	// name
; 		 	MOb_buffer[9].buffer[4] = chL;
	ldi R24,76
	sts _MOb_buffer+126+6+4,R24
	.dbline 1164
; 		 	MOb_buffer[9].buffer[5] = chK;
	ldi R24,75
	sts _MOb_buffer+126+6+5,R24
	.dbline 1166
; 		 	// null termination
; 		 	MOb_buffer[9].buffer[6] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+6,R2
	.dbline 1167
; 			}
	xjmp L195
L627:
	.dbline 1168
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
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
	breq X129
	xjmp L657
X129:
X75:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L657
X76:
	.dbline 1168
	.dbline 1169
; 		 	length = 7;
	ldi R24,7
	sts _length,R24
	.dbline 1170
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1171
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 1173
; 		 	// OID for which the name will be provided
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
	.dbline 1174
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
	.dbline 1176
; 			// length including null = 3
; 		 	MOb_buffer[9].buffer[3] = 0x03; 
	ldi R24,3
	sts _MOb_buffer+126+6+3,R24
	.dbline 1178
; 		 	// name
; 		 	MOb_buffer[9].buffer[4] = chN;
	ldi R24,78
	sts _MOb_buffer+126+6+4,R24
	.dbline 1179
; 		 	MOb_buffer[9].buffer[5] = chL;
	ldi R24,76
	sts _MOb_buffer+126+6+5,R24
	.dbline 1181
; 		 	// null termination
; 		 	MOb_buffer[9].buffer[6] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+6,R2
	.dbline 1182
; 			}
	xjmp L195
L657:
	.dbline 1184
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 1185
; 		 break;
	xjmp L195
L687:
	.dbline 1187
; 	case CANMSG_GET_PARAM:
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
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
	brne L688
X77:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L688
X78:
	.dbline 1187
	.dbline 1188
; 		 	length = 5;
	ldi R24,5
	sts _length,R24
	.dbline 1189
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1190
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 1192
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
	.dbline 1193
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 1195
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = 0x02; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 1197
; 		 	// value
; 		 	MOb_buffer[9].buffer[4] = 0x01;
	ldi R24,1
	sts _MOb_buffer+126+6+4,R24
	.dbline 1198
; 		 	}
	xjmp L195
L688:
	.dbline 1199
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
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
	brne L712
X79:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L712
X80:
	.dbline 1199
	.dbline 1200
; 		 	length = 5;
	ldi R24,5
	sts _length,R24
	.dbline 1201
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1202
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 1204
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
	.dbline 1205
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
	.dbline 1207
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = 0x02; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 1209
; 		 	// value
; 		 	MOb_buffer[9].buffer[4] = 0x01;
	ldi R24,1
	sts _MOb_buffer+126+6+4,R24
	.dbline 1210
; 		 	}
	xjmp L195
L712:
	.dbline 1212
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 1213
; 		 break;
	xjmp L195
L736:
	.dbline 1215
; 	case CANMSG_GET_MENUSET_NAME:
; 		  if (MOb_buffer[MOB_index].buffer[1] == 0x00){ //checking which menu
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X130
	xjmp L737
X130:
X81:
	.dbline 1215
	.dbline 1216
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X131
	xjmp L741
X131:
X82:
	.dbline 1216
	.dbline 1217
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 1218
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1219
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1221
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1222
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1225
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
	.dbline 1226
; 		 	   MOb_buffer[9].buffer[1] = (MenuSet.length & 0x00FF);
	lds R24,_MenuSet
	lds R25,_MenuSet+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1228
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuSet.CRC & 0xFF00) >> 8); 
	lds R24,_MenuSet+2
	lds R25,_MenuSet+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1229
; 		 	   MOb_buffer[9].buffer[3] = (MenuSet.CRC & 0x00FF);
	lds R24,_MenuSet+2
	lds R25,_MenuSet+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1231
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuSet_Message+0);   //0x00
	lds R2,_MenuSet_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1233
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
	.dbline 1235
; 			   // spare
; 			   MOb_buffer[9].buffer[6] = *(MenuSet_Message+2);   //0x00
	lds R2,_MenuSet_Message+2
	sts _MOb_buffer+126+6+6,R2
	.dbline 1237
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuSet_Message+3);   //12
	lds R2,_MenuSet_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1238
; 			   }
	xjmp L195
L741:
	.dbline 1239
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L772
X83:
	.dbline 1239
	.dbline 1240
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1241
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1242
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1244
; 			  
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1245
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1247
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuSet_Message+4); //chC
	lds R2,_MenuSet_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1248
; 			   MOb_buffer[9].buffer[1] = *(MenuSet_Message+5); //cha
	lds R2,_MenuSet_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1249
; 			   MOb_buffer[9].buffer[2] = *(MenuSet_Message+6); //chr
	lds R2,_MenuSet_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1250
; 		 	   MOb_buffer[9].buffer[3] = *(MenuSet_Message+7); //chd
	lds R2,_MenuSet_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1251
; 			   MOb_buffer[9].buffer[4] = *(MenuSet_Message+8); //SPACE
	lds R2,_MenuSet_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1252
; 			   MOb_buffer[9].buffer[5] = *(MenuSet_Message+9); //chI
	lds R2,_MenuSet_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1253
; 			   MOb_buffer[9].buffer[6] = *(MenuSet_Message+10); //chn
	lds R2,_MenuSet_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1254
; 			   MOb_buffer[9].buffer[7] = *(MenuSet_Message+11); //chf
	lds R2,_MenuSet_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1255
; 			   } 
	xjmp L195
L772:
	.dbline 1256
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	breq X132
	xjmp L195
X132:
X84:
	.dbline 1256
	.dbline 1257
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1258
; 			   length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 1259
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1261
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
	.dbline 1263
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuSet_Message+12); //cho
	lds R2,_MenuSet_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1264
; 			   MOb_buffer[9].buffer[1] = *(MenuSet_Message+13); //NULL
	lds R2,_MenuSet_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1265
; 			   } 
	.dbline 1266
; 			}
	xjmp L195
L737:
	.dbline 1268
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
	breq X133
	xjmp L814
X133:
X85:
	.dbline 1268
	.dbline 1269
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X134
	xjmp L818
X134:
X86:
	.dbline 1269
	.dbline 1270
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 1271
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1272
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1274
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1275
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1278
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
	.dbline 1279
; 		 	   MOb_buffer[9].buffer[1] = (MenuSet1.length & 0x00FF);
	lds R24,_MenuSet1
	lds R25,_MenuSet1+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1281
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuSet1.CRC & 0xFF00) >> 8); 
	lds R24,_MenuSet1+2
	lds R25,_MenuSet1+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1282
; 		 	   MOb_buffer[9].buffer[3] = (MenuSet1.CRC & 0x00FF);
	lds R24,_MenuSet1+2
	lds R25,_MenuSet1+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1284
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuSet1_Message+0);   //0x00
	lds R2,_MenuSet1_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1286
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
	.dbline 1288
; 			   // spare
; 			   MOb_buffer[9].buffer[6] = *(MenuSet1_Message+2);   //0x00
	lds R2,_MenuSet1_Message+2
	sts _MOb_buffer+126+6+6,R2
	.dbline 1290
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuSet1_Message+3);   //7
	lds R2,_MenuSet1_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1291
; 			   }
	xjmp L195
L818:
	.dbline 1292
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X135
	xjmp L195
X135:
X87:
	.dbline 1292
	.dbline 1293
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1294
; 			   length = 7;
	ldi R24,7
	sts _length,R24
	.dbline 1295
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1297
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
	.dbline 1299
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuSet1_Message+4); //chS
	lds R2,_MenuSet1_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1300
; 			   MOb_buffer[9].buffer[1] = *(MenuSet1_Message+5); //cht
	lds R2,_MenuSet1_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1301
; 			   MOb_buffer[9].buffer[2] = *(MenuSet1_Message+6); //cha
	lds R2,_MenuSet1_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1302
; 		 	   MOb_buffer[9].buffer[3] = *(MenuSet1_Message+7); //cht
	lds R2,_MenuSet1_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1303
; 			   MOb_buffer[9].buffer[4] = *(MenuSet1_Message+8); //chu
	lds R2,_MenuSet1_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1304
; 			   MOb_buffer[9].buffer[5] = *(MenuSet1_Message+9); //chs
	lds R2,_MenuSet1_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1305
; 			   MOb_buffer[9].buffer[6] = *(MenuSet1_Message+10); //NULL
	lds R2,_MenuSet1_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1306
; 			   } 
	.dbline 1307
; 			}
	xjmp L195
L814:
	.dbline 1310
; 			
; 		 
; 		 else {
	.dbline 1311
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 1312
; 			  }
	.dbline 1313
; 		 break;
	xjmp L195
L878:
	.dbline 1315
; 	case CANMSG_GET_MENU_COUNT:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1316
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1318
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
	brne L879
X88:
	.dbline 1318
	.dbline 1320
; 		 	// return code
; 		 	MOb_buffer[9].buffer[0] = 0x00; 
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 1322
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
	.dbline 1324
; 			// submenu count
; 		 	MOb_buffer[9].buffer[2] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+2,R24
	.dbline 1325
; 			}
	xjmp L195
L879:
	.dbline 1326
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
	brne L893
X89:
	.dbline 1326
	.dbline 1328
; 		 	// return code
; 		 	MOb_buffer[9].buffer[0] = 0x00; 
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 1330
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
	.dbline 1332
; 			// submenu count
; 		 	MOb_buffer[9].buffer[2] = 0x01;
	ldi R24,1
	sts _MOb_buffer+126+6+2,R24
	.dbline 1333
; 			}
	xjmp L195
L893:
	.dbline 1335
; 		 
; 		 else {
	.dbline 1336
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 1337
; 			  }
	.dbline 1338
; 		 break;
	xjmp L195
L907:
	.dbline 1340
; 	case CANMSG_GET_MENU_NAME:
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
	breq X136
	xjmp L908
X136:
X90:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X137
	xjmp L908
X137:
X91:
	.dbline 1340
	.dbline 1341
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X138
	xjmp L914
X138:
X92:
	.dbline 1341
	.dbline 1342
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 1343
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1344
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1346
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1347
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1350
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
	.dbline 1351
; 		 	   MOb_buffer[9].buffer[1] = (MenuName.length & 0x00FF);
	lds R24,_MenuName
	lds R25,_MenuName+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1353
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuName.CRC & 0xFF00) >> 8); 
	lds R24,_MenuName+2
	lds R25,_MenuName+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1354
; 		 	   MOb_buffer[9].buffer[3] = (MenuName.CRC & 0x00FF);
	lds R24,_MenuName+2
	lds R25,_MenuName+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1356
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuName_Message+0);   //0x00
	lds R2,_MenuName_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1358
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
	.dbline 1360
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
	.dbline 1362
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuName_Message+3);   //10
	lds R2,_MenuName_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1363
; 			   }
	xjmp L195
L914:
	.dbline 1364
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L946
X93:
	.dbline 1364
	.dbline 1365
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1366
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1367
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1369
; 			  
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1370
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1372
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName_Message+4); //chC
	lds R2,_MenuName_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1373
; 			   MOb_buffer[9].buffer[1] = *(MenuName_Message+5); //cha
	lds R2,_MenuName_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1374
; 			   MOb_buffer[9].buffer[2] = *(MenuName_Message+6); //chr
	lds R2,_MenuName_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1375
; 		 	   MOb_buffer[9].buffer[3] = *(MenuName_Message+7); //chd
	lds R2,_MenuName_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1376
; 			   MOb_buffer[9].buffer[4] = *(MenuName_Message+8); //SPACE
	lds R2,_MenuName_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1377
; 			   MOb_buffer[9].buffer[5] = *(MenuName_Message+9); //chI
	lds R2,_MenuName_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1378
; 			   MOb_buffer[9].buffer[6] = *(MenuName_Message+10); //chn
	lds R2,_MenuName_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1379
; 			   MOb_buffer[9].buffer[7] = *(MenuName_Message+11); //chf
	lds R2,_MenuName_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1380
; 			   } 
	xjmp L195
L946:
	.dbline 1381
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	breq X139
	xjmp L195
X139:
X94:
	.dbline 1381
	.dbline 1382
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1383
; 			   length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 1384
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1386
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
	.dbline 1388
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName_Message+12); //cho
	lds R2,_MenuName_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1389
; 			   MOb_buffer[9].buffer[1] = *(MenuName_Message+13); //NULL
	lds R2,_MenuName_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1390
; 			   }
	.dbline 1391
; 			}
	xjmp L195
L908:
	.dbline 1392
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
	breq X140
	xjmp L988
X140:
X95:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X141
	xjmp L988
X141:
X96:
	.dbline 1392
	.dbline 1393
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X142
	xjmp L994
X142:
X97:
	.dbline 1393
	.dbline 1394
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 1395
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1396
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1398
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1399
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1402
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
	.dbline 1403
; 		 	   MOb_buffer[9].buffer[1] = (MenuName1.length & 0x00FF);
	lds R24,_MenuName1
	lds R25,_MenuName1+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1405
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuName1.CRC & 0xFF00) >> 8); 
	lds R24,_MenuName1+2
	lds R25,_MenuName1+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1406
; 		 	   MOb_buffer[9].buffer[3] = (MenuName1.CRC & 0x00FF);
	lds R24,_MenuName1+2
	lds R25,_MenuName1+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1408
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuName1_Message+0);   //0x00
	lds R2,_MenuName1_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1410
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
	.dbline 1412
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
	.dbline 1414
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuName1_Message+3);   //14
	lds R2,_MenuName1_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1415
; 			   }
	xjmp L195
L994:
	.dbline 1416
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1026
X98:
	.dbline 1416
	.dbline 1417
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1418
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1419
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1421
; 			  
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1422
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1424
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName1_Message+4); //chC
	lds R2,_MenuName1_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1425
; 			   MOb_buffer[9].buffer[1] = *(MenuName1_Message+5); //cha
	lds R2,_MenuName1_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1426
; 			   MOb_buffer[9].buffer[2] = *(MenuName1_Message+6); //chr
	lds R2,_MenuName1_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1427
; 		 	   MOb_buffer[9].buffer[3] = *(MenuName1_Message+7); //chd
	lds R2,_MenuName1_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1428
; 			   MOb_buffer[9].buffer[4] = *(MenuName1_Message+8); //SPACE
	lds R2,_MenuName1_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1429
; 			   MOb_buffer[9].buffer[5] = *(MenuName1_Message+9); //chS
	lds R2,_MenuName1_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1430
; 			   MOb_buffer[9].buffer[6] = *(MenuName1_Message+10); //che
	lds R2,_MenuName1_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1431
; 			   MOb_buffer[9].buffer[7] = *(MenuName1_Message+11); //cht
	lds R2,_MenuName1_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1432
; 			   } 
	xjmp L195
L1026:
	.dbline 1433
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	breq X143
	xjmp L195
X143:
X99:
	.dbline 1433
	.dbline 1434
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1435
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1436
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1438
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
	.dbline 1440
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName1_Message+12); //cht
	lds R2,_MenuName1_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1441
; 			   MOb_buffer[9].buffer[1] = *(MenuName1_Message+13); //chi
	lds R2,_MenuName1_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1442
; 			   MOb_buffer[9].buffer[2] = *(MenuName1_Message+14); //chn
	lds R2,_MenuName1_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1443
; 			   MOb_buffer[9].buffer[3] = *(MenuName1_Message+15); //chg
	lds R2,_MenuName1_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1444
; 			   MOb_buffer[9].buffer[4] = *(MenuName1_Message+16); //chs
	lds R2,_MenuName1_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1445
; 			   MOb_buffer[9].buffer[5] = *(MenuName1_Message+17); //NULL
	lds R2,_MenuName1_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1446
; 			   }
	.dbline 1447
; 			}
	xjmp L195
L988:
	.dbline 1449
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
	breq X144
	xjmp L1084
X144:
X100:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X145
	xjmp L1084
X145:
X101:
	.dbline 1449
	.dbline 1450
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X146
	xjmp L1090
X146:
X102:
	.dbline 1450
	.dbline 1451
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 1452
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1453
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1455
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1456
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1459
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
	.dbline 1460
; 		 	   MOb_buffer[9].buffer[1] = (MenuName0.length & 0x00FF);
	lds R24,_MenuName0
	lds R25,_MenuName0+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1462
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuName0.CRC & 0xFF00) >> 8); 
	lds R24,_MenuName0+2
	lds R25,_MenuName0+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1463
; 		 	   MOb_buffer[9].buffer[3] = (MenuName0.CRC & 0x00FF);
	lds R24,_MenuName0+2
	lds R25,_MenuName0+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1465
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuName0_Message+0);   //0x00
	lds R2,_MenuName0_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1467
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
	.dbline 1469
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
	.dbline 1471
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuName0_Message+3);   //12
	lds R2,_MenuName0_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1472
; 			   }
	xjmp L195
L1090:
	.dbline 1473
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1122
X103:
	.dbline 1473
	.dbline 1474
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1475
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1476
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1478
; 			  
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,244
	ldi R25,1
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1479
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1481
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName0_Message+4); //chC
	lds R2,_MenuName0_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1482
; 			   MOb_buffer[9].buffer[1] = *(MenuName0_Message+5); //cha
	lds R2,_MenuName0_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1483
; 			   MOb_buffer[9].buffer[2] = *(MenuName0_Message+6); //chr
	lds R2,_MenuName0_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1484
; 		 	   MOb_buffer[9].buffer[3] = *(MenuName0_Message+7); //chd
	lds R2,_MenuName0_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1485
; 			   MOb_buffer[9].buffer[4] = *(MenuName0_Message+8); //SPACE
	lds R2,_MenuName0_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1486
; 			   MOb_buffer[9].buffer[5] = *(MenuName0_Message+9); //chS
	lds R2,_MenuName0_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1487
; 			   MOb_buffer[9].buffer[6] = *(MenuName0_Message+10); //cht
	lds R2,_MenuName0_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1488
; 			   MOb_buffer[9].buffer[7] = *(MenuName0_Message+11); //cha
	lds R2,_MenuName0_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1489
; 			   } 
	xjmp L195
L1122:
	.dbline 1490
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	breq X147
	xjmp L195
X147:
X104:
	.dbline 1490
	.dbline 1491
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1492
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 1493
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
	.dbline 1497
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName0_Message+12); //cht
	lds R2,_MenuName0_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1498
; 			   MOb_buffer[9].buffer[1] = *(MenuName0_Message+13); //chu
	lds R2,_MenuName0_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1499
; 			   MOb_buffer[9].buffer[2] = *(MenuName0_Message+14); //chs
	lds R2,_MenuName0_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1500
; 			   MOb_buffer[9].buffer[3] = *(MenuName0_Message+15); //NULL
	lds R2,_MenuName0_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1501
; 			   }
	.dbline 1502
; 			}
	xjmp L195
L1084:
	.dbline 1505
; 		
; 		 
; 		 else{
	.dbline 1506
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 1507
; 			  }
	.dbline 1508
; 		 break;
	xjmp L195
L1172:
	.dbline 1510
; 	case CANMSG_GET_MENU_OIDS:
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
	breq X148
	xjmp L1173
X148:
X105:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L1173
X106:
	.dbline 1510
	.dbline 1511
; 		 	length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1512
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 1513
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
	.dbline 1514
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
	.dbline 1515
; 		 	MOb_buffer[9].buffer[3] = 0x02; // number of objects in submenu is 1
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 1516
; 		 	MOb_buffer[9].buffer[4] = 0x01;
	ldi R24,1
	sts _MOb_buffer+126+6+4,R24
	.dbline 1517
; 		 	MOb_buffer[9].buffer[5] = 0x01; // the first 0x0101
	sts _MOb_buffer+126+6+5,R24
	.dbline 1518
; 			MOb_buffer[9].buffer[6] = 0x01;
	sts _MOb_buffer+126+6+6,R24
	.dbline 1519
; 		 	MOb_buffer[9].buffer[7] = 0x02; // the second 0x0102
	ldi R24,2
	sts _MOb_buffer+126+6+7,R24
	.dbline 1520
; 			}
	xjmp L195
L1173:
	.dbline 1521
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
	breq X149
	xjmp L1206
X149:
X107:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1206
X108:
	.dbline 1521
	.dbline 1522
; 		 	length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1523
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 1524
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
	.dbline 1525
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
	.dbline 1526
; 		 	MOb_buffer[9].buffer[3] = 0x02; // number of objects in submenu is 1
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 1527
; 		 	MOb_buffer[9].buffer[4] = 0x01;
	ldi R24,1
	sts _MOb_buffer+126+6+4,R24
	.dbline 1528
; 		 	MOb_buffer[9].buffer[5] = 0x01; // the first 0x0101
	sts _MOb_buffer+126+6+5,R24
	.dbline 1529
; 			MOb_buffer[9].buffer[6] = 0x01;
	sts _MOb_buffer+126+6+6,R24
	.dbline 1530
; 		 	MOb_buffer[9].buffer[7] = 0x02; // the second 0x0102
	ldi R24,2
	sts _MOb_buffer+126+6+7,R24
	.dbline 1531
; 			}
	xjmp L195
L1206:
	.dbline 1532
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
	brne L1239
X109:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L1239
X110:
	.dbline 1532
	.dbline 1533
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1534
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 1535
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
	.dbline 1536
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
	.dbline 1537
; 		 	MOb_buffer[9].buffer[3] = 0x01; // number of objects in submenu is 1
	ldi R24,1
	sts _MOb_buffer+126+6+3,R24
	.dbline 1538
; 		 	MOb_buffer[9].buffer[4] = 0x01;
	sts _MOb_buffer+126+6+4,R24
	.dbline 1539
; 		 	MOb_buffer[9].buffer[5] = 0x01; // the first 0x0101
	sts _MOb_buffer+126+6+5,R24
	.dbline 1540
; 			}
	xjmp L195
L1239:
	.dbline 1541
; 		 else {
	.dbline 1542
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 1543
; 			  } 
	.dbline 1544
; 		 break;
	xjmp L195
L194:
	.dbline 1546
; 	default:
; 	 	ERROR_LED_ON;
	sbi 0x5,1
	.dbline 1547
; 		}
L195:
	.dbline -2
L193:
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
_message_type::
	.blkb 1
	.dbsym e message_type _message_type c
_destination_address::
	.blkb 1
	.dbsym e destination_address _destination_address c
; }
; 		
;   
