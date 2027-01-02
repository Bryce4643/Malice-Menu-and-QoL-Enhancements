// The exact code of menu/faces.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Finds the facial animation data of a ped and checks it.
.ifndef FROM_C_find_face_pose_buffer
	.section .text.find_face_pose_buffer,"ax",@progbits
	.globl find_face_pose_buffer
	.type find_face_pose_buffer,@function
find_face_pose_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	call is_valid_pointer
	mov qword ptr [rbp - 48], rbx
	test eax, eax
	je .Ldf31b
	movzx eax, byte ptr [GAME_EA7DA48]
	movzx eax, byte ptr [r14 + rax + 192]
	cmp rax, 255
	je .Ldf31b
	mov r15, qword ptr [r14 + 8*rax + 16]
	jmp .Ldf31e
.Ldf31b:
	xor r15d, r15d
.Ldf31e:
	mov rdi, r15
	call is_valid_pointer
	xor r12d, r12d
	test eax, eax
	je .Ldf333
	mov r14, qword ptr [r15 + 40]
	jmp .Ldf336
.Ldf333:
	xor r14d, r14d
.Ldf336:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Ldf350
	mov r12d, dword ptr [r15 + 32]
	cmp r12d, 16
	ja .Ldf42a
.Ldf350:
	xor eax, eax
	push 40
	pop rcx
	xor edx, edx
.Ldf357:
	cmp edx, r12d
	je .Ldf42c
	mov rsi, rcx
	mov rdi, r14
.Ldf366:
	cmp rsi, 680
	je .Ldf388
	cmp byte ptr [rdi], 0
	js .Ldf37f
	cmp dword ptr [r14 + rsi - 24], 2247145884
	je .Ldf393
.Ldf37f:
	inc rdi
	add rsi, 40
	jmp .Ldf366
.Ldf388:
	inc edx
	add r14, 656
	jmp .Ldf357
.Ldf393:
	mov r12, qword ptr [r14 + rsi - 16]
	movzx r13d, word ptr [r14 + rsi - 8]
	mov r14d, dword ptr [r14 + rsi]
	xor r15d, r15d
	mov rdi, r12
	test r14d, r14d
	mov ebx, r13d
	cmovg ebx, r15d
	call is_valid_pointer
	test eax, eax
	je .Ldf3cf
	lea eax, [r14 + rbx - 1]
	test eax, eax
	js .Ldf3cf
	cmp eax, r13d
	jge .Ldf3cf
	mov eax, eax
	mov r15, qword ptr [r12 + 8*rax]
.Ldf3cf:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Ldf3e4
	mov r14, qword ptr [r15]
	mov r15, qword ptr [r15 + 8]
	jmp .Ldf3ea
.Ldf3e4:
	xor r14d, r14d
	xor r15d, r15d
.Ldf3ea:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Ldf3fb
	mov r12, qword ptr [r15]
	jmp .Ldf3fe
.Ldf3fb:
	xor r12d, r12d
.Ldf3fe:
	mov rdi, r14
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	test r14b, 15
	jne .Ldf42c
	test ecx, ecx
	je .Ldf42c
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Ldf42a
	cmp dword ptr [r15 + 48], 8192
	jbe .Ldf43b
.Ldf42a:
	xor eax, eax
.Ldf42c:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ldf43b:
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax], r14
	mov rax, r15
	jmp .Ldf42c
	.size find_face_pose_buffer, . - find_face_pose_buffer
.endif

// Indexes the facial controls of a face rig and hashes its layout.
.ifndef FROM_C_build_face_control_map
	.section .text.build_face_control_map,"ax",@progbits
	.globl build_face_control_map
	.type build_face_control_map,@function
build_face_control_map:
	mov rax, qword ptr [rsi]
	mov ecx, dword ptr [rsi + 52]
	mov rdx, qword ptr [rdi]
	test rdx, rdx
	je .Ldf45c
	cmp rdx, qword ptr [rsi + 40]
	jne .Ldf45c
	ret
.Ldf45c:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov edx, dword ptr [rsi + 48]
	and word ptr [rdi + 8], 0
	shr ecx, 2
	xor r8d, r8d
	mov r9d, 3
	xor r11d, r11d
	xor ebx, ebx
.Ldf47f:
	cmp rbx, rdx
	je .Ldf54a
	imul r15d, ebx, 12
	mov ebp, r9d
	lea r14d, [r15 + 8]
	movzx r14d, byte ptr [rax + r14]
	cmp r14d, 2
	je .Ldf4b5
	cmp r14d, 3
	jne .Ldf4ab
	mov ebp, 2
	jmp .Ldf4b5
.Ldf4ab:
	xor ebp, ebp
	cmp r14b, 4
	sete bpl
.Ldf4b5:
	mov r14d, dword ptr [rax + r15]
	mov r12d, dword ptr [rax + r15 + 4]
	movzx r15d, word ptr [rax + r15 + 10]
	cmp r12d, 911031259
	je .Ldf4df
	cmp r12d, 770636509
	jne .Ldf542
	cmp r14d, 3532038497
	jne .Ldf542
.Ldf4df:
	test ebp, ebp
	je .Ldf542
	movzx r13d, r15w
	add r13d, ebp
	cmp r13d, ecx
	ja .Ldf542
	movzx r13d, r11w
	add r13d, ebp
	cmp r13d, 128
	ja .Ldf542
	cmp r12d, 911031259
	mov r13d, ebp
	sete r12b
