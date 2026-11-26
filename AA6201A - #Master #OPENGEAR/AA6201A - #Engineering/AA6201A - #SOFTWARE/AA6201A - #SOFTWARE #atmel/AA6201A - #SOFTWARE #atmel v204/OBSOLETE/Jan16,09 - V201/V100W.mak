CC = iccavr
CFLAGS =  -IC:\iccv7avr715\include -e -D__ICC_VERSION="7.15" -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm -Wf-const_is_flash -DCONST="" 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\iccv7avr715\lib -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x94.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = v100w.o AA6201A.o ADC.o eeprom.o CAN.o common.o Dashboard.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lstudio -lcatm128
v100w.o: H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\eeprom.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\ADC.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\OpenGear.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.h
v100w.o:	H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\v100w.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\v100w.c
AA6201A.o: H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\eeprom.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\ADC.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\OpenGear.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\paramdef.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CANmsg.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.h
AA6201A.o:	H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.c
ADC.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\common.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\eeprom.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\ADC.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\OpenGear.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\paramdef.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CANmsg.h
ADC.o:	H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\ADC.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\ADC.c
eeprom.o: H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\eeprom.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\ADC.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\OpenGear.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.h
eeprom.o:	H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\eeprom.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\eeprom.c
CAN.o: H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CANmsg.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\eeprom.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\ADC.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\OpenGear.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\paramdef.h
CAN.o:	H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.c
common.o: H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\eeprom.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\ADC.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\OpenGear.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.h
common.o:	H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\common.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\common.c
Dashboard.o: H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\AA6201A.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\eeprom.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\ADC.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\OpenGear.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CAN.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\paramdef.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\CANmsg.h H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.h
Dashboard.o:	H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
