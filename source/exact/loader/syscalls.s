// The exact code of loader/syscalls.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Calls the resolved kernel syscall gadget with the given number and arguments.
.ifndef FROM_C_do_syscall
	.section .text.do_syscall,"ax",@progbits
	.globl do_syscall
	.type do_syscall,@function
do_syscall:
	mov rax, rdi
	mov rdi, rsi
	mov rsi, rdx
	mov rdx, rcx
	mov r10, r8
	mov r8, r9
	mov r9, qword ptr [rsp + 8]
	call qword ptr [rip + syscall_gadget_address]
	ret
	.size do_syscall, . - do_syscall
.endif

// Executes a syscall instruction directly.
.ifndef FROM_C_raw_syscall
	.section .text.raw_syscall,"ax",@progbits
	.globl raw_syscall
	.type raw_syscall,@function
raw_syscall:
	mov rax, rdi
	mov rdi, rsi
	mov rsi, rdx
	mov rdx, rcx
	mov r10, r8
	mov r8, r9
	mov r9, qword ptr [rsp + 8]
	syscall
	ret
	.size raw_syscall, . - raw_syscall
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_syscall
	.section .text.empty_stub_after_syscall,"ax",@progbits
	.globl empty_stub_after_syscall
	.type empty_stub_after_syscall,@function
empty_stub_after_syscall:
	ret
	int3
	int3
	int3
	int3
	int3
	.size empty_stub_after_syscall, . - empty_stub_after_syscall
.endif

// System call stub.
.ifndef FROM_C_sys_fork
	.section .text.sys_fork,"ax",@progbits
	.globl sys_fork
	.type sys_fork,@function
sys_fork:
	mov rax, 2
	mov r10, rcx
	syscall
	ret
	.size sys_fork, . - sys_fork
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_fork
	.section .text.empty_stub_after_fork,"ax",@progbits
	.globl empty_stub_after_fork
	.type empty_stub_after_fork,@function
empty_stub_after_fork:
	ret
	int3
	int3
	.size empty_stub_after_fork, . - empty_stub_after_fork
.endif

// System call stub.
.ifndef FROM_C_sys_wait4
	.section .text.sys_wait4,"ax",@progbits
	.globl sys_wait4
	.type sys_wait4,@function
sys_wait4:
	mov rax, 7
	mov r10, rcx
	syscall
	ret
	.size sys_wait4, . - sys_wait4
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_wait4
	.section .text.empty_stub_after_wait4,"ax",@progbits
	.globl empty_stub_after_wait4
	.type empty_stub_after_wait4,@function
empty_stub_after_wait4:
	ret
	int3
	int3
	.size empty_stub_after_wait4, . - empty_stub_after_wait4
.endif

// System call stub.
.ifndef FROM_C_sys_link
	.section .text.sys_link,"ax",@progbits
	.globl sys_link
	.type sys_link,@function
sys_link:
	mov rax, 9
	mov r10, rcx
	syscall
	ret
	.size sys_link, . - sys_link
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_link
	.section .text.empty_stub_after_link,"ax",@progbits
	.globl empty_stub_after_link
	.type empty_stub_after_link,@function
empty_stub_after_link:
	ret
	int3
	int3
	.size empty_stub_after_link, . - empty_stub_after_link
.endif

// System call stub.
.ifndef FROM_C_sys_fchdir
	.section .text.sys_fchdir,"ax",@progbits
	.globl sys_fchdir
	.type sys_fchdir,@function
sys_fchdir:
	mov rax, 13
	mov r10, rcx
	syscall
	ret
	.size sys_fchdir, . - sys_fchdir
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_fchdir
	.section .text.empty_stub_after_fchdir,"ax",@progbits
	.globl empty_stub_after_fchdir
	.type empty_stub_after_fchdir,@function
empty_stub_after_fchdir:
	ret
	int3
	int3
	.size empty_stub_after_fchdir, . - empty_stub_after_fchdir
.endif

// System call stub.
.ifndef FROM_C_sys_chown
	.section .text.sys_chown,"ax",@progbits
	.globl sys_chown
	.type sys_chown,@function
sys_chown:
	mov rax, 16
	mov r10, rcx
	syscall
	ret
	.size sys_chown, . - sys_chown
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_chown
	.section .text.empty_stub_after_chown,"ax",@progbits
	.globl empty_stub_after_chown
	.type empty_stub_after_chown,@function
empty_stub_after_chown:
	ret
	int3
	int3
	.size empty_stub_after_chown, . - empty_stub_after_chown
.endif

// System call stub.
.ifndef FROM_C_ptrace
	.section .text.ptrace,"ax",@progbits
	.globl ptrace
	.type ptrace,@function
ptrace:
	mov rax, 26
	mov r10, rcx
	syscall
	ret
	.size ptrace, . - ptrace
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_ptrace
	.section .text.empty_stub_after_ptrace,"ax",@progbits
	.globl empty_stub_after_ptrace
	.type empty_stub_after_ptrace,@function
empty_stub_after_ptrace:
	ret
	int3
	int3
	.size empty_stub_after_ptrace, . - empty_stub_after_ptrace
.endif

// System call stub.
.ifndef FROM_C_sys_dup
	.section .text.sys_dup,"ax",@progbits
	.globl sys_dup
	.type sys_dup,@function
