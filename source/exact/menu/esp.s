// The exact code of menu/esp.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Unsure: reads a ped's skeleton and records bone positions and the head index.
.ifndef FROM_C_compute_skeleton_bone_positions
	.section .text.compute_skeleton_bone_positions,"ax",@progbits
	.globl compute_skeleton_bone_positions
	.type compute_skeleton_bone_positions,@function
compute_skeleton_bone_positions:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	test byte ptr [rdi + 176], 16
	mov qword ptr [rbp - 104], r8
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rsi
	je .L173668
	mov rax, qword ptr [rdi]
	mov r15, rdi
	mov qword ptr [rbp - 56], rcx
	call qword ptr [rax + 176]
	test rax, rax
	je .L173600
	mov r14, qword ptr [rax]
	mov r12, qword ptr [rax + 24]
	mov esi, dword ptr [rax + 472]
	mov edx, dword ptr [rax + 464]
	mov eax, dword ptr [rax + 468]
	mov qword ptr [rbp - 48], rax
	jmp .L173612
.L173600:
	xor r12d, r12d
	xor r14d, r14d
	xor esi, esi
	mov qword ptr [rbp - 48], 0
	xor edx, edx
.L173612:
	test r14, r14
	setne al
	test r12, r12
	setne cl
	and cl, al
	lea eax, [rsi - 1]
	cmp eax, 4095
	setb al
	and al, cl
	cmp al, 1
	jne .L173668
	mov rdi, r12
	mov qword ptr [rbp - 88], rsi
	mov qword ptr [rbp - 96], rdx
	call get_drawable_bounds_cache
	test rax, rax
	je .L173668
	mov r10, qword ptr [rbp - 88]
	mov rbx, rax
	mov r9, qword ptr [rbp - 96]
	mov qword ptr [rbp - 80], r15
	movzx ecx, word ptr [rbx + 16]
	imul eax, r10d, 96
	cmp r9d, ecx
	jae .L17367c
	mov r8, qword ptr [rbp - 56]
	jmp .L17369e
.L173668:
	xor ebx, ebx
.L17366a:
	mov rax, rbx
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L17367c:
	mov rdx, qword ptr [rbp - 48]
	mov r8, qword ptr [rbp - 56]
	cmp edx, r9d
	setb cl
	cmp edx, 4096
	setae dl
	or dl, cl
	jne .L17369e
	mov r12, qword ptr [r12 + 48]
	jmp .L1736a1
.L17369e:
	xor r12d, r12d
.L1736a1:
	imul r15d, r10d, 48
	lea r13, [r14 + rax + 48]
	lea rsi, [rbp - 68]
	mov qword ptr [rbp - 112], r13
	add r15, r14
	xor r14d, r14d
.L1736b8:
	movsx rax, word ptr [rbx + 18]
	cmp r14, rax
	jge .L17366a
	movzx r11d, word ptr [rbx + 2*r14 + 22]
	xor edx, edx
	movsx eax, word ptr [r13 + 2*r11]
	test r12, r12
	je .L1738c7
	cmp r9d, r11d
	jbe .L1738c7
	mov rcx, qword ptr [rbp - 48]
	add ecx, r11d
	movzx ecx, word ptr [r13 + 2*rcx]
	test cx, cx
	js .L1738c7
	movsx ecx, cx
	cmp r9d, ecx
	jbe .L1738c7
	mov edx, ecx
	movsx edi, word ptr [r13 + 2*rdx]
	xor edx, edx
	test edi, edi
	js .L1738c7
	cmp r10d, edi
	jbe .L1738c7
	mov edx, r11d
	shl r11d, 6
	shl edx, 6
	vmovss xmm0, dword ptr [r12 + rdx + 48]
	vmovss xmm1, dword ptr [r12 + rdx + 52]
	vmovss xmm2, dword ptr [r12 + rdx + 56]
	lea rdx, [r12 + 8]
	add r11, rdx
	xor edx, edx
.L173748:
	cmp rdx, 12
	je .L17377b
	vmulss xmm3, xmm1, dword ptr [r11 + 4*rdx - 4]
	vbroadcastss xmm4, dword ptr [rip + int_2402b4]
	vfmadd231ss xmm3, xmm0, dword ptr [r11 + 4*rdx - 8]
	vfmadd231ss xmm3, xmm2, dword ptr [r11 + 4*rdx]
	vxorps xmm3, xmm3, xmm4
	vmovss dword ptr [rbp + rdx - 68], xmm3
	add rdx, 4
	jmp .L173748
.L17377b:
	vmovss xmm2, dword ptr [rbp - 68]
	vmovss xmm4, dword ptr [rbp - 64]
	vmovss xmm3, dword ptr [rbp - 60]
	mov edx, edi
	shl ecx, 4
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	imul rdx, rdx, 48
	cmp dword ptr [rip + esp_int_2cb3f4], 0
	je .L1737c6
	vmulss xmm1, xmm4, dword ptr [r12 + 4*rcx + 16]
	vfmadd231ss xmm1, xmm2, dword ptr [r12 + 4*rcx]
	vfmadd231ss xmm1, xmm3, dword ptr [r12 + 4*rcx + 32]
	vaddss xmm1, xmm1, dword ptr [r12 + 4*rcx + 48]
	vmulss xmm1, xmm1, dword ptr [r15 + rdx + 80]
.L1737c6:
	cmp dword ptr [rip + esp_int_2cb3f4], 0
	je .L1737f2
	vmulss xmm0, xmm4, dword ptr [r12 + 4*rcx + 20]
	vfmadd231ss xmm0, xmm2, dword ptr [r12 + 4*rcx + 4]
	vfmadd231ss xmm0, xmm3, dword ptr [r12 + 4*rcx + 36]
	vaddss xmm0, xmm0, dword ptr [r12 + 4*rcx + 52]
	vmulss xmm0, xmm0, dword ptr [r15 + rdx + 84]
.L1737f2:
	cmp dword ptr [rip + esp_int_2cb3f4], 0
	je .L173820
	vmulss xmm4, xmm4, dword ptr [r12 + 4*rcx + 24]
	vfmadd231ss xmm4, xmm2, dword ptr [r12 + 4*rcx + 8]
	vfmadd231ss xmm4, xmm3, dword ptr [r12 + 4*rcx + 40]
	vaddss xmm2, xmm4, dword ptr [r12 + 4*rcx + 56]
	vmulss xmm2, xmm2, dword ptr [r15 + rdx + 88]
	jmp .L173824
.L173820:
	vxorps xmm2, xmm2, xmm2
.L173824:
	vmovsd xmm4, qword ptr [r15 + rdx + 48]
	vmovsd xmm5, qword ptr [r15 + rdx + 52]
	vmovsd xmm6, qword ptr [r15 + rdx + 64]
	vinsertps xmm3, xmm1, xmm0, 16
	vinsertps xmm1, xmm2, xmm1, 16
	vinsertps xmm0, xmm2, xmm0, 16
	vaddss xmm2, xmm2, dword ptr [r15 + rdx + 72]
	vshufps xmm0, xmm0, xmm0, 225
	vmulps xmm7, xmm5, xmm3
	vmulps xmm1, xmm4, xmm1
	vinsertps xmm8, xmm4, xmm5, 80
	vshufps xmm8, xmm8, xmm8, 225
	vfmsub231ps xmm1, xmm8, xmm3
	vfmsub213ps xmm0, xmm4, xmm7
	vaddps xmm3, xmm3, xmm6
	vbroadcastss xmm6, dword ptr [r15 + rdx + 60]
	mov dl, 1
	vaddps xmm1, xmm1, xmm1
	vaddps xmm0, xmm0, xmm0
	vblendps xmm7, xmm1, xmm0, 2
	vshufps xmm7, xmm7, xmm7, 225
	vfmadd213ps xmm7, xmm6, xmm3
	vmovshdup xmm3, xmm1
	vfmadd213ss xmm3, xmm6, xmm2
	vfmadd231ps xmm7, xmm0, xmm5
	vmovshdup xmm0, xmm0
	vfmadd231ss xmm3, xmm4, xmm1
	vfnmadd231ps xmm7, xmm1, xmm8
	vmovshdup xmm1, xmm4
	vfnmadd213ss xmm0, xmm1, xmm3
	vmovaps xmmword ptr [rbp - 144], xmm0
.L1738c7:
	vmovshdup xmm1, xmm7
	mov byte ptr [r8 + r14], 0
	test ax, ax
	js .L173971
	cmp r10d, eax
	jbe .L173971
	mov eax, eax
	vmovaps xmmword ptr [rbp - 160], xmm7
	imul rcx, rax, 48
	test dl, dl
	je .L1739a1
	cmp dword ptr [rip + esp_int_2cb3f4], 0
	vmovss xmm0, dword ptr [r15 + rcx + 64]
	je .L1739a8
	vsubss xmm1, xmm1, dword ptr [r15 + rcx + 68]
	vsubss xmm2, xmm7, xmm0
	vmovss xmm3, dword ptr [rip + int_240044]
	mov eax, 0
	mov edx, 1000
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm2, xmm2
	vmovaps xmm2, xmmword ptr [rbp - 144]
	vsubss xmm2, xmm2, dword ptr [r15 + rcx + 72]
	mov r8d, dword ptr [rip + esp_int_2cec84]
	vfmadd213ss xmm2, xmm2, xmm1
	vucomiss xmm3, xmm2
	cmova rax, rdx
	mov edx, dword ptr [rip + esp_int_2cec84]
	sub rax, rdx
	cqo
	push 16
	pop rdi
	idiv rdi
	add eax, r8d
	mov dword ptr [rip + esp_int_2cec84], eax
	jmp .L1739a8
.L173971:
	test dl, dl
	je .L173a14
	vmovaps xmm2, xmmword ptr [rbp - 144]
	mov rdi, qword ptr [rbp - 80]
	vmovaps xmm0, xmm7
	vmovaps xmmword ptr [rbp - 160], xmm7
	mov r13, rsi
	call transform_bound_vertex
	inc dword ptr [rip + esp_int_2cec88]
	jmp .L1739c2
.L1739a1:
	vmovss xmm0, dword ptr [r15 + rcx + 64]
.L1739a8:
	vmovss xmm1, dword ptr [r15 + rcx + 68]
	vmovss xmm2, dword ptr [r15 + rcx + 72]
	mov rdi, qword ptr [rbp - 80]
	mov r13, rsi
	call transform_bound_vertex
