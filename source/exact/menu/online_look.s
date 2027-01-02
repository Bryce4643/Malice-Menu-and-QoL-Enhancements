// The exact code of menu/online_look.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Picks the strongest of three motion slots and stores its change and weight.
.ifndef FROM_C_capture_move_layer_state
	.section .text.capture_move_layer_state,"ax",@progbits
	.globl capture_move_layer_state
	.type capture_move_layer_state,@function
capture_move_layer_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	vmovss xmm0, dword ptr [rdi + 116]
	mov r15, rdi
	mov rbx, rsi
	xor r13d, r13d
	mov dword ptr [rbp - 52], edx
	add r15, 144
	vmovss dword ptr [rbp - 44], xmm0
	push 32
	pop r12
	mov dword ptr [rbp - 48], 0
.L13474f:
	cmp r12, 35
	je .L134833
	cmp byte ptr [r15 + 125], 0
	je .L134824
	mov r14, qword ptr [r15 + 136]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L134824
	vmovss xmm0, dword ptr [r14 + 80]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	test r13, r13
	vxorps xmm1, xmm1, xmm1
	cmove r13, r15
	vucomiss xmm0, xmm1
	vmovaps xmm1, xmm2
	jbe .L1347bb
	vmovss xmm1, dword ptr [r15 + 44]
	vxorps xmm3, xmm3, xmm3
	vucomiss xmm1, xmm3
	vmovaps xmm1, xmm2
	jb .L1347bb
	vmovss xmm1, dword ptr [r15]
	vdivss xmm1, xmm1, xmm0
.L1347bb:
	vmaxss xmm3, xmm1, dword ptr [rip + int_240a60]
	vbroadcastss xmm4, dword ptr [rip + int_23fd10]
	vmovss xmm0, dword ptr [r15 + 24]
	vcmpnless xmm1, xmm2, xmm1
	cmp dword ptr [rbx], 0
	vblendvps xmm1, xmm4, xmm3, xmm1
	vdivss xmm0, xmm0, xmm1
	jne .L1347eb
	vmulss xmm0, xmm0, dword ptr [rbp - 44]
.L1347eb:
	vxorps xmm1, xmm1, xmm1
	push 15
	pop rdi
	call quantize_value_to_range
	mov r14d, eax
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vxorps xmm1, xmm1, xmm1
	mov byte ptr [rbx + r12], r14b
	vmovss xmm0, dword ptr [r15 + 20]
	push 7
	pop rdi
	call quantize_value_to_range
	movzx ecx, r14b
	mov byte ptr [rbx + r12 + 3], al
	or dword ptr [rbp - 48], ecx
.L134824:
	add r15, 144
	inc r12
	jmp .L13474f
.L134833:
	test r13, r13
	je .L1348b6
	vmovss xmm0, dword ptr [r13]
	vmovss xmm2, dword ptr [rip + int_23fc90]
	vxorps xmm1, xmm1, xmm1
	mov edi, 16000
	call quantize_value_to_range
	cmp byte ptr [r13 + 124], 0
	setne dl
	cmp eax, 16000
	sete cl
	or cl, dl
	mov edx, dword ptr [rbp - 52]
	sub edx, eax
	and edx, 16383
	test cl, cl
	cmovne edx, eax
	cmp byte ptr [rbx + 30], cl
	jne .L13488f
	mov eax, edx
	sub eax, dword ptr [rbx + 20]
	and eax, 16383
	add eax, -5
	cmp eax, 16374
	ja .L134896
.L13488f:
	mov word ptr [rbx + 20], dx
	mov byte ptr [rbx + 30], cl
.L134896:
	cmp dword ptr [rbx], 0
	je .L1348ba
	vmovss xmm2, dword ptr [rip + int_23fd10]
	push 127
	pop rdi
	vmovss xmm0, dword ptr [rbp - 44]
	vxorps xmm1, xmm1, xmm1
	call quantize_value_to_range
	jmp .L1348bc
.L1348b6:
	xor eax, eax
	jmp .L1348d0
.L1348ba:
	mov al, 127
.L1348bc:
	cmp dword ptr [rbp - 48], 0
	mov byte ptr [rbx + 31], al
	setne cl
	test al, al
	setne al
	and al, cl
	movzx eax, al
.L1348d0:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size capture_move_layer_state, . - capture_move_layer_state
.endif

// Writes an entity's motion values into a compact bit-packed buffer.
.ifndef FROM_C_encode_animation_state
	.section .text.encode_animation_state,"ax",@progbits
	.globl encode_animation_state
	.type encode_animation_state,@function
encode_animation_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1128
	vmovaps xmm0, xmmword ptr [rip + online_look_block_241f00]
	lea r15, [rbp - 128]
	mov r14, rdi
	xor r12d, r12d
	mov ecx, 488
	xor eax, eax
	mov rdi, rsi
	mov dword ptr [rbp - 76], edx
	mov qword ptr [rbp - 136], rsi
	mov qword ptr [r15], rsi
	vmovups xmmword ptr [r15 + 8], xmm0
	and qword ptr [r15 + 24], 0
	rep stosb byte ptr es:[rdi], al
	push 3
	pop rdx
	mov rdi, r15
	mov esi, edx
	call transfer_packet_bits
	mov rdi, r15
	mov rsi, r14
	call serialize_vehicle_flags
	vmovss xmm2, dword ptr [rip + int_23fd10]
	mov ebx, dword ptr [r14 + 56]
	lea rax, [r14 + 60]
	mov qword ptr [rbp - 56], r14
	mov qword ptr [rbp - 88], rax
	mov eax, ebx
	sar eax, 31
	andn esi, eax, ebx
	mov qword ptr [rbp - 144], rsi
.L13496a:
	cmp r12, rsi
	je .L134aa2
	imul rdi, r12, 40
	mov rax, qword ptr [rbp - 88]
	xor r13d, r13d
	add rdi, rax
.L134981:
	cmp r12, r13
	je .L1349d5
	mov ecx, dword ptr [rax]
	cmp ecx, dword ptr [rdi]
	jne .L1349cc
	movzx ecx, word ptr [rax + 20]
	cmp cx, word ptr [rdi + 20]
	jne .L1349cc
	mov cl, byte ptr [rax + 30]
	cmp cl, byte ptr [rdi + 30]
	jne .L1349cc
	mov edx, dword ptr [rax + 4]
	cmp edx, dword ptr [rdi + 4]
	jne .L1349cc
	mov edx, dword ptr [rax + 8]
	cmp edx, dword ptr [rdi + 8]
	jne .L1349cc
	movzx edx, word ptr [rax + 12]
	cmp dx, word ptr [rdi + 12]
	jne .L1349cc
	movzx edx, word ptr [rax + 14]
	cmp dx, word ptr [rdi + 14]
	jne .L1349cc
	movzx edx, word ptr [rax + 16]
	cmp dx, word ptr [rdi + 16]
	je .L1349db
.L1349cc:
	inc r13
	add rax, 40
	jmp .L134981
.L1349d5:
	mov cl, byte ptr [rdi + 30]
	mov r13, r12
.L1349db:
	and dword ptr [rbp + 4*r12 - 1120], 0
	mov byte ptr [rbp + r12 - 608], r13b
	vmovaps xmm0, xmm2
	mov r15b, byte ptr [rdi + 32]
	mov r9b, byte ptr [rdi + 33]
	movzx r14d, byte ptr [rdi + 26]
	mov r8b, byte ptr [rdi + 34]
	movzx edx, byte ptr [rdi + 31]
	test cl, cl
	jne .L134a57
	mov esi, dword ptr [rbp - 76]
	mov dword ptr [rbp - 48], edx
	mov byte ptr [rbp - 72], r8b
	mov byte ptr [rbp - 64], r9b
	call decode_time_offset_value
	vcmpltss xmm0, xmm0, dword ptr [rip + int_24014c]
	vbroadcastss xmm1, dword ptr [rip + int_24033c]
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	mov r9b, byte ptr [rbp - 64]
	mov r8b, byte ptr [rbp - 72]
	mov edx, dword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 144]
	vblendvps xmm0, xmm3, xmm1, xmm0
.L134a57:
	movzx eax, r15b
	movzx ecx, r9b
	cmp al, cl
	cmova ecx, eax
	movzx eax, r8b
	cmp cl, al
	cmovbe ecx, eax
	inc r14d
	inc r12
	movzx eax, cl
	imul eax, edx
	inc eax
	imul r14d, eax
	mov eax, r13d
	vcvtsi2ss xmm1, xmm15, r14d
	vmulss xmm0, xmm0, xmm1
	vaddss xmm0, xmm0, dword ptr [rbp + 4*rax - 1120]
	vmovss dword ptr [rbp + 4*rax - 1120], xmm0
	jmp .L13496a
.L134aa2:
	mov rax, qword ptr [rbp - 56]
	vxorps xmm1, xmm1, xmm1
	lea rcx, [rax + 84]
	add rax, 60
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 64], rax
.L134aba:
	mov eax, ebx
	xor edx, edx
	sar eax, 31
	andn ecx, eax, ebx
	push -1
	pop rax
.L134ac9:
	mov r14d, eax
	cmp rcx, rdx
	je .L134af7
	vmovss xmm0, dword ptr [rbp + 4*rdx - 1120]
	vucomiss xmm0, xmm1
	jbe .L134af2
	test eax, eax
	js .L134af0
	vucomiss xmm0, dword ptr [rbp + 4*r14 - 1120]
	jbe .L134af2
.L134af0:
	mov eax, edx
.L134af2:
	inc rdx
	jmp .L134ac9
.L134af7:
	test eax, eax
	js .L134cc1
	vmovdqu ymm0, ymmword ptr [rbp - 128]
	imul r13, r14, 40
	mov rcx, qword ptr [rbp - 88]
	and dword ptr [rbp + 4*r14 - 1120], 0
	lea rdx, [rcx + r13]
	mov qword ptr [rbp - 48], rdx
	vmovdqu ymmword ptr [rbp - 224], ymm0
	cmp dword ptr [rcx + r13], 0
	je .L134c37
	add r13, qword ptr [rbp - 72]
	vpcmpeqd ymm0, ymm0, ymm0
	lea rcx, [rbp + r14 - 608]
	mov edx, eax
	vmovdqu ymmword ptr [rbp - 256], ymm0
	vmovdqu ymmword ptr [rbp - 288], ymm0
	vmovdqu ymmword ptr [rbp - 320], ymm0
	vmovdqu ymmword ptr [rbp - 352], ymm0
	vmovdqu ymmword ptr [rbp - 384], ymm0
	vmovdqu ymmword ptr [rbp - 416], ymm0
	vmovdqu ymmword ptr [rbp - 448], ymm0
	vmovdqu ymmword ptr [rbp - 480], ymm0
.L134b82:
	cmp ebx, edx
	jle .L134ba8
	movzx esi, byte ptr [rcx]
	cmp eax, esi
	jne .L134b9d
	movzx esi, byte ptr [r13]
	and esi, 127
	mov word ptr [rbp + 2*rsi - 480], dx
.L134b9d:
	inc edx
	inc rcx
	add r13, 40
	jmp .L134b82
.L134ba8:
	lea rbx, [rbp - 128]
	mov rdi, rbx
	push 1
	pop rsi
	push 2
	pop rdx
	vzeroupper
	call transfer_packet_bits
	mov rcx, qword ptr [rbp - 48]
	mov rdi, rbx
	lea rdx, [rbp - 480]
	mov rax, qword ptr [rcx + 32]
	mov qword ptr [rbp - 160], rax
	vmovups ymm0, ymmword ptr [rcx]
	vmovups ymmword ptr [rbp - 192], ymm0
	mov rax, qword ptr [rbp - 160]
	mov qword ptr [rsp + 32], rax
	vmovdqu ymm0, ymmword ptr [rbp - 192]
	vmovdqu ymmword ptr [rsp], ymm0
	mov rsi, qword ptr [rbp - 56]
	vzeroupper
	call serialize_vehicle_part_list
	vxorps xmm1, xmm1, xmm1
.L134c0b:
	cmp dword ptr [rbp - 108], 0
	je .L134c2b
	vmovdqu ymm0, ymmword ptr [rbp - 224]
	mov rax, qword ptr [rip + online_message_queue]
	vmovdqu ymmword ptr [rbp - 128], ymm0
	inc dword ptr [rax + 5644]
.L134c2b:
	mov rax, qword ptr [rbp - 56]
	mov ebx, dword ptr [rax + 56]
	jmp .L134aba
.L134c37:
	add r13, qword ptr [rbp - 64]
	lea rcx, [rbp + r14 - 608]
	xor r12d, r12d
.L134c46:
	lea eax, [r14 + r12]
	cmp ebx, eax
	jle .L134c0b
	movzx eax, byte ptr [rcx + r12]
	cmp r14d, eax
	jne .L134cb8
	vmovdqu ymm0, ymmword ptr [r13]
	mov rbx, qword ptr [rbp - 48]
	xor esi, esi
	test r12, r12
	lea rdi, [rbp - 128]
	sete sil
	cmove rbx, r12
	xor esi, 3
	vmovdqu ymmword ptr [rbp - 480], ymm0
	mov rax, qword ptr [r13 + 32]
	mov qword ptr [rbp - 448], rax
	push 2
	pop rdx
	mov r15, rcx
	vzeroupper
	call transfer_packet_bits
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 480]
	mov rdx, rbx
	call serialize_vehicle_part_record
	mov rax, qword ptr [rbp - 56]
	mov rcx, r15
	vxorps xmm1, xmm1, xmm1
	mov ebx, dword ptr [rax + 56]
.L134cb8:
	inc r12
	add r13, 40
	jmp .L134c46
.L134cc1:
	lea rbx, [rbp - 128]
	add dword ptr [rbx + 12], 2
	push 2
	pop rdx
	mov rdi, rbx
	xor esi, esi
	vzeroupper
	call transfer_packet_bits
	mov eax, dword ptr [rbx + 8]
	mov ecx, eax
	and cl, 7
	push -1
	pop rdx
	mov rsi, qword ptr [rbp - 136]
	shlx ecx, edx, ecx
	mov edx, eax
	add eax, 7
	shr edx, 3
	not cl
	shr eax, 3
	and byte ptr [rsi + rdx], cl
	add rsp, 1128
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size encode_animation_state, . - encode_animation_state
.endif

// Maps a state byte at offset 12 to a code of 0, 1 or 2.
.ifndef FROM_C_map_state_to_code
	.section .text.map_state_to_code,"ax",@progbits
	.globl map_state_to_code
	.type map_state_to_code,@function
map_state_to_code:
	mov al, byte ptr [rdi + 12]
	xor ecx, ecx
	cmp al, 2
	sete cl
	add ecx, ecx
	test al, al
	push 1
	pop rax
	cmovne eax, ecx
	ret
	.size map_state_to_code, . - map_state_to_code
.endif

// Applies a player's clothes, blood, props, style and fight actions to their ped.
.ifndef FROM_C_apply_remote_player_look
	.section .text.apply_remote_player_look,"ax",@progbits
	.globl apply_remote_player_look
	.type apply_remote_player_look,@function
apply_remote_player_look:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1448
	mov r13, r8
	lea rax, [rip + aBodyLook]
	movzx r15d, dil
	mov qword ptr [rbp - 192], rdx
	mov qword ptr [rbp - 128], rsi
	mov dword ptr [rbp - 148], edi
	mov qword ptr [rip + online_current_step_name], rax
	mov dword ptr [rbp - 164], ecx
	mov qword ptr [rbp - 112], r15
	mov qword ptr [rbp - 104], r8
	test ecx, ecx
	jne .L13e194
	mov edi, r15d
	call is_player_turn_this_frame
	test eax, eax
	je .L13e5b7
.L13e194:
	cmp qword ptr [rip + online_reassembly_buffer], 0
	je .L13e1ad
	mov edi, r15d
	xor esi, esi
	call find_player_receive_slot
	mov rbx, rax
	jmp .L13e1af
.L13e1ad:
	xor ebx, ebx
.L13e1af:
	cmp dword ptr [rbp - 164], 0
	je .L13e1e1
	mov rax, qword ptr [rbp - 192]
	mov rdx, qword ptr [rax]
	mov rcx, qword ptr [rax + 8]
	and qword ptr [rsp], 0
	push 4
	pop rsi
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	mov r8d, 310
	xor r9d, r9d
	call call_native_with_arguments
.L13e1e1:
	test rbx, rbx
	je .L13e5b7
	vmovss xmm0, dword ptr [rbx + 24]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L13e2c1
	mov rdi, qword ptr [rbp - 128]
	call call_with_entity_handle_field
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L13e2c1
	vmovss xmm4, dword ptr [rbx + 24]
	vbroadcastss xmm2, dword ptr [rip + int_240984]
	vsubss xmm1, xmm4, xmm0
	vandps xmm3, xmm1, xmm2
	vucomiss xmm3, dword ptr [rip + int_240a48]
	jbe .L13e2c1
	cmp dword ptr [rbp - 164], 0
	vmovaps xmmword ptr [rbp - 96], xmm2
	jne .L13e268
	vmulss xmm2, xmm0, dword ptr [rip + int_240764]
	mov rdi, qword ptr [rbp - 128]
	vucomiss xmm2, xmm3
	jae .L13e272
	vxorps xmm3, xmm3, xmm3
	vucomiss xmm3, xmm1
	jbe .L13e26e
	vsubss xmm4, xmm0, xmm2
	jmp .L13e272
.L13e268:
	mov rdi, qword ptr [rbp - 128]
	jmp .L13e272
.L13e26e:
	vaddss xmm4, xmm0, xmm2
.L13e272:
	mov esi, dword ptr [rdi + 156]
	vmovss dword ptr [rbp - 80], xmm4
	call find_entity_physics_record
	vmovss xmm2, dword ptr [rbp - 80]
	vmovaps xmm1, xmmword ptr [rbp - 96]
	test rax, rax
	je .L13e2c1
	vsubss xmm0, xmm2, dword ptr [rax + 48]
	vmovss xmm3, dword ptr [rip + int_240a48]
	vandps xmm0, xmm0, xmm1
	vucomiss xmm3, xmm0
	jbe .L13e2ae
	and byte ptr [rax + 16], -2
	jmp .L13e2b7
.L13e2ae:
	vmovss dword ptr [rax + 52], xmm2
	or byte ptr [rax + 16], 1
.L13e2b7:
	mov ecx, GAME_CODE_5E8E190
	mov rdi, rax
	call rcx
.L13e2c1:
	mov rdi, qword ptr [rbp - 128]
	call get_entity_weapon_object
	cmp qword ptr [rip + online_player_bodies], 0
	mov r12, rax
	je .L13e2ef
	mov edi, r15d
	xor esi, esi
	xor r14d, r14d
	call find_player_outfit_slot
	test rax, rax
	je .L13e2f2
	mov r14d, dword ptr [rax + 8]
	jmp .L13e2f2
.L13e2ef:
	xor r14d, r14d
.L13e2f2:
	cmp dword ptr [rbp - 164], 0
	je .L13e301
	mov byte ptr [rbx + 1], 0
	jmp .L13e30d
.L13e301:
	cmp r12, qword ptr [rbx + 16]
	jne .L13e30d
	cmp r14d, dword ptr [rbx + 8]
	je .L13e345
.L13e30d:
	movzx eax, byte ptr [rbx + 1]
	xor ecx, ecx
.L13e313:
	cmp rax, rcx
	je .L13e325
	mov byte ptr [rbx + 8*rcx + 1002], 0
	inc rcx
	jmp .L13e313
.L13e325:
	xor eax, eax
	cmp dword ptr [rbp - 164], 0
	mov qword ptr [rbx + 16], r12
	mov dword ptr [rbx + 8], r14d
	sete al
	lea eax, [rax + 2*rax]
	add eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rbx + 4], eax
.L13e345:
	test r12, r12
	je .L13e5b7
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [rbx + 4]
	js .L13e5b7
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rdi, r12
	add eax, 15
	mov dword ptr [rbx + 4], eax
	call get_valid_small_index
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	mov r14d, eax
	xor r13d, r13d
	mov dword ptr [rbp - 120], 0
	mov qword ptr [rbp - 48], r12
	mov dword ptr [rbp - 160], eax
	vmovaps xmmword ptr [rbp - 96], xmm0
.L13e396:
	cmp r13d, r14d
	je .L13e586
	mov rdi, r12
	mov esi, r13d
	lea rdx, [rbp - 1024]
	call find_typed_variable_slot
	test rax, rax
	je .L13e57e
	vmovss xmm0, dword ptr [rax]
	vmovss xmm2, dword ptr [rip + int_2401d4]
	vandps xmm1, xmm0, xmmword ptr [rbp - 96]
	vucomiss xmm2, xmm1
	jbe .L13e57e
	mov r15d, dword ptr [rbp - 1024]
	movzx eax, byte ptr [rbx + 34]
	xor ecx, ecx
