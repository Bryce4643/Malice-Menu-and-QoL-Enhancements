// The exact code of menu/missions.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Removes the job's two timers or markers and clears pending values.
.ifndef FROM_C_clear_job_messages
	.section .text.clear_job_messages,"ax",@progbits
	.globl clear_job_messages
	.type clear_job_messages,@function
clear_job_messages:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + storm_job_extra_blip]
	call remove_blip_if_possible
	lea rdi, [rip + storm_job_blip]
	call remove_blip_if_possible
	and dword ptr [rip + storm_driver_task_state], 0
	and dword ptr [rip + storm_job_finished_state], 0
	pop rbp
	ret
	.size clear_job_messages, . - clear_job_messages
.endif

// Adds a title and text to a small message queue.
.ifndef FROM_C_push_job_message
	.section .text.push_job_message,"ax",@progbits
	.globl push_job_message
	.type push_job_message,@function
push_job_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, dword ptr [rip + storm_job_state]
	mov rbx, rsi
	mov r14, rdi
	vmovss dword ptr [rbp - 44], xmm0
	cmp eax, 3
	jne .L1512fd
	lea rdi, [rip + missions_data_2ec4f4]
	lea rcx, [rip + storm_job_state]
	push 124
	pop rsi
	xor edx, edx
	call remove_array_element
	mov eax, dword ptr [rip + storm_job_state]
.L1512fd:
	lea ecx, [rax + 1]
	cdqe
	lea r12, [rip + storm_event_timer]
	mov rdx, r14
	imul r13, rax, 124
	mov dword ptr [rip + storm_job_state], ecx
	lea r15, [r13 + r12 + 920]
	lea rdi, [r13 + r12 + 872]
	mov rsi, r15
	call append_string_capped
	lea r14, [r13 + r12 + 992]
	mov rdi, r15
	mov rdx, rbx
	mov rsi, r14
	call append_string_capped
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss dword ptr [r14], xmm0
	inc dword ptr [rip + storm_job_event_count]
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size push_job_message, . - push_job_message
.endif

// Ends or abandons the storm chasing job and cleans everything up.
.ifndef FROM_C_end_storm_job
	.section .text.end_storm_job,"ax",@progbits
	.globl end_storm_job
	.type end_storm_job,@function
end_storm_job:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	vmovss xmm0, dword ptr [rip + storm_job_score]
	mov rbx, rdi
	vsubss xmm0, xmm0, dword ptr [rip + storm_job_start_time]
	and dword ptr [rip + storm_job_stage], 0
	and dword ptr [rip + storm_job_clock], 0
	mov dword ptr [rip + storm_job_mode], 0
	and dword ptr [rip + data_2ec134], 0
	mov ecx, dword ptr [rip + storm_job_payout]
	vcvttss2si eax, xmm0
	cmp ecx, eax
	jl .L1513b7
	mov eax, dword ptr [rip + storm_job_payout]
.L1513b7:
	mov dword ptr [rip + storm_job_payout], eax
	test rbx, rbx
	je .L151604
	mov r14, qword ptr [rip + storm_job_table]
	call pick_job_table_value
	mov r12d, dword ptr [rip + data_2eca0c]
	mov r15d, eax
	test r12d, r12d
	je .L151460
	mov edx, dword ptr [rip + chosen_job_offer]
	push 4
	pop rsi
	mov rdi, r14
	call get_data_table_record_1517d9
	cmp dword ptr [rax + 24], 0
	je .L1513ff
	and dword ptr [rip + int_2eca1c], 0
.L1513ff:
	mov r13d, dword ptr [rip + data_2eca08]
	mov rdi, r14
	mov esi, r15d
	lea eax, [r13 - 1]
	mov dword ptr [rip + data_2eca08], eax
	xor eax, eax
	cmp r13d, 2
	cmovge eax, r12d
	mov dword ptr [rip + data_2eca0c], eax
	call generate_job_offers
	dec r13d
	jg .L15146b
	lea rdi, [rip + aContractExpire]
	call translate_text
	lea rdi, [rip + aWeazelNewsHasN]
	mov r14, rax
	call translate_text
	vmovss xmm0, dword ptr [rip + int_23ffcc]
	mov rdi, r14
	mov rsi, rax
	call push_job_message
	jmp .L15146b
.L151460:
	mov rdi, r14
	mov esi, r15d
	call generate_job_offers
.L15146b:
	cmp dword ptr [rip + int_2eca2c], 0
	je .L151604
	cmp dword ptr [rip + storm_job_finished_state], 0
	jne .L151604
	mov r15, qword ptr [rip + long_2eca30]
	mov r12d, dword ptr [rip + long_2ec11c]
	push 80
	pop rdi
	call get_random_below_1049e0
	vmovss xmm6, dword ptr [rip + int_240688]
	vbroadcastss xmm7, dword ptr [rip + int_23fd10]
	vmovss xmm8, dword ptr [rip + int_2405f0]
	mov r14d, eax
	mov eax, r12d
	sar eax, 31
	andn r13d, eax, r12d
.L1514c2:
	sub r13d, 1
	jb .L151604
	mov eax, r14d
	xor edx, edx
	div r12d
	vmovss xmm1, dword ptr [r15 + 8*rdx + 4]
	vmovss xmm2, dword ptr [rbx]
	vmovss xmm0, dword ptr [r15 + 8*rdx]
	vsubss xmm1, xmm1, dword ptr [rbx + 4]
	vsubss xmm3, xmm0, xmm2
	vmulss xmm0, xmm1, xmm1
	vfmadd231ss xmm0, xmm3, xmm3
	vsqrtss xmm4, xmm0, xmm0
	vdivss xmm0, xmm6, xmm4
	vcmpltss xmm5, xmm6, xmm4
	vucomiss xmm4, xmm8
	vblendvps xmm0, xmm7, xmm0, xmm5
	vmovaps xmm5, xmm0
	vfmadd213ss xmm0, xmm3, xmm2
	vmovss dword ptr [rip + storm_target_position], xmm0
	vfmadd213ss xmm1, xmm5, dword ptr [rbx + 4]
	vmovss dword ptr [rip + data_2ec90c], xmm1
	jb .L151552
	call is_point_excluded
	vmovss xmm8, dword ptr [rip + int_2405f0]
	vbroadcastss xmm7, dword ptr [rip + int_23fd10]
	vmovss xmm6, dword ptr [rip + int_240688]
	test eax, eax
	je .L15155a
.L151552:
	inc r14d
	jmp .L1514c2
.L15155a:
	vmovss xmm0, dword ptr [rip + storm_target_position]
	vmovss xmm1, dword ptr [rip + data_2ec90c]
	vmovss xmm2, dword ptr [rip + int_23fc90]
	lea r15, [rbp - 44]
	lea r14, [rip + storm_target_position]
	mov rdi, r15
	call get_ground_height_at
	add rbx, 8
	cmp eax, 2
	lea rdi, [rip + aStranded]
	cmove rbx, r15
	vmovss xmm0, dword ptr [rbx]
	vmovss dword ptr [rip + storm_target_height], xmm0
	mov qword ptr [rip + storm_job_finished_state], 1
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + int_2ec924], eax
	call translate_text
	lea rdi, [rip + storm_job_blip]
	mov rsi, r14
	mov edx, 3510586524
	mov rcx, rax
	call update_job_blip
	lea rdi, [rip + aSomebodyIsStra]
	call translate_text
	lea rdi, [rip + aPickThemUpByCa]
	mov rbx, rax
	call translate_text
	vmovss xmm0, dword ptr [rip + int_23fe10]
	mov rdi, rbx
	mov rsi, rax
	call push_job_message
.L151604:
	mov rdi, qword ptr [rip + job_rank_table]
	xor r15d, r15d
	mov r12d, 1800
	lea rbx, [rip + data_27918c]
	push 7
	pop r14
	xor r13d, r13d
.L151622:
	test rdi, rdi
	je .L1516c0
	cmp r13, 23
	ja .L1516c0
	add rdi, r15
	call get_entity_from_handle
	test rax, rax
	je .L15169d
	mov rdi, rax
	call is_ped_safe_to_use
	test eax, eax
	je .L15169d
	mov rdi, qword ptr [rip + job_rank_table]
	add rdi, r15
	call is_entity_in_vehicle
	test eax, eax
	jne .L15169d
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rsi, qword ptr [rip + job_rank_table]
	mov ecx, 3600
	sub eax, dword ptr [rsi + r15 + 16]
	cmp dword ptr [rip + is_frame_rate_high], 0
	cmove ecx, r12d
	cmp eax, ecx
	jae .L15169d
	add rsi, r15
	mov edi, NATIVE_CLEAR_PED_TASKS_ADVANCED
	mov rdx, rbx
	mov ecx, r14d
	xor r8d, r8d
	call call_native_with_format
.L15169d:
	mov rdi, qword ptr [rip + job_rank_table]
	vxorps xmm0, xmm0, xmm0
	inc r13
	vmovups xmmword ptr [rdi + r15], xmm0
	and dword ptr [rdi + r15 + 16], 0
	add r15, 24
	jmp .L151622
.L1516c0:
	lea rdi, [rip + storm_area_blip]
	call remove_blip_if_possible
	lea rdi, [rip + storm_target_blip]
	call remove_blip_if_possible
	call restore_job_weather
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size end_storm_job, . - end_storm_job
.endif

// Clears the job message queue and pushes one new message for six seconds.
.ifndef FROM_C_replace_job_message
	.section .text.replace_job_message,"ax",@progbits
	.globl replace_job_message
	.type replace_job_message,@function
replace_job_message:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	lea rdi, [rip + storm_job_blip]
	mov rbx, rsi
	call remove_blip_if_possible
	push 8
	pop rdi
	call remove_job_entities_of_kind
	and dword ptr [rip + storm_job_finished_state], 0
	test r14, r14
	je .L151730
	vmovss xmm0, dword ptr [rip + int_23ffcc]
	mov rdi, r14
	mov rsi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp push_job_message
.L151730:
	pop rbx
	pop r14
	pop rbp
	ret
	.size replace_job_message, . - replace_job_message
.endif

// Runs the storm chasing job: offers, filming, viewers, payment and messages.
.ifndef FROM_C_update_storm_job
	.section .text.update_storm_job,"ax",@progbits
	.globl update_storm_job
	.type update_storm_job,@function
update_storm_job:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 344
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 240], rsi
	mov eax, dword ptr [rip + menu_frame_counter]
	push 10
	pop rcx
	xor edx, edx
	mov dword ptr [rbp - 44], ecx
	div ecx
	mov qword ptr [rbp - 112], rdi
	cmp edx, 3
	jne .L151859
	lea rsi, [rbp - 352]
	call get_ped_vehicle
	xor ebx, ebx
	test rax, rax
	je .L151864
	lea rdi, [rbp - 352]
	call get_model_hash_by_handle
	mov r14, rax
	jmp .L151867
.L151859:
	mov ebx, dword ptr [rip + storm_hit_state]
	jmp .L1518ed
.L151864:
	xor r14d, r14d
.L151867:
	push 2
	pop r12
	mov rsi, qword ptr [rbp - 112]
	mov edi, NATIVE_GET_MOBILE_PHONE_STATE_FOR_PED
	mov edx, r12d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r13, qword ptr [rip + storm_job_table]
	xor r15d, r15d
	mov qword ptr [rbp - 120], rax
.L151892:
	mov dword ptr [rip + storm_hit_state], ebx
	test r14, r14
	je .L1518c8
	movzx eax, word ptr [r13 + 36]
	cmp r15d, eax
	jae .L1518d0
	mov rdi, r13
	mov esi, r12d
	mov edx, r15d
	call get_data_table_record_1517d9
	inc r15d
	cmp qword ptr [rax], r14
	mov eax, 0
	cmove eax, r15d
	or ebx, eax
	jmp .L151892
.L1518c8:
	xor eax, eax
	push 3
	pop r12
	jmp .L1518d2
.L1518d0:
	mov eax, ebx
.L1518d2:
	mov rdx, qword ptr [rbp - 120]
	xor ecx, ecx
	add edx, -13
	test eax, eax
	setne cl
	cmp edx, 3
	cmovb ecx, r12d
	mov dword ptr [rip + storm_passed_count], ecx
.L1518ed:
	test ebx, ebx
	je .L151906
	mov rdi, qword ptr [rip + storm_job_table]
	dec ebx
	push 2
	pop rsi
	mov edx, ebx
	call get_data_table_record_1517d9
	jmp .L151908
.L151906:
	xor eax, eax
.L151908:
	mov ecx, dword ptr [rip + storm_job_stage]
	mov rdx, qword ptr [rip + storm_job_settings]
	mov r13d, dword ptr [rip + data_2ec144]
	xor esi, esi
	test ecx, ecx
	cmovne rsi, rdx
	mov qword ptr [rbp - 96], rsi
	mov qword ptr [rbp - 232], rsi
	push 5
	pop rsi
	vmovss xmm0, dword ptr [rip + storm_distance_to_player]
	mov dword ptr [rbp - 80], r13d
	cmove r13d, esi
	mov esi, dword ptr [rip + storm_passed_count]
	mov dword ptr [rbp - 84], ecx
	mov dword ptr [rbp - 224], r13d
	mov dword ptr [rbp - 220], esi
	mov dword ptr [rbp - 216], ecx
	vmovss dword ptr [rbp - 124], xmm0
	vmovss dword ptr [rbp - 212], xmm0
	je .L15197c
	vmovss xmm0, dword ptr [rdx + 16]
	vsubss xmm0, xmm0, dword ptr [rip + storm_elapsed_seconds]
	jmp .L151980
.L15197c:
	vxorps xmm0, xmm0, xmm0
.L151980:
	vmovss dword ptr [rbp - 208], xmm0
	mov qword ptr [rbp - 192], rdx
	mov dword ptr [rbp - 48], esi
	vmovss dword ptr [rbp - 128], xmm0
	test rax, rax
	je .L1519a3
	vmovss xmm0, dword ptr [rax + 16]
	jmp .L1519ab
.L1519a3:
	vmovss xmm0, dword ptr [rip + int_23fd10]
