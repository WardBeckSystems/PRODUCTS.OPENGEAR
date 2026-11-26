#line 55 "C:\iccv7avr\include\macros.h"
void _StackCheck(void);
void _StackOverflowed(char);

#line 15 "C:\iccv7avr\include\stdlib.h"
typedef unsigned int size_t;
























char *ftoa(float f, int *status);

int abs(int);
double atof(const char *);
int atoi(const char *);
long atol(const char *);
int rand(void);
void srand(unsigned);
long strtol(const char *, char **, int);
unsigned long strtoul(const char *, char **, int);


char *ltoa(char *buf, long i, int base);
char *itoa(char *buf, int i, int base);
char *ultoa(char *buf, unsigned long i, int base);
char *utoa(char *buf, unsigned i, int base);










void abort(void);
void *calloc(size_t, size_t);
void exit(int);
void free(void *);
void *malloc(size_t);
void *realloc(void *, size_t);


void _NewHeap(void *start, void *end);
#line 3 "C:\iccv7avr\include\stdarg.h"
typedef char *va_list;

#line 10 "C:\iccv7avr\include\stdio.h"
#pragma device_specific_function putchar getchar






int getchar(void);
int putchar(char);
char *gets(char *);
int puts(const char *);
int printf(const char *, ...);
int vprintf(const char *, va_list va);
int sprintf(char *, const char *, ...);
int vsprintf(char *, const char *, va_list va);

int scanf(const char *, ...);
int vscanf(const char *, va_list va);
int sscanf(char *, const char *, ...);
int vsscanf(char *, const char *, va_list va);






int cputs(__flash char *);
int cscanf(__flash char *, ...);
int csscanf(char *, __flash char *, ...);
int cprintf(__flash char *, ...);
int csprintf(char *, __flash char *, ...);
#line 27 "C:\iccv7avr\include\string.h"
void *memcpy(void *, const void *, size_t);
void *memset(void *, int, size_t);
void *memchr(void *, int, size_t);
int memcmp(void *, void *, size_t);
void *memmove(void *, const void *, size_t);

char *strchr(const char *, int);
int strcoll(const char *, const char *);
size_t strcspn(const char *, const char *);
char *strncat(char *, const char *, size_t);
int strncmp(const char *, const char *, size_t);
char *strncpy(char *, const char *, size_t);
char *strpbrk(const char *, const char *);
char *strrchr(const char *, int);
size_t strspn(const char *, const char *);
char *strstr(const char *, const char *);


char *strtok(char *, const char *);


size_t strlen(const char *);
char *strcpy(char *, const char *);
int strcmp(const char *, const char *);
char *strcat(char *, const char *);


size_t cstrlen(__flash char *cs);
char *cstrcpy(char *, __flash char *cs);
char *cstrncpy(char *, __flash char *cs, size_t);
int cstrcmp(__flash char *cs, char *);
char *cstrcat(char *, __flash char *);





void *cmemcpy(void *, __flash void *, size_t);
void *cmemchr(__flash void *, int, size_t);
int cmemcmp(__flash void *, void *, size_t);
char *cstrncat(char *, __flash char *cs, size_t);
int cstrncmp(__flash char *cs, char *, size_t);
size_t cstrcspn(char *, __flash char *cs);
size_t cstrspn(char *, __flash char *cs);
char *cstrstr(char *, __flash char *cs);
char *cstrpbrk(char *, __flash char *cs);



void *cmemcpyx(void *, __flash void *, size_t);
void *cmemchrx(__flash void *, int, size_t);
int cmemcmpx(__flash void *, void *, size_t);
char *cstrcatx(char *, __flash char *);
char *cstrncatx(char *, __flash char *, size_t);
int cstrcmpx(__flash char *cs, char *i);
int cstrncmpx(__flash char *cs, char *i, size_t);
char *cstrcpyx(char *, __flash char *cs);
char *cstrncpyx(char *, __flash char *cs, size_t);
size_t cstrcspnx(char *, __flash char *cs);
size_t cstrlenx(__flash char *cs);
size_t cstrspnx(char *, __flash char *cs);
char *cstrstrx(char *, __flash char *cs);
char *cstrpbrkx(char *, __flash char *cs);
char *cstrtok(char *, __flash char *);
#line 69 "C:\OGP_SDK\ZTC-8399\zeuslib\common\adclib.h"
void adcInit(void);

unsigned int getAdcValue(unsigned char channel);

