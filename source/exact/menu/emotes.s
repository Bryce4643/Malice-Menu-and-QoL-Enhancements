// The exact code of menu/emotes.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Clears the state of all 129 emote slots.
.ifndef FROM_C_clear_emote_slots
	.section .text.clear_emote_slots,"ax",@progbits
	.globl clear_emote_slots
	.type clear_emote_slots,@function
clear_emote_slots:
	mov rax, qword ptr [rip + loaded_emotes_data]
	xor ecx, ecx
	mov rdx, rax
.Ldcc1b:
	test rax, rax
	je .Ldcc3c
	cmp rcx, 129
	jae .Ldcc3c
	mov qword ptr [rdx], 0
	inc rcx
	add rdx, 47680
	jmp .Ldcc1b
.Ldcc3c:
	ret
	.size clear_emote_slots, . - clear_emote_slots
.endif

// Returns the address of one clip in the emote file.
.ifndef FROM_C_get_emote_clip_data
	.section .text.get_emote_clip_data,"ax",@progbits
	.globl get_emote_clip_data
	.type get_emote_clip_data,@function
get_emote_clip_data:
	test rdi, rdi
	je .Ldccd3
	mov rax, rdi
	cmp esi, dword ptr [rdi + 12]
	jae .Ldccd3
	mov ecx, esi
	shl rcx, 7
	lea rcx, [rax + rcx + 16]
	test edx, edx
	je .Ldccca
	mov edx, dword ptr [rcx + 96]
	test edx, edx
	jne .Ldcccd
.Ldccca:
	mov edx, dword ptr [rcx + 88]
.Ldcccd:
	mov ecx, edx
	add rax, rcx
	ret
.Ldccd3:
	xor eax, eax
	ret
	.size get_emote_clip_data, . - get_emote_clip_data
.endif

// Restores a ped's bones when its emote ends and frees the slot.
.ifndef FROM_C_end_emote_on_slot
	.section .text.end_emote_on_slot,"ax",@progbits
	.globl end_emote_on_slot
	.type end_emote_on_slot,@function
end_emote_on_slot:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov edi, dword ptr [rdi + 39264]
	test edi, edi
	je .Ldcd3d
	and edi, 131071
	call get_ped_by_pool_index
	test rax, rax
	je .Ldcd15
	mov ecx, dword ptr [rax + 156]
	cmp ecx, dword ptr [rbx + 39264]
	jne .Ldcd15
	mov rdi, rax
	call get_ped_skeleton
	mov r14, rax
	jmp .Ldcd18
.Ldcd15:
	xor r14d, r14d
.Ldcd18:
	and qword ptr [rbx + 40], 0
	mov rdi, rbx
	mov rsi, r14
	call restore_original_bone_values
	test eax, eax
	jle .Ldcd36
	mov eax, GAME_CODE_1CFF300
	mov rdi, r14
	call rax
.Ldcd36:
	and dword ptr [rbx + 39264], 0
.Ldcd3d:
	pop rbx
	pop r14
	pop rbp
	ret
	.size end_emote_on_slot, . - end_emote_on_slot
.endif

// Poses one ped for the current emote, blending in body, head and root.
.ifndef FROM_C_apply_emote_to_ped
	.section .text.apply_emote_to_ped,"ax",@progbits
	.globl apply_emote_to_ped
	.type apply_emote_to_ped,@function
apply_emote_to_ped:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov r15d, dword ptr [rsi + 4668]
	and dword ptr [rsi + 4668], 0
	mov qword ptr [rbp - 88], rdi
	mov rdi, r8
	mov r13, r9
	mov r14, r8
	mov r12, rcx
	mov qword ptr [rbp - 80], rdx
	mov rbx, rsi
	call is_valid_pointer
	test eax, eax
	je .Ldd34c
	test r12, r12
	setne al
	test r15d, r15d
	setne cl
	or cl, al
	cmp cl, 1
	jne .Ldd34c
	mov eax, dword ptr [r14 + 156]
	test r15, r15
	je .Ldd1de
	cmp dword ptr [rbx + 4672], eax
	je .Ldd1f2
.Ldd1de:
	test r12, r12
	je .Ldd34c
	cmp dword ptr [r12 + 32], eax
	jne .Ldd34c
.Ldd1f2:
	mov rdi, r14
	mov dword ptr [rbp - 44], eax
	call get_ped_skeleton
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	test eax, eax
	je .Ldd34c
	mov rdi, qword ptr [r14]
	mov esi, dword ptr [r14 + 468]
	mov r8d, dword ptr [r14 + 472]
	mov rdx, r14
	test r13, r13
	je .Ldd274
	mov rax, qword ptr [rbp - 88]
	xor r14d, r14d
	xor ecx, ecx
	add rax, 325424
.Ldd238:
	cmp rax, rbx
	jae .Ldd274
	test rcx, rcx
	je .Ldd24b
	cmp dword ptr [rax + 4668], 0
	je .Ldd265
.Ldd24b:
	cmp qword ptr [rax + 4688], rdx
	je .Ldd34f
	cmp qword ptr [rax + 4696], rdi
	je .Ldd34f
.Ldd265:
	add rcx, -4712
	add rax, 4712
	jmp .Ldd238
.Ldd274:
	mov eax, dword ptr [rbp - 44]
	mov qword ptr [rbp - 96], r8
	mov qword ptr [rbp - 136], rsi
	mov qword ptr [rbp - 72], rdx
	cmp dword ptr [rbx + 4672], eax
	je .Ldd292
	and qword ptr [rbx], 0
.Ldd292:
	mov qword ptr [rbp - 64], rdi
	call is_valid_pointer
	mov rdx, qword ptr [rbp - 96]
	test edx, edx
	setne cl
	and cl, al
	cmp cl, 1
	jne .Ldd34c
	mov rcx, qword ptr [rbp - 136]
	cmp edx, ecx
	seta al
	cmp ecx, 4096
	setae cl
	or cl, al
	jne .Ldd34c
	mov rsi, qword ptr [rbp - 72]
	mov rdi, rbx
	call build_skeleton_bone_map
	test eax, eax
	je .Ldd34c
	mov rdx, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 64]
	xor esi, esi
	xor r14d, r14d
	imul eax, edx, 96
	lea rax, [rcx + rax + 48]
	mov rcx, qword ptr [rbp - 88]
	mov qword ptr [rbp - 128], rax
	lea rdi, [rcx + 425808]
	mov qword ptr [rbp - 120], rdi
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xf6,0x2c,0xf2,0xff
.else
	.byte 0x67,0xe8,0xd1,0x2a,0xf2,0xff
.endif
	mov rdi, qword ptr [rbp - 120]
	mov r11, qword ptr [rbp - 128]
	mov rsi, qword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 136]
	xor eax, eax
.Ldd31f:
	cmp r8, rax
	je .Ldd364
	movsx ecx, word ptr [r11 + 2*rax]
	cmp ecx, -1
	jl .Ldd34f
	cmp dword ptr [rbp - 96], ecx
	jle .Ldd34f
	test cx, cx
	js .Ldd347
	mov ecx, ecx
	mov dl, byte ptr [rdi + rcx]
	cmp dl, 1
	ja .Ldd347
	inc dl
	mov byte ptr [rdi + rcx], dl
.Ldd347:
	inc rax
	jmp .Ldd31f
.Ldd34c:
	xor r14d, r14d
.Ldd34f:
	mov rax, r14
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ldd364:
	mov r14, qword ptr [rbx]
	mov r10, qword ptr [rbp - 64]
	test r12, r12
	je .Ldd409
	mov eax, dword ptr [rbp - 44]
	cmp dword ptr [r12 + 32], eax
	jne .Ldd40c
	cmp dword ptr [r12], 1
	setne dl
	sete al
	cmp qword ptr [rbp - 80], 0
	sete cl
	or cl, al
	mov eax, dword ptr [rbp - 44]
	jne .Ldd40e
	mov rcx, qword ptr [rbp - 80]
	mov dl, 1
	cmp qword ptr [rcx], rsi
	jne .Ldd40e
	mov eax, dword ptr [GAME_EB99614]
	mov ecx, dword ptr [rcx + 37248]
	sub eax, ecx
	cmp eax, 1
	mov eax, dword ptr [rbp - 44]
	ja .Ldd40e
	mov qword ptr [rbx + 4688], rsi
	mov qword ptr [rbx + 4696], r10
	mov rbx, qword ptr [rbp - 80]
	cmp dword ptr [r12], 3
	je .Ldd3e8
	lea rdi, [rbx + 8]
	call try_lock_spinlock
	mov rsi, qword ptr [rbp - 72]
	test eax, eax
	je .Ldd3fe
.Ldd3e8:
	mov rdi, rbx
	call fit_pose_to_skeleton
	cmp dword ptr [r12], 3
	je .Ldd3fe
	mov dword ptr [rbx + 8], 0
.Ldd3fe:
	inc dword ptr [rip + int_2d0dd8]
	jmp .Ldd34f
.Ldd409:
	mov eax, dword ptr [rbp - 44]
.Ldd40c:
	xor edx, edx
.Ldd40e:
	test r15, r15
	je .Ldd597
	cmp eax, dword ptr [rbx + 4672]
	jne .Ldd597
	cmp qword ptr [rbx + 4688], rsi
	jne .Ldd597
	cmp qword ptr [rbx + 4696], r10
	jne .Ldd597
	cmp qword ptr [rbx + 4704], r14
	jne .Ldd597
	cmp dword ptr [rbx + 4680], r8d
	jne .Ldd597
	mov rcx, qword ptr [rbp - 96]
	mov qword ptr [rbp - 56], 0
	cmp dword ptr [rbx + 4676], ecx
	jne .Ldd59f
	mov rsi, rbx
	xor edi, edi
	mov dword ptr [rbp - 140], edx
.Ldd47a:
	cmp rdi, r15
	je .Ldd887
	imul rax, rdi, 60
	lea rdx, [rbx + 168]
	movsx rcx, word ptr [rdx + rax + 2]
	movsx rax, word ptr [rdx + rax]
	cmp word ptr [r11 + 2*rcx], ax
	jne .Ldd58b
	mov rcx, qword ptr [rbp - 120]
	cmp byte ptr [rcx + rax], 1
	jne .Ldd58b
	imul rax, rax, 48
	xor ecx, ecx
	mov qword ptr [rbp - 104], rsi
	mov qword ptr [rbp - 112], rdi
	add rax, r10
	mov qword ptr [rbp - 200], rax
.Ldd4ca:
	cmp rcx, 27
	ja .Ldd58b
	xor eax, eax
	test rcx, rcx
	lea rsi, [rsi + rcx + 200]
	mov qword ptr [rbp - 168], rcx
	sete al
	lea rdx, [4*rax + 12]
	mov rax, qword ptr [rbp - 200]
	mov qword ptr [rbp - 160], rdx
	lea rdi, [rax + rcx]
	mov qword ptr [rbp - 152], rdi
	call memcmp
	test eax, eax
	jne .Ldd56b
	mov rax, qword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 168]
	mov rdi, qword ptr [rbp - 152]
	mov rdx, qword ptr [rbp - 160]
	lea rsi, [rax + rcx + 172]
	mov qword ptr [rbp - 192], rsi
	call memcmp
	test eax, eax
	je .Ldd56b
	mov rdi, qword ptr [rbp - 152]
	mov rsi, qword ptr [rbp - 192]
	mov rdx, qword ptr [rbp - 160]
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xd6,0x2a,0xf2,0xff
.else
	.byte 0x67,0xe8,0xb1,0x28,0xf2,0xff
.endif
	mov rax, qword ptr [rbp - 56]
	inc eax
	mov qword ptr [rbp - 56], rax
.Ldd56b:
	mov rcx, qword ptr [rbp - 168]
	mov r10, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 104]
	mov rdi, qword ptr [rbp - 112]
	mov r11, qword ptr [rbp - 128]
	add rcx, 16
	jmp .Ldd4ca
.Ldd58b:
	inc rdi
	add rsi, 60
	jmp .Ldd47a
.Ldd597:
	mov qword ptr [rbp - 56], 0
.Ldd59f:
	mov r15, qword ptr [rbp - 80]
	test r12, r12
	je .Ldd864
	cmp dword ptr [r12 + 32], eax
	jne .Ldd864
	mov dword ptr [rbx + 4672], eax
	test dl, dl
	je .Ldd602
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rbx + 4688], rax
	mov rax, qword ptr [rbp - 96]
	mov qword ptr [rbx + 4696], r10
	mov qword ptr [rbx + 4704], r14
	mov dword ptr [rbx + 4680], r8d
	mov dword ptr [rbx + 4676], eax
	cmp dword ptr [r12], 3
	jne .Ldd761
	add r15, 4240
	jmp .Ldd791
.Ldd602:
	mov rax, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 72]
	mov rsi, rbx
	lea rdi, [rax + 419664]
	call capture_ped_bone_pose
	test eax, eax
	je .Ldd864
	movsxd rax, dword ptr [r12 + 20]
	mov r8, qword ptr [rbp - 88]
	vmovss xmm0, dword ptr [rip + int_2408ec]
	vmovss xmm1, dword ptr [rip + int_23ff0c]
	lea rdi, [rbp - 174]
	xor r9d, r9d
	imul rax, rax, 1072
	lea rsi, [r8 + 421200]
	lea rdx, [rax + r8 + 1680]
	mov dword ptr [rdx + 12], 0
	mov ecx, dword ptr [r12 + 4]
	mov qword ptr [rbp - 80], rdx
	mov dword ptr [rdx + 8], ecx
	lea rcx, [rax + r8 + 1696]
	mov qword ptr [rdx], r14
	lea rdx, [r8 + 420000]
	lea r8, [rax + r8 + 1704]
	mov r11, rcx
.Ldd68a:
	cmp r9, 75
	je .Ldd74a
	mov rax, qword ptr [rbp - 88]
	cmp byte ptr [rax + r9 + 419920], 0
	je .Ldd6f8
	mov r15, r9
	xor r10d, r10d
	shl r15, 4
	lea r13, [rdx + r15]
.Ldd6b1:
	cmp r10, 4
	je .Ldd6d2
	mov eax, r10d
	and eax, 3
	vmulss xmm2, xmm1, dword ptr [r13 + 4*rax]
	vcvttss2si eax, xmm2
	mov word ptr [r11 + 2*r10], ax
	inc r10
	jmp .Ldd6b1
.Ldd6d2:
	add r15, rsi
	xor eax, eax
.Ldd6d7:
	cmp rax, 3
	je .Ldd73a
	mov r10d, eax
	and r10d, 3
	vmulss xmm2, xmm0, dword ptr [r15 + 4*r10]
	vcvttss2si r10d, xmm2
	mov word ptr [r8 + 2*rax], r10w
	inc rax
	jmp .Ldd6d7
.Ldd6f8:
	imul r15, r9, 14
	and word ptr [rbp - 182], 0
	add r15, rcx
	push 2
	pop rax
.Ldd70a:
	and word ptr [rbp + rax - 182], 0
	add rax, 2
	cmp rax, 8
	jne .Ldd70a
	and word ptr [rdi + 4], 0
	and dword ptr [rdi], 0
	mov rax, qword ptr [rbp - 182]
	mov r13, qword ptr [rbp - 176]
	mov qword ptr [r15 + 6], r13
	mov qword ptr [r15], rax
.Ldd73a:
	inc r9
	add r11, 14
	add r8, 14
	jmp .Ldd68a
.Ldd74a:
	mov eax, dword ptr [r12 + 12]
	mov rcx, qword ptr [rbp - 80]
	mov dword ptr [rcx + 12], eax
	inc dword ptr [rip + emotes_int_2d1994]
	jmp .Ldd864
.Ldd761:
	mov rsi, qword ptr [rbp - 88]
	test r13, r13
	mov rdx, r12
	cmove r13, r14
	mov rcx, r13
	lea r15, [rsi + 419664]
	mov rdi, r15
	call blend_stored_pose_frames
	mov r11, qword ptr [rbp - 128]
	mov r10, qword ptr [rbp - 64]
	test eax, eax
	je .Ldd864
.Ldd791:
	lea rax, [rbx + 168]
	lea rcx, [r15 + 336]
	xor edx, edx
.Ldd7a1:
	cmp rdx, 75
	je .Ldd864
	movsx rsi, word ptr [rbx + 2*rdx + 12]
	test rsi, rsi
	js .Ldd858
	movsx rdi, word ptr [r11 + 2*rsi]
	test rdi, rdi
	js .Ldd858
	mov r8, qword ptr [rbp - 120]
	cmp byte ptr [r8 + rdi], 1
	jne .Ldd858
	cmp byte ptr [r15 + rdx + 256], 0
	je .Ldd858
	mov r8d, dword ptr [rbx + 4668]
	lea r9d, [r8 + 1]
	imul r8, r8, 60
	mov dword ptr [rbx + 4668], r9d
	mov word ptr [rax + r8], di
	mov word ptr [rax + r8 + 2], si
	imul rsi, rdi, 48
	vmovups xmm0, xmmword ptr [r10 + rsi]
	vmovups xmm1, xmmword ptr [r10 + rsi + 12]
	vmovups xmmword ptr [rax + r8 + 16], xmm1
	vmovups xmmword ptr [rax + r8 + 4], xmm0
	vmovups xmm0, xmmword ptr [rcx]
	vmovups xmmword ptr [rax + r8 + 32], xmm0
	mov rdi, qword ptr [rcx + 1200]
	mov qword ptr [rax + r8 + 48], rdi
	mov edi, dword ptr [rcx + 1208]
	mov dword ptr [rax + r8 + 56], edi
	vmovups xmmword ptr [r10 + rsi], xmm0
	vmovups xmm0, xmmword ptr [rax + r8 + 44]
	vmovups xmmword ptr [r10 + rsi + 12], xmm0
.Ldd858:
	inc rdx
	add rcx, 16
	jmp .Ldd7a1
.Ldd864:
	cmp byte ptr [rbp - 56], 0
	jne .Ldd877
	cmp dword ptr [rbx + 4668], 0
	je .Ldd34f
.Ldd877:
	mov rdi, qword ptr [rbp - 72]
	mov eax, GAME_CODE_1CFF300
	call rax
	jmp .Ldd34f
.Ldd887:
	cmp dword ptr [rbp - 56], 0
	mov r8, qword ptr [rbp - 136]
	mov edx, dword ptr [rbp - 140]
	setne al
	mov qword ptr [rbp - 56], rax
	mov eax, dword ptr [rbp - 44]
	jmp .Ldd59f
	.size apply_emote_to_ped, . - apply_emote_to_ped
.endif

// Returns how many emotes are loaded.
.ifndef FROM_C_get_emote_count
	.section .text.get_emote_count,"ax",@progbits
	.globl get_emote_count
	.type get_emote_count,@function
get_emote_count:
	mov rax, qword ptr [rip + emote_table]
	test rax, rax
	je .Le0c30
	mov eax, dword ptr [rax + 12]
	ret
.Le0c30:
	xor eax, eax
	ret
	.size get_emote_count, . - get_emote_count
.endif

// Unsure: clears the stored ped targets and related selections.
.ifndef FROM_C_reset_emote_targets
	.section .text.reset_emote_targets,"ax",@progbits
	.globl reset_emote_targets
	.type reset_emote_targets,@function
reset_emote_targets:
	and dword ptr [rip + int_2d3ff0], 0
	mov dword ptr [rip + selected_time_effect_entry], 0
	test edi, edi
	je .Le0c91
.Le0c5d:
	push -128
	pop rax
	lea rcx, [rip + emote_target_list]
.Le0c67:
	test rax, rax
	je .Le0c81
	mov byte ptr [rax + rcx + 665], 0
	and dword ptr [rcx + 4*rax + 524], 0
	inc rax
	jmp .Le0c67
.Le0c81:
	and dword ptr [rip + is_emote_targeting_active], 0
	and dword ptr [rip + int_2d42b0], 0
	jmp .Le0c9a
.Le0c91:
	cmp dword ptr [rip + is_emote_group_mode_on], 0
	je .Le0c5d
.Le0c9a:
	inc dword ptr [rip + game_native_call_count]
	ret
	.size reset_emote_targets, . - reset_emote_targets
.endif

// Computes how much memory the emote data needs.
.ifndef FROM_C_get_emote_memory_size
	.section .text.get_emote_memory_size,"ax",@progbits
	.globl get_emote_memory_size
	.type get_emote_memory_size,@function
get_emote_memory_size:
	mov eax, edi
	add rax, 63
	and rax, -64
	add rax, 12850928
	ret
	.size get_emote_memory_size, . - get_emote_memory_size
.endif

// Checks the loaded emotes.bin and takes its dances into use.
.ifndef FROM_C_load_emotes_file
	.section .text.load_emotes_file,"ax",@progbits
	.globl load_emotes_file
	.type load_emotes_file,@function
load_emotes_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	movabs r12, 627065227032
	mov ebx, edi
	mov r14, qword ptr [r12]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Le0e25
	mov rax, qword ptr [r12 - 8]
	movabs rcx, 13887155328599372
	cmp rax, rcx
	jne .Le0e25
	mov edi, ebx
	call get_emote_memory_size
	mov r15, rax
	mov eax, dword ptr [r12 + 8]
	cmp r15, rax
	ja .Le0e25
	test r14, r14
	sete al
	cmp ebx, 16
	setb cl
	or cl, al
	jne .Le0e25
	cmp dword ptr [r14], 827344214
	jne .Le0e25
	cmp dword ptr [r14 + 4], 1
	jne .Le0e25
	cmp dword ptr [r14 + 8], ebx
	jne .Le0e25
	mov eax, dword ptr [r14 + 12]
	mov rcx, rax
	add eax, 4294967039
	cmp eax, 4294967040
	jb .Le0e25
	mov eax, ecx
	shl eax, 7
	or eax, 16
	cmp ebx, eax
	jae .Le0e41
.Le0e25:
	mov dword ptr [r12 + 12], 0
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp report_missing_emotes_file
.Le0e41:
	shl rcx, 7
	xor r13d, r13d
	sub rcx, -128
	mov qword ptr [rbp - 56], rcx
.Le0e50:
	lea rax, [r13 + 128]
	cmp qword ptr [rbp - 56], rax
	je .Le0f7f
	cmp byte ptr [r14 + r13 + 16], 0
	mov qword ptr [rbp - 64], rax
	je .Le0e25
	cmp byte ptr [r14 + r13 + 40], 0
	je .Le0e25
	cmp byte ptr [r14 + r13 + 39], 0
	jne .Le0e25
	cmp byte ptr [r14 + r13 + 87], 0
	jne .Le0e25
	vmovss xmm0, dword ptr [r14 + r13 + 92]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jb .Le0e25
	vmovss xmm1, dword ptr [rip + emotes_int_2401fc]
	vucomiss xmm1, xmm0
	jb .Le0e25
	mov esi, dword ptr [r14 + r13 + 104]
	mov edx, dword ptr [r14 + r13 + 108]
	mov rdi, r14
	call is_emote_clip_valid
	test eax, eax
	je .Le0e25
	mov esi, dword ptr [r14 + r13 + 112]
	mov edi, dword ptr [r14 + r13 + 88]
	test esi, esi
	setne al
	test dil, 2
	sete cl
	cmp al, cl
	je .Le0e25
	mov edx, dword ptr [r14 + r13 + 116]
	mov eax, esi
	or eax, edx
	je .Le0efd
	mov dword ptr [rbp - 44], edi
	mov rdi, r14
	call is_emote_clip_valid
	mov edi, dword ptr [rbp - 44]
	test eax, eax
	je .Le0e25
.Le0efd:
	mov edx, dword ptr [r14 + r13 + 132]
	test edx, edx
	je .Le0f47
	js .Le0e25
	cmp dword ptr [r14 + r13 + 136], edx
	ja .Le0e25
	lea eax, [rdx + 255]
	mov esi, dword ptr [r14 + r13 + 128]
	add edx, edx
	shr eax, 8
	imul eax, eax, 132
	test dil, 32
	mov rdi, r14
	cmovne edx, eax
	call is_range_inside_emote_file
	jmp .Le0f6e
.Le0f47:
	cmp dword ptr [r14 + r13 + 128], 0
	jne .Le0e25
	cmp dword ptr [r14 + r13 + 136], 0
	jne .Le0e25
	xor eax, eax
	test dil, 32
	sete al
.Le0f6e:
	mov r13, qword ptr [rbp - 64]
	test eax, eax
	jne .Le0e50
	jmp .Le0e25
.Le0f7f:
	mov dword ptr [r12 + 12], ebx
	mov ecx, 12850928
	xor eax, eax
	mov rsi, qword ptr [r12]
	lea rdx, [rsi + r15 - 12850928]
	mov rdi, rdx
	rep stosb byte ptr es:[rdi], al
	lea rax, [rsi + r15 - 1633088]
	mov qword ptr [rip + long_2d1448], rdx
	lea rdi, [rip + aViEmotesLoaded]
	mov edx, ebx
	mov qword ptr [rip + emote_frame_memory], rax
	lea rax, [rsi + r15 - 7783808]
	mov qword ptr [rip + loaded_emotes_data], rax
	mov qword ptr [rip + emote_table], r14
	mov dword ptr [rip + emote_load_error_state], 0
	xor eax, eax
	inc dword ptr [rip + game_native_call_count]
	mov esi, dword ptr [r14 + 12]
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
	.size load_emotes_file, . - load_emotes_file
.endif

// Clears the emote state and says that emotes.bin is missing.
.ifndef FROM_C_report_missing_emotes_file
	.section .text.report_missing_emotes_file,"ax",@progbits
	.globl report_missing_emotes_file
	.type report_missing_emotes_file,@function
report_missing_emotes_file:
	push rbp
	mov rbp, rsp
	xor eax, eax
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + aEmotesFileMiss]
	mov dword ptr [rip + emote_load_error_state], eax
	mov dword ptr [rip + is_emote_file_loaded], eax
	vmovups xmmword ptr [rip + block_2d3a9c], xmm0
	and qword ptr [rip + long_2d3aac], 0
	inc dword ptr [rip + game_native_call_count]
	call translate_text
	mov rdi, rax
	pop rbp
	jmp show_refusal_message
	.size report_missing_emotes_file, . - report_missing_emotes_file
.endif

// Validates header, size and bone parents of one emote clip.
.ifndef FROM_C_is_emote_clip_valid
	.section .text.is_emote_clip_valid,"ax",@progbits
	.globl is_emote_clip_valid
	.type is_emote_clip_valid,@function
is_emote_clip_valid:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xor ebx, ebx
	cmp edx, 68
	jb .Le1106
	mov r15d, edx
	mov r12d, esi
	mov r14, rdi
	call is_range_inside_emote_file
	test eax, eax
	je .Le1106
	mov eax, r12d
	cmp dword ptr [r14 + rax], 1312901462
	jne .Le1106
	cmp dword ptr [r14 + rax + 4], 3
	jne .Le1106
	vmovss xmm0, dword ptr [r14 + rax + 8]
	vucomiss xmm0, dword ptr [rip + int_24014c]
	jne .Le1106
	jp .Le1106
	cmp dword ptr [r14 + rax + 16], 66
	jne .Le1106
	mov ecx, dword ptr [r14 + rax + 12]
	cmp dword ptr [r14 + rax + 24], ecx
	jae .Le1106
	cmp ecx, 65535
	ja .Le1106
	cmp dword ptr [r14 + rax + 20], 1
	ja .Le1106
	imul ecx, ecx, 1068
	add ecx, 2180
	cmp r15d, ecx
	jne .Le1106
	lea rax, [rax + r14 + 80]
	xor edx, edx
.Le10d3:
	mov rcx, rdx
	cmp rdx, 66
	je .Le10fd
	movsxd rdx, dword ptr [rax - 4]
	cmp rdx, -1
	jl .Le10fd
	cmp rcx, rdx
	jle .Le10fd
	mov esi, dword ptr [rax]
	lea rdx, [rcx + 1]
	add rax, 32
	add esi, -66
	cmp esi, -68
	ja .Le10d3
.Le10fd:
	xor ebx, ebx
	cmp rcx, 66
	setae bl
.Le1106:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size is_emote_clip_valid, . - is_emote_clip_valid
.endif

// Checks that an offset and size lie aligned within the data.
.ifndef FROM_C_is_range_inside_emote_file
	.section .text.is_range_inside_emote_file,"ax",@progbits
	.globl is_range_inside_emote_file
	.type is_range_inside_emote_file,@function
is_range_inside_emote_file:
	xor eax, eax
	test sil, 15
	je .Le111a
.Le1119:
	ret
.Le111a:
	mov r8d, dword ptr [rdi + 12]
	mov ecx, esi
	shl r8, 7
	cmp r8, rcx
	jae .Le1119
	mov ecx, dword ptr [rdi + 8]
	sub ecx, esi
	jb .Le1119
	xor eax, eax
	cmp edx, ecx
	setbe al
	ret
	.size is_range_inside_emote_file, . - is_range_inside_emote_file
.endif

