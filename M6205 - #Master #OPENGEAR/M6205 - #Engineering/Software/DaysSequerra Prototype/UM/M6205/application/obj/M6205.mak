CC = iccavr
CFLAGS =  -I..\..\zeuslib -e -D__ICC_VERSION="7.12" -D_AVR -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -Mavr_enhanced -Wf-str_in_flash -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x94.0x1e000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:48 -beeprom:0.4096 -fihx_coff -S2
FILES = apptask.o altera.o altspi.o boardimp.o cli.o cs8416.o dbmenus.o dbparams.o dtsserial.o gspi.o gs2962.o gs2970.o helptext.o leds.o main.o ogpmisc.o portcli.o settings.o sigstat.o tasklist.o util.o version.o vidinfo.o wbsutils.o cansetup.o extobjcomm.o menucomm.o parcomm.o parman.o snmpmap.o statmon.o stdparam.o alarmtable.o extobj.o intarray.o intchoice.o intconstobj.o intparam.o intrange.o stringparam.o stringarray.o intrangestep.o int32rangestep.o param.o int32param.o adclib.o binio.o board.o candrv.o checkarg.o clock.o command.o crc16.o eeprom.o errlog.o gearos.o headroom.o hexio.o ogp.o process.o product.o putchar.o rxmsgproc.o stackchk.o strutil.o timers.o upgrade.o wdgavr.o as.o AT90CAN128Driver.o 

M6205:	$(FILES)
	$(CC) -o M6205 $(LFLAGS) @M6205.lk   -lfpatmega -lcatmega
	zeuspack /f ..\M6205pack.txt
