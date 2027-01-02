// The exact code of loader/kernel_access.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Takes the kernel read/write pipes and sockets and picks kernel offsets for the firmware.
.ifndef FROM_C_init_kernel_access
	.section .text.init_kernel_access,"ax",@progbits
	.globl init_kernel_access
	.type init_kernel_access,@function
init_kernel_access:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rcx, qword ptr [rdi + 16]
	mov edx, dword ptr [rcx]
	mov dword ptr [rip + kernel_rw_master_socket], edx
	mov eax, 4294967287
	test edx, edx
	js .L2b80
	mov ecx, dword ptr [rcx + 4]
	mov dword ptr [rip + kernel_rw_victim_socket], ecx
	test ecx, ecx
	js .L2b80
	mov rcx, qword ptr [rdi + 8]
	mov edx, dword ptr [rcx]
	mov dword ptr [rip + kernel_rw_read_pipe], edx
	test edx, edx
	js .L2b80
	mov ecx, dword ptr [rcx + 4]
	mov dword ptr [rip + kernel_rw_write_pipe], ecx
	test ecx, ecx
	js .L2b80
	mov rcx, qword ptr [rdi + 24]
	mov qword ptr [rip + kernel_write_primitive_address], rcx
	mov eax, 4294967282
	test rcx, rcx
	je .L2b80
	mov rcx, qword ptr [rdi + 32]
	lea rbx, [rip + kernel_data_base]
	mov qword ptr [rbx], rcx
	test rcx, rcx
	je .L2b80
	mov qword ptr [rbp - 32], 0
	xor r14d, r14d
	lea rcx, [rbp - 32]
	mov edi, 649
	mov esi, 2
	mov edx, 8
	xor eax, eax
	.byte 0x67,0xe8,0x30,0xe2,0xff,0xff
	test rax, rax
	jne .L2177
	mov rax, qword ptr [rbp - 32]
	test rax, rax
	je .L2177
	movzx r14d, word ptr [rax + 22]
	shl r14d, 16
.L2177:
	mov eax, 4294967218
	cmp r14d, 123797503
	jg .L2204
	cmp r14d, 52428799
	jle .L2264
	cmp r14d, 84934655
	jle .L23a7
	cmp r14d, 117440511
	jg .L2456
	cmp r14d, 100663295
	jle .L28b1
	cmp r14d, 100663296
	je .L21d8
	cmp r14d, 100794368
	je .L21d8
	cmp r14d, 105906176
	jne .L2b80
.L21d8:
	mov ecx, 744
	mov edx, 464
	mov r8d, 33265352
	mov esi, 108655888
	mov edi, 106522860
	mov r10d, 42376480
	mov r9, -12976128
	jmp .L29ae
.L2204:
	cmp r14d, 291504127
	jle .L22c8
	cmp r14d, 322961407
	jle .L23ed
	cmp r14d, 337641471
	jg .L248f
	cmp r14d, 325058559
	jle .L28f3
	cmp r14d, 325058560
	je .L2b96
	cmp r14d, 335544320
	je .L2987
	cmp r14d, 336592896
	je .L2987
	jmp .L2b80
.L2264:
	cmp r14d, 33554431
	jg .L231b
	mov esi, 106321216
	mov edi, 103026804
	mov r9, -28573696
	cmp r14d, 17825791
	jle .L24c8
	cmp r14d, 17956863
	jle .L2717
	cmp r14d, 17956864
	je .L272d
	cmp r14d, 18022400
	je .L272d
	cmp r14d, 18087936
	je .L272d
	jmp .L2b80
.L22c8:
	cmp r14d, 157286399
	jg .L2361
	cmp r14d, 140509183
	jle .L250a
	cmp r14d, 151322623
	jle .L2748
	cmp r14d, 151322624
	je .L2605
	cmp r14d, 153092096
	je .L2605
	cmp r14d, 155189248
	je .L2605
	jmp .L2b80
.L231b:
	cmp r14d, 36700159
	jle .L2536
	cmp r14d, 40894463
	jle .L27a9
	cmp r14d, 40894464
	je .L27bf
	cmp r14d, 50331648
	je .L25b1
	cmp r14d, 51380224
	je .L25b1
	jmp .L2b80
.L2361:
	cmp r14d, 272629759
	jle .L2562
	cmp r14d, 285212671
	jle .L27eb
	cmp r14d, 285212672
	je .L2631
	cmp r14d, 287309824
	je .L2631
	cmp r14d, 289406976
	je .L2631
	jmp .L2b80
.L23a7:
	cmp r14d, 67305471
	jle .L258e
	cmp r14d, 72417279
	jle .L282d
	cmp r14d, 72417280
	je .L2843
	cmp r14d, 83886080
	je .L28c7
	cmp r14d, 84017152
	je .L28c7
	jmp .L2b80
.L23ed:
	cmp r14d, 306184191
	jle .L25dd
	cmp r14d, 309329919
	jle .L286f
	cmp r14d, 309329920
	je .L2885
	cmp r14d, 318767104
	je .L242a
	cmp r14d, 320864256
	jne .L2b80
.L242a:
	mov ecx, 744
	mov edx, 464
	mov r8d, 34177512
	mov esi, 51590416
	mov edi, 14258276
	mov r10d, 42753536
	mov r9, -13303808
	jmp .L29ae
.L2456:
	cmp r14d, 119537663
	jle .L2932
	cmp r14d, 119537664
	je .L2948
	cmp r14d, 121634816
	je .L2948
	cmp r14d, 123731968
	je .L2948
	jmp .L2b80
.L248f:
	cmp r14d, 337838079
	jle .L2971
	cmp r14d, 337838080
	je .L2987
	cmp r14d, 339738624
	je .L2987
	cmp r14d, 339869696
	je .L2987
	jmp .L2b80
.L24c8:
	mov ecx, 704
	mov edx, 448
	mov r8d, 30856312
	mov r10d, 40705016
	cmp r14d, 16908287
	jg .L265d
	cmp r14d, 16777216
	je .L29ae
	cmp r14d, 16842752
	je .L29ae
	jmp .L2b80
.L250a:
	cmp r14d, 136314879
	jg .L267c
	cmp r14d, 123797504
	je .L2948
	cmp r14d, 134217728
	je .L277d
	jmp .L2b80
.L2536:
	cmp r14d, 35979263
	jg .L269b
	cmp r14d, 33554432
	je .L27bf
	cmp r14d, 35651584
	je .L27bf
	jmp .L2b80
.L2562:
	cmp r14d, 268500991
	jg .L26ba
	cmp r14d, 157286400
	je .L2605
	cmp r14d, 268435456
	je .L2801
	jmp .L2b80
.L258e:
	cmp r14d, 67108863
	jg .L26d9
	cmp r14d, 52428800
	je .L25b1
	cmp r14d, 52494336
	jne .L2b80
.L25b1:
	mov ecx, 736
	mov edx, 456
	mov r8d, 31397496
	mov esi, 108704960
	mov edi, 105276532
	mov r10d, 41344088
	mov r9, -12386304
	jmp .L29ae
.L25dd:
	cmp r14d, 302120959
	jg .L26f8
	cmp r14d, 291504128
	je .L2631
	cmp r14d, 301989888
	je .L2885
	jmp .L2b80
.L2605:
	mov ecx, 744
	mov edx, 464
	mov r8d, 32921368
	mov esi, 50181392
	mov edi, 14102628
.L261f:
	mov r10d, 41246032
	mov r9, -13238272
	jmp .L29ae
.L2631:
	mov ecx, 744
	mov edx, 464
	mov r8d, 34035480
	mov esi, 51082512
	mov edi, 14205028
	mov r10d, 42425712
	mov r9, -13828096
	jmp .L29ae
.L265d:
	cmp r14d, 16908288
	je .L29ae
	cmp r14d, 17104896
	je .L272d
	jmp .L2b80
.L267c:
	cmp r14d, 136314880
	je .L277d
	cmp r14d, 138412032
	je .L277d
	jmp .L2b80
.L269b:
	cmp r14d, 35979264
	je .L27bf
	cmp r14d, 36044800
	je .L27bf
	jmp .L2b80
.L26ba:
	cmp r14d, 268500992
	je .L2801
	cmp r14d, 270532608
	je .L2801
	jmp .L2b80
.L26d9:
	cmp r14d, 67108864
	je .L2843
	cmp r14d, 67239936
	je .L2843
	jmp .L2b80
.L26f8:
	cmp r14d, 302120960
	je .L2885
	cmp r14d, 304087040
	je .L2885
	jmp .L2b80
.L2717:
	cmp r14d, 17825792
	je .L272d
	cmp r14d, 17891328
	jne .L2b80
.L272d:
	mov ecx, 736
	mov edx, 456
	mov r8d, 30856327
	mov r10d, 40705048
	jmp .L29ae
.L2748:
	cmp r14d, 140509184
	je .L277d
	cmp r14d, 150994944
	jne .L2b80
	mov ecx, 744
	mov edx, 464
	mov r8d, 32921368
	mov esi, 50181392
	mov edi, 14098532
	jmp .L261f
.L277d:
	mov ecx, 744
	mov edx, 464
	mov r8d, 33183512
	mov esi, 51361040
	mov edi, 11284580
	mov r10d, 42425680
	mov r9, -13041664
	jmp .L29ae
.L27a9:
	cmp r14d, 36700160
	je .L27bf
	cmp r14d, 38797312
	jne .L2b80
.L27bf:
	mov ecx, 736
	mov edx, 456
	mov r8d, 31003768
	mov esi, 108082368
	mov edi, 104731252
	mov r10d, 40901672
	mov r9, -28835840
	jmp .L29ae
.L27eb:
	cmp r14d, 272629760
	je .L2801
	cmp r14d, 274726912
	jne .L2b80
.L2801:
	mov ecx, 744
	mov edx, 464
	mov r8d, 32921368
	mov esi, 49952016
	mov edi, 14127204
	mov r10d, 41311600
	mov r9, -13369344
	jmp .L29ae
.L282d:
	cmp r14d, 67305472
	je .L2843
	cmp r14d, 72351744
	jne .L2b80
.L2843:
	mov ecx, 736
	mov edx, 456
	mov r8d, 31889016
	mov esi, 107902144
	mov edi, 105931892
	mov r10d, 41868472
	mov r9, -12582912
	jmp .L29ae
.L286f:
	cmp r14d, 306184192
	je .L2885
	cmp r14d, 308281344
	jne .L2b80
.L2885:
	mov ecx, 744
	mov edx, 464
	mov r8d, 34035688
	mov esi, 51213584
	mov edi, 14168164
	mov r10d, 42491392
	mov r9, -13959168
	jmp .L29ae
.L28b1:
	cmp r14d, 84934656
	je .L28c7
	cmp r14d, 89128960
	jne .L2b80
.L28c7:
	mov ecx, 736
	mov edx, 456
	mov r8d, 33134280
	mov esi, 109393168
	mov edi, 107243244
	mov r10d, 43113728
	mov r9, -12845056
	jmp .L29ae
.L28f3:
	cmp r14d, 322961408
	je .L2909
	cmp r14d, 323092480
	jne .L2b80
.L2909:
	mov ecx, 744
	mov edx, 464
	mov r8d, 34177512
	mov esi, 51606800
	mov edi, 14258276
	mov r10d, 42770048
	mov r9, -13303808
	jmp .L29ae
.L2932:
	cmp r14d, 117440512
	je .L2948
	cmp r14d, 117506048
	jne .L2b80
