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

/** Help Text for DTS Set to Default Button Audio */
#ifdef COMP_ROUT
HelpText helpDtsSetDefaultAudio[] = 
{
   "<p><b>Go to Default/Custom:</b></p>", //35
   "<p>Switches between Default and Custom Settings for <i>DTS Audio In</i>:", //75
   "<ul><li>Default: Dts input channels are set to factory default choices</li>", //75
   "<li>Custom: Dts input channels are set to user choices</li></p>", //62
};
#define HELP_DTS_SET_DEFAULT_AUDIO_ENTRIES    (sizeof(helpDtsSetDefaultAudio) / sizeof(HelpText))
#endif   

/** Help Text for DTS Input Audio */
#ifdef COMP_ROUT
HelpText helpDtsInputAudio[] = 
{
   "<p><b>DTS Audio In:</b></p>",
   "<p>Selects 2 input audio channels to be upmixed, choices are:",
   "<ul><li>16 embedded input audio channels</li>", 
   "<li>4 external audio channels, SRC on/off</li></ul></p>",
//   "</ul></p>",
};
#define HELP_DTS_INPUT_AUDIO_ENTRIES    (sizeof(helpDtsInputAudio) / sizeof(HelpText))
#endif   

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
//   "<li>2.1 : (L/R)(-/LFE)", //22
//   "<li>3.1 : (L/R)(C/LFE)", //22
//   "<li>4.1 : (L/R)(-/LFE)(Ls/Rs)", //29
   "<li>5.1 : (L/R)(C/LFE)(Ls/Rs)", //29
//   "<li>6.1 : (L/R)(C/LFE)(Ls/Rs)(-/Cb)", //35
//   "<li>7.1 : (L/R)(C/LFE)(Ls/Rs)(Lb/Rb)",//36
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
#ifdef COMP_ROUT
   "<ul><li>DTS Audio In</li>",
#endif
#ifndef COMP_ROUT   
   "<ul><li>Upmix Input Selector</li>",
#endif   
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
   "<p><b>Save Audio Embedder Settings:</b></p>",
   "<p>Saves the Following Parameters:",
   "<ul><li>Audio Groups Enabled</li>",
#ifdef COMP_ROUT
   "<li>SDI Embedded Audio</li></ul><p>",
#endif   
};
#define HELP_AUDIO_SAVE_ENTRIES    (sizeof(helpAudioSave) / sizeof(HelpText))

/** Help Text for SDI Audio Embedder */
#ifdef COMP_ROUT
HelpText helpSdiAudioEmbedder[] = 
{
   "<p><b>SDI Embedded Audio:</b></p>", //33
   "<p>Selects 16 audio channels for output SDI stream, choices are:", //64
   "<ul>",
#ifndef M6205A
#ifdef DOLBY_DECODER
   "<li>8 processed audio channels from DOLBY card</li>", //55
#else
   "<li>8 processed audio channels from DTS card</li>", //53
#endif
#endif
   "<li>4 external audio channels, SRC on/off</li>", //46
   "<li>16 embedded input audio channels</li></ul>", //46
};
#define HELP_SDI_AUDIO_EMBEDDER_ENTRIES    (sizeof(helpSdiAudioEmbedder) / sizeof(HelpText))
#endif   

/** Help Text for External Audio Channels */
#ifdef COMP_ROUT
HelpText helpExternalAudio[] = 
{
   "Note: A copy of first 8 embedded AES Pairs(AES1~AES4) is available at the rear module BNC AES output ports (AES1~AES4) respectively</p>", //81
};
#define HELP_EXTERNAL_AUDIO_ENTRIES    (sizeof(helpExternalAudio) / sizeof(HelpText))
#endif   

/** Help Text for Set to Default Button Audio */
#ifdef COMP_ROUT
HelpText helpSetDefaultAudio[] = 
{
   "<p><b>Go to Default/Custom:</b></p>", //35
   "<p>Switches between Default and Custom Settings for <i>SDI Embedded Audio</i>:", //78
   "<ul><li>Default: Embedded channels are set to factory default choices</li>", //74
   "<li>Custom: Embedded channels are set to user choices</li></p>", //62
};
#define HELP_SET_DEFAULT_AUDIO_ENTRIES    (sizeof(helpSetDefaultAudio) / sizeof(HelpText))
#endif   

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
   "<ul><li>AES1~AES3 (5.1) : Source is AES1(Upmix) or AES1,AES2,AES3(Downmix)</li>", //80
   "<li>AES4 (2.0) : Source is AES4(Upmix)</li></ul></p>", //54
};
#define HELP_MM_IN_SOURCE_ENTRIES   (sizeof(helpMmInSource) / sizeof(HelpText))