sys_dup:
	mov rax, 41
	mov r10, rcx
	syscall
	ret
	.size sys_dup, . - sys_dup
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_dup
	.section .text.empty_stub_after_dup,"ax",@progbits
	.globl empty_stub_after_dup
	.type empty_stub_after_dup,@function
empty_stub_after_dup:
	ret
	int3
	int3
	.size empty_stub_after_dup, . - empty_stub_after_dup
.endif

// System call stub.
.ifndef FROM_C_ktrace
	.section .text.ktrace,"ax",@progbits
	.globl ktrace
	.type ktrace,@function
ktrace:
	mov rax, 45
	mov r10, rcx
	syscall
	ret
	.size ktrace, . - ktrace
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_ktrace
	.section .text.empty_stub_after_ktrace,"ax",@progbits
	.globl empty_stub_after_ktrace
	.type empty_stub_after_ktrace,@function
empty_stub_after_ktrace:
	ret
	int3
	int3
	.size empty_stub_after_ktrace, . - empty_stub_after_ktrace
.endif

// System call stub.
.ifndef FROM_C_sys_setlogin
	.section .text.sys_setlogin,"ax",@progbits
	.globl sys_setlogin
	.type sys_setlogin,@function
sys_setlogin:
	mov rax, 50
	mov r10, rcx
	syscall
	ret
	.size sys_setlogin, . - sys_setlogin
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_setlogin
	.section .text.empty_stub_after_setlogin,"ax",@progbits
	.globl empty_stub_after_setlogin
	.type empty_stub_after_setlogin,@function
empty_stub_after_setlogin:
	ret
	int3
	int3
	.size empty_stub_after_setlogin, . - empty_stub_after_setlogin
.endif

// System call stub.
.ifndef FROM_C_sys_reboot
	.section .text.sys_reboot,"ax",@progbits
	.globl sys_reboot
	.type sys_reboot,@function
sys_reboot:
	mov rax, 55
	mov r10, rcx
	syscall
	ret
	.size sys_reboot, . - sys_reboot
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_reboot
	.section .text.empty_stub_after_reboot,"ax",@progbits
	.globl empty_stub_after_reboot
	.type empty_stub_after_reboot,@function
empty_stub_after_reboot:
	ret
	int3
	int3
	.size empty_stub_after_reboot, . - empty_stub_after_reboot
.endif

// System call stub.
.ifndef FROM_C_sys_revoke
	.section .text.sys_revoke,"ax",@progbits
	.globl sys_revoke
	.type sys_revoke,@function
sys_revoke:
	mov rax, 56
	mov r10, rcx
	syscall
	ret
	.size sys_revoke, . - sys_revoke
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_revoke
	.section .text.empty_stub_after_revoke,"ax",@progbits
	.globl empty_stub_after_revoke
	.type empty_stub_after_revoke,@function
empty_stub_after_revoke:
	ret
	int3
	int3
	.size empty_stub_after_revoke, . - empty_stub_after_revoke
.endif

// System call stub.
.ifndef FROM_C_sys_symlink
	.section .text.sys_symlink,"ax",@progbits
	.globl sys_symlink
	.type sys_symlink,@function
sys_symlink:
	mov rax, 57
	mov r10, rcx
	syscall
	ret
	.size sys_symlink, . - sys_symlink
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_symlink
	.section .text.empty_stub_after_symlink,"ax",@progbits
	.globl empty_stub_after_symlink
	.type empty_stub_after_symlink,@function
empty_stub_after_symlink:
	ret
	int3
	int3
	.size empty_stub_after_symlink, . - empty_stub_after_symlink
.endif

// System call stub.
.ifndef FROM_C_sys_readlink
	.section .text.sys_readlink,"ax",@progbits
	.globl sys_readlink
	.type sys_readlink,@function
sys_readlink:
	mov rax, 58
	mov r10, rcx
	syscall
	ret
	.size sys_readlink, . - sys_readlink
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_readlink
	.section .text.empty_stub_after_readlink,"ax",@progbits
	.globl empty_stub_after_readlink
	.type empty_stub_after_readlink,@function
empty_stub_after_readlink:
	ret
	int3
	int3
	.size empty_stub_after_readlink, . - empty_stub_after_readlink
.endif

// System call stub.
.ifndef FROM_C_sys_umask
	.section .text.sys_umask,"ax",@progbits
	.globl sys_umask
	.type sys_umask,@function
sys_umask:
	mov rax, 60
	mov r10, rcx
	syscall
	ret
	.size sys_umask, . - sys_umask
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_umask
	.section .text.empty_stub_after_umask,"ax",@progbits
	.globl empty_stub_after_umask
	.type empty_stub_after_umask,@function
empty_stub_after_umask:
	ret
	int3
	int3
	.size empty_stub_after_umask, . - empty_stub_after_umask
.endif

// System call stub.
.ifndef FROM_C_sys_chroot
	.section .text.sys_chroot,"ax",@progbits
	.globl sys_chroot
	.type sys_chroot,@function
sys_chroot:
	mov rax, 61
	mov r10, rcx
	syscall
	ret
	.size sys_chroot, . - sys_chroot
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_chroot
	.section .text.empty_stub_after_chroot,"ax",@progbits
	.globl empty_stub_after_chroot
	.type empty_stub_after_chroot,@function
empty_stub_after_chroot:
	ret
	int3
	int3
	.size empty_stub_after_chroot, . - empty_stub_after_chroot
.endif