.L1519ab:
	mov r14, qword ptr [rip + storm_job_table]
	vmovss dword ptr [rbp - 76], xmm0
	vmovss dword ptr [rbp - 204], xmm0
	mov rdi, r14
	call get_job_rank
	push 3
	pop rsi
	mov rdi, r14
	mov edx, eax
	call get_data_table_record_1517d9
	vmovss xmm0, dword ptr [rax + 12]
	mov rdi, r14
	xor esi, esi
	mov edx, r13d
	xor ebx, ebx
	vmovss dword ptr [rbp - 200], xmm0
	and dword ptr [rbp - 196], 0
	vmovss dword ptr [rbp - 132], xmm0
	call get_data_table_record_1517d9
	mov qword ptr [rbp - 176], rax
	mov eax, dword ptr [rip + int_2ec188]
	cmp eax, dword ptr [rip + int_2ec1b4]
	je .L151b59
	cmp dword ptr [rip + int_2ec188], 0
	je .L151a9b
	mov dword ptr [rip + int_2ec1b4], 1
	and dword ptr [rip + missions_int_2ec1bc], 0
	and dword ptr [rip + missions_int_2ec19c], 0
	and qword ptr [rip + missions_long_2ec194], 0
	and dword ptr [rip + missions_long_2ec1a8], 0
	push 60
	pop rdi
	call get_random_below_1049e0
	mov eax, eax
	lea rdi, [rip + aYouReLive]
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm0, xmm0, dword ptr [rip + int_2403cc]
	vmovss dword ptr [rip + storm_event_timer], xmm0
	inc dword ptr [rip + storm_job_event_count]
	call translate_text
	lea rdi, [rip + aFilmTheStormTo]
	mov r14, rax
	call translate_text
	vmovss xmm0, dword ptr [rip + int_24033c]
	mov rdi, r14
	mov rsi, rax
	jmp .L151b54
.L151a9b:
	lea rdi, [rip + aPeakViewers]
	lea r12, [rbp - 280]
	call translate_text
	lea r14, [rbp - 352]
	mov rsi, r12
	mov rdx, rax
	mov rdi, r14
	call append_string_capped
	vmovss xmm0, dword ptr [rip + missions_data_2ec198]
	mov rdi, rax
	mov rsi, r12
	call format_short_number
	lea rdx, [rip + missions_text_26513a]
	mov rdi, rax
	mov rsi, r12
	call append_string_capped
	mov edx, dword ptr [rip + missions_long_2ec1a8]
	push 1
	pop rcx
	mov rdi, rax
	mov rsi, r12
	call format_number
	lea rdi, [rip + aInTips]
	mov r15, rax
	call translate_text
	mov rdi, r15
	mov rsi, r12
	mov rdx, rax
	call append_string_capped
	mov eax, dword ptr [rip + missions_data_2ec1ac]
	lea rdi, [rip + aStreamEnded]
	add dword ptr [rip + storm_job_elapsed_total], eax
	and dword ptr [rip + missions_data_2ec1ac], 0
	and dword ptr [rip + int_2ec1b4], 0
	and dword ptr [rip + missions_int_2ec1bc], 0
	call translate_text
	vmovss xmm0, dword ptr [rip + int_23ffcc]
	mov rdi, rax
	mov rsi, r14
.L151b54:
	call push_job_message
.L151b59:
	push 1
	pop rax
	mov rdi, qword ptr [rip + storm_job_table]
	xor esi, esi
	mov edx, r13d
	mov dword ptr [rbp - 160], eax
	mov dword ptr [rbp - 120], r13d
	mov qword ptr [rbp - 168], rdi
	call get_data_table_record_1517d9
	mov qword ptr [rbp - 72], rax
	mov eax, dword ptr [rip + storm_job_state]
	lea r13, [rip + storm_event_timer]
	vxorps xmm1, xmm1, xmm1
	lea r12, [rip + storm_job_state]
	push 124
	pop r14
	vmovaps xmm3, xmmword ptr [rbp - 64]
.L151ba3:
	cmp ebx, eax
	jge .L151c00
	movsxd rcx, ebx
	imul rcx, rcx, 124
	vmovss xmm0, dword ptr [rcx + r13 + 992]
	vsubss xmm0, xmm0, xmm3
	vucomiss xmm1, xmm0
	vmovss dword ptr [rcx + r13 + 992], xmm0
	jb .L151bfc
	lea rdi, [rip + missions_data_2ec4f4]
	mov esi, r14d
	mov edx, ebx
	mov rcx, r12
	lea r15d, [rbx - 1]
	call remove_array_element
	vmovaps xmm3, xmmword ptr [rbp - 64]
	inc dword ptr [rip + storm_job_event_count]
	vxorps xmm1, xmm1, xmm1
	mov ebx, r15d
	mov eax, dword ptr [rip + storm_job_state]
.L151bfc:
	inc ebx
	jmp .L151ba3
.L151c00:
	mov eax, dword ptr [rip + missions_int_2ec1bc]
	mov rbx, qword ptr [rbp - 192]
	mov r12d, dword ptr [rbp - 48]
	xor edx, edx
	mov ecx, eax
	sar ecx, 31
	andn ecx, ecx, eax
	imul rcx, rcx, 136
.L151c24:
	cmp rcx, rdx
	je .L151c46
	vaddss xmm0, xmm3, dword ptr [rdx + r13 + 184]
	vmovss dword ptr [rdx + r13 + 184], xmm0
	add rdx, 136
	jmp .L151c24
.L151c46:
	test eax, eax
	je .L151c81
	vmovss xmm0, dword ptr [rip + missions_int_2ec244]
	vucomiss xmm0, dword ptr [rip + int_23fc14]
	jbe .L151c81
	lea rdi, [rip + missions_data_2ec1c4]
	lea rcx, [rip + missions_int_2ec1bc]
	mov esi, 136
	xor edx, edx
	call remove_array_element
	vmovaps xmm3, xmmword ptr [rbp - 64]
	inc dword ptr [rip + storm_job_event_count]
.L151c81:
	mov r15d, dword ptr [rbp - 120]
	test r12d, r12d
	je .L151cf9
	cmp qword ptr [rbp - 96], 0
	je .L151cf9
	cmp r12d, 1
	je .L151ca4
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rbp - 76], xmm0
.L151ca4:
	mov rax, qword ptr [rbp - 72]
	vmovss xmm0, dword ptr [rax + 32]
	cmp r12d, 3
	je .L151cba
	vmovss xmm2, dword ptr [rbp - 76]
	jmp .L151cc2
.L151cba:
	vmovss xmm2, dword ptr [rip + int_23ff68]
.L151cc2:
	vmulss xmm1, xmm0, dword ptr [rbx + 36]
	vmulss xmm1, xmm2, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0xcc,0xa4,0x19,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0x43,0xa1,0x19,0x00
.endif
	vmovss dword ptr [rip + storm_job_score], xmm1
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm0, xmm1, xmm0
	vandps xmm0, xmm0, xmm3
	vaddss xmm0, xmm0, dword ptr [rip + missions_data_2ec1a4]
	vmovss dword ptr [rip + missions_data_2ec1a4], xmm0
.L151cf9:
	vmovss xmm1, dword ptr [rip + int_2403e8]
	vmovss xmm0, dword ptr [rip + storm_intensity_level]
	vmulss xmm2, xmm3, xmm1
	vfnmadd213ss xmm1, xmm3, xmm0
	vcmpltss xmm0, xmm2, xmm0
	vandps xmm0, xmm0, xmm1
	vmovss dword ptr [rip + storm_intensity_level], xmm0
	cmp dword ptr [rip + int_2ec1b4], 0
	je .L151dba
	vmovaps xmmword ptr [rbp - 272], xmm0
	vaddss xmm0, xmm3, dword ptr [rip + missions_long_2ec194]
	xor eax, eax
	test r12d, r12d
	mov edi, 1000
	sete al
	vmovss dword ptr [rip + missions_long_2ec194], xmm0
	mov dword ptr [rip + missions_int_2ec1b8], eax
	vmovss xmm0, dword ptr [rip + storm_event_timer]
	vmovss dword ptr [rbp - 76], xmm0
	call get_random_below_1049e0
	mov eax, eax
	vxorps xmm2, xmm2, xmm2
	vcvtsi2ss xmm0, xmm15, rax
	vdivss xmm1, xmm0, dword ptr [rip + int_23fc90]
	vxorps xmm0, xmm0, xmm0
	test r12d, r12d
	je .L151dfc
	mov rcx, qword ptr [rbp - 96]
	lea rax, [rip + missions_data_2791cc]
	test rcx, rcx
	cmovne rax, rcx
	xor ecx, ecx
	cmp r12d, 1
	sete dl
	cmp r12d, 3
	je .L151dc6
	mov cl, dl
	lea rsi, [rip + data_243c90]
	vmovss xmm2, dword ptr [rsi + 4*rcx]
	jmp .L151dce
.L151dba:
	mov dword ptr [rbp - 160], r12d
	jmp .L152023
.L151dc6:
	vmovss xmm2, dword ptr [rip + int_240840]
.L151dce:
	mov rcx, qword ptr [rbp - 72]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vaddss xmm4, xmm3, dword ptr [rbp - 272]
	vaddss xmm3, xmm3, dword ptr [rbp - 132]
	vmulss xmm2, xmm2, dword ptr [rcx + 36]
	vmulss xmm2, xmm4, xmm2
	vmulss xmm2, xmm2, dword ptr [rax + 40]
	vmulss xmm2, xmm3, xmm2
.L151dfc:
	vmovss xmm6, dword ptr [rbp - 76]
	vbroadcastss xmm4, dword ptr [rip + int_2400cc]
	vbroadcastss xmm5, dword ptr [rip + int_240038]
	vaddss xmm1, xmm1, dword ptr [rip + int_24022c]
	vcmpltss xmm3, xmm6, xmm2
	vsubss xmm2, xmm2, xmm6
	vblendvps xmm3, xmm5, xmm4, xmm3
	vmovaps xmm5, xmmword ptr [rbp - 64]
	vmovss xmm4, dword ptr [rip + int_23fd10]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0x99,0x0d,0x18,0xea,0x0e,0x00
.else
	.byte 0xc4,0xe2,0x59,0x99,0x0d,0x07,0xeb,0x0e,0x00
.endif
	vmulss xmm3, xmm5, xmm3
	vminss xmm3, xmm3, xmm4
	vfmadd213ss xmm3, xmm2, xmm6
	vmulss xmm1, xmm1, xmm3
	vmaxss xmm0, xmm1, xmm0
	vmovss dword ptr [rip + storm_event_timer], xmm0
	vmaxss xmm1, xmm0, dword ptr [rip + missions_data_2ec198]
	vmovss dword ptr [rip + missions_data_2ec198], xmm1
	test r12d, r12d
	je .L151f50
	vmovss xmm1, dword ptr [rip + missions_int_2ec19c]
	vxorps xmm2, xmm2, xmm2
	vsubss xmm1, xmm1, xmm5
	vucomiss xmm2, xmm1
	vmovss dword ptr [rip + missions_int_2ec19c], xmm1
	jb .L151f94
	vdivss xmm0, xmm0, dword ptr [rip + missions_int_2409cc]
	mov edi, 1000
	vaddss xmm0, xmm0, dword ptr [rip + int_240568]
	vmovss dword ptr [rbp - 72], xmm0
	call get_random_below_1049e0
	mov eax, eax
	vmovss xmm1, dword ptr [rip + int_2407dc]
	vcvtsi2ss xmm0, xmm15, rax
	vdivss xmm0, xmm0, dword ptr [rip + int_23fc90]
	vminss xmm1, xmm1, dword ptr [rbp - 72]
	vaddss xmm0, xmm0, dword ptr [rip + int_240138]
	vdivss xmm0, xmm0, xmm1
	vmovss dword ptr [rip + missions_int_2ec19c], xmm0
	vmovss xmm0, dword ptr [rip + missions_long_2ec194]
	vmovss dword ptr [rbp - 72], xmm0
	push 100
	pop r14
	mov edi, r14d
	call get_random_below_1049e0
	mov edi, r14d
	mov ebx, eax
	call get_random_below_1049e0
	cmp dword ptr [rbp - 84], 0
	je .L151f2a
	vmovss xmm0, dword ptr [rip + int_240238]
	vucomiss xmm0, dword ptr [rbp - 128]
	seta cl
	cmp ebx, 50
	setb dl
	test cl, dl
	jne .L151f79
.L151f2a:
	vmovss xmm0, dword ptr [rip + int_23ff6c]
	vucomiss xmm0, dword ptr [rbp - 72]
	seta cl
	cmp ebx, 45
	setb dl
	and dl, cl
	cmp ebx, 6
	setb cl
	or cl, dl
	je .L151f5f
	push 8
	jmp .L151f75
.L151f50:
	mov dword ptr [rbp - 160], 0
	jmp .L152023
.L151f5f:
	test r15d, r15d
	sete cl
	cmp eax, 25
	setb dl
	test cl, dl
	je .L152146
	push 7
.L151f75:
	pop rax
.L151f76:
	mov dword ptr [rbp - 44], eax
.L151f79:
	mov rdi, qword ptr [rbp - 168]
	mov edx, dword ptr [rbp - 44]
	lea rsi, [rbp - 232]
	xor ecx, ecx
	xor r8d, r8d
	call generate_chat_line
.L151f94:
	mov edi, 1000000
	call get_random_below_1049e0
	vmovss xmm1, dword ptr [rip + storm_event_timer]
	mov eax, eax
	vdivss xmm1, xmm1, dword ptr [rip + int_240730]
	vcvtsi2ss xmm0, xmm15, rax
	vmulss xmm1, xmm1, dword ptr [rbp - 64]
	vmulss xmm1, xmm1, dword ptr [rip + int_2404f4]
	vucomiss xmm1, xmm0
	jbe .L152023
	mov r14, qword ptr [rbp - 168]
	movzx edi, word ptr [r14 + 92]
	call get_random_below_1049e0
	push 9
	pop rbx
	mov rdi, r14
	mov esi, ebx
	mov edx, eax
	call get_data_table_record_1517d9
	mov r8d, dword ptr [rax]
	vmovq xmm0, qword ptr [rip + missions_long_2ec1a8]
	lea rsi, [rbp - 232]
	vmovd xmm1, r8d
	vpbroadcastd xmm1, xmm1
	vpaddd xmm0, xmm0, xmm1
	vmovq qword ptr [rip + missions_long_2ec1a8], xmm0
	push 1
	pop rcx
	mov rdi, r14
	mov edx, ebx
	mov dword ptr [rbp - 160], ecx
	call generate_chat_line
