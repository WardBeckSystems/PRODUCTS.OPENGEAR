NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   1E094   0200 =    512. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1E094  __lit_start
       1E094  _crcTable
       1E294  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   1E294   0004 =      4. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       1E294  __idata_start
       1E298  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   1E298   1D38 =   7480. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       F14C  __text_start
       F14C  __start
       F171  _exit
       F172  _port_init
       F177  _initialization
       F18E  _main
       F1BC  _adc_init
       F1D0  _AD_CONVERTER_RESULT
       F1F5  _AD_CONVERTER_SETUP
       F223  _ADDRESS_TABLE
       F2FF  _can_rx_isr
       F487  _CANRX
       F516  _CANRX_buffer
       F597  _getMessageCrc1
       F5C4  _CANreset
       F70E  _CANinit
       F73C  _MultiFrameMessageReception
       F892  _CANTX
       F935  _CANTX_BUFFER_CHECK
       F97A  _MOB_ERROR_CHECKER
       F995  _STANDBY_MODE
       F99B  _ENABLE_MODE
       F9B1  _CAN_FUNCTIONS
       F9CA  _VerifyFlashPage
       FA17  _WriteFlashPage
       FA72  _Do_Spm
       FA84  push_arg4
       FA86  push_arg2
       FA89  asr32
       FA95  empy16s
       FAA5  pop_xgsetF0FC
       FAB2  _DASHBOARD_RESPONSE_SETUP
       FD24  push_xgsetF0FC
       FD26  push_xgset30FC
       FD28  push_xgset00FC
       FD2A  push_xgset003C
       FD2F  push_xgsetF00C
       FD34  pop_xgsetF00C
       FD3B  push_xgset303C
       FD42  pop_xgset303C
       FD47  push_xgsetF03C
       FD4E  pop_xgsetF03C
       FD55  lsl32
       FD61  asgnblk
       FD75  <created procedures>
       FFE8  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0004 =      4. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _message_index
       0101  _pointer_index
       0102  _rx_pointer_index
       0104  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0104   0280 =    640. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0104  _counter
       0104  __bss_start
       0105  _ad_counter
       0107  _ad_flag
       0108  _ad_result
       010A  _CANPAGE_temp
       010B  _canbus_status_buffer
       011A  _completed_CAN_tx
       011B  _mob_temp
       011C  _frame_count
       011D  _flags
       011E  _length
       011F  _message_type_response
       0120  _message_type
       0121  _destination_address
       0122  _Receive_Upgrade_Data
       0128  _Response_Upgrade_Data
       012E  _Upgrade
       014D  _Receive_Upgrade
       0153  _upgrade_state
       0154  _Response_Upgrade_Data_Message
       0258  _Receive_Upgrade_Data_Message
       035C  _Receive_Upgrade_Message
       0384  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   1E000   004C =     76. bytes (abs,ovr,rom)

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          mydata   0D20   0341 =    833. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0D20  _slot_address
       0D21  _pslot_address
       0D22  _mod_address
       0D23  _buffer_MOb
       0F7B  _MOb_buffer
       105C  _index_mob
       105D  _mob_counter
       105E  _reboot_device
       105F  _MOB_buffer_free
       1060  _MOB_error
       1061  __mydata_end

Files Linked      [ module(s) ]

C:\iccv7avr715\lib\crtboot128.o	[ crtboot128.s ]
Bootloader.o	[ Bootloader.c ]
ADC.o	[ ADC.c ]
CAN.o	[ CAN.c ]
Self_Programming.o	[ Self_Programming.c ]
Dashboard.o	[ Dashboard.c ]
<library>	[ asave.s, asr32.s, emul16s.s, gpop5.s, gpush.s, gpushz.s, gpusha.s, gpushb.s, lsl32.s, struct.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

vector = 0x1e000
func_lit = 0x1e094
data = 0x100
eeprom:0.4096
mydata = 0xd20

