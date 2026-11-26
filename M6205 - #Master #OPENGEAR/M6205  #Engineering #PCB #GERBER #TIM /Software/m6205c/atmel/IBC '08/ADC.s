	.module ADC.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\IBC'08~1\ADC.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\IBC'08~1\ADC.c
_ad_result::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\IBC'08~1\ADC.c
	.dbsym e ad_result _ad_result i
_ad_flag::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\IBC'08~1\ADC.c
	.dbsym e ad_flag _ad_flag c
_ad_counter::
	.blkb 2
	.area idata
	.word 1000
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\IBC'08~1\ADC.c
	.dbsym e ad_counter _ad_counter i
_counter::
	.blkb 1
	.area idata
	.byte 100
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\IBC'08~1\ADC.c
	.dbsym e counter _counter c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\IBC'08~1\ADC.c
	.dbfunc e adc_init _adc_init fV
	.even
_adc_init::
	.dbline -1
	.dbline 30
; // ADC.C
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CANmsg.h"
; #include "ADC.h"
; 
; unsigned int ad_result = 0;
; unsigned char ad_flag = READ;
; unsigned int ad_counter = AD_CONVERTER_CONSTANT;
; unsigned char counter = COUNTER_CONSTANT;
; unsigned char ad_result_upper, ad_result_lower;
; 
; /* AD CONVERTER */
; 
; void AD_CONVERTER_RESULT(void);
; unsigned char ADDRESS_TABLE(unsigned int raw_data);
; void adc_init(void);
; void AD_CONVERTER_SETUP(void);
; 
; 
; /**************************************************************/
; //ADC initialize
; // Conversion time: 104uS
; void adc_init(void)
; {
	.dbline 31
;  ADCSRA = 0x00; //disable adc
	clr R2
	sts 122,R2
	.dbline 32
;  ADMUX = 0x00; //select adc input 0
	sts 124,R2
	.dbline 33
;  ACSR  = 0x80;
	ldi R24,128
	out 0x30,R24
	.dbline 34
;  ADCSRA = 0xC6;
	ldi R24,198
	sts 122,R24
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e AD_CONVERTER_RESULT _AD_CONVERTER_RESULT fV
	.even
_AD_CONVERTER_RESULT::
	.dbline -1
	.dbline 50
; }
; /*//ADC initialize
; // Conversion time: 52uS
; void adc_init(void)
; {
;  ADCSRA = 0x00; //disable adc
;  ADMUX = 0x00; //select adc input 0
;  ACSR  = 0x80;
;  ADCSRA = 0xE5;
; }*/
; 
; /*****************************************************/
; //   A-to-D CONVERTER SUBROUTINES
; /*****************************************************/
; void AD_CONVERTER_RESULT(void)
; {
	.dbline 53
;  //unsigned char ad_result_upper, ad_result_lower;
;  
;  if ((ADCSRA & BIT6) == 0){	   // IS CONVERSION IS COMPLETE
	lds R2,122
	sbrc R2,6
	rjmp L6
X0:
	.dbline 53
	.dbline 54
;  	ad_result_lower = ADCL;
	lds R2,120
	sts _ad_result_lower,R2
	.dbline 55
; 	ad_result_upper = ADCH;
	lds R2,121
	sts _ad_result_upper,R2
	.dbline 57
; 	
; 	ad_result = ad_result_upper;
	clr R3
	sts _ad_result+1,R3
	sts _ad_result,R2
	.dbline 58
; 	ad_result = ad_result << 8;
	lds R2,_ad_result
	lds R3,_ad_result+1
	mov R3,R2
	clr R2
	sts _ad_result+1,R3
	sts _ad_result,R2
	.dbline 59
; 	ad_result = ad_result | ad_result_lower;
	lds R2,_ad_result_lower
	clr R3
	lds R4,_ad_result
	lds R5,_ad_result+1
	or R4,R2
	or R5,R3
	sts _ad_result+1,R5
	sts _ad_result,R4
	.dbline 60
; 	ad_flag = WAIT;
	clr R2
	sts _ad_flag,R2
	.dbline 61
; 	counter--;
	lds R24,_counter
	subi R24,1
	sts _counter,R24
	.dbline 62
; 	}
	xjmp L7
L6:
	.dbline 64
;  else
;  	NOP();
	nop
L7:
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e AD_CONVERTER_SETUP _AD_CONVERTER_SETUP fV
	.even
_AD_CONVERTER_SETUP::
	.dbline -1
	.dbline 69
; 	
; }
; /*****************************************************/
; void AD_CONVERTER_SETUP(void)
; {
	.dbline 70
;  if (ad_flag == READ){
	lds R24,_ad_flag
	cpi R24,1
	brne L9
X1:
	.dbline 70
	.dbline 71
;  	AD_CONVERTER_RESULT();
	xcall _AD_CONVERTER_RESULT
	.dbline 72
; 	}
	xjmp L10
L9:
	.dbline 73
;  else if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L11
X2:
	.dbline 73
	.dbline 78
; // 	if (ad_counter != 0){
; //	   ad_counter--;
; //	   }
; //	else{
; 	wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 79
; 	wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 80
; 	   ad_flag = RESET;
	ldi R24,2
	sts _ad_flag,R24
	.dbline 81
; 	   ad_counter = AD_CONVERTER_CONSTANT;
	ldi R24,1000
	ldi R25,3
	sts _ad_counter+1,R25
	sts _ad_counter,R24
	.dbline 83
; //	   }
; 	}
	xjmp L12