.L1739c2:
	mov rax, qword ptr [rbp - 128]
	mov rdi, qword ptr [rbp - 120]
	mov rsi, r13
	lea rdx, [rax + 8*r14]
	lea rcx, [rax + 8*r14 + 4]
	call project_world_to_screen
	mov r8, qword ptr [rbp - 56]
	vmovaps xmm7, xmmword ptr [rbp - 160]
	mov rsi, r13
	mov r9, qword ptr [rbp - 96]
	mov r10, qword ptr [rbp - 88]
	mov r13, qword ptr [rbp - 112]
	mov byte ptr [r8 + r14], al
	movsx rax, word ptr [rbx + 20]
	cmp r14, rax
	jne .L173a14
	vmovss xmm0, dword ptr [rip + projected_point_depth]
	mov rax, qword ptr [rbp - 104]
	vmovss dword ptr [rax], xmm0
.L173a14:
	inc r14
	jmp .L1736b8
	.size compute_skeleton_bone_positions, . - compute_skeleton_bone_positions
.endif

// Finds the record of an entity in a 24 entry table.
.ifndef FROM_C_find_esp_record
	.section .text.find_esp_record,"ax",@progbits
	.globl find_esp_record
	.type find_esp_record,@function
find_esp_record:
	mov edx, dword ptr [rdi + 156]
	mov rcx, qword ptr [rip + esp_record_list]
	xor eax, eax
	xor esi, esi
.L173a2d:
	cmp rsi, 2688
	je .L173a4e
	cmp qword ptr [rcx + rsi], rdi
	jne .L173a42
	cmp dword ptr [rcx + rsi + 24], edx
	je .L173a48
.L173a42:
	add rsi, 112
	jmp .L173a2d
.L173a48:
	add rcx, rsi
	mov rax, rcx
.L173a4e:
	ret
	.size find_esp_record, . - find_esp_record
.endif

// Unsure: fills position, colour and style for a label over an entity.
.ifndef FROM_C_fill_entity_label_data
	.section .text.fill_entity_label_data,"ax",@progbits
	.globl fill_entity_label_data
	.type fill_entity_label_data,@function
fill_entity_label_data:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 80
	mov rax, qword ptr [rdi + 8]
	xor r12d, r12d
	or rax, qword ptr [rdi]
	je .L173dec
	mov rbx, rdx
	mov r15d, esi
	mov r14, rdi
	call get_entity_from_handle
	test rax, rax
	je .L173dec
	vmovups xmm0, xmmword ptr [r14]
	lea rsi, [rbp - 112]
	lea r12, [rbp - 80]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 16], 1
	vmovups ymmword ptr [r12], ymm0
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_COORDS
	mov rcx, r12
	vzeroupper
	call call_native_guarded
	vxorps xmm0, xmm0, xmm0
	and dword ptr [rbx + 108], 0
	vmovups ymmword ptr [rbx + 76], ymm0
	vmovups ymmword ptr [rbx + 44], ymm0
	vmovups ymmword ptr [rbx + 12], ymm0
	mov eax, dword ptr [r12 + 8]
	mov dword ptr [rbx + 8], eax
	mov rax, qword ptr [r12]
	mov qword ptr [rbx], rax
	xor eax, eax
	cmp r15d, 4
	sete cl
	cmp r15d, 2
	je .L173c53
	mov al, cl
	lea rdx, [rip + esp_data_2435f8]
	vmovss xmm0, dword ptr [rdx + 4*rax]
	jmp .L173c5b
.L173c53:
	vmovss xmm0, dword ptr [rip + int_240680]
.L173c5b:
	vaddss xmm0, xmm0, dword ptr [rbx + 8]
	mov rdi, r14
	vmovss dword ptr [rbx + 8], xmm0
	vzeroupper
	call get_entity_from_handle
	mov r14, rax
	mov rax, qword ptr [rax + 56]
	test rax, rax
	je .L173c82
	mov rax, qword ptr [rax + 8]
	jmp .L173c84
.L173c82:
	xor eax, eax
.L173c84:
	mov rcx, qword ptr [rip + data_2e3888]
	test rcx, rcx
	cmove rcx, rax
	cmp rax, qword ptr [rip + long_2e39f0]
	cmovne rcx, rax
	test rcx, rcx
	je .L173d7c
	mov r15, qword ptr [rcx + 32]
	test r15, r15
	je .L173d7c
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L173d7c
	mov eax, dword ptr [rbp - 72]
	mov dword ptr [rbp - 40], eax
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [rbp - 48], rax
	xor eax, eax
.L173cd3:
	vmovss xmm0, dword ptr [r15 + 72]
	cmp rax, 3
	je .L173d11
	vmovss xmm1, dword ptr [r15 + 64]
	vmovss xmm2, dword ptr [r14 + 4*rax + 64]
	vmovss xmm3, dword ptr [r14 + 4*rax + 80]
	vfmadd213ss xmm2, xmm1, dword ptr [rbp + 4*rax - 48]
	vfmadd231ss xmm2, xmm3, dword ptr [r15 + 68]
	vfmadd132ss xmm0, xmm2, dword ptr [r14 + 4*rax + 96]
	vmovss dword ptr [rbx + 4*rax], xmm0
	inc rax
	jmp .L173cd3
.L173d11:
	vmovss xmm2, dword ptr [r14 + 100]
	vmovss xmm1, dword ptr [r14 + 96]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmovss xmm4, dword ptr [rip + int_2403c8]
	vmulss xmm2, xmm2, xmm2
	vfmadd231ss xmm2, xmm1, xmm1
	vmovss xmm1, dword ptr [r14 + 104]
	vfmadd213ss xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [r15 + 40]
	vsqrtss xmm1, xmm1, xmm1
	vsubss xmm0, xmm2, xmm0
	vcmpltss xmm2, xmm1, dword ptr [rip + int_240a00]
	vblendvps xmm2, xmm3, xmm1, xmm2
	vcmpltss xmm1, xmm4, xmm1
	vblendvps xmm1, xmm3, xmm2, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xc6,0xc3,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x4c,0xc4,0x0c,0x00
.endif
	vaddss xmm0, xmm1, dword ptr [rbx + 8]
	vmovss dword ptr [rbx + 8], xmm0
.L173d7c:
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + esp_int_2cb3fc]
	vbroadcastss xmm1, dword ptr [rip + int_24091c]
	mov ecx, 2064
	vmulss xmm0, xmm0, dword ptr [rip + int_240a68]
	vmovss dword ptr [rbx + 32], xmm0
	mov dword ptr [rbx + 56], 1055286886
	vmovlps qword ptr [rbx + 48], xmm1
	mov eax, dword ptr [rip + accent_color_secondary]
	mov dword ptr [rbx + 80], 207306805
	movzx edx, al
	bextr ecx, eax, ecx
	and eax, 65280
	or eax, ecx
	shl edx, 16
	movabs rcx, -4290772993
	lea eax, [rdx + rax - 436207616]
	mov dword ptr [rbx + 84], eax
	mov qword ptr [rbx + 96], rcx
	mov word ptr [rbx + 104], 257
	push 1
	pop r12
.L173dec:
	mov eax, r12d
	add rsp, 80
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size fill_entity_label_data, . - fill_entity_label_data
.endif

// Gathers entities and their bones for the ESP each frame.
.ifndef FROM_C_collect_esp_targets
	.section .text.collect_esp_targets,"ax",@progbits
	.globl collect_esp_targets
	.type collect_esp_targets,@function
collect_esp_targets:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 408
	mov eax, dword ptr [rip + esp_int_2f3a8c]
	xor r12d, r12d
	test edi, edi
	setne r15b
	or eax, edi
	je .L1751c8
	mov ebx, edi
	test edi, edi
	je .L1741b7
	lea r14, [rbp - 304]
	mov rdi, r14
	call get_bone_buffer
	cmp qword ptr [r14 + 16], 0
	je .L1741f1
	mov edi, 1928758361
	call find_hash_table_entry
	test rax, rax
	je .L1741cd
	mov eax, dword ptr [rax + 4]
	jmp .L1741cf
.L1741b7:
	and qword ptr [rbp - 288], 0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 304], xmm0
	jmp .L1741f1
.L1741cd:
	xor eax, eax
.L1741cf:
	mov dword ptr [rip + is_draw_overridden], eax
	call get_free_draw_slots
	mov ecx, dword ptr [rip + esp_collect_phase]
	mov dword ptr [rip + esp_box_style], eax
	inc ecx
	and ecx, 3
	mov dword ptr [rip + esp_collect_phase], ecx
.L1741f1:
	movsxd rcx, dword ptr [rip + esp_int_2cb404]
	mov eax, dword ptr [rip + esp_target_write_index]
	mov r12b, r15b
	mov r14, qword ptr [rip + esp_shared_data]
	mov r15d, dword ptr [GAME_EAB6FE8]
	mov edi, GAME_E0DBCB0
	test ebx, ebx
	mov dword ptr [rbp - 48], ebx
	setne bl
	mov dword ptr [rbp - 164], r12d
	imul r13, rax, 52236
	mov qword ptr [rbp - 216], rcx
	call read_game_global_pointer
	mov edi, GAME_E0ECE80
	mov r12, rax
	call read_game_global_pointer
	mov rsi, rax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [r14 + r13 + 46092], eax
	mov eax, dword ptr [rbp - 48]
	and dword ptr [r14 + r13 + 46096], 0
	test r12, r12
	mov dword ptr [r14 + r13 + 46100], eax
	setne al
	and al, bl
	test rsi, rsi
	mov ebx, dword ptr [rbp - 48]
	setne cl
	and cl, al
	cmp r15d, 2
	setb dl
	xor eax, eax
	and dl, cl
	cmp dl, 1
	jne .L17518b
	lea rax, [r14 + r13 + 46092]
	mov r13, rsi
	lea rdi, [rbp - 440]
	vxorps xmm0, xmm0, xmm0
	mov esi, r15d
	mov qword ptr [rbp - 88], rax
	call get_camera_view_matrix
	mov edi, GAME_B4F6398
	call read_game_global_pointer
	mov qword ptr [rbp - 336], rax
	call find_render_resource
	mov qword ptr [rbp - 328], rax
	call get_esp_draw_flags
	mov dword ptr [rbp - 160], eax
	lea rsi, [rbp - 228]
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	mov rdi, r12
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + esp_distance_limit]
	vmovss dword ptr [rbp - 120], xmm0
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + esp_distance_limit]
	mov qword ptr [rbp - 344], r12
	vmovss dword ptr [rbp - 96], xmm0
	vxorps xmm0, xmm0, xmm0
	call transform_bound_vertex
	and dword ptr [rip + box_world_position_z], 0
	and qword ptr [rip + box_world_position_xy], 0
	cmp ebx, 2
	mov eax, 158
	mov r15d, dword ptr [r13 + 12]
	push 40
	pop rcx
	cmove ecx, eax
	mov dword ptr [rbp - 156], ecx
	cmp r15d, 4095
	ja .L175184
	vmovss xmm0, dword ptr [rbp - 96]
	imul rcx, qword ptr [rbp - 216], 52236
	mov rsi, qword ptr [rbp - 88]
	lea rax, [r14 + 46092]
	xor r12d, r12d
	mov dword ptr [rbp - 92], 0
	vmulss xmm0, xmm0, dword ptr [rbp - 120]
	lea rdx, [rax + rcx]
	lea rax, [rax + rcx + 12]
	mov qword ptr [rbp - 320], rdx
	lea rdx, [rsi + 12]
	mov qword ptr [rbp - 144], rax
	mov qword ptr [rbp - 120], rdx
	vmovss dword ptr [rbp - 96], xmm0
