// Bridges to the functions of the system, for C code that somebody changes: only those that are needed go into the program.
	.intel_syntax noprefix
	.section .text.munmap,"ax",@progbits
	.globl munmap
munmap:
	jmp qword ptr [rip + munmap_ptr_0]
	.section .text.strlen,"ax",@progbits
	.globl strlen
strlen:
	jmp qword ptr [rip + strlen_ptr]
	.section .text.memchr,"ax",@progbits
	.globl memchr
memchr:
	jmp qword ptr [rip + memchr_ptr]
	.section .text.memset,"ax",@progbits
	.globl memset
memset:
	jmp qword ptr [rip + memset_ptr]
	.section .text.memmove,"ax",@progbits
	.globl memmove
memmove:
	jmp qword ptr [rip + memmove_ptr]
	.section .text.memcpy,"ax",@progbits
	.globl memcpy
memcpy:
	jmp qword ptr [rip + memcpy_ptr]
	.section .text.sceKernelSetProcessName,"ax",@progbits
	.globl sceKernelSetProcessName
sceKernelSetProcessName:
	jmp qword ptr [rip + sceKernelSetProcessName_ptr]
	.section .text.signal,"ax",@progbits
	.globl signal
signal:
	jmp qword ptr [rip + signal_ptr]
	.section .text.pthread_mutex_init,"ax",@progbits
	.globl pthread_mutex_init
pthread_mutex_init:
	jmp qword ptr [rip + pthread_mutex_init_ptr]
	.section .text.mkdir,"ax",@progbits
	.globl mkdir
mkdir:
	jmp qword ptr [rip + mkdir_ptr]
	.section .text.open,"ax",@progbits
	.globl open
open:
	jmp qword ptr [rip + open_ptr]
	.section .text.flock,"ax",@progbits
	.globl flock
flock:
	jmp qword ptr [rip + flock_ptr]
	.section .text.__error,"ax",@progbits
	.globl __error
__error:
	jmp qword ptr [rip + __error_ptr]
	.section .text.stat,"ax",@progbits
	.globl stat
stat:
	jmp qword ptr [rip + stat_ptr]
	.section .text.snprintf,"ax",@progbits
	.globl snprintf
snprintf:
	jmp qword ptr [rip + snprintf_ptr]
	.section .text.rename,"ax",@progbits
	.globl rename
rename:
	jmp qword ptr [rip + rename_ptr]
	.section .text.strchr,"ax",@progbits
	.globl strchr
strchr:
	jmp qword ptr [rip + strchr_ptr]
	.section .text.sysctlbyname,"ax",@progbits
	.globl sysctlbyname
sysctlbyname:
	jmp qword ptr [rip + sysctlbyname_ptr]
	.section .text.access,"ax",@progbits
	.globl access
access:
	jmp qword ptr [rip + access_ptr]
	.section .text.close,"ax",@progbits
	.globl close
close:
	jmp qword ptr [rip + close_ptr]
	.section .text.fopen,"ax",@progbits
	.globl fopen
fopen:
	jmp qword ptr [rip + fopen_ptr]
	.section .text.fscanf,"ax",@progbits
	.globl fscanf
fscanf:
	jmp qword ptr [rip + fscanf_ptr]
	.section .text.fclose,"ax",@progbits
	.globl fclose
fclose:
	jmp qword ptr [rip + fclose_ptr]
	.section .text.usleep,"ax",@progbits
	.globl usleep
usleep:
	jmp qword ptr [rip + usleep_ptr]
	.section .text.sleep,"ax",@progbits
	.globl sleep
sleep:
	jmp qword ptr [rip + sleep_ptr]
	.section .text.kill,"ax",@progbits
	.globl kill
kill:
	jmp qword ptr [rip + kill_ptr]
	.section .text.pthread_mutex_lock,"ax",@progbits
	.globl pthread_mutex_lock
pthread_mutex_lock:
	jmp qword ptr [rip + pthread_mutex_lock_ptr]
	.section .text.pthread_mutex_unlock,"ax",@progbits
	.globl pthread_mutex_unlock
pthread_mutex_unlock:
	jmp qword ptr [rip + pthread_mutex_unlock_ptr]
	.section .text.clock_gettime,"ax",@progbits
	.globl clock_gettime
clock_gettime:
	jmp qword ptr [rip + clock_gettime_ptr]
	.section .text.remove,"ax",@progbits
	.globl remove
remove:
	jmp qword ptr [rip + remove_ptr]
	.section .text.setsockopt,"ax",@progbits
	.globl setsockopt
setsockopt:
	jmp qword ptr [rip + setsockopt_ptr]
	.section .text.send,"ax",@progbits
	.globl send
send:
	jmp qword ptr [rip + send_ptr]
	.section .text.shutdown,"ax",@progbits
	.globl shutdown
shutdown:
	jmp qword ptr [rip + shutdown_ptr]
	.section .text.recv,"ax",@progbits
	.globl recv
recv:
	jmp qword ptr [rip + recv_ptr]
	.section .text.strcspn,"ax",@progbits
	.globl strcspn
strcspn:
	jmp qword ptr [rip + strcspn_ptr]
	.section .text.strerror,"ax",@progbits
	.globl strerror
strerror:
	jmp qword ptr [rip + strerror_ptr]
	.section .text.strstr,"ax",@progbits
	.globl strstr
strstr:
	jmp qword ptr [rip + strstr_ptr]
	.section .text.fread,"ax",@progbits
	.globl fread
fread:
	jmp qword ptr [rip + fread_ptr]
	.section .text.strtol,"ax",@progbits
	.globl strtol
strtol:
	jmp qword ptr [rip + strtol_ptr]
	.section .text.calloc,"ax",@progbits
	.globl calloc
calloc:
	jmp qword ptr [rip + calloc_ptr]
	.section .text.memcmp,"ax",@progbits
	.globl memcmp
memcmp:
	jmp qword ptr [rip + memcmp_ptr]
	.section .text.free,"ax",@progbits
	.globl free
free:
	jmp qword ptr [rip + free_ptr]
	.section .text.sprintf,"ax",@progbits
	.globl sprintf
sprintf:
	jmp qword ptr [rip + sprintf_ptr]
	.section .text.time,"ax",@progbits
	.globl time
time:
	jmp qword ptr [rip + time_ptr]
	.section .text.poll,"ax",@progbits
	.globl poll
poll:
	jmp qword ptr [rip + poll_ptr]
	.section .text.strftime,"ax",@progbits
	.globl strftime
strftime:
	jmp qword ptr [rip + strftime_ptr]
	.section .text.fprintf,"ax",@progbits
	.globl fprintf
fprintf:
	jmp qword ptr [rip + fprintf_ptr]
	.section .text.fsync,"ax",@progbits
	.globl fsync
fsync:
	jmp qword ptr [rip + fsync_ptr]
	.section .text.vsnprintf,"ax",@progbits
	.globl vsnprintf
vsnprintf:
	jmp qword ptr [rip + vsnprintf_ptr]
	.section .text.sceKernelSendNotificationRequest,"ax",@progbits
	.globl sceKernelSendNotificationRequest
sceKernelSendNotificationRequest:
	jmp qword ptr [rip + sceKernelSendNotificationRequest_ptr]
	.section .text.sysctl,"ax",@progbits
	.globl sysctl
sysctl:
	jmp qword ptr [rip + sysctl_ptr]
	.section .text.malloc,"ax",@progbits
	.globl malloc
malloc:
	jmp qword ptr [rip + malloc_ptr]
	.section .text.socket,"ax",@progbits
	.globl socket
socket:
	jmp qword ptr [rip + socket_ptr]
	.section .text.connect,"ax",@progbits
	.globl connect
connect:
	jmp qword ptr [rip + connect_ptr]
	.section .text.__isthreaded,"ax",@progbits
	.globl __isthreaded
__isthreaded:
	jmp qword ptr [rip + __isthreaded_ptr]
	.section .text.ferror,"ax",@progbits
	.globl ferror
ferror:
	jmp qword ptr [rip + ferror_ptr]
	.section .text.strncmp,"ax",@progbits
	.globl strncmp
strncmp:
	jmp qword ptr [rip + strncmp_ptr]
	.section .text.write,"ax",@progbits
	.globl write
write:
	jmp qword ptr [rip + write_ptr]
	.section .text.read,"ax",@progbits
	.globl read
read:
	jmp qword ptr [rip + read_ptr]
	.section .text.getpid,"ax",@progbits
	.globl getpid