unsigned int getAdcBin(unsigned char channel);

unsigned char getAdcLetter(unsigned char channel);

unsigned char getSlotID(void);

int getRearModuleType(void);

int getOptionCardType(void);








int getBoardType(void);
int getBoardIssue(void);
int getBoardRevision(void);

#line 66 "C:\OGP_SDK\ZTC-8399\zeuslib\common\types.h"
typedef unsigned char uchar;
typedef unsigned char uint8;
typedef unsigned int uint16;
typedef unsigned long uint32;
typedef signed char int8;
typedef signed int int16;
typedef signed long int32;
typedef unsigned char boolean;


typedef unsigned char UCHAR;
typedef unsigned char UINT8;
typedef unsigned int UINT16;
typedef unsigned long UINT32;
typedef signed char INT8;
typedef signed int INT16;
typedef signed long INT32;
typedef unsigned char BOOLEAN;


typedef unsigned char INT8U; 
typedef signed char INT8S; 
typedef unsigned short INT16U; 
typedef signed short INT16S; 
typedef unsigned long INT32U; 
typedef signed long INT32S; 


typedef uint16 ObjectID;


typedef struct sNamedOid
{
 ObjectID oid;
 const char* name;
};
typedef const struct sNamedOid NamedOid;


typedef void (*ActionFunc)(void);

#line 57 "C:\OGP_SDK\ZTC-8399\zeuslib\common\checkarg.h"
void flagUnusedArguments(int argc, char* argv[]);


void flagUnusedArgument(int argc);

#line 55 "C:\OGP_SDK\ZTC-8399\zeuslib\common\clock.h"
typedef struct
{
 unsigned long seconds;
 long micros;
} clock_t;




void clockInit(void);


void setClock(unsigned long time);


unsigned long getClock(void);


unsigned long getUpTime(void);


unsigned char getSecond(void);


unsigned int getTickCount(void);


void setTickHandler(ActionFunc handler);


void updateClock(void);


clock_t *getSystemTime(clock_t* info);


clock_t *getElapsedTime(clock_t* timer, clock_t* start);

#line 50 "C:\OGP_SDK\ZTC-8399\zeuslib\common\command.h"
typedef void (*MenuHandler)(int argc, char* argv[]);


typedef void (*UploadHandler)(char* line);


typedef struct sMenuItem
{
 MenuHandler handler;
 const char* name;
 const char* description;
} MenuItem;




void initCliMenu(const MenuItem *menuItems, char numItems);




void setUploadHandler(UploadHandler handler);




void showCliMenu(void);




void showPrompt(void);




void processLine(char* line);

#line 52 "C:\OGP_SDK\ZTC-8399\zeuslib\common\gearos.h"
typedef void (*TaskHandler)(void);
typedef void (*InitHandler)(uint8 taskid);

typedef struct
{
 uint16 signal : 1;
 uint16 reserved : 7;
} OsEvent;

typedef struct
{
 InitHandler init;
 TaskHandler run;
 OsEvent event;
} OsTask;




void osInit(OsTask *tasklist, uint8 numtasks);


void osSetIdleTask(TaskHandler settask);


void osSignal(uint8 task);


uint8 osGetTaskID(TaskHandler task);


void osRun(void);

#line 49 "C:\OGP_SDK\ZTC-8399\zeuslib\common\menufun.h"
void showTime(void);


void setTime(int argc, char* argv[]);


void showADC(int argc, char* argv[]);


void setVerbosity(int argc, char* argv[]);


void showInfo(int argc, char *argv[]);


void showVersion(int argc, char* argv[]);


void displayMem(int argc, char *argv[]);


void pokeMem(int argc, char *argv[]);


void showCanErr(int argc, char* argv[]);

#line 52 "C:\OGP_SDK\ZTC-8399\zeuslib\common\ogp.h"
typedef void (*OgpHandler)(unsigned char source, 
 unsigned char dest, 
 unsigned char msg, 
 unsigned int len, 
 unsigned char *data); 


void setOgpLocalAddr(unsigned char addr);


unsigned char getOgpLocalAddr(void);


boolean isOgpLocalAddr(unsigned char addr);


void setOgpSender(OgpHandler txHandler);


void ogpInit(unsigned char addr, OgpHandler handler);


void ogpSendMessage(unsigned char dest, 
 unsigned char msg,
 unsigned int len, 
 unsigned char *data);