.L2948:
	mov ecx, 744
	mov edx, 464
	mov r8d, 33183512
	mov esi, 51148048
	mov edi, 11305060
	mov r10d, 42310992
	mov r9, -12910592
	jmp .L29ae
.L2971:
	cmp r14d, 337641472
	je .L2987
	cmp r14d, 337772544
	jne .L2b80
.L2987:
	mov ecx, 744
	mov edx, 464
	mov r8d, 34244728
	mov esi, 51754256
	mov edi, 14303332
	mov r10d, 42835616
	mov r9, -13500416
.L29ae:
	mov rax, qword ptr [rbx]
	add r9, rax
	lea r11, [rip + kernel_access_data_3687440]
	mov qword ptr [r11], r9
	add r10, rax
	lea r9, [rip + kernel_process_list_address]
	mov qword ptr [r9], r10
	lea r9, [rax + rdi]
	lea r10, [rip + kernel_access_data_3687468]
	mov qword ptr [r10], r9
	add rsi, rax
	lea r9, [rip + kernel_root_vnode_address]
	mov qword ptr [r9], rsi
	add r8, rax
	lea rsi, [rip + kernel_access_data_3687490]
	mov qword ptr [rsi], r8
	lea rsi, [rip + process_memory_map_offset]
	mov qword ptr [rsi], rdx
	lea r14, [rip + kernel_page_map_address]
	mov qword ptr [r14], rcx
	lea rcx, [rax + rdi + 9]
	lea rdx, [rip + kernel_access_data_3687488]
	mov qword ptr [rdx], rcx
	lea rcx, [rax + rdi + 36]
	lea rdx, [rip + kernel_access_data_3687480]
	mov qword ptr [rdx], rcx
	lea rax, [rax + rdi + 140]
	lea rcx, [rip + kernel_access_data_3687478]
	mov qword ptr [rcx], rax
	mov qword ptr [rbp - 40], 0
	mov qword ptr [rbp - 32], 0
	xor ebx, ebx
	xor edi, edi
	call find_kernel_process
	test rax, rax
	je .L2a76
	add rax, 64
	lea rsi, [rbp - 32]
	mov edx, 8
	mov rdi, rax
	call read_kernel_memory
	test eax, eax
	jne .L2a74
	mov rbx, qword ptr [rbp - 32]
	jmp .L2a76
.L2a74:
	xor ebx, ebx
.L2a76:
	test rbx, rbx
	je .L2a9a
	add rbx, 48
	lea rsi, [rbp - 40]
	mov edx, 8
	mov rdi, rbx
	call read_kernel_memory
	test eax, eax
	jne .L2a9a
	mov rax, qword ptr [rbp - 40]
	jmp .L2a9c
.L2a9a:
	xor eax, eax
.L2a9c:
	lea rcx, [rip + kernel_access_data_3687470]
	mov qword ptr [rcx], rax
	xor ebx, ebx
	xor edi, edi
	call find_kernel_process
	test rax, rax
	je .L2b0d
	add rax, 512
	lea rsi, [rbp - 32]
	mov edx, 8
	mov rdi, rax
	call read_kernel_memory
	test eax, eax
	jne .L2b0b
	mov rax, qword ptr [rbp - 32]
	mov rcx, qword ptr [r14]
	lea rdi, [rax + rcx + 32]
	lea rsi, [rbp - 40]
	mov edx, 8
	call read_kernel_memory
	test eax, eax
	jne .L2b0b
	mov rax, qword ptr [rbp - 32]
	mov rcx, qword ptr [r14]
	lea rdi, [rax + rcx + 40]
	lea rsi, [rbp - 48]
	mov edx, 8
	call read_kernel_memory
	test eax, eax
	je .L2b89
.L2b0b:
	xor ebx, ebx
.L2b0d:
	mov eax, 4294967218
	lea rcx, [rip + kernel_direct_map_base]
	mov qword ptr [rcx], rbx
	test rbx, rbx
	je .L2b80
	lea rdi, [rip + aError_0]
	lea rbx, [rbp - 32]
	mov rsi, rbx
	.byte 0x67,0xe8,0x5b,0xdd,0xff,0xff
	mov edi, 4294967295
	mov esi, 1
	mov rdx, rbx
	call resolve_nid_in_process
	mov qword ptr [rip + kernel_copy_function], rax
	test rax, rax
	jne .L2b7e
	lea rdx, [rip + aError_0]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0x66,0x00,0x00,0x00
	mov rcx, rax
	mov eax, 4294967295
	mov qword ptr [rip + kernel_copy_function], rcx
	test rcx, rcx
	je .L2b80
.L2b7e:
	xor eax, eax
.L2b80:
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
.L2b89:
	mov rbx, qword ptr [rbp - 40]
	sub rbx, qword ptr [rbp - 48]
	jmp .L2b0d
.L2b96:
	mov ecx, 744
	mov edx, 464
	mov r8d, 34177576
	mov esi, 51688720
	mov edi, 14270564
	mov r10d, 42770048
	mov r9, -13369344
	jmp .L29ae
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
	.size init_kernel_access, . - init_kernel_access
.endif

// Copies user data into a kernel address through the corrupted socket and pipe pair.
.ifndef FROM_C_write_kernel_memory
	.section .text.write_kernel_memory,"ax",@progbits
	.globl write_kernel_memory
	.type write_kernel_memory,@function
write_kernel_memory:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 48], xmm0
	mov dword ptr [rbp - 32], 0
	test rsi, rsi
	setne al
	test rdi, rdi
	setne cl
	and cl, al
	test rdx, rdx
	setne al
	test cl, al
	je .L2c7f
	mov qword ptr [rbp - 36], 1073741824
	mov rax, qword ptr [rip + kernel_write_primitive_address]
	vmovaps xmmword ptr [rbp - 80], xmm0
	mov dword ptr [rbp - 64], 0
	mov rcx, rax
	shr rcx, 48
	jne .L2ca2
.L2c69:
	mov rax, qword ptr [rip + kernel_copy_function]
	test rax, rax
	je .L2cdb
	call rax
	mov dword ptr [rax], 14
	jmp .L2cdb
.L2c7f:
	mov rcx, qword ptr [rip + kernel_copy_function]
	mov eax, 4294967295
	test rcx, rcx
	je .L2ce0
	call rcx
	mov rcx, rax
	mov eax, 4294967295
	mov dword ptr [rcx], 22
	jmp .L2ce0
.L2ca2:
	mov r15, rsi
	mov r14, rdi
	mov rbx, rdx
	mov qword ptr [rbp - 80], rax
	mov esi, dword ptr [rip + kernel_rw_master_socket]
	lea r8, [rbp - 80]
	mov edi, 105
	mov r9d, 20
	mov edx, 41
	mov ecx, 46
	xor eax, eax
	.byte 0x67,0xe8,0xba,0xd6,0xff,0xff
	test rax, rax
	je .L2ceb
.L2cdb:
	mov eax, 4294967295
.L2ce0:
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L2ceb:
	mov esi, dword ptr [rip + kernel_rw_victim_socket]
	lea r8, [rbp - 48]
	mov edi, 105
	mov r9d, 20
	mov edx, 41
	mov ecx, 46
	xor eax, eax
	.byte 0x67,0xe8,0x7e,0xd6,0xff,0xff
	mov rcx, rax
	mov eax, 4294967295
	test rcx, rcx
	jne .L2ce0
	movabs rcx, 281474976710656
	mov dword ptr [rbp - 48], 1073741824
	mov qword ptr [rbp - 44], r15
	mov qword ptr [rbp - 36], 0
	mov rax, qword ptr [rip + kernel_write_primitive_address]
	add rax, 12
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	mov dword ptr [rbp - 64], 0
	cmp rax, rcx
	jb .L2c69
	mov qword ptr [rbp - 80], rax
	mov esi, dword ptr [rip + kernel_rw_master_socket]
	lea r8, [rbp - 80]
	mov edi, 105
	mov r9d, 20
	mov edx, 41
	mov ecx, 46
	xor eax, eax
	.byte 0x67,0xe8,0x05,0xd6,0xff,0xff
	test rax, rax
	jne .L2cdb
	mov esi, dword ptr [rip + kernel_rw_victim_socket]
	lea r8, [rbp - 48]
	mov edi, 105
	mov r9d, 20
	mov edx, 41
	mov ecx, 46
	xor eax, eax
	.byte 0x67,0xe8,0xd5,0xd5,0xff,0xff
	test rax, rax
	mov eax, 4294967295
	jne .L2ce0
	mov esi, dword ptr [rip + kernel_rw_write_pipe]
	mov edi, 4
	mov rdx, r14
	mov rcx, rbx
	xor eax, eax
	.byte 0x67,0xe8,0xae,0xd5,0xff,0xff
	sar rax, 63
	jmp .L2ce0
	int3
	int3
	int3
	int3
	int3
	.size write_kernel_memory, . - write_kernel_memory
.endif

// Copies data from a kernel address into a user buffer through the socket and pipe pair.
.ifndef FROM_C_read_kernel_memory
	.section .text.read_kernel_memory,"ax",@progbits
	.globl read_kernel_memory
	.type read_kernel_memory,@function
read_kernel_memory:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 48], xmm0
	mov dword ptr [rbp - 32], 0
	test rdi, rdi
	setne al
	test rsi, rsi
	setne cl
	and cl, al
	test rdx, rdx
	setne al
	test cl, al
	je .L2e65
	movabs rax, 4611686019501129728
	mov qword ptr [rbp - 48], rax
	mov rax, qword ptr [rip + kernel_write_primitive_address]
	vmovaps xmmword ptr [rbp - 80], xmm0
	mov dword ptr [rbp - 64], 0
	mov rcx, rax
	shr rcx, 48
	jne .L2e88
.L2e4f:
	mov rax, qword ptr [rip + kernel_copy_function]
	test rax, rax
	je .L2ec1
	call rax
	mov dword ptr [rax], 14
	jmp .L2ec1
.L2e65:
	mov rcx, qword ptr [rip + kernel_copy_function]
	mov eax, 4294967295
	test rcx, rcx
	je .L2ec6
	call rcx
	mov rcx, rax
	mov eax, 4294967295
	mov dword ptr [rcx], 22
	jmp .L2ec6
.L2e88:
	mov r15, rdi
	mov r14, rsi
	mov rbx, rdx
	mov qword ptr [rbp - 80], rax
	mov esi, dword ptr [rip + kernel_rw_master_socket]
	lea r8, [rbp - 80]
	mov edi, 105
	mov r9d, 20
	mov edx, 41
	mov ecx, 46
	xor eax, eax
	.byte 0x67,0xe8,0xd4,0xd4,0xff,0xff
	test rax, rax
	je .L2ed1
.L2ec1:
	mov eax, 4294967295
