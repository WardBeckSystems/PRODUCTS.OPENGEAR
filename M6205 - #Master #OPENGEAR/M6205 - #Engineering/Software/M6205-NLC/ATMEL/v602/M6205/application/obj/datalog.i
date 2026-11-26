#line 3 "C:\iccv7avr2\include\stdarg.h"
typedef char *va_list;

#line 10 "C:\iccv7avr2\include\stdio.h"
#pragma device_specific_function putchar getchar


int getchar(void);
int putchar(char);
char *gets(char *);
int puts( char *);
int printf( char *, ...);
int vprintf( char *, va_list va);
int sprintf(char *, char *, ...);
int vsprintf(char *, char *, va_list va);

int scanf( char *, ...);
int vscanf( char *, va_list va);
int sscanf(char *, char *, ...);
int vsscanf(char *, char *, va_list va);






int cprintf(const char *, ...);
int csprintf(char *, const char *, ...);
#line 24 "C:\iccv7avr2\include\string.h"
typedef unsigned int size_t;


void *memcpy(void *, void *, size_t);
void *memset(void *, int, size_t);
void *memchr(void *, int, size_t);
int memcmp(void *, void *, size_t);
void *memmove(void *, void *, size_t);

char *strchr( char *, int);
int strcoll( char *, char *);
size_t strcspn( char *, char *);
char *strncat(char *, char *, size_t);
int strncmp( char *, char *, size_t);
char *strncpy(char *, char *, size_t);
char *strpbrk( char *, char *);
char *strrchr( char *, int);
size_t strspn( char *, char *);
char *strstr( char *, char *);


char *strtok(char *, char *);


size_t strlen( char *);
char *strcpy(char *, char *);
int strcmp( char *, char *);
char *strcat(char *, char *);


size_t cstrlen(const char *cs);
char *cstrcpy(char *, const char *cs);
char *cstrncpy(char *, const char *cs, size_t);
int cstrcmp(const char *cs, char *);
char *cstrcat(char *, const char *);






void *cmemcpy(void *, const void *, size_t);
void *cmemchr(const void *, int, size_t);
int cmemcmp(const void *, void *, size_t);
char *cstrncat(char *, const char *cs, size_t);
int cstrncmp(const char *cs, char *, size_t);
size_t cstrcspn(char *, const char *cs);
size_t cstrspn(char *, const char *cs);
char *cstrstr(char *, const char *cs);
char *cstrpbrk(char *, const char *cs);



void *cmemcpyx(void *, const void *, size_t);
void *cmemchrx(const void *, int, size_t);
int cmemcmpx(const void *, void *, size_t);
char *cstrcatx(char *, const char *);
char *cstrncatx(char *, const char *, size_t);
int cstrcmpx(const char *cs, char *i);
int cstrncmpx(const char *cs, char *i, size_t);
char *cstrcpyx(char *, const char *cs);
char *cstrncpyx(char *, const char *cs, size_t);
size_t cstrcspnx(char *, const char *cs);
size_t cstrlenx(const char *cs);
size_t cstrspnx(char *, const char *cs);
char *cstrstrx(char *, const char *cs);
char *cstrpbrkx(char *, const char *cs);
#line 66 "C:\Ali\Projects\M62053GATMEL\M6205\zeuslib\common\types.h"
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

#line 7 "C:\Ali\Projects\M62053GATMEL\M6205\zeuslib\params\logval.h"
typedef const struct sLogVal
{
 uint8 addr; 
 const struct sLogValType *impl; 
 const void* data; 
} LogVal;


typedef boolean (*ReadLogValValue)(LogVal *logval, char* buffer, uint8 len);


typedef uint8 (*WriteLogValValue)(LogVal *logval, char* buffer);


typedef char* (*LogValToString)(LogVal *logval, char *buffer);


typedef uint8 (*GetLogValSize)(LogVal *logval);


typedef const struct sLogValType
{
 ReadLogValValue readValue; 
 WriteLogValValue writeValue; 
 LogValToString toString; 
 GetLogValSize getSize; 
} LogValType;


char* getLogValString(LogVal* logval, char* buff);


boolean readParamValue(LogVal* logval, char* buffer, uint8 len);


uint8 writeLogValValue(LogVal* logval, char* buffer);


uint8 getLogValSize(LogVal* logval);

#line 6 "C:\Ali\Projects\M62053GATMEL\M6205\application\datalog.c"
LogVal * const logList[]
{

};