// System call stub.
.ifndef FROM_C_sys_vfork
	.section .text.sys_vfork,"ax",@progbits
	.globl sys_vfork
	.type sys_vfork,@function
sys_vfork:
	mov rax, 66
	mov r10, rcx
	syscall
	ret
	.size sys_vfork, . - sys_vfork
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_vfork
	.section .text.empty_stub_after_vfork,"ax",@progbits
	.globl empty_stub_after_vfork
	.type empty_stub_after_vfork,@function
empty_stub_after_vfork:
	ret
	int3
	int3
	.size empty_stub_after_vfork, . - empty_stub_after_vfork
.endif

// System call stub.
.ifndef FROM_C_sys_setpgid
	.section .text.sys_setpgid,"ax",@progbits
	.globl sys_setpgid
	.type sys_setpgid,@function
sys_setpgid:
	mov rax, 82
	mov r10, rcx
	syscall
	ret
	.size sys_setpgid, . - sys_setpgid
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_setpgid
	.section .text.empty_stub_after_setpgid,"ax",@progbits
	.globl empty_stub_after_setpgid
	.type empty_stub_after_setpgid,@function
empty_stub_after_setpgid:
	ret
	int3
	int3
	.size empty_stub_after_setpgid, . - empty_stub_after_setpgid
.endif

// System call stub.
.ifndef FROM_C_sys_swapon
	.section .text.sys_swapon,"ax",@progbits
	.globl sys_swapon
	.type sys_swapon,@function
sys_swapon:
	mov rax, 85
	mov r10, rcx
	syscall
	ret
	.size sys_swapon, . - sys_swapon
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_swapon
	.section .text.empty_stub_after_swapon,"ax",@progbits
	.globl empty_stub_after_swapon
	.type empty_stub_after_swapon,@function
empty_stub_after_swapon:
	ret
	int3
	int3
	.size empty_stub_after_swapon, . - empty_stub_after_swapon
.endif

// System call stub.
.ifndef FROM_C_sys_fchown
	.section .text.sys_fchown,"ax",@progbits
	.globl sys_fchown
	.type sys_fchown,@function
sys_fchown:
	mov rax, 123
	mov r10, rcx
	syscall
	ret
	.size sys_fchown, . - sys_fchown
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_fchown
	.section .text.empty_stub_after_fchown,"ax",@progbits
	.globl empty_stub_after_fchown
	.type empty_stub_after_fchown,@function
empty_stub_after_fchown:
	ret
	int3
	int3
	.size empty_stub_after_fchown, . - empty_stub_after_fchown
.endif

// System call stub.
.ifndef FROM_C_sys_setsid
	.section .text.sys_setsid,"ax",@progbits
	.globl sys_setsid
	.type sys_setsid,@function
sys_setsid:
	mov rax, 147
	mov r10, rcx
	syscall
	ret
	.size sys_setsid, . - sys_setsid
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_setsid
	.section .text.empty_stub_after_setsid,"ax",@progbits
	.globl empty_stub_after_setsid
	.type empty_stub_after_setsid,@function
empty_stub_after_setsid:
	ret
	int3
	int3
	.size empty_stub_after_setsid, . - empty_stub_after_setsid
.endif

// System call stub.
.ifndef FROM_C_sys_pathconf
	.section .text.sys_pathconf,"ax",@progbits
	.globl sys_pathconf
	.type sys_pathconf,@function
sys_pathconf:
	mov rax, 191
	mov r10, rcx
	syscall
	ret
	.size sys_pathconf, . - sys_pathconf
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_pathconf
	.section .text.empty_stub_after_pathconf,"ax",@progbits
	.globl empty_stub_after_pathconf
	.type empty_stub_after_pathconf,@function
empty_stub_after_pathconf:
	ret
	int3
	int3
	.size empty_stub_after_pathconf, . - empty_stub_after_pathconf
.endif

// System call stub.
.ifndef FROM_C_sys_fpathconf
	.section .text.sys_fpathconf,"ax",@progbits
	.globl sys_fpathconf
	.type sys_fpathconf,@function
sys_fpathconf:
	mov rax, 192
	mov r10, rcx
	syscall
	ret
	.size sys_fpathconf, . - sys_fpathconf
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_fpathconf
	.section .text.empty_stub_after_fpathconf,"ax",@progbits
	.globl empty_stub_after_fpathconf
	.type empty_stub_after_fpathconf,@function
empty_stub_after_fpathconf:
	ret
	int3
	int3
	.size empty_stub_after_fpathconf, . - empty_stub_after_fpathconf
.endif

// System call stub.
.ifndef FROM_C_sys_lchown
	.section .text.sys_lchown,"ax",@progbits
	.globl sys_lchown
	.type sys_lchown,@function
sys_lchown:
	mov rax, 254
	mov r10, rcx
	syscall
	ret
	.size sys_lchown, . - sys_lchown
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_lchown
	.section .text.empty_stub_after_lchown,"ax",@progbits
	.globl empty_stub_after_lchown
	.type empty_stub_after_lchown,@function
empty_stub_after_lchown:
	ret
	int3
	int3
	.size empty_stub_after_lchown, . - empty_stub_after_lchown
.endif

// System call stub.
.ifndef FROM_C_aio_read
	.section .text.aio_read,"ax",@progbits
	.globl aio_read
	.type aio_read,@function