.L174398:
	cmp r12d, r15d
	je .L175184
	mov rax, qword ptr [rbp - 88]
	cmp dword ptr [rax + 4], 96
	jge .L175184
	mov edi, r12d
	call get_ped_by_pool_index
	test rax, rax
	je .L174a96
	mov r13, rax
	cmp rax, qword ptr [rbp - 344]
	je .L174a96
	cmp byte ptr [r13 + 48], 3
	jne .L174a96
	mov rdi, r13
	call is_ped_safe_to_use
	test eax, eax
	je .L174a96
	mov rdi, r13
	call is_entity_owned_by_online
	test eax, eax
	jne .L174a96
	mov rdi, r13
	call is_ped_spawned_by_menu
	test eax, eax
	jne .L174a96
	mov edx, dword ptr [r13 + 156]
	mov rcx, qword ptr [rbp - 336]
	test rcx, rcx
	je .L17442f
	mov eax, edx
	and eax, 131071
	cmp byte ptr [rcx + rax], 4
	ja .L174a96
.L17442f:
	mov rax, qword ptr [rbp - 88]
	mov qword ptr [rbp - 208], rdx
	mov rdx, qword ptr [rbp - 120]
	mov dword ptr [rbp - 44], r15d
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	mov rdi, r13
	movsxd rax, dword ptr [rax + 4]
	imul rcx, rax, 544
	lea r15, [rdx + rcx + 16]
	mov qword ptr [rbp - 80], rcx
	mov rsi, r15
	call transform_bound_vertex
	vmovss xmm1, dword ptr [r15 + 4]
	vmovss xmm0, dword ptr [r15]
	vmovss xmm2, dword ptr [r15 + 8]
	vsubss xmm1, xmm1, dword ptr [rbp - 224]
	vsubss xmm0, xmm0, dword ptr [rbp - 228]
	vsubss xmm2, xmm2, dword ptr [rbp - 220]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbp - 96]
	vfmadd231ss xmm1, xmm2, xmm2
	vucomiss xmm0, xmm1
	jb .L174a92
	lea rdi, [rbp - 440]
	mov rsi, r15
	lea rdx, [rbp - 172]
	lea rcx, [rbp - 168]
	mov qword ptr [rbp - 312], r15
	call project_world_to_screen
	test eax, eax
	je .L174a92
	vmovss xmm0, dword ptr [rip + int_240268]
	vmovss xmm2, dword ptr [rip + int_23ff14]
	vmovss xmm3, dword ptr [rip + int_2405e8]
	mov r15d, dword ptr [rbp - 44]
	vmulss xmm0, xmm0, dword ptr [rbp - 388]
	vdivss xmm4, xmm0, dword ptr [rip + projected_point_depth]
	vucomiss xmm4, dword ptr [rip + int_23fd10]
	jbe .L174a96
	vmovss xmm0, dword ptr [rip + int_240608]
	vucomiss xmm0, xmm4
	jbe .L174a96
	vmovss xmm5, dword ptr [rbp - 172]
	vmulss xmm0, xmm4, dword ptr [rip + int_240194]
	vmulss xmm1, xmm5, xmm2
	vucomiss xmm1, xmm0
	jbe .L174a96
	vaddss xmm1, xmm5, dword ptr [rip + int_23ffc8]
	vmulss xmm2, xmm1, xmm2
	vmulss xmm1, xmm4, dword ptr [rip + int_2405d8]
	vucomiss xmm1, xmm2
	jbe .L174a96
	vmovss xmm6, dword ptr [rbp - 168]
	vmulss xmm2, xmm6, xmm3
	vucomiss xmm2, xmm0
	jbe .L174a96
	vaddss xmm0, xmm6, dword ptr [rip + int_23ffc8]
	vmulss xmm0, xmm0, xmm3
	vucomiss xmm1, xmm0
	jbe .L174a96
	mov rsi, qword ptr [rbp - 328]
	mov rdi, r13
	vmovaps xmmword ptr [rbp - 272], xmm6
	vmovaps xmmword ptr [rbp - 192], xmm5
	vmovaps xmmword ptr [rbp - 256], xmm4
	call classify_esp_ped
	test dword ptr [rbp - 160], eax
	je .L174a96
	mov rdx, qword ptr [rbp - 80]
	add rdx, qword ptr [rbp - 120]
	mov ecx, eax
	mov rax, qword ptr [rbp - 208]
	mov edi, ecx
	mov dword ptr [rbp - 112], ecx
	mov qword ptr [rbp - 80], rdx
	mov dword ptr [rdx], eax
	call resolve_esp_color_choice
	mov eax, eax
	lea rcx, [rip + esp_data_27cd80]
	mov rdx, qword ptr [rbp - 80]
	mov rdi, r13
	lea rsi, [rbp - 440]
	lea r8, [rbp - 136]
	mov eax, dword ptr [rcx + 4*rax]
	mov dword ptr [rdx + 4], eax
	and dword ptr [rdx + 12], 0
	add rdx, 28
	mov rcx, qword ptr [rip + esp_shared_data]
	mov qword ptr [rbp - 200], rdx
	lea rdx, [rcx + 205744]
	mov qword ptr [rbp - 64], rcx
	add rcx, 206064
	call compute_skeleton_bone_positions
	vxorps xmm5, xmm5, xmm5
	mov qword ptr [rbp - 56], r14
	test rax, rax
	je .L1749f6
	movsx rcx, word ptr [rax + 18]
	mov rdx, rax
	mov qword ptr [rbp - 72], rcx
	cmp rcx, 3
	jl .L1749f6
	mov r15, qword ptr [rbp - 64]
	lea rcx, [rip + esp_data_2428c8]
	vbroadcastss xmm1, dword ptr [rbp - 256]
	mov esi, 205104
	lea rbx, [rip + aRoot_0]
	lea rax, [r15 + 205104]
	mov qword ptr [rbp - 104], rax
	xor eax, eax
	test byte ptr [rbp - 112], 8
	vmovaps xmmword ptr [rbp - 368], xmm1
	sete al
	xor r13d, r13d
	shl eax, 2
	vmovss xmm0, dword ptr [rax + rcx]
	lea rcx, [rip + esp_data_2426f0]
	vmovss dword ptr [rbp - 152], xmm0
	vmovss xmm0, dword ptr [rax + rcx]
	lea rcx, [rip + esp_data_244268]
	vmovss dword ptr [rbp - 108], xmm0
	vmovss xmm0, dword ptr [rax + rcx]
	vmovss dword ptr [rbp - 148], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 192]
	vinsertps xmm0, xmm0, dword ptr [rbp - 272], 16
	mov qword ptr [rbp - 272], rdx
	vmovaps xmmword ptr [rbp - 384], xmm0
.L1746f4:
	cmp qword ptr [rbp - 72], r13
	je .L17492b
	and dword ptr [r15 + rsi + 8], 0
	cmp byte ptr [r15 + r13 + 206064], 0
	je .L17491f
	movzx eax, word ptr [rdx + 2*r13 + 22]
	mov rcx, qword ptr [rdx + 8]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 192], rsi
	imul rax, rax, 80
	mov rdi, qword ptr [rcx + rax + 48]
	test rdi, rdi
	je .L174861
	mov rsi, rbx
	mov r14, rdi
	call contains_substring
	vxorps xmm0, xmm0, xmm0
	test eax, eax
	jne .L174861
	mov rdi, r14
	lea rsi, [rip + aHead]
	call contains_substring
	vmovss xmm0, dword ptr [rbp - 152]
	test eax, eax
	jne .L174861
	mov rdi, r14
	lea rsi, [rip + aSpine]
	call contains_substring
	vmovss xmm0, dword ptr [rbp - 108]
	test eax, eax
	jne .L174861
	mov rdi, r14
	lea rsi, [rip + aPelvis]
	call contains_substring
	vmovss xmm0, dword ptr [rbp - 108]
	test eax, eax
	jne .L174861
	mov rdi, r14
	lea rsi, [rip + aThigh]
	call contains_substring
	vmovss xmm0, dword ptr [rip + esp_int_24009c]
	test eax, eax
	jne .L174861
	mov rdi, r14
	lea rsi, [rip + aUpperarm]
	call contains_substring
	vmovss xmm0, dword ptr [rip + esp_int_2406d4]
	test eax, eax
	jne .L174861
	mov rdi, r14
	lea rsi, [rip + aClavicle]
	call contains_substring
	vmovss xmm0, dword ptr [rip + esp_int_2406d4]
	test eax, eax
	jne .L174861
	mov rdi, r14
	lea rsi, [rip + esp_data_254475]
	call contains_substring
	vmovss xmm0, dword ptr [rip + esp_int_240628]
	test eax, eax
	jne .L174861
	mov rdi, r14
	lea rsi, [rip + aFoot]
	call contains_substring
	vmovss xmm0, dword ptr [rip + esp_int_240b38]
	test eax, eax
	jne .L174861
	mov rdi, r14
	lea rsi, [rip + aCalf]
	call contains_substring
	vmovss xmm0, dword ptr [rbp - 148]
	test eax, eax
	je .L174856
	vmovss xmm0, dword ptr [rip + esp_int_240b38]
.L174856:
	mov r15, qword ptr [rbp - 64]
	lea rbx, [rip + aRoot_0]
