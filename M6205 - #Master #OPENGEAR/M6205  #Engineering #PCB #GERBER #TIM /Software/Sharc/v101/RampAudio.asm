// -----------------------------------------------------------------------
// RAMPAUDIO.ASM
// -----------------------------------------------------------------------
#include "stddef.h"

.section/pm seg_pmco;

// ---------------------------------------------------------------------------
// 0:ROUTINE - float RampAudioCalc(float current, float target);
//               f0                   f4				f8
// ---------------------------------------------------------------------------
#define RAMP_TC 0.019999
.global _RampAudioCalc;
_RampAudioCalc:
    leaf_entry;
    
    // This version will ramp each floating-point gain toward the desired gain.
    // This may be called periodically from another routine (such as the timer interrupt),
    // but the RAMP_TC should be changed.

    
    f7 = RAMP_TC;              // F7 = Ramp time constant (alpha)
    	                       // F4 = current float    
    	                       // F8 = target float
   	f4=f4-f8;                          // F4 = (curr (f4)-target(f8))
   	f4=f4*f7;                          // F4 = (curr-target) * alpha
   	f0=f8+f4;                          // F0 = target + (curr-target) * alpha

    leaf_exit;
_RampAudioCalc.end:

