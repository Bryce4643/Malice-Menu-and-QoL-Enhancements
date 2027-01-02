// Bridges to the functions of the system, for C code that somebody changes: only those that are needed go into the program.
	.intel_syntax noprefix
	.section .text.memmove,"ax",@progbits
	.globl memmove
memmove:
	jmp qword ptr [rip + memmove_ptr]
	.section .text.open,"ax",@progbits
	.globl open
open:
	jmp qword ptr [rip + open_ptr]
	.section .text.write,"ax",@progbits
	.globl write
write:
	jmp qword ptr [rip + write_ptr]
	.section .text.memcmp,"ax",@progbits
	.globl memcmp
memcmp:
	jmp qword ptr [rip + memcmp_ptr]
	.section .text.close,"ax",@progbits
	.globl close
close:
	jmp qword ptr [rip + close_ptr]
	.section .text.rename,"ax",@progbits
	.globl rename
rename:
	jmp qword ptr [rip + rename_ptr]
	.section .text.unlink,"ax",@progbits
	.globl unlink
unlink:
	jmp qword ptr [rip + unlink_ptr]
	.section .text.fstat,"ax",@progbits
	.globl fstat
fstat:
	jmp qword ptr [rip + fstat_ptr]
	.section .text.read,"ax",@progbits
	.globl read
read:
	jmp qword ptr [rip + read_ptr]
	.section .text.memset,"ax",@progbits
	.globl memset
memset:
	jmp qword ptr [rip + memset_ptr]
	.section .text.pthread_create,"ax",@progbits
	.globl pthread_create
pthread_create:
	jmp qword ptr [rip + pthread_create_ptr]
	.section .text.pthread_setspecific,"ax",@progbits
	.globl pthread_setspecific
pthread_setspecific:
	jmp qword ptr [rip + pthread_setspecific_ptr]
	.section .text.malloc,"ax",@progbits
	.globl malloc
malloc:
	jmp qword ptr [rip + malloc_ptr]
	.section .text.free,"ax",@progbits
	.globl free
free:
	jmp qword ptr [rip + free_ptr]
	.section .text.aligned_alloc,"ax",@progbits
	.globl aligned_alloc
aligned_alloc:
	jmp qword ptr [rip + aligned_alloc_ptr]
	.section .text.pthread_once,"ax",@progbits
	.globl pthread_once
pthread_once:
	jmp qword ptr [rip + pthread_once_ptr]
	.section .text.pthread_getspecific,"ax",@progbits
	.globl pthread_getspecific
pthread_getspecific:
	jmp qword ptr [rip + pthread_getspecific_ptr]
	.section .text.pthread_key_create,"ax",@progbits
	.globl pthread_key_create
pthread_key_create:
	jmp qword ptr [rip + pthread_key_create_ptr]
	.section .text.pthread_mutex_lock,"ax",@progbits
	.globl pthread_mutex_lock
pthread_mutex_lock:
	jmp qword ptr [rip + pthread_mutex_lock_ptr]
	.section .text.pthread_mutex_unlock,"ax",@progbits
	.globl pthread_mutex_unlock
pthread_mutex_unlock:
	jmp qword ptr [rip + pthread_mutex_unlock_ptr]
	.section .text.calloc,"ax",@progbits
	.globl calloc
calloc:
	jmp qword ptr [rip + calloc_ptr]
	.section .text.__stderrp,"ax",@progbits
	.globl __stderrp
__stderrp:
	jmp qword ptr [rip + __stderrp_ptr]
	.section .text.fwrite,"ax",@progbits
	.globl fwrite
fwrite:
	jmp qword ptr [rip + fwrite_ptr]
	.section .text.vfprintf,"ax",@progbits
	.globl vfprintf
vfprintf:
	jmp qword ptr [rip + vfprintf_ptr]
	.section .text.fputc,"ax",@progbits
	.globl fputc
fputc:
	jmp qword ptr [rip + fputc_ptr]
	.section .text.abort,"ax",@progbits
	.globl abort
abort:
	jmp qword ptr [rip + abort_ptr]
	.section .text.fprintf,"ax",@progbits
	.globl fprintf
