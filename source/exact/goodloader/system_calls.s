// The exact code of goodloader/system_calls.c, function by function. Assembled, it is byte for byte what the original has.
	.include "goodloader/names.inc"
	.intel_syntax noprefix

.ifndef FROM_C___cxa_free_exception
	.section .text.__cxa_free_exception,"ax",@progbits
	.globl __cxa_free_exception
	.type __cxa_free_exception,@function
__cxa_free_exception:
	push rbp
	mov rbp, rsp
	add rdi, -128
	.byte 0x67,0xe8,0xf2,0xa0,0xff,0xff
	pop rbp
	ret
	mov rdi, rax
	call __clang_call_terminate
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	.size __cxa_free_exception, . - __cxa_free_exception
.endif

.ifndef FROM_C___cxa_free_dependent_exception
	.section .text.__cxa_free_dependent_exception,"ax",@progbits
	.globl __cxa_free_dependent_exception
	.type __cxa_free_dependent_exception,@function
__cxa_free_dependent_exception:
	jmp _ZN10__cxxabiv128__aligned_free_with_fallbackEPv
	nop
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size __cxa_free_dependent_exception, . - __cxa_free_dependent_exception
.endif

.ifndef FROM_C___cxa_get_exception_ptr
	.section .text.__cxa_get_exception_ptr,"ax",@progbits
	.globl __cxa_get_exception_ptr
	.type __cxa_get_exception_ptr,@function
__cxa_get_exception_ptr:
	mov rax, qword ptr [rdi - 8]
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size __cxa_get_exception_ptr, . - __cxa_get_exception_ptr
.endif

.ifndef FROM_C___cxa_increment_exception_refcount
	.section .text.__cxa_increment_exception_refcount,"ax",@progbits
	.globl __cxa_increment_exception_refcount
	.type __cxa_increment_exception_refcount,@function
__cxa_increment_exception_refcount:
	test rdi, rdi
	je .L887a
	lock
	inc qword ptr [rdi - 120]
.L887a:
	ret
	int3
	int3
	int3
	int3
	int3
	.size __cxa_increment_exception_refcount, . - __cxa_increment_exception_refcount
.endif

.ifndef FROM_C___cxa_uncaught_exception
	.section .text.__cxa_uncaught_exception,"ax",@progbits
	.globl __cxa_uncaught_exception
	.type __cxa_uncaught_exception,@function
__cxa_uncaught_exception:
	push rbp
	mov rbp, rsp
	.byte 0x67,0xe8,0xe6,0x98,0xff,0xff
	test rax, rax
	je .L8a38
	cmp dword ptr [rax + 8], 0
	setne al
	pop rbp
	ret
.L8a38:
	xor eax, eax
	pop rbp
	ret
	mov rdi, rax
	call __clang_call_terminate
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size __cxa_uncaught_exception, . - __cxa_uncaught_exception
.endif

.ifndef FROM_C___cxa_uncaught_exceptions
	.section .text.__cxa_uncaught_exceptions,"ax",@progbits
	.globl __cxa_uncaught_exceptions
	.type __cxa_uncaught_exceptions,@function
__cxa_uncaught_exceptions:
	push rbp
	mov rbp, rsp
	.byte 0x67,0xe8,0xb6,0x98,0xff,0xff
	test rax, rax
	je .L8a64
	mov eax, dword ptr [rax + 8]
	pop rbp
	ret
.L8a64:
	xor eax, eax
	pop rbp
	ret
	mov rdi, rax
	call __clang_call_terminate
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size __cxa_uncaught_exceptions, . - __cxa_uncaught_exceptions
.endif

.ifndef FROM_C___cxa_pure_virtual
	.section .text.__cxa_pure_virtual,"ax",@progbits
	.globl __cxa_pure_virtual
	.type __cxa_pure_virtual,@function
__cxa_pure_virtual:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aPureVirtualFun]
	xor eax, eax
	.byte 0x67,0xe8,0x4d,0x75,0xff,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size __cxa_pure_virtual, . - __cxa_pure_virtual
.endif

.ifndef FROM_C___cxa_deleted_virtual
	.section .text.__cxa_deleted_virtual,"ax",@progbits
	.globl __cxa_deleted_virtual
	.type __cxa_deleted_virtual,@function
__cxa_deleted_virtual:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aDeletedVirtual]
	xor eax, eax
	.byte 0x67,0xe8,0x2d,0x75,0xff,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size __cxa_deleted_virtual, . - __cxa_deleted_virtual
.endif

.ifndef FROM_C_resample_row_1
	.section .text.resample_row_1,"ax",@progbits
	.globl resample_row_1
	.type resample_row_1,@function
resample_row_1:
	mov rax, rsi
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size resample_row_1, . - resample_row_1
.endif

.ifndef FROM_C_localtime_r
	.section .text.localtime_r,"ax",@progbits
	.globl localtime_r
	.type localtime_r,@function
localtime_r:
	jmp qword ptr [rip + localtime_s_ptr]
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size localtime_r, . - localtime_r
.endif

.ifndef FROM_C_nullsub_1
	.section .text.nullsub_1,"ax",@progbits
	.globl nullsub_1
	.type nullsub_1,@function
nullsub_1:
	ret
	int3
	int3
	int3
	int3
	int3
	.size nullsub_1, . - nullsub_1
.endif

.ifndef FROM_C_nullsub_2
	.section .text.nullsub_2,"ax",@progbits
	.globl nullsub_2
	.type nullsub_2,@function
nullsub_2:
	ret
	int3
	int3
	int3
	int3
	int3
	.size nullsub_2, . - nullsub_2
.endif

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

.ifndef FROM_C_nullsub_3
	.section .text.nullsub_3,"ax",@progbits
	.globl nullsub_3
	.type nullsub_3,@function
nullsub_3:
	ret
	int3
	int3
	.size nullsub_3, . - nullsub_3
.endif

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

.ifndef FROM_C_nullsub_4
	.section .text.nullsub_4,"ax",@progbits
	.globl nullsub_4
	.type nullsub_4,@function
nullsub_4:
	ret
	int3
	int3
	.size nullsub_4, . - nullsub_4
.endif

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

.ifndef FROM_C_nullsub_5
	.section .text.nullsub_5,"ax",@progbits
	.globl nullsub_5
	.type nullsub_5,@function
nullsub_5:
	ret
	int3
	int3
	.size nullsub_5, . - nullsub_5
.endif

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

.ifndef FROM_C_nullsub_6
	.section .text.nullsub_6,"ax",@progbits
	.globl nullsub_6
	.type nullsub_6,@function
nullsub_6:
	ret
	int3
	int3
	.size nullsub_6, . - nullsub_6
.endif

.ifndef FROM_C_sys_mknod
	.section .text.sys_mknod,"ax",@progbits
	.globl sys_mknod
	.type sys_mknod,@function
sys_mknod:
	mov rax, 14
	mov r10, rcx
	syscall
	ret
	.size sys_mknod, . - sys_mknod
.endif

.ifndef FROM_C_nullsub_7
	.section .text.nullsub_7,"ax",@progbits
	.globl nullsub_7
	.type nullsub_7,@function
nullsub_7:
	ret
	int3
	int3
	.size nullsub_7, . - nullsub_7
.endif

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

.ifndef FROM_C_nullsub_8
	.section .text.nullsub_8,"ax",@progbits
	.globl nullsub_8
	.type nullsub_8,@function
nullsub_8:
	ret
	int3
	int3
	.size nullsub_8, . - nullsub_8
.endif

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

.ifndef FROM_C_nullsub_9
	.section .text.nullsub_9,"ax",@progbits
	.globl nullsub_9
	.type nullsub_9,@function
nullsub_9:
	ret
	int3
	int3
	.size nullsub_9, . - nullsub_9
.endif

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

.ifndef FROM_C_nullsub_10
	.section .text.nullsub_10,"ax",@progbits
	.globl nullsub_10
	.type nullsub_10,@function
nullsub_10:
	ret
	int3
	int3
	.size nullsub_10, . - nullsub_10
.endif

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

.ifndef FROM_C_nullsub_11
	.section .text.nullsub_11,"ax",@progbits
	.globl nullsub_11
	.type nullsub_11,@function
nullsub_11:
	ret
	int3
	int3
	.size nullsub_11, . - nullsub_11
.endif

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

.ifndef FROM_C_nullsub_12
	.section .text.nullsub_12,"ax",@progbits
	.globl nullsub_12
	.type nullsub_12,@function
nullsub_12:
	ret
	int3
	int3
	.size nullsub_12, . - nullsub_12
.endif

.ifndef FROM_C_sys_acct
	.section .text.sys_acct,"ax",@progbits
	.globl sys_acct
	.type sys_acct,@function
sys_acct:
	mov rax, 51
	mov r10, rcx
	syscall
	ret
	.size sys_acct, . - sys_acct
.endif

.ifndef FROM_C_nullsub_13
	.section .text.nullsub_13,"ax",@progbits
	.globl nullsub_13
	.type nullsub_13,@function
nullsub_13:
	ret
	int3
	int3
	.size nullsub_13, . - nullsub_13
.endif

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

.ifndef FROM_C_nullsub_14
	.section .text.nullsub_14,"ax",@progbits
	.globl nullsub_14
	.type nullsub_14,@function
nullsub_14:
	ret
	int3
	int3
	.size nullsub_14, . - nullsub_14
.endif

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

.ifndef FROM_C_nullsub_15
	.section .text.nullsub_15,"ax",@progbits
	.globl nullsub_15
	.type nullsub_15,@function
nullsub_15:
	ret
	int3
	int3
	.size nullsub_15, . - nullsub_15
.endif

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

.ifndef FROM_C_nullsub_16
	.section .text.nullsub_16,"ax",@progbits
	.globl nullsub_16
	.type nullsub_16,@function
nullsub_16:
	ret
	int3
	int3
	.size nullsub_16, . - nullsub_16
.endif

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

.ifndef FROM_C_nullsub_17
	.section .text.nullsub_17,"ax",@progbits
	.globl nullsub_17
	.type nullsub_17,@function
nullsub_17:
	ret
	int3
	int3
	.size nullsub_17, . - nullsub_17
.endif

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

.ifndef FROM_C_nullsub_18
	.section .text.nullsub_18,"ax",@progbits
	.globl nullsub_18
	.type nullsub_18,@function
nullsub_18:
	ret
	int3
	int3
	.size nullsub_18, . - nullsub_18
.endif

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

.ifndef FROM_C_nullsub_19
	.section .text.nullsub_19,"ax",@progbits
	.globl nullsub_19
	.type nullsub_19,@function
nullsub_19:
	ret
	int3
	int3
	.size nullsub_19, . - nullsub_19
.endif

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

.ifndef FROM_C_nullsub_20
	.section .text.nullsub_20,"ax",@progbits
	.globl nullsub_20
	.type nullsub_20,@function
nullsub_20:
	ret
	int3
	int3
	.size nullsub_20, . - nullsub_20
.endif

.ifndef FROM_C_sys_sbrk
	.section .text.sys_sbrk,"ax",@progbits
	.globl sys_sbrk
	.type sys_sbrk,@function
sys_sbrk:
	mov rax, 69
	mov r10, rcx
	syscall
	ret
	.size sys_sbrk, . - sys_sbrk
.endif

.ifndef FROM_C_nullsub_21
	.section .text.nullsub_21,"ax",@progbits
	.globl nullsub_21
	.type nullsub_21,@function
nullsub_21:
	ret
	int3
	int3
	.size nullsub_21, . - nullsub_21
.endif

.ifndef FROM_C_sstk
	.section .text.sstk,"ax",@progbits
	.globl sstk
	.type sstk,@function
sstk:
	mov rax, 70
	mov r10, rcx
	syscall
	ret
	.size sstk, . - sstk
.endif

.ifndef FROM_C_nullsub_22
	.section .text.nullsub_22,"ax",@progbits
	.globl nullsub_22
	.type nullsub_22,@function
nullsub_22:
	ret
	int3
	int3
	.size nullsub_22, . - nullsub_22
.endif

.ifndef FROM_C_vadvise
	.section .text.vadvise,"ax",@progbits
	.globl vadvise
	.type vadvise,@function
vadvise:
	mov rax, 72
	mov r10, rcx
	syscall
	ret
	.size vadvise, . - vadvise
.endif

.ifndef FROM_C_nullsub_23
	.section .text.nullsub_23,"ax",@progbits
	.globl nullsub_23
	.type nullsub_23,@function
nullsub_23:
	ret
	int3
	int3
	.size nullsub_23, . - nullsub_23
.endif

.ifndef FROM_C_sys_getpgrp
	.section .text.sys_getpgrp,"ax",@progbits
	.globl sys_getpgrp
	.type sys_getpgrp,@function
sys_getpgrp:
	mov rax, 81
	mov r10, rcx
	syscall
	ret
	.size sys_getpgrp, . - sys_getpgrp
.endif

.ifndef FROM_C_nullsub_24
	.section .text.nullsub_24,"ax",@progbits
	.globl nullsub_24
	.type nullsub_24,@function
nullsub_24:
	ret
	int3
	int3
	.size nullsub_24, . - nullsub_24
.endif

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

.ifndef FROM_C_nullsub_25
	.section .text.nullsub_25,"ax",@progbits
	.globl nullsub_25
	.type nullsub_25,@function
nullsub_25:
	ret
	int3
	int3
	.size nullsub_25, . - nullsub_25
.endif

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

.ifndef FROM_C_nullsub_26
	.section .text.nullsub_26,"ax",@progbits
	.globl nullsub_26
	.type nullsub_26,@function
nullsub_26:
	ret
	int3
	int3
	.size nullsub_26, . - nullsub_26
.endif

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

.ifndef FROM_C_nullsub_27
	.section .text.nullsub_27,"ax",@progbits
	.globl nullsub_27
	.type nullsub_27,@function
nullsub_27:
	ret
	int3
	int3
	.size nullsub_27, . - nullsub_27
.endif

.ifndef FROM_C_sys_mkfifo
	.section .text.sys_mkfifo,"ax",@progbits
	.globl sys_mkfifo
	.type sys_mkfifo,@function
sys_mkfifo:
	mov rax, 132
	mov r10, rcx
	syscall
	ret
	.size sys_mkfifo, . - sys_mkfifo
.endif

.ifndef FROM_C_nullsub_28
	.section .text.nullsub_28,"ax",@progbits
	.globl nullsub_28
	.type nullsub_28,@function
nullsub_28:
	ret
	int3
	int3
	.size nullsub_28, . - nullsub_28
.endif

.ifndef FROM_C_sys_adjtime
	.section .text.sys_adjtime,"ax",@progbits
	.globl sys_adjtime
	.type sys_adjtime,@function
