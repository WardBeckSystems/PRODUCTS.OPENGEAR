CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.07" -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -ucrtatmega.o -bfunc_lit:0x94.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = v100w.o ADC.o altera.o eeprom.o M6202A.o CAN_mod.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lstudio -lcatmega
v100w.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\common.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\CANmsg.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\paramdef.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\OpenGear.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\ADC.h
v100w.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\v100w.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\v100w.c
ADC.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\common.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\paramdef.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\OpenGear.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\CANmsg.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\ADC.h
ADC.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\ADC.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\ADC.c
altera.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\common.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\CANmsg.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\paramdef.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\OpenGear.h
altera.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\altera.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\altera.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
eeprom.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\eeprom.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\eeprom.c
M6202A.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\common.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\CANmsg.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\paramdef.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\OpenGear.h H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\CAN.h
M6202A.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\M6202A.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\workingV1\M6202A.c
CAN_mod.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6206\Software\atmel\working\M6206.h H:\OPENGE~1\M62XX\M6206\Software\atmel\working\CANmsg.h H:\OPENGE~1\M62XX\M6206\Software\atmel\working\common.h H:\OPENGE~1\M62XX\M6206\Software\atmel\working\paramdef.h H:\OPENGE~1\M62XX\M6206\Software\atmel\working\OpenGear.h
CAN_mod.o:	H:\OPENGE~1\M62XX\M6206\Software\atmel\working\CAN_mod.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6206\Software\atmel\working\CAN_mod.c