.L152023:
	cmp dword ptr [rip + storm_job_stage], 0
	lea rax, [rip + data_265828]
	je .L152059
	mov rax, qword ptr [rbp - 176]
	mov rbx, qword ptr [rip + storm_job_table]
	vmovss xmm0, dword ptr [rax + 20]
	mov rax, qword ptr [rip + storm_job_settings]
	vmulss xmm0, xmm0, dword ptr [rax + 24]
	mov eax, dword ptr [rax]
	add rax, rbx
	jmp .L152064
.L152059:
	mov rbx, qword ptr [rip + storm_job_table]
	vxorps xmm0, xmm0, xmm0
.L152064:
	vmovss dword ptr [rbp - 72], xmm0
	vmovss xmm0, dword ptr [rip + storm_event_timer]
	mov r12d, dword ptr [rip + int_2ec1b4]
	mov r14d, dword ptr [rip + storm_hit_state]
	mov r13b, byte ptr [rax]
	mov rdi, rbx
	vmovss dword ptr [rbp - 48], xmm0
	call get_job_rank
	vmovaps xmm3, xmmword ptr [rbp - 64]
	mov r15d, dword ptr [rip + data_2eca0c]
	test r15d, r15d
	je .L15231e
	mov edx, dword ptr [rip + chosen_job_offer]
	cmp edx, 2
	jne .L1520de
	vmovss xmm0, dword ptr [rip + int_2eca1c]
	test r12d, r12d
	je .L1520cd
	cmp dword ptr [rbp - 84], 0
	je .L1520cd
	vmovss xmm1, dword ptr [rbp - 48]
	vucomiss xmm1, xmm0
	ja .L1520d1
.L1520cd:
	vmovaps xmm1, xmm0
.L1520d1:
	vmovss dword ptr [rip + int_2eca1c], xmm1
	jmp .L15220a
.L1520de:
	cmp qword ptr [rbp - 96], 0
	mov dword ptr [rbp - 48], eax
	je .L1520f6
	mov rax, qword ptr [rbp - 192]
	mov al, byte ptr [rax + 8]
	and al, 1
	jmp .L1520f8
.L1520f6:
	xor eax, eax
.L1520f8:
	cmp dword ptr [rbp - 84], 0
	je .L1521dc
	cmp dword ptr [rbp - 160], 0
	je .L1521dc
	cmp edx, 5
	ja .L1521dc
	mov ecx, edx
	lea rsi, [rip + jpt_152128]
	movsxd rcx, dword ptr [rsi + 4*rcx]
	add rcx, rsi
	jmp rcx
	test al, al
	je .L1521dc
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + missions_data_2eca10]
	vucomiss xmm0, dword ptr [rbp - 124]
	jae .L1521b7
	jmp .L1521dc
.L152146:
	cmp r12d, 1
	sete cl
	cmp eax, 40
	setb dl
	push 5
	pop rsi
	mov dword ptr [rbp - 44], esi
	test cl, dl
	jne .L151f79
	cmp eax, 25
	setb cl
	test r15d, r15d
	sete dl
	cmp r12d, 3
	sete al
	and al, cl
	or dl, al
	je .L1526a7
	movzx eax, al
	lea eax, [rax + 2*rax + 3]
	jmp .L151f76
	and r13b, -2
	cmp r13b, 52
	sete al
	jmp .L1521ac
	test r12d, r12d
	setne al
	cmp dword ptr [rbp - 80], 0
	sete cl
	jmp .L1521b3
	test r14d, r14d
	setne al
.L1521ac:
	cmp dword ptr [rbp - 80], 2
	setl cl
.L1521b3:
	test al, cl
	je .L1521dc
.L1521b7:
	vaddss xmm1, xmm3, dword ptr [rip + int_2eca1c]
	vmovss dword ptr [rip + int_2eca1c], xmm1
	jmp .L152207
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + missions_data_2eca10]
	vmovss xmm1, dword ptr [rbp - 72]
	vucomiss xmm1, xmm0
	jae .L1521b7
.L1521dc:
	push 4
	pop rsi
	mov rdi, rbx
	call get_data_table_record_1517d9
	cmp dword ptr [rax + 24], 0
	je .L1521fa
	and dword ptr [rip + int_2eca1c], 0
	vxorps xmm1, xmm1, xmm1
	jmp .L152202
.L1521fa:
	vmovss xmm1, dword ptr [rip + int_2eca1c]
.L152202:
	vmovaps xmm3, xmmword ptr [rbp - 64]
.L152207:
	mov eax, dword ptr [rbp - 48]
.L15220a:
	vcvtsi2ss xmm0, xmm15, r15d
	vucomiss xmm0, xmm1
	ja .L15231e
	vpbroadcastd xmm1, dword ptr [rip + int_2404fc]
	and dword ptr [rip + data_2eca0c], 0
	vmovq xmm0, qword ptr [rip + job_player_stats]
	vpinsrd xmm1, xmm1, dword ptr [rip + missions_int_2eca18], 0
	vpaddd xmm0, xmm0, xmm1
	vmovq qword ptr [rip + job_player_stats], xmm0
	mov ebx, dword ptr [rip + missions_int_2eca14]
	test ebx, ebx
	je .L15231e
	add dword ptr [rip + storm_job_elapsed_total], ebx
	lea rdi, [rip + aContractDone]
	lea r12, [rbp - 304]
	mov r14d, eax
	call translate_text
	lea r15, [rbp - 352]
	mov rsi, r12
	mov rdx, rax
	mov rdi, r15
	call append_string_capped
	lea rdx, [rip + text_26511b]
	mov rdi, rax
	mov rsi, r12
	call append_string_capped
	push 1
	pop rcx
	mov rdi, rax
	mov rsi, r12
	mov edx, ebx
	call format_number
	lea rdi, [rip + aWeazelNewsSays]
	call translate_text
	vmovd xmm0, dword ptr [rip + int_23ffcc]
	mov rdi, r15
	mov rsi, rax
	call push_job_message
	mov rdi, qword ptr [rip + storm_job_table]
	call get_job_rank
	vmovaps xmm3, xmmword ptr [rbp - 64]
	cmp eax, r14d
	jbe .L15231e
	lea rdi, [rip + aRankUp]
	call translate_text
	mov r15, qword ptr [rip + storm_job_table]
	mov rbx, rax
	inc r14d
	push 3
	pop rsi
	mov rdi, r15
	mov edx, r14d
	call get_data_table_record_1517d9
	vmovd xmm0, dword ptr [rip + int_23ffcc]
	mov esi, dword ptr [rax]
	mov rdi, rbx
	add rsi, r15
	call push_job_message
	vmovaps xmm3, xmmword ptr [rbp - 64]
.L15231e:
	mov eax, dword ptr [rip + storm_chase_request]
	mov dword ptr [rip + storm_chase_request], 0
	cmp eax, 1
	sbb dword ptr [rip + game_native_call_count], -1
	cmp eax, 1
	vcvttss2si ecx, dword ptr [rip + storm_job_score]
	mov r13, qword ptr [rbp - 240]
	sete dl
	test ecx, ecx
	setg sil
	and sil, dl
	cmp sil, 1
	jne .L15239c
	add dword ptr [rip + storm_job_elapsed_total], ecx
	vcvtsi2ss xmm0, xmm15, ecx
	xor eax, eax
	add dword ptr [rip + storm_job_money_earned], ecx
	vmovss xmm1, dword ptr [rip + storm_job_start_time]
	and qword ptr [rip + storm_job_score], 0
	and dword ptr [rip + int_2ec1b0], 0
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [rip + storm_job_start_time], xmm0
	mov dword ptr [rip + int_2eca5c], eax
	jmp .L15271d
.L15239c:
	cmp eax, 1
	jne .L1523ad
	lea rdi, [rip + aNoFootageYetFi]
	jmp .L15270b
.L1523ad:
	cmp eax, 6
	jne .L1523cb
	and dword ptr [rbp - 100], 0
	cmp dword ptr [rip + storm_driver_task_state], 0
	je .L152407
	lea rdi, [rip + aItIsOnItsWayAl]
	jmp .L15270b
.L1523cb:
	mov ecx, dword ptr [rip + data_2eca0c]
	cmp eax, 5
	sete dl
	test ecx, ecx
	setne sil
	and sil, dl
	cmp sil, 1
	jne .L1523f2
	and dword ptr [rip + data_2eca0c], 0
	jmp .L15271d
.L1523f2:
	cmp eax, 5
	jne .L1525f1
	lea rdi, [rip + aThereIsNoContr]
	jmp .L15270b
.L152407:
	mov rdi, qword ptr [rbp - 112]
	lea rsi, [rbp - 352]
	call get_ped_vehicle
	test rax, rax
	je .L152440
	lea rdi, [rbp - 352]
	call get_entity_from_handle
	lea rdi, [rip + storm_job_ped_handle]
	mov rbx, rax
	call get_entity_from_handle
	cmp rbx, rax
	je .L15268c
.L152440:
	lea rbx, [rbp - 364]
	lea rdi, [rbp - 376]
	mov rsi, rbx
	call get_camera_position_rotation
	vmovss xmm1, dword ptr [rbx + 4]
	vmovss xmm0, dword ptr [rbx]
	vmovss xmm3, dword ptr [rip + int_23ffc8]
	mov al, 1
	xor r15d, r15d
	lea rbx, [rbp - 256]
	lea r14, [rbp - 144]
	lea r12, [rbp - 100]
	vmulss xmm2, xmm1, xmm1
	vfmadd231ss xmm2, xmm0, xmm0
	vsqrtss xmm2, xmm2, xmm2
	vaddss xmm2, xmm2, dword ptr [rip + int_240a60]
	vdivss xmm2, xmm3, xmm2
	vmulss xmm1, xmm1, xmm2
	vmulss xmm0, xmm0, xmm2
	vmovss dword ptr [rbp - 96], xmm1
	vpbroadcastd xmm1, dword ptr [rip + int_2402b4]
	vbroadcastss xmm0, xmm0
	vmovaps xmmword ptr [rbp - 192], xmm0
	vmovdqa xmmword ptr [rbp - 160], xmm1
.L1524c2:
	mov rdi, qword ptr [rip + storm_job_table]
	test al, 1
	je .L1525c9
	movzx ecx, word ptr [rdi + 84]
	cmp r15d, ecx
	ja .L1525c9
	vmovss xmm0, dword ptr [rip + int_23fd10]
	test r15d, r15d
	je .L152508
	lea edx, [r15 - 1]
	push 8
	pop rsi
	call get_data_table_record_1517d9
	vmovss xmm0, dword ptr [rip + int_23fd10]
	test rax, rax
	je .L152508
	vmovsd xmm0, qword ptr [rax]
.L152508:
	vmovshdup xmm1, xmm0
	vmovss xmm4, dword ptr [rbp - 96]
	vxorps xmm1, xmm1, xmmword ptr [rbp - 160]
	vmovsd xmm2, qword ptr [r13]
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r12
	vmulss xmm3, xmm4, xmm0
	vmulss xmm1, xmm4, xmm1
	vinsertps xmm1, xmm1, xmm3, 16
	vfmadd231ps xmm1, xmm0, xmmword ptr [rbp - 192]
	vbroadcastss xmm0, dword ptr [rip + int_240824]
	vfmadd213ps xmm1, xmm0, xmm2
	vmovlps qword ptr [rbp - 256], xmm1
	vmovss xmm0, dword ptr [r13 + 8]
	vmovss dword ptr [rbp - 248], xmm0
	vmovss xmm0, dword ptr [rip + int_2402d4]
	call find_road_spawn_point
	test eax, eax
	je .L15259f
	vmovss xmm1, dword ptr [rbp - 140]
	vmovss xmm0, dword ptr [rbp - 144]
	vsubss xmm1, xmm1, dword ptr [r13 + 4]
	vsubss xmm0, xmm0, dword ptr [r13]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	jmp .L1525a3
.L15259f:
	vxorps xmm0, xmm0, xmm0
.L1525a3:
	vmovss xmm1, dword ptr [rip + int_2403cc]
	inc r15d
	vcmpnltss xmm1, xmm1, xmm0
	vcmpnltss xmm0, xmm0, dword ptr [rip + int_240b08]
	vorps xmm0, xmm1, xmm0
	vmovd eax, xmm0
	jmp .L1524c2
.L1525c9:
	vmovss xmm0, dword ptr [rbp - 136]
	vaddss xmm0, xmm0, dword ptr [rip + int_240138]
	vmovss dword ptr [rbp - 136], xmm0
	test al, 1
	je .L152611
	lea rdi, [rip + aNoRoadNearYou]
	jmp .L15270b
.L1525f1:
	add eax, -2
	cmp eax, 2
	ja .L15271d
	test ecx, ecx
	je .L1526ce
	lea rdi, [rip + aOneContractAtA]
	jmp .L15270b
.L152611:
	mov edx, dword ptr [rip + missions_int_2ecc54]
	push 2
	pop rsi
	call get_data_table_record_1517d9
	vmovd xmm0, dword ptr [rbp - 100]
	mov rdi, qword ptr [rax]
	push 4
	pop rsi
	mov rcx, qword ptr [rbp - 112]
	lea rdx, [rbp - 144]
	call request_job_model_spawn
	test eax, eax
	je .L1526c5
	mov qword ptr [rip + storm_driver_task_state], 1
	lea rdi, [rip + aChaseVehicle_0]
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + storm_job_step_started_at], eax
	call translate_text
	lea rdi, [rip + aAMechanicIsBri]
	mov rbx, rax
	call translate_text
	vmovd xmm0, dword ptr [rip + int_2405d4]
	mov rdi, rbx
	mov rsi, rax
	call push_job_message
	jmp .L152718
.L15268c:
	cmp dword ptr [rip + storm_driver_task_state], 0
	lea rax, [rip + aGetOutOfTheOld]
	lea rdi, [rip + aItIsOnItsWayAl]
	cmove rdi, rax
	jmp .L15270b
.L1526a7:
	push 2
	pop rax
	mov dword ptr [rbp - 44], eax
	cmp r15d, 1
	je .L151f79
	xor eax, eax
	cmp r15d, 4
	setl al
	jmp .L151f76