.Ldf50d:
	sub r13d, 1
	jb .Ldf532
	movzx r10d, r11w
	inc r11d
	mov byte ptr [rdi + r10 + 268], r12b
	mov word ptr [rdi + 8], r11w
	mov word ptr [rdi + 2*r10 + 12], r15w
	inc r15d
	jmp .Ldf50d
.Ldf532:
	xor r14d, r8d
	imul r8d, r14d, 16777619
	add ebp, r8d
	mov r8d, ebp
.Ldf542:
	inc rbx
	jmp .Ldf47f
.Ldf54a:
	mov eax, r8d
	mov ecx, 1
	shr eax, 16
	xor eax, r8d
	test ax, ax
	cmovne ecx, eax
	mov word ptr [rdi + 10], cx
	mov rax, qword ptr [rsi + 40]
	mov qword ptr [rdi], rax
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_face_control_map, . - build_face_control_map
.endif

// Blends the received facial values onto a ped's face.
.ifndef FROM_C_blend_face_pose_values
	.section .text.blend_face_pose_values,"ax",@progbits
	.globl blend_face_pose_values
	.type blend_face_pose_values,@function
blend_face_pose_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov ebx, esi
	lea eax, [rbx + rbx]
	test dword ptr [rip + remote_pose_part_mask], eax
	je .Ldf729
	mov r15, qword ptr [rdi + 4128]
	mov r14, rdi
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Ldf5dc
	mov eax, dword ptr [GAME_EB99614]
	cmp eax, dword ptr [r14 + 4136]
	jne .Ldf5dc
	movzx eax, byte ptr [GAME_EA7DA38]
	movzx eax, byte ptr [r15 + rax + 192]
	cmp rax, 255
	je .Ldf5dc
	mov r12, qword ptr [r15 + 8*rax + 16]
	jmp .Ldf5df
.Ldf5dc:
	xor r12d, r12d
.Ldf5df:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Ldf5f5
	mov r15, qword ptr [r12 + 168]
	jmp .Ldf5f8
.Ldf5f5:
	xor r15d, r15d
.Ldf5f8:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	sete al
	test r15b, 3
	setne cl
	or cl, al
	jne .Ldf61a
	mov r12, qword ptr [r12 + 176]
	jmp .Ldf61d
.Ldf61a:
	xor r12d, r12d
.Ldf61d:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Ldf729
	mov rdi, qword ptr [r12]
	call is_valid_pointer
	test eax, eax
	je .Ldf729
	cmp dword ptr [r12 + 48], 8192
	ja .Ldf729
	lea rdi, [r14 + 3728]
	mov rsi, r12
	call build_face_control_map
	test r15, r15
	je .Ldf729
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [r14 + 24]
	jae .Ldf729
	movzx eax, word ptr [r14 + 6976]
	mov qword ptr [rbp - 56], rax
	cmp ax, word ptr [r14 + 3736]
	jne .Ldf729
	movzx eax, word ptr [r14 + 6978]
	cmp ax, word ptr [r14 + 3738]
	jne .Ldf729
	xor r13d, r13d
.Ldf6a8:
	cmp qword ptr [rbp - 56], r13
	je .Ldf713
	movzx r12d, word ptr [r14 + 2*r13 + 3740]
	vmovss xmm0, dword ptr [r15 + 4*r12]
	vmovss dword ptr [rbp - 44], xmm0
	call is_finite_float
	vxorps xmm0, xmm0, xmm0
	test eax, eax
	je .Ldf6d4
	vmovss xmm0, dword ptr [rbp - 44]
.Ldf6d4:
	cmp byte ptr [r14 + r13 + 3996], 0
	je .Ldf70e
	cmp byte ptr [r14 + r13 + 6980], 0
	je .Ldf6f6
	vmovss xmm1, dword ptr [r14 + 4*r13 + 7108]
	jmp .Ldf6fe
.Ldf6f6:
	vxorps xmm1, xmm1, xmm1
	test eax, eax
	je .Ldf70e
.Ldf6fe:
	vsubss xmm1, xmm1, xmm0
	vfmadd132ss xmm1, xmm0, dword ptr [r14 + 24]
	vmovss dword ptr [r15 + 4*r12], xmm1
.Ldf70e:
	inc r13
	jmp .Ldf6a8
.Ldf713:
	xor eax, eax
	cmp ebx, 1
	lea rcx, [rip + input_event_counters]
	setne al
	shl eax, 4
	inc dword ptr [rax + rcx + 48]
.Ldf729:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size blend_face_pose_values, . - blend_face_pose_values
.endif

// Checks that the sender's face layout hash fits this face rig.
.ifndef FROM_C_does_face_map_match
	.section .text.does_face_map_match,"ax",@progbits
	.globl does_face_map_match
	.type does_face_map_match,@function
does_face_map_match:
	mov rcx, rdi
	mov rdi, qword ptr [rdi]
	xor eax, eax
	test rdi, rdi
	je .Ldf789
	cmp word ptr [rcx + 8], 0
	je .Ldf789
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rsi, qword ptr [rsi + 440]
	mov rbx, qword ptr [rdx - 32]
	call hash_two_values
	mov rcx, rax
	xor eax, eax
	cmp rbx, rcx
	sete al
	add rsp, 8
	pop rbx
	pop rbp
.Ldf789:
	ret
	.size does_face_map_match, . - does_face_map_match
.endif

// Unsure: walks a chain of checked structures to one data block.
.ifndef FROM_C_find_nested_ped_data
	.section .text.find_nested_ped_data,"ax",@progbits
	.globl find_nested_ped_data
	.type find_nested_ped_data,@function