sys_adjtime:
	mov rax, 140
	mov r10, rcx
	syscall
	ret
	.size sys_adjtime, . - sys_adjtime
.endif

.ifndef FROM_C_nullsub_29
	.section .text.nullsub_29,"ax",@progbits
	.globl nullsub_29
	.type nullsub_29,@function
nullsub_29:
	ret
	int3
	int3
	.size nullsub_29, . - nullsub_29
.endif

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

.ifndef FROM_C_nullsub_30
	.section .text.nullsub_30,"ax",@progbits
	.globl nullsub_30
	.type nullsub_30,@function
nullsub_30:
	ret
	int3
	int3
	.size nullsub_30, . - nullsub_30
.endif

.ifndef FROM_C_quotactl
	.section .text.quotactl,"ax",@progbits
	.globl quotactl
	.type quotactl,@function
quotactl:
	mov rax, 148
	mov r10, rcx
	syscall
	ret
	.size quotactl, . - quotactl
.endif

.ifndef FROM_C_nullsub_31
	.section .text.nullsub_31,"ax",@progbits
	.globl nullsub_31
	.type nullsub_31,@function
nullsub_31:
	ret
	int3
	int3
	.size nullsub_31, . - nullsub_31
.endif

.ifndef FROM_C_sys_nlm_syscall
	.section .text.sys_nlm_syscall,"ax",@progbits
	.globl sys_nlm_syscall
	.type sys_nlm_syscall,@function
sys_nlm_syscall:
	mov rax, 154
	mov r10, rcx
	syscall
	ret
	.size sys_nlm_syscall, . - sys_nlm_syscall
.endif

.ifndef FROM_C_nullsub_32
	.section .text.nullsub_32,"ax",@progbits
	.globl nullsub_32
	.type nullsub_32,@function
nullsub_32:
	ret
	int3
	int3
	.size nullsub_32, . - nullsub_32
.endif

.ifndef FROM_C_sys_nfssvc
	.section .text.sys_nfssvc,"ax",@progbits
	.globl sys_nfssvc
	.type sys_nfssvc,@function
sys_nfssvc:
	mov rax, 155
	mov r10, rcx
	syscall
	ret
	.size sys_nfssvc, . - sys_nfssvc
.endif

.ifndef FROM_C_nullsub_33
	.section .text.nullsub_33,"ax",@progbits
	.globl nullsub_33
	.type nullsub_33,@function
nullsub_33:
	ret
	int3
	int3
	.size nullsub_33, . - nullsub_33
.endif

.ifndef FROM_C_lgetfh
	.section .text.lgetfh,"ax",@progbits
	.globl lgetfh
	.type lgetfh,@function
lgetfh:
	mov rax, 160
	mov r10, rcx
	syscall
	ret
	.size lgetfh, . - lgetfh
.endif

.ifndef FROM_C_nullsub_34
	.section .text.nullsub_34,"ax",@progbits
	.globl nullsub_34
	.type nullsub_34,@function
nullsub_34:
	ret
	int3
	int3
	.size nullsub_34, . - nullsub_34
.endif

.ifndef FROM_C_getfh
	.section .text.getfh,"ax",@progbits
	.globl getfh
	.type getfh,@function
getfh:
	mov rax, 161
	mov r10, rcx
	syscall
	ret
	.size getfh, . - getfh
.endif

.ifndef FROM_C_nullsub_35
	.section .text.nullsub_35,"ax",@progbits
	.globl nullsub_35
	.type nullsub_35,@function
nullsub_35:
	ret
	int3
	int3
	.size nullsub_35, . - nullsub_35
.endif

.ifndef FROM_C_rtprio
	.section .text.rtprio,"ax",@progbits
	.globl rtprio
	.type rtprio,@function
rtprio:
	mov rax, 166
	mov r10, rcx
	syscall
	ret
	.size rtprio, . - rtprio
.endif

.ifndef FROM_C_nullsub_36
	.section .text.nullsub_36,"ax",@progbits
	.globl nullsub_36
	.type nullsub_36,@function
nullsub_36:
	ret
	int3
	int3
	.size nullsub_36, . - nullsub_36
.endif

.ifndef FROM_C_semsys
	.section .text.semsys,"ax",@progbits
	.globl semsys
	.type semsys,@function
semsys:
	mov rax, 169
	mov r10, rcx
	syscall
	ret
	.size semsys, . - semsys
.endif

.ifndef FROM_C_nullsub_37
	.section .text.nullsub_37,"ax",@progbits
	.globl nullsub_37
	.type nullsub_37,@function
nullsub_37:
	ret
	int3
	int3
	.size nullsub_37, . - nullsub_37
.endif

.ifndef FROM_C_msgsys
	.section .text.msgsys,"ax",@progbits
	.globl msgsys
	.type msgsys,@function
msgsys:
	mov rax, 170
	mov r10, rcx
	syscall
	ret
	.size msgsys, . - msgsys
.endif

.ifndef FROM_C_nullsub_38
	.section .text.nullsub_38,"ax",@progbits
	.globl nullsub_38
	.type nullsub_38,@function
nullsub_38:
	ret
	int3
	int3
	.size nullsub_38, . - nullsub_38
.endif

.ifndef FROM_C_shmsys
	.section .text.shmsys,"ax",@progbits
	.globl shmsys
	.type shmsys,@function
shmsys:
	mov rax, 171
	mov r10, rcx
	syscall
	ret
	.size shmsys, . - shmsys
.endif

.ifndef FROM_C_nullsub_39
	.section .text.nullsub_39,"ax",@progbits
	.globl nullsub_39
	.type nullsub_39,@function
nullsub_39:
	ret
	int3
	int3
	.size nullsub_39, . - nullsub_39
.endif

.ifndef FROM_C_sys_setfib
	.section .text.sys_setfib,"ax",@progbits
	.globl sys_setfib
	.type sys_setfib,@function
sys_setfib:
	mov rax, 175
	mov r10, rcx
	syscall
	ret
	.size sys_setfib, . - sys_setfib
.endif

.ifndef FROM_C_nullsub_40
	.section .text.nullsub_40,"ax",@progbits
	.globl nullsub_40
	.type nullsub_40,@function
nullsub_40:
	ret
	int3
	int3
	.size nullsub_40, . - nullsub_40
.endif

.ifndef FROM_C_ntp_adjtime
	.section .text.ntp_adjtime,"ax",@progbits
	.globl ntp_adjtime
	.type ntp_adjtime,@function
ntp_adjtime:
	mov rax, 176
	mov r10, rcx
	syscall
	ret
	.size ntp_adjtime, . - ntp_adjtime
.endif

.ifndef FROM_C_nullsub_41
	.section .text.nullsub_41,"ax",@progbits
	.globl nullsub_41
	.type nullsub_41,@function
nullsub_41:
	ret
	int3
	int3
	.size nullsub_41, . - nullsub_41
.endif

.ifndef FROM_C_sys_setgid
	.section .text.sys_setgid,"ax",@progbits
	.globl sys_setgid
	.type sys_setgid,@function
sys_setgid:
	mov rax, 181
	mov r10, rcx
	syscall
	ret
	.size sys_setgid, . - sys_setgid
.endif

.ifndef FROM_C_nullsub_42
	.section .text.nullsub_42,"ax",@progbits
	.globl nullsub_42
	.type nullsub_42,@function
nullsub_42:
	ret
	int3
	int3
	.size nullsub_42, . - nullsub_42
.endif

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

.ifndef FROM_C_nullsub_43
	.section .text.nullsub_43,"ax",@progbits
	.globl nullsub_43
	.type nullsub_43,@function
nullsub_43:
	ret
	int3
	int3
	.size nullsub_43, . - nullsub_43
.endif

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

.ifndef FROM_C_nullsub_44
	.section .text.nullsub_44,"ax",@progbits
	.globl nullsub_44
	.type nullsub_44,@function
nullsub_44:
	ret
	int3
	int3
	.size nullsub_44, . - nullsub_44
.endif

.ifndef FROM_C_sys_undelete
	.section .text.sys_undelete,"ax",@progbits
	.globl sys_undelete
	.type sys_undelete,@function
sys_undelete:
	mov rax, 205
	mov r10, rcx
	syscall
	ret
	.size sys_undelete, . - sys_undelete
.endif

.ifndef FROM_C_nullsub_45
	.section .text.nullsub_45,"ax",@progbits
	.globl nullsub_45
	.type nullsub_45,@function
nullsub_45:
	ret
	int3
	int3
	.size nullsub_45, . - nullsub_45
.endif

.ifndef FROM_C_sys_getpgid
	.section .text.sys_getpgid,"ax",@progbits
	.globl sys_getpgid
	.type sys_getpgid,@function
sys_getpgid:
	mov rax, 207
	mov r10, rcx
	syscall
	ret
	.size sys_getpgid, . - sys_getpgid
.endif

.ifndef FROM_C_nullsub_46
	.section .text.nullsub_46,"ax",@progbits
	.globl nullsub_46
	.type nullsub_46,@function
nullsub_46:
	ret
	int3
	int3
	.size nullsub_46, . - nullsub_46
.endif

.ifndef FROM_C_semget
	.section .text.semget,"ax",@progbits
	.globl semget
	.type semget,@function
semget:
	mov rax, 221
	mov r10, rcx
	syscall
	ret
	.size semget, . - semget
.endif

.ifndef FROM_C_nullsub_47
	.section .text.nullsub_47,"ax",@progbits
	.globl nullsub_47
	.type nullsub_47,@function
nullsub_47:
	ret
	int3
	int3
	.size nullsub_47, . - nullsub_47
.endif

.ifndef FROM_C_semop
	.section .text.semop,"ax",@progbits
	.globl semop
	.type semop,@function
semop:
	mov rax, 222
	mov r10, rcx
	syscall
	ret
	.size semop, . - semop
.endif

.ifndef FROM_C_nullsub_48
	.section .text.nullsub_48,"ax",@progbits
	.globl nullsub_48
	.type nullsub_48,@function
nullsub_48:
	ret
	int3
	int3
	.size nullsub_48, . - nullsub_48
.endif

.ifndef FROM_C_msgget
	.section .text.msgget,"ax",@progbits
	.globl msgget
	.type msgget,@function
msgget:
	mov rax, 225
	mov r10, rcx
	syscall
	ret
	.size msgget, . - msgget
.endif

.ifndef FROM_C_nullsub_49
	.section .text.nullsub_49,"ax",@progbits
	.globl nullsub_49
	.type nullsub_49,@function
nullsub_49:
	ret
	int3
	int3
	.size nullsub_49, . - nullsub_49
.endif

.ifndef FROM_C_msgsnd
	.section .text.msgsnd,"ax",@progbits
	.globl msgsnd
	.type msgsnd,@function
msgsnd:
	mov rax, 226
	mov r10, rcx
	syscall
	ret
	.size msgsnd, . - msgsnd
.endif

.ifndef FROM_C_nullsub_50
	.section .text.nullsub_50,"ax",@progbits
	.globl nullsub_50
	.type nullsub_50,@function
nullsub_50:
	ret
	int3
	int3
	.size nullsub_50, . - nullsub_50
.endif

.ifndef FROM_C_msgrcv
	.section .text.msgrcv,"ax",@progbits
	.globl msgrcv
	.type msgrcv,@function
msgrcv:
	mov rax, 227
	mov r10, rcx
	syscall
	ret
	.size msgrcv, . - msgrcv
.endif

.ifndef FROM_C_nullsub_51
	.section .text.nullsub_51,"ax",@progbits
	.globl nullsub_51
	.type nullsub_51,@function
nullsub_51:
	ret
	int3
	int3
	.size nullsub_51, . - nullsub_51
.endif

.ifndef FROM_C_shmat
	.section .text.shmat,"ax",@progbits
	.globl shmat
	.type shmat,@function
shmat:
	mov rax, 228
	mov r10, rcx
	syscall
	ret
	.size shmat, . - shmat
.endif

.ifndef FROM_C_nullsub_52
	.section .text.nullsub_52,"ax",@progbits
	.globl nullsub_52
	.type nullsub_52,@function
nullsub_52:
	ret
	int3
	int3
	.size nullsub_52, . - nullsub_52
.endif

.ifndef FROM_C_shmdt
	.section .text.shmdt,"ax",@progbits
	.globl shmdt
	.type shmdt,@function
shmdt:
	mov rax, 230
	mov r10, rcx
	syscall
	ret
	.size shmdt, . - shmdt
.endif

.ifndef FROM_C_nullsub_53
	.section .text.nullsub_53,"ax",@progbits
	.globl nullsub_53
	.type nullsub_53,@function
nullsub_53:
	ret
	int3
	int3
	.size nullsub_53, . - nullsub_53
.endif

.ifndef FROM_C_shmget
	.section .text.shmget,"ax",@progbits
	.globl shmget
	.type shmget,@function
shmget:
	mov rax, 231
	mov r10, rcx
	syscall
	ret
	.size shmget, . - shmget
.endif

.ifndef FROM_C_nullsub_54
	.section .text.nullsub_54,"ax",@progbits
	.globl nullsub_54
	.type nullsub_54,@function
nullsub_54:
	ret
	int3
	int3
	.size nullsub_54, . - nullsub_54
.endif

.ifndef FROM_C_ffclock_getcounter
	.section .text.ffclock_getcounter,"ax",@progbits
	.globl ffclock_getcounter
	.type ffclock_getcounter,@function
ffclock_getcounter:
	mov rax, 241
	mov r10, rcx
	syscall
	ret
	.size ffclock_getcounter, . - ffclock_getcounter
.endif

.ifndef FROM_C_nullsub_55
	.section .text.nullsub_55,"ax",@progbits
	.globl nullsub_55
	.type nullsub_55,@function
nullsub_55:
	ret
	int3
	int3
	.size nullsub_55, . - nullsub_55
.endif

.ifndef FROM_C_ffclock_setestimate
	.section .text.ffclock_setestimate,"ax",@progbits
	.globl ffclock_setestimate
	.type ffclock_setestimate,@function
ffclock_setestimate:
	mov rax, 242
	mov r10, rcx
	syscall
	ret
	.size ffclock_setestimate, . - ffclock_setestimate
.endif

.ifndef FROM_C_nullsub_56
	.section .text.nullsub_56,"ax",@progbits
	.globl nullsub_56
	.type nullsub_56,@function
nullsub_56:
	ret
	int3
	int3
	.size nullsub_56, . - nullsub_56
.endif

.ifndef FROM_C_ffclock_getestimate
	.section .text.ffclock_getestimate,"ax",@progbits
	.globl ffclock_getestimate
	.type ffclock_getestimate,@function
ffclock_getestimate:
	mov rax, 243
	mov r10, rcx
	syscall
	ret
	.size ffclock_getestimate, . - ffclock_getestimate