void ogpSendReply(unsigned char dest, 
 unsigned char msg,
 unsigned int len, 
 unsigned char* data,
 unsigned char rc);


void ogpSendErrorMessage(unsigned char dest,
 unsigned char msg,
 unsigned char rc);


void ogpSendTrap(unsigned char *content, unsigned int len);


void ogpSendRestartTrap(void);

#line 58 "C:\OGP_SDK\ZTC-8399\zeuslib\common\product.h"
char* getSupplierName(char* buffer);


char* getHardwareType(char* buffer);


char* getProductType(char* buffer);


char* getSerialNumber(char* buffer);


char* getMibBaseOid(char* buffer);


char* getProductName(char* buffer);


char* getCardDescriptor(char* buffer);


char* getSoftwareRevString(char* buffer);


boolean isSupportedUpgrade(unsigned char type);


void setBaseProductInfo(const char* supplier,
 const char* product,
 const char* descriptor,
 const char* mibOid,
 uint8 upgradeTypes);
#line 49 "C:\OGP_SDK\ZTC-8399\zeuslib\common\stackchk.h"
void initStackCheck(void);


void runStackCheck(void);


int getStackMargin(void);

#line 59 "C:\OGP_SDK\ZTC-8399\zeuslib\common\timers.h"
typedef struct sTaskTimer
{
 TaskHandler task; 
 uint8 taskid; 
 uint16 ticks; 
 uint16 countdown; 
} TaskTimer;

typedef struct sOneShot
{
 uint16 countdown; 
 ActionFunc action; 
 struct sOneShot *next; 
} OneShot;


void initTaskTimers(TaskTimer *timers, uint8 numTimers);


void resetTaskTimer(uint8 taskid);


void startOneShot(OneShot *timer, ActionFunc action, uint16 millis);


void spinDelay(uint16 micros);

#line 62 "C:\OGP_SDK\ZTC-8399\zeuslib\common\wdgavr.h"
void wdgDisable(void);


void wdgEnable(char interval);


void wdgPing(void);

#line 51 "C:\OGP_SDK\ZTC-8399\zeuslib\framework\cansetup.h"
void setupCan(void);


void rxParamReport(uint8 source, uint8 dest, uint8 msg, uint16 len,
 unsigned char *data);



void rxOgpTime (uint8 source, uint8 dest, uint8 msg, uint16 len,
 unsigned char *data);
#line 49 "C:\OGP_SDK\ZTC-8399\application\adctest.h"
void showSlotAndCurrent(void);


void showRawAdc(void);


void showAvgPower(void);


void showSlotID(void);


void printAdcReport(void);

#line 49 "C:\OGP_SDK\ZTC-8399\application\cmdfuncs.h"
void doS2P(int argc, char* argv[]);


void showText(int argc, char* argv[]);


void showTemp(int argc, char* argv[]);


void setLed(int argc, char* argv[]);


void setDelay(int argc, char* argv[]);


void getSetDelay(int argc, char* argv[]);

#line 51 "C:\OGP_SDK\ZTC-8399\application\stattest.h"
void setReport(int argc, char* argv[]);


void runStatusTest(void);


void stopStatusTest(void);


void runErrorTest(void);


void stopErrorTest(void);


void sendStatusReport(void);

#line 53 "C:\OGP_SDK\ZTC-8399\application\testfunc.h"
void doTestFunction(void);

#line 50 "C:\OGP_SDK\ZTC-8399\zeuslib\params\param.h"
typedef uint8 (*AccessFunc)(void);


typedef const struct sParam
{
 const char *name; 
 uint16 oid; 
 uint16 tag; 
 AccessFunc access; 
 uint8 precision; 
 uint8 widget; 

 const struct sParamType *impl; 
 const void* data; 
} Param;


typedef uint8 (*WriteDescriptor)(Param *param, char* buffer);


typedef boolean (*ReadParamValue)(Param *param, char* buffer, uint8 len);


typedef uint8 (*WriteParamValue)(Param *param, char* buffer);


typedef boolean (*ReadParamElement)(Param *param, uint8 index, char* buffer, uint8 len);


typedef uint8 (*WriteParamElement)(Param *param, uint8 index, char* buffer);


typedef void (*SetParamRelative)(Param *param, int delta);


typedef void (*SetParamDefault)(Param *param);


typedef char* (*ParamToString)(Param *param, char *buffer);


typedef uint8 (*GetParamSize)(Param *param);