fprintf:
	jmp qword ptr [rip + fprintf_ptr]
	.section .text.fflush,"ax",@progbits
	.globl fflush
fflush:
	jmp qword ptr [rip + fflush_ptr]
	.section .text.getenv,"ax",@progbits
	.globl getenv
getenv:
	jmp qword ptr [rip + getenv_ptr]
	.section .text.pthread_rwlock_wrlock,"ax",@progbits
	.globl pthread_rwlock_wrlock
pthread_rwlock_wrlock:
	jmp qword ptr [rip + pthread_rwlock_wrlock_ptr]
	.section .text.pthread_rwlock_unlock,"ax",@progbits
	.globl pthread_rwlock_unlock
pthread_rwlock_unlock:
	jmp qword ptr [rip + pthread_rwlock_unlock_ptr]
	.section .text.memcpy,"ax",@progbits
	.globl memcpy
memcpy:
	jmp qword ptr [rip + memcpy_ptr]
	.section .text.pthread_rwlock_rdlock,"ax",@progbits
	.globl pthread_rwlock_rdlock
pthread_rwlock_rdlock:
	jmp qword ptr [rip + pthread_rwlock_rdlock_ptr]
	.section .text.strcmp,"ax",@progbits
	.globl strcmp
strcmp:
	jmp qword ptr [rip + strcmp_ptr]
	.section .text.strlen,"ax",@progbits
	.globl strlen
strlen:
	jmp qword ptr [rip + strlen_ptr]
	.section .text.realloc,"ax",@progbits
	.globl realloc
realloc:
	jmp qword ptr [rip + realloc_ptr]
	.section .text.fputs,"ax",@progbits
	.globl fputs
fputs:
	jmp qword ptr [rip + fputs_ptr]
	.section .text.memchr,"ax",@progbits
	.globl memchr
memchr:
	jmp qword ptr [rip + memchr_ptr]
	.section .text.isxdigit,"ax",@progbits
	.globl isxdigit
isxdigit:
	jmp qword ptr [rip + isxdigit_ptr]
	.section .text.snprintf,"ax",@progbits
	.globl snprintf
snprintf:
	jmp qword ptr [rip + snprintf_ptr]
	.section .text.clock_gettime,"ax",@progbits
	.globl clock_gettime
clock_gettime:
	jmp qword ptr [rip + clock_gettime_ptr]
	.section .text.__error,"ax",@progbits
	.globl __error
__error:
	jmp qword ptr [rip + __error_ptr]
	.section .text.strerror_r,"ax",@progbits
	.globl strerror_r
strerror_r:
	jmp qword ptr [rip + strerror_r_ptr]
	.section .text.pthread_cond_wait,"ax",@progbits
	.globl pthread_cond_wait
pthread_cond_wait:
	jmp qword ptr [rip + pthread_cond_wait_ptr]
	.section .text.pthread_cond_broadcast,"ax",@progbits
	.globl pthread_cond_broadcast
pthread_cond_broadcast:
	jmp qword ptr [rip + pthread_cond_broadcast_ptr]
	.section .text.wcslen,"ax",@progbits
	.globl wcslen
wcslen:
	jmp qword ptr [rip + wcslen_ptr]
	.section .text.wmemchr,"ax",@progbits
	.globl wmemchr
wmemchr:
	jmp qword ptr [rip + wmemchr_ptr]
	.section .text.wmemcmp,"ax",@progbits
	.globl wmemcmp
wmemcmp:
	jmp qword ptr [rip + wmemcmp_ptr]
	.section .text.strtoul,"ax",@progbits
	.globl strtoul
strtoul:
	jmp qword ptr [rip + strtoul_ptr]
	.section .text.strtoll,"ax",@progbits
	.globl strtoll
strtoll:
	jmp qword ptr [rip + strtoll_ptr]
	.section .text.strtoull,"ax",@progbits
	.globl strtoull
strtoull:
	jmp qword ptr [rip + strtoull_ptr]
	.section .text.strtof,"ax",@progbits
	.globl strtof
strtof:
	jmp qword ptr [rip + strtof_ptr]
	.section .text.strtod,"ax",@progbits
	.globl strtod