aio_read:
	mov rax, 255
	mov r10, rcx
	syscall
	ret
	.size aio_read, . - aio_read
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_aio_read
	.section .text.empty_stub_after_aio_read,"ax",@progbits
	.globl empty_stub_after_aio_read
	.type empty_stub_after_aio_read,@function
empty_stub_after_aio_read:
	ret
	int3
	int3
	.size empty_stub_after_aio_read, . - empty_stub_after_aio_read
.endif

// System call stub.
.ifndef FROM_C_aio_write
	.section .text.aio_write,"ax",@progbits
	.globl aio_write
	.type aio_write,@function
aio_write:
	mov rax, 256
	mov r10, rcx
	syscall
	ret
	.size aio_write, . - aio_write
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_aio_write
	.section .text.empty_stub_after_aio_write,"ax",@progbits
	.globl empty_stub_after_aio_write
	.type empty_stub_after_aio_write,@function
empty_stub_after_aio_write:
	ret
	int3
	int3
	.size empty_stub_after_aio_write, . - empty_stub_after_aio_write
.endif

// System call stub.
.ifndef FROM_C_sys_lchmod
	.section .text.sys_lchmod,"ax",@progbits
	.globl sys_lchmod
	.type sys_lchmod,@function
sys_lchmod:
	mov rax, 274
	mov r10, rcx
	syscall
	ret
	.size sys_lchmod, . - sys_lchmod
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_lchmod
	.section .text.empty_stub_after_lchmod,"ax",@progbits
	.globl empty_stub_after_lchmod
	.type empty_stub_after_lchmod,@function
empty_stub_after_lchmod:
	ret
	int3
	int3
	.size empty_stub_after_lchmod, . - empty_stub_after_lchmod
.endif

// System call stub.
.ifndef FROM_C_sys_lutimes
	.section .text.sys_lutimes,"ax",@progbits
	.globl sys_lutimes
	.type sys_lutimes,@function
sys_lutimes:
	mov rax, 276
	mov r10, rcx
	syscall
	ret
	.size sys_lutimes, . - sys_lutimes
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_lutimes
	.section .text.empty_stub_after_lutimes,"ax",@progbits
	.globl empty_stub_after_lutimes
	.type empty_stub_after_lutimes,@function
empty_stub_after_lutimes:
	ret
	int3
	int3
	.size empty_stub_after_lutimes, . - empty_stub_after_lutimes
.endif

// System call stub.
.ifndef FROM_C_sys_kldload
	.section .text.sys_kldload,"ax",@progbits
	.globl sys_kldload
	.type sys_kldload,@function
sys_kldload:
	mov rax, 304
	mov r10, rcx
	syscall
	ret
	.size sys_kldload, . - sys_kldload
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_kldload
	.section .text.empty_stub_after_kldload,"ax",@progbits
	.globl empty_stub_after_kldload
	.type empty_stub_after_kldload,@function
empty_stub_after_kldload:
	ret
	int3
	int3
	.size empty_stub_after_kldload, . - empty_stub_after_kldload
.endif

// System call stub.
.ifndef FROM_C_kldunload
	.section .text.kldunload,"ax",@progbits
	.globl kldunload
	.type kldunload,@function
kldunload:
	mov rax, 305
	mov r10, rcx
	syscall
	ret
	.size kldunload, . - kldunload
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_kldunload
	.section .text.empty_stub_after_kldunload,"ax",@progbits
	.globl empty_stub_after_kldunload
	.type empty_stub_after_kldunload,@function
empty_stub_after_kldunload:
	ret
	int3
	int3
	.size empty_stub_after_kldunload, . - empty_stub_after_kldunload
.endif

// System call stub.
.ifndef FROM_C_kldfind
	.section .text.kldfind,"ax",@progbits
	.globl kldfind
	.type kldfind,@function
kldfind:
	mov rax, 306
	mov r10, rcx
	syscall
	ret
	.size kldfind, . - kldfind
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_kldfind
	.section .text.empty_stub_after_kldfind,"ax",@progbits
	.globl empty_stub_after_kldfind
	.type empty_stub_after_kldfind,@function
empty_stub_after_kldfind:
	ret
	int3
	int3
	.size empty_stub_after_kldfind, . - empty_stub_after_kldfind
.endif

// System call stub.
.ifndef FROM_C_kldnext
	.section .text.kldnext,"ax",@progbits
	.globl kldnext
	.type kldnext,@function
kldnext:
	mov rax, 307
	mov r10, rcx
	syscall
	ret
	.size kldnext, . - kldnext
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_kldnext
	.section .text.empty_stub_after_kldnext,"ax",@progbits
	.globl empty_stub_after_kldnext
	.type empty_stub_after_kldnext,@function
empty_stub_after_kldnext:
	ret
	int3
	int3
	.size empty_stub_after_kldnext, . - empty_stub_after_kldnext
.endif

// System call stub.
.ifndef FROM_C_kldstat
	.section .text.kldstat,"ax",@progbits
	.globl kldstat
	.type kldstat,@function
kldstat:
	mov rax, 308
	mov r10, rcx
	syscall
	ret
	.size kldstat, . - kldstat
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_kldstat
	.section .text.empty_stub_after_kldstat,"ax",@progbits
	.globl empty_stub_after_kldstat
	.type empty_stub_after_kldstat,@function
empty_stub_after_kldstat:
	ret
	int3
	int3
	.size empty_stub_after_kldstat, . - empty_stub_after_kldstat