// Checks that a ped is the right one, free and safe to animate.
.ifndef FROM_C_is_ped_usable_for_emote
	.section .text.is_ped_usable_for_emote,"ax",@progbits
	.globl is_ped_usable_for_emote
	.type is_ped_usable_for_emote,@function
is_ped_usable_for_emote:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	test esi, esi
	jle .Le1611
	cmp esi, 50
	ja .Le1637
	dec esi
	mov edi, esi
	call get_bodyguard_slot
	mov rdi, rax
	call get_entity_from_handle
	cmp rax, rbx
	je .Le161f
	jmp .Le1637
.Le1611:
	jns .Le161f
	mov rdi, rbx
	call is_entity_type_state_three
	test eax, eax
	je .Le1637
.Le161f:
	mov rdi, rbx
	call is_ped_table_value_below_five
	test eax, eax
	je .Le1637
	mov rdi, rbx
	call is_entity_owned_by_online
	test eax, eax
	je .Le1640
.Le1637:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Le1640:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp is_ped_safe_to_use
	.size is_ped_usable_for_emote, . - is_ped_usable_for_emote
.endif

// Asks the game whether a ped is in a state to be animated.
.ifndef FROM_C_can_ped_play_emote
	.section .text.can_ped_play_emote,"ax",@progbits
	.globl can_ped_play_emote
	.type can_ped_play_emote,@function
can_ped_play_emote:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea rbx, [rbp - 32]
	mov r14, rdi
	mov rsi, rbx
	call get_entity_script_handle
	mov rdi, rbx
	call get_entity_from_handle
	xor ebx, ebx
	cmp rax, r14
	jne .Le1737
	xor ebx, ebx
	lea rsi, [rbp - 32]
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_A_PLAYER
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .Le1737
	xor ebx, ebx
	lea rsi, [rbp - 32]
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_HUMAN
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .Le1737
	lea rsi, [rbp - 32]
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_ON_FOOT
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rbx, rax
	and ebx, 1
.Le1737:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size can_ped_play_emote, . - can_ped_play_emote
.endif

// Puts a ped into the list of emote targets by priority.
.ifndef FROM_C_add_ped_to_emote_targets
	.section .text.add_ped_to_emote_targets,"ax",@progbits
	.globl add_ped_to_emote_targets
	.type add_ped_to_emote_targets,@function
add_ped_to_emote_targets:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdi
	mov edi, esi
	vmovss dword ptr [rbp - 52], xmm0
	mov qword ptr [rbp - 64], rcx
	mov r13d, edx
	mov dword ptr [rbp - 44], esi
	call get_emote_target_rank
	mov edx, dword ptr [rbx + 156]
	mov ecx, r13d
	mov qword ptr [rbp - 72], rbx
	mov r12d, eax
	xor ebx, ebx
	sar ecx, 31
	andn eax, ecx, r13d
	mov qword ptr [rbp - 80], rax
	mov dword ptr [rbp - 48], edx
	push 1
	pop r14
	lea r13, [rip + emote_target_list]
	xor r15d, r15d
.Le1812:
	cmp qword ptr [rbp - 80], r15
	je .Le184e
	mov ecx, dword ptr [r13 + 4*r15 + 12]
	cmp ecx, dword ptr [rbp - 48]
	je .Le18a6
	push -1
	pop rax
	test ecx, ecx
	je .Le183b
	movsx edi, byte ptr [r15 + r13 + 537]
	call get_emote_target_rank
.Le183b:
	cmp eax, r12d
	cmovl r12d, eax
	cmovl ebx, r14d
	inc r14
	inc r15
	jmp .Le1812
.Le184e:
	mov r15, qword ptr [rbp - 72]
	test ebx, ebx
	je .Le18b7
	mov edi, dword ptr [rbp - 48]
	and edi, 131071
	call get_ped_by_pool_index
	cmp rax, r15
	jne .Le18b7
	mov esi, dword ptr [rbp - 44]
	mov rdi, r15
	call is_ped_usable_for_emote
	test eax, eax
	je .Le18b7
	vmovss xmm0, dword ptr [rbp - 52]
	mov rsi, qword ptr [rbp - 64]
	mov rdi, r15
	call is_entity_within_range
	test eax, eax
	je .Le18b7
	mov rdi, r15
	call can_ped_play_emote
	test eax, eax
	je .Le18b7
	mov eax, dword ptr [rbp - 48]
	mov r14d, ebx
	mov dword ptr [r13 + 4*r14 + 8], eax
	jmp .Le18ac
.Le18a6:
	cmp dword ptr [rbp - 44], 0
	jle .Le18b7
.Le18ac:
	mov eax, dword ptr [rbp - 44]
	mov byte ptr [r14 + r13 + 536], al
.Le18b7:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size add_ped_to_emote_targets, . - add_ped_to_emote_targets
.endif

// Turns a stored target kind into a priority number.
.ifndef FROM_C_get_emote_target_rank
	.section .text.get_emote_target_rank,"ax",@progbits
	.globl get_emote_target_rank
	.type get_emote_target_rank,@function
get_emote_target_rank:
	mov ecx, edi
	neg ecx
	test edi, edi
	push 2
	pop rax
	cmovle eax, ecx
	ret
	.size get_emote_target_rank, . - get_emote_target_rank
.endif

// Draws and runs the radial emote wheel with pictures and labels.
.ifndef FROM_C_draw_emote_wheel
	.section .text.draw_emote_wheel,"ax",@progbits
	.globl draw_emote_wheel
	.type draw_emote_wheel,@function
draw_emote_wheel:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 584
	mov dword ptr [rbp - 44], 0
	mov r12, rdi
	cmp dword ptr [rip + is_emote_wheel_enabled], 0
	je .L1d49ad
	cmp dword ptr [rip + is_emote_file_loaded], 0
	je .L1d49ad
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .L1d49ad
	cmp dword ptr [rip + is_menu_open], 0
	jne .L1d49ad
	cmp dword ptr [rip + is_menu_hidden_by_layout], 0
	jne .L1d49ad
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L1d49ad
	call get_emote_count
	mov dword ptr [rbp - 44], eax
.L1d49ad:
	cmp dword ptr [rip + integrity_block_frame], 0
	mov bl, 1
	mov al, 1
	jne .L1d49c4
	cmp dword ptr [rip + is_menu_shutting_down], 0
	setne al
.L1d49c4:
	cmp dword ptr [rip + emotes_int_2f64a8], 0
	movabs r13, 627065229480
	mov qword ptr [rbp - 56], r12
	jne .L1d4af3
	mov rcx, qword ptr [rip + emote_wheel_last_movie]
	cmp rcx, qword ptr [r13 - 1968]
	sete bl
	or al, bl
	test al, 1
	jne .L1d4af3
	cmp dword ptr [rip + is_emote_file_loaded], 0
	je .L1d4af1
	call get_emote_count
	xor ebx, ebx
	test eax, eax
	jle .L1d4af3
	cmp qword ptr [rip + long_3104a8], 0
	je .L1d4af3
	mov r15d, dword ptr [rip + emote_wheel_selected_index]
	mov ebx, dword ptr [rip + emote_wheel_stick_position]
	mov ecx, dword ptr [rip + menu_frame_counter]
	xor r14d, r14d
	mov edx, ebx
	shl rcx, 32
	lea eax, [r15 + r15]
	shl edx, 16
	cmp dword ptr [rbp - 44], 0
	setg r14b
	or eax, edx
	or eax, r14d
	or rax, rcx
	cmp rax, qword ptr [rip + emotes_long_2ff420]
	je .L1d56ac
	mov qword ptr [rip + emotes_long_2ff420], rax
	cmp dword ptr [rip + is_emote_wheel_drawn], 0
	je .L1d4c2c
	mov rax, qword ptr [rip + emotes_long_2cbd58]
	cmp rax, qword ptr [r13 - 1968]
	jne .L1d4c35
	lea rdi, [rip + emote_wheel_shape]
	call is_flash_object_valid
	test eax, eax
	je .L1d4c35
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .L1d4ad7
	cmp dword ptr [rip + is_menu_open], 0
	jne .L1d4ad7
	cmp dword ptr [rip + is_menu_hidden_by_layout], 0
	jne .L1d4ad7
	cmp dword ptr [rbp - 44], 0
	jne .L1d6601
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rip + emote_wheel_state_values]
	jb .L1d6601
.L1d4ad7:
	cmp byte ptr [rip + is_emote_wheel_text_ready], 0
	je .L1d56ac
	mov rdi, r12
	call hide_wheel_overlay
	jmp .L1d56ac
.L1d4af1:
	xor ebx, ebx
.L1d4af3:
	cmp dword ptr [rip + has_emote_wheel_textures], 0
	jne .L1d4b06
	cmp qword ptr [rip + emote_wheel_textures], 0
	je .L1d4b16
.L1d4b06:
	mov rdi, r12
	call hide_wheel_overlay
	mov rdi, r12
	call release_wheel_textures
.L1d4b16:
	test bl, bl
	je .L1d56ac
	cmp dword ptr [rbp - 44], 0
	jle .L1d56b3
	mov rdi, r12
	call create_button_glyphs
	cmp dword ptr [rip + int_30c190], 0
	je .L1d56ac
	mov rax, qword ptr [rip + button_glyph_objects]
	cmp rax, qword ptr [r13 - 160]
	jne .L1d56ac
	mov rbx, qword ptr [rip + emote_wheel_owner_key]
	cmp qword ptr [rip + emote_wheel_movie], rbx
	jne .L1d4b7c
	lea rdi, [rip + emote_wheel_root_layer]
	call is_flash_object_valid
	test eax, eax
	je .L1d4b7c
	mov eax, dword ptr [rip + emotes_int_3104a0]
	jmp .L1d56a8
.L1d4b7c:
	lea rsi, [rip + emote_wheel_root_layer]
	mov ecx, 1416
	xor eax, eax
	lea rdx, [rip + emote_wheel_ring_layer]
	mov rdi, rsi
	rep stosb byte ptr es:[rdi], al
	mov rdi, r12
	mov qword ptr [rip + emote_wheel_movie], rbx
	call create_wheel_layer
	test eax, eax
	je .L1d56ac
	lea rsi, [rip + emotes_data_30ff80]
	lea rdx, [rip + emote_wheel_segment_layer]
	mov rdi, r12
	call create_wheel_layer
	test eax, eax
	je .L1d56ac
	lea rsi, [rip + emotes_data_30ffe0]
	lea rdx, [rip + emote_wheel_second_segment_layer]
	mov rdi, r12
	call create_wheel_layer
	test eax, eax
	je .L1d56ac
	xor ecx, ecx
	lea rbx, [rip + emote_wheel_movie]
	lea r14, [rip + emote_wheel_root_layer]
.L1d4bf9:
	lea r15, [rcx + 48]
	cmp r15, 960
	je .L1d563f
	lea rdx, [rcx + rbx + 296]
	mov rdi, r12
	mov rsi, r14
	mov rcx, r13
	call create_flash_text_field
	mov rcx, r15
	test eax, eax
	jne .L1d4bf9
	jmp .L1d56ac
.L1d4c2c:
	cmp dword ptr [rip + has_emote_wheel_textures], 0
	jne .L1d4c45
.L1d4c35:
	mov rdi, r12
	call hide_wheel_overlay
	mov rdi, r12
	call release_wheel_textures
.L1d4c45:
	mov r8d, dword ptr [rip + emote_wheel_loaded_count]
	mov dword ptr [rbp - 128], r14d
	lea r14, [rip + emotes_data_2feaf4]
	lea rsi, [rip + emote_wheel_overlay]
	push 1
	pop rdx
	vmovsd xmm0, qword ptr [rip + long_244540]
	vmovsd xmm1, qword ptr [rip + emotes_long_243ce8]
	vmovsd xmm2, qword ptr [rip + long_243370]
	vmovsd xmm3, qword ptr [rip + long_242880]
	mov rdi, r12
	mov rcx, r14
	xor r9d, r9d
	call draw_live_overlay_picture
	mov byte ptr [rbp - 160], 1
	cmp eax, 2
	jne .L1d54de
	xor ebx, ebx
	mov dword ptr [rbp - 168], eax
.L1d4ca7:
	cmp rbx, 4512
	je .L1d4cc5
	mov rdi, qword ptr [rip + emote_wheel_overlay]
	add rdi, rbx
	call clear_flash_value
	add rbx, 48
	jmp .L1d4ca7
.L1d4cc5:
	lea rdi, [rip + emote_wheel_text_field_cache]
	mov ecx, 2256
	xor eax, eax
	vxorpd xmm0, xmm0, xmm0
	xor ebx, ebx
	rep stosb byte ptr es:[rdi], al
	vmovupd xmmword ptr [rip + emotes_block_2feab8], xmm0
	vxorpd xmm0, xmm0, xmm0
	and qword ptr [rip + emotes_long_2feac8], 0
	vmovupd ymmword ptr [rip + emote_wheel_state_values], ymm0
	vmovupd ymmword ptr [rip + emotes_data_2ff3c0], ymm0
	vmovaps xmm0, xmmword ptr [rip + emotes_block_242300]
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + emotes_int_2feaa4], eax
	and dword ptr [rip + emote_wheel_elapsed_time], 0
	vmovups xmmword ptr [rip + emotes_block_2fead0], xmm0
	push 16
	pop r15
.L1d4d26:
	cmp rbx, 17
	je .L1d4edd
	cmp rbx, 4
	ja .L1d4d93
	vcvtsi2ss xmm0, xmm15, ebx
	vmulss xmm0, xmm0, dword ptr [rip + emotes_int_240a5c]
	vdivss xmm1, xmm0, dword ptr [rip + int_2405d4]
	vmovss xmm0, dword ptr [rip + int_240148]
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 80], xmm1
	vzeroupper
	call cos_approx
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovss xmm0, dword ptr [rbp - 80]
	call cos_approx
	vmovaps xmm1, xmmword ptr [rbp - 112]
	vinsertps xmm0, xmm1, xmm0, 16
	vbroadcastss xmm1, dword ptr [rip + emotes_int_23fe6c]
.L1d4d86:
	vmulps xmm1, xmm0, xmm1
	vxorps xmm0, xmm0, xmm0
	jmp .L1d4e6f
.L1d4d93:
	cmp rbx, 9
	ja .L1d4e02
	lea eax, [rbx - 5]
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + emotes_int_23ffc4]
	vmulss xmm0, xmm0, dword ptr [rip + int_240038]
	vaddss xmm1, xmm0, dword ptr [rip + emotes_int_240a5c]
	vmovss xmm0, dword ptr [rip + int_240148]
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 80], xmm1
	vzeroupper
	call cos_approx
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovss xmm0, dword ptr [rbp - 80]
	call cos_approx
	vmovaps xmm1, xmmword ptr [rbp - 112]
	vinsertps xmm0, xmm1, xmm0, 16
	vbroadcastss xmm1, dword ptr [rip + emotes_int_2407d4]
	vmulps xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + emotes_long_241370]
	jmp .L1d4e6f
.L1d4e02:
	cmp rbx, 13
	ja .L1d4e87
	lea eax, [rbx - 10]
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + emotes_int_2403bc]
	vdivss xmm0, xmm0, dword ptr [rip + int_2407dc]
	vaddss xmm1, xmm0, dword ptr [rip + emotes_int_24090c]
	vmovss xmm0, dword ptr [rip + int_240148]
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 80], xmm1
	vzeroupper
	call cos_approx
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovss xmm0, dword ptr [rbp - 80]
	call cos_approx
	vmovaps xmm1, xmmword ptr [rbp - 112]
	vinsertps xmm0, xmm1, xmm0, 16
	vbroadcastss xmm1, dword ptr [rip + emotes_int_240128]
	vmulps xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + emotes_long_241d50]
.L1d4e6f:
	vaddps xmm0, xmm0, xmm1
	dec r15d
	vmovlps qword ptr [rbp + 8*rbx - 624], xmm0
	inc rbx
	jmp .L1d4d26
.L1d4e87:
	vcvtsi2ss xmm0, xmm15, r15d
	vmulss xmm0, xmm0, dword ptr [rip + emotes_int_240908]
	vdivss xmm1, xmm0, dword ptr [rip + int_2407dc]
	vmovss xmm0, dword ptr [rip + int_240148]
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 80], xmm1
	vzeroupper
	call cos_approx
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovss xmm0, dword ptr [rbp - 80]
	call cos_approx
	vmovaps xmm1, xmmword ptr [rbp - 112]
	vinsertps xmm0, xmm1, xmm0, 16
	vbroadcastss xmm1, dword ptr [rip + emotes_int_23ff5c]
	jmp .L1d4d86
.L1d4edd:
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	xor eax, eax
	lea rcx, [rip + emotes_data_2c46c0]
	push 33
	pop rdx
.L1d4ef2:
	cmp rax, 8
	je .L1d4f8c
	vmovss xmm2, dword ptr [rcx + 8*rax + 4]
	vmovss xmm1, dword ptr [rcx + 8*rax]
	mov dword ptr [r14], 1107820544
	add r14, 4
	xor esi, esi
	mov rdi, rdx
	xor r8d, r8d
	vxorps xmm3, xmm2, xmm0
.L1d4f1e:
	cmp r8, 34
	je .L1d4f81
	cmp r8, 16
	ja .L1d4f39
	vmovss xmm4, dword ptr [rbp + 8*r8 - 624]
	mov r9, r8
	jmp .L1d4f49
.L1d4f39:
	vmovss xmm4, dword ptr [rbp + 8*rdi - 624]
	mov r9, rdi
	vxorps xmm4, xmm4, xmm0
.L1d4f49:
	mov r9d, r9d
	dec rdi
	add rsi, -8
	vmovss xmm5, dword ptr [rbp + 8*r9 - 620]
	vmulss xmm6, xmm1, xmm5
	vmulss xmm5, xmm5, xmm3
	vfmadd231ss xmm6, xmm4, xmm2
	vfmadd231ss xmm5, xmm1, xmm4
	vmovss dword ptr [r14 + 8*r8], xmm6
	vmovss dword ptr [r14 + 8*r8 + 4], xmm5
	inc r8
	jmp .L1d4f1e
.L1d4f81:
	inc rax
	sub r14, rsi
	jmp .L1d4ef2
.L1d4f8c:
	vmovapd xmm0, xmmword ptr [rip + emotes_block_242130]
	lea rax, [rip + emote_wheel_textures]
	lea rsi, [rip + emotes_data_3104b0]
	lea rdx, [rip + aImg00]
	mov rdi, r12
	neg rax
	lea rax, [r14 + rax - 244]
	shr rax, 2
	vmovupd xmmword ptr [r14], xmm0
	mov dword ptr [rip + emote_wheel_loaded_count], eax
	vzeroupper
	call create_url_request
	xor r14d, r14d
	test eax, eax
	je .L1d504c
	lea rsi, [rip + emotes_data_3104e0]
	lea rdx, [rip + aFlashGeomColor]
	mov rdi, r12
	call create_flash_object
	test eax, eax
	je .L1d504c
	lea rsi, [rip + emote_wheel_shape]
	lea rdx, [rip + emotes_data_310540]
	mov rdi, r12
	call create_child_shape
	test eax, eax
	je .L1d504c
	lea rsi, [rip + emote_wheel_shape]
	lea rdx, [rip + emotes_data_3105a0]
	push 5
	pop rcx
	mov rdi, r12
	xor r8d, r8d
	xor r14d, r14d
	call create_wheel_picture
	test eax, eax
	je .L1d504c
	lea rsi, [rip + emote_wheel_shape]
	lea rdx, [rip + emotes_data_3105d0]
	lea rcx, [rip + aFlashDisplaySp]
	mov rdi, r12
	call create_child_object
	mov r14d, eax
.L1d504c:
	lea r15, [rip + emotes_data_310600]
	xor r12d, r12d
	lea rbx, [rip + emotes_data_3105d0]
.L1d505d:
	test r14d, r14d
	setne al
	cmp r12, 7
	ja .L1d508e
	test r14d, r14d
	je .L1d508e
	mov rdi, qword ptr [rbp - 56]
	mov rsi, rbx
	mov rdx, r15
	xor ecx, ecx
	mov r8d, r12d
	call create_wheel_picture
	mov r14d, eax
	inc r12
	add r15, 48
	jmp .L1d505d
.L1d508e:
	xor r13d, r13d
	lea r14, [rip + emotes_data_3104e0]
	push 5
	pop r15
	mov rbx, qword ptr [rbp - 56]
	lea r12, [rip + emotes_data_3104b0]
.L1d50a7:
	mov rdi, rbx
	cmp r13, 7
	ja .L1d5204
	test al, 1
	je .L1d5204
	imul rbx, r13, 48
	lea rsi, [rip + emotes_data_3105d0]
	lea rcx, [rip + aFlashDisplaySp]
	mov qword ptr [rbp - 80], r13
	mov r13, rdi
	lea rdx, [rbx + r12 + 720]
	mov qword ptr [rbp - 112], rdx
	call create_child_object
	mov qword ptr [rbp - 160], rbx
	test eax, eax
	je .L1d513c
	lea rdx, [rbx + r12 + 1104]
	mov rdi, r13
	lea rsi, [rbx + r12 + 720]
	push 1
	pop rcx
	mov r8, qword ptr [rbp - 80]
	call create_wheel_picture
	test eax, eax
	je .L1d513c
	mov rsi, qword ptr [rbp - 112]
	lea rdx, [rbx + r12 + 1488]
	mov rdi, r13
	push 2
	pop rcx
	mov r13, qword ptr [rbp - 80]
	mov r8d, r13d
	call create_wheel_picture
	test eax, eax
	setne al
	mov dword ptr [rbp - 112], eax
	jmp .L1d5147
.L1d513c:
	mov r13, qword ptr [rbp - 80]
	mov dword ptr [rbp - 112], 0
.L1d5147:
	lea rax, [rip + emotes_data_244b20]
	mov r12d, dword ptr [rax + 4*r13]
	push 16
	pop r13
	xor ebx, ebx
.L1d5158:
	cmp rbx, 24
	je .L1d519b
	lea rax, [rip + pointer_23faa0]
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r14
	mov ecx, r15d
	mov rdx, qword ptr [rbx + rax]
	shrx eax, r12d, r13d
	movzx eax, al
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm0, qword ptr [rip + long_2445f8]
	vmovq r8, xmm0
	call set_flash_property
	add rbx, 8
	add r13d, -8
	jmp .L1d5158
.L1d519b:
	cmp byte ptr [rbp - 112], 0
	mov rbx, qword ptr [rbp - 56]
	lea r12, [rip + emotes_data_3104b0]
	lea r13, [rip + emotes_data_310510]
	je .L1d51ed
	mov rax, qword ptr [rbp - 160]
	mov rdi, rbx
	lea rdx, [rip + aTransform]
	mov rcx, r13
	lea rsi, [rax + r12 + 1104]
	call get_flash_member
	test eax, eax
	je .L1d51ed
	mov rdi, rbx
	mov rsi, r13
	lea rdx, [rip + aColortransform]
	mov rcx, r14
	call set_flash_member
.L1d51ed:
	mov rdi, r13
	call release_flash_value
	mov r13, qword ptr [rbp - 80]
	mov eax, dword ptr [rbp - 112]
	inc r13
	jmp .L1d50a7
.L1d5204:
	xor r14d, r14d
	test al, 1
	je .L1d522d
	lea rsi, [rip + emotes_data_3105d0]
	lea rdx, [rip + emotes_data_310c00]
	push 3
	pop rcx
	xor r8d, r8d
	call create_wheel_picture
	xor r14d, r14d
	test eax, eax
	setne r14b
.L1d522d:
	lea r15, [rip + emotes_data_310c60]
	push 6
	pop rax
	mov qword ptr [rbp - 80], rax
	xor eax, eax
.L1d523d:
	cmp rax, 7
	ja .L1d5308
	test r14d, r14d
	je .L1d5308
	mov qword ptr [rbp - 160], rax
	imul rax, rax, 240
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [rip + emote_wheel_shape]
	lea rcx, [rip + aFlashDisplaySp]
	lea r13, [rax + r12 + 1920]
	mov rdx, r13
	call create_child_object
	mov r14d, eax
	xor ebx, ebx
	mov qword ptr [rbp - 112], r15
.L1d5289:
	cmp rbx, 1
	ja .L1d52e2
	test r14d, r14d
	je .L1d52e2
	mov rax, qword ptr [rbp - 80]
	mov r12, qword ptr [rbp - 56]
	mov rsi, r13
	mov rdx, r15
	xor r8d, r8d
	xor r14d, r14d
	lea ecx, [rax + rbx]
	mov rdi, r12
	call create_wheel_picture
	test eax, eax
	je .L1d52d9
	lea rdx, [r15 + 96]
	mov rdi, r12
	mov rsi, r13
	movabs rcx, 627065229480
	call create_flash_text_field
	xor r14d, r14d
	test eax, eax
	setne r14b
.L1d52d9:
	inc rbx
	add r15, 48
	jmp .L1d5289
.L1d52e2:
	mov rax, qword ptr [rbp - 160]
	mov r15, qword ptr [rbp - 112]
	add qword ptr [rbp - 80], 2
	lea r12, [rip + emotes_data_3104b0]
	inc rax
	add r15, 240
	jmp .L1d523d
.L1d5308:
	lea r15, [rip + emotes_data_3113b0]
	xor ebx, ebx
	lea r12, [rip + emote_wheel_shape]
	movabs r13, 627065229480
.L1d5322:
	cmp rbx, 3
	ja .L1d534b
	test r14d, r14d
	je .L1d534b
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r12
	mov rdx, r15
	mov rcx, r13
	call create_flash_text_field
	mov r14d, eax
	inc rbx
	add r15, 48
	jmp .L1d5322
.L1d534b:
	xor r15d, r15d
	test r14d, r14d
	je .L1d53cb
	mov rbx, qword ptr [rbp - 56]
	lea rsi, [rip + emote_wheel_shape]
	lea rdx, [rip + emotes_data_311470]
	mov rdi, rbx
	call create_child_shape
	test eax, eax
	je .L1d53cb
	lea rsi, [rip + emote_wheel_shape]
	lea rdx, [rip + emotes_data_3114d0]
	mov rdi, rbx
	call create_child_shape
	test eax, eax
	je .L1d53cb
	lea rsi, [rip + emote_wheel_shape]
	lea rdx, [rip + emotes_data_311530]
	mov rdi, rbx
	call create_child_shape
	test eax, eax
	je .L1d53cb
	lea rsi, [rip + emote_wheel_shape]
	lea rdx, [rip + emotes_data_311620]
	push 4
	pop rcx
	mov rdi, qword ptr [rbp - 56]
	xor r8d, r8d
	call create_wheel_picture
	xor r15d, r15d
	test eax, eax
	setne r15b
.L1d53cb:
	lea r14, [rip + emotes_data_311590]
	xor ebx, ebx
	lea r12, [rip + emote_wheel_shape]
.L1d53db:
	test r15d, r15d
	setne al
	cmp rbx, 2
	ja .L1d540a
	test r15d, r15d
	je .L1d540a
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r12
	mov rdx, r14
	mov rcx, r13
	call create_flash_text_field
	mov r15d, eax
	inc rbx
	add r14, 48
	jmp .L1d53db
.L1d540a:
	mov r12, qword ptr [rbp - 56]
	mov byte ptr [rbp - 160], al
	test r15d, r15d
	je .L1d54b5
	vmovsd xmm0, qword ptr [rip + long_242700]
	vmovsd xmm1, qword ptr [rip + emotes_long_244048]
	vmovsd xmm2, qword ptr [rip + emotes_long_242708]
	vmovsd xmm3, qword ptr [rip + emotes_long_242ef0]
	vmovsd xmm4, qword ptr [rip + long_242b08]
	lea rsi, [rip + emotes_data_310570]
	mov rdi, r12
	xor edx, edx
	call draw_filled_rect
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rip + long_242a20]
	vmovsd xmm2, qword ptr [rip + emotes_long_243610]
	vmovsd xmm3, qword ptr [rip + long_2437a8]
	vmovsd xmm4, qword ptr [rip + long_242ba0]
	lea rsi, [rip + emotes_data_311500]
	mov rdi, r12
	mov edx, 16777215
	call draw_pill
	lea rsi, [rip + emotes_data_3114d0]
	lea rdx, [rip + data_2476bd]
	push 5
	pop rcx
	movabs r8, 4640185359819341824
	mov rdi, r12
	call set_flash_property
.L1d54b5:
	lea rsi, [rip + emote_wheel_shape]
	lea rdx, [rip + aAlpha]
	push 5
	pop rcx
	movabs r8, 4576918229304087675
	mov rdi, r12
	call set_flash_property
	mov eax, dword ptr [rbp - 168]
.L1d54de:
	test eax, eax
	mov al, byte ptr [rbp - 160]
	je .L1d55f7
	test al, al
	je .L1d55f7
	cmp dword ptr [rbp - 44], 0
	push 64
	pop rax
	mov r13d, 4000
	cmove r13d, eax
	xor r14d, r14d
	xor eax, eax
