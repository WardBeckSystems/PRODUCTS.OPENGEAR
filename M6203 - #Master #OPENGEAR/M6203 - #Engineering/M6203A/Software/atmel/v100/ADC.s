	.module ADC.c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\M6203A\ATmel\Working\ADC.c
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\M6203A\ATmel\Working\ADC.c
_ad_result::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\M6203A\ATmel\Working\ADC.c
	.dbsym e ad_result _ad_result i
_ad_flag::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\M6203A\ATmel\Working\ADC.c
	.dbsym e ad_flag _ad_flag c
_ad_counter::
	.blkb 2
	.area idata
	.word 1000
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\M6203A\ATmel\Working\ADC.c
	.dbsym e ad_counter _ad_counter i
_counter::
	.blkb 1
	.area idata
	.byte 100
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\M6203A\ATmel\Working\ADC.c
	.dbsym e counter _counter c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\M6203A\ATmel\Working\ADC.c
	.dbfunc e adc_init _adc_init fV
	.even
_adc_init::
	.dbline -1
	.dbline 31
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
	.dbline 32
;  ADCSRA = 0x00; //disable adc
	clr R2
	sts 122,R2
	.dbline 33
;  ADMUX = 0x00; //select adc input 0
	sts 124,R2
	.dbline 34
;  ACSR  = 0x80;
	ldi R24,128
	out 0x30,R24
	.dbline 35
;  ADCSRA = 0xC6;
	ldi R24,198
	sts 122,R24
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e AD_CONVERTER_RESULT _AD_CONVERTER_RESULT fV
	.even
_AD_CONVERTER_RESULT::
	.dbline -1
	.dbline 51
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
	.dbline 54
;  //unsigned char ad_result_upper, ad_result_lower;
;  
;  if ((ADCSRA & BIT6) == 0){	   // IS CONVERSION IS COMPLETE
	lds R2,122
	sbrc R2,6
	rjmp L5
X0:
	.dbline 54
	.dbline 55
;  	ad_result_lower = ADCL;
	lds R2,120
	sts _ad_result_lower,R2
	.dbline 56
; 	ad_result_upper = ADCH;
	lds R2,121
	sts _ad_result_upper,R2
	.dbline 58
; 	
; 	ad_result = ad_result_upper;
	clr R3
	sts _ad_result+1,R3
	sts _ad_result,R2
	.dbline 59
; 	ad_result = ad_result << 8;
	lds R2,_ad_result
	lds R3,_ad_result+1
	mov R3,R2
	clr R2
	sts _ad_result+1,R3
	sts _ad_result,R2
	.dbline 60
; 	ad_result = ad_result | ad_result_lower;
	lds R2,_ad_result_lower
	clr R3
	lds R4,_ad_result
	lds R5,_ad_result+1
	or R4,R2
	or R5,R3
	sts _ad_result+1,R5
	sts _ad_result,R4
	.dbline 61
; 	ad_flag = WAIT;
	clr R2
	sts _ad_flag,R2
	.dbline 62
; 	counter--;
	lds R24,_counter
	subi R24,1
	sts _counter,R24
	.dbline 63
; 	}
	xjmp L6
L5:
	.dbline 65
;  else
;  	NOP();
	nop
L6:
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e AD_CONVERTER_SETUP _AD_CONVERTER_SETUP fV
	.even
_AD_CONVERTER_SETUP::
	.dbline -1
	.dbline 70