.endif

.ifndef FROM_C_nullsub_57
	.section .text.nullsub_57,"ax",@progbits
	.globl nullsub_57
	.type nullsub_57,@function
nullsub_57:
	ret
	int3
	int3
	.size nullsub_57, . - nullsub_57
.endif

.ifndef FROM_C_sys_clock_nanosleep
	.section .text.sys_clock_nanosleep,"ax",@progbits
	.globl sys_clock_nanosleep
	.type sys_clock_nanosleep,@function
sys_clock_nanosleep:
	mov rax, 244
	mov r10, rcx
	syscall
	ret
	.size sys_clock_nanosleep, . - sys_clock_nanosleep
.endif

.ifndef FROM_C_nullsub_58
	.section .text.nullsub_58,"ax",@progbits
	.globl nullsub_58
	.type nullsub_58,@function
nullsub_58:
	ret
	int3
	int3
	.size nullsub_58, . - nullsub_58
.endif

.ifndef FROM_C_sys_clock_getcpuclockid2
	.section .text.sys_clock_getcpuclockid2,"ax",@progbits
	.globl sys_clock_getcpuclockid2
	.type sys_clock_getcpuclockid2,@function
sys_clock_getcpuclockid2:
	mov rax, 247
	mov r10, rcx
	syscall
	ret
	.size sys_clock_getcpuclockid2, . - sys_clock_getcpuclockid2
.endif

.ifndef FROM_C_nullsub_59
	.section .text.nullsub_59,"ax",@progbits
	.globl nullsub_59
	.type nullsub_59,@function
nullsub_59:
	ret
	int3
	int3
	.size nullsub_59, . - nullsub_59
.endif

.ifndef FROM_C_ntp_gettime
	.section .text.ntp_gettime,"ax",@progbits
	.globl ntp_gettime
	.type ntp_gettime,@function
ntp_gettime:
	mov rax, 248
	mov r10, rcx
	syscall
	ret
	.size ntp_gettime, . - ntp_gettime
.endif

.ifndef FROM_C_nullsub_60
	.section .text.nullsub_60,"ax",@progbits
	.globl nullsub_60
	.type nullsub_60,@function
nullsub_60:
	ret
	int3
	int3
	.size nullsub_60, . - nullsub_60
.endif

.ifndef FROM_C_sys_minherit
	.section .text.sys_minherit,"ax",@progbits
	.globl sys_minherit
	.type sys_minherit,@function
sys_minherit:
	mov rax, 250
	mov r10, rcx
	syscall
	ret
	.size sys_minherit, . - sys_minherit
.endif

.ifndef FROM_C_nullsub_61
	.section .text.nullsub_61,"ax",@progbits
	.globl nullsub_61
	.type nullsub_61,@function
nullsub_61:
	ret
	int3
	int3
	.size nullsub_61, . - nullsub_61
.endif

.ifndef FROM_C_sys_rfork
	.section .text.sys_rfork,"ax",@progbits
	.globl sys_rfork
	.type sys_rfork,@function
sys_rfork:
	mov rax, 251
	mov r10, rcx
	syscall
	ret
	.size sys_rfork, . - sys_rfork
.endif

.ifndef FROM_C_nullsub_62
	.section .text.nullsub_62,"ax",@progbits
	.globl nullsub_62
	.type nullsub_62,@function
nullsub_62:
	ret
	int3
	int3
	.size nullsub_62, . - nullsub_62
.endif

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

.ifndef FROM_C_nullsub_63
	.section .text.nullsub_63,"ax",@progbits
	.globl nullsub_63
	.type nullsub_63,@function
nullsub_63:
	ret
	int3
	int3
	.size nullsub_63, . - nullsub_63
.endif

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

.ifndef FROM_C_nullsub_64
	.section .text.nullsub_64,"ax",@progbits
	.globl nullsub_64
	.type nullsub_64,@function
nullsub_64:
	ret
	int3
	int3
	.size nullsub_64, . - nullsub_64
.endif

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

.ifndef FROM_C_nullsub_65
	.section .text.nullsub_65,"ax",@progbits
	.globl nullsub_65
	.type nullsub_65,@function
nullsub_65:
	ret
	int3
	int3
	.size nullsub_65, . - nullsub_65
.endif

.ifndef FROM_C_lio_listio
	.section .text.lio_listio,"ax",@progbits
	.globl lio_listio
	.type lio_listio,@function
lio_listio:
	mov rax, 257
	mov r10, rcx
	syscall
	ret
	.size lio_listio, . - lio_listio
.endif

.ifndef FROM_C_nullsub_66
	.section .text.nullsub_66,"ax",@progbits
	.globl nullsub_66
	.type nullsub_66,@function
nullsub_66:
	ret
	int3
	int3
	.size nullsub_66, . - nullsub_66
.endif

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

.ifndef FROM_C_nullsub_67
	.section .text.nullsub_67,"ax",@progbits
	.globl nullsub_67
	.type nullsub_67,@function
nullsub_67:
	ret
	int3
	int3
	.size nullsub_67, . - nullsub_67
.endif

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

.ifndef FROM_C_nullsub_68
	.section .text.nullsub_68,"ax",@progbits
	.globl nullsub_68
	.type nullsub_68,@function
nullsub_68:
	ret
	int3
	int3
	.size nullsub_68, . - nullsub_68
.endif

.ifndef FROM_C_nstat
	.section .text.nstat,"ax",@progbits
	.globl nstat
	.type nstat,@function
nstat:
	mov rax, 278
	mov r10, rcx
	syscall
	ret
	.size nstat, . - nstat
.endif

.ifndef FROM_C_nullsub_69
	.section .text.nullsub_69,"ax",@progbits
	.globl nullsub_69
	.type nullsub_69,@function
nullsub_69:
	ret
	int3
	int3
	.size nullsub_69, . - nullsub_69
.endif

.ifndef FROM_C_nfstat
	.section .text.nfstat,"ax",@progbits
	.globl nfstat
	.type nfstat,@function
nfstat:
	mov rax, 279
	mov r10, rcx
	syscall
	ret
	.size nfstat, . - nfstat
.endif

.ifndef FROM_C_nullsub_70
	.section .text.nullsub_70,"ax",@progbits
	.globl nullsub_70
	.type nullsub_70,@function
nullsub_70:
	ret
	int3
	int3
	.size nullsub_70, . - nullsub_70
.endif

.ifndef FROM_C_nlstat
	.section .text.nlstat,"ax",@progbits
	.globl nlstat
	.type nlstat,@function
nlstat:
	mov rax, 280
	mov r10, rcx
	syscall
	ret
	.size nlstat, . - nlstat
.endif

.ifndef FROM_C_nullsub_71
	.section .text.nullsub_71,"ax",@progbits
	.globl nullsub_71
	.type nullsub_71,@function
nullsub_71:
	ret
	int3
	int3
	.size nullsub_71, . - nullsub_71
.endif

.ifndef FROM_C_fhopen
	.section .text.fhopen,"ax",@progbits
	.globl fhopen
	.type fhopen,@function
fhopen:
	mov rax, 298
	mov r10, rcx
	syscall
	ret
	.size fhopen, . - fhopen
.endif

.ifndef FROM_C_nullsub_72
	.section .text.nullsub_72,"ax",@progbits
	.globl nullsub_72
	.type nullsub_72,@function
nullsub_72:
	ret
	int3
	int3
	.size nullsub_72, . - nullsub_72
.endif

.ifndef FROM_C_fhstat
	.section .text.fhstat,"ax",@progbits
	.globl fhstat
	.type fhstat,@function
fhstat:
	mov rax, 299
	mov r10, rcx
	syscall
	ret
	.size fhstat, . - fhstat
.endif

.ifndef FROM_C_nullsub_73
	.section .text.nullsub_73,"ax",@progbits
	.globl nullsub_73
	.type nullsub_73,@function
nullsub_73:
	ret
	int3
	int3
	.size nullsub_73, . - nullsub_73
.endif

.ifndef FROM_C_nullsub_74
	.section .text.nullsub_74,"ax",@progbits
	.globl nullsub_74
	.type nullsub_74,@function
nullsub_74:
	ret
	int3
	int3
	.size nullsub_74, . - nullsub_74
.endif

.ifndef FROM_C_nullsub_75
	.section .text.nullsub_75,"ax",@progbits
	.globl nullsub_75
	.type nullsub_75,@function
nullsub_75:
	ret
	int3
	int3
	.size nullsub_75, . - nullsub_75
.endif

.ifndef FROM_C_nullsub_76
	.section .text.nullsub_76,"ax",@progbits
	.globl nullsub_76
	.type nullsub_76,@function
nullsub_76:
	ret
	int3
	int3
	.size nullsub_76, . - nullsub_76
.endif

.ifndef FROM_C_nullsub_77
	.section .text.nullsub_77,"ax",@progbits
	.globl nullsub_77
	.type nullsub_77,@function
nullsub_77:
	ret
	int3
	int3
	.size nullsub_77, . - nullsub_77
.endif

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

.ifndef FROM_C_nullsub_78
	.section .text.nullsub_78,"ax",@progbits
	.globl nullsub_78
	.type nullsub_78,@function
nullsub_78:
	ret
	int3
	int3
	.size nullsub_78, . - nullsub_78
.endif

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

.ifndef FROM_C_nullsub_79
	.section .text.nullsub_79,"ax",@progbits
	.globl nullsub_79
	.type nullsub_79,@function
nullsub_79:
	ret
	int3
	int3
	.size nullsub_79, . - nullsub_79
.endif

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

.ifndef FROM_C_nullsub_80
	.section .text.nullsub_80,"ax",@progbits
	.globl nullsub_80
	.type nullsub_80,@function
nullsub_80:
	ret
	int3
	int3
	.size nullsub_80, . - nullsub_80
.endif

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

.ifndef FROM_C_nullsub_81
	.section .text.nullsub_81,"ax",@progbits
	.globl nullsub_81
	.type nullsub_81,@function
nullsub_81:
	ret
	int3
	int3
	.size nullsub_81, . - nullsub_81
.endif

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

.ifndef FROM_C_nullsub_82
	.section .text.nullsub_82,"ax",@progbits
	.globl nullsub_82
	.type nullsub_82,@function
nullsub_82:
	ret
	int3
	int3
	.size nullsub_82, . - nullsub_82
.endif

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

.ifndef FROM_C_nullsub_83
	.section .text.nullsub_83,"ax",@progbits
	.globl nullsub_83
	.type nullsub_83,@function
nullsub_83:
	ret
	int3
	int3
	.size nullsub_83, . - nullsub_83
.endif

.ifndef FROM_C_sys_setresuid
	.section .text.sys_setresuid,"ax",@progbits
	.globl sys_setresuid
	.type sys_setresuid,@function
sys_setresuid:
	mov rax, 311
	mov r10, rcx
	syscall
	ret
	.size sys_setresuid, . - sys_setresuid
.endif

.ifndef FROM_C_nullsub_84
	.section .text.nullsub_84,"ax",@progbits
	.globl nullsub_84
	.type nullsub_84,@function
nullsub_84:
	ret
	int3
	int3
	.size nullsub_84, . - nullsub_84
.endif

.ifndef FROM_C_sys_setresgid
	.section .text.sys_setresgid,"ax",@progbits
	.globl sys_setresgid
	.type sys_setresgid,@function
sys_setresgid:
	mov rax, 312
	mov r10, rcx
	syscall
	ret
	.size sys_setresgid, . - sys_setresgid
.endif

.ifndef FROM_C_nullsub_85
	.section .text.nullsub_85,"ax",@progbits
	.globl nullsub_85
	.type nullsub_85,@function
nullsub_85:
	ret
	int3
	int3
	.size nullsub_85, . - nullsub_85
.endif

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

.ifndef FROM_C_nullsub_86
	.section .text.nullsub_86,"ax",@progbits
	.globl nullsub_86
	.type nullsub_86,@function
nullsub_86:
	ret
	int3
	int3
	.size nullsub_86, . - nullsub_86
.endif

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

.ifndef FROM_C_nullsub_87
	.section .text.nullsub_87,"ax",@progbits
	.globl nullsub_87
	.type nullsub_87,@function
nullsub_87:
	ret
	int3
	int3
	.size nullsub_87, . - nullsub_87
.endif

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

.ifndef FROM_C_nullsub_88
	.section .text.nullsub_88,"ax",@progbits
	.globl nullsub_88
	.type nullsub_88,@function
nullsub_88:
	ret
	int3
	int3
	.size nullsub_88, . - nullsub_88
.endif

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

.ifndef FROM_C_nullsub_89
	.section .text.nullsub_89,"ax",@progbits
	.globl nullsub_89
	.type nullsub_89,@function
nullsub_89:
	ret
	int3
	int3
	.size nullsub_89, . - nullsub_89
.endif

.ifndef FROM_C_yield
	.section .text.yield,"ax",@progbits
	.globl yield
	.type yield,@function
yield:
	mov rax, 321
	mov r10, rcx
	syscall
	ret
	.size yield, . - yield
.endif

.ifndef FROM_C_nullsub_90
	.section .text.nullsub_90,"ax",@progbits
	.globl nullsub_90
	.type nullsub_90,@function
nullsub_90:
	ret
	int3
	int3
	.size nullsub_90, . - nullsub_90
.endif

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

.ifndef FROM_C_nullsub_91
	.section .text.nullsub_91,"ax",@progbits
	.globl nullsub_91
	.type nullsub_91,@function
nullsub_91:
	ret
	int3
	int3
	.size nullsub_91, . - nullsub_91
.endif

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

.ifndef FROM_C_nullsub_92
	.section .text.nullsub_92,"ax",@progbits
	.globl nullsub_92
	.type nullsub_92,@function
nullsub_92:
	ret
	int3
	int3
	.size nullsub_92, . - nullsub_92
.endif

.ifndef FROM_C_jail
	.section .text.jail,"ax",@progbits
	.globl jail
	.type jail,@function
jail:
	mov rax, 338
	mov r10, rcx
	syscall
	ret
	.size jail, . - jail
.endif

.ifndef FROM_C_nullsub_93
	.section .text.nullsub_93,"ax",@progbits
	.globl nullsub_93
	.type nullsub_93,@function
nullsub_93:
	ret
	int3
	int3
	.size nullsub_93, . - nullsub_93
.endif

.ifndef FROM_C_nnpfs_syscall
	.section .text.nnpfs_syscall,"ax",@progbits
	.globl nnpfs_syscall
	.type nnpfs_syscall,@function
nnpfs_syscall:
	mov rax, 339
	mov r10, rcx
	syscall
	ret
	.size nnpfs_syscall, . - nnpfs_syscall
.endif

.ifndef FROM_C_nullsub_94
	.section .text.nullsub_94,"ax",@progbits
	.globl nullsub_94
	.type nullsub_94,@function