find_nested_ped_data:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea esi, [8*rsi + 544]
	call read_pointer_at_offset
	test rax, rax
	je .Lf952d
	cmp dword ptr [rax + 464], 29
	ja .Lf952d
	mov rdi, rax
	mov esi, 480
	call read_pointer_at_offset
	test rax, rax
	je .Lf952d
	mov rbx, rax
	movzx eax, word ptr [rax + 12]
	and eax, 4095
	cmp ax, 4
	jne .Lf952d
	movzx eax, word ptr [rbx + 16]
	and eax, 8064
	cmp ax, 4992
	jne .Lf952d
	push 24
	pop rsi
	mov rdi, rbx
	call read_pointer_at_offset
	mov ecx, dword ptr [rbx + 8]
	test rax, rax
	sete dl
	lea esi, [rcx - 1025]
	cmp esi, 4294966281
	setb sil
	or sil, dl
	jne .Lf952d
	mov edi, dword ptr [rax + 8]
	mov edx, edi
	and edx, 3489660927
	cmp edx, 3145768
	jne .Lf952d
	shr edi, 28
	mov edx, dword ptr [rax + 12]
	imul edi, edi, 48
	movzx esi, dx
	add edi, 40
	cmp esi, edi
	jne .Lf952d
	mov r8d, edx
	mov edi, edx
	and r8d, 268369920
	shr edi, 28
	cmp r8d, 2097152
	setne r8b
	test edi, edi
	sete r9b
	or r9b, r8b
	cmp edx, 1073741824
	setae dl
	or dl, r9b
	jne .Lf952d
	mov edx, edi
	shl ecx, 2
	shl edx, 5
	add edx, esi
	cmp edx, ecx
	jbe .Lf953b
.Lf952d:
	xor ecx, ecx
.Lf952f:
	xor edx, edx
.Lf9531:
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lf953b:
	mov r8d, dword ptr [rax + 16]
	xor ecx, ecx
	movzx r9d, r8w
	cmp edx, r9d
	jne .Lf952f
	and r8d, 268369920
	mov edx, 0
	cmp r8d, 6029312
	jne .Lf9531
	add rax, rsi
	mov edx, edi
	mov rcx, rax
	jmp .Lf9531
	.size find_nested_ped_data, . - find_nested_ped_data
.endif

// Finds a record by address and 24-byte key.
.ifndef FROM_C_find_keyed_record
	.section .text.find_keyed_record,"ax",@progbits
	.globl find_keyed_record
	.type find_keyed_record,@function
find_keyed_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13d, esi
	mov rbx, rdx
	mov r14, rdi
	xor r15d, r15d
	shl r13, 5
.Lf95b2:
	cmp r13, r15
	je .Lf95dc
	mov r12d, r15d
	and r12d, -32
	add r12, r14
	cmp r12, qword ptr [rbx]
	jne .Lf95d6
	mov rdi, r12
	lea rsi, [rbx + 32]
	call are_keys_equal
	test eax, eax
	jne .Lf95df
.Lf95d6:
	add r15, 32
	jmp .Lf95b2
.Lf95dc:
	xor r12d, r12d
.Lf95df:
	mov rax, r12
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_keyed_record, . - find_keyed_record
.endif

// Compares two 24-byte keys.
.ifndef FROM_C_are_keys_equal
	.section .text.are_keys_equal,"ax",@progbits
	.globl are_keys_equal
	.type are_keys_equal,@function
are_keys_equal:
	push rbp
	mov rbp, rsp
	push 24
	pop rdx
	call memcmp
	xor ecx, ecx
	test eax, eax
	sete cl
	mov eax, ecx
	pop rbp
	ret
	.size are_keys_equal, . - are_keys_equal
.endif

// Returns a correction from the brightness difference of two colors.
.ifndef FROM_C_compute_skin_brightness_correction
	.section .text.compute_skin_brightness_correction,"ax",@progbits
	.globl compute_skin_brightness_correction
	.type compute_skin_brightness_correction,@function
compute_skin_brightness_correction:
	movzx eax, byte ptr [rdi + 4]
	movzx ecx, byte ptr [rdi + 5]
	movzx edx, byte ptr [rsi + 5]
	imul eax, eax, 54
	imul ecx, ecx, 183
	imul edx, edx, 183
	add ecx, eax
	movzx eax, byte ptr [rdi + 6]
	imul eax, eax, 19
	add eax, ecx
	movzx ecx, byte ptr [rsi + 4]
	imul ecx, ecx, 54
	add edx, ecx
	movzx ecx, byte ptr [rsi + 6]
	imul ecx, ecx, 19
	add ecx, edx
	mov edx, eax
	sub edx, ecx
	cmp edx, 1536
	jg .Lf965d
	mov esi, ecx
	vxorps xmm0, xmm0, xmm0
	sub esi, eax
	cmp esi, 1537
	jge .Lf965d
	ret
.Lf965d:
	vcvtsi2ss xmm0, xmm15, edx
	vmulss xmm0, xmm0, dword ptr [rip + faces_int_24017c]
	add ecx, eax
	vbroadcastss xmm2, dword ptr [rip + int_23ff28]
	vcvtsi2ss xmm1, xmm15, ecx
	vdivss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_240afc]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23ff28]
	vblendvps xmm0, xmm1, xmm2, xmm0
	ret
	.size compute_skin_brightness_correction, . - compute_skin_brightness_correction
.endif

// Returns green as a share of the color.
.ifndef FROM_C_get_green_share_of_color
	.section .text.get_green_share_of_color,"ax",@progbits
	.globl get_green_share_of_color
	.type get_green_share_of_color,@function