apptask.o: C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\application\apptask.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\application\altera.h C:\Ali\Projects\DSTEST\UM\M6205\application\bits.h C:\Ali\Projects\DSTEST\UM\M6205\application\altspi.h C:\Ali\Projects\DSTEST\UM\M6205\application\gs2962.h C:\Ali\Projects\DSTEST\UM\M6205\application\vidinfo.h C:\Ali\Projects\DSTEST\UM\M6205\application\gs2970.h C:\Ali\Projects\DSTEST\UM\M6205\application\leds.h C:\Ali\Projects\DSTEST\UM\M6205\application\settings.h C:\Ali\Projects\DSTEST\UM\M6205\application\sigstat.h C:\Ali\Projects\DSTEST\UM\M6205\application\util.h C:\Ali\Projects\DSTEST\UM\M6205\application\wbsutils.h C:\Ali\Projects\DSTEST\UM\M6205\application\cs8416.h C:\Ali\Projects\DSTEST\UM\M6205\application\boardtype.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\gearos.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\candrv.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogp.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogpdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\clock.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\upgrade.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\as.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\common.h
apptask.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\apptask.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\apptask.c
altera.o: C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\Ali\Projects\DSTEST\UM\M6205\application\altera.h C:\Ali\Projects\DSTEST\UM\M6205\application\bits.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\application\util.h
altera.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\altera.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\altera.c
altspi.o: C:\Ali\Projects\DSTEST\UM\M6205\application\altspi.h C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\Ali\Projects\DSTEST\UM\M6205\application\bits.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h
altspi.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\altspi.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\altspi.c
boardimp.o: C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\board.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parmenu.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\adclib.h
boardimp.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\boardimp.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\boardimp.c
cli.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\iccv7avr2\include\stdlib.h C:\iccv7avr2\include\limits.h C:\Ali\Projects\DSTEST\UM\M6205\application\cli.h C:\Ali\Projects\DSTEST\UM\M6205\application\altspi.h C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\Ali\Projects\DSTEST\UM\M6205\application\bits.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\application\cs8416.h C:\Ali\Projects\DSTEST\UM\M6205\application\gs2962.h C:\Ali\Projects\DSTEST\UM\M6205\application\vidinfo.h C:\Ali\Projects\DSTEST\UM\M6205\application\gs2970.h C:\Ali\Projects\DSTEST\UM\M6205\application\leds.h C:\Ali\Projects\DSTEST\UM\M6205\application\portcli.h C:\Ali\Projects\DSTEST\UM\M6205\application\sigstat.h C:\Ali\Projects\DSTEST\UM\M6205\application\util.h C:\Ali\Projects\DSTEST\UM\M6205\application\boardtype.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\adclib.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\checkarg.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\command.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\hexio.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\product.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\stackchk.h C:\Ali\Projects\DSTEST\UM\M6205\application\apptask.h
cli.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\cli.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\cli.c
cs8416.o: C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\Ali\Projects\DSTEST\UM\M6205\application\cs8416.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\application\bits.h
cs8416.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\cs8416.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\cs8416.c
dbmenus.o: C:\Ali\Projects\DSTEST\UM\M6205\application\dbmenus.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\application\dboids.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\oids.h C:\Ali\Projects\DSTEST\UM\M6205\application\wbsoidclass.h C:\Ali\Projects\DSTEST\UM\M6205\application\settings.h C:\Ali\Projects\DSTEST\UM\M6205\application\boardtype.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\osdmenu.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parmenu.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\param.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\menucomm.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogp.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogpdef.h
dbmenus.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\dbmenus.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\dbmenus.c
dbparams.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\application\dboids.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\oids.h C:\Ali\Projects\DSTEST\UM\M6205\application\wbsoidclass.h C:\Ali\Projects\DSTEST\UM\M6205\application\dbparams.h C:\Ali\Projects\DSTEST\UM\M6205\application\settings.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\application\sigstat.h C:\Ali\Projects\DSTEST\UM\M6205\application\vidinfo.h C:\Ali\Projects\DSTEST\UM\M6205\application\helptext.h C:\Ali\Projects\DSTEST\UM\M6205\application\boardtype.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\checkarg.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\clock.h C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\product.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogpdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intarray.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intconst.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\param.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intparam.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intrange.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intrangestep.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intchoice.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\stringparam.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\stringconst.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\stringchoice.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\paramdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\alarmtable.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\int32param.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\int32const.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parman.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parcomm.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\stdparam.h
dbparams.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\dbparams.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\dbparams.c
dtsserial.o: C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\application\dtsserial.h C:\Ali\Projects\DSTEST\UM\M6205\application\bits.h
dtsserial.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\dtsserial.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\dtsserial.c
gspi.o: C:\Ali\Projects\DSTEST\UM\M6205\application\gspi.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\application\altspi.h C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\Ali\Projects\DSTEST\UM\M6205\application\bits.h C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h
gspi.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\gspi.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\gspi.c
gs2962.o: C:\Ali\Projects\DSTEST\UM\M6205\application\gs2962.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\application\vidinfo.h C:\Ali\Projects\DSTEST\UM\M6205\application\gspi.h C:\Ali\Projects\DSTEST\UM\M6205\application\bits.h
gs2962.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\gs2962.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\gs2962.c
gs2970.o: C:\Ali\Projects\DSTEST\UM\M6205\application\gs2970.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\application\vidinfo.h C:\Ali\Projects\DSTEST\UM\M6205\application\gspi.h C:\Ali\Projects\DSTEST\UM\M6205\application\bits.h
gs2970.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\gs2970.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\gs2970.c
helptext.o: C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\iccv7avr2\include\stdlib.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\limits.h C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\application\helptext.h C:\Ali\Projects\DSTEST\UM\M6205\application\boardtype.h
helptext.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\helptext.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\helptext.c
leds.o: C:\Ali\Projects\DSTEST\UM\M6205\application\leds.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\application\altspi.h C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\Ali\Projects\DSTEST\UM\M6205\application\bits.h
leds.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\leds.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\leds.c
main.o: C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\iccv7avr2\include\stdlib.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\limits.h C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\adclib.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\checkarg.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\clock.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\command.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\gearos.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogp.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogpdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\product.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\stackchk.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\timers.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\wdgavr.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\upgrade.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\cansetup.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\statmon.h C:\Ali\Projects\DSTEST\UM\M6205\application\altera.h C:\Ali\Projects\DSTEST\UM\M6205\application\bits.h C:\Ali\Projects\DSTEST\UM\M6205\application\altspi.h C:\Ali\Projects\DSTEST\UM\M6205\application\cli.h C:\Ali\Projects\DSTEST\UM\M6205\application\cs8416.h C:\Ali\Projects\DSTEST\UM\M6205\application\dbmenus.h C:\Ali\Projects\DSTEST\UM\M6205\application\dboids.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\oids.h C:\Ali\Projects\DSTEST\UM\M6205\application\wbsoidclass.h C:\Ali\Projects\DSTEST\UM\M6205\application\dbparams.h C:\Ali\Projects\DSTEST\UM\M6205\application\gs2970.h C:\Ali\Projects\DSTEST\UM\M6205\application\vidinfo.h C:\Ali\Projects\DSTEST\UM\M6205\application\gs2962.h C:\Ali\Projects\DSTEST\UM\M6205\application\leds.h C:\Ali\Projects\DSTEST\UM\M6205\application\settings.h C:\Ali\Projects\DSTEST\UM\M6205\application\tasklist.h C:\Ali\Projects\DSTEST\UM\M6205\application\util.h C:\Ali\Projects\DSTEST\UM\M6205\application\dtsserial.h C:\Ali\Projects\DSTEST\UM\M6205\application\boardtype.h
main.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\main.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\main.c
ogpmisc.o: C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\checkarg.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogpdef.h
ogpmisc.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\ogpmisc.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\ogpmisc.c
portcli.o: C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\checkarg.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\hexio.h
portcli.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\portcli.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\portcli.c
settings.o: C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\iccv7avr2\include\stdlib.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\limits.h C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\application\settings.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\application\dboids.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\oids.h C:\Ali\Projects\DSTEST\UM\M6205\application\wbsoidclass.h C:\Ali\Projects\DSTEST\UM\M6205\application\bits.h C:\Ali\Projects\DSTEST\UM\M6205\application\wbseeadd.h C:\Ali\Projects\DSTEST\UM\M6205\application\dtsserial.h C:\Ali\Projects\DSTEST\UM\M6205\application\util.h C:\Ali\Projects\DSTEST\UM\M6205\application\boardtype.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\eeprom.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parman.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\param.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogpdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\menucomm.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parmenu.h
settings.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\settings.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\settings.c
sigstat.o: C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\iccv7avr2\include\stdlib.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\limits.h C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\application\sigstat.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\application\vidinfo.h C:\Ali\Projects\DSTEST\UM\M6205\application\dboids.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\oids.h C:\Ali\Projects\DSTEST\UM\M6205\application\wbsoidclass.h C:\Ali\Projects\DSTEST\UM\M6205\application\bits.h C:\Ali\Projects\DSTEST\UM\M6205\application\dtsserial.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parman.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\param.h
sigstat.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\sigstat.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\sigstat.c
tasklist.o: C:\Ali\Projects\DSTEST\UM\M6205\application\tasklist.h C:\Ali\Projects\DSTEST\UM\M6205\application\apptask.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\gearos.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\candrv.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogp.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogpdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\headroom.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\timers.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parman.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\param.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\statmon.h
tasklist.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\tasklist.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\tasklist.c
util.o: C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\Ali\Projects\DSTEST\UM\M6205\application\util.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\clock.h
util.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\util.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\util.c
version.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\product.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\iccv7avr2\include\macros.h
version.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\version.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\version.c
vidinfo.o: C:\iccv7avr2\include\string.h C:\iccv7avr2\include\_const.h C:\Ali\Projects\DSTEST\UM\M6205\application\vidinfo.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h
vidinfo.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\vidinfo.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\vidinfo.c
wbsutils.o: C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\application\wbsutils.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\application\vidinfo.h C:\Ali\Projects\DSTEST\UM\M6205\application\apptask.h C:\Ali\Projects\DSTEST\UM\M6205\application\altera.h C:\Ali\Projects\DSTEST\UM\M6205\application\bits.h C:\Ali\Projects\DSTEST\UM\M6205\application\altspi.h C:\Ali\Projects\DSTEST\UM\M6205\application\cli.h C:\Ali\Projects\DSTEST\UM\M6205\application\cs8416.h C:\Ali\Projects\DSTEST\UM\M6205\application\dbmenus.h C:\Ali\Projects\DSTEST\UM\M6205\application\dboids.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\oids.h C:\Ali\Projects\DSTEST\UM\M6205\application\wbsoidclass.h C:\Ali\Projects\DSTEST\UM\M6205\application\dbparams.h C:\Ali\Projects\DSTEST\UM\M6205\application\gspi.h C:\Ali\Projects\DSTEST\UM\M6205\application\gs2962.h C:\Ali\Projects\DSTEST\UM\M6205\application\gs2970.h C:\Ali\Projects\DSTEST\UM\M6205\application\leds.h C:\Ali\Projects\DSTEST\UM\M6205\application\portcli.h C:\Ali\Projects\DSTEST\UM\M6205\application\settings.h C:\Ali\Projects\DSTEST\UM\M6205\application\sigstat.h C:\Ali\Projects\DSTEST\UM\M6205\application\tasklist.h C:\Ali\Projects\DSTEST\UM\M6205\application\util.h C:\Ali\Projects\DSTEST\UM\M6205\application\boardtype.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\upgrade.h
wbsutils.o:	C:\Ali\Projects\DSTEST\UM\M6205\application\wbsutils.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\application\wbsutils.c
cansetup.o: C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\adclib.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\candrv.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogp.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogpdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\rxmsgproc.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\upgrade.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\cansetup.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parcomm.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\param.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\menucomm.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parmenu.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\snmpmap.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\extobjcomm.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\extobj.h
cansetup.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\cansetup.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\cansetup.c
extobjcomm.o: C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\extobjcomm.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\extobj.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogp.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogpdef.h
extobjcomm.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\extobjcomm.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\extobjcomm.c
menucomm.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogp.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogpdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\menucomm.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parmenu.h
menucomm.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\menucomm.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\menucomm.c
parcomm.o: C:\iccv7avr2\include\string.h C:\iccv7avr2\include\_const.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogp.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogpdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parcomm.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\param.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parman.h
parcomm.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parcomm.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parcomm.c
parman.o: C:\iccv7avr2\include\stdlib.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\limits.h C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogp.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogpdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\crc16.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\eeprom.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\errlog.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\oids.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\paramdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parman.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\param.h
parman.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parman.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parman.c
snmpmap.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogp.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogpdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\product.h C:\iccv7avr2\include\macros.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\snmpmap.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parmenu.h
snmpmap.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\snmpmap.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\snmpmap.c
statmon.o: C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parman.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\param.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\statmon.h
statmon.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\statmon.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\statmon.c
stdparam.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\adclib.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\board.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parmenu.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\headroom.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\product.h C:\iccv7avr2\include\macros.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\stackchk.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\errlog.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intparam.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intconst.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\param.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intrange.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intchoice.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\stringparam.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\stringconst.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\paramdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\oids.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parman.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\stdparam.h
stdparam.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\stdparam.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\stdparam.c
alarmtable.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\alarmtable.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intconst.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\paramdef.h
alarmtable.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\alarmtable.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\alarmtable.c
extobj.o: C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\extobj.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h
extobj.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\extobj.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\extobj.c
intarray.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intarray.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intconst.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\param.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\paramdef.h
intarray.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intarray.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intarray.c
intchoice.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intchoice.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intconst.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\paramdef.h
intchoice.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intchoice.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intchoice.c
intconstobj.o: C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intconstobj.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\extobj.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intconst.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\paramdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h
intconstobj.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intconstobj.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intconstobj.c
intparam.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intparam.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intconst.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\param.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\paramdef.h
intparam.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intparam.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intparam.c
intrange.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intrange.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intconst.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\paramdef.h
intrange.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intrange.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intrange.c
stringparam.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\stringparam.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\stringconst.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\param.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\paramdef.h
stringparam.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\stringparam.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\stringparam.c
stringarray.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\stringarray.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\stringconst.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\param.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\paramdef.h
stringarray.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\stringarray.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\stringarray.c
intrangestep.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intrangestep.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intconst.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\paramdef.h
intrangestep.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intrangestep.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\intrangestep.c
int32rangestep.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\int32rangestep.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\int32const.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\paramdef.h
int32rangestep.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\int32rangestep.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\int32rangestep.c
param.o: C:\iccv7avr2\include\string.h C:\iccv7avr2\include\_const.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\param.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\paramdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h
param.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\param.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\param.c
int32param.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\int32param.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\int32const.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\param.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\paramdef.h
int32param.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\int32param.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\params\int32param.c
adclib.o: C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\adclib.h
adclib.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\adclib.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\adclib.c
binio.o: C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h
binio.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.c
board.o: C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\board.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\framework\parmenu.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h
board.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\board.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\board.c
candrv.o: C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\candrv.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogp.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogpdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\clock.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\crc16.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\gearos.h
candrv.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\candrv.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\candrv.c
checkarg.o: C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\checkarg.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h
checkarg.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\checkarg.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\checkarg.c
clock.o: C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\clock.h
clock.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\clock.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\clock.c
command.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\command.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\strutil.h
command.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\command.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\command.c
crc16.o: C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\crc16.h
crc16.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\crc16.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\crc16.c
eeprom.o: C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\eeprom.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h
eeprom.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\eeprom.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\eeprom.c
errlog.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\stdlib.h C:\iccv7avr2\include\limits.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\errlog.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h
errlog.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\errlog.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\errlog.c
gearos.o: C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\clock.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\gearos.h
gearos.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\gearos.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\gearos.c
headroom.o: C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\clock.h C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\headroom.h
headroom.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\headroom.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\headroom.c
hexio.o: C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\hexio.h
hexio.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\hexio.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\hexio.c
ogp.o: C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogp.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogpdef.h
ogp.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogp.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogp.c
process.o: C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\eeprom.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\wdgavr.h C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h
process.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\process.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\process.c
product.o: C:\iccv7avr2\include\iocan128v.h C:\iccv7avr2\include\macros.h C:\iccv7avr2\include\ctype.h C:\iccv7avr2\include\string.h C:\iccv7avr2\include\_const.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\product.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h
product.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\product.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\product.c
putchar.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogp.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogpdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h
putchar.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\putchar.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\putchar.c
rxmsgproc.o: C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\rxmsgproc.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogp.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogpdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\command.h
rxmsgproc.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\rxmsgproc.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\rxmsgproc.c
stackchk.o: C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\stackchk.h
stackchk.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\stackchk.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\stackchk.c
strutil.o: C:\iccv7avr2\include\ctype.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\strutil.h C:\iccv7avr2\include\string.h C:\iccv7avr2\include\_const.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h
strutil.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\strutil.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\strutil.c
timers.o: C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\clock.h C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\gearos.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\timers.h
timers.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\timers.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\timers.c
upgrade.o: C:\iccv7avr2\include\macros.h C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\types.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\binio.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogp.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\ogpdef.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\product.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\process.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\as.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\common.h C:\iccv7avr2\include\ioCAN128v.h
upgrade.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\upgrade.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\upgrade.c
wdgavr.o: C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\macros.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\wdgavr.h
wdgavr.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\wdgavr.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\wdgavr.c
as.o: C:\iccv7avr2\include\macros.h C:\iccv7avr2\include\stdio.h C:\iccv7avr2\include\stdarg.h C:\iccv7avr2\include\_const.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\as.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\common.h C:\iccv7avr2\include\ioCAN128v.h C:\iccv7avr2\include\string.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\AT90CAN128Driver.h
as.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\as.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\as.c
AT90CAN128Driver.o: C:\iccv7avr2\include\ioCAN128v.h C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\AT90CAN128Driver.h C:\iccv7avr2\include\macros.h
AT90CAN128Driver.o:	C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\AT90CAN128Driver.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DSTEST\UM\M6205\zeuslib\common\AT90CAN128Driver.c