.L1526c5:
	lea rdi, [rip + aAVehicleIsStil]
	jmp .L15270b
.L1526ce:
	mov eax, eax
	imul rcx, rax, 28
	lea rax, [rip + job_offer_table]
	cmp dword ptr [rcx + rax + 8], 0
	je .L152704
	add rax, rcx
	vmovups xmm0, xmmword ptr [rax]
	vmovdqu xmm1, xmmword ptr [rax + 12]
	vmovdqu xmmword ptr [rip + missions_data_2eca10], xmm1
	vmovups xmmword ptr [rip + chosen_job_offer], xmm0
	and dword ptr [rax + 8], 0
	jmp .L15271d
.L152704:
	lea rdi, [rip + aThisOneIsTaken]
.L15270b:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L152718:
	vmovaps xmm3, xmmword ptr [rbp - 64]
.L15271d:
	vmovss xmm0, dword ptr [rip + long_2ec10c]
	vpxor xmm1, xmm1, xmm1
	vsubss xmm0, xmm0, xmm3
	vmovss dword ptr [rip + long_2ec10c], xmm0
	vucomiss xmm1, xmm0
	mov eax, dword ptr [rip + storm_job_stage]
	setae cl
	test eax, eax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L1527ed
	mov eax, dword ptr [rip + long_2ec11c]
	mov rbx, qword ptr [rip + long_2eca30]
	cmp eax, 80
	jne .L152783
	lea rcx, [rip + long_2ec11c]
	push 8
	pop rsi
	mov rdi, rbx
	xor edx, edx
	call remove_array_element
	vmovaps xmm3, xmmword ptr [rbp - 64]
	mov eax, dword ptr [rip + long_2ec11c]
.L152783:
	lea ecx, [rax + 1]
	cdqe
	vmovss xmm2, dword ptr [rip + int_24035c]
	mov dword ptr [rip + long_2ec11c], ecx
	mov rcx, qword ptr [rip + storm_position_xy]
	mov qword ptr [rbx + 8*rax], rcx
	xor eax, eax
	vmovss xmm0, dword ptr [rip + storm_distance_to_player]
	vsubss xmm1, xmm0, dword ptr [rip + missions_data_2ec110]
	vucomiss xmm2, xmm1
	seta al
	neg eax
	vucomiss xmm1, dword ptr [rip + int_23fe10]
	push 1
	pop rcx
	vbroadcastss xmm1, dword ptr [rip + int_2407dc]
	cmovbe ecx, eax
	mov dword ptr [rip + missions_data_2ec120], ecx
	vinsertps xmm0, xmm1, xmm0, 16
	vmovlps qword ptr [rip + long_2ec10c], xmm0
	mov eax, dword ptr [rip + storm_job_stage]
.L1527ed:
	test eax, eax
	je .L152830
	vmovss xmm0, dword ptr [rip + storm_distance_to_player]
	vmovss xmm1, dword ptr [rip + int_2406d0]
	vbroadcastss xmm2, dword ptr [rip + int_24076c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xcd,0xd7,0x0e,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xc0,0xd8,0x0e,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_240a08]
	vminss xmm0, xmm0, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_24076c]
	vblendvps xmm0, xmm0, xmm2, xmm1
	jmp .L152838
.L152830:
	vmovss xmm0, dword ptr [rip + int_240608]
.L152838:
	vmovss xmm1, dword ptr [rip + missions_int_2ec114]
	vxorps xmm2, xmm2, xmm2
	vcmpltss xmm2, xmm2, xmm1
	vblendvps xmm1, xmm0, xmm1, xmm2
	vaddss xmm2, xmm3, dword ptr [rip + missions_int_2ec118]
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rip + missions_int_2ec118], xmm2
	vmulss xmm2, xmm3, dword ptr [rip + int_23ff68]
	vminss xmm2, xmm2, dword ptr [rip + int_23fd10]
	vfmadd213ss xmm2, xmm0, xmm1
	vmovss dword ptr [rip + missions_int_2ec114], xmm2
	mov r15d, dword ptr [rip + storm_shared_job_index]
	mov eax, dword ptr [rip + menu_frame_counter]
	push 6
	pop rcx
	xor edx, edx
	div ecx
	test edx, edx
	je .L1528aa
	mov eax, dword ptr [rip + int_2ecc50]
	cmp eax, dword ptr [rip + storm_job_event_count]
	je .L152b45
.L1528aa:
	inc r15d
	mov rdi, qword ptr [rbp - 112]
	mov eax, r15d
	and eax, 1
	imul rbx, rax, 2552
	add rbx, qword ptr [rip + storm_shared_job_block]
	call get_entity_from_handle
	mov r14, qword ptr [rip + storm_job_settings]
	mov r12, rax
	test r14, r14
	jne .L1528ee
	mov rdi, qword ptr [rip + storm_job_table]
	push 1
	pop rsi
	push 2
	pop rdx
	call get_data_table_record_1517d9
	mov r14, rax
.L1528ee:
	mov eax, dword ptr [rip + storm_job_event_count]
	lea rsi, [rip + storm_event_timer]
	mov ecx, 1820
	mov rdi, rbx
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm0, xmm1, dword ptr [rip + data_2ec104]
	vbroadcastss xmm2, dword ptr [rip + int_23ffd4]
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	mov dword ptr [rip + int_2ecc50], eax
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov qword ptr [rbx + 1824], r14
	lea rcx, [rip + data_265828]
	mov rax, qword ptr [rip + storm_job_title_text]
	vblendvps xmm0, xmm3, xmm2, xmm0
	test rax, rax
	cmovne rcx, rax
	mov qword ptr [rbx + 1832], rcx
	cmp dword ptr [rip + storm_job_stage], 0
	je .L152964
	vmovss xmm1, dword ptr [rip + storm_distance_to_player]
.L152964:
	vmovss dword ptr [rbx + 1840], xmm1
	je .L1529d2
	mov rax, qword ptr [rbp - 176]
	mov rdi, r14
	vmovss xmm1, dword ptr [rax + 20]
	vmulss xmm1, xmm1, dword ptr [r14 + 24]
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [rbx + 1844], xmm0
	vmovss xmm0, dword ptr [rip + missions_int_2ec114]
	vmovss dword ptr [rbx + 1848], xmm0
	vmovss xmm0, dword ptr [rip + storm_elapsed_seconds]
	call get_remaining_time_fraction
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vbroadcastss xmm2, dword ptr [rip + int_240234]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_240234]
	vblendvps xmm0, xmm1, xmm2, xmm0
	jmp .L1529f2
.L1529d2:
	vaddss xmm0, xmm0, xmm0
	vmovss dword ptr [rbx + 1844], xmm0
	vmovss xmm0, dword ptr [rip + missions_int_2ec114]
	vmovss dword ptr [rbx + 1848], xmm0
	vxorps xmm0, xmm0, xmm0
.L1529f2:
	vmovss dword ptr [rbx + 1852], xmm0
	vmovss xmm0, dword ptr [rip + missions_int_2ec118]
	vmovss dword ptr [rbx + 1856], xmm0
	vmovss xmm0, dword ptr [r13]
	vmovss dword ptr [rbx + 1860], xmm0
	vmovss xmm0, dword ptr [r13 + 4]
	vmovss dword ptr [rbx + 1864], xmm0
	vmovss xmm0, dword ptr [rip + storm_position_xy]
	vmovss dword ptr [rbx + 1868], xmm0
	vmovss xmm0, dword ptr [rip + data_2ec0b4]
	vmovss dword ptr [rbx + 1872], xmm0
	test r12, r12
	je .L152a57
	mov rax, qword ptr [r12 + 80]
	mov qword ptr [rbx + 1876], rax
.L152a57:
	mov eax, dword ptr [rip + storm_job_stage]
	mov ecx, dword ptr [rbp - 120]
	mov dword ptr [rbx + 2524], eax
	mov dword ptr [rbx + 2528], ecx
	cmp dword ptr [rip + storm_hit_state], 0
	je .L152a84
	mov edx, dword ptr [rip + int_2ec1b4]
	xor ecx, ecx
	or edx, eax
	setne cl
	jmp .L152a86
.L152a84:
	xor ecx, ecx
.L152a86:
	mov dword ptr [rbx + 2532], ecx
	mov ecx, dword ptr [rip + missions_data_2ec120]
	mov dword ptr [rbx + 2536], ecx
	test eax, eax
	je .L152b06
	vmovss xmm0, dword ptr [rip + storm_distance_to_player]
	mov rdi, qword ptr [rip + storm_job_table]
	vmovss dword ptr [rbp - 64], xmm0
	push 4
	pop rdx
	mov rsi, r14
	call scale_job_reward
	vmovss xmm1, dword ptr [rbp - 64]
	vxorps xmm2, xmm2, xmm2
	vdivss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vsubss xmm0, xmm1, xmm0
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + missions_int_240394]
	vsubss xmm1, xmm1, dword ptr [r14 + 44]
	vsqrtss xmm2, xmm0, xmm0
	vmulss xmm0, xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xad,0x05,0xd0,0xde,0x0e,0x00
.else
	.byte 0xc4,0xe2,0x69,0xad,0x05,0xbf,0xdf,0x0e,0x00
.endif
	vcvttss2si eax, xmm0
	jmp .L152b0b
.L152b06:
	mov eax, 1012
.L152b0b:
	mov dword ptr [rbx + 2540], eax
	mov ecx, 640
	mov eax, dword ptr [rip + long_2ec11c]
	mov dword ptr [rbx + 2544], eax
	add rbx, 1884
	test r15d, r15d
	mov rsi, qword ptr [rip + long_2eca30]
	mov rdi, rbx
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	push 2
	pop rax
	cmovne eax, r15d
	mov dword ptr [rip + storm_shared_job_index], eax
.L152b45:
	add rsp, 344
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_storm_job, . - update_storm_job
.endif

// Checks a map point against blocked rectangles and a native test.
.ifndef FROM_C_is_point_excluded
	.section .text.is_point_excluded,"ax",@progbits
	.globl is_point_excluded
	.type is_point_excluded,@function
is_point_excluded:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov r14, qword ptr [rip + storm_job_table]
	vmovss dword ptr [rbp - 48], xmm0
	vxorps xmm0, xmm0, xmm0
	xor r15d, r15d
	vmovss dword ptr [rbp - 44], xmm1
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymmword ptr [rbp - 96], ymm0
	movzx r13d, word ptr [r14 + 68]
	push 6
	pop r12
	push 1
	pop rbx
.L152c29:
	cmp r13d, r15d
	je .L152c73
	mov rdi, r14
	mov esi, r12d
	mov edx, r15d
	vzeroupper
	call get_data_table_record_1517d9
	vmovss xmm0, dword ptr [rbp - 48]
	vucomiss xmm0, dword ptr [rax]
	jb .L152c6e
	vmovss xmm0, dword ptr [rax + 8]
	vucomiss xmm0, dword ptr [rbp - 48]
	jb .L152c6e
	vmovss xmm0, dword ptr [rbp - 44]
	vucomiss xmm0, dword ptr [rax + 4]
	jb .L152c6e
	vmovss xmm0, dword ptr [rax + 12]
	vucomiss xmm0, dword ptr [rbp - 44]
	jae .L152cb9
.L152c6e:
	inc r15d
	jmp .L152c29
.L152c73:
	vmovss xmm0, dword ptr [rbp - 48]
	vmovss xmm2, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rip + int_23fd88]
	lea rsi, [rbp - 128]
	lea rax, [rbp - 64]
	vmovss dword ptr [rsi], xmm0
	vmovss dword ptr [rsi + 4], xmm2
	vmovlps qword ptr [rsi + 8], xmm1
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_GET_WATER_HEIGHT
	vzeroupper
	call call_native_with_result
	mov rbx, rax
	and ebx, 1
.L152cb9:
	mov eax, ebx
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size is_point_excluded, . - is_point_excluded
.endif

// Returns the remaining share of a minute, from 0 to 1.
.ifndef FROM_C_get_remaining_time_fraction
	.section .text.get_remaining_time_fraction,"ax",@progbits
	.globl get_remaining_time_fraction
	.type get_remaining_time_fraction,@function
get_remaining_time_fraction:
	vmovss xmm1, dword ptr [rdi + 16]
	vxorps xmm2, xmm2, xmm2
	vsubss xmm0, xmm1, xmm0
	vdivss xmm0, xmm0, dword ptr [rip + int_240238]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
	ret
	.size get_remaining_time_fraction, . - get_remaining_time_fraction
.endif

// Returns one of four table bytes.
.ifndef FROM_C_pick_job_table_value
	.section .text.pick_job_table_value,"ax",@progbits
	.globl pick_job_table_value
	.type pick_job_table_value,@function
pick_job_table_value:
	mov eax, dword ptr [rip + missions_int_2eca28]
	lea rcx, [rip + missions_data_2469e0]
	and eax, 3
	movsx eax, byte ptr [rax + rcx]
	ret
	.size pick_job_table_value, . - pick_job_table_value
.endif

// Builds three random job offers for the current rank.
.ifndef FROM_C_generate_job_offers
	.section .text.generate_job_offers,"ax",@progbits
	.globl generate_job_offers
	.type generate_job_offers,@function
generate_job_offers:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov dword ptr [rbp - 60], esi
	mov rbx, rdi
	call get_job_rank
	mov r15d, eax
	push 3
	pop rsi
	mov rdi, rbx
	mov edx, eax
	mov qword ptr [rbp - 72], rbx
	call get_data_table_record_1517d9
	mov qword ptr [rbp - 88], rax
	mov eax, dword ptr [rip + data_2eca0c]
	mov cl, byte ptr [rip + chosen_job_offer]
	test eax, eax
	push 1
	pop rdx
	vxorps xmm0, xmm0, xmm0
	vmovss xmm1, dword ptr [rip + int_240234]
	shlx ebx, edx, ecx
	vmovups ymmword ptr [rip + missions_data_2ec9d0], ymm0
	vmovups ymmword ptr [rip + job_offer_table], ymm0
	vmovups ymmword ptr [rip + missions_data_2ec9e4], ymm0
	vcvtsi2ss xmm0, xmm15, r15d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x8d,0xcd,0x0e,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x84,0xce,0x0e,0x00
.endif
	cmove ebx, eax
	mov eax, r15d
	mov qword ptr [rbp - 80], rax
	xor eax, eax
	vmovss dword ptr [rbp - 52], xmm1