; 	
; }
; /*****************************************************/
; void AD_CONVERTER_SETUP(void)
; {
	.dbline 71
;  if (ad_flag == READ){
	lds R24,_ad_flag
	cpi R24,1
	brne L8
X1:
	.dbline 71
	.dbline 72
;  	AD_CONVERTER_RESULT();
	xcall _AD_CONVERTER_RESULT
	.dbline 73
; 	}
	xjmp L9
L8:
	.dbline 74
;  else if (ad_flag == WAIT){
	lds R2,_ad_flag
	tst R2
	brne L10
X2:
	.dbline 74
	.dbline 79
; // 	if (ad_counter != 0){
; //	   ad_counter--;
; //	   }
; //	else{
; 	wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 80
; 	wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 81
; 	   ad_flag = RESET;
	ldi R24,2
	sts _ad_flag,R24
	.dbline 82
; 	   ad_counter = AD_CONVERTER_CONSTANT;
	ldi R24,1000
	ldi R25,3
	sts _ad_counter+1,R25
	sts _ad_counter,R24
	.dbline 84
; //	   }
; 	}
	xjmp L11
L10:
	.dbline 85
;  else if (ad_flag == RESET){
	lds R24,_ad_flag
	cpi R24,2
	brne L12
X3:
	.dbline 85
	.dbline 90
;  	//ADCSRA = 0x00; 	 //disable adc
;  	//ADMUX = 0x00; 	 //select adc input 0
;  	//ACSR  = 0x80;
;  	//ADCSRA = 0xC6;
; 	ADCSRA |= BIT6;
	lds R24,122
	ori R24,64
	sts 122,R24
	.dbline 91
; 	ad_flag = READ;
	ldi R24,1
	sts _ad_flag,R24
	.dbline 92
; 	}
	xjmp L13
L12:
	.dbline 93
;  else{
	.dbline 94
;  	  ad_flag = WAIT;
	clr R2
	sts _ad_flag,R2
	.dbline 95
; 	  }
L13:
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
	.dbline 102
; }
; /*****************************************************/
; // COMMON SUBROUTINES
; /*****************************************************/
; #ifndef MF6220
; unsigned char ADDRESS_TABLE(unsigned int raw_data)
; {
	.dbline 103
;  unsigned char result = 0;
	clr R20
	.dbline 105
;  
;  if ((raw_data > 1011) && (raw_data <= 1023)){
	ldi R24,1011
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L15
X4:
	ldi R24,255
	cp R24,R16
	cpc R25,R17
	brlo L15
X5:
	.dbline 105
	.dbline 106
;  	result = 1;
	ldi R20,1
	.dbline 107
; 	}
	xjmp L16
L15:
	.dbline 108
;  else if ((raw_data > 980) && (raw_data <= 1011)){
	ldi R24,980
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L17
X6:
	ldi R24,243
	cp R24,R16
	cpc R25,R17
	brlo L17
X7:
	.dbline 108
	.dbline 109
;  	result = 2;
	ldi R20,2
	.dbline 110
; 	}
	xjmp L18
L17:
	.dbline 111
;  else if ((raw_data > 948) && (raw_data <= 980)){
	ldi R24,948
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L19
X8:
	ldi R24,212
	cp R24,R16
	cpc R25,R17
	brlo L19
X9:
	.dbline 111
	.dbline 112
;  	result = 3;
	ldi R20,3
	.dbline 113
; 	}
	xjmp L20
L19:
	.dbline 114
;  else if ((raw_data > 915) && (raw_data <= 948)){
	ldi R24,915
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L21
X10:
	ldi R24,180
	cp R24,R16
	cpc R25,R17
	brlo L21
X11:
	.dbline 114
	.dbline 115
;  	result = 4;
	ldi R20,4
	.dbline 116
; 	}
	xjmp L22
L21:
	.dbline 117
;  else if ((raw_data > 883) && (raw_data <= 915)){
	ldi R24,883
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L23
X12:
	ldi R24,147
	cp R24,R16
	cpc R25,R17
	brlo L23
X13:
	.dbline 117
	.dbline 118
;  	result = 5;
	ldi R20,5
	.dbline 119
; 	}
	xjmp L24
L23:
	.dbline 120
;  else if ((raw_data > 851) && (raw_data <= 883)){
	ldi R24,851
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L25
X14:
	ldi R24,115
	cp R24,R16
	cpc R25,R17
	brlo L25
X15:
	.dbline 120
	.dbline 121
;  	result = 6;
	ldi R20,6
	.dbline 122
; 	}
	xjmp L26
L25:
	.dbline 123
;  else if ((raw_data > 820) && (raw_data <= 851)){
	ldi R24,820
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L27
X16:
	ldi R24,83
	cp R24,R16
	cpc R25,R17
	brlo L27
X17:
	.dbline 123
	.dbline 124
;  	result = 7;
	ldi R20,7
	.dbline 125
; 	}
	xjmp L28
L27:
	.dbline 126
;  else if ((raw_data > 788) && (raw_data <= 820)){
	ldi R24,788
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brsh L29
X18:
	ldi R24,52
	cp R24,R16
	cpc R25,R17
	brlo L29
X19:
	.dbline 126
	.dbline 127
;  	result = 8;
	ldi R20,8
	.dbline 128
; 	}
	xjmp L30
L29:
	.dbline 129
;  else if ((raw_data > 755) && (raw_data <= 788)){
	ldi R24,755
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L31
X20:
	ldi R24,788
	ldi R25,3
	cp R24,R16
	cpc R25,R17
	brlo L31
X21:
	.dbline 129
	.dbline 130
;  	result = 9;
	ldi R20,9
	.dbline 131
; 	}
	xjmp L32
L31:
	.dbline 132
;  else if ((raw_data > 725) && (raw_data <= 755)){
	ldi R24,725
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L33
X22:
	ldi R24,243
	cp R24,R16
	cpc R25,R17
	brlo L33
X23:
	.dbline 132
	.dbline 133
;  	result = 10;
	ldi R20,10
	.dbline 134
; 	}
	xjmp L34
L33:
	.dbline 135
;  else if ((raw_data > 692) && (raw_data <= 725)){
	ldi R24,692
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L35
X24:
	ldi R24,213
	cp R24,R16
	cpc R25,R17
	brlo L35
X25:
	.dbline 135
	.dbline 136
;  	result = 11;
	ldi R20,11
	.dbline 137
; 	}
	xjmp L36
L35:
	.dbline 138
;  else if ((raw_data > 658) && (raw_data <= 692)){
	ldi R24,658
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L37
X26:
	ldi R24,180
	cp R24,R16
	cpc R25,R17
	brlo L37
X27:
	.dbline 138
	.dbline 139
;  	result = 12;
	ldi R20,12
	.dbline 140
; 	}
	xjmp L38
L37:
	.dbline 141
;  else if ((raw_data > 629) && (raw_data <= 658)){
	ldi R24,629
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L39
X28:
	ldi R24,146
	cp R24,R16
	cpc R25,R17
	brlo L39
X29:
	.dbline 141
	.dbline 142
;  	result = 13;
	ldi R20,13
	.dbline 143
; 	}
	xjmp L40
L39:
	.dbline 144
;  else if ((raw_data > 593) && (raw_data <= 629)){
	ldi R24,593
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L41
X30:
	ldi R24,117
	cp R24,R16
	cpc R25,R17
	brlo L41
X31:
	.dbline 144
	.dbline 145
;  	result = 14;
	ldi R20,14
	.dbline 146
; 	}
	xjmp L42
L41:
	.dbline 147
;  else if ((raw_data > 563) && (raw_data <= 593)){
	ldi R24,563
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L43
X32:
	ldi R24,81
	cp R24,R16
	cpc R25,R17
	brlo L43
X33:
	.dbline 147
	.dbline 148
;  	result = 15;
	ldi R20,15
	.dbline 149
; 	}
	xjmp L44
L43:
	.dbline 150
;  else if ((raw_data > 532) && (raw_data <= 563)){
	ldi R24,532
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brsh L45
X34:
	ldi R24,51
	cp R24,R16
	cpc R25,R17
	brlo L45
X35:
	.dbline 150
	.dbline 151
;  	result = 16;
	ldi R20,16
	.dbline 152
; 	}
	xjmp L46
L45:
	.dbline 153
;  else if ((raw_data > 502) && (raw_data <= 532)){
	ldi R24,502
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L47
X36:
	ldi R24,532
	ldi R25,2
	cp R24,R16
	cpc R25,R17
	brlo L47
X37:
	.dbline 153
	.dbline 154
;  	result = 17;
	ldi R20,17
	.dbline 155
; 	}
	xjmp L48
L47:
	.dbline 156
;  else if ((raw_data > 471) && (raw_data <= 502)){
	ldi R24,471
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L49
X38:
	ldi R24,246
	cp R24,R16
	cpc R25,R17
	brlo L49
X39:
	.dbline 156
	.dbline 157
;  	result = 18;
	ldi R20,18
	.dbline 158
; 	}
	xjmp L50
L49:
	.dbline 159
;  else if ((raw_data > 435) && (raw_data <= 471)){
	ldi R24,435
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L51
X40:
	ldi R24,215
	cp R24,R16
	cpc R25,R17
	brlo L51
X41:
	.dbline 159
	.dbline 160
;  	result = 19;
	ldi R20,19
	.dbline 161
; 	}
	xjmp L52
L51:
	.dbline 162
;  else if ((raw_data > 406) && (raw_data <= 435)){
	ldi R24,406
	ldi R25,1
	cp R24,R16
	cpc R25,R17
	brsh L53
X42:
	ldi R24,179
	cp R24,R16
	cpc R25,R17
	brlo L53
X43:
	.dbline 162
	.dbline 163
;  	result = 20;
	ldi R20,20
	.dbline 164
; 	}
	xjmp L54
L53:
	.dbline 166
;  else
;  	 result = 21;
	ldi R20,21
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
L16:
	.dbline 168
; 	 
;  return result;
	mov R16,R20
	.dbline -2
L14:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r result 20 c
	.dbsym r raw_data 16 i
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\DOCUME~1\DOUGLA~1\Desktop\Peter\M6203A\ATmel\Working\ADC.c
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
