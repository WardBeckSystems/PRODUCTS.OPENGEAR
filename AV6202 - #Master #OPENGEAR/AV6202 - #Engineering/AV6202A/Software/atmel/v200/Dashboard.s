	.module Dashboard.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\Dashboard.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\Dashboard.c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\Dashboard.c
	.dbsym e dashboard_enabled _dashboard_enabled c
_create_message::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\Dashboard.c
	.dbsym e create_message _create_message c
_no_more_programs::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\Dashboard.c
	.dbsym e no_more_programs _no_more_programs c
_datarate_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\Dashboard.c
	.dbsym e datarate_count _datarate_count c
_program_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\Dashboard.c
	.dbsym e program_count _program_count c
_restore_start::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\Dashboard.c
	.dbsym e restore_start _restore_start c
_restart_sent::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\Dashboard.c
	.dbsym e restart_sent _restart_sent c
_pformat::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\Dashboard.c
	.dbsym e pformat _pformat c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\Dashboard.c
	.dbsym e parameter_change _parameter_change c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\Dashboard.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\Dashboard.c
	.dbsym e parameter_refresh _parameter_refresh c
_frame_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\Dashboard.c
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
	.byte 0,6
	.byte 2,4
	.byte 1,5
	.byte 1,2
	.byte 1,11
	.byte 1,6
	.byte 1,4
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[16:16]kc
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
	.dbfile C:\Ali\Projects\AV6202\v200\Dashboard.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
;              n -> <dead>
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 193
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
; unsigned char pformat = NO_LOCK; //Ali-Add
; 
; //Ali-Add Start
; void MESSAGE_CREATOR_GET_SNMP_BASE_RESPONSE(void);
; void MESSAGE_CREATOR_GET_SNMP_OID_02_04_RESPONSE(void);
; void MESSAGE_CREATOR_GET_SNMP_TRAP_02_04_RESPONSE(void);
; void MESSAGE_CREATOR_GET_SNMP_OID_01_06_RESPONSE(void);
; void MESSAGE_CREATOR_GET_SNMP_OID_01_04_RESPONSE(void);
; void MESSAGE_CREATOR_GET_SNMP_OID_01_02_RESPONSE(void);
; void MESSAGE_CREATOR_GET_SNMP_OID_01_05_RESPONSE(void);
; void MESSAGE_CREATOR_GET_SNMP_OID_01_0B_RESPONSE(void);
; void MESSAGE_CREATOR_GET_SNMP_TRAP_01_05_RESPONSE(void);
; //Ali-Add End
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
	.dbline 196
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
	.dbline 196
	.dbline 197
;  	   parameter_refresh = VIDEO_DETECTION;
	clr R2
	sts _parameter_refresh,R2
	.dbline 198
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 199
; 	   phsynch_detected = hsynch_detected;
	mov R2,R3
	sts _phsynch_detected,R2
	.dbline 200
; 	   }
	xjmp L5
L4:
	.dbline 202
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
	.dbline 202
	.dbline 203
; 	   if (parameter_refresh >= PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,0
	brlo L8
X4:
	.dbline 204
; 	   	  parameter_refresh = PARAMETER_MIN;
	clr R2
	sts _parameter_refresh,R2
	xjmp L9
L8:
	.dbline 206
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L9:
	.dbline 207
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
	.dbline 213
; }
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 216
;    unsigned char temp;
;    
;    temp = sizeof(Menu0OID_Message);
	ldi R20,18
	.dbline 217
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 218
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
	.dbline 220
; 
;    WDR();
	wdr
	.dbline 222
;    
;    temp = sizeof(Menu1OID_Message);
	ldi R20,6
	.dbline 223
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 224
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
	.dbline 226
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,70
	.dbline 227
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 228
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
	.dbline 230
; 
;    temp = sizeof(Menu4OID_Message);
	ldi R20,8
	.dbline 231
;    Menu4OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu4OID+1,R3
	sts _Menu4OID,R2
	.dbline 232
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
	.dbline 235
; 
;   
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,16
	.dbline 236
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 237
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
	.dbline 239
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
	.dbline 244
;    
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 245
;  unsigned int temp, n=0;
	clr R10
	clr R11
	.dbline 247
;  
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X15
	xjmp L17
X15:
X5:
	.dbline 247
	.dbline 248
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 249
; 	   if ((frame_count == 0) && (restart_sent == NO)){
	lds R2,_frame_count
	tst R2
	breq X16
	xjmp L19
X16:
X6:
	lds R2,_restart_sent
	tst R2
	brne L19
X7:
	.dbline 249
	.dbline 250
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 251
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 252
; 		  restart_sent = YES;
	ldi R24,1
	sts _restart_sent,R24
	.dbline 254
; 		  
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 255
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 256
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
	.dbline 258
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
	.dbline 261
; 		  //start_parameter_dump = YES;
; 		  
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 262
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 263
; 	   	  }
	xjmp L18
L19:
	.dbline 264
; 	   else if ((frame_count == 0) && (restore_start == NO)){
	lds R2,_frame_count
	tst R2
	breq X17
	xjmp L22
X17:
X8:
	lds R2,_restore_start
	tst R2
	breq X18
	xjmp L22
X18:
X9:
	.dbline 264
	.dbline 266
; 	   		//COM_ACTIVITY_LED_ON;
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 268
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 269
; 			if (parameter_refresh == VIDEO_DETECTION){ 
	lds R2,_parameter_refresh
	tst R2
	breq X19
	xjmp L24
X19:
X10:
	.dbline 269
	.dbline 270
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 272
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 273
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
	.dbline 275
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
	.dbline 276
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
	.dbline 278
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
	.dbline 280
; 		 	   // value
; 			   if (format)
	lds R2,_format
	tst R2
	brne X20
	xjmp L33
X20:
X11:
	.dbline 281
; 			   {  // SDI FORMAT
	.dbline 283
; 			      //unsigned int temp = 1 << format; //Ali-Add
; 				  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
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
	.dbline 284
; 		 	      if (pformat == 0) //Ali-Add
	lds R2,_pformat
	tst R2
	brne L37
X12:
	.dbline 285
; 			   	  {//Ali-Add
	.dbline 286
; 				     MOb_buffer[MOB_buffer_free].buffer[5] = 1 << format;  // SD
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
	.dbline 287
; 				    pformat = format; //Ali-Add	 
	lds R2,_format
	sts _pformat,R2
	.dbline 288
; 				  } //Ali-Add
	xjmp L34
L37:
	.dbline 290
; 				  else //Ali-Add
; 			   	     MOb_buffer[MOB_buffer_free].buffer[5] = 1 << pformat;  // SD //Ali-Add
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R17,_pformat
	ldi R16,1
	xcall lsl8
	std z+0,R16
	.dbline 294
; 				  
; 				  //MOb_buffer[MOB_buffer_free].buffer[4] = temp >> 8; //Ali-Add
; 				  //MOb_buffer[MOB_buffer_free].buffer[5] = temp; //Ali-Add	           
; 			   }
	xjmp L34
L33:
	.dbline 295
; 		       else{
	.dbline 296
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
	.dbline 297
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
	.dbline 298
; 				    pformat = format; //Ali-Add	 
	lds R2,_format
	sts _pformat,R2
	.dbline 299
; 			   		}
L34:
	.dbline 300
; 			}
L24:
	.dbline 302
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
	.dbline 304
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 305
; 			if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L47
X13:
	.dbline 305
	.dbline 306
; 			   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 307
; 			   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 308
; 			   }
L47:
	.dbline 310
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
	.dbline 312
; 	   		
; 			}
	xjmp L18
L22:
	.dbline 313
; 		else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L18
X14:
	.dbline 313
	.dbline 314
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 316
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 317
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 319
; 	   
; 			}
	.dbline 321
; 	   
; 	}
	xjmp L18
L17:
	.dbline 322
