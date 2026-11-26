	.module logtask.c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\TIMCLA~1\Desktop\temp\M6205\application\logtask.c
	.dbfunc e LogTask _LogTask fV
	.even
_LogTask::
	.dbline -1
	.dbline 9
; #include "logtask.h"
; #include "settings.h"
; #include "framework/logman.h"
; 
; /**
;  * main logging task
;  */
; void LogTask(void)
; {
	.dbline 13
;    //unsigned int t = getTickCount();
; 
;    //cprintf("LogTask Int , %.5u\n", t);
;    if (getCurrentAdd())
	xcall _getCurrentAdd
	tst R16
	breq L2
X0:
	.dbline 14
;    {  
	.dbline 16
; 	  //readNlcLoggingValues();
;       sendLoggingResponse();
	xcall _sendLoggingResponse
	.dbline 17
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
