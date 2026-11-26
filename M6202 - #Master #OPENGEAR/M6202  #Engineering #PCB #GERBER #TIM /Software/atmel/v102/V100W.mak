CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm -Wf-const_is_flash -DCONST="" 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x94.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = v100w.o ADC.o altera.o eeprom.o dolby.o M6202A.o CAN.o Dashboard.o common.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lstudio -lcatm128
v100w.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\common.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\dolby.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\eeprom.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\altera.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\CANmsg.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\paramdef.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\OpenGear.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\ADC.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\Dashboard.h
v100w.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\v100w.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\v100w.c
ADC.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\common.h C:\iccv7avr\include\eeprom.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\dolby.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\eeprom.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\altera.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\paramdef.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\OpenGear.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\CANmsg.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\ADC.h
ADC.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\ADC.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\ADC.c
altera.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\common.h C:\iccv7avr\include\eeprom.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\dolby.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\eeprom.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\altera.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\CANmsg.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\paramdef.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\OpenGear.h
altera.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\altera.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\altera.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
eeprom.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\eeprom.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\eeprom.c
dolby.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\common.h C:\iccv7avr\include\eeprom.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\dolby.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\eeprom.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\altera.h
dolby.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\dolby.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\dolby.c
M6202A.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\common.h C:\iccv7avr\include\eeprom.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\dolby.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\eeprom.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\altera.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\CANmsg.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\paramdef.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\OpenGear.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\CAN.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\Dashboard.h
M6202A.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\M6202A.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\M6202A.c
CAN.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\CANmsg.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\common.h C:\iccv7avr\include\eeprom.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\dolby.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\eeprom.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\altera.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\paramdef.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\OpenGear.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\CAN.h
CAN.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\CAN.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\CAN.c
Dashboard.o: H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\dolby.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\eeprom.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\altera.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\paramdef.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\OpenGear.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\CANmsg.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\CAN.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\Dashboard.h
Dashboard.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\Dashboard.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\Dashboard.c
common.o: H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\dolby.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\eeprom.h H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\altera.h
common.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\common.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\v102\common.c
