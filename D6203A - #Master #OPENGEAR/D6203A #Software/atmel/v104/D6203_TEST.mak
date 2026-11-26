CC = iccavr
CFLAGS =  -IH:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1 -e -D__ICC_VERSION="7.15" -D_AVR -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -Wa-IC:\icc\include -MLongJump -MEnhanced -MHasMul -Wf-str_in_flash -Wf-use_elpm -Wf-const_is_flash -DCONST="" 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x94.0x1e000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = d6203_test.o cs84xx.o altera.o CAN.o D6203A.o ADC.o Dashboard.o product.o eeprom.o 

D6203_TEST:	$(FILES)
	$(CC) -o D6203_TEST $(LFLAGS) @D6203_TEST.lk   -lstudio -lcatm128
	zeuspack /f wbs_ztcpack.txt
d6203_test.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\common.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\D6203A.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\altera.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\cs84xx.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\ADC.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\OpenGear.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\CAN.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\Dashboard.h
d6203_test.o:	H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\d6203_test.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\d6203_test.c
cs84xx.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\common.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\D6203A.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\altera.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\cs84xx.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\ADC.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\OpenGear.h
cs84xx.o:	H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\cs84xx.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\cs84xx.c
altera.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\common.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\D6203A.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\altera.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\cs84xx.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\ADC.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\OpenGear.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\CANmsg.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\paramdef.h
altera.o:	H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\altera.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\altera.c
CAN.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\CANmsg.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\common.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\D6203A.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\altera.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\cs84xx.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\ADC.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\OpenGear.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\paramdef.h "H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\Ross Video\process.h" "H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\Ross Video\types.h" "H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\Ross Video\eeprom.h"
CAN.o:	H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\CAN.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\CAN.c
D6203A.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\common.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\D6203A.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\altera.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\cs84xx.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\ADC.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\OpenGear.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\paramdef.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\CANmsg.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\CAN.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\Dashboard.h
D6203A.o:	H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\D6203A.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\D6203A.c
ADC.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\common.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\D6203A.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\altera.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\cs84xx.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\ADC.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\OpenGear.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\paramdef.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\CANmsg.h
ADC.o:	H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\ADC.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\ADC.c
Dashboard.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\common.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\D6203A.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\altera.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\cs84xx.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\ADC.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\OpenGear.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\paramdef.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\CANmsg.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\CAN.h H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\Dashboard.h "H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\Ross Video\eeprom.h" "H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\Ross Video\types.h"
Dashboard.o:	H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\Dashboard.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\Dashboard.c
product.o: C:\iccv7avr\include\iocan128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\ctype.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\Ross Video\product.h" "H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\Ross Video\types.h"
product.o:	H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\ROSSVI~1\product.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\ROSSVI~1\product.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h "H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\Ross Video\eeprom.h" "H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\Ross Video\types.h"
eeprom.o:	H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\ROSSVI~1\eeprom.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6203A\Software\atmel\V104-N~1\ROSSVI~1\eeprom.c