typedef const struct sParamType
{
 WriteDescriptor writeDesc; 
 ReadParamValue readValue; 
 WriteParamValue writeValue; 
 ReadParamElement readElement; 
 WriteParamElement writeElement; 
 SetParamRelative adjustValue; 
 SetParamDefault setDefault; 
 ParamToString toString; 
 GetParamSize getSize; 
 int type; 
} ParamType;


char* getParamName(Param* param, char* buff);


char* getParamString(Param* param, char* buff);


boolean readParamValue(Param* param, char* buffer, uint8 len);


uint8 writeParamValue(Param *param, char* buffer);


boolean readParamElement(Param* param, uint8 index, char* buffer, uint8 len);


uint8 writeParamElement(Param *param, uint8 index, char* buffer);


void setParamToDefault(Param* param);


void setParamRelative(Param* param, int delta);


uint8 getParamSize(Param* param);


uint8 getParamType(Param* param);


uint8 writeParamDescriptor(Param *param, char* buffer);

#line 51 "C:\OGP_SDK\ZTC-8399\zeuslib\params\extobj.h"
typedef const struct sExternalObj
{
 uint16 oid; 
 const struct sExternalObjType *impl; 
 uint16 len; 
 const void* data; 
} ExternalObj;


typedef uint16 (*WriteObjPart)(ExternalObj *obj, uint16 *part, 
 char* buffer, uint16 len);


typedef const struct sExternalObjType
{
 uint16 type; 
 WriteObjPart writePart; 
} ExternalObjType;


uint16 writeExternalObj(ExternalObj *obj, uint16 *part,
 char* buffer, uint16 len);

#line 61 "C:\OGP_SDK\ZTC-8399\application\testparams.h"
extern Param productViewParam;
extern Param supplierViewParam;

extern Param fracParam;
extern Param resetFracParam;
extern Param cardNameParam;

extern Param powerWatts;
extern Param loadCurrent;
extern Param logicCurrent;
extern Param tempSensor1;
extern Param tempSensor2;
extern Param tempSensor3;
extern Param tempSensor4;

extern Param refStatus1;
extern Param refStatus2;
extern Param bootCountParam;
extern Param outputChanParam;

extern Param horzTabParam;
extern Param vertTabParam;
extern Param radioTabParam;
extern Param separatorParam1;
extern Param separatorParam2;
extern Param separatorParam3;
extern Param separatorParam4;
extern Param separatorParam5;
extern Param separatorParam6;


extern Param simpsonParam;
extern Param vRadioParam;
extern Param hRadioParam;
extern Param checkBoxParam;
extern Param toggleParam;
extern Param checkViewParam;
extern Param toggleViewParam;


extern Param horzHeaderParam;
extern Param vertHeaderParam;
extern Param radioHeaderParam;
extern Param sourceParam;
extern Param delayParam;
extern Param gainParam;
extern Param invertParam;
extern Param destParam;
extern Param radioSrcParam;
extern Param transSelectParam;
extern Param transViewParam;


extern Param hideParam;
extern Param loginParam;
extern Param featureParam;


extern Param floatHeaderParam;
extern Param intHeaderParam;
extern Param ipHeaderParam;
extern Param floatTextParam;
extern Param floatHorzParam;
extern Param floatVertParam;
extern Param floatSpinParam;
extern Param intTextParam;
extern Param intHorzParam;
extern Param intVertParam;
extern Param intSpinParam;
extern Param ipAddressParam;
extern Param ipAddressArrayParam;


extern Param simpsonParamRO;
extern Param sourceParamRO;
extern Param invertParamRO;
extern Param delayParamRO;


extern Param floatVertParamAlt;
extern Param intVertParamAlt;
extern Param radioHeaderParamAlt;
extern Param radioSrcParamAlt;


extern Param floatHorzParamExt;
extern Param vRadioParamExt;
extern Param outputChanParamExt;


extern Param menuSelectParam;
extern Param paramSelectParam;


extern ExternalObj outputChoiceObj;
extern ExternalObj gainRangeObj;
extern ExternalObj contentChoiceObj;
extern ExternalObj mainSWDownloadObj;


extern Param hlabHeaderParam;
extern Param vlabHeaderParam;
extern Param a1ArrayParam;
extern Param a2ArrayParam;
extern Param a3ArrayParam;
extern Param tabhParam;
extern Param tabvParam;
extern Param chanNameStrParam;
extern Param chanNameStrVerParam;
extern Param chanNameStrVerHiddenParam;
extern Param vertHeaderUpdateParam;
extern Param vertTabUpdateParam;
extern Param textAreaSourceParam;