get_green_share_of_color:
	movzx edx, byte ptr [rdi + 4]
	movzx eax, byte ptr [rdi + 5]
	movzx ecx, byte ptr [rdi + 6]
	vxorps xmm0, xmm0, xmm0
	add edx, eax
	add ecx, edx
	je .Lf96ba
	vcvtsi2ss xmm0, xmm15, eax
	vcvtsi2ss xmm1, xmm15, ecx
	vdivss xmm0, xmm0, xmm1
.Lf96ba:
	ret
	.size get_green_share_of_color, . - get_green_share_of_color
.endif

// Turns a value into a weight that fades around 0.21.
.ifndef FROM_C_get_tone_blend_weight
	.section .text.get_tone_blend_weight,"ax",@progbits
	.globl get_tone_blend_weight
	.type get_tone_blend_weight,@function
get_tone_blend_weight:
	vmovss xmm1, dword ptr [rip + int_240a60]
	vcvtsi2ss xmm0, xmm15, edi
	vxorps xmm2, xmm2, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xbc,0x69,0x14,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x13,0x6c,0x14,0x00
.endif
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vandps xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_23fd10]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x7e,0x70,0x14,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xd1,0x72,0x14,0x00
.endif
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
	ret
	.size get_tone_blend_weight, . - get_tone_blend_weight
.endif

// Unsure: reads an id and count from a ped's appearance data.
.ifndef FROM_C_read_ped_head_values
	.section .text.read_ped_head_values,"ax",@progbits
	.globl read_ped_head_values
	.type read_ped_head_values,@function
read_ped_head_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_985520
	mov rbx, rsi
	call rax
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	xor r14d, r14d
	test eax, eax
	je .Lf9ac7
	mov r12d, dword ptr [r15 + 340]
	lea eax, [r12 - 1]
	cmp eax, 22
	ja .Lf9aca
	mov r15, qword ptr [r15 + 344]
	jmp .Lf9acd
.Lf9ac7:
	xor r12d, r12d
.Lf9aca:
	xor r15d, r15d
.Lf9acd:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Lf9aff
	mov r15, qword ptr [r15]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Lf9aff
	mov rax, qword ptr [r15 + 992]
	mov r14d, r12d
	mov qword ptr [rbx], rax
	mov eax, dword ptr [r15 + 1000]
	mov dword ptr [rbx + 8], eax
.Lf9aff:
	mov eax, r14d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size read_ped_head_values, . - read_ped_head_values
.endif

// Captures the face items without their kits.
.ifndef FROM_C_strip_face_kits
	.section .text.strip_face_kits,"ax",@progbits
	.globl strip_face_kits
	.type strip_face_kits,@function
strip_face_kits:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r13, rdi
	lea rdi, [rip + preview_ped_handle]
	mov r15d, esi
	call get_entity_from_handle
	xor r12d, r12d
	cmp rax, qword ptr [rip + preview_applied_ped]
	jne .Lfaa95
	mov r12d, dword ptr [rip + data_2d152c]
	xor eax, eax
	test r12d, r12d
	jne .Lfaa5e
	mov rsi, qword ptr [rip + worn_item_buffer]
	lea rdi, [rip + preview_ped_handle]
	call read_worn_items
.Lfaa5e:
	and dword ptr [rbp - 64], 0
	and qword ptr [rbp - 72], 0
	and qword ptr [rbp - 96], 0
	and dword ptr [rbp - 88], 0
	test r12d, r12d
	je .Lfaa84
	mov rcx, qword ptr [rip + outfit_kit_count_pointer]
	cmp dword ptr [rcx + 4], 0
	je .Lfaa92
	jmp .Lfaaa7
.Lfaa84:
	lea ecx, [rax - 256]
	cmp ecx, 4294967043
	jae .Lfaaa7
.Lfaa92:
	xor r12d, r12d
.Lfaa95:
	mov eax, r12d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lfaaa7:
	mov rcx, qword ptr [rip + worn_item_buffer]
	mov edx, eax
	lea rbx, [rip + faces_data_26c480]
	sar edx, 31
	andn r14d, edx, eax
	xor eax, eax
.Lfaac1:
	cmp rax, r14
	je .Lfab05
	mov rsi, rax
	xor edi, edi
	shl rsi, 4
	lea rdx, [rcx + rsi]
	mov esi, dword ptr [rcx + rsi + 8]
.Lfaad7:
	cmp rdi, 12
	je .Lfab00
	cmp esi, dword ptr [rdi + rbx]
	jne .Lfaafa
	cmp dword ptr [rbp + rdi - 72], 0
	jne .Lfaa92
	mov r8d, dword ptr [rdx]
	mov dword ptr [rbp + rdi - 72], r8d
	mov r8d, dword ptr [rdx + 4]
	mov dword ptr [rbp + rdi - 96], r8d
.Lfaafa:
	add rdi, 4
	jmp .Lfaad7
.Lfab00:
	inc rax
	jmp .Lfaac1
.Lfab05:
	mov qword ptr [rbp - 56], r13
	xor r13d, r13d
	mov dword ptr [rbp - 44], r12d
.Lfab10:
	cmp r13, 12
	je .Lfab5f
	test r12d, r12d
	jne .Lfab27
	cmp dword ptr [rbp + r13 - 72], 0
	je .Lfaa92
.Lfab27:
	test r15d, r15d
	je .Lfab32
	cmp r13, 4
	jne .Lfab55
.Lfab32:
	mov rax, qword ptr [rbp - 56]
	xor r12d, r12d
	mov edi, dword ptr [rax + r13]
	test edi, edi
	je .Lfaa95
	call get_item_category_hash
	cmp eax, dword ptr [r13 + rbx]
	jne .Lfaa95
