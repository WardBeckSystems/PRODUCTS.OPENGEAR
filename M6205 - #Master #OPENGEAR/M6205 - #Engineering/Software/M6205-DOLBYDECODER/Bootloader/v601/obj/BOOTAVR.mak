CC = iccavr
CFLAGS =  -I..\ -e -D__ICC_VERSION="7.15" -DBOOT_AVR -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-str_in_flash -Wf-use_elpm -Wf-const_is_flash -DCONST="" 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtboot128.o -bvector:0x1e000.0x20000 -bfunc_lit:0x1e094.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:16 -beeprom:0.4096 -fihx_coff -bbpipart:0x1df00.0x1e000 -bkeypart:0x1de00.0x1df00 -boempart:0x1dc00.0x1de00 -S2
FILES = adclib.o avrflash.o binio.o bootavr.o candrv.o clock.o crc16.o eeprom.o flashdrv.o process.o prodkey.o product.o pstring.o putchar.o smallio.o upgrade.o wdgavr.o 

BOOTAVR:	$(FILES)
	$(CC) -o BOOTAVR $(LFLAGS) @BOOTAVR.lk   -lstudio -lcatm128
adclib.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\adclib.h
adclib.o:	C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\adclib.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\adclib.c
avrflash.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\types.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\avrflash.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\flashdrv.h
avrflash.o:	C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\avrflash.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\avrflash.c
binio.o: C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\binio.h
binio.o:	C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\binio.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\binio.c
bootavr.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\adclib.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\avrflash.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\flashdrv.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\types.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\candrv.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\canmsg.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\clock.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\crc16.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\eeprom.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\leds.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\process.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\product.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\pstring.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\smallio.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\upgrade.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\wdgavr.h
bootavr.o:	C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\bootavr.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\bootavr.c
candrv.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\binio.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\candrv.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\types.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\clock.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\crc16.h
candrv.o:	C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\candrv.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\candrv.c
clock.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\types.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\clock.h
clock.o:	C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\clock.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\clock.c
crc16.o: C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\crc16.h
crc16.o:	C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\crc16.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\crc16.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\eeprom.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\types.h
eeprom.o:	C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\eeprom.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\eeprom.c
flashdrv.o:	C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\flashdrv.s
	$(CC) -c $(ASFLAGS) C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\flashdrv.s
process.o: C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\types.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\eeprom.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\process.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\wdgavr.h
process.o:	C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\process.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\process.c
prodkey.o: C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\types.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\crc16.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\prodkey.h
prodkey.o:	C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\prodkey.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\prodkey.c
product.o: C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\types.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\adclib.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\binio.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\candrv.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\canmsg.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\prodkey.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\product.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\pstring.h
product.o:	C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\product.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\product.c
pstring.o: C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\types.h
pstring.o:	C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\pstring.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\pstring.c
putchar.o: C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\candrv.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\types.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\canmsg.h
putchar.o:	C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\putchar.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\putchar.c
smallio.o: C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\smallio.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\putchar.h
smallio.o:	C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\smallio.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\smallio.c
upgrade.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\types.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\avrflash.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\flashdrv.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\binio.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\candrv.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\canmsg.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\crc16.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\process.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\prodkey.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\product.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\pstring.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\smallio.h
upgrade.o:	C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\upgrade.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\upgrade.c
wdgavr.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\wdgavr.h
wdgavr.o:	C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\wdgavr.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\M62053Gdolby\Atmel\Bootloader\v601\common\wdgavr.c
