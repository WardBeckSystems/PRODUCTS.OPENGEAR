#include <ioCAN128v.h>
#include <macros.h>

// system includes
#include <stdlib.h>
#include <stdio.h>
#include <string.h>

#include "helptext.h"
#include "boardtype.h" 

typedef const char* HelpText;

#ifdef DTS_UPMIX
/***** Help Texts for Upmix Menu */
/***** Start	  	  			 */

/** Help Text for DtsSelector Parameter */
HelpText helpDtsSelector[] = 
{
   "<p><b>Upmix Input Selector</b></p>",
   "<p>Selects the embedded audio pair to be upmixed</p>",
};
#define HELP_DTS_SELECTOR_ENTRIES    (sizeof(helpDtsSelector) / sizeof(HelpText))

/** Help Text for Output Mode Parameter - Part I */
HelpText helpOutputMode[] = 
{
   "<b>Output Mode:</b><br>",  //23
   "Selects the output mode:", //23
};   
#define HELP_OUTPUT_MODE_ENTRIES    (sizeof(helpOutputMode) / sizeof(HelpText))

/** Help Text for Output Mode Parameter - Part II */
HelpText helpOutputMode2[] =
{
   "<li>BYPASS : No processing", //26
   "<li>STEREO : Copy selected input", //32
   "<li>2.1 : (L/R)(-/LFE)", //22
   "<li>3.1 : (L/R)(C/LFE)", //22
   "<li>4.1 : (L/R)(-/LFE)(LS/RS)", //29
   "<li>5.1 : (L/R)(C/LFE)(LS/RS)", //29
   "<li>6.1 : (L/R)(C/LFE)(LS/RS)(-/RC)", //35
   "<li>7.1 : (L/R)(C/LFE)(LS/RS)(LR/RR)",//36
};
#define HELP_OUTPUT_MODE_ENTRIES_2    (sizeof(helpOutputMode2) / sizeof(HelpText))

/* Help Text for LFE Parameter */
HelpText helpLfeMode[] = 
{
   "<p><b>LFE Mode:</b></p>",
   "<p>Selects the low frequency channel mode:",
   "<ul><li>Normal : LFE is Present</li>",
   "<li>Mute : LFE is Mute</li></ul></p>",
};
#define HELP_LFE_MODE_ENTRIES    (sizeof(helpLfeMode) / sizeof(HelpText))

/** Help Text for Upmix Save Button */
HelpText helpDtsSave[] = 
{
   "<p><b>Save Upmix Settings:</b></p>",
   "<p>Saves the Following Parameters:",
   "<ul><li>Upmix Input Selector</li>",
   "<li>Output Mode</li>",
   "<li>LFE Mode</li></ul></p>",
};
#define HELP_DTS_SAVE_ENTRIES    (sizeof(helpDtsSave) / sizeof(HelpText))

/***** Help Texts for Upmix Menu */
/***** End	  	  			     */
#endif


/***** Help Texts for Audio Routing Menu */
/***** Start  	  			 	   		 */

/** Help Text for Audio Groups Enabled Parameter */
HelpText helpAudioGroups[] = 
{
   "<p><b>Audio Groups Enabled</b></p>",
   "<p>Determines the number of audio groups embedded in the output stream</p>",
};
#define HELP_AUDIO_GROUPS_ENTRIES    (sizeof(helpAudioGroups) / sizeof(HelpText))

/** Help Text for Save Button */
HelpText helpAudioSave[] = 
{
   "<p><b>Save Audio Routing Settings:</b></p>",
   "<p>Saves the Following Parameters:",
   "<ul><li>Audio Groups Enabled</li></ul><p>",
};
#define HELP_AUDIO_SAVE_ENTRIES    (sizeof(helpAudioSave) / sizeof(HelpText))

/***** Help Texts for Audio Routing Menu */
/***** End  	  			 	   		 */

/** Help Text for Dashboard Disabled Mode */
HelpText helpDashDisabled[] = 
{
   "<p>Dashboard is DISABLED!</p>",
   "<p>to enable the dashboard set dip-switch 8 to OFF and reboot the card</p>",
};
#define HELP_DASH_DESABLED_ENTRIES     (sizeof(helpDashDisabled) / sizeof(HelpText))

#ifdef DTS_MULTIMERGE
/***** Help Texts for Multimerge Menu */
/***** Start	  	  			      */

/* HElp Text for Input Source Parameter*/
HelpText helpMmInSource[] =
{
   "<p><b>Input Source (Mode):</b></p>", //34
   "<p>Selects Which AES Pair is Fed into the Card:", //47
   "<ul><li>AES1~AES3 (Auto) : Source is AES1(Upmix) or AES1,AES2,AES3(Downmix)</li>", //80
   "<li>AES4 (Upmix) : Source is AES4(Upmix)</li></ul></p>", //54
};
#define HELP_MM_IN_SOURCE_ENTRIES   (sizeof(helpMmInSource) / sizeof(HelpText))