nullsub_94:
	ret
	int3
	int3
	.size nullsub_94, . - nullsub_94
.endif

.ifndef FROM_C___acl_get_file
	.section .text.__acl_get_file,"ax",@progbits
	.globl __acl_get_file
	.type __acl_get_file,@function
__acl_get_file:
	mov rax, 347
	mov r10, rcx
	syscall
	ret
	.size __acl_get_file, . - __acl_get_file
.endif

.ifndef FROM_C_nullsub_95
	.section .text.nullsub_95,"ax",@progbits
	.globl nullsub_95
	.type nullsub_95,@function
nullsub_95:
	ret
	int3
	int3
	.size nullsub_95, . - nullsub_95
.endif

.ifndef FROM_C___acl_set_file
	.section .text.__acl_set_file,"ax",@progbits
	.globl __acl_set_file
	.type __acl_set_file,@function
__acl_set_file:
	mov rax, 348
	mov r10, rcx
	syscall
	ret
	.size __acl_set_file, . - __acl_set_file
.endif

.ifndef FROM_C_nullsub_96
	.section .text.nullsub_96,"ax",@progbits
	.globl nullsub_96
	.type nullsub_96,@function
nullsub_96:
	ret
	int3
	int3
	.size nullsub_96, . - nullsub_96
.endif

.ifndef FROM_C___acl_get_fd
	.section .text.__acl_get_fd,"ax",@progbits
	.globl __acl_get_fd
	.type __acl_get_fd,@function
__acl_get_fd:
	mov rax, 349
	mov r10, rcx
	syscall
	ret
	.size __acl_get_fd, . - __acl_get_fd
.endif

.ifndef FROM_C_nullsub_97
	.section .text.nullsub_97,"ax",@progbits
	.globl nullsub_97
	.type nullsub_97,@function
nullsub_97:
	ret
	int3
	int3
	.size nullsub_97, . - nullsub_97
.endif

.ifndef FROM_C___acl_set_fd
	.section .text.__acl_set_fd,"ax",@progbits
	.globl __acl_set_fd
	.type __acl_set_fd,@function
__acl_set_fd:
	mov rax, 350
	mov r10, rcx
	syscall
	ret
	.size __acl_set_fd, . - __acl_set_fd
.endif

.ifndef FROM_C_nullsub_98
	.section .text.nullsub_98,"ax",@progbits
	.globl nullsub_98
	.type nullsub_98,@function
nullsub_98:
	ret
	int3
	int3
	.size nullsub_98, . - nullsub_98
.endif

.ifndef FROM_C___acl_delete_file
	.section .text.__acl_delete_file,"ax",@progbits
	.globl __acl_delete_file
	.type __acl_delete_file,@function
__acl_delete_file:
	mov rax, 351
	mov r10, rcx
	syscall
	ret
	.size __acl_delete_file, . - __acl_delete_file
.endif

.ifndef FROM_C_nullsub_99
	.section .text.nullsub_99,"ax",@progbits
	.globl nullsub_99
	.type nullsub_99,@function
nullsub_99:
	ret
	int3
	int3
	.size nullsub_99, . - nullsub_99
.endif

.ifndef FROM_C___acl_delete_fd
	.section .text.__acl_delete_fd,"ax",@progbits
	.globl __acl_delete_fd
	.type __acl_delete_fd,@function
__acl_delete_fd:
	mov rax, 352
	mov r10, rcx
	syscall
	ret
	.size __acl_delete_fd, . - __acl_delete_fd
.endif

.ifndef FROM_C_nullsub_100
	.section .text.nullsub_100,"ax",@progbits
	.globl nullsub_100
	.type nullsub_100,@function
nullsub_100:
	ret
	int3
	int3
	.size nullsub_100, . - nullsub_100
.endif

.ifndef FROM_C___acl_aclcheck_file
	.section .text.__acl_aclcheck_file,"ax",@progbits
	.globl __acl_aclcheck_file
	.type __acl_aclcheck_file,@function
__acl_aclcheck_file:
	mov rax, 353
	mov r10, rcx
	syscall
	ret
	.size __acl_aclcheck_file, . - __acl_aclcheck_file
.endif

.ifndef FROM_C_nullsub_101
	.section .text.nullsub_101,"ax",@progbits
	.globl nullsub_101
	.type nullsub_101,@function
nullsub_101:
	ret
	int3
	int3
	.size nullsub_101, . - nullsub_101
.endif

.ifndef FROM_C___acl_aclcheck_fd
	.section .text.__acl_aclcheck_fd,"ax",@progbits
	.globl __acl_aclcheck_fd
	.type __acl_aclcheck_fd,@function
__acl_aclcheck_fd:
	mov rax, 354
	mov r10, rcx
	syscall
	ret
	.size __acl_aclcheck_fd, . - __acl_aclcheck_fd
.endif

.ifndef FROM_C_nullsub_102
	.section .text.nullsub_102,"ax",@progbits
	.globl nullsub_102
	.type nullsub_102,@function
nullsub_102:
	ret
	int3
	int3
	.size nullsub_102, . - nullsub_102
.endif

.ifndef FROM_C_extattrctl
	.section .text.extattrctl,"ax",@progbits
	.globl extattrctl
	.type extattrctl,@function
extattrctl:
	mov rax, 355
	mov r10, rcx
	syscall
	ret
	.size extattrctl, . - extattrctl
.endif

.ifndef FROM_C_nullsub_103
	.section .text.nullsub_103,"ax",@progbits
	.globl nullsub_103
	.type nullsub_103,@function
nullsub_103:
	ret
	int3
	int3
	.size nullsub_103, . - nullsub_103
.endif

.ifndef FROM_C_extattr_set_file
	.section .text.extattr_set_file,"ax",@progbits
	.globl extattr_set_file
	.type extattr_set_file,@function
extattr_set_file:
	mov rax, 356
	mov r10, rcx
	syscall
	ret
	.size extattr_set_file, . - extattr_set_file
.endif

.ifndef FROM_C_nullsub_104
	.section .text.nullsub_104,"ax",@progbits
	.globl nullsub_104
	.type nullsub_104,@function
nullsub_104:
	ret
	int3
	int3
	.size nullsub_104, . - nullsub_104
.endif

.ifndef FROM_C_extattr_get_file
	.section .text.extattr_get_file,"ax",@progbits
	.globl extattr_get_file
	.type extattr_get_file,@function
extattr_get_file:
	mov rax, 357
	mov r10, rcx
	syscall
	ret
	.size extattr_get_file, . - extattr_get_file
.endif

.ifndef FROM_C_nullsub_105
	.section .text.nullsub_105,"ax",@progbits
	.globl nullsub_105
	.type nullsub_105,@function
nullsub_105:
	ret
	int3
	int3
	.size nullsub_105, . - nullsub_105
.endif

.ifndef FROM_C_extattr_delete_file
	.section .text.extattr_delete_file,"ax",@progbits
	.globl extattr_delete_file
	.type extattr_delete_file,@function
extattr_delete_file:
	mov rax, 358
	mov r10, rcx
	syscall
	ret
	.size extattr_delete_file, . - extattr_delete_file
.endif

.ifndef FROM_C_nullsub_106
	.section .text.nullsub_106,"ax",@progbits
	.globl nullsub_106
	.type nullsub_106,@function
nullsub_106:
	ret
	int3
	int3
	.size nullsub_106, . - nullsub_106
.endif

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

.ifndef FROM_C_nullsub_107
	.section .text.nullsub_107,"ax",@progbits
	.globl nullsub_107
	.type nullsub_107,@function
nullsub_107:
	ret
	int3
	int3
	.size nullsub_107, . - nullsub_107
.endif

.ifndef FROM_C_sys_getresuid
	.section .text.sys_getresuid,"ax",@progbits
	.globl sys_getresuid
	.type sys_getresuid,@function
sys_getresuid:
	mov rax, 360
	mov r10, rcx
	syscall
	ret
	.size sys_getresuid, . - sys_getresuid
.endif

.ifndef FROM_C_nullsub_108
	.section .text.nullsub_108,"ax",@progbits
	.globl nullsub_108
	.type nullsub_108,@function
nullsub_108:
	ret
	int3
	int3
	.size nullsub_108, . - nullsub_108
.endif

.ifndef FROM_C_sys_getresgid
	.section .text.sys_getresgid,"ax",@progbits
	.globl sys_getresgid
	.type sys_getresgid,@function
sys_getresgid:
	mov rax, 361
	mov r10, rcx
	syscall
	ret
	.size sys_getresgid, . - sys_getresgid
.endif

.ifndef FROM_C_nullsub_109
	.section .text.nullsub_109,"ax",@progbits
	.globl nullsub_109
	.type nullsub_109,@function
nullsub_109:
	ret
	int3
	int3
	.size nullsub_109, . - nullsub_109
.endif

.ifndef FROM_C_extattr_set_fd
	.section .text.extattr_set_fd,"ax",@progbits
	.globl extattr_set_fd
	.type extattr_set_fd,@function
extattr_set_fd:
	mov rax, 371
	mov r10, rcx
	syscall
	ret
	.size extattr_set_fd, . - extattr_set_fd
.endif

.ifndef FROM_C_nullsub_110
	.section .text.nullsub_110,"ax",@progbits
	.globl nullsub_110
	.type nullsub_110,@function
nullsub_110:
	ret
	int3
	int3
	.size nullsub_110, . - nullsub_110
.endif

.ifndef FROM_C_extattr_get_fd
	.section .text.extattr_get_fd,"ax",@progbits
	.globl extattr_get_fd
	.type extattr_get_fd,@function
extattr_get_fd:
	mov rax, 372
	mov r10, rcx
	syscall
	ret
	.size extattr_get_fd, . - extattr_get_fd
.endif

.ifndef FROM_C_nullsub_111
	.section .text.nullsub_111,"ax",@progbits
	.globl nullsub_111
	.type nullsub_111,@function
nullsub_111:
	ret
	int3
	int3
	.size nullsub_111, . - nullsub_111
.endif

.ifndef FROM_C_extattr_delete_fd
	.section .text.extattr_delete_fd,"ax",@progbits
	.globl extattr_delete_fd
	.type extattr_delete_fd,@function
extattr_delete_fd:
	mov rax, 373
	mov r10, rcx
	syscall
	ret
	.size extattr_delete_fd, . - extattr_delete_fd
.endif

.ifndef FROM_C_nullsub_112
	.section .text.nullsub_112,"ax",@progbits
	.globl nullsub_112
	.type nullsub_112,@function
nullsub_112:
	ret
	int3
	int3
	.size nullsub_112, . - nullsub_112
.endif

.ifndef FROM_C___setugid
	.section .text.__setugid,"ax",@progbits
	.globl __setugid
	.type __setugid,@function
__setugid:
	mov rax, 374
	mov r10, rcx
	syscall
	ret
	.size __setugid, . - __setugid
.endif

.ifndef FROM_C_nullsub_113
	.section .text.nullsub_113,"ax",@progbits
	.globl nullsub_113
	.type nullsub_113,@function
nullsub_113:
	ret
	int3
	int3
	.size nullsub_113, . - nullsub_113
.endif

.ifndef FROM_C_sys_eaccess
	.section .text.sys_eaccess,"ax",@progbits
	.globl sys_eaccess
	.type sys_eaccess,@function
sys_eaccess:
	mov rax, 376
	mov r10, rcx
	syscall
	ret
	.size sys_eaccess, . - sys_eaccess
.endif

.ifndef FROM_C_nullsub_114
	.section .text.nullsub_114,"ax",@progbits
	.globl nullsub_114
	.type nullsub_114,@function
nullsub_114:
	ret
	int3
	int3
	.size nullsub_114, . - nullsub_114
.endif

.ifndef FROM_C_afs3_syscall
	.section .text.afs3_syscall,"ax",@progbits
	.globl afs3_syscall
	.type afs3_syscall,@function
afs3_syscall:
	mov rax, 377
	mov r10, rcx
	syscall
	ret
	.size afs3_syscall, . - afs3_syscall
.endif

.ifndef FROM_C_nullsub_115
	.section .text.nullsub_115,"ax",@progbits
	.globl nullsub_115
	.type nullsub_115,@function
nullsub_115:
	ret
	int3
	int3
	.size nullsub_115, . - nullsub_115
.endif

.ifndef FROM_C___mac_get_proc
	.section .text.__mac_get_proc,"ax",@progbits
	.globl __mac_get_proc
	.type __mac_get_proc,@function
__mac_get_proc:
	mov rax, 384
	mov r10, rcx
	syscall
	ret
	.size __mac_get_proc, . - __mac_get_proc
.endif

.ifndef FROM_C_nullsub_116
	.section .text.nullsub_116,"ax",@progbits
	.globl nullsub_116
	.type nullsub_116,@function
nullsub_116:
	ret
	int3
	int3
	.size nullsub_116, . - nullsub_116
.endif

.ifndef FROM_C___mac_set_proc
	.section .text.__mac_set_proc,"ax",@progbits
	.globl __mac_set_proc
	.type __mac_set_proc,@function
__mac_set_proc:
	mov rax, 385
	mov r10, rcx
	syscall
	ret
	.size __mac_set_proc, . - __mac_set_proc
.endif

.ifndef FROM_C_nullsub_117
	.section .text.nullsub_117,"ax",@progbits
	.globl nullsub_117
	.type nullsub_117,@function
nullsub_117:
	ret
	int3
	int3
	.size nullsub_117, . - nullsub_117
.endif

.ifndef FROM_C___mac_get_fd
	.section .text.__mac_get_fd,"ax",@progbits
	.globl __mac_get_fd
	.type __mac_get_fd,@function
__mac_get_fd:
	mov rax, 386
	mov r10, rcx
	syscall
	ret
	.size __mac_get_fd, . - __mac_get_fd
.endif

.ifndef FROM_C_nullsub_118
	.section .text.nullsub_118,"ax",@progbits
	.globl nullsub_118
	.type nullsub_118,@function
nullsub_118:
	ret
	int3
	int3
	.size nullsub_118, . - nullsub_118
.endif

.ifndef FROM_C___mac_get_file
	.section .text.__mac_get_file,"ax",@progbits
	.globl __mac_get_file
	.type __mac_get_file,@function
__mac_get_file:
	mov rax, 387
	mov r10, rcx
	syscall
	ret
	.size __mac_get_file, . - __mac_get_file
.endif

.ifndef FROM_C_nullsub_119
	.section .text.nullsub_119,"ax",@progbits
	.globl nullsub_119
	.type nullsub_119,@function
nullsub_119:
	ret
	int3
	int3
	.size nullsub_119, . - nullsub_119
.endif