;  else{
	.dbline 323
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 325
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
L544:
	.word `L537
	.word `L52
	.word `L52
	.word `L430
	.word `L52
	.word `L55
	.word `L62
	.word `L70
	.word `L52
	.word `L152
	.word `L235
	.word `L52
	.word `L52
	.word `L428
	.word `L52
	.word `L52
	.word `L318
	.word `L336
	.word `L360
	.word `L402
	.word `L52
	.word `L52
	.word `L432
	.word `L437
	.word `L507
	.area text(rom, con, rel)
;              i -> <dead>
;           temp -> <dead>
;      MOB_index -> R10
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset303C
	mov R10,R16
	sbiw R28,9
	.dbline -1
	.dbline 344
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
	.dbline 348
;  unsigned int temp;
;  unsigned int i;
;   
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 349
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,64
	ldi R30,0
	cpc R21,R30
	brge X155
	xjmp L52
X155:
X21:
	ldi R24,88
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X156
	xjmp L52
X156:
X22:
	ldi R24,<L544
	ldi R25,>L544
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
X23:
	.dbfile C:\Ali\Projects\AV6202\v200\Dashboard.c
	.dbline 349
L55:
	.dbline 351
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 352
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 353
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 354
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 357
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
	.dbline 359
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
	.dbline 360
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
	.dbline 363
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L53
L62:
	.dbline 365
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 367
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
	brne L63
X24:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L63
X25:
	.dbline 367
	.dbline 368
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
	.dbline 369
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 370
; 			}
	xjmp L53
L63:
	.dbline 371
; 		 else{
	.dbline 373
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 374
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 376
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
	.dbline 377
; 		 	 }
	.dbline 378
; 		 break;
	xjmp L53
L70:
	.dbline 380
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 381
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
	breq X157
	xjmp L71
X157:
X26:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L71
X27:
	.dbline 381
	.dbline 404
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
	brne L77
X28:
	.dbline 404
	.dbline 405
; 			   MESSAGE_CREATOR_PARAMETER_24();
	xcall _MESSAGE_CREATOR_PARAMETER_24
	.dbline 406
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 407
; 			   }
L77:
	.dbline 409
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
	.dbline 410
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 411
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X158
	xjmp L53
X158:
X29:
	.dbline 412
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 413
; 		 	}
	xjmp L53
L71:
	.dbline 619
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
	breq X159
	xjmp L81
X159:
X30:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L81
X31:
	.dbline 619
	.dbline 644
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
	brne L87
X32:
	.dbline 644
	.dbline 645
; 			   MESSAGE_CREATOR_PRODUCT();
	xcall _MESSAGE_CREATOR_PRODUCT
	.dbline 646
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 647
; 			   }
L87:
	.dbline 649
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
	.dbline 650
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 651
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X160
	xjmp L53
X160:
X33:
	.dbline 652
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 653
; 		 	}
	xjmp L53
L81:
	.dbline 654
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
	breq X161
	xjmp L91
X161:
X34:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L91
X35:
	.dbline 654
	.dbline 655
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L97
X36:
	.dbline 655
	.dbline 656
; 			   MESSAGE_CREATOR_NAME();
	xcall _MESSAGE_CREATOR_NAME
	.dbline 657
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 658
; 			   }
L97:
	.dbline 660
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
	.dbline 661
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 662
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X162
	xjmp L53
X162:
X37:
	.dbline 663
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 664
; 		 	}
	xjmp L53
L91:
	.dbline 665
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
	breq X163
	xjmp L101
X163:
X38:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L101
X39:
	.dbline 665
	.dbline 666
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L107
X40:
	.dbline 666
	.dbline 667
; 			   MESSAGE_CREATOR_SUPPLIER();
	xcall _MESSAGE_CREATOR_SUPPLIER
	.dbline 668
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 669
; 			   }
L107:
	.dbline 671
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
	.dbline 672
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 673
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X164
	xjmp L53
X164:
X41:
	.dbline 674
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 675
; 		 	}
	xjmp L53
L101:
	.dbline 676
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
	breq X165
	xjmp L111
X165:
X42:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L111
X43:
	.dbline 676
	.dbline 677
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L117
X44:
	.dbline 677
	.dbline 678
; 			   MESSAGE_CREATOR_WEBSITE();
	xcall _MESSAGE_CREATOR_WEBSITE
	.dbline 679
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 680
; 			   }
L117:
	.dbline 682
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
	.dbline 683
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 684
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X166
	xjmp L53
X166:
X45:
	.dbline 685
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 686
; 		 	}
	xjmp L53
L111:
	.dbline 687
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
	breq X167
	xjmp L121
X167:
X46:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L121
X47:
	.dbline 687
	.dbline 688
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L127
X48:
	.dbline 688
	.dbline 689
; 			   MESSAGE_CREATOR_SOFTWARE_REVISION();
	xcall _MESSAGE_CREATOR_SOFTWARE_REVISION
	.dbline 690
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 691
; 			   }
L127:
	.dbline 693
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
	.dbline 694
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 695
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X168
	xjmp L53
X168:
X49:
	.dbline 696
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 697
; 		 	}
	xjmp L53
L121:
	.dbline 709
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
	breq X169
	xjmp L131
X169:
X50:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	brne L131
X51:
	.dbline 709
	.dbline 710
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L137
X52:
	.dbline 710
	.dbline 711
; 			   MESSAGE_CREATOR_PARAMETER_2E();
	xcall _MESSAGE_CREATOR_PARAMETER_2E
	.dbline 712
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 713
; 			   }
L137:
	.dbline 715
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
	.dbline 716
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 717
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X170
	xjmp L53
X170:
X53:
	.dbline 718
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 719
; 		 	}
	xjmp L53
L131:
	.dbline 721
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
	breq X171
	xjmp L141
X171:
X54:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,15
	brne L141
X55:
	.dbline 721
	.dbline 722
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L147
X56:
	.dbline 722
	.dbline 723
; 			   MESSAGE_CREATOR_PARAMETER_2F();
	xcall _MESSAGE_CREATOR_PARAMETER_2F
	.dbline 724
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 725
; 			   }
L147:
	.dbline 727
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
	.dbline 728
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 729
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X172
	xjmp L53
X172:
X57:
	.dbline 730
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 731
; 		 	}
	xjmp L53
L141:
	.dbline 732
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
	.dbline 819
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
	.dbline 820
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 822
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
	.dbline 823
; 		 	 }
	.dbline 824
; 		 break;
	xjmp L53
L152:
	.dbline 826
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 827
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
	breq X173
	xjmp L153
X173:
X58:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X174
	xjmp L153
X174:
X59:
	.dbline 827
	.dbline 828
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 829
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 830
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
	.dbline 832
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
	.dbline 833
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
	.dbline 835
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
	.dbline 837
; 		 	// value
; 			   if (format)
	lds R2,_format
	tst R2
	brne X175
	xjmp L170
X175:
X60:
	.dbline 838
; 			   {  // SDI FORMAT
	.dbline 840
; 			      //unsigned int temp = 1 << format; //Ali-Add
; 				  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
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
	.dbline 841
; 		 	      if (pformat == 0) //Ali-Add
	lds R2,_pformat
	tst R2
	brne L174
X61:
	.dbline 842
; 			   	  {//Ali-Add
	.dbline 843
; 				     MOb_buffer[MOB_buffer_free].buffer[5] = 1 << format;  // SD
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
	.dbline 844
; 				    pformat = format; //Ali-Add	 
	lds R2,_format
	sts _pformat,R2
	.dbline 845
; 				  } //Ali-Add
	xjmp L53
L174:
	.dbline 847
; 				  else //Ali-Add
; 			   	     MOb_buffer[MOB_buffer_free].buffer[5] = 1 << pformat;  // SD //Ali-Add
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R17,_pformat
	ldi R16,1
	xcall lsl8
	std z+0,R16
	.dbline 851
; 				  
; 				  //MOb_buffer[MOB_buffer_free].buffer[4] = temp >> 8; //Ali-Add
; 				  //MOb_buffer[MOB_buffer_free].buffer[5] = temp; //Ali-Add	           
; 			   }
	xjmp L53
L170:
	.dbline 852
; 		       else{
	.dbline 853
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
	.dbline 854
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
	.dbline 855
; 				    pformat = format; //Ali-Add	 
	lds R2,_format
	sts _pformat,R2
	.dbline 856
; 			   		}
	.dbline 857
; 			}
	xjmp L53
L153:
	.dbline 858
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05))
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
	breq X176
	xjmp L184
X176:
X62:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L184
X63:
	.dbline 859
; 		 { 
	.dbline 860
; 		    if (create_message == YES)
	lds R24,_create_message
	cpi R24,1
	brne L190
X64:
	.dbline 861
; 			{
	.dbline 862
; 			   MESSAGE_CREATOR_PRODUCT_RESPONSE();
	xcall _MESSAGE_CREATOR_PRODUCT_RESPONSE
	.dbline 863
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 864
; 			}
L190:
	.dbline 866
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
	.dbline 867
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 869
; 			  
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X177
	xjmp L53
X177:
X65:
	.dbline 870
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 871
; 	     }
	xjmp L53
L184:
	.dbline 873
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
	breq X178
	xjmp L194
X178:
X66:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L194
X67:
	.dbline 873
	.dbline 874
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L200
X68:
	.dbline 874
	.dbline 875
; 			  	 MESSAGE_CREATOR_NAME_RESPONSE();
	xcall _MESSAGE_CREATOR_NAME_RESPONSE
	.dbline 876
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 877
; 				 }
L200:
	.dbline 879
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
	.dbline 880
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 882
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X179
	xjmp L53
X179:
X69:
	.dbline 883
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 884
; 		 	  }
	xjmp L53
L194:
	.dbline 886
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
	breq X180
	xjmp L204
X180:
X70:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L204
X71:
	.dbline 886
	.dbline 887
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L210
X72:
	.dbline 887
	.dbline 888
; 			  	 MESSAGE_CREATOR_SUPPLIER_RESPONSE();
	xcall _MESSAGE_CREATOR_SUPPLIER_RESPONSE
	.dbline 889
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 890
; 				 }
L210:
	.dbline 892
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
	.dbline 893
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 895
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X181
	xjmp L53
X181:
X73:
	.dbline 896
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 897
; 		 	  }
	xjmp L53
L204:
	.dbline 899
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
	breq X182
	xjmp L214
X182:
X74:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L214
X75:
	.dbline 899
	.dbline 900
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L220
X76:
	.dbline 900
	.dbline 901
; 			  	 MESSAGE_CREATOR_WEBSITE_RESPONSE();
	xcall _MESSAGE_CREATOR_WEBSITE_RESPONSE
	.dbline 902
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 903
; 				 }
L220:
	.dbline 905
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
	.dbline 906
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 908
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X183
	xjmp L53
X183:
X77:
	.dbline 909
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 910
; 		 	  }
	xjmp L53
L214:
	.dbline 917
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
	breq X184
	xjmp L224
X184:
X78:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L224
X79:
	.dbline 917
	.dbline 918
; 		      if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L230
X80:
	.dbline 918
	.dbline 919
; 			  	 MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE();
	xcall _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
	.dbline 920
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 921
; 				 }
L230:
	.dbline 923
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
	.dbline 924
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 926
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X185
	xjmp L53
X185:
X81:
	.dbline 927
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 928
; 		 	  }
	xjmp L53
L224:
	.dbline 929
; 		 else{
	.dbline 931
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 932
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 934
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
	.dbline 935
; 		 	 }
	.dbline 936
; 		 break;
	xjmp L53
L235:
	.dbline 938
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 939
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
	breq X186
	xjmp L236
X186:
X82:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X187
	xjmp L236
X187:
X83:
	.dbline 939
	.dbline 940
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 941
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 942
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
	.dbline 944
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
	.dbline 945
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
	.dbline 947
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
	.dbline 949
; 		 	// value
; 			if (format){  // SDI FORMAT
	lds R2,_format
	tst R2
	breq L253
X84:
	.dbline 949
	.dbline 950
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
	.dbline 951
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
	.dbline 952
; 			   	  }
	xjmp L53
L253:
	.dbline 953
; 		       else{
	.dbline 954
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
	.dbline 955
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
	.dbline 956
; 			   		}
	.dbline 957
; 			}
	xjmp L53
L236:
	.dbline 959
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
	breq X188
	xjmp L263
X188:
X85:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X189
	xjmp L263
X189:
X86:
	.dbline 959
	.dbline 960
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 961
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 962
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
	.dbline 964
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
	.dbline 965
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
	.dbline 967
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
	.dbline 969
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
	.dbline 970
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
	.dbline 971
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
	.dbline 972
; 			}
	xjmp L53
L263:
	.dbline 973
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
	breq X190
	xjmp L290
X190:
X87:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X191
	xjmp L290
X191:
X88:
	.dbline 973
	.dbline 974
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 975
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 976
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
	.dbline 978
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
	.dbline 979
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
	.dbline 981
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
	.dbline 983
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
	.dbline 984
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
	.dbline 985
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
	.dbline 986
; 			}
	xjmp L53
L290:
	.dbline 987
; 		 else{
	.dbline 989
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 990
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 992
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
	.dbline 993
; 		 	 }
	.dbline 994
; 		 break;
	xjmp L53
L318:
	.dbline 997
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 998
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
	brne L319
X89:
	.dbline 998
	.dbline 1004
; /*		 	 length = 1;
; 		 	 frame_count = 0;  // reset count
; 		 	  // return code
; 		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
; */		 	 
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L323
X90:
	.dbline 1004
	.dbline 1005
; 			  	 MESSAGE_CREATOR_MENU_SET1();
	xcall _MESSAGE_CREATOR_MENU_SET1
	.dbline 1006
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1007
; 				 }
L323:
	.dbline 1009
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
	.dbline 1010
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1012
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X192
	xjmp L53
X192:
X91:
	.dbline 1013
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1015
; 				 
; 		 	  }
	xjmp L53
L319:
	.dbline 1016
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
	brne L327
X92:
	.dbline 1016
	.dbline 1017
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L331
X93:
	.dbline 1017
	.dbline 1018
; 			  	 MESSAGE_CREATOR_MENU_SET2();
	xcall _MESSAGE_CREATOR_MENU_SET2
	.dbline 1019
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1020
; 				 }
L331:
	.dbline 1022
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
	.dbline 1023
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1025
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X193
	xjmp L53
X193:
X94:
	.dbline 1026
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1027
; 		 	  }
	xjmp L53
L327:
	.dbline 1029
; 		 
; 		 else{
	.dbline 1031
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1032
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1034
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
	.dbline 1035
; 			  }
	.dbline 1036
; 		 break;
	xjmp L53
L336:
	.dbline 1038
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1039
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1040
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1042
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
	brne L337
X95:
	.dbline 1042
	.dbline 1044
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
	.dbline 1046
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
	.dbline 1048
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
	.dbline 1049
; 			}
	xjmp L53
L337:
	.dbline 1050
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
	brne L348
X96:
	.dbline 1050
	.dbline 1052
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
	.dbline 1054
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
	.dbline 1056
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
	.dbline 1057
; 	  		}
	xjmp L53
L348:
	.dbline 1059
; 		 
; 		 else {
	.dbline 1061
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1062
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1064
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
	.dbline 1066
; 		 	 
; 			  }
	.dbline 1067
; 		 break;
	xjmp L53
L360:
	.dbline 1069
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1070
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
	breq X194
	xjmp L361
X194:
X97:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L361
X98:
	.dbline 1070
	.dbline 1071
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L367
X99:
	.dbline 1071
	.dbline 1072
; 			  	 MESSAGE_CREATOR_MENU_NAME1();
	xcall _MESSAGE_CREATOR_MENU_NAME1
	.dbline 1073
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1074
; 				 }
L367:
	.dbline 1076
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
	.dbline 1077
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1079
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X195
	xjmp L53
X195:
X100:
	.dbline 1080
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1081
; 		 	  }
	xjmp L53
L361:
	.dbline 1082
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
	breq X196
	xjmp L371
X196:
X101:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L371
X102:
	.dbline 1082
	.dbline 1083
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L377
X103:
	.dbline 1083
	.dbline 1084
; 			  	 MESSAGE_CREATOR_MENU_NAME2();
	xcall _MESSAGE_CREATOR_MENU_NAME2
	.dbline 1085
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1086
; 				 }
L377:
	.dbline 1088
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
	.dbline 1089
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1091
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X197
	xjmp L53
X197:
X104:
	.dbline 1092
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1093
; 		 	  }
	xjmp L53
L371:
	.dbline 1094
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
	breq X198
	xjmp L381
X198:
X105:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L381
X106:
	.dbline 1094
	.dbline 1095
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L387
X107:
	.dbline 1095
	.dbline 1096
; 			  	 MESSAGE_CREATOR_MENU_NAME3();
	xcall _MESSAGE_CREATOR_MENU_NAME3
	.dbline 1097
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1098
; 				 }
L387:
	.dbline 1100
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
	.dbline 1101
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1103
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X199
	xjmp L53
X199:
X108:
	.dbline 1104
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1105
; 		 	  }
	xjmp L53
L381:
	.dbline 1106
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
	breq X200
	xjmp L391
X200:
X109:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L391
X110:
	.dbline 1106
	.dbline 1107
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L397
X111:
	.dbline 1107
	.dbline 1108
; 			  	 MESSAGE_CREATOR_MENU_NAME4();
	xcall _MESSAGE_CREATOR_MENU_NAME4
	.dbline 1109
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1110
; 				 }
L397:
	.dbline 1112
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
	.dbline 1113
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1115
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X201
	xjmp L53
X201:
X112:
	.dbline 1116
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1117
; 		 	  }
	xjmp L53
L391:
	.dbline 1119
; 		
; 	 	 else{
	.dbline 1121
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1122
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1124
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
	.dbline 1126
; 		 	 
; 			  }
	.dbline 1127
; 		 break;
	xjmp L53
L402:
	.dbline 1129
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1130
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
	brne L403
X113:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L403
X114:
	.dbline 1130
	.dbline 1131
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
	.dbline 1132
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1133
; 		 	}
	xjmp L53
L403:
	.dbline 1134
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
	brne L409
X115:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L409
X116:
	.dbline 1134
	.dbline 1135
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
	.dbline 1136
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1137
; 		 	}
	xjmp L53
L409:
	.dbline 1138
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
	brne L415
X117:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L415
X118:
	.dbline 1138
	.dbline 1139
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
	.dbline 1140
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1141
; 		 	}
	xjmp L53
L415:
	.dbline 1142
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
	brne L421
X119:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L421
X120:
	.dbline 1142
	.dbline 1143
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
	.dbline 1144
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1145
; 		 	}
	xjmp L53
L421:
	.dbline 1147
; 		 
; 		  else {
	.dbline 1149
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1150
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1152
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
	.dbline 1154
; 		 	 
; 			  } 
	.dbline 1155
; 		 break;
	xjmp L53
L428:
	.dbline 1197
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
	.dbline 1199
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1200
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1202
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
	.dbline 1203
; 		 break;
	xjmp L53
L430:
	.dbline 1206
; 	
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1207
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1208
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1210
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
	.dbline 1211
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1212
; 		 break;
	xjmp L53
L432:
	.dbline 1226
; /*Ali-Rem Start
; 	case CANMSG_GET_SNMP_BASE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
; 		 frame_count = 0;  // reset count
; 		 // return code
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
; 		 break;
; Ali-Rem End */
; 
; //Ali-Add Start		 
;    case CANMSG_GET_SNMP_BASE:
;       message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1228
;       
; 	  if (create_message == YES)
	lds R24,_create_message
	cpi R24,1
	brne L433
X121:
	.dbline 1229
; 	  {
	.dbline 1230
; 	     MESSAGE_CREATOR_GET_SNMP_BASE_RESPONSE();
	xcall _MESSAGE_CREATOR_GET_SNMP_BASE_RESPONSE
	.dbline 1231
; 		 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1232
; 	  }
L433:
	.dbline 1234
; 				 
; 	  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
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
	.dbline 1235
; 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1237
; 			  
; 	  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X202
	xjmp L53
X202:
X122:
	.dbline 1238
; 	     create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1240
;    
;    break;
	xjmp L53
L437:
	.dbline 1256
; //Ali-Add End		 
; 
; /*Ali-Rem Start
; 	case CANMSG_GET_SNMP_OID:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
; 		 frame_count = 0;  // reset count
; 		 // return code
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
; 		 break;
; Ali-Rem End */
; 		 
; //Ali-Add Start
;    case CANMSG_GET_SNMP_OID:
;       message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1258
; 	   
; 	  if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04))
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
	breq X203
	xjmp L438
X203:
X123:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L438
X124:
	.dbline 1259
; 	  {
	.dbline 1260
; 	     if (create_message == YES)
	lds R24,_create_message
	cpi R24,1
	brne L444
X125:
	.dbline 1261
; 		 {
	.dbline 1262
; 	        MESSAGE_CREATOR_GET_SNMP_OID_02_04_RESPONSE();
	xcall _MESSAGE_CREATOR_GET_SNMP_OID_02_04_RESPONSE
	.dbline 1263
; 		    create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1264
; 	     }
L444:
	.dbline 1266
; 				 
; 	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,5
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,251  ; offset = 5
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1267
; 	     mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1269
; 			  
; 	     if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X204
	xjmp L53
X204:
X126:
	.dbline 1270
; 	        create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1271
; 	  }
	xjmp L53
L438:
	.dbline 1272
; 	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06))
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
	breq X205
	xjmp L448
X205:
X127:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L448
X128:
	.dbline 1273
; 	  {
	.dbline 1274
; 	     if (create_message == YES)
	lds R24,_create_message
	cpi R24,1
	brne L454
X129:
	.dbline 1275
; 		 {
	.dbline 1276
; 	        MESSAGE_CREATOR_GET_SNMP_OID_01_06_RESPONSE();
	xcall _MESSAGE_CREATOR_GET_SNMP_OID_01_06_RESPONSE
	.dbline 1277
; 		    create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1278
; 	     }
L454:
	.dbline 1280
; 				 
; 	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,5
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,251  ; offset = 5
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1281
; 	     mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1283
; 			  
; 	     if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X206
	xjmp L53
X206:
X130:
	.dbline 1284
; 	        create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1285
; 	  }
	xjmp L53
L448:
	.dbline 1286
; 	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04))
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
	breq X207
	xjmp L458
X207:
X131:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L458
X132:
	.dbline 1287
; 	  {
	.dbline 1288
; 	     if (create_message == YES)
	lds R24,_create_message
	cpi R24,1
	brne L464
X133:
	.dbline 1289
; 		 {
	.dbline 1290
; 	        MESSAGE_CREATOR_GET_SNMP_OID_01_04_RESPONSE();
	xcall _MESSAGE_CREATOR_GET_SNMP_OID_01_04_RESPONSE
	.dbline 1291
; 		    create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1292
; 	     }
L464:
	.dbline 1294
; 				 
; 	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,5
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,251  ; offset = 5
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1295
; 	     mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1297
; 			  
; 	     if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X208
	xjmp L53
X208:
X134:
	.dbline 1298
; 	        create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1299
; 	  }
	xjmp L53
L458:
	.dbline 1300
; 	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02))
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
	breq X209
	xjmp L468
X209:
X135:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L468
X136:
	.dbline 1301
; 	  {
	.dbline 1302
; 	     if (create_message == YES)
	lds R24,_create_message
	cpi R24,1
	brne L474
X137:
	.dbline 1303
; 		 {
	.dbline 1304
; 	        MESSAGE_CREATOR_GET_SNMP_OID_01_02_RESPONSE();
	xcall _MESSAGE_CREATOR_GET_SNMP_OID_01_02_RESPONSE
	.dbline 1305
; 		    create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1306
; 	     }
L474:
	.dbline 1308
; 				 
; 	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,5
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,251  ; offset = 5
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1309
; 	     mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1311
; 			  
; 	     if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X210
	xjmp L53
X210:
X138:
	.dbline 1312
; 	        create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1313
; 	  }
	xjmp L53
L468:
	.dbline 1314
; 	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05))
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
	breq X211
	xjmp L478
X211:
X139:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L478
X140:
	.dbline 1315
; 	  {
	.dbline 1316
; 	     if (create_message == YES)
	lds R24,_create_message
	cpi R24,1
	brne L484
X141:
	.dbline 1317
; 		 {
	.dbline 1318
; 	        MESSAGE_CREATOR_GET_SNMP_OID_01_05_RESPONSE();
	xcall _MESSAGE_CREATOR_GET_SNMP_OID_01_05_RESPONSE
	.dbline 1319
; 		    create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1320
; 	     }
L484:
	.dbline 1322
; 				 
; 	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,5
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,251  ; offset = 5
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1323
; 	     mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1325
; 			  
; 	     if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X212
	xjmp L53
X212:
X142:
	.dbline 1326
; 	        create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1327
; 	  }
	xjmp L53
L478:
	.dbline 1328
; 	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B))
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
	breq X213
	xjmp L488
X213:
X143:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L488
X144:
	.dbline 1329
; 	  {
	.dbline 1330
; 	     if (create_message == YES)
	lds R24,_create_message
	cpi R24,1
	brne L494
X145:
	.dbline 1331
; 		 {
	.dbline 1332
; 	        MESSAGE_CREATOR_GET_SNMP_OID_01_0B_RESPONSE();
	xcall _MESSAGE_CREATOR_GET_SNMP_OID_01_0B_RESPONSE
	.dbline 1333
; 		    create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1334
; 	     }
L494:
	.dbline 1336
; 				 
; 	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,5
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,251  ; offset = 5
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1337
; 	     mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1339
; 			  
; 	     if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X214
	xjmp L53
X214:
X146:
	.dbline 1340
; 	        create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1341
; 	  }
	xjmp L53
L488:
	.dbline 1343
; 	  else
; 	  {
	.dbline 1344
; 	     length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1345
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1346
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x11; // return code == OGP_PARAM_NOTFOUND
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,17
	std z+0,R24
	.dbline 1349
; 		  
; 		 // OID for which the value will be provided
; 		 MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; 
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
	.dbline 1350
; 		 MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; 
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
	.dbline 1351
;       }
	.dbline 1352
;    break;
	xjmp L53
L507:
	.dbline 1368
; //Ali-Add End
; 		 
; /*Ali-Rem Start
; 	case CANMSG_GET_SNMP_TRAP:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
; 		 frame_count = 0;  // reset count
; 		 // return code
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
; 		 break;
; Ali-Rem End */
; 
; //Ali-Add Start
; 	case CANMSG_GET_SNMP_TRAP:
;       message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1370
; 	   
; 	  if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04))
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
	breq X215
	xjmp L508
X215:
X147:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L508
X148:
	.dbline 1371
; 	  {
	.dbline 1372
; 	     if (create_message == YES)
	lds R24,_create_message
	cpi R24,1
	brne L514
X149:
	.dbline 1373
; 		 {
	.dbline 1374
; 	        MESSAGE_CREATOR_GET_SNMP_TRAP_02_04_RESPONSE();
	xcall _MESSAGE_CREATOR_GET_SNMP_TRAP_02_04_RESPONSE
	.dbline 1375
; 		    create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1376
; 	     }
L514:
	.dbline 1378
; 				 
; 	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,5
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,251  ; offset = 5
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1379
; 	     mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1381
; 			  
; 	     if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X216
	xjmp L53
X216:
X150:
	.dbline 1382
; 	        create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1383
; 	  }
	xjmp L53
L508:
	.dbline 1384
; 	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05))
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
	breq X217
	xjmp L518
X217:
X151:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L518
X152:
	.dbline 1385
; 	  {
	.dbline 1386
; 	     if (create_message == YES)
	lds R24,_create_message
	cpi R24,1
	brne L524
X153:
	.dbline 1387
; 		 {
	.dbline 1388
; 	        MESSAGE_CREATOR_GET_SNMP_TRAP_01_05_RESPONSE();
	xcall _MESSAGE_CREATOR_GET_SNMP_TRAP_01_05_RESPONSE
	.dbline 1389
; 		    create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1390
; 	     }
L524:
	.dbline 1392
; 				 
; 	     frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,5
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,251  ; offset = 5
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1393
; 	     mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1395
; 			  
; 	     if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X218
	xjmp L53
X218:
X154:
	.dbline 1396
; 	        create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1397
; 	  }
	xjmp L53
L518:
	.dbline 1399
; 	  else
; 	  {
	.dbline 1400
; 	     length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1401
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1402
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x11; // return code == OGP_PARAM_NOTFOUND
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,17
	std z+0,R24
	.dbline 1405
; 		  
; 		 // OID for which the value will be provided
; 		 MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; 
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
	.dbline 1406
; 		 MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; 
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
	.dbline 1407
;       }
	.dbline 1408
;    break;
	xjmp L53
L537:
	.dbline 1411
; //Ali-Add End
; 	case CANMSG_START_UPGRADE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1412
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1413
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1414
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
	.dbline 1415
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
	.dbline 1416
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
	.dbline 1417
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1418
; 		 upgrade_device = YES;
	sts _upgrade_device,R24
	.dbline 1419
; 		 break;
	xjmp L53
L52:
	.dbline 1474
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
	.dbline 1476
; 		//COM_ERROR_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1477
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1479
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
	.dbline 1480
; 		}
L53:
	.dbline -2
L51:
	.dbline 0 ; func end
	adiw R28,9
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
	.dbline 1515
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
	.dbline 1516
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1517
;  __flash char *p = "www.ward-beck.com";
	ldi R24,<L546
	ldi R25,>L546
	movw R10,R24
	.dbline 1519
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1521
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1522
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1523
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 1524
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L551
L550:
	.dbline 1526
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1527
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
	.dbline 1528
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1529
; 	   }
L551:
	.dbline 1526
	cp R22,R20
	cpc R23,R21
	brlt L550
X219:
	.dbline 1530
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1532
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1533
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
L545:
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
	.dbline 1542
;  
; }
; /***************************************************************************
; // Website 
; const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_TEXT_ENTRY, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_WEBSITE(void)
; {
	.dbline 1543
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1544
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1545
;  __flash char *p = "Website";
	ldi R24,<L558
	ldi R25,>L558
	movw R10,R24
	.dbline 1547
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1549
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1550
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1551
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 1552
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1553
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1554
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1555
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1556
;  *(Current_Message + 8) = string_length;
	sts _Current_Message+8,R20
	.dbline 1557
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 1558
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L569
L568:
	.dbline 1559
;  while (i < string_length){
	.dbline 1560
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
	.dbline 1561
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1562
; 	   }
L569:
	.dbline 1559
	cp R22,R20
	cpc R23,R21
	brlt L568
X220:
	.dbline 1563
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1564
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1565
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1566
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1568
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1569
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
	.dbline 1576
; }
; /*******************************************************************
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
; 	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
; */							   
; void MESSAGE_CREATOR_SUPPLIER_RESPONSE(void)
; {
	.dbline 1577
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1579
; #ifdef WARD_BECK 
;  __flash char *p = "Ward-Beck Systems";
	ldi R24,<L581
	ldi R25,>L581
	movw R10,R24
	.dbline 1585
; #endif
; #ifdef COBALT 
;  __flash char *p = "Cobalt Digital";
; #endif
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1587
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1588
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1589
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 1590
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L586
L585:
	.dbline 1592
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1593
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
	.dbline 1594
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1595
; 	   }
L586:
	.dbline 1592
	cp R22,R20
	cpc R23,R21
	brlt L585
X221:
	.dbline 1596
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1598
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1599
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
L580:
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
	.dbline 1604
;  
; }
; /*********************************************************************/
; void MESSAGE_CREATOR_SUPPLIER(void)
; {
	.dbline 1605
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1606
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1607
;  __flash char *p = "Supplier";
	ldi R24,<L593
	ldi R25,>L593
	movw R10,R24
	.dbline 1609
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1611
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1612
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1613
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 1614
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1615
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1616
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1617
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1618
;  *(Current_Message + 8) = string_length;
	sts _Current_Message+8,R20
	.dbline 1619
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 1620
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L604
L603:
	.dbline 1621
;  while (i < string_length){
	.dbline 1622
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
	.dbline 1623
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1624
; 	   }
L604:
	.dbline 1621
	cp R22,R20
	cpc R23,R21
	brlt L603
X222:
	.dbline 1625
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1626
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1627
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1628
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1630
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1631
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
	.dbline 1637
; }
; /**************************************************************************
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 8, chM, NO6, NO2, NO0, NO5, chC, chR, NULL};
; */
; void MESSAGE_CREATOR_PRODUCT_RESPONSE(void)
; {
	.dbline 1638
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1640
; #ifdef WARD_BECK
;  __flash char *p = "AV6202A";
	ldi R24,<L616
	ldi R25,>L616
	movw R10,R24
	.dbline 1646
; #endif
; #ifdef COBALT
;  __flash char *p = "9233";
; #endif
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1648
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1649
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1650
;  *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 1651
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L621
L620:
	.dbline 1653
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1654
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
	.dbline 1655
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1656
; 	   }
L621:
	.dbline 1653
	cp R22,R20
	cpc R23,R21
	brlt L620
X223:
	.dbline 1657
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1659
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1660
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
L615:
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
	.dbline 1669
;  
; }
; /*******************************************************************
; // Product ID 
; const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_PRODUCT(void)
; {
	.dbline 1670
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1671
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1672
;  __flash char *p = "Product";
	ldi R24,<L628
	ldi R25,>L628
	movw R10,R24
	.dbline 1674
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1676
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1677
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1678
;  *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 1679
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1680
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1681
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1682
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1683
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1684
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 1685
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L639
L638:
	.dbline 1686
;  while (i < string_length){
	.dbline 1687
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
	.dbline 1688
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1689
; 	   }
L639:
	.dbline 1686
	cp R22,R20
	cpc R23,R21
	brlt L638
X224:
	.dbline 1690
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1691
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1692
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1693
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1695
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1696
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
	.dbline 1702
; }
; /***********************************************************************
; char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
; */
; void MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE(void)
; {
	.dbline 1703
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1705
; //Ali-Rem __flash char *p = "1.00";
;  __flash char *p = "2.00"; //Ali-Add
	ldi R24,<L651
	ldi R25,>L651
	movw R10,R24
	.dbline 1707
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1709
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1710
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1711
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 1712
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L656
L655:
	.dbline 1714
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1715
;  	   if (i == 3)
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne L658
X225:
	.dbline 1716
; 	   	  *(Current_Message + 4 + i) = 0x30 + SOFTWARE_VERSION;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,48
	std z+0,R24
	xjmp L659
L658:
	.dbline 1718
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
L659:
	.dbline 1719
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1720
; 	   }
L656:
	.dbline 1714
	cp R22,R20
	cpc R23,R21
	brlt L655
X226:
	.dbline 1721
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1723
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1724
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
L650:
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
	.dbline 1734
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
	.dbline 1735
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1736
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1737
;  __flash char *p = "Software Rev";
	ldi R24,<L666
	ldi R25,>L666
	movw R10,R24
	.dbline 1739
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1741
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1742
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1743
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 1744
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1745
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1746
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1747
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1748
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1749
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 1750
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L677
L676:
	.dbline 1751
;  while (i < string_length){
	.dbline 1752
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
	.dbline 1753
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1754
; 	   }
L677:
	.dbline 1751
	cp R22,R20
	cpc R23,R21
	brlt L676
X227:
	.dbline 1755
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1756
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1757
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1758
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1760
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1761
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
L665:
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
	.dbline 1765
; }
; /***********************************************************************/
; void MESSAGE_CREATOR_NAME_RESPONSE(void)
; {
	.dbline 1766
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1767
;  __flash char *p = "Analog Video Distribution Amplifier";
	ldi R24,<L689
	ldi R25,>L689
	movw R10,R24
	.dbline 1769
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1771
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1772
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1773
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 1774
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L694
L693:
	.dbline 1776
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1777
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
	.dbline 1778
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1779
; 	   }
L694:
	.dbline 1776
	cp R22,R20
	cpc R23,R21
	brlt L693
X228:
	.dbline 1780
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1782
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1783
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
L688:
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
	.dbline 1792
;  
; }
; /****************************************************************
; // Product Name 
; const char ParameterName_Message[] = {0x00, 0x01, 0x06, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_NAME(void)
; {
	.dbline 1793
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1794
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1795
;  __flash char *p = "Name";
	ldi R24,<L701
	ldi R25,>L701
	movw R10,R24
	.dbline 1797
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1799
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1800
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1801
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 1802
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1803
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1804
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1805
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1806
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1807
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 1808
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L712
L711:
	.dbline 1809
;  while (i < string_length){
	.dbline 1810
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
	.dbline 1811
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1812
; 	   }
L712:
	.dbline 1809
	cp R22,R20
	cpc R23,R21
	brlt L711
X229:
	.dbline 1813
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1814
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1815
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1816
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1818
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1819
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
	.dbline 1823
; }
; /*******************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_24(void)
; {
	.dbline 1825
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+3,R1
	std y+2,R0
	.dbline 1825
	.dbline 1825
	clr R20
	clr R21
	.dbline 1826
;  char version_number = 0;
	clr R14
	.dbline 1827
;  __flash char *p = "Video Status";
	ldi R24,<L724
	ldi R25,>L724
	movw R10,R24
	.dbline 1833
;  
; // int string_length_entries[P21_ENTRIES];
; // int value[P21_ENTRIES];
; // __flash char *p_entries[P21_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R22,R16
	.dbline 1835
;  
;  p21_entries[0] = "No Video Detected";
	ldi R24,<L725
	ldi R25,>L725
	sts _p21_entries+1,R25
	sts _p21_entries,R24
	.dbline 1836
;  p21_value[0] = 0x0002;
	ldi R24,2
	ldi R25,0
	sts _p21_value+1,R25
	sts _p21_value,R24
	.dbline 1837
;  p21_string_length_entries[0] = cstrlen(p21_entries[0]);
	lds R16,_p21_entries
	lds R17,_p21_entries+1
	xcall _cstrlen
	sts _p21_string_length_entries+1,R17
	sts _p21_string_length_entries,R16
	.dbline 1839
;  
;  p21_entries[1] = "NTSC";
	ldi R24,<L727
	ldi R25,>L727
	sts _p21_entries+2+1,R25
	sts _p21_entries+2,R24
	.dbline 1840
;  p21_value[1] = 0x0100;
	ldi R24,256
	ldi R25,1
	sts _p21_value+2+1,R25
	sts _p21_value+2,R24
	.dbline 1841
;  p21_string_length_entries[1] = cstrlen(p21_entries[1]);
	lds R16,_p21_entries+2
	lds R17,_p21_entries+2+1
	xcall _cstrlen
	movw R12,R16
	sts _p21_string_length_entries+2+1,R13
	sts _p21_string_length_entries+2,R12
	.dbline 1843
;  
;  p21_entries[2] = "PAL";
	ldi R24,<L732
	ldi R25,>L732
	sts _p21_entries+4+1,R25
	sts _p21_entries+4,R24
	.dbline 1844
;  p21_value[2] = 0x0200;
	ldi R24,512
	ldi R25,2
	sts _p21_value+4+1,R25
	sts _p21_value+4,R24
	.dbline 1845
;  p21_string_length_entries[2] = cstrlen(p21_entries[2]);
	lds R16,_p21_entries+4
	lds R17,_p21_entries+4+1
	xcall _cstrlen
	movw R12,R16
	sts _p21_string_length_entries+4+1,R13
	sts _p21_string_length_entries+4,R12
	.dbline 1847
;  
;  p21_entries[3] = "480p";
	ldi R24,<L737
	ldi R25,>L737
	sts _p21_entries+6+1,R25
	sts _p21_entries+6,R24
	.dbline 1848
;  p21_value[3] = 0x0300;
	ldi R24,768
	ldi R25,3
	sts _p21_value+6+1,R25
	sts _p21_value+6,R24
	.dbline 1849
;  p21_string_length_entries[3] = cstrlen(p21_entries[3]);
	lds R16,_p21_entries+6
	lds R17,_p21_entries+6+1
	xcall _cstrlen
	movw R12,R16
	sts _p21_string_length_entries+6+1,R13
	sts _p21_string_length_entries+6,R12
	.dbline 1851
;   
;  p21_entries[4] = "576p";
	ldi R24,<L742
	ldi R25,>L742
	sts _p21_entries+8+1,R25
	sts _p21_entries+8,R24
	.dbline 1852
;  p21_value[4] = 0x0400;
	ldi R24,1024
	ldi R25,4
	sts _p21_value+8+1,R25
	sts _p21_value+8,R24
	.dbline 1853
;  p21_string_length_entries[4] = cstrlen(p21_entries[4]);
	lds R16,_p21_entries+8
	lds R17,_p21_entries+8+1
	xcall _cstrlen
	movw R12,R16
	sts _p21_string_length_entries+8+1,R13
	sts _p21_string_length_entries+8,R12
	.dbline 1855
;  
;  p21_entries[5] = "720p";
	ldi R24,<L747
	ldi R25,>L747
	sts _p21_entries+10+1,R25
	sts _p21_entries+10,R24
	.dbline 1856
;  p21_value[5] = 0x0500;
	ldi R24,1280
	ldi R25,5
	sts _p21_value+10+1,R25
	sts _p21_value+10,R24
	.dbline 1857
;  p21_string_length_entries[5] = cstrlen(p21_entries[5]);
	lds R16,_p21_entries+10
	lds R17,_p21_entries+10+1
	xcall _cstrlen
	movw R12,R16
	sts _p21_string_length_entries+10+1,R13
	sts _p21_string_length_entries+10,R12
	.dbline 1859
;  
;  p21_entries[6] = "1080i";
	ldi R24,<L752
	ldi R25,>L752
	sts _p21_entries+12+1,R25
	sts _p21_entries+12,R24
	.dbline 1860
;  p21_value[6] = 0x0600;
	ldi R24,1536
	ldi R25,6
	sts _p21_value+12+1,R25
	sts _p21_value+12,R24
	.dbline 1861
;  p21_string_length_entries[6] = cstrlen(p21_entries[6]);
	lds R16,_p21_entries+12
	lds R17,_p21_entries+12+1
	xcall _cstrlen
	movw R12,R16
	sts _p21_string_length_entries+12+1,R13
	sts _p21_string_length_entries+12,R12
	.dbline 1863
;  
;  p21_entries[7] = "1080p";
	ldi R24,<L757
	ldi R25,>L757
	sts _p21_entries+14+1,R25
	sts _p21_entries+14,R24
	.dbline 1864
;  p21_value[7] = 0x0700;
	ldi R24,1792
	ldi R25,7
	sts _p21_value+14+1,R25
	sts _p21_value+14,R24
	.dbline 1865
;  p21_string_length_entries[7] = cstrlen(p21_entries[7]);
	lds R16,_p21_entries+14
	lds R17,_p21_entries+14+1
	xcall _cstrlen
	movw R12,R16
	sts _p21_string_length_entries+14+1,R13
	sts _p21_string_length_entries+14,R12
	.dbline 1867
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1868
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 1869
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 1870
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1871
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1872
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1873
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1874
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1875
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 1876
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1877
;  i = 0;
	clr R0
	clr R1
	std y+3,R1
	std y+2,R0
	xjmp L771
L770:
	.dbline 1878
;  while (i < string_length_parameter){
	.dbline 1879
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
	.dbline 1880
; 	   i++;
	ldd R24,y+2
	ldd R25,y+3
	adiw R24,1
	std y+3,R25
	std y+2,R24
	.dbline 1881
; 	   }
L771:
	.dbline 1878
	ldd R0,y+2
	ldd R1,y+3
	cp R0,R22
	cpc R1,R23
	brlt L770
X230:
	.dbline 1882
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1883
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 1884
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1885
;  *(Current_Message + 11 + string_length_parameter + 3) = P21_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 1886
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R10,R24
	.dbline 1887
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1888
;  i = 0;
	clr R0
	clr R1
	std y+3,R1
	std y+2,R0
	.dbline 1889
;  Message_counter = 0;
	clr R3
	sts _Message_counter+1,R3
	sts _Message_counter,R2
	xjmp L782
L781:
	.dbline 1890
;  while (Message_counter < P21_ENTRIES){
	.dbline 1891
;  	  WDR();
	wdr
	.dbline 1892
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
	.dbline 1893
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
	.dbline 1894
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
	.dbline 1895
;  	  i = 0;
	clr R0
	clr R1
	std y+3,R1
	std y+2,R0
	xjmp L785
L784:
	.dbline 1896
; 	  while (i < p21_string_length_entries[Message_counter]){
	.dbline 1897
;  	   		WDR();
	wdr
	.dbline 1898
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
	.dbline 1899
; 	   		i++;
	ldd R24,y+2
	ldd R25,y+3
	adiw R24,1
	std y+3,R25
	std y+2,R24
	.dbline 1900
; 	   		}
L785:
	.dbline 1896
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
	brge X233
	xjmp L784
X233:
X231:
	.dbline 1901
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
	.dbline 1902
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1903
; 	  Message_counter++;
	lds R24,_Message_counter
	lds R25,_Message_counter+1
	adiw R24,1
	sts _Message_counter+1,R25
	sts _Message_counter,R24
	.dbline 1904
;  	  }
L782:
	.dbline 1890
	lds R24,_Message_counter
	lds R25,_Message_counter+1
	cpi R24,8
	ldi R30,0
	cpc R25,R30
	brge X234
	xjmp L781
X234:
X232:
	.dbline 1906
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1907
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1909
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1910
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
L723:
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
	.dbline 2151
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
	.dbline 2153
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 2153
	.dbline 2153
	.dbline 2154
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 2155
;  __flash char *p = "VANC Line Number";
	ldi R24,<L794
	ldi R25,>L794
	movw R14,R24
	.dbline 2162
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
	.dbline 2164
;  
;  lower = 0x0000;
	clr R12
	clr R13
	.dbline 2165
;  upper = 0x07FF;
	ldi R24,2047
	ldi R25,7
	movw R10,R24
	.dbline 2166
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 2168
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2169
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 2170
;  *(Current_Message + 2) = 0x0E;
	ldi R24,14
	sts _Current_Message+2,R24
	.dbline 2171
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 2172
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 2173
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 2174
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 2175
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 2176
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 2177
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 2178
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L805
L804:
	.dbline 2179
;  while (i < string_length_parameter){
	.dbline 2180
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
	.dbline 2181
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 2182
; 	   }
L805:
	.dbline 2179
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L804
X235:
	.dbline 2183
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2184
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 2185
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 2186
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
	.dbline 2187
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 2188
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
	.dbline 2189
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 2190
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
	.dbline 2191
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 2193
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 2195
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2196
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
L793:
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
	.dbline 2207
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
	.dbline 2208
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 2209
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 2210
;  __flash char *p = "Embedded Audio";
	ldi R24,<L830
	ldi R25,>L830
	movw R10,R24
	.dbline 2212
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 2214
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2215
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 2216
;  *(Current_Message + 2) = 0x0F;
	ldi R24,15
	sts _Current_Message+2,R24
	.dbline 2217
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 2218
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 2219
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 2220
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 2221
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 2222
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 2223
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L841
L840:
	.dbline 2224
;  while (i < string_length){
	.dbline 2225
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
	.dbline 2226
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 2227
; 	   }
L841:
	.dbline 2224
	cp R22,R20
	cpc R23,R21
	brlt L840
X236:
	.dbline 2228
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2229
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2230
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2231
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 2233
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2234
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
L829:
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
	.dbline 4360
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
	.dbline 4361
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4362
;  __flash char *p = "Card Info";
	ldi R24,<L853
	ldi R25,>L853
	movw R10,R24
	.dbline 4364
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4366
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4367
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 4368
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 4369
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L858
L857:
	.dbline 4370
;  while (i < string_length){
	.dbline 4371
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
	.dbline 4372
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4373
; 	   }
L858:
	.dbline 4370
	cp R22,R20
	cpc R23,R21
	brlt L857
X237:
	.dbline 4374
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4376
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4377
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
L852:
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
	.dbline 4382
;  
; }
; /******************************************************************************/						
; void MESSAGE_CREATOR_MENU_NAME2(void)
; {
	.dbline 4383
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4384
;  __flash char *p = "Input Signal";
	ldi R24,<L865
	ldi R25,>L865
	movw R10,R24
	.dbline 4386
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4388
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4389
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4390
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 4391
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L870
L869:
	.dbline 4393
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4394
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
	.dbline 4395
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4396
; 	   }
L870:
	.dbline 4393
	cp R22,R20
	cpc R23,R21
	brlt L869
X238:
	.dbline 4397
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4399
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4400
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
L864:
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
	.dbline 4406
;  
; }
; /******************************************************************************					
; const char MenuName1_Message[] = {0x00, 0x00, 0x02, 9, chM, che, cht, cha, chd, cha, cht, cha, NULL};*/ 
; void MESSAGE_CREATOR_MENU_NAME3(void)
; {
	.dbline 4407
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4408
;  __flash char *p = "Metadata";
	ldi R24,<L877
	ldi R25,>L877
	movw R10,R24
	.dbline 4410
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4412
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4413
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4414
;  *(Current_Message + 2) = 0x01;
	sts _Current_Message+2,R24
	.dbline 4415
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L882
L881:
	.dbline 4417
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4418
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
	.dbline 4419
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4420
; 	   }
L882:
	.dbline 4417
	cp R22,R20
	cpc R23,R21
	brlt L881
X239:
	.dbline 4421
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4423
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4424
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
L876:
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
	.dbline 4429
; }
; /******************************************************************************					
; const char MenuName1_Message[] = {0x00, 0x00, 0x02, 9, chM, che, cht, cha, chd, cha, cht, cha, NULL};*/ 
; void MESSAGE_CREATOR_MENU_NAME4(void)
; {
	.dbline 4430
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4431
;  __flash char *p = "Audio Processing";
	ldi R24,<L889
	ldi R25,>L889
	movw R10,R24
	.dbline 4433
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4435
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4436
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4437
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 4438
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L894
L893:
	.dbline 4440
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4441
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
	.dbline 4442
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4443
; 	   }
L894:
	.dbline 4440
	cp R22,R20
	cpc R23,R21
	brlt L893
X240:
	.dbline 4444
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4446
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4447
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
L888:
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
	.dbline 4452
; }
; 
; /******************************************************************************/
; void MESSAGE_CREATOR_MENU_SET1(void)
; {
	.dbline 4453
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4454
;  __flash char *p = "Status";
	ldi R24,<L901
	ldi R25,>L901
	movw R10,R24
	.dbline 4456
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4458
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4459
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 4460
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 4461
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L906
L905:
	.dbline 4462
;  while (i < string_length){
	.dbline 4463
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
	.dbline 4464
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4465
; 	   }
L906:
	.dbline 4462
	cp R22,R20
	cpc R23,R21
	brlt L905
X241:
	.dbline 4466
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4468
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4469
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
L900:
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
	.dbline 4474
; }
; /******************************************************************************
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};*/
; void MESSAGE_CREATOR_MENU_SET2(void)
; {
	.dbline 4475
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4476
;  __flash char *p = "Control";
	ldi R24,<L913
	ldi R25,>L913
	movw R10,R24
	.dbline 4478
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4480
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4481
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4482
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 4483
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L918
L917:
	.dbline 4485
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4486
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
	.dbline 4487
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4488
; 	   }
L918:
	.dbline 4485
	cp R22,R20
	cpc R23,R21
	brlt L917
X242:
	.dbline 4489
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4491
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4492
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
L912:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_GET_SNMP_BASE_RESPONSE _MESSAGE_CREATOR_GET_SNMP_BASE_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_GET_SNMP_BASE_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4721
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
; //Ali-Add Start
; void MESSAGE_CREATOR_GET_SNMP_BASE_RESPONSE(void)
; {
	.dbline 4722
;    int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4724
; #ifdef WARD_BECK
;    __flash char *p = "25030.1.1.6";
	ldi R24,<L925
	ldi R25,>L925
	movw R10,R24
	.dbline 4727
; #endif
; 
;    string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4729
;  
;    *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4730
;    *(Current_Message + 1) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+1,R24
	xjmp L928
L927:
	.dbline 4732
;    while (i < string_length)
;    {
	.dbline 4733
;       *(Current_Message + 2 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+2
	ldi R25,>_Current_Message+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4734
; 	  i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4735
;    }
L928:
	.dbline 4731
	cp R22,R20
	cpc R23,R21
	brlt L927
X243:
	.dbline 4736
;    *(Current_Message + 2 + string_length) = NULL;
	ldi R24,<_Current_Message+2
	ldi R25,>_Current_Message+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4738
;  
;    Current_Message_Parameter.length = *(Current_Message + 1) + 2;
	lds R24,_Current_Message+1
	clr R25
	adiw R24,2
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4739
;    Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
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
L924:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_GET_SNMP_OID_02_04_RESPONSE _MESSAGE_CREATOR_GET_SNMP_OID_02_04_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_GET_SNMP_OID_02_04_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4743
; }
; 
; void MESSAGE_CREATOR_GET_SNMP_OID_02_04_RESPONSE(void)
; {
	.dbline 4744
;    int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4745
;    __flash char *p = "1.3.1.1";
	ldi R24,<L935
	ldi R25,>L935
	movw R10,R24
	.dbline 4747
;  
;    string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4749
;  
;    *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4750
;    *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4751
;    *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 4752
;    *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L940
L939:
	.dbline 4754
;    while (i < string_length)
;    {
	.dbline 4755
;       *(Current_Message + 4 + i) = *(p+i);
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
	.dbline 4756
; 	  i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4757
;    }
L940:
	.dbline 4753
	cp R22,R20
	cpc R23,R21
	brlt L939
X244:
	.dbline 4758
;    *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4760
;  
;    Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4761
;    Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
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
L934:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_GET_SNMP_TRAP_02_04_RESPONSE _MESSAGE_CREATOR_GET_SNMP_TRAP_02_04_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_GET_SNMP_TRAP_02_04_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4765
; }
; 
; void MESSAGE_CREATOR_GET_SNMP_TRAP_02_04_RESPONSE(void)
; {
	.dbline 4766
;    int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4767
;    __flash char *p = "0.3";
	ldi R24,<L947
	ldi R25,>L947
	movw R10,R24
	.dbline 4769
;  
;    string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4771
;  
;    *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4772
;    *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4773
;    *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 4774
;    *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L952
L951:
	.dbline 4776
;    while (i < string_length)
;    {
	.dbline 4777
;       *(Current_Message + 4 + i) = *(p+i);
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
	.dbline 4778
; 	  i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4779
;    }
L952:
	.dbline 4775
	cp R22,R20
	cpc R23,R21
	brlt L951
X245:
	.dbline 4780
;    *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4782
;  
;    Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4783
;    Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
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
L946:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_GET_SNMP_OID_01_06_RESPONSE _MESSAGE_CREATOR_GET_SNMP_OID_01_06_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_GET_SNMP_OID_01_06_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4787
; }
; 
; void MESSAGE_CREATOR_GET_SNMP_OID_01_06_RESPONSE(void)
; {
	.dbline 4788
;    int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4789
;    __flash char *p = "1.2.1.7";
	ldi R24,<L959
	ldi R25,>L959
	movw R10,R24
	.dbline 4791
;  
;    string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4793
;  
;    *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4794
;    *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4795
;    *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 4796
;    *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L964
L963:
	.dbline 4798
;    while (i < string_length)
;    {
	.dbline 4799
;       *(Current_Message + 4 + i) = *(p+i);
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
	.dbline 4800
; 	  i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4801
;    }
L964:
	.dbline 4797
	cp R22,R20
	cpc R23,R21
	brlt L963
X246:
	.dbline 4802
;    *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4804
;  
;    Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4805
;    Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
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
L958:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_GET_SNMP_OID_01_04_RESPONSE _MESSAGE_CREATOR_GET_SNMP_OID_01_04_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_GET_SNMP_OID_01_04_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4809
; }
; 
; void MESSAGE_CREATOR_GET_SNMP_OID_01_04_RESPONSE(void)
; {
	.dbline 4810
;    int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4811
;    __flash char *p = "1.2.1.8";
	ldi R24,<L971
	ldi R25,>L971
	movw R10,R24
	.dbline 4813
;  
;    string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4815
;  
;    *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4816
;    *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4817
;    *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 4818
;    *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L976
L975:
	.dbline 4820
;    while (i < string_length)
;    {
	.dbline 4821
;       *(Current_Message + 4 + i) = *(p+i);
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
	.dbline 4822
; 	  i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4823
;    }
L976:
	.dbline 4819
	cp R22,R20
	cpc R23,R21
	brlt L975
X247:
	.dbline 4824
;    *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4826
;  
;    Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4827
;    Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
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
L970:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_GET_SNMP_OID_01_02_RESPONSE _MESSAGE_CREATOR_GET_SNMP_OID_01_02_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_GET_SNMP_OID_01_02_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4831
; }
; 
; void MESSAGE_CREATOR_GET_SNMP_OID_01_02_RESPONSE(void)
; {
	.dbline 4832
;    int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4833
;    __flash char *p = "1.2.1.2";
	ldi R24,<L983
	ldi R25,>L983
	movw R10,R24
	.dbline 4835
;  
;    string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4837
;  
;    *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4838
;    *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4839
;    *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 4840
;    *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L988
L987:
	.dbline 4842
;    while (i < string_length)
;    {
	.dbline 4843
;       *(Current_Message + 4 + i) = *(p+i);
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
	.dbline 4844
; 	  i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4845
;    }
L988:
	.dbline 4841
	cp R22,R20
	cpc R23,R21
	brlt L987
X248:
	.dbline 4846
;    *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4848
;  
;    Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4849
;    Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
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
L982:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_GET_SNMP_OID_01_05_RESPONSE _MESSAGE_CREATOR_GET_SNMP_OID_01_05_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_GET_SNMP_OID_01_05_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4853
; }
; 
; void MESSAGE_CREATOR_GET_SNMP_OID_01_05_RESPONSE(void)
; {
	.dbline 4854
;    int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4855
;    __flash char *p = "1.2.1.3";
	ldi R24,<L995
	ldi R25,>L995
	movw R10,R24
	.dbline 4857
;  
;    string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4859
;  
;    *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4860
;    *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4861
;    *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 4862
;    *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1000
L999:
	.dbline 4864
;    while (i < string_length)
;    {
	.dbline 4865
;       *(Current_Message + 4 + i) = *(p+i);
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
	.dbline 4866
; 	  i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4867
;    }
L1000:
	.dbline 4863
	cp R22,R20
	cpc R23,R21
	brlt L999
X249:
	.dbline 4868
;    *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4870
;  
;    Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4871
;    Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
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
L994:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_GET_SNMP_OID_01_0B_RESPONSE _MESSAGE_CREATOR_GET_SNMP_OID_01_0B_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_GET_SNMP_OID_01_0B_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4875
; }
; 
; void MESSAGE_CREATOR_GET_SNMP_OID_01_0B_RESPONSE(void)
; {
	.dbline 4876
;    int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4877
;    __flash char *p = "1.2.1.4";
	ldi R24,<L1007
	ldi R25,>L1007
	movw R10,R24
	.dbline 4879
;  
;    string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4881
;  
;    *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4882
;    *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4883
;    *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 4884
;    *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1012
L1011:
	.dbline 4886
;    while (i < string_length)
;    {
	.dbline 4887
;       *(Current_Message + 4 + i) = *(p+i);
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
	.dbline 4888
; 	  i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4889
;    }
L1012:
	.dbline 4885
	cp R22,R20
	cpc R23,R21
	brlt L1011
X250:
	.dbline 4890
;    *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4892
;  
;    Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4893
;    Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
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
L1006:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_GET_SNMP_TRAP_01_05_RESPONSE _MESSAGE_CREATOR_GET_SNMP_TRAP_01_05_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_GET_SNMP_TRAP_01_05_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4897
; }
; 
; void MESSAGE_CREATOR_GET_SNMP_TRAP_01_05_RESPONSE(void)
; {
	.dbline 4898
;    int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4899
;    __flash char *p = "0.1";
	ldi R24,<L1019
	ldi R25,>L1019
	movw R10,R24
	.dbline 4901
;  
;    string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 4903
;  
;    *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4904
;    *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4905
;    *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 4906
;    *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1024
L1023:
	.dbline 4908
;    while (i < string_length)
;    {
	.dbline 4909
;       *(Current_Message + 4 + i) = *(p+i);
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
	.dbline 4910
; 	  i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4911
;    }
L1024:
	.dbline 4907
	cp R22,R20
	cpc R23,R21
	brlt L1023
X251:
	.dbline 4912
;    *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4914
;  
;    Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4915
;    Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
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
L1018:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ali\Projects\AV6202\v200\Dashboard.c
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
L1019:
	.byte 48,46,49,0
L1007:
	.byte 49,46,50,46,49,46,52,0
L995:
	.byte 49,46,50,46,49,46,51,0
L983:
	.byte 49,46,50,46,49,46,50,0
L971:
	.byte 49,46,50,46,49,46,56,0
L959:
	.byte 49,46,50,46,49,46,55,0
L947:
	.byte 48,46,51,0
L935:
	.byte 49,46,51,46,49,46,49,0
L925:
	.byte 50,53,48,51,48,46,49,46,49,46,54,0
L913:
	.byte 'C,'o,'n,'t,'r,'o,'l,0
L901:
	.byte 'S,'t,'a,'t,'u,'s,0
L889:
	.byte 'A,'u,'d,'i,'o,32,'P,'r,'o,'c,'e,'s,'s,'i,'n,'g
	.byte 0
L877:
	.byte 'M,'e,'t,'a,'d,'a,'t,'a,0
L865:
	.byte 'I,'n,'p,'u,'t,32,'S,'i,'g,'n,'a,'l,0
L853:
	.byte 'C,'a,'r,'d,32,'I,'n,'f,'o,0
L830:
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'u,'d,'i,'o,0
L794:
	.byte 'V,'A,'N,'C,32,'L,'i,'n,'e,32,'N,'u,'m,'b,'e,'r
	.byte 0
L757:
	.byte 49,48,56,48,'p,0
L752:
	.byte 49,48,56,48,'i,0
L747:
	.byte 55,50,48,'p,0
L742:
	.byte 53,55,54,'p,0
L737:
	.byte 52,56,48,'p,0
L732:
	.byte 'P,'A,'L,0
L727:
	.byte 'N,'T,'S,'C,0
L725:
	.byte 'N,'o,32,'V,'i,'d,'e,'o,32,'D,'e,'t,'e,'c,'t,'e
	.byte 'd,0
L724:
	.byte 'V,'i,'d,'e,'o,32,'S,'t,'a,'t,'u,'s,0
L701:
	.byte 'N,'a,'m,'e,0
L689:
	.byte 'A,'n,'a,'l,'o,'g,32,'V,'i,'d,'e,'o,32,'D,'i,'s
	.byte 't,'r,'i,'b,'u,'t,'i,'o,'n,32,'A,'m,'p,'l,'i,'f
	.byte 'i,'e,'r,0
L666:
	.byte 'S,'o,'f,'t,'w,'a,'r,'e,32,'R,'e,'v,0
L651:
	.byte 50,46,48,48,0
L628:
	.byte 'P,'r,'o,'d,'u,'c,'t,0
L616:
	.byte 'A,'V,54,50,48,50,'A,0
L593:
	.byte 'S,'u,'p,'p,'l,'i,'e,'r,0
L581:
	.byte 'W,'a,'r,'d,45,'B,'e,'c,'k,32,'S,'y,'s,'t,'e,'m
	.byte 's,0
L558:
	.byte 'W,'e,'b,'s,'i,'t,'e,0
L546:
	.byte 'w,'w,'w,46,'w,'a,'r,'d,45,'b,'e,'c,'k,46,'c,'o
	.byte 'm,0
; }
; 
; //Ali-Add End
; 
; 							