.L13e3e2:
	cmp rax, rcx
	je .L13e405
	lea rdx, [rcx + 1]
	cmp word ptr [rbx + 4*rcx + 36], r15w
	mov rcx, rdx
	jne .L13e3e2
	movsx eax, word ptr [rbx + 4*rdx + 34]
	cmp eax, 4294934528
	setne cl
	jmp .L13e40e
.L13e405:
	cmp byte ptr [rbx + 32], 0
	sete cl
	xor eax, eax
.L13e40e:
	movzx r14d, byte ptr [rbx + 1]
	xor r12d, r12d
	mov qword ptr [rbp - 80], r13
	mov byte ptr [rbp - 144], cl
.L13e420:
	cmp r14, r12
	je .L13e435
	cmp word ptr [rbx + 8*r12 + 996], r15w
	je .L13e43d
	inc r12
	jmp .L13e420
.L13e435:
	mov r13d, eax
	mov r12d, r14d
	jmp .L13e440
.L13e43d:
	mov r13d, eax
.L13e440:
	call quantize_float_14_bits
	mov r8b, byte ptr [rbp - 144]
	cmp r13d, eax
	mov edi, r13d
	sete cl
	cmp r12d, r14d
	jne .L13e47c
	mov edx, r8d
	xor dl, 1
	or dl, cl
	je .L13e47c
	mov r15, qword ptr [rbp - 112]
	mov r12, qword ptr [rbp - 48]
	mov r14d, dword ptr [rbp - 160]
	mov r13, qword ptr [rbp - 80]
	jmp .L13e57e
.L13e47c:
	cmp r12d, r14d
	jne .L13e4c5
	mov r13, qword ptr [rbp - 80]
	cmp r14d, 160
	jne .L13e4a2
	mov r15, qword ptr [rbp - 112]
	mov r12, qword ptr [rbp - 48]
	mov r14d, dword ptr [rbp - 160]
	jmp .L13e57e
.L13e4a2:
	lea ecx, [r14 + 1]
	mov byte ptr [rbx + 1], cl
	mov word ptr [rbx + 8*r14 + 996], r15w
	and dword ptr [rbx + 8*r14 + 998], 0
	and word ptr [rbx + 8*r14 + 1002], 0
.L13e4c5:
	mov ecx, r12d
	mov dl, byte ptr [rbx + 8*rcx + 1003]
	test dl, dl
	je .L13e4ee
	movsx esi, word ptr [rbx + 8*rcx + 1000]
	cmp eax, esi
	je .L13e4ee
	mov word ptr [rbx + 8*rcx + 998], ax
	inc byte ptr [rbx + 8*rcx + 1002]
.L13e4ee:
	mov r12, qword ptr [rbp - 48]
	mov r14d, dword ptr [rbp - 160]
	mov r13, qword ptr [rbp - 80]
	test r8b, r8b
	je .L13e50c
	cmp byte ptr [rbx + 8*rcx + 1002], 4
	jb .L13e534
.L13e50c:
	test dl, dl
	je .L13e528
	movsx edx, word ptr [rbx + 8*rcx + 1000]
	mov edi, eax
	cmp eax, edx
	jne .L13e52a
	movsx edi, word ptr [rbx + 8*rcx + 998]
	jmp .L13e52a
.L13e528:
	mov edi, eax
.L13e52a:
	mov byte ptr [rbx + 8*rcx + 1003], 0
	jmp .L13e55a
.L13e534:
	cmp edi, eax
	je .L13e54e
	test dl, dl
	jne .L13e54e
	mov word ptr [rbx + 8*rcx + 998], ax
	mov byte ptr [rbx + 8*rcx + 1003], 1
	jmp .L13e552
.L13e54e:
	test dl, dl
	je .L13e57a
.L13e552:
	mov word ptr [rbx + 8*rcx + 1000], di
.L13e55a:
	cmp edi, eax
	je .L13e57a
	vcvtsi2ss xmm0, xmm15, edi
	vmulss xmm0, xmm0, dword ptr [rip + online_look_int_240104]
	mov rdi, r12
	mov esi, r15d
	mov eax, GAME_CODE_DCDC90
	call rax
	inc dword ptr [rbp - 120]
.L13e57a:
	mov r15, qword ptr [rbp - 112]
.L13e57e:
	inc r13d
	jmp .L13e396
.L13e586:
	mov edx, dword ptr [rbp - 120]
	mov r13, qword ptr [rbp - 104]
	test edx, edx
	je .L13e5b7
	vmovss xmm0, dword ptr [rbx + 24]
	movzx ecx, byte ptr [rbx + 34]
	lea rdi, [rip + aRvLookDDOfDCon]
	mov esi, r15d
	xor eax, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_240a04]
	vcvttss2si r8d, xmm0
	call write_log_line
.L13e5b7:
	lea rax, [rip + aBodyBlood]
	mov qword ptr [rip + online_current_step_name], rax
	cmp qword ptr [rip + online_message_queue], 0
	push 64
	pop rax
	mov qword ptr [rbp - 320], rax
	je .L13f50d
	mov edi, r15d
	xor esi, esi
	call find_player_state_slot
	mov qword ptr [rbp - 144], rax
	test rax, rax
	je .L13f50d
	mov rax, qword ptr [rbp - 144]
	cmp dword ptr [rax + 4], 0
	je .L13f50d
	cmp dword ptr [rip + online_clock_tick], 0
	je .L13f50d
	cmp dword ptr [rbp - 164], 0
	mov r12, qword ptr [rbp - 144]
	je .L13e633
	and dword ptr [r12 + 8], 0
	mov word ptr [r12 + 1], 1
.L13e633:
	call get_monotonic_time_us
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov rbx, qword ptr [rbp - 128]
	mov rdi, rbx
	call get_vehicle_type_data
	lea rsi, [r12 + 16]
	mov rdi, rax
	call is_sequence_newer
	test eax, eax
	jne .L13e6a2
	cmp byte ptr [r12 + 1], 0
	jne .L13e6a2
	mov rdi, rbx
	call get_vehicle_type_data
	mov rdi, rax
	call hash_clothing_list
	cmp eax, dword ptr [r12 + 648]
	jne .L13e6a2
	lea eax, [r15 + 2*r15]
	add eax, dword ptr [rip + menu_frame_counter]
	test al, 7
	je .L13e6a2
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
	jmp .L13f366
.L13e6a2:
	mov eax, dword ptr [r13 + 8]
	mov rcx, qword ptr [rip + online_message_queue]
	mov dword ptr [rbp - 180], eax
	lea rax, [rcx + 6244]
	mov qword ptr [rbp - 240], rcx
	mov qword ptr [rbp - 80], rax
	call get_session_time_ticks
	movzx edi, byte ptr [r12]
	mov dword ptr [rbp - 264], eax
	call get_player_hit_time
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	mov dword ptr [rbp - 200], eax
	vmovups ymmword ptr [rbp - 1056], ymm0
	vmovups ymmword ptr [rbp - 1088], ymm0
	vmovups ymmword ptr [rbp - 1120], ymm0
	vmovups ymmword ptr [rbp - 1152], ymm0
	vzeroupper
	call get_vehicle_type_data
	mov rdi, rax
	mov r15, rax
	call hash_clothing_list
	mov edx, dword ptr [r12 + 4]
	mov rdi, qword ptr [rbp - 80]
	mov r14d, dword ptr [r12 + 648]
	lea rsi, [r12 + 32]
	mov ebx, eax
	call decode_vehicle_state_packet
	test eax, eax
	je .L13f34f
	mov dword ptr [r12 + 648], ebx
	mov dword ptr [rbp - 220], ebx
	cmp ebx, r14d
	je .L13e77e
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r12 + 616], ymm0
	vmovups ymmword ptr [r12 + 584], ymm0
	vmovups ymmword ptr [r12 + 552], ymm0
	vmovups ymmword ptr [r12 + 520], ymm0
.L13e77e:
	mov rdx, qword ptr [rbp - 240]
	lea rax, [rdx + 6244]
	vmovups ymm0, ymmword ptr [rax]
	vmovups ymm1, ymmword ptr [rax + 14]
	vmovups ymmword ptr [r12 + 2202], ymm1
	vmovups ymmword ptr [r12 + 2188], ymm0
	mov eax, dword ptr [rdx + 6292]
	mov dword ptr [r12 + 12], eax
	mov eax, dword ptr [rip + wound_healing_mode]
	cmp eax, 1
	jne .L13e7d0
	and dword ptr [rdx + 6300], 0
	mov qword ptr [rbp - 80], 0
	jmp .L13e7e4
.L13e7d0:
	mov eax, dword ptr [rdx + 6300]
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	mov qword ptr [rbp - 80], rax
.L13e7e4:
	vmovss xmm0, dword ptr [rip + int_2408bc]
	lea rax, [rdx + 6304]
	xor r12d, r12d
	mov dword ptr [rbp - 196], r14d
	mov qword ptr [rbp - 160], rax
	mov r13, qword ptr [rbp - 160]
	vmovss dword ptr [rbp - 288], xmm0
.L13e813:
	cmp r12, qword ptr [rbp - 80]
	je .L13e8db
	imul r14, r12, 40
	mov esi, dword ptr [rbp - 264]
	lea rbx, [r13 + r14]
	mov rdi, rbx
	vzeroupper
	call decode_time_offset_value
	mov eax, dword ptr [r13 + r14]
	mov dword ptr [rbp - 1472], eax
	test eax, eax
	je .L13e84c
	movzx eax, byte ptr [rbx + 24]
	jmp .L13e850
.L13e84c:
	movzx eax, word ptr [rbx + 18]
.L13e850:
	mov dword ptr [rbp - 1468], eax
	mov edx, 1023
	mov rax, qword ptr [rbx + 4]
	mov qword ptr [rbp - 1464], rax
	movzx ecx, word ptr [rbx + 14]
	movzx eax, word ptr [rbx + 12]
	and ecx, edx
	and eax, edx
	shl ecx, 10
	or ecx, eax
	movzx eax, word ptr [rbx + 16]
	and eax, edx
	shl eax, 20
	or eax, ecx
	xor ecx, ecx
	mov dword ptr [rbp - 1456], eax
	mov eax, 2166136261
.L13e88f:
	cmp rcx, 5
	je .L13e8ae
	xor eax, dword ptr [rbp + 4*rcx - 1472]
	inc rcx
	imul edx, eax, 16777619
	mov eax, edx
	shr eax, 15
	xor eax, edx
	jmp .L13e88f
.L13e8ae:
	or eax, 1
	mov dword ptr [rbp + 4*r12 - 1024], eax
	cmp byte ptr [rbx + 30], 0
	jne .L13e8d3
	vmovss xmm1, dword ptr [rbp - 288]
	vminss xmm1, xmm0, xmm1
	vmovss dword ptr [rbp - 288], xmm1
.L13e8d3:
	inc r12
	jmp .L13e813
.L13e8db:
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	mov eax, dword ptr [rbp - 200]
	sub eax, dword ptr [rbp - 180]
	mov r14, qword ptr [rbp - 144]
	mov r13, qword ptr [rbp - 104]
	xor ebx, ebx
	mov dword ptr [rbp - 176], 0
	mov dword ptr [rbp - 296], 0
	add r14, 652
	add eax, 299
	mov qword ptr [rbp - 256], r14
	mov dword ptr [rbp - 208], eax
	vmovaps xmmword ptr [rbp - 336], xmm0
.L13e932:
	mov rdi, r15
	mov esi, ebx
	vzeroupper
	call get_vehicle_part_definition
	test rax, rax
	je .L13f1d8
	mov edi, dword ptr [rax + 624]
	mov r12, rax
	call get_wheel_definition
	test rax, rax
	je .L13edb2
	mov dword ptr [rbp - 232], ebx
	mov eax, dword ptr [r12 + 96]
	vmovss xmm0, dword ptr [GAME_EBC53A4]
	mov r8, qword ptr [rbp - 144]
	mov edi, dword ptr [rbp - 296]
	mov rbx, qword ptr [rbp - 240]
	mov qword ptr [rbp - 80], r12
	vsubss xmm0, xmm0, dword ptr [r12 + 656]
	mov ecx, dword ptr [r8 + 8]
	mov esi, edi
	cmp edi, ecx
	mov edx, ecx
	cmova edx, edi
	imul rdi, rsi, 12
	mov qword ptr [rbp - 216], rdi
	add rdi, r14
.L13e9b0:
	cmp rsi, rcx
	jae .L13e9c4
	cmp dword ptr [rdi], eax
	je .L13e9c2
	inc rsi
	add rdi, 12
	jmp .L13e9b0
.L13e9c2:
	mov edx, esi
.L13e9c4:
	cmp edx, ecx
	jne .L13e9f8
	push 127
	pop rdx
	cmp ecx, 127
	ja .L13e9da
	lea edx, [rcx + 1]
	mov dword ptr [r8 + 8], edx
	mov rdx, rcx
.L13e9da:
	imul rcx, rdx, 12
	mov dword ptr [r14 + rcx], eax
	and dword ptr [r14 + rcx + 4], 0
	lea rdx, [r14 + rcx]
	mov byte ptr [r14 + rcx + 8], 0
	mov qword ptr [rbp - 96], rdx
	jmp .L13ea13
.L13e9f8:
	mov eax, edx
	imul rax, rax, 12
	lea rsi, [r14 + rax]
	mov eax, dword ptr [r14 + rax + 4]
	test al, 1
	jne .L13ebe6
	mov qword ptr [rbp - 96], rsi
.L13ea13:
	vmovss dword ptr [rbp - 120], xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_23fc90]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 128]
	lea rdx, [rbp - 512]
	vmovss dword ptr [rbp - 48], xmm0
	call capture_vehicle_part_state
	test eax, eax
	je .L13ebc2
	vcvttss2si eax, dword ptr [rbp - 48]
	movsx ecx, word ptr [rbp - 500]
	mov edi, dword ptr [rbx + 6300]
	vmovss xmm0, dword ptr [rbp - 120]
	movzx esi, word ptr [rbp - 494]
	mov edx, dword ptr [rbp - 512]
	mov r8b, byte ptr [rbp - 488]
	mov dword ptr [rbp - 48], ecx
	movsx ecx, word ptr [rbp - 498]
	mov ebx, edi
	sar ebx, 31
	and ebx, edi
	lea r13d, [rbx - 1]
	mov dword ptr [rbp - 248], ecx
	movsx ecx, word ptr [rbp - 496]
	mov dword ptr [rbp - 56], eax
	mov eax, dword ptr [rbp - 508]
	mov dword ptr [rbp - 272], ecx
.L13ea9d:
	mov r14, rdi
	test r14d, r14d
	jle .L13eb6f
	lea rdi, [r14 - 1]
	mov r12d, edi
	cmp byte ptr [rbp + r12 - 1152], 0
	jne .L13ea9d
	imul r11, r12, 40
	add r11, qword ptr [rbp - 160]
	cmp dword ptr [r11], edx
	jne .L13ea9d
	test edx, edx
	je .L13ead7
	cmp byte ptr [r11 + 24], r8b
	jne .L13ea9d
	jmp .L13eb4e
.L13ead7:
	cmp word ptr [r11 + 18], si
	jne .L13ea9d
	cmp dword ptr [r11 + 4], eax
	jne .L13ea9d
	mov ecx, eax
	movsx eax, word ptr [r11 + 12]
	mov r9d, dword ptr [rbp - 48]
	mov r10d, eax
	sub r10d, r9d
	sub r9d, eax
	mov eax, ecx
	cmovl r9d, r10d
	cmp r9d, 2
	ja .L13ea9d
	movsx eax, word ptr [r11 + 14]
	mov r10d, dword ptr [rbp - 248]
	mov r9d, eax
	sub r9d, r10d
	sub r10d, eax
	mov eax, ecx
	cmovl r10d, r9d
	cmp r10d, 2
	ja .L13ea9d
	movsx eax, word ptr [r11 + 16]
	mov r10d, dword ptr [rbp - 272]
	mov r9d, eax
	sub r9d, r10d
	sub r10d, eax
	mov eax, ecx
	cmovl r10d, r9d
	cmp r10d, 3
	jae .L13ea9d
.L13eb4e:
	mov eax, dword ptr [rbp + 4*r12 - 1024]
	mov rsi, qword ptr [rbp - 96]
	lea r13d, [r14 - 1]
	mov ebx, r14d
	mov dword ptr [rsi + 4], eax
	push 1
	pop rcx
	mov dword ptr [rbp - 48], ecx
	jmp .L13ec25
.L13eb6f:
	mov rsi, qword ptr [rbp - 96]
	mov dword ptr [rbp - 48], 0
	mov eax, dword ptr [rsi + 4]
	test eax, eax
	jne .L13ec25
	mov r14, qword ptr [rbp - 256]
	test edx, edx
	jne .L13ec2c
	cmp dword ptr [rbp - 200], 0
	je .L13ec2c
	mov ecx, dword ptr [rbp - 56]
	add ecx, dword ptr [rbp - 208]
	cmp ecx, 898
	ja .L13ec2c
	mov dword ptr [rsi + 4], 4
	mov dword ptr [rbp - 48], 0
	jmp .L13ec35
.L13ebc2:
	mov rsi, qword ptr [rbp - 96]
	mov dword ptr [rbp - 48], 0
	mov eax, dword ptr [rsi + 4]
	push -1
	pop rcx
	vmovss xmm0, dword ptr [rbp - 120]
	mov ebx, dword ptr [rbp - 232]
	mov r13d, ecx
	jmp .L13ece4
.L13ebe6:
	mov r13d, dword ptr [rbx + 6300]
	mov ebx, dword ptr [rbp - 232]
.L13ebf3:
	test r13d, r13d
	jle .L13ec16
	cmp byte ptr [rbp + r13 - 1153], 0
	jne .L13ec11
	cmp dword ptr [rbp + 4*r13 - 1028], eax
	je .L13ecb9
.L13ec11:
	dec r13
	jmp .L13ebf3
.L13ec16:
	dec r13d
	mov dword ptr [rbp - 48], 0
	jmp .L13ece4
.L13ec25:
	mov r14, qword ptr [rbp - 256]
.L13ec2c:
	cmp eax, 4
	jne .L13ecd6
.L13ec35:
	mov rcx, qword ptr [rbp - 144]
	mov eax, dword ptr [rbp - 180]
	sub eax, dword ptr [rcx + 20]
	cmp eax, 250
	jb .L13ecb4
	cmp dword ptr [rbp - 176], 7
	jg .L13ecb4
	mov rdi, qword ptr [rbp - 80]
	mov edx, dword ptr [rbp - 264]
	lea rsi, [rbp - 512]
	call capture_move_layer_state
	test eax, eax
	je .L13ecca
	mov ecx, dword ptr [rbp - 176]
	vmovups ymm0, ymmword ptr [rbp - 512]
	mov rdx, qword ptr [rbp - 480]
	mov rsi, qword ptr [rbp - 96]
	movsxd rax, ecx
	inc ecx
	imul rax, rax, 40
	mov dword ptr [rbp - 176], ecx
	mov qword ptr [rbp + rax - 1440], rdx
	vmovups ymmword ptr [rbp + rax - 1472], ymm0
	mov dword ptr [rsi + 4], 2
	push 2
	pop rax
	jmp .L13ecd1
.L13ecb4:
	push 4
	pop rax
	jmp .L13ecd6
.L13ecb9:
	dec r13d
	xor ecx, ecx
	mov dword ptr [rbp - 48], 0
	jmp .L13ed58
.L13ecca:
	push 4
	pop rax
	mov rsi, qword ptr [rbp - 96]
.L13ecd1:
	vmovss xmm0, dword ptr [rbp - 120]
.L13ecd6:
	test ebx, ebx
	jle .L13ecde
	xor ecx, ecx
	jmp .L13ed58
.L13ecde:
	mov ebx, dword ptr [rbp - 232]
.L13ece4:
	test al, 1
	jne .L13ed0a
	vucomiss xmm0, dword ptr [rip + int_2401d4]
	ja .L13ed0a
	vaddss xmm0, xmm0, dword ptr [rip + int_240764]
	mov cl, 1
	test eax, eax
	jne .L13ed58
	vucomiss xmm0, dword ptr [rbp - 288]
	jbe .L13ed58
.L13ed0a:
	mov r12, rsi
	mov rsi, qword ptr [rbp - 80]
	mov rdi, r15
	mov eax, GAME_CODE_302FFA0
	vzeroupper
	call rax
	mov rax, qword ptr [rip + online_message_queue]
	mov rcx, qword ptr [rbp - 144]
	mov r13, qword ptr [rbp - 104]
	dec ebx
	inc dword ptr [rax + 5652]
	mov eax, dword ptr [rcx + 8]
	dec eax
	mov dword ptr [rcx + 8], eax
	imul rax, rax, 12
	mov ecx, dword ptr [r14 + rax + 8]
	mov dword ptr [r12 + 8], ecx
	mov rax, qword ptr [r14 + rax]
	mov qword ptr [r12], rax
	jmp .L13edb2