/* Help Text for Output Mode Parameter */
HelpText helpMmOutputMode[] = 
{
   "<p><b>Output Mode:</b></p>",
   "<p>Selects If MultiMerge Card Is Active or Not:",
   "<ul><li>In-Line : MultiMerge Is Active</li>",
   "<li>Bypass : MultiMerge Is Not Active</li></ul></p>",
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
   "<p><b>Save MultiMerge Settings:</b></p>",
   "<p>Saves the Following Parameters:",
   "<ul><li>Input Source</li>",
   "<li>DTS Audio In</li>",
   "<li>Output Mode</li>",
   "<li>Upmix LFE Cutoff</li>",
   "<li>Downmix LFE Cutoff</li></ul></p>",
};
#define HELP_DTS_MM_SAVE_ENTRIES    (sizeof(helpDtsMmSave) / sizeof(HelpText))

/** Help Text for DTS Input Audio */
#ifdef COMP_ROUT
HelpText helpDtsInputAudio[] = 
{
   "<p><b>DTS Audio In:</b></p>",
   "<p>Selects 8 input audio channels to the DTS card, choices are:",
   "<ul><li>16 embedded input audio channels</li>", 
   "<li>4 external audio channels, SRC on/off</li></ul></p>",
//   "</ul></p>",
};
#define HELP_DTS_INPUT_AUDIO_ENTRIES    (sizeof(helpDtsInputAudio) / sizeof(HelpText))
#endif   

/** Help Text for DTS Set to Default Button Audio */
#ifdef COMP_ROUT
HelpText helpDtsSetDefaultAudio[] = 
{
   "<p><b>Go to Default/Custom:</b></p>", //35
   "<p>Switches between Default and Custom Settings for <i>DTS Audio In</i>:", //75
   "<ul><li>Default: Dts input channels are set to factory default choices</li>", //75
   "<li>Custom: Dts input channels are set to user choices</li></p>", //62
};
#define HELP_DTS_SET_DEFAULT_AUDIO_ENTRIES    (sizeof(helpDtsSetDefaultAudio) / sizeof(HelpText))
#endif   

/***** Help Texts for Multimerge Menu */
/***** End	  	  			     	  */
#endif

#ifdef DTS_NLC
/***** Help Texts for NLC Menu        */
/***** Start	  	  			      */

/** Help Text for DTS Input Audio */
#ifdef COMP_ROUT
HelpText helpDtsInputAudio[] = 
{
   "<p><b>DTS Audio In:</b></p>",
   "<p>Selects 8 input audio channels to the DTS card, choices are:",
   "<ul><li>16 embedded input audio channels</li>", 
   "<li>4 external audio channels, SRC on/off</li></ul><p>",
//   "</ul></p>",
};
#define HELP_DTS_INPUT_AUDIO_ENTRIES    (sizeof(helpDtsInputAudio) / sizeof(HelpText))
#endif   

/** Help Text for DTS Set to Default Button Audio */
#ifdef COMP_ROUT
HelpText helpDtsSetDefaultAudio[] = 
{
   "<p><b>Go to Default/Custom:</b></p>", //35
   "<p>Switches between Default and Custom Settings for <i>DTS Audio In</i>:", //75
   "<ul><li>Default: Dts input channels are set to factory default choices</li>", //75
   "<li>Custom: Dts input channels are set to user choices</li></p>", //62
};
#define HELP_DTS_SET_DEFAULT_AUDIO_ENTRIES    (sizeof(helpDtsSetDefaultAudio) / sizeof(HelpText))
#endif

/** Help Text for DTS NLC Output Mode */
HelpText helpNlcOutputMode[] = 
{
   "<p><b>Output Mode:</b></p>",
   "<p>Selects If NLC Card Is Active or Not:",
   "<ul><li>In-Line : NLC Is Active</li>",
   "<li>Bypass : NLC Is Not Active</li></ul></p>",
};
#define HELP_NLC_OUT_MODE_ENTRIES    (sizeof(helpNlcOutputMode) / sizeof(HelpText))

/** Help Text for DTS NLC Target Level */
HelpText helpNlcTargetLevel[] = 
{
   "<p><b>Target Loudness:</b></p>",
   "<p>Sets the Target Loudness Level of the Output</p>",
   "<p>Loudness Measurment Is ITU-R BS.1770 Compliant</p>", 
};
#define HELP_NLC_TARGET_LEVEL_ENTRIES    (sizeof(helpNlcTargetLevel) / sizeof(HelpText))