/* Help Text for Output Mode Parameter */
HelpText helpMmOutputMode[] = 
{
   "<p><b>Output Mode:</b></p>",
   "<p>Selects If Multi-Merge Card Is Active or Not:",
   "<ul><li>In-Line : Multi-Merge Is Active</li>",
   "<li>Bypass : Multi-Merge Is Not Active</li></ul></p>",
};
#define HELP_MM_OUT_MODE_ENTRIES    (sizeof(helpMmOutputMode) / sizeof(HelpText))

/** Help Text for Upmix LFE Cutoff */
HelpText helpMmUmLfeCut[] = 
{
   "<p><b>Upmix LFE Cutoff (Hz):</b></p>",
   "<p>Controls the Cutoff Frequency of the Lowpass Filter for LFE Channel in Upmix</p>",
};
#define HELP_MM_UM_LFE_CUT 			 (sizeof(helpMmUmLfeCut) / sizeof(HelpText))

/** Help Text for Downmix LFE Cutoff */
HelpText helpMmDmLfeCut[] = 
{
   "<p><b>Downmix LFE Cutoff (Hz):</b></p>",
   "<p>Controls the Cutoff Frequency of the Lowpass Filter for LFE Channel in Downmix</p>",
};
#define HELP_MM_DM_LFE_CUT 			 (sizeof(helpMmDmLfeCut) / sizeof(HelpText))

/** Help Text for Multimerge Save Button */
HelpText helpDtsMmSave[] = 
{
   "<p><b>Save Multi-Merge Settings:</b></p>",
   "<p>Saves the Following Parameters:",
   "<ul><li>Input Source</li>",
   "<li>Output Mode</li>",
   "<li>Upmix LFE Cutoff</li>",
   "<li>Downmix LFE Cutoff</li></ul></p>",
};
#define HELP_DTS_MM_SAVE_ENTRIES    (sizeof(helpDtsMmSave) / sizeof(HelpText))
/***** Help Texts for Multimerge Menu */
/***** End	  	  			     	  */
#endif

/** returns the string for multimerge input source help */
#ifdef DTS_MULTIMERGE
char* getHelpMmInSource(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_MM_IN_SOURCE_ENTRIES; i++)
   {
      cstrcat(buffer, helpMmInSource[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for multimerge output mode help */
#ifdef DTS_MULTIMERGE
char* getHelpMmOutputMode(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_MM_OUT_MODE_ENTRIES; i++)
   {
      cstrcat(buffer, helpMmOutputMode[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for multimerge upmix lfe cutoff help */
#ifdef DTS_MULTIMERGE
char* getHelpMmUmLfeCut(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_MM_UM_LFE_CUT; i++)
   {
      cstrcat(buffer, helpMmUmLfeCut[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for multimerge downmix lfe cutoff help */
#ifdef DTS_MULTIMERGE
char* getHelpMmDmLfeCut(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_MM_DM_LFE_CUT; i++)
   {
      cstrcat(buffer, helpMmDmLfeCut[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for multimerge save button help */
#ifdef DTS_MULTIMERGE
char* getHelpDtsMmSave(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_DTS_MM_SAVE_ENTRIES; i++)
   {
      cstrcat(buffer, helpDtsMmSave[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for dts selector help */
#ifdef DTS_UPMIX
char* getHelpDtsSelector(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_DTS_SELECTOR_ENTRIES; i++)
   {
      cstrcat(buffer, helpDtsSelector[i]);
   }
   
   return buffer;
}
#endif


/** returns the string for dts output mode help - part I */
#ifdef DTS_UPMIX
char* getHelpOutputMode(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_OUTPUT_MODE_ENTRIES; i++)
   {
      cstrcat(buffer, helpOutputMode[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for dts output mode help - part II */
#ifdef DTS_UPMIX
char* getHelpOutputMode2(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_OUTPUT_MODE_ENTRIES_2; i++)
   {
      cstrcat(buffer, helpOutputMode2[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for dts lfe mode help */
#ifdef DTS_UPMIX
char* getHelpLfeMode(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_LFE_MODE_ENTRIES; i++)
   {
      cstrcat(buffer, helpLfeMode[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for dts save button help */
#ifdef DTS_UPMIX
char* getHelpDtsSave(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_DTS_SAVE_ENTRIES; i++)
   {
      cstrcat(buffer, helpDtsSave[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for audio groups enabled help */
char* getHelpAudioGroups(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_AUDIO_GROUPS_ENTRIES; i++)
   {
      cstrcat(buffer, helpAudioGroups[i]);
   }
   
   return buffer;
}

/** returns the string for audio routing save button */
char* getHelpAudioSave(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_AUDIO_SAVE_ENTRIES; i++)
   {
      cstrcat(buffer, helpAudioSave[i]);
   }
   
   return buffer;
}

/** returns the string for dasboard disabled mode */
char* getHelpDashDisabled(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_DASH_DESABLED_ENTRIES; i++)
   {
      cstrcat(buffer, helpDashDisabled[i]);
   }
   
   return buffer;
}

