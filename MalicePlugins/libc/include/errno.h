#pragma once
extern int malice_errno;
#define errno malice_errno
#define EDOM 33
#define ERANGE 34
#define EINVAL 22
#define EOVERFLOW 75
