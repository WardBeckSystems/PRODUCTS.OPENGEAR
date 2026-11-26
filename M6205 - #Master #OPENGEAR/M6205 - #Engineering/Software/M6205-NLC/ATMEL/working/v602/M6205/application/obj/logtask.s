	.module logtask.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\logtask.c
	.dbfunc e LogTask _LogTask fV
	.even
_LogTask::
	.dbline -1
	.dbline 15
; #include <stdio.h>
; 
; #include "logtask.h"
; #include "settings.h"
; #include "apptask.h"
; #include "boardtype.h"
; 
; #include "framework/logman.h"
; 
; /**
;  * main logging task
;  */
; #ifdef NLC_LOG
; void LogTask(void)
; {
	.dbline 26
;    //unsigned int t = getTickCount();
; //   float tempfloat = 0;
;    
; /*   if (isDtsInitialized())
;    {   
;       //readNlcLoggingValues();
; 	  //tempfloat = getNlcAuxOutTruePeak();
;       //cprintf("aux out true peak = %f\n", tempfloat);
;    }*/	  
;    //cprintf("LogTask Int , %.5u\n", t);
;    if (getCurrentAdd())
	xcall _getCurrentAdd
	tst R16
	breq L2
X0:
	.dbline 27
;    {  
	.dbline 29
; 	  //readNlcLoggingValues();
;       sendLoggingResponse();
	xcall _sendLoggingResponse
	.dbline 30
;    }
L2:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
;    //waitMillisAli(100);
;    
;    //t = getTickCount();
;    //cprintf("LogTask Out , %.5u\n", t);	  
; }
; #endif