.endif

// System call stub.
.ifndef FROM_C_sys_kldfirstmod
	.section .text.sys_kldfirstmod,"ax",@progbits
	.globl sys_kldfirstmod
	.type sys_kldfirstmod,@function
sys_kldfirstmod:
	mov rax, 309
	mov r10, rcx
	syscall
	ret
	.size sys_kldfirstmod, . - sys_kldfirstmod
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_kldfirstmod
	.section .text.empty_stub_after_kldfirstmod,"ax",@progbits
	.globl empty_stub_after_kldfirstmod
	.type empty_stub_after_kldfirstmod,@function
empty_stub_after_kldfirstmod:
	ret
	int3
	int3
	.size empty_stub_after_kldfirstmod, . - empty_stub_after_kldfirstmod
.endif

// System call stub.
.ifndef FROM_C_aio_return
	.section .text.aio_return,"ax",@progbits
	.globl aio_return
	.type aio_return,@function
aio_return:
	mov rax, 314
	mov r10, rcx
	syscall
	ret
	.size aio_return, . - aio_return
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_aio_return
	.section .text.empty_stub_after_aio_return,"ax",@progbits
	.globl empty_stub_after_aio_return
	.type empty_stub_after_aio_return,@function
empty_stub_after_aio_return:
	ret
	int3
	int3
	.size empty_stub_after_aio_return, . - empty_stub_after_aio_return
.endif

// System call stub.
.ifndef FROM_C_aio_suspend
	.section .text.aio_suspend,"ax",@progbits
	.globl aio_suspend
	.type aio_suspend,@function
aio_suspend:
	mov rax, 315
	mov r10, rcx
	syscall
	ret
	.size aio_suspend, . - aio_suspend
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_aio_suspend
	.section .text.empty_stub_after_aio_suspend,"ax",@progbits
	.globl empty_stub_after_aio_suspend
	.type empty_stub_after_aio_suspend,@function
empty_stub_after_aio_suspend:
	ret
	int3
	int3
	.size empty_stub_after_aio_suspend, . - empty_stub_after_aio_suspend
.endif

// System call stub.
.ifndef FROM_C_aio_cancel
	.section .text.aio_cancel,"ax",@progbits
	.globl aio_cancel
	.type aio_cancel,@function
aio_cancel:
	mov rax, 316
	mov r10, rcx
	syscall
	ret
	.size aio_cancel, . - aio_cancel
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_aio_cancel
	.section .text.empty_stub_after_aio_cancel,"ax",@progbits
	.globl empty_stub_after_aio_cancel
	.type empty_stub_after_aio_cancel,@function
empty_stub_after_aio_cancel:
	ret
	int3
	int3
	.size empty_stub_after_aio_cancel, . - empty_stub_after_aio_cancel
.endif

// System call stub.
.ifndef FROM_C_aio_error
	.section .text.aio_error,"ax",@progbits
	.globl aio_error
	.type aio_error,@function
aio_error:
	mov rax, 317
	mov r10, rcx
	syscall
	ret
	.size aio_error, . - aio_error
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_aio_error
	.section .text.empty_stub_after_aio_error,"ax",@progbits
	.globl empty_stub_after_aio_error
	.type empty_stub_after_aio_error,@function
empty_stub_after_aio_error:
	ret
	int3
	int3
	.size empty_stub_after_aio_error, . - empty_stub_after_aio_error
.endif

// System call stub.
.ifndef FROM_C_utrace
	.section .text.utrace,"ax",@progbits
	.globl utrace
	.type utrace,@function
utrace:
	mov rax, 335
	mov r10, rcx
	syscall
	ret
	.size utrace, . - utrace
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_utrace
	.section .text.empty_stub_after_utrace,"ax",@progbits
	.globl empty_stub_after_utrace
	.type empty_stub_after_utrace,@function
empty_stub_after_utrace:
	ret
	int3
	int3
	.size empty_stub_after_utrace, . - empty_stub_after_utrace
.endif

// System call stub.
.ifndef FROM_C_kldsym
	.section .text.kldsym,"ax",@progbits
	.globl kldsym
	.type kldsym,@function
kldsym:
	mov rax, 337
	mov r10, rcx
	syscall
	ret
	.size kldsym, . - kldsym
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_kldsym
	.section .text.empty_stub_after_kldsym,"ax",@progbits
	.globl empty_stub_after_kldsym
	.type empty_stub_after_kldsym,@function
empty_stub_after_kldsym:
	ret
	int3
	int3
	.size empty_stub_after_kldsym, . - empty_stub_after_kldsym
.endif

// System call stub.
.ifndef FROM_C_aio_waitcomplete
	.section .text.aio_waitcomplete,"ax",@progbits
	.globl aio_waitcomplete
	.type aio_waitcomplete,@function
aio_waitcomplete:
	mov rax, 359
	mov r10, rcx
	syscall
	ret
	.size aio_waitcomplete, . - aio_waitcomplete
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_aio_waitcomplete
	.section .text.empty_stub_after_aio_waitcomplete,"ax",@progbits
	.globl empty_stub_after_aio_waitcomplete
	.type empty_stub_after_aio_waitcomplete,@function
empty_stub_after_aio_waitcomplete:
	ret
	int3
	int3
	.size empty_stub_after_aio_waitcomplete, . - empty_stub_after_aio_waitcomplete