.L1d550a:
	cmp r14, 22
	je .L1d55df
	mov edi, r14d
	lea rsi, [rbp - 624]
	lea rdx, [rbp - 384]
	mov dword ptr [rbp - 112], eax
	call get_panel_preset_size
	lea rax, [rip + emote_wheel_textures]
	lea rcx, [rbp - 240]
	mov rdi, qword ptr [rax + 8*r14]
	mov edx, dword ptr [rbp - 384]
	mov esi, dword ptr [rbp - 624]
	mov dword ptr [rbp - 80], edx
	call get_texture_data_buffer
	test rax, rax
	mov r15d, dword ptr [rbp - 240]
	mov r12, rax
	lea rcx, [rip + emote_wheel_textures]
	setne al
	cmp r14, 6
	setb bl
	and bl, al
.L1d5573:
	test r13d, r13d
	setg al
	and al, bl
	cmp al, 1
	jne .L1d55b1
	mov esi, dword ptr [rcx + 4*r14 + 200]
	cmp esi, dword ptr [rbp - 80]
	jge .L1d55b1
	mov edx, esi
	mov edi, r14d
	imul edx, r15d
	add rdx, r12
	call rasterize_wheel_texture
	lea rcx, [rip + emote_wheel_textures]
	dec r13d
	inc dword ptr [rcx + 4*r14 + 200]
	jmp .L1d5573
.L1d55b1:
	test r12, r12
	sete al
	test bl, bl
	je .L1d55c9
	mov eax, dword ptr [rbp - 80]
	cmp dword ptr [rcx + 4*r14 + 200], eax
	setl al
.L1d55c9:
	mov ecx, dword ptr [rbp - 112]
	mov r12, qword ptr [rbp - 56]
	movzx eax, al
	inc r14
	add ecx, eax
	mov eax, ecx
	jmp .L1d550a
.L1d55df:
	movabs r13, 627065229480
	test eax, eax
	mov al, byte ptr [rbp - 160]
	je .L1d65b2
.L1d55f7:
	test al, al
	je .L1d561a
	mov eax, dword ptr [rbp - 128]
	add eax, dword ptr [rip + emote_wheel_elapsed_time]
	mov dword ptr [rbp - 44], 0
	mov dword ptr [rip + emote_wheel_elapsed_time], eax
	cmp eax, 91
	jl .L1d56b3
.L1d561a:
	mov rax, qword ptr [r13 - 1968]
	lea rdi, [rip + aEmoteWheelNoPi]
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rip + emote_wheel_last_movie], rax
	xor eax, eax
	call write_log_line
	jmp .L1d56b3
.L1d563f:
	lea rsi, [rip + emotes_data_3103d0]
	lea rdx, [rip + emote_wheel_picture_loader]
	lea rcx, [rip + aImg78623711986]
	mov rdi, r12
	call create_picture_loader
	test eax, eax
	je .L1d5681
	lea rsi, [rip + emote_wheel_root_layer]
	lea rdx, [rip + aAddchild]
	lea rcx, [rip + emote_wheel_picture_loader]
	push 1
	pop r8
	mov rdi, r12
	call invoke_flash_method
.L1d5681:
	lea rsi, [rip + button_glyph_container]
	lea rdx, [rip + aAddchild]
	lea rcx, [rip + emote_wheel_root_layer]
	push 1
	pop r8
	mov rdi, r12
	call invoke_flash_method
	mov dword ptr [rip + emotes_int_3104a0], eax
.L1d56a8:
	test eax, eax
	jne .L1d56b3
.L1d56ac:
	mov dword ptr [rbp - 44], 0
.L1d56b3:
	xor ecx, ecx
	cmp dword ptr [rbp - 44], 0
	setg al
	cmp dword ptr [rip + emotes_int_310498], 0
	mov cl, al
	sete dl
	cmp dword ptr [rip + is_emote_wheel_dimming_panel], ecx
	jne .L1d56fb
	and al, dl
	jne .L1d56fb
	mov eax, dword ptr [rip + emotes_int_311f3c]
	test eax, eax
	je .L1d57b3
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rip + emotes_int_311f38]
	cmp ecx, 8
	jb .L1d57b3
	dec eax
	jmp .L1d570c
.L1d56fb:
	xor eax, eax
	cmp dword ptr [rbp - 44], 0
	mov dword ptr [rip + is_emote_wheel_dimming_panel], ecx
	setg al
	add eax, eax
.L1d570c:
	mov dword ptr [rip + emotes_int_311f3c], eax
	cmp dword ptr [rip + is_menu_open], 0
	jne .L1d5724
	cmp dword ptr [rip + is_menu_hidden_by_layout], 0
	je .L1d572d
.L1d5724:
	cmp dword ptr [rip + is_game_input_blocked], 0
	je .L1d57ac
.L1d572d:
	mov rdi, r12
	xor esi, esi
	xor edx, edx
	xor ebx, ebx
	call draw_menu_panel_background
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + emotes_int_311f38], eax
	cmp qword ptr [r13 - 2216], 0
	je .L1d575d
	mov ebx, 31744
	add rbx, qword ptr [r13 - 2216]
.L1d575d:
	cmp dword ptr [rip + is_emote_wheel_open], 0
	je .L1d57ac
	cmp dword ptr [r13 - 2056], 0
	je .L1d57ac
	test rbx, rbx
	je .L1d57ac
	movabs rax, 5932731931963049800
	cmp qword ptr [rbx], rax
	jne .L1d57ac
	mov rax, qword ptr [rbx + 8]
	cmp rax, qword ptr [r13 - 160]
	jne .L1d57ac
	cmp dword ptr [rbx + 232], 0
	je .L1d57ac
	cmp dword ptr [rbx + 328], 0
	je .L1d57ac
	cmp dword ptr [rbx + 404], 0
	je .L1d57b3
.L1d57ac:
	and dword ptr [rip + emotes_int_311f3c], 0
.L1d57b3:
	cmp dword ptr [rbp - 44], 0
	jle .L1d589b
	cmp dword ptr [rip + emotes_int_310418], 0
	je .L1d5819
	cmp dword ptr [rip + emotes_int_310490], 0
	jne .L1d5819
	lea rax, [rip + emotes_data_2c4690]
	lea r10, [rip + emotes_data_310494]
	lea rsi, [rip + emotes_data_3103d0]
	lea rdx, [rip + emote_wheel_picture_loader]
	lea rcx, [rip + emotes_data_310430]
	lea r8, [rip + emotes_data_310460]
	lea r9, [rip + emotes_int_310490]
	mov rdi, r12
	push rax
	push 23003104
	push 1322370617
	push r10
	call update_tinted_picture
	add rsp, 32
.L1d5819:
	mov edx, dword ptr [rip + emote_wheel_selected_index]
	mov eax, dword ptr [rip + is_emote_group_mode_on]
	mov esi, dword ptr [rbp - 44]
	xor ecx, ecx
	test eax, eax
	mov dword ptr [rbp - 188], eax
	mov eax, dword ptr [rip + emotes_int_310498]
	setne cl
	shl esi, 16
	shl ecx, 15
	or ecx, esi
	or ecx, edx
	cmp eax, ecx
	je .L1d590e
	mov ebx, edx
	mov dword ptr [rbp - 192], esi
	mov dword ptr [rbp - 220], ecx
	shr ebx, 4
	cmp dword ptr [rip + emotes_int_31049c], 0
	mov qword ptr [rbp - 248], rbx
	jne .L1d5b49
	mov qword ptr [rbp - 256], rdx
	push 2
	pop rbx
	xor r14d, r14d
.L1d587f:
	cmp r14d, 8
	je .L1d5920
	mov rdi, r12
	mov esi, r14d
	xor edx, edx
	call draw_emote_wheel_segment
	inc r14d
	jmp .L1d587f
.L1d589b:
	cmp dword ptr [rip + emotes_int_310498], 0
	je .L1d590e
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rbp - 624]
	vmovups ymmword ptr [rdx + 48], ymm0
	vmovups ymmword ptr [rdx + 32], ymm0
	vmovups ymmword ptr [rdx], ymm0
	push 102
	pop rsi
	mov rdi, r12
	vzeroupper
	call hide_unused_button_glyphs
	mov rax, qword ptr [rip + emote_wheel_movie]
	cmp rax, qword ptr [rip + emote_wheel_owner_key]
	jne .L1d5907
	lea rdi, [rip + emote_wheel_root_layer]
	call is_flash_object_valid
	test eax, eax
	je .L1d5907
	lea rsi, [rip + emote_wheel_root_layer]
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, r12
	xor r8d, r8d
	call set_flash_property
.L1d5907:
	and dword ptr [rip + emotes_int_310498], 0
.L1d590e:
	add rsp, 584
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1d5920:
	push 27
	pop r15
	mov edi, r15d
	call get_shifted_accent_color
	mov edi, r15d
	mov r14, r12
	mov r12d, eax
	call get_theme_opacity
	vmovsd xmm1, qword ptr [rip + emotes_long_244050]
	vmovsd xmm2, qword ptr [rip + emotes_long_243bc0]
	vmovsd xmm3, qword ptr [rip + emotes_long_242b30]
	vmovsd xmm4, qword ptr [rip + long_244630]
	lea rsi, [rip + emote_wheel_ring_layer]
	mov rdi, r14
	mov edx, r12d
	call draw_pill
	mov r15, qword ptr [rbp - 56]
	xor r13d, r13d
.L1d5973:
	sub ebx, 1
	jb .L1d5abe
	vmovsd xmm0, qword ptr [rip + long_2439f0]
	vmovsd xmm1, qword ptr [rip + long_244018]
	mov rdi, r15
	lea rsi, [rip + emote_wheel_ring_layer]
	mov edx, 16777215
	call set_line_style
	push 27
	pop r12
	mov edi, r12d
	call get_shifted_accent_color
	mov edi, r12d
	mov r14d, eax
	call get_theme_opacity
	vmovsd xmm2, qword ptr [rip + emotes_long_242ce0]
	vmovsd xmm3, qword ptr [rip + emotes_long_243140]
	vmovsd xmm4, qword ptr [rip + emotes_long_243988]
	vmovsd xmm5, qword ptr [rip + long_2437a8]
	test r13d, r13d
	mov r12d, 466
	mov eax, 217
	mov dword ptr [rbp - 80], r13d
	lea r13, [rip + aParty]
	mov dword ptr [rbp - 112], ebx
	lea rbx, [rip + emote_wheel_ring_layer]
	mov rdi, r15
	mov edx, r14d
	cmove r12d, eax
	lea rax, [rip + aStop]
	mov rsi, rbx
	cmove r13, rax
	lea eax, [r12 - 110]
	vcvtsi2sd xmm1, xmm15, eax
	call draw_filled_round_rect
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r15
	mov rsi, rbx
	xor edx, edx
	call set_line_style
	lea eax, [r12 - 109]
	vmovsd xmm2, qword ptr [rip + emotes_long_244058]
	vmovsd xmm3, qword ptr [rip + long_243f30]
	vmovsd xmm4, qword ptr [rip + long_2434b0]
	vmovsd xmm5, qword ptr [rip + long_242a28]
	mov rdi, r15
	mov rsi, rbx
	mov edx, 16777215
	vcvtsi2sd xmm1, xmm15, eax
	vmovsd xmm0, qword ptr [rip + long_244618]
	call draw_filled_round_rect
	mov r14d, dword ptr [rbp - 80]
	mov rdi, r13
	mov r13d, dword ptr [rbp - 80]
	mov ebx, dword ptr [rbp - 112]
	or r14d, 6
	call translate_text
	mov rdx, rax
	lea rax, [rip + aFfffff]
	mov rdi, r15
	mov esi, r14d
	mov ecx, r12d
	mov r8d, 1986
	mov r9d, 208
	push rax
	push 46
	call draw_wheel_center_label
	pop rax
	pop rcx
	inc r13d
	jmp .L1d5973
.L1d5abe:
	vmovsd xmm0, qword ptr [rip + long_242788]
	vmovsd xmm1, qword ptr [rip + emotes_long_244280]
	vmovsd xmm2, qword ptr [rip + emotes_long_244448]
	vmovsd xmm3, qword ptr [rip + long_244330]
	mov r12, qword ptr [rbp - 56]
	lea r14, [rip + emote_wheel_ring_layer]
	mov edx, 16738428
	mov rsi, r14
	mov rdi, r12
	call draw_filled_circle
	vmovsd xmm3, qword ptr [rip + long_244228]
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rip + long_242ca0]
	vmovsd xmm2, qword ptr [rip + emotes_long_244160]
	vmovsd xmm5, qword ptr [rip + long_243230]
	mov rdi, r12
	mov rsi, r14
	mov edx, 16774905
	vmovaps xmm4, xmm3
	call draw_filled_round_rect
	mov eax, dword ptr [rip + emotes_int_310498]
	mov rbx, qword ptr [rbp - 248]
	mov rdx, qword ptr [rbp - 256]
.L1d5b49:
	mov ecx, dword ptr [rbp - 192]
	and edx, 15
	mov qword ptr [rbp - 256], rdx
	or ecx, ebx
	mov dword ptr [rbp - 192], ecx
	test eax, eax
	jne .L1d5d05
	lea rsi, [rip + emote_wheel_root_layer]
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	push 1
	pop r8
	mov rdi, r12
	call set_flash_property
	lea rcx, [rip + emotes_data_2c4904]
	xor ebx, ebx
	vxorps xmm0, xmm0, xmm0
	lea rax, [rbp - 624]
	vmovups ymmword ptr [rax + 48], ymm0
	vmovups ymmword ptr [rax + 32], ymm0
	vmovups ymmword ptr [rax], ymm0
	mov qword ptr [rbp - 80], rcx
.L1d5bac:
	cmp rbx, 3
	je .L1d5cdc
	lea rax, [rip + emotes_data_2c4900]
	mov rdi, r12
	movzx esi, byte ptr [rbx + rax]
	push 102
	pop rdx
	lea rcx, [rbp - 624]
	vzeroupper
	call get_button_icon_index
	cmp rbx, 1
	mov r13d, 466
	mov ecx, 217
	mov r15d, 2090
	mov edx, 143
	mov r14d, eax
	cmove r13d, ecx
	test rbx, rbx
	mov ecx, 1920
	cmove r15d, edx
	cmove r13d, ecx
	test r14d, r14d
	js .L1d5c10
	xor edx, edx
	jmp .L1d5c21
.L1d5c10:
	mov rax, qword ptr [rbp - 80]
	movsxd rdx, dword ptr [rax]
	lea rax, [rip + emotes_data_2c4904]
	add rdx, rax
.L1d5c21:
	mov esi, ebx
	lea rax, [rip + aFfffff]
	mov rdi, r12
	mov ecx, r13d
	mov r8d, r15d
	mov r9d, 214
	or esi, 8
	push rax
	push 40
	call draw_wheel_center_label
	pop rax
	pop rcx
	test r14d, r14d
	js .L1d5ccf
	mov r12d, r14d
	mov rdi, qword ptr [rbp - 56]
	lea rcx, [rip + button_glyph_objects]
	lea rsi, [rip + button_glyph_container]
	lea rdx, [rip + aAddchild]
	imul rax, r12, 48
	lea rcx, [rax + rcx + 992]
	mov qword ptr [rbp - 112], rcx
	push 1
	pop r8
	call invoke_flash_method
	lea rax, [rip + button_glyph_objects]
	add r13d, -34
	mov rsi, qword ptr [rbp - 112]
	add r15d, -34
	lea rdx, [r12 + rax + 4064]
	mov r12, qword ptr [rbp - 56]
	vcvtsi2sd xmm0, xmm15, r13d
	vcvtsi2sd xmm1, xmm15, r15d
	mov rdi, r12
	push 102
	pop rcx
	vmovsd xmm2, qword ptr [rip + emotes_long_243820]
	call place_row_glyph
	push 1
	pop rax
	shlx rax, rax, r14
	or qword ptr [rbp - 616], rax
.L1d5ccf:
	add qword ptr [rbp - 80], 4
	inc rbx
	jmp .L1d5bac
.L1d5cdc:
	push 102
	pop rsi
	lea rdx, [rbp - 624]
	mov rdi, r12
	vzeroupper
	call hide_unused_button_glyphs
	mov rbx, qword ptr [rbp - 248]
	mov rdx, qword ptr [rbp - 256]
	mov ecx, dword ptr [rbp - 192]
.L1d5d05:
	lea eax, [rdx - 1]
	mov dword ptr [rbp - 276], eax
	cmp dword ptr [rip + emotes_int_31049c], ecx
	jne .L1d5d22
	lea ebx, [8*rbx]
	jmp .L1d631c
.L1d5d22:
	lea rsi, [rip + emote_wheel_second_segment_layer]
	lea rdx, [rip + data_250b2d]
	mov rdi, r12
	xor ecx, ecx
	xor r8d, r8d
	call invoke_flash_method
	lea eax, [8*rbx]
	xor ecx, ecx
	lea rbx, [rip + jpt_1D6222]
	mov qword ptr [rbp - 120], rax
	mov eax, dword ptr [rbp - 44]
	mov qword ptr [rbp - 200], rax
.L1d5d5b:
	cmp rcx, 8
	je .L1d630c
	lea rdx, [rip + emotes_data_2413a0]
	lea eax, [rcx + 6]
	mov r12, rcx
	or r12, qword ptr [rbp - 120]
	mov qword ptr [rbp - 184], rcx
	movsx r15d, word ptr [rdx + 2*rcx]
	and eax, 7
	movsx r13d, word ptr [rdx + 2*rax]
	vmovd xmm0, r15d
	vpinsrd xmm0, xmm0, r13d, 1
	vpaddd xmm0, xmm0, xmmword ptr [rip + emotes_block_241bc0]
	vmovdqa xmmword ptr [rbp - 80], xmm0
	cmp r12, qword ptr [rbp - 200]
	jae .L1d605e
	mov edi, r12d
	mov qword ptr [rbp - 168], r13
	call has_entry_flag
	mov rdi, qword ptr [rip + emote_table]
	mov esi, r12d
	xor edx, edx
	mov dword ptr [rbp - 132], eax
	call get_emote_clip_data
	vcvtdq2ps xmm0, xmmword ptr [rbp - 80]
	mov esi, dword ptr [rax + 16]
	mov ecx, dword ptr [rax + 12]
	shl rsi, 5
	add rsi, rax
	vmovaps xmmword ptr [rbp - 160], xmm0
	push 1
	pop rax
	vmovss xmm0, dword ptr [rip + int_23ffc8]
	mov qword ptr [rbp - 128], r15
	mov dword ptr [rbp - 216], ecx
	mov qword ptr [rbp - 208], rsi
	vmovss dword ptr [rbp - 84], xmm0
.L1d5e10:
	cmp eax, 5
	je .L1d61ae
	mov dword ptr [rbp - 176], eax
	imul eax, ecx
	xor edx, edx
	push 5
	pop rcx
	div ecx
	and qword ptr [rbp - 288], 0
	and qword ptr [rbp - 240], 0
	and qword ptr [rbp - 272], 0
	vxorps xmm0, xmm0, xmm0
	vxorps xmm4, xmm4, xmm4
	lea r14, [rbp - 376]
	vmovups ymmword ptr [rbp - 320], ymm0
	vmovups ymmword ptr [rbp - 352], ymm0
	vmovups ymmword ptr [rbp - 384], ymm0
	imul eax, eax, 267
	lea r12, [rsi + 4*rax + 80]
	push 1
	pop r15
.L1d5e77:
	cmp r15, 13
	je .L1d5fc6
	lea r13, [r15 + 2*r15]
	lea rax, [rip + emotes_data_2c4910]
	vmovss dword ptr [rbp - 80], xmm4
	movzx eax, byte ptr [rax + r13 - 2]
	shl eax, 4
	vmovups xmm0, xmmword ptr [r12 + rax]
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 112], xmm0
	vzeroupper
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_23fd1c]
	jbe .L1d60ff
	vmovss xmm1, dword ptr [rip + int_24005c]
	vucomiss xmm1, xmm0
	jbe .L1d60ff
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	call rotate_vector_by_quaternion
	vmovshdup xmm1, xmm0
	vmulss xmm1, xmm1, dword ptr [rip + emotes_int_23ff60]
	vmovss xmm2, dword ptr [rip + int_2403d0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xec,0xa7,0x06,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xed,0xa7,0x06,0x00
.endif
	cmp r15, 11
	je .L1d5f0a
	vxorps xmm2, xmm2, xmm2
.L1d5f0a:
	lea rax, [rip + emotes_data_2c4910]
	vmovss xmm5, dword ptr [rip + int_240164]
	add r13, rax
	movzx eax, byte ptr [r13 - 3]
	movzx ecx, byte ptr [r13 - 1]
	vmovss xmm4, dword ptr [rbp + 8*rax - 384]
	vcvtsi2ss xmm3, xmm15, ecx
	vfmadd231ss xmm4, xmm3, xmm1
	cmp r15, 9
	je .L1d5f42
	vmovaps xmm5, xmm2
.L1d5f42:
	vaddss xmm2, xmm5, xmm4
	vshufpd xmm0, xmm0, xmm0, 1
	vmovss xmm4, dword ptr [rbp - 80]
	vmovss dword ptr [rbp + 8*r15 - 384], xmm2
	vfnmadd213ss xmm3, xmm0, dword ptr [rbp + 8*rax - 380]
	xor eax, eax
	vmovss dword ptr [rbp + 8*r15 - 380], xmm3
.L1d5f70:
	cmp rax, 2
	je .L1d5fad
	vmovss xmm2, dword ptr [r14 + 4*rax]
	vmovss xmm3, dword ptr [rbp + 4*rax - 240]
	vucomiss xmm3, xmm2
	jbe .L1d5f94
	vmovss dword ptr [rbp + 4*rax - 240], xmm2
.L1d5f94:
	vucomiss xmm2, dword ptr [rbp + 4*rax - 272]
	jbe .L1d5fa8
	vmovss dword ptr [rbp + 4*rax - 272], xmm2
.L1d5fa8:
	inc rax
	jmp .L1d5f70
.L1d5fad:
	vmulss xmm0, xmm0, xmm0
	inc r15
	add r14, 8
	vfmadd213ss xmm1, xmm1, xmm0
	vaddss xmm4, xmm4, xmm1
	jmp .L1d5e77
.L1d5fc6:
	vmovss xmm1, dword ptr [rbp - 272]
	vmovss xmm0, dword ptr [rbp - 240]
	mov r15, qword ptr [rbp - 128]
	mov ecx, dword ptr [rbp - 216]
	mov rsi, qword ptr [rbp - 208]
	vsubss xmm2, xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x25,0x9c,0x9f,0x06,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x25,0xa1,0x9f,0x06,0x00
.endif
	vmovss xmm2, dword ptr [rbp - 84]
	vucomiss xmm2, xmm4
	jae .L1d6051
	vinsertps xmm1, xmm1, dword ptr [rbp - 236], 16
	vinsertps xmm0, xmm0, dword ptr [rbp - 268], 16
	vbroadcastss xmm2, dword ptr [rip + int_24022c]
	xor eax, eax
	vaddps xmm0, xmm1, xmm0
.L1d6022:
	cmp rax, 13
	je .L1d604c
	vmovsd xmm1, qword ptr [rbp + 8*rax - 384]
	vaddps xmm1, xmm1, xmmword ptr [rbp - 160]
	vfmadd231ps xmm1, xmm0, xmm2
	vmovlps qword ptr [rbp + 8*rax - 624], xmm1
	inc rax
	jmp .L1d6022
.L1d604c:
	vmovss dword ptr [rbp - 84], xmm4
.L1d6051:
	mov eax, dword ptr [rbp - 176]
	inc eax
	jmp .L1d5e10
.L1d605e:
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	vmovsd xmm1, qword ptr [rip + long_2438e8]
	mov r12, qword ptr [rbp - 56]
	lea r14, [rip + emote_wheel_second_segment_layer]
	mov edx, 16777215
	mov rsi, r14
	mov rdi, r12
	call set_line_style
	vpermilps xmm1, xmmword ptr [rbp - 80], 85
	lea eax, [r15 + 1901]
	mov rdi, r12
	mov rsi, r14
	vcvtsi2sd xmm0, xmm15, eax
	lea eax, [r15 + 1939]
	vcvtsi2sd xmm2, xmm15, eax
	vcvtdq2pd xmm1, xmm1
	vmovaps xmm3, xmm1
	call draw_line
	vcvtdq2pd xmm0, qword ptr [rbp - 80]
	lea eax, [r13 + 1076]
	lea ecx, [r13 + 1114]
	mov rdi, r12
	mov rsi, r14
	vcvtsi2sd xmm1, xmm15, eax
	vcvtsi2sd xmm3, xmm15, ecx
	vmovapd xmm2, xmm0
	call draw_line
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r12
	mov rsi, r14
	xor edx, edx
	call set_line_style
	xor edx, edx
	mov r8, r13
	jmp .L1d616a
.L1d60ff:
	mov r15, qword ptr [rbp - 128]
	mov r8, qword ptr [rbp - 168]
.L1d610a:
	cmp dword ptr [rbp - 132], 0
	je .L1d6164
	lea eax, [r15 + 2005]
	lea ecx, [r8 + 1168]
	vmovsd xmm3, qword ptr [rip + long_2437a8]
	mov r12, qword ptr [rbp - 56]
	lea rsi, [rip + emote_wheel_second_segment_layer]
	mov edx, 1459273
	vcvtsi2sd xmm1, xmm15, eax
	vcvtsi2sd xmm2, xmm15, ecx
	vmovsd xmm0, qword ptr [rip + long_243da8]
	mov rdi, r12
	vzeroupper
	call draw_filled_circle
	mov r8, qword ptr [rbp - 168]
	lea rdx, [rip + data_25d6d0]
	jmp .L1d616a
.L1d6164:
	mov r12, qword ptr [rbp - 56]
	xor edx, edx
.L1d616a:
	mov r14, qword ptr [rbp - 184]
	add r15d, 2005
	add r8d, 1168
	mov rdi, r12
	mov ecx, r15d
	lea esi, [r14 + 11]
	push 56
	pop r9
	lea rax, [rip + a73ffe2]
	push rax
	push 38
	vzeroupper
	call draw_wheel_center_label
	mov rcx, r14
	add rsp, 16
	inc rcx
	jmp .L1d5d5b
.L1d61ae:
	vcvtss2sd xmm0, xmm15, dword ptr [rbp - 608]
	xor ecx, ecx
	vmovsd qword ptr [rbp - 112], xmm0
	vcvtss2sd xmm0, xmm15, dword ptr [rbp - 604]
	vmovsd qword ptr [rbp - 160], xmm0
.L1d61cd:
	mov r8, qword ptr [rbp - 168]
	cmp ecx, 2
	je .L1d610a
	xor eax, eax
	test ecx, ecx
	mov dword ptr [rbp - 80], ecx
	mov r12d, 16775666
	mov ecx, 2169899
	lea r14, [rip + emotes_data_2c4910]
	sete al
	cmove r12d, ecx
	lea r15d, [rax + 8*rax]
	push 1
	pop r13
.L1d6205:
	cmp r13, 13
	je .L1d62a2
	lea eax, [r13 - 1]
	cmp eax, 8
	ja .L1d6259
	movsxd rcx, dword ptr [rbx + 4*rax]
	add rcx, rbx
	push 28
	pop rax
	jmp rcx
	xor eax, eax
	cmp r13, 9
	sete al
	lea eax, [4*rax + 14]
	vmovsd xmm1, qword ptr [rip + long_243370]
	add eax, r15d
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [rip + emote_wheel_second_segment_layer]
	mov edx, r12d
	vcvtsi2sd xmm0, xmm15, eax
	vzeroupper
	call set_line_style
.L1d6259:
	movzx eax, byte ptr [r14]
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [rip + emote_wheel_second_segment_layer]
	vcvtss2sd xmm0, xmm15, dword ptr [rbp + 8*rax - 624]
	vcvtss2sd xmm1, xmm15, dword ptr [rbp + 8*rax - 620]
	vcvtss2sd xmm2, xmm15, dword ptr [rbp + 8*r13 - 624]
	vcvtss2sd xmm3, xmm15, dword ptr [rbp + 8*r13 - 620]
	vzeroupper
	call draw_line
	inc r13
	add r14, 3
	jmp .L1d6205
.L1d62a2:
	mov r14, qword ptr [rbp - 56]
	lea r13, [rip + emote_wheel_second_segment_layer]
	vxorpd xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	xor edx, edx
	mov rsi, r13
	mov rdi, r14
	vzeroupper
	call set_line_style
	vcvtsi2sd xmm3, xmm15, r15d
	vmovsd xmm0, qword ptr [rip + long_2427c0]
	vmovsd xmm1, qword ptr [rbp - 112]
	vmovsd xmm2, qword ptr [rbp - 160]
	mov rdi, r14
	mov rsi, r13
	mov edx, r12d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0x99,0x1d,0xaf,0xd3,0x06,0x00
.else
	.byte 0xc4,0xe2,0xf9,0x99,0x1d,0x98,0xd3,0x06,0x00
.endif
	vmovsd xmm0, qword ptr [rip + long_243370]
	call draw_filled_circle
	mov ecx, dword ptr [rbp - 80]
	mov r15, qword ptr [rbp - 128]
	inc ecx
	jmp .L1d61cd
.L1d630c:
	mov eax, dword ptr [rbp - 192]
	mov rbx, qword ptr [rbp - 120]
	mov dword ptr [rip + emotes_int_31049c], eax
.L1d631c:
	lea rsi, [rip + emote_wheel_segment_layer]
	lea rdx, [rip + data_250b2d]
	mov rdi, r12
	xor ecx, ecx
	xor r8d, r8d
	call invoke_flash_method
	cmp dword ptr [rbp - 256], 0
	mov esi, dword ptr [rbp - 276]
	setne al
	add ebx, esi
	cmp ebx, dword ptr [rbp - 44]
	mov qword ptr [rbp - 120], rbx
	setl bl
	and bl, al
	cmp bl, 1
	jne .L1d6365
	push 1
	pop rdx
	mov rdi, r12
	call draw_emote_wheel_segment
.L1d6365:
	cmp dword ptr [rbp - 188], 0
	mov eax, 1672
	mov ecx, 1964
	mov edx, 204
	vmovsd xmm2, qword ptr [rip + emotes_long_243bc0]
	vmovsd xmm4, qword ptr [rip + long_244630]
	lea rsi, [rip + emote_wheel_segment_layer]
	mov rdi, r12
	cmove ecx, eax
	mov eax, 292
	cmove edx, eax
	vcvtsi2sd xmm1, xmm15, ecx
	vcvtsi2sd xmm3, xmm15, edx
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov edx, 16777215
	call draw_pill
	mov eax, dword ptr [rip + emotes_int_310498]
	test eax, eax
	je .L1d63d1
	xor ax, word ptr [rbp - 220]
	jns .L1d645e
.L1d63d1:
	lea rdi, [rip + emotes_data_24de95]
	call translate_text
	cmp dword ptr [rbp - 188], 0
	lea rcx, [rip + aFfffff]
	lea r15, [rip + a101019]
	mov r10, rcx
	cmove r10, r15
	push 50
	pop r12
	lea r14, [rip + aParty]
	cmove r15, rcx
	push 4
	pop rsi
	mov r13, qword ptr [rbp - 56]
	mov rdx, rax
	mov ecx, 1818
	mov r8d, 231
	mov r9d, 262
	mov rdi, r13
	push r10
	push r12
	call draw_wheel_center_label
	pop rax
	pop rcx
	mov rdi, r14
	call translate_text
	push 5
	pop rsi
	mov rdi, r13
	mov rdx, rax
	mov ecx, 2066
	mov r8d, 231
	mov r9d, 180
	push r15
	push r12
	call draw_wheel_center_label
	pop rax
	pop rcx
.L1d645e:
	mov eax, dword ptr [rbp - 220]
	mov dword ptr [rip + emotes_int_310498], eax
	test bl, bl
	je .L1d6498
	mov rbx, qword ptr [rbp - 120]
	mov edi, ebx
	call get_entry_name
	mov edi, ebx
	mov qword ptr [rbp - 80], rax
	call has_entry_flag
	mov rbx, qword ptr [rbp - 248]
	test eax, eax
	je .L1d64af
	lea rdi, [rip + aWalk]
	jmp .L1d64c8
.L1d6498:
	lea rdi, [rip + aViEmotes]
	call translate_text
	mov rbx, qword ptr [rbp - 248]
	mov qword ptr [rbp - 80], rax
.L1d64af:
	cmp dword ptr [rbp - 188], 0
	lea rax, [rip + emotes_data_24de95]
	lea rdi, [rip + aParty]
	cmove rdi, rax
.L1d64c8:
	call translate_text
	lea rdi, [rbp - 624]
	mov rsi, rax
	call append_string
	lea rsi, [rip + data_26570f]
	mov rdi, rax
	call append_string
	inc ebx
	mov rdi, rax
	mov esi, ebx
	call append_number
	lea rsi, [rip + text_2655f9]
	mov rdi, rax
	call append_string
	mov esi, dword ptr [rbp - 44]
	mov rdi, rax
	add esi, 7
	shr esi, 3
	call append_number
	mov rbx, qword ptr [rbp - 56]
	xor r12d, r12d
.L1d651e:
	cmp r12d, 4
	je .L1d590e
	xor eax, eax
	test r12d, r12d
	mov rdx, qword ptr [rbp - 80]
	lea r10, [rip + aFfffff]
	lea rcx, [rip + a12101a]
	lea r14, [rip + aD5d0d6]
	mov rdi, rbx
	mov esi, r12d
	mov r9d, 732
	sete al
	cmove r10, rcx
	cmove r14, rcx
	lea r13d, [4*rax + 1920]
	lea r8d, [4*rax + 1026]
	lea r15d, [4*rax + 1107]
	mov ecx, r13d
	push r10
	push 75
	call draw_wheel_center_label
	pop rax
	pop rcx
	lea esi, [r12 + 1]
	mov rdi, rbx
	lea rdx, [rbp - 624]
	mov ecx, r13d
	mov r8d, r15d
	mov r9d, 680
	push r14
	push 54
	call draw_wheel_center_label
	pop rax
	pop rcx
	add r12d, 2
	jmp .L1d651e
.L1d65b2:
	xor edi, edi
	xor esi, esi
	mov dword ptr [rbp - 44], 0
	call render_emote_icon
	test eax, eax
	mov al, byte ptr [rbp - 160]
	je .L1d55f7
	mov rdi, r12
	call hide_wheel_overlay
	mov dword ptr [rip + is_emote_wheel_drawn], 1
	lea rdi, [rip + aEmoteWheelItsP]
	xor eax, eax
	mov esi, dword ptr [rip + menu_frame_counter]
	sub esi, dword ptr [rip + emotes_int_2feaa4]
	call write_log_line
	jmp .L1d56b3
.L1d6601:
	call get_time_microseconds_1cde3c
	mov r14d, eax
	call get_emote_count
	mov r12d, eax
	lea eax, [r12 + 7]
	push 8
	pop rcx
	cdq
	mov r13d, r15d
	and r15d, 15
	vxorps xmm3, xmm3, xmm3
	idiv ecx
	mov cl, byte ptr [rip + is_emote_wheel_text_ready]
	mov qword ptr [rbp - 216], rax
	shr r13d, 4
	lea eax, [r15 - 1]
	mov byte ptr [rbp - 84], cl
	test cl, cl
	je .L1d6659
	mov ecx, r14d
	sub ecx, dword ptr [rip + emotes_int_2feaa8]
	vcvtsi2ss xmm0, xmm15, rcx
	vmulss xmm3, xmm0, dword ptr [rip + int_2408b8]
.L1d6659:
	lea ecx, [r15 + 8*r13 - 1]
	mov dword ptr [rip + emotes_int_2feaa8], r14d
	cmp ecx, r12d
	push -1
	pop r15
	vpbroadcastd xmm1, dword ptr [rip + emotes_int_240020]
	movzx ecx, bl
	vbroadcastss xmm2, dword ptr [rip + int_2403d8]
	cmovl r15d, eax
	mov eax, ebx
	mov r14d, dword ptr [rip + emotes_data_2fead4]
	vmovd xmm0, ecx
	shr eax, 8
	vpinsrd xmm0, xmm0, eax, 1
	vpaddd xmm0, xmm0, xmm1
	vcvtdq2ps xmm0, xmm0
	vdivps xmm4, xmm0, xmm2
	vmulps xmm0, xmm4, xmm4
	vmovshdup xmm0, xmm0
	vfmadd231ss xmm0, xmm4, xmm4
	vsqrtss xmm0, xmm0, xmm0
	vmaxss xmm0, xmm0, dword ptr [rip + int_23fd10]
	cmp r13d, r14d
	je .L1d6717
	mov eax, dword ptr [rip + emotes_block_2fead0]
	xor edx, edx
	lea rcx, [rip + emote_wheel_textures]
	test eax, eax
	sete dl
	cmp dword ptr [rcx + 4*rdx + 232], r13d
	je .L1d6717
	xor edi, edi
	test eax, eax
	mov esi, r13d
	vmovss dword ptr [rbp - 80], xmm3
	vmovaps xmmword ptr [rbp - 112], xmm4
	vmovaps xmmword ptr [rbp - 160], xmm0
	sete dil
	call render_emote_icon
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmovaps xmm4, xmmword ptr [rbp - 112]
	vmovss xmm3, dword ptr [rbp - 80]
.L1d6717:
	vbroadcastss xmm2, xmm0
	vmovss xmm0, dword ptr [rip + int_2403e8]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	xor eax, eax
	cmp dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 200], r12
	setg cl
	vminss xmm0, xmm0, xmm3
	vmovss dword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rip + emote_wheel_state_values]
	jg .L1d6753
	vxorps xmm1, xmm1, xmm1