getpid:
	jmp qword ptr [rip + getpid_ptr]
	.section .text.fgets,"ax",@progbits
	.globl fgets
fgets:
	jmp qword ptr [rip + fgets_ptr]
	.section .text.atoi,"ax",@progbits
	.globl atoi
atoi:
	jmp qword ptr [rip + atoi_ptr]
	.section .text.pthread_create,"ax",@progbits
	.globl pthread_create
pthread_create:
	jmp qword ptr [rip + pthread_create_ptr]
	.section .text.fstat,"ax",@progbits
	.globl fstat
fstat:
	jmp qword ptr [rip + fstat_ptr]
	.section .text.lseek,"ax",@progbits
	.globl lseek
lseek:
	jmp qword ptr [rip + lseek_ptr]
	.section .text.fflush,"ax",@progbits
	.globl fflush
fflush:
	jmp qword ptr [rip + fflush_ptr]
	.section .text.pthread_attr_init,"ax",@progbits
	.globl pthread_attr_init
pthread_attr_init:
	jmp qword ptr [rip + pthread_attr_init_ptr]
	.section .text.pthread_attr_setstacksize,"ax",@progbits
	.globl pthread_attr_setstacksize
pthread_attr_setstacksize:
	jmp qword ptr [rip + pthread_attr_setstacksize_ptr]
	.section .text.pthread_attr_destroy,"ax",@progbits
	.globl pthread_attr_destroy
pthread_attr_destroy:
	jmp qword ptr [rip + pthread_attr_destroy_ptr]
	.section .text.pthread_join,"ax",@progbits
	.globl pthread_join
pthread_join:
	jmp qword ptr [rip + pthread_join_ptr]
	.section .text.strrchr,"ax",@progbits
	.globl strrchr
strrchr:
	jmp qword ptr [rip + strrchr_ptr]
	.section .text.strnlen,"ax",@progbits
	.globl strnlen
strnlen:
	jmp qword ptr [rip + strnlen_ptr]
	.section .text.pthread_attr_setdetachstate,"ax",@progbits
	.globl pthread_attr_setdetachstate
pthread_attr_setdetachstate:
	jmp qword ptr [rip + pthread_attr_setdetachstate_ptr]
	.section .text.fwrite,"ax",@progbits
	.globl fwrite
fwrite:
	jmp qword ptr [rip + fwrite_ptr]
	.section .text.pwrite,"ax",@progbits
	.globl pwrite
pwrite:
	jmp qword ptr [rip + pwrite_ptr]
	.section .text.lstat,"ax",@progbits
	.globl lstat
lstat:
	jmp qword ptr [rip + lstat_ptr]
	.section .text.closedir,"ax",@progbits
	.globl closedir
closedir:
	jmp qword ptr [rip + closedir_ptr]
	.section .text.opendir,"ax",@progbits
	.globl opendir
opendir:
	jmp qword ptr [rip + opendir_ptr]
	.section .text.readdir,"ax",@progbits
	.globl readdir
readdir:
	jmp qword ptr [rip + readdir_ptr]
	.section .text.bind,"ax",@progbits
	.globl bind
bind:
	jmp qword ptr [rip + bind_ptr]
	.section .text.fcntl,"ax",@progbits
	.globl fcntl
fcntl:
	jmp qword ptr [rip + fcntl_ptr]
	.section .text.getsockopt,"ax",@progbits
	.globl getsockopt
getsockopt:
	jmp qword ptr [rip + getsockopt_ptr]
	.section .text.strncpy,"ax",@progbits
	.globl strncpy
strncpy:
	jmp qword ptr [rip + strncpy_ptr]
	.section .text.sscanf,"ax",@progbits
	.globl sscanf
sscanf:
	jmp qword ptr [rip + sscanf_ptr]
	.section .text.ftell,"ax",@progbits
	.globl ftell
ftell:
	jmp qword ptr [rip + ftell_ptr]
	.section .text.sceKernelGetTscFrequency,"ax",@progbits
	.globl sceKernelGetTscFrequency
sceKernelGetTscFrequency:
	jmp qword ptr [rip + sceKernelGetTscFrequency_ptr]
	.section .text.fseek,"ax",@progbits
	.globl fseek