.endif

// System call stub.
.ifndef FROM_C_kenv
	.section .text.kenv,"ax",@progbits
	.globl kenv
	.type kenv,@function
kenv:
	mov rax, 390
	mov r10, rcx
	syscall
	ret
	.size kenv, . - kenv
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_kenv
	.section .text.empty_stub_after_kenv,"ax",@progbits
	.globl empty_stub_after_kenv
	.type empty_stub_after_kenv,@function
empty_stub_after_kenv:
	ret
	int3
	int3
	.size empty_stub_after_kenv, . - empty_stub_after_kenv
.endif

// System call stub.
.ifndef FROM_C_sys_lchflags
	.section .text.sys_lchflags,"ax",@progbits
	.globl sys_lchflags
	.type sys_lchflags,@function
sys_lchflags:
	mov rax, 391
	mov r10, rcx
	syscall
	ret
	.size sys_lchflags, . - sys_lchflags
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_lchflags
	.section .text.empty_stub_after_lchflags,"ax",@progbits
	.globl empty_stub_after_lchflags
	.type empty_stub_after_lchflags,@function
empty_stub_after_lchflags:
	ret
	int3
	int3
	.size empty_stub_after_lchflags, . - empty_stub_after_lchflags
.endif

// System call stub.
.ifndef FROM_C_getfsstat
	.section .text.getfsstat,"ax",@progbits
	.globl getfsstat
	.type getfsstat,@function
getfsstat:
	mov rax, 395
	mov r10, rcx
	syscall
	ret
	.size getfsstat, . - getfsstat
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_getfsstat
	.section .text.empty_stub_after_getfsstat,"ax",@progbits
	.globl empty_stub_after_getfsstat
	.type empty_stub_after_getfsstat,@function
empty_stub_after_getfsstat:
	ret
	int3
	int3
	.size empty_stub_after_getfsstat, . - empty_stub_after_getfsstat
.endif

// System call stub.
.ifndef FROM_C_statfs
	.section .text.statfs,"ax",@progbits
	.globl statfs
	.type statfs,@function
statfs:
	mov rax, 396
	mov r10, rcx
	syscall
	ret
	.size statfs, . - statfs
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_statfs
	.section .text.empty_stub_after_statfs,"ax",@progbits
	.globl empty_stub_after_statfs
	.type empty_stub_after_statfs,@function
empty_stub_after_statfs:
	ret
	int3
	int3
	.size empty_stub_after_statfs, . - empty_stub_after_statfs
.endif

// System call stub.
.ifndef FROM_C_fstatfs
	.section .text.fstatfs,"ax",@progbits
	.globl fstatfs
	.type fstatfs,@function
fstatfs:
	mov rax, 397
	mov r10, rcx
	syscall
	ret
	.size fstatfs, . - fstatfs
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_fstatfs
	.section .text.empty_stub_after_fstatfs,"ax",@progbits
	.globl empty_stub_after_fstatfs
	.type empty_stub_after_fstatfs,@function
empty_stub_after_fstatfs:
	ret
	int3
	int3
	.size empty_stub_after_fstatfs, . - empty_stub_after_fstatfs
.endif

// System call stub.
.ifndef FROM_C_kmq_open
	.section .text.kmq_open,"ax",@progbits
	.globl kmq_open
	.type kmq_open,@function
kmq_open:
	mov rax, 457
	mov r10, rcx
	syscall
	ret
	.size kmq_open, . - kmq_open
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_kmq_open
	.section .text.empty_stub_after_kmq_open,"ax",@progbits
	.globl empty_stub_after_kmq_open
	.type empty_stub_after_kmq_open,@function
empty_stub_after_kmq_open:
	ret
	int3
	int3
	.size empty_stub_after_kmq_open, . - empty_stub_after_kmq_open
.endif

// System call stub.
.ifndef FROM_C_kmq_setattr
	.section .text.kmq_setattr,"ax",@progbits
	.globl kmq_setattr
	.type kmq_setattr,@function
kmq_setattr:
	mov rax, 458
	mov r10, rcx
	syscall
	ret
	.size kmq_setattr, . - kmq_setattr
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_kmq_setattr
	.section .text.empty_stub_after_kmq_setattr,"ax",@progbits
	.globl empty_stub_after_kmq_setattr
	.type empty_stub_after_kmq_setattr,@function
empty_stub_after_kmq_setattr:
	ret
	int3
	int3
	.size empty_stub_after_kmq_setattr, . - empty_stub_after_kmq_setattr
.endif

// System call stub.
.ifndef FROM_C_kmq_timedreceive
	.section .text.kmq_timedreceive,"ax",@progbits
	.globl kmq_timedreceive
	.type kmq_timedreceive,@function
kmq_timedreceive:
	mov rax, 459
	mov r10, rcx
	syscall
	ret
	.size kmq_timedreceive, . - kmq_timedreceive
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_kmq_timedreceive
	.section .text.empty_stub_after_kmq_timedreceive,"ax",@progbits
	.globl empty_stub_after_kmq_timedreceive
	.type empty_stub_after_kmq_timedreceive,@function
empty_stub_after_kmq_timedreceive:
	ret
	int3
	int3
	.size empty_stub_after_kmq_timedreceive, . - empty_stub_after_kmq_timedreceive
.endif