.L1d6753:
	vdivps xmm2, xmm4, xmm2
	mov al, cl
	lea rcx, [rip + emotes_data_2432b0]
	vcvtsi2ss xmm3, xmm15, r13d
	lea edx, [8*r13]
	mov qword ptr [rbp - 120], r13
	mov qword ptr [rbp - 184], rdx
	vmovss dword ptr [rbp - 132], xmm3
	vmovaps xmmword ptr [rbp - 112], xmm2
	vmovss xmm2, dword ptr [rbp - 80]
	vdivss xmm2, xmm2, dword ptr [rcx + 4*rax]
	call approach_value
	mov qword ptr [rbp - 176], r15
	mov ebx, r15d
	xor r15d, r15d
	lea r13, [rip + emote_wheel_textures]
	lea r12, [rip + emotes_data_244880]
	vmovss dword ptr [rip + emote_wheel_state_values], xmm0
.L1d67b7:
	cmp r15, 8
	je .L1d67fe
	vmovss xmm1, dword ptr [rip + int_23fd10]
	xor eax, eax
	cmp rbx, r15
	sete cl
	je .L1d67d3
	vxorps xmm1, xmm1, xmm1
.L1d67d3:
	mov al, cl
	vmovss xmm2, dword ptr [rbp - 80]
	vmovss xmm0, dword ptr [r13 + 4*r15 + 2492]
	vdivss xmm2, xmm2, dword ptr [r12 + 4*rax]
	call approach_value
	vmovss dword ptr [r13 + 4*r15 + 2492], xmm0
	inc r15
	jmp .L1d67b7
.L1d67fe:
	vmovss xmm0, dword ptr [rip + emote_wheel_blend_amount]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	cmp dword ptr [rbp - 44], 0
	mov r15, qword ptr [rbp - 120]
	setle byte ptr [rbp - 188]
	xor eax, eax
	cmp r15d, r14d
	sete cl
	je .L1d682b
	vxorps xmm1, xmm1, xmm1
.L1d682b:
	mov al, cl
	lea rcx, [rip + emotes_data_244580]
	vmovss xmm2, dword ptr [rbp - 80]
	vdivss xmm2, xmm2, dword ptr [rcx + 4*rax]
	call approach_value
	vmovss xmm1, dword ptr [rbp - 80]
	vmovss dword ptr [rip + emote_wheel_blend_amount], xmm0
	vmovss dword ptr [rbp - 160], xmm0
	vdivss xmm2, xmm1, dword ptr [rip + int_240764]
	vmovss xmm0, dword ptr [rip + emote_wheel_fade_amount]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	call approach_value
	cmp dword ptr [rbp - 176], 0
	vmovss dword ptr [rip + emote_wheel_fade_amount], xmm0
	js .L1d68d0
	vmovaps xmm1, xmmword ptr [rbp - 112]
	vmovss xmm2, dword ptr [rip + int_240674]
	vmulps xmm0, xmm1, xmm1
	vmovshdup xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
	vucomiss xmm2, xmm0
	jbe .L1d68d0
	lea rax, [rip + emotes_data_2c46c0]
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vmovss xmm1, dword ptr [rax + 8*rbx + 4]
	vmovss xmm0, dword ptr [rax + 8*rbx]
	vxorps xmm1, xmm1, xmm2
	vinsertps xmm0, xmm0, xmm1, 16
	vmovaps xmmword ptr [rbp - 112], xmm0
.L1d68d0:
	vmovss xmm0, dword ptr [rbp - 80]
	vdivss xmm0, xmm0, dword ptr [rip + emotes_int_240904]
	call exp_decay_factor
	vmovsd xmm1, qword ptr [rip + emote_wheel_smoothed_vector]
	vmovaps xmm2, xmmword ptr [rbp - 112]
	vbroadcastss xmm0, xmm0
	vsubps xmm1, xmm1, xmm2
	vfmadd213ps xmm0, xmm1, xmm2
	vmovlps qword ptr [rip + emote_wheel_smoothed_vector], xmm0
	vmovss xmm0, dword ptr [rip + emote_wheel_smoothed_angle]
	vmovss dword ptr [rbp - 112], xmm0
	vmovss xmm0, dword ptr [rbp - 80]
	vdivss xmm0, xmm0, dword ptr [rip + int_2403e8]
	call exp_decay_factor
	vmovss xmm2, dword ptr [rbp - 132]
	vmovss xmm1, dword ptr [rbp - 112]
	vsubss xmm1, xmm1, xmm2
	vfmadd213ss xmm1, xmm0, xmm2
	vmovss dword ptr [rip + emote_wheel_smoothed_angle], xmm1
	cmp r15d, r14d
	je .L1d69ae
	cmp byte ptr [rbp - 84], 0
	je .L1d6966
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rbp - 160]
	jae .L1d6966
	push 1
	pop rax
	mov dword ptr [rbp - 208], eax
	jmp .L1d69c2
.L1d6966:
	mov eax, dword ptr [rip + emotes_block_2fead0]
	mov r15, qword ptr [rbp - 120]
	xor ecx, ecx
	lea rdx, [rip + emote_wheel_textures]
	test eax, eax
	sete cl
	cmp dword ptr [rdx + 4*rcx + 232], r15d
	jne .L1d69ae
	xor eax, 1
	mov dword ptr [rbp - 208], 0
	mov dword ptr [rip + emotes_block_2fead0], eax
	and dword ptr [rip + emote_wheel_blend_amount], 0
	mov dword ptr [rip + emotes_int_2ff404], 3212836864
	jmp .L1d69d1
.L1d69ae:
	xor eax, eax
	cmp r15d, r14d
	setne al
	cmp byte ptr [rbp - 84], 0
	mov dword ptr [rbp - 208], eax
	je .L1d69d1
.L1d69c2:
	mov ecx, dword ptr [rip + emotes_data_2fead4]
	mov rdi, qword ptr [rbp - 56]
	jmp .L1d6c2d
.L1d69d1:
	lea rbx, [rip + emotes_data_310c60]
	xor r14d, r14d
	push 5
	pop r12
.L1d69df:
	cmp r14, 8
	je .L1d6bca
	call get_emote_count
	mov r13d, eax
	mov rax, qword ptr [rbp - 184]
	mov esi, eax
	or esi, r14d
	cmp esi, r13d
	jge .L1d6a1e
	mov rdi, qword ptr [rip + emote_table]
	mov r15d, esi
	call get_wheel_texture_data
	xor ecx, ecx
	test rax, rax
	mov esi, r15d
	setne cl
	jmp .L1d6a20
.L1d6a1e:
	xor ecx, ecx
.L1d6a20:
	imul rax, rcx, 42
	lea rdx, [rip + emotes_data_2c4880]
	mov dword ptr [rbp - 160], r13d
	mov qword ptr [rbp - 80], r14
	mov dword ptr [rbp - 128], esi
	lea r15, [rdx + rax]
	mov edi, dword ptr [rax + rdx + 4]
	movzx eax, word ptr [rax + rdx + 8]
	mov ecx, dword ptr [r15 + 4*r14 + 10]
	mov dword ptr [rbp - 384], ecx
	mov dword ptr [rbp - 380], 2490406
	mov dword ptr [rbp - 376], edi
	mov word ptr [rbp - 372], ax
	cmp esi, r13d
	jge .L1d6aba
	imul rax, r14, 240
	lea r13, [rip + emotes_data_3104b0]
	mov edi, esi
	lea rsi, [rbp - 624]
	lea rdx, [rbp - 384]
	lea r14, [rax + r13 + 2064]
	call escape_html_text
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r14
	mov r14, qword ptr [rbp - 80]
	lea rdx, [rbp - 624]
	lea rcx, [rbp - 384]
	call draw_wrapped_wheel_label
	dec eax
	jmp .L1d6ac3
.L1d6aba:
	xor eax, eax
	lea r13, [rip + emotes_data_3104b0]
.L1d6ac3:
	movsx eax, word ptr [r15 + 2*rax]
	imul rcx, r14, 240
	mov qword ptr [rbp - 112], rbx
	mov r14, rbx
	xor ebx, ebx
	add eax, -112
	lea rcx, [rcx + r13 + 1920]
	vcvtsi2sd xmm0, xmm15, eax
	mov qword ptr [rbp - 168], rcx
	vmovq r15, xmm0
.L1d6af3:
	cmp rbx, 2
	je .L1d6b43
	mov r13, qword ptr [rbp - 56]
	mov rsi, r14
	lea rdx, [rip + data_2476bd]
	mov ecx, r12d
	mov r8, r15
	mov rdi, r13
	call set_flash_property
	mov eax, dword ptr [rip + emotes_block_2fead0]
	xor r8d, r8d
	mov rdi, r13
	mov rsi, r14
	lea rdx, [rip + data_25812e]
	cmp rbx, rax
	sete r8b
	push 2
	pop rcx
	call set_flash_property
	inc rbx
	add r14, 48
	jmp .L1d6af3
.L1d6b43:
	xor r8d, r8d
	mov eax, dword ptr [rbp - 128]
	cmp eax, dword ptr [rbp - 160]
	mov rbx, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 168]
	movabs r14, 4603579539098121011
	movabs rax, 4607182418800017408
	lea rdx, [rip + data_25812e]
	mov rdi, rbx
	cmovl r14, rax
	setl r8b
	push 2
	pop rcx
	call set_flash_property
	mov r9, qword ptr [rbp - 80]
	lea rcx, [rip + emotes_data_3104b0]
	mov r8, r14
	mov rdi, rbx
	lea rdx, [rip + aAlpha]
	imul rax, r9, 48
	mov r14, r9
	lea rsi, [rax + rcx + 336]
	mov ecx, r12d
	call set_flash_property
	mov rbx, qword ptr [rbp - 112]
	inc r14
	add rbx, 240
	jmp .L1d69df
.L1d6bca:
	cmp byte ptr [rbp - 84], 0
	mov rax, qword ptr [rbp - 120]
	mov dword ptr [rip + emotes_data_2fead4], eax
	jne .L1d6c25
	vmovss xmm0, dword ptr [rbp - 132]
	cmp dword ptr [rbp - 208], 0
	vmovss dword ptr [rip + emote_wheel_smoothed_angle], xmm0
	je .L1d6bf9
	vxorps xmm0, xmm0, xmm0
	jmp .L1d6c01
.L1d6bf9:
	vmovss xmm0, dword ptr [rip + int_23fd10]
.L1d6c01:
	vmovss dword ptr [rip + emote_wheel_blend_amount], xmm0
	mov dword ptr [rip + emote_wheel_fade_amount], 1065353216
	and qword ptr [rip + emote_wheel_shown_key], 0
	mov dword ptr [rip + emote_wheel_font_size], 36
.L1d6c25:
	mov rdi, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 120]
.L1d6c2d:
	mov rax, qword ptr [rbp - 176]
	mov rdx, qword ptr [rbp - 184]
	test eax, eax
	lea eax, [rax + rdx + 2]
	push 1
	pop rbx
	cmovns ebx, eax
	xor eax, eax
	cmp dword ptr [rip + is_emote_group_mode_on], 0
	setne al
	lea r12d, [rax + 2*rcx + 1]
	cmp ebx, dword ptr [rip + emote_wheel_shown_key]
	je .L1d6e18
	mov r14d, ebx
	movabs rax, 13583608261919011
	sub r14d, 2
	mov qword ptr [rbp - 384], rax
	jge .L1d6c92
	lea rdi, [rip + aViEmotes]
	call translate_text
	mov r15, rax
	jmp .L1d6d15
.L1d6c92:
	mov eax, r14d
	lea rcx, [rip + emotes_data_244b20]
	mov si, 5
	lea rdi, [rip + a0123456789abcd_1]
	xor r8d, r8d
	xor r9d, r9d
	and eax, 7
	mov ecx, dword ptr [rcx + 4*rax]
.L1d6cb3:
	cmp r9, 6
	je .L1d6cfc
	mov eax, r8d
	mov dl, 16
	and al, 24
	sub dl, al
	shrx eax, ecx, edx
	xor edx, edx
	movzx eax, al
	lea eax, [4*rax + 255]
	div si
	movzx eax, ax
	mov edx, eax
	shr eax, 4
	and edx, 15
	test r9b, 1
	cmovne eax, edx
	add r8d, 4
	mov al, byte ptr [rax + rdi]
	mov byte ptr [rbp + r9 - 383], al
	inc r9
	jmp .L1d6cb3
.L1d6cfc:
	lea r15, [rbp - 624]
	lea rdx, [rbp - 384]
	mov edi, r14d
	mov rsi, r15
	call escape_html_text
.L1d6d15:
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [rip + emotes_data_3113b0]
	lea rcx, [rip + emotes_data_2c48d4]
	mov rdx, r15
	call draw_wrapped_wheel_label
	cmp ebx, 2
	jge .L1d6d44
	lea rdi, [rip + aPointWithTheRi]
	lea r15, [rip + aCircleToCancel]
	jmp .L1d6d85
.L1d6d44:
	mov edi, r14d
	call has_entry_flag
	lea r15, [rip + aLetGoToPlay]
	test eax, eax
	je .L1d6d60
	lea rdi, [rip + aYouCanWalk]
	jmp .L1d6d85
.L1d6d60:
	mov rax, qword ptr [rip + emote_table]
	mov ecx, r14d
	lea rdi, [rip + aOnTheSpot]
	shl rcx, 7
	test byte ptr [rax + rcx + 88], 1
	lea rax, [rip + aPlaysOnce]
	cmove rdi, rax
.L1d6d85:
	call translate_text
	sub rsp, 8
	lea r10, [rbp - 384]
	lea rsi, [rip + emotes_data_311410]
	push 48
	pop rcx
	push 36
	pop r8
	mov r14, qword ptr [rbp - 56]
	mov rdx, rax
	mov r9d, 530
	mov rdi, r14
	push r10
	call draw_wheel_text_fitted
	pop rax
	pop rcx
	mov rdi, r15
	call translate_text
	sub rsp, 8
	lea r10, [rip + aA8a8b0]
	lea rsi, [rip + emotes_data_311440]
	push 100
	pop rcx
	push 34
	pop r8
	mov rdi, r14
	mov rdx, rax
	mov r9d, 480
	push r10
	call draw_wheel_text_fitted
	pop rax
	pop rcx
	cmp byte ptr [rbp - 84], 0
	je .L1d6dfe
	vxorps xmm0, xmm0, xmm0
	jmp .L1d6e06
.L1d6dfe:
	vmovss xmm0, dword ptr [rip + int_23fd10]
.L1d6e06:
	mov rdi, qword ptr [rbp - 56]
	vmovss dword ptr [rip + emote_wheel_fade_amount], xmm0
	mov dword ptr [rip + emote_wheel_shown_key], ebx
.L1d6e18:
	cmp r12d, dword ptr [rip + emotes_data_2feab0]
	je .L1d730b
	mov dword ptr [rbp - 176], r12d
	call create_button_glyphs
	xor ebx, ebx
	cmp dword ptr [rbp - 200], 9
	vxorps xmm0, xmm0, xmm0
	lea r14, [rbp - 384]
	lea r12, [rip + emotes_data_240914]
	vmovups ymmword ptr [r14 + 48], ymm0
	vmovups ymmword ptr [r14 + 32], ymm0
	vmovups ymmword ptr [r14], ymm0
	setl bl
	add ebx, ebx
	push 102
	pop r15
.L1d6e66:
	cmp rbx, 4
	je .L1d6e8f
	movzx esi, byte ptr [rbx + r12]
	mov rdi, qword ptr [rbp - 56]
	mov edx, r15d
	mov rcx, r14
	vzeroupper
	call get_button_icon_index
	mov dword ptr [rbp + 4*rbx - 240], eax
	inc rbx
	jmp .L1d6e66
.L1d6e8f:
	xor ebx, ebx
	cmp dword ptr [rbp - 200], 9
	lea r14, [rip + emotes_data_311590]
	lea r13, [rip + data_25812e]
	mov qword ptr [rbp - 80], 0
	setl bl
	push 1
	pop r15
	xor r12d, r12d
	mov qword ptr [rbp - 112], rbx
.L1d6ebc:
	cmp r12, 3
	je .L1d6ee4
	cmp r12, rbx
	jae .L1d6f18
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r14
	mov rdx, r13
	push 2
	pop rcx
	xor r8d, r8d
	vzeroupper
	call set_flash_property
	mov r12, r15
	jmp .L1d6ebc
.L1d6ee4:
	mov rax, qword ptr [rbp - 80]
	cmp eax, 761
	jl .L1d7055
	mov ecx, dword ptr [rip + emote_wheel_font_size]
	cmp ecx, 27
	jl .L1d7055
	add ecx, -2
	mov qword ptr [rbp - 80], 0
	xor r12d, r12d
	mov dword ptr [rip + emote_wheel_font_size], ecx
	jmp .L1d6ebc
.L1d6f18:
	cmp dword ptr [rbp + 4*r12 - 236], 0
	lea rax, [r12 + 1]
	mov qword ptr [rbp - 160], rax
	lea rax, [rbp - 624]
	jns .L1d6f67
	lea rax, [rip + emotes_data_2c48e4]
	lea rcx, [r12 + 1]
	lea rdi, [rbp - 624]
	movsxd rsi, dword ptr [rax + 4*rcx]
	add rsi, rax
	vzeroupper
	call append_string
	mov rdi, rax
	lea rsi, [rip + data_265710]
	call append_string
.L1d6f67:
	test r12, r12
	je .L1d6fa4
	cmp r12, 2
	lea rdi, [rip + aStop]
	lea rcx, [rip + aParty]
	mov rbx, rax
	cmove rdi, rcx
	vzeroupper
	call translate_text
	mov rdi, rbx
	lea rsi, [rbp - 384]
	mov rdx, rax
	call copy_utf8_string
	push 106
	pop rbx
	jmp .L1d6fda
.L1d6fa4:
	mov esi, dword ptr [rip + emotes_data_2fead4]
	mov rdi, rax
	inc esi
	vzeroupper
	call append_number
	mov rdi, rax
	lea rsi, [rip + text_2655f9]
	call append_string
	mov rdi, rax
	mov rsi, qword ptr [rbp - 216]
	call append_number
	mov ebx, 166
.L1d6fda:
	imul rax, r12, 48
	mov r8d, dword ptr [rip + emote_wheel_font_size]
	mov rdi, qword ptr [rbp - 56]
	lea rcx, [rip + emotes_data_3104b0]
	lea rdx, [rbp - 624]
	lea r9, [rip + aFfffff]
	lea rsi, [rax + rcx + 4320]
	mov ecx, 878
	call draw_centered_wheel_text
	vucomisd xmm0, qword ptr [rip + long_243c70]
	vcvttsd2si eax, xmm0
	push 116
	pop rcx
	cmova ecx, eax
	test r12, r12
	mov rdx, qword ptr [rbp - 80]
	cmovne ecx, eax
	add ecx, ebx
	mov rbx, qword ptr [rbp - 112]
	mov dword ptr [rbp + 4*r12 - 272], ecx
	lea eax, [rdx + 14]
	cmp r12, rbx
	mov r12, qword ptr [rbp - 160]
	cmovbe eax, edx
	add eax, ecx
	mov qword ptr [rbp - 80], rax
	jmp .L1d6ebc
.L1d7055:
	push -2
	pop rcx
	cdq
	lea rsi, [rip + emotes_data_311560]
	xor r8d, r8d
	idiv ecx
	mov r15, qword ptr [rbp - 56]
	lea rdx, [rip + data_250b2d]
	xor ecx, ecx
	mov rdi, r15
	mov r14d, eax
	vzeroupper
	call invoke_flash_method
	mov rax, qword ptr [rbp - 376]
	mov qword ptr [rbp - 80], rax
.L1d708b:
	cmp rbx, 2
	je .L1d70b1
	cmp rbx, 3
	je .L1d727e
	vmovsd xmm0, qword ptr [rip + long_244720]
	test rbx, rbx
	mov edx, 1119261
	sete r13b
	jmp .L1d70da
.L1d70b1:
	mov eax, dword ptr [rip + is_emote_group_mode_on]
	xor ecx, ecx
	lea rsi, [rip + emotes_data_241360]
	mov edx, 15146640
	mov edi, 1119261
	test eax, eax
	sete cl
	cmove edx, edi
	xor r13d, r13d
	vmovsd xmm0, qword ptr [rsi + 8*rcx]
