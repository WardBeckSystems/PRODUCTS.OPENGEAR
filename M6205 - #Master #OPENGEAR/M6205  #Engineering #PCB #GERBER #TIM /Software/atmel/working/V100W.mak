CC = iccavr
CFLAGS =  -IC:\iccv7avr\include -e -D__ICC_VERSION="7.04A" -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -Mavr_enhanced -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\iccv7avr\lib -g -ucrtatmega.o -bfunc_lit:0x94.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = v100w.o M6205A.o ADC.o altera.o eeprom.o sharc.o gennum.o CAN.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lstudio -lcatmega
v100w.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h\
 H:\OPENGE~1\M62XX\M6205\Software\atmel\working\M6205.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\gennum.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\sharc.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\altera.h\
 H:\OPENGE~1\M62XX\M6205\Software\atmel\working\M6205.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\CANmsg.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\common.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\paramdef.h\
 H:\OPENGE~1\M62XX\M6205\Software\atmel\working\OpenGear.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\ADC.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\sharc.h
v100w.o:	H:\OPENGE~1\M62XX\M6205\Software\atmel\working\v100w.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\atmel\working\v100w.c
M6205A.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h\
 H:\OPENGE~1\M62XX\M6205\Software\atmel\working\M6205.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\gennum.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\sharc.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\altera.h\
 H:\OPENGE~1\M62XX\M6205\Software\atmel\working\M6205.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\CANmsg.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\common.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\paramdef.h\
 H:\OPENGE~1\M62XX\M6205\Software\atmel\working\OpenGear.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\Dashboard.h
M6205A.o:	H:\OPENGE~1\M62XX\M6205\Software\atmel\working\M6205A.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\atmel\working\M6205A.c
ADC.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h\
 H:\OPENGE~1\M62XX\M6205\Software\atmel\working\M6205.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\gennum.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\sharc.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\altera.h\
 H:\OPENGE~1\M62XX\M6205\Software\atmel\working\paramdef.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\OpenGear.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\CANmsg.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\ADC.h
ADC.o:	H:\OPENGE~1\M62XX\M6205\Software\atmel\working\ADC.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\atmel\working\ADC.c
altera.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h\
 H:\OPENGE~1\M62XX\M6205\Software\atmel\working\M6205.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\gennum.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\sharc.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\altera.h\
 H:\OPENGE~1\M62XX\M6205\Software\atmel\working\CANmsg.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\common.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\paramdef.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\OpenGear.h\
 H:\OPENGE~1\M62XX\M6205\Software\atmel\working\altera.h
altera.o:	H:\OPENGE~1\M62XX\M6205\Software\atmel\working\altera.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\atmel\working\altera.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
eeprom.o:	H:\OPENGE~1\M62XX\M6205\Software\atmel\working\eeprom.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\atmel\working\eeprom.c
sharc.o: H:\OPENGE~1\M62XX\M6205\Software\atmel\working\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\M6205.h\
 H:\OPENGE~1\M62XX\M6205\Software\atmel\working\gennum.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\sharc.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\altera.h
sharc.o:	H:\OPENGE~1\M62XX\M6205\Software\atmel\working\sharc.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\atmel\working\sharc.c
gennum.o: H:\OPENGE~1\M62XX\M6205\Software\atmel\working\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\M6205.h\
 H:\OPENGE~1\M62XX\M6205\Software\atmel\working\gennum.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\sharc.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\altera.h
gennum.o:	H:\OPENGE~1\M62XX\M6205\Software\atmel\working\gennum.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\atmel\working\gennum.c
CAN.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\CANmsg.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h\
 C:\iccv7avr\include\eeprom.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\M6205.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\gennum.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\sharc.h\
 H:\OPENGE~1\M62XX\M6205\Software\atmel\working\altera.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\paramdef.h H:\OPENGE~1\M62XX\M6205\Software\atmel\working\OpenGear.h
CAN.o:	H:\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\atmel\working\CAN.c
