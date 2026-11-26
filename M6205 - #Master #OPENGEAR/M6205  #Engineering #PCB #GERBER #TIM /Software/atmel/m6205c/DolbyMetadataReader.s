	.module DolbyMetadataReader.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\DolbyMetadataReader.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\DolbyMetadataReader.c
_frame_sync1_received::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\DolbyMetadataReader.c
	.dbsym e frame_sync1_received _frame_sync1_received c
_frame_sync2_received::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\DolbyMetadataReader.c
	.dbsym e frame_sync2_received _frame_sync2_received c
_data_segment_size::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\DolbyMetadataReader.c
	.dbsym e data_segment_size _data_segment_size c
_data_segments::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\DolbyMetadataReader.c
	.dbsym e data_segments _data_segments c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\DolbyMetadataReader.c
	.dbfunc e PROCESS_METADATA_FRAME _PROCESS_METADATA_FRAME fc
;           temp -> R12,R13
;              i -> R22
;  buffer_status -> R20
;    data_buffer -> R10,R11
	.even
_PROCESS_METADATA_FRAME::
	xcall push_xgsetF03C
	mov R20,R18
	movw R10,R16
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,61  ; offset = 250
	.dbline -1
	.dbline 155
; // DolbyMetadataReader.h
; 
; //#include <iom128v.h>
; //#include <macros.h>
; //#include <eeprom.h>
; #include "common.h"
; #include "DolbyMetadataReader.h"
; //#include "WBSIO2.h"
; //#include "ARX422IO.h"
; 
; /*******************************************************************/
; /*	These are declarations of Variables		   	   				   */
; /*******************************************************************/
; #ifdef ALL_DATA
; unsigned char METADATA1_data_buffer[RECEIVE_BUFFER_SIZE1];
; unsigned char METADATA2_data_buffer[RECEIVE_BUFFER_SIZE2];
; #endif
; unsigned char frame_sync1_received = NO, frame_sync2_received = NO;
; unsigned char frame_sync1, frame_sync2;
; unsigned char buffer1_full, buffer2_full;
; unsigned int  receive_in1, receive_in2;
; 
; unsigned char revision_id;
; #ifdef ALL_DATA
; unsigned char originator_id;
; unsigned int metadata_frame_count;
; unsigned int originator_address;
; unsigned long SMPTE_time_code_LSB, SMPTE_time_code_MSB;
; unsigned int sample_offset;
; #endif
; unsigned char data_segment_id[METADATA_SEGMENTS];
; unsigned char data_segment_size = 0;
; unsigned char data_segments = 0;
; 
; struct dolby_e_metadata_parameters dolby_e_segments1[METADATA_SEGMENTS], dolby_e_segments2[METADATA_SEGMENTS];
; struct dolby_ac3_metadata_parameters dolby_ac3_segments1[METADATA_SEGMENTS], dolby_ac3_segments2[METADATA_SEGMENTS];
; 
; // SUBROUTINES
; unsigned char PROCESS_METADATA_FRAME(unsigned char *data_buffer, unsigned char buffer_status);
; unsigned char Data_Segment_Checksum(unsigned char *data_buffer2);
; void Sync_Segment(unsigned char *data_buffer3);
; 
; struct dolby_e_metadata_parameters Dolby_E_Complete_Metadata_Data_Segment(unsigned char *data_buffer1, struct dolby_e_metadata_parameters data_array);
; struct dolby_e_metadata_parameters Dolby_E_Essential_Metadata_Data_Segment(unsigned char *data_buffer1, struct dolby_e_metadata_parameters data_array);
; struct dolby_ac3_metadata_parameters Dolby_Digital_Complete_Program_Metadata_BSI(unsigned char *data_buffer1, struct dolby_ac3_metadata_parameters data_array);
; struct dolby_ac3_metadata_parameters Dolby_Digital_Complete_Program_Metadata_XBSI(unsigned char *data_buffer1, struct dolby_ac3_metadata_parameters data_array);
; struct dolby_ac3_metadata_parameters Dolby_Digital_Essential_Program_Metadata(unsigned char *data_buffer1, struct dolby_ac3_metadata_parameters data_array);
; 
; #ifdef UART0_READ_DOLBY
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
;  //uart has received a character in UDR
;  if ((frame_sync1_received == NO) && (frame_sync2_received == NO)){
;  	frame_sync2 = frame_sync1;		  		//move the previous byte to the MSByte
; 	frame_sync1 = UDR0;						//move the new byte to the LSByte
; 	
; 	if ((frame_sync2 == 0xCF) && (frame_sync1 == 0xFC) && (buffer1_full == NO)){
; 	   frame_sync1_received = YES;	   			   //if frame sync has been received, put the rest of data in the array
; 	   
; 	   METADATA1_data_buffer[0] = frame_sync2;		//if frame sync has been received load buffer
; 	   METADATA1_data_buffer[1] = frame_sync1;		//if frame sync has been received load buffer
; 	   	   
; 	   receive_in1 = 2;					   //reset index
; 	   }
; 	else if ((frame_sync2 == 0x3F) && (frame_sync1 == 0xF3) && (buffer2_full == NO)){
; 	   frame_sync2_received = YES;	   			   //if frame sync has been received, put the rest of data in the array
; 	   METADATA2_data_buffer[0] = frame_sync2;		//if frame sync has been received load buffer
; 	   METADATA2_data_buffer[1] = frame_sync1;		//if frame sync has been received load buffer
; 	   receive_in2 = 2;					   //reset index
; 	   }
; 	
; 	}   
;  
;  else if (frame_sync1_received == YES){
;  	frame_sync2 = frame_sync1;		  		//move the previous byte to the MSByte
; 	frame_sync1 = UDR0;						//move the new byte to the LSByte
; 	
; 	if ((frame_sync2 == 0x0A) && (frame_sync1 == 0x0A) && (buffer1_full == NO)){
; 	   frame_sync1_received = NO;				//look for next frame sync
; 	   buffer1_full = YES;						//buffer is full, allow for translation
; 	   
; 	   METADATA1_data_buffer[receive_in1] = frame_sync1;		//if frame sync has been received load buffer
; 	   
; 	   }
; 	else if ((frame_sync2 == 0xCF) && (frame_sync1 == 0xFC)){
; 	   frame_sync1_received = YES;	   			   //if frame sync has been received, put the rest of data in the array
; 	   buffer1_full = NO;
; 	   
; 	   METADATA1_data_buffer[0] = frame_sync2;		//if frame sync has been received load buffer
; 	   METADATA1_data_buffer[1] = frame_sync1;		//if frame sync has been received load buffer
; 	   	   
; 	   receive_in1 = 2;					   //reset index
; 	   }
; 	else if ((frame_sync2 == 0x3F) && (frame_sync1 == 0xF3)){
; 	   frame_sync1_received = NO;	   			   //if frame sync has been received, put the rest of data in the array
; 	   frame_sync2_received = YES;	   			   //if frame sync has been received, put the rest of data in the array
; 	   buffer1_full = YES;
; 	   METADATA2_data_buffer[0] = frame_sync2;		//if frame sync has been received load buffer
; 	   METADATA2_data_buffer[1] = frame_sync1;		//if frame sync has been received load buffer
; 	   receive_in2 = 2;					   //reset index
; 	   }
; 	
; 	else if (receive_in1 < (RECEIVE_BUFFER1-1)){
; 	   METADATA1_data_buffer[receive_in1] = frame_sync1;		//if frame sync has been received load buffer
; 	   receive_in1++;				  			//increment index
; 	   }
; 	else{
; 	   METADATA1_data_buffer[RECEIVE_BUFFER1] = frame_sync1;				//if frame sync has been received load buffer
; 	   frame_sync1_received = NO;				//look for next frame sync
; 	   buffer1_full = YES;						//buffer is full, allow for translation
; 	   }
; 	}
;  else if (frame_sync2_received == YES){
;  	frame_sync2 = frame_sync1;		  		//move the previous byte to the MSByte
; 	frame_sync1 = UDR0;						//move the new byte to the LSByte
; 	
; 	if ((frame_sync2 == 0x0A) && (frame_sync1 == 0x0A) && (buffer2_full == NO)){
; 	   frame_sync2_received = NO;				//look for next frame sync
; 	   buffer2_full = YES;						//buffer is full, allow for translation
; 	   METADATA2_data_buffer[receive_in2] = frame_sync1;		//if frame sync has been received load buffer
; 	   }
; 	else if ((frame_sync2 == 0x3F) && (frame_sync1 == 0xF3)){
; 	   frame_sync2_received = YES;	   			   //if frame sync has been received, put the rest of data in the array
; 	   buffer2_full = NO;
; 	   METADATA2_data_buffer[0] = frame_sync2;		//if frame sync has been received load buffer
; 	   METADATA2_data_buffer[1] = frame_sync1;		//if frame sync has been received load buffer
; 	   receive_in2 = 2;					   //reset index
; 	   }
; 	else if ((frame_sync2 == 0xCF) && (frame_sync1 == 0xFC)){
; 	   frame_sync2_received = NO;	   			   //if frame sync has been received, put the rest of data in the array
; 	   frame_sync1_received = YES;	   			   //if frame sync has been received, put the rest of data in the array
; 	   buffer2_full = NO;
; 	   
; 	   METADATA1_data_buffer[0] = frame_sync2;		//if frame sync has been received load buffer
; 	   METADATA1_data_buffer[1] = frame_sync1;		//if frame sync has been received load buffer
; 	   	   
; 	   receive_in1 = 2;					   //reset index
; 	   }
; 	else if (receive_in2 < (RECEIVE_BUFFER2-1)){
; 	   METADATA2_data_buffer[receive_in2] = frame_sync1;		//if frame sync has been received load buffer
; 	   receive_in2++;				  			//increment index
; 	   }
; 	else{
; 	   METADATA2_data_buffer[RECEIVE_BUFFER2] = frame_sync1;				//if frame sync has been received load buffer
; 	   frame_sync2_received = NO;				//look for next frame sync
; 	   buffer2_full = YES;						//buffer is full, allow for translation
; 	   }
; 	}
; }
; #endif
; 
; /****************************************************************/
; unsigned char PROCESS_METADATA_FRAME(unsigned char *data_buffer, unsigned char buffer_status)
; {
	.dbline 156
;  int temp = 0;
	clr R12
	clr R13
	.dbline 157
;  unsigned char i =0;
	clr R22
	xjmp L4
L3:
	.dbline 159
;  
;  while (buffer_status == YES){
	.dbline 161
;  	
; 	Sync_Segment(&data_buffer[0]);
	movw R16,R10
	xcall _Sync_Segment
	.dbline 163
; 	
; 	if (revision_id != 0){
	lds R2,_revision_id
	tst R2
	breq L6
X0:
	.dbline 163
	.dbline 164
; 	   buffer_status = NO;
	clr R20
	.dbline 165
; 	   break;
	xjmp L5
L6:
	.dbline 168
; 	   }
; 	
; 	i = 9;
	ldi R22,9
	.dbline 169
; 	data_segments = 0;
	clr R2
	sts _data_segments,R2
	xjmp L9
L8:
	.dbline 170
; 	while (buffer_status == YES){
	.dbline 171
; 		  WDR();
	wdr
	.dbline 174
; 		  
; 		  //word size = 8 bits
; 		  data_segment_id[data_segments] = *(data_buffer+i);
	mov R30,R22
	clr R31
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_data_segment_id
	ldi R25,>_data_segment_id
	lds R30,_data_segments
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 175
; 		  i++;
	inc R22
	.dbline 177
; 	
; 		  if (data_segment_id[data_segments] == NO){
	lds R30,_data_segments
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L11
X1:
	.dbline 177
	.dbline 178
; 	   	  	 buffer_status = NO;
	clr R20
	.dbline 179
; 	   	  	 break;
	xjmp L10
L11:
	.dbline 182
; 	   	  	 }
; 	   	  
; 		  if (data_segments >= METADATA_SEGMENTS){
	lds R24,_data_segments
	cpi R24,6
	brlo L13
X2:
	.dbline 182
	.dbline 183
; 		  	 buffer_status = NO;
	clr R20
	.dbline 184
; 	   	  	 break;
	xjmp L10
L13:
	.dbline 188
; 	   	  	 }
; 	   	  
; 	   	  //word size = 8 bits
; 		  data_segment_size = *(data_buffer+i);
	mov R30,R22
	clr R31
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	sts _data_segment_size,R2
	.dbline 189
; 		  i++;
	inc R22
	.dbline 192
; 		  
; 		  //word size = variable
; 		  if (data_segment_id[data_segments] == DOLBYE_COMPLETE_METADATA_DATA_SEGMENT)
	ldi R24,<_data_segment_id
	ldi R25,>_data_segment_id
	lds R30,_data_segments
	clr R31
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L15
X3:
	.dbline 193
; 	   	  	 dolby_e_segments1[data_segments] = Dolby_E_Complete_Metadata_Data_Segment(&data_buffer[i], dolby_e_segments1[data_segments]);
	lds R2,_data_segments
	ldi R24,5
	mul R24,R2
	movw R2,R0
	ldi R24,<_dolby_e_segments1
	ldi R25,>_dolby_e_segments1
	add R2,R24
	adc R3,R25
	movw R4,R2
	movw R24,R28
	adiw R24,2
	ldi R16,5
	ldi R17,0
	st -y,R25
	st -y,R24
	st -y,R5
	st -y,R4
	xcall asgnblk
	movw R24,R28
	adiw R24,2
	std y+1,R25
	std y+0,R24
	mov R18,R22
	clr R19
	add R18,R10
	adc R19,R11
	movw R16,R28
	subi R16,249  ; offset = 7
	sbci R17,255
	push R4
	push R5
	xcall _Dolby_E_Complete_Metadata_Data_Segment
	pop R5
	pop R4
	movw R24,R28
	adiw R24,7
	ldi R16,5
	ldi R17,0
	st -y,R5
	st -y,R4
	st -y,R25
	st -y,R24
	xcall asgnblk
	xjmp L16
L15:
	.dbline 194
; 		  else if (data_segment_id[data_segments] == DOLBYE_ESSENTIAL_METADATA_DATA_SEGMENT)
	ldi R24,<_data_segment_id
	ldi R25,>_data_segment_id
	lds R30,_data_segments
	clr R31
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L17
X4:
	.dbline 195
; 	   	  	 dolby_e_segments2[data_segments] = Dolby_E_Essential_Metadata_Data_Segment(&data_buffer[i], dolby_e_segments2[data_segments]);
	lds R2,_data_segments
	ldi R24,5
	mul R24,R2
	movw R2,R0
	ldi R24,<_dolby_e_segments2
	ldi R25,>_dolby_e_segments2
	add R2,R24
	adc R3,R25
	movw R4,R2
	movw R24,R28
	adiw R24,12
	ldi R16,5
	ldi R17,0
	st -y,R25
	st -y,R24
	st -y,R5
	st -y,R4
	xcall asgnblk
	movw R24,R28
	adiw R24,12
	std y+1,R25
	std y+0,R24
	mov R18,R22
	clr R19
	add R18,R10
	adc R19,R11
	movw R16,R28
	subi R16,239  ; offset = 17
	sbci R17,255
	push R4
	push R5
	xcall _Dolby_E_Essential_Metadata_Data_Segment
	pop R5
	pop R4
	movw R24,R28
	adiw R24,17
	ldi R16,5
	ldi R17,0
	st -y,R5
	st -y,R4
	st -y,R25
	st -y,R24
	xcall asgnblk
	xjmp L18
L17:
	.dbline 196
; 		  else if (data_segment_id[data_segments] == DOLBY_DIGITAL_COMPLETE_PROGRAM_METADATA_BSI)
	ldi R24,<_data_segment_id
	ldi R25,>_data_segment_id
	lds R30,_data_segments
	clr R31
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L19
X5:
	.dbline 197
; 		     dolby_ac3_segments1[data_segments] = Dolby_Digital_Complete_Program_Metadata_BSI(&data_buffer[i], dolby_ac3_segments1[data_segments]);
	lds R2,_data_segments
	ldi R24,38
	mul R24,R2
	movw R12,R0
	ldi R24,<_dolby_ac3_segments1
	ldi R25,>_dolby_ac3_segments1
	add R12,R24
	adc R13,R25
	movw R24,R28
	adiw R24,22
	ldi R16,38
	ldi R17,0
	st -y,R25
	st -y,R24
	st -y,R13
	st -y,R12
	xcall asgnblk
	movw R24,R28
	adiw R24,22
	std y+1,R25
	std y+0,R24
	mov R18,R22
	clr R19
	add R18,R10
	adc R19,R11
	movw R16,R28
	subi R16,196  ; offset = 60
	sbci R17,255
	xcall _Dolby_Digital_Complete_Program_Metadata_BSI
	movw R24,R28
	adiw R24,60
	ldi R16,38
	ldi R17,0
	st -y,R13
	st -y,R12
	st -y,R25
	st -y,R24
	xcall asgnblk
	xjmp L20
L19:
	.dbline 198
; 		  else if (data_segment_id[data_segments] == DOLBY_DIGITAL_COMPLETE_PROGRAM_METADATA_XBSI)
	ldi R24,<_data_segment_id
	ldi R25,>_data_segment_id
	lds R30,_data_segments
	clr R31
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L21
X6:
	.dbline 199
; 		     dolby_ac3_segments1[data_segments] = Dolby_Digital_Complete_Program_Metadata_XBSI(&data_buffer[i], dolby_ac3_segments1[data_segments]);
	lds R2,_data_segments
	ldi R24,38
	mul R24,R2
	movw R12,R0
	ldi R24,<_dolby_ac3_segments1
	ldi R25,>_dolby_ac3_segments1
	add R12,R24
	adc R13,R25
	movw R24,R28
	subi R24,158  ; offset = 98
	sbci R25,255
	ldi R16,38
	ldi R17,0
	st -y,R25
	st -y,R24
	st -y,R13
	st -y,R12
	xcall asgnblk
	movw R24,R28
	subi R24,158  ; offset = 98
	sbci R25,255
	std y+1,R25
	std y+0,R24
	mov R18,R22
	clr R19
	add R18,R10
	adc R19,R11
	movw R16,R28
	subi R16,120  ; offset = 136
	sbci R17,255
	xcall _Dolby_Digital_Complete_Program_Metadata_XBSI
	movw R24,R28
	subi R24,120  ; offset = 136
	sbci R25,255
	ldi R16,38
	ldi R17,0
	st -y,R13
	st -y,R12
	st -y,R25
	st -y,R24
	xcall asgnblk
	xjmp L22
L21:
	.dbline 200
; 		  else{
	.dbline 203
; 		  	 //buffer_status = NO;
; 	   	  	 //break;
; 			 dolby_ac3_segments2[data_segments] = Dolby_Digital_Essential_Program_Metadata(&data_buffer[i], dolby_ac3_segments1[data_segments]);
	lds R2,_data_segments
	ldi R24,38
	mul R24,R2
	movw R12,R0
	ldi R24,<_dolby_ac3_segments1
	ldi R25,>_dolby_ac3_segments1
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R28
	subi R24,82  ; offset = 174
	sbci R25,255
	ldi R16,38
	ldi R17,0
	st -y,R25
	st -y,R24
	st -y,R3
	st -y,R2
	xcall asgnblk
	movw R24,R28
	subi R24,82  ; offset = 174
	sbci R25,255
	std y+1,R25
	std y+0,R24
	mov R18,R22
	clr R19
	add R18,R10
	adc R19,R11
	movw R16,R28
	subi R16,44  ; offset = 212
	sbci R17,255
	xcall _Dolby_Digital_Essential_Program_Metadata
	ldi R24,<_dolby_ac3_segments2
	ldi R25,>_dolby_ac3_segments2
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R28
	subi R24,44  ; offset = 212
	sbci R25,255
	ldi R16,38
	ldi R17,0
	st -y,R3
	st -y,R2
	st -y,R25
	st -y,R24
	xcall asgnblk
	.dbline 204
; 	   	  	 }
L22:
L20:
L18:
L16:
	.dbline 206
; 
; 		  i = i + data_segment_size + 1;
	lds R2,_data_segment_size
	add R22,R2
	subi R22,255    ; addi 1
	.dbline 207
; 		  data_segments++;
	lds R24,_data_segments
	subi R24,255    ; addi 1
	sts _data_segments,R24
	.dbline 209
; 		  
; 		  }
L9:
	.dbline 170
	cpi R20,1
	brne X9
	xjmp L8
X9:
X7:
L10:
	.dbline 210
; 	}
L4:
	.dbline 159
	cpi R20,1
	brne X10
	xjmp L3
X10:
X8:
L5:
	.dbline 212
; 
;  return buffer_status;
	mov R16,R20
	.dbline -2
L2:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,61  ; offset = 250
	xjmp pop_xgsetF03C
	.dbsym r temp 12 I
	.dbsym r i 22 c
	.dbsym r buffer_status 20 c
	.dbsym r data_buffer 10 pc
	.dbend
	.dbfunc e Sync_Segment _Sync_Segment fV
;           temp -> R10,R11
;   data_buffer3 -> R16,R17
	.even
_Sync_Segment::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 216
; }
; /****************************************************************/
; void Sync_Segment(unsigned char *data_buffer3)
; {
	.dbline 217
;  int temp = 0;
	clr R10
	clr R11
	.dbline 220
;  
;  	//word size = 4 bits
; 	revision_id = ((*(data_buffer3+2)) & (BIT7|BIT6|BIT5|BIT4)) >> 4;
	movw R30,R16
	ldd R24,z+2
	andi R24,240
	swap R24
	andi R24,#0x0F
	sts _revision_id,R24
	.dbline -2
L23:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r temp 10 I
	.dbsym r data_buffer3 16 pc
	.dbend
	.dbstruct 0 5 dolby_e_metadata_parameters
	.dbfield 0 program_config c
	.dbfield 1 frame_rate c
	.dbfield 2 data_segment_unused_bits c
	.dbfield 3 calculated_checksum c
	.dbfield 4 data_segment_checksum c
	.dbend
	.dbfunc e Dolby_E_Complete_Metadata_Data_Segment _Dolby_E_Complete_Metadata_Data_Segment fS[dolby_e_metadata_parameters]
;           temp -> R12,R13
;     data_array -> R20,R21
;   data_buffer1 -> R22,R23
	.even
_Dolby_E_Complete_Metadata_Data_Segment::
	xcall push_xgsetF03C
	movw R22,R18
	movw R10,R16
	ldd R20,y+8
	ldd R21,y+9
	.dbline -1
	.dbline 279
; 	
; #ifdef ALL_DATA	
;  	   
; 	//word size = 8 bits
; 	originator_id = (((*(data_buffer3+3)) & (BIT7|BIT6|BIT5|BIT4)) >> 4) 
; 				  	| (((*(data_buffer3+2)) & (BIT0|BIT1|BIT2|BIT3)) << 4);
; 
; 	//word size = 16 bits
; 	temp = (((*(data_buffer3+3)) & (BIT3|BIT2|BIT1|BIT0))); // add 4
; 	originator_address = temp;
; 	originator_address = originator_address << 12;
; 	
; 	temp = *(data_buffer3+4);  // 8
; 	temp = temp << 4;
; 	originator_address = originator_address | temp;
; 	
; 	temp = ((*(data_buffer3+5)) & (BIT7|BIT6|BIT5|BIT4)); // 4
; 	temp = temp >> 4;
; 	originator_address = originator_address | temp;
; 
; 
; 				  	
; 	//word size = 16 bits
; 	temp = (((*(data_buffer3+5)) & (BIT3|BIT2|BIT1|BIT0)));
; 	metadata_frame_count = temp; // add 4
; 	metadata_frame_count = metadata_frame_count << 12;
; 	
; 	temp = *(data_buffer3+6); // 8
; 	temp = temp << 4;
; 	metadata_frame_count = metadata_frame_count | temp;
; 	
; 	temp = ((*(data_buffer3+7)) & (BIT7|BIT6|BIT5|BIT4)); // 4
; 	temp = temp >> 4;
; 	metadata_frame_count = metadata_frame_count | temp;
; 		
; 	/*//word size = 12 bits
; 	temp = ((*(data_buffer3+7)) & (BIT7|BIT6|BIT5|BIT4));  // 4
; 	temp = temp >> 4;
; 	sample_offset = temp;
; 	
; 	temp = *(data_buffer3+8); // 8
; 	temp = temp << 4;
; 	sample_offset = sample_offset | temp;
; 	*/
; 
; 	//reserved word size = 12 bits
; 	temp = ((*(data_buffer3+7)) & (BIT3|BIT2|BIT1|BIT0));  // 4
; 	temp = temp << 8;
; 	//sample_offset = temp;
; 	
; 	temp = *(data_buffer3+8); // 8
; 	temp = temp << 4;
; 	//sample_offset = sample_offset | temp;
; #endif
; 	   
; }
; /****************************************************************/
; struct dolby_e_metadata_parameters Dolby_E_Complete_Metadata_Data_Segment(unsigned char *data_buffer1, struct dolby_e_metadata_parameters data_array)
; {
	.dbline 283
;  int temp;
;  
;  //word size = 6 bits
;  data_array.program_config = ((*(data_buffer1)) & (BIT7|BIT6|BIT5|BIT4|BIT3|BIT2));
	movw R30,R22
	ldd R24,z+0
	andi R24,252
	movw R30,R20
	std z+0,R24
	.dbline 284
;  data_array.program_config = data_array.program_config >> 2;
	ldd R2,z+0
	lsr R2
	lsr R2
	std z+0,R2
	.dbline 287
;  
;  //word size = 4 bits
;  temp = (((*(data_buffer1)) & (BIT1|BIT0)) << 2);
	movw R30,R22
	ldd R24,z+0
	clr R25
	andi R24,3
	andi R25,0
	movw R12,R24
	lsl R12
	rol R13
	lsl R12
	rol R13
	.dbline 288
;  data_array.frame_rate = temp;
	movw R30,R20
	std z+1,R12
	.dbline 290
;  
;  temp = (((*(data_buffer1+1)) & (BIT7|BIT6)) >> 6);
	ldi R18,6
	ldi R19,0
	movw R30,R22
	ldd R16,z+1
	clr R17
	andi R16,192
	andi R17,0
	xcall asr16
	movw R12,R16
	.dbline 291
;  data_array.frame_rate = data_array.frame_rate | temp;
	movw R24,R20
	adiw R24,1
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R16
	or R3,R17
	std z+0,R2
	.dbline 374
;   
; #ifdef ALL_DATA
;  //word size = 12 bits
;  temp = (*(data_buffer1+1)) & ((BIT5|BIT4|BIT3|BIT2|BIT1|BIT0));
;  temp = temp << 7;
;  data_array.pitch_shift = temp;
;  temp = (*(data_buffer1+2)) & ((BIT7|BIT6|BIT5|BIT4|BIT3|BIT2));
;  temp = temp >> 2;
;  data_array.pitch_shift = data_array.pitch_shift | temp;
;   
;  //word size = 64 bits
;  temp = ((*(data_buffer1+2)) & (BIT1|BIT0));
;  SMPTE_time_code_MSB = temp << 8;
;  
;  temp = *(data_buffer1+3);
;  SMPTE_time_code_MSB = SMPTE_time_code_MSB | temp;
;  SMPTE_time_code_MSB = SMPTE_time_code_MSB << 8;
;  
;  temp = *(data_buffer1+4);
;  SMPTE_time_code_MSB = SMPTE_time_code_MSB | temp;
;  SMPTE_time_code_MSB = SMPTE_time_code_MSB << 8;
;  
;  temp = *(data_buffer1+5);
;  SMPTE_time_code_MSB = SMPTE_time_code_MSB | temp;
;  SMPTE_time_code_MSB = SMPTE_time_code_MSB << 6;
;  
;  temp = ((*(data_buffer1+6)) & (BIT7|BIT6|BIT5|BIT4|BIT3|BIT2));
;  temp = temp >> 2;
;  SMPTE_time_code_MSB = SMPTE_time_code_MSB | temp;
;  
;   
;  temp = ((*(data_buffer1+6)) & (BIT1|BIT0));
;  SMPTE_time_code_LSB = temp << 8;
;  
;  temp = *(data_buffer1+7);
;  SMPTE_time_code_LSB = SMPTE_time_code_LSB | temp;
;  SMPTE_time_code_LSB = SMPTE_time_code_LSB << 8;
;  
;  temp = *(data_buffer1+8);
;  SMPTE_time_code_LSB = SMPTE_time_code_LSB | temp;
;  SMPTE_time_code_LSB = SMPTE_time_code_LSB << 8;
;  
;  temp = *(data_buffer1+9);
;  SMPTE_time_code_LSB = SMPTE_time_code_LSB | temp;
;  SMPTE_time_code_LSB = SMPTE_time_code_LSB << 6;
;  
;  temp = ((*(data_buffer1+10)) & (BIT7|BIT6|BIT5|BIT4|BIT3|BIT2));
;  temp = temp >> 2;
;  SMPTE_time_code_LSB = SMPTE_time_code_LSB | temp;
;  
;  
;  data_array.SMPTE_byte7 = (SMPTE_time_code_LSB & 0x000000FF) >> 0;
;  data_array.SMPTE_byte6 = (SMPTE_time_code_LSB & 0x0000FF00) >> 8;
;  data_array.SMPTE_byte5 = (SMPTE_time_code_LSB & 0x00FF0000) >> 16;
;  data_array.SMPTE_byte4 = (SMPTE_time_code_LSB & 0xFF000000) >> 24;
;  data_array.SMPTE_byte3 = (SMPTE_time_code_MSB & 0x000000FF) >> 0;
;  data_array.SMPTE_byte2 = (SMPTE_time_code_MSB & 0x0000FF00) >> 8;
;  data_array.SMPTE_byte1 = (SMPTE_time_code_MSB & 0x00FF0000) >> 16;
;  data_array.SMPTE_byte0 = (SMPTE_time_code_MSB & 0xFF000000) >> 24;
;  
;  //word size = 8 bits
;  //reserved = *(data_buffer+10) - bits6,7 *(data_buffer+11 - bits 0-5
;  
; /* for (pgm = 0; pgm < program_count; pgm++){	// program count derived from program config
;  	 description = (*(data_buffer+11) & (BIT7|BIT6)) >> 6;
; 	 temp = (*(data_buffer+12) & (BIT5|BIT4|BIT3|BIT2|BIT1|BIT0)) << 2;
; 	 description = description | temp;
; 	 //reserved = *data_buffer+12 BIT7 BIT6
; 	 }
; 	 
;  for (ch = 0; ch < max_channels; ch++){ // max channels derived from program config
;  	 //reserved *data_buffer+13 BIT0 - BIT4
; 	 //reserved *data_buffer+13 bit5
; 	 }
; 
;  for (ch = 0; ch < max_channels: ch++){ // max channels derived from program config
;  	 //reserved *data_buffer+13 bit6 bit 7 *data_buffer +14
; 	 //reserved *data_buffer+15 *data_buffer+16 BIT0 BIT1
; 	 }
;  */
; #endif
;   
;  data_array.data_segment_checksum = *(data_buffer1+data_segment_size);
	lds R30,_data_segment_size
	clr R31
	add R30,R22
	adc R31,R23
	ldd R2,z+0
	movw R30,R20
	std z+4,R2
	.dbline 375
;  data_array.calculated_checksum = Data_Segment_Checksum(&data_buffer1[0]);
	movw R16,R22
	xcall _Data_Segment_Checksum
	movw R30,R20
	std z+3,R16
	.dbline 377
;  
;  return data_array;
	ldi R16,5
	ldi R17,0
	st -y,R11
	st -y,R10
	st -y,R31
	st -y,R30
	xcall asgnblk
	.dbline -2
L24:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r temp 12 I
	.dbsym r data_array 20 pS[dolby_e_metadata_parameters]
	.dbsym r data_buffer1 22 pc
	.dbend
	.dbfunc e Dolby_E_Essential_Metadata_Data_Segment _Dolby_E_Essential_Metadata_Data_Segment fS[dolby_e_metadata_parameters]
;           temp -> R12,R13
;     data_array -> R20,R21
;   data_buffer1 -> R22,R23
	.even
_Dolby_E_Essential_Metadata_Data_Segment::
	xcall push_xgsetF03C
	movw R22,R18
	movw R10,R16
	ldd R20,y+8
	ldd R21,y+9
	.dbline -1
	.dbline 382
;  
; }
; /****************************************************************/
; struct dolby_e_metadata_parameters Dolby_E_Essential_Metadata_Data_Segment(unsigned char *data_buffer1, struct dolby_e_metadata_parameters data_array)
; {
	.dbline 386
;  int temp;
;  
;  //word size = 6 bits
;  data_array.program_config = ((*(data_buffer1)) & (BIT7|BIT6|BIT5|BIT4|BIT3|BIT2));
	movw R30,R22
	ldd R24,z+0
	andi R24,252
	movw R30,R20
	std z+0,R24
	.dbline 387
;  data_array.program_config = data_array.program_config >> 2;
	ldd R2,z+0
	lsr R2
	lsr R2
	std z+0,R2
	.dbline 390
;  
;  //word size = 4 bits
;  temp = (((*(data_buffer1)) & (BIT1|BIT0)) << 2);
	movw R30,R22
	ldd R24,z+0
	clr R25
	andi R24,3
	andi R25,0
	movw R12,R24
	lsl R12
	rol R13
	lsl R12
	rol R13
	.dbline 391
;  data_array.frame_rate = temp;
	movw R30,R20
	std z+1,R12
	.dbline 393
;  
;  temp = (((*(data_buffer1+1)) & (BIT7|BIT6)) >> 6);
	ldi R18,6
	ldi R19,0
	movw R30,R22
	ldd R16,z+1
	clr R17
	andi R16,192
	andi R17,0
	xcall asr16
	movw R12,R16
	.dbline 394
;  data_array.frame_rate = data_array.frame_rate | temp;
	movw R24,R20
	adiw R24,1
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R16
	or R3,R17
	std z+0,R2
	.dbline 409
; 
; #ifdef ALL_DATA
;  //word size = 12 bits
;  temp = (*(data_buffer1+1)) & ((BIT5|BIT4|BIT3|BIT2|BIT1|BIT0));
;  temp = temp << 7;
;  data_array.pitch_shift = temp;
;  temp = (*(data_buffer1+2)) & ((BIT7|BIT6|BIT5|BIT4|BIT3|BIT2));
;  temp = temp >> 2;
;  data_array.pitch_shift = data_array.pitch_shift | temp;
;   
;  data_array.data_segment_checksum = *(data_buffer1+data_segment_size);
;  data_array.calculated_checksum = Data_Segment_Checksum(&data_buffer1[0]);
; #endif
;  
;  return data_array;
	ldi R16,5
	ldi R17,0
	st -y,R11
	st -y,R10
	st -y,R21
	st -y,R20
	xcall asgnblk
	.dbline -2
L26:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r temp 12 I
	.dbsym r data_array 20 pS[dolby_e_metadata_parameters]
	.dbsym r data_buffer1 22 pc
	.dbend
	.dbstruct 0 38 dolby_ac3_metadata_parameters
	.dbfield 0 ac3_program_id c
	.dbfield 1 ac3_datarate c
	.dbfield 2 ac3_bsmod c
	.dbfield 3 ac3_acmod c
	.dbfield 4 ac3_cmixlev c
	.dbfield 5 ac3_surmixlev c
	.dbfield 6 ac3_dsurmod c
	.dbfield 7 ac3_lfeon c
	.dbfield 8 ac3_dialnorm c
	.dbfield 9 ac3_langcode c
	.dbfield 10 ac3_langcod c
	.dbfield 11 ac3_audprodie c
	.dbfield 12 ac3_mixlevel c
	.dbfield 13 ac3_roomtyp c
	.dbfield 14 ac3_copyrightb c
	.dbfield 15 ac3_origbs c
	.dbfield 16 ac3_xbsi1e c
	.dbfield 17 ac3_dmixmod c
	.dbfield 18 ac3_ltrtcmixlev c
	.dbfield 19 ac3_ltrtsurmixlev c
	.dbfield 20 ac3_lorocmixlev c
	.dbfield 21 ac3_lorosurmixlev c
	.dbfield 22 ac3_compre c
	.dbfield 23 ac3_compr1 c
	.dbfield 24 ac3_compr2 c
	.dbfield 25 ac3_dynrnge c
	.dbfield 26 ac3_dynrng1 c
	.dbfield 27 ac3_dynrng2 c
	.dbfield 28 ac3_dynrng3 c
	.dbfield 29 ac3_dynrng4 c
	.dbfield 30 ac3_dynrng5 c
	.dbfield 31 ac3_dynrng6 c
	.dbfield 32 ac3_dynrng7 c
	.dbfield 33 ac3_dynrng8 c
	.dbfield 34 ac3_addbsie c
	.dbfield 35 data_segment_unused_bits c
	.dbfield 36 calculated_checksum c
	.dbfield 37 data_segment_checksum c
	.dbend
	.dbfunc e Dolby_Digital_Complete_Program_Metadata_XBSI _Dolby_Digital_Complete_Program_Metadata_XBSI fS[dolby_ac3_metadata_parameters]
;           temp -> R14,R15
;     data_array -> R20,R21
;   data_buffer1 -> R22,R23
	.even
_Dolby_Digital_Complete_Program_Metadata_XBSI::
	xcall push_xgsetF0FC
	movw R22,R18
	movw R10,R16
	ldd R20,y+10
	ldd R21,y+11
	.dbline -1
	.dbline 414
;  
; }
; /****************************************************************/
; struct dolby_ac3_metadata_parameters Dolby_Digital_Complete_Program_Metadata_XBSI(unsigned char *data_buffer1, struct dolby_ac3_metadata_parameters data_array)
; {
	.dbline 418
;  int temp;
; 
;  //word size = 5 bits
;  data_array.ac3_program_id = ((*(data_buffer1)) & (BIT7|BIT6|BIT5|BIT4|BIT3));
	movw R30,R22
	ldd R24,z+0
	andi R24,248
	movw R30,R20
	std z+0,R24
	.dbline 419
;  data_array.ac3_program_id = data_array.ac3_program_id >> 2;
	ldd R2,z+0
	lsr R2
	lsr R2
	std z+0,R2
	.dbline 422
;  
;  //word size = 5 bits
;  data_array.ac3_datarate = ((*data_buffer1) & (BIT2|BIT1|BIT0)) << 2;
	movw R30,R22
	ldd R24,z+0
	andi R24,7
	lsl R24
	lsl R24
	movw R30,R20
	std z+1,R24
	.dbline 423
;  temp = ((*(data_buffer1+1) & (BIT7|BIT6)) >> 6);
	ldi R18,6
	ldi R19,0
	movw R30,R22
	ldd R16,z+1
	clr R17
	andi R16,192
	andi R17,0
	xcall asr16
	.dbline 424
;  data_array.ac3_datarate = data_array.ac3_datarate | temp;
	movw R24,R20
	adiw R24,1
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R16
	or R3,R17
	std z+0,R2
	.dbline 427
;  
;  //word size = 3 bits
;  data_array.ac3_bsmod = (*(data_buffer1+1) & (BIT5|BIT4|BIT3)) >> 3;
	movw R30,R22
	ldd R24,z+1
	andi R24,56
	lsr R24
	lsr R24
	lsr R24
	movw R30,R20
	std z+2,R24
	.dbline 430
;  
;  //word size = 3 bits
;  data_array.ac3_acmod = (*(data_buffer1+1) & (BIT2|BIT1|BIT0));
	movw R30,R22
	ldd R24,z+1
	andi R24,7
	movw R30,R20
	std z+3,R24
	.dbline 433
;  
;  //word size = 2 bits
;  data_array.ac3_cmixlev = (*(data_buffer1+2) & (BIT7|BIT6)) >> 6;
	movw R30,R22
	ldd R24,z+2
	andi R24,192
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	movw R30,R20
	std z+4,R24
	.dbline 436
;  
;  //word size = 2 bits
;  data_array.ac3_surmixlev = (*(data_buffer1+2) & (BIT5|BIT4)) >> 4;
	movw R30,R22
	ldd R24,z+2
	andi R24,48
	swap R24
	andi R24,#0x0F
	movw R30,R20
	std z+5,R24
	.dbline 439
;  
;  //word size = 2 bits
;  data_array.ac3_dsurmod = (*(data_buffer1+2) & (BIT3|BIT2)) >> 2;
	movw R30,R22
	ldd R24,z+2
	andi R24,12
	lsr R24
	lsr R24
	movw R30,R20
	std z+6,R24
	.dbline 442
;  
;  //word size = 1 bit
;  data_array.ac3_lfeon = (*(data_buffer1+2) & (BIT1)) >> 1;
	movw R30,R22
	ldd R24,z+2
	andi R24,2
	lsr R24
	movw R30,R20
	std z+7,R24
	.dbline 445
;  
;  //word size = 5 bits
;  data_array.ac3_dialnorm = (*(data_buffer1+2) & (BIT0)) << 4;
	movw R30,R22
	ldd R24,z+2
	andi R24,1
	andi R24,#0x0F
	swap R24
	movw R30,R20
	std z+8,R24
	.dbline 446
;  temp = (*(data_buffer1+3) & (BIT7|BIT6|BIT5|BIT4)) >> 4;
	movw R30,R22
	ldd R24,z+3
	clr R25
	andi R24,240
	andi R25,0
	movw R14,R24
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	.dbline 447
;  data_array.ac3_dialnorm = data_array.ac3_dialnorm | temp;
	movw R24,R20
	adiw R24,8
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R14
	or R3,R15
	std z+0,R2
	.dbline 450
;  
;  //word size = 1 bit
;  data_array.ac3_langcode = (*(data_buffer1+3) & (BIT3)) >> 3;
	movw R30,R22
	ldd R24,z+3
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	movw R30,R20
	std z+9,R24
	.dbline 453
;  
;  //word size = 8 bits
;  data_array.ac3_langcod = (*(data_buffer1+3) & (BIT2|BIT1|BIT0)) << 5;
	movw R30,R22
	ldd R24,z+3
	andi R24,7
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	movw R30,R20
	std z+10,R24
	.dbline 454
;  temp = (*(data_buffer1+4) & (BIT7|BIT6|BIT5|BIT4|BIT3)) << 3;
	movw R30,R22
	ldd R24,z+4
	clr R25
	andi R24,248
	andi R25,0
	movw R14,R24
	lsl R14
	rol R15
	lsl R14
	rol R15
	lsl R14
	rol R15
	.dbline 455
;  data_array.ac3_langcod = data_array.ac3_langcod | temp;
	movw R24,R20
	adiw R24,10
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R14
	or R3,R15
	std z+0,R2
	.dbline 458
;  
;  //word size = 1 bit
;  data_array.ac3_audprodie = (*(data_buffer1+4) & (BIT2)) >> 2;
	movw R30,R22
	ldd R24,z+4
	andi R24,4
	lsr R24
	lsr R24
	movw R30,R20
	std z+11,R24
	.dbline 461
;  
;  //word size = 5 bits
;  data_array.ac3_mixlevel = (*(data_buffer1+4) & (BIT1|BIT0)) << 3;
	movw R30,R22
	ldd R24,z+4
	andi R24,3
	lsl R24
	lsl R24
	lsl R24
	movw R30,R20
	std z+12,R24
	.dbline 462
;  temp = (*(data_buffer1+5) & (BIT7|BIT6|BIT5)) >> 5;
	ldi R18,5
	ldi R19,0
	movw R30,R22
	ldd R16,z+5
	clr R17
	andi R16,224
	andi R17,0
	xcall asr16
	.dbline 463
;  data_array.ac3_mixlevel = data_array.ac3_mixlevel | temp;
	movw R24,R20
	adiw R24,12
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R16
	or R3,R17
	std z+0,R2
	.dbline 466
;  
;  //word size = 2 bits
;  data_array.ac3_roomtyp = (*(data_buffer1+5) & (BIT4|BIT3)) >> 3;
	movw R30,R22
	ldd R24,z+5
	andi R24,24
	lsr R24
	lsr R24
	lsr R24
	movw R30,R20
	std z+13,R24
	.dbline 469
;   
;  //word size = 1 bit
;  data_array.ac3_copyrightb = (*(data_buffer1+5) & (BIT2)) >> 2;
	movw R30,R22
	ldd R24,z+5
	andi R24,4
	lsr R24
	lsr R24
	movw R30,R20
	std z+14,R24
	.dbline 472
;  
;  //word size = 1 bit
;  data_array.ac3_origbs = (*(data_buffer1+5) & (BIT1)) >> 1;
	movw R30,R22
	ldd R24,z+5
	andi R24,2
	lsr R24
	movw R30,R20
	std z+15,R24
	.dbline 475
;  
;  //word size = 1 bit
;  data_array.ac3_xbsi1e = (*(data_buffer1+5) & (BIT0));
	movw R30,R22
	ldd R24,z+5
	andi R24,1
	movw R30,R20
	std z+16,R24
	.dbline 478
;  
;  //word size = 2 bits
;  data_array.ac3_dmixmod = (*(data_buffer1+6) & (BIT7|BIT6)) >> 6;
	movw R30,R22
	ldd R24,z+6
	andi R24,192
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	movw R30,R20
	std z+17,R24
	.dbline 481
;  
;  //word size = 3 bits
;  data_array.ac3_ltrtcmixlev = (*(data_buffer1+6) & (BIT5|BIT4|BIT3)) >> 3;
	movw R30,R22
	ldd R24,z+6
	andi R24,56
	lsr R24
	lsr R24
	lsr R24
	movw R30,R20
	std z+18,R24
	.dbline 484
;  
;  //word size = 3 bits
;  data_array.ac3_ltrtsurmixlev = (*(data_buffer1+6) & (BIT2|BIT1|BIT0)) >> 0;
	movw R30,R22
	ldd R24,z+6
	andi R24,7
	movw R30,R20
	std z+19,R24
	.dbline 487
;  
;  //word size = 3 bits
;  data_array.ac3_lorocmixlev = (*(data_buffer1+7) & (BIT7|BIT6|BIT5)) << 5;
	movw R30,R22
	ldd R24,z+7
	andi R24,224
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	movw R30,R20
	std z+20,R24
	.dbline 490
;  
;  //word size = 3 bits
;  data_array.ac3_lorosurmixlev = (*(data_buffer1+7) & (BIT4|BIT3|BIT2)) >> 2;
	movw R30,R22
	ldd R24,z+7
	andi R24,28
	lsr R24
	lsr R24
	movw R30,R20
	std z+21,R24
	.dbline 536
; 
; #ifdef ALL_DATA
;  //word size = 1 bit
;  data_array.ac3_xbsi2e = (*(data_buffer1+7) & (BIT1)) >> 1;
;   
;  //word size = 2 bits
;  data_array.ac3_dsurexmod = (*(data_buffer1+7) & (BIT0));
;  temp = data_array.ac3_dsurexmod << 1;
;  data_array.ac3_dsurexmod = (*(data_buffer1+8) & (BIT7)) >> 7;
;  data_array.ac3_dsurexmod = temp | data_array.ac3_dsurexmod;
;  
;  //word size = 2 bits
;  data_array.ac3_dheadphonmod = (*(data_buffer1+8) & (BIT6|BIT5)) >> 5;
;  
;  //word size = 1 bit
;  data_array.ac3_adconvtyp = (*(data_buffer1+8) & (BIT4)) >> 4;
;  
;  //reserved word size = 8 bits (ac3_xbsi2)
;  temp = (*(data_buffer1+8) & (BIT3|BIT2|BIT1|BIT0));
;  temp = (*(data_buffer1+9) & (BIT7|BIT6|BIT5|BIT4));
;  
;  //word size = 1 bit (ac3_encinfo)
;  temp = (*(data_buffer1+9) & BIT3);
;  
;  //word size = 1 bit
;  data_array.ac3_hpfon = (*(data_buffer1+9) & (BIT2)) >> 2;
;  
;  //word size = 1 bit
;  data_array.ac3_bwlpfon = (*(data_buffer1+9) & (BIT1)) >> 1;
;  
;  //word size = 1 bit
;  data_array.ac3_lfelpfon = (*(data_buffer1+9) & (BIT0)) >> 0;
;  
;  //word size = 1 bit
;  data_array.ac3_sur90on = (*(data_buffer1+10) & (BIT7)) >> 7;
;  
;  //word size = 1 bit
;  data_array.ac3_suratton = (*(data_buffer1+10) & (BIT6)) >> 6;
;  
;  //word size = 1 bit
;  data_array.ac3_rfpremphon = (*(data_buffer1+10) & (BIT5)) >> 5;
; 
; #endif
;  
;  //word size = 1 bit
;  data_array.ac3_compre = (*(data_buffer1+10) & (BIT4)) >> 4;
	movw R30,R22
	ldd R24,z+10
	andi R24,16
	swap R24
	andi R24,#0x0F
	movw R30,R20
	std z+22,R24
	.dbline 539
;  
;  //word size = 8 bits 
;  data_array.ac3_compr1 = (*(data_buffer1+10) & (BIT3|BIT2|BIT1|BIT0)) << 4;
	movw R30,R22
	ldd R24,z+10
	andi R24,15
	andi R24,#0x0F
	swap R24
	movw R30,R20
	std z+23,R24
	.dbline 540
;  temp = (*(data_buffer1+11) & (BIT7|BIT6|BIT5|BIT4)) >> 4;
	movw R30,R22
	ldd R24,z+11
	clr R25
	andi R24,240
	andi R25,0
	movw R14,R24
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	.dbline 541
;  data_array.ac3_compr1 = data_array.ac3_compr1 | temp;
	movw R24,R20
	adiw R24,23
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R14
	or R3,R15
	std z+0,R2
	.dbline 544
;  
;  //word size = 1 bit
;  data_array.ac3_dynrnge = (*(data_buffer1+11) & (BIT3)) >> 6;
	movw R30,R22
	ldd R24,z+11
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	movw R30,R20
	std z+25,R24
	.dbline 547
;  
;  //word size = 8 bits
;  data_array.ac3_dynrng1 = (*(data_buffer1+11) & (BIT2|BIT1|BIT0)) << 5;
	movw R30,R22
	ldd R24,z+11
	andi R24,7
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	movw R30,R20
	std z+26,R24
	.dbline 548
;  temp = (*(data_buffer1+12) & (BIT7|BIT6|BIT5|BIT4|BIT3)) >> 3;
	movw R30,R22
	ldd R24,z+12
	clr R25
	andi R24,248
	andi R25,0
	movw R14,R24
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	.dbline 549
;  data_array.ac3_dynrng1 = data_array.ac3_dynrng1 | temp;
	movw R24,R20
	adiw R24,26
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R14
	or R3,R15
	std z+0,R2
	.dbline 552
;  
;  //word size = 8 bits
;  data_array.ac3_dynrng2 = (*(data_buffer1+12) & (BIT2|BIT1|BIT0)) << 5;
	movw R30,R22
	ldd R24,z+12
	andi R24,7
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	movw R30,R20
	std z+27,R24
	.dbline 553
;  temp = (*(data_buffer1+13) & (BIT7|BIT6|BIT5|BIT4|BIT3)) >> 3;
	movw R30,R22
	ldd R24,z+13
	clr R25
	andi R24,248
	andi R25,0
	movw R14,R24
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	.dbline 554
;  data_array.ac3_dynrng2 = data_array.ac3_dynrng2 | temp;
	movw R24,R20
	adiw R24,27
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R14
	or R3,R15
	std z+0,R2
	.dbline 557
;  
;  //word size = 8 bits
;  data_array.ac3_dynrng3 = (*(data_buffer1+13) & (BIT2|BIT1|BIT0)) << 5;
	movw R30,R22
	ldd R24,z+13
	andi R24,7
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	movw R30,R20
	std z+28,R24
	.dbline 558
;  temp = (*(data_buffer1+14) & (BIT7|BIT6|BIT5|BIT4|BIT3)) >> 3;
	movw R30,R22
	ldd R24,z+14
	clr R25
	andi R24,248
	andi R25,0
	movw R14,R24
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	.dbline 559
;  data_array.ac3_dynrng3 = data_array.ac3_dynrng3 | temp;
	movw R24,R20
	adiw R24,28
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R14
	or R3,R15
	std z+0,R2
	.dbline 562
;  
;  //word size = 8 bits
;  data_array.ac3_dynrng4 = (*(data_buffer1+14) & (BIT2|BIT1|BIT0)) << 5;
	movw R30,R22
	ldd R24,z+14
	andi R24,7
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	movw R30,R20
	std z+29,R24
	.dbline 563
;  temp = (*(data_buffer1+15) & (BIT7|BIT6|BIT5|BIT4|BIT3)) >> 3;
	movw R30,R22
	ldd R24,z+15
	clr R25
	andi R24,248
	andi R25,0
	movw R14,R24
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	.dbline 564
;  data_array.ac3_dynrng4 = data_array.ac3_dynrng4 | temp;
	movw R24,R20
	adiw R24,29
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R14
	or R3,R15
	std z+0,R2
	.dbline 567
;  
;  //reserved word size = 1 bit (ac3_addbsie)
;  data_array.ac3_addbsie = (*(data_buffer1+15)  & (BIT2)) >> 2;
	movw R30,R22
	ldd R24,z+15
	andi R24,4
	lsr R24
	lsr R24
	movw R30,R20
	std z+34,R24
	.dbline 576
; 
; #ifdef ALL_DATA
;  data_array.ac3_timecod1e = 0;
;  data_array.ac3_timecod1 = 0;
;  data_array.ac3_timecod2e = 0;
;  data_array.ac3_timecod2 = 0;
; #endif
;   
;  data_array.data_segment_checksum = *(data_buffer1+data_segment_size);
	lds R30,_data_segment_size
	clr R31
	add R30,R22
	adc R31,R23
	ldd R2,z+0
	movw R30,R20
	std z+37,R2
	.dbline 577
;  data_array.calculated_checksum = Data_Segment_Checksum(&data_buffer1[0]);
	movw R16,R22
	xcall _Data_Segment_Checksum
	mov R12,R16
	movw R30,R20
	std z+36,R12
	.dbline 579
;  
;  return data_array;
	ldi R16,38
	ldi R17,0
	st -y,R11
	st -y,R10
	st -y,R31
	st -y,R30
	xcall asgnblk
	.dbline -2
L28:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r temp 14 I
	.dbsym r data_array 20 pS[dolby_ac3_metadata_parameters]
	.dbsym r data_buffer1 22 pc
	.dbend
	.dbfunc e Dolby_Digital_Complete_Program_Metadata_BSI _Dolby_Digital_Complete_Program_Metadata_BSI fS[dolby_ac3_metadata_parameters]
;           temp -> R14,R15
;     data_array -> R20,R21
;   data_buffer1 -> R22,R23
	.even
_Dolby_Digital_Complete_Program_Metadata_BSI::
	xcall push_xgsetF0FC
	movw R22,R18
	movw R10,R16
	ldd R20,y+10
	ldd R21,y+11
	.dbline -1
	.dbline 584
;  
; }
; /****************************************************************/
; struct dolby_ac3_metadata_parameters Dolby_Digital_Complete_Program_Metadata_BSI(unsigned char *data_buffer1, struct dolby_ac3_metadata_parameters data_array)
; {
	.dbline 588
;  int temp;
; 
;   //word size = 5 bits
;  data_array.ac3_program_id = ((*(data_buffer1)) & (BIT7|BIT6|BIT5|BIT4|BIT3));
	movw R30,R22
	ldd R24,z+0
	andi R24,248
	movw R30,R20
	std z+0,R24
	.dbline 589
;  data_array.ac3_program_id = data_array.ac3_program_id >> 2;
	ldd R2,z+0
	lsr R2
	lsr R2
	std z+0,R2
	.dbline 592
;  
;  //reserved word size = 5 bits (ac3_datarate)
;  data_array.ac3_datarate = ((*data_buffer1) & (BIT2|BIT1|BIT0)) << 2;
	movw R30,R22
	ldd R24,z+0
	andi R24,7
	lsl R24
	lsl R24
	movw R30,R20
	std z+1,R24
	.dbline 593
;  temp = ((*(data_buffer1+1) & (BIT7|BIT6)) >> 6);
	ldi R18,6
	ldi R19,0
	movw R30,R22
	ldd R16,z+1
	clr R17
	andi R16,192
	andi R17,0
	xcall asr16
	.dbline 594
;  data_array.ac3_datarate = data_array.ac3_datarate | temp;
	movw R24,R20
	adiw R24,1
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R16
	or R3,R17
	std z+0,R2
	.dbline 597
;  
;  //word size = 3 bits
;  data_array.ac3_bsmod = (*(data_buffer1+1) & (BIT5|BIT4|BIT3)) >> 3;
	movw R30,R22
	ldd R24,z+1
	andi R24,56
	lsr R24
	lsr R24
	lsr R24
	movw R30,R20
	std z+2,R24
	.dbline 600
;  
;  //word size = 3 bits
;  data_array.ac3_acmod = (*(data_buffer1+1) & (BIT2|BIT1|BIT0));
	movw R30,R22
	ldd R24,z+1
	andi R24,7
	movw R30,R20
	std z+3,R24
	.dbline 603
;  
;  //word size = 2 bits
;  data_array.ac3_cmixlev = (*(data_buffer1+2) & (BIT7|BIT6)) >> 6;
	movw R30,R22
	ldd R24,z+2
	andi R24,192
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	movw R30,R20
	std z+4,R24
	.dbline 606
;  
;  //word size = 2 bits
;  data_array.ac3_surmixlev = (*(data_buffer1+2) & (BIT5|BIT4)) >> 4;
	movw R30,R22
	ldd R24,z+2
	andi R24,48
	swap R24
	andi R24,#0x0F
	movw R30,R20
	std z+5,R24
	.dbline 609
;  
;  //word size = 2 bits
;  data_array.ac3_dsurmod = (*(data_buffer1+2) & (BIT3|BIT2)) >> 2;
	movw R30,R22
	ldd R24,z+2
	andi R24,12
	lsr R24
	lsr R24
	movw R30,R20
	std z+6,R24
	.dbline 612
;  
;  //word size = 1 bit
;  data_array.ac3_lfeon = (*(data_buffer1+2) & (BIT1)) >> 1;
	movw R30,R22
	ldd R24,z+2
	andi R24,2
	lsr R24
	movw R30,R20
	std z+7,R24
	.dbline 615
;  
;  //word size = 5 bits
;  data_array.ac3_dialnorm = (*(data_buffer1+2) & (BIT0)) << 4;
	movw R30,R22
	ldd R24,z+2
	andi R24,1
	andi R24,#0x0F
	swap R24
	movw R30,R20
	std z+8,R24
	.dbline 616
;  temp = (*(data_buffer1+3) & (BIT7|BIT6|BIT5|BIT4)) >> 4;
	movw R30,R22
	ldd R24,z+3
	clr R25
	andi R24,240
	andi R25,0
	movw R14,R24
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	.dbline 617
;  data_array.ac3_dialnorm = data_array.ac3_dialnorm | temp;
	movw R24,R20
	adiw R24,8
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R14
	or R3,R15
	std z+0,R2
	.dbline 620
; 
;  //word size = 1 bit
;  data_array.ac3_langcode = (*(data_buffer1+3) & (BIT3)) >> 3;
	movw R30,R22
	ldd R24,z+3
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	movw R30,R20
	std z+9,R24
	.dbline 623
;  
;  //word size = 8 bits
;  data_array.ac3_langcod = (*(data_buffer1+3) & (BIT2|BIT1|BIT0)) << 5;
	movw R30,R22
	ldd R24,z+3
	andi R24,7
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	movw R30,R20
	std z+10,R24
	.dbline 624
;  temp = (*(data_buffer1+4) & (BIT7|BIT6|BIT5|BIT4|BIT3)) << 3;
	movw R30,R22
	ldd R24,z+4
	clr R25
	andi R24,248
	andi R25,0
	movw R14,R24
	lsl R14
	rol R15
	lsl R14
	rol R15
	lsl R14
	rol R15
	.dbline 625
;  data_array.ac3_langcod = data_array.ac3_langcod | temp;
	movw R24,R20
	adiw R24,10
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R14
	or R3,R15
	std z+0,R2
	.dbline 628
;  
;  //word size = 1 bit
;  data_array.ac3_audprodie = (*(data_buffer1+4) & (BIT2)) >> 2;
	movw R30,R22
	ldd R24,z+4
	andi R24,4
	lsr R24
	lsr R24
	movw R30,R20
	std z+11,R24
	.dbline 631
;  
;  //word size = 5 bits
;  data_array.ac3_mixlevel = (*(data_buffer1+4) & (BIT1|BIT0)) << 3;
	movw R30,R22
	ldd R24,z+4
	andi R24,3
	lsl R24
	lsl R24
	lsl R24
	movw R30,R20
	std z+12,R24
	.dbline 632
;  temp = (*(data_buffer1+5) & (BIT7|BIT6|BIT5)) >> 5;
	ldi R18,5
	ldi R19,0
	movw R30,R22
	ldd R16,z+5
	clr R17
	andi R16,224
	andi R17,0
	xcall asr16
	.dbline 633
;  data_array.ac3_mixlevel = data_array.ac3_mixlevel | temp;
	movw R24,R20
	adiw R24,12
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R16
	or R3,R17
	std z+0,R2
	.dbline 636
;  
;  //word size = 2 bits
;  data_array.ac3_roomtyp = (*(data_buffer1+5) & (BIT4|BIT3)) >> 3;
	movw R30,R22
	ldd R24,z+5
	andi R24,24
	lsr R24
	lsr R24
	lsr R24
	movw R30,R20
	std z+13,R24
	.dbline 639
;   
;  //word size = 1 bit
;  data_array.ac3_copyrightb = (*(data_buffer1+5) & (BIT2)) >> 2;
	movw R30,R22
	ldd R24,z+5
	andi R24,4
	lsr R24
	lsr R24
	movw R30,R20
	std z+14,R24
	.dbline 642
;  
;  //word size = 1 bit
;  data_array.ac3_origbs = (*(data_buffer1+5) & (BIT1)) >> 1;
	movw R30,R22
	ldd R24,z+5
	andi R24,2
	lsr R24
	movw R30,R20
	std z+15,R24
	.dbline 645
;  
;  //word size = 1 bit
;  data_array.ac3_xbsi1e = 0;
	clr R2
	std z+16,R2
	.dbline 690
; 
; #ifdef ALL_DATA
; 
;  //word size = 1 bit
;  data_array.ac3_xbsi2e = 0;
;  
;  //word size = 1 bit
;  data_array.ac3_timecod1e = (*(data_buffer1+5) & (BIT0));
;  
;  //word size = 14 bits
;  data_array.ac3_timecod1 = (*(data_buffer1+6)) << 6;
;  data_array.ac3_timecod1 = data_array.ac3_timecod1 | (*(data_buffer1+7) & (BIT7|BIT6|BIT5|BIT4|BIT3|BIT2)) >> 2;
;  
;  //word size = 1 bit
;  data_array.ac3_timecod2e = (*(data_buffer1+7) & (BIT1));
;  
;  //word size = 14 bits
;  data_array.ac3_timecod2 = (*(data_buffer1+7) & (BIT0)) << 8;
;  data_array.ac3_timecod2 = data_array.ac3_timecod2 | (*(data_buffer1+8));
;  data_array.ac3_timecod2 = data_array.ac3_timecod2 << 5;
;  temp = (*(data_buffer1+9) & (BIT7|BIT6|BIT5|BIT4|BIT3)) >> 3;
;  data_array.ac3_timecod2 = data_array.ac3_timecod2 | temp;
;  
;  //word size = 1 bit
;  data_array.ac3_hpfon = (*(data_buffer1+9) & (BIT5)) >> 5;
;  
;  //word size = 1 bit
;  data_array.ac3_bwlpfon = (*(data_buffer1+9) & (BIT4)) >> 4;
;  
;  //word size = 1 bit
;  data_array.ac3_lfelpfon = (*(data_buffer1+9) & (BIT3)) >> 3;
;  
;  //word size = 1 bit
;  data_array.ac3_sur90on = (*(data_buffer1+9) & (BIT2)) >> 2;
;  
;  //word size = 1 bit
;  data_array.ac3_suratton = (*(data_buffer1+9) & (BIT1)) >> 1;
;  
;  //word size = 1 bit
;  data_array.ac3_rfpremphon = (*(data_buffer1+9) & (BIT0));
; 
; #endif
;  
;  //word size = 1 bit
;  data_array.ac3_compre = (*(data_buffer1+10) & (BIT7)) >> 7;
	movw R30,R22
	ldd R24,z+10
	andi R24,128
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	movw R30,R20
	std z+22,R24
	.dbline 693
;  
;  //word size = 8 bits 
;  data_array.ac3_compr1 = (*(data_buffer1+10) & (BIT6|BIT5|BIT4|BIT3|BIT2|BIT1|BIT0)) >> 1;
	movw R30,R22
	ldd R24,z+10
	andi R24,127
	lsr R24
	movw R30,R20
	std z+23,R24
	.dbline 694
;  temp = (*(data_buffer1+11) & (BIT7)) >> 7;
	ldi R18,7
	ldi R19,0
	movw R30,R22
	ldd R16,z+11
	clr R17
	andi R16,128
	andi R17,0
	xcall asr16
	.dbline 695
;  data_array.ac3_compr1 = data_array.ac3_compr1 | temp;
	movw R24,R20
	adiw R24,23
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R16
	or R3,R17
	std z+0,R2
	.dbline 698
;  
;  //word size = 1 bit
;  data_array.ac3_dynrnge = (*(data_buffer1+11) & (BIT6)) >> 6;
	movw R30,R22
	ldd R24,z+11
	andi R24,64
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	movw R30,R20
	std z+25,R24
	.dbline 701
;  
;  //word size = 8 bits
;  data_array.ac3_dynrng1 = (*(data_buffer1+11) & (BIT5|BIT4|BIT3|BIT2|BIT1|BIT0)) << 2;
	movw R30,R22
	ldd R24,z+11
	andi R24,63
	lsl R24
	lsl R24
	movw R30,R20
	std z+26,R24
	.dbline 702
;  temp = (*(data_buffer1+11) & (BIT7|BIT6)) >> 6;
	ldi R18,6
	ldi R19,0
	movw R30,R22
	ldd R16,z+11
	clr R17
	andi R16,192
	andi R17,0
	xcall asr16
	.dbline 703
;  data_array.ac3_dynrng1 = data_array.ac3_dynrng1 | temp;
	movw R24,R20
	adiw R24,26
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R16
	or R3,R17
	std z+0,R2
	.dbline 706
;  
;  //word size = 8 bits
;  data_array.ac3_dynrng2 = (*(data_buffer1+12) & (BIT5|BIT4|BIT3|BIT2|BIT1|BIT0)) << 2;
	movw R30,R22
	ldd R24,z+12
	andi R24,63
	lsl R24
	lsl R24
	movw R30,R20
	std z+27,R24
	.dbline 707
;  temp = (*(data_buffer1+13) & (BIT7|BIT6)) >> 6;
	ldi R18,6
	ldi R19,0
	movw R30,R22
	ldd R16,z+13
	clr R17
	andi R16,192
	andi R17,0
	xcall asr16
	.dbline 708
;  data_array.ac3_dynrng2 = data_array.ac3_dynrng2 | temp;
	movw R24,R20
	adiw R24,27
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R16
	or R3,R17
	std z+0,R2
	.dbline 711
;  
;  //word size = 8 bits
;  data_array.ac3_dynrng3 = (*(data_buffer1+13) & (BIT5|BIT4|BIT3|BIT2|BIT1|BIT0)) << 2;
	movw R30,R22
	ldd R24,z+13
	andi R24,63
	lsl R24
	lsl R24
	movw R30,R20
	std z+28,R24
	.dbline 712
;  temp = (*(data_buffer1+14) & (BIT7|BIT6)) >> 6;
	ldi R18,6
	ldi R19,0
	movw R30,R22
	ldd R16,z+14
	clr R17
	andi R16,192
	andi R17,0
	xcall asr16
	.dbline 713
;  data_array.ac3_dynrng3 = data_array.ac3_dynrng3 | temp;
	movw R24,R20
	adiw R24,28
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R16
	or R3,R17
	std z+0,R2
	.dbline 716
;  
;  //word size = 8 bits
;  data_array.ac3_dynrng4 = (*(data_buffer1+14) & (BIT5|BIT4|BIT3|BIT2|BIT1|BIT0)) << 2;
	movw R30,R22
	ldd R24,z+14
	andi R24,63
	lsl R24
	lsl R24
	movw R30,R20
	std z+29,R24
	.dbline 717
;  temp = (*(data_buffer1+15) & (BIT7|BIT6)) >> 6;
	ldi R18,6
	ldi R19,0
	movw R30,R22
	ldd R16,z+15
	clr R17
	andi R16,192
	andi R17,0
	xcall asr16
	movw R14,R16
	.dbline 718
;  data_array.ac3_dynrng4 = data_array.ac3_dynrng4 | temp;
	movw R24,R20
	adiw R24,29
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R16
	or R3,R17
	std z+0,R2
	.dbline 721
;  
;  //reserved word size = 1 bit (ac3_addbsie)
;  data_array.ac3_addbsie = (*(data_buffer1+15)  & (BIT5)) >> 5;
	movw R30,R22
	ldd R24,z+15
	andi R24,32
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	movw R30,R20
	std z+34,R24
	.dbline 723
;   
;  data_array.data_segment_checksum = *(data_buffer1+data_segment_size);
	lds R30,_data_segment_size
	clr R31
	add R30,R22
	adc R31,R23
	ldd R2,z+0
	movw R30,R20
	std z+37,R2
	.dbline 724
;  data_array.calculated_checksum = Data_Segment_Checksum(&data_buffer1[0]);
	movw R16,R22
	xcall _Data_Segment_Checksum
	mov R12,R16
	movw R30,R20
	std z+36,R12
	.dbline 726
;  
;  return data_array;
	ldi R16,38
	ldi R17,0
	st -y,R11
	st -y,R10
	st -y,R31
	st -y,R30
	xcall asgnblk
	.dbline -2
L30:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r temp 14 I
	.dbsym r data_array 20 pS[dolby_ac3_metadata_parameters]
	.dbsym r data_buffer1 22 pc
	.dbend
	.dbfunc e Dolby_Digital_Essential_Program_Metadata _Dolby_Digital_Essential_Program_Metadata fS[dolby_ac3_metadata_parameters]
;           temp -> R14,R15
;     data_array -> R20,R21
;   data_buffer1 -> R22,R23
	.even
_Dolby_Digital_Essential_Program_Metadata::
	xcall push_xgsetF0FC
	movw R22,R18
	movw R10,R16
	ldd R20,y+10
	ldd R21,y+11
	.dbline -1
	.dbline 731
;  
; }
; /****************************************************************/
; struct dolby_ac3_metadata_parameters Dolby_Digital_Essential_Program_Metadata(unsigned char *data_buffer1, struct dolby_ac3_metadata_parameters data_array)
; {
	.dbline 735
;  int temp;
; 
;  //word size = 5 bits
;  data_array.ac3_program_id = ((*(data_buffer1)) & (BIT7|BIT6|BIT5|BIT4|BIT3));
	movw R30,R22
	ldd R24,z+0
	andi R24,248
	movw R30,R20
	std z+0,R24
	.dbline 736
;  data_array.ac3_program_id = data_array.ac3_program_id >> 2;
	ldd R2,z+0
	lsr R2
	lsr R2
	std z+0,R2
	.dbline 739
;  
;  //word size = 5 bits
;  data_array.ac3_datarate = ((*data_buffer1) & (BIT2|BIT1|BIT0)) << 2;
	movw R30,R22
	ldd R24,z+0
	andi R24,7
	lsl R24
	lsl R24
	movw R30,R20
	std z+1,R24
	.dbline 740
;  temp = ((*(data_buffer1+1) & (BIT7|BIT6)) >> 6);
	ldi R18,6
	ldi R19,0
	movw R30,R22
	ldd R16,z+1
	clr R17
	andi R16,192
	andi R17,0
	xcall asr16
	.dbline 741
;  data_array.ac3_datarate = data_array.ac3_datarate | temp;
	movw R24,R20
	adiw R24,1
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R16
	or R3,R17
	std z+0,R2
	.dbline 744
;  
;  //word size = 3 bits
;  data_array.ac3_bsmod = (*(data_buffer1+1) & (BIT5|BIT4|BIT3)) >> 3;
	movw R30,R22
	ldd R24,z+1
	andi R24,56
	lsr R24
	lsr R24
	lsr R24
	movw R30,R20
	std z+2,R24
	.dbline 747
;  
;  //word size = 3 bits
;  data_array.ac3_acmod = (*(data_buffer1+1) & (BIT2|BIT1|BIT0));
	movw R30,R22
	ldd R24,z+1
	andi R24,7
	movw R30,R20
	std z+3,R24
	.dbline 750
;  
;  //word size = 1 bit
;  data_array.ac3_lfeon = (*(data_buffer1+2) & (BIT1)) >> 1;
	movw R30,R22
	ldd R24,z+2
	andi R24,2
	lsr R24
	movw R30,R20
	std z+7,R24
	.dbline 753
;  
;  //word size = 5 bits
;  data_array.ac3_dialnorm = (*(data_buffer1+2) & (BIT0)) << 4;
	movw R30,R22
	ldd R24,z+2
	andi R24,1
	andi R24,#0x0F
	swap R24
	movw R30,R20
	std z+8,R24
	.dbline 754
;  temp = (*(data_buffer1+3) & (BIT7|BIT6|BIT5|BIT4)) >> 4;
	movw R30,R22
	ldd R24,z+3
	clr R25
	andi R24,240
	andi R25,0
	movw R14,R24
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	.dbline 755
;  data_array.ac3_dialnorm = data_array.ac3_dialnorm | temp;
	movw R24,R20
	adiw R24,8
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R14
	or R3,R15
	std z+0,R2
	.dbline 758
;   
;  //word size = 1 bit
;  data_array.ac3_compre = (*(data_buffer1+10) & (BIT4)) >> 4;
	movw R30,R22
	ldd R24,z+10
	andi R24,16
	swap R24
	andi R24,#0x0F
	movw R30,R20
	std z+22,R24
	.dbline 761
;  
;  //word size = 8 bits 
;  data_array.ac3_compr2 = (*(data_buffer1+10) & (BIT3|BIT2|BIT1|BIT0)) << 4;
	movw R30,R22
	ldd R24,z+10
	andi R24,15
	andi R24,#0x0F
	swap R24
	movw R30,R20
	std z+24,R24
	.dbline 762
;  temp = (*(data_buffer1+11) & (BIT7|BIT6|BIT5|BIT4)) >> 4;
	movw R30,R22
	ldd R24,z+11
	clr R25
	andi R24,240
	andi R25,0
	movw R14,R24
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	.dbline 763
;  data_array.ac3_compr2 = data_array.ac3_compr2 | temp;
	movw R24,R20
	adiw R24,24
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R14
	or R3,R15
	std z+0,R2
	.dbline 766
;  
;  //word size = 1 bit
;  data_array.ac3_dynrnge = (*(data_buffer1+11) & (BIT3)) >> 6;
	movw R30,R22
	ldd R24,z+11
	andi R24,8
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	movw R30,R20
	std z+25,R24
	.dbline 769
;  
;  //word size = 8 bits
;  data_array.ac3_dynrng5 = (*(data_buffer1+11) & (BIT2|BIT1|BIT0)) << 5;
	movw R30,R22
	ldd R24,z+11
	andi R24,7
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	movw R30,R20
	std z+30,R24
	.dbline 770
;  temp = (*(data_buffer1+12) & (BIT7|BIT6|BIT5|BIT4|BIT3)) >> 3;
	movw R30,R22
	ldd R24,z+12
	clr R25
	andi R24,248
	andi R25,0
	movw R14,R24
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	.dbline 771
;  data_array.ac3_dynrng5 = data_array.ac3_dynrng5 | temp;
	movw R24,R20
	adiw R24,30
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R14
	or R3,R15
	std z+0,R2
	.dbline 774
;  
;  //word size = 8 bits
;  data_array.ac3_dynrng6 = (*(data_buffer1+12) & (BIT2|BIT1|BIT0)) << 5;
	movw R30,R22
	ldd R24,z+12
	andi R24,7
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	movw R30,R20
	std z+31,R24
	.dbline 775
;  temp = (*(data_buffer1+13) & (BIT7|BIT6|BIT5|BIT4|BIT3)) >> 3;
	movw R30,R22
	ldd R24,z+13
	clr R25
	andi R24,248
	andi R25,0
	movw R14,R24
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	.dbline 776
;  data_array.ac3_dynrng6 = data_array.ac3_dynrng6 | temp;
	movw R24,R20
	adiw R24,31
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R14
	or R3,R15
	std z+0,R2
	.dbline 779
;  
;  //word size = 8 bits
;  data_array.ac3_dynrng7 = (*(data_buffer1+13) & (BIT2|BIT1|BIT0)) << 5;
	movw R30,R22
	ldd R24,z+13
	andi R24,7
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	movw R30,R20
	std z+32,R24
	.dbline 780
;  temp = (*(data_buffer1+14) & (BIT7|BIT6|BIT5|BIT4|BIT3)) >> 3;
	movw R30,R22
	ldd R24,z+14
	clr R25
	andi R24,248
	andi R25,0
	movw R14,R24
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	.dbline 781
;  data_array.ac3_dynrng7 = data_array.ac3_dynrng7 | temp;
	movw R24,R20
	adiw R24,32
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R14
	or R3,R15
	std z+0,R2
	.dbline 784
;  
;  //word size = 8 bits
;  data_array.ac3_dynrng8 = (*(data_buffer1+14) & (BIT2|BIT1|BIT0)) << 5;
	movw R30,R22
	ldd R24,z+14
	andi R24,7
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	movw R30,R20
	std z+33,R24
	.dbline 785
;  temp = (*(data_buffer1+15) & (BIT7|BIT6|BIT5|BIT4|BIT3)) >> 3;
	movw R30,R22
	ldd R24,z+15
	clr R25
	andi R24,248
	andi R25,0
	movw R14,R24
	asr R15
	ror R14
	asr R15
	ror R14
	asr R15
	ror R14
	.dbline 786
;  data_array.ac3_dynrng8 = data_array.ac3_dynrng8 | temp;
	movw R24,R20
	adiw R24,33
	movw R30,R24
	ldd R2,z+0
	clr R3
	or R2,R14
	or R3,R15
	std z+0,R2
	.dbline 789
;  
;  //reserved word size = 1 bit (ac3_addbsie)
;  data_array.ac3_addbsie = (*(data_buffer1+15)  & (BIT2)) >> 2;
	movw R30,R22
	ldd R24,z+15
	andi R24,4
	lsr R24
	lsr R24
	movw R30,R20
	std z+34,R24
	.dbline 798
; 
; #ifdef ALL_DATA  
;  data_array.ac3_timecod1e = 0;
;  data_array.ac3_timecod1 = 0;
;  data_array.ac3_timecod2e = 0;
;  data_array.ac3_timecod2 = 0;
; #endif
;   
;  data_array.data_segment_checksum = *(data_buffer1+data_segment_size);
	lds R30,_data_segment_size
	clr R31
	add R30,R22
	adc R31,R23
	ldd R2,z+0
	movw R30,R20
	std z+37,R2
	.dbline 799
;  data_array.calculated_checksum = Data_Segment_Checksum(&data_buffer1[0]);
	movw R16,R22
	xcall _Data_Segment_Checksum
	mov R12,R16
	movw R30,R20
	std z+36,R12
	.dbline 801
;  
;  return data_array;
	ldi R16,38
	ldi R17,0
	st -y,R11
	st -y,R10
	st -y,R31
	st -y,R30
	xcall asgnblk
	.dbline -2
L32:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r temp 14 I
	.dbsym r data_array 20 pS[dolby_ac3_metadata_parameters]
	.dbsym r data_buffer1 22 pc
	.dbend
	.dbfunc e Data_Segment_Checksum _Data_Segment_Checksum fc
;           data -> R12
;       checksum -> R20
;              j -> R10
;   data_buffer2 -> R16,R17
	.even
_Data_Segment_Checksum::
	xcall push_xgset303C
	.dbline -1
	.dbline 806
;  
; }
; /*****************************************************************/
; unsigned char Data_Segment_Checksum(unsigned char *data_buffer2)
; {
	.dbline 807
;  unsigned char checksum = 0;
	.dbline 808
;  unsigned char j, data = 0;
	clr R12
	.dbline 811
;  
;  /* initialize the checksum to the data segment size */
;  checksum = data_segment_size;
	lds R20,_data_segment_size
	.dbline 813
;  /* perform checksum on the data segment payload including unused bits */ 
;  for (j = 0; j < data_segment_size; j++){
	clr R10
	xjmp L38
L35:
	.dbline 813
	.dbline 814
;   data = *(data_buffer2 + j);
	mov R30,R10
	clr R31
	add R30,R16
	adc R31,R17
	ldd R12,z+0
	.dbline 815
;   checksum = (checksum + data) & 0xFF;
	add R20,R12
	andi R20,255
	.dbline 816
;   }
L36:
	.dbline 813
	inc R10
L38:
	.dbline 813
	lds R2,_data_segment_size
	cp R10,R2
	brlo L35
X11:
	.dbline 819
;  
;  /* take the 2s complement of the running checksum */
;  checksum = ((~checksum) + 1) & 0xFF;
	com R20
	subi R20,255    ; addi 1
	andi R20,255
	.dbline 821
;  
;  return checksum;
	mov R16,R20
	.dbline -2
L34:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r data 12 c
	.dbsym r checksum 20 c
	.dbsym r j 10 c
	.dbsym r data_buffer2 16 pc
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\DolbyMetadataReader.c
_dolby_ac3_segments2::
	.blkb 228
	.dbsym e dolby_ac3_segments2 _dolby_ac3_segments2 A[228:6]S[dolby_ac3_metadata_parameters]
_dolby_ac3_segments1::
	.blkb 228
	.dbsym e dolby_ac3_segments1 _dolby_ac3_segments1 A[228:6]S[dolby_ac3_metadata_parameters]
_dolby_e_segments2::
	.blkb 30
	.dbsym e dolby_e_segments2 _dolby_e_segments2 A[30:6]S[dolby_e_metadata_parameters]
_dolby_e_segments1::
	.blkb 30
	.dbsym e dolby_e_segments1 _dolby_e_segments1 A[30:6]S[dolby_e_metadata_parameters]
_data_segment_id::
	.blkb 6
	.dbsym e data_segment_id _data_segment_id A[6:6]c
_revision_id::
	.blkb 1
	.dbsym e revision_id _revision_id c
_receive_in2::
	.blkb 2
	.dbsym e receive_in2 _receive_in2 i
_receive_in1::
	.blkb 2
	.dbsym e receive_in1 _receive_in1 i
_buffer2_full::
	.blkb 1
	.dbsym e buffer2_full _buffer2_full c
_buffer1_full::
	.blkb 1
	.dbsym e buffer1_full _buffer1_full c
_frame_sync2::
	.blkb 1
	.dbsym e frame_sync2 _frame_sync2 c
_frame_sync1::
	.blkb 1
	.dbsym e frame_sync1 _frame_sync1 c
; }
;  