.Lfab55:
	mov r12d, dword ptr [rbp - 44]
	add r13, 4
	jmp .Lfab10
.Lfab5f:
	shl r14, 4
	xor r12d, r12d
.Lfab66:
	cmp r14, r12
	je .Lfabd7
	mov r13, qword ptr [rip + worn_item_buffer]
	mov edi, dword ptr [r13 + r12 + 8]
	call find_item_info_record
	test rax, rax
	je .Lfabd1
	mov al, byte ptr [rax + 18]
	add al, -2
	cmp al, 4
	ja .Lfabd1
	mov esi, dword ptr [r13 + r12 + 12]
	test esi, esi
	je .Lfabd1
	mov rdi, qword ptr [rip + ped_appearance_data]
	mov qword ptr [rbp - 80], rdi
	call does_list_contain_item
	test eax, eax
	je .Lfabd1
	mov r13d, dword ptr [r13 + r12]
	mov rdi, qword ptr [rbp - 80]
	mov esi, r13d
	call does_list_contain_item
	test eax, eax
	jne .Lfabd1
	mov esi, dword ptr [rip + captured_outfit_header]
	lea rdi, [rip + preview_ped_handle]
	mov edx, r13d
	call remove_outfit_kit
.Lfabd1:
	add r12, 16
	jmp .Lfab66
.Lfabd7:
	mov rax, qword ptr [rip + ped_appearance_data]
	xor r12d, r12d
	mov r13d, dword ptr [rax + 76]
	lea ecx, [r13 - 256]
	cmp ecx, 4294967041
	jb .Lfaa95
	mov rax, qword ptr [rax + 80]
	test rax, rax
	je .Lfaa95
	mov r12, qword ptr [rip + outfit_work_buffer]
	xor ecx, ecx
.Lfac0e:
	cmp r13, rcx
	je .Lfac28
	mov edx, dword ptr [rax + 8*rcx]
	mov dword ptr [r12 + 8*rcx], edx
	mov edx, dword ptr [rax + 8*rcx + 4]
	mov dword ptr [r12 + 8*rcx + 4], edx
	inc rcx
	jmp .Lfac0e
.Lfac28:
	cmp dword ptr [rbp - 44], 0
	jne .Lfac79
	lea rdi, [rip + aFaceUnkitCaptu]
	mov esi, r13d
	xor eax, eax
	call write_log_line
	mov rdi, qword ptr [rip + ped_appearance_data]
	mov esi, r13d
	call save_outfit_tag_maps
	mov rdi, qword ptr [rip + outfit_kit_count_pointer]
	movsxd rdx, eax
	shl rdx, 3
	mov dword ptr [rdi], eax
	mov dword ptr [rdi + 4], 1
	add rdi, 8
	mov r12, qword ptr [rip + outfit_work_buffer]
	mov rsi, r12
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xbe,0x53,0xf0,0xff
.else
	.byte 0x67,0xe8,0x99,0x51,0xf0,0xff
.endif
.Lfac79:
	test r15d, r15d
	je .Lfad51
	xor r9d, r9d
	push 1
	pop r8
	xor r15d, r15d
	xor r14d, r14d
.Lfac8f:
	cmp r9, r13
	je .Lfae1b
	mov r12d, dword ptr [r12 + 8*r9]
	mov qword ptr [rbp - 80], r9
	mov edi, r12d
	call get_item_category_hash
	mov r9, qword ptr [rbp - 80]
	mov r11d, r12d
	push 1
	pop r8
	mov r12, qword ptr [rip + outfit_work_buffer]
	xor ecx, ecx
	xor edx, edx
	lea r10, [rip + preview_item_pair]
.Lfacc5:
	cmp rcx, 12
	je .Lfad49
	cmp eax, dword ptr [rcx + rbx]
	jne .Lfacf6
	bt r14d, edx
	jb .Lfae1b
	cmp dword ptr [rbp - 44], 0
	shlx esi, r8d, edx
	je .Lfacfb
	or esi, r14d
	mov edi, r9d
	mov r14d, esi
	cmp rcx, 4
	jne .Lfad23
	jmp .Lfad3b
.Lfacf6:
	mov edi, r15d
	jmp .Lfad3b
.Lfacfb:
	cmp r11d, dword ptr [rbp + rcx - 72]
	jne .Lfae1b
	or esi, r14d
	cmp rcx, 4
	jne .Lfad14
	mov edi, r9d
	jmp .Lfad38
.Lfad14:
	mov edi, dword ptr [r12 + 8*r9 + 4]
	cmp edi, dword ptr [rbp + rcx - 96]
	jne .Lfae18
.Lfad23:
	mov rdi, qword ptr [rbp - 56]
	mov dword ptr [rdi + rcx], r11d
	mov edi, dword ptr [r12 + 8*r9 + 4]
	mov dword ptr [rcx + r10 + 44], edi
	mov edi, r15d
.Lfad38:
	mov r14d, esi
.Lfad3b:
	add rcx, 4
	inc edx
	mov r15d, edi
	jmp .Lfacc5
.Lfad49:
	inc r9
	jmp .Lfac8f
.Lfad51:
	mov rax, qword ptr [rip + ped_appearance_data]
	xor ebx, ebx
	and dword ptr [rax + 76], 0
.Lfad5e:
	cmp rbx, 3
	je .Lfad89
	mov rax, qword ptr [rbp - 56]
	mov rdi, qword ptr [rip + ped_appearance_data]
	mov edx, 1155669136
	mov esi, dword ptr [rax + 4*rbx]
	call append_item_to_list
	inc rbx
	test eax, eax
	je .Lfaa92
	jmp .Lfad5e