.L13ed58:
	mov eax, dword ptr [rsi + 8]
	mov rdx, qword ptr [rbp - 216]
	mov dword ptr [rbp - 504], eax
	mov rax, qword ptr [rsi]
	mov qword ptr [rbp - 512], rax
	mov eax, dword ptr [r14 + rdx + 8]
	mov dword ptr [rsi + 8], eax
	mov rax, qword ptr [r14 + rdx]
	mov qword ptr [rsi], rax
	mov eax, dword ptr [rbp - 504]
	mov dword ptr [r14 + rdx + 8], eax
	mov rax, qword ptr [rbp - 512]
	mov qword ptr [r14 + rdx], rax
	test cl, cl
	je .L13edb9
.L13ed9b:
	inc dword ptr [rbp - 296]
	mov r13, qword ptr [rbp - 104]
	mov r14, qword ptr [rbp - 256]
	mov ebx, dword ptr [rbp - 232]
.L13edb2:
	inc ebx
	jmp .L13e932
.L13edb9:
	mov eax, r13d
	mov r14, qword ptr [rbp - 160]
	add rdx, qword ptr [rbp - 256]
	mov esi, dword ptr [rbp - 264]
	imul rbx, rax, 40
	mov byte ptr [rbp + rax - 1152], 1
	lea r12, [r14 + rbx]
	mov qword ptr [rbp - 216], rdx
	mov rdi, r12
	vzeroupper
	call decode_time_offset_value
	mov rcx, qword ptr [rbp - 80]
	lea rax, [r14 + rbx + 32]
	mov r13d, 144
	xor r14d, r14d
	vmovss dword ptr [rbp - 248], xmm0
	mov qword ptr [rbp - 272], r12
.L13ee13:
	cmp r14, 15
	je .L13f0b0
	cmp byte ptr [rcx + r13 + 125], 0
	je .L13f09d
	mov rbx, qword ptr [rcx + r13 + 136]
	mov qword ptr [rbp - 96], rax
	mov rdi, rbx
	call is_valid_pointer
	vmovss xmm1, dword ptr [rip + int_23fd10]
	mov rcx, qword ptr [rbp - 80]
	test eax, eax
	mov rax, qword ptr [rbp - 96]
	je .L13f09d
	vmovss xmm0, dword ptr [rcx + r13 + 60]
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm0, xmm2
	vmovaps xmm0, xmm1
	jb .L13ee75
	vdivss xmm0, xmm1, dword ptr [rcx + r13 + 80]
	vsubss xmm0, xmm1, xmm0
.L13ee75:
	vmovss xmm1, dword ptr [rcx + r13]
	movzx eax, byte ptr [rax]
	mov edi, dword ptr [rbp - 48]
	vmovss dword ptr [rbp - 56], xmm1
	vcvtsi2ss xmm1, xmm15, eax
	vdivss xmm1, xmm1, dword ptr [rip + int_23fc14]
	call step_toward_value
	mov rax, qword ptr [rbp - 80]
	vmovss dword ptr [rbp - 120], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovss xmm1, dword ptr [rax + r13 + 48]
	vucomiss xmm1, xmm0
	jb .L13eec0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vdivss xmm0, xmm0, dword ptr [rax + r13 + 68]
.L13eec0:
	mov rax, qword ptr [rbp - 96]
	mov r12d, dword ptr [rbp - 48]
	movzx eax, byte ptr [rax + 3]
	mov edi, r12d
	vcvtsi2ss xmm1, xmm15, eax
	vdivss xmm1, xmm1, dword ptr [rip + int_24066c]
	call step_toward_value
	mov rcx, qword ptr [rbp - 80]
	xor eax, eax
	vmovaps xmm3, xmm0
	mov byte ptr [rcx + r13 + 128], al
	mov byte ptr [rcx + r13 + 126], al
	mov dword ptr [rcx + r13 + 96], 3212836864
	test r12d, r12d
	je .L13ef8e
	mov r12, qword ptr [rbp - 272]
	movzx eax, word ptr [r12 + 22]
	test eax, eax
	je .L13efc8
	vmovss xmm0, dword ptr [rbx + 112]
	vmovss xmm1, dword ptr [rbx + 116]
	shrx ecx, eax, r14d
	and ecx, 7
	vcvtsi2ss xmm2, xmm15, ecx
	vsubss xmm1, xmm1, xmm0
	mov rcx, qword ptr [rbp - 80]
	vmulss xmm1, xmm1, xmm2
	vdivss xmm1, xmm1, dword ptr [rip + int_24066c]
	vaddss xmm0, xmm0, xmm1
	vmovss dword ptr [rcx + r13 + 92], xmm0
	lea ecx, [r14 + 3]
	vmovss xmm0, dword ptr [rbx + 120]
	vmovss xmm1, dword ptr [rbx + 124]
	shrx eax, eax, ecx
	mov rcx, qword ptr [rbp - 80]
	and eax, 3
	vcvtsi2ss xmm2, xmm15, eax
	vsubss xmm1, xmm1, xmm0
	vmulss xmm1, xmm1, xmm2
	vdivss xmm1, xmm1, dword ptr [rip + int_2407dc]
	vaddss xmm0, xmm0, xmm1
	vmovss dword ptr [rcx + r13 + 112], xmm0
	jmp .L13efc8
.L13ef8e:
	mov r12, qword ptr [rbp - 272]
	vmovss xmm0, dword ptr [rbp - 56]
	xor ecx, ecx
	lea rdx, [rip + online_look_data_243128]
	vsubss xmm0, xmm0, dword ptr [rbp - 248]
	mov al, byte ptr [r12 + 30]
	vandps xmm0, xmm0, xmmword ptr [rbp - 336]
	test al, al
	sete cl
	vucomiss xmm0, dword ptr [rdx + 4*rcx]
	mov rcx, qword ptr [rbp - 80]
	jbe .L13efee
.L13efc8:
	vmovss xmm0, dword ptr [rbp - 248]
	lea rdi, [rcx + r13]
	mov eax, GAME_CODE_2BD4550
	vmovss dword ptr [rbp - 56], xmm3
	call rax
	vmovss xmm3, dword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 80]
	mov al, byte ptr [r12 + 30]
.L13efee:
	vucomiss xmm3, dword ptr [rip + int_240a60]
	mov byte ptr [rcx + r13 + 124], al
	ja .L13f00f
	vmovss xmm0, dword ptr [rip + int_2404f4]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	jmp .L13f01b
.L13f00f:
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vdivss xmm0, xmm2, xmm3
.L13f01b:
	vmovss xmm4, dword ptr [rbp - 120]
	vmovss xmm1, dword ptr [rip + int_2403f0]
	mov rax, qword ptr [rbp - 96]
	vucomiss xmm1, xmm4
	vmovaps xmm1, xmm2
	ja .L13f051
	vmovss xmm1, dword ptr [rip + int_240a60]
	vcmpltss xmm1, xmm1, xmm3
	vmovss xmm3, dword ptr [rip + int_23ffc8]
	vblendvps xmm1, xmm3, xmm2, xmm1
.L13f051:
	vmovss dword ptr [rcx + r13 + 48], xmm1
	mov dword ptr [rcx + r13 + 4], 1065353216
	vmovss dword ptr [rcx + r13 + 68], xmm0
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	vcmpltss xmm0, xmm4, dword ptr [rip + int_2403f0]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss dword ptr [rcx + r13 + 60], xmm0
	ja .L13f08e
	vmovaps xmm0, xmm1
	jmp .L13f096
.L13f08e:
	vsubss xmm0, xmm2, xmm4
	vdivss xmm0, xmm2, xmm0
.L13f096:
	vmovss dword ptr [rcx + r13 + 80], xmm0
.L13f09d:
	add r13, 144
	inc rax
	add r14, 5
	jmp .L13ee13
.L13f0b0:
	vmovss xmm0, dword ptr [GAME_EBC53A4]
	movzx eax, byte ptr [r12 + 31]
	cmp dword ptr [rbp - 48], 0
	mov rsi, qword ptr [rbp - 216]
	vsubss xmm1, xmm0, dword ptr [rbp - 248]
	vcvtsi2ss xmm2, xmm15, eax
	vdivss xmm2, xmm2, dword ptr [rip + int_2403d8]
	vmovss xmm0, dword ptr [rcx + 656]
	mov eax, dword ptr [rbp - 220]
	vsubss xmm1, xmm1, xmm0
	vmovss dword ptr [rcx + 116], xmm2
	mov ecx, dword ptr [rbp - 196]
	jne .L13f11b
	cmp byte ptr [r12 + 30], 0
	vxorps xmm2, xmm2, xmm2
	jne .L13f11f
	vandps xmm3, xmm1, xmmword ptr [rbp - 336]
	vucomiss xmm3, dword ptr [rip + int_240778]
	jbe .L13f11f
.L13f11b:
	vmovaps xmm2, xmm1
.L13f11f:
	mov rdx, qword ptr [rbp - 80]
	vaddss xmm0, xmm0, xmm2
	or byte ptr [rdx + 128], -128
	vmovss dword ptr [rdx + 656], xmm0
	cmp eax, ecx
	jne .L13f14a
	mov al, byte ptr [r12 + 38]
	cmp byte ptr [rsi + 8], al
	je .L13ed9b
	jmp .L13f14f
.L13f14a:
	mov al, byte ptr [r12 + 38]
.L13f14f:
	movzx ebx, al
	xor r14d, r14d
	mov byte ptr [rsi + 8], al
.L13f158:
	cmp r14d, 2
	je .L13ed9b
	mov eax, dword ptr [r15 + 5120]
	cmp eax, 64
	push 64
	pop rcx
	cmovae eax, ecx
	xor r13d, r13d
	imul r12, rax, 40
.L13f179:
	cmp r12, r13
	je .L13f1ad
	vxorps xmm0, xmm0, xmm0
	test r14d, r14d
	jne .L13f1a0
	lea rdi, [r15 + r13]
	call map_state_to_code
	vxorps xmm0, xmm0, xmm0
	test eax, ebx
	je .L13f1a0
	vmovss xmm0, dword ptr [rip + int_2408bc]
.L13f1a0:
	vmovss dword ptr [r15 + r13 + 28], xmm0
	add r13, 40
	jmp .L13f179
.L13f1ad:
	test r14d, r14d
	jne .L13f1d3
	mov r12, qword ptr [rbp - 80]
	mov rdi, r15
	mov eax, GAME_CODE_2BDC5B0
	mov rsi, r12
	call rax
	mov rdi, r15
	mov rsi, r12
	push 1
	pop rdx
	mov eax, GAME_CODE_2BD63C0
	call rax
.L13f1d3:
	inc r14d
	jmp .L13f158
.L13f1d8:
	mov rax, qword ptr [rbp - 144]
	mov ecx, dword ptr [rbp - 296]
	mov dword ptr [rax + 8], ecx
	movzx eax, word ptr [GAME_D18FAA6]
	cmp ax, 512
	jne .L13f2ab
	test dword ptr [rip + game_blocking_state_flags], 8
	jne .L13f2ab
	mov r14, qword ptr [rbp - 160]
	xor r15d, r15d
	lea rbx, [rbp - 512]
	mov r12d, GAME_CODE_8556CB0
.L13f221:
	mov rax, qword ptr [rbp - 240]
	movsxd rax, dword ptr [rax + 6300]
	cmp r15, rax
	jge .L13f2ab
	cmp byte ptr [rbp + r15 - 1152], 0
	jne .L13f29f
	mov rax, qword ptr [rbp - 144]
	cmp byte ptr [rax + r15 + 520], 4
	jb .L13f25d
	test dword ptr [rip + menu_frame_counter], 504
	jne .L13f29f
.L13f25d:
	mov rdi, r14
	mov rsi, rbx
	call expand_vehicle_state_record
	test eax, eax
	je .L13f29f
	mov rax, qword ptr [rbp - 144]
	mov rdi, qword ptr [rbp - 128]
	vxorps xmm0, xmm0, xmm0
	mov rsi, rbx
	inc byte ptr [rax + r15 + 520]
	mov rax, qword ptr [rip + online_message_queue]
	inc dword ptr [rax + 5648]
	mov edx, dword ptr [r14]
	cmp edx, 1
	adc edx, 0
	call r12
.L13f29f:
	inc r15
	add r14, 40
	jmp .L13f221
.L13f2ab:
	mov r15d, dword ptr [rbp - 176]
	mov r12, qword ptr [rbp - 144]
	test r15d, r15d
	je .L13f34f
	mov rdx, qword ptr [rbp - 240]
	mov rdi, qword ptr [rbp - 160]
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 1472]
	mov ecx, 320
	mov r14d, 5755
	lea rax, [rdx + 6244]
	vmovups ymmword ptr [rax + 24], ymm0
	vmovups ymmword ptr [rax], ymm0
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov dword ptr [rdx + 6300], r15d
	mov rdi, rax
	mov ecx, dword ptr [rbp - 180]
	mov edx, dword ptr [rbp - 264]
	mov dword ptr [r12 + 20], ecx
	add r14, qword ptr [rip + online_message_queue]
	movzx ebx, byte ptr [r12]
	mov rsi, r14
	vzeroupper
	call encode_animation_state
	mov edi, 130
	mov esi, ebx
	mov rdx, r14
	mov ecx, eax
	call send_data_if_connected
	mov rcx, qword ptr [rip + online_message_queue]
	test eax, eax
	cmove r15d, eax
	add dword ptr [rcx + 5656], r15d
.L13f34f:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	mov byte ptr [r12 + 1], 0
	call rax
	call get_monotonic_time_us
.L13f366:
	mov r15, qword ptr [rbp - 128]
	mov ebx, dword ptr [r13 + 16]
	mov eax, GAME_CODE_18563B0
	mov edi, dword ptr [r15 + 156]
	call rax
	mov edi, dword ptr [r15 + 156]
	mov r14, rax
	mov eax, GAME_CODE_9875E0
	call rax
	mov r15, rax
	cmp ebx, 250
	jb .L13f3a2
	vmovss xmm0, dword ptr [rip + int_23fd10]
	jmp .L13f3ae
.L13f3a2:
	vcvtsi2ss xmm0, xmm15, ebx
	vdivss xmm0, xmm0, dword ptr [rip + int_2405f0]
.L13f3ae:
	mov rax, qword ptr [rbp - 144]
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	xor r12d, r12d
	lea rbx, [rip + data_2727e4]
	vmovss dword ptr [rbp - 96], xmm0
	mov dword ptr [rbp - 48], 0
	mov r13b, byte ptr [rax + 2]
	vmovaps xmmword ptr [rbp - 80], xmm1
.L13f3dd:
	cmp r12, 23
	je .L13f4c3
	mov rdi, r14
	mov rsi, r15
	mov edx, r12d
	call get_data_offset_by_kind
	movsx ecx, byte ptr [rbx]
	mov rsi, qword ptr [rbp - 144]
	movzx edx, byte ptr [rbx - 1]
	vcvtsi2ss xmm0, xmm15, ecx
	movzx ecx, word ptr [rsi + 2*r12 + 2188]
	vcvtsi2ss xmm1, xmm15, ecx
	vcvtsi2ss xmm2, xmm15, edx
	vdivss xmm1, xmm1, xmm2
	vaddss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rsi + 4*r12 + 2236]
	vsubss xmm2, xmm0, xmm1
	vandps xmm3, xmm2, xmmword ptr [rbp - 80]
	vcmpltss xmm3, xmm3, dword ptr [rip + int_23fd28]
	test r13b, r13b
	je .L13f44d
	vfmadd132ss xmm2, xmm1, dword ptr [rbp - 96]
	vblendvps xmm0, xmm2, xmm0, xmm3
.L13f44d:
	mov rdx, qword ptr [rbp - 144]
	vmovss dword ptr [rdx + 4*r12 + 2236], xmm0
	cmp r12, 10
	jb .L13f47a
	mov edx, 6717438
	bt rdx, r12
	jae .L13f47a
	xor edx, edx
	test cx, cx
	setne dl
	or dword ptr [rbp - 48], edx
.L13f47a:
	test rax, rax
	je .L13f4b7
	vmovss xmm1, dword ptr [rax]
	vmovss xmm2, dword ptr [rip + int_2407f0]
	vsubss xmm1, xmm1, xmm0
	vandps xmm1, xmm1, xmmword ptr [rbp - 80]
	vucomiss xmm2, xmm1
	ja .L13f4b7
	cmp r12, 9
	jne .L13f4b3
	vmovss dword ptr [r15 + 2420], xmm0
	and dword ptr [r15 + 2424], 0
	jmp .L13f4b7
.L13f4b3:
	vmovss dword ptr [rax], xmm0
.L13f4b7:
	inc r12
	add rbx, 6
	jmp .L13f3dd
.L13f4c3:
	mov rax, qword ptr [rbp - 144]
	mov r13, qword ptr [rbp - 104]
	mov byte ptr [rax + 2], 1
	test r14, r14
	je .L13f50d
	cmp dword ptr [rbp - 48], 0
	mov al, 1
	mov byte ptr [r14 + 200], al
	mov byte ptr [r14 + 656], al
	mov byte ptr [r14 + 472], al
	je .L13f50d
	mov rax, qword ptr [rbp - 144]
	or byte ptr [r14 + 176], 3
	mov eax, dword ptr [rax + 12]
	mov dword ptr [r14 + 668], eax
.L13f50d:
	lea rax, [rip + aBodyProps]
	mov qword ptr [rip + online_current_step_name], rax
	cmp qword ptr [rip + remote_attachment_table], 0
	je .L14054a
	push 1
	pop r15
	mov esi, r15d
	mov rdi, qword ptr [rbp - 112]
	call find_remote_prop_record
	mov qword ptr [rbp - 176], rax
	test rax, rax
	je .L14054a
	cmp dword ptr [rbp - 164], 0
	mov rbx, qword ptr [rbp - 176]
	jne .L13f563
	mov rdi, qword ptr [rbx + 8]
	cmp rdi, qword ptr [rbp - 128]
	je .L13f5ad
.L13f563:
	mov rdi, rbx
	call release_all_remote_props
	mov rdi, qword ptr [rbp - 128]
	mov rcx, qword ptr [rbp - 192]
	mov qword ptr [rbx + 8], rdi
	mov rax, qword ptr [rcx]
	mov qword ptr [rbx + 16], rax
	mov rax, qword ptr [rcx + 8]
	mov qword ptr [rbx + 24], rax
	mov byte ptr [rbx + 1576], 0
	and dword ptr [rbx + 1560], 0
	mov byte ptr [rbx + 1574], 1
	and dword ptr [rbx + 1568], 0
	and word ptr [rbx + 1572], 0
.L13f5ad:
	cmp byte ptr [rbx + 1], 0
	je .L14054a
	cmp byte ptr [rbx + 1574], 0
	mov qword ptr [rbp - 56], rbx
	je .L13f5d0
	mov dword ptr [rbp - 200], 0
	jmp .L13f5f0
.L13f5d0:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov ecx, dword ptr [rbp - 148]
	and cl, 7
	movzx ecx, cl
	and eax, 7
	cmp eax, ecx
	setne al
	mov dword ptr [rbp - 200], eax
.L13f5f0:
	mov rcx, qword ptr [rbp - 56]
	mov edx, dword ptr [r13 + 8]
	cmp byte ptr [rcx + 1575], 0
	je .L13f60d
	lea eax, [rdx + 500]
	mov dword ptr [rcx + 1560], eax
.L13f60d:
	and word ptr [rcx + 1574], 0
	cmp byte ptr [rbp - 200], 0
	mov qword ptr [rbp - 144], rdx
	je .L13f631
	mov r14d, dword ptr [rcx + 1632]
	jmp .L13f705
.L13f631:
	xor esi, esi
	call get_entity_drawable_part
	mov rcx, qword ptr [rbp - 176]
	mov r13, rax
	lea rax, [rcx + 32]
	mov qword ptr [rbp - 96], rax
	push -24
	pop rbx
	xor r14d, r14d
.L13f650:
	test r13, r13
	je .L13f6fa
	test ebx, ebx
	je .L13f6fa
	mov edi, GAME_CODE_417710
	mov rsi, r13
	call get_entity_component_checked
	cmp byte ptr [r13 + 48], 4
	mov r12, rax
	sete al
	test r12, r12
	setne cl
	and cl, al
	cmp cl, 1
	jne .L13f6e5
	mov rdi, r13
	call get_ped_task_data
	test rax, rax
	jne .L13f6e5
	mov rdi, r13
	call is_entity_in_remote_attachments
	test eax, eax
	jne .L13f6e5
	mov rdi, r13
	call get_entity_model_hash
	mov qword ptr [rbp - 80], rax
	mov rax, qword ptr [rbp - 56]
	movsx esi, word ptr [r12 + 328]
	mov rdi, qword ptr [rax + 8]
	call get_clip_hash_by_index
	mov rdi, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 80]
	mov edx, eax
	mov ecx, r14d
	call find_unused_matching_prop
	test eax, eax
	shlx eax, r15d, eax
	mov ecx, 0
	cmovs eax, ecx
	or r14d, eax
