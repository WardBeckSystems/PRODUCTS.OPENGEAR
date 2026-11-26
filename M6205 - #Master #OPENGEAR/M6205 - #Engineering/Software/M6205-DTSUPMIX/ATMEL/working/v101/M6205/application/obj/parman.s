	.module parman.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
_params:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
	.dbstruct 0 20 sParamType
	.dbfield 0 writeDesc pfc
	.dbfield 2 readValue pfc
	.dbfield 4 writeValue pfc
	.dbfield 6 readElement pfc
	.dbfield 8 writeElement pfc
	.dbfield 10 adjustValue pfV
	.dbfield 12 setDefault pfV
	.dbfield 14 toString pfpc
	.dbfield 16 getSize pfc
	.dbfield 18 type I
	.dbend
	.dbstruct 0 14 sParam
	.dbfield 0 name pkc
	.dbfield 2 oid i
	.dbfield 4 tag i
	.dbfield 6 access pfc
	.dbfield 8 precision c
	.dbfield 9 widget c
	.dbfield 10 impl pkS[sParamType]
	.dbfield 12 data pkV
	.dbend
	.dbsym s params _params pkpkS[sParam]
_numParams:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
	.dbsym s numParams _numParams I
_editPermission:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
	.dbsym s editPermission _editPermission c
_numListeners:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
	.dbsym s numListeners _numListeners c
_tagChanged:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
	.dbsym s tagChanged _tagChanged c
_ticksSinceChange:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
	.dbsym s ticksSinceChange _ticksSinceChange c
_savingNow:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
	.dbsym s savingNow _savingNow c
_currBank:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
	.dbsym s currBank _currBank c
_saveBank:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
	.dbsym s saveBank _saveBank c
_bankSeq:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
	.dbsym s bankSeq _bankSeq i
_saveIndex:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
	.dbsym s saveIndex _saveIndex i
_saveOffset:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
	.dbsym s saveOffset _saveOffset i
_saveCrc:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
	.dbsym s saveCrc _saveCrc i
_isEditPermitted:
	.blkw 1
	.area idata
	.word PL_checkPermission
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
	.dbsym s isEditPermitted _isEditPermitted pfc
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
	.dbfunc e initParamManager _initParamManager fV
;          count -> R10,R11
;         parray -> R12,R13
	.even
_initParamManager::
	xcall push_xgset003C
	movw R10,R18
	movw R12,R16
	.dbline -1
	.dbline 129
