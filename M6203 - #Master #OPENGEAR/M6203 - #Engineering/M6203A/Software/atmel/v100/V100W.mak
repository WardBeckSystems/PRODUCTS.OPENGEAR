CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.14C" -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -Mavr_enhanced -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x94.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = v100w.o M6203A.o ADC.o eeprom.o CAN.o Dashboard.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lstudio -lcatm128
v100w.o: U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\CANmsg.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\paramdef.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\OpenGear.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\CAN.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\M6203.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\eeprom.h C:\iccv7avr\include\eeprom.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\ADC.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\Dashboard.h
v100w.o:	U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\v100w.c
	$(CC) -c $(CFLAGS) U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\v100w.c
M6203A.o: U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\CANmsg.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\paramdef.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\OpenGear.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\CAN.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\M6203.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\eeprom.h C:\iccv7avr\include\eeprom.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\ADC.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\Dashboard.h
M6203A.o:	U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\M6203A.c
	$(CC) -c $(CFLAGS) U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\M6203A.c
ADC.o: U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\CANmsg.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\paramdef.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\OpenGear.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\CAN.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\M6203.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\eeprom.h C:\iccv7avr\include\eeprom.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\ADC.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\Dashboard.h
ADC.o:	U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\ADC.c
	$(CC) -c $(CFLAGS) U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\ADC.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
eeprom.o:	U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\eeprom.c
	$(CC) -c $(CFLAGS) U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\eeprom.c
CAN.o: U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\CANmsg.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\paramdef.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\OpenGear.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\CAN.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\M6203.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\eeprom.h C:\iccv7avr\include\eeprom.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\ADC.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\Dashboard.h
CAN.o:	U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\CAN.c
	$(CC) -c $(CFLAGS) U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\CAN.c
Dashboard.o: U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\CANmsg.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\paramdef.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\OpenGear.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\CAN.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\M6203.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\eeprom.h C:\iccv7avr\include\eeprom.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\ADC.h U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\Dashboard.h
Dashboard.o:	U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\Dashboard.c
	$(CC) -c $(CFLAGS) U:\Peter\PROJECTS\OPENGE~1\M6203A\atmel\working\Dashboard.c