.L13f6e5:
	mov rdi, r13
	mov esi, r15d
	call get_entity_drawable_part
	mov r13, rax
	inc ebx
	jmp .L13f650
.L13f6fa:
	mov rax, qword ptr [rbp - 56]
	mov dword ptr [rax + 1632], r14d
.L13f705:
	mov rax, qword ptr [rbp - 176]
	xor r15d, r15d
	lea r13, [rax + 1256]
	lea rcx, [rax + 32]
	add rax, 1096
	mov qword ptr [rbp - 232], rcx
	mov qword ptr [rbp - 80], rax
	mov qword ptr [rbp - 48], r13
.L13f72f:
	cmp r15, 5
	je .L13f7c9
	mov bl, byte ptr [r13 + 52]
	test bl, bl
	je .L13f7bd
	mov rsi, qword ptr [r13 + 16]
	mov edx, dword ptr [r13 + 24]
	mov rdi, qword ptr [rbp - 232]
	mov ecx, r14d
	call find_unused_matching_prop
	test eax, eax
	js .L13f7ab
	mov r12d, eax
	cmp bl, 2
	jne .L13f7b9
	mov rdi, r13
	call get_entity_from_handle
	test rax, rax
	je .L13f7ab
	bts r14d, r12d
	cmp byte ptr [r13 + 52], 2
	jne .L13f7bd
	mov ebx, r12d
	lea rdi, [r13 + 16]
	shl rbx, 5
	add rbx, qword ptr [rbp - 80]
	mov rsi, rbx
	push 32
	pop rdx
	call memcmp
	test eax, eax
	je .L13f7bd
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r13
	mov rdx, rbx
	call attach_remote_prop
	jmp .L13f7bd
.L13f7ab:
	mov rdi, qword ptr [rbp - 56]
	mov esi, r15d
	call release_remote_prop_slot
	jmp .L13f7bd
.L13f7b9:
	bts r14d, r12d
.L13f7bd:
	inc r15
	add r13, 56
	jmp .L13f72f
.L13f7c9:
	mov rax, qword ptr [rbp - 176]
	mov rbx, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 80]
	xor r12d, r12d
	add rax, 1308
	mov qword ptr [rbp - 96], rax
.L13f7e5:
	movzx eax, byte ptr [rbx + 33]
	cmp r12, rax
	jae .L13f955
	bt r14d, r12d
	jae .L13f7fd
.L13f7f8:
	inc r12
	jmp .L13f7e5
.L13f7fd:
	mov r13, r12
	shl r13, 5
	mov rdi, qword ptr [r15 + r13]
	test rdi, rdi
	je .L13f7f8
	add r13, r15
	vzeroupper
	call is_model_large_enough
	test eax, eax
	je .L13f84a
	mov esi, dword ptr [r13 + 8]
	test esi, esi
	je .L13f830
	mov rdi, rbx
	call get_prop_bone_index
	test eax, eax
	js .L13f84a
.L13f830:
	mov rax, qword ptr [rbp - 96]
	xor ebx, ebx
.L13f836:
	cmp rbx, 5
	je .L13f85e
	cmp byte ptr [rax], 0
	je .L13f863
	inc rbx
	add rax, 56
	jmp .L13f836
.L13f84a:
	and qword ptr [r13], 0
	mov rax, qword ptr [rip + remote_attachment_table]
	inc dword ptr [rax + 72452]
	jmp .L13f7f8
.L13f85e:
	push 5
	pop rax
	mov ebx, eax
.L13f863:
	xor r15d, r15d
	lea rax, [rip + remote_prop_slots]
.L13f86d:
	cmp r15, 144
	je .L13f948
	cmp byte ptr [r15 + rax + 20], 0
	je .L13f888
	add r15, 24
	jmp .L13f86d
.L13f888:
	cmp ebx, 5
	je .L13f948
	call has_free_script_handle_slots
	test eax, eax
	je .L13f948
	mov rax, qword ptr [rbp - 56]
	lea rsi, [rbp - 1024]
	mov rdi, qword ptr [rax + 8]
	call get_entity_coords_3d
	vmovss xmm0, dword ptr [rip + int_24055c]
	lea rax, [rip + remote_prop_slots]
	lea rdi, [rbp - 1024]
	vaddss xmm0, xmm0, dword ptr [rbp - 1016]
	lea rdx, [rax + r15]
	vmovss dword ptr [rbp - 1016], xmm0
	mov rsi, qword ptr [r13]
	call probe_for_ground_or_obstacle
	test eax, eax
	lea rax, [rip + remote_prop_slots]
	js .L13f948
	mov sil, 1
	lea rcx, [rip + remote_prop_slots]
	mov rdx, qword ptr [rbp - 48]
	mov byte ptr [r15 + rax + 20], sil
	mov rax, qword ptr [rbp - 56]
	mov al, byte ptr [rax]
	mov byte ptr [r15 + rcx + 21], al
	mov rcx, qword ptr [rbp - 144]
	lea rax, [rip + remote_prop_slots]
	mov byte ptr [r15 + rax + 22], bl
	lea rax, [rip + remote_prop_slots]
	mov dword ptr [r15 + rax + 16], ecx
	mov eax, ebx
	imul rax, rax, 56
	mov byte ptr [rdx + rax + 52], sil
	vmovups ymm0, ymmword ptr [r13]
	vmovups ymmword ptr [rdx + rax + 16], ymm0
	mov dword ptr [rdx + rax + 48], ecx
.L13f948:
	mov rbx, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 80]
	jmp .L13f7f8
.L13f955:
	mov r13, qword ptr [rbp - 104]
	mov eax, dword ptr [r13 + 8]
	mov qword ptr [rbp - 208], rax
	push 2
	pop rdi
	vzeroupper
	call is_online_feature_enabled
	test eax, eax
	je .L14054a
	mov rsi, qword ptr [rbx + 8]
	mov edi, GAME_CODE_798130
	call get_entity_component_checked
	mov r15, rbx
	test rax, rax
	je .L13f99d
	mov eax, dword ptr [rax + 5484]
	mov dword ptr [rbp - 220], eax
	test al, 16
	je .L13f9dd
.L13f99d:
	mov rax, qword ptr [rbp - 176]
	lea rsi, [rax + 16]
	push 4
	pop rdx
	push 4
	pop rcx
	mov edi, NATIVE_SET_PED_WEAPON_ATTACH_POINT_VISIBILITY
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rsi, qword ptr [r15 + 8]
	mov edi, GAME_CODE_798130
	call get_entity_component_checked
	test rax, rax
	je .L13f9e9
	mov eax, dword ptr [rax + 5484]
	mov dword ptr [rbp - 220], eax
.L13f9dd:
	mov dword ptr [rbp - 180], 0
	jmp .L13f9fa
.L13f9e9:
	push -1
	pop rax
	mov dword ptr [rbp - 220], eax
	mov al, 1
	mov dword ptr [rbp - 180], eax
.L13f9fa:
	mov rax, qword ptr [rbp - 176]
	xor ebx, ebx
	xor r13d, r13d
	lea rcx, [rax + 36]
	add rax, 16
	mov qword ptr [rbp - 176], rax
	mov rax, qword ptr [rbp - 208]
	mov qword ptr [rbp - 336], rcx
	add eax, 4294966296
	mov dword ptr [rbp - 256], eax
.L13fa2e:
	cmp rbx, 6
	je .L1402ff
	mov rdi, qword ptr [r15 + 8]
	mov esi, ebx
	call resolve_entity_pool_handle
	mov rdi, rax
	mov qword ptr [rbp - 120], rax
	call get_ped_task_data
	and dword ptr [rbp - 300], 0
	mov r14, rax
	mov qword ptr [rbp - 96], rbx
	test rax, rax
	je .L13fad1
	mov rdi, r14
	lea rsi, [rbp - 300]
	xor edx, edx
	xor ecx, ecx
	call collect_clip_set_hashes
	mov rcx, qword ptr [rbp - 232]
	mov eax, dword ptr [rbp - 300]
	mov rdx, qword ptr [rbp - 336]
	xor esi, esi
	xor r8d, r8d
	movzx ecx, byte ptr [rcx]
.L13fa91:
	cmp rcx, rsi
	je .L13fabb
	cmp dword ptr [rdx + 4], eax
	jne .L13faaf
	test r8, r8
	je .L13faa8
	movzx edi, byte ptr [rdx]
	cmp rbx, rdi
	jne .L13faaf
.L13faa8:
	bts r13d, esi
	mov r8, rdx
.L13faaf:
	inc rsi
	add rdx, 176
	jmp .L13fa91
.L13fabb:
	cmp rbx, 1
	jbe .L13faef
	test r8, r8
	je .L13faf7
	cmp byte ptr [r8], 2
	setae bl
	mov eax, ebx
	jmp .L13fafe
.L13fad1:
	mov rcx, rbx
	mov al, 1
	xor r8d, r8d
	mov ebx, 0
	mov r12d, 0
	cmp rcx, 1
	ja .L13fafe
	jmp .L13fb8c
.L13faef:
	xor r12d, r12d
	jmp .L13fb8c
.L13faf7:
	xor r8d, r8d
	xor ebx, ebx
	xor eax, eax
.L13fafe:
	cmp byte ptr [rbp - 180], 0
	jne .L13fb48
	mov rcx, qword ptr [rbp - 96]
	lea rdx, [rip + online_look_data_272fb4]
	mov edi, dword ptr [rbp - 220]
	mov esi, eax
	movzx ecx, byte ptr [rcx + rdx]
	bt edi, ecx
	sbb sil, 0
	je .L13fb48
	mov rsi, qword ptr [rbp - 176]
	mov r12, r8
	movzx r8d, al
	mov edi, NATIVE_SET_PED_WEAPON_ATTACH_POINT_VISIBILITY
	push 4
	pop rdx
	xor r9d, r9d
	call call_native_int
	mov r8, r12
.L13fb48:
	mov r12b, 1
	test bl, bl
	je .L13fb8c
	mov rbx, qword ptr [rbp - 120]
	test byte ptr [rbx + 52], 1
	jne .L13fb8c
	mov edi, GAME_EAB6F10
	mov eax, GAME_CODE_401050
	mov r12, r8
	call rax
	mov rdi, rbx
	push 4
	pop rsi
	push 1
	pop rcx
	mov edx, ecx
	mov eax, GAME_CODE_2EF91E0
	call rax
	mov edi, GAME_EAB6F10
	mov eax, GAME_CODE_401000
	call rax
	mov r8, r12
	mov r12b, 1
.L13fb8c:
	mov rbx, qword ptr [rbp - 96]
	mov rax, qword ptr [rbp - 120]
	cmp qword ptr [r15 + 8*rbx + 1584], rax
	je .L13fbc7
	mov ecx, dword ptr [rbp - 256]
	mov qword ptr [r15 + 8*rbx + 1584], rax
	mov byte ptr [r15 + rbx + 1568], 0
	mov dword ptr [r15 + 4*rbx + 1536], ecx
	test r8, r8
	jne .L13fbd9
	jmp .L1402e3
.L13fbc7:
	test r8, r8
	sete al
	or al, byte ptr [rbp - 200]
	jne .L1402e3
.L13fbd9:
	lea rdx, [rbp - 1024]
	mov rdi, r14
	lea rsi, [rbp - 276]
	push 40
	pop rcx
	mov qword ptr [rbp - 144], r8
	call collect_clip_set_hashes
	mov rdx, qword ptr [rbp - 144]
	mov dword ptr [rbp - 272], eax
	mov eax, dword ptr [rbp - 276]
	cmp eax, dword ptr [rdx + 4]
	jne .L1401c6
	mov rax, qword ptr [rbp - 208]
	sub eax, dword ptr [r15 + 4*rbx + 1536]
	cmp eax, 300
	jb .L1401c6
	cmp byte ptr [r15 + rbx + 1568], 5
	ja .L1401c6
	mov qword ptr [rbp - 312], r12
	lea rax, [rdx + 16]
	xor ecx, ecx
	xor r12d, r12d
	mov dword ptr [rbp - 216], r13d
	mov qword ptr [rbp - 240], 0
	mov qword ptr [rbp - 160], rax
.L13fc67:
	movzx r13d, byte ptr [rdx + 1]
	cmp rcx, r13
	jae .L140095
	mov rax, qword ptr [rbp - 160]
	mov ebx, dword ptr [rax + 4*rcx]
	test ebx, ebx
	je .L140089
	mov esi, dword ptr [rbp - 272]
	lea rdi, [rbp - 1024]
	mov edx, ebx
	mov qword ptr [rbp - 48], rcx
	call is_value_in_list
	test eax, eax
	jne .L13fcbc
	lea rdi, [rbp - 1472]
	mov edx, ebx
	mov rsi, qword ptr [rbp - 240]
	call is_value_in_list
	test eax, eax
	je .L13fcd0
.L13fcbc:
	mov rbx, qword ptr [rbp - 96]
	mov rdx, qword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 48]
	jmp .L14008d
.L13fcd0:
	test r12, r12
	jne .L13ffd5
	mov r13d, dword ptr [rbp - 276]
	mov edi, GAME_E0EDB10
	call read_game_global_pointer
	mov rbx, rax
	test rax, rax
	je .L13fcf8
	mov r14, qword ptr [rbx + 88]
	jmp .L13fcfb
.L13fcf8:
	xor r14d, r14d
.L13fcfb:
	mov rdi, r14
	call is_valid_pointer
	mov qword ptr [rbp - 296], r14
	test eax, eax
	je .L13fd1a
	movzx eax, word ptr [rbx + 96]
	mov dword ptr [rbp - 196], eax
	jmp .L13fd24
.L13fd1a:
	mov dword ptr [rbp - 196], 0
.L13fd24:
	mov rbx, qword ptr [rbp - 96]
	mov rsi, qword ptr [rip + remote_attachment_table]
	mov eax, 52480
	xor r12d, r12d
.L13fd37:
	cmp rax, 72448
	je .L13fd53
	cmp dword ptr [rsi + rax], r13d
	lea rcx, [rsi + rax]
	cmove r12, rcx
	add rax, 208
	jmp .L13fd37
.L13fd53:
	test r12, r12
	je .L13fd69
	mov eax, dword ptr [r12 + 4]
	mov r13d, dword ptr [rbp - 216]
	jmp .L13fe20
.L13fd69:
	mov edi, r13d
	call find_record_by_hash
	mov rcx, rax
	test rax, rax
	je .L13fd7f
	mov rdi, qword ptr [rcx + 24]
	jmp .L13fd81
.L13fd7f:
	xor edi, edi
.L13fd81:
	mov rsi, qword ptr [rip + remote_attachment_table]
	mov eax, dword ptr [rsi + 72448]
	lea edx, [rax + 1]
	mov dword ptr [rsi + 72448], edx
	xor edx, edx
	push 96
	pop r8
	div r8d
	imul rdx, rdx, 208
	lea rax, [rdi - 65536]
	movabs r8, 140737488289792
	mov dword ptr [rsi + rdx + 52480], r13d
	and dword ptr [rsi + rdx + 52492], 0
	and dword ptr [rsi + rdx + 52484], 0
	cmp rax, r8
	jae .L13fde8
	movzx eax, word ptr [rcx + 32]
	cmp ax, 48
	push 48
	pop rcx
	cmovae eax, ecx
	movzx eax, ax
	jmp .L13fdea
.L13fde8:
	xor eax, eax
.L13fdea:
	mov r13d, dword ptr [rbp - 216]
	lea r12, [rsi + rdx + 52480]
	xor ecx, ecx
.L13fdfb:
	cmp rax, rcx
	je .L13fe19
	mov edx, dword ptr [rdi]
	lea r8, [rcx + 1]
	add rdi, 12
	mov dword ptr [r12 + 12], r8d
	mov dword ptr [r12 + 4*rcx + 16], edx
	mov rcx, r8
	jmp .L13fdfb
.L13fe19:
	mov dword ptr [r12 + 8], eax
	xor eax, eax
.L13fe20:
	mov ecx, dword ptr [rbp - 196]
	sub ecx, eax
	jbe .L13ffd5
	mov edx, dword ptr [rsi + 72496]
	cmp edx, dword ptr [rip + menu_frame_counter]
	je .L1402eb
	mov edx, dword ptr [rip + menu_frame_counter]
	cmp ecx, 3001
	mov dword ptr [rsi + 72496], edx
	lea edx, [rax + 3000]
	cmovb edx, dword ptr [rbp - 196]
	mov eax, eax
	mov r14, rax
	mov qword ptr [rbp - 344], rax
	mov qword ptr [rbp - 288], rdx
.L13fe72:
	cmp r14, qword ptr [rbp - 288]
	jae .L13ffb4
	mov rcx, qword ptr [rbp - 296]
	imul eax, r14d, 104
	mov r15, qword ptr [rcx + rax + 8]
	mov rdi, r15
	call is_valid_pointer
	mov rdx, r14
	test eax, eax
	je .L13feac
	mov rax, qword ptr [r15 + 24]
	mov rbx, qword ptr [r15 + 40]
	mov qword ptr [rbp - 80], rax
	jmp .L13feb6
.L13feac:
	xor ebx, ebx
	mov qword ptr [rbp - 80], 0
.L13feb6:
	lea rax, [rbx - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L13fee1
	movzx eax, word ptr [r15 + 48]
	cmp ax, 16
	push 16
	pop rcx
	cmovae eax, ecx
	movzx r14d, ax
	jmp .L13fee4
.L13fee1:
	xor r14d, r14d
.L13fee4:
	mov rax, qword ptr [rbp - 80]
	movabs rcx, 140737488289792
	mov qword ptr [rbp - 248], rdx
	add rax, -65536
	cmp rax, rcx
	jae .L13ff12
	movzx eax, word ptr [r15 + 32]
	mov qword ptr [rbp - 264], rax
	jmp .L13ff1d
.L13ff12:
	mov qword ptr [rbp - 264], 0
.L13ff1d:
	xor r13d, r13d
	xor r15d, r15d
.L13ff23:
	cmp r14, r15
	je .L13ff43
	mov esi, dword ptr [r12 + 8]
	mov edx, dword ptr [rbx + 4*r15]
	lea rdi, [r12 + 16]
	call is_value_in_list
	or r13d, eax
	inc r15
	jmp .L13ff23
.L13ff43:
	test r13d, r13d
	je .L13ff91
	imul r15, qword ptr [rbp - 264], 12
	xor r13d, r13d
.L13ff53:
	cmp r15, r13
	je .L13ff91
	mov ebx, dword ptr [r12 + 12]
	cmp rbx, 48
	jae .L13ff91
	mov rax, qword ptr [rbp - 80]
	lea rdi, [r12 + 16]
	mov esi, ebx
	mov r14d, dword ptr [rax + r13]
	mov edx, r14d
	call is_value_in_list
	test eax, eax
	jne .L13ff8b
	lea eax, [rbx + 1]
	mov dword ptr [r12 + 12], eax
	mov dword ptr [r12 + 4*rbx + 16], r14d
.L13ff8b:
	add r13, 12
	jmp .L13ff53
.L13ff91:
	mov r14, qword ptr [rbp - 248]
	mov r15, qword ptr [rbp - 56]
	mov r13d, dword ptr [rbp - 216]
	mov rbx, qword ptr [rbp - 96]
	inc r14
	mov dword ptr [r12 + 4], r14d
	jmp .L13fe72
.L13ffb4:
	mov rax, qword ptr [rbp - 288]
	mov rcx, qword ptr [rbp - 344]
	cmp rcx, rax
	cmova rax, rcx
	cmp dword ptr [rbp - 196], eax
	ja .L1402eb
.L13ffd5:
	mov rax, qword ptr [rbp - 160]
	mov rcx, qword ptr [rbp - 48]
	mov edi, dword ptr [rax + 4*rcx]
	call find_record_by_hash
	test rax, rax
	je .L13fff3
	mov r14, qword ptr [rax + 40]
	jmp .L13fff6
.L13fff3:
	xor r14d, r14d
.L13fff6:
	lea rcx, [r14 - 65536]
	movabs rdx, 140737488289792
	cmp rcx, rdx
	mov rdx, qword ptr [rbp - 144]
	jae .L140027
	movzx eax, word ptr [rax + 48]
	cmp ax, 16
	push 16
	pop rcx
	cmovae eax, ecx
	movzx r15d, ax
	jmp .L14002a
.L140027:
	xor r15d, r15d
.L14002a:
	mov rcx, qword ptr [rbp - 48]
	lea rbx, [r12 + 16]
	xor r13d, r13d
.L140036:
	cmp r15, r13
	je .L140085
	mov esi, dword ptr [r12 + 12]
	mov edx, dword ptr [r14 + 4*r13]
	mov rdi, rbx
	call is_value_in_list
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 144]
	inc r13
	test eax, eax
	je .L140036
	mov rax, qword ptr [rbp - 160]
	mov rsi, qword ptr [rbp - 240]
	mov eax, dword ptr [rax + 4*rcx]
	mov ecx, esi
	inc esi
	mov qword ptr [rbp - 240], rsi
	mov dword ptr [rbp + 4*rcx - 1472], eax
	mov rcx, qword ptr [rbp - 48]