.ifndef FROM_C___mac_set_fd
	.section .text.__mac_set_fd,"ax",@progbits
	.globl __mac_set_fd
	.type __mac_set_fd,@function
__mac_set_fd:
	mov rax, 388
	mov r10, rcx
	syscall
	ret
	.size __mac_set_fd, . - __mac_set_fd
.endif

.ifndef FROM_C_nullsub_120
	.section .text.nullsub_120,"ax",@progbits
	.globl nullsub_120
	.type nullsub_120,@function
nullsub_120:
	ret
	int3
	int3
	.size nullsub_120, . - nullsub_120
.endif

.ifndef FROM_C___mac_set_file
	.section .text.__mac_set_file,"ax",@progbits
	.globl __mac_set_file
	.type __mac_set_file,@function
__mac_set_file:
	mov rax, 389
	mov r10, rcx
	syscall
	ret
	.size __mac_set_file, . - __mac_set_file
.endif

.ifndef FROM_C_nullsub_121
	.section .text.nullsub_121,"ax",@progbits
	.globl nullsub_121
	.type nullsub_121,@function
nullsub_121:
	ret
	int3
	int3
	.size nullsub_121, . - nullsub_121
.endif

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

.ifndef FROM_C_nullsub_122
	.section .text.nullsub_122,"ax",@progbits
	.globl nullsub_122
	.type nullsub_122,@function
nullsub_122:
	ret
	int3
	int3
	.size nullsub_122, . - nullsub_122
.endif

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

.ifndef FROM_C_nullsub_123
	.section .text.nullsub_123,"ax",@progbits
	.globl nullsub_123
	.type nullsub_123,@function
nullsub_123:
	ret
	int3
	int3
	.size nullsub_123, . - nullsub_123
.endif

.ifndef FROM_C_mac_syscall
	.section .text.mac_syscall,"ax",@progbits
	.globl mac_syscall
	.type mac_syscall,@function
mac_syscall:
	mov rax, 394
	mov r10, rcx
	syscall
	ret
	.size mac_syscall, . - mac_syscall
.endif

.ifndef FROM_C_nullsub_124
	.section .text.nullsub_124,"ax",@progbits
	.globl nullsub_124
	.type nullsub_124,@function
nullsub_124:
	ret
	int3
	int3
	.size nullsub_124, . - nullsub_124
.endif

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

.ifndef FROM_C_nullsub_125
	.section .text.nullsub_125,"ax",@progbits
	.globl nullsub_125
	.type nullsub_125,@function
nullsub_125:
	ret
	int3
	int3
	.size nullsub_125, . - nullsub_125
.endif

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

.ifndef FROM_C_nullsub_126
	.section .text.nullsub_126,"ax",@progbits
	.globl nullsub_126
	.type nullsub_126,@function
nullsub_126:
	ret
	int3
	int3
	.size nullsub_126, . - nullsub_126
.endif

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

.ifndef FROM_C_nullsub_127
	.section .text.nullsub_127,"ax",@progbits
	.globl nullsub_127
	.type nullsub_127,@function
nullsub_127:
	ret
	int3
	int3
	.size nullsub_127, . - nullsub_127
.endif

.ifndef FROM_C_fhstatfs
	.section .text.fhstatfs,"ax",@progbits
	.globl fhstatfs
	.type fhstatfs,@function
fhstatfs:
	mov rax, 398
	mov r10, rcx
	syscall
	ret
	.size fhstatfs, . - fhstatfs
.endif

.ifndef FROM_C_nullsub_128
	.section .text.nullsub_128,"ax",@progbits
	.globl nullsub_128
	.type nullsub_128,@function
nullsub_128:
	ret
	int3
	int3
	.size nullsub_128, . - nullsub_128
.endif

.ifndef FROM_C___mac_get_pid
	.section .text.__mac_get_pid,"ax",@progbits
	.globl __mac_get_pid
	.type __mac_get_pid,@function
__mac_get_pid:
	mov rax, 409
	mov r10, rcx
	syscall
	ret
	.size __mac_get_pid, . - __mac_get_pid
.endif

.ifndef FROM_C_nullsub_129
	.section .text.nullsub_129,"ax",@progbits
	.globl nullsub_129
	.type nullsub_129,@function
nullsub_129:
	ret
	int3
	int3
	.size nullsub_129, . - nullsub_129
.endif

.ifndef FROM_C___mac_get_link
	.section .text.__mac_get_link,"ax",@progbits
	.globl __mac_get_link
	.type __mac_get_link,@function
__mac_get_link:
	mov rax, 410
	mov r10, rcx
	syscall
	ret
	.size __mac_get_link, . - __mac_get_link
.endif

.ifndef FROM_C_nullsub_130
	.section .text.nullsub_130,"ax",@progbits
	.globl nullsub_130
	.type nullsub_130,@function
nullsub_130:
	ret
	int3
	int3
	.size nullsub_130, . - nullsub_130
.endif

.ifndef FROM_C___mac_set_link
	.section .text.__mac_set_link,"ax",@progbits
	.globl __mac_set_link
	.type __mac_set_link,@function
__mac_set_link:
	mov rax, 411
	mov r10, rcx
	syscall
	ret
	.size __mac_set_link, . - __mac_set_link
.endif

.ifndef FROM_C_nullsub_131
	.section .text.nullsub_131,"ax",@progbits
	.globl nullsub_131
	.type nullsub_131,@function
nullsub_131:
	ret
	int3
	int3
	.size nullsub_131, . - nullsub_131
.endif

.ifndef FROM_C_extattr_set_link
	.section .text.extattr_set_link,"ax",@progbits
	.globl extattr_set_link
	.type extattr_set_link,@function
extattr_set_link:
	mov rax, 412
	mov r10, rcx
	syscall
	ret
	.size extattr_set_link, . - extattr_set_link
.endif

.ifndef FROM_C_nullsub_132
	.section .text.nullsub_132,"ax",@progbits
	.globl nullsub_132
	.type nullsub_132,@function
nullsub_132:
	ret
	int3
	int3
	.size nullsub_132, . - nullsub_132
.endif

.ifndef FROM_C_extattr_get_link
	.section .text.extattr_get_link,"ax",@progbits
	.globl extattr_get_link
	.type extattr_get_link,@function
extattr_get_link:
	mov rax, 413
	mov r10, rcx
	syscall
	ret
	.size extattr_get_link, . - extattr_get_link
.endif

.ifndef FROM_C_nullsub_133
	.section .text.nullsub_133,"ax",@progbits
	.globl nullsub_133
	.type nullsub_133,@function
nullsub_133:
	ret
	int3
	int3
	.size nullsub_133, . - nullsub_133
.endif

.ifndef FROM_C_extattr_delete_link
	.section .text.extattr_delete_link,"ax",@progbits
	.globl extattr_delete_link
	.type extattr_delete_link,@function
extattr_delete_link:
	mov rax, 414
	mov r10, rcx
	syscall
	ret
	.size extattr_delete_link, . - extattr_delete_link
.endif

.ifndef FROM_C_nullsub_134
	.section .text.nullsub_134,"ax",@progbits
	.globl nullsub_134
	.type nullsub_134,@function
nullsub_134:
	ret
	int3
	int3
	.size nullsub_134, . - nullsub_134
.endif

.ifndef FROM_C___mac_execve
	.section .text.__mac_execve,"ax",@progbits
	.globl __mac_execve
	.type __mac_execve,@function
__mac_execve:
	mov rax, 415
	mov r10, rcx
	syscall
	ret
	.size __mac_execve, . - __mac_execve
.endif

.ifndef FROM_C_nullsub_135
	.section .text.nullsub_135,"ax",@progbits
	.globl nullsub_135
	.type nullsub_135,@function
nullsub_135:
	ret
	int3
	int3
	.size nullsub_135, . - nullsub_135
.endif

.ifndef FROM_C_sys_swapoff
	.section .text.sys_swapoff,"ax",@progbits
	.globl sys_swapoff
	.type sys_swapoff,@function
sys_swapoff:
	mov rax, 424
	mov r10, rcx
	syscall
	ret
	.size sys_swapoff, . - sys_swapoff
.endif

.ifndef FROM_C_nullsub_136
	.section .text.nullsub_136,"ax",@progbits
	.globl nullsub_136
	.type nullsub_136,@function
nullsub_136:
	ret
	int3
	int3
	.size nullsub_136, . - nullsub_136
.endif

.ifndef FROM_C___acl_get_link
	.section .text.__acl_get_link,"ax",@progbits
	.globl __acl_get_link
	.type __acl_get_link,@function
__acl_get_link:
	mov rax, 425
	mov r10, rcx
	syscall
	ret
	.size __acl_get_link, . - __acl_get_link
.endif

.ifndef FROM_C_nullsub_137
	.section .text.nullsub_137,"ax",@progbits
	.globl nullsub_137
	.type nullsub_137,@function
nullsub_137:
	ret
	int3
	int3
	.size nullsub_137, . - nullsub_137
.endif

.ifndef FROM_C___acl_set_link
	.section .text.__acl_set_link,"ax",@progbits
	.globl __acl_set_link
	.type __acl_set_link,@function
__acl_set_link:
	mov rax, 426
	mov r10, rcx
	syscall
	ret
	.size __acl_set_link, . - __acl_set_link
.endif

.ifndef FROM_C_nullsub_138
	.section .text.nullsub_138,"ax",@progbits
	.globl nullsub_138
	.type nullsub_138,@function
nullsub_138:
	ret
	int3
	int3
	.size nullsub_138, . - nullsub_138
.endif

.ifndef FROM_C___acl_delete_link
	.section .text.__acl_delete_link,"ax",@progbits
	.globl __acl_delete_link
	.type __acl_delete_link,@function
__acl_delete_link:
	mov rax, 427
	mov r10, rcx
	syscall
	ret
	.size __acl_delete_link, . - __acl_delete_link
.endif

.ifndef FROM_C_nullsub_139
	.section .text.nullsub_139,"ax",@progbits
	.globl nullsub_139
	.type nullsub_139,@function
nullsub_139:
	ret
	int3
	int3
	.size nullsub_139, . - nullsub_139
.endif

.ifndef FROM_C___acl_aclcheck_link
	.section .text.__acl_aclcheck_link,"ax",@progbits
	.globl __acl_aclcheck_link
	.type __acl_aclcheck_link,@function
__acl_aclcheck_link:
	mov rax, 428
	mov r10, rcx
	syscall
	ret
	.size __acl_aclcheck_link, . - __acl_aclcheck_link
.endif

.ifndef FROM_C_nullsub_140
	.section .text.nullsub_140,"ax",@progbits
	.globl nullsub_140
	.type nullsub_140,@function
nullsub_140:
	ret
	int3
	int3
	.size nullsub_140, . - nullsub_140
.endif

.ifndef FROM_C_thr_create
	.section .text.thr_create,"ax",@progbits
	.globl thr_create
	.type thr_create,@function
thr_create:
	mov rax, 430
	mov r10, rcx
	syscall
	ret
	.size thr_create, . - thr_create
.endif

.ifndef FROM_C_nullsub_141
	.section .text.nullsub_141,"ax",@progbits
	.globl nullsub_141
	.type nullsub_141,@function
nullsub_141:
	ret
	int3
	int3
	.size nullsub_141, . - nullsub_141
.endif

.ifndef FROM_C_thr_exit
	.section .text.thr_exit,"ax",@progbits
	.globl thr_exit
	.type thr_exit,@function
thr_exit:
	mov rax, 431
	mov r10, rcx
	syscall
	ret
	.size thr_exit, . - thr_exit
.endif

.ifndef FROM_C_nullsub_142
	.section .text.nullsub_142,"ax",@progbits
	.globl nullsub_142
	.type nullsub_142,@function
nullsub_142:
	ret
	int3
	int3
	.size nullsub_142, . - nullsub_142
.endif

.ifndef FROM_C_thr_self
	.section .text.thr_self,"ax",@progbits
	.globl thr_self
	.type thr_self,@function
thr_self:
	mov rax, 432
	mov r10, rcx
	syscall
	ret
	.size thr_self, . - thr_self
.endif

.ifndef FROM_C_nullsub_143
	.section .text.nullsub_143,"ax",@progbits
	.globl nullsub_143
	.type nullsub_143,@function
nullsub_143:
	ret
	int3
	int3
	.size nullsub_143, . - nullsub_143
.endif

.ifndef FROM_C_thr_kill
	.section .text.thr_kill,"ax",@progbits
	.globl thr_kill
	.type thr_kill,@function
thr_kill:
	mov rax, 433
	mov r10, rcx
	syscall
	ret
	.size thr_kill, . - thr_kill
.endif

.ifndef FROM_C_nullsub_144
	.section .text.nullsub_144,"ax",@progbits
	.globl nullsub_144
	.type nullsub_144,@function
nullsub_144:
	ret
	int3
	int3
	.size nullsub_144, . - nullsub_144
.endif

.ifndef FROM_C_jail_attach
	.section .text.jail_attach,"ax",@progbits
	.globl jail_attach
	.type jail_attach,@function
jail_attach:
	mov rax, 436
	mov r10, rcx
	syscall
	ret
	.size jail_attach, . - jail_attach
.endif

.ifndef FROM_C_nullsub_145
	.section .text.nullsub_145,"ax",@progbits
	.globl nullsub_145
	.type nullsub_145,@function
nullsub_145:
	ret
	int3
	int3
	.size nullsub_145, . - nullsub_145
.endif

.ifndef FROM_C_extattr_list_fd
	.section .text.extattr_list_fd,"ax",@progbits
	.globl extattr_list_fd
	.type extattr_list_fd,@function
extattr_list_fd:
	mov rax, 437
	mov r10, rcx
	syscall
	ret
	.size extattr_list_fd, . - extattr_list_fd
.endif

.ifndef FROM_C_nullsub_146
	.section .text.nullsub_146,"ax",@progbits
	.globl nullsub_146
	.type nullsub_146,@function
nullsub_146:
	ret
	int3
	int3
	.size nullsub_146, . - nullsub_146
.endif

.ifndef FROM_C_extattr_list_file
	.section .text.extattr_list_file,"ax",@progbits
	.globl extattr_list_file
	.type extattr_list_file,@function
extattr_list_file:
	mov rax, 438
	mov r10, rcx
	syscall
	ret
	.size extattr_list_file, . - extattr_list_file
.endif

.ifndef FROM_C_nullsub_147
	.section .text.nullsub_147,"ax",@progbits
	.globl nullsub_147
	.type nullsub_147,@function
nullsub_147:
	ret
	int3
	int3
	.size nullsub_147, . - nullsub_147
.endif

.ifndef FROM_C_extattr_list_link
	.section .text.extattr_list_link,"ax",@progbits
	.globl extattr_list_link
	.type extattr_list_link,@function