; // Filename: parman.c
; // Project: OGP-SDK-AVR openGear AVR Software Development Kit for the ZTC-8399
; //                                                                          
; // Copyright (c) 2009 Ross Video Limited. www.rossvideo.com                 
; //                                                                          
; // This file is distributed under the terms of the License Agreement made   
; // between Ross Video Limited and you, as licensee, (the "License"). Use of 
; // this file by you constitutes your agreement to be bound by the License.  
; // If you do not intend to be bound by the License, then you must immediately
; // cease to use this file and delete all copies of it from your system and/or
; // equipment. In the event of any conflict or inconsistency between the      
; // License and the statements made herein, the provisions of the License shall
; // govern.                                                                  
; //                                                                          
; // This file is owned and controlled by and the property of Ross Video Ltd. 
; // and may be reproduced by you solely for design, simulation, implementation
; // and creation of design files limited to openGear devices or technologies. 
; // Any unauthorized use, including use with non-openGear devices or          
; // technologies is expressly prohibited and immediately terminates your     
; // license. You are prohibited from reverse engineering this file and from  
; // modifying it in any way without the express prior written consent of     
; // Ross Video Ltd, which may be withheld for any reason. Any reproduction by
; // you of this file must acknowledge in writing that it is the property of  
; // Ross Video Ltd and used under license.                                   
; //                                                                          
; // This file is provided without any express or implied warranties, including,
; // but not limited to, the implied warranties of merchantability and fitness
; // for a particular purpose. It is not intended for use in life support     
; // appliances, devices, or systems. Use in such applications is expressly   
; // prohibited.                                                              
; //                                                                          
; // Ross Video Inc. makes no guarantee or representations regarding the use  
; // of, or the results of the use of, the software and documentation in terms 
; // of correctness, accuracy, reliability, currency, or otherwise; and you   
; // rely on the software, documentation and results solely at your own risk. 
; //                                                                          
; // "openGear" is a trade-mark of Ross Video Limited.  All rights reserved. 
; //                                                                          
; // $Revision: 1.1 $ $Date: 2009/05/08 16:00:53 $                            
; //                                                                          
; // Description:
; //      Parameter database manager - controls access to all parameters.
; 
; 
; // system includes
; #include <stdlib.h>
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/binio.h"
; #include "common/ogp.h"
; #include "common/crc16.h"
; #include "common/eeprom.h"
; #include "common/errlog.h"
; 
; #include "params/oids.h"
; #include "params/paramdef.h"
; #include "framework/parman.h"
; 
; // the array of params to be managed
; static Param * const *params = NULL;
; // the number of params to be managed
; static int numParams  = 0;
; // keep track of the edit permission for this card
; static uint8 editPermission = EDIT_UNLOCKED;
; 
; // listeners to be notified when something changes
; #define MAX_LISTENERS 4
; static ParamListener listeners[MAX_LISTENERS];
; static uint8 numListeners = 0;
; 
; static ParamListener broadcastHandler;
; 
; // eeprom partitioning (leave 16 bytes at end for process control)
; #define EE_BASE_ADDRESS      0   // base address for eeprom storage
; #define EE_BANK_COUNT        4   // divide it into 4 banks
; #define EE_BANK_SIZE      1020   // of 1020 bytes each
; #define EE_INVALID_BANK   0xFF   // invalid bank number
; 
; // format of eeprom bank header
; #define EE_SEQ_OFFSET        0   // where to write the bank sequence number
; #define EE_LEN_OFFSET        2   // where to write the bank length
; #define EE_CRC_OFFSET        4   // where to write the bank CRC
; #define EE_HEADER_SIZE       6   // with a 6 byte header
; 
; // data starts immediately after the header
; #define EE_DATA_OFFSET       6   // where to start writing data
; #define EE_DATA_LENGTH  (EE_BANK_SIZE - EE_DATA_OFFSET)  // max data length
; 
; // format of parameter record holding tag, length and value
; #define EE_TAG_OFFSET        0   // unique storage tag
; #define EE_SIZE_OFFSET       2   // length of value field
; #define EE_VALUE_OFFSET      3   // binary parameter value
; 
; #define XBUFF_SIZE          32   // size of transfer buffer
; #define MAX_SAVE_SIZE      256   // size of save buffer
; 
; #define MAX_TICKS_FOR_SAVE 100   // 10 seconds after last change
; 
; static boolean tagChanged = FALSE;    // has anything been changed
; static uint8   ticksSinceChange = 0;  // how many ticks since last change
; static boolean savingNow  = FALSE;    // are we currently saving?
; static uint8   currBank   = 0;        // what is the current bank
; static uint8   saveBank   = 0;        // what bank are we saving to?
; static uint16  bankSeq    = 0;        // sequence number of eeprom bank
; static uint16  saveIndex  = 0;        // what param to save next
; static uint16  saveOffset = 0;        // where to write the next param
; static uint16  saveCrc    = 0;        // crc for data written to eeprom
; 
; // buffer to be used for asynchronous write
; static char saveBuffer[MAX_SAVE_SIZE];
; 
; // notify persistent storage that the specified tag may have changed
; static void recordTagChange(uint16 tag);
; 
; /** load parameters from eeprom */
; static void loadParams(void);
; 
; /** default permission checker */
; static boolean checkPermission(ObjectID oid, uint8 source);
; 
; /** user-defined function to check edit permission */
; static PermissionChecker isEditPermitted = checkPermission;
; 
; /**
;  *  initialize the parameter manager by providing an array of Params
;  */
; void initParamManager(Param * const *parray, int count)
; {
	.dbline 130
;    params = parray;
	sts _params+1,R13
	sts _params,R12
	.dbline 131
;    numParams = count;
	sts _numParams+1,R11
	sts _numParams,R10
	.dbline 133
; 
;    defaultParams();
	xcall _defaultParams
	.dbline 136
; //Ali-Rem   loadParams();
;    // clear the change flag since there is nothing to save  
;    tagChanged = FALSE;
	clr R2
	sts _tagChanged,R2
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgset003C
	.dbsym r count 10 I
	.dbsym r parray 12 pkpkS[sParam]
	.dbend
	.dbfunc e swapParams _swapParams fV
;          count -> R18,R19
;         parray -> R16,R17
	.even
_swapParams::
	.dbline -1
	.dbline 143
; }
; 
; /**
;  *  debug function to set the Param table on the fly without initializing
;  */
; void swapParams(Param * const *parray, int count)
; {
	.dbline 144
;    params = parray;
	sts _params+1,R17
	sts _params,R16
	.dbline 145
;    numParams = count;
	sts _numParams+1,R19
	sts _numParams,R18
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbsym r count 18 I
	.dbsym r parray 16 pkpkS[sParam]
	.dbend
	.dbfunc e setEditPermission _setEditPermission fV
;            val -> R16,R17
	.even
_setEditPermission::
	.dbline -1
	.dbline 152
; }
; 
; /**
;  *  set the edit permission for the card
;  */
; void setEditPermission(int val)
; {
	.dbline 153
;    if (val >= 0 && val < EDIT_MAX)
	cpi R16,0
	ldi R30,0
	cpc R17,R30
	brlt L4
X0:
	cpi R16,4
	ldi R30,0
	cpc R17,R30
	brge L4
X1:
	.dbline 154
;       editPermission = val;
	sts _editPermission,R16
L4:
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbsym r val 16 I
	.dbend
	.dbfunc e getEditPermission _getEditPermission fI
	.even
_getEditPermission::
	.dbline -1
	.dbline 161
; }
; 
; /**
;  *  return the edit permission for the card
;  */
; int getEditPermission(void)
; {
	.dbline 162
;    return editPermission;
	lds R16,_editPermission
	clr R17
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s checkPermission _checkPermission fc
;     permission -> R10
;         source -> R22
;            oid -> R20,R21
	.even
_checkPermission:
	xcall push_xgsetF00C
	mov R22,R18
	movw R20,R16
	.dbline -1
	.dbline 171
; }
; 
; /** 
;  *  default function to check edit permission
;  *  By default, parameters are editable if the card is not locked,
;  *  and the card-lock parameter is always editable.
;  */
; static boolean checkPermission(ObjectID oid, uint8 source)
; {
	.dbline 172
;    uint8 permission = getEditPermission();
	xcall _getEditPermission
	mov R10,R16
	.dbline 174
;    
;    switch (permission)
	clr R11
	tst R10
	brne X2
	tst R11
	breq L21
X2:
	movw R24,R10
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	breq L14
X3:
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	breq L17
X4:
	cpi R24,3
	ldi R30,0
	cpc R25,R30
	breq L11
X5:
	xjmp L8
L11:
	.dbline 177
;    {
;       case EDIT_LOCAL_ONLY:
;          return (source == PARAMSRC_LOCAL);
	cpi R22,2
	brne L12
X6:
	ldi R24,1
	ldi R25,0
	movw R10,R24
	xjmp L13
L12:
	clr R10
	clr R11
L13:
	mov R16,R10
	xjmp L7
L14:
	.dbline 179
;       case EDIT_LOCKED:
;          return (oid == OID_EDIT_PERMISSION);
	cpi R20,1
	ldi R30,6
	cpc R21,R30
	brne L15
X7:
	ldi R24,1
	ldi R25,0
	movw R10,R24
	xjmp L16
L15:
	clr R10
	clr R11
L16:
	mov R16,R10
	xjmp L7
L17:
	.dbline 181
;       case EDIT_REMOTE_LOCK:
;          return (source == PARAMSRC_LOCAL) || (oid == OID_EDIT_PERMISSION);
	cpi R22,2
	breq L20
X8:
	cpi R20,1
	ldi R30,6
	cpc R21,R30
	brne L18
X9:
L20:
	ldi R20,1
	ldi R21,0
	xjmp L19
L18:
	clr R20
	clr R21
L19:
	mov R16,R20
	xjmp L7
L21:
L8:
	.dbline 184
;       case EDIT_UNLOCKED:
;       default:
;          return TRUE;
	ldi R16,1
	.dbline -2
L7:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r permission 10 c
	.dbsym r source 22 c
	.dbsym r oid 20 i
	.dbend
	.dbfunc e setPermissionChecker _setPermissionChecker fV
;             pc -> R16,R17
	.even
_setPermissionChecker::
	.dbline -1
	.dbline 192
;    }
; }
; 
; /**
;  *  install an application-specific function to check edit permission
;  */
; void setPermissionChecker(PermissionChecker pc)
; {
	.dbline 193
;    if (pc != NULL)
	cpi R16,0
	cpc R16,R17
	breq L23
X10:
	.dbline 194
;       isEditPermitted = pc;
	sts _isEditPermitted+1,R17
	sts _isEditPermitted,R16
	xjmp L24
L23:
	.dbline 196
;    else
;       isEditPermitted = checkPermission;
	ldi R24,<PL_checkPermission
	ldi R25,>PL_checkPermission
	sts _isEditPermitted+1,R25
	sts _isEditPermitted,R24
L24:
	.dbline -2
L22:
	.dbline 0 ; func end
	ret
	.dbsym r pc 16 pfc
	.dbend
	.dbfunc e isParamEditable _isParamEditable fc
;          param -> R20,R21
	.even
_isParamEditable::
	xcall push_xgset300C
	movw R20,R16
	.dbline -1
	.dbline 203
; }
; 
; /**
;  *  return TRUE if the given param is currently editable by PARAMSRC_LOCAL
;  */
; boolean isParamEditable(Param* param)
; {
	.dbline 204
;    if (param != NULL && param->access != NULL && 
	cpi R20,0
	cpc R20,R21
	breq L26
X11:
	movw R30,R20
	adiw R30,6
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X12
	tst R3
	breq L26
X12:
	movw R30,R2
	xcall xicallx
	cpi R16,1
	brne L26
X13:
	.dbline 206
;        param->access() == ACCESS_CTRL_READWRITE)
;    {
	.dbline 207
;       return isEditPermitted(param->oid, PARAMSRC_LOCAL);
	ldi R18,2
	movw R30,R20
	adiw R30,2
	elpm R16,Z+
	elpm R17,Z
	lds R30,_isEditPermitted
	lds R31,_isEditPermitted+1
	xcall xicallx
	mov R10,R16
	xjmp L25
L26:
	.dbline 209
;    }
;    return FALSE; 
	clr R16
	.dbline -2
L25:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc e isSavePending _isSavePending fc
	.even
_isSavePending::
	.dbline -1
	.dbline 216
; }
; 
; /**
;  *  return TRUE if there is still data to be saved
;  */
; boolean isSavePending(void)
; {
	.dbline 217
;    return (tagChanged || savingNow);
	lds R2,_tagChanged
	tst R2
	brne L31
X14:
	lds R2,_savingNow
	tst R2
	breq L29
X15:
L31:
	ldi R16,1
	ldi R17,0
	xjmp L30
L29:
	clr R16
	clr R17
L30:
	.dbline -2
L28:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getEEbank _getEEbank fI
	.even
_getEEbank::
	.dbline -1
	.dbline 224
; }
; 
; /**
;  *  return the EE bank sequence number (for debug param)
;  */
; int getEEbank(void)
; {
	.dbline 225
;    return bankSeq;
	lds R16,_bankSeq
	lds R17,_bankSeq+1
	.dbline -2
L32:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e defaultParams _defaultParams fV
;             ix -> R20,R21
	.even
_defaultParams::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 232
; }
; 
; /**
;  *  set all params to their default value
;  */
; void defaultParams(void)
; {
	.dbline 234
;    int ix;
;    for (ix = 0; ix < numParams; ix++)
	clr R20
	clr R21
	xjmp L37
L34:
	.dbline 235
;       setParamToDefault(params[ix]);
	lds R2,_params
	lds R3,_params+1
	movw R30,R20
	lsl R30
	rol R31
	add R30,R2
	adc R31,R3
	elpm R16,Z+
	elpm R17,Z
	xcall _setParamToDefault
L35:
	.dbline 234
	subi R20,255  ; offset = 1
	sbci R21,255
L37:
	.dbline 234
	lds R2,_numParams
	lds R3,_numParams+1
	cp R20,R2
	cpc R21,R3
	brlt L34
X16:
	.dbline -2
L33:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r ix 20 I
	.dbend
	.dbfunc e defaultParamValue _defaultParamValue fV
;          param -> R10,R11
;            oid -> R10,R11
	.even
_defaultParamValue::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 242
; }
; 
; /**
;  *  set the specified param to its default value and report the change
;  */
; void defaultParamValue(ObjectID oid)
; {
	.dbline 243
;    Param *param = getParamByOid(oid);
	movw R16,R10
	xcall _getParamByOid
	movw R10,R16
	.dbline 244
;    if (param != NULL)
	cpi R16,0
	cpc R16,R17
	breq L39
X17:
	.dbline 245
;    {
	.dbline 246
;       setParamToDefault(param);
	xcall _setParamToDefault
	.dbline 247
;       reportParamChange(param, PARAMSRC_REPORT);
	ldi R18,1
	movw R16,R10
	xcall _reportParamChange
	.dbline 248
;    }
L39:
	.dbline -2
L38:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r param 10 pkS[sParam]
	.dbsym r oid 10 i
	.dbend
	.dbfunc e getNumParams _getNumParams fI
	.even
_getNumParams::
	.dbline -1
	.dbline 255
; }
; 
; /**
;  *  return the number of params in the database
;  */
; int getNumParams(void)
; {
	.dbline 256
;    return numParams;
	lds R16,_numParams
	lds R17,_numParams+1
	.dbline -2
L41:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getParams _getParams fpkpkS[sParam]
	.even
_getParams::
	.dbline -1
	.dbline 264
; }
; 
; /**
;  *  return a pointer to the set of managed parameters
;  *  This function severely breaks encapsulation.  Remove if possible.
;  */
; Param * const *getParams(void)
; {
	.dbline 265
;    return params;
	lds R16,_params
	lds R17,_params+1
	.dbline -2
L42:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getParamByIndex _getParamByIndex fpkS[sParam]
;             ix -> R16,R17
	.even
_getParamByIndex::
	.dbline -1
	.dbline 272
; }
; 
; /**
;  *  return a pointer to the param with the specified oid
;  */
; Param* getParamByIndex(uint16 ix)
; {
	.dbline 273
;    if (ix < numParams)
	lds R2,_numParams
	lds R3,_numParams+1
	cp R16,R2
	cpc R17,R3
	brsh L44
X18:
	.dbline 274
;       return params[ix];
	lds R2,_params
	lds R3,_params+1
	movw R30,R16
	lsl R30
	rol R31
	add R30,R2
	adc R31,R3
	elpm R16,Z+
	elpm R17,Z
	xjmp L43
L44:
	.dbline 276
;    else
;       return NULL;
	clr R16
	clr R17
	.dbline -2
L43:
	.dbline 0 ; func end
	ret
	.dbsym r ix 16 i
	.dbend
	.dbfunc e getParamByOid _getParamByOid fpkS[sParam]
;             ix -> R20,R21
;            oid -> R16,R17
	.even
_getParamByOid::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 283
; }
; 
; /**
;  *  return a pointer to the param with the specified oid
;  */
; Param* getParamByOid(uint16 oid)
; {
	.dbline 285
;    int ix;
;    for (ix = 0; ix < numParams; ix++)
	clr R20
	clr R21
	xjmp L50
L47:
	.dbline 286
;    {
	.dbline 287
;       if (params[ix]->oid == oid)
	lds R2,_params
	lds R3,_params+1
	movw R30,R20
	lsl R30
	rol R31
	add R30,R2
	adc R31,R3
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	adiw R30,2
	elpm R2,Z+
	elpm R3,Z
	cp R2,R16
	cpc R3,R17
	brne L51
X19:
	.dbline 288
;          return params[ix];
	lds R2,_params
	lds R3,_params+1
	movw R30,R20
	lsl R30
	rol R31
	add R30,R2
	adc R31,R3
	elpm R16,Z+
	elpm R17,Z
	xjmp L46
L51:
	.dbline 289
;    }
L48:
	.dbline 285
	subi R20,255  ; offset = 1
	sbci R21,255
L50:
	.dbline 285
	lds R2,_numParams
	lds R3,_numParams+1
	cp R20,R2
	cpc R21,R3
	brlt L47
X20:
	.dbline 290
;    return NULL;
	clr R16
	clr R17
	.dbline -2
L46:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r ix 20 I
	.dbsym r oid 16 i
	.dbend
	.dbfunc e getParamByTag _getParamByTag fpkS[sParam]
;             ix -> R20,R21
;            tag -> R16,R17
	.even
_getParamByTag::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 297
; }
; 
; /**
;  *  return a pointer to the param with the specified storage tag
;  */
; Param* getParamByTag(uint16 tag)
; {
	.dbline 299
;    int ix;
;    for (ix = 0; ix < numParams; ix++)
	clr R20
	clr R21
	xjmp L57
L54:
	.dbline 300
;    {
	.dbline 301
;       if (params[ix]->tag == tag)
	lds R2,_params
	lds R3,_params+1
	movw R30,R20
	lsl R30
	rol R31
	add R30,R2
	adc R31,R3
	elpm R0,Z+
	elpm R1,Z
	movw R30,R0
	adiw R30,4
	elpm R2,Z+
	elpm R3,Z
	cp R2,R16
	cpc R3,R17
	brne L58
X21:
	.dbline 302
;          return params[ix];
	lds R2,_params
	lds R3,_params+1
	movw R30,R20
	lsl R30
	rol R31
	add R30,R2
	adc R31,R3
	elpm R16,Z+
	elpm R17,Z
	xjmp L53
L58:
	.dbline 303
;    }
L55:
	.dbline 299
	subi R20,255  ; offset = 1
	sbci R21,255
L57:
	.dbline 299
	lds R2,_numParams
	lds R3,_numParams+1
	cp R20,R2
	cpc R21,R3
	brlt L54
X22:
	.dbline 304
;    return NULL;
	clr R16
	clr R17
	.dbline -2
L53:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r ix 20 I
	.dbsym r tag 16 i
	.dbend
	.dbfunc e addParamListener _addParamListener fV
;         listen -> R16,R17
	.even
_addParamListener::
	.dbline -1
	.dbline 311
; }
; 
; /**
;  *  add a listener function to be notified when a parameter changes
;  */
; void addParamListener(ParamListener listen)
; {
	.dbline 312
;    if (listen != NULL && numListeners < MAX_LISTENERS)
	cpi R16,0
	cpc R16,R17
	breq L61
X23:
	lds R24,_numListeners
	cpi R24,4
	brsh L61
X24:
	.dbline 313
;    {
	.dbline 314
;       listeners[numListeners] = listen;
	ldi R24,<_listeners
	ldi R25,>_listeners
	lds R30,_numListeners
	clr R31
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	std z+1,R17
	std z+0,R16
	.dbline 315
;       numListeners++;
	lds R24,_numListeners
	subi R24,255    ; addi 1
	sts _numListeners,R24
	.dbline 316
;    }
L61:
	.dbline -2
L60:
	.dbline 0 ; func end
	ret
	.dbsym r listen 16 pfV
	.dbend
	.dbfunc e setParamBroadcastHandler _setParamBroadcastHandler fV
;        handler -> R16,R17
	.even
_setParamBroadcastHandler::
	.dbline -1
	.dbline 320
; }
; 
; void setParamBroadcastHandler (ParamListener handler)
; {
	.dbline 321
;    broadcastHandler = handler;
	sts _broadcastHandler+1,R17
	sts _broadcastHandler,R16
	.dbline -2
L63:
	.dbline 0 ; func end
	ret
	.dbsym r handler 16 pfV
	.dbend
	.dbfunc s notifyParamListeners _notifyParamListeners fV
;             ix -> R10
;         source -> R14
;          param -> R12,R13
	.even
_notifyParamListeners:
	xcall push_xgset00FC
	mov R14,R18
	movw R12,R16
	.dbline -1
	.dbline 328
; }
; 
; /**
;  *  notify listeners that a param value may have changed
;  */
; static void notifyParamListeners(Param* param, uint8 source)
; {
	.dbline 329
;    if (param != NULL)
	tst R12
	brne X25
	tst R13
	breq L65
X25:
	.dbline 330
;    {
	.dbline 332
;       uint8 ix;
;       for (ix = 0; ix < numListeners; ix++)
	clr R10
	xjmp L70
L67:
	.dbline 333
;       {
	.dbline 334
;          listeners[ix](param, source);
	mov R18,R14
	movw R16,R12
	ldi R24,<_listeners
	ldi R25,>_listeners
	mov R30,R10
	clr R31
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R26,z+0
	ldd R27,z+1
	movw R30,R26
	xcall xicallx
	.dbline 335
;       }
L68:
	.dbline 332
	inc R10
L70:
	.dbline 332
	lds R2,_numListeners
	cp R10,R2
	brlo L67
X26:
	.dbline 336
;    }
L65:
	.dbline -2
L64:
	.dbline 0 ; func end
	xjmp pop_xgset00FC
	.dbsym r ix 10 c
	.dbsym r source 14 c
	.dbsym r param 12 pkS[sParam]
	.dbend
	.dbfunc e reportParamValue _reportParamValue fV
;          param -> R20,R21
;            oid -> R10,R11
	.even
_reportParamValue::
	xcall push_xgset300C
	movw R10,R16
	.dbline -1
	.dbline 343
; }
; 
; /**
;  *  report the parameter value to listeners
;  */
; void reportParamValue(uint16 oid)
; {
	.dbline 344
;    Param *param = getParamByOid(oid);
	movw R16,R10
	xcall _getParamByOid
	movw R20,R16
	.dbline 345
;    if (param != NULL)
	cpi R16,0
	cpc R16,R17
	breq L72
X27:
	.dbline 346
;    {
	.dbline 347
;       notifyParamListeners(param, PARAMSRC_REPORT);
	ldi R18,1
	xcall _notifyParamListeners
	.dbline 348
;       recordTagChange(param->tag);
	movw R30,R20
	adiw R30,4
	elpm R16,Z+
	elpm R17,Z
	xcall _recordTagChange
	.dbline 349
;    }
L72:
	.dbline -2
L71:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r param 20 pkS[sParam]
	.dbsym r oid 10 i
	.dbend
	.dbfunc e reportParamChange _reportParamChange fV
;         source -> R10
;          param -> R20,R21
	.even
_reportParamChange::
	xcall push_xgset300C
	mov R10,R18
	movw R20,R16
	.dbline -1
	.dbline 356
; }
; 
; /**
;  *  notify listeners that a param value may have changed
;  */
; void reportParamChange(Param* param, uint8 source)
; {
	.dbline 357
;    if (param != NULL)
	cpi R20,0
	cpc R20,R21
	breq L75
X28:
	.dbline 358
;    {
	.dbline 359
;       notifyParamListeners(param, source);
	mov R18,R10
	movw R16,R20
	xcall _notifyParamListeners
	.dbline 360
;       recordTagChange(param->tag);
	movw R30,R20
	adiw R30,4
	elpm R16,Z+
	elpm R17,Z
	xcall _recordTagChange
	.dbline 361
;    }
L75:
	.dbline -2
L74:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r source 10 c
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc e reportParamValueToBroadcast _reportParamValueToBroadcast fV
;          param -> R10,R11
;            oid -> R10,R11
	.even
_reportParamValueToBroadcast::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 366
; }
; 
; /** report the parameter value to Broadcast address */
; void reportParamValueToBroadcast(uint16 oid)
; {
	.dbline 367
;    Param *param = getParamByOid(oid);
	movw R16,R10
	xcall _getParamByOid
	movw R10,R16
	.dbline 368
;    if (param != NULL && broadcastHandler != NULL)
	cpi R16,0
	cpc R16,R17
	breq L78
X29:
	lds R2,_broadcastHandler
	lds R3,_broadcastHandler+1
	tst R2
	brne X30
	tst R3
	breq L78
X30:
	.dbline 369
;    {
	.dbline 370
;       broadcastHandler (param, PARAMSRC_REPORT);
	ldi R18,1
	movw R30,R2
	xcall xicallx
	.dbline 371
;    }
L78:
	.dbline -2
L77:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r param 10 pkS[sParam]
	.dbsym r oid 10 i
	.dbend
	.dbfunc e setParamValueAbs _setParamValueAbs fc
;       accepted -> R12
;          param -> R20,R21
;         source -> R10
;           dlen -> y+11
;           data -> R12,R13
;            oid -> R14,R15
	.even
_setParamValueAbs::
	xcall push_xgsetF0FC
	movw R12,R18
	movw R14,R16
	sbiw R28,1
	ldd R10,y+13
	.dbline -1
	.dbline 384
; }
; 
; 
; /**
;  *  @brief set the value of the specified parameter
;  *  @param oid - object ID for the parameter to change
;  *  @param data - byte array containing the binary encoded parameter value
;  *  @param dlen - length of the data array
;  *  @param source - who is changing the parameter
;  *  @return - returns OGP_OK on success, or an error code
;  */
; uint8 setParamValueAbs(ObjectID oid, char* data, uint8 dlen, uint8 source)
; {
	.dbline 385
;    Param *param = getParamByOid(oid);
	movw R16,R14
	xcall _getParamByOid
	movw R20,R16
	.dbline 388
; 
;    // return error if not found
;    if (param == NULL)
	cpi R16,0
	cpc R16,R17
	brne L81
X31:
	.dbline 389
;    {
	.dbline 390
;       return OGP_PARAM_NOTFOUND;
	ldi R16,17
	xjmp L80
L81:
	.dbline 394
;    }
; 
;    // return error if parameter is read only
;    else if (param->access == NULL || param->access() == ACCESS_CTRL_READONLY)
	movw R30,R20
	adiw R30,6
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X32
	tst R3
	breq L85
X32:
	movw R30,R2
	xcall xicallx
	mov R22,R16
	tst R16
	brne L83
X33:
L85:
	.dbline 395
;    {
	.dbline 396
;       return OGP_PARAM_READONLY;
	ldi R16,19
	xjmp L80
L83:
	.dbline 400
;    }
; 
;    // verify that the specified source is permitted to edit this param
;    else if (!isEditPermitted(oid, source))
	mov R18,R10
	movw R16,R14
	lds R30,_isEditPermitted
	lds R31,_isEditPermitted+1
	xcall xicallx
	mov R14,R16
	tst R16
	brne L86
X34:
	.dbline 401
;    {
	.dbline 402
;       return OGP_PARAM_LOCKED;
	ldi R16,20
	xjmp L80
L86:
	.dbline 407
;    }
; 
;    // otherwise fill in the struct and return OK
;    else
;    {
	.dbline 408
;       boolean accepted = readParamValue(param, data, dlen);
	ldd R0,y+11
	std y+0,R0
	movw R18,R12
	movw R16,R20
	xcall _readParamValue
	mov R12,R16
	.dbline 409
;       if (accepted)
	tst R16
	breq L88
X35:
	.dbline 410
;       {
	.dbline 411
;          reportParamChange(param, source);
	mov R18,R10
	movw R16,R20
	xcall _reportParamChange
	.dbline 412
;          return OGP_OK;
	clr R16
	xjmp L80
L88:
	.dbline 415
;       }
;       else
;       {
	.dbline 416
;          return OGP_PARAM_BADVAL;
	ldi R16,18
	.dbline -2
L80:
	.dbline 0 ; func end
	adiw R28,1
	xjmp pop_xgsetF0FC
	.dbsym r accepted 12 c
	.dbsym r param 20 pkS[sParam]
	.dbsym r source 10 c
	.dbsym l dlen 11 c
	.dbsym r data 12 pc
	.dbsym r oid 14 i
	.dbend
	.dbfunc e setParamElement _setParamElement fc
;       accepted -> R12
;          param -> R20,R21
;         source -> R10
;           dlen -> y+15
;           data -> y+13
;          index -> R12
;            oid -> R14,R15
	.even
_setParamElement::
	xcall push_xgsetF0FC
	mov R12,R18
	movw R14,R16
	sbiw R28,3
	ldd R10,y+17
	.dbline -1
	.dbline 424
;       }
;    }
; }
; 
; /** set the value of the specified array parameter element */
; uint8 setParamElement(ObjectID oid, uint8 index, char* data,
;                       uint8 dlen, uint8 source)
; {
	.dbline 425
;    Param *param = getParamByOid(oid);
	movw R16,R14
	xcall _getParamByOid
	movw R20,R16
	.dbline 428
; 
;    // return error if not found
;    if (param == NULL)
	cpi R16,0
	cpc R16,R17
	brne L91
X36:
	.dbline 429
;    {
	.dbline 430
;       return OGP_PARAM_NOTFOUND;
	ldi R16,17
	xjmp L90
L91:
	.dbline 434
;    }
; 
;    // return error if parameter is read only
;    else if (param->access == NULL || param->access() == ACCESS_CTRL_READONLY)
	movw R30,R20
	adiw R30,6
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X37
	tst R3
	breq L95
X37:
	movw R30,R2
	xcall xicallx
	mov R22,R16
	tst R16
	brne L93
X38:
L95:
	.dbline 435
;    {
	.dbline 436
;       return OGP_PARAM_READONLY;
	ldi R16,19
	xjmp L90
L93:
	.dbline 440
;    }
; 
;    // verify that the specified source is permitted to edit this param
;    else if (!isEditPermitted(oid, source))
	mov R18,R10
	movw R16,R14
	lds R30,_isEditPermitted
	lds R31,_isEditPermitted+1
	xcall xicallx
	mov R14,R16
	tst R16
	brne L96
X39:
	.dbline 441
;    {
	.dbline 442
;       return OGP_PARAM_LOCKED;
	ldi R16,20
	xjmp L90
L96:
	.dbline 447
;    }
; 
;    // otherwise fill in the struct and return OK
;    else
;    {
	.dbline 448
;       boolean accepted = readParamElement(param, index, data, dlen);
	ldd R0,y+15
	std y+2,R0
	ldd R0,y+13
	ldd R1,y+14
	std y+1,R1
	std y+0,R0
	mov R18,R12
	movw R16,R20
	xcall _readParamElement
	mov R12,R16
	.dbline 449
;       if (accepted)
	tst R16
	breq L98
X40:
	.dbline 450
;       {
	.dbline 451
;          reportParamChange(param, source);
	mov R18,R10
	movw R16,R20
	xcall _reportParamChange
	.dbline 452
;          return OGP_OK;
	clr R16
	xjmp L90
L98:
	.dbline 455
;       }
;       else
;       {
	.dbline 456
;          return OGP_PARAM_BADVAL;
	ldi R16,18
	.dbline -2
L90:
	.dbline 0 ; func end
	adiw R28,3
	xjmp pop_xgsetF0FC
	.dbsym r accepted 12 c
	.dbsym r param 20 pkS[sParam]
	.dbsym r source 10 c
	.dbsym l dlen 15 c
	.dbsym l data 13 pc
	.dbsym r index 12 c
	.dbsym r oid 14 i
	.dbend
	.dbfunc e setParamValueRel _setParamValueRel fc
;          param -> R20,R21
;         source -> R10
;          delta -> R12,R13
;            oid -> R14,R15
	.even
_setParamValueRel::
	xcall push_xgsetF0FC
	movw R12,R18
	movw R14,R16
	ldd R10,y+10
	.dbline -1
	.dbline 469
;       }
;    }
; }
; 
; /**
;  *  @brief change the value by the specified delta from its current value
;  *  @param oid - object ID for the parameter to change
;  *  @param delta - how much to change the parameter
;  *  @param source - who is changing the parameter
;  *  @return - returns OGP_OK on success, or an error code
;  */
; uint8 setParamValueRel(ObjectID oid, int delta, uint8 source)
; {
	.dbline 470
;    Param *param = getParamByOid(oid);
	movw R16,R14
	xcall _getParamByOid
	movw R20,R16
	.dbline 473
; 
;    // return error if not found
;    if (param == NULL)
	cpi R16,0
	cpc R16,R17
	brne L101
X41:
	.dbline 474
;    {
	.dbline 475
;       return OGP_PARAM_NOTFOUND;
	ldi R16,17
	xjmp L100
L101:
	.dbline 479
;    }
; 
;    // return error if parameter is read only
;    else if (param->access == NULL || param->access() == ACCESS_CTRL_READONLY)
	movw R30,R20
	adiw R30,6
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X42
	tst R3
	breq L105
X42:
	movw R30,R2
	xcall xicallx
	mov R22,R16
	tst R16
	brne L103
X43:
L105:
	.dbline 480
;    {
	.dbline 481
;       return OGP_PARAM_READONLY;
	ldi R16,19
	xjmp L100
L103:
	.dbline 485
;    }
; 
;    // verify that the specified source is permitted to edit this param
;    else if (!isEditPermitted(oid, source))
	mov R18,R10
	movw R16,R14
	lds R30,_isEditPermitted
	lds R31,_isEditPermitted+1
	xcall xicallx
	mov R14,R16
	tst R16
	brne L106
X44:
	.dbline 486
;    {
	.dbline 487
;       return OGP_PARAM_LOCKED;
	ldi R16,20
	xjmp L100
L106:
	.dbline 492
;    }
; 
;    // do not allow change if card is locked
;    else
;    {
	.dbline 493
;       setParamRelative(param, delta);
	movw R18,R12
	movw R16,R20
	xcall _setParamRelative
	.dbline 494
;       reportParamChange(param, source);
	mov R18,R10
	movw R16,R20
	xcall _reportParamChange
	.dbline 495
;       return OGP_OK;
	clr R16
	.dbline -2
L100:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r param 20 pkS[sParam]
	.dbsym r source 10 c
	.dbsym r delta 12 I
	.dbsym r oid 14 i
	.dbend
	.dbfunc e setParamValueInt _setParamValueInt fc
;           data -> y+3
;          param -> R14,R15
;          value -> R12,R13
;            oid -> R10,R11
	.even
_setParamValueInt::
	xcall push_xgset00FC
	movw R12,R18
	movw R10,R16
	sbiw R28,5
	.dbline -1
	.dbline 506
;    }
; }
; 
; /**
;  *  @brief convenience function to set the value of an int param
;  *  @param oid - object ID for the parameter to change
;  *  @param value - new value for this parameter
;  *  @return - returns OGP_OK on success, or an error code
;  */
; uint8 setParamValueInt(ObjectID oid, int value)
; {
	.dbline 507
;    Param *param = getParamByOid(oid);
	movw R16,R10
	xcall _getParamByOid
	movw R14,R16
	.dbline 510
; 
;    // return error if not found
;    if (param == NULL)
	cpi R16,0
	cpc R16,R17
	brne L109
X45:
	.dbline 511
;    {
	.dbline 512
;       return OGP_PARAM_NOTFOUND;
	ldi R16,17
	xjmp L108
L109:
	.dbline 516
;    }
;    
;    // return error if not an int param
;    if (getParamType(param) != INT_PARAM_TYPE)
	movw R16,R14
	xcall _getParamType
	cpi R16,2
	breq L111
X46:
	.dbline 517
;    {
	.dbline 518
;       return OGP_PARAM_BADVAL;
	ldi R16,18
	xjmp L108
L111:
	.dbline 523
;    }
; 
;    // set it
;    else
;    {
	.dbline 525
;       char data[2];
;       writeUint(value, data);
	movw R18,R28
	subi R18,253  ; offset = 3
	sbci R19,255
	movw R16,R12
	xcall _writeUint
	.dbline 526
;       return setParamValueAbs(oid, data, INT_PARAM_SIZE, PARAMSRC_REPORT);
	ldi R24,1
	std y+2,R24
	ldi R24,2
	std y+0,R24
	movw R18,R28
	subi R18,253  ; offset = 3
	sbci R19,255
	movw R16,R10
	xcall _setParamValueAbs
	mov R10,R16
	.dbline -2
L108:
	.dbline 0 ; func end
	adiw R28,5
	xjmp pop_xgset00FC
	.dbsym l data 3 A[2:2]c
	.dbsym r param 14 pkS[sParam]
	.dbsym r value 12 I
	.dbsym r oid 10 i
	.dbend
	.dbfunc e displayParam _displayParam fV
;           buff -> y+4
;            oid -> R22,R23
;          param -> R20,R21
	.even
_displayParam::
	xcall push_xgsetF000
	movw R20,R16
	sbiw R28,63
	sbiw R28,5  ; offset = 68
	.dbline -1
	.dbline 534
;    } 
; }
; 
; /**
;  *  display the specified parameter (debug only)
;  */
; void displayParam(Param *param)
; {
	.dbline 536
;    char buff[64];
;    uint16 oid = param->oid;
	movw R30,R20
	adiw R30,2
	elpm R22,Z+
	elpm R23,Z
	.dbline 537
;    cprintf("%2d.%-2d %s is ", oid >> 8, oid & 0xff, getParamName(param, buff));
	movw R18,R28
	subi R18,252  ; offset = 4
	sbci R19,255
	movw R16,R20
	xcall _getParamName
	std y+3,R17
	std y+2,R16
	movw R24,R22
	andi R25,0
	std y+1,R25
	std y+0,R24
	movw R18,R22
	mov R18,R19
	clr R19
	ldi R16,<L114
	ldi R17,>L114
	xcall _cprintf
	.dbline 538
;    cprintf("%s\n",   getParamString(param, buff));
	movw R18,R28
	subi R18,252  ; offset = 4
	sbci R19,255
	movw R16,R20
	xcall _getParamString
	movw R18,R16
	ldi R16,<L115
	ldi R17,>L115
	xcall _cprintf
	.dbline -2
L113:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,5  ; offset = 68
	xjmp pop_xgsetF000
	.dbsym l buff 4 A[64:64]c
	.dbsym r oid 22 i
	.dbsym r param 20 pkS[sParam]
	.dbend
	.dbfunc e displayParams _displayParams fV
;             ix -> R20,R21
	.even
_displayParams::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 545
; }
; 
; /**
;  *  display all of the params for debug
;  */
; void displayParams(void)
; {
	.dbline 547
;    int ix;
;    for (ix = 0; ix < numParams; ix++)
	clr R20
	clr R21
	xjmp L120
L117:
	.dbline 548
;    {
	.dbline 549
;       displayParam(params[ix]);
	lds R2,_params
	lds R3,_params+1
	movw R30,R20
	lsl R30
	rol R31
	add R30,R2
	adc R31,R3
	elpm R16,Z+
	elpm R17,Z
	xcall _displayParam
	.dbline 550
;    }
L118:
	.dbline 547
	subi R20,255  ; offset = 1
	sbci R21,255
L120:
	.dbline 547
	lds R2,_numParams
	lds R3,_numParams+1
	cp R20,R2
	cpc R21,R3
	brlt L117
X47:
	.dbline -2
L116:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r ix 20 I
	.dbend
	.dbfunc s getBankAddress _getBankAddress fi
;           bank -> R10
	.even
_getBankAddress:
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 557
; }
; 
; /**
;  *  get the base address for the specified eeprom bank
;  */
; static uint16 getBankAddress(uint8 bank)
; {
	.dbline 558
;    bank = bank % EE_BANK_COUNT;
	ldi R17,4
	mov R16,R10
	xcall mod8u
	mov R10,R16
	.dbline 559
;    return EE_BASE_ADDRESS + bank * EE_BANK_SIZE;
	mov R18,R10
	clr R19
	ldi R16,1020
	ldi R17,3
	xcall empy16s
	.dbline -2
L121:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r bank 10 c
	.dbend
	.dbfunc s getDataAddress _getDataAddress fi
;           bank -> R10
	.even
_getDataAddress:
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 566
; }
; 
; /**
;  *  get the base address for the specified eeprom bank
;  */
; static uint16 getDataAddress(uint8 bank)
; {
	.dbline 567
;    return getBankAddress(bank) + EE_DATA_OFFSET;
	mov R16,R10
	xcall _getBankAddress
	subi R16,250  ; offset = 6
	sbci R17,255
	.dbline -2
L122:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r bank 10 c
	.dbend
	.dbfunc s eeReadUint _eeReadUint fi
;         offset -> R20,R21
	.even
_eeReadUint:
	st -y,R20
	st -y,R21
	movw R20,R16
	.dbline -1
	.dbline 574
; }
; 
; /**
;  *  read an integer from the eeprom, MSB first
;  */
; static uint16 eeReadUint(uint16 offset)
; {
	.dbline 575
;    return (eepromReadByte(offset) << 8) | eepromReadByte(offset + 1);
	movw R16,R20
	xcall _eepromReadByte
	mov R2,R16
	movw R16,R20
	subi R16,255  ; offset = 1
	sbci R17,255
	push R2
	xcall _eepromReadByte
	pop R2
	mov R17,R2
	.dbline -2
L123:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r offset 20 i
	.dbend
	.dbfunc s readBankSequence _readBankSequence fi
;           bank -> R10
	.even
_readBankSequence:
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 582
; }
; 
; /**
;  *  read the storage sequence for the specified bank
;  */
; static uint16 readBankSequence(uint8 bank)
; {
	.dbline 583
;    return eeReadUint(getBankAddress(bank) + EE_SEQ_OFFSET);
	mov R16,R10
	xcall _getBankAddress
	xcall _eeReadUint
	.dbline -2
L124:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r bank 10 c
	.dbend
	.dbfunc s readBankCrc _readBankCrc fi
;           bank -> R10
	.even
_readBankCrc:
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 590
; }
; 
; /**
;  *  read the CRC for the specified bank
;  */
; static uint16 readBankCrc(uint8 bank)
; {
	.dbline 591
;    return eeReadUint(getBankAddress(bank) + EE_CRC_OFFSET);
	mov R16,R10
	xcall _getBankAddress
	subi R16,252  ; offset = 4
	sbci R17,255
	xcall _eeReadUint
	.dbline -2
L125:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r bank 10 c
	.dbend
	.dbfunc s readBankLength _readBankLength fi
;           bank -> R10
	.even
_readBankLength:
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 598
; }
; 
; /**
;  *  read the number of bytes stored for the specified bank
;  */
; static uint16 readBankLength(uint8 bank)
; {
	.dbline 599
;    return eeReadUint(getBankAddress(bank) + EE_LEN_OFFSET);
	mov R16,R10
	xcall _getBankAddress
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _eeReadUint
	.dbline -2
L126:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r bank 10 c
	.dbend
	.dbfunc s computeBankCrc _computeBankCrc fi
;         buffer -> y+2
;      byteCount -> R20,R21
;    dataAddress -> R14,R15
;      bytesLeft -> R12,R13
;        banklen -> R20,R21
;            crc -> R10,R11
;           bank -> R12
	.even
_computeBankCrc:
	xcall push_xgsetF0FC
	mov R12,R16
	sbiw R28,34
	.dbline -1
	.dbline 607
; }
; 
; /**
;  *  compute the CRC for the specified bank
;  *  return 0 if the bank length is invalid
;  */
; static uint16 computeBankCrc(uint8 bank)
; {
	.dbline 608
;    uint16 banklen = readBankLength(bank);
	mov R16,R12
	xcall _readBankLength
	movw R20,R16
	.dbline 609
;    uint16 crc = 0;
	clr R10
	clr R11
	.dbline 611
; 
;    if (banklen < EE_DATA_LENGTH)
	cpi R16,246
	ldi R30,3
	cpc R17,R30
	brsh L128
X48:
	.dbline 612
;    {
	.dbline 613
;       uint16 dataAddress = getDataAddress(bank);
	mov R16,R12
	xcall _getDataAddress
	movw R14,R16
	.dbline 614
;       uint16 bytesLeft = banklen;
	movw R12,R20
	xjmp L131
L130:
	.dbline 617
; 
;       while (bytesLeft > 0)
;       {
	.dbline 619
;          uchar buffer[XBUFF_SIZE];      // buffer to read into
;          uint16 byteCount = bytesLeft;  // how many bytes to read
	movw R20,R12
	.dbline 621
; 
;          if (byteCount > XBUFF_SIZE)
	ldi R24,32
	ldi R25,0
	cp R24,R12
	cpc R25,R13
	brsh L133
X49:
	.dbline 622
;             byteCount = XBUFF_SIZE;
	ldi R20,32
	ldi R21,0
L133:
	.dbline 625
; 
;          // read the data from eeprom and update crc
;          eepromRead(dataAddress, buffer, byteCount);
	std y+1,R21
	std y+0,R20
	movw R18,R28
	subi R18,254  ; offset = 2
	sbci R19,255
	movw R16,R14
	xcall _eepromRead
	.dbline 626
;          crc = getMessageCrc(buffer, byteCount, crc);
	std y+1,R11
	std y+0,R10
	movw R18,R20
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _getMessageCrc
	movw R22,R16
	movw R10,R22
	.dbline 629
; 
;          // adjust counters
;          bytesLeft -= byteCount;
	sub R12,R20
	sbc R13,R21
	.dbline 630
;          dataAddress += byteCount;
	add R14,R20
	adc R15,R21
	.dbline 631
;       }
L131:
	.dbline 616
	tst R12
	brne L130
	tst R13
	brne L130
X50:
	.dbline 632
;    }
L128:
	.dbline 633
;    return crc;
	movw R16,R10
	.dbline -2
L127:
	.dbline 0 ; func end
	adiw R28,34
	xjmp pop_xgsetF0FC
	.dbsym l buffer 2 A[32:32]c
	.dbsym r byteCount 20 i
	.dbsym r dataAddress 14 i
	.dbsym r bytesLeft 12 i
	.dbsym r banklen 20 i
	.dbsym r crc 10 i
	.dbsym r bank 12 c
	.dbend
	.dbfunc s verifyBank _verifyBank fc
;           bank -> R12
	.even
_verifyBank:
	xcall push_xgset303C
	mov R12,R16
	.dbline -1
	.dbline 642
; }
; 
; /**
;  *  verify that the specified eeprom bank is valid
;  *  which means its length is legal
;  *  and its stored CRC matches its computed CRC
;  */
; static boolean verifyBank(uint8 bank)
; {
	.dbline 643
;    return (readBankLength(bank) < EE_DATA_LENGTH) &&
	mov R16,R12
	xcall _readBankLength
	cpi R16,246
	ldi R30,3
	cpc R17,R30
	brsh L136
X51:
	mov R16,R12
	xcall _readBankCrc
	movw R10,R16
	mov R16,R12
	xcall _computeBankCrc
	cp R10,R16
	cpc R11,R17
	brne L136
X52:
	ldi R20,1
	ldi R21,0
	xjmp L137
L136:
	clr R20
	clr R21
L137:
	mov R16,R20
	.dbline -2
L135:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r bank 12 c
	.dbend
	.dbfunc s findLastValidBank _findLastValidBank fc
;        bankSeq -> R12,R13
;        lastSeq -> R10,R11
;           last -> R20
;           bank -> R22
	.even
_findLastValidBank:
	xcall push_xgsetF03C
	.dbline -1
	.dbline 652
;           (readBankCrc(bank) == computeBankCrc(bank));
; }
; 
; /**
;  *  find the latest valid eeprom bank
;  *  returns the bank number or EE_INVALID_BANK if no valid bank is found
;  */
; static uint8 findLastValidBank(void)
; {
	.dbline 654
;    uint8  bank;                    // loop index
;    uint8  last = EE_INVALID_BANK;  // last bank so far
	ldi R20,255
	.dbline 655
;    uint16 lastSeq = 0;             // sequence number of last bank
	clr R10
	clr R11
	.dbline 657
; 
;    for (bank = 0; bank < EE_BANK_COUNT; bank++)
	clr R22
	xjmp L142
L139:
	.dbline 658
;    {
	.dbline 659
;       if (verifyBank(bank))
	mov R16,R22
	xcall _verifyBank
	tst R16
	breq L143
X53:
	.dbline 660
;       {
	.dbline 661
;          uint16 bankSeq = readBankSequence(bank);
	mov R16,R22
	xcall _readBankSequence
	movw R12,R16
	.dbline 662
;          if (last == EE_INVALID_BANK || ((int)(bankSeq - lastSeq) > 0))
	cpi R20,255
	breq L147
X54:
	movw R2,R12
	sub R2,R10
	sbc R3,R11
	clr R4
	clr R5
	cp R4,R2
	cpc R5,R3
	brge L145
X55:
L147:
	.dbline 663
;          {
	.dbline 664
;             last = bank;
	mov R20,R22
	.dbline 665
;             lastSeq = bankSeq;
	movw R10,R12
	.dbline 666
;          }
L145:
	.dbline 667
;       }
L143:
	.dbline 668
;    }
L140:
	.dbline 657
	inc R22
L142:
	.dbline 657
	cpi R22,4
	brlo L139
X56:
	.dbline 669
;    return last;
	mov R16,R20
	.dbline -2
L138:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r bankSeq 12 i
	.dbsym r lastSeq 10 i
	.dbsym r last 20 c
	.dbsym r bank 22 c
	.dbend
	.dbfunc s recordTagChange _recordTagChange fV
;            tag -> R16,R17
	.even
_recordTagChange:
	.dbline -1
	.dbline 676
; }
; 
; /**
;  *  note that a parameter has changed and should be saved
;  */
; static void recordTagChange(uint16 tag)
; {
	.dbline 677
;    if (tag != 0)
	cpi R16,0
	cpc R16,R17
	breq L149
X57:
	.dbline 678
;    {
	.dbline 679
;       tagChanged = TRUE;
	ldi R24,1
	sts _tagChanged,R24
	.dbline 680
;       ticksSinceChange = 0;
	clr R2
	sts _ticksSinceChange,R2
	.dbline 681
;    }
L149:
	.dbline -2
L148:
	.dbline 0 ; func end
	ret
	.dbsym r tag 16 i
	.dbend
	.dbfunc s createSaveRecord _createSaveRecord fc
;           size -> R20
;            len -> R10
;         buffer -> R22,R23
;          param -> R10,R11
	.even
_createSaveRecord:
	xcall push_xgsetF00C
	movw R22,R18
	movw R10,R16
	.dbline -1
	.dbline 690
; }
; 
; /**
;  *  write the info for the specified parameter to a buffer
;  *  The record contains tag, length and value.
;  *  Returns the number of bytes written.
;  */
; static uint8 createSaveRecord(Param *param, char* buffer)
; {
	.dbline 691
;    uint8 size = getParamSize(param);
	movw R16,R10
	xcall _getParamSize
	mov R20,R16
	.dbline 695
;    uint8 len;
; 
;    // record contains the tag, size and value
;    writeUint(param->tag, &buffer[EE_TAG_OFFSET]);
	movw R18,R22
	movw R30,R10
	adiw R30,4
	elpm R16,Z+
	elpm R17,Z
	xcall _writeUint
	.dbline 696
;    buffer[EE_SIZE_OFFSET] = size;
	movw R30,R22
	std z+2,R20
	.dbline 697
;    len = writeParamValue(param, &buffer[EE_VALUE_OFFSET]);
	movw R18,R30
	subi R18,253  ; offset = 3
	sbci R19,255
	movw R16,R10
	xcall _writeParamValue
	mov R10,R16
	.dbline 700
; 
;    // pad with nulls if necessary
;    for ( ; len < size; len++)
	xjmp L155
L152:
	.dbline 701
;       buffer[EE_VALUE_OFFSET + len] = 0;
	mov R30,R10
	clr R31
	add R30,R22
	adc R31,R23
	clr R2
	std z+3,R2
L153:
	.dbline 700
	inc R10
L155:
	.dbline 700
	cp R10,R20
	brlo L152
X58:
	.dbline 704
; 
;    // return the length including the header
;    return (EE_VALUE_OFFSET + size);
	mov R16,R20
	subi R16,253    ; addi 3
	.dbline -2
L151:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r size 20 c
	.dbsym r len 10 c
	.dbsym r buffer 22 pc
	.dbsym r param 10 pkS[sParam]
	.dbend
	.dbfunc s computeDataCrc _computeDataCrc fi
;         buffer -> y+2
;            len -> R12
;          param -> R22,R23
;            crc -> R10,R11
;             ix -> R20,R21
	.even
_computeDataCrc:
	xcall push_xgsetF03C
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,6  ; offset = 258
	.dbline -1
	.dbline 711
; }
; 
; /**
;  *  compute the CRC based on current data values (not stored)
;  */
; static uint16 computeDataCrc(void)
; {
	.dbline 713
;    uint16 ix;        // loop index
;    uint16 crc = 0;
	clr R10
	clr R11
	.dbline 716
; 
;    // for each storable field, update the crc
;    for (ix = 0; ix < numParams; ix++)
	clr R20
	clr R21
	xjmp L160
L157:
	.dbline 717
;    {
	.dbline 718
;       Param *param = getParamByIndex(ix);
	movw R16,R20
	xcall _getParamByIndex
	movw R22,R16
	.dbline 719
;       if (param->tag != 0)
	movw R30,R22
	adiw R30,4
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X59
	tst R3
	breq L161
X59:
	.dbline 720
;       {
	.dbline 722
;          char buffer[MAX_SAVE_SIZE];
;          uint8 len = createSaveRecord(param, buffer);
	movw R18,R28
	subi R18,254  ; offset = 2
	sbci R19,255
	xcall _createSaveRecord
	mov R12,R16
	.dbline 723
;          if (len > 0)
	ldi R24,0
	cp R24,R16
	brsh L163
X60:
	.dbline 724
;             crc = getMessageCrc(buffer, len, crc);
	std y+1,R11
	std y+0,R10
	mov R18,R12
	clr R19
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _getMessageCrc
	movw R12,R16
	movw R10,R12
L163:
	.dbline 725
;       }
L161:
	.dbline 726
;    }
L158:
	.dbline 716
	subi R20,255  ; offset = 1
	sbci R21,255
L160:
	.dbline 716
	lds R2,_numParams
	lds R3,_numParams+1
	cp R20,R2
	cpc R21,R3
	brlo L157
X61:
	.dbline 727
;    return crc;
	movw R16,R10
	.dbline -2
L156:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,6  ; offset = 258
	xjmp pop_xgsetF03C
	.dbsym l buffer 2 A[256:256]c
	.dbsym r len 12 c
	.dbsym r param 22 pkS[sParam]
	.dbsym r crc 10 i
	.dbsym r ix 20 i
	.dbend
	.dbfunc s hasDataChanged _hasDataChanged fc
;            len -> R12
;         buffer -> y+2
;          param -> R22,R23
;    dataAddress -> R10,R11
;             ix -> R20,R21
;           bank -> R10,R11
	.even
_hasDataChanged:
	xcall push_xgsetF0FC
	movw R10,R16
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,6  ; offset = 258
	.dbline -1
	.dbline 734
; }
; 
; /**
;  *  return TRUE if data is different from what is stored in the bank
;  */
; static boolean hasDataChanged(uint16 bank)
; {
	.dbline 736
;    uint16 ix;
;    uint16 dataAddress = getDataAddress(bank);
	mov R16,R10
	xcall _getDataAddress
	movw R10,R16
	.dbline 739
; 
;    // scan each field until we find a mismatch
;    for (ix = 0; ix < numParams; ix++)
	clr R20
	clr R21
	xjmp L169
L166:
	.dbline 740
;    {
	.dbline 741
;       Param *param = getParamByIndex(ix);
	movw R16,R20
	xcall _getParamByIndex
	movw R22,R16
	.dbline 742
;       if (param->tag != 0)
	movw R30,R22
	adiw R30,4
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X62
	tst R3
	breq L170
X62:
	.dbline 743
;       {
	.dbline 745
;          char buffer[MAX_SAVE_SIZE];
;          uint8 len = createSaveRecord(param, buffer);
	movw R18,R28
	subi R18,254  ; offset = 2
	sbci R19,255
	xcall _createSaveRecord
	mov R12,R16
	.dbline 747
; 
;          if (eepromCompare(dataAddress, buffer, len) != 0)
	mov R2,R12
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R28
	subi R18,254  ; offset = 2
	sbci R19,255
	movw R16,R10
	xcall _eepromCompare
	movw R14,R16
	cpi R16,0
	cpc R16,R17
	breq L172
X63:
	.dbline 748
;          {
	.dbline 749
;             return TRUE;
	ldi R16,1
	xjmp L165
L172:
	.dbline 752
;          }
;          else
;          {
	.dbline 753
;             dataAddress += len;
	mov R2,R12
	clr R3
	add R10,R2
	adc R11,R3
	.dbline 754
;          }
	.dbline 755
;       }
L170:
	.dbline 756
;    }
L167:
	.dbline 739
	subi R20,255  ; offset = 1
	sbci R21,255
L169:
	.dbline 739
	lds R2,_numParams
	lds R3,_numParams+1
	cp R20,R2
	cpc R21,R3
	brlo L166
X64:
	.dbline 757
;    return FALSE;
	clr R16
	.dbline -2
L165:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,6  ; offset = 258
	xjmp pop_xgsetF0FC
	.dbsym r len 12 c
	.dbsym l buffer 2 A[256:256]c
	.dbsym r param 22 pkS[sParam]
	.dbsym r dataAddress 10 i
	.dbsym r ix 20 i
	.dbsym r bank 10 i
	.dbend
	.dbfunc s saveParam _saveParam fV
;           addr -> R12,R13
;            len -> R10
;         buffer -> R20,R21
;          param -> R22,R23
	.even
_saveParam:
	xcall push_xgsetF0FC
	movw R22,R16
	sbiw R28,2
	.dbline -1
	.dbline 764
; }
; 
; /**
;  *  save the specified param to eeprom
;  */
; static void saveParam(Param *param)
; {
	.dbline 765
;    if (param->tag != 0)
	movw R30,R22
	adiw R30,4
	elpm R2,Z+
	elpm R3,Z
	tst R2
	brne X65
	tst R3
	brne X67
	xjmp L175
X67:
X65:
	.dbline 766
;    {
	.dbline 767
;       char* buffer = saveBuffer;
	ldi R20,<_saveBuffer
	ldi R21,>_saveBuffer
	.dbline 768
;       uint8 len = createSaveRecord(param, buffer);
	movw R18,R20
	movw R16,R22
	xcall _createSaveRecord
	mov R10,R16
	.dbline 769
;       uint16 addr = getDataAddress(saveBank) + saveOffset;
	lds R16,_saveBank
	xcall _getDataAddress
	lds R2,_saveOffset
	lds R3,_saveOffset+1
	movw R12,R16
	add R12,R2
	adc R13,R3
	.dbline 771
; 
;       saveCrc = getMessageCrc(buffer, len, saveCrc);
	lds R2,_saveCrc
	lds R3,_saveCrc+1
	std y+1,R3
	std y+0,R2
	mov R18,R10
	clr R19
	movw R16,R20
	xcall _getMessageCrc
	movw R14,R16
	sts _saveCrc+1,R15
	sts _saveCrc,R14
	.dbline 772
;       if (eepromCompare(addr, buffer, len) != 0)
	mov R2,R10
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R20
	movw R16,R12
	xcall _eepromCompare
	movw R14,R16
	cpi R16,0
	cpc R16,R17
	breq L177
X66:
	.dbline 773
;          startEepromWrite(addr, buffer, len);
	mov R2,R10
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R20
	movw R16,R12
	xcall _startEepromWrite
L177:
	.dbline 775
; 
;       saveOffset += len;
	mov R2,R10
	clr R3
	lds R4,_saveOffset
	lds R5,_saveOffset+1
	add R4,R2
	adc R5,R3
	sts _saveOffset+1,R5
	sts _saveOffset,R4
	.dbline 776
;    }
L175:
	.dbline -2
L174:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r addr 12 i
	.dbsym r len 10 c
	.dbsym r buffer 20 pc
	.dbsym r param 22 pkS[sParam]
	.dbend
	.dbfunc s startSaving _startSaving fV
	.even
_startSaving:
	.dbline -1
	.dbline 783
; }
; 
; /**
;  *  start saving params to eeprom
;  */
; static void startSaving(void)
; {
	.dbline 785
;    // if we really need to save, set up the indexes
;    if (currBank == EE_INVALID_BANK || hasDataChanged(currBank))
	lds R2,_currBank
	mov R24,R2
	cpi R24,255
	breq L182
X68:
	mov R16,R24
	clr R17
	xcall _hasDataChanged
	tst R16
	breq L180
X69:
L182:
	.dbline 786
;    {
	.dbline 787
;       savingNow  = TRUE;
	ldi R24,1
	sts _savingNow,R24
	.dbline 788
;       saveIndex  = 0;
	clr R2
	clr R3
	sts _saveIndex+1,R3
	sts _saveIndex,R2
	.dbline 789
;       saveCrc    = 0;
	sts _saveCrc+1,R3
	sts _saveCrc,R2
	.dbline 790
;       saveBank   = (currBank + 1) % EE_BANK_COUNT;
	ldi R17,4
	lds R16,_currBank
	subi R16,255    ; addi 1
	xcall mod8u
	sts _saveBank,R16
	.dbline 791
;       saveOffset = 0;
	clr R2
	clr R3
	sts _saveOffset+1,R3
	sts _saveOffset,R2
	.dbline 792
;    }
L180:
	.dbline 795
; 
;    // in any case, reset so we will register any other changes
;    tagChanged = FALSE;
	clr R2
	sts _tagChanged,R2
	.dbline 796
;    ticksSinceChange = 0;
	sts _ticksSinceChange,R2
	.dbline -2
L179:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s finishSaving _finishSaving fV
;           addr -> R10,R11
;         buffer -> R20,R21
	.even
_finishSaving:
	xcall push_xgset300C
	sbiw R28,6
	.dbline -1
	.dbline 803
; }
; 
; /**
;  *  finish saving params to eeprom
;  */
; static void finishSaving(void)
; {
	.dbline 804
;    uint16 addr = getBankAddress(saveBank);
	lds R16,_saveBank
	xcall _getBankAddress
	movw R10,R16
	.dbline 805
;    char* buffer = saveBuffer;
	ldi R20,<_saveBuffer
	ldi R21,>_saveBuffer
	.dbline 808
; 
;    // save the sequence, length and crc to the bank header
;    bankSeq ++;
	lds R24,_bankSeq
	lds R25,_bankSeq+1
	adiw R24,1
	sts _bankSeq+1,R25
	sts _bankSeq,R24
	.dbline 809
;    writeUint(bankSeq, &buffer[EE_SEQ_OFFSET]);
	movw R18,R20
	movw R16,R24
	xcall _writeUint
	.dbline 810
;    writeUint(saveOffset, &buffer[EE_LEN_OFFSET]);
	movw R18,R20
	subi R18,254  ; offset = 2
	sbci R19,255
	lds R16,_saveOffset
	lds R17,_saveOffset+1
	xcall _writeUint
	.dbline 811
;    writeUint(saveCrc, &buffer[EE_CRC_OFFSET]);
	movw R18,R20
	subi R18,252  ; offset = 4
	sbci R19,255
	lds R16,_saveCrc
	lds R17,_saveCrc+1
	xcall _writeUint
	.dbline 812
;    startEepromWrite(addr, buffer, EE_HEADER_SIZE);
	ldi R24,6
	ldi R25,0
	std y+1,R25
	std y+0,R24
	movw R18,R20
	movw R16,R10
	xcall _startEepromWrite
	.dbline 814
; 
;    savingNow = FALSE;
	clr R2
	sts _savingNow,R2
	.dbline 815
;    currBank = saveBank;
	lds R2,_saveBank
	sts _currBank,R2
	.dbline 816
;    errlog(LOG_INFO, "saved %d bytes to eeprom bank %d (%u)\n", saveOffset, saveBank, bankSeq);
	lds R2,_bankSeq
	lds R3,_bankSeq+1
	std y+5,R3
	std y+4,R2
	lds R2,_saveBank
	clr R3
	std y+3,R3
	std y+2,R2
	lds R2,_saveOffset
	lds R3,_saveOffset+1
	std y+1,R3
	std y+0,R2
	ldi R18,<L184
	ldi R19,>L184
	ldi R16,1
	xcall _errlog
	.dbline 817
;    reportParamValue(OID_EEBANK);
	ldi R16,523
	ldi R17,2
	xcall _reportParamValue
	.dbline -2
L183:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset300C
	.dbsym r addr 10 i
	.dbsym r buffer 20 pc
	.dbend
	.dbfunc s loadFromBank _loadFromBank fV
;            tag -> R20,R21
;            len -> R22
;          param -> R20,R21
;             ix -> <dead>
;        datalen -> R14,R15
;         buffer -> y+2
;           base -> R12,R13
;         offset -> R10,R11
;           bank -> R20
	.even
_loadFromBank:
	xcall push_xgsetF0FC
	mov R20,R16
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,63
	sbiw R28,6  ; offset = 258
	.dbline -1
	.dbline 824
; }
; 
; /**
;  *  load parameters from eeprom
;  */
; static void loadFromBank(uint8 bank)
; {
	.dbline 827
;    char buffer[MAX_SAVE_SIZE];
;    uint16 ix;
;    uint16 base    = getDataAddress(bank);
	mov R16,R20
	xcall _getDataAddress
	movw R12,R16
	.dbline 828
;    uint16 datalen = readBankLength(bank);
	mov R16,R20
	xcall _readBankLength
	movw R14,R16
	.dbline 829
;    uint16 offset  = 0;
	clr R10
	clr R11
	.dbline 831
; 
;    cprintf("loading from bank %d (%u): ", bank, bankSeq);
	lds R2,_bankSeq
	lds R3,_bankSeq+1
	std y+1,R3
	std y+0,R2
	mov R18,R20
	clr R19
	ldi R16,<L186
	ldi R17,>L186
	xcall _cprintf
	xjmp L188
L187:
	.dbline 834
; 
;    while (offset < datalen)
;    {
	.dbline 835
;       uint16 tag = eeReadUint(base + offset + EE_TAG_OFFSET);
	movw R16,R12
	add R16,R10
	adc R17,R11
	xcall _eeReadUint
	.dbline 836
;       Param *param = getParamByTag(tag);
	xcall _getParamByTag
	movw R20,R16
	.dbline 837
;       uint8  len = eepromReadByte(base + offset + EE_SIZE_OFFSET);
	movw R16,R12
	add R16,R10
	adc R17,R11
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _eepromReadByte
	mov R22,R16
	.dbline 838
;       eepromRead(base + offset + EE_VALUE_OFFSET, buffer, len);
	mov R2,R22
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R28
	subi R18,254  ; offset = 2
	sbci R19,255
	movw R16,R12
	add R16,R10
	adc R17,R11
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _eepromRead
	.dbline 839
;       offset += EE_VALUE_OFFSET + len;
	mov R24,R22
	clr R25
	adiw R24,3
	add R10,R24
	adc R11,R25
	.dbline 841
; 
;       if (param)
	cpi R20,0
	cpc R20,R21
	breq L190
X70:
	.dbline 842
;       {
	.dbline 843
;          readParamValue(param, buffer, len);
	std y+0,R22
	movw R18,R28
	subi R18,254  ; offset = 2
	sbci R19,255
	movw R16,R20
	xcall _readParamValue
	.dbline 844
;          cprintf("%d.%d ", param->tag >> 8, param->tag & 0xff);
	movw R30,R20
	adiw R30,4
	elpm R20,Z+
	elpm R21,Z
	movw R24,R20
	andi R25,0
	std y+1,R25
	std y+0,R24
	movw R18,R20
	mov R18,R19
	clr R19
	ldi R16,<L192
	ldi R17,>L192
	xcall _cprintf
	.dbline 845
;       }
L190:
	.dbline 846
;    }
L188:
	.dbline 833
	cp R10,R14
	cpc R11,R15
	brsh X72
	xjmp L187
X72:
X71:
	.dbline 847
;    cprintf("\n");
	ldi R16,<L193
	ldi R17,>L193
	xcall _cprintf
	.dbline -2
L185:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,63
	adiw R28,6  ; offset = 258
	xjmp pop_xgsetF0FC
	.dbsym r tag 20 i
	.dbsym r len 22 c
	.dbsym r param 20 pkS[sParam]
	.dbsym l ix 3 i
	.dbsym r datalen 14 i
	.dbsym l buffer 2 A[256:256]c
	.dbsym r base 12 i
	.dbsym r offset 10 i
	.dbsym r bank 20 c
	.dbend
	.dbfunc s loadParams _loadParams fV
	.even
_loadParams:
	.dbline -1
	.dbline 854
; }
; 
; /**
;  *  load parameters from eeprom
;  */
; static void loadParams(void)
; {
	.dbline 855
;    currBank = findLastValidBank();
	xcall _findLastValidBank
	sts _currBank,R16
	.dbline 856
;    if (currBank != EE_INVALID_BANK)
	cpi R16,255
	breq L195
X73:
	.dbline 857
;    {
	.dbline 858
;       bankSeq = readBankSequence(currBank);
	xcall _readBankSequence
	sts _bankSeq+1,R17
	sts _bankSeq,R16
	.dbline 859
;       loadFromBank(currBank);
	lds R16,_currBank
	xcall _loadFromBank
	.dbline 860
;    }
	xjmp L196
L195:
	.dbline 862
;    else
;       bankSeq = -1;
	ldi R24,-1
	ldi R25,-1
	sts _bankSeq+1,R25
	sts _bankSeq,R24
L196:
	.dbline -2
L194:
	.dbline 0 ; func end
	ret
	.dbend
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
L198:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
	.dbfunc e eeSaveTask _eeSaveTask fV
	.dbsym s tick L198 c
;          param -> R10,R11
	.even
_eeSaveTask::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 869
; }
; 
; /**
;  *  task to save the configuration periodically when changed
;  */
; void eeSaveTask(void)
; {
	.dbline 871
;    static uint8 tick = 0;
;    tick++;
	lds R24,L198
	subi R24,255    ; addi 1
	sts L198,R24
	.dbline 873
;    // if we are not currently saving, see if we should start saving
;    if (!savingNow)
	lds R2,_savingNow
	tst R2
	brne L202
X74:
	.dbline 874
;    {
	.dbline 878
; //Ali-Rem      if (tagChanged)
; //Ali-Rem      {
; //Ali-Rem         if (ticksSinceChange == MAX_TICKS_FOR_SAVE)
;             startSaving();
	xcall _startSaving
	.dbline 882
; //Ali-Rem         else
; //Ali-Rem            ticksSinceChange++;
; //Ali-Rem      }
;    }
	xjmp L202
L201:
	.dbline 886
; 
;    // if we are saving and eeprom is ready, store some parameters
;    while (savingNow && isEepromReady())
;    {
	.dbline 887
;       if (saveIndex < numParams)
	lds R2,_numParams
	lds R3,_numParams+1
	lds R4,_saveIndex
	lds R5,_saveIndex+1
	cp R4,R2
	cpc R5,R3
	brsh L204
X75:
	.dbline 888
;       {
	.dbline 889
;          Param *param = getParamByIndex(saveIndex);
	movw R16,R4
	xcall _getParamByIndex
	movw R10,R16
	.dbline 890
;          saveParam(param);
	xcall _saveParam
	.dbline 891
;          saveIndex++;
	lds R24,_saveIndex
	lds R25,_saveIndex+1
	adiw R24,1
	sts _saveIndex+1,R25
	sts _saveIndex,R24
	.dbline 892
;       }
	xjmp L205
L204:
	.dbline 894
;       else
;          finishSaving();
	xcall _finishSaving
L205:
	.dbline 895
;    }
L202:
	.dbline 885
	lds R2,_savingNow
	tst R2
	breq L206
X76:
	xcall _isEepromReady
	tst R16
	brne L201
X77:
L206:
	.dbline -2
L197:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r param 10 pkS[sParam]
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-DTSUPMIX\ATMEL\working\v101\M6205\zeuslib\framework\parman.c
_saveBuffer:
	.blkb 256
	.dbsym s saveBuffer _saveBuffer A[256:256]c
_broadcastHandler:
	.blkb 2
	.dbsym s broadcastHandler _broadcastHandler pfV
_listeners:
	.blkb 8
	.dbsym s listeners _listeners A[8:4]pfV
	.area lit(rom, con, rel)
L193:
	.byte 10,0
L192:
	.byte 37,'d,46,37,'d,32,0
L186:
	.byte 'l,'o,'a,'d,'i,'n,'g,32,'f,'r,'o,'m,32,'b,'a,'n
	.byte 'k,32,37,'d,32,40,37,'u,41,58,32,0
L184:
	.byte 's,'a,'v,'e,'d,32,37,'d,32,'b,'y,'t,'e,'s,32,'t
	.byte 'o,32,'e,'e,'p,'r,'o,'m,32,'b,'a,'n,'k,32,37,'d
	.byte 32,40,37,'u,41,10,0
L115:
	.byte 37,'s,10,0
L114:
	.byte 37,50,'d,46,37,45,50,'d,32,37,'s,32,'i,'s,32,0
; }
	.area  func_lit
PL_checkPermission:	.word `_checkPermission