.L140085:
	mov r15, qword ptr [rbp - 56]
.L140089:
	mov rbx, qword ptr [rbp - 96]
.L14008d:
	inc rcx
	jmp .L13fc67
.L140095:
	mov r15d, dword ptr [rbp - 272]
	xor r14d, r14d
	xor r12d, r12d
.L1400a2:
	cmp r15, r12
	je .L1400fa
	mov ebx, dword ptr [rbp + 4*r12 - 1024]
	test ebx, ebx
	je .L1400f1
	mov rdi, qword ptr [rbp - 160]
	mov esi, r13d
	mov edx, ebx
	call is_value_in_list
	test eax, eax
	jne .L1400ea
	lea rdi, [rbp - 512]
	mov esi, r14d
	mov edx, ebx
	call is_value_in_list
	test eax, eax
	jne .L1400ea
	mov eax, r14d
	inc r14d
	mov dword ptr [rbp + 4*rax - 512], ebx
.L1400ea:
	mov rdx, qword ptr [rbp - 144]
.L1400f1:
	mov rbx, qword ptr [rbp - 96]
	inc r12
	jmp .L1400a2
.L1400fa:
	mov r12, qword ptr [rbp - 240]
	mov eax, r14d
	or eax, r12d
	je .L1401ab
	mov rdi, qword ptr [rbp - 120]
	lea rbx, [rbp - 1152]
	mov rsi, rbx
	call get_entity_script_handle
	mov r15, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 208]
	mov rcx, qword ptr [rbp - 96]
	mov edi, NATIVE_REMOVE_WEAPON_OBJECT_COMPONENTS
	mov rsi, rbx
	lea rdx, [rbp - 512]
	mov dword ptr [r15 + 4*rcx + 1536], eax
	mov rax, qword ptr [rbp - 96]
	mov ecx, r14d
	inc byte ptr [r15 + rax + 1568]
	mov rax, qword ptr [rip + remote_attachment_table]
	inc dword ptr [rax + 72464]
	call call_native_with_list
	mov rsi, rbx
	mov rbx, qword ptr [rbp - 96]
	mov edi, NATIVE_ADD_WEAPON_OBJECT_COMPONENTS
	lea rdx, [rbp - 1472]
	mov ecx, r12d
	call call_native_with_list
	movzx esi, byte ptr [r15]
	mov edx, dword ptr [rbp - 276]
	lea rdi, [rip + aRvPropsDSXInSl]
	mov ecx, ebx
	mov r8d, r12d
	mov r9d, r14d
	xor eax, eax
	call write_log_line
	mov rdx, qword ptr [rbp - 144]
	jmp .L1401b8
.L1401ab:
	mov r15, qword ptr [rbp - 56]
	mov byte ptr [r15 + rbx + 1568], 0
.L1401b8:
	mov r13d, dword ptr [rbp - 216]
.L1401bf:
	mov r12, qword ptr [rbp - 312]
.L1401c6:
	test r12b, r12b
	je .L140290
	cmp byte ptr [rdx], 2
	jb .L1402e3
	mov rsi, qword ptr [rbp - 120]
	mov edi, GAME_CODE_417710
	call get_entity_component_checked
	mov rcx, qword ptr [rbp - 144]
	test rax, rax
	je .L1402e3
	mov r14, rax
	mov rax, qword ptr [rax + 16]
	cmp rax, qword ptr [r15 + 8]
	jne .L1402e3
	mov esi, dword ptr [rcx + 8]
	mov rdi, r15
	mov rbx, rcx
	call get_prop_bone_index
	and dword ptr [rbp - 1024], 0
	mov ebx, dword ptr [rbx + 12]
	mov dword ptr [rbp - 1472], ebx
	cmp eax, 32766
	ja .L140240
	movsx ecx, word ptr [r14 + 328]
	cmp eax, ecx
	je .L140240
	mov word ptr [r14 + 328], ax
.L140240:
	movsx esi, word ptr [r14 + 330]
	mov rdi, qword ptr [rbp - 120]
	lea rdx, [rbp - 1024]
	xor ecx, ecx
	call get_clip_by_flat_index
	test ebx, ebx
	je .L14028a
	cmp dword ptr [rbp - 1024], ebx
	je .L14028a
	mov rdi, qword ptr [rbp - 120]
	xor esi, esi
	lea rdx, [rbp - 1472]
	push 1
	pop rcx
	call get_clip_by_flat_index
	cmp eax, 32766
	ja .L14028a
	mov word ptr [r14 + 330], ax
.L14028a:
	mov rbx, qword ptr [rbp - 96]
	jmp .L1402e3
.L140290:
	cmp rbx, 1
	ja .L1402e3
	mov rdi, qword ptr [rbp - 120]
	call is_entity_native_flag_set
	mov rdx, qword ptr [rbp - 144]
	movzx ecx, byte ptr [rdx + 2]
	cmp eax, ecx
	je .L1402e3
	mov rdi, qword ptr [rbp - 120]
	lea rbx, [rbp - 1024]
	mov r14, rdx
	mov rsi, rbx
	call get_entity_script_handle
	mov rsi, rbx
	mov rbx, qword ptr [rbp - 96]
	movzx ecx, byte ptr [r14 + 2]
	mov edi, NATIVE_SET_FLASHLIGHT_ON_WEAPON_OBJECT
	push 3
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L1402e3:
	inc rbx
	jmp .L13fa2e
.L1402eb:
	mov rdx, qword ptr [rbp - 144]
	mov byte ptr [r15 + 1574], 1
	jmp .L1401bf
.L1402ff:
	mov dword ptr [rbp - 216], r13d
	mov rax, qword ptr [rbp - 208]
	cmp eax, dword ptr [r15 + 1560]
	js .L140546
	mov rdi, qword ptr [rbp - 176]
	call get_ped_weapon_inventory
	mov qword ptr [rbp - 80], rax
	test rax, rax
	je .L140546
	mov rax, qword ptr [rbp - 208]
	mov rbx, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 80]
	add eax, 1000
	mov dword ptr [rbx + 1560], eax
	mov r14, qword ptr [r15 + 952]
	and dword ptr [rbp - 1024], 0
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L14043a
	mov eax, dword ptr [r15 + 948]
	mov rcx, qword ptr [rbp - 320]
	cmp eax, 64
	cmovb ecx, eax
	xor r13d, r13d
	xor r15d, r15d
	mov qword ptr [rbp - 320], rcx
.L14038c:
	cmp qword ptr [rbp - 320], r15
	je .L140434
	cmp r13d, 15
	jg .L140434
	mov r12, qword ptr [r14 + 8*r15]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L14042c
	cmp qword ptr [r12 + 72], GAME_A7685F0
	jne .L14042c
	cmp dword ptr [r12 + 92], 0
	jne .L14042c
	mov rdi, r12
	call get_item_hash
	mov edi, eax
	mov ebx, eax
	call is_known_weapon_hash
	test eax, eax
	je .L14042c
	movsxd rax, r13d
	mov dword ptr [rbp + 4*rax - 872], ebx
	movsxd rbx, dword ptr [rbp - 1024]
	mov edi, dword ptr [rbp + 4*rbx - 872]
	call is_weapon_hash_usable
	mov byte ptr [rbp + rbx - 888], al
	mov eax, dword ptr [r12 + 80]
	movsxd rcx, dword ptr [rbp - 1024]
	mov dword ptr [rbp + 4*rcx - 808], eax
	movsxd rax, dword ptr [rbp - 1024]
	lea r13d, [rax + 1]
	mov dword ptr [rbp - 1024], r13d
	mov qword ptr [rbp + 8*rax - 1016], r12
.L14042c:
	inc r15
	jmp .L14038c
.L140434:
	mov rbx, qword ptr [rbp - 56]
	jmp .L14043d
.L14043a:
	xor r13d, r13d
.L14043d:
	lea r12, [rbp - 872]
	lea r14, [rbp - 888]
	push 1
	pop r15
.L14044f:
	cmp r15d, 4
	je .L1404a4
	mov r9, qword ptr [rbp - 232]
	mov rdi, r12
	mov rsi, r14
	mov edx, r13d
	mov ecx, r15d
	xor r8d, r8d
	call pick_prop_to_remove
	inc r15d
	test eax, eax
	js .L14044f
	lea rcx, [rip + aOneTooMany]
.L14047e:
	lea rsi, [rbp - 1024]
	mov rdi, rbx
	mov edx, eax
.L14048a:
	call drop_remote_body_prop
	mov rax, qword ptr [rbp - 208]
	add eax, 100
	mov dword ptr [rbx + 1560], eax
	jmp .L140546
.L1404a4:
	mov rax, qword ptr [rbp - 232]
	mov ecx, dword ptr [rbp - 1024]
	xor r13d, r13d
	movzx edx, byte ptr [rax]
	mov eax, ecx
	mov dword ptr [rbp - 144], ecx
	sar eax, 31
	andn r15d, eax, ecx
.L1404c7:
	cmp r13, rdx
	je .L140546
	mov eax, dword ptr [rbp - 216]
	bt eax, r13d
	jae .L1404dd
.L1404d8:
	inc r13
	jmp .L1404c7
.L1404dd:
	imul rbx, r13, 176
	add rbx, qword ptr [rbp - 336]
	mov r14, rdx
	mov r12d, dword ptr [rbx + 4]
	mov edi, r12d
	call is_known_weapon_hash
	mov rdx, r14
	lea r14, [rbp - 888]
	test eax, eax
	je .L1404d8
	mov qword ptr [rbp - 96], rbx
	xor ebx, ebx
.L14050e:
	cmp r15, rbx
	je .L14052d
	cmp dword ptr [rbp + 4*rbx - 872], r12d
	je .L140522
	inc rbx
	jmp .L14050e
.L140522:
	mov rax, qword ptr [rbp - 96]
	cmp byte ptr [rax], 2
	jae .L140530
	jmp .L1404d8
.L14052d:
	mov ebx, r15d
.L140530:
	mov rax, qword ptr [rbp - 56]
	movzx r13d, byte ptr [rax + 1576]
	cmp r13d, 11
	jbe .L140f8b
.L140546:
	mov r13, qword ptr [rbp - 104]
.L14054a:
	lea rax, [rip + aBodyFight]
	mov qword ptr [rip + online_current_step_name], rax
	cmp qword ptr [rip + online_control_state], 0
	je .L1411bd
	push 1
	pop rsi
	mov rdi, qword ptr [rbp - 112]
	call find_player_vehicle_record
	test eax, eax
	js .L1411bd
	mov eax, eax
	mov rcx, qword ptr [rip + online_control_state]
	mov edx, dword ptr [r13 + 8]
	imul rax, rax, 176
	cmp dword ptr [rbp - 164], 0
	mov dword ptr [rbp - 80], edx
	lea r15, [rcx + rax]
	mov dword ptr [rcx + rax + 4], edx
	je .L14063b
	and dword ptr [r15 + 88], 0
	mov rdi, qword ptr [rbp - 192]
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [r15 + 72], xmm0
	mov byte ptr [r15 + 1], 0
	call apply_fight_style
	xor r12d, r12d
	lea r13, [rip + online_look_data_273012]
	push 4
	pop rbx
	push 1
	pop r14
.L1405d7:
	cmp r12, 6
	je .L140601
	movzx ecx, word ptr [r12 + r13]
	mov rsi, qword ptr [rbp - 192]
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	mov edx, ebx
	mov r8, r14
	xor r9d, r9d
	call call_native_int
	add r12, 2
	jmp .L1405d7
.L140601:
	xor r14d, r14d
	lea r12, [rip + online_look_data_273008]
	push 3
	pop rbx
	mov r13, qword ptr [rbp - 104]
.L140612:
	cmp r14, 9
	je .L14063b
	movzx ecx, byte ptr [r14 + r12]
	mov rsi, qword ptr [rbp - 192]
	mov edi, NATIVE_SET_PED_MELEE_ACTION_DISABLE_FLAG
	mov edx, ebx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	inc r14
	jmp .L140612
.L14063b:
	mov rbx, qword ptr [rbp - 128]
	mov rdi, rbx
	call find_vehicle_motion_node
	mov rdi, rbx
	mov r14, rax
	call get_motion_node_data
	mov qword ptr [rbp - 160], rax
	test rax, rax
	je .L140666
	mov eax, dword ptr [rax + 16]
	mov dword ptr [rbp - 48], eax
	jmp .L14066d
.L140666:
	mov dword ptr [rbp - 48], 0
.L14066d:
	mov rdi, qword ptr [rbp - 128]
	lea rbx, [rbp - 1024]
	mov rsi, rbx
	call get_entity_coords_3d
	vcvtsd2ss xmm0, xmm15, qword ptr [r13 + 72]
	vmovss xmm1, dword ptr [rbx]
	vsubss xmm0, xmm1, xmm0
	vcvtsd2ss xmm2, xmm15, qword ptr [r13 + 80]
	vmovss xmm1, dword ptr [rbx + 4]
	vcvtsd2ss xmm3, xmm15, qword ptr [r13 + 88]
	vsubss xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [rbx + 8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsubss xmm2, xmm2, xmm3
	vmovss xmm3, dword ptr [rip + int_240040]
	vmovss dword ptr [rbp - 56], xmm1
	vucomiss xmm3, xmm1
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vandps xmm1, xmm2, xmm1
	jbe .L1406f9
	vmovss xmm0, dword ptr [rip + int_2401d4]
	vucomiss xmm0, xmm1
	jbe .L1406f9
	mov eax, dword ptr [rbp - 80]
	mov rcx, qword ptr [rip + online_control_state]
	cmp eax, 1
	adc eax, 0
	mov dword ptr [rcx + 5660], eax
.L1406f9:
	mov rcx, qword ptr [rbp - 160]
	mov eax, dword ptr [rbp - 48]
	vmovaps xmmword ptr [rbp - 96], xmm1
	test rcx, rcx
	je .L1407a1
	movzx ebx, word ptr [r14 + 1176]
	mov esi, dword ptr [rcx + 180]
	lea rdi, [rcx + 120]
	shl ebx, 16
	xor ebx, eax
	call is_fight_action_allowed
	test eax, eax
	setne cl
	cmp ebx, dword ptr [r15 + 152]
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L1407ab
	mov rax, qword ptr [rip + online_control_state]
	mov ecx, dword ptr [rbp - 148]
	cmp byte ptr [rax + 5640], cl
	jne .L1407ba
	mov ecx, dword ptr [r14 + 1280]
	push 3
	pop rsi
	mov edx, dword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 112]
	call send_player_event_message
	mov eax, dword ptr [rbp - 80]
	mov word ptr [r15 + 171], 257
	mov dword ptr [r15 + 156], eax
	cmp byte ptr [r15 + 88], 2
	jb .L1407ba
	mov eax, dword ptr [rbp - 80]
	mov byte ptr [r15 + 88], 0
	mov dword ptr [r15 + 136], eax
	mov dword ptr [r15 + 152], ebx
	jmp .L1407c8
.L1407a1:
	and dword ptr [r15 + 152], 0
	jmp .L1407b6
.L1407ab:
	mov dword ptr [r15 + 152], ebx
	test eax, eax
	jne .L1407c1
.L1407b6:
	xor eax, eax
	jmp .L1407d7
.L1407ba:
	mov dword ptr [r15 + 152], ebx
.L1407c1:
	mov eax, dword ptr [r15 + 156]
.L1407c8:
	mov ecx, dword ptr [rbp - 80]
	sub ecx, eax
	mov al, 1
	cmp ecx, 4001
	jb .L140856
.L1407d7:
	mov byte ptr [r15 + 171], 0
	test al, al
	jne .L140856
	cmp byte ptr [r15 + 172], 0
	je .L140856
	mov eax, dword ptr [rbp - 80]
	sub eax, dword ptr [r15 + 156]
	cmp eax, 60000
	ja .L14082b
	mov rdi, qword ptr [rbp - 128]
	call has_task_component
	test eax, eax
	je .L14082b
	push 2
	pop rdx
	mov rsi, qword ptr [rbp - 192]
	mov edi, NATIVE_GET_PED_IS_BEING_GRAPPLED
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L140856
.L14082b:
	mov byte ptr [r15 + 172], 0
	cmp byte ptr [r15 + 88], 1
	ja .L140856
	push 4
	pop rdx
	mov rsi, qword ptr [rbp - 192]
	mov edi, NATIVE_CLEAR_PED_TASKS
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L140856:
	xor eax, eax
	cmp byte ptr [r15 + 171], 0
	mov edx, dword ptr [rbp - 80]
	lea rsi, [rip + online_look_data_2433f0]
	vxorps xmm2, xmm2, xmm2
	mov qword ptr [rbp - 120], r14
	mov ecx, edx
	sete al
	sub ecx, dword ptr [r15 + 160]
	vcvtsi2ss xmm0, xmm15, rcx
	vdivss xmm0, xmm0, dword ptr [rsi + 4*rax]
	vaddss xmm0, xmm0, dword ptr [r15 + 164]
	vminss xmm1, xmm0, dword ptr [rip + int_23fd10]
	vcmpltss xmm0, xmm2, xmm0
	vandps xmm0, xmm0, xmm1
	vmovss dword ptr [r15 + 164], xmm0
	mov dword ptr [r15 + 160], edx
	cmp qword ptr [rip + motion_device_state], 0
	je .L1408e9
	xor esi, esi
	mov rdi, qword ptr [rbp - 112]
	vmovaps xmmword ptr [rbp - 144], xmm0
	call find_player_pose_buffer
	vmovaps xmm0, xmmword ptr [rbp - 144]
	test rax, rax
	je .L1408e9
	vminss xmm0, xmm0, dword ptr [rip + int_240990]
	vmovss dword ptr [rax + 32], xmm0
.L1408e9:
	vmovss xmm1, dword ptr [rbp - 56]
	vsqrtss xmm0, xmm1, xmm1
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	vcvttss2si eax, xmm0
	vcmpltss xmm0, xmm1, dword ptr [rip + int_240040]
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vcmpltss xmm1, xmm1, dword ptr [rip + int_23ff68]
	mov dword ptr [rbp - 144], eax
	vandps xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 248], xmm0
.L140927:
	cmp byte ptr [r15 + 1], 0
	je .L140b8d
	mov eax, dword ptr [rbp - 80]
	cmp eax, dword ptr [r15 + 16]
	js .L140b8d
	mov eax, dword ptr [r15 + 12]
	movzx edi, byte ptr [r13 + 53]
	mov r14d, dword ptr [r15 + 8]
	movzx r12d, byte ptr [r15 + 20]
	mov rsi, qword ptr [rbp - 112]
	mov dword ptr [rbp - 96], eax
	vzeroupper
	call can_players_interact
	mov edi, r14d
	mov ebx, eax
	call find_model_info_entry
	mov rdi, rax
	call classify_ped_for_sync
	dec byte ptr [r15 + 1]
	lea rcx, [r15 + 24]
	mov r13d, eax
	lea rax, [r15 + 8]
	vmovups ymm0, ymmword ptr [rcx]
	vmovups xmm1, xmmword ptr [rcx + 32]
	vmovups xmmword ptr [rax + 32], xmm1
	vmovups ymmword ptr [rax], ymm0
	cmp r12d, 3
	je .L1409ad
	cmp r12d, 2
	jne .L1409e8
	mov r13, qword ptr [rbp - 104]
	mov byte ptr [r15 + 90], 1
	jmp .L140927
.L1409ad:
	mov edi, r14d
	vzeroupper
	call find_model_info_entry
	test rax, rax
	je .L1409e2
	cmp byte ptr [r15 + 88], 0
	mov rbx, rax
	jne .L1409d8
	mov eax, dword ptr [rbp - 80]
	sub eax, dword ptr [r15 + 136]
	cmp eax, 299
	ja .L1409e2
.L1409d8:
	cmp byte ptr [r15 + 170], 0
	je .L140a5b
.L1409e2:
	mov rdi, qword ptr [rbp - 112]
	jmp .L140a45
.L1409e8:
	mov rax, qword ptr [rbp - 104]
	cmp byte ptr [rax + 49], 0
	jne .L140a11
	mov rax, qword ptr [rbp - 104]
	cmp byte ptr [rax + 59], 0
	jne .L140a11
	mov rdi, qword ptr [rbp - 128]
	vzeroupper
	call get_ped_network_object
	test rax, rax
	je .L140ab8