.L2ec6:
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L2ed1:
	mov esi, dword ptr [rip + kernel_rw_victim_socket]
	lea r8, [rbp - 48]
	mov edi, 105
	mov r9d, 20
	mov edx, 41
	mov ecx, 46
	xor eax, eax
	.byte 0x67,0xe8,0x98,0xd4,0xff,0xff
	mov rcx, rax
	mov eax, 4294967295
	test rcx, rcx
	jne .L2ec6
	movabs rcx, 281474976710656
	mov dword ptr [rbp - 48], 1073741824
	mov qword ptr [rbp - 44], r15
	mov qword ptr [rbp - 36], 0
	mov rax, qword ptr [rip + kernel_write_primitive_address]
	add rax, 12
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	mov dword ptr [rbp - 64], 0
	cmp rax, rcx
	jb .L2e4f
	mov qword ptr [rbp - 80], rax
	mov esi, dword ptr [rip + kernel_rw_master_socket]
	lea r8, [rbp - 80]
	mov edi, 105
	mov r9d, 20
	mov edx, 41
	mov ecx, 46
	xor eax, eax
	.byte 0x67,0xe8,0x1f,0xd4,0xff,0xff
	test rax, rax
	jne .L2ec1
	mov esi, dword ptr [rip + kernel_rw_victim_socket]
	lea r8, [rbp - 48]
	mov edi, 105
	mov r9d, 20
	mov edx, 41
	mov ecx, 46
	xor eax, eax
	.byte 0x67,0xe8,0xef,0xd3,0xff,0xff
	test rax, rax
	mov eax, 4294967295
	jne .L2ec6
	mov esi, dword ptr [rip + kernel_rw_read_pipe]
	mov edi, 3
	mov rdx, r14
	mov rcx, rbx
	xor eax, eax
	.byte 0x67,0xe8,0xc8,0xd3,0xff,0xff
	sar rax, 63
	jmp .L2ec6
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
	int3
	.size read_kernel_memory, . - read_kernel_memory
.endif

// Unsure: reads and returns one 8 byte pointer from a fixed kernel data address.
.ifndef FROM_C_read_kernel_root_vnode
	.section .text.read_kernel_root_vnode,"ax",@progbits
	.globl read_kernel_root_vnode
	.type read_kernel_root_vnode,@function
read_kernel_root_vnode:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov qword ptr [rbp - 8], 0
	lea rax, [rip + kernel_root_vnode_address]
	mov rdi, qword ptr [rax]
	lea rsi, [rbp - 8]
	mov edx, 8
	call read_kernel_memory
	test eax, eax
	jne .L3012
	mov rax, qword ptr [rbp - 8]
	jmp .L3014
.L3012:
	xor eax, eax
.L3014:
	add rsp, 16
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_kernel_root_vnode, . - read_kernel_root_vnode
.endif

// Walks the kernel process list for a pid and caches the process address.
.ifndef FROM_C_find_kernel_process
	.section .text.find_kernel_process,"ax",@progbits
	.globl find_kernel_process
	.type find_kernel_process,@function
find_kernel_process:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov ebx, edi
	mov dword ptr [rbp - 52], 0
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 64], 0
	test edi, edi
	jg .L305e
	mov edi, 20
	xor eax, eax
	.byte 0x67,0xe8,0x35,0xd3,0xff,0xff
	mov rbx, rax
.L305e:
	mov eax, 8
	lea r13, [rip + firmware_offset_table]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L3070:
	mov ecx, dword ptr [rax + r13 - 8]
	cmp ecx, ebx
	je .L308b
	add rax, 16
	cmp rax, 1608
	jne .L3070
	cmp ecx, ebx
	jne .L3093
	jmp .L30b2
.L308b:
	mov r14, qword ptr [rax + r13]
	cmp ecx, ebx
	je .L30b2
.L3093:
	lea rax, [rip + kernel_process_list_address]
	mov rdi, qword ptr [rax]
	lea rsi, [rbp - 48]
	mov edx, 8
	call read_kernel_memory
	test eax, eax
	je .L30c4
.L30af:
	xor r14d, r14d
.L30b2:
	mov rax, r14
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L30c4:
	mov rdi, qword ptr [rbp - 48]
	test rdi, rdi
	je .L311f
	lea r15, [rbp - 52]
	xor r14d, r14d
	lea r12, [rbp - 64]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L30e0:
	add rdi, 188
	mov edx, 4
	mov rsi, r15
	call read_kernel_memory
	test eax, eax
	jne .L30b2
	cmp ebx, dword ptr [rbp - 52]
	je .L311f
	mov rdi, qword ptr [rbp - 48]
	mov edx, 8
	mov rsi, r12
	call read_kernel_memory
	test eax, eax
	jne .L30b2
	mov rdi, qword ptr [rbp - 64]
	mov qword ptr [rbp - 48], rdi
	test rdi, rdi
	jne .L30e0
.L311f:
	mov r14, qword ptr [rbp - 48]
	test r14, r14
	je .L3154
	mov eax, dword ptr [rip + kernel_process_search_result]
	lea ecx, [rax + 1]
	xor edx, edx
	cmp eax, 99
	cmovl edx, ecx
	mov dword ptr [rip + kernel_process_search_result], edx
	movsxd rax, edx
	shl rax, 4
	mov dword ptr [rax + r13], ebx
	mov qword ptr [rax + r13 + 8], r14
	jmp .L30b2
.L3154:
	mov rax, qword ptr [rip + kernel_copy_function]
	test rax, rax
	je .L30af
	call rax
	mov dword ptr [rax], 3
	jmp .L30af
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
	int3
	.size find_kernel_process, . - find_kernel_process
.endif

// Finds a loaded module of a process by handle and copies its kernel record.
.ifndef FROM_C_find_dynlib_by_handle
	.section .text.find_dynlib_by_handle,"ax",@progbits
	.globl find_dynlib_by_handle
	.type find_dynlib_by_handle,@function
find_dynlib_by_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdx
	mov r12d, esi
	call find_kernel_process
	mov ebx, 4294967295
	test rax, rax
	je .L3234
	add rax, 1000
	lea rsi, [rbp - 48]
	mov edx, 8
	mov rdi, rax
	call read_kernel_memory
	test eax, eax
	js .L3234
	lea r15, [r14 + 40]
	mov r13d, r12d
	lea r12, [rbp - 48]
	nop dword ptr [rax]
.L31d0:
	mov rdi, qword ptr [rbp - 48]
	mov edx, 8
	mov rsi, r12
	call read_kernel_memory
	test eax, eax
	js .L3234
	mov rdi, qword ptr [rbp - 48]
	test rdi, rdi
	je .L3220
	add rdi, 40
	mov edx, 8
	mov rsi, r15
	call read_kernel_memory
	test eax, eax
	js .L3234
	cmp qword ptr [r15], r13
	jne .L31d0
	mov rdi, qword ptr [rbp - 48]
	mov edx, 384
	mov rsi, r14
	call read_kernel_memory
	mov ebx, eax
	sar ebx, 31
	jmp .L3234
.L3220:
	mov rax, qword ptr [rip + kernel_copy_function]
	test rax, rax
	je .L3234
	call rax
	mov dword ptr [rax], 22
.L3234:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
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
	.size find_dynlib_by_handle, . - find_dynlib_by_handle
.endif

// Searches a process module list for a path ending with a name and returns its handle.
.ifndef FROM_C_find_dynlib_handle_by_name
	.section .text.find_dynlib_handle_by_name,"ax",@progbits
	.globl find_dynlib_handle_by_name
	.type find_dynlib_handle_by_name,@function
find_dynlib_handle_by_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1064
	mov r14, rdx
	mov r15, rsi
	call find_kernel_process
	mov ebx, 4294967295
	test rax, rax
	je .L33db
	add rax, 1000
	lea rsi, [rbp - 48]
	mov edx, 8
	mov rdi, rax
	call read_kernel_memory
	test eax, eax
	js .L33db
	xor r13d, r13d
	nop
.L32a0:
	cmp byte ptr [r15 + r13], 0
	lea r13, [r13 + 1]
	jne .L32a0
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rbp - 48]
	mov edx, 8
	call read_kernel_memory
	test eax, eax
	js .L33db
	mov qword ptr [rbp - 56], r14
	mov r12d, 2
	sub r12, r13
	lea r14, [rbp - 1104]
	sub r14, r13
	jmp .L32fa
	.byte 0x66,0x90
.L32e0:
	mov rdi, qword ptr [rbp - 48]
	mov edx, 8
	lea rsi, [rbp - 48]
	call read_kernel_memory
	test eax, eax
	js .L33db
.L32fa:
	mov rdi, qword ptr [rbp - 48]
	test rdi, rdi
	je .L33ef
	add rdi, 8
	mov edx, 8
	lea rsi, [rbp - 72]
	call read_kernel_memory
	test eax, eax
	js .L33db
	mov rdi, qword ptr [rbp - 72]
	mov edx, 1024
	lea rsi, [rbp - 1104]
	call read_kernel_memory
	test eax, eax
	js .L33db
	mov rdi, qword ptr [rbp - 48]
	add rdi, 40
	mov edx, 8
	lea rsi, [rbp - 64]
	call read_kernel_memory
	test eax, eax
	.byte 0x0f,0x88,0x7f,0x00,0x00,0x00
	mov rcx, -1
	mov rax, r14
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3370:
	inc rax
	cmp byte ptr [rbp + rcx - 1103], 0
	lea rcx, [rcx + 1]
	jne .L3370
	lea rdx, [r13 - 1]
	cmp rcx, rdx
	jbe .L32e0
	cmp byte ptr [rax - 1], 47
	jne .L32e0
	cmp r13, 1
	je .L33d0
	mov rcx, r12
	mov rdx, r15
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L33b0:
	movzx esi, byte ptr [rax]
	cmp sil, byte ptr [rdx]
	jne .L32e0
	test sil, sil
	je .L33d0
	inc rdx
	inc rax
	test rcx, rcx
	lea rcx, [rcx + 1]
	jne .L33b0
.L33d0:
	mov eax, dword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 56]
	mov dword ptr [rcx], eax
	xor ebx, ebx
.L33db:
	mov eax, ebx
	add rsp, 1064
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L33ef:
	mov rax, qword ptr [rip + kernel_copy_function]
	test rax, rax
	je .L33db
	call rax
	mov dword ptr [rax], 22
	jmp .L33db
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
	.size find_dynlib_handle_by_name, . - find_dynlib_handle_by_name
.endif

// Returns one field of the module record found for a process and handle.
.ifndef FROM_C_get_module_base_address
	.section .text.get_module_base_address,"ax",@progbits
	.globl get_module_base_address
	.type get_module_base_address,@function
get_module_base_address:
	push rbp
	mov rbp, rsp
	sub rsp, 384
	lea rdx, [rbp - 384]
	call find_dynlib_by_handle
	test eax, eax
	jne .L3434
	mov rax, qword ptr [rbp - 336]
	jmp .L3436
.L3434:
	xor eax, eax
.L3436:
	add rsp, 384
	pop rbp
	ret
	int3
	.size get_module_base_address, . - get_module_base_address
.endif

// Copies a module's symbol and string tables out of the kernel and looks up a NID.
.ifndef FROM_C_resolve_nid_in_process
	.section .text.resolve_nid_in_process,"ax",@progbits
	.globl resolve_nid_in_process
	.type resolve_nid_in_process,@function
resolve_nid_in_process:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 680
	mov rbx, rdx
	lea rdx, [rbp - 712]
	call find_dynlib_by_handle
	test eax, eax
	je .L347f
.L3467:
	xor r12d, r12d
