#pragma once
#include <stddef.h>
void abort(void) __attribute__((noreturn));
void* malloc(size_t);
void* realloc(void*, size_t);
void free(void*);
double strtod(const char*, char**);
float strtof(const char*, char**);
long double strtold(const char*, char**);
int abs(int);
char* getenv(const char*);
#define MB_CUR_MAX 1
int wctomb(char*, wchar_t);
#define EXIT_FAILURE 1
#define EXIT_SUCCESS 0