.L1d70da:
	vmovsd xmm2, qword ptr [rip + emotes_long_2427c8]
	vmovsd xmm4, qword ptr [rip + long_2429c0]
	mov r12d, dword ptr [rbp + 4*rbx - 272]
	vcvtsi2sd xmm1, xmm15, r14d
	mov rdi, r15
	lea rsi, [rip + emotes_data_311560]
	vcvtsi2sd xmm3, xmm15, r12d
	call draw_pill
	imul rax, rbx, 48
	lea rcx, [rip + emotes_data_3104b0]
	mov rdi, r15
	inc rbx
	test r13b, r13b
	mov dword ptr [rbp - 160], r13d
	mov r13d, 0
	mov qword ptr [rbp - 184], r12
	cmove r13, rbx
	lea r15, [rax + rcx + 4320]
	lea ecx, [r14 + r14 + 126]
	lea eax, [r14 + r14 + 66]
	cmovne eax, ecx
	add eax, r12d
	cdq
	push 2
	pop rcx
	idiv ecx
	mov rsi, r15
	lea rdx, [rip + data_248a8d]
	add eax, 4294966816
	vcvtsi2sd xmm0, xmm15, eax
	vmovq r8, xmm0
	vcvtsi2ss xmm0, xmm15, eax
	vmovss dword ptr [rbp - 128], xmm0
	push 5
	pop rcx
	call set_flash_property
	vmovss xmm0, dword ptr [rbp - 128]
	sub r15, qword ptr [rip + emote_wheel_overlay]
	imul r12d, r13d, 60
	lea ecx, [r14 + 1940]
	lea rax, [rip + emote_wheel_text_field_cache]
	mov qword ptr [rbp - 168], r14
	mov qword ptr [rbp - 112], rbx
	mov dword ptr [rbp - 128], ecx
	sar r15
	vmovss dword ptr [r15 + rax + 8], xmm0
.L1d71b4:
	cmp r13, rbx
	ja .L1d7262
	movsxd r14, dword ptr [rbp + 4*r13 - 240]
	test r14, r14
	js .L1d7256
	imul rax, r14, 48
	mov rbx, qword ptr [rbp - 56]
	lea rcx, [rip + button_glyph_objects]
	lea rsi, [rip + button_glyph_container]
	lea rdx, [rip + aAddchild]
	lea r15, [rax + rcx + 992]
	mov rdi, rbx
	mov rcx, r15
	push 1
	pop r8
	call invoke_flash_method
	cmp byte ptr [rbp - 160], 0
	lea rax, [rip + button_glyph_objects]
	mov rdi, rbx
	mov rbx, qword ptr [rbp - 112]
	mov rsi, r15
	lea rdx, [r14 + rax + 4064]
	mov eax, 0
	cmovne eax, r12d
	add eax, dword ptr [rbp - 128]
	vcvtsi2sd xmm0, xmm15, eax
	push 102
	pop rcx
	vmovsd xmm1, qword ptr [rip + emotes_long_244350]
	vmovsd xmm2, qword ptr [rip + emotes_long_243980]
	call place_row_glyph
	mov rax, qword ptr [rbp - 80]
	bts rax, r14
	mov qword ptr [rbp - 80], rax
.L1d7256:
	inc r13
	add r12d, 60
	jmp .L1d71b4
.L1d7262:
	mov r14, qword ptr [rbp - 168]
	mov rax, qword ptr [rbp - 184]
	mov r15, qword ptr [rbp - 56]
	lea r14d, [r14 + rax + 14]
	jmp .L1d708b
.L1d727e:
	mov rax, qword ptr [rbp - 80]
	lea rdx, [rbp - 384]
	mov qword ptr [rdx + 8], rax
	push 102
	pop rsi
	mov rdi, r15
	call hide_unused_button_glyphs
	lea rsi, [rip + emotes_data_3114a0]
	lea rdx, [rip + data_250b2d]
	mov rdi, r15
	xor ecx, ecx
	xor r8d, r8d
	mov dword ptr [rip + is_emote_overlay_shown], 1
	mov r12, r15
	call invoke_flash_method
	mov r15, qword ptr [rbp - 200]
	cmp r15d, 9
	jge .L1d7aa9
.L1d72d1:
	xor r8d, r8d
	cmp r15d, 9
	lea rsi, [rip + emotes_data_3114d0]
	lea rdx, [rip + data_25812e]
	setge r8b
	push 2
	pop rcx
	mov rdi, r12
	call set_flash_property
	mov eax, dword ptr [rbp - 176]
	mov dword ptr [rip + emotes_data_2feab0], eax
	mov dword ptr [rip + emotes_block_2ff3e0], 3212836864
.L1d730b:
	vmovss xmm0, dword ptr [rip + emote_wheel_state_values]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	xor eax, eax
	vucomiss xmm0, xmm3
	setae cl
	cmp dword ptr [rbp - 44], 0
	jg .L1d7332
	mov eax, dword ptr [rip + emotes_int_2feaf0]
	jmp .L1d7334
.L1d7332:
	mov al, cl
.L1d7334:
	vsubss xmm1, xmm3, xmm0
	vmulss xmm0, xmm1, dword ptr [rip + int_240a70]
	mov cl, byte ptr [rip + emote_wheel_input_flag]
	vmovaps xmm2, xmm1
	vmulss xmm0, xmm0, xmm1
	test eax, eax
	jne .L1d7358
	vmovaps xmm1, xmm0
	jmp .L1d7360
.L1d7358:
	vmulss xmm1, xmm2, dword ptr [rip + int_2406a8]
.L1d7360:
	test cl, 1
	jne .L1d7369
	vmovaps xmm1, xmm0
.L1d7369:
	cmp byte ptr [rbp - 188], 0
	jne .L1d7376
	vmovaps xmm1, xmm0
.L1d7376:
	mov dword ptr [rip + emotes_int_2feaf0], eax
	vfnmadd213ss xmm2, xmm1, xmm3
	cmp byte ptr [rbp - 84], 0
	vmovss xmm0, dword ptr [rip + emotes_int_2ff3a4]
	vmovss dword ptr [rbp - 120], xmm2
	vmovss dword ptr [rbp - 132], xmm0
	je .L1d73a8
	vucomiss xmm2, dword ptr [rbp - 132]
	jne .L1d73a8
	jnp .L1d7427
.L1d73a8:
	vcvtss2sd xmm0, xmm15, dword ptr [rbp - 120]
	lea r12, [rip + emotes_data_3105d0]
	lea rdx, [rip + aScalex]
	vmovq r14, xmm0
	push 5
	pop r15
	mov rbx, qword ptr [rbp - 56]
	mov rsi, r12
	mov ecx, r15d
	mov r8, r14
	mov rdi, rbx
	call set_flash_property
	lea r13, [rip + aScaley]
	mov rdi, rbx
	mov rsi, r12
	mov ecx, r15d
	mov r8, r14
	mov rdx, r13
	call set_flash_property
	lea r12, [rip + emote_wheel_clip]
	mov rdi, rbx
	lea rdx, [rip + aScalex]
	mov ecx, r15d
	mov r8, r14
	mov rsi, r12
	call set_flash_property
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r13
	mov ecx, r15d
	mov r8, r14
	call set_flash_property
.L1d7427:
	vmovss xmm0, dword ptr [rip + emote_wheel_blend_amount]
	call smoothstep_clamped_202f8d
	vmovss xmm1, dword ptr [rip + int_23fd10]
	mov eax, dword ptr [rip + emote_wheel_rotation]
	vmovss dword ptr [rbp - 200], xmm0
	lea r14, [rip + emotes_data_310780]
	lea r12, [rip + emotes_data_310c30]
	mov ecx, eax
	neg ecx
	cmp dword ptr [rbp - 208], 0
	vsubss xmm0, xmm1, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_2400e0]
	cmove ecx, eax
	xor ebx, ebx
	vcvtsi2ss xmm1, xmm15, ecx
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 168], xmm0
	vmovss xmm0, dword ptr [rbp - 120]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vmulss xmm0, xmm0, dword ptr [rip + emotes_int_240838]
	vmovss dword ptr [rbp - 184], xmm0
	push 5
	pop r13
.L1d74a5:
	cmp rbx, 32
	je .L1d7706
	lea r15, [rip + emote_wheel_textures]
	vmovss xmm0, dword ptr [rbx + r15 + 2492]
	vmovss dword ptr [rbp - 176], xmm0
	call smoothstep_clamped_202f8d
	vmulss xmm2, xmm0, dword ptr [rip + int_240a0c]
	vmovaps xmm1, xmm0
	vmovss xmm0, dword ptr [rbp - 120]
	lea rax, [rip + emotes_data_2c46c0]
	cmp byte ptr [rbp - 84], 0
	vmovss xmm4, dword ptr [rax + 2*rbx]
	vmovss xmm3, dword ptr [rax + 2*rbx + 4]
	vmovss dword ptr [rbp - 80], xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0x36,0x93,0x06,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0x37,0x93,0x06,0x00
.endif
	vmovss dword ptr [rbp - 112], xmm4
	vmovss dword ptr [rbp - 160], xmm3
	vmovss dword ptr [rbp - 128], xmm2
	je .L1d7530
	vmovss xmm2, dword ptr [rbp - 176]
	vucomiss xmm2, dword ptr [rbx + r15 + 2548]
	jne .L1d7530
	jnp .L1d76d4
.L1d7530:
	mov r15, qword ptr [rbp - 56]
	vxorps xmm0, xmm0, xmm0
	xor r8d, r8d
	mov rsi, r14
	lea rdx, [rip + data_25812e]
	vucomiss xmm1, xmm0
	seta r8b
	mov rdi, r15
	push 2
	pop rcx
	call set_flash_property
	vcvtss2sd xmm0, xmm15, dword ptr [rbp - 80]
	mov rdi, r15
	mov rsi, r14
	lea rdx, [rip + aAlpha]
	mov ecx, r13d
	vmovq r8, xmm0
	call set_flash_property
.L1d7577:
	vmovss xmm0, dword ptr [rip + emotes_int_240838]
	vmulss xmm0, xmm0, dword ptr [rbp - 112]
	call round_to_nearest_float
	vmovss xmm1, dword ptr [rbp - 112]
	vfmadd231ss xmm0, xmm1, dword ptr [rbp - 184]
	vmovss dword ptr [rbp - 176], xmm0
	vmovss xmm0, dword ptr [rip + int_240a0c]
	vmulss xmm0, xmm1, xmm0
	call round_to_nearest_float
	vmovss xmm1, dword ptr [rbp - 176]
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 80]
	vmovss dword ptr [rbp - 176], xmm0
	vmovss xmm0, dword ptr [rbp - 160]
	vmulss xmm0, xmm0, dword ptr [rip + emotes_int_240838]
	call round_to_nearest_float
	vmovss xmm1, dword ptr [rbp - 160]
	vfmadd231ss xmm0, xmm1, dword ptr [rbp - 184]
	vmovss dword ptr [rbp - 44], xmm0
	vmulss xmm0, xmm1, dword ptr [rip + int_240a0c]
	call round_to_nearest_float
	vmovss xmm1, dword ptr [rbp - 44]
	mov r15, qword ptr [rbp - 56]
	mov rsi, r12
	lea rdx, [rip + data_248a8d]
	mov ecx, r13d
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rbp - 128]
	mov rdi, r15
	vmovss dword ptr [rbp - 44], xmm0
	vmovss xmm0, dword ptr [rbp - 160]
	vmulss xmm0, xmm0, dword ptr [rbp - 168]
	vfmadd213ss xmm0, xmm1, dword ptr [rbp - 176]
	vcvtss2sd xmm0, xmm0, xmm0
	vmovq r8, xmm0
	call set_flash_property
	vmovss xmm0, dword ptr [rbp - 168]
	vmovss xmm1, dword ptr [rbp - 128]
	mov rdi, r15
	mov rsi, r12
	lea rdx, [rip + data_2476bd]
	mov ecx, r13d
	vmulss xmm0, xmm0, dword ptr [rbp - 112]
	vfmsub213ss xmm0, xmm1, dword ptr [rbp - 44]
	vcvtss2sd xmm0, xmm0, xmm0
	vmovq r8, xmm0
	call set_flash_property
	vmovss xmm0, dword ptr [rip + int_240a70]
	vmovss xmm1, dword ptr [rbp - 80]
	mov rdi, r15
	mov rsi, r12
	lea rdx, [rip + aAlpha]
	mov ecx, r13d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xa6,0x8f,0x06,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xa7,0x8f,0x06,0x00
.endif
	vmulss xmm0, xmm0, dword ptr [rbp - 200]
	vcvtss2sd xmm0, xmm0, xmm0
	vmovq r8, xmm0
	call set_flash_property
.L1d76c0:
	add rbx, 4
	add r14, 48
	add r12, 240
	jmp .L1d74a5
.L1d76d4:
	vucomiss xmm0, dword ptr [rbp - 132]
	jne .L1d7577
	jp .L1d7577
	vmovss xmm0, dword ptr [rip + emote_wheel_blend_amount]
	vucomiss xmm0, dword ptr [rip + emotes_int_2ff404]
	jne .L1d7577
	jp .L1d7577
	jmp .L1d76c0
.L1d7706:
	vmovss xmm0, dword ptr [rip + emotes_data_2ff3d8]
	vmovss xmm1, dword ptr [rip + emote_wheel_smoothed_vector]
	vmovss dword ptr [rbp - 128], xmm0
	vmulss xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 160], xmm1
	vfmadd231ss xmm0, xmm1, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 80], xmm0
	call smoothstep_clamped_202f8d
	vmovss xmm1, dword ptr [rip + int_2407e0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x51,0x92,0x06,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x52,0x92,0x06,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_240858]
	vmulss xmm2, xmm1, dword ptr [rip + emotes_int_2403b8]
	vmovss xmm1, dword ptr [rbp - 80]
	vucomiss xmm0, xmm1
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 112], xmm0
	ja .L1d7784
	vmovss xmm0, dword ptr [rbp - 160]
	vdivss xmm0, xmm0, xmm1
	vmulss xmm0, xmm2, xmm0
	vmovss dword ptr [rbp - 112], xmm0
.L1d7784:
	vaddss xmm0, xmm1, dword ptr [rip + int_2407e8]
	vmovss dword ptr [rbp - 184], xmm2
	vdivss xmm0, xmm0, dword ptr [rip + int_240568]
	call smoothstep_clamped_202f8d
	cmp byte ptr [rbp - 84], 0
	vmovss dword ptr [rbp - 168], xmm0
	je .L1d77e9
	vmovss xmm0, dword ptr [rbp - 160]
	vucomiss xmm0, dword ptr [rip + emotes_int_2ff40c]
	jne .L1d77e9
	jp .L1d77e9
	vmovss xmm0, dword ptr [rbp - 120]
	vucomiss xmm0, dword ptr [rbp - 132]
	jne .L1d77e9
	jp .L1d77e9
	vmovss xmm0, dword ptr [rbp - 128]
	vucomiss xmm0, dword ptr [rip + emotes_int_2ff410]
	jne .L1d77e9
	jnp .L1d78a4
.L1d77e9:
	vmovss xmm0, dword ptr [rbp - 128]
	vmovss xmm1, dword ptr [rbp - 80]
	lea r14, [rip + emotes_data_311620]
	lea rdx, [rip + data_248a8d]
	vdivss xmm0, xmm0, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_240858]
	vmulss xmm0, xmm0, dword ptr [rbp - 184]
	vandnps xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_240368]
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rbp - 112]
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 120]
	vcvtss2sd xmm0, xmm0, xmm0
	vmovq r8, xmm0
	push 5
	pop r15
	mov rbx, qword ptr [rbp - 56]
	mov rsi, r14
	mov ecx, r15d
	mov rdi, rbx
	call set_flash_property
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rip + int_240368]
	lea rdx, [rip + data_2476bd]
	mov rdi, rbx
	mov rsi, r14
	mov ecx, r15d
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 120]
	vcvtss2sd xmm0, xmm0, xmm0
	vmovq r8, xmm0
	call set_flash_property
	vcvtss2sd xmm0, xmm15, dword ptr [rbp - 168]
	lea rdx, [rip + aAlpha]
	mov rdi, rbx
	mov rsi, r14
	mov ecx, r15d
	vmovq r8, xmm0
	call set_flash_property
.L1d78a4:
	xor ebx, ebx
	lea r13, [rip + emotes_data_3104b0]
	lea r14, [rip + aAlpha]
	push 5
	pop r15
.L1d78b8:
	cmp rbx, 144
	je .L1d7916
	vmovss xmm0, dword ptr [rip + emote_wheel_fade_amount]
	cmp byte ptr [rbp - 84], 0
	je .L1d78db
	vucomiss xmm0, dword ptr [rip + emotes_int_2ff408]
	jne .L1d78db
	jnp .L1d7926
.L1d78db:
	lea r12, [rbx + r13 + 3840]
	call smoothstep_clamped_202f8d
	vmovss xmm1, dword ptr [rip + int_240138]
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r12
	mov rdx, r14
	mov ecx, r15d
	vfmadd213ss xmm0, xmm1, xmm1
	vcvtss2sd xmm0, xmm0, xmm0
	vmovq r8, xmm0
	call set_flash_property
	add rbx, 48
	jmp .L1d78b8
.L1d7916:
	vmovss xmm0, dword ptr [rip + emote_wheel_smoothed_angle]
	cmp byte ptr [rbp - 84], 0
	jne .L1d792e
	jmp .L1d793a
.L1d7926:
	vmovss xmm0, dword ptr [rip + emote_wheel_smoothed_angle]
.L1d792e:
	vucomiss xmm0, dword ptr [rip + emotes_int_2ff414]
	jne .L1d793a
	jnp .L1d7984
.L1d793a:
	mov rdi, qword ptr [rbp - 216]
	vcvtss2sd xmm0, xmm0, xmm0
	mov eax, edi
	dec eax
	vcvtsi2sd xmm1, xmm15, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0x99,0x0d,0x72,0xbc,0x06,0x00
.else
	.byte 0xc4,0xe2,0xf9,0x99,0x0d,0x5b,0xbc,0x06,0x00
.endif
	vmovsd qword ptr [rbp - 80], xmm1
	call get_wheel_item_angle_size
	vmulsd xmm0, xmm0, qword ptr [rbp - 80]
	lea rsi, [rip + emotes_data_3114d0]
	lea rdx, [rip + data_248a8d]
	vmovq r8, xmm0
	push 5
	pop rcx
	mov rdi, qword ptr [rbp - 56]
	call set_flash_property
.L1d7984:
	vmovss xmm0, dword ptr [rip + emote_wheel_state_values]
	vucomiss xmm0, dword ptr [rip + emotes_block_2ff3e0]
	jne .L1d799c
	jnp .L1d7a1c
.L1d799c:
	call smoothstep_clamped_202f8d
	vcvtss2sd xmm0, xmm0, xmm0
	lea rsi, [rip + emote_wheel_shape]
	lea rdx, [rip + aAlpha]
	vmovq r14, xmm0
	push 5
	pop r12
	mov rdi, qword ptr [rbp - 56]
	mov ecx, r12d
	mov r8, r14
	call set_flash_property
	mov al, byte ptr [rip + button_glyph_count]
	mov ebx, 992
	xor r13d, r13d
	lea r15, [rip + button_glyph_objects]
.L1d79e0:
	movzx ecx, al
	cmp r13, rcx
	jae .L1d7a1c
	cmp byte ptr [r13 + r15 + 4064], 102
	jne .L1d7a13
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [r15 + rbx]
	lea rdx, [rip + aAlpha]
	mov ecx, r12d
	mov r8, r14
	call set_flash_property
	mov al, byte ptr [rip + button_glyph_count]
.L1d7a13:
	inc r13
	add rbx, 48
	jmp .L1d79e0
.L1d7a1c:
	vmovss xmm0, dword ptr [rbp - 120]
	lea rsi, [rip + emote_wheel_overlay]
	lea rcx, [rip + emotes_data_2feaf4]
	vmovss dword ptr [rip + emotes_int_2ff3a4], xmm0
	vmovups ymm0, ymmword ptr [rip + emote_wheel_state_values]
	vmovups ymmword ptr [rip + emotes_block_2ff3e0], ymm0
	vmovups ymm0, ymmword ptr [rip + emotes_data_2ff3c0]
	vmovups ymmword ptr [rip + emotes_data_2ff3f8], ymm0
	mov r8d, dword ptr [rip + emote_wheel_loaded_count]
	push 1
	pop rdx
	vmovsd xmm0, qword ptr [rip + long_244540]
	vmovsd xmm1, qword ptr [rip + emotes_long_243ce8]
	vmovsd xmm2, qword ptr [rip + long_243370]
	vmovsd xmm3, qword ptr [rip + long_242880]
	mov r12, qword ptr [rbp - 56]
	xor r9d, r9d
	mov dword ptr [rbp - 44], 0
	mov rdi, r12
	vzeroupper
	call draw_live_overlay_picture
	movabs r13, 627065229480
	jmp .L1d56b3
.L1d7aa9:
	mov rbx, qword ptr [rbp - 216]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x0d,0x08,0xbc,0x06,0x00
.else
	.byte 0xc5,0xfb,0x12,0x0d,0xf1,0xbb,0x06,0x00
.endif
	lea eax, [rbx - 1]
	mov edi, ebx
	vcvtsi2sd xmm0, xmm15, eax
	vxorpd xmm0, xmm0, xmm1
	vmovapd xmmword ptr [rbp - 112], xmm0
	call get_wheel_item_angle_size
	vmovsd qword ptr [rbp - 160], xmm0
	vxorpd xmm0, xmm0, xmm0
	lea r14, [rip + emotes_data_3114a0]
.L1d7ae2:
	sub ebx, 1
	jb .L1d72d1
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd xmm1, qword ptr [rip + long_2436a0]
	vmovsd xmm2, qword ptr [rip + long_244138]
	vmovsd xmm3, qword ptr [rip + long_2429a0]
	mov rdi, r12
	mov rsi, r14
	mov edx, 16777215
	vmovsd xmm0, qword ptr [rbp - 80]
	vfmadd231sd xmm0, xmm1, qword ptr [rbp - 112]
	vmulsd xmm1, xmm0, qword ptr [rbp - 160]
	vmovsd xmm0, qword ptr [rip + long_242700]
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rbp - 80]
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	jmp .L1d7ae2
	.size draw_emote_wheel, . - draw_emote_wheel
.endif

// Draws the curved segment shapes of the wheel from an angle table.
.ifndef FROM_C_draw_emote_wheel_segment
	.section .text.draw_emote_wheel_segment,"ax",@progbits
	.globl draw_emote_wheel_segment
	.type draw_emote_wheel_segment,@function
draw_emote_wheel_segment:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 840
	movsxd rax, esi
	lea rcx, [rip + emotes_data_244c00]
	mov r15d, edx
	mov rbx, rdi
	vcvtss2sd xmm4, xmm15, dword ptr [rcx + 4*rax]
	add eax, 2
	and eax, 7
	vcvtss2sd xmm5, xmm15, dword ptr [rcx + 4*rax]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x49,0x13,0x04,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0x32,0x13,0x04,0x00
.endif
	vxorps xmm6, xmm5, xmm0
	push 48
	pop rax
	vmovsd xmm0, qword ptr [rip + long_243568]
	lea rcx, [rbp - 872]
	xor edx, edx
	lea rsi, [rip + emotes_data_2c4940]
	lea rdi, [rip + emotes_data_241220]
.L20239d:
	cmp rax, -1
	je .L20240c
	xor r8d, r8d
	cmp rdx, 25
	mov r9, rdx
	cmovae r9, rax
	setae r8b
	inc rdx
	dec rax
	mov r9d, r9d
	movsx r10d, word ptr [rsi + 4*r9]
	movsx r9d, word ptr [rsi + 4*r9 + 2]
	vcvtsi2sd xmm2, xmm15, r9d
	vcvtsi2sd xmm1, xmm15, r10d
	vmulsd xmm1, xmm1, qword ptr [rdi + 8*r8]
	vmulsd xmm2, xmm2, xmm0
	vmovapd xmm3, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd9,0xa9,0x1d,0x56,0x21,0x04,0x00
.else
	.byte 0xc4,0xe2,0xd9,0xa9,0x1d,0x3f,0x21,0x04,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xc9,0xa9,0x15,0xf5,0x18,0x04,0x00
.else
	.byte 0xc4,0xe2,0xc9,0xa9,0x15,0xde,0x18,0x04,0x00
.endif
	vfmadd231sd xmm3, xmm5, xmm1
	vfmadd231sd xmm2, xmm4, xmm1
	vmovsd qword ptr [rcx - 8], xmm3
	vmovsd qword ptr [rcx], xmm2
	add rcx, 16
	jmp .L20239d
.L20240c:
	xor r12d, r12d
	test r15d, r15d
	lea rax, [rip + emote_wheel_ring_layer]
	lea r14, [rip + emote_wheel_segment_layer]
	mov rdi, rbx
	mov edx, 16777215
	vmovsd qword ptr [rbp - 48], xmm4
	vmovaps xmmword ptr [rbp - 96], xmm5
	vmovaps xmmword ptr [rbp - 80], xmm6
	sete r12b
	cmove r14, rax
	lea rax, [rip + emotes_data_241130]
	shl r12d, 3
	mov rsi, r14
	vmovsd xmm0, qword ptr [r12 + rax]
	lea rax, [rip + emotes_data_241020]
	vmovsd xmm1, qword ptr [r12 + rax]
	call set_line_style
	lea rax, [rip + emotes_data_240de0]
	lea rcx, [rbp - 880]
	vmovsd xmm0, qword ptr [r12 + rax]
	push 49
	pop r8
	mov rdi, rbx
	mov rsi, r14
	mov edx, 16777215
	call fill_polygon
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	mov rdi, rbx
	mov rsi, r14
	xor edx, edx
	xor r13d, r13d
	call set_line_style
	vmovsd xmm11, qword ptr [rip + emotes_long_243ce8]
	vmovsd xmm10, qword ptr [rip + long_244540]
	vmovapd xmm9, xmmword ptr [rbp - 80]
	vmovapd xmm8, xmmword ptr [rbp - 96]
	vmovsd xmm7, qword ptr [rbp - 48]
	vxorpd xmm0, xmm0, xmm0
	test r15d, r15d
	je .L202658
	vmovsd xmm12, qword ptr [rip + long_243370]
	lea r15, [rbp - 880]
	push 16
	pop r12
	vmovsd xmm13, qword ptr [rip + long_2438f8]
	vmovsd xmm14, qword ptr [rip + emotes_long_243770]
	vmovsd xmm15, qword ptr [rip + long_243560]
