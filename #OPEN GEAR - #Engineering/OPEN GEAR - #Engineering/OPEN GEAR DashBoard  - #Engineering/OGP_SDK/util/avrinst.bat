@echo off

rem Filename: avrinst.bat
rem Project: OGP-SDK-AVR openGear AVR Software Development Kit for the Bootloader
rem                                                                          
rem Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
rem                                                                          
rem This file is distributed under the terms of the License Agreement made   
rem between Ross Video Limited and you, as licensee, (the "License"). Use of 
rem this file by you constitutes your agreement to be bound by the License.  
rem If you do not intend to be bound by the License, then you must immediately
rem cease to use this file and delete all copies of it from your system and/or
rem equipment. In the event of any conflict or inconsistency between the      
rem License and the statements made herein, the provisions of the License shall
rem govern.                                                                  
rem                                                                          
rem This file is owned and controlled by and the property of Ross Video Ltd. 
rem and may be reproduced by you solely for design, simulation, implementation
rem and creation of design files limited to openGear devices or technologies. 
rem Any unauthorized use, including use with non-openGear devices or          
rem technologies is expressly prohibited and immediately terminates your     
rem license. You are prohibited from reverse engineering this file and from  
rem modifying it in any way without the express prior written consent of     
rem Ross Video Ltd, which may be withheld for any reason. Any reproduction by
rem you of this file must acknowledge in writing that it is the property of  
rem Ross Video Ltd and used under license.                                   
rem                                                                          
rem This file is provided without any express or implied warranties, including,
rem but not limited to, the implied warranties of merchantability and fitness
rem for a particular purpose. It is not intended for use in life support     
rem appliances, devices, or systems. Use in such applications is expressly   
rem prohibited.                                                              
rem                                                                          
rem Ross Video Inc. makes no guarantee or representations regarding the use  
rem of, or the results of the use of, the software and documentation in terms 
rem of correctness, accuracy, reliability, currency, or otherwise; and you   
rem rely on the software, documentation and results solely at your own risk. 
rem                                                                          
rem "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
rem                                                                          
rem $Revision: 1.1 $ $Date: 2009/05/14 20:34:44 $                            
rem                                                                          
rem Description:
rem      configure Zeus AVR processors and load the bootloader code

echo avrsetup - Copyright (c) 2009 Ross Video Ltd.
echo This batch file sets up the Atmel AT90CAN128 micro for Zeus
echo .

rem check that all argumanets have been specified
if .%5. == .. goto MISSINGARGS

rem Set these values to be used by the script below
set PORT=%1
set HEXFILE=%2
set HW_TAG=%3
set SW_TAG=%4
set SN_TAG=%5

set FUSE=C8CF
set XFUSE=F5
set LOCK=CC

set HWTAG_LOC=0x1DF20
set SNTAG_LOC=0x1DF30
set SWTAG_LOC=0x1DF40
set TAGFILE=avrtag.tmp

rem check that the hex file exists
if not exist %HEXFILE% goto FILENOTFOUND

rem make sure the tmp file is writable
attrib -r %TAGFILE%

echo Set the ISP Frequency to 57600
echo .
stk500 -c%PORT% -I57600
if ERRORLEVEL 1 goto ERRORFOUND

echo Read back the signature byte
echo .
stk500 -c%PORT% -dAT90CAN128 -s
if ERRORLEVEL 1 goto ERRORFOUND

echo Set and verify the fuse bytes (%fuse%) and the extended fuse byte (%xfuse%)
echo .
stk500 -c%PORT% -dAT90CAN128 -f%FUSE% -E%XFUSE% -F%FUSE% -G%XFUSE%
if ERRORLEVEL 1 goto ERRORFOUND

echo Erase device and upload the bootloader software %HEXFILE%
echo .
stk500 -c%PORT% -dAT90CAN128 -e -pf -if%HEXFILE%
if ERRORLEVEL 1 goto ERRORFOUND

echo Write the hardware tag
echo .
zeustag %HWTAG_LOC% %HW_TAG% >%TAGFILE%
if ERRORLEVEL 1 goto ERRORFOUND

stk500 -c%PORT% -dAT90CAN128 -pf -if%TAGFILE%
if ERRORLEVEL 1 goto ERRORFOUND

echo Write the serial number tag
echo .
zeustag %SNTAG_LOC% %SN_TAG% >%TAGFILE%
if ERRORLEVEL 1 goto ERRORFOUND

stk500 -c%PORT% -dAT90CAN128 -pf -if%TAGFILE%
if ERRORLEVEL 1 goto ERRORFOUND

echo Write the software tag
echo .
zeustag %SWTAG_LOC% %SW_TAG% >%TAGFILE%
if ERRORLEVEL 1 goto ERRORFOUND

stk500 -c%PORT% -dAT90CAN128 -pf -if%TAGFILE%
if ERRORLEVEL 1 goto ERRORFOUND

echo Set and verify the lock bits (%LOCK%)
echo .
stk500 -c%PORT% -dAT90CAN128 -l%LOCK% -L%LOCK%
if ERRORLEVEL 1 goto ERRORFOUND

echo AVR setup complete.

goto END

:MISSINGARGS
echo .
echo Missing arguments.  Command syntax is:
echo %0 comport hexfile hardwareCode softwareCode serialNumber
echo where comport is the port to connect on
echo       hexfile is the name of the boot loader hex file
echo       hardwareCode is the hardware board type (e.g. 8220-001)
echo       softwareCode is the software product to enable (e.g. UDC-8225)
echo       serialNumber is the serial number of this card
set ERRORLEVEL=1
goto END

:FILENOTFOUND
echo .
echo Boot loader hex file not found: %2
set ERRORLEVEL=1
goto END

:ERRORFOUND
echo Installation failed - see error messages above
goto END

:END
echo exit %ERRORLEVEL%
rem To return the errorlevel to a calling script, uncomment the next line
rem exit %ERRORLEVEL%
