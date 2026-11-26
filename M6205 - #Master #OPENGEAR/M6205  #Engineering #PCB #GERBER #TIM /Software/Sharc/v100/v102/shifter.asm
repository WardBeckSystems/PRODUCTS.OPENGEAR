
//#include "shifter.h"
//#include "asm_sprt.h"
#include "stddef.h"
//#include "math.h"
#include "sysdef.h"
//.extern _mux_sel;
.section/pm seg_pmco;
.extern _test4;
// ---------------------------------------------------------------------------
// 0:ROUTINE - void shifter (sfift count , shift data1 , shift data2);
//               r0                 R4			r8			r12
//

// ---------------------------------------------------------------------------
#define LN0_I0          1
#define LN0_R14         2
#define LN0_LOCALS      2
.global _shifter;
_shifter:
    leaf_entry;
    alter(-LN0_LOCALS);
    pushi(i0,LN0_I0);
    pushr(r14,LN0_R14);
    
	ustat3=0;
	r1=r4-1;
	r0=r8;//shift data1
	r2=r12;//shift data2
	//shift count=r4
lcntr=r4,do shifter1 until lce;
		bit clr FLAGS FLG1|FLG2|FLG3;//assume 0 data and clock=0
		btst r0 by r1;
		if  sz  jump(pc,2);	
		bit set FLAGS FLG1;	//data=1 
		
	
		btst r2 by r1;
		if  sz  jump(pc,2);	
		bit set FLAGS FLG2;	//data=2 
		nop;nop;nop;
		bit set FLAGS FLG3;	//clock=1
		nop;nop;nop;
		nop;nop;nop;
		
		
		bit tst FLAGS FLG13;
		if  tf jump(pc,2);
		bit set ustat3 4096;	//data=1 
		
		bit tst FLAGS FLG14;
		if tf jump(pc,2);
		bit set ustat3 8388608*2;	//data=1 
	
		r3=ustat3;
		r3=lshift r3 by -1;
		ustat3=r3;
shifter1:	r1=r1-1;	//increment pointer
	
	r0=r3;        

    popr(r14,LN0_R14);        
    popi(i0,LN0_I0);    
    alter(LN0_LOCALS);
    leaf_exit;
_shifter.end:
