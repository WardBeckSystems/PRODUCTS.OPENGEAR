	.module Dashboard.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\Dashboard.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\Dashboard.c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e dashboard_enabled _dashboard_enabled c
_create_message::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e create_message _create_message c
_no_more_programs::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e no_more_programs _no_more_programs c
_datarate_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e datarate_count _datarate_count c
_program_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e program_count _program_count c
_smpte_alarm_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e smpte_alarm_enabled _smpte_alarm_enabled c
_signal_status_change::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e signal_status_change _signal_status_change c
_restore_start::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e restore_start _restore_start c
_restart_sent::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e restart_sent _restart_sent c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e parameter_change _parameter_change c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\Dashboard.c
	.dbsym e parameter_refresh _parameter_refresh c
_frame_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\Dashboard.c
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
	.byte 0,0
	.byte 1,2
	.byte 2,1
	.byte 2,2
	.dbsym e Menu1OID_Message _Menu1OID_Message A[8:8]kc
_Menu2OID_Message::
	.byte 0,1
	.byte 0,18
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
	.byte 1,1
	.byte 4,0
	.dbsym e Menu4OID_Message _Menu4OID_Message A[6:6]kc
_ParamOIDS_Message::
	.byte 0,0
	.byte 0,7
	.byte 2,1
	.byte 4,0
	.byte 2,2
	.byte 1,5
	.byte 1,2
	.byte 1,11
	.byte 1,6
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[18:18]kc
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
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\Dashboard.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
;              n -> <dead>
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 177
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
; unsigned char smpte_alarm_enabled = NO;
; unsigned char signal_status_change = YES;
; unsigned char restore_start = NO;
; unsigned char restart_sent = NO;
; 
; void SAVE_INFORMATION_EEPROM(void);
; void RESTORE_INFORMATION_EEPROM(void);
; 
; //void BROADCAST_MESSAGE_SETUP(unsigned char MOB_index);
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
; void MESSAGE_CREATOR_PARAMETER_21(void);
; void MESSAGE_CREATOR_PARAMETER_22(void);
; void MESSAGE_CREATOR_PARAMETER_23(void);
; void MESSAGE_CREATOR_PARAMETER_2D(void);
; void MESSAGE_CREATOR_PARAMETER_2E(void);
; void MESSAGE_CREATOR_PARAMETER_2F(void);
; void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void);
; void MESSAGE_CREATOR_PARAMETER_210(void);
; void MESSAGE_CREATOR_PARAMETER_214(void);
; void MESSAGE_CREATOR_PARAMETER_215(void);
; void MESSAGE_CREATOR_PARAMETER_216(void);
; void MESSAGE_CREATOR_PARAMETER_40(void);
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
; const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 2, 0x02, 0x01, 0x02, 0x02};
; const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 18,  5,6, 2, 0x10, 2, 0x14, 2, 0x15, 2, 0x16, 
; 														5,2, 6,1, 6,2, 6,3,  6,5, 6, 6, 6, 7, 6, 0x11, 6,0x12, 6, 0x18, 6, 0x19, 6, 0x1A, 6, 0x1B,
; 	  	   					  		   		 	   	    
; 	  	   					  		   		 	       5,3, 
; 													    6,0x13,    6, 0x14, 6, 0x15, 6, 0x16, 6, 0x17, 
; 	  	   					  		   		 	   	   0x05, 0x01, 0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04, 0x04, 0x05, 0x04, 0x06, 0x04, 0x07, 6,4,}; 
; 
; const char Menu4OID_Message[] = {0x00, 0x01, 0x01, 1, 4,0};
; 
; #ifdef WARD_BECK
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 8, 
; 	  	   					 0x02, 0x01, 4, 0, 2,2, 
; 							 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
; 							0x01, 0x06, 0x01, 0x04,	  	   	   //5
; 							
; 							};    
; #endif
; #ifdef COBALT
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 7, 
; 	  	   					 0x02, 0x01, 4, 0, 2,2, 
; 							 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
; 							0x01, 0x06,  	   	   //5
; 							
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
; /******************************************************************/
; void PARAMETER_UPDATE(void)
; {
	.dbline 180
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
	.dbline 180
	.dbline 181
;  	   parameter_refresh = VIDEO_DETECTION;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 182
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 183
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 184
; 	   phsynch_detected = hsynch_detected;
	mov R2,R3
	sts _phsynch_detected,R2
	.dbline 185
; 	   }
	xjmp L5
L4:
	.dbline 186
;   else if (signal_status_change == YES){
	lds R24,_signal_status_change
	cpi R24,1
	brne L6
X2:
	.dbline 186
	.dbline 187
; 	   parameter_refresh = SIGNAL_STATUS;
	clr R2
	sts _parameter_refresh,R2
	.dbline 188
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 189
; 	   signal_status_change = NO;
	sts _signal_status_change,R2
	.dbline 190
; 	   }
	xjmp L7
L6:
	.dbline 192
; 	
;    else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	lds R2,_parameter_change
	tst R2
	brne L8
X3:
	lds R24,_parameter_tx_complete
	cpi R24,1
	brne L8
X4:
	.dbline 192
	.dbline 193
; 	   if (parameter_refresh >= PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,1
	brlo L10
X5:
	.dbline 194
; 	   	  parameter_refresh = PARAMETER_MIN;
	clr R2
	sts _parameter_refresh,R2
	xjmp L11
L10:
	.dbline 196
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L11:
	.dbline 197
; 	   }
L8:
L7:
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
	.dbline 203
; }
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 206
;    unsigned char temp;
;    
;    temp = sizeof(Menu0OID_Message);
	ldi R20,18
	.dbline 207
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 208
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
	.dbline 210
; 
;    WDR();
	wdr
	.dbline 212
;    
;    temp = sizeof(Menu1OID_Message);
	ldi R20,8
	.dbline 213
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 214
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
	.dbline 216
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,70
	.dbline 217
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 218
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
	.dbline 220
; 
;    temp = sizeof(Menu4OID_Message);
	ldi R20,6
	.dbline 221
;    Menu4OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu4OID+1,R3
	sts _Menu4OID,R2
	.dbline 222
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
	.dbline 225
; 
;   
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,18
	.dbline 226
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 227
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
	.dbline 229
;    
;    WDR();
	wdr
	.dbline -2
L12:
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
	.dbline 234
;    
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 235
;  unsigned int temp, n=0;
	clr R10
	clr R11
	.dbline 237
;  
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X18
	xjmp L19
X18:
X6:
	.dbline 237
	.dbline 238
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 239
; 	   if ((frame_count == 0) && (restart_sent == NO)){
	lds R2,_frame_count
	tst R2
	breq X19
	xjmp L21
X19:
X7:
	lds R2,_restart_sent
	tst R2
	brne L21
X8:
	.dbline 239
	.dbline 240
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 241
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 242
; 		  restart_sent = YES;
	ldi R24,1
	sts _restart_sent,R24
	.dbline 244
; 		  
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 245
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 246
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
	.dbline 248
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
	.dbline 251
; 		  //start_parameter_dump = YES;
; 		  
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 252
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 253
; 	   	  }
	xjmp L20
L21:
	.dbline 254
; 	   else if ((frame_count == 0) && (restore_start == NO)){
	lds R2,_frame_count
	tst R2
	breq X20
	xjmp L24
X20:
X9:
	lds R2,_restore_start
	tst R2
	breq X21
	xjmp L24
X21:
X10:
	.dbline 254
	.dbline 256
; 	   		//COM_ACTIVITY_LED_ON;
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 258
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 259
; 			if (parameter_refresh == VIDEO_DETECTION){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X22
	xjmp L26
X22:
X11:
	.dbline 259
	.dbline 260
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 262
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 263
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
	.dbline 265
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
	.dbline 266
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 268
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
	.dbline 270
; 		 	   // value
; 		 	   if (format){  // SDI FORMAT
	lds R2,_format
	tst R2
	breq L35
X12:
	.dbline 270
	.dbline 271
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
	.dbline 272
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
	.dbline 273
; 			   	  }
	xjmp L27
L35:
	.dbline 274
; 		       else{
	.dbline 275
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
	.dbline 276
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
	.dbline 277
; 			   		}
	.dbline 278
; 				}
	xjmp L27
L26:
	.dbline 279
; 			else if (parameter_refresh == SIGNAL_STATUS){
	lds R2,_parameter_refresh
	tst R2
	breq X23
	xjmp L45
X23:
X13:
	.dbline 279
	.dbline 280
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 281
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 282
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 283
; 		 		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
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
	.dbline 285
; 		 		 // OID for which the value will be provided
; 		 		 MOb_buffer[MOB_buffer_free].buffer[1] = 2; //0x02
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
	.dbline 286
; 				 MOb_buffer[MOB_buffer_free].buffer[2] = 1; //0x02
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
	.dbline 289
; 				 
; 				 // data field length  = 2
; 		 		 MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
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
	.dbline 291
; 		 		 // value
; 				 if ((format == NO_LOCK) && (smpte_alarm_enabled)){  
	lds R2,_format
	tst R2
	brne L54
X14:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L54
X15:
	.dbline 291
	.dbline 292
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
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
	.dbline 293
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // aes1 no lock
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 294
; 			   	 	}
	xjmp L55
L54:
	.dbline 295
; 				 else{
	.dbline 296
; 			   	    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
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
	.dbline 297
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // LOCKED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 298
; 			   	 	}
L55:
	.dbline 299
; 			     }
L45:
L27:
	.dbline 301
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
	.dbline 303
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 304
; 			if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L64
X16:
	.dbline 304
	.dbline 305
; 			   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 306
; 			   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 307
; 			   }
L64:
	.dbline 309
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
	.dbline 311
