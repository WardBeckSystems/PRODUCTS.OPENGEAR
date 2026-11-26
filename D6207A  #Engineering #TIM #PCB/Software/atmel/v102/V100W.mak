CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm -Wf-const_is_flash -DCONST="" 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x94.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = v100w.o CAN.o ADC.o eeprom.o altera.o cs84xx.o D6207A.o Dashboard.o dolby.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lstudio -lcatm128
v100w.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\common.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\D6207A.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\cs84xx.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\eeprom.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\altera.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\dolby.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\Dashboard.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\CANmsg.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\paramdef.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\OpenGear.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\ADC.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\CAN.h
v100w.o:	H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\v100w.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\v100w.c
CAN.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\CANmsg.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\common.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\D6207A.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\cs84xx.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\eeprom.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\altera.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\dolby.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\Dashboard.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\paramdef.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\OpenGear.h
CAN.o:	H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\CAN.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\CAN.c
ADC.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\common.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\D6207A.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\cs84xx.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\eeprom.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\altera.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\dolby.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\Dashboard.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\paramdef.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\OpenGear.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\CANmsg.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\ADC.h
ADC.o:	H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\ADC.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\ADC.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
eeprom.o:	H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\eeprom.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\eeprom.c
altera.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\common.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\D6207A.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\cs84xx.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\eeprom.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\altera.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\dolby.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\Dashboard.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\CANmsg.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\paramdef.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\OpenGear.h
altera.o:	H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\altera.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\altera.c
cs84xx.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\common.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\D6207A.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\cs84xx.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\eeprom.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\altera.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\dolby.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\Dashboard.h
cs84xx.o:	H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\cs84xx.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\cs84xx.c
D6207A.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\common.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\D6207A.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\cs84xx.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\eeprom.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\altera.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\dolby.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\Dashboard.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\CANmsg.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\paramdef.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\OpenGear.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\CAN.h
D6207A.o:	H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\D6207A.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\D6207A.c
Dashboard.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\common.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\D6207A.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\cs84xx.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\eeprom.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\altera.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\dolby.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\Dashboard.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\CANmsg.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\paramdef.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\OpenGear.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\CAN.h
Dashboard.o:	H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\Dashboard.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\Dashboard.c
dolby.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\common.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\D6207A.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\cs84xx.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\eeprom.h C:\iccv7avr\include\eeprom.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\altera.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\dolby.h H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\Dashboard.h
dolby.o:	H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\dolby.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6207A\Software\atmel\v102\dolby.c