.L2024fc:
	cmp r13d, 18
	je .L202658
	vdivsd xmm2, xmm0, qword ptr [rip + long_2436e0]
	vmovapd xmm1, xmm12
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd xmm0, qword ptr [rip + long_244128]
	vmovsd xmm3, qword ptr [rip + long_242ba0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xb9,0x0d,0x40,0x05,0x04,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xb9,0x0d,0x29,0x05,0x04,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xa9,0x05,0x37,0x13,0x04,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xa9,0x05,0x20,0x13,0x04,0x00
.endif
	vmulsd xmm1, xmm1, qword ptr [rip + long_243c70]
	vsubsd xmm2, xmm12, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe1,0x99,0x15,0x5a,0x1b,0x04,0x00
.else
	.byte 0xc4,0xe2,0xe1,0x99,0x15,0x43,0x1b,0x04,0x00
.endif
	push -7
	pop rax
	push 8
	pop rcx
.L202554:
	cmp rcx, 248
	je .L2025c5
	vcvtsi2sd xmm3, xmm11, eax
	vmovapd xmm6, xmm14
	inc eax
	vdivsd xmm3, xmm3, xmm13
	vmulsd xmm5, xmm3, qword ptr [rip + long_242ea0]
	vmovapd xmm4, xmm3
	vfmadd213sd xmm4, xmm1, xmm0
	vfmadd213sd xmm5, xmm3, xmm12
	vfnmadd213sd xmm3, xmm3, xmm12
	vfmadd213sd xmm6, xmm4, xmm15
	vmulsd xmm3, xmm2, xmm3
	vfmadd213sd xmm5, xmm3, xmm6
	vmovapd xmm3, xmm4
	vfmadd213sd xmm4, xmm9, xmm11
	vfmadd213sd xmm3, xmm7, xmm10
	vfmadd231sd xmm4, xmm7, xmm5
	vfmadd231sd xmm3, xmm8, xmm5
	vmovsd qword ptr [rbp + rcx - 888], xmm3
	vmovsd qword ptr [rbp + rcx - 880], xmm4
	add rcx, 16
	jmp .L202554
.L2025c5:
	vmovaps xmm0, xmmword ptr [rbp - 880]
	xor eax, eax
	cmp r13d, 5
	mov edx, 16729739
	mov ecx, 16775672
	mov rdi, rbx
	mov rsi, r14
	mov r8d, r12d
	cmovb edx, ecx
	setb al
	lea rcx, [rip + emotes_data_240ea0]
	vmovaps xmmword ptr [rbp - 640], xmm0
	vmovsd xmm0, qword ptr [rcx + 8*rax]
	mov rcx, r15
	call fill_polygon
	vmovsd xmm12, qword ptr [rip + long_243370]
	vmovsd xmm0, qword ptr [rbp - 56]
	vmovsd xmm15, qword ptr [rip + long_243560]
	vmovsd xmm14, qword ptr [rip + emotes_long_243770]
	vmovsd xmm13, qword ptr [rip + long_2438f8]
	vmovsd xmm11, qword ptr [rip + emotes_long_243ce8]
	vmovsd xmm10, qword ptr [rip + long_244540]
	vmovapd xmm9, xmmword ptr [rbp - 80]
	vmovapd xmm8, xmmword ptr [rbp - 96]
	vmovsd xmm7, qword ptr [rbp - 48]
	inc r13d
	vaddsd xmm0, xmm12, xmm0
	jmp .L2024fc
.L202658:
	add rsp, 840
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_emote_wheel_segment, . - draw_emote_wheel_segment
.endif

// Shows an upper case centred label, shrunk to fit its width.
.ifndef FROM_C_draw_wheel_center_label
	.section .text.draw_wheel_center_label,"ax",@progbits
	.globl draw_wheel_center_label
	.type draw_wheel_center_label,@function
draw_wheel_center_label:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	movsxd rax, esi
	mov ebx, ecx
	lea rcx, [rip + emote_wheel_movie]
	mov dword ptr [rbp - 52], r8d
	mov r14, rdx
	mov r15, rdi
	xor r8d, r8d
	mov qword ptr [rbp - 64], r9
	imul rax, rax, 48
	test rdx, rdx
	lea rdx, [rip + data_25812e]
	setne r8b
	lea r12, [rax + rcx + 296]
	push 2
	pop r13
	mov rsi, r12
	mov ecx, r13d
	call set_flash_property
	test r14, r14
	je .L2027de
	mov rdx, r14
	mov r14d, dword ptr [rbp + 16]
	mov dword ptr [rbp - 48], ebx
	lea rbx, [rbp - 240]
	lea rsi, [rbp - 88]
	mov rdi, rbx
	call copy_utf8_string
.L2026ea:
	mov al, byte ptr [rbx]
	test al, al
	je .L202701
	lea ecx, [rax - 97]
	cmp cl, 25
	ja .L2026fc
	add al, -32
	mov byte ptr [rbx], al
.L2026fc:
	inc rbx
	jmp .L2026ea
.L202701:
	mov rbx, qword ptr [rbp - 64]
	mov ecx, dword ptr [rbp - 48]
	mov eax, ebx
	shr eax
	sub ecx, eax
	lea eax, [rbx - 6]
	vcvtsi2sd xmm0, xmm15, ecx
	vmovsd qword ptr [rbp - 48], xmm0
	vcvtsi2sd xmm0, xmm15, ebx
	add ebx, -8
	vmovsd qword ptr [rbp - 80], xmm0
	vcvtsi2sd xmm0, xmm15, eax
	vmovsd qword ptr [rbp - 72], xmm0
.L20272f:
	sub r13d, 1
	jb .L2027de
	mov rdi, qword ptr [rip + menu_html_text_buffer]
	lea rax, [rbp - 240]
	lea rdx, [rip + aCenter]
	mov qword ptr [rsp], rax
	lea rsi, [rdi + 1000]
	push 30
	pop rcx
	mov r9, qword ptr [rbp + 24]
	mov r8d, r14d
	call build_html_text
	mov eax, dword ptr [rbp - 52]
	lea ecx, [r14 + r14]
	vmovsd xmm1, qword ptr [rbp - 80]
	mov rdx, qword ptr [rip + menu_html_text_buffer]
	mov rdi, r15
	mov rsi, r12
	vcvtsi2sd xmm3, xmm15, ecx
	sub eax, r14d
	vcvtsi2sd xmm2, xmm15, eax
	vmovsd xmm0, qword ptr [rbp - 48]
	call set_text_field
	mov rdi, r15
	mov rsi, r12
	lea rdx, [rip + aTextwidth]
	call get_flash_number_member
	vucomisd xmm0, qword ptr [rbp - 72]
	jbe .L2027de
	vmovsd xmm1, qword ptr [rip + long_243530]
	vucomisd xmm1, xmm0
	jbe .L2027de
	imul r14d, ebx
	vcvtsi2sd xmm1, xmm15, r14d
	vdivsd xmm0, xmm1, xmm0
	vcvttsd2si r14d, xmm0
	cmp r14d, 21
	push 20
	pop rax
	cmovl r14d, eax
	jmp .L20272f
.L2027de:
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_wheel_center_label, . - draw_wheel_center_label
.endif

// Hides the wheel's picture overlay and button icon and clears its state.
.ifndef FROM_C_hide_wheel_overlay
	.section .text.hide_wheel_overlay,"ax",@progbits
	.globl hide_wheel_overlay
	.type hide_wheel_overlay,@function
hide_wheel_overlay:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 88
	vmovsd xmm2, qword ptr [rip + long_243370]
	vmovsd xmm3, qword ptr [rip + long_242880]
	lea rsi, [rip + emote_wheel_overlay]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov rbx, rdi
	call draw_live_overlay_picture
	cmp dword ptr [rip + is_emote_overlay_shown], 0
	je .L20285e
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rbp - 96]
	vmovups ymmword ptr [rdx + 48], ymm0
	vmovups ymmword ptr [rdx + 32], ymm0
	vmovups ymmword ptr [rdx], ymm0
	push 102
	pop rsi
	mov rdi, rbx
	vzeroupper
	call hide_unused_button_glyphs
	and dword ptr [rip + is_emote_overlay_shown], 0
.L20285e:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + emotes_data_2ff3c0], ymm0
	vmovups ymmword ptr [rip + emote_wheel_state_values], ymm0
	add rsp, 88
	pop rbx
	pop rbp
	vzeroupper
	ret
	.size hide_wheel_overlay, . - hide_wheel_overlay
.endif

// Destroys the wheel overlay objects and frees its pending textures.
.ifndef FROM_C_release_wheel_textures
	.section .text.release_wheel_textures,"ax",@progbits
	.globl release_wheel_textures
	.type release_wheel_textures,@function
release_wheel_textures:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp dword ptr [rip + has_emote_wheel_textures], 0
	je .L202898
	lea rsi, [rip + emote_wheel_overlay]
	call destroy_overlay_objects
.L202898:
	mov eax, dword ptr [rip + emote_wheel_picture_set]
	test eax, eax
	jne .L2028ab
	call read_cpu_timestamp
	shr rax, 21
.L2028ab:
	mov ecx, 31000
	xor edx, edx
	inc eax
	xor ebx, ebx
	lea r14, [rip + emote_wheel_textures]
	div ecx
	mov dword ptr [rip + emote_wheel_picture_set], edx
.L2028c5:
	cmp rbx, 176
	je .L2028e4
	xor edi, edi
	xchg qword ptr [rbx + r14], rdi
	test rdi, rdi
	je .L2028de
	call call_object_method_24
.L2028de:
	add rbx, 8
	jmp .L2028c5
.L2028e4:
	and dword ptr [rip + is_emote_wheel_drawn], 0
	pop rbx
	pop r14
	pop rbp
	ret
	.size release_wheel_textures, . - release_wheel_textures
.endif

// Reads the emote_icons data and paints an icon into pixels.
.ifndef FROM_C_render_emote_icon
	.section .text.render_emote_icon,"ax",@progbits
	.globl render_emote_icon
	.type render_emote_icon,@function
render_emote_icon:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 192
	mov r14d, esi
	mov ebx, edi
	lea rdi, [rip + aEmoteIcons]
	lea rdx, [rsp + 20]
	xor esi, esi
	xor r15d, r15d
	call get_data_file_entry
	test rax, rax
	je .L20296b
	mov rcx, rax
	mov eax, dword ptr [rsp + 20]
	mov qword ptr [rsp + 24], rax
	cmp eax, 8
	jb .L202992
	mov r15, rcx
	lea rsi, [rip + aEic1]
	push 4
	pop rdx
	mov rdi, rcx
	call memcmp
	test eax, eax
	jne .L202992
	mov rax, qword ptr [rsp + 24]
	mov ecx, dword ptr [r15 + 4]
	add eax, -8
	push 12
	pop rsi
	xor edx, edx
	div esi
	cmp ecx, eax
	ja .L202992
	jmp .L202995
.L20296b:
	lea rdi, [rip + aEmoteIcons]
	call find_data_entry_index
	cmp eax, -1
	je .L202989
	cmp dword ptr [rip + data_file_error_code], 0
	je .L202f78
.L202989:
	mov eax, dword ptr [rsp + 20]
	mov qword ptr [rsp + 24], rax
.L202992:
	xor r15d, r15d
.L202995:
	mov rax, qword ptr [rip + emote_table]
	vpbroadcastd ymm4, dword ptr [rip + emotes_int_23fd58]
	vpbroadcastw xmm0, word ptr [rip + emotes_short_24492e]
	mov qword ptr [rsp + 32], r15
	lea rcx, [rip + emote_wheel_textures]
	mov qword ptr [rsp + 64], r14
	lea r12d, [8*r14]
	mov r14d, 128
	mov qword ptr [rsp + 88], rax
	add rax, 16
	mov qword ptr [rsp + 80], rax
	lea rax, [r15 + 8]
	mov r15, qword ptr [rip + long_3104a8]
	mov qword ptr [rsp + 72], rax
	mov eax, ebx
	mov qword ptr [rsp + 56], rax
	lea rax, [rcx + 8*rax]
	mov qword ptr [rsp + 96], rax
	xor eax, eax
	vmovdqa xmmword ptr [rsp + 112], xmm0
	vmovdqa ymmword ptr [rsp + 128], ymm4
.L202a0c:
	cmp rax, 8
	je .L202f5c
	mov rcx, qword ptr [rsp + 96]
	mov qword ptr [rsp + 104], rax
	shl rax, 4
	mov esi, 224
	mov edx, 224
	mov rdi, qword ptr [rcx + rax + 48]
	lea rcx, [rsp + 52]
	vzeroupper
	call get_texture_data_buffer
	mov rbx, rax
	call get_emote_count
	cdqe
	mov qword ptr [rsp + 40], r12
	cmp r12, rax
	jge .L202a63
	mov rdi, qword ptr [rsp + 88]
	mov esi, r12d
	call get_wheel_texture_data
	jmp .L202a65
.L202a63:
	xor eax, eax
.L202a65:
	vmovdqa ymm4, ymmword ptr [rsp + 128]
	test rbx, rbx
	je .L202f47
	mov r12d, dword ptr [rsp + 52]
	xor ecx, ecx
	mov rdx, rax
	xor esi, esi
.L202a83:
	cmp rcx, 224
	je .L202af6
	mov edi, esi
	xor r8d, r8d
	add rdi, rbx
.L202a94:
	cmp r8, 224
	jae .L202ae7
	test rax, rax
	je .L202acc
	vpmovzxbw ymm0, xmmword ptr [rdx + r8]
	vextracti128 xmm1, ymm0, 1
	vpmovzxwd ymm0, xmm0
	vpmovzxwd ymm1, xmm1
	vpslld ymm2, ymm0, 24
	vpslld ymm0, ymm1, 24
	vpor ymm1, ymm2, ymm4
	vpor ymm0, ymm0, ymm4
	jmp .L202ad4
.L202acc:
	vmovdqa ymm1, ymm4
	vmovdqa ymm0, ymm4
.L202ad4:
	vmovdqu ymmword ptr [rdi + 4*r8], ymm1
	vmovdqu ymmword ptr [rdi + 4*r8 + 32], ymm0
	add r8, 16
	jmp .L202a94
.L202ae7:
	inc rcx
	add esi, r12d
	add rdx, 224
	jmp .L202a83
.L202af6:
	cmp qword ptr [rsp + 32], 0
	je .L202f47
	test rax, rax
	jne .L202f47
	vzeroupper
	call get_emote_count
	cdqe
	cmp qword ptr [rsp + 40], rax
	jge .L202f47
	mov rdi, qword ptr [rsp + 40]
	shl rdi, 7
	add rdi, qword ptr [rsp + 80]
	call hash_string_fnv
	lea rdi, [rip + aNote]
	mov r13d, eax
	call hash_string_fnv
	mov rcx, qword ptr [rsp + 32]
	mov rsi, qword ptr [rsp + 72]
	xor edx, edx
	mov ecx, dword ptr [rcx + 4]
.L202b51:
	sub rcx, 1
	jb .L202b74
	mov edi, dword ptr [rsi]
	cmp edi, r13d
	jne .L202b63
.L202b5e:
	mov rdx, rsi
	jmp .L202b6e
.L202b63:
	test rdx, rdx
	jne .L202b6e
	cmp edi, eax
	je .L202b5e
	xor edx, edx
.L202b6e:
	add rsi, 12
	jmp .L202b51
.L202b74:
	vbroadcastss ymm0, dword ptr [rip + int_2403d0]
	vbroadcastss ymm13, dword ptr [rip + int_23fd10]
	vmovss xmm14, dword ptr [rip + emotes_int_240330]
	vmovss xmm15, dword ptr [rip + emotes_int_23fd00]
	vxorps xmm12, xmm12, xmm12
	test rdx, rdx
	je .L202bae
	mov rcx, qword ptr [rsp + 24]
	mov eax, dword ptr [rdx + 4]
	mov esi, ecx
	sub esi, eax
	jae .L202bb4
.L202bae:
	xor ecx, ecx
	xor eax, eax
	jmp .L202bca
.L202bb4:
	mov ecx, dword ptr [rdx + 8]
	shr esi, 2
	lea edx, [rcx - 1]
	cmp edx, esi
	mov edx, 0
	cmovae ecx, edx
	cmovae eax, edx
.L202bca:
	xor edx, edx
.L202bcc:
	cmp rdx, 16384
	jae .L202be8
	vmovups ymmword ptr [r15 + 4*rdx + 32], ymm0
	vmovups ymmword ptr [r15 + 4*rdx], ymm0
	add rdx, 16
	jmp .L202bcc
.L202be8:
	add rax, qword ptr [rsp + 32]
	xor edi, edi
.L202bef:
	cmp rdi, rcx
	je .L202e9e
	movzx esi, word ptr [rax + 4*rdi]
	mov rdx, rdi
	vmovaps xmm5, xmm14
	test sil, 1
	je .L202c29
	vmovss xmm5, dword ptr [rip + int_23ffcc]
	lea rdi, [rdx + 1]
	cmp rdi, rcx
	je .L202c29
	vmovss xmm5, dword ptr [rip + int_23ffcc]
	test byte ptr [rax + 4*rdx + 4], 1
	je .L202bef
.L202c29:
	vmovd xmm1, esi
	and esi, 1
	vmovss xmm2, dword ptr [rip + emotes_int_2402a4]
	vbroadcastss xmm3, dword ptr [rip + emotes_int_2402a4]
	vmovss xmm8, dword ptr [rip + int_23fd10]
	vmovss xmm10, dword ptr [rip + int_2401d4]
	vxorps xmm9, xmm9, xmm9
	cmp si, 1
	mov esi, edx
	sbb esi, 0
	movsx edi, word ptr [rax + 4*rsi + 2]
	vpinsrw xmm1, xmm1, word ptr [rax + 4*rsi], 1
	movsx esi, word ptr [rax + 4*rdx + 2]
	vpand xmm1, xmm1, xmmword ptr [rsp + 112]
	vcvtsi2ss xmm0, xmm11, edi
	vfmadd213ss xmm0, xmm2, xmm15
	vpmovsxwd xmm1, xmm1
	vcvtdq2ps xmm4, xmm1
	vbroadcastss xmm1, dword ptr [rip + emotes_int_23fd00]
	vcvtsi2ss xmm6, xmm11, esi
	vfmadd213ps xmm4, xmm3, xmm1
	vfmadd213ss xmm6, xmm2, xmm15
	vmovshdup xmm1, xmm4
	vsubss xmm3, xmm6, xmm0
	vsubss xmm2, xmm4, xmm1
	vmulss xmm7, xmm3, xmm3
	vbroadcastss ymm3, xmm3
	vfmadd231ss xmm7, xmm2, xmm2
	vbroadcastss ymm2, xmm2
	vdivss xmm8, xmm8, xmm7
	vcmpltss xmm7, xmm9, xmm7
	vmovss xmm9, dword ptr [rip + int_23ffc8]
	vandps xmm7, xmm8, xmm7
	vminss xmm8, xmm1, xmm4
	vmaxss xmm4, xmm4, xmm1
	vaddss xmm4, xmm5, xmm4
	vsubss xmm8, xmm8, xmm5
	vaddss xmm4, xmm10, xmm4
	vaddss xmm8, xmm8, xmm9
	vcvttss2si r8d, xmm4
	vminss xmm4, xmm0, xmm6
	vcvttss2si esi, xmm8
	vsubss xmm4, xmm4, xmm5
	mov r10d, esi
	vaddss xmm4, xmm9, xmm4
	sar r10d, 31
	andn esi, r10d, esi
	vcvttss2si edi, xmm4
	vmaxss xmm4, xmm6, xmm0
	vaddss xmm4, xmm5, xmm4
	vbroadcastss ymm5, xmm5
	mov r10d, edi
	vaddss xmm4, xmm10, xmm4
	sar r10d, 31
	andn edi, r10d, edi
	cmp r8d, r14d
	cmovge r8d, r14d
	mov r10, rdi
	vcvttss2si r9d, xmm4
	vbroadcastss ymm4, xmm7
	movsxd r8, r8d
	cmp r9d, r14d
	cmovge r9d, r14d
	shl r10, 9
	and esi, 2147483632
	movsxd r9, r9d
	add r10, r15
.L202d5a:
	cmp rdi, r9
	jge .L202e93
	test rdi, rdi
	js .L202d6f
	vcvtsi2ss xmm6, xmm11, rdi
	jmp .L202d88
.L202d6f:
	mov r13d, edi
	mov r11, rdi
	shr r11
	and r13d, 1
	or r13, r11
	vcvtsi2ss xmm6, xmm11, r13
	vaddss xmm6, xmm6, xmm6
.L202d88:
	vaddss xmm6, xmm6, dword ptr [rip + int_240138]
	vxorps xmm7, xmm7, xmm7
	mov r11, rsi
	vsubss xmm6, xmm6, xmm0
	vaddss xmm6, xmm6, xmm7
	vbroadcastss ymm6, xmm6
	vmulps ymm7, ymm3, ymm6
.L202da8:
	cmp r11, r8
	jge .L202e84
	vcvtsi2ss xmm8, xmm13, r11d
	vaddss xmm8, xmm8, dword ptr [rip + int_240138]
	vmovaps ymm10, ymm2
	vmovups ymm11, ymmword ptr [r10 + 4*r11 + 32]
	vsubss xmm8, xmm8, xmm1
	vbroadcastss ymm9, xmm8
	vaddps ymm8, ymm9, ymmword ptr [rip + emotes_block_245300]
	vaddps ymm9, ymm9, ymmword ptr [rip + emotes_block_244e60]
	vfmadd213ps ymm10, ymm9, ymm7
	vmulps ymm10, ymm10, ymm4
	vmaxps ymm10, ymm10, ymm12
	vminps ymm10, ymm10, ymm13
	vfnmadd231ps ymm9, ymm10, ymm2
	vfnmadd213ps ymm10, ymm3, ymm6
	vmulps ymm10, ymm10, ymm10
	vfmadd231ps ymm10, ymm9, ymm9
	vsqrtps ymm9, ymm10
	vsubps ymm9, ymm9, ymm5
	vminps ymm10, ymm9, ymm11
	vcmpunordps ymm11, ymm11, ymm11
	vblendvps ymm9, ymm10, ymm9, ymm11
	vmovaps ymm10, ymm2
	vmovups ymm11, ymmword ptr [r10 + 4*r11]
	vfmadd213ps ymm10, ymm8, ymm7
	vmovups ymmword ptr [r10 + 4*r11 + 32], ymm9
	vmulps ymm10, ymm10, ymm4
	vmaxps ymm10, ymm10, ymm12
	vminps ymm10, ymm10, ymm13
	vfnmadd231ps ymm8, ymm10, ymm2
	vfnmadd213ps ymm10, ymm3, ymm6
	vmulps ymm10, ymm10, ymm10
	vfmadd231ps ymm10, ymm8, ymm8
	vsqrtps ymm8, ymm10
	vsubps ymm8, ymm8, ymm5
	vminps ymm10, ymm8, ymm11
	vcmpunordps ymm11, ymm11, ymm11
	vblendvps ymm8, ymm10, ymm8, ymm11
	vmovups ymmword ptr [r10 + 4*r11], ymm8
	add r11, 16
	jmp .L202da8
.L202e84:
	inc rdi
	add r10, 512
	jmp .L202d5a
.L202e93:
	inc rdx
	mov rdi, rdx
	jmp .L202bef
.L202e9e:
	vbroadcastss ymm2, dword ptr [rip + int_240138]
	vbroadcastss ymm3, dword ptr [rip + int_240660]
	vmovdqa ymm4, ymmword ptr [rsp + 128]
	imul eax, r12d, 48
	xor ecx, ecx
	mov rdx, r15
	add eax, 192
	add rbx, rax
	xor eax, eax
.L202ecc:
	cmp rax, 128
	je .L202f47
	mov esi, ecx
	xor edi, edi
	add rsi, rbx
.L202edb:
	cmp rdi, 128
	jae .L202f38
	vsubps ymm0, ymm2, ymmword ptr [rdx + 4*rdi]
	vsubps ymm1, ymm2, ymmword ptr [rdx + 4*rdi + 32]
	vmaxps ymm1, ymm1, ymm12
	vmaxps ymm0, ymm0, ymm12
	vminps ymm0, ymm0, ymm13
	vminps ymm1, ymm1, ymm13
	vfmadd213ps ymm1, ymm3, ymm2
	vfmadd213ps ymm0, ymm3, ymm2
	vcvttps2dq ymm0, ymm0
	vcvttps2dq ymm1, ymm1
	vpslld ymm1, ymm1, 24
	vpslld ymm0, ymm0, 24
	vpor ymm0, ymm0, ymm4
	vpor ymm1, ymm1, ymm4
	vmovdqu ymmword ptr [rsi + 4*rdi + 32], ymm1
	vmovdqu ymmword ptr [rsi + 4*rdi], ymm0
	add rdi, 16
	jmp .L202edb
.L202f38:
	inc rax
	add rdx, 512
	add ecx, r12d
	jmp .L202ecc
.L202f47:
	mov rax, qword ptr [rsp + 104]
	mov r12, qword ptr [rsp + 40]
	inc rax
	inc r12
	jmp .L202a0c
.L202f5c:
	mov rax, qword ptr [rsp + 64]
	mov rcx, qword ptr [rsp + 56]
	lea rdx, [rip + emote_wheel_textures]
	mov dword ptr [rdx + 4*rcx + 232], eax
	push 1
	pop r15
.L202f78:
	mov eax, r15d
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size render_emote_icon, . - render_emote_icon
.endif

// Returns a size of 20, or 300 split over the items when there are many.
.ifndef FROM_C_get_wheel_item_angle_size
	.section .text.get_wheel_item_angle_size,"ax",@progbits
	.globl get_wheel_item_angle_size
	.type get_wheel_item_angle_size,@function
get_wheel_item_angle_size:
	cmp edi, 17
	jge .L202fff
	vmovsd xmm0, qword ptr [rip + long_2445e8]
	ret
.L202fff:
	vmovsd xmm1, qword ptr [rip + long_242bc8]
	dec edi
	vcvtsi2sd xmm0, xmm15, edi
	vdivsd xmm0, xmm1, xmm0
	ret
	.size get_wheel_item_angle_size, . - get_wheel_item_angle_size
.endif

// Creates a rotated and scaled Loader for a wheel picture.
.ifndef FROM_C_create_wheel_picture
	.section .text.create_wheel_picture,"ax",@progbits
	.globl create_wheel_picture
	.type create_wheel_picture,@function
create_wheel_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r15d, ecx
	lea rcx, [rip + aFlashDisplayLo]
	mov r12d, r8d
	mov rbx, rdx
	mov r14, rdi
	call create_child_object
	test eax, eax
	je .L203083
	cmp r15d, 5
	push 8
	pop rax
	push 1
	pop rcx
	cmove ecx, eax
	mov qword ptr [rbp - 88], r15
	vcvtsi2sd xmm1, xmm15, ecx
	vmovsd qword ptr [rbp - 80], xmm1
	jg .L203094
	movsxd rax, r15d
	lea rcx, [rip + data_2c0c20]
	movsx edx, word ptr [rcx + 8*rax + 4]
	movsx eax, word ptr [rcx + 8*rax + 6]
	vcvtsi2sd xmm0, xmm15, edx
	neg eax
	vmulsd xmm2, xmm1, xmm0
	vcvtsi2sd xmm0, xmm15, eax
	vmulsd xmm0, xmm1, xmm0
	jmp .L2030a0
.L203083:
	xor eax, eax
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L203094:
	vmovsd xmm2, qword ptr [rip + emotes_long_2442c8]
	vmovapd xmm0, xmm2
.L2030a0:
	mov r15d, r12d
	movsxd r12, r12d
	lea rax, [rip + emotes_data_2c46c0]
	vmovsd qword ptr [rbp - 48], xmm2
	lea rdx, [rip + data_248a8d]
	vcvtss2sd xmm1, xmm15, dword ptr [rax + 8*r12]
	vcvtss2sd xmm3, xmm15, dword ptr [rax + 8*r12 + 4]
	vmovsd qword ptr [rbp - 72], xmm1
	vmovsd qword ptr [rbp - 56], xmm3
	vmovsd qword ptr [rbp - 64], xmm0
	vmulsd xmm0, xmm0, xmm1
	vfmsub231sd xmm0, xmm2, xmm3
	vmovq r8, xmm0
	push 5
	pop r13
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r13d
	call set_flash_property
	vmovsd xmm0, qword ptr [rbp - 56]
	vmovsd xmm1, qword ptr [rbp - 48]
	lea rdx, [rip + data_2476bd]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r13d
	vmulsd xmm0, xmm0, qword ptr [rbp - 64]
	vfmadd231sd xmm0, xmm1, qword ptr [rbp - 72]
	vmovq r8, xmm0
	call set_flash_property
	test r12d, r12d
	je .L203150
	vcvtsi2sd xmm0, xmm15, r15d
	vmulsd xmm0, xmm0, qword ptr [rip + long_242e28]
	lea rdx, [rip + data_252025]
	vmovq r8, xmm0
	push 5
	pop rcx
	mov rdi, r14
	mov rsi, rbx
	call set_flash_property
.L203150:
	vmovq xmm0, qword ptr [rbp - 80]
	mov r15, qword ptr [rbp - 88]
	cmp r15d, 5
	jne .L203194
	vmovq r12, xmm0
	lea rdx, [rip + aScalex]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r13d
	mov r8, r12
	call set_flash_property
	lea rdx, [rip + aScaley]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r13d
	mov r8, r12
	call set_flash_property
.L203194:
	lea r12, [rip + emotes_data_311f20]
	lea rsi, [rip + aImg0]
	mov rdi, r12
	call append_string
	mov ecx, dword ptr [rip + emote_wheel_picture_set]
	mov rdi, rax
	shl ecx, 5
	lea esi, [r15 + rcx + 1944000000]
	call append_number
	lea r15, [rip + emotes_data_3104b0]
	lea rdx, [rip + aUrl]
	push 6
	pop rcx
	mov rdi, r14
	mov rsi, r15
	mov r8, r12
	call set_flash_property
	lea rdx, [rip + data_25a855]
	push 1
	pop r8
	mov rdi, r14
	mov rsi, rbx
	mov rcx, r15
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp invoke_flash_method
	.size create_wheel_picture, . - create_wheel_picture
.endif

// Unsure: computes wheel pixels with vector arithmetic.
.ifndef FROM_C_rasterize_wheel_texture
	.section .text.rasterize_wheel_texture,"ax",@progbits
	.globl rasterize_wheel_texture
	.type rasterize_wheel_texture,@function
