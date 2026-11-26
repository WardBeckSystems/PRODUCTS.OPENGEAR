#include "logtask.h"
#include "settings.h"
#include "framework/logman.h"

/**
 * main logging task
 */
void LogTask(void)
{
   //unsigned int t = getTickCount();

   //cprintf("LogTask Int , %.5u\n", t);
   if (getCurrentAdd())
   {  
	  //readNlcLoggingValues();
      sendLoggingResponse();
   }
   //waitMillisAli(100);
   
   //t = getTickCount();
   //cprintf("LogTask Out , %.5u\n", t);	  
}
