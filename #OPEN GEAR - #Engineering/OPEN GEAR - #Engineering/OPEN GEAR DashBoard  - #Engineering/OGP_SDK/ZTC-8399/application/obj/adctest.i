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
#line 55 "C:\iccv7avr\include\macros.h"
void _StackCheck(void);
void _StackOverflowed(char);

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

#line 49 "C:\OGP_SDK\ZTC-8399\application\adctest.h"
void showSlotAndCurrent(void);


void showRawAdc(void);


void showAvgPower(void);


void showSlotID(void);


void printAdcReport(void);

#line 49 "C:\OGP_SDK\ZTC-8399\application\display.h"
void clearDisplay(void);
void writeDisplay(char *data);
void cwriteDisplay(const char *data);
void UpdateDisplay(void);
void ScrollString(const char *msg, char delay);
void WriteDisplayNumber(unsigned int val);

#line 54 "C:\OGP_SDK\ZTC-8399\zeuslib\framework\parmenu.h"
typedef uint8 (*MenuStateFunc)(void);


typedef struct sParamMenu
{
 const char* name; 
 MenuStateFunc getState; 
 const ObjectID *items; 
 const uint8 numItems; 
};
typedef const struct sParamMenu ParamMenu;


typedef struct sMenuGroup
{
 const char* name;
 ParamMenu *menu;
 const uint8 numMenus;
};
typedef const struct sMenuGroup MenuGroup;

#line 67 "C:\OGP_SDK\ZTC-8399\zeuslib\common\board.h"
int getSupplyVoltage(void);





int getCardCurrent(void);





int getRearModuleId(void);











char* getRearModuleName(char* buffer);









void initRearModule(NamedOid* goodRm, int length);

#line 51 "C:\OGP_SDK\ZTC-8399\application\ztcboard.h"
int getLoadCurrent(void);


int getLogicCurrent(void);


int getPowerConsumption(void);

#line 55 "C:\OGP_SDK\ZTC-8399\application\adctest.c"
static unsigned char lastUpdate = 0;




void showSlotAndCurrent(void)
{
 static unsigned char stage = 0; 

 unsigned char now = getSecond(); 
 unsigned int val; 
 char display[12]; 

 if (now != lastUpdate)
 {
 switch (stage)
 {
 case 0:
 csprintf(display, "Slot %2d ", getSlotID());
 break;
 case 1:
 csprintf(display, "Load%4d", getLoadCurrent());
 break;
 case 2:
 csprintf(display, "LDV %4d", getLogicCurrent());
 break;
 case 3:
 val = getSupplyVoltage();
 csprintf(display, "RAIL%2d.%d", val / 1000, (val / 100) % 10);
 break;
 case 4:
 default:
 val = getPowerConsumption();
 csprintf(display, "PWR %2d.%d", val / 1000, (val / 100) % 10);
 break;
 }
 writeDisplay(display);

 lastUpdate = now;
 stage = (stage + 1) % 5;
 }
}




void showRawAdc(void)
{
 static unsigned char channel = 0; 

 unsigned char now = getSecond(); 
 char display[12]; 

 if (now != lastUpdate)
 {
 csprintf(display, "ADC%d%4d", channel, getAdcValue(channel));
 writeDisplay(display);

 lastUpdate = now;
 channel = (channel + 1) % 8;
 }
}




void showAvgPower(void)
{
 static unsigned char count = 0; 
 static unsigned long total = 0; 

 unsigned char now = getSecond(); 
 char display[12]; 


 count++;
 total += getPowerConsumption();


 if (now != lastUpdate)
 {
 unsigned int power = 0;
 if (count != 0)
 power = (unsigned int) (total / count);

 csprintf(display, "PWR %2d.%d", power / 1000, (power / 100) % 10);
 writeDisplay(display);


 lastUpdate = now;
 total = 0;
 count = 0;
 }
}




void showSlotID(void)
{
 char display[12]; 
 csprintf(display, "Slot %2d ", getSlotID());
 writeDisplay(display);
}




void printAdcReport(void)
{
 unsigned int power = getPowerConsumption();
 unsigned int volts = getSupplyVoltage();

 cprintf("P: %2d.%d  V: %2d.%d  L: %4d  C: %4d\n",
 power / 1000, (power / 100) % 10,
 volts / 1000, (volts / 100) % 10,
 getLoadCurrent(),
 getLogicCurrent());
}