.L140a11:
	mov eax, dword ptr [rbp - 144]
	mov r12, qword ptr [rbp - 112]
	lea rdi, [rip + aFightDSUsWithX]
	lea rdx, [rip + aMayNotStrike]
	mov rcx, r14
	mov r8d, r13d
	mov r9d, ebx
	mov dword ptr [rsp], eax
	mov esi, r12d
	xor eax, eax
	vzeroupper
	call write_log_line
	mov edi, r12d
.L140a45:
	push 4
	pop rsi
	mov edx, r14d
	xor ecx, ecx
	call send_player_event_message
	mov r13, qword ptr [rbp - 104]
	jmp .L140927
.L140a5b:
	mov rax, rbx
	mov r12b, byte ptr [r15 + 89]
	add rbx, 120
	mov esi, dword ptr [rax + 180]
	mov rdi, rbx
	call is_fight_action_allowed
	test eax, eax
	je .L1409e2
	cmp r12b, 2
	jne .L140a8c
	test byte ptr [rbx + 2], 16
	je .L1409e2
.L140a8c:
	mov eax, dword ptr [rbp - 96]
	mov ecx, dword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 104]
	mov dword ptr [r15 + 140], r14d
	mov dword ptr [r15 + 144], eax
	mov dword ptr [r15 + 148], ecx
	mov byte ptr [r15 + 170], 1
	jmp .L140927
.L140ab8:
	test ebx, ebx
	mov eax, 2000
	mov ecx, 20000
	cmove eax, ecx
	test r13d, r13d
	je .L140a11
	cmp r13d, 2
	sete cl
	or cl, bl
	and cl, byte ptr [rbp - 248]
	cmp cl, 1
	jne .L140a11
	mov ecx, dword ptr [r15 + 92]
	lea edx, [rbx + 4*rbx + 3]
	cmp ecx, edx
	jb .L140b0b
	mov esi, ecx
	sub esi, edx
	mov edx, dword ptr [rbp - 80]
	and esi, 7
	sub edx, dword ptr [r15 + 4*rsi + 96]
	cmp edx, eax
	jb .L140a11
.L140b0b:
	lea eax, [rcx + 1]
	mov r12d, dword ptr [rbp - 80]
	and ecx, 7
	lea rdi, [rip + aFightDSUsWithX]
	lea rdx, [rip + aStrikes]
	mov r8d, r13d
	mov r9d, ebx
	mov rsi, qword ptr [rbp - 112]
	mov dword ptr [r15 + 92], eax
	mov eax, dword ptr [rbp - 144]
	mov dword ptr [r15 + 4*rcx + 96], r12d
	mov rcx, r14
	mov dword ptr [rsp], eax
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rbp - 96]
	mov dword ptr [r15 + 72], r14d
	mov dword ptr [r15 + 76], eax
	mov dword ptr [r15 + 80], r12d
	mov dword ptr [r15 + 84], r12d
	mov byte ptr [r15 + 88], 1
	mov byte ptr [r15 + 89], r13b
	and word ptr [r15 + 90], 0
	mov byte ptr [r15 + 170], 0
	and word ptr [r15 + 168], 0
	and dword ptr [r15 + 140], 0
	mov r13, qword ptr [rbp - 104]
	jmp .L140927
.L140b8d:
	mov al, byte ptr [r15 + 88]
	cmp qword ptr [rbp - 160], 0
	mov ebx, dword ptr [rbp - 48]
	movzx r14d, al
	je .L140bc5
	cmp al, 3
	jne .L140bc5
	mov rcx, qword ptr [rbp - 160]
	mov edx, dword ptr [rbp - 48]
	movzx ecx, word ptr [rcx + 120]
	test cx, 4128
	je .L140c42
	mov edx, dword ptr [r15 + 72]
	jmp .L140c42
.L140bc5:
	mov edx, dword ptr [rbp - 48]
	cmp r14d, 3
	je .L140c42
	cmp r14d, 2
	je .L140c30
	cmp r14d, 1
	jne .L140c85
	mov eax, dword ptr [rbp - 80]
	cmp eax, dword ptr [r15 + 80]
	js .L140d4a
	mov eax, dword ptr [rbp - 80]
	mov byte ptr [r15 + 88], 2
	lea rbx, [r13 + 32]
	mov dword ptr [r15 + 84], eax
	mov edi, dword ptr [r15 + 76]
	mov r14d, dword ptr [r15 + 72]
	vzeroupper
	call validate_model_hash
	xor r8d, r8d
	cmp byte ptr [r15 + 89], 3
	mov rdi, qword ptr [rbp - 192]
	mov rsi, rbx
	mov edx, r14d
	mov ecx, eax
	sete r8b
	call play_move_on_ped
	jmp .L140d4a
.L140c30:
	mov edx, dword ptr [rbp - 48]
	cmp edx, dword ptr [r15 + 72]
	jne .L140f74
	mov byte ptr [r15 + 88], 3
.L140c42:
	cmp byte ptr [r15 + 90], 0
	mov cl, 3
	je .L140c4f
.L140c4b:
	xor edx, edx
	jmp .L140c89
.L140c4f:
	mov sil, byte ptr [r15 + 89]
	cmp edx, dword ptr [r15 + 72]
	jne .L140c6c
	cmp sil, 3
	mov esi, 60000
	mov edx, 4000
	cmove edx, esi
	jmp .L140c77
.L140c6c:
	mov edx, 60000
	cmp sil, 3
	jne .L140c4b
.L140c77:
	mov esi, dword ptr [rbp - 80]
	sub esi, dword ptr [r15 + 84]
	cmp esi, edx
	setb dl
	jmp .L140c89
.L140c85:
	xor edx, edx
	mov ecx, eax
.L140c89:
	cmp cl, 2
	jb .L140cd3
	test dl, dl
	jne .L140cd3
.L140c92:
	mov byte ptr [r15 + 88], 0
	push 4
	pop rdx
	mov rsi, qword ptr [rbp - 192]
	mov edi, NATIVE_CLEAR_PED_TASKS
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	vzeroupper
	call call_native_int
	mov eax, dword ptr [rbp - 80]
	mov dword ptr [r15 + 136], eax
	cmp byte ptr [r15 + 168], 0
	je .L140cfb
	lea r8, [rip + aBlockedOrDodge]
	jmp .L140d15
.L140cd3:
	cmp al, 3
	sete al
	cmp cl, 3
	setne cl
	or cl, al
	jne .L140d4a
	mov ecx, dword ptr [rbp - 80]
	sub ecx, dword ptr [r15 + 84]
	mov rax, qword ptr [rbp - 120]
	test rax, rax
	je .L140d2f
	mov r8d, dword ptr [rax + 1280]
	jmp .L140d32
.L140cfb:
	cmp byte ptr [r15 + 169], 0
	lea rax, [rip + aWereNotTouched]
	lea r8, [rip + aWereHit]
	cmove r8, rax
.L140d15:
	lea rdi, [rip + aFightDOverDXWe]
	mov edx, r14d
	mov rcx, rbx
	xor eax, eax
	mov rsi, qword ptr [rbp - 112]
	call write_log_line
	jmp .L140d4a
.L140d2f:
	xor r8d, r8d
.L140d32:
	lea rdi, [rip + aFightDPlaysXAf]
	mov rdx, rbx
	xor eax, eax
	mov rsi, qword ptr [rbp - 112]
	vzeroupper
	call write_log_line
.L140d4a:
	cmp byte ptr [r15 + 88], 2
	mov rbx, qword ptr [rbp - 120]
	setae al
	test rbx, rbx
	setne cl
	and cl, al
	cmp cl, 1
	jne .L140d8f
	mov eax, dword ptr [rbp - 48]
	cmp eax, dword ptr [r15 + 72]
	jne .L140d8f
	cmp dword ptr [rbx + 1280], 0
	jne .L140d8f
	mov edi, dword ptr [r15 + 76]
	vzeroupper
	call validate_model_hash
	test eax, eax
	je .L140d8f
	mov eax, dword ptr [r15 + 76]
	mov dword ptr [rbx + 1280], eax
.L140d8f:
	mov rdi, qword ptr [r13 + 24]
	vzeroupper
	call get_motion_node_data
	test rax, rax
	je .L140dab
	mov dl, byte ptr [rax + 125]
	mov esi, dword ptr [rax + 120]
	and dl, 1
	jmp .L140daf
.L140dab:
	xor esi, esi
	xor edx, edx
.L140daf:
	mov cl, byte ptr [r15 + 88]
	cmp cl, 1
	ja .L140dca
	mov edi, dword ptr [rbp - 80]
	sub edi, dword ptr [r15 + 136]
	cmp edi, 299
	ja .L140df6
.L140dca:
	test si, 4176
	mov r8d, 280
	setne dil
	or byte ptr [r15 + 168], dil
	sete dil
	bextr esi, esi, r8d
	or dl, sil
	and dl, dil
	or byte ptr [r15 + 169], dl
.L140df6:
	mov ebx, dword ptr [r15 + 140]
	test ebx, ebx
	je .L1410f2
	test rax, rax
	je .L140e10
	mov r12d, dword ptr [rax + 16]
	jmp .L140e13
.L140e10:
	xor r12d, r12d
.L140e13:
	mov sil, byte ptr [r15 + 168]
	mov r13b, byte ptr [r15 + 169]
	push 120
	pop rax
	cmp cl, 2
	jb .L140e61
	mov al, byte ptr [r15 + 89]
	mov edi, dword ptr [r15 + 72]
	mov r14d, esi
	mov byte ptr [rbp - 96], al
	call find_model_info_entry
	mov esi, r14d
	test rax, rax
	je .L140e5c
	cmp byte ptr [rbp - 96], 3
	mov edx, 700
	push 30
	pop rcx
	cmove ecx, edx
	cmp dword ptr [rax + 140], 0
	jne .L140e63
.L140e5c:
	push 120
	pop rcx
	jmp .L140e63
.L140e61:
	mov ecx, eax
.L140e63:
	test sil, sil
	je .L140e9b
	mov edx, dword ptr [r15 + 140]
	mov ebx, esi
	push 4
	pop rsi
	mov r14, qword ptr [rbp - 112]
	xor ecx, ecx
	mov edi, r14d
	call send_player_event_message
	mov eax, dword ptr [r15 + 140]
	mov r13, qword ptr [rbp - 104]
	mov esi, ebx
	lea r8, [rip + aNoNotHit]
	jmp .L1410c7
.L140e9b:
	test r13b, r13b
	je .L140ebc
	mov r13, qword ptr [rbp - 104]
	cmp r12d, ebx
	jne .L140ed2
	mov eax, dword ptr [r15 + 140]
	lea r8, [rip + aTheSame]
	jmp .L1410c3
.L140ebc:
	mov eax, dword ptr [rbp - 80]
	sub eax, dword ptr [r15 + 148]
	mov r13, qword ptr [rbp - 104]
	cmp eax, ecx
	jbe .L1410f2
.L140ed2:
	movzx eax, word ptr [r13 + 168]
	mov rcx, r13
	mov r13b, 1
	test ax, 544
	jne .L141077
	lea rbx, [rcx + 32]
	push 2
	pop rdx
	mov r14d, esi
	mov edi, NATIVE_IS_PED_RAGDOLL
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov esi, r14d
	test al, 1
	jne .L141077
	cmp byte ptr [r15 + 169], 0
	je .L141056
	mov rax, qword ptr [rbp - 104]
	lea r13, [rbp - 1472]
	mov rax, qword ptr [rax + 24]
	mov qword ptr [rbp - 96], rax
	mov eax, dword ptr [r15 + 140]
	mov dword ptr [r13], eax
	and dword ptr [r13 + 4], 0
	mov edi, dword ptr [r15 + 144]
	call validate_model_hash
	mov rsi, qword ptr [rbp - 96]
	mov rdi, rbx
	mov rdx, r13
	mov dword ptr [r13 + 8], eax
	call insert_clip_into_network
	test eax, eax
	je .L141056
	xor r13d, r13d
	jmp .L141074
.L140f74:
	mov eax, dword ptr [rbp - 80]
	sub eax, dword ptr [r15 + 84]
	cmp eax, 700
	jae .L140c92
	jmp .L140d4a
.L140f8b:
	mov rax, qword ptr [rbp - 56]
	inc r13d
	mov edi, r12d
	mov byte ptr [rax + 1576], r13b
	call is_weapon_hash_usable
	push 1
	pop r8
	mov rsi, r14
	mov r14d, dword ptr [rbp - 144]
	mov r9, qword ptr [rbp - 232]
	lea rdi, [rbp - 872]
	mov ecx, eax
	mov edx, r14d
	call pick_prop_to_remove
	cmp ebx, r14d
	jne .L140fe8
	mov rbx, qword ptr [rbp - 96]
	test eax, eax
	js .L14176b
	mov rbx, qword ptr [rbp - 56]
	lea rcx, [rip + aNoRoomForHisNe]
	jmp .L14047e
.L140fe8:
	mov rcx, qword ptr [rbp - 96]
	movzx edx, byte ptr [rcx]
	lea rcx, [rip + online_look_data_272fb4]
	movzx r10d, byte ptr [rdx + rcx]
	xor ecx, ecx
	push -1
	pop r8
	push 5
	pop rdx
	push 19
	pop rsi
.L141007:
	cmp ecx, 2
	je .L1416e3
	xor edi, edi
	xor r11d, r11d
.L141015:
	cmp r15, r11
	je .L14103b
	cmp dword ptr [rbp + 4*r11 - 872], r12d
	je .L141036
	xor r9d, r9d
	cmp dword ptr [rbp + 4*r11 - 808], r10d
	sete r9b
	or edi, r9d
.L141036:
	inc r11
	jmp .L141015
.L14103b:
	test edi, edi
	je .L1416eb
	inc ecx
	cmp r10d, 4
	mov edi, esi
	cmovl edi, edx
	sub edi, r10d
	mov r10d, edi
	jmp .L141007
.L141056:
	mov edx, dword ptr [r15 + 140]
	mov rsi, qword ptr [rbp - 192]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r13d, r13d
	call play_move_on_ped
.L141074:
	mov esi, r14d
.L141077:
	cmp byte ptr [r15 + 169], 0
	lea r8, [rip + aWeFallOrClimb]
	je .L14109d
	mov eax, dword ptr [r15 + 140]
	test r13b, r13b
	jne .L1410ae
	lea r8, [rip + aChangedToHis]
	jmp .L1410bf
.L14109d:
	mov byte ptr [r15 + 90], 1
	mov eax, dword ptr [r15 + 140]
	test r13b, r13b
	je .L1410b8
.L1410ae:
	mov r14, qword ptr [rbp - 112]
	mov r13, qword ptr [rbp - 104]
	jmp .L1410c7
.L1410b8:
	lea r8, [rip + aTakenNow]
.L1410bf:
	mov r13, qword ptr [rbp - 104]
.L1410c3:
	mov r14, qword ptr [rbp - 112]
.L1410c7:
	test sil, sil
	mov edx, eax
	mov ecx, r12d
	lea rdi, [rip + aFightDSawUsTak]
	mov esi, r14d
	sete bl
	xor eax, eax
	call write_log_line
	and dword ptr [r15 + 140], 0
	or byte ptr [r15 + 169], bl
.L1410f2:
	mov r14d, dword ptr [r15 + 128]
	test r14d, r14d
	je .L1411bd
	cmp byte ptr [r15 + 88], 0
	mov cl, byte ptr [r15 + 168]
	mov al, 1
	jne .L14111a
	cmp byte ptr [r15 + 1], 0
	setne al
.L14111a:
	test cl, cl
	je .L141123
.L14111e:
	xor r12d, r12d
	jmp .L141134
.L141123:
	cmp byte ptr [r15 + 169], 0
	mov r12b, 1
	je .L1412d8
.L141134:
	lea r14, [r13 + 32]
	mov rdi, r14
	call clear_ped_tasks
	mov ebx, eax
	test r12b, r12b
	je .L14117b
	mov rax, r13
	lea r13, [rip + online_look_data_252e1e]
	cmp byte ptr [rax + 49], 0
	jne .L141182
	call is_menu_blocking_game_input
	test eax, eax
	jne .L141182
	mov rax, qword ptr [rbp - 104]
	mov edx, ebx
	sub edx, dword ptr [r15 + 128]
	mov rsi, r14
	mov rdi, qword ptr [rax + 24]
	call task_ped_play_move
	jmp .L141182
.L14117b:
	lea r13, [rip + online_look_data_252d61]
.L141182:
	mov r12d, dword ptr [r15 + 128]
	mov rdi, r14
	call clear_ped_tasks
	mov r9d, eax
	lea rdi, [rip + aFightDCostsUsD]
	mov edx, r12d
	mov rcx, r13
	mov r8d, ebx
	xor eax, eax
	mov rsi, qword ptr [rbp - 112]
	xor r14d, r14d
	call write_log_line
	mov r13, qword ptr [rbp - 104]
.L1411b6:
	mov dword ptr [r15 + 128], r14d
.L1411bd:
	lea rax, [rip + aBodyGuns]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rip + online_current_step_name], rax
	vmovaps xmmword ptr [rbp - 1472], xmm0
	mov rax, qword ptr [rip + online_scale_table]
	mov edi, dword ptr [rbp - 148]
	test rax, rax
	je .L141373
	add rax, 140
	push 126
	pop r14
	xor ecx, ecx
.L1411f9:
	cmp rcx, 32
	je .L141373
	mov r15, rcx
	inc rcx
	add r14, 16
	shl r15, 4
	cmp byte ptr [rax + r15], dil
	jne .L1411f9
	mov rdi, qword ptr [rbp - 128]
	call get_ped_weapon_manager
	mov rbx, rax
	mov rax, qword ptr [rip + online_scale_table]
	mov ecx, dword ptr [rax + r15 + 152]
	sub ecx, dword ptr [r13 + 8]
	test ecx, ecx
	jle .L1412c8
	mov edi, dword ptr [rbp - 148]
	test rbx, rbx
	je .L141373
	mov ecx, dword ptr [rbx + 16]
	cmp ecx, dword ptr [rax + r15 + 148]
	jne .L141373
	mov rdi, rbx
	call get_weapon_model_hash
	mov edi, dword ptr [rbp - 148]
	cmp eax, 4
	jne .L141373
	lea rsi, [rbp - 1024]
	mov rdi, rbx
	call get_entity_bone_matrix
	vmovss xmm0, dword ptr [rip + int_23ff0c]
	vmovss xmm1, dword ptr [rip + int_23fd18]
	add r14, qword ptr [rip + online_scale_table]
	xor eax, eax
.L14129d:
	cmp rax, 3
	je .L14130b
	movsx ecx, word ptr [r14 + 2*rax]
	vcvtsi2ss xmm2, xmm15, ecx
	vdivss xmm2, xmm2, xmm0
	vfmadd213ss xmm2, xmm1, dword ptr [rbp + 4*rax - 976]
	vmovss dword ptr [rbp + 4*rax - 1472], xmm2
	inc rax
	jmp .L14129d
.L1412c8:
	lea rax, [rax + r15 + 140]
	mov byte ptr [rax], 0
	jmp .L14136d
.L1412d8:
	mov ecx, dword ptr [rbp - 80]
	sub ecx, dword ptr [r15 + 132]
	cmp ecx, 700
	setb cl
	test al, cl
	jne .L1411b6
	vmovss xmm0, dword ptr [rip + int_2406c8]
	vucomiss xmm0, dword ptr [rbp - 56]
	jbe .L14111e
	jmp .L141134
.L14130b:
	mov rsi, qword ptr [rbp - 128]
	lea r14, [rip + online_look_data_2eb600]
	lea rcx, [rbp - 976]
	lea rdx, [rbp - 1024]
	lea r8, [rbp - 1472]
	vxorps xmm0, xmm0, xmm0
	mov rdi, r14
	call init_damage_parameters
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov eax, GAME_CODE_385CBB0
	mov rdi, rbx
	mov rsi, r14
	xor edx, edx
	xor ecx, ecx
	call rax
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
	mov rax, qword ptr [rip + online_scale_table]
	inc dword ptr [rax + 676]
.L14136d:
	mov edi, dword ptr [rbp - 148]
.L141373:
	lea rax, [rip + aBodyBlasts]
	mov qword ptr [rip + online_current_step_name], rax
	push -1
	pop r15
	mov rcx, qword ptr [rip + remote_model_table]
	xor eax, eax
	push 1
	pop rdx
	xor ebx, ebx
	xor r14d, r14d
