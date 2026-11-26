CC = iccavr
CFLAGS =  -I..\..\zeuslib -e -D__ICC_VERSION="7.15" -D_AVR -DATMEGA -D_EE_EXTIO -DAT90CAN32  -l -g -MLongJump -MEnhanced -MHasMul -Wf-str_in_flash -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x94.0x1e000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:48 -beeprom:0.4096 -fihx_coff -S2
FILES = ZTC8399.o adctest.o bmiotest.o cmdfuncs.o display.o hwif.o lm86drv.o paramtest.o rotary.o s2p.o stattest.o temptest.o testfunc.o testparams.o vsync.o ztcalarm.o ztcboard.o ztcmenus.o ztcmib.o ztcparams.o ztcprod.o ztcstatus.o ztctasks.o ztcOgpMsgHandler.o psb_test.o cansetup.o extobjcomm.o menucomm.o osdmenu.o parcomm.o parman.o snmpmap.o statmon.o stdparam.o alarmtable.o extintconst.o extobj.o floatparam.o floatrange.o intarray.o intchoice.o intconstobj.o intparam.o intrange.o int32array.o int32param.o param.o stringchoice.o stringparam.o stringarray.o intrangestep.o int32rangestep.o floatrangestep.o filedownloadobj.o adclib.o binio.o board.o candrv.o checkarg.o clock.o command.o crc16.o eeprom.o errlog.o gearos.o headroom.o hexio.o menufun.o ogp.o process.o product.o putchar.o rxmsgproc.o stackchk.o strutil.o timers.o upgrade.o wdgavr.o 

ZTC8399:	$(FILES)
	$(CC) -o ZTC8399 $(LFLAGS) @ZTC8399.lk   -lfpatm128 -lcatm128
	zeuspack /f ..\ztcpack.txt
