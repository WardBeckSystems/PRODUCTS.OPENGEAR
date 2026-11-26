CC = iccavr
CFLAGS =  -IH:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1 -e -D__ICC_VERSION="7.15" -D_AVR -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -Wa-IC:\icc\include -MLongJump -MEnhanced -MHasMul -Wf-str_in_flash -Wf-use_elpm -Wf-const_is_flash -DCONST="" 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x94.0x1e000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:48 -beeprom:0.4096 -fihx_coff -S2
FILES = v100w.o ADC.o altera.o CAN.o CAT552.o common.o Dashboard.o M6202A.o product.o eeprom.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lstudio -lcatm128
	zeuspack /f wbs_ztcpack.txt
v100w.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\eeprom.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\common.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\altera.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CANmsg.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\paramdef.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\OpenGear.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\ADC.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\Dashboard.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAN.h
v100w.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\v100w.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\v100w.c
ADC.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\common.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\altera.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\paramdef.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\OpenGear.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CANmsg.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\ADC.h
ADC.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\ADC.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\ADC.c
altera.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\common.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\altera.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CANmsg.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\paramdef.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\OpenGear.h
altera.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\altera.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\altera.c
CAN.o: H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CANmsg.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\altera.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\paramdef.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\OpenGear.h "H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\Ross Video\process.h" "H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\Ross Video\types.h" "H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\Ross Video\eeprom.h" H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\Dashboard.h
CAN.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAN.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAN.c
CAT552.o: H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\altera.h
CAT552.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.c
common.o: H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\altera.h
common.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\common.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\common.c
Dashboard.o: H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\altera.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\paramdef.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\OpenGear.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CANmsg.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAN.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\Dashboard.h "H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\Ross Video\eeprom.h" "H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\Ross Video\types.h"
Dashboard.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\Dashboard.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\Dashboard.c
M6202A.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\common.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\M6202.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAT552.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\altera.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CANmsg.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\paramdef.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\OpenGear.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\CAN.h H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\Dashboard.h
M6202A.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\M6202A.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\M6202A.c
product.o: C:\iccv7avr\include\iocan128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\ctype.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\Ross Video\product.h" "H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\Ross Video\types.h"
product.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\ROSSVI~1\product.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\ROSSVI~1\product.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h "H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\Ross Video\eeprom.h" "H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\Ross Video\types.h"
eeprom.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\ROSSVI~1\eeprom.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\V202-N~1\ROSSVI~1\eeprom.c