L11:
	.dbline 84
;  else if (ad_flag == RESET){
	lds R24,_ad_flag
	cpi R24,2
	brne L13
X3:
	.dbline 84
	.dbline 89
;  	//ADCSRA = 0x00; 	 //disable adc
;  	//ADMUX = 0x00; 	 //select adc input 0
;  	//ACSR  = 0x80;
;  	//ADCSRA = 0xC6;
; 	ADCSRA |= BIT6;
	lds R24,122
	ori R24,64
	sts 122,R24
	.dbline 90
; 	ad_flag = READ;
	ldi R24,1
	sts _ad_flag,R24
	.dbline 91
; 	}
	xjmp L14
L13:
	.dbline 92
;  else{
	.dbline 93
;  	  ad_flag = WAIT;
	clr R2
	sts _ad_flag,R2
	.dbline 94
; 	  }
L14:
L12:
L10:
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ADDRESS_TABLE _ADDRESS_TABLE fc
;         result -> R20
;       raw_data -> R16,R17
	.even
_ADDRESS_TABLE::
	st -y,R20
	.dbline -1
	.dbline 101
; }
; /*****************************************************/
; // COMMON SUBROUTINES
; /*****************************************************/
; #ifndef MF6220
; unsigned char ADDRESS_TABLE(unsigned int raw_data)
; {
	.dbline 102
;  unsigned char result = 0;
	clr R20
	.dbline 105
;  
;  //if ((raw_data > 1012) && (raw_data <= 1023)){
;  if ((raw_data > 1010) && (raw_data <= 1023)){
	ldi R24,1010
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L16
X4:
	ldi R24,255
	cp R24,R16
	cpc R25,R17
	brlo L16
X5:
	.dbline 105
	.dbline 106
;  	result = 1;
	ldi R20,1
	.dbline 107
; 	}
	xjmp L17
L16:
	.dbline 109
;  //else if ((raw_data > 975) && (raw_data <= 1012)){
;  else if ((raw_data > 975) && (raw_data <= 1009)){
	ldi R24,975
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L18
X6:
	ldi R24,241
	cp R24,R16
	cpc R25,R17
	brlo L18
X7:
	.dbline 109
	.dbline 110
;  	result = 2;
	ldi R20,2
	.dbline 111
; 	}
	xjmp L19
L18:
	.dbline 112
;  else if ((raw_data > 943) && (raw_data <= 975)){
	ldi R24,943
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L20
X8:
	ldi R24,207
	cp R24,R16
	cpc R25,R17
	brlo L20
X9:
	.dbline 112
	.dbline 113
;  	result = 3;
	ldi R20,3
	.dbline 114
; 	}
	xjmp L21
L20:
	.dbline 115
;  else if ((raw_data > 911) && (raw_data <= 943)){
	ldi R24,911
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L22
X10:
	ldi R24,175
	cp R24,R16
	cpc R25,R17
	brlo L22
X11:
	.dbline 115
	.dbline 116
;  	result = 4;
	ldi R20,4
	.dbline 117
; 	}
	xjmp L23
L22:
	.dbline 118
;  else if ((raw_data > 879) && (raw_data <= 911)){
	ldi R24,879
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L24
X12:
	ldi R24,143
	cp R24,R16
	cpc R25,R17
	brlo L24
X13:
	.dbline 118
	.dbline 119
;  	result = 5;
	ldi R20,5
	.dbline 120
; 	}
	xjmp L25
L24:
	.dbline 121
;  else if ((raw_data > 847) && (raw_data <= 879)){
	ldi R24,847
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L26
X14:
	ldi R24,111
	cp R24,R16
	cpc R25,R17
	brlo L26
X15:
	.dbline 121
	.dbline 122
;  	result = 6;
	ldi R20,6
	.dbline 123
; 	}
	xjmp L27
L26:
	.dbline 124
;  else if ((raw_data > 815) && (raw_data <= 847)){
	ldi R24,815
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L28
X16:
	ldi R24,79
	cp R24,R16
	cpc R25,R17
	brlo L28
X17:
	.dbline 124
	.dbline 125
;  	result = 7;
	ldi R20,7
	.dbline 126
; 	}
	xjmp L29
L28:
	.dbline 127
;  else if ((raw_data > 783) && (raw_data <= 815)){
	ldi R24,783
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L30
X18:
	ldi R24,47
	cp R24,R16
	cpc R25,R17
	brlo L30
X19:
	.dbline 127
	.dbline 128
;  	result = 8;
	ldi R20,8
	.dbline 129
; 	}
	xjmp L31
L30:
	.dbline 130
;  else if ((raw_data > 751) && (raw_data <= 783)){
	ldi R24,751
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L32
X20:
	ldi R24,783
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brlo L32
X21:
	.dbline 130
	.dbline 131
;  	result = 9;
	ldi R20,9
	.dbline 132
; 	}
	xjmp L33
L32:
	.dbline 134
;  //else if ((raw_data > 719) && (raw_data <= 751)){
;  else if ((raw_data > 730) && (raw_data <= 751)){
	ldi R24,730
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L34
X22:
	ldi R24,239
	cp R24,R16
	cpc R25,R17
	brlo L34
X23:
	.dbline 134
	.dbline 135
;  	result = 10;
	ldi R20,10
	.dbline 136
; 	}
	xjmp L35
L34:
	.dbline 138
;  //else if ((raw_data > 687) && (raw_data <= 719)){
;  else if ((raw_data > 700) && (raw_data <= 730)){
	ldi R24,700
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L36
X24:
	ldi R24,218
	cp R24,R16
	cpc R25,R17
	brlo L36
X25:
	.dbline 138
	.dbline 139
;  	result = 11;
	ldi R20,11
	.dbline 140
; 	}
	xjmp L37
L36:
	.dbline 142
;  //else if ((raw_data > 655) && (raw_data <= 687)){
;  else if ((raw_data > 670) && (raw_data <= 700)){
	ldi R24,670
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L38
X26:
	ldi R24,188
	cp R24,R16
	cpc R25,R17
	brlo L38
X27:
	.dbline 142
	.dbline 143
;  	result = 12;
	ldi R20,12
	.dbline 144
; 	}
	xjmp L39
L38:
	.dbline 146
;  //else if ((raw_data > 623) && (raw_data <= 655)){
;  else if ((raw_data > 640) && (raw_data <= 670)){
	ldi R24,640
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L40
X28:
	ldi R24,158
	cp R24,R16
	cpc R25,R17
	brlo L40
X29:
	.dbline 146
	.dbline 147
;  	result = 13;
	ldi R20,13
	.dbline 148
; 	}
	xjmp L41
L40:
	.dbline 150
;  //else if ((raw_data > 591) && (raw_data <= 623)){
;  else if ((raw_data > 610) && (raw_data <= 640)){
	ldi R24,610
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L42
X30:
	ldi R24,128
	cp R24,R16
	cpc R25,R17
	brlo L42
X31:
	.dbline 150
	.dbline 151
;  	result = 14;
	ldi R20,14
	.dbline 152
; 	}
	xjmp L43
L42:
	.dbline 154
;  //else if ((raw_data > 559) && (raw_data <= 591)){
;  else if ((raw_data > 570) && (raw_data <= 610)){
	ldi R24,570
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L44
X32:
	ldi R24,98
	cp R24,R16
	cpc R25,R17
	brlo L44
X33:
	.dbline 154
	.dbline 155
;  	result = 15;
	ldi R20,15
	.dbline 156
; 	}
	xjmp L45
L44:
	.dbline 158
;  //else if ((raw_data > 527) && (raw_data <= 559)){
;  else if ((raw_data > 540) && (raw_data <= 570)){
	ldi R24,540
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L46
X34:
	ldi R24,58
	cp R24,R16
	cpc R25,R17
	brlo L46
X35:
	.dbline 158
	.dbline 159
;  	result = 16;
	ldi R20,16
	.dbline 160
; 	}
	xjmp L47
L46:
	.dbline 162
;  //else if ((raw_data > 495) && (raw_data <= 527)){
;  else if ((raw_data > 510) && (raw_data <= 540)){
	ldi R24,510
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L48
X36:
	ldi R24,540
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brlo L48
X37:
	.dbline 162
	.dbline 163
;  	result = 17;
	ldi R20,17
	.dbline 164
; 	}
	xjmp L49
L48:
	.dbline 166
;  //else if ((raw_data > 465) && (raw_data <= 495)){
;  else if ((raw_data > 480) && (raw_data <= 510)){
	ldi R24,480
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L50
X38:
	ldi R24,254
	cp R24,R16
	cpc R25,R17
	brlo L50
X39:
	.dbline 166
	.dbline 167
;  	result = 18;
	ldi R20,18
	.dbline 168
; 	}
	xjmp L51
L50:
	.dbline 170
;  //else if ((raw_data > 431) && (raw_data <= 465)){
;  else if ((raw_data > 450) && (raw_data <= 480)){
	ldi R24,450
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L52
X40:
	ldi R24,224
	cp R24,R16
	cpc R25,R17
	brlo L52
X41:
	.dbline 170
	.dbline 171
;  	result = 19;
	ldi R20,19
	.dbline 172
; 	}
	xjmp L53
L52:
	.dbline 174
;  //else if ((raw_data > 399) && (raw_data <= 431)){
;  else if ((raw_data > 399) && (raw_data <= 450)){
	ldi R24,399
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L54
X42:
	ldi R24,194
	cp R24,R16
	cpc R25,R17
	brlo L54
X43:
	.dbline 174
	.dbline 175
;  	result = 20;
	ldi R20,20
	.dbline 176
; 	}
	xjmp L55
L54:
	.dbline 179
;  else
;  	 //result = 0;
; 	 result = 21;
	ldi R20,21
L55:
L53:
L51:
L49:
L47:
L45:
L43:
L41:
L39:
L37:
L35:
L33:
L31:
L29:
L27:
L25:
L23:
L21:
L19:
L17:
	.dbline 181
; 	 
;  return result;
	mov R16,R20
	.dbline -2
L15:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r result 20 c
	.dbsym r raw_data 16 i
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\IBC'08~1\ADC.c
_ad_result_lower::
	.blkb 1
	.dbsym e ad_result_lower _ad_result_lower c
_ad_result_upper::
	.blkb 1
	.dbsym e ad_result_upper _ad_result_upper c
; }
; #endif
; #ifdef MF6220
; unsigned char ADDRESS_TABLE(unsigned int raw_data)
; {
;  unsigned char result = 0;
;  
;  if ((raw_data > 672) && (raw_data <= 705)){
;  	result = 1;
; 	}
;  else if ((raw_data > 992) && (raw_data <= 1024)){
;  	result = 2;
; 	}
;  else if ((raw_data > 637) && (raw_data <= 672)){
;  	result = 3;
; 	}
;  else if ((raw_data > 960) && (raw_data <= 992)){
;  	result = 4;
; 	}
;  else if ((raw_data > 609) && (raw_data <= 637)){
;  	result = 5;
; 	}
;  else if ((raw_data > 928) && (raw_data <= 960)){
;  	result = 6;
; 	}
;  else if ((raw_data > 572) && (raw_data <= 609)){
;  	result = 7;
; 	}
;  else if ((raw_data > 896) && (raw_data <= 928)){
;  	result = 8;
; 	}
;  else if ((raw_data > 543) && (raw_data <= 572)){
;  	result = 9;
; 	}
;  else if ((raw_data > 862) && (raw_data <= 896)){
;  	result = 10;
; 	}
;  else if ((raw_data > 512) && (raw_data <= 543)){
;  	result = 11;
; 	}
;  else if ((raw_data > 831) && (raw_data <= 862)){
;  	result = 12;
; 	}
;  else if ((raw_data > 481) && (raw_data <= 512)){
;  	result = 13;
; 	}
;  else if ((raw_data > 799) && (raw_data <= 831)){
;  	result = 14;
; 	}
;  else if ((raw_data > 450) && (raw_data <= 481)){
;  	result = 15;
; 	}
;  else if ((raw_data > 768) && (raw_data <= 799)){
;  	result = 16;
; 	}
;  else if ((raw_data > 414) && (raw_data <= 450)){
;  	result = 17;
; 	}
;  else if ((raw_data > 735) && (raw_data <= 768)){
;  	result = 18;
; 	}
;  else if ((raw_data > 705) && (raw_data <= 735)){
;  	result = 19;
; 	}
;  else if ((raw_data > 385) && (raw_data <= 414)){
;  	result = 20;
; 	}
;  else
;  	 //result = 0;
; 	 result = 21;
; 
;  return result;
; }
; #endif
; 