/** Help Text for DTS NLC Recommended Level */
HelpText helpNlcRecommendedLevel[] = 
{
   "<p><b>Recommended Loudness:</b></p>",
   "<p>Sets the Target Loudness to -24 LKFS</p>",
   "<p>Which is Recommended by ATSC (A/85)</p>", 
};
#define HELP_NLC_RECOMMENDED_LEVEL_ENTRIES    (sizeof(helpNlcRecommendedLevel) / sizeof(HelpText))

/** Help Text for DTS NLC Correction Ratio */
HelpText helpNlcCorrRatio[] = 
{
   "<p><b>Correction Ratio:</b></p>",
   "<p>Sets the amount of gain or attenuation that is applied</p>",
   "<p>for each 1dB difference between input and target level</p>",
};
#define HELP_NLC_CORR_RATIO_ENTRIES    (sizeof(helpNlcCorrRatio) / sizeof(HelpText))

/** Help Text for DTS NLC Upper Threshold */
HelpText helpNlcUpperThresh[] = 
{
   "<p><b>Upper Threshold:</b></p>",
   "<p>Sets the minimum required difference between input</p>", 
   "<p>and target level to start applying attenuation</p>",
};
#define HELP_NLC_UPPER_THRESH_ENTRIES    (sizeof(helpNlcUpperThresh) / sizeof(HelpText))

/** Help Text for DTS NLC Lower Threshold */
HelpText helpNlcLowerThresh[] = 
{
   "<p><b>Lower Threshold:</b></p>",
   "<p>Sets the minimum required difference between input</p>",
   "<p>and target level to start applying gain</p>",
};
#define HELP_NLC_LOWER_THRESH_ENTRIES    (sizeof(helpNlcLowerThresh) / sizeof(HelpText))

/** Help Text for DTS NLC Dead Band */
HelpText helpNlcDeadBand[] = 
{
   "<p><b>Dead Band:</b></p>",
   "<p>Sets a symetrical window around target level, any input</p>",
   "<p>that falls within that window is considered allowable</p>",
};
#define HELP_NLC_DEAD_BAND_ENTRIES    (sizeof(helpNlcDeadBand) / sizeof(HelpText))

/** Help Text for DTS NLC Noise Floor */
HelpText helpNlcNoiseFloor[] = 
{
   "<p><b>Noise Floor:</b></p>",
   "<p>Sets the level of noise, any input lower than this level</p>",
   "<p>is considered noise and will not be processed</p>",
};
#define HELP_NLC_NOISE_FLOOR_ENTRIES    (sizeof(helpNlcNoiseFloor) / sizeof(HelpText))

/** Help Text for DTS NLC Attack/Rise */
HelpText helpNlcAttackRise[] = 
{
   "<p><b>Attack/Rise:</b></p>",
   "<p>Contorols how fast the processor responds to any sharp</p>",
   "<p>increase in input level</p>",
};
#define HELP_NLC_ATTACK_RISE_ENTRIES    (sizeof(helpNlcAttackRise) / sizeof(HelpText))

/** Help Text for DTS NLC Release/Fall */
HelpText helpNlcReleaseFall[] = 
{
   "<p><b>Release/Fall:</b></p>",
   "<p>Contorols how fast the processor responds to any sharp</p>",
   "<p>decrease in input level</p>",
};
#define HELP_NLC_RELEASE_FALL_ENTRIES    (sizeof(helpNlcReleaseFall) / sizeof(HelpText))

/** Help Text for DTS NLC Frequency Shaping */
HelpText helpNlcFreqShaping[] = 
{
   "<p><b>Frequency Shaping:</b></p>",
   "<p>--</p>",
};
#define HELP_NLC_FREQ_SHAPING_ENTRIES    (sizeof(helpNlcFreqShaping) / sizeof(HelpText))

/** Help Text for DTS NLC Compressor Threshold */
HelpText helpNlcCompThresh[] = 
{
   "<p><b>Compressor Threshold:</b></p>",
   "<p>Sets the minimum required short term peak of the input</p>",
   "<p>above the target level to start applying compression</p>",
};
#define HELP_NLC_COMP_THRESH_ENTRIES    (sizeof(helpNlcCompThresh) / sizeof(HelpText))

/** Help Text for DTS NLC Compressor Ratio */
HelpText helpNlcCompRatio[] = 
{
   "<p><b>Compressor Ratio:</b></p>",
   "<p>Sets the amount of compression that is applied</p>",
   "<p>for each 1dB of short term peak above the threshold</p>",
};
#define HELP_NLC_COMP_RATIO_ENTRIES    (sizeof(helpNlcCompRatio) / sizeof(HelpText))

