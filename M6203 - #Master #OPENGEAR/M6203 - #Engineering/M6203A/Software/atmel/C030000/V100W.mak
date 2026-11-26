CC = iccavr
CFLAGS =  -IC:\Ali\Projects\M6203\C030000 -e -D__ICC_VERSION="7.15" -D_AVR -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-str_in_flash -Wf-use_elpm -Wf-const_is_flash -DCONST="" 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x94.0x1e000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:48 -beeprom:0.4096 -fihx_coff -S2
FILES = v100w.o M6203A.o ADC.o CAN.o Dashboard.o product.o eeprom.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lstudio -lcatm128
	zeuspack /f wbs_ztcpack.txt
v100w.o: C:\Ali\Projects\M6203\C030000\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\Ali\Projects\M6203\C030000\CANmsg.h C:\Ali\Projects\M6203\C030000\paramdef.h C:\Ali\Projects\M6203\C030000\OpenGear.h C:\Ali\Projects\M6203\C030000\CAN.h C:\Ali\Projects\M6203\C030000\M6203.h C:\Ali\Projects\M6203\C030000\ADC.h C:\Ali\Projects\M6203\C030000\Dashboard.h
v100w.o:	C:\Ali\Projects\M6203\C030000\v100w.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M6203\C030000\v100w.c
M6203A.o: C:\Ali\Projects\M6203\C030000\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\Ali\Projects\M6203\C030000\CANmsg.h C:\Ali\Projects\M6203\C030000\paramdef.h C:\Ali\Projects\M6203\C030000\OpenGear.h C:\Ali\Projects\M6203\C030000\CAN.h C:\Ali\Projects\M6203\C030000\M6203.h C:\Ali\Projects\M6203\C030000\ADC.h C:\Ali\Projects\M6203\C030000\Dashboard.h
M6203A.o:	C:\Ali\Projects\M6203\C030000\M6203A.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M6203\C030000\M6203A.c
ADC.o: C:\Ali\Projects\M6203\C030000\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\Ali\Projects\M6203\C030000\CANmsg.h C:\Ali\Projects\M6203\C030000\paramdef.h C:\Ali\Projects\M6203\C030000\OpenGear.h C:\Ali\Projects\M6203\C030000\CAN.h C:\Ali\Projects\M6203\C030000\M6203.h C:\Ali\Projects\M6203\C030000\ADC.h C:\Ali\Projects\M6203\C030000\Dashboard.h
ADC.o:	C:\Ali\Projects\M6203\C030000\ADC.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M6203\C030000\ADC.c
CAN.o: C:\Ali\Projects\M6203\C030000\CANmsg.h C:\Ali\Projects\M6203\C030000\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\Ali\Projects\M6203\C030000\paramdef.h C:\Ali\Projects\M6203\C030000\OpenGear.h C:\Ali\Projects\M6203\C030000\CAN.h C:\Ali\Projects\M6203\C030000\M6203.h C:\Ali\Projects\M6203\C030000\ADC.h C:\Ali\Projects\M6203\C030000\Dashboard.h "C:\Ali\Projects\M6203\C030000\Ross Video\process.h" "C:\Ali\Projects\M6203\C030000\Ross Video\types.h" "C:\Ali\Projects\M6203\C030000\Ross Video\eeprom.h"
CAN.o:	C:\Ali\Projects\M6203\C030000\CAN.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M6203\C030000\CAN.c
Dashboard.o: C:\Ali\Projects\M6203\C030000\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\Ali\Projects\M6203\C030000\CANmsg.h C:\Ali\Projects\M6203\C030000\paramdef.h C:\Ali\Projects\M6203\C030000\OpenGear.h C:\Ali\Projects\M6203\C030000\CAN.h C:\Ali\Projects\M6203\C030000\M6203.h C:\Ali\Projects\M6203\C030000\ADC.h C:\Ali\Projects\M6203\C030000\Dashboard.h "C:\Ali\Projects\M6203\C030000\Ross Video\eeprom.h" "C:\Ali\Projects\M6203\C030000\Ross Video\types.h"
Dashboard.o:	C:\Ali\Projects\M6203\C030000\Dashboard.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M6203\C030000\Dashboard.c
product.o: C:\iccv7avr\include\iocan128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\ctype.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "C:\Ali\Projects\M6203\C030000\Ross Video\product.h" "C:\Ali\Projects\M6203\C030000\Ross Video\types.h"
product.o:	C:\Ali\Projects\M6203\C030000\ROSSVI~1\product.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M6203\C030000\ROSSVI~1\product.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h "C:\Ali\Projects\M6203\C030000\Ross Video\eeprom.h" "C:\Ali\Projects\M6203\C030000\Ross Video\types.h"
eeprom.o:	C:\Ali\Projects\M6203\C030000\ROSSVI~1\eeprom.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M6203\C030000\ROSSVI~1\eeprom.c