strtod:
	jmp qword ptr [rip + strtod_ptr]
	.section .text.strtold,"ax",@progbits
	.globl strtold
strtold:
	jmp qword ptr [rip + strtold_ptr]
	.section .text.wcstoul,"ax",@progbits
	.globl wcstoul
wcstoul:
	jmp qword ptr [rip + wcstoul_ptr]
	.section .text.wcstoll,"ax",@progbits
	.globl wcstoll
wcstoll:
	jmp qword ptr [rip + wcstoll_ptr]
	.section .text.wcstoull,"ax",@progbits
	.globl wcstoull
wcstoull:
	jmp qword ptr [rip + wcstoull_ptr]
	.section .text.wcstof,"ax",@progbits
	.globl wcstof
wcstof:
	jmp qword ptr [rip + wcstof_ptr]
	.section .text.wcstod,"ax",@progbits
	.globl wcstod
wcstod:
	jmp qword ptr [rip + wcstod_ptr]
	.section .text.wcstold,"ax",@progbits
	.globl wcstold
wcstold:
	jmp qword ptr [rip + wcstold_ptr]
	.section .text.swprintf,"ax",@progbits
	.globl swprintf
swprintf:
	jmp qword ptr [rip + swprintf_ptr]
	.section .text.strtol,"ax",@progbits
	.globl strtol
strtol:
	jmp qword ptr [rip + strtol_ptr]
	.section .text.wcstol,"ax",@progbits
	.globl wcstol
wcstol:
	jmp qword ptr [rip + wcstol_ptr]
	.section .text.pthread_join,"ax",@progbits
	.globl pthread_join
pthread_join:
	jmp qword ptr [rip + pthread_join_ptr]
	.section .text.pthread_detach,"ax",@progbits
	.globl pthread_detach
pthread_detach:
	jmp qword ptr [rip + pthread_detach_ptr]
	.section .text.sysconf,"ax",@progbits
	.globl sysconf
sysconf:
	jmp qword ptr [rip + sysconf_ptr]
	.section .text.nanosleep,"ax",@progbits
	.globl nanosleep
nanosleep:
	jmp qword ptr [rip + nanosleep_ptr]
	.section .text.pthread_cond_signal,"ax",@progbits
	.globl pthread_cond_signal
pthread_cond_signal:
	jmp qword ptr [rip + pthread_cond_signal_ptr]
	.section .text.pthread_cond_timedwait,"ax",@progbits
	.globl pthread_cond_timedwait
pthread_cond_timedwait:
	jmp qword ptr [rip + pthread_cond_timedwait_ptr]
	.section .text.pthread_mutex_trylock,"ax",@progbits
	.globl pthread_mutex_trylock
pthread_mutex_trylock:
	jmp qword ptr [rip + pthread_mutex_trylock_ptr]
	.section .text.pthread_mutexattr_init,"ax",@progbits
	.globl pthread_mutexattr_init
pthread_mutexattr_init:
	jmp qword ptr [rip + pthread_mutexattr_init_ptr]
	.section .text.pthread_mutexattr_settype,"ax",@progbits
	.globl pthread_mutexattr_settype
pthread_mutexattr_settype:
	jmp qword ptr [rip + pthread_mutexattr_settype_ptr]
	.section .text.pthread_mutex_init,"ax",@progbits
	.globl pthread_mutex_init
pthread_mutex_init:
	jmp qword ptr [rip + pthread_mutex_init_ptr]
	.section .text.pthread_mutexattr_destroy,"ax",@progbits
	.globl pthread_mutexattr_destroy
pthread_mutexattr_destroy:
	jmp qword ptr [rip + pthread_mutexattr_destroy_ptr]
	.section .text.pthread_mutex_destroy,"ax",@progbits
	.globl pthread_mutex_destroy
pthread_mutex_destroy:
	jmp qword ptr [rip + pthread_mutex_destroy_ptr]
	.section .text.pthread_self,"ax",@progbits
	.globl pthread_self
pthread_self:
	jmp qword ptr [rip + pthread_self_ptr]
	.section .text.pthread_cond_destroy,"ax",@progbits
	.globl pthread_cond_destroy
