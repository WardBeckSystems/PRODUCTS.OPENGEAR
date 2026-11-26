CC = iccavr
CFLAGS =  -IH:\ICCAVRLibrary -IH:\OPENGE~1\D62XX\D6204A\Software\atmel\v107 -e -D__ICC_VERSION="7.15" -D_AVR -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-str_in_flash -Wf-use_elpm -Wf-const_is_flash -DCONST="" 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x94.0x1e000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:48 -beeprom:0.4096 -fihx_coff -S2
FILES = v100w.o ADC.o altera.o cs84xx.o D6204A.o AK4396.o CAN.o Dashboard.o product.o eeprom.o AT90CAN128Driver.o as.o 

V100:	$(FILES)
	$(CC) -o V100 $(LFLAGS) @V100.lk   -lstudio -lcatm128
	zeuspack /f wbs_ztcpack.txt
v100w.o: H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\ADC.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\OpenGear.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\CAN.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\Dashboard.h
v100w.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\v100w.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\v100w.c
ADC.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\common.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\ADC.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\paramdef.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\OpenGear.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\CANmsg.h
ADC.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\ADC.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\ADC.c
altera.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\common.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\ADC.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\CANmsg.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\paramdef.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\OpenGear.h
altera.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\altera.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\altera.c
cs84xx.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\common.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\ADC.h
cs84xx.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\cs84xx.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\cs84xx.c
D6204A.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\common.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\ADC.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\paramdef.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\OpenGear.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\CANmsg.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\CAN.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\Dashboard.h
D6204A.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\D6204A.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\D6204A.c
AK4396.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\common.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\ADC.h
AK4396.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\AK4396.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\AK4396.c
CAN.o: H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\CANmsg.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\ADC.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\paramdef.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\OpenGear.h "H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\Ross Video\process.h" "H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\Ross Video\types.h" "H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\Ross Video\eeprom.h" H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\CAN.h H:\ICCAVRLibrary\AlteraActiveSerialDriver\as.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\Dashboard.h
CAN.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\CAN.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\CAN.c
Dashboard.o: H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\ADC.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\paramdef.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\OpenGear.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\CANmsg.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\CAN.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\Dashboard.h "H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\Ross Video\eeprom.h" "H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\Ross Video\types.h" H:\ICCAVRLibrary\AlteraActiveSerialDriver\as.h
Dashboard.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\Dashboard.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\Dashboard.c
product.o: C:\iccv7avr\include\iocan128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\ctype.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\Ross Video\product.h" "H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\Ross Video\types.h"
product.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\ROSSVI~1\product.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\ROSSVI~1\product.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h "H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\Ross Video\eeprom.h" "H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\Ross Video\types.h"
eeprom.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\ROSSVI~1\eeprom.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\ROSSVI~1\eeprom.c
AT90CAN128Driver.o: C:\iccv7avr\include\ioCAN128v.h H:\ICCAVRLibrary\AT90CAN128Driver\AT90CAN128Driver.h C:\iccv7avr\include\macros.h
AT90CAN128Driver.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\AT90CAN128Driver.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\AT90CAN128Driver.c
as.o: H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\D6204A.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\altera.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\cs84xx.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\AK4396.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\ADC.h H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\as.h H:\ICCAVRLibrary\AT90CAN128Driver\AT90CAN128Driver.h
as.o:	H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\as.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\D62XX\D6204A\Software\atmel\v107\as.c
