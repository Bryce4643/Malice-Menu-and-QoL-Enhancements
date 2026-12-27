/* What musl's number formatting and reading need of a FILE: a buffer in memory. */
#pragma once
#include <stdio.h>
#include <string.h>
#include <bits/alltypes.h>
#include "musl_compat.h"
struct _IO_FILE {
	unsigned flags;
	unsigned char *rpos, *rend, *wend, *wpos, *wbase, *buf, *shend;
	size_t (*write)(FILE*, const unsigned char*, size_t);
	size_t buf_size;
	int lbf, lock;
	void* cookie;
	off_t shlim, shcnt;
};
#define F_ERR 32
#define FLOCK(f) ((void)0)
#define FUNLOCK(f) ((void)0)
int __towrite(FILE*);
int __uflow(FILE*);
size_t __fwritex(const unsigned char*, size_t, FILE*);