.L346a:
	mov rax, r12
	add rsp, 680
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L347f:
	mov rdi, qword ptr [rbp - 384]
	lea rsi, [rbp - 328]
	mov edx, 288
	call read_kernel_memory
	test eax, eax
	js .L3467
	mov r14, qword ptr [rbp - 264]
	add r14, qword ptr [rbp - 280]
	mov qword ptr [rsp], 0
	xor r12d, r12d
	mov edi, 477
	xor esi, esi
	mov rdx, r14
	mov ecx, 3
	mov r8d, 4098
	mov r9d, 4294967295
	xor eax, eax
	.byte 0x67,0xe8,0xb9,0xce,0xff,0xff
	cmp rax, -1
	je .L346a
	mov r15, rax
	mov rdi, qword ptr [rbp - 288]
	mov r12, qword ptr [rbp - 280]
	mov rsi, rax
	mov rdx, r12
	call read_kernel_memory
	test eax, eax
	js .L3539
	mov r13, r15
	add r13, r12
	mov rdi, qword ptr [rbp - 272]
	mov rdx, qword ptr [rbp - 264]
	mov rsi, r13
	call read_kernel_memory
	test eax, eax
	js .L3539
	mov rdx, qword ptr [rbp - 280]
	movabs rax, -6148914691236517205
	mulx rax, rax, rax
	cmp rdx, 24
	jae .L3554
.L3539:
	xor r12d, r12d
.L353c:
	mov edi, 73
	mov rsi, r15
	mov rdx, r14
	xor eax, eax
	.byte 0x67,0xe8,0x41,0xce,0xff,0xff
	jmp .L346a
.L3554:
	shr rax, 4
	xor r12d, r12d
	xor ecx, ecx
	jmp .L3567
.L355f:
	inc rcx
	cmp rcx, rax
	je .L353c
.L3567:
	lea rdx, [8*rcx]
	lea rsi, [rdx + 2*rdx]
	mov rdx, qword ptr [r15 + rsi + 8]
	test rdx, rdx
	je .L355f
	mov esi, dword ptr [r15 + rsi]
	add rsi, r13
	xor edi, edi
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3590:
	movzx r8d, byte ptr [rbx + rdi]
	cmp r8b, byte ptr [rsi + rdi]
	jne .L355f
	test r8b, r8b
	je .L35aa
	cmp rdi, 10
	lea rdi, [rdi + 1]
	jne .L3590
.L35aa:
	add rdx, qword ptr [rbp - 664]
	mov r12, rdx
	jmp .L353c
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
	.size resolve_nid_in_process, . - resolve_nid_in_process
.endif

// Reads the authority id from a process's credential structure.
.ifndef FROM_C_get_process_authid
	.section .text.get_process_authid,"ax",@progbits
	.globl get_process_authid
	.type get_process_authid,@function
get_process_authid:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov qword ptr [rbp - 8], 0
	mov qword ptr [rbp - 16], 0
	call find_kernel_process
	test rax, rax
	je .L3606
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call read_kernel_memory
	test eax, eax
	jne .L3606
	mov rdi, qword ptr [rbp - 16]
	test rdi, rdi
	jne .L360d
	jmp .L3629
.L3606:
	xor edi, edi
	test rdi, rdi
	je .L3629
.L360d:
	add rdi, 88
	lea rsi, [rbp - 8]
	mov edx, 8
	call read_kernel_memory
	test eax, eax
	jne .L3629
	mov rax, qword ptr [rbp - 8]
	jmp .L362b
.L3629:
	xor eax, eax
.L362b:
	add rsp, 16
	pop rbp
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
	int3
	int3
	int3
	.size get_process_authid, . - get_process_authid
.endif

// Writes the authority id into a process's credential structure.
.ifndef FROM_C_set_process_authid
	.section .text.set_process_authid,"ax",@progbits
	.globl set_process_authid
	.type set_process_authid,@function
set_process_authid:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov qword ptr [rbp - 16], rsi
	mov qword ptr [rbp - 8], 0
	call find_kernel_process
	test rax, rax
	je .L3687
	add rax, 64
	lea rsi, [rbp - 8]
	mov edx, 8
	mov rdi, rax
	call read_kernel_memory
	test eax, eax
	jne .L3687
	mov rsi, qword ptr [rbp - 8]
	test rsi, rsi
	jne .L368e
.L3680:
	mov eax, 4294967295
	jmp .L36a4
.L3687:
	xor esi, esi
	test rsi, rsi
	je .L3680
.L368e:
	add rsi, 88
	lea rdi, [rbp - 16]
	mov edx, 8
	call write_kernel_memory
	neg eax
	sbb eax, eax
.L36a4:
	add rsp, 16
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size set_process_authid, . - set_process_authid
.endif

// Reads the 16 capability bytes from a process's credential structure.
.ifndef FROM_C_get_process_capabilities
	.section .text.get_process_capabilities,"ax",@progbits
	.globl get_process_capabilities
	.type get_process_capabilities,@function
get_process_capabilities:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	mov qword ptr [rbp - 16], 0
	call find_kernel_process
	test rax, rax
	je .L36f4
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call read_kernel_memory
	test eax, eax
	jne .L36f4
	mov rdi, qword ptr [rbp - 16]
	test rdi, rdi
	jne .L36fb
.L36ed:
	mov eax, 4294967295
	jmp .L3710
.L36f4:
	xor edi, edi
	test rdi, rdi
	je .L36ed
.L36fb:
	add rdi, 96
	mov edx, 16
	mov rsi, rbx
	call read_kernel_memory
	neg eax
	sbb eax, eax
.L3710:
	add rsp, 8
	pop rbx
	pop rbp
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
	.size get_process_capabilities, . - get_process_capabilities
.endif

// Writes the 16 capability bytes into a process's credential structure.
.ifndef FROM_C_set_process_capabilities
	.section .text.set_process_capabilities,"ax",@progbits
	.globl set_process_capabilities
	.type set_process_capabilities,@function
set_process_capabilities:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	mov qword ptr [rbp - 16], 0
	call find_kernel_process
	test rax, rax
	je .L3764
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call read_kernel_memory
	test eax, eax
	jne .L3764
	mov rsi, qword ptr [rbp - 16]
	test rsi, rsi
	jne .L376b
.L375d:
	mov eax, 4294967295
	jmp .L3780
.L3764:
	xor esi, esi
	test rsi, rsi
	je .L375d
.L376b:
	add rsi, 96
	mov edx, 16
	mov rdi, rbx
	call write_kernel_memory
	neg eax
	sbb eax, eax
.L3780:
	add rsp, 8
	pop rbx
	pop rbp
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
	.size set_process_capabilities, . - set_process_capabilities
.endif

// Reads 32 bytes of attributes from a process's credential structure.
.ifndef FROM_C_get_process_attributes
	.section .text.get_process_attributes,"ax",@progbits
	.globl get_process_attributes
	.type get_process_attributes,@function
get_process_attributes:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	mov qword ptr [rbp - 16], 0
	call find_kernel_process
	test rax, rax
	je .L37d4
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call read_kernel_memory
	test eax, eax
	jne .L37d4
	mov rdi, qword ptr [rbp - 16]
	test rdi, rdi
	jne .L37db
.L37cd:
	mov eax, 4294967295
	jmp .L37f0
.L37d4:
	xor edi, edi
	test rdi, rdi
	je .L37cd
.L37db:
	sub rdi, -128
	mov edx, 32
	mov rsi, rbx
	call read_kernel_memory
	neg eax
	sbb eax, eax
.L37f0:
	add rsp, 8
	pop rbx
	pop rbp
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
	.size get_process_attributes, . - get_process_attributes
.endif

// Writes 32 bytes of attributes into a process's credential structure.
.ifndef FROM_C_set_process_attributes
	.section .text.set_process_attributes,"ax",@progbits
	.globl set_process_attributes
	.type set_process_attributes,@function
set_process_attributes:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	mov qword ptr [rbp - 16], 0
	call find_kernel_process
	test rax, rax
	je .L3844
	add rax, 64
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call read_kernel_memory
	test eax, eax
	jne .L3844
	mov rsi, qword ptr [rbp - 16]
	test rsi, rsi
	jne .L384b
.L383d:
	mov eax, 4294967295
	jmp .L3860
.L3844:
	xor esi, esi
	test rsi, rsi
	je .L383d
.L384b:
	sub rsi, -128
	mov edx, 32
	mov rdi, rbx
	call write_kernel_memory
	neg eax
	sbb eax, eax
.L3860:
	add rsp, 8
	pop rbx
	pop rbp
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
	.size set_process_attributes, . - set_process_attributes
.endif

// Searches a process's virtual memory tree for the entry that holds an address.
.ifndef FROM_C_find_vm_map_entry
	.section .text.find_vm_map_entry,"ax",@progbits
	.globl find_vm_map_entry
	.type find_vm_map_entry,@function
find_vm_map_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov rbx, rsi
	call find_kernel_process
	test rax, rax
	je .L38c7
	add rax, 512
	lea rsi, [rbp - 64]
	mov edx, 8
	mov rdi, rax
	call read_kernel_memory
	test eax, eax
	jne .L38c7
	lea rax, [rip + process_memory_map_offset]
	mov rdi, qword ptr [rax]
	add rdi, qword ptr [rbp - 64]
	lea rsi, [rbp - 40]
	mov edx, 8
	call read_kernel_memory
	test eax, eax
	je .L38d6
.L38c7:
	xor eax, eax
.L38c9:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L38d6:
	mov rdi, qword ptr [rbp - 40]
	test rdi, rdi
	.byte 0x0f,0x84,0x7f,0x00,0x00,0x00
	lea r14, [rbp - 56]
	lea r15, [rbp - 48]
	lea r12, [rbp - 40]
	nop
.L38f0:
	add rdi, 32
	mov edx, 8
	mov rsi, r14
	call read_kernel_memory
	test eax, eax
	jne .L38c7
	mov rdi, qword ptr [rbp - 40]
	add rdi, 40
	mov edx, 8
	mov rsi, r15
	call read_kernel_memory
	test eax, eax
	jne .L38c7
	cmp rbx, qword ptr [rbp - 56]
	jae .L3933
	mov rdi, qword ptr [rbp - 40]
	add rdi, 16
	mov edx, 8
	jmp .L3949
.L3933:
	mov rax, qword ptr [rbp - 40]
	cmp rbx, qword ptr [rbp - 48]
	jb .L38c9
	add rax, 24
	mov edx, 8
	mov rdi, rax
.L3949:
	mov rsi, r12
	call read_kernel_memory
	test eax, eax
	jne .L38c7
	mov rdi, qword ptr [rbp - 40]
	test rdi, rdi
	jne .L38f0
	mov rax, qword ptr [rip + kernel_copy_function]
	test rax, rax
	je .L38c7
	call rax
	mov dword ptr [rax], 14
	jmp .L38c7
	int3
	.size find_vm_map_entry, . - find_vm_map_entry
.endif

// Changes the protection byte of every memory map entry in an address range.
.ifndef FROM_C_set_vm_protection
	.section .text.set_vm_protection,"ax",@progbits
	.globl set_vm_protection
	.type set_vm_protection,@function
set_vm_protection:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov byte ptr [rbp - 41], cl
	test ecx, ecx
	js .L3a49
	mov rbx, rdx
	mov r14, rsi
	call find_vm_map_entry
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .L3a41
	add rbx, r14
	mov r12b, 1
	lea r15, [rbp - 64]
	xor r13d, r13d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L39d0:
	mov rdi, qword ptr [rbp - 56]
	test rdi, rdi
	je .L3a63
	add rdi, 32
	mov edx, 8
	mov rsi, r15
	call read_kernel_memory
	test eax, eax
	jne .L3a41
	mov rcx, qword ptr [rbp - 64]
	cmp rcx, r14
	setae al
	cmp rcx, rbx
	jae .L3a63
	or r12b, al
	test r12b, 1
	je .L3a63
	mov rsi, qword ptr [rbp - 56]
	add rsi, 100
	mov edx, 1
	lea rdi, [rbp - 41]
	call write_kernel_memory
	test eax, eax
	jne .L3a41
	mov rdi, qword ptr [rbp - 56]
	add rdi, 8
	mov edx, 8
	lea rsi, [rbp - 56]
	call read_kernel_memory
	xor r12d, r12d
	test eax, eax
	je .L39d0
