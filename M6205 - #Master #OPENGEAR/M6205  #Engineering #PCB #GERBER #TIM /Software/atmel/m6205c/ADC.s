	.module ADC.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\ADC.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\ADC.c
_ad_result::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\ADC.c
	.dbsym e ad_result _ad_result i
_ad_flag::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\ADC.c
	.dbsym e ad_flag _ad_flag c
_ad_counter::
	.blkb 2
	.area idata
	.word 1000
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\ADC.c
	.dbsym e ad_counter _ad_counter i
_counter::
	.blkb 1
	.area idata
	.byte 100
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\ADC.c
	.dbsym e counter _counter c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\ADC.c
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
L5:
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
	rjmp L7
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
	xjmp L8
L7:
	.dbline 64
;  else
;  	NOP();
	nop
L8:
	.dbline -2
L6:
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
	brne L10
X1:
	.dbline 70
	.dbline 71
;  	AD_CONVERTER_RESULT();
	xcall _AD_CONVERTER_RESULT
	.dbline 72
; 	}
	xjmp L11
L10:
	.dbline 73
;  else if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L12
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
	xjmp L13
L12:
	.dbline 84
;  else if (ad_flag == RESET){
	lds R24,_ad_flag
	cpi R24,2
	brne L14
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
	xjmp L15
L14:
	.dbline 92
;  else{
	.dbline 93
;  	  ad_flag = WAIT;
	clr R2
	sts _ad_flag,R2
	.dbline 94
; 	  }
L15:
L13:
L11:
	.dbline -2
L9:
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
	brsh L17
X4:
	ldi R24,255
	cp R24,R16
	cpc R25,R17
	brlo L17
X5:
	.dbline 105
	.dbline 106
;  	result = 1;
	ldi R20,1
	.dbline 107
; 	}
	xjmp L18
L17:
	.dbline 109
;  //else if ((raw_data > 975) && (raw_data <= 1012)){
;  else if ((raw_data > 975) && (raw_data <= 1009)){
	ldi R24,975
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L19
X6:
	ldi R24,241
	cp R24,R16
	cpc R25,R17
	brlo L19
X7:
	.dbline 109
	.dbline 110
;  	result = 2;
	ldi R20,2
	.dbline 111
; 	}
	xjmp L20
L19:
	.dbline 112
;  else if ((raw_data > 943) && (raw_data <= 975)){
	ldi R24,943
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L21
X8:
	ldi R24,207
	cp R24,R16
	cpc R25,R17
	brlo L21
X9:
	.dbline 112
	.dbline 113
;  	result = 3;
	ldi R20,3
	.dbline 114
; 	}
	xjmp L22
L21:
	.dbline 115
;  else if ((raw_data > 911) && (raw_data <= 943)){
	ldi R24,911
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L23
X10:
	ldi R24,175
	cp R24,R16
	cpc R25,R17
	brlo L23
X11:
	.dbline 115
	.dbline 116
;  	result = 4;
	ldi R20,4
	.dbline 117
; 	}
	xjmp L24
L23:
	.dbline 118
;  else if ((raw_data > 879) && (raw_data <= 911)){
	ldi R24,879
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L25
X12:
	ldi R24,143
	cp R24,R16
	cpc R25,R17
	brlo L25
X13:
	.dbline 118
	.dbline 119
;  	result = 5;
	ldi R20,5
	.dbline 120
; 	}
	xjmp L26
L25:
	.dbline 121
;  else if ((raw_data > 847) && (raw_data <= 879)){
	ldi R24,847
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L27
X14:
	ldi R24,111
	cp R24,R16
	cpc R25,R17
	brlo L27
X15:
	.dbline 121
	.dbline 122
;  	result = 6;
	ldi R20,6
	.dbline 123
; 	}
	xjmp L28
L27:
	.dbline 124
;  else if ((raw_data > 815) && (raw_data <= 847)){
	ldi R24,815
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L29
X16:
	ldi R24,79
	cp R24,R16
	cpc R25,R17
	brlo L29
X17:
	.dbline 124
	.dbline 125
;  	result = 7;
	ldi R20,7
	.dbline 126
; 	}
	xjmp L30
L29:
	.dbline 127
;  else if ((raw_data > 783) && (raw_data <= 815)){
	ldi R24,783
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L31
X18:
	ldi R24,47
	cp R24,R16
	cpc R25,R17
	brlo L31
X19:
	.dbline 127
	.dbline 128
;  	result = 8;
	ldi R20,8
	.dbline 129
; 	}
	xjmp L32
L31:
	.dbline 130
;  else if ((raw_data > 751) && (raw_data <= 783)){
	ldi R24,751
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L33
X20:
	ldi R24,783
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brlo L33
X21:
	.dbline 130
	.dbline 131
;  	result = 9;
	ldi R20,9
	.dbline 132
; 	}
	xjmp L34
L33:
	.dbline 134
;  //else if ((raw_data > 719) && (raw_data <= 751)){
;  else if ((raw_data > 730) && (raw_data <= 751)){
	ldi R24,730
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L35
X22:
	ldi R24,239
	cp R24,R16
	cpc R25,R17
	brlo L35
X23:
	.dbline 134
	.dbline 135
;  	result = 10;
	ldi R20,10
	.dbline 136
; 	}
	xjmp L36