fseek:
	jmp qword ptr [rip + fseek_ptr]
	.section .text.qsort,"ax",@progbits
	.globl qsort
qsort:
	jmp qword ptr [rip + qsort_ptr]
	.section .text.realloc,"ax",@progbits
	.globl realloc
realloc:
	jmp qword ptr [rip + realloc_ptr]
	.section .text.strtod,"ax",@progbits
	.globl strtod
strtod:
	jmp qword ptr [rip + strtod_ptr]
	.section .text.strspn,"ax",@progbits
	.globl strspn
strspn:
	jmp qword ptr [rip + strspn_ptr]
	.section .text.strncasecmp,"ax",@progbits
	.globl strncasecmp
strncasecmp:
	jmp qword ptr [rip + strncasecmp_ptr]
	.section .text.stpcpy,"ax",@progbits
	.globl stpcpy
stpcpy:
	jmp qword ptr [rip + stpcpy_ptr]
	.section .text.strcpy,"ax",@progbits
	.globl strcpy
strcpy:
	jmp qword ptr [rip + strcpy_ptr]
	.section .text.isalnum,"ax",@progbits
	.globl isalnum
isalnum:
	jmp qword ptr [rip + isalnum_ptr]
	.section .text.strtof,"ax",@progbits
	.globl strtof
strtof:
	jmp qword ptr [rip + strtof_ptr]
	.section .text.strtoul,"ax",@progbits
	.globl strtoul
strtoul:
	jmp qword ptr [rip + strtoul_ptr]
	.section .text.fdopen,"ax",@progbits
	.globl fdopen
fdopen:
	jmp qword ptr [rip + fdopen_ptr]
	.section .text.fchmod,"ax",@progbits
	.globl fchmod
fchmod:
	jmp qword ptr [rip + fchmod_ptr]
	.section .text.unlink,"ax",@progbits
	.globl unlink
unlink:
	jmp qword ptr [rip + unlink_ptr]
	.section .text.strtoull,"ax",@progbits
	.globl strtoull
strtoull:
	jmp qword ptr [rip + strtoull_ptr]
	.section .text.tolower,"ax",@progbits
	.globl tolower
tolower:
	jmp qword ptr [rip + tolower_ptr]
	.section .text.pthread_key_create,"ax",@progbits
	.globl pthread_key_create
pthread_key_create:
	jmp qword ptr [rip + pthread_key_create_ptr]
	.section .text.pthread_setspecific,"ax",@progbits
	.globl pthread_setspecific
pthread_setspecific:
	jmp qword ptr [rip + pthread_setspecific_ptr]
	.section .text.isalpha,"ax",@progbits
	.globl isalpha
isalpha:
	jmp qword ptr [rip + isalpha_ptr]
	.section .text.pthread_getspecific,"ax",@progbits
	.globl pthread_getspecific
pthread_getspecific:
	jmp qword ptr [rip + pthread_getspecific_ptr]
	.section .text.strpbrk,"ax",@progbits
	.globl strpbrk
strpbrk:
	jmp qword ptr [rip + strpbrk_ptr]
	.section .text.recvfrom,"ax",@progbits
	.globl recvfrom
recvfrom:
	jmp qword ptr [rip + recvfrom_ptr]
	.section .text.sendto,"ax",@progbits
	.globl sendto
sendto:
	jmp qword ptr [rip + sendto_ptr]
	.section .text.__inet_pton,"ax",@progbits
	.globl __inet_pton
__inet_pton:
	jmp qword ptr [rip + __inet_pton_ptr]
	.section .text.fmodf,"ax",@progbits
	.globl fmodf
fmodf:
	jmp qword ptr [rip + fmodf_ptr]
	.section .text.getsockname,"ax",@progbits
	.globl getsockname
getsockname:
	jmp qword ptr [rip + getsockname_ptr]
	.section .text.sincos,"ax",@progbits
	.globl sincos
sincos:
	jmp qword ptr [rip + sincos_ptr]
	.section .text.atan2,"ax",@progbits
	.globl atan2
atan2:
	jmp qword ptr [rip + atan2_ptr]
	.section .text.strdup,"ax",@progbits
	.globl strdup
strdup:
	jmp qword ptr [rip + strdup_ptr]
	.section .text.__stderrp,"ax",@progbits
	.globl __stderrp
