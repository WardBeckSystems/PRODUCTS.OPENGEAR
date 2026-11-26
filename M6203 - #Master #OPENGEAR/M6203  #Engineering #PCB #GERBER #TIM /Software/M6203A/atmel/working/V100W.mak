CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.07" -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -ucrtatmega.o -bfunc_lit:0x94.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = v100w.o eeprom.o ADC.o CAN.o M6203A.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lstudio -lcatmega
v100w.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\common.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\M62xx.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\CANmsg.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\paramdef.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\OpenGear.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\ADC.h
v100w.o:	H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\v100w.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\v100w.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
eeprom.o:	H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\eeprom.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\eeprom.c
ADC.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\common.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\paramdef.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\OpenGear.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\CANmsg.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\ADC.h
ADC.o:	H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\ADC.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\ADC.c
CAN.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\M62xx.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\CANmsg.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\common.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\paramdef.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\OpenGear.h
CAN.o:	H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\CAN.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\CAN.c
M6203A.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\common.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\M62xx.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\CANmsg.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\paramdef.h H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\OpenGear.h
M6203A.o:	H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\M6203A.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6203\Software\M6203A\atmel\working\M6203A.c
