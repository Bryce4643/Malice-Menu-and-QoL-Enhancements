/* The rest of a C library for Lua inside the game: no files, no processes, no locale. */
#include <errno.h>
#include <locale.h>
#include <setjmp.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include "stdio_impl.h"

int malice_errno;
FILE *const stdin = 0, *const stdout = 0, *const stderr = 0;

void* memcpy(void* restrict to, const void* restrict from, size_t n)
{
	void* d = to;
	__asm__ volatile("rep movsb" : "+D"(d), "+S"(from), "+c"(n) : : "memory");
	return to;
}
void* memset(void* to, int c, size_t n)
{
	void* d = to;
	__asm__ volatile("rep stosb" : "+D"(d), "+c"(n) : "a"(c) : "memory");
	return to;
}
void* memmove(void* to, const void* from, size_t n)
{
	unsigned char* d = to;
	const unsigned char* s = from;
	if (d == s || !n) return to;
	if (d < s || d >= s + n) return memcpy(to, from, n);
	while (n >= 8) {
		unsigned long w;
		n -= 8;
		__builtin_memcpy(&w, s + n, 8);
		__builtin_memcpy(d + n, &w, 8);
	}
	while (n--) __asm__ volatile("movb %1, %%al; movb %%al, %0" : "=m"(d[n]) : "m"(s[n]) : "al");
	return to;
}
void abort(void)
{
	__builtin_trap();
}
int abs(int v)
{
	return v < 0 ? -v : v;
}
/* Every allocation of a plugin goes through its own limit (host.c); nothing may come here. */
void* malloc(size_t n)
{
	(void)n;
	return 0;
}
void* realloc(void* p, size_t n)
{
	(void)p, (void)n;
	return 0;
}
void free(void* p)
{
	(void)p;
}
char* getenv(const char* name)
{
	(void)name;
	return 0;
}
char* strerror(int e)
{
	(void)e;
	return "error";
}
int wctomb(char* s, wchar_t c)
{
	(void)s, (void)c;
	return -1;
}
struct lconv* localeconv(void)
{
	static struct lconv c = {"."};
	return &c;
}

int __towrite(FILE* f)
{
	f->rpos = f->rend = 0;
	f->wpos = f->wbase = f->buf;
	f->wend = f->buf + f->buf_size;
	return 0;
}
int __uflow(FILE* f)
{
	(void)f;
	return EOF;
}
size_t __fwritex(const unsigned char* s, size_t n, FILE* f)
{
	if (n > (size_t)(f->wend - f->wpos)) return f->write(f, s, n);
	memcpy(f->wpos, s, n);
	f->wpos += n;
	return n;
}
FILE* fopen(const char* a, const char* b)
{
	(void)a, (void)b;
	return 0;
}
FILE* freopen(const char* a, const char* b, FILE* f)
{
	(void)a, (void)b, (void)f;
	return 0;
}
int fclose(FILE* f)
{
	(void)f;
	return EOF;
}
int fflush(FILE* f)
{
	(void)f;
	return 0;
}
int getc(FILE* f)
{
	(void)f;
	return EOF;
}
int ungetc(int c, FILE* f)
{
	(void)c, (void)f;
	return EOF;
}
int feof(FILE* f)
{
	(void)f;
	return 1;
}
int ferror(FILE* f)
{
	return (f->flags & F_ERR) != 0;
}
size_t fread(void* p, size_t a, size_t b, FILE* f)
{
	(void)p, (void)a, (void)b, (void)f;
	return 0;
}
size_t fwrite(const void* p, size_t a, size_t b, FILE* f)
{
	(void)p, (void)a, (void)b, (void)f;
	return 0;
}
int fprintf(FILE* restrict f, const char* restrict t, ...)
{
	(void)f, (void)t;
	return 0;
}

/* The registers the System V ABI keeps, the stack and where to go on. */
__asm__(".text\n.globl setjmp\n.hidden setjmp\nsetjmp:\n"
        "movq %rbx,(%rdi)\nmovq %rbp,8(%rdi)\nmovq %r12,16(%rdi)\nmovq %r13,24(%rdi)\nmovq %r14,32(%rdi)\nmovq %r15,40(%rdi)\n"
        "leaq 8(%rsp),%rdx\nmovq %rdx,48(%rdi)\nmovq (%rsp),%rdx\nmovq %rdx,56(%rdi)\nxorl %eax,%eax\nretq\n"
        ".globl longjmp\n.hidden longjmp\nlongjmp:\nxorl %eax,%eax\ncmpl $1,%esi\nadcl %esi,%eax\n"
        "movq (%rdi),%rbx\nmovq 8(%rdi),%rbp\nmovq 16(%rdi),%r12\nmovq 24(%rdi),%r13\nmovq 32(%rdi),%r14\nmovq 40(%rdi),%r15\n"
        "movq 48(%rdi),%rsp\njmpq *56(%rdi)\n");

char* strcpy(char* restrict to, const char* restrict from)
{
	memcpy(to, from, strlen(from) + 1);
	return to;
}
int strcoll(const char* a, const char* b)
{
	return strcmp(a, b);
}

/* plain ASCII, whatever the console's language is */
int isalnum(int c)
{
	return (unsigned)c - '0' < 10 || ((unsigned)c | 32) - 'a' < 26;
}
int iscntrl(int c)
{
	return (unsigned)c < 32 || c == 127;
}
int ispunct(int c)
{
	return (unsigned)c - 33 < 94 && !isalnum(c);
}
int isxdigit(int c)
{
	return (unsigned)c - '0' < 10 || ((unsigned)c | 32) - 'a' < 6;
}
int tolower(int c)
{
	return (unsigned)c - 'A' < 26 ? c | 32 : c;
}
int toupper(int c)
{
	return (unsigned)c - 'a' < 26 ? c & 95 : c;
}
double fabs(double v)
{
	__asm__("andpd %1, %0" : "+x"(v) : "x"((double __attribute__((vector_size(16)))){__builtin_nan("0x7ffffffffffff"), 0}));
	return v;
}
long double fabsl(long double v)
{
	__asm__("fabs" : "+t"(v));
	return v;
}
double sqrt(double v)
{
	__asm__("sqrtsd %1, %0" : "=x"(v) : "x"(v));
	return v;
}
time_t time(time_t* t)
{
	if (t) *t = 0;
	return 0;
}