.L152f94:
	cmp rax, 3
	je .L153117
	imul rdx, rax, 28
	lea rcx, [rip + job_offer_table]
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 104], rax
	add rdx, rcx
	xor ecx, ecx
	mov qword ptr [rbp - 96], rdx
.L152fbd:
	cmp ecx, 2
	je .L15310f
	xor r15d, r15d
	mov r13d, 0
	mov dword ptr [rbp - 48], ecx
	test ecx, ecx
	je .L152fe4
	mov edi, dword ptr [rbp - 44]
	vzeroupper
	call get_random_below_1049e0
	mov r13d, eax
.L152fe4:
	mov rax, qword ptr [rbp - 72]
	movzx r14d, word ptr [rax + 52]
.L152fed:
	cmp r14d, r15d
	je .L1530fa
	mov rdi, qword ptr [rbp - 72]
	push 4
	pop rsi
	mov edx, r15d
	vzeroupper
	call get_data_table_record_1517d9
	bt ebx, r15d
	jae .L153013
.L15300e:
	inc r15d
	jmp .L152fed
.L153013:
	mov r12, rax
	mov esi, dword ptr [rbp - 60]
	mov ecx, dword ptr [r12 + 4]
	test esi, esi
	mov edx, ecx
	sets al
	xor edx, 1
	cmp ecx, 2
	sete cl
	or edx, esi
	je .L15300e
	and al, cl
	jne .L15300e
	cmp dword ptr [rbp - 48], 0
	mov eax, dword ptr [r12 + 8]
	je .L153048
	sub r13d, eax
	jb .L15304d
	jmp .L15300e
.L153048:
	add dword ptr [rbp - 44], eax
	jmp .L15300e
.L15304d:
	push 1
	pop rax
	shlx r14d, eax, r15d
	mov eax, dword ptr [r12 + 12]
	mov edi, 250
	vcvtsi2ss xmm0, xmm15, rax
	mov rax, qword ptr [rbp - 88]
	vmulss xmm0, xmm0, dword ptr [rax + 8]
	vmovss dword ptr [rbp - 56], xmm0
	call get_random_below_1049e0
	mov eax, eax
	vmovss xmm1, dword ptr [rip + int_240138]
	mov rsi, qword ptr [rbp - 80]
	mov ecx, dword ptr [r12 + 20]
	or ebx, r14d
	vcvtsi2ss xmm0, xmm15, rax
	vdivss xmm0, xmm0, dword ptr [rip + int_23fc90]
	mov eax, dword ptr [r12 + 16]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd1c]
	vmulss xmm0, xmm0, dword ptr [rbp - 56]
	vdivss xmm0, xmm0, dword ptr [rip + int_2400c4]
	vaddss xmm0, xmm0, xmm1
	vcvttss2si edx, xmm0
	vcvtsi2ss xmm0, xmm15, rax
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 52]
	imul edx, edx, 50
	vcvttss2si eax, xmm0
	vmovss xmm0, dword ptr [r12 + 4*rsi + 28]
	vinsertps xmm0, xmm0, dword ptr [r12 + 4*rsi + 48], 16
	mov rsi, qword ptr [rbp - 96]
	mov dword ptr [rsi], r15d
	mov dword ptr [rsi + 4], ecx
	vcvttps2dq xmm0, xmm0
	vmovlps qword ptr [rsi + 8], xmm0
	mov dword ptr [rsi + 16], edx
	mov dword ptr [rsi + 20], eax
	and dword ptr [rsi + 24], 0
.L1530fa:
	mov ecx, dword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 104]
	inc ecx
	cmp dword ptr [rbp - 44], 0
	jne .L152fbd
	jmp .L153117
.L15310f:
	inc rax
	jmp .L152f94
.L153117:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size generate_job_offers, . - generate_job_offers
.endif

// Returns the rank reached with the current score.
.ifndef FROM_C_get_job_rank
	.section .text.get_job_rank,"ax",@progbits
	.globl get_job_rank
	.type get_job_rank,@function
get_job_rank:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13d, dword ptr [rip + job_player_stats]
	movzx r15d, word ptr [rdi + 44]
	mov rbx, rdi
	xor r14d, r14d
	xor r12d, r12d
.L15314c:
	cmp r15d, r12d
	je .L15316c
	mov rdi, rbx
	push 3
	pop rsi
	mov edx, r12d
	call get_data_table_record_1517d9
	cmp r13d, dword ptr [rax + 4]
	cmovae r14d, r12d
	inc r12d
	jmp .L15314c
.L15316c:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_job_rank, . - get_job_rank
.endif

// Moves the job's blip or creates it with a name.
.ifndef FROM_C_update_job_blip
	.section .text.update_job_blip,"ax",@progbits
	.globl update_job_blip
	.type update_job_blip,@function
update_job_blip:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r14, rdi
	mov edi, dword ptr [rdi]
	mov rbx, rcx
	mov r15d, edx
	mov r12, rsi
	test edi, edi
	je .L1531bf
	call does_blip_exist
	test eax, eax
	je .L1531bf
	mov edi, dword ptr [r14]
	mov rsi, r12
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp set_blip_position
.L1531bf:
	mov edi, 2592059583
	mov rsi, r12
	call add_blip_at_position
	mov dword ptr [r14], eax
	and qword ptr [rsp], 0
	mov edx, eax
	mov ecx, r15d
	push 3
	pop rsi
	mov edi, NATIVE_SET_BLIP_SPRITE
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov edi, dword ptr [r14]
	mov rsi, rbx
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp set_blip_name
	.size update_job_blip, . - update_job_blip
.endif

// Removes the job entities of one kind.
.ifndef FROM_C_remove_job_entities_of_kind
	.section .text.remove_job_entities_of_kind,"ax",@progbits
	.globl remove_job_entities_of_kind
	.type remove_job_entities_of_kind,@function
remove_job_entities_of_kind:
	push 1
	pop rax
	shlx edi, eax, edi
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size remove_job_entities_of_kind, . - remove_job_entities_of_kind
.endif

// Removes all job entities whose kind is in a mask.
.ifndef FROM_C_remove_job_entities_by_mask
	.section .text.remove_job_entities_by_mask,"ax",@progbits
	.globl remove_job_entities_by_mask
	.type remove_job_entities_by_mask,@function
remove_job_entities_by_mask:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edi
	push 16
	pop r15
	xor r14d, r14d
.L15347d:
	cmp r14, 32
	je .L1534a4
	mov rax, qword ptr [rip + menu_job_work_area]
	mov eax, dword ptr [rax + r15]
	bt ebx, eax
	jae .L15349b
	mov edi, r14d
	call remove_job_entity
.L15349b:
	inc r14
	add r15, 24
	jmp .L15347d
.L1534a4:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_job_entities_by_mask, . - remove_job_entities_by_mask
.endif

// Deletes one of the job's entities and clears its slot.
.ifndef FROM_C_remove_job_entity
	.section .text.remove_job_entity,"ax",@progbits
	.globl remove_job_entity
	.type remove_job_entity,@function
remove_job_entity:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movsxd rax, edi
	mov rbx, qword ptr [rip + menu_job_work_area]
	imul r14, rax, 24
	add rbx, r14
	mov rdi, rbx
	call get_entity_from_handle
	mov rcx, qword ptr [rip + menu_job_work_area]
	test rax, rax
	je .L1534f2
	cmp byte ptr [rcx + r14 + 16], 0
	je .L1534f2
	mov rdi, rbx
	call delete_spawned_entity
	mov rcx, qword ptr [rip + menu_job_work_area]
.L1534f2:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx], xmm0
	mov byte ptr [rcx + r14 + 16], 0
	pop rbx
	pop r14
	pop rbp
	ret
	.size remove_job_entity, . - remove_job_entity
.endif

// Returns the job's live entity of a kind.
.ifndef FROM_C_find_job_entity_by_kind
	.section .text.find_job_entity_by_kind,"ax",@progbits
	.globl find_job_entity_by_kind
	.type find_job_entity_by_kind,@function
find_job_entity_by_kind:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, edi
	xor ebx, ebx
	xor r15d, r15d
.L153599:
	cmp r15, 768
	je .L1535d1
	mov rdi, qword ptr [rip + menu_job_work_area]
	movsx eax, byte ptr [rdi + r15 + 16]
	cmp r14d, eax
	jne .L1535c1
	add rdi, r15
	call get_entity_from_handle
	test rax, rax
	jne .L1535c7
.L1535c1:
	add r15, 24
	jmp .L153599
.L1535c7:
	add r15, qword ptr [rip + menu_job_work_area]
	mov rbx, r15
.L1535d1:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size find_job_entity_by_kind, . - find_job_entity_by_kind
.endif

// Returns the flat distance from a point to an entity.
.ifndef FROM_C_get_distance_to_entity
	.section .text.get_distance_to_entity,"ax",@progbits
	.globl get_distance_to_entity
	.type get_distance_to_entity,@function
get_distance_to_entity:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, rsi
	lea rsi, [rbp - 20]
	call get_entity_coords
	test eax, eax
	je .L15361a
	vmovss xmm1, dword ptr [rbp - 16]
	vmovss xmm0, dword ptr [rbp - 20]
	vsubss xmm1, xmm1, dword ptr [rbx + 4]
	vsubss xmm0, xmm0, dword ptr [rbx]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	jmp .L153622
.L15361a:
	vmovss xmm0, dword ptr [rip + int_2408bc]
.L153622:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size get_distance_to_entity, . - get_distance_to_entity
.endif

// Orders the job's ped toward a target when it is ready.
.ifndef FROM_C_send_ped_to_point
	.section .text.send_ped_to_point,"ax",@progbits
	.globl send_ped_to_point
	.type send_ped_to_point,@function
send_ped_to_point:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, dword ptr [rsi + 8]
	mov rbx, rsi
	mov r14, rdi
	mov dword ptr [rip + missions_int_2ec940], eax
	mov rax, qword ptr [rsi]
	mov qword ptr [rip + storm_ped_destination], rax
	and dword ptr [rip + data_2ec934], 0
	call is_ped_ready_for_task
	test eax, eax
	je .L15377b
	vmovss xmm0, dword ptr [rip + int_2402c8]
	vmovss xmm1, dword ptr [rip + int_23fe10]
	lea rsi, [rip + storm_job_ped_handle]
	mov rdi, r14
	mov rdx, rbx
	mov ecx, 1065091
	pop rbx
	pop r14
	pop rbp
	jmp task_ped_to_coords
.L15377b:
	pop rbx
	pop r14
	pop rbp
	ret
	.size send_ped_to_point, . - send_ped_to_point
.endif

// Asks a native for a road position and heading near a point.
.ifndef FROM_C_find_road_spawn_point
	.section .text.find_road_spawn_point,"ax",@progbits
	.globl find_road_spawn_point
	.type find_road_spawn_point,@function
find_road_spawn_point:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	vmovsd xmm1, qword ptr [rdi]
	lea rax, [rbp - 144]
	lea rcx, [rbp - 44]
	vmovd ebx, xmm0
	mov qword ptr [rbp - 160], rdx
	mov r15, rdi
	lea rdx, [rbp - 128]
	mov r12b, 1
	lea r13, [rbp - 112]
	lea r14, [rbp - 208]
	mov qword ptr [rbp - 152], rsi
	vmovsd qword ptr [rax], xmm1
	vmovss xmm1, dword ptr [rdi + 8]
	and dword ptr [rcx], 0
	vmovss dword ptr [rax + 8], xmm1
	and dword ptr [rax + 12], 0
	vxorps xmm1, xmm1, xmm1
	vmovaps xmmword ptr [rdx], xmm1
.L1537e7:
	vpxor xmm0, xmm0, xmm0
	vmovsd xmm2, qword ptr [rbp - 144]
	lea rax, [rbp - 64]
	and qword ptr [rbp - 168], 0
	mov edi, NATIVE_GET_CLOSEST_VEHICLE_NODE_WITH_HEADING
	mov rsi, r13
	vmovdqu ymmword ptr [rbp - 208], ymm0
	vmovss xmm0, dword ptr [rbp - 136]
	vmovaps xmmword ptr [rax], xmm1
	lea rax, [rbp - 128]
	vmovsd qword ptr [rbp - 112], xmm2
	vmovss dword ptr [rbp - 104], xmm0
	and dword ptr [rbp - 100], 0
	mov qword ptr [rbp - 96], rax
	lea rax, [rbp - 44]
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 80], 1
	mov qword ptr [rbp - 72], 1077936128
	push 7
	pop rdx
	mov rcx, r14
	vzeroupper
	call call_native_with_result
	mov rax, qword ptr [rbp - 208]
	test rax, rax
	jne .L1538d7
	vmovd xmm0, dword ptr [r15 + 8]
	vmovsd xmm1, qword ptr [r15]
	lea rcx, [rbp - 144]
	vmovsd qword ptr [rbp - 112], xmm1
	vmovd dword ptr [rbp - 104], xmm0
	and dword ptr [rbp - 100], 0
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbp - 96], rbx
	mov qword ptr [rbp - 88], 1
	vmovdqa xmmword ptr [rbp - 80], xmm0
	mov qword ptr [rbp - 64], rcx
	lea rcx, [rbp - 168]
	mov qword ptr [rbp - 56], rcx
	test r12b, 1
	je .L153903
	mov edi, NATIVE_GET_RANDOM_VEHICLE_NODE
	mov rsi, r13
	push 8
	pop rdx
	mov rcx, r14
	call call_native_with_result
	xor r12d, r12d
	cmp qword ptr [rbp - 208], 0
	vxorps xmm1, xmm1, xmm1
	jne .L1537e7
	jmp .L15390d
.L1538d7:
	mov ecx, dword ptr [rbp - 120]
	mov rdx, qword ptr [rbp - 152]
	mov dword ptr [rdx + 8], ecx
	mov rcx, qword ptr [rbp - 128]
	mov qword ptr [rdx], rcx
	mov rcx, qword ptr [rbp - 160]
	vmovss xmm0, dword ptr [rbp - 44]
	vmulss xmm0, xmm0, dword ptr [rip + int_240a40]
	vmovss dword ptr [rcx], xmm0
.L153903:
	xor r12d, r12d
	test rax, rax
	setne r12b
.L15390d:
	mov eax, r12d
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_road_spawn_point, . - find_road_spawn_point
.endif