; 	   		
; 			}
	xjmp L20
L24:
	.dbline 312
; 		else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L20
X17:
	.dbline 312
	.dbline 313
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 315
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 316
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 318
; 	   
; 			}
	.dbline 320
; 	   
; 	}
	xjmp L20
L19:
	.dbline 321
;  else{
	.dbline 322
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 324
; 	 //COM_ACTIVITY_LED_OFF;
; 	 }
L20:
	.dbline -2
L18:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym l temp 1 i
	.dbsym r n 10 i
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L556:
	.word `L549
	.word `L69
	.word `L69
	.word `L541
	.word `L69
	.word `L72
	.word `L79
	.word `L87
	.word `L69
	.word `L169
	.word `L296
	.word `L69
	.word `L69
	.word `L539
	.word `L69
	.word `L69
	.word `L429
	.word `L447
	.word `L471
	.word `L513
	.word `L69
	.word `L69
	.word `L543
	.word `L545
	.word `L547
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
	.dbline 343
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
	.dbline 347
;  unsigned int temp;
;  unsigned int i;
;   
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 348
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,64
	ldi R30,0
	cpc R21,R30
	brge X133
	xjmp L69
X133:
X24:
	ldi R24,88
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X134
	xjmp L69
X134:
X25:
	ldi R24,<L556
	ldi R25,>L556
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
X26:
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\Dashboard.c
	.dbline 348
L72:
	.dbline 350
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 351
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 352
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 353
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 356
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
	.dbline 358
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
	.dbline 359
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
	.dbline 362
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L70
L79:
	.dbline 364
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 366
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
	brne L80
X27:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L80
X28:
	.dbline 366
	.dbline 367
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
	.dbline 368
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 369
; 			}
	xjmp L70
L80:
	.dbline 370
; 		 else{
	.dbline 372
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 373
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 375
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
	.dbline 376
; 		 	 }
	.dbline 377
; 		 break;
	xjmp L70
L87:
	.dbline 379
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 380
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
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
	breq X135
	xjmp L88
X135:
X29:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L88
X30:
	.dbline 380
	.dbline 381
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L94
X31:
	.dbline 381
	.dbline 382
; 			   MESSAGE_CREATOR_PARAMETER_22();
	xcall _MESSAGE_CREATOR_PARAMETER_22
	.dbline 383
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 384
; 			   }
L94:
	.dbline 386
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
	.dbline 387
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 388
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X136
	xjmp L70
X136:
X32:
	.dbline 389
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 390
; 		 	}
	xjmp L70
L88:
	.dbline 391
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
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
	breq X137
	xjmp L98
X137:
X33:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L98
X34:
	.dbline 391
	.dbline 392
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L104
X35:
	.dbline 392
	.dbline 393
; 			   MESSAGE_CREATOR_PARAMETER_21();
	xcall _MESSAGE_CREATOR_PARAMETER_21
	.dbline 394
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 395
; 			   }
L104:
	.dbline 397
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
	.dbline 398
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 399
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X138
	xjmp L70
X138:
X36:
	.dbline 400
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 401
; 		 	}
	xjmp L70
L98:
	.dbline 402
; 	     else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X139
	xjmp L108
X139:
X37:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L108
X38:
	.dbline 402
	.dbline 403
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L114
X39:
	.dbline 403
	.dbline 404
; 			  	 MESSAGE_CREATOR_PARAMETER_40();
	xcall _MESSAGE_CREATOR_PARAMETER_40
	.dbline 405
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 406
; 				 }
L114:
	.dbline 408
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
	.dbline 409
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 411
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X140
	xjmp L70
X140:
X40:
	.dbline 412
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 413
; 		 	}
	xjmp L70
L108:
	.dbline 414
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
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
	breq X141
	xjmp L118
X141:
X41:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L118
X42:
	.dbline 414
	.dbline 415
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L124
X43:
	.dbline 415
	.dbline 416
; 			   MESSAGE_CREATOR_PRODUCT();
	xcall _MESSAGE_CREATOR_PRODUCT
	.dbline 417
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 418
; 			   }
L124:
	.dbline 420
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
	.dbline 421
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 422
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X142
	xjmp L70
X142:
X44:
	.dbline 423
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 424
; 		 	}
	xjmp L70
L118:
	.dbline 425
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
	breq X143
	xjmp L128
X143:
X45:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L128
X46:
	.dbline 425
	.dbline 426
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L134
X47:
	.dbline 426
	.dbline 427
; 			   MESSAGE_CREATOR_NAME();
	xcall _MESSAGE_CREATOR_NAME
	.dbline 428
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 429
; 			   }
L134:
	.dbline 431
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
	.dbline 432
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 433
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X144
	xjmp L70
X144:
X48:
	.dbline 434
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 435
; 		 	}
	xjmp L70
L128:
	.dbline 436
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
	breq X145
	xjmp L138
X145:
X49:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L138
X50:
	.dbline 436
	.dbline 437
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L144
X51:
	.dbline 437
	.dbline 438
; 			   MESSAGE_CREATOR_SUPPLIER();
	xcall _MESSAGE_CREATOR_SUPPLIER
	.dbline 439
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 440
; 			   }
L144:
	.dbline 442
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
	.dbline 443
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 444
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X146
	xjmp L70
X146:
X52:
	.dbline 445
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 446
; 		 	}
	xjmp L70
L138:
	.dbline 447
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
	breq X147
	xjmp L148
X147:
X53:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L148
X54:
	.dbline 447
	.dbline 448
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L154
X55:
	.dbline 448
	.dbline 449
; 			   MESSAGE_CREATOR_WEBSITE();
	xcall _MESSAGE_CREATOR_WEBSITE
	.dbline 450
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 451
; 			   }
L154:
	.dbline 453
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
	.dbline 454
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 455
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X148
	xjmp L70
X148:
X56:
	.dbline 456
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 457
; 		 	}
	xjmp L70
L148:
	.dbline 458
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
	breq X149
	xjmp L158
X149:
X57:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L158
X58:
	.dbline 458
	.dbline 459
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L164
X59:
	.dbline 459
	.dbline 460
; 			   MESSAGE_CREATOR_SOFTWARE_REVISION();
	xcall _MESSAGE_CREATOR_SOFTWARE_REVISION
	.dbline 461
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 462
; 			   }
L164:
	.dbline 464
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
	.dbline 465
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 466
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X150
	xjmp L70
X150:
X60:
	.dbline 467
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 468
; 		 	}
	xjmp L70
L158:
	.dbline 469
; 		else{
	.dbline 471
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 472
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 474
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
	.dbline 475
; 		 	 }
	.dbline 476
; 		 break;
	xjmp L70
L169:
	.dbline 478
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 479
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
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
	breq X151
	xjmp L170
X151:
X61:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X152
	xjmp L170
X152:
X62:
	.dbline 479
	.dbline 480
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 481
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 482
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
	.dbline 484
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
	.dbline 485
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
	.dbline 487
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
	.dbline 489
; 		 	// value
; 		 	if (format){  // SDI FORMAT
	lds R2,_format
	tst R2
	breq L187
X63:
	.dbline 489
	.dbline 490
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
	.dbline 491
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
	.dbline 492
; 			   	  }
	xjmp L70
L187:
	.dbline 493
; 		       else{
	.dbline 494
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
	.dbline 495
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
	.dbline 496
; 			   		}
	.dbline 497
; 			}
	xjmp L70
L170:
	.dbline 498
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 1)){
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
	breq X153
	xjmp L197
X153:
X64:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X154
	xjmp L197
X154:
X65:
	.dbline 498
	.dbline 499
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 500
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 501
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
	.dbline 503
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
	.dbline 504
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
	.dbline 506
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
	.dbline 508
; 		 	// value
; 			if ((format == NO_LOCK) && (smpte_alarm_enabled)){  
	lds R2,_format
	tst R2
	brne L214
X66:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L214
X67:
	.dbline 508
	.dbline 509
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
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
	.dbline 510
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 511
; 			   }
	xjmp L70
L214:
	.dbline 512
; 			else{
	.dbline 513
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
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
	.dbline 514
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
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
	.dbline 515
; 			   }
	.dbline 516
; 			}
	xjmp L70
L197:
	.dbline 517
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
	breq X155
	xjmp L224
X155:
X68:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L224
X69:
	.dbline 517
	.dbline 518
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L230
X70:
	.dbline 518
	.dbline 519
; 			  	 MESSAGE_CREATOR_PRODUCT_RESPONSE();
	xcall _MESSAGE_CREATOR_PRODUCT_RESPONSE
	.dbline 520
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 521
; 				 }
L230:
	.dbline 523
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
	.dbline 524
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 526
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X156
	xjmp L70
X156:
X71:
	.dbline 527
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 528
; 		 	  }
	xjmp L70
L224:
	.dbline 530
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
	breq X157
	xjmp L234
X157:
X72:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L234
X73:
	.dbline 530
	.dbline 531
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L240
X74:
	.dbline 531
	.dbline 532
; 			  	 MESSAGE_CREATOR_NAME_RESPONSE();
	xcall _MESSAGE_CREATOR_NAME_RESPONSE
	.dbline 533
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 534
; 				 }
L240:
	.dbline 536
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
	.dbline 537
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 539
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X158
	xjmp L70
X158:
X75:
	.dbline 540
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 541
; 		 	  }
	xjmp L70
L234:
	.dbline 543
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
	breq X159
	xjmp L244
X159:
X76:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L244
X77:
	.dbline 543
	.dbline 544
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L250
X78:
	.dbline 544
	.dbline 545
; 			  	 MESSAGE_CREATOR_SUPPLIER_RESPONSE();
	xcall _MESSAGE_CREATOR_SUPPLIER_RESPONSE
	.dbline 546
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 547
; 				 }
L250:
	.dbline 549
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
	.dbline 550
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 552
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X160
	xjmp L70
X160:
X79:
	.dbline 553
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 554
; 		 	  }
	xjmp L70
L244:
	.dbline 556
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
	breq X161
	xjmp L254
X161:
X80:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L254
X81:
	.dbline 556
	.dbline 557
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L260
X82:
	.dbline 557
	.dbline 558
; 			  	 MESSAGE_CREATOR_WEBSITE_RESPONSE();
	xcall _MESSAGE_CREATOR_WEBSITE_RESPONSE
	.dbline 559
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 560
; 				 }
L260:
	.dbline 562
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
	.dbline 563
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 565
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X162
	xjmp L70
X162:
X83:
	.dbline 566
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 567
; 		 	  }
	xjmp L70
L254:
	.dbline 574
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
	breq X163
	xjmp L264
X163:
X84:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L264
X85:
	.dbline 574
	.dbline 575
; 		      if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L270
X86:
	.dbline 575
	.dbline 576
; 			  	 MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE();
	xcall _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
	.dbline 577
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 578
; 				 }
L270:
	.dbline 580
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
	.dbline 581
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 583
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X164
	xjmp L70
X164:
X87:
	.dbline 584
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 585
; 		 	  }
	xjmp L70
L264:
	.dbline 586
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X165
	xjmp L274
X165:
X88:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X166
	xjmp L274
X166:
X89:
	.dbline 586
	.dbline 587
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 588
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 589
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
	.dbline 591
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
	.dbline 592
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
	.dbline 594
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
	.dbline 596
; 		 	// value
; 		 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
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
	.dbline 597
; 			MOb_buffer[MOB_buffer_free].buffer[5] = smpte_alarm_enabled;  // ENABLED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_smpte_alarm_enabled
	std z+0,R2
	.dbline 598
; 			}
	xjmp L70
L274:
	.dbline 599
; 		 else{
	.dbline 601
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 602
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 604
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
	.dbline 605
; 		 	 }
	.dbline 606
; 		 break;
	xjmp L70
L296:
	.dbline 608
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 609
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 1)){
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
	breq X167
	xjmp L297
X167:
X90:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X168
	xjmp L297
X168:
X91:
	.dbline 609
	.dbline 610
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 611
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 612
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
	.dbline 614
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
	.dbline 615
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x04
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
	.dbline 617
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
	.dbline 619
; 		 	// value
; 		 	MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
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
	.dbline 620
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
	.dbline 621
; 			}
	xjmp L70
L297:
	.dbline 622
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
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
	breq X169
	xjmp L322
X169:
X92:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X170
	xjmp L322
X170:
X93:
	.dbline 622
	.dbline 623
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 624
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 625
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
	.dbline 627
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
	.dbline 628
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
	.dbline 630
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
	.dbline 632
; 		 	// value
; 			if (format){  // SDI FORMAT
	lds R2,_format
	tst R2
	breq L339
X94:
	.dbline 632
	.dbline 633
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
	.dbline 634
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
	.dbline 635
; 			   	  }
	xjmp L70
L339:
	.dbline 636
; 		       else{
	.dbline 637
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
	.dbline 638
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
	.dbline 639
; 			   		}
	.dbline 640
; 			}
	xjmp L70
L322:
	.dbline 642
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
	breq X171
	xjmp L349
X171:
X95:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X172
	xjmp L349
X172:
X96:
	.dbline 642
	.dbline 643
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 644
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 645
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
	.dbline 647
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
	.dbline 648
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
	.dbline 650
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
	.dbline 652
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
	.dbline 653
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
	.dbline 654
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
	.dbline 655
; 			}
	xjmp L70
L349:
	.dbline 656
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
	breq X173
	xjmp L376
X173:
X97:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X174
	xjmp L376
X174:
X98:
	.dbline 656
	.dbline 657
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 658
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 659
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
	.dbline 661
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
	.dbline 662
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
	.dbline 664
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
	.dbline 666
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
	.dbline 667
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
	.dbline 668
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
	.dbline 669
; 			}
	xjmp L70
L376:
	.dbline 670
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X175
	xjmp L403
X175:
X99:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X176
	xjmp L403
X176:
X100:
	.dbline 670
	.dbline 671
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 672
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 673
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
	.dbline 675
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
	.dbline 676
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
	.dbline 678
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
	.dbline 680
; 		 	// value
; 		 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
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
	.dbline 681
; 			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  // ENABLED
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
	.dbline 682
; 			smpte_alarm_enabled = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _smpte_alarm_enabled,R2
	.dbline 683
; 			}
	xjmp L70
L403:
	.dbline 684
; 		 else{
	.dbline 686
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 687
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 689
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
	.dbline 690
; 		 	 }
	.dbline 691
; 		 break;
	xjmp L70
L429:
	.dbline 694
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 695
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
	brne L430
X101:
	.dbline 695
	.dbline 701
; /*		 	 length = 1;
; 		 	 frame_count = 0;  // reset count
; 		 	  // return code
; 		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
; */		 	 
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L434
X102:
	.dbline 701
	.dbline 702
; 			  	 MESSAGE_CREATOR_MENU_SET1();
	xcall _MESSAGE_CREATOR_MENU_SET1
	.dbline 703
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 704
; 				 }
L434:
	.dbline 706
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
	.dbline 707
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 709
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X177
	xjmp L70
X177:
X103:
	.dbline 710
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 712
; 				 
; 		 	  }
	xjmp L70
L430:
	.dbline 713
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
	brne L438
X104:
	.dbline 713
	.dbline 714
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L442
X105:
	.dbline 714
	.dbline 715
; 			  	 MESSAGE_CREATOR_MENU_SET2();
	xcall _MESSAGE_CREATOR_MENU_SET2
	.dbline 716
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 717
; 				 }
L442:
	.dbline 719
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
	.dbline 720
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 722
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X178
	xjmp L70
X178:
X106:
	.dbline 723
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 724
; 		 	  }
	xjmp L70
L438:
	.dbline 726
; 		 
; 		 else{
	.dbline 728
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 729
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 731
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
	.dbline 732
; 			  }
	.dbline 733
; 		 break;
	xjmp L70
L447:
	.dbline 735
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 736
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 737
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 739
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
	brne L448
X107:
	.dbline 739
	.dbline 741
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
	.dbline 743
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
	.dbline 745
; 			// submenu count
; 			MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 746
; 			}
	xjmp L70
L448:
	.dbline 747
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
	brne L459
X108:
	.dbline 747
	.dbline 749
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
	.dbline 751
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
	.dbline 753
; 			// submenu count
; 			MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 754
; 	  		}
	xjmp L70
L459:
	.dbline 756
; 		 
; 		 else {
	.dbline 758
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 759
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 761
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
	.dbline 763
; 		 	 
; 			  }
	.dbline 764
; 		 break;
	xjmp L70
L471:
	.dbline 766
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 767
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
	breq X179
	xjmp L472
X179:
X109:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L472
X110:
	.dbline 767
	.dbline 768
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L478
X111:
	.dbline 768
	.dbline 769
; 			  	 MESSAGE_CREATOR_MENU_NAME1();
	xcall _MESSAGE_CREATOR_MENU_NAME1
	.dbline 770
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 771
; 				 }
L478:
	.dbline 773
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
	.dbline 774
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 776
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X180
	xjmp L70
X180:
X112:
	.dbline 777
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 778
; 		 	  }
	xjmp L70
L472:
	.dbline 779
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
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
	breq X181
	xjmp L482
X181:
X113:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L482
X114:
	.dbline 779
	.dbline 780
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L488
X115:
	.dbline 780
	.dbline 781
; 			  	 MESSAGE_CREATOR_MENU_NAME2();
	xcall _MESSAGE_CREATOR_MENU_NAME2
	.dbline 782
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 783
; 				 }
L488:
	.dbline 785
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
	.dbline 786
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 788
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X182
	xjmp L70
X182:
X116:
	.dbline 789
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 790
; 		 	  }
	xjmp L70
L482:
	.dbline 791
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
	breq X183
	xjmp L492
X183:
X117:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L492
X118:
	.dbline 791
	.dbline 792
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L498
X119:
	.dbline 792
	.dbline 793
; 			  	 MESSAGE_CREATOR_MENU_NAME3();
	xcall _MESSAGE_CREATOR_MENU_NAME3
	.dbline 794
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 795
; 				 }
L498:
	.dbline 797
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
	.dbline 798
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 800
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X184
	xjmp L70
X184:
X120:
	.dbline 801
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 802
; 		 	  }
	xjmp L70
L492:
	.dbline 803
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
	breq X185
	xjmp L502
X185:
X121:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L502
X122:
	.dbline 803
	.dbline 804
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L508
X123:
	.dbline 804
	.dbline 805
; 			  	 MESSAGE_CREATOR_MENU_NAME4();
	xcall _MESSAGE_CREATOR_MENU_NAME4
	.dbline 806
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 807
; 				 }
L508:
	.dbline 809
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
	.dbline 810
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 812
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X186
	xjmp L70
X186:
X124:
	.dbline 813
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 814
; 		 	  }
	xjmp L70
L502:
	.dbline 816
; 		
; 	 	 else{
	.dbline 818
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 819
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 821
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
	.dbline 823
; 		 	 
; 			  }
	.dbline 824
; 		 break;
	xjmp L70
L513:
	.dbline 826
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 827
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
	brne L514
X125:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L514
X126:
	.dbline 827
	.dbline 828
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
	.dbline 829
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 830
; 		 	}
	xjmp L70
L514:
	.dbline 831
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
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
	brne L520
X127:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L520
X128:
	.dbline 831
	.dbline 832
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
	.dbline 833
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 834
; 		 	}
	xjmp L70
L520:
	.dbline 835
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
	brne L526
X129:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L526
X130:
	.dbline 835
	.dbline 836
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
	.dbline 837
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 838
; 		 	}
	xjmp L70
L526:
	.dbline 839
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
	brne L532
X131:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L532
X132:
	.dbline 839
	.dbline 840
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
	.dbline 841
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 842
; 		 	}
	xjmp L70
L532:
	.dbline 844
; 		 
; 		  else {
	.dbline 846
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 847
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 849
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
	.dbline 851
; 		 	 
; 			  } 
	.dbline 852
; 		 break;
	xjmp L70
L539:
	.dbline 894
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
	.dbline 896
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 897
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 899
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
	.dbline 900
; 		 break;
	xjmp L70
L541:
	.dbline 903
; 	
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 904
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 905
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 907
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
	.dbline 908
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 909
; 		 break;
	xjmp L70
L543:
	.dbline 911
; 	case CANMSG_GET_SNMP_BASE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 913
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 914
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 916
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
	.dbline 917
; 		 break;
	xjmp L70
L545:
	.dbline 919
; 	case CANMSG_GET_SNMP_OID:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 921
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 922
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 924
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
	.dbline 925
; 		 break;
	xjmp L70
L547:
	.dbline 927
; 	case CANMSG_GET_SNMP_TRAP:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 929
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 930
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 932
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
	.dbline 933
; 		 break;
	xjmp L70
L549:
	.dbline 935
; 	case CANMSG_START_UPGRADE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 936
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 937
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 938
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
	.dbline 939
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
	.dbline 940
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
	.dbline 941
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 942
; 		 upgrade_device = YES;
	sts _upgrade_device,R24
	.dbline 943
; 		 break;
	xjmp L70
L69:
	.dbline 998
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
	.dbline 1000
; 		//COM_ERROR_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1001
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1003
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
	.dbline 1004
; 		}
L70:
	.dbline -2
L68:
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
	.dbline 1039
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
	.dbline 1040
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1041
;  __flash char *p = "www.ward-beck.com";
	ldi R24,<L558
	ldi R25,>L558
	movw R10,R24
	.dbline 1043
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1045
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1046
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1047
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 1048
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L563
L562:
	.dbline 1050
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1051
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
	.dbline 1052
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1053
; 	   }
L563:
	.dbline 1050
	cp R22,R20
	cpc R23,R21
	brlt L562
X187:
	.dbline 1054
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1056
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1057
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
L557:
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
	.dbline 1066
;  
; }
; /***************************************************************************
; // Website 
; const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_TEXT_ENTRY, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_WEBSITE(void)
; {
	.dbline 1067
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1068
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1069
;  __flash char *p = "Website";
	ldi R24,<L570
	ldi R25,>L570
	movw R10,R24
	.dbline 1071
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1073
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1074
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1075
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 1076
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1077
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1078
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1079
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 1080
;  *(Current_Message + 8) = string_length;
	sts _Current_Message+8,R20
	.dbline 1081
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 1082
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L581
L580:
	.dbline 1083
;  while (i < string_length){
	.dbline 1084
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
	.dbline 1085
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1086
; 	   }
L581:
	.dbline 1083
	cp R22,R20
	cpc R23,R21
	brlt L580
X188:
	.dbline 1087
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1088
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1089
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1090
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1092
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1093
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
L569:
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
	.dbline 1100
; }
; /*******************************************************************
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
; 	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
; */							   
; void MESSAGE_CREATOR_SUPPLIER_RESPONSE(void)
; {
	.dbline 1101
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1106
; #ifdef WARD_BECK 
;  __flash char *p = "Ward-Beck Systems";
; #endif
; #ifdef COBALT 
;  __flash char *p = "Cobalt Digital";
	ldi R24,<L593
	ldi R25,>L593
	movw R10,R24
	.dbline 1109
; #endif
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1111
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1112
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1113
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 1114
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L598
L597:
	.dbline 1116
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1117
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
	.dbline 1118
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1119
; 	   }
L598:
	.dbline 1116
	cp R22,R20
	cpc R23,R21
	brlt L597
X189:
	.dbline 1120
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1122
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1123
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
L592:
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
	.dbline 1128
;  
; }
; /*********************************************************************/
; void MESSAGE_CREATOR_SUPPLIER(void)
; {
	.dbline 1129
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1130
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1131
;  __flash char *p = "Supplier";
	ldi R24,<L605
	ldi R25,>L605
	movw R10,R24
	.dbline 1133
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1135
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1136
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1137
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 1138
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1139
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1140
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1141
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 1142
;  *(Current_Message + 8) = string_length;
	sts _Current_Message+8,R20
	.dbline 1143
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 1144
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L616
L615:
	.dbline 1145
;  while (i < string_length){
	.dbline 1146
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
	.dbline 1147
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1148
; 	   }
L616:
	.dbline 1145
	cp R22,R20
	cpc R23,R21
	brlt L615
X190:
	.dbline 1149
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1150
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1151
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1152
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1154
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1155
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
L604:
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
	.dbline 1161
; }
; /**************************************************************************
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 8, chM, NO6, NO2, NO0, NO5, chC, chR, NULL};
; */
; void MESSAGE_CREATOR_PRODUCT_RESPONSE(void)
; {
	.dbline 1162
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1167
; #ifdef WARD_BECK
;  __flash char *p = "AV6201A";
; #endif
; #ifdef COBALT
;  __flash char *p = "9231";
	ldi R24,<L628
	ldi R25,>L628
	movw R10,R24
	.dbline 1170
; #endif
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1172
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1173
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1174
;  *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 1175
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L633
L632:
	.dbline 1177
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1178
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
	.dbline 1179
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1180
; 	   }
L633:
	.dbline 1177
	cp R22,R20
	cpc R23,R21
	brlt L632
X191:
	.dbline 1181
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1183
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1184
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
L627:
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
	.dbline 1193
;  
; }
; /*******************************************************************
; // Product ID 
; const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_PRODUCT(void)
; {
	.dbline 1194
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1195
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1196
;  __flash char *p = "Product";
	ldi R24,<L640
	ldi R25,>L640
	movw R10,R24
	.dbline 1198
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1200
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1201
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1202
;  *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 1203
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1204
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1205
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1206
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 1207
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1208
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 1209
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L651
L650:
	.dbline 1210
;  while (i < string_length){
	.dbline 1211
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
	.dbline 1212
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1213
; 	   }
L651:
	.dbline 1210
	cp R22,R20
	cpc R23,R21
	brlt L650
X192:
	.dbline 1214
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1215
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1216
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1217
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1219
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1220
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
L639:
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
	.dbline 1226
; }
; /***********************************************************************
; char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
; */
; void MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE(void)
; {
	.dbline 1227
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1228
;  __flash char *p = "1.00";
	ldi R24,<L663
	ldi R25,>L663
	movw R10,R24
	.dbline 1230
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1232
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1233
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1234
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 1235
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L668
L667:
	.dbline 1237
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1238
;  	   if (i == 3)
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne L670
X193:
	.dbline 1239
; 	   	  *(Current_Message + 4 + i) = 0x30 + SOFTWARE_VERSION;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,49
	std z+0,R24
	xjmp L671
L670:
	.dbline 1241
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
L671:
	.dbline 1242
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1243
; 	   }
L668:
	.dbline 1237
	cp R22,R20
	cpc R23,R21
	brlt L667
X194:
	.dbline 1244
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1246
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1247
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
L662:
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
	.dbline 1257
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
	.dbline 1258
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1259
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1260
;  __flash char *p = "Software Rev";
	ldi R24,<L678
	ldi R25,>L678
	movw R10,R24
	.dbline 1262
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1264
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1265
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1266
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 1267
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1268
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1269
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1270
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 1271
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1272
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 1273
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L689
L688:
	.dbline 1274
;  while (i < string_length){
	.dbline 1275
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
	.dbline 1276
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1277
; 	   }
L689:
	.dbline 1274
	cp R22,R20
	cpc R23,R21
	brlt L688
X195:
	.dbline 1278
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1279
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1280
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1281
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1283
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1284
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
L677:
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
	.dbline 1288
; }
; /***********************************************************************/
; void MESSAGE_CREATOR_NAME_RESPONSE(void)
; {
	.dbline 1289
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1290
;  __flash char *p = "Analog Video Distribution Amplifier";
	ldi R24,<L701
	ldi R25,>L701
	movw R10,R24
	.dbline 1292
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1294
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1295
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1296
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 1297
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L706
L705:
	.dbline 1299
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1300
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
	.dbline 1301
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1302
; 	   }
L706:
	.dbline 1299
	cp R22,R20
	cpc R23,R21
	brlt L705
X196:
	.dbline 1303
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1305
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1306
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
L700:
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
	.dbline 1315
;  
; }
; /****************************************************************
; // Product Name 
; const char ParameterName_Message[] = {0x00, 0x01, 0x06, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_NAME(void)
; {
	.dbline 1316
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1317
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1318
;  __flash char *p = "Name";
	ldi R24,<L713
	ldi R25,>L713
	movw R10,R24
	.dbline 1320
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1322
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1323
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1324
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 1325
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1326
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1327
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1328
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 1329
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1330
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 1331
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L724
L723:
	.dbline 1332
;  while (i < string_length){
	.dbline 1333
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
	.dbline 1334
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1335
; 	   }
L724:
	.dbline 1332
	cp R22,R20
	cpc R23,R21
	brlt L723
X197:
	.dbline 1336
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1337
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1338
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1339
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1341
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1342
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
L712:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_21 _MESSAGE_CREATOR_PARAMETER_21 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;          value -> y+14
;      p_entries -> y+8
; string_length_entries -> y+2
;         offset -> R12,R13
;  running_total -> R20,R21
;              j -> y+22
;              i -> y+20
	.even
_MESSAGE_CREATOR_PARAMETER_21::
	xcall push_xgsetF0FC
	sbiw R28,24
	.dbline -1
	.dbline 1347
; }
; /******************************************************************************/
; #define P21_ENTRIES 3
; void MESSAGE_CREATOR_PARAMETER_21(void)
; {
	.dbline 1349
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	.dbline 1349
	std y+23,R1
	std y+22,R0
	.dbline 1349
	clr R20
	clr R21
	.dbline 1350
;  char version_number = 0;
	clr R14
	.dbline 1351
;  __flash char *p = "Card Status";
	ldi R24,<L736
	ldi R25,>L736
	movw R12,R24
	.dbline 1357
;  
;  int string_length_entries[P21_ENTRIES];
;  int value[P21_ENTRIES];
;  __flash char *p_entries[P21_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R22,R16
	.dbline 1359
;  
;  p_entries[0] = "Locked";
	ldi R24,<L737
	ldi R25,>L737
	std y+9,R25
	std y+8,R24
	.dbline 1360
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+15,R3
	std y+14,R2
	.dbline 1361
;  string_length_entries[0] = cstrlen(p_entries[0]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _cstrlen
	std y+3,R17
	std y+2,R16
	.dbline 1363
;  
;  p_entries[1] = "No Video Detected";
	ldi R24,<L739
	ldi R25,>L739
	std y+11,R25
	std y+10,R24
	.dbline 1364
;  value[1] = 0x0102;
	ldi R24,258
	ldi R25,1
	std y+17,R25
	std y+16,R24
	.dbline 1365
;  string_length_entries[1] = cstrlen(p_entries[1]);
	ldd R16,y+10
	ldd R17,y+11
	xcall _cstrlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 1367
;  
;  p_entries[2] = "No Video Detected";
	ldi R24,<L739
	ldi R25,>L739
	std y+13,R25
	std y+12,R24
	.dbline 1368
;  value[2] = 0x0202;
	ldi R24,514
	ldi R25,2
	std y+19,R25
	std y+18,R24
	.dbline 1369
;  string_length_entries[2] = cstrlen(p_entries[2]);
	ldd R16,y+12
	ldd R17,y+13
	xcall _cstrlen
	movw R10,R16
	std y+7,R11
	std y+6,R10
	.dbline 1371
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1372
;  *(Current_Message + 1) = 2;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 1373
;  *(Current_Message + 2) = 1;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 1374
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1375
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1376
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1377
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1378
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1379
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 1380
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1381
;  i = 0;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	xjmp L757
L756:
	.dbline 1382
;  while (i < string_length_parameter){
	.dbline 1383
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+20
	ldd R31,y+21
	add R30,R12
	adc R31,R13
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+20
	ldd R31,y+21
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1384
; 	   i++;
	ldd R24,y+20
	ldd R25,y+21
	adiw R24,1
	std y+21,R25
	std y+20,R24
	.dbline 1385
; 	   }
L757:
	.dbline 1382
	ldd R0,y+20
	ldd R1,y+21
	cp R0,R22
	cpc R1,R23
	brlt L756
X198:
	.dbline 1386
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1387
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 1388
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1389
;  *(Current_Message + 11 + string_length_parameter + 3) = P21_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 1390
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1391
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1392
;  i = 0;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	xjmp L768
L767:
	.dbline 1393
;  while (j < P21_ENTRIES){
	.dbline 1395
;  	  
; 	  WDR();
	wdr
	.dbline 1396
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R28
	adiw R24,14
	ldd R26,y+22
	ldd R27,y+23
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
	.dbline 1397
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	adiw R24,14
	ldd R26,y+22
	ldd R27,y+23
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 1398
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,2
	movw R24,R28
	adiw R24,2
	ldd R26,y+22
	ldd R27,y+23
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	adiw R24,1
	std z+0,R24
	.dbline 1399
;  	  i = 0;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	xjmp L771
L770:
	.dbline 1400
; 	  while (i < string_length_entries[j]){
	.dbline 1401
;  	   		WDR();
	wdr
	.dbline 1402
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+20
	ldd R31,y+21
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,8
	ldd R26,y+22
	ldd R27,y+23
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+20
	ldd R27,y+21
	add R26,R2
	adc R27,R3
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1403
; 	   		i++;
	ldd R24,y+20
	ldd R25,y+21
	adiw R24,1
	std y+21,R25
	std y+20,R24
	.dbline 1404
; 	   		}
L771:
	.dbline 1400
	movw R24,R28
	adiw R24,2
	ldd R30,y+22
	ldd R31,y+23
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R0,y+20
	ldd R1,y+21
	cp R0,R2
	cpc R1,R3
	brge X201
	xjmp L770
X201:
X199:
	.dbline 1405
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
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
	.dbline 1406
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1407
; 	  j++;
	ldd R24,y+22
	ldd R25,y+23
	adiw R24,1
	std y+23,R25
	std y+22,R24
	.dbline 1408
;  	  }
L768:
	.dbline 1393
	ldd R24,y+22
	ldd R25,y+23
	cpi R24,3
	ldi R30,0
	cpc R25,R30
	brge X202
	xjmp L767
X202:
X200:
	.dbline 1410
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1411
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1413
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1414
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
L735:
	.dbline 0 ; func end
	adiw R28,24
	xjmp pop_xgsetF0FC
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l value 14 A[6:3]I
	.dbsym l p_entries 8 A[6:3]pc
	.dbsym l string_length_entries 2 A[6:3]I
	.dbsym r offset 12 I
	.dbsym r running_total 20 I
	.dbsym l j 22 I
	.dbsym l i 20 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_22 _MESSAGE_CREATOR_PARAMETER_22 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;          value -> y+34
;      p_entries -> y+18
; string_length_entries -> y+2
;         offset -> R12,R13
;  running_total -> R20,R21
;              j -> y+52
;              i -> y+50
	.even
_MESSAGE_CREATOR_PARAMETER_22::
	xcall push_xgsetF0FC
	sbiw R28,54
	.dbline -1
	.dbline 1420
; }
; /*******************************************************************************/
; #define P22_ENTRIES 8
; 
; void MESSAGE_CREATOR_PARAMETER_22(void)
; {
	.dbline 1422
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	.dbline 1422
	std y+53,R1
	std y+52,R0
	.dbline 1422
	clr R20
	clr R21
	.dbline 1423
;  char version_number = 0;
	clr R14
	.dbline 1424
;  __flash char *p = "Video Status";
	ldi R24,<L780
	ldi R25,>L780
	movw R12,R24
	.dbline 1430
;  
;  int string_length_entries[P22_ENTRIES];
;  int value[P22_ENTRIES];
;  __flash char *p_entries[P22_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R22,R16
	.dbline 1432
;  
;  p_entries[0] = "Not Available";
	ldi R24,<L781
	ldi R25,>L781
	std y+19,R25
	std y+18,R24
	.dbline 1433
;  value[0] = 0x0002;
	ldi R24,2
	ldi R25,0
	std y+35,R25
	std y+34,R24
	.dbline 1434
;  string_length_entries[0] = cstrlen(p_entries[0]);
	ldd R16,y+18
	ldd R17,y+19
	xcall _cstrlen
	std y+3,R17
	std y+2,R16
	.dbline 1436
;  
;  p_entries[1] = "NTSC";
	ldi R24,<L783
	ldi R25,>L783
	std y+21,R25
	std y+20,R24
	.dbline 1437
;  value[1] = 0x0100;
	ldi R24,256
	ldi R25,1
	std y+37,R25
	std y+36,R24
	.dbline 1438
;  string_length_entries[1] = cstrlen(p_entries[1]);
	ldd R16,y+20
	ldd R17,y+21
	xcall _cstrlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 1440
;  
;  p_entries[2] = "PAL";
	ldi R24,<L788
	ldi R25,>L788
	std y+23,R25
	std y+22,R24
	.dbline 1441
;  value[2] = 0x0200;
	ldi R24,512
	ldi R25,2
	std y+39,R25
	std y+38,R24
	.dbline 1442
;  string_length_entries[2] = cstrlen(p_entries[2]);
	ldd R16,y+22
	ldd R17,y+23
	xcall _cstrlen
	movw R10,R16
	std y+7,R11
	std y+6,R10
	.dbline 1444
;  
;  p_entries[3] = "480p";
	ldi R24,<L793
	ldi R25,>L793
	std y+25,R25
	std y+24,R24
	.dbline 1445
;  value[3] = 0x0300;
	ldi R24,768
	ldi R25,3
	std y+41,R25
	std y+40,R24
	.dbline 1446
;  string_length_entries[3] = cstrlen(p_entries[3]);
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrlen
	movw R10,R16
	std y+9,R11
	std y+8,R10
	.dbline 1448
;   
;  p_entries[4] = "576p";
	ldi R24,<L798
	ldi R25,>L798
	std y+27,R25
	std y+26,R24
	.dbline 1449
;  value[4] = 0x0400;
	ldi R24,1024
	ldi R25,4
	std y+43,R25
	std y+42,R24
	.dbline 1450
;  string_length_entries[4] = cstrlen(p_entries[4]);
	ldd R16,y+26
	ldd R17,y+27
	xcall _cstrlen
	movw R10,R16
	std y+11,R11
	std y+10,R10
	.dbline 1452
;  
;  p_entries[5] = "720p";
	ldi R24,<L803
	ldi R25,>L803
	std y+29,R25
	std y+28,R24
	.dbline 1453
;  value[5] = 0x0500;
	ldi R24,1280
	ldi R25,5
	std y+45,R25
	std y+44,R24
	.dbline 1454
;  string_length_entries[5] = cstrlen(p_entries[5]);
	ldd R16,y+28
	ldd R17,y+29
	xcall _cstrlen
	movw R10,R16
	std y+13,R11
	std y+12,R10
	.dbline 1456
;  
;  p_entries[6] = "1080i";
	ldi R24,<L808
	ldi R25,>L808
	std y+31,R25
	std y+30,R24
	.dbline 1457
;  value[6] = 0x0600;
	ldi R24,1536
	ldi R25,6
	std y+47,R25
	std y+46,R24
	.dbline 1458
;  string_length_entries[6] = cstrlen(p_entries[6]);
	ldd R16,y+30
	ldd R17,y+31
	xcall _cstrlen
	movw R10,R16
	std y+15,R11
	std y+14,R10
	.dbline 1460
;  
;  p_entries[7] = "1080p";
	ldi R24,<L813
	ldi R25,>L813
	std y+33,R25
	std y+32,R24
	.dbline 1461
;  value[7] = 0x0700;
	ldi R24,1792
	ldi R25,7
	std y+49,R25
	std y+48,R24
	.dbline 1462
;  string_length_entries[7] = cstrlen(p_entries[7]);
	ldd R16,y+32
	ldd R17,y+33
	xcall _cstrlen
	movw R10,R16
	std y+17,R11
	std y+16,R10
	.dbline 1464
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1465
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 1466
;  *(Current_Message + 2) = 0x02;
	sts _Current_Message+2,R24
	.dbline 1467
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1468
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	sts _Current_Message+5,R24
	.dbline 1469
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1470
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1471
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1472
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 1473
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1474
;  i = 0;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	xjmp L827
L826:
	.dbline 1475
;  while (i < string_length_parameter){
	.dbline 1476
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+50
	ldd R31,y+51
	add R30,R12
	adc R31,R13
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+50
	ldd R31,y+51
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1477
; 	   i++;
	ldd R24,y+50
	ldd R25,y+51
	adiw R24,1
	std y+51,R25
	std y+50,R24
	.dbline 1478
; 	   }
L827:
	.dbline 1475
	ldd R0,y+50
	ldd R1,y+51
	cp R0,R22
	cpc R1,R23
	brlt L826
X203:
	.dbline 1479
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1480
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 1481
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1482
;  *(Current_Message + 11 + string_length_parameter + 3) = P22_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 1483
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1484
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1485
;  i = 0;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	xjmp L838
L837:
	.dbline 1486
;  while (j < P22_ENTRIES){
	.dbline 1487
;  	  WDR();
	wdr
	.dbline 1488
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R28
	adiw R24,34
	ldd R26,y+52
	ldd R27,y+53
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
	.dbline 1489
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	adiw R24,34
	ldd R26,y+52
	ldd R27,y+53
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 1490
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,2
	movw R24,R28
	adiw R24,2
	ldd R26,y+52
	ldd R27,y+53
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	adiw R24,1
	std z+0,R24
	.dbline 1491
;  	  i = 0;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	xjmp L841
L840:
	.dbline 1492
; 	  while (i < string_length_entries[j]){
	.dbline 1493
;  	   		WDR();
	wdr
	.dbline 1494
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+50
	ldd R31,y+51
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,18
	ldd R26,y+52
	ldd R27,y+53
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+50
	ldd R27,y+51
	add R26,R2
	adc R27,R3
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1495
; 	   		i++;
	ldd R24,y+50
	ldd R25,y+51
	adiw R24,1
	std y+51,R25
	std y+50,R24
	.dbline 1496
; 	   		}
L841:
	.dbline 1492
	movw R24,R28
	adiw R24,2
	ldd R30,y+52
	ldd R31,y+53
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R0,y+50
	ldd R1,y+51
	cp R0,R2
	cpc R1,R3
	brge X206
	xjmp L840
X206:
X204:
	.dbline 1497
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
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
	.dbline 1498
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1499
; 	  j++;
	ldd R24,y+52
	ldd R25,y+53
	adiw R24,1
	std y+53,R25
	std y+52,R24
	.dbline 1500
;  	  }
L838:
	.dbline 1486
	ldd R24,y+52
	ldd R25,y+53
	cpi R24,8
	ldi R30,0
	cpc R25,R30
	brge X207
	xjmp L837
X207:
X205:
	.dbline 1502
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1503
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1505
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1506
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
L779:
	.dbline 0 ; func end
	adiw R28,54
	xjmp pop_xgsetF0FC
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l value 34 A[16:8]I
	.dbsym l p_entries 18 A[16:8]pc
	.dbsym l string_length_entries 2 A[16:8]I
	.dbsym r offset 12 I
	.dbsym r running_total 20 I
	.dbsym l j 52 I
	.dbsym l i 50 I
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
	.dbline 3969
; }
; /*************************************************************************************
; #define P22_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_22(void)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "External AES Input 1";
;  
;  int string_length_entries[P22_ENTRIES];
;  int value[P22_ENTRIES];
;  char *p_entries[P22_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = "Unlocked";
;  value[0] = 0x0000;
;  string_length_entries[0] = strlen(p_entries[0]);
;  
;  p_entries[1] = "Locked-PCM";
;  value[1] = 0x0001;
;  string_length_entries[1] = strlen(p_entries[1]);
;  
;  p_entries[2] = "Locked-Dolby E";
;  value[2] = 0x0002;
;  string_length_entries[2] = strlen(p_entries[2]);
;  
;  p_entries[3] = "Locked-Dolby AC3";
;  value[3] = 0x0003;
;  string_length_entries[3] = strlen(p_entries[3]);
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
;  char *p = "External AES Input 2";
;  
;  int string_length_entries[P23_ENTRIES];
;  int value[P23_ENTRIES];
;  char *p_entries[P23_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = "Unlocked";
;  value[0] = 0x0000;
;  string_length_entries[0] = strlen(p_entries[0]);
;  
;  p_entries[1] = "Locked-PCM";
;  value[1] = 0x0001;
;  string_length_entries[1] = strlen(p_entries[1]);
;  
;  p_entries[2] = "Locked-Dolby E";
;  value[2] = 0x0002;
;  string_length_entries[2] = strlen(p_entries[2]);
;  
;  p_entries[3] = "Locked-Dolby AC3";
;  value[3] = 0x0003;
;  string_length_entries[3] = strlen(p_entries[3]);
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
;  char *p = "VANC Detected";
;  
;  int string_length_entries;
;  char *p_entries[P2D_ENTRIES];
;  
;  string_length_parameter = strlen(p);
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
; /******************************************************************************
; #define P2E_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_2E(void)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "VANC Line Number";
;  
;  int string_length_entries[P2E_ENTRIES];
;  int value[P2E_ENTRIES];
;  char *p_entries[P2E_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0x0000;
;  upper = 0x07FF;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x02;
;  *(Current_Message + 2) = 0x0E;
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
; /******************************************************************************
; // EMBEDDED INPUT
; const char Parameter2F_Message[] = {0x00, 0x02, 0x0F, 24, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 15, 
; 							chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chu, chd, chi, cho, NULL, NULL_CONSTRAINT, 0};
; 
; #define P2F_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_2F(void)
; {
;  int string_length, i = 0;
;  char version_number = 2;
;  char *p = "Embedded Audio";
;  
;  string_length = strlen(p);
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x02;
;  *(Current_Message + 2) = 0x0F;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READWRITE;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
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
; // EMBEDDED INPUT
; char Response2F_Message[] = {0x00, 0x02, 0x0F, 23, 
; 							chE, chE, chP, chP, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, NULL};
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
; // Dolby Configuration
; const char Parameter215_Message[] = {0x00, 0x02, 0x15, 27, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, chR, che, chv, chi, chs, chi, cho, chn, SPACE, chi, chd, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x00, 15, 0,1 
; 							};
; 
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
; const char Response52_Message[] = {0x00, 0x05, 0x02, 6, chP, chG, chM, SPACE, NO3, NULL,};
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
; const char Response52_Message[] = {0x00, 0x05, 0x02, 6, chP, chG, chM, SPACE, NO3, NULL,};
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
; // Product ID 
; const char Parameter53_Message[] = {0x00, 0x05, 0x3, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 8, chD, cho, chl, chb, chy, SPACE, chE, NULL, NULL_CONSTRAINT, 0};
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
; #endif				
; /******************************************************************************/					
; void MESSAGE_CREATOR_MENU_NAME1(void)
; {
	.dbline 3970
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3971
;  __flash char *p = "Card Info";
	ldi R24,<L850
	ldi R25,>L850
	movw R10,R24
	.dbline 3973
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 3975
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3976
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 3977
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 3978
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L855
L854:
	.dbline 3979
;  while (i < string_length){
	.dbline 3980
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
	.dbline 3981
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3982
; 	   }
L855:
	.dbline 3979
	cp R22,R20
	cpc R23,R21
	brlt L854
X208:
	.dbline 3983
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3985
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3986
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
L849:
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
	.dbline 3991
;  
; }
; /******************************************************************************/						
; void MESSAGE_CREATOR_MENU_NAME2(void)
; {
	.dbline 3992
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3993
;  __flash char *p = "Card Status";
	ldi R24,<L736
	ldi R25,>L736
	movw R10,R24
	.dbline 3995
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 3997
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3998
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 3999
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 4000
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L866
L865:
	.dbline 4002
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4003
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
	.dbline 4004
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4005
; 	   }
L866:
	.dbline 4002
	cp R22,R20
	cpc R23,R21
	brlt L865
X209:
	.dbline 4006
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4008
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4009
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
L861:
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
	.dbline 4015
;  
; }
; /******************************************************************************					
; const char MenuName1_Message[] = {0x00, 0x00, 0x02, 9, chM, che, cht, cha, chd, cha, cht, cha, NULL};*/ 
; void MESSAGE_CREATOR_MENU_NAME3(void)
; {
	.dbline 4016
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4017
;  __flash char *p = "Card Settings";
	ldi R24,<L873
	ldi R25,>L873
	movw R10,R24
	.dbline 4019
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4021
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4022
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4023
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 4024
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L878
L877:
	.dbline 4026
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4027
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
	.dbline 4028
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4029
; 	   }
L878:
	.dbline 4026
	cp R22,R20
	cpc R23,R21
	brlt L877
X210:
	.dbline 4030
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4032
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4033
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
L872:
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
	.dbline 4037
; }
; /******************************************************************************/					
; void MESSAGE_CREATOR_MENU_NAME4(void)
; {
	.dbline 4038
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4039
;  __flash char *p = "Card Settings";
	ldi R24,<L873
	ldi R25,>L873
	movw R10,R24
	.dbline 4041
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4043
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4044
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4045
;  *(Current_Message + 2) = 0x01;
	sts _Current_Message+2,R24
	.dbline 4046
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L889
L888:
	.dbline 4048
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4049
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
	.dbline 4050
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4051
; 	   }
L889:
	.dbline 4048
	cp R22,R20
	cpc R23,R21
	brlt L888
X211:
	.dbline 4052
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4054
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4055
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
L884:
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
	.dbline 4060
; }
; 
; /******************************************************************************/
; void MESSAGE_CREATOR_MENU_SET1(void)
; {
	.dbline 4061
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4062
;  __flash char *p = "Status";
	ldi R24,<L896
	ldi R25,>L896
	movw R10,R24
	.dbline 4064
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4066
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4067
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 4068
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 4069
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L901
L900:
	.dbline 4070
;  while (i < string_length){
	.dbline 4071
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
	.dbline 4072
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4073
; 	   }
L901:
	.dbline 4070
	cp R22,R20
	cpc R23,R21
	brlt L900
X212:
	.dbline 4074
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4076
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4077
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
L895:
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
	.dbline 4081
; }
; /******************************************************************************/
; void MESSAGE_CREATOR_MENU_SET2(void)
; {
	.dbline 4082
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4083
;  __flash char *p = "Control";
	ldi R24,<L908
	ldi R25,>L908
	movw R10,R24
	.dbline 4085
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4087
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4088
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4089
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 4090
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L913
L912:
	.dbline 4092
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4093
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
	.dbline 4094
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4095
; 	   }
L913:
	.dbline 4092
	cp R22,R20
	cpc R23,R21
	brlt L912
X213:
	.dbline 4096
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4098
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4099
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
L907:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_40 _MESSAGE_CREATOR_PARAMETER_40 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;          value -> y+10
;      p_entries -> y+6
; string_length_entries -> y+2
;         offset -> R12,R13
;  running_total -> R20,R21
;              j -> y+16
;              i -> y+14
	.even
_MESSAGE_CREATOR_PARAMETER_40::
	xcall push_xgsetF0FC
	sbiw R28,18
	.dbline -1
	.dbline 4328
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
; /*******************************************************************************/
; #define P40_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_40(void)
; {
	.dbline 4330
;  int string_length_parameter;
;  int i = 0, j = 0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 4330
	std y+17,R1
	std y+16,R0
	.dbline 4330
	clr R20
	clr R21
	.dbline 4331
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 4332
;  __flash char *p = "Notify on Card Fault";
	ldi R24,<L920
	ldi R25,>L920
	movw R12,R24
	.dbline 4338
;  
;  int string_length_entries[P40_ENTRIES];
;  int value[P40_ENTRIES];
;  __flash char *p_entries[P40_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R22,R16
	.dbline 4340
;  
;  p_entries[1] = "Disabled";
	ldi R24,<L922
	ldi R25,>L922
	std y+9,R25
	std y+8,R24
	.dbline 4341
;  value[1] = 0x0000;
	clr R2
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 4342
;  string_length_entries[1] = cstrlen(p_entries[1]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _cstrlen
	std y+5,R17
	std y+4,R16
	.dbline 4344
;  
;  p_entries[0] = "Enabled";
	ldi R24,<L926
	ldi R25,>L926
	std y+7,R25
	std y+6,R24
	.dbline 4345
;  value[0] = 0x0001;
	ldi R24,1
	ldi R25,0
	std y+11,R25
	std y+10,R24
	.dbline 4346
;  string_length_entries[0] = cstrlen(p_entries[0]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _cstrlen
	movw R10,R16
	std y+3,R11
	std y+2,R10
	.dbline 4349
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4350
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 4351
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 4352
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4353
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4354
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4355
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 4356
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4357
;  *(Current_Message + 9) = WIDGET_RADIO_HORIZONTAL;
	ldi R24,9
	sts _Current_Message+9,R24
	.dbline 4358
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4359
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L937
L936:
	.dbline 4360
;  while (i < string_length_parameter){
	.dbline 4361
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R12
	adc R31,R13
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4362
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 4363
; 	   }
L937:
	.dbline 4360
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R22
	cpc R1,R23
	brlt L936
X214:
	.dbline 4364
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4365
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4366
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4367
;  *(Current_Message + 11 + string_length_parameter + 3) = P40_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4368
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4369
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4370
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L948
L947:
	.dbline 4371
;  while (j < P40_ENTRIES){
	.dbline 4373
;  	  
; 	  WDR();
	wdr
	.dbline 4374
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R28
	adiw R24,10
	ldd R26,y+16
	ldd R27,y+17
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
	.dbline 4375
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	adiw R24,10
	ldd R26,y+16
	ldd R27,y+17
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 4376
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,2
	movw R24,R28
	adiw R24,2
	ldd R26,y+16
	ldd R27,y+17
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	adiw R24,1
	std z+0,R24
	.dbline 4377
;  	  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L951
L950:
	.dbline 4378
; 	  while (i < string_length_entries[j]){
	.dbline 4379
;  	   		WDR();
	wdr
	.dbline 4380
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,6
	ldd R26,y+16
	ldd R27,y+17
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+14
	ldd R27,y+15
	add R26,R2
	adc R27,R3
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 4381
; 	   		i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 4382
; 	   		}
L951:
	.dbline 4378
	movw R24,R28
	adiw R24,2
	ldd R30,y+16
	ldd R31,y+17
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R2
	cpc R1,R3
	brge X217
	xjmp L950
X217:
X215:
	.dbline 4383
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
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
	.dbline 4384
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4385
; 	  j++;
	ldd R24,y+16
	ldd R25,y+17
	adiw R24,1
	std y+17,R25
	std y+16,R24
	.dbline 4386
;  	  }
L948:
	.dbline 4371
	ldd R24,y+16
	ldd R25,y+17
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X218
	xjmp L947
X218:
X216:
	.dbline 4388
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4389
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4391
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4392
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
L919:
	.dbline 0 ; func end
	adiw R28,18
	xjmp pop_xgsetF0FC
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l value 10 A[4:2]I
	.dbsym l p_entries 6 A[4:2]pc
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym r offset 12 I
	.dbsym r running_total 20 I
	.dbsym l j 16 I
	.dbsym l i 14 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\AV62XX\AV6201\Software\atmel\V101-N~1\Dashboard.c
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
L926:
	.byte 'E,'n,'a,'b,'l,'e,'d,0
L922:
	.byte 'D,'i,'s,'a,'b,'l,'e,'d,0
L920:
	.byte 'N,'o,'t,'i,'f,'y,32,'o,'n,32,'C,'a,'r,'d,32,'F
	.byte 'a,'u,'l,'t,0
L908:
	.byte 'C,'o,'n,'t,'r,'o,'l,0
L896:
	.byte 'S,'t,'a,'t,'u,'s,0
L873:
	.byte 'C,'a,'r,'d,32,'S,'e,'t,'t,'i,'n,'g,'s,0
L850:
	.byte 'C,'a,'r,'d,32,'I,'n,'f,'o,0
L813:
	.byte 49,48,56,48,'p,0
L808:
	.byte 49,48,56,48,'i,0
L803:
	.byte 55,50,48,'p,0
L798:
	.byte 53,55,54,'p,0
L793:
	.byte 52,56,48,'p,0
L788:
	.byte 'P,'A,'L,0
L783:
	.byte 'N,'T,'S,'C,0
L781:
	.byte 'N,'o,'t,32,'A,'v,'a,'i,'l,'a,'b,'l,'e,0
L780:
	.byte 'V,'i,'d,'e,'o,32,'S,'t,'a,'t,'u,'s,0
L739:
	.byte 'N,'o,32,'V,'i,'d,'e,'o,32,'D,'e,'t,'e,'c,'t,'e
	.byte 'd,0
L737:
	.byte 'L,'o,'c,'k,'e,'d,0
L736:
	.byte 'C,'a,'r,'d,32,'S,'t,'a,'t,'u,'s,0
L713:
	.byte 'N,'a,'m,'e,0
L701:
	.byte 'A,'n,'a,'l,'o,'g,32,'V,'i,'d,'e,'o,32,'D,'i,'s
	.byte 't,'r,'i,'b,'u,'t,'i,'o,'n,32,'A,'m,'p,'l,'i,'f
	.byte 'i,'e,'r,0
L678:
	.byte 'S,'o,'f,'t,'w,'a,'r,'e,32,'R,'e,'v,0
L663:
	.byte 49,46,48,48,0
L640:
	.byte 'P,'r,'o,'d,'u,'c,'t,0
L628:
	.byte 57,50,51,49,0
L605:
	.byte 'S,'u,'p,'p,'l,'i,'e,'r,0
L593:
	.byte 'C,'o,'b,'a,'l,'t,32,'D,'i,'g,'i,'t,'a,'l,0
L570:
	.byte 'W,'e,'b,'s,'i,'t,'e,0
L558:
	.byte 'w,'w,'w,46,'w,'a,'r,'d,45,'b,'e,'c,'k,46,'c,'o
	.byte 'm,0
; }
; 
; 							
