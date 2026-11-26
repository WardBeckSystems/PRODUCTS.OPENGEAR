CC = iccavr
CFLAGS =  -IC:\Ali\Projects\AV6202\v200 -e -D__ICC_VERSION="7.15" -D_AVR -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-str_in_flash -Wf-use_elpm -Wf-const_is_flash -DCONST="" 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x94.0x1e000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:48 -beeprom:0.4096 -fihx_coff -S2
FILES = v100w.o ADC.o Dashboard.o CAN.o LMH1981.o AV6202A.o eeprom.o product.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lstudio -lcatm128
	zeuspack /f wbs_ztcpack.txt
v100w.o: C:\Ali\Projects\AV6202\v200\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\Ali\Projects\AV6202\v200\AV6202A.h C:\Ali\Projects\AV6202\v200\altera.h C:\Ali\Projects\AV6202\v200\cs84xx.h C:\Ali\Projects\AV6202\v200\ADC.h C:\Ali\Projects\AV6202\v200\OpenGear.h C:\Ali\Projects\AV6202\v200\CAN.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\Ali\Projects\AV6202\v200\Dashboard.h C:\Ali\Projects\AV6202\v200\LMH1981.h
v100w.o:	C:\Ali\Projects\AV6202\v200\v100w.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AV6202\v200\v100w.c
ADC.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\Ali\Projects\AV6202\v200\common.h C:\Ali\Projects\AV6202\v200\AV6202A.h C:\Ali\Projects\AV6202\v200\altera.h C:\Ali\Projects\AV6202\v200\cs84xx.h C:\Ali\Projects\AV6202\v200\ADC.h C:\Ali\Projects\AV6202\v200\OpenGear.h C:\Ali\Projects\AV6202\v200\CAN.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\Ali\Projects\AV6202\v200\Dashboard.h C:\Ali\Projects\AV6202\v200\LMH1981.h C:\Ali\Projects\AV6202\v200\paramdef.h C:\Ali\Projects\AV6202\v200\CANmsg.h
ADC.o:	C:\Ali\Projects\AV6202\v200\ADC.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AV6202\v200\ADC.c
Dashboard.o: C:\Ali\Projects\AV6202\v200\paramdef.h C:\Ali\Projects\AV6202\v200\OpenGear.h C:\Ali\Projects\AV6202\v200\CANmsg.h C:\Ali\Projects\AV6202\v200\CAN.h C:\Ali\Projects\AV6202\v200\Dashboard.h C:\Ali\Projects\AV6202\v200\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\Ali\Projects\AV6202\v200\AV6202A.h C:\Ali\Projects\AV6202\v200\altera.h C:\Ali\Projects\AV6202\v200\cs84xx.h C:\Ali\Projects\AV6202\v200\ADC.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\Ali\Projects\AV6202\v200\LMH1981.h
Dashboard.o:	C:\Ali\Projects\AV6202\v200\Dashboard.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AV6202\v200\Dashboard.c
CAN.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\Ali\Projects\AV6202\v200\CANmsg.h C:\Ali\Projects\AV6202\v200\common.h C:\Ali\Projects\AV6202\v200\AV6202A.h C:\Ali\Projects\AV6202\v200\altera.h C:\Ali\Projects\AV6202\v200\cs84xx.h C:\Ali\Projects\AV6202\v200\ADC.h C:\Ali\Projects\AV6202\v200\OpenGear.h C:\Ali\Projects\AV6202\v200\CAN.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\Ali\Projects\AV6202\v200\Dashboard.h C:\Ali\Projects\AV6202\v200\LMH1981.h C:\Ali\Projects\AV6202\v200\paramdef.h "C:\Ali\Projects\AV6202\v200\Ross Video\process.h" "C:\Ali\Projects\AV6202\v200\Ross Video\types.h" "C:\Ali\Projects\AV6202\v200\Ross Video\eeprom.h"
CAN.o:	C:\Ali\Projects\AV6202\v200\CAN.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AV6202\v200\CAN.c
LMH1981.o: C:\Ali\Projects\AV6202\v200\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\Ali\Projects\AV6202\v200\AV6202A.h C:\Ali\Projects\AV6202\v200\altera.h C:\Ali\Projects\AV6202\v200\cs84xx.h C:\Ali\Projects\AV6202\v200\ADC.h C:\Ali\Projects\AV6202\v200\OpenGear.h C:\Ali\Projects\AV6202\v200\CAN.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\Ali\Projects\AV6202\v200\Dashboard.h C:\Ali\Projects\AV6202\v200\LMH1981.h
LMH1981.o:	C:\Ali\Projects\AV6202\v200\LMH1981.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AV6202\v200\LMH1981.c
AV6202A.o: C:\Ali\Projects\AV6202\v200\common.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\Ali\Projects\AV6202\v200\AV6202A.h C:\Ali\Projects\AV6202\v200\altera.h C:\Ali\Projects\AV6202\v200\cs84xx.h C:\Ali\Projects\AV6202\v200\ADC.h C:\Ali\Projects\AV6202\v200\OpenGear.h C:\Ali\Projects\AV6202\v200\CAN.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\Ali\Projects\AV6202\v200\Dashboard.h C:\Ali\Projects\AV6202\v200\LMH1981.h C:\Ali\Projects\AV6202\v200\paramdef.h C:\Ali\Projects\AV6202\v200\CANmsg.h
AV6202A.o:	C:\Ali\Projects\AV6202\v200\AV6202A.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AV6202\v200\AV6202A.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h "C:\Ali\Projects\AV6202\v200\Ross Video\eeprom.h" "C:\Ali\Projects\AV6202\v200\Ross Video\types.h"
eeprom.o:	C:\Ali\Projects\AV6202\v200\ROSSVI~1\eeprom.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AV6202\v200\ROSSVI~1\eeprom.c
product.o: C:\iccv7avr\include\iocan128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\ctype.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "C:\Ali\Projects\AV6202\v200\Ross Video\product.h" "C:\Ali\Projects\AV6202\v200\Ross Video\types.h"
product.o:	C:\Ali\Projects\AV6202\v200\ROSSVI~1\product.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AV6202\v200\ROSSVI~1\product.c