// System call stub.
.ifndef FROM_C_kmq_timedsend
	.section .text.kmq_timedsend,"ax",@progbits
	.globl kmq_timedsend
	.type kmq_timedsend,@function
kmq_timedsend:
	mov rax, 460
	mov r10, rcx
	syscall
	ret
	.size kmq_timedsend, . - kmq_timedsend
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_kmq_timedsend
	.section .text.empty_stub_after_kmq_timedsend,"ax",@progbits
	.globl empty_stub_after_kmq_timedsend
	.type empty_stub_after_kmq_timedsend,@function
empty_stub_after_kmq_timedsend:
	ret
	int3
	int3
	.size empty_stub_after_kmq_timedsend, . - empty_stub_after_kmq_timedsend
.endif

// System call stub.
.ifndef FROM_C_kmq_notify
	.section .text.kmq_notify,"ax",@progbits
	.globl kmq_notify
	.type kmq_notify,@function
kmq_notify:
	mov rax, 461
	mov r10, rcx
	syscall
	ret
	.size kmq_notify, . - kmq_notify
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_kmq_notify
	.section .text.empty_stub_after_kmq_notify,"ax",@progbits
	.globl empty_stub_after_kmq_notify
	.type empty_stub_after_kmq_notify,@function
empty_stub_after_kmq_notify:
	ret
	int3
	int3
	.size empty_stub_after_kmq_notify, . - empty_stub_after_kmq_notify
.endif

// System call stub.
.ifndef FROM_C_kmq_unlink
	.section .text.kmq_unlink,"ax",@progbits
	.globl kmq_unlink
	.type kmq_unlink,@function
kmq_unlink:
	mov rax, 462
	mov r10, rcx
	syscall
	ret
	.size kmq_unlink, . - kmq_unlink
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_kmq_unlink
	.section .text.empty_stub_after_kmq_unlink,"ax",@progbits
	.globl empty_stub_after_kmq_unlink
	.type empty_stub_after_kmq_unlink,@function
empty_stub_after_kmq_unlink:
	ret
	int3
	int3
	.size empty_stub_after_kmq_unlink, . - empty_stub_after_kmq_unlink
.endif

// System call stub.
.ifndef FROM_C_aio_fsync
	.section .text.aio_fsync,"ax",@progbits
	.globl aio_fsync
	.type aio_fsync,@function
aio_fsync:
	mov rax, 465
	mov r10, rcx
	syscall
	ret
	.size aio_fsync, . - aio_fsync
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_aio_fsync
	.section .text.empty_stub_after_aio_fsync,"ax",@progbits
	.globl empty_stub_after_aio_fsync
	.type empty_stub_after_aio_fsync,@function
empty_stub_after_aio_fsync:
	ret
	int3
	int3
	.size empty_stub_after_aio_fsync, . - empty_stub_after_aio_fsync
.endif

// System call stub.
.ifndef FROM_C_cpuset
	.section .text.cpuset,"ax",@progbits
	.globl cpuset
	.type cpuset,@function
cpuset:
	mov rax, 484
	mov r10, rcx
	syscall
	ret
	.size cpuset, . - cpuset
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_cpuset
	.section .text.empty_stub_after_cpuset,"ax",@progbits
	.globl empty_stub_after_cpuset
	.type empty_stub_after_cpuset,@function
empty_stub_after_cpuset:
	ret
	int3
	int3
	.size empty_stub_after_cpuset, . - empty_stub_after_cpuset
.endif

// System call stub.
.ifndef FROM_C_cpuset_setid
	.section .text.cpuset_setid,"ax",@progbits
	.globl cpuset_setid
	.type cpuset_setid,@function
cpuset_setid:
	mov rax, 485
	mov r10, rcx
	syscall
	ret
	.size cpuset_setid, . - cpuset_setid
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_cpuset_setid
	.section .text.empty_stub_after_cpuset_setid,"ax",@progbits
	.globl empty_stub_after_cpuset_setid
	.type empty_stub_after_cpuset_setid,@function
empty_stub_after_cpuset_setid:
	ret
	int3
	int3
	.size empty_stub_after_cpuset_setid, . - empty_stub_after_cpuset_setid
.endif

// System call stub.
.ifndef FROM_C_sys_fchmodat
	.section .text.sys_fchmodat,"ax",@progbits
	.globl sys_fchmodat
	.type sys_fchmodat,@function
sys_fchmodat:
	mov rax, 490
	mov r10, rcx
	syscall
	ret
	.size sys_fchmodat, . - sys_fchmodat
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_fchmodat
	.section .text.empty_stub_after_fchmodat,"ax",@progbits
	.globl empty_stub_after_fchmodat
	.type empty_stub_after_fchmodat,@function
empty_stub_after_fchmodat:
	ret
	int3
	int3
	.size empty_stub_after_fchmodat, . - empty_stub_after_fchmodat
.endif

// System call stub.
.ifndef FROM_C_sys_fchownat
	.section .text.sys_fchownat,"ax",@progbits
	.globl sys_fchownat
	.type sys_fchownat,@function
sys_fchownat:
	mov rax, 491
	mov r10, rcx
	syscall
	ret
	.size sys_fchownat, . - sys_fchownat
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_fchownat
	.section .text.empty_stub_after_fchownat,"ax",@progbits
	.globl empty_stub_after_fchownat
	.type empty_stub_after_fchownat,@function
empty_stub_after_fchownat:
	ret
	int3
	int3
	.size empty_stub_after_fchownat, . - empty_stub_after_fchownat
