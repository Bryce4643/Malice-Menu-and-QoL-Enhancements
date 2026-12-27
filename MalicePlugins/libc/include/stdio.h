#pragma once
#include <stdarg.h>
#include <stddef.h>
#define EOF (-1)
#define BUFSIZ 512
typedef struct _IO_FILE FILE;
extern FILE* const stdin;
extern FILE* const stdout;
extern FILE* const stderr;
int snprintf(char* restrict, size_t, const char* restrict, ...);
int vsnprintf(char* restrict, size_t, const char* restrict, va_list);
int vfprintf(FILE* restrict, const char* restrict, va_list);
int fprintf(FILE* restrict, const char* restrict, ...);
/* there are no files in here: these fail (libc/port.c) */
FILE* fopen(const char*, const char*);
FILE* freopen(const char*, const char*, FILE*);
int fclose(FILE*);
int fflush(FILE*);
int getc(FILE*);
int ungetc(int, FILE*);
int feof(FILE*);
int ferror(FILE*);
size_t fread(void*, size_t, size_t, FILE*);
size_t fwrite(const void*, size_t, size_t, FILE*);
