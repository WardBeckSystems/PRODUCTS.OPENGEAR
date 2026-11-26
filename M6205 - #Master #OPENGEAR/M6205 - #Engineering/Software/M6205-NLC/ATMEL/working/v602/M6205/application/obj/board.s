	.module board.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\OPENGE~1\M62XX\M6205\Software\M6205-NLC\ATMEL\working\v602\M6205\zeuslib\common\board.c
; /* modified by ja */
; 
; #ifndef __STRING_H
; #define __STRING_H
; #include <_const.h>
; 
; #if defined(_HC12)
; #pragma nonpaged_function strcpy
; #endif
; 
; #if defined(_M8C) && defined(_LMM)
; #define strcpy	strcpyLMM
; #define cstrcpy	cstrcpyLMM
; #define strcmp	strcmpLMM
; #define	cstrcmp	cstrcmpLMM
; #define	strlen	strlenLMM
; #define	cstrlen	cstrlenLMM
; #define	strcat	strcatLMM
; #define	cstrcat	cstrcatLMM
; #endif
; 
; #ifndef __SIZE_T
; #define __SIZE_T
; typedef unsigned int size_t;
; #endif
; 
; void *memcpy(void *, CONST void *, size_t);
; void *memset(void *, int, size_t);
; void *memchr(void *, int, size_t);
; int memcmp(void *, void *, size_t);
; void *memmove(void *, CONST void *, size_t);
; 
; char *strchr(CONST char *, int);
; int strcoll(CONST char *, CONST char *);
; size_t strcspn(CONST char *, CONST char *);
; char *strncat(char *, CONST char *, size_t);
; int strncmp(CONST char *, CONST char *, size_t);
; char *strncpy(char *, CONST char *, size_t);
; char *strpbrk(CONST char *, CONST char *);
; char *strrchr(CONST char *, int);
; size_t strspn(CONST char *, CONST char *);
; char *strstr(CONST char *, CONST char *);
; 
; #if !defined(_M8C)
; char *strtok(char *, CONST char *);
; #endif
; 
; size_t strlen(CONST char *);
; char *strcpy(char *, CONST char *);
; int strcmp(CONST char *, CONST char *);
; char *strcat(char *, CONST char *);
; 
; #if defined(_AVR) || defined(_M8C)
; size_t cstrlen(const char *cs);
; char *cstrcpy(char *, const char *cs);
; char *cstrncpy(char *, const char *cs, size_t);
; int cstrcmp(const char *cs, char *);
; char *cstrcat(char *, const char *);
; #endif
; 
; /* this was me. ja 2005-01-04 */
; /**/
; #if defined(_AVR)
; /* need to add prototypes to HELP file */
; void *cmemcpy(void *, const void *, size_t);
; void *cmemchr(const void *, int, size_t);
; int cmemcmp(const void *, void *, size_t);
; char *cstrncat(char *, const char *cs, size_t);
; int cstrncmp(const char *cs, char *, size_t);
; size_t cstrcspn(char *, const char *cs);
; size_t cstrspn(char *, const char *cs);
; char *cstrstr(char *, const char *cs);
; char *cstrpbrk(char *, const char *cs);
; /**/
; /* and now the ones using ELPM */
; /**/
; void *cmemcpyx(void *, const void *, size_t);
; void *cmemchrx(const void *, int, size_t);
; int cmemcmpx(const void *, void *, size_t);
; char *cstrcatx(char *, const char *);
; char *cstrncatx(char *, const char *, size_t);
; int cstrcmpx(const char *cs, char *i);
; int cstrncmpx(const char *cs, char *i, size_t);
; char *cstrcpyx(char *, const char *cs);
; char *cstrncpyx(char *, const char *cs, size_t);
; size_t cstrcspnx(char *, const char *cs);
; size_t cstrlenx(const char *cs);
; size_t cstrspnx(char *, const char *cs);
; char *cstrstrx(char *, const char *cs);
; char *cstrpbrkx(char *, const char *cs);
; /**/
; 
; #endif
; 
; /*
; size_t strxfrm(char *, char *, size_t);
; */
; #endif