extattr_list_link:
	mov rax, 439
	mov r10, rcx
	syscall
	ret
	.size extattr_list_link, . - extattr_list_link
.endif

.ifndef FROM_C_nullsub_148
	.section .text.nullsub_148,"ax",@progbits
	.globl nullsub_148
	.type nullsub_148,@function
nullsub_148:
	ret
	int3
	int3
	.size nullsub_148, . - nullsub_148
.endif

.ifndef FROM_C_thr_suspend
	.section .text.thr_suspend,"ax",@progbits
	.globl thr_suspend
	.type thr_suspend,@function
thr_suspend:
	mov rax, 442
	mov r10, rcx
	syscall
	ret
	.size thr_suspend, . - thr_suspend
.endif

.ifndef FROM_C_nullsub_149
	.section .text.nullsub_149,"ax",@progbits
	.globl nullsub_149
	.type nullsub_149,@function
nullsub_149:
	ret
	int3
	int3
	.size nullsub_149, . - nullsub_149
.endif

.ifndef FROM_C_thr_wake
	.section .text.thr_wake,"ax",@progbits
	.globl thr_wake
	.type thr_wake,@function
thr_wake:
	mov rax, 443
	mov r10, rcx
	syscall
	ret
	.size thr_wake, . - thr_wake
.endif

.ifndef FROM_C_nullsub_150
	.section .text.nullsub_150,"ax",@progbits
	.globl nullsub_150
	.type nullsub_150,@function
nullsub_150:
	ret
	int3
	int3
	.size nullsub_150, . - nullsub_150
.endif

.ifndef FROM_C_kldunloadf
	.section .text.kldunloadf,"ax",@progbits
	.globl kldunloadf
	.type kldunloadf,@function
kldunloadf:
	mov rax, 444
	mov r10, rcx
	syscall
	ret
	.size kldunloadf, . - kldunloadf
.endif

.ifndef FROM_C_nullsub_151
	.section .text.nullsub_151,"ax",@progbits
	.globl nullsub_151
	.type nullsub_151,@function
nullsub_151:
	ret
	int3
	int3
	.size nullsub_151, . - nullsub_151
.endif

.ifndef FROM_C_audit
	.section .text.audit,"ax",@progbits
	.globl audit
	.type audit,@function
audit:
	mov rax, 445
	mov r10, rcx
	syscall
	ret
	.size audit, . - audit
.endif

.ifndef FROM_C_nullsub_152
	.section .text.nullsub_152,"ax",@progbits
	.globl nullsub_152
	.type nullsub_152,@function
nullsub_152:
	ret
	int3
	int3
	.size nullsub_152, . - nullsub_152
.endif

.ifndef FROM_C_auditon
	.section .text.auditon,"ax",@progbits
	.globl auditon
	.type auditon,@function
auditon:
	mov rax, 446
	mov r10, rcx
	syscall
	ret
	.size auditon, . - auditon
.endif

.ifndef FROM_C_nullsub_153
	.section .text.nullsub_153,"ax",@progbits
	.globl nullsub_153
	.type nullsub_153,@function
nullsub_153:
	ret
	int3
	int3
	.size nullsub_153, . - nullsub_153
.endif

.ifndef FROM_C_getauid
	.section .text.getauid,"ax",@progbits
	.globl getauid
	.type getauid,@function
getauid:
	mov rax, 447
	mov r10, rcx
	syscall
	ret
	.size getauid, . - getauid
.endif

.ifndef FROM_C_nullsub_154
	.section .text.nullsub_154,"ax",@progbits
	.globl nullsub_154
	.type nullsub_154,@function
nullsub_154:
	ret
	int3
	int3
	.size nullsub_154, . - nullsub_154
.endif

.ifndef FROM_C_setauid
	.section .text.setauid,"ax",@progbits
	.globl setauid
	.type setauid,@function
setauid:
	mov rax, 448
	mov r10, rcx
	syscall
	ret
	.size setauid, . - setauid
.endif

.ifndef FROM_C_nullsub_155
	.section .text.nullsub_155,"ax",@progbits
	.globl nullsub_155
	.type nullsub_155,@function
nullsub_155:
	ret
	int3
	int3
	.size nullsub_155, . - nullsub_155
.endif

.ifndef FROM_C_getaudit
	.section .text.getaudit,"ax",@progbits
	.globl getaudit
	.type getaudit,@function
getaudit:
	mov rax, 449
	mov r10, rcx
	syscall
	ret
	.size getaudit, . - getaudit
.endif

.ifndef FROM_C_nullsub_156
	.section .text.nullsub_156,"ax",@progbits
	.globl nullsub_156
	.type nullsub_156,@function
nullsub_156:
	ret
	int3
	int3
	.size nullsub_156, . - nullsub_156
.endif

.ifndef FROM_C_setaudit
	.section .text.setaudit,"ax",@progbits
	.globl setaudit
	.type setaudit,@function
setaudit:
	mov rax, 450
	mov r10, rcx
	syscall
	ret
	.size setaudit, . - setaudit
.endif

.ifndef FROM_C_nullsub_157
	.section .text.nullsub_157,"ax",@progbits
	.globl nullsub_157
	.type nullsub_157,@function
nullsub_157:
	ret
	int3
	int3
	.size nullsub_157, . - nullsub_157
.endif

.ifndef FROM_C_getaudit_addr
	.section .text.getaudit_addr,"ax",@progbits
	.globl getaudit_addr
	.type getaudit_addr,@function
getaudit_addr:
	mov rax, 451
	mov r10, rcx
	syscall
	ret
	.size getaudit_addr, . - getaudit_addr
.endif

.ifndef FROM_C_nullsub_158
	.section .text.nullsub_158,"ax",@progbits
	.globl nullsub_158
	.type nullsub_158,@function
nullsub_158:
	ret
	int3
	int3
	.size nullsub_158, . - nullsub_158
.endif

.ifndef FROM_C_setaudit_addr
	.section .text.setaudit_addr,"ax",@progbits
	.globl setaudit_addr
	.type setaudit_addr,@function
setaudit_addr:
	mov rax, 452
	mov r10, rcx
	syscall
	ret
	.size setaudit_addr, . - setaudit_addr
.endif

.ifndef FROM_C_nullsub_159
	.section .text.nullsub_159,"ax",@progbits
	.globl nullsub_159
	.type nullsub_159,@function
nullsub_159:
	ret
	int3
	int3
	.size nullsub_159, . - nullsub_159
.endif

.ifndef FROM_C_auditctl
	.section .text.auditctl,"ax",@progbits
	.globl auditctl
	.type auditctl,@function
auditctl:
	mov rax, 453
	mov r10, rcx
	syscall
	ret
	.size auditctl, . - auditctl
.endif

.ifndef FROM_C_nullsub_160
	.section .text.nullsub_160,"ax",@progbits
	.globl nullsub_160
	.type nullsub_160,@function
nullsub_160:
	ret
	int3
	int3
	.size nullsub_160, . - nullsub_160
.endif

.ifndef FROM_C_thr_new
	.section .text.thr_new,"ax",@progbits
	.globl thr_new
	.type thr_new,@function
thr_new:
	mov rax, 455
	mov r10, rcx
	syscall
	ret
	.size thr_new, . - thr_new
.endif

.ifndef FROM_C_nullsub_161
	.section .text.nullsub_161,"ax",@progbits
	.globl nullsub_161
	.type nullsub_161,@function
nullsub_161:
	ret
	int3
	int3
	.size nullsub_161, . - nullsub_161
.endif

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

.ifndef FROM_C_nullsub_162
	.section .text.nullsub_162,"ax",@progbits
	.globl nullsub_162
	.type nullsub_162,@function
nullsub_162:
	ret
	int3
	int3
	.size nullsub_162, . - nullsub_162
.endif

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

.ifndef FROM_C_nullsub_163
	.section .text.nullsub_163,"ax",@progbits
	.globl nullsub_163
	.type nullsub_163,@function
nullsub_163:
	ret
	int3
	int3
	.size nullsub_163, . - nullsub_163
.endif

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

.ifndef FROM_C_nullsub_164
	.section .text.nullsub_164,"ax",@progbits
	.globl nullsub_164
	.type nullsub_164,@function
nullsub_164:
	ret
	int3
	int3
	.size nullsub_164, . - nullsub_164
.endif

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

.ifndef FROM_C_nullsub_165
	.section .text.nullsub_165,"ax",@progbits
	.globl nullsub_165
	.type nullsub_165,@function
nullsub_165:
	ret
	int3
	int3
	.size nullsub_165, . - nullsub_165
.endif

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

.ifndef FROM_C_nullsub_166
	.section .text.nullsub_166,"ax",@progbits
	.globl nullsub_166
	.type nullsub_166,@function
nullsub_166:
	ret
	int3
	int3
	.size nullsub_166, . - nullsub_166
.endif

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

.ifndef FROM_C_nullsub_167
	.section .text.nullsub_167,"ax",@progbits
	.globl nullsub_167
	.type nullsub_167,@function
nullsub_167:
	ret
	int3
	int3
	.size nullsub_167, . - nullsub_167
.endif

.ifndef FROM_C_sys_abort2
	.section .text.sys_abort2,"ax",@progbits
	.globl sys_abort2
	.type sys_abort2,@function
sys_abort2:
	mov rax, 463
	mov r10, rcx
	syscall
	ret
	.size sys_abort2, . - sys_abort2
.endif

.ifndef FROM_C_nullsub_168
	.section .text.nullsub_168,"ax",@progbits
	.globl nullsub_168
	.type nullsub_168,@function
nullsub_168:
	ret
	int3
	int3
	.size nullsub_168, . - nullsub_168
.endif

.ifndef FROM_C_thr_set_name
	.section .text.thr_set_name,"ax",@progbits
	.globl thr_set_name
	.type thr_set_name,@function
thr_set_name:
	mov rax, 464
	mov r10, rcx
	syscall
	ret
	.size thr_set_name, . - thr_set_name
.endif

.ifndef FROM_C_nullsub_169
	.section .text.nullsub_169,"ax",@progbits
	.globl nullsub_169
	.type nullsub_169,@function
nullsub_169:
	ret
	int3
	int3
	.size nullsub_169, . - nullsub_169
.endif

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

.ifndef FROM_C_nullsub_170
	.section .text.nullsub_170,"ax",@progbits
	.globl nullsub_170
	.type nullsub_170,@function
nullsub_170:
	ret
	int3
	int3
	.size nullsub_170, . - nullsub_170
.endif

.ifndef FROM_C_sctp_peeloff
	.section .text.sctp_peeloff,"ax",@progbits
	.globl sctp_peeloff
	.type sctp_peeloff,@function
sctp_peeloff:
	mov rax, 471
	mov r10, rcx
	syscall
	ret
	.size sctp_peeloff, . - sctp_peeloff
.endif

.ifndef FROM_C_nullsub_171
	.section .text.nullsub_171,"ax",@progbits
	.globl nullsub_171
	.type nullsub_171,@function
nullsub_171:
	ret
	int3
	int3
	.size nullsub_171, . - nullsub_171
.endif

.ifndef FROM_C_sctp_generic_sendmsg
	.section .text.sctp_generic_sendmsg,"ax",@progbits
	.globl sctp_generic_sendmsg
	.type sctp_generic_sendmsg,@function
sctp_generic_sendmsg:
	mov rax, 472
	mov r10, rcx
	syscall
	ret
	.size sctp_generic_sendmsg, . - sctp_generic_sendmsg
.endif

.ifndef FROM_C_nullsub_172
	.section .text.nullsub_172,"ax",@progbits
	.globl nullsub_172
	.type nullsub_172,@function
nullsub_172:
	ret
	int3
	int3
	.size nullsub_172, . - nullsub_172
.endif

.ifndef FROM_C_sctp_generic_sendmsg_iov
	.section .text.sctp_generic_sendmsg_iov,"ax",@progbits
	.globl sctp_generic_sendmsg_iov
	.type sctp_generic_sendmsg_iov,@function
sctp_generic_sendmsg_iov:
	mov rax, 473
	mov r10, rcx
	syscall
	ret
	.size sctp_generic_sendmsg_iov, . - sctp_generic_sendmsg_iov
.endif

.ifndef FROM_C_nullsub_173
	.section .text.nullsub_173,"ax",@progbits
	.globl nullsub_173
	.type nullsub_173,@function
nullsub_173:
	ret
	int3
	int3
	.size nullsub_173, . - nullsub_173
.endif

.ifndef FROM_C_sctp_generic_recvmsg
	.section .text.sctp_generic_recvmsg,"ax",@progbits
	.globl sctp_generic_recvmsg
	.type sctp_generic_recvmsg,@function
sctp_generic_recvmsg:
	mov rax, 474
	mov r10, rcx
	syscall
	ret
	.size sctp_generic_recvmsg, . - sctp_generic_recvmsg
.endif

.ifndef FROM_C_nullsub_174
	.section .text.nullsub_174,"ax",@progbits
	.globl nullsub_174
	.type nullsub_174,@function
nullsub_174:
	ret
	int3
	int3
	.size nullsub_174, . - nullsub_174
.endif

.ifndef FROM_C_thr_kill2
	.section .text.thr_kill2,"ax",@progbits
	.globl thr_kill2
	.type thr_kill2,@function
thr_kill2:
	mov rax, 481
	mov r10, rcx
	syscall
	ret
	.size thr_kill2, . - thr_kill2
.endif

.ifndef FROM_C_nullsub_175
	.section .text.nullsub_175,"ax",@progbits
	.globl nullsub_175
	.type nullsub_175,@function
nullsub_175:
	ret
	int3
	int3
	.size nullsub_175, . - nullsub_175
.endif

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

.ifndef FROM_C_nullsub_176
	.section .text.nullsub_176,"ax",@progbits
	.globl nullsub_176
	.type nullsub_176,@function
nullsub_176:
	ret
	int3
	int3
	.size nullsub_176, . - nullsub_176
.endif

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

.ifndef FROM_C_nullsub_177
	.section .text.nullsub_177,"ax",@progbits
	.globl nullsub_177
	.type nullsub_177,@function
nullsub_177:
	ret
	int3
	int3
	.size nullsub_177, . - nullsub_177
.endif

.ifndef FROM_C_sys_faccessat
	.section .text.sys_faccessat,"ax",@progbits
	.globl sys_faccessat
	.type sys_faccessat,@function
sys_faccessat:
	mov rax, 489
	mov r10, rcx
	syscall
	ret
	.size sys_faccessat, . - sys_faccessat
.endif

.ifndef FROM_C_nullsub_178
	.section .text.nullsub_178,"ax",@progbits
	.globl nullsub_178
	.type nullsub_178,@function
nullsub_178:
	ret
	int3
	int3
	.size nullsub_178, . - nullsub_178
