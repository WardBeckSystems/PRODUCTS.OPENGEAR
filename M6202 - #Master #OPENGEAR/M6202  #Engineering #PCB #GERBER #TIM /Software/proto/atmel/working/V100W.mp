NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0094   003D =     61. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0094  __idata_start
       00D1  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   00D2   1630 =   5680. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0069  __text_start
       0069  __start
       0089  _exit
       008A  _wait
       0092  _port_init
       00AA  _watchdog_init
       00AF  _initialization
       00C4  _DATA_INITIALIZATION
       00D2  _INVERT_DATA
       00DE  _MIRROR
       010C  _NO_LOCK_CHIRP
       0136  _METADATA_CHIRP
       015A  _REFRESH_LEDS
       02A1  _main
       036C  _DOLBY_INITIALIZATION
       037F  _ALTERA_RESET
       038C  _ALTERA_write
       0403  _write_data
       0416  _ALTERA_read
       046A  _read_data
       047A  _read_data1
       048A  _read_data2
       049A  _READ_GS1560_STATUS
       04AB  _PROCESS_SDI_LOCK_STATUS
       04CB  _PROCESS_HD_SD_CONTROL
       04D5  _ALTERA_IN_NORMAL_OPERATION
       04D7  _ALTERA_IN_RESET
       04D9  _CD_DETECTED_ALTERA_IN_NORMAL_OPERATION
       04DB  _CD_NOT_DETECTED_ALTERA_IN_RESET
       04DD  _RESET_VECTOR_init
       04E1  _TRANSLATE_RESET_VECTOR
       0515  _TRANSLATE_RESET_VECTOR1
       0549  _CONFIGURE_ALTERA
       0550  _PROCESS_RESET_VECTOR
       0557  _ALIGNMENT_CHECK
       0563  _PROCESS_ALIGNMENT_CHECK
       059F  _PROCESS_ALIGNMENT_CHECK2
       05DB  _PROCESS_SAMPLE12_COMPARE
       061C  _PROCESS_SAMPLE34_COMPARE
       065D  _PROCESS_SAMPLE56_COMPARE
       069E  _PROCESS_SAMPLE78_COMPARE
       06DF  _PROCESS_GROUP_COMPARE1
       06F1  _PROCESS_GROUP_COMPARE2
       0703  _PROCESS_HD_SD_COMPARE
       0719  _Audio1_Detect
       073A  _PROCESS_AUDIO1_DETECT
       073F  _Audio2_Detect
       0760  _PROCESS_AUDIO2_DETECT
       0765  _Audio3_Detect
       0786  _PROCESS_AUDIO3_DETECT
       078B  _Audio4_Detect
       07AC  _PROCESS_AUDIO4_DETECT
       07B1  _COMPARE_AUDIO1_AUDIO2
       07D0  _COMPARE_AUDIO3_AUDIO4
       07EF  _COMPARE_AUDIO5_AUDIO6
       080E  _COMPARE_AUDIO7_AUDIO8
       082D  _PROCESS_AUDIO_INFORMATION
       08A1  _SAMPLE_COUNT
       08AC  _SAMPLE_COMPARE
       08C0  _TRANSLATE_INPUT
       08D6  _DEBOUNCE_INPUT
       08F3  _TRANSLATE_ERROR2
       0912  _DEBOUNCE_ERROR2
       092F  _TRANSLATE_ERROR3
       094E  _DEBOUNCE_ERROR3
       096B  _TRANSLATE_ERROR4
       098A  _DEBOUNCE_ERROR4
       09A7  _TRANSLATE_ERROR2_2
       09C6  _DEBOUNCE_ERROR2_2
       09E3  _TRANSLATE_ERROR2_3
       0A02  _DEBOUNCE_ERROR2_3
       0A1F  _TRANSLATE_ERROR2_4
       0A3E  _DEBOUNCE_ERROR2_4
       0A5B  _PROCESS_DIP_SWITCHES
       0ABB  _PROCESS_AUDIO_FORMAT
       0B44  pop_xgset30FC
       0B4D  push_xgsetF0FC
       0B4F  push_xgset30FC
       0B51  push_xgset00FC
       0B53  push_xgset003C
       0B58  push_xgset300C
       0B5D  pop_xgset300C
       0B62  push_xgsetF000
       0B67  pop_xgsetF000
       0B6C  push_xgset303C
       0B73  pop_xgset303C
       0B7A  lsl16
       0B81  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   003D =     61. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _no_lock_counter
       0102  _audio_leds_on
       0103  _metadata_counter
       0105  _format_alternate
       0106  _rc_byp
       0107  _smpte
       0108  _sd_hd
       0109  _lock60
       010A  _group_sel1
       010B  _group_sel2
       010C  _uart0_pntr
       010E  _DIP_SWITCH
       010F  _AUDIO_INFORMATION
       0110  _ERROR_CHECK3
       0111  _ERROR_CHECK4
       0112  _ERROR_CHECK5
       0113  _ERROR_CHECK6
       0114  _ERROR1
       0115  _ERROR2
       0116  _ERROR3
       0117  _ERROR4
       0118  _ERROR5
       0119  _ERROR6
       011A  _ERROR_CHECK2_3
       011B  _ERROR_CHECK2_4
       011C  _ERROR_CHECK2_5
       011D  _ERROR_CHECK2_6
       011E  _ERROR2_1
       011F  _ERROR2_2
       0120  _ERROR2_3
       0121  _ERROR2_4
       0122  _ERROR2_5
       0123  _ERROR2_6
       0124  _RESET1
       0125  _RESET2
       0126  _RESET3
       0127  _RESET4
       0128  _RESET2_1
       0129  _RESET2_2
       012A  _RESET2_3
       012B  _RESET2_4
       012C  _CD
       012D  _AUDIO1
       012E  _AUDIO2
       012F  _AUDIO3
       0130  _AUDIO4
       0131  _previous_group_sel1
       0132  _reset_enable
       0133  _previous_group_sel2
       0134  _reset_enable1
       0135  _dolby_upper
       0136  _dolby_lower
       0137  _DD_located
       0138  _E_located
       0139  _pod31_mode
       013A  _auto_swap
       013B  _dolby_off_110
       013C  _compressed_set2
       013D  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   013D   0056 =     86. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       013D  _aes4_led
       013D  __bss_start
       013E  _aes3_led
       013F  _aes2_led
       0140  _aes1_led
       0141  _cat_input2
       0142  _cat_input1
       0143  _os
       0144  _audio2
       0145  _audio1
       0146  _reset_counter1
       0147  _reset_counter
       0148  _previous_sd_hd
       0149  _error2_4_counter
       014B  _error2_3_counter
       014D  _error2_2_counter
       014F  _error4_counter
       0151  _error3_counter
       0153  _error2_counter
       0155  _switch2_4_counter
       0157  _switch2_3_counter
       0159  _switch2_2_counter
       015B  _switch2_1_counter
       015D  _switch4_counter
       015F  _switch3_counter
       0161  _switch2_counter
       0163  _switch1_counter
       0165  _switch2_4
       0166  _switch2_3
       0167  _switch2_2
       0168  _switch2_1
       0169  _release2_4
       016A  _release2_3
       016B  _release2_2
       016C  _release2_1
       016D  _switch4
       016E  _switch3
       016F  _switch2
       0170  _switch1
       0171  _release4
       0172  _release3
       0173  _release2
       0174  _release1
       0175  _RESET_VECTOR1
       0176  _RESET_VECTOR
       0177  _uart0_rx
       0181  _ALTERA18
       0182  _ALTERA17
       0183  _ALTERA16
       0184  _ALTERA15
       0185  _ALTERA14
       0186  _ALTERA13
       0187  _ALTERA12
       0188  _ALTERA11
       0189  _ALTERA10
       018A  _ALTERA9
       018B  _ALTERA8
       018C  _ALTERA7
       018D  _ALTERA6
       018E  _ALTERA5
       018F  _ALTERA4
       0190  _ALTERA3
       0191  _ALTERA2
       0192  _ALTERA1
       0193  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0004 =      4. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v100w.o	[ v100w.c ]
M6202A.o	[ M6202A.c ]
<library>	[ gpop4.s, gpush.s, gpushx.s, gpushy.s, gpusha.s, lsl16.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x10

User Base Address Definitions

func_lit = 0x94
data = 0x100
eeprom:0.4096