.L3a41:
	mov r13d, 4294967295
	jmp .L3a63
.L3a49:
	mov rax, qword ptr [rip + kernel_copy_function]
	mov r13d, 4294967295
	test rax, rax
	je .L3a63
	call rax
	mov dword ptr [rax], 22
.L3a63:
	mov eax, r13d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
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
	.size set_vm_protection, . - set_vm_protection
.endif

// Thunk that changes the protection of a process memory range.
.ifndef FROM_C_protect_memory_range
	.section .text.protect_memory_range,"ax",@progbits
	.globl protect_memory_range
	.type protect_memory_range,@function
protect_memory_range:
	jmp set_vm_protection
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
	.size protect_memory_range, . - protect_memory_range
.endif

// Unsure: reads a pointer at offset 16 below the structure at process offset 72.
.ifndef FROM_C_get_process_ucred_field
	.section .text.get_process_ucred_field,"ax",@progbits
	.globl get_process_ucred_field
	.type get_process_ucred_field,@function
get_process_ucred_field:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov qword ptr [rbp - 8], 0
	mov qword ptr [rbp - 16], 0
	call find_kernel_process
	test rax, rax
	je .L3ad6
	add rax, 72
	lea rsi, [rbp - 16]
	mov edx, 8
	mov rdi, rax
	call read_kernel_memory
	test eax, eax
	jne .L3ad6
	mov rdi, qword ptr [rbp - 16]
	test rdi, rdi
	jne .L3add
	jmp .L3af9
.L3ad6:
	xor edi, edi
	test rdi, rdi
	je .L3af9
.L3add:
	add rdi, 16
	lea rsi, [rbp - 8]
	mov edx, 8
	call read_kernel_memory
	test eax, eax
	jne .L3af9
	mov rax, qword ptr [rbp - 8]
	jmp .L3afb
.L3af9:
	xor eax, eax
.L3afb:
	add rsp, 16
	pop rbp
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
	int3
	int3
	int3
	.size get_process_ucred_field, . - get_process_ucred_field
.endif

// Performs a debugger memory read request (operation 18) on a process.
.ifndef FROM_C_copy_into_own_process
	.section .text.copy_into_own_process,"ax",@progbits
	.globl copy_into_own_process
	.type copy_into_own_process,@function
copy_into_own_process:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov dword ptr [rbp - 32], edi
	mov dword ptr [rbp - 28], 0
	mov qword ptr [rbp - 24], rsi
	mov qword ptr [rbp - 16], rdx
	mov qword ptr [rbp - 8], rcx
	lea rsi, [rbp - 32]
	mov edi, 18
	call run_ptrace_as_debugger
	add rsp, 32
	pop rbp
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
	int3
	int3
	.size copy_into_own_process, . - copy_into_own_process
.endif

// Raises own credentials, makes a ptrace call, then restores them.
.ifndef FROM_C_run_ptrace_as_debugger
	.section .text.run_ptrace_as_debugger,"ax",@progbits
	.globl run_ptrace_as_debugger
	.type run_ptrace_as_debugger,@function
run_ptrace_as_debugger:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r15, rsi
	mov r14d, edi
	mov edi, 20
	xor eax, eax
	.byte 0x67,0xe8,0x3c,0x99,0xff,0xff
	mov rbx, rax
	mov qword ptr [rbp - 80], 1
	mov eax, r14d
	mov qword ptr [rbp - 72], rax
	cmp dword ptr [r15], 0
	jns .L6a6f
	mov dword ptr [r15], ebx
.L6a6f:
	lea rsi, [rbp - 96]
	mov edi, ebx
	.byte 0x67,0xe8,0x35,0xcc,0xff,0xff
	mov r14d, 4294967295
	test eax, eax
	je .L6a97
.L6a85:
	mov eax, r14d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L6a97:
	mov edi, ebx
	.byte 0x67,0xe8,0x21,0xcb,0xff,0xff
	test rax, rax
	je .L6a85
	mov qword ptr [rbp - 64], rax
	movabs rsi, 5188146770730811398
	mov edi, ebx
	.byte 0x67,0xe8,0x86,0xcb,0xff,0xff
	test eax, eax
	jne .L6a85
	lea rsi, [rip + kernel_access_data_aba180]
	mov edi, ebx
	.byte 0x67,0xe8,0x53,0xcc,0xff,0xff
	test eax, eax
	jne .L6a85
	lea r12, [rbp - 56]
	lea r13, [rip + do_syscall]
	.byte 0x0f,0x1f,0x40,0x00
.L6ae0:
	mov dword ptr [rbp - 56], 0
	mov qword ptr [rbp - 48], 0
	mov edi, 573
	lea rsi, [rbp - 80]
	mov rdx, r15
	mov rcx, r12
	xor eax, eax
	call r13
	cmp rax, -1
	je .L6b35
	mov rcx, qword ptr [rbp - 48]
	add qword ptr [r15 + 8], rcx
	add qword ptr [r15 + 16], rcx
	mov rdx, qword ptr [r15 + 24]
	mov rsi, rdx
	sub rsi, rcx
	mov qword ptr [r15 + 24], rsi
	cmp dword ptr [rbp - 56], 0
	je .L6b3c
	test rcx, rcx
	je .L6b3c
	cmp rdx, rcx
	jne .L6ae0
	jmp .L6b3c
.L6b35:
	mov rax, -1
.L6b3c:
	mov r15, rax
	mov edi, ebx
	mov rsi, qword ptr [rbp - 64]
	.byte 0x67,0xe8,0xf5,0xca,0xff,0xff
	test eax, eax
	jne .L6a85
	lea rsi, [rbp - 96]
	mov edi, ebx
	.byte 0x67,0xe8,0xc1,0xcb,0xff,0xff
	neg eax
	sbb r14d, r14d
	or r14d, r15d
	jmp .L6a85
	int3
	int3
	int3
	int3
	.size run_ptrace_as_debugger, . - run_ptrace_as_debugger
.endif

// Performs a debugger memory write request (operation 19) on a process.
.ifndef FROM_C_copy_into_target_process
	.section .text.copy_into_target_process,"ax",@progbits
	.globl copy_into_target_process
	.type copy_into_target_process,@function
copy_into_target_process:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov dword ptr [rbp - 32], edi
	mov dword ptr [rbp - 28], 0
	mov qword ptr [rbp - 24], rdx
	mov qword ptr [rbp - 16], rsi
	mov qword ptr [rbp - 8], rcx
	lea rsi, [rbp - 32]
	mov edi, 19
	call run_ptrace_as_debugger
	add rsp, 32
	pop rbp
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
	int3
	int3
	.size copy_into_target_process, . - copy_into_target_process
.endif

// Grants the own process full capabilities and attributes and clears two kernel fields.
.ifndef FROM_C_raise_own_privileges
	.section .text.raise_own_privileges,"ax",@progbits
	.globl raise_own_privileges
	.type raise_own_privileges,@function
raise_own_privileges:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	mov edi, 20
	xor eax, eax
	.byte 0x67,0xe8,0xca,0x97,0xff,0xff
	mov rbx, rax
	lea rsi, [rbp - 32]
	mov edi, ebx
	.byte 0x67,0xe8,0xdb,0xca,0xff,0xff
	test eax, eax
	jne .L6c09
	lea rsi, [rbp - 64]
	mov edi, ebx
	.byte 0x67,0xe8,0xab,0xcb,0xff,0xff
	test eax, eax
	jne .L6c09
	mov byte ptr [rbp - 27], 28
	mov byte ptr [rbp - 25], 64
	or byte ptr [rbp - 17], 64
	or byte ptr [rbp - 61], -128
	lea rsi, [rbp - 32]
	mov edi, ebx
	.byte 0x67,0xe8,0x1b,0xcb,0xff,0xff
	test eax, eax
	je .L6c15
.L6c09:
	mov eax, 4294967295
.L6c0e:
	add rsp, 56
	pop rbx
	pop rbp
	ret
.L6c15:
	lea rsi, [rbp - 64]
	mov edi, ebx
	.byte 0x67,0xe8,0xdf,0xcb,0xff,0xff
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L6c0e
	mov edi, 20
	xor eax, eax
	.byte 0x67,0xe8,0x57,0x97,0xff,0xff
	mov edi, eax
	.byte 0x67,0xe8,0xdf,0xc3,0xff,0xff
	mov rdi, rax
	mov eax, 4294967295
	test rdi, rdi
	je .L6c0e
	add rdi, 1000
	lea rsi, [rbp - 64]
	mov edx, 8
	.byte 0x67,0xe8,0x8c,0xc1,0xff,0xff
	test eax, eax
	js .L6c09
	mov qword ptr [rbp - 32], 0
	mov esi, 240
	add rsi, qword ptr [rbp - 64]
	lea rdi, [rbp - 32]
	mov edx, 8
	.byte 0x67,0xe8,0x88,0xbf,0xff,0xff
	test eax, eax
	mov eax, 4294967295
	js .L6c0e
	mov qword ptr [rbp - 32], -1
	mov esi, 248
	add rsi, qword ptr [rbp - 64]
	lea rdi, [rbp - 32]
	mov edx, 8
	.byte 0x67,0xe8,0x5b,0xbf,0xff,0xff
	sar eax, 31
	jmp .L6c0e
	int3
	int3
	int3
	.size raise_own_privileges, . - raise_own_privileges
.endif

// Walks the page tables of a process to get a physical address and the remaining size.
.ifndef FROM_C_translate_virtual_address
	.section .text.translate_virtual_address,"ax",@progbits
	.globl translate_virtual_address
	.type translate_virtual_address,@function
translate_virtual_address:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	lea r13, [rip + kernel_page_map_address]
	mov r14d, 4294967295
	cmp qword ptr [r13], 0
	je .L6d59
	mov rbx, rcx
	mov r15, rdx
	mov r12, rsi
	.byte 0x67,0xe8,0x2c,0xc3,0xff,0xff
	test rax, rax
	je .L6d59
	lea rcx, [rip + kernel_access_data_aba058]
	add rax, qword ptr [rcx]
	lea rsi, [rbp - 64]
	mov edx, 8
	mov rdi, rax
	.byte 0x67,0xe8,0xdb,0xc0,0xff,0xff
	test eax, eax
	jne .L6d59
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [r13]
	lea rdi, [rax + rcx + 32]
	lea rsi, [rbp - 72]
	mov edx, 8
	.byte 0x67,0xe8,0xbb,0xc0,0xff,0xff
	test eax, eax
	jne .L6d59
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [r13]
	lea rdi, [rax + rcx + 40]
	lea rsi, [rbp - 56]
	mov edx, 8
	.byte 0x67,0xe8,0x9b,0xc0,0xff,0xff
	test eax, eax
	je .L6d6b
.L6d59:
	mov eax, r14d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L6d6b:
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 48], rax
	mov r13d, 48