ZTC8399.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\stdlib.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\limits.h C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\adclib.h C:\OGP_SDK\ZTC-8399\zeuslib\common\checkarg.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\clock.h C:\OGP_SDK\ZTC-8399\zeuslib\common\command.h C:\OGP_SDK\ZTC-8399\zeuslib\common\gearos.h C:\OGP_SDK\ZTC-8399\zeuslib\common\leds.h C:\OGP_SDK\ZTC-8399\zeuslib\common\menufun.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogpdef.h C:\OGP_SDK\ZTC-8399\zeuslib\common\product.h C:\OGP_SDK\ZTC-8399\zeuslib\common\stackchk.h C:\OGP_SDK\ZTC-8399\zeuslib\common\timers.h C:\OGP_SDK\ZTC-8399\zeuslib\common\wdgavr.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\cansetup.h C:\OGP_SDK\ZTC-8399\application\adctest.h C:\OGP_SDK\ZTC-8399\application\cmdfuncs.h C:\OGP_SDK\ZTC-8399\application\stattest.h C:\OGP_SDK\ZTC-8399\application\testfunc.h C:\OGP_SDK\ZTC-8399\application\testparams.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\params\extobj.h C:\OGP_SDK\ZTC-8399\application\temptest.h C:\OGP_SDK\ZTC-8399\application\vsync.h C:\OGP_SDK\ZTC-8399\application\ztcmenus.h C:\OGP_SDK\ZTC-8399\application\ztcmib.h C:\OGP_SDK\ZTC-8399\application\ztcparams.h C:\OGP_SDK\ZTC-8399\application\ztcstatus.h C:\OGP_SDK\ZTC-8399\application\ztctasks.h
ZTC8399.o:	C:\OGP_SDK\ZTC-8399\application\ZTC8399.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\ZTC8399.c
adctest.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\OGP_SDK\ZTC-8399\zeuslib\common\clock.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\adclib.h C:\OGP_SDK\ZTC-8399\application\adctest.h C:\OGP_SDK\ZTC-8399\application\display.h C:\OGP_SDK\ZTC-8399\application\ztcboard.h C:\OGP_SDK\ZTC-8399\zeuslib\common\board.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parmenu.h
adctest.o:	C:\OGP_SDK\ZTC-8399\application\adctest.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\adctest.c
bmiotest.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\clock.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\OGP_SDK\ZTC-8399\application\bmiotest.h C:\OGP_SDK\ZTC-8399\application\display.h C:\OGP_SDK\ZTC-8399\application\s2p.h
bmiotest.o:	C:\OGP_SDK\ZTC-8399\application\bmiotest.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\bmiotest.c
cmdfuncs.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\stdlib.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\limits.h C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\adclib.h C:\OGP_SDK\ZTC-8399\zeuslib\common\checkarg.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\process.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parman.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\application\cmdfuncs.h C:\OGP_SDK\ZTC-8399\application\display.h C:\OGP_SDK\ZTC-8399\application\s2p.h C:\OGP_SDK\ZTC-8399\application\temptest.h C:\OGP_SDK\ZTC-8399\application\testparams.h C:\OGP_SDK\ZTC-8399\zeuslib\params\extobj.h C:\OGP_SDK\ZTC-8399\application\ztcoids.h C:\OGP_SDK\ZTC-8399\zeuslib\params\oids.h
cmdfuncs.o:	C:\OGP_SDK\ZTC-8399\application\cmdfuncs.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\cmdfuncs.c
display.o: C:\iccv7avr\include\iocan128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\OGP_SDK\ZTC-8399\application\display.h
display.o:	C:\OGP_SDK\ZTC-8399\application\display.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\display.c
hwif.o: C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\OGP_SDK\ZTC-8399\application\hwif.h
hwif.o:	C:\OGP_SDK\ZTC-8399\application\hwif.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\hwif.c
lm86drv.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\OGP_SDK\ZTC-8399\application\lm86drv.h
lm86drv.o:	C:\OGP_SDK\ZTC-8399\application\lm86drv.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\lm86drv.c
paramtest.o: C:\iccv7avr\include\stdlib.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\limits.h C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parman.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\osdmenu.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parmenu.h
paramtest.o:	C:\OGP_SDK\ZTC-8399\application\paramtest.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\paramtest.c
rotary.o: C:\iccv7avr\include\iocan128v.h C:\iccv7avr\include\macros.h C:\OGP_SDK\ZTC-8399\application\rotary.h
rotary.o:	C:\OGP_SDK\ZTC-8399\application\rotary.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\rotary.c
s2p.o: C:\iccv7avr\include\iocan128v.h C:\iccv7avr\include\macros.h C:\OGP_SDK\ZTC-8399\application\s2p.h
s2p.o:	C:\OGP_SDK\ZTC-8399\application\s2p.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\s2p.c
stattest.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogpdef.h C:\OGP_SDK\ZTC-8399\application\adctest.h C:\OGP_SDK\ZTC-8399\application\display.h C:\OGP_SDK\ZTC-8399\application\stattest.h C:\OGP_SDK\ZTC-8399\application\temptest.h C:\OGP_SDK\ZTC-8399\application\vsync.h C:\OGP_SDK\ZTC-8399\application\ztcboard.h C:\OGP_SDK\ZTC-8399\zeuslib\common\board.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parmenu.h
stattest.o:	C:\OGP_SDK\ZTC-8399\application\stattest.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\stattest.c
temptest.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\OGP_SDK\ZTC-8399\zeuslib\common\clock.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\application\display.h C:\OGP_SDK\ZTC-8399\application\lm86drv.h C:\OGP_SDK\ZTC-8399\application\temptest.h
temptest.o:	C:\OGP_SDK\ZTC-8399\application\temptest.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\temptest.c
testfunc.o: C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\clock.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\OGP_SDK\ZTC-8399\application\adctest.h C:\OGP_SDK\ZTC-8399\application\display.h C:\OGP_SDK\ZTC-8399\application\rotary.h C:\OGP_SDK\ZTC-8399\application\stattest.h C:\OGP_SDK\ZTC-8399\application\temptest.h C:\OGP_SDK\ZTC-8399\application\bmiotest.h
testfunc.o:	C:\OGP_SDK\ZTC-8399\application\testfunc.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\testfunc.c
testparams.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\checkarg.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\clock.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\OGP_SDK\ZTC-8399\zeuslib\common\product.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogpdef.h C:\OGP_SDK\ZTC-8399\zeuslib\params\extintconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intconstobj.h C:\OGP_SDK\ZTC-8399\zeuslib\params\extobj.h C:\OGP_SDK\ZTC-8399\zeuslib\params\filedownloadobj.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intarray.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\params\int32array.h C:\OGP_SDK\ZTC-8399\zeuslib\params\int32const.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intparam.h C:\OGP_SDK\ZTC-8399\zeuslib\params\int32param.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intrange.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intrangestep.h C:\OGP_SDK\ZTC-8399\zeuslib\params\int32rangestep.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intchoice.h C:\OGP_SDK\ZTC-8399\zeuslib\params\floatparam.h C:\OGP_SDK\ZTC-8399\zeuslib\params\floatconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\floatrange.h C:\OGP_SDK\ZTC-8399\zeuslib\params\floatrangestep.h C:\OGP_SDK\ZTC-8399\zeuslib\params\stringparam.h C:\OGP_SDK\ZTC-8399\zeuslib\params\stringconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\stringchoice.h C:\OGP_SDK\ZTC-8399\zeuslib\params\stringarray.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h C:\OGP_SDK\ZTC-8399\zeuslib\params\alarmtable.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parman.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parcomm.h C:\OGP_SDK\ZTC-8399\application\hwif.h C:\OGP_SDK\ZTC-8399\application\lm86drv.h C:\OGP_SDK\ZTC-8399\application\testparams.h C:\OGP_SDK\ZTC-8399\application\vsync.h C:\OGP_SDK\ZTC-8399\application\ztcoids.h C:\OGP_SDK\ZTC-8399\zeuslib\params\oids.h C:\OGP_SDK\ZTC-8399\application\ztcboard.h C:\OGP_SDK\ZTC-8399\zeuslib\common\board.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parmenu.h C:\OGP_SDK\ZTC-8399\application\ztcmenus.h C:\OGP_SDK\ZTC-8399\application\psb_test.h C:\OGP_SDK\ZTC-8399\application\ztcparams.h
testparams.o:	C:\OGP_SDK\ZTC-8399\application\testparams.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\testparams.c
vsync.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\checkarg.h C:\OGP_SDK\ZTC-8399\zeuslib\common\clock.h C:\OGP_SDK\ZTC-8399\application\vsync.h
vsync.o:	C:\OGP_SDK\ZTC-8399\application\vsync.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\vsync.c
ztcalarm.o: C:\OGP_SDK\ZTC-8399\application\ztcalarm.h C:\OGP_SDK\ZTC-8399\zeuslib\params\oids.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\alarmtable.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intchoice.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intparam.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h
ztcalarm.o:	C:\OGP_SDK\ZTC-8399\application\ztcalarm.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\ztcalarm.c
ztcboard.o: C:\OGP_SDK\ZTC-8399\application\ztcboard.h C:\OGP_SDK\ZTC-8399\zeuslib\common\board.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parmenu.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\adclib.h
ztcboard.o:	C:\OGP_SDK\ZTC-8399\application\ztcboard.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\ztcboard.c
ztcmenus.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\application\ztcmenus.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\application\ztcalarm.h C:\OGP_SDK\ZTC-8399\zeuslib\params\oids.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\osdmenu.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parmenu.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\menucomm.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogpdef.h C:\OGP_SDK\ZTC-8399\application\ztcoids.h
ztcmenus.o:	C:\OGP_SDK\ZTC-8399\application\ztcmenus.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\ztcmenus.c
ztcmib.o: C:\OGP_SDK\ZTC-8399\application\ztcmib.h C:\OGP_SDK\ZTC-8399\application\ztcoids.h C:\OGP_SDK\ZTC-8399\zeuslib\params\oids.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parmenu.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\snmpmap.h
ztcmib.o:	C:\OGP_SDK\ZTC-8399\application\ztcmib.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\ztcmib.c
ztcparams.o: C:\OGP_SDK\ZTC-8399\application\ztcparams.h C:\OGP_SDK\ZTC-8399\application\ztcalarm.h C:\OGP_SDK\ZTC-8399\zeuslib\params\oids.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parman.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parcomm.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\osdmenu.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parmenu.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\stdparam.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\extobjcomm.h C:\OGP_SDK\ZTC-8399\zeuslib\params\extobj.h C:\OGP_SDK\ZTC-8399\application\testparams.h
ztcparams.o:	C:\OGP_SDK\ZTC-8399\application\ztcparams.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\ztcparams.c
ztcprod.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\OGP_SDK\ZTC-8399\zeuslib\common\product.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\iccv7avr\include\macros.h
ztcprod.o:	C:\OGP_SDK\ZTC-8399\application\ztcprod.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\ztcprod.c
ztcstatus.o: C:\OGP_SDK\ZTC-8399\application\ztcstatus.h C:\OGP_SDK\ZTC-8399\application\ztcalarm.h C:\OGP_SDK\ZTC-8399\zeuslib\params\oids.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\statmon.h C:\OGP_SDK\ZTC-8399\application\ztcoids.h
ztcstatus.o:	C:\OGP_SDK\ZTC-8399\application\ztcstatus.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\ztcstatus.c
ztctasks.o: C:\OGP_SDK\ZTC-8399\application\ztctasks.h C:\OGP_SDK\ZTC-8399\zeuslib\common\gearos.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\candrv.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogpdef.h C:\OGP_SDK\ZTC-8399\zeuslib\common\headroom.h C:\OGP_SDK\ZTC-8399\zeuslib\common\timers.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parman.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\statmon.h C:\OGP_SDK\ZTC-8399\application\stattest.h C:\OGP_SDK\ZTC-8399\application\testfunc.h C:\OGP_SDK\ZTC-8399\application\vsync.h
ztctasks.o:	C:\OGP_SDK\ZTC-8399\application\ztctasks.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\ztctasks.c
ztcOgpMsgHandler.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\checkarg.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogpdef.h C:\OGP_SDK\ZTC-8399\zeuslib\params\oids.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\cansetup.h C:\OGP_SDK\ZTC-8399\application\testparams.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\params\extobj.h
ztcOgpMsgHandler.o:	C:\OGP_SDK\ZTC-8399\application\ztcOgpMsgHandler.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\ztcOgpMsgHandler.c
psb_test.o: C:\iccv7avr\include\iocan128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\OGP_SDK\ZTC-8399\application\psb_test.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h
psb_test.o:	C:\OGP_SDK\ZTC-8399\application\psb_test.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\application\psb_test.c
cansetup.o: C:\OGP_SDK\ZTC-8399\zeuslib\common\adclib.h C:\OGP_SDK\ZTC-8399\zeuslib\common\candrv.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogpdef.h C:\OGP_SDK\ZTC-8399\zeuslib\common\rxmsgproc.h C:\OGP_SDK\ZTC-8399\zeuslib\common\upgrade.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\cansetup.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parcomm.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\menucomm.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parmenu.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\snmpmap.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\extobjcomm.h C:\OGP_SDK\ZTC-8399\zeuslib\params\extobj.h
cansetup.o:	C:\OGP_SDK\ZTC-8399\zeuslib\framework\cansetup.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\framework\cansetup.c
extobjcomm.o: C:\OGP_SDK\ZTC-8399\zeuslib\framework\extobjcomm.h C:\OGP_SDK\ZTC-8399\zeuslib\params\extobj.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogpdef.h
extobjcomm.o:	C:\OGP_SDK\ZTC-8399\zeuslib\framework\extobjcomm.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\framework\extobjcomm.c
menucomm.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogpdef.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\menucomm.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parmenu.h
menucomm.o:	C:\OGP_SDK\ZTC-8399\zeuslib\framework\menucomm.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\framework\menucomm.c
osdmenu.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\osdmenu.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parmenu.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parman.h
osdmenu.o:	C:\OGP_SDK\ZTC-8399\zeuslib\framework\osdmenu.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\framework\osdmenu.c
parcomm.o: C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogpdef.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parcomm.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parman.h
parcomm.o:	C:\OGP_SDK\ZTC-8399\zeuslib\framework\parcomm.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\framework\parcomm.c
parman.o: C:\iccv7avr\include\stdlib.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\limits.h C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogpdef.h C:\OGP_SDK\ZTC-8399\zeuslib\common\crc16.h C:\OGP_SDK\ZTC-8399\zeuslib\common\eeprom.h C:\OGP_SDK\ZTC-8399\zeuslib\common\errlog.h C:\OGP_SDK\ZTC-8399\zeuslib\params\oids.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parman.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h
parman.o:	C:\OGP_SDK\ZTC-8399\zeuslib\framework\parman.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\framework\parman.c
snmpmap.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogpdef.h C:\OGP_SDK\ZTC-8399\zeuslib\common\product.h C:\iccv7avr\include\macros.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\snmpmap.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parmenu.h
snmpmap.o:	C:\OGP_SDK\ZTC-8399\zeuslib\framework\snmpmap.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\framework\snmpmap.c
statmon.o: C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parman.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\statmon.h
statmon.o:	C:\OGP_SDK\ZTC-8399\zeuslib\framework\statmon.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\framework\statmon.c
stdparam.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\OGP_SDK\ZTC-8399\zeuslib\common\adclib.h C:\OGP_SDK\ZTC-8399\zeuslib\common\board.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parmenu.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\headroom.h C:\OGP_SDK\ZTC-8399\zeuslib\common\product.h C:\iccv7avr\include\macros.h C:\OGP_SDK\ZTC-8399\zeuslib\common\stackchk.h C:\OGP_SDK\ZTC-8399\zeuslib\common\errlog.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intparam.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intrange.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intchoice.h C:\OGP_SDK\ZTC-8399\zeuslib\params\stringparam.h C:\OGP_SDK\ZTC-8399\zeuslib\params\stringconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h C:\OGP_SDK\ZTC-8399\zeuslib\params\oids.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parman.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\stdparam.h
stdparam.o:	C:\OGP_SDK\ZTC-8399\zeuslib\framework\stdparam.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\framework\stdparam.c
alarmtable.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\alarmtable.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h
alarmtable.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\alarmtable.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\alarmtable.c
extintconst.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intconst.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h
extintconst.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\extintconst.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\extintconst.c
extobj.o: C:\OGP_SDK\ZTC-8399\zeuslib\params\extobj.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h
extobj.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\extobj.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\extobj.c
floatparam.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\floatparam.h C:\OGP_SDK\ZTC-8399\zeuslib\params\floatconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h
floatparam.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\floatparam.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\floatparam.c
floatrange.o: C:\iccv7avr\include\math.h C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\floatrange.h C:\OGP_SDK\ZTC-8399\zeuslib\params\floatconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h
floatrange.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\floatrange.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\floatrange.c
intarray.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intarray.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h
intarray.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\intarray.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\intarray.c
intchoice.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intchoice.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h
intchoice.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\intchoice.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\intchoice.c
intconstobj.o: C:\OGP_SDK\ZTC-8399\zeuslib\params\intconstobj.h C:\OGP_SDK\ZTC-8399\zeuslib\params\extobj.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h
intconstobj.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\intconstobj.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\intconstobj.c
intparam.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intparam.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h
intparam.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\intparam.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\intparam.c
intrange.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intrange.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h
intrange.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\intrange.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\intrange.c
int32array.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\int32array.h C:\OGP_SDK\ZTC-8399\zeuslib\params\int32const.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h
int32array.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\int32array.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\int32array.c
int32param.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\int32param.h C:\OGP_SDK\ZTC-8399\zeuslib\params\int32const.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h
int32param.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\int32param.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\int32param.c
param.o: C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h
param.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\param.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\param.c
stringchoice.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\stringchoice.h C:\OGP_SDK\ZTC-8399\zeuslib\params\stringconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h
stringchoice.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\stringchoice.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\stringchoice.c
stringparam.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\params\stringparam.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\stringconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h
stringparam.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\stringparam.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\stringparam.c
stringarray.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\stringarray.h C:\OGP_SDK\ZTC-8399\zeuslib\params\stringconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h
stringarray.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\stringarray.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\stringarray.c
intrangestep.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intrangestep.h C:\OGP_SDK\ZTC-8399\zeuslib\params\intconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h
intrangestep.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\intrangestep.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\intrangestep.c
int32rangestep.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\int32rangestep.h C:\OGP_SDK\ZTC-8399\zeuslib\params\int32const.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h
int32rangestep.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\int32rangestep.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\int32rangestep.c
floatrangestep.o: C:\iccv7avr\include\math.h C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\checkarg.h C:\OGP_SDK\ZTC-8399\zeuslib\params\floatrangestep.h C:\OGP_SDK\ZTC-8399\zeuslib\params\floatconst.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h
floatrangestep.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\floatrangestep.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\floatrangestep.c
filedownloadobj.o: C:\OGP_SDK\ZTC-8399\zeuslib\params\filedownloadobj.h C:\OGP_SDK\ZTC-8399\zeuslib\params\extobj.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\params\paramdef.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\product.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h
filedownloadobj.o:	C:\OGP_SDK\ZTC-8399\zeuslib\params\filedownloadobj.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\params\filedownloadobj.c
adclib.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\OGP_SDK\ZTC-8399\zeuslib\common\adclib.h
adclib.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\adclib.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\adclib.c
binio.o: C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h
binio.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.c
board.o: C:\OGP_SDK\ZTC-8399\zeuslib\common\board.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parmenu.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h
board.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\board.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\board.c
candrv.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\OGP_SDK\ZTC-8399\zeuslib\common\candrv.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogpdef.h C:\OGP_SDK\ZTC-8399\zeuslib\common\clock.h C:\OGP_SDK\ZTC-8399\zeuslib\common\crc16.h C:\OGP_SDK\ZTC-8399\zeuslib\common\gearos.h
candrv.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\candrv.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\candrv.c
checkarg.o: C:\OGP_SDK\ZTC-8399\zeuslib\common\checkarg.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h
checkarg.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\checkarg.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\checkarg.c
clock.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\clock.h
clock.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\clock.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\clock.c
command.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\command.h C:\OGP_SDK\ZTC-8399\zeuslib\common\strutil.h
command.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\command.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\command.c
crc16.o: C:\OGP_SDK\ZTC-8399\zeuslib\common\crc16.h
crc16.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\crc16.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\crc16.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\OGP_SDK\ZTC-8399\zeuslib\common\eeprom.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h
eeprom.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\eeprom.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\eeprom.c
errlog.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\stdlib.h C:\iccv7avr\include\limits.h C:\OGP_SDK\ZTC-8399\zeuslib\common\errlog.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h
errlog.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\errlog.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\errlog.c
gearos.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\OGP_SDK\ZTC-8399\zeuslib\common\clock.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\gearos.h
gearos.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\gearos.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\gearos.c
headroom.o: C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\clock.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\OGP_SDK\ZTC-8399\zeuslib\common\headroom.h
headroom.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\headroom.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\headroom.c
hexio.o: C:\OGP_SDK\ZTC-8399\zeuslib\common\hexio.h
hexio.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\hexio.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\hexio.c
menufun.o: C:\iccv7avr\include\stdlib.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\limits.h C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\candrv.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogpdef.h C:\OGP_SDK\ZTC-8399\zeuslib\common\checkarg.h C:\OGP_SDK\ZTC-8399\zeuslib\common\clock.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\OGP_SDK\ZTC-8399\zeuslib\common\adclib.h C:\OGP_SDK\ZTC-8399\zeuslib\common\errlog.h C:\OGP_SDK\ZTC-8399\zeuslib\common\hexio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\product.h C:\OGP_SDK\ZTC-8399\zeuslib\params\oids.h C:\OGP_SDK\ZTC-8399\zeuslib\framework\parman.h C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h
menufun.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\menufun.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\menufun.c
ogp.o: C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogpdef.h
ogp.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.c
process.o: C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\eeprom.h C:\OGP_SDK\ZTC-8399\zeuslib\common\wdgavr.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h
process.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\process.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\process.c
product.o: C:\iccv7avr\include\iocan128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\ctype.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\OGP_SDK\ZTC-8399\zeuslib\common\product.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h
product.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\product.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\product.c
putchar.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogpdef.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h
putchar.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\putchar.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\putchar.c
rxmsgproc.o: C:\OGP_SDK\ZTC-8399\zeuslib\common\rxmsgproc.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogpdef.h C:\OGP_SDK\ZTC-8399\zeuslib\common\command.h
rxmsgproc.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\rxmsgproc.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\rxmsgproc.c
stackchk.o: C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\OGP_SDK\ZTC-8399\zeuslib\common\stackchk.h
stackchk.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\stackchk.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\stackchk.c
strutil.o: C:\iccv7avr\include\ctype.h C:\OGP_SDK\ZTC-8399\zeuslib\common\strutil.h C:\iccv7avr\include\string.h C:\iccv7avr\include\_const.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h
strutil.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\strutil.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\strutil.c
timers.o: C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\clock.h C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\OGP_SDK\ZTC-8399\zeuslib\common\gearos.h C:\OGP_SDK\ZTC-8399\zeuslib\common\timers.h
timers.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\timers.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\timers.c
upgrade.o: C:\iccv7avr\include\macros.h C:\iccv7avr\include\stdio.h C:\iccv7avr\include\stdarg.h C:\iccv7avr\include\_const.h C:\iccv7avr\include\string.h C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h C:\OGP_SDK\ZTC-8399\zeuslib\common\binio.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.h C:\OGP_SDK\ZTC-8399\zeuslib\common\ogpdef.h C:\OGP_SDK\ZTC-8399\zeuslib\common\product.h C:\OGP_SDK\ZTC-8399\zeuslib\common\process.h
upgrade.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\upgrade.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\upgrade.c
wdgavr.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\OGP_SDK\ZTC-8399\zeuslib\common\wdgavr.h
wdgavr.o:	C:\OGP_SDK\ZTC-8399\zeuslib\common\wdgavr.c
	$(CC) -c $(CFLAGS) C:\OGP_SDK\ZTC-8399\zeuslib\common\wdgavr.c