__stderrp:
	jmp qword ptr [rip + __stderrp_ptr]
	.section .text.abort,"ax",@progbits
	.globl abort
abort:
	jmp qword ptr [rip + abort_ptr]
	.section .text.sceNetErrnoLoc,"ax",@progbits
	.globl sceNetErrnoLoc
sceNetErrnoLoc:
	jmp qword ptr [rip + sceNetErrnoLoc_ptr]
	.section .text.sceNetPoolCreate,"ax",@progbits
	.globl sceNetPoolCreate
sceNetPoolCreate:
	jmp qword ptr [rip + sceNetPoolCreate_ptr]
	.section .text.sceNetResolverCreate,"ax",@progbits
	.globl sceNetResolverCreate
sceNetResolverCreate:
	jmp qword ptr [rip + sceNetResolverCreate_ptr]
	.section .text.sceNetResolverDestroy,"ax",@progbits
	.globl sceNetResolverDestroy
sceNetResolverDestroy:
	jmp qword ptr [rip + sceNetResolverDestroy_ptr]
	.section .text.sceNetPoolDestroy,"ax",@progbits
	.globl sceNetPoolDestroy
sceNetPoolDestroy:
	jmp qword ptr [rip + sceNetPoolDestroy_ptr]
	.section .text.sceNetResolverStartNtoa,"ax",@progbits
	.globl sceNetResolverStartNtoa
sceNetResolverStartNtoa:
	jmp qword ptr [rip + sceNetResolverStartNtoa_ptr]
	.section .text.getifaddrs,"ax",@progbits
	.globl getifaddrs
getifaddrs:
	jmp qword ptr [rip + getifaddrs_ptr]
	.section .text.__inet_aton,"ax",@progbits
	.globl __inet_aton
__inet_aton:
	jmp qword ptr [rip + __inet_aton_ptr]
	.section .text.strlcpy,"ax",@progbits
	.globl strlcpy
strlcpy:
	jmp qword ptr [rip + strlcpy_ptr]
	.section .text.ioctl,"ax",@progbits
	.globl ioctl
ioctl:
	jmp qword ptr [rip + ioctl_ptr]
	.section .text.freeifaddrs,"ax",@progbits
	.globl freeifaddrs
freeifaddrs:
	jmp qword ptr [rip + freeifaddrs_ptr]
	.section .text._openat,"ax",@progbits
	.globl _openat
_openat:
	jmp qword ptr [rip + _openat_ptr]
	.section .text.listen,"ax",@progbits
	.globl listen
listen:
	jmp qword ptr [rip + listen_ptr]
	.section .text.accept,"ax",@progbits
	.globl accept
accept:
	jmp qword ptr [rip + accept_ptr]
	.section .text.__inet_ntoa,"ax",@progbits
	.globl __inet_ntoa
__inet_ntoa:
	jmp qword ptr [rip + __inet_ntoa_ptr]
	.section .text.getpeername,"ax",@progbits
	.globl getpeername
getpeername:
	jmp qword ptr [rip + getpeername_ptr]
	.section .text.fgetc,"ax",@progbits
	.globl fgetc
fgetc:
	jmp qword ptr [rip + fgetc_ptr]
	.section .text.ldexp,"ax",@progbits
	.globl ldexp
ldexp:
	jmp qword ptr [rip + ldexp_ptr]
	.section .text.log,"ax",@progbits
	.globl log
log:
	jmp qword ptr [rip + log_ptr]
	.section .text.exp,"ax",@progbits
	.globl exp
exp:
	jmp qword ptr [rip + exp_ptr]
	.section .text.pow,"ax",@progbits
	.globl pow
pow:
	jmp qword ptr [rip + pow_ptr]
	.section .text.sin,"ax",@progbits
	.globl sin
sin:
	jmp qword ptr [rip + sin_ptr]
	.section .text.setjmp,"ax",@progbits
	.globl setjmp
setjmp:
	jmp qword ptr [rip + setjmp_ptr]
	.section .text.longjmp,"ax",@progbits
	.globl longjmp
longjmp:
	jmp qword ptr [rip + longjmp_ptr]
	.section .text.fputc,"ax",@progbits
	.globl fputc
fputc:
	jmp qword ptr [rip + fputc_ptr]
