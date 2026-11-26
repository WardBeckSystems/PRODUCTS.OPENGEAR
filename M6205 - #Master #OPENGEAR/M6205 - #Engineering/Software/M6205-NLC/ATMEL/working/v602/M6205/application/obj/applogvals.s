	.module applogvals.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\applogvals.c
	.dbfunc e getTimeStamp _getTimeStamp fpc
;              i -> R20
;         buffer -> R16,R17
	.even
_getTimeStamp::
	st -y,R20
	.dbline -1
	.dbline 31
; #include <stdio.h>
; #include <string.h>
; 
; #include "common/product.h"
; 
; #include "params/stringlogval.h"
; #include "params/paramdef.h"
; #include "params/int32logval.h"
; #include "params/floatlogval.h"
; #include "params/voidlogval.h"
; #include "params/int8logval.h"
; 
; #include "framework/logman.h"
; #include "framework/parman.h"
; 
; #include "logaddrs.h"
; #include "boardtype.h"
; #include "settings.h"
; #include "sigstat.h"
; #include "dboids.h"
; 
; #ifdef NLC_LOG
; 
; /*****************************************************************************/
; //Time Stamp
; #define TIME_STAMP_LEN			8
; 
; static char timeStamp[TIME_STAMP_LEN];
; 
; char* getTimeStamp(char* buffer)
; {
	.dbline 34
;    char i;
;    
;    for (i = 0; i < TIME_STAMP_LEN; i++)
	clr R20
	xjmp L5
L2:
	.dbline 35
;       buffer[i] = timeStamp[i];
	ldi R24,<_timeStamp
	ldi R25,>_timeStamp
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	mov R30,R20
	clr R31
	add R30,R16
	adc R31,R17
	std z+0,R2
L3:
	.dbline 34
	inc R20
L5:
	.dbline 34
	cpi R20,8
	brlo L2
X0:
	.dbline 37
;    
;    return buffer;
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r buffer 16 pc
	.dbend
	.dbfunc e setTimeStamp _setTimeStamp fV
;              i -> R10
;            len -> R18
;         newval -> R16,R17
	.even
_setTimeStamp::
	st -y,R10
	.dbline -1
	.dbline 41
; }
; 
; void setTimeStamp(char* newval, uint8 len)
; {
	.dbline 44
;    char i;
;    
;    if (len > TIME_STAMP_LEN)
	ldi R24,8
	cp R24,R18
	brsh L7
X1:
	.dbline 45
;       len = TIME_STAMP_LEN;
	ldi R18,8
L7:
	.dbline 47
; 	  
;    for (i = 0; i < len; i++)
	clr R10
	xjmp L12
L9:
	.dbline 48
;       timeStamp[i] = newval[i];
	mov R30,R10
	clr R31
	add R30,R16
	adc R31,R17
	ldd R2,z+0
	ldi R24,<_timeStamp
	ldi R25,>_timeStamp
	mov R30,R10
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
L10:
	.dbline 47
	inc R10
L12:
	.dbline 47
	cp R10,R18
	brlo L9
X2:
	.dbline -2
L6:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r i 10 c
	.dbsym r len 18 c
	.dbsym r newval 16 pc
	.dbend
	.area lit(rom, con, rel)
_timeStampVoidLogVal:
	.word L13
	.byte 8
	.word PL_getTimeStamp
	.word PL_setTimeStamp
	.dbstruct 0 7 sVoidLogVal
	.dbfield 0 dval pkc
	.dbfield 2 maxlen c
	.dbfield 3 get pfpc
	.dbfield 5 set pfV
	.dbend
	.dbsym s timeStampVoidLogVal _timeStampVoidLogVal kS[sVoidLogVal]
_timeStampLogVal::
	.byte 1
	.word _voidLogValType
	.word _timeStampVoidLogVal
	.dbstruct 0 6 sLogValType
	.dbfield 0 readValue pfc
	.dbfield 2 writeValue pfc
	.dbfield 4 getSize pfc
	.dbend
	.dbstruct 0 5 sLogVal
	.dbfield 0 addr c
	.dbfield 1 impl pkS[sLogValType]
	.dbfield 3 data pkV
	.dbend
	.dbsym e timeStampLogVal _timeStampLogVal kS[sLogVal]
_cardNameStringLogVal:
	.word L14
	.byte 16
	.word PL_getProductName
	.word 0
	.dbstruct 0 7 sStringLogVal
	.dbfield 0 dval pkc
	.dbfield 2 maxlen c
	.dbfield 3 get pfpc
	.dbfield 5 set pfV
	.dbend
	.dbsym s cardNameStringLogVal _cardNameStringLogVal kS[sStringLogVal]
_cardNameLogVal::
	.byte 2
	.word _stringLogValType
	.word _cardNameStringLogVal
	.dbsym e cardNameLogVal _cardNameLogVal kS[sLogVal]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\applogvals.c
	.dbfunc e getCardId _getCardId fpc
;         buffer -> R10,R11
	.even
_getCardId::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 91
; }
; 
; 
; static VoidLogVal timeStampVoidLogVal =
; {
;    "12345678",	   			    //dval
;    TIME_STAMP_LEN,				//maxlen
;    getTimeStamp,				//get
;    setTimeStamp,  				//set
; };
; 
; LogVal timeStampLogVal =
; {
;    TIME_STAMP_LOG_ADDR,		//address
;    &voidLogValType,   		//type
;    &timeStampVoidLogVal,	//type-specific data		
; };
; 
; /*****************************************************************************/
; //Name of Card
; static StringLogVal cardNameStringLogVal =
; {
;    "card", 					//dval
;    16,						//maxlen
;    getProductName,			//get
;    NULL,  					//set
; };
; 
; LogVal cardNameLogVal =
; {
;    CARD_NAME_LOG_ADDR, 		//address
;    &stringLogValType,   	//type
;    &cardNameStringLogVal,	//type-specific data		
; };
; 
; /*****************************************************************************/
; //Identifier of Card
; #define MAX_ID_LEN				32
; 
; static char cardId[MAX_ID_LEN];
; 
; char* getCardId(char* buffer)
; {
	.dbline 92
;    strcpy(buffer, cardId);
	ldi R18,<_cardId
	ldi R19,>_cardId
	movw R16,R10
	xcall _strcpy
	.dbline 93
;    return buffer;
	movw R16,R10
	.dbline -2
L15:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r buffer 10 pc
	.dbend
	.dbfunc e setCardId _setCardId fV
;         newval -> R10,R11
	.even
_setCardId::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 97
; }
; 
; void  setCardId(char* newval)
; {
	.dbline 98
;    strcpy(cardId, newval);
	movw R18,R10
	ldi R16,<_cardId
	ldi R17,>_cardId
	xcall _strcpy
	.dbline 99
;    reportParamValue(OID_NLC_LOG_ID);
	ldi R16,3938
	ldi R17,15
	xcall _reportParamValue
	.dbline -2
L16:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r newval 10 pc
	.dbend
	.area lit(rom, con, rel)
_cardIdStringLogVal:
	.word L17
	.byte 32
	.word PL_getCardId
	.word PL_setCardId
	.dbsym s cardIdStringLogVal _cardIdStringLogVal kS[sStringLogVal]
_cardIdLogVal::
	.byte 3
	.word _stringLogValType
	.word _cardIdStringLogVal
	.dbsym e cardIdLogVal _cardIdLogVal kS[sLogVal]
_cardTypeInt8LogVal:
	.byte 1
	.word 0
	.word 0
	.dbstruct 0 5 sInt8LogVal
	.dbfield 0 dval C
	.dbfield 1 get pfC
	.dbfield 3 set pfV
	.dbend
	.dbsym s cardTypeInt8LogVal _cardTypeInt8LogVal kS[sInt8LogVal]
_cardTypeLogVal::
	.byte 4
	.word _int8LogValType
	.word _cardTypeInt8LogVal
	.dbsym e cardTypeLogVal _cardTypeLogVal kS[sLogVal]
_outLoud5FloatLogVal:
	.word 0x0,0x0
	.word PL_getNlcOutShortAvg
	.word 0
	.dbstruct 0 8 sFloatLogVal
	.dbfield 0 dval D
	.dbfield 4 get pfD
	.dbfield 6 set pfV
	.dbend
	.dbsym s outLoud5FloatLogVal _outLoud5FloatLogVal kS[sFloatLogVal]
_outLoud5LogVal::
	.byte 5
	.word _floatLogValType
	.word _outLoud5FloatLogVal
	.dbsym e outLoud5LogVal _outLoud5LogVal kS[sLogVal]
_outPeak5FloatLogVal:
	.word 0x0,0x0
	.word PL_getNlcOutTruePeak
	.word 0
	.dbsym s outPeak5FloatLogVal _outPeak5FloatLogVal kS[sFloatLogVal]
_outPeak5LogVal::
	.byte 6
	.word _floatLogValType
	.word _outPeak5FloatLogVal
	.dbsym e outPeak5LogVal _outPeak5LogVal kS[sLogVal]
_outLoud2FloatLogVal:
	.word 0x0,0x0
	.word PL_getNlcAuxOutShortAvg
	.word 0
	.dbsym s outLoud2FloatLogVal _outLoud2FloatLogVal kS[sFloatLogVal]
_outLoud2LogVal::
	.byte 7
	.word _floatLogValType
	.word _outLoud2FloatLogVal
	.dbsym e outLoud2LogVal _outLoud2LogVal kS[sLogVal]
_outPeak2FloatLogVal:
	.word 0x0,0x0
	.word PL_getNlcAuxOutTruePeak
	.word 0
	.dbsym s outPeak2FloatLogVal _outPeak2FloatLogVal kS[sFloatLogVal]
_outPeak2LogVal::
	.byte 8
	.word _floatLogValType
	.word _outPeak2FloatLogVal
	.dbsym e outPeak2LogVal _outPeak2LogVal kS[sLogVal]
_inLoud5FloatLogVal:
	.word 0x0,0x0
	.word PL_getNlcInShortAvg
	.word 0
	.dbsym s inLoud5FloatLogVal _inLoud5FloatLogVal kS[sFloatLogVal]
_inLoud5LogVal::
	.byte 9
	.word _floatLogValType
	.word _inLoud5FloatLogVal
	.dbsym e inLoud5LogVal _inLoud5LogVal kS[sLogVal]
_inPeak5FloatLogVal:
	.word 0x0,0x0
	.word PL_getNlcInTruePeak
	.word 0
	.dbsym s inPeak5FloatLogVal _inPeak5FloatLogVal kS[sFloatLogVal]
_inPeak5LogVal::
	.byte 10
	.word _floatLogValType
	.word _inPeak5FloatLogVal
	.dbsym e inPeak5LogVal _inPeak5LogVal kS[sLogVal]
_inLoud2FloatLogVal:
	.word 0x0,0x0
	.word PL_getNlcAuxInShortAvg
	.word 0
	.dbsym s inLoud2FloatLogVal _inLoud2FloatLogVal kS[sFloatLogVal]
_inLoud2LogVal::
	.byte 11
	.word _floatLogValType
	.word _inLoud2FloatLogVal
	.dbsym e inLoud2LogVal _inLoud2LogVal kS[sLogVal]
_inPeak2FloatLogVal:
	.word 0x0,0x0
	.word PL_getNlcAuxInTruePeak
	.word 0
	.dbsym s inPeak2FloatLogVal _inPeak2FloatLogVal kS[sFloatLogVal]
_inPeak2LogVal::
	.byte 12
	.word _floatLogValType
	.word _inPeak2FloatLogVal
	.dbsym e inPeak2LogVal _inPeak2LogVal kS[sLogVal]
_correction5FloatLogVal:
	.word 0x0,0x0
	.word PL_getNlcOutCorrection
	.word 0
	.dbsym s correction5FloatLogVal _correction5FloatLogVal kS[sFloatLogVal]
_correction5LogVal::
	.byte 13
	.word _floatLogValType
	.word _correction5FloatLogVal
	.dbsym e correction5LogVal _correction5LogVal kS[sLogVal]
_compression5FloatLogVal:
	.word 0x0,0x0
	.word PL_getNlcOutCompression
	.word 0
	.dbsym s compression5FloatLogVal _compression5FloatLogVal kS[sFloatLogVal]
_compression5LogVal::
	.byte 14
	.word _floatLogValType
	.word _compression5FloatLogVal
	.dbsym e compression5LogVal _compression5LogVal kS[sLogVal]
_correction2FloatLogVal:
	.word 0x0,0x0
	.word PL_getNlcAuxOutCorrection
	.word 0
	.dbsym s correction2FloatLogVal _correction2FloatLogVal kS[sFloatLogVal]
_correction2LogVal::
	.byte 15
	.word _floatLogValType
	.word _correction2FloatLogVal
	.dbsym e correction2LogVal _correction2LogVal kS[sLogVal]
_compression2FloatLogVal:
	.word 0x0,0x0
	.word PL_getNlcAuxOutCompression
	.word 0
	.dbsym s compression2FloatLogVal _compression2FloatLogVal kS[sFloatLogVal]
_compression2LogVal::
	.byte 16
	.word _floatLogValType
	.word _compression2FloatLogVal
	.dbsym e compression2LogVal _compression2LogVal kS[sLogVal]
_appLogVals::
	.word _timeStampLogVal
	.word _cardNameLogVal
	.word _cardIdLogVal
	.word _cardTypeLogVal
	.word _outLoud5LogVal
	.word _outPeak5LogVal
	.word _outLoud2LogVal
	.word _outPeak2LogVal
	.word _inLoud5LogVal
	.word _inPeak5LogVal
	.word _inLoud2LogVal
	.word _inPeak2LogVal
	.word _correction5LogVal
	.word _compression5LogVal
	.word _correction2LogVal
	.word _compression2LogVal
	.dbsym e appLogVals _appLogVals A[32:16]kpkS[sLogVal]
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\applogvals.c
	.dbfunc e initLogVals _initLogVals fV
	.even
_initLogVals::
	.dbline -1
	.dbline 352
; }
; 
; static StringLogVal cardIdStringLogVal =
; {
;    "id", 					//dval
;    MAX_ID_LEN,				//maxlen
;    getCardId,				//get
;    setCardId,  				//set
; };
; 
; LogVal cardIdLogVal =
; {
;    CARD_ID_LOG_ADDR, 		//address
;    &stringLogValType,   	//type
;    &cardIdStringLogVal,	    //type-specific data		
; };
; 
; /*****************************************************************************/
; //Card Type
; static Int8LogVal cardTypeInt8LogVal =
; {
;    0x01,		  		    //dval
;    NULL,					//get
;    NULL,					//set
; };
; 
; LogVal cardTypeLogVal = 
; {
;    CARD_TYPE_LOG_ADDR,      //address
;    &int8LogValType,			//type
;    &cardTypeInt8LogVal,		//type-specific data
; };
; 
; /*****************************************************************************/
; // 5.1 Output Loudness
; static FloatLogVal outLoud5FloatLogVal =
; {
;    0,	   				    //dval
;    getNlcOutShortAvg,	    //get
;    NULL,  				    //set
; };
; 
; LogVal outLoud5LogVal =
; {
;    OUT_LOUD_5_LOG_ADDR,		//address
;    &floatLogValType,   		//type
;    &outLoud5FloatLogVal,	//type-specific data		
; };
; 
; /*****************************************************************************/
; // 5.1 Output Peak
; static FloatLogVal outPeak5FloatLogVal =
; {
;    0,	   				    //dval
;    getNlcOutTruePeak,	    //get
;    NULL,  				    //set
; };
; 
; LogVal outPeak5LogVal =
; {
;    OUT_PEAK_5_LOG_ADDR,		//address
;    &floatLogValType,   		//type
;    &outPeak5FloatLogVal,	//type-specific data		
; };
; 
; /*****************************************************************************/
; // Stereo Output Loudness
; static FloatLogVal outLoud2FloatLogVal =
; {
;    0,	   				    //dval
;    getNlcAuxOutShortAvg,	//get
;    NULL,  				    //set
; };
; 
; LogVal outLoud2LogVal =
; {
;    OUT_LOUD_2_LOG_ADDR,		//address
;    &floatLogValType,   		//type
;    &outLoud2FloatLogVal,	//type-specific data		
; };
; 
; /*****************************************************************************/
; // Stereo Output Peak
; static FloatLogVal outPeak2FloatLogVal =
; {
;    0,	   				    //dval
;    getNlcAuxOutTruePeak,	//get
;    NULL,  				    //set
; };
; 
; LogVal outPeak2LogVal =
; {
;    OUT_PEAK_2_LOG_ADDR,		//address
;    &floatLogValType,   		//type
;    &outPeak2FloatLogVal,	//type-specific data		
; };
; 
; /*****************************************************************************/
; // 5.1 Input Loudness
; static FloatLogVal inLoud5FloatLogVal =
; {
;    0,	   				    //dval
;    getNlcInShortAvg,	    //get
;    NULL,  				    //set
; };
; 
; LogVal inLoud5LogVal =
; {
;    IN_LOUD_5_LOG_ADDR,		//address
;    &floatLogValType,   		//type
;    &inLoud5FloatLogVal,		//type-specific data		
; };
; 
; /*****************************************************************************/
; // 5.1 Input Peak
; static FloatLogVal inPeak5FloatLogVal =
; {
;    0,	   				    //dval
;    getNlcInTruePeak,	    //get
;    NULL,  				    //set
; };
; 
; LogVal inPeak5LogVal =
; {
;    IN_PEAK_5_LOG_ADDR,		//address
;    &floatLogValType,   		//type
;    &inPeak5FloatLogVal,		//type-specific data		
; }; 
; 
; /*****************************************************************************/
; // Stereo Input Loudness
; static FloatLogVal inLoud2FloatLogVal =
; {
;    0,	   				    //dval
;    getNlcAuxInShortAvg,		//get
;    NULL,  				    //set
; };
; 
; LogVal inLoud2LogVal =
; {
;    IN_LOUD_2_LOG_ADDR,		//address
;    &floatLogValType,   		//type
;    &inLoud2FloatLogVal,		//type-specific data		
; };
; 
; /*****************************************************************************/
; // Stereo Input Peak
; static FloatLogVal inPeak2FloatLogVal =
; {
;    0,	   				    //dval
;    getNlcAuxInTruePeak,		//get
;    NULL,  				    //set
; };
; 
; LogVal inPeak2LogVal =
; {
;    IN_PEAK_2_LOG_ADDR,		//address
;    &floatLogValType,   		//type
;    &inPeak2FloatLogVal,		//type-specific data		
; };
; 
; /*****************************************************************************/
; // 5.1 Output Correction
; static FloatLogVal correction5FloatLogVal =
; {
;    0,	   				    //dval
;    getNlcOutCorrection,	    //get
;    NULL,  				    //set
; };
; 
; LogVal correction5LogVal =
; {
;    OUT_CORR_5_LOG_ADDR,		//address
;    &floatLogValType,   		//type
;    &correction5FloatLogVal,	//type-specific data		
; };
; 
; /*****************************************************************************/
; // 5.1 Output Compression
; static FloatLogVal compression5FloatLogVal =
; {
;    0,	   				    //dval
;    getNlcOutCompression,	//get
;    NULL,  				    //set
; };
; 
; LogVal compression5LogVal =
; {
;    OUT_COMP_5_LOG_ADDR,		//address
;    &floatLogValType,   		//type
;    &compression5FloatLogVal,//type-specific data		
; };
; 
; /*****************************************************************************/
; // Stereo Output Correction
; static FloatLogVal correction2FloatLogVal =
; {
;    0,	   				    //dval
;    getNlcAuxOutCorrection,  //get
;    NULL,  				    //set
; };
; 
; LogVal correction2LogVal =
; {
;    OUT_CORR_2_LOG_ADDR,		//address
;    &floatLogValType,   		//type
;    &correction2FloatLogVal,	//type-specific data		
; };
; 
; /*****************************************************************************/
; // Stereo Output Compression
; static FloatLogVal compression2FloatLogVal =
; {
;    0,	   				    //dval
;    getNlcAuxOutCompression,	//get
;    NULL,  				    //set
; };
; 
; LogVal compression2LogVal =
; {
;    OUT_COMP_2_LOG_ADDR,		//address
;    &floatLogValType,   		//type
;    &compression2FloatLogVal,//type-specific data		
; };
; 
; /*****************************************************************************/
; LogVal * const appLogVals[] =
; {
;    &timeStampLogVal,
;    &cardNameLogVal,
;    &cardIdLogVal,
;    &cardTypeLogVal,
;    &outLoud5LogVal,
;    &outPeak5LogVal,
;    &outLoud2LogVal,
;    &outPeak2LogVal,
;    &inLoud5LogVal,
;    &inPeak5LogVal,
;    &inLoud2LogVal,
;    &inPeak2LogVal,
;    &correction5LogVal,
;    &compression5LogVal,
;    &correction2LogVal,
;    &compression2LogVal,
; };
; 
; #define numLogVals (sizeof(appLogVals) / sizeof(LogVal*))
; /*****************************************************************************/
; /**
;  *  initialize all the logvals on boot
;  */
; void initLogVals(void)
; {
	.dbline 353
;    initLogValManager(appLogVals, numLogVals);
	ldi R18,16
	ldi R19,0
	ldi R16,<_appLogVals
	ldi R17,>_appLogVals
	xcall _initLogValManager
	.dbline -2
L18:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\application\applogvals.c
_cardId:
	.blkb 32
	.dbsym s cardId _cardId A[32:32]c
_timeStamp:
	.blkb 8
	.dbsym s timeStamp _timeStamp A[8:8]c
	.area lit(rom, con, rel)
L17:
	.byte 'i,'d,0
L14:
	.byte 'c,'a,'r,'d,0
L13:
	.byte 49,50,51,52,53,54,55,56,0
; }
; /*****************************************************************************/
; #endif
	.area  func_lit
PL_getNlcAuxOutCompression:	.word `_getNlcAuxOutCompression
PL_getNlcAuxOutCorrection:	.word `_getNlcAuxOutCorrection
PL_getNlcOutCompression:	.word `_getNlcOutCompression
PL_getNlcOutCorrection:	.word `_getNlcOutCorrection
PL_getNlcAuxInTruePeak:	.word `_getNlcAuxInTruePeak
PL_getNlcAuxInShortAvg:	.word `_getNlcAuxInShortAvg
PL_getNlcInTruePeak:	.word `_getNlcInTruePeak
PL_getNlcInShortAvg:	.word `_getNlcInShortAvg
PL_getNlcAuxOutTruePeak:	.word `_getNlcAuxOutTruePeak
PL_getNlcAuxOutShortAvg:	.word `_getNlcAuxOutShortAvg
PL_getNlcOutTruePeak:	.word `_getNlcOutTruePeak
PL_getNlcOutShortAvg:	.word `_getNlcOutShortAvg
PL_setCardId:	.word `_setCardId
PL_getCardId:	.word `_getCardId
PL_getProductName:	.word `_getProductName
PL_setTimeStamp:	.word `_setTimeStamp
PL_getTimeStamp:	.word `_getTimeStamp
