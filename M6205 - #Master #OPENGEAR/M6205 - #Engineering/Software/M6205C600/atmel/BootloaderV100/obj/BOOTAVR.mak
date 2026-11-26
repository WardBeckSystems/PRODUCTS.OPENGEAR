CC = iccavr
CFLAGS =  -I..\ -e -D__ICC_VERSION="7.15" -DBOOT_AVR -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-str_in_flash -Wf-use_elpm -Wf-const_is_flash -DCONST="" 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtboot128.o -bvector:0x1e000.0x20000 -bfunc_lit:0x1e094.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:16 -beeprom:0.4096 -fihx_coff -bbpipart:0x1df00.0x1e000 -bkeypart:0x1de00.0x1df00 -boempart:0x1dc00.0x1de00 -S2
FILES = adclib.o avrflash.o binio.o bootavr.o candrv.o clock.o crc16.o eeprom.o flashdrv.o process.o prodkey.o product.o pstring.o putchar.o smallio.o upgrade.o wdgavr.o 

BOOTAVR:	$(FILES)
	$(CC) -o BOOTAVR $(LFLAGS) @BOOTAVR.lk   -lstudio -lcatm128
adclib.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\adclib.h"
adclib.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\adclib.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\adclib.c
avrflash.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\types.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\avrflash.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\flashdrv.h"
avrflash.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\avrflash.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\avrflash.c
binio.o: "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\binio.h"
binio.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\binio.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\binio.c
bootavr.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\adclib.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\avrflash.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\flashdrv.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\types.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\candrv.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\canmsg.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\clock.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\crc16.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\eeprom.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\leds.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\process.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\product.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\pstring.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\smallio.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\upgrade.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\wdgavr.h"
bootavr.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\bootavr.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\bootavr.c
candrv.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\binio.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\candrv.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\types.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\clock.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\crc16.h"
candrv.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\candrv.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\candrv.c
clock.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\types.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\clock.h"
clock.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\clock.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\clock.c
crc16.o: "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\crc16.h"
crc16.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\crc16.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\crc16.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\eeprom.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\types.h"
eeprom.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\eeprom.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\eeprom.c
flashdrv.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\flashdrv.s
	$(CC) -c $(ASFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\flashdrv.s
process.o: "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\types.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\eeprom.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\process.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\wdgavr.h"
process.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\process.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\process.c
prodkey.o: C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\types.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\crc16.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\prodkey.h"
prodkey.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\prodkey.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\prodkey.c
product.o: C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\types.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\adclib.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\binio.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\candrv.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\canmsg.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\prodkey.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\product.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\pstring.h"
product.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\product.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\product.c
pstring.o: "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\types.h"
pstring.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\pstring.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\pstring.c
putchar.o: "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\candrv.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\types.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\canmsg.h"
putchar.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\putchar.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\putchar.c
smallio.o: "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\smallio.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\putchar.h"
smallio.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\smallio.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\smallio.c
upgrade.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\types.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\avrflash.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\flashdrv.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\binio.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\candrv.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\canmsg.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\crc16.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\process.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\prodkey.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\product.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\pstring.h" "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\smallio.h"
upgrade.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\upgrade.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\upgrade.c
wdgavr.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h "H:\OPEN GEAR\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\wdgavr.h"
wdgavr.o:	H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\wdgavr.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6205\Software\M6205C600\atmel\BootloaderV100\common\wdgavr.c
