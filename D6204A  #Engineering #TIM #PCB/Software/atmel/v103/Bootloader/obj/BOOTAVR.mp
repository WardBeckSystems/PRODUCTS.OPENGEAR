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
                             lit   1E096   0018 =     24. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1E096  __lit_start
       1E0AE  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   1E0AE   02EA =    746. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1E0AE  __idata_start
       1E398  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   1E398   1BEA =   7146. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       F1CC  __text_start
       F1CC  __start
       F1F2  _exit
       F1F3  _getAdcValue
       F20E  _getAdcBin
       F21F  _getSlotID
       F224  _flashReadPage
       F248  _flashErasePage
       F256  _flashStorePage
       F264  _flashEnableRWW
       F26B  _flashWritePage
       F2BC  _writeUint
       F2C6  _readUint
       F2CE  _writeUlong
       F2E5  _readUlong
       F310  _bootApp
       F318  _rxHandler
       F373  _main
       F3F6  _canInit
       F463  candrv.c:enableRxMob
       F491  candrv.c:disableRxMob
       F4A4  _findRxAddress
       F4B8  _canAddRxAddress
       F4E1  _canRemoveRxAddress
       F4F9  _canResetMob
       F514  _canISR
       F5EA  _canSetLocalAddr
       F5EF  _canTxSpace
       F607  _canSetRxHandler
       F60C  candrv.c:startTx
       F658  _queueTx
       F691  _canSend
       F728  _sendCanErrorMessage
       F73C  _clearRxMessage
       F745  _getEmptyRxMessage
       F764  _getRxMessageOf
       F789  _getRxMessageForAddr
       F7A6  _clearOldRxMessages
       F7C4  _receiveFrame
       F8DC  _canReceive
       F900  _clockInit
       F90D  _timer_isr
       F93F  _getSecond
       F942  _getTickCount
       F94A  _getMessageCrc
       F973  _eepromReadByte
       F97A  __eepromWriteByte
       F982  _eepromWriteByte
       F990  _flashProgram
       F998  _flashFillBuffer
       F9AE  _reboot
       F9C1  _keyCharOf
       F9C9  _encodeKeyPart
       F9EA  _getStringCrc
       F9FB  _computeKey
       FA30  _verifyInstallationKey
       FA58  _findPartition
       FA74  _getPartitionStart
       FA88  _getPartitionSize
       FA9C  _getHardwareCode
       FA9F  _getSerialNumber
       FAA2  _getProductCode
       FAAE  _getSupplierName
       FABA  _getProductName
       FAC5  _copyField
       FAD3  _reportProductInfo
       FB20  _isprint
       FB2B  _cpstrncpy
       FB4C  _putchar
       FB93  _cputs
       FBA5  upgrade.c:canReply
       FBBD  upgrade.c:isCompatibleProduct
       FBDA  _startUpgrade
       FCAF  _upgradePage
       FD50  _getLoadCrc
       FDDE  _verifyUpgrade
       FE63  _rebootApp
       FE80  _isCurrentLoadValid
       FE93  _wdgDisable
       FE9A  _wdgEnable
       FEA2  _wdgPing
       FEA4  _memcpy
       FEB2  _strcmp
       FEBF  _strlen
       FECB  push_arg4
       FECD  push_arg2
       FED0  empy16s
       FEE0  empy32s
       FEE0  empy32u
       FF14  pop_xgset003C
       FF19  pop_xgset30FC
       FF22  pop_xgsetF0FC
       FF2D  push_xgsetF0FC
       FF2F  push_xgset30FC
       FF31  push_xgset00FC
       FF33  push_xgset003C
       FF38  push_xgset300C
       FF3D  pop_xgset300C
       FF42  push_xgsetF000
       FF47  pop_xgsetF000
       FF4C  push_xgsetF00C
       FF53  pop_xgsetF00C
       FF5A  push_xgset303C
       FF61  pop_xgset303C
       FF68  push_xgsetF03C
       FF71  pop_xgsetF03C
       FF7A  xicallx
       FF83  long_prolog
       FF91  long_epilog
       FF9C  tstzero1
       FFA2  tstzero2
       FFA8  lsl8
       FFAE  lsr16
       FFB5  lsr32
       FFC1  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   02EA =    746. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  bootavr.c:upgradeStarted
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
       0118  _crcTable
       0318  _baseProductInfo
       0398  _ptabHeader
       03A8  _partitions
       03E8  putchar.c:count
       03E9  upgrade.c:upgradeState
       03EA  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   03EA   09A2 =   2466. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       03EA  __bss_start
       03EA  candrv.c:rxMessage
       0822  _txbuff
       0B62  _rxbuff
       0D02  putchar.c:msgbuf
       0D52  upgrade.c:partitionInfo
       0D58  upgrade.c:upgradeInfo
       0D64  upgrade.c:uploadHeader
       0D8C  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   1E000   004C =     76. bytes (abs,ovr,rom)

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                         keypart   1DE00   0060 =     96. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1DE00  _currentProduct
       1DE60  __keypart_end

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
[ gpushy.s, gpushz.s, gpusha.s, gpushb.s, icallx.s, longutil.s, lsl8.s, lsr16.s, lsr32.s ]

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