L35:
	.dbline 138
;  //else if ((raw_data > 687) && (raw_data <= 719)){
;  else if ((raw_data > 700) && (raw_data <= 730)){
	ldi R24,700
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L37
X24:
	ldi R24,218
	cp R24,R16
	cpc R25,R17
	brlo L37
X25:
	.dbline 138
	.dbline 139
;  	result = 11;
	ldi R20,11
	.dbline 140
; 	}
	xjmp L38
L37:
	.dbline 142
;  //else if ((raw_data > 655) && (raw_data <= 687)){
;  else if ((raw_data > 670) && (raw_data <= 700)){
	ldi R24,670
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L39
X26:
	ldi R24,188
	cp R24,R16
	cpc R25,R17
	brlo L39
X27:
	.dbline 142
	.dbline 143
;  	result = 12;
	ldi R20,12
	.dbline 144
; 	}
	xjmp L40
L39:
	.dbline 146
;  //else if ((raw_data > 623) && (raw_data <= 655)){
;  else if ((raw_data > 640) && (raw_data <= 670)){
	ldi R24,640
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L41
X28:
	ldi R24,158
	cp R24,R16
	cpc R25,R17
	brlo L41
X29:
	.dbline 146
	.dbline 147
;  	result = 13;
	ldi R20,13
	.dbline 148
; 	}
	xjmp L42
L41:
	.dbline 150
;  //else if ((raw_data > 591) && (raw_data <= 623)){
;  else if ((raw_data > 610) && (raw_data <= 640)){
	ldi R24,610
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L43
X30:
	ldi R24,128
	cp R24,R16
	cpc R25,R17
	brlo L43
X31:
	.dbline 150
	.dbline 151
;  	result = 14;
	ldi R20,14
	.dbline 152
; 	}
	xjmp L44
L43:
	.dbline 154
;  //else if ((raw_data > 559) && (raw_data <= 591)){
;  else if ((raw_data > 570) && (raw_data <= 610)){
	ldi R24,570
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L45
X32:
	ldi R24,98
	cp R24,R16
	cpc R25,R17
	brlo L45
X33:
	.dbline 154
	.dbline 155
;  	result = 15;
	ldi R20,15
	.dbline 156
; 	}
	xjmp L46
L45:
	.dbline 158
;  //else if ((raw_data > 527) && (raw_data <= 559)){
;  else if ((raw_data > 540) && (raw_data <= 570)){
	ldi R24,540
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L47
X34:
	ldi R24,58
	cp R24,R16
	cpc R25,R17
	brlo L47
X35:
	.dbline 158
	.dbline 159
;  	result = 16;
	ldi R20,16
	.dbline 160
; 	}
	xjmp L48
L47:
	.dbline 162
;  //else if ((raw_data > 495) && (raw_data <= 527)){
;  else if ((raw_data > 510) && (raw_data <= 540)){
	ldi R24,510
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L49
X36:
	ldi R24,540
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brlo L49
X37:
	.dbline 162
	.dbline 163
;  	result = 17;
	ldi R20,17
	.dbline 164
; 	}
	xjmp L50
L49:
	.dbline 166
;  //else if ((raw_data > 465) && (raw_data <= 495)){
;  else if ((raw_data > 480) && (raw_data <= 510)){
	ldi R24,480
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L51
X38:
	ldi R24,254
	cp R24,R16
	cpc R25,R17
	brlo L51
X39:
	.dbline 166
	.dbline 167
;  	result = 18;
	ldi R20,18
	.dbline 168
; 	}
	xjmp L52
L51:
	.dbline 170
;  //else if ((raw_data > 431) && (raw_data <= 465)){
;  else if ((raw_data > 450) && (raw_data <= 480)){
	ldi R24,450
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L53
X40:
	ldi R24,224
	cp R24,R16
	cpc R25,R17
	brlo L53
X41:
	.dbline 170
	.dbline 171
;  	result = 19;
	ldi R20,19
	.dbline 172
; 	}
	xjmp L54
L53:
	.dbline 174
;  //else if ((raw_data > 399) && (raw_data <= 431)){
;  else if ((raw_data > 399) && (raw_data <= 450)){
	ldi R24,399
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L55
X42:
	ldi R24,194
	cp R24,R16
	cpc R25,R17
	brlo L55
X43:
	.dbline 174
	.dbline 175
;  	result = 20;
	ldi R20,20
	.dbline 176
; 	}
	xjmp L56
L55:
	.dbline 179
;  else
;  	 //result = 0;
; 	 result = 21;
	ldi R20,21
L56:
L54:
L52:
L50:
L48:
L46:
L44:
L42:
L40:
L38:
L36:
L34:
L32:
L30:
L28:
L26:
L24:
L22:
L20:
L18:
	.dbline 181
; 	 
;  return result;
	mov R16,R20
	.dbline -2
L16:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r result 20 c
	.dbsym r raw_data 16 i
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\ADC.c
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
