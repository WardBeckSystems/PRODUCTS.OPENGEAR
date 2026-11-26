	.module ADC.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\working\ADC.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\working\ADC.c
_ad_result::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\working\ADC.c
	.dbsym e ad_result _ad_result i
_ad_flag::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\working\ADC.c
	.dbsym e ad_flag _ad_flag c
_ad_counter::
	.blkb 2
	.area idata
	.word 1000
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\working\ADC.c
	.dbsym e ad_counter _ad_counter i
_counter::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\working\ADC.c
	.dbsym e counter _counter c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201B\atmel\working\ADC.c
	.dbfunc e adc_init _adc_init fV
	.even
_adc_init::
	.dbline -1
	.dbline 29
; // ADC.C
; 
; //#include <iom128v.h>
; //#include <ioCAN128v.h>
; //#include <macros.h>
; #include "common.h"
; //#include "paramdef.h"
; //#include "OpenGear.h"
; //#include "CANmsg.h"
; //#include "ADC.h"
; 
; unsigned int ad_result = 0;
; unsigned char ad_flag = READ;
; unsigned int ad_counter = AD_CONVERTER_CONSTANT;
; unsigned char counter = COUNTER_CONSTANT;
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
	.dbline 30
;  ADCSRA = 0x00; //disable adc
	clr R2
	sts 122,R2
	.dbline 31
;  ADMUX = 0x00; //select adc input 0
	sts 124,R2
	.dbline 32
;  ACSR  = 0x80;
	ldi R24,128
	out 0x30,R24
	.dbline 33
;  ADCSRA = 0xC6;
	ldi R24,198
	sts 122,R24
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e AD_CONVERTER_RESULT _AD_CONVERTER_RESULT fV
; ad_result_lower -> R16
; ad_result_upper -> R18
	.even
_AD_CONVERTER_RESULT::
	.dbline -1
	.dbline 49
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
	.dbline 52
;  unsigned char ad_result_upper, ad_result_lower;
;  
;  if ((ADCSRA & BIT6) == 0){	   // IS CONVERSION IS COMPLETE
	lds R2,122
	sbrc R2,6
	rjmp L5
X0:
	.dbline 52
	.dbline 53
;  	ad_result_lower = ADCL;
	lds R16,120
	.dbline 54
; 	ad_result_upper = ADCH;
	lds R18,121
	.dbline 56
; 	
; 	ad_result = ad_result_upper;
	mov R2,R18
	clr R3
	sts _ad_result+1,R3
	sts _ad_result,R2
	.dbline 57
; 	ad_result = ad_result << 8;
	mov R3,R2
	clr R2
	sts _ad_result+1,R3
	sts _ad_result,R2
	.dbline 58
; 	ad_result = ad_result | ad_result_lower;
	mov R2,R16
	clr R3
	lds R4,_ad_result
	lds R5,_ad_result+1
	or R4,R2
	or R5,R3
	sts _ad_result+1,R5
	sts _ad_result,R4
	.dbline 59
; 	ad_flag = WAIT;
	clr R2
	sts _ad_flag,R2
	.dbline 60
; 	counter--;
	lds R24,_counter
	subi R24,1
	sts _counter,R24
	.dbline 61
; 	}
L5:
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbsym r ad_result_lower 16 c
	.dbsym r ad_result_upper 18 c
	.dbend
	.dbfunc e AD_CONVERTER_SETUP _AD_CONVERTER_SETUP fV
	.even
_AD_CONVERTER_SETUP::
	.dbline -1
	.dbline 65
; }
; /*****************************************************/
; void AD_CONVERTER_SETUP(void)
; {
	.dbline 66
;  if (ad_flag == READ){
	lds R24,_ad_flag
	cpi R24,1
	brne L8
X1:
	.dbline 66
	.dbline 67
;  	AD_CONVERTER_RESULT();
	xcall _AD_CONVERTER_RESULT
	.dbline 68
; 	}
	xjmp L9
L8:
	.dbline 69
;  else if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L10
X2:
	.dbline 69
	.dbline 70
;  	if (ad_counter != 0){
	lds R2,_ad_counter
	lds R3,_ad_counter+1
	tst R2
	brne X3
	tst R3
	breq L12
X3:
	.dbline 70
	.dbline 71
; 	   ad_counter--;
	movw R24,R2
	sbiw R24,1
	sts _ad_counter+1,R25
	sts _ad_counter,R24
	.dbline 72
; 	   }
	xjmp L11
L12:
	.dbline 73
; 	else{
	.dbline 74
; 	   ad_flag = RESET;
	ldi R24,2
	sts _ad_flag,R24
	.dbline 75
; 	   ad_counter = AD_CONVERTER_CONSTANT;
	ldi R24,1000
	ldi R25,3
	sts _ad_counter+1,R25
	sts _ad_counter,R24
	.dbline 76
; 	   }
	.dbline 77
; 	}
	xjmp L11
