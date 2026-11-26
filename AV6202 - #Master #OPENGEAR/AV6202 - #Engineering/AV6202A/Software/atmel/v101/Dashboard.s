	.module Dashboard.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\Dashboard.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\Dashboard.c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e dashboard_enabled _dashboard_enabled c
_create_message::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e create_message _create_message c
_no_more_programs::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e no_more_programs _no_more_programs c
_datarate_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e datarate_count _datarate_count c
_program_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e program_count _program_count c
_restore_start::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e restore_start _restore_start c
_restart_sent::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e restart_sent _restart_sent c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e parameter_change _parameter_change c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e parameter_refresh _parameter_refresh c
_frame_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e frame_tx _frame_tx c
	.area lit(rom, con, rel)
_Menu0OID_Message::
	.byte 0,0
	.byte 0,6
	.byte 1,5
	.byte 1,6
	.byte 1,2
	.byte 1,7
	.byte 1,11
	.byte 1,4
	.byte 3,2
	.dbsym e Menu0OID_Message _Menu0OID_Message A[18:18]kc
_Menu1OID_Message::
	.byte 0,1
	.byte 0,1
	.byte 2,4
	.dbsym e Menu1OID_Message _Menu1OID_Message A[6:6]kc
_Menu2OID_Message::
	.byte 0,1
	.byte 1,18
	.byte 5,6
	.byte 2,16
	.byte 2,20
	.byte 2,21
	.byte 2,22
	.byte 5,2
	.byte 6,1
	.byte 6,2
	.byte 6,3
	.byte 6,5
	.byte 6,6
	.byte 6,7
	.byte 6,17
	.byte 6,18
	.byte 6,24
	.byte 6,25
	.byte 6,26
	.byte 6,27
	.byte 5,3
	.byte 6,19
	.byte 6,20
	.byte 6,21
	.byte 6,22
	.byte 6,23
	.byte 5,1
	.byte 4,1
	.byte 4,2
	.byte 4,3
	.byte 4,4
	.byte 4,5
	.byte 4,6
	.byte 4,7
	.byte 6,4
	.dbsym e Menu2OID_Message _Menu2OID_Message A[70:70]kc
_Menu4OID_Message::
	.byte 0,1
	.byte 2,2
	.byte 7,1
	.byte 7,2
	.dbsym e Menu4OID_Message _Menu4OID_Message A[8:8]kc
_ParamOIDS_Message::
	.byte 0,0
	.byte 0,5
	.byte 2,4
	.byte 1,5
	.byte 1,2
	.byte 1,11
	.byte 1,6
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[14:14]kc
_Response51_Message::
	.byte 0,5
	.byte 1,9
	.byte 'R,'a
	.byte 'w,32
	.byte 'D,'a
	.byte 't,'a
	.byte 0
	.dbsym e Response51_Message _Response51_Message A[13:13]kc
_Response52_Message::
	.byte 0,5
	.byte 2,11
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,32
	.byte 'A,'C
	.byte 45,51
	.byte 0
	.dbsym e Response52_Message _Response52_Message A[15:15]kc
_Response53_Message::
	.byte 0,5
	.byte 3,8
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,32
	.byte 'E,0
	.dbsym e Response53_Message _Response53_Message A[12:12]kc
_Response54_Message::
	.byte 0,5
	.byte 4,6
	.byte 'P,'G
	.byte 'M,32
	.byte 49,0
	.dbsym e Response54_Message _Response54_Message A[10:10]kc
_Response55_Message::
	.byte 0,5
	.byte 5,6
	.byte 'P,'G
	.byte 'M,32
	.byte 50,0
	.dbsym e Response55_Message _Response55_Message A[10:10]kc
_Response56_Message::
	.byte 0,5
	.byte 6,7
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,32
	.byte 'E,0
	.dbsym e Response56_Message _Response56_Message A[12:12]kc