pthread_cond_destroy:
	jmp qword ptr [rip + pthread_cond_destroy_ptr]
	.section .text.__stdoutp,"ax",@progbits
	.globl __stdoutp
__stdoutp:
	jmp qword ptr [rip + __stdoutp_ptr]
	.section .text.setvbuf,"ax",@progbits
	.globl setvbuf
setvbuf:
	jmp qword ptr [rip + setvbuf_ptr]
	.section .text.signal,"ax",@progbits
	.globl signal
signal:
	jmp qword ptr [rip + signal_ptr]
	.section .text.atexit,"ax",@progbits
	.globl atexit
atexit:
	jmp qword ptr [rip + atexit_ptr]
	.section .text.socket,"ax",@progbits
	.globl socket
socket:
	jmp qword ptr [rip + socket_ptr]
	.section .text.bind,"ax",@progbits
	.globl bind
bind:
	jmp qword ptr [rip + bind_ptr]
	.section .text.usleep,"ax",@progbits
	.globl usleep
usleep:
	jmp qword ptr [rip + usleep_ptr]
	.section .text.listen,"ax",@progbits
	.globl listen
listen:
	jmp qword ptr [rip + listen_ptr]
	.section .text.sceKernelSetProcessName,"ax",@progbits
	.globl sceKernelSetProcessName
sceKernelSetProcessName:
	jmp qword ptr [rip + sceKernelSetProcessName_ptr]
	.section .text.strchr,"ax",@progbits
	.globl strchr
strchr:
	jmp qword ptr [rip + strchr_ptr]
	.section .text.mkdir,"ax",@progbits
	.globl mkdir
mkdir:
	jmp qword ptr [rip + mkdir_ptr]
	.section .text.fopen,"ax",@progbits
	.globl fopen
fopen:
	jmp qword ptr [rip + fopen_ptr]
	.section .text.fgets,"ax",@progbits
	.globl fgets
fgets:
	jmp qword ptr [rip + fgets_ptr]
	.section .text.strstr,"ax",@progbits
	.globl strstr
strstr:
	jmp qword ptr [rip + strstr_ptr]
	.section .text.fclose,"ax",@progbits
	.globl fclose
fclose:
	jmp qword ptr [rip + fclose_ptr]
	.section .text.getpid,"ax",@progbits
	.globl getpid
getpid:
	jmp qword ptr [rip + getpid_ptr]
	.section .text.kevent,"ax",@progbits
	.globl kevent
kevent:
	jmp qword ptr [rip + kevent_ptr]
	.section .text.pread,"ax",@progbits
	.globl pread
pread:
	jmp qword ptr [rip + pread_ptr]
	.section .text.opendir,"ax",@progbits
	.globl opendir
opendir:
	jmp qword ptr [rip + opendir_ptr]
	.section .text.readdir,"ax",@progbits
	.globl readdir
readdir:
	jmp qword ptr [rip + readdir_ptr]
	.section .text.strncmp,"ax",@progbits
	.globl strncmp
strncmp:
	jmp qword ptr [rip + strncmp_ptr]
	.section .text.rmdir,"ax",@progbits
	.globl rmdir
rmdir:
	jmp qword ptr [rip + rmdir_ptr]
	.section .text.strrchr,"ax",@progbits
	.globl strrchr
strrchr:
	jmp qword ptr [rip + strrchr_ptr]
	.section .text.closedir,"ax",@progbits
	.globl closedir
closedir:
	jmp qword ptr [rip + closedir_ptr]
	.section .text.strerror,"ax",@progbits
	.globl strerror
strerror:
	jmp qword ptr [rip + strerror_ptr]
	.section .text.strcpy,"ax",@progbits
	.globl strcpy
strcpy:
	jmp qword ptr [rip + strcpy_ptr]
	.section .text.vsnprintf,"ax",@progbits
	.globl vsnprintf
vsnprintf:
	jmp qword ptr [rip + vsnprintf_ptr]
	.section .text.sceKernelSendNotificationRequest,"ax",@progbits
	.globl sceKernelSendNotificationRequest