// Gives a movement task to a position through natives.
.ifndef FROM_C_task_ped_to_coords
	.section .text.task_ped_to_coords,"ax",@progbits
	.globl task_ped_to_coords
	.type task_ped_to_coords,@function
task_ped_to_coords:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 136
	vmovups xmm2, xmmword ptr [rdi]
	vmovups xmm3, xmmword ptr [rsi]
	mov rbx, rdi
	vmovaps xmmword ptr [rbp - 96], xmm3
	vmovaps xmmword ptr [rbp - 112], xmm2
	push 32
	pop rax
.L1539db:
	and qword ptr [rbp + rax - 112], 0
	add rax, 8
	cmp rax, 104
	jne .L1539db
	vmovss xmm2, dword ptr [rdx + 8]
	vmovsd xmm3, qword ptr [rdx]
	lea rsi, [rbp - 112]
	vmovd eax, xmm0
	vmovsd qword ptr [rsi + 32], xmm3
	vmovss dword ptr [rsi + 40], xmm2
	and dword ptr [rsi + 44], 0
	mov qword ptr [rsi + 48], rax
	mov eax, ecx
	mov qword ptr [rsi + 56], rax
	vmovd eax, xmm1
	mov qword ptr [rsi + 64], 1
	mov qword ptr [rsi + 80], rax
	mov qword ptr [rsi + 72], rax
	push 13
	pop rdx
	lea rcx, [rbp - 144]
	mov edi, NATIVE_TASK_VEHICLE_DRIVE_TO_DESTINATION
	call call_native_with_result
	push 3
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_PED_KEEP_TASK
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	add rsp, 136
	pop rbx
	pop rbp
	ret
	.size task_ped_to_coords, . - task_ped_to_coords
.endif

// Unsure: returns the first of up to 16 entries a native accepts.
.ifndef FROM_C_find_first_free_index
	.section .text.find_first_free_index,"ax",@progbits
	.globl find_first_free_index
	.type find_first_free_index,@function
find_first_free_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rdx, qword ptr [rdi]
	mov rcx, qword ptr [rdi + 8]
	mov rbx, rdi
	mov rax, rdx
	or rax, rcx
	jne .L153a84
	xor r13d, r13d
	jmp .L153a9f
.L153a84:
	and qword ptr [rsp], 0
	push 2
	pop rsi
	mov edi, NATIVE_GET_VEHICLE_MAX_NUMBER_OF_PASSENGERS
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	movsxd r13, eax
.L153a9f:
	xor r15d, r15d
	push -2
	pop r14
	push 3
	pop r12
.L153aaa:
	cmp r15, r13
	jge .L153ae0
	cmp r15, 15
	ja .L153ae0
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	mov edi, NATIVE_IS_VEHICLE_SEAT_FREE
	mov esi, r12d
	mov r8, r15
	xor r9d, r9d
	call call_native_with_arguments
	test al, 1
	jne .L153add
	inc r15
	jmp .L153aaa
.L153add:
	mov r14d, r15d
.L153ae0:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_first_free_index, . - find_first_free_index
.endif

// Fills a job message template with numbers.
.ifndef FROM_C_expand_message_template
	.section .text.expand_message_template,"ax",@progbits
	.globl expand_message_template
	.type expand_message_template,@function
expand_message_template:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movsxd rax, dword ptr [rdx]
	lea rcx, [rip + missions_data_2791b4]
	mov r12, rdi
	mov rbx, rdx
	mov r14, rsi
	movsxd rdi, dword ptr [rcx + 4*rax]
	add rdi, rcx
	call translate_text
	mov r15, rax
	lea r13, [r14 - 1]
.L153bdc:
	movzx eax, byte ptr [r15]
	test eax, eax
	je .L153c33
	cmp r12, r13
	jae .L153c33
	cmp eax, 38
	je .L153c0c
	cmp eax, 37
	jne .L153c21
	cmp dword ptr [rbx], 2
	mov edx, dword ptr [rbx + 8]
	jne .L153c0f
	vcvtsi2ss xmm0, xmm15, edx
	mov rdi, r12
	mov rsi, r14
	call format_short_number
	jmp .L153c1c
.L153c0c:
	mov edx, dword ptr [rbx + 12]
.L153c0f:
	mov rdi, r12
	mov rsi, r14
	xor ecx, ecx
	call format_number
.L153c1c:
	mov r12, rax
	jmp .L153c2e
.L153c21:
	mov byte ptr [r12], al
	mov byte ptr [r12 + 1], 0
	inc r12
.L153c2e:
	inc r15
	jmp .L153bdc
.L153c33:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size expand_message_template, . - expand_message_template
.endif

// Builds a random viewer comment or tip line for the stream.
.ifndef FROM_C_generate_chat_line
	.section .text.generate_chat_line,"ax",@progbits
	.globl generate_chat_line
	.type generate_chat_line,@function
generate_chat_line:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rax, qword ptr [rsi]
	mov dword ptr [rbp - 92], r8d
	mov dword ptr [rbp - 76], ecx
	mov qword ptr [rbp - 72], rdi
	mov qword ptr [rbp - 104], rsi
	test rax, rax
	je .L153d72
	mov eax, dword ptr [rax + 8]
	and eax, 1
	jmp .L153d74
.L153d72:
	xor eax, eax
.L153d74:
	mov dword ptr [rbp - 80], eax
	imul eax, eax, 11
	lea r15, [rip + data_265828]
	lea r14d, [rdx + rax + 20]
	push 9
	pop r13
	push 40
	pop rbx
.L153d8d:
	dec r13d
	je .L153dcc
	mov rdi, qword ptr [rbp - 72]
	mov esi, r14d
	call pick_random_phrase
	mov r12d, dword ptr [rip + chat_line_write_index]
	mov rdi, rax
	mov r15, rax
	call hash_text_nonzero
	lea rdi, [rip + missions_data_2ec7a8]
	mov esi, r12d
	mov edx, ebx
	mov ecx, ebx
	mov r8d, eax
	call was_used_recently
	test eax, eax
	jne .L153d8d
	jmp .L153dd3
.L153dcc:
	mov r12d, dword ptr [rip + chat_line_write_index]
.L153dd3:
	mov rdi, r15
	call hash_text_nonzero
	mov ecx, eax
	lea eax, [r12 + 1]
	lea rsi, [rip + storm_event_timer]
	xor edx, edx
	mov dword ptr [rip + chat_line_write_index], eax
	mov eax, r12d
	div ebx
	mov dword ptr [rsi + 4*rdx + 1564], ecx
	mov eax, dword ptr [rip + missions_int_2ec1bc]
	cmp eax, 6
	jne .L153e28
	lea rdi, [rip + missions_data_2ec1c4]
	lea rcx, [rip + missions_int_2ec1bc]
	mov esi, 136
	xor edx, edx
	call remove_array_element
	mov eax, dword ptr [rip + missions_int_2ec1bc]
.L153e28:
	lea ecx, [rax + 1]
	cdqe
	mov edx, dword ptr [rbp - 76]
	vxorps xmm0, xmm0, xmm0
	mov r13, qword ptr [rbp - 72]
	mov r12d, dword ptr [rbp - 80]
	xor r14d, r14d
	imul rax, rax, 136
	mov dword ptr [rip + missions_int_2ec1bc], ecx
	lea rcx, [rip + storm_event_timer]
	inc dword ptr [rip + missions_int_2ec8a4]
	lea rax, [rax + rcx + 56]
	vmovups ymmword ptr [rax + 96], ymm0
	vmovups ymmword ptr [rax + 64], ymm0
	vmovups ymmword ptr [rax + 32], ymm0
	vmovups ymmword ptr [rax], ymm0
	and dword ptr [rax + 128], 0
	mov dword ptr [rax + 132], edx
	inc dword ptr [rip + storm_job_event_count]
	lea rdx, [rip + missions_data_2ec668]
	mov qword ptr [rbp - 64], rax
.L153e8f:
	cmp r14, 9
	ja .L153ebb
	cmp byte ptr [rip + missions_byte_2ec788], 0
	jne .L153ebb
	lea rbx, [rdx + 32]
	mov rdi, r13
	mov esi, r12d
	mov rcx, rbx
	vzeroupper
	call compose_chat_message
	inc r14
	mov rdx, rbx
	jmp .L153e8f
.L153ebb:
	mov rax, qword ptr [rbp - 64]
	lea rcx, [rax + 32]
	add rax, 128
	mov qword ptr [rbp - 88], rcx
	mov qword ptr [rbp - 56], rax
	push 9
	pop rax
	push 20
	pop r13
.L153ed8:
	dec eax
	je .L153f78
	mov dword ptr [rbp - 44], eax
	push 100
	pop rdi
	vzeroupper
	call get_random_below_1049e0
	cmp eax, 32
	ja .L153f26
	push 10
	pop rdi
	call get_random_below_1049e0
	mov rbx, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 88]
	mov eax, eax
	lea rcx, [rip + storm_event_timer]
	shl rax, 5
	lea rdx, [rax + rcx + 1244]
	mov rdi, rbx
	call append_string_capped
	push 5
	pop r12
	jmp .L153f40
.L153f26:
	mov rbx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 88]
	mov esi, r12d
	mov rdx, rbx
	call compose_chat_message
	mov r12d, r13d
.L153f40:
	mov r14d, dword ptr [rip + chat_line_second_write_index]
	mov rdi, rbx
	call hash_text_nonzero
	lea rdi, [rip + missions_data_2ec848]
	mov esi, r14d
	mov edx, r13d
	mov ecx, r12d
	mov r8d, eax
	call was_used_recently
	mov r12d, dword ptr [rbp - 80]
	test eax, eax
	mov eax, dword ptr [rbp - 44]
	jne .L153ed8
	jmp .L153f7f
.L153f78:
	mov r14d, dword ptr [rip + chat_line_second_write_index]
.L153f7f:
	mov rdi, qword ptr [rbp - 64]
	vzeroupper
	call hash_text_nonzero
	mov ecx, eax
	lea eax, [r14 + 1]
	mov dword ptr [rip + chat_line_second_write_index], eax
	push 20
	pop rsi
	mov eax, r14d
	xor edx, edx
	div esi
	cmp dword ptr [rbp - 76], 1
	lea rax, [rip + storm_event_timer]
	mov dword ptr [rax + 4*rdx + 1724], ecx
	jne .L15400b
	mov rbx, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 88]
	lea rdx, [rip + aTipped]
	mov rsi, rbx
	call append_string_capped
	push 1
	pop rcx
	mov edx, dword ptr [rbp - 92]
	mov rdi, rax
	mov rsi, rbx
	call format_number
	cmp byte ptr [r15], 0
	lea rcx, [rip + data_265828]
	lea rdx, [rip + data_265710]
	mov rdi, rax
	mov rsi, rbx
	cmove rdx, rcx
	call append_string_capped
	mov r14, qword ptr [rbp - 104]
	mov r12, qword ptr [rbp - 72]
	mov r13, rax
	jmp .L154017
.L15400b:
	mov r14, qword ptr [rbp - 104]
	mov r12, qword ptr [rbp - 72]
	mov r13, qword ptr [rbp - 88]
.L154017:
	mov rax, qword ptr [r14]
	mov rbx, qword ptr [rbp - 64]
	test rax, rax
	je .L15402f
	mov eax, dword ptr [rax + 8]
	and eax, 1
	lea eax, [rax + 4*rax + 42]
	jmp .L154032
.L15402f:
	push 42
	pop rax
.L154032:
	add rbx, 127
	mov dword ptr [rbp - 44], eax
.L154039:
	mov al, byte ptr [r15]
	test al, al
	je .L15412d
	cmp r13, rbx
	jae .L15412d
	lea rcx, [r15 + 1]
	cmp al, 123
	jne .L15406f
	movzx eax, byte ptr [rcx]
	mov cl, 123
.L15405a:
	test cl, cl
	je .L15407b
	movzx edx, cl
	cmp edx, 125
	je .L15407b
	mov cl, byte ptr [r15 + 1]
	inc r15
	jmp .L15405a
.L15406f:
	mov byte ptr [r13], al
	inc r13
	mov r15, rcx
	jmp .L154039
.L15407b:
	xor edx, edx
	cmp cl, 125
	mov byte ptr [r13], 0
	sete dl
	add r15, rdx
	cmp eax, 122
	je .L1540e1
	cmp eax, 112
	je .L1540b8
	cmp eax, 118
	je .L1540c5
	cmp eax, 100
	jne .L1540fc
	vmovss xmm0, dword ptr [r14 + 20]
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r13
	xor edx, edx
	call format_distance
	mov r13, rax
	jmp .L154039
.L1540b8:
	mov esi, dword ptr [rbp - 44]
	mov rdi, r12
	call pick_random_phrase
	jmp .L1540f0
.L1540c5:
	vmovss xmm0, dword ptr [rip + storm_event_timer]
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r13
	call format_short_number
	mov r13, rax
	jmp .L154039
.L1540e1:
	mov edx, dword ptr [r14 + 8]
	mov rdi, r12
	push 19
	pop rsi
	call get_data_string
.L1540f0:
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r13
	mov rdx, rax
	jmp .L154120
.L1540fc:
	push 10
	pop rdi
	call get_random_below_1049e0
	mov rsi, qword ptr [rbp - 56]
	mov eax, eax
	lea rcx, [rip + storm_event_timer]
	mov rdi, r13
	shl rax, 5
	lea rdx, [rax + rcx + 1244]
.L154120:
	call append_string_capped
	mov r13, rax
	jmp .L154039
.L15412d:
	mov byte ptr [r13], 0
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size generate_chat_line, . - generate_chat_line
.endif

// Returns a random string from a text group.
.ifndef FROM_C_pick_random_phrase
	.section .text.pick_random_phrase,"ax",@progbits
	.globl pick_random_phrase
	.type pick_random_phrase,@function
pick_random_phrase:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, esi
	mov r14, rdi
	mov ebx, esi
	movzx edi, word ptr [rdi + 8*rax + 20]
	call get_random_below_1049e0
	mov rdi, r14
	mov esi, ebx
	mov edx, eax
	pop rbx
	pop r14
	pop rbp
	.byte 0xe9,0x4c,0x00,0x00,0x00
	.size pick_random_phrase, . - pick_random_phrase
.endif