/** Help Text for DTS NLC Preset */
HelpText helpNlcPreset[] = 
{
   "<p><b>Preset:</b></p>", //21
   "<p>Selects different profiles to control the loudness:", //54
   "<ul><li>Light</li>", //41
//   "<ul>", //41
   "<li>Medium</li>", //38
   "<li>Aggressive</li>", //42
   "<li>User: selectable parameters</li></ul></p>", //45
//   "</ul></p>", //45
};
#define HELP_NLC_PRESET_ENTRIES    (sizeof(helpNlcPreset) / sizeof(HelpText))

/** Help Text for Nlc Preset Save Button */
HelpText helpNlcPresetSave[] = 
{
   "<p><b>Save NLC Preset:</b></p>",//30
   "<p>Saves current preset</p>", //27
//   "<p>If User preset is selected all the parameters are saved</p>", //62
};
#define HELP_NLC_PRESET_SAVE_ENTRIES    (sizeof(helpNlcPresetSave) / sizeof(HelpText))

/** Help Text for Nlc Settigns Save Button */
HelpText helpNlcSave[] = 
{
   "<p><b>Save NLC Settings:</b></p>",
   "<p>Saves the following parameters:",
   "<ul><li>DTS Audio In</li>",
   "<li>Output Mode</li>",
   "<li>Target Level</li></ul></p>",
};
#define HELP_NLC_SAVE_ENTRIES    (sizeof(helpNlcSave) / sizeof(HelpText))

/***** Help Texts for NLC Menu        */
/***** End	  	  			     	  */
#endif

#ifdef DOLBY_DECODER
/** Help Text for Dolby Input Audio */
#ifdef COMP_ROUT
HelpText helpDtsInputAudio[] = 
{
   "<p><b>DOLBY Audio In:</b></p>",
   "<p>Selects 2 input audio channels to be decoded, choices are:",
   "<ul><li>16 embedded input audio channels</li>", 
   "<li>4 external audio channels, SRC on/off</li></ul></p>",
//   "</ul></p>",
};
#define HELP_DTS_INPUT_AUDIO_ENTRIES    (sizeof(helpDtsInputAudio) / sizeof(HelpText))
#endif   

/** Help Text for Dolby Set to Default Button Audio */
#ifdef COMP_ROUT
HelpText helpDtsSetDefaultAudio[] = 
{
   "<p><b>Go to Default/Custom:</b></p>", //35
   "<p>Switches between Default and Custom Settings for <i>DOLBY Audio In</i>:", //74
   "<ul><li>Default: Dolby input channels are set to factory default choices</li>", //77
   "<li>Custom: Dolby input channels are set to user choices</li>", //61
};
#define HELP_DTS_SET_DEFAULT_AUDIO_ENTRIES    (sizeof(helpDtsSetDefaultAudio) / sizeof(HelpText))
#endif   

/** Help Text for Dolby Dialnorm */
HelpText helpDolbyDialnorm[] = 
{
   "<p><b>Dialnorm:</b></p>", //35
   "<p>Enables or Disables Dialnorm for DOLBY E</p>:",
};
#define HELP_DOLBY_DIALNORM_ENTRIES    (sizeof(helpDolbyDialnorm) / sizeof(HelpText))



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

/** returns the string for sdi audio embedder help */
#ifdef COMP_ROUT
char* getHelpSdiAudioEmbedder(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_SDI_AUDIO_EMBEDDER_ENTRIES; i++)
   {
      cstrcat(buffer, helpSdiAudioEmbedder[i]);
   }
   
   return buffer;
}
#endif