extern Param intProgParam;
extern Param floatProgParam;


extern Param richSourceParam;
extern Param iconSourceParam;
extern Param richParam;
extern Param iconParam;
extern Param urlParam;

extern Param fanDoorParam;


extern Param fileDownloadParam;


extern Param dataSafeSetDelayParam;
extern Param dataSafeSetStartParam;
extern Param dataSafeSetStopParam;
extern Param dataSafeSwVerParam;

extern Param psbTestParam;

void incrementBootCount(void);
void trimRadio(void);
void trimAzimuth(void);
void setFanDoorState (int state);

void setDataSafeSetDelay(int val_i);
int getDataSafeSetDelay(void);

#line 49 "C:\OGP_SDK\ZTC-8399\application\temptest.h"
void cycleTemperature(void);


void showMaxTemperature(void);


void showTemperature1(void);


void showTemperature2(void);


void showTemperature3(void);


void showTemperature4(void);


void printTemperatureReport(void);

#line 53 "C:\OGP_SDK\ZTC-8399\application\vsync.h"
void syncInit(uint8 id);


void syncTest(void);


void printSyncReport(void);


int getRef1Type(void);


int getRef2Type(void);

#line 58 "C:\OGP_SDK\ZTC-8399\application\ztcmenus.h"
void initMenus(void);


void setExtraEnabled(boolean setting);


boolean isExtraEnabled(void);


int getMenuSelect(void);


void setMenuSelect(int value);

#line 50 "C:\OGP_SDK\ZTC-8399\application\ztcmib.h"
void initZtcMib(void);

#line 49 "C:\OGP_SDK\ZTC-8399\application\ztcparams.h"
void initParams(void);


void selectParamTable(int select);

#line 49 "C:\OGP_SDK\ZTC-8399\application\ztcstatus.h"
void initZtcMonitor(void);

#line 49 "C:\OGP_SDK\ZTC-8399\application\ztctasks.h"
void initZtcTasks(void);

#line 85 "C:\OGP_SDK\ZTC-8399\application\ZTC8399.c"
const MenuItem menu[] =
{
 { &showVersion, "ver", "show the software version" },
 { showInfo, "info", "display product info" },
 { &showADC, "adc", "sample the ADC" },
 { &setTime, "time", "show the current time" },
 { &showTemp, "temp", "display temperature readings" },
 { &setLed, "led", "turn leds on or off" },
 { &setReport, "report", "toggle status reporting on or off" },
 { &showText, "text", "display text on LED display" },
 { &doS2P, "s2p", "output a value on the shift register" },
 { &pokeMem, "poke", "set a value in memory" },
 { &displayMem, "dump", "display memory content" },
 { &showCanErr, "canerr", "display CAN error count (0 to clear)" },
 { &setDelay, "sdly", "set the data safe set delay" },
 { &getSetDelay, "gdly", "get the data safe set delay" },
};



void initPorts(void)
{
 (*(volatile unsigned char *)0x21) = 0;
 (*(volatile unsigned char *)0x24) = 0;
 (*(volatile unsigned char *)0x27) = 0;
 (*(volatile unsigned char *)0x2a) = 0;
 (*(volatile unsigned char *)0x2d) = 0;
 (*(volatile unsigned char *)0x30) = 0;
 (*(volatile unsigned char *)0x33) = 0;
 (*(volatile unsigned char *)0x34) = 0;
}


void main(void)
{
 (*(volatile unsigned char *)0x5B) = 0;


 wdgEnable(6);


 initPorts();
 ((*(volatile unsigned char *)0x33) |= (1 << (4)));


 clockInit();


 setupCan();


 asm("sei");


 setBaseProductInfo("Ross Video Ltd.",
 "ZTC-8399",
 "Zeus Test Card",
 "27399.1.1.15",
 (1 << (0)));


 initParams();
 incrementBootCount();


 initMenus();


 initZtcMib();


 initZtcMonitor();


 initCliMenu(menu, (sizeof(menu)/sizeof(MenuItem)));
 initStackCheck();
 showVersion(0, 0);


 initZtcTasks();


 ((*(volatile unsigned char *)0x33) |= (1 << (3)));


 ogpSendRestartTrap();


 osRun();
}