rasterize_wheel_texture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -64
	sub rsp, 768
	movsxd r8, edi
	lea rax, [rip + data_2c0c20]
	vbroadcastss ymm2, dword ptr [rip + int_240138]
	xor ecx, ecx
	cmp edi, 2
	vbroadcastss ymm10, dword ptr [rip + int_23fd10]
	vbroadcastss ymm13, dword ptr [rip + int_240660]
	vxorps xmm12, xmm12, xmm12
	lea r10, [rip + emotes_data_2c4730]
	lea r11, [rsp + 128]
	lea rbx, [rip + emotes_data_2c4700]
	lea r14, [rip + emotes_data_2c470c]
	lea r15, [rip + emotes_data_2c4718]
	movsx r9d, word ptr [rax + 8*r8 + 4]
	sete cl
	vcvtsi2ss xmm0, xmm15, r9d
	movsx r9d, word ptr [rax + 8*r8 + 6]
	movsx rax, word ptr [rax + 8*r8]
	mov r8d, r8d
	sub r9d, esi
	and esi, 3
	vbroadcastss ymm0, xmm0
	vaddps ymm1, ymm0, ymmword ptr [rip + emotes_block_245300]
	vaddps ymm0, ymm0, ymmword ptr [rip + emotes_block_244e60]
	shl esi, 6
	vaddps ymm8, ymm0, ymm2
	vcvtsi2ss xmm0, xmm15, r9d
	vaddss xmm0, xmm0, dword ptr [rip + int_24022c]
	vaddps ymm9, ymm1, ymm2
	vxorps xmm1, xmm1, xmm1
	lea r9, [rip + emotes_data_243538]
	vbroadcastss ymm2, dword ptr [r9 + 4*rcx]
	lea rcx, [rip + emotes_data_2c4780]
	lea r9, [rip + jpt_203388]
	add rcx, rsi
	xor esi, esi
	vmovaps ymmword ptr [rsp + 640], ymm2
	vaddss xmm0, xmm0, xmm1
	vmulss xmm1, xmm0, xmm0
	vbroadcastss ymm15, xmm0
	vmovaps ymmword ptr [rsp + 512], ymm15
	vbroadcastss ymm1, xmm1
	vmovaps ymmword ptr [rsp + 672], ymm1
	vmulss xmm1, xmm0, dword ptr [rip + emotes_int_240548]
	vaddss xmm0, xmm0, dword ptr [rip + emotes_int_2409e0]
	vmulss xmm0, xmm0, dword ptr [rip + int_2408c4]
	vbroadcastss ymm1, xmm1
	vmovaps ymmword ptr [rsp + 544], ymm1
	vmulss xmm0, xmm0, xmm0
	vbroadcastss ymm0, xmm0
	vmovaps ymmword ptr [rsp + 576], ymm0
.L20334c:
	cmp rsi, rax
	jge .L20458c
	vmovaps ymm2, ymmword ptr [rsp + 672]
	vmovaps ymm0, ymm8
	vmovaps ymm1, ymm9
	vfmadd213ps ymm1, ymm9, ymm2
	vfmadd213ps ymm0, ymm8, ymm2
	vsqrtps ymm14, ymm1
	vsqrtps ymm2, ymm0
	cmp edi, 5
	ja .L203c6d
	movsxd r12, dword ptr [r9 + 4*r8]
	add r12, r9
	jmp r12
	vbroadcastss ymm6, dword ptr [rip + int_240984]
	vbroadcastss ymm3, dword ptr [rip + emotes_int_2409e4]
	vmovaps ymm4, ymmword ptr [rsp + 544]
	vmovaps ymmword ptr [rsp + 96], ymm9
	vmovaps ymmword ptr [rsp + 384], ymm8
	vmovaps ymmword ptr [rsp + 64], ymm2
	vandps ymm1, ymm8, ymm6
	vmovaps ymm0, ymm3
	vandps ymm5, ymm9, ymm6
	vfmadd213ps ymm0, ymm5, ymm4
	vfmadd213ps ymm3, ymm1, ymm4
	vbroadcastss ymm4, dword ptr [rip + emotes_int_23fc80]
	vmovaps ymmword ptr [rsp + 352], ymm1
	vbroadcastss ymm1, dword ptr [rip + emotes_int_23fc84]
	vaddps ymm7, ymm3, ymm4
	vmovaps ymm3, ymmword ptr [rsp + 640]
	vaddps ymm0, ymm0, ymm4
	vxorps xmm4, xmm4, xmm4
	vaddps ymm7, ymm7, ymm1
	vcmpunordps ymm11, ymm7, ymm7
	vsubps ymm9, ymm14, ymm3
	vsubps ymm8, ymm2, ymm3
	vaddps ymm3, ymm0, ymm1
	vaddps ymm9, ymm9, ymm1
	vaddps ymm10, ymm8, ymm1
	vcmpunordps ymm8, ymm3, ymm3
	vmaxps ymm12, ymm9, ymm3
	vmaxps ymm0, ymm10, ymm7
	vblendvps ymm12, ymm12, ymm9, ymm8
	vmaxps ymm9, ymm9, ymm4
	vblendvps ymm0, ymm0, ymm10, ymm11
	vmaxps ymm10, ymm10, ymm4
	vmulps ymm9, ymm9, ymm9
	vminps ymm13, ymm0, ymm4
	vmaxps ymm0, ymm3, ymm4
	vmulps ymm10, ymm10, ymm10
	vminps ymm12, ymm12, ymm4
	vmovaps ymmword ptr [rsp + 32], ymm0
	vfmadd231ps ymm9, ymm0, ymm0
	vbroadcastss ymm0, dword ptr [rip + emotes_int_2400b4]
	vsqrtps ymm9, ymm9
	vaddps ymm9, ymm12, ymm9
	vmaxps ymm12, ymm7, ymm4
	vfmadd231ps ymm10, ymm12, ymm12
	vsqrtps ymm10, ymm10
	vaddps ymm10, ymm13, ymm10
	vsubps ymm13, ymm0, ymm2
	vbroadcastss ymm2, dword ptr [rip + int_24024c]
	vaddps ymm13, ymm13, ymm1
	vmaxps ymm7, ymm13, ymm7
	vblendvps ymm7, ymm7, ymm13, ymm11
	vsubps ymm11, ymm0, ymm14
	vmovaps ymm0, ymmword ptr [rsp + 32]
	vminps ymm7, ymm7, ymm4
	vaddps ymm11, ymm11, ymm1
	vbroadcastss ymm1, dword ptr [rip + emotes_int_240130]
	vmaxps ymm3, ymm11, ymm3
	vblendvps ymm3, ymm3, ymm11, ymm8
	vmaxps ymm8, ymm13, ymm4
	vmaxps ymm11, ymm11, ymm4
	vmulps ymm8, ymm8, ymm8
	vmulps ymm11, ymm11, ymm11
	vminps ymm3, ymm3, ymm4
	vfmadd231ps ymm8, ymm12, ymm12
	vfmadd231ps ymm11, ymm0, ymm0
	vaddps ymm0, ymm9, ymm1
	vaddps ymm9, ymm10, ymm1
	vsqrtps ymm10, ymm11
	vsqrtps ymm8, ymm8
	vaddps ymm3, ymm10, ymm3
	vaddps ymm7, ymm8, ymm7
	vaddps ymm8, ymm3, ymm1
	vaddps ymm3, ymm7, ymm1
	vmaxps ymm7, ymm3, ymm9
	vcmpunordps ymm9, ymm9, ymm9
	vblendvps ymm1, ymm7, ymm3, ymm9
	vmaxps ymm7, ymm8, ymm0
	vcmpunordps ymm0, ymm0, ymm0
	vbroadcastss ymm3, dword ptr [rip + int_23fd10]
	vblendvps ymm8, ymm7, ymm8, ymm0
	vbroadcastss ymm7, dword ptr [rip + int_240138]
	vmovaps ymmword ptr [rsp + 32], ymm1
	vsubps ymm0, ymm7, ymm8
	vsubps ymm7, ymm7, ymm1
	vmaxps ymm7, ymm7, ymm4
	vmaxps ymm0, ymm0, ymm4
	vminps ymm10, ymm0, ymm3
	vandps ymm0, ymm1, ymm6
	vminps ymm13, ymm7, ymm3
	vandps ymm7, ymm8, ymm6
	vsubps ymm7, ymm2, ymm7
	vsubps ymm0, ymm2, ymm0
	vmaxps ymm0, ymm0, ymm4
	vmaxps ymm7, ymm7, ymm4
	vminps ymm12, ymm7, ymm3
	vminps ymm11, ymm0, ymm3
	cmp edi, 2
	jne .L2036bb
	vbroadcastss ymm1, dword ptr [rip + int_240a74]
	vmovaps ymm14, ymmword ptr [rsp + 352]
	xor r12d, r12d
	vmovaps ymmword ptr [rsp + 416], ymm13
	vmovaps ymmword ptr [rsp + 448], ymm11
	vmovaps ymmword ptr [rsp + 480], ymm10
	vmovaps ymmword ptr [rsp + 64], ymm12
	vmovaps ymm2, ymm1
.L2035bd:
	cmp r12, 6
	je .L203887
	mov r13, r12
	vbroadcastss ymm10, dword ptr [r10 + 8*r12]
	vxorps xmm4, xmm4, xmm4
	vbroadcastss ymm3, dword ptr [rip + int_23ff98]
	imul r13, r12
	vcvtsi2ss xmm0, xmm15, r13
	vdivss xmm0, xmm0, dword ptr [rip + int_23ffd8]
	vmovaps ymm7, ymm10
	vaddss xmm9, xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm0, dword ptr [rip + int_24007c]
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x79,0x99,0x0d,0xc9,0xcf,0x03,0x00
.else
	.byte 0xc4,0x62,0x79,0x99,0x0d,0xce,0xcf,0x03,0x00
.endif
	vbroadcastss ymm0, dword ptr [r10 + 8*r12 + 4]
	inc r12
	vaddss xmm12, xmm9, dword ptr [rip + emotes_int_2403c0]
	vaddss xmm9, xmm9, dword ptr [rip + int_23ff98]
	vmulps ymm11, ymm15, ymm0
	vmovaps ymm13, ymm0
	vfmadd213ps ymm7, ymm5, ymm11
	vfmadd231ps ymm11, ymm14, ymm10
	vmulps ymm10, ymm15, ymm10
	vfmsub213ps ymm13, ymm14, ymm10
	vfmsub213ps ymm0, ymm5, ymm10
	vbroadcastss ymm12, xmm12
	vbroadcastss ymm9, xmm9
	vsubps ymm11, ymm11, ymm12
	vsubps ymm7, ymm7, ymm12
	vandps ymm11, ymm11, ymm6
	vandps ymm7, ymm7, ymm6
	vsubps ymm11, ymm11, ymm9
	vsubps ymm7, ymm7, ymm9
	vmaxps ymm11, ymm11, ymm4
	vmaxps ymm7, ymm7, ymm4
	vmulps ymm11, ymm11, ymm11
	vmulps ymm7, ymm7, ymm7
	vfmadd231ps ymm11, ymm13, ymm13
	vfmadd231ps ymm7, ymm0, ymm0
	vsqrtps ymm11, ymm11
	vsqrtps ymm0, ymm7
	vaddps ymm11, ymm11, ymm3
	vaddps ymm0, ymm0, ymm3
	vminps ymm13, ymm11, ymm1
	vcmpunordps ymm1, ymm1, ymm1
	vminps ymm7, ymm0, ymm2
	vcmpunordps ymm2, ymm2, ymm2
	vblendvps ymm1, ymm13, ymm11, ymm1
	vblendvps ymm2, ymm7, ymm0, ymm2
	jmp .L2035bd
.L2036bb:
	vmovaps ymmword ptr [rsp + 416], ymm5
	vbroadcastss ymm1, dword ptr [rip + emotes_int_23fd04]
	vmovaps ymm5, ymmword ptr [rsp + 64]
	vmovaps ymm2, ymm3
	vmovaps ymmword ptr [rsp + 608], ymm6
	mov r12, r11
	xor r13d, r13d
	vmovaps ymm8, ymm2
	vaddps ymm0, ymm5, ymm1
	vaddps ymm3, ymm14, ymm1
	vbroadcastss ymm1, dword ptr [rip + emotes_int_2404d8]
	vdivps ymm0, ymm0, ymm1
	vdivps ymm3, ymm3, ymm1
	vbroadcastss ymm1, dword ptr [rip + int_240580]
	vmaxps ymm0, ymm0, ymm4
	vmaxps ymm3, ymm3, ymm4
	vminps ymm9, ymm0, ymm2
	vbroadcastss ymm0, dword ptr [rip + emotes_int_23fc88]
	vminps ymm15, ymm3, ymm2
	vaddps ymm3, ymm5, ymm0
	vaddps ymm2, ymm14, ymm0
	vmovaps ymm5, ymm15
	vdivps ymm0, ymm2, ymm1
	vdivps ymm1, ymm3, ymm1
	vmovaps ymmword ptr [rsp + 448], ymm3
	vbroadcastss ymm3, dword ptr [rip + int_240a28]
	vmovaps ymmword ptr [rsp + 480], ymm2
	vaddps ymm1, ymm8, ymm1
	vaddps ymm0, ymm8, ymm0
	vmaxps ymm0, ymm0, ymm4
	vmaxps ymm1, ymm1, ymm4
	vbroadcastss ymm4, dword ptr [rip + int_240400]
	vminps ymm14, ymm1, ymm8
	vminps ymm0, ymm0, ymm8
	vmovaps ymm1, ymm4
	vmovaps ymm2, ymm4
	vfmadd213ps ymm1, ymm15, ymm3
	vfmadd213ps ymm2, ymm9, ymm3
	vmulps ymm3, ymm10, ymm1
	vbroadcastss ymm10, dword ptr [rip + int_23feac]
	vmulps ymm2, ymm13, ymm2
	vmovaps ymm1, ymm9
	vmovaps ymm6, ymm3
	vmovaps ymm7, ymm10
	vfmadd213ps ymm7, ymm15, ymm10
	vfmadd213ps ymm10, ymm9, ymm10
	vmulps ymm9, ymm14, ymm14
	vmulps ymm13, ymm12, ymm7
	vmulps ymm11, ymm10, ymm11
	vmulps ymm7, ymm0, ymm0
	vbroadcastss ymm12, dword ptr [rip + int_240a60]
	vsubps ymm0, ymm8, ymm11
	vsubps ymm10, ymm8, ymm13
	vmovaps ymm4, ymm0
	vmovaps ymm8, ymm10
	vfmadd213ps ymm8, ymm3, ymm13
	vfmadd213ps ymm4, ymm2, ymm11
	vmaxps ymm15, ymm8, ymm12
	vmaxps ymm12, ymm4, ymm12
	vmovaps ymmword ptr [rsp + 32], ymm8
	vmovaps ymmword ptr [rsp + 64], ymm4
.L2037fe:
	cmp r13, 12
	je .L203a26
	vbroadcastss ymm4, dword ptr [r13 + rbx]
	vmovss xmm3, dword ptr [r13 + r14]
	vbroadcastss ymm14, dword ptr [rip + emotes_int_23fd60]
	vmovaps ymm8, ymm1
	add r13, 4
	vsubss xmm3, xmm3, xmm4
	vbroadcastss ymm3, xmm3
	vfmadd213ps ymm8, ymm3, ymm4
	vfmadd213ps ymm3, ymm5, ymm4
	vfmadd231ps ymm8, ymm9, ymm14
	vfmadd231ps ymm3, ymm7, ymm14
	vmulps ymm4, ymm8, ymm2
	vbroadcastss ymm8, dword ptr [rip + int_240660]
	vmulps ymm3, ymm6, ymm3
	vmulps ymm4, ymm0, ymm4
	vmulps ymm3, ymm10, ymm3
	vfmadd231ps ymm4, ymm11, ymm8
	vfmadd231ps ymm3, ymm13, ymm8
	vdivps ymm4, ymm4, ymm12
	vdivps ymm3, ymm3, ymm15
	vmovaps ymmword ptr [r12 + 32], ymm4
	vmovaps ymmword ptr [r12], ymm3
	add r12, 64
	jmp .L2037fe
.L203887:
	vbroadcastss ymm4, dword ptr [rip + int_240788]
	vmovaps ymm3, ymmword ptr [rsp + 32]
	vbroadcastss ymm10, dword ptr [rip + int_23fd10]
	vmovaps ymm9, ymmword ptr [rsp + 96]
	vxorps xmm12, xmm12, xmm12
	vbroadcastss ymm6, dword ptr [rip + int_240988]
	vbroadcastss ymm13, dword ptr [rip + int_2407dc]
	vbroadcastss ymm14, dword ptr [rip + int_23fd6c]
	vbroadcastss ymm11, dword ptr [rip + int_2407e0]
	vbroadcastss ymm7, dword ptr [rip + int_2405f8]
	vdivps ymm0, ymm8, ymm4
	vdivps ymm3, ymm3, ymm4
	vmovaps ymm4, ymmword ptr [rsp + 576]
	vmovaps ymm8, ymmword ptr [rsp + 384]
	vaddps ymm0, ymm10, ymm0
	vaddps ymm3, ymm10, ymm3
	vmaxps ymm5, ymm0, ymm12
	vmaxps ymm0, ymm3, ymm12
	vminps ymm3, ymm5, ymm10
	vmovaps ymm5, ymm9
	vminps ymm0, ymm0, ymm10
	vfmadd213ps ymm5, ymm9, ymm4
	vsqrtps ymm5, ymm5
	vdivps ymm5, ymm5, ymm6
	vaddps ymm5, ymm10, ymm5
	vmaxps ymm5, ymm5, ymm12
	vminps ymm5, ymm5, ymm10
	vmulps ymm6, ymm5, ymm5
	vfmadd213ps ymm5, ymm14, ymm13
	vmulps ymm5, ymm6, ymm5
	vmulps ymm6, ymm11, ymm3
	vmulps ymm6, ymm3, ymm6
	vmulps ymm5, ymm5, ymm7
	vfmadd231ps ymm5, ymm3, ymm6
	vmovaps ymm3, ymm8
	vfmadd213ps ymm3, ymm8, ymm4
	vbroadcastss ymm4, dword ptr [rip + int_240988]
	vsqrtps ymm3, ymm3
	vdivps ymm3, ymm3, ymm4
	vbroadcastss ymm4, dword ptr [rip + int_23fc30]
	vaddps ymm3, ymm10, ymm3
	vmaxps ymm3, ymm3, ymm12
	vminps ymm3, ymm3, ymm10
	vmulps ymm6, ymm3, ymm3
	vfmadd213ps ymm3, ymm14, ymm13
	vbroadcastss ymm13, dword ptr [rip + int_240660]
	vmulps ymm3, ymm6, ymm3
	vmulps ymm6, ymm11, ymm0
	vmulps ymm3, ymm3, ymm7
	vmulps ymm6, ymm0, ymm6
	vbroadcastss ymm7, dword ptr [rip + int_240138]
	vfmadd231ps ymm3, ymm0, ymm6
	vmulps ymm0, ymm3, ymmword ptr [rsp + 416]
	vbroadcastss ymm6, dword ptr [rip + int_240778]
	vsubps ymm3, ymm4, ymm0
	vfmadd132ps ymm3, ymm0, ymmword ptr [rsp + 448]
	vmulps ymm0, ymm5, ymmword ptr [rsp + 480]
	vsubps ymm5, ymm4, ymm0
	vfmadd132ps ymm5, ymm0, ymmword ptr [rsp + 64]
	vsubps ymm0, ymm7, ymm2
	vmaxps ymm0, ymm0, ymm12
	vminps ymm0, ymm0, ymm10
	vmulps ymm0, ymm0, ymm6
	vmaxps ymm2, ymm0, ymm5
	vcmpunordps ymm5, ymm5, ymm5
	vblendvps ymm2, ymm2, ymm0, ymm5
	vsubps ymm0, ymm7, ymm1
	vmaxps ymm0, ymm0, ymm12
	vminps ymm0, ymm0, ymm10
	vmulps ymm0, ymm0, ymm6
	vmaxps ymm1, ymm0, ymm3
	vcmpunordps ymm3, ymm3, ymm3
	vblendvps ymm1, ymm1, ymm0, ymm3
	jmp .L203cfa
.L203a26:
	vbroadcastss ymm8, dword ptr [rip + int_240a74]
	vmovaps ymm15, ymmword ptr [rsp + 512]
	vmovss xmm13, dword ptr [rip + int_23fc18]
	vmovaps ymm14, ymmword ptr [rsp + 352]
	vmovaps ymm5, ymmword ptr [rsp + 416]
	vmovaps ymm6, ymmword ptr [rsp + 608]
	xor r12d, r12d
	vxorps xmm12, xmm12, xmm12
	vmovaps ymm3, ymm8
.L203a67:
	cmp r12, 6
	je .L203b5a
	mov r13, r12
	vbroadcastss ymm7, dword ptr [r10 + 8*r12]
	vbroadcastss ymm4, dword ptr [rip + int_23fc18]
	imul r13, r12
	vcvtsi2ss xmm0, xmm10, r13
	vdivss xmm0, xmm0, dword ptr [rip + int_23ffd8]
	vmovaps ymm1, ymm7
	vaddss xmm2, xmm0, dword ptr [rip + int_23fd10]
	vxorps xmm0, xmm0, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xcf,0xc5,0x03,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xd4,0xc5,0x03,0x00
.endif
	vbroadcastss ymm0, dword ptr [r10 + 8*r12 + 4]
	inc r12
	vaddss xmm10, xmm2, dword ptr [rip + emotes_int_2403c0]
	vmulps ymm9, ymm15, ymm0
	vmovaps ymm11, ymm0
	vfmadd213ps ymm1, ymm5, ymm9
	vfmadd231ps ymm9, ymm14, ymm7
	vmulps ymm7, ymm15, ymm7
	vaddss xmm2, xmm13, xmm2
	vfmsub213ps ymm11, ymm14, ymm7
	vfmsub213ps ymm0, ymm5, ymm7
	vbroadcastss ymm10, xmm10
	vbroadcastss ymm2, xmm2
	vsubps ymm9, ymm9, ymm10
	vsubps ymm1, ymm1, ymm10
	vandps ymm9, ymm9, ymm6
	vandps ymm1, ymm1, ymm6
	vsubps ymm9, ymm9, ymm2
	vsubps ymm1, ymm1, ymm2
	vcmpunordps ymm2, ymm3, ymm3
	vmaxps ymm9, ymm9, ymm12
	vmaxps ymm1, ymm1, ymm12
	vmulps ymm9, ymm9, ymm9
	vmulps ymm1, ymm1, ymm1
	vfmadd231ps ymm9, ymm11, ymm11
	vfmadd231ps ymm1, ymm0, ymm0
	vsqrtps ymm9, ymm9
	vsqrtps ymm0, ymm1
	vaddps ymm9, ymm9, ymm4
	vaddps ymm0, ymm0, ymm4
	vminps ymm1, ymm0, ymm3
	vminps ymm11, ymm9, ymm8
	vcmpunordps ymm8, ymm8, ymm8
	vblendvps ymm8, ymm11, ymm9, ymm8
	vblendvps ymm3, ymm1, ymm0, ymm2
	jmp .L203a67
.L203b5a:
	vbroadcastss ymm1, dword ptr [rip + int_24035c]
	vbroadcastss ymm2, dword ptr [rip + int_240710]
	vbroadcastss ymm10, dword ptr [rip + int_23fd10]
	vmovaps ymm9, ymmword ptr [rsp + 96]
	vbroadcastss ymm13, dword ptr [rip + int_240660]
	xor r12d, r12d
	vaddps ymm0, ymm1, ymmword ptr [rsp + 448]
	vaddps ymm1, ymm1, ymmword ptr [rsp + 480]
	vmulps ymm1, ymm1, ymm2
	vmulps ymm0, ymm0, ymm2
	vmaxps ymm2, ymm0, ymm12
	vmaxps ymm0, ymm1, ymm12
	vminps ymm0, ymm0, ymm10
	vminps ymm1, ymm2, ymm10
.L203bb5:
	cmp r12, 192
	je .L203bfe
	vmovaps ymm2, ymmword ptr [rsp + r12 + 128]
	vmovaps ymm4, ymmword ptr [rsp + r12 + 160]
	vsubps ymm5, ymm13, ymm2
	vsubps ymm6, ymm13, ymm4
	vfmadd213ps ymm6, ymm1, ymm4
	vfmadd213ps ymm5, ymm0, ymm2
	vmovaps ymmword ptr [rsp + r12 + 128], ymm5
	vmovaps ymmword ptr [rsp + r12 + 160], ymm6
	add r12, 64
	jmp .L203bb5
.L203bfe:
	vbroadcastss ymm1, dword ptr [rip + int_240138]
	vbroadcastss ymm2, dword ptr [rip + int_240810]
	vsubps ymm0, ymm1, ymm3
	vmovaps ymm3, ymmword ptr [rsp + 32]
	vsubps ymm1, ymm1, ymm8
	vmovaps ymm8, ymmword ptr [rsp + 384]
	vmaxps ymm0, ymm0, ymm12
	vmaxps ymm1, ymm1, ymm12
	vminps ymm0, ymm0, ymm10
	vminps ymm1, ymm1, ymm10
	vmulps ymm0, ymm0, ymm2
	vmulps ymm1, ymm1, ymm2
	vmaxps ymm2, ymm0, ymm3
	vcmpunordps ymm3, ymm3, ymm3
	vblendvps ymm2, ymm2, ymm0, ymm3
	vmovaps ymm3, ymmword ptr [rsp + 64]
	vmaxps ymm0, ymm1, ymm3
	vcmpunordps ymm3, ymm3, ymm3
	vblendvps ymm1, ymm0, ymm1, ymm3
	jmp .L20446f
.L203c6d:
	vbroadcastss ymm3, dword ptr [rip + emotes_int_23fd08]
	vbroadcastss ymm4, dword ptr [rip + emotes_int_2400b8]
	vbroadcastss ymm5, dword ptr [rip + int_240360]
	vaddps ymm0, ymm14, ymm3
	vaddps ymm3, ymm2, ymm3
	vmulps ymm3, ymm3, ymm4
	vmulps ymm0, ymm0, ymm4
	vbroadcastss ymm4, dword ptr [rip + emotes_int_240760]
	vaddps ymm0, ymm10, ymm0
	vaddps ymm3, ymm10, ymm3
	vmaxps ymm3, ymm3, ymm12
	vmaxps ymm0, ymm0, ymm12
	vminps ymm0, ymm0, ymm10
	vminps ymm3, ymm3, ymm10
	vsubps ymm1, ymm4, ymm14
	vsubps ymm2, ymm4, ymm2
	vmaxps ymm1, ymm1, ymm12
	vmaxps ymm2, ymm2, ymm12
	vminps ymm4, ymm1, ymm10
	vmulps ymm1, ymm3, ymm5
	vmulps ymm5, ymm0, ymm5
	vminps ymm2, ymm2, ymm10
	vmulps ymm5, ymm0, ymm5
	vmulps ymm1, ymm3, ymm1
	vmulps ymm1, ymm3, ymm1
	vmulps ymm0, ymm0, ymm5
	vmaxps ymm1, ymm1, ymm2
	vmaxps ymm2, ymm0, ymm4
.L203cfa:
	vmovaps ymmword ptr [rsp + 288], ymm13
	vmovaps ymmword ptr [rsp + 256], ymm13
	vmovaps ymmword ptr [rsp + 224], ymm13
	vmovaps ymmword ptr [rsp + 192], ymm13
	vmovaps ymmword ptr [rsp + 160], ymm13
	vmovaps ymmword ptr [rsp + 128], ymm13
	jmp .L20446f
	vmovaps ymmword ptr [rsp + 352], ymm14
	vbroadcastss ymm14, dword ptr [rip + int_240984]
	vbroadcastss ymm6, dword ptr [rip + int_240a74]
	vmovaps ymmword ptr [rsp + 384], ymm8
	xor r12d, r12d
	vmovaps ymmword ptr [rsp + 96], ymm9
	vandps ymm3, ymm9, ymm14
	vandps ymm8, ymm8, ymm14
	vmovaps ymm5, ymm6