/** returns the string external audio help */
#ifdef COMP_ROUT
char* getHelpExternalAudio(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_EXTERNAL_AUDIO_ENTRIES; i++)
   {
      cstrcat(buffer, helpExternalAudio[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for set to default button help */
#ifdef COMP_ROUT
char* getHelpSetDefaultAudio(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_SET_DEFAULT_AUDIO_ENTRIES; i++)
   {
      cstrcat(buffer, helpSetDefaultAudio[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for set to default button help */
#ifndef M6205A
//#ifndef DOLBY_DECODER
#ifdef COMP_ROUT
char* getHelpDtsInputAudio(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_DTS_INPUT_AUDIO_ENTRIES; i++)
   {
      cstrcat(buffer, helpDtsInputAudio[i]);
   }
   
   return buffer;
}
//#endif
#endif
#endif

/** returns the string for DTS set to default button help */
#ifndef M6205A
//#ifndef DOLBY_DECODER
#ifdef COMP_ROUT
char* getHelpDtsSetDefaultAudio(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_DTS_SET_DEFAULT_AUDIO_ENTRIES; i++)
   {
      cstrcat(buffer, helpDtsSetDefaultAudio[i]);
   }
   
   return buffer;
}
//#endif
#endif
#endif

/** returns the string for nlc output mode help */
#ifdef DTS_NLC
char* getHelpNlcOutputMode(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_NLC_OUT_MODE_ENTRIES; i++)
   {
      cstrcat(buffer, helpNlcOutputMode[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for nlc target level help */
#ifdef DTS_NLC
char* getHelpNlcTargetLevel(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_NLC_TARGET_LEVEL_ENTRIES; i++)
   {
      cstrcat(buffer, helpNlcTargetLevel[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for nlc recommended level help */
#ifdef DTS_NLC
char* getHelpNlcRecommendedLevel(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_NLC_RECOMMENDED_LEVEL_ENTRIES; i++)
   {
      cstrcat(buffer, helpNlcRecommendedLevel[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for nlc correction ratio help */
#ifdef DTS_NLC
char* getHelpNlcCorrRatio(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_NLC_CORR_RATIO_ENTRIES; i++)
   {
      cstrcat(buffer, helpNlcCorrRatio[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for nlc upper threshold help */
#ifdef DTS_NLC
char* getHelpNlcUpperThresh(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_NLC_UPPER_THRESH_ENTRIES; i++)
   {
      cstrcat(buffer, helpNlcUpperThresh[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for nlc lower threshold help */
#ifdef DTS_NLC
char* getHelpNlcLowerThresh(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_NLC_LOWER_THRESH_ENTRIES; i++)
   {
      cstrcat(buffer, helpNlcLowerThresh[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for nlc dead band help */
#ifdef DTS_NLC
char* getHelpNlcDeadBand(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_NLC_DEAD_BAND_ENTRIES; i++)
   {
      cstrcat(buffer, helpNlcDeadBand[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for nlc noise floor help */
#ifdef DTS_NLC
char* getHelpNlcNoiseFloor(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_NLC_NOISE_FLOOR_ENTRIES; i++)
   {
      cstrcat(buffer, helpNlcNoiseFloor[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for nlc attack rise help */
#ifdef DTS_NLC
char* getHelpNlcAttackRise(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_NLC_ATTACK_RISE_ENTRIES; i++)
   {
      cstrcat(buffer, helpNlcAttackRise[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for nlc release fall help */
#ifdef DTS_NLC
char* getHelpNlcReleaseFall(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_NLC_RELEASE_FALL_ENTRIES; i++)
   {
      cstrcat(buffer, helpNlcReleaseFall[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for nlc compressor threshold help */
#ifdef DTS_NLC
char* getHelpNlcCompThresh(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_NLC_COMP_THRESH_ENTRIES; i++)
   {
      cstrcat(buffer, helpNlcCompThresh[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for nlc compressor ratio help */
#ifdef DTS_NLC
char* getHelpNlcCompRatio(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_NLC_COMP_RATIO_ENTRIES; i++)
   {
      cstrcat(buffer, helpNlcCompRatio[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for nlc preset ratio help */
#ifdef DTS_NLC
char* getHelpNlcPreset(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_NLC_PRESET_ENTRIES; i++)
   {
      cstrcat(buffer, helpNlcPreset[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for nlc preset save help */
#ifdef DTS_NLC
char* getHelpNlcPresetSave(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_NLC_PRESET_SAVE_ENTRIES; i++)
   {
      cstrcat(buffer, helpNlcPresetSave[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for nlc settings save help */
#ifdef DTS_NLC
char* getHelpNlcSave(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_NLC_SAVE_ENTRIES; i++)
   {
      cstrcat(buffer, helpNlcSave[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for nlc frequency shaping help */
#ifdef DTS_NLC
char* getHelpNlcFreqShaping(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_NLC_FREQ_SHAPING_ENTRIES; i++)
   {
      cstrcat(buffer, helpNlcFreqShaping[i]);
   }
   
   return buffer;
}
#endif

/** returns the string for dialnorm help */
#ifdef DOLBY_DECODER
char* getHelpDolbyDialnorm(char* buffer)
{
   unsigned char i;
   cstrcpy(buffer, "");
   
   for (i = 0; i < HELP_DOLBY_DIALNORM_ENTRIES; i++)
   {
      cstrcat(buffer, helpDolbyDialnorm[i]);
   }
   
   return buffer;
}
#endif