.L174861:
	mov rsi, qword ptr [rbp - 192]
	mov rdx, qword ptr [rbp - 272]
	test byte ptr [rbp - 112], 8
	vxorps xmm5, xmm5, xmm5
	vmovss dword ptr [r15 + rsi + 8], xmm0
	vmovsd xmm0, qword ptr [r15 + 8*r13 + 205744]
	vsubps xmm0, xmm0, xmmword ptr [rbp - 384]
	vmulps xmm0, xmm0, xmmword ptr [rip + block_241dd0]
	vdivps xmm0, xmm0, xmmword ptr [rbp - 368]
	vmovlps qword ptr [r15 + rsi], xmm0
	movsx rax, byte ptr [rdx + r13 + 102]
	mov dword ptr [r15 + rsi + 12], eax
	jne .L17491f
	movsx rcx, word ptr [rdx + 20]
	cmp r13, rcx
	jne .L17491f
	cmp r13, rax
	jbe .L17491f
	mov rcx, qword ptr [rbp - 104]
	mov eax, eax
	shl rax, 4
	vmovss xmm1, dword ptr [rcx + rax + 8]
	vucomiss xmm1, xmm5
	jbe .L17491f
	add rax, qword ptr [rbp - 104]
	vmovsd xmm1, qword ptr [rax]
	vsubps xmm1, xmm0, xmm1
	vmulps xmm2, xmm1, xmm1
	vmovshdup xmm2, xmm2
	vfmadd231ss xmm2, xmm1, xmm1
	vsqrtss xmm2, xmm2, xmm2
	vucomiss xmm2, dword ptr [rip + int_240aa8]
	jbe .L17491f
	vbroadcastss xmm3, dword ptr [rip + esp_int_24062c]
	vbroadcastss xmm2, xmm2
	vmulps xmm1, xmm1, xmm3
	vdivps xmm1, xmm1, xmm2
	vaddps xmm0, xmm0, xmm1
	vmovlps qword ptr [r15 + rsi], xmm0
.L17491f:
	inc r13
	add rsi, 16
	jmp .L1746f4
.L17492b:
	mov rax, qword ptr [rbp - 80]
	vbroadcastss xmm0, dword ptr [rip + int_23fd18]
	vbroadcastss xmm1, dword ptr [rip + int_240770]
	mov r14, qword ptr [rbp - 56]
	mov ebx, dword ptr [rbp - 48]
	mov r15d, dword ptr [rbp - 44]
	xor ecx, ecx
	xor edx, edx
	and dword ptr [rax + 540], 0
	mov rax, qword ptr [rbp - 72]
	shl rax, 4
.L17495f:
	cmp rax, rdx
	je .L1749ed
	mov rsi, qword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rsi + rdx + 205112]
	vucomiss xmm2, xmm5
	jne .L17497d
	jnp .L1749e4
.L17497d:
	vucomiss xmm2, xmm5
	jbe .L1749f6
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vucomiss xmm3, xmm2
	jb .L1749f6
	mov rsi, qword ptr [rbp - 64]
	vbroadcastss xmm4, dword ptr [rip + int_240984]
	vbroadcastss xmm6, dword ptr [rip + int_2405d4]
	vmovsd xmm3, qword ptr [rsi + rdx + 205104]
	vandps xmm4, xmm3, xmm4
	vcmpleps xmm4, xmm4, xmm6
	vshufps xmm4, xmm4, xmm4, 80
	vmovmskpd esi, xmm4
	test sil, 1
	je .L1749f6
	shr sil
	je .L1749f6
	vbroadcastss xmm2, xmm2
	inc ecx
	vsubps xmm4, xmm3, xmm2
	vaddps xmm2, xmm3, xmm2
	vminps xmm0, xmm4, xmm0
	vmaxps xmm1, xmm2, xmm1
.L1749e4:
	add rdx, 16
	jmp .L17495f
.L1749ed:
	cmp ecx, 3
	jge .L174a9e
.L1749f6:
	cmp dword ptr [rbp - 216], 0
	js .L174a96
	mov rax, qword ptr [rbp - 320]
	mov rsi, qword ptr [rbp - 144]
	mov rdi, qword ptr [rbp - 208]
	xor edx, edx
	mov eax, dword ptr [rax + 4]
	mov ecx, eax
	sar ecx, 31
	andn ecx, ecx, eax
.L174a27:
	cmp rcx, rdx
	je .L174a3e
	cmp dword ptr [rsi], edi
	je .L174a3c
	inc rdx
	add rsi, 544
	jmp .L174a27
.L174a3c:
	mov ecx, edx
.L174a3e:
	cmp ecx, eax
	je .L174a8b
	mov eax, ecx
	mov rcx, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 144]
	imul rax, rax, 544
	mov ecx, dword ptr [rcx]
	sub ecx, dword ptr [rdx + rax + 8]
	cmp ecx, 3
	ja .L174a8b
	add rax, qword ptr [rbp - 144]
	mov rdi, qword ptr [rbp - 200]
	mov ecx, 516
	lea rsi, [rax + 28]
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov eax, dword ptr [rax + 8]
	mov rcx, qword ptr [rbp - 80]
	mov dword ptr [rcx + 8], eax
.L174a84:
	mov rax, qword ptr [rbp - 88]
	inc dword ptr [rax + 4]
.L174a8b:
	mov r14, qword ptr [rbp - 56]
	mov ebx, dword ptr [rbp - 48]
.L174a92:
	mov r15d, dword ptr [rbp - 44]
.L174a96:
	inc r12d
	jmp .L174398
.L174a9e:
	vsubps xmm1, xmm1, xmm0
	vmovshdup xmm2, xmm1
	vmaxss xmm1, xmm1, xmm2
	vucomiss xmm1, dword ptr [rip + int_2400e0]
	jbe .L1749f6
	vmovss xmm2, dword ptr [rip + int_2405d4]
	vucomiss xmm2, xmm1
	jbe .L1749f6
	vdivss xmm2, xmm1, dword ptr [rip + int_240824]
	vbroadcastss xmm3, dword ptr [rip + int_23ff7c]
	vbroadcastss xmm4, dword ptr [rip + esp_int_23ff44]
	mov r15, qword ptr [rbp - 64]
	mov ecx, 9216
	xor eax, eax
	mov rdi, r15
	vbroadcastss xmm1, xmm2
	vmovss dword ptr [r15 + 46080], xmm2
	vfmadd231ps xmm0, xmm1, xmm3
	vfmadd213ps xmm4, xmm1, xmm0
	vmovshdup xmm3, xmm0
	vmovlps qword ptr [r15 + 46084], xmm4
	rep stosd dword ptr es:[rdi], eax
	xor eax, eax
	push 1
	pop rbx
.L174b1e:
	vxorps xmm6, xmm6, xmm6
	cmp rax, qword ptr [rbp - 72]
	je .L174d19
	mov rdx, qword ptr [rbp - 104]
	mov rcx, rax
	vxorps xmm5, xmm5, xmm5
	shl rcx, 4
	vmovss xmm4, dword ptr [rdx + rcx + 8]
	vucomiss xmm4, xmm6
	jne .L174b4d
	jnp .L174d11
.L174b4d:
	add rcx, qword ptr [rbp - 104]
	mov esi, dword ptr [rcx + 12]
	cmp esi, dword ptr [rbp - 72]
	jae .L174b72
	mov rdi, qword ptr [rbp - 104]
	mov rdx, rsi
	shl rdx, 4
	vmovss xmm4, dword ptr [rdi + rdx + 8]
	vucomiss xmm4, xmm5
	jne .L174b75
	jp .L174b75
.L174b72:
	mov rsi, rax
.L174b75:
	mov rdi, qword ptr [rbp - 104]
	shl rsi, 4
	vmovss xmm5, dword ptr [rdi + rsi + 4]
	vmovss xmm4, dword ptr [rdi + rsi]
	lea rdx, [rdi + rsi]
	xor edi, edi
	vsubss xmm5, xmm5, dword ptr [rcx + 4]
	vsubss xmm4, xmm4, dword ptr [rcx]
	vdivss xmm5, xmm5, xmm2
	vdivss xmm4, xmm4, xmm2
	vmulss xmm6, xmm5, xmm5
	vfmadd231ss xmm6, xmm4, xmm4
	vsqrtss xmm6, xmm6, xmm6
	vcvttss2si esi, xmm6
	inc esi
	vcvtsi2ss xmm6, xmm15, esi
.L174bb6:
	cmp edi, esi
	jg .L174d11
	vcvtsi2ss xmm7, xmm15, edi
	vmovss xmm8, dword ptr [rdx + 8]
	vmovss xmm9, dword ptr [rcx + 4]
	vmovss xmm11, dword ptr [rip + int_23fc0c]
	vmovss xmm13, dword ptr [rip + int_24033c]
	vdivss xmm10, xmm7, xmm6
	vmovss xmm7, dword ptr [rcx + 8]
	vsubss xmm9, xmm9, xmm3
	vdivss xmm9, xmm9, xmm2
	vsubss xmm8, xmm8, xmm7
	vfmadd213ss xmm8, xmm10, xmm7
	vdivss xmm7, xmm8, xmm2
	vmovss xmm8, dword ptr [rip + int_24005c]
	vfmadd231ss xmm9, xmm5, xmm10
	vmaxss xmm7, xmm8, xmm7
	vmovss xmm8, dword ptr [rcx]
	vsubss xmm8, xmm8, xmm0
	vdivss xmm8, xmm8, xmm2
	vfmadd231ss xmm8, xmm10, xmm4
	vsubss xmm10, xmm8, xmm7
	vaddss xmm12, xmm8, xmm7
	vaddss xmm10, xmm10, xmm11
	vaddss xmm12, xmm12, xmm13
	vcvttss2si r8d, xmm10
	vsubss xmm10, xmm9, xmm7
	vaddss xmm10, xmm10, xmm11
	vaddss xmm11, xmm9, xmm7
	vcvttss2si r9d, xmm10
	vmovss xmm10, dword ptr [rip + int_240138]
	vaddss xmm11, xmm11, xmm13
	cmp r9d, 2
	cmovl r9d, ebx
	cmp r8d, 2
	cmovl r8d, ebx
	imul r10, r9, 384
	vdivss xmm10, xmm10, xmm7
	add r10, r15
.L174c70:
	test r9, r9
	js .L174c7c
	vcvtsi2ss xmm13, xmm2, r9
	jmp .L174c96
.L174c7c:
	mov r14d, r9d
	mov r11, r9
	shr r11
	and r14d, 1
	or r14, r11
	vcvtsi2ss xmm13, xmm2, r14
	vaddss xmm13, xmm13, xmm13
.L174c96:
	vucomiss xmm11, xmm13
	jb .L174d0a
	cmp r9, 94
	ja .L174d0a
	vbroadcastss xmm14, dword ptr [rip + int_2402b4]
	vsubss xmm13, xmm9, xmm13
	mov r11, r8
	vxorps xmm14, xmm13, xmm14
.L174cb9:
	vcvtsi2ss xmm15, xmm2, r11d
	vucomiss xmm12, xmm15
	jb .L174cfb
	cmp r11, 95
	jae .L174cfb
	vsubss xmm15, xmm8, xmm15
	vmulss xmm15, xmm15, xmm15
	vfmsub231ss xmm15, xmm7, xmm7
	vfmadd231ss xmm15, xmm14, xmm13
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x29,0xa9,0x3d,0x28,0xb1,0x0c,0x00
.else
	.byte 0xc4,0x62,0x29,0xa9,0x3d,0xae,0xb1,0x0c,0x00