// Joins random phrases into one comment.
.ifndef FROM_C_compose_chat_message
	.section .text.compose_chat_message,"ax",@progbits
	.globl compose_chat_message
	.type compose_chat_message,@function
compose_chat_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rcx
	mov r12, rdx
	mov r14, rdi
	lea r15d, [rsi + 4*rsi]
	push 100
	pop rdi
	call get_random_below_1049e0
	cmp eax, 40
	jae .L154209
	push 43
	jmp .L154252
.L154209:
	lea esi, [r15 + 44]
	mov rdi, r14
	call pick_random_phrase
	mov rdi, r12
	mov rsi, rbx
	mov rdx, rax
	call append_string_capped
	lea esi, [r15 + 45]
	mov rdi, r14
	mov r12, rax
	call pick_random_phrase
	mov rdi, r12
	mov rsi, rbx
	mov rdx, rax
	call append_string_capped
	mov r12, rax
	push 100
	pop rdi
	call get_random_below_1049e0
	cmp eax, 44
	ja .L154277
	push 46
.L154252:
	pop rax
	add r15d, eax
	mov rdi, r14
	mov esi, r15d
	call pick_random_phrase
	mov rdi, r12
	mov rsi, rbx
	mov rdx, rax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp append_string_capped
.L154277:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size compose_chat_message, . - compose_chat_message
.endif

// Queues an entity spawn for a free job slot and requests its model.
.ifndef FROM_C_request_job_model_spawn
	.section .text.request_job_model_spawn,"ax",@progbits
	.globl request_job_model_spawn
	.type request_job_model_spawn,@function
request_job_model_spawn:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rax, qword ptr [rip + job_spawn_shared_state]
	xor r12d, r12d
	cmp dword ptr [rax], 0
	jne .L15440d
	mov rbx, rdi
	mov r14d, esi
	mov edi, esi
	mov rsi, rcx
	mov r15, rdx
	vmovss dword ptr [rbp - 36], xmm0
	call delete_job_slot_entity
	test eax, eax
	je .L15440d
	vmovss xmm0, dword ptr [r15]
	mov rax, qword ptr [rip + job_spawn_shared_state]
	vmovss xmm1, dword ptr [rbp - 36]
	movabs rcx, 8242143579227255310
	xor edx, edx
	vmovss dword ptr [rax + 24], xmm0
	vmovss xmm0, dword ptr [r15 + 4]
	vmovss dword ptr [rax + 28], xmm0
	vmovss xmm0, dword ptr [r15 + 8]
	vmovss dword ptr [rax + 32], xmm0
	vmovss dword ptr [rax + 36], xmm1
	mov qword ptr [rax + 16], rbx
	mov dword ptr [rax + 4], r14d
	and qword ptr [rax + 8], 0
	mov dword ptr [rax], 1
	mov eax, dword ptr [rip + job_slot_model_bits]
	btr eax, r14d
	cmp rbx, rcx
	sete dl
	and qword ptr [rsp], 0
	shlx ecx, edx, r14d
	or ecx, eax
	mov dword ptr [rip + job_slot_model_bits], ecx
	push 2
	pop rsi
	mov edi, NATIVE_REQUEST_MODEL
	mov rdx, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	push 1
	pop r12
.L15440d:
	mov eax, r12d
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size request_job_model_spawn, . - request_job_model_spawn
.endif

// Deletes a job slot's entity and notes whether it is gone.
.ifndef FROM_C_delete_job_slot_entity
	.section .text.delete_job_slot_entity,"ax",@progbits
	.globl delete_job_slot_entity
	.type delete_job_slot_entity,@function
delete_job_slot_entity:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movsxd rbx, edi
	lea rdi, [rip + job_slot_entity_handles]
	mov rax, rbx
	shl rax, 4
	add rdi, rax
	call delete_entity_by_handle_15446a
	mov ecx, eax
	push 1
	pop rax
	shlx edx, eax, ebx
	test ecx, ecx
	je .L154455
	andn edx, edx, dword ptr [rip + int_2ecc5c]
	jmp .L15445d
.L154455:
	or edx, dword ptr [rip + int_2ecc5c]
	xor eax, eax
.L15445d:
	mov dword ptr [rip + int_2ecc5c], edx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size delete_job_slot_entity, . - delete_job_slot_entity
.endif

// Multiplies a table factor by a per-offer value.
.ifndef FROM_C_scale_job_reward
	.section .text.scale_job_reward,"ax",@progbits
	.globl scale_job_reward
	.type scale_job_reward,@function
scale_job_reward:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rsi
	xor esi, esi
	mov ebx, edx
	call get_data_table_record_1517d9
	vmovss xmm0, dword ptr [rax + 12]
	movsxd rax, ebx
	vmulss xmm0, xmm0, dword ptr [r14 + 4*rax + 48]
	pop rbx
	pop r14
	pop rbp
	ret
	.size scale_job_reward, . - scale_job_reward
.endif

// Returns a job value from the data table or an override.
.ifndef FROM_C_get_job_setting_value
	.section .text.get_job_setting_value,"ax",@progbits
	.globl get_job_setting_value
	.type get_job_setting_value,@function
get_job_setting_value:
	test edi, edi
	je .L154562
	mov edx, edi
	cmp edi, 5
	jne .L15456d
	mov eax, dword ptr [rip + has_job_changed_weather]
	test eax, eax
	jne .L15456c
	mov eax, dword ptr [rip + int_2ec158]
	ret
.L154562:
	mov rax, qword ptr [rip + storm_job_settings]
	mov eax, dword ptr [rax + 88]
.L15456c:
	ret
.L15456d:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rip + storm_job_table]
	xor esi, esi
	call get_data_table_record_1517d9
	mov eax, dword ptr [rax + 4]
	pop rbp
	ret
	.size get_job_setting_value, . - get_job_setting_value
.endif

// Handles a known vault door and forces its lock flags and state.
.ifndef FROM_C_open_vault_door
	.section .text.open_vault_door,"ax",@progbits
	.globl open_vault_door
	.type open_vault_door,@function
open_vault_door:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, qword ptr [rdi + 32]
	mov rbx, rsi
	xor r15d, r15d
	lea r12, [rip + missions_data_279a00]
.L15d8a3:
	cmp r15, 64
	je .L15d8f1
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L15d8f1
	mov rax, qword ptr [r14 + 96]
	cmp rax, qword ptr [r15 + r12]
	lea r15, [r15 + 8]
	jne .L15d8a3
	mov edi, NATIVE_GET_DOOR_OPEN_RATIO
	mov rsi, rbx
	call get_native_abs_float
	vucomiss xmm0, dword ptr [rip + int_240138]
	ja .L15d8f1
	mov edi, NATIVE_GET_DOOR_TARGET_OPEN_RATIO
	mov rsi, rbx
	call get_native_abs_float
	vucomiss xmm0, dword ptr [rip + int_240138]
	jbe .L15d900
.L15d8f1:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L15d900:
	mov rax, qword ptr [rip + vault_door_records]
	xor r12d, r12d
	mov ecx, dword ptr [rax + 576]
	add rax, 384
	mov rdx, rax
.L15d919:
	cmp rcx, r12
	je .L15d92c
	cmp qword ptr [rdx], rbx
	je .L15d92f
	inc r12
	add rdx, 24
	jmp .L15d919
.L15d92c:
	mov r12d, ecx
.L15d92f:
	cmp r12d, 8
	jne .L15d9a3
	mov rdx, qword ptr [rax]
	and qword ptr [rsp], 0
	xor r14d, r14d
	push 3
	pop rsi
	push 1
	pop rcx
	push 2
	pop r8
	mov edi, NATIVE_CLOSE_DOOR
	xor r9d, r9d
	call call_native_with_arguments
	xor edi, edi
	call reapply_vault_door_state
	mov rax, qword ptr [rip + vault_door_records]
	lea rcx, [rax + 384]
.L15d96c:
	cmp r14, 168
	je .L15d992
	mov rdx, qword ptr [rcx + r14 + 40]
	mov qword ptr [rcx + r14 + 16], rdx
	vmovups xmm0, xmmword ptr [rcx + r14 + 24]
	vmovups xmmword ptr [rcx + r14], xmm0
	add r14, 24
	jmp .L15d96c
.L15d992:
	mov r12d, dword ptr [rax + 576]
	dec r12d
	mov dword ptr [rax + 576], r12d
.L15d9a3:
	mov rdi, rbx
	call find_door_level_value
	mov r15d, eax
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov eax, GAME_CODE_23BD310
	mov rdi, rbx
	call rax
	test rax, rax
	je .L15d9e7
	mov r14, rax
	mov eax, dword ptr [rax + 144]
	or eax, dword ptr [r14 + 136]
	or eax, dword ptr [r14 + 160]
	test eax, 18874369
	je .L15da01
.L15d9e7:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
.L15da01:
	mov rax, qword ptr [rip + vault_door_records]
	cmp r12d, dword ptr [rax + 576]
	jne .L15da43
	mov r13d, r12d
	imul rdx, r13, 24
	mov qword ptr [rax + rdx + 384], rbx
	and dword ptr [rax + rdx + 400], 0
	and qword ptr [rax + rdx + 392], 0
	lea rcx, [rax + rdx]
	test r15d, r15d
	je .L15da48
	shr r15d
	and r15d, 4
	jmp .L15da51
.L15da43:
	mov r13d, r12d
	jmp .L15da84
.L15da48:
	movzx r15d, byte ptr [r14 + 34]
	and r15d, 2
.L15da51:
	inc r12d
	mov dword ptr [rcx + 404], r15d
	mov esi, ebx
	lea rdi, [rip + aVaultDoorXFlag]
	mov dword ptr [rax + 576], r12d
	xor eax, eax
	mov edx, dword ptr [r14 + 52]
	mov ecx, dword ptr [r14 + 128]
	call write_log_line
	mov rax, qword ptr [rip + vault_door_records]
.L15da84:
	imul r15, r13, 24
	mov edx, dword ptr [r14 + 128]
	mov ecx, dword ptr [r14 + 132]
	mov r8d, 18874368
	or r8d, dword ptr [r14 + 52]
	mov edi, dword ptr [rax + r15 + 392]
	andn esi, ecx, edx
	and esi, edi
	andn esi, esi, r8d
	and esi, 18874369
	test esi, edi
	je .L15dace
	lea r8, [rax + r15 + 384]
	mov dword ptr [r8 + 20], 1
.L15dace:
	or edi, esi
	and edx, esi
	and ecx, esi
	mov dword ptr [rax + r15 + 392], edi
	andn edi, esi, dword ptr [rax + r15 + 396]
	or edx, edi
	mov edi, GAME_EAB6F10
	mov dword ptr [rax + r15 + 396], edx
	andn edx, esi, dword ptr [rax + r15 + 400]
	or ecx, edx
	mov dword ptr [rax + r15 + 400], ecx
	mov eax, GAME_CODE_401000
	call rax
	mov rax, qword ptr [rip + vault_door_records]
	mov r8d, dword ptr [rax + r15 + 392]
	and qword ptr [rsp], 0
	push 5
	pop rsi
	push 1
	pop r14
	mov edi, NATIVE_REQUEST_SET_DOOR_FLAGS
	mov rdx, rbx
	mov rcx, r14
	xor r9d, r9d
	call call_native_with_arguments
	and qword ptr [rsp], 0
	push 4
	pop rsi
	push 2
	pop r9
	mov edi, NATIVE_SET_DOOR_OPEN_RATIO
	mov ecx, 1065353216
	mov rdx, rbx
	mov r8, r14
	call call_native_with_arguments
	jmp .L15d8f1
	.size open_vault_door, . - open_vault_door
.endif

// Restores a recorded door's flags if the game has not kept them.
.ifndef FROM_C_reapply_vault_door_state
	.section .text.reapply_vault_door_state,"ax",@progbits
	.globl reapply_vault_door_state
	.type reapply_vault_door_state,@function
reapply_vault_door_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ecx, edi
	mov rax, qword ptr [rip + vault_door_records]
	mov edi, GAME_EAB6F10
	imul r12, rcx, 24
	mov rbx, qword ptr [rax + r12 + 384]
	mov r13d, dword ptr [rax + r12 + 392]
	mov eax, GAME_CODE_401050
	call rax
	mov eax, GAME_CODE_23BD310
	mov rdi, rbx
	call rax
	test rax, rax
	je .L15dc58
	mov ecx, dword ptr [rax + 132]
	andn r14d, ecx, dword ptr [rax + 128]
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	and r14d, r13d
	call rax
	mov rax, qword ptr [rip + vault_door_records]
	mov r15d, dword ptr [rax + r12 + 396]
	mov ecx, dword ptr [rax + r12 + 400]
	and r15d, r14d
	cmp dword ptr [rax + r12 + 404], 0
	push 1
	pop r8
	jne .L15dc3c
	cmp r14d, r13d
	jne .L15dc3c
	mov rdi, rbx
	mov r12d, ecx
	call find_door_level_value
	xor r8d, r8d
	test eax, eax
	mov ecx, r12d
	setne r8b
.L15dc3c:
	mov rdi, rbx
	mov esi, r14d
	mov edx, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp inside_10515b
.L15dc58:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
	.size reapply_vault_door_state, . - reapply_vault_door_state
.endif

// Looks an object up in three lists and returns twice its byte plus one.
.ifndef FROM_C_find_door_level_value
	.section .text.find_door_level_value,"ax",@progbits
	.globl find_door_level_value
	.type find_door_level_value,@function
find_door_level_value:
	mov rax, qword ptr [rip + door_table_base]
	mov qword ptr [rsp - 104], rax
	lea rcx, [rax + 8]
	add rax, 1032
	mov qword ptr [rsp - 88], rcx
	mov qword ptr [rsp - 80], rax
	lea rax, [rip + data_2ca958]
	xor ecx, ecx
	mov qword ptr [rsp - 72], rax
	lea rax, [rip + door_state_keys]
	mov qword ptr [rsp - 56], rax
	lea rax, [rip + door_state_values]
	mov qword ptr [rsp - 48], rax
	lea rax, [rip + ped_door_keys]
	mov qword ptr [rsp - 40], rax
	mov rax, qword ptr [rip + ped_door_value]
	mov qword ptr [rsp - 24], rax
	lea rax, [rip + ped_door_values]
	mov qword ptr [rsp - 16], rax
	xor eax, eax
