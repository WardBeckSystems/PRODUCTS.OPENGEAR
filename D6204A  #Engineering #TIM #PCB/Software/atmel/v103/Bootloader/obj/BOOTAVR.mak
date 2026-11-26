CC = iccavr
CFLAGS =  -I..\ -e -D__ICC_VERSION="7.15" -DBOOT_AVR -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-str_in_flash -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtboot128.o -bvector:0x1e000.0x20000 -bfunc_lit:0x1e094.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:16 -beeprom:0.4096 -fihx_coff -bbpipart:0x1df00.0x1e000 -bkeypart:0x1de00.0x1df00 -boempart:0x1dc00.0x1de00 -S2
FILES = adclib.o avrflash.o binio.o bootavr.o candrv.o clock.o crc16.o eeprom.o flashdrv.o process.o prodkey.o product.o pstring.o putchar.o smallio.o upgrade.o wdgavr.o 

BOOTAVR:	$(FILES)
	$(CC) -o BOOTAVR $(LFLAGS) @BOOTAVR.lk   -lcatm128
adclib.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\adclib.h"
adclib.o:	C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\adclib.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\adclib.c
avrflash.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\types.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\avrflash.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\flashdrv.h"
avrflash.o:	C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\avrflash.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\avrflash.c
binio.o: "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\binio.h"
binio.o:	C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\binio.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\binio.c
bootavr.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\adclib.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\avrflash.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\flashdrv.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\types.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\candrv.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\canmsg.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\clock.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\crc16.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\eeprom.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\leds.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\process.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\product.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\pstring.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\smallio.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\upgrade.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\wdgavr.h"
bootavr.o:	C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\bootavr.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\bootavr.c
candrv.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\binio.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\candrv.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\types.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\clock.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\crc16.h"
candrv.o:	C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\candrv.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\candrv.c
clock.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\types.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\clock.h"
clock.o:	C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\clock.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\clock.c
crc16.o: "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\crc16.h"
crc16.o:	C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\crc16.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\crc16.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\eeprom.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\types.h"
eeprom.o:	C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\eeprom.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\eeprom.c
flashdrv.o:	C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\flashdrv.s
	$(CC) -c $(ASFLAGS) C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\flashdrv.s
process.o: "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\types.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\eeprom.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\process.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\wdgavr.h"
process.o:	C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\process.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\process.c
prodkey.o: C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\types.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\crc16.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\prodkey.h"
prodkey.o:	C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\prodkey.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\prodkey.c
product.o: C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\types.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\adclib.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\binio.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\candrv.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\canmsg.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\prodkey.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\product.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\pstring.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\wbsprodkey.h"
product.o:	C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\product.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\product.c
pstring.o: "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\types.h"
pstring.o:	C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\pstring.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\pstring.c
putchar.o: "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\candrv.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\types.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\canmsg.h"
putchar.o:	C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\putchar.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\putchar.c
smallio.o: "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\smallio.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\putchar.h"
smallio.o:	C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\smallio.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\smallio.c
upgrade.o: C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\types.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\avrflash.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\flashdrv.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\binio.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\candrv.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\canmsg.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\crc16.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\process.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\prodkey.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\product.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\pstring.h" "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\smallio.h"
upgrade.o:	C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\upgrade.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\upgrade.c
wdgavr.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h "C:\Ward-Beck\Products\OPEN GEAR\D62XX\D6204A\Software\atmel\v103\Bootloader\common\wdgavr.h"
wdgavr.o:	C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\wdgavr.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\Bootloader\common\wdgavr.c