.Lfad89:
	xor ebx, ebx
.Lfad8b:
	cmp ebx, 2
	je .Lfae62
	xor r14d, r14d
.Lfad97:
	cmp r13, r14
	je .Lfae11
	mov rax, qword ptr [rip + outfit_work_buffer]
	mov r15d, dword ptr [rax + 8*r14]
	mov edi, r15d
	call get_item_category_hash
	test r15d, r15d
	je .Lfae0c
	cmp eax, 2532159068
	je .Lfae0c
	cmp eax, 3928274014
	je .Lfae0c
	cmp eax, 931844364
	je .Lfae0c
	mov edi, eax
	call find_item_info_record
	xor ecx, ecx
	test rax, rax
	je .Lfade5
	mov al, byte ptr [rax + 18]
	cmp al, 2
	jb .Lfade5
	xor ecx, ecx
	cmp al, 7
	setb cl
.Lfade5:
	cmp ecx, ebx
	jne .Lfae0c
	mov rax, qword ptr [rip + outfit_work_buffer]
	mov rdi, qword ptr [rip + ped_appearance_data]
	mov esi, r15d
	mov edx, dword ptr [rax + 8*r14 + 4]
	call append_item_to_list
	test eax, eax
	je .Lfaa92
.Lfae0c:
	inc r14
	jmp .Lfad97
.Lfae11:
	inc ebx
	jmp .Lfad8b
.Lfae18:
	mov r14d, esi
.Lfae1b:
	xor r12d, r12d
	cmp r9, r13
	jb .Lfaa95
	cmp r14d, 7
	jne .Lfaa95
	mov rax, qword ptr [rip + ped_appearance_data]
	mov rcx, qword ptr [rbp - 56]
	add r15d, r15d
	mov edx, 1155669136
	mov r12d, r8d
	mov rax, qword ptr [rax + 80]
	mov ecx, dword ptr [rcx + 4]
	mov dword ptr [rax + 4*r15], ecx
	mov dword ptr [rip + faces_int_2de9a8], edx
	mov dword ptr [rax + 4*r15 + 4], edx
	jmp .Lfaa95
.Lfae62:
	mov r15, qword ptr [rip + ped_appearance_data]
	xor ebx, ebx
.Lfae6b:
	cmp rbx, 3
	je .Lfaead
	mov rax, qword ptr [rbp - 56]
	mov rdi, r15
	mov r14d, dword ptr [rax + 4*rbx]
	mov esi, r14d
	call does_list_contain_item
	xor r12d, r12d
	test eax, eax
	je .Lfaa95
	mov esi, dword ptr [rbp + 4*rbx - 72]
	cmp esi, r14d
	je .Lfaea8
	mov rdi, r15
	call does_list_contain_item
	test eax, eax
	jne .Lfaa95
.Lfaea8:
	inc rbx
	jmp .Lfae6b
.Lfaead:
	xor r14d, r14d
.Lfaeb0:
	cmp r13, r14
	je .Lfaef3
	mov rax, qword ptr [rip + outfit_work_buffer]
	mov ebx, dword ptr [rax + 8*r14]
	mov edi, ebx
	call get_item_category_hash
	cmp eax, 2532159068
	je .Lfaeee
	cmp eax, 3928274014
	je .Lfaeee
	cmp eax, 931844364
	je .Lfaeee
	mov rdi, qword ptr [rip + ped_appearance_data]
	mov esi, ebx
	call does_list_contain_item
	test eax, eax
	je .Lfaef3
.Lfaeee:
	inc r14
	jmp .Lfaeb0
.Lfaef3:
	xor r12d, r12d
	cmp r14, r13
	setae r12b
	jmp .Lfaa95
	.size strip_face_kits, . - strip_face_kits
.endif

// Unsure: runs a chosen face clip or effect action, with explosion and notices.
.ifndef FROM_C_handle_face_and_effect_action
	.section .text.handle_face_and_effect_action,"ax",@progbits
	.globl handle_face_and_effect_action
	.type handle_face_and_effect_action,@function
handle_face_and_effect_action:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov r14d, edi
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 64]
	vmovups ymmword ptr [rbp - 96], ymm0
	vzeroupper
	call get_alive_player_target
	mov rbx, rax
	cmp r14d, 1
	jne .L1882ad
	lea rdi, [rbp - 192]
	call get_effect_target_entity
	test rax, rax
	je .L188493
	movsxd rax, dword ptr [rip + particle_effect_choice]
	lea rcx, [rip + data_27d380]
	xor edi, edi
	xor r9d, r9d
	mov esi, dword ptr [rcx + 8*rax]
	movsxd rax, dword ptr [rip + particle_effect_choice]
	mov edx, dword ptr [rcx + 8*rax + 4]
	movsxd rax, dword ptr [rip + int_2f4c74]
	lea rcx, [rip + data_27a0f0]
	mov r8d, dword ptr [rcx + 4*rax]
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + particle_effect_scale_tenths]
	and dword ptr [rsp], 0
	lea rcx, [rbp - 192]
	vmulss xmm0, xmm0, dword ptr [rip + int_240764]
	call start_particle_effect
	jmp .L188888