.L15dcde:
	cmp rcx, 3
	je .L15dd23
	mov rdx, rcx
	xor r8d, r8d
	shl rdx, 5
	lea rdx, [rsp + rdx - 104]
	mov rsi, qword ptr [rdx]
	mov esi, dword ptr [rsi]
.L15dcf8:
	cmp rsi, r8
	je .L15dd10
	mov r10, qword ptr [rdx + 16]
	lea r9, [r8 + 1]
	cmp qword ptr [r10 + 8*r8], rdi
	mov r8, r9
	jne .L15dcf8
	jmp .L15dd15
.L15dd10:
	inc rcx
	jmp .L15dcde
.L15dd15:
	mov rax, qword ptr [rdx + 24]
	movzx eax, byte ptr [rax + r9 - 1]
	lea eax, [rax + rax + 1]
.L15dd23:
	ret
	.size find_door_level_value, . - find_door_level_value
.endif

// Returns row counts of the mission pages.
.ifndef FROM_C_count_mission_page_rows
	.section .text.count_mission_page_rows,"ax",@progbits
	.globl count_mission_page_rows
	.type count_mission_page_rows,@function
count_mission_page_rows:
	cmp edi, 215
	je .L1b4dfd
	cmp edi, 217
	je .L1b4df9
	xor eax, eax
	cmp edi, 216
	jne .L1b4dfc
	push 18
	pop rcx
	mov edx, dword ptr [rip + selected_mission_category]
	lea rsi, [rip + data_278410]
.L1b4dda:
	cmp rcx, 2682
	je .L1b4dfc
	movzx edi, byte ptr [rcx + rsi]
	xor r8d, r8d
	cmp edx, edi
	sete r8b
	add rcx, 24
	add eax, r8d
	jmp .L1b4dda
.L1b4df9:
	push 8
	pop rax
.L1b4dfc:
	ret
.L1b4dfd:
	push 10
	pop rax
	ret
	.size count_mission_page_rows, . - count_mission_page_rows
.endif

// Checks the menu path for page 176.
.ifndef FROM_C_is_contracts_page_context
	.section .text.is_contracts_page_context,"ax",@progbits
	.globl is_contracts_page_context
	.type is_contracts_page_context,@function
is_contracts_page_context:
	xor eax, eax
	cmp dword ptr [rip + is_menu_open], 0
	je .L1b5585
	mov ecx, dword ptr [rip + menu_page_number]
	cmp ecx, 176
	mov ecx, dword ptr [rip + menu_tab_depth]
	sete dl
	test ecx, ecx
	setg sil
	and sil, dl
	cmp sil, 1
	jne .L1b5585
	mov ecx, ecx
	lea rdx, [rip + held_key_codes]
	xor eax, eax
	cmp dword ptr [rdx + 4*rcx - 4], 176
	sete al
.L1b5585:
	ret
	.size is_contracts_page_context, . - is_contracts_page_context
.endif

// Fills a row of the collectibles and map completion pages.
.ifndef FROM_C_build_collectibles_row
	.section .text.build_collectibles_row,"ax",@progbits
	.globl build_collectibles_row
	.type build_collectibles_row,@function
build_collectibles_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r15, qword ptr [rip + collectibles_data]
	mov r14, rcx
	mov rbx, rdx
	mov r12d, esi
	cmp edi, 168
	je .L1b6174
	xor eax, eax
	cmp edi, 140
	jne .L1b65af
	sub r12d, 8
	jb .L1b65af
	test r15, r15
	je .L1b61ad
	mov eax, r12d
	mov rdx, qword ptr [rip + collectibles_item_table]
	xor esi, esi
	imul rax, rax, 20
	lea r13, [r15 + rax + 28]
	movzx eax, word ptr [r13 + 16]
	movzx ecx, word ptr [r13 + 18]
	add rcx, rax
.L1b6163:
	cmp rax, rcx
	jae .L1b61cb
	cmp dword ptr [rdx + 4*rax], 1
	sbb esi, -1
	inc rax
	jmp .L1b6163
.L1b6174:
	test r15, r15
	je .L1b61ad
	mov eax, dword ptr [rip + collectibles_category_index]
	cmp eax, 99
	jne .L1b620c
	xor r13d, r13d
	test r12d, r12d
	je .L1b62f9
	mov rdi, r15
	call get_asset_third_section
	mov ecx, r12d
	imul rcx, rcx, 28
	lea rsi, [rax + rcx - 28]
	jmp .L1b62fb
.L1b61ad:
	cmp dword ptr [rip + int_2f43e8], 0
	je .L1b62d3
	lea rdi, [rip + aDataFileDiffer]
	call translate_text
	jmp .L1b62df
.L1b61cb:
	mov rdi, r14
	call append_number
	lea rsi, [rip + text_2655f9]
	mov rdi, rax
	call append_string
	movzx esi, word ptr [r13 + 18]
	mov rdi, rax
	call append_number
	mov esi, dword ptr [r13]
	mov rdi, r15
	call get_asset_data_entry
	mov edx, dword ptr [r13 + 8]
	mov sil, -88
	mov cl, 1
	xor r13d, r13d
	jmp .L1b6548
.L1b620c:
	movsxd rax, dword ptr [rip + collectibles_category_index]
	test r12d, r12d
	je .L1b63c1
	imul rax, rax, 20
	lea rcx, [r14 + 152]
	mov qword ptr [rbp - 48], r14
	mov rdi, r15
	mov qword ptr [rbp - 72], rcx
	lea rcx, [r15 + rax + 28]
	movzx eax, word ptr [r15 + 12]
	movzx r14d, word ptr [rcx + 16]
	mov qword ptr [rbp - 64], rcx
	imul rax, rax, 20
	add r14d, r12d
	shl r14, 5
	lea r13, [r15 + rax + 28]
	mov esi, dword ptr [r14 + r13 - 32]
	lea rax, [r13 + r14]
	mov qword ptr [rbp - 56], rax
	call get_asset_data_entry
	mov rdi, rax
	call translate_text
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 72]
	mov rdx, rax
	call copy_utf8_string
	lea rsi, [rip + data_265710]
	mov rdi, rax
	call append_string
	cmp word ptr [r14 + r13 - 2], 0
	mov r15, qword ptr [rip + collectibles_item_table]
	je .L1b654c
	mov r14, qword ptr [rbp - 64]
	mov rdi, rax
	movzx ecx, word ptr [r14 + 16]
	add ecx, r12d
	mov esi, dword ptr [r15 + 4*rcx + 508]
	call append_number
	lea rsi, [rip + text_2655f9]
	mov rdi, rax
	call append_string
	jmp .L1b6550
.L1b62d3:
	lea rdi, [rip + aImap]
	call get_data_file_status_text
.L1b62df:
	lea r14, [rip + data_265828]
	xor esi, esi
	mov cl, 5
	xor r13d, r13d
	xor r12d, r12d
	xor edi, edi
	xor edx, edx
	jmp .L1b6582
.L1b62f9:
	xor esi, esi
.L1b62fb:
	mov rax, qword ptr [rip + collectibles_item_table]
	dec r12d
	test rsi, rsi
	movsxd rcx, r12d
	push 48
	pop rdx
	cmovne rdx, rcx
	vxorps xmm1, xmm1, xmm1
	vmovss xmm0, dword ptr [rax + 4*rdx + 18432]
	vmovss xmm5, dword ptr [rax + 4*rdx + 18628]
	vucomiss xmm0, xmm1
	jbe .L1b63ad
	vmovss xmm1, dword ptr [rip + missions_int_240328]
	vucomiss xmm1, xmm0
	jbe .L1b63ad
	vucomiss xmm5, dword ptr [rip + int_23fd10]
	jb .L1b63ad
	vmulss xmm1, xmm5, dword ptr [rip + int_240a00]
	vmovss xmm2, dword ptr [rip + missions_int_24064c]
	vdivss xmm1, xmm1, xmm0
	vucomiss xmm2, xmm1
	jbe .L1b63ad
	vaddss xmm2, xmm1, dword ptr [rip + int_240138]
	vmovss xmm4, dword ptr [rip + missions_int_23fc74]
	xor r13d, r13d
	vcvttss2si eax, xmm2
	vcvttps2dq xmm2, xmm2
	vcvtdq2ps xmm2, xmm2
	vsubss xmm3, xmm1, xmm2
	vmulss xmm1, xmm1, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x25,0x38,0xa0,0x08,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x25,0x67,0xa0,0x08,0x00
.endif
	vcmpnless xmm2, xmm5, xmm2
	vmulss xmm3, xmm3, xmm3
	vcmpnltss xmm1, xmm3, xmm4
	vorps xmm1, xmm1, xmm2
	vmovd ecx, xmm1
	test cl, 1
	cmove r13d, eax
.L1b63ad:
	xor r12d, r12d
	test rsi, rsi
	je .L1b63e5
	cmp dword ptr [rsi + 12], 3575152966
	sete al
	jmp .L1b63e7
.L1b63c1:
	mov r12d, dword ptr [rip + collectibles_category_index]
	mov edx, 2326320663
	lea rax, [rip + aAllNoneOfThese]
	mov r13b, 92
	xor ecx, ecx
	xor esi, esi
	xor edi, edi
	xor r14d, r14d
	jmp .L1b6582
.L1b63e5:
	xor eax, eax
.L1b63e7:
	vxorps xmm1, xmm1, xmm1
	mov rdi, r14
	mov qword ptr [rbp - 48], rsi
	vucomiss xmm0, xmm1
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd18]
	vcvttss2si ecx, xmm0
	cmova r12d, ecx
	test rsi, rsi
	je .L1b64d7
	vucomiss xmm5, dword ptr [rip + int_23fd10]
	mov rdi, r14
	jb .L1b64d7
	test al, al
	je .L1b649a
	lea rsi, [rip + data_265140]
	mov rdi, r14
	vmovss dword ptr [rbp - 56], xmm5
	call append_string
	vmovss xmm0, dword ptr [rbp - 56]
	mov rdi, rax
	vdivss xmm0, xmm0, dword ptr [rip + int_23fc90]
	vcvttss2si esi, xmm0
	call append_number
	lea rsi, [rip + missions_data_254862]
	mov rdi, rax
	call append_string
	test r13d, r13d
	je .L1b64c5
	lea rsi, [rip + missions_text_265135]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov eax, r13d
	mov ecx, 1000
	cdq
	idiv ecx
	mov esi, eax
	call append_number
	lea rsi, [rip + missions_data_254862]
	mov rdi, rax
	call append_string
	jmp .L1b64c5
.L1b649a:
	vcvttss2si esi, xmm5
	mov rdi, r14
	call append_number
	test r13d, r13d
	je .L1b64c5
	lea rsi, [rip + text_2655f9]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov esi, r13d
	call append_number
.L1b64c5:
	lea rsi, [rip + data_26570f]
	mov rdi, rax
	call append_string
	mov rdi, rax
.L1b64d7:
	push 10
	pop rcx
	mov eax, r12d
	cdq
	idiv ecx
	mov r12d, edx
	mov esi, eax
	call append_number
	lea rsi, [rip + data_25feb0]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov esi, r12d
	call append_number
	lea rsi, [rip + data_265118]
	mov rdi, rax
	call append_string
	mov rax, qword ptr [rbp - 48]
	mov r13b, 5
	test rax, rax
	je .L1b6535
	mov esi, dword ptr [rax]
	mov rdi, r15
	mov r12, rax
	call get_asset_data_entry
	mov edx, dword ptr [r12 + 4]
	xor ecx, ecx
	jmp .L1b6543
.L1b6535:
	xor ecx, ecx
	mov edx, 771436394
	lea rax, [rip + aGameCompleted]
.L1b6543:
	xor esi, esi
	xor r12d, r12d
.L1b6548:
	xor edi, edi
	jmp .L1b6582
.L1b654c:
	mov r14, qword ptr [rbp - 64]
.L1b6550:
	mov r13, qword ptr [rbp - 56]
	mov rdi, rax
	mov esi, dword ptr [r13 - 8]
	call append_number
	movzx eax, word ptr [r14 + 16]
	mov edx, dword ptr [r13 - 24]
	xor esi, esi
	mov cl, 2
	xor r13d, r13d
	xor r14d, r14d
	add r12d, eax
	mov rax, qword ptr [rbp - 48]
	lea rdi, [r15 + 4*r12 - 4]
	xor r12d, r12d
.L1b6582:
	mov byte ptr [rbx], cl
	mov byte ptr [rbx + 1], sil
	mov byte ptr [rbx + 2], r13b
	mov byte ptr [rbx + 3], 0
	mov dword ptr [rbx + 4], r12d
	mov qword ptr [rbx + 8], rax
	mov qword ptr [rbx + 16], rdi
	and qword ptr [rbx + 24], 0
	and dword ptr [rbx + 32], 0
	mov dword ptr [rbx + 36], edx
	mov qword ptr [rbx + 40], r14
	push 1
	pop rax
.L1b65af:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_collectibles_row, . - build_collectibles_row
.endif

// Returns the title of a mission page.
.ifndef FROM_C_get_mission_page_title
	.section .text.get_mission_page_title,"ax",@progbits
	.globl get_mission_page_title
	.type get_mission_page_title,@function
get_mission_page_title:
	cmp edi, 215
	je .L1b9787
	cmp edi, 216
	je .L1b9766
	cmp edi, 217
	jne .L1b9793
	push rbp
	mov rbp, rsp
	movsxd rax, dword ptr [rip + selected_mission_index]
	lea rcx, [rip + data_278410]
	imul rax, rax, 24
	mov edi, dword ptr [rax + rcx + 4]
	call find_or_queue_cached_entry
	test rax, rax
	pop rbp
	je .L1b9796
	ret
.L1b9766:
	mov eax, dword ptr [rip + selected_mission_category]
	xor ecx, ecx
	lea rdx, [rip + pointer_23d080]
	cmp eax, 6
	cmovb ecx, eax
	movsxd rax, ecx
	mov rdi, qword ptr [rdx + 8*rax]
	jmp translate_text
.L1b9787:
	lea rdi, [rip + aMissionReplay]
	jmp translate_text
.L1b9793:
	xor eax, eax
	ret
.L1b9796:
	lea rdi, [rip + aMission]
	jmp translate_text
	.size get_mission_page_title, . - get_mission_page_title
.endif
