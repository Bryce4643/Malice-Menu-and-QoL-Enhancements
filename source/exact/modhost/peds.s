// The exact code of modhost/peds.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Stores the game base used for changing people's poses.
.ifndef FROM_C_set_pose_base
	.section .text.set_pose_base,"ax",@progbits
	.globl set_pose_base
	.type set_pose_base,@function
set_pose_base:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + peds_long_2aa230], rdi
	mov byte ptr [rip + peds_byte_2aa238], 0
	pop rbp
	ret
	.size set_pose_base, . - set_pose_base
.endif

// Returns the stand-in for one of five pose function ids.
.ifndef FROM_C_get_pose_standin_by_id
	.section .text.get_pose_standin_by_id,"ax",@progbits
	.globl get_pose_standin_by_id
	.type get_pose_standin_by_id,@function
get_pose_standin_by_id:
	push rbp
	mov rbp, rsp
	add edi, -57
	cmp edi, 4
	ja .L59037
	lea rax, [rip + jpt_59008]
	movsxd rcx, dword ptr [rax + 4*rdi]
	add rcx, rax
	jmp rcx
	lea rax, [rip + inside_5903c]
	jmp .L59039
	lea rax, [rip + inside_5906c]
	jmp .L59039
	lea rax, [rip + inside_59054]
	jmp .L59039
	lea rax, [rip + inside_59060]
	jmp .L59039
	lea rax, [rip + inside_59048]
	jmp .L59039
.L59037:
	xor eax, eax
.L59039:
	pop rbp
	ret
	int3
	.globl inside_5903c
inside_5903c:
	lea rax, [rip + get_ped_bone_position_index]
	jmp inside_434d7
	.globl inside_59048
inside_59048:
	lea rax, [rip + standin_return_zero_e]
	jmp inside_434d7
	.globl inside_59054
inside_59054:
	lea rax, [rip + get_bone_parent_index]
	jmp inside_434d7
	.globl inside_59060
inside_59060:
	lea rax, [rip + refresh_ped_skeleton]
	jmp inside_434d7
	.globl inside_5906c
inside_5906c:
	lea rax, [rip + get_ped_skeleton_data]
	jmp inside_434d7
	.size get_pose_standin_by_id, . - get_pose_standin_by_id
.endif

// Tells whether a range lies inside the watched pose field.
.ifndef FROM_C_is_range_in_pose_field
	.section .text.is_range_in_pose_field,"ax",@progbits
	.globl is_range_in_pose_field
	.type is_range_in_pose_field,@function
is_range_in_pose_field:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rip + peds_long_2aa230]
	xor eax, eax
	test rcx, rcx
	je .L590ac
	cmp rsi, 24
	ja .L590ac
	lea rdx, [rcx + 81418048]
	cmp rdx, rdi
	ja .L590ac
	add rsi, rdi
	add rcx, 81418072
	cmp rsi, rcx
	setbe al
.L590ac:
	pop rbp
	ret
	.size is_range_in_pose_field, . - is_range_in_pose_field
.endif

// Adds a frame turn for pose changes once a mod hooked the pose function.
.ifndef FROM_C_start_pose_turn_if_hooked
	.section .text.start_pose_turn_if_hooked,"ax",@progbits
	.globl start_pose_turn_if_hooked
	.type start_pose_turn_if_hooked,@function
start_pose_turn_if_hooked:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + peds_byte_2aa238], 0
	jne .L59104
	cmp qword ptr [rip + peds_long_2aa230], 0
	je .L59104
	mov edi, 81418048
	call is_function_redirected
	test al, al
	jne .L590e3
	mov rax, qword ptr [rip + peds_long_2aa230]
	cmp byte ptr [rax + 81418048], -23
	jne .L59104
.L590e3:
	lea rdi, [rip + run_pose_turn]
	xor esi, esi
	call forward_two_argument_call
	mov byte ptr [rip + peds_byte_2aa238], al
	test al, al
	jne .L59104
	cmp byte ptr [rip + peds_byte_2aa239], 0
	je .L59106
.L59104:
	pop rbp
	ret
.L59106:
	mov byte ptr [rip + peds_byte_2aa239], 1
	lea rdi, [rip + aNoRoomForTheTu]
	xor eax, eax
	pop rbp
	jmp write_log_line_cc1cc
	.size start_pose_turn_if_hooked, . - start_pose_turn_if_hooked
.endif

// Every frame lets the mod pose nearby people and logs timing and counts.
.ifndef FROM_C_run_pose_turn
	.section .text.run_pose_turn,"ax",@progbits
	.globl run_pose_turn
	.type run_pose_turn,@function
run_pose_turn:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 520
	call get_main_thread_block
	mov rdi, rax
	call switch_thread_block_start
	test al, al
	je .L59543
	call are_bone_overrides_available
	lea rcx, [rip + data_15b0c2]
	lea rsi, [rip + aButThatIsNotPo]
	test al, al
	cmovne rsi, rcx
	lea rdi, [rip + aAModChangesPeo]
	xor eax, eax
	call write_log_line_cc1cc
	xor eax, eax
	mov qword ptr [rbp - 88], rax
	mov dword ptr [rbp - 48], 0
	mov dword ptr [rbp - 80], 0
	mov dword ptr [rbp - 52], 0
	xor eax, eax
	mov qword ptr [rbp - 96], rax
	xor ebx, ebx
	mov dword ptr [rbp - 56], 0
	xor r12d, r12d
	xor r13d, r13d
.L5919c:
	rdtsc
	mov r15, rdx
	shl r15, 32
	or r15, rax
	movsd xmm0, qword ptr [rip + peds_long_1ea190]
	mulsd xmm0, qword ptr [rip + peds_long_16d2b8]
	cvttsd2si rax, xmm0
	mov rcx, rax
	sar rcx, 63
	subsd xmm0, qword ptr [rip + peds_long_16d150]
	cvttsd2si rdx, xmm0
	and rdx, rcx
	or rdx, rax
	add rdx, r15
	mov qword ptr [rip + peds_long_2aa240], rdx
	call get_pose_report_value
	cmp edx, ebx
	mov dword ptr [rbp - 104], edx
	je .L59305
	cmp r12d, 2
	ja .L59305
	mov eax, r12d
	mov ecx, dword ptr [rbp - 56]
	inc ecx
	mov dword ptr [rbp - 56], ecx
	lea rdx, [rip + peds_data_19e0c4]
	cmp ecx, dword ptr [rdx + 4*rax]
	jne .L59305
	mov dword ptr [rbp - 44], r13d
	mov dword ptr [rbp - 100], r12d
	lea rdi, [rbp - 236]
	call get_pose_statistics
	xor ebx, ebx
	mov edx, 320
	lea rdi, [rbp - 560]
	xor esi, esi
	call memset
	cmp dword ptr [rbp - 228], 0
	je .L592d7
	xor r14d, r14d
	mov r12d, 1
	lea r13, [rbp - 208]
.L5925c:
	mov eax, r14d
	lea rdi, [rax + rbp]
	add rdi, -560
	mov esi, 320
	sub rsi, rax
	cmp r12, 1
	lea rcx, [rip + text_15e3f3]
	lea rax, [rip + data_15b0c2]
	cmove rcx, rax
	mov r8d, dword ptr [r13 - 16]
	mov r9d, dword ptr [r13 - 12]
	mov r10d, dword ptr [r13 - 8]
	mov r11d, dword ptr [r13 - 4]
	mov ebx, dword ptr [r13]
	sub rsp, 8
	lea rdx, [rip + aSPhaseUUValues]
	xor eax, eax
	push rbx
	push r11
	push r10
	call measure_text_length_import
	add rsp, 32
	mov ebx, dword ptr [rbp - 228]
	cmp r12, rbx
	jae .L592d7
	add r14d, eax
	js .L592d7
	inc r12
	add r13, 20
	cmp r14d, 320
	jl .L5925c
.L592d7:
	mov r12d, dword ptr [rbp - 100]
	inc r12d
	mov edx, dword ptr [rbp - 236]
	mov esi, dword ptr [rbp - 232]
	lea rdi, [rip + aTheFirstBodyHa]
	mov ecx, ebx
	lea r8, [rbp - 560]
	xor eax, eax
	call write_log_line_cc1cc
	mov r13d, dword ptr [rbp - 44]
.L59305:
	cmp qword ptr [rip + peds_long_2aa230], 0
	je .L59369
	mov edi, 81418048
	call is_function_redirected
	test al, al
	jne .L5932d
	mov rax, qword ptr [rip + peds_long_2aa230]
	cmp byte ptr [rax + 81418048], -23
	jne .L59369
.L5932d:
	mov edi, 81418048
	call find_redirect_target
	mov rdi, rax
	call find_current_caller_mod
	lea rbx, [rbp - 560]
	mov rdi, rbx
	mov esi, eax
	mov edx, 7
	call enter_mod_context
	lea rdi, [rip + call_pose_callback_within_time]
	call report_followed_ped_poses
	mov rdi, rbx
	call leave_mod_context
.L59369:
	call get_pose_report_value
	mov r14, rax
	mov ebx, edx
	test r14d, r14d
	je .L59505
	mov dword ptr [rbp - 44], r13d
	mov r13d, r12d
	rdtsc
	mov r12, rdx
	shl r12, 32
	or r12, rax
	sub r12, r15
	mov eax, dword ptr [rbp - 80]
	test eax, eax
	je .L594d5
	inc eax
	add qword ptr [rbp - 96], r12
	cmp eax, 300
	jae .L593b2
	mov dword ptr [rbp - 80], eax
	jmp .L594fe
.L593b2:
	rdtsc
	shl rdx, 32
	or rdx, rax
	sub rdx, qword ptr [rbp - 88]
	movq xmm0, rdx
.if GAME_VERSION == 1002
	.byte 0x66,0x0f,0x62,0x05,0xb4,0x1f,0x11,0x00
.else
	.byte 0x66,0x0f,0x62,0x05,0x74,0x20,0x11,0x00
.endif
	subpd xmm0, xmmword ptr [rip + block_16b100]
	haddpd xmm0, xmm0
	movapd xmmword ptr [rbp - 80], xmm0
	call get_mod_tick_count
	movapd xmm1, xmmword ptr [rbp - 80]
	sub eax, dword ptr [rbp - 48]
	inc eax
	xorps xmm0, xmm0
	cvtsi2sd xmm0, rax
	mulsd xmm0, qword ptr [rip + long_16d310]
	divsd xmm1, xmm0
	ucomisd xmm1, qword ptr [rip + peds_long_16d240]
	jbe .L59420
	movsd xmm0, qword ptr [rip + peds_long_16d058]
	ucomisd xmm0, xmm1
	jbe .L59420
	movsd qword ptr [rip + peds_long_1ea190], xmm1
.L59420:
	rdtsc
	mov r12, rdx
	mov r15, rax
	call get_mod_tick_count
	cmp dword ptr [rbp - 52], r14d
	jae .L594f7
	shl r12, 32
	or r15, r12
	sub eax, dword ptr [rbp - 48]
	xorps xmm0, xmm0
	cvtsi2sd xmm0, rax
	movsd xmm1, qword ptr [rbp - 96]
	movapd xmm2, xmmword ptr [rip + block_16b380]
	unpcklps xmm1, xmm2
	movapd xmm3, xmmword ptr [rip + block_16b100]
	subpd xmm1, xmm3
	haddpd xmm1, xmm1
	unpcklpd xmm1, xmm0
	sub r15, qword ptr [rbp - 88]
	movq xmm0, r15
	punpckldq xmm0, xmm2
	subpd xmm0, xmm3
	haddpd xmm0, xmm0
.if GAME_VERSION == 1002
	.byte 0x66,0x0f,0x3a,0x0d,0x05,0x54,0x25,0x11,0x00,0x02
.else
	.byte 0x66,0x0f,0x3a,0x0d,0x05,0x14,0x26,0x11,0x00,0x02
.endif
	divpd xmm1, xmm0
	movapd xmm0, xmm1
	unpckhpd xmm0, xmm1
	mulsd xmm1, xmm0
	movsd xmm2, qword ptr [rip + long_16d310]
	mulsd xmm1, xmm2
	cvttsd2si edx, xmm1
	mulsd xmm0, xmm2
	cvttsd2si ecx, xmm0
	mov dword ptr [rbp - 80], 0
	lea rdi, [rip + aPosingUPeopleD]
	mov esi, r14d
	xor eax, eax
	call write_log_line_cc1cc
	mov eax, r14d
	mov dword ptr [rbp - 52], r14d
	jmp .L594fe
.L594d5:
	rdtsc
	shl rdx, 32
	or rdx, rax
	mov qword ptr [rbp - 88], rdx
	mov dword ptr [rbp - 80], 1
	call get_mod_tick_count
	mov dword ptr [rbp - 48], eax
	mov qword ptr [rbp - 96], r12
	jmp .L594fe
.L594f7:
	mov dword ptr [rbp - 80], 0
.L594fe:
	mov r12d, r13d
	mov r13d, dword ptr [rbp - 44]
.L59505:
	test ebx, ebx
	je .L59531
	test r13d, r13d
	je .L59513
	inc r13d
	jmp .L59531
.L59513:
	mov rdx, r14
	shr rdx, 32
	lea rdi, [rip + aFirstPoseOfAMo]
	mov esi, r14d
	xor eax, eax
	call write_log_line_cc1cc
	mov r13d, 1
.L59531:
	xor edi, edi
	call give_mods_frame_turn
	test al, al
	mov ebx, dword ptr [rbp - 104]
	jne .L5919c
.L59543:
	add rsp, 520
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size run_pose_turn, . - run_pose_turn
.endif

// Unsure: hands a pose record to a callback and tells whether time remains.
.ifndef FROM_C_call_pose_callback_within_time
	.section .text.call_pose_callback_within_time,"ax",@progbits
	.globl call_pose_callback_within_time
	.type call_pose_callback_within_time,@function
call_pose_callback_within_time:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	cmp dword ptr [rdi + 8], 0
	je .L595a5
	mov eax, 4
	lea rcx, [rip + peds_data_2aa25a]
	xor edx, edx
.L59571:
	mov rsi, qword ptr [rdi + 24]
	movzx r8d, word ptr [rsi + rax]
	mov esi, dword ptr [rsi + rax - 4]
	mov dword ptr [rcx - 10], esi
	mov word ptr [rcx - 6], r8w
	mov dword ptr [rcx - 4], 0
	mov word ptr [rcx], 0
	inc rdx
	mov esi, dword ptr [rdi + 8]
	add rax, 10
	add rcx, 12
	cmp rdx, rsi
	jb .L59571
.L595a5:
	mov eax, 81418048
	add rax, qword ptr [rip + peds_long_2aa230]
	mov rcx, qword ptr [rdi]
	mov rdx, qword ptr [rdi + 16]
	lea r8, [rip + peds_data_2aa250]
	lea r9, [rip + peds_data_19e0d0]
	call rax
	rdtsc
	shl rdx, 32
	or rdx, rax
	cmp rdx, qword ptr [rip + peds_long_2aa240]
	setb al
	add rsp, 32
	pop rbp
	ret
	.size call_pose_callback_within_time, . - call_pose_callback_within_time
.endif

// Resolves a ped and passes a bone index to a skeleton query.
.ifndef FROM_C_get_ped_bone_position_index
	.section .text.get_ped_bone_position_index,"ax",@progbits
	.globl get_ped_bone_position_index
	.type get_ped_bone_position_index,@function
get_ped_bone_position_index:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov ebx, esi
	lea rsi, [rbp - 24]
	call read_handle_by_index
	mov ecx, eax
	mov eax, 4294967295
	test cl, cl
	je .L5960b
	lea rdi, [rbp - 24]
	mov esi, ebx
	call find_ped_bone_index
.L5960b:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size get_ped_bone_position_index, . - get_ped_bone_position_index
.endif

// Unsure: reads an entry of one of two skeleton tables for a bone index.
.ifndef FROM_C_get_bone_parent_index
	.section .text.get_bone_parent_index,"ax",@progbits
	.globl get_bone_parent_index
	.type get_bone_parent_index,@function
get_bone_parent_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, 4294967295
	test rdi, rdi
	je .L59679
	mov r14d, esi
	test esi, esi
	js .L59679
	mov r15, rdi
	call count_skeleton_bones
	cmp eax, r14d
	jbe .L59679
	mov eax, dword ptr [r15 + 464]
	cmp eax, r14d
	jle .L59658
	mov r15, qword ptr [r15 + 24]
	add r15, 64
	jmp .L5965f
.L59658:
	add r15, 408
.L5965f:
	mov rcx, qword ptr [r15]
	test rcx, rcx
	je .L59679
	xor edx, edx
	cmp eax, r14d
	cmovle edx, eax
	sub r14d, edx
	movsxd rax, r14d
	movsx ebx, word ptr [rcx + 2*rax]
.L59679:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_bone_parent_index, . - get_bone_parent_index
.endif

// Resolves a ped, optionally holds its pose and returns a skeleton value.
.ifndef FROM_C_refresh_ped_skeleton
	.section .text.refresh_ped_skeleton,"ax",@progbits
	.globl refresh_ped_skeleton
	.type refresh_ped_skeleton,@function
refresh_ped_skeleton:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rsi, [rbp - 16]
	call read_handle_by_index
	test al, al
	je .L596bd
	cmp byte ptr [rip + peds_byte_2aa238], 0
	je .L596b2
	lea rdi, [rbp - 16]
	mov esi, 5000
	call follow_ped_pose
.L596b2:
	lea rdi, [rbp - 16]
	call get_ped_skeleton_object
	jmp .L596bf
.L596bd:
	xor eax, eax
.L596bf:
	add rsp, 16
	pop rbp
	ret
	.size refresh_ped_skeleton, . - refresh_ped_skeleton
.endif

// Writes 16 bytes of a resolved ped, zeros if it cannot be found.
.ifndef FROM_C_get_ped_skeleton_data
	.section .text.get_ped_skeleton_data,"ax",@progbits
	.globl get_ped_skeleton_data
	.type get_ped_skeleton_data,@function
get_ped_skeleton_data:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rsi, rsi
	je .L596e2
	mov rbx, rsi
	call read_handle_by_index
	test al, al
	jne .L596e2
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
.L596e2:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_ped_skeleton_data, . - get_ped_skeleton_data
.endif

// Spawns a person at a position.
.ifndef FROM_C_spawnPed
	.section .text.spawnPed,"ax",@progbits
	.globl spawnPed
	.type spawnPed,@function
spawnPed:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	mov rsi, r9
	movsd xmm0, qword ptr [rdx]
	movsd xmm1, qword ptr [rdx + 8]
	mov rdi, rcx
	call spawn_third_model_kind
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	lea rax, [rip + write_log_line]
	jmp inside_434d7
	lea rax, [rip + return_minus_one_stub]
	jmp inside_434d7
	lea rax, [rip + return_one]
	jmp inside_434d7
	lea rax, [rip + forward_get_image_base]
	jmp inside_434d7
	lea rax, [rip + read_game_memory_for_mod]
	jmp inside_434d7
	lea rax, [rip + write_game_image_memory]
	jmp inside_434d7
	lea rax, [rip + export_add_phone_app]
	jmp inside_434d7
	lea rax, [rip + export_remove_phone_app]
	jmp inside_434d7
	lea rax, [rip + export_get_app_value]
	jmp inside_434d7
	lea rax, [rip + export_get_app_ids]
	jmp inside_434d7
	lea rax, [rip + export_app_ids_values]
	jmp inside_434d7
	lea rax, [rip + export_focused_app]
	jmp inside_434d7
	lea rax, [rip + export_item_index]
	jmp inside_434d7
	lea rax, [rip + export_is_phone_open]
	jmp inside_434d7
	lea rax, [rip + export_is_phone_open_again]
	jmp inside_434d7
	lea rax, [rip + register_event_callback]
	jmp inside_434d7
	lea rax, [rip + unregister_event_callback]
	jmp inside_434d7
	lea rax, [rip + export_queue_event]
	jmp inside_434d7
	lea rax, [rip + refuse_native_watch]
	jmp inside_434d7
	.size spawnPed, . - spawnPed
.endif

// Always returns -1.
.ifndef FROM_C_wardrobeItems
	.section .text.wardrobeItems,"ax",@progbits
	.globl wardrobeItems
	.type wardrobeItems,@function
wardrobeItems:
	push rbp
	mov rbp, rsp
	mov eax, 4294967295
	pop rbp
	ret
	int3
	lea rax, [rip + return_zero_sixth]
	jmp inside_434d7
	lea rax, [rip + return_zero_seventh]
	jmp inside_434d7
	lea rax, [rip + return_minus_one_weapon]
	jmp inside_434d7
	lea rax, [rip + return_zero_eighth]
	jmp inside_434d7
	lea rax, [rip + return_zero_ninth]
	jmp inside_434d7
	.size wardrobeItems, . - wardrobeItems
.endif

// Scans persons for clothing changes and sends ped_dressed.
.ifndef FROM_C_detect_dressed_peds
	.section .text.detect_dressed_peds,"ax",@progbits
	.globl detect_dressed_peds
	.type detect_dressed_peds,@function
detect_dressed_peds:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r14d, dword ptr [rip + peds_int_37dae0]
	lea rbx, [rip + peds_data_37daf0]
	mov rax, r14
	xor rax, 1
	mov dword ptr [rip + peds_int_37dae0], eax
	imul r13, rax, 12296
	lea rsi, [rip + peds_data_37bae0]
	xor r15d, r15d
	xor edi, edi
	mov edx, 512
	call list_catalogue_keys
	mov dword ptr [rip + peds_int_379ad4], r15d
	mov dword ptr [r13 + rbx + 12288], r15d
	test eax, eax
	jle .L7e927
	imul rdx, r14, 12296
	lea r12, [rbx + rdx]
	lea rcx, [rbx + r13]
	mov qword ptr [rbp - 72], rcx
	lea rcx, [rbx + r13]
	add rcx, 12288
	mov qword ptr [rbp - 64], rcx
	dec eax
	mov ecx, 511
	cmp eax, ecx
	cmovae eax, ecx
	lea rcx, [rdx + rbx]
	add rcx, 12288
	mov qword ptr [rbp - 56], rcx
	inc eax
	mov ebx, 2863311531
	xor r14d, r14d
	mov qword ptr [rbp - 80], rax
.L7e759:
	mov r13, r14
	shl r13, 4
	lea rax, [rip + peds_data_37bae0]
	lea rdi, [rax + r13]
	mov qword ptr [rbp - 48], rdi
	lea rsi, [rbp - 112]
	call get_ped_clothing_block
	xor ecx, ecx
	test al, al
	je .L7e7df
	mov eax, dword ptr [rbp - 104]
	test eax, eax
	je .L7e7df
	mov ecx, 2166136261
	xor edx, edx
	mov rsi, qword ptr [rbp - 112]
	xor edi, edi
.L7e792:
	mov r8d, edi
	imul r8, rbx
	shr r8, 33
	imul r9d, r8d, 120
	mov r10d, edx
	sub r10d, r9d
	shl r8d, 3
	mov r8, qword ptr [rsi + r8 + 360]
	mov r9, qword ptr [r8 + r10]
	mov r8d, 0
	test r9, r9
	je .L7e7c6
	mov r8d, dword ptr [r9 + 80]
.L7e7c6:
	xor r8d, ecx
	imul ecx, r8d, 16777619
	inc edi
	add edx, 40
	cmp eax, edi
	jne .L7e792
	cmp ecx, 1
	adc ecx, 0
.L7e7df:
	mov rsi, qword ptr [rbp - 64]
	movsxd rax, dword ptr [rsi]
	lea edx, [rax + 1]
	mov dword ptr [rsi], edx
	lea rax, [rax + 2*rax]
	mov r10, qword ptr [rbp - 48]
	movups xmm0, xmmword ptr [r10]
	mov rdx, qword ptr [rbp - 72]
	movups xmmword ptr [rdx + 8*rax], xmm0
	mov dword ptr [rdx + 8*rax + 16], ecx
	mov rax, qword ptr [rbp - 56]
	mov edi, dword ptr [rax]
	xor esi, esi
	test edi, edi
	jle .L7e856
	mov r8, qword ptr [r10]
	lea rax, [rip + peds_data_37bae0]
	mov r9, qword ptr [r13 + rax + 8]
.L7e81e:
	lea eax, [r15 + rsi]
	cdq
	idiv edi
	movsxd rax, edx
	lea rax, [rax + 2*rax]
	cmp qword ptr [r12 + 8*rax], r8
	jne .L7e839
	cmp qword ptr [r12 + 8*rax + 8], r9
	je .L7e843
.L7e839:
	inc esi
	cmp edi, esi
	jne .L7e81e
	xor esi, esi
	jmp .L7e856
.L7e843:
	cmp dword ptr [r12 + 8*rax + 16], ecx
	sete sil
	inc edx
	mov eax, edx
	cdq
	idiv edi
	mov r15d, edx
.L7e856:
	test ecx, ecx
	lea rdi, [rip + peds_data_379840]
	je .L7e8db
	test sil, sil
	jne .L7e8db
	cmp byte ptr [rip + peds_byte_383b00], 1
	jne .L7e8db
	mov rax, qword ptr [r10]
	lea rcx, [rip + peds_data_37bae0]
	mov rcx, qword ptr [r13 + rcx + 8]
	xor edx, edx
.L7e880:
	cmp qword ptr [rdi + 4*rdx], rax
	jne .L7e88d
	cmp qword ptr [rdi + 4*rdx + 8], rcx
	je .L7e89c
.L7e88d:
	add rdx, 4
	cmp rdx, 128
	jne .L7e880
	jmp .L7e8b8
.L7e89c:
	lea rax, [rip + peds_data_379a50]
	mov r13d, dword ptr [rdx + rax]
	call get_game_tick_time
	mov r10, qword ptr [rbp - 48]
	sub r13d, eax
	test r13d, r13d
	jg .L7e8db
.L7e8b8:
	movsxd rax, dword ptr [rip + peds_int_379ad4]
	lea ecx, [rax + 1]
	mov dword ptr [rip + peds_int_379ad4], ecx
	shl rax, 4
	movaps xmm0, xmmword ptr [r10]
	lea rcx, [rip + peds_data_379ae0]
	movaps xmmword ptr [rax + rcx], xmm0
.L7e8db:
	inc r14
	mov rax, qword ptr [rbp - 80]
	cmp r14, rax
	jne .L7e759
	mov ecx, dword ptr [rip + peds_int_379ad4]
	mov byte ptr [rip + peds_byte_383b00], 1
	test ecx, ecx
	je .L7e92e
	lea rdx, [rip + aCountD]
	lea rbx, [rbp - 112]
	mov esi, 24
	mov rdi, rbx
	xor eax, eax
	call measure_text_length_import
	lea rdi, [rip + aPedDressed]
	mov rsi, rbx
	call export_queue_event
	jmp .L7e92e
.L7e927:
	mov byte ptr [rip + peds_byte_383b00], 1
.L7e92e:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_7e93c
inside_7e93c:
	ret
	int3
	.size detect_dressed_peds, . - detect_dressed_peds
.endif

// Returns the items a person wears.
.ifndef FROM_C_pedWorn
	.section .text.pedWorn,"ax",@progbits
	.globl pedWorn
	.type pedWorn,@function
pedWorn:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 200
	movaps xmmword ptr [rbp - 64], xmm15
	movaps xmmword ptr [rbp - 80], xmm14
	movaps xmmword ptr [rbp - 96], xmm13
	movaps xmmword ptr [rbp - 112], xmm12
	movaps xmmword ptr [rbp - 128], xmm11
	movaps xmmword ptr [rbp - 144], xmm10
	movaps xmmword ptr [rbp - 160], xmm9
	movaps xmmword ptr [rbp - 176], xmm8
	movaps xmmword ptr [rbp - 192], xmm7
	movaps xmmword ptr [rbp - 208], xmm6
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 240], xmm0
	mov ebx, 4294967295
	test r8d, r8d
	js .L7ea44
	mov r14d, r8d
	mov r15, rdx
	test rdx, rdx
	jne .L7e9bb
	test r14d, r14d
	jne .L7ea44
.L7e9bb:
	lea rdi, [rbp - 240]
	lea rsi, [rbp - 224]
	call get_ped_clothing_block
	test al, al
	je .L7ea44
	mov ebx, dword ptr [rbp - 216]
	test r14d, r14d
	je .L7ea44
	test ebx, ebx
	je .L7ea44
	mov rax, qword ptr [rbp - 224]
	lea ecx, [rbx - 1]
	dec r14d
	cmp ecx, r14d
	cmovb r14d, ecx
	inc r14d
	xor ecx, ecx
	mov edx, 2863311531
	xor r8d, r8d
.L7ea02:
	mov r9d, r8d
	imul r9, rdx
	shr r9, 33
	imul r10d, r9d, 120
	mov r11d, ecx
	sub r11d, r10d
	shl r9d, 3
	mov r9, qword ptr [rax + r9 + 360]
	mov r9, qword ptr [r9 + r11]
	test r9, r9
	je .L7ea32
	mov r9, qword ptr [r9 + 80]
	jmp .L7ea35
.L7ea32:
	xor r9d, r9d
.L7ea35:
	mov qword ptr [r15 + 8*r8], r9
	inc r8
	add ecx, 40
	cmp r14, r8
	jne .L7ea02
.L7ea44:
	mov eax, ebx
	movaps xmm6, xmmword ptr [rbp - 208]
	movaps xmm7, xmmword ptr [rbp - 192]
	movaps xmm8, xmmword ptr [rbp - 176]
	movaps xmm9, xmmword ptr [rbp - 160]
	movaps xmm10, xmmword ptr [rbp - 144]
	movaps xmm11, xmmword ptr [rbp - 128]
	movaps xmm12, xmmword ptr [rbp - 112]
	movaps xmm13, xmmword ptr [rbp - 96]
	movaps xmm14, xmmword ptr [rbp - 80]
	movaps xmm15, xmmword ptr [rbp - 64]
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size pedWorn, . - pedWorn
.endif

// Returns the keys of the worn items.
.ifndef FROM_C_pedWornKeys
	.section .text.pedWornKeys,"ax",@progbits
	.globl pedWornKeys
	.type pedWornKeys,@function
pedWornKeys:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 248
	movaps xmmword ptr [rbp - 80], xmm15
	movaps xmmword ptr [rbp - 96], xmm14
	movaps xmmword ptr [rbp - 112], xmm13
	movaps xmmword ptr [rbp - 128], xmm12
	movaps xmmword ptr [rbp - 144], xmm11
	movaps xmmword ptr [rbp - 160], xmm10
	movaps xmmword ptr [rbp - 176], xmm9
	movaps xmmword ptr [rbp - 192], xmm8
	movaps xmmword ptr [rbp - 208], xmm7
	movaps xmmword ptr [rbp - 224], xmm6
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 288], xmm0
	mov ebx, 4294967295
	test r8d, r8d
	js .L7ec97
	mov r15, rdx
	mov r14, r8
	test rdx, rdx
	jne .L7eb1a
	test r14d, r14d
	jne .L7ec97
.L7eb1a:
	lea rdi, [rbp - 288]
	lea rsi, [rbp - 304]
	call get_ped_clothing_block
	test al, al
	je .L7ec97
	mov ebx, dword ptr [rbp - 296]
	test r14d, r14d
	je .L7ec97
	test ebx, ebx
	je .L7ec97
	mov qword ptr [rbp - 248], rbx
	lea eax, [rbx - 1]
	dec r14d
	cmp eax, r14d
	cmovb r14d, eax
	mov rdx, qword ptr [rbp - 304]
	inc r14d
	mov qword ptr [rbp - 264], r14
	xor r12d, r12d
	xor r14d, r14d
	mov qword ptr [rbp - 256], rdx
.L7eb7e:
	mov eax, r14d
	mov ecx, 2863311531
	imul rax, rcx
	shr rax, 33
	imul ecx, eax, 120
	mov ebx, r12d
	sub ebx, ecx
	shl eax, 3
	mov rcx, qword ptr [rdx + rax + 360]
	mov rcx, qword ptr [rcx + rbx]
	test rcx, rcx
	je .L7ebb0
	mov r13, qword ptr [rcx + 80]
	jmp .L7ebb3
.L7ebb0:
	xor r13d, r13d
.L7ebb3:
	mov rcx, r13
	shr rcx, 32
	mov dword ptr [r15], r13d
	mov dword ptr [r15 + 4], ecx
	xorps xmm0, xmm0
	movups xmmword ptr [r15 + 8], xmm0
	mov rax, qword ptr [rdx + rax + 360]
	mov qword ptr [rbp - 272], rax
	lea rdi, [rbp - 288]
	call get_vehicle_component_value
	xor ecx, ecx
	test r13d, r13d
	je .L7ec6a
	test rax, rax
	je .L7ec6a
	mov rcx, qword ptr [rbp - 272]
	mov rdx, qword ptr [rbx + rcx + 8]
	xor ecx, ecx
	cmp rdx, 65536
	jb .L7ec0a
	mov ecx, dword ptr [rdx + 4]
.L7ec0a:
	mov eax, dword ptr [rax + 612]
	test eax, eax
	setne dl
	cmp eax, 4138141302
	setne al
	and al, dl
	movzx edx, al
	lea rdi, [rbp - 236]
	mov esi, r13d
	call read_vehicle_vector_value
	mov byte ptr [rbp - 226], 15
	cmp dword ptr [rbp - 236], r13d
	sete al
	cmp byte ptr [rbp - 225], -1
	sete cl
	and cl, al
	cmp cl, 1
	jne .L7ec6a
	lea rax, [r15 + 8]
	mov edx, dword ptr [rbp - 228]
	mov dword ptr [rax + 8], edx
	mov rdx, qword ptr [rbp - 236]
	mov qword ptr [rax], rdx
.L7ec6a:
	movzx eax, cl
	mov dword ptr [r15 + 20], eax
	inc r14
	add r15, 24
	add r12d, 40
	cmp qword ptr [rbp - 264], r14
	mov rdx, qword ptr [rbp - 256]
	jne .L7eb7e
	mov rbx, qword ptr [rbp - 248]
.L7ec97:
	mov eax, ebx
	movaps xmm6, xmmword ptr [rbp - 224]
	movaps xmm7, xmmword ptr [rbp - 208]
	movaps xmm8, xmmword ptr [rbp - 192]
	movaps xmm9, xmmword ptr [rbp - 176]
	movaps xmm10, xmmword ptr [rbp - 160]
	movaps xmm11, xmmword ptr [rbp - 144]
	movaps xmm12, xmmword ptr [rbp - 128]
	movaps xmm13, xmmword ptr [rbp - 112]
	movaps xmm14, xmmword ptr [rbp - 96]
	movaps xmm15, xmmword ptr [rbp - 80]
	add rsp, 248
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size pedWornKeys, . - pedWornKeys
.endif

// Removes one worn item.
.ifndef FROM_C_pedWornRemove
	.section .text.pedWornRemove,"ax",@progbits
	.globl pedWornRemove
	.type pedWornRemove,@function
pedWornRemove:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 176
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 208], xmm0
	test edx, edx
	je .L7ed92
	mov ebx, edx
	xor r14d, r14d
	lea rdi, [rbp - 208]
	mov esi, edx
	xor edx, edx
	xor ecx, ecx
	call count_worn_items_matching
	test eax, eax
	jle .L7ed95
	lea r14, [rbp - 208]
	mov rdi, r14
	call resolve_handle_pair
	mov edi, eax
	mov esi, ebx
	xor edx, edx
	call set_vehicle_part_value
	mov rdi, r14
	mov esi, ebx
	xor edx, edx
	xor ecx, ecx
	call wait_until_items_removed
	mov r14d, eax
	jmp .L7ed95
.L7ed92:
	xor r14d, r14d
.L7ed95:
	mov eax, r14d
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size pedWornRemove, . - pedWornRemove
.endif

// Removes worn items of given categories.
.ifndef FROM_C_pedWornRemoveCategories
	.section .text.pedWornRemoveCategories,"ax",@progbits
	.globl pedWornRemoveCategories
	.type pedWornRemoveCategories,@function
pedWornRemoveCategories:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 440
	movaps xmmword ptr [rbp - 64], xmm15
	movaps xmmword ptr [rbp - 80], xmm14
	movaps xmmword ptr [rbp - 96], xmm13
	movaps xmmword ptr [rbp - 112], xmm12
	movaps xmmword ptr [rbp - 128], xmm11
	movaps xmmword ptr [rbp - 144], xmm10
	movaps xmmword ptr [rbp - 160], xmm9
	movaps xmmword ptr [rbp - 176], xmm8
	movaps xmmword ptr [rbp - 192], xmm7
	movaps xmmword ptr [rbp - 208], xmm6
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 224], xmm0
	xor r14d, r14d
	test rdx, rdx
	je .L7eeb4
	mov ebx, r8d
	lea eax, [rbx - 65]
	cmp eax, -64
	jb .L7eeb4
	mov eax, ebx
	shl rax, 2
	lea r15, [rbp - 480]
	mov rdi, r15
	mov rsi, rdx
	mov rdx, rax
	call memcpy_import
	lea rdi, [rbp - 224]
	xor r14d, r14d
	xor esi, esi
	mov rdx, r15
	mov ecx, ebx
	call count_worn_items_matching
	test eax, eax
	jle .L7eeb4
	lea r14, [rbp - 224]
	mov rdi, r14
	call resolve_handle_pair
	mov edi, eax
	mov rsi, r15
	mov edx, ebx
	xor ecx, ecx
	call apply_vehicle_data_buffer
	mov rdi, r14
	xor esi, esi
	mov rdx, r15
	mov ecx, ebx
	call wait_until_items_removed
	mov r14d, eax
.L7eeb4:
	mov eax, r14d
	movaps xmm6, xmmword ptr [rbp - 208]
	movaps xmm7, xmmword ptr [rbp - 192]
	movaps xmm8, xmmword ptr [rbp - 176]
	movaps xmm9, xmmword ptr [rbp - 160]
	movaps xmm10, xmmword ptr [rbp - 144]
	movaps xmm11, xmmword ptr [rbp - 128]
	movaps xmm12, xmmword ptr [rbp - 112]
	movaps xmm13, xmmword ptr [rbp - 96]
	movaps xmm14, xmmword ptr [rbp - 80]
	movaps xmm15, xmmword ptr [rbp - 64]
	add rsp, 440
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size pedWornRemoveCategories, . - pedWornRemoveCategories
.endif

// Puts an item on a person.
.ifndef FROM_C_pedWornEquip
	.section .text.pedWornEquip,"ax",@progbits
	.globl pedWornEquip
	.type pedWornEquip,@function
pedWornEquip:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 248
	movaps xmmword ptr [rbp - 64], xmm15
	movaps xmmword ptr [rbp - 80], xmm14
	movaps xmmword ptr [rbp - 96], xmm13
	movaps xmmword ptr [rbp - 112], xmm12
	movaps xmmword ptr [rbp - 128], xmm11
	movaps xmmword ptr [rbp - 144], xmm10
	movaps xmmword ptr [rbp - 160], xmm9
	movaps xmmword ptr [rbp - 176], xmm8
	movaps xmmword ptr [rbp - 192], xmm7
	movaps xmmword ptr [rbp - 208], xmm6
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 240], xmm0
	test rdx, rdx
	je .L7efa8
	mov eax, dword ptr [rdx + 8]
	mov dword ptr [rbp - 216], eax
	mov rsi, qword ptr [rdx]
	mov qword ptr [rbp - 224], rsi
	mov eax, 4294967295
	test esi, esi
	je .L7ef9f
	cmp byte ptr [rbp - 213], -1
	jne .L7ef9f
	lea rdi, [rbp - 240]
	xor edx, edx
	xor ecx, ecx
	call count_worn_items_matching
	test eax, eax
	je .L7effb
.L7ef9f:
	xor ebx, ebx
	test eax, eax
	setg bl
	jmp .L7efaa
.L7efa8:
	xor ebx, ebx
.L7efaa:
	mov eax, ebx
	movaps xmm6, xmmword ptr [rbp - 208]
	movaps xmm7, xmmword ptr [rbp - 192]
	movaps xmm8, xmmword ptr [rbp - 176]
	movaps xmm9, xmmword ptr [rbp - 160]
	movaps xmm10, xmmword ptr [rbp - 144]
	movaps xmm11, xmmword ptr [rbp - 128]
	movaps xmm12, xmmword ptr [rbp - 112]
	movaps xmm13, xmmword ptr [rbp - 96]
	movaps xmm14, xmmword ptr [rbp - 80]
	movaps xmm15, xmmword ptr [rbp - 64]
	add rsp, 248
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
.L7effb:
	lea rdi, [rbp - 224]
	call apply_vehicle_vector_value
	test al, al
	jne .L7f01d
	lea rdi, [rbp - 224]
	call test_vehicle_at_position
	xor ebx, ebx
	test al, al
	je .L7efaa
.L7f01d:
	lea rdi, [rbp - 224]
	call apply_vehicle_vector_value
	test al, al
	jne .L7f058
	mov r15d, 361
	xor ebx, ebx
	lea r14, [rbp - 224]
.L7f03c:
	dec r15d
	je .L7efaa
	xor edi, edi
	call give_mods_frame_turn
	mov rdi, r14
	call apply_vehicle_vector_value
	test al, al
	je .L7f03c
.L7f058:
	mov rax, qword ptr [rbp - 224]
	mov ecx, dword ptr [rbp - 216]
	lea r14, [rbp - 240]
	movaps xmm0, xmmword ptr [r14]
	lea rsi, [rbp - 288]
	movaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rax
	mov qword ptr [rsi + 24], rcx
	mov qword ptr [rsi + 32], 1
	mov qword ptr [rsi + 40], 0
	movabs rdi, 3740241104100763062
	mov edx, 5
	call call_game_native
	mov r15d, 60
	xor ebx, ebx
.L7f0ae:
	mov esi, dword ptr [rbp - 224]
	mov rdi, r14
	xor edx, edx
	xor ecx, ecx
	call count_worn_items_matching
	test eax, eax
	jg .L7f0d5
	xor edi, edi
	call give_mods_frame_turn
	dec r15d
	jne .L7f0ae
	jmp .L7efaa
.L7f0d5:
	mov ebx, 1
	jmp .L7efaa
	int3
	.size pedWornEquip, . - pedWornEquip
.endif

// Saves a person's outfit and returns its number.
.ifndef FROM_C_outfitSave
	.section .text.outfitSave,"ax",@progbits
	.globl outfitSave
	.type outfitSave,@function
outfitSave:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 208
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 208], xmm0
	xor ebx, ebx
	call is_on_script_thread
	test al, al
	je .L7f1ea
	lea rdi, [rbp - 208]
	call is_entity_vehicle_component
	test al, al
	je .L7f1ea
	lea rsi, [rbp - 240]
	mov qword ptr [rsi], 0
	movabs rdi, -880314984151648591
	xor edx, edx
	call call_game_native
	mov rbx, qword ptr [rax]
	test ebx, ebx
	je .L7f1e8
	movzx eax, bx
	cmp eax, 65535
	je .L7f1e8
	mov r14d, ebx
	movaps xmm0, xmmword ptr [rbp - 208]
	lea rsi, [rbp - 240]
	movaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], r14
	mov qword ptr [rsi + 24], 0
	movabs rdi, -5400812000451524864
	mov edx, 3
	call call_game_native
	cmp byte ptr [rax], 0
	jne .L7f1ea
	lea rsi, [rbp - 240]
	mov qword ptr [rsi], r14
	mov qword ptr [rsi + 8], 0
	movabs rdi, -8250662380760959950
	mov edx, 1
	call call_game_native
.L7f1e8:
	xor ebx, ebx
.L7f1ea:
	mov eax, ebx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 208
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	lea rax, [rip + release_outfit_start]
	jmp inside_434d7
	.size outfitSave, . - outfitSave
.endif

// Puts a saved outfit on a person.
.ifndef FROM_C_outfitApply
	.section .text.outfitApply,"ax",@progbits
	.globl outfitApply
	.type outfitApply,@function
outfitApply:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	mov rdi, qword ptr [rcx]
	mov rsi, qword ptr [rcx + 8]
	call apply_outfit_to_person
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size outfitApply, . - outfitApply
.endif

// Spawns a person wearing a saved outfit.
.ifndef FROM_C_spawnPedOutfit
	.section .text.spawnPedOutfit,"ax",@progbits
	.globl spawnPedOutfit
	.type spawnPedOutfit,@function
spawnPedOutfit:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 160
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov r14, qword ptr [rbp + 48]
	test r14, r14
	je .L7f358
	mov ebx, r9d
	movsd xmm0, qword ptr [rdx]
	movsd xmm1, qword ptr [rdx + 8]
	mov rdi, rcx
	mov rsi, r14
	call spawn_third_model_kind
	test eax, eax
	je .L7f358
	mov rdi, qword ptr [r14]
	mov rsi, qword ptr [r14 + 8]
	mov edx, ebx
	call apply_outfit_to_person
	jmp .L7f35a
.L7f358:
	xor eax, eax
.L7f35a:
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	lea rax, [rip + list_dressed_peds]
	jmp inside_434d7
	.size spawnPedOutfit, . - spawnPedOutfit
.endif

// Reads a body value of a person.
.ifndef FROM_C_pedBody
	.section .text.pedBody,"ax",@progbits
	.globl pedBody
	.type pedBody,@function
pedBody:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 184
	movaps xmmword ptr [rbp - 64], xmm15
	movaps xmmword ptr [rbp - 80], xmm14
	movaps xmmword ptr [rbp - 96], xmm13
	movaps xmmword ptr [rbp - 112], xmm12
	movaps xmmword ptr [rbp - 128], xmm11
	movaps xmmword ptr [rbp - 144], xmm10
	movaps xmmword ptr [rbp - 160], xmm9
	movaps xmmword ptr [rbp - 176], xmm8
	movaps xmmword ptr [rbp - 192], xmm7
	movaps xmmword ptr [rbp - 208], xmm6
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 224], xmm0
	mov ebx, 4294967295
	test r8d, r8d
	js .L7f442
	mov r14d, r8d
	mov r15, rdx
	test rdx, rdx
	jne .L7f425
	test r14d, r14d
	jne .L7f442
.L7f425:
	call is_on_script_thread
	test al, al
	je .L7f442
	lea rdi, [rbp - 224]
	mov rsi, r15
	mov edx, r14d
	call list_vehicle_extra_entries
	mov ebx, eax
.L7f442:
	mov eax, ebx
	movaps xmm6, xmmword ptr [rbp - 208]
	movaps xmm7, xmmword ptr [rbp - 192]
	movaps xmm8, xmmword ptr [rbp - 176]
	movaps xmm9, xmmword ptr [rbp - 160]
	movaps xmm10, xmmword ptr [rbp - 144]
	movaps xmm11, xmmword ptr [rbp - 128]
	movaps xmm12, xmmword ptr [rbp - 112]
	movaps xmm13, xmmword ptr [rbp - 96]
	movaps xmm14, xmmword ptr [rbp - 80]
	movaps xmm15, xmmword ptr [rbp - 64]
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size pedBody, . - pedBody
.endif

// Sets a body value of a person.
.ifndef FROM_C_pedBodySet
	.section .text.pedBodySet,"ax",@progbits
	.globl pedBodySet
	.type pedBodySet,@function
pedBodySet:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 192
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 224], xmm0
	xor ebx, ebx
	movss xmm0, dword ptr [rip + int_16c5b0]
	ucomiss xmm0, xmm2
	jb .L7f534
	mov r14d, edx
	test edx, edx
	je .L7f534
	ucomiss xmm2, dword ptr [rip + peds_int_16c8fc]
	jb .L7f534
	movss dword ptr [rbp - 196], xmm2
	call is_on_script_thread
	test al, al
	je .L7f534
	lea rdi, [rbp - 224]
	mov esi, r14d
	movss xmm0, dword ptr [rbp - 196]
	call set_vehicle_entry_value
	movzx ebx, al
.L7f534:
	mov eax, ebx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 192
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size pedBodySet, . - pedBodySet
.endif

// Fetches a person's clothing data and item count.
.ifndef FROM_C_get_ped_clothing_block
	.section .text.get_ped_clothing_block,"ax",@progbits
	.globl get_ped_clothing_block
	.type get_ped_clothing_block,@function
get_ped_clothing_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r15, rdi
	call is_on_script_thread
	test al, al
	je .L7f5e0
	mov rdi, r15
	call is_entity_vehicle_component
	xor r14d, r14d
	test al, al
	je .L7f5e3
	mov rdi, r15
	call resolve_handle_pair
	mov edi, eax
	call get_vehicle_by_handle
	mov qword ptr [rbx], rax
	test rax, rax
	je .L7f5c6
	mov r14d, dword ptr [rax + 352]
.L7f5c6:
	test rax, rax
	setne al
	mov dword ptr [rbx + 8], r14d
	cmp r14d, 513
	setb r14b
	and r14b, al
	jmp .L7f5e3
.L7f5e0:
	xor r14d, r14d
.L7f5e3:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_ped_clothing_block, . - get_ped_clothing_block
.endif

// Counts and collects worn items of given categories.
.ifndef FROM_C_count_worn_items_matching
	.section .text.count_worn_items_matching,"ax",@progbits
	.globl count_worn_items_matching
	.type count_worn_items_matching,@function
count_worn_items_matching:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov ebx, ecx
	mov r14, rdx
	mov r15d, esi
	lea rsi, [rbp - 40]
	call get_ped_clothing_block
	mov ecx, eax
	mov eax, 4294967295
	test cl, cl
	je .L7f6b7
	mov ecx, dword ptr [rbp - 32]
	test ecx, ecx
	je .L7f6b5
	mov rdx, qword ptr [rbp - 40]
	mov esi, ebx
	xor edi, edi
	mov r8d, 2863311531
	xor eax, eax
.L7f639:
	mov r9d, edi
	imul r9, r8
	shr r9, 33
	lea r10d, [8*r9]
	mov r10, qword ptr [r10 + rdx + 360]
	lea r9d, [r9 + 2*r9]
	mov r11d, edi
	sub r11d, r9d
	lea r9, [r11 + 4*r11]
	mov r9, qword ptr [r10 + 8*r9]
	test r9, r9
	je .L7f671
	mov r9, qword ptr [r9 + 80]
	jmp .L7f674
.L7f671:
	xor r9d, r9d
.L7f674:
	test r15d, r15d
	setne r10b
	cmp r9d, r15d
	sete r11b
	and r11b, r10b
	movzx r10d, r11b
	add eax, r10d
	test ebx, ebx
	jle .L7f6ad
	shr r9, 32
	xor r10d, r10d
.L7f697:
	xor r11d, r11d
	cmp dword ptr [r14 + 4*r10], r9d
	sete r11b
	add eax, r11d
	inc r10
	cmp rsi, r10
	jne .L7f697
.L7f6ad:
	inc edi
	cmp edi, ecx
	jne .L7f639
	jmp .L7f6b7
.L7f6b5:
	xor eax, eax
.L7f6b7:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size count_worn_items_matching, . - count_worn_items_matching
.endif

// Waits up to 60 tries until the items are gone.
.ifndef FROM_C_wait_until_items_removed
	.section .text.wait_until_items_removed,"ax",@progbits
	.globl wait_until_items_removed
	.type wait_until_items_removed,@function
wait_until_items_removed:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, ecx
	mov r14, rdx
	mov r15d, esi
	mov r12, rdi
	call count_worn_items_matching
	test eax, eax
	je .L7f719
	xor ecx, ecx
.L7f6e6:
	mov r13d, ecx
	xor edi, edi
	call give_mods_frame_turn
	cmp r13d, 59
	je .L7f70e
	mov rdi, r12
	mov esi, r15d
	mov rdx, r14
	mov ecx, ebx
	call count_worn_items_matching
	lea ecx, [r13 + 1]
	test eax, eax
	jne .L7f6e6
.L7f70e:
	xor eax, eax
	cmp r13d, 59
	setb al
	jmp .L7f71e
.L7f719:
	mov eax, 1
.L7f71e:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size wait_until_items_removed, . - wait_until_items_removed
.endif

// Returns on an empty id, else releases it.
.ifndef FROM_C_release_outfit_start
	.section .text.release_outfit_start,"ax",@progbits
	.globl release_outfit_start
	.type release_outfit_start,@function
release_outfit_start:
	test edi, edi
	.byte 0x74,0x49
	.size release_outfit_start, . - release_outfit_start
.endif

// Calls the game to free an outfit number.
.ifndef FROM_C_release_saved_outfit
	.section .text.release_saved_outfit,"ax",@progbits
	.globl release_saved_outfit
	.type release_saved_outfit,@function
release_saved_outfit:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov ebx, edi
	movzx eax, bx
	cmp eax, 65535
	je .L7f774
	call is_on_script_thread
	test al, al
	je .L7f774
	mov eax, ebx
	lea rsi, [rbp - 32]
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 8], 0
	movabs rdi, -8250662380760959950
	mov edx, 1
	call call_game_native
.L7f774:
	add rsp, 24
	pop rbx
	pop rbp
	.globl inside_7f77a
inside_7f77a:
	ret
	.size release_saved_outfit, . - release_saved_outfit
.endif

// Waits for an outfit to load and applies it.
.ifndef FROM_C_apply_outfit_to_person
	.section .text.apply_outfit_to_person,"ax",@progbits
	.globl apply_outfit_to_person
	.type apply_outfit_to_person,@function
apply_outfit_to_person:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov qword ptr [rbp - 64], rdi
	mov qword ptr [rbp - 56], rsi
	xor r14d, r14d
	test edx, edx
	je .L7f8cd
	mov r15d, edx
	movzx eax, r15w
	cmp eax, 65535
	je .L7f8cd
	call is_on_script_thread
	test al, al
	je .L7f8cd
	lea rdi, [rbp - 64]
	call is_entity_vehicle_component
	test al, al
	je .L7f8cd
	lea rdi, [rbp - 64]
	call remember_recently_dressed_person
	mov edi, r15d
	call start_game_task_by_id
	test al, al
	mov eax, 300
	mov r12d, 60
	cmovne r12d, eax
	mov eax, r15d
	lea r14, [rbp - 112]
	mov qword ptr [r14], rax
	xor r15d, r15d
	mov qword ptr [r14 + 8], r15
	movabs rdi, -5791453697440579657
	mov rsi, r14
	mov edx, 1
	call call_game_native
	mov r13, qword ptr [rax]
	mov ebx, dword ptr [rax + 8]
	mov qword ptr [r14], r13
	mov qword ptr [r14 + 8], rbx
	mov qword ptr [r14 + 16], r15
	lea rsi, [rbp - 112]
	movabs rdi, -236192786899577381
	mov edx, 2
	call call_game_native
	cmp byte ptr [rax], 0
	jne .L7f889
	inc r12d
	xor r14d, r14d
	lea r15, [rbp - 112]
.L7f851:
	dec r12d
	je .L7f8cd
	xor edi, edi
	call give_mods_frame_turn
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], rbx
	mov qword ptr [rbp - 96], 0
	movabs rdi, -236192786899577381
	mov rsi, r15
	mov edx, 2
	call call_game_native
	cmp byte ptr [rax], 0
	je .L7f851
.L7f889:
	lea r14, [rbp - 64]
	mov rdi, r14
	call remember_recently_dressed_person
	movaps xmm0, xmmword ptr [r14]
	lea rsi, [rbp - 112]
	movaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], r13
	mov qword ptr [rsi + 24], rbx
	xorps xmm0, xmm0
	movaps xmmword ptr [rsi + 32], xmm0
	movabs rdi, 3740241104100763062
	mov edx, 5
	call call_game_native
	xor r14d, r14d
	cmp byte ptr [rax], 0
	setne r14b
.L7f8cd:
	mov eax, r14d
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_outfit_to_person, . - apply_outfit_to_person
.endif

// Notes a person as just dressed for three seconds.
.ifndef FROM_C_remember_recently_dressed_person
	.section .text.remember_recently_dressed_person,"ax",@progbits
	.globl remember_recently_dressed_person
	.type remember_recently_dressed_person,@function
remember_recently_dressed_person:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rcx, qword ptr [rdi]
	mov rdx, qword ptr [rdi + 8]
	lea rsi, [rip + peds_data_379848]
	xor eax, eax
.L7f8f5:
	cmp qword ptr [rsi - 8], rcx
	jne .L7f900
	cmp qword ptr [rsi], rdx
	je .L7f929
.L7f900:
	inc rax
	add rsi, 16
	cmp rax, 32
	jne .L7f8f5
	mov eax, dword ptr [rip + peds_int_379a40]
	lea ecx, [rax + 1]
	mov dword ptr [rip + peds_int_379a40], ecx
	lea ecx, [rax + 31]
	test eax, eax
	cmovns ecx, eax
	and ecx, -32
	sub eax, ecx
.L7f929:
	movsxd rbx, eax
	mov rax, rbx
	shl rax, 4
	lea rcx, [rip + peds_data_379840]
	movups xmm0, xmmword ptr [rdi]
	movups xmmword ptr [rax + rcx], xmm0
	call get_game_tick_time
	add eax, 3000
	lea rcx, [rip + peds_data_379a50]
	mov dword ptr [rcx + 4*rbx], eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size remember_recently_dressed_person, . - remember_recently_dressed_person
.endif

// Copies the list of persons seen by the dressing scan.
.ifndef FROM_C_list_dressed_peds
	.section .text.list_dressed_peds,"ax",@progbits
	.globl list_dressed_peds
	.type list_dressed_peds,@function
list_dressed_peds:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, 4294967295
	test esi, esi
	js .L7f9ca
	mov r15d, esi
	mov r14, rdi
	test rdi, rdi
	jne .L7f97f
	test r15d, r15d
	jne .L7f9ca
.L7f97f:
	call is_on_script_thread
	test al, al
	je .L7f9ca
	lea rsi, [rbp - 32]
	lea rdx, [rbp - 28]
	xor edi, edi
	call get_catalogue_data_and_count
	test al, al
	je .L7f9ca
	mov byte ptr [rip + byte_379ad0], 1
	mov ebx, dword ptr [rip + peds_int_379ad4]
	cmp r15d, ebx
	cmovge r15d, ebx
	test r15d, r15d
	jle .L7f9ca
	mov edx, r15d
	shl rdx, 4
	lea rsi, [rip + peds_data_379ae0]
	mov rdi, r14
	call memcpy_import
.L7f9ca:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	lea rax, [rip + phoneThreads]
	jmp inside_434d7
	lea rax, [rip + phoneMessages]
	jmp inside_434d7
	lea rax, [rip + phoneMessageState]
	jmp inside_434d7
	lea rax, [rip + phoneContacts]
	jmp inside_434d7
	lea rax, [rip + phoneSims]
	jmp inside_434d7
	lea rax, [rip + phoneSimThreads]
	jmp inside_434d7
	lea rax, [rip + phoneCall]
	jmp inside_434d7
	lea rax, [rip + list_game_entries_checked]
	jmp inside_434d7
	lea rax, [rip + set_game_switch]
	jmp inside_434d7
	.size list_dressed_peds, . - list_dressed_peds
.endif

// Unsure: only forwards to the helper at the ped bone code.
.ifndef FROM_C_forward_ped_bone_check
	.section .text.forward_ped_bone_check,"ax",@progbits
	.globl forward_ped_bone_check
	.type forward_ped_bone_check,@function
forward_ped_bone_check:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp are_bone_overrides_available
	.size forward_ped_bone_check, . - forward_ped_bone_check
.endif

// Script function that sets a rotation override on a ped bone.
.ifndef FROM_C_pedBoneRotationSet
	.section .text.pedBoneRotationSet,"ax",@progbits
	.globl pedBoneRotationSet
	.type pedBoneRotationSet,@function
pedBoneRotationSet:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 216
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov ebx, edx
	movss xmm1, dword ptr [rbp + 48]
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 240], xmm0
	movss dword ptr [rbp - 196], xmm2
	movss dword ptr [rbp - 212], xmm2
	movss dword ptr [rbp - 200], xmm3
	movss dword ptr [rbp - 208], xmm3
	movss dword ptr [rbp - 204], xmm1
	call is_on_script_thread
	mov ecx, eax
	movss xmm1, dword ptr [rbp + 48]
	subss xmm1, xmm1
	xor eax, eax
	xorps xmm0, xmm0
	ucomiss xmm1, xmm0
	jne .L836ae
	jp .L836ae
	movss xmm1, dword ptr [rbp - 200]
	subss xmm1, xmm1
	ucomiss xmm1, xmm0
	jne .L836ae
	jp .L836ae
	movss xmm1, dword ptr [rbp - 196]
	subss xmm1, xmm1
	ucomiss xmm1, xmm0
	jne .L836ae
	jp .L836ae
	test cl, cl
	je .L836ae
	lea rdi, [rbp - 240]
	lea rcx, [rbp - 212]
	mov esi, ebx
	mov edx, 1
	xor r8d, r8d
	xor r9d, r9d
	call set_ped_bone_override
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	sete al
.L836ae:
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 216
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size pedBoneRotationSet, . - pedBoneRotationSet
.endif

// Script function that clears a ped bone rotation override.
.ifndef FROM_C_pedBoneRotationClear
	.section .text.pedBoneRotationClear,"ax",@progbits
	.globl pedBoneRotationClear
	.type pedBoneRotationClear,@function
pedBoneRotationClear:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 200
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov ebx, edx
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 224], xmm0
	call is_on_script_thread
	test al, al
	je .L8377c
	lea rcx, [rbp - 196]
	mov dword ptr [rcx], ebx
	xor eax, eax
	test ebx, ebx
	cmove rcx, rax
	lea rsi, [rbp - 224]
	xor edi, edi
	xor edx, edx
	mov r8d, 1
	call clear_ped_bone_overrides_fb6d0
.L8377c:
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size pedBoneRotationClear, . - pedBoneRotationClear
.endif

// Script function that sets a full transform override on a ped bone.
.ifndef FROM_C_pedBoneTransformSet
	.section .text.pedBoneTransformSet,"ax",@progbits
	.globl pedBoneTransformSet
	.type pedBoneTransformSet,@function
pedBoneTransformSet:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 232
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	movaps xmmword ptr [rbp - 240], xmm2
	mov ebx, edx
	movss xmm5, dword ptr [rbp + 56]
	movss xmm0, dword ptr [rbp + 72]
	movss xmm1, dword ptr [rbp + 64]
	movss xmm6, dword ptr [rbp + 48]
	movups xmm4, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 256], xmm4
	movss dword ptr [rbp - 216], xmm2
	movss dword ptr [rbp - 212], xmm3
	movss dword ptr [rbp - 208], xmm6
	movss dword ptr [rbp - 204], xmm5
	movss dword ptr [rbp - 200], xmm1
	movss dword ptr [rbp - 196], xmm0
	call is_on_script_thread
	mov ecx, eax
	movaps xmm1, xmmword ptr [rbp - 240]
	andps xmm1, xmmword ptr [rip + block_16bde0]
	xor eax, eax
	movss xmm0, dword ptr [rip + int_16c594]
	ucomiss xmm0, xmm1
	jb .L8392a
	test cl, cl
	je .L8392a
	movss xmm2, dword ptr [rbp + 56]
	ucomiss xmm2, dword ptr [rip + int_16c900]
	jb .L8392a
	movss xmm1, dword ptr [rip + int_16c7a8]
	ucomiss xmm1, xmm2
	jb .L8392a
	xor eax, eax
	movaps xmm2, xmmword ptr [rip + block_16bde0]
	movss xmm3, dword ptr [rip + int_16c900]
.L838c5:
	cmp rax, 2
	je .L838fe
	mov rcx, rax
	movss xmm4, dword ptr [rbp + 4*rax - 212]
	andps xmm4, xmm2
	ucomiss xmm0, xmm4
	jb .L838f6
	movss xmm4, dword ptr [rbp + 4*rcx - 200]
	ucomiss xmm4, xmm3
	jb .L838f6
	lea rax, [rcx + 1]
	ucomiss xmm1, xmm4
	jae .L838c5
.L838f6:
	xor eax, eax
	cmp rcx, 2
	jb .L8392a
.L838fe:
	lea rdi, [rbp - 256]
	lea r8, [rbp - 216]
	lea r9, [rbp - 204]
	mov esi, ebx
	mov edx, 6
	xor ecx, ecx
	call set_ped_bone_override
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	sete al
.L8392a:
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 232
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size pedBoneTransformSet, . - pedBoneTransformSet
.endif

// Script function that clears a ped bone transform override.
.ifndef FROM_C_pedBoneTransformClear
	.section .text.pedBoneTransformClear,"ax",@progbits
	.globl pedBoneTransformClear
	.type pedBoneTransformClear,@function
pedBoneTransformClear:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 200
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov ebx, edx
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 224], xmm0
	call is_on_script_thread
	test al, al
	je .L839f8
	lea rcx, [rbp - 196]
	mov dword ptr [rcx], ebx
	xor eax, eax
	test ebx, ebx
	cmove rcx, rax
	lea rsi, [rbp - 224]
	xor edi, edi
	xor edx, edx
	mov r8d, 6
	call clear_ped_bone_overrides_fb6d0
.L839f8:
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size pedBoneTransformClear, . - pedBoneTransformClear
.endif

// Script function that sets overrides on many ped bones at once.
.ifndef FROM_C_pedBonesSet
	.section .text.pedBonesSet,"ax",@progbits
	.globl pedBonesSet
	.type pedBonesSet,@function
pedBonesSet:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 248
	movaps xmmword ptr [rbp - 80], xmm15
	movaps xmmword ptr [rbp - 96], xmm14
	movaps xmmword ptr [rbp - 112], xmm13
	movaps xmmword ptr [rbp - 128], xmm12
	movaps xmmword ptr [rbp - 144], xmm11
	movaps xmmword ptr [rbp - 160], xmm10
	movaps xmmword ptr [rbp - 176], xmm9
	movaps xmmword ptr [rbp - 192], xmm8
	movaps xmmword ptr [rbp - 208], xmm7
	movaps xmmword ptr [rbp - 224], xmm6
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 304], xmm0
	xor r14d, r14d
	cmp r9d, 48
	jl .L83ce2
	mov rbx, rdx
	test rdx, rdx
	je .L83ce2
	mov r15d, r8d
	lea eax, [r15 - 1025]
	cmp eax, 4294966272
	jb .L83ce2
	mov r12d, r9d
	mov r14d, 4294967295
	call is_on_script_thread
	test al, al
	je .L83ce2
	call are_bone_overrides_available
	test al, al
	je .L83ce2
	mov eax, r12d
	mov qword ptr [rbp - 280], rax
	mov r12d, r15d
	xor r13d, r13d
	xor r14d, r14d
.L83b06:
	mov r15, r13
	imul r15, qword ptr [rbp - 280]
	movups xmm0, xmmword ptr [rbx + r15]
	movups xmm1, xmmword ptr [rbx + r15 + 16]
	movups xmm2, xmmword ptr [rbx + r15 + 32]
	movaps xmmword ptr [rbp - 272], xmm0
	movaps xmmword ptr [rbp - 240], xmm2
	movaps xmmword ptr [rbp - 256], xmm1
	mov ecx, dword ptr [rbp - 268]
	mov edx, ecx
	and edx, 1
	mov eax, ecx
	shl eax, 30
	sar eax, 31
	and eax, 6
	or eax, edx
	mov dword ptr [rbp - 228], 0
	test cl, 4
	jne .L83bb0
	xor ecx, ecx
	test al, al
	je .L83bdd
	test al, 1
	jne .L83bf8
.L83b6c:
	cmp al, 1
	jne .L83c3a
.L83b74:
	mov esi, dword ptr [rbp - 272]
	movzx edx, al
	lea rdi, [rbp - 304]
	lea rcx, [rbp - 264]
	lea r8, [rbp - 252]
	lea r9, [rbp - 240]
	call set_ped_bone_override
	cmp eax, 4
	je .L83cdc
	xor ecx, ecx
	test eax, eax
	sete cl
	jmp .L83bdd
.L83bb0:
	test al, al
	movzx eax, al
	mov ecx, 7
	cmove eax, ecx
	movzx r8d, al
	xor edi, edi
	lea rsi, [rbp - 304]
	xor edx, edx
	lea rcx, [rbp - 272]
	call clear_ped_bone_overrides_fb6d0
	mov ecx, 1
.L83bdd:
	add r15, rbx
	add r14d, ecx
	mov dword ptr [r15 + 44], ecx
	inc r13
	cmp r13, r12
	jne .L83b06
	jmp .L83ce2
.L83bf8:
	movss xmm0, dword ptr [rbp - 264]
	subss xmm0, xmm0
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jne .L83bdd
	jp .L83bdd
	movss xmm0, dword ptr [rbp - 260]
	subss xmm0, xmm0
	ucomiss xmm0, xmm1
	jne .L83bdd
	jp .L83bdd
	movss xmm0, dword ptr [rbp - 256]
	subss xmm0, xmm0
	ucomiss xmm0, xmm1
	jne .L83bdd
	jnp .L83b6c
	jmp .L83bdd
.L83c3a:
	movss xmm0, dword ptr [rbp - 252]
	andps xmm0, xmmword ptr [rip + block_16bde0]
	movss xmm1, dword ptr [rip + int_16c594]
	ucomiss xmm1, xmm0
	jb .L83bdd
	movss xmm0, dword ptr [rbp - 240]
	ucomiss xmm0, dword ptr [rip + int_16c900]
	jb .L83bdd
	movss xmm1, dword ptr [rip + int_16c7a8]
	ucomiss xmm1, xmm0
	jb .L83bdd
	xor r8d, r8d
.L83c7f:
	cmp r8, 2
	je .L83b74
	mov rdx, r8
	movss xmm0, dword ptr [rbp + 4*r8 - 248]
	andps xmm0, xmmword ptr [rip + block_16bde0]
	movss xmm1, dword ptr [rip + int_16c594]
	ucomiss xmm1, xmm0
	jb .L83ccd
	movss xmm0, dword ptr [rbp + 4*rdx - 236]
	ucomiss xmm0, dword ptr [rip + int_16c900]
	jb .L83ccd
	lea r8, [rdx + 1]
	movss xmm1, dword ptr [rip + int_16c7a8]
	ucomiss xmm1, xmm0
	jae .L83c7f
.L83ccd:
	cmp rdx, 2
	jae .L83b74
	jmp .L83bdd
.L83cdc:
	mov r14d, 4294967295
.L83ce2:
	mov eax, r14d
	movaps xmm6, xmmword ptr [rbp - 224]
	movaps xmm7, xmmword ptr [rbp - 208]
	movaps xmm8, xmmword ptr [rbp - 192]
	movaps xmm9, xmmword ptr [rbp - 176]
	movaps xmm10, xmmword ptr [rbp - 160]
	movaps xmm11, xmmword ptr [rbp - 144]
	movaps xmm12, xmmword ptr [rbp - 128]
	movaps xmm13, xmmword ptr [rbp - 112]
	movaps xmm14, xmmword ptr [rbp - 96]
	movaps xmm15, xmmword ptr [rbp - 80]
	add rsp, 248
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size pedBonesSet, . - pedBonesSet
.endif

// Builds a bone override record, finds the bone index and applies it.
.ifndef FROM_C_set_ped_bone_override
	.section .text.set_ped_bone_override,"ax",@progbits
	.globl set_ped_bone_override
	.type set_ped_bone_override,@function
set_ped_bone_override:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov r13d, edx
	mov r14d, esi
	mov r12, rdi
	mov dword ptr [rbp - 56], esi
	mov byte ptr [rbp - 136], r13b
	mov byte ptr [rbp - 135], 0
	movss xmm0, dword ptr [rip + int_16c594]
	movups xmmword ptr [rbp - 132], xmm0
	mov eax, 1065353216
	mov dword ptr [rbp - 116], eax
	mov qword ptr [rbp - 112], 0
	mov dword ptr [rbp - 104], 0
	movsd xmm0, qword ptr [rip + block_16b8d0]
	movsd qword ptr [rbp - 100], xmm0
	mov dword ptr [rbp - 92], eax
	test r13b, 1
	je .L83ebc
	mov r15, rcx
	movss xmm0, dword ptr [rcx]
	mulss xmm0, dword ptr [rip + int_16ca34]
	movss dword ptr [rbp - 80], xmm0
	mov qword ptr [rbp - 88], r9
	mov rbx, r8
	call import_thunk_math_1e0
	movaps xmmword ptr [rbp - 176], xmm0
	movss xmm0, dword ptr [rbp - 80]
	call import_thunk_math_268
	movaps xmmword ptr [rbp - 160], xmm0
	movss xmm0, dword ptr [r15 + 4]
	mulss xmm0, dword ptr [rip + int_16ca34]
	movss dword ptr [rbp - 80], xmm0
	call import_thunk_math_1e0
	movss dword ptr [rbp - 52], xmm0
	movss xmm0, dword ptr [rbp - 80]
	call import_thunk_math_268
	movss dword ptr [rbp - 48], xmm0
	movss xmm0, dword ptr [rip + int_16ca34]
	mulss xmm0, dword ptr [r15 + 8]
	movss dword ptr [rbp - 44], xmm0
	call import_thunk_math_1e0
	movaps xmmword ptr [rbp - 80], xmm0
	movss xmm0, dword ptr [rbp - 44]
	call import_thunk_math_268
	mov r8, rbx
	mov r9, qword ptr [rbp - 88]
	movaps xmm6, xmmword ptr [rbp - 160]
	movaps xmm1, xmm6
	movss xmm7, dword ptr [rbp - 52]
	mulss xmm1, xmm7
	movaps xmm5, xmmword ptr [rbp - 176]
	movaps xmm2, xmm5
	movss xmm8, dword ptr [rbp - 48]
	mulss xmm2, xmm8
	movaps xmm3, xmmword ptr [rip + block_16c1e0]
	movaps xmm4, xmm1
	xorps xmm4, xmm3
	mulss xmm5, xmm7
	mulss xmm6, xmm8
	xorps xmm3, xmm6
	insertps xmm1, xmm2, 16
	insertps xmm2, xmm0, 16
	insertps xmm2, xmm6, 32
	shufps xmm2, xmm2, 100
	insertps xmm0, xmm4, 16
	insertps xmm0, dword ptr [rbp - 80], 32
	movaps xmm4, xmm0
	insertps xmm4, xmm3, 48
	mulps xmm4, xmm2
	shufps xmm1, xmm5, 4
	shufps xmm0, xmm0, 138
	mulps xmm0, xmm1
	addps xmm0, xmm4
	movups xmmword ptr [rbp - 128], xmm0
.L83ebc:
	test r13b, 6
	je .L83ee1
	lea rax, [rbp - 112]
	mov ecx, dword ptr [r8 + 8]
	mov dword ptr [rax + 8], ecx
	mov rcx, qword ptr [r8]
	mov qword ptr [rax], rcx
	mov ecx, dword ptr [r9 + 8]
	mov dword ptr [rax + 20], ecx
	mov rcx, qword ptr [r9]
	mov qword ptr [rax + 12], rcx
.L83ee1:
	mov rdi, r12
	mov esi, r14d
	call find_ped_bone_index
	cmp eax, -1
	je .L83f0d
	lea rcx, [rbp - 56]
	lea r8, [rbp - 136]
	xor edi, edi
	mov rsi, r12
	mov edx, eax
	xor r9d, r9d
	call set_ped_bone_override_fb1c0
	jmp .L83f12
.L83f0d:
	mov eax, 2
.L83f12:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	cmp dword ptr [rip + int_383c70], 0
	je inside_841a7
	.size set_ped_bone_override, . - set_ped_bone_override
.endif

// Built-in that keeps a rotation override on a ped bone.
.ifndef FROM_C__PED_BONE_SET_ROTATION
	.section .text._PED_BONE_SET_ROTATION,"ax",@progbits
	.globl _PED_BONE_SET_ROTATION
	.type _PED_BONE_SET_ROTATION,@function
_PED_BONE_SET_ROTATION:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 96
	mov rbx, rdi
	cmp dword ptr [rdi + 4], 7
	jb .L9d43e
	mov rax, qword ptr [rbx + 16]
	mov rcx, qword ptr [rbx + 24]
	mov rdx, rcx
	or rdx, rax
	je .L9d43e
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 48], rcx
	call are_bone_overrides_available
	test al, al
	je .L9d43e
	mov r14d, dword ptr [rbx + 32]
	movss xmm2, dword ptr [rbx + 40]
	movss dword ptr [rbp - 68], xmm2
	movss xmm1, dword ptr [rbx + 48]
	movss dword ptr [rbp - 64], xmm1
	movss xmm0, dword ptr [rbx + 56]
	movss dword ptr [rbp - 60], xmm0
	test r14d, r14d
	js .L9d43e
	subss xmm2, xmm2
	xorps xmm3, xmm3
	ucomiss xmm2, xmm3
	jne .L9d43e
	jp .L9d43e
	subss xmm1, xmm1
	ucomiss xmm1, xmm3
	jne .L9d43e
	jp .L9d43e
	movss xmm2, dword ptr [rbx + 64]
	movss xmm1, dword ptr [rip + int_16c594]
	ucomiss xmm1, xmm2
	jb .L9d43e
	subss xmm0, xmm0
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jne .L9d43e
	jp .L9d43e
	ucomiss xmm2, xmm1
	jb .L9d43e
	movss dword ptr [rbp - 36], xmm2
	lea rsi, [rbp - 56]
	mov rdi, -1
	call count_ped_bone_overrides
	test eax, eax
	jne .L9d39b
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 48]
	mov edx, 20
	lea rsi, [rip + peds_data_3b6fb0]
.L9d376:
	cmp byte ptr [rdx + rsi], 0
	je .L9d38e
	cmp qword ptr [rdx + rsi - 20], rax
	jne .L9d38e
	cmp qword ptr [rdx + rsi - 12], rcx
	jne .L9d38e
	mov byte ptr [rdx + rsi], 0
.L9d38e:
	add rdx, 72
	cmp rdx, 9236
	jne .L9d376
.L9d39b:
	lea rdi, [rbp - 56]
	mov esi, r14d
	call find_bone_override_slot
	test rax, rax
	je .L9d43e
	mov r15, rax
	movups xmm0, xmmword ptr [rax + 24]
	movups xmm1, xmmword ptr [rax + 40]
	movups xmm2, xmmword ptr [rax + 56]
	lea rsi, [rbp - 120]
	movaps xmmword ptr [rsi - 8], xmm0
	movaps xmmword ptr [rsi + 24], xmm2
	movaps xmmword ptr [rsi + 8], xmm1
	or byte ptr [rsi - 8], 1
	movss xmm0, dword ptr [rbp - 36]
	movss dword ptr [rsi - 4], xmm0
	lea rdi, [rbp - 68]
	call convert_euler_to_quaternion
	xor r12d, r12d
	movabs rdi, 6217592317710650929
	lea rsi, [rbp - 56]
	lea r8, [rbp - 128]
	mov edx, r14d
	xor ecx, ecx
	xor r9d, r9d
	call set_ped_bone_override_fb1c0
	test eax, eax
	jne .L9d435
	mov rax, r15
	add rax, 24
	movaps xmm0, xmmword ptr [rbp - 128]
	movaps xmm1, xmmword ptr [rbp - 112]
	movaps xmm2, xmmword ptr [rbp - 96]
	movups xmmword ptr [rax + 32], xmm2
	movups xmmword ptr [rax + 16], xmm1
	movups xmmword ptr [rax], xmm0
	mov byte ptr [r15 + 20], 1
	mov r12d, 1
.L9d435:
	mov qword ptr [rbx + 272], r12
	jmp .L9d449
.L9d43e:
	mov qword ptr [rbx + 272], 0
.L9d449:
	mov dword ptr [rbx + 8], 1
	xor eax, eax
	add rsp, 96
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size _PED_BONE_SET_ROTATION, . - _PED_BONE_SET_ROTATION
.endif

// Built-in that keeps an offset override on a ped bone.
.ifndef FROM_C__PED_BONE_SET_OFFSET
	.section .text._PED_BONE_SET_OFFSET,"ax",@progbits
	.globl _PED_BONE_SET_OFFSET
	.type _PED_BONE_SET_OFFSET,@function
_PED_BONE_SET_OFFSET:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 80
	mov rbx, rdi
	cmp dword ptr [rdi + 4], 7
	jb .L9d642
	mov rax, qword ptr [rbx + 16]
	mov rcx, qword ptr [rbx + 24]
	mov rdx, rcx
	or rdx, rax
	je .L9d642
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 56], rcx
	call are_bone_overrides_available
	test al, al
	je .L9d642
	mov r14d, dword ptr [rbx + 32]
	test r14d, r14d
	js .L9d642
	movss xmm2, dword ptr [rbx + 40]
	movaps xmm1, xmm2
	subss xmm1, xmm2
	xorps xmm0, xmm0
	ucomiss xmm1, xmm0
	jne .L9d642
	jp .L9d642
	movss xmm3, dword ptr [rbx + 48]
	movaps xmm1, xmm3
	subss xmm1, xmm3
	ucomiss xmm1, xmm0
	jne .L9d642
	jp .L9d642
	movss xmm4, dword ptr [rbx + 64]
	movss xmm0, dword ptr [rip + int_16c594]
	ucomiss xmm0, xmm4
	jb .L9d642
	movss xmm5, dword ptr [rbx + 56]
	movaps xmm1, xmm5
	subss xmm1, xmm5
	xorps xmm0, xmm0
	ucomiss xmm1, xmm0
	jne .L9d642
	jp .L9d642
	ucomiss xmm4, xmm0
	jb .L9d642
	movss dword ptr [rbp - 36], xmm5
	movss dword ptr [rbp - 40], xmm4
	movss dword ptr [rbp - 44], xmm3
	movss dword ptr [rbp - 48], xmm2
	lea rsi, [rbp - 64]
	mov rdi, -1
	call count_ped_bone_overrides
	test eax, eax
	jne .L9d588
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 56]
	mov edx, 20
	lea rsi, [rip + peds_data_3b6fb0]
.L9d563:
	cmp byte ptr [rdx + rsi], 0
	je .L9d57b
	cmp qword ptr [rdx + rsi - 20], rax
	jne .L9d57b
	cmp qword ptr [rdx + rsi - 12], rcx
	jne .L9d57b
	mov byte ptr [rdx + rsi], 0
.L9d57b:
	add rdx, 72
	cmp rdx, 9236
	jne .L9d563
.L9d588:
	lea rdi, [rbp - 64]
	mov esi, r14d
	call find_bone_override_slot
	test rax, rax
	je .L9d642
	mov r15, rax
	movups xmm0, xmmword ptr [rax + 24]
	movups xmm1, xmmword ptr [rax + 40]
	movups xmm2, xmmword ptr [rax + 56]
	lea r8, [rbp - 112]
	movaps xmmword ptr [r8], xmm0
	movaps xmmword ptr [r8 + 16], xmm1
	movaps xmmword ptr [r8 + 32], xmm2
	or byte ptr [r8], 2
	movss xmm0, dword ptr [rbp - 40]
	movss dword ptr [r8 + 4], xmm0
	movss xmm0, dword ptr [rbp - 48]
	movss dword ptr [r8 + 24], xmm0
	movss xmm0, dword ptr [rbp - 44]
	movss dword ptr [r8 + 28], xmm0
	movss xmm0, dword ptr [rbp - 36]
	movss dword ptr [r8 + 32], xmm0
	xor r12d, r12d
	movabs rdi, 6217592317710650929
	lea rsi, [rbp - 64]
	mov edx, r14d
	xor ecx, ecx
	xor r9d, r9d
	call set_ped_bone_override_fb1c0
	test eax, eax
	jne .L9d639
	mov rax, r15
	add rax, 24
	movaps xmm0, xmmword ptr [rbp - 112]
	movaps xmm1, xmmword ptr [rbp - 96]
	movaps xmm2, xmmword ptr [rbp - 80]
	movups xmmword ptr [rax + 32], xmm2
	movups xmmword ptr [rax + 16], xmm1
	movups xmmword ptr [rax], xmm0
	mov byte ptr [r15 + 20], 1
	mov r12d, 1
.L9d639:
	mov qword ptr [rbx + 272], r12
	jmp .L9d64d
.L9d642:
	mov qword ptr [rbx + 272], 0
.L9d64d:
	mov dword ptr [rbx + 8], 1
	xor eax, eax
	add rsp, 80
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size _PED_BONE_SET_OFFSET, . - _PED_BONE_SET_OFFSET
.endif

// Built-in that keeps a scale override on a ped bone.
.ifndef FROM_C__PED_BONE_SET_SCALE
	.section .text._PED_BONE_SET_SCALE,"ax",@progbits
	.globl _PED_BONE_SET_SCALE
	.type _PED_BONE_SET_SCALE,@function
_PED_BONE_SET_SCALE:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 80
	mov rbx, rdi
	cmp dword ptr [rdi + 4], 7
	jb .L9d846
	mov rax, qword ptr [rbx + 16]
	mov rcx, qword ptr [rbx + 24]
	mov rdx, rcx
	or rdx, rax
	je .L9d846
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 56], rcx
	call are_bone_overrides_available
	test al, al
	je .L9d846
	mov r14d, dword ptr [rbx + 32]
	test r14d, r14d
	js .L9d846
	movss xmm2, dword ptr [rbx + 40]
	movaps xmm1, xmm2
	subss xmm1, xmm2
	xorps xmm0, xmm0
	ucomiss xmm1, xmm0
	jne .L9d846
	jp .L9d846
	movss xmm3, dword ptr [rbx + 48]
	movaps xmm1, xmm3
	subss xmm1, xmm3
	ucomiss xmm1, xmm0
	jne .L9d846
	jp .L9d846
	movss xmm4, dword ptr [rbx + 64]
	movss xmm0, dword ptr [rip + int_16c594]
	ucomiss xmm0, xmm4
	jb .L9d846
	movss xmm5, dword ptr [rbx + 56]
	movaps xmm1, xmm5
	subss xmm1, xmm5
	xorps xmm0, xmm0
	ucomiss xmm1, xmm0
	jne .L9d846
	jp .L9d846
	ucomiss xmm4, xmm0
	jb .L9d846
	movss dword ptr [rbp - 36], xmm5
	movss dword ptr [rbp - 40], xmm4
	movss dword ptr [rbp - 44], xmm3
	movss dword ptr [rbp - 48], xmm2
	lea rsi, [rbp - 64]
	mov rdi, -1
	call count_ped_bone_overrides
	test eax, eax
	jne .L9d78c
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 56]
	mov edx, 20
	lea rsi, [rip + peds_data_3b6fb0]
.L9d767:
	cmp byte ptr [rdx + rsi], 0
	je .L9d77f
	cmp qword ptr [rdx + rsi - 20], rax
	jne .L9d77f
	cmp qword ptr [rdx + rsi - 12], rcx
	jne .L9d77f
	mov byte ptr [rdx + rsi], 0
.L9d77f:
	add rdx, 72
	cmp rdx, 9236
	jne .L9d767
.L9d78c:
	lea rdi, [rbp - 64]
	mov esi, r14d
	call find_bone_override_slot
	test rax, rax
	je .L9d846
	mov r15, rax
	movups xmm0, xmmword ptr [rax + 24]
	movups xmm1, xmmword ptr [rax + 40]
	movups xmm2, xmmword ptr [rax + 56]
	lea r8, [rbp - 112]
	movaps xmmword ptr [r8], xmm0
	movaps xmmword ptr [r8 + 32], xmm2
	movaps xmmword ptr [r8 + 16], xmm1
	or byte ptr [r8], 4
	movss xmm0, dword ptr [rbp - 40]
	movss dword ptr [r8 + 4], xmm0
	movss xmm0, dword ptr [rbp - 48]
	movss dword ptr [r8 + 36], xmm0
	movss xmm0, dword ptr [rbp - 44]
	movss dword ptr [r8 + 40], xmm0
	movss xmm0, dword ptr [rbp - 36]
	movss dword ptr [r8 + 44], xmm0
	xor r12d, r12d
	movabs rdi, 6217592317710650929
	lea rsi, [rbp - 64]
	mov edx, r14d
	xor ecx, ecx
	xor r9d, r9d
	call set_ped_bone_override_fb1c0
	test eax, eax
	jne .L9d83d
	mov rax, r15
	add rax, 24
	movaps xmm0, xmmword ptr [rbp - 112]
	movaps xmm1, xmmword ptr [rbp - 96]
	movaps xmm2, xmmword ptr [rbp - 80]
	movups xmmword ptr [rax + 32], xmm2
	movups xmmword ptr [rax + 16], xmm1
	movups xmmword ptr [rax], xmm0
	mov byte ptr [r15 + 20], 1
	mov r12d, 1
.L9d83d:
	mov qword ptr [rbx + 272], r12
	jmp .L9d851
.L9d846:
	mov qword ptr [rbx + 272], 0
.L9d851:
	mov dword ptr [rbx + 8], 1
	xor eax, eax
	add rsp, 80
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	cmp dword ptr [rdi + 4], 3
	.byte 0x73,0x04
	xor eax, eax
	.byte 0xeb,0x43
	.size _PED_BONE_SET_SCALE, . - _PED_BONE_SET_SCALE
.endif

// Built-in that clears one bone's override.
.ifndef FROM_C_clear_ped_bone_builtin
	.section .text.clear_ped_bone_builtin,"ax",@progbits
	.globl clear_ped_bone_builtin
	.type clear_ped_bone_builtin,@function
clear_ped_bone_builtin:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov rsi, qword ptr [rdi + 16]
	mov rbx, qword ptr [rdi + 24]
	mov rax, rbx
	or rax, rsi
	je .L9d8aa
	mov r14d, dword ptr [rdi + 32]
	test r14d, r14d
	js .L9d8aa
	mov rcx, rdi
	mov rdx, rsi
	mov r8, rbx
	mov r9d, r14d
	call clear_ped_bone_override
	test eax, eax
	je .L9d8c5
.L9d8aa:
	xor eax, eax
.L9d8ac:
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	.globl inside_9d8b4
inside_9d8b4:
	mov qword ptr [rdi + 272], rax
	mov dword ptr [rdi + 8], 1
	xor eax, eax
	ret
.L9d8c5:
	mov eax, 20
	lea rcx, [rip + peds_data_3b6fb0]
.L9d8d1:
	cmp byte ptr [rax + rcx], 0
	je .L9d8f0
	cmp qword ptr [rax + rcx - 20], rsi
	jne .L9d8f0
	cmp qword ptr [rax + rcx - 12], rbx
	jne .L9d8f0
	cmp dword ptr [rax + rcx - 4], r14d
	jne .L9d8f0
	mov byte ptr [rax + rcx], 0
.L9d8f0:
	add rax, 72
	cmp rax, 9236
	jne .L9d8d1
	mov eax, 1
	jmp .L9d8ac
	cmp dword ptr [rdi + 4], 2
	.byte 0x73,0x04
	xor eax, eax
	.byte 0xeb,0x66
	.size clear_ped_bone_builtin, . - clear_ped_bone_builtin
.endif

// Built-in that clears all bone overrides of a ped.
.ifndef FROM_C_clear_ped_bones_builtin
	.section .text.clear_ped_bones_builtin,"ax",@progbits
	.globl clear_ped_bones_builtin
	.type clear_ped_bones_builtin,@function
clear_ped_bones_builtin:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rsi, qword ptr [rdi + 16]
	mov rbx, qword ptr [rdi + 24]
	mov rax, rbx
	or rax, rsi
	je .L9d96b
	mov rcx, rdi
	mov rdx, rsi
	mov r8, rbx
	call clear_ped_bone_overrides
	mov eax, 20
	lea rcx, [rip + peds_data_3b6fb0]
.L9d940:
	cmp byte ptr [rax + rcx], 0
	je .L9d958
	cmp qword ptr [rax + rcx - 20], rsi
	jne .L9d958
	cmp qword ptr [rax + rcx - 12], rbx
	jne .L9d958
	mov byte ptr [rax + rcx], 0
.L9d958:
	add rax, 72
	cmp rax, 9236
	jne .L9d940
	mov eax, 1
	jmp .L9d96d
.L9d96b:
	xor eax, eax
.L9d96d:
	add rsp, 40
	pop rbx
	pop rbp
	.globl inside_9d973
inside_9d973:
	mov qword ptr [rdi + 272], rax
	mov dword ptr [rdi + 8], 1
	xor eax, eax
	ret
	.size clear_ped_bones_builtin, . - clear_ped_bones_builtin
.endif

// Built-in that returns how many bones of a ped are overridden.
.ifndef FROM_C__PED_BONE_OVERRIDE_COUNT
	.section .text._PED_BONE_OVERRIDE_COUNT,"ax",@progbits
	.globl _PED_BONE_OVERRIDE_COUNT
	.type _PED_BONE_OVERRIDE_COUNT,@function
_PED_BONE_OVERRIDE_COUNT:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rbx, rdi
	mov r15d, 4294967295
	cmp dword ptr [rdi + 4], 2
	jb .L9d9de
	mov rax, qword ptr [rbx + 16]
	mov rcx, qword ptr [rbx + 24]
	mov rdx, rcx
	or rdx, rax
	je .L9d9de
	lea rsi, [rbp - 40]
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 8], rcx
	mov rdi, -1
	call count_ped_bone_overrides
	mov r14d, eax
	test eax, eax
	jne .L9d9db
	lea rdi, [rbp - 40]
	call get_ped_bone_count_fb000
	test eax, eax
	je .L9d9de
.L9d9db:
	movsxd r15, r14d
.L9d9de:
	mov qword ptr [rbx + 272], r15
	mov dword ptr [rbx + 8], 1
	xor eax, eax
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size _PED_BONE_OVERRIDE_COUNT, . - _PED_BONE_OVERRIDE_COUNT
.endif

// Built-in that returns a ped's bone count.
.ifndef FROM_C__PED_BONE_COUNT
	.section .text._PED_BONE_COUNT,"ax",@progbits
	.globl _PED_BONE_COUNT
	.type _PED_BONE_COUNT,@function
_PED_BONE_COUNT:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, rdi
	cmp dword ptr [rdi + 4], 2
	jb .L9da2f
	mov rax, qword ptr [rbx + 16]
	mov rcx, qword ptr [rbx + 24]
	mov rdx, rcx
	or rdx, rax
	je .L9da2f
	lea rdi, [rbp - 24]
	mov qword ptr [rdi], rax
	mov qword ptr [rdi + 8], rcx
	call get_ped_bone_count_fb000
	test eax, eax
	jne .L9da34
.L9da2f:
	mov eax, 4294967295
.L9da34:
	mov eax, eax
	mov qword ptr [rbx + 272], rax
	mov dword ptr [rbx + 8], 1
	xor eax, eax
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size _PED_BONE_COUNT, . - _PED_BONE_COUNT
.endif

// Table function that applies one bone transform.
.ifndef FROM_C_set_ped_bone_table_entry
	.section .text.set_ped_bone_table_entry,"ax",@progbits
	.globl set_ped_bone_table_entry
	.type set_ped_bone_table_entry,@function
set_ped_bone_table_entry:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov rax, r8
	mov qword ptr [rsp + 32], r9
	mov dword ptr [rsp + 40], 1
	xor r8d, r8d
	mov r9, rax
	call apply_ped_bone_transform
	add rsp, 48
	pop rbp
	ret
	.size set_ped_bone_table_entry, . - set_ped_bone_table_entry
.endif

// Table function that clears all bone overrides of one owner.
.ifndef FROM_C_clear_all_bone_overrides
	.section .text.clear_all_bone_overrides,"ax",@progbits
	.globl clear_all_bone_overrides
	.type clear_all_bone_overrides,@function
clear_all_bone_overrides:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 184
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov ebx, 1
	test rcx, rcx
	je .L9daf9
	test rdx, rdx
	je .L9daf9
	lea rsi, [rbp - 208]
	mov qword ptr [rsi], rdx
	mov qword ptr [rsi + 8], 0
	xor ebx, ebx
	mov rdi, -1
	xor edx, edx
	xor ecx, ecx
	mov r8d, 7
	call clear_ped_bone_overrides_fb6d0
.L9daf9:
	mov eax, ebx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size clear_all_bone_overrides, . - clear_all_bone_overrides
.endif

// Unsure: clears bone overrides with handle minus one or zero.
.ifndef FROM_C_clear_bone_overrides_by_type
	.section .text.clear_bone_overrides_by_type,"ax",@progbits
	.globl clear_bone_overrides_by_type
	.type clear_bone_overrides_by_type,@function
clear_bone_overrides_by_type:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 168
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov ebx, 1
	test rcx, rcx
	je .L9dbb7
	lea rax, [rdx + 1]
	cmp rax, 2
	jb .L9dbb7
	xor ebx, ebx
	mov rdi, rdx
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	mov r8d, 7
	call clear_ped_bone_overrides_fb6d0
.L9dbb7:
	mov eax, ebx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size clear_bone_overrides_by_type, . - clear_bone_overrides_by_type
.endif

// Forwards to the ped check only when a pointer is given.
.ifndef FROM_C_check_bone_ped_if_set
	.section .text.check_bone_ped_if_set,"ax",@progbits
	.globl check_bone_ped_if_set
	.type check_bone_ped_if_set,@function
check_bone_ped_if_set:
	test rcx, rcx
	je inside_9dc9c
	.size check_bone_ped_if_set, . - check_bone_ped_if_set
.endif

// Returns whether the ped bone system answers.
.ifndef FROM_C_is_ped_bone_ready
	.section .text.is_ped_bone_ready,"ax",@progbits
	.globl is_ped_bone_ready
	.type is_ped_bone_ready,@function
is_ped_bone_ready:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	call are_bone_overrides_available
	movzx eax, al
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.globl inside_9dc9c
inside_9dc9c:
	xor eax, eax
	ret
	.size is_ped_bone_ready, . - is_ped_bone_ready
.endif

// Table function that applies a transform with an extra value.
.ifndef FROM_C_set_ped_bone_table_blended
	.section .text.set_ped_bone_table_blended,"ax",@progbits
	.globl set_ped_bone_table_blended
	.type set_ped_bone_table_blended,@function
set_ped_bone_table_blended:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov rax, qword ptr [rbp + 48]
	mov qword ptr [rsp + 32], rax
	mov dword ptr [rsp + 40], 1
	call apply_ped_bone_transform
	add rsp, 48
	pop rbp
	ret
	.size set_ped_bone_table_blended, . - set_ped_bone_table_blended
.endif

// Clears all overrides of one ped.
.ifndef FROM_C_clear_ped_bone_overrides
	.section .text.clear_ped_bone_overrides,"ax",@progbits
	.globl clear_ped_bone_overrides
	.type clear_ped_bone_overrides,@function
clear_ped_bone_overrides:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 184
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov ebx, 1
	test rcx, rcx
	je .L9dd45
	mov rax, r8
	or rax, rdx
	je .L9dd45
	lea rsi, [rbp - 208]
	mov qword ptr [rsi], rdx
	mov qword ptr [rsi + 8], r8
	xor ebx, ebx
	mov rdi, -1
	xor edx, edx
	xor ecx, ecx
	mov r8d, 7
	call clear_ped_bone_overrides_fb6d0
.L9dd45:
	mov eax, ebx
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size clear_ped_bone_overrides, . - clear_ped_bone_overrides
.endif

// Clears the override of one bone after checking its index.
.ifndef FROM_C_clear_ped_bone_override
	.section .text.clear_ped_bone_override,"ax",@progbits
	.globl clear_ped_bone_override
	.type clear_ped_bone_override,@function
clear_ped_bone_override:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 192
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov dword ptr [rbp - 196], r9d
	mov r14d, 1
	test rcx, rcx
	je .L9de4c
	mov rax, r8
	or rax, rdx
	je .L9de4c
	mov ebx, r9d
	mov qword ptr [rbp - 216], rdx
	mov qword ptr [rbp - 208], r8
	call is_on_script_thread
	test al, al
	je .L9de27
	lea rdi, [rbp - 216]
	call get_ped_bone_count_fb000
	dec eax
	mov r14d, 6
	cmp eax, ebx
	jb .L9de4c
.L9de27:
	xor r14d, r14d
	lea rsi, [rbp - 216]
	lea rdx, [rbp - 196]
	mov rdi, -1
	xor ecx, ecx
	mov r8d, 7
	call clear_ped_bone_overrides_fb6d0
.L9de4c:
	mov eax, r14d
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 192
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size clear_ped_bone_override, . - clear_ped_bone_override
.endif

// Forwards to the bone count getter when arguments are set.
.ifndef FROM_C_get_bone_count_if_valid
	.section .text.get_bone_count_if_valid,"ax",@progbits
	.globl get_bone_count_if_valid
	.type get_bone_count_if_valid,@function
get_bone_count_if_valid:
	mov rax, r8
	or rax, rdx
	mov eax, 1
	je inside_9df8b
	test rcx, rcx
	je inside_9df8b
	.size get_bone_count_if_valid, . - get_bone_count_if_valid
.endif

// Writes a ped's bone count.
.ifndef FROM_C_get_ped_bone_count
	.section .text.get_ped_bone_count,"ax",@progbits
	.globl get_ped_bone_count
	.type get_ped_bone_count,@function
get_ped_bone_count:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 184
	movaps xmmword ptr [rbp - 64], xmm15
	movaps xmmword ptr [rbp - 80], xmm14
	movaps xmmword ptr [rbp - 96], xmm13
	movaps xmmword ptr [rbp - 112], xmm12
	movaps xmmword ptr [rbp - 128], xmm11
	movaps xmmword ptr [rbp - 144], xmm10
	movaps xmmword ptr [rbp - 160], xmm9
	movaps xmmword ptr [rbp - 176], xmm8
	movaps xmmword ptr [rbp - 192], xmm7
	movaps xmmword ptr [rbp - 208], xmm6
	mov rbx, r9
	test r9, r9
	je .L9df3d
	mov r14, r8
	mov r15, rdx
	call is_on_script_thread
	test al, al
	je .L9df38
	lea rdi, [rbp - 224]
	mov qword ptr [rdi], r15
	mov qword ptr [rdi + 8], r14
	call get_ped_bone_count_fb000
	test eax, eax
	je .L9df38
	mov dword ptr [rbx], eax
	xor eax, eax
	jmp .L9df3d
.L9df38:
	mov eax, 6
.L9df3d:
	movaps xmm6, xmmword ptr [rbp - 208]
	movaps xmm7, xmmword ptr [rbp - 192]
	movaps xmm8, xmmword ptr [rbp - 176]
	movaps xmm9, xmmword ptr [rbp - 160]
	movaps xmm10, xmmword ptr [rbp - 144]
	movaps xmm11, xmmword ptr [rbp - 128]
	movaps xmm12, xmmword ptr [rbp - 112]
	movaps xmm13, xmmword ptr [rbp - 96]
	movaps xmm14, xmmword ptr [rbp - 80]
	movaps xmm15, xmmword ptr [rbp - 64]
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	.globl inside_9df8b
inside_9df8b:
	ret
	.size get_ped_bone_count, . - get_ped_bone_count
.endif

// Unsure: checks arguments and returns only an error code.
.ifndef FROM_C_reject_bone_batch_call
	.section .text.reject_bone_batch_call,"ax",@progbits
	.globl reject_bone_batch_call
	.type reject_bone_batch_call,@function
reject_bone_batch_call:
	push rbp
	mov rbp, rsp
	xor eax, eax
	or rdx, r8
	setne al
	cmp qword ptr [rbp + 48], 0
	lea eax, [rax + 4*rax + 1]
	mov edx, 1
	cmove eax, edx
	test rcx, rcx
	cmove eax, edx
	pop rbp
	ret
	.size reject_bone_batch_call, . - reject_bone_batch_call
.endif

// Validates rotation, offset and scale and applies them to a bone.
.ifndef FROM_C_apply_ped_bone_transform
	.section .text.apply_ped_bone_transform,"ax",@progbits
	.globl apply_ped_bone_transform
	.type apply_ped_bone_transform,@function
apply_ped_bone_transform:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 248
	movaps xmmword ptr [rbp - 80], xmm15
	movaps xmmword ptr [rbp - 96], xmm14
	movaps xmmword ptr [rbp - 112], xmm13
	movaps xmmword ptr [rbp - 128], xmm12
	movaps xmmword ptr [rbp - 144], xmm11
	movaps xmmword ptr [rbp - 160], xmm10
	movaps xmmword ptr [rbp - 176], xmm9
	movaps xmmword ptr [rbp - 192], xmm8
	movaps xmmword ptr [rbp - 208], xmm7
	movaps xmmword ptr [rbp - 224], xmm6
	mov ebx, 1
	test rcx, rcx
	je .L9e3ec
	mov r14, r9
	lea rax, [r9 + 1]
	cmp rax, 2
	jb .L9e3ec
	mov r15, r8
	mov r12, rdx
	mov rax, r8
	or rax, rdx
	je .L9e3ec
	mov r13, qword ptr [rbp + 48]
	test r13, r13
	je .L9e3ec
	mov eax, dword ptr [rbp + 56]
	lea ecx, [rax - 1]
	cmp ecx, 4095
	ja .L9e3ec
	mov r10d, eax
	lea rax, [8*r10]
	lea r11, [rax + 8*rax]
	xor eax, eax
	xorps xmm0, xmm0
	movss xmm1, dword ptr [rip + int_16c594]
	movabs rcx, 31536000000
.L9e07f:
	mov edx, dword ptr [r13 + rax + 8]
	cmp edx, 15
	ja .L9e3ec
	mov r8d, edx
	and r8d, 11
	je .L9e3ec
	mov r8d, edx
	and r8d, 8
	mov r9d, dword ptr [r13 + rax]
	lea r8, [2*r8 + 56]
	cmp r8, r9
	ja .L9e3ec
	movss xmm2, dword ptr [r13 + rax + 12]
	ucomiss xmm2, xmm0
	jb .L9e3ec
	ucomiss xmm1, xmm2
	jb .L9e3ec
	mov r8, qword ptr [r13 + rax + 48]
	cmp r8, rcx
	ja .L9e3ec
	test dl, 1
	je .L9e14b
	movss xmm3, dword ptr [r13 + rax + 16]
	subss xmm3, xmm3
	ucomiss xmm3, xmm0
	jne .L9e3ec
	jp .L9e3ec
	movss xmm3, dword ptr [r13 + rax + 20]
	subss xmm3, xmm3
	ucomiss xmm3, xmm0
	jne .L9e3ec
	jp .L9e3ec
	movss xmm3, dword ptr [r13 + rax + 24]
	subss xmm3, xmm3
	ucomiss xmm3, xmm0
	jne .L9e3ec
	jp .L9e3ec
	movss xmm3, dword ptr [r13 + rax + 28]
	subss xmm3, xmm3
	ucomiss xmm3, xmm0
	jne .L9e3ec
	jp .L9e3ec
.L9e14b:
	test dl, 2
	jne .L9e15a
	test dl, 8
	jne .L9e1a5
	jmp .L9e1f3
.L9e15a:
	movss xmm3, dword ptr [r13 + rax + 32]
	subss xmm3, xmm3
	ucomiss xmm3, xmm0
	jne .L9e3ec
	jp .L9e3ec
	movss xmm3, dword ptr [r13 + rax + 36]
	subss xmm3, xmm3
	ucomiss xmm3, xmm0
	jne .L9e3ec
	jp .L9e3ec
	movss xmm3, dword ptr [r13 + rax + 40]
	subss xmm3, xmm3
	test dl, 8
	je .L9e1e4
	ucomiss xmm3, xmm0
	jne .L9e1e4
	jp .L9e1e4
.L9e1a5:
	movss xmm3, dword ptr [r13 + rax + 56]
	subss xmm3, xmm3
	ucomiss xmm3, xmm0
	jne .L9e3ec
	jp .L9e3ec
	movss xmm3, dword ptr [r13 + rax + 60]
	subss xmm3, xmm3
	ucomiss xmm3, xmm0
	jne .L9e3ec
	jp .L9e3ec
	movss xmm3, dword ptr [r13 + rax + 64]
	subss xmm3, xmm3
.L9e1e4:
	ucomiss xmm3, xmm0
	jne .L9e3ec
	jp .L9e3ec
.L9e1f3:
	movss xmm3, dword ptr [r13 + 12]
	ucomiss xmm3, xmm2
	jne .L9e3ec
	jp .L9e3ec
	cmp qword ptr [r13 + 48], r8
	jne .L9e3ec
	xor edx, dword ptr [r13 + 8]
	test dl, 4
	jne .L9e3ec
	add rax, 72
	cmp r11, rax
	jne .L9e07f
	mov qword ptr [rbp - 288], r11
	mov qword ptr [rbp - 232], r10
	mov ebx, 7
	call is_on_script_thread
	test al, al
	je .L9e3ec
	call are_bone_overrides_available
	test al, al
	je .L9e3ec
	lea rdi, [rbp - 304]
	mov qword ptr [rdi], r12
	mov qword ptr [rdi + 8], r15
	call get_ped_bone_count_fb000
	xor ecx, ecx
	mov rdx, qword ptr [rbp - 232]
	mov r8, qword ptr [rbp - 288]
	mov ebx, 6
.L9e281:
	cmp dword ptr [r13 + rcx + 4], eax
	jae .L9e3ec
	add rcx, 72
	cmp r8, rcx
	jne .L9e281
	shl rdx, 3
	lea rax, [rdx + 8*rdx]
	mov qword ptr [rbp - 232], rax
	xor r12d, r12d
	xor r15d, r15d
.L9e2aa:
	mov r9, qword ptr [r13 + r15 + 48]
	cmp r9, 2147483647
	cmovg r9d, r12d
	mov edx, dword ptr [r13 + r15 + 4]
	mov byte ptr [rbp - 280], r12b
	mov eax, dword ptr [r13 + r15 + 8]
	mov ecx, eax
	and ecx, 4
	cmp ecx, 1
	mov ecx, 0
	adc cl, 1
	mov byte ptr [rbp - 279], cl
	movss xmm0, dword ptr [r13 + r15 + 12]
	movss dword ptr [rbp - 276], xmm0
	movaps xmm0, xmmword ptr [rip + peds_block_16b730]
	movups xmmword ptr [rbp - 272], xmm0
	lea rcx, [rbp - 256]
	mov dword ptr [rcx + 8], 0
	mov qword ptr [rcx], 0
	movsd xmm0, qword ptr [rip + block_16b8d0]
	movsd qword ptr [rbp - 244], xmm0
	mov dword ptr [rbp - 236], 1065353216
	mov ecx, 0
	test al, 1
	je .L9e34c
	mov byte ptr [rbp - 280], 1
	movups xmm0, xmmword ptr [r13 + r15 + 16]
	movups xmmword ptr [rbp - 272], xmm0
	mov cl, 1
.L9e34c:
	test al, 2
	je .L9e377
	or cl, 2
	mov byte ptr [rbp - 280], cl
	movsd xmm0, qword ptr [r13 + r15 + 32]
	movsd qword ptr [rbp - 256], xmm0
	movss xmm0, dword ptr [r13 + r15 + 40]
	movss dword ptr [rbp - 248], xmm0
.L9e377:
	test al, 8
	je .L9e3a2
	or cl, 4
	mov byte ptr [rbp - 280], cl
	movsd xmm0, qword ptr [r13 + r15 + 56]
	movsd qword ptr [rbp - 244], xmm0
	movss xmm0, dword ptr [r13 + r15 + 64]
	movss dword ptr [rbp - 236], xmm0
.L9e3a2:
	mov rdi, r14
	lea rsi, [rbp - 304]
	xor ecx, ecx
	lea r8, [rbp - 280]
	call set_ped_bone_override_fb1c0
	test eax, eax
	jne .L9e3d3
	add r15, 72
	cmp qword ptr [rbp - 232], r15
	jne .L9e2aa
	xor ebx, ebx
	jmp .L9e3ec
.L9e3d3:
	lea ecx, [rax - 1]
	cmp ecx, 2
	jb .L9e3ec
	cmp eax, 3
	jne .L9e3e7
	mov ebx, 1
	jmp .L9e3ec
.L9e3e7:
	mov ebx, 7
.L9e3ec:
	mov eax, ebx
	movaps xmm6, xmmword ptr [rbp - 224]
	movaps xmm7, xmmword ptr [rbp - 208]
	movaps xmm8, xmmword ptr [rbp - 192]
	movaps xmm9, xmmword ptr [rbp - 176]
	movaps xmm10, xmmword ptr [rbp - 160]
	movaps xmm11, xmmword ptr [rbp - 144]
	movaps xmm12, xmmword ptr [rbp - 128]
	movaps xmm13, xmmword ptr [rbp - 112]
	movaps xmm14, xmmword ptr [rbp - 96]
	movaps xmm15, xmmword ptr [rbp - 80]
	add rsp, 248
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_ped_bone_transform, . - apply_ped_bone_transform
.endif

// Finds the slot of a ped's bone override or a free one.
.ifndef FROM_C_find_bone_override_slot
	.section .text.find_bone_override_slot,"ax",@progbits
	.globl find_bone_override_slot
	.type find_bone_override_slot,@function
find_bone_override_slot:
	mov rcx, qword ptr [rdi]
	mov rdx, qword ptr [rdi + 8]
	xor eax, eax
	lea r8, [rip + peds_data_3b6fb0]
	xor r9d, r9d
.L9e457:
	mov r10, rax
	lea rax, [r8 + r9]
	mov r11b, byte ptr [r9 + r8 + 20]
	test r11b, r11b
	je .L9e47c
	cmp dword ptr [r9 + r8 + 16], esi
	jne .L9e47c
	cmp qword ptr [r9 + r8], rcx
	jne .L9e47c
	cmp qword ptr [r9 + r8 + 8], rdx
	.byte 0x74,0x6b
.L9e47c:
	test r10, r10
	cmovne rax, r10
	test r11b, r11b
	cmovne rax, r10
	add r9, 72
	cmp r9, 9216
	jne .L9e457
	test rax, rax
	.byte 0x74,0x4c
	.size find_bone_override_slot, . - find_bone_override_slot
.endif

// Fills a new slot with an identity transform.
.ifndef FROM_C_init_bone_override_slot
	.section .text.init_bone_override_slot,"ax",@progbits
	.globl init_bone_override_slot
	.type init_bone_override_slot,@function
init_bone_override_slot:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rdi]
	movups xmmword ptr [rax], xmm0
	mov dword ptr [rax + 16], esi
	mov byte ptr [rax + 20], 0
	mov word ptr [rax + 24], 512
	movss xmm0, dword ptr [rip + int_16c594]
	movups xmmword ptr [rax + 28], xmm0
	mov ecx, 1065353216
	mov dword ptr [rax + 44], ecx
	mov qword ptr [rax + 48], 0
	mov dword ptr [rax + 56], 0
	movsd xmm0, qword ptr [rip + block_16b8d0]
	movsd qword ptr [rax + 60], xmm0
	mov dword ptr [rax + 68], ecx
	pop rbp
	.globl inside_9e4e7
inside_9e4e7:
	ret
	.globl inside_9e4e8
inside_9e4e8:
	xor eax, eax
	ret
	.size init_bone_override_slot, . - init_bone_override_slot
.endif

// Stores the functions and detour for skeleton updates used by bone poses.
.ifndef FROM_C_install_skeleton_update_hook
	.section .text.install_skeleton_update_hook,"ax",@progbits
	.globl install_skeleton_update_hook
	.type install_skeleton_update_hook,@function
install_skeleton_update_hook:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea rdi, [rip + peds_block_3ed000]
	mov edx, 144
	mov rsi, rbx
	call memcpy_import
	add rbx, 72
	lea rsi, [rip + detour_skeleton_update]
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp set_cloth_pose_functions
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size install_skeleton_update_hook, . - install_skeleton_update_hook
.endif

// Detour that applies the bone overrides while the game updates a skeleton.
.ifndef FROM_C_detour_skeleton_update
	.section .text.detour_skeleton_update,"ax",@progbits
	.globl detour_skeleton_update
	.type detour_skeleton_update,@function
detour_skeleton_update:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov r14d, ecx
	mov r10, rdx
	mov qword ptr [rbp - 64], rsi
	mov eax, dword ptr [rip + peds_int_3ed0c0]
	test eax, eax
	jne .Lfa683
	mov eax, dword ptr [rip + peds_int_3ed0a8]
	test eax, eax
	je .Lfaf44
.Lfa683:
	mov eax, dword ptr [rip + peds_int_3ed0a8]
	test eax, eax
	mov r15, qword ptr [rbp - 64]
	je .Lfadb4
	mov ebx, 264
	mov r12, qword ptr [rip + peds_long_3ed098]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfa6b0:
	mov rax, qword ptr [r12 + rbx - 264]
	cmp rax, rdi
	je .Lfa6f6
	mov rax, qword ptr [r12 + rbx - 176]
	cmp rax, rdi
	je .Lfa70b
	mov rax, qword ptr [r12 + rbx - 88]
	cmp rax, rdi
	je .Lfa7a2
	mov rax, qword ptr [r12 + rbx]
	cmp rax, rdi
	je .Lfa712
	add rbx, 352
	cmp rbx, 5896
	jne .Lfa6b0
	jmp .Lfadb4
.Lfa6f6:
	add rbx, -264
	cmp r14d, 1024
	jbe .Lfa71f
	jmp .Lfadb4
.Lfa70b:
	add rbx, -176
.Lfa712:
	cmp r14d, 1024
	ja .Lfadb4
.Lfa71f:
	mov eax, 1
	xchg dword ptr [r12 + rbx + 28], eax
	test eax, eax
	je .Lfa7de
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfa740:
	pause
	mov ecx, 1
	xchg dword ptr [r12 + rbx + 28], ecx
	test ecx, ecx
	je .Lfa7b8
	pause
	mov ecx, 1
	xchg dword ptr [r12 + rbx + 28], ecx
	test ecx, ecx
	je .Lfa7bc
	pause
	mov ecx, 1
	xchg dword ptr [r12 + rbx + 28], ecx
	test ecx, ecx
	je .Lfa7c3
	pause
	mov ecx, 1
	xchg dword ptr [r12 + rbx + 28], ecx
	test ecx, ecx
	je .Lfa7ca
	pause
	cmp eax, 4294767301
	je .Lfadb4
	mov ecx, 1
	xchg dword ptr [r12 + rbx + 28], ecx
	add eax, -5
	test ecx, ecx
	jne .Lfa740
	not eax
	jmp .Lfa7d3
.Lfa7a2:
	add rbx, -88
	cmp r14d, 1024
	jbe .Lfa71f
	jmp .Lfadb4
.Lfa7b8:
	neg eax
	jmp .Lfa7d3
.Lfa7bc:
	mov ecx, 1
	jmp .Lfa7cf
.Lfa7c3:
	mov ecx, 2
	jmp .Lfa7cf
.Lfa7ca:
	mov ecx, 3
.Lfa7cf:
	sub ecx, eax
	mov eax, ecx
.Lfa7d3:
	cmp eax, 199998
	ja .Lfadb4
.Lfa7de:
	cmp qword ptr [r12 + rbx], rdi
	jne .Lfadab
	mov r11, rdi
	mov r13d, dword ptr [rip + peds_int_3ed0a4]
	cmp r13d, 1
	adc r13d, 0
	mov rax, qword ptr [r12 + rbx + 48]
	xor edx, edx
	test r14d, r14d
	je .Lfa9d4
	cmp rax, r10
	je .Lfa9d4
	mov ecx, r14d
	cmp r14d, 9
	jae .Lfa825
	xor edx, edx
	xor esi, esi
	jmp .Lfa98f
.Lfa825:
	mov edx, ecx
	and edx, 7
	mov esi, 8
	cmovne rsi, rdx
	mov rdx, rcx
	sub rdx, rsi
	lea rsi, [r10 + 74]
	pxor xmm4, xmm4
	pcmpeqd xmm0, xmm0
	movdqa xmm1, xmmword ptr [rip + block_16b810]
	mov rdi, rdx
	pxor xmm5, xmm5
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfa860:
	movzx r8d, word ptr [rsi - 74]
	movd xmm3, r8d
	pinsrw xmm3, word ptr [rsi - 64], 1
	pinsrw xmm3, word ptr [rsi - 54], 2
	pinsrw xmm3, word ptr [rsi - 44], 3
	movzx r8d, word ptr [rsi - 34]
	movd xmm2, r8d
	pinsrw xmm2, word ptr [rsi - 24], 1
	pinsrw xmm2, word ptr [rsi - 14], 2
	pinsrw xmm2, word ptr [rsi - 4], 3
	pcmpgtw xmm3, xmm0
	punpcklwd xmm3, xmm3
	pand xmm3, xmm1
	paddd xmm3, xmm4
	pcmpgtw xmm2, xmm0
	punpcklwd xmm2, xmm2
	pand xmm2, xmm1
	paddd xmm2, xmm5
	movzx r8d, word ptr [rsi - 72]
	movd xmm7, r8d
	pinsrw xmm7, word ptr [rsi - 62], 1
	pinsrw xmm7, word ptr [rsi - 52], 2
	pinsrw xmm7, word ptr [rsi - 42], 3
	movzx r8d, word ptr [rsi - 32]
	movd xmm6, r8d
	pinsrw xmm6, word ptr [rsi - 22], 1
	pinsrw xmm6, word ptr [rsi - 12], 2
	pinsrw xmm6, word ptr [rsi - 2], 3
	pcmpgtw xmm7, xmm0
	punpcklwd xmm7, xmm7
	pand xmm7, xmm1
	pcmpgtw xmm6, xmm0
	punpcklwd xmm6, xmm6
	pand xmm6, xmm1
	movzx r8d, word ptr [rsi - 70]
	movd xmm4, r8d
	pinsrw xmm4, word ptr [rsi - 60], 1
	pinsrw xmm4, word ptr [rsi - 50], 2
	pinsrw xmm4, word ptr [rsi - 40], 3
	movzx r8d, word ptr [rsi - 30]
	movd xmm5, r8d
	pinsrw xmm5, word ptr [rsi - 20], 1
	pinsrw xmm5, word ptr [rsi - 10], 2
	pinsrw xmm5, word ptr [rsi], 3
	pcmpgtw xmm4, xmm0
	punpcklwd xmm4, xmm4
	pand xmm4, xmm1
	paddd xmm4, xmm7
	paddd xmm4, xmm3
	pcmpgtw xmm5, xmm0
	punpcklwd xmm5, xmm5
	pand xmm5, xmm1
	paddd xmm5, xmm6
	paddd xmm5, xmm2
	add rsi, 80
	add rdi, -8
	jne .Lfa860
	paddd xmm5, xmm4
	pshufd xmm0, xmm5, 238
	paddd xmm0, xmm5
	pshufd xmm1, xmm0, 85
	paddd xmm1, xmm0
	movd esi, xmm1
.Lfa98f:
	sub rcx, rdx
	lea rdx, [rdx + 4*rdx]
	lea rdi, [r10 + 2*rdx]
	add rdi, 4
	.byte 0x66,0x90
.Lfa9a0:
	xor edx, edx
	cmp word ptr [rdi - 4], 0
	setns dl
	xor r8d, r8d
	cmp word ptr [rdi - 2], 0
	setns r8b
	xor r9d, r9d
	cmp word ptr [rdi], 0
	setns r9b
	add r9d, r8d
	add edx, esi
	add edx, r9d
	add rdi, 10
	mov esi, edx
	dec rcx
	jne .Lfa9a0
.Lfa9d4:
	cmp rax, r10
	mov rdi, r11
	mov dword ptr [rbp - 52], r14d
	mov qword ptr [rbp - 136], r11
	mov qword ptr [rbp - 128], rbx
	mov qword ptr [rbp - 120], r12
	mov dword ptr [rbp - 108], r13d
	je .Lfaa1c
	test rax, rax
	je .Lfaa12
	cmp edx, dword ptr [r12 + rbx + 56]
	ja .Lfaa12
	mov eax, r13d
	sub eax, dword ptr [r12 + rbx + 60]
	cmp eax, 201
	jb .Lfaf53
.Lfaa12:
	mov qword ptr [r12 + rbx + 48], r10
	mov dword ptr [r12 + rbx + 56], edx
.Lfaa1c:
	mov rax, qword ptr [r12 + rbx + 80]
	mov qword ptr [rbp - 48], rax
	mov dword ptr [r12 + rbx + 60], r13d
	mov eax, dword ptr [r12 + rbx + 40]
	cmp eax, dword ptr [r12 + rbx + 36]
	je .Lfaa41
	cmp dword ptr [r12 + rbx + 32], r14d
	je .Lfac58
.Lfaa41:
	mov r12, rdi
	lea rdi, [rbp - 160]
	mov edx, 8
	mov rsi, r12
	mov r13, r10
	call memcpy_import
	mov rbx, qword ptr [rbp - 160]
	lea rsi, [r12 + 472]
	lea rdi, [rbp - 112]
	mov edx, 4
	call memcpy_import
	test r14d, r14d
	mov r12, qword ptr [rbp - 48]
	je .Lfac08
	mov eax, dword ptr [rbp - 112]
	shl rax, 5
	lea rax, [rax + 2*rax]
	mov ecx, dword ptr [rbp - 52]
	lea rdx, [rbx + rax]
	add rdx, 48
	shl rcx, 4
	lea rax, [rcx + 2*rcx]
	mov qword ptr [rbp - 144], rax
	mov r14d, 98312
	mov cx, 8
	xor eax, eax
	mov qword ptr [rbp - 80], rax
	mov qword ptr [rbp - 88], r13
	.byte 0x66,0x90
.Lfaac0:
	mov qword ptr [rbp - 152], rcx
	mov qword ptr [rbp - 104], rdx
	mov rax, qword ptr [rbp - 88]
	movzx r13d, word ptr [rax + r14 - 98312]
	mov rax, qword ptr [rbp - 88]
	movzx eax, word ptr [rax + r14 - 98310]
	mov dword ptr [rbp - 68], eax
	mov rax, qword ptr [rbp - 88]
	movzx r15d, word ptr [rax + r14 - 98308]
	mov edx, 2
	lea rdi, [rbp - 90]
	mov rsi, qword ptr [rbp - 104]
	call memcpy_import
	xor ebx, ebx
	cmp word ptr [rbp - 90], -1
	sete bl
	mov rax, qword ptr [rbp - 80]
	lea rdi, [r12 + rax]
	mov r12, rax
	mov eax, r13d
	and eax, 32767
	mov rcx, qword ptr [rbp - 64]
	lea rsi, [rcx + 4*rax]
	mov edx, 16
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 80], r12
	lea rdi, [rax + r12]
	add rdi, 16
	mov eax, dword ptr [rbp - 68]
	and eax, 32767
	mov rcx, qword ptr [rbp - 64]
	lea rsi, [rcx + 4*rax]
	mov edx, 16
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	lea rdi, [rax + r12]
	add rdi, 32
	mov eax, r15d
	and eax, 32767
	mov rcx, qword ptr [rbp - 64]
	lea rsi, [rcx + 4*rax]
	mov r12, qword ptr [rbp - 48]
	mov edx, 16
	call memcpy_import
	mov rcx, qword ptr [rbp - 152]
	mov rdx, qword ptr [rbp - 104]
	lea eax, [rcx - 8]
	shl ebx, 15
	and r13d, 32768
	or r13d, eax
	or r13d, ebx
	mov esi, dword ptr [rbp - 68]
	and esi, 32768
	lea eax, [rcx - 4]
	or eax, esi
	or eax, ebx
	and r15d, 32768
	or r15d, ecx
	or r15d, ebx
	mov word ptr [r12 + r14 - 8], r13w
	mov r13, qword ptr [rbp - 88]
	mov word ptr [r12 + r14 - 6], ax
	mov word ptr [r12 + r14 - 4], r15w
	mov dword ptr [r12 + r14 - 2], 0
	add rdx, 2
	mov rax, qword ptr [rbp - 80]
	add rax, 48
	add r14, 10
	add ecx, 12
	mov qword ptr [rbp - 80], rax
	cmp qword ptr [rbp - 144], rax
	jne .Lfaac0
.Lfac08:
	mov r10, r13
	mov rbx, qword ptr [rbp - 128]
	mov r12, qword ptr [rbp - 120]
	cmp byte ptr [r12 + rbx + 64], 0
	je .Lfac2d
	mov r14d, dword ptr [rbp - 52]
	cmp dword ptr [r12 + rbx + 32], r14d
	sete al
	mov r15, qword ptr [rbp - 64]
	jmp .Lfac37
.Lfac2d:
	xor eax, eax
	mov r15, qword ptr [rbp - 64]
	mov r14d, dword ptr [rbp - 52]
.Lfac37:
	mov byte ptr [r12 + rbx + 64], al
	mov dword ptr [r12 + rbx + 32], r14d
	inc dword ptr [r12 + rbx + 36]
	lock
	inc dword ptr [rip + peds_data_3ed0b4]
	mov rdi, qword ptr [rbp - 136]
	mov r13d, dword ptr [rbp - 108]
.Lfac58:
	cmp byte ptr [r12 + rbx + 64], 0
	je .Lfada6
.Lfac64:
	mov eax, dword ptr [r12 + rbx + 32]
	mov dword ptr [rbp - 68], eax
	test r14d, r14d
	mov rcx, qword ptr [rbp - 48]
	je .Lfad7b
	mov eax, dword ptr [rbp - 68]
	cmp eax, dword ptr [rbp - 52]
	jne .Lfad7b
	mov eax, dword ptr [rbp - 52]
	mov qword ptr [rbp - 80], rax
	lea r13, [rcx + 49152]
	lea r12, [r10 + 4]
	xor ebx, ebx
	jmp .Lfacb5
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lfaca0:
	inc rbx
	add r13, 48
	add r12, 10
	cmp qword ptr [rbp - 80], rbx
	je .Lfad7b
.Lfacb5:
	movzx eax, byte ptr [rcx + rbx + 108544]
	test eax, eax
	je .Lfaca0
	movzx r14d, word ptr [r12 - 2]
	movzx edx, word ptr [r12]
	test al, 1
	je .Lfad0d
	movzx ecx, word ptr [r12 - 4]
	test cx, cx
	js .Lfad0d
	movzx eax, cx
	lea rdi, [r15 + 4*rax]
	mov qword ptr [rbp - 104], rdx
	mov edx, 16
	mov rsi, r13
	mov r15, r10
	call memcpy_import
	mov rdx, qword ptr [rbp - 104]
	mov r10, r15
	mov r15, qword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 48]
	movzx eax, byte ptr [rax + rbx + 108544]
.Lfad0d:
	test al, 2
	je .Lfad45
	test r14w, r14w
	js .Lfad45
	lea rdi, [r15 + 4*r14]
	lea rsi, [r13 + 16]
	mov r15, rdx
	mov edx, 16
	mov r14, r10
	call memcpy_import
	mov rdx, r15
	mov r15, qword ptr [rbp - 64]
	mov r10, r14
	mov rax, qword ptr [rbp - 48]
	movzx eax, byte ptr [rax + rbx + 108544]
.Lfad45:
	test al, 4
	mov rcx, qword ptr [rbp - 48]
	je .Lfaca0
	test dx, dx
	js .Lfaca0
	lea rdi, [r15 + 4*rdx]
	lea rsi, [r13 + 32]
	mov edx, 16
	mov r14, r10
	call memcpy_import
	mov r10, r14
	mov rcx, qword ptr [rbp - 48]
	jmp .Lfaca0
.Lfad7b:
	mov r14d, dword ptr [rbp - 52]
	cmp dword ptr [rbp - 68], r14d
	mov rdi, qword ptr [rbp - 136]
	mov rbx, qword ptr [rbp - 128]
	mov r12, qword ptr [rbp - 120]
	mov r13d, dword ptr [rbp - 108]
	jne .Lfada6
	lock
	inc dword ptr [rip + peds_int_3ed0b8]
	lock
	inc dword ptr [rip + peds_int_3ed0bc]
.Lfada6:
	mov dword ptr [r12 + rbx + 44], r13d
.Lfadab:
	mov dword ptr [r12 + rbx + 28], 0
.Lfadb4:
	mov rsi, r15
	mov rbx, r10
	mov rdx, r10
	mov ecx, 1
	call build_overridden_pose
	mov qword ptr [rbp - 48], rax
	test rax, rax
	je .Lfaf33
	test r14d, r14d
	je .Lfaf33
	mov eax, r14d
	mov qword ptr [rbp - 80], rax
	mov rcx, rbx
	add rcx, 4
	xor r14d, r14d
	xor ebx, ebx
	jmp .Lfae15
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfae00:
	inc rbx
	add r14d, 3
	add rcx, 10
	cmp rbx, qword ptr [rbp - 80]
	jae .Lfaf3a
.Lfae15:
	mov rax, qword ptr [rbp - 48]
	cmp qword ptr [rax + 8*rbx + 59408], 0
	je .Lfae00
	movzx eax, word ptr [rcx - 4]
	movzx r15d, word ptr [rcx - 2]
	mov qword ptr [rbp - 88], rcx
	movzx r12d, word ptr [rcx]
	test ax, ax
	js .Lfae80
	and eax, 32767
	mov rcx, qword ptr [rbp - 64]
	lea rdi, [rcx + 4*rax]
	mov eax, r14d
	shl rax, 4
	mov rcx, qword ptr [rbp - 48]
	lea r13, [rcx + rax]
	add r13, 16
	mov edx, 16
	mov qword ptr [rbp - 104], rdi
	mov rsi, r13
	call memcmp
	test eax, eax
	je .Lfae80
	mov edx, 16
	mov rdi, qword ptr [rbp - 104]
	mov rsi, r13
	call memcpy_import
.Lfae80:
	test r15w, r15w
	js .Lfaecd
	and r15d, 32767
	mov rax, qword ptr [rbp - 64]
	lea r15, [rax + 4*r15]
	lea eax, [r14 + 1]
	shl rax, 4
	mov rcx, qword ptr [rbp - 48]
	lea r13, [rcx + rax]
	add r13, 16
	mov edx, 16
	mov rdi, r15
	mov rsi, r13
	call memcmp
	test eax, eax
	je .Lfaecd
	mov edx, 16
	mov rdi, r15
	mov rsi, r13
	call memcpy_import
.Lfaecd:
	test r12w, r12w
	mov rcx, qword ptr [rbp - 88]
	js .Lfae00
	and r12d, 32767
	mov rax, qword ptr [rbp - 64]
	lea r15, [rax + 4*r12]
	lea eax, [r14 + 2]
	shl rax, 4
	mov rcx, qword ptr [rbp - 48]
	lea r13, [rcx + rax]
	add r13, 16
	mov edx, 16
	mov rdi, r15
	mov rsi, r13
	call memcmp
	mov rcx, qword ptr [rbp - 88]
	test eax, eax
	je .Lfae00
	mov edx, 16
	mov rdi, r15
	mov rsi, r13
	call memcpy_import
	mov rcx, qword ptr [rbp - 88]
	jmp .Lfae00
.Lfaf33:
	cmp qword ptr [rbp - 48], 0
	je .Lfaf44
.Lfaf3a:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax], 0
.Lfaf44:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lfaf53:
	mov rax, qword ptr [r12 + rbx + 80]
	mov qword ptr [rbp - 48], rax
	cmp byte ptr [r12 + rbx + 64], 0
	jne .Lfac64
	jmp .Lfada6
	nop dword ptr [rax]
	.size detour_skeleton_update, . - detour_skeleton_update
.endif

// Tells whether all addresses needed for bone overrides are present.
.ifndef FROM_C_are_bone_overrides_available
	.section .text.are_bone_overrides_available,"ax",@progbits
	.globl are_bone_overrides_available
	.type are_bone_overrides_available,@function
are_bone_overrides_available:
	cmp qword ptr [rip + peds_block_3ed000], 0
	setne al
	cmp qword ptr [rip + peds_data_3ed008], 0
	setne cl
	and cl, al
	cmp byte ptr [rip + peds_byte_3ed088], 0
	je .Lfafa1
	test cl, cl
	je .Lfafe0
	push rbp
	mov rbp, rsp
	call are_cloth_pose_functions_set
	pop rbp
	jmp .Lfafe2
.Lfafa1:
	cmp qword ptr [rip + peds_block_3ed010], 0
	setne al
	and cl, al
	xor eax, eax
	cmp cl, 1
	jne .Lfafe2
	cmp qword ptr [rip + peds_data_3ed018], 0
	je .Lfafe2
	cmp qword ptr [rip + peds_block_3ed020], 0
	je .Lfafe2
	cmp qword ptr [rip + peds_data_3ed028], 0
	je .Lfafe2
	cmp qword ptr [rip + peds_block_3ed030], 0
	setne al
	jmp .Lfafe2
.Lfafe0:
	xor eax, eax
.Lfafe2:
	movzx ecx, byte ptr [rip + peds_byte_3ed090]
	xor cl, 1
	and cl, al
	mov eax, ecx
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size are_bone_overrides_available, . - are_bone_overrides_available
.endif

// Resolves a ped and returns the number of bones.
.ifndef FROM_C_get_ped_bone_count_fb000
	.section .text.get_ped_bone_count_fb000,"ax",@progbits
	.globl get_ped_bone_count_fb000
	.type get_ped_bone_count_fb000,@function
get_ped_bone_count_fb000:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rip + peds_block_3ed000], 0
	je .Lfb041
	mov esi, dword ptr [rip + peds_data_3ed038]
	call resolve_object_of_type
	test rax, rax
	je .Lfb041
	mov rdi, rax
	call qword ptr [rip + peds_block_3ed000]
	movabs rcx, -140737488355328
	lea rdx, [rax + rcx]
	or rcx, 65536
	cmp rdx, rcx
	jae .Lfb045
.Lfb041:
	xor eax, eax
	pop rbp
	ret
.Lfb045:
	mov rdi, rax
	pop rbp
	jmp count_skeleton_bones
	.byte 0x66,0x90
	.size get_ped_bone_count_fb000, . - get_ped_bone_count_fb000
.endif

// Finds the index of a bone on a ped from its tag number.
.ifndef FROM_C_find_ped_bone_index
	.section .text.find_ped_bone_index,"ax",@progbits
	.globl find_ped_bone_index
	.type find_ped_bone_index,@function
find_ped_bone_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14d, esi
	mov rax, qword ptr [rip + peds_block_3ed000]
	test rax, rax
	setne dl
	cmp qword ptr [rip + peds_data_3ed008], 0
	setne cl
	and cl, dl
	cmp byte ptr [rip + peds_byte_3ed088], 0
	je .Lfb0aa
	mov ebx, 4294967295
	test cl, cl
	je .Lfb1b3
	mov r15, rdi
	call are_cloth_pose_functions_set
	test al, al
	je .Lfb1b3
	mov rdi, r15
	mov rax, qword ptr [rip + peds_block_3ed000]
	jmp .Lfb0fd
.Lfb0aa:
	cmp qword ptr [rip + peds_block_3ed010], 0
	setne dl
	and cl, dl
	mov ebx, 4294967295
	cmp cl, 1
	jne .Lfb1b3
	cmp qword ptr [rip + peds_data_3ed018], 0
	je .Lfb1b3
	cmp qword ptr [rip + peds_block_3ed020], 0
	je .Lfb1b3
	cmp qword ptr [rip + peds_data_3ed028], 0
	je .Lfb1b3
	cmp qword ptr [rip + peds_block_3ed030], 0
	je .Lfb1b3
.Lfb0fd:
	test rax, rax
	je .Lfb1b3
	mov esi, dword ptr [rip + peds_data_3ed038]
	call resolve_object_of_type
	test rax, rax
	je .Lfb1b3
	mov rdi, rax
	call qword ptr [rip + peds_block_3ed000]
	mov r15, rax
	movabs rax, -140737488355328
	lea rcx, [r15 + rax]
	or rax, 65536
	cmp rcx, rax
	jb .Lfb1b3
	mov r12, qword ptr [rip + peds_data_3ed008]
	mov rdi, r15
	mov esi, r14d
	call r12
	test al, 1
	jne .Lfb198
	lea rax, [rip + peds_data_1bc810]
	mov ecx, 648
	nop
.Lfb160:
	cmp dword ptr [rax - 16], r14d
	je .Lfb17d
	cmp dword ptr [rax - 8], r14d
	je .Lfb183
	cmp dword ptr [rax], r14d
	je .Lfb187
	add rax, 24
	add rcx, -24
	jne .Lfb160
	jmp .Lfb1b3
.Lfb17d:
	add rax, -16
	jmp .Lfb187
.Lfb183:
	add rax, -8
.Lfb187:
	mov esi, dword ptr [rax + 4]
	test esi, esi
	je .Lfb1b3
	mov rdi, r15
	call r12
	test al, 1
	je .Lfb1b3
.Lfb198:
	shr rax, 32
	mov rdi, r15
	mov r14, rax
	call count_skeleton_bones
	cmp eax, r14d
	mov ebx, 4294967295
	cmova ebx, r14d
.Lfb1b3:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x90
	.size find_ped_bone_index, . - find_ped_bone_index
.endif

// Adds or updates an override for one bone of a ped.
.ifndef FROM_C_set_ped_bone_override_fb1c0
	.section .text.set_ped_bone_override_fb1c0,"ax",@progbits
	.globl set_ped_bone_override_fb1c0
	.type set_ped_bone_override_fb1c0,@function
set_ped_bone_override_fb1c0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r13, rsi
	mov rax, qword ptr [rip + peds_block_3ed000]
	test rax, rax
	setne r10b
	cmp qword ptr [rip + peds_data_3ed008], 0
	setne sil
	and sil, r10b
	cmp byte ptr [rip + peds_byte_3ed088], 0
	je .Lfb230
	mov r12d, 4
	test sil, sil
	je .Lfb4df
	mov qword ptr [rbp - 56], r9
	mov qword ptr [rbp - 64], rcx
	mov r14d, edx
	mov r15, rdi
	mov rbx, r8
	call are_cloth_pose_functions_set
	test al, al
	je .Lfb4df
	mov rax, qword ptr [rip + peds_block_3ed000]
	jmp .Lfb298
.Lfb230:
	cmp qword ptr [rip + peds_block_3ed010], 0
	setne r10b
	and sil, r10b
	mov r12d, 4
	cmp sil, 1
	jne .Lfb4df
	cmp qword ptr [rip + peds_data_3ed018], 0
	je .Lfb4df
	cmp qword ptr [rip + peds_block_3ed020], 0
	je .Lfb4df
	cmp qword ptr [rip + peds_data_3ed028], 0
	je .Lfb4df
	mov qword ptr [rbp - 56], r9
	mov qword ptr [rbp - 64], rcx
	mov r14d, edx
	mov r15, rdi
	mov rbx, r8
	cmp qword ptr [rip + peds_block_3ed030], 0
	je .Lfb4df
.Lfb298:
	mov r12d, 1
	test rax, rax
	je .Lfb4df
	mov esi, dword ptr [rip + peds_data_3ed038]
	mov rdi, r13
	call resolve_object_of_type
	test rax, rax
	je .Lfb4df
	mov rdi, rax
	call qword ptr [rip + peds_block_3ed000]
	mov rdi, rax
	movabs rax, -140737488355328
	lea rcx, [rdi + rax]
	or rax, 65536
	cmp rcx, rax
	jb .Lfb4df
	mov qword ptr [rbp - 48], rdi
	call count_skeleton_bones
	mov r12d, 2
	cmp eax, r14d
	jbe .Lfb4df
	mov r12d, 4
	call install_bone_override_hooks
	test al, al
	je .Lfb4df
	mov ecx, 5632
	add rcx, qword ptr [rip + peds_long_3ed098]
	mov r11, r13
	mov rdx, qword ptr [r13]
	mov rdi, qword ptr [r13 + 8]
	xor r8d, r8d
	xor r12d, r12d
	mov r13, qword ptr [rbp - 64]
	jmp .Lfb35b
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfb340:
	test r9, r9
	cmovne r12, r9
	test r10b, r10b
	cmovne r12, r9
	add r8, 104
	cmp r8, 66560
	je .Lfb38a
.Lfb35b:
	mov r9, r12
	lea r12, [rcx + r8]
	movzx r10d, byte ptr [rcx + r8]
	test r10b, r10b
	je .Lfb340
	cmp qword ptr [rcx + r8 + 8], r15
	jne .Lfb340
	cmp dword ptr [rcx + r8 + 40], r14d
	jne .Lfb340
	cmp qword ptr [rcx + r8 + 16], rdx
	jne .Lfb340
	cmp qword ptr [rcx + r8 + 24], rdi
	jne .Lfb340
	jmp .Lfb409
.Lfb38a:
	test r12, r12
	je .Lfb3ac
	cmp byte ptr [r12], 0
	jne .Lfb409
	movups xmm0, xmmword ptr [r11]
	movaps xmmword ptr [rbp - 80], xmm0
	test r13, r13
	setne dl
	je .Lfb3b7
	mov ecx, dword ptr [r13]
	jmp .Lfb3b9
.Lfb3ac:
	mov r12d, 3
	jmp .Lfb4df
.Lfb3b7:
	xor ecx, ecx
.Lfb3b9:
	mov byte ptr [r12], 1
	mov byte ptr [r12 + 1], dl
	mov qword ptr [r12 + 8], r15
	movaps xmm0, xmmword ptr [rbp - 80]
	movups xmmword ptr [r12 + 16], xmm0
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [r12 + 32], rdx
	mov dword ptr [r12 + 40], r14d
	mov dword ptr [r12 + 44], ecx
	mov dword ptr [r12 + 48], 0
	xorps xmm0, xmm0
	movups xmmword ptr [r12 + 52], xmm0
	movups xmmword ptr [r12 + 68], xmm0
	movups xmmword ptr [r12 + 84], xmm0
	inc dword ptr [rip + peds_int_3ed094]
.Lfb409:
	test r15, r15
	je .Lfb4aa
	movups xmm0, xmmword ptr [rbx]
	movups xmm1, xmmword ptr [rbx + 16]
	movups xmm2, xmmword ptr [rbx + 32]
	movups xmmword ptr [r12 + 84], xmm2
	movups xmmword ptr [r12 + 68], xmm1
	movups xmmword ptr [r12 + 52], xmm0
	mov rcx, qword ptr [rip + peds_long_3ed098]
	mov rdx, qword ptr [r11]
	mov edi, dword ptr [rip + peds_int_3ed0a4]
	mov r9, qword ptr [rbp - 56]
	lea r8d, [rdi + r9]
	cmp r8d, 1
	adc edi, r9d
	test r9d, r9d
	cmove edi, r9d
	mov r8d, 5688
	jmp .Lfb46d
	nop dword ptr [rax]
.Lfb460:
	add r8, 104
	cmp r8, 72248
	je .Lfb4cc
.Lfb46d:
	cmp byte ptr [rcx + r8 - 56], 0
	je .Lfb460
	cmp qword ptr [rcx + r8 - 48], r15
	jne .Lfb460
	cmp qword ptr [rcx + r8 - 40], rdx
	jne .Lfb460
	mov r9, qword ptr [r11 + 8]
	cmp qword ptr [rcx + r8 - 32], r9
	jne .Lfb460
	movzx r9d, byte ptr [rbx + 1]
	mov byte ptr [rcx + r8 - 3], r9b
	movss xmm0, dword ptr [rbx + 4]
	movss dword ptr [rcx + r8], xmm0
	mov dword ptr [rcx + r8 - 8], edi
	jmp .Lfb460
.Lfb4aa:
	movzx eax, byte ptr [rbx + 1]
	lea rdi, [r12 + 52]
	mov byte ptr [r12 + 53], al
	movss xmm0, dword ptr [rbx + 4]
	movss dword ptr [r12 + 56], xmm0
	mov rsi, rbx
	call merge_bone_override_parts
.Lfb4cc:
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r12 + 32], rax
	mov byte ptr [rip + peds_byte_3ed0a0], 1
	xor r12d, r12d
.Lfb4df:
	mov eax, r12d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_ped_bone_override_fb1c0, . - set_ped_bone_override_fb1c0
.endif

// Installs the three pose detours and remembers if that failed.
.ifndef FROM_C_install_bone_override_hooks
	.section .text.install_bone_override_hooks,"ax",@progbits
	.globl install_bone_override_hooks
	.type install_bone_override_hooks,@function
install_bone_override_hooks:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp qword ptr [rip + peds_block_3ed000], 0
	setne al
	cmp qword ptr [rip + peds_data_3ed008], 0
	setne cl
	and cl, al
	cmp byte ptr [rip + peds_byte_3ed088], 0
	je .Lfb537
	test cl, cl
	je .Lfb590
	call are_cloth_pose_functions_set
	test al, al
	jne .Lfb587
	jmp .Lfb590
.Lfb537:
	cmp qword ptr [rip + peds_block_3ed010], 0
	setne al
	and cl, al
	xor eax, eax
	cmp cl, 1
	jne .Lfb656
	cmp qword ptr [rip + peds_data_3ed018], 0
	je .Lfb656
	cmp qword ptr [rip + peds_block_3ed020], 0
	je .Lfb656
	cmp qword ptr [rip + peds_data_3ed028], 0
	je .Lfb656
	cmp qword ptr [rip + peds_block_3ed030], 0
	je .Lfb656
.Lfb587:
	cmp byte ptr [rip + peds_byte_3ed090], 0
	je .Lfb597
.Lfb590:
	xor eax, eax
	jmp .Lfb656
.Lfb597:
	cmp qword ptr [rip + peds_long_3ed098], 0
	jne .Lfb5d5
	mov edi, 457280
	call qword ptr [rip + peds_block_3ed040]
	mov qword ptr [rip + peds_long_3ed098], rax
	test rax, rax
	je .Lfb640
	mov edx, 457280
	mov rdi, rax
	xor esi, esi
	call memset
	cmp qword ptr [rip + peds_long_3ed098], 0
	je .Lfb640
.Lfb5d5:
	cmp byte ptr [rip + peds_byte_3ed088], 0
	jne .Lfb640
	mov rdi, qword ptr [rip + peds_block_3ed020]
	lea rsi, [rip + detour_pose_job]
	call install_hook
	mov ebx, eax
	mov rdi, qword ptr [rip + peds_data_3ed028]
	lea rsi, [rip + detour_pose_batch]
	call install_hook
	mov r14d, eax
	mov rdi, qword ptr [rip + peds_block_3ed030]
	lea rsi, [rip + detour_pose_draw_input]
	call install_hook
	test ebx, ebx
	je .Lfb639
	cmp ebx, 3
	je .Lfb639
	test r14d, r14d
	je .Lfb639
	cmp r14d, 3
	je .Lfb639
	cmp eax, 3
	je .Lfb639
	test eax, eax
	jne .Lfb640
.Lfb639:
	mov byte ptr [rip + peds_byte_3ed090], 1
.Lfb640:
	cmp qword ptr [rip + peds_long_3ed098], 0
	setne cl
	movzx eax, byte ptr [rip + peds_byte_3ed090]
	xor al, 1
	and al, cl
.Lfb656:
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size install_bone_override_hooks, . - install_bone_override_hooks
.endif

// Combines the flag bits that say which parts of a bone are overridden.
.ifndef FROM_C_merge_bone_override_parts
	.section .text.merge_bone_override_parts,"ax",@progbits
	.globl merge_bone_override_parts
	.type merge_bone_override_parts,@function
merge_bone_override_parts:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rsi
	mov rbx, rdi
	movzx eax, byte ptr [rsi]
	test al, 1
	jne .Lfb699
	test al, 2
	jne .Lfb6b3
.Lfb678:
	test al, 4
	je .Lfb692
.Lfb67c:
	lea rdi, [rbx + 36]
	lea rsi, [r14 + 36]
	mov edx, 12
	call memcpy_import
	movzx eax, byte ptr [r14]
.Lfb692:
	or byte ptr [rbx], al
	pop rbx
	pop r14
	pop rbp
	ret
.Lfb699:
	lea rdi, [rbx + 8]
	lea rsi, [r14 + 8]
	mov edx, 16
	call memcpy_import
	movzx eax, byte ptr [r14]
	test al, 2
	je .Lfb678
.Lfb6b3:
	lea rdi, [rbx + 24]
	lea rsi, [r14 + 24]
	mov edx, 12
	call memcpy_import
	movzx eax, byte ptr [r14]
	test al, 4
	jne .Lfb67c
	jmp .Lfb692
	nop
	.size merge_bone_override_parts, . - merge_bone_override_parts
.endif

// Removes matching bone overrides of a ped from the table.
.ifndef FROM_C_clear_ped_bone_overrides_fb6d0
	.section .text.clear_ped_bone_overrides_fb6d0,"ax",@progbits
	.globl clear_ped_bone_overrides_fb6d0
	.type clear_ped_bone_overrides_fb6d0,@function
clear_ped_bone_overrides_fb6d0:
	mov r9d, dword ptr [rip + peds_int_3ed094]
	test r9d, r9d
	je .Lfb7f6
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r10d, 5632
	add r10, qword ptr [rip + peds_long_3ed098]
	mov r11d, r8d
	not r11b
	xor ebx, ebx
	xorps xmm0, xmm0
	xor eax, eax
	jmp .Lfb721
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfb710:
	add rbx, 104
	cmp rbx, 66560
	je .Lfb7ed
.Lfb721:
	cmp byte ptr [r10 + rbx], 0
	je .Lfb710
	mov r14, qword ptr [r10 + rbx + 8]
	xor r15d, r15d
	test r14, r14
	setne r15b
	xor r12d, r12d
	cmp r14, rdi
	sete r12b
	cmp rdi, -1
	cmove r12d, r15d
	cmp r12b, 1
	jne .Lfb710
	test rsi, rsi
	je .Lfb769
	mov r14, qword ptr [r10 + rbx + 16]
	cmp r14, qword ptr [rsi]
	jne .Lfb710
	mov r14, qword ptr [rsi + 8]
	cmp qword ptr [r10 + rbx + 24], r14
	jne .Lfb710
.Lfb769:
	test rdx, rdx
	je .Lfb778
	mov r14d, dword ptr [r10 + rbx + 40]
	cmp r14d, dword ptr [rdx]
	jne .Lfb710
.Lfb778:
	test rcx, rcx
	je .Lfb78f
	cmp byte ptr [r10 + rbx + 1], 0
	je .Lfb710
	mov r14d, dword ptr [r10 + rbx + 44]
	cmp r14d, dword ptr [rcx]
	jne .Lfb710
.Lfb78f:
	movzx r14d, byte ptr [r10 + rbx + 52]
	test r14b, r8b
	je .Lfb710
	inc eax
	mov byte ptr [rip + peds_byte_3ed0a0], 1
	and r14b, r11b
	mov byte ptr [r10 + rbx + 52], r14b
	jne .Lfb710
	lea r14, [r10 + rbx]
	movups xmmword ptr [r14 + 80], xmm0
	movups xmmword ptr [r14 + 64], xmm0
	movups xmmword ptr [r14 + 48], xmm0
	movups xmmword ptr [r14 + 32], xmm0
	movups xmmword ptr [r14 + 16], xmm0
	movups xmmword ptr [r14], xmm0
	mov qword ptr [r14 + 96], 0
	dec r9d
	mov dword ptr [rip + peds_int_3ed094], r9d
	jmp .Lfb710
.Lfb7ed:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lfb7f6:
	xor eax, eax
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size clear_ped_bone_overrides_fb6d0, . - clear_ped_bone_overrides_fb6d0
.endif

// Counts the bone overrides held for a ped.
.ifndef FROM_C_count_ped_bone_overrides
	.section .text.count_ped_bone_overrides,"ax",@progbits
	.globl count_ped_bone_overrides
	.type count_ped_bone_overrides,@function
count_ped_bone_overrides:
	cmp dword ptr [rip + peds_int_3ed094], 0
	je .Lfb82d
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	mov rcx, qword ptr [rip + peds_long_3ed098]
	mov rdx, qword ptr [rsi]
	mov rsi, qword ptr [rsi + 8]
	mov r8d, 5632
	xor r9d, r9d
	xor eax, eax
	jmp .Lfb855
.Lfb82d:
	xor eax, eax
	ret
.Lfb830:
	xor r10d, r10d
.Lfb833:
	add eax, r10d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfb840:
	add r8, 104
	add r9, 104
	cmp r8, 72192
	je .Lfb91a
.Lfb855:
	cmp byte ptr [rcx + r8], 0
	je .Lfb840
	mov r10, qword ptr [rcx + r8 + 8]
	xor r11d, r11d
	test r10, r10
	setne r11b
	xor ebx, ebx
	cmp r10, rdi
	sete bl
	cmp rdi, -1
	cmove ebx, r11d
	cmp bl, 1
	jne .Lfb840
	cmp qword ptr [rcx + r8 + 16], rdx
	jne .Lfb840
	cmp qword ptr [rcx + r8 + 24], rsi
	jne .Lfb840
	mov r10d, 1
	cmp r8, 5632
	je .Lfb833
	xor r11d, r11d
	jmp .Lfb8bd
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfb8b0:
	add r11, 104
	cmp r9, r11
	je .Lfb833
.Lfb8bd:
	cmp byte ptr [rcx + r11 + 5632], 0
	je .Lfb8b0
	mov rbx, qword ptr [rcx + r11 + 5640]
	xor r14d, r14d
	test rbx, rbx
	setne r14b
	xor r15d, r15d
	cmp rbx, rdi
	sete r15b
	cmp rdi, -1
	cmove r15d, r14d
	cmp r15b, 1
	jne .Lfb8b0
	cmp qword ptr [rcx + r11 + 5648], rdx
	jne .Lfb8b0
	cmp qword ptr [rcx + r11 + 5656], rsi
	jne .Lfb8b0
	mov ebx, dword ptr [rcx + r11 + 5672]
	cmp ebx, dword ptr [rcx + r8 + 40]
	jne .Lfb8b0
	jmp .Lfb830
.Lfb91a:
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size count_ped_bone_overrides, . - count_ped_bone_overrides
.endif

// Each tick maintains override and follow records and applies cloth poses.
.ifndef FROM_C_update_bone_overrides_tick
	.section .text.update_bone_overrides_tick,"ax",@progbits
	.globl update_bone_overrides_tick
	.type update_bone_overrides_tick,@function
update_bone_overrides_tick:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov ebx, edi
	mov dword ptr [rip + peds_int_3ed0a4], edi
	cmp dword ptr [rip + peds_int_3ed094], 0
	je .Lfbfb2
.Lfb956:
	mov r14, qword ptr [rip + peds_long_3ed098]
	mov eax, ebx
	mov r15, r14
	xor r12d, r12d
	xor r13d, r13d
	jmp .Lfb992
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lfb970:
	cmp qword ptr [r14 + r13], 1
	sbb r12d, -1
.Lfb979:
	lea r15, [r14 + r13]
	add r15, 88
	add r13, 88
	cmp r13, 5632
	je .Lfbaf0
.Lfb992:
	mov ecx, dword ptr [r15 + 24]
	test ecx, ecx
	je .Lfb979
	cmp eax, ecx
	js .Lfb9b0
	xor eax, eax
	cmp rax, qword ptr [r14 + r13]
	jne .Lfba02
	jmp .Lfbad3
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lfb9b0:
	cmp qword ptr [rip + peds_block_3ed000], 0
	je .Lfb9d9
	lea rdi, [r15 + 8]
	mov esi, dword ptr [rip + peds_data_3ed038]
	call resolve_object_of_type
	test rax, rax
	je .Lfb9d9
	mov rdi, rax
	call qword ptr [rip + peds_block_3ed000]
	jmp .Lfb9db
.Lfb9d9:
	xor eax, eax
.Lfb9db:
	lea rcx, [rax - 65536]
	movabs rdx, 140737488289792
	cmp rcx, rdx
	mov ecx, 0
	cmovae rax, rcx
	cmp rax, qword ptr [r14 + r13]
	je .Lfbad3
.Lfba02:
	mov ecx, 1
	xchg dword ptr [r15 + 28], ecx
	test ecx, ecx
	je .Lfbaad
	xor ecx, ecx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfba20:
	pause
	mov edx, 1
	xchg dword ptr [r15 + 28], edx
	test edx, edx
	je .Lfba82
	pause
	mov edx, 1
	xchg dword ptr [r15 + 28], edx
	test edx, edx
	je .Lfba8e
	pause
	mov edx, 1
	xchg dword ptr [r15 + 28], edx
	test edx, edx
	je .Lfba95
	pause
	mov edx, 1
	xchg dword ptr [r15 + 28], edx
	test edx, edx
	je .Lfba9c
	pause
	cmp ecx, 4294767301
	je .Lfbad3
	mov edx, 1
	xchg dword ptr [r15 + 28], edx
	add ecx, -5
	test edx, edx
	jne .Lfba20
	not ecx
	cmp ecx, 199998
	jbe .Lfbaad
	jmp .Lfbad3
.Lfba82:
	neg ecx
	cmp ecx, 199998
	jbe .Lfbaad
	jmp .Lfbad3
.Lfba8e:
	mov edx, 1
	jmp .Lfbaa1
.Lfba95:
	mov edx, 2
	jmp .Lfbaa1
.Lfba9c:
	mov edx, 3
.Lfbaa1:
	sub edx, ecx
	mov ecx, edx
	cmp ecx, 199998
	ja .Lfbad3
.Lfbaad:
	mov dword ptr [r15 + 68], 0
	xorps xmm0, xmm0
	movups xmmword ptr [r15 + 32], xmm0
	mov byte ptr [r15 + 72], 0
	mov byte ptr [r15 + 64], 0
	mov qword ptr [r14 + r13], rax
	mov dword ptr [r15 + 28], 0
.Lfbad3:
	mov eax, dword ptr [rip + peds_int_3ed0a4]
	cmp eax, dword ptr [r15 + 24]
	js .Lfb970
	mov dword ptr [r15 + 24], 0
	jmp .Lfb970
.Lfbaf0:
	mov dword ptr [rip + peds_long_3ed0b0], r12d
	mov dword ptr [rip + peds_int_3ed0a8], r12d
	mov r12, qword ptr [rip + peds_long_3ed098]
	mov eax, dword ptr [rip + peds_int_3ed094]
	lea r13, [r12 + 5632]
	xor ecx, ecx
	xorps xmm0, xmm0
	jmp .Lfbb2d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lfbb20:
	add rcx, 104
	cmp rcx, 66560
	je .Lfbb78
.Lfbb2d:
	cmp byte ptr [r13 + rcx], 0
	je .Lfbb20
	mov edx, dword ptr [r13 + rcx + 48]
	test edx, edx
	je .Lfbb20
	mov esi, ebx
	sub esi, edx
	js .Lfbb20
	lea rdx, [rcx + r13]
	movups xmmword ptr [rdx + 80], xmm0
	movups xmmword ptr [rdx + 64], xmm0
	movups xmmword ptr [rdx + 48], xmm0
	movups xmmword ptr [rdx + 32], xmm0
	movups xmmword ptr [rdx + 16], xmm0
	movups xmmword ptr [rdx], xmm0
	mov qword ptr [rdx + 96], 0
	dec eax
	mov dword ptr [rip + peds_int_3ed094], eax
	mov byte ptr [rip + peds_byte_3ed0a0], 1
	jmp .Lfbb20
.Lfbb78:
	test eax, eax
	je .Lfbd24
	mov r14d, 5632
	mov r15d, 5632
	jmp .Lfbbd9
.Lfbb8e:
	shr rax, 32
	mov rdi, rbx
	mov rbx, rax
	call count_skeleton_bones
	cmp eax, ebx
	mov eax, 4294967295
	cmovbe ebx, eax
	mov r14d, ebx
.Lfbbaa:
	mov dword ptr [r13 + 40], r14d
	mov r14d, 5632
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfbbc0:
	lea r13, [r12 + r15]
	add r13, 104
	add r15, 104
	cmp r15, 72192
	je .Lfbd24
.Lfbbd9:
	cmp byte ptr [r13], 0
	je .Lfbbc0
	mov rax, qword ptr [rip + peds_long_3ed098]
	add rax, r14
	jmp .Lfbbf4
	.byte 0x0f,0x1f,0x40,0x00
.Lfbbf0:
	add rax, 104
.Lfbbf4:
	cmp rax, r13
	je .Lfbc20
	cmp byte ptr [rax], 0
	je .Lfbbf0
	mov rcx, qword ptr [rax + 16]
	cmp rcx, qword ptr [r13 + 16]
	jne .Lfbbf0
	mov rcx, qword ptr [r13 + 24]
	cmp qword ptr [rax + 24], rcx
	jne .Lfbbf0
	mov rbx, qword ptr [rax + 32]
	cmp rbx, qword ptr [r13 + 32]
	je .Lfbbc0
	jmp .Lfbc79
	.byte 0x66,0x90
.Lfbc20:
	cmp qword ptr [rip + peds_block_3ed000], 0
	je .Lfbc50
	lea rdi, [r13 + 16]
	mov esi, dword ptr [rip + peds_data_3ed038]
	call resolve_object_of_type
	test rax, rax
	je .Lfbc50
	mov rdi, rax
	call qword ptr [rip + peds_block_3ed000]
	mov rbx, rax
	jmp .Lfbc52
	.byte 0x0f,0x1f,0x40,0x00
.Lfbc50:
	xor ebx, ebx
.Lfbc52:
	lea rax, [rbx - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	mov eax, 0
	cmovae rbx, rax
	cmp rbx, qword ptr [r13 + 32]
	je .Lfbbc0
.Lfbc79:
	mov byte ptr [rip + peds_byte_3ed0a0], 1
	mov qword ptr [r13 + 32], rbx
	test rbx, rbx
	je .Lfbbc0
	cmp byte ptr [r13 + 1], 0
	je .Lfbbc0
	mov r14d, dword ptr [r13 + 44]
	mov rax, qword ptr [rip + peds_data_3ed008]
	mov rdi, rbx
	mov esi, r14d
	mov qword ptr [rbp - 48], rax
	call rax
	test al, 1
	jne .Lfbb8e
	mov ecx, 648
	lea rax, [rip + peds_data_1bc810]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfbcd0:
	cmp dword ptr [rax - 16], r14d
	je .Lfbcf6
	cmp dword ptr [rax - 8], r14d
	je .Lfbcfc
	cmp dword ptr [rax], r14d
	je .Lfbd00
	add rax, 24
	add rcx, -24
	jne .Lfbcd0
	mov r14d, 4294967295
	jmp .Lfbbaa
.Lfbcf6:
	add rax, -16
	jmp .Lfbd00
.Lfbcfc:
	add rax, -8
.Lfbd00:
	mov esi, dword ptr [rax + 4]
	mov r14d, 4294967295
	test esi, esi
	je .Lfbbaa
	mov rdi, rbx
	call qword ptr [rbp - 48]
	test al, 1
	jne .Lfbb8e
	jmp .Lfbbaa
.Lfbd24:
	cmp byte ptr [rip + peds_byte_3ed0a0], 0
	je .Lfbff7
	mov ecx, dword ptr [rip + peds_int_3ed0c4]
	mov eax, 1
	sub rax, rcx
	mov rdx, qword ptr [rip + peds_long_3ed098]
	imul r11, rax, 36872
	mov ecx, dword ptr [rdx + r11 + 72192]
	test ecx, ecx
	jne .Lfbfee
	mov dword ptr [rbp - 48], ecx
	lea rsi, [r11 + rdx]
	add rsi, 72196
	mov dword ptr [r11 + rdx + 72196], 0
	mov rdi, qword ptr [rip + peds_long_3ed098]
	lea rbx, [rdi + 5632]
	lea r9, [rbp - 96]
	mov r10d, 5632
	xor r8d, r8d
	add rdx, r11
	xor r14d, r14d
	xor r15d, r15d
	xor r11d, r11d
	jmp .Lfbdd9
.Lfbda0:
	mov ecx, r11d
	sub ecx, dword ptr [r14 + 8]
	mov dword ptr [r14 + 12], ecx
	inc r8d
	mov dword ptr [rsi], r8d
	mov r14d, r8d
	mov r15d, r8d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfbdc0:
	lea rbx, [rdi + r10]
	add rbx, 104
	add r10, 104
	cmp r10, 72192
	je .Lfbfde
.Lfbdd9:
	cmp byte ptr [rbx], 0
	je .Lfbdc0
	mov r12, qword ptr [rbx + 32]
	test r12, r12
	je .Lfbdc0
	test r15d, r15d
	je .Lfbe10
	mov r13d, r15d
	shl r13, 4
	xor ecx, ecx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfbe00:
	cmp qword ptr [rsi + rcx + 4], r12
	je .Lfbdc0
	add rcx, 16
	cmp r13, rcx
	jne .Lfbe00
.Lfbe10:
	mov r15d, 64
	cmp r14d, 64
	jne .Lfbe24
	mov r14d, 64
	jmp .Lfbdc0
.Lfbe24:
	mov ecx, r14d
	shl rcx, 4
	lea r14, [rcx + rdx]
	add r14, 72200
	mov qword ptr [rcx + rdx + 72200], r12
	mov dword ptr [rcx + rdx + 72208], r11d
	mov dword ptr [rcx + rdx + 72212], 0
	mov r15d, 5684
	jmp .Lfbe71
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lfbe60:
	add r15, 104
	cmp r15, 72244
	je .Lfbf02
.Lfbe71:
	cmp byte ptr [rdi + r15 - 52], 0
	je .Lfbe60
	mov rcx, qword ptr [rdi + r15 - 20]
	cmp rcx, qword ptr [rbx + 32]
	jne .Lfbe60
	cmp qword ptr [rdi + r15 - 44], 0
	je .Lfbe60
	mov ecx, dword ptr [rdi + r15 - 12]
	movups xmm0, xmmword ptr [rdi + r15 + 32]
	movups xmmword ptr [r9 + 32], xmm0
	movups xmm0, xmmword ptr [rdi + r15 + 16]
	movups xmmword ptr [r9 + 16], xmm0
	movups xmm0, xmmword ptr [rdi + r15]
	movups xmmword ptr [r9], xmm0
	mov r12d, r11d
	inc r11d
	imul r12, r12, 56
	mov dword ptr [r12 + rdx + 73224], ecx
	mov byte ptr [r12 + rdx + 73228], 1
	movups xmm0, xmmword ptr [rbp - 99]
	movups xmm1, xmmword ptr [rbp - 83]
	movups xmm2, xmmword ptr [rbp - 67]
	movups xmmword ptr [r12 + rdx + 73229], xmm0
	movups xmmword ptr [r12 + rdx + 73245], xmm1
	movups xmmword ptr [r12 + rdx + 73261], xmm2
	mov ecx, dword ptr [rbp - 52]
	mov dword ptr [r12 + rdx + 73276], ecx
	jmp .Lfbe60
.Lfbf02:
	mov r15d, 5684
	jmp .Lfbf21
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lfbf10:
	add r15, 104
	cmp r15, 72244
	je .Lfbda0
.Lfbf21:
	cmp byte ptr [rdi + r15 - 52], 0
	je .Lfbf10
	mov rcx, qword ptr [rdi + r15 - 20]
	cmp rcx, qword ptr [rbx + 32]
	jne .Lfbf10
	cmp qword ptr [rdi + r15 - 44], 0
	jne .Lfbf10
	mov ecx, dword ptr [rdi + r15 - 12]
	movups xmm0, xmmword ptr [rdi + r15 + 32]
	movups xmmword ptr [r9 + 32], xmm0
	movups xmm0, xmmword ptr [rdi + r15 + 16]
	movups xmmword ptr [r9 + 16], xmm0
	movups xmm0, xmmword ptr [rdi + r15]
	movups xmmword ptr [r9], xmm0
	mov r12d, r11d
	inc r11d
	imul r12, r12, 56
	mov dword ptr [r12 + rdx + 73224], ecx
	mov byte ptr [r12 + rdx + 73228], 0
	movups xmm0, xmmword ptr [rbp - 99]
	movups xmm1, xmmword ptr [rbp - 83]
	movups xmm2, xmmword ptr [rbp - 67]
	movups xmmword ptr [r12 + rdx + 73229], xmm0
	movups xmmword ptr [r12 + rdx + 73245], xmm1
	movups xmmword ptr [r12 + rdx + 73261], xmm2
	mov ecx, dword ptr [rbp - 52]
	mov dword ptr [r12 + rdx + 73276], ecx
	jmp .Lfbf10
.Lfbfb2:
	cmp byte ptr [rip + peds_byte_3ed0a0], 0
	jne .Lfb956
	cmp dword ptr [rip + peds_int_3ed0a8], 0
	jne .Lfb956
	cmp byte ptr [rip + peds_byte_3ed0ac], 1
	je .Lfb956
	jmp .Lfc0d3
.Lfbfde:
	xchg dword ptr [rip + peds_int_3ed0c4], eax
	mov dword ptr [rip + peds_int_3ed0c0], r8d
	mov ecx, dword ptr [rbp - 48]
.Lfbfee:
	test ecx, ecx
	setne byte ptr [rip + peds_byte_3ed0a0]
.Lfbff7:
	call are_cloth_pose_functions_set
	test al, al
	je .Lfc0d3
	cmp byte ptr [rip + peds_byte_3ed088], 0
	jne .Lfc023
	cmp dword ptr [rip + peds_int_3ed0a8], 0
	jne .Lfc023
	cmp byte ptr [rip + peds_byte_3ed0ac], 1
	jne .Lfc0d3
.Lfc023:
	call init_cloth_pose_table
	mov r14, qword ptr [rip + peds_long_3ed098]
	mov eax, dword ptr [rip + peds_int_3ed0c4]
	mov qword ptr [rbp - 48], rax
	mov byte ptr [rip + peds_byte_3ed0ac], 0
	lea r12, [r14 + 8]
	xor r13d, r13d
	jmp .Lfc07e
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lfc050:
	mov byte ptr [rip + peds_byte_3ed0ac], 1
	movzx edx, r15b
	mov rdi, rax
	mov rsi, rbx
	call apply_pose_to_cloth
	cmp eax, 2
	sete al
.Lfc06c:
	or byte ptr [r14 + r13 + 72], al
.Lfc071:
	add r13, 88
	cmp r13, 5632
	je .Lfc0e2
.Lfc07e:
	mov rbx, qword ptr [r14 + r13]
	test rbx, rbx
	je .Lfc071
	cmp byte ptr [r14 + r13 + 72], 0
	je .Lfc0a0
.Lfc08f:
	xor r15d, r15d
	jmp .Lfc0bb
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfc0a0:
	mov eax, dword ptr [r14 + r13 + 68]
	test eax, eax
	je .Lfc08f
	mov ecx, dword ptr [rip + peds_int_3ed0a4]
	sub ecx, eax
	cmp ecx, 450
	setae r15b
.Lfc0bb:
	lea rdi, [r12 + r13]
	mov esi, dword ptr [rip + peds_data_3ed038]
	call resolve_object_of_type
	test rax, rax
	jne .Lfc050
	xor eax, eax
	jmp .Lfc06c
.Lfc0d3:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lfc0e2:
	cmp byte ptr [rip + peds_byte_3ed088], 0
	je .Lfc219
	imul rax, qword ptr [rbp - 48], 36872
	lea r15, [r14 + rax]
	add r15, 72196
	xor r12d, r12d
	add r14, rax
	mov r13d, 5632
	jmp .Lfc120
.Lfc110:
	inc r12
	cmp byte ptr [rip + peds_byte_3ed088], 0
	je .Lfc219
.Lfc120:
	mov eax, dword ptr [r15]
	cmp r12, rax
	jae .Lfc219
	mov rax, r12
	shl rax, 4
	mov rcx, qword ptr [rax + r14 + 72200]
	mov edx, dword ptr [rip + peds_int_3ed0a8]
	test edx, edx
	je .Lfc18d
	mov rdx, qword ptr [rip + peds_long_3ed098]
	xor esi, esi
	.byte 0x66,0x90
.Lfc150:
	mov rdi, qword ptr [rdx + rsi]
	cmp rdi, rcx
	je .Lfc110
	mov rdi, qword ptr [rdx + rsi + 88]
	cmp rdi, rcx
	je .Lfc110
	mov rdi, qword ptr [rdx + rsi + 176]
	cmp rdi, rcx
	je .Lfc110
	mov rdi, qword ptr [rdx + rsi + 264]
	cmp rdi, rcx
	je .Lfc110
	add rsi, 352
	cmp rsi, 5632
	jne .Lfc150
.Lfc18d:
	add rax, r14
	add rax, 72200
	mov rdi, qword ptr [rip + peds_long_3ed098]
	add rdi, r13
	mov ecx, 66560
	jmp .Lfc1c4
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfc1b0:
	add rdi, 208
	add rcx, -208
	je .Lfc110
.Lfc1c4:
	cmp byte ptr [rdi], 0
	je .Lfc1d2
	mov rbx, qword ptr [rdi + 32]
	cmp rbx, qword ptr [rax]
	je .Lfc1e8
.Lfc1d2:
	cmp byte ptr [rdi + 104], 0
	je .Lfc1b0
	mov rbx, qword ptr [rdi + 136]
	cmp rbx, qword ptr [rax]
	jne .Lfc1b0
	add rdi, 104
.Lfc1e8:
	add rdi, 16
	mov esi, dword ptr [rip + peds_data_3ed038]
	call resolve_object_of_type
	test rax, rax
	je .Lfc110
	mov byte ptr [rip + peds_byte_3ed0ac], 1
	mov rdi, rax
	mov rsi, rbx
	xor edx, edx
	call apply_pose_to_cloth
	jmp .Lfc110
.Lfc219:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp age_pose_tree_records
	.byte 0x0f,0x1f,0x40,0x00
	.size update_bone_overrides_tick, . - update_bone_overrides_tick
.endif

// Resolves a ped handle to its underlying object pointer if valid.
.ifndef FROM_C_get_ped_skeleton_object
	.section .text.get_ped_skeleton_object,"ax",@progbits
	.globl get_ped_skeleton_object
	.type get_ped_skeleton_object,@function
get_ped_skeleton_object:
	cmp qword ptr [rip + peds_block_3ed000], 0
	je .Lfc259
	push rbp
	mov rbp, rsp
	mov esi, dword ptr [rip + peds_data_3ed038]
	call resolve_object_of_type
	test rax, rax
	je .Lfc25d
	mov rdi, rax
	call qword ptr [rip + peds_block_3ed000]
	jmp .Lfc25f
.Lfc259:
	xor eax, eax
	jmp .Lfc260
.Lfc25d:
	xor eax, eax
.Lfc25f:
	pop rbp
.Lfc260:
	lea rdx, [rax - 65536]
	shr rdx, 16
	xor ecx, ecx
	cmp rdx, 2147483647
	cmovb rcx, rax
	mov rax, rcx
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size get_ped_skeleton_object, . - get_ped_skeleton_object
.endif

// Registers a ped so its pose is reported for a limited time.
.ifndef FROM_C_follow_ped_pose
	.section .text.follow_ped_pose,"ax",@progbits
	.globl follow_ped_pose
	.type follow_ped_pose,@function
follow_ped_pose:
	cmp qword ptr [rip + peds_block_3ed000], 0
	je .Lfc359
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, esi
	mov r15, rdi
	mov esi, dword ptr [rip + peds_data_3ed038]
	call resolve_object_of_type
	test rax, rax
	je .Lfc443
	mov rdi, rax
	call qword ptr [rip + peds_block_3ed000]
	mov r14, rax
	movabs rax, -140737488355328
	lea rcx, [r14 + rax]
	or rax, 65536
	cmp rcx, rax
	jb .Lfc443
	call install_bone_override_hooks
	test al, al
	je .Lfc443
	mov rax, qword ptr [rip + peds_long_3ed098]
	mov rdx, qword ptr [r15]
	mov rsi, qword ptr [r15 + 8]
	xor r12d, r12d
	xor ecx, ecx
	jmp .Lfc31f
	nop dword ptr [rax]
.Lfc300:
	lea r12, [rax + rcx]
	test rdi, rdi
	cmovne r12, rdi
	test r8d, r8d
	cmovne r12, rdi
	add rcx, 88
	cmp rcx, 5632
	je .Lfc35c
.Lfc31f:
	mov rdi, r12
	mov r8d, dword ptr [rax + rcx + 24]
	test r8d, r8d
	je .Lfc300
	cmp qword ptr [rax + rcx + 8], rdx
	jne .Lfc300
	cmp qword ptr [rax + rcx + 16], rsi
	jne .Lfc300
	test ebx, ebx
	je .Lfc3f8
	mov edx, dword ptr [rip + peds_int_3ed0a4]
	lea esi, [rdx + rbx]
	cmp esi, 1
	adc edx, ebx
	mov dword ptr [rax + rcx + 24], edx
	jmp .Lfc48d
.Lfc359:
	xor eax, eax
	ret
.Lfc35c:
	test r12, r12
	je .Lfc443
	cmp qword ptr [r12 + 80], 0
	jne .Lfc386
	mov edi, 109568
	call qword ptr [rip + peds_block_3ed040]
	mov qword ptr [r12 + 80], rax
	test rax, rax
	je .Lfc443
.Lfc386:
	mov eax, 1
	xchg dword ptr [r12 + 28], eax
	test eax, eax
	je .Lfc425
	xor eax, eax
.Lfc39a:
	pause
	mov ecx, 1
	xchg dword ptr [r12 + 28], ecx
	test ecx, ecx
	je .Lfc403
	pause
	mov ecx, 1
	xchg dword ptr [r12 + 28], ecx
	test ecx, ecx
	je .Lfc407
	pause
	mov ecx, 1
	xchg dword ptr [r12 + 28], ecx
	test ecx, ecx
	je .Lfc40e
	pause
	mov ecx, 1
	xchg dword ptr [r12 + 28], ecx
	test ecx, ecx
	je .Lfc415
	pause
	cmp eax, 4294767301
	je .Lfc443
	mov ecx, 1
	xchg dword ptr [r12 + 28], ecx
	add eax, -5
	test ecx, ecx
	jne .Lfc39a
	not eax
	jmp .Lfc41e
.Lfc3f8:
	xor edx, edx
	mov dword ptr [rax + rcx + 24], edx
	jmp .Lfc48d
.Lfc403:
	neg eax
	jmp .Lfc41e
.Lfc407:
	mov ecx, 1
	jmp .Lfc41a
.Lfc40e:
	mov ecx, 2
	jmp .Lfc41a
.Lfc415:
	mov ecx, 3
.Lfc41a:
	sub ecx, eax
	mov eax, ecx
.Lfc41e:
	cmp eax, 199998
	ja .Lfc443
.Lfc425:
	movups xmm0, xmmword ptr [r15]
	movups xmmword ptr [r12 + 8], xmm0
	test ebx, ebx
	je .Lfc44e
	mov eax, dword ptr [rip + peds_int_3ed0a4]
	lea ecx, [rax + rbx]
	cmp ecx, 1
	adc eax, ebx
	jmp .Lfc450
.Lfc443:
	xor eax, eax
.Lfc445:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lfc44e:
	xor eax, eax
.Lfc450:
	mov dword ptr [r12 + 24], eax
	xorps xmm0, xmm0
	movups xmmword ptr [r12 + 32], xmm0
	mov byte ptr [r12 + 64], 0
	movups xmmword ptr [r12 + 48], xmm0
	mov dword ptr [r12 + 68], 0
	mov byte ptr [r12 + 72], 0
	mov qword ptr [r12], r14
	mov dword ptr [r12 + 28], 0
	lock
	inc dword ptr [rip + peds_int_3ed0a8]
.Lfc48d:
	mov al, 1
	jmp .Lfc445
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size follow_ped_pose, . - follow_ped_pose
.endif

// Calls a callback with the captured pose of each followed ped.
.ifndef FROM_C_report_followed_ped_poses
	.section .text.report_followed_ped_poses,"ax",@progbits
	.globl report_followed_ped_poses
	.type report_followed_ped_poses,@function
report_followed_ped_poses:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov qword ptr [rbp - 160], rdi
	mov rax, qword ptr [rip + peds_long_3ed098]
	lea rcx, [rax + 397888]
	lea rdx, [rax + 348736]
	lea rbx, [rax + 447040]
	test rax, rax
	cmove rcx, rax
	mov qword ptr [rbp - 88], rcx
	cmove rdx, rax
	mov qword ptr [rbp - 80], rdx
	cmove rbx, rax
	cmp dword ptr [rip + peds_int_3ed0a8], 0
	je .Lfca3f
	mov edi, dword ptr [rip + peds_int_1fa1a0]
	add edi, -2
	lea rax, [rbx + 4]
	mov qword ptr [rbp - 144], rax
	mov r9b, 1
	xor eax, eax
	mov qword ptr [rbp - 64], rax
	xor r8d, r8d
	mov qword ptr [rbp - 152], rbx
	mov qword ptr [rbp - 120], rdi
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfc530:
	mov eax, 0
	test r8d, r8d
	je .Lfc562
	lea eax, [rdi + r8]
	cdqe
	imul rcx, rax, -2113396605
	shr rcx, 32
	add ecx, eax
	mov edx, ecx
	shr edx, 31
	sar ecx, 5
	add ecx, edx
	mov edx, ecx
	shl edx, 6
	sub ecx, edx
	add eax, ecx
	inc eax
.Lfc562:
	mov r10, qword ptr [rip + peds_long_3ed098]
	movsxd rcx, eax
	imul r14, rcx, 88
	cmp qword ptr [r10 + r14], 0
	je .Lfca20
	mov edx, dword ptr [r10 + r14 + 36]
	cmp edx, dword ptr [r10 + r14 + 40]
	je .Lfca20
	lea r11, [r10 + r14]
	add r11, 28
	mov edx, 1
	xchg dword ptr [r10 + r14 + 28], edx
	test edx, edx
	je .Lfc646
	xor edx, edx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfc5b0:
	pause
	mov esi, 1
	xchg dword ptr [r11], esi
	test esi, esi
	je .Lfc614
	pause
	mov esi, 1
	xchg dword ptr [r11], esi
	test esi, esi
	je .Lfc623
	pause
	mov esi, 1
	xchg dword ptr [r11], esi
	test esi, esi
	je .Lfc62a
	pause
	mov esi, 1
	xchg dword ptr [r11], esi
	test esi, esi
	je .Lfc631
	pause
	cmp edx, 4294767301
	je .Lfca20
	mov esi, 1
	xchg dword ptr [r11], esi
	add edx, -5
	test esi, esi
	jne .Lfc5b0
	not edx
	cmp edx, 199998
	jbe .Lfc646
	jmp .Lfca20
.Lfc614:
	neg edx
	cmp edx, 199998
	jbe .Lfc646
	jmp .Lfca20
.Lfc623:
	mov esi, 1
	jmp .Lfc636
.Lfc62a:
	mov esi, 2
	jmp .Lfc636
.Lfc631:
	mov esi, 3
.Lfc636:
	sub esi, edx
	mov edx, esi
	cmp edx, 199998
	ja .Lfca20
.Lfc646:
	mov qword ptr [rbp - 128], r11
	mov qword ptr [rbp - 136], r8
	lea rsi, [r10 + r14]
	lea rdx, [r10 + r14]
	add rdx, 36
	mov r13d, dword ptr [r10 + r14 + 32]
	mov qword ptr [rbp - 56], rsi
	mov rsi, qword ptr [rsi]
	mov qword ptr [rbp - 112], rsi
	mov esi, dword ptr [rdx]
	mov dword ptr [rdx + 4], esi
	test eax, eax
	je .Lfc69e
	imul rcx, rcx, -2113396605
	shr rcx, 32
	add ecx, eax
	mov edx, ecx
	shr edx, 31
	sar ecx, 5
	add ecx, edx
	mov edx, ecx
	shl edx, 6
	sub ecx, edx
	add eax, ecx
	inc eax
	mov dword ptr [rip + peds_int_1fa1a0], eax
.Lfc69e:
	mov qword ptr [rbp - 104], r10
	mov qword ptr [rbp - 96], r14
	mov rbx, qword ptr [r10 + r14 + 80]
	lea r12d, [r13 + 2*r13]
	shl r12, 4
	mov r14, qword ptr [rbp - 88]
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r12
	call memcpy_import
	mov r15, qword ptr [rbp - 80]
	mov rdi, r15
	mov rsi, r14
	mov rdx, r12
	mov r12, r13
	call memcpy_import
	mov qword ptr [rbp - 72], rbx
	lea rsi, [rbx + 98304]
	lea rax, [2*r13]
	lea rdx, [rax + 4*rax]
	mov rbx, qword ptr [rbp - 152]
	mov rdi, rbx
	call memcpy_import
	mov r14, qword ptr [rbp - 128]
	mov dword ptr [r14], 0
	mov r13, qword ptr [rbp - 112]
	mov qword ptr [rbp - 208], r13
	mov dword ptr [rbp - 200], r12d
	mov qword ptr [rbp - 192], r15
	mov qword ptr [rbp - 184], rbx
	lea rdi, [rbp - 208]
	call qword ptr [rbp - 160]
	mov r9d, eax
	mov eax, 1
	xchg dword ptr [r14], eax
	test eax, eax
	mov rdi, qword ptr [rbp - 120]
	mov r8, qword ptr [rbp - 136]
	je .Lfc7f2
	xor eax, eax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lfc760:
	pause
	mov ecx, 1
	xchg dword ptr [r14], ecx
	test ecx, ecx
	je .Lfc7c2
	pause
	mov ecx, 1
	xchg dword ptr [r14], ecx
	test ecx, ecx
	je .Lfc7d0
	pause
	mov ecx, 1
	xchg dword ptr [r14], ecx
	test ecx, ecx
	je .Lfc7d7
	pause
	mov ecx, 1
	xchg dword ptr [r14], ecx
	test ecx, ecx
	je .Lfc7de
	pause
	cmp eax, 4294767301
	je .Lfca20
	mov ecx, 1
	xchg dword ptr [r14], ecx
	add eax, -5
	test ecx, ecx
	jne .Lfc760
	not eax
	cmp eax, 199998
	jbe .Lfc7f2
	jmp .Lfca20
.Lfc7c2:
	neg eax
	cmp eax, 199998
	jbe .Lfc7f2
	jmp .Lfca20
.Lfc7d0:
	mov ecx, 1
	jmp .Lfc7e3
.Lfc7d7:
	mov ecx, 2
	jmp .Lfc7e3
.Lfc7de:
	mov ecx, 3
.Lfc7e3:
	sub ecx, eax
	mov eax, ecx
	cmp eax, 199998
	ja .Lfca20
.Lfc7f2:
	mov rax, qword ptr [rbp - 56]
	cmp qword ptr [rax], r13
	jne .Lfc993
	mov rdx, qword ptr [rbp - 104]
	mov rsi, qword ptr [rbp - 96]
	lea rax, [rdx + rsi]
	add rax, 32
	cmp dword ptr [rax], r12d
	jne .Lfc9b5
	mov byte ptr [rdx + rsi + 64], 0
	mov rax, qword ptr [rbp - 64]
	inc eax
	mov qword ptr [rbp - 64], rax
	test r12d, r12d
	je .Lfc9b5
	mov byte ptr [rbp - 41], r9b
	lea rax, [rdx + rsi]
	add rax, 64
	mov qword ptr [rbp - 56], rax
	mov rax, qword ptr [rbp - 72]
	lea r14, [rax + 108544]
	lea rax, [r12 + 2*r12]
	mov qword ptr [rbp - 176], rax
	mov rbx, qword ptr [rbp - 144]
	xor r13d, r13d
	jmp .Lfc888
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfc870:
	add r13, 3
	add rbx, 10
	inc r14
	cmp qword ptr [rbp - 176], r13
	je .Lfc999
.Lfc888:
	movzx r12d, word ptr [rbx - 2]
	movzx eax, word ptr [rbx]
	mov word ptr [rbp - 112], ax
	cmp word ptr [rbx - 4], 0
	mov byte ptr [r14], 0
	js .Lfc8ed
	mov r15d, r13d
	shl r15, 4
	mov rax, qword ptr [rbp - 80]
	lea rdi, [rax + r15]
	mov rax, qword ptr [rbp - 88]
	lea rsi, [rax + r15]
	mov edx, 16
	mov qword ptr [rbp - 168], rdi
	call memcmp
	test eax, eax
	je .Lfc8ed
	mov rax, qword ptr [rbp - 168]
	movups xmm0, xmmword ptr [rax]
	mov rax, qword ptr [rbp - 72]
	movups xmmword ptr [rax + r15 + 49152], xmm0
	or byte ptr [r14], 1
	mov rax, qword ptr [rbp - 56]
	mov byte ptr [rax], 1
.Lfc8ed:
	test r12w, r12w
	js .Lfc939
	lea r15d, [r13 + 1]
	shl r15, 4
	mov rax, qword ptr [rbp - 80]
	lea r12, [rax + r15]
	mov rax, qword ptr [rbp - 88]
	lea rsi, [rax + r15]
	mov edx, 16
	mov rdi, r12
	call memcmp
	test eax, eax
	je .Lfc939
	movups xmm0, xmmword ptr [r12]
	mov rax, qword ptr [rbp - 72]
	movups xmmword ptr [rax + r15 + 49152], xmm0
	or byte ptr [r14], 2
	mov rax, qword ptr [rbp - 56]
	mov byte ptr [rax], 1
.Lfc939:
	cmp word ptr [rbp - 112], 0
	js .Lfc870
	lea r15d, [r13 + 2]
	shl r15, 4
	mov rax, qword ptr [rbp - 80]
	lea r12, [rax + r15]
	mov rax, qword ptr [rbp - 88]
	lea rsi, [rax + r15]
	mov edx, 16
	mov rdi, r12
	call memcmp
	test eax, eax
	je .Lfc870
	movups xmm0, xmmword ptr [r12]
	mov rax, qword ptr [rbp - 72]
	movups xmmword ptr [rax + r15 + 49152], xmm0
	or byte ptr [r14], 4
	mov rax, qword ptr [rbp - 56]
	mov byte ptr [rax], 1
	jmp .Lfc870
.Lfc993:
	mov rdx, qword ptr [rbp - 104]
	jmp .Lfc9b1
.Lfc999:
	mov rdi, qword ptr [rbp - 120]
	mov r8, qword ptr [rbp - 136]
	movzx r9d, byte ptr [rbp - 41]
	mov rdx, qword ptr [rbp - 104]
	mov r14, qword ptr [rbp - 128]
.Lfc9b1:
	mov rsi, qword ptr [rbp - 96]
.Lfc9b5:
	cmp byte ptr [rdx + rsi + 64], 0
	lea rax, [rdx + rsi + 68]
	je .Lfca06
	cmp dword ptr [rax], 0
	jne .Lfc9d4
	mov ecx, dword ptr [rip + peds_int_3ed0a4]
	cmp ecx, 1
	adc ecx, 0
	mov dword ptr [rax], ecx
.Lfc9d4:
	mov ecx, dword ptr [rdx + rsi + 24]
	test ecx, ecx
	je .Lfca11
	mov eax, dword ptr [rip + peds_int_3ed0a4]
	sub ecx, eax
	cmp ecx, 999
	ja .Lfca11
	lea rcx, [rdx + rsi]
	add rcx, 24
	lea edx, [rax + 1000]
	cmp edx, 1
	adc eax, 1000
	mov dword ptr [rcx], eax
	jmp .Lfca11
.Lfca06:
	mov dword ptr [rax], 0
	mov byte ptr [rdx + rsi + 72], 0
.Lfca11:
	mov dword ptr [r14], 0
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfca20:
	cmp dword ptr [rip + peds_int_3ed0a8], 0
	je .Lfca45
	cmp r8d, 62
	ja .Lfca45
	inc r8d
	mov eax, r9d
	and al, 1
	jne .Lfc530
	jmp .Lfca45
.Lfca3f:
	xor eax, eax
	mov qword ptr [rbp - 64], rax
.Lfca45:
	mov rax, qword ptr [rbp - 64]
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size report_followed_ped_poses, . - report_followed_ped_poses
.endif

// Unsure: returns one stored pose system value.
.ifndef FROM_C_get_pose_report_value
	.section .text.get_pose_report_value,"ax",@progbits
	.globl get_pose_report_value
	.type get_pose_report_value,@function
get_pose_report_value:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + peds_long_3ed0b0]
	mov edx, dword ptr [rip + peds_int_3ed0b8]
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_pose_report_value, . - get_pose_report_value
.endif

// Fills a structure with counters and per-ped figures of the pose system.
.ifndef FROM_C_get_pose_statistics
	.section .text.get_pose_statistics,"ax",@progbits
	.globl get_pose_statistics
	.type get_pose_statistics,@function
get_pose_statistics:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 112], xmm0
	movups xmmword ptr [rdi + 96], xmm0
	movups xmmword ptr [rdi + 80], xmm0
	movups xmmword ptr [rdi + 64], xmm0
	movups xmmword ptr [rdi + 48], xmm0
	movups xmmword ptr [rdi + 32], xmm0
	movups xmmword ptr [rdi + 16], xmm0
	movups xmmword ptr [rdi], xmm0
	mov dword ptr [rdi + 128], 0
	cmp dword ptr [rip + peds_int_3ed0a8], 0
	je .Lfce06
	mov r15, qword ptr [rip + peds_long_3ed098]
	cmp qword ptr [r15], 0
	je .Lfce06
	mov eax, 1
	xchg dword ptr [r15 + 28], eax
	test eax, eax
	je .Lfcb83
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfcb00:
	pause
	mov ecx, 1
	xchg dword ptr [r15 + 28], ecx
	test ecx, ecx
	je .Lfcb5d
	pause
	mov ecx, 1
	xchg dword ptr [r15 + 28], ecx
	test ecx, ecx
	je .Lfcb61
	pause
	mov ecx, 1
	xchg dword ptr [r15 + 28], ecx
	test ecx, ecx
	je .Lfcb68
	pause
	mov ecx, 1
	xchg dword ptr [r15 + 28], ecx
	test ecx, ecx
	je .Lfcb6f
	pause
	cmp eax, 4294767301
	je .Lfce06
	mov ecx, 1
	xchg dword ptr [r15 + 28], ecx
	add eax, -5
	test ecx, ecx
	jne .Lfcb00
	not eax
	jmp .Lfcb78
.Lfcb5d:
	neg eax
	jmp .Lfcb78
.Lfcb61:
	mov ecx, 1
	jmp .Lfcb74
.Lfcb68:
	mov ecx, 2
	jmp .Lfcb74
.Lfcb6f:
	mov ecx, 3
.Lfcb74:
	sub ecx, eax
	mov eax, ecx
.Lfcb78:
	cmp eax, 199998
	ja .Lfce06
.Lfcb83:
	mov rdi, qword ptr [r15]
	lea rsi, [rbx + 12]
	mov edx, 6
	call list_ped_pose_trees
	mov dword ptr [rbx + 8], eax
	mov rsi, qword ptr [r15]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 64], rax
	mov r14, qword ptr [r15]
	lea rdi, [rbp - 56]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov r12, qword ptr [rbp - 56]
	add r14, 472
	lea rdi, [rbp - 56]
	mov edx, 4
	mov rsi, r14
	call memcpy_import
	cmp byte ptr [r15 + 64], 0
	je .Lfcdfe
	mov eax, dword ptr [rbp - 56]
	lea rax, [rax + 2*rax]
	shl rax, 5
	add rax, r12
	add rax, 48
	mov qword ptr [rbp - 72], rax
	mov r12d, 1
	xor r14d, r14d
	xor r13d, r13d
	jmp .Lfcc70
	nop
.Lfcc10:
	movaps xmm3, xmm1
	mulps xmm3, xmm2
	shufps xmm3, xmm3, 85
	mulss xmm1, xmm2
	addss xmm1, xmm3
	movaps xmm2, xmm0
	mulss xmm2, xmm4
	addss xmm2, xmm1
	shufps xmm0, xmm0, 85
	shufps xmm4, xmm4, 85
	mulss xmm4, xmm0
	addss xmm4, xmm2
	movaps xmm0, xmm4
	xorps xmm0, xmmword ptr [rip + block_16c1e0]
	maxss xmm0, xmm4
	xor eax, eax
	ucomiss xmm0, dword ptr [rip + peds_int_16c798]
	seta al
	add dword ptr [rbx + 4], eax
.Lfcc5a:
	inc r13
	add r12, 3
	add r14, 2
	cmp byte ptr [r15 + 64], 0
	je .Lfcdfe
.Lfcc70:
	mov eax, dword ptr [r15 + 32]
	cmp r13, rax
	jae .Lfcdfe
	mov rax, qword ptr [r15 + 80]
	test byte ptr [rax + r13 + 108544], 2
	je .Lfcc5a
	mov esi, r14d
	and esi, -2
	add rsi, qword ptr [rbp - 72]
	mov edx, 2
	lea rdi, [rbp - 56]
	call memcpy_import
	movzx eax, word ptr [rbp - 56]
	test ax, ax
	js .Lfcc5a
	inc dword ptr [rbx]
	lea rsi, [rax + 2*rax]
	shl esi, 4
	add rsi, qword ptr [rbp - 64]
	mov edx, 16
	lea rdi, [rbp - 56]
	call memcpy_import
	xorps xmm8, xmm8
	movsd xmm3, qword ptr [rbp - 56]
	movsd xmm4, qword ptr [rbp - 48]
	movaps xmm5, xmm4
	shufps xmm5, xmm4, 85
	movaps xmm0, xmm3
	mulps xmm0, xmm3
	shufps xmm0, xmm0, 85
	movaps xmm1, xmm3
	mulss xmm1, xmm3
	addss xmm1, xmm0
	movaps xmm0, xmm4
	mulss xmm0, xmm4
	addss xmm0, xmm1
	movaps xmm6, xmm5
	mulss xmm6, xmm5
	addss xmm6, xmm0
	xorps xmm2, xmm2
	ucomiss xmm6, xmm8
	xorps xmm1, xmm1
	movaps xmm0, xmmword ptr [rip + block_16c170]
	jbe .Lfcd5a
	xor eax, eax
	ucomiss xmm8, xmm5
	seta al
	lea rcx, [rip + peds_data_16d2a8]
	movss xmm0, dword ptr [rcx + 4*rax]
	sqrtss xmm6, xmm6
	divss xmm0, xmm6
	movaps xmm1, xmm3
	xorps xmm5, xmm5
	mulps xmm1, xmm5
	shufps xmm0, xmm0, 0
	mulps xmm3, xmm0
	addps xmm3, xmm1
	movaps xmm1, xmm4
	mulps xmm1, xmm5
	mulps xmm0, xmm4
	addps xmm0, xmm1
	movaps xmm1, xmm3
.Lfcd5a:
	mov rax, qword ptr [r15 + 80]
	mov ecx, r12d
	shl rcx, 4
	movsd xmm3, qword ptr [rax + rcx + 49152]
	movsd xmm5, qword ptr [rax + rcx + 49160]
	movaps xmm4, xmm3
	mulps xmm4, xmm3
	shufps xmm4, xmm4, 85
	movaps xmm6, xmm3
	mulss xmm6, xmm3
	addss xmm6, xmm4
	movaps xmm7, xmm5
	shufps xmm7, xmm5, 85
	movaps xmm4, xmm5
	mulss xmm4, xmm5
	addss xmm4, xmm6
	movaps xmm6, xmm7
	mulss xmm6, xmm7
	addss xmm6, xmm4
	ucomiss xmm6, xmm8
	movaps xmm4, xmmword ptr [rip + block_16c170]
	jbe .Lfcc10
	xor eax, eax
	ucomiss xmm8, xmm7
	seta al
	lea rcx, [rip + peds_data_16d2a8]
	movss xmm4, dword ptr [rcx + 4*rax]
	sqrtss xmm6, xmm6
	divss xmm4, xmm6
	movaps xmm2, xmm3
	xorps xmm6, xmm6
	mulps xmm2, xmm6
	shufps xmm4, xmm4, 0
	mulps xmm3, xmm4
	addps xmm3, xmm2
	movaps xmm2, xmm5
	mulps xmm2, xmm6
	mulps xmm4, xmm5
	addps xmm4, xmm2
	movaps xmm2, xmm3
	jmp .Lfcc10
.Lfcdfe:
	mov dword ptr [r15 + 28], 0
.Lfce06:
	mov rax, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_pose_statistics, . - get_pose_statistics
.endif

// Unsure: returns one pose system counter.
.ifndef FROM_C_get_pose_counter
	.section .text.get_pose_counter,"ax",@progbits
	.globl get_pose_counter
	.type get_pose_counter,@function
get_pose_counter:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + peds_int_3ed0bc]
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size get_pose_counter, . - get_pose_counter
.endif

// Clears all pose and override globals.
.ifndef FROM_C_reset_bone_override_state
	.section .text.reset_bone_override_state,"ax",@progbits
	.globl reset_bone_override_state
	.type reset_bone_override_state,@function
reset_bone_override_state:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	mov rdi, qword ptr [rip + peds_long_3ed098]
	test rdi, rdi
	je .Lfce50
	mov edx, 457280
	xor esi, esi
	call memset
.Lfce50:
	xorps xmm0, xmm0
	movups xmmword ptr [rip + peds_data_3ed080], xmm0
	movups xmmword ptr [rip + peds_block_3ed070], xmm0
	movups xmmword ptr [rip + peds_block_3ed060], xmm0
	movups xmmword ptr [rip + peds_block_3ed050], xmm0
	movups xmmword ptr [rip + peds_block_3ed040], xmm0
	movups xmmword ptr [rip + peds_block_3ed030], xmm0
	movups xmmword ptr [rip + peds_block_3ed020], xmm0
	movups xmmword ptr [rip + peds_block_3ed010], xmm0
	movups xmmword ptr [rip + peds_block_3ed000], xmm0
	mov dword ptr [rip + peds_int_3ed0a8], 0
	mov dword ptr [rip + peds_int_3ed0bc], 0
	mov dword ptr [rip + peds_int_3ed0a4], 0
	mov dword ptr [rip + peds_int_3ed094], 0
	mov dword ptr [rip + peds_int_3ed0c0], 0
	mov dword ptr [rip + peds_int_3ed0c4], 0
	mov byte ptr [rip + peds_byte_3ed0ac], 0
	mov byte ptr [rip + peds_byte_3ed090], 0
	mov byte ptr [rip + peds_byte_3ed0a0], 0
	mov qword ptr [rip + peds_long_3ed0b0], 0
	mov dword ptr [rip + peds_int_3ed0b8], 0
	movaps xmmword ptr [rbp - 16], xmm0
	movaps xmmword ptr [rbp - 32], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	lea rdi, [rbp - 64]
	xor esi, esi
	call set_cloth_pose_functions
	mov qword ptr [rip + peds_long_3ed0c8], 0
	mov qword ptr [rip + peds_long_3ed0d0], 0
	mov qword ptr [rip + peds_long_3ed0d8], 0
	add rsp, 64
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size reset_bone_override_state, . - reset_bone_override_state
.endif

// Copies a skeleton's bone matrices into a buffer and applies the overrides.
.ifndef FROM_C_build_overridden_pose
	.section .text.build_overridden_pose,"ax",@progbits
	.globl build_overridden_pose
	.type build_overridden_pose,@function
build_overridden_pose:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	xor r14d, r14d
	test rdi, rdi
	je .Lfdd35
	test rsi, rsi
	je .Lfdd35
	test rdx, rdx
	je .Lfdd35
	mov rbx, rdx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfcf80:
	mov eax, dword ptr [rip + peds_int_3ed0c4]
	mov rdx, qword ptr [rip + peds_long_3ed098]
	imul r8, rax, 36872
	lock
	inc dword ptr [rdx + r8 + 72192]
	lea r9, [rdx + r8]
	add r9, 72192
	mov edx, dword ptr [rip + peds_int_3ed0c4]
	cmp edx, eax
	je .Lfcfb8
	lock
	dec dword ptr [r9]
	jmp .Lfcf80
.Lfcfb8:
	test cl, cl
	je .Lfcfc5
	cmp byte ptr [rip + peds_byte_3ed088], 0
	je .Lfcff7
.Lfcfc5:
	mov eax, dword ptr [r9 + 4]
	test rax, rax
	je .Lfcff7
	lea r11, [r9 + 8]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfcfe0:
	cmp qword ptr [r11], rdi
	je .Lfcff1
	add r11, 16
	dec rax
	jne .Lfcfe0
	xor r11d, r11d
.Lfcff1:
	test cl, cl
	jne .Lfd05b
	jmp .Lfcffe
.Lfcff7:
	xor r11d, r11d
	test cl, cl
	jne .Lfd05b
.Lfcffe:
	mov eax, dword ptr [rip + peds_int_3ed0a8]
	test eax, eax
	je .Lfd05b
	mov eax, 264
	mov rdx, qword ptr [rip + peds_long_3ed098]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfd020:
	mov rcx, qword ptr [rdx + rax - 264]
	cmp rcx, rdi
	je .Lfd084
	mov rcx, qword ptr [rdx + rax - 176]
	cmp rcx, rdi
	je .Lfd08c
	mov rcx, qword ptr [rdx + rax - 88]
	cmp rcx, rdi
	je .Lfd094
	mov rcx, qword ptr [rdx + rax]
	cmp rcx, rdi
	je .Lfd098
	add rax, 352
	cmp rax, 5896
	jne .Lfd020
.Lfd05b:
	test r11, r11
	je .Lfd07c
	mov qword ptr [rbp - 160], rsi
	mov r15, rdi
	xor eax, eax
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 72], r9
	mov byte ptr [rbp - 41], 1
	xor eax, eax
	jmp .Lfd0b6
.Lfd07c:
	xor r14d, r14d
	jmp .Lfdd31
.Lfd084:
	add rax, -264
	jmp .Lfd098
.Lfd08c:
	add rax, -176
	jmp .Lfd098
.Lfd094:
	add rax, -88
.Lfd098:
	mov qword ptr [rbp - 160], rsi
	mov r15, rdi
	mov qword ptr [rbp - 72], r9
	add rdx, rax
	mov qword ptr [rbp - 64], rdx
	test r11, r11
	setne byte ptr [rbp - 41]
	mov al, 1
.Lfd0b6:
	mov qword ptr [rbp - 152], rax
	mov edi, 213536
	mov ecx, 1
	mov r10d, 200000
	mov r8d, 145936
	xor r14d, r14d
	movabs r9, -6148914691236517205
	xor r12d, r12d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfd0f0:
	mov rax, rcx
	mul r9
	mov rsi, rdx
	mov r13, r12
	mov rax, r12
	mul r9
	shr rdx
	imul rax, rdx, 202800
	mov rdx, r8
	sub rdx, rax
	mov r12, qword ptr [rip + peds_long_3ed098]
	mov eax, 1
	xchg dword ptr [r12 + rdx], eax
	test eax, eax
	je .Lfd172
	shr rsi
	imul rax, rsi, 202800
	pause
	mov rdx, rdi
	sub rdx, rax
	mov r12, qword ptr [rip + peds_long_3ed098]
	mov eax, 1
	xchg dword ptr [r12 + rdx], eax
	test eax, eax
	je .Lfd1a2
	pause
	add rdi, 135200
	add rcx, 2
	mov r12, r13
	add r12, 2
	add r8, 135200
	add r10d, -2
	jne .Lfd0f0
	jmp .Lfd533
.Lfd172:
	mov qword ptr [rbp - 144], r11
	mov rcx, r13
	mov rax, r13
	mul r9
	shr rdx
	lea rax, [rdx + 2*rdx]
	sub rcx, rax
	mov qword ptr [rbp - 88], rcx
	imul rax, rdx, 202800
	sub r8, rax
	add r8, r12
	mov r14, r8
	jmp .Lfd1cd
.Lfd1a2:
	mov qword ptr [rbp - 144], r11
	mov rax, rcx
	mul r9
	shr rdx
	imul rax, rdx, 202800
	sub rdi, rax
	add rdi, r12
	lea rax, [rdx + 2*rdx]
	sub rcx, rax
	mov qword ptr [rbp - 88], rcx
	mov r14, rdi
.Lfd1cd:
	mov rdi, r15
	call count_skeleton_bones
	lea ecx, [rax - 1]
	cmp ecx, 1023
	ja .Lfd529
	mov qword ptr [rbp - 104], rax
	mov qword ptr [rbp - 112], r14
	mov qword ptr [rbp - 56], rbx
	lea rdi, [rbp - 216]
	mov edx, 8
	mov rsi, r15
	call memcpy_import
	mov rbx, qword ptr [rbp - 216]
	lea rsi, [r15 + 472]
	lea rdi, [rbp - 216]
	mov edx, 4
	call memcpy_import
	mov r14d, dword ptr [rbp - 216]
	mov qword ptr [rbp - 136], r15
	lea rsi, [r15 + 20]
	lea rdi, [rbp - 216]
	mov edx, 4
	mov qword ptr [rbp - 248], rsi
	call memcpy_import
	cmp dword ptr [rbp - 216], 0
	mov qword ptr [rbp - 128], r12
	je .Lfd53c
	lea rax, [r14 + 2*r14]
	shl rax, 5
	add rax, rbx
	add rax, 48
	mov qword ptr [rbp - 280], rax
	mov rax, qword ptr [rbp - 136]
	add rax, 24
	mov qword ptr [rbp - 240], rax
	xor ebx, ebx
	lea r13, [rbp - 216]
	imul rax, qword ptr [rbp - 88], 67600
	add rax, r12
	mov qword ptr [rbp - 272], rax
	xor r15d, r15d
	jmp .Lfd2e7
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfd2b0:
	mov r15, qword ptr [rbp - 256]
	add r15d, ebx
	mov rbx, qword ptr [rbp - 264]
.Lfd2c1:
	inc rbx
	mov edx, 4
	mov rdi, r13
	mov rsi, qword ptr [rbp - 248]
	call memcpy_import
	mov eax, dword ptr [rbp - 216]
	cmp rbx, rax
	jae .Lfd53c
.Lfd2e7:
	lea esi, [8*rbx]
	add rsi, qword ptr [rbp - 240]
	mov edx, 8
	mov rdi, r13
	call memcpy_import
	mov r12, qword ptr [rbp - 216]
	lea rsi, [r12 + 40]
	mov edx, 8
	mov rdi, r13
	call memcpy_import
	mov r14, qword ptr [rbp - 216]
	add r12, 108
	mov edx, 2
	mov rdi, r13
	mov qword ptr [rbp - 296], r12
	mov rsi, r12
	call memcpy_import
	cmp word ptr [rbp - 216], 0
	je .Lfd2c1
	mov qword ptr [rbp - 264], rbx
	mov eax, r15d
	mov qword ptr [rbp - 288], rax
	lea ecx, [r15 + 2*r15]
	lea edx, [r15 + r15]
	mov qword ptr [rbp - 256], r15
	lea eax, [4*r15]
	lea r12d, [rax + 2*rax]
	xor ebx, ebx
	jmp .Lfd3c3
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lfd380:
	inc rbx
	mov edx, 2
	mov rdi, r13
	mov rsi, qword ptr [rbp - 296]
	call memcpy_import
	movzx eax, word ptr [rbp - 216]
	mov r14, qword ptr [rbp - 304]
	add r14, 80
	mov rcx, qword ptr [rbp - 96]
	add ecx, 3
	mov edx, dword ptr [rbp - 116]
	add edx, 2
	add r12d, 12
	cmp rbx, rax
	jae .Lfd2b0
.Lfd3c3:
	mov qword ptr [rbp - 96], rcx
	mov rax, qword ptr [rbp - 288]
	lea r15d, [rax + rbx]
	mov dword ptr [rbp - 116], edx
	mov esi, edx
	add rsi, qword ptr [rbp - 280]
	mov edx, 2
	mov rdi, r13
	call memcpy_import
	lea eax, [r12 + 4]
	lea ecx, [r12 + 8]
	cmp word ptr [rbp - 216], -1
	mov edx, 0
	mov qword ptr [rbp - 304], r14
	cmovne rdx, r14
	mov r14, qword ptr [rbp - 272]
	mov qword ptr [r14 + 8*r15 + 205344], rdx
	lea r15, [r15 + 4*r15]
	mov word ptr [r14 + 2*r15 + 195104], r12w
	mov word ptr [r14 + 2*r15 + 195106], ax
	mov word ptr [r14 + 2*r15 + 195108], cx
	mov dword ptr [r14 + 2*r15 + 195110], 0
	je .Lfd380
	lea rdi, [r14 + 2*r15]
	add rdi, 195110
	mov rax, qword ptr [rbp - 56]
	lea rsi, [rax + 2*r15]
	add rsi, 6
	mov r13, rax
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 96]
	shl rax, 4
	lea rdi, [rax + r14]
	add rdi, 145952
	movzx eax, word ptr [r13 + 2*r15]
	and eax, 32767
	mov r13, qword ptr [rbp - 160]
	lea rsi, [4*rax]
	add rsi, r13
	mov edx, 16
	call memcpy_import
	mov rax, qword ptr [rbp - 96]
	inc eax
	shl rax, 4
	lea rdi, [rax + r14]
	add rdi, 145952
	mov rax, qword ptr [rbp - 56]
	movzx eax, word ptr [rax + 2*r15 + 2]
	and eax, 32767
	lea rsi, [4*rax]
	add rsi, r13
	mov edx, 16
	call memcpy_import
	mov rax, qword ptr [rbp - 96]
	add eax, 2
	shl rax, 4
	lea rdi, [rax + r14]
	add rdi, 145952
	mov rax, qword ptr [rbp - 56]
	movzx eax, word ptr [rax + 2*r15 + 4]
	and eax, 32767
	lea rsi, [4*rax]
	add rsi, r13
	lea r13, [rbp - 216]
	mov edx, 16
	call memcpy_import
	jmp .Lfd380
.Lfd529:
	mov dword ptr [r14], 0
	xor r14d, r14d
.Lfd533:
	mov r9, qword ptr [rbp - 72]
	jmp .Lfdd31
.Lfd53c:
	cmp byte ptr [rbp - 152], 0
	mov rbx, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 72]
	mov r14, qword ptr [rbp - 112]
	mov r10, qword ptr [rbp - 104]
	mov r11, qword ptr [rbp - 144]
	mov rdx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 136]
	je .Lfd84b
	mov eax, 1
	xchg dword ptr [rdx + 28], eax
	test eax, eax
	je .Lfd5fe
	xor eax, eax
	nop dword ptr [rax]
.Lfd580:
	pause
	mov ecx, 1
	xchg dword ptr [rdx + 28], ecx
	test ecx, ecx
	je .Lfd5d8
	pause
	mov ecx, 1
	xchg dword ptr [rdx + 28], ecx
	test ecx, ecx
	je .Lfd5dc
	pause
	mov ecx, 1
	xchg dword ptr [rdx + 28], ecx
	test ecx, ecx
	je .Lfd5e3
	pause
	mov ecx, 1
	xchg dword ptr [rdx + 28], ecx
	test ecx, ecx
	je .Lfd5ea
	pause
	cmp eax, 4294767301
	je .Lfd84b
	mov ecx, 1
	xchg dword ptr [rdx + 28], ecx
	add eax, -5
	test ecx, ecx
	jne .Lfd580
	not eax
	jmp .Lfd5f3
.Lfd5d8:
	neg eax
	jmp .Lfd5f3
.Lfd5dc:
	mov ecx, 1
	jmp .Lfd5ef
.Lfd5e3:
	mov ecx, 2
	jmp .Lfd5ef
.Lfd5ea:
	mov ecx, 3
.Lfd5ef:
	sub ecx, eax
	mov eax, ecx
.Lfd5f3:
	cmp eax, 199998
	ja .Lfd84b
.Lfd5fe:
	cmp qword ptr [rdx], rdi
	jne .Lfd844
	mov eax, dword ptr [rdx + 44]
	test eax, eax
	je .Lfd62f
	mov ecx, dword ptr [rip + peds_int_3ed0a4]
	sub ecx, eax
	cmp ecx, 200
	jae .Lfd62f
	mov r14, qword ptr [rdx + 80]
	mov al, 1
	cmp dword ptr [rdx + 32], r10d
	jne .Lfd633
	jmp .Lfd72c
.Lfd62f:
	mov r14, qword ptr [rdx + 80]
.Lfd633:
	mov r12, r11
	mov r15, r9
	imul rbx, qword ptr [rbp - 88], 67600
	mov r13, qword ptr [rbp - 128]
	lea rsi, [rbx + r13]
	add rsi, 145952
	mov eax, r10d
	shl eax, 4
	lea edx, [rax + 2*rax]
	mov rdi, r14
	call memcpy_import
	mov r10, qword ptr [rbp - 104]
	test r10d, r10d
	je .Lfd71c
	mov eax, r10d
	add rbx, r13
	mov ecx, 98304
	xor edx, edx
	mov esi, 32768
	movdqa xmm0, xmmword ptr [rip + peds_block_16b540]
	mov r9, qword ptr [rbp - 56]
	.byte 0x0f,0x1f,0x40,0x00
.Lfd690:
	movzx edi, word ptr [r9 + rcx - 98300]
	and edi, 32768
	xor r8d, r8d
	cmp qword ptr [rbx + 8*rdx + 205344], 0
	sete r8b
	cmove edi, esi
	or di, word ptr [rbx + rcx + 96804]
	movd xmm1, dword ptr [rbx + rcx + 96800]
	movd xmm2, dword ptr [r9 + rcx - 98304]
	movd xmm3, r8d
	pshuflw xmm3, xmm3, 0
	psllw xmm3, 15
	movdqa xmm4, xmm3
	pandn xmm4, xmm2
	por xmm4, xmm3
	pand xmm4, xmm0
	por xmm4, xmm1
	movd dword ptr [r14 + rcx], xmm4
	mov word ptr [r14 + rcx + 4], di
	mov dword ptr [r14 + rcx + 6], 0
	inc rdx
	add rcx, 10
	cmp rax, rdx
	jne .Lfd690
	xor eax, eax
	mov rbx, r9
	jmp .Lfd722
.Lfd71c:
	xor eax, eax
	mov rbx, qword ptr [rbp - 56]
.Lfd722:
	mov r9, r15
	mov r11, r12
	mov rdx, qword ptr [rbp - 64]
.Lfd72c:
	cmp byte ptr [rdx + 64], 0
	je .Lfd818
	mov ecx, dword ptr [rdx + 32]
	cmp ecx, r10d
	sete dil
	sete byte ptr [rdx + 64]
	test r10d, r10d
	je .Lfd81e
	cmp ecx, r10d
	mov r15, qword ptr [rbp - 128]
	jne .Lfd81e
	mov ecx, r10d
	mov edx, 108544
	mov esi, 2
	imul rdi, qword ptr [rbp - 88], 67600
	add r15, rdi
.Lfd772:
	movzx edi, byte ptr [r14 + rdx]
	test dil, 1
	jne .Lfd7c4
	test dil, 2
	jne .Lfd7ec
.Lfd783:
	test dil, 4
	je .Lfd7a3
.Lfd789:
	mov edi, esi
	shl rdi, 4
	movdqu xmm0, xmmword ptr [r14 + rdi + 49152]
	movdqu xmmword ptr [rdi + r15 + 145952], xmm0
.Lfd7a3:
	lea r8, [rdx - 108543]
	mov rdi, qword ptr [rbp - 64]
	movzx edi, byte ptr [rdi + 64]
	cmp r8, rcx
	jae .Lfd81e
	inc rdx
	add esi, 3
	test dil, dil
	jne .Lfd772
	jmp .Lfd81e
.Lfd7c4:
	lea edi, [rsi - 2]
	mov edi, edi
	shl rdi, 4
	movdqu xmm0, xmmword ptr [r14 + rdi + 49152]
	movdqu xmmword ptr [rdi + r15 + 145952], xmm0
	movzx edi, byte ptr [r14 + rdx]
	test dil, 2
	je .Lfd783
.Lfd7ec:
	lea edi, [rsi - 1]
	shl rdi, 4
	movdqu xmm0, xmmword ptr [r14 + rdi + 49152]
	movdqu xmmword ptr [rdi + r15 + 145952], xmm0
	movzx edi, byte ptr [r14 + rdx]
	test dil, 4
	jne .Lfd789
	jmp .Lfd7a3
.Lfd818:
	mov byte ptr [rdx + 64], 0
	xor edi, edi
.Lfd81e:
	mov rdx, qword ptr [rbp - 64]
	mov dword ptr [rdx + 32], r10d
	test al, al
	jne .Lfd82d
	inc dword ptr [rdx + 36]
.Lfd82d:
	lock
	inc dword ptr [rip + peds_data_3ed0b4]
	test dil, dil
	mov r14, qword ptr [rbp - 112]
	je .Lfd844
	lock
	inc dword ptr [rip + peds_int_3ed0b8]
.Lfd844:
	mov dword ptr [rdx + 28], 0
.Lfd84b:
	cmp byte ptr [rbp - 41], 0
	je .Lfdd2a
	mov eax, dword ptr [r11 + 8]
	mov r12d, dword ptr [r11 + 12]
	imul rax, rax, 56
	mov qword ptr [rbp - 72], r9
	lea rcx, [r9 + rax]
	add rcx, 1032
	mov qword ptr [rbp - 168], r14
	mov qword ptr [rbp - 80], rcx
	test r12d, r12d
	je .Lfdd26
	lea r15, [rbp - 320]
	jmp .Lfd8d1
.Lfd88d:
	mulss xmm1, xmm2
	movss dword ptr [rax], xmm1
	movss xmm0, dword ptr [rcx + 48]
	mulss xmm0, dword ptr [rax + 4]
	movss dword ptr [rax + 4], xmm0
	movss xmm0, dword ptr [rcx + 52]
	mulss xmm0, dword ptr [rax + 8]
.Lfd8ae:
	movss dword ptr [rax + 8], xmm0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfd8c0:
	add rcx, 56
	mov qword ptr [rbp - 80], rcx
	dec r12d
	je .Lfdd26
.Lfd8d1:
	mov eax, dword ptr [rcx]
	cmp eax, r10d
	jae .Lfd8c0
	mov rdx, qword ptr [rbp - 168]
	mov rsi, qword ptr [rdx + 8*rax + 59408]
	test rsi, rsi
	je .Lfd8c0
	lea r13, [rax + 4*rax]
	mov edx, 48
	lea r14, [rbp - 216]
	mov rdi, r14
	call memcpy_import
	lea rax, [rbp - 168]
	mov qword ptr [rbp - 320], rax
	lea rax, [rbp - 80]
	mov qword ptr [rbp - 312], rax
	movzx ecx, word ptr [rbx + 2*r13 + 2]
	mov rdi, r15
	mov esi, 1
	mov edx, 1
	mov r8, r14
	call write_bone_matrix_translation
	test rax, rax
	je .Lfdb78
	mov r14, rax
	mov rbx, qword ptr [rbp - 80]
	lea rsi, [rbx + 16]
	mov edx, 16
	lea rdi, [rbp - 232]
	call memcpy_import
	movzx eax, byte ptr [rbx + 9]
	cmp eax, 2
	je .Lfdb59
	cmp eax, 1
	je .Lfda1f
	test eax, eax
	mov rbx, qword ptr [rbp - 56]
	jne .Lfdb78
	movss xmm4, dword ptr [r14]
	movss xmm2, dword ptr [r14 + 4]
	movss xmm0, dword ptr [r14 + 8]
	movss xmm1, dword ptr [r14 + 12]
	movaps xmm3, xmm0
	movaps xmm6, xmmword ptr [rip + block_16c1e0]
	xorps xmm3, xmm6
	movaps xmm5, xmm4
	xorps xmm5, xmm6
	movsd xmm6, qword ptr [rbp - 232]
	movsd xmm8, qword ptr [rbp - 224]
	shufps xmm1, xmm1, 0
	movaps xmm7, xmm1
	shufps xmm2, xmm2, 0
	movaps xmm9, xmm2
	mulps xmm9, xmm8
	mulps xmm1, xmm8
	shufps xmm8, xmm8, 225
	mulps xmm7, xmm6
	mulps xmm2, xmm6
	shufps xmm6, xmm6, 225
	unpcklps xmm4, xmm5
	movaps xmm5, xmm4
	mulps xmm5, xmm8
	addps xmm7, xmm5
	addps xmm9, xmm7
	movaps xmm5, xmm3
	unpcklps xmm5, xmm0
	mulps xmm5, xmm6
	addps xmm5, xmm9
	mulps xmm4, xmm6
	addps xmm1, xmm4
	subps xmm1, xmm2
	unpcklps xmm0, xmm3
	mulps xmm0, xmm8
	addps xmm0, xmm1
	movlps qword ptr [r14], xmm5
	movlps qword ptr [r14 + 8], xmm0
	jmp .Lfdb78
.Lfda1f:
	movss xmm0, dword ptr [rbx + 12]
	lea rdi, [rip + peds_data_1bc7f0]
	lea rsi, [rbp - 232]
	call rotate_bone_matrix
	movss xmm5, dword ptr [r14]
	movss xmm3, dword ptr [r14 + 4]
	movss xmm2, dword ptr [r14 + 12]
	movaps xmm4, xmm5
	movaps xmm11, xmmword ptr [rip + block_16c1e0]
	xorps xmm4, xmm11
	unpcklps xmm4, xmm5
	movaps xmm5, xmm4
	mulps xmm5, xmm1
	shufps xmm2, xmm2, 0
	movaps xmm6, xmm2
	shufps xmm3, xmm3, 0
	movaps xmm7, xmm3
	mulps xmm7, xmm1
	mulps xmm2, xmm1
	movaps xmm8, xmm1
	shufps xmm8, xmm1, 225
	mulps xmm6, xmm0
	mulps xmm4, xmm0
	mulps xmm3, xmm0
	movaps xmm9, xmm0
	shufps xmm9, xmm0, 225
	movss xmm0, dword ptr [r14 + 8]
	movaps xmm10, xmm0
	xorps xmm10, xmm11
	shufps xmm5, xmm5, 225
	addps xmm6, xmm5
	addps xmm7, xmm6
	movaps xmm1, xmm10
	unpcklps xmm1, xmm0
	mulps xmm1, xmm9
	addps xmm1, xmm7
	shufps xmm4, xmm4, 225
	addps xmm2, xmm4
	subps xmm2, xmm3
	unpcklps xmm0, xmm10
	mulps xmm0, xmm8
	addps xmm0, xmm2
	movaps xmm3, xmm0
	shufps xmm3, xmm0, 85
	movaps xmm2, xmm1
	mulps xmm2, xmm1
	shufps xmm2, xmm2, 85
	movaps xmm4, xmm1
	mulss xmm4, xmm1
	addss xmm4, xmm2
	movaps xmm2, xmm0
	mulss xmm2, xmm0
	addss xmm2, xmm4
	movaps xmm4, xmm3
	mulss xmm4, xmm3
	addss xmm4, xmm2
	xorps xmm5, xmm5
	ucomiss xmm4, dword ptr [rip + int_16c598]
	movaps xmm2, xmmword ptr [rip + block_16c170]
	jbe .Lfdb50
	xor eax, eax
	xorps xmm2, xmm2
	ucomiss xmm2, xmm3
	seta al
	lea rcx, [rip + peds_data_16d2a8]
	movss xmm2, dword ptr [rcx + 4*rax]
	sqrtss xmm4, xmm4
	divss xmm2, xmm4
	movaps xmm3, xmm1
	xorps xmm4, xmm4
	mulps xmm3, xmm4
	shufps xmm2, xmm2, 0
	mulps xmm1, xmm2
	addps xmm1, xmm3
	movaps xmm3, xmm0
	mulps xmm3, xmm4
	mulps xmm2, xmm0
	addps xmm2, xmm3
	movaps xmm5, xmm1
.Lfdb50:
	movlhps xmm5, xmm2
	movups xmmword ptr [r14], xmm5
	jmp .Lfdb74
.Lfdb59:
	movss xmm0, dword ptr [rbx + 12]
	mov rdi, r14
	lea rsi, [rbp - 232]
	call rotate_bone_matrix
	movlhps xmm0, xmm1
	movups xmmword ptr [r14], xmm0
.Lfdb74:
	mov rbx, qword ptr [rbp - 56]
.Lfdb78:
	lea rax, [rbx + 2*r13]
	movzx ecx, word ptr [rax]
	mov rdi, r15
	mov esi, 2
	xor edx, edx
	lea r8, [rbp - 200]
	call write_bone_matrix_translation
	test rax, rax
	mov r14, qword ptr [rbp - 112]
	je .Lfdc51
	mov rcx, qword ptr [rbp - 80]
	movzx edx, byte ptr [rcx + 9]
	movss xmm1, dword ptr [rcx + 12]
	movaps xmm0, xmm1
	cmp edx, 1
	je .Lfdbbf
	movss xmm0, dword ptr [rip + int_16c594]
.Lfdbbf:
	movss xmm2, dword ptr [rcx + 32]
	movss xmm3, dword ptr [rax]
	test edx, edx
	je .Lfdc14
	cmp edx, 2
	jne .Lfdc23
	subss xmm2, xmm3
	mulss xmm2, xmm1
	addss xmm2, xmm3
	movss dword ptr [rax], xmm2
	movss xmm0, dword ptr [rcx + 36]
	movss xmm2, dword ptr [rax + 4]
	movss xmm3, dword ptr [rax + 8]
	subss xmm0, xmm2
	mulss xmm0, xmm1
	addss xmm0, xmm2
	movss dword ptr [rax + 4], xmm0
	movss xmm0, dword ptr [rcx + 40]
	subss xmm0, xmm3
	mulss xmm0, xmm1
	addss xmm0, xmm3
	jmp .Lfdc4c
.Lfdc14:
	addss xmm2, xmm3
	movss dword ptr [rax], xmm2
	movss xmm1, dword ptr [rcx + 36]
	jmp .Lfdc38
.Lfdc23:
	mulss xmm2, xmm0
	addss xmm2, xmm3
	movss dword ptr [rax], xmm2
	movss xmm1, dword ptr [rcx + 36]
	mulss xmm1, xmm0
.Lfdc38:
	addss xmm1, dword ptr [rax + 4]
	movss dword ptr [rax + 4], xmm1
	mulss xmm0, dword ptr [rcx + 40]
	addss xmm0, dword ptr [rax + 8]
.Lfdc4c:
	movss dword ptr [rax + 8], xmm0
.Lfdc51:
	movzx ecx, word ptr [rbx + 2*r13 + 4]
	mov rdi, r15
	mov esi, 4
	mov edx, 2
	lea r8, [rbp - 184]
	call write_bone_matrix_translation
	mov rcx, qword ptr [rbp - 80]
	test rax, rax
	mov r10, qword ptr [rbp - 104]
	je .Lfd8c0
	movzx edx, byte ptr [rcx + 9]
	movss xmm1, dword ptr [rcx + 44]
	movss xmm2, dword ptr [rax]
	test edx, edx
	je .Lfd88d
	movss xmm0, dword ptr [rcx + 12]
	cmp edx, 2
	jne .Lfdceb
	subss xmm1, xmm2
	mulss xmm1, xmm0
	addss xmm1, xmm2
	movss dword ptr [rax], xmm1
	movss xmm1, dword ptr [rcx + 48]
	movss xmm2, dword ptr [rax + 4]
	movss xmm3, dword ptr [rax + 8]
	subss xmm1, xmm2
	mulss xmm1, xmm0
	addss xmm1, xmm2
	movss dword ptr [rax + 4], xmm1
	movss xmm1, dword ptr [rcx + 52]
	subss xmm1, xmm3
	mulss xmm1, xmm0
	addss xmm1, xmm3
	movss dword ptr [rax + 8], xmm1
	jmp .Lfd8c0
.Lfdceb:
	cmp dl, 1
	je .Lfdcf8
	movss xmm0, dword ptr [rip + int_16c594]
.Lfdcf8:
	mulss xmm1, xmm0
	addss xmm1, xmm2
	movss dword ptr [rax], xmm1
	movss xmm1, dword ptr [rcx + 48]
	mulss xmm1, xmm0
	addss xmm1, dword ptr [rax + 4]
	movss dword ptr [rax + 4], xmm1
	mulss xmm0, dword ptr [rcx + 52]
	addss xmm0, dword ptr [rax + 8]
	jmp .Lfd8ae
.Lfdd26:
	mov r9, qword ptr [rbp - 72]
.Lfdd2a:
	lock
	inc dword ptr [rip + peds_int_3ed0bc]
.Lfdd31:
	lock
	dec dword ptr [r9]
.Lfdd35:
	mov rax, r14
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size build_overridden_pose, . - build_overridden_pose
.endif

// Unsure: replaces selected parts of one bone's matrix row in the pose buffer.
.ifndef FROM_C_write_bone_matrix_translation
	.section .text.write_bone_matrix_translation,"ax",@progbits
	.globl write_bone_matrix_translation
	.type write_bone_matrix_translation,@function
write_bone_matrix_translation:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov rax, qword ptr [rdi + 8]
	mov rax, qword ptr [rax]
	test byte ptr [rax + 8], sil
	je .Lfde75
	mov rbx, r8
	mov rsi, qword ptr [rdi]
	mov rsi, qword ptr [rsi]
	mov edi, dword ptr [rax]
	lea edi, [rdi + 2*rdi]
	add edi, edx
	shl rdi, 4
	lea r14, [rsi + rdi]
	add r14, 16
	cmp byte ptr [rax + 4], 0
	je .Lfddc1
	test cx, cx
	js .Lfde75
	lea rdi, [rbp - 48]
	mov edx, 16
	mov rsi, r14
	call memcpy_import
	pcmpeqd xmm0, xmm0
	pcmpeqd xmm0, xmmword ptr [rbp - 48]
	movmskps eax, xmm0
	xor eax, 15
	je .Lfde75
.Lfddc1:
	lea r15, [rbp - 48]
	mov edx, 4
	mov rdi, r15
	mov rsi, r14
	call memcpy_import
	cmp dword ptr [rbp - 48], -1
	mov rax, r14
	cmove rax, rbx
	movups xmm0, xmmword ptr [rax]
	movaps xmmword ptr [rbp - 64], xmm0
	lea r12, [r14 + 4]
	mov edx, 4
	mov rdi, r15
	mov rsi, r12
	call memcpy_import
	lea rax, [rbx + 4]
	cmp dword ptr [rbp - 48], -1
	cmovne rax, r12
	movss xmm0, dword ptr [rax]
	unpcklpd xmm0, xmmword ptr [rbp - 64]
	movaps xmmword ptr [rbp - 64], xmm0
	lea r12, [r14 + 8]
	mov edx, 4
	mov rdi, r15
	mov rsi, r12
	call memcpy_import
	lea rax, [rbx + 8]
	cmp dword ptr [rbp - 48], -1
	cmovne rax, r12
	movss xmm0, dword ptr [rax]
	movaps xmmword ptr [rbp - 80], xmm0
	lea r12, [r14 + 12]
	mov edx, 4
	mov rdi, r15
	mov rsi, r12
	call memcpy_import
	add rbx, 12
	cmp dword ptr [rbp - 48], -1
	cmovne rbx, r12
	movss xmm0, dword ptr [rbx]
	movaps xmm1, xmmword ptr [rbp - 80]
	unpcklps xmm1, xmm0
	movaps xmm0, xmmword ptr [rbp - 64]
	shufps xmm0, xmm1, 66
	movups xmmword ptr [r14], xmm0
	jmp .Lfde78
.Lfde75:
	xor r14d, r14d
.Lfde78:
	mov rax, r14
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size write_bone_matrix_translation, . - write_bone_matrix_translation
.endif

// Unsure: normalizes a quaternion and applies it to a bone matrix.
.ifndef FROM_C_rotate_bone_matrix
	.section .text.rotate_bone_matrix,"ax",@progbits
	.globl rotate_bone_matrix
	.type rotate_bone_matrix,@function
rotate_bone_matrix:
	push rbp
	mov rbp, rsp
	movaps xmm1, xmm0
	movsd xmm6, qword ptr [rdi]
	movsd xmm7, qword ptr [rdi + 8]
	movaps xmm0, xmm6
	mulps xmm0, xmm6
	shufps xmm0, xmm0, 85
	movaps xmm2, xmm6
	mulss xmm2, xmm6
	addss xmm2, xmm0
	movaps xmm9, xmm7
	shufps xmm9, xmm7, 85
	movaps xmm0, xmm7
	mulss xmm0, xmm7
	addss xmm0, xmm2
	movaps xmm8, xmm9
	mulss xmm8, xmm9
	addss xmm8, xmm0
	movaps xmm3, xmmword ptr [rip + block_16c170]
	xorps xmm4, xmm4
	xorps xmm5, xmm5
	ucomiss xmm8, xmm5
	xorps xmm0, xmm0
	movaps xmm2, xmm3
	jbe .Lfdf2e
	xor eax, eax
	ucomiss xmm5, xmm9
	seta al
	lea rcx, [rip + peds_data_16d2a8]
	movss xmm2, dword ptr [rcx + 4*rax]
	sqrtss xmm8, xmm8
	divss xmm2, xmm8
	movaps xmm8, xmm6
	mulps xmm8, xmm0
	shufps xmm2, xmm2, 0
	mulps xmm6, xmm2
	addps xmm6, xmm8
	mulps xmm0, xmm7
	mulps xmm2, xmm7
	addps xmm2, xmm0
	movaps xmm0, xmm6
.Lfdf2e:
	movsd xmm6, qword ptr [rsi]
	movsd xmm7, qword ptr [rsi + 8]
	movaps xmm8, xmm6
	mulps xmm8, xmm6
	shufps xmm8, xmm8, 85
	movaps xmm10, xmm6
	mulss xmm10, xmm6
	addss xmm10, xmm8
	movaps xmm9, xmm7
	shufps xmm9, xmm7, 85
	movaps xmm11, xmm7
	mulss xmm11, xmm7
	addss xmm11, xmm10
	movaps xmm8, xmm9
	mulss xmm8, xmm9
	addss xmm8, xmm11
	ucomiss xmm8, xmm5
	jbe .Lfdfbb
	xorps xmm3, xmm3
	xor eax, eax
	ucomiss xmm3, xmm9
	seta al
	lea rcx, [rip + peds_data_16d2a8]
	movss xmm3, dword ptr [rcx + 4*rax]
	sqrtss xmm8, xmm8
	divss xmm3, xmm8
	movaps xmm5, xmm6
	mulps xmm5, xmm4
	shufps xmm3, xmm3, 0
	mulps xmm6, xmm3
	addps xmm6, xmm5
	mulps xmm4, xmm7
	mulps xmm3, xmm7
	addps xmm3, xmm4
	movaps xmm4, xmm6
.Lfdfbb:
	movaps xmm5, xmm0
	mulps xmm5, xmm4
	shufps xmm5, xmm5, 85
	movaps xmm6, xmm0
	mulss xmm6, xmm4
	addss xmm6, xmm5
	movaps xmm5, xmm2
	mulss xmm5, xmm3
	addss xmm5, xmm6
	movaps xmm6, xmm2
	shufps xmm6, xmm2, 85
	movaps xmm7, xmm3
	shufps xmm7, xmm3, 85
	mulss xmm7, xmm6
	addss xmm7, xmm5
	movaps xmm5, xmmword ptr [rip + block_16c1e0]
	xorps xmm5, xmm7
	ucomiss xmm5, xmm7
	maxss xmm5, xmm7
	jbe .Lfe01c
	xorps xmm6, xmm6
	movaps xmm7, xmm4
	mulps xmm7, xmm6
	subps xmm7, xmm4
	mulps xmm6, xmm3
	subps xmm6, xmm3
	movaps xmm4, xmm7
	movaps xmm3, xmm6
.Lfe01c:
	xorps xmm8, xmm8
	movss xmm6, dword ptr [rip + peds_int_16c6e0]
	ucomiss xmm6, xmm5
	xorps xmm6, xmm6
	jbe .Lfe070
	movss xmm7, dword ptr [rip + int_16c594]
	subss xmm7, xmm5
	movss xmm6, dword ptr [rip + peds_int_16c810]
	mulss xmm6, xmm5
	addss xmm6, dword ptr [rip + peds_int_16c640]
	sqrtss xmm7, xmm7
	mulss xmm6, xmm5
	addss xmm6, dword ptr [rip + peds_int_16c5bc]
	mulss xmm6, xmm5
	addss xmm6, dword ptr [rip + peds_int_16c6f8]
	mulss xmm6, xmm7
.Lfe070:
	movaps xmm5, xmm6
	mulss xmm5, xmm6
	movaps xmm9, xmm5
	divss xmm9, dword ptr [rip + peds_int_16ca44]
	movss xmm7, dword ptr [rip + int_16c594]
	addss xmm9, xmm7
	movaps xmm10, xmm5
	divss xmm10, dword ptr [rip + peds_int_16c79c]
	mulss xmm10, xmm9
	movaps xmm9, xmm5
	divss xmm9, dword ptr [rip + peds_int_16c838]
	addss xmm10, xmm7
	mulss xmm9, xmm10
	divss xmm5, dword ptr [rip + peds_int_16c588]
	addss xmm9, xmm7
	mulss xmm5, xmm9
	addss xmm5, xmm7
	mulss xmm5, xmm6
	ucomiss xmm5, xmm8
	movaps xmm9, xmm7
	subss xmm9, xmm1
	jbe .Lfe238
	mulss xmm9, xmm6
	movaps xmm8, xmm9
	mulss xmm8, xmm9
	movss xmm10, dword ptr [rip + int_16c710]
	movaps xmm11, xmm8
	divss xmm11, xmm10
	movaps xmm12, xmm7
	subss xmm12, xmm11
	movss xmm11, dword ptr [rip + peds_int_16c79c]
	movaps xmm13, xmm8
	divss xmm13, xmm11
	mulss xmm13, xmm12
	addss xmm13, xmm7
	movss xmm12, dword ptr [rip + peds_int_16c838]
	movaps xmm14, xmm8
	divss xmm14, xmm12
	mulss xmm14, xmm13
	addss xmm14, xmm7
	movss xmm13, dword ptr [rip + peds_int_16c588]
	divss xmm8, xmm13
	mulss xmm8, xmm14
	addss xmm8, xmm7
	mulss xmm8, xmm9
	divss xmm8, xmm5
	mulss xmm1, xmm6
	movaps xmm6, xmm1
	mulss xmm6, xmm1
	movaps xmm9, xmm6
	divss xmm9, xmm10
	movaps xmm10, xmm7
	subss xmm10, xmm9
	movaps xmm9, xmm6
	divss xmm9, xmm11
	mulss xmm9, xmm10
	addss xmm9, xmm7
	movaps xmm10, xmm6
	divss xmm10, xmm12
	mulss xmm10, xmm9
	addss xmm10, xmm7
	divss xmm6, xmm13
	mulss xmm6, xmm10
	addss xmm6, xmm7
	mulss xmm6, xmm1
	divss xmm6, xmm5
	shufps xmm6, xmm6, 0
	mulps xmm4, xmm6
	shufps xmm8, xmm8, 0
	mulps xmm0, xmm8
	addps xmm0, xmm4
	mulps xmm3, xmm6
	mulps xmm2, xmm8
	addps xmm2, xmm3
	movaps xmm1, xmm2
	shufps xmm1, xmm2, 85
	movaps xmm3, xmm0
	mulps xmm3, xmm0
	shufps xmm3, xmm3, 85
	movaps xmm4, xmm0
	mulss xmm4, xmm0
	addss xmm4, xmm3
	movaps xmm5, xmm2
	mulss xmm5, xmm2
	addss xmm5, xmm4
	movaps xmm3, xmm1
	mulss xmm3, xmm1
	addss xmm3, xmm5
	xorps xmm4, xmm4
	ucomiss xmm3, xmm4
	jbe .Lfe2c9
	xor eax, eax
	ucomiss xmm4, xmm1
	seta al
	lea rcx, [rip + peds_data_16d2a8]
	movss xmm1, dword ptr [rcx + 4*rax]
	sqrtss xmm3, xmm3
	jmp .Lfe2a7
.Lfe238:
	shufps xmm1, xmm1, 0
	mulps xmm4, xmm1
	shufps xmm9, xmm9, 0
	mulps xmm0, xmm9
	addps xmm0, xmm4
	mulps xmm3, xmm1
	mulps xmm2, xmm9
	addps xmm2, xmm3
	movaps xmm1, xmm2
	shufps xmm1, xmm2, 85
	movaps xmm3, xmm0
	mulps xmm3, xmm0
	shufps xmm3, xmm3, 85
	movaps xmm4, xmm0
	mulss xmm4, xmm0
	addss xmm4, xmm3
	movaps xmm5, xmm2
	mulss xmm5, xmm2
	addss xmm5, xmm4
	movaps xmm3, xmm1
	mulss xmm3, xmm1
	addss xmm3, xmm5
	xorps xmm4, xmm4
	ucomiss xmm3, xmm4
	jbe .Lfe2c9
	xor eax, eax
	ucomiss xmm4, xmm1
	seta al
	lea rcx, [rip + peds_data_16d2a8]
	movss xmm1, dword ptr [rcx + 4*rax]
	sqrtss xmm3, xmm3
.Lfe2a7:
	divss xmm1, xmm3
	xorps xmm3, xmm3
	movaps xmm4, xmm0
	mulps xmm4, xmm3
	shufps xmm1, xmm1, 0
	mulps xmm0, xmm1
	addps xmm0, xmm4
	mulps xmm3, xmm2
	mulps xmm1, xmm2
	addps xmm1, xmm3
	pop rbp
	ret
.Lfe2c9:
	movaps xmm1, xmmword ptr [rip + block_16c170]
	xorps xmm0, xmm0
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size rotate_bone_matrix, . - rotate_bone_matrix
.endif

// Detour around a pose function that passes it the overridden bone buffer.
.ifndef FROM_C_detour_pose_job
	.section .text.detour_pose_job,"ax",@progbits
	.globl detour_pose_job
	.type detour_pose_job,@function
detour_pose_job:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov esi, dword ptr [rip + peds_int_3ed0c0]
	mov al, 1
	test esi, esi
	je .Lfe30a
	test rdx, rdx
	je .Lfe31e
	jmp .Lfe4a4
.Lfe30a:
	mov eax, dword ptr [rip + peds_int_3ed0a8]
	test eax, eax
	setne al
	test rdx, rdx
	jne .Lfe4a4
.Lfe31e:
	test al, al
	je .Lfe4a4
	cmp qword ptr [rdi + 16], 0
	jne .Lfe343
	jmp .Lfe4a4
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfe340:
	lock
	dec dword ptr [rax]
.Lfe343:
	mov esi, dword ptr [rip + peds_int_3ed0c4]
	mov rax, qword ptr [rip + peds_long_3ed098]
	imul r8, rsi, 36872
	lock
	inc dword ptr [rax + r8 + 72192]
	add rax, r8
	add rax, 72192
	mov r8d, dword ptr [rip + peds_int_3ed0c4]
	cmp r8d, esi
	jne .Lfe340
	mov esi, dword ptr [rax + 4]
	test rsi, rsi
	je .Lfe3a0
	shl rsi, 4
	xor r8d, r8d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfe390:
	cmp qword ptr [rax + r8 + 8], rbx
	je .Lfe405
	add r8, 16
	cmp rsi, r8
	jne .Lfe390
.Lfe3a0:
	mov esi, dword ptr [rip + peds_int_3ed0a8]
	test esi, esi
	je .Lfe3fd
	mov rsi, qword ptr [rip + peds_long_3ed098]
	xor r8d, r8d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfe3c0:
	mov r9, qword ptr [rsi + r8]
	cmp r9, rbx
	je .Lfe405
	mov r9, qword ptr [rsi + r8 + 88]
	cmp r9, rbx
	je .Lfe405
	mov r9, qword ptr [rsi + r8 + 176]
	cmp r9, rbx
	je .Lfe405
	mov r9, qword ptr [rsi + r8 + 264]
	cmp r9, rbx
	je .Lfe405
	add r8, 352
	cmp r8, 5632
	jne .Lfe3c0
.Lfe3fd:
	lock
	dec dword ptr [rax]
	jmp .Lfe4a4
.Lfe405:
	mov r15, rdx
	mov r12, rcx
	lock
	dec dword ptr [rax]
	mov qword ptr [rbp - 48], 0
	mov rdx, qword ptr [rdi + 8]
	mov r13, rdi
	mov rdi, qword ptr [rdi + 16]
	lea rsi, [rbp - 48]
	mov rcx, rbx
	call qword ptr [rip + peds_data_3ed018]
	mov rdx, qword ptr [rbp - 48]
	test rdx, rdx
	je .Lfe49b
	mov rsi, qword ptr [r13]
	add rdx, 32
	mov rdi, rbx
	xor ecx, ecx
	call build_overridden_pose
	mov r14, rax
	test rax, rax
	je .Lfe46c
	lea rsi, [r14 + 16]
	lea rdx, [r14 + 49168]
	mov rdi, rbx
	call qword ptr [rip + peds_block_3ed010]
	mov dword ptr [r14], 0
.Lfe46c:
	mov rsi, qword ptr [rbp - 48]
	add rsi, 8
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 56]
	lock dec word ptr [rax + 8]
	test r14, r14
	mov rcx, r12
	mov rdx, r15
	mov rdi, r13
	jne .Lfe4dd
	jmp .Lfe4a4
.Lfe49b:
	mov rcx, r12
	mov rdx, r15
	mov rdi, r13
.Lfe4a4:
	mov rsi, qword ptr [rip + peds_block_3ed020]
	mov rax, qword ptr [rip + peds_long_3ed0d8]
	test rax, rax
	jne .Lfe4d8
	mov r14, rdi
	mov rdi, rsi
	mov r15, rcx
	mov r12, rdx
	call get_hook_original
	mov rdi, r14
	mov rdx, r12
	mov rcx, r15
	mov qword ptr [rip + peds_long_3ed0d8], rax
.Lfe4d8:
	mov rsi, rbx
	call rax
.Lfe4dd:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size detour_pose_job, . - detour_pose_job
.endif

// Detour that calls the original pose function for each entry when overrides exist.
.ifndef FROM_C_detour_pose_batch
	.section .text.detour_pose_batch,"ax",@progbits
	.globl detour_pose_batch
	.type detour_pose_batch,@function
detour_pose_batch:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13, rdx
	mov r14, rsi
	mov r15, rdi
	mov eax, dword ptr [rip + peds_int_3ed0c0]
	test eax, eax
	jne .Lfe522
	mov eax, dword ptr [rip + peds_int_3ed0a8]
	test eax, eax
	je .Lfe5ba
.Lfe522:
	lea rsi, [r15 + 12]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov ebx, dword ptr [rbp - 48]
	test ebx, ebx
	jle .Lfe5ab
	add r15, 16
	mov qword ptr [rbp - 56], r14
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfe550:
	mov edx, 8
	lea r12, [rbp - 48]
	mov rdi, r12
	mov rsi, r15
	call memcpy_import
	mov r14, r13
	mov r13, qword ptr [rbp - 48]
	mov edx, 8
	mov rdi, r12
	mov rsi, r13
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	add rsi, 24
	mov edx, 8
	mov rdi, r12
	call memcpy_import
	mov rdi, r13
	mov r13, r14
	mov rsi, qword ptr [rbp - 56]
	xor edx, edx
	mov rcx, r14
	call qword ptr [rbp - 48]
	add r15, 8
	dec rbx
	jne .Lfe550
.Lfe5ab:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lfe5ba:
	mov rdi, qword ptr [rip + peds_data_3ed028]
	mov rax, qword ptr [rip + peds_long_3ed0d0]
	test rax, rax
	jne .Lfe5d9
	call get_hook_original
	mov qword ptr [rip + peds_long_3ed0d0], rax
.Lfe5d9:
	mov rdi, r15
	mov rsi, r14
	mov rdx, r13
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size detour_pose_batch, . - detour_pose_batch
.endif

// Detour that swaps in modified bone buffers before calling the original.
.ifndef FROM_C_detour_pose_draw_input
	.section .text.detour_pose_draw_input,"ax",@progbits
	.globl detour_pose_draw_input
	.type detour_pose_draw_input,@function
detour_pose_draw_input:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 80
	mov rbx, rdi
	mov rdi, qword ptr [rip + peds_block_3ed030]
	mov rdx, qword ptr [rip + peds_long_3ed0c8]
	test rdx, rdx
	jne .Lfe630
	call get_hook_original
	mov rdx, rax
	mov qword ptr [rip + peds_long_3ed0c8], rax
.Lfe630:
	mov eax, dword ptr [rip + peds_int_3ed0c0]
	test eax, eax
	jne .Lfe644
	mov eax, dword ptr [rip + peds_int_3ed0a8]
	test eax, eax
	je .Lfe6b7
.Lfe644:
	mov rsi, qword ptr [rbx + 40]
	mov rdi, qword ptr [rbx + 48]
	mov r14, rdx
	mov rdx, qword ptr [rbx + 56]
	xor ecx, ecx
	call build_overridden_pose
	mov rdx, r14
	test rax, rax
	je .Lfe6b7
	movups xmm0, xmmword ptr [rbx]
	movups xmm1, xmmword ptr [rbx + 16]
	movups xmm2, xmmword ptr [rbx + 32]
	movups xmm3, xmmword ptr [rbx + 48]
	movaps xmmword ptr [rbp - 64], xmm2
	movaps xmmword ptr [rbp - 48], xmm3
	mov rcx, qword ptr [rbx + 64]
	mov qword ptr [rbp - 32], rcx
	movaps xmmword ptr [rbp - 80], xmm1
	movaps xmmword ptr [rbp - 96], xmm0
	lea rcx, [rax + 16]
	mov qword ptr [rbp - 56], rcx
	mov rcx, rax
	add rcx, 49168
	mov qword ptr [rbp - 40], rcx
	lea rdi, [rbp - 96]
	mov rbx, rax
	call rdx
	mov dword ptr [rbx], 0
	add rsp, 80
	pop rbx
	pop r14
	pop rbp
	ret
.Lfe6b7:
	mov rdi, rbx
	add rsp, 80
	pop rbx
	pop r14
	pop rbp
	jmp rdx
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
	.size detour_pose_draw_input, . - detour_pose_draw_input
.endif

// Sums the bone counts over the skeleton's sub-parts.
.ifndef FROM_C_count_skeleton_bones
	.section .text.count_skeleton_bones,"ax",@progbits
	.globl count_skeleton_bones
	.type count_skeleton_bones,@function
count_skeleton_bones:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	lea rsi, [rdi + 20]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov r13d, dword ptr [rbp - 48]
	lea eax, [r13 - 1]
	xor r14d, r14d
	cmp eax, 63
	ja .Lfe774
	add rbx, 24
	lea r15, [rbp - 56]
	lea r12, [rbp - 42]
	xor r14d, r14d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfe720:
	mov edx, 8
	mov rdi, r15
	mov rsi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	lea rax, [rsi - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .Lfe771
	mov eax, esi
	and eax, 7
	jne .Lfe771
	add rsi, 108
	mov edx, 2
	mov rdi, r12
	call memcpy_import
	movzx eax, word ptr [rbp - 42]
	add r14d, eax
	add rbx, 8
	dec r13
	jne .Lfe720
	jmp .Lfe774
.Lfe771:
	xor r14d, r14d
.Lfe774:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size count_skeleton_bones, . - count_skeleton_bones
.endif

// Stores the game functions used for cloth and tree poses.
.ifndef FROM_C_set_cloth_pose_functions
	.section .text.set_cloth_pose_functions,"ax",@progbits
	.globl set_cloth_pose_functions
	.type set_cloth_pose_functions,@function
set_cloth_pose_functions:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmm2, xmmword ptr [rdi + 32]
	movups xmm3, xmmword ptr [rdi + 48]
	movups xmmword ptr [rip + peds_block_3ed110], xmm3
	movups xmmword ptr [rip + peds_block_3ed100], xmm2
	movups xmmword ptr [rip + peds_block_3ed0f0], xmm1
	movups xmmword ptr [rip + peds_block_3ed0e0], xmm0
	mov qword ptr [rip + peds_long_3ed120], rsi
	mov qword ptr [rip + peds_long_3ed128], 0
	xorps xmm0, xmm0
	movaps xmmword ptr [rip + peds_block_3ed130], xmm0
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_cloth_pose_functions, . - set_cloth_pose_functions
.endif

// Tells whether all cloth pose functions are present.
.ifndef FROM_C_are_cloth_pose_functions_set
	.section .text.are_cloth_pose_functions_set,"ax",@progbits
	.globl are_cloth_pose_functions_set
	.type are_cloth_pose_functions_set,@function
are_cloth_pose_functions_set:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp qword ptr [rip + peds_block_3ed0e0], 0
	je .Lfe819
	cmp qword ptr [rip + peds_data_3ed0e8], 0
	je .Lfe819
	cmp qword ptr [rip + peds_block_3ed0f0], 0
	je .Lfe819
	cmp qword ptr [rip + peds_data_3ed108], 0
	je .Lfe819
	cmp qword ptr [rip + peds_long_3ed120], 0
	setne al
.Lfe819:
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size are_cloth_pose_functions_set, . - are_cloth_pose_functions_set
.endif

// Allocates or finds the table of cloth pose records and prepares it.
.ifndef FROM_C_init_cloth_pose_table
	.section .text.init_cloth_pose_table,"ax",@progbits
	.globl init_cloth_pose_table
	.type init_cloth_pose_table,@function
init_cloth_pose_table:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + peds_long_3ed128]
	test rax, rax
	je .Lfe86d
.Lfe830:
	add rax, 92
	mov rcx, -1
	jmp .Lfe854
	nop dword ptr [rax]
.Lfe840:
	inc rcx
	add rax, 104
	cmp rcx, 191
	jae .Lfe940
.Lfe854:
	mov byte ptr [rax], 0
	cmp qword ptr [rax - 84], 0
	jne .Lfe840
	mov edx, dword ptr [rax - 24]
	cmp edx, 3
	ja .Lfe840
	inc edx
	mov dword ptr [rax - 24], edx
	jmp .Lfe840
.Lfe86d:
	cmp qword ptr [rip + peds_block_3ed0e0], 0
	je .Lfe940
	cmp qword ptr [rip + peds_data_3ed0e8], 0
	je .Lfe940
	cmp qword ptr [rip + peds_block_3ed0f0], 0
	je .Lfe940
	mov rax, qword ptr [rip + peds_data_3ed108]
	test rax, rax
	je .Lfe940
	cmp qword ptr [rip + peds_long_3ed120], 0
	je .Lfe940
	mov edi, 19968
	call rax
	mov qword ptr [rip + peds_long_3ed128], rax
	test rax, rax
	je .Lfe940
	mov edx, 19968
	mov rdi, rax
	xor esi, esi
	call memset
	mov ecx, 588
	mov rax, qword ptr [rip + peds_long_3ed128]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfe8f0:
	mov dword ptr [rax + rcx - 520], 4
	mov dword ptr [rax + rcx - 416], 4
	mov dword ptr [rax + rcx - 312], 4
	mov dword ptr [rax + rcx - 208], 4
	mov dword ptr [rax + rcx - 104], 4
	mov dword ptr [rax + rcx], 4
	add rcx, 624
	cmp rcx, 20556
	jne .Lfe8f0
	jmp .Lfe830
.Lfe940:
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size init_cloth_pose_table, . - init_cloth_pose_table
.endif

// Feeds a ped's posed bones into its cloth simulation records.
.ifndef FROM_C_apply_pose_to_cloth
	.section .text.apply_pose_to_cloth,"ax",@progbits
	.globl apply_pose_to_cloth
	.type apply_pose_to_cloth,@function
apply_pose_to_cloth:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 648
	xor r12d, r12d
	test rdi, rdi
	je .Lff394
	cmp qword ptr [rip + peds_long_3ed128], 0
	je .Lff394
	mov r15, rsi
	mov rsi, rdi
	mov r14d, edx
	mov rbx, qword ptr [rip + peds_block_3ed0e0]
	add rsi, 156
	lea rdi, [rbp - 688]
	mov edx, 4
	call memcpy_import
	mov edi, dword ptr [rbp - 688]
	call rbx
	lea rcx, [rax - 65536]
	shr rcx, 16
	cmp rcx, 2147483646
	ja .Lff394
	mov ecx, eax
	and ecx, 7
	jne .Lff394
	movabs rbx, 140737488289792
	add rax, 48
	lea rdi, [rbp - 688]
	mov edx, 8
	mov rsi, rax
	call memcpy_import
	mov rcx, qword ptr [rbp - 688]
	lea rax, [rcx - 65536]
	cmp rax, rbx
	jae .Lff394
	mov eax, ecx
	and eax, 7
	jne .Lff394
	mov rbx, rcx
	mov qword ptr [rbp - 144], r15
	mov dword ptr [rbp - 108], r14d
	lea rsi, [rcx + 400]
	lea rdi, [rbp - 688]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 688]
	test eax, eax
	movabs r14, 140737488289792
	je .Lff394
	cmp eax, 30
	mov ecx, 30
	cmovb ecx, eax
	mov qword ptr [rbp - 168], rcx
	add rbx, 160
	xor r12d, r12d
	xor r15d, r15d
	mov qword ptr [rbp - 160], rbx
	jmp .Lfeab0
.Lfea7b:
	cmp r12, 1
	sbb dword ptr [rip + peds_data_3ed13c], -1
.Lfea86:
	xor ebx, ebx
.Lfea88:
	mov r12d, dword ptr [rbp - 44]
.Lfea8c:
	cmp ebx, r12d
	cmovg r12d, ebx
	mov rbx, qword ptr [rbp - 160]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lfeaa0:
	inc r15
	cmp r15, qword ptr [rbp - 168]
	je .Lff394
.Lfeab0:
	lea rsi, [rbx + 8*r15]
	mov edx, 8
	lea rdi, [rbp - 688]
	call memcpy_import
	mov r13, qword ptr [rbp - 688]
	lea rax, [r13 - 65536]
	cmp rax, r14
	jae .Lfeaa0
	mov eax, r13d
	and eax, 7
	jne .Lfeaa0
	mov edx, 8
	lea rdi, [rbp - 688]
	mov rsi, r13
	call memcpy_import
	mov rsi, qword ptr [rbp - 688]
	lea rax, [rsi - 65536]
	cmp rax, r14
	jae .Lfeaa0
	mov eax, esi
	and eax, 7
	jne .Lfeaa0
	add rsi, 32
	mov edx, 8
	lea rdi, [rbp - 688]
	call memcpy_import
	mov rax, qword ptr [rbp - 688]
	cmp rax, qword ptr [rip + peds_data_3ed0e8]
	jne .Lfeaa0
	mov dword ptr [rbp - 44], r12d
	mov r12, qword ptr [r13 + 200]
	lea rax, [r12 - 65536]
	cmp rax, r14
	jae .Lfea7b
	mov eax, r12d
	and eax, 7
	jne .Lfea7b
	lea rbx, [r13 + 56]
	lea rsi, [r12 + 56]
	mov edx, 8
	lea rdi, [rbp - 688]
	call memcpy_import
	cmp qword ptr [rbp - 688], rbx
	jne .Lfea7b
	mov qword ptr [rbp - 104], rbx
	xor eax, eax
	mov qword ptr [rbp - 72], rax
	cmp qword ptr [rip + peds_block_3ed110], 0
	je .Lfed53
	cmp qword ptr [rip + peds_data_3ed118], 0
	mov qword ptr [rbp - 88], r12
	mov dword ptr [rbp - 80], 0
	lea rbx, [rbp - 688]
	je .Lfed77
	xor ecx, ecx
	mov r14, r12
	mov dword ptr [rbp - 80], 0
	mov qword ptr [rbp - 88], r12
	xor eax, eax
	mov qword ptr [rbp - 72], rax
	mov qword ptr [rbp - 56], r12
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfebe0:
	mov qword ptr [rbp - 96], rcx
	lea rsi, [r14 + 24]
	mov edx, 4
	mov rdi, rbx
	call memcpy_import
	mov esi, dword ptr [rbp - 688]
	mov r12, rsi
	and r12, 2147483647
	je .Lfed73
	shr esi, 27
	and esi, -16
	add rsi, qword ptr [rip + peds_data_3ed118]
	mov edx, 8
	mov rdi, rbx
	call memcpy_import
	mov rbx, qword ptr [rbp - 688]
	lea rax, [rbx + r12]
	add rax, -65536
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .Lfed6c
	add rbx, r12
	mov eax, ebx
	and eax, 7
	jne .Lfed6c
	lea rsi, [rbx + 56]
	mov edx, 8
	lea r12, [rbp - 688]
	mov rdi, r12
	call memcpy_import
	mov rax, qword ptr [rbp - 104]
	cmp qword ptr [rbp - 688], rax
	jne .Lfed67
	lea rsi, [rbx + 28]
	mov edx, 4
	mov rdi, r12
	call memcpy_import
	test dword ptr [rbp - 688], 2147483647
	jne .Lfed67
	mov edx, 8
	mov rdi, r12
	mov rsi, r14
	call memcpy_import
	mov rsi, qword ptr [rbp - 688]
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .Lfed0e
	mov eax, esi
	and eax, 7
	jne .Lfed0e
	add rsi, 48
	mov edx, 8
	lea rdi, [rbp - 688]
	call memcpy_import
	mov rax, qword ptr [rbp - 688]
	mov rcx, qword ptr [rip + peds_block_3ed110]
	cmp rax, rcx
	mov r12, qword ptr [rbp - 56]
	jne .Lfed1b
	inc dword ptr [rbp - 80]
	mov qword ptr [rbp - 72], r14
	mov qword ptr [rbp - 88], rbx
	jmp .Lfed1e
.Lfed0e:
	mov rax, qword ptr [rip + peds_block_3ed110]
	mov r12, qword ptr [rbp - 56]
	jmp .Lfed1e
.Lfed1b:
	mov rax, rcx
.Lfed1e:
	test rax, rax
	mov rcx, qword ptr [rbp - 96]
	je .Lfef00
	cmp qword ptr [rip + peds_data_3ed118], 0
	je .Lfef00
	lea eax, [rcx + 1]
	mov r14, rbx
	cmp ecx, 15
	mov ecx, eax
	lea rbx, [rbp - 688]
	jb .Lfebe0
	jmp .Lfed77
.Lfed53:
	mov qword ptr [rbp - 88], r12
	mov dword ptr [rbp - 80], 0
	lea rbx, [rbp - 688]
	jmp .Lfed77
.Lfed67:
	mov rbx, r12
	jmp .Lfed73
.Lfed6c:
	lea rbx, [rbp - 688]
.Lfed73:
	mov r12, qword ptr [rbp - 56]
.Lfed77:
	mov rax, qword ptr [rip + peds_long_3ed128]
	lea rdx, [rax + 136]
	mov ecx, 1
	mov rdi, qword ptr [rbp - 104]
	jmp .Lfeda4
.Lfed90:
	add rcx, 2
	add rdx, 208
	cmp rcx, 193
	je .Lfedc3
.Lfeda4:
	mov rsi, qword ptr [rdx - 128]
	test rsi, rsi
	je .Lfedb3
	cmp qword ptr [rdx - 104], rdi
	je .Lfedd6
.Lfedb3:
	mov rsi, qword ptr [rdx - 24]
	test rsi, rsi
	je .Lfed90
	cmp qword ptr [rdx], rdi
	jne .Lfed90
	jmp .Lfedd9
.Lfedc3:
	xor ecx, ecx
	xor eax, eax
	movabs r14, 140737488289792
	jmp .Lfee80
.Lfedd6:
	dec rcx
.Lfedd9:
	imul rcx, rcx, 104
	cmp rsi, qword ptr [rbp - 88]
	movabs r14, 140737488289792
	jne .Lfee7b
	mov rdx, qword ptr [rbp - 144]
	mov qword ptr [rax + rcx + 40], rdx
	mov byte ptr [rax + rcx + 92], 1
	mov ebx, 1
	cmp byte ptr [rbp - 108], 0
	je .Lfea88
	movzx eax, byte ptr [r13 + 462]
	test al, al
	mov r12d, dword ptr [rbp - 44]
	jne .Lfea8c
	mov rsi, qword ptr [rbp - 72]
	test rsi, rsi
	je .Lfea8c
	add rsi, 64
	mov edx, 8
	lea rdi, [rbp - 688]
	call memcpy_import
	mov rax, qword ptr [rbp - 688]
	lea rcx, [rax - 65536]
	cmp rcx, r14
	jae .Lfea8c
	mov ecx, eax
	and ecx, 7
	jne .Lfea8c
	lock
	or byte ptr [rax + 519], 16
	mov ebx, 2
	jmp .Lfea8c
.Lfee7b:
	add rax, rcx
	mov cl, 1
.Lfee80:
	movzx edx, byte ptr [r13 + 462]
	mov esi, dword ptr [rip + peds_int_3ed140]
	inc esi
	test dl, dl
	mov edx, 0
	cmove esi, edx
	mov dword ptr [rip + peds_int_3ed140], esi
	dec esi
	cmp esi, 88
	ja .Lfeec9
	inc dword ptr [rip + peds_data_3ed138]
	xor ebx, ebx
	test cl, cl
	mov r12d, dword ptr [rbp - 44]
	je .Lfea8c
	mov byte ptr [rax + 92], 1
	mov ebx, 1
	jmp .Lfea8c
.Lfeec9:
	test cl, cl
	je .Lfef29
	mov rdx, qword ptr [rax + 8]
	add rdx, 48
	mov esi, 256
.Lfeeda:
	mov rdi, qword ptr [rdx]
	test rdi, rdi
	je .Lfef1a
	cmp rdi, rax
	je .Lfef13
	mov rdx, qword ptr [rdi + 16]
	test rdx, rdx
	je .Lfef1a
	cmp rdx, rax
	je .Lfef0c
	add rdx, 16
	add esi, -2
	jne .Lfeeda
	jmp .Lfef1a
.Lfef00:
	lea rbx, [rbp - 688]
	jmp .Lfed77
.Lfef0c:
	add rdi, 16
	mov rdx, rdi
.Lfef13:
	mov rsi, qword ptr [rax + 16]
	mov qword ptr [rdx], rsi
.Lfef1a:
	mov qword ptr [rax + 8], 0
	mov dword ptr [rax + 68], 0
.Lfef29:
	mov qword ptr [rbp - 56], r12
	mov edx, 1
	mov r12, qword ptr [rip + peds_long_3ed128]
	xor esi, esi
	jmp .Lfef54
	nop dword ptr [rax]
.Lfef40:
	add rdx, 2
	add rsi, 208
	cmp rsi, 19968
	je .Lfef97
.Lfef54:
	cmp qword ptr [r12 + rsi + 8], 0
	jne .Lfef68
	cmp dword ptr [r12 + rsi + 68], 3
	ja .Lfeffb
.Lfef68:
	cmp qword ptr [r12 + rsi + 112], 0
	jne .Lfef40
	cmp dword ptr [r12 + rsi + 172], 3
	jbe .Lfef40
	lea rdi, [r12 + rsi]
	add rdi, 112
	mov qword ptr [rbp - 128], rdi
	add rsi, r12
	add rsi, 172
	mov qword ptr [rbp - 120], rsi
	jmp .Lff015
.Lfef97:
	lea rax, [r12 + 112]
	mov edx, 1
	jmp .Lfefc7
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfefb0:
	add rdx, 2
	add rax, 208
	cmp rdx, 193
	je .Lfea86
.Lfefc7:
	mov rcx, qword ptr [rax - 104]
	test rcx, rcx
	je .Lfefe1
	cmp byte ptr [rax - 20], 0
	jne .Lfefe1
	cmp qword ptr [rax - 72], 0
	je .Lff332
.Lfefe1:
	mov rcx, qword ptr [rax]
	test rcx, rcx
	je .Lfefb0
	cmp byte ptr [rax + 84], 0
	jne .Lfefb0
	cmp qword ptr [rax + 32], 0
	jne .Lfefb0
	jmp .Lff339
.Lfeffb:
	dec rdx
	lea rdi, [r12 + rsi]
	add rdi, 68
	mov qword ptr [rbp - 120], rdi
	add rsi, r12
	add rsi, 8
	mov qword ptr [rbp - 128], rsi
.Lff015:
	imul rsi, rdx, 104
	test cl, cl
	je .Lff02f
	mov rcx, qword ptr [r12 + rsi + 96]
	mov rdx, qword ptr [rax + 96]
	mov qword ptr [r12 + rsi + 96], rdx
	mov qword ptr [rax + 96], rcx
.Lff02f:
	cmp qword ptr [r12 + rsi + 96], 0
	jne .Lff06b
	lea rax, [r12 + rsi]
	add rax, 96
	mov qword ptr [rbp - 96], rax
	mov rbx, rsi
	mov edi, 10240
	call qword ptr [rip + peds_data_3ed108]
	mov rsi, rbx
	mov rcx, qword ptr [rbp - 96]
	mov qword ptr [rcx], rax
	lea rbx, [rbp - 688]
	test rax, rax
	je .Lfea86
.Lff06b:
	mov qword ptr [rbp - 136], rsi
	add r13, 16
	mov edx, 1
	mov rdi, rbx
	mov rsi, r13
	call memcpy_import
	mov rdi, qword ptr [rbp - 136]
	movzx eax, byte ptr [rbp - 688]
	mov dword ptr [r12 + rdi + 72], eax
	mov eax, dword ptr [rbp - 80]
	mov dword ptr [r12 + rdi + 84], eax
	xor r13d, r13d
	cmp dword ptr [rip + peds_int_3ed140], 0
	jne .Lff2a6
	xor r13d, r13d
	mov edx, 512
	mov rdi, rbx
	xor esi, esi
	call memset
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 688], rax
	cmp qword ptr [rip + peds_block_3ed110], 0
	je .Lff29f
	cmp qword ptr [rip + peds_data_3ed118], 0
	je .Lff29f
	xor r13d, r13d
	mov edx, 1
	xor eax, eax
	mov qword ptr [rbp - 80], rax
.Lff0f8:
	mov dword ptr [rbp - 96], r13d
	mov qword ptr [rbp - 152], rdx
	lea r13d, [rdx - 1]
	mov rbx, qword ptr [rbp + 8*r13 - 688]
	mov edx, 8
	lea rdi, [rbp - 64]
	mov rsi, rbx
	call memcpy_import
	mov rsi, qword ptr [rbp - 64]
	lea rax, [rsi - 65536]
	xor ecx, ecx
	cmp rax, r14
	jae .Lff15e
	mov eax, esi
	and eax, 7
	lea r14, [rbp - 64]
	jne .Lff162
	add rsi, 48
	mov edx, 8
	mov rdi, r14
	call memcpy_import
	mov rax, qword ptr [rbp - 64]
	cmp rax, qword ptr [rip + peds_block_3ed110]
	sete cl
	jmp .Lff162
.Lff15e:
	lea r14, [rbp - 64]
.Lff162:
	mov dword ptr [rbp - 72], ecx
	lea rsi, [rbx + 24]
	mov edx, 4
	mov rdi, r14
	call memcpy_import
	mov esi, dword ptr [rbp - 64]
	mov rdi, r14
	mov r14, rsi
	and r14, 2147483647
	je .Lff1ab
	shr esi, 27
	and esi, -16
	add rsi, qword ptr [rip + peds_data_3ed118]
	mov edx, 8
	call memcpy_import
	add r14, qword ptr [rbp - 64]
	cmp rbx, qword ptr [rbp - 56]
	jne .Lff1b4
	jmp .Lff1f9
.Lff1ab:
	xor r14d, r14d
	cmp rbx, qword ptr [rbp - 56]
	je .Lff1f9
.Lff1b4:
	add rbx, 28
	mov edx, 4
	lea rdi, [rbp - 64]
	mov rsi, rbx
	call memcpy_import
	mov esi, dword ptr [rbp - 64]
	mov rbx, rsi
	and rbx, 2147483647
	je .Lff1f9
	shr esi, 27
	and esi, -16
	add rsi, qword ptr [rip + peds_data_3ed118]
	mov edx, 8
	lea rdi, [rbp - 64]
	call memcpy_import
	add rbx, qword ptr [rbp - 64]
	jmp .Lff1fb
.Lff1f9:
	xor ebx, ebx
.Lff1fb:
	mov esi, dword ptr [rbp - 72]
	cmp r13d, 63
	ja .Lff231
	lea rax, [r14 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .Lff231
	mov eax, r14d
	and eax, 7
	jne .Lff231
	mov qword ptr [rbp + 8*r13 - 688], r14
	mov r13, qword ptr [rbp - 152]
.Lff231:
	lea rax, [rbx - 65536]
	movabs r14, 140737488289792
	cmp rax, r14
	jae .Lff262
	mov eax, ebx
	and eax, 7
	jne .Lff262
	cmp r13d, 63
	ja .Lff262
	mov eax, r13d
	inc r13d
	mov qword ptr [rbp + 8*rax - 688], rbx
.Lff262:
	mov edx, r13d
	movzx eax, sil
	mov r13d, dword ptr [rbp - 96]
	add r13d, eax
	cmp qword ptr [rip + peds_block_3ed110], 0
	je .Lff29f
	cmp qword ptr [rip + peds_data_3ed118], 0
	je .Lff29f
	test edx, edx
	je .Lff29f
	mov rcx, qword ptr [rbp - 80]
	lea eax, [rcx + 1]
	cmp ecx, 255
	mov qword ptr [rbp - 80], rax
	jb .Lff0f8
.Lff29f:
	mov rdi, qword ptr [rbp - 136]
.Lff2a6:
	lea rcx, [r12 + rdi]
	mov dword ptr [r12 + rdi + 88], r13d
	lea rax, [rip + peds_data_1fa1b0]
	mov qword ptr [rcx], rax
	mov dword ptr [r12 + rdi + 24], 2
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [r12 + rdi + 32], rax
	mov qword ptr [r12 + rdi + 76], 0
	mov rax, qword ptr [rbp - 120]
	mov dword ptr [rax], 0
	mov dword ptr [r12 + rdi + 64], 0
	mov rsi, qword ptr [rbp - 88]
	mov rax, qword ptr [rbp - 128]
	mov qword ptr [rax], rsi
	mov rax, qword ptr [rbp - 144]
	mov qword ptr [r12 + rdi + 40], rax
	mov rax, qword ptr [rsi + 48]
	lea rdx, [r12 + rdi]
	add rdx, 16
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lff310:
	mov qword ptr [rdx], rax
	lock
	cmpxchg qword ptr [rsi + 48], rcx
	jne .Lff310
	lock or word ptr [rsi + 22], 128
	mov byte ptr [r12 + rdi + 92], 1
	mov ebx, 1
	jmp .Lfea88
.Lff332:
	dec rdx
	add rax, -104
.Lff339:
	imul rdx, rdx, 104
	lea rsi, [r12 + rdx]
	add rcx, 48
	mov edi, 256
.Lff34a:
	mov r8, qword ptr [rcx]
	test r8, r8
	je .Lff37f
	cmp r8, rsi
	je .Lff377
	mov rcx, qword ptr [r8 + 16]
	test rcx, rcx
	je .Lff37f
	cmp rcx, rsi
	je .Lff370
	add rcx, 16
	add edi, -2
	jne .Lff34a
	jmp .Lff37f
.Lff370:
	add r8, 16
	mov rcx, r8
.Lff377:
	mov rsi, qword ptr [r12 + rdx + 16]
	mov qword ptr [rcx], rsi
.Lff37f:
	mov qword ptr [rax], 0
	mov dword ptr [r12 + rdx + 68], 0
	jmp .Lfea86
.Lff394:
	mov eax, r12d
	add rsp, 648
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size apply_pose_to_cloth, . - apply_pose_to_cloth
.endif

// Lists up to a maximum of pose tree records that belong to one ped.
.ifndef FROM_C_list_ped_pose_trees
	.section .text.list_ped_pose_trees,"ax",@progbits
	.globl list_ped_pose_trees
	.type list_ped_pose_trees,@function
list_ped_pose_trees:
	mov rcx, qword ptr [rip + peds_long_3ed128]
	xor eax, eax
	test rcx, rcx
	je .Lff415
	test edx, edx
	je .Lff415
	push rbp
	mov rbp, rsp
	push rbx
	add rcx, 84
	xor r8d, r8d
	xor eax, eax
.Lff3d0:
	cmp qword ptr [rcx - 76], 0
	je .Lff3ff
	cmp qword ptr [rcx - 44], rdi
	jne .Lff3ff
	mov r9d, eax
	inc eax
	lea r9, [r9 + 4*r9]
	mov r10, qword ptr [rcx - 12]
	mov r11d, dword ptr [rcx - 4]
	mov rbx, qword ptr [rcx]
	mov qword ptr [rsi + 4*r9], r10
	mov dword ptr [rsi + 4*r9 + 8], r11d
	mov qword ptr [rsi + 4*r9 + 12], rbx
.Lff3ff:
	cmp r8, 190
	ja .Lff413
	inc r8
	add rcx, 104
	cmp eax, edx
	jb .Lff3d0
.Lff413:
	pop rbx
	pop rbp
.Lff415:
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size list_ped_pose_trees, . - list_ped_pose_trees
.endif

// Resets the active count and starts aging the pose tree records.
.ifndef FROM_C_age_pose_tree_records
	.section .text.age_pose_tree_records,"ax",@progbits
	.globl age_pose_tree_records
	.type age_pose_tree_records,@function
age_pose_tree_records:
	mov dword ptr [rip + peds_block_3ed130], 0
	mov rax, qword ptr [rip + peds_long_3ed128]
	test rax, rax
	.byte 0x74,0x49
	.size age_pose_tree_records, . - age_pose_tree_records
.endif

// Counts live tree records and frees those whose lifetime ran out.
.ifndef FROM_C_expire_pose_tree_records
	.section .text.expire_pose_tree_records,"ax",@progbits
	.globl expire_pose_tree_records
	.type expire_pose_tree_records,@function
expire_pose_tree_records:
	push rbp
	mov rbp, rsp
	add rax, 92
	mov rcx, -1
	jmp .Lff460
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lff450:
	inc rcx
	add rax, 104
	cmp rcx, 191
	jae .Lff47e
.Lff460:
	cmp qword ptr [rax - 84], 0
	je .Lff450
	movzx edx, byte ptr [rax]
	add dword ptr [rip + peds_block_3ed130], edx
	test edx, edx
	jne .Lff450
	mov qword ptr [rax - 52], 0
	jmp .Lff450
.Lff47e:
	pop rbp
	.globl inside_ff47f
inside_ff47f:
	ret
	.size expire_pose_tree_records, . - expire_pose_tree_records
.endif

// Returns the number of active pose tree records.
.ifndef FROM_C_get_active_pose_tree_count
	.section .text.get_active_pose_tree_count,"ax",@progbits
	.globl get_active_pose_tree_count
	.type get_active_pose_tree_count,@function
get_active_pose_tree_count:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + peds_block_3ed130]
	mov rdx, qword ptr [rip + peds_data_3ed138]
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_active_pose_tree_count, . - get_active_pose_tree_count
.endif

// Sets the changed bit on a pose tree and returns it.
.ifndef FROM_C_mark_pose_tree_changed
	.section .text.mark_pose_tree_changed,"ax",@progbits
	.globl mark_pose_tree_changed
	.type mark_pose_tree_changed,@function
mark_pose_tree_changed:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rsi]
	lock or word ptr [rax + 22], 128
	pop rbp
	ret
	.size mark_pose_tree_changed, . - mark_pose_tree_changed
.endif

// Empty function.
.ifndef FROM_C_ignore_pose_tree_event
	.section .text.ignore_pose_tree_event,"ax",@progbits
	.globl ignore_pose_tree_event
	.type ignore_pose_tree_event,@function
ignore_pose_tree_event:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	cmp dword ptr [rsi + 8], 65543
	jne inside_ff8cc
	mov rax, qword ptr [rsi]
	test rax, rax
	je inside_ff8cc
	.size ignore_pose_tree_event, . - ignore_pose_tree_event
.endif

// Detour that substitutes recorded pose data into the game's tree evaluation.
.ifndef FROM_C_detour_pose_tree_evaluation
	.section .text.detour_pose_tree_evaluation,"ax",@progbits
	.globl detour_pose_tree_evaluation
	.type detour_pose_tree_evaluation,@function
detour_pose_tree_evaluation:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	cmp qword ptr [rax], 0
	je .Lff8be
	mov rbx, qword ptr [rdi + 40]
	test rbx, rbx
	je .Lff8be
	mov rax, qword ptr [rsi]
	mov rcx, qword ptr [rax]
	mov r14, qword ptr [rcx]
	test r14, r14
	je .Lff8be
	mov r12, qword ptr [rcx + 8]
	lea rcx, [r12 - 65536]
	shr rcx, 16
	cmp rcx, 2147483646
	ja .Lff8be
	mov ecx, r12d
	and ecx, 7
	jne .Lff8be
	movabs rcx, 140737488289792
	mov r15, qword ptr [rax + 8]
	lea rax, [r15 - 65536]
	cmp rax, rcx
	jae .Lff8be
	mov eax, r15d
	and eax, 7
	jne .Lff8be
	lea rsi, [r15 + 12]
	lea rax, [rbp - 80]
	mov edx, 4
	mov qword ptr [rbp - 64], rdi
	mov rdi, rax
	call memcpy_import
	mov eax, dword ptr [rbp - 80]
	test eax, eax
	je .Lff8be
	mov qword ptr [rbp - 96], r12
	mov qword ptr [rbp - 104], r14
	mov qword ptr [rbp - 88], rbx
	cmp eax, 32
	mov r12d, 32
	cmovb r12d, eax
	add r15, 16
	mov r14, r12
	neg r14
	mov bl, 1
	mov r13d, 1
	jmp .Lff5da
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lff5c0:
	cmp r13, r12
	setb bl
	add r15, 8
	lea rax, [r14 + r13]
	inc rax
	inc r13
	cmp rax, 1
	je .Lff628
.Lff5da:
	mov edx, 8
	lea rdi, [rbp - 80]
	mov rsi, r15
	call memcpy_import
	mov rsi, qword ptr [rbp - 80]
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .Lff5c0
	mov eax, esi
	and eax, 7
	jne .Lff5c0
	add rsi, 96
	mov edx, 8
	lea rdi, [rbp - 80]
	call memcpy_import
	mov rax, qword ptr [rbp - 88]
	cmp qword ptr [rbp - 80], rax
	jne .Lff5c0
.Lff628:
	test bl, 1
	mov rbx, qword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 104]
	mov r12, qword ptr [rbp - 96]
	je .Lff8be
	lea rsi, [r12 + 40]
	lea rdi, [rbp - 80]
	mov edx, 8
	call memcpy_import
	lea rsi, [rbx + 440]
	lea rdi, [rbp - 56]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rbp - 72], rcx
	cmp dword ptr [rax + 64], 0
	je .Lff695
	lea rsi, [rax + 48]
	lea rdi, [rbp - 80]
	mov edx, 16
	call memcmp
	mov rcx, qword ptr [rbp - 64]
	test eax, eax
	je .Lff716
.Lff695:
	lea rsi, [rbx + 20]
	lea rdi, [rbp - 56]
	mov edx, 4
	call memcpy_import
	mov r14d, dword ptr [rbp - 56]
	lea eax, [r14 - 1]
	xor r15d, r15d
	cmp eax, 63
	ja .Lff722
	lea r13, [rbx + 24]
	lea rbx, [rbp - 56]
	xor r15d, r15d
.Lff6c2:
	mov edx, 8
	mov rdi, rbx
	mov rsi, r13
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .Lff71f
	mov eax, esi
	and eax, 7
	jne .Lff71f
	add rsi, 108
	mov edx, 2
	mov rdi, rbx
	call memcpy_import
	movzx eax, word ptr [rbp - 56]
	add r15d, eax
	add r13, 8
	dec r14
	jne .Lff6c2
	jmp .Lff722
.Lff716:
	mov r15d, dword ptr [rcx + 64]
	jmp .Lff8a0
.Lff71f:
	xor r15d, r15d
.Lff722:
	lea rsi, [r12 + 48]
	lea rdi, [rbp - 56]
	mov edx, 4
	call memcpy_import
	mov r13d, dword ptr [rbp - 56]
	lea rsi, [r12 + 52]
	lea rdi, [rbp - 56]
	mov edx, 4
	call memcpy_import
	mov ebx, dword ptr [rbp - 56]
	lea rdi, [rbp - 56]
	mov edx, 8
	mov rsi, r12
	call memcpy_import
	mov r12, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + 76], 0
	mov dword ptr [rax + 64], 0
	lea ecx, [r15 - 1025]
	cmp ecx, 4294966272
	jb .Lff7eb
	cmp r13d, 8192
	ja .Lff7eb
	lea ecx, [rbx - 32]
	cmp ecx, 131039
	ja .Lff7eb
	lea rcx, [r12 - 65536]
	movabs rdx, 140737488289792
	cmp rcx, rdx
	jae .Lff7eb
	shr ebx, 2
	mov qword ptr [rbp - 96], rbx
	lea ecx, [rbx + 32760]
	movzx edx, cx
	or rdx, 32768
	movabs rcx, 4295032833
	imul rcx, rdx
	mov esi, r15d
	lea rdi, [rsi - 1]
	mov edx, esi
	and edx, 3
	cmp rdi, 3
	jae .Lff7f7
	xor edi, edi
	jmp .Lff852
.Lff7eb:
	lock
	inc dword ptr [rip + peds_data_3ed13c]
	jmp .Lff8be
.Lff7f7:
	and esi, 2147483644
	xor r8d, r8d
	xor edi, edi
.Lff802:
	mov r9, qword ptr [rax + 96]
	mov qword ptr [r9 + r8], rcx
	mov word ptr [r9 + r8 + 8], 0
	mov r9, qword ptr [rax + 96]
	mov qword ptr [r9 + r8 + 10], rcx
	mov word ptr [r9 + r8 + 18], 0
	mov r9, qword ptr [rax + 96]
	mov qword ptr [r9 + r8 + 20], rcx
	mov word ptr [r9 + r8 + 28], 0
	mov r9, qword ptr [rax + 96]
	mov qword ptr [r9 + r8 + 30], rcx
	mov word ptr [r9 + r8 + 38], 0
	add rdi, 4
	add r8, 40
	cmp rsi, rdi
	jne .Lff802
.Lff852:
	test rdx, rdx
	je .Lff876
	add rdi, rdi
	lea rsi, [rdi + 4*rdi]
.Lff85e:
	mov rdi, qword ptr [rax + 96]
	mov qword ptr [rdi + rsi], rcx
	mov word ptr [rdi + rsi + 8], 0
	add rsi, 10
	dec rdx
	jne .Lff85e
.Lff876:
	test r13, r13
	jne .Lff8e5
.Lff87b:
	mov rbx, qword ptr [rbp - 64]
	lea rdi, [rbx + 48]
	lea rsi, [rbp - 80]
	mov edx, 16
	call memcpy_import
	mov rcx, rbx
	mov dword ptr [rbx + 64], r15d
	mov rbx, qword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 104]
.Lff8a0:
	lock
	inc dword ptr [rip + peds_data_3ed134]
	lock
	inc dword ptr [rcx + 80]
	mov rdx, qword ptr [rcx + 96]
	mov rdi, rbx
	mov rsi, r14
	mov ecx, r15d
	call qword ptr [rip + peds_long_3ed120]
.Lff8be:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_ff8cc
inside_ff8cc:
	ret
.Lff8cd:
	lea rax, [rdx + 2*rax]
	add rax, 2
.Lff8d5:
	mov word ptr [rax], r14w
	inc dword ptr [rcx + 76]
.Lff8dc:
	add r12, 12
	dec r13
	je .Lff87b
.Lff8e5:
	mov edx, 12
	lea rdi, [rbp - 56]
	mov rsi, r12
	call memcpy_import
	mov rsi, qword ptr [rbp - 56]
	mov r14d, dword ptr [rbp - 48]
	mov rax, rsi
	shr rax, 32
	xor ebx, ebx
	cmp dword ptr [rip + peds_data_3ed0f8], eax
	je .Lff929
	mov ebx, 1
	cmp dword ptr [rip + peds_data_3ed0fc], eax
	je .Lff929
	mov ebx, 2
	cmp dword ptr [rip + peds_block_3ed100], eax
	jne .Lff8dc
.Lff929:
	shr r14d, 16
	lea eax, [r14 + 4]
	cmp eax, dword ptr [rbp - 96]
	ja .Lff8dc
	mov rdi, qword ptr [rbp - 88]
	call qword ptr [rip + peds_block_3ed0f0]
	test al, 1
	je .Lff8dc
	shr rax, 32
	cmp r15d, eax
	jbe .Lff8dc
	mov rcx, qword ptr [rbp - 64]
	mov rdx, qword ptr [rcx + 96]
	lea rax, [rax + 4*rax]
	cmp ebx, 1
	je .Lff8cd
	test ebx, ebx
	jne .Lff96f
	lea rax, [rdx + 2*rax]
	jmp .Lff8d5
.Lff96f:
	lea rax, [rdx + 2*rax]
	add rax, 4
	jmp .Lff8d5
	.byte 0x0f,0x1f,0x40,0x00
	.size detour_pose_tree_evaluation, . - detour_pose_tree_evaluation
.endif

// Unsure: returns zero.
.ifndef FROM_C_return_zero_pose_stub
	.section .text.return_zero_pose_stub,"ax",@progbits
	.globl return_zero_pose_stub
	.type return_zero_pose_stub,@function
return_zero_pose_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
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
	.size return_zero_pose_stub, . - return_zero_pose_stub
.endif

// Checks an unfinished creation and returns done, failed or still waiting.
.ifndef FROM_C_poll_pending_object_build
	.section .text.poll_pending_object_build,"ax",@progbits
	.globl poll_pending_object_build
	.type poll_pending_object_build,@function
poll_pending_object_build:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	lea rsi, [rip + data_47a1d0]
	call release_reference_get_state
	lea edx, [rax - 8]
	xor ecx, ecx
	cmp edx, -3
	jb .L10e82b
	mov rcx, qword ptr [rip + block_47a1f8]
	mov rdx, qword ptr [rip + data_47a200]
	mov qword ptr [rbx], rcx
	mov qword ptr [rbx + 8], rdx
	cmp eax, 5
	jne .L10e808
	cmp qword ptr [rip + data_47a1f0], 0
	jne .L10e808
	or rcx, rdx
	jne .L10e81f
.L10e808:
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
	mov dword ptr [rip + data_47a1cc], 6
	mov ecx, 2
	jmp .L10e82b
.L10e81f:
	inc qword ptr [rip + data_47a210]
	mov ecx, 1
.L10e82b:
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size poll_pending_object_build, . - poll_pending_object_build
.endif

// Makes a ped and keeps a reference for a later build.
.ifndef FROM_C_start_ped_creation_10ecf0
	.section .text.start_ped_creation_10ecf0,"ax",@progbits
	.globl start_ped_creation_10ecf0
	.type start_ped_creation_10ecf0,@function
start_ped_creation_10ecf0:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, rdx
	lea rdx, [rbp - 24]
	call make_ped_for_creation
	test rax, rax
	je .L10ed61
	mov qword ptr [rip + block_47a1b8], rax
	mov rcx, rax
	add rcx, -65536
	shr rcx, 16
	cmp rcx, 2147483646
	ja .L10ed4b
	mov ecx, eax
	and ecx, 3
	jne .L10ed4b
	mov rdi, rax
	mov rsi, rbx
	call hold_script_object_reference
	test al, al
	je .L10ed57
	mov eax, dword ptr [rbx + 8]
	mov dword ptr [rip + data_47a1c4], eax
	mov al, 1
	jmp .L10ed63
.L10ed4b:
	mov dword ptr [rip + data_47a1cc], 4
	jmp .L10ed61
.L10ed57:
	mov dword ptr [rip + data_47a1cc], 5
.L10ed61:
	xor eax, eax
.L10ed63:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size start_ped_creation_10ecf0, . - start_ped_creation_10ecf0
.endif

// Resolves the ped maker and returns the new ped handle.
.ifndef FROM_C_make_ped_for_creation
	.section .text.make_ped_for_creation,"ax",@progbits
	.globl make_ped_for_creation
	.type make_ped_for_creation,@function
make_ped_for_creation:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 128
	mov rbx, rsi
	mov r14, rdi
	movss dword ptr [rbp - 20], xmm0
	movabs rdi, 5819777663174839637
	mov rsi, rdx
	call begin_object_creation
	test eax, eax
	je .L10eeb9
	mov qword ptr [rbp - 144], r14
	lea rdi, [rbp - 136]
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 136], xmm0
	lea r14, [rbp - 120]
	mov qword ptr [rbp - 120], 0
	mov qword ptr [rbp - 112], 1
	mov qword ptr [rbp - 104], 0
	mov qword ptr [rbp - 96], 1
	movups xmmword ptr [rbp - 88], xmm0
	mov ecx, 4279174147
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 64], 1
	movups xmmword ptr [rbp - 56], xmm0
	mov eax, eax
	mov qword ptr [rbp - 40], rax
	mov edx, 12
	mov rsi, rbx
	call memcpy_import
	lea rsi, [rbp - 20]
	mov edx, 4
	mov rdi, r14
	call memcpy_import
	movabs rdi, -8864551782248973482
	call begin_native_call_context
	mov rdi, qword ptr [rbp - 144]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 136]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 128]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 120]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 112]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 104]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 96]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 88]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 80]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 72]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 64]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 56]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 48]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 40]
	call add_native_call_argument
	call run_prepared_native_handler
	mov rax, qword ptr [rax]
	jmp .L10eebb
.L10eeb9:
	xor eax, eax
.L10eebb:
	add rsp, 128
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size make_ped_for_creation, . - make_ped_for_creation
.endif

// Creates a ped in one go and returns its reference.
.ifndef FROM_C_create_ped_directly
	.section .text.create_ped_directly,"ax",@progbits
	.globl create_ped_directly
	.type create_ped_directly,@function
create_ped_directly:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdx
	call make_ped_for_creation
	cmp dword ptr [rip + data_47a1cc], 0
	jne .L10ef30
	mov rdi, rax
	mov rsi, rbx
	call finish_object_creation
	test al, al
	je .L10ef30
	mov r14, qword ptr [rbx]
	mov rbx, qword ptr [rbx + 8]
	movabs rdi, 4013409653658176259
	call begin_native_call_context
	mov rdi, r14
	call add_native_call_argument
	mov rdi, rbx
	call add_native_call_argument
	mov edi, 1
	call add_native_call_argument
	call run_prepared_native_handler
	mov al, 1
	jmp .L10ef32
.L10ef30:
	xor eax, eax
.L10ef32:
	pop rbx
	pop r14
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
	.size create_ped_directly, . - create_ped_directly
.endif

// Spawns a ped, deferring its build when many are requested in quick succession.
.ifndef FROM_C_create_ped_in_steps
	.section .text.create_ped_in_steps,"ax",@progbits
	.globl create_ped_in_steps
	.type create_ped_in_steps,@function
create_ped_in_steps:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov rbx, rdx
	movss dword ptr [rbp - 44], xmm0
	mov r14, rsi
	mov r15, rdi
	call get_frame_count
	sub rax, qword ptr [rip + peds_long_47a290]
	mov ecx, dword ptr [rip + peds_int_47a298]
	inc ecx
	cmp rax, 46
	mov eax, 1
	cmovb eax, ecx
	mov dword ptr [rip + peds_int_47a298], eax
	call get_frame_count
	mov qword ptr [rip + peds_long_47a290], rax
	cmp qword ptr [rip + peds_long_47a4f0], r15
	je .L10f046
	cmp qword ptr [rip + peds_long_47a4f8], r15
	je .L10f046
	cmp qword ptr [rip + peds_long_47a500], r15
	je .L10f046
	cmp qword ptr [rip + peds_long_47a508], r15
	je .L10f046
	cmp qword ptr [rip + peds_long_47a510], r15
	je .L10f046
	cmp qword ptr [rip + peds_long_47a518], r15
	je .L10f046
	cmp qword ptr [rip + peds_long_47a520], r15
	je .L10f046
	cmp qword ptr [rip + peds_long_47a528], r15
	je .L10f046
	cmp qword ptr [rip + peds_long_47a530], r15
	je .L10f046
	cmp qword ptr [rip + peds_long_47a538], r15
	je .L10f046
	cmp qword ptr [rip + peds_long_47a540], r15
	je .L10f046
	cmp qword ptr [rip + peds_long_47a548], r15
	je .L10f046
	movsxd rax, dword ptr [rip + peds_int_47a550]
	lea ecx, [rax + 1]
	mov dword ptr [rip + peds_int_47a550], ecx
	imul rcx, rax, 715827883
	mov rdx, rcx
	shr rdx, 63
	shr rcx, 33
	add ecx, edx
	shl ecx, 2
	lea ecx, [rcx + 2*rcx]
	sub eax, ecx
	cdqe
	lea rcx, [rip + peds_long_47a4f0]
	mov qword ptr [rcx + 8*rax], r15
.L10f046:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	mov rdi, r15
	call find_ped_build_slot
	test rax, rax
	je .L10f291
	mov r12, rax
	mov r13d, 300
	jmp .L10f075
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L10f070:
	dec r13d
	je .L10f0a7
.L10f075:
	mov eax, dword ptr [r12]
	cmp eax, 1
	jne .L10f0ab
	cmp qword ptr [r12 + 8], r15
	jne .L10f291
	mov rdi, r12
	call advance_ped_build_slot
	cmp dword ptr [r12], 1
	jne .L10f070
	call qword ptr [rip + peds_pointer_1fa218]
	test al, al
	jne .L10f070
	jmp .L10f291
.L10f0a7:
	mov eax, dword ptr [r12]
.L10f0ab:
	cmp eax, 2
	jne .L10f291
	cmp qword ptr [r12 + 8], r15
	jne .L10f291
	movups xmm0, xmmword ptr [r12 + 32]
	movaps xmmword ptr [rbp - 80], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [r12], xmm0
	movups xmmword ptr [r12 + 16], xmm0
	movups xmmword ptr [r12 + 32], xmm0
	movabs rdi, -3318896154311907052
	call begin_native_call_context
	mov r12, qword ptr [rbp - 80]
	mov rdi, r12
	call add_native_call_argument
	mov r13, qword ptr [rbp - 72]
	mov rdi, r13
	call add_native_call_argument
	call run_prepared_native_handler
	test rax, rax
	je .L10f291
	cmp dword ptr [rax], 0
	je .L10f291
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movsd xmm0, qword ptr [r14]
	movsd qword ptr [rbp - 128], xmm0
	movss xmm0, dword ptr [r14 + 8]
	addss xmm0, dword ptr [rip + peds_int_47a558]
	movss dword ptr [rbp - 120], xmm0
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 128]
	mov edx, 12
	call memcpy_import
	mov r15, qword ptr [rbp - 96]
	mov rax, qword ptr [rbp - 88]
	mov qword ptr [rbp - 104], rax
	mov dword ptr [rbp - 52], 0
	lea rdi, [rbp - 48]
	lea rsi, [rbp - 52]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	mov qword ptr [rbp - 112], rax
	movabs rdi, 6044495332638051502
	call begin_native_call_context
	mov rdi, r12
	call add_native_call_argument
	mov rdi, r13
	call add_native_call_argument
	mov rdi, r15
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 104]
	call add_native_call_argument
	xor edi, edi
	call add_native_call_argument
	xor edi, edi
	call add_native_call_argument
	xor edi, edi
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 112]
	call add_native_call_argument
	call run_prepared_native_handler
	movss xmm0, dword ptr [rbp - 44]
	movss dword ptr [rbp - 52], xmm0
	lea rdi, [rbp - 48]
	lea rsi, [rbp - 52]
	mov edx, 4
	call memcpy_import
	mov r15d, dword ptr [rbp - 48]
	movabs rdi, -5027254254166580231
	call begin_native_call_context
	mov rdi, r12
	call add_native_call_argument
	mov rdi, r13
	call add_native_call_argument
	mov rdi, r15
	call add_native_call_argument
	call run_prepared_native_handler
	movabs rdi, 2976431489574569093
	call begin_native_call_context
	mov rdi, r12
	call add_native_call_argument
	mov rdi, r13
	call add_native_call_argument
	xor edi, edi
	call add_native_call_argument
	call run_prepared_native_handler
	movabs rdi, 4013409653658176259
	call begin_native_call_context
	mov rdi, r12
	call add_native_call_argument
	mov rdi, r13
	call add_native_call_argument
	mov edi, 1
	call add_native_call_argument
	call run_prepared_native_handler
	inc dword ptr [rip + peds_long_47a2a0]
	mov rdi, r14
	call queue_ped_build
	call qword ptr [rip + peds_pointer_1fa218]
	mov r14b, 1
	jmp .L10f3f0
.L10f291:
	mov rdi, r14
	call queue_ped_build
	lea rdx, [rbp - 80]
	mov rdi, r15
	mov rsi, r14
	movss xmm0, dword ptr [rbp - 44]
	call qword ptr [rip + peds_data_1fa200]
	test al, al
	je .L10f34a
	movss xmm0, dword ptr [r14 + 8]
	movss dword ptr [rbp - 44], xmm0
	movabs rdi, 7810943464322015481
	call begin_native_call_context
	mov rdi, qword ptr [rbp - 80]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 72]
	call add_native_call_argument
	mov edi, 1
	call add_native_call_argument
	call run_prepared_native_handler
	mov r14b, 1
	test rax, rax
	je .L10f3f0
	lea rdi, [rbp - 96]
	mov edx, 12
	mov rsi, rax
	call memcpy_import
	movss xmm0, dword ptr [rbp - 88]
	subss xmm0, dword ptr [rbp - 44]
	ucomiss xmm0, dword ptr [rip + peds_int_16c870]
	jbe .L10f3f0
	movss xmm1, dword ptr [rip + int_16c910]
	ucomiss xmm1, xmm0
	jbe .L10f3f0
	movss dword ptr [rip + peds_int_47a558], xmm0
	mov byte ptr [rip + peds_byte_47a554], 1
	jmp .L10f3f0
.L10f34a:
	cmp qword ptr [rip + peds_long_47a4f0], r15
	je .L10f415
	cmp qword ptr [rip + peds_long_47a4f8], r15
	je .L10f42d
.L10f364:
	cmp qword ptr [rip + peds_long_47a500], r15
	je .L10f445
.L10f371:
	cmp qword ptr [rip + peds_long_47a508], r15
	je .L10f45d
.L10f37e:
	cmp qword ptr [rip + peds_long_47a510], r15
	je .L10f475
.L10f38b:
	cmp qword ptr [rip + peds_long_47a518], r15
	je .L10f48d
.L10f398:
	cmp qword ptr [rip + peds_long_47a520], r15
	je .L10f4a5
.L10f3a5:
	cmp qword ptr [rip + peds_long_47a528], r15
	je .L10f4bd
.L10f3b2:
	cmp qword ptr [rip + peds_long_47a530], r15
	je .L10f4d5
.L10f3bf:
	cmp qword ptr [rip + peds_long_47a538], r15
	je .L10f4ed
.L10f3cc:
	cmp qword ptr [rip + peds_long_47a540], r15
	je .L10f505
.L10f3d9:
	cmp qword ptr [rip + peds_long_47a548], r15
	jne .L10f3ed
.L10f3e2:
	mov qword ptr [rip + peds_long_47a548], 0
.L10f3ed:
	xor r14d, r14d
.L10f3f0:
	call get_frame_count
	mov qword ptr [rip + peds_long_47a290], rax
	movaps xmm0, xmmword ptr [rbp - 80]
	movups xmmword ptr [rbx], xmm0
	mov eax, r14d
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L10f415:
	mov qword ptr [rip + peds_long_47a4f0], 0
	cmp qword ptr [rip + peds_long_47a4f8], r15
	jne .L10f364
.L10f42d:
	mov qword ptr [rip + peds_long_47a4f8], 0
	cmp qword ptr [rip + peds_long_47a500], r15
	jne .L10f371
.L10f445:
	mov qword ptr [rip + peds_long_47a500], 0
	cmp qword ptr [rip + peds_long_47a508], r15
	jne .L10f37e
.L10f45d:
	mov qword ptr [rip + peds_long_47a508], 0
	cmp qword ptr [rip + peds_long_47a510], r15
	jne .L10f38b
.L10f475:
	mov qword ptr [rip + peds_long_47a510], 0
	cmp qword ptr [rip + peds_long_47a518], r15
	jne .L10f398
.L10f48d:
	mov qword ptr [rip + peds_long_47a518], 0
	cmp qword ptr [rip + peds_long_47a520], r15
	jne .L10f3a5
.L10f4a5:
	mov qword ptr [rip + peds_long_47a520], 0
	cmp qword ptr [rip + peds_long_47a528], r15
	jne .L10f3b2
.L10f4bd:
	mov qword ptr [rip + peds_long_47a528], 0
	cmp qword ptr [rip + peds_long_47a530], r15
	jne .L10f3bf
.L10f4d5:
	mov qword ptr [rip + peds_long_47a530], 0
	cmp qword ptr [rip + peds_long_47a538], r15
	jne .L10f3cc
.L10f4ed:
	mov qword ptr [rip + peds_long_47a538], 0
	cmp qword ptr [rip + peds_long_47a540], r15
	jne .L10f3d9
.L10f505:
	mov qword ptr [rip + peds_long_47a540], 0
	cmp qword ptr [rip + peds_long_47a548], r15
	je .L10f3e2
	jmp .L10f3ed
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size create_ped_in_steps, . - create_ped_in_steps
.endif

// Places a ped awaiting its build in a free slot when spawns come fast.
.ifndef FROM_C_queue_ped_build
	.section .text.queue_ped_build,"ax",@progbits
	.globl queue_ped_build
	.type queue_ped_build,@function
queue_ped_build:
	cmp dword ptr [rip + peds_int_47a298], 6
	jl .L10f8b4
	cmp byte ptr [rip + peds_byte_47a554], 1
	jne .L10f8b4
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	movsd xmm0, qword ptr [rdi]
	movsd qword ptr [rbp - 56], xmm0
	movss xmm0, dword ptr [rdi + 8]
	addss xmm0, dword ptr [rip + peds_int_16c6ac]
	movss dword ptr [rbp - 48], xmm0
	xor r15d, r15d
	lea r12, [rip + peds_long_47a4f0]
	xor r13d, r13d
	jmp .L10f59e
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10f590:
	add r13, 8
	cmp r13, 96
	je .L10f8a6
.L10f59e:
	mov r14, qword ptr [r13 + r12]
	test r14, r14
	je .L10f590
	mov rdi, r14
	call find_ped_build_slot
	test rax, rax
	jne .L10f590
	cmp r15d, 4
	je .L10f8a6
	call qword ptr [rip + peds_pointer_1fa220]
	xorps xmm0, xmm0
	cmp eax, 17
	jb .L10f8a6
	inc r15d
	cmp dword ptr [rip + peds_block_47a2b0], 0
	lea rbx, [rip + peds_block_47a2b0]
	je .L10f6b0
	cmp dword ptr [rip + peds_block_47a2e0], 0
	lea rbx, [rip + peds_block_47a2e0]
	je .L10f6b0
	cmp dword ptr [rip + peds_block_47a310], 0
	lea rbx, [rip + peds_block_47a310]
	je .L10f6b0
	cmp dword ptr [rip + peds_block_47a340], 0
	lea rbx, [rip + peds_block_47a340]
	je .L10f6b0
	cmp dword ptr [rip + peds_block_47a370], 0
	lea rbx, [rip + peds_block_47a370]
	je .L10f6b0
	cmp dword ptr [rip + peds_block_47a3a0], 0
	lea rbx, [rip + peds_block_47a3a0]
	je .L10f6b0
	cmp dword ptr [rip + peds_block_47a3d0], 0
	lea rbx, [rip + peds_block_47a3d0]
	je .L10f6b0
	cmp dword ptr [rip + peds_block_47a400], 0
	lea rbx, [rip + peds_block_47a400]
	je .L10f6b0
	cmp dword ptr [rip + peds_block_47a430], 0
	lea rbx, [rip + peds_block_47a430]
	je .L10f6b0
	cmp dword ptr [rip + peds_block_47a460], 0
	lea rbx, [rip + peds_block_47a460]
	je .L10f6b0
	cmp dword ptr [rip + peds_block_47a490], 0
	lea rbx, [rip + peds_block_47a490]
	je .L10f6b0
	cmp dword ptr [rip + peds_block_47a4c0], 0
	lea rbx, [rip + peds_block_47a4c0]
	jne .L10f590
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10f6b0:
	mov qword ptr [rbx], 1
	mov qword ptr [rbx + 8], r14
	lea rdx, [rbx + 16]
	movaps xmmword ptr [rbx + 16], xmm0
	movaps xmmword ptr [rbx + 32], xmm0
	xorps xmm0, xmm0
	mov rdi, r14
	lea rsi, [rbp - 56]
	call qword ptr [rip + peds_pointer_1fa208]
	test al, al
	jne .L10f590
	xorps xmm0, xmm0
	movaps xmmword ptr [rbx + 32], xmm0
	movaps xmmword ptr [rbx + 16], xmm0
	movaps xmmword ptr [rbx], xmm0
	cmp qword ptr [rip + peds_long_47a4f0], r14
	je .L10f78e
	cmp qword ptr [rip + peds_long_47a4f8], r14
	je .L10f7a6
.L10f707:
	cmp qword ptr [rip + peds_long_47a500], r14
	je .L10f7be
.L10f714:
	cmp qword ptr [rip + peds_long_47a508], r14
	je .L10f7d6
.L10f721:
	cmp qword ptr [rip + peds_long_47a510], r14
	je .L10f7ee
.L10f72e:
	cmp qword ptr [rip + peds_long_47a518], r14
	je .L10f806
.L10f73b:
	cmp qword ptr [rip + peds_long_47a520], r14
	je .L10f81e
.L10f748:
	cmp qword ptr [rip + peds_long_47a528], r14
	je .L10f836
.L10f755:
	cmp qword ptr [rip + peds_long_47a530], r14
	je .L10f84e
.L10f762:
	cmp qword ptr [rip + peds_long_47a538], r14
	je .L10f866
.L10f76f:
	cmp qword ptr [rip + peds_long_47a540], r14
	je .L10f87e
.L10f77c:
	cmp qword ptr [rip + peds_long_47a548], r14
	jne .L10f590
	jmp .L10f896
.L10f78e:
	mov qword ptr [rip + peds_long_47a4f0], 0
	cmp qword ptr [rip + peds_long_47a4f8], r14
	jne .L10f707
.L10f7a6:
	mov qword ptr [rip + peds_long_47a4f8], 0
	cmp qword ptr [rip + peds_long_47a500], r14
	jne .L10f714
.L10f7be:
	mov qword ptr [rip + peds_long_47a500], 0
	cmp qword ptr [rip + peds_long_47a508], r14
	jne .L10f721
.L10f7d6:
	mov qword ptr [rip + peds_long_47a508], 0
	cmp qword ptr [rip + peds_long_47a510], r14
	jne .L10f72e
.L10f7ee:
	mov qword ptr [rip + peds_long_47a510], 0
	cmp qword ptr [rip + peds_long_47a518], r14
	jne .L10f73b
.L10f806:
	mov qword ptr [rip + peds_long_47a518], 0
	cmp qword ptr [rip + peds_long_47a520], r14
	jne .L10f748
.L10f81e:
	mov qword ptr [rip + peds_long_47a520], 0
	cmp qword ptr [rip + peds_long_47a528], r14
	jne .L10f755
.L10f836:
	mov qword ptr [rip + peds_long_47a528], 0
	cmp qword ptr [rip + peds_long_47a530], r14
	jne .L10f762
.L10f84e:
	mov qword ptr [rip + peds_long_47a530], 0
	cmp qword ptr [rip + peds_long_47a538], r14
	jne .L10f76f
.L10f866:
	mov qword ptr [rip + peds_long_47a538], 0
	cmp qword ptr [rip + peds_long_47a540], r14
	jne .L10f77c
.L10f87e:
	mov qword ptr [rip + peds_long_47a540], 0
	cmp qword ptr [rip + peds_long_47a548], r14
	jne .L10f590
.L10f896:
	mov qword ptr [rip + peds_long_47a548], 0
	jmp .L10f590
.L10f8a6:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L10f8b4:
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size queue_ped_build, . - queue_ped_build
.endif

// Each tick works through the twelve pending ped slots.
.ifndef FROM_C_advance_pending_ped_builds
	.section .text.advance_pending_ped_builds,"ax",@progbits
	.globl advance_pending_ped_builds
	.type advance_pending_ped_builds,@function
advance_pending_ped_builds:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	call get_frame_count
	mov rbx, rax
	sub rbx, qword ptr [rip + peds_long_47a290]
	xor r12d, r12d
	lea r14, [rip + peds_block_47a2b0]
	mov r13, r14
	xor r15d, r15d
	jmp .L10f920
	nop
.L10f8f0:
	xorps xmm0, xmm0
	movaps xmmword ptr [r13 + 32], xmm0
	movaps xmmword ptr [r13 + 16], xmm0
	movaps xmmword ptr [r13], xmm0
	xor eax, eax
.L10f904:
	cmp eax, 1
	sbb r12d, -1
	add r15, 48
	cmp r15, 576
	je .L10fa01
.L10f91c:
	lea r13, [r14 + r15]
.L10f920:
	mov rdi, r13
	call advance_ped_build_slot
	mov eax, dword ptr [r15 + r14]
	cmp rbx, 46
	jb .L10f9e0
	cmp eax, 2
	jne .L10f904
	movabs rdi, -3318896154311907052
	call begin_native_call_context
	mov rdi, qword ptr [r13 + 32]
	call add_native_call_argument
	mov rdi, qword ptr [r13 + 40]
	call add_native_call_argument
	call run_prepared_native_handler
	test rax, rax
	je .L10f8f0
	cmp dword ptr [rax], 0
	je .L10f8f0
	lea rax, [r13 + 32]
	mov qword ptr [rbp - 48], rax
	movabs rdi, -589505834394436233
	call begin_native_call_context
	mov rdi, qword ptr [r13 + 32]
	call add_native_call_argument
	mov rdi, qword ptr [r13 + 40]
	call add_native_call_argument
	mov edi, 1
	call add_native_call_argument
	mov edi, 1
	call add_native_call_argument
	call run_prepared_native_handler
	movabs rdi, 4820640956387455879
	call begin_native_call_context
	mov rdi, qword ptr [rbp - 48]
	call add_native_call_argument
	call run_prepared_native_handler
	inc dword ptr [rip + peds_int_47a2a8]
	jmp .L10f8f0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10f9e0:
	cmp eax, 1
	sbb r12d, -1
	add r15, 48
	cmp r15, 576
	jne .L10f91c
	mov dword ptr [rip + peds_data_47a2a4], r12d
	jmp .L10fa2b
.L10fa01:
	mov dword ptr [rip + peds_data_47a2a4], r12d
	cmp rbx, 45
	jbe .L10fa2b
	lea rdi, [rip + peds_long_47a4f0]
	mov edx, 96
	xor esi, esi
	call memset
	mov dword ptr [rip + peds_int_47a298], 0
.L10fa2b:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size advance_pending_ped_builds, . - advance_pending_ped_builds
.endif

// Runs the next step of one pending ped and frees the slot when done.
.ifndef FROM_C_advance_ped_build_slot
	.section .text.advance_ped_build_slot,"ax",@progbits
	.globl advance_ped_build_slot
	.type advance_ped_build_slot,@function
advance_ped_build_slot:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp dword ptr [rdi], 1
	jne .L10fb26
	mov rbx, rdi
	add rdi, 16
	lea rsi, [rbx + 32]
	call qword ptr [rip + peds_data_1fa210]
	test eax, eax
	je .L10fb26
	cmp eax, 2
	jne .L10fb2d
	mov rax, qword ptr [rbx + 8]
	cmp qword ptr [rip + peds_long_47a4f0], rax
	je .L10fb69
	cmp qword ptr [rip + peds_long_47a4f8], rax
	je .L10fb81
.L10fa8f:
	cmp qword ptr [rip + peds_long_47a500], rax
	je .L10fb99
.L10fa9c:
	cmp qword ptr [rip + peds_long_47a508], rax
	je .L10fbb1
.L10faa9:
	cmp qword ptr [rip + peds_long_47a510], rax
	je .L10fbc9
.L10fab6:
	cmp qword ptr [rip + peds_long_47a518], rax
	je .L10fbe1
.L10fac3:
	cmp qword ptr [rip + peds_long_47a520], rax
	je .L10fbf9
.L10fad0:
	cmp qword ptr [rip + peds_long_47a528], rax
	je .L10fc11
.L10fadd:
	cmp qword ptr [rip + peds_long_47a530], rax
	je .L10fc29
.L10faea:
	cmp qword ptr [rip + peds_long_47a538], rax
	je .L10fc41
.L10faf7:
	cmp qword ptr [rip + peds_long_47a540], rax
	je .L10fc59
.L10fb04:
	cmp qword ptr [rip + peds_long_47a548], rax
	jne .L10fb18
.L10fb0d:
	mov qword ptr [rip + peds_long_47a548], 0
.L10fb18:
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 32], xmm0
	movups xmmword ptr [rbx + 16], xmm0
	movups xmmword ptr [rbx], xmm0
.L10fb26:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L10fb2d:
	mov dword ptr [rbx], 2
	movabs rdi, 2976431489574569093
	call begin_native_call_context
	mov rdi, qword ptr [rbx + 32]
	call add_native_call_argument
	mov rdi, qword ptr [rbx + 40]
	call add_native_call_argument
	mov edi, 1
	call add_native_call_argument
	add rsp, 8
	pop rbx
	pop rbp
	jmp run_prepared_native_handler
.L10fb69:
	mov qword ptr [rip + peds_long_47a4f0], 0
	cmp qword ptr [rip + peds_long_47a4f8], rax
	jne .L10fa8f
.L10fb81:
	mov qword ptr [rip + peds_long_47a4f8], 0
	cmp qword ptr [rip + peds_long_47a500], rax
	jne .L10fa9c
.L10fb99:
	mov qword ptr [rip + peds_long_47a500], 0
	cmp qword ptr [rip + peds_long_47a508], rax
	jne .L10faa9
.L10fbb1:
	mov qword ptr [rip + peds_long_47a508], 0
	cmp qword ptr [rip + peds_long_47a510], rax
	jne .L10fab6
.L10fbc9:
	mov qword ptr [rip + peds_long_47a510], 0
	cmp qword ptr [rip + peds_long_47a518], rax
	jne .L10fac3
.L10fbe1:
	mov qword ptr [rip + peds_long_47a518], 0
	cmp qword ptr [rip + peds_long_47a520], rax
	jne .L10fad0
.L10fbf9:
	mov qword ptr [rip + peds_long_47a520], 0
	cmp qword ptr [rip + peds_long_47a528], rax
	jne .L10fadd
.L10fc11:
	mov qword ptr [rip + peds_long_47a528], 0
	cmp qword ptr [rip + peds_long_47a530], rax
	jne .L10faea
.L10fc29:
	mov qword ptr [rip + peds_long_47a530], 0
	cmp qword ptr [rip + peds_long_47a538], rax
	jne .L10faf7
.L10fc41:
	mov qword ptr [rip + peds_long_47a538], 0
	cmp qword ptr [rip + peds_long_47a540], rax
	jne .L10fb04
.L10fc59:
	mov qword ptr [rip + peds_long_47a540], 0
	cmp qword ptr [rip + peds_long_47a548], rax
	je .L10fb0d
	jmp .L10fb18
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size advance_ped_build_slot, . - advance_ped_build_slot
.endif

// Returns the stored pending build counters.
.ifndef FROM_C_get_pending_ped_counts
	.section .text.get_pending_ped_counts,"ax",@progbits
	.globl get_pending_ped_counts
	.type get_pending_ped_counts,@function
get_pending_ped_counts:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + peds_long_47a2a0]
	mov edx, dword ptr [rip + peds_int_47a2a8]
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_pending_ped_counts, . - get_pending_ped_counts
.endif

// Stores the build functions and clears all slots.
.ifndef FROM_C_init_ped_build_queue
	.section .text.init_ped_build_queue,"ax",@progbits
	.globl init_ped_build_queue
	.type init_ped_build_queue,@function
init_ped_build_queue:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	lea rax, [rip + peds_data_1fa228]
	cmovne rax, rdi
	mov rcx, qword ptr [rax + 32]
	mov qword ptr [rip + peds_pointer_1fa220], rcx
	movups xmm0, xmmword ptr [rax]
	movups xmm1, xmmword ptr [rax + 16]
	movups xmmword ptr [rip + peds_data_1fa210], xmm1
	movups xmmword ptr [rip + peds_data_1fa200], xmm0
	xorps xmm0, xmm0
	movaps xmmword ptr [rip + peds_block_47a2b0], xmm0
	movaps xmmword ptr [rip + peds_block_47a2c0], xmm0
	movaps xmmword ptr [rip + peds_block_47a2d0], xmm0
	movaps xmmword ptr [rip + peds_block_47a2e0], xmm0
	movaps xmmword ptr [rip + peds_block_47a2f0], xmm0
	movaps xmmword ptr [rip + peds_block_47a300], xmm0
	movaps xmmword ptr [rip + peds_block_47a310], xmm0
	movaps xmmword ptr [rip + peds_block_47a320], xmm0
	movaps xmmword ptr [rip + peds_block_47a330], xmm0
	movaps xmmword ptr [rip + peds_block_47a340], xmm0
	movaps xmmword ptr [rip + peds_block_47a350], xmm0
	movaps xmmword ptr [rip + peds_block_47a360], xmm0
	movaps xmmword ptr [rip + peds_block_47a370], xmm0
	movaps xmmword ptr [rip + peds_block_47a380], xmm0
	movaps xmmword ptr [rip + peds_block_47a390], xmm0
	movaps xmmword ptr [rip + peds_block_47a3c0], xmm0
	movaps xmmword ptr [rip + peds_block_47a3b0], xmm0
	movaps xmmword ptr [rip + peds_block_47a3a0], xmm0
	movaps xmmword ptr [rip + peds_block_47a3d0], xmm0
	movaps xmmword ptr [rip + peds_block_47a3e0], xmm0
	movaps xmmword ptr [rip + peds_block_47a3f0], xmm0
	movaps xmmword ptr [rip + peds_block_47a400], xmm0
	movaps xmmword ptr [rip + peds_block_47a410], xmm0
	movaps xmmword ptr [rip + peds_block_47a420], xmm0
	movaps xmmword ptr [rip + peds_block_47a430], xmm0
	movaps xmmword ptr [rip + peds_block_47a440], xmm0
	movaps xmmword ptr [rip + peds_block_47a450], xmm0
	movaps xmmword ptr [rip + peds_block_47a460], xmm0
	movaps xmmword ptr [rip + peds_block_47a470], xmm0
	movaps xmmword ptr [rip + peds_block_47a480], xmm0
	movaps xmmword ptr [rip + peds_block_47a490], xmm0
	movaps xmmword ptr [rip + peds_block_47a4a0], xmm0
	movaps xmmword ptr [rip + peds_block_47a4b0], xmm0
	movaps xmmword ptr [rip + peds_block_47a4e0], xmm0
	movaps xmmword ptr [rip + peds_block_47a4d0], xmm0
	movaps xmmword ptr [rip + peds_block_47a4c0], xmm0
	lea rdi, [rip + peds_long_47a4f0]
	mov edx, 96
	xor esi, esi
	call memset
	mov qword ptr [rip + peds_long_47a290], 0
	mov dword ptr [rip + peds_int_47a550], 0
	mov dword ptr [rip + peds_int_47a298], 0
	mov byte ptr [rip + peds_byte_47a554], 0
	mov qword ptr [rip + peds_long_47a2a0], 0
	mov dword ptr [rip + peds_int_47a2a8], 0
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size init_ped_build_queue, . - init_ped_build_queue
.endif

// Returns the pending slot that holds a given ped.
.ifndef FROM_C_find_ped_build_slot
	.section .text.find_ped_build_slot,"ax",@progbits
	.globl find_ped_build_slot
	.type find_ped_build_slot,@function
find_ped_build_slot:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rip + peds_data_47a2b8], rdi
	jne .L10fe53
	mov eax, dword ptr [rip + peds_block_47a2b0]
	dec eax
	cmp eax, 2
	jae .L10fe53
	lea rax, [rip + peds_block_47a2b0]
	pop rbp
	ret
.L10fe53:
	cmp qword ptr [rip + peds_data_47a2e8], rdi
	jne .L10fe72
	mov eax, dword ptr [rip + peds_block_47a2e0]
	dec eax
	cmp eax, 2
	jae .L10fe72
	lea rax, [rip + peds_block_47a2e0]
	pop rbp
	ret
.L10fe72:
	cmp qword ptr [rip + peds_data_47a318], rdi
	jne .L10fe91
	mov eax, dword ptr [rip + peds_block_47a310]
	dec eax
	cmp eax, 2
	jae .L10fe91
	lea rax, [rip + peds_block_47a310]
	pop rbp
	ret
.L10fe91:
	cmp qword ptr [rip + peds_data_47a348], rdi
	jne .L10feb0
	mov eax, dword ptr [rip + peds_block_47a340]
	dec eax
	cmp eax, 2
	jae .L10feb0
	lea rax, [rip + peds_block_47a340]
	pop rbp
	ret
.L10feb0:
	cmp qword ptr [rip + peds_data_47a378], rdi
	jne .L10fecf
	mov eax, dword ptr [rip + peds_block_47a370]
	dec eax
	cmp eax, 2
	jae .L10fecf
	lea rax, [rip + peds_block_47a370]
	pop rbp
	ret
.L10fecf:
	cmp qword ptr [rip + peds_data_47a3a8], rdi
	jne .L10feee
	mov eax, dword ptr [rip + peds_block_47a3a0]
	dec eax
	cmp eax, 2
	jae .L10feee
	lea rax, [rip + peds_block_47a3a0]
	pop rbp
	ret
.L10feee:
	cmp qword ptr [rip + peds_data_47a3d8], rdi
	jne .L10ff0d
	mov eax, dword ptr [rip + peds_block_47a3d0]
	dec eax
	cmp eax, 2
	jae .L10ff0d
	lea rax, [rip + peds_block_47a3d0]
	pop rbp
	ret
.L10ff0d:
	cmp qword ptr [rip + peds_data_47a408], rdi
	jne .L10ff2c
	mov eax, dword ptr [rip + peds_block_47a400]
	dec eax
	cmp eax, 2
	jae .L10ff2c
	lea rax, [rip + peds_block_47a400]
	pop rbp
	ret
.L10ff2c:
	cmp qword ptr [rip + peds_data_47a438], rdi
	jne .L10ff4b
	mov eax, dword ptr [rip + peds_block_47a430]
	dec eax
	cmp eax, 2
	jae .L10ff4b
	lea rax, [rip + peds_block_47a430]
	pop rbp
	ret
.L10ff4b:
	cmp qword ptr [rip + peds_data_47a468], rdi
	jne .L10ff6a
	mov eax, dword ptr [rip + peds_block_47a460]
	dec eax
	cmp eax, 2
	jae .L10ff6a
	lea rax, [rip + peds_block_47a460]
	pop rbp
	ret
.L10ff6a:
	cmp qword ptr [rip + peds_data_47a498], rdi
	jne .L10ff89
	mov eax, dword ptr [rip + peds_block_47a490]
	dec eax
	cmp eax, 2
	jae .L10ff89
	lea rax, [rip + peds_block_47a490]
	pop rbp
	ret
.L10ff89:
	cmp qword ptr [rip + peds_data_47a4c8], rdi
	jne .L10ffa8
	mov eax, dword ptr [rip + peds_block_47a4c0]
	dec eax
	cmp eax, 2
	jae .L10ffa8
	lea rax, [rip + peds_block_47a4c0]
	pop rbp
	ret
.L10ffa8:
	xor eax, eax
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size find_ped_build_slot, . - find_ped_build_slot
.endif

// Schedules a test that spawns a small number of people.
.ifndef FROM_C_start_spawn_measurement
	.section .text.start_spawn_measurement,"ax",@progbits
	.globl start_spawn_measurement
	.type start_spawn_measurement,@function
start_spawn_measurement:
	xor eax, eax
	test esi, esi
	jle .L10ffff
	cmp byte ptr [rip + peds_byte_47a560], 0
	jne .L10ffff
	push rbp
	mov rbp, rsp
	mov rcx, rdi
	cmp esi, 8
	mov edx, 8
	cmovl edx, esi
	mov dword ptr [rip + peds_int_47a564], edx
	shl rdx, 3
	lea rdi, [rip + peds_data_47a570]
	mov rsi, rcx
	call memcpy_import
	lea rdi, [rip + run_spawn_time_measurement]
	xor esi, esi
	call create_script_routine
	mov byte ptr [rip + peds_byte_47a560], al
	pop rbp
.L10ffff:
	ret
	.size start_spawn_measurement, . - start_spawn_measurement
.endif

// Spawns people one by one and at once and logs frames and time.
.ifndef FROM_C_run_spawn_time_measurement
	.section .text.run_spawn_time_measurement,"ax",@progbits
	.globl run_spawn_time_measurement
	.type run_spawn_time_measurement,@function
run_spawn_time_measurement:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 328
	movabs rdi, 7237831195744897655
	call begin_native_call_context
	call run_prepared_native_handler
	test rax, rax
	je .L1105de
	mov rbx, qword ptr [rax]
	mov r14, qword ptr [rax + 8]
	movabs rdi, 7810943464322015481
	call begin_native_call_context
	mov rdi, rbx
	call add_native_call_argument
	mov rdi, r14
	call add_native_call_argument
	mov edi, 1
	call add_native_call_argument
	call run_prepared_native_handler
	test rax, rax
	je .L1105de
	lea rdi, [rbp - 116]
	mov edx, 12
	mov rsi, rax
	call memcpy_import
	movss xmm0, dword ptr [rbp - 108]
	addss xmm0, dword ptr [rip + peds_int_16c6ac]
	movss dword ptr [rbp - 108], xmm0
	xor ebx, ebx
	jmp .L110143
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1100a0:
	cmp rdx, rax
	jb .L1105e7
.L1100a9:
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	xor edi, edi
	call wait_in_script_routine
	mov ebx, dword ptr [rbp - 68]
	inc ebx
	cmp ebx, 4
	je .L1105f3
.L110143:
	call get_elapsed_milliseconds
	mov dword ptr [rbp - 100], eax
	mov r12d, dword ptr [rip + peds_int_47a564]
	test r12d, r12d
	mov dword ptr [rbp - 68], ebx
	jle .L110430
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	xor eax, eax
	jmp .L11019f
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L110170:
	mov eax, dword ptr [rbp - 104]
	mov qword ptr [rbp - 56], rax
.L110177:
	mov ebx, dword ptr [rbp - 68]
	test bl, 1
	mov r12d, dword ptr [rip + peds_int_47a564]
	mov eax, 1
	cmove eax, r12d
	mov rcx, qword ptr [rbp - 128]
	add ecx, eax
	mov rax, rcx
	cmp eax, r12d
	jge .L110436
.L11019f:
	lea ecx, [rax + 1]
	test bl, 1
	mov edx, eax
	mov qword ptr [rbp - 64], rdx
	cmove ecx, r12d
	mov qword ptr [rbp - 128], rax
	movsxd r14, eax
	mov dword ptr [rbp - 44], ecx
	movsxd rax, ecx
	mov qword ptr [rbp - 80], rax
	mov rax, r14
	shl rax, 4
	lea rcx, [rax + 2*rax]
	lea rax, [rip + peds_data_47a5b0]
	mov qword ptr [rbp - 88], rcx
	lea r12, [rax + rcx]
	lea rbx, [8*r14]
	mov qword ptr [rbp - 144], r12
	xor r13d, r13d
	lea r15, [rbp - 352]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L110200:
	mov rax, qword ptr [rbp - 64]
	add eax, r13d
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	lea rax, [rbx + 8*r13]
	addss xmm0, dword ptr [rbp - 116]
	lea rcx, [rip + peds_data_47a570]
	mov rdi, qword ptr [rcx + rax]
	movss dword ptr [rbp - 352], xmm0
	movsd xmm0, qword ptr [rbp - 112]
	movsd qword ptr [rbp - 348], xmm0
	xorps xmm0, xmm0
	movaps xmmword ptr [r12 + 32], xmm0
	movaps xmmword ptr [r12 + 16], xmm0
	movaps xmmword ptr [r12], xmm0
	mov qword ptr [r12 + 32], -1
	xorps xmm0, xmm0
	mov rsi, r15
	mov rdx, r12
	call start_ped_creation_10ecf0
	mov byte ptr [r12 + 40], al
	lea rax, [r14 + r13]
	inc rax
	inc r13
	add r12, 48
	cmp rax, qword ptr [rbp - 80]
	jl .L110200
	mov r12, qword ptr [rbp - 80]
	mov qword ptr [rbp - 96], r14
	mov ebx, dword ptr [rbp - 44]
	cmp dword ptr [rbp - 64], ebx
	jge .L110177
	mov rax, qword ptr [rbp - 56]
	add eax, 300
	mov dword ptr [rbp - 104], eax
	mov rax, qword ptr [rbp - 96]
	mov rcx, rax
	sub rcx, r12
	mov qword ptr [rbp - 136], rcx
	sub r12, rax
	mov ecx, r12d
	and ecx, 3
	sub ebx, dword ptr [rbp - 64]
	lea rax, [rip + peds_data_47a5b0]
	mov rdx, qword ptr [rbp - 88]
	add rax, rdx
	add rax, 184
	mov qword ptr [rbp - 88], rax
	and r12, -4
	neg r12
	mov qword ptr [rbp - 64], rcx
	mov eax, ecx
	shl eax, 4
	lea r14, [rax + 2*rax]
	xor r15d, r15d
	mov dword ptr [rbp - 44], ebx
	mov qword ptr [rbp - 80], r12
	.byte 0x66,0x90
.L1102f0:
	mov r12, qword ptr [rbp - 144]
	jmp .L110308
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L110300:
	add r12, 48
	dec ebx
	je .L110360
.L110308:
	cmp byte ptr [r12 + 40], 0
	je .L110300
	lea rsi, [r12 + 16]
	mov rdi, r12
	call poll_pending_object_build
	mov r13d, eax
	cmp dword ptr [r12 + 32], 0
	jns .L110343
	lea rdi, [rbp - 352]
	call get_spawn_diagnostics
	cmp qword ptr [rbp - 272], 0
	je .L110343
	mov dword ptr [r12 + 32], r15d
.L110343:
	test r13d, r13d
	je .L110300
	mov byte ptr [r12 + 40], 0
	cmp r13d, 1
	jne .L110300
	mov dword ptr [r12 + 36], r15d
	jmp .L110300
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L110360:
	cmp qword ptr [rbp - 136], -4
	jbe .L110380
	xor eax, eax
	mov rdx, qword ptr [rbp - 96]
	mov ebx, dword ptr [rbp - 44]
	cmp qword ptr [rbp - 64], 0
	jne .L1103d0
	jmp .L110401
	nop
.L110380:
	xor ecx, ecx
	mov rdx, qword ptr [rbp - 88]
	xor eax, eax
	mov ebx, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 96]
	mov r12, qword ptr [rbp - 80]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1103a0:
	and al, 1
	or al, byte ptr [rdx - 144]
	or al, byte ptr [rdx - 96]
	or al, byte ptr [rdx - 48]
	or al, byte ptr [rdx]
	setne al
	add rcx, -4
	add rdx, 192
	cmp r12, rcx
	jne .L1103a0
	mov rdx, rsi
	sub rdx, rcx
	cmp qword ptr [rbp - 64], 0
	je .L110401
.L1103d0:
	lea rcx, [rdx + 2*rdx]
	shl rcx, 4
	lea rdx, [rip + peds_data_47a5b0]
	add rcx, rdx
	add rcx, 40
	xor edx, edx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1103f0:
	and al, 1
	or al, byte ptr [rcx + rdx]
	setne al
	add rdx, 48
	cmp r14, rdx
	jne .L1103f0
.L110401:
	test al, 1
	je .L110177
	xor edi, edi
	call wait_in_script_routine
	inc r15d
	mov rax, qword ptr [rbp - 56]
	inc eax
	mov qword ptr [rbp - 56], rax
	cmp r15d, 300
	jne .L1102f0
	jmp .L110170
	nop
.L110430:
	xor eax, eax
	mov qword ptr [rbp - 56], rax
.L110436:
	test bl, 1
	lea r13, [rip + aOneByOne]
	lea rax, [rip + aAtOnce]
	cmove r13, rax
	call get_elapsed_milliseconds
	sub eax, dword ptr [rbp - 100]
	mov dword ptr [rsp], eax
	mov esi, 200
	lea rdi, [rbp - 352]
	lea rdx, [rip + aMeasureDPeople]
	mov ecx, r12d
	mov r8, r13
	mov r9, qword ptr [rbp - 56]
	xor eax, eax
	call measure_text_length_import
	cmp dword ptr [rip + peds_int_47a564], 0
	lea r12, [rip + aDD_0]
	jle .L1104e6
	mov r14d, eax
	cmp eax, 187
	jg .L1104e6
	mov ebx, 1
	lea r15, [rip + peds_data_47a5d4]
.L1104a0:
	movsxd rax, r14d
	lea rdi, [rax + rbp]
	add rdi, -352
	mov esi, 200
	sub rsi, rax
	mov ecx, dword ptr [r15 - 4]
	mov r8d, dword ptr [r15]
	mov rdx, r12
	xor eax, eax
	call measure_text_length_import
	movsxd rcx, dword ptr [rip + peds_int_47a564]
	cmp rbx, rcx
	jge .L1104e6
	add r14d, eax
	inc rbx
	add r15, 48
	cmp r14d, 188
	jl .L1104a0
.L1104e6:
	lea r13, [rbp - 352]
	mov rdi, r13
	call write_log_line
	mov eax, dword ptr [rip + peds_int_47a564]
	test eax, eax
	jle .L1100a9
	lea rbx, [rip + peds_data_47a5d4]
	xor r15d, r15d
	jmp .L110523
	nop
.L110510:
	inc r15
	movsxd rcx, eax
	add rbx, 48
	cmp r15, rcx
	.byte 0x0f,0x8d,0x7d,0x00,0x00,0x00
.L110523:
	cmp dword ptr [rbx], 0
	js .L110510
	movups xmm0, xmmword ptr [rbx - 20]
	movaps xmmword ptr [rbp - 352], xmm0
	mov r14, qword ptr [rbp - 352]
	mov r12, qword ptr [rbp - 344]
	movabs rdi, -589505834394436233
	call begin_native_call_context
	mov rdi, r14
	call add_native_call_argument
	mov rdi, r12
	call add_native_call_argument
	mov edi, 1
	call add_native_call_argument
	mov edi, 1
	call add_native_call_argument
	call run_prepared_native_handler
	movabs rdi, 4820640956387455879
	call begin_native_call_context
	mov rdi, r13
	call add_native_call_argument
	call run_prepared_native_handler
	mov eax, dword ptr [rip + peds_int_47a564]
	jmp .L110510
	test eax, eax
	jle .L1100a9
	cmp byte ptr [rip + peds_byte_47a5d8], 0
	jne .L1105e7
	mov eax, eax
	mov esi, 1
	lea rcx, [rip + peds_data_47a608]
	nop
.L1105c0:
	mov rdx, rsi
	cmp rax, rsi
	je .L1100a0
	lea rsi, [rdx + 1]
	cmp byte ptr [rcx], 0
	lea rcx, [rcx + 48]
	je .L1105c0
	jmp .L1100a0
.L1105de:
	lea rdi, [rip + aMeasurePlayerN]
	jmp .L1105ee
.L1105e7:
	lea rdi, [rip + aMeasureOneOfTh]
.L1105ee:
	call write_log_line
.L1105f3:
	mov byte ptr [rip + peds_byte_47a560], 0
	add rsp, 328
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
	.size run_spawn_time_measurement, . - run_spawn_time_measurement
.endif
