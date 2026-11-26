CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm -Wf-const_is_flash -DCONST="" 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x94.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = v100w.o ADC.o altera.o eeprom.o cs84xx.o D6204A.o AK4396.o CAN.o Dashboard.o 

V100:	$(FILES)
	$(CC) -o V100 $(LFLAGS) @V100.lk   -lstudio -lcatm128
v100w.o: H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\ADC.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\OpenGear.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\CAN.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.h
v100w.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\v100w.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\v100w.c
ADC.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\common.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\ADC.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\paramdef.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\OpenGear.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\CANmsg.h
ADC.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\ADC.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\ADC.c
altera.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\common.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\ADC.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\CANmsg.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\paramdef.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\OpenGear.h
altera.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\altera.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\altera.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
eeprom.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\eeprom.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\eeprom.c
cs84xx.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\common.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\ADC.h
cs84xx.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\cs84xx.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\cs84xx.c
D6204A.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\common.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\ADC.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\paramdef.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\OpenGear.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\CANmsg.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\CAN.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.h
D6204A.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\D6204A.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\D6204A.c
AK4396.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\common.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\ADC.h
AK4396.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\AK4396.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\AK4396.c
CAN.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\CANmsg.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\common.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\ADC.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\paramdef.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\OpenGear.h
CAN.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\CAN.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\CAN.c
Dashboard.o: H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\eeprom.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\ADC.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\paramdef.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\OpenGear.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\CANmsg.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\CAN.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.h
Dashboard.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
