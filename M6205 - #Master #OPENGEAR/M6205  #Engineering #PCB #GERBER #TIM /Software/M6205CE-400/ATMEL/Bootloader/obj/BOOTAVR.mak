CC = iccavr
CFLAGS =  -I..\ -e -D__ICC_VERSION="7.15" -DBOOT_AVR -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-str_in_flash -Wf-use_elpm -Wf-const_is_flash -DCONST="" 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtboot128.o -bvector:0x1e000.0x20000 -bfunc_lit:0x1e094.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:16 -beeprom:0.4096 -fihx_coff -bbpipart:0x1df00.0x1e000 -bkeypart:0x1de00.0x1df00 -boempart:0x1dc00.0x1de00 -S2
FILES = adclib.o avrflash.o binio.o bootavr.o candrv.o clock.o crc16.o eeprom.o flashdrv.o process.o prodkey.o product.o pstring.o putchar.o smallio.o upgrade.o wdgavr.o 

BOOTAVR:	$(FILES)
	$(CC) -o BOOTAVR $(LFLAGS) @BOOTAVR.lk   -lstudio -lcatm128
adclib.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\adclib.h"
adclib.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\adclib.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\adclib.c
avrflash.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\types.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\avrflash.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\flashdrv.h"
avrflash.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\avrflash.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\avrflash.c
binio.o: "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\binio.h"
binio.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\binio.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\binio.c
bootavr.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\adclib.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\avrflash.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\flashdrv.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\types.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\candrv.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\canmsg.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\clock.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\crc16.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\eeprom.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\leds.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\process.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\product.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\pstring.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\smallio.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\upgrade.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\wdgavr.h"
bootavr.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\bootavr.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\bootavr.c
candrv.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\binio.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\candrv.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\types.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\clock.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\crc16.h"
candrv.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\candrv.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\candrv.c
clock.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\types.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\clock.h"
clock.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\clock.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\clock.c
crc16.o: "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\crc16.h"
crc16.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\crc16.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\crc16.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\eeprom.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\types.h"
eeprom.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\eeprom.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\eeprom.c
flashdrv.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\flashdrv.s
	$(CC) -c $(ASFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\flashdrv.s
process.o: "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\types.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\eeprom.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\process.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\wdgavr.h"
process.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\process.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\process.c
prodkey.o: C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\types.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\crc16.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\prodkey.h"
prodkey.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\prodkey.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\prodkey.c
product.o: C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\types.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\adclib.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\binio.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\candrv.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\canmsg.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\prodkey.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\product.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\pstring.h"
product.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\product.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\product.c
pstring.o: "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\types.h"
pstring.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\pstring.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\pstring.c
putchar.o: "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\candrv.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\types.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\canmsg.h"
putchar.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\putchar.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\putchar.c
smallio.o: "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\smallio.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\putchar.h"
smallio.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\smallio.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\smallio.c
upgrade.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\types.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\avrflash.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\flashdrv.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\binio.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\candrv.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\canmsg.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\crc16.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\process.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\prodkey.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\product.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\pstring.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\smallio.h"
upgrade.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\upgrade.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\upgrade.c
wdgavr.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\wdgavr.h"
wdgavr.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\wdgavr.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205CE-400\ATMEL\Bootloader\common\wdgavr.c
