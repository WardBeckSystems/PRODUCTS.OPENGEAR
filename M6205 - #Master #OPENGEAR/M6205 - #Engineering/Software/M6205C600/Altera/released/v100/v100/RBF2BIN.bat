@ECHO OFF
:: Check command line arguments
IF "%1" == "/f" GOTO READFILE
IF "%1" == "help" GOTO SYNTAX
IF "%1" == "" 	GOTO SYNTAX
IF "%2" == ""	GOTO SYNTAX
IF "%3" == ""	GOTO SYNTAX
IF "%4" == ""	GOTO SYNTAX
IF "%5" == ""	GOTO SYNTAX

::quartus_cpf -c -m PS %1 out.rbf 	
::bin2hex %1 out.hex
zeuspack /s bin /i %1 /o %3 /t 1 /v %2 /b normal /c %5 /p %4
GOTO :END


:READFILE
SET FILENAME=%2 
@ECHO %2
FOR /F "eol=# tokens=2,4,6,8,10 delims= " %i IN (ztcpack.txt) 
do @(quartus_cpf -c -m PS %i out.rbf bin2hex out.rbf out.hex zeuspack /i out.hex /o %k /t 1 /v %j /b normal /c %m /p %l)	
GOTO :END

:SYNTAX
ECHO Written by Tim Clarke
ECHO 22 October 2009
ECHO.
ECHO SOF2BIN.BAT Version 1.00 for Windows XP
ECHO.
ECHO Converts Quartus Compiled RBF files to Dashboard compatible bin files
ECHO.
ECHO Usage:   SOF2BIN [sof filename][version number] [filename] [product name] [compatibility]
ECHO Example: SOF2BIN D6201a.rbf 1.04 D6202A_fpga_v1_04.bin D6202A 0.0.255.255
ECHO.
ECHO Notes:   uses quartus convert programming files.
ECHO          uses BIN2HEX application to convert a quartus rbf file to a hex file.
ECHO          uses ZEUSPACK to convert a hex file to dashboard compatible bin.
ECHO          please ensure BIN2HEX, ZEUSPACK and Quartus are 
ECHO          located in your environment path.
ECHO.
ECHO Outstanding issues: unable to read a sof2bin settings file.
GOTO :END


:END