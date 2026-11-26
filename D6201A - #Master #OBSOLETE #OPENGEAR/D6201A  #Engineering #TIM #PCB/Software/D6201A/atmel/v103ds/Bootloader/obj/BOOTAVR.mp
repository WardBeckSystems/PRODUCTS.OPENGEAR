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
                            text   1E2C8   1C0C =   7180. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       F164  __text_start
       F164  __start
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
       F38C  _canInit
       F3F9  candrv.c:enableRxMob
       F427  candrv.c:disableRxMob
       F43A  _findRxAddress
       F44E  _canAddRxAddress
       F477  _canRemoveRxAddress
       F48F  _canResetMob
       F4AA  _canISR
       F580  _canSetLocalAddr
       F585  _canTxSpace
       F59D  _canSetRxHandler
       F5A2  candrv.c:startTx
       F5EE  _queueTx
       F627  _canSend
       F6BE  _sendCanErrorMessage
       F6D2  _clearRxMessage
       F6DB  _getEmptyRxMessage
       F6FA  _getRxMessageOf
       F71F  _getRxMessageForAddr
       F73C  _clearOldRxMessages
       F75A  _receiveFrame
       F872  _canReceive
       F896  _clockInit
       F8A3  _timer_isr
       F8D5  _getSecond
       F8D8  _getTickCount
       F8E0  _getMessageCrc
       F909  _eepromReadByte
       F910  __eepromWriteByte
       F918  _eepromWriteByte
       F926  _flashProgram
       F92E  _flashFillBuffer
       F944  _reboot
       F957  _keyCharOf
       F95F  _encodeKeyPart
       F980  _getStringCrc
       F991  _computeKey
       F9C6  _verifyInstallationKey
       F9EE  _findPartition
       FA0A  _getPartitionStart
       FA1E  _getPartitionSize
       FA32  _getHardwareCode
       FA35  _getSerialNumber
       FA38  _getProductCode
       FA45  _getSupplierName
       FA52  _getProductName
       FA5E  _copyField
       FA6C  _reportProductInfo
       FAB9  _isprint
       FAC4  _cpstrncpy
       FAE5  _putchar
       FB2C  _cputs
       FB3E  upgrade.c:canReply
       FB56  upgrade.c:isCompatibleProduct
       FB73  _startUpgrade
       FC48  _upgradePage
       FCE9  _getLoadCrc
       FD77  _verifyUpgrade
       FDFC  _rebootApp
       FE1C  _isCurrentLoadValid
       FE2F  _wdgDisable
       FE36  _wdgEnable
       FE3E  _wdgPing
       FE40  _memcpy
       FE4E  _strcmp
       FE5B  _strlen
       FE67  push_arg4
       FE69  push_arg2
       FE6C  empy16s
       FE7C  empy32s
       FE7C  empy32u
       FEB0  pop_xgset003C
       FEB5  pop_xgset30FC
       FEBE  pop_xgsetF0FC
       FEC9  push_xgsetF0FC
       FECB  push_xgset30FC
       FECD  push_xgset00FC
       FECF  push_xgset003C
       FED4  push_xgset300C
       FED9  pop_xgset300C
       FEDE  push_xgsetF000
       FEE3  pop_xgsetF000
       FEE8  push_xgsetF00C
       FEEF  pop_xgsetF00C
       FEF6  push_xgset303C
       FEFD  pop_xgset303C
       FF04  push_xgsetF03C
       FF0D  pop_xgsetF03C
       FF16  xicallx
       FF1F  long_prolog
       FF2D  long_epilog
       FF38  tstzero1
       FF3E  tstzero2
       FF44  lsl8
       FF4A  lsr16
       FF51  lsr32
       FF5D  _cstrcmpx
       FF6A  __text_end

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