.endif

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

.ifndef FROM_C_nullsub_179
	.section .text.nullsub_179,"ax",@progbits
	.globl nullsub_179
	.type nullsub_179,@function
nullsub_179:
	ret
	int3
	int3
	.size nullsub_179, . - nullsub_179
.endif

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

.ifndef FROM_C_nullsub_180
	.section .text.nullsub_180,"ax",@progbits
	.globl nullsub_180
	.type nullsub_180,@function
nullsub_180:
	ret
	int3
	int3
	.size nullsub_180, . - nullsub_180
.endif

.ifndef FROM_C_sys_fexecve
	.section .text.sys_fexecve,"ax",@progbits
	.globl sys_fexecve
	.type sys_fexecve,@function
sys_fexecve:
	mov rax, 492
	mov r10, rcx
	syscall
	ret
	.size sys_fexecve, . - sys_fexecve
.endif

.ifndef FROM_C_nullsub_181
	.section .text.nullsub_181,"ax",@progbits
	.globl nullsub_181
	.type nullsub_181,@function
nullsub_181:
	ret
	int3
	int3
	.size nullsub_181, . - nullsub_181
.endif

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

.ifndef FROM_C_nullsub_182
	.section .text.nullsub_182,"ax",@progbits
	.globl nullsub_182
	.type nullsub_182,@function
nullsub_182:
	ret
	int3
	int3
	.size nullsub_182, . - nullsub_182
.endif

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

.ifndef FROM_C_nullsub_183
	.section .text.nullsub_183,"ax",@progbits
	.globl nullsub_183
	.type nullsub_183,@function
nullsub_183:
	ret
	int3
	int3
	.size nullsub_183, . - nullsub_183
.endif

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

.ifndef FROM_C_nullsub_184
	.section .text.nullsub_184,"ax",@progbits
	.globl nullsub_184
	.type nullsub_184,@function
nullsub_184:
	ret
	int3
	int3
	.size nullsub_184, . - nullsub_184
.endif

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

.ifndef FROM_C_nullsub_185
	.section .text.nullsub_185,"ax",@progbits
	.globl nullsub_185
	.type nullsub_185,@function
nullsub_185:
	ret
	int3
	int3
	.size nullsub_185, . - nullsub_185
.endif

.ifndef FROM_C_sys_mkfifoat
	.section .text.sys_mkfifoat,"ax",@progbits
	.globl sys_mkfifoat
	.type sys_mkfifoat,@function
sys_mkfifoat:
	mov rax, 497
	mov r10, rcx
	syscall
	ret
	.size sys_mkfifoat, . - sys_mkfifoat
.endif

.ifndef FROM_C_nullsub_186
	.section .text.nullsub_186,"ax",@progbits
	.globl nullsub_186
	.type nullsub_186,@function
nullsub_186:
	ret
	int3
	int3
	.size nullsub_186, . - nullsub_186
.endif

.ifndef FROM_C_sys_mknodat
	.section .text.sys_mknodat,"ax",@progbits
	.globl sys_mknodat
	.type sys_mknodat,@function
sys_mknodat:
	mov rax, 498
	mov r10, rcx
	syscall
	ret
	.size sys_mknodat, . - sys_mknodat
.endif

.ifndef FROM_C_nullsub_187
	.section .text.nullsub_187,"ax",@progbits
	.globl nullsub_187
	.type nullsub_187,@function
nullsub_187:
	ret
	int3
	int3
	.size nullsub_187, . - nullsub_187
.endif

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

.ifndef FROM_C_nullsub_188
	.section .text.nullsub_188,"ax",@progbits
	.globl nullsub_188
	.type nullsub_188,@function
nullsub_188:
	ret
	int3
	int3
	.size nullsub_188, . - nullsub_188
.endif

.ifndef FROM_C_readlinkat
	.section .text.readlinkat,"ax",@progbits
	.globl readlinkat
	.type readlinkat,@function
readlinkat:
	mov rax, 500
	mov r10, rcx
	syscall
	ret
	.size readlinkat, . - readlinkat
.endif

.ifndef FROM_C_nullsub_189
	.section .text.nullsub_189,"ax",@progbits
	.globl nullsub_189
	.type nullsub_189,@function
nullsub_189:
	ret
	int3
	int3
	.size nullsub_189, . - nullsub_189
.endif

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

.ifndef FROM_C_nullsub_190
	.section .text.nullsub_190,"ax",@progbits
	.globl nullsub_190
	.type nullsub_190,@function
nullsub_190:
	ret
	int3
	int3
	.size nullsub_190, . - nullsub_190
.endif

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

.ifndef FROM_C_nullsub_191
	.section .text.nullsub_191,"ax",@progbits
	.globl nullsub_191
	.type nullsub_191,@function
nullsub_191:
	ret
	int3
	int3
	.size nullsub_191, . - nullsub_191
.endif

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

.ifndef FROM_C_nullsub_192
	.section .text.nullsub_192,"ax",@progbits
	.globl nullsub_192
	.type nullsub_192,@function
nullsub_192:
	ret
	int3
	int3
	.size nullsub_192, . - nullsub_192
.endif

.ifndef FROM_C_sys_posix_openpt
	.section .text.sys_posix_openpt,"ax",@progbits
	.globl sys_posix_openpt
	.type sys_posix_openpt,@function
sys_posix_openpt:
	mov rax, 504
	mov r10, rcx
	syscall
	ret
	.size sys_posix_openpt, . - sys_posix_openpt
.endif

.ifndef FROM_C_nullsub_193
	.section .text.nullsub_193,"ax",@progbits
	.globl nullsub_193
	.type nullsub_193,@function
nullsub_193:
	ret
	int3
	int3
	.size nullsub_193, . - nullsub_193
.endif

.ifndef FROM_C_gssd_syscall
	.section .text.gssd_syscall,"ax",@progbits
	.globl gssd_syscall
	.type gssd_syscall,@function
gssd_syscall:
	mov rax, 505
	mov r10, rcx
	syscall
	ret
	.size gssd_syscall, . - gssd_syscall
.endif

.ifndef FROM_C_nullsub_194
	.section .text.nullsub_194,"ax",@progbits
	.globl nullsub_194
	.type nullsub_194,@function
nullsub_194:
	ret
	int3
	int3
	.size nullsub_194, . - nullsub_194
.endif

.ifndef FROM_C_jail_get
	.section .text.jail_get,"ax",@progbits
	.globl jail_get
	.type jail_get,@function
jail_get:
	mov rax, 506
	mov r10, rcx
	syscall
	ret
	.size jail_get, . - jail_get
.endif

.ifndef FROM_C_nullsub_195
	.section .text.nullsub_195,"ax",@progbits
	.globl nullsub_195
	.type nullsub_195,@function
nullsub_195:
	ret
	int3
	int3
	.size nullsub_195, . - nullsub_195
.endif

.ifndef FROM_C_jail_set
	.section .text.jail_set,"ax",@progbits
	.globl jail_set
	.type jail_set,@function
jail_set:
	mov rax, 507
	mov r10, rcx
	syscall
	ret
	.size jail_set, . - jail_set
.endif

.ifndef FROM_C_nullsub_196
	.section .text.nullsub_196,"ax",@progbits
	.globl nullsub_196
	.type nullsub_196,@function
nullsub_196:
	ret
	int3
	int3
	.size nullsub_196, . - nullsub_196
.endif

.ifndef FROM_C_jail_remove
	.section .text.jail_remove,"ax",@progbits
	.globl jail_remove
	.type jail_remove,@function
jail_remove:
	mov rax, 508
	mov r10, rcx
	syscall
	ret
	.size jail_remove, . - jail_remove
.endif

.ifndef FROM_C_nullsub_197
	.section .text.nullsub_197,"ax",@progbits
	.globl nullsub_197
	.type nullsub_197,@function
nullsub_197:
	ret
	int3
	int3
	.size nullsub_197, . - nullsub_197
.endif

.ifndef FROM_C_sys_closefrom
	.section .text.sys_closefrom,"ax",@progbits
	.globl sys_closefrom
	.type sys_closefrom,@function
sys_closefrom:
	mov rax, 509
	mov r10, rcx
	syscall
	ret
	.size sys_closefrom, . - sys_closefrom
.endif

.ifndef FROM_C_nullsub_198
	.section .text.nullsub_198,"ax",@progbits
	.globl nullsub_198
	.type nullsub_198,@function
nullsub_198:
	ret
	int3
	int3
	.size nullsub_198, . - nullsub_198
.endif

.ifndef FROM_C_semctl
	.section .text.semctl,"ax",@progbits
	.globl semctl
	.type semctl,@function
semctl:
	mov rax, 510
	mov r10, rcx
	syscall
	ret
	.size semctl, . - semctl
.endif

.ifndef FROM_C_nullsub_199
	.section .text.nullsub_199,"ax",@progbits
	.globl nullsub_199
	.type nullsub_199,@function
nullsub_199:
	ret
	int3
	int3
	.size nullsub_199, . - nullsub_199
.endif

.ifndef FROM_C_msgctl
	.section .text.msgctl,"ax",@progbits
	.globl msgctl
	.type msgctl,@function
msgctl:
	mov rax, 511
	mov r10, rcx
	syscall
	ret
	.size msgctl, . - msgctl
.endif

.ifndef FROM_C_nullsub_200
	.section .text.nullsub_200,"ax",@progbits
	.globl nullsub_200
	.type nullsub_200,@function
nullsub_200:
	ret
	int3
	int3
	.size nullsub_200, . - nullsub_200
.endif

.ifndef FROM_C_shmctl
	.section .text.shmctl,"ax",@progbits
	.globl shmctl
	.type shmctl,@function
shmctl:
	mov rax, 512
	mov r10, rcx
	syscall
	ret
	.size shmctl, . - shmctl
.endif

.ifndef FROM_C_nullsub_201
	.section .text.nullsub_201,"ax",@progbits
	.globl nullsub_201
	.type nullsub_201,@function
nullsub_201:
	ret
	int3
	int3
	.size nullsub_201, . - nullsub_201
.endif

.ifndef FROM_C_lpathconf
	.section .text.lpathconf,"ax",@progbits
	.globl lpathconf
	.type lpathconf,@function
lpathconf:
	mov rax, 513
	mov r10, rcx
	syscall
	ret
	.size lpathconf, . - lpathconf
.endif

.ifndef FROM_C_nullsub_202
	.section .text.nullsub_202,"ax",@progbits
	.globl nullsub_202
	.type nullsub_202,@function
nullsub_202:
	ret
	int3
	int3
	.size nullsub_202, . - nullsub_202
.endif

.ifndef FROM_C___cap_rights_get
	.section .text.__cap_rights_get,"ax",@progbits
	.globl __cap_rights_get
	.type __cap_rights_get,@function
__cap_rights_get:
	mov rax, 515
	mov r10, rcx
	syscall
	ret
	.size __cap_rights_get, . - __cap_rights_get
.endif

.ifndef FROM_C_nullsub_203
	.section .text.nullsub_203,"ax",@progbits
	.globl nullsub_203
	.type nullsub_203,@function
nullsub_203:
	ret
	int3
	int3
	.size nullsub_203, . - nullsub_203
.endif

.ifndef FROM_C_cap_enter
	.section .text.cap_enter,"ax",@progbits
	.globl cap_enter
	.type cap_enter,@function
cap_enter:
	mov rax, 516
	mov r10, rcx
	syscall
	ret
	.size cap_enter, . - cap_enter
.endif

.ifndef FROM_C_nullsub_204
	.section .text.nullsub_204,"ax",@progbits
	.globl nullsub_204
	.type nullsub_204,@function
nullsub_204:
	ret
	int3
	int3
	.size nullsub_204, . - nullsub_204
.endif

.ifndef FROM_C_cap_getmode
	.section .text.cap_getmode,"ax",@progbits
	.globl cap_getmode
	.type cap_getmode,@function
cap_getmode:
	mov rax, 517
	mov r10, rcx
	syscall
	ret
	.size cap_getmode, . - cap_getmode
.endif

.ifndef FROM_C_nullsub_205
	.section .text.nullsub_205,"ax",@progbits
	.globl nullsub_205
	.type nullsub_205,@function
nullsub_205:
	ret
	int3
	int3
	.size nullsub_205, . - nullsub_205
.endif

.ifndef FROM_C_pdfork
	.section .text.pdfork,"ax",@progbits
	.globl pdfork
	.type pdfork,@function
pdfork:
	mov rax, 518
	mov r10, rcx
	syscall
	ret
	.size pdfork, . - pdfork
.endif

.ifndef FROM_C_nullsub_206
	.section .text.nullsub_206,"ax",@progbits
	.globl nullsub_206
	.type nullsub_206,@function
nullsub_206:
	ret
	int3
	int3
	.size nullsub_206, . - nullsub_206
.endif

.ifndef FROM_C_pdkill
	.section .text.pdkill,"ax",@progbits
	.globl pdkill
	.type pdkill,@function
pdkill:
	mov rax, 519
	mov r10, rcx
	syscall
	ret
	.size pdkill, . - pdkill
.endif

.ifndef FROM_C_nullsub_207
	.section .text.nullsub_207,"ax",@progbits
	.globl nullsub_207
	.type nullsub_207,@function
nullsub_207:
	ret
	int3
	int3
	.size nullsub_207, . - nullsub_207
.endif

.ifndef FROM_C_pdgetpid
	.section .text.pdgetpid,"ax",@progbits
	.globl pdgetpid
	.type pdgetpid,@function
pdgetpid:
	mov rax, 520
	mov r10, rcx
	syscall
	ret
	.size pdgetpid, . - pdgetpid
.endif

.ifndef FROM_C_nullsub_208
	.section .text.nullsub_208,"ax",@progbits
	.globl nullsub_208
	.type nullsub_208,@function
nullsub_208:
	ret
	int3
	int3
	.size nullsub_208, . - nullsub_208
.endif

.ifndef FROM_C_sys_getloginclass
	.section .text.sys_getloginclass,"ax",@progbits
	.globl sys_getloginclass
	.type sys_getloginclass,@function
sys_getloginclass:
	mov rax, 523
	mov r10, rcx
	syscall
	ret
	.size sys_getloginclass, . - sys_getloginclass
.endif

.ifndef FROM_C_nullsub_209
	.section .text.nullsub_209,"ax",@progbits
	.globl nullsub_209
	.type nullsub_209,@function
nullsub_209:
	ret
	int3
	int3
	.size nullsub_209, . - nullsub_209
.endif

.ifndef FROM_C_sys_setloginclass
	.section .text.sys_setloginclass,"ax",@progbits
	.globl sys_setloginclass
	.type sys_setloginclass,@function
sys_setloginclass:
	mov rax, 524
	mov r10, rcx
	syscall
	ret
	.size sys_setloginclass, . - sys_setloginclass