sceKernelSendNotificationRequest:
	jmp qword ptr [rip + sceKernelSendNotificationRequest_ptr]
	.section .text.gettimeofday,"ax",@progbits
	.globl gettimeofday
gettimeofday:
	jmp qword ptr [rip + gettimeofday_ptr]
	.section .text.sysctl,"ax",@progbits
	.globl sysctl
sysctl:
	jmp qword ptr [rip + sysctl_ptr]
	.section .text.kqueue,"ax",@progbits
	.globl kqueue
kqueue:
	jmp qword ptr [rip + kqueue_ptr]
	.section .text.stat,"ax",@progbits
	.globl stat
stat:
	jmp qword ptr [rip + stat_ptr]
	.section .text.qsort,"ax",@progbits
	.globl qsort
qsort:
	jmp qword ptr [rip + qsort_ptr]
	.section .text.setsockopt,"ax",@progbits
	.globl setsockopt
setsockopt:
	jmp qword ptr [rip + setsockopt_ptr]
	.section .text.raise,"ax",@progbits
	.globl raise
raise:
	jmp qword ptr [rip + raise_ptr]
	.section .text.fsync,"ax",@progbits
	.globl fsync
fsync:
	jmp qword ptr [rip + fsync_ptr]
	.section .text.strncasecmp,"ax",@progbits
	.globl strncasecmp
strncasecmp:
	jmp qword ptr [rip + strncasecmp_ptr]
	.section .text.strdup,"ax",@progbits
	.globl strdup
strdup:
	jmp qword ptr [rip + strdup_ptr]
	.section .text.time,"ax",@progbits
	.globl time
time:
	jmp qword ptr [rip + time_ptr]
	.section .text.strftime,"ax",@progbits
	.globl strftime
strftime:
	jmp qword ptr [rip + strftime_ptr]
	.section .text.lseek,"ax",@progbits
	.globl lseek
lseek:
	jmp qword ptr [rip + lseek_ptr]
	.section .text.atoi,"ax",@progbits
	.globl atoi
atoi:
	jmp qword ptr [rip + atoi_ptr]
	.section .text.strcspn,"ax",@progbits
	.globl strcspn
strcspn:
	jmp qword ptr [rip + strcspn_ptr]
	.section .text.access,"ax",@progbits
	.globl access
access:
	jmp qword ptr [rip + access_ptr]
	.section .text.sceKernelGetAppInfo,"ax",@progbits
	.globl sceKernelGetAppInfo
sceKernelGetAppInfo:
	jmp qword ptr [rip + sceKernelGetAppInfo_ptr]
	.section .text.fgetc,"ax",@progbits
	.globl fgetc
fgetc:
	jmp qword ptr [rip + fgetc_ptr]
	.section .text.flock,"ax",@progbits
	.globl flock
flock:
	jmp qword ptr [rip + flock_ptr]
	.section .text.sinf,"ax",@progbits
	.globl sinf
sinf:
	jmp qword ptr [rip + sinf_ptr]
	.section .text.tolower,"ax",@progbits
	.globl tolower
tolower:
	jmp qword ptr [rip + tolower_ptr]
	.section .text.localtime_s,"ax",@progbits
	.globl localtime_s
localtime_s:
	jmp qword ptr [rip + localtime_s_ptr]
	.section .text.__cxa_atexit,"ax",@progbits
	.globl __cxa_atexit
__cxa_atexit:
	jmp qword ptr [rip + __cxa_atexit_ptr]
	.section .text.ldexp,"ax",@progbits
	.globl ldexp
ldexp:
	jmp qword ptr [rip + ldexp_ptr]
	.section .text.frexp,"ax",@progbits
	.globl frexp
frexp:
	jmp qword ptr [rip + frexp_ptr]
	.section .text.sscanf,"ax",@progbits
	.globl sscanf
sscanf:
	jmp qword ptr [rip + sscanf_ptr]
	.section .text.sync,"ax",@progbits
	.globl sync
sync:
	jmp qword ptr [rip + sync_ptr]
	.section .text.ferror,"ax",@progbits
	.globl ferror
ferror:
	jmp qword ptr [rip + ferror_ptr]