.L6d79:
	lea eax, [r13 - 9]
	shrx rax, r12, rax
	shl eax, 3
	and eax, 4088
	mov rdi, qword ptr [rbp - 48]
	movabs rcx, 4503599627366400
	and rdi, rcx
	mov qword ptr [rbp - 48], rdi
	or rdi, rax
	add rdi, qword ptr [rbp - 72]
	sub rdi, qword ptr [rbp - 56]
	mov edx, 8
	lea rsi, [rbp - 48]
	.byte 0x67,0xe8,0x37,0xc0,0xff,0xff
	test eax, eax
	jne .L6d59
	mov rax, qword ptr [rbp - 48]
	test al, 1
	je .L6d59
	cmp r13, 21
	je .L6de4
	mov ecx, eax
	and ecx, 128
	jne .L6de4
	add r13, -9
	cmp r13, 20
	ja .L6d79
	jmp .L6d59
.L6de4:
	add r13b, -9
	mov ecx, 1
	shlx rcx, rcx, r13
	movabs rdx, 4503599627366400
	sub rdx, rcx
	add rdx, 4096
	and rax, rdx
	mov rcx, -1
	bzhi rcx, rcx, r13
	bzhi rdx, r12, r13
	or rdx, rax
	mov qword ptr [r15], rdx
	or rcx, rax
	sub rcx, rdx
	inc rcx
	mov qword ptr [rbx], rcx
	xor r14d, r14d
	jmp .L6d59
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
	.size translate_virtual_address, . - translate_virtual_address
.endif

// Writes into another process through the direct map, page by page.
.ifndef FROM_C_write_process_memory_direct
	.section .text.write_process_memory_direct,"ax",@progbits
	.globl write_process_memory_direct
	.type write_process_memory_direct,@function
write_process_memory_direct:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r15, rcx
	mov r12d, edi
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 64], rdx
	.byte 0x67,0xe8,0x0b,0xfd,0xff,0xff
	xor r13d, r13d
	test eax, eax
	je .L6edf
	test r15, r15
	je .L6edf
	xor r14d, r14d
	mov r13d, 4294967295
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L6e80:
	mov rax, qword ptr [rbp - 64]
	lea rsi, [r14 + rax]
	mov edi, r12d
	lea rdx, [rbp - 72]
	lea rcx, [rbp - 48]
	call translate_virtual_address
	test eax, eax
	jne .L6edf
	mov rax, qword ptr [rbp - 48]
	mov rbx, r15
	sub rbx, r14
	cmp rax, rbx
	cmovb rbx, rax
	mov qword ptr [rbp - 48], rbx
	mov rax, qword ptr [rbp - 56]
	lea rdi, [rax + r14]
	mov rsi, qword ptr [rbp - 72]
	lea rax, [rip + kernel_direct_map_base]
	add rsi, qword ptr [rax]
	mov rdx, rbx
	.byte 0x67,0xe8,0x40,0xbd,0xff,0xff
	test eax, eax
	jne .L6edf
	add r14, rbx
	cmp r14, r15
	jb .L6e80
	xor r13d, r13d
.L6edf:
	mov eax, r13d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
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
	int3
	int3
	int3
	.size write_process_memory_direct, . - write_process_memory_direct
.endif

// Reads from another process through the direct map, page by page.
.ifndef FROM_C_read_process_memory_direct
	.section .text.read_process_memory_direct,"ax",@progbits
	.globl read_process_memory_direct
	.type read_process_memory_direct,@function
read_process_memory_direct:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rcx
	mov r12d, edi
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 56], rdx
	.byte 0x67,0xe8,0xcb,0xfa,0xff,0xff
	xor r13d, r13d
	test eax, eax
	je .L6f9f
	test r14, r14
	je .L6f9f
	xor r15d, r15d
	mov r13d, 4294967295
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L6f40:
	mov rax, qword ptr [rbp - 64]
	lea rsi, [r15 + rax]
	mov edi, r12d
	lea rdx, [rbp - 72]
	lea rcx, [rbp - 48]
	call translate_virtual_address
	test eax, eax
	jne .L6f9f
	mov rax, qword ptr [rbp - 48]
	mov rbx, r14
	sub rbx, r15
	cmp rax, rbx
	cmovb rbx, rax
	mov qword ptr [rbp - 48], rbx
	mov rdi, qword ptr [rbp - 72]
	lea rax, [rip + kernel_direct_map_base]
	add rdi, qword ptr [rax]
	mov rax, qword ptr [rbp - 56]
	lea rsi, [rax + r15]
	mov rdx, rbx
	.byte 0x67,0xe8,0x60,0xbe,0xff,0xff
	test eax, eax
	jne .L6f9f
	add r15, rbx
	cmp r15, r14
	jb .L6f40
	xor r13d, r13d
.L6f9f:
	mov eax, r13d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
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
	int3
	int3
	int3
	.size read_process_memory_direct, . - read_process_memory_direct
.endif

// Reads known kernel pointers to check that a candidate data base address is right.
.ifndef FROM_C_verify_kernel_data_base
	.section .text.verify_kernel_data_base,"ax",@progbits
	.globl verify_kernel_data_base
	.type verify_kernel_data_base,@function
verify_kernel_data_base:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rsi
	mov rbx, rdi
	add rdi, 174895080
	lea rsi, [rbp - 48]
	mov edx, 8
	mov qword ptr [rbp - 48], 0
	call r14
	test eax, eax
	jne .L725f
	mov r15, qword ptr [rbp - 48]
	lea rdi, [rbx + 174895096]
	lea rsi, [rbp - 48]
	mov edx, 8
	mov qword ptr [rbp - 48], 0
	call r14
	test eax, eax
	jne .L725f
	mov r13, qword ptr [rbp - 48]
	lea rdi, [rbx + 176027032]
	lea rsi, [rbp - 48]
	mov edx, 8
	mov qword ptr [rbp - 48], 0
	call r14
	test eax, eax
	jne .L725f
	mov r12, qword ptr [rbp - 48]
	lea rdi, [rbx + 176027048]
	lea rsi, [rbp - 48]
	mov edx, 8
	mov qword ptr [rbp - 48], 0
	call r14
	test eax, eax
	je .L7270
.L725f:
	xor eax, eax
.L7261:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L7270:
	lea rax, [rbx + 19677232]
	xor ecx, ecx
	cmp r15, rax
	lea rax, [rbx + 28653456]
	sete cl
	xor edx, edx
	cmp r13, rax
	lea rax, [rbx + 152063248]
	sete dl
	xor esi, esi
	add edx, ecx
	mov rcx, qword ptr [rbp - 48]
	cmp r12, rax
	lea rax, [rbx + 152585472]
	sete sil
	xor edi, edi
	cmp rcx, rax
	mov eax, 2
	sete dil
	add edi, esi
	add edi, edx
	cmp edi, 4
	je .L7261
	test r15, r15
	lea rdi, [rbx + 174223032]
	lea rsi, [rbp - 48]
	mov edx, 8
	mov qword ptr [rbp - 48], 0
	sete byte ptr [rbp - 49]
	test r13, r13
	sete r13b
	test r12, r12
	sete r12b
	test rcx, rcx
	sete r15b
	call r14
	test eax, eax
	jne .L725f
	mov rax, qword ptr [rbp - 48]
	lea rdi, [rbx + 174223048]
	lea rsi, [rbp - 48]
	mov edx, 8
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 80], rax
	call r14
	test eax, eax
	jne .L725f
	mov rax, qword ptr [rbp - 48]
	lea rdi, [rbx + 175355528]
	lea rsi, [rbp - 48]
	mov edx, 8
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 72], rax
	call r14
	test eax, eax
	jne .L725f
	mov rax, qword ptr [rbp - 48]
	lea rdi, [rbx + 175355544]
	lea rsi, [rbp - 48]
	mov edx, 8
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 64], rax
	call r14
	test eax, eax
	jne .L725f
	mov r8, qword ptr [rbp - 80]
	mov r9, qword ptr [rbp - 72]
	lea rax, [rbx + 17465776]
	xor ecx, ecx
	mov r10, qword ptr [rbp - 64]
	cmp r8, rax
	lea rax, [rbx + 30734416]
	sete cl
	xor edx, edx
	cmp r9, rax
	lea rax, [rbx + 151450032]
	sete dl
	xor esi, esi
	add edx, ecx
	mov rcx, qword ptr [rbp - 48]
	cmp r10, rax
	mov eax, 3
	sete sil
	add rbx, 151974064
	xor edi, edi
	cmp rcx, rbx
	sete dil
	add edi, esi
	add edi, edx
	cmp edi, 4
	je .L7261
	movzx eax, byte ptr [rbp - 49]
	or r12b, r15b
	or al, r13b
	or r12b, al
	test r8, r8
	setne al
	test r9, r9
	not r12b
	setne dl
	and dl, al
	test r10, r10
	setne al
	and al, dl
	test rcx, rcx
	setne cl
	and cl, al
	and cl, r12b
	movzx eax, cl
	neg eax
	jmp .L7261
	int3
	.size verify_kernel_data_base, . - verify_kernel_data_base
.endif

// Alternates two kernel offset search methods until one stops asking for a retry.
.ifndef FROM_C_find_kernel_offsets
	.section .text.find_kernel_offsets,"ax",@progbits
	.globl find_kernel_offsets
	.type find_kernel_offsets,@function
find_kernel_offsets:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea rbx, [rip + run_loader]
	lea r15, [rip + run_loader_78af0]
	mov r14d, 2
	jmp .L74a3
.L7490:
	call r15
.L7493:
	mov ecx, 5
	sub ecx, r14d
	mov r14d, ecx
	cmp eax, 64
	jne .L74ad
.L74a3:
	cmp r14d, 2
	jne .L7490
	call rbx
	jmp .L7493
.L74ad:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size find_kernel_offsets, . - find_kernel_offsets
.endif

// Writes into the game through kernel memory after checking the process is safe.
.ifndef FROM_C_write_game_memory_direct
	.section .text.write_game_memory_direct,"ax",@progbits
	.globl write_game_memory_direct
	.type write_game_memory_direct,@function
write_game_memory_direct:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rcx
	mov r12d, edx
	mov r15, rsi
	mov qword ptr [rbp - 48], rdi
	cmp rdi, qword ptr [rcx + 8]
	jb .L272ad
	mov r13, qword ptr [rbx + 16]
	cmp rdi, r13
	jae .L272ad
	lea rax, [rip + data_aba050]
	mov qword ptr [rbp - 72], r15
	mov r14, qword ptr [rax]
.L27163:
	cmp r12d, 32768
	mov eax, 32768
	mov r15, r13
	lea rsi, [rbp - 64]
	mov edx, 16
	cmovb eax, r12d
	sub r15, rdi
	cmp r15, rax
	cmovae r15, rax
	mov rax, qword ptr [rbx]
	lea rdi, [rax + r14 - 12]
	.byte 0x67,0xe8,0x59,0xbc,0xfd,0xff
	test eax, eax
	jne .L2732f
	mov eax, dword ptr [rbp - 52]
	cmp eax, dword ptr [rip + pid]
	jne .L2732f
	cmp dword ptr [rip + is_direct_write_usable], 0
	jne .L271d4
	cmp dword ptr [rbp - 56], 1
	mov eax, 4294967294
	jne .L27334
	mov ecx, 8192
	and ecx, dword ptr [rbp - 64]
	jne .L27334
.L271d4:
	mov rax, qword ptr [rbp - 48]
	cmp r13, rax
	je .L272a5
	xor r12d, r12d
	movabs r13, 4503599627366400
.L271ee:
	mov r14d, r12d
	mov rsi, qword ptr [rbx + 24]
	lea rcx, [rax + r14]
	mov rax, qword ptr [rbx + 8]
	test rsi, rsi
	je .L2720a
	add rsi, rcx
	sub rsi, rax
	jmp .L2724d
