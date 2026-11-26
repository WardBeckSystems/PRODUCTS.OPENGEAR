CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.07" -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -ucrtatmega.o -bfunc_lit:0x94.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = v100w.o ADC.o altera.o eeprom.o cs84xx.o D6204A.o CAN_mod.o AK4396.o 

V100:	$(FILES)
	$(CC) -o V100 $(LFLAGS) @V100.lk   -lstudio -lcatmega
v100w.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\common.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\OpenGear.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\ADC.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\CAN.h
v100w.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\v100w.c
ADC.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\common.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\paramdef.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\OpenGear.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\CANmsg.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\ADC.h
ADC.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\ADC.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\ADC.c
altera.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\common.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\CANmsg.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\paramdef.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\OpenGear.h
altera.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\altera.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\altera.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
eeprom.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\eeprom.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\eeprom.c
cs84xx.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\common.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\AK4396.h
cs84xx.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\cs84xx.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\cs84xx.c
D6204A.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\common.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\paramdef.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\OpenGear.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\CANmsg.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\CAN.h
D6204A.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\D6204A.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\D6204A.c
CAN_mod.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\CANmsg.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\common.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\paramdef.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\OpenGear.h
CAN_mod.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\CAN_mod.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\CAN_mod.c
AK4396.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\common.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\AK4396.h
AK4396.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\AK4396.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\working\AK4396.c