.endif

// System call stub.
.ifndef FROM_C_sys_fstatat
	.section .text.sys_fstatat,"ax",@progbits
	.globl sys_fstatat
	.type sys_fstatat,@function
sys_fstatat:
	mov rax, 493
	mov r10, rcx
	syscall
	ret
	.size sys_fstatat, . - sys_fstatat
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_fstatat
	.section .text.empty_stub_after_fstatat,"ax",@progbits
	.globl empty_stub_after_fstatat
	.type empty_stub_after_fstatat,@function
empty_stub_after_fstatat:
	ret
	int3
	int3
	.size empty_stub_after_fstatat, . - empty_stub_after_fstatat
.endif

// System call stub.
.ifndef FROM_C_sys_futimesat
	.section .text.sys_futimesat,"ax",@progbits
	.globl sys_futimesat
	.type sys_futimesat,@function
sys_futimesat:
	mov rax, 494
	mov r10, rcx
	syscall
	ret
	.size sys_futimesat, . - sys_futimesat
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_futimesat
	.section .text.empty_stub_after_futimesat,"ax",@progbits
	.globl empty_stub_after_futimesat
	.type empty_stub_after_futimesat,@function
empty_stub_after_futimesat:
	ret
	int3
	int3
	.size empty_stub_after_futimesat, . - empty_stub_after_futimesat
.endif

// System call stub.
.ifndef FROM_C_sys_linkat
	.section .text.sys_linkat,"ax",@progbits
	.globl sys_linkat
	.type sys_linkat,@function
sys_linkat:
	mov rax, 495
	mov r10, rcx
	syscall
	ret
	.size sys_linkat, . - sys_linkat
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_linkat
	.section .text.empty_stub_after_linkat,"ax",@progbits
	.globl empty_stub_after_linkat
	.type empty_stub_after_linkat,@function
empty_stub_after_linkat:
	ret
	int3
	int3
	.size empty_stub_after_linkat, . - empty_stub_after_linkat
.endif

// System call stub.
.ifndef FROM_C_sys_mkdirat
	.section .text.sys_mkdirat,"ax",@progbits
	.globl sys_mkdirat
	.type sys_mkdirat,@function
sys_mkdirat:
	mov rax, 496
	mov r10, rcx
	syscall
	ret
	.size sys_mkdirat, . - sys_mkdirat
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_mkdirat
	.section .text.empty_stub_after_mkdirat,"ax",@progbits
	.globl empty_stub_after_mkdirat
	.type empty_stub_after_mkdirat,@function
empty_stub_after_mkdirat:
	ret
	int3
	int3
	.size empty_stub_after_mkdirat, . - empty_stub_after_mkdirat
.endif

// System call stub.
.ifndef FROM_C_openat
	.section .text.openat,"ax",@progbits
	.globl openat
	.type openat,@function
openat:
	mov rax, 499
	mov r10, rcx
	syscall
	ret
	.size openat, . - openat
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_openat
	.section .text.empty_stub_after_openat,"ax",@progbits
	.globl empty_stub_after_openat
	.type empty_stub_after_openat,@function
empty_stub_after_openat:
	ret
	int3
	int3
	.size empty_stub_after_openat, . - empty_stub_after_openat
.endif

// System call stub.
.ifndef FROM_C_sys_renameat
	.section .text.sys_renameat,"ax",@progbits
	.globl sys_renameat
	.type sys_renameat,@function
sys_renameat:
	mov rax, 501
	mov r10, rcx
	syscall
	ret
	.size sys_renameat, . - sys_renameat
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_renameat
	.section .text.empty_stub_after_renameat,"ax",@progbits
	.globl empty_stub_after_renameat
	.type empty_stub_after_renameat,@function
empty_stub_after_renameat:
	ret
	int3
	int3
	.size empty_stub_after_renameat, . - empty_stub_after_renameat
.endif

// System call stub.
.ifndef FROM_C_sys_symlinkat
	.section .text.sys_symlinkat,"ax",@progbits
	.globl sys_symlinkat
	.type sys_symlinkat,@function
sys_symlinkat:
	mov rax, 502
	mov r10, rcx
	syscall
	ret
	.size sys_symlinkat, . - sys_symlinkat
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_symlinkat
	.section .text.empty_stub_after_symlinkat,"ax",@progbits
	.globl empty_stub_after_symlinkat
	.type empty_stub_after_symlinkat,@function
empty_stub_after_symlinkat:
	ret
	int3
	int3
	.size empty_stub_after_symlinkat, . - empty_stub_after_symlinkat
.endif

// System call stub.
.ifndef FROM_C_sys_unlinkat
	.section .text.sys_unlinkat,"ax",@progbits
	.globl sys_unlinkat
	.type sys_unlinkat,@function
sys_unlinkat:
	mov rax, 503
	mov r10, rcx
	syscall
	ret
	.size sys_unlinkat, . - sys_unlinkat
.endif

// Empty padding function.
.ifndef FROM_C_empty_stub_after_unlinkat
	.section .text.empty_stub_after_unlinkat,"ax",@progbits
	.globl empty_stub_after_unlinkat
	.type empty_stub_after_unlinkat,@function
empty_stub_after_unlinkat:
	ret
	int3
	int3
	.size empty_stub_after_unlinkat, . - empty_stub_after_unlinkat
.endif