.L2720a:
	mov rdx, rcx
	sub rdx, rax
	mov eax, 4294967295
	shr rdx, 12
	mov rdx, qword ptr [rbx + 8*rdx + 40]
	test dl, 1
	je .L27334
	bt rdx, 58
	jae .L2723b
	test byte ptr [rip + is_game_code_locked], 1
	jne .L27334
.L2723b:
	mov esi, ecx
	and rdx, r13
	and esi, 4095
	or rsi, rdx
	add rsi, qword ptr [rbx + 32]
.L2724d:
	mov eax, 4294967295
	test rsi, rsi
	je .L27334
	mov r12d, r15d
	and ecx, 4095
	mov eax, 4096
	sub eax, ecx
	sub r12d, r14d
	cmp eax, r12d
	cmovb r12d, eax
	mov rax, qword ptr [rbp - 72]
	mov rdx, r12
	lea rdi, [rax + r14]
	.byte 0x67,0xe8,0x8a,0xb9,0xfd,0xff
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L27334
	mov rax, qword ptr [rbp - 48]
	add r12d, r14d
	cmp r12d, r15d
	jb .L271ee
.L272a5:
	mov eax, r15d
	jmp .L27334
.L272ad:
	mov edi, dword ptr [rip + pid]
	.byte 0x67,0xe8,0x67,0xbd,0xfd,0xff
	lea rcx, [rip + data_aba050]
	lea rsi, [rbp - 64]
	mov edx, 16
	mov r14, qword ptr [rcx]
	lea rdi, [rax + r14 - 12]
	.byte 0x67,0xe8,0x19,0xbb,0xfd,0xff
	test eax, eax
	jne .L2732f
	mov eax, dword ptr [rbp - 52]
	cmp eax, dword ptr [rip + pid]
	jne .L2732f
	cmp dword ptr [rip + is_direct_write_usable], 0
	mov qword ptr [rbp - 72], r15
	jne .L27308
	cmp dword ptr [rbp - 56], 1
	mov eax, 4294967294
	jne .L27334
	mov ecx, 8192
	and ecx, dword ptr [rbp - 64]
	jne .L27334
.L27308:
	mov rdi, qword ptr [rbp - 48]
	mov esi, r12d
	mov rdx, rbx
	call map_game_write_range
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L27334
	mov r13, qword ptr [rbx + 16]
	mov rdi, qword ptr [rbp - 48]
	jmp .L27163
.L2732f:
	mov eax, 4294967294
.L27334:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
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
	int3
	.size write_game_memory_direct, . - write_game_memory_direct
.endif

// Checks a write target and finds its physical pages for a direct write.
.ifndef FROM_C_map_game_write_range
	.section .text.map_game_write_range,"ax",@progbits
	.globl map_game_write_range
	.type map_game_write_range,@function
map_game_write_range:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	movabs rax, 34359738368
	mov r12d, esi
	mov r15, rdx
	mov r14d, esi
	mov rbx, rdi
	mov qword ptr [rdx + 16], 0
	lea rcx, [rax + 16384]
	cmp rdi, rcx
	setae cl
	add r12, rdi
	cmp r12, rax
	setbe al
	or al, cl
	jne .L273a4
	.byte 0x67,0xe8,0xc3,0xac,0xfd,0xff
	cmp eax, 335544319
	ja .L273d5
.L273a4:
	cmp dword ptr [rip + is_game_image_low], 0
	jne .L2743b
	mov rax, qword ptr [rip + game_image_base]
	lea rcx, [rax + 154583040]
	cmp rbx, rcx
	setae cl
	add rax, 4194304
	cmp r12, rax
	setbe al
	or al, cl
	jne .L2743b
.L273d5:
	mov ecx, dword ptr [rip + memory_access_log_index]
	test rcx, rcx
	je .L27564
	lea esi, [rcx - 1]
	mov edi, 63
	cmp esi, 63
	cmovb edi, esi
	cmp ecx, 4
	jae .L274fe
	xor edx, edx
.L273fd:
	mov esi, esi
	mov eax, 63
	lea rdi, [rip + memory_access_address_log]
	cmp rsi, 63
	cmovb rax, rsi
	xor esi, esi
	sub rax, rdx
	shl edx, 3
	inc rax
	.byte 0x66,0x90
.L27420:
	lea r8, [rdx + 8*rsi]
	cmp qword ptr [rdi + r8], rbx
	je .L274f4
	inc rsi
	cmp rax, rsi
	jne .L27420
	jmp .L2755a
.L2743b:
	mov edi, dword ptr [rip + pid]
	.byte 0x67,0xe8,0xd9,0xbb,0xfd,0xff
	lea rcx, [rip + kernel_page_map_address]
	test rax, rax
	mov rdi, rax
	mov qword ptr [r15], rax
	setne al
	mov r12, qword ptr [rcx]
	test r12, r12
	setne cl
	and cl, al
	mov eax, 4294967295
	cmp cl, 1
	jne .L2759b
	lea rax, [rip + kernel_access_data_aba058]
	lea rsi, [rbp - 48]
	mov edx, 8
	add rdi, qword ptr [rax]
	.byte 0x67,0xe8,0x64,0xb9,0xfd,0xff
	test eax, eax
	jne .L274f4
	mov rax, qword ptr [rbp - 48]
	lea rsi, [rbp - 64]
	mov edx, 16
	lea rdi, [r12 + rax + 32]
	.byte 0x67,0xe8,0x48,0xb9,0xfd,0xff
	test eax, eax
	jne .L274f4
	mov rcx, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 64]
	mov edx, 2343
	movabs r12, 4503599627366400
	lea rsi, [rbp - 40]
	bextr rdx, rbx, rdx
	sub rax, rcx
	mov qword ptr [rbp - 40], rcx
	and rcx, r12
	lea rdi, [rax + 8*rdx]
	mov edx, 8
	mov qword ptr [r15 + 32], rax
	add rdi, rcx
	.byte 0x67,0xe8,0x04,0xb9,0xfd,0xff
	test eax, eax
	je .L275ab
.L274f4:
	mov eax, 4294967295
	jmp .L2759b
.L274fe:
	inc edi
	vmovq xmm0, rbx
	xor r8d, r8d
	lea r9, [rip + memory_access_address_log]
	mov eax, edi
	mov edx, edi
	shr eax, 2
	and edx, 124
	shl rax, 5
	vpbroadcastq ymm0, xmm0
	add rax, -32
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L27530:
	vpcmpeqq ymm1, ymm0, ymmword ptr [r8 + r9]
	vmovmskpd r10d, ymm1
	test r10d, r10d
	jne .L27548
	cmp rax, r8
	lea r8, [r8 + 32]
	jne .L27530
.L27548:
	mov eax, 4294967295
	test r10b, r10b
	jne .L2759b
	cmp edx, edi
	jne .L273fd
.L2755a:
	mov eax, 4294967295
	cmp ecx, 63
	ja .L2759b
.L27564:
	lea eax, [rcx + 1]
	lea rdi, [rip + aGuardS0xLxUByt]
	lea rsi, [rip + aWriteTo]
	mov rdx, rbx
	mov dword ptr [rip + memory_access_log_index], eax
	lea rax, [rip + memory_access_address_log]
	mov qword ptr [rax + 8*rcx], rbx
	mov ecx, r14d
	xor eax, eax
	vzeroupper
	call log_printf
	mov eax, 4294967295
.L2759b:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L275ab:
	mov rcx, qword ptr [rbp - 40]
	mov eax, 4294967295
	test cl, 1
	je .L2759b
	mov edx, 39
	test cl, cl
	js .L276e3
	mov eax, 2334
	and rcx, r12
	lea rsi, [rbp - 40]
	mov edx, 8
	bextr rdi, rbx, rax
	shl rdi, 3
	add rdi, qword ptr [r15 + 32]
	add rdi, rcx
	.byte 0x67,0xe8,0x03,0xb8,0xfd,0xff
	test eax, eax
	jne .L274f4
	mov rcx, qword ptr [rbp - 40]
	mov eax, 4294967295
	test cl, 1
	je .L2759b
	mov edx, 30
	test cl, cl
	js .L276e3
	mov eax, 2325
	and rcx, r12
	lea rsi, [rbp - 40]
	mov edx, 8
	bextr edi, ebx, eax
	shl rdi, 3
	add rdi, qword ptr [r15 + 32]
	add rdi, rcx
	.byte 0x67,0xe8,0xb9,0xb7,0xfd,0xff
	test eax, eax
	jne .L274f4
	mov rcx, qword ptr [rbp - 40]
	test cl, 1
	je .L274f4
	mov edx, 21
	test cl, cl
	js .L276de
	mov eax, 2316
	mov edx, 512
	lea rsi, [r15 + 40]
	bextr edi, ebx, eax
	mov eax, ebx
	and eax, 4095
	sub edx, edi
	lea eax, [r14 + rax + 4095]
	mov r14d, 128
	shr eax, 12
	cmp eax, edx
	cmovb edx, eax
	cmp edx, 128
	cmovb r14d, edx
	shl rdi, 3
	add rdi, qword ptr [r15 + 32]
	and rcx, r12
	lea edx, [8*r14]
	add rdi, rcx
	.byte 0x67,0xe8,0x3f,0xb7,0xfd,0xff
	test eax, eax
	mov eax, 4294967295
	jne .L2759b
	and rbx, -4096
	shl r14d, 12
	mov qword ptr [r15 + 24], 0
	add r14, rbx
	mov qword ptr [r15 + 8], rbx
	mov qword ptr [r15 + 16], r14
	jmp .L2772c
.L276de:
	mov eax, 4294967295
.L276e3:
	bt rcx, 58
	jae .L276f7
	test byte ptr [rip + is_game_code_locked], 1
	jne .L2759b
.L276f7:
	mov eax, 1
	shlx rax, rax, rdx
	bzhi rdx, rbx, rdx
	sub r12, rax
	add rax, rbx
	add r12, 4096
	sub rax, rdx
	and rcx, r12
	add rcx, rdx
	add rcx, qword ptr [r15 + 32]
	mov qword ptr [r15 + 24], rcx
	mov qword ptr [r15 + 8], rbx
	mov qword ptr [r15 + 16], rax
.L2772c:
	xor eax, eax
	jmp .L2759b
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
	.size map_game_write_range, . - map_game_write_range
.endif

// Writes into the game through kernel memory after checking the process is safe.
.ifndef FROM_C_write_game_memory_direct_93ce0
	.section .text.write_game_memory_direct_93ce0,"ax",@progbits
	.globl write_game_memory_direct_93ce0
	.type write_game_memory_direct_93ce0,@function
write_game_memory_direct_93ce0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rcx
	mov r12d, edx
	mov r15, rsi
	mov qword ptr [rbp - 48], rdi
	cmp rdi, qword ptr [rcx + 8]
	jb .L93e6d
	mov r13, qword ptr [rbx + 16]
	cmp rdi, r13
	jae .L93e6d
	lea rax, [rip + data_aba050]
	mov qword ptr [rbp - 72], r15
	mov r14, qword ptr [rax]
