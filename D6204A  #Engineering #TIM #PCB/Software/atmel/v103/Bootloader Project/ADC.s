	.module ADC.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\ADC.c
	.dbfunc e adc_init _adc_init fV
	.even
_adc_init::
	.dbline -1
	.dbline 37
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
; //#pragma data:mydata
; //unsigned int ad_result = 0;
; //unsigned char ad_flag = READ;
; //unsigned int ad_counter = AD_CONVERTER_CONSTANT;
; //unsigned char counter = COUNTER_CONSTANT;
; 
; unsigned int ad_result;
; unsigned char ad_flag;
; unsigned int ad_counter;
; unsigned char counter;
; 
; //#pragma data:data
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
	.dbline 38
;  ADCSRA = 0x00; //disable adc
	clr R2
	sts 122,R2
	.dbline 39
;  ADMUX = 0x00; //select adc input 0
	sts 124,R2
	.dbline 40
;  ACSR  = 0x80;
	ldi R24,128
	out 0x30,R24
	.dbline 41
;  ADCSRA = 0xC6;
	ldi R24,198
	sts 122,R24
	.dbline 43
;  
;  ad_result = 0;
	clr R3
	sts _ad_result+1,R3
	sts _ad_result,R2
	.dbline 44
;  ad_flag = READ;
	ldi R24,1
	sts _ad_flag,R24
	.dbline 45
;  ad_counter = AD_CONVERTER_CONSTANT;
	ldi R24,1000
	ldi R25,3
	sts _ad_counter+1,R25
	sts _ad_counter,R24
	.dbline 46
;  counter = COUNTER_CONSTANT;
	ldi R24,3
	sts _counter,R24
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e AD_CONVERTER_RESULT _AD_CONVERTER_RESULT fV
; ad_result_lower -> R16
; ad_result_upper -> R18
	.even
_AD_CONVERTER_RESULT::
	.dbline -1
	.dbline 62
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
	.dbline 65
;  unsigned char ad_result_upper, ad_result_lower;
;  
;  if ((ADCSRA & BIT6) == 0){	   // IS CONVERSION IS COMPLETE
	lds R2,122
	sbrc R2,6
	rjmp L6
X0:
	.dbline 65
	.dbline 66
;  	ad_result_lower = ADCL;
	lds R16,120
	.dbline 67
; 	ad_result_upper = ADCH;
	lds R18,121
	.dbline 69
; 	
; 	ad_result = ad_result_upper;
	mov R2,R18
	clr R3
	sts _ad_result+1,R3
	sts _ad_result,R2
	.dbline 70
; 	ad_result = ad_result << 8;
	mov R3,R2
	clr R2
	sts _ad_result+1,R3
	sts _ad_result,R2
	.dbline 71
; 	ad_result = ad_result | ad_result_lower;
	mov R2,R16
	clr R3
	lds R4,_ad_result
	lds R5,_ad_result+1
	or R4,R2
	or R5,R3
	sts _ad_result+1,R5
	sts _ad_result,R4
	.dbline 72
; 	ad_flag = WAIT;
	clr R2
	sts _ad_flag,R2
	.dbline 73
; 	counter--;
	lds R24,_counter
	subi R24,1
	sts _counter,R24
	.dbline 74
; 	}
L6:
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbsym r ad_result_lower 16 c
	.dbsym r ad_result_upper 18 c
	.dbend
	.dbfunc e AD_CONVERTER_SETUP _AD_CONVERTER_SETUP fV
	.even
_AD_CONVERTER_SETUP::
	.dbline -1
	.dbline 78
; }
; /*****************************************************/
; void AD_CONVERTER_SETUP(void)
; {
	.dbline 79
;  if (ad_flag == READ){
	lds R24,_ad_flag
	cpi R24,1
	brne L9
X1:
	.dbline 79
	.dbline 80
;  	AD_CONVERTER_RESULT();
	xcall _AD_CONVERTER_RESULT
	.dbline 81
; 	}
	xjmp L10
L9:
	.dbline 82
;  else if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L11
X2:
	.dbline 82
	.dbline 83
;  	if (ad_counter != 0){
	lds R2,_ad_counter
	lds R3,_ad_counter+1
	tst R2
	brne X3
	tst R3
	breq L13
X3:
	.dbline 83
	.dbline 84
; 	   ad_counter--;
	movw R24,R2
	sbiw R24,1
	sts _ad_counter+1,R25
	sts _ad_counter,R24
	.dbline 85
; 	   }
	xjmp L12
L13:
	.dbline 86
; 	else{
	.dbline 87
; 	   ad_flag = RESET;
	ldi R24,2
	sts _ad_flag,R24
	.dbline 88
; 	   ad_counter = AD_CONVERTER_CONSTANT;
	ldi R24,1000
	ldi R25,3
	sts _ad_counter+1,R25
	sts _ad_counter,R24
	.dbline 89
; 	   }
	.dbline 90
; 	}
	xjmp L12
