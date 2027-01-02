// ============================================================================
//  Syscalls
//  Direct system calls and the system call stubs of the C library.
//
//  In this file:
//    Making System Calls                          3
//    Processes And Accounts                       28
//    Files And Links                              34
//    Folder Relative Calls                        19
//    Asynchronous File Access                     16
//    Message Queues                               12
//    Modules And Processors                       18
// ============================================================================

#include "functions.h"

// ============================================================================
//  Making System Calls
// ============================================================================

// Calls the resolved kernel syscall gadget with the given number and arguments.
int64 do_syscall(int64 arg_1, int64 text, int64 text_2, int64 arg_2) {
    int64 value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    return syscall_gadget_address(text, text_2, arg_2, arg_2, value_1, value_2);
}

// Executes a syscall instruction directly.
// clang-format off
int64  raw_syscall(int64 arg_1, int64 arg_2, int64 arg_3)
{
  int64 result;

  result = arg_1;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_syscall(void) {
    ;
}

// ============================================================================
//  Processes And Accounts
// ============================================================================

// System call stub.
int64 sys_fork(const char *text_1, int arg_1, int arg_2, int64 arg_3) {
    return open(text_1, arg_1, arg_2);
}

// Empty padding function.
void empty_stub_after_fork(void) {
    ;
}

// System call stub.
int64 sys_wait4(void *pointer_1, uint32 arg_1, int64 arg_2, int64 arg_3) {
    return poll((struct poll_fd *)pointer_1, arg_1, arg_2);
}

// Empty padding function.
void empty_stub_after_wait4(void) {
    ;
}

// System call stub.
// clang-format off
int64  ptrace(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 26;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_ptrace(void) {
    ;
}

// System call stub.
// clang-format off
int64 ktrace(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 45;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_ktrace(void) {
    ;
}

// System call stub.
int64 sys_setlogin(int arg_1, int arg_2, int64 arg_3, int64 arg_4) {
    return listen(arg_1, arg_2);
}

// Empty padding function.
void empty_stub_after_setlogin(void) {
    ;
}

// System call stub.
int64 sys_reboot(int arg_1, int arg_2, int arg_3, char *text_1, int *pointer_1) {
    return getsockopt(arg_1, arg_2, arg_3, text_1, pointer_1);
}

// Empty padding function.
void empty_stub_after_reboot(void) {
    ;
}

// System call stub.
int64 sys_umask(int arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    {
        exit(arg_1);
        return 0;
    }
}

// Empty padding function.
void empty_stub_after_umask(void) {
    ;
}

// System call stub.
// clang-format off
int64 sys_chroot(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 61;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_chroot(void) {
    ;
}

// System call stub.
// clang-format off
int64 sys_vfork(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 66;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_vfork(void) {
    ;
}

// System call stub.
int64 sys_setpgid(const char *text_1, const char *text_2) {
    return rename(text_1, text_2);
}

// Empty padding function.
void empty_stub_after_setpgid(void) {
    ;
}

// System call stub.
int64 sys_swapon(const char *text_1, int arg_1, int64 arg_2, int64 arg_3) {
    return creat(text_1, arg_1);
}

// Empty padding function.
void empty_stub_after_swapon(void) {
    ;
}

// System call stub.
int64 sys_setsid(int arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return sched_get_priority_min(arg_1);
}

// Empty padding function.
void empty_stub_after_setsid(void) {
    ;
}

// System call stub.
// clang-format off
int64 utrace(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 335;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_utrace(void) {
    ;
}

// System call stub.
// clang-format off
int64 kenv(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 390;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_kenv(void) {
    ;
}

// ============================================================================
//  Files And Links
// ============================================================================

// System call stub.
int64 sys_link(uint64 arg_1, uint64 arg_2, uint64 arg_3, uint64 arg_4, uint64 arg_5, uint64 arg_6) {
    return mmap(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6);
}

// Empty padding function.
void empty_stub_after_link(void) {
    ;
}

// System call stub.
// clang-format off
int64 sys_fchdir(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 13;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_fchdir(void) {
    ;
}

// System call stub.
int64 sys_chown(uint32 arg_1, uint32 arg_2, uint64 arg_3, int64 arg_4) {
    return ioctl(arg_1, arg_2, arg_3);
}

// Empty padding function.
void empty_stub_after_chown(void) {
    ;
}

// System call stub.
int64 sys_dup(int arg_1, int arg_2, int arg_3, int64 arg_4) {
    return socket(arg_1, arg_2, arg_3);
}

// Empty padding function.
void empty_stub_after_dup(void) {
    ;
}

// System call stub.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/loader/syscalls.s.
int64 sys_revoke(uint64 arg_1, uint64 arg_2, void *pointer_1, void *pointer_2) {
    return sys_clone(arg_1, arg_2, pointer_1, pointer_2);
}
#endif

// Empty padding function.
void empty_stub_after_revoke(void) {
    ;
}

// System call stub.
int64 sys_symlink(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return ((int64 (*)())sys_fork)();
}

// Empty padding function.
void empty_stub_after_symlink(void) {
    ;
}

// System call stub.
int64 sys_readlink(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return ((int64 (*)())sys_vfork)();
}

// Empty padding function.
void empty_stub_after_readlink(void) {
    ;
}

// System call stub.
// clang-format off
int64 sys_fchown(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 123;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_fchown(void) {
    ;
}

// System call stub.
// clang-format off
int64 sys_pathconf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 191;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_pathconf(void) {
    ;
}

// System call stub.
// clang-format off
int64 sys_fpathconf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 192;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_fpathconf(void) {
    ;
}

// System call stub.
// clang-format off
int64 sys_lchown(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 254;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_lchown(void) {
    ;
}

// System call stub.
// clang-format off
int64 sys_lchmod(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 274;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_lchmod(void) {
    ;
}

// System call stub.
// clang-format off
int64  sys_lutimes(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 276;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_lutimes(void) {
    ;
}

// System call stub.
// clang-format off
int64 sys_lchflags(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 391;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_lchflags(void) {
    ;
}

// System call stub.
// clang-format off
int64 getfsstat(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 395;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_getfsstat(void) {
    ;
}

// System call stub.
// clang-format off
int64 statfs(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 396;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_statfs(void) {
    ;
}

// System call stub.
// clang-format off
int64 fstatfs(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 397;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_fstatfs(void) {
    ;
}

// ============================================================================
//  Folder Relative Calls
// ============================================================================

// System call stub.
// clang-format off
int64 sys_fchmodat(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 490;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_fchmodat(void) {
    ;
}

// System call stub.
// clang-format off
int64 sys_fchownat(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 491;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_fchownat(void) {
    ;
}

// System call stub.
// clang-format off
int64 sys_fstatat(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 493;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_fstatat(void) {
    ;
}

// System call stub.
// clang-format off
int64 sys_futimesat(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 494;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_futimesat(void) {
    ;
}

// System call stub.
// clang-format off
int64 sys_linkat(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 495;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_linkat(void) {
    ;
}

// System call stub.
// clang-format off
int64 sys_mkdirat(void)
{
  int64 result;

  result = 496;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_mkdirat(void) {
    ;
}

// Empty padding function.
void empty_stub_after_openat(void) {
    ;
}

// System call stub.
// clang-format off
int64 sys_renameat(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 501;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_renameat(void) {
    ;
}

// System call stub.
// clang-format off
int64 sys_symlinkat(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 502;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_symlinkat(void) {
    ;
}

// System call stub.
// clang-format off
int64 sys_unlinkat(void)
{
  int64 result;

  result = 503;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_unlinkat(void) {
    ;
}

// ============================================================================
//  Asynchronous File Access
// ============================================================================

// System call stub.
// clang-format off
int64 aio_read(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 255;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_aio_read(void) {
    ;
}

// System call stub.
// clang-format off
int64 aio_write(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 256;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_aio_write(void) {
    ;
}

// System call stub.
// clang-format off
int64 aio_return(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 314;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_aio_return(void) {
    ;
}

// System call stub.
// clang-format off
int64 aio_suspend(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 315;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_aio_suspend(void) {
    ;
}

// System call stub.
// clang-format off
int64 aio_cancel(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 316;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_aio_cancel(void) {
    ;
}

// System call stub.
// clang-format off
int64 aio_error(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 317;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_aio_error(void) {
    ;
}

// System call stub.
// clang-format off
int64 aio_waitcomplete(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 359;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_aio_waitcomplete(void) {
    ;
}

// System call stub.
// clang-format off
int64 aio_fsync(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 465;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_aio_fsync(void) {
    ;
}

// ============================================================================
//  Message Queues
// ============================================================================

// System call stub.
// clang-format off
int64 kmq_open(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 457;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_kmq_open(void) {
    ;
}

// System call stub.
// clang-format off
int64 kmq_setattr(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 458;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_kmq_setattr(void) {
    ;
}

// System call stub.
// clang-format off
int64 kmq_timedreceive(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 459;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_kmq_timedreceive(void) {
    ;
}

// System call stub.
// clang-format off
int64 kmq_timedsend(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 460;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_kmq_timedsend(void) {
    ;
}

// System call stub.
// clang-format off
int64 kmq_notify(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 461;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_kmq_notify(void) {
    ;
}

// System call stub.
// clang-format off
int64 kmq_unlink(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 462;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_kmq_unlink(void) {
    ;
}

// ============================================================================
//  Modules And Processors
// ============================================================================

// System call stub.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/loader/syscalls.s.
int64 sys_kldload(int arg_1, const char *text_1, void *pointer_1, int *pointer_2, int arg_2) {
    return sys_open_by_handle_at(arg_1, text_1, pointer_1, pointer_2, arg_2);
}
#endif

// Empty padding function.
void empty_stub_after_kldload(void) {
    ;
}

// System call stub.
// clang-format off
int64  kldunload(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 305;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_kldunload(void) {
    ;
}

// System call stub.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/loader/syscalls.s.
int64 kldfind(int arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return sys_syncfs(arg_1);
}
#endif

// Empty padding function.
void empty_stub_after_kldfind(void) {
    ;
}

// System call stub.
int64 kldnext(void *pointer_1, uint32 arg_1, uint32 arg_2, int64 arg_3) {
    return sendmmsg((int)pointer_1, *(struct mmsghdr **)&arg_1, arg_2, arg_3);
}

// Empty padding function.
void empty_stub_after_kldnext(void) {
    ;
}

// System call stub.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/loader/syscalls.s.
int64 kldstat(int arg_1, int arg_2, int64 arg_3, int64 arg_4) {
    return sys_setns(arg_1, arg_2);
}
#endif

// Empty padding function.
void empty_stub_after_kldstat(void) {
    ;
}

// System call stub.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/loader/syscalls.s.
int64 sys_kldfirstmod(uint32 *pointer_1, uint32 *pointer_2, void *pointer_3) {
    return sys_getcpu(pointer_1, pointer_2, pointer_3);
}
#endif

// Empty padding function.
void empty_stub_after_kldfirstmod(void) {
    ;
}

// System call stub.
// clang-format off
int64 kldsym(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 337;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_kldsym(void) {
    ;
}

// System call stub.
// clang-format off
int64 cpuset(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 484;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_cpuset(void) {
    ;
}

// System call stub.
// clang-format off
int64 cpuset_setid(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 485;
  __asm { syscall }
  return result;
}
// clang-format on

// Empty padding function.
void empty_stub_after_cpuset_setid(void) {
    ;
}