.L141396:
	test rcx, rcx
	je .L141415
	cmp rax, 32
	jae .L141415
	test dil, dil
	je .L1413df
	cmp byte ptr [rcx + 8*rax + 10304], dil
	jne .L1413df
	cmp byte ptr [rcx + 8*rax + 10305], 0
	je .L1413d2
	mov esi, dword ptr [r13 + 8]
	sub esi, dword ptr [rcx + 8*rax + 10308]
	mov ebx, edx
	mov r14d, edx
	cmp esi, 7000
	jb .L1413df
.L1413d2:
	xor r14d, r14d
	mov ebx, edx
	mov byte ptr [rcx + 8*rax + 10304], 0
.L1413df:
	mov sil, byte ptr [rcx + 8*rax + 7616]
	cmp sil, dil
	jne .L1413f1
.L1413ec:
	mov r15d, eax
	jmp .L1413f6
.L1413f1:
	test r15d, r15d
	js .L1413fb
.L1413f6:
	inc rax
	jmp .L141396
.L1413fb:
	test sil, sil
	je .L1413ec
	mov esi, dword ptr [r13 + 8]
	sub esi, dword ptr [rcx + 8*rax + 7620]
	cmp esi, 10001
	jae .L1413ec
	jmp .L1413f6
.L141415:
	test r15d, r15d
	js .L141546
	mov rdi, qword ptr [rbp - 112]
	call is_player_link_ready
	test r14d, r14d
	mov r15d, r15d
	mov edi, dword ptr [rbp - 148]
	sete cl
	add cl, cl
	or cl, 4
	test eax, eax
	movzx r12d, cl
	mov rcx, qword ptr [rip + remote_model_table]
	cmove r12d, eax
	cmp dword ptr [rbp - 164], 0
	mov dl, byte ptr [rcx + 8*r15 + 7616]
	jne .L141480
	cmp dl, dil
	jne .L141480
	cmp byte ptr [rcx + 8*r15 + 7617], r12b
	jne .L141480
	mov esi, dword ptr [r13 + 8]
	sub esi, dword ptr [rcx + 8*r15 + 7620]
	cmp esi, 2000
	jb .L1414dd
.L141480:
	test eax, eax
	je .L1414b1
.L141484:
	movzx ecx, r12b
	push 4
	pop rdx
	mov rsi, qword ptr [rbp - 192]
	mov edi, NATIVE_SET_ENTITY_PROOFS
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, dword ptr [rbp - 148]
	mov rcx, qword ptr [rip + remote_model_table]
	jmp .L1414c1
.L1414b1:
	cmp dl, dil
	jne .L1414c1
	cmp byte ptr [rcx + 8*r15 + 7617], 0
	jne .L141484
.L1414c1:
	mov byte ptr [rcx + 8*r15 + 7616], dil
	mov byte ptr [rcx + 8*r15 + 7617], r12b
	mov eax, dword ptr [r13 + 8]
	mov dword ptr [rcx + 8*r15 + 7620], eax
.L1414dd:
	mov rax, qword ptr [rbp - 128]
	test r14d, r14d
	sete cl
	mov al, byte ptr [rax + 177]
	mov edx, eax
	and dl, 4
	shr dl, 2
	or dl, cl
	je .L141527
	shr al, 2
	test r14d, r14d
	sete cl
	test ebx, ebx
	setne dl
	and dl, cl
	and dl, al
	cmp dl, 1
	jne .L141546
	push 4
	pop rdx
	push 1
	pop r8
	mov rsi, qword ptr [rbp - 192]
	mov edi, NATIVE_STOP_ENTITY_FIRE
	xor ecx, ecx
	jmp .L14153e
.L141527:
	push 5
	pop rdx
	mov rsi, qword ptr [rbp - 192]
	mov edi, NATIVE_START_ENTITY_FIRE
	mov ecx, 1065353216
	xor r8d, r8d
.L14153e:
	xor r9d, r9d
	call call_native_int
.L141546:
	lea rax, [rip + aBodyPose]
	mov qword ptr [rip + online_current_step_name], rax
	mov r13, qword ptr [rip + motion_device_state]
	test r13, r13
	je .L1416d1
	cmp dword ptr [rip + is_online_look_sync_enabled], 0
	je .L1416d1
	push 1
	pop rsi
	mov rdi, qword ptr [rbp - 112]
	call find_player_pose_buffer
	test rax, rax
	je .L1416d1
	mov rdi, qword ptr [rbp - 128]
	mov rbx, rax
	call get_ped_skeleton
	mov r14, rax
	mov rax, qword ptr [rbp - 192]
	vmovups xmm0, xmmword ptr [rax]
	xor eax, eax
	vmovaps xmmword ptr [rbp - 1024], xmm0
	mov qword ptr [rbp - 1008], 739
	cmp dword ptr [rip + online_look_int_2eb714], 0
	sete al
	mov qword ptr [rbp - 1000], rax
	cmp byte ptr [rbx + 21], 0
	je .L141657
.L1415d0:
	lea rsi, [rbp - 1024]
	push 4
	pop rdx
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	call call_native_no_result_buffer
.L1415e4:
	mov rdi, r14
	call is_valid_pointer
	mov r12d, eax
	test eax, eax
	jne .L141600
	cmp dword ptr [rip + online_look_int_2eb710], 0
	je .L1416d1
.L141600:
	lea r15, [rbx + 8]
	mov rdi, r15
	call try_lock_spinlock
	test eax, eax
	je .L1416d1
	mov rcx, r14
	mov r14, qword ptr [rbp - 128]
	mov eax, dword ptr [r14 + 156]
	mov dword ptr [rbx + 16], eax
	mov eax, dword ptr [GAME_EB99614]
	mov dword ptr [rbx + 12], eax
	test r12d, r12d
	je .L141678
	mov r14, rcx
	cmp qword ptr [rbx], rcx
	jne .L141698
	cmp byte ptr [rbx + 21], 0
	jne .L1416af
	mov eax, dword ptr [GAME_EB99614]
	sub eax, dword ptr [r13 + 11504]
	cmp eax, 4
	jae .L1416af
	jmp .L1416c7
.L141657:
	cmp qword ptr [rbx], 0
	je .L1415d0
	mov eax, dword ptr [GAME_EB99614]
	add eax, dword ptr [rbx + 20]
	test al, 31
	je .L1415d0
	jmp .L1415e4
.L141678:
	mov qword ptr [rbx], 0
	call get_session_time_us
	lea rdx, [rax - 100000]
	mov rdi, rbx
	mov rsi, r14
	call process_motion_input_reports
	jmp .L1416ca
.L141698:
	mov rdi, rbx
	mov ecx, 3120
	xor eax, eax
	add rdi, 208
	rep stosb byte ptr es:[rdi], al
	mov byte ptr [rbx + 21], 1
.L1416af:
	call get_session_time_us
	mov rsi, qword ptr [rbp - 128]
	lea rdx, [rax - 100000]
	mov rdi, rbx
	call process_motion_input_reports
.L1416c7:
	mov qword ptr [rbx], r14
.L1416ca:
	mov dword ptr [r15], 0
.L1416d1:
	add rsp, 1448
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1416e3:
	mov r9d, r13d
	mov r14d, eax
	jmp .L1416f4
.L1416eb:
	mov r9d, r13d
	mov r14d, eax
	mov r8d, r10d
.L1416f4:
	mov rax, qword ptr [rbp - 56]
	mov r13d, ebx
	mov rdx, r12
	lea rdi, [rip + aRvPropsDSXHang]
	mov r12d, r8d
	mov r15d, dword ptr [rbp + 4*r13 - 808]
	movzx esi, byte ptr [rax]
	xor eax, eax
	mov ecx, r15d
	call write_log_line
	mov ecx, r12d
	test r12d, r12d
	jns .L141747
	test r14d, r14d
	js .L141747
	mov rbx, qword ptr [rbp - 56]
	lea rcx, [rip + aItsPlaceIsHisO]
	lea rsi, [rbp - 1024]
	mov edx, r14d
	mov rdi, rbx
	jmp .L14048a
.L141747:
	test ecx, ecx
	js .L1417b7
	cmp r15d, ecx
	je .L1417b7
	mov rax, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp + 8*r13 - 1016]
	mov edx, dword ptr [rax + 8]
	mov esi, edx
	call move_item_to_slot
	jmp .L140546
.L14176b:
	mov rdi, qword ptr [rbp - 176]
	mov esi, r12d
	call find_ped_weapon_slot
	mov rax, qword ptr [rip + remote_attachment_table]
	mov rcx, qword ptr [rbp - 208]
	lea rdi, [rip + aRvPropsDIsGive]
	inc dword ptr [rax + 72468]
	mov rax, qword ptr [rbp - 56]
	add ecx, 1500
	mov dword ptr [rax + 1560], ecx
	movzx esi, byte ptr [rax]
	mov edx, dword ptr [rbx + 4]
	xor eax, eax
	call write_log_line
	jmp .L140546
.L1417b7:
	mov rax, qword ptr [rbp - 56]
	mov cl, 3
	movzx eax, byte ptr [rax + 1576]
	div cl
	movzx eax, ah
	test al, al
	jne .L140546
	mov r14, qword ptr [rbp - 56]
	lea rcx, [rip + aToBeGivenAnew]
	lea rsi, [rbp - 1024]
	mov edx, ebx
	mov rdi, r14
	call drop_remote_body_prop
	mov rax, qword ptr [rbp - 208]
	add eax, 100
	mov dword ptr [r14 + 1560], eax
	jmp .L140546
	.size apply_remote_player_look, . - apply_remote_player_look
.endif

// Copies the received outfit entries of one group into a buffer.
.ifndef FROM_C_read_outfit_piece_words
	.section .text.read_outfit_piece_words,"ax",@progbits
	.globl read_outfit_piece_words
	.type read_outfit_piece_words,@function
read_outfit_piece_words:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov rbx, rdi
	add rdi, 28
	mov dword ptr [rbp - 48], edx
	mov qword ptr [rbp - 56], rsi
	movzx r15d, byte ptr [rbx + 540]
	test r15d, r15d
	je .L144271
	mov r14b, byte ptr [rbx + 1]
	mov r12d, dword ptr [rbx + 552]
	mov r13, rdi
	movzx esi, r14b
	call compute_outfit_checksum
	xor ecx, ecx
	cmp r12d, eax
	cmove ecx, r15d
	jmp .L14427a
.L144271:
	mov r14b, byte ptr [rbx + 1]
	mov r13, rdi
	xor ecx, ecx
.L14427a:
	xor eax, eax
	test r14b, r14b
	je .L144328
	cmp r14b, 64
	jne .L1442a4
	test ecx, ecx
	jne .L1442a4
	mov edx, dword ptr [rbp - 48]
	sub edx, dword ptr [rbx + 548]
	cmp edx, 1000
	jb .L144328
.L1442a4:
	lea r12, [rbp - 60]
	mov qword ptr [rbp - 48], rcx
	movzx esi, r14b
	lea rcx, [rbp - 64]
	lea r8, [rbp - 144]
	mov rdi, r13
	mov rdx, r12
	call parse_outfit_tail_block
	movsxd r14, dword ptr [r12]
	mov r15, qword ptr [rbp - 56]
	mov rsi, r13
	lea rdx, [8*r14]
	mov rdi, r15
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x55,0xbd,0xeb,0xff
.else
	.byte 0x67,0xe8,0xcc,0xb9,0xeb,0xff
.endif
	mov rax, qword ptr [rbp - 48]
	lea r15, [r15 + 8*r14]
	lea rsi, [rbx + 572]
	mov rdi, r15
	lea r12d, [8*rax]
	mov rdx, r12
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x32,0xbd,0xeb,0xff
.else
	.byte 0x67,0xe8,0xa9,0xb9,0xeb,0xff
.endif
	movzx edx, byte ptr [rbx + 1]
	add r15, r12
	lea rsi, [r13 + 8*r14]
	mov rdi, r15
	sub rdx, r14
	shl rdx, 3
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x16,0xbd,0xeb,0xff
.else
	.byte 0x67,0xe8,0x8d,0xb9,0xeb,0xff
.endif
	movzx eax, byte ptr [rbx + 1]
	add eax, dword ptr [rbp - 48]
.L144328:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_outfit_piece_words, . - read_outfit_piece_words
.endif

// Loads and puts on another player's clothes, waiting for missing pieces.
.ifndef FROM_C_apply_remote_outfit
	.section .text.apply_remote_outfit,"ax",@progbits
	.globl apply_remote_outfit
	.type apply_remote_outfit,@function
apply_remote_outfit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	and dword ptr [rbp - 100], 0
	mov r13, qword ptr [rip + online_player_bodies]
	mov qword ptr [rbp - 80], rsi
	mov rbx, rdi
	mov sil, 1
	mov dword ptr [rbp - 48], ecx
	mov dword ptr [rbp - 44], r8d
	mov dword ptr [rbp - 72], r9d
	cmp dword ptr [rdi + 556], ecx
	jne .L14438a
	movzx eax, byte ptr [rbx + 544]
	cmp r8d, eax
	jne .L14438a
	cmp byte ptr [rbx + 543], 0
	sete sil
.L14438a:
	mov rdi, qword ptr [rbp - 80]
	lea r15, [rbp - 224]
	lea r12, [rbp - 100]
	mov byte ptr [rbp - 64], sil
	lea rax, [r13 + 856]
	mov esi, edx
	lea rcx, [rbp - 124]
	mov rdx, r12
	mov r8, r15
	mov qword ptr [rbp - 112], rax
	call parse_outfit_tail_block
	movsxd rcx, dword ptr [r12]
	mov r12d, dword ptr [rbp - 44]
	xor r14d, r14d
	mov dword ptr [rbp - 52], eax
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 96], rcx
.L1443d3:
	test r12d, r12d
	jne .L1443fd
	cmp r14, qword ptr [rbp - 96]
	jge .L1443fd
	mov rax, qword ptr [rbp - 80]
	mov edi, dword ptr [rax + 8*r14]
	call is_piece_unavailable
	mov rcx, qword ptr [rbp - 88]
	xor eax, 1
	inc r14
	add ecx, eax
	mov qword ptr [rbp - 88], rcx
	jmp .L1443d3
.L1443fd:
	mov r14d, dword ptr [rbp - 52]
	test r12d, r12d
	jne .L144418
	lea rsi, [rbp - 224]
	mov rdi, rbx
	mov edx, r14d
	call apply_remote_overlays
.L144418:
	movsxd r12, r14d
	xor eax, eax
	xor r14d, r14d
	mov qword ptr [rbp - 120], rbx
.L144424:
	cmp dword ptr [rbp - 44], 0
	jne .L14444b
	cmp r14, r12
	jge .L14444b
	mov rdi, r15
	mov rbx, rax
	call apply_outfit_if_valid
	xor eax, 1
	inc r14
	add r15, 12
	add ebx, eax
	mov rax, rbx
	jmp .L144424
.L14444b:
	mov r14d, dword ptr [rbp - 44]
	mov rbx, qword ptr [rbp - 120]
	mov r15b, 1
	test r14d, r14d
	jne .L144469
	cmp dword ptr [rbp - 88], 0
	jne .L144469
	test eax, eax
	je .L1447ce
.L144469:
	cmp byte ptr [rbp - 64], 0
	je .L144494
	mov esi, dword ptr [rbp - 48]
	mov edx, dword ptr [rbp - 72]
	xor r12d, r12d
	mov dword ptr [rbx + 556], esi
	mov byte ptr [rbx + 544], r14b
	mov byte ptr [rbx + 543], 1
	mov dword ptr [rbx + 560], edx
	jmp .L1444b1
.L144494:
	mov edx, dword ptr [rbp - 72]
	mov esi, dword ptr [rbp - 48]
	mov r12d, edx
	sub r12d, dword ptr [rbx + 560]
	cmp byte ptr [rbx + 543], 1
	jne .L144764
.L1444b1:
	mov qword ptr [rbp - 64], rax
	lea rax, [r13 + 856]
	mov al, byte ptr [rax]
	cmp al, byte ptr [rbx]
	jne .L1444cb
	cmp dword ptr [r13 + 964], esi
	je .L144518
.L1444cb:
	test al, al
	je .L1444f8
	mov eax, edx
	sub eax, dword ptr [r13 + 968]
	cmp eax, 199
	ja .L1444f8
	test r14d, r14d
	sete al
	cmp r12d, 5001
	setae r15b
	and r15b, al
	jmp .L1447ce
.L1444f8:
	mov ecx, 952
	xor eax, eax
	lea rdi, [r13 + 856]
	rep stosb byte ptr es:[rdi], al
	mov al, byte ptr [rbx]
	mov byte ptr [r13 + 856], al
	mov dword ptr [r13 + 964], esi
.L144518:
	mov rcx, qword ptr [rbp - 96]
	mov dword ptr [rbp - 48], r12d
	lea r14, [r13 + 976]
	xor r15d, r15d
	mov dword ptr [r13 + 968], edx
	mov dword ptr [rbp - 52], 0
	mov eax, ecx
	sar eax, 31
	andn r12d, eax, ecx
.L144542:
	cmp r15, r12
	je .L144617
	cmp byte ptr [r13 + r15 + 857], 0
	jne .L1445e5
	cmp dword ptr [rbp - 44], 0
	je .L1445bf
.L144560:
	mov rax, qword ptr [rbp - 80]
	mov rcx, r14
	xor edx, edx
	lea rsi, [rcx + 8*r15]
	mov r14d, dword ptr [rax + 8*r15]
	mov edi, r14d
	call get_outfit_data_record
	mov edi, r14d
	mov dword ptr [rbp - 144], r14d
	push 4
	pop rcx
.L144586:
	and dword ptr [rbp + rcx - 144], 0
	add rcx, 4
	cmp rcx, 16
	jne .L144586
	lea r14, [r13 + 976]
	test eax, eax
	je .L1445d2
.L1445a3:
	test eax, eax
	mov edx, 0
	sete cl
	inc cl
	test eax, eax
	movzx ecx, cl
	cmovs ecx, edx
	shr eax, 31
	or dword ptr [rbp - 52], eax
	jmp .L1445dd
.L1445bf:
	mov rax, qword ptr [rbp - 80]
	mov edi, dword ptr [rax + 8*r15]
	call is_piece_unavailable
	test eax, eax
	je .L144560
	jmp .L1445e5
.L1445d2:
	call is_piece_unavailable
	test eax, eax
	je .L1445ed
	mov cl, 2
.L1445dd:
	mov byte ptr [r13 + r15 + 857], cl
.L1445e5:
	inc r15
	jmp .L144542
.L1445ed:
	lea rdx, [r14 + 8*r15]
	lea rdi, [rbp - 144]
	and qword ptr [rdx], 0
	mov qword ptr [rbp - 72], rdx
	push 1
	pop rsi
	call resolve_item_variants
	mov rcx, qword ptr [rbp - 72]
	xor eax, eax
	cmp qword ptr [rcx], 0
	setne al
	jmp .L1445a3
.L144617:
	cmp dword ptr [rbp - 44], 0
	mov ecx, 15000
	mov eax, 2000
	cmovne eax, ecx
	cmp dword ptr [rbp - 52], 0
	je .L14463b
	cmp dword ptr [rbp - 48], eax
	jae .L14463b
	xor r15d, r15d
	jmp .L1447ce
.L14463b:
	xor r15d, r15d
.L14463e:
	cmp r15, r12
	je .L1446b8
	movzx eax, byte ptr [rbx + 542]
	xor ecx, ecx
.L14464c:
	cmp rax, rcx
	je .L144664
	mov rdx, qword ptr [rbx + 8*rcx + 1864]
	inc rcx
	cmp rdx, qword ptr [r14 + 8*r15]
	jne .L14464c
	jmp .L1446b3
.L144664:
	cmp byte ptr [r13 + r15 + 857], 1
	jne .L1446b3
	cmp eax, 12
	jne .L14467e
	mov rdi, rbx
	xor esi, esi
	call drop_player_outfit_blip
.L14467e:
	mov rdi, qword ptr [r14 + 8*r15]
	push 1
	pop rsi
	call request_model_asset
	movzx ecx, byte ptr [rbx + 542]
	mov rax, qword ptr [r14 + 8*r15]
	lea edx, [rcx + 1]
	mov byte ptr [rbx + 542], dl
	mov qword ptr [rbx + 8*rcx + 1864], rax
	mov rax, qword ptr [rip + online_player_bodies]
	inc dword ptr [rax + 103260]
.L1446b3:
	inc r15
	jmp .L14463e
.L1446b8:
	cmp dword ptr [rbp - 44], 0
	je .L14470b
	xor r15d, r15d
.L1446c1:
	mov r15d, r15d
.L1446c4:
	movzx eax, byte ptr [rbx + 542]
	cmp r15d, eax
	jae .L144711
	xor eax, eax
.L1446d2:
	cmp r12, rax
	je .L1446f9
	cmp byte ptr [r13 + rax + 857], 1
	jne .L1446f4
	mov rcx, qword ptr [r13 + 8*rax + 976]
	cmp rcx, qword ptr [rbx + 8*r15 + 1864]
	je .L144706