L10:
	.dbline 78
;  else if (ad_flag == RESET){
	lds R24,_ad_flag
	cpi R24,2
	brne L14
X4:
	.dbline 78
	.dbline 83
;  	//ADCSRA = 0x00; 	 //disable adc
;  	//ADMUX = 0x00; 	 //select adc input 0
;  	//ACSR  = 0x80;
;  	//ADCSRA = 0xC6;
; 	ADCSRA |= BIT6;
	lds R24,122
	ori R24,64
	sts 122,R24
	.dbline 84
; 	ad_flag = READ;
	ldi R24,1
	sts _ad_flag,R24
	.dbline 85
; 	}
	xjmp L15
L14:
	.dbline 86
;  else{
	.dbline 87
;  	  ad_flag = WAIT;
	clr R2
	sts _ad_flag,R2
	.dbline 88
; 	  }
L15:
L11:
L9:
	.dbline -2
L7:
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
	.dbline 95
; }
; /*****************************************************/
; // COMMON SUBROUTINES
; /*****************************************************/
; #ifndef MF6220
; unsigned char ADDRESS_TABLE(unsigned int raw_data)
; {
	.dbline 96
;  unsigned char result = 0;
	clr R20
	.dbline 98
;  
;  if ((raw_data > 1012) && (raw_data <= 1023)){
	ldi R24,1012
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L17
X5:
	ldi R24,255
	cp R24,R16
	cpc R25,R17
	brlo L17
X6:
	.dbline 98
	.dbline 99
;  	result = 1;
	ldi R20,1
	.dbline 100
; 	}
	xjmp L18
L17:
	.dbline 101
;  else if ((raw_data > 975) && (raw_data <= 1012)){
	ldi R24,975
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L19
X7:
	ldi R24,244
	cp R24,R16
	cpc R25,R17
	brlo L19
X8:
	.dbline 101
	.dbline 102
;  	result = 2;
	ldi R20,2
	.dbline 103
; 	}
	xjmp L20
L19:
	.dbline 104
;  else if ((raw_data > 943) && (raw_data <= 975)){
	ldi R24,943
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L21
X9:
	ldi R24,207
	cp R24,R16
	cpc R25,R17
	brlo L21
X10:
	.dbline 104
	.dbline 105
;  	result = 3;
	ldi R20,3
	.dbline 106
; 	}
	xjmp L22
L21:
	.dbline 107
;  else if ((raw_data > 911) && (raw_data <= 943)){
	ldi R24,911
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L23
X11:
	ldi R24,175
	cp R24,R16
	cpc R25,R17
	brlo L23
X12:
	.dbline 107
	.dbline 108
;  	result = 4;
	ldi R20,4
	.dbline 109
; 	}
	xjmp L24
L23:
	.dbline 110
;  else if ((raw_data > 879) && (raw_data <= 911)){
	ldi R24,879
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L25
X13:
	ldi R24,143
	cp R24,R16
	cpc R25,R17
	brlo L25
X14:
	.dbline 110
	.dbline 111
;  	result = 5;
	ldi R20,5
	.dbline 112
; 	}
	xjmp L26
L25:
	.dbline 113
;  else if ((raw_data > 847) && (raw_data <= 879)){
	ldi R24,847
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L27
X15:
	ldi R24,111
	cp R24,R16
	cpc R25,R17
	brlo L27
X16:
	.dbline 113
	.dbline 114
;  	result = 6;
	ldi R20,6
	.dbline 115
; 	}
	xjmp L28
L27:
	.dbline 116
;  else if ((raw_data > 815) && (raw_data <= 847)){
	ldi R24,815
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L29
X17:
	ldi R24,79
	cp R24,R16
	cpc R25,R17
	brlo L29
X18:
	.dbline 116
	.dbline 117
;  	result = 7;
	ldi R20,7
	.dbline 118
; 	}
	xjmp L30
L29:
	.dbline 119
;  else if ((raw_data > 783) && (raw_data <= 815)){
	ldi R24,783
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L31
X19:
	ldi R24,47
	cp R24,R16
	cpc R25,R17
	brlo L31
X20:
	.dbline 119
	.dbline 120
;  	result = 8;
	ldi R20,8
	.dbline 121
; 	}
	xjmp L32
L31:
	.dbline 122
;  else if ((raw_data > 751) && (raw_data <= 783)){
	ldi R24,751
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L33
X21:
	ldi R24,783
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brlo L33
X22:
	.dbline 122
	.dbline 123
;  	result = 9;
	ldi R20,9
	.dbline 124
; 	}
	xjmp L34
L33:
	.dbline 125
;  else if ((raw_data > 719) && (raw_data <= 751)){
	ldi R24,719
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L35
X23:
	ldi R24,239
	cp R24,R16
	cpc R25,R17
	brlo L35
X24:
	.dbline 125
	.dbline 126
;  	result = 10;
	ldi R20,10
	.dbline 127
; 	}
	xjmp L36
L35:
	.dbline 128
;  else if ((raw_data > 687) && (raw_data <= 719)){
	ldi R24,687
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L37
X25:
	ldi R24,207
	cp R24,R16
	cpc R25,R17
	brlo L37
X26:
	.dbline 128
	.dbline 129
;  	result = 11;
	ldi R20,11
	.dbline 130
; 	}
	xjmp L38
L37:
	.dbline 131
;  else if ((raw_data > 655) && (raw_data <= 687)){
	ldi R24,655
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L39
X27:
	ldi R24,175
	cp R24,R16
	cpc R25,R17
	brlo L39
X28:
	.dbline 131
	.dbline 132
;  	result = 12;
	ldi R20,12
	.dbline 133
; 	}
	xjmp L40
L39:
	.dbline 134
;  else if ((raw_data > 623) && (raw_data <= 655)){
	ldi R24,623
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L41
X29:
	ldi R24,143
	cp R24,R16
	cpc R25,R17
	brlo L41
X30:
	.dbline 134
	.dbline 135
;  	result = 13;
	ldi R20,13
	.dbline 136
; 	}
	xjmp L42
L41:
	.dbline 137
;  else if ((raw_data > 591) && (raw_data <= 623)){
	ldi R24,591
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L43
X31:
	ldi R24,111
	cp R24,R16
	cpc R25,R17
	brlo L43
X32:
	.dbline 137
	.dbline 138
;  	result = 14;
	ldi R20,14
	.dbline 139
; 	}
	xjmp L44
L43:
	.dbline 140
;  else if ((raw_data > 559) && (raw_data <= 591)){
	ldi R24,559
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L45
X33:
	ldi R24,79
	cp R24,R16
	cpc R25,R17
	brlo L45
X34:
	.dbline 140
	.dbline 141
;  	result = 15;
	ldi R20,15
	.dbline 142
; 	}
	xjmp L46
L45:
	.dbline 143
;  else if ((raw_data > 527) && (raw_data <= 559)){
	ldi R24,527
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L47
X35:
	ldi R24,47
	cp R24,R16
	cpc R25,R17
	brlo L47
X36:
	.dbline 143
	.dbline 144
;  	result = 16;
	ldi R20,16
	.dbline 145
; 	}
	xjmp L48
L47:
	.dbline 146
;  else if ((raw_data > 495) && (raw_data <= 527)){
	ldi R24,495
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L49
X37:
	ldi R24,527
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brlo L49
X38:
	.dbline 146
	.dbline 147
;  	result = 17;
	ldi R20,17
	.dbline 148
; 	}
	xjmp L50
L49:
	.dbline 149
;  else if ((raw_data > 465) && (raw_data <= 495)){
	ldi R24,465
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L51
X39:
	ldi R24,239
	cp R24,R16
	cpc R25,R17
	brlo L51
X40:
	.dbline 149
	.dbline 150
;  	result = 18;
	ldi R20,18
	.dbline 151
; 	}
	xjmp L52
L51:
	.dbline 152
;  else if ((raw_data > 431) && (raw_data <= 465)){
	ldi R24,431
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L53
X41:
	ldi R24,209
	cp R24,R16
	cpc R25,R17
	brlo L53
X42:
	.dbline 152
	.dbline 153
;  	result = 19;
	ldi R20,19
	.dbline 154
; 	}
	xjmp L54
L53:
	.dbline 155
;  else if ((raw_data > 399) && (raw_data <= 431)){
	ldi R24,399
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L55
X43:
	ldi R24,175
	cp R24,R16
	cpc R25,R17
	brlo L55
X44:
	.dbline 155
	.dbline 156
;  	result = 20;
	ldi R20,20
	.dbline 157
; 	}
	xjmp L56
L55:
	.dbline 160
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
	.dbline 162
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