.endif
	vucomiss xmm15, dword ptr [r10 + 4*r11]
	jbe .L174cf6
	vmovss dword ptr [r10 + 4*r11], xmm15
.L174cf6:
	inc r11
	jmp .L174cb9
.L174cfb:
	inc r9
	add r10, 384
	jmp .L174c70
.L174d0a:
	inc edi
	jmp .L174bb6
.L174d11:
	inc rax
	jmp .L174b1e
.L174d19:
	mov r14, qword ptr [rbp - 56]
	mov ebx, dword ptr [rbp - 48]
	mov r15d, dword ptr [rbp - 44]
	xor esi, esi
.L174d26:
	cmp rsi, 9216
	je .L1749f6
	mov rax, qword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rip + int_23fe10]
	vucomiss xmm2, dword ptr [rax + 4*rsi]
	jb .L174d4b
	inc rsi
	jmp .L174d26
.L174d4b:
	xor edi, edi
	push 4
	pop rax
	push 1
	pop rcx
	xor r10d, r10d
	mov dword ptr [rbp - 72], esi
.L174d59:
	mov r14, qword ptr [rbp - 56]
	mov ebx, dword ptr [rbp - 48]
	mov r15d, dword ptr [rbp - 44]
	mov qword ptr [rbp - 192], rcx
	cmp rdi, 1152
	je .L1749f6
	mov r9, rax
	mov eax, r10d
	lea rcx, [rip + esp_data_240d10]
	mov r14, qword ptr [rbp - 64]
	mov edx, dword ptr [rcx + 4*rax]
	lea rcx, [rip + esp_data_242530]
	mov eax, dword ptr [rcx + 4*rax]
	movsxd rcx, dword ptr [rbp - 72]
	imul r11d, edx, -96
	vcvtsi2ss xmm5, xmm15, edx
	vmovss xmm2, dword ptr [r14 + 4*rcx]
	vcvtsi2ss xmm4, xmm15, eax
	add r11d, eax
	lea r13d, [r11 + rcx]
	movsxd r8, r13d
	vsubss xmm3, xmm2, dword ptr [r14 + 4*r8]
	vaddss xmm2, xmm2, dword ptr [rip + int_24035c]
	imul r8d, eax, 96
	mov eax, ecx
	add r8d, edx
	cdq
	push 96
	pop rbx
	idiv ebx
	vdivss xmm2, xmm2, xmm3
	add ecx, r8d
	vcvtsi2ss xmm3, xmm15, edx
	vfmadd231ss xmm3, xmm2, xmm4
	vcvtsi2ss xmm6, xmm15, eax
	movsxd rax, ecx
	vfnmadd231ss xmm6, xmm2, xmm5
	vinsertps xmm2, xmm3, xmm6, 16
	vmovss xmm3, dword ptr [rip + int_23fe10]
	vfmadd213ps xmm2, xmm1, xmm0
	vmovlps qword ptr [r14 + 8*rdi + 36864], xmm2
	vucomiss xmm3, dword ptr [r14 + 4*rax]
	jae .L174e3d
	mov rdx, qword ptr [rbp - 64]
	add r11d, ecx
	movsxd rax, r11d
	vmovss xmm2, dword ptr [rdx + 4*rax]
	vucomiss xmm2, dword ptr [rip + int_23fe10]
	jbe .L174e46
	dec r10d
	add r13d, r8d
	and r10d, 3
	mov dword ptr [rbp - 72], r13d
	jmp .L174e49
.L174e3d:
	inc r10d
	and r10d, 3
	jmp .L174e49
.L174e46:
	mov dword ptr [rbp - 72], ecx
.L174e49:
	mov edx, esi
	xor edx, dword ptr [rbp - 72]
	mov rax, qword ptr [rbp - 192]
	inc rdi
	lea rcx, [rax + 1]
	lea rax, [r9 + 1]
	or edx, r10d
	jne .L174d59
	mov r14, qword ptr [rbp - 56]
	mov ebx, dword ptr [rbp - 48]
	mov r15d, dword ptr [rbp - 44]
	lea r10, [rdi - 1]
	cmp r10, 11
	jb .L1749f6
	lea r11d, [rdi + 3]
	shr r11d, 2
	cmp r11d, 64
	push 64
	pop rax
	cmovae r11d, eax
	shr r9, 2
	cmp r9, 64
	push 64
	pop rax
	cmovae r9, rax
	xor ecx, ecx
	xor r13d, r13d
.L174ea9:
	cmp r9, r13
	je .L174f26
	mov eax, ecx
	xor edx, edx
	vbroadcastss xmm2, dword ptr [rip + int_2401d4]
	div r11d
	cmp rcx, r11
	mov edx, r10d
	mov esi, eax
	lea eax, [rsi - 1]
	cmovae edx, eax
	mov eax, esi
	movsxd r8, edx
	inc eax
	xor edx, edx
	div edi
	mov rax, qword ptr [rbp - 64]
	add rcx, qword ptr [rbp - 192]
	vmovsd xmm0, qword ptr [rax + 8*r8 + 36864]
	vmovsd xmm1, qword ptr [rax + 8*rsi + 36864]
	vfmadd213ps xmm1, xmm2, xmm0
	vmovsd xmm0, qword ptr [rax + 8*rdx + 36864]
	vbroadcastss xmm2, dword ptr [rip + int_240038]
	mov rax, qword ptr [rbp - 200]
	vaddps xmm0, xmm1, xmm0
	vmulps xmm0, xmm0, xmm2
	vmovlps qword ptr [rax + 8*r13], xmm0
	inc r13
	jmp .L174ea9
.L174f26:
	mov rcx, qword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 88]
	mov dword ptr [rcx + 540], r11d
	mov eax, dword ptr [rax]
	mov dword ptr [rcx + 8], eax
	mov r15, qword ptr [rbp - 288]
	test r15, r15
	je .L174a84
	cmp dword ptr [rip + is_draw_overridden], 0
	je .L174a84
	cmp dword ptr [rip + esp_box_style], 0
	jle .L174a84
	cmp dword ptr [rbp - 92], 27
	jg .L174a84
	mov rdi, qword ptr [rbp - 312]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	call set_world_draw_origin
	test eax, eax
	je .L174a84
	mov eax, dword ptr [rbp - 92]
	cdq
	push 8
	pop rcx
	idiv ecx
	mov r9, qword ptr [rbp - 56]
	vmovss xmm2, dword ptr [rip + int_240160]
	mov ecx, dword ptr [rip + esp_collect_phase]
	vbroadcastss xmm3, dword ptr [rip + esp_int_2404a8]
	xor edi, edi
	xor r8d, r8d
	mov r14d, edx
	imul esi, r14d, 384
	vmovss xmm0, dword ptr [r9 + 46080]
	lea edx, [rax + 4*rcx]
	mov ecx, dword ptr [rbp - 296]
	vmulss xmm1, xmm0, dword ptr [rbp - 256]
	mov eax, edx
	movsxd rsi, esi
	imul eax, ecx
	imul eax, eax, 96
	add rsi, rax
	add rsi, qword ptr [rbp - 304]
	vdivss xmm1, xmm2, xmm1
	vmovss xmm2, dword ptr [rip + int_24020c]
	vminss xmm2, xmm2, xmm1
	vaddss xmm2, xmm2, dword ptr [rip + int_240138]
	vcmpltss xmm1, xmm1, dword ptr [rip + int_23fc30]
	vblendvps xmm1, xmm2, xmm3, xmm1
.L175013:
	cmp rdi, 96
	je .L1750b8
	mov ebx, dword ptr [rbp - 156]
	mov r10d, r8d
	xor r11d, r11d
	vxorps xmm4, xmm4, xmm4
	add r10, rsi
.L175030:
	cmp r11, 96
	je .L1750a6
	vmovss xmm2, dword ptr [rip + int_24035c]
	mov r13d, 0
	vaddss xmm3, xmm2, dword ptr [r9 + 4*r11]
	vbroadcastss xmm2, dword ptr [rip + int_240984]
	vandps xmm2, xmm3, xmm2
	vucomiss xmm3, xmm4
	vsubss xmm2, xmm1, xmm2
	cmova r13d, ebx
	vucomiss xmm4, xmm2
	jae .L175092
	vucomiss xmm2, dword ptr [rip + int_23fd10]
	mov eax, 255
	jae .L175095
	mov eax, r13d
	xor eax, 255
	vcvtsi2ss xmm3, xmm15, eax
	vmulss xmm2, xmm2, xmm3
	vcvttss2si rax, xmm2
	add eax, r13d
	jmp .L175095
.L175092:
	mov eax, r13d
.L175095:
	shl eax, 24
	or eax, 16777215
	mov dword ptr [r10 + 4*r11], eax
	inc r11
	jmp .L175030
.L1750a6:
	inc rdi
	add r9, 384
	add r8d, ecx
	jmp .L175013
.L1750b8:
	vmulss xmm0, xmm0, dword ptr [rip + int_240870]
	vmovaps xmm4, xmmword ptr [rbp - 256]
	mov rax, qword ptr [rip + draw_command_buffer]
	shl r14d, 6
	shl edx, 4
	vmovss xmm2, dword ptr [rip + int_23ff14]
	mov rdi, r15
	lea rsi, [rbp - 136]
	mov ecx, 255
	mov word ptr [rbp - 136], r14w
	mov word ptr [rbp - 134], dx
	add r14d, 64
	add edx, 16
	mov word ptr [rbp - 132], r14w
	mov word ptr [rbp - 130], dx
	and dword ptr [rbp - 128], 0
	and word ptr [rbp - 124], 0
	mov r14d, dword ptr [rax]
	mov rax, qword ptr [rbp - 56]
	vmulss xmm1, xmm4, dword ptr [rax + 46088]
	vmulss xmm3, xmm4, xmm0
	vmulss xmm0, xmm4, dword ptr [rax + 46084]
	vmovss xmm4, dword ptr [rip + int_2405e8]
	mov rax, qword ptr [rbp - 80]
	mov edx, dword ptr [rax + 4]
	vdivss xmm1, xmm1, xmm4
	vdivss xmm0, xmm0, xmm2
	vdivss xmm2, xmm3, xmm2
	vdivss xmm3, xmm3, xmm4
	call draw_glyph_quad
	or dword ptr [rip + selection_box_color_index], -1
	mov rax, qword ptr [rip + draw_command_buffer]
	cmp dword ptr [rax], r14d
	jbe .L174a84
	mov rax, qword ptr [rbp - 80]
	inc dword ptr [rbp - 92]
	mov dword ptr [rax + 12], 1
	jmp .L174a84
