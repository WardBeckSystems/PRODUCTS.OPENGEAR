CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.07" -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -ucrtatmega.o -bfunc_lit:0x94.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = v100w.o D6201A.o CAN.o ADC.o altera.o eeprom.o owserial.o common.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lstudio -lcatmega
v100w.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\common.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\D6201A.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\OpenGear.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\ADC.h
v100w.o:	H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\v100w.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\v100w.c
D6201A.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\D6201A.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\common.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\paramdef.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\OpenGear.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\CANmsg.h
D6201A.o:	H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\D6201A.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\D6201A.c
CAN.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\D6201A.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\CANmsg.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\common.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\paramdef.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\OpenGear.h
CAN.o:	H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\CAN.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\CAN.c
ADC.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\common.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\paramdef.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\OpenGear.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\CANmsg.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\ADC.h
ADC.o:	H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\ADC.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\ADC.c
altera.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\D6201A.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\common.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\paramdef.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\OpenGear.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\CANmsg.h
altera.o:	H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\altera.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\altera.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
eeprom.o:	H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\eeprom.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\eeprom.c
owserial.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\common.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\paramdef.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\OpenGear.h H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\owserial.h
owserial.o:	H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\owserial.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\owserial.c
common.o: H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\common.h
common.o:	H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\common.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6201A\Software\atmel\TESTPS~1\common.c