.L1882ad:
	test rbx, rbx
	setne al
	cmp r14d, 8
	sete cl
	and cl, al
	cmp cl, 1
	jne .L188456
	cmp dword ptr [rip + faces_int_2f4c7c], 0
	jle .L188881
	call is_model_loaded
	test eax, eax
	je .L188881
	push 9
	pop rdi
	call has_free_effect_slots
	test eax, eax
	je .L188881
	mov r12, qword ptr [rip + tornado_effect_state]
	vxorps xmm0, xmm0, xmm0
	vmovss xmm1, dword ptr [rip + int_23ff68]
	vmovss xmm2, dword ptr [rip + int_23fcc8]
	lea rcx, [rip + data_27d3d0]
	lea r15, [rbp - 208]
	mov rdi, rbx
	mov rsi, r15
	mov r13d, dword ptr [r12 + 828]
	vmovups ymmword ptr [rbp - 144], ymm0
	and qword ptr [rbp - 112], 0
	vxorps xmm0, xmm0, xmm0
	and r13d, 7
	mov eax, r13d
	lea r14, [r12 + 4*rax + 836]
	movsxd rax, dword ptr [rip + faces_int_2f4c7c]
	mov eax, dword ptr [rcx + 4*rax - 4]
	mov qword ptr [rbp - 192], rax
	vzeroupper
	call transform_bound_vertex
	vmovsd xmm1, qword ptr [r15]
	vmovss xmm0, dword ptr [r15 + 8]
	vmovsd qword ptr [rbp - 184], xmm1
	vmovss dword ptr [rbp - 176], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbp - 172], xmm0
	and dword ptr [rbp - 156], 0
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + particle_effect_scale_tenths]
	vmulss xmm0, xmm0, dword ptr [rip + int_240764]
	vmovd eax, xmm0
	mov qword ptr [rbp - 152], rax
	cmp dword ptr [r12 + 800], 0
	je .L1883cc
	call update_effect_asset_states
	mov r12, qword ptr [rip + tornado_effect_state]
	mov r13d, dword ptr [r12 + 828]
	and r13d, 7
.L1883cc:
	mov rsi, qword ptr [r12 + 8*r13 + 872]
	push 8
	pop rdx
	mov rdi, r14
	call remove_tornado_effect
	mov eax, GAME_CODE_2CD14D0
	call rax
	mov rcx, qword ptr [rip + tornado_effect_state]
	mov edi, 3082165970
	mov edx, dword ptr [rcx + 828]
	mov esi, edx
	inc edx
	and esi, 7
	mov qword ptr [rcx + 8*rsi + 872], rax
	mov dword ptr [rcx + 828], edx
	call request_particle_asset
	test eax, eax
	je .L188888
	lea rsi, [rbp - 192]
	push 11
	pop rdx
	lea rbx, [rbp - 96]
	mov edi, NATIVE_START_PTFX_LOOPED_AT_COORD
	mov rcx, rbx
	call call_native_guarded
	mov ebx, dword ptr [rbx]
	mov dword ptr [r14], ebx
	mov esi, dword ptr [rip + effect_color_choice]
	push 7
	pop rdi
	call resolve_effect_color_index
	mov edi, ebx
	mov esi, eax
	call set_looped_effect_color
	jmp .L188888
.L188456:
	cmp r14d, 2
	je .L18850f
	cmp r14d, 7
	je .L1884e3
	cmp r14d, 9
	jne .L188543
	mov rax, qword ptr [rip + tornado_effect_state]
	cmp dword ptr [rax + 828], 0
	je .L188881
	mov dword ptr [rax + 800], 1
	jmp .L188888
.L188493:
	test rbx, rbx
	je .L188881
	cmp dword ptr [rip + effect_target_mode], 0
	je .L188881
	mov eax, dword ptr [rip + effect_target_mode]
	xor ecx, ecx
	lea rbx, [rip + pointer_2253a0]
	cmp eax, 2
	sete cl
	mov rdi, qword ptr [rbx + 8*rcx]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov eax, dword ptr [rip + effect_target_mode]
	xor ecx, ecx
	cmp eax, 2
	sete cl
	mov rdi, qword ptr [rbx + 8*rcx]
	jmp .L188536
.L1884e3:
	mov rax, qword ptr [rip + tornado_effect_state]
	cmp dword ptr [rax + 784], 0
	je .L188881
	call stop_running_animations
	mov rax, qword ptr [rip + tornado_effect_state]
	and dword ptr [rax + 784], 0
	jmp .L188888
.L18850f:
	cmp dword ptr [rip + animation_flag_choice], 0
	je .L188652
	lea rbx, [rip + aAnimationsSetP_0]
.L188523:
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, rbx
.L188536:
	call translate_text
	mov rdi, rax
	jmp .L188883
.L188543:
	test rbx, rbx
	setne al
	cmp r14d, 3
	sete cl
	and cl, al
	cmp cl, 1
	jne .L1885dd
	mov rax, qword ptr [rip + tornado_effect_state]
	cmp dword ptr [rax + 792], 0
	jne .L188881
	call has_free_task_slots
	test eax, eax
	je .L188881
	vmovaps xmm0, xmmword ptr [rbp - 64]
	lea rsi, [rbp - 192]
	lea rcx, [rip + faces_data_27d610]
	vmovaps xmmword ptr [rsi], xmm0
	vmovaps ymm0, ymmword ptr [rip + block_244f80]
	movsxd rax, dword ptr [rip + faces_int_2f4c88]
	mov eax, dword ptr [rcx + 4*rax]
	mov qword ptr [rsi + 16], rax
	vmovups ymmword ptr [rsi + 24], ymm0
	and qword ptr [rsi + 56], 0
	push 8
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_TASK_START_SCENARIO_IN_PLACE_HASH
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [rip + tornado_effect_state]
	mov dword ptr [rax + 788], 1
	jmp .L188888