.L175184:
	mov rax, qword ptr [rbp - 88]
	mov eax, dword ptr [rax + 4]
.L17518b:
	mov dword ptr [rip + esp_int_2cecf0], eax
	mov dword ptr [rip + int_2cecf4], ebx
	cmp ebx, 1
	mov edx, dword ptr [rip + esp_target_write_index]
	mov eax, dword ptr [rbp - 164]
	sbb ecx, ecx
	or ecx, edx
	mov dword ptr [rip + esp_int_2f3a8c], eax
	or edx, 4
	mov dword ptr [rip + esp_int_2cb404], ecx
	xchg dword ptr [rip + int_2cb408], edx
	and edx, 3
	mov dword ptr [rip + esp_target_write_index], edx
.L1751c8:
	add rsp, 408
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size collect_esp_targets, . - collect_esp_targets
.endif

// Draws outlines and markers for the collected ESP targets.
.ifndef FROM_C_render_esp_overlay
	.section .text.render_esp_overlay,"ax",@progbits
	.globl render_esp_overlay
	.type render_esp_overlay,@function
render_esp_overlay:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	mov r14d, edi
	mov edi, dword ptr [rip + esp_int_2f3aac]
	mov esi, dword ptr [rip + esp_color_choice]
	call pick_outline_color_index
	mov dword ptr [rip + esp_outline_color_index], eax
	mov ebx, eax
	mov edi, dword ptr [rip + esp_int_2f3ab4]
	mov esi, dword ptr [rip + esp_color_choice]
	call pick_outline_color_index
	xor esi, esi
	cmp eax, 8
	mov dword ptr [rip + esp_int_2f3ab8], eax
	mov edx, 4278244607
	vxorps xmm0, xmm0, xmm0
	cmovne esi, r14d
	cmp ebx, 8
	cmovne esi, r14d
	je .L17525e
	cmp ebx, eax
	je .L17525e
	cmp eax, 8
	je .L17525e
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov eax, ebx
	lea rcx, [rip + esp_data_244a00]
	mov edx, 4278190080
	or edx, dword ptr [rcx + 4*rax]
.L17525e:
	xor edi, edi
	call apply_entity_outline_effect
	mov ecx, dword ptr [rip + esp_int_2f3abc]
	mov ebx, eax
	or ecx, ebx
	je .L17587c
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov edi, GAME_E0ECE80
	mov r13, rax
	call read_game_global_pointer
	mov r15, rax
	call find_render_resource
	mov edi, GAME_B4F6398
	mov r14, rax
	call read_game_global_pointer
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 224], ymm0
	vmovups ymmword ptr [rbp - 256], ymm0
	vmovups ymmword ptr [rbp - 288], ymm0
	test r15, r15
	je .L17587c
	cmp dword ptr [r15 + 12], 4095
	ja .L17587c
	mov qword ptr [rbp - 144], rax
	mov qword ptr [rbp - 152], r14
	vzeroupper
	call get_esp_draw_flags
	mov dword ptr [rbp - 116], eax
	and dword ptr [rbp - 176], 0
	and qword ptr [rbp - 184], 0
	mov dword ptr [rbp - 132], 2
	movsxd r14, dword ptr [rip + esp_int_2f3abc]
	vcvtsi2ss xmm1, xmm15, dword ptr [rip + esp_distance_limit]
	vcvtsi2ss xmm2, xmm15, dword ptr [rip + esp_distance_limit]
	test r13, r13
	je .L175379
	lea r12, [rbp - 184]
	vmovss dword ptr [rbp - 44], xmm1
	vmovss dword ptr [rbp - 64], xmm2
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	mov rdi, r13
	mov rsi, r12
	call transform_bound_vertex
	vmovss xmm0, dword ptr [r12]
	vmovss xmm4, dword ptr [r12 + 4]
	vmovss xmm3, dword ptr [r12 + 8]
	vmovss xmm2, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 44]
	vmovss dword ptr [rbp - 68], xmm0
	vmovss dword ptr [rbp - 72], xmm4
	vmovss dword ptr [rbp - 76], xmm3
	jmp .L17538c
.L175379:
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 76], xmm0
	vmovss dword ptr [rbp - 72], xmm0
	vmovss dword ptr [rbp - 68], xmm0
.L17538c:
	test r13, r13
	mov r12d, dword ptr [r15 + 12]
	vmulss xmm0, xmm1, xmm2
	mov dword ptr [rbp - 124], ebx
	mov qword ptr [rbp - 168], r13
	sete al
	test ebx, ebx
	sete cl
	xor ebx, ebx
	or cl, al
	vmovss dword ptr [rbp - 120], xmm0
	mov byte ptr [rbp - 46], cl
	push -1
	pop r13
	mov dword ptr [rbp - 80], 0
	mov dword ptr [rbp - 52], r12d
.L1753c4:
	cmp ebx, r12d
	je .L175808
	mov edi, ebx
	call get_ped_by_pool_index
	test rax, rax
	je .L175801
	cmp byte ptr [rax + 48], 3
	mov r15, rax
	jne .L175801
	mov rax, qword ptr [rip + esp_shared_data]
	mov qword ptr [rbp - 64], rbx
	mov ebx, dword ptr [r15 + 156]
	mov ecx, 202808
	mov r12d, r13d
	add rax, rcx
	xor ecx, ecx
.L175409:
	cmp rcx, r14
	jge .L17542e
	test r12d, r12d
	jns .L17542e
	mov r12d, r13d
	cmp qword ptr [rax - 8], r15
	jne .L175425
	cmp dword ptr [rax], ebx
	mov r12d, r13d
	cmove r12d, ecx
.L175425:
	inc rcx
	add rax, 24
	jmp .L175409
.L17542e:
	cmp r15, qword ptr [rbp - 168]
	sete al
	xor esi, esi
	or al, byte ptr [rbp - 46]
	jne .L175451
	mov rdi, r15
	call is_ped_spawned_by_menu
	test eax, eax
	je .L175544
	xor esi, esi
.L175451:
	test r12d, r12d
	js .L1754a5
	mov r12d, r12d
.L175459:
	mov eax, dword ptr [rip + esp_outline_color_index]
	test esi, esi
	lea rbx, [rbp - 112]
	mov byte ptr [rbp + r12 - 288], 1
	setg cl
	cmp eax, 8
	sete dl
	and dl, cl
	mov rcx, qword ptr [rbp - 64]
	cmp dl, 1
	jne .L17552c
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, ecx
	test al, 3
	je .L175613
	mov rcx, qword ptr [rip + esp_shared_data]
	push 8
	pop rax
	jmp .L175665
.L1754a5:
	mov r12d, dword ptr [rip + esp_int_2f3abc]
	test esi, esi
	sete al
	cmp r12d, 96
	setge cl
	or cl, al
	jne .L1757f9
	mov rdi, r15
	mov dword ptr [rbp - 44], esi
	call find_component_of_type_nine
	test rax, rax
	je .L1757f9
	mov rcx, r12
	movsxd r12, ecx
	inc ecx
	mov dword ptr [rip + esp_int_2f3abc], ecx
	mov rcx, qword ptr [rip + esp_shared_data]
	imul rdx, r12, 24
	mov qword ptr [rcx + rdx + 202800], r15
	mov dword ptr [rcx + rdx + 202808], ebx
	mov esi, dword ptr [rax + 44]
	mov dword ptr [rcx + rdx + 202812], esi
	movzx esi, word ptr [rax + 28]
	mov word ptr [rcx + rdx + 202816], si
	mov esi, dword ptr [rbp - 44]
	mov al, byte ptr [rax + 34]
	mov byte ptr [rcx + rdx + 202818], al
	mov byte ptr [rcx + rdx + 202819], 0
	jmp .L175459
.L17552c:
	mov rcx, qword ptr [rip + esp_shared_data]
	imul rdx, r12, 24
	mov byte ptr [rcx + rdx + 202819], 0
	jmp .L175675
.L175544:
	mov rdi, r15
	call is_ped_safe_to_use
	mov esi, 0
	test eax, eax
	je .L175451
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	mov rdi, r15
	lea rsi, [rbp - 112]
	call transform_bound_vertex
	vmovss xmm1, dword ptr [rbp - 108]
	vmovss xmm0, dword ptr [rbp - 112]
	mov rsi, qword ptr [rbp - 152]
	mov rdi, r15
	vsubss xmm1, xmm1, dword ptr [rbp - 72]
	vsubss xmm0, xmm0, dword ptr [rbp - 68]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbp - 104]
	vsubss xmm0, xmm0, dword ptr [rbp - 76]
	vfmadd213ss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 44], xmm0
	call classify_esp_ped
	vmovss xmm1, dword ptr [rbp - 44]
	xor esi, esi
	vucomiss xmm1, dword ptr [rip + int_2407f4]
	ja .L175451
	vmovss xmm0, dword ptr [rbp - 120]
	mov esi, r13d
	vucomiss xmm0, xmm1
	jb .L175451
	mov ecx, eax
	and ecx, dword ptr [rbp - 116]
	mov esi, r13d
	je .L175451
	cmp qword ptr [rbp - 144], 0
	je .L17560c
	mov rdx, qword ptr [rbp - 144]
	mov ecx, ebx
	mov esi, r13d
	and ecx, 131071
	cmp byte ptr [rdx + rcx], 4
	ja .L175451
.L17560c:
	mov esi, eax
	jmp .L175451
.L175613:
	mov dword ptr [rbp - 44], esi
	mov rdi, r15
	mov rsi, rbx
	lea rdx, [rbp - 132]
	call get_entity_handle_limited
	test eax, eax
	je .L175648
	mov edi, NATIVE_IS_ENTITY_OCCLUDED
	mov rsi, rbx
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	and al, 1
	jmp .L17564a
.L175648:
	xor eax, eax
.L17564a:
	mov rcx, qword ptr [rip + esp_shared_data]
	imul rdx, r12, 24
	mov esi, dword ptr [rbp - 44]
	mov byte ptr [rcx + rdx + 202819], al
	mov eax, dword ptr [rip + esp_outline_color_index]
.L175665:
	imul rdx, r12, 24
	cmp byte ptr [rcx + rdx + 202819], 1
	sbb edx, edx
	or esi, edx
