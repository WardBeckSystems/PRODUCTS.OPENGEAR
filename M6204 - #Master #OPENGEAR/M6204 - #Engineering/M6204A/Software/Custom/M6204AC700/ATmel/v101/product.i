#line 55 "C:\iccv7avr\include\macros.h"
void _StackCheck(void);
void _StackOverflowed(char);

#line 3 "C:\iccv7avr\include\ctype.h"
int isalnum(int);
int isalpha(int);
int iscntrl(int);
int isdigit(int);
int isgraph(int);
int islower(int);
int isprint(int);
int ispunct(int);
int isspace(int);
int isupper(int);
int isxdigit(int);
int tolower(int);
int toupper(int);
#line 24 "C:\iccv7avr\include\string.h"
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
#line 66 "H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\V100-working\Ross Video\types.h"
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

#line 58 "H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\V100-working\Ross Video\product.h"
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
#line 91 "H:\OPENGE~1\M62XX\M6204\M6204A\Software\atmel\V100-working\ROSSVI~1\product.c"
typedef struct ptab
{
 uint32 magic; 
 uint16 version; 
 uint16 bpiPage; 
 uint16 keyPage; 
 uint16 oemPage; 
 uint16 ptabOffset; 
 uint16 ptabSize; 
} PartitionTableHeader;


static const char* supplierName = "";
static const char* productType = "";
static const char* cardDescriptor = "";
static const char* mibBaseOid = "";


static uint8 upgradesAllowed = (1 << (0));


static boolean ptabOk = 0;


static PartitionTableHeader ptabHeader;










void readFlashBytes(void* dest, uint16 page, uint16 offset, uint16 size)
{
 if (dest != ((void *) 0))
 {
 uint8 saveRAMPZ = (*(volatile unsigned char *)0x5B);
 uint8 saveSREG = (*(volatile unsigned char *)0x5F);
 uint16 addr = (page << 8) + offset;


 asm("cli");
 (*(volatile unsigned char *)0x5B) = (page >> 8) & 0x01;
 cmemcpyx(dest, (const char*) addr, size);
 (*(volatile unsigned char *)0x5B) = saveRAMPZ;
 (*(volatile unsigned char *)0x5F) = saveSREG;
 }
}











void readFlashString(char* dest, uint16 page, uint16 offset, uint16 size)
{
 if (dest != ((void *) 0) && size > 0)
 {
 uint16 ix;
 uint16 last = size - 1;

 readFlashBytes(dest, page, offset, size);
 for (ix = 0; ix < last; ix++)
 {
 if (!isprint(dest[ix]))
 break;
 }

 dest[ix] = 0;
 }
}












char* copyConstString(char* dest, const char* source, uint8 len)
{
 if (dest != ((void *) 0) && len > 0)
 {
 if (source == ((void *) 0))
 source = "";

 cstrncpy(dest, source, len);
 dest[len - 1] = 0;
 }

 return dest;
}




char* readSupplierName(char* buffer, PartitionTableHeader *phead)
{

 readFlashString(buffer, phead->oemPage, 0, 32);
 if (*buffer == 0)
 readFlashString(buffer, phead->bpiPage, 0, 32);
 return buffer;
}








char* getSupplierName(char* buffer)
{
 if (ptabOk)
 return readSupplierName(buffer, &ptabHeader);
 else
 return copyConstString(buffer, supplierName, 32);
}




char* readHardwareType(char* buffer, PartitionTableHeader *phead)
{
 readFlashString(buffer, phead->bpiPage, 32, 16);
 return buffer;
}


char* getHardwareType(char* buffer)
{
 if (ptabOk)
 return readHardwareType(buffer, &ptabHeader);
 else
 return getProductType(buffer);
}




char* readProductType(char* buffer, PartitionTableHeader *phead)
{

 readFlashString(buffer, phead->keyPage, 32, 16);
 if (*buffer == 0)
 readFlashString(buffer, phead->bpiPage, 64, 16);
 return buffer;
}


char* getProductType(char* buffer)
{
 if (ptabOk)
 return readProductType(buffer, &ptabHeader);
 else
 return copyConstString(buffer, productType, 16);
}




char* readSerialNumber(char* buffer, PartitionTableHeader *phead)
{
 readFlashString(buffer, phead->bpiPage, 48, 16);
 return buffer;
}


char* getSerialNumber(char* buffer)
{
 if (ptabOk)
 return readSerialNumber(buffer, &ptabHeader);
 else
 return copyConstString(buffer, "n/a", 32);
}




char* readMibBaseOid(char* buffer, PartitionTableHeader *phead)
{

 readFlashString(buffer, phead->oemPage, 64, 32);
 return buffer;
}


char* getMibBaseOid(char* buffer)
{
 buffer[0] = 0;


 if (ptabOk)
 readMibBaseOid(buffer, &ptabHeader);


 if (*buffer == 0)
 copyConstString(buffer, mibBaseOid, 32);

 return buffer;
}




char* readProductName(char* buffer, PartitionTableHeader *phead)
{

 readFlashString(buffer, phead->oemPage, 48, 16);

 if (*buffer == 0)
 readProductType(buffer, phead);

 return buffer;
}


char* getProductName(char* buffer)
{
 if (ptabOk)
 return readProductName(buffer, &ptabHeader);
 else
 return copyConstString(buffer, productType, 16);
}


char* getCardDescriptor(char* buffer)
{
 return copyConstString(buffer, cardDescriptor, 32); 
}







boolean isSupportedUpgrade(unsigned char type)
{
 return ((upgradesAllowed & (1 << (type))) != 0);
}












void setBaseProductInfo(const char* supplier,
 const char* product,
 const char* descriptor,
 const char* mibBase,
 uint8 upgradeTypes)
{
 supplierName = supplier;
 productType = product;
 cardDescriptor = descriptor;
 mibBaseOid = mibBase;
 upgradesAllowed = upgradeTypes;


 readFlashBytes(&ptabHeader, 0x1DF, 128, sizeof(ptabHeader));
 ptabOk = (ptabHeader.magic == 0xAB1987CD);
}