_Response57_Message::
	.byte 0,5
	.byte 7,6
	.byte 'P,'G
	.byte 'M,32
	.byte 52,0
	.dbsym e Response57_Message _Response57_Message A[10:10]kc
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\Dashboard.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
;              n -> <dead>
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 180
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CANmsg.h"
; #include "CAN.h"
; #include "Dashboard.h"
; 
; unsigned char dashboard_enabled = YES;
; unsigned char create_message = YES;
; unsigned char no_more_programs = NO;
; unsigned char datarate_count = 0;
; unsigned char program_count = 0;
; unsigned char restore_start = NO;
; unsigned char restart_sent = NO;
; 
; void SAVE_INFORMATION_EEPROM(void);
; void RESTORE_INFORMATION_EEPROM(void);
; 
; void BROADCAST_MESSAGE_SETUP(unsigned char MOB_index);
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
; 
; void MESSAGE_CREATOR_WEBSITE(void);
; void MESSAGE_CREATOR_WEBSITE_RESPONSE(void);
; void MESSAGE_CREATOR_NAME(void);
; void MESSAGE_CREATOR_NAME_RESPONSE(void);
; void MESSAGE_CREATOR_PRODUCT(void);
; void MESSAGE_CREATOR_PRODUCT_RESPONSE(void);
; void MESSAGE_CREATOR_SUPPLIER(void);
; void MESSAGE_CREATOR_SUPPLIER_RESPONSE(void);
; void MESSAGE_CREATOR_SOFTWARE_REVISION(void);
; void MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE(void);
; 
; void MESSAGE_CREATOR_MENU_NAME1(void);
; void MESSAGE_CREATOR_MENU_NAME2(void);
; void MESSAGE_CREATOR_MENU_NAME3(void);
; void MESSAGE_CREATOR_MENU_NAME4(void);
; 
; void MESSAGE_CREATOR_MENU_SET1(void);
; void MESSAGE_CREATOR_MENU_SET2(void);
; 
; void MESSAGE_CREATOR_PARAMETER_24(void);
; //void MESSAGE_CREATOR_PARAMETER_22(void);
; //void MESSAGE_CREATOR_PARAMETER_23(void);
; //void MESSAGE_CREATOR_PARAMETER_2D(void);
; void MESSAGE_CREATOR_PARAMETER_2E(void);
; void MESSAGE_CREATOR_PARAMETER_2F(void);
; void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void);
; void MESSAGE_CREATOR_PARAMETER_210(void);
; void MESSAGE_CREATOR_PARAMETER_214(void);
; void MESSAGE_CREATOR_PARAMETER_215(void);
; void MESSAGE_CREATOR_PARAMETER_216(void);
; 
; void MESSAGE_CREATOR_PARAMETER_41(void);
; void MESSAGE_CREATOR_PARAMETER_42(void);
; void MESSAGE_CREATOR_PARAMETER_43(void);
; 
; void MESSAGE_CREATOR_PARAMETER_51(void);
; void MESSAGE_CREATOR_PARAMETER_52(void);
; void MESSAGE_CREATOR_PARAMETER_53(void);
; void MESSAGE_CREATOR_PARAMETER_54(void);
; void MESSAGE_CREATOR_PARAMETER_55(void);
; void MESSAGE_CREATOR_PARAMETER_56(void);
; void MESSAGE_CREATOR_PARAMETER_57(void);
; void MESSAGE_CREATOR_PARAMETER_52_RESPONSE(void);
; 
; void MESSAGE_CREATOR_PARAMETER_HEADER(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_DATARATE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_ACMOD(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_AC3LFEON(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_AC3CLEV(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_AC3SLEV(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_AC3DIALNORM(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_LTRT_CLEV(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_LTRT_SLEV(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_LORO_CLEV(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_LORO_SLEV(unsigned char OID1, unsigned char OID2);
; 
; unsigned int MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
; unsigned int MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
; unsigned int MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
; unsigned int MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
; unsigned int MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
; unsigned int MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
; unsigned int MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
; unsigned int MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
; unsigned int MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
; unsigned int MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
; unsigned int MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
; unsigned int MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
; unsigned int MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index);
; 
; void MESSAGE_CREATOR_PARAMETER_615_715(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE(unsigned char OID1, unsigned char OID2);
; 
; void MESSAGE_CREATOR_PARAMETER_71(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_72(unsigned char OID1, unsigned char OID2);
; 
; void CHECK_METADATA_PARAMETERS_CHANGED(void);
; 
; 
; unsigned char hsynch_detected, phsynch_detected;
;    
; unsigned char parameter_change = NO;
; unsigned char parameter_tx_complete = YES;
; unsigned char parameter_refresh = PARAMETER_MIN;
; unsigned char frame_tx = NO;
; 
; 
; char Current_Message[260];
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 6, 0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x07, 0x01, 0x0B, 0x01, 0x04, 0x03, 0x02};
; 
; //const char Menu1OID_Message[] = {0x00, 0x01, 0x00, 8, 0x02, 0x04, 0x02, 0x01, 0x02, 0x0F, 0x02, 0x0D, 0x02, 0x0E, 0x05, 0x07, 0x02, 0x02, 0x02, 0x03};
; const char Menu1OID_Message[] = {0x00, 0x01, 0x00, 1, 0x02, 0x04};
; const char Menu2OID_Message[] = {0x00, 0x01, 0x01, 18,  5,6, 2, 0x10, 2, 0x14, 2, 0x15, 2, 0x16, 
; 														5,2, 6,1, 6,2, 6,3,  6,5, 6, 6, 6, 7, 6, 0x11, 6,0x12, 6, 0x18, 6, 0x19, 6, 0x1A, 6, 0x1B,
; 	  	   					  		   		 	   	    
; 	  	   					  		   		 	       5,3, 
; 													    6,0x13,    6, 0x14, 6, 0x15, 6, 0x16, 6, 0x17, 
; 	  	   					  		   		 	   	   0x05, 0x01, 0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04, 0x04, 0x05, 0x04, 0x06, 0x04, 0x07, 6,4,}; 
; 
; const char Menu4OID_Message[] = {0x00, 0x01, 0x02, 2, 7,1, 7,2};
; 
; #ifdef WARD_BECK
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 6, 
; 	  	   					 0x02, 0x04,
; 							
; 							 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
; 							0x01, 0x06, 0x01, 0x04,	  	   	   //5
; 							};    
; #endif
; #ifdef COBALT
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 5, 
; 	  	   					 0x02, 0x04,
; 							 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
; 							0x01, 0x06,  	   	   //5
; 							};    
; #endif
; 
; const char Response51_Message[] = {0x00, 0x05, 0x01, 9, chR, cha, chw, SPACE, chD, cha, cht, cha, NULL};
; 
; 
; const char Response52_Message[] = {0x00, 0x05, 0x02, 11, chD, cho, chl, chb, chy, SPACE, chA, chC, DASH, NO3, NULL,};
; 
; 
; const char Response53_Message[] = {0x00, 0x05, 0x03, 8, chD, cho, chl, chb, chy, SPACE, chE, NULL};
; 
; const char Response54_Message[] = {0x00, 0x05, 0x04, 6, chP, chG, chM, SPACE, NO1, NULL};
; 
; 
; const char Response55_Message[] = {0x00, 0x05, 0x05, 6, chP, chG, chM, SPACE, NO2, NULL};
; 
; 
; const char Response56_Message[] = {0x00, 0x05, 0x06, 7, chD, cho, chl, chb, chy, SPACE, chE, NULL};
; 
; 
; const char Response57_Message[] = {0x00, 0x05, 0x07, 6, chP, chG, chM, SPACE, NO4, NULL};
; 
; MultiFrameMessage ParamOIDS;
; MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, Menu4OID, MenuSet, MenuSet1, MenuSet2;
; //MultiFrameMessage MenuName, MenuName0, MenuName1, MenuName2, MenuName3, MenuName4;
; 
; //MultiFrameMessage Response31, Response32, Response33, Response34, Response35;
; //MultiFrameMessage Receive31, Receive32, Receive33, Receive34, Receive35;
; #ifdef RAW_DATA
; MultiFrameMessage MenuName5, Menu6OID,Response56, Response57;
; MultiFrameMessage Response51, Response52, Response53, Response54, Response55;
; #endif
; 
; MultiFrameMessage Current_Message_Parameter;
; 
; #define P21_ENTRIES 8
; int p21_string_length_entries[P21_ENTRIES];
; int p21_value[P21_ENTRIES];
; __flash char *p21_entries[P21_ENTRIES];
; int Message_counter;
;  								
; /******************************************************************/
; void PARAMETER_UPDATE(void)
; {
	.dbline 183
;  unsigned char n;
;  
;     if ((hsynch_detected != phsynch_detected) && (parameter_change != YES)){
	lds R2,_phsynch_detected
	lds R3,_hsynch_detected
	cp R3,R2
	breq L4
X0:
	lds R24,_parameter_change
	cpi R24,1
	breq L4
X1:
	.dbline 183
	.dbline 184
;  	   parameter_refresh = VIDEO_DETECTION;
	clr R2
	sts _parameter_refresh,R2
	.dbline 185
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 186
; 	   phsynch_detected = hsynch_detected;
	mov R2,R3
	sts _phsynch_detected,R2
	.dbline 187
; 	   }
	xjmp L5
L4:
	.dbline 189
;   
;    else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	lds R2,_parameter_change
	tst R2
	brne L6
X2:
	lds R24,_parameter_tx_complete
	cpi R24,1
	brne L6
X3:
	.dbline 189
	.dbline 190
; 	   if (parameter_refresh >= PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,0
	brlo L8
X4:
	.dbline 191
; 	   	  parameter_refresh = PARAMETER_MIN;
	clr R2
	sts _parameter_refresh,R2
	xjmp L9
L8:
	.dbline 193
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L9:
	.dbline 194
; 	   }
L6:
L5:
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbsym l n 1 c
	.dbend
	.dbfunc e DATA_SETUP _DATA_SETUP fV
;           temp -> R20
	.even
_DATA_SETUP::
	xcall push_xgset300C
	sbiw R28,2
	.dbline -1
	.dbline 200
; }
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 203
;    unsigned char temp;
;    
;    temp = sizeof(Menu0OID_Message);
	ldi R20,18
	.dbline 204
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 205
;    Menu0OID.CRC = getMessageCrc(Menu0OID_Message, Menu0OID.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Menu0OID
	lds R19,_Menu0OID+1
	ldi R16,<_Menu0OID_Message
	ldi R17,>_Menu0OID_Message
	xcall _getMessageCrc
	sts _Menu0OID+2+1,R17
	sts _Menu0OID+2,R16
	.dbline 207
; 
;    WDR();
	wdr
	.dbline 209
;    
;    temp = sizeof(Menu1OID_Message);
	ldi R20,6
	.dbline 210
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 211
;    Menu1OID.CRC = getMessageCrc(Menu1OID_Message, Menu1OID.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Menu1OID
	lds R19,_Menu1OID+1
	ldi R16,<_Menu1OID_Message
	ldi R17,>_Menu1OID_Message
	xcall _getMessageCrc
	sts _Menu1OID+2+1,R17
	sts _Menu1OID+2,R16
	.dbline 213
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,70
	.dbline 214
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 215
;    Menu2OID.CRC = getMessageCrc(Menu2OID_Message, Menu2OID.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Menu2OID
	lds R19,_Menu2OID+1
	ldi R16,<_Menu2OID_Message
	ldi R17,>_Menu2OID_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Menu2OID+2+1,R11
	sts _Menu2OID+2,R10
	.dbline 217
; 
;    temp = sizeof(Menu4OID_Message);
	ldi R20,8
	.dbline 218
;    Menu4OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu4OID+1,R3
	sts _Menu4OID,R2
	.dbline 219
;    Menu4OID.CRC = getMessageCrc(Menu4OID_Message, Menu4OID.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Menu4OID
	lds R19,_Menu4OID+1
	ldi R16,<_Menu4OID_Message
	ldi R17,>_Menu4OID_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Menu4OID+2+1,R11
	sts _Menu4OID+2,R10
	.dbline 222
; 
;   
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,14
	.dbline 223
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 224
;    ParamOIDS.CRC = getMessageCrc(ParamOIDS_Message, ParamOIDS.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_ParamOIDS
	lds R19,_ParamOIDS+1
	ldi R16,<_ParamOIDS_Message
	ldi R17,>_ParamOIDS_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _ParamOIDS+2+1,R11
	sts _ParamOIDS+2,R10
	.dbline 226
;    
;    WDR();
	wdr
	.dbline -2
L10:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r temp 20 c
	.dbend
	.dbfunc e CAN_TX_TIMER _CAN_TX_TIMER fV
;           temp -> <dead>
;              n -> R10,R11
	.even
_CAN_TX_TIMER::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 231
;    
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 232
;  unsigned int temp, n=0;
	clr R10
	clr R11
	.dbline 234
;  
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X14
	xjmp L17
X14:
X5:
	.dbline 234
	.dbline 235
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 236
; 	   if ((frame_count == 0) && (restart_sent == NO)){
	lds R2,_frame_count
	tst R2
	breq X15
	xjmp L19
X15:
X6:
	lds R2,_restart_sent
	tst R2
	brne L19
X7:
	.dbline 236
	.dbline 237
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 238
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 239
; 		  restart_sent = YES;
	ldi R24,1
	sts _restart_sent,R24
	.dbline 241
; 		  
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 242
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 243
; 		  MOb_buffer[MOB_buffer_free].buffer[0] = CANTRAP_RESTART; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 245
; 		  
; 		  timer_constant = TIMER_CONSTANT;
	ldi R24,208
	ldi R25,7
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 248
; 		  //start_parameter_dump = YES;
; 		  
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 249
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 250
; 	   	  }
	xjmp L18
L19:
	.dbline 251
; 	   else if ((frame_count == 0) && (restore_start == NO)){
	lds R2,_frame_count
	tst R2
	breq X16
	xjmp L22
X16:
X8:
	lds R2,_restore_start
	tst R2
	breq X17
	xjmp L22
X17:
X9:
	.dbline 251
	.dbline 253
; 	   		//COM_ACTIVITY_LED_ON;
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 255
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 256
; 			if (parameter_refresh == VIDEO_DETECTION){ 
	lds R2,_parameter_refresh
	tst R2
	breq X18
	xjmp L24
X18:
X10:
	.dbline 256
	.dbline 257
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 259
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 260
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 262
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 263
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x04;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 265
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 267
; 		 	   // value
; 		 	   if (format){  // SDI FORMAT
	lds R2,_format
	tst R2
	breq L33
X11:
	.dbline 267
	.dbline 268
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 269
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 1 << format;  // SD
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R17,_format
	ldi R16,1
	xcall lsl8
	std z+0,R16
	.dbline 270
; 			   	  }
	xjmp L34
L33:
	.dbline 271
; 		       else{
	.dbline 272
; 			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 273
; 			   		MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 274
; 			   		}
L34:
	.dbline 275
; 			}
L24:
	.dbline 277
; 			
; 			timer_constant = TIMER_CONSTANT;
	ldi R24,208
	ldi R25,7
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 279
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 280
; 			if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L43
X12:
	.dbline 280
	.dbline 281
; 			   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 282
; 			   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 283
; 			   }
L43:
	.dbline 285
; 			   
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 287
; 	   		
; 			}
	xjmp L18
L22:
	.dbline 288
; 		else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L18
X13:
	.dbline 288
	.dbline 289
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 291
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 292
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 294
; 	   
; 			}
	.dbline 296
; 	   
; 	}
	xjmp L18
L17:
	.dbline 297
;  else{
	.dbline 298
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 300
; 	 //COM_ACTIVITY_LED_OFF;
; 	 }
L18:
	.dbline -2
L16:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym l temp 1 i
	.dbsym r n 10 i
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L437:
	.word `L430
	.word `L48
	.word `L48
	.word `L422
	.word `L48
	.word `L51
	.word `L58
	.word `L66
	.word `L48
	.word `L148
	.word `L227
	.word `L48
	.word `L48
	.word `L420
	.word `L48
	.word `L48
	.word `L310
	.word `L328
	.word `L352
	.word `L394
	.word `L48
	.word `L48
	.word `L424
	.word `L426
	.word `L428
	.area text(rom, con, rel)
;              i -> <dead>
;           temp -> <dead>
;      MOB_index -> R10
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset303C
	mov R10,R16
	sbiw R28,5
	.dbline -1
	.dbline 319
; }
; /**********************************************************************
; void BROADCAST_MESSAGE_SETUP(unsigned char MOB_index)
; {
;  unsigned int temp;
;  unsigned int i;
;   
;  flags = 3;
;  switch(message_type){
;  	case 0x10:
; 		 NOP();
; 		 break;
; 	default:
; 		 NOP();
; 		 }
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 323
;  unsigned int temp;
;  unsigned int i;
;   
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 324
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,64
	ldi R30,0
	cpc R21,R30
	brge X118
	xjmp L48
X118:
X19:
	ldi R24,88
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X119
	xjmp L48
X119:
X20:
	ldi R24,<L437
	ldi R25,>L437
	movw R30,R20
	subi R30,64
	sbci R31,0
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X21:
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\Dashboard.c
	.dbline 324
L51:
	.dbline 326
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 327
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 328
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 329
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 332
; 		 
; 		 // return code
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 334
; 		 // number of parameters = 10
; 		 MOb_buffer[MOB_buffer_free].buffer[1] = 0x00; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 335
; 		 MOb_buffer[MOB_buffer_free].buffer[2] = *(ParamOIDS_Message+3);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R26,<_ParamOIDS_Message+3
	ldi R27,>_ParamOIDS_Message+3
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 338
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L49
L58:
	.dbline 340
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 342
; 		 
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
	ldi R24,15
	mul R24,R10
	movw R4,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L59
X22:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L59
X23:
	.dbline 342
	.dbline 343
; 		 	frame_count = MultiFrameMessageTransmission(ParamOIDS, ParamOIDS_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamOIDS_Message
	ldi R19,>_ParamOIDS_Message
	ldi R24,<_ParamOIDS
	ldi R25,>_ParamOIDS
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	sts _frame_count,R16
	.dbline 344
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 345
; 			}
	xjmp L49
L59:
	.dbline 346
; 		 else{
	.dbline 348
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 349
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 351
; 		 	  // return code
; 		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 352
; 		 	 }
	.dbline 353
; 		 break;
	xjmp L49
L66:
	.dbline 355
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 356
; /*		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X120
	xjmp L67
X120:
X24:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L67
X25:
	.dbline 356
	.dbline 379
; 		 	if (create_message == YES){
; 			   MESSAGE_CREATOR_PARAMETER_22();
; 			   create_message = NO;
; 			   }
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			if (flags == 1)
; 			   create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
; 		 	if (create_message == YES){
; 			   MESSAGE_CREATOR_PARAMETER_23();
; 			   create_message = NO;
; 			   }
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			if (flags == 1)
; 			   create_message = YES;
; 		 	}
;  		 else*/ if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L73
X26:
	.dbline 379
	.dbline 380
; 			   MESSAGE_CREATOR_PARAMETER_24();
	xcall _MESSAGE_CREATOR_PARAMETER_24
	.dbline 381
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 382
; 			   }
L73:
	.dbline 384
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 385
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 386
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X121
	xjmp L49
X121:
X27:
	.dbline 387
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 388
; 		 	}
	xjmp L49
L67:
	.dbline 594
; /*	     else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x10)){ 
; 		 	if (create_message == YES){
; 			   MESSAGE_CREATOR_PARAMETER_210();
; 			   create_message = NO;
; 			   }
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			if (flags == 1)
; 			   create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){ 
; 		 	if (create_message == YES){
; 			   MESSAGE_CREATOR_PARAMETER_214();
; 			   create_message = NO;
; 			   }
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			if (flags == 1)
; 			   create_message = YES;
; 		 	}
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
; 		 	if (create_message == YES){
; 			   MESSAGE_CREATOR_PARAMETER_215();
; 			   create_message = NO;
; 			   }
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			if (flags == 1)
; 			   create_message = YES;
; 		 	}*/
; #ifdef M6205A
; ///6		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_HEADER(6,1);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	  }
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_ACMOD(6,2);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_AC3LFEON(6,3);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_DATARATE(6,4);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_AC3CLEV(6,5);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_AC3SLEV(6,6);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_AC3DIALNORM(6,7);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM(6,0x11);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX(6,0x12);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_615_715(6,0x15);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_LTRT_CLEV(6,0x18);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_LTRT_SLEV(6,0x19);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_LORO_CLEV(6,0x1A);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_LORO_SLEV(6,0x1B);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; #endif			
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 1)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X122
	xjmp L77
X122:
X28:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L77
X29:
	.dbline 594
	.dbline 619
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_71(7,1);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 2)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_72(7,2);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; */		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L83
X30:
	.dbline 619
	.dbline 620
; 			   MESSAGE_CREATOR_PRODUCT();
	xcall _MESSAGE_CREATOR_PRODUCT
	.dbline 621
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 622
; 			   }
L83:
	.dbline 624
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 625
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 626
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X123
	xjmp L49
X123:
X31:
	.dbline 627
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 628
; 		 	}
	xjmp L49
L77:
	.dbline 629
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X124
	xjmp L87
X124:
X32:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L87
X33:
	.dbline 629
	.dbline 630
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L93
X34:
	.dbline 630
	.dbline 631
; 			   MESSAGE_CREATOR_NAME();
	xcall _MESSAGE_CREATOR_NAME
	.dbline 632
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 633
; 			   }
L93:
	.dbline 635
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 636
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 637
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X125
	xjmp L49
X125:
X35:
	.dbline 638
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 639
; 		 	}
	xjmp L49
L87:
	.dbline 640
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X126
	xjmp L97
X126:
X36:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L97
X37:
	.dbline 640
	.dbline 641
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L103
X38:
	.dbline 641
	.dbline 642
; 			   MESSAGE_CREATOR_SUPPLIER();
	xcall _MESSAGE_CREATOR_SUPPLIER
	.dbline 643
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 644
; 			   }
L103:
	.dbline 646
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 647
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 648
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X127
	xjmp L49
X127:
X39:
	.dbline 649
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 650
; 		 	}
	xjmp L49
L97:
	.dbline 651
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X128
	xjmp L107
X128:
X40:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L107
X41:
	.dbline 651
	.dbline 652
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L113
X42:
	.dbline 652
	.dbline 653
; 			   MESSAGE_CREATOR_WEBSITE();
	xcall _MESSAGE_CREATOR_WEBSITE
	.dbline 654
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 655
; 			   }
L113:
	.dbline 657
; 			   
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 658
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 659
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X129
	xjmp L49
X129:
X43:
	.dbline 660
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 661
; 		 	}
	xjmp L49
L107:
	.dbline 662
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X130
	xjmp L117
X130:
X44:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L117
X45:
	.dbline 662
	.dbline 663
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L123
X46:
	.dbline 663
	.dbline 664
; 			   MESSAGE_CREATOR_SOFTWARE_REVISION();
	xcall _MESSAGE_CREATOR_SOFTWARE_REVISION
	.dbline 665
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 666
; 			   }
L123:
	.dbline 668
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 669
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 670
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X131
	xjmp L49
X131:
X47:
	.dbline 671
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 672
; 		 	}
	xjmp L49
L117:
	.dbline 684
; /*		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){ 
; 		 	if (create_message == YES){
; 			   MESSAGE_CREATOR_PARAMETER_2D();
; 			   create_message = NO;
; 			   }
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			if (flags == 1)
; 			   create_message = YES;
; 		 	}*/
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X132
	xjmp L127
X132:
X48:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	brne L127
X49:
	.dbline 684
	.dbline 685
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L133
X50:
	.dbline 685
	.dbline 686
; 			   MESSAGE_CREATOR_PARAMETER_2E();
	xcall _MESSAGE_CREATOR_PARAMETER_2E
	.dbline 687
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 688
; 			   }
L133:
	.dbline 690
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 691
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 692
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X133
	xjmp L49
X133:
X51:
	.dbline 693
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 694
; 		 	}
	xjmp L49
L127:
	.dbline 696
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0F)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X134
	xjmp L137
X134:
X52:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,15
	brne L137
X53:
	.dbline 696
	.dbline 697
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L143
X54:
	.dbline 697
	.dbline 698
; 			   MESSAGE_CREATOR_PARAMETER_2F();
	xcall _MESSAGE_CREATOR_PARAMETER_2F
	.dbline 699
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 700
; 			   }
L143:
	.dbline 702
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 703
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 704
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X135
	xjmp L49
X135:
X55:
	.dbline 705
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 706
; 		 	}
	xjmp L49
L137:
	.dbline 707
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
	.dbline 794
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_51();
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	  }
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_52();
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	  }
;   		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_53();
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	 }
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_54();
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
;   		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_55();
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
;   		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_56();
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
;   		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_57();
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
;   
; */		 else{
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 795
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 797
; 		 	  // return code
; 		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 798
; 		 	 }
	.dbline 799
; 		 break;
	xjmp L49
L148:
	.dbline 801
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 802
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X136
	xjmp L149
X136:
X56:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X137
	xjmp L149
X137:
X57:
	.dbline 802
	.dbline 803
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 804
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 805
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 807
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 808
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 810
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 812
; 		 	// value
; 		 	if (format){  // SDI FORMAT
	lds R2,_format
	tst R2
	breq L166
X58:
	.dbline 812
	.dbline 813
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 814
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 1 << format;  // SD
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R17,_format
	ldi R16,1
	xcall lsl8
	std z+0,R16
	.dbline 815
; 			   	  }
	xjmp L49
L166:
	.dbline 816
; 		       else{
	.dbline 817
; 			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 818
; 			   		MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 819
; 			   		}
	.dbline 820
; 			}
	xjmp L49
L149:
	.dbline 821
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X138
	xjmp L176
X138:
X59:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L176
X60:
	.dbline 821
	.dbline 822
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L182
X61:
	.dbline 822
	.dbline 823
; 			  	 MESSAGE_CREATOR_PRODUCT_RESPONSE();
	xcall _MESSAGE_CREATOR_PRODUCT_RESPONSE
	.dbline 824
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 825
; 				 }
L182:
	.dbline 827
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 828
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 830
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X139
	xjmp L49
X139:
X62:
	.dbline 831
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 832
; 		 	  }
	xjmp L49
L176:
	.dbline 834
; 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X140
	xjmp L186
X140:
X63:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L186
X64:
	.dbline 834
	.dbline 835
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L192
X65:
	.dbline 835
	.dbline 836
; 			  	 MESSAGE_CREATOR_NAME_RESPONSE();
	xcall _MESSAGE_CREATOR_NAME_RESPONSE
	.dbline 837
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 838
; 				 }
L192:
	.dbline 840
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 841
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 843
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X141
	xjmp L49
X141:
X66:
	.dbline 844
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 845
; 		 	  }
	xjmp L49
L186:
	.dbline 847
; 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X142
	xjmp L196
X142:
X67:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L196
X68:
	.dbline 847
	.dbline 848
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L202
X69:
	.dbline 848
	.dbline 849
; 			  	 MESSAGE_CREATOR_SUPPLIER_RESPONSE();
	xcall _MESSAGE_CREATOR_SUPPLIER_RESPONSE
	.dbline 850
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 851
; 				 }
L202:
	.dbline 853
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 854
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 856
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X143
	xjmp L49
X143:
X70:
	.dbline 857
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 858
; 		 	  }
	xjmp L49
L196:
	.dbline 860
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X144
	xjmp L206
X144:
X71:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L206
X72:
	.dbline 860
	.dbline 861
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L212
X73:
	.dbline 861
	.dbline 862
; 			  	 MESSAGE_CREATOR_WEBSITE_RESPONSE();
	xcall _MESSAGE_CREATOR_WEBSITE_RESPONSE
	.dbline 863
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 864
; 				 }
L212:
	.dbline 866
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 867
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 869
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X145
	xjmp L49
X145:
X74:
	.dbline 870
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 871
; 		 	  }
	xjmp L49
L206:
	.dbline 878
; 
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
; 		      frame_count = MultiFrameMessageTransmission1(ParamBoardRev, ParamBoardRev_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 		 	  }*/
; 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X146
	xjmp L216
X146:
X75:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L216
X76:
	.dbline 878
	.dbline 879
; 		      if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L222
X77:
	.dbline 879
	.dbline 880
; 			  	 MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE();
	xcall _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
	.dbline 881
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 882
; 				 }
L222:
	.dbline 884
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 885
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 887
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X147
	xjmp L49
X147:
X78:
	.dbline 888
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 889
; 		 	  }
	xjmp L49
L216:
	.dbline 890
; 		 else{
	.dbline 892
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 893
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 895
; 		 	  // return code
; 		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 896
; 		 	 }
	.dbline 897
; 		 break;
	xjmp L49
L227:
	.dbline 899
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 900
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X148
	xjmp L228
X148:
X79:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X149
	xjmp L228
X149:
X80:
	.dbline 900
	.dbline 901
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 902
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 903
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 905
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 906
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 908
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 910
; 		 	// value
; 			if (format){  // SDI FORMAT
	lds R2,_format
	tst R2
	breq L245
X81:
	.dbline 910
	.dbline 911
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 912
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 1 << format;  // SD
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R17,_format
	ldi R16,1
	xcall lsl8
	std z+0,R16
	.dbline 913
; 			   	  }
	xjmp L49
L245:
	.dbline 914
; 		       else{
	.dbline 915
; 			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 916
; 			   		MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 917
; 			   		}
	.dbline 918
; 			}
	xjmp L49
L228:
	.dbline 920
; 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0xFF) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,255
	breq X150
	xjmp L255
X150:
X82:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X151
	xjmp L255
X151:
X83:
	.dbline 920
	.dbline 921
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 922
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 923
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 925
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 926
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 928
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 930
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 931
; 			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 932
; 			restore_start = (MOb_buffer[MOB_index].buffer[5]);
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _restore_start,R2
	.dbline 933
; 			}
	xjmp L49
L255:
	.dbline 934
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0xFF) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,255
	breq X152
	xjmp L282
X152:
X84:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X153
	xjmp L282
X153:
X85:
	.dbline 934
	.dbline 935
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 936
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 937
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 939
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 940
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 942
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 944
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 945
; 			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 946
; 			restore_start = (INVERT_DATA(MOb_buffer[MOB_index].buffer[5])) & BIT0;
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	xcall _INVERT_DATA
	mov R20,R16
	mov R24,R20
	andi R24,1
	sts _restore_start,R24
	.dbline 947
; 			}
	xjmp L49
L282:
	.dbline 948
; 		 else{
	.dbline 950
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 951
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 953
; 		 	  // return code
; 		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 954
; 		 	 }
	.dbline 955
; 		 break;
	xjmp L49
L310:
	.dbline 958
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 959
; 		 if (MOb_buffer[MOB_index].buffer[1] == 0x00){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L311
X86:
	.dbline 959
	.dbline 965
; /*		 	 length = 1;
; 		 	 frame_count = 0;  // reset count
; 		 	  // return code
; 		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
; */		 	 
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L315
X87:
	.dbline 965
	.dbline 966
; 			  	 MESSAGE_CREATOR_MENU_SET1();
	xcall _MESSAGE_CREATOR_MENU_SET1
	.dbline 967
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 968
; 				 }
L315:
	.dbline 970
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 971
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 973
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X154
	xjmp L49
X154:
X88:
	.dbline 974
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 976
; 				 
; 		 	  }
	xjmp L49
L311:
	.dbline 977
; 		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L319
X89:
	.dbline 977
	.dbline 978
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L323
X90:
	.dbline 978
	.dbline 979
; 			  	 MESSAGE_CREATOR_MENU_SET2();
	xcall _MESSAGE_CREATOR_MENU_SET2
	.dbline 980
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 981
; 				 }
L323:
	.dbline 983
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 984
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 986
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X155
	xjmp L49
X155:
X91:
	.dbline 987
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 988
; 		 	  }
	xjmp L49
L319:
	.dbline 990
; 		 
; 		 else{
	.dbline 992
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 993
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 995
; 		 	  // return code
; 		 	  MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 996
; 			  }
	.dbline 997
; 		 break;
	xjmp L49
L328:
	.dbline 999
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1000
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1001
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1003
; 		 
; 		 if (MOb_buffer[MOB_index].buffer[1] == 0x00){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L329
X92:
	.dbline 1003
	.dbline 1005
; 		 	// return code
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1007
; 		 	// which group is being reported
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x00
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1009
; 			// submenu count
; 			MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1010
; 			}
	xjmp L49
L329:
	.dbline 1011
; 		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L340
X93:
	.dbline 1011
	.dbline 1013
; 		 	// return code
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1015
; 		 	// which group is being reported
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1017
; 			// submenu count
; 			MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 1018
; 	  		}
	xjmp L49
L340:
	.dbline 1020
; 		 
; 		 else {
	.dbline 1022
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1023
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1025
; 		 	  // return code
; 		 	  MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1027
; 		 	 
; 			  }
	.dbline 1028
; 		 break;
	xjmp L49
L352:
	.dbline 1030
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1031
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X156
	xjmp L353
X156:
X94:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L353
X95:
	.dbline 1031
	.dbline 1032
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L359
X96:
	.dbline 1032
	.dbline 1033
; 			  	 MESSAGE_CREATOR_MENU_NAME1();
	xcall _MESSAGE_CREATOR_MENU_NAME1
	.dbline 1034
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1035
; 				 }
L359:
	.dbline 1037
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1038
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1040
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X157
	xjmp L49
X157:
X97:
	.dbline 1041
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1042
; 		 	  }
	xjmp L49
L353:
	.dbline 1043
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X158
	xjmp L363
X158:
X98:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L363
X99:
	.dbline 1043
	.dbline 1044
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L369
X100:
	.dbline 1044
	.dbline 1045
; 			  	 MESSAGE_CREATOR_MENU_NAME2();
	xcall _MESSAGE_CREATOR_MENU_NAME2
	.dbline 1046
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1047
; 				 }
L369:
	.dbline 1049
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1050
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1052
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X159
	xjmp L49
X159:
X101:
	.dbline 1053
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1054
; 		 	  }
	xjmp L49
L363:
	.dbline 1055
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X160
	xjmp L373
X160:
X102:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L373
X103:
	.dbline 1055
	.dbline 1056
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L379
X104:
	.dbline 1056
	.dbline 1057
; 			  	 MESSAGE_CREATOR_MENU_NAME3();
	xcall _MESSAGE_CREATOR_MENU_NAME3
	.dbline 1058
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1059
; 				 }
L379:
	.dbline 1061
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1062
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1064
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X161
	xjmp L49
X161:
X105:
	.dbline 1065
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1066
; 		 	  }
	xjmp L49
L373:
	.dbline 1067
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X162
	xjmp L383
X162:
X106:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L383
X107:
	.dbline 1067
	.dbline 1068
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L389
X108:
	.dbline 1068
	.dbline 1069
; 			  	 MESSAGE_CREATOR_MENU_NAME4();
	xcall _MESSAGE_CREATOR_MENU_NAME4
	.dbline 1070
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1071
; 				 }
L389:
	.dbline 1073
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1074
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1076
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X163
	xjmp L49
X163:
X109:
	.dbline 1077
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1078
; 		 	  }
	xjmp L49
L383:
	.dbline 1080
; 		
; 	 	 else{
	.dbline 1082
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1083
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1085
; 		 	  // return code
; 		 	  MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1087
; 		 	 
; 			  }
	.dbline 1088
; 		 break;
	xjmp L49
L394:
	.dbline 1090
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1091
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L395
X110:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L395
X111:
	.dbline 1091
	.dbline 1092
; 		 	frame_count = MultiFrameMessageTransmission(Menu0OID, Menu0OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu0OID_Message
	ldi R19,>_Menu0OID_Message
	ldi R24,<_Menu0OID
	ldi R25,>_Menu0OID
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1093
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1094
; 		 	}
	xjmp L49
L395:
	.dbline 1095
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L401
X112:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L401
X113:
	.dbline 1095
	.dbline 1096
; 		 	frame_count = MultiFrameMessageTransmission(Menu1OID, Menu1OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu1OID_Message
	ldi R19,>_Menu1OID_Message
	ldi R24,<_Menu1OID
	ldi R25,>_Menu1OID
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1097
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1098
; 		 	}
	xjmp L49
L401:
	.dbline 1099
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L407
X114:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L407
X115:
	.dbline 1099
	.dbline 1100
; 		 	frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu2OID_Message
	ldi R19,>_Menu2OID_Message
	ldi R24,<_Menu2OID
	ldi R25,>_Menu2OID
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1101
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1102
; 		 	}
	xjmp L49
L407:
	.dbline 1103
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L413
X116:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L413
X117:
	.dbline 1103
	.dbline 1104
; 		 	frame_count = MultiFrameMessageTransmission(Menu4OID, Menu4OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu4OID_Message
	ldi R19,>_Menu4OID_Message
	ldi R24,<_Menu4OID
	ldi R25,>_Menu4OID
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1105
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1106
; 		 	}
	xjmp L49
L413:
	.dbline 1108
; 		 
; 		  else {
	.dbline 1110
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1111
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1113
; 		 	  // return code
; 		 	  MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1115
; 		 	 
; 			  } 
	.dbline 1116
; 		 break;
	xjmp L49
L420:
	.dbline 1158
; /*	case CANMSG_GET_ARRAY_ELEMENT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 6) && (MOb_buffer[MOB_index].buffer[2] == 1)){
; 		 	if (MOb_buffer[MOB_index].buffer[3] == 0)
; 			   NOP();
; 			if (MOb_buffer[MOB_index].buffer[3] == 1)
; 			   NOP();
; 			if (MOb_buffer[MOB_index].buffer[3] == 2)
; 			   NOP();
; 			if (MOb_buffer[MOB_index].buffer[3] == 3)
; 			   NOP();
; 			if (MOb_buffer[MOB_index].buffer[3] == 4)
; 			   NOP();
; 			if (MOb_buffer[MOB_index].buffer[3] == 5)
; 			   NOP();
; 			if (MOb_buffer[MOB_index].buffer[3] == 6)
; 			   NOP();
; 			   
; 			length = 7;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[3] = MOb_buffer[MOB_index].buffer[3]; 
; 		 	MOb_buffer[MOB_buffer_free].buffer[4] = INT16_PARAM_SIZE; 
; 		 	// value
; 			temp = MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE(6,1,MOb_buffer[MOB_index].buffer[3]);
; 			MOb_buffer[MOB_buffer_free].buffer[5] = (temp & 0xFF00) >> 8;
; 			MOb_buffer[MOB_buffer_free].buffer[6] = temp & 0x00FF;
; 			}
; 		else{
; 		//COM_ERROR_LED_ON;
; 		 length = 1;
; 		 frame_count = 0;  // reset count
; 		 // return code
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
; 		 }
; 		 break;*/
; 	
; 	case CANMSG_SET_ARRAY_ELEMENT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1160
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1161
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1163
; 		 // return code
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1164
; 		 break;
	xjmp L49
L422:
	.dbline 1167
; 	
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1168
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1169
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1171
; 		 // return code
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1172
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1173
; 		 break;
	xjmp L49
L424:
	.dbline 1175
; 	case CANMSG_GET_SNMP_BASE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1177
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1178
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1180
; 		 // return code
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1181
; 		 break;
	xjmp L49
L426:
	.dbline 1183
; 	case CANMSG_GET_SNMP_OID:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1185
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1186
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1188
; 		 // return code
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1189
; 		 break;
	xjmp L49
L428:
	.dbline 1191
; 	case CANMSG_GET_SNMP_TRAP:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1193
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1194
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1196
; 		 // return code
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1197
; 		 break;
	xjmp L49
L430:
	.dbline 1199
; 	case CANMSG_START_UPGRADE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1200
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1201
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1202
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = CAN_UPGRADE_WAIT;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,20
	std z+0,R24
	.dbline 1203
; 		 MOb_buffer[MOB_buffer_free].buffer[1] = 0x03;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 1204
; 		 MOb_buffer[MOB_buffer_free].buffer[2] = 0xE8;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,232
	std z+0,R24
	.dbline 1205
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1206
; 		 upgrade_device = YES;
	sts _upgrade_device,R24
	.dbline 1207
; 		 break;
	xjmp L49
L48:
	.dbline 1262
; 	
; /*	case OGP_GET_MENU_STATE:
; 		if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
; 		 	length = 4;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
; 		 	}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
; 		 	length = 4;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
; 		 	length = 4;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
; 		 	length = 4;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
; 		 	}
; 		else{
; 		 	length = 4;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = 0; 
; 		 	}
; 		break;*/
; 	default:
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1264
; 		//COM_ERROR_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1265
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1267
; 		// return code
; 		MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1268
; 		}
L49:
	.dbline -2
L47:
	.dbline 0 ; func end
	adiw R28,5
	xjmp pop_xgset303C
	.dbsym l i 2 i
	.dbsym l temp 2 i
	.dbsym r MOB_index 10 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_WEBSITE_RESPONSE _MESSAGE_CREATOR_WEBSITE_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_WEBSITE_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 1303
; }
; /****************************************************************************
; void SAVE_INFORMATION_EEPROM(void)
; {
; 	
;  SAVE_DATA(10, 0xAA);
;  
;  WDR();
;  
;  SAVE_DATA(13, calibration);      // how the voiceover is mixed
;  
;  WDR();
;  
;  SAVE_DATA(14, tone_generation);  // dim level1
;  
;  WDR();
;  }
; /*************************************************************************
; void RESTORE_INFORMATION_EEPROM(void)
; {
;  if (EEPROMread(10) == 0xAA){
;  	
; 	WDR();
; 	calibration  = 	EEPROMread(13);
;  	tone_generation = EEPROMread(14);
;     WDR();
; 	}
; 
; }
; **************************************************************************/		
; /*const char ParamWebsite_Message[] = {0x00, 0x01, 0x04, 18, chw, chw, chw, DOT, chw, cha, chr, chd, DASH, chb, che, chc, chk, DOT,
; 	 					   chc, cho, chm, NULL};
; */
; void MESSAGE_CREATOR_WEBSITE_RESPONSE(void)
; {
	.dbline 1304
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1305
;  __flash char *p = "www.ward-beck.com";
	ldi R24,<L439
	ldi R25,>L439
	movw R10,R24
	.dbline 1307
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1309
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1310
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1311
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 1312
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L444
L443:
	.dbline 1314
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1315
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1316
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1317
; 	   }
L444:
	.dbline 1314
	cp R22,R20
	cpc R23,R21
	brlt L443
X164:
	.dbline 1318
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1320
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1321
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
L438:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_WEBSITE _MESSAGE_CREATOR_WEBSITE fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_WEBSITE::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 1330
;  
; }
; /***************************************************************************
; // Website 
; const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_TEXT_ENTRY, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_WEBSITE(void)
; {
	.dbline 1331
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1332
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1333
;  __flash char *p = "Website";
	ldi R24,<L451
	ldi R25,>L451
	movw R10,R24
	.dbline 1335
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1337
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1338
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1339
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 1340
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1341
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1342
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1343
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1344
;  *(Current_Message + 8) = string_length;
	sts _Current_Message+8,R20
	.dbline 1345
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 1346
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L462
L461:
	.dbline 1347
;  while (i < string_length){
	.dbline 1348
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1349
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1350
; 	   }
L462:
	.dbline 1347
	cp R22,R20
	cpc R23,R21
	brlt L461
X165:
	.dbline 1351
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1352
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1353
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1354
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1356
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1357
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
L450:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_SUPPLIER_RESPONSE _MESSAGE_CREATOR_SUPPLIER_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_SUPPLIER_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 1364
; }
; /*******************************************************************
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
; 	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
; */							   
; void MESSAGE_CREATOR_SUPPLIER_RESPONSE(void)
; {
	.dbline 1365
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1370
; #ifdef WARD_BECK 
;  __flash char *p = "Ward-Beck Systems";
; #endif
; #ifdef COBALT 
;  __flash char *p = "Cobalt Digital";
	ldi R24,<L474
	ldi R25,>L474
	movw R10,R24
	.dbline 1373
; #endif
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1375
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1376
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1377
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 1378
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L479
L478:
	.dbline 1380
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1381
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1382
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1383
; 	   }
L479:
	.dbline 1380
	cp R22,R20
	cpc R23,R21
	brlt L478
X166:
	.dbline 1384
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1386
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1387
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
L473:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_SUPPLIER _MESSAGE_CREATOR_SUPPLIER fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_SUPPLIER::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 1392
;  
; }
; /*********************************************************************/
; void MESSAGE_CREATOR_SUPPLIER(void)
; {
	.dbline 1393
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1394
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1395
;  __flash char *p = "Supplier";
	ldi R24,<L486
	ldi R25,>L486
	movw R10,R24
	.dbline 1397
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1399
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1400
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1401
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 1402
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1403
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1404
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1405
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1406
;  *(Current_Message + 8) = string_length;
	sts _Current_Message+8,R20
	.dbline 1407
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 1408
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L497
L496:
	.dbline 1409
;  while (i < string_length){
	.dbline 1410
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1411
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1412
; 	   }
L497:
	.dbline 1409
	cp R22,R20
	cpc R23,R21
	brlt L496
X167:
	.dbline 1413
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1414
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1415
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1416
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1418
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1419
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
L485:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PRODUCT_RESPONSE _MESSAGE_CREATOR_PRODUCT_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PRODUCT_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 1425
; }
; /**************************************************************************
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 8, chM, NO6, NO2, NO0, NO5, chC, chR, NULL};
; */
; void MESSAGE_CREATOR_PRODUCT_RESPONSE(void)
; {
	.dbline 1426
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1431
; #ifdef WARD_BECK
;  __flash char *p = "AV6202A";
; #endif
; #ifdef COBALT
;  __flash char *p = "9233";
	ldi R24,<L509
	ldi R25,>L509
	movw R10,R24
	.dbline 1434
; #endif
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1436
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1437
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1438
;  *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 1439
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L514
L513:
	.dbline 1441
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1442
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1443
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1444
; 	   }
L514:
	.dbline 1441
	cp R22,R20
	cpc R23,R21
	brlt L513
X168:
	.dbline 1445
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1447
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1448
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
L508:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PRODUCT _MESSAGE_CREATOR_PRODUCT fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PRODUCT::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 1457
;  
; }
; /*******************************************************************
; // Product ID 
; const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_PRODUCT(void)
; {
	.dbline 1458
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1459
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1460
;  __flash char *p = "Product";
	ldi R24,<L521
	ldi R25,>L521
	movw R10,R24
	.dbline 1462
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1464
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1465
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1466
;  *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 1467
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1468
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1469
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1470
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1471
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1472
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 1473
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L532
L531:
	.dbline 1474
;  while (i < string_length){
	.dbline 1475
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1476
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1477
; 	   }
L532:
	.dbline 1474
	cp R22,R20
	cpc R23,R21
	brlt L531
X169:
	.dbline 1478
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1479
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1480
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1481
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1483
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1484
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
L520:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 1490
; }
; /***********************************************************************
; char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
; */
; void MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE(void)
; {
	.dbline 1491
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1492
;  __flash char *p = "1.00";
	ldi R24,<L544
	ldi R25,>L544
	movw R10,R24
	.dbline 1494
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1496
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1497
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1498
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 1499
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L549
L548:
	.dbline 1501
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1502
;  	   if (i == 3)
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne L551
X170:
	.dbline 1503
; 	   	  *(Current_Message + 4 + i) = 0x30 + SOFTWARE_VERSION;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,49
	std z+0,R24
	xjmp L552
L551:
	.dbline 1505
; 	   else
; 	      *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
L552:
	.dbline 1506
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1507
; 	   }
L549:
	.dbline 1501
	cp R22,R20
	cpc R23,R21
	brlt L548
X171:
	.dbline 1508
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1510
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1511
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
L543:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_SOFTWARE_REVISION _MESSAGE_CREATOR_SOFTWARE_REVISION fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_SOFTWARE_REVISION::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 1521
;  
; }
; /***************************************************************
; // Software Revision
; const char ParameterSoftware_Message[] = {0x00, 0x01, 0x0B, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
; 							chR, che, chv, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_SOFTWARE_REVISION(void)
; {
	.dbline 1522
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1523
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1524
;  __flash char *p = "Software Rev";
	ldi R24,<L559
	ldi R25,>L559
	movw R10,R24
	.dbline 1526
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1528
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1529
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1530
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 1531
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1532
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1533
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1534
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1535
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1536
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 1537
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L570
L569:
	.dbline 1538
;  while (i < string_length){
	.dbline 1539
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1540
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1541
; 	   }
L570:
	.dbline 1538
	cp R22,R20
	cpc R23,R21
	brlt L569
X172:
	.dbline 1542
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1543
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1544
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1545
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1547
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1548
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
L558:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_NAME_RESPONSE _MESSAGE_CREATOR_NAME_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_NAME_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 1552
; }
; /***********************************************************************/
; void MESSAGE_CREATOR_NAME_RESPONSE(void)
; {
	.dbline 1553
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1554
;  __flash char *p = "Analog Video Distribution Amplifier";
	ldi R24,<L582
	ldi R25,>L582
	movw R10,R24
	.dbline 1556
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1558
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1559
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1560
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 1561
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L587
L586:
	.dbline 1563
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1564
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1565
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1566
; 	   }
L587:
	.dbline 1563
	cp R22,R20
	cpc R23,R21
	brlt L586
X173:
	.dbline 1567
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1569
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1570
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
L581:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_NAME _MESSAGE_CREATOR_NAME fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_NAME::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 1579
;  
; }
; /****************************************************************
; // Product Name 
; const char ParameterName_Message[] = {0x00, 0x01, 0x06, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_NAME(void)
; {
	.dbline 1580
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1581
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1582
;  __flash char *p = "Name";
	ldi R24,<L594
	ldi R25,>L594
	movw R10,R24
	.dbline 1584
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1586
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1587
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1588
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 1589
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1590
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1591
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1592
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1593
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1594
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 1595
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L605
L604:
	.dbline 1596
;  while (i < string_length){
	.dbline 1597
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1598
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1599
; 	   }
L605:
	.dbline 1596
	cp R22,R20
	cpc R23,R21
	brlt L604
X174:
	.dbline 1600
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1601
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1602
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1603
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1605
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1606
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
L593:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_24 _MESSAGE_CREATOR_PARAMETER_24 fV
;              j -> R10,R11
; version_number -> R14
;              p -> R10,R11
; string_length_parameter -> R22,R23
;         offset -> R10,R11
;  running_total -> R20,R21
;              i -> y+2
	.even
_MESSAGE_CREATOR_PARAMETER_24::
	xcall push_xgsetF0FC
	sbiw R28,4
	.dbline -1
	.dbline 1610
; }
; /*******************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_24(void)
; {
	.dbline 1612
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+3,R1
	std y+2,R0
	.dbline 1612
	.dbline 1612
	clr R20
	clr R21
	.dbline 1613
;  char version_number = 0;
	clr R14
	.dbline 1614
;  __flash char *p = "Video Status";
	ldi R24,<L617
	ldi R25,>L617
	movw R10,R24
	.dbline 1620
;  
; // int string_length_entries[P21_ENTRIES];
; // int value[P21_ENTRIES];
; // __flash char *p_entries[P21_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R22,R16
	.dbline 1622
;  
;  p21_entries[0] = "No Video Detected";
	ldi R24,<L618
	ldi R25,>L618
	sts _p21_entries+1,R25
	sts _p21_entries,R24
	.dbline 1623
;  p21_value[0] = 0x0002;
	ldi R24,2
	ldi R25,0
	sts _p21_value+1,R25
	sts _p21_value,R24
	.dbline 1624
;  p21_string_length_entries[0] = cstrlen(p21_entries[0]);
	lds R16,_p21_entries
	lds R17,_p21_entries+1
	xcall _cstrlen
	sts _p21_string_length_entries+1,R17
	sts _p21_string_length_entries,R16
	.dbline 1626
;  
;  p21_entries[1] = "NTSC";
	ldi R24,<L620
	ldi R25,>L620
	sts _p21_entries+2+1,R25
	sts _p21_entries+2,R24
	.dbline 1627
;  p21_value[1] = 0x0100;
	ldi R24,256
	ldi R25,1
	sts _p21_value+2+1,R25
	sts _p21_value+2,R24
	.dbline 1628
;  p21_string_length_entries[1] = cstrlen(p21_entries[1]);
	lds R16,_p21_entries+2
	lds R17,_p21_entries+2+1
	xcall _cstrlen
	movw R12,R16
	sts _p21_string_length_entries+2+1,R13
	sts _p21_string_length_entries+2,R12
	.dbline 1630
;  
;  p21_entries[2] = "PAL";
	ldi R24,<L625
	ldi R25,>L625
	sts _p21_entries+4+1,R25
	sts _p21_entries+4,R24
	.dbline 1631
;  p21_value[2] = 0x0200;
	ldi R24,512
	ldi R25,2
	sts _p21_value+4+1,R25
	sts _p21_value+4,R24
	.dbline 1632
;  p21_string_length_entries[2] = cstrlen(p21_entries[2]);
	lds R16,_p21_entries+4
	lds R17,_p21_entries+4+1
	xcall _cstrlen
	movw R12,R16
	sts _p21_string_length_entries+4+1,R13
	sts _p21_string_length_entries+4,R12
	.dbline 1634
;  
;  p21_entries[3] = "480p";
	ldi R24,<L630
	ldi R25,>L630
	sts _p21_entries+6+1,R25
	sts _p21_entries+6,R24
	.dbline 1635
;  p21_value[3] = 0x0300;
	ldi R24,768
	ldi R25,3
	sts _p21_value+6+1,R25
	sts _p21_value+6,R24
	.dbline 1636
;  p21_string_length_entries[3] = cstrlen(p21_entries[3]);
	lds R16,_p21_entries+6
	lds R17,_p21_entries+6+1
	xcall _cstrlen
	movw R12,R16
	sts _p21_string_length_entries+6+1,R13
	sts _p21_string_length_entries+6,R12
	.dbline 1638
;   
;  p21_entries[4] = "576p";
	ldi R24,<L635
	ldi R25,>L635
	sts _p21_entries+8+1,R25
	sts _p21_entries+8,R24
	.dbline 1639
;  p21_value[4] = 0x0400;
	ldi R24,1024
	ldi R25,4
	sts _p21_value+8+1,R25
	sts _p21_value+8,R24
	.dbline 1640
;  p21_string_length_entries[4] = cstrlen(p21_entries[4]);
	lds R16,_p21_entries+8
	lds R17,_p21_entries+8+1
	xcall _cstrlen
	movw R12,R16
	sts _p21_string_length_entries+8+1,R13
	sts _p21_string_length_entries+8,R12
	.dbline 1642
;  
;  p21_entries[5] = "720p";
	ldi R24,<L640
	ldi R25,>L640
	sts _p21_entries+10+1,R25
	sts _p21_entries+10,R24
	.dbline 1643
;  p21_value[5] = 0x0500;
	ldi R24,1280
	ldi R25,5
	sts _p21_value+10+1,R25
	sts _p21_value+10,R24
	.dbline 1644
;  p21_string_length_entries[5] = cstrlen(p21_entries[5]);
	lds R16,_p21_entries+10
	lds R17,_p21_entries+10+1
	xcall _cstrlen
	movw R12,R16
	sts _p21_string_length_entries+10+1,R13
	sts _p21_string_length_entries+10,R12
	.dbline 1646
;  
;  p21_entries[6] = "1080i";
	ldi R24,<L645
	ldi R25,>L645
	sts _p21_entries+12+1,R25
	sts _p21_entries+12,R24
	.dbline 1647
;  p21_value[6] = 0x0600;
	ldi R24,1536
	ldi R25,6
	sts _p21_value+12+1,R25
	sts _p21_value+12,R24
	.dbline 1648
;  p21_string_length_entries[6] = cstrlen(p21_entries[6]);
	lds R16,_p21_entries+12
	lds R17,_p21_entries+12+1
	xcall _cstrlen
	movw R12,R16
	sts _p21_string_length_entries+12+1,R13
	sts _p21_string_length_entries+12,R12
	.dbline 1650
;  
;  p21_entries[7] = "1080p";
	ldi R24,<L650
	ldi R25,>L650
	sts _p21_entries+14+1,R25
	sts _p21_entries+14,R24
	.dbline 1651
;  p21_value[7] = 0x0700;
	ldi R24,1792
	ldi R25,7
	sts _p21_value+14+1,R25
	sts _p21_value+14,R24
	.dbline 1652
;  p21_string_length_entries[7] = cstrlen(p21_entries[7]);
	lds R16,_p21_entries+14
	lds R17,_p21_entries+14+1
	xcall _cstrlen
	movw R12,R16
	sts _p21_string_length_entries+14+1,R13
	sts _p21_string_length_entries+14,R12
	.dbline 1654
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1655
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 1656
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 1657
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1658
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1659
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1660
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1661
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1662
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 1663
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1664
;  i = 0;
	clr R0
	clr R1
	std y+3,R1
	std y+2,R0
	xjmp L664
L663:
	.dbline 1665
;  while (i < string_length_parameter){
	.dbline 1666
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+2
	ldd R31,y+3
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+2
	ldd R31,y+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1667
; 	   i++;
	ldd R24,y+2
	ldd R25,y+3
	adiw R24,1
	std y+3,R25
	std y+2,R24
	.dbline 1668
; 	   }
L664:
	.dbline 1665
	ldd R0,y+2
	ldd R1,y+3
	cp R0,R22
	cpc R1,R23
	brlt L663
X175:
	.dbline 1669
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1670
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 1671
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1672
;  *(Current_Message + 11 + string_length_parameter + 3) = P21_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 1673
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R10,R24
	.dbline 1674
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1675
;  i = 0;
	clr R0
	clr R1
	std y+3,R1
	std y+2,R0
	.dbline 1676
;  Message_counter = 0;
	clr R3
	sts _Message_counter+1,R3
	sts _Message_counter,R2
	xjmp L675
L674:
	.dbline 1677
;  while (Message_counter < P21_ENTRIES){
	.dbline 1678
;  	  WDR();
	wdr
	.dbline 1679
; 	  *(Current_Message + offset + running_total + 0) = (p21_value[Message_counter] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	ldi R24,<_p21_value
	ldi R25,>_p21_value
	lds R26,_Message_counter
	lds R27,_Message_counter+1
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 1680
;  	  *(Current_Message + offset + running_total + 1) = (p21_value[Message_counter] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,1
	ldi R24,<_p21_value
	ldi R25,>_p21_value
	lds R26,_Message_counter
	lds R27,_Message_counter+1
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 1681
;  	  *(Current_Message + offset + running_total + 2) = p21_string_length_entries[Message_counter] + 1;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,2
	ldi R24,<_p21_string_length_entries
	ldi R25,>_p21_string_length_entries
	lds R26,_Message_counter
	lds R27,_Message_counter+1
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	adiw R24,1
	std z+0,R24
	.dbline 1682
;  	  i = 0;
	clr R0
	clr R1
	std y+3,R1
	std y+2,R0
	xjmp L678
L677:
	.dbline 1683
; 	  while (i < p21_string_length_entries[Message_counter]){
	.dbline 1684
;  	   		WDR();
	wdr
	.dbline 1685
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p21_entries[Message_counter]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+2
	ldd R31,y+3
	add R30,R24
	adc R31,R25
	ldi R24,<_p21_entries
	ldi R25,>_p21_entries
	lds R26,_Message_counter
	lds R27,_Message_counter+1
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+2
	ldd R27,y+3
	add R26,R2
	adc R27,R3
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1686
; 	   		i++;
	ldd R24,y+2
	ldd R25,y+3
	adiw R24,1
	std y+3,R25
	std y+2,R24
	.dbline 1687
; 	   		}
L678:
	.dbline 1683
	ldi R24,<_p21_string_length_entries
	ldi R25,>_p21_string_length_entries
	lds R30,_Message_counter
	lds R31,_Message_counter+1
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R0,y+2
	ldd R1,y+3
	cp R0,R2
	cpc R1,R3
	brge X178
	xjmp L677
X178:
X176:
	.dbline 1688
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	movw R30,R0
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1689
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1690
; 	  Message_counter++;
	lds R24,_Message_counter
	lds R25,_Message_counter+1
	adiw R24,1
	sts _Message_counter+1,R25
	sts _Message_counter,R24
	.dbline 1691
;  	  }
L675:
	.dbline 1677
	lds R24,_Message_counter
	lds R25,_Message_counter+1
	cpi R24,8
	ldi R30,0
	cpc R25,R30
	brge X179
	xjmp L674
X179:
X177:
	.dbline 1693
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1694
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1696
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1697
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Current_Message_Parameter+2+1,R11
	sts _Current_Message_Parameter+2,R10
	.dbline -2
L616:
	.dbline 0 ; func end
	adiw R28,4
	xjmp pop_xgsetF0FC
	.dbsym r j 10 I
	.dbsym r version_number 14 c
	.dbsym r p 10 pc
	.dbsym r string_length_parameter 22 I
	.dbsym r offset 10 I
	.dbsym r running_total 20 I
	.dbsym l i 2 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_2E _MESSAGE_CREATOR_PARAMETER_2E fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+16
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+14
	.even
_MESSAGE_CREATOR_PARAMETER_2E::
	xcall push_xgsetF0FC
	sbiw R28,17
	.dbline -1
	.dbline 1938
; }
; /*************************************************************************************
; #define P22_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_22(void)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  __flash char *p = "External AES Input 1";
;  
;  int string_length_entries[P22_ENTRIES];
;  int value[P22_ENTRIES];
;  __flash char *p_entries[P22_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
;  
;  p_entries[0] = "Unlocked";
;  value[0] = 0x0000;
;  string_length_entries[0] = cstrlen(p_entries[0]);
;  
;  p_entries[1] = "Locked-PCM";
;  value[1] = 0x0001;
;  string_length_entries[1] = cstrlen(p_entries[1]);
;  
;  p_entries[2] = "Locked-Dolby E";
;  value[2] = 0x0002;
;  string_length_entries[2] = cstrlen(p_entries[2]);
;  
;  p_entries[3] = "Locked-Dolby AC3";
;  value[3] = 0x0003;
;  string_length_entries[3] = cstrlen(p_entries[3]);
;  
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x02;
;  *(Current_Message + 2) = 0x02;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  //*(Current_Message + 9) = WIDGET_ICON_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P22_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P22_ENTRIES){
;  	  
; 	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries[j]){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /*******************************************************************************
; #define P23_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_23(void)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  __flash char *p = "External AES Input 2";
;  
;  int string_length_entries[P23_ENTRIES];
;  int value[P23_ENTRIES];
;  __flash char *p_entries[P23_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
;  
;  p_entries[0] = "Unlocked";
;  value[0] = 0x0000;
;  string_length_entries[0] = cstrlen(p_entries[0]);
;  
;  p_entries[1] = "Locked-PCM";
;  value[1] = 0x0001;
;  string_length_entries[1] = cstrlen(p_entries[1]);
;  
;  p_entries[2] = "Locked-Dolby E";
;  value[2] = 0x0002;
;  string_length_entries[2] = cstrlen(p_entries[2]);
;  
;  p_entries[3] = "Locked-Dolby AC3";
;  value[3] = 0x0003;
;  string_length_entries[3] = cstrlen(p_entries[3]);
;  
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x02;
;  *(Current_Message + 2) = 0x03;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P23_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P23_ENTRIES){
;  	  
; 	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries[j]){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /*****************************************************************************
; #define P2D_ENTRIES 21
; void MESSAGE_CREATOR_PARAMETER_2D(void)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 0;
;  __flash char *p = "VANC Detected";
;  
;  int string_length_entries;
;  __flash char *p_entries[P2D_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
;  
;  p_entries[0] = "Not Detected";
;  p_entries[1] = "Line 1";
;  p_entries[2] = "Line 2";
;  p_entries[3] = "Line 3";
;  p_entries[4] = "Line 4";
;  p_entries[5] = "Line 5";
;  p_entries[6] = "Line 6";
;  p_entries[7] = "Line 7";
;  p_entries[8] = "Line 8";
;  p_entries[9] = "Line 9";
;  p_entries[10] = "Line 10";
;  p_entries[11] = "Line 11";
;  p_entries[12] = "Line 12";
;  p_entries[13] = "Line 13";
;  p_entries[14] = "Line 14";
;  p_entries[15] = "Line 15";
;  p_entries[16] = "Line 16";
;  p_entries[17] = "Line 17";
;  p_entries[18] = "Line 18";
;  p_entries[19] = "Line 19";
;  p_entries[20] = "Line 20";
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x02;
;  *(Current_Message + 2) = 0x0D;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P2D_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P2D_ENTRIES){
;  	  string_length_entries = cstrlen(p_entries[j]);
;    	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /******************************************************************************/
; #define P2E_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_2E(void)
; {
	.dbline 1940
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 1940
	.dbline 1940
	.dbline 1941
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 1942
;  __flash char *p = "VANC Line Number";
	ldi R24,<L687
	ldi R25,>L687
	movw R14,R24
	.dbline 1949
;  
;  int string_length_entries[P2E_ENTRIES];
;  int value[P2E_ENTRIES];
;  char *p_entries[P2E_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1951
;  
;  lower = 0x0000;
	clr R12
	clr R13
	.dbline 1952
;  upper = 0x07FF;
	ldi R24,2047
	ldi R25,7
	movw R10,R24
	.dbline 1953
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 1955
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1956
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 1957
;  *(Current_Message + 2) = 0x0E;
	ldi R24,14
	sts _Current_Message+2,R24
	.dbline 1958
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 1959
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1960
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1961
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1962
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1963
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 1964
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1965
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L698
L697:
	.dbline 1966
;  while (i < string_length_parameter){
	.dbline 1967
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R14
	adc R31,R15
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1968
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1969
; 	   }
L698:
	.dbline 1966
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L697
X180:
	.dbline 1970
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1971
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1972
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1973
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 1974
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 1975
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 1976
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 1977
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 1978
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 1980
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 1982
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1983
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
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
L686:
	.dbline 0 ; func end
	adiw R28,17
	xjmp pop_xgsetF0FC
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 16 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 14 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_2F _MESSAGE_CREATOR_PARAMETER_2F fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_2F::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 1994
; }
; /******************************************************************************
; // EMBEDDED INPUT
; const char Parameter2F_Message[] = {0x00, 0x02, 0x0F, 24, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 15, 
; 							chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chu, chd, chi, cho, NULL, NULL_CONSTRAINT, 0};
; 
; */
; #define P2F_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_2F(void)
; {
	.dbline 1995
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1996
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1997
;  __flash char *p = "Embedded Audio";
	ldi R24,<L723
	ldi R25,>L723
	movw R10,R24
	.dbline 1999
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 2001
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2002
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 2003
;  *(Current_Message + 2) = 0x0F;
	ldi R24,15
	sts _Current_Message+2,R24
	.dbline 2004
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 2005
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 2006
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 2007
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 2008
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 2009
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 2010
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L734
L733:
	.dbline 2011
;  while (i < string_length){
	.dbline 2012
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2013
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 2014
; 	   }
L734:
	.dbline 2011
	cp R22,R20
	cpc R23,R21
	brlt L733
X181:
	.dbline 2015
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2016
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2017
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2018
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 2020
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2021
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
L722:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_MENU_NAME1 _MESSAGE_CREATOR_MENU_NAME1 fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_MENU_NAME1::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4147
; }
; /*****************************************************************************
; void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void)
; {
;  int string_length, i = 0;
;  char *p = "EEPP  ----  ----  ----";
;  
;  string_length = strlen(p);
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x02;
;  *(Current_Message + 2) = 0x0F;
;  *(Current_Message + 3) = string_length + 1;
;  //*(Current_Message + 4) = "www.ward-beck.com";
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
; /******************************************************************************
; #define P210_ENTRIES 25
; void MESSAGE_CREATOR_PARAMETER_210(void)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 0;
;  char *p = "Configuration";
;  
;  int string_length_entries;
;  char *p_entries[P210_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = "No Metadata";
;  p_entries[1] = "5.1+2";
;  p_entries[2] = "5.1+2x1";
;  p_entries[3] = "4+4";
;  p_entries[4] = "4+2x2";
;  p_entries[5] = "4+2+2x1";
;  p_entries[6] = "4+4x1";
;  p_entries[7] = "4x2";
;  p_entries[8] = "3x2+2x1";
;  p_entries[9] = "2x2+4x1";
;  p_entries[10] = "2+6x1";
;  p_entries[11] = "8x1";
;  p_entries[12] = "5.1";
;  p_entries[13] = "4+2";
;  p_entries[14] = "4+2x1";
;  p_entries[15] = "3x2";
;  p_entries[16] = "2x2+2x1";
;  p_entries[17] = "2+4x1";
;  p_entries[18] = "6x1";
;  p_entries[19] = "4";
;  p_entries[20] = "2+2";
;  p_entries[21] = "2+2x1";
;  p_entries[22] = "4x1";
;  p_entries[23] = "7.1";
;  p_entries[24] = "7.1 Screen";
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x02;
;  *(Current_Message + 2) = 0x10;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P210_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P210_ENTRIES){
;  	  string_length_entries = strlen(p_entries[j]);
;    	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /**********************************************************************************
; #define P214_ENTRIES 17
; void MESSAGE_CREATOR_PARAMETER_214(void)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 0;
;  char *p = "Frame Rate";
;  
;  int string_length_entries;
;  char *p_entries[P214_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = " ";
;  p_entries[1] = "Reserved";
;  p_entries[2] = "23.98 Hz";
;  p_entries[3] = "24 Hz";
;  p_entries[4] = "25 Hz";
;  p_entries[5] = "29.97 Hz";
;  p_entries[6] = "30 Hz";
;  p_entries[7] = "Reserved";
;  p_entries[8] = "Reserved";
;  p_entries[9] = "Reserved";
;  p_entries[10] = "Reserved";
;  p_entries[11] = "Reserved";
;  p_entries[12] = "Reserved";
;  p_entries[13] = "Reserved";
;  p_entries[14] = "Reserved";
;  p_entries[15] = "Reserved";
;  p_entries[16] = "Reserved";
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x02;
;  *(Current_Message + 2) = 0x14;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P214_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P214_ENTRIES){
;  	  string_length_entries = strlen(p_entries[j]);
;  	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /*******************************************************************************
; #define P215_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_215(void)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Revision id";
;  
;  int string_length_entries[P215_ENTRIES];
;  int value[P215_ENTRIES];
;  char *p_entries[P215_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 15;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x02;
;  *(Current_Message + 2) = 0x15;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /****************************************************************************
; #define P216_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_216(void)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Originator id";
;  
;  int string_length_entries[P216_ENTRIES];
;  int value[P216_ENTRIES];
;  char *p_entries[P216_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 15;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x02;
;  *(Current_Message + 2) = 0x16;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /***********************************************************************************
; #define P51_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_51(void)
; {
;  int string_length, i = 0;
;  char version_number = 2;
;  char *p = "Raw Data";
;  
;  string_length = strlen(p);
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x05;
;  *(Current_Message + 2) = 0x01;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
;  *(Current_Message + 10) = string_length + 1;
;  while (i < string_length){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length) = NULL;
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
;  *(Current_Message + 11 + string_length + 2) = 0;
;  *(Current_Message + 3) = string_length + 7 + 3;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /***************************************************************************************
; #define P52_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_52(void)
; {
;  int string_length, i = 0;
;  char version_number = 2;
;  char *p = "Metadata";
;  
;  string_length = strlen(p);
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x05;
;  *(Current_Message + 2) = 0x02;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TITLE_HEADER;
;  *(Current_Message + 10) = string_length + 1;
;  while (i < string_length){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length) = NULL;
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
;  *(Current_Message + 11 + string_length + 2) = 0;
;  *(Current_Message + 3) = string_length + 7 + 3;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /******************************************************************************
; #define P52_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_52_RESPONSE(void)
; {
;  int string_length, i = 0;
;  char version_number = 2;
;  char *p = "Dolby AC-3";
;  
;  string_length = strlen(p);
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x05;
;  *(Current_Message + 2) = 0x02;
;  *(Current_Message + 3) = string_length + 1;
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
;  	   *(Current_Message + 4 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 4 + string_length) = NULL;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  }
; /******************************************************************************
; #define P52_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
;  int string_length, i = 0;
;  char version_number = 2;
;  char *p = "Dolby AC-3";
;  
;  string_length = strlen(p);
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 3) = string_length + 1;
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
;  	   *(Current_Message + 4 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 4 + string_length) = NULL;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  }
; /******************************************************************************
; #define P53_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_53(void)
; {
;  int string_length, i = 0;
;  char version_number = 2;
;  char *p = "Dolby E";
;  
;  string_length = strlen(p);
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x05;
;  *(Current_Message + 2) = 0x03;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
;  *(Current_Message + 10) = string_length + 1;
;  while (i < string_length){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length) = NULL;
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
;  *(Current_Message + 11 + string_length + 2) = 0;
;  *(Current_Message + 3) = string_length + 7 + 3;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /**************************************************************************
; #define P54_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_54(void)
; {
;  int string_length, i = 0;
;  char version_number = 2;
;  char *p = "PGM 1";
;  
;  string_length = strlen(p);
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x05;
;  *(Current_Message + 2) = 0x04;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
;  *(Current_Message + 10) = string_length + 1;
;  while (i < string_length){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length) = NULL;
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
;  *(Current_Message + 11 + string_length + 2) = 0;
;  *(Current_Message + 3) = string_length + 7 + 3;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /******************************************************************************
; #define P55_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_55(void)
; {
;  int string_length, i = 0;
;  char version_number = 2;
;  char *p = "PGM 2";
;  
;  string_length = strlen(p);
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x05;
;  *(Current_Message + 2) = 0x05;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
;  *(Current_Message + 10) = string_length + 1;
;  while (i < string_length){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length) = NULL;
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
;  *(Current_Message + 11 + string_length + 2) = 0;
;  *(Current_Message + 3) = string_length + 7 + 3;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /*****************************************************************************
; #define P56_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_56(void)
; {
;  int string_length, i = 0;
;  char version_number = 2;
;  char *p = "Dolby E";
;  
;  string_length = strlen(p);
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x05;
;  *(Current_Message + 2) = 0x06;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TITLE_HEADER;
;  *(Current_Message + 10) = string_length + 1;
;  while (i < string_length){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length) = NULL;
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
;  *(Current_Message + 11 + string_length + 2) = 0;
;  *(Current_Message + 3) = string_length + 7 + 3;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /******************************************************************************
; #define P57_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_57(void)
; {
;  int string_length, i = 0;
;  char version_number = 2;
;  char *p = "Dolby E";
;  
;  string_length = strlen(p);
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x05;
;  *(Current_Message + 2) = 0x07;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_LINE_ONLY;
;  *(Current_Message + 10) = string_length + 1;
;  while (i < string_length){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length) = NULL;
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
;  *(Current_Message + 11 + string_length + 2) = 0;
;  *(Current_Message + 3) = string_length + 7 + 3;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; #ifdef M6205A
; /*********************************************************************************
; #define P61_ENTRIES 8
; void MESSAGE_CREATOR_PARAMETER_HEADER(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = " ";
;  
;  int string_length_entries;
;  int value[P61_ENTRIES];
;  char *p_entries[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = "PGM 1";
;  p_entries[1] = "PGM 2";
;  p_entries[2] = "PGM 3";
;  p_entries[3] = "PGM 4";
;  p_entries[4] = "PGM 5";
;  p_entries[5] = "PGM 6";
;  p_entries[6] = "PGM 7";
;  p_entries[7] = "PGM 8";
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  //*(Current_Message + 6) = P61_ENTRIES*2;
;  *(Current_Message + 6) = max_programs*2;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_ARRAY_HEADER_HORIZONTAL;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  //*(Current_Message + 11 + string_length_parameter + 3) = P61_ENTRIES;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = max_programs;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  //while (j < P61_ENTRIES){
;  while (j < max_programs){
;  	  string_length_entries = strlen(p_entries[j]);
;  	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /**********************************************************************************
; unsigned int MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Channel";
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  value[0] = 0;
;  value[1] = 1;
;  value[2] = 2;
;  value[3] = 3;
;  value[4] = 4;
;  value[5] = 5;
;  value[6] = 6;
;  value[7] = 7;
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  //*(Current_Message + 3) = P61_ENTRIES;
;  *(Current_Message + 3) = max_programs;
;  offset = 3;
;  running_total = 1;
;  i = 0;
;  //while (j < P61_ENTRIES){
;  while (j < max_programs){
;    	   WDR();
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
;  	  running_total = running_total + 2;
; 	  j++;
; 	  }
; 	   
;  //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
;  Current_Message_Parameter.length = (max_programs*2) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
;  return value[index];
; }
; /**************************************************************************************************
; #define P62_ENTRIES 9
; void MESSAGE_CREATOR_PARAMETER_ACMOD(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "ac3_acmod";
;  
;  char *p_entries[P62_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = "";
;  p_entries[1] = "Reserved";
;  p_entries[2] = "1/0";
;  p_entries[3] = "2/0";
;  p_entries[4] = "3/0";
;  p_entries[5] = "2/1";
;  p_entries[6] = "3/1";
;  p_entries[7] = "2/2";
;  p_entries[8] = "3/2";
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  //*(Current_Message + 6) = P61_ENTRIES*2;
;  *(Current_Message + 6) = max_programs*2;
;  *(Current_Message + 7) = ACCESS_READWRITE;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P62_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P62_ENTRIES){
;  	  string_length_entries = strlen(p_entries[j]);
;    	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /**********************************************************************************
; unsigned int MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "PGM 1";
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  value[0] = acmod[0];
;  value[1] = acmod[1];
;  value[2] = acmod[2];
;  value[3] = acmod[3];
;  value[4] = acmod[4];
;  value[5] = acmod[5];
;  value[6] = acmod[6];
;  value[7] = acmod[7];
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  //*(Current_Message + 3) = P61_ENTRIES;
;  *(Current_Message + 3) = max_programs;
;  offset = 3;
;  running_total = 1;
;  i = 0;
;  //while (j < P61_ENTRIES){
;  while (j < max_programs){
;  	  
; 	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
;  	  running_total = running_total + 2;
; 	  j++;
; 	  }
; 	   
;  //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
;  Current_Message_Parameter.length = (max_programs*2) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
;  return value[index];
; }
; 
; /*******************************************************************************
; #define P63_ENTRIES 3
; void MESSAGE_CREATOR_PARAMETER_AC3LFEON(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "ac3_LFEon";
;  
;  int string_length_entries;
;  char *p_entries[P63_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = "";
;  p_entries[1] = "OFF";
;  p_entries[2] = "ON";
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  //*(Current_Message + 6) = P61_ENTRIES*2;
;  *(Current_Message + 6) = max_programs*2;
;  *(Current_Message + 7) = ACCESS_READWRITE;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P63_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P63_ENTRIES){
;  	  string_length_entries = strlen(p_entries[j]);
;    	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /**********************************************************************************
; unsigned int MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Channel";
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  value[0] = lfeon[0];
;  value[1] = lfeon[1];
;  value[2] = lfeon[2];
;  value[3] = lfeon[3];
;  value[4] = lfeon[4];
;  value[5] = lfeon[5];
;  value[6] = lfeon[6];
;  value[7] = lfeon[7];
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  //*(Current_Message + 3) = P61_ENTRIES;
;  *(Current_Message + 3) = max_programs;
;  offset = 3;
;  running_total = 1;
;  i = 0;
;  //while (j < P61_ENTRIES){
;  while (j < max_programs){
;    	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
;  	  running_total = running_total + 2;
; 	  j++;
; 	  }
; 	   
;  //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
;  Current_Message_Parameter.length = (max_programs*2) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
;  return value[index];
; }
; /*******************************************************************************
; #define P64_ENTRIES 22
; void MESSAGE_CREATOR_PARAMETER_DATARATE(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "ac3_datarate (kbps)";
;  
;  int string_length_entries;
;  char *p_entries[P64_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = "";
;  p_entries[1] = "32";
;  p_entries[2] = "40";
;  p_entries[3] = "48";
;  p_entries[4] = "56";
;  p_entries[5] = "64";
;  p_entries[6] = "80";
;  p_entries[7] = "96";
;  p_entries[8] = "112";
;  p_entries[9] = "128";
;  p_entries[10] = "160";
;  p_entries[11] = "192";
;  p_entries[12] = "224";
;  p_entries[13] = "256";
;  p_entries[14] = "320";
;  p_entries[15] = "384";
;  p_entries[16] = "448";
;  p_entries[17] = "512";
;  p_entries[18] = "576";
;  p_entries[19] = "640";
;  p_entries[20] = "Reserved";
;  p_entries[21] = "Not Specified";
; 
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  //*(Current_Message + 6) = P61_ENTRIES*2;
;  *(Current_Message + 6) = max_programs*2;
;  *(Current_Message + 7) = ACCESS_READWRITE;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P64_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P64_ENTRIES){
;  	  string_length_entries = strlen(p_entries[j]);
;    	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /**********************************************************************************
; unsigned int MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Channel";
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  value[0] = datarate[0];
;  value[1] = datarate[1];
;  value[2] = datarate[2];
;  value[3] = datarate[3];
;  value[4] = datarate[4];
;  value[5] = datarate[5];
;  value[6] = datarate[6];
;  value[7] = datarate[7];
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  //*(Current_Message + 3) = P61_ENTRIES;
;  *(Current_Message + 3) = max_programs;
;  offset = 3;
;  running_total = 1;
;  i = 0;
;  //while (j < P61_ENTRIES){
;  while (j < max_programs){
;  	  
; 	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
;  	  running_total = running_total + 2;
; 	  j++;
; 	  }
; 	   
;  //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
;  Current_Message_Parameter.length = (max_programs*2) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
;  return value[index];
; }
; 
; /******************************************************************************							
; #define P65_ENTRIES 5
; void MESSAGE_CREATOR_PARAMETER_AC3CLEV(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "ac3_center_mixlevel (dB)";
;  
;  int string_length_entries;
;  char *p_entries[P65_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = " ";
;  p_entries[1] = "-3.0";
;  p_entries[2] = "-4.5";
;  p_entries[3] = "-6.0";
;  p_entries[4] = "Reserved";
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  //*(Current_Message + 6) = P61_ENTRIES*2;
;  *(Current_Message + 6) = max_programs*2;
;  *(Current_Message + 7) = ACCESS_READWRITE;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P65_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P65_ENTRIES){
;  	  string_length_entries = strlen(p_entries[j]);
; 	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /**********************************************************************************
; unsigned int MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Channel";
;  
;  int string_length_entries;
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  value[0] = clev[0];
;  value[1] = clev[1];
;  value[2] = clev[2];
;  value[3] = clev[3];
;  value[4] = clev[4];
;  value[5] = clev[5];
;  value[6] = clev[6];
;  value[7] = clev[7];
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  //*(Current_Message + 3) = P61_ENTRIES;
;  *(Current_Message + 3) = max_programs;
;  offset = 3;
;  running_total = 1;
;  i = 0;
;  //while (j < P61_ENTRIES){
;  while (j < max_programs){
;  	  
; 	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
;  	  running_total = running_total + 2;
; 	  j++;
; 	  }
; 	   
;  //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
;  Current_Message_Parameter.length = (max_programs*2) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
;  return value[index];
; }
; /********************************************************************************						
; #define P66_ENTRIES 5
; void MESSAGE_CREATOR_PARAMETER_AC3SLEV(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "ac3_surround mixlevel (dB)";
;  
;  int string_length_entries;
;  char *p_entries[P66_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = " ";
;  p_entries[1] = "-3.0";
;  p_entries[2] = "-6.0";
;  p_entries[3] = "0.0";
;  p_entries[4] = "Reserved";
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  //*(Current_Message + 6) = P61_ENTRIES*2;
;  *(Current_Message + 6) = max_programs*2;
;  *(Current_Message + 7) = ACCESS_READWRITE;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P66_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P66_ENTRIES){
;  	  string_length_entries = strlen(p_entries[j]);
; 	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /**********************************************************************************
; unsigned int MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Channel";
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  value[0] = slev[0];
;  value[1] = slev[1];
;  value[2] = slev[2];
;  value[3] = slev[3];
;  value[4] = slev[4];
;  value[5] = slev[5];
;  value[6] = slev[6];
;  value[7] = slev[7];
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  //*(Current_Message + 3) = P61_ENTRIES;
;  *(Current_Message + 3) = max_programs;
;  offset = 3;
;  running_total = 1;
;  i = 0;
;  //while (j < P61_ENTRIES){
;  while (j < max_programs){
;  	  
; 	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
;  	  running_total = running_total + 2;
; 	  j++;
; 	  }
; 	   
;  //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
;  Current_Message_Parameter.length = (max_programs*2) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
;  return value[index];
; }
; 
; /*******************************************************************************						
; #define P67_ENTRIES 32
; void MESSAGE_CREATOR_PARAMETER_AC3DIALNORM(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "ac3_dialnorm (dB)";
;  
;  int string_length_entries;
;  char *p_entries[P67_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = " ";
;  p_entries[1] = "-1";
;  p_entries[2] = "-2";
;  p_entries[3] = "-3";
;  p_entries[4] = "-4";
;  p_entries[5] = "-5";
;  p_entries[6] = "-6";
;  p_entries[7] = "-7";
;  p_entries[8] = "-8";
;  p_entries[9] = "-9";
;  p_entries[10] = "-10";
;  p_entries[11] = "-11";
;  p_entries[12] = "-12";
;  p_entries[13] = "-13";
;  p_entries[14] = "-14";
;  p_entries[15] = "-15";
;  p_entries[16] = "-16";
;  p_entries[17] = "-17";
;  p_entries[18] = "-18";
;  p_entries[19] = "-19";
;  p_entries[20] = "-20";
;  p_entries[21] = "-21";
;  p_entries[22] = "-22";
;  p_entries[23] = "-23";
;  p_entries[24] = "-24";
;  p_entries[25] = "-25";
;  p_entries[26] = "-26";
;  p_entries[27] = "-27";
;  p_entries[28] = "-28";
;  p_entries[29] = "-29";
;  p_entries[30] = "-30";
;  p_entries[31] = "-31";
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  //*(Current_Message + 6) = P61_ENTRIES*2;
;  *(Current_Message + 6) = max_programs*2;
;  *(Current_Message + 7) = ACCESS_READWRITE;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P67_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P67_ENTRIES){
;  	  string_length_entries = strlen(p_entries[j]);
;    	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /**********************************************************************************
; unsigned int MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Channel";
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  value[0] = dialnorm[0];
;  value[1] = dialnorm[1];
;  value[2] = dialnorm[2];
;  value[3] = dialnorm[3];
;  value[4] = dialnorm[4];
;  value[5] = dialnorm[5];
;  value[6] = dialnorm[6];
;  value[7] = dialnorm[7];
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  //*(Current_Message + 3) = P61_ENTRIES;
;  *(Current_Message + 3) = max_programs;
;  offset = 3;
;  running_total = 1;
;  i = 0;
;  //while (j < P61_ENTRIES){
;  while (j < max_programs){
;    
; 	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
;  	  running_total = running_total + 2;
; 	  j++;
; 	  }
; 	   
;  //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
;  Current_Message_Parameter.length = (max_programs*2) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
;  return value[index];
; }
; /**********************************************************************************
; #define P611_ENTRIES 3
; void MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Extended Bitstream";
;  
;  int string_length_entries;
;  char *p_entries[P611_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = " ";
;  p_entries[1] = "OFF";
;  p_entries[2] = "ON";
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  //*(Current_Message + 6) = P61_ENTRIES*2;
;  *(Current_Message + 6) = max_programs*2;
;  *(Current_Message + 7) = ACCESS_READWRITE;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P611_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P611_ENTRIES){
;  	  string_length_entries = strlen(p_entries[j]);
;    	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /**********************************************************************************
; unsigned int MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Channel";
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  value[0] = xbsi1e[0];
;  value[1] = xbsi1e[1];
;  value[2] = xbsi1e[2];
;  value[3] = xbsi1e[3];
;  value[4] = xbsi1e[4];
;  value[5] = xbsi1e[5];
;  value[6] = xbsi1e[6];
;  value[7] = xbsi1e[7];
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  //*(Current_Message + 3) = P61_ENTRIES;
;  *(Current_Message + 3) = max_programs;
;  offset = 3;
;  running_total = 1;
;  i = 0;
;  //while (j < P61_ENTRIES){
;  while (j < max_programs){
;  	  
; 	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
;  	  running_total = running_total + 2;
; 	  j++;
; 	  }
; 	   
;  //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
;  Current_Message_Parameter.length = (max_programs*2) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
;  return value[index];
;  }
; 							
; /******************************************************************************
; #define P612_ENTRIES 5
; void MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Preferred Downmix";
;  
;  int string_length_entries;
;  char *p_entries[P612_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = " ";
;  p_entries[1] = "Not Indicated";
;  p_entries[2] = "Lt/Rt";
;  p_entries[3] = "Lo/Ro";
;  p_entries[4] = "Reserved";
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  //*(Current_Message + 6) = P61_ENTRIES*2;
;  *(Current_Message + 6) = max_programs*2;
;  *(Current_Message + 7) = ACCESS_READWRITE;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P612_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P612_ENTRIES){
;  	  string_length_entries = strlen(p_entries[j]);
;  
; 	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /**********************************************************************************
; unsigned int MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Channel";
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  value[0] = dmixmod[0];
;  value[1] = dmixmod[1];
;  value[2] = dmixmod[2];
;  value[3] = dmixmod[3];
;  value[4] = dmixmod[4];
;  value[5] = dmixmod[5];
;  value[6] = dmixmod[6];
;  value[7] = dmixmod[7];
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  //*(Current_Message + 3) = P61_ENTRIES;
;  *(Current_Message + 3) = max_programs;
;  offset = 3;
;  running_total = 1;
;  i = 0;
;  //while (j < P61_ENTRIES){
;  while (j < max_programs){
;  	  
; 	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
;  	  running_total = running_total + 2;
; 	  j++;
; 	  }
; 	   
;  //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
;  Current_Message_Parameter.length = (max_programs*2) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
;  return value[index];
; }
; 
; 							
; /******************************************************************************
; #define P615_ENTRIES 8
; void MESSAGE_CREATOR_PARAMETER_615_715(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Line";
;  
;  int string_length_entries[P615_ENTRIES];
;  int value[P615_ENTRIES];
;  char *p_entries[P615_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 15;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_LINE_ONLY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /******************************************************************************						
; #define P618_ENTRIES 9
; void MESSAGE_CREATOR_PARAMETER_LTRT_CLEV(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Lt/Rt Center Downmix Level (dB)";
;  
;  char *p_entries[P618_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = " ";
;  p_entries[1] = "+3.0";
;  p_entries[2] = "+1.5";
;  p_entries[3] = "0.0";
;  p_entries[4] = "-1.5";
;  p_entries[5] = "-3.0";
;  p_entries[6] = "-4.5";
;  p_entries[7] = "-6.0";
;  p_entries[8] = "-inf";
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  //*(Current_Message + 6) = P61_ENTRIES*2;
;  *(Current_Message + 6) = max_programs*2;
;  *(Current_Message + 7) = ACCESS_READWRITE;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P618_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P618_ENTRIES){
;  	  string_length_entries = strlen(p_entries[j]);
;    	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /**********************************************************************************
; unsigned int MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Channel";
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  value[0] = ltrt_clev[0];
;  value[1] = ltrt_clev[1];
;  value[2] = ltrt_clev[2];
;  value[3] = ltrt_clev[3];
;  value[4] = ltrt_clev[4];
;  value[5] = ltrt_clev[5];
;  value[6] = ltrt_clev[6];
;  value[7] = ltrt_clev[7];
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  //*(Current_Message + 3) = P61_ENTRIES;
;  *(Current_Message + 3) = max_programs;
;  offset = 3;
;  running_total = 1;
;  i = 0;
;  //while (j < P61_ENTRIES){
;  while (j < max_programs){
;  	  
; 	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
;  	  running_total = running_total + 2;
; 	  j++;
; 	  }
; 	   
;  //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
;  Current_Message_Parameter.length = (max_programs*2) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
;  return value[index];
; }
; 
; /******************************************************************************					
; #define P619_ENTRIES 9
; void MESSAGE_CREATOR_PARAMETER_LTRT_SLEV(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Lt/Rt Surround Downmix Level (dB)";
;  
;  char *p_entries[P619_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = " ";
;  p_entries[1] = "+3.0";
;  p_entries[2] = "+1.5";
;  p_entries[3] = "0.0";
;  p_entries[4] = "-1.5";
;  p_entries[5] = "-3.0";
;  p_entries[6] = "-4.5";
;  p_entries[7] = "-6.0";
;  p_entries[8] = "-inf";
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  //*(Current_Message + 6) = P61_ENTRIES*2;
;  *(Current_Message + 6) = max_programs*2;
;  *(Current_Message + 7) = ACCESS_READWRITE;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P619_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P619_ENTRIES){
;  	  string_length_entries = strlen(p_entries[j]);
;    	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }			
; /**********************************************************************************
; unsigned int MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Channel";
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  value[0] = ltrt_slev[0];
;  value[1] = ltrt_slev[1];
;  value[2] = ltrt_slev[2];
;  value[3] = ltrt_slev[3];
;  value[4] = ltrt_slev[4];
;  value[5] = ltrt_slev[5];
;  value[6] = ltrt_slev[6];
;  value[7] = ltrt_slev[7];
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  //*(Current_Message + 3) = P61_ENTRIES;
;  *(Current_Message + 3) = max_programs;
;  offset = 3;
;  running_total = 1;
;  i = 0;
;  //while (j < P61_ENTRIES){
;  while (j < max_programs){
;  	  
; 	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
;  	  running_total = running_total + 2;
; 	  j++;
; 	  }
; 	   
;  //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
;  Current_Message_Parameter.length = (max_programs*2) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
;  return value[index];
; }
; 			
; /******************************************************************************						
; #define P61A_ENTRIES 9
; void MESSAGE_CREATOR_PARAMETER_LORO_CLEV(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Lo/Ro Center Downmix Level (dB)";
;  
;  char *p_entries[P61A_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = " ";
;  p_entries[1] = "+3.0";
;  p_entries[2] = "+1.5";
;  p_entries[3] = "0.0";
;  p_entries[4] = "-1.5";
;  p_entries[5] = "-3.0";
;  p_entries[6] = "-4.5";
;  p_entries[7] = "-6.0";
;  p_entries[8] = "-inf";
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  //*(Current_Message + 6) = P61_ENTRIES*2;
;  *(Current_Message + 6) = max_programs*2;
;  *(Current_Message + 7) = ACCESS_READWRITE;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P61A_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P61A_ENTRIES){
;  	  string_length_entries = strlen(p_entries[j]);
;    	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }		
; /**********************************************************************************
; unsigned int MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Channel";
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  value[0] = loro_clev[0];
;  value[1] = loro_clev[1];
;  value[2] = loro_clev[2];
;  value[3] = loro_clev[3];
;  value[4] = loro_clev[4];
;  value[5] = loro_clev[5];
;  value[6] = loro_clev[6];
;  value[7] = loro_clev[7];
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  //*(Current_Message + 3) = P61_ENTRIES;
;  *(Current_Message + 3) = max_programs;
;  offset = 3;
;  running_total = 1;
;  i = 0;
;  //while (j < P61_ENTRIES){
;  while (j < max_programs){
;  	  
; 	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
;  	  running_total = running_total + 2;
; 	  j++;
; 	  }
; 	   
;  //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
;  Current_Message_Parameter.length = (max_programs*2) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
;  return value[index];
; }
; 				
; /******************************************************************************						
; #define P61B_ENTRIES 9
; void MESSAGE_CREATOR_PARAMETER_LORO_SLEV(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Lo/Ro Surround Downmix Level (dB)";
;  
;  char *p_entries[P61B_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = " ";
;  p_entries[1] = "+3.0";
;  p_entries[2] = "+1.5";
;  p_entries[3] = "0.0";
;  p_entries[4] = "-1.5";
;  p_entries[5] = "-3.0";
;  p_entries[6] = "-4.5";
;  p_entries[7] = "-6.0";
;  p_entries[8] = "-inf";
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  //*(Current_Message + 6) = P61_ENTRIES*2;
;  *(Current_Message + 6) = max_programs*2;
;  *(Current_Message + 7) = ACCESS_READWRITE;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P61B_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P61B_ENTRIES){
;  	  string_length_entries = strlen(p_entries[j]);
;    	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }			
; /**********************************************************************************
; unsigned int MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char index)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Channel";
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  value[0] = loro_slev[0];
;  value[1] = loro_slev[1];
;  value[2] = loro_slev[2];
;  value[3] = loro_slev[3];
;  value[4] = loro_slev[4];
;  value[5] = loro_slev[5];
;  value[6] = loro_slev[6];
;  value[7] = loro_slev[7];
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  //*(Current_Message + 3) = P61_ENTRIES;
;  *(Current_Message + 3) = max_programs;
;  offset = 3;
;  running_total = 1;
;  i = 0;
;  //while (j < P61_ENTRIES){
;  while (j < max_programs){
;  	  
; 	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
;  	  running_total = running_total + 2;
; 	  j++;
; 	  }
; 	   
;  //Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
;  Current_Message_Parameter.length = (max_programs*2) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
;  return value[index];
;  
; }
; /******************************************************************************/					
; void MESSAGE_CREATOR_MENU_NAME1(void)
; {
	.dbline 4148
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4149
;  __flash char *p = "Card Info";
	ldi R24,<L746
	ldi R25,>L746
	movw R10,R24
	.dbline 4151
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4153
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4154
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 4155
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 4156
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L751
L750:
	.dbline 4157
;  while (i < string_length){
	.dbline 4158
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4159
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4160
; 	   }
L751:
	.dbline 4157
	cp R22,R20
	cpc R23,R21
	brlt L750
X182:
	.dbline 4161
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4163
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4164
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
L745:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_MENU_NAME2 _MESSAGE_CREATOR_MENU_NAME2 fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_MENU_NAME2::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4169
;  
; }
; /******************************************************************************/						
; void MESSAGE_CREATOR_MENU_NAME2(void)
; {
	.dbline 4170
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4171
;  __flash char *p = "Input Signal";
	ldi R24,<L758
	ldi R25,>L758
	movw R10,R24
	.dbline 4173
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4175
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4176
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4177
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 4178
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L763
L762:
	.dbline 4180
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4181
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4182
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4183
; 	   }
L763:
	.dbline 4180
	cp R22,R20
	cpc R23,R21
	brlt L762
X183:
	.dbline 4184
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4186
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4187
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
L757:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_MENU_NAME3 _MESSAGE_CREATOR_MENU_NAME3 fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_MENU_NAME3::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4193
;  
; }
; /******************************************************************************					
; const char MenuName1_Message[] = {0x00, 0x00, 0x02, 9, chM, che, cht, cha, chd, cha, cht, cha, NULL};*/ 
; void MESSAGE_CREATOR_MENU_NAME3(void)
; {
	.dbline 4194
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4195
;  __flash char *p = "Metadata";
	ldi R24,<L770
	ldi R25,>L770
	movw R10,R24
	.dbline 4197
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4199
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4200
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4201
;  *(Current_Message + 2) = 0x01;
	sts _Current_Message+2,R24
	.dbline 4202
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L775
L774:
	.dbline 4204
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4205
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4206
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4207
; 	   }
L775:
	.dbline 4204
	cp R22,R20
	cpc R23,R21
	brlt L774
X184:
	.dbline 4208
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4210
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4211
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
L769:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_MENU_NAME4 _MESSAGE_CREATOR_MENU_NAME4 fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_MENU_NAME4::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4216
; }
; /******************************************************************************					
; const char MenuName1_Message[] = {0x00, 0x00, 0x02, 9, chM, che, cht, cha, chd, cha, cht, cha, NULL};*/ 
; void MESSAGE_CREATOR_MENU_NAME4(void)
; {
	.dbline 4217
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4218
;  __flash char *p = "Audio Processing";
	ldi R24,<L782
	ldi R25,>L782
	movw R10,R24
	.dbline 4220
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4222
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4223
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4224
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 4225
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L787
L786:
	.dbline 4227
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4228
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4229
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4230
; 	   }
L787:
	.dbline 4227
	cp R22,R20
	cpc R23,R21
	brlt L786
X185:
	.dbline 4231
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4233
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4234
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
L781:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_MENU_SET1 _MESSAGE_CREATOR_MENU_SET1 fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_MENU_SET1::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4239
; }
; 
; /******************************************************************************/
; void MESSAGE_CREATOR_MENU_SET1(void)
; {
	.dbline 4240
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4241
;  __flash char *p = "Status";
	ldi R24,<L794
	ldi R25,>L794
	movw R10,R24
	.dbline 4243
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4245
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4246
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 4247
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 4248
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L799
L798:
	.dbline 4249
;  while (i < string_length){
	.dbline 4250
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4251
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4252
; 	   }
L799:
	.dbline 4249
	cp R22,R20
	cpc R23,R21
	brlt L798
X186:
	.dbline 4253
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4255
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4256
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
L793:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_MENU_SET2 _MESSAGE_CREATOR_MENU_SET2 fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_MENU_SET2::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4261
; }
; /******************************************************************************
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};*/
; void MESSAGE_CREATOR_MENU_SET2(void)
; {
	.dbline 4262
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4263
;  __flash char *p = "Control";
	ldi R24,<L806
	ldi R25,>L806
	movw R10,R24
	.dbline 4265
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4267
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4268
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4269
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 4270
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L811
L810:
	.dbline 4272
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4273
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4274
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4275
; 	   }
L811:
	.dbline 4272
	cp R22,R20
	cpc R23,R21
	brlt L810
X187:
	.dbline 4276
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4278
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4279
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
L805:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6202\Software\atmel\V101-N~1\Dashboard.c
_Message_counter::
	.blkb 2
	.dbsym e Message_counter _Message_counter I
_p21_entries::
	.blkb 16
	.dbsym e p21_entries _p21_entries A[16:8]pc
_p21_value::
	.blkb 16
	.dbsym e p21_value _p21_value A[16:8]I
_p21_string_length_entries::
	.blkb 16
	.dbsym e p21_string_length_entries _p21_string_length_entries A[16:8]I
_Current_Message_Parameter::
	.blkb 4
	.dbstruct 0 4 .1
	.dbfield 0 length i
	.dbfield 2 CRC i
	.dbend
	.dbsym e Current_Message_Parameter _Current_Message_Parameter S[.1]
_MenuSet2::
	.blkb 4
	.dbsym e MenuSet2 _MenuSet2 S[.1]
_MenuSet1::
	.blkb 4
	.dbsym e MenuSet1 _MenuSet1 S[.1]
_MenuSet::
	.blkb 4
	.dbsym e MenuSet _MenuSet S[.1]
_Menu4OID::
	.blkb 4
	.dbsym e Menu4OID _Menu4OID S[.1]
_Menu3OID::
	.blkb 4
	.dbsym e Menu3OID _Menu3OID S[.1]
_Menu2OID::
	.blkb 4
	.dbsym e Menu2OID _Menu2OID S[.1]
_Menu1OID::
	.blkb 4
	.dbsym e Menu1OID _Menu1OID S[.1]
_Menu0OID::
	.blkb 4
	.dbsym e Menu0OID _Menu0OID S[.1]
_ParamOIDS::
	.blkb 4
	.dbsym e ParamOIDS _ParamOIDS S[.1]
_Current_Message::
	.blkb 260
	.dbsym e Current_Message _Current_Message A[260:260]c
_phsynch_detected::
	.blkb 1
	.dbsym e phsynch_detected _phsynch_detected c
_hsynch_detected::
	.blkb 1
	.dbsym e hsynch_detected _hsynch_detected c
	.area lit(rom, con, rel)
L806:
	.byte 'C,'o,'n,'t,'r,'o,'l,0
L794:
	.byte 'S,'t,'a,'t,'u,'s,0
L782:
	.byte 'A,'u,'d,'i,'o,32,'P,'r,'o,'c,'e,'s,'s,'i,'n,'g
	.byte 0
L770:
	.byte 'M,'e,'t,'a,'d,'a,'t,'a,0
L758:
	.byte 'I,'n,'p,'u,'t,32,'S,'i,'g,'n,'a,'l,0
L746:
	.byte 'C,'a,'r,'d,32,'I,'n,'f,'o,0
L723:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'u,'d,'i,'o,0
L687:
	.byte 'V,'A,'N,'C,32,'L,'i,'n,'e,32,'N,'u,'m,'b,'e,'r
	.byte 0
L650:
	.byte 49,48,56,48,'p,0
L645:
	.byte 49,48,56,48,'i,0
L640:
	.byte 55,50,48,'p,0
L635:
	.byte 53,55,54,'p,0
L630:
	.byte 52,56,48,'p,0
L625:
	.byte 'P,'A,'L,0
L620:
	.byte 'N,'T,'S,'C,0
L618:
	.byte 'N,'o,32,'V,'i,'d,'e,'o,32,'D,'e,'t,'e,'c,'t,'e
	.byte 'd,0
L617:
	.byte 'V,'i,'d,'e,'o,32,'S,'t,'a,'t,'u,'s,0
L594:
	.byte 'N,'a,'m,'e,0
L582:
	.byte 'A,'n,'a,'l,'o,'g,32,'V,'i,'d,'e,'o,32,'D,'i,'s
	.byte 't,'r,'i,'b,'u,'t,'i,'o,'n,32,'A,'m,'p,'l,'i,'f
	.byte 'i,'e,'r,0
L559:
	.byte 'S,'o,'f,'t,'w,'a,'r,'e,32,'R,'e,'v,0
L544:
	.byte 49,46,48,48,0
L521:
	.byte 'P,'r,'o,'d,'u,'c,'t,0
L509:
	.byte 57,50,51,51,0
L486:
	.byte 'S,'u,'p,'p,'l,'i,'e,'r,0
L474:
	.byte 'C,'o,'b,'a,'l,'t,32,'D,'i,'g,'i,'t,'a,'l,0
L451:
	.byte 'W,'e,'b,'s,'i,'t,'e,0
L439:
	.byte 'w,'w,'w,46,'w,'a,'r,'d,45,'b,'e,'c,'k,46,'c,'o
	.byte 'm,0
; }
; /******************************************************************************
; #define P41_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_41(void)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Raw Data 1";
;  
;  int string_length_entries[P41_ENTRIES];
;  int value[P41_ENTRIES];
;  char *p_entries[P41_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 15;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x04;
;  *(Current_Message + 2) = 0x01;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /******************************************************************************
; #define P42_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_42(void)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Raw Data 2";
;  
;  int string_length_entries[P42_ENTRIES];
;  int value[P42_ENTRIES];
;  char *p_entries[P42_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 15;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x04;
;  *(Current_Message + 2) = 0x02;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /******************************************************************************
; #define P43_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_43(void)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Raw Data 3";
;  
;  int string_length_entries[P43_ENTRIES];
;  int value[P43_ENTRIES];
;  char *p_entries[P43_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 15;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x04;
;  *(Current_Message + 2) = 0x03;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /******************************************************************************
; void MESSAGE_CREATOR_PARAMETER_71(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Volume";
;  
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0xFFc4;
;  upper = 15;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READWRITE;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_SLIDER_HORIZONTAL;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /******************************************************************************
; void MESSAGE_CREATOR_PARAMETER_72(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "AES Volume";
;  
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0xFFc4;
;  upper = 15;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READWRITE;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_SLIDER_HORIZONTAL;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /******************************************************************************/
; 
; 							