.L175675:
	imul rdx, r12, 24
	vmovaps xmm0, xmmword ptr [rip + esp_block_27cda0]
	mov r8d, dword ptr [rip + esp_int_2f3ab8]
	mov dword ptr [rbp - 44], esi
	mov r12d, dword ptr [rcx + rdx + 202812]
	movzx ebx, word ptr [rcx + rdx + 202816]
	mov dil, byte ptr [rcx + rdx + 202818]
	cmp r8d, 8
	movabs rcx, 4575657222473777152
	mov qword ptr [rbp - 160], rdx
	cmovne eax, r8d
	mov qword ptr [rbp - 96], rcx
	dec eax
	vmovaps xmmword ptr [rbp - 112], xmm0
	cmp eax, 7
	jb .L1756e7
	mov byte ptr [rbp - 45], dil
	mov edi, dword ptr [rbp - 44]
	mov dword ptr [rbp - 128], r8d
	call resolve_esp_color_choice
	mov r8d, dword ptr [rbp - 128]
	mov dil, byte ptr [rbp - 45]
	mov esi, dword ptr [rbp - 44]
.L1756e7:
	vmovss xmm1, dword ptr [rip + int_240a00]
	mov eax, eax
	lea rcx, [rip + esp_data_27cdc0]
	lea rax, [rcx + 4*rax]
	xor ecx, ecx
.L1756fe:
	cmp rcx, 4
	je .L17571b
	movzx edx, byte ptr [rax + rcx]
	vcvtsi2ss xmm0, xmm15, edx
	vdivss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp + 4*rcx - 112], xmm0
	inc rcx
	jmp .L1756fe
.L17571b:
	test esi, esi
	js .L175787
	vxorps xmm0, xmm0, xmm0
	cmp r8d, 8
	je .L175731
	vmovss xmm0, dword ptr [rip + int_240138]
.L175731:
	test esi, esi
	jne .L1757c0
	push -32
	pop rax
	xor ecx, ecx
.L17573e:
	cmp rcx, 6
	je .L17579b
	cmp rcx, 4
	shrx edx, r12d, eax
	shrx esi, ebx, eax
	cmovb esi, edx
	movzx edx, sil
	vcvtsi2ss xmm0, xmm15, edx
	vaddss xmm0, xmm0, dword ptr [rip + int_240138]
	vdivss xmm1, xmm0, dword ptr [rip + int_240660]
	vxorps xmm0, xmm0, xmm0
	test edx, edx
	je .L175779
	vmovaps xmm0, xmm1
.L175779:
	vmovss dword ptr [rbp + 4*rcx - 112], xmm0
	inc rcx
	add eax, 8
	jmp .L17573e
.L175787:
	and qword ptr [rbp - 96], 0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 112], xmm0
	vxorps xmm0, xmm0, xmm0
	jmp .L1757c0
.L17579b:
	movzx eax, dil
	vcvtsi2ss xmm0, xmm15, eax
	vaddss xmm0, xmm0, dword ptr [rip + int_240138]
	vdivss xmm1, xmm0, dword ptr [rip + int_240660]
	vxorps xmm0, xmm0, xmm0
	test dil, dil
	je .L1757c0
	vmovaps xmm0, xmm1
.L1757c0:
	mov rdi, r15
	lea rsi, [rbp - 112]
	push 1
	pop rdx
	mov eax, GAME_CODE_2243A40
	call rax
	mov ecx, dword ptr [rbp - 44]
	test ecx, ecx
	jne .L1757ef
	mov rax, qword ptr [rip + esp_shared_data]
	mov rdx, qword ptr [rbp - 160]
	and qword ptr [rax + rdx + 202800], 0
.L1757ef:
	xor eax, eax
	test ecx, ecx
	setg al
	add dword ptr [rbp - 80], eax
.L1757f9:
	mov r12d, dword ptr [rbp - 52]
	mov rbx, qword ptr [rbp - 64]
.L175801:
	inc ebx
	jmp .L1753c4
.L175808:
	mov ecx, dword ptr [rip + esp_int_2f3abc]
	mov eax, 202800
	add rax, qword ptr [rip + esp_shared_data]
	mov ebx, dword ptr [rbp - 124]
	xor edi, edi
	mov edx, ecx
	sar edx, 31
	mov rsi, rax
	andn ecx, edx, ecx
	xor edx, edx
.L17582e:
	cmp rcx, rdi
	je .L17586d
	cmp qword ptr [rsi], 0
	je .L175864
	cmp rdi, r14
	jge .L175848
	cmp byte ptr [rbp + rdi - 288], 0
	je .L175864
.L175848:
	movsxd r8, edx
	mov r9, qword ptr [rsi + 16]
	inc edx
	imul r8, r8, 24
	mov qword ptr [rax + r8 + 16], r9
	vmovups xmm0, xmmword ptr [rsi]
	vmovups xmmword ptr [rax + r8], xmm0
.L175864:
	inc rdi
	add rsi, 24
	jmp .L17582e
.L17586d:
	mov eax, dword ptr [rbp - 80]
	mov dword ptr [rip + esp_int_2f3abc], edx
	mov dword ptr [rip + esp_int_2cecf0], eax
.L17587c:
	mov dword ptr [rip + esp_int_2ced00], ebx
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size render_esp_overlay, . - render_esp_overlay
.endif

// Fetches the data buffer and its size for skeleton drawing.
.ifndef FROM_C_get_bone_buffer
	.section .text.get_bone_buffer,"ax",@progbits
	.globl get_bone_buffer
	.type get_bone_buffer,@function
get_bone_buffer:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, qword ptr [rip + long_2f3aa0]
	and qword ptr [rdi + 16], 0
	vxorps xmm0, xmm0, xmm0
	mov rbx, rdi
	vmovups xmmword ptr [rdi], xmm0
	test r14, r14
	je .L1758f7
	lea rcx, [rbx + 8]
	mov rdi, r14
	mov esi, 768
	mov edx, 1536
	call get_texture_data_buffer
	mov qword ptr [rbx], rax
	test rax, rax
	je .L1758f7
	cmp dword ptr [rbx + 8], 6144
	ja .L1758f7
	mov rdi, r14
	mov esi, 768
	mov edx, 1536
	call find_texture_by_size
	mov qword ptr [rbx + 16], rax
.L1758f7:
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_bone_buffer, . - get_bone_buffer
.endif

// Finds a resource by hash in a game list and validates it.
.ifndef FROM_C_find_render_resource
	.section .text.find_render_resource,"ax",@progbits
	.globl find_render_resource
	.type find_render_resource,@function
find_render_resource:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, GAME_B570508
	call read_game_global_pointer
	movzx ecx, word ptr [GAME_B570510]
	mov edx, 300
	cmp cx, 300
	cmovb edx, ecx
	xor ebx, ebx
	xor esi, esi
	movzx ecx, dx
	lea rdx, [rax + 8]
.L17592f:
	test rax, rax
	je .L175957
	cmp rsi, rcx
	jae .L175959
	test rbx, rbx
	jne .L175959
	cmp dword ptr [rdx - 8], 1862763509
	jne .L17594c
	mov rbx, qword ptr [rdx]
	jmp .L17594e
.L17594c:
	xor ebx, ebx
.L17594e:
	inc rsi
	add rdx, 16
	jmp .L17592f
.L175957:
	xor ebx, ebx
.L175959:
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
	.size find_render_resource, . - find_render_resource
.endif

// Returns the flags for the chosen ESP style.
.ifndef FROM_C_get_esp_draw_flags
	.section .text.get_esp_draw_flags,"ax",@progbits
	.globl get_esp_draw_flags
	.type get_esp_draw_flags,@function
get_esp_draw_flags:
	mov eax, dword ptr [rip + esp_int_2cb418]
	xor ecx, ecx
	lea rdx, [rip + esp_data_2414a0]
	cmp eax, 4
	cmovb ecx, eax
	xor eax, eax
	cmp dword ptr [rip + esp_int_2f3aa8], 0
	movsxd rcx, ecx
	setne al
	shl eax, 3
	or eax, dword ptr [rdx + 4*rcx]
	ret
	.size get_esp_draw_flags, . - get_esp_draw_flags
.endif

// Returns a category bit for a ped, by type and relationship.
.ifndef FROM_C_classify_esp_ped
	.section .text.classify_esp_ped,"ax",@progbits
	.globl classify_esp_ped
	.type classify_esp_ped,@function
classify_esp_ped:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, qword ptr [rdi + 32]
	mov rbx, rsi
	mov rsi, rdi
	mov edi, GAME_82DE50
	call get_valid_model_data
	test r14, r14
	je .L1759df
	cmp dword ptr [r14 + 612], 4138141302
	jne .L1759e3
	test rax, rax
	je .L1759eb
	mov r14, qword ptr [rax + 80]
	test r14, r14
	jne .L1759ee
	mov r14, qword ptr [rax + 64]
	jmp .L1759ee
.L1759df:
	xor eax, eax
	jmp .L1759e6
.L1759e3:
	push 8
	pop rax
.L1759e6:
	pop rbx
	pop r14
	pop rbp
	ret
.L1759eb:
	xor r14d, r14d
.L1759ee:
	mov rdi, r14
	call is_valid_pointer
	mov ecx, eax
	push 1
	pop rax
	test rbx, rbx
	je .L1759e6
	test ecx, ecx
	je .L1759e6
	movzx edx, word ptr [rbx + 326]
	movzx eax, word ptr [r14 + 326]
	xor ecx, ecx
	cmp rdx, 299
	ja .L175a24
	movzx ecx, byte ptr [r14 + rdx + 20]
.L175a24:
	cmp ax, 299
	ja .L175a37
	mov al, byte ptr [rbx + rax + 20]
	dec al
	cmp al, 2
	setb dl
	jmp .L175a39
.L175a37:
	xor edx, edx
.L175a39:
	push 16
	pop rax
	cmp r14, rbx
	je .L1759e6
	lea esi, [rcx - 1]
	cmp esi, 2
	jb .L1759e6
	test dl, dl
	jne .L1759e6
	mov esi, dword ptr [r14 + 16]
	cmp esi, 2761840924
	sete al
	cmp esi, 2910555155
	sete dl
	xor edi, edi
	or dl, al
	movzx eax, dl
	shl eax, 2
	cmp ecx, 4
	setae dil
	xor edx, edx
	lea eax, [rax + 2*rdi]
	cmp esi, 2761840924
	je .L175a91
	cmp esi, 2910555155
	je .L175a91
	xor edx, edx
	cmp ecx, 4
	setb dl
.L175a91:
	or eax, edx
	jmp .L1759e6
	.size classify_esp_ped, . - classify_esp_ped
.endif

// Returns the chosen colour index, or one derived from flags.
.ifndef FROM_C_resolve_esp_color_choice
	.section .text.resolve_esp_color_choice,"ax",@progbits
	.globl resolve_esp_color_choice
	.type resolve_esp_color_choice,@function
resolve_esp_color_choice:
	mov eax, dword ptr [rip + esp_color_choice]
	dec eax
	cmp eax, 7
	jae .L175aa6
	ret
.L175aa6:
	test dil, 4
	jne .L175abe
	test dil, 2
	jne .L175ac2
	shl edi, 28
	sar edi, 31
	and edi, 3
	mov eax, edi
	ret