L11:
	.dbline 91
;  else if (ad_flag == RESET){
	lds R24,_ad_flag
	cpi R24,2
	brne L15
X4:
	.dbline 91
	.dbline 96
;  	//ADCSRA = 0x00; 	 //disable adc
;  	//ADMUX = 0x00; 	 //select adc input 0
;  	//ACSR  = 0x80;
;  	//ADCSRA = 0xC6;
; 	ADCSRA |= BIT6;
	lds R24,122
	ori R24,64
	sts 122,R24
	.dbline 97
; 	ad_flag = READ;
	ldi R24,1
	sts _ad_flag,R24
	.dbline 98
; 	}
	xjmp L16
L15:
	.dbline 99
;  else{
	.dbline 100
;  	  ad_flag = WAIT;
	clr R2
	sts _ad_flag,R2
	.dbline 101
; 	  }
L16:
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
	.dbline 108
; }
; /*****************************************************/
; // COMMON SUBROUTINES
; /*****************************************************/
; #ifndef MF6220
; unsigned char ADDRESS_TABLE(unsigned int raw_data)
; {
	.dbline 109
;  unsigned char result = 0;
	clr R20
	.dbline 111
;  
;  if ((raw_data > 1012) && (raw_data <= 1023)){
	ldi R24,1012
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L18
X5:
	ldi R24,255
	cp R24,R16
	cpc R25,R17
	brlo L18
X6:
	.dbline 111
	.dbline 112
;  	result = 1;
	ldi R20,1
	.dbline 113
; 	}
	xjmp L19
L18:
	.dbline 114
;  else if ((raw_data > 975) && (raw_data <= 1012)){
	ldi R24,975
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L20
X7:
	ldi R24,244
	cp R24,R16
	cpc R25,R17
	brlo L20
X8:
	.dbline 114
	.dbline 115
;  	result = 2;
	ldi R20,2
	.dbline 116
; 	}
	xjmp L21
L20:
	.dbline 117
;  else if ((raw_data > 943) && (raw_data <= 975)){
	ldi R24,943
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L22
X9:
	ldi R24,207
	cp R24,R16
	cpc R25,R17
	brlo L22
X10:
	.dbline 117
	.dbline 118
;  	result = 3;
	ldi R20,3
	.dbline 119
; 	}
	xjmp L23
L22:
	.dbline 120
;  else if ((raw_data > 911) && (raw_data <= 943)){
	ldi R24,911
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L24
X11:
	ldi R24,175
	cp R24,R16
	cpc R25,R17
	brlo L24
X12:
	.dbline 120
	.dbline 121
;  	result = 4;
	ldi R20,4
	.dbline 122
; 	}
	xjmp L25
L24:
	.dbline 123
;  else if ((raw_data > 879) && (raw_data <= 911)){
	ldi R24,879
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L26
X13:
	ldi R24,143
	cp R24,R16
	cpc R25,R17
	brlo L26
X14:
	.dbline 123
	.dbline 124
;  	result = 5;
	ldi R20,5
	.dbline 125
; 	}
	xjmp L27
L26:
	.dbline 126
;  else if ((raw_data > 847) && (raw_data <= 879)){
	ldi R24,847
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L28
X15:
	ldi R24,111
	cp R24,R16
	cpc R25,R17
	brlo L28
X16:
	.dbline 126
	.dbline 127
;  	result = 6;
	ldi R20,6
	.dbline 128
; 	}
	xjmp L29
L28:
	.dbline 129
;  else if ((raw_data > 815) && (raw_data <= 847)){
	ldi R24,815
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L30
X17:
	ldi R24,79
	cp R24,R16
	cpc R25,R17
	brlo L30
X18:
	.dbline 129
	.dbline 130
;  	result = 7;
	ldi R20,7
	.dbline 131
; 	}
	xjmp L31
L30:
	.dbline 132
;  else if ((raw_data > 783) && (raw_data <= 815)){
	ldi R24,783
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L32
X19:
	ldi R24,47
	cp R24,R16
	cpc R25,R17
	brlo L32
X20:
	.dbline 132
	.dbline 133
;  	result = 8;
	ldi R20,8
	.dbline 134
; 	}
	xjmp L33
L32:
	.dbline 135
;  else if ((raw_data > 751) && (raw_data <= 783)){
	ldi R24,751
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L34
X21:
	ldi R24,783
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brlo L34
X22:
	.dbline 135
	.dbline 136
;  	result = 9;
	ldi R20,9
	.dbline 137
; 	}
	xjmp L35
L34:
	.dbline 138
;  else if ((raw_data > 719) && (raw_data <= 751)){
	ldi R24,719
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L36
X23:
	ldi R24,239
	cp R24,R16
	cpc R25,R17
	brlo L36
X24:
	.dbline 138
	.dbline 139
;  	result = 10;
	ldi R20,10
	.dbline 140
; 	}
	xjmp L37
L36:
	.dbline 141
;  else if ((raw_data > 687) && (raw_data <= 719)){
	ldi R24,687
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L38
X25:
	ldi R24,207
	cp R24,R16
	cpc R25,R17
	brlo L38
X26:
	.dbline 141
	.dbline 142
;  	result = 11;
	ldi R20,11
	.dbline 143
; 	}
	xjmp L39
L38:
	.dbline 144
;  else if ((raw_data > 655) && (raw_data <= 687)){
	ldi R24,655
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L40
X27:
	ldi R24,175
	cp R24,R16
	cpc R25,R17
	brlo L40
X28:
	.dbline 144
	.dbline 145
;  	result = 12;
	ldi R20,12
	.dbline 146
; 	}
	xjmp L41
L40:
	.dbline 147
;  else if ((raw_data > 623) && (raw_data <= 655)){
	ldi R24,623
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L42
X29:
	ldi R24,143
	cp R24,R16
	cpc R25,R17
	brlo L42
X30:
	.dbline 147
	.dbline 148
;  	result = 13;
	ldi R20,13
	.dbline 149
; 	}
	xjmp L43
L42:
	.dbline 150
;  else if ((raw_data > 591) && (raw_data <= 623)){
	ldi R24,591
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L44
X31:
	ldi R24,111
	cp R24,R16
	cpc R25,R17
	brlo L44
X32:
	.dbline 150
	.dbline 151
;  	result = 14;
	ldi R20,14
	.dbline 152
; 	}
	xjmp L45
L44:
	.dbline 153
;  else if ((raw_data > 559) && (raw_data <= 591)){
	ldi R24,559
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L46
X33:
	ldi R24,79
	cp R24,R16
	cpc R25,R17
	brlo L46
X34:
	.dbline 153
	.dbline 154
;  	result = 15;
	ldi R20,15
	.dbline 155
; 	}
	xjmp L47
L46:
	.dbline 156
;  else if ((raw_data > 527) && (raw_data <= 559)){
	ldi R24,527
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L48
X35:
	ldi R24,47
	cp R24,R16
	cpc R25,R17
	brlo L48
X36:
	.dbline 156
	.dbline 157
;  	result = 16;
	ldi R20,16
	.dbline 158
; 	}
	xjmp L49
L48:
	.dbline 159
;  else if ((raw_data > 495) && (raw_data <= 527)){
	ldi R24,495
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L50
X37:
	ldi R24,527
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brlo L50
X38:
	.dbline 159
	.dbline 160
;  	result = 17;
	ldi R20,17
	.dbline 161
; 	}
	xjmp L51
L50:
	.dbline 162
;  else if ((raw_data > 465) && (raw_data <= 495)){
	ldi R24,465
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L52
X39:
	ldi R24,239
	cp R24,R16
	cpc R25,R17
	brlo L52
X40:
	.dbline 162
	.dbline 163
;  	result = 18;
	ldi R20,18
	.dbline 164
; 	}
	xjmp L53
L52:
	.dbline 165
;  else if ((raw_data > 431) && (raw_data <= 465)){
	ldi R24,431
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L54
X41:
	ldi R24,209
	cp R24,R16
	cpc R25,R17
	brlo L54
X42:
	.dbline 165
	.dbline 166
;  	result = 19;
	ldi R20,19
	.dbline 167
; 	}
	xjmp L55
L54:
	.dbline 168
;  else if ((raw_data > 399) && (raw_data <= 431)){
	ldi R24,399
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L56
X43:
	ldi R24,175
	cp R24,R16
	cpc R25,R17
	brlo L56
X44:
	.dbline 168
	.dbline 169
;  	result = 20;
	ldi R20,20
	.dbline 170
; 	}
	xjmp L57
L56:
	.dbline 173
;  else
;  	 //result = 0;
; 	 result = 21;
	ldi R20,21
L57:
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
	.dbline 175
; 	 
;  return result;
	mov R16,R20
	.dbline -2
L17:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r result 20 c
	.dbsym r raw_data 16 i
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\v103\BOOTLO~2\ADC.c
_counter::
	.blkb 1
	.dbsym e counter _counter c
_ad_counter::
	.blkb 2
	.dbsym e ad_counter _ad_counter i
_ad_flag::
	.blkb 1
	.dbsym e ad_flag _ad_flag c
_ad_result::
	.blkb 2
	.dbsym e ad_result _ad_result i
; }
; #endif
; /*#ifdef MF6220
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
; #endif*/
; 
