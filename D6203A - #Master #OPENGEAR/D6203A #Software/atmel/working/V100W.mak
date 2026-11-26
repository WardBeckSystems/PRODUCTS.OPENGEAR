CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm -Wf-const_is_flash -DCONST="" 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x94.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = v100w.o D6203A.o ADC.o altera.o eeprom.o cs84xx.o CAN.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lstudio -lcatm128
v100w.o: C:\iccv7avr715\include\ioCAN128v.h C:\iccv7avr715\include\macros.h C:\iccv7avr715\include\eeprom.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\common.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\D6203A.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\altera.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\eeprom.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\cs84xx.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\OpenGear.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\ADC.h
v100w.o:	H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\v100w.c
D6203A.o: C:\iccv7avr715\include\ioCAN128v.h C:\iccv7avr715\include\macros.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\D6203A.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\common.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\altera.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\eeprom.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\cs84xx.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\paramdef.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\OpenGear.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\CANmsg.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\CAN.h
D6203A.o:	H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\D6203A.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\D6203A.c
ADC.o: C:\iccv7avr715\include\ioCAN128v.h C:\iccv7avr715\include\macros.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\common.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\D6203A.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\altera.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\eeprom.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\cs84xx.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\paramdef.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\OpenGear.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\CANmsg.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\ADC.h
ADC.o:	H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\ADC.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\ADC.c
altera.o: C:\iccv7avr715\include\ioCAN128v.h C:\iccv7avr715\include\macros.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\common.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\D6203A.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\altera.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\eeprom.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\cs84xx.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\CANmsg.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\paramdef.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\OpenGear.h
altera.o:	H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\altera.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\altera.c
eeprom.o: C:\iccv7avr715\include\ioCAN128v.h C:\iccv7avr715\include\macros.h C:\iccv7avr715\include\eeprom.h
eeprom.o:	H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\eeprom.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\eeprom.c
cs84xx.o: C:\iccv7avr715\include\ioCAN128v.h C:\iccv7avr715\include\macros.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\common.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\D6203A.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\altera.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\eeprom.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\cs84xx.h
cs84xx.o:	H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\cs84xx.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\cs84xx.c
CAN.o: C:\iccv7avr715\include\ioCAN128v.h C:\iccv7avr715\include\macros.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\CANmsg.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\common.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\D6203A.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\altera.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\eeprom.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\cs84xx.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\paramdef.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\OpenGear.h
CAN.o:	H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\CAN.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6203A\Software\atmel\working\CAN.c
