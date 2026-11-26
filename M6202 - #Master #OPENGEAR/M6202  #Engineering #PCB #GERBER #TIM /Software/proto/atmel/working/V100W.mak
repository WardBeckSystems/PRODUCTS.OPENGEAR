CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.07" -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -ucrtatmega.o -bfunc_lit:0x94.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:16 -beeprom:0.4096 -fihx_coff -S2
FILES = v100w.o M6202A.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lcatmega
v100w.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6202\Software\atmel\working\common.h H:\OPENGE~1\M62XX\M6202\Software\atmel\working\M62xx.h
v100w.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\working\v100w.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\working\v100w.c
M6202A.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h H:\OPENGE~1\M62XX\M6202\Software\atmel\working\common.h H:\OPENGE~1\M62XX\M6202\Software\atmel\working\M62xx.h
M6202A.o:	H:\OPENGE~1\M62XX\M6202\Software\atmel\working\M6202A.c
	$(CC) -c $(CFLAGS) H:\OPENGE~1\M62XX\M6202\Software\atmel\working\M6202A.c