.L1446f4:
	inc rax
	jmp .L1446d2
.L1446f9:
	mov rdi, rbx
	mov esi, r15d
	call drop_player_outfit_blip
	jmp .L1446c4
.L144706:
	inc r15d
	jmp .L1446c1
.L14470b:
	mov al, byte ptr [rbx + 542]
.L144711:
	mov rcx, qword ptr [rbp - 112]
	mov r14d, dword ptr [rbp - 44]
	mov r12d, dword ptr [rbp - 48]
	mov r15b, 1
	mov byte ptr [rcx], 0
	mov byte ptr [rbx + 543], 2
	test al, al
	je .L144760
	movzx esi, byte ptr [rbx]
	movzx r8d, al
	test r14d, r14d
	lea rax, [rip + data_251c29]
	lea r9, [rip + online_look_data_2554ab]
	lea rdi, [rip + aRvOutfitDDOfDP]
	mov rdx, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 96]
	cmovne r9, rax
	xor eax, eax
	call write_log_line
.L144760:
	mov rax, qword ptr [rbp - 64]
.L144764:
	test r14d, r14d
	jne .L1447ce
	cmp r12d, 5000
	ja .L1447ce
	mov r13d, r12d
	mov r12, rax
	mov al, byte ptr [rbx + 542]
	test al, al
	jne .L144787
	test r12d, r12d
	je .L1447ce
.L144787:
	push 1
	pop r14
	xor r15d, r15d
.L14478e:
	movzx eax, al
	cmp r15, rax
	jae .L1447b1
	mov rdi, qword ptr [rbx + 8*r15 + 1864]
	call is_asset_loaded
	and r14d, eax
	mov al, byte ptr [rbx + 542]
	inc r15
	jmp .L14478e
.L1447b1:
	test r12d, r12d
	sete al
	test r14d, r14d
	setne r15b
	cmp r13d, 1501
	setae cl
	and r15b, al
	and r15b, cl
.L1447ce:
	movzx eax, r15b
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_remote_outfit, . - apply_remote_outfit
.endif

// Applies an outfit to a ped, caches it and schedules a retry on failure.
.ifndef FROM_C_apply_and_cache_outfit
	.section .text.apply_and_cache_outfit,"ax",@progbits
	.globl apply_and_cache_outfit
	.type apply_and_cache_outfit,@function
apply_and_cache_outfit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	cmp dword ptr [rsi + 1848], 0
	mov r13d, r8d
	mov r14d, ecx
	mov r15, rdx
	mov rbx, rsi
	mov r12, rdi
	je .L14481a
	cmp r13d, dword ptr [rbx + 1852]
	js .L1448e9
.L14481a:
	mov rdi, r12
	mov rsi, r15
	mov edx, r14d
	mov ecx, r13d
	call dress_copy_with_items
	add r13d, 1000
	xor eax, eax
	cmp byte ptr [r12 + 12], 0
	sete al
	mov dword ptr [rbx + 1848], eax
	mov dword ptr [rbx + 1852], r13d
	je .L1448e9
	mov byte ptr [r12 + 15], 1
	xor eax, eax
	lea rdi, [rbx + 892]
	lea edx, [8*r14]
	mov rsi, r15
	cmp byte ptr [rbx + 2], 0
	mov rcx, qword ptr [rip + online_player_bodies]
	sete al
	inc dword ptr [rcx + 8*rax + 103240]
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xb2,0xb7,0xeb,0xff
.else
	.byte 0x67,0xe8,0x29,0xb4,0xeb,0xff
.endif
	mov rdi, r15
	mov esi, r14d
	mov byte ptr [rbx + 541], r14b
	call compute_outfit_checksum
	lea rdx, [rbp - 44]
	lea rcx, [rbp - 48]
	lea r8, [rbp - 128]
	mov rdi, r15
	mov esi, r14d
	mov dword ptr [rbx + 8], eax
	mov word ptr [rbx + 2], 1
	call parse_outfit_tail_block
	test eax, eax
	je .L1448e9
	cdqe
	imul rax, rax, 12
	lea r14, [rbp + rax - 140]
	mov rdi, r14
	call apply_outfit_if_valid
	test eax, eax
	je .L1448e9
	mov eax, dword ptr [r14 + 8]
	mov dword ptr [rbx + 20], eax
	mov rax, qword ptr [r14]
	mov qword ptr [rbx + 12], rax
	mov word ptr [rbx + 3], 257
.L1448e9:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_and_cache_outfit, . - apply_and_cache_outfit
.endif

// Checks whether an outfit piece fails either of two tests.
.ifndef FROM_C_is_piece_unavailable
	.section .text.is_piece_unavailable,"ax",@progbits
	.globl is_piece_unavailable
	.type is_piece_unavailable,@function
is_piece_unavailable:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call does_clothing_item_exist
	test eax, eax
	je .L14490e
	push 1
	pop rax
	jmp .L144920
.L14490e:
	mov edi, ebx
	call find_item_definition
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	setne al
.L144920:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_piece_unavailable, . - is_piece_unavailable
.endif

// Applies changed overlay entries to a ped's appearance.
.ifndef FROM_C_apply_remote_overlays
	.section .text.apply_remote_overlays,"ax",@progbits
	.globl apply_remote_overlays
	.type apply_remote_overlays,@function
apply_remote_overlays:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	movzx eax, byte ptr [rdi + 2032]
	mov r15d, edx
	mov rbx, rsi
	mov r14, rdi
	lea r12, [rdi + 1960]
	cmp edx, eax
	jne .L14496d
	mov eax, r15d
	mov rdi, r12
	mov rsi, rbx
	imul rdx, rax, 12
	call memcmp
	test eax, eax
	je .L144a3b
.L14496d:
	vmovups ymm0, ymmword ptr [r14 + 2036]
	vmovups ymm1, ymmword ptr [r14 + 2068]
	vmovups ymm2, ymmword ptr [r14 + 2080]
	movsxd rax, r15d
	mov rdi, r12
	mov rsi, rbx
	imul rdx, rax, 12
	vmovups ymmword ptr [rbp - 84], ymm2
	vmovups ymmword ptr [rbp - 96], ymm1
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymm0, ymmword ptr [r12]
	vmovups ymm1, ymmword ptr [r12 + 32]
	vmovups ymm2, ymmword ptr [r12 + 44]
	vmovups ymmword ptr [r14 + 2068], ymm1
	vmovups ymmword ptr [r14 + 2036], ymm0
	vmovups ymmword ptr [r14 + 2080], ymm2
	mov byte ptr [r14 + 2032], r15b
	mov byte ptr [r14 + 2033], 0
	vzeroupper
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x4c,0xb6,0xeb,0xff
.else
	.byte 0x67,0xe8,0xc3,0xb2,0xeb,0xff
.endif
	mov eax, r15d
	xor r13d, r13d
	sar eax, 31
	andn r12d, eax, r15d
	push 40
	pop r15
.L1449fd:
	cmp r12, r13
	je .L144a32
	mov rdi, rbx
	call is_valid_outfit_handle
	test eax, eax
	je .L144a1b
	mov rdi, rbx
	mov esi, r15d
	call request_outfit_from_cache
	jmp .L144a1d
.L144a1b:
	xor eax, eax
.L144a1d:
	shlx eax, eax, r13d
	inc r13
	add rbx, 12
	or byte ptr [r14 + 2033], al
	jmp .L1449fd
.L144a32:
	lea rdi, [rbp - 128]
	call release_outfit_entry_list
.L144a3b:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_remote_overlays, . - apply_remote_overlays
.endif

// Checks whether the current model falls in category 2.
.ifndef FROM_C_is_local_model_category_two
	.section .text.is_local_model_category_two,"ax",@progbits
	.globl is_local_model_category_two
	.type is_local_model_category_two,@function
is_local_model_category_two:
	push rbp
	mov rbp, rsp
	call get_item_category_hash
	mov edi, eax
	call find_category_slot_index
	xor ecx, ecx
	cmp eax, 2
	sete cl
	mov eax, ecx
	pop rbp
	ret
	.size is_local_model_category_two, . - is_local_model_category_two
.endif

// Returns a code for the local model among three known hashes.
.ifndef FROM_C_classify_local_player_model
	.section .text.classify_local_player_model,"ax",@progbits
	.globl classify_local_player_model
	.type classify_local_player_model,@function
classify_local_player_model:
	push rbp
	mov rbp, rsp
	call get_item_category_hash
	cmp eax, 2859868802
	sete cl
	cmp eax, 3566883873
	sete dl
	or dl, cl
	movzx ecx, dl
	add ecx, ecx
	cmp eax, 2569388135
	push 1
	pop rax
	cmovne eax, ecx
	pop rbp
	ret
	.size classify_local_player_model, . - classify_local_player_model
.endif

// Checks whether the current model's category is from 2 to 7.
.ifndef FROM_C_is_local_model_category_range
	.section .text.is_local_model_category_range,"ax",@progbits
	.globl is_local_model_category_range
	.type is_local_model_category_range,@function
is_local_model_category_range:
	push rbp
	mov rbp, rsp
	call get_item_category_hash
	mov edi, eax
	call find_category_slot_index
	add eax, -2
	xor ecx, ecx
	cmp eax, 6
	setb cl
	mov eax, ecx
	pop rbp
	ret
	.size is_local_model_category_range, . - is_local_model_category_range
.endif

// Computes a hash over the entries of an item list.
.ifndef FROM_C_hash_clothing_list
	.section .text.hash_clothing_list,"ax",@progbits
	.globl hash_clothing_list
	.type hash_clothing_list,@function
hash_clothing_list:
	lea rcx, [rdi + 24]
	push 1
	pop rax
	xor edx, edx
	mov esi, eax
.L144abd:
	test rdi, rdi
	je .L144ae7
	mov r8d, dword ptr [rdi + 5120]
	cmp rdx, r8
	jae .L144ae5
	cmp rdx, 64
	jae .L144ae5
	imul esi, esi, 16777619
	add esi, dword ptr [rcx]
	inc rdx
	add rcx, 40
	jmp .L144abd
.L144ae5:
	mov eax, esi
.L144ae7:
	or eax, 1
	ret
	.size hash_clothing_list, . - hash_clothing_list
.endif

// Finds an entry with two given values that is not yet taken.
.ifndef FROM_C_find_unused_matching_prop
	.section .text.find_unused_matching_prop,"ax",@progbits
	.globl find_unused_matching_prop
	.type find_unused_matching_prop,@function
find_unused_matching_prop:
	movzx r8d, byte ptr [rdi + 1]
	add rdi, 1072
	xor r9d, r9d
	push -1
	pop rax
.L144b73:
	cmp r8, r9
	je .L144b94
	bt ecx, r9d
	jb .L144b88
	cmp qword ptr [rdi - 8], rsi
	jne .L144b88
	cmp dword ptr [rdi], edx
	je .L144b91
.L144b88:
	inc r9
	add rdi, 32
	jmp .L144b73
.L144b91:
	mov eax, r9d
.L144b94:
	ret
	.size find_unused_matching_prop, . - find_unused_matching_prop
.endif

// Checks a model's bounding box is over 3 units on every axis.
.ifndef FROM_C_is_model_large_enough
	.section .text.is_model_large_enough,"ax",@progbits
	.globl is_model_large_enough
	.type is_model_large_enough,@function
is_model_large_enough:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor r14d, r14d
	test rdi, rdi
	je .L144bbb
	mov rbx, rdi
	call is_model_allowed
	test eax, eax
	jne .L144bbb
	mov rdi, rbx
	call find_item_table_index
	mov r14d, eax
.L144bbb:
	mov edi, GAME_EB58058
	call read_game_global_pointer
	test r14d, r14d
	setne cl
	test rax, rax
	setne dl
	xor ebx, ebx
	and dl, cl
	cmp dl, 1
	jne .L144bee
	mov edx, dword ptr [GAME_EB58060]
	mov ecx, r14d
	imul rdx, rcx
	mov r14, qword ptr [rax + rdx]
	jmp .L144bf1
.L144bee:
	xor r14d, r14d
.L144bf1:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L144c4a
	mov al, byte ptr [r14 + 153]
	and al, 7
	add al, -5
	cmp al, 2
	jb .L144c4a
	vmovss xmm0, dword ptr [rip + int_2407dc]
	xor ecx, ecx
.L144c16:
	mov rax, rcx
	cmp rcx, 3
	je .L144c41
	vmovss xmm1, dword ptr [r14 + 4*rax + 48]
	vmovss xmm2, dword ptr [r14 + 4*rax + 64]
	vucomiss xmm2, xmm1
	jb .L144c41
	vsubss xmm1, xmm2, xmm1
	lea rcx, [rax + 1]
	vucomiss xmm0, xmm1
	jae .L144c16
.L144c41:
	xor ebx, ebx
	cmp rax, 3
	setae bl
.L144c4a:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_model_large_enough, . - is_model_large_enough
.endif

// Binary searches a game table of 104-byte records for a hash.
.ifndef FROM_C_find_record_by_hash
	.section .text.find_record_by_hash,"ax",@progbits
	.globl find_record_by_hash
	.type find_record_by_hash,@function
find_record_by_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edi
	mov edi, GAME_E0EDB10
	call read_game_global_pointer
	mov r15, rax
	test rax, rax
	je .L144f21
	mov r14, qword ptr [r15 + 88]
	jmp .L144f24
.L144f21:
	xor r14d, r14d
.L144f24:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L144f39
	movzx esi, word ptr [r15 + 96]
	dec esi
	jmp .L144f3c
.L144f39:
	push -1
	pop rsi
.L144f3c:
	xor ecx, ecx
	push 2
	pop rdi
	xor r8d, r8d
.L144f44:
	cmp r8d, esi
	jg .L144f89
	lea eax, [r8 + rsi]
	cdq
	idiv edi
	movsxd rdx, eax
	imul r9, rdx, 104
	mov edx, dword ptr [r14 + r9]
	cmp edx, ebx
	je .L144f74
	lea r9d, [rax - 1]
	inc eax
	cmp ebx, edx
	cmovb eax, r8d
	cmovb esi, r9d
	mov r8d, eax
	jmp .L144f44
.L144f74:
	mov rbx, qword ptr [r14 + r9 + 8]
	mov rdi, rbx
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	cmovne rcx, rbx
.L144f89:
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size find_record_by_hash, . - find_record_by_hash
.endif

// Chooses which attached prop to drop when there are too many.
.ifndef FROM_C_pick_prop_to_remove
	.section .text.pick_prop_to_remove,"ax",@progbits
	.globl pick_prop_to_remove
	.type pick_prop_to_remove,@function
pick_prop_to_remove:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov eax, edx
	xor r11d, r11d
	sar eax, 31
	andn r10d, eax, edx
	mov edx, 4294967295
	xor eax, eax
.L144fb5:
	cmp r11, r10
	je .L145013
	movzx ebp, byte ptr [rsi + r11]
	movzx r14d, byte ptr [r9]
	xor ebx, ebx
	cmp ecx, ebp
	setne bl
	imul r14, r14, 176
	xor r15d, r15d
.L144fd4:
	cmp r14, r15
	je .L144ff5
	mov r12d, dword ptr [r9 + r15 + 8]
	xor r13d, r13d
	cmp r12d, dword ptr [rdi + 4*r11]
	sete r13b
	add r15, 176
	or ebx, r13d
	jmp .L144fd4
.L144ff5:
	xor r14d, r14d
	cmp ecx, ebp
	mov ebp, r11d
	sete r14b
	add eax, r14d
	test edx, edx
	cmovns ebp, edx
	test ebx, ebx
	cmove edx, ebp
	inc r11
	jmp .L144fb5
.L145013:
	test ecx, ecx
	je .L145031
	add eax, r8d
	xor esi, esi
	cmp ecx, 1
	setne sil
	inc esi
	cmp eax, esi
	mov eax, 4294967295
	cmova eax, edx
	jmp .L145036
.L145031:
	mov eax, 4294967295
.L145036:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size pick_prop_to_remove, . - pick_prop_to_remove
.endif

// Logs and removes a prop a player's body put down.
.ifndef FROM_C_drop_remote_body_prop
	.section .text.drop_remote_body_prop,"ax",@progbits
	.globl drop_remote_body_prop
	.type drop_remote_body_prop,@function
drop_remote_body_prop:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	movsxd r15, edx
	movzx esi, byte ptr [rdi]
	mov r14, rdi
	lea rdi, [rip + aRvPropsDSBodyP]
	xor eax, eax
	mov edx, dword ptr [rbx + 4*r15 + 152]
	call write_log_line
	mov rsi, qword ptr [rbx + 8*r15 + 8]
	add r14, 16
	mov rdi, r14
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp query_item_by_guid
	.size drop_remote_body_prop, . - drop_remote_body_prop
.endif

// Sets a player's fighting style on the ped to match their model.
.ifndef FROM_C_apply_fight_style
	.section .text.apply_fight_style,"ax",@progbits
	.globl apply_fight_style
	.type apply_fight_style,@function
apply_fight_style:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	call get_entity_from_handle
	mov r15, rax
	test rax, rax
	je .L1453d4
	mov r14, qword ptr [r15 + 32]
	jmp .L1453d7
.L1453d4:
	xor r14d, r14d
.L1453d7:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L1453ef
	mov rdi, r14
	call get_protagonist_index
	test eax, eax
	js .L1453fe
.L1453ef:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1453fe:
	mov rdi, r15
	call is_ped_safe_to_use
	test eax, eax
	je .L1453ef
	mov r12d, dword ptr [r15 + 156]
	mov eax, GAME_CODE_5421A0
	mov edi, r12d
	call rax
	test rax, rax
	je .L145428
	mov eax, dword ptr [rax + 68744]
	jmp .L14542a
.L145428:
	xor eax, eax
.L14542a:
	cmp dword ptr [rip + int_2e2554], 0
	mov r13d, 521923605
	jne .L145471
	cmp dword ptr [rip + int_2e2558], 0
	mov r13d, 134958747
	jne .L145471
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_MALE
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov dword ptr [rbp - 44], eax
	call call_native_int
	test al, 1
	mov eax, 521923605
	cmove r13d, eax
	mov eax, dword ptr [rbp - 44]
.L145471:
	cmp eax, r13d
	je .L1453ef
	movzx r15d, word ptr [r15 + 248]
	mov dword ptr [rbp - 44], eax
	mov eax, GAME_CODE_257D3E0
	mov edi, r12d
	call rax
	mov ecx, GAME_CODE_2574940
	mov edi, r12d
	mov esi, r15d
	mov edx, eax
	call rcx
	mov r15d, eax
	mov eax, dword ptr [rbp - 44]
	test eax, eax
	je .L1454c8
	cmp eax, r15d
	je .L1454c8
	cmp eax, dword ptr [r14 + 604]
	je .L1454c8
	cmp eax, 521923605
	je .L1454c8
	cmp eax, 134958747
	jne .L1453ef
.L1454c8:
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_HUMAN
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	mov eax, dword ptr [rbp - 44]
	je .L1453ef
	mov r12d, r13d
	push 3
	pop rdx
	mov rsi, rbx
	mov edi, NATIVE_SET_PED_BRAWLING_STYLE
	mov rcx, r12
	xor r8d, r8d
	xor r9d, r9d
	mov ebx, eax
	call call_native_int
	mov rsi, qword ptr [r14 + 96]
	mov edx, ebx
	mov ecx, r15d
	lea rdi, [rip + aFightModelXSty]
	mov r8, r12
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
	.size apply_fight_style, . - apply_fight_style
.endif

// Tests action flags to decide whether it applies.
.ifndef FROM_C_is_fight_action_allowed
	.section .text.is_fight_action_allowed,"ax",@progbits
	.globl is_fight_action_allowed
	.type is_fight_action_allowed,@function
is_fight_action_allowed:
	mov ecx, dword ptr [rdi + 4]
	xor eax, eax
	bt ecx, 8
	jb .L145557
	test ecx, 196608
	jne .L145556
	mov ecx, 16777216
	and ecx, dword ptr [rdi]
	je .L145556
.L14554d:
	xor eax, eax
	test sil, 32
	sete al
.L145556:
	ret
.L145557:
	test ecx, 196608
	je .L14554d
	jmp .L145556
	.size is_fight_action_allowed, . - is_fight_action_allowed
.endif

// Returns the hash only when the game knows it.
.ifndef FROM_C_validate_model_hash
	.section .text.validate_model_hash,"ax",@progbits
	.globl validate_model_hash
	.type validate_model_hash,@function
validate_model_hash:
	test edi, edi
	je .L145586
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov eax, GAME_CODE_1A66760
	xor esi, esi
	xor edx, edx
	mov ebx, edi
	call rax
	and eax, 1
	neg eax
	and eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L145586:
	xor eax, eax
	ret
	.size validate_model_hash, . - validate_model_hash
.endif