.endif

.ifndef FROM_C_nullsub_210
	.section .text.nullsub_210,"ax",@progbits
	.globl nullsub_210
	.type nullsub_210,@function
nullsub_210:
	ret
	int3
	int3
	.size nullsub_210, . - nullsub_210
.endif

.ifndef FROM_C_rctl_get_racct
	.section .text.rctl_get_racct,"ax",@progbits
	.globl rctl_get_racct
	.type rctl_get_racct,@function
rctl_get_racct:
	mov rax, 525
	mov r10, rcx
	syscall
	ret
	.size rctl_get_racct, . - rctl_get_racct
.endif

.ifndef FROM_C_nullsub_211
	.section .text.nullsub_211,"ax",@progbits
	.globl nullsub_211
	.type nullsub_211,@function
nullsub_211:
	ret
	int3
	int3
	.size nullsub_211, . - nullsub_211
.endif

.ifndef FROM_C_rctl_get_rules
	.section .text.rctl_get_rules,"ax",@progbits
	.globl rctl_get_rules
	.type rctl_get_rules,@function
rctl_get_rules:
	mov rax, 526
	mov r10, rcx
	syscall
	ret
	.size rctl_get_rules, . - rctl_get_rules
.endif

.ifndef FROM_C_nullsub_212
	.section .text.nullsub_212,"ax",@progbits
	.globl nullsub_212
	.type nullsub_212,@function
nullsub_212:
	ret
	int3
	int3
	.size nullsub_212, . - nullsub_212
.endif

.ifndef FROM_C_rctl_get_limits
	.section .text.rctl_get_limits,"ax",@progbits
	.globl rctl_get_limits
	.type rctl_get_limits,@function
rctl_get_limits:
	mov rax, 527
	mov r10, rcx
	syscall
	ret
	.size rctl_get_limits, . - rctl_get_limits
.endif

.ifndef FROM_C_nullsub_213
	.section .text.nullsub_213,"ax",@progbits
	.globl nullsub_213
	.type nullsub_213,@function
nullsub_213:
	ret
	int3
	int3
	.size nullsub_213, . - nullsub_213
.endif

.ifndef FROM_C_rctl_add_rule
	.section .text.rctl_add_rule,"ax",@progbits
	.globl rctl_add_rule
	.type rctl_add_rule,@function
rctl_add_rule:
	mov rax, 528
	mov r10, rcx
	syscall
	ret
	.size rctl_add_rule, . - rctl_add_rule
.endif

.ifndef FROM_C_nullsub_214
	.section .text.nullsub_214,"ax",@progbits
	.globl nullsub_214
	.type nullsub_214,@function
nullsub_214:
	ret
	int3
	int3
	.size nullsub_214, . - nullsub_214
.endif

.ifndef FROM_C_rctl_remove_rule
	.section .text.rctl_remove_rule,"ax",@progbits
	.globl rctl_remove_rule
	.type rctl_remove_rule,@function
rctl_remove_rule:
	mov rax, 529
	mov r10, rcx
	syscall
	ret
	.size rctl_remove_rule, . - rctl_remove_rule
.endif

.ifndef FROM_C_nullsub_215
	.section .text.nullsub_215,"ax",@progbits
	.globl nullsub_215
	.type nullsub_215,@function
nullsub_215:
	ret
	int3
	int3
	.size nullsub_215, . - nullsub_215
.endif

.ifndef FROM_C_sys_posix_fallocate
	.section .text.sys_posix_fallocate,"ax",@progbits
	.globl sys_posix_fallocate
	.type sys_posix_fallocate,@function
sys_posix_fallocate:
	mov rax, 530
	mov r10, rcx
	syscall
	ret
	.size sys_posix_fallocate, . - sys_posix_fallocate
.endif

.ifndef FROM_C_nullsub_216
	.section .text.nullsub_216,"ax",@progbits
	.globl nullsub_216
	.type nullsub_216,@function
nullsub_216:
	ret
	int3
	int3
	.size nullsub_216, . - nullsub_216
.endif

.ifndef FROM_C_sys_posix_fadvise
	.section .text.sys_posix_fadvise,"ax",@progbits
	.globl sys_posix_fadvise
	.type sys_posix_fadvise,@function
sys_posix_fadvise:
	mov rax, 531
	mov r10, rcx
	syscall
	ret
	.size sys_posix_fadvise, . - sys_posix_fadvise
.endif

.ifndef FROM_C_nullsub_217
	.section .text.nullsub_217,"ax",@progbits
	.globl nullsub_217
	.type nullsub_217,@function
nullsub_217:
	ret
	int3
	int3
	.size nullsub_217, . - nullsub_217
.endif

.ifndef FROM_C_sys_wait6
	.section .text.sys_wait6,"ax",@progbits
	.globl sys_wait6
	.type sys_wait6,@function
sys_wait6:
	mov rax, 532
	mov r10, rcx
	syscall
	ret
	.size sys_wait6, . - sys_wait6
.endif

.ifndef FROM_C_nullsub_218
	.section .text.nullsub_218,"ax",@progbits
	.globl nullsub_218
	.type nullsub_218,@function
nullsub_218:
	ret
	int3
	int3
	.size nullsub_218, . - nullsub_218
.endif

.ifndef FROM_C_cap_rights_limit
	.section .text.cap_rights_limit,"ax",@progbits
	.globl cap_rights_limit
	.type cap_rights_limit,@function
cap_rights_limit:
	mov rax, 533
	mov r10, rcx
	syscall
	ret
	.size cap_rights_limit, . - cap_rights_limit
.endif

.ifndef FROM_C_nullsub_219
	.section .text.nullsub_219,"ax",@progbits
	.globl nullsub_219
	.type nullsub_219,@function
nullsub_219:
	ret
	int3
	int3
	.size nullsub_219, . - nullsub_219
.endif

.ifndef FROM_C_cap_ioctls_limit
	.section .text.cap_ioctls_limit,"ax",@progbits
	.globl cap_ioctls_limit
	.type cap_ioctls_limit,@function
cap_ioctls_limit:
	mov rax, 534
	mov r10, rcx
	syscall
	ret
	.size cap_ioctls_limit, . - cap_ioctls_limit
.endif

.ifndef FROM_C_nullsub_220
	.section .text.nullsub_220,"ax",@progbits
	.globl nullsub_220
	.type nullsub_220,@function
nullsub_220:
	ret
	int3
	int3
	.size nullsub_220, . - nullsub_220
.endif

.ifndef FROM_C_cap_ioctls_get
	.section .text.cap_ioctls_get,"ax",@progbits
	.globl cap_ioctls_get
	.type cap_ioctls_get,@function
cap_ioctls_get:
	mov rax, 535
	mov r10, rcx
	syscall
	ret
	.size cap_ioctls_get, . - cap_ioctls_get
.endif

.ifndef FROM_C_nullsub_221
	.section .text.nullsub_221,"ax",@progbits
	.globl nullsub_221
	.type nullsub_221,@function
nullsub_221:
	ret
	int3
	int3
	.size nullsub_221, . - nullsub_221
.endif

.ifndef FROM_C_cap_fcntls_limit
	.section .text.cap_fcntls_limit,"ax",@progbits
	.globl cap_fcntls_limit
	.type cap_fcntls_limit,@function
cap_fcntls_limit:
	mov rax, 536
	mov r10, rcx
	syscall
	ret
	.size cap_fcntls_limit, . - cap_fcntls_limit
.endif

.ifndef FROM_C_nullsub_222
	.section .text.nullsub_222,"ax",@progbits
	.globl nullsub_222
	.type nullsub_222,@function
nullsub_222:
	ret
	int3
	int3
	.size nullsub_222, . - nullsub_222
.endif

.ifndef FROM_C_cap_fcntls_get
	.section .text.cap_fcntls_get,"ax",@progbits
	.globl cap_fcntls_get
	.type cap_fcntls_get,@function
cap_fcntls_get:
	mov rax, 537
	mov r10, rcx
	syscall
	ret
	.size cap_fcntls_get, . - cap_fcntls_get
.endif

.ifndef FROM_C_nullsub_223
	.section .text.nullsub_223,"ax",@progbits
	.globl nullsub_223
	.type nullsub_223,@function
nullsub_223:
	ret
	int3
	int3
	.size nullsub_223, . - nullsub_223
.endif

.ifndef FROM_C_sys_bindat
	.section .text.sys_bindat,"ax",@progbits
	.globl sys_bindat
	.type sys_bindat,@function
sys_bindat:
	mov rax, 538
	mov r10, rcx
	syscall
	ret
	.size sys_bindat, . - sys_bindat
.endif

.ifndef FROM_C_nullsub_224
	.section .text.nullsub_224,"ax",@progbits
	.globl nullsub_224
	.type nullsub_224,@function
nullsub_224:
	ret
	int3
	int3
	.size nullsub_224, . - nullsub_224
.endif

.ifndef FROM_C_sys_connectat
	.section .text.sys_connectat,"ax",@progbits
	.globl sys_connectat
	.type sys_connectat,@function
sys_connectat:
	mov rax, 539
	mov r10, rcx
	syscall
	ret
	.size sys_connectat, . - sys_connectat
.endif

.ifndef FROM_C_nullsub_225
	.section .text.nullsub_225,"ax",@progbits
	.globl nullsub_225
	.type nullsub_225,@function
nullsub_225:
	ret
	int3
	int3
	.size nullsub_225, . - nullsub_225
.endif

.ifndef FROM_C_sys_chflagsat
	.section .text.sys_chflagsat,"ax",@progbits
	.globl sys_chflagsat
	.type sys_chflagsat,@function
sys_chflagsat:
	mov rax, 540
	mov r10, rcx
	syscall
	ret
	.size sys_chflagsat, . - sys_chflagsat
.endif

.ifndef FROM_C_nullsub_226
	.section .text.nullsub_226,"ax",@progbits
	.globl nullsub_226
	.type nullsub_226,@function
nullsub_226:
	ret
	int3
	int3
	.size nullsub_226, . - nullsub_226
.endif

.ifndef FROM_C_aio_mlock
	.section .text.aio_mlock,"ax",@progbits
	.globl aio_mlock
	.type aio_mlock,@function
aio_mlock:
	mov rax, 543
	mov r10, rcx
	syscall
	ret
	.size aio_mlock, . - aio_mlock
.endif

.ifndef FROM_C_nullsub_227
	.section .text.nullsub_227,"ax",@progbits
	.globl nullsub_227
	.type nullsub_227,@function
nullsub_227:
	ret
	int3
	int3
	.size nullsub_227, . - nullsub_227
.endif

.ifndef FROM_C_procctl
	.section .text.procctl,"ax",@progbits
	.globl procctl
	.type procctl,@function
procctl:
	mov rax, 544
	mov r10, rcx
	syscall
	ret
	.size procctl, . - procctl
.endif

.ifndef FROM_C_nullsub_228
	.section .text.nullsub_228,"ax",@progbits
	.globl nullsub_228
	.type nullsub_228,@function
nullsub_228:
	ret
	int3
	int3
	.size nullsub_228, . - nullsub_228
.endif

.ifndef FROM_C_sys_ppoll
	.section .text.sys_ppoll,"ax",@progbits
	.globl sys_ppoll
	.type sys_ppoll,@function
sys_ppoll:
	mov rax, 545
	mov r10, rcx
	syscall
	ret
	.size sys_ppoll, . - sys_ppoll
.endif

.ifndef FROM_C_nullsub_229
	.section .text.nullsub_229,"ax",@progbits
	.globl nullsub_229
	.type nullsub_229,@function
nullsub_229:
	ret
	int3
	int3
	.size nullsub_229, . - nullsub_229
.endif

.ifndef FROM_C_sys_futimens
	.section .text.sys_futimens,"ax",@progbits
	.globl sys_futimens
	.type sys_futimens,@function
sys_futimens:
	mov rax, 546
	mov r10, rcx
	syscall
	ret
	.size sys_futimens, . - sys_futimens
.endif

.ifndef FROM_C_nullsub_230
	.section .text.nullsub_230,"ax",@progbits
	.globl nullsub_230
	.type nullsub_230,@function
nullsub_230:
	ret
	int3
	int3
	.size nullsub_230, . - nullsub_230
.endif

.ifndef FROM_C_sys_utimensat
	.section .text.sys_utimensat,"ax",@progbits
	.globl sys_utimensat
	.type sys_utimensat,@function
sys_utimensat:
	mov rax, 547
	mov r10, rcx
	syscall
	ret
	.size sys_utimensat, . - sys_utimensat
.endif

.ifndef FROM_C_nullsub_231
	.section .text.nullsub_231,"ax",@progbits
	.globl nullsub_231
	.type nullsub_231,@function
nullsub_231:
	ret
	int3
	int3
	.size nullsub_231, . - nullsub_231
.endif

.ifndef FROM_C_numa_getaffinity
	.section .text.numa_getaffinity,"ax",@progbits
	.globl numa_getaffinity
	.type numa_getaffinity,@function
numa_getaffinity:
	mov rax, 548
	mov r10, rcx
	syscall
	ret
	.size numa_getaffinity, . - numa_getaffinity
.endif

.ifndef FROM_C_nullsub_232
	.section .text.nullsub_232,"ax",@progbits
	.globl nullsub_232
	.type nullsub_232,@function
nullsub_232:
	ret
	int3
	int3
	.size nullsub_232, . - nullsub_232
.endif

.ifndef FROM_C_numa_setaffinity
	.section .text.numa_setaffinity,"ax",@progbits
	.globl numa_setaffinity
	.type numa_setaffinity,@function
numa_setaffinity:
	mov rax, 549
	mov r10, rcx
	syscall
	ret
	.size numa_setaffinity, . - numa_setaffinity
.endif

.ifndef FROM_C_nullsub_233
	.section .text.nullsub_233,"ax",@progbits
	.globl nullsub_233
	.type nullsub_233,@function
nullsub_233:
	ret
	int3
	int3
	.size nullsub_233, . - nullsub_233
.endif

.ifndef FROM_C_nullsub_234
	.section .text.nullsub_234,"ax",@progbits
	.globl nullsub_234
	.type nullsub_234,@function
nullsub_234:
	ret
	int3
	.size nullsub_234, . - nullsub_234
.endif

.ifndef FROM_C___dlerror
	.section .text.__dlerror,"ax",@progbits
	.globl __dlerror
	.type __dlerror,@function
__dlerror:
	mov edi, dword ptr [rip + g_dlerrno]
	test edi, edi
	je .La0ab5
	mov rax, qword ptr [rip + _Strerror]
	xor esi, esi
	jmp rax
.La0ab5:
	xor eax, eax
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size __dlerror, . - __dlerror
.endif