.L175abe:
	push 2
	jmp .L175ac4
.L175ac2:
	push 1
.L175ac4:
	pop rax
	ret
	.size resolve_esp_color_choice, . - resolve_esp_color_choice
.endif

// Chooses between a set colour index and the default.
.ifndef FROM_C_pick_outline_color_index
	.section .text.pick_outline_color_index,"ax",@progbits
	.globl pick_outline_color_index
	.type pick_outline_color_index,@function
pick_outline_color_index:
	lea edx, [rsi - 1]
	xor eax, eax
	lea ecx, [rdi - 1]
	cmp edx, 7
	cmovb eax, esi
	cmp ecx, 8
	cmovb eax, edi
	ret
	.size pick_outline_color_index, . - pick_outline_color_index
.endif

// Turns the game's outline effect on or off with a colour and strength.
.ifndef FROM_C_apply_entity_outline_effect
	.section .text.apply_entity_outline_effect,"ax",@progbits
	.globl apply_entity_outline_effect
	.type apply_entity_outline_effect,@function
apply_entity_outline_effect:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	xor r14d, r14d
	cmp qword ptr [rip + outline_effect_settings], 0
	mov ebx, edx
	mov r13d, esi
	mov r15d, edi
	je .L175c12
	cmp dword ptr [rip + esp_int_2f3adc], r15d
	je .L175c12
.L175c00:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L175c12:
	test r15d, r15d
	sete al
	test r13d, r13d
	sete cl
	or cl, al
	jne .L175c5f
	cmp dword ptr [rip + int_2f3a84], 0
	jne .L175c5c
	and qword ptr [rsp], 0
	push 1
	pop r13
	mov edi, NATIVE_IS_ANIMPOSTFX_STACKHASH_PLAYING
	mov edx, 214677083
	mov esi, r13d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	vmovss dword ptr [rbp - 44], xmm0
	call call_native_with_arguments
	vmovss xmm0, dword ptr [rbp - 44]
	test al, 1
	je .L175c5f
.L175c5c:
	xor r13d, r13d
.L175c5f:
	mov r12, qword ptr [rip + outline_effect_settings]
	test r12, r12
	sete al
	test r13d, r13d
	setne cl
	or cl, al
	jne .L175cfc
	and qword ptr [rsp], 0
	vmovss dword ptr [rbp - 44], xmm0
	push 1
	pop rsi
	mov edi, NATIVE_FORCE_FINISH_ANIMPOSTFX_STACKHASH
	mov edx, 2096560251
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	cmp dword ptr [rip + esp_int_2f3ad8], 0
	je .L175cc2
	and qword ptr [rsp], 0
	mov edi, NATIVE_DISABLE_ENTITYMASK
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
.L175cc2:
	lea rdi, [rbp - 56]
	mov r12, qword ptr [rip + outline_effect_settings]
	and qword ptr [rdi], 0
	call find_outline_effect_constants
	vmovss xmm0, dword ptr [rbp - 44]
	cmp r12, rax
	jne .L175cf1
	mov rax, qword ptr [rip + outline_effect_color_block]
	cmp rax, qword ptr [rbp - 56]
	je .L175e1b
.L175cf1:
	and qword ptr [rip + outline_effect_settings], 0
	xor r12d, r12d
.L175cfc:
	test r13d, r13d
	setne al
	test r12, r12
	sete r13b
	and r13b, al
	cmp r13b, 1
	jne .L175f11
	cmp qword ptr [rip + esp_shared_data], 0
	je .L175c00
	test r15d, r15d
	je .L175d37
	cmp byte ptr [GAME_C2D1F82], 0
	jne .L175c00
.L175d37:
	lea rdi, [rip + outline_effect_color_block]
	vmovss dword ptr [rbp - 44], xmm0
	call find_outline_effect_constants
	test rax, rax
	je .L175c00
	mov r12, rax
	mov rax, qword ptr [rip + outline_effect_color_block]
	cmp dword ptr [rax], 0
	jne .L175c00
	cmp dword ptr [rax + 4], 0
	jne .L175c00
	cmp dword ptr [rax + 12], 256
	jne .L175c00
	cmp dword ptr [rax + 16], 4278244607
	jne .L175c00
	vmovss xmm0, dword ptr [r12 + 1060]
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jne .L175c00
	jp .L175c00
	and qword ptr [rsp], 0
	xor r14d, r14d
	push 1
	pop rsi
	mov edi, NATIVE_IS_ANIMPOSTFX_STACKHASH_PLAYING
	mov edx, 2096560251
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	vmovss xmm0, dword ptr [rbp - 44]
	test al, 1
	jne .L175c00
	xor ecx, ecx
	lea rax, [rip + esp_data_243360]
	lea rdx, [rip + data_242ac8]
.L175de5:
	cmp rcx, 8
	je .L175ea1
	movzx edi, byte ptr [rcx + rax]
	xor esi, esi
	cmp rcx, 2
	sete sil
	inc rcx
	shl edi, 7
	vmovss xmm1, dword ptr [r12 + rdi + 36]
	vucomiss xmm1, dword ptr [rdx + 4*rsi]
	jne .L175e13
	jnp .L175de5
.L175e13:
	xor r14d, r14d
	jmp .L175c00
.L175e1b:
	mov ecx, dword ptr [rax + 16]
	cmp ecx, dword ptr [rip + outline_color_applied]
	jne .L175e2d
	mov dword ptr [rax + 16], 4278244607
.L175e2d:
	mov rax, qword ptr [rip + outline_effect_settings]
	vmovss xmm1, dword ptr [rax + 1060]
	vucomiss xmm1, dword ptr [rip + outline_width_applied]
	jne .L175e52
	jp .L175e52
	mov dword ptr [rax + 1060], 1065353216
.L175e52:
	xor ecx, ecx
	lea rdx, [rip + esp_data_243360]
	vxorps xmm2, xmm2, xmm2
	lea rsi, [rip + data_242ac8]
.L175e66:
	cmp rcx, 8
	je .L175cf1
	movzx edi, byte ptr [rcx + rdx]
	shl edi, 7
	vmovss xmm1, dword ptr [rax + rdi + 36]
	vucomiss xmm1, xmm2
	jne .L175e9c
	jp .L175e9c
	xor r8d, r8d
	cmp rcx, 2
	sete r8b
	vmovss xmm1, dword ptr [rsi + 4*r8]
	vmovss dword ptr [rax + rdi + 36], xmm1
.L175e9c:
	inc rcx
	jmp .L175e66
.L175ea1:
	xor ecx, ecx
	mov dword ptr [rip + esp_int_2f3adc], r15d
	mov qword ptr [rip + outline_effect_settings], r12
	mov dword ptr [rip + outline_color_applied], 4278244607
.L175ebb:
	cmp rcx, 8
	je .L175ed3
	movzx edx, byte ptr [rcx + rax]
	inc rcx
	shl edx, 7
	and dword ptr [r12 + rdx + 36], 0
	jmp .L175ebb
.L175ed3:
	xor eax, eax
	cmp byte ptr [GAME_C2D1F82], 0
	sete al
	mov dword ptr [rip + esp_int_2f3ad8], eax
	mov al, 1
	jne .L175f23
	and qword ptr [rsp], 0
	mov edi, NATIVE_ENABLE_ENTITYMASK
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	vmovss xmm0, dword ptr [rbp - 44]
	mov r12, qword ptr [rip + outline_effect_settings]
.L175f11:
	mov eax, r13d
	mov r14d, 0
	test r12, r12
	je .L175c00
.L175f23:
	push 1
	pop r14
	mov ecx, dword ptr [rip + outline_color_applied]
	cmp ebx, ecx
	jne .L175f4d
	vucomiss xmm0, dword ptr [rip + outline_width_applied]
	mov edi, eax
	not dil
	setnp dl
	sete sil
	and sil, dl
	test dil, sil
	jne .L175f96
.L175f4d:
	mov rdx, qword ptr [rip + outline_effect_color_block]
	cmp dword ptr [rdx + 16], ecx
	jne .L175f62
	mov dword ptr [rip + outline_color_applied], ebx
	mov dword ptr [rdx + 16], ebx
.L175f62:
	test al, al
	jne .L175f84
	vmovss xmm1, dword ptr [r12 + 1060]
	vucomiss xmm1, dword ptr [rip + outline_width_applied]
	jne .L175c00
	jp .L175c00
.L175f84:
	vmovss dword ptr [rip + outline_width_applied], xmm0
	vmovss dword ptr [r12 + 1060], xmm0
.L175f96:
	test al, al
	je .L175c00
	and qword ptr [rsp], 0
	push 1
	pop rsi
	mov edi, NATIVE_PLAY_ANIMPOSTFX_STACKHASH
	mov edx, 2096560251
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	xor r14d, r14d
	cmp qword ptr [rip + outline_effect_settings], 0
	setne r14b
	jmp .L175c00
	.size apply_entity_outline_effect, . - apply_entity_outline_effect
.endif

// Finds the shader constant block of the outline effect.
.ifndef FROM_C_find_outline_effect_constants
	.section .text.find_outline_effect_constants,"ax",@progbits
	.globl find_outline_effect_constants
	.type find_outline_effect_constants,@function
find_outline_effect_constants:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	mov edi, GAME_DC26A88
	call read_game_global_pointer
	movzx ebx, word ptr [GAME_DC26A90]
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	test eax, eax
	sete al
	cmp bx, 1025
	setae cl
	or cl, al
	jne .L1760b6
	movzx eax, bx
	mov qword ptr [rbp - 48], r14
	xor ebx, ebx
	xor r14d, r14d
	imul r13, rax, 48
.L176024:
	cmp r13, r14
	je .L1760b8
	mov r12, qword ptr [r15 + r14]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L176047
	cmp dword ptr [r12], 2096560251
	je .L17604d
.L176047:
	add r14, 48
	jmp .L176024
.L17604d:
	cmp dword ptr [r12 + 284], 13
	jne .L1760b6
	cmp dword ptr [r12 + 44], 7
	jne .L1760b6
	mov rbx, qword ptr [r12 + 288]
	mov r15, qword ptr [r12 + 48]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1760b6
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L1760b6
	cmp dword ptr [r15 + 112], 455927124
	jne .L1760b6
	cmp dword ptr [r15 + 168], 179841731
	jne .L1760b6
	cmp dword ptr [r15 + 232], 7
	jne .L1760b6
	mov rax, qword ptr [rbp - 48]
	add r15, 224
	mov qword ptr [rax], r15
	jmp .L1760b8
.L1760b6:
	xor ebx, ebx
.L1760b8:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_outline_effect_constants, . - find_outline_effect_constants
.endif
