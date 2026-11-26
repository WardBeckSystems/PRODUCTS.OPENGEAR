NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   1E094   0002 =      2. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1E094  __func_lit_start
       1E096  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   1E096   0218 =    536. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1E096  __lit_start
       1E0AE  _crcTable
       1E2AE  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   1E2AE   001A =     26. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1E2AE  __idata_start
       1E2C8  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   1E2C8   1C30 =   7216. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       F164  __start
       F164  __text_start
       F18A  _exit
       F18B  _getAdcValue
       F1A6  _getAdcBin
       F1B7  _getSlotID
       F1BC  _flashReadPage
       F1E0  _flashErasePage
       F1EE  _flashStorePage
       F1FC  _flashEnableRWW
       F203  _flashWritePage
       F254  _writeUint
       F25E  _readUint
       F266  _writeUlong
       F27D  _readUlong
       F2A8  _bootApp
       F2B0  _rxHandler
       F30B  _main
       F390  _canInit
       F3FD  candrv.c:enableRxMob
       F42B  candrv.c:disableRxMob
       F43E  _findRxAddress
       F452  _canAddRxAddress
       F47B  _canRemoveRxAddress
       F493  _canResetMob
       F4AE  _canISR
       F584  _canSetLocalAddr
       F589  _canTxSpace
       F5A1  _canSetRxHandler
       F5A6  candrv.c:startTx
       F5F2  _queueTx
       F62B  _canSend
       F6C2  _sendCanErrorMessage
       F6D6  _clearRxMessage
       F6DF  _getEmptyRxMessage
       F6FE  _getRxMessageOf
       F723  _getRxMessageForAddr
       F740  _clearOldRxMessages
       F75E  _receiveFrame
       F876  _canReceive
       F89A  _clockInit
       F8A7  _timer_isr
       F8D9  _getSecond
       F8DC  _getTickCount
       F8E4  _getMessageCrc
       F90D  _eepromReadByte
       F914  __eepromWriteByte
       F91C  _eepromWriteByte
       F92A  _flashProgram
       F932  _flashFillBuffer
       F948  _reboot
       F95B  _keyCharOf
       F963  _encodeKeyPart
       F984  _getStringCrc
       F995  _computeKey
       F9CA  _verifyInstallationKey
       F9F3  _findPartition
       FA0F  _getPartitionStart
       FA23  _getPartitionSize
       FA37  _getHardwareCode
       FA3A  _getSerialNumber
       FA3D  _getProductCode
       FA4A  _getSupplierName
       FA57  _getProductName
       FA63  _copyField
       FA71  _copyField2
       FA7F  _reportProductInfo
       FACC  _isprint
       FAD7  _cpstrncpy
       FAF8  _putchar
       FB3F  _cputs
       FB51  upgrade.c:canReply
       FB69  upgrade.c:isCompatibleProduct
       FB86  _startUpgrade
       FC5B  _upgradePage
       FCFE  _getLoadCrc
       FD8C  _verifyUpgrade
       FE11  _rebootApp
       FE2E  _isCurrentLoadValid
       FE41  _wdgDisable
       FE48  _wdgEnable
       FE50  _wdgPing
       FE52  _memcpy
       FE60  _strcmp
       FE6D  _strlen
       FE79  push_arg4
       FE7B  push_arg2
       FE7E  empy16s
       FE8E  empy32u
       FE8E  empy32s
       FEC2  pop_xgset003C
       FEC7  pop_xgset30FC
       FED0  pop_xgsetF0FC
       FEDB  push_xgsetF0FC
       FEDD  push_xgset30FC
       FEDF  push_xgset00FC
       FEE1  push_xgset003C
       FEE6  push_xgset300C
       FEEB  pop_xgset300C
       FEF0  push_xgsetF000
       FEF5  pop_xgsetF000
       FEFA  push_xgsetF00C
       FF01  pop_xgsetF00C
       FF08  push_xgset303C
       FF0F  pop_xgset303C
       FF16  push_xgsetF03C
       FF1F  pop_xgsetF03C
       FF28  xicallx
       FF31  long_prolog
       FF3F  long_epilog
       FF4A  tstzero1
       FF50  tstzero2
       FF56  lsl8
       FF5C  lsr16
       FF63  lsr32
       FF6F  _cstrcmpx
       FF7C  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   001A =     26. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  bootavr.c:upgradeStarted
       0100  __data_start
       0101  _rxrp
       0102  _rxwp
       0103  _txrp
       0104  _txwp
       0105  _rxCount
       0107  _txCount
       0109  _localAddr
       010A  _rxAddr
       010E  _txmob
       010F  _txState
       0110  candrv.c:rxHandler
       0112  candrv.c:ackErrSinceTx
       0113  clock.c:subsec
       0115  clock.c:tickCount
       0117  clock.c:sectick
       0118  putchar.c:count
       0119  upgrade.c:upgradeState
       011A  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   011A   09A2 =   2466. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       011A  __bss_start
       011A  candrv.c:rxMessage
       0552  _txbuff
       0892  _rxbuff
       0A32  putchar.c:msgbuf
       0A82  upgrade.c:partitionInfo
       0A88  upgrade.c:upgradeInfo
       0A94  upgrade.c:uploadHeader
       0ABC  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   1E000   004C =     76. bytes (abs,ovr,rom)

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                         bpipart   1DF00   00D0 =    208. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1DF00  _baseProductInfo
       1DF80  _ptabHeader
       1DF90  _partitions
       1DFD0  __bpipart_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                         keypart   1DE00   00C0 =    192. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1DE00  _currentProduct
       1DEC0  __keypart_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                         oempart   1DC00   0040 =     64. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1DC00  _oemProductInfo
       1DC40  __oempart_end

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtboot128.o	[ crtboot128.s ]
adclib.o	[ adclib.c ]
avrflash.o	[ avrflash.c ]
binio.o	[ binio.c ]
bootavr.o	[ bootavr.c ]
candrv.o	[ candrv.c ]
clock.o	[ clock.c ]
crc16.o	[ crc16.c ]
eeprom.o	[ eeprom.c ]
flashdrv.o	[ flashdrv.s ]
process.o	[ process.c ]
prodkey.o	[ prodkey.c ]
product.o	[ product.c ]
pstring.o	[ pstring.c ]
putchar.o	[ putchar.c ]
smallio.o	[ smallio.c ]
upgrade.o	[ upgrade.c ]
wdgavr.o	[ wdgavr.c ]
<library>	[ memcpy.s, strcmp.s, strlen.s, asave.s, emul16s.s, emul32.s, gpop2.s, gpop4.s, gpop5.s, gpush.s, gpushx.s ]
[ gpushy.s, gpushz.s, gpusha.s, gpushb.s, icallx.s, longutil.s, lsl8.s, lsr16.s, lsr32.s, cstrcmpx.s ]


User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x10

User Base Address Definitions

vector = 0x1e000
func_lit = 0x1e094
data = 0x100
eeprom:0.4096
bpipart = 0x1df00
keypart = 0x1de00
oempart = 0x1dc00