.L203d70:
	cmp r12, 6
	je .L203e70
	mov r13, r12
	vbroadcastss ymm9, dword ptr [r10 + 8*r12]
	vxorps xmm13, xmm13, xmm13
	vbroadcastss ymm1, dword ptr [rip + int_23ff98]
	imul r13, r12
	vcvtsi2ss xmm0, xmm15, r13
	vdivss xmm0, xmm0, dword ptr [rip + int_23ffd8]
	vmovaps ymm7, ymm9
	vaddss xmm4, xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm0, dword ptr [rip + int_24007c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x25,0x15,0xc8,0x03,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x25,0x1a,0xc8,0x03,0x00
.endif
	vbroadcastss ymm0, dword ptr [r10 + 8*r12 + 4]
	inc r12
	vaddss xmm11, xmm4, dword ptr [rip + emotes_int_2403c0]
	vaddss xmm4, xmm4, dword ptr [rip + int_23ff98]
	vmulps ymm10, ymm15, ymm0
	vmovaps ymm12, ymm0
	vfmadd213ps ymm7, ymm3, ymm10
	vfmadd231ps ymm10, ymm8, ymm9
	vmulps ymm9, ymm15, ymm9
	vfmsub213ps ymm12, ymm8, ymm9
	vfmsub213ps ymm0, ymm3, ymm9
	vbroadcastss ymm11, xmm11
	vbroadcastss ymm4, xmm4
	vsubps ymm10, ymm10, ymm11
	vsubps ymm7, ymm7, ymm11
	vandps ymm10, ymm10, ymm14
	vandps ymm7, ymm14, ymm7
	vsubps ymm10, ymm10, ymm4
	vsubps ymm4, ymm7, ymm4
	vmaxps ymm10, ymm10, ymm13
	vmaxps ymm4, ymm4, ymm13
	vmulps ymm10, ymm10, ymm10
	vmulps ymm4, ymm4, ymm4
	vfmadd231ps ymm10, ymm12, ymm12
	vfmadd231ps ymm4, ymm0, ymm0
	vsqrtps ymm10, ymm10
	vsqrtps ymm0, ymm4
	vaddps ymm10, ymm10, ymm1
	vaddps ymm0, ymm0, ymm1
	vminps ymm12, ymm10, ymm6
	vcmpunordps ymm6, ymm6, ymm6
	vminps ymm4, ymm0, ymm5
	vcmpunordps ymm5, ymm5, ymm5
	vblendvps ymm6, ymm12, ymm10, ymm6
	vblendvps ymm5, ymm4, ymm0, ymm5
	jmp .L203d70
.L203e70:
	vmovaps ymm0, ymmword ptr [rsp + 544]
	vbroadcastss ymm4, dword ptr [rip + emotes_int_2409e4]
	vbroadcastss ymm1, dword ptr [rip + emotes_int_240970]
	vmovaps ymm13, ymmword ptr [rsp + 352]
	vxorps xmm14, xmm14, xmm14
	vmovaps ymmword ptr [rsp + 64], ymm2
	vfmadd213ps ymm3, ymm4, ymm0
	vfmadd213ps ymm8, ymm4, ymm0
	vbroadcastss ymm4, dword ptr [rip + emotes_int_23fc80]
	vaddps ymm0, ymm8, ymm4
	vaddps ymm3, ymm3, ymm4
	vaddps ymm4, ymm2, ymm1
	vaddps ymm8, ymm13, ymm1
	vbroadcastss ymm1, dword ptr [rip + emotes_int_23fc84]
	vaddps ymm3, ymm3, ymm1
	vaddps ymm9, ymm8, ymm1
	vaddps ymm7, ymm0, ymm1
	vaddps ymm4, ymm4, ymm1
	vmaxps ymm11, ymm9, ymm3
	vcmpunordps ymm8, ymm3, ymm3
	vmaxps ymm0, ymm4, ymm7
	vcmpunordps ymm10, ymm7, ymm7
	vblendvps ymm11, ymm11, ymm9, ymm8
	vmaxps ymm9, ymm9, ymm14
	vblendvps ymm0, ymm0, ymm4, ymm10
	vmaxps ymm4, ymm4, ymm14
	vmulps ymm9, ymm9, ymm9
	vminps ymm12, ymm0, ymm14
	vmaxps ymm0, ymm3, ymm14
	vmulps ymm4, ymm4, ymm4
	vminps ymm11, ymm11, ymm14
	vmovaps ymmword ptr [rsp + 32], ymm0
	vfmadd231ps ymm9, ymm0, ymm0
	vbroadcastss ymm0, dword ptr [rip + emotes_int_2400b4]
	vsqrtps ymm9, ymm9
	vaddps ymm9, ymm11, ymm9
	vmaxps ymm11, ymm7, ymm14
	vfmadd231ps ymm4, ymm11, ymm11
	vsqrtps ymm4, ymm4
	vaddps ymm4, ymm12, ymm4
	vsubps ymm12, ymm0, ymm2
	vbroadcastss ymm2, dword ptr [rip + emotes_int_240024]
	vaddps ymm12, ymm12, ymm1
	vmaxps ymm7, ymm12, ymm7
	vblendvps ymm7, ymm7, ymm12, ymm10
	vsubps ymm10, ymm0, ymm13
	vmovaps ymm0, ymmword ptr [rsp + 32]
	vaddps ymm10, ymm10, ymm1
	vbroadcastss ymm1, dword ptr [rip + emotes_int_240130]
	vmaxps ymm3, ymm10, ymm3
	vblendvps ymm3, ymm3, ymm10, ymm8
	vmaxps ymm8, ymm12, ymm14
	vxorps xmm12, xmm12, xmm12
	vmaxps ymm10, ymm10, ymm12
	vmulps ymm8, ymm8, ymm8
	vminps ymm3, ymm3, ymm12
	vminps ymm7, ymm7, ymm12
	vmulps ymm10, ymm10, ymm10
	vfmadd231ps ymm8, ymm11, ymm11
	vaddps ymm4, ymm4, ymm1
	vfmadd231ps ymm10, ymm0, ymm0
	vaddps ymm0, ymm9, ymm1
	vsqrtps ymm8, ymm8
	vsqrtps ymm9, ymm10
	vbroadcastss ymm10, dword ptr [rip + int_23fd10]
	vaddps ymm7, ymm8, ymm7
	vaddps ymm3, ymm9, ymm3
	vbroadcastss ymm9, dword ptr [rip + int_23fc14]
	vaddps ymm8, ymm3, ymm1
	vaddps ymm3, ymm7, ymm1
	vbroadcastss ymm1, dword ptr [rip + int_2407e0]
	vmaxps ymm7, ymm3, ymm4
	vcmpunordps ymm4, ymm4, ymm4
	vblendvps ymm3, ymm7, ymm3, ymm4
	vmaxps ymm4, ymm8, ymm0
	vcmpunordps ymm0, ymm0, ymm0
	vblendvps ymm8, ymm4, ymm8, ymm0
	vdivps ymm4, ymm3, ymm9
	vdivps ymm0, ymm8, ymm9
	vsubps ymm4, ymm10, ymm4
	vsubps ymm0, ymm10, ymm0
	vmaxps ymm7, ymm0, ymm12
	vmaxps ymm0, ymm4, ymm12
	vdivps ymm4, ymm3, ymm2
	vminps ymm14, ymm7, ymm10
	vminps ymm0, ymm0, ymm10
	vaddps ymm4, ymm10, ymm4
	vmaxps ymm4, ymm4, ymm12
	vminps ymm7, ymm4, ymm10
	vmulps ymm4, ymm7, ymm1
	vmulps ymm4, ymm7, ymm4
	vmulps ymm11, ymm7, ymm4
	vbroadcastss ymm7, dword ptr [rip + int_23fd98]
	vmulps ymm4, ymm0, ymm7
	vfmadd231ps ymm11, ymm0, ymm4
	vdivps ymm0, ymm8, ymm2
	vbroadcastss ymm2, dword ptr [rip + emotes_int_2409e8]
	vaddps ymm0, ymm10, ymm0
	vmaxps ymm0, ymm0, ymm12
	vminps ymm0, ymm0, ymm10
	vmulps ymm4, ymm0, ymm1
	vsubps ymm1, ymm2, ymm13
	vsubps ymm2, ymm2, ymmword ptr [rsp + 64]
	vbroadcastss ymm13, dword ptr [rip + emotes_int_2404d4]
	vmulps ymm4, ymm0, ymm4
	vmulps ymm0, ymm0, ymm4
	vmulps ymm4, ymm14, ymm7
	vfmadd231ps ymm0, ymm14, ymm4
	vbroadcastss ymm14, dword ptr [rip + int_240138]
	vsubps ymm4, ymm14, ymm8
	vsubps ymm3, ymm14, ymm3
	vmaxps ymm4, ymm4, ymm12
	vmaxps ymm3, ymm3, ymm12
	vminps ymm8, ymm4, ymm10
	vbroadcastss ymm4, dword ptr [rip + emotes_int_23fd5c]
	vminps ymm3, ymm3, ymm10
	vdivps ymm1, ymm1, ymm4
	vdivps ymm2, ymm2, ymm4
	vmulps ymm4, ymm8, ymm13
	vmaxps ymm1, ymm1, ymm12
	vmaxps ymm2, ymm2, ymm12
	vminps ymm1, ymm1, ymm10
	vminps ymm2, ymm2, ymm10
	vfmadd213ps ymm4, ymm1, ymm10
	vmulps ymm1, ymm13, ymm3
	vbroadcastss ymm13, dword ptr [rip + int_240660]
	vfmadd213ps ymm1, ymm2, ymm10
	vdivps ymm2, ymm6, ymm9
	vmulps ymm1, ymm13, ymm1
	vmulps ymm4, ymm13, ymm4
	vmovaps ymmword ptr [rsp + 256], ymm4
	vmovaps ymmword ptr [rsp + 288], ymm1
	vmovaps ymmword ptr [rsp + 192], ymm4
	vmovaps ymmword ptr [rsp + 224], ymm1
	vmovaps ymmword ptr [rsp + 128], ymm4
	vdivps ymm4, ymm5, ymm9
	vmovaps ymmword ptr [rsp + 160], ymm1
	vsubps ymm1, ymm10, ymm0
	vmovaps ymm9, ymmword ptr [rsp + 96]
	vsubps ymm2, ymm10, ymm2
	vmaxps ymm2, ymm2, ymm12
	vminps ymm2, ymm2, ymm10
	vsubps ymm4, ymm10, ymm4
	vmaxps ymm4, ymm4, ymm12
	vminps ymm4, ymm4, ymm10
	vmulps ymm1, ymm1, ymm4
	vmulps ymm1, ymm4, ymm1
	vsubps ymm4, ymm10, ymm11
	vmulps ymm4, ymm4, ymm2
	vfmadd213ps ymm1, ymm14, ymm0
	vsubps ymm0, ymm14, ymm6
	vmulps ymm2, ymm2, ymm4
	vmaxps ymm0, ymm0, ymm12
	vbroadcastss ymm4, dword ptr [rip + int_240470]
	vminps ymm0, ymm0, ymm10
	vfmadd213ps ymm2, ymm14, ymm11
	vmaxps ymm0, ymm2, ymm0
	vsubps ymm2, ymm14, ymm5
	vmaxps ymm2, ymm2, ymm12
	vminps ymm2, ymm2, ymm10
	vmaxps ymm1, ymm1, ymm2
	vsubps ymm2, ymm10, ymm8
	vmulps ymm2, ymm2, ymm1
	vsubps ymm1, ymm10, ymm3
	vfmadd231ps ymm2, ymm4, ymm8
	vmovaps ymm8, ymmword ptr [rsp + 384]
	vmulps ymm1, ymm1, ymm0
	vfmadd231ps ymm1, ymm4, ymm3
	jmp .L20446f
	vbroadcastss ymm1, dword ptr [rip + emotes_int_24075c]
	vbroadcastss ymm5, dword ptr [rip + int_240138]
	vmovaps ymm7, ymm2
	vmovaps ymm2, ymm14
	vmovaps ymm14, ymm8
	vmovaps ymmword ptr [rsp + 96], ymm9
	vbroadcastss ymm9, dword ptr [rip + int_23fd6c]
	mov r12, r11
	xor r13d, r13d
	vaddps ymm3, ymm7, ymm1
	vaddps ymm0, ymm2, ymm1
	vbroadcastss ymm1, dword ptr [rip + int_24024c]
	vsubps ymm4, ymm5, ymm3
	vsubps ymm5, ymm5, ymm0
	vmaxps ymm5, ymm5, ymm12
	vmaxps ymm4, ymm4, ymm12
	vminps ymm6, ymm5, ymm10
	vbroadcastss ymm5, dword ptr [rip + int_240984]
	vminps ymm4, ymm4, ymm10
	vandps ymm3, ymm3, ymm5
	vandps ymm0, ymm0, ymm5
	vsubps ymm0, ymm1, ymm0
	vsubps ymm3, ymm1, ymm3
	vbroadcastss ymm1, dword ptr [rip + int_23ff88]
	vmaxps ymm3, ymm3, ymm12
	vmaxps ymm0, ymm0, ymm12
	vminps ymm3, ymm3, ymm10
	vminps ymm0, ymm0, ymm10
	vmulps ymm5, ymm0, ymm1
	vbroadcastss ymm0, dword ptr [rip + int_23fd24]
	vmulps ymm3, ymm3, ymm1
	vbroadcastss ymm1, dword ptr [rip + int_240228]
	vmulps ymm6, ymm6, ymm0
	vmulps ymm8, ymm4, ymm0
	vdivps ymm0, ymm7, ymm1
	vdivps ymm1, ymm2, ymm1
	vbroadcastss ymm7, dword ptr [rip + int_2407dc]
	vaddps ymm1, ymm10, ymm1
	vaddps ymm0, ymm10, ymm0
	vmaxps ymm0, ymm0, ymm12
	vmaxps ymm1, ymm1, ymm12
	vbroadcastss ymm12, dword ptr [rip + int_240a60]
	vminps ymm1, ymm1, ymm10
	vminps ymm0, ymm0, ymm10
	vmulps ymm2, ymm0, ymm0
	vfmadd213ps ymm0, ymm9, ymm7
	vmulps ymm4, ymm1, ymm1
	vfmadd213ps ymm1, ymm9, ymm7
	vsubps ymm9, ymm10, ymm5
	vsubps ymm10, ymm10, ymm3
	vmulps ymm0, ymm2, ymm0
	vmovaps ymm2, ymm9
	vmulps ymm7, ymm4, ymm1
	vmovaps ymm1, ymm10
	vfmadd213ps ymm2, ymm6, ymm5
	vfmadd213ps ymm1, ymm8, ymm3
	vmaxps ymm11, ymm2, ymm12
	vmaxps ymm12, ymm1, ymm12
.L204321:
	cmp r13, 12
	je .L20438b
	vbroadcastss ymm15, dword ptr [rip + int_23fe10]
	vbroadcastss ymm4, dword ptr [r13 + r15]
	add r13, 4
	vmovaps ymm13, ymm15
	vfmadd213ps ymm13, ymm7, ymm4
	vfmadd231ps ymm4, ymm0, ymm15
	vbroadcastss ymm15, dword ptr [rip + int_240660]
	vmulps ymm4, ymm8, ymm4
	vmulps ymm13, ymm13, ymm6
	vmulps ymm13, ymm9, ymm13
	vmulps ymm4, ymm10, ymm4
	vfmadd231ps ymm4, ymm3, ymm15
	vfmadd231ps ymm13, ymm5, ymm15
	vdivps ymm4, ymm4, ymm12
	vdivps ymm13, ymm13, ymm11
	vmovaps ymmword ptr [r12 + 32], ymm4
	vmovaps ymmword ptr [r12], ymm13
	add r12, 64
	jmp .L204321
.L20438b:
	vmovaps ymm9, ymmword ptr [rsp + 96]
	vmovaps ymm15, ymmword ptr [rsp + 512]
	vbroadcastss ymm10, dword ptr [rip + int_23fd10]
	vbroadcastss ymm13, dword ptr [rip + int_240660]
	vmovaps ymm8, ymm14
	vxorps xmm12, xmm12, xmm12
	jmp .L20446f
	vbroadcastss ymm0, dword ptr [rip + int_24035c]
	vbroadcastss ymm1, dword ptr [rip + int_2406c4]
	vbroadcastss ymm4, dword ptr [rip + int_2407dc]
	vbroadcastss ymm5, dword ptr [rip + int_23fd6c]
	vmovaps ymmword ptr [rsp + 288], ymm12
	vmovaps ymmword ptr [rsp + 256], ymm12
	vmovaps ymmword ptr [rsp + 224], ymm12
	vmovaps ymmword ptr [rsp + 192], ymm12
	vmovaps ymmword ptr [rsp + 160], ymm12
	vmovaps ymmword ptr [rsp + 128], ymm12
	vfmadd213ps ymm14, ymm0, ymm1
	vfmadd213ps ymm2, ymm0, ymm1
	vbroadcastss ymm1, dword ptr [rip + emotes_int_2404d0]
	vdivps ymm0, ymm2, ymm1
	vdivps ymm1, ymm14, ymm1
	vmaxps ymm1, ymm1, ymm12
	vmaxps ymm0, ymm0, ymm12
	vminps ymm0, ymm0, ymm10
	vminps ymm1, ymm1, ymm10
	vmulps ymm2, ymm1, ymm1
	vfmadd213ps ymm1, ymm5, ymm4
	vmulps ymm3, ymm0, ymm0
	vfmadd213ps ymm0, ymm5, ymm4
	vbroadcastss ymm4, dword ptr [rip + int_240360]
	vmulps ymm1, ymm2, ymm1
	vmulps ymm0, ymm3, ymm0
	vmulps ymm2, ymm1, ymm4
	vmulps ymm1, ymm0, ymm4
.L20446f:
	vbroadcastss ymm0, dword ptr [rip + int_240694]
	vmulps ymm3, ymm0, ymmword ptr [rcx + 32]
	vmulps ymm0, ymm0, ymmword ptr [rcx]
	vaddps ymm6, ymm3, ymmword ptr [rsp + 224]
	vaddps ymm5, ymm3, ymmword ptr [rsp + 160]
	vaddps ymm7, ymm0, ymmword ptr [rsp + 192]
	vaddps ymm4, ymm0, ymmword ptr [rsp + 128]
	vfmadd213ps ymm1, ymm13, ymm3
	vfmadd213ps ymm2, ymm13, ymm0
	vmaxps ymm6, ymm6, ymm12
	vmaxps ymm5, ymm5, ymm12
	vmaxps ymm7, ymm7, ymm12
	vmaxps ymm4, ymm4, ymm12
	vminps ymm6, ymm6, ymm13
	vminps ymm5, ymm5, ymm13
	vminps ymm7, ymm7, ymm13
	vminps ymm4, ymm4, ymm13
	vcvttps2dq ymm6, ymm6
	vcvttps2dq ymm5, ymm5
	vcvttps2dq ymm7, ymm7
	vcvttps2dq ymm4, ymm4
	vmaxps ymm1, ymm1, ymm12
	vminps ymm1, ymm1, ymm13
	vcvttps2dq ymm1, ymm1
	vpslld ymm6, ymm6, 8
	vpor ymm5, ymm6, ymm5
	vpslld ymm6, ymm7, 8
	vaddps ymm7, ymm3, ymmword ptr [rsp + 288]
	vpor ymm4, ymm6, ymm4
	vaddps ymm6, ymm0, ymmword ptr [rsp + 256]
	vpslld ymm1, ymm1, 24
	vmaxps ymm0, ymm2, ymm12
	vminps ymm0, ymm0, ymm13
	vcvttps2dq ymm0, ymm0
	vpslld ymm0, ymm0, 24
	vmaxps ymm7, ymm7, ymm12
	vmaxps ymm6, ymm6, ymm12
	vminps ymm7, ymm7, ymm13
	vminps ymm6, ymm6, ymm13
	vcvttps2dq ymm7, ymm7
	vcvttps2dq ymm6, ymm6
	vpslld ymm6, ymm6, 16
	vpor ymm4, ymm4, ymm6
	vpslld ymm6, ymm7, 16
	vpor ymm5, ymm5, ymm6
	vpor ymm0, ymm4, ymm0
	vpor ymm1, ymm5, ymm1
	vmovdqu ymmword ptr [rdx + 4*rsi], ymm0
	vmovdqu ymmword ptr [rdx + 4*rsi + 32], ymm1
	vbroadcastss ymm1, dword ptr [rip + int_240040]
	add rsi, 16
	vaddps ymm9, ymm9, ymm1
	vaddps ymm8, ymm8, ymm1
	jmp .L20334c
.L20458c:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size rasterize_wheel_texture, . - rasterize_wheel_texture
.endif

// Returns the checked pixel data of one texture entry.
.ifndef FROM_C_get_wheel_texture_data
	.section .text.get_wheel_texture_data,"ax",@progbits
	.globl get_wheel_texture_data
	.type get_wheel_texture_data,@function
get_wheel_texture_data:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, esi
	shl rax, 7
	cmp dword ptr [rdi + rax + 124], 50176
	jne .L2045d7
	lea rax, [rdi + rax + 16]
	mov edx, 50176
	mov rbx, rdi
	mov r14d, dword ptr [rax + 104]
	mov esi, r14d
	call is_range_inside_emote_file
	test eax, eax
	je .L2045d7
	add rbx, r14
	jmp .L2045d9
.L2045d7:
	xor ebx, ebx
.L2045d9:
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_wheel_texture_data, . - get_wheel_texture_data
.endif

// Draws a label, splitting it into two lines if too wide.
.ifndef FROM_C_draw_wrapped_wheel_label
	.section .text.draw_wrapped_wheel_label,"ax",@progbits
	.globl draw_wrapped_wheel_label
	.type draw_wrapped_wheel_label,@function
draw_wrapped_wheel_label:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	mov r14, rcx
	mov r13, rdx
	mov r15, rsi
	push -1
	pop rbx
.L204649:
	cmp byte ptr [r13 + rbx + 1], 0
	lea rbx, [rbx + 1]
	jne .L204649
	movsx ecx, word ptr [r14 + 8]
	movsx r8d, word ptr [r14 + 4]
	lea r9, [rip + aFfffff]
	mov rsi, r15
	mov rdx, r13
	mov qword ptr [rbp - 72], rdi
	call draw_centered_wheel_text
	vmulsd xmm0, xmm0, qword ptr [rip + long_2433d0]
	movsx eax, word ptr [r14]
	vcvtsi2sd xmm1, xmm15, eax
	vucomisd xmm0, xmm1
	jbe .L2046d6
	lea rax, [r13 + rbx]
	xor r12d, r12d
	xor ecx, ecx
.L204695:
	lea rdx, [r13 + rcx]
	cmp rdx, rax
	jae .L2046d9
	cmp byte ptr [rdx], 32
	jne .L2046ce
	test r12, r12
	je .L2046cb
	cmp rcx, rbx
	mov rsi, rbx
	mov rdi, r12
	mov r8, rax
	cmovg rsi, rcx
	sub rdi, r13
	sub r8, r12
	cmp rdi, r8
	cmovg r8, rdi
	cmp rsi, r8
	jge .L2046ce
.L2046cb:
	mov r12, rdx
.L2046ce:
	inc rcx
	dec rbx
	jmp .L204695
.L2046d6:
	xor r12d, r12d
.L2046d9:
	xor r8d, r8d
	test r12, r12
	lea rsi, [r15 + 48]
	lea rdx, [rip + data_25812e]
	mov qword ptr [rbp - 48], r15
	setne r8b
	push 2
	pop r15
	mov rbx, qword ptr [rbp - 72]
	mov ecx, r15d
	mov qword ptr [rbp - 56], rsi
	mov rdi, rbx
	call set_flash_property
	test r12, r12
	je .L204811
	mov rax, r12
	mov ecx, 239
	lea rdi, [rbp - 320]
	mov rdx, r13
	sub rax, r13
	cmp rax, rcx
	cmovge rax, rcx
	lea rsi, [rbp + rax - 319]
	call copy_utf8_string
	movsx ecx, word ptr [r14 + 10]
	movsx r8d, word ptr [r14 + 6]
	mov rsi, qword ptr [rbp - 48]
	lea r13, [rip + aFfffff]
	mov rdi, rbx
	lea rdx, [rbp - 320]
	mov r9, r13
	call draw_centered_wheel_text
	movsx ecx, word ptr [r14 + 12]
	movsx r8d, word ptr [r14 + 6]
	mov rsi, qword ptr [rbp - 56]
	inc r12
	mov rdi, rbx
	mov r9, r13
	vmovsd qword ptr [rbp - 64], xmm0
	mov rdx, r12
	call draw_centered_wheel_text
	vmovsd xmm2, qword ptr [rbp - 64]
	movsx eax, word ptr [r14 + 2]
	vcvtsi2sd xmm1, xmm15, eax
	vmaxsd xmm0, xmm2, xmm0
	vdivsd xmm1, xmm1, xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	vucomisd xmm0, xmm1
	jbe .L20483d
	movsx eax, word ptr [r14 + 6]
	mov rsi, qword ptr [rbp - 48]
	movsx ecx, word ptr [r14 + 10]
	lea r13, [rip + aFfffff]
	lea rdx, [rbp - 320]
	mov rdi, rbx
	vmovsd qword ptr [rbp - 48], xmm1
	mov r9, r13
	vcvtsi2sd xmm0, xmm15, eax
	vmulsd xmm0, xmm1, xmm0
	vcvttsd2si r8d, xmm0
	call draw_centered_wheel_text
	movsx eax, word ptr [r14 + 6]
	movsx ecx, word ptr [r14 + 12]
	mov rsi, qword ptr [rbp - 56]
	mov rdi, rbx
	mov rdx, r12
	mov r9, r13
	vcvtsi2sd xmm0, xmm15, eax
	vmulsd xmm0, xmm0, qword ptr [rbp - 48]
	vcvttsd2si r8d, xmm0
	call draw_centered_wheel_text
	jmp .L20483d
.L204811:
	movsx ecx, word ptr [r14 + 8]
	movsx r8d, word ptr [r14 + 4]
	movsx r9d, word ptr [r14]
	mov rsi, qword ptr [rbp - 48]
	lea rax, [rip + aFfffff]
	mov rdi, rbx
	mov rdx, r13
	mov qword ptr [rsp], rax
	call draw_wheel_text_fitted
	push 1
	pop r15
.L20483d:
	mov eax, r15d
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_wrapped_wheel_label, . - draw_wrapped_wheel_label
.endif

// Shows a centred text in the wheel and returns its width.
.ifndef FROM_C_draw_centered_wheel_text
	.section .text.draw_centered_wheel_text,"ax",@progbits
	.globl draw_centered_wheel_text
	.type draw_centered_wheel_text,@function
draw_centered_wheel_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r14, rdi
	mov rdi, qword ptr [rip + menu_html_text_buffer]
	mov rbx, rsi
	mov qword ptr [rsp], rdx
	mov r15d, r8d
	mov r12d, ecx
	lea rdx, [rip + aCenter]
	lea rsi, [rdi + 1000]
	push 14
	pop rcx
	call build_html_text
	sub r12d, r15d
	add r15d, r15d
	vmovsd xmm1, qword ptr [rip + emotes_long_243078]
	mov rax, rbx
	sub rax, qword ptr [rip + emote_wheel_overlay]
	mov rcx, qword ptr [rip + menu_html_text_buffer]
	lea rdx, [rip + emote_wheel_text_field_cache]
	mov rdi, r14
	mov rsi, rbx
	vcvtsi2sd xmm2, xmm15, r12d
	vcvtsi2sd xmm3, xmm15, r15d
	vmovsd xmm0, qword ptr [rip + emotes_long_242d40]
	sar rax
	add rdx, rax
	call update_cached_text_field
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	push 1
	pop r8
	mov rdi, r14
	mov rsi, rbx
	call set_flash_property
	lea rdx, [rip + aTextwidth]
	mov rdi, r14
	mov rsi, rbx
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp get_flash_number_member
	.size draw_centered_wheel_text, . - draw_centered_wheel_text
.endif

// Draws centred text and redraws it smaller if too wide.
.ifndef FROM_C_draw_wheel_text_fitted
	.section .text.draw_wheel_text_fitted,"ax",@progbits
	.globl draw_wheel_text_fitted
	.type draw_wheel_text_fitted,@function
draw_wheel_text_fitted:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15, qword ptr [rbp + 16]
	mov r13d, r9d
	mov qword ptr [rbp - 56], rdx
	mov r14d, r8d
	mov r12, rsi
	mov rbx, rdi
	mov dword ptr [rbp - 44], ecx
	mov r9, r15
	call draw_centered_wheel_text
	vcvtsi2sd xmm1, xmm15, r13d
	vucomisd xmm0, xmm1
	jbe .L204a16
	imul r13d, r14d
	mov rdx, qword ptr [rbp - 56]
	mov ecx, dword ptr [rbp - 44]
	mov rdi, rbx
	mov rsi, r12
	mov r9, r15
	vcvtsi2sd xmm1, xmm15, r13d
	vdivsd xmm0, xmm1, xmm0
	vcvttsd2si r8d, xmm0
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp draw_centered_wheel_text
.L204a16:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_wheel_text_fitted, . - draw_wheel_text_fitted
.endif

// Creates a sprite layer with graphics under the wheel root.
.ifndef FROM_C_create_wheel_layer
	.section .text.create_wheel_layer,"ax",@progbits
	.globl create_wheel_layer
	.type create_wheel_layer,@function
create_wheel_layer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r12, rdx
	lea rdx, [rip + aFlashDisplaySp]
	mov rbx, rsi
	mov r14, rdi
	call create_flash_object
	xor r15d, r15d
	test eax, eax
	je .L204a9d
	lea rdx, [rip + data_24ec6d]
	mov rdi, r14
	mov rsi, rbx
	mov rcx, r12
	call get_flash_member
	test eax, eax
	je .L204a9d
	lea rax, [rip + emote_wheel_root_layer]
	cmp rbx, rax
	je .L204a99
	lea rsi, [rip + emote_wheel_root_layer]
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rdi, r14
	mov rcx, rbx
	call invoke_flash_method
	xor r15d, r15d
	test eax, eax
	setne r15b
	jmp .L204a9d
.L204a99:
	push 1
	pop r15
.L204a9d:
	mov eax, r15d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size create_wheel_layer, . - create_wheel_layer
.endif
