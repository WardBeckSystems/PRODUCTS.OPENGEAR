	.module SNMP.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
	.dbfunc e MESSAGE_CREATOR_SNMP_BASE_RESPONSE _MESSAGE_CREATOR_SNMP_BASE_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_SNMP_BASE_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 42
; //SNMP.c
; 
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CANmsg.h"
; #include "CAN.h"
; #include "Dashboard1.h"
; 
; void MESSAGE_CREATOR_SNMP_BASE_RESPONSE(void);
; void MESSAGE_CREATOR_SNMP_OID_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_2D_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_2F_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_210_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_214_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_62_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_63_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_65_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_66_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_67_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_612_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_618_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_619_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_61A_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_61B_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_71_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_72_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_7F_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; 
; void MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_23_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; 
; extern MultiFrameMessage Current_Message_Parameter;
; 
; /*****************************************************************************/
; void MESSAGE_CREATOR_SNMP_BASE_RESPONSE(void)
; {
	.dbline 43
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 44
;  char *p = "25030.1.1.2";
	ldi R24,<L5
	ldi R25,>L5
	movw R10,R24
	.dbline 46
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 48
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 49
;  *(Current_Message + 1) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+1,R24
	xjmp L8
L7:
	.dbline 51
;  
;  while (i < string_length){
	.dbline 52
;  	   *(Current_Message + 2 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+2
	ldi R25,>_Current_Message+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 53
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 54
; 	   }
L8:
	.dbline 51
	cp R22,R20
	cpc R23,R21
	brlt L7
X0:
	.dbline 55
;  *(Current_Message + 2 + string_length) = NULL;
	ldi R24,<_Current_Message+2
	ldi R25,>_Current_Message+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 57
;  
;  Current_Message_Parameter.length = *(Current_Message + 1) + 2;
	lds R24,_Current_Message+1
	clr R25
	adiw R24,2
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 58
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 63
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 64
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 65
;  char *p = "1.2.1.8";
	ldi R24,<L15
	ldi R25,>L15
	movw R10,R24
	.dbline 68
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 69
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 70
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 71
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 72
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L20
L19:
	.dbline 74
;  
;  while (i < string_length){
	.dbline 75
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 76
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 77
; 	   }
L20:
	.dbline 74
	cp R22,R20
	cpc R23,R21
	brlt L19
X1:
	.dbline 78
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 80
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 81
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L14:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 86
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 87
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 89
; // char *p = "0.1";
;  char *p = "1.4.1.1";
	ldi R24,<L27
	ldi R25,>L27
	movw R10,R24
	.dbline 92
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 93
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 94
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 95
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 96
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L32
L31:
	.dbline 98
;  
;  while (i < string_length){
	.dbline 99
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 100
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 101
; 	   }
L32:
	.dbline 98
	cp R22,R20
	cpc R23,R21
	brlt L31
X2:
	.dbline 102
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 104
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 105
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L26:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_2D_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_2D_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_2D_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 110
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_2D_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 111
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 113
; // char *p = "0.1";
;  char *p = "1.4.1.3";
	ldi R24,<L39
	ldi R25,>L39
	movw R10,R24
	.dbline 116
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 117
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 118
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 119
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 120
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L44
L43:
	.dbline 122
;  
;  while (i < string_length){
	.dbline 123
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 124
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 125
; 	   }
L44:
	.dbline 122
	cp R22,R20
	cpc R23,R21
	brlt L43
X3:
	.dbline 126
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 128
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 129
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L38:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_2F_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_2F_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_2F_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 134
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_2F_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 135
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 137
; // char *p = "0.1";
;  char *p = "1.4.1.2";
	ldi R24,<L51
	ldi R25,>L51
	movw R10,R24
	.dbline 140
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 141
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 142
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 143
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 144
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L56
L55:
	.dbline 146
;  
;  while (i < string_length){
	.dbline 147
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 148
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 149
; 	   }
L56:
	.dbline 146
	cp R22,R20
	cpc R23,R21
	brlt L55
X4:
	.dbline 150
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 152
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 153
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L50:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_210_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_210_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_210_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 158
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_210_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 159
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 161
; // char *p = "0.1";
;  char *p = "1.4.1.7";
	ldi R24,<L63
	ldi R25,>L63
	movw R10,R24
	.dbline 164
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 165
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 166
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 167
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 168
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L68
L67:
	.dbline 170
;  
;  while (i < string_length){
	.dbline 171
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 172
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 173
; 	   }
L68:
	.dbline 170
	cp R22,R20
	cpc R23,R21
	brlt L67
X5:
	.dbline 174
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 176
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 177
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L62:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_214_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_214_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_214_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 182
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_214_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 183
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 185
; // char *p = "0.1";
;  char *p = "1.4.1.8";
	ldi R24,<L75
	ldi R25,>L75
	movw R10,R24
	.dbline 188
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 189
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 190
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 191
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 192
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L80
L79:
	.dbline 194
;  
;  while (i < string_length){
	.dbline 195
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 196
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 197
; 	   }
L80:
	.dbline 194
	cp R22,R20
	cpc R23,R21
	brlt L79
X6:
	.dbline 198
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 200
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 201
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L74:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_21F_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_21F_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_21F_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 206
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_21F_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 207
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 209
; // char *p = "0.1";
;  char *p = "1.4.1.25";
	ldi R24,<L87
	ldi R25,>L87
	movw R10,R24
	.dbline 212
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 213
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 214
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 215
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 216
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L92
L91:
	.dbline 218
;  
;  while (i < string_length){
	.dbline 219
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 220
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 221
; 	   }
L92:
	.dbline 218
	cp R22,R20
	cpc R23,R21
	brlt L91
X7:
	.dbline 222
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 224
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 225
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L86:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE _MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 230
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 231
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 232
;  char *p = "0.1";
	ldi R24,<L99
	ldi R25,>L99
	movw R10,R24
	.dbline 236
; // char *p = "1.4.1.1";
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 237
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 238
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 239
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 240
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L104
L103:
	.dbline 242
;  
;  while (i < string_length){
	.dbline 243
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 244
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 245
; 	   }
L104:
	.dbline 242
	cp R22,R20
	cpc R23,R21
	brlt L103
X8:
	.dbline 246
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 248
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 249
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L98:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_71_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_71_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_71_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 302
;  
; }
; /*****************************************************************************
; void MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
;  int string_length, i = 0;
;  char *p = "0.2";
; // char *p = "1.4.1.1";
;  
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = openGearOID_MSB;
;  *(Current_Message + 2) = openGearOID_LSB;
;  string_length = strlen(p);
;  *(Current_Message + 3) = string_length + 1;
;  
;  while (i < string_length){
;  	   *(Current_Message + 4 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 4 + string_length) = NULL;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
; }
; /*****************************************************************************
; void MESSAGE_CREATOR_PARAMETER_23_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
;  int string_length, i = 0;
;  char *p = "0.3";
; // char *p = "1.4.1.1";
;  
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = openGearOID_MSB;
;  *(Current_Message + 2) = openGearOID_LSB;
;  string_length = strlen(p);
;  *(Current_Message + 3) = string_length + 1;
;  
;  while (i < string_length){
;  	   *(Current_Message + 4 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 4 + string_length) = NULL;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_71_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 303
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 304
;  char *p = "1.3.1.1";
	ldi R24,<L111
	ldi R25,>L111
	movw R10,R24
	.dbline 307
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 308
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 309
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 310
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 311
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L116
L115:
	.dbline 313
;  
;  while (i < string_length){
	.dbline 314
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 315
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 316
; 	   }
L116:
	.dbline 313
	cp R22,R20
	cpc R23,R21
	brlt L115
X9:
	.dbline 317
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 319
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 320
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L110:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_72_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_72_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_72_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 325
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_72_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 326
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 327
;  char *p = "1.3.1.2";
	ldi R24,<L123
	ldi R25,>L123
	movw R10,R24
	.dbline 330
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 331
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 332
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 333
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 334
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L128
L127:
	.dbline 336
;  
;  while (i < string_length){
	.dbline 337
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 338
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 339
; 	   }
L128:
	.dbline 336
	cp R22,R20
	cpc R23,R21
	brlt L127
X10:
	.dbline 340
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 342
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 343
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L122:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_7F_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_7F_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_7F_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 417
;  
; }
; /*****************************************************************************
; void MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
;  int string_length, i = 0;
;  char *p = "1.4.1.3";
;  
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = openGearOID_MSB;
;  *(Current_Message + 2) = openGearOID_LSB;
;  string_length = strlen(p);
;  *(Current_Message + 3) = string_length + 1;
;  
;  while (i < string_length){
;  	   *(Current_Message + 4 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 4 + string_length) = NULL;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
; }
; /*****************************************************************************
; void MESSAGE_CREATOR_PARAMETER_2B_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
;  int string_length, i = 0;
;  char *p = "1.4.1.4";
;  
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = openGearOID_MSB;
;  *(Current_Message + 2) = openGearOID_LSB;
;  string_length = strlen(p);
;  *(Current_Message + 3) = string_length + 1;
;  
;  while (i < string_length){
;  	   *(Current_Message + 4 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 4 + string_length) = NULL;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
; }
; /*****************************************************************************
; void MESSAGE_CREATOR_PARAMETER_2F_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
;  int string_length, i = 0;
;  char *p = "1.3.1.1";
;  
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = openGearOID_MSB;
;  *(Current_Message + 2) = openGearOID_LSB;
;  string_length = strlen(p);
;  *(Current_Message + 3) = string_length + 1;
;  
;  while (i < string_length){
;  	   *(Current_Message + 4 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 4 + string_length) = NULL;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_7F_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 418
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 419
;  char *p = "1.4.1.4";
	ldi R24,<L135
	ldi R25,>L135
	movw R10,R24
	.dbline 422
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 423
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 424
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 425
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 426
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L140
L139:
	.dbline 428
;  
;  while (i < string_length){
	.dbline 429
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 430
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 431
; 	   }
L140:
	.dbline 428
	cp R22,R20
	cpc R23,R21
	brlt L139
X11:
	.dbline 432
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 434
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 435
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L134:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_62_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_62_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_62_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 440
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_62_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 441
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 442
;  char *p = "1.3.1.9";
	ldi R24,<L147
	ldi R25,>L147
	movw R10,R24
	.dbline 445
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 446
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 447
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 448
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 449
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L152
L151:
	.dbline 451
;  
;  while (i < string_length){
	.dbline 452
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 453
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 454
; 	   }
L152:
	.dbline 451
	cp R22,R20
	cpc R23,R21
	brlt L151
X12:
	.dbline 455
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 457
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 458
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L146:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_63_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_63_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_63_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 463
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_63_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 464
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 465
;  char *p = "1.3.1.10";
	ldi R24,<L159
	ldi R25,>L159
	movw R10,R24
	.dbline 468
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 469
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 470
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 471
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 472
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L164
L163:
	.dbline 474
;  
;  while (i < string_length){
	.dbline 475
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 476
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 477
; 	   }
L164:
	.dbline 474
	cp R22,R20
	cpc R23,R21
	brlt L163
X13:
	.dbline 478
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 480
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 481
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L158:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_64_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_64_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_64_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 486
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_64_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 487
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 488
;  char *p = "1.3.1.27";
	ldi R24,<L171
	ldi R25,>L171
	movw R10,R24
	.dbline 491
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 492
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 493
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 494
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 495
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L176
L175:
	.dbline 497
;  
;  while (i < string_length){
	.dbline 498
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 499
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 500
; 	   }
L176:
	.dbline 497
	cp R22,R20
	cpc R23,R21
	brlt L175
X14:
	.dbline 501
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 503
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 504
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L170:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_65_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_65_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_65_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 509
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_65_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 510
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 511
;  char *p = "1.3.1.11";
	ldi R24,<L183
	ldi R25,>L183
	movw R10,R24
	.dbline 514
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 515
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 516
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 517
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 518
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L188
L187:
	.dbline 520
;  
;  while (i < string_length){
	.dbline 521
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 522
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 523
; 	   }
L188:
	.dbline 520
	cp R22,R20
	cpc R23,R21
	brlt L187
X15:
	.dbline 524
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 526
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 527
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L182:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_66_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_66_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_66_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 532
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_66_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 533
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 534
;  char *p = "1.3.1.12";
	ldi R24,<L195
	ldi R25,>L195
	movw R10,R24
	.dbline 537
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 538
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 539
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 540
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 541
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L200
L199:
	.dbline 543
;  
;  while (i < string_length){
	.dbline 544
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 545
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 546
; 	   }
L200:
	.dbline 543
	cp R22,R20
	cpc R23,R21
	brlt L199
X16:
	.dbline 547
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 549
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 550
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L194:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_67_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_67_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_67_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 555
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_67_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 556
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 557
;  char *p = "1.3.1.13";
	ldi R24,<L207
	ldi R25,>L207
	movw R10,R24
	.dbline 560
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 561
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 562
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 563
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 564
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L212
L211:
	.dbline 566
;  
;  while (i < string_length){
	.dbline 567
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 568
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 569
; 	   }
L212:
	.dbline 566
	cp R22,R20
	cpc R23,R21
	brlt L211
X17:
	.dbline 570
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 572
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 573
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L206:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_612_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_612_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_612_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 578
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_612_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 579
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 580
;  char *p = "1.3.1.14";
	ldi R24,<L219
	ldi R25,>L219
	movw R10,R24
	.dbline 583
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 584
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 585
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 586
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 587
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L224
L223:
	.dbline 589
;  
;  while (i < string_length){
	.dbline 590
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 591
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 592
; 	   }
L224:
	.dbline 589
	cp R22,R20
	cpc R23,R21
	brlt L223
X18:
	.dbline 593
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 595
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 596
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L218:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_618_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_618_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_618_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 601
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_618_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 602
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 603
;  char *p = "1.3.1.15";
	ldi R24,<L231
	ldi R25,>L231
	movw R10,R24
	.dbline 606
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 607
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 608
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 609
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 610
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L236
L235:
	.dbline 612
;  
;  while (i < string_length){
	.dbline 613
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 614
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 615
; 	   }
L236:
	.dbline 612
	cp R22,R20
	cpc R23,R21
	brlt L235
X19:
	.dbline 616
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 618
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 619
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L230:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_619_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_619_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_619_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 624
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_619_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 625
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 626
;  char *p = "1.3.1.16";
	ldi R24,<L243
	ldi R25,>L243
	movw R10,R24
	.dbline 629
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 630
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 631
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 632
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 633
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L248
L247:
	.dbline 635
;  
;  while (i < string_length){
	.dbline 636
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 637
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 638
; 	   }
L248:
	.dbline 635
	cp R22,R20
	cpc R23,R21
	brlt L247
X20:
	.dbline 639
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 641
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 642
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L242:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_61A_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_61A_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_61A_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 647
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_61A_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 648
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 649
;  char *p = "1.3.1.17";
	ldi R24,<L255
	ldi R25,>L255
	movw R10,R24
	.dbline 652
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 653
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 654
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 655
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 656
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L260
L259:
	.dbline 658
;  
;  while (i < string_length){
	.dbline 659
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 660
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 661
; 	   }
L260:
	.dbline 658
	cp R22,R20
	cpc R23,R21
	brlt L259
X21:
	.dbline 662
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 664
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 665
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L254:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_61B_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_61B_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_61B_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 670
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_61B_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 671
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 672
;  char *p = "1.3.1.18";
	ldi R24,<L267
	ldi R25,>L267
	movw R10,R24
	.dbline 675
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 676
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 677
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 678
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 679
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L272
L271:
	.dbline 681
;  
;  while (i < string_length){
	.dbline 682
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 683
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 684
; 	   }
L272:
	.dbline 681
	cp R22,R20
	cpc R23,R21
	brlt L271
X22:
	.dbline 685
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 687
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 688
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L266:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_SNMP_OID_RESPONSE _MESSAGE_CREATOR_SNMP_OID_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_SNMP_OID_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 693
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_SNMP_OID_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 694
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 695
;  char *p = "1.1";
	ldi R24,<L279
	ldi R25,>L279
	movw R10,R24
	.dbline 698
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 699
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 700
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 701
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 702
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L284
L283:
	.dbline 704
;  
;  while (i < string_length){
	.dbline 705
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 706
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 707
; 	   }
L284:
	.dbline 704
	cp R22,R20
	cpc R23,R21
	brlt L283
X23:
	.dbline 708
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 710
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 711
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L278:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L279:
	.blkb 4
	.area idata
	.byte 49,46,49,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L267:
	.blkb 9
	.area idata
	.byte 49,46,51,46,49,46,49,56,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L255:
	.blkb 9
	.area idata
	.byte 49,46,51,46,49,46,49,55,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L243:
	.blkb 9
	.area idata
	.byte 49,46,51,46,49,46,49,54,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L231:
	.blkb 9
	.area idata
	.byte 49,46,51,46,49,46,49,53,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L219:
	.blkb 9
	.area idata
	.byte 49,46,51,46,49,46,49,52,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L207:
	.blkb 9
	.area idata
	.byte 49,46,51,46,49,46,49,51,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L195:
	.blkb 9
	.area idata
	.byte 49,46,51,46,49,46,49,50,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L183:
	.blkb 9
	.area idata
	.byte 49,46,51,46,49,46,49,49,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L171:
	.blkb 9
	.area idata
	.byte 49,46,51,46,49,46,50,55,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L159:
	.blkb 9
	.area idata
	.byte 49,46,51,46,49,46,49,48,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L147:
	.blkb 8
	.area idata
	.byte 49,46,51,46,49,46,57,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L135:
	.blkb 8
	.area idata
	.byte 49,46,52,46,49,46,52,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L123:
	.blkb 8
	.area idata
	.byte 49,46,51,46,49,46,50,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L111:
	.blkb 8
	.area idata
	.byte 49,46,51,46,49,46,49,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L99:
	.blkb 4
	.area idata
	.byte 48,46,49,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L87:
	.blkb 9
	.area idata
	.byte 49,46,52,46,49,46,50,53,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L75:
	.blkb 8
	.area idata
	.byte 49,46,52,46,49,46,56,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L63:
	.blkb 8
	.area idata
	.byte 49,46,52,46,49,46,55,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L51:
	.blkb 8
	.area idata
	.byte 49,46,52,46,49,46,50,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L39:
	.blkb 8
	.area idata
	.byte 49,46,52,46,49,46,51,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L27:
	.blkb 8
	.area idata
	.byte 49,46,52,46,49,46,49,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L15:
	.blkb 8
	.area idata
	.byte 49,46,50,46,49,46,56,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
L5:
	.blkb 12
	.area idata
	.byte 50,53,48,51,48,46,49,46,49,46,50,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\m6205c200\v103s\SNMP.c
;  
; }
; 	
