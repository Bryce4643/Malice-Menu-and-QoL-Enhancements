// The exact code of menu/animations.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Per-frame hook that applies, sends and restores ped bone poses, such as emote frames.
.ifndef FROM_C_update_ped_poses_each_frame
	.section .text.update_ped_poses_each_frame,"ax",@progbits
	.globl update_ped_poses_each_frame
	.type update_ped_poses_each_frame,@function
update_ped_poses_each_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	mov r14, qword ptr [rip + long_2cd4c8]
	test r14, r14
	je .L2d0
	cmp qword ptr [rip + long_2cd4d0], 0
	je .L2d0
	cmp dword ptr [rip + is_menu_shutting_down], 0
	je .L2e5
.L2d0:
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L2e5:
	cmp edi, 2
	jne .L3d8
	mov rbx, qword ptr [rip + online_pose_callback]
	cmp dword ptr [rip + is_menu_shutting_down], 0
	jne .L30b
	cmp dword ptr [rip + game_blocking_state_flags], 0
	je .L5b2
.L30b:
	call clear_emote_slots
.L310:
	test rbx, rbx
	je .L317
	call rbx
.L317:
	mov r8, qword ptr [rip + camera_frame_data]
	test r8, r8
	je .Lcce
	push 1
	pop rax
	xchg dword ptr [r8 + 1672], eax
	test eax, eax
	jne .Lcce
	cmp dword ptr [rip + is_menu_shutting_down], 0
	jne .Lcc3
	lea rdi, [rip + int_2c99c4]
	mov qword ptr [rbp - 48], r8
	call swap_triple_buffer_slot
	mov eax, eax
	mov rcx, qword ptr [rbp - 48]
	imul rax, rax, 152
	mov qword ptr [rbp - 96], rax
	lea r15, [rcx + rax + 1208]
	mov dword ptr [rip + int_2d0dd8], 0
	mov eax, dword ptr [GAME_EB99614]
	sub eax, dword ptr [r15 + 8]
	cmp eax, 2
	ja .L39d
	mov rax, qword ptr [rip + game_world_state]
	cmp byte ptr [rax + 10402], 0
	je .L637
.L39d:
	xor ebx, ebx
	cmp dword ptr [rcx + 330092], 0
	jne .L666
	cmp dword ptr [rcx + 334804], 0
	jne .L666
	cmp dword ptr [rcx + 339516], 0
	jne .L666
	cmp dword ptr [rcx + 344228], 0
	jne .L666
	jmp .L7cd
.L3d8:
	mov eax, dword ptr [GAME_EAB6FE8]
	cmp edi, 1
	sete cl
	cmp eax, 2
	setb dl
	and dl, cl
	cmp dl, 1
	jne .L2d0
	mov esi, eax
	mov ecx, dword ptr [GAME_EB99614]
	imul rbx, rsi, 32008
	imul r13, rsi, 1040
	xor rsi, 1
	imul rdx, rsi, 32008
	add rbx, GAME_C742EE0
	add r13, GAME_C7528F0
	mov edi, dword ptr [rdx + GAME_C74ABE0]
	mov edx, 400
	cmp edi, edx
	cmovb edx, edi
	cmp esi, dword ptr [rip + animations_int_2c900c]
	jne .L449
	xor esi, esi
	sub edx, dword ptr [rip + active_pose_ped_count]
	cmovb edx, esi
.L449:
	mov edi, 370
	xor esi, esi
	sub edi, edx
	cmovb edi, esi
	mov dword ptr [rip + int_2c901c], edi
	mov dword ptr [rip + int_2cd50c], edx
	xor edx, edx
	lea rdi, [rip + int_2c9020]
	inc dword ptr [rip + ped_pose_frame_counter]
	cmp ecx, dword ptr [rip + animations_int_2cd504]
	sete dl
	add dword ptr [rip + animations_int_2cd508], edx
	mov dword ptr [rip + animations_int_2cd504], ecx
	mov dword ptr [rip + animations_int_2c900c], eax
	and dword ptr [rip + active_pose_ped_count], 0
	call swap_triple_buffer_slot
	mov eax, eax
	mov r15d, dword ptr [rbx + 32000]
	mov ecx, dword ptr [r13 + 1024]
	imul r12, rax, 32908
	mov eax, dword ptr [rip + ped_pose_frame_counter]
	sub eax, dword ptr [r14 + r12 + 8]
	cmp eax, 9
	jb .L4c9
	inc dword ptr [rip + animations_int_2cd500]
	jmp .L2d0
.L4c9:
	cmp r15d, 399
	ja .L2d0
	cmp ecx, 32
	ja .L2d0
	lea rdx, [r14 + r12]
	cmp dword ptr [rdx], 400
	ja .L2d0
	mov eax, dword ptr [rdx + 4]
	cmp eax, 28
	ja .L2d0
	push 32
	pop r8
	sub r8d, ecx
	mov rdi, rcx
	lea rsi, [rdx + 32012]
	mov qword ptr [rbp - 48], rcx
	cmp eax, r8d
	cmovb r8d, eax
	shl rdi, 5
	mov edx, r8d
	add rdi, r13
	mov qword ptr [rbp - 56], r8
	shl edx, 5
	.byte 0x67,0xe8,0x09,0xfb,0xff,0xff
	mov r11, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 48]
	lea r10, [r14 + r12]
	lea rcx, [r12 + r14 + 60]
	xor edx, edx
	lea eax, [r11 + r9]
	mov dword ptr [r13 + 1024], eax
	xor eax, eax
.L54e:
	mov esi, dword ptr [r10]
	lea edi, [rax + r15]
	cmp rdx, rsi
	jae .L608
	cmp edi, 400
	jae .L608
	mov esi, dword ptr [rcx]
	cmp esi, r11d
	jge .L5a9
	lea r8, [rcx - 48]
	imul edi, edi, 80
	inc eax
	vmovups ymm0, ymmword ptr [r8]
	vmovups ymm1, ymmword ptr [r8 + 32]
	vmovups ymm2, ymmword ptr [r8 + 48]
	vmovups ymmword ptr [rbx + rdi + 48], ymm2
	vmovups ymmword ptr [rbx + rdi + 32], ymm1
	vmovups ymmword ptr [rbx + rdi], ymm0
	test esi, esi
	js .L5a9
	add rdi, rbx
	add esi, r9d
	mov dword ptr [rdi + 48], esi
.L5a9:
	inc rdx
	add rcx, 80
	jmp .L54e
.L5b2:
	cmp dword ptr [rip + int_2d1184], 0
	je .L30b
	push 1
	pop rax
	xchg dword ptr [rip + int_2d1188], eax
	test eax, eax
	jne .L310
	cmp dword ptr [rip + playing_emote_number], 0
	je .L10f0
	call get_time_microseconds
	mov rcx, rax
	sub rcx, qword ptr [rip + pose_rate_last_time]
	jae .L10fa
	mov rdx, qword ptr [rip + emote_clock_start]
	mov r9d, dword ptr [rip + animations_data_2d1444]
	mov rcx, rdx
	jmp .L11df
.L608:
	mov dword ptr [rbx + 32000], edi
	mov dword ptr [rip + active_pose_ped_count], eax
	add dword ptr [rip + animations_int_2cd4e4], eax
	add dword ptr [rip + animations_int_2cd4e8], r11d
	mov dword ptr [rip + animations_int_2cd4f8], eax
	mov ecx, dword ptr [r10]
	sub ecx, eax
	add dword ptr [rip + animations_int_2cd4fc], ecx
	jmp .L2d0
.L637:
	mov ebx, dword ptr [r15]
	test ebx, ebx
	je .L39d
	cmp ebx, 1
	jne .L666
	movsxd rax, dword ptr [r15 + 20]
	imul rax, rax, 1072
	mov eax, dword ptr [rcx + rax + 1692]
	cmp eax, dword ptr [r15 + 12]
	je .L39d
	push 1
	pop rbx
.L666:
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	mov qword ptr [rbp - 64], r15
	test eax, eax
	je .L6a1
	mov eax, dword ptr [r14 + 156]
	cmp eax, dword ptr [r15 + 4]
	jne .L6a1
	xor ecx, ecx
	test ebx, ebx
	cmovne rcx, r15
	cmp ebx, 2
	sete r15b
	jmp .L6a6
.L6a1:
	xor r15d, r15d
	xor ecx, ecx
.L6a6:
	mov rdi, qword ptr [rbp - 48]
	mov r8, r14
	xor r9d, r9d
	xor ebx, ebx
	lea rsi, [rdi + 325424]
	lea rdx, [rdi + 429904]
	call apply_emote_to_ped
	mov rcx, qword ptr [rbp - 48]
	mov edx, dword ptr [rcx + 330092]
	lea r12, [rcx + 330136]
	mov dword ptr [rip + animations_int_2d1988], edx
	mov edx, dword ptr [rip + animations_int_2d1988]
	cmp edx, 1
	sbb dword ptr [rip + animations_int_2d198c], -1
	test rax, rax
	mov qword ptr [rbp - 56], rax
	mov rax, qword ptr [rbp - 96]
	setne r13b
	and r13b, r15b
	lea r15, [rax + rcx + 1276]
.L706:
	cmp rbx, 108
	je .L769
	cmp dword ptr [r12 + 4668], 0
	je .L75c
	test r13b, r13b
	je .L732
	cmp dword ptr [r15 + rbx - 32], 0
	je .L732
	mov eax, dword ptr [r15 + rbx]
	cmp eax, dword ptr [r12 + 4672]
	je .L75c
.L732:
	mov edi, dword ptr [r12 + 4672]
	mov rsi, r14
	call get_changed_entity_by_handle
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r12
	xor edx, edx
	xor ecx, ecx
	mov r8, rax
	xor r9d, r9d
	call apply_emote_to_ped
	mov rcx, qword ptr [rbp - 48]
.L75c:
	add r12, 4712
	add rbx, 36
	jmp .L706
.L769:
	mov r15, qword ptr [rbp - 64]
	test r13b, r13b
	je .L7cd
	mov rax, qword ptr [rbp - 96]
	mov ebx, 330136
	lea r12, [rax + rcx + 1244]
.L783:
	cmp rbx, 344272
	je .L7cd
	cmp dword ptr [r12], 0
	je .L7c0
	mov edi, dword ptr [r12 + 32]
	mov rsi, r14
	lea r13, [rcx + rbx]
	call get_changed_entity_by_handle
	mov rdi, qword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 56]
	mov rsi, r13
	xor edx, edx
	mov rcx, r12
	mov r8, rax
	call apply_emote_to_ped
	mov rcx, qword ptr [rbp - 48]
.L7c0:
	add r12, 36
	add rbx, 4712
	jmp .L783
.L7cd:
	cmp dword ptr [r15 + 148], 0
	jne .L7e4
	mov eax, dword ptr [r15 + 144]
	mov dword ptr [rcx + 1668], eax
.L7e4:
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov rdi, rax
	mov qword ptr [rbp - 128], rax
	call is_valid_pointer
	test eax, eax
	je .Lb58
	mov rcx, qword ptr [rbp - 48]
	xor r15d, r15d
	mov dword ptr [rbp - 96], 0
	mov dword ptr [rbp - 56], 0
.L817:
	imul r12, r15, 37264
	imul r13, r15, 4712
	mov r14, -467168
	mov rbx, -344272
	inc r15
	sub r14, r12
	sub rbx, r13
	add r12, 467176
	add r13, 348940
.L84a:
	cmp r15, 17
	je .L9ab
	cmp dword ptr [rcx + r13], 0
	jne .L86c
	vmovss xmm0, dword ptr [rcx + r12 + 16]
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jb .L87d
.L86c:
	lea rdi, [rcx + r12]
	call try_lock_spinlock
	mov rcx, qword ptr [rbp - 48]
	test eax, eax
	jne .L89e
.L87d:
	inc r15
	add r12, 37264
	add r14, -37264
	add rbx, -4712
	add r13, 4712
	jmp .L84a
.L89e:
	vmovss xmm0, dword ptr [rcx + r12 + 16]
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jb .L8de
	cmp qword ptr [rcx + r12 + 37248], 0
	jne .L8de
	mov eax, dword ptr [GAME_EB99614]
	sub eax, dword ptr [rcx + r12 + 4]
	cmp eax, 2
	ja .L8de
	mov rax, qword ptr [rip + game_world_state]
	cmp byte ptr [rax + 10402], 0
	sete al
	jmp .L8e0
.L8de:
	xor eax, eax
.L8e0:
	mov rdx, rcx
	sub rdx, rbx
	cmp dword ptr [rcx + r13], 0
	movzx ebx, al
	mov qword ptr [rbp - 64], rdx
	je .L928
	mov edi, dword ptr [rcx + r13 + 4]
	test ebx, ebx
	je .L904
	cmp edi, dword ptr [rcx + r12 + 8]
	je .L931
.L904:
	mov rsi, qword ptr [rbp - 128]
	call get_changed_entity_by_handle
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 64]
	xor edx, edx
	xor ecx, ecx
	mov r8, rax
	xor r9d, r9d
	call apply_emote_to_ped
	mov rcx, qword ptr [rbp - 48]
.L928:
	test ebx, ebx
	je .L991
	mov edi, dword ptr [rcx + r12 + 8]
.L931:
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 192], 3
	mov dword ptr [rbp - 188], edi
	and dword ptr [rbp - 184], 0
	mov rsi, qword ptr [rbp - 128]
	sub rcx, r14
	vmovups xmmword ptr [rbp - 180], xmm0
	and dword ptr [rbp - 164], 0
	mov r14, rcx
	mov dword ptr [rbp - 160], edi
	call get_changed_entity_by_handle
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 64]
	mov rdx, r14
	lea rcx, [rbp - 192]
	mov r8, rax
	xor r9d, r9d
	call apply_emote_to_ped
	mov rcx, qword ptr [rbp - 48]
.L991:
	mov eax, dword ptr [rbp - 56]
	add eax, dword ptr [rcx + r13]
	add dword ptr [rbp - 96], ebx
	mov dword ptr [rbp - 56], eax
	mov dword ptr [rcx + r12], 0
	jmp .L817
.L9ab:
	mov eax, dword ptr [rbp - 96]
	lea rbx, [rcx + 419664]
	mov edx, 425744
	mov r15d, 423056
	mov dword ptr [rip + animations_int_2d0dd4], eax
	mov eax, dword ptr [rbp - 56]
	mov dword ptr [rip + animations_int_2d0ddc], eax
	mov qword ptr [rbp - 56], 0
	mov dword ptr [rbp - 72], 0
	mov qword ptr [rbp - 112], rbx
	mov eax, dword ptr [rip + ped_pose_write_index]
	imul r14, rax, 5700
	lea rax, [rcx + r14 + 1063392]
	mov qword ptr [rbp - 104], rax
.L9fb:
	cmp r15, 425744
	je .Lb24
	mov rax, qword ptr [rip + game_world_state]
	xor r12d, r12d
	cmp byte ptr [rax + 10402], 0
	jne .La23
	mov r12d, dword ptr [rcx + rdx + 654748]
.La23:
	mov dword ptr [rcx + r14 + 1063396], r12d
	and word ptr [rcx + r14 + 1063400], 0
	test r12d, r12d
	je .La5e
	mov rsi, qword ptr [rbp - 128]
	mov edi, r12d
	mov rbx, r15
	mov r15, rdx
	call get_changed_entity_by_handle
	test rax, rax
	je .La63
	mov rdi, rax
	call get_ped_skeleton
	mov r13, rax
	jmp .La66
.La5e:
	xor r13d, r13d
	jmp .La70
.La63:
	xor r13d, r13d
.La66:
	mov rcx, qword ptr [rbp - 48]
	mov rdx, r15
	mov r15, rbx
.La70:
	mov eax, dword ptr [rcx + r14 + 1063396]
	cmp dword ptr [rcx + rdx], eax
	je .La85
	mov dword ptr [rcx + rdx], eax
	and qword ptr [rcx + r15], 0
.La85:
	mov rdi, r13
	mov qword ptr [rbp - 96], rdx
	call is_valid_pointer
	test eax, eax
	je .Lafa
	mov rax, r15
	mov r15, qword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 112]
	mov rdx, r13
	mov qword ptr [rbp - 64], rax
	lea rsi, [r15 + rax]
	mov rdi, rbx
	call capture_ped_bone_pose
	test eax, eax
	je .Laf1
	and word ptr [r15 + 422400], 0
	lea r13, [r15 + r14 + 1063402]
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	mov edx, 348
	mov rsi, r13
	vmovaps xmmword ptr [r15 + 419712], xmm0
	call pack_ped_pose_message
	cmp eax, 1
	mov word ptr [r13 - 2], ax
	sbb dword ptr [rbp - 72], -1
.Laf1:
	mov rcx, r15
	mov r15, qword ptr [rbp - 64]
	jmp .Lafe
.Lafa:
	mov rcx, qword ptr [rbp - 48]
.Lafe:
	mov rax, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 96]
	add r14, 356
	add r15, 168
	or eax, r12d
	add rdx, 4
	mov qword ptr [rbp - 56], rax
	jmp .L9fb
.Lb24:
	mov eax, dword ptr [rbp - 72]
	mov dword ptr [rip + animations_int_2d0dd0], eax
	cmp dword ptr [rbp - 56], 0
	je .Lb58
	mov eax, dword ptr [GAME_EB99614]
	mov rcx, qword ptr [rbp - 104]
	mov dword ptr [rcx], eax
	mov eax, dword ptr [rip + ped_pose_write_index]
	or eax, 4
	xchg dword ptr [rip + int_2c99d0], eax
	and eax, 3
	mov dword ptr [rip + ped_pose_write_index], eax
.Lb58:
	call get_time_microseconds
	mov r8, qword ptr [rbp - 48]
	mov r14, rax
	xor r12d, r12d
	xor r15d, r15d
	lea rbx, [r8 + 429912]
.Lb71:
	cmp r15, 633488
	je .Lcac
	cmp qword ptr [r8 + r15 + 429904], 0
	jne .Lba1
	vmovss xmm0, dword ptr [r8 + r15 + 429928]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .Lc26
.Lba1:
	lea rdi, [rbx + r15]
	call try_lock_spinlock
	mov r8, qword ptr [rbp - 48]
	push 1
	pop rcx
	test eax, eax
	je .Lc29
	mov rax, qword ptr [rip + game_world_state]
	cmp byte ptr [rax + 10402], 0
	jne .Lbe8
	mov rcx, qword ptr [r8 + r15 + 467160]
	mov rax, r14
	sub rax, rcx
	test rcx, rcx
	setne dl
	cmp rax, 200000
	setae sil
	test dl, sil
	je .Lc38
.Lbe8:
	and dword ptr [r8 + r15 + 429928], 0
	and qword ptr [r8 + r15 + 467160], 0
	mov qword ptr [r8 + r15 + 429904], 0
	vxorps xmm0, xmm0, xmm0
.Lc0a:
	vxorps xmm1, xmm1, xmm1
	xor eax, eax
	mov dword ptr [r8 + r15 + 429912], 0
	vucomiss xmm0, xmm1
	seta al
	or r12d, eax
.Lc26:
	mov ecx, r12d
.Lc29:
	add r15, 37264
	mov r12d, ecx
	jmp .Lb71
.Lc38:
	test rcx, rcx
	je .Lc49
	test rax, rax
	js .Lc69
	vcvtsi2ss xmm0, xmm15, rax
	jmp .Lc7e
.Lc49:
	mov eax, dword ptr [GAME_EB99614]
	sub eax, dword ptr [r8 + r15 + 429916]
	cmp eax, 8
	ja .Lbe8
	vmovss xmm0, dword ptr [r8 + r15 + 429928]
	jmp .Lc0a
.Lc69:
	mov rcx, rax
	and eax, 1
	shr rcx
	or rax, rcx
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm0, xmm0, xmm0
.Lc7e:
	vdivss xmm0, xmm0, dword ptr [rip + animations_int_240658]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vmovss dword ptr [r8 + r15 + 429928], xmm0
	mov eax, dword ptr [GAME_EB99614]
	mov dword ptr [r8 + r15 + 429916], eax
	jmp .Lc0a
.Lcac:
	test r12d, r12d
	jne .Lcc3
	lea rax, [rip + apply_pose_for_remote_ped]
	xor ecx, ecx
	lock
	cmpxchg qword ptr [rip + remote_pose_apply_callback], rcx
.Lcc3:
	mov dword ptr [r8 + 1672], 0
.Lcce:
	mov r13d, dword ptr [rip + is_outfit_pose_enabled]
	cmp dword ptr [rip + is_menu_open], 0
	je .Lcef
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 157
	sete r14b
	jmp .Lcf2
.Lcef:
	xor r14d, r14d
.Lcf2:
	test r14b, r14b
	jne .Ld13
	test r13d, r13d
	jne .Ld13
	cmp qword ptr [rip + animations_long_2d1480], 0
	jne .Ld13
	cmp dword ptr [rip + is_model_group_preview_on], 0
	je .L1752
.Ld13:
	call is_any_feature_active
	test eax, eax
	je .Ld71
	test r13d, r13d
	je .Ld4f
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .Ld3f
	cmp dword ptr [rip + is_menu_shutting_down], 0
	jne .Ld3f
	test dword ptr [rip + player_state_flags], 16
	je .Ld4f
.Ld3f:
	mov dword ptr [rip + is_outfit_pose_enabled], 0
	inc dword ptr [rip + game_native_call_count]
.Ld4f:
	cmp dword ptr [rip + is_model_group_preview_on], 0
	je .L1748
	mov dword ptr [rip + is_model_group_preview_on], 0
	inc dword ptr [rip + game_native_call_count]
	jmp .L1748
.Ld71:
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov rdi, rax
	mov rbx, rax
	call find_protagonist_model_slot
	test eax, eax
	js .Ld92
	mov ecx, dword ptr [rbx + 156]
	jmp .Ld94
.Ld92:
	xor ecx, ecx
.Ld94:
	test eax, eax
	lea esi, [r13 + 12]
	setns dl
	cmp esi, 25
	setb sil
	test ecx, ecx
	setne dil
	and dil, dl
	mov rdx, qword ptr [rip + animated_ped_object]
	cmp rdx, rbx
	sete r8b
	and r8b, dil
	mov edi, dword ptr [rip + animated_ped_emote_index]
	and r8b, sil
	mov esi, dword ptr [rip + animated_ped_model]
	cmp esi, ecx
	sete r9b
	cmp edi, eax
	sete r10b
	and r10b, r9b
	and r10b, r8b
	cmp r10b, 1
	jne .Ldfa
	mov qword ptr [rip + animated_ped_object], rbx
	mov dword ptr [rip + animated_ped_model], ecx
	mov dword ptr [rip + animated_ped_emote_index], eax
	jmp .Le53
.Ldfa:
	test r13d, r13d
	je .Le0f
	mov dword ptr [rip + is_outfit_pose_enabled], 0
	inc dword ptr [rip + game_native_call_count]
.Le0f:
	cmp edi, eax
	sete dil
	cmp esi, ecx
	sete sil
	cmp rdx, rbx
	sete dl
	and dl, sil
	test dl, dil
	jne .Le39
	and qword ptr [rip + animations_long_2d1488], 0
	and qword ptr [rip + animations_long_2d1480], 0
.Le39:
	xor r13d, r13d
	mov qword ptr [rip + animated_ped_object], rbx
	mov dword ptr [rip + animated_ped_model], ecx
	mov dword ptr [rip + animated_ped_emote_index], eax
	test ecx, ecx
	je .Le7e
.Le53:
	cmp qword ptr [rip + animations_long_2d1480], 0
	setne al
	or r14b, al
	test r13d, r13d
	setne al
	or al, r14b
	cmp al, 1
	jne .Le7b
	mov rdi, rbx
	call get_ped_skeleton
	mov r14, rax
	jmp .Le81
.Le7b:
	xor r13d, r13d
.Le7e:
	xor r14d, r14d
.Le81:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L10dc
	mov rdi, qword ptr [r14]
	mov ebx, dword ptr [r14 + 20]
	mov r15d, dword ptr [r14 + 468]
	mov r12d, dword ptr [r14 + 472]
	mov qword ptr [rbp - 48], rdi
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	je .L10e7
	lea eax, [rbx - 49]
	cmp eax, -48
	jb .L10e7
	cmp r15d, 4095
	ja .L10e7
	cmp r12d, 2
	jb .L10e7
	cmp r12d, r15d
	ja .L10e7
	mov rdx, rbx
	mov qword ptr [rbp - 112], rbx
	cmp edx, 2
	jb .Lf1d
	mov rdi, qword ptr [r14 + 408]
	call is_valid_pointer
	test eax, eax
	je .L10e5
	mov rdi, qword ptr [r14 + 416]
	call is_valid_pointer
	mov rdx, qword ptr [rbp - 112]
	test eax, eax
	je .L10e5
.Lf1d:
	mov rcx, qword ptr [rbp - 48]
	imul eax, r12d, 96
	lea rsi, [rbp - 184]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 56], 0
	vmovaps xmmword ptr [rsi - 8], xmm0
	lea r11, [rcx + rax + 48]
	lea rax, [rbp - 136]
	and dword ptr [rax], 0
	lea rax, [rbp - 132]
	and dword ptr [rax], 0
	push 1
	pop rbx
	xor eax, eax
	mov qword ptr [rbp - 64], r15
	mov qword ptr [rbp - 128], r14
	mov dword ptr [rbp - 104], r12d
	mov qword ptr [rbp - 72], r13
.Lf6b:
	cmp rax, rdx
	je .L1126
	mov r12, qword ptr [r14 + 8*rax + 24]
	mov qword ptr [rbp - 96], rax
	mov r13, r11
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L168d
	mov r15, qword ptr [r12 + 40]
	movzx r14d, word ptr [r12 + 108]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L168d
	test r14w, r14w
	je .L168d
	mov rax, qword ptr [rbp - 64]
	sub eax, dword ptr [rbp - 56]
	movzx r14d, r14w
	cmp eax, r14d
	jb .L168d
	cmp qword ptr [rbp - 96], 0
	mov r11, r13
	jne .L100b
	mov rax, qword ptr [rbp - 128]
	cmp dword ptr [rax + 464], r14d
	jne .L168d
	mov rdi, qword ptr [r12 + 48]
	call is_valid_pointer
	test eax, eax
	je .L168d
	mov rdi, qword ptr [r12 + 64]
	call is_valid_pointer
	mov r11, r13
	test eax, eax
	je .L168d
.L100b:
	mov eax, r14d
	xor edx, edx
	mov rcx, qword ptr [rbp - 56]
	imul rax, rax, 80
.L1018:
	cmp rax, rdx
	je .L10b9
	mov edi, dword ptr [r15 + rdx + 28]
	xor esi, esi
	cmp edi, 687647584
	je .L107a
	cmp edi, 2138031010
	je .L1058
	cmp edi, 2032009232
	je .L1068
	cmp edi, 1737508432
	jne .L10ae
	lea rdi, [rbp - 192]
	lea r8, [rbp - 136]
	jmp .L1076
.L1058:
	lea rdi, [rbp - 184]
	lea r8, [rbp - 132]
	jmp .L1088
.L1068:
	lea rdi, [rbp - 184]
	lea r8, [rbp - 132]
.L1076:
	mov esi, ebx
	jmp .L1088
.L107a:
	lea rdi, [rbp - 192]
	lea r8, [rbp - 136]
.L1088:
	mov r9d, dword ptr [r8]
	bt r9d, esi
	jb .L168d
	shlx r10d, ebx, esi
	mov esi, esi
	or r9d, r10d
	mov dword ptr [r8], r9d
	mov r8d, ecx
	movsx r8d, word ptr [r11 + 2*r8]
	mov dword ptr [rdi + 4*rsi], r8d
.L10ae:
	add rdx, 80
	inc ecx
	jmp .L1018
.L10b9:
	mov rax, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 112]
	add eax, r14d
	mov r14, qword ptr [rbp - 128]
	mov qword ptr [rbp - 56], rax
	mov rax, qword ptr [rbp - 96]
	inc rax
	jmp .Lf6b
.L10dc:
	xor ebx, ebx
	xor ecx, ecx
	jmp .L169b
.L10e5:
	xor ecx, ecx
.L10e7:
	mov rbx, qword ptr [rbp - 48]
	jmp .L169b
.L10f0:
	call clear_emote_slots
	jmp .L161c
.L10fa:
	mov r9d, dword ptr [rip + animations_data_2d1444]
	mov rdx, qword ptr [rip + emote_clock_start]
	test r9d, r9d
	je .L11dc
	mov rax, rcx
	sub rax, rdx
	cmp rax, 1000000
	cmovae rcx, rdx
	jmp .L11df
.L1126:
	cmp r15d, dword ptr [rbp - 56]
	jne .L168d
	mov edx, dword ptr [rbp - 136]
	cmp edx, 3
	je .L1148
	cmp dword ptr [rbp - 132], 3
	jne .L168d
.L1148:
	xor ecx, ecx
	cmp edx, 3
	lea rax, [rbp - 192]
	lea rsi, [rbp - 184]
	setne cl
	cmovne rax, rsi
	mov ecx, dword ptr [rbp + 8*rcx - 192]
	cmp ecx, dword ptr [rbp - 104]
	jae .L168d
	xor esi, esi
	cmp edx, 3
	setne sil
	mov edx, dword ptr [rbp + 8*rsi - 188]
	cmp edx, dword ptr [rbp - 104]
	setae sil
	cmp ecx, edx
	sete dil
	or dil, sil
	jne .L168d
	xor esi, esi
	xor edi, edi
.L119c:
	cmp qword ptr [rbp - 64], rdi
	je .L162b
	movsx r8d, word ptr [r11 + 2*rdi]
	cmp r8d, -1
	jl .L168d
	cmp dword ptr [rbp - 104], r8d
	jle .L168d
	cmp ecx, r8d
	sete r9b
	cmp edx, r8d
	sete r8b
	inc rdi
	or r8b, r9b
	movzx r8d, r8b
	add esi, r8d
	jmp .L119c
.L11dc:
	xor r9d, r9d
.L11df:
	mov r8d, dword ptr [GAME_EB99614]
	mov qword ptr [rbp - 272], rbx
	test r9d, r9d
	je .L1243
	mov rax, rcx
	sub rax, rdx
	cmp rax, 100000
	jae .L1243
	mov rsi, qword ptr [rip + animations_data_2d1438]
	cmp dword ptr [rip + long_2d1440], r8d
	je .L1265
	sub eax, r9d
	push 8
	pop r10
	cdq
	idiv r10d
	mov edi, eax
	mov eax, ecx
	add edi, r9d
	sub eax, esi
	sub eax, edi
	mov dword ptr [rip + animations_data_2d1444], edi
	cdq
	idiv r10d
	add eax, edi
	jle .L1257
	mov eax, eax
	add rsi, rax
	mov qword ptr [rip + animations_data_2d1438], rsi
	jmp .L1257
.L1243:
	mov qword ptr [rip + animations_data_2d1438], rcx
	mov dword ptr [rip + animations_data_2d1444], 33333
	mov rsi, rcx
.L1257:
	mov dword ptr [rip + long_2d1440], r8d
	mov qword ptr [rip + emote_clock_start], rcx
.L1265:
	add rsi, 500
	mov ecx, 1000
	xor edx, edx
	xor ebx, ebx
	mov rax, rsi
	div rcx
	cmp eax, 160
	jb .L128c
	vmovss xmm0, dword ptr [rip + int_23fd10]
	jmp .L129b
.L128c:
	lea ecx, [rax + 1]
	vcvtsi2ss xmm0, xmm15, ecx
	vdivss xmm0, xmm0, dword ptr [rip + animations_int_23fe04]
.L129b:
	mov rsi, qword ptr [rip + long_2d1448]
	mov r13d, 536
	vmovss dword ptr [rbp - 144], xmm0
	mov dword ptr [rbp - 64], 0
	mov dword ptr [rbp - 104], 0
	mov dword ptr [rbp - 128], 0
	mov qword ptr [rbp - 200], rax
.L12cc:
	cmp rbx, 6150720
	je .L15fa
	lea rax, [rip + pose_rate_last_time]
	mov r14b, 1
	mov qword ptr [rbp - 48], rsi
	mov r15d, dword ptr [rax + 4*r13 - 2136]
	test r15d, r15d
	je .L1319
	mov edi, r15d
	and edi, 131071
	call get_ped_by_pool_index
	test rax, rax
	je .L1319
	mov r12, rax
	cmp dword ptr [rax + 156], r15d
	jne .L131e
	mov qword ptr [rbp - 56], r13
	jmp .L1358
.L1319:
	xor r12d, r12d
	jmp .L1321
.L131e:
	xor r14d, r14d
.L1321:
	mov rax, qword ptr [rip + loaded_emotes_data]
	test rax, rax
	je .L1335
	mov qword ptr [rax + rbx], 0
.L1335:
	test r15d, r15d
	je .L1376
	mov qword ptr [rbp - 56], r13
	xor r13d, r13d
	test r14b, r14b
	jne .L1566
	cmp dword ptr [r12 + 156], r15d
	jne .L1566
.L1358:
	test rbx, rbx
	je .L1366
	cmp dword ptr [rip + int_2d1450], 0
	je .L137f
.L1366:
	xor r13d, r13d
	cmp dword ptr [rip + animations_int_2d13a4], 0
	setne r13b
	jmp .L1382
.L1376:
	mov rsi, qword ptr [rbp - 48]
	jmp .L15e4
.L137f:
	xor r13d, r13d
.L1382:
	mov rdi, r12
	call get_ped_skeleton
	movsxd rsi, dword ptr [rip + playing_emote_number]
	mov r15, rax
	mov eax, dword ptr [r12 + 156]
	mov rdi, qword ptr [rip + emote_table]
	mov edx, r13d
	dec rsi
	mov dword ptr [rbp - 96], eax
	mov rax, rsi
	shl rax, 7
	lea r14, [rdi + rax + 16]
	call get_emote_clip_data
	mov rcx, rax
	test r13d, r13d
	je .L13cf
	cmp dword ptr [r14 + 96], 0
	push 126
	pop rax
	jne .L13d2
.L13cf:
	push 124
	pop rax
.L13d2:
	movzx eax, word ptr [r14 + rax]
	mov r14d, dword ptr [rip + int_2d139c]
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm1, xmm0, dword ptr [rip + int_240a60]
	mov eax, dword ptr [GAME_EB99614]
	mov r12, qword ptr [rip + loaded_emotes_data]
	test r12, r12
	je .L14cc
	test r15, r15
	je .L14c4
	test rcx, rcx
	je .L14c4
	lea rdi, [r12 + rbx + 16]
	mov dword ptr [rbp - 224], eax
	mov r13, rcx
	vmovss dword ptr [rbp - 72], xmm1
	mov qword ptr [rbp - 208], rdi
	call try_lock_spinlock
	vmovss xmm1, dword ptr [rbp - 72]
	mov rcx, r13
	test eax, eax
	je .L14e6
	mov eax, dword ptr [rbp - 96]
	vmovss xmm0, dword ptr [rbp - 144]
	mov qword ptr [r12 + rbx + 8], rcx
	mov dword ptr [r12 + rbx + 24], eax
	mov rax, qword ptr [rbp - 200]
	mov dword ptr [r12 + rbx + 20], r14d
	mov dword ptr [r12 + rbx + 28], eax
	vmovss dword ptr [r12 + rbx + 32], xmm0
	vmovss dword ptr [r12 + rbx + 36], xmm1
	mov qword ptr [r12 + rbx], r15
	cmp dword ptr [r12 + rbx + 40], r14d
	jne .L14d9
	mov eax, dword ptr [rbp - 96]
	cmp dword ptr [r12 + rbx + 44], eax
	jne .L14d9
	cmp dword ptr [r12 + rbx + 48], 0
	je .L14d9
	mov eax, dword ptr [rbp - 224]
	sub eax, dword ptr [r12 + rbx + 52]
	cmp eax, 3
	jae .L14d9
	mov r13d, dword ptr [r12 + rbx + 64]
	mov dword ptr [r12 + rbx + 16], 0
	test r13d, r13d
	jle .L14e6
	cmp dword ptr [rip + animations_int_2c99c0], 0
	jne .L14e6
	jmp .L1566
.L14c4:
	mov qword ptr [r12 + rbx], 0
.L14cc:
	test r15, r15
	jne .L14e6
	xor r13d, r13d
	jmp .L1566
.L14d9:
	mov rax, qword ptr [rbp - 208]
	mov dword ptr [rax], 0
.L14e6:
	mov r14, qword ptr [rbp - 48]
	mov r12d, dword ptr [rbp - 96]
	mov qword ptr [rbp - 112], rcx
	cmp r12d, dword ptr [r14 + 39264]
	je .L150d
	mov rdi, r14
	vmovss dword ptr [rbp - 72], xmm1
	call end_emote_on_slot
	vmovss xmm1, dword ptr [rbp - 72]
.L150d:
	mov rdi, r14
	mov rsi, r15
	mov dword ptr [r14 + 39264], r12d
	vmovss dword ptr [r14 + 64], xmm1
	call restore_original_bone_values
	vmovss xmm0, dword ptr [rbp - 144]
	and qword ptr [rsp], 0
	mov rsi, qword ptr [rbp - 112]
	mov rdi, r14
	mov rdx, r15
	xor r8d, r8d
	xor r9d, r9d
	mov rcx, qword ptr [rbp - 200]
	mov r13d, eax
	call apply_emote_frame_to_skeleton
	test eax, eax
	cmovne r13d, eax
	test r13d, r13d
	jle .L1566
	mov rdi, r15
	mov eax, GAME_CODE_1CFF300
	call rax
.L1566:
	test rbx, rbx
	je .L159a
	xor eax, eax
	test r13d, r13d
	setg cl
	jle .L15c1
	mov r13, qword ptr [rbp - 56]
	lea rdx, [rip + pose_rate_last_time]
	xor esi, esi
	movzx edx, byte ptr [r13 + rdx]
	test dl, dl
	setg sil
	shr edx, 7
	add dword ptr [rbp - 104], esi
	mov rsi, qword ptr [rbp - 48]
	jmp .L15cb
.L159a:
	test r13d, r13d
	mov eax, 0
	cmovle r13d, eax
	mov dword ptr [rip + int_2d1454], r13d
	jle .L15d5
	inc dword ptr [rip + animations_int_2d1458]
	mov dword ptr [rip + int_2d145c], 0
	jmp .L15dc
.L15c1:
	mov rsi, qword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 56]
	xor edx, edx
.L15cb:
	mov al, cl
	add dword ptr [rbp - 64], edx
	add dword ptr [rbp - 128], eax
	jmp .L15e4
.L15d5:
	lock
	inc dword ptr [rip + int_2d145c]
.L15dc:
	mov rsi, qword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 56]
.L15e4:
	inc r13
	add rbx, 47680
	add rsi, 39280
	jmp .L12cc
.L15fa:
	mov eax, dword ptr [rbp - 128]
	mov dword ptr [rip + int_2d1460], eax
	mov eax, dword ptr [rbp - 104]
	mov dword ptr [rip + int_2d1464], eax
	mov eax, dword ptr [rbp - 64]
	mov dword ptr [rip + int_2d1468], eax
	mov rbx, qword ptr [rbp - 272]
.L161c:
	mov dword ptr [rip + int_2d1188], 0
	jmp .L310
.L162b:
	cmp esi, 2
	jne .L168d
	vmovss xmm0, dword ptr [rip + int_240764]
	vmovss xmm1, dword ptr [rip + int_24033c]
	xor ecx, ecx
.L1642:
	cmp rcx, 2
	je .L1680
	imul edx, dword ptr [rax + 4*rcx], 48
	mov rsi, qword ptr [rbp - 48]
	lea rdx, [rsi + rdx + 32]
	xor esi, esi
	mov qword ptr [rbp + 8*rcx - 256], rdx
.L165f:
	cmp rsi, 3
	je .L167b
	vmovss xmm2, dword ptr [rdx + 4*rsi]
	vucomiss xmm2, xmm0
	jbe .L168d
	inc rsi
	vucomiss xmm1, xmm2
	jbe .L168d
	jmp .L165f
.L167b:
	inc rcx
	jmp .L1642
.L1680:
	call is_any_feature_active
	test eax, eax
	je .L1be4
.L168d:
	mov r14, qword ptr [rbp - 128]
	mov rbx, qword ptr [rbp - 48]
	xor ecx, ecx
.L1697:
	mov r13, qword ptr [rbp - 72]
.L169b:
	mov edx, dword ptr [rip + is_model_group_preview_on]
	movzx eax, cl
	cmp edx, eax
	je .L16b4
	mov dword ptr [rip + is_model_group_preview_on], eax
	inc dword ptr [rip + game_native_call_count]
.L16b4:
	test r13d, r13d
	setne dl
	test cl, dl
	je .L1718
	vcvtsi2ss xmm1, xmm15, r13d
	vmovss xmm0, dword ptr [rip + int_2403c8]
	lea rax, [rbp - 192]
	xor ecx, ecx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x33,0xe6,0x23,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xb3,0xea,0x23,0x00
.endif
.L16dd:
	cmp rcx, 2
	je .L1b91
	mov rdx, qword ptr [rbp + 8*rcx - 256]
	xor esi, esi
.L16f1:
	cmp rsi, 3
	je .L170f
	vmovss xmm1, dword ptr [rdx + 4*rsi]
	vmovss dword ptr [rax + 4*rsi], xmm1
	vmulss xmm1, xmm0, xmm1
	vmovss dword ptr [rdx + 4*rsi], xmm1
	inc rsi
	jmp .L16f1
.L170f:
	inc rcx
	add rax, 12
	jmp .L16dd
.L1718:
	test eax, eax
	je .L1738
	cmp r14, qword ptr [rip + animations_long_2d1480]
	jne .L1738
	cmp rbx, qword ptr [rip + animations_long_2d1488]
	jne .L1738
	mov eax, GAME_CODE_1CFF300
	mov rdi, r14
	call rax
.L1738:
	and qword ptr [rip + animations_long_2d1488], 0
	and qword ptr [rip + animations_long_2d1480], 0
.L1748:
	mov dword ptr [rip + animations_int_2d1498], 0
.L1752:
	mov al, byte ptr [rip + animations_byte_2d10bd]
	or al, byte ptr [rip + animations_byte_2d1025]
	je .L1ada
	lea rdi, [rip + portal_pair_state]
	call try_lock_spinlock
	test eax, eax
	je .L1ada
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	test rax, rax
	je .L1ad0
	mov rdi, rax
	call get_ped_skeleton
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .L1ad0
	xor r15d, r15d
	lea r12, [rip + portal_records]
.L17aa:
	cmp r15, 304
	jae .L1ad0
	lea r14, [r12 + r15]
	cmp byte ptr [r14 + 5], 0
	je .L1ac4
	mov edi, dword ptr [r14]
	test edi, edi
	je .L1abe
	and edi, 131071
	vzeroupper
	call get_ped_by_pool_index
	test rax, rax
	je .L1ab7
	mov ecx, dword ptr [rax + 156]
	cmp ecx, dword ptr [r14]
	jne .L1ab7
	mov rdi, rax
	call get_ped_skeleton
	test rax, rax
	je .L1ab7
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [rbp - 192]
	mov r13, rax
	call read_skeleton_layout
	test eax, eax
	je .L1ab7
	mov rdi, r13
	lea rsi, [rbp - 256]
	call read_skeleton_layout
	test eax, eax
	je .L1ab7
	mov eax, dword ptr [rbp - 172]
	cmp eax, dword ptr [rbp - 236]
	jne .L1ab7
	mov rcx, qword ptr [rbp - 56]
	mov rcx, qword ptr [rcx + 24]
	cmp rcx, qword ptr [r13 + 24]
	jne .L1ab7
	mov rdx, qword ptr [rbp - 232]
	lea rcx, [r14 + 56]
	mov r11, qword ptr [rbp - 256]
	mov esi, dword ptr [rbp - 240]
	mov rbx, qword ptr [rbp - 192]
	xor r10d, r10d
	xor edi, edi
	mov qword ptr [rbp - 96], rcx
	lea rcx, [r14 + 104]
	mov qword ptr [rbp - 64], rcx
	mov rcx, qword ptr [rbp - 168]
	mov qword ptr [rbp - 48], rdx
	mov edx, dword ptr [rbp - 176]
.L189f:
	cmp rax, rdi
	je .L18f0
	movsx r8d, word ptr [rcx + 2*rdi]
	test r8d, r8d
	js .L18eb
	mov r9, qword ptr [rbp - 48]
	movsx r9d, word ptr [r9 + 2*rdi]
	test r9d, r9d
	js .L18eb
	cmp edx, r8d
	jbe .L18eb
	cmp esi, r9d
	jbe .L18eb
	imul r8d, r8d, 48
	imul r9d, r9d, 48
	inc r10d
	vmovups ymm0, ymmword ptr [rbx + r8]
	vmovups ymm1, ymmword ptr [rbx + r8 + 16]
	vmovups ymmword ptr [r11 + r9 + 16], ymm1
	vmovups ymmword ptr [r11 + r9], ymm0
.L18eb:
	inc rdi
	jmp .L189f
.L18f0:
	test r10d, r10d
	je .L1ab7
	movsx rax, word ptr [rcx]
	test rax, rax
	js .L1ab7
	mov rcx, qword ptr [rbp - 48]
	movsx rcx, word ptr [rcx]
	test rcx, rcx
	js .L1ab7
	mov rdi, qword ptr [rbp - 248]
	imul rax, rax, 48
	mov qword ptr [rbp - 72], r10
	mov qword ptr [rbp - 104], r11
	mov qword ptr [rbp - 200], rcx
	mov qword ptr [rbp - 208], rax
	mov qword ptr [rbp - 144], rdi
	vzeroupper
	call get_entity_rotation_quaternion
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	mov rax, qword ptr [rbp - 184]
	mov rdi, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 64]
	mov qword ptr [rbp - 112], rax
	vmovaps xmmword ptr [rbp - 128], xmm0
	vmovsd xmm0, qword ptr [rax]
	vinsertps xmm0, xmm0, dword ptr [rax + 8], 40
	push 1
	pop r14
	mov edx, r14d
	call transform_point_between_entities
	call normalize_vector4
	mov rax, qword ptr [rbp - 112]
	vmovaps xmmword ptr [rbp - 224], xmm0
	mov rdi, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 64]
	mov edx, r14d
	vmovsd xmm0, qword ptr [rax + 32]
	vinsertps xmm0, xmm0, dword ptr [rax + 40], 40
	call transform_point_between_entities
	call normalize_vector4
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 224]
	call make_quaternion_from_axes
	mov r14, qword ptr [rbp - 208]
	vmovaps xmmword ptr [rbp - 224], xmm0
	vmovups xmm1, xmmword ptr [rbx + r14]
	call multiply_quaternions
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 128]
	call multiply_quaternions
	call normalize_vector4
	mov rdi, qword ptr [rbp - 112]
	vmovaps xmmword ptr [rbp - 272], xmm0
	call get_entity_position
	mov rdi, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 64]
	xor edx, edx
	call transform_point_between_entities
	mov rdi, qword ptr [rbp - 144]
	vmovaps xmmword ptr [rbp - 96], xmm0
	call get_entity_position
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vsubps xmm0, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovsd xmm0, qword ptr [rbx + r14 + 16]
	vinsertps xmm1, xmm0, dword ptr [rbx + r14 + 24], 40
	vmovaps xmm0, xmmword ptr [rbp - 224]
	call rotate_vector_by_quaternion
	vaddps xmm1, xmm0, xmmword ptr [rbp - 96]
	vmovaps xmm0, xmmword ptr [rbp - 128]
	call rotate_vector_by_quaternion
	imul rax, qword ptr [rbp - 200], 48
	vmovaps xmm1, xmmword ptr [rbp - 272]
	mov rcx, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 48]
	mov rdi, r13
	vmovups xmmword ptr [rcx + rax], xmm1
	movsx rax, word ptr [rdx]
	imul rax, rax, 48
	vmovlps qword ptr [rcx + rax + 16], xmm0
	vextractps dword ptr [rcx + rax + 24], xmm0, 2
	mov eax, GAME_CODE_1CFF300
	call rax
	xor eax, eax
	test r15, r15
	lea rcx, [rip + int_2d0db0]
	setne al
	shl eax, 4
	inc dword ptr [rcx + rax + 4]
	mov rax, qword ptr [rbp - 72]
	mov dword ptr [rip + animations_int_2d0db8], eax
	jmp .L1ac4
.L1ab7:
	cmp byte ptr [r14 + 5], 0
	je .L1ac4
.L1abe:
	inc dword ptr [rip + animations_int_2d0dbc]
.L1ac4:
	add r15, 152
	jmp .L17aa
.L1ad0:
	mov dword ptr [rip + portal_pair_state], 0
.L1ada:
	mov r14, qword ptr [rip + long_2cd4d0]
	lea rdi, [rip + int_2c9010]
	vzeroupper
	call swap_triple_buffer_slot
	mov eax, eax
	inc dword ptr [rip + ped_pose_publish_counter]
	imul rcx, rax, 9088
	mov eax, dword ptr [r14 + rcx]
	test eax, eax
	je .L2d0
	mov edx, dword ptr [rip + ped_pose_publish_counter]
	cmp eax, 81
	ja .L2d0
	add r14, rcx
	sub edx, dword ptr [r14 + 4]
	cmp edx, 8
	ja .L2d0
	mov cl, byte ptr [GAME_D82AE20]
	cmp cl, 1
	jne .L1b65
	movzx r15d, word ptr [GAME_D828DA8]
	lea rbx, [r14 + 16]
	xor r12d, r12d
	mov r13d, GAME_CODE_856D000
.L1b4c:
	mov eax, eax
	cmp r12, rax
	jae .L1b70
	mov rdi, rbx
	call r13
	mov eax, dword ptr [r14]
	inc r12
	add rbx, 112
	jmp .L1b4c
.L1b65:
	inc dword ptr [rip + animations_int_2cd514]
	jmp .L2d0
.L1b70:
	movzx eax, word ptr [GAME_D828DA8]
	xor edx, edx
	mov ecx, eax
	sub ecx, r15d
	cmp ax, r15w
	cmova edx, ecx
	add dword ptr [rip + animations_int_2cd4f0], edx
	jmp .L2d0
.L1b91:
	mov eax, GAME_CODE_1CFF300
	mov rdi, r14
	call rax
	lea rax, [rbp - 192]
	xor ecx, ecx
.L1ba4:
	cmp rcx, 2
	je .L1bc7
	mov rdx, qword ptr [rbp + 8*rcx - 256]
	mov esi, dword ptr [rax + 8]
	inc rcx
	mov dword ptr [rdx + 8], esi
	mov rsi, qword ptr [rax]
	add rax, 12
	mov qword ptr [rdx], rsi
	jmp .L1ba4
.L1bc7:
	mov qword ptr [rip + animations_long_2d1480], r14
	mov qword ptr [rip + animations_long_2d1488], rbx
	mov dword ptr [rip + animations_int_2d1498], 1
	jmp .L1752
.L1be4:
	mov r14, qword ptr [rbp - 128]
	mov rbx, qword ptr [rbp - 48]
	cmp rbx, qword ptr [r14]
	sete cl
	jmp .L1697
	.size update_ped_poses_each_frame, . - update_ped_poses_each_frame
.endif

// Hook body that rewrites cloth and skeleton transforms for the menu's pose changes.
.ifndef FROM_C_apply_pose_to_cloth_and_skeleton
	.section .text.apply_pose_to_cloth_and_skeleton,"ax",@progbits
	.globl apply_pose_to_cloth_and_skeleton
	.type apply_pose_to_cloth_and_skeleton,@function
apply_pose_to_cloth_and_skeleton:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 744
	cmp ecx, 2
	jbe .L423a
.L4221:
	xor ebx, ebx
.L4223:
	mov eax, ebx
	add rsp, 744
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L423a:
	mov r12d, ecx
	mov r15, rdx
	mov r14, rsi
	mov r13, rdi
	call is_valid_pointer
	cmp r12d, 2
	jne .L42dd
	test eax, eax
	je .L4221
	mov rdi, r14
	call is_valid_pointer
	test r14b, 15
	jne .L4221
	test eax, eax
	je .L4221
	mov rdi, r15
	call is_valid_pointer
	xor r9d, r9d
	test eax, eax
	je .L4221
	mov rbx, r13
	xor r8d, r8d
.L4280:
	mov rax, qword ptr [rip + remote_pose_apply_callback]
	test rax, rax
	je .L432d
	xor ecx, ecx
	cmp r12d, 2
	cmove r13, rcx
	sub rsp, 8
	mov rsi, rbx
	mov rdx, r14
	mov qword ptr [rbp - 64], r14
	mov r14, rbx
	mov rbx, r8
	mov rdi, r13
	mov rcx, r15
	mov r13, r9
	push r12
	call rax
	mov r8, rbx
	mov rbx, r14
	mov r14, qword ptr [rbp - 64]
	mov r9, r13
	add rsp, 16
	test eax, eax
	je .L432d
	xor ebx, ebx
	cmp eax, 2
	sete bl
	jmp .L4223
.L42dd:
	test eax, eax
	je .L4221
	mov r14, qword ptr [r13 + 40]
	xor eax, eax
	test r12d, r12d
	sete al
	mov rbx, qword ptr [r13 + 8*rax + 48]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	sete al
	test r14b, 15
	setne cl
	or cl, al
	jne .L4221
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L4221
	test r12d, r12d
	je .L4388
	lea rdi, [rbx + 8]
	jmp .L438c
.L432d:
	mov rax, qword ptr [rip + dive_pose_skeleton]
	cmp rax, rbx
	jne .L43f1
	cmp r12d, 1
	je .L4221
	lea rdi, [rip + int_2cdb5c]
	mov r13, r9
	call try_lock_spinlock
	test eax, eax
	je .L4221
	xor r8d, r8d
	test r12d, r12d
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r15
	mov ecx, r13d
	sete r8b
	call apply_pose_to_skeleton_cloth
.L4379:
	mov dword ptr [rip + int_2cdb5c], 0
	jmp .L4221
.L4388:
	mov rdi, qword ptr [r13 + 48]
.L438c:
	mov r15, qword ptr [rbx + 136]
	mov rbx, qword ptr [rbx + 152]
	mov qword ptr [rbp - 64], rdi
	call is_valid_pointer
	test eax, eax
	je .L4221
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L4221
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L4221
	movzx eax, byte ptr [GAME_EA7D9F0]
	movzx eax, byte ptr [rbx + rax + 192]
	cmp rax, 255
	je .L44d7
	mov rdi, qword ptr [rbx + 8*rax + 16]
	jmp .L44d9
.L43f1:
	mov rax, qword ptr [rip + flip_pose_data]
	cmp rax, rbx
	jne .L4465
	cmp r12d, 1
	je .L4221
	lea rdi, [rip + animations_int_2ce068]
	mov qword ptr [rbp - 80], r9
	call try_lock_spinlock
	test eax, eax
	je .L4221
	mov r13, qword ptr [rbx + 24]
	test r12d, r12d
	mov qword ptr [rbp - 96], r15
	sete byte ptr [rbp - 64]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L46bf
	mov rcx, qword ptr [r13 + 40]
	mov r15d, dword ptr [rbx + 468]
	mov rax, rbx
	test rcx, rcx
	je .L46d1
	movzx edx, word ptr [r13 + 108]
	mov rdi, rcx
	mov dword ptr [rbp - 48], edx
	jmp .L46da
.L4465:
	mov rax, qword ptr [rip + dive_pose_state]
	cmp rax, rbx
	jne .L4553
	cmp r12d, 1
	je .L4221
	lea rdi, [rip + int_2cdb5c]
	mov qword ptr [rbp - 80], r9
	call try_lock_spinlock
	test eax, eax
	je .L4221
	mov r13, qword ptr [rbx + 24]
	test r12d, r12d
	mov qword ptr [rbp - 96], r15
	sete byte ptr [rbp - 64]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L494e
	mov rax, rbx
	mov rbx, qword ptr [r13 + 40]
	mov r15d, dword ptr [rax + 468]
	test rbx, rbx
	je .L4955
	movzx r13d, word ptr [r13 + 108]
	jmp .L495a
.L44d7:
	xor edi, edi
.L44d9:
	mov qword ptr [rbp - 96], r15
	mov r15, rdi
	call is_valid_pointer
	xor ebx, ebx
	test eax, eax
	je .L44f1
	mov r15, qword ptr [r15 + 96]
	jmp .L44f4
.L44f1:
	xor r15d, r15d
.L44f4:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L4223
	mov rax, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 64]
	mov rsi, qword ptr [r15 + 440]
	mov qword ptr [rbp - 112], r15
	mov rax, qword ptr [rax]
	mov rdi, qword ptr [rcx + 40]
	mov qword ptr [rbp - 80], rax
	call hash_two_values
	cmp qword ptr [rbp - 80], rax
	jne .L4223
	mov r15, qword ptr [rbp - 96]
	add r15, 32
	test r12d, r12d
	je .L46aa
	mov rax, qword ptr [rbp - 64]
	xor r8d, r8d
	movzx r9d, word ptr [rax + 52]
	jmp .L46b6
.L4553:
	mov rax, qword ptr [rip + long_2c9180]
	cmp rax, rbx
	jne .L45cd
	cmp r12d, 1
	je .L4221
	lea rdi, [rip + int_2cdb5c]
	mov qword ptr [rbp - 80], r9
	call try_lock_spinlock
	test eax, eax
	je .L4221
	mov r13, qword ptr [rbx + 24]
	test r12d, r12d
	mov qword ptr [rbp - 96], r15
	sete byte ptr [rbp - 64]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L4a44
	mov rdx, qword ptr [r13 + 40]
	mov r15d, dword ptr [rbx + 468]
	mov rax, rbx
	test rdx, rdx
	je .L4a57
	movzx esi, word ptr [r13 + 108]
	mov rcx, rdx
	mov rbx, rax
	mov r13, rcx
	mov dword ptr [rbp - 128], esi
	jmp .L4a64
.L45cd:
	mov r13, qword ptr [rip + loaded_emotes_data]
	mov qword ptr [rbp - 112], rbx
	mov ebx, 0
	test r13, r13
	je .L4223
	mov qword ptr [rbp - 96], r15
	xor ebx, ebx
	xor r15d, r15d
.L45ef:
	cmp r15, 6150720
	je .L4223
	mov rax, qword ptr [r13 + r15]
	add r15, 47680
	cmp rax, qword ptr [rbp - 112]
	jne .L45ef
	mov qword ptr [rbp - 128], r8
	mov qword ptr [rbp - 80], r9
	mov eax, r12d
	lea rcx, [rip + animations_data_2ce888]
	lock
	inc dword ptr [rcx + 4*rax]
	cmp r15, 47680
	jne .L4641
	mov eax, dword ptr [rip + animations_int_2ce894]
	shl eax, 4
	lea eax, [r12 + rax + 1]
	mov dword ptr [rip + animations_int_2ce894], eax
.L4641:
	lea rdi, [r13 + r15 - 47664]
	call try_lock_spinlock
	mov rdx, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 128]
	test eax, eax
	je .L4223
	mov rax, qword ptr [rbp - 112]
	xor ebx, ebx
	cmp qword ptr [r13 + r15 - 47680], rax
	jne .L5547
	mov edi, dword ptr [GAME_EB99614]
	mov eax, dword ptr [r13 + r15 - 47660]
	cmp dword ptr [r13 + r15 - 47640], eax
	jne .L4cef
	mov ecx, dword ptr [r13 + r15 - 47656]
	cmp dword ptr [r13 + r15 - 47636], ecx
	jne .L4cf7
	jmp .L4d36
.L46aa:
	mov rax, qword ptr [rbp - 64]
	mov r8, qword ptr [r13 + 64]
	mov r9d, dword ptr [rax + 52]
.L46b6:
	mov rbx, qword ptr [rbp - 112]
	jmp .L4280
.L46bf:
	mov r15d, dword ptr [rbx + 468]
	xor edi, edi
	mov dword ptr [rbp - 48], 0
	jmp .L46dd
.L46d1:
	xor edi, edi
	mov dword ptr [rbp - 48], 0
.L46da:
	mov rbx, rax
.L46dd:
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 128], rdi
	vmovups ymmword ptr [rbp - 480], ymm0
	vmovups ymmword ptr [rbp - 512], ymm0
	vmovups ymmword ptr [rbp - 544], ymm0
	vmovups ymmword ptr [rbp - 576], ymm0
	vmovups ymmword ptr [rbp - 608], ymm0
	vmovups ymmword ptr [rbp - 640], ymm0
	vmovups ymmword ptr [rbp - 672], ymm0
	vmovups ymmword ptr [rbp - 704], ymm0
	vzeroupper
	call is_valid_pointer
	test eax, eax
	je .L4ce0
	cmp dword ptr [rbp - 48], 0
	je .L4ce0
	cmp r15d, 4095
	ja .L4ce0
	cmp dword ptr [rbp - 48], r15d
	ja .L4ce0
	cmp dword ptr [rbp - 48], 2048
	ja .L4ce0
	cmp dword ptr [rbp - 80], 0
	je .L4781
	mov rdi, qword ptr [rbp - 96]
	mov esi, r15d
	call find_highest_vertex_index
	shl eax, 2
	cmp eax, dword ptr [rbp - 80]
	ja .L4ce0
.L4781:
	mov rax, qword ptr [rip + flip_rotation_values]
	vmovss xmm2, dword ptr [rip + int_2408b8]
	vmovd xmm0, eax
	vmulss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	ja .L4ce0
	shr rax, 32
	mov dl, byte ptr [rbp - 64]
	mov qword ptr [rbp - 112], rbx
	mov rbx, qword ptr [rbp - 96]
	xor ecx, ecx
	mov qword ptr [rbp - 336], r14
	mov r13, qword ptr [rbp - 128]
	vmovd xmm1, eax
	mov cl, dl
	vinsertps xmm0, xmm0, xmm1, 54
	mov qword ptr [rbp - 328], rbx
	mov dword ptr [rbp - 320], r15d
	mov r15d, 32767
	mov rsi, r13
	mov dword ptr [rbp - 316], ecx
	and qword ptr [rbp - 312], 0
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovaps xmmword ptr [rbp - 304], xmm0
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 136], ecx
	vmovaps xmmword ptr [rbp - 256], xmm0
	movzx eax, word ptr [rbx + 2]
	and eax, r15d
	lea rdi, [r14 + 4*rax]
	call fill_missing_vector_parts
	call normalize_vector4
	movzx ebx, word ptr [rbx]
	lea rsi, [r13 + 16]
	vmovaps xmmword ptr [rbp - 64], xmm0
	and r15d, ebx
	lea r14, [r14 + 4*r15]
	mov r15, r13
	mov rdi, r14
	call fill_missing_vector_parts
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	call multiply_quaternions
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vmulps xmm1, xmm1, xmmword ptr [rip + block_240d20]
	call multiply_quaternions
	vmovaps xmmword ptr [rbp - 288], xmm0
	vxorps xmm0, xmm0, xmm0
	vblendps xmm0, xmm0, xmmword ptr [rbp - 96], 7
	mov qword ptr [rbp - 160], r12
	vmovaps xmmword ptr [rbp - 272], xmm0
	test bx, bx
	js .L4bf3
	movzx esi, bx
	lea rdi, [rbp - 336]
	call is_vertex_used_once
	test eax, eax
	je .L4bf3
	vmovaps xmm0, xmmword ptr [rbp - 96]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x79,0x21,0x05,0x1c,0xb9,0x23,0x00,0x30
.else
	.byte 0xc4,0xe3,0x79,0x21,0x05,0xa0,0xbc,0x23,0x00,0x30
.endif
	vmovaps xmmword ptr [rbp - 96], xmm0
	call was_quaternion_written_recently
	test eax, eax
	jne .L4c02
	vbroadcastss xmm1, dword ptr [rip + flip_pose_weight]
	vmovaps xmm0, xmmword ptr [rip + animations_block_241eb0]
	lea rbx, [rip + flip_pose_data]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x98,0x0d,0xc5,0xca,0x23,0x00
.else
	.byte 0xc4,0xe2,0x79,0x98,0x0d,0x2d,0xce,0x23,0x00
.endif
	vmovaps xmm0, xmmword ptr [rbp - 80]
	call rotate_vector_by_quaternion
	vmovaps xmm1, xmmword ptr [rip + animations_block_241eb0]
	vsubps xmm1, xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	call rotate_vector_by_quaternion
	vmovaps xmmword ptr [rbp - 256], xmm0
	vaddps xmm0, xmm0, xmmword ptr [rbp - 96]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x79,0x21,0x0d,0xb2,0xb8,0x23,0x00,0x30
.else
	.byte 0xc4,0xe3,0x79,0x21,0x0d,0x36,0xbc,0x23,0x00,0x30
.endif
	vmovlps qword ptr [r14], xmm0
	vextractps dword ptr [r14 + 8], xmm0, 2
	mov eax, dword ptr [rip + cloth_save_ring_index]
	lea ecx, [rax + 1]
	and eax, 127
	shl eax, 4
	mov dword ptr [rip + cloth_save_ring_index], ecx
	vmovaps xmmword ptr [rax + rbx + 48], xmm1
	jmp .L4c02
.L494e:
	mov r15d, dword ptr [rbx + 468]
.L4955:
	xor ebx, ebx
	xor r13d, r13d
.L495a:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L4379
	test r13d, r13d
	je .L4379
	cmp r15d, 4095
	ja .L4379
	cmp r13d, r15d
	ja .L4379
	cmp r13d, 2048
	ja .L4379
	cmp dword ptr [rbp - 80], 0
	je .L49b4
	mov rdi, qword ptr [rbp - 96]
	mov esi, r15d
	call find_highest_vertex_index
	shl eax, 2
	cmp eax, dword ptr [rbp - 80]
	ja .L4379
.L49b4:
	mov rdi, rbx
	mov esi, r13d
	call build_body_bone_table
	test eax, eax
	je .L4379
	mov al, byte ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 96]
	xor ecx, ecx
	lea rdi, [rbp - 704]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rdi + 64], ymm0
	vmovups ymmword ptr [rdi + 16], ymm0
	vmovups ymmword ptr [rdi + 48], ymm0
	mov qword ptr [rdi], r14
	mov cl, al
	mov qword ptr [rdi + 8], rdx
	mov dword ptr [rdi + 16], r15d
	mov dword ptr [rdi + 20], ecx
	vzeroupper
	call check_bone_vertex_coverage
	test r12d, r12d
	je .L4e35
	xor eax, eax
	lea rcx, [rip + dive_pose_state]
.L4a14:
	cmp rax, 55
	ja .L4e9f
	mov dl, byte ptr [rax + rcx + 299]
	and dl, byte ptr [rax + rcx + 298]
	test byte ptr [rax + rcx + 300], dl
	lea rax, [rax + 28]
	jne .L4a14
	inc dword ptr [rip + int_2cdb68]
	jmp .L4379
.L4a44:
	mov r15d, dword ptr [rbx + 468]
	xor r13d, r13d
	mov dword ptr [rbp - 128], 0
	jmp .L4a64
.L4a57:
	xor r13d, r13d
	mov dword ptr [rbp - 128], 0
	mov rbx, rax
.L4a64:
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L4379
	cmp dword ptr [rbp - 128], 0
	je .L4379
	cmp r15d, 4095
	ja .L4379
	cmp dword ptr [rbp - 128], r15d
	ja .L4379
	cmp dword ptr [rbp - 128], 2048
	ja .L4379
	cmp dword ptr [rbp - 80], 0
	je .L4ac0
	mov rdi, qword ptr [rbp - 96]
	mov esi, r15d
	call find_highest_vertex_index
	shl eax, 2
	cmp eax, dword ptr [rbp - 80]
	ja .L4379
.L4ac0:
	mov esi, dword ptr [rbp - 128]
	mov rdi, r13
	call build_body_bone_table
	test eax, eax
	je .L4379
	mov al, byte ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 96]
	xor ecx, ecx
	lea rdi, [rbp - 704]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 48], r13
	mov qword ptr [rbp - 112], rbx
	vmovups ymmword ptr [rdi + 64], ymm0
	vmovups ymmword ptr [rdi + 16], ymm0
	vmovups ymmword ptr [rdi + 48], ymm0
	mov qword ptr [rdi], r14
	mov cl, al
	mov qword ptr [rdi + 8], rdx
	mov dword ptr [rdi + 16], r15d
	mov dword ptr [rdi + 20], ecx
	vzeroupper
	call check_bone_vertex_coverage
	push -28
	pop r15
	lea rax, [rbp - 336]
	mov r13d, 832
	lea rdx, [rip + dive_pose_state]
	mov qword ptr [rbp - 136], rax
.L4b35:
	test r15, r15
	je .L4dd5
	cmp byte ptr [r15 + rdx + 354], 0
	je .L4be7
	movsx rax, word ptr [rdx + 2*r15 + 298]
	mov rcx, qword ptr [rbp - 96]
	lea rsi, [rdx + r13]
	lea rdi, [rbp - 336]
	imul rax, rax, 10
	movzx ebx, word ptr [rcx + rax + 2]
	lea rax, [rip + long_2c9180]
	lea rax, [r13 + rax - 480]
	mov qword ptr [rbp - 64], rax
	and ebx, 32767
	vmovups xmm0, xmmword ptr [r14 + 4*rbx]
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovaps xmmword ptr [rbp - 336], xmm0
	push 16
	pop rdx
	call memcmp
	test eax, eax
	je .L4bb5
	vmovaps xmm0, xmmword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 64]
	vmovaps xmmword ptr [rax], xmm0
	jmp .L4be0
.L4bb5:
	mov rax, qword ptr [rbp - 64]
	vmovaps xmm0, xmmword ptr [rax]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L4be0
	mov rcx, qword ptr [rbp - 64]
	lea rax, [r14 + 4*rbx]
	vmovups xmm0, xmmword ptr [rcx]
	vmovups xmmword ptr [rax], xmm0
.L4be0:
	lea rdx, [rip + dive_pose_state]
.L4be7:
	inc r15
	add r13, 16
	jmp .L4b35
.L4bf3:
	mov eax, dword ptr [rbp - 136]
	xor eax, 1
	add dword ptr [rip + flip_hip_frame_count], eax
.L4c02:
	mov eax, dword ptr [rbp - 48]
	mov qword ptr [rbp - 80], rax
	push 1
	pop r12
.L4c0d:
	cmp r12, qword ptr [rbp - 80]
	jae .L4cab
	imul rax, r12, 80
	movsx ebx, word ptr [r15 + rax + 70]
	lea r13, [r15 + rax]
	push 1
	pop rax
	mov rcx, r12
	shlx eax, eax, r12d
	lea r15, [rip + animations_data_265a44]
	xor r14d, r14d
	shr rcx, 5
	mov dword ptr [rbp - 64], eax
	mov qword ptr [rbp - 96], rcx
.L4c45:
	cmp r14, 19
	je .L4c9f
	test bx, bx
	mov edx, dword ptr [r13 + 28]
	setne al
	cmp r14, 2
	setb cl
	cmp edx, dword ptr [r15 - 4]
	jne .L4c96
	and cl, al
	jne .L4c96
	mov eax, dword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 96]
	mov r8d, 0
	lea rdi, [rbp - 336]
	mov esi, r12d
	mov rdx, r13
	or dword ptr [rbp + 4*rcx - 704], eax
	cmp r14, 2
	mov ecx, ebx
	cmovae r8, r15
	call flip_cloth_vertex_pair
.L4c96:
	inc r14
	add r15, 16
	jmp .L4c45
.L4c9f:
	mov r15, qword ptr [rbp - 128]
	inc r12
	jmp .L4c0d
.L4cab:
	xor ebx, ebx
	cmp dword ptr [rbp - 160], 0
	mov rsi, qword ptr [rbp - 112]
	mov ecx, dword ptr [rbp - 48]
	lea rdi, [rbp - 336]
	lea r8, [rbp - 704]
	mov rdx, r15
	sete bl
	call apply_pose_to_cloth_pieces
	lea rax, [rip + flip_pose_data]
	lock
	inc dword ptr [rax + 4*rbx + 32]
.L4ce0:
	mov dword ptr [rip + animations_int_2ce068], 0
	jmp .L4221
.L4cef:
	mov ecx, dword ptr [r13 + r15 - 47656]
.L4cf7:
	mov dword ptr [r13 + r15 - 47640], eax
	mov dword ptr [r13 + r15 - 47636], ecx
	and qword ptr [r13 + r15 - 47480], 0
	mov byte ptr [r13 + r15 - 47612], 0
	and dword ptr [r13 + r15 - 47620], 0
	and dword ptr [r13 + r15 - 47632], 0
	lea eax, [rdi - 1]
	mov dword ptr [r13 + r15 - 47624], eax
.L4d36:
	xor ebx, ebx
	cmp qword ptr [r13 + r15 - 47672], 0
	mov qword ptr [rbp - 48], r13
	je .L5511
	mov rax, qword ptr [rbp - 112]
	mov ecx, dword ptr [rax + 468]
	lea eax, [rcx - 4096]
	cmp eax, 4294963201
	jb .L5511
	mov qword ptr [rbp - 208], rcx
	mov qword ptr [rbp - 136], rdi
	test r12d, r12d
	je .L54fb
	lea rax, [r13 + r15 - 4096]
	mov qword ptr [rbp - 160], r12
	mov qword ptr [rbp - 64], r14
	mov ebx, dword ptr [rax - 43536]
	mov qword ptr [rbp - 184], rax
	test rbx, rbx
	je .L50c3
	mov rcx, qword ptr [rbp - 184]
	mov r14, qword ptr [rbp - 64]
	mov rax, rbx
.L4db4:
	sub rax, 1
	jb .L54a9
	mov edx, dword ptr [rcx - 4096]
	mov edx, dword ptr [r14 + 4*rdx]
	cmp edx, dword ptr [rcx]
	lea rcx, [rcx + 4]
	je .L4db4
	jmp .L50e2
.L4dd5:
	test r12d, r12d
	je .L5030
	mov rax, qword ptr [rbp - 48]
	cmp qword ptr [rip + long_2c94a8], rax
	je .L562b
	mov rax, qword ptr [rbp - 48]
	mov edx, dword ptr [rbp - 128]
	mov qword ptr [rip + long_2c94a8], rax
	or word ptr [rip + animations_short_2c94b0], -1
	lea rsi, [rax + 108]
	mov ax, 65535
	mov ecx, dword ptr [rip + int_2c94a4]
	push 1
	pop rdi
.L4e16:
	cmp rdi, rdx
	jae .L5632
	cmp dword ptr [rsi], ecx
	jne .L4e2c
	mov eax, edi
	mov word ptr [rip + animations_short_2c94b0], di
.L4e2c:
	inc rdi
	add rsi, 80
	jmp .L4e16
.L4e35:
	mov esi, dword ptr [rip + body_pose_apply_count]
	mov rdi, qword ptr [rbp - 96]
	xor eax, eax
	lea rcx, [rip + dive_pose_state]
	xor edx, edx
.L4e4a:
	test esi, esi
	je .L4e94
	cmp rdx, 56
	jae .L4e94
	cmp byte ptr [rdx + rcx + 298], 0
	je .L4e8b
	movsx rsi, word ptr [rcx + 2*rdx + 186]
	vmovups xmm0, xmmword ptr [rcx + 2*rax + 384]
	imul rsi, rsi, 10
	movzx esi, word ptr [rdi + rsi + 2]
	and esi, 32767
	vmovups xmmword ptr [r14 + 4*rsi], xmm0
	mov esi, dword ptr [rip + body_pose_apply_count]
.L4e8b:
	inc rdx
	add rax, 8
	jmp .L4e4a
.L4e94:
	inc dword ptr [rip + int_2cdb64]
	jmp .L4379
.L4e9f:
	movsx edx, word ptr [rip + root_bone_index]
	lea r14, [rbp - 704]
	lea r15, [rbp - 336]
	lea r12, [rbp - 416]
	mov rsi, rbx
	mov rdi, r14
	mov rcx, r15
	mov r8, r12
	call accumulate_parent_bone_transform
	vmovaps xmm0, xmmword ptr [r15]
	vmovaps xmm1, xmmword ptr [rip + body_base_rotation]
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmm1, xmm0
	vmovss xmm2, dword ptr [rip + animations_data_2cdb70]
	vmovaps xmm0, xmmword ptr [rip + block_2414b0]
	call slerp_quaternions
	vmovaps xmm1, xmmword ptr [rip + block_2cdb90]
	vmovaps xmmword ptr [rbp - 128], xmm0
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmm1, xmmword ptr [rip + block_2cdb80]
	vmovaps xmm0, xmmword ptr [rbp - 128]
	call rotate_vector_by_quaternion
	vaddps xmm0, xmm0, xmmword ptr [r12]
	lea r15, [rip + block_2cdbe0]
	xor r13d, r13d
	vmovaps xmmword ptr [rbp - 80], xmm0
.L4f3f:
	cmp r13, 2
	je .L5025
	vmovaps xmm1, xmmword ptr [r15 - 64]
	vmovaps xmm0, xmmword ptr [rbp - 64]
	call multiply_quaternions
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovaps xmm1, xmmword ptr [r15 - 32]
	vmovaps xmm0, xmmword ptr [rbp - 64]
	call rotate_vector_by_quaternion
	vaddps xmm0, xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm1, xmmword ptr [r15]
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 128]
	call rotate_vector_by_quaternion
	vmovaps xmm2, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovaps xmm1, xmmword ptr [rbp - 112]
	mov rdi, r14
	mov rsi, rbx
	mov edx, r13d
	call turn_leg_bones_for_flip
	test r13, r13
	jne .L5019
	movsx edx, word ptr [rip + animations_data_2cdc0e]
	mov rdi, r14
	mov rsi, rbx
	lea rcx, [rbp - 336]
	mov r8, r12
	call accumulate_parent_bone_transform
	vmovaps xmm1, xmmword ptr [rip + block_240d20]
	vmovaps xmm0, xmmword ptr [rbp - 336]
	vmulps xmm1, xmm1, xmmword ptr [rip + block_2cdba0]
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmm1, xmmword ptr [rip + block_2cdbc0]
	vmovaps xmmword ptr [rbp - 336], xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	call rotate_vector_by_quaternion
	vmovaps xmm1, xmmword ptr [rbp - 416]
	vsubps xmm0, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovaps xmmword ptr [rbp - 416], xmm0
.L5019:
	inc r13
	add r15, 16
	jmp .L4f3f
.L5025:
	inc dword ptr [rip + body_pose_apply_count]
	jmp .L4379
.L5030:
	mov edx, dword ptr [rip + cloth_pose_apply_count]
	mov r8, qword ptr [rbp - 96]
	mov eax, 326
	mov ecx, 832
	vxorps xmm0, xmm0, xmm0
	lea r9, [rip + dive_pose_state]
.L504f:
	test edx, edx
	je .L50b8
	lea rsi, [rax - 298]
	cmp rsi, 56
	jae .L50b8
	cmp byte ptr [rax + r9], 0
	je .L50af
	xor edi, edi
	cmp rsi, 37
	lea rsi, [rip + long_2c9180]
	setb dil
	vmovss xmm1, dword ptr [rsi + 4*rdi + 24]
	vucomiss xmm1, xmm0
	jbe .L50af
	movsx rdx, word ptr [r9 + 2*rax - 410]
	vmovups xmm1, xmmword ptr [rcx + r9]
	imul rdx, rdx, 10
	movzx edx, word ptr [r8 + rdx + 2]
	and edx, 32767
	vmovups xmmword ptr [r14 + 4*rdx], xmm1
	mov edx, dword ptr [rip + cloth_pose_apply_count]
.L50af:
	inc rax
	add rcx, 16
	jmp .L504f
.L50b8:
	inc dword ptr [rip + int_2c9190]
	jmp .L4379
.L50c3:
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 136]
	mov r14, qword ptr [rbp - 64]
	xor ebx, ebx
	cmp dword ptr [rax + r15 - 47624], ecx
	je .L54a9
.L50e2:
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 136]
	lea rax, [rax + r15 - 47680]
	mov dword ptr [rax + 56], ecx
	cmp rax, qword ptr [rip + loaded_emotes_data]
	jne .L5108
	or dword ptr [rip + animations_int_2ce894], 8
.L5108:
	mov rdi, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 208]
	call find_highest_vertex_index
	mov r14d, eax
	xor eax, eax
	xor ecx, ecx
	xor r13d, r13d
	push 1
	pop r9
.L5126:
	test r13, r13
	jne .L5178
	cmp ecx, 65535
	ja .L5178
	xor edx, edx
	xor esi, esi
	xor r13d, r13d
.L513a:
	test r13, r13
	jne .L5174
	cmp rsi, 4
	jae .L5174
	mov rdi, qword ptr [rip + emote_frame_memory]
	mov r8d, r9d
	xchg dword ptr [rdi + rdx + 277168], r8d
	mov r13, qword ptr [rip + emote_frame_memory]
	add r13, rdx
	test r8d, r8d
	cmovne r13, rax
	inc rsi
	add rdx, 408272
	jmp .L513a
.L5174:
	inc ecx
	jmp .L5126
.L5178:
	test r13, r13
	je .L59e6
	mov rax, qword ptr [rbp - 48]
	mov ecx, 39264
	mov rdi, r13
	xor ebx, ebx
	mov edx, 0
	lea rax, [rax + r15 - 47520]
	mov rsi, rax
	mov r12, rax
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	vmovups ymm0, ymmword ptr [rax + 39264]
	vmovups ymm1, ymmword ptr [rax + 39296]
	vmovups ymmword ptr [r13 + 39296], ymm1
	vmovups ymmword ptr [r13 + 39264], ymm0
	cmp r14d, 32772
	ja .L522b
	mov rcx, qword ptr [rbp - 48]
	lea rax, [r13 + 277184]
	vmovss xmm0, dword ptr [rcx + r15 - 47648]
	vmovss xmm1, dword ptr [rcx + r15 - 47644]
	mov rsi, qword ptr [rcx + r15 - 47672]
	mov r10d, dword ptr [rcx + r15 - 47652]
	sub rsp, 8
	mov rdx, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 96]
	mov r9, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 208]
	mov rdi, r13
	push r10
	push r14
	push rax
	vzeroupper
	call apply_emote_to_drawable_mesh
	add rsp, 32
	mov edx, eax
.L522b:
	mov ecx, 39264
	mov rdi, r12
	mov rsi, r13
	mov eax, r14d
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	lea rcx, [r13 + 39264]
	vmovups ymm0, ymmword ptr [rcx]
	vmovups ymm1, ymmword ptr [rcx + 32]
	xor ecx, ecx
	vmovups ymmword ptr [r12 + 39296], ymm1
	vmovups ymmword ptr [r12 + 39264], ymm0
	push 1
	pop rdi
	mov r8, qword ptr [rbp - 64]
.L5268:
	test edx, edx
	je .L52bb
	cmp rcx, rax
	jae .L52bb
	mov edx, dword ptr [r13 + 4*rcx + 277184]
	cmp edx, dword ptr [r8 + 4*rcx]
	je .L52b4
	cmp ebx, 1024
	jne .L5290
	mov ebx, 1024
	xor edx, edx
	jmp .L52b6
.L5290:
	mov rsi, qword ptr [rbp - 48]
	mov edx, ebx
	inc ebx
	lea rdx, [rsi + 4*rdx]
	mov dword ptr [r15 + rdx - 8192], ecx
	mov esi, dword ptr [r13 + 4*rcx + 277184]
	mov dword ptr [r15 + rdx - 4096], esi
.L52b4:
	mov edx, edi
.L52b6:
	inc rcx
	jmp .L5268
.L52bb:
	mov dword ptr [r13 + 277168], 0
	test edx, edx
	mov rax, qword ptr [rbp - 48]
	cmovne edx, ebx
	mov dword ptr [rbp - 208], edx
	mov dword ptr [rax + r15 - 47632], edx
	je .L59ef
	mov rcx, qword ptr [rbp - 48]
	mov eax, dword ptr [rcx + r15 - 47468]
	mov dword ptr [rcx + r15 - 47616], eax
	lock
	inc dword ptr [rip + animations_int_2ce8a0]
	vmovss xmm0, dword ptr [rcx + r15 - 47648]
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jb .L5336
	mov rax, qword ptr [rbp - 48]
	cmp byte ptr [rax + r15 - 47612], 0
	jne .L5336
	mov rax, qword ptr [rbp - 48]
	mov byte ptr [rax + r15 - 47612], 1
	inc dword ptr [rax + r15 - 47608]
.L5336:
	mov rsi, qword ptr [rbp - 48]
	mov ecx, 1000
	xor edx, edx
	mov eax, dword ptr [rsi + r15 - 47652]
	imul rax, rax, 30
	div rcx
	mov r13, qword ptr [rsi + r15 - 47672]
	mov r8d, dword ptr [r13 + 20]
	mov esi, dword ptr [r13 + 12]
	mov edi, dword ptr [r13 + 24]
	mov r9d, esi
	mov rcx, rax
	xor eax, eax
	test r8d, r8d
	setne dl
	sub ecx, esi
	setae r10b
	sub r9d, edi
	seta r11b
	and r11b, dl
	and r11b, r10b
	cmp r11b, 1
	jne .L5394
	mov eax, ecx
	xor edx, edx
	div r9d
	inc eax
.L5394:
	mov rcx, qword ptr [rbp - 48]
	cmp eax, dword ptr [rcx + r15 - 47620]
	je .L54a5
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [rcx + r15 - 47620], eax
	test eax, eax
	je .L54a5
	mov rcx, qword ptr [rbp - 48]
	test r8d, r8d
	vxorps xmm1, xmm1, xmm1
	lea edx, [rdi + 45]
	mov r14, qword ptr [rbp - 64]
	sete al
	dec esi
	vmovss xmm0, dword ptr [rcx + r15 - 47644]
	vucomiss xmm0, xmm1
	seta cl
	cmp esi, edx
	setb dl
	or dl, al
	or dl, cl
	jne .L54a9
	mov r12d, dword ptr [r13 + 16]
	imul ecx, esi, 267
	imul ebx, edi, 267
	mov qword ptr [rbp - 176], rcx
	shl r12, 5
	lea rax, [r13 + r12]
	vmovsd xmm0, qword ptr [rax + 4*rcx + 68]
	vmovsd xmm1, qword ptr [rax + 4*rbx + 68]
	vinsertps xmm0, xmm0, dword ptr [rax + 4*rcx + 76], 40
	vinsertps xmm1, xmm1, dword ptr [rax + 4*rbx + 76], 40
	vsubps xmm0, xmm0, xmm1
	vmovaps xmm1, xmm0
	vzeroupper
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_2403c8]
	ja .L5491
	mov rax, qword ptr [rbp - 176]
	lea r14, [r12 + 4*rbx]
	add r14, r13
	lea rbx, [r12 + 4*rax]
	add rbx, r13
	push 80
	pop rax
.L545f:
	lea r13, [rax + 16]
	cmp r13, 1152
	je .L549d
	vmovups xmm0, xmmword ptr [rbx + rax]
	vmovups xmm1, xmmword ptr [r14 + rax]
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + animations_int_2404e0]
	vmulss xmm0, xmm0, xmm0
	mov rax, r13
	vucomiss xmm1, xmm0
	jbe .L545f
.L5491:
	mov rax, qword ptr [rbp - 48]
	inc dword ptr [rax + r15 - 47608]
.L549d:
	mov eax, dword ptr [rbp - 208]
	mov ebx, eax
.L54a5:
	mov r14, qword ptr [rbp - 64]
.L54a9:
	mov r13, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 184]
	xor eax, eax
.L54b6:
	mov ecx, ebx
	cmp rax, rcx
	jae .L54da
	mov ecx, dword ptr [rsi]
	mov edx, dword ptr [rsi - 4096]
	inc rax
	add rsi, 4
	mov dword ptr [r14 + 4*rdx], ecx
	mov ebx, dword ptr [r13 + r15 - 47632]
	jmp .L54b6
.L54da:
	mov rax, qword ptr [rbp - 136]
	mov dword ptr [r13 + r15 - 47628], eax
	lock
	inc dword ptr [rip + animations_int_2ce8a4]
	mov rsi, qword ptr [rbp - 128]
	mov r12, qword ptr [rbp - 160]
.L54fb:
	lea rdi, [r13 + r15 - 47608]
	vzeroupper
	call track_posed_cloth_object
	mov rdx, qword ptr [rbp - 80]
	mov ebx, eax
.L5511:
	test r12d, r12d
	je .L5558
.L5516:
	test edx, edx
	je .L5543
	mov rax, qword ptr [rbp - 112]
	mov r13d, dword ptr [rax + 468]
.L5525:
	mov rdi, qword ptr [rbp - 96]
	mov esi, r13d
	vzeroupper
	call find_highest_vertex_index
	shl eax, 2
	cmp eax, dword ptr [rbp - 80]
	jbe .L5543
	lock
	inc dword ptr [rip + animations_int_2ce8b4]
.L5543:
	mov r13, qword ptr [rbp - 48]
.L5547:
	mov dword ptr [r13 + r15 - 47664], 0
	jmp .L4223
.L5558:
	cmp dword ptr [rip + animations_int_2c9054], 0
	je .L5516
	mov rax, qword ptr [rbp - 48]
	cmp qword ptr [rax + r15 - 47672], 0
	je .L5516
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rax + r15 - 47632], 0
	je .L5516
	mov rax, qword ptr [rbp - 112]
	mov rdi, qword ptr [rbp - 96]
	mov r13d, dword ptr [rax + 468]
	mov esi, r13d
	vzeroupper
	call find_highest_vertex_index
	mov rdx, qword ptr [rbp - 80]
	lock
	inc dword ptr [rip + animations_int_2d101c]
	cmp eax, 32772
	ja .L5516
	mov r11, rax
	test edx, edx
	je .L55c7
	lea eax, [4*r11]
	cmp eax, dword ptr [rbp - 80]
	ja .L5525
.L55c7:
	xor eax, eax
	push 1
	pop rcx
	xor edx, edx
	xor r12d, r12d
.L55d1:
	test r12, r12
	jne .L5a19
	cmp edx, 65535
	ja .L5a19
	xor esi, esi
	xor edi, edi
	xor r12d, r12d
.L55ed:
	test r12, r12
	jne .L5627
	cmp rdi, 4
	jae .L5627
	mov r8, qword ptr [rip + emote_frame_memory]
	mov r9d, ecx
	xchg dword ptr [r8 + rsi + 277168], r9d
	mov r12, qword ptr [rip + emote_frame_memory]
	add r12, rsi
	test r9d, r9d
	cmovne r12, rax
	inc rdi
	add rsi, 408272
	jmp .L55ed
.L5627:
	inc edx
	jmp .L55d1
.L562b:
	movzx eax, word ptr [rip + animations_short_2c94b0]
.L5632:
	test ax, ax
	js .L56af
	mov al, byte ptr [rip + animations_byte_2cdc97]
	and al, byte ptr [rip + animations_byte_2cdc96]
	test byte ptr [rip + animations_byte_2cdc98], al
	je .L56af
	vmovss xmm0, dword ptr [rip + body_pose_blend_weights]
	vmovss dword ptr [rbp - 96], xmm0
	push 104
	pop r14
	vmovss xmm0, dword ptr [rip + animations_data_2cdb78]
	mov r13, qword ptr [rbp - 48]
	lea rbx, [rbp - 704]
	lea rax, [rip + dive_pose_state]
	vmovss dword ptr [rbp - 80], xmm0
.L567b:
	cmp r14, 160
	je .L56ba
	movsx edx, word ptr [r14 + rax + 138]
	test edx, edx
	jle .L56a9
	mov rdi, rbx
	mov rsi, r13
	call read_bone_rotation
	lea rax, [rip + dive_pose_state]
	vmovaps xmmword ptr [rax + 8*r14], xmm0
.L56a9:
	add r14, 2
	jmp .L567b
.L56af:
	inc dword ptr [rip + int_2c9194]
	jmp .L4379
.L56ba:
	vmovss xmm0, dword ptr [rip + int_2c9198]
	vmovss dword ptr [rip + body_pose_blend_weights], xmm0
	push 9
	pop r12
	push 37
	pop rbx
	xor r14d, r14d
	vxorps xmm1, xmm1, xmm1
.L56d8:
	cmp r12, 27
	ja .L579c
	vucomiss xmm0, xmm1
	jbe .L579c
	movsx r15d, word ptr [r14 + rax + 204]
	test r15d, r15d
	jle .L578e
	cmp word ptr [r14 + rax + 260], 0
	jle .L578e
	cmp dword ptr [rip + int_2c91a0], 0
	jne .L5742
	lea rax, [rip + long_2c9180]
	vmovaps xmm0, xmmword ptr [rax + 8*r14 + 48]
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	call dot_product_4d
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	vmovaps xmm0, xmmword ptr [rbp - 64]
	ja .L576a
.L5742:
	lea rdi, [rbp - 704]
	mov rsi, r13
	mov edx, r15d
	call read_bone_rotation
	vmulps xmm0, xmm0, xmmword ptr [rip + block_241b20]
	lea rax, [rip + long_2c9180]
	vmovaps xmmword ptr [rax + 8*r14 + 48], xmm0
.L576a:
	lea rdi, [rbp - 704]
	mov rsi, r13
	mov edx, ebx
	call write_bone_rotation
	vmovss xmm0, dword ptr [rip + body_pose_blend_weights]
	lea rax, [rip + dive_pose_state]
	vxorps xmm1, xmm1, xmm1
.L578e:
	inc r12
	add r14, 2
	inc ebx
	jmp .L56d8
.L579c:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 288], ymm0
	vmovups ymmword ptr [rbp - 304], ymm0
	vmovups ymmword ptr [rbp - 336], ymm0
	vxorps xmm0, xmm0, xmm0
	mov eax, dword ptr [GAME_EB99610]
	vmovss xmm1, dword ptr [rip + int_2c919c]
	mov dword ptr [rbp - 336], eax
	vucomiss xmm1, xmm0
	vmovss dword ptr [rbp - 64], xmm1
	jbe .L5f46
	mov rdi, qword ptr [rbp - 112]
	lea rdx, [rbp - 448]
	lea rcx, [rbp - 784]
	xor esi, esi
	vzeroupper
	call read_parent_bone_transform
	test eax, eax
	je .L5f46
	movsx r15d, word ptr [rip + body_bone_indices]
	mov rdi, qword ptr [rbp - 112]
	lea rdx, [rbp - 368]
	lea rcx, [rbp - 416]
	mov esi, r15d
	call read_parent_bone_transform
	test eax, eax
	je .L5f46
	movsx r12d, word ptr [rip + animations_short_2cdc42]
	mov rdi, qword ptr [rbp - 112]
	lea rcx, [rbp - 400]
	lea rdx, [rbp - 368]
	mov esi, r12d
	call read_parent_bone_transform
	test eax, eax
	je .L5f46
	movsx esi, word ptr [rip + animations_data_2cdc0c]
	mov rdi, qword ptr [rbp - 112]
	lea rcx, [rbp - 288]
	lea rdx, [rbp - 368]
	mov dword ptr [rbp - 128], esi
	call read_parent_bone_transform
	test eax, eax
	je .L5f46
	movsx esi, word ptr [rip + animations_data_2cdc0e]
	mov rdi, qword ptr [rbp - 112]
	lea rdx, [rbp - 304]
	lea rcx, [rbp - 320]
	mov dword ptr [rbp - 184], esi
	call read_parent_bone_transform
	test eax, eax
	je .L5f46
	movsx esi, word ptr [rip + animations_short_2c94b0]
	mov rdi, qword ptr [rbp - 112]
	lea rdx, [rbp - 368]
	lea rcx, [rbp - 768]
	call read_parent_bone_transform
	test eax, eax
	je .L5f46
	vmovaps xmm0, xmmword ptr [rbp - 416]
	vbroadcastss xmm1, dword ptr [rip + int_240138]
	mov r13, qword ptr [rbp - 48]
	lea r14, [rbp - 704]
	lea rbx, [rbp - 720]
	lea r8, [rbp - 752]
	mov edx, r15d
	mov rdi, r14
	mov rcx, rbx
	mov rsi, r13
	vmovaps xmmword ptr [rbp - 240], xmm0
	vaddps xmm0, xmm0, xmmword ptr [rbp - 400]
	vmulps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 352], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 448]
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	vmovaps xmmword ptr [rbp - 160], xmm0
	call accumulate_parent_bone_transform
	lea r15, [rbp - 736]
	mov rdi, r14
	mov rsi, r13
	mov edx, r12d
	mov rcx, rbx
	mov r8, r15
	call accumulate_parent_bone_transform
	vmovaps xmm0, xmmword ptr [r15]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovaps xmmword ptr [rbp - 208], xmm0
	vaddps xmm0, xmm0, xmmword ptr [r15 - 16]
	vmovaps xmmword ptr [rbp - 384], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 368]
	call rotate_vector_by_quaternion
	vmovaps xmm1, xmm0
	vmovdqa xmm0, xmmword ptr [rbp - 160]
	call rotate_vector_by_quaternion
	vmovdqa xmmword ptr [rbp - 432], xmm0
	vmovq xmm0, xmm0
	vmovdqa xmm1, xmm0
	vmovdqa xmmword ptr [rbp - 112], xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_2403c8]
	jbe .L5b1d
	vmovdqa xmm0, xmmword ptr [rbp - 112]
	call normalize_vector4
	vmovdqa xmm1, xmm0
	vmovsd xmm0, qword ptr [rip + block_242250]
	call get_rotation_between_vectors
	jmp .L5b25
.L59e6:
	lock
	inc dword ptr [rip + int_2ce8b0]
	jmp .L59fc
.L59ef:
	mov rax, qword ptr [rbp - 48]
	and dword ptr [rax + r15 - 47616], 0
.L59fc:
	lock
	inc dword ptr [rip + animations_int_2ce8a8]
	xor ebx, ebx
	mov rdx, qword ptr [rbp - 80]
	mov r14, qword ptr [rbp - 64]
	mov r12, qword ptr [rbp - 160]
	jmp .L5511
.L5a19:
	mov rdx, qword ptr [rbp - 80]
	test r12, r12
	je .L5516
	mov rax, qword ptr [rbp - 48]
	mov ecx, 39264
	mov rdi, r12
	mov r9, r14
	lea rax, [rax + r15 - 47520]
	mov rsi, rax
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	vmovups ymm0, ymmword ptr [rax + 39264]
	vmovups ymm1, ymmword ptr [rax + 39296]
	vmovups ymmword ptr [r12 + 39296], ymm1
	vmovups ymmword ptr [r12 + 39264], ymm0
	mov byte ptr [r12 + 277155], 1
	vmovss xmm0, dword ptr [rax - 128]
	vmovss xmm1, dword ptr [rax - 124]
	mov rsi, qword ptr [rax - 152]
	mov r10d, dword ptr [rax - 132]
	sub rsp, 8
	mov rdx, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 96]
	mov rdi, r12
	mov r8d, r13d
	push r10
	mov qword ptr [rbp - 64], r11
	push r11
	lea rax, [r12 + 277184]
	mov r13, rax
	push rax
	vzeroupper
	call apply_emote_to_drawable_mesh
	add rsp, 32
	mov edx, dword ptr [rbp - 64]
	xor ecx, ecx
	xor esi, esi
	mov byte ptr [r12 + 277155], 0
.L5ac9:
	test eax, eax
	je .L5ae8
	cmp rsi, rdx
	jae .L5ae8
	mov edi, dword ptr [r13 + 4*rsi]
	cmp edi, dword ptr [r14 + 4*rsi]
	je .L5ae3
	inc ecx
	mov dword ptr [r14 + 4*rsi], edi
.L5ae3:
	inc rsi
	jmp .L5ac9
.L5ae8:
	xor edx, edx
	test eax, eax
	mov dword ptr [r12 + 277168], 0
	lea rsi, [rip + animations_data_2d1010]
	sete dl
	lock
	inc dword ptr [rsi + 4*rdx]
	mov rdx, qword ptr [rbp - 80]
	test eax, eax
	je .L5516
	mov dword ptr [rip + animations_int_2d1018], ecx
	jmp .L5516
.L5b1d:
	vmovaps xmm0, xmmword ptr [rip + block_2414b0]
.L5b25:
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	vmovaps xmmword ptr [rbp - 176], xmm0
	call multiply_quaternions
	vmovaps xmmword ptr [rbp - 160], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 320]
	vmovaps xmmword ptr [rbp - 224], xmm0
	vsubps xmm0, xmm0, xmmword ptr [rbp - 240]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vsqrtss xmm0, xmm0, xmm0
	vbroadcastss xmm1, dword ptr [rip + int_24022c]
	vmovss dword ptr [rbp - 332], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 240]
	vaddps xmm0, xmm0, xmmword ptr [rbp - 224]
	vfmadd213ps xmm1, xmm0, xmmword ptr [rbp - 288]
	vmovaps xmm0, xmmword ptr [rbp - 160]
	call rotate_vector_by_quaternion
	vmovaps xmmword ptr [rbp - 288], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 224]
	vsubps xmm1, xmm0, xmmword ptr [rbp - 352]
	vmovaps xmm0, xmmword ptr [rbp - 160]
	call rotate_vector_by_quaternion
	vmovaps xmmword ptr [rbp - 240], xmm0
	vmovaps xmmword ptr [rbp - 320], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vmovaps xmm1, xmmword ptr [rbp - 432]
	call rotate_vector_by_quaternion
	vmovaps xmmword ptr [rbp - 272], xmm0
	vmovaps xmmword ptr [rbp - 224], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmovaps xmm1, xmmword ptr [rbp - 304]
	call multiply_quaternions
	mov eax, dword ptr [rip + animations_int_2c94b8]
	vmovaps xmmword ptr [rbp - 304], xmm0
	lea rdx, [rip + long_2c9180]
	vmovaps xmm3, xmm0
	mov ecx, eax
	and ecx, 15
	imul rcx, rcx, 80
	mov edx, dword ptr [rcx + rdx + 832]
	mov ecx, dword ptr [rbp - 336]
	cmp edx, ecx
	jne .L5c56
	mov ecx, edx
	jmp .L5ca1
.L5c56:
	vmovups ymm0, ymmword ptr [rbp - 336]
	vmovups ymm1, ymmword ptr [rbp - 304]
	vmovups ymm2, ymmword ptr [rbp - 288]
	inc eax
	lea rsi, [rip + long_2c9180]
	mov edx, eax
	mov dword ptr [rip + animations_int_2c94b8], eax
	and edx, 15
	imul rdx, rdx, 80
	vmovups ymmword ptr [rdx + rsi + 880], ymm2
	vmovups ymmword ptr [rdx + rsi + 864], ymm1
	vmovups ymmword ptr [rdx + rsi + 832], ymm0
.L5ca1:
	vbroadcastss xmm0, dword ptr [rip + int_240138]
	mov edx, dword ptr [rip + int_2c94b4]
	xor esi, esi
	lea r9, [rip + long_2c9180]
	vmulps xmm0, xmm0, xmmword ptr [rbp - 384]
	vmovaps xmmword ptr [rbp - 384], xmm0
.L5cc9:
	cmp esi, -16
	je .L5d2d
	lea edi, [rax + rsi]
	dec esi
	and edi, 15
	imul r8, rdi, 80
	mov edi, ecx
	sub edi, dword ptr [r8 + r9 + 832]
	cmp edi, edx
	jb .L5cc9
	lea rax, [rip + long_2c9180]
	add edx, 100
	lea rcx, [rbp - 336]
	lea rax, [r8 + rax + 832]
	cmp edi, edx
	cmovb rcx, rax
	vmovaps xmm0, xmmword ptr [rcx + 16]
	vmovaps xmm3, xmmword ptr [rcx + 32]
	vmovaps xmm1, xmmword ptr [rcx + 64]
	mov qword ptr [rbp - 136], rcx
	vmovaps xmmword ptr [rbp - 240], xmm0
	vmovaps xmmword ptr [rbp - 224], xmm1
.L5d2d:
	vmovaps xmm0, xmmword ptr [rip + animations_block_240e10]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovaps xmmword ptr [rbp - 352], xmm3
	vmulps xmm0, xmm0, xmmword ptr [rbp - 224]
	vmovaps xmmword ptr [rbp - 160], xmm0
	vmovaps xmm0, xmm3
	vzeroupper
	call rotate_vector_by_quaternion
	vmulps xmm0, xmm0, xmmword ptr [rip + animations_block_240e10]
	vmovaps xmm1, xmmword ptr [rip + block_241290]
	vmovaps xmmword ptr [rbp - 224], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 352]
	call rotate_vector_by_quaternion
	vmovaps xmm1, xmmword ptr [rip + animations_block_240e10]
	vmovss xmm2, dword ptr [rip + int_2c94a0]
	vmulps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 352], xmm0
	vmulps xmm0, xmm1, xmmword ptr [rbp - 240]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm1, xmm2, xmm1
	vminss xmm1, xmm0, xmm1
	vmovss xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 240], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 208]
	vsubps xmm1, xmm0, xmmword ptr [rbp - 384]
	vmovaps xmm0, xmmword ptr [rbp - 176]
	call rotate_vector_by_quaternion
	vmovaps xmm1, xmmword ptr [rbp - 240]
	vsubps xmm0, xmm1, xmm0
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vmovaps xmmword ptr [rbp - 176], xmm0
	call dot_product_4d
	vmovaps xmm1, xmmword ptr [rbp - 176]
	vbroadcastss xmm0, xmm0
	mov rbx, qword ptr [rbp - 48]
	mov edx, dword ptr [rbp - 128]
	lea r15, [rbp - 704]
	vfnmadd132ps xmm0, xmm1, xmmword ptr [rbp - 160]
	mov rdi, r15
	mov rsi, rbx
	vmovaps xmmword ptr [rbp - 176], xmm0
	call read_bone_position
	mov edx, dword ptr [rbp - 184]
	mov rdi, r15
	mov rsi, rbx
	vmovaps xmmword ptr [rbp - 128], xmm0
	call read_bone_position
	vaddss xmm0, xmm0, dword ptr [rbp - 128]
	mov r14, qword ptr [rbp - 136]
	vmulss xmm0, xmm0, dword ptr [rip + int_2400c0]
	vmovss xmm1, dword ptr [r14 + 4]
	vminss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 128], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rbp - 128]
	vfmsub231ss xmm0, xmm1, xmm1
	vxorps xmm1, xmm1, xmm1
	vmaxss xmm0, xmm0, xmm1
	vmovaps xmm1, xmmword ptr [rbp - 176]
	vsqrtss xmm0, xmm0, xmm0
	vbroadcastss xmm0, xmm0
	vfmadd132ps xmm0, xmm1, xmmword ptr [rbp - 160]
	vmovaps xmm1, xmmword ptr [rbp - 352]
	vmovaps xmmword ptr [rbp - 128], xmm0
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss dword ptr [rip + body_pose_blend_weights], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 224]
	mov dword ptr [rip + animations_data_2cdb78], 3212836864
	call make_quaternion_from_axes
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 112]
	call multiply_quaternions
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovaps xmm1, xmmword ptr [rbp - 128]
	call rotate_vector_by_quaternion
	vaddps xmm0, xmm0, xmmword ptr [rbp - 208]
	vmovaps xmmword ptr [rbp - 128], xmm0
	vmovaps xmm0, xmmword ptr [rip + animations_block_240e10]
	vmulps xmm1, xmm0, xmmword ptr [r14 + 48]
	vmovaps xmm0, xmmword ptr [rbp - 112]
	call rotate_vector_by_quaternion
	vmovaps xmm2, xmm0
	push 1
	pop rdx
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovaps xmm1, xmmword ptr [rbp - 128]
	mov rdi, r15
	mov rsi, rbx
	call turn_leg_bones_for_flip
.L5f46:
	vmovss xmm0, dword ptr [rbp - 96]
	vmovss xmm1, dword ptr [rbp - 80]
	inc dword ptr [rip + cloth_pose_apply_count]
	vmovss dword ptr [rip + body_pose_blend_weights], xmm0
	vmovss dword ptr [rip + animations_data_2cdb78], xmm1
	jmp .L4379
	.size apply_pose_to_cloth_and_skeleton, . - apply_pose_to_cloth_and_skeleton
.endif

// Rebuilds bone and cloth transforms of one skeleton for the flipped pose.
.ifndef FROM_C_apply_pose_to_skeleton_cloth
	.section .text.apply_pose_to_skeleton_cloth,"ax",@progbits
	.globl apply_pose_to_skeleton_cloth
	.type apply_pose_to_skeleton_cloth,@function
apply_pose_to_skeleton_cloth:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 808
	mov r15, qword ptr [rdi + 24]
	mov r14, rdi
	mov dword ptr [rbp - 44], r8d
	mov r12d, ecx
	mov qword ptr [rbp - 144], rdx
	mov qword ptr [rbp - 64], rsi
	mov rdi, r15
	call is_valid_pointer
	mov qword ptr [rbp - 320], r14
	test eax, eax
	je .L5fe8
	mov rbx, qword ptr [r15 + 40]
	mov r14d, dword ptr [r14 + 468]
	test rbx, rbx
	je .L5fef
	movzx eax, word ptr [r15 + 108]
	mov dword ptr [rbp - 112], eax
	jmp .L5ff8
.L5fe8:
	mov r14d, dword ptr [r14 + 468]
.L5fef:
	xor ebx, ebx
	mov dword ptr [rbp - 112], 0
.L5ff8:
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	vmovups ymmword ptr [rbp - 624], ymm0
	vmovups ymmword ptr [rbp - 656], ymm0
	vmovups ymmword ptr [rbp - 688], ymm0
	vmovups ymmword ptr [rbp - 720], ymm0
	vmovups ymmword ptr [rbp - 752], ymm0
	vmovups ymmword ptr [rbp - 784], ymm0
	vmovups ymmword ptr [rbp - 816], ymm0
	vmovups ymmword ptr [rbp - 848], ymm0
	vzeroupper
	call is_valid_pointer
	test eax, eax
	je .L6df2
	cmp dword ptr [rbp - 112], 0
	je .L6df2
	cmp r14d, 4095
	ja .L6df2
	cmp dword ptr [rbp - 112], r14d
	ja .L6df2
	cmp dword ptr [rbp - 112], 2048
	ja .L6df2
	test r12d, r12d
	je .L609d
	mov rdi, qword ptr [rbp - 144]
	mov esi, r14d
	call find_highest_vertex_index
	shl eax, 2
	cmp eax, r12d
	ja .L6df2
.L609d:
	mov esi, dword ptr [rbp - 112]
	mov rdi, rbx
	call build_body_bone_table
	test eax, eax
	je .L6df2
	cmp qword ptr [rip + animations_long_2cdaa0], rbx
	je .L6114
	mov eax, dword ptr [rbp - 112]
	lea rcx, [rbx + 108]
	xor edx, edx
	lea rsi, [rip + dive_pose_skeleton]
	mov qword ptr [rip + animations_long_2cdaa0], rbx
	push 1
	pop rdi
	lea r8, [rip + animations_data_265830]
.L60da:
	cmp rdx, 17
	je .L6114
	or word ptr [rsi + 2*rdx + 232], -1
	mov r9, rcx
	mov r10, rdi
.L60ef:
	cmp r10, rax
	jae .L610f
	mov r11d, dword ptr [r9]
	cmp r11d, dword ptr [r8 + 8*rdx]
	jne .L6106
	mov word ptr [rsi + 2*rdx + 232], r10w
.L6106:
	inc r10
	add r9, 80
	jmp .L60ef
.L610f:
	inc rdx
	jmp .L60da
.L6114:
	movsx rax, word ptr [rip + animations_short_2cdaa8]
	test rax, rax
	jle .L613f
	imul rax, rax, 10
	mov rcx, qword ptr [rbp - 144]
	movzx eax, word ptr [rcx + rax + 2]
	and eax, 32767
	mov qword ptr [rbp - 184], rax
	jmp .L614a
.L613f:
	mov qword ptr [rbp - 184], 0
.L614a:
	cmp dword ptr [rbp - 44], 0
	je .L62ea
.L6154:
	mov r15, qword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 144]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 56], rbx
	mov ebx, 32767
	vmovups ymmword ptr [rbp - 480], ymm0
	vmovups ymmword ptr [rbp - 528], ymm0
	vmovups ymmword ptr [rbp - 496], ymm0
	mov rsi, qword ptr [rbp - 56]
	mov qword ptr [rbp - 544], r15
	mov qword ptr [rbp - 536], rax
	mov dword ptr [rbp - 528], r14d
	mov r14, rax
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rbp - 524], eax
	movzx eax, word ptr [r14 + 2]
	and eax, ebx
	lea rdi, [r15 + 4*rax]
	vzeroupper
	call fill_missing_vector_parts
	call normalize_vector4
	movzx eax, word ptr [r14]
	vmovaps xmmword ptr [rbp - 288], xmm0
	and eax, ebx
	mov rbx, qword ptr [rbp - 56]
	lea rdi, [r15 + 4*rax]
	lea rsi, [rbx + 16]
	call fill_missing_vector_parts
	mov rax, qword ptr [rip + dive_pose_entity_matrix]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovaps xmmword ptr [rbp - 160], xmm0
	vxorps xmm2, xmm2, xmm2
	vaddss xmm0, xmm1, dword ptr [rax + 20]
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	vminss xmm1, xmm1, xmm0
	vsqrtss xmm1, xmm1, xmm1
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
	vucomiss xmm0, dword ptr [rip + int_2403c8]
	jbe .L6252
	vmovss xmm1, dword ptr [rax + 16]
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vaddss xmm3, xmm0, xmm0
	vxorps xmm1, xmm1, xmm2
	vdivss xmm1, xmm1, xmm3
	vinsertps xmm0, xmm1, xmm0, 28
	vxorps xmm1, xmm1, xmm1
	vmovlhps xmm0, xmm1, xmm0
	call normalize_vector4
	jmp .L625a
.L6252:
	vmovaps xmm0, xmmword ptr [rip + block_241970]
.L625a:
	vmovaps xmm1, xmmword ptr [rbp - 288]
	call multiply_quaternions
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	vmovaps xmm1, xmmword ptr [rip + block_2cda00]
	vmovaps xmmword ptr [rbp - 128], xmm0
	call multiply_quaternions
	vmovaps xmmword ptr [rbp - 304], xmm0
	vxorps xmm0, xmm0, xmm0
	vblendps xmm0, xmm0, xmmword ptr [rbp - 160], 7
	vmovaps xmm1, xmmword ptr [rip + block_2414b0]
	lea rdi, [rbp - 544]
	vmovaps xmmword ptr [rdi + 64], xmm0
	vmovaps xmmword ptr [rbp - 272], xmm0
	vmovaps xmmword ptr [rdi + 32], xmm1
	call check_bone_vertex_coverage
	cmp dword ptr [rbp - 44], 0
	je .L630c
	vmovss xmm1, dword ptr [rip + dive_pose_blend]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L6df2
	movzx eax, word ptr [r14]
	vmovaps xmmword ptr [rbp - 208], xmm1
	jmp .L657e
.L62ea:
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 184]
	vmovups xmm0, xmmword ptr [rax + 4*rcx]
	call was_quaternion_written_recently
	test eax, eax
	je .L6154
	jmp .L6df2
.L630c:
	lea r14, [rip + animations_data_2cdc0e]
	xor r15d, r15d
.L6316:
	cmp r15, 32
	je .L63c1
	movsx edx, word ptr [r14 - 4]
	lea r13, [rbp + r15 - 448]
	lea r12, [rbp - 544]
	lea r8, [rbp + r15 - 368]
	mov rsi, rbx
	mov rdi, r12
	mov rcx, r13
	call accumulate_parent_bone_transform
	movsx edx, word ptr [r14 - 2]
	lea r8, [rbp + r15 - 576]
	mov rcx, r13
	mov rdi, r12
	mov rsi, rbx
	mov r13, r8
	call accumulate_parent_bone_transform
	movsx edx, word ptr [r14]
	mov rsi, qword ptr [rbp - 56]
	lea rbx, [rbp + r15 - 400]
	mov rdi, r12
	lea rcx, [rbp + r15 - 448]
	mov r8, rbx
	call accumulate_parent_bone_transform
	lea rax, [rbp + r15 - 368]
	vbroadcastss xmm1, dword ptr [rip + int_24022c]
	add r14, 56
	add r15, 16
	vmovaps xmm0, xmmword ptr [rax]
	vaddps xmm0, xmm0, xmmword ptr [rbx]
	mov rbx, qword ptr [rbp - 56]
	vfmadd213ps xmm0, xmm1, xmmword ptr [r13]
	vmovaps xmmword ptr [r13], xmm0
	jmp .L6316
.L63c1:
	vmovaps xmm1, xmmword ptr [rip + dive_target_position]
	vmovaps xmm0, xmmword ptr [rbp - 128]
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	vbroadcastss xmm1, dword ptr [rip + int_240138]
	mov r14d, dword ptr [rip + int_2cdae0]
	xor ebx, ebx
	vmovaps xmmword ptr [rbp - 160], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 368]
	vaddps xmm0, xmm0, xmmword ptr [rbp - 352]
	vmulps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 176], xmm0
.L641b:
	cmp rbx, 32
	je .L6550
	vmovaps xmm0, xmmword ptr [rbp + rbx - 400]
	vsubps xmm1, xmm0, xmmword ptr [rbp - 176]
	vmovaps xmmword ptr [rbp + rbx - 400], xmm1
	test r14d, r14d
	je .L6499
	vmovaps xmm0, xmmword ptr [rbp - 160]
	call rotate_vector_by_quaternion
	lea rax, [rip + dive_pose_skeleton]
	vmovaps xmm1, xmmword ptr [rbp + rbx - 448]
	vmovaps xmmword ptr [rbx + rax + 304], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 160]
	call multiply_quaternions
	vmovaps xmm1, xmmword ptr [rbp - 160]
	lea r12, [rip + block_2cdb10]
	lea r15, [rbp - 576]
	lea r13, [rip + dive_start_rotation]
	jmp .L651c
.L6499:
	lea r15, [rip + dive_pose_skeleton]
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovaps xmm1, xmmword ptr [rbx + r15 + 304]
	call rotate_vector_by_quaternion
	vmovaps xmmword ptr [rbp + rbx - 400], xmm0
	vmovaps xmm0, xmmword ptr [rbx + r15 + 336]
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 128], xmm0
	call dot_product_4d
	vmovaps xmm1, xmm0
	vxorps xmm2, xmm2, xmm2
	vxorps xmm0, xmm0, xmm0
	lea r12, [rbp - 448]
	lea r15, [rip + dive_start_rotation]
	lea r13, [rbp - 576]
	vucomiss xmm1, xmm2
	vmovaps xmm2, xmmword ptr [rbp - 96]
	jbe .L652b
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovaps xmm1, xmmword ptr [rbp - 128]
	call multiply_quaternions
	vmovaps xmm1, xmmword ptr [rbp - 96]
	lea r15, [rip + dive_start_rotation]
.L651c:
	vmovaps xmmword ptr [rbp - 128], xmm1
	call normalize_vector4
	vmovaps xmm2, xmmword ptr [rbp - 128]
.L652b:
	vmovaps xmmword ptr [r12 + rbx], xmm0
	vmovaps xmm0, xmm2
	vmovaps xmm1, xmmword ptr [r15 + rbx]
	call rotate_vector_by_quaternion
	vmovaps xmmword ptr [r13 + rbx], xmm0
	add rbx, 16
	jmp .L641b
.L6550:
	vmovss xmm3, dword ptr [rip + dive_pose_blend]
	vxorps xmm0, xmm0, xmm0
	mov r14, qword ptr [rbp - 144]
	vucomiss xmm3, xmm0
	jbe .L6df2
	movzx eax, word ptr [r14]
	test ax, ax
	js .L65da
	vmovaps xmmword ptr [rbp - 208], xmm3
.L657e:
	movzx esi, ax
	lea rdi, [rbp - 544]
	call is_vertex_used_once
	test eax, eax
	je .L65c8
	vmovaps xmm3, xmmword ptr [rbp - 208]
	vmovaps xmm2, xmmword ptr [rbp - 272]
	mov al, 1
	mov dword ptr [rbp - 68], eax
	vbroadcastss xmm0, xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x79,0x21,0x0d,0x33,0x74,0x2c,0x00,0x2b
.else
	.byte 0xc4,0xe3,0x79,0x21,0x0d,0x3b,0x73,0x2c,0x00,0x2b
.endif
	vsubps xmm1, xmm1, xmm2
	vfmadd213ps xmm1, xmm0, xmm2
	vmovaps xmmword ptr [rbp - 240], xmm1
	jmp .L65f1
.L65c8:
	vmovaps xmm0, xmmword ptr [rbp - 272]
	vmovaps xmm3, xmmword ptr [rbp - 208]
	jmp .L65e2
.L65da:
	vmovaps xmm0, xmmword ptr [rbp - 272]
.L65e2:
	mov dword ptr [rbp - 68], 0
	vmovaps xmmword ptr [rbp - 240], xmm0
.L65f1:
	vmovaps xmm0, xmmword ptr [rip + block_2414b0]
	vbroadcastss xmm1, xmm3
	xor ebx, ebx
	vmovaps xmmword ptr [rbp - 208], xmm3
	vmovaps xmmword ptr [rbp - 592], xmm1
	jmp .L681d
.L6615:
	lea rax, [rip + dive_pose_skeleton]
	movsx r15d, word ptr [rax + 2*rbx + 232]
	test r15d, r15d
	js .L681a
	lea rax, [rip + animations_data_265830]
	mov r13, r14
	lea rdi, [rbp - 544]
	vmovaps xmmword ptr [rbp - 160], xmm0
	mov eax, dword ptr [rax + 8*rbx + 4]
	mov qword ptr [rbp - 96], rax
	mov eax, r15d
	imul r12, rax, 10
	movzx r14d, word ptr [r14 + r12 + 2]
	mov esi, r14d
	call is_vertex_used_once
	test eax, eax
	je .L6784
	add r12, r13
	push 1
	pop rax
	shlx eax, eax, r15d
	imul r13d, r15d, 80
	shr r15d, 5
	mov rcx, qword ptr [rbp - 64]
	mov edx, 32767
	or dword ptr [rbp + 4*r15 - 848], eax
	mov r15, qword ptr [rbp - 56]
	and r14d, edx
	movzx eax, word ptr [r12]
	lea rdi, [rcx + 4*r14]
	lea rsi, [r15 + r13]
	mov qword ptr [rbp - 176], rdi
	and eax, edx
	mov qword ptr [rbp - 224], rsi
	lea r14, [rcx + 4*rax]
	call fill_missing_vector_parts
	call normalize_vector4
	lea r13, [r15 + r13 + 16]
	mov rdi, r14
	vmovaps xmmword ptr [rbp - 128], xmm0
	mov r15, r14
	mov rsi, r13
	call fill_missing_vector_parts
	vmovaps xmmword ptr [rbp - 256], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 304]
	cmp rbx, 2
	jb .L6721
	imul rax, qword ptr [rbp - 96], 12
	lea rcx, [rip + dive_pose_skeleton]
	vmovss xmm1, dword ptr [rax + rcx + 80]
	vmovsd xmm0, qword ptr [rax + rcx + 84]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x71,0x0c,0x0d,0x9e,0xad,0x23,0x00,0x0c
.else
	.byte 0xc4,0xe3,0x71,0x0c,0x0d,0x06,0xb1,0x23,0x00,0x0c
.endif
	vshufps xmm0, xmm1, xmm0, 76
	vshufps xmm0, xmm0, xmm0, 120
	call normalize_vector4
.L6721:
	mov rax, qword ptr [rbp - 224]
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovups xmm0, xmmword ptr [rax]
	call normalize_vector4
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	call multiply_quaternions
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 128]
	vmovaps xmm2, xmmword ptr [rbp - 208]
	call slerp_quaternions
	test rbx, rbx
	je .L678c
	mov rax, qword ptr [rbp - 176]
	mov r14, qword ptr [rbp - 144]
	vmovups xmmword ptr [rax], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 160]
	cmp rbx, 1
	jbe .L67c7
	jmp .L681a
.L6784:
	mov r14, r13
	jmp .L6812
.L678c:
	vmovaps xmm1, xmmword ptr [rbp - 128]
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmulps xmm1, xmm1, xmmword ptr [rip + block_240d20]
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmm1, xmmword ptr [rbp - 96]
	mov rax, qword ptr [rbp - 176]
	mov r14, qword ptr [rbp - 144]
	vmovaps xmmword ptr [rbp - 512], xmm0
	vmovups xmmword ptr [rax], xmm1
.L67c7:
	movzx esi, word ptr [r12]
	lea rdi, [rbp - 544]
	vmovaps xmmword ptr [rbp - 160], xmm0
	call is_vertex_used_once
	test eax, eax
	je .L6812
	vmovsd xmm0, qword ptr [r13]
	vmovaps xmm1, xmmword ptr [rbp - 256]
	vinsertps xmm0, xmm0, dword ptr [r13 + 8], 32
	vsubps xmm0, xmm0, xmm1
	vfmadd132ps xmm0, xmm1, xmmword ptr [rbp - 592]
	vextractps dword ptr [r15 + 8], xmm0, 2
	vmovlps qword ptr [r15], xmm0
.L6812:
	vmovaps xmm0, xmmword ptr [rbp - 160]
.L681a:
	inc rbx
.L681d:
	cmp rbx, 17
	jne .L6615
	vmovaps xmmword ptr [rbp - 160], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 288]
	vmovaps xmm1, xmmword ptr [rip + block_241970]
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	vmovaps xmmword ptr [rbp - 176], xmm0
	call rotate_vector_by_quaternion
	cmp dword ptr [rbp - 44], 0
	vmovaps xmmword ptr [rbp - 128], xmm0
	je .L6879
	vmovapd xmm2, xmmword ptr [rbp - 240]
	vshufpd xmm0, xmm2, xmm2, 1
	vaddss xmm0, xmm0, dword ptr [rip + animations_int_2cd9f0]
	jmp .L6974
.L6879:
	vmovapd xmm2, xmmword ptr [rbp - 240]
	cmp byte ptr [rbp - 68], 0
	vxorps xmm3, xmm3, xmm3
	vshufpd xmm0, xmm2, xmm2, 1
	vmovapd xmmword ptr [rbp - 224], xmm0
	je .L695c
	vmovss xmm0, dword ptr [rip + int_2cd9ec]
	xor ebx, ebx
	lea r14, [rbp - 544]
	lea r15, [rbp - 416]
	lea r12, [rbp - 336]
	vaddss xmm0, xmm0, dword ptr [rip + animations_int_24097c]
	vmovss dword ptr [rbp - 256], xmm0
.L68cb:
	cmp rbx, 4
	je .L6955
	lea rax, [rip + dive_pose_skeleton]
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r14
	mov rcx, r15
	mov r8, r12
	vmovaps xmmword ptr [rbp - 96], xmm3
	movsx edx, word ptr [rax + 2*rbx + 258]
	call accumulate_parent_bone_transform
	vmovaps xmm0, xmmword ptr [rbp - 336]
	vmovaps xmm1, xmmword ptr [rbp - 128]
	call dot_product_4d
	vmovss xmm1, dword ptr [rbp - 256]
	vmovaps xmm3, xmmword ptr [rbp - 96]
	vmovapd xmm2, xmmword ptr [rbp - 240]
	inc rbx
	vsubss xmm0, xmm1, xmm0
	vsubss xmm0, xmm0, dword ptr [rbp - 224]
	vmovss xmm1, dword ptr [rip + int_240234]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm3
	vblendvps xmm3, xmm1, xmm3, xmm0
	vmovss dword ptr [rip + animations_int_2cd9f0], xmm3
	jmp .L68cb
.L6955:
	mov r14, qword ptr [rbp - 144]
.L695c:
	vmulss xmm0, xmm3, dword ptr [rbp - 208]
	vmovss dword ptr [rip + animations_int_2cd9f0], xmm0
	vaddss xmm0, xmm0, dword ptr [rbp - 224]
.L6974:
	cmp byte ptr [rbp - 68], 0
	mov rbx, qword ptr [rbp - 56]
	vmovaps xmmword ptr [rbp - 96], xmm0
	vinsertps xmm0, xmm2, xmm0, 32
	je .L69a3
	movzx eax, word ptr [r14]
	mov rcx, qword ptr [rbp - 64]
	and eax, 32767
	vextractps dword ptr [rcx + 4*rax + 8], xmm0, 2
	vmovlps qword ptr [rcx + 4*rax], xmm0
.L69a3:
	vmovaps xmmword ptr [rbp - 144], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 288]
	vmovaps xmm1, xmmword ptr [rbp - 160]
	call multiply_quaternions
	vmovaps xmm1, xmmword ptr [rbp - 176]
	call multiply_quaternions
	lea rdi, [rbp - 544]
	mov rsi, qword ptr [rbp - 320]
	mov ecx, dword ptr [rbp - 112]
	lea r8, [rbp - 848]
	mov rdx, rbx
	vmovaps xmmword ptr [rdi + 48], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 144]
	vsubps xmm0, xmm0, xmmword ptr [rbp - 272]
	vmovaps xmmword ptr [rdi + 80], xmm0
	call apply_pose_to_cloth_pieces
	cmp dword ptr [rbp - 44], 0
	je .L6a7f
	cmp dword ptr [rip + long_2cd9d4], 0
	je .L6a74
	mov rdi, qword ptr [rbp - 64]
	xor eax, eax
	lea rcx, [rip + dive_pose_state]
	xor edx, edx
.L6a25:
	cmp rax, 56
	je .L6a74
	mov rsi, rax
	sub rsi, 28
	cmovb esi, eax
	cmp byte ptr [rax + rcx + 298], 0
	je .L6a6b
	cmp esi, 8
	ja .L6a6b
	movsx rsi, word ptr [rcx + 2*rax + 186]
	vmovups xmm0, xmmword ptr [rdx + rcx + 384]
	imul rsi, rsi, 10
	movzx esi, word ptr [r14 + rsi + 2]
	and esi, 32767
	vmovups xmmword ptr [rdi + 4*rsi], xmm0
.L6a6b:
	inc rax
	add rdx, 16
	jmp .L6a25
.L6a74:
	inc dword ptr [rip + data_2cd9d8]
	jmp .L6df2
.L6a7f:
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 184]
	lea r14, [rbp - 368]
	lea rbx, [rip + animations_data_2cda98]
	xor r15d, r15d
	vmovups xmm0, xmmword ptr [rax + 4*rcx]
	mov ecx, dword ptr [rip + cloth_save_ring_index]
	lea rax, [rip + flip_pose_data]
	lea edx, [rcx + 1]
	and ecx, 127
	shl ecx, 4
	mov dword ptr [rip + cloth_save_ring_index], edx
	lea rdx, [rip + dive_pose_state]
	vmovaps xmmword ptr [rcx + rax + 48], xmm0
	vmovss xmm0, dword ptr [rip + body_pose_blend_weights]
	vmovss dword ptr [rbp - 224], xmm0
	vmovsd xmm0, qword ptr [rip + animations_data_2cdb74]
	vmovaps xmmword ptr [rbp - 256], xmm0
	vmovss xmm0, dword ptr [rip + int_2cd9ec]
	vsubss xmm0, xmm0, dword ptr [rbp - 96]
	vmovss dword ptr [rbp - 64], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_23ffc8]
	vmovlps qword ptr [rip + animations_data_2cdb74], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 384]
	vsubps xmm0, xmm0, xmmword ptr [rbp - 400]
	vmovaps xmmword ptr [rbp - 320], xmm0
.L6b24:
	cmp r15, 4
	je .L6dcc
	vmovss xmm0, dword ptr [rip + dive_pose_blend]
	cmp r15, 2
	jb .L6b44
	vmulss xmm0, xmm0, dword ptr [rip + int_2cd9e4]
.L6b44:
	mov r13d, r15d
	vmovss dword ptr [rip + body_pose_blend_weights], xmm0
	and r13d, 1
	imul rax, r13, 28
	mov cl, byte ptr [rax + rdx + 299]
	and cl, byte ptr [rax + rdx + 298]
	and cl, byte ptr [rax + rdx + 300]
	je .L6c11
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L6c11
	cmp r15, 1
	ja .L6c20
	movsx edx, word ptr [rdx + 2*rax + 186]
	mov rsi, qword ptr [rbp - 56]
	lea rdi, [rbp - 544]
	lea rcx, [rbp - 416]
	mov r8, r14
	call accumulate_parent_bone_transform
	vmovaps xmm0, xmmword ptr [r14]
	vmovss xmm1, dword ptr [rbx - 28]
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovsd xmm0, qword ptr [rbx - 24]
	vshufps xmm0, xmm1, xmm0, 76
	vshufps xmm1, xmm0, xmm0, 120
	vmovaps xmm0, xmmword ptr [rbp - 304]
	call rotate_vector_by_quaternion
	vaddps xmm0, xmm0, xmmword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rbx - 4]
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovsd xmm0, qword ptr [rbx]
	vshufps xmm0, xmm1, xmm0, 76
	vshufps xmm1, xmm0, xmm0, 120
	vmovaps xmm0, xmmword ptr [rbp - 304]
	call rotate_vector_by_quaternion
	vmovaps xmmword ptr [rbp - 144], xmm0
	mov r12, r15
	jmp .L6cc2
.L6c11:
	cmp cl, 1
	adc dword ptr [rip + int_2cd9dc], 0
	jmp .L6dbc
.L6c20:
	mov r12d, r15d
	vmovaps xmm0, xmmword ptr [rbp - 368]
	vaddps xmm1, xmm0, xmmword ptr [rbp - 352]
	and r12d, 1
	vbroadcastss xmm0, dword ptr [rip + int_240138]
	mov eax, r12d
	shl eax, 4
	vfmadd213ps xmm1, xmm0, xmmword ptr [rbp + rax - 400]
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmovaps xmmword ptr [rbp - 112], xmm1
	vmovaps xmm1, xmmword ptr [rbp + rax - 576]
	vmovaps xmmword ptr [rbp - 144], xmm1
	call rotate_vector_by_quaternion
	vaddps xmm0, xmm0, xmmword ptr [rbp - 144]
	vmovaps xmmword ptr [rbp - 144], xmm0
	test r13d, r13d
	je .L6cc2
	movsx edx, word ptr [rip + animations_data_2cdc0e]
	mov rsi, qword ptr [rbp - 56]
	lea rdi, [rbp - 544]
	lea rcx, [rbp - 416]
	lea r8, [rbp - 336]
	call accumulate_parent_bone_transform
	vmovaps xmm0, xmmword ptr [rbp - 320]
	vaddps xmm0, xmm0, xmmword ptr [rbp - 336]
	vmovaps xmmword ptr [rbp - 112], xmm0
.L6cc2:
	shl r12, 4
	vmovaps xmm1, xmmword ptr [rbp - 128]
	vmovaps xmm0, xmmword ptr [rbp + r12 - 368]
	call dot_product_4d
	vmovss dword ptr [rbp - 96], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovaps xmm1, xmmword ptr [rbp - 128]
	call dot_product_4d
	xor eax, eax
	test r13d, r13d
	lea rcx, [rip + animations_data_243698]
	vmovss dword ptr [rbp - 44], xmm0
	sete al
	vmovss xmm0, dword ptr [rcx + 4*rax]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x79,0x0c,0x0d,0x8f,0xa5,0x23,0x00,0x0e
.else
	.byte 0xc4,0xe3,0x79,0x0c,0x0d,0xf7,0xa8,0x23,0x00,0x0e
.endif
	vmovaps xmm0, xmmword ptr [rbp - 176]
	call rotate_vector_by_quaternion
	vmovaps xmm1, xmm0
	vmovss xmm0, dword ptr [rbp - 96]
	vsubss xmm0, xmm0, dword ptr [rbp - 64]
	vdivss xmm2, xmm0, dword ptr [rip + int_240980]
	vxorps xmm0, xmm0, xmm0
	cmp r15, 2
	jb .L6d48
	vmovaps xmm0, xmmword ptr [rbp + r12 - 448]
.L6d48:
	vmovss xmm5, dword ptr [rip + int_23fd10]
	vxorps xmm6, xmm6, xmm6
	mov rsi, qword ptr [rbp - 56]
	lea rdi, [rbp - 544]
	mov edx, r13d
	vminss xmm3, xmm5, xmm2
	vcmpltss xmm2, xmm2, xmm6
	vandnps xmm2, xmm2, xmm3
	vmovss xmm3, dword ptr [rbp - 64]
	vsubss xmm3, xmm3, dword ptr [rbp - 44]
	vbroadcastss xmm4, xmm2
	vsubss xmm2, xmm5, xmm2
	vmovaps xmm5, xmmword ptr [rbp - 144]
	vbroadcastss xmm2, xmm2
	vmulps xmm1, xmm1, xmm2
	vmovaps xmm2, xmmword ptr [rbp - 112]
	vfmadd213ps xmm5, xmm4, xmm1
	vmaxss xmm1, xmm3, xmm6
	vbroadcastss xmm1, xmm1
	vfmadd132ps xmm1, xmm2, xmmword ptr [rbp - 128]
	vmovaps xmm2, xmm5
	call turn_leg_bones_for_flip
	lea rdx, [rip + dive_pose_state]
.L6dbc:
	inc r15
	add r14, 16
	add rbx, -12
	jmp .L6b24
.L6dcc:
	vmovss xmm0, dword ptr [rbp - 224]
	vmovaps xmm1, xmmword ptr [rbp - 256]
	inc dword ptr [rip + long_2cd9d4]
	vmovss dword ptr [rip + body_pose_blend_weights], xmm0
	vmovlps qword ptr [rip + animations_data_2cdb74], xmm1
.L6df2:
	add rsp, 808
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_pose_to_skeleton_cloth, . - apply_pose_to_skeleton_cloth
.endif

// Returns the highest vertex index used by a list of triangles.
.ifndef FROM_C_find_highest_vertex_index
	.section .text.find_highest_vertex_index,"ax",@progbits
	.globl find_highest_vertex_index
	.type find_highest_vertex_index,@function
find_highest_vertex_index:
	vpbroadcastw xmm0, word ptr [rip + animations_short_244910]
	mov ecx, esi
	xor eax, eax
	xor edx, edx
.L6e13:
	cmp rdx, rcx
	je .L6e61
	imul rsi, rdx, 10
	vmovd xmm1, dword ptr [rdi + rsi]
	vpand xmm1, xmm1, xmm0
	vpmovzxwd xmm1, xmm1
	vmovq qword ptr [rsp - 16], xmm1
	movzx esi, word ptr [rdi + rsi + 4]
	and esi, 32767
	mov dword ptr [rsp - 8], esi
	xor esi, esi
.L6e41:
	cmp rsi, 3
	je .L6e5c
	mov r8d, dword ptr [rsp + 4*rsi - 16]
	add r8d, 4
	cmp r8d, eax
	cmova eax, r8d
	inc rsi
	jmp .L6e41
.L6e5c:
	inc rdx
	jmp .L6e13
.L6e61:
	ret
	lea r8, [rip + hook_cloth_update_and_pose]
	push 4
	pop rdx
	xor ecx, ecx
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_6e73
inside_6e73:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13d, dword ptr [rsi + 1348]
	mov eax, edx
	lea r12, [rip + animations_data_222460]
	mov rbx, r8
	mov r15d, ecx
	mov r14, rsi
	call qword ptr [r12 + 8*rax]
	movabs rax, 627065228752
	cmp qword ptr [rax], 0
	je .L6ecb
	imul rax, r13, 120
	mov edx, r15d
	mov rcx, qword ptr [r14 + rax + 1352]
	cmp rcx, qword ptr [r12 + 8*rdx]
	jne .L6ecb
	mov qword ptr [r14 + rax + 1352], rbx
.L6ecb:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_highest_vertex_index, . - find_highest_vertex_index
.endif

// Runs the game's update, poses the object and clears its pose flag.
.ifndef FROM_C_hook_cloth_update_and_pose
	.section .text.hook_cloth_update_and_pose,"ax",@progbits
	.globl hook_cloth_update_and_pose
	.type hook_cloth_update_and_pose,@function
hook_cloth_update_and_pose:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	movabs r14, 627065228760
	movabs rax, 627065228752
	mov rbx, rdi
	lock
	inc dword ptr [r14]
	cmp qword ptr [rax], 0
	je .L6f1b
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	call apply_pose_to_cloth_and_skeleton
	test eax, eax
	sete r15b
	jmp .L6f1e
.L6f1b:
	mov r15b, 1
.L6f1e:
	mov eax, GAME_CODE_8D4FB40
	mov rdi, rbx
	call rax
	test r15b, r15b
	jne .L6f39
	mov rcx, qword ptr [rbx + 64]
	lock
	and byte ptr [rcx + 519], -17
.L6f39:
	lock
	dec dword ptr [r14]
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	lea r8, [rip + hook_task_children_for_pose]
	push 5
	pop rdx
	push 3
	pop rcx
	jmp inside_6e73
	.size hook_cloth_update_and_pose, . - hook_cloth_update_and_pose
.endif

// Installs pose hooks on a task's sub-jobs before running the game's own.
.ifndef FROM_C_hook_task_children_for_pose
	.section .text.hook_task_children_for_pose,"ax",@progbits
	.globl hook_task_children_for_pose
	.type hook_task_children_for_pose,@function
hook_task_children_for_pose:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movabs r14, 627065228760
	movabs rax, 627065228752
	mov rbx, rdi
	lock
	inc dword ptr [r14]
	cmp qword ptr [rax], 0
	je .L6f8d
	push 3
	pop rsi
	mov rdi, rbx
	call hook_task_vtables_recursive
.L6f8d:
	mov eax, GAME_CODE_8D44550
	mov rdi, rbx
	call rax
	lock
	dec dword ptr [r14]
	pop rbx
	pop r14
	pop rbp
	ret
	mov rax, qword ptr [rdi]
	cmp dword ptr [rax], 0
	setne byte ptr [rip + byte_2ce8bc]
	cmp byte ptr [rip + byte_2ce8bd], 0
	je .L6fb7
	ret
.L6fb7:
	mov eax, GAME_CODE_6FA0680
	jmp rax
	.size hook_task_children_for_pose, . - hook_task_children_for_pose
.endif

// Starts and stops the peeing action on foot.
.ifndef FROM_C_update_pee_action
	.section .text.update_pee_action,"ax",@progbits
	.globl update_pee_action
	.type update_pee_action,@function
update_pee_action:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov ebx, dword ptr [rip + pee_action_request]
	mov al, byte ptr [rip + pee_action_stage]
	test ebx, ebx
	setne byte ptr [rbp - 72]
	cmp al, 1
	sete byte ptr [rbp - 68]
	test ebx, ebx
	jne .L7bc76
	test al, al
	jne .L7bc76
	cmp byte ptr [rip + pee_witness_count], 0
	je .L7bdb1
.L7bc76:
	mov dword ptr [rip + pee_action_request], 0
	mov edi, NATIVE_GET_GAME_TIMER
	xor esi, esi
	xor edx, edx
	mov r13d, dword ptr [rip + game_blocking_state_flags]
	call call_native_no_result_buffer
	mov r14, rax
	mov edx, r14d
	sub edx, dword ptr [rip + pee_action_frame_state]
	test r13d, r13d
	sete al
	test r13d, 4294967261
	setne cl
	or cl, al
	jne .L7bcc2
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L7bdb1
.L7bcc2:
	cmp byte ptr [rip + pee_action_stage], 0
	mov al, byte ptr [rip + pee_witness_count]
	mov dword ptr [rbp - 44], edx
	sete cl
	test al, al
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L7bd7b
	mov ecx, r14d
	sub ecx, dword ptr [rip + animations_int_2eefb4]
	cmp ecx, 4001
	jb .L7bd7b
	mov qword ptr [rbp - 96], r14
	xor r14d, r14d
	lea r15, [rip + pee_action_frame_state]
.L7bd08:
	movzx eax, al
	cmp r14, rax
	jae .L7bd70
	cmp byte ptr [r14 + r15 + 112], 0
	je .L7bd65
	mov edi, dword ptr [r15 + 4*r14 + 12]
	mov eax, 131071
	and edi, eax
	call get_ped_by_pool_index
	test rax, rax
	je .L7bd65
	mov r12, rax
	mov eax, dword ptr [rax + 156]
	cmp eax, dword ptr [r15 + 4*r14 + 12]
	jne .L7bd65
	mov rdi, r12
	xor esi, esi
	xor edx, edx
	call is_ped_a_free_target
	test eax, eax
	je .L7bd65
	mov rdi, r12
	lea r12, [rbp - 112]
	mov rsi, r12
	call get_entity_script_handle
	mov rdi, r12
	call call_entity_task_native
.L7bd65:
	mov al, byte ptr [rip + pee_witness_count]
	inc r14
	jmp .L7bd08
.L7bd70:
	mov r14, qword ptr [rbp - 96]
	mov byte ptr [rip + pee_witness_count], 0
.L7bd7b:
	lea rdi, [rbp - 64]
	lea rsi, [rbp - 84]
	call get_player_position
	test r13d, r13d
	jne .L7bd9a
	test eax, eax
	je .L7bd9a
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L7bdc3
.L7bd9a:
	cmp byte ptr [rip + pee_action_stage], 0
	je .L7bdb1
.L7bda3:
	mov byte ptr [rip + pee_action_stage], 0
	mov dword ptr [rip + animations_int_2eefb4], r14d
.L7bdb1:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L7bdc3:
	lea rdi, [rbp - 64]
	call get_entity_from_handle
	test rax, rax
	je .L7bd9a
	cmp byte ptr [rip + pee_action_stage], 0
	je .L7be79
	lea rdi, [rbp - 64]
	lea rsi, [rbp - 112]
	mov r15, rax
	call get_ped_vehicle
	test rax, rax
	jne .L7bd9a
	lea rdi, [rbp - 64]
	push 2
	pop rsi
	push 5
	pop rdx
	call is_any_ped_state_active
	test eax, eax
	jne .L7bd9a
	mov al, byte ptr [rip + pee_action_stage]
	test al, al
	setne cl
	test ebx, ebx
	sete dl
	or dl, cl
	je .L7be81
	test al, al
	je .L7bdb1
	mov r13b, byte ptr [rbp - 72]
	and r13b, byte ptr [rbp - 68]
	lea rdi, [rbp - 64]
	push 2
	pop rdx
	xor esi, esi
	call is_any_ped_state_active
	cmp byte ptr [rip + pee_action_stage], 2
	mov r12d, eax
	jne .L7bf6a
	mov ecx, dword ptr [rbp - 44]
	cmp ecx, 1801
	setae al
	and al, r12b
	cmp al, 1
	jne .L7be63
	lea rdi, [rbp - 64]
	call call_entity_task_native
	mov ecx, dword ptr [rbp - 44]
.L7be63:
	cmp ecx, 1801
	setae al
	test r12d, r12d
	sete bl
	or bl, al
	jmp .L7c0e9
.L7be79:
	test ebx, ebx
	je .L7bdb1
.L7be81:
	lea rdi, [rbp - 64]
	lea rsi, [rbp - 112]
	call get_ped_vehicle
	test rax, rax
	jne .L7bea6
	lea rdi, [rbp - 64]
	push 2
	pop rsi
	push 9
	pop rdx
	call is_any_ped_state_active
	test eax, eax
	je .L7bebf
.L7bea6:
	lea rdi, [rip + aNotNowOnFootSt]
.L7bead:
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L7bdb1
.L7bebf:
	call has_free_task_slots
	test eax, eax
	je .L7bea6
	cmp dword ptr [rip + animations_int_2cb160], 0
	je .L7bef6
	call get_player_character_number
	cmp eax, 1
	jne .L7bff8
	lea rdi, [rbp - 64]
	push 9
	pop rsi
	push 10
	pop rdx
	call is_any_ped_state_active
	test eax, eax
	je .L7bff8
.L7bef6:
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovaps ymm1, ymmword ptr [rip + animations_block_2454a0]
	lea rsi, [rbp - 176]
	mov eax, 3212836864
	vmovaps xmmword ptr [rsi], xmm0
	vmovups ymmword ptr [rsi + 16], ymm1
	mov qword ptr [rsi + 48], rax
	and qword ptr [rsi + 56], 0
	push 8
	pop rdx
	mov edi, NATIVE_TASK_START_SCENARIO_IN_PLACE_HASH
	vzeroupper
	call call_native_no_result_buffer
	cmp byte ptr [rip + animations_byte_2ef01b], 0
	jne .L7bf55
	lea rdi, [rip + aLeftStickZipUp]
	mov byte ptr [rip + animations_byte_2ef01b], 1
	call translate_text
	mov rdi, rax
	call set_game_text_translated
.L7bf55:
	mov word ptr [rip + pee_action_stage], 1
	mov dword ptr [rip + pee_step_started_at], r14d
	jmp .L7c0d4
.L7bf6a:
	mov edx, dword ptr [rbp - 44]
	test r12d, r12d
	je .L7c004
	cmp dword ptr [rip + is_menu_open], 0
	je .L7c122
.L7bf83:
	cmp dword ptr [rip + is_menu_open], 0
	sete al
	cmp edx, 1200
	setae cl
	and cl, al
	cmp cl, 1
	jne .L7bfb9
	mov al, byte ptr [rip + left_stick_y]
	cmp al, 78
	jb .L7c0b4
	mov al, byte ptr [rip + left_stick_y]
	cmp al, -78
	ja .L7c0b4
.L7bfb9:
	cmp dword ptr [rip + animations_int_2cb164], 0
	je .L7c0ab
	mov eax, r14d
	sub eax, dword ptr [rip + pee_step_started_at]
	cmp eax, 250
	jb .L7c0ab
	mov ecx, edx
	lea rdi, [rbp - 64]
	lea rdx, [rbp - 84]
	mov rsi, r15
	mov dword ptr [rip + pee_step_started_at], r14d
	call react_witnesses_to_peeing
	jmp .L7c0ab
.L7bff8:
	lea rdi, [rip + aJasonOnlySwitc_0]
	jmp .L7bead
.L7c004:
	cmp byte ptr [rip + animations_data_2ef019], 0
	sete al
	cmp edx, 650
	setae cl
	and cl, al
	cmp cl, 1
	jne .L7c0e0
	call has_free_task_slots
	mov edx, dword ptr [rbp - 44]
	test eax, eax
	je .L7c0e0
	vmovss xmm0, dword ptr [rbp - 84]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss dword ptr [rbp - 72], xmm0
	vmovss xmm0, dword ptr [rbp - 80]
	vmovss dword ptr [rbp - 68], xmm0
	vmovss xmm0, dword ptr [rbp - 76]
	vmovss dword ptr [rbp - 44], xmm0
	vmovss xmm0, dword ptr [r15 + 80]
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [r15 + 84]
	call atan2_approx
	vmovaps xmm3, xmm0
	vmovss xmm0, dword ptr [rbp - 72]
	vmovss xmm1, dword ptr [rbp - 68]
	vmovss xmm2, dword ptr [rbp - 44]
	lea rdi, [rbp - 64]
	mov esi, 2717810384
	call create_explosion_at
	lea rdi, [rip + aPeeAtPosition]
	xor eax, eax
	mov byte ptr [rip + animations_data_2ef019], 1
	mov dword ptr [rip + pee_action_frame_state], r14d
	call write_log_line
.L7c0ab:
	test r13b, r13b
	je .L7bdb1
.L7c0b4:
	lea rsi, [rbp - 64]
	push 2
	pop rdx
	mov edi, NATIVE_SET_PED_SHOULD_PLAY_NORMAL_SCENARIO_EXIT
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov byte ptr [rip + pee_action_stage], 2
.L7c0d4:
	mov dword ptr [rip + pee_action_frame_state], r14d
	jmp .L7bdb1
.L7c0e0:
	cmp edx, 3501
	setae bl
.L7c0e9:
	test r13b, r13b
	je .L7c115
	lea rsi, [rbp - 64]
	push 2
	pop rdx
	mov edi, NATIVE_SET_PED_SHOULD_PLAY_NORMAL_SCENARIO_EXIT
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov byte ptr [rip + pee_action_stage], 2
	mov dword ptr [rip + pee_action_frame_state], r14d
.L7c115:
	test bl, bl
	jne .L7bda3
	jmp .L7bdb1
.L7c122:
	test dword ptr [rip + pressed_pad_buttons], 49152
	je .L7bf83
	lea rdi, [rbp - 64]
	call call_entity_task_native
	test r13b, r13b
	je .L7bda3
	lea rsi, [rbp - 64]
	push 2
	pop rdx
	mov edi, NATIVE_SET_PED_SHOULD_PLAY_NORMAL_SCENARIO_EXIT
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov dword ptr [rip + pee_action_frame_state], r14d
	jmp .L7bda3
	.size update_pee_action, . - update_pee_action
.endif

// Finds the needed bones of a skeleton and checks that all are there.
.ifndef FROM_C_build_body_bone_table
	.section .text.build_body_bone_table,"ax",@progbits
	.globl build_body_bone_table
	.type build_body_bone_table,@function
build_body_bone_table:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	cmp qword ptr [rip + long_2cdc00], rdi
	je .Ld7ffb
	mov qword ptr [rip + long_2cdc00], rdi
	or word ptr [rip + root_bone_index], -1
	and dword ptr [rip + body_pose_apply_count], 0
	vpcmpeqd ymm0, ymm0, ymm0
	mov rax, rdi
	mov ecx, esi
	vmovdqu ymmword ptr [rip + animations_block_2cdc4a], ymm0
	vmovdqu ymmword ptr [rip + body_bone_indices], ymm0
	vmovdqu ymmword ptr [rip + animations_data_2cdc2a], ymm0
	vmovdqu ymmword ptr [rip + animations_data_2cdc5a], ymm0
	push 1
	pop rsi
	mov dx, 65535
	lea rdi, [rip + body_bone_indices]
	lea r8, [rip + animations_data_2658c0]
.Ld7f7b:
	cmp rsi, rcx
	je .Ld7fc3
	imul r9, rsi, 80
	mov r10, rdi
	xor r11d, r11d
	mov r9d, dword ptr [rax + r9 + 28]
.Ld7f8f:
	cmp r11, 224
	je .Ld7fac
	cmp r9d, dword ptr [r11 + r8]
	jne .Ld7fa2
	mov word ptr [r10], si
.Ld7fa2:
	add r11, 4
	add r10, 2
	jmp .Ld7f8f
.Ld7fac:
	cmp r9d, 725592405
	jne .Ld7fbe
	mov edx, esi
	mov word ptr [rip + root_bone_index], si
.Ld7fbe:
	inc rsi
	jmp .Ld7f7b
.Ld7fc3:
	test dx, dx
	jle .Ld7ffb
	movzx edx, dx
	lea rcx, [rip + body_base_rotation]
	lea r8, [rbp - 16]
	xor edi, edi
	mov rsi, rax
	vzeroupper
	call accumulate_parent_bone_transform
	vmovaps xmm0, xmmword ptr [rip + body_base_rotation]
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	vmovaps xmmword ptr [rip + body_base_rotation], xmm0
.Ld7ffb:
	xor eax, eax
	cmp word ptr [rip + root_bone_index], 0
	lea rcx, [rip + body_bone_indices]
	setg al
	xor edx, edx
	xor esi, esi
.Ld8013:
	cmp esi, 55
	ja .Ld8037
	xor edi, edi
.Ld801a:
	cmp rdi, 3
	je .Ld802d
	cmp word ptr [rcx + 2*rdi], 0
	cmovle eax, edx
	inc rdi
	jmp .Ld801a
.Ld802d:
	add rsi, 28
	add rcx, 56
	jmp .Ld8013
.Ld8037:
	add rsp, 16
	pop rbp
	vzeroupper
	ret
	.size build_body_bone_table, . - build_body_bone_table
.endif

// Checks a rotation against the ring of rotations the menu wrote lately.
.ifndef FROM_C_was_quaternion_written_recently
	.section .text.was_quaternion_written_recently,"ax",@progbits
	.globl was_quaternion_written_recently
	.type was_quaternion_written_recently,@function
was_quaternion_written_recently:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	lea r14, [rbp - 64]
	vmovaps xmmword ptr [r14], xmm0
	push 48
	pop rsi
	lea r12, [rip + flip_pose_data]
	push 16
	pop r15
	push 1
	pop rbx
.Ld806b:
	lea r13, [rsi + 16]
	cmp r13, 2112
	je .Ld808f
	add rsi, r12
	mov rdi, r14
	mov rdx, r15
	call memcmp
	mov rsi, r13
	test eax, eax
	jne .Ld806b
	jmp .Ld8091
.Ld808f:
	xor ebx, ebx
.Ld8091:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size was_quaternion_written_recently, . - was_quaternion_written_recently
.endif

// Takes parts marked as missing from a fallback vector.
.ifndef FROM_C_fill_missing_vector_parts
	.section .text.fill_missing_vector_parts,"ax",@progbits
	.globl fill_missing_vector_parts
	.type fill_missing_vector_parts,@function
fill_missing_vector_parts:
	vmovups xmm0, xmmword ptr [rdi]
	xor eax, eax
	vmovaps xmmword ptr [rsp - 40], xmm0
	vmovups xmm0, xmmword ptr [rsi]
	vmovaps xmmword ptr [rsp - 24], xmm0
.Ld80f6:
	cmp rax, 4
	je .Ld8110
	cmp dword ptr [rsp + 4*rax - 40], -1
	jne .Ld810b
	mov ecx, dword ptr [rsp + 4*rax - 24]
	mov dword ptr [rsp + 4*rax - 40], ecx
.Ld810b:
	inc rax
	jmp .Ld80f6
.Ld8110:
	vmovaps xmm0, xmmword ptr [rsp - 40]
	ret
	.size fill_missing_vector_parts, . - fill_missing_vector_parts
.endif

// Unsure: marks which of the 56 tracked bones have usable cloth vertex data.
.ifndef FROM_C_check_bone_vertex_coverage
	.section .text.check_bone_vertex_coverage,"ax",@progbits
	.globl check_bone_vertex_coverage
	.type check_bone_vertex_coverage,@function
check_bone_vertex_coverage:
	push rbp
	push r14
	push rbx
	sub rsp, 128
	vxorps xmm0, xmm0, xmm0
	xor ecx, ecx
	lea rax, [rip + dive_pose_state]
	mov edx, 1
	mov esi, 1287
	vmovups ymmword ptr [rsp + 96], ymm0
	vmovups ymmword ptr [rsp - 16], ymm0
	vmovups ymmword ptr [rsp - 48], ymm0
	vmovups ymmword ptr [rsp - 80], ymm0
	vmovups ymmword ptr [rsp - 112], ymm0
	vmovups ymmword ptr [rsp + 80], ymm0
	vmovups ymmword ptr [rsp + 48], ymm0
	vmovups ymmword ptr [rsp + 16], ymm0
.Ld81ca:
	cmp rcx, 56
	je .Ld821c
	movzx r8d, word ptr [rax + 2*rcx + 186]
	test r8w, r8w
	js .Ld8217
	movzx r8d, r8w
	mov r9, qword ptr [rdi + 8]
	imul r8, r8, 10
	movzx r8d, word ptr [r9 + r8 + 2]
	xor r9d, r9d
.Ld81f4:
	cmp r9d, 4
	jae .Ld8217
	lea r10d, [r8 + r9]
	add r9d, 3
	bextr r11d, r10d, esi
	shr r10b, 2
	shlx r10d, edx, r10d
	or dword ptr [rsp + 4*r11 - 112], r10d
	jmp .Ld81f4
.Ld8217:
	inc rcx
	jmp .Ld81ca
.Ld821c:
	vpbroadcastw xmm0, word ptr [rip + animations_short_244916]
	mov ecx, dword ptr [rdi + 16]
	xor edx, edx
	mov esi, 1287
.Ld822f:
	cmp rdx, rcx
	je .Ld82f3
	mov r8, qword ptr [rdi + 8]
	imul r9, rdx, 10
	vmovd xmm1, dword ptr [r8 + r9]
	vpand xmm1, xmm1, xmm0
	vpmovzxwd xmm1, xmm1
	vmovq qword ptr [rsp - 128], xmm1
	movzx r9d, word ptr [r8 + r9 + 4]
	and r9d, 32767
	mov dword ptr [rsp - 120], r9d
	xor r9d, r9d
.Ld826a:
	cmp r9, 3
	je .Ld82eb
	mov r10d, dword ptr [rsp + 4*r9 - 128]
	mov ebx, r10d
	bextr r11d, r10d, esi
	shr bl, 2
	shrx r11d, dword ptr [rsp + 4*r11 - 112], ebx
	lea ebx, [r10 + 3]
	bextr r14d, ebx, esi
	shr bl, 2
	shrx ebx, dword ptr [rsp + 4*r14 - 112], ebx
	or ebx, r11d
	test bl, 1
	jne .Ld82a7
.Ld82a2:
	inc r9
	jmp .Ld826a
.Ld82a7:
	xor r11d, r11d
.Ld82aa:
	cmp r11, 56
	je .Ld82a2
	movsx rbx, word ptr [rax + 2*r11 + 186]
	test rbx, rbx
	js .Ld82de
	imul rbx, rbx, 10
	movzx ebp, word ptr [r8 + rbx + 2]
	xor ebx, ebx
	and ebp, 32767
	sub ebp, r10d
	add ebp, 3
	cmp ebp, 7
	setb bl
	jmp .Ld82e0
.Ld82de:
	xor ebx, ebx
.Ld82e0:
	add word ptr [rsp + 2*r11 + 16], bx
	inc r11
	jmp .Ld82aa
.Ld82eb:
	inc rdx
	jmp .Ld822f
.Ld82f3:
	xor ecx, ecx
.Ld82f5:
	cmp rcx, 56
	je .Ld8335
	cmp word ptr [rsp + 2*rcx + 16], 1
	jne .Ld8327
	cmp dword ptr [rdi + 20], 0
	mov dl, 1
	jne .Ld8329
	movsx rdx, word ptr [rax + 2*rcx + 186]
	mov rsi, qword ptr [rdi + 8]
	imul rdx, rdx, 10
	cmp word ptr [rsi + rdx + 2], 0
	setns dl
	jmp .Ld8329
.Ld8327:
	xor edx, edx
.Ld8329:
	mov byte ptr [rcx + rax + 298], dl
	inc rcx
	jmp .Ld82f5
.Ld8335:
	add rsp, 128
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
	.size check_bone_vertex_coverage, . - check_bone_vertex_coverage
.endif

// Walks up the parent bones and sums their rotation and position.
.ifndef FROM_C_accumulate_parent_bone_transform
	.section .text.accumulate_parent_bone_transform,"ax",@progbits
	.globl accumulate_parent_bone_transform
	.type accumulate_parent_bone_transform,@function
accumulate_parent_bone_transform:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	vmovaps xmm0, xmmword ptr [rip + block_2414b0]
	mov r13d, edx
	mov r15, rsi
	mov r12, rdi
	xor ebx, ebx
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 56], r8
	vmovaps xmmword ptr [rcx], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [r8], xmm0
.Ld837d:
	test r13d, r13d
	jle .Ld83f8
	cmp ebx, 64
	jae .Ld83f8
	mov rdi, r12
	mov rsi, r15
	mov edx, r13d
	call read_bone_rotation
	mov rdi, r12
	mov rsi, r15
	mov edx, r13d
	vmovaps xmmword ptr [rbp - 80], xmm0
	call read_bone_position
	mov r14, qword ptr [rbp - 56]
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm1, xmmword ptr [r14]
	call rotate_vector_by_quaternion
	vaddps xmm0, xmm0, xmmword ptr [rbp - 96]
	vmovaps xmmword ptr [r14], xmm0
	mov r14, qword ptr [rbp - 48]
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm1, xmmword ptr [r14]
	call multiply_quaternions
	call normalize_vector4
	mov eax, r13d
	vmovaps xmmword ptr [r14], xmm0
	inc ebx
	imul rax, rax, 80
	movsx r13d, word ptr [r15 + rax + 70]
	jmp .Ld837d
.Ld83f8:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size accumulate_parent_bone_transform, . - accumulate_parent_bone_transform
.endif

// Checks that a cloth vertex appears in only one nearby triangle corner.
.ifndef FROM_C_is_vertex_used_once
	.section .text.is_vertex_used_once,"ax",@progbits
	.globl is_vertex_used_once
	.type is_vertex_used_once,@function
is_vertex_used_once:
	push rbp
	push rbx
	mov ecx, dword ptr [rdi + 16]
	mov eax, esi
	mov r8d, 32767
	xor r9d, r9d
	and eax, 32767
	add eax, 3
	imul rdx, rcx, 10
	xor ecx, ecx
.Ld8480:
	cmp rdx, r9
	je .Ld84ce
	mov r10, qword ptr [rdi + 8]
	mov ebx, eax
	mov ebp, eax
	movzx r11d, word ptr [r10 + r9]
	and r11d, r8d
	sub ebx, r11d
	movzx r11d, word ptr [r10 + r9 + 2]
	movzx r10d, word ptr [r10 + r9 + 4]
	and r11d, r8d
	sub ebp, r11d
	xor r11d, r11d
	cmp ebp, 7
	mov ebp, eax
	setb r11b
	and r10d, r8d
	sub ebp, r10d
	cmp ebx, 7
	adc ecx, 0
	cmp ebp, 7
	adc ecx, r11d
	add r9, 10
	jmp .Ld8480
.Ld84ce:
	xor eax, eax
	cmp ecx, 1
	jne .Ld84ea
	cmp dword ptr [rdi + 20], 0
	setne al
	cmp esi, 32768
	setb cl
	or cl, al
	movzx eax, cl
.Ld84ea:
	pop rbx
	pop rbp
	ret
	.size is_vertex_used_once, . - is_vertex_used_once
.endif

// Poses the vertices of every extra cloth piece of a character.
.ifndef FROM_C_apply_pose_to_cloth_pieces
	.section .text.apply_pose_to_cloth_pieces,"ax",@progbits
	.globl apply_pose_to_cloth_pieces
	.type apply_pose_to_cloth_pieces,@function
apply_pose_to_cloth_pieces:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov eax, dword ptr [rsi + 20]
	mov qword ptr [rbp - 80], r8
	mov dword ptr [rbp - 44], ecx
	mov qword ptr [rbp - 88], rdx
	mov qword ptr [rbp - 56], rdi
	mov qword ptr [rbp - 72], rsi
	cmp eax, 48
	ja .Ld8746
	mov rcx, qword ptr [rbp - 72]
	mov eax, eax
	mov qword ptr [rbp - 96], rax
	mov eax, dword ptr [rbp - 44]
	mov r12, qword ptr [rcx + 408]
	mov r15d, eax
	neg r15d
	push 1
	pop r14
	mov dword ptr [rbp - 48], eax
.Ld8620:
	cmp r14, qword ptr [rbp - 96]
	jae .Ld8746
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Ld8746
	mov rcx, qword ptr [rbp - 72]
	lea eax, [8*r14]
	mov r13, qword ptr [rcx + rax + 24]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .Ld865d
	mov rbx, qword ptr [r13 + 40]
	jmp .Ld865f
.Ld865d:
	xor ebx, ebx
.Ld865f:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Ld8746
	movzx ecx, word ptr [r13 + 108]
	test ecx, ecx
	je .Ld8746
	mov rax, qword ptr [rbp - 56]
	mov eax, dword ptr [rax + 16]
	sub eax, dword ptr [rbp - 48]
	cmp eax, ecx
	jb .Ld8746
	mov eax, dword ptr [rbp - 48]
	mov r9d, dword ptr [rbp - 44]
	mov qword ptr [rbp - 104], r14
	mov r14d, ecx
	mov dword ptr [rbp - 60], ecx
	mov r13d, eax
.Ld86a2:
	sub r14, 1
	jb .Ld8734
	lea eax, [r15 + r13]
	movsx esi, word ptr [r12 + 2*rax]
	test esi, esi
	movzx eax, si
	setg cl
	cmp r9d, esi
	seta dl
	test cl, dl
	je .Ld870c
	mov ecx, esi
	imul rdx, rcx, 80
	mov rcx, qword ptr [rbp - 88]
	movsx ecx, word ptr [rcx + rdx + 70]
	test ecx, ecx
	jg .Ld8728
	mov r8, qword ptr [rbp - 80]
	movzx edi, si
	shr edi, 5
	mov r8d, dword ptr [r8 + 4*rdi]
	bt r8d, eax
	jb .Ld8728
	add rdx, qword ptr [rbp - 88]
	push 1
	pop r9
	shlx eax, r9d, eax
	mov r9, qword ptr [rbp - 80]
	or r8d, eax
	mov dword ptr [r9 + 4*rdi], r8d
	mov rdi, qword ptr [rbp - 56]
	jmp .Ld871c
.Ld870c:
	test eax, eax
	jne .Ld8728
	mov rdi, qword ptr [rbp - 56]
	mov esi, r13d
	mov rdx, rbx
	xor ecx, ecx
.Ld871c:
	xor r8d, r8d
	call flip_cloth_vertex_pair
	mov r9d, dword ptr [rbp - 44]
.Ld8728:
	inc r13d
	add rbx, 80
	jmp .Ld86a2
.Ld8734:
	mov eax, dword ptr [rbp - 60]
	mov r14, qword ptr [rbp - 104]
	add dword ptr [rbp - 48], eax
	inc r14
	jmp .Ld8620
.Ld8746:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_pose_to_cloth_pieces, . - apply_pose_to_cloth_pieces
.endif

// Computes new limb rotations of the flipped pose and writes them.
.ifndef FROM_C_turn_leg_bones_for_flip
	.section .text.turn_leg_bones_for_flip,"ax",@progbits
	.globl turn_leg_bones_for_flip
	.type turn_leg_bones_for_flip,@function
turn_leg_bones_for_flip:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	imul r15d, edx, 28
	lea rax, [rip + dive_pose_state]
	mov dword ptr [rbp - 132], edx
	lea r12, [rbp - 224]
	lea rcx, [rbp - 208]
	vmovaps xmmword ptr [rbp - 64], xmm2
	vmovaps xmmword ptr [rbp - 160], xmm1
	vmovaps xmmword ptr [rbp - 176], xmm0
	mov rbx, rsi
	mov r14, rdi
	mov r8, r12
	movsx eax, word ptr [rax + 2*r15 + 186]
	movsxd r13, eax
	imul rax, r13, 80
	movsx edx, word ptr [rsi + rax + 70]
	call accumulate_parent_bone_transform
	vmovaps xmm0, xmmword ptr [r12]
	lea rax, [rbp - 208]
	mov rdi, r14
	mov rsi, rbx
	mov edx, r13d
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovaps xmm0, xmmword ptr [rax]
	vmovaps xmmword ptr [rbp - 128], xmm0
	call read_bone_position
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 128]
	call rotate_vector_by_quaternion
	vaddps xmm0, xmm0, xmmword ptr [rbp - 112]
	vmovaps xmm1, xmmword ptr [rbp - 160]
	lea r13, [rip + dive_pose_state]
	mov rdi, r14
	mov rsi, rbx
	movsx edx, word ptr [r13 + 2*r15 + 188]
	vsubps xmm0, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	call read_bone_position
	movsx r13d, word ptr [r13 + 2*r15 + 190]
	mov rdi, r14
	mov rsi, rbx
	vmovaps xmmword ptr [rbp - 112], xmm0
	mov r12, r15
	mov qword ptr [rbp - 160], r14
	mov edx, r13d
	call read_bone_position
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vsqrtss xmm0, xmm0, xmm0
	vmovss xmm2, dword ptr [rip + int_240234]
	vaddss xmm1, xmm1, dword ptr [rbp - 112]
	vmulss xmm1, xmm1, dword ptr [rip + int_23fdb0]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovaps xmmword ptr [rbp - 192], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	call normalize_vector4
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	call dot_product_4d
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vbroadcastss xmm0, xmm0
	vfnmadd213ps xmm0, xmm1, xmmword ptr [rbp - 64]
	call normalize_vector4
	vmovaps xmm6, xmmword ptr [rbp - 192]
	vmovaps xmm5, xmmword ptr [rbp - 112]
	vmovaps xmm2, xmmword ptr [rbp - 96]
	vmovss xmm4, dword ptr [rip + int_23ffc8]
	vmulss xmm1, xmm6, xmm6
	vfmadd231ss xmm1, xmm5, xmm5
	vfnmadd231ss xmm1, xmm2, xmm2
	vaddss xmm2, xmm5, xmm5
	vmulss xmm2, xmm2, xmm6
	vdivss xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vminss xmm3, xmm2, xmm1
	vcmpltss xmm1, xmm1, xmm4
	vblendvps xmm1, xmm3, xmm4, xmm1
	vbroadcastss xmm3, xmm1
	vfnmadd213ss xmm1, xmm1, xmm2
	vmovaps xmm2, xmmword ptr [rbp - 80]
	vsqrtss xmm1, xmm1, xmm1
	vbroadcastss xmm1, xmm1
	vmulps xmm4, xmm0, xmm1
	vbroadcastss xmm0, xmm5
	vbroadcastss xmm1, xmm6
	vfmadd231ps xmm4, xmm2, xmm3
	vmulps xmm0, xmm0, xmm4
	vmovaps xmmword ptr [rbp - 64], xmm4
	vfmsub231ps xmm0, xmm2, xmm1
	call normalize_vector4
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	call cross_product
	call normalize_vector4
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	call make_quaternion_from_axes
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	call make_quaternion_from_axes
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 128]
	vmovaps xmm1, xmmword ptr [rbp - 112]
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmmword ptr [rbp - 128], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .Ld89ed
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovaps xmm1, xmmword ptr [rbp - 176]
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	call multiply_quaternions
	jmp .Ld89f9
.Ld89ed:
	movsxd rax, r13d
	imul rax, rax, 80
	vmovups xmm0, xmmword ptr [rbx + rax]
.Ld89f9:
	call normalize_vector4
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 128]
	mov r14, qword ptr [rbp - 160]
	mov r15, r12
	mov rsi, rbx
	mov edx, r15d
	mov rdi, r14
	call write_bone_rotation
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovaps xmm1, xmmword ptr [rbp - 96]
	or r12d, 1
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	call multiply_quaternions
	call normalize_vector4
	mov rdi, r14
	mov rsi, rbx
	mov edx, r12d
	call write_bone_rotation
	vmovaps xmm0, xmmword ptr [rbp - 64]
	mov edx, r15d
	mov rdi, r14
	mov rsi, rbx
	or edx, 2
	call write_bone_rotation
	lea r12, [rip + dive_pose_state]
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	vmovaps xmm0, xmmword ptr [rbp - 128]
	mov edx, r15d
	mov rdi, r14
	mov rsi, rbx
	movsx rax, word ptr [r12 + 2*r15 + 186]
	or edx, 3
	imul rcx, rax, 80
	add rcx, rbx
	call spread_twist_over_bones
	movsx rax, word ptr [r12 + 2*r15 + 190]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovaps xmm0, xmmword ptr [rbp - 64]
	lea edx, [r15 + 6]
	mov rdi, r14
	mov rsi, rbx
	mov qword ptr [rbp - 96], rbx
	imul rcx, rax, 80
	add rcx, rbx
	call spread_twist_over_bones
	mov r12d, dword ptr [rbp - 132]
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	mov rbx, qword ptr [rbp - 96]
	add r15, 9
	lea r13, [rip + animations_data_2659a0]
	lea rcx, [rip + dive_pose_state]
	mov qword ptr [rbp - 112], r15
	xor r15d, r15d
	imul rax, r12, 76
	imul rdx, r12, 56
	add r13, rax
	lea r14, [rdx + rcx + 204]
	vmovaps xmmword ptr [rbp - 80], xmm0
.Ld8b0e:
	cmp r15, 19
	je .Ld8b9e
	lea rax, [rip + dive_pose_state]
	vxorps xmm0, xmm0, xmm0
	vmovss xmm1, dword ptr [rax + 4*r12 + 36]
	vucomiss xmm1, xmm0
	jb .Ld8b9e
	movsx edx, word ptr [r14 + 2*r15]
	test edx, edx
	jle .Ld8b96
	xor edi, edi
	mov rsi, rbx
	vmovss dword ptr [rbp - 64], xmm1
	call read_bone_rotation
	vmovaps xmmword ptr [rbp - 128], xmm0
	vmovss xmm0, dword ptr [r13 + 4*r15]
	vmovaps xmm1, xmmword ptr [rip + block_2414b0]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 80]
	vmulss xmm0, xmm0, dword ptr [rbp - 64]
	vinsertps xmm0, xmm1, xmm0, 32
	call normalize_vector4
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 128]
	call multiply_quaternions
	mov rax, qword ptr [rbp - 112]
	mov rdi, qword ptr [rbp - 160]
	mov rsi, rbx
	lea edx, [rax + r15]
	call write_bone_rotation
.Ld8b96:
	inc r15
	jmp .Ld8b0e
.Ld8b9e:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size turn_leg_bones_for_flip, . - turn_leg_bones_for_flip
.endif

// Reads a bone's rotation from the cloth data or the skeleton.
.ifndef FROM_C_read_bone_rotation
	.section .text.read_bone_rotation,"ax",@progbits
	.globl read_bone_rotation
	.type read_bone_rotation,@function
read_bone_rotation:
	test rdi, rdi
	je .Ld8c04
	push rbp
	mov rbp, rsp
	movsxd rcx, edx
	mov rax, qword ptr [rdi + 8]
	imul rdx, rcx, 10
	imul ecx, ecx, 80
	movsxd rcx, ecx
	movzx eax, word ptr [rax + rdx + 2]
	add rsi, rcx
	and eax, 32767
	shl eax, 2
	add rax, qword ptr [rdi]
	mov rdi, rax
	call fill_missing_vector_parts
	pop rbp
	jmp normalize_vector4
.Ld8c04:
	movsxd rax, edx
	imul rax, rax, 80
	vmovups xmm0, xmmword ptr [rsi + rax]
	jmp normalize_vector4
	.size read_bone_rotation, . - read_bone_rotation
.endif

// Reads a bone's position from the cloth data or the skeleton.
.ifndef FROM_C_read_bone_position
	.section .text.read_bone_position,"ax",@progbits
	.globl read_bone_position
	.type read_bone_position,@function
read_bone_position:
	test rdi, rdi
	je .Ld8c4e
	push rbp
	mov rbp, rsp
	movsxd rcx, edx
	mov rax, qword ptr [rdi + 8]
	imul rdx, rcx, 10
	imul ecx, ecx, 80
	movsxd rcx, ecx
	movzx eax, word ptr [rax + rdx]
	lea rsi, [rsi + rcx + 16]
	and eax, 32767
	shl eax, 2
	add rax, qword ptr [rdi]
	mov rdi, rax
	call fill_missing_vector_parts
	pop rbp
	jmp .Ld8c5b
.Ld8c4e:
	movsxd rax, edx
	imul rax, rax, 80
	vmovups xmm0, xmmword ptr [rsi + rax + 16]
.Ld8c5b:
	vxorps xmm1, xmm1, xmm1
	vblendps xmm0, xmm0, xmm1, 8
	ret
	.size read_bone_position, . - read_bone_position
.endif

// Turns one cloth particle's position and rotation into the flipped pose.
.ifndef FROM_C_flip_cloth_vertex_pair
	.section .text.flip_cloth_vertex_pair,"ax",@progbits
	.globl flip_cloth_vertex_pair
	.type flip_cloth_vertex_pair,@function
flip_cloth_vertex_pair:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov r13, rdx
	mov edx, esi
	mov dword ptr [rbp - 96], ecx
	mov rcx, qword ptr [rdi + 8]
	mov rax, qword ptr [rdi]
	mov r14, rdi
	mov esi, 32767
	mov rbx, r8
	imul rdx, rdx, 10
	movzx r15d, word ptr [rcx + rdx + 2]
	movzx ecx, word ptr [rcx + rdx]
	mov edi, r15d
	mov dword ptr [rbp - 68], ecx
	and edi, esi
	and esi, ecx
	lea rdi, [rax + 4*rdi]
	lea r12, [rax + 4*rsi]
	mov rsi, r13
	mov qword ptr [rbp - 104], rdi
	call fill_missing_vector_parts
	lea rsi, [r13 + 16]
	mov rdi, r12
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 136], r12
	call fill_missing_vector_parts
	vmovss xmm1, dword ptr [rip + flip_pose_weight]
	vmovaps xmmword ptr [rbp - 176], xmm0
	test rbx, rbx
	je .Ld8cf7
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .Ld8d0d
.Ld8cf7:
	mov rax, qword ptr [rbp - 104]
	vmovss dword ptr [rbp - 128], xmm1
	vmovups xmm0, xmmword ptr [rax]
	call was_quaternion_written_recently
	test eax, eax
	je .Ld8d1f
.Ld8d0d:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ld8d1f:
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_2400c0]
	jbe .Ld8d0d
	vmovss xmm1, dword ptr [rip + int_24092c]
	vucomiss xmm1, xmm0
	jbe .Ld8d0d
	mov rdi, r14
	mov esi, r15d
	call is_vertex_used_once
	test eax, eax
	je .Ld8d0d
	test rbx, rbx
	je .Ld8db1
	vmovss xmm1, dword ptr [rbx]
	vmovsd xmm0, qword ptr [rbx + 4]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x71,0x0c,0x0d,0x44,0x87,0x16,0x00,0x0c
.else
	.byte 0xc4,0xe3,0x71,0x0c,0x0d,0x7f,0x89,0x16,0x00,0x0c
.endif
	vshufps xmm0, xmm1, xmm0, 76
	vshufps xmm0, xmm0, xmm0, 120
	call normalize_vector4
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovups xmm0, xmmword ptr [r13]
	call normalize_vector4
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	call multiply_quaternions
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rbp - 128]
	call slerp_quaternions
	jmp .Ld8e6f
.Ld8db1:
	mov ebx, dword ptr [rbp - 96]
	vxorps xmm1, xmm1, xmm1
	mov eax, ebx
	shr eax, 31
	shl eax, 4
	vmovaps xmm0, xmmword ptr [r14 + rax + 32]
	test ebx, ebx
	jns .Ld8dd1
	vmovaps xmm1, xmmword ptr [r14 + 64]
.Ld8dd1:
	vmovaps xmmword ptr [rbp - 128], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vmovaps xmmword ptr [rbp - 160], xmm0
	call multiply_quaternions
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vsubps xmm1, xmm0, xmmword ptr [rbp - 128]
	vmovaps xmm0, xmmword ptr [rbp - 160]
	call rotate_vector_by_quaternion
	vaddps xmm0, xmm0, xmmword ptr [rbp - 128]
	vxorps xmm1, xmm1, xmm1
	test ebx, ebx
	jns .Ld8e1a
	vmovaps xmm1, xmmword ptr [r14 + 80]
.Ld8e1a:
	vaddps xmm1, xmm0, xmm1
	vxorps xmm0, xmm0, xmm0
	vblendps xmm0, xmm1, xmm0, 8
	vmovaps xmmword ptr [rbp - 96], xmm1
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_240040]
	vucomiss xmm1, xmm0
	jbe .Ld8e6a
	mov esi, dword ptr [rbp - 68]
	mov rdi, r14
	call is_vertex_used_once
	test eax, eax
	je .Ld8e6a
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov rax, qword ptr [rbp - 136]
	vextractps dword ptr [rax + 8], xmm0, 2
	vmovlps qword ptr [rax], xmm0
.Ld8e6a:
	vmovaps xmm0, xmmword ptr [rbp - 64]
.Ld8e6f:
	call normalize_vector4
	mov rax, qword ptr [rbp - 104]
	vmovups xmmword ptr [rax], xmm0
	lea rax, [rip + flip_pose_data]
	mov ecx, dword ptr [rip + cloth_save_ring_index]
	lea edx, [rcx + 1]
	and ecx, 127
	shl ecx, 4
	mov dword ptr [rip + cloth_save_ring_index], edx
	vmovaps xmmword ptr [rcx + rax + 48], xmm0
	jmp .Ld8d0d
	.size flip_cloth_vertex_pair, . - flip_cloth_vertex_pair
.endif

// Writes a changed bone rotation and remembers it.
.ifndef FROM_C_write_bone_rotation
	.section .text.write_bone_rotation,"ax",@progbits
	.globl write_bone_rotation
	.type write_bone_rotation,@function
write_bone_rotation:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	movsxd r12, edx
	lea r13, [rip + dive_pose_state]
	cmp byte ptr [r12 + r13 + 298], 0
	je .Ld8fba
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov r14, rsi
	mov rbx, rdi
	vmovaps xmm1, xmmword ptr [rbp - 64]
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_23fd1c]
	jbe .Ld8fba
	movsx r15, word ptr [r13 + 2*r12 + 186]
	mov rdi, rbx
	mov rsi, r14
	mov edx, r15d
	call read_bone_rotation
	vmovss xmm2, dword ptr [rip + body_pose_blend_weights]
	vmovaps xmm1, xmmword ptr [rbp - 64]
	call slerp_quaternions
	shl r12, 4
	imul rdx, r15, 10
	vmovaps xmmword ptr [r12 + r13 + 384], xmm0
	mov rcx, qword ptr [rbx + 8]
	vmovups xmm0, xmmword ptr [r12 + r13 + 384]
	mov rax, qword ptr [rbx]
	movzx ecx, word ptr [rcx + rdx + 2]
	and ecx, 32767
	vmovups xmmword ptr [rax + 4*rcx], xmm0
.Ld8fba:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size write_bone_rotation, . - write_bone_rotation
.endif

// Shares a rotation in steps over three chained bones.
.ifndef FROM_C_spread_twist_over_bones
	.section .text.spread_twist_over_bones,"ax",@progbits
	.globl spread_twist_over_bones
	.type spread_twist_over_bones,@function
spread_twist_over_bones:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovups xmm0, xmmword ptr [rcx]
	vmovss dword ptr [rbp - 80], xmm1
	mov r15d, edx
	mov rbx, rsi
	mov qword ptr [rbp - 88], rdi
	call normalize_vector4
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	vmovaps xmm1, xmmword ptr [rbp - 64]
	call multiply_quaternions
	vmulss xmm1, xmm0, dword ptr [rbp - 80]
	vinsertps xmm0, xmm1, xmm0, 246
	call normalize_vector4
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovaps xmmword ptr [rbp - 64], xmm0
	vshufps xmm0, xmm0, xmm0, 255
	mov r15d, r15d
	vandps xmm0, xmm0, xmm1
	vmulss xmm0, xmm0, dword ptr [rip + int_2405d4]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vminss xmm0, xmm1, xmm0
	vdivss xmm0, xmm0, dword ptr [rip + int_23ffcc]
	vmovss dword ptr [rbp - 44], xmm0
	push 3
	pop r14
	lea r12, [rip + dive_pose_state]
	mov r13, r14
.Ld9062:
	sub r13, 1
	jb .Ld90c5
	movsx edx, word ptr [r12 + 2*r15 + 186]
	test edx, edx
	jle .Ld90bd
	xor edi, edi
	mov rsi, rbx
	call read_bone_rotation
	vmovaps xmmword ptr [rbp - 80], xmm0
	vcvtsi2ss xmm0, xmm15, r14d
	vmulss xmm2, xmm0, dword ptr [rbp - 44]
	vmovaps xmm0, xmmword ptr [rip + block_2414b0]
	vmovaps xmm1, xmmword ptr [rbp - 64]
	call slerp_quaternions
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	call multiply_quaternions
	mov rdi, qword ptr [rbp - 88]
	mov rsi, rbx
	mov edx, r15d
	call write_bone_rotation
.Ld90bd:
	inc r15
	mov r14, r13
	jmp .Ld9062
.Ld90c5:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size spread_twist_over_bones, . - spread_twist_over_bones
.endif

// Reads the rotation and position of a bone's parent.
.ifndef FROM_C_read_parent_bone_transform
	.section .text.read_parent_bone_transform,"ax",@progbits
	.globl read_parent_bone_transform
	.type read_parent_bone_transform,@function
read_parent_bone_transform:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, qword ptr [rdi]
	mov r13d, dword ptr [rdi + 472]
	mov r14, rcx
	mov rbx, rdx
	mov r12d, esi
	mov rdi, r15
	call is_valid_pointer
	cmp r13d, 4096
	setb cl
	test r12d, r12d
	setns dl
	and dl, al
	and dl, cl
	cmp r12d, r13d
	setb cl
	xor eax, eax
	and cl, dl
	cmp cl, 1
	jne .Ld91f2
	mov ecx, r13d
	mov esi, r12d
	imul rdx, rcx, 96
	add rdx, r15
	movzx edx, word ptr [rdx + 2*rsi + 48]
	movsx edx, dx
	test dx, dx
	setns sil
	cmp ecx, edx
	seta dil
	and dil, sil
	cmp dil, 1
	jne .Ld91f2
	imul rax, rcx, 48
	add r15, rax
	mov eax, edx
	imul r12, rax, 48
	vmovups xmm0, xmmword ptr [r12 + r15 + 48]
	call normalize_vector4
	vmovaps xmmword ptr [rbx], xmm0
	vmovsd xmm0, qword ptr [r12 + r15 + 64]
	vinsertps xmm0, xmm0, dword ptr [r12 + r15 + 72], 40
	vmovaps xmmword ptr [r14], xmm0
	vmovaps xmm0, xmmword ptr [rbx]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vxorps xmm1, xmm1, xmm1
	xor eax, eax
	vucomiss xmm0, xmm1
	seta al
.Ld91f2:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_parent_bone_transform, . - read_parent_bone_transform
.endif

// Adds a cloth object to a short list and sets its flag bit.
.ifndef FROM_C_track_posed_cloth_object
	.section .text.track_posed_cloth_object,"ax",@progbits
	.globl track_posed_cloth_object
	.type track_posed_cloth_object,@function
track_posed_cloth_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov eax, dword ptr [rdi]
	mov rbx, rsi
	mov r14, rdi
	cmp dword ptr [rdi + 4], eax
	je .Ld9221
	mov dword ptr [r14 + 4], eax
	and dword ptr [r14 + 8], 0
.Ld9221:
	xor r15d, r15d
	test eax, eax
	je .Ld9293
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Ld9293
	mov rdi, qword ptr [rbx + 96]
	call is_valid_pointer
	test eax, eax
	je .Ld9293
	mov eax, dword ptr [r14 + 8]
	cmp rax, 8
	je .Ld9293
	xor ecx, ecx
.Ld924d:
	cmp rax, rcx
	je .Ld9262
	cmp qword ptr [r14 + 8*rcx + 16], rbx
	lea rcx, [rcx + 1]
	jne .Ld924d
	xor r15d, r15d
	jmp .Ld9293
.Ld9262:
	lea ecx, [rax + 1]
	mov dword ptr [r14 + 8], ecx
	mov qword ptr [r14 + 8*rax + 16], rbx
	lock
	inc dword ptr [rip + animations_int_2ce8ac]
	mov al, byte ptr [rbx + 519]
.Ld927b:
	mov ecx, eax
	or cl, 16
	lock
	cmpxchg byte ptr [rbx + 519], cl
	jne .Ld927b
	xor r15d, r15d
	test al, 16
	sete r15b
.Ld9293:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size track_posed_cloth_object, . - track_posed_cloth_object
.endif

// Carries the posed skeleton over to an extra drawable's bones and cloth.
.ifndef FROM_C_apply_emote_to_drawable_mesh
	.section .text.apply_emote_to_drawable_mesh,"ax",@progbits
	.globl apply_emote_to_drawable_mesh
	.type apply_emote_to_drawable_mesh,@function
apply_emote_to_drawable_mesh:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	xor r12d, r12d
	test rsi, rsi
	je .Ld959a
	mov r13d, dword ptr [rbp + 24]
	mov qword ptr [rbp - 48], rdi
	mov rdi, rdx
	mov r15d, r8d
	mov r14, rdx
	mov rbx, rsi
	vmovss dword ptr [rbp - 56], xmm1
	vmovss dword ptr [rbp - 128], xmm0
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 80], r9
	call is_valid_pointer
	test eax, eax
	sete al
	cmp qword ptr [rbp - 64], 0
	sete cl
	cmp qword ptr [rbp - 80], 0
	sete dl
	or dl, cl
	or dl, al
	lea eax, [r15 - 4096]
	cmp eax, 4294963201
	setb al
	or al, dl
	cmp r13d, 4
	setb cl
	or cl, al
	jne .Ld959a
	cmp r15d, dword ptr [r14 + 468]
	jne .Ld959a
	mov rdi, qword ptr [r14]
	mov eax, dword ptr [r14 + 20]
	mov r13d, dword ptr [r14 + 472]
	mov qword ptr [rbp - 72], rax
	mov qword ptr [rbp - 96], rdi
	call is_valid_pointer
	test r13d, r13d
	setne cl
	and cl, al
	cmp cl, 1
	jne .Ld959a
	mov edx, r13d
	cmp edx, r15d
	ja .Ld959a
	mov rax, qword ptr [rbp - 72]
	add eax, -49
	cmp eax, -48
	jb .Ld959a
	mov r12, qword ptr [rbp - 48]
	imul rax, rdx, 96
	mov rcx, qword ptr [rbp - 96]
	xor esi, esi
	mov qword ptr [rbp - 112], 0
	mov qword ptr [rbp - 176], rdx
	lea rdi, [r12 + 235936]
	lea rax, [rcx + rax + 48]
	mov qword ptr [rbp - 120], rax
	mov qword ptr [rbp - 144], rdi
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x4b,0x6c,0xf2,0xff
.else
	.byte 0x67,0xe8,0x26,0x6a,0xf2,0xff
.endif
	vpbroadcastw xmm0, word ptr [rip + animations_short_244918]
	vmovss xmm1, dword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 64]
	lea rax, [r12 + 39328]
	mov qword ptr [rbp - 136], rax
	xor eax, eax
	vmovdqa xmmword ptr [rbp - 240], xmm0
.Ld93e0:
	cmp rax, qword ptr [rbp - 72]
	je .Ld9588
	mov r13, qword ptr [r14 + 8*rax + 24]
	mov qword ptr [rbp - 160], rax
	mov rdi, r13
	call is_valid_pointer
	xor r12d, r12d
	test eax, eax
	je .Ld959a
	mov rdi, qword ptr [r13 + 40]
	movzx r13d, word ptr [r13 + 108]
	mov qword ptr [rbp - 88], rdi
	call is_valid_pointer
	test eax, eax
	je .Ld959a
	test r13w, r13w
	je .Ld959a
	mov r8, qword ptr [rbp - 112]
	mov ecx, r15d
	movzx eax, r13w
	sub ecx, r8d
	cmp ecx, eax
	jb .Ld959a
	cmp qword ptr [rbp - 160], 0
	jne .Ld945a
	cmp dword ptr [r14 + 464], eax
	jne .Ld959a
.Ld945a:
	vmovss xmm1, dword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 144]
	mov ecx, eax
	xor edx, edx
	mov qword ptr [rbp - 168], rcx
.Ld9475:
	cmp rdx, rcx
	je .Ld9572
	mov rcx, qword ptr [rbp - 120]
	lea edi, [r8 + rdx]
	movsx ecx, word ptr [rcx + 2*rdi]
	cmp ecx, -1
	je .Ld955e
	cmp dword ptr [rbp - 176], ecx
	jbe .Ld959a
	movsxd r8, ecx
	cmp byte ptr [r9 + r8], 0
	jne .Ld959a
	imul rdi, rdi, 10
	mov byte ptr [r9 + r8], 1
	xor r8d, r8d
	vmovd xmm0, dword ptr [rsi + rdi]
	imul esi, ecx, 48
	mov rdi, qword ptr [rbp - 88]
	vpand xmm0, xmm0, xmmword ptr [rbp - 240]
	vpshufb xmm0, xmm0, xmmword ptr [rip + animations_block_2415f0]
	movsxd rsi, esi
	add rsi, qword ptr [rbp - 136]
	vmovq qword ptr [rbp - 224], xmm0
	push 4
	pop r9
.Ld94ec:
	cmp r8, 2
	je .Ld954f
	mov r10d, dword ptr [rbp + 4*r8 - 224]
	mov ecx, dword ptr [rbp + 24]
	lea r11d, [r10 + 4]
	cmp r11d, ecx
	ja .Ld959a
	mov rcx, qword ptr [rbp - 80]
	xor r11d, r11d
	lea r10, [rcx + 4*r10]
.Ld9515:
	cmp r9, r11
	je .Ld953f
	mov ecx, dword ptr [r10 + 4*r11]
	cmp ecx, -1
	jne .Ld9527
	mov ecx, dword ptr [rdi + 4*r11]
.Ld9527:
	mov r13d, ecx
	not r13d
	test r13d, 2139095040
	je .Ld959a
	mov dword ptr [rsi + 4*r11], ecx
	inc r11
	jmp .Ld9515
.Ld953f:
	inc r8
	dec r9
	add rdi, 16
	add rsi, 16
	jmp .Ld94ec
.Ld954f:
	mov rsi, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 112]
	mov r9, qword ptr [rbp - 144]
.Ld955e:
	add qword ptr [rbp - 88], 80
	mov rcx, qword ptr [rbp - 168]
	inc rdx
	jmp .Ld9475
.Ld9572:
	add r8d, eax
	mov rax, qword ptr [rbp - 160]
	mov qword ptr [rbp - 112], r8
	inc rax
	jmp .Ld93e0
.Ld9588:
	xor r12d, r12d
	cmp r15d, dword ptr [rbp - 112]
	jne .Ld959a
	mov rax, qword ptr [r14]
	cmp rax, qword ptr [rbp - 96]
	je .Ld95af
.Ld959a:
	mov eax, r12d
	add rsp, 232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ld95af:
	mov r13, qword ptr [rbp - 48]
	mov edx, r15d
	mov ecx, dword ptr [rbp + 24]
	mov rdi, r13
	vmovss dword ptr [r13 + 64], xmm1
	call find_single_triangle_vertices
	test eax, eax
	je .Ld959a
	vmovss xmm0, dword ptr [rbp - 128]
	mov ecx, dword ptr [rbp + 32]
	mov r8, qword ptr [rbp - 136]
	lea rax, [r13 + 39264]
	lea r9, [r13 + 240032]
	mov rdx, r14
	mov rdi, r13
	mov rsi, rbx
	mov qword ptr [rsp], rax
	mov r14, r9
	call apply_emote_frame_to_skeleton
	test eax, eax
	je .Ld959a
	cmp qword ptr [r13 + 40], 0
	je .Ld959a
	cmp qword ptr [r13 + 8], 0
	je .Ld959a
	mov rax, qword ptr [rbp - 48]
	cmp r15d, dword ptr [rax + 36]
	jne .Ld959a
	mov rax, qword ptr [rbp - 48]
	mov eax, dword ptr [rax + 52]
	add eax, -97
	cmp eax, -95
	jb .Ld959a
	mov rax, qword ptr [rbp - 48]
	cmp word ptr [rax + 2326], 0
	js .Ld959a
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rax + 14676], 256
	ja .Ld959a
	mov rdx, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp + 16]
	mov rax, rdx
	sub rax, rcx
	sub rcx, rdx
	cmovb rcx, rax
	mov eax, dword ptr [rbp + 24]
	lea eax, [4*rax]
	mov qword ptr [rbp - 128], rax
	cmp rcx, rax
	jb .Ld959a
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 64]
	mov edx, r15d
	mov ecx, dword ptr [rbp + 24]
	call find_single_triangle_vertices
	test eax, eax
	je .Ld959a
	mov rax, qword ptr [rbp - 48]
	add rax, 2320
	mov qword ptr [rbp - 96], rax
	movsx eax, word ptr [rax]
	cmp r15d, eax
	jbe .Ld959a
	mov rcx, qword ptr [rbp - 48]
	cmp dword ptr [rcx + 14676], 0
	jne .Ld959a
	cdqe
	mov rcx, qword ptr [rbp - 64]
	mov rbx, qword ptr [rbp - 48]
	imul rax, rax, 10
	mov rdi, rbx
	movzx esi, word ptr [rcx + rax]
	call is_vertex_used_exactly_once
	mov ecx, dword ptr [rbx + 52]
	mov qword ptr [rbp - 88], rax
	lea r13, [rbx + 2416]
	mov qword ptr [rbp - 56], 0
	mov eax, ecx
	mov dword ptr [rbp - 120], ecx
	sar eax, 31
	andn eax, eax, ecx
	mov qword ptr [rbp - 72], rax
.Ld9705:
	mov rax, qword ptr [rbp - 56]
	cmp qword ptr [rbp - 72], rax
	je .Ld97db
	cmp word ptr [r13 - 90], 0
	js .Ld97ce
	movsx eax, word ptr [r13 - 96]
	xor r12d, r12d
	cmp r15d, eax
	jbe .Ld959a
	movsxd rbx, eax
	xor eax, eax
	cmp qword ptr [rbp - 56], 0
	mov rsi, r13
	setne al
	imul rcx, rbx, 10
	add rcx, qword ptr [rbp - 64]
	lea edx, [rax + 3]
	movzx eax, word ptr [rcx + 2*rax]
	mov rcx, qword ptr [rbp - 80]
	and eax, 32767
	lea rdi, [rcx + 4*rax]
	call do_floats_match_ignoring_nan
	test eax, eax
	je .Ld959a
	cmp qword ptr [rbp - 56], 0
	je .Ld978e
	cmp byte ptr [r14 + rbx], 0
	je .Ld978e
	lea rdi, [r13 - 16]
	mov rsi, r13
	push 16
	pop rdx
	call memcmp
	test eax, eax
	jne .Ld959a
.Ld978e:
	vmovaps xmm0, xmmword ptr [r13 - 16]
	vmovaps xmm1, xmm0
	call dot_product_4d
	cmp qword ptr [rbp - 56], 0
	je .Ld97bc
	vucomiss xmm0, dword ptr [rip + int_2400c0]
	jbe .Ld959a
	vmovss xmm1, dword ptr [rip + int_24092c]
	jmp .Ld97c4
.Ld97bc:
	vmovss xmm1, dword ptr [rip + int_240040]
.Ld97c4:
	vucomiss xmm1, xmm0
	jbe .Ld959a
.Ld97ce:
	inc qword ptr [rbp - 56]
	sub r13, -128
	jmp .Ld9705
.Ld97db:
	xor r13d, r13d
	cmp dword ptr [rbp - 88], 0
	je .Ld9944
.Ld97e8:
	mov rdi, qword ptr [rbp + 16]
	mov rsi, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 128]
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x3d,0x68,0xf2,0xff
.else
	.byte 0x67,0xe8,0x18,0x66,0xf2,0xff
.endif
	mov rax, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 48]
	lea r12, [rip + memcpy]
	xor eax, 1
	mov r15, rax
	shl eax, 7
	lea rbx, [rax + rcx + 2320]
.Ld981a:
	mov rax, qword ptr [rbp - 48]
	movsxd rax, dword ptr [rax + 52]
	cmp r15, rax
	jge .Ld9875
	cmp word ptr [rbx + 6], 0
	js .Ld986c
	movsx rax, word ptr [rbx]
	test r15, r15
	je .Ld984f
	cmp byte ptr [r14 + rax], 0
	jne .Ld986c
	imul rax, rax, 10
	mov rcx, qword ptr [rbp - 64]
	lea rax, [rcx + rax + 2]
	push 16
	jmp .Ld9859
.Ld984f:
	imul rax, rax, 10
	add rax, qword ptr [rbp - 64]
	push 12
.Ld9859:
	pop rdx
	movzx eax, word ptr [rax]
	mov rcx, qword ptr [rbp + 16]
	lea rsi, [rbx + 80]
	lea rdi, [rcx + 4*rax]
	call r12
.Ld986c:
	inc r15
	sub rbx, -128
	jmp .Ld981a
.Ld9875:
	shl r13, 2
	xor eax, eax
.Ld987b:
	cmp r13, rax
	je .Ld98a8
	mov ecx, dword ptr [rbp + rax - 184]
	mov edx, dword ptr [rbp + 4*rax - 216]
	mov rsi, qword ptr [rbp + 16]
	mov dword ptr [rsi + 4*rcx + 8], edx
	mov rdx, qword ptr [rbp + 4*rax - 224]
	add rax, 4
	mov qword ptr [rsi + 4*rcx], rdx
	jmp .Ld987b
.Ld98a8:
	mov rax, qword ptr [rbp - 48]
	xor ecx, ecx
	add rax, 18860
	push 1
	pop r12
.Ld98b8:
	mov rdx, qword ptr [rbp - 48]
	movsxd rdx, dword ptr [rdx + 14676]
	cmp rcx, rdx
	jge .Ld959a
	mov rdx, qword ptr [rbp - 48]
	cmp byte ptr [rdx + rcx + 244128], 0
	je .Ld9938
	mov dl, byte ptr [rax]
	test dl, 1
	je .Ld9909
	movsx rdx, word ptr [rax - 4]
	mov rsi, qword ptr [rbp - 64]
	vmovups xmm0, xmmword ptr [rax - 60]
	imul rdx, rdx, 10
	movzx edx, word ptr [rsi + rdx + 2]
	mov rsi, qword ptr [rbp + 16]
	and edx, 32767
	vmovups xmmword ptr [rsi + 4*rdx], xmm0
	mov dl, byte ptr [rax]
.Ld9909:
	test dl, 2
	je .Ld9938
	movsx rdx, word ptr [rax - 4]
	mov rsi, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp + 16]
	imul rdx, rdx, 10
	movzx edx, word ptr [rsi + rdx]
	mov esi, dword ptr [rax - 20]
	and edx, 32767
	mov dword ptr [rdi + 4*rdx + 8], esi
	mov rsi, qword ptr [rax - 28]
	mov qword ptr [rdi + 4*rdx], rsi
.Ld9938:
	inc rcx
	add rax, 80
	jmp .Ld98b8
.Ld9944:
	mov rax, qword ptr [rbp - 48]
	vmovaps xmm0, xmmword ptr [rax + 2384]
	vmovaps xmm1, xmmword ptr [rax + 39296]
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	call rotate_vector_by_quaternion
	vmovaps xmmword ptr [rbp - 160], xmm0
	push -4
	pop rax
	mov qword ptr [rbp - 56], rax
.Ld9974:
	cmp qword ptr [rbp - 56], 0
	mov r15d, r13d
	je .Ld9ab8
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	xor r12d, r12d
	movsx eax, word ptr [rax + rcx + 132]
	test eax, eax
	jle .Ld959a
	cmp dword ptr [rbp - 120], eax
	jle .Ld959a
	mov rcx, qword ptr [rbp - 96]
	mov eax, eax
	shl rax, 7
	cmp word ptr [rcx + rax + 2], 0
	jne .Ld959a
	add rax, qword ptr [rbp - 96]
	movsx rbx, word ptr [rax + 6]
	test rbx, rbx
	js .Ld9aae
	movsx rax, word ptr [rax]
	mov rcx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 48]
	imul rax, rax, 10
	movzx esi, word ptr [rcx + rax]
	mov dword ptr [rbp - 72], esi
	call is_vertex_used_exactly_once
	test eax, eax
	je .Ld9aae
	imul rax, rbx, 48
	mov rcx, qword ptr [rbp - 48]
	lea rsi, [rbp - 256]
	vmovsd xmm0, qword ptr [rcx + rax + 39344]
	vinsertps xmm0, xmm0, dword ptr [rcx + rax + 39352], 40
	mov eax, dword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 80]
	lea rdi, [rcx + 4*rax]
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovaps xmmword ptr [rbp - 256], xmm0
	push 3
	pop rdx
	call do_floats_match_ignoring_nan
	test eax, eax
	je .Ld959a
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vmovaps xmm2, xmmword ptr [rbp - 112]
	vaddps xmm1, xmm1, xmmword ptr [rax + 8*rcx + 39296]
	vbroadcastss xmm0, dword ptr [rax + 39312]
	vsubps xmm1, xmm1, xmm2
	vfmadd213ps xmm1, xmm0, xmm2
	vmovaps xmm0, xmm1
	vmovaps xmmword ptr [rbp - 112], xmm1
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_240040]
	vucomiss xmm1, xmm0
	jbe .Ld959a
	vmovaps xmm0, xmmword ptr [rbp - 112]
	mov eax, dword ptr [rbp - 72]
	inc r13d
	mov dword ptr [rbp + 4*r15 - 184], eax
	shl r15, 4
	vmovaps xmmword ptr [rbp + r15 - 224], xmm0
.Ld9aae:
	add qword ptr [rbp - 56], 2
	jmp .Ld9974
.Ld9ab8:
	mov r13, r15
	jmp .Ld97e8
	.size apply_emote_to_drawable_mesh, . - apply_emote_to_drawable_mesh
.endif

// Counts vertex use in triangles and marks which can be moved safely.
.ifndef FROM_C_find_single_triangle_vertices
	.section .text.find_single_triangle_vertices,"ax",@progbits
	.globl find_single_triangle_vertices
	.type find_single_triangle_vertices,@function
find_single_triangle_vertices:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	vpbroadcastw xmm0, word ptr [rip + animations_short_24491a]
	mov rbx, rsi
	lea rsi, [rdi + 244384]
	mov r8d, ecx
	mov r14, rdi
	xor r9d, r9d
	mov r12d, edx
	mov ecx, 32771
	xor eax, eax
	mov rdi, rsi
	rep stosb byte ptr es:[rdi], al
.Ld9afc:
	cmp r9, r12
	je .Ld9b79
	imul rax, r9, 10
	vmovd xmm1, dword ptr [rbx + rax]
	vpand xmm1, xmm1, xmm0
	vpmovzxwd xmm1, xmm1
	vmovq qword ptr [rbp - 56], xmm1
	movzx eax, word ptr [rbx + rax + 4]
	and eax, 32767
	mov dword ptr [rbp - 48], eax
	xor eax, eax
.Ld9b27:
	cmp rax, 3
	je .Ld9b5f
	mov ecx, dword ptr [rbp + 4*rax - 56]
	lea edx, [rcx + 4]
	cmp edx, r8d
	ja .Ld9b64
	xor edx, edx
.Ld9b3b:
	cmp rdx, 4
	je .Ld9b5a
	lea edi, [rcx + rdx]
	mov r10b, byte ptr [rsi + rdi]
	cmp r10b, 1
	ja .Ld9b55
	inc r10b
	mov byte ptr [rsi + rdi], r10b
.Ld9b55:
	inc rdx
	jmp .Ld9b3b
.Ld9b5a:
	inc rax
	jmp .Ld9b27
.Ld9b5f:
	inc r9
	jmp .Ld9afc
.Ld9b64:
	xor r15d, r15d
.Ld9b67:
	mov eax, r15d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ld9b79:
	add rbx, 2
	xor r13d, r13d
	push 1
	pop r15
.Ld9b84:
	cmp r12, r13
	je .Ld9b67
	movzx esi, word ptr [rbx]
	mov rdi, r14
	call is_vertex_used_exactly_once
	xor al, 1
	add rbx, 10
	mov byte ptr [r14 + r13 + 240032], al
	inc r13
	jmp .Ld9b84
	.size find_single_triangle_vertices, . - find_single_triangle_vertices
.endif

// Writes one frame of an emote clip onto a ped's bones, with secondary motion.
.ifndef FROM_C_apply_emote_frame_to_skeleton
	.section .text.apply_emote_frame_to_skeleton,"ax",@progbits
	.globl apply_emote_frame_to_skeleton
	.type apply_emote_frame_to_skeleton,@function
apply_emote_frame_to_skeleton:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 536
	xor ebx, ebx
	test rsi, rsi
	je .Ld9ce0
	mov qword ptr [rbp - 48], rdi
	mov rdi, rdx
	mov r15d, ecx
	mov r14, rdx
	mov r12, rsi
	mov qword ptr [rbp - 400], r9
	mov r13, r8
	vmovaps xmmword ptr [rbp - 432], xmm0
	call is_valid_pointer
	vmovaps xmm1, xmmword ptr [rbp - 432]
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm0, xmm1
	jb .Ld9ce0
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .Ld9ce0
	test eax, eax
	je .Ld9ce0
	cmp dword ptr [r12], 1312901462
	jne .Ld9ce0
	cmp dword ptr [r12 + 4], 3
	jne .Ld9ce0
	vmovss xmm0, dword ptr [r12 + 8]
	vucomiss xmm0, dword ptr [rip + int_24014c]
	jne .Ld9ce0
	jp .Ld9ce0
	cmp dword ptr [r12 + 16], 66
	jne .Ld9ce0
	mov eax, dword ptr [r12 + 12]
	cmp eax, 2048
	ja .Ld9ce0
	cmp dword ptr [r12 + 24], eax
	jae .Ld9ce0
	mov rax, qword ptr [r14]
	test r13, r13
	mov rdi, qword ptr [r14 + 24]
	cmove r13, rax
	mov qword ptr [rbp - 224], rax
	mov eax, dword ptr [r14 + 468]
	mov qword ptr [rbp - 160], rdi
	mov qword ptr [rbp - 104], r13
	mov r13d, dword ptr [r14 + 472]
	mov dword ptr [rbp - 368], eax
	call is_valid_pointer
	test eax, eax
	je .Ld9ce0
	mov rdi, qword ptr [rbp - 224]
	call is_valid_pointer
	test r13d, r13d
	setne cl
	and cl, al
	cmp cl, 1
	jne .Ld9ce0
	mov ecx, dword ptr [rbp - 368]
	cmp r13d, ecx
	seta al
	cmp ecx, 4096
	setae cl
	or cl, al
	je .Ld9cf7
.Ld9ce0:
	mov eax, ebx
	add rsp, 536
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.Ld9cf7:
	mov rax, qword ptr [rbp - 160]
	mov dword ptr [rbp - 232], r13d
	mov rdi, qword ptr [rax + 40]
	movzx r13d, word ptr [rax + 108]
	mov qword ptr [rbp - 184], rdi
	call is_valid_pointer
	test eax, eax
	je .Ld9ce0
	lea eax, [r13 - 2049]
	cmp ax, 63488
	jb .Ld9ce0
	mov rax, r13
	mov qword ptr [rbp - 320], r13
	cmp dword ptr [rbp - 368], eax
	jb .Ld9ce0
	mov rcx, qword ptr [rbp - 48]
	cmp r12, qword ptr [rcx + 40]
	jne .Ld9d7c
	cmp qword ptr [rcx], r14
	jne .Ld9d7c
	mov rax, qword ptr [rbp - 160]
	cmp qword ptr [rcx + 16], rax
	jne .Ld9d7c
	mov rax, qword ptr [rbp - 184]
	cmp qword ptr [rcx + 24], rax
	jne .Ld9d7c
	mov rax, qword ptr [rbp - 320]
	cmp dword ptr [rcx + 48], eax
	jne .Ld9d7c
	mov ecx, dword ptr [rcx + 52]
	xor eax, eax
	jmp .Lda13c
.Ld9d7c:
	mov edx, dword ptr [rbp - 320]
	and qword ptr [rcx + 40], 0
	lea rbx, [rcx + 260]
	mov esi, 255
	mov r13, rcx
	mov rdi, rbx
	mov qword ptr [rbp - 56], rdx
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x5d,0x62,0xf2,0xff
.else
	.byte 0x67,0xe8,0x38,0x60,0xf2,0xff
.endif
	vpcmpeqd ymm0, ymm0, ymm0
	or dword ptr [r13 + 256], -1
	mov rdi, rbx
	vmovdqu ymmword ptr [r13 + 128], ymm0
	vmovdqu ymmword ptr [r13 + 160], ymm0
	vmovdqu ymmword ptr [r13 + 192], ymm0
	vmovdqu ymmword ptr [r13 + 224], ymm0
	and dword ptr [r13 + 52], 0
	push -1
	pop r13
	mov r11, qword ptr [rbp - 184]
	xor ecx, ecx
	mov qword ptr [rbp - 96], rbx
	lea rax, [r11 + 28]
.Ld9df0:
	mov rbx, qword ptr [rbp - 56]
	cmp rcx, 66
	je .Ld9e9f
	mov rsi, rcx
	lea rdx, [r12 + 68]
	mov r8, rax
	xor edi, edi
	shl rsi, 5
	add rsi, rdx
	mov edx, r13d
.Ld9e15:
	cmp rbx, rdi
	je .Ld9e40
	mov r9d, dword ptr [r8]
	cmp r9d, dword ptr [rsi]
	je .Ld9e51
	mov r10d, dword ptr [rsi + 4]
	cmp r9d, r10d
	mov r9d, edx
	cmove r9d, edi
	test r10d, r10d
	cmovne edx, r9d
	inc rdi
	add r8, 80
	jmp .Ld9e15
.Ld9e40:
	mov rsi, qword ptr [rbp - 48]
	lea rdi, [rsi + 260]
	test edx, edx
	jns .Ld9e5e
	jmp .Ld9e66
.Ld9e51:
	mov rsi, qword ptr [rbp - 48]
	mov edx, edi
	lea rdi, [rsi + 260]
.Ld9e5e:
	mov esi, edx
	cmp byte ptr [rdi + rsi], 0
	js .Ld9e6b
.Ld9e66:
	inc rcx
	jmp .Ld9df0
.Ld9e6b:
	mov byte ptr [rdi + rsi], cl
.Ld9e6e:
	imul esi, edx, 80
	xor ebx, ebx
	movsx esi, word ptr [r11 + rsi + 70]
	cmp esi, -1
	jl .Ld9ce0
	cmp edx, esi
	jle .Ld9ce0
	test si, si
	js .Ld9e66
	mov edx, esi
	cmp byte ptr [rdi + rdx], -1
	jne .Ld9e66
	mov byte ptr [rdi + rdx], -2
	mov edx, esi
	jmp .Ld9e6e
.Ld9e9f:
	mov r9, qword ptr [rbp - 48]
	xor r8d, r8d
.Ld9ea6:
	cmp rbx, r8
	je .Lda0be
	movsx rcx, byte ptr [rdi + r8]
	cmp rcx, -1
	je .Lda0b2
	movsxd rax, dword ptr [r9 + 52]
	xor ebx, ebx
	cmp rax, 96
	je .Ld9ce0
	movsx r13, word ptr [r11 + 70]
	test r13, r13
	sets dl
	test eax, eax
	setne sil
	cmp sil, dl
	je .Ld9ce0
	mov r10, rax
	lea rdx, [r9 + 2320]
	shl r10, 7
	mov word ptr [rdx + r10], r8w
	mov word ptr [rdx + r10 + 4], cx
	test r13w, r13w
	js .Ld9f0e
	movsx edx, byte ptr [rdi + r13]
	jmp .Ld9f12
.Ld9f0e:
	mov dx, 65535
.Ld9f12:
	lea rsi, [r9 + 2320]
	mov qword ptr [rbp - 208], r13
	add r10, rsi
	mov qword ptr [rbp - 136], r10
	mov word ptr [r10 + 2], dx
	test cl, cl
	js .Ld9f3e
	lea rdx, [r9 + 128]
	mov word ptr [rdx + 2*rcx], ax
.Ld9f3e:
	lea ecx, [rax + 1]
	mov qword ptr [rbp - 128], r8
	mov r13, r11
	mov dword ptr [r9 + 52], ecx
	mov byte ptr [r9 + r8 + 260], al
	vmovups xmm0, xmmword ptr [r11]
	vzeroupper
	call normalize_vector4
	mov rax, qword ptr [rbp - 136]
	vmovaps xmm1, xmm0
	mov qword ptr [rbp - 272], r13
	vmovaps xmmword ptr [rbp - 176], xmm1
	vmovaps xmmword ptr [rax + 16], xmm0
	vmovsd xmm0, qword ptr [r13 + 16]
	vinsertps xmm0, xmm0, dword ptr [r13 + 24], 40
	mov r13, rax
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovaps xmmword ptr [rax + 32], xmm0
	vmovaps xmm0, xmm1
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_240990]
	jbe .Ld9ce0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_240040]
	mov rax, qword ptr [rbp - 48]
	lea rdi, [rax + 260]
	vucomiss xmm1, xmm0
	jbe .Ld9ce0
	vmovaps xmm0, xmmword ptr [rip + block_2414b0]
	cmp word ptr [rbp - 208], 0
	vmovaps xmmword ptr [r13 + 48], xmm0
	js .Lda086
	movsx rbx, word ptr [r13 + 2]
	mov r13, qword ptr [rbp - 48]
	vmovaps xmm1, xmmword ptr [rbp - 176]
	lea rax, [r13 + 2320]
	shl rbx, 7
	vmovaps xmm0, xmmword ptr [rax + rbx + 64]
	mov qword ptr [rbp - 304], rax
	call multiply_quaternions
	call normalize_vector4
	mov rax, qword ptr [rbp - 136]
	mov rcx, qword ptr [rbp - 304]
	vmovaps xmmword ptr [rax + 64], xmm0
	vmovaps xmm1, xmmword ptr [rcx + rbx + 112]
	vmovaps xmm0, xmmword ptr [rcx + rbx + 64]
	vmovaps xmmword ptr [rbp - 208], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 80]
	call rotate_vector_by_quaternion
	vaddps xmm0, xmm0, xmmword ptr [rbp - 208]
	mov r9, r13
	mov r13, qword ptr [rbp - 136]
	mov rbx, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 128]
	mov r11, qword ptr [rbp - 272]
	lea rdi, [r9 + 260]
	jmp .Lda0ac
.Lda086:
	vmovaps xmm0, xmmword ptr [rbp - 176]
	mov rbx, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 128]
	mov r9, qword ptr [rbp - 48]
	mov r11, qword ptr [rbp - 272]
	vmovaps xmmword ptr [r13 + 64], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 80]
.Lda0ac:
	vmovaps xmmword ptr [r13 + 112], xmm0
.Lda0b2:
	inc r8
	add r11, 80
	jmp .Ld9ea6
.Lda0be:
	lea rax, [r9 + 14608]
	xor ecx, ecx
.Lda0c7:
	cmp rcx, 33
	je .Lda0d7
	or word ptr [rax + 2*rcx], -1
	inc rcx
	jmp .Lda0c7
.Lda0d7:
	mov r9, qword ptr [rbp - 184]
	mov r10, qword ptr [rbp - 56]
	xor ecx, ecx
	lea rdx, [rip + animations_data_265b70]
.Lda0eb:
	cmp rcx, r10
	je .Lda12a
	mov rsi, qword ptr [rbp - 96]
	cmp byte ptr [rsi + rcx], 0
	js .Lda0ff
.Lda0fa:
	inc rcx
	jmp .Lda0eb
.Lda0ff:
	imul rsi, rcx, 80
	mov rdi, rax
	xor r8d, r8d
	mov esi, dword ptr [r9 + rsi + 28]
.Lda10e:
	cmp r8, 132
	je .Lda0fa
	cmp esi, dword ptr [r8 + rdx]
	jne .Lda120
	mov word ptr [rdi], cx
.Lda120:
	add r8, 4
	add rdi, 2
	jmp .Lda10e
.Lda12a:
	mov rax, qword ptr [rbp - 48]
	mov ecx, dword ptr [rax + 52]
	mov al, 1
	cmp ecx, 9
	jl .Ldb315
.Lda13c:
	imul edx, dword ptr [rbp - 232], 96
	mov rsi, qword ptr [rbp - 224]
	mov r8d, ecx
	sar r8d, 31
	andn r13d, r8d, ecx
	xor ecx, ecx
	shl r13, 7
	lea rdi, [rsi + rdx + 48]
	mov rsi, qword ptr [rbp - 48]
	lea rdx, [rsi + 2320]
	mov qword ptr [rbp - 56], rdx
.Lda170:
	cmp r13, rcx
	je .Lda1a7
	movsx rdx, word ptr [rsi + rcx + 2320]
	xor ebx, ebx
	movsx edx, word ptr [rdi + 2*rdx]
	cmp edx, -1
	jl .Ld9ce0
	cmp dword ptr [rbp - 232], edx
	jle .Ld9ce0
	mov word ptr [rsi + rcx + 2326], dx
	sub rcx, -128
	jmp .Lda170
.Lda1a7:
	cmp word ptr [rsi + 2326], 0
	mov qword ptr [rbp - 136], rdi
	js .Ldb315
	test al, al
	je .Ldad23
	mov rsi, qword ptr [rbp - 48]
	xor eax, eax
	lea rcx, [rip + animations_data_265bf4]
.Lda1d1:
	cmp rax, 13
	je .Lda1ee
	movzx edx, byte ptr [rax + rcx]
	inc rax
	cmp word ptr [rsi + 2*rdx + 128], 0
	jg .Lda1d1
	jmp .Ldb315
.Lda1ee:
	mov rax, qword ptr [rbp - 48]
	xor ebx, ebx
	movsx rcx, word ptr [rax + 128]
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 80], rcx
	shl rcx, 7
	cmp word ptr [rax + rcx + 2], 0
	jne .Ld9ce0
	mov rax, qword ptr [rbp - 48]
	mov rdx, rcx
	mov rcx, qword ptr [rbp - 56]
	movsx rax, word ptr [rax + 130]
	shl rax, 7
	cmp word ptr [rcx + rax + 2], 0
	jne .Ld9ce0
	mov rax, qword ptr [rbp - 48]
	cmp word ptr [rax + 2324], 0
	jns .Ld9ce0
	lea rax, [r12 + 68]
	cmp dword ptr [rax], 2167660057
	jne .Ld9ce0
	cmp dword ptr [r12 + 420], 885341815
	jne .Ld9ce0
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	movsx rax, word ptr [rax + 150]
	add rdx, rcx
	vmovaps xmm1, xmmword ptr [rdx + 112]
	mov qword ptr [rbp - 472], rdx
	shl rax, 7
	vmovaps xmm0, xmmword ptr [rcx + rax + 112]
	mov qword ptr [rbp - 352], rax
	vmovaps xmmword ptr [rbp - 176], xmm1
	vsubps xmm0, xmm0, xmm1
	vzeroupper
	call normalize_vector4
	mov rdx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 208], xmm0
	movsx rax, word ptr [rdx + 208]
	shl rax, 7
	mov qword ptr [rbp - 328], rax
	vmovaps xmm0, xmmword ptr [rcx + rax + 112]
	movsx rax, word ptr [rdx + 154]
	shl rax, 7
	vsubps xmm0, xmm0, xmmword ptr [rcx + rax + 112]
	mov qword ptr [rbp - 408], rax
	vmovaps xmmword ptr [rbp - 96], xmm0
	call dot_product_4d
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vbroadcastss xmm0, xmm0
	vfnmadd132ps xmm0, xmm1, xmmword ptr [rbp - 208]
	call normalize_vector4
	vmovaps xmmword ptr [rbp - 288], xmm0
	vpermilpd xmm0, xmmword ptr [rbp - 208], 1
	vucomiss xmm0, dword ptr [rip + int_24099c]
	jbe .Ld9ce0
	vmovaps xmm0, xmmword ptr [rbp - 288]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_240990]
	jbe .Ld9ce0
	mov rax, qword ptr [rbp - 56]
	vmovaps xmm0, xmmword ptr [rip + block_241970]
	vmovaps xmm1, xmmword ptr [rbp - 208]
	add qword ptr [rbp - 352], rax
	add qword ptr [rbp - 328], rax
	add qword ptr [rbp - 408], rax
	call get_rotation_between_vectors
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	vmovaps xmm1, xmmword ptr [rbp - 288]
	call rotate_vector_by_quaternion
	vmovaps xmm1, xmm0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	call get_rotation_between_vectors
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmmword ptr [rbp - 464], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 208]
	mov rax, qword ptr [rbp - 48]
	vmovaps xmmword ptr [rax + 96], xmm0
	vxorps xmm0, xmm0, xmm0
	add rax, 198
	vmovss dword ptr [rbp - 256], xmm0
	vmovss xmm0, dword ptr [rip + int_23fd18]
	mov qword ptr [rbp - 304], rax
	push 35
	pop rax
	mov qword ptr [rbp - 440], rax
	vmovss dword ptr [rbp - 384], xmm0
	vmovss dword ptr [rbp - 272], xmm0
.Lda417:
	cmp qword ptr [rbp - 440], 62
	ja .Lda50e
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [rbp - 96], 0
.Lda431:
	cmp qword ptr [rbp - 96], 8
	je .Lda4f9
	mov rcx, qword ptr [rbp - 304]
	mov rdx, qword ptr [rbp - 96]
	movsx rbx, word ptr [rcx + rdx]
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rbp - 128], rbx
	shl rbx, 7
	cmp ax, word ptr [rcx + rbx + 2]
	jne .Ldb315
	add rbx, qword ptr [rbp - 56]
	cmp qword ptr [rbp - 96], 2
	je .Lda475
	cmp qword ptr [rbp - 96], 4
	jne .Lda49b
.Lda475:
	vmovaps xmm0, xmmword ptr [rbx + 32]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vsqrtss xmm0, xmm0, xmm0
	vmovss xmm1, dword ptr [rbp - 256]
	vaddss xmm1, xmm1, xmm0
	vmovss dword ptr [rbp - 256], xmm1
.Lda49b:
	vmovaps xmm0, xmmword ptr [rbx + 112]
	vmovaps xmm1, xmmword ptr [rbp - 208]
	vsubps xmm0, xmm0, xmmword ptr [rbp - 176]
	call dot_product_4d
	cmp qword ptr [rbp - 96], 4
	jne .Lda4d0
	vmovss xmm1, dword ptr [rbp - 272]
	vminss xmm1, xmm0, xmm1
	vmovss dword ptr [rbp - 272], xmm1
.Lda4d0:
	cmp qword ptr [rbp - 96], 6
	jne .Lda4eb
	vmovss xmm1, dword ptr [rbp - 384]
	vminss xmm1, xmm0, xmm1
	vmovss dword ptr [rbp - 384], xmm1
.Lda4eb:
	add qword ptr [rbp - 96], 2
	mov rax, qword ptr [rbp - 128]
	jmp .Lda431
.Lda4f9:
	add qword ptr [rbp - 440], 27
	add qword ptr [rbp - 304], 54
	jmp .Lda417
.Lda50e:
	vmovss xmm0, dword ptr [rbp - 256]
	vmovss xmm1, dword ptr [rip + int_240840]
	vbroadcastss xmm2, dword ptr [rip + int_24099c]
	mov rax, qword ptr [rbp - 48]
	lea rcx, [r12 + 80]
	mov qword ptr [rbp - 80], 0
	vdivss xmm0, xmm0, dword ptr [rip + animations_int_240884]
	mov qword ptr [rbp - 96], rcx
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_24099c]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss dword ptr [rax + 56], xmm0
.Lda55c:
	cmp qword ptr [rbp - 80], 66
	je .Lda683
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 80]
	movsx rbx, word ptr [rax + 2*rcx + 128]
	test rbx, rbx
	js .Lda675
	mov rax, qword ptr [rbp - 96]
	shl rbx, 7
	add rbx, qword ptr [rbp - 56]
	mov ecx, dword ptr [rax - 4]
	mov eax, dword ptr [rax]
	cmp qword ptr [rbp - 80], rcx
	jbe .Lda5bd
	mov rdx, qword ptr [rbp - 48]
	movsx rcx, word ptr [rdx + 2*rcx + 128]
	test rcx, rcx
	js .Lda5bd
	mov rdx, qword ptr [rbp - 56]
	shl rcx, 7
	vmovaps xmm0, xmmword ptr [rdx + rcx + 48]
	vmovaps xmmword ptr [rbx + 48], xmm0
.Lda5bd:
	cmp eax, 65
	ja .Lda675
	mov rcx, qword ptr [rbp - 48]
	movsx rax, word ptr [rcx + 2*rax + 128]
	test rax, rax
	js .Lda675
	mov rcx, qword ptr [rbp - 56]
	shl rax, 7
	vmovaps xmm0, xmmword ptr [rcx + rax + 112]
	vsubps xmm0, xmm0, xmmword ptr [rbx + 112]
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 128], xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_2408b8]
	jbe .Lda675
	vmovaps xmm0, xmmword ptr [rip + block_240d20]
	vmulps xmm0, xmm0, xmmword ptr [rbx + 64]
	vmovaps xmmword ptr [rbp - 176], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 128]
	call normalize_vector4
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 176]
	call rotate_vector_by_quaternion
	vucomiss xmm0, dword ptr [rip + int_23ff24]
	vmovaps xmm1, xmmword ptr [rip + block_2414b0]
	ja .Lda670
	vmovss xmm1, dword ptr [rip + int_2401f8]
	vucomiss xmm1, xmm0
	vmovaps xmm1, xmmword ptr [rip + block_241970]
	ja .Lda670
	vmovss xmm1, dword ptr [rip + int_23fd10]
	call get_rotation_between_vectors
	vmovaps xmm1, xmm0
.Lda670:
	vmovaps xmmword ptr [rbx + 48], xmm1
.Lda675:
	inc qword ptr [rbp - 80]
	add qword ptr [rbp - 96], 32
	jmp .Lda55c
.Lda683:
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 80], 0
	vmovaps xmm0, xmmword ptr [rax + 2352]
	vmovaps xmmword ptr [rax + 112], xmm0
.Lda69c:
	cmp r13, qword ptr [rbp - 80]
	je .Lda82d
	cmp qword ptr [rbp - 104], 0
	je .Lda6e1
	mov rcx, qword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 48]
	movzx eax, word ptr [rax + rcx + 2326]
	test ax, ax
	js .Lda6e1
	movzx eax, ax
	mov rdx, qword ptr [rbp - 104]
	imul rcx, rax, 48
	vmovsd xmm0, qword ptr [rdx + rcx + 16]
	lea rax, [rdx + rcx]
	vinsertps xmm0, xmm0, dword ptr [rdx + rcx + 24], 40
	jmp .Lda6f6
.Lda6e1:
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 80]
	lea rax, [rax + rcx + 2336]
	vmovaps xmm0, xmmword ptr [rax + 16]
.Lda6f6:
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovups xmm0, xmmword ptr [rax]
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 128], xmm0
	call dot_product_4d
	xor ebx, ebx
	vucomiss xmm0, dword ptr [rip + int_240138]
	jbe .Ld9ce0
	vmovss xmm1, dword ptr [rip + int_23ff68]
	vucomiss xmm1, xmm0
	jbe .Ld9ce0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_240040]
	vucomiss xmm1, xmm0
	jbe .Ld9ce0
	cmp qword ptr [rbp - 80], 0
	je .Lda7cc
	mov rcx, qword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 48]
	vmovaps xmm1, xmmword ptr [rbp - 128]
	movsx rbx, word ptr [rax + rcx + 2322]
	mov rax, qword ptr [rbp - 56]
	shl rbx, 7
	vmovaps xmm0, xmmword ptr [rax + rbx + 64]
	call multiply_quaternions
	call normalize_vector4
	mov rax, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 48]
	vmovaps xmmword ptr [rcx + rax + 2384], xmm0
	mov rcx, qword ptr [rbp - 56]
	vmovaps xmm1, xmmword ptr [rcx + rbx + 112]
	vmovaps xmm0, xmmword ptr [rcx + rbx + 64]
	vmovaps xmmword ptr [rbp - 128], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 96]
	call rotate_vector_by_quaternion
	vaddps xmm0, xmm0, xmmword ptr [rbp - 128]
	mov rax, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 48]
	vmovaps xmmword ptr [rcx + rax + 2432], xmm0
	jmp .Lda823
.Lda7cc:
	vmovaps xmm0, xmmword ptr [rbp - 128]
	call normalize_vector4
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 80]
	vmovaps xmmword ptr [rax + rcx + 2384], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovaps xmmword ptr [rax + rcx + 2432], xmm0
	vsubps xmm0, xmm0, xmmword ptr [rax + rcx + 2352]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + animations_int_240270]
	vucomiss xmm1, xmm0
	jbe .Lda823
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov rax, qword ptr [rbp - 48]
	vmovaps xmmword ptr [rax + 112], xmm0
.Lda823:
	sub qword ptr [rbp - 80], -128
	jmp .Lda69c
.Lda82d:
	mov rax, qword ptr [rbp - 328]
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 56]
	vmovaps xmm0, xmmword ptr [rax + 112]
	mov rax, qword ptr [rbp - 408]
	vsubps xmm0, xmm0, xmmword ptr [rax + 112]
	movsx rax, word ptr [rcx + 252]
	shl rax, 7
	vmovaps xmm1, xmmword ptr [rdx + rax + 112]
	movsx rax, word ptr [rcx + 198]
	shl rax, 7
	vsubps xmm1, xmm1, xmmword ptr [rdx + rax + 112]
	vmovaps xmmword ptr [rbp - 80], xmm1
	call normalize_vector4
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	call normalize_vector4
	vaddps xmm1, xmm0, xmmword ptr [rbp - 96]
	vmovaps xmm0, xmmword ptr [rbp - 288]
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_24022c]
	vucomiss xmm1, xmm0
	jbe .Lda8c7
	vmovaps xmm0, xmmword ptr [rbp - 208]
	vmovaps xmm1, xmmword ptr [rbp - 464]
	call multiply_quaternions
	vmovaps xmmword ptr [rbp - 464], xmm0
.Lda8c7:
	vmovaps xmm0, xmmword ptr [rbp - 464]
	mov rax, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 352]
	mov rcx, qword ptr [rbp - 472]
	vmovaps xmmword ptr [rax + 80], xmm0
	vmovaps xmm1, xmmword ptr [rcx + 112]
	vmovaps xmm0, xmmword ptr [rdx + 112]
	vsubps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 176], xmm1
	call normalize_vector4
	vmovaps xmm1, xmmword ptr [rbp - 208]
	call dot_product_4d
	xor eax, eax
	vucomiss xmm0, dword ptr [rip + int_23fd1c]
	vmovss xmm0, dword ptr [rbp - 256]
	vmulss xmm1, xmm0, dword ptr [rip + animations_int_2408e8]
	vmulss xmm0, xmm0, dword ptr [rip + int_240060]
	seta al
	vmovss dword ptr [rbp - 328], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_23fd18]
	mov dword ptr [rbp - 288], eax
	vmovss dword ptr [rbp - 352], xmm1
	vmovaps xmmword ptr [rbp - 128], xmm0
	push 102
	pop rax
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	mov r13, qword ptr [rbp - 56]
	mov qword ptr [rbp - 80], rax
	vmovaps xmmword ptr [rbp - 256], xmm0
.Lda973:
	mov rax, qword ptr [rbp - 80]
	add rax, -67
	cmp rax, 63
	jae .Ldaa4d
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 80]
	vmovaps xmm1, xmmword ptr [rbp - 208]
	movsx rdx, word ptr [rax + 2*rcx - 2]
	movsx rbx, word ptr [rax + 2*rcx]
	shl rdx, 7
	shl rbx, 7
	vmovaps xmm0, xmmword ptr [r13 + rdx + 112]
	mov qword ptr [rbp - 304], rdx
	vsubps xmm0, xmm0, xmmword ptr [rbp - 176]
	call dot_product_4d
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovaps xmm0, xmmword ptr [r13 + rbx + 112]
	vmovaps xmm1, xmmword ptr [rbp - 208]
	vsubps xmm0, xmm0, xmmword ptr [rbp - 176]
	call dot_product_4d
	mov rax, qword ptr [rbp - 304]
	cmp word ptr [r13 + rax + 6], 0
	js .Ldaa24
	add rbx, qword ptr [rbp - 56]
	cmp word ptr [rbx + 6], 0
	js .Ldaa24
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vmovss xmm2, dword ptr [rbp - 352]
	vxorps xmm1, xmm1, xmmword ptr [rbp - 256]
	vucomiss xmm2, xmm1
	ja .Ldaa24
	vucomiss xmm1, dword ptr [rbp - 328]
	jbe .Ldaa2e
.Ldaa24:
	mov dword ptr [rbp - 288], 0
.Ldaa2e:
	vinsertps xmm0, xmm0, dword ptr [rbp - 96], 16
	vmovaps xmm1, xmmword ptr [rbp - 128]
	add qword ptr [rbp - 80], 27
	vminps xmm1, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 128], xmm1
	jmp .Lda973
.Ldaa4d:
	vmovshdup xmm0, xmmword ptr [rbp - 128]
	vbroadcastss xmm2, dword ptr [rip + int_240984]
	vmovss xmm3, dword ptr [rip + int_240764]
	cmp dword ptr [rbp - 288], 0
	vsubss xmm1, xmm0, dword ptr [rbp - 272]
	setne cl
	vandps xmm1, xmm1, xmm2
	vucomiss xmm3, xmm1
	setae al
	and al, cl
	je .Ldaa99
	vmovaps xmm1, xmmword ptr [rbp - 128]
	vmovss dword ptr [rbp - 272], xmm0
	vmovss dword ptr [rbp - 384], xmm1
.Ldaa99:
	cmp qword ptr [rbp + 16], 0
	je .Ldaaf7
	xor ecx, ecx
.Ldaaa2:
	cmp rcx, 4
	je .Ldaaf7
	mov rdx, qword ptr [rbp - 48]
	movsx rdx, word ptr [rdx + rcx + 128]
	shl rdx, 7
	add rdx, qword ptr [rbp - 56]
	test al, al
	je .Ldaae3
	movsx rsi, word ptr [rdx + 6]
	test rsi, rsi
	js .Ldaae3
	imul rdx, rsi, 48
	mov rdi, qword ptr [rbp - 104]
	vmovsd xmm0, qword ptr [rdi + rdx + 16]
	vinsertps xmm0, xmm0, dword ptr [rdi + rdx + 24], 40
	jmp .Ldaae8
.Ldaae3:
	vmovaps xmm0, xmmword ptr [rdx + 32]
.Ldaae8:
	mov rdx, qword ptr [rbp + 16]
	vmovaps xmmword ptr [rdx + 8*rcx], xmm0
	add rcx, 2
	jmp .Ldaaa2
.Ldaaf7:
	vmovss xmm0, dword ptr [rip + int_2404f4]
	mov eax, dword ptr [r12 + 12]
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 352], 0
	mov qword ptr [rbp - 328], rax
	lea rax, [rcx + 198]
	mov qword ptr [rbp - 408], rax
	vmovss dword ptr [rbp - 256], xmm0
.Ldab30:
	mov rax, qword ptr [rbp - 352]
	cmp rax, qword ptr [rbp - 328]
	je .Ldacd8
	mov ebx, dword ptr [r12 + 16]
	lea rax, [r12 + 68]
	mov r13, qword ptr [rbp - 48]
	shl rbx, 5
	mov rdi, r13
	add rbx, rax
	imul eax, dword ptr [rbp - 352], 267
	vmovsd xmm0, qword ptr [rbx + 4*rax]
	mov qword ptr [rbp - 80], rax
	vinsertps xmm0, xmm0, dword ptr [rbx + 4*rax + 8], 40
	call clamp_scaled_offset_vector
	vmovaps xmm1, xmmword ptr [r13 + 96]
	call dot_product_4d
	vmovss xmm2, dword ptr [rip + int_2401e0]
	vmovaps xmm1, xmm0
	vmovss dword ptr [rbp - 288], xmm1
	vucomiss xmm2, xmm1
	jbe .Ldabb7
	mov eax, dword ptr [r12 + 28]
	and eax, 2
	je .Ldabb7
.Ldabab:
	inc qword ptr [rbp - 352]
	jmp .Ldab30
.Ldabb7:
	mov rax, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 408]
	lea rax, [rbx + 4*rax]
	mov qword ptr [rbp - 208], rcx
	mov qword ptr [rbp - 304], rax
	push 35
	pop rax
	mov qword ptr [rbp - 128], rax
.Ldabdb:
	cmp qword ptr [rbp - 128], 62
	ja .Ldabab
	vmovss xmm0, dword ptr [rbp - 288]
	mov rax, qword ptr [rbp - 128]
	mov qword ptr [rbp - 80], 0
	add rax, 2
	mov qword ptr [rbp - 176], rax
	vmovss dword ptr [rbp - 96], xmm0
.Ldac06:
	cmp qword ptr [rbp - 80], 4
	je .Ldacc6
	mov rax, qword ptr [rbp - 208]
	mov rcx, qword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 304]
	movsx rbx, word ptr [rax + 2*rcx]
	shl rbx, 7
	movsx rax, word ptr [r13 + rbx + 2]
	shl rax, 7
	movsx rcx, word ptr [r13 + rax + 4]
	vmovaps xmm1, xmmword ptr [r13 + rax + 48]
	shl rcx, 4
	vmovupd xmm0, xmmword ptr [rdx + rcx + 12]
	call multiply_quaternions
	vmovaps xmm1, xmmword ptr [r13 + rbx + 32]
	call rotate_vector_by_quaternion
	vmovss xmm1, dword ptr [rbp - 272]
	cmp qword ptr [rbp - 80], 2
	je .Ldac79
	vmovss xmm1, dword ptr [rbp - 384]
.Ldac79:
	vmovss xmm2, dword ptr [rbp - 96]
	vshufpd xmm0, xmm0, xmm0, 1
	mov rax, qword ptr [rbp - 128]
	mov rcx, qword ptr [rbp - 80]
	add rax, rcx
	vaddss xmm2, xmm2, xmm0
	vmovss dword ptr [rbp - 96], xmm2
	cmp rax, qword ptr [rbp - 176]
	jb .Ldacbd
	vmovss xmm0, dword ptr [rbp - 96]
	vsubss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rbp - 256]
	vminss xmm1, xmm0, xmm1
	vmovss dword ptr [rbp - 256], xmm1
.Ldacbd:
	inc qword ptr [rbp - 80]
	jmp .Ldac06
.Ldacc6:
	add qword ptr [rbp - 128], 27
	add qword ptr [rbp - 208], 54
	jmp .Ldabdb
.Ldacd8:
	vmovss xmm1, dword ptr [rip + int_240850]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, dword ptr [rbp - 256]
	jbe .Ldad1a
	vmovss xmm0, dword ptr [rip + int_240234]
	vmovss xmm1, dword ptr [rbp - 256]
	vbroadcastss xmm2, dword ptr [rip + int_23feb0]
	vminss xmm0, xmm0, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_23feb0]
	vblendvps xmm0, xmm0, xmm2, xmm1
.Ldad1a:
	mov rax, qword ptr [rbp - 48]
	vmovss dword ptr [rax + 60], xmm0
.Ldad23:
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	movsx rax, word ptr [rax + 128]
	shl rax, 7
	cmp word ptr [rcx + rax + 6], 0
	js .Ldb315
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 56]
	mov ebx, 0
	movsx rax, word ptr [rcx + 130]
	shl rax, 7
	cmp word ptr [rdx + rax + 6], 0
	mov rax, qword ptr [rbp - 184]
	js .Ld9ce0
	mov rdx, qword ptr [rbp - 160]
	mov qword ptr [rcx + 40], r12
	mov qword ptr [rcx + 16], rdx
	mov qword ptr [rcx + 24], rax
	mov rax, qword ptr [rbp - 320]
	xor edx, edx
	mov dword ptr [rcx + 48], eax
	mov eax, r15d
	mov qword ptr [rcx], r14
	mov ecx, 1000
	imul rax, rax, 30
	div rcx
	mov esi, dword ptr [r12 + 12]
	mov ecx, dword ptr [r12 + 24]
	vcvtsi2ss xmm0, xmm15, edx
	cmp esi, eax
	ja .Ldadcd
	cmp dword ptr [r12 + 20], 0
	je .Ldadca
	mov edi, esi
	xor edx, edx
	sub eax, ecx
	sub edi, ecx
	div edi
	mov eax, edx
	add eax, ecx
	jmp .Ldadcd
.Ldadca:
	lea eax, [rsi - 1]
.Ldadcd:
	vmulss xmm0, xmm0, dword ptr [rip + int_240a60]
	mov r8d, dword ptr [r12 + 20]
	lea edi, [rax + 1]
	mov edx, ecx
	test r8d, r8d
	cmove edx, eax
	cmp edi, esi
	cmovb edx, edi
	vmovaps xmmword ptr [rbp - 320], xmm0
	vxorps xmm0, xmm0, xmm0
	test r8d, r8d
	je .Ldae80
	cmp eax, ecx
	jb .Ldae80
	mov r8, qword ptr [rbp - 48]
	vxorps xmm3, xmm3, xmm3
	vxorps xmm2, xmm2, xmm2
	vmovaps xmmword ptr [rbp - 80], xmm2
	vmovss xmm1, dword ptr [r8 + 64]
	vucomiss xmm1, xmm3
	jbe .Ldae89
	vmovss xmm2, dword ptr [rip + int_23fd18]
	vucomiss xmm2, xmm1
	jb .Ldae89
	mov r8d, esi
	sub r8d, eax
	vcvtsi2ss xmm2, xmm15, r8
	vsubss xmm2, xmm2, dword ptr [rbp - 320]
	vdivss xmm1, xmm2, xmm1
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vsubss xmm1, xmm2, xmm1
	vxorps xmm2, xmm2, xmm2
	vmovaps xmmword ptr [rbp - 80], xmm2
	vucomiss xmm1, xmm3
	jbe .Ldae89
	vmovss xmm3, dword ptr [rip + int_23fd6c]
	vmulss xmm2, xmm1, xmm1
	cmp edi, esi
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x1d,0x65,0x59,0x16,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x1d,0xb8,0x5b,0x16,0x00
.endif
	cmove edx, eax
	vmulss xmm1, xmm2, xmm3
	jmp .Ldae84
.Ldae80:
	vxorps xmm1, xmm1, xmm1
.Ldae84:
	vmovaps xmmword ptr [rbp - 80], xmm1
.Ldae89:
	mov r15d, dword ptr [r12 + 16]
	imul esi, eax, 267
	imul edx, edx, 267
	vbroadcastss xmm2, dword ptr [rbp - 320]
	imul eax, ecx, 267
	mov qword ptr [rbp - 96], rsi
	mov qword ptr [rbp - 128], rdx
	shl r15, 5
	add r15, r12
	vmovsd xmm1, qword ptr [r15 + 4*rsi + 68]
	vmovsd xmm3, qword ptr [r15 + 4*rdx + 68]
	lea rax, [r15 + 4*rax + 68]
	vinsertps xmm1, xmm1, dword ptr [r15 + 4*rsi + 76], 40
	vinsertps xmm3, xmm3, dword ptr [r15 + 4*rdx + 76], 40
	mov qword ptr [rbp - 208], rax
	vsubps xmm3, xmm3, xmm1
	vfmadd213ps xmm3, xmm2, xmm1
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vmovaps xmmword ptr [rbp - 160], xmm3
	vucomiss xmm1, xmm0
	jbe .Ldaf2f
	mov rax, qword ptr [rbp - 208]
	vmovaps xmm2, xmmword ptr [rbp - 160]
	vbroadcastss xmm0, dword ptr [rbp - 80]
	vmovsd xmm1, qword ptr [rax]
	vinsertps xmm1, xmm1, dword ptr [rax + 8], 40
	vsubps xmm1, xmm1, xmm2
	vfmadd231ps xmm2, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 160], xmm2
.Ldaf2f:
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmovaps xmm1, xmm0
	vzeroupper
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_2404f4]
	xor ebx, ebx
	vucomiss xmm1, xmm0
	jbe .Ld9ce0
	vmovaps xmm0, xmmword ptr [rbp - 160]
	mov r12, qword ptr [rbp - 48]
	mov rdi, r12
	call clamp_scaled_offset_vector
	movsx rax, word ptr [r12 + 2326]
	vbroadcastss xmm1, dword ptr [r12 + 60]
	mov rcx, qword ptr [rbp - 104]
	vfnmadd132ps xmm1, xmm0, xmmword ptr [r12 + 96]
	imul r13, rax, 48
	vmovups xmm0, xmmword ptr [rcx + r13]
	vmovaps xmmword ptr [rbp - 384], xmm1
	call normalize_vector4
	mov rax, qword ptr [rbp - 104]
	vmovaps xmmword ptr [r12 + 2384], xmm0
	mov qword ptr [rbp - 288], r13
	vmovsd xmm1, qword ptr [rax + r13 + 16]
	vinsertps xmm1, xmm1, dword ptr [rax + r13 + 24], 40
	vmovaps xmmword ptr [rbp - 304], xmm1
	vmovaps xmm1, xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_240990]
	jbe .Ld9ce0
	vmovaps xmm0, xmmword ptr [rbp - 304]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_240040]
	mov rax, qword ptr [rbp - 48]
	vucomiss xmm1, xmm0
	jbe .Ld9ce0
	vmovaps xmm1, xmmword ptr [rbp - 384]
	vmovaps xmm2, xmmword ptr [rbp - 304]
	mov rcx, qword ptr [rbp - 96]
	vbroadcastss xmm0, dword ptr [rbp - 432]
	lea r12, [rax + 2448]
	mov dword ptr [rbp - 176], 0
	vaddps xmm1, xmm1, xmmword ptr [rax + 112]
	lea r13, [r15 + 4*rcx + 68]
	mov rcx, qword ptr [rbp - 128]
	lea rcx, [r15 + 4*rcx + 68]
	mov qword ptr [rbp - 256], rcx
	movsxd rcx, dword ptr [rax + 52]
	vsubps xmm1, xmm1, xmm2
	mov qword ptr [rbp - 272], rcx
	vfmadd213ps xmm1, xmm0, xmm2
	vmovaps xmmword ptr [rbp - 352], xmm1
	push 1
	pop rax
	mov qword ptr [rbp - 96], rax
.Ldb072:
	mov rax, qword ptr [rbp - 96]
	cmp rax, qword ptr [rbp - 272]
	jge .Ldb31c
	movsx rax, word ptr [r12 + 2]
	mov rcx, qword ptr [rbp - 56]
	shl rax, 7
	cmp qword ptr [rbp - 400], 0
	vmovaps xmm0, xmmword ptr [rcx + rax + 64]
	vmovaps xmmword ptr [rbp - 160], xmm0
	je .Ldb131
	movsx rax, word ptr [r12 + 6]
	test rax, rax
	js .Ldb131
	movsx rcx, word ptr [r12]
	mov rdx, qword ptr [rbp - 400]
	cmp byte ptr [rdx + rcx], 0
	je .Ldb131
	imul rax, rax, 48
	mov rcx, qword ptr [rbp - 104]
	vmovups xmm0, xmmword ptr [rcx + rax]
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 128], xmm0
	call dot_product_4d
	xor ebx, ebx
	vucomiss xmm0, dword ptr [rip + int_2400c0]
	jbe .Ld9ce0
	vmovss xmm1, dword ptr [rip + int_24092c]
	vucomiss xmm1, xmm0
	jbe .Ld9ce0
	vmovaps xmm1, xmmword ptr [rbp - 128]
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmovaps xmmword ptr [r12 + 80], xmm1
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmmword ptr [r12 + 64], xmm0
	jmp .Ldb308
.Ldb131:
	movzx eax, word ptr [r12 + 6]
	movzx r15d, word ptr [r12 + 4]
	movzx ebx, ax
	mov eax, ebx
	or ax, r15w
	js .Ldb1fa
	mov rcx, qword ptr [rbp - 256]
	mov eax, r15d
	vmovaps xmm2, xmmword ptr [rbp - 320]
	shl eax, 4
	vmovups xmm0, xmmword ptr [r13 + rax + 12]
	vmovups xmm1, xmmword ptr [rcx + rax + 12]
	call slerp_quaternions
	vmovaps xmmword ptr [rbp - 128], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .Ldb1ad
	mov rax, qword ptr [rbp - 208]
	shl r15d, 2
	vmovaps xmm0, xmmword ptr [rbp - 128]
	vmovaps xmm2, xmmword ptr [rbp - 80]
	vmovups xmm1, xmmword ptr [rax + 4*r15 + 12]
	call slerp_quaternions
	vmovaps xmmword ptr [rbp - 128], xmm0
.Ldb1ad:
	vmovaps xmm0, xmmword ptr [rbp - 128]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_240990]
	jbe .Ldb315
	mov rax, qword ptr [rbp - 48]
	vmovaps xmm1, xmmword ptr [rbp - 128]
	vmovaps xmm0, xmmword ptr [rax + 80]
	call multiply_quaternions
	vmovaps xmm1, xmmword ptr [r12 + 48]
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [r12 + 64], xmm0
	jmp .Ldb227
.Ldb1fa:
	vmovaps xmm1, xmmword ptr [r12 + 16]
	vmovaps xmm0, xmmword ptr [rbp - 160]
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [r12 + 64], xmm0
	test bx, bx
	js .Ldb308
.Ldb227:
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	call multiply_quaternions
	call normalize_vector4
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovaps xmmword ptr [rbp - 160], xmm0
	vucomiss xmm1, dword ptr [rbp - 432]
	jbe .Ldb285
	imul rax, rbx, 48
	mov rcx, qword ptr [rbp - 104]
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vmovaps xmm2, xmmword ptr [rbp - 432]
	vmovups xmm0, xmmword ptr [rcx + rax]
	call slerp_quaternions
	vmovaps xmmword ptr [rbp - 160], xmm0
.Ldb285:
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmovaps xmm1, xmm0
	call dot_product_4d
	xor ebx, ebx
	vucomiss xmm0, dword ptr [rip + int_240990]
	jbe .Ld9ce0
	vmovss xmm1, dword ptr [rip + int_240888]
	vucomiss xmm1, xmm0
	jbe .Ld9ce0
	vmovaps xmm1, xmmword ptr [r12 + 16]
	vmovaps xmm0, xmmword ptr [rbp - 160]
	call dot_product_4d
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	jbe .Ldb2f3
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vxorps xmm1, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 160], xmm1
.Ldb2f3:
	vmovaps xmm0, xmmword ptr [rbp - 160]
	inc dword ptr [rbp - 176]
	vmovaps xmmword ptr [r12 + 80], xmm0
.Ldb308:
	inc qword ptr [rbp - 96]
	sub r12, -128
	jmp .Ldb072
.Ldb315:
	xor ebx, ebx
	jmp .Ld9ce0
.Ldb31c:
	xor ebx, ebx
	cmp dword ptr [rbp - 176], 0
	je .Ld9ce0
	mov rax, qword ptr [r14]
	mov rcx, qword ptr [rbp - 48]
	cmp rax, qword ptr [rbp - 224]
	jne .Ld9ce0
	vmovaps xmm0, xmmword ptr [rbp - 304]
	vmovaps xmm1, xmmword ptr [rbp - 352]
	mov rax, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 288]
	vmovaps xmmword ptr [rcx + 2416], xmm0
	vmovaps xmmword ptr [rcx + 2400], xmm1
	vextractps dword ptr [rax + rdx + 24], xmm1, 2
	vmovlps qword ptr [rax + rdx + 16], xmm1
	lea rax, [rcx + 2544]
	push 1
	pop rcx
	mov rsi, qword ptr [rbp - 104]
.Ldb386:
	mov rdx, qword ptr [rbp - 48]
	movsxd rdx, dword ptr [rdx + 52]
	cmp rcx, rdx
	jge .Ldb3bd
	movsx rdx, word ptr [rax - 90]
	test rdx, rdx
	js .Ldb3b4
	imul rdx, rdx, 48
	vmovups xmm0, xmmword ptr [rsi + rdx]
	vmovaps xmmword ptr [rax], xmm0
	vmovups xmm0, xmmword ptr [rax - 16]
	vmovups xmmword ptr [rsi + rdx], xmm0
.Ldb3b4:
	inc rcx
	sub rax, -128
	jmp .Ldb386
.Ldb3bd:
	cmp qword ptr [rbp + 16], 0
	mov rcx, qword ptr [rbp - 48]
	mov eax, dword ptr [rbp - 232]
	mov esi, dword ptr [rbp - 368]
	mov rdx, qword ptr [rbp - 104]
	mov dword ptr [rcx + 32], eax
	mov dword ptr [rcx + 36], esi
	mov qword ptr [rcx + 8], rdx
	je .Ldb411
	mov rax, qword ptr [rbp - 48]
	vmovaps xmm0, xmmword ptr [rbp - 384]
	and qword ptr [rax + 14676], 0
	mov rax, qword ptr [rbp + 16]
	vmovaps xmmword ptr [rax + 32], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 432]
	vmovss dword ptr [rax + 48], xmm0
	jmp .Ldbf8d
.Ldb411:
	mov r15, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 136]
	and dword ptr [r15 + 14676], 0
	mov rdi, r15
	call count_child_bones
	vmovaps xmm0, xmmword ptr [r15 + 2384]
	vmovaps xmmword ptr [r15 + 2432], xmm0
	movsxd rbx, dword ptr [r15 + 52]
	add r15, 2448
	push 1
	pop r12
.Ldb44d:
	cmp r12, rbx
	jge .Ldb494
	movsx rax, word ptr [r15 + 2]
	mov rcx, qword ptr [rbp - 56]
	shl rax, 7
	cmp word ptr [r15 + 6], 0
	vmovaps xmm0, xmmword ptr [rcx + rax + 112]
	lea rax, [r15 + 96]
	lea rcx, [r15 + 16]
	cmovs rax, rcx
	vmovaps xmm1, xmmword ptr [rax]
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmmword ptr [r15 + 112], xmm0
	inc r12
	sub r15, -128
	jmp .Ldb44d
.Ldb494:
	mov rcx, qword ptr [rbp - 48]
	movzx r15d, word ptr [rcx + 146]
	movsx ebx, word ptr [rcx + 14608]
	test ebx, ebx
	sets al
	test r15w, r15w
	setle cl
	or cl, al
	cmp cl, 1
	je .Ldb68f
	mov eax, ebx
	mov rdx, qword ptr [rbp - 184]
	imul rcx, rax, 80
	cmp word ptr [rdx + rcx + 70], -1
	jne .Ldb68f
	mov rcx, qword ptr [rbp - 136]
	movsx r12d, word ptr [rcx + 2*rax]
	mov rcx, qword ptr [rbp - 48]
	cmp dword ptr [rcx + 32], r12d
	jbe .Ldb68f
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 136]
	mov edx, ebx
	call has_single_child_bone
	test eax, eax
	je .Ldb68f
	mov rcx, qword ptr [rbp - 56]
	movsx rax, r15w
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 136]
	xor r8d, r8d
	shl rax, 7
	movsx r9d, word ptr [rcx + rax]
	or dword ptr [rsp], -1
	mov rcx, qword ptr [rbp - 184]
	lea rax, [rbp - 512]
	mov qword ptr [rsp + 16], rax
	lea rax, [rbp - 544]
	mov qword ptr [rsp + 8], rax
	call compose_bone_chain_transform
	test eax, eax
	je .Ldb68f
	movsxd rax, r12d
	mov rcx, qword ptr [rbp - 104]
	imul rax, rax, 48
	vmovsd xmm0, qword ptr [rcx + rax + 16]
	vinsertps xmm0, xmm0, dword ptr [rcx + rax + 24], 40
	vsubps xmm1, xmm0, xmmword ptr [rbp - 528]
	vmovups xmm0, xmmword ptr [rcx + rax]
	vmovaps xmmword ptr [rbp - 400], xmm0
	vmovaps xmm0, xmm1
	vmovaps xmmword ptr [rbp - 224], xmm1
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_240af0]
	vucomiss xmm1, xmm0
	jbe .Ldb68f
	vmovaps xmm0, xmmword ptr [rbp - 400]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_2400c0]
	jbe .Ldb68f
	vmovss xmm1, dword ptr [rip + int_24092c]
	vucomiss xmm1, xmm0
	jbe .Ldb68f
	vmovaps xmm1, xmmword ptr [rbp - 544]
	vmovaps xmm0, xmmword ptr [rbp - 512]
	vmulps xmm1, xmm1, xmmword ptr [rip + block_240d20]
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmm1, xmmword ptr [rbp - 496]
	vmovaps xmmword ptr [rbp - 160], xmm0
	vmovaps xmmword ptr [rbp - 368], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 224]
	call rotate_vector_by_quaternion
	vaddps xmm0, xmm0, xmmword ptr [rbp - 368]
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 224], xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_24033c]
	vucomiss xmm1, xmm0
	jbe .Ldb68f
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmovaps xmm1, xmmword ptr [rbp - 400]
	call multiply_quaternions
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmovaps xmm1, xmmword ptr [rbp - 224]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 104]
	mov edx, ebx
	mov ecx, r12d
	xor r8d, r8d
	xor r9d, r9d
	vmovaps xmm3, xmm2
	call add_secondary_motion_point
.Ldb68f:
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	xor r15d, r15d
	vmovaps xmmword ptr [rbp - 128], xmm0
.Ldb6a0:
	cmp r15, 32
	je .Ldb8ef
	mov rax, qword ptr [rbp - 48]
	mov r13, r15
	inc r15
	movsx ebx, word ptr [rax + 2*r13 + 14610]
	test ebx, ebx
	js .Ldb6a0
	mov rax, qword ptr [rbp - 136]
	mov r12d, ebx
	mov rdx, qword ptr [rbp - 48]
	movsx ecx, word ptr [rax + 2*r12]
	mov dword ptr [rbp - 400], ecx
	cmp dword ptr [rdx + 32], ecx
	jbe .Ldb6a0
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 136]
	mov edx, ebx
	call has_single_child_bone
	test eax, eax
	je .Ldb6a0
	movsx eax, r13b
	mov cl, 16
	imul r12, r12, 80
	idiv cl
	cmp r15, 17
	movsx edx, ah
	push 13
	pop rax
	push 40
	pop rcx
	mov rsi, qword ptr [rbp - 184]
	cmovae eax, ecx
	vmovups xmm0, xmmword ptr [rsi + r12]
	vmovaps xmmword ptr [rbp - 224], xmm0
	cmp dl, 8
	jg .Ldb8a5
	mov r13, rdx
	mov edx, eax
	mov rcx, r13
	cmp cl, 3
	jl .Ldb758
	mov rcx, r13
	cmp cl, 5
	ja .Ldb74b
	mov edx, eax
	or edx, 2
	jmp .Ldb758
.Ldb74b:
	cmp r15, 17
	push 35
	pop rdx
	push 62
	pop rcx
	cmovae edx, ecx
.Ldb758:
	mov rsi, qword ptr [rbp - 48]
	mov ecx, edx
	inc eax
	movsx rcx, word ptr [rsi + 2*rcx + 128]
	lea esi, [r13 - 3]
	cmp esi, 3
	cmovae eax, edx
	test rcx, rcx
	jle .Ldb6a0
	mov rdx, qword ptr [rbp - 48]
	movzx eax, word ptr [rdx + 2*rax + 128]
	test ax, ax
	jle .Ldb6a0
	mov rdx, qword ptr [rbp - 56]
	shl rcx, 7
	cmp word ptr [rdx + rcx + 6], 0
	js .Ldb6a0
	mov rdx, qword ptr [rbp - 56]
	movsx rax, ax
	shl rax, 7
	cmp word ptr [rdx + rax + 6], 0
	js .Ldb6a0
	add rax, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 184]
	movzx edx, word ptr [rdx + r12 + 70]
	cmp dx, word ptr [rax]
	jne .Ldb6a0
	add rcx, qword ptr [rbp - 56]
	vmovaps xmm0, xmmword ptr [rip + block_240d20]
	vmulps xmm0, xmm0, xmmword ptr [rcx + 16]
	vmovaps xmm1, xmmword ptr [rcx + 80]
	call multiply_quaternions
	vxorps xmm1, xmm1, xmm1
	vblendps xmm0, xmm0, xmm1, 6
	call normalize_vector4
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 368], xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_240990]
	jbe .Ldb6a0
	vmovaps xmm0, xmmword ptr [rbp - 368]
	lea eax, [r13 - 6]
	vmulps xmm1, xmm0, xmmword ptr [rip + block_240d20]
	cmp eax, -3
	jb .Ldb841
	vmovaps xmm1, xmmword ptr [rbp - 368]
.Ldb841:
	movsx eax, r13b
	mov cl, 3
	vshufps xmm2, xmm1, xmm1, 255
	vmovss xmm3, dword ptr [rip + int_23fd10]
	idiv cl
	vandps xmm2, xmm2, xmmword ptr [rbp - 128]
	movsx eax, ah
	vmulss xmm2, xmm2, dword ptr [rip + int_2405d4]
	sub cl, al
	movsx eax, cl
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_23ffcc]
	vminss xmm2, xmm3, xmm2
	vmulss xmm2, xmm0, xmm2
	vmovaps xmm0, xmmword ptr [rip + block_2414b0]
	call slerp_quaternions
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 224]
	call multiply_quaternions
	vmovaps xmmword ptr [rbp - 224], xmm0
.Ldb8a5:
	mov rax, qword ptr [rbp - 184]
	vmovaps xmm2, xmmword ptr [rbp - 432]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 104]
	mov ecx, dword ptr [rbp - 400]
	mov edx, ebx
	xor r8d, r8d
	xor r9d, r9d
	vmovsd xmm0, qword ptr [rax + r12 + 16]
	vinsertps xmm1, xmm0, dword ptr [rax + r12 + 24], 40
	vmovaps xmm0, xmmword ptr [rbp - 224]
	vmovaps xmm3, xmm2
	call add_secondary_motion_point
	jmp .Ldb6a0
.Ldb8ef:
	mov rax, qword ptr [rbp - 48]
	mov ecx, dword ptr [r14 + 20]
	mov edx, dword ptr [rax + 48]
	and dword ptr [rax + 14680], 0
	lea eax, [rcx - 49]
	mov qword ptr [rbp - 208], rcx
	mov qword ptr [rbp - 224], rdx
	cmp eax, -47
	jb .Ldbf8d
	mov rax, qword ptr [rbp - 224]
	cmp eax, dword ptr [r14 + 464]
	jne .Ldbf8d
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 224]
	cmp ecx, dword ptr [rax + 36]
	jae .Ldbf8d
	mov rdi, qword ptr [r14 + 408]
	mov qword ptr [rbp - 400], rdi
	call is_valid_pointer
	test eax, eax
	je .Ldbf8d
	push 1
	pop rax
	mov qword ptr [rbp - 232], rax
.Ldb968:
	mov rax, qword ptr [rbp - 232]
	cmp rax, qword ptr [rbp - 208]
	je .Ldbf8d
	mov rax, qword ptr [rbp - 48]
	mov ebx, dword ptr [rax + 36]
	sub ebx, dword ptr [rbp - 224]
	jbe .Ldbf8d
	mov rax, qword ptr [rbp - 232]
	mov rdi, qword ptr [r14 + 8*rax + 24]
	mov qword ptr [rbp - 320], rdi
	call is_valid_pointer
	test eax, eax
	je .Ldbf8d
	mov rax, qword ptr [rbp - 320]
	movzx r15d, word ptr [rax + 108]
	mov rdi, qword ptr [rax + 40]
	mov qword ptr [rbp - 96], rdi
	call is_valid_pointer
	test eax, eax
	je .Ldbf8d
	test r15w, r15w
	je .Ldbf8d
	movzx ecx, r15w
	mov qword ptr [rbp - 368], rcx
	cmp ebx, ecx
	jb .Ldbf8d
	mov eax, dword ptr [rbp - 368]
	xor r13d, r13d
	imul r15, rax, 80
	mov rax, qword ptr [rbp - 224]
	mov r12d, eax
.Ldba04:
	cmp r15, r13
	je .Ldbbff
	mov rax, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 400]
	mov ecx, dword ptr [rax + 48]
	mov eax, r12d
	sub eax, ecx
	movsx eax, word ptr [rdx + 2*rax]
	cmp ecx, eax
	jbe .Ldbbf3
	mov rdx, qword ptr [rbp - 136]
	mov ecx, r12d
	movsx ebx, word ptr [rdx + 2*rcx]
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx + 32]
	cmp ecx, ebx
	jbe .Ldbbf3
	mov rsi, qword ptr [rbp - 136]
	mov edx, eax
	movsx esi, word ptr [rsi + 2*rdx]
	cmp ecx, esi
	jbe .Ldbbf3
	mov rcx, qword ptr [rbp - 48]
	mov cl, byte ptr [rcx + rdx + 260]
	mov qword ptr [rbp - 160], rcx
	test cl, cl
	js .Ldbba2
	je .Ldbbf3
.Ldba7e:
	movsxd rax, ebx
	mov rcx, qword ptr [rbp - 96]
	mov rdx, qword ptr [rbp - 104]
	imul rax, rax, 48
	vmovsd xmm0, qword ptr [rcx + r13 + 16]
	vinsertps xmm1, xmm0, dword ptr [rcx + r13 + 24], 40
	vmovsd xmm0, qword ptr [rdx + rax + 16]
	vinsertps xmm0, xmm0, dword ptr [rdx + rax + 24], 40
	vmovaps xmmword ptr [rbp - 272], xmm1
	vsubps xmm0, xmm0, xmm1
	vmovaps xmm1, xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_2408b8]
	vmovss dword ptr [rbp - 80], xmm0
	jbe .Ldbbf3
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm0, dword ptr [rbp - 80]
	jbe .Ldbbf3
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 136]
	mov edx, r12d
	call has_single_child_bone
	test eax, eax
	je .Ldbbf3
	movzx eax, byte ptr [rbp - 160]
	mov rcx, qword ptr [rbp - 56]
	shl eax, 7
	vmovaps xmm1, xmmword ptr [rcx + rax + 64]
	vmovaps xmm0, xmmword ptr [rcx + rax + 112]
	call dot_product_4d
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmovss xmm4, dword ptr [rbp - 80]
	vmulss xmm0, xmm0, xmm0
	vmovss xmm3, dword ptr [rip + int_240af0]
	vminss xmm0, xmm2, xmm0
	vsqrtss xmm1, xmm4, xmm4
	vdivss xmm1, xmm3, xmm1
	vminss xmm0, xmm1, xmm0
	vsubss xmm0, xmm2, xmm0
	vmulss xmm2, xmm0, dword ptr [rbp - 432]
	vmulss xmm0, xmm2, xmm2
	vmulss xmm0, xmm4, xmm0
	vucomiss xmm0, dword ptr [rip + int_2408b8]
	jbe .Ldbbf3
	mov rax, qword ptr [rbp - 96]
	vmovaps xmm1, xmmword ptr [rbp - 272]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 104]
	mov r9, qword ptr [rbp - 320]
	mov edx, r12d
	mov ecx, ebx
	vmovaps xmm3, xmm2
	mov r8, qword ptr [rbp - 232]
	vmovups xmm0, xmmword ptr [rax + r13]
	call add_secondary_motion_point
	jmp .Ldbbf3
.Ldbba2:
	mov rdx, qword ptr [rbp - 184]
	imul ecx, eax, 80
	movsx rcx, word ptr [rdx + rcx + 70]
	test rcx, rcx
	js .Ldbbf3
	cmp cx, ax
	jae .Ldbbf3
	mov rax, qword ptr [rbp - 48]
	movsx rcx, byte ptr [rax + rcx + 260]
	mov qword ptr [rbp - 160], rcx
	test rcx, rcx
	jle .Ldbbf3
	mov rax, qword ptr [rbp - 160]
	mov rcx, qword ptr [rbp - 48]
	shl rax, 7
	cmp word ptr [rcx + rax + 2324], 11
	jne .Ldba7e
.Ldbbf3:
	inc r12d
	add r13, 80
	jmp .Ldba04
.Ldbbff:
	mov rax, qword ptr [rbp - 224]
	mov rcx, qword ptr [rbp - 368]
	xor r15d, r15d
	add eax, ecx
	mov dword ptr [rbp - 80], eax
	push -1
	pop rax
.Ldbc18:
	cmp r15d, dword ptr [rbp - 368]
	je .Ldbf77
	mov rdx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 224]
	mov rsi, qword ptr [rbp - 400]
	mov edx, dword ptr [rdx + 48]
	add ecx, r15d
	sub ecx, edx
	movzx ecx, word ptr [rsi + 2*rcx]
	test cx, cx
	movsx ebx, cx
	sets sil
	cmp edx, ebx
	setle dl
	or dl, sil
	cmp eax, ebx
	sete sil
	or sil, dl
	jne .Ldbf6f
	mov rsi, qword ptr [rbp - 48]
	mov edx, ebx
	cmp byte ptr [rsi + rdx + 260], 0
	jns .Ldbf6f
	imul rax, rdx, 80
	mov rsi, qword ptr [rbp - 184]
	movsx eax, word ptr [rsi + rax + 70]
	mov dword ptr [rbp - 160], eax
	cmp eax, -1
	je .Ldbca6
	mov rax, qword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 160]
	cmp si, word ptr [rax]
	jne .Ldbf6d
.Ldbca6:
	mov rax, qword ptr [rbp - 136]
	mov rsi, qword ptr [rbp - 48]
	movsx edx, word ptr [rax + 2*rdx]
	mov dword ptr [rbp - 96], edx
	cmp dword ptr [rsi + 32], edx
	jbe .Ldbf6d
	mov rax, qword ptr [rbp - 48]
	mov edx, dword ptr [rax + 14676]
	mov eax, edx
	mov dword ptr [rbp - 304], edx
	sar eax, 31
	andn eax, eax, edx
	imul rax, rax, 80
	push -80
	pop rdx
.Ldbce2:
	lea rsi, [rdx + 80]
	cmp rax, rsi
	je .Ldbd01
	mov rdi, qword ptr [rbp - 48]
	cmp cx, word ptr [rdi + rdx + 18936]
	mov rdx, rsi
	jne .Ldbce2
	jmp .Ldbf6d
.Ldbd01:
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 136]
	mov edx, ebx
	call has_single_child_bone
	test eax, eax
	je .Ldbf6d
	movsxd rax, dword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 104]
	imul rax, rax, 48
	vmovsd xmm0, qword ptr [rcx + rax + 16]
	vmovups xmm1, xmmword ptr [rcx + rax]
	vinsertps xmm0, xmm0, dword ptr [rcx + rax + 24], 40
	vmovaps xmmword ptr [rbp - 272], xmm1
	vmovaps xmmword ptr [rbp - 320], xmm0
	vmovaps xmm0, xmm1
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_2400c0]
	jbe .Ldbf6d
	vmovss xmm1, dword ptr [rip + int_24092c]
	vucomiss xmm1, xmm0
	jbe .Ldbf6d
	vmovaps xmm0, xmmword ptr [rbp - 320]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_24033c]
	vucomiss xmm1, xmm0
	jbe .Ldbf6d
	vmovaps xmm0, xmmword ptr [rbp - 272]
	call normalize_vector4
	mov rax, qword ptr [rbp - 224]
	xor r13d, r13d
	vmovaps xmmword ptr [rbp - 256], xmm0
	mov r12d, eax
.Ldbdb8:
	cmp r12d, dword ptr [rbp - 80]
	jge .Ldbefc
	lea rax, [rbp - 512]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 136]
	mov rcx, qword ptr [rbp - 184]
	mov r8, qword ptr [rbp - 400]
	mov r9d, r12d
	mov qword ptr [rsp + 16], rax
	lea rax, [rbp - 544]
	mov qword ptr [rsp + 8], rax
	mov eax, dword ptr [rbp - 160]
	mov dword ptr [rsp], eax
	call compose_bone_chain_transform
	test eax, eax
	je .Ldbef4
	vmovaps xmm0, xmmword ptr [rbp - 320]
	vsubps xmm0, xmm0, xmmword ptr [rbp - 528]
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 272], xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_240044]
	vucomiss xmm1, xmm0
	jbe .Ldbef4
	vmovaps xmm0, xmmword ptr [rbp - 544]
	vmovaps xmm1, xmmword ptr [rbp - 256]
	vmovaps xmmword ptr [rbp - 384], xmm0
	call dot_product_4d
	vandps xmm0, xmm0, xmmword ptr [rbp - 128]
	vucomiss xmm0, dword ptr [rip + int_23fe3c]
	jbe .Ldbef4
	test r13d, r13d
	jne .Ldbf6d
	vmovaps xmm1, xmmword ptr [rbp - 384]
	vmovaps xmm0, xmmword ptr [rbp - 512]
	vmulps xmm1, xmm1, xmmword ptr [rip + block_240d20]
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmm1, xmmword ptr [rbp - 256]
	vmovaps xmmword ptr [rbp - 384], xmm0
	call multiply_quaternions
	vmovaps xmmword ptr [rbp - 352], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 496]
	vmovaps xmm1, xmmword ptr [rbp - 272]
	vmovaps xmmword ptr [rbp - 288], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 384]
	call rotate_vector_by_quaternion
	vaddps xmm0, xmm0, xmmword ptr [rbp - 288]
	vmovaps xmmword ptr [rbp - 288], xmm0
	push 1
	pop r13
.Ldbef4:
	inc r12d
	jmp .Ldbdb8
.Ldbefc:
	test r13d, r13d
	je .Ldbf6d
	vmovaps xmm0, xmmword ptr [rbp - 288]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_24033c]
	vucomiss xmm1, xmm0
	jbe .Ldbf6d
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmovaps xmm0, xmmword ptr [rbp - 352]
	vmovaps xmm1, xmmword ptr [rbp - 288]
	mov r12, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 104]
	mov ecx, dword ptr [rbp - 96]
	mov edx, ebx
	xor r8d, r8d
	xor r9d, r9d
	mov rdi, r12
	vmovaps xmm3, xmm2
	call add_secondary_motion_point
	mov eax, dword ptr [r12 + 14676]
	sub eax, dword ptr [rbp - 304]
	add dword ptr [r12 + 14680], eax
.Ldbf6d:
	mov eax, ebx
.Ldbf6f:
	inc r15d
	jmp .Ldbc18
.Ldbf77:
	inc qword ptr [rbp - 232]
	mov eax, dword ptr [rbp - 80]
	mov qword ptr [rbp - 224], rax
	jmp .Ldb968
.Ldbf8d:
	mov ebx, dword ptr [rbp - 176]
	jmp .Ld9ce0
	.size apply_emote_frame_to_skeleton, . - apply_emote_frame_to_skeleton
.endif

// Checks that all four slots of a vertex have a use count of one.
.ifndef FROM_C_is_vertex_used_exactly_once
	.section .text.is_vertex_used_exactly_once,"ax",@progbits
	.globl is_vertex_used_exactly_once
	.type is_vertex_used_exactly_once,@function
is_vertex_used_exactly_once:
	test si, si
	jns .Ldbfa6
	cmp byte ptr [rdi + 277155], 0
	je .Ldbfc6
.Ldbfa6:
	movzx eax, si
	xor edx, edx
	lea rcx, [rdi + rax + 244384]
	push 1
	pop rax
.Ldbfb6:
	cmp rdx, 4
	je .Ldbfc8
	cmp byte ptr [rcx + rdx], 1
	lea rdx, [rdx + 1]
	je .Ldbfb6
.Ldbfc6:
	xor eax, eax
.Ldbfc8:
	ret
	.size is_vertex_used_exactly_once, . - is_vertex_used_exactly_once
.endif

// Scales a rotated offset and limits its first two parts to 0.45.
.ifndef FROM_C_clamp_scaled_offset_vector
	.section .text.clamp_scaled_offset_vector,"ax",@progbits
	.globl clamp_scaled_offset_vector
	.type clamp_scaled_offset_vector,@function
clamp_scaled_offset_vector:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovaps xmm1, xmm0
	vbroadcastss xmm0, dword ptr [rdi + 56]
	vmovaps xmmword ptr [rbp - 16], xmm0
	vmovaps xmm0, xmmword ptr [rdi + 80]
	call rotate_vector_by_quaternion
	vmulps xmm0, xmm0, xmmword ptr [rbp - 16]
	vmovss xmm1, dword ptr [rip + int_24091c]
	vmovss xmm2, dword ptr [rip + int_2403ec]
	vpmovsxbd xmm3, dword ptr [rip + int_240610]
	xor eax, eax
.Ldc00a:
	cmp eax, 2
	je .Ldc04a
	mov ecx, eax
	vmovaps xmmword ptr [rbp - 32], xmm0
	and ecx, 3
	vmovss xmm4, dword ptr [rbp + 4*rcx - 32]
	vminss xmm5, xmm1, xmm4
	vcmpltss xmm4, xmm4, xmm2
	vblendvps xmm4, xmm5, xmm2, xmm4
	vmovd xmm5, eax
	inc eax
	vbroadcastss xmm4, xmm4
	vpbroadcastd xmm5, xmm5
	vpcmpeqd xmm5, xmm5, xmm3
	vblendvps xmm0, xmm0, xmm4, xmm5
	jmp .Ldc00a
.Ldc04a:
	vmovss xmm2, dword ptr [rip + int_2408c0]
	vshufpd xmm1, xmm0, xmm0, 1
	vbroadcastss xmm3, dword ptr [rip + int_24084c]
	vminss xmm2, xmm2, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_24084c]
	vblendvps xmm1, xmm2, xmm3, xmm1
	vinsertps xmm0, xmm0, xmm1, 32
	add rsp, 32
	pop rbp
	ret
	.size clamp_scaled_offset_vector, . - clamp_scaled_offset_vector
.endif

// Counts up to two children for every bone.
.ifndef FROM_C_count_child_bones
	.section .text.count_child_bones,"ax",@progbits
	.globl count_child_bones
	.type count_child_bones,@function
count_child_bones:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15d, dword ptr [rdi + 32]
	lea r14, [rdi + 14684]
	mov rbx, rsi
	mov r12, rdi
	xor esi, esi
	xor r13d, r13d
	mov rdi, r14
	mov rdx, r15
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x51,0x3f,0xf2,0xff
.else
	.byte 0x67,0xe8,0x2c,0x3d,0xf2,0xff
.endif
	mov eax, dword ptr [r12 + 36]
.Ldc0b4:
	cmp rax, r13
	je .Ldc0d9
	movsx ecx, word ptr [rbx + 2*r13]
	cmp r15d, ecx
	jbe .Ldc0d4
	mov ecx, ecx
	mov dl, byte ptr [r14 + rcx]
	cmp dl, 1
	ja .Ldc0d4
	inc dl
	mov byte ptr [r14 + rcx], dl
.Ldc0d4:
	inc r13
	jmp .Ldc0b4
.Ldc0d9:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size count_child_bones, . - count_child_bones
.endif

// Tells whether a bone has exactly one child.
.ifndef FROM_C_has_single_child_bone
	.section .text.has_single_child_bone,"ax",@progbits
	.globl has_single_child_bone
	.type has_single_child_bone,@function
has_single_child_bone:
	movsxd rax, edx
	movsx ecx, word ptr [rsi + 2*rax]
	xor eax, eax
	cmp dword ptr [rdi + 32], ecx
	jbe .Ldc105
	mov ecx, ecx
	xor eax, eax
	cmp byte ptr [rdi + rcx + 14684], 1
	sete al
.Ldc105:
	ret
	.size has_single_child_bone, . - has_single_child_bone
.endif

// Adds a swinging bone with its target position to the simulation list.
.ifndef FROM_C_add_secondary_motion_point
	.section .text.add_secondary_motion_point,"ax",@progbits
	.globl add_secondary_motion_point
	.type add_secondary_motion_point,@function
add_secondary_motion_point:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	movsxd r15, dword ptr [rdi + 14676]
	mov r12d, ecx
	cmp r15, 256
	setge al
	test ecx, ecx
	sets cl
	or cl, al
	jne .Ldc467
	mov r14, rdi
	cmp r12d, dword ptr [rdi + 32]
	jae .Ldc467
	mov eax, r12d
	vmovaps xmm4, xmm0
	mov r13d, edx
	mov rbx, rsi
	imul rax, rax, 48
	vmovsd xmm0, qword ptr [rsi + rax + 16]
	vmovups xmm5, xmmword ptr [rsi + rax]
	mov qword ptr [rbp - 136], rax
	vinsertps xmm0, xmm0, dword ptr [rsi + rax + 24], 40
	vmovaps xmmword ptr [rbp - 160], xmm0
	push 2
	pop rax
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 64], eax
	mov al, 1
	vmovaps xmmword ptr [rbp - 96], xmm3
	vmovaps xmmword ptr [rbp - 80], xmm1
	vmovss dword ptr [rbp - 48], xmm2
	vmovaps xmmword ptr [rbp - 112], xmm4
	mov qword ptr [rbp - 56], r9
	mov dword ptr [rbp - 44], r8d
	vmovaps xmmword ptr [rbp - 128], xmm5
	vucomiss xmm2, xmm0
	mov dword ptr [rbp - 60], eax
	jbe .Ldc2ca
	vmovaps xmm0, xmm5
	vmovaps xmm1, xmm5
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_2400c0]
	jbe .Ldc294
	vmovss xmm1, dword ptr [rip + int_24092c]
	vmovaps xmm4, xmmword ptr [rbp - 112]
	vucomiss xmm1, xmm0
	jbe .Ldc2aa
	vmovaps xmm0, xmm4
	vmovaps xmm1, xmm4
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_2400c0]
	jbe .Ldc294
	vmovss xmm1, dword ptr [rip + int_24092c]
	vmovaps xmm5, xmmword ptr [rbp - 128]
	vucomiss xmm1, xmm0
	jbe .Ldc479
	vmovaps xmm0, xmm5
	call normalize_vector4
	vmovaps xmmword ptr [rbp - 176], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 112]
	call normalize_vector4
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 176]
	call dot_product_4d
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovaps xmm5, xmmword ptr [rbp - 128]
	vmovaps xmm4, xmmword ptr [rbp - 112]
	vmovaps xmm3, xmmword ptr [rbp - 96]
	vmovss xmm2, dword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 56]
	mov r8d, dword ptr [rbp - 44]
	vandps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd14]
	vucomiss xmm1, xmm0
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vxorps xmm0, xmm0, xmm0
	jbe .Ldc2ca
	push 3
	pop rax
	mov dword ptr [rbp - 64], eax
	mov dword ptr [rbp - 60], 0
	jmp .Ldc2ca
.Ldc294:
	vmovaps xmm3, xmmword ptr [rbp - 96]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rbp - 48]
	vmovaps xmm4, xmmword ptr [rbp - 112]
	jmp .Ldc2b9
.Ldc2aa:
	vmovaps xmm3, xmmword ptr [rbp - 96]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rbp - 48]
.Ldc2b9:
	vmovaps xmm5, xmmword ptr [rbp - 128]
.Ldc2be:
	mov r9, qword ptr [rbp - 56]
	mov r8d, dword ptr [rbp - 44]
	vxorps xmm0, xmm0, xmm0
.Ldc2ca:
	vucomiss xmm3, xmm0
	jbe .Ldc3a9
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm6, dword ptr [rip + int_24033c]
	vmovaps xmm5, xmmword ptr [rbp - 128]
	vmovaps xmm4, xmmword ptr [rbp - 112]
	vmovss xmm2, dword ptr [rbp - 48]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vmovaps xmm3, xmmword ptr [rbp - 96]
	mov r8d, dword ptr [rbp - 44]
	mov r9, qword ptr [rbp - 56]
	vucomiss xmm6, xmm0
	jbe .Ldc3a9
	vmovaps xmm0, xmm1
	vmovaps xmm1, xmmword ptr [rbp - 80]
	call dot_product_4d
	vmovss xmm6, dword ptr [rip + int_24033c]
	vmovaps xmm5, xmmword ptr [rbp - 128]
	vmovaps xmm4, xmmword ptr [rbp - 112]
	vmovss xmm2, dword ptr [rbp - 48]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vmovaps xmm3, xmmword ptr [rbp - 96]
	mov r8d, dword ptr [rbp - 44]
	mov r9, qword ptr [rbp - 56]
	vucomiss xmm6, xmm0
	jbe .Ldc3a9
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vsubps xmm0, xmm0, xmm1
	vmovaps xmm1, xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_2408b8]
	vmovaps xmm5, xmmword ptr [rbp - 128]
	vmovaps xmm4, xmmword ptr [rbp - 112]
	vmovss xmm2, dword ptr [rbp - 48]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vmovaps xmm3, xmmword ptr [rbp - 96]
	mov r8d, dword ptr [rbp - 44]
	mov r9, qword ptr [rbp - 56]
	setbe al
	push 1
	pop rcx
	mov edx, dword ptr [rbp - 64]
	cmovbe edx, ecx
	test byte ptr [rbp - 60], al
	je .Ldc3b6
	jmp .Ldc467
.Ldc3a9:
	cmp byte ptr [rbp - 60], 0
	jne .Ldc467
	push 1
	pop rdx
.Ldc3b6:
	imul rcx, r15, 80
	lea eax, [r15 + 1]
	mov dword ptr [r14 + 14676], eax
	lea r14, [r14 + rcx + 18784]
	mov word ptr [r14 + 72], r13w
	mov word ptr [r14 + 74], r12w
	mov byte ptr [r14 + 77], r8b
	mov qword ptr [r14 + 64], r9
	mov byte ptr [r14 + 76], dl
	test dl, 1
	je .Ldc426
	mov rax, qword ptr [rbp - 136]
	vmovaps xmm0, xmm5
	vmovaps xmm1, xmm4
	vmovaps xmmword ptr [r14], xmm5
	mov r12d, edx
	lea r15, [rbx + rax]
	call slerp_quaternions
	vmovaps xmmword ptr [r14 + 16], xmm0
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vmovaps xmm3, xmmword ptr [rbp - 96]
	mov edx, r12d
	vmovups xmm0, xmmword ptr [r14 + 16]
	vmovups xmmword ptr [r15], xmm0
.Ldc426:
	test dl, 2
	je .Ldc467
	vmovaps xmm2, xmmword ptr [rbp - 160]
	vbroadcastss xmm0, xmm3
	mov rax, qword ptr [rbp - 136]
	lea rax, [rbx + rax + 16]
	vsubps xmm1, xmm1, xmm2
	vmovaps xmmword ptr [r14 + 32], xmm2
	vfmadd213ps xmm1, xmm0, xmm2
	vmovaps xmmword ptr [r14 + 48], xmm1
	mov ecx, dword ptr [r14 + 56]
	mov dword ptr [rax + 8], ecx
	mov rcx, qword ptr [r14 + 48]
	mov qword ptr [rax], rcx
.Ldc467:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ldc479:
	vmovaps xmm3, xmmword ptr [rbp - 96]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rbp - 48]
	vmovaps xmm4, xmmword ptr [rbp - 112]
	jmp .Ldc2be
	.size add_secondary_motion_point, . - add_secondary_motion_point
.endif

// Combines the transforms along a chain of parent bones.
.ifndef FROM_C_compose_bone_chain_transform
	.section .text.compose_bone_chain_transform,"ax",@progbits
	.globl compose_bone_chain_transform
	.type compose_bone_chain_transform,@function
compose_bone_chain_transform:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	vmovaps xmm0, xmmword ptr [rip + block_2414b0]
	mov rax, qword ptr [rbp + 32]
	mov qword ptr [rbp - 136], rcx
	mov rcx, qword ptr [rbp + 24]
	mov ebx, r9d
	mov r15, rdi
	xor r13d, r13d
	mov qword ptr [rbp - 144], r8
	mov qword ptr [rbp - 160], rdx
	mov qword ptr [rbp - 152], rsi
	mov qword ptr [rbp - 104], 0
	vmovaps xmmword ptr [rax], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rax + 16], xmm0
	vmovups ymm0, ymmword ptr [rax]
	vmovups ymmword ptr [rcx], ymm0
.Ldc4f5:
	cmp ebx, dword ptr [rbp + 16]
	je .Ldc770
	cmp r13d, 95
	ja .Ldc770
	xor r12d, r12d
	cmp ebx, dword ptr [r15 + 36]
	jae .Ldc77b
	mov rcx, qword ptr [rbp - 160]
	movsxd rax, ebx
	movsx ecx, word ptr [rcx + 2*rax]
	cmp dword ptr [r15 + 32], ecx
	jbe .Ldc77b
	movsxd rcx, ecx
	mov rdx, qword ptr [rbp - 152]
	imul rcx, rcx, 48
	vmovsd xmm0, qword ptr [rdx + rcx + 16]
	vmovups xmm1, xmmword ptr [rdx + rcx]
	vinsertps xmm0, xmm0, dword ptr [rdx + rcx + 24], 40
	vmovaps xmmword ptr [rbp - 96], xmm0
	cmp ebx, dword ptr [r15 + 48]
	jge .Ldc58b
	movsx rax, byte ptr [r15 + rax + 260]
	test rax, rax
	jle .Ldc583
	shl rax, 7
	vmovaps xmm0, xmmword ptr [r15 + rax + 2416]
	vmovaps xmmword ptr [rbp - 64], xmm0
	push 1
	pop rax
	mov qword ptr [rbp - 104], rax
	jmp .Ldc5f6
.Ldc583:
	test al, al
	je .Ldc75d
.Ldc58b:
	mov eax, dword ptr [r15 + 14676]
	xor edx, edx
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	imul rcx, rax, 80
	add rcx, 80
.Ldc5a6:
	lea rax, [rdx + 80]
	cmp rcx, rax
	je .Ldc5f1
	movsx esi, word ptr [r15 + rdx + 18856]
	mov rdx, rax
	cmp ebx, esi
	jne .Ldc5a6
	mov cl, byte ptr [r15 + rax + 18780]
	vmovaps xmmword ptr [rbp - 64], xmm1
	test cl, 1
	je .Ldc5e0
	vmovaps xmm0, xmmword ptr [r15 + rax + 18704]
	vmovaps xmmword ptr [rbp - 64], xmm0
.Ldc5e0:
	test cl, 2
	je .Ldc5f6
	vmovaps xmm0, xmmword ptr [r15 + rax + 18736]
	jmp .Ldc5fb
.Ldc5f1:
	vmovaps xmmword ptr [rbp - 64], xmm1
.Ldc5f6:
	vmovaps xmm0, xmmword ptr [rbp - 96]
.Ldc5fb:
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovaps xmm0, xmm1
	vmovaps xmmword ptr [rbp - 128], xmm1
	vzeroupper
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_2400c0]
	jbe .Ldc77b
	vmovss xmm1, dword ptr [rip + int_24092c]
	vucomiss xmm1, xmm0
	jbe .Ldc77b
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_2400c0]
	jbe .Ldc77b
	vmovss xmm1, dword ptr [rip + int_24092c]
	vucomiss xmm1, xmm0
	jbe .Ldc77b
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_240040]
	vucomiss xmm1, xmm0
	jbe .Ldc77b
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_240040]
	vucomiss xmm1, xmm0
	jbe .Ldc77b
	vmovaps xmm0, xmmword ptr [rbp - 128]
	call normalize_vector4
	vmovaps xmmword ptr [rbp - 128], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	call normalize_vector4
	mov r14, qword ptr [rbp + 24]
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmm1, xmmword ptr [r14 + 16]
	call rotate_vector_by_quaternion
	vaddps xmm0, xmm0, xmmword ptr [rbp - 80]
	vmovaps xmmword ptr [r14 + 16], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovaps xmm1, xmmword ptr [r14]
	call multiply_quaternions
	vmovaps xmmword ptr [r14], xmm0
	mov r14, qword ptr [rbp + 32]
	vmovaps xmm0, xmmword ptr [rbp - 128]
	vmovaps xmm1, xmmword ptr [r14 + 16]
	call rotate_vector_by_quaternion
	vaddps xmm0, xmm0, xmmword ptr [rbp - 96]
	vmovaps xmmword ptr [r14 + 16], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 128]
	vmovaps xmm1, xmmword ptr [r14]
	call multiply_quaternions
	vmovaps xmmword ptr [r14], xmm0
	imul eax, ebx, 80
	mov rdi, qword ptr [rbp - 136]
	mov rsi, qword ptr [rbp - 144]
	mov edx, ebx
	mov ecx, dword ptr [r15 + 48]
	cdqe
	lea rax, [rdi + rax + 70]
	sub edx, ecx
	lea rcx, [rsi + 2*rdx]
	cmovl rcx, rax
	movsx eax, word ptr [rcx]
	cmp eax, -1
	jl .Ldc77b
	inc r13d
	cmp ebx, eax
	mov ebx, eax
	jg .Ldc4f5
	jmp .Ldc77b
.Ldc75d:
	vmovaps xmm0, xmmword ptr [r15 + 2416]
	vmovaps xmmword ptr [rbp - 64], xmm1
	jmp .Ldc5fb
.Ldc770:
	xor r12d, r12d
	cmp ebx, dword ptr [rbp + 16]
	cmove r12d, dword ptr [rbp - 104]
.Ldc77b:
	mov eax, r12d
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size compose_bone_chain_transform, . - compose_bone_chain_transform
.endif

// Compares values against a repeating vector, skipping NaN entries.
.ifndef FROM_C_do_floats_match_ignoring_nan
	.section .text.do_floats_match_ignoring_nan,"ax",@progbits
	.globl do_floats_match_ignoring_nan
	.type do_floats_match_ignoring_nan,@function
do_floats_match_ignoring_nan:
	mov ecx, edx
	xor edx, edx
	push 1
	pop rax
.Ldc797:
	cmp rcx, rdx
	je .Ldc7c7
	mov r8d, dword ptr [rdi + 4*rdx]
	cmp r8d, -1
	je .Ldc7c0
	vmovd xmm0, r8d
	mov r8d, edx
	and r8d, 3
	vmovss xmm1, dword ptr [rsi + 4*r8]
	vucomiss xmm1, xmm0
	jne .Ldc7c5
	jp .Ldc7c5
.Ldc7c0:
	inc rdx
	jmp .Ldc797
.Ldc7c5:
	xor eax, eax
.Ldc7c7:
	ret
	.size do_floats_match_ignoring_nan, . - do_floats_match_ignoring_nan
.endif

// Reads the bone arrays and counts of a skeleton and checks them.
.ifndef FROM_C_read_skeleton_layout
	.section .text.read_skeleton_layout,"ax",@progbits
	.globl read_skeleton_layout
	.type read_skeleton_layout,@function
read_skeleton_layout:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, qword ptr [rdi]
	mov rbx, rsi
	mov qword ptr [rsi], r14
	mov r12, qword ptr [rdi + 8]
	mov qword ptr [rsi + 8], r12
	mov r13d, dword ptr [rdi + 472]
	mov dword ptr [rsi + 16], r13d
	mov r15d, dword ptr [rdi + 468]
	mov rdi, r14
	mov dword ptr [rsi + 20], r15d
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	je .Ldca14
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	lea ecx, [r13 - 4096]
	sete al
	cmp ecx, 4294963201
	setb cl
	add r15d, 4294965247
	cmp r15d, 4294965248
	setb dl
	or dl, cl
	xor ecx, ecx
	or dl, al
	jne .Ldca14
	imul rax, r13, 96
	lea rax, [r14 + rax + 48]
	mov qword ptr [rbx + 24], rax
	push 1
	pop rcx
.Ldca14:
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_skeleton_layout, . - read_skeleton_layout
.endif

// Transforms a point from one frame into another and returns it as a vector.
.ifndef FROM_C_transform_point_between_entities
	.section .text.transform_point_between_entities,"ax",@progbits
	.globl transform_point_between_entities
	.type transform_point_between_entities,@function
transform_point_between_entities:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	lea rbx, [rbp - 24]
	mov ecx, edx
	mov rdx, rbx
	mov r8, rbx
	vmovlps qword ptr [rbx], xmm0
	vextractps dword ptr [rbx + 8], xmm0, 2
	call transform_vector_between_frames
	vmovsd xmm0, qword ptr [rbx + 4]
	vmovss xmm1, dword ptr [rbx]
	vshufps xmm0, xmm1, xmm0, 76
	vshufps xmm0, xmm0, xmm0, 120
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size transform_point_between_entities, . - transform_point_between_entities
.endif

// Replaces two known job functions in a tree of tasks with the menu's hooks.
.ifndef FROM_C_hook_task_vtables_recursive
	.section .text.hook_task_vtables_recursive,"ax",@progbits
	.globl hook_task_vtables_recursive
	.type hook_task_vtables_recursive,@function
hook_task_vtables_recursive:
.Ldcad3:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, esi
	mov r14, rdi
	xor r12d, r12d
	lea r15d, [rbx - 1]
	push 120
	pop r13
.Ldcaf1:
	movzx eax, byte ptr [r14 + 10]
	cmp r12, rax
	jae .Ldcb5d
	cmp r12, 3
	jae .Ldcb5d
	mov rdi, qword ptr [r14 + 8*r12 + 16]
	xor edx, edx
	mov rax, rdi
	sub rax, r14
	lea rcx, [rax - 1]
	div r13
	cmp rcx, 76799
	ja .Ldcb58
	test rdx, rdx
	jne .Ldcb58
	mov rcx, qword ptr [rdi]
	lea rax, [rip + hook_cloth_job_first]
	cmp rcx, GAME_CODE_8CA0350
	je .Ldcb49
	mov rcx, qword ptr [rdi]
	lea rax, [rip + hook_cloth_job_second]
	cmp rcx, GAME_CODE_8D44E60
	jne .Ldcb4c
.Ldcb49:
	mov qword ptr [rdi], rax
.Ldcb4c:
	test ebx, ebx
	je .Ldcb58
	mov esi, r15d
	call .Ldcad3
.Ldcb58:
	inc r12
	jmp .Ldcaf1
.Ldcb5d:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size hook_task_vtables_recursive, . - hook_task_vtables_recursive
.endif

// Runs the game job and then poses its cloth.
.ifndef FROM_C_hook_cloth_job_first
	.section .text.hook_cloth_job_first,"ax",@progbits
	.globl hook_cloth_job_first
	.type hook_cloth_job_first,@function
hook_cloth_job_first:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	movabs r15, 627065228760
	mov eax, GAME_CODE_8CA0350
	mov r14, rdi
	lock
	inc dword ptr [r15]
	call rax
	movabs rcx, 627065228752
	mov ebx, eax
	cmp qword ptr [rcx], 0
	je .Ldcbaf
	push 1
	pop rcx
	mov rdi, r14
	xor esi, esi
	xor edx, edx
	call apply_pose_to_cloth_and_skeleton
.Ldcbaf:
	lock
	dec dword ptr [r15]
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size hook_cloth_job_first, . - hook_cloth_job_first
.endif

// Poses the cloth and then runs the game job.
.ifndef FROM_C_hook_cloth_job_second
	.section .text.hook_cloth_job_second,"ax",@progbits
	.globl hook_cloth_job_second
	.type hook_cloth_job_second,@function
hook_cloth_job_second:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movabs r14, 627065228760
	movabs rax, 627065228752
	mov rbx, rdi
	lock
	inc dword ptr [r14]
	cmp qword ptr [rax], 0
	je .Ldcbfc
	mov rsi, qword ptr [rbx + 40]
	mov rdi, qword ptr [rbx + 48]
	mov rdx, qword ptr [rbx + 56]
	push 2
	pop rcx
	call apply_pose_to_cloth_and_skeleton
.Ldcbfc:
	mov eax, GAME_CODE_8D44E60
	mov rdi, rbx
	call rax
	lock
	dec dword ptr [r14]
	pop rbx
	pop r14
	pop rbp
	ret
	.size hook_cloth_job_second, . - hook_cloth_job_second
.endif

// Writes the saved bone values back where the menu's values still stand.
.ifndef FROM_C_restore_original_bone_values
	.section .text.restore_original_bone_values,"ax",@progbits
	.globl restore_original_bone_values
	.type restore_original_bone_values,@function
restore_original_bone_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r15, qword ptr [rdi + 8]
	and qword ptr [rdi + 8], 0
	xor ebx, ebx
	test r15, r15
	je .Ldcfaa
	mov r14, rdi
	mov rdi, rsi
	mov r12, rsi
	call is_valid_pointer
	test eax, eax
	je .Ldcfaa
	cmp qword ptr [r14], r12
	jne .Ldcfaa
	mov rsi, qword ptr [r12]
	cmp r15, rsi
	jne .Ldcfaa
	mov rcx, qword ptr [r12 + 24]
	cmp qword ptr [r14 + 16], rcx
	jne .Ldcfaa
	mov eax, dword ptr [r12 + 472]
	cmp eax, dword ptr [r14 + 32]
	jne .Ldcfaa
	mov edx, dword ptr [r12 + 468]
	cmp edx, dword ptr [r14 + 36]
	jne .Ldcfaa
	movzx edx, word ptr [rcx + 108]
	cmp dword ptr [r14 + 48], edx
	jne .Ldcfaa
	mov rcx, qword ptr [rcx + 40]
	cmp rcx, qword ptr [r14 + 24]
	jne .Ldcfaa
	imul eax, eax, 96
	cmp dword ptr [r14 + 14676], 0
	mov qword ptr [rbp - 72], rsi
	lea rdx, [rsi + rax + 48]
	mov qword ptr [rbp - 56], rdx
	je .Ldce0c
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r14
	call count_child_bones
	mov rdx, qword ptr [rbp - 56]
.Ldce0c:
	lea r15, [r14 + 18861]
	xor ebx, ebx
	xor r13d, r13d
.Ldce18:
	movsxd rax, dword ptr [r14 + 14676]
	cmp r13, rax
	jge .Ldcf04
	movsx rax, word ptr [r15 - 5]
	movsx rax, word ptr [rdx + 2*rax]
	cmp ax, word ptr [r15 - 3]
	jne .Ldcef8
	cmp byte ptr [r14 + rax + 14684], 1
	jne .Ldcef8
	movzx ecx, byte ptr [r15]
	test ecx, ecx
	je .Ldce6e
	cmp dword ptr [r12 + 20], ecx
	jbe .Ldcef8
	mov rcx, qword ptr [r12 + 8*rcx + 24]
	cmp rcx, qword ptr [r15 - 13]
	jne .Ldcef8
.Ldce6e:
	imul rax, rax, 48
	add rax, qword ptr [rbp - 72]
	mov cl, byte ptr [r15 - 1]
	test cl, 1
	je .Ldcec0
	mov byte ptr [rbp - 41], cl
	lea rsi, [r15 - 61]
	mov rdi, rax
	mov qword ptr [rbp - 64], rax
	push 16
	pop rdx
	call memcmp
	test eax, eax
	je .Ldcea6
	mov rdx, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 64]
	mov cl, byte ptr [rbp - 41]
	jmp .Ldcec0
.Ldcea6:
	lea rax, [r15 - 77]
	mov rdx, qword ptr [rbp - 56]
	inc ebx
	vmovups xmm0, xmmword ptr [rax]
	mov rax, qword ptr [rbp - 64]
	vmovups xmmword ptr [rax], xmm0
	mov cl, byte ptr [r15 - 1]
.Ldcec0:
	test cl, 2
	je .Ldcef8
	add rax, 16
	lea rsi, [r15 - 29]
	mov rdi, rax
	mov qword ptr [rbp - 64], rax
	push 12
	pop rdx
	call memcmp
	test eax, eax
	jne .Ldcef4
	mov eax, dword ptr [r15 - 37]
	mov rcx, qword ptr [rbp - 64]
	inc ebx
	mov dword ptr [rcx + 8], eax
	mov rax, qword ptr [r15 - 45]
	mov qword ptr [rcx], rax
.Ldcef4:
	mov rdx, qword ptr [rbp - 56]
.Ldcef8:
	inc r13
	add r15, 80
	jmp .Ldce18
.Ldcf04:
	and dword ptr [r14 + 14676], 0
	lea r12, [r14 + 2416]
	xor r15d, r15d
.Ldcf16:
	movsxd rax, dword ptr [r14 + 52]
	cmp r15, rax
	jge .Ldcfaa
	movsx rax, word ptr [r12 - 90]
	test rax, rax
	js .Ldcf9e
	movsx rcx, word ptr [r12 - 96]
	cmp ax, word ptr [rdx + 2*rcx]
	jne .Ldcf9e
	imul rax, rax, 48
	xor ecx, ecx
	xor r13d, r13d
	test r15, r15
	lea rsi, [r12 - 16]
	sete r13b
	setne cl
	shl r13d, 4
	add r13, qword ptr [rbp - 72]
	lea rdx, [4*rcx + 12]
	mov qword ptr [rbp - 64], rdx
	add r13, rax
	mov rdi, r13
	call memcmp
	test eax, eax
	jne .Ldcf9a
	mov rdx, qword ptr [rbp - 64]
	mov rdi, r13
	mov rsi, r12
	call memcmp
	test eax, eax
	je .Ldcf9a
	mov rdx, qword ptr [rbp - 64]
	mov rdi, r13
	mov rsi, r12
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x9f,0x30,0xf2,0xff
.else
	.byte 0x67,0xe8,0x7a,0x2e,0xf2,0xff
.endif
	inc ebx
.Ldcf9a:
	mov rdx, qword ptr [rbp - 56]
.Ldcf9e:
	inc r15
	sub r12, -128
	jmp .Ldcf16
.Ldcfaa:
	mov eax, ebx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_original_bone_values, . - restore_original_bone_values
.endif

// Unsure: tests many feature flags and tells whether any is in use.
.ifndef FROM_C_is_any_feature_active
	.section .text.is_any_feature_active,"ax",@progbits
	.globl is_any_feature_active
	.type is_any_feature_active,@function
is_any_feature_active:
	push 1
	pop rax
	cmp dword ptr [rip + game_blocking_state_flags], 0
	je .Ldcfc8
.Ldcfc7:
	ret
.Ldcfc8:
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .Ldcfc7
	cmp dword ptr [rip + is_menu_shutting_down], 0
	jne .Ldcfc7
	test dword ptr [rip + player_state_flags], 16
	jne .Ldcfc7
	cmp dword ptr [rip + pending_preview_item], 0
	jne .Ldcfc7
	mov ecx, dword ptr [rip + preview_stage]
	cmp ecx, 1
	je .Ldcfc7
	cmp dword ptr [rip + data_2d1530], 0
	jne .Ldcfc7
	cmp dword ptr [rip + data_2d1578], 0
	jne .Ldcfc7
	cmp dword ptr [rip + data_2d152c], 0
	je .Ldd01e
	cmp dword ptr [rip + preview_stage], 0
	je .Ldcfc7
.Ldd01e:
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .Ldcfc7
	cmp dword ptr [rip + model_change_stage], 0
	jne .Ldcfc7
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .Ldcfc7
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .Ldcfc7
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	jne .Ldcfc7
	cmp dword ptr [rip + soft_swap_wait_stage], 0
	jne .Ldcfc7
	cmp dword ptr [rip + outfit_apply_stage], 0
	jne .Ldcfc7
	cmp dword ptr [rip + outfit_request_countdown], 0
	jne .Ldcfc7
	test byte ptr [rip + is_model_change_locked], 1
	jne .Ldcfc7
	cmp dword ptr [rip + pending_character_choice], 0
	jne .Ldcfc7
	cmp qword ptr [rip + pending_outfit_item], 0
	jne .Ldcfc7
	cmp qword ptr [rip + selected_preview_item], 0
	jne .Ldcfc7
	cmp dword ptr [rip + outfit_settle_until_frame], 0
	jne .Ldcfc7
	cmp dword ptr [rip + menu_command_code], 0
	jne .Ldcfc7
	xor eax, eax
	cmp dword ptr [rip + data_2d16b4], 0
	setne al
	ret
	.size is_any_feature_active, . - is_any_feature_active
.endif

// Builds and caches the table from bone tags to a skeleton's bone indices.
.ifndef FROM_C_build_skeleton_bone_map
	.section .text.build_skeleton_bone_map,"ax",@progbits
	.globl build_skeleton_bone_map
	.type build_skeleton_bone_map,@function
build_skeleton_bone_map:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, qword ptr [rsi + 24]
	mov r14, rdi
	mov r12, rsi
	mov rdi, r13
	call is_valid_pointer
	xor ebx, ebx
	test eax, eax
	je .Ldd91d
	mov r15, qword ptr [r13 + 40]
	jmp .Ldd920
.Ldd91d:
	xor r15d, r15d
.Ldd920:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Ldd9e3
	movzx eax, word ptr [r13 + 108]
	lea ecx, [rax - 2049]
	cmp cx, 63488
	jb .Ldd9e3
	cmp dword ptr [r12 + 468], eax
	jb .Ldd9e3
	cmp qword ptr [r14], r15
	jne .Ldd95f
	cmp dword ptr [r14 + 8], eax
	je .Ldd9d0
.Ldd95f:
	vpcmpeqd ymm0, ymm0, ymm0
	lea rcx, [r14 + 12]
	mov edx, eax
	xor esi, esi
	lea rdi, [rip + data_265c90]
	vmovdqu ymmword ptr [r14 + 130], ymm0
	vmovdqu ymmword ptr [r14 + 108], ymm0
	vmovdqu ymmword ptr [r14 + 76], ymm0
	vmovdqu ymmword ptr [r14 + 44], ymm0
	vmovdqu ymmword ptr [r14 + 12], ymm0
.Ldd993:
	cmp rsi, rdx
	je .Ldd9c9
	imul r8, rsi, 80
	mov r9, rcx
	xor r10d, r10d
	mov r8d, dword ptr [r15 + r8 + 28]
.Ldd9a7:
	cmp r10, 600
	je .Ldd9c4
	cmp r8d, dword ptr [r10 + rdi]
	jne .Ldd9ba
	mov word ptr [r9], si
.Ldd9ba:
	add r10, 8
	add r9, 2
	jmp .Ldd9a7
.Ldd9c4:
	inc rsi
	jmp .Ldd993
.Ldd9c9:
	mov qword ptr [r14], r15
	mov dword ptr [r14 + 8], eax
.Ldd9d0:
	cmp word ptr [r14 + 12], 0
	jne .Ldd9e3
	xor ebx, ebx
	cmp word ptr [r14 + 14], 0
	setg bl
.Ldd9e3:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size build_skeleton_bone_map, . - build_skeleton_bone_map
.endif

// Adapts the current pose to a ped's skeleton and applies it.
.ifndef FROM_C_fit_pose_to_skeleton
	.section .text.fit_pose_to_skeleton,"ax",@progbits
	.globl fit_pose_to_skeleton
	.type fit_pose_to_skeleton,@function
fit_pose_to_skeleton:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov r12, qword ptr [rsi]
	mov ebx, dword ptr [rsi + 472]
	mov r14, rdi
	mov r15, rsi
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	lea ecx, [rbx - 4096]
	sete al
	cmp ecx, 4294963201
	setb cl
	or cl, al
	jne .Lddc80
	lea rdi, [r14 + 40]
	mov rsi, r15
	call build_skeleton_bone_map
	test eax, eax
	je .Lddc80
	mov eax, ebx
	mov rsi, qword ptr [r15 + 8]
	lea rdi, [r14 + 4240]
	lea rdx, [rbp - 208]
	lea rcx, [rbp - 192]
	mov qword ptr [rbp - 64], r12
	mov qword ptr [rbp - 104], r15
	mov qword ptr [rbp - 72], rax
	imul rax, rax, 96
	lea rax, [r12 + rax + 48]
	mov qword ptr [rbp - 120], rax
	call compute_pose_root_transform
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	xor r12d, r12d
	mov ebx, 4576
	mov r13d, 5776
	mov dword ptr [rbp - 44], 0
	mov dword ptr [rbp - 52], 0
	mov dword ptr [rbp - 48], 0
	mov qword ptr [rbp - 112], r14
	vmovaps xmmword ptr [rbp - 160], xmm0
.Lddac3:
	cmp r12, 75
	je .Lddc57
	movsx rax, word ptr [r14 + 2*r12 + 52]
	test rax, rax
	js .Lddc47
	cmp byte ptr [r14 + r12 + 4496], 0
	je .Lddc47
	mov rcx, qword ptr [rbp - 120]
	movzx eax, word ptr [rcx + 2*rax]
	cwde
	test ax, ax
	setns cl
	cmp dword ptr [rbp - 72], eax
	seta dl
	and dl, cl
	cmp dl, 1
	jne .Lddc47
	lea rcx, [r14 + rbx]
	test r12, r12
	lea rsi, [rbp - 208]
	lea rdx, [r14 + r13]
	mov eax, eax
	mov r14, qword ptr [rbp - 64]
	cmove rcx, rsi
	lea rsi, [rbp - 192]
	cmove rdx, rsi
	imul r15, rax, 48
	vmovaps xmm2, xmmword ptr [rcx]
	vmovaps xmm0, xmmword ptr [rdx]
	vmovups xmm1, xmmword ptr [r14 + r15]
	vmovaps xmmword ptr [rbp - 176], xmm2
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovsd xmm0, qword ptr [r14 + r15 + 16]
	vinsertps xmm0, xmm0, dword ptr [r14 + r15 + 24], 40
	vmovaps xmmword ptr [rbp - 144], xmm0
	vmovaps xmm0, xmm2
	call dot_product_4d
	vandps xmm0, xmm0, xmmword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vsubss xmm1, xmm2, xmm0
	vmulss xmm1, xmm1, dword ptr [rip + int_23fe10]
	vsqrtss xmm1, xmm1, xmm1
	vcmpltss xmm0, xmm0, xmm2
	vandps xmm0, xmm0, xmm1
	vucomiss xmm0, dword ptr [rip + int_23fd28]
	jbe .Lddbd7
	vmulss xmm0, xmm0, dword ptr [rip + animations_int_23fc48]
	mov edx, dword ptr [rbp - 48]
	vmovaps xmm1, xmmword ptr [rbp - 176]
	mov ecx, dword ptr [rbp - 52]
	vmovups xmmword ptr [r14 + r15], xmm1
	vcvttss2si rax, xmm0
	cmp edx, eax
	cmova eax, edx
	cmovb ecx, r12d
	inc dword ptr [rbp - 44]
	mov dword ptr [rbp - 48], eax
	mov dword ptr [rbp - 52], ecx
.Lddbd7:
	vmovaps xmm0, xmmword ptr [rbp - 96]
	lea rax, [rip + data_265c90]
	mov r14, qword ptr [rbp - 112]
	cmp byte ptr [rax + 8*r12 + 5], 0
	jne .Lddc0c
	vmovaps xmm0, xmmword ptr [rbp - 144]
	mov rax, qword ptr [rbp - 72]
	cmp eax, dword ptr [r14 + 48]
	jb .Lddc0c
	mov rdi, r14
	mov esi, r12d
	call get_bone_byte_offset
.Lddc0c:
	vmovaps xmmword ptr [rbp - 96], xmm0
	vsubps xmm0, xmm0, xmmword ptr [rbp - 144]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_2408b8]
	jbe .Lddc47
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov rax, qword ptr [rbp - 64]
	inc dword ptr [rbp - 44]
	vextractps dword ptr [rax + r15 + 24], xmm0, 2
	vmovlps qword ptr [rax + r15 + 16], xmm0
.Lddc47:
	inc r12
	add rbx, 16
	add r13, 16
	jmp .Lddac3
.Lddc57:
	cmp dword ptr [rbp - 44], 0
	je .Lddc6e
	mov rdi, qword ptr [rbp - 104]
	mov eax, GAME_CODE_1CFF300
	call rax
	inc dword ptr [rip + animations_int_2ceda0]
.Lddc6e:
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rip + animations_int_2ceda4], eax
	mov eax, dword ptr [rbp - 52]
	mov dword ptr [rip + animations_int_2ceda8], eax
.Lddc80:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size fit_pose_to_skeleton, . - fit_pose_to_skeleton
.endif

// Reads a ped's position, rotation and tracked bones into a pose record.
.ifndef FROM_C_capture_ped_bone_pose
	.section .text.capture_ped_bone_pose,"ax",@progbits
	.globl capture_ped_bone_pose
	.type capture_ped_bone_pose,@function
capture_ped_bone_pose:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov rbx, rdi
	mov rdi, qword ptr [rdx]
	mov eax, dword ptr [rdx + 472]
	mov r13, qword ptr [rdx + 8]
	mov r14, rdx
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 64], rdi
	call is_valid_pointer
	xor r12d, r12d
	test eax, eax
	je .Lddea5
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .Lddea5
	mov rax, qword ptr [rbp - 48]
	add eax, 4294963200
	cmp eax, 4294963201
	jb .Lddea5
	mov rdi, qword ptr [rbp - 72]
	mov rsi, r14
	call build_skeleton_bone_map
	test eax, eax
	je .Lddea5
	and dword ptr [rbx + 12], 0
	mov rdi, r13
	call get_entity_position
	mov rdi, r13
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovaps xmmword ptr [rbx + 16], xmm0
	call get_entity_rotation_quaternion
	vmovaps xmmword ptr [rbx + 32], xmm0
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	and dword ptr [rbx + 8], 0
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + animations_int_24036c]
	vucomiss xmm1, xmm0
	jbe .Lddea5
	vmovaps xmm0, xmmword ptr [rbp - 112]
	mov qword ptr [rbp - 56], rbx
	vmovaps xmm1, xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_23fd1c]
	jbe .Lddea5
	imul rax, qword ptr [rbp - 48], 96
	mov rcx, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 56]
	xor r14d, r14d
	lea r13, [r8 + 336]
	lea rax, [rcx + rax + 48]
	mov qword ptr [rbp - 120], rax
	push -1
	pop r15
	xor ebx, ebx
.Lddd9c:
	cmp r14, 75
	je .Ldde87
	mov rax, qword ptr [rbp - 72]
	movsx rcx, word ptr [rax + 2*r14 + 12]
	mov eax, r15d
	test rcx, rcx
	js .Ldddc0
	mov rax, qword ptr [rbp - 120]
	movsx eax, word ptr [rax + 2*rcx]
.Ldddc0:
	test eax, eax
	mov byte ptr [r8 + r14 + 256], 0
	setns cl
	cmp eax, dword ptr [rbp - 48]
	setb dl
	and dl, cl
	cmp dl, 1
	jne .Ldde7b
	mov eax, eax
	mov rcx, qword ptr [rbp - 64]
	imul rax, rax, 48
	vmovsd xmm0, qword ptr [rcx + rax + 16]
	vmovups xmm1, xmmword ptr [rcx + rax]
	vinsertps xmm0, xmm0, dword ptr [rcx + rax + 24], 40
	vmovaps xmmword ptr [rbp - 112], xmm1
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovaps xmm0, xmm1
	call dot_product_4d
	xor r12d, r12d
	vucomiss xmm0, dword ptr [rip + int_240138]
	jbe .Lddea5
	vmovss xmm1, dword ptr [rip + int_23ff68]
	vucomiss xmm1, xmm0
	jbe .Lddea5
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_240040]
	vucomiss xmm1, xmm0
	jbe .Lddea5
	vmovaps xmm0, xmmword ptr [rbp - 112]
	call normalize_vector4
	vmovaps xmm1, xmmword ptr [rbp - 96]
	mov r8, qword ptr [rbp - 56]
	inc ebx
	vmovaps xmmword ptr [r13], xmm0
	vmovaps xmmword ptr [r13 + 1200], xmm1
	mov byte ptr [r8 + r14 + 256], 1
	mov dword ptr [r8 + 12], ebx
.Ldde7b:
	inc r14
	add r13, 16
	jmp .Lddd9c
.Ldde87:
	cmp byte ptr [r8 + 256], 0
	je .Lddea2
	xor r12d, r12d
	cmp byte ptr [r8 + 257], 0
	setne r12b
	jmp .Lddea5
.Lddea2:
	xor r12d, r12d
.Lddea5:
	mov eax, r12d
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size capture_ped_bone_pose, . - capture_ped_bone_pose
.endif

// Works out the root rotation and position of a pose on a ped.
.ifndef FROM_C_compute_pose_root_transform
	.section .text.compute_pose_root_transform,"ax",@progbits
	.globl compute_pose_root_transform
	.type compute_pose_root_transform,@function
compute_pose_root_transform:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	vmovaps xmm0, xmmword ptr [rdi + 336]
	mov r14, rdi
	mov rbx, rcx
	mov r15, rdx
	mov r12, rsi
	vmovaps xmmword ptr [rdx], xmm0
	vmovaps xmm0, xmmword ptr [rdi + 1536]
	mov rdi, rsi
	vmovaps xmmword ptr [rcx], xmm0
	call is_valid_pointer
	test eax, eax
	je .Lde0cc
	mov rdi, r14
	call predict_position_by_velocity
	mov rdi, r12
	vmovaps xmmword ptr [rbp - 48], xmm0
	call get_entity_position
	vmovaps xmm1, xmmword ptr [rbp - 48]
	vsubps xmm0, xmm1, xmm0
	jmp .Lde0d4
.Lde0cc:
	vmovss xmm0, dword ptr [rip + int_2403d0]
.Lde0d4:
	mov eax, dword ptr [r14 + 8]
	vmovaps xmmword ptr [rbp - 48], xmm0
	test al, 1
	je .Lde12b
	vmovaps xmm0, xmmword ptr [r14 + 80]
	vmovaps xmm1, xmmword ptr [r14 + 336]
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmmword ptr [r15], xmm0
	vmovaps xmm0, xmmword ptr [r14 + 64]
	vmovaps xmm1, xmmword ptr [r14 + 1536]
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmm0, xmmword ptr [r14 + 80]
	call rotate_vector_by_quaternion
	vaddps xmm0, xmm0, xmmword ptr [rbp - 64]
	vmovaps xmmword ptr [rbx], xmm0
	mov eax, dword ptr [r14 + 8]
.Lde12b:
	test al, 1
	jne .Lde1b7
	vmovaps xmm0, xmmword ptr [rbp - 48]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_2403d0]
	vucomiss xmm1, xmm0
	jbe .Lde1b7
	mov rdi, r12
	call get_entity_rotation_quaternion
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	vmovaps xmm1, xmmword ptr [r14 + 336]
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmm0, xmmword ptr [r14 + 32]
	call multiply_quaternions
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmmword ptr [r15], xmm0
	vmovaps xmm0, xmmword ptr [r14 + 32]
	vmovaps xmm1, xmmword ptr [r14 + 1536]
	call rotate_vector_by_quaternion
	vaddps xmm1, xmm0, xmmword ptr [rbp - 48]
	vmovaps xmm0, xmmword ptr [rbp - 64]
	call rotate_vector_by_quaternion
	vmovaps xmmword ptr [rbx], xmm0
.Lde1b7:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size compute_pose_root_transform, . - compute_pose_root_transform
.endif

// Returns the byte offset of a mapped bone.
.ifndef FROM_C_get_bone_byte_offset
	.section .text.get_bone_byte_offset,"ax",@progbits
	.globl get_bone_byte_offset
	.type get_bone_byte_offset,@function
get_bone_byte_offset:
	movsxd rax, esi
	mov rcx, qword ptr [rdi + 40]
	movsx rax, word ptr [rdi + 2*rax + 52]
	imul rax, rax, 80
	vmovsd xmm0, qword ptr [rcx + rax + 16]
	vinsertps xmm0, xmm0, dword ptr [rcx + rax + 24], 40
	ret
	.size get_bone_byte_offset, . - get_bone_byte_offset
.endif

// Adds velocity times a set delay to a position.
.ifndef FROM_C_predict_position_by_velocity
	.section .text.predict_position_by_velocity,"ax",@progbits
	.globl predict_position_by_velocity
	.type predict_position_by_velocity,@function
predict_position_by_velocity:
	cmp dword ptr [rip + remote_car_rotation_percent], 0
	vmovaps xmm0, xmmword ptr [rdi + 16]
	je .Lde239
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovaps xmmword ptr [rbp - 16], xmm0
	vmovaps xmm0, xmmword ptr [rdi + 32]
	vxorps xmm2, xmm2, xmm2
	vcvtsi2ss xmm1, xmm15, dword ptr [rip + remote_car_rotation_percent]
	vmulss xmm1, xmm1, dword ptr [rip + int_2403c8]
	vmovss xmm1, xmm2, xmm1
	call rotate_vector_by_quaternion
	vmovaps xmm1, xmmword ptr [rbp - 16]
	vaddps xmm1, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 16], xmm1
	vmovaps xmm0, xmmword ptr [rbp - 16]
	add rsp, 16
	pop rbp
.Lde239:
	ret
	.size predict_position_by_velocity, . - predict_position_by_velocity
.endif

// Sets which ped is flipped and by what angle.
.ifndef FROM_C_set_flip_pose_target
	.section .text.set_flip_pose_target,"ax",@progbits
	.globl set_flip_pose_target
	.type set_flip_pose_target,@function
set_flip_pose_target:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	mov rbx, rdi
	vmovss dword ptr [rbp - 16], xmm1
	vmovaps xmmword ptr [rbp - 32], xmm0
	test rdi, rdi
	jne .Le1e83
	cmp qword ptr [rip + flip_pose_data], 0
	je .Le1e83
	mov esi, dword ptr [rip + flip_frame_counts]
	mov edx, dword ptr [rip + animations_data_2ce074]
	mov ecx, dword ptr [rip + flip_hip_frame_count]
	lea rdi, [rip + aFlipPoseUBodyF]
	xor eax, eax
	call write_log_line
	vmovaps xmm0, xmmword ptr [rbp - 32]
	and dword ptr [rip + flip_hip_frame_count], 0
	and qword ptr [rip + flip_frame_counts], 0
.Le1e83:
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm2, xmm0, xmm1
	vmaxss xmm0, xmm2, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm2
	vmovss dword ptr [rbp - 12], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_23fca8]
	call cos_approx
	vmovaps xmmword ptr [rbp - 48], xmm0
	vmovd xmm0, dword ptr [rbp - 12]
	call cos_approx
	vmovaps xmm2, xmmword ptr [rbp - 32]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovaps xmm3, xmmword ptr [rbp - 48]
	vmovd ecx, xmm0
	mov rdi, rbx
	vcmpltss xmm2, xmm2, dword ptr [rbp - 64]
	shl rcx, 32
	vxorps xmm1, xmm3, xmm1
	vblendvps xmm1, xmm3, xmm1, xmm2
	vextractps eax, xmm1, 0
	vmovss xmm1, dword ptr [rbp - 16]
	or rax, rcx
	vmovss dword ptr [rip + flip_pose_weight], xmm1
	mov edx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + int_2ce064], edx
	mov qword ptr [rip + flip_rotation_values], rax
	call get_ped_skeleton
	mov qword ptr [rip + flip_pose_data], rax
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size set_flip_pose_target, . - set_flip_pose_target
.endif

// Swaps a field of the player's ped animation component and restores it later.
.ifndef FROM_C_override_ped_anim_component
	.section .text.override_ped_anim_component,"ax",@progbits
	.globl override_ped_anim_component
	.type override_ped_anim_component,@function
override_ped_anim_component:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	cmp qword ptr [rip + overridden_anim_ped], 0
	mov rbx, rdi
	je .Lfdeae
	lea rdi, [rip + override_ped_handle]
	call get_entity_from_handle
	mov r14, rax
	test rax, rax
	je .Lfde7e
	cmp byte ptr [r14 + 48], 3
	jne .Lfde7e
	mov rax, qword ptr [r14 + 32]
	cmp rax, qword ptr [rip + long_2e2560]
	je .Lfdf24
.Lfde7e:
	xor eax, eax
.Lfde80:
	cmp rax, qword ptr [rip + overridden_anim_ped]
	jne .Lfdea6
	mov rcx, qword ptr [rax + 88]
	cmp rcx, qword ptr [rip + replaced_anim_value]
	jne .Lfdea6
	cmp r14, rbx
	je .Lfdec6
	mov rcx, qword ptr [rip + override_anim_value]
	mov qword ptr [rax + 88], rcx
.Lfdea6:
	and qword ptr [rip + overridden_anim_ped], 0
.Lfdeae:
	test rbx, rbx
	je .Lfdec6
	cmp byte ptr [rbx + 48], 3
	jne .Lfdec6
	mov rax, qword ptr [rbx + 32]
	cmp rax, qword ptr [rip + long_2e2560]
	je .Lfded1
.Lfdec6:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lfded1:
	mov rdi, rbx
	call get_ped_motion_component
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	test eax, eax
	je .Lfdec6
	mov rdx, qword ptr [r14 + 88]
	cmp rdx, qword ptr [rip + replaced_anim_value]
	je .Lfdec6
	mov rcx, qword ptr [rip + override_anim_value]
	cmp rdx, rcx
	je .Lfdf31
	cmp r14, qword ptr [rip + long_2e2570]
	je .Lfdf1b
	lea rdi, [rip + aPlayerAnimsPed]
	mov rsi, r14
	xor eax, eax
	call write_log_line
.Lfdf1b:
	mov qword ptr [rip + long_2e2570], r14
	jmp .Lfdec6
.Lfdf24:
	mov rdi, r14
	call get_ped_motion_component
	jmp .Lfde80
.Lfdf31:
	lea r15, [rip + override_ped_handle]
	mov rdi, rbx
	mov rsi, r15
	call get_entity_script_handle
	mov rdi, r15
	call get_entity_from_handle
	cmp rax, rbx
	jne .Lfdec6
	mov qword ptr [rip + overridden_anim_ped], r14
	mov rax, qword ptr [rip + replaced_anim_value]
	mov qword ptr [r14 + 88], rax
	jmp .Lfdec6
	.size override_ped_anim_component, . - override_ped_anim_component
.endif

// Returns the ped component looked up by its handle index.
.ifndef FROM_C_get_ped_motion_component
	.section .text.get_ped_motion_component,"ax",@progbits
	.globl get_ped_motion_component
	.type get_ped_motion_component,@function
get_ped_motion_component:
	test rdi, rdi
	je .Lfdf7d
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_4226D0
	jmp rax
.Lfdf7d:
	xor eax, eax
	ret
	.size get_ped_motion_component, . - get_ped_motion_component
.endif

// Turns the player's copied walking animation set on or off.
.ifndef FROM_C_update_walk_style_override
	.section .text.update_walk_style_override,"ax",@progbits
	.globl update_walk_style_override
	.type update_walk_style_override,@function
update_walk_style_override:
	mov eax, dword ptr [rip + walk_override_setting]
	mov ecx, esi
	or ecx, eax
	je .Lfe114
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov ebx, esi
	mov r14, rdi
	test rdx, rdx
	je .Lfdfbc
	mov rdi, rdx
	call get_entity_from_handle
	mov r15, rax
	mov eax, dword ptr [rip + walk_override_setting]
	jmp .Lfdfbf
.Lfdfbc:
	xor r15d, r15d
.Lfdfbf:
	test eax, eax
	je .Lfe069
	lea rdi, [rip + walk_override_ped_handle]
	call get_entity_from_handle
	mov r12, rax
	test rax, rax
	setne al
	cmp r12, r15
	sete cl
	and cl, al
	cmp cl, 1
	jne .Lfe005
	mov eax, dword ptr [rip + copied_walk_anim_set]
	cmp eax, dword ptr [rip + walk_override_setting]
	jne .Lfe062
	mov eax, dword ptr [rip + walk_override_anim_set]
	mov dword ptr [rip + copied_walk_anim_set], eax
	jmp .Lfe062
.Lfe005:
	test r12, r12
	je .Lfe062
	cmp r12, r14
	jne .Lfe01b
	cmp ebx, dword ptr [rip + walk_override_setting]
	je .Lfe108
.Lfe01b:
	lea rsi, [rbp - 36]
	mov rdi, r12
	call get_ped_anim_set_field
	test rax, rax
	je .Lfe062
	mov ecx, dword ptr [rax]
	cmp ecx, dword ptr [rip + walk_override_setting]
	jne .Lfe062
	mov edx, dword ptr [rip + walk_override_anim_set]
	mov rdi, r12
	mov rsi, rax
	call set_ped_anim_set
	mov rsi, qword ptr [rip + walk_override_ped_handle]
	mov edx, dword ptr [rip + walk_override_anim_set]
	lea rdi, [rip + aPlayerAnimsWal]
	xor eax, eax
	call write_log_line
.Lfe062:
	and dword ptr [rip + walk_override_setting], 0
.Lfe069:
	test ebx, ebx
	setne al
	test r14, r14
	setne cl
	and cl, al
	cmp r14, r15
	setne al
	and al, cl
	cmp al, 1
	jne .Lfe108
	mov rdi, r14
	call is_ped_safe_to_use
	test eax, eax
	je .Lfe108
	lea rsi, [rbp - 36]
	mov rdi, r14
	call get_ped_anim_set_field
	test rax, rax
	je .Lfe108
	cmp dword ptr [rbp - 36], 0
	jne .Lfe108
	mov r15, rax
	cmp dword ptr [rax], ebx
	je .Lfe108
	lea r12, [rip + walk_override_ped_handle]
	mov rdi, r14
	mov rsi, r12
	call get_entity_script_handle
	mov rdi, r12
	call get_entity_from_handle
	cmp rax, r14
	jne .Lfe108
	mov eax, dword ptr [r15]
	mov rdi, r14
	mov rsi, r15
	mov edx, ebx
	mov dword ptr [rip + walk_override_anim_set], eax
	mov dword ptr [rip + walk_override_setting], ebx
	call set_ped_anim_set
	mov rsi, qword ptr [rip + walk_override_ped_handle]
	mov edx, dword ptr [rip + walk_override_anim_set]
	mov ecx, ebx
	lea rdi, [rip + aPlayerAnimsWal_0]
	xor eax, eax
	call write_log_line
.Lfe108:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.Lfe114:
	ret
	.size update_walk_style_override, . - update_walk_style_override
.endif

// Returns the address and value of a ped's animation set field.
.ifndef FROM_C_get_ped_anim_set_field
	.section .text.get_ped_anim_set_field,"ax",@progbits
	.globl get_ped_anim_set_field
	.type get_ped_anim_set_field,@function
get_ped_anim_set_field:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	call get_ped_motion_component
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	mov r15d, eax
	xor r13d, r13d
	test eax, eax
	je .Lfe149
	mov r12, qword ptr [r14 + 136]
	jmp .Lfe14c
.Lfe149:
	xor r12d, r12d
.Lfe14c:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Lfe15d
	mov r13d, dword ptr [r12 + 100]
.Lfe15d:
	add r14, 292
	xor eax, eax
	test r15d, r15d
	mov dword ptr [rbx], r13d
	cmovne rax, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_ped_anim_set_field, . - get_ped_anim_set_field
.endif

// Writes a ped's animation set and marks it for refresh.
.ifndef FROM_C_set_ped_anim_set
	.section .text.set_ped_anim_set,"ax",@progbits
	.globl set_ped_anim_set
	.type set_ped_anim_set,@function
set_ped_anim_set:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_411500
	mov r14d, edx
	mov r15, rsi
	call rax
	mov rdi, rax
	mov rbx, rax
	mov dword ptr [r15], r14d
	call is_valid_pointer
	test eax, eax
	je .Lfe1b5
	mov byte ptr [rbx + 25145], 1
.Lfe1b5:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_ped_anim_set, . - set_ped_anim_set
.endif

// Gives a ped back its own walk set after a copied one.
.ifndef FROM_C_restore_copied_walk_style
	.section .text.restore_copied_walk_style,"ax",@progbits
	.globl restore_copied_walk_style
	.type restore_copied_walk_style,@function
restore_copied_walk_style:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea rdi, [rip + walk_style_source_ped]
	call get_entity_from_handle
	mov r14, rax
	mov r15b, 1
	test rax, rax
	je .L10088f
	lea rsi, [rbp - 28]
	mov rdi, r14
	call get_ped_anim_set_field
	test rax, rax
	je .L10088f
	mov rbx, rax
	mov eax, dword ptr [rax]
	cmp eax, dword ptr [rip + walk_style_original_model]
	jne .L10088a
	mov edx, dword ptr [rip + copied_walk_anim_set]
	mov rdi, r14
	mov rsi, rbx
	call set_ped_anim_set
.L10088a:
	xor r15d, r15d
	jmp .L100891
.L10088f:
	xor ebx, ebx
.L100891:
	cmp byte ptr [rip + is_walk_copy_requested], 0
	je .L1008a1
	and dword ptr [rip + walk_copy_scheduled_value], 0
.L1008a1:
	test r14, r14
	je .L1008b6
	cmp byte ptr [rip + data_2ceaf5], 0
	je .L1008b6
	xor edi, edi
	call schedule_walk_copy_update
.L1008b6:
	mov rsi, qword ptr [rip + walk_style_source_ped]
	mov edx, dword ptr [rip + walk_style_original_model]
	mov ecx, dword ptr [rip + copied_walk_anim_set]
	test r15b, r15b
	je .L1008d3
	xor r8d, r8d
	jmp .L1008d6
.L1008d3:
	mov r8d, dword ptr [rbx]
.L1008d6:
	lea rdi, [rip + aWalkCopyOffPed]
	xor eax, eax
	call write_log_line
	and word ptr [rip + walk_copy_state_bytes], 0
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_copied_walk_style, . - restore_copied_walk_style
.endif

// Cancels the pending walk task and schedules applying a walk style.
.ifndef FROM_C_schedule_walk_copy_update
	.section .text.schedule_walk_copy_update,"ax",@progbits
	.globl schedule_walk_copy_update
	.type schedule_walk_copy_update,@function
schedule_walk_copy_update:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp byte ptr [rip + data_2ceaf5], 0
	mov ebx, edi
	je .L10092b
	lea rsi, [rip + walk_style_source_ped]
	push 2
	pop rdx
	mov edi, NATIVE_CLEAR_PED_DESIRED_LOCO_MOTION_TYPE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov byte ptr [rip + data_2ceaf5], 0
.L10092b:
	test ebx, ebx
	jne .L100935
	mov ebx, dword ptr [rip + int_2ceae8]
.L100935:
	mov dword ptr [rip + walk_copy_scheduled_value], ebx
	setne byte ptr [rip + is_walk_copy_requested]
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 15
	mov dword ptr [rip + int_2ceaf0], eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size schedule_walk_copy_update, . - schedule_walk_copy_update
.endif

// Stops the menu's animations on all recorded peds and releases the dictionary.
.ifndef FROM_C_stop_running_animations
	.section .text.stop_running_animations,"ax",@progbits
	.globl stop_running_animations
	.type stop_running_animations,@function
stop_running_animations:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 112]
	xor r13d, r13d
	lea r14, [rbp - 80]
	vmovups ymmword ptr [rbx], ymm0
	push 4
	pop r15
	xor r12d, r12d
.L100f5b:
	mov eax, dword ptr [rip + animation_request_state]
	mov ecx, dword ptr [rip + animation_run_stage]
	cmp eax, 2
	jl .L100ff8
	cmp dword ptr [rip + data_2e2d44], 0
	jne .L100ff8
	movsxd rdx, ecx
	cmp r12, rdx
	jge .L100ff8
	mov rdi, qword ptr [rip + animated_ped_handles]
	add rdi, r13
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L100fec
	mov rax, qword ptr [rip + animated_ped_handles]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_CLEAR_PED_TASKS
	mov rsi, r14
	mov edx, r15d
	mov rcx, qword ptr [rax + r13]
	mov qword ptr [rbp - 80], rcx
	mov rcx, rbx
	mov rax, qword ptr [rax + r13 + 8]
	mov qword ptr [rbp - 72], rax
	vmovaps xmmword ptr [rbp - 64], xmm0
	call call_native_guarded
	mov rax, qword ptr [rip + animated_spooner_ped_mask]
	bt rax, r12
	jae .L100fec
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	mov rsi, r14
	push 3
	pop rdx
	mov rcx, rbx
	call call_native_guarded
.L100fec:
	inc r12
	add r13, 16
	jmp .L100f5b
.L100ff8:
	cmp eax, 2
	jne .L101020
	mov esi, dword ptr [rip + playing_animation_key]
	mov edx, dword ptr [rip + data_2e2d5c]
	lea rdi, [rip + aAnimStopXXOnD]
	xor eax, eax
	vzeroupper
	call write_log_line
	mov eax, dword ptr [rip + animation_request_state]
.L101020:
	and qword ptr [rip + animated_spooner_ped_mask], 0
	and dword ptr [rip + is_animation_requested], 0
	and qword ptr [rip + animation_target_selection], 0
	and dword ptr [rip + animation_play_variant], 0
	and dword ptr [rip + animation_run_stage], 0
	mov ecx, dword ptr [rip + previous_animation_id]
	mov esi, dword ptr [rip + playing_animation_key]
	test eax, eax
	je .L10105f
	cmp esi, ecx
	jne .L101063
	xor eax, eax
	mov esi, ecx
	jmp .L101086
.L10105f:
	mov al, 1
	jmp .L101086
.L101063:
	mov edi, NATIVE_REMOVE_ANIM_DICT
	vzeroupper
	call call_native_one_argument
	cmp dword ptr [rip + animation_request_state], 0
	mov ecx, dword ptr [rip + previous_animation_id]
	mov esi, dword ptr [rip + playing_animation_key]
	sete al
.L101086:
	test al, al
	jne .L1010ac
	mov eax, dword ptr [rip + animation_primary_id]
	test eax, eax
	je .L1010ac
	cmp eax, ecx
	je .L1010ac
	cmp eax, esi
	je .L1010ac
	mov edi, NATIVE_REMOVE_ANIM_DICT
	mov rsi, rax
	vzeroupper
	call call_native_one_argument
.L1010ac:
	and dword ptr [rip + animation_request_state], 0
	and dword ptr [rip + animation_primary_id], 0
	and dword ptr [rip + paired_animation_index], 0
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size stop_running_animations, . - stop_running_animations
.endif

// Requests an animation dictionary and queues the clip, with partner sync.
.ifndef FROM_C_request_animation_play
	.section .text.request_animation_play,"ax",@progbits
	.globl request_animation_play
	.type request_animation_play,@function
request_animation_play:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov eax, dword ptr [rip + is_animation_requested]
	mov dword ptr [rbp - 60], r9d
	mov ebx, ecx
	mov ecx, dword ptr [rip + animations_int_2e2d88]
	mov r15d, r8d
	mov r14d, edx
	mov r12d, esi
	mov r13d, edi
	mov dword ptr [rbp - 56], eax
	mov eax, dword ptr [rip + animations_int_2e2d84]
	mov qword ptr [rbp - 72], rax
	mov dword ptr [rbp - 52], ecx
	call start_selected_animation
	mov dword ptr [rip + animation_request_kind], ebx
	mov dword ptr [rip + animation_loop_option], r15d
	mov r15d, r13d
	mov edi, NATIVE_DOES_ANIM_DICT_EXIST
	mov dword ptr [rbp - 44], r13d
	mov rsi, r15
	call call_native_one_argument
	mov dword ptr [rbp - 48], r12d
	mov edx, r12d
	mov r13d, eax
	mov r8d, eax
	lea rdi, [rip + aAnimReqDictXCl]
	mov rsi, r15
	mov ecx, r14d
	mov r9d, ebx
	xor eax, eax
	mov r12d, dword ptr [rbp - 60]
	mov dword ptr [rsp], r12d
	call write_log_line
	test r13d, r13d
	je .L1011c5
	test r12d, r12d
	sete cl
	test r14d, r14d
	setne al
	or al, cl
	jne .L1011e7
	cmp dword ptr [rbp - 56], 0
	jne .L1011e7
	mov eax, dword ptr [rbp - 44]
	mov ecx, dword ptr [rbp - 48]
	lea rdi, [rip + aSyncNowPickThe]
	mov dword ptr [rip + is_animation_requested], 1
	mov dword ptr [rip + animations_int_2e2d84], eax
	mov dword ptr [rip + animations_int_2e2d88], ecx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	push 3
	pop rdi
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp play_ui_sound
.L1011c5:
	lea rdi, [rip + aAnimationNotFo]
	call translate_text
	mov rdi, rax
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp show_refusal_message
.L1011e7:
	test al, al
	je .L1011f6
	mov eax, dword ptr [rbp - 44]
	mov ebx, dword ptr [rbp - 48]
	mov r12d, eax
	jmp .L10121f
.L1011f6:
	mov eax, dword ptr [rbp - 44]
	mov edi, NATIVE_REQUEST_ANIM_DICT
	mov rsi, r15
	mov dword ptr [rip + animation_primary_id], eax
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rip + animation_secondary_id], eax
	call call_native_one_argument
	mov r12, qword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 52]
	mov r15, r12
.L10121f:
	mov edi, NATIVE_REQUEST_ANIM_DICT
	mov rsi, r15
	call call_native_one_argument
	xor eax, eax
	test ebx, ebx
	sete al
	mov dword ptr [rip + int_2e2dd4], eax
	mov dword ptr [rip + playing_animation_key], r12d
	mov dword ptr [rip + data_2e2d5c], ebx
	mov dword ptr [rip + data_2e2d44], r14d
	and qword ptr [rip + data_2e2d48], 0
	mov dword ptr [rip + animation_request_state], 1
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size request_animation_play, . - request_animation_play
.endif

// Stops the previous animation and records the chosen one's display name.
.ifndef FROM_C_start_selected_animation
	.section .text.start_selected_animation,"ax",@progbits
	.globl start_selected_animation
	.type start_selected_animation,@function
start_selected_animation:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15d, dword ptr [rip + is_animation_requested]
	cmp dword ptr [rip + int_2ca894], 0
	mov ebx, esi
	mov r14d, edi
	je .L1012b7
	cmp dword ptr [rip + animation_request_state], 2
	jne .L1012b7
	cmp dword ptr [rip + data_2e2d44], 0
	jne .L1012b7
	cmp dword ptr [rip + paired_animation_index], 0
	jne .L1012b7
	cmp dword ptr [rip + animation_run_stage], 0
	je .L1012b7
	call park_running_animations
.L1012b7:
	call stop_running_animations
	test r14d, r14d
	je .L1012fa
	xor eax, eax
	test r15d, r15d
	lea r15, [rip + animation_status_names]
	mov edi, r14d
	mov esi, ebx
	setne al
	imul rax, rax, 30
	add r15, rax
	call find_animation_table_index
	test eax, eax
	js .L101303
	push 30
	pop rsi
	mov rdi, r15
	mov edx, eax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp copy_animation_label
.L1012fa:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L101303:
	mov ecx, dword ptr [rip + data_2c9c68]
	mov eax, 256
	cmp ecx, eax
	cmovb eax, ecx
	xor r12d, r12d
	cmp dword ptr [rip + animation_play_state], 2
	jne .L101369
	cmp dword ptr [rip + selected_animation_state], r14d
	jne .L101369
	mov rcx, qword ptr [rip + animation_row_flags]
	xor r12d, r12d
	lea rdx, [rip + menu_page_key_cache_id]
	xor esi, esi
.L10133b:
	cmp rsi, rax
	jae .L101369
	test r12, r12
	jne .L101369
	cmp dword ptr [rdx + 4*rsi + 536], ebx
	jne .L10135d
	cmp byte ptr [rcx], 0
	mov r12d, 0
	cmovne r12, rcx
	jmp .L101360
.L10135d:
	xor r12d, r12d
.L101360:
	inc rsi
	add rcx, 32
	jmp .L10133b
.L101369:
	call find_free_slot_of_six
	cdqe
	lea rcx, [rip + animations_data_2e2e7c]
	xor edx, edx
.L101379:
	cmp rdx, rax
	jge .L1013a4
	test r12, r12
	jne .L1013a4
	cmp dword ptr [rcx - 12], r14d
	jne .L101398
	cmp dword ptr [rcx - 8], ebx
	mov r12d, 0
	cmove r12, rcx
	jmp .L10139b
.L101398:
	xor r12d, r12d
.L10139b:
	inc rdx
	add rcx, 32
	jmp .L101379
.L1013a4:
	lea rbx, [r15 + 30]
	test r12, r12
	jne .L1013bc
	lea rdi, [rip + aAnimation]
	call translate_text
	mov r12, rax
.L1013bc:
	mov rdi, r15
	mov rsi, rbx
	mov rdx, r12
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp copy_utf8_string
	.size start_selected_animation, . - start_selected_animation
.endif

// Moves running animations to a saved list before they are replaced.
.ifndef FROM_C_park_running_animations
	.section .text.park_running_animations,"ax",@progbits
	.globl park_running_animations
	.type park_running_animations,@function
park_running_animations:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov al, byte ptr [rip + parked_animation_group_id]
	lea ecx, [rax + 2]
	inc al
	movzx ecx, cl
	movzx edx, al
	cmovne ecx, edx
	cmp dl, 2
	push 1
	pop rax
	cmovb edx, eax
	lea r15, [rbp - 91]
	lea r13, [rbp - 120]
	xor r14d, r14d
	xor ebx, ebx
	mov byte ptr [rip + parked_animation_group_id], cl
	mov qword ptr [rbp - 48], 0
	mov dword ptr [rbp - 52], edx
.L10141e:
	movsxd rax, dword ptr [rip + animation_run_stage]
	cmp rbx, rax
	jge .L1015ad
	mov rax, qword ptr [rip + animated_ped_handles]
	test r14, r14
	vxorps xmm0, xmm0, xmm0
	mov rdi, r13
	mov rcx, qword ptr [rax + r14]
	mov qword ptr [rbp - 120], rcx
	mov ecx, dword ptr [rip + animation_primary_id]
	mov rax, qword ptr [rax + r14 + 8]
	mov qword ptr [rbp - 112], rax
	setne al
	test ecx, ecx
	setne dl
	test al, dl
	mov eax, dword ptr [rip + playing_animation_key]
	lea rdx, [rip + animation_secondary_id]
	cmovne eax, ecx
	lea rcx, [rip + data_2e2d5c]
	mov dword ptr [rbp - 104], eax
	cmovne rcx, rdx
	mov ecx, dword ptr [rcx]
	mov dword ptr [rbp - 100], ecx
	mov rcx, qword ptr [rip + animated_spooner_ped_mask]
	bt rcx, rbx
	mov ecx, dword ptr [rbp - 52]
	setb byte ptr [rbp - 96]
	mov byte ptr [rbp - 95], cl
	mov cl, byte ptr [rip + data_2e2dcc]
	mov byte ptr [rbp - 94], cl
	mov byte ptr [rbp - 92], 0
	vmovups ymmword ptr [r15], ymm0
	and dword ptr [r15 + 31], 0
	cmp eax, dword ptr [rip + previous_animation_id]
	mov ecx, dword ptr [rip + animation_play_variant]
	setne byte ptr [rbp - 93]
	xor eax, eax
	cmp dword ptr [rip + animation_loop_option], 0
	setne al
	cmp ecx, 1
	adc ecx, -1
	add ecx, ecx
	or ecx, eax
	mov byte ptr [rbp - 61], cl
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L1015a1
	mov rdi, r13
	mov r12, r13
	call find_parked_animation_index
	test eax, eax
	js .L10151c
	mov rcx, qword ptr [rip + parked_animation_list]
	mov edx, eax
	mov edi, eax
	shl rdx, 6
	mov sil, byte ptr [rcx + rdx + 24]
	or byte ptr [rbp - 96], sil
	xor esi, esi
	mov byte ptr [rcx + rdx + 24], 0
	call remove_parked_animation
.L10151c:
	movsxd r13, dword ptr [rip + parked_animation_count]
	cmp r13, 32
	jne .L101539
	mov r13, r12
	mov rdi, r12
	push 1
	pop rsi
	call stop_animation_entry
	jmp .L1015a1
.L101539:
	test r14, r14
	mov rdi, r15
	lea rsi, [rbp - 61]
	setne al
	cmp dword ptr [rip + animation_primary_id], 0
	setne cl
	and cl, al
	movzx eax, cl
	imul rdx, rax, 30
	lea rax, [rip + animation_status_names]
	add rdx, rax
	call copy_utf8_string
	vmovups ymm0, ymmword ptr [rbp - 120]
	vmovups ymm1, ymmword ptr [rbp - 88]
	mov rax, qword ptr [rip + parked_animation_list]
	lea ecx, [r13 + 1]
	shl r13, 6
	mov dword ptr [rip + parked_animation_count], ecx
	vmovups ymmword ptr [rax + r13 + 32], ymm1
	vmovups ymmword ptr [rax + r13], ymm0
	mov rax, qword ptr [rbp - 48]
	mov r13, r12
	inc eax
	mov qword ptr [rbp - 48], rax
.L1015a1:
	inc rbx
	add r14, 16
	jmp .L10141e
.L1015ad:
	and dword ptr [rip + animation_run_stage], 0
	mov rsi, qword ptr [rbp - 48]
	test esi, esi
	je .L1015c3
	and dword ptr [rip + animation_request_state], 0
.L1015c3:
	mov dword ptr [rip + has_parked_animations_changed], 1
	lea rdi, [rip + aR46bAnimDParke]
	xor eax, eax
	mov edx, dword ptr [rip + parked_animation_count]
	vzeroupper
	call write_log_line
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size park_running_animations, . - park_running_animations
.endif

// Finds a ped's entry in the parked animation list.
.ifndef FROM_C_find_parked_animation_index
	.section .text.find_parked_animation_index,"ax",@progbits
	.globl find_parked_animation_index
	.type find_parked_animation_index,@function
find_parked_animation_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, dword ptr [rip + parked_animation_count]
	mov r14, qword ptr [rip + parked_animation_list]
	mov rbx, rdi
	xor r12d, r12d
	mov ecx, eax
	sar ecx, 31
	andn r13d, ecx, eax
	push -1
	pop r15
.L101622:
	cmp r13, r12
	je .L101642
	mov rdi, rbx
	mov rsi, r14
	call are_handles_equal
	test eax, eax
	jne .L10163f
	inc r12
	add r14, 64
	jmp .L101622
.L10163f:
	mov r15d, r12d
.L101642:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_parked_animation_index, . - find_parked_animation_index
.endif

// Stops one parked animation, removes it and releases its dictionary if unused.
.ifndef FROM_C_remove_parked_animation
	.section .text.remove_parked_animation,"ax",@progbits
	.globl remove_parked_animation
	.type remove_parked_animation,@function
remove_parked_animation:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	mov rax, qword ptr [rip + parked_animation_list]
	movsxd rbx, edi
	lea rdi, [rbp - 80]
	mov r14, rbx
	shl r14, 6
	vmovups ymm0, ymmword ptr [rax + r14]
	vmovups ymm1, ymmword ptr [rax + r14 + 32]
	vmovups ymmword ptr [rdi], ymm0
	vmovups ymmword ptr [rdi + 32], ymm1
	vzeroupper
	call stop_animation_entry
	movsxd rcx, dword ptr [rip + parked_animation_count]
	mov rax, qword ptr [rip + parked_animation_list]
	dec rcx
	lea rdx, [r14 + rax + 64]
.L1016a8:
	cmp rbx, rcx
	jge .L1016c9
	vmovups ymm0, ymmword ptr [rdx]
	vmovups ymm1, ymmword ptr [rdx + 32]
	inc rbx
	vmovups ymmword ptr [rdx - 32], ymm1
	vmovups ymmword ptr [rdx - 64], ymm0
	add rdx, 64
	jmp .L1016a8
.L1016c9:
	mov edx, ecx
	mov esi, dword ptr [rbp - 64]
	mov dword ptr [rip + parked_animation_count], ecx
	xor edi, edi
	sar edx, 31
	andn edx, edx, ecx
	xor ecx, ecx
	shl rdx, 6
.L1016e4:
	cmp rdx, rdi
	je .L1016fd
	xor r8d, r8d
	cmp dword ptr [rax + rdi + 16], esi
	sete r8b
	add rdi, 64
	or ecx, r8d
	jmp .L1016e4
.L1016fd:
	cmp byte ptr [rbp - 53], 0
	je .L10172d
	test ecx, ecx
	jne .L10172d
	cmp dword ptr [rip + animation_request_state], 0
	je .L101720
	cmp dword ptr [rip + playing_animation_key], esi
	je .L10172d
	cmp dword ptr [rip + animation_primary_id], esi
	je .L10172d
.L101720:
	mov edi, NATIVE_REMOVE_ANIM_DICT
	vzeroupper
	call call_native_one_argument
.L10172d:
	mov dword ptr [rip + has_parked_animations_changed], 1
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
	.size remove_parked_animation, . - remove_parked_animation
.endif

// Stops the animation and props of one entry.
.ifndef FROM_C_stop_animation_entry
	.section .text.stop_animation_entry,"ax",@progbits
	.globl stop_animation_entry
	.type stop_animation_entry,@function
stop_animation_entry:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rdi]
	mov r14d, esi
	mov rbx, rdi
	vmovaps xmmword ptr [rbp - 48], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 32], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 80], ymm0
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L1017b1
	test r14d, r14d
	je .L101796
	lea rsi, [rbp - 48]
	push 4
	pop rdx
	lea rcx, [rbp - 80]
	mov edi, NATIVE_CLEAR_PED_TASKS
	call call_native_guarded
.L101796:
	test byte ptr [rbx + 24], 1
	je .L1017b1
	lea rsi, [rbp - 48]
	push 3
	pop rdx
	lea rcx, [rbp - 80]
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	call call_native_guarded
.L1017b1:
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	ret
	.size stop_animation_entry, . - stop_animation_entry
.endif

// Finds a dictionary and clip pair in the built-in animation table.
.ifndef FROM_C_find_animation_table_index
	.section .text.find_animation_table_index,"ax",@progbits
	.globl find_animation_table_index
	.type find_animation_table_index,@function
find_animation_table_index:
	mov ecx, 180
	push -1
	pop rax
	lea rdx, [rip + data_223360]
.L1017c9:
	test ecx, ecx
	js .L1017e9
	mov r8d, ecx
	imul r8, r8, 24
	cmp dword ptr [r8 + rdx], edi
	jne .L1017e3
	add r8, rdx
	cmp dword ptr [r8 + 4], esi
	je .L1017e7
.L1017e3:
	dec ecx
	jmp .L1017c9
.L1017e7:
	mov eax, ecx
.L1017e9:
	ret
	.size find_animation_table_index, . - find_animation_table_index
.endif

// Writes an animation's menu name with its gender tag.
.ifndef FROM_C_copy_animation_label
	.section .text.copy_animation_label,"ax",@progbits
	.globl copy_animation_label
	.type copy_animation_label,@function
copy_animation_label:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov eax, esi
	lea r12, [rip + data_223360]
	mov rbx, rdi
	lea r14, [rdi + rax - 4]
	mov eax, edx
	imul r15, rax, 24
	mov rdi, qword ptr [r15 + r12 + 16]
	call translate_text
	mov rdi, rbx
	mov rsi, r14
	mov rdx, rax
	call copy_utf8_string
	mov al, byte ptr [r15 + r12 + 8]
	xor ecx, ecx
	test al, al
	push 70
	pop rdx
	cmovns edx, ecx
	test al, 64
	push 77
	pop rsi
	cmove esi, edx
	mov rdi, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp append_gender_tag
	.size copy_animation_label, . - copy_animation_label
.endif

// Returns the value pointer of entry N when the entry has the expected type hash.
.ifndef FROM_C_find_typed_variable_slot
	.section .text.find_typed_variable_slot,"ax",@progbits
	.globl find_typed_variable_slot
	.type find_typed_variable_slot,@function
find_typed_variable_slot:
	mov ecx, esi
	mov rax, qword ptr [rdi + 32]
	imul rcx, rcx, 12
	mov esi, dword ptr [rax + rcx]
	mov dword ptr [rdx], esi
	cmp dword ptr [rax + rcx + 4], 770636509
	jne .L13467a
	movzx eax, word ptr [rax + rcx + 10]
	shl eax, 2
	add rax, qword ptr [rdi + 104]
	ret
.L13467a:
	xor eax, eax
	ret
	.size find_typed_variable_slot, . - find_typed_variable_slot
.endif

// Adds a table offset for the given kind to a base pointer.
.ifndef FROM_C_get_data_offset_by_kind
	.section .text.get_data_offset_by_kind,"ax",@progbits
	.globl get_data_offset_by_kind
	.type get_data_offset_by_kind,@function
get_data_offset_by_kind:
	mov rax, rdi
	cmp edx, 9
	cmove rax, rsi
	test rax, rax
	je .L134713
	movsxd rcx, edx
	lea rdx, [rip + animations_data_2727e0]
	imul rcx, rcx, 6
	movzx ecx, word ptr [rcx + rdx]
	add rax, rcx
	ret
.L134713:
	xor eax, eax
	ret
	.size get_data_offset_by_kind, . - get_data_offset_by_kind
.endif

// Returns the hash of entry N in a validated clip list.
.ifndef FROM_C_get_clip_hash_by_index
	.section .text.get_clip_hash_by_index,"ax",@progbits
	.globl get_clip_hash_by_index
	.type get_clip_hash_by_index,@function
get_clip_hash_by_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, esi
	call get_ped_skeleton
	test rax, rax
	je .L134dd0
	mov r15, qword ptr [rax + 24]
	jmp .L134dd3
.L134dd0:
	xor r15d, r15d
.L134dd3:
	mov rdi, r15
	call is_valid_pointer
	xor r14d, r14d
	test eax, eax
	je .L134de8
	mov r12, qword ptr [r15 + 40]
	jmp .L134deb
.L134de8:
	xor r12d, r12d
.L134deb:
	mov rdi, r12
	call is_valid_pointer
	test ebx, ebx
	js .L134e0f
	test eax, eax
	je .L134e0f
	movzx eax, word ptr [r15 + 108]
	cmp ebx, eax
	jae .L134e0f
	mov eax, ebx
	imul rax, rax, 80
	mov r14d, dword ptr [r12 + rax + 28]
.L134e0f:
	mov eax, r14d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_clip_hash_by_index, . - get_clip_hash_by_index
.endif

// Walks several clip lists to find the hash at an overall index.
.ifndef FROM_C_get_clip_by_flat_index
	.section .text.get_clip_by_flat_index,"ax",@progbits
	.globl get_clip_by_flat_index
	.type get_clip_by_flat_index,@function
get_clip_by_flat_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rax, qword ptr [rdi]
	mov dword ptr [rbp - 48], ecx
	mov r14, rdx
	mov ebx, esi
	call qword ptr [rax + 176]
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	xor r8d, r8d
	mov dword ptr [rbp - 44], ebx
	test eax, eax
	je .L134fbd
	movsxd rax, dword ptr [r15 + 20]
	mov qword ptr [rbp - 72], rax
	jmp .L134fc5
.L134fbd:
	mov qword ptr [rbp - 72], 0
.L134fc5:
	xor r12d, r12d
	mov qword ptr [rbp - 64], r15
.L134fcc:
	cmp r12, qword ptr [rbp - 72]
	jge .L135087
	cmp r12, 63
	ja .L135087
	mov r13, qword ptr [r15 + 8*r12 + 24]
	mov rbx, r8
	mov rdi, r13
	call is_valid_pointer
	mov dword ptr [rbp - 52], eax
	test eax, eax
	je .L134ffd
	mov r15, qword ptr [r13 + 40]
	jmp .L135000
.L134ffd:
	xor r15d, r15d
.L135000:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L135013
	movzx eax, word ptr [r13 + 108]
	jmp .L135015
.L135013:
	xor eax, eax
.L135015:
	cmp dword ptr [rbp - 48], 0
	mov r8, rbx
	je .L13503e
	mov ecx, eax
	lea rdx, [r15 + 28]
	xor esi, esi
	neg rcx
.L135029:
	cmp rcx, rsi
	je .L13503e
	mov edi, dword ptr [rdx]
	cmp edi, dword ptr [r14]
	je .L135072
	dec rsi
	add rdx, 80
	jmp .L135029
.L13503e:
	cmp dword ptr [rbp - 48], 0
	jne .L135054
	mov ecx, dword ptr [rbp - 44]
	sub ecx, r8d
	jl .L135054
	add eax, r8d
	cmp dword ptr [rbp - 44], eax
	jl .L13508c
.L135054:
	cmp dword ptr [rbp - 52], 0
	je .L135061
	movzx eax, word ptr [r13 + 108]
	jmp .L135063
.L135061:
	xor eax, eax
.L135063:
	mov r15, qword ptr [rbp - 64]
	add r8d, eax
	inc r12
	jmp .L134fcc
.L135072:
	sub r8d, esi
	mov eax, r8d
.L135078:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L135087:
	push -1
	pop rax
	jmp .L135078
.L13508c:
	imul rax, rcx, 80
	mov eax, dword ptr [r15 + rax + 28]
	mov dword ptr [r14], eax
	mov eax, dword ptr [rbp - 44]
	jmp .L135078
	.size get_clip_by_flat_index, . - get_clip_by_flat_index
.endif

// Collects the name hashes of up to 40 loaded sets of an object.
.ifndef FROM_C_collect_clip_set_hashes
	.section .text.collect_clip_set_hashes,"ax",@progbits
	.globl collect_clip_set_hashes
	.type collect_clip_set_hashes,@function
collect_clip_set_hashes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13, qword ptr [rdi + 40]
	mov ebx, dword ptr [rdi + 68]
	mov r15, rdi
	mov dword ptr [rbp - 44], ecx
	mov qword ptr [rbp - 56], rdx
	mov r14, rsi
	mov rdi, r13
	call is_valid_pointer
	xor r12d, r12d
	mov ecx, 0
	test eax, eax
	je .L1350da
	mov ecx, dword ptr [r13 + 28]
.L1350da:
	mov dword ptr [r14], ecx
	cmp ebx, 40
	push 40
	pop r14
	cmovb r14d, ebx
	xor ebx, ebx
.L1350ea:
	cmp rbx, r14
	jae .L135120
	cmp r12d, dword ptr [rbp - 44]
	jae .L135120
	mov r13, qword ptr [r15 + 8*rbx + 72]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L13511b
	mov eax, dword ptr [r13 + 28]
	test eax, eax
	je .L13511b
	mov rdx, qword ptr [rbp - 56]
	mov ecx, r12d
	inc r12d
	mov dword ptr [rdx + 4*rcx], eax
.L13511b:
	inc rbx
	jmp .L1350ea
.L135120:
	mov eax, r12d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size collect_clip_set_hashes, . - collect_clip_set_hashes
.endif

// Finds the motion tree node of type 139 in an entity's animation tree.
.ifndef FROM_C_find_vehicle_motion_node
	.section .text.find_vehicle_motion_node,"ax",@progbits
	.globl find_vehicle_motion_node
	.type find_vehicle_motion_node,@function
find_vehicle_motion_node:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L135193
	call get_ped_motion_network
	test rax, rax
	je .L135193
	mov ecx, dword ptr [rax + 16]
	cmp rcx, 7
	ja .L135193
	mov rdi, qword ptr [rax + 8*rcx + 32]
	push 6
	pop rsi
	pop rbp
	jmp find_tree_node_by_type
.L135193:
	xor eax, eax
	pop rbp
	ret
	.size find_vehicle_motion_node, . - find_vehicle_motion_node
.endif

// Returns the validated data pointer of the entity's found motion node.
.ifndef FROM_C_get_motion_node_data
	.section .text.get_motion_node_data,"ax",@progbits
	.globl get_motion_node_data
	.type get_motion_node_data,@function
get_motion_node_data:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call find_vehicle_motion_node
	test rax, rax
	je .L1351b0
	mov rbx, qword ptr [rax + 296]
	jmp .L1351b2
.L1351b0:
	xor ebx, ebx
.L1351b2:
	mov rdi, rbx
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	cmovne rcx, rbx
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_motion_node_data, . - get_motion_node_data
.endif

// Returns a table value for the front, side or back quarter of an angle.
.ifndef FROM_C_pick_direction_from_angle
	.section .text.pick_direction_from_angle,"ax",@progbits
	.globl pick_direction_from_angle
	.type pick_direction_from_angle,@function
pick_direction_from_angle:
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovss xmm2, dword ptr [rip + animations_int_23ff34]
	vandps xmm1, xmm0, xmm1
	vucomiss xmm2, xmm1
	jbe .L13524f
	xor eax, eax
	jmp .L135270
.L13524f:
	vucomiss xmm1, dword ptr [rip + animations_int_240388]
	jbe .L13525e
	push 2
	pop rax
	jmp .L135270
.L13525e:
	vxorps xmm1, xmm1, xmm1
	xor eax, eax
	vucomiss xmm0, xmm1
	setbe al
	lea rax, [rax + rax + 1]
.L135270:
	lea rcx, [rip + animations_data_2415a0]
	mov eax, dword ptr [rcx + 4*rax]
	ret
	.size pick_direction_from_angle, . - pick_direction_from_angle
.endif

// Plays a motion by its own tree when possible, else through a task native.
.ifndef FROM_C_play_move_on_ped
	.section .text.play_move_on_ped,"ax",@progbits
	.globl play_move_on_ped
	.type play_move_on_ped,@function
play_move_on_ped:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov dword ptr [rbp - 44], r8d
	mov r13d, ecx
	mov r14d, edx
	mov r15, rsi
	mov r12, rdi
	call get_entity_from_handle
	test rax, rax
	je .L135373
	mov rdi, rax
	mov rbx, rax
	call find_vehicle_motion_node
	test rax, rax
	jne .L135355
	push 2
	pop rdx
	mov edi, NATIVE_GET_PED_GRAPPLE_STATE
	mov rsi, r12
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	cmp eax, -1
	je .L135373
.L135355:
	lea rdx, [rbp - 68]
	mov rdi, r12
	mov rsi, rbx
	mov dword ptr [rdx], r14d
	and dword ptr [rdx + 4], 0
	mov dword ptr [rdx + 8], r13d
	call insert_clip_into_network
	test eax, eax
	jne .L1353ce
.L135373:
	vmovups xmm0, xmmword ptr [r12]
	lea rax, [rbp - 160]
	cmp dword ptr [rbp - 44], 0
	lea rsi, [rbp - 56]
	mov edi, NATIVE_TASK_PUT_PED_DIRECTLY_INTO_GRAPPLE
	vmovaps xmmword ptr [rax], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rax + 32], ymm0
	vmovups ymmword ptr [rax + 48], ymm0
	vmovups xmm0, xmmword ptr [r15]
	mov qword ptr [rsi], rax
	vmovaps xmmword ptr [rax + 16], xmm0
	mov dword ptr [rax + 36], r14d
	mov word ptr [rax + 32], 257
	mov byte ptr [rax + 34], 1
	mov eax, NATIVE_TASK_PUT_PED_DIRECTLY_INTO_MELEE
	cmove rdi, rax
	push 1
	pop rdx
	vzeroupper
	call call_native_no_result_buffer
.L1353ce:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size play_move_on_ped, . - play_move_on_ped
.endif

// Returns a ped's validated animation network pointer.
.ifndef FROM_C_get_ped_motion_network
	.section .text.get_ped_motion_network,"ax",@progbits
	.globl get_ped_motion_network
	.type get_ped_motion_network,@function
get_ped_motion_network:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_411360
	call rax
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	test eax, eax
	je .L135408
	mov rbx, qword ptr [rbx + 1616]
	jmp .L13540a
.L135408:
	xor ebx, ebx
.L13540a:
	mov rdi, rbx
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	cmovne rcx, rbx
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_ped_motion_network, . - get_ped_motion_network
.endif

// Searches an animation tree recursively for a node of type 139.
.ifndef FROM_C_find_tree_node_by_type
	.section .text.find_tree_node_by_type,"ax",@progbits
	.globl find_tree_node_by_type
	.type find_tree_node_by_type,@function
find_tree_node_by_type:
.L135424:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14d, esi
	mov rbx, rdi
	call is_valid_pointer
	test eax, eax
	je .L13549a
	mov eax, 2047
	and eax, dword ptr [rbx + 208]
	cmp eax, 139
	jne .L135458
	mov rax, rbx
	jmp .L13549c
.L135458:
	mov eax, dword ptr [rbx + 104]
	lea r15d, [r14 - 1]
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	cmp eax, 8
	push 8
	pop r12
	cmovl r12d, eax
	xor r13d, r13d
	xor eax, eax
.L135479:
	test r14d, r14d
	je .L13549c
	test rax, rax
	jne .L13549c
	cmp r12, r13
	je .L13549a
	mov rdi, qword ptr [rbx + 8*r13 + 32]
	mov esi, r15d
	call .L135424
	inc r13
	jmp .L135479
.L13549a:
	xor eax, eax
.L13549c:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_tree_node_by_type, . - find_tree_node_by_type
.endif

// Checks a clip is loaded and plays it on the ped's motion network.
.ifndef FROM_C_insert_clip_into_network
	.section .text.insert_clip_into_network,"ax",@progbits
	.globl insert_clip_into_network
	.type insert_clip_into_network,@function
insert_clip_into_network:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, rdi
	mov rdi, rsi
	mov rbx, rdx
	call get_ped_motion_network
	xor r14d, r14d
	test rax, rax
	je .L135500
	mov ecx, dword ptr [rbx]
	mov r12, rax
	xor r15d, r15d
	push 3
	pop rdx
	mov edi, NATIVE_SET_PED_MELEE_ACTION
	mov rsi, r13
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L135503
	mov eax, GAME_CODE_337BD50
	mov rdi, r12
	call rax
	mov r15, rax
	jmp .L135503
.L135500:
	xor r15d, r15d
.L135503:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L135529
	mov eax, dword ptr [rbx + 8]
	test eax, eax
	je .L13551d
	mov dword ptr [r15 + 1568], eax
.L13551d:
	or byte ptr [r15 + 2694], 64
	push 1
	pop r14
.L135529:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size insert_clip_into_network, . - insert_clip_into_network
.endif

// Reads a float motion parameter by its name hash.
.ifndef FROM_C_read_motion_parameter
	.section .text.read_motion_parameter,"ax",@progbits
	.globl read_motion_parameter
	.type read_motion_parameter,@function
read_motion_parameter:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdx
	call find_motion_parameter_pointer
	test rax, rax
	je .L13bce2
	vmovss xmm0, dword ptr [rax]
	vmovss dword ptr [rbx], xmm0
.L13bce2:
	xor ecx, ecx
	test rax, rax
	setne cl
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size read_motion_parameter, . - read_motion_parameter
.endif

// Finds the value slot of a parameter hash in a motion network.
.ifndef FROM_C_find_motion_parameter_pointer
	.section .text.find_motion_parameter_pointer,"ax",@progbits
	.globl find_motion_parameter_pointer
	.type find_motion_parameter_pointer,@function
find_motion_parameter_pointer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov dword ptr [rbp - 44], esi
	mov r15, rdi
	call is_valid_pointer
	test eax, eax
	je .L13be8e
	xor r13d, r13d
	cmp dword ptr [r15 + 40], 0
	je .L13bea3
.L13be8e:
	xor r14d, r14d
.L13be91:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L13bea3:
	mov r12, qword ptr [r15 + 32]
	mov eax, dword ptr [r15 + 28]
	cmp eax, 64
	push 64
	pop rbx
	cmovb ebx, eax
	lea r14, [r12 + 8]
.L13beb9:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L13beee
	cmp r13d, ebx
	jae .L13beee
	cmp dword ptr [r14 - 8], 0
	jne .L13beda
	mov eax, dword ptr [rbp - 44]
	cmp dword ptr [r14 - 4], eax
	je .L13bee7
.L13beda:
	inc r13d
	add r14, 16
	add r12, 16
	jmp .L13beb9
.L13bee7:
	test byte ptr [r14 + 6], 3
	jne .L13be91
.L13beee:
	mov r14, qword ptr [r15 + 16]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L13bf0c
	mov r15, qword ptr [r14 + 8]
	test r15, r15
	je .L13bf0c
	mov r13d, dword ptr [r14]
	jmp .L13bf12
.L13bf0c:
	xor r15d, r15d
	xor r13d, r13d
.L13bf12:
	mov edi, dword ptr [rbp - 44]
	call mix_hash_bits
	mov rdi, r15
	mov r12d, eax
	call is_valid_pointer
	xor r14d, r14d
	test eax, eax
	je .L13be91
	lea eax, [r13 - 4097]
	cmp eax, 4294963200
	jb .L13be91
	lea eax, [r13 - 1]
	xor r14d, r14d
	test r13d, eax
	jne .L13be91
	mov ecx, r12d
	and r12d, 127
	xor edx, edx
	shr ecx, 7
.L13bf5e:
	cmp edx, r13d
	je .L13be91
	mov edi, ecx
	xor r9d, r9d
	xor esi, esi
	and edi, eax
	imul r8, rdi, 1168
	add r8, r15
	mov r10, r8
.L13bf7d:
	cmp rsi, 1152
	je .L13bfad
	movzx r11d, byte ptr [r10]
	cmp r12d, r11d
	jne .L13bf99
	mov ebx, dword ptr [rbp - 44]
	cmp dword ptr [r8 + rsi + 16], ebx
	je .L13bfbc
.L13bf99:
	xor ebx, ebx
	neg r11b
	seto bl
	inc r10
	add rsi, 72
	or r9d, ebx
	jmp .L13bf7d
.L13bfad:
	test r9d, r9d
	jne .L13be91
	inc edx
	inc ecx
	jmp .L13bf5e
.L13bfbc:
	mov eax, edi
	imul rcx, rax, 1168
	add rcx, r15
	cmp dword ptr [rsi + rcx + 24], 0
	jne .L13be8e
	imul rax, rax, 1168
	xor r14d, r14d
	add r15, rax
	lea rax, [rsi + r15 + 28]
	cmp qword ptr [rax + 44], 0
	cmove r14, rax
	jmp .L13be91
	.size find_motion_parameter_pointer, . - find_motion_parameter_pointer
.endif

// Plays a clip on a ped's motion network through a native.
.ifndef FROM_C_play_clip_on_ped
	.section .text.play_clip_on_ped,"ax",@progbits
	.globl play_clip_on_ped
	.type play_clip_on_ped,@function
play_clip_on_ped:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 64
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_411360
	mov ebx, edx
	mov r14, rsi
	call rax
	mov rdi, rax
	mov r12, rax
	call is_valid_pointer
	xor r15d, r15d
	test eax, eax
	je .L15969a
	mov rdi, qword ptr [r12 + 1616]
	call is_valid_pointer
	test eax, eax
	je .L15969a
	vmovups xmm0, xmmword ptr [r14]
	lea rsi, [rbp - 96]
	mov eax, ebx
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rax
	and qword ptr [rsi + 24], 0
	push 4
	pop rdx
	lea rcx, [rbp - 64]
	mov edi, NATIVE_TASK_KNOCKED_OUT
	call call_native_guarded
	push 1
	pop r15
.L15969a:
	mov eax, r15d
	add rsp, 64
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size play_clip_on_ped, . - play_clip_on_ped
.endif

// Stops the animal attack animation and releases its dictionary.
.ifndef FROM_C_end_animal_attack
	.section .text.end_animal_attack,"ax",@progbits
	.globl end_animal_attack
	.type end_animal_attack,@function
end_animal_attack:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 80
	vmovups xmm1, xmmword ptr [rip + animal_attacker_ped]
	vxorps xmm0, xmm0, xmm0
	mov rbx, rsi
	lea r14, [rip + animal_attacker_ped]
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovaps xmmword ptr [rbp - 48], xmm1
	and qword ptr [rbp - 32], 0
	mov rdx, qword ptr [rdi]
	mov rcx, qword ptr [rdi + 8]
	and qword ptr [rsp], 0
	push 4
	pop rsi
	mov edi, NATIVE_CLEAR_PED_TASKS
	xor r8d, r8d
	xor r9d, r9d
	vzeroupper
	call call_native_with_arguments
	mov rdi, r14
	call get_entity_from_handle
	test rax, rax
	je .L163390
	lea rsi, [rbp - 48]
	push 3
	pop rdx
	lea rcx, [rbp - 80]
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	call call_native_guarded
.L163390:
	movsxd rax, dword ptr [rip + animal_attack_type]
	lea rcx, [rip + data_279cb0]
	mov edi, NATIVE_REMOVE_ANIM_DICT
	shl rax, 5
	mov esi, dword ptr [rax + rcx]
	call call_native_one_argument
	mov edx, dword ptr [rip + menu_frame_counter]
	sub edx, dword ptr [rip + animal_attack_started_at]
	lea rdi, [rip + aAnimalAttackEn]
	mov rsi, rbx
	xor eax, eax
	call write_log_line
	and dword ptr [rip + animal_attack_state], 0
	add rsp, 80
	pop rbx
	pop r14
	pop rbp
	ret
	.size end_animal_attack, . - end_animal_attack
.endif

// Plays an animation with default speed settings.
.ifndef FROM_C_play_animation_default
	.section .text.play_animation_default,"ax",@progbits
	.globl play_animation_default
	.type play_animation_default,@function
play_animation_default:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rip + int_240038]
	xor r8d, r8d
	jmp play_task_animation
	.size play_animation_default, . - play_animation_default
.endif

// Returns the current time of an entity's animation.
.ifndef FROM_C_get_animation_progress
	.section .text.get_animation_progress,"ax",@progbits
	.globl get_animation_progress
	.type get_animation_progress,@function
get_animation_progress:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	vmovups xmm0, xmmword ptr [rdi]
	lea rax, [rbp - 80]
	mov ecx, esi
	lea rbx, [rbp - 48]
	vmovaps xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], rcx
	mov ecx, edx
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rax + 24], rcx
	vmovups ymmword ptr [rbx], ymm0
	push 4
	pop rdx
	mov edi, NATIVE_GET_ENTITY_ANIM_CURRENT_TIME
	mov rsi, rax
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	vmovss xmm0, dword ptr [rbx]
	add rsp, 72
	pop rbx
	pop rbp
	ret
	.size get_animation_progress, . - get_animation_progress
.endif

// Fills the parameters and calls the play animation task.
.ifndef FROM_C_play_task_animation
	.section .text.play_task_animation,"ax",@progbits
	.globl play_task_animation
	.type play_task_animation,@function
play_task_animation:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	vmovss dword ptr [rbp - 44], xmm0
	vmovups xmm0, xmmword ptr [rdi]
	lea r14, [rbp - 112]
	mov r12d, edx
	mov r13d, esi
	lea rdi, [rip + animations_data_2ee928]
	lea rax, [rbp - 80]
	mov edx, 152
	xor esi, esi
	mov ebx, r8d
	vmovss dword ptr [rbp - 48], xmm1
	mov r15, rcx
	vmovaps xmmword ptr [r14], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [r14 + 16], rdi
	vmovups ymmword ptr [rax], ymm0
	vzeroupper
	call memset
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 48]
	movabs rax, -3246391296
	mov dword ptr [rip + animations_int_2ee930], r13d
	mov dword ptr [rip + animations_int_2ee934], r12d
	vmovss dword ptr [rip + animations_int_2ee93c], xmm0
	mov dword ptr [rip + animations_int_2ee940], 1065353216
	vmovss dword ptr [rip + animations_int_2ee948], xmm1
	mov qword ptr [rip + animations_long_2ee94c], rax
	mov eax, ebx
	mov dword ptr [rip + animations_int_2ee978], 1048576000
	mov qword ptr [rip + animations_long_2ee960], r15
	mov qword ptr [rip + animations_long_2ee968], rax
	push 3
	pop rdx
	mov edi, NATIVE_PLAY_ENTITY_SCRIPTED_ANIM
	mov rsi, r14
	lea rcx, [rbp - 80]
	call call_native_guarded
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size play_task_animation, . - play_task_animation
.endif

// Checks whether a ped is still playing the animation the menu started.
.ifndef FROM_C_is_playing_menu_animation
	.section .text.is_playing_menu_animation,"ax",@progbits
	.globl is_playing_menu_animation
	.type is_playing_menu_animation,@function
is_playing_menu_animation:
	mov ecx, dword ptr [rip + animation_request_state]
	cmp ecx, 2
	setge al
	cmp dword ptr [rip + data_2e2d44], 0
	sete dl
	and dl, al
	xor eax, eax
	cmp dl, 1
	jne .L16393e
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	mov eax, dword ptr [rip + animation_run_stage]
	mov rdx, qword ptr [rip + animated_ped_handles]
	xor r8d, r8d
	mov esi, eax
	sar esi, 31
	andn esi, esi, eax
	xor eax, eax
	shl rsi, 4
.L163898:
	cmp rsi, r8
	je .L163938
	mov r9, qword ptr [rdx + r8]
	cmp r9, qword ptr [rdi]
	jne .L1638b5
	mov r10, qword ptr [rdx + r8 + 8]
	cmp r10, qword ptr [rdi + 8]
	je .L1638bb
.L1638b5:
	add r8, 16
	jmp .L163898
.L1638bb:
	mov edx, dword ptr [rip + animation_primary_id]
	test r8, r8
	mov qword ptr [rbp - 48], r9
	mov qword ptr [rbp - 40], r10
	vxorps xmm0, xmm0, xmm0
	setne al
	test edx, edx
	setne sil
	test al, sil
	mov eax, dword ptr [rip + playing_animation_key]
	lea rsi, [rip + animation_secondary_id]
	cmovne eax, edx
	lea rdx, [rip + data_2e2d5c]
	mov qword ptr [rbp - 32], rax
	cmovne rdx, rsi
	mov eax, dword ptr [rdx]
	vmovups ymmword ptr [rbp - 80], ymm0
	mov qword ptr [rbp - 24], rax
	mov qword ptr [rbp - 16], 1
	cmp ecx, 3
	jne .L163918
	push 1
	pop rax
	jmp .L163938
.L163918:
	lea rsi, [rbp - 48]
	push 5
	pop rdx
	lea rbx, [rbp - 80]
	mov edi, NATIVE_IS_ENTITY_PLAYING_ANIM
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [rbx]
	and eax, 1
.L163938:
	add rsp, 72
	pop rbx
	pop rbp
.L16393e:
	vzeroupper
	ret
	.size is_playing_menu_animation, . - is_playing_menu_animation
.endif

// Unsure: drives the "bp" animation on a ped, with outfit and state checks.
.ifndef FROM_C_update_body_prop_animation
	.section .text.update_body_prop_animation,"ax",@progbits
	.globl update_body_prop_animation
	.type update_body_prop_animation,@function
update_body_prop_animation:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov ecx, dword ptr [rip + body_prop_request_id]
	mov eax, dword ptr [rip + animation_request_state]
	xor r15d, r15d
	test ecx, ecx
	je .L1644b6
	test eax, eax
	je .L1644b6
	cmp dword ptr [rip + playing_animation_key], ecx
	jne .L1644b6
	cmp dword ptr [rip + data_2e2d44], 0
	sete r15b
.L1644b6:
	cmp eax, 2
	mov ecx, r15d
	movsxd r14, dword ptr [rip + int_2eef50]
	setne al
	xor cl, 1
	or cl, al
	mov eax, dword ptr [rip + body_prop_started_at]
	test eax, eax
	setne dl
	or dl, cl
	jne .L1644e6
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + body_prop_started_at], eax
.L1644e6:
	test eax, eax
	je .L1644f4
	mov ebx, dword ptr [rip + menu_frame_counter]
	sub ebx, eax
	jmp .L1644f6
.L1644f4:
	xor ebx, ebx
.L1644f6:
	cmp dword ptr [rip + int_2eef78], 0
	mov r12b, 1
	mov r13b, 1
	je .L16450e
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L164558
.L16450e:
	test r15b, r15b
	je .L1645b4
	cmp dword ptr [rip + body_prop_started_at], 0
	je .L16459f
	cmp ebx, dword ptr [rip + animations_data_2eef68]
	jae .L1645b4
	cmp dword ptr [rip + int_2eef60], 0
	sete al
	cmp ebx, 16
	setae cl
	and cl, al
	cmp cl, 1
	jne .L164674
	lea rdi, [rbp - 64]
	call is_playing_menu_animation
	test eax, eax
	sete r12b
	jmp .L1645b4
.L164558:
	lea rdi, [rbp - 64]
	lea rsi, [rbp - 84]
	call get_player_position
	test eax, eax
	je .L16450e
	lea rsi, [rbp - 64]
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_RAGDOLL
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L16450e
	lea rdi, [rbp - 64]
	lea rsi, [rbp - 112]
	call get_ped_vehicle
	test rax, rax
	setne r13b
	jmp .L16450e
.L16459f:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + int_2eef54]
	cmp eax, 151
	setae r12b
.L1645b4:
	cmp dword ptr [rip + is_body_prop_active], 0
	setne al
	or al, r13b
	test al, 1
	jne .L164776
	test r12b, r12b
	mov r12b, 1
	jne .L1645f2
	cmp dword ptr [rip + body_prop_started_at], 0
	sete al
.L1645db:
	xor r12d, r12d
	test al, al
	jne .L164776
	cmp ebx, dword ptr [rip + long_2eef64]
	jb .L164776
.L1645f2:
	lea rdi, [rip + body_prop_ped]
	dec r14
	call get_entity_from_handle
	mov rcx, r14
	mov qword ptr [rbp - 72], r14
	test rax, rax
	je .L164661
	mov r14, rax
	imul rax, rcx, 40
	lea rcx, [rip + data_224e20]
	mov eax, dword ptr [rax + rcx + 16]
	cmp eax, 1
	je .L164697
	lea rdi, [rip + body_prop_ped]
	test eax, eax
	jne .L164711
	call start_copy_outfit_from_ped
	test eax, eax
	je .L16473a
	vmovaps xmm0, xmmword ptr [rip + body_prop_ped]
	vmovaps xmmword ptr [rip + block_2eef40], xmm0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + int_2eef70], eax
	jmp .L16471a
.L164661:
	mov dword ptr [rip + is_body_prop_active], 1
	xor ecx, ecx
	xor edx, edx
	jmp .L16474d
.L164674:
	cmp dword ptr [rip + is_body_prop_active], 0
	setne al
	or al, r13b
	test al, 1
	je .L16471f
	test r13b, r13b
	jne .L164784
	jmp .L164790
.L164697:
	vmovaps xmm0, xmmword ptr [rip + body_prop_ped]
	lea rsi, [rbp - 160]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 16], 1065353216
	vmovups xmmword ptr [rsi + 24], xmm0
	push 5
	pop rdx
	mov edi, NATIVE_START_ENTITY_FIRE
	call call_native_no_result_buffer
	mov rcx, qword ptr [rip + body_prop_slots]
	xor eax, eax
.L1646d1:
	cmp rax, 360
	je .L1646ee
	cmp qword ptr [rcx + rax], 0
	jne .L1646e8
	cmp qword ptr [rcx + rax + 8], 0
	je .L1646ee
.L1646e8:
	add rax, 24
	jmp .L1646d1
.L1646ee:
	mov rdx, qword ptr [rip + body_prop_ped]
	mov qword ptr [rcx + rax], rdx
	mov rdx, qword ptr [rip + animations_data_2eef38]
	mov qword ptr [rcx + rax + 8], rdx
	mov edx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rcx + rax + 16], edx
	jmp .L16471a
.L164711:
	call request_outfit_change_if_idle
	test eax, eax
	je .L164726
.L16471a:
	push 1
	pop rcx
	jmp .L16473c
.L16471f:
	xor eax, eax
	jmp .L1645db
.L164726:
	lea rdi, [rip + aOutfitUnavaila]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L16473a:
	xor ecx, ecx
.L16473c:
	mov dword ptr [rip + is_body_prop_active], 1
	mov edx, dword ptr [r14 + 156]
.L16474d:
	imul rax, qword ptr [rbp - 72], 40
	lea rsi, [rip + data_224e20]
	mov r8d, dword ptr [rip + body_prop_request_id]
	lea rdi, [rip + aBpSOnPedXDClip]
	mov r9d, ebx
	mov rsi, qword ptr [rax + rsi + 8]
	xor eax, eax
	call write_log_line
.L164776:
	or r13b, r12b
	test r13b, 1
	je .L164790
	test r15b, r15b
	je .L164789
.L164784:
	call stop_running_animations
.L164789:
	and dword ptr [rip + int_2eef50], 0
.L164790:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_body_prop_animation, . - update_body_prop_animation
.endif

// Unsure: removes the added rows from a ped and logs why.
.ifndef FROM_C_remove_body_prop_rows
	.section .text.remove_body_prop_rows,"ax",@progbits
	.globl remove_body_prop_rows
	.type remove_body_prop_rows,@function
remove_body_prop_rows:
	mov edx, dword ptr [rip + data_2eef14]
	test rdx, rdx
	je .L16489c
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	and qword ptr [rsp], 0
	mov rbx, rdi
	push 1
	pop rsi
	mov edi, NATIVE_UNREGISTER_INTERACTION_GROUP
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov esi, dword ptr [rip + body_prop_effect_handle]
	lea rdi, [rip + aBpRowsRemovedF]
	mov rdx, rbx
	xor eax, eax
	call write_log_line
	add rsp, 8
	pop rbx
	pop rbp
.L16489c:
	and qword ptr [rip + body_prop_effect_handle], 0
	ret
	.size remove_body_prop_rows, . - remove_body_prop_rows
.endif

// Frees the tracked partner entities and resets the list.
.ifndef FROM_C_release_scene_partners
	.section .text.release_scene_partners,"ax",@progbits
	.globl release_scene_partners
	.type release_scene_partners,@function
release_scene_partners:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	call has_releasable_scene_partners
	test eax, eax
	je .L165201
	push 1
	pop r15
	push 16
	pop r12
	push 3
	pop rbx
.L165158:
	movsxd rax, dword ptr [rip + animation_run_stage]
	cmp r15, rax
	jge .L1651d7
	mov rax, qword ptr [rip + animated_spooner_ped_mask]
	bt rax, r15
	jae .L165185
	mov rdi, qword ptr [rip + animated_ped_handles]
	add rdi, r12
	call get_entity_from_handle
	mov r14, rax
	jmp .L165188
.L165185:
	xor r14d, r14d
.L165188:
	mov rdi, r14
	call find_marked_ped_index
	test eax, eax
	js .L1651ab
	mov eax, eax
	mov rcx, qword ptr [rip + tracked_prop_list]
	imul rax, rax, 72
	mov byte ptr [rcx + rax + 8284], 1
	jmp .L1651ce
.L1651ab:
	test r14, r14
	je .L1651ce
	mov rsi, qword ptr [rip + animated_ped_handles]
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	mov edx, ebx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	add rsi, r12
	call call_native_int
.L1651ce:
	inc r15
	add r12, 16
	jmp .L165158
.L1651d7:
	and qword ptr [rip + animated_spooner_ped_mask], 1
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x91,0xe1,0x0d,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0xfb,0xe1,0x0d,0x00
.endif
	mov dword ptr [rip + animation_run_stage], 1
	vandps xmm0, xmm0, xmmword ptr [rip + block_2e2d68]
	vmovups xmmword ptr [rip + block_2e2d68], xmm0
.L165201:
	xor ebx, ebx
.L165203:
	cmp ebx, dword ptr [rip + tracked_prop_count]
	jge .L165218
	mov edi, ebx
	xor esi, esi
	call remove_prop_from_tracking
	inc ebx
	jmp .L165203
.L165218:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size release_scene_partners, . - release_scene_partners
.endif

// Checks there are partners and nothing is busy.
.ifndef FROM_C_has_releasable_scene_partners
	.section .text.has_releasable_scene_partners,"ax",@progbits
	.globl has_releasable_scene_partners
	.type has_releasable_scene_partners,@function
has_releasable_scene_partners:
	cmp dword ptr [rip + animation_run_stage], 2
	mov ecx, dword ptr [rip + paired_animation_index]
	setge al
	or ecx, dword ptr [rip + animation_request_kind]
	or ecx, dword ptr [rip + animation_primary_id]
	sete cl
	and cl, al
	movzx eax, cl
	ret
	.size has_releasable_scene_partners, . - has_releasable_scene_partners
.endif

// Loads or releases the auto dodge clip sets.
.ifndef FROM_C_request_dodge_clip_sets
	.section .text.request_dodge_clip_sets,"ax",@progbits
	.globl request_dodge_clip_sets
	.type request_dodge_clip_sets,@function
request_dodge_clip_sets:
	cmp edi, dword ptr [rip + animations_int_2f1b60]
	jne .L16a241
	ret
.L16a241:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, edi
	lea r14, [rip + animations_data_2f1b40]
	mov dword ptr [rip + animations_int_2f1b60], edi
	push 8
	pop r13
	push 1
	pop r12
	mov r15d, GAME_CODE_1FC1010
.L16a26c:
	cmp r13, 32
	je .L16a2a2
	test ebx, ebx
	je .L16a284
	lea rax, [rip + data_27b650]
	mov esi, dword ptr [r13 + rax]
	jmp .L16a286
.L16a284:
	xor esi, esi
.L16a286:
	mov rdi, r14
	push 7
	pop rdx
	mov ecx, r12d
	mov r8d, 65535
	call r15
	add r14, 16
	add r13, 12
	jmp .L16a26c
.L16a2a2:
	lea rdi, [rip + aAutoDodgeClipS]
	mov esi, ebx
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
	.size request_dodge_clip_sets, . - request_dodge_clip_sets
.endif

// Sets ped flags for auto dodge and restores them later.
.ifndef FROM_C_set_dodge_ped_flags
	.section .text.set_dodge_ped_flags,"ax",@progbits
	.globl set_dodge_ped_flags
	.type set_dodge_ped_flags,@function
set_dodge_ped_flags:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14d, esi
	mov rbx, rdi
	push 1
	pop r12
	mov eax, r12d
	test esi, esi
	jne .L16a2e2
	mov eax, dword ptr [rip + int_2f1abc]
.L16a2e2:
	movsxd r8, eax
	push 4
	pop rdx
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	mov ecx, 1033
	mov rsi, rbx
	xor r9d, r9d
	call call_native_int
	mov eax, r12d
	test r14d, r14d
	jne .L16a30b
	mov eax, dword ptr [rip + int_2f1ac0]
.L16a30b:
	movsxd rcx, eax
	push 3
	pop r15
	mov edi, NATIVE_SET_ENTITY_GHOSTED
	mov rsi, rbx
	mov edx, r15d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test r14d, r14d
	jne .L16a334
	mov r12d, dword ptr [rip + int_2f1ac4]
.L16a334:
	movsxd rcx, r12d
	mov edi, NATIVE_SET_SHOULD_PED_REACT_TO_EVENTS
	mov rsi, rbx
	mov edx, r15d
	xor r8d, r8d
	xor r9d, r9d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp call_native_int
	.size set_dodge_ped_flags, . - set_dodge_ped_flags
.endif

// Returns why an action cannot start, such as no control or in a vehicle.
.ifndef FROM_C_get_action_block_reason
	.section .text.get_action_block_reason,"ax",@progbits
	.globl get_action_block_reason
	.type get_action_block_reason,@function
get_action_block_reason:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	test dword ptr [rip + game_blocking_state_flags], 4294967293
	je .L16ac81
	lea rbx, [rip + aNoControl_0]
.L16ac6f:
	mov rax, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L16ac81:
	cmp dword ptr [rip + is_emote_targeting_active], 0
	lea rbx, [rip + aDanceFlipOrPro]
	jne .L16ac6f
	cmp dword ptr [rip + int_2ebbe8], 0
	jne .L16ac6f
	cmp dword ptr [rip + long_2f1bf8], 0
	jne .L16ac6f
	lea rsi, [rbp - 64]
	mov r14, rdi
	call get_ped_vehicle
	test rax, rax
	je .L16acbd
	lea rbx, [rip + data_2580d0]
	jmp .L16ac6f
.L16acbd:
	xor ebx, ebx
	lea r12, [rip + animations_data_2251b0]
	push 3
	pop r15
	xor ecx, ecx
.L16accc:
	lea r13, [rcx + 16]
	cmp r13, 128
	je .L16ac6f
	mov rdi, qword ptr [rcx + r12]
	mov rsi, r14
	mov edx, r15d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rcx, r13
	test al, 1
	je .L16accc
	mov rbx, qword ptr [r13 + r12 - 8]
	jmp .L16ac6f
	.size get_action_block_reason, . - get_action_block_reason
.endif

// Checks an animation dictionary and requests it periodically.
.ifndef FROM_C_ensure_anim_dictionary_loaded
	.section .text.ensure_anim_dictionary_loaded,"ax",@progbits
	.globl ensure_anim_dictionary_loaded
	.type ensure_anim_dictionary_loaded,@function
ensure_anim_dictionary_loaded:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, edi
	mov edi, NATIVE_HAS_ANIM_DICT_LOADED
	mov rsi, r14
	call call_native_one_argument
	test eax, eax
	je .L16b7a3
	push 1
	pop rbx
	jmp .L16b7be
.L16b7a3:
	xor ebx, ebx
	test dword ptr [rip + menu_frame_counter], 15
	jne .L16b7be
	mov edi, NATIVE_REQUEST_ANIM_DICT
	mov rsi, r14
	call call_native_one_argument
.L16b7be:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size ensure_anim_dictionary_loaded, . - ensure_anim_dictionary_loaded
.endif

// Removes the newest queued entries of one group, or stops the animation.
.ifndef FROM_C_remove_last_animation_group
	.section .text.remove_last_animation_group,"ax",@progbits
	.globl remove_last_animation_group
	.type remove_last_animation_group,@function
remove_last_animation_group:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	cmp dword ptr [rip + animation_request_state], 0
	mov eax, dword ptr [rip + parked_animation_count]
	sete cl
	test eax, eax
	setne dl
	test cl, dl
	je .L171818
	movsxd rbx, eax
	mov rax, qword ptr [rip + parked_animation_list]
	dec rbx
	mov rcx, rbx
	shl rcx, 6
	mov r15b, byte ptr [rax + rcx + 25]
	push 1
	pop r14
.L1717f2:
	test ebx, ebx
	js .L171827
	mov rax, qword ptr [rip + parked_animation_list]
	mov ecx, ebx
	shl rcx, 6
	cmp byte ptr [rax + rcx + 25], r15b
	jne .L171814
	mov edi, ebx
	mov esi, r14d
	call remove_parked_animation
.L171814:
	dec ebx
	jmp .L1717f2
.L171818:
	call stop_running_animations
	mov dword ptr [rip + has_parked_animations_changed], 1
.L171827:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_last_animation_group, . - remove_last_animation_group
.endif

// Checks whether a menu animation entry is the one now playing.
.ifndef FROM_C_is_animation_entry_active
	.section .text.is_animation_entry_active,"ax",@progbits
	.globl is_animation_entry_active
	.type is_animation_entry_active,@function
is_animation_entry_active:
	cmp dword ptr [rip + int_2ef03c], 0
	je .L1718f9
	mov eax, dword ptr [rip + paired_animation_index]
	mov ecx, edi
	and ecx, 4294965248
	cmp ecx, 2048
	jne .L171865
	add edi, 4294965249
	cmp eax, edi
	sete al
	jmp .L1718fb
.L171865:
	test eax, eax
	jne .L1718f9
	mov eax, dword ptr [rip + animation_request_kind]
	cmp eax, dword ptr [rip + animation_flag_choice]
	jne .L1718f9
	cmp edi, 4096
	jl .L17188c
	cmp dword ptr [rip + animation_list_category], 0
	je .L1718f9
.L17188c:
	movsxd rax, edi
	lea rcx, [rip + data_223360]
	lea rsi, [rip + selected_animation_state]
	lea r8, [rip + menu_page_key_cache_id]
	imul rax, rax, 24
	cmp edi, 4096
	mov edi, edi
	lea rdx, [rax + rcx - 384]
	lea rax, [rax + rcx - 380]
	mov ecx, dword ptr [rip + playing_animation_key]
	cmovl rsi, rdx
	lea rdx, [r8 + 4*rdi - 15848]
	cmovge rax, rdx
	cmp ecx, dword ptr [rsi]
	jne .L1718f9
	mov ecx, dword ptr [rax]
	mov al, 1
	cmp dword ptr [rip + data_2e2d5c], ecx
	je .L1718fb
	test ecx, ecx
	sete cl
	cmp dword ptr [rip + int_2e2dd4], 0
	setne al
	and al, cl
	jmp .L1718fb
.L1718f9:
	xor eax, eax
.L1718fb:
	movzx eax, al
	ret
	.size is_animation_entry_active, . - is_animation_entry_active
.endif

// Starts an animation using the current play settings.
.ifndef FROM_C_start_animation_with_options
	.section .text.start_animation_with_options,"ax",@progbits
	.globl start_animation_with_options
	.type start_animation_with_options,@function
start_animation_with_options:
	mov ecx, dword ptr [rip + animation_flag_choice]
	mov r8d, dword ptr [rip + animation_option_second]
	mov r9d, dword ptr [rip + int_2f2fa4]
	jmp request_animation_play
	.size start_animation_with_options, . - start_animation_with_options
.endif

// Picks the dictionary of an animation pair and queues it to play.
.ifndef FROM_C_play_paired_animation
	.section .text.play_paired_animation,"ax",@progbits
	.globl play_paired_animation
	.type play_paired_animation,@function
play_paired_animation:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	xor edi, edi
	xor esi, esi
	xor r14d, r14d
	call start_selected_animation
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	test rax, rax
	je .L171940
	mov r14, qword ptr [rax + 32]
.L171940:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L171956
	test byte ptr [r14 + 660], 4
	jne .L17196b
.L171956:
	movsxd rax, ebx
	lea rcx, [rip + data_224d80]
	shl rax, 4
	lea rax, [rax + rcx + 4]
	jmp .L17197c
.L17196b:
	movsxd rcx, ebx
	lea rax, [rip + data_224d80]
	shl rcx, 4
	add rax, rcx
.L17197c:
	mov r14d, dword ptr [rax]
	mov edi, NATIVE_DOES_ANIM_DICT_EXIST
	mov rsi, r14
	call call_native_one_argument
	test eax, eax
	je .L1719fb
	mov edi, NATIVE_REQUEST_ANIM_DICT
	mov rsi, r14
	call call_native_one_argument
	vmovss xmm0, dword ptr [rip + int_2404fc]
	mov dword ptr [rip + animation_primary_id], r14d
	mov dword ptr [rip + playing_animation_key], r14d
	and dword ptr [rip + animation_secondary_id], 0
	and dword ptr [rip + data_2e2d5c], 0
	lea rdi, [rip + aAnimPairDXPlay]
	mov esi, ebx
	mov rdx, r14
	mov eax, dword ptr [rip + animation_option_second]
	mov dword ptr [rip + animation_loop_option], eax
	lea eax, [rbx + 1]
	mov dword ptr [rip + paired_animation_index], eax
	xor eax, eax
	vmovaps xmmword ptr [rip + animation_request_state], xmm0
	mov ecx, dword ptr [rip + animation_flag_choice]
	pop rbx
	pop r14
	pop rbp
	jmp write_log_line
.L1719fb:
	lea rdi, [rip + aAnimationNotFo]
	call translate_text
	mov rdi, rax
	pop rbx
	pop r14
	pop rbp
	jmp show_refusal_message
	.size play_paired_animation, . - play_paired_animation
.endif

// Looks up a loaded animation dictionary object by hash.
.ifndef FROM_C_find_anim_dictionary
	.section .text.find_anim_dictionary,"ax",@progbits
	.globl find_anim_dictionary
	.type find_anim_dictionary,@function
find_anim_dictionary:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15d, dword ptr [GAME_EA3DF00]
	mov ebx, edi
	popcnt eax, r15d
	cmp eax, 1
	jne .L1725df
	mov r14, qword ptr [GAME_EA3DF08]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L1725df
	lea eax, [r15 - 1]
	mov ecx, ebx
.L1725bd:
	sub r15d, 1
	jb .L1725df
	and ecx, eax
	lea edx, [rcx + rcx]
	mov esi, dword ptr [r14 + 4*rdx]
	test esi, esi
	je .L1725df
	cmp esi, ebx
	je .L1725d8
	inc ecx
	jmp .L1725bd
.L1725d8:
	mov eax, edx
	mov ebx, dword ptr [r14 + 4*rax + 4]
.L1725df:
	mov r12d, dword ptr [GAME_EAB7A18]
	test r12d, r12d
	je .L1726d5
	mov r15, qword ptr [GAME_EAB7A10]
	mov r14, qword ptr [GAME_EAB7A00]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L1726d5
	mov rdi, r14
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	je .L1726d7
	mov eax, ebx
	xor edx, edx
	div r12d
	lea rdx, [r15 + 4*rdx]
	xor eax, eax
.L17262f:
	mov edx, dword ptr [rdx]
	cmp edx, -1
	je .L1726d7
	cmp eax, 4095
	ja .L1726d7
	imul esi, edx, 12
	lea rdx, [r14 + rsi]
	cmp dword ptr [r14 + rsi], ebx
	je .L17265a
	inc eax
	add rdx, 8
	jmp .L17262f
.L17265a:
	mov r15d, dword ptr [rdx + 4]
	mov r12, qword ptr [GAME_EAB79E0]
	mov r14d, r15d
	and r14d, 4194303
	cmp r14d, dword ptr [GAME_EAB79CC]
	setb al
	test r12, r12
	setne cl
	and cl, al
	cmp cl, 1
	jne .L1726d5
	mov rbx, qword ptr [GAME_EAB79C0]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1726d5
	mov eax, r14d
	and r15d, 7
	shr eax, 3
	movzx eax, byte ptr [r12 + rax]
	bt eax, r15d
	jae .L1726d5
	mov ecx, dword ptr [GAME_EAB79C8]
	mov eax, r14d
	imul rcx, rax
	mov rbx, qword ptr [rbx + rcx]
	mov rdi, rbx
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	cmovne rcx, rbx
	jmp .L1726d7
.L1726d5:
	xor ecx, ecx
.L1726d7:
	mov rax, rcx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_anim_dictionary, . - find_anim_dictionary
.endif

// Collects the clip hashes of an animation dictionary.
.ifndef FROM_C_list_dictionary_clips
	.section .text.list_dictionary_clips,"ax",@progbits
	.globl list_dictionary_clips
	.type list_dictionary_clips,@function
list_dictionary_clips:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rax, qword ptr [rdi + 72]
	mov r14d, dword ptr [rdi + 80]
	mov r12d, edx
	mov rbx, rsi
	mov rdi, rax
	mov qword ptr [rbp - 56], rax
	call is_valid_pointer
	test eax, eax
	sete al
	cmp r14d, 65537
	setae cl
	xor r15d, r15d
	or cl, al
	je .L172736
.L172724:
	mov eax, r15d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L172736:
	mov eax, r14d
	mov r14d, r12d
	xor r15d, r15d
	xor r13d, r13d
	mov qword ptr [rbp - 48], rax
.L172746:
	cmp r13, qword ptr [rbp - 48]
	je .L172724
	mov rax, qword ptr [rbp - 56]
	movsxd r15, r15d
	mov r12, qword ptr [rax + 8*r13]
.L172757:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L172783
	cmp r15, 4096
	jge .L172783
	cmp r15, r14
	jge .L172779
	mov eax, dword ptr [r12]
	mov dword ptr [rbx + 4*r15], eax
.L172779:
	mov r12, qword ptr [r12 + 16]
	inc r15
	jmp .L172757
.L172783:
	inc r13
	jmp .L172746
	.size list_dictionary_clips, . - list_dictionary_clips
.endif

// Logs a ped's animation state, events and task slots.
.ifndef FROM_C_log_animation_diagnostics
	.section .text.log_animation_diagnostics,"ax",@progbits
	.globl log_animation_diagnostics
	.type log_animation_diagnostics,@function
log_animation_diagnostics:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov qword ptr [rbp - 80], rdi
	mov rdi, rsi
	mov r14, rsi
	call get_entity_from_handle
	test rax, rax
	je .L172b62
	mov r13d, dword ptr [rax + 156]
	mov eax, GAME_CODE_4226D0
	mov edi, r13d
	call rax
	mov qword ptr [rbp - 144], rax
	mov eax, GAME_CODE_AC5720
	mov edi, r13d
	call rax
	mov rbx, rax
	mov eax, GAME_CODE_4788D0
	mov edi, r13d
	call rax
	mov qword ptr [rbp - 56], rax
	mov eax, GAME_CODE_411560
	mov edi, r13d
	call rax
	mov qword ptr [rbp - 64], rax
	mov eax, GAME_CODE_411360
	mov edi, r13d
	call rax
	mov qword ptr [rbp - 48], rax
	test rax, rax
	je .L17282d
	mov r15, qword ptr [rax + 1616]
	jmp .L172830
.L17282d:
	xor r15d, r15d
.L172830:
	mov rdi, r15
	mov qword ptr [rbp - 72], rbx
	call is_valid_pointer
	test eax, eax
	je .L1728a8
	mov qword ptr [rbp - 128], r14
	mov qword ptr [rbp - 136], r13
	push -1
	pop r14
	mov eax, dword ptr [r15 + 16]
	or qword ptr [rbp - 96], -1
	vpcmpeqd xmm0, xmm0, xmm0
	xor r13d, r13d
	mov ebx, 2047
	vmovdqa xmmword ptr [rbp - 112], xmm0
	mov qword ptr [rbp - 120], rax
.L17286d:
	cmp r13, 6
	je .L17289b
	mov r12, qword ptr [r15 + 8*r13 + 32]
	mov rdi, r12
	call is_valid_pointer
	mov ecx, r14d
	test eax, eax
	je .L172891
	mov ecx, dword ptr [r12 + 208]
	and ecx, ebx
.L172891:
	mov dword ptr [rbp + 4*r13 - 112], ecx
	inc r13
	jmp .L17286d
.L17289b:
	mov r13, qword ptr [rbp - 136]
	mov r14, qword ptr [rbp - 128]
	jmp .L1728bd
.L1728a8:
	or qword ptr [rbp - 96], -1
	vpcmpeqd xmm0, xmm0, xmm0
	vmovdqa xmmword ptr [rbp - 112], xmm0
	push -9
	pop rax
	mov qword ptr [rbp - 120], rax
.L1728bd:
	mov rax, qword ptr [rbp - 48]
	test rax, rax
	je .L1728cf
	mov rbx, qword ptr [rax + 1624]
	jmp .L1728d1
.L1728cf:
	xor ebx, ebx
.L1728d1:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1728e2
	mov eax, dword ptr [rbx + 80]
	jmp .L1728e5
.L1728e2:
	push -1
	pop rax
.L1728e5:
	vmovups xmm0, xmmword ptr [r14]
	lea rsi, [rbp - 208]
	lea rcx, [rbp - 176]
	mov qword ptr [rbp - 48], rax
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], 151
	and qword ptr [rsi + 24], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rcx], ymm0
	push 4
	pop rdx
	mov edi, NATIVE_GET_SCRIPT_TASK_STATUS
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [GAME_E94F410]
	mov edi, r13d
	shl rax, 7
	movzx r12d, byte ptr [rax + GAME_E94F310]
	mov eax, GAME_CODE_543510
	call rax
	mov r15, rax
	mov eax, GAME_CODE_6864E0
	mov edi, r13d
	call rax
	mov rbx, qword ptr [rbp - 72]
	mov r14, rax
	test rbx, rbx
	je .L17298a
	mov esi, dword ptr [rbx + 32]
	lea eax, [rsi - 1]
	and eax, 31
	mov edx, dword ptr [rbx + 4*rax + 40]
	push -1
	pop rcx
	cmp edx, esi
	jne .L1729c2
	mov eax, eax
	mov rbx, qword ptr [rbx + 8*rax + 168]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1729ca
	mov rbx, qword ptr [rbx]
	jmp .L1729cc
.L17298a:
	mov rax, qword ptr [GAME_B4F6398]
	and r13d, 131071
	lea rdi, [rip + aAnimSPoptypeDE]
	movzx edx, byte ptr [rax + r13]
	push -1
	pop r13
	mov rsi, qword ptr [rbp - 80]
	mov r8d, 4294967295
	mov ecx, r13d
	xor eax, eax
	call write_log_line
	jmp .L172a42
.L1729c2:
	mov r8d, 4294967295
	jmp .L172a11
.L1729ca:
	xor ebx, ebx
.L1729cc:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L172a08
	cmp qword ptr [rbx], GAME_A3EFEA0
	mov r8d, 4294967295
	push -1
	pop rcx
	jne .L172a11
	movzx r8d, byte ptr [rbx + 154]
	movzx eax, word ptr [rbx + 152]
	mov ecx, dword ptr [rbx + 140]
	shl r8d, 16
	or r8, rax
	jmp .L172a11
.L172a08:
	mov r8d, 4294967295
	push -1
	pop rcx
.L172a11:
	mov rax, qword ptr [GAME_B4F6398]
	and r13d, 131071
	lea rdi, [rip + aAnimSPoptypeDE]
	movzx edx, byte ptr [rax + r13]
	mov rsi, qword ptr [rbp - 80]
	xor eax, eax
	call write_log_line
	mov rbx, qword ptr [rbp - 72]
	mov r13d, dword ptr [rbx + 424]
.L172a42:
	test r15, r15
	je .L172a54
	movzx ecx, byte ptr [r15 + 320]
	and ecx, 1
	jmp .L172a57
.L172a54:
	push -1
	pop rcx
.L172a57:
	movzx r8d, word ptr [GAME_B2FBE38]
	test r14, r14
	je .L172a6f
	mov r10d, dword ptr [r14 + 16]
	mov r9d, dword ptr [r14 + 20]
	jmp .L172a75
.L172a6f:
	xor r9d, r9d
	xor r10d, r10d
.L172a75:
	sub rsp, 8
	mov rsi, qword ptr [rbp - 80]
	xor r14d, r14d
	xor eax, eax
	lea rdi, [rip + aAnimSEventsDMa]
	mov edx, r13d
	push r10
	call write_log_line
	pop rax
	pop rcx
	mov rax, qword ptr [rbp - 144]
	test rax, rax
	je .L172aa5
	mov r14, qword ptr [rax + 16]
.L172aa5:
	mov rdx, qword ptr [rbp - 56]
	push -1
	pop r9
	mov ecx, r9d
	test rbx, rbx
	je .L172abb
	mov ecx, dword ptr [rbx + 764]
.L172abb:
	mov eax, 257
	test rdx, rdx
	je .L172ad6
	mov r8d, dword ptr [rdx + 296]
	movzx r9d, byte ptr [rdx + 300]
	jmp .L172ad9
.L172ad6:
	xor r8d, r8d
.L172ad9:
	bextr eax, r12d, eax
	mov rdx, r14
	mov qword ptr [rbp - 56], rax
	mov eax, dword ptr [rbp - 176]
	mov qword ptr [rbp - 72], rax
	mov rax, qword ptr [rbp - 64]
	test rax, rax
	je .L172b0e
	movzx r11d, byte ptr [rax + 16]
	mov rax, qword ptr [rax + 2216]
	and r11d, 32
	mov qword ptr [rbp - 64], rax
	jmp .L172b19
.L172b0e:
	xor r11d, r11d
	mov qword ptr [rbp - 64], 0
.L172b19:
	mov r12d, dword ptr [rbp - 112]
	mov r13d, dword ptr [rbp - 108]
	mov r10d, dword ptr [rbp - 104]
	mov ebx, dword ptr [rbp - 100]
	mov r14d, dword ptr [rbp - 96]
	mov r15d, dword ptr [rbp - 92]
	mov rsi, qword ptr [rbp - 80]
	lea rdi, [rip + aAnimSC9XQueued]
	xor eax, eax
	push qword ptr [rbp - 56]
	push qword ptr [rbp - 48]
	push r15
	push r14
	push rbx
	push r10
	push r13
	push r12
	push qword ptr [rbp - 120]
	push qword ptr [rbp - 64]
	push r11
	push qword ptr [rbp - 72]
	call write_log_line
	add rsp, 96
.L172b62:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size log_animation_diagnostics, . - log_animation_diagnostics
.endif

// Stops the animation on a listed ped and unfreezes it once.
.ifndef FROM_C_stop_spooner_ped_animation
	.section .text.stop_spooner_ped_animation,"ax",@progbits
	.globl stop_spooner_ped_animation
	.type stop_spooner_ped_animation,@function
stop_spooner_ped_animation:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	movsxd r15, edi
	mov ebx, edi
	mov rdi, qword ptr [rip + animated_ped_handles]
	mov r12d, esi
	shl r15, 4
	add rdi, r15
	call get_entity_from_handle
	mov r13, rax
	test rax, rax
	je .L172bbe
	mov edi, dword ptr [r13 + 156]
	mov eax, GAME_CODE_AC5720
	call rax
	mov r14, rax
	jmp .L172bc1
.L172bbe:
	xor r14d, r14d
.L172bc1:
	mov rax, qword ptr [rip + animated_ped_handles]
	vmovaps ymm0, ymmword ptr [rip + block_244a20]
	mov rcx, qword ptr [rax + r15]
	mov qword ptr [rbp - 160], rcx
	mov rax, qword ptr [rax + r15 + 8]
	and qword ptr [rbp - 112], 0
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 152], rax
	vmovups ymmword ptr [rbp - 144], ymm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 48], 1
	vmovups ymmword ptr [rbp - 96], ymm0
	test r13, r13
	je .L172ccc
	mov rdi, r13
	vzeroupper
	call is_ped_safe_to_use
	test eax, eax
	je .L172ccc
	test r12d, r12d
	je .L172c52
	add r15, qword ptr [rip + animated_ped_handles]
	lea r12, [rbp - 192]
	mov rsi, r12
	mov rdi, r15
	call get_ped_vehicle
	mov rax, qword ptr [r12 + 8]
	or rax, qword ptr [r12]
	je .L172c67
.L172c52:
	lea rsi, [rbp - 160]
	push 7
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_CLEAR_PED_TASKS_ADVANCED
	jmp .L172c83
.L172c67:
	lea rsi, [rbp - 160]
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rsi + 32], xmm0
	push 4
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_CLEAR_PED_TASKS_IMMEDIATELY
.L172c83:
	call call_native_guarded
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L172ccc
	test byte ptr [r14 + 16], 16
	jne .L172ccc
	mov rax, qword ptr [rip + animated_spooner_ped_mask]
	bt rax, rbx
	jb .L172ccc
	push 1
	pop rax
	shlx rbx, rax, rbx
	lea rsi, [rbp - 64]
	push 3
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	call call_native_guarded
	or qword ptr [rip + animated_spooner_ped_mask], rbx
.L172ccc:
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size stop_spooner_ped_animation, . - stop_spooner_ped_animation
.endif

// Unpacks an animation table entry and checks its dictionary and clip.
.ifndef FROM_C_load_packed_animation_entry
	.section .text.load_packed_animation_entry,"ax",@progbits
	.globl load_packed_animation_entry
	.type load_packed_animation_entry,@function
load_packed_animation_entry:
	movsxd rax, dword ptr [rip + int_2e2da8]
	cmp rax, 3
	jg .L172d61
	mov rcx, qword ptr [rip + long_2e2db8]
	movzx eax, word ptr [rcx + 2*rax]
	mov rcx, rax
	and rcx, 63
	je .L172d61
	push rbp
	mov rbp, rsp
	shr eax, 6
	lea rdx, [rip + animations_data_27c870]
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_24014c]
	mov esi, dword ptr [rdx + 8*rcx - 8]
	mov ecx, dword ptr [rdx + 8*rcx - 4]
	mov dword ptr [rip + data_2e2d5c], esi
	mov dword ptr [rip + animation_secondary_id], ecx
	lea rsi, [rip + data_2e2d5c]
	vmovss dword ptr [rip + int_2e2dac], xmm0
	mov edi, dword ptr [rip + playing_animation_key]
	call check_animation_clip
	test eax, eax
	pop rbp
	je .L172d61
	mov edi, dword ptr [rip + playing_animation_key]
	lea rsi, [rip + animation_secondary_id]
	.byte 0xe9,0x03,0x00,0x00,0x00
.L172d61:
	xor eax, eax
	ret
	.size load_packed_animation_entry, . - load_packed_animation_entry
.endif

// Waits for a dictionary and verifies the wanted clip is in it.
.ifndef FROM_C_check_animation_clip
	.section .text.check_animation_clip,"ax",@progbits
	.globl check_animation_clip
	.type check_animation_clip,@function
check_animation_clip:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov qword ptr [rbp - 48], rsi
	mov ebx, edi
	call find_anim_dictionary
	mov r12, rax
	test rax, rax
	je .L172d9c
	lea rsi, [rip + animations_int_2f37a4]
	push 1
	pop rdx
	mov rdi, r12
	call list_dictionary_clips
	mov r13d, eax
	jmp .L172da0
.L172d9c:
	push -1
	pop r13
.L172da0:
	push 1
	pop r15
	mov edx, dword ptr [rip + data_2e2d48]
	mov r14d, ebx
	lea rdi, [rip + aAnimDictXLoade]
	mov rcx, r12
	mov r8d, r13d
	xor eax, eax
	mov rsi, r14
	call write_log_line
	mov rax, qword ptr [rbp - 48]
	mov ebx, dword ptr [rax]
	test r12, r12
	je .L172e13
	test ebx, ebx
	jne .L172dfd
	mov rdi, r12
	mov esi, 1155669136
	mov ebx, 1155669136
	call dictionary_has_clip
	xor ecx, ecx
	test r13d, r13d
	jle .L172df2
	mov ecx, dword ptr [rip + animations_int_2f37a4]
.L172df2:
	test eax, eax
	cmove ebx, ecx
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [rcx], ebx
.L172dfd:
	mov rdi, r12
	mov esi, ebx
	call dictionary_has_clip
	test eax, eax
	jne .L172e2d
	mov rax, qword ptr [rbp - 48]
	mov esi, dword ptr [rax]
	jmp .L172e19
.L172e13:
	test ebx, ebx
	jne .L172e2d
	xor esi, esi
.L172e19:
	lea rdi, [rip + aAnimClipXNotIn]
	mov rdx, r14
	xor eax, eax
	xor r15d, r15d
	call write_log_line
.L172e2d:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size check_animation_clip, . - check_animation_clip
.endif

// Gathers the peds an animation should play on, by target kind and radius.
.ifndef FROM_C_choose_animation_targets
	.section .text.choose_animation_targets,"ax",@progbits
	.globl choose_animation_targets
	.type choose_animation_targets,@function
choose_animation_targets:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1208
	mov r15d, ecx
	mov r14, rsi
	mov r13, rdi
	lea eax, [r15 - 8]
	cmp eax, -8
	ja .L172e7c
	mov rax, qword ptr [r14]
	mov qword ptr [r13], rax
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [r13 + 8], rax
	push 1
	pop rbx
	jmp .L173455
.L172e7c:
	mov qword ptr [rbp - 56], r13
	cmp r15d, 7
	jne .L172f43
	xor ebx, ebx
	cmp dword ptr [rip + is_apply_to_all_peds], 0
	je .L172eb4
	mov rdi, r14
	call get_entity_from_handle
	test rax, rax
	je .L172eb4
	mov rax, qword ptr [r14]
	mov qword ptr [r13], rax
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [r13 + 8], rax
	push 1
	pop rbx
.L172eb4:
	lea r15, [rbp - 1248]
	xor esi, esi
	mov qword ptr [rbp - 64], r14
	xor r13d, r13d
	mov rdi, r15
	call get_nearby_ped_handles
	movsxd r14, eax
.L172ecf:
	cmp r13, r14
	jge .L172f2e
	cmp ebx, 64
	jge .L172f2e
	mov rdi, r15
	mov r12, rbx
	call get_entity_from_handle
	test rax, rax
	je .L172f22
	mov rdi, rax
	mov rbx, rax
	call is_ped_safe_to_use
	test eax, eax
	je .L172f22
	mov rdi, qword ptr [rbp - 64]
	call get_entity_from_handle
	cmp rbx, rax
	je .L172f22
	vmovaps xmm0, xmmword ptr [r15]
	mov rcx, qword ptr [rbp - 56]
	mov rbx, r12
	movsxd rax, ebx
	inc ebx
	shl rax, 4
	vmovups xmmword ptr [rcx + rax], xmm0
	jmp .L172f25
.L172f22:
	mov rbx, r12
.L172f25:
	inc r13
	add r15, 16
	jmp .L172ecf
.L172f2e:
	lea rdi, [rip + aAnimTargetsIns]
	mov esi, ebx
	xor eax, eax
	call write_log_line
	jmp .L173455
.L172f43:
	cmp r15d, 5
	jb .L172ff1
	xor ebx, ebx
	cmp r15d, 6
	mov r13, r15
	setne bl
	xor r15d, r15d
	neg ebx
.L172f5e:
	cmp r15d, 63
	jg .L172fd6
	mov edi, dword ptr [rip + animation_target_selection]
	add edi, -1
	setb al
	test al, 1
	cmove edi, ebx
	test ebx, ebx
	cmovns edi, ebx
	call get_bodyguard_handle
	test rax, rax
	je .L172fd6
	cmp r13d, 5
	mov rdi, rax
	mov r12, rax
	sete r14b
	call get_entity_from_handle
	test ebx, ebx
	setns cl
	test r14b, cl
	jne .L172fd6
	test rax, rax
	je .L172fd2
	mov rdi, rax
	call is_ped_safe_to_use
	test eax, eax
	je .L172fd2
	mov rax, qword ptr [r12]
	mov rdx, qword ptr [rbp - 56]
	movsxd rcx, r15d
	inc r15d
	shl rcx, 4
	mov qword ptr [rdx + rcx], rax
	mov rax, qword ptr [r12 + 8]
	mov qword ptr [rdx + rcx + 8], rax
.L172fd2:
	inc ebx
	jmp .L172f5e
.L172fd6:
	lea rdi, [rip + aAnimTargetsKin]
	mov esi, r13d
	mov rbx, r15
.L172fe3:
	mov edx, ebx
	xor eax, eax
	call write_log_line
	jmp .L173455
.L172ff1:
	cmp r15d, 3
	jne .L17308f
	cmp dword ptr [rip + animation_target_limit], 0
	jle .L17308f
	mov eax, dword ptr [rip + animation_target_limit]
	cmp eax, 50
	jg .L17308f
	mov edi, dword ptr [rip + animation_target_limit]
	dec edi
	call get_bodyguard_slot
	mov rdi, rax
	mov r15, rax
	call get_entity_from_handle
	mov edi, GAME_B4F6398
	mov r12, rax
	call read_game_global_pointer
	xor r14d, r14d
	test r12, r12
	je .L17307a
	mov rdi, r12
	mov rbx, rax
	call is_ped_safe_to_use
	test eax, eax
	je .L17307a
	test rbx, rbx
	je .L173067
	mov eax, dword ptr [r12 + 156]
	and eax, 131071
	cmp byte ptr [rbx + rax], 4
	ja .L17307a
.L173067:
	mov rax, qword ptr [r15]
	mov qword ptr [r13], rax
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [r13 + 8], rax
	push 1
	pop r14
.L17307a:
	mov esi, dword ptr [rip + animation_target_limit]
	lea rdi, [rip + aAnimTargetsGua]
	mov rbx, r14
	jmp .L172fe3
.L17308f:
	lea rbx, [rbp - 224]
	mov qword ptr [rbp - 136], rdx
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	vmovups ymmword ptr [rbx], ymm0
	vzeroupper
	call call_native_guarded
	mov rdi, r14
	call get_entity_from_handle
	mov rdi, rbx
	mov qword ptr [rbp - 64], rax
	call get_entity_from_handle
	mov edi, GAME_B4F6398
	mov qword ptr [rbp - 160], rax
	call read_game_global_pointer
	mov edi, GAME_E0ECE80
	mov rbx, rax
	call read_game_global_pointer
	cmp dword ptr [rip + int_2cb3b4], 0
	jle .L1730fe
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + int_2cb3b4]
	jmp .L173106
.L1730fe:
	vmovss xmm0, dword ptr [rip + int_23fc14]
.L173106:
	vmovss dword ptr [rbp - 48], xmm0
	cmp r15d, 3
	jb .L17311b
	vmovss xmm0, dword ptr [rip + int_2406f8]
	jmp .L173124
.L17311b:
	vmovss xmm0, dword ptr [rbp - 48]
	vmulss xmm0, xmm0, xmm0
.L173124:
	xor r12d, r12d
	mov r14d, 0
	vmovss dword ptr [rbp - 44], xmm0
	mov qword ptr [rbp - 152], rbx
	test rax, rax
	je .L17314e
	mov eax, dword ptr [rax + 12]
	mov r14d, 4096
	cmp eax, r14d
	cmovb r14d, eax
.L17314e:
	xor ebx, ebx
	mov qword ptr [rbp - 120], 0
	mov qword ptr [rbp - 112], 0
	mov qword ptr [rbp - 104], 0
.L173168:
	cmp r12d, r14d
	je .L173408
	cmp r15d, 2
	je .L173180
	cmp ebx, 64
	jge .L173408
.L173180:
	mov edi, r12d
	call get_ped_by_pool_index
	mov r13, rax
	test rax, rax
	je .L173196
	mov rax, qword ptr [r13 + 32]
	jmp .L173198
.L173196:
	xor eax, eax
.L173198:
	test rax, rax
	je .L173400
	cmp r13, qword ptr [rbp - 64]
	je .L173400
	cmp r13, qword ptr [rbp - 160]
	je .L173400
	cmp byte ptr [r13 + 48], 3
	jne .L173400
	cmp dword ptr [rax + 612], 4138141302
	jne .L173400
	mov rcx, qword ptr [rbp - 152]
	test rcx, rcx
	je .L1731f5
	mov eax, dword ptr [r13 + 156]
	and eax, 131071
	cmp byte ptr [rcx + rax], 4
	ja .L173400
.L1731f5:
	mov rdi, r13
	call is_ped_safe_to_use
	test eax, eax
	je .L173400
	mov edi, dword ptr [r13 + 156]
	mov eax, GAME_CODE_73A3C0
	mov qword ptr [rbp - 144], rbx
	call rax
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	je .L173264
	xor eax, eax
.L17322d:
	cmp rax, 3
	je .L173254
	lea rdx, [rip + data_27c9f0]
	movzx edx, byte ptr [rax + rdx]
	inc rax
	mov esi, edx
	shr esi, 5
	mov esi, dword ptr [rbx + 4*rsi + 5576]
	bt esi, edx
	jb .L17322d
	jmp .L173264
.L173254:
	mov al, byte ptr [rbx + 5576]
	and al, -128
	cmp al, 1
	push 2
	pop rcx
	sbb ecx, 0
.L173264:
	mov rdx, r15
	mov rbx, qword ptr [rbp - 144]
	cmp edx, 4
	sete al
	cmp edx, 3
	sete sil
	cmp ecx, 2
	setne dil
	cmp ecx, 1
	setne dl
	test sil, dil
	jne .L173400
	and al, dl
	jne .L173400
	cmp r15d, 2
	ja .L1732b7
	test ecx, ecx
	jne .L173400
	mov rdi, r13
	call is_entity_type_state_three
	test eax, eax
	jne .L173400
.L1732b7:
	mov rdi, r13
	lea rsi, [rbp - 128]
	call get_entity_coords_2d
	mov rax, qword ptr [rbp - 136]
	vmovss xmm1, dword ptr [rbp - 124]
	vmovss xmm0, dword ptr [rbp - 128]
	vmovss xmm2, dword ptr [r13 + 120]
	vsubss xmm1, xmm1, dword ptr [rax + 4]
	vsubss xmm0, xmm0, dword ptr [rax]
	vsubss xmm2, xmm2, dword ptr [rax + 8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	cmp r15d, 2
	ja .L173307
	vucomiss xmm1, dword ptr [rbp - 44]
	ja .L173400
.L173307:
	vxorps xmm0, xmm0, xmm0
	mov rdi, r13
	lea rsi, [rbp - 96]
	vmovss dword ptr [rbp - 68], xmm1
	vmovaps xmmword ptr [rbp - 96], xmm0
	call get_entity_script_handle
	cmp r15d, 2
	je .L173334
	cmp dword ptr [rip + paired_animation_index], 0
	jne .L173334
	xor eax, eax
	jmp .L173362
.L173334:
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 192]
	call get_ped_vehicle
	mov rax, qword ptr [rbp - 184]
	or rax, qword ptr [rbp - 192]
	jne .L173400
	cmp dword ptr [rip + paired_animation_index], 0
	setne al
.L173362:
	vmovss xmm1, dword ptr [rbp - 68]
	cmp r15d, 1
	je .L173383
	test al, al
	jne .L173383
	cmp ebx, 64
	jge .L1733a9
	mov rsi, qword ptr [rbp - 56]
	lea ecx, [rbx + 1]
	mov eax, ebx
	mov ebx, ecx
	jmp .L1733e4
.L173383:
	vmovss xmm0, dword ptr [rbp - 44]
	vucomiss xmm0, xmm1
	jbe .L173400
	mov rax, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 88]
	vmovss dword ptr [rbp - 44], xmm1
	mov qword ptr [rbp - 120], r13
	mov qword ptr [rbp - 104], rax
	mov qword ptr [rbp - 112], rcx
	jmp .L173400
.L1733a9:
	xor eax, eax
	push 1
	pop rcx
	mov rsi, qword ptr [rbp - 56]
.L1733b2:
	mov edx, eax
	cmp rcx, 64
	je .L1733d9
	vmovss xmm0, dword ptr [rbp + 4*rcx - 1248]
	vucomiss xmm0, dword ptr [rbp + 4*rdx - 1248]
	mov edx, ecx
	ja .L1733d2
	mov edx, eax
.L1733d2:
	inc rcx
	mov eax, edx
	jmp .L1733b2
.L1733d9:
	vucomiss xmm1, dword ptr [rbp + 4*rdx - 1248]
	jae .L173400
.L1733e4:
	vmovaps xmm0, xmmword ptr [rbp - 96]
	cdqe
	mov rcx, rax
	shl rcx, 4
	vmovups xmmword ptr [rsi + rcx], xmm0
	vmovss dword ptr [rbp + 4*rax - 1248], xmm1
.L173400:
	inc r12d
	jmp .L173168
.L173408:
	cmp r15d, 1
	sete al
	cmp dword ptr [rip + paired_animation_index], 0
	setne cl
	or cl, al
	cmp cl, 1
	jne .L17343d
	cmp qword ptr [rbp - 120], 0
	je .L17343d
	mov r14, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 112]
	mov qword ptr [r14], rax
	mov qword ptr [r14 + 8], rcx
	push 1
	pop rbx
.L17343d:
	vcvttss2si edx, dword ptr [rbp - 48]
	lea rdi, [rip + aAnimTargetsKin_0]
	mov esi, r15d
	mov ecx, ebx
	xor eax, eax
	call write_log_line
.L173455:
	mov eax, ebx
	add rsp, 1208
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size choose_animation_targets, . - choose_animation_targets
.endif

// Checks whether a dictionary contains a clip hash.
.ifndef FROM_C_dictionary_has_clip
	.section .text.dictionary_has_clip,"ax",@progbits
	.globl dictionary_has_clip
	.type dictionary_has_clip,@function
dictionary_has_clip:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, qword ptr [rip + long_2f37a8]
	mov ebx, esi
	mov edx, 512
	mov r15d, 512
	mov rsi, r14
	call list_dictionary_clips
	cmp eax, r15d
	cmovl r15d, eax
	xor edx, edx
	mov eax, r15d
	sar eax, 31
	andn eax, eax, r15d
.L1734a3:
	mov rcx, rdx
	cmp rax, rdx
	je .L1734b5
	lea rdx, [rcx + 1]
	cmp dword ptr [r14 + 4*rcx], ebx
	jne .L1734a3
.L1734b5:
	movsxd rdx, r15d
	xor eax, eax
	cmp rcx, rdx
	setl al
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size dictionary_has_clip, . - dictionary_has_clip
.endif

// Releases a held ped state and clears its flags.
.ifndef FROM_C_end_scripted_ped_pose
	.section .text.end_scripted_ped_pose,"ax",@progbits
	.globl end_scripted_ped_pose
	.type end_scripted_ped_pose,@function
end_scripted_ped_pose:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14d, esi
	mov rbx, rdi
	call get_entity_from_handle
	test rax, rax
	je .L185bdf
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_4788D0
	call rax
	mov r15, rax
	jmp .L185be2
.L185bdf:
	xor r15d, r15d
.L185be2:
	mov rdi, r15
	call is_valid_pointer
	cmp dword ptr [rip + int_2f1c00], 0
	mov r12d, eax
	je .L185c00
	mov rdi, rbx
	xor esi, esi
	call set_ped_state_flag_hash
.L185c00:
	test r14d, r14d
	je .L185c20
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	call call_ped_flag_native
	mov rdi, rbx
	mov esi, 2423432979
	call call_ped_hash_native
	jmp .L185c2a
.L185c20:
	test r12d, r12d
	je .L185c2a
	and byte ptr [r15 + 31], -9
.L185c2a:
	and dword ptr [rip + int_2f1c00], 0
	and dword ptr [rip + long_2f1bf8], 0
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size end_scripted_ped_pose, . - end_scripted_ped_pose
.endif

// Adds or removes a hashed flag on the ped's component.
.ifndef FROM_C_set_ped_state_flag_hash
	.section .text.set_ped_state_flag_hash,"ax",@progbits
	.globl set_ped_state_flag_hash
	.type set_ped_state_flag_hash,@function
set_ped_state_flag_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, esi
	call get_entity_from_handle
	test rax, rax
	je .L185c69
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_4145D0
	call rax
	mov r14, rax
	jmp .L185c6c
.L185c69:
	xor r14d, r14d
.L185c6c:
	mov rdi, r14
	mov byte ptr [rbp - 25], 1
	call is_valid_pointer
	test eax, eax
	je .L185ccb
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	movabs r15, 7951171311
	call rax
	add r14, 64
	test ebx, ebx
	je .L185cb2
	lea rdx, [rbp - 25]
	mov eax, GAME_CODE_9E59D0
	mov rdi, r14
	mov rsi, r15
	mov ecx, 250
	call rax
	jmp .L185cbf
.L185cb2:
	mov eax, GAME_CODE_22CEC70
	mov rdi, r14
	mov rsi, r15
	call rax
.L185cbf:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
.L185ccb:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_ped_state_flag_hash, . - set_ped_state_flag_hash
.endif

// Restores the ped's collision, freeze and animation and clears the state.
.ifndef FROM_C_end_scenario_on_ped
	.section .text.end_scenario_on_ped,"ax",@progbits
	.globl end_scenario_on_ped
	.type end_scenario_on_ped,@function
end_scenario_on_ped:
	cmp dword ptr [rip + is_dive_move_active], 0
	je .L18dad4
	vmovups xmm0, xmmword ptr [rip + scenario_ped]
	vmovaps xmmword ptr [rip + scenario_restore_ped], xmm0
.L18dad4:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea rdi, [rip + scenario_ped]
	call get_entity_from_handle
	test rax, rax
	je .L18db0d
	lea rbx, [rip + scenario_ped]
	push 1
	pop r14
	mov rdi, rbx
	mov esi, r14d
	call set_ped_collision_state
	mov rdi, rbx
	mov esi, r14d
	call set_ped_scenario_freeze
.L18db0d:
	lea rdi, [rip + scenario_ped]
	xor esi, esi
	call update_idle_scenario_animation
	and dword ptr [rip + is_scenario_on_ped_active], 0
	pop rbx
	pop r14
	pop rbp
	ret
	.size end_scenario_on_ped, . - end_scenario_on_ped
.endif

// Sets collision on a ped entity.
.ifndef FROM_C_set_ped_collision_state
	.section .text.set_ped_collision_state,"ax",@progbits
	.globl set_ped_collision_state
	.type set_ped_collision_state,@function
set_ped_collision_state:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, esi
	mov rbx, rdi
	call get_entity_from_handle
	test rax, rax
	je .L18db6d
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_4113B0
	call rax
	test rax, rax
	je .L18db6d
	mov ecx, r14d
	push 3
	pop rdx
	mov edi, NATIVE_SET_PED_GRAVITY
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	pop rbx
	pop r14
	pop rbp
	jmp call_native_int
.L18db6d:
	pop rbx
	pop r14
	pop rbp
	ret
	.size set_ped_collision_state, . - set_ped_collision_state
.endif

// Freezes or unfreezes a ped unless a setting forbids it.
.ifndef FROM_C_set_ped_scenario_freeze
	.section .text.set_ped_scenario_freeze,"ax",@progbits
	.globl set_ped_scenario_freeze
	.type set_ped_scenario_freeze,@function
set_ped_scenario_freeze:
	mov rax, rdi
	xor ecx, ecx
	test esi, esi
	je .L18db85
	cmp dword ptr [rip + is_special_ped_state_active], 0
	sete cl
.L18db85:
	push 3
	pop rdx
	mov edi, NATIVE_SET_PED_CAN_RAGDOLL
	mov rsi, rax
	xor r8d, r8d
	xor r9d, r9d
	jmp call_native_int
	.size set_ped_scenario_freeze, . - set_ped_scenario_freeze
.endif

// Loads, plays or removes a specific animation on a ped.
.ifndef FROM_C_update_idle_scenario_animation
	.section .text.update_idle_scenario_animation,"ax",@progbits
	.globl update_idle_scenario_animation
	.type update_idle_scenario_animation,@function
update_idle_scenario_animation:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov eax, dword ptr [rip + idle_scenario_state]
	vxorps xmm0, xmm0, xmm0
	mov rbx, rdi
	vmovups ymmword ptr [rbp - 96], ymm0
	test esi, esi
	je .L18dc7a
	test eax, eax
	je .L18dcf5
	mov eax, dword ptr [rip + idle_scenario_frame_count]
	push 15
	pop rcx
	xor edx, edx
	div ecx
	cmp edx, 2
	jne .L18dce7
	mov edi, NATIVE_HAS_ANIM_DICT_LOADED
	mov esi, 2060301562
	vzeroupper
	call call_native_one_argument
	test eax, eax
	je .L18dce7
	mov r15d, dword ptr [rip + animations_int_2f1eac]
	test r15d, r15d
	je .L18dd35
.L18dc0a:
	vmovups xmm0, xmmword ptr [rbx]
	lea rsi, [rbp - 64]
	mov eax, r15d
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], 2060301562
	mov qword ptr [rsi + 24], rax
	mov qword ptr [rsi + 32], 1
	push 5
	pop rdx
	lea r14, [rbp - 96]
	mov edi, NATIVE_IS_ENTITY_PLAYING_ANIM
	mov rcx, r14
	call call_native_guarded
	test byte ptr [r14], 1
	jne .L18dce7
	call has_free_task_slots
	test eax, eax
	je .L18dce7
	mov edx, dword ptr [rip + animations_int_2f1eac]
	push 1
	pop rcx
	mov rdi, rbx
	mov esi, 2060301562
	call play_animation_default
	mov dword ptr [rip + idle_scenario_state], 2
	jmp .L18dce7
.L18dc7a:
	cmp eax, 2
	jne .L18dcca
	mov rdi, rbx
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L18dcc4
	push 3
	pop rdx
	mov edi, NATIVE_GET_VEHICLE_PED_IS_USING
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test rax, rax
	jne .L18dcc4
	push 4
	pop rdx
	mov edi, NATIVE_CLEAR_PED_TASKS
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L18dcc4:
	mov eax, dword ptr [rip + idle_scenario_state]
.L18dcca:
	test eax, eax
	je .L18dce0
	mov edi, NATIVE_REMOVE_ANIM_DICT
	mov esi, 2060301562
	vzeroupper
	call call_native_one_argument
.L18dce0:
	and dword ptr [rip + idle_scenario_state], 0
.L18dce7:
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L18dcf5:
	mov dword ptr [rip + idle_scenario_state], 1
	and dword ptr [rip + animations_int_2f1eac], 0
	mov edi, NATIVE_DOES_ANIM_DICT_EXIST
	mov esi, 2060301562
	vzeroupper
	call call_native_one_argument
	test eax, eax
	je .L18dce7
	mov edi, NATIVE_REQUEST_ANIM_DICT
	mov esi, 2060301562
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp call_native_one_argument
.L18dd35:
	mov edi, 2060301562
	call find_anim_dictionary
	test rax, rax
	je .L18dce7
	mov r14, rax
	lea rsi, [rbp - 64]
	push 1
	pop rdx
	mov rdi, rax
	call list_dictionary_clips
	test eax, eax
	jle .L18dce7
	mov rdi, r14
	mov esi, 1155669136
	mov r15d, 1155669136
	call dictionary_has_clip
	test eax, eax
	jne .L18dd75
	mov r15d, dword ptr [rbp - 64]
.L18dd75:
	mov dword ptr [rip + animations_int_2f1eac], r15d
	jmp .L18dc0a
	.size update_idle_scenario_animation, . - update_idle_scenario_animation
.endif

// Returns the 12 byte entry for a list index.
.ifndef FROM_C_get_animation_entry
	.section .text.get_animation_entry,"ax",@progbits
	.globl get_animation_entry
	.type get_animation_entry,@function
get_animation_entry:
	movsxd rax, edi
	lea rcx, [rip + data_280980]
	movzx eax, word ptr [rcx + 2*rax]
	imul rcx, rax, 12
	lea rax, [rip + data_273090]
	add rax, rcx
	ret
	.size get_animation_entry, . - get_animation_entry
.endif

// Looks up the custom name of an animation entry.
.ifndef FROM_C_lookup_animation_name
	.section .text.lookup_animation_name,"ax",@progbits
	.globl lookup_animation_name
	.type lookup_animation_name,@function
lookup_animation_name:
	mov rdx, rsi
	mov esi, edi
	push 5
	pop rdi
	jmp get_data_table_record
	.size lookup_animation_name, . - lookup_animation_name
.endif

// Returns the custom name of the current animation if any.
.ifndef FROM_C_get_current_animation_name
	.section .text.get_current_animation_name,"ax",@progbits
	.globl get_current_animation_name
	.type get_current_animation_name,@function
get_current_animation_name:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	call find_hash_table_entry
	test rax, rax
	je .L1b7587
	lea rcx, [rip + data_273090]
	sub rax, rcx
	push 12
	pop rcx
	cqo
	lea rsi, [rbp - 4]
	idiv rcx
	mov edi, eax
	call lookup_animation_name
	test rax, rax
	je .L1b7587
	mov rcx, rax
	xor eax, eax
	cmp byte ptr [rcx], 0
	cmovne rax, rcx
	jmp .L1b7589
.L1b7587:
	xor eax, eax
.L1b7589:
	add rsp, 16
	pop rbp
	ret
	.size get_current_animation_name, . - get_current_animation_name
.endif