.L1885dd:
	test rbx, rbx
	setne al
	cmp r14d, 4
	sete cl
	and cl, al
	cmp cl, 1
	jne .L188734
	mov rax, qword ptr [rip + tornado_effect_state]
	cmp dword ptr [rax + 788], 0
	je .L188881
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovaps ymm1, ymmword ptr [rip + block_244a20]
	lea rsi, [rbp - 192]
	vmovaps xmmword ptr [rsi], xmm0
	vmovups ymmword ptr [rsi + 16], ymm1
	and qword ptr [rsi + 48], 0
	push 7
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_CLEAR_PED_TASKS_ADVANCED
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [rip + tornado_effect_state]
	and dword ptr [rax + 788], 0
	jmp .L188888
.L188652:
	cmp dword ptr [rip + faces_int_2cb5e4], 0
	jle .L188881
	mov ecx, dword ptr [rip + faces_int_2cb5e4]
	movsxd rdx, dword ptr [rip + face_preset_group]
	lea rax, [rip + faces_data_27d40c]
	movzx edx, byte ptr [rdx + rax + 1]
	movsxd rsi, dword ptr [rip + face_preset_group]
	movzx esi, byte ptr [rsi + rax]
	sub edx, esi
	cmp ecx, edx
	jg .L188881
	cmp dword ptr [rip + animation_request_state], 0
	mov rcx, qword ptr [rip + tornado_effect_state]
	je .L1886d6
	cmp dword ptr [rip + data_2e2d44], 0
	jne .L1886d6
	mov edx, dword ptr [rcx + 820]
	test edx, edx
	je .L18889a
	mov esi, dword ptr [rip + menu_frame_counter]
	sub esi, edx
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 90
	pop rdx
	mov edi, 180
	cmove edi, edx
	cmp esi, edi
	jae .L18889a
.L1886d6:
	and dword ptr [rcx + 820], 0
	lea rdx, [rip + faces_data_27d420]
	movsxd rcx, dword ptr [rip + face_preset_group]
	mov edi, dword ptr [rdx + 4*rcx]
	movsxd rcx, dword ptr [rip + face_preset_group]
	lea rdx, [rip + faces_data_27d440]
	movzx eax, byte ptr [rcx + rax]
	movsxd rcx, dword ptr [rip + faces_int_2cb5e4]
	add rcx, rax
	mov esi, dword ptr [rdx + 4*rcx - 4]
	push 1
	pop rdx
	call start_animation_with_options
	xor eax, eax
	cmp dword ptr [rip + animation_request_state], 0
	mov rcx, qword ptr [rip + tornado_effect_state]
	setne al
	mov dword ptr [rcx + 784], eax
	jmp .L188888
.L188734:
	test rbx, rbx
	setne al
	cmp r14d, 5
	sete cl
	and cl, al
	cmp cl, 1
	jne .L188836
	cmp dword ptr [rip + face_preset_choice], 0
	jle .L188881
	mov eax, dword ptr [rip + face_preset_choice]
	cmp eax, 58
	jg .L188881
	vmovaps xmm0, xmmword ptr [rbp - 64]
	lea r14, [rbp - 192]
	lea rcx, [rip + data_27a040]
	lea r15, [rbp - 208]
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	mov rdi, rbx
	mov rsi, r15
	vmovaps xmmword ptr [r14], xmm0
	vmovaps ymm0, ymmword ptr [rip + faces_block_244960]
	movsxd rax, dword ptr [rip + face_preset_choice]
	movzx eax, byte ptr [rcx + 2*rax]
	mov qword ptr [r14 + 32], rax
	vmovups ymmword ptr [r14 + 40], ymm0
	vxorps xmm0, xmm0, xmm0
	vzeroupper
	call transform_bound_vertex
	vmovsd xmm1, qword ptr [r15]
	vmovss xmm0, dword ptr [r15 + 8]
	vmovsd qword ptr [r14 + 16], xmm1
	vmovss dword ptr [r14 + 24], xmm0
	and dword ptr [r14 + 28], 0
	push 9
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_ADD_OWNED_EXPLOSION
	mov rsi, r14
	call call_native_guarded
	call is_menu_blocking_game_input
	test eax, eax
	jne .L188888
	cmp dword ptr [rip + is_invisibility_enabled], 0
	jne .L188888
	mov eax, dword ptr [rip + face_preset_choice]
	movabs rcx, 286330421094907904
	bt rcx, rax
	jb .L188888
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rcx, qword ptr [rip + tornado_effect_state]
	or eax, 1
	mov dword ptr [rcx + 832], eax
	jmp .L188888
.L188836:
	test rbx, rbx
	setne al
	cmp r14d, 6
	sete cl
	and cl, al
	cmp cl, 1
	jne .L188881
	vmovaps xmm0, xmmword ptr [rbp - 64]
	lea rsi, [rbp - 192]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	movsxd rax, dword ptr [rip + faces_int_2cb5e8]
	mov qword ptr [rsi + 16], rax
	vmovups xmmword ptr [rsi + 24], xmm0
	push 5
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_PLAY_PAIN
	call call_native_guarded
	jmp .L188888
.L188881:
	xor edi, edi
.L188883:
	call show_refusal_message
.L188888:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L18889a:
	mov eax, dword ptr [rip + menu_frame_counter]
	lea rbx, [rip + aFaceClipStopsT]
	or eax, 1
	mov dword ptr [rcx + 820], eax
	jmp .L188523
	.size handle_face_and_effect_action, . - handle_face_and_effect_action
.endif