.L93d23:
	cmp r12d, 32768
	mov eax, 32768
	mov r15, r13
	lea rsi, [rbp - 64]
	mov edx, 16
	cmovb eax, r12d
	sub r15, rdi
	cmp r15, rax
	cmovae r15, rax
	mov rax, qword ptr [rbx]
	lea rdi, [rax + r14 - 12]
	.byte 0x67,0xe8,0x99,0xf0,0xf6,0xff
	test eax, eax
	jne .L93eef
	mov eax, dword ptr [rbp - 52]
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	jne .L93eef
	cmp dword ptr [rip + is_direct_write_usable_v1003], 0
	jne .L93d94
	cmp dword ptr [rbp - 56], 1
	mov eax, 4294967294
	jne .L93ef4
	mov ecx, 8192
	and ecx, dword ptr [rbp - 64]
	jne .L93ef4
.L93d94:
	mov rax, qword ptr [rbp - 48]
	cmp r13, rax
	je .L93e65
	xor r12d, r12d
	movabs r13, 4503599627366400
.L93dae:
	mov r14d, r12d
	mov rsi, qword ptr [rbx + 24]
	lea rcx, [rax + r14]
	mov rax, qword ptr [rbx + 8]
	test rsi, rsi
	je .L93dca
	add rsi, rcx
	sub rsi, rax
	jmp .L93e0d
.L93dca:
	mov rdx, rcx
	sub rdx, rax
	mov eax, 4294967295
	shr rdx, 12
	mov rdx, qword ptr [rbx + 8*rdx + 40]
	test dl, 1
	je .L93ef4
	bt rdx, 58
	jae .L93dfb
	test byte ptr [rip + is_game_code_locked_v1003], 1
	jne .L93ef4
.L93dfb:
	mov esi, ecx
	and rdx, r13
	and esi, 4095
	or rsi, rdx
	add rsi, qword ptr [rbx + 32]
.L93e0d:
	mov eax, 4294967295
	test rsi, rsi
	je .L93ef4
	mov r12d, r15d
	and ecx, 4095
	mov eax, 4096
	sub eax, ecx
	sub r12d, r14d
	cmp eax, r12d
	cmovb r12d, eax
	mov rax, qword ptr [rbp - 72]
	mov rdx, r12
	lea rdi, [rax + r14]
	.byte 0x67,0xe8,0xca,0xed,0xf6,0xff
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L93ef4
	mov rax, qword ptr [rbp - 48]
	add r12d, r14d
	cmp r12d, r15d
	jb .L93dae
.L93e65:
	mov eax, r15d
	jmp .L93ef4
.L93e6d:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	.byte 0x67,0xe8,0xa7,0xf1,0xf6,0xff
	lea rcx, [rip + data_aba050]
	lea rsi, [rbp - 64]
	mov edx, 16
	mov r14, qword ptr [rcx]
	lea rdi, [rax + r14 - 12]
	.byte 0x67,0xe8,0x59,0xef,0xf6,0xff
	test eax, eax
	jne .L93eef
	mov eax, dword ptr [rbp - 52]
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	jne .L93eef
	cmp dword ptr [rip + is_direct_write_usable_v1003], 0
	mov qword ptr [rbp - 72], r15
	jne .L93ec8
	cmp dword ptr [rbp - 56], 1
	mov eax, 4294967294
	jne .L93ef4
	mov ecx, 8192
	and ecx, dword ptr [rbp - 64]
	jne .L93ef4
.L93ec8:
	mov rdi, qword ptr [rbp - 48]
	mov esi, r12d
	mov rdx, rbx
	call map_game_write_range_93f10
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L93ef4
	mov r13, qword ptr [rbx + 16]
	mov rdi, qword ptr [rbp - 48]
	jmp .L93d23
.L93eef:
	mov eax, 4294967294
.L93ef4:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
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
	int3
	.size write_game_memory_direct_93ce0, . - write_game_memory_direct_93ce0
.endif

// Checks a write target and finds its physical pages for a direct write.
.ifndef FROM_C_map_game_write_range_93f10
	.section .text.map_game_write_range_93f10,"ax",@progbits
	.globl map_game_write_range_93f10
	.type map_game_write_range_93f10,@function
map_game_write_range_93f10:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	movabs rax, 34359738368
	mov r12d, esi
	mov r15, rdx
	mov r14d, esi
	mov rbx, rdi
	mov qword ptr [rdx + 16], 0
	lea rcx, [rax + 16384]
	cmp rdi, rcx
	setae cl
	add r12, rdi
	cmp r12, rax
	setbe al
	or al, cl
	jne .L93f64
	.byte 0x67,0xe8,0x03,0xe1,0xf6,0xff
	cmp eax, 335544319
	ja .L93f95
.L93f64:
	cmp dword ptr [rip + is_game_image_low_v1003], 0
	jne .L93ffb
	mov rax, qword ptr [rip + game_image_base_v1003]
	lea rcx, [rax + 153927680]
	cmp rbx, rcx
	setae cl
	add rax, 4194304
	cmp r12, rax
	setbe al
	or al, cl
	jne .L93ffb
.L93f95:
	mov ecx, dword ptr [rip + memory_access_log_index_v1003]
	test rcx, rcx
	je .L94124
	lea esi, [rcx - 1]
	mov edi, 63
	cmp esi, 63
	cmovb edi, esi
	cmp ecx, 4
	jae .L940be
	xor edx, edx
.L93fbd:
	mov esi, esi
	mov eax, 63
	lea rdi, [rip + memory_access_address_log_v1003]
	cmp rsi, 63
	cmovb rax, rsi
	xor esi, esi
	sub rax, rdx
	shl edx, 3
	inc rax
	.byte 0x66,0x90
.L93fe0:
	lea r8, [rdx + 8*rsi]
	cmp qword ptr [rdi + r8], rbx
	je .L940b4
	inc rsi
	cmp rax, rsi
	jne .L93fe0
	jmp .L9411a
.L93ffb:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	.byte 0x67,0xe8,0x19,0xf0,0xf6,0xff
	lea rcx, [rip + kernel_page_map_address]
	test rax, rax
	mov rdi, rax
	mov qword ptr [r15], rax
	setne al
	mov r12, qword ptr [rcx]
	test r12, r12
	setne cl
	and cl, al
	mov eax, 4294967295
	cmp cl, 1
	jne .L9415b
	lea rax, [rip + kernel_access_data_aba058]
	lea rsi, [rbp - 48]
	mov edx, 8
	add rdi, qword ptr [rax]
	.byte 0x67,0xe8,0xa4,0xed,0xf6,0xff
	test eax, eax
	jne .L940b4
	mov rax, qword ptr [rbp - 48]
	lea rsi, [rbp - 64]
	mov edx, 16
	lea rdi, [r12 + rax + 32]
	.byte 0x67,0xe8,0x88,0xed,0xf6,0xff
	test eax, eax
	jne .L940b4
	mov rcx, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 64]
	mov edx, 2343
	movabs r12, 4503599627366400
	lea rsi, [rbp - 40]
	bextr rdx, rbx, rdx
	sub rax, rcx
	mov qword ptr [rbp - 40], rcx
	and rcx, r12
	lea rdi, [rax + 8*rdx]
	mov edx, 8
	mov qword ptr [r15 + 32], rax
	add rdi, rcx
	.byte 0x67,0xe8,0x44,0xed,0xf6,0xff
	test eax, eax
	je .L9416b
.L940b4:
	mov eax, 4294967295
	jmp .L9415b
.L940be:
	inc edi
	vmovq xmm0, rbx
	xor r8d, r8d
	lea r9, [rip + memory_access_address_log_v1003]
	mov eax, edi
	mov edx, edi
	shr eax, 2
	and edx, 124
	shl rax, 5
	vpbroadcastq ymm0, xmm0
	add rax, -32
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L940f0:
	vpcmpeqq ymm1, ymm0, ymmword ptr [r8 + r9]
	vmovmskpd r10d, ymm1
	test r10d, r10d
	jne .L94108
	cmp rax, r8
	lea r8, [r8 + 32]
	jne .L940f0
.L94108:
	mov eax, 4294967295
	test r10b, r10b
	jne .L9415b
	cmp edx, edi
	jne .L93fbd
.L9411a:
	mov eax, 4294967295
	cmp ecx, 63
	ja .L9415b
.L94124:
	lea eax, [rcx + 1]
	lea rdi, [rip + aGuardS0xLxUByt]
	lea rsi, [rip + aWriteTo]
	mov rdx, rbx
	mov dword ptr [rip + memory_access_log_index_v1003], eax
	lea rax, [rip + memory_access_address_log_v1003]
	mov qword ptr [rax + 8*rcx], rbx
	mov ecx, r14d
	xor eax, eax
	vzeroupper
	call log_printf_7eef0
	mov eax, 4294967295
.L9415b:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L9416b:
	mov rcx, qword ptr [rbp - 40]
	mov eax, 4294967295
	test cl, 1
	je .L9415b
	mov edx, 39
	test cl, cl
	js .L942a3
	mov eax, 2334
	and rcx, r12
	lea rsi, [rbp - 40]
	mov edx, 8
	bextr rdi, rbx, rax
	shl rdi, 3
	add rdi, qword ptr [r15 + 32]
	add rdi, rcx
	.byte 0x67,0xe8,0x43,0xec,0xf6,0xff
	test eax, eax
	jne .L940b4
	mov rcx, qword ptr [rbp - 40]
	mov eax, 4294967295
	test cl, 1
	je .L9415b
	mov edx, 30
	test cl, cl
	js .L942a3
	mov eax, 2325
	and rcx, r12
	lea rsi, [rbp - 40]
	mov edx, 8
	bextr edi, ebx, eax
	shl rdi, 3
	add rdi, qword ptr [r15 + 32]
	add rdi, rcx
	.byte 0x67,0xe8,0xf9,0xeb,0xf6,0xff
	test eax, eax
	jne .L940b4
	mov rcx, qword ptr [rbp - 40]
	test cl, 1
	je .L940b4
	mov edx, 21
	test cl, cl
	js .L9429e
	mov eax, 2316
	mov edx, 512
	lea rsi, [r15 + 40]
	bextr edi, ebx, eax
	mov eax, ebx
	and eax, 4095
	sub edx, edi
	lea eax, [r14 + rax + 4095]
	mov r14d, 128
	shr eax, 12
	cmp eax, edx
	cmovb edx, eax
	cmp edx, 128
	cmovb r14d, edx
	shl rdi, 3
	add rdi, qword ptr [r15 + 32]
	and rcx, r12
	lea edx, [8*r14]
	add rdi, rcx
	.byte 0x67,0xe8,0x7f,0xeb,0xf6,0xff
	test eax, eax
	mov eax, 4294967295
	jne .L9415b
	and rbx, -4096
	shl r14d, 12
	mov qword ptr [r15 + 24], 0
	add r14, rbx
	mov qword ptr [r15 + 8], rbx
	mov qword ptr [r15 + 16], r14
	jmp .L942ec
.L9429e:
	mov eax, 4294967295
.L942a3:
	bt rcx, 58
	jae .L942b7
	test byte ptr [rip + is_game_code_locked_v1003], 1
	jne .L9415b
.L942b7:
	mov eax, 1
	shlx rax, rax, rdx
	bzhi rdx, rbx, rdx
	sub r12, rax
	add rax, rbx
	add r12, 4096
	sub rax, rdx
	and rcx, r12
	add rcx, rdx
	add rcx, qword ptr [r15 + 32]
	mov qword ptr [r15 + 24], rcx
	mov qword ptr [r15 + 8], rbx
	mov qword ptr [r15 + 16], rax
.L942ec:
	xor eax, eax
	jmp .L9415b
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
	.size map_game_write_range_93f10, . - map_game_write_range_93f10
.endif
