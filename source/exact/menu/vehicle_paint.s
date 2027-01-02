// The exact code of menu/vehicle_paint.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Returns the fitted part of one slot type.
.ifndef FROM_C_find_vehicle_part_of_slot
	.section .text.find_vehicle_part_of_slot,"ax",@progbits
	.globl find_vehicle_part_of_slot
	.type find_vehicle_part_of_slot,@function
find_vehicle_part_of_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, qword ptr [rdi + 776]
	mov eax, dword ptr [rdi + 772]
	test r15, r15
	sete cl
	cmp eax, 1024
	setae dl
	or dl, cl
	jne .Leb23c
	mov ebx, esi
	mov r12d, eax
	xor r13d, r13d
.Leb21d:
	cmp r12, r13
	je .Leb23c
	mov r14, qword ptr [r15 + 8*r13]
	test r14, r14
	je .Leb237
	mov rdi, r14
	call get_model_info_type_hash
	cmp eax, ebx
	je .Leb23f
.Leb237:
	inc r13
	jmp .Leb21d
.Leb23c:
	xor r14d, r14d
.Leb23f:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_vehicle_part_of_slot, . - find_vehicle_part_of_slot
.endif

// Replaces the part in one slot of a vehicle with another.
.ifndef FROM_C_fit_vehicle_part
	.section .text.fit_vehicle_part,"ax",@progbits
	.globl fit_vehicle_part
	.type fit_vehicle_part,@function
fit_vehicle_part:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	mov edi, edx
	mov r14d, edx
	mov r12, rsi
	call find_vehicle_model_info
	xor r15d, r15d
	test rax, rax
	je .Leb2e3
	cmp byte ptr [rax + 25], 1
	jne .Leb2e3
	mov rdi, rax
	call get_model_info_type_hash
	cmp eax, 2787289408
	je .Leb2e3
	test eax, eax
	je .Leb2e3
	mov rdi, r12
	mov esi, eax
	call find_vehicle_part_of_slot
	test rax, rax
	je .Leb2c1
	mov ecx, dword ptr [rax + 28]
	cmp ecx, r14d
	je .Leb2e3
	test rcx, rcx
	je .Leb2c6
	push 3
	pop rdx
	mov edi, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	jmp .Leb2c6
.Leb2c1:
	test r14d, r14d
	je .Leb2e3
.Leb2c6:
	mov ecx, r14d
	push 3
	pop rdx
	mov edi, NATIVE_ADD_MOD_ITEM_TO_VEHICLE
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	push 1
	pop r15
.Leb2e3:
	mov eax, r15d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size fit_vehicle_part, . - fit_vehicle_part
.endif

// Puts a new vehicle into a ring that waits for its plate.
.ifndef FROM_C_queue_plate_for_vehicle
	.section .text.queue_plate_for_vehicle,"ax",@progbits
	.globl queue_plate_for_vehicle
	.type queue_plate_for_vehicle,@function
queue_plate_for_vehicle:
	mov eax, dword ptr [rip + vehicle_paint_int_2df6e0]
	lea ecx, [rax + 1]
	and eax, 7
	mov dword ptr [rip + vehicle_paint_int_2df6e0], ecx
	shl eax, 5
	lea rcx, [rip + tracked_plate_vehicles]
	mov edx, dword ptr [rip + menu_frame_counter]
	vmovups xmm0, xmmword ptr [rdi]
	lea rdi, [rcx + rax]
	vmovaps xmmword ptr [rax + rcx], xmm0
	mov dword ptr [rax + rcx + 16], edx
	and dword ptr [rax + rcx + 20], 0
	and qword ptr [rax + rcx + 24], 0
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size queue_plate_for_vehicle, . - queue_plate_for_vehicle
.endif

// Sets the plate once the queued vehicle is ready.
.ifndef FROM_C_apply_queued_plate
	.section .text.apply_queued_plate,"ax",@progbits
	.globl apply_queued_plate
	.type apply_queued_plate,@function
apply_queued_plate:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	call get_entity_from_handle
	mov r14, rax
	mov eax, dword ptr [rip + menu_frame_counter]
	test r14, r14
	je .Leb383
	cmp byte ptr [r14 + 48], 2
	jne .Leb383
	sub eax, dword ptr [rbx + 16]
	cmp eax, 90
	ja .Leb383
	cmp dword ptr [rip + is_plate_skip_current_car], 0
	je .Leb394
	mov esi, 2968
	add rsi, qword ptr [rip + vehicle_shared_state]
	mov rdi, rbx
	call is_same_handle
	test eax, eax
	je .Leb394
.Leb383:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx], xmm0
.Leb38b:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Leb394:
	mov rdi, r14
	call is_entity_vehicle
	test eax, eax
	je .Leb38b
	cmp qword ptr [rbx + 24], 0
	je .Leb3d6
.Leb3a7:
	mov rdi, r14
	call get_vehicle_drawable
	test rax, rax
	je .Leb38b
	mov r15, rax
	cmp rax, qword ptr [rbx + 24]
	je .Leb38b
	lea rsi, [rip + data_265828]
	mov rdi, r14
	call set_number_plate_text
	test eax, eax
	je .Leb38b
	mov qword ptr [rbx + 24], r15
	jmp .Leb38b
.Leb3d6:
	mov edi, dword ptr [r14 + 156]
	mov eax, GAME_CODE_A9B3A0
	call rax
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	test eax, eax
	je .Leb3a7
	mov rax, qword ptr [r15 + 1288]
	movabs r12, 2314885530818453536
	cmp rax, r12
	je .Leb3a7
	test rax, rax
	jne .Leb422
	mov rdi, r14
	mov esi, 2721688626
	call get_vehicle_part_value
	cmp eax, 2169541882
	jne .Leb3a7
.Leb422:
	mov qword ptr [r15 + 1288], r12
	or byte ptr [r15 + 1296], 1
	jmp .Leb3a7
	.size apply_queued_plate, . - apply_queued_plate
.endif

// Returns the drawable of a vehicle.
.ifndef FROM_C_get_vehicle_drawable
	.section .text.get_vehicle_drawable,"ax",@progbits
	.globl get_vehicle_drawable
	.type get_vehicle_drawable,@function
get_vehicle_drawable:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_11B9C30
	call rax
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	test eax, eax
	je .Leb494
	mov rbx, qword ptr [rbx + 8]
	and rbx, -16
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Leb494
	mov rbx, qword ptr [rbx + 40]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Leb494
	mov rdi, qword ptr [rbx + 2120]
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	cmovne rax, rbx
	jmp .Leb496
.Leb494:
	xor eax, eax
.Leb496:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_vehicle_drawable, . - get_vehicle_drawable
.endif

// Writes a text onto a vehicle's number plate.
.ifndef FROM_C_set_number_plate_text
	.section .text.set_number_plate_text,"ax",@progbits
	.globl set_number_plate_text
	.type set_number_plate_text,@function
set_number_plate_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov r12, rsi
	lea rsi, [rbp - 136]
	mov rbx, rdi
	and qword ptr [rsi], 0
	call find_plate_material_data
	mov edi, dword ptr [rbx + 156]
	mov r15, rax
	mov eax, GAME_CODE_A9B3A0
	call rax
	xor r13d, r13d
	mov qword ptr [rbp - 56], r15
	test r15, r15
	je .Leb78c
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	test eax, eax
	je .Leb78c
	mov rax, qword ptr [rbp - 56]
	mov rbx, qword ptr [rax + 136]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Leb78c
	mov rbx, qword ptr [rbx + 16]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Leb78c
	cmp word ptr [rbx + 24], 0
	je .Leb78c
	xor eax, eax
.Leb536:
	mov cl, byte ptr [r12 + rax]
	test cl, cl
	je .Leb567
	cmp rax, 8
	jae .Leb567
	lea edx, [rcx - 97]
	lea esi, [rcx - 32]
	movzx ecx, cl
	cmp dl, 26
	movzx edx, sil
	cmovae edx, ecx
	mov byte ptr [rbp + rax - 80], dl
	inc rax
	jmp .Leb536
.Leb560:
	cmp byte ptr [rbp + rcx - 81], 32
	jne .Leb572
.Leb567:
	mov rcx, rax
	sub rax, 1
	jae .Leb560
	xor ecx, ecx
.Leb572:
	push 8
	pop rax
	sub eax, ecx
	push 2
	pop rsi
	cdq
	idiv esi
	add ecx, eax
	lea rdx, [rbp - 80]
	xor esi, esi
	movsxd rcx, ecx
	sub rdx, rax
	push 32
	pop rdi
.Leb58e:
	cmp rsi, 8
	je .Leb5ee
	mov r8d, edi
	cmp rsi, rax
	jb .Leb5a9
	mov r8d, edi
	cmp rsi, rcx
	jge .Leb5a9
	movsx r8d, byte ptr [rdx + rsi]
.Leb5a9:
	lea r9d, [r8 - 65]
	cmp r9d, 25
	ja .Leb5c9
	movzx r10d, byte ptr [rbx + 87]
	movzx r11d, byte ptr [rbx + 85]
	sub r10d, r11d
	cmp r9d, r10d
	setl r10b
	jmp .Leb5cc
.Leb5c9:
	xor r10d, r10d
.Leb5cc:
	mov r9d, r8d
	test r10b, 1
	jne .Leb5d8
	mov r9d, edi
.Leb5d8:
	lea r10d, [r8 - 48]
	cmp r10d, 10
	cmovb r9d, r8d
	mov byte ptr [rbp + rsi - 72], r9b
	inc rsi
	jmp .Leb58e
.Leb5ee:
	vmovups ymm0, ymmword ptr [rip + vehicle_paint_block_245260]
	xor eax, eax
	mov byte ptr [rbp - 64], 0
	vmovups ymmword ptr [rbp - 192], ymm0
.Leb604:
	cmp rax, 8
	je .Leb637
	mov cl, byte ptr [rbp + rax - 72]
	cmp cl, 65
	jl .Leb61b
	add cl, byte ptr [rbx + 85]
	add cl, -65
	jmp .Leb62b
.Leb61b:
	cmp cl, 48
	jl .Leb628
	add cl, byte ptr [rbx + 84]
	add cl, -48
	jmp .Leb62b
.Leb628:
	mov cl, byte ptr [rbx + 87]
.Leb62b:
	mov byte ptr [rbp + rax - 176], cl
	inc rax
	jmp .Leb604
.Leb637:
	mov qword ptr [rbp - 88], rbx
	lea rbx, [rbp - 128]
	lea rdx, [rbp - 140]
	lea rdi, [rbp - 192]
	mov eax, GAME_CODE_810E920
	mov qword ptr [rbp - 96], r14
	and qword ptr [rbx], 0
	and dword ptr [rdx], 0
	mov rsi, rbx
	vzeroupper
	call rax
	mov r15, qword ptr [rbx]
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rax + 160], r15
	mov eax, dword ptr [rax + 168]
	mov dword ptr [rbp - 44], eax
	mov rax, qword ptr [rbp - 136]
	mov rcx, qword ptr [rax + 2120]
	mov eax, dword ptr [rax + 2116]
	mov qword ptr [rbp - 104], rcx
	cmp eax, 64
	push 64
	pop rcx
	cmovae eax, ecx
	xor ecx, ecx
	mov qword ptr [rbp - 112], rax
.Leb6a3:
	cmp rcx, qword ptr [rbp - 112]
	je .Leb71e
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [rbp - 120], rcx
	mov r13, qword ptr [rax + 8*rcx]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .Leb6cb
	test byte ptr [r13 + 155], 2
	jne .Leb6d4
.Leb6cb:
	mov rcx, qword ptr [rbp - 120]
	inc rcx
	jmp .Leb6a3
.Leb6d4:
	mov r12d, dword ptr [r13 + 20]
	cmp r12d, 64
	push 64
	pop rax
	cmovae r12d, eax
	xor r14d, r14d
.Leb6e6:
	cmp r12, r14
	je .Leb6cb
	mov rbx, qword ptr [r13 + 8*r14 + 24]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Leb719
	lea rax, [rbx + 328]
	cmp rax, qword ptr [rbp - 56]
	je .Leb719
	mov eax, dword ptr [rbp - 44]
	mov qword ptr [rbx + 488], r15
	mov dword ptr [rbx + 496], eax
.Leb719:
	inc r14
	jmp .Leb6e6
.Leb71e:
	mov rbx, qword ptr [rbp - 96]
	lea rsi, [rbp - 152]
	lea rdi, [rip + aPlateWasSFontD]
	mov byte ptr [rsi + 8], 0
	mov rax, qword ptr [rbx + 1288]
	mov qword ptr [rsi], rax
	mov rax, qword ptr [rbp - 88]
	movzx edx, byte ptr [rax + 84]
	movzx ecx, byte ptr [rax + 85]
	movzx r8d, byte ptr [rax + 87]
	xor eax, eax
	call write_log_line
	lea rsi, [rbp - 72]
	mov r8d, dword ptr [rbp - 44]
	lea rdi, [rip + aPlateSGlyphsXX]
	mov rax, qword ptr [rsi]
	mov qword ptr [rbx + 1288], rax
	or byte ptr [rbx + 1296], 1
	xor eax, eax
	mov rcx, qword ptr [rbp - 128]
	mov rdx, rcx
	shr rdx, 32
	call write_log_line
	push 1
	pop r13
.Leb78c:
	mov eax, r13d
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_number_plate_text, . - set_number_plate_text
.endif

// Returns the part fitted in a slot, found by its slot hash.
.ifndef FROM_C_get_vehicle_part_value
	.section .text.get_vehicle_part_value,"ax",@progbits
	.globl get_vehicle_part_value
	.type get_vehicle_part_value,@function
get_vehicle_part_value:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	test rdi, rdi
	je .Leb7e4
	cmp byte ptr [rdi + 48], 2
	jne .Leb7e4
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_A9CB50
	call rax
	test rax, rax
	je .Leb7e4
	mov rcx, qword ptr [rax + 776]
	test rcx, rcx
	je .Leb7e4
	mov edx, dword ptr [rax + 772]
	xor eax, eax
	cmp edx, 1023
	jbe .Leb7e8
	jmp .Leb813
.Leb7e4:
	xor edx, edx
	xor ecx, ecx
.Leb7e8:
	mov edx, edx
	xor eax, eax
	xor esi, esi
.Leb7ee:
	cmp rdx, rsi
	je .Leb813
	mov rdi, qword ptr [rcx + 8*rsi]
	test rdi, rdi
	je .Leb80b
	mov r8, qword ptr [rdi + 16]
	test r8, r8
	je .Leb80b
	cmp dword ptr [r8 + 12], ebx
	je .Leb810
.Leb80b:
	inc rsi
	jmp .Leb7ee
.Leb810:
	mov eax, dword ptr [rdi + 28]
.Leb813:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_vehicle_part_value, . - get_vehicle_part_value
.endif

// Finds the plate data inside a vehicle's drawable.
.ifndef FROM_C_find_plate_material_data
	.section .text.find_plate_material_data,"ax",@progbits
	.globl find_plate_material_data
	.type find_plate_material_data,@function
find_plate_material_data:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	call get_vehicle_drawable
	test rax, rax
	je .Leb8e2
	mov qword ptr [rbx], rax
	mov rcx, qword ptr [rax + 2120]
	mov eax, dword ptr [rax + 2116]
	mov qword ptr [rbp - 48], rcx
	cmp eax, 64
	push 64
	pop rcx
	cmovae eax, ecx
	xor ecx, ecx
	mov qword ptr [rbp - 56], rax
	xor eax, eax
.Leb861:
	cmp rcx, qword ptr [rbp - 56]
	je .Leb8e4
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 64], rcx
	mov r14, qword ptr [rax + 8*rcx]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Leb889
	test byte ptr [r14 + 155], 2
	jne .Leb894
.Leb889:
	mov rcx, qword ptr [rbp - 64]
	xor eax, eax
	inc rcx
	jmp .Leb861
.Leb894:
	mov ebx, dword ptr [r14 + 20]
	cmp ebx, 64
	push 64
	pop rax
	cmovae ebx, eax
	xor r13d, r13d
.Leb8a4:
	cmp rbx, r13
	je .Leb889
	mov r15, qword ptr [r14 + 8*r13 + 24]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Leb8d1
	mov r12, qword ptr [r15]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Leb8d1
	cmp dword ptr [r12 - 20], 9
	je .Leb8d6
.Leb8d1:
	inc r13
	jmp .Leb8a4
.Leb8d6:
	add r15, 328
	mov rax, r15
	jmp .Leb8e4
.Leb8e2:
	xor eax, eax
.Leb8e4:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_plate_material_data, . - find_plate_material_data
.endif

// Finds the paint mod whose color is nearest a requested RGB.
.ifndef FROM_C_find_closest_paint_token
	.section .text.find_closest_paint_token,"ax",@progbits
	.globl find_closest_paint_token
	.type find_closest_paint_token,@function
find_closest_paint_token:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	lea rax, [rbp - 60]
	mov dword ptr [rbp - 56], ecx
	lea rcx, [rip + data_271510]
	mov dword ptr [rbp - 52], edx
	mov dword ptr [rbp - 48], esi
	mov dword ptr [rbp - 44], 0
	and dword ptr [rax], 0
	movsxd rax, edi
	mov r13d, dword ptr [rcx + 4*rax]
	push -1
	pop r12
	mov r15d, 255
.L103be2:
	mov edi, r13d
	lea rsi, [rbp - 60]
	call find_recipe_token_entry
	test rax, rax
	je .L103c55
	mov rdi, rax
	mov rbx, rax
	call get_token_paint_data
	mov r14d, eax
	test eax, eax
	je .L103c13
	mov edi, r14d
	lea rsi, [rbp - 64]
	call get_paint_color_and_finish
	jmp .L103c15
.L103c13:
	xor eax, eax
.L103c15:
	test r14d, r14d
	je .L103be2
	mov ecx, eax
	mov edx, eax
	and eax, r15d
	sub eax, dword ptr [rbp - 56]
	shr ecx, 16
	sub ecx, dword ptr [rbp - 48]
	shr edx, 8
	and edx, r15d
	sub edx, dword ptr [rbp - 52]
	imul eax, eax
	imul ecx, ecx
	imul edx, edx
	lea eax, [rax + 2*rax]
	lea eax, [rax + 2*rcx]
	lea eax, [rax + 4*rdx]
	cmp eax, r12d
	jae .L103be2
	mov ecx, dword ptr [rbx + 28]
	mov r12d, eax
	mov dword ptr [rbp - 44], ecx
	jmp .L103be2
.L103c55:
	mov eax, dword ptr [rbp - 44]
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_closest_paint_token, . - find_closest_paint_token
.endif

// Queues a mod or paint token on a vehicle and replaces conflicting ones.
.ifndef FROM_C_apply_vehicle_recipe_token
	.section .text.apply_vehicle_recipe_token,"ax",@progbits
	.globl apply_vehicle_recipe_token
	.type apply_vehicle_recipe_token,@function
apply_vehicle_recipe_token:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov r12d, ecx
	mov r15d, edx
	mov r14d, esi
	mov r13, rdi
	call clear_pending_vehicle_request
	mov edi, r14d
	call find_vehicle_model_info
	test rax, rax
	je .L103ca5
	mov rdi, rax
	call get_token_paint_data
	mov ebx, eax
	jmp .L103ca7
.L103ca5:
	xor ebx, ebx
.L103ca7:
	vmovups xmm0, xmmword ptr [r13]
	lea rsi, [rbp - 112]
	mov eax, r14d
	lea rcx, [rbp - 192]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 16], rax
	vmovups ymmword ptr [rcx], ymm0
	push 3
	pop rdx
	mov edi, NATIVE_ADD_MOD_ITEM_TO_VEHICLE
	vzeroupper
	call call_native_guarded
	test ebx, ebx
	je .L103e35
	lea rax, [rbp - 64]
	and qword ptr [rbp - 128], 0
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 60], ebx
	and dword ptr [rax], 0
	movsxd rax, r12d
	sub r12d, r15d
	movsxd r15, r15d
	vmovups ymmword ptr [rbp - 160], ymm0
	mov qword ptr [rbp - 72], rax
	lea eax, [r12 + r12 + 1]
	mov qword ptr [rbp - 56], r15
	mov dword ptr [rbp - 44], eax
	lea rax, [rbp + 8*r15 - 160]
	mov qword ptr [rbp - 80], rax
.L103d23:
	cmp dword ptr [rbp - 44], 0
	je .L103dd3
	xor edi, edi
	lea rsi, [rbp - 64]
	vzeroupper
	call find_recipe_token_entry
	test rax, rax
	je .L103dd3
	mov rdi, rax
	mov qword ptr [rbp - 88], rax
	call get_model_info_type_hash
	mov r14, qword ptr [rbp - 80]
	mov r12d, eax
	lea rcx, [rip + data_271510]
	lea rdx, [rip + vehicle_paint_data_271570]
.L103d65:
	cmp r15, qword ptr [rbp - 72]
	jg .L103dca
	xor r13d, r13d
	cmp r15, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 88]
	sete r13b
.L103d7a:
	cmp r13, 2
	je .L103dc1
	test r13, r13
	mov rax, rdx
	cmove rax, rcx
	cmp r12d, dword ptr [rax + 4*r15]
	jne .L103dbc
	cmp dword ptr [r14 + 4*r13], 0
	jne .L103dbc
	mov rdi, rbx
	call get_token_paint_data
	cmp eax, dword ptr [rbp - 60]
	jne .L103dae
	mov eax, dword ptr [rbx + 28]
	dec dword ptr [rbp - 44]
	mov dword ptr [r14 + 4*r13], eax
.L103dae:
	lea rcx, [rip + data_271510]
	lea rdx, [rip + vehicle_paint_data_271570]
.L103dbc:
	inc r13
	jmp .L103d7a
.L103dc1:
	inc r15
	add r14, 8
	jmp .L103d65
.L103dca:
	mov r15, qword ptr [rbp - 56]
	jmp .L103d23
.L103dd3:
	lea r12, [rbp + 8*r15 - 160]
	lea rbx, [rbp - 112]
	push 3
	pop r14
	mov rax, r15
	lea r15, [rbp - 192]
.L103ded:
	mov qword ptr [rbp - 56], rax
	cmp rax, qword ptr [rbp - 72]
	jg .L103e35
	xor r13d, r13d
.L103dfa:
	cmp r13, 2
	je .L103e28
	mov eax, dword ptr [r12 + 4*r13]
	mov qword ptr [rbp - 96], rax
	test rax, rax
	je .L103e23
	mov edi, NATIVE_ADD_MOD_ITEM_TO_VEHICLE
	mov rsi, rbx
	mov edx, r14d
	mov rcx, r15
	vzeroupper
	call call_native_guarded
.L103e23:
	inc r13
	jmp .L103dfa
.L103e28:
	mov rax, qword ptr [rbp - 56]
	add r12, 8
	inc rax
	jmp .L103ded
.L103e35:
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size apply_vehicle_recipe_token, . - apply_vehicle_recipe_token
.endif

// Looks up the game entry of a mod token in an archetype table.
.ifndef FROM_C_find_recipe_token_entry
	.section .text.find_recipe_token_entry,"ax",@progbits
	.globl find_recipe_token_entry
	.type find_recipe_token_entry,@function
find_recipe_token_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov dword ptr [rbp - 44], edi
	mov edi, GAME_D065280
	mov qword ptr [rbp - 56], rsi
	call read_game_global_pointer
	mov edi, GAME_EA7DAC0
	mov r12, rax
	call read_game_global_pointer
	mov rdi, rax
	test r12, r12
	je .L104477
	mov r13, qword ptr [r12 + 24]
	jmp .L10447a
.L104477:
	xor r13d, r13d
.L10447a:
	test r12, r12
	mov rdx, qword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 44]
	setne al
	test rdi, rdi
	setne cl
	and cl, al
	test r13, r13
	setne al
	test cl, al
	je .L1044bd
	mov eax, dword ptr [r12 + 20]
	xor r14d, r14d
	cmp eax, 199999
	jbe .L1044c6
.L1044a8:
	xor r12d, r12d
.L1044ab:
	mov rax, r12
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1044bd:
	test rdi, rdi
	sete r14b
	xor eax, eax
.L1044c6:
	mov r15d, dword ptr [rdx]
	mov ebx, eax
	mov qword ptr [rbp - 64], rdi
.L1044cf:
	cmp r15, rbx
	jae .L1044a8
	mov r12d, dword ptr [r13 + 4*r15]
	lea ecx, [r15 + 1]
	mov dword ptr [rdx], ecx
	test r12, r12
	sete al
	or al, r14b
	test al, 1
	jne .L10451c
	add r12, rdi
	cmp qword ptr [r12], GAME_A515B30
	jne .L10451c
	cmp byte ptr [r12 + 25], 1
	jne .L10451c
	test esi, esi
	je .L1044ab
	mov rdi, r12
	call get_model_info_type_hash
	mov rdi, qword ptr [rbp - 64]
	mov esi, dword ptr [rbp - 44]
	mov rdx, qword ptr [rbp - 56]
	cmp eax, esi
	je .L1044ab
.L10451c:
	inc r15
	jmp .L1044cf
	.size find_recipe_token_entry, . - find_recipe_token_entry
.endif

// Returns the paint data hash of a mod token entry.
.ifndef FROM_C_get_token_paint_data
	.section .text.get_token_paint_data,"ax",@progbits
	.globl get_token_paint_data
	.type get_token_paint_data,@function
get_token_paint_data:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	call is_valid_pointer
	test eax, eax
	je .L10453a
	mov r14, qword ptr [rbx + 48]
	jmp .L10453d
.L10453a:
	xor r14d, r14d
.L10453d:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L104553
	movzx eax, byte ptr [rbx + 112]
	mov r14, qword ptr [r14 + 8*rax]
	jmp .L104556
.L104553:
	xor r14d, r14d
.L104556:
	mov rdi, r14
	call is_valid_pointer
	xor ebx, ebx
	test eax, eax
	je .L10456a
	mov r14, qword ptr [r14 + 16]
	jmp .L10456d
.L10456a:
	xor r14d, r14d
.L10456d:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L104590
	mov rax, qword ptr [r14]
	cmp rax, GAME_A514238
	je .L10458c
	cmp rax, GAME_A5141B8
	jne .L104590
.L10458c:
	mov ebx, dword ptr [r14 + 16]
.L104590:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_token_paint_data, . - get_token_paint_data
.endif

// Returns a paint's RGB color and its category and finish code.
.ifndef FROM_C_get_paint_color_and_finish
	.section .text.get_paint_color_and_finish,"ax",@progbits
	.globl get_paint_color_and_finish
	.type get_paint_color_and_finish,@function
get_paint_color_and_finish:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call find_paint_definition
	test rax, rax
	je .L104602
	mov rax, qword ptr [rax + 16]
	mov dword ptr [rbx], 228
	test rax, rax
	je .L104608
	mov esi, dword ptr [rax + 24]
	mov edx, dword ptr [rax + 28]
	push 14
	pop rcx
	lea rdi, [rip + vehicle_paint_data_271530]
	xor r8d, r8d
.L1045cc:
	cmp r8, 14
	je .L1045e1
	cmp dword ptr [rdi], esi
	cmove ecx, r8d
	inc r8
	add rdi, 4
	jmp .L1045cc
.L1045e1:
	shl ecx, 4
	cmp edx, 2582804816
	je .L104610
	cmp edx, 1118124053
	je .L10460c
	xor esi, esi
	cmp edx, 1563321438
	je .L104613
	push 4
	jmp .L104612
.L104602:
	mov dword ptr [rbx], 228
.L104608:
	xor eax, eax
	jmp .L10462d
.L10460c:
	push 12
	jmp .L104612
.L104610:
	push 8
.L104612:
	pop rsi
.L104613:
	or esi, ecx
	mov dword ptr [rbx], esi
	movzx ecx, byte ptr [rax + 20]
	movzx edx, byte ptr [rax + 21]
	movzx eax, byte ptr [rax + 22]
	shl ecx, 16
	shl edx, 8
	or edx, ecx
	or eax, edx
.L10462d:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_paint_color_and_finish, . - get_paint_color_and_finish
.endif

// Finds the paint definition record for a hash.
.ifndef FROM_C_find_paint_definition
	.section .text.find_paint_definition,"ax",@progbits
	.globl find_paint_definition
	.type find_paint_definition,@function
find_paint_definition:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	mov edi, GAME_D065210
	call read_game_global_pointer
	mov edi, GAME_EA7DAC0
	mov r14, rax
	call read_game_global_pointer
	test r14, r14
	je .L10465f
	mov rdx, qword ptr [r14 + 24]
	jmp .L104661
.L10465f:
	xor edx, edx
.L104661:
	test r14, r14
	setne cl
	test rax, rax
	setne sil
	and sil, cl
	test rdx, rdx
	setne cl
	test sil, cl
	je .L104694
	mov ecx, dword ptr [r14 + 20]
	xor esi, esi
	cmp ecx, 9999
	jbe .L10469d
.L10468a:
	xor ecx, ecx
.L10468c:
	mov rax, rcx
	pop rbx
	pop r14
	pop rbp
	ret
.L104694:
	test rax, rax
	sete sil
	xor ecx, ecx
.L10469d:
	mov edi, ecx
	xor r8d, r8d
.L1046a2:
	cmp rdi, r8
	je .L10468a
	mov ecx, dword ptr [rdx + 4*r8]
	test rcx, rcx
	sete r9b
	or r9b, sil
	test r9b, 1
	jne .L1046cc
	add rcx, rax
	cmp dword ptr [rcx + 28], ebx
	jne .L1046cc
	cmp qword ptr [rcx], GAME_A515BE0
	je .L10468c
.L1046cc:
	inc r8
	jmp .L1046a2
	.size find_paint_definition, . - find_paint_definition
.endif

// Finds or creates a per-vehicle custom paint record and sets its mode.
.ifndef FROM_C_mark_vehicle_custom_record
	.section .text.mark_vehicle_custom_record,"ax",@progbits
	.globl mark_vehicle_custom_record
	.type mark_vehicle_custom_record,@function
mark_vehicle_custom_record:
	push rbx
	mov rcx, qword ptr [rip + custom_vehicle_records]
	mov rax, qword ptr [rdi]
	xor r8d, r8d
	xor r9d, r9d
	xor edx, edx
.L104e04:
	cmp r9, 38144
	je .L104e3f
	mov r11, qword ptr [rcx + r9]
	lea r10, [rcx + r9]
	cmp r11, rax
	jne .L104e25
	mov rbx, qword ptr [rcx + r9 + 8]
	cmp rbx, qword ptr [rdi + 8]
	je .L104e46
.L104e25:
	test rdx, rdx
	jne .L104e36
	or r11, qword ptr [rcx + r9 + 8]
	cmovne r10, r8
	mov rdx, r10
.L104e36:
	add r9, 256
	jmp .L104e04
.L104e3f:
	test rdx, rdx
	jne .L104e49
	jmp .L104e5e
.L104e46:
	mov rdx, r10
.L104e49:
	mov qword ptr [rdx], rax
	mov rax, qword ptr [rdi + 8]
	mov qword ptr [rdx + 8], rax
	mov dword ptr [rdx + 16], esi
	mov byte ptr [rdx + 222], 2
.L104e5e:
	pop rbx
	ret
	.size mark_vehicle_custom_record, . - mark_vehicle_custom_record
.endif

// Returns a gamma-squared rainbow color for a hue position.
.ifndef FROM_C_get_squared_rainbow_color
	.section .text.get_squared_rainbow_color,"ax",@progbits
	.globl get_squared_rainbow_color
	.type get_squared_rainbow_color,@function
get_squared_rainbow_color:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rbp - 11]
	mov rsi, rbx
	call convert_hue_to_rgb
	movzx eax, byte ptr [rbx]
	mov cx, 255
	xor edx, edx
	imul eax, eax
	div cx
	xor edx, edx
	movzx esi, ax
	movzx eax, byte ptr [rbx + 1]
	imul eax, eax
	div cx
	xor edx, edx
	movzx edi, ax
	movzx eax, byte ptr [rbx + 2]
	shl edi, 8
	imul eax, eax
	div cx
	shl eax, 16
	or eax, esi
	or eax, edi
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_squared_rainbow_color, . - get_squared_rainbow_color
.endif

// Converts a position on the hue wheel to red, green and blue bytes.
.ifndef FROM_C_convert_hue_to_rgb
	.section .text.convert_hue_to_rgb,"ax",@progbits
	.globl convert_hue_to_rgb
	.type convert_hue_to_rgb,@function
convert_hue_to_rgb:
	mov eax, edi
	mov ecx, 1536
	xor edx, edx
	div ecx
	mov cx, 12
	mov eax, edx
	xor edx, edx
	div cx
	lea rcx, [rip + vehicle_paint_data_2725f0]
	movzx eax, ax
	movzx edi, word ptr [rcx + 2*rax]
	movzx ecx, word ptr [rcx + 2*rax + 2]
	movzx eax, dx
	xor edx, edx
	sub ecx, edi
	imul eax, ecx
	mov ecx, 12
	div ecx
	add eax, edi
	mov ecx, eax
	shr ecx, 8
	cmp ecx, 5
	ja .L104f1a
	lea rdi, [rip + jpt_104F09]
	mov edx, 255
	movsxd r8, dword ptr [rdi + 4*rcx]
	add r8, rdi
	jmp r8
	mov edx, eax
	xor edx, 255
	jmp .L104f1c
	mov edx, eax
	jmp .L104f1c
.L104f1a:
	xor edx, edx
.L104f1c:
	push rbx
	mov r11d, eax
	lea edi, [rcx - 1]
	mov r8d, eax
	mov r10d, ecx
	mov ebx, 0
	mov byte ptr [rsi], dl
	not r11b
	cmp edi, 2
	mov edi, 255
	cmovb r8d, edi
	xor r9d, r9d
	sub r10d, 3
	movzx r11d, r11b
	cmove ebx, r11d
	cmp eax, 768
	cmovb ebx, r8d
	cmp r10d, 2
	lea r8d, [rcx - 2]
	cmovb eax, edi
	cmp ecx, 5
	mov byte ptr [rsi + 1], bl
	cmove r9d, r11d
	cmp r8d, 3
	cmovb r9d, eax
	mov byte ptr [rsi + 2], r9b
	pop rbx
	ret
	.size convert_hue_to_rgb, . - convert_hue_to_rgb
.endif

// Replaces choice 11 with the palette entry nearest the theme color.
.ifndef FROM_C_resolve_theme_color_index_nine
	.section .text.resolve_theme_color_index_nine,"ax",@progbits
	.globl resolve_theme_color_index_nine
	.type resolve_theme_color_index_nine,@function
resolve_theme_color_index_nine:
	mov eax, edi
	cmp edi, 11
	jne .L1393a2
	push rbp
	mov rbp, rsp
	lea rsi, [rip + data_272720]
	push 9
	pop rdx
	xor edi, edi
	call find_nearest_palette_color
	inc eax
	pop rbp
.L1393a2:
	ret
	.size resolve_theme_color_index_nine, . - resolve_theme_color_index_nine
.endif

// Replaces choice 12 with the palette entry nearest the theme color.
.ifndef FROM_C_resolve_theme_color_index_eleven
	.section .text.resolve_theme_color_index_eleven,"ax",@progbits
	.globl resolve_theme_color_index_eleven
	.type resolve_theme_color_index_eleven,@function
resolve_theme_color_index_eleven:
	mov eax, edi
	cmp edi, 12
	jne .L1393c3
	push rbp
	mov rbp, rsp
	lea rsi, [rip + data_272eb0]
	push 2
	pop rdi
	push 11
	pop rdx
	call find_nearest_palette_color
	inc eax
	pop rbp
.L1393c3:
	ret
	.size resolve_theme_color_index_eleven, . - resolve_theme_color_index_eleven
.endif

// Finds the palette entry closest to a theme color.
.ifndef FROM_C_find_nearest_palette_color
	.section .text.find_nearest_palette_color,"ax",@progbits
	.globl find_nearest_palette_color
	.type find_nearest_palette_color,@function
find_nearest_palette_color:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	vxorps xmm0, xmm0, xmm0
	lea r15, [rbp - 48]
	mov eax, edi
	lea rcx, [rip + theme_palette_colors]
	mov rbx, rsi
	mov esi, 16777215
	mov r14d, edx
	vmovaps xmmword ptr [r15], xmm0
	mov rdi, r15
	and esi, dword ptr [rcx + 4*rax]
	call convert_rgb_to_hsv
	vmovss xmm0, dword ptr [r15]
	vmovss xmm1, dword ptr [r15 + 4]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	call convert_hsv_to_rgb
	mov esi, eax
	mov edx, eax
	mov ecx, 255
	mov edi, r14d
	add rbx, 2
	mov r8d, 1073741824
	xor r9d, r9d
	shr esi, 8
	sar edx, 16
	and eax, ecx
	and esi, ecx
	xor ecx, ecx
.L13943a:
	cmp rdi, r9
	je .L13948d
	movzx r10d, byte ptr [rbx - 2]
	mov r11d, edx
	mov r14d, esi
	mov r15d, eax
	sub r11d, r10d
	movzx r10d, byte ptr [rbx - 1]
	imul r11d, r11d
	sub r14d, r10d
	movzx r10d, byte ptr [rbx]
	add r11d, r11d
	imul r14d, r14d
	sub r15d, r10d
	lea r10d, [r11 + 4*r14]
	imul r15d, r15d
	lea r11d, [r15 + 2*r15]
	add r11d, r10d
	cmp r11d, r8d
	cmovl r8d, r11d
	cmovl ecx, r9d
	inc r9
	add rbx, 3
	jmp .L13943a
.L13948d:
	mov eax, ecx
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size find_nearest_palette_color, . - find_nearest_palette_color
.endif

// Picks a palette or cycling color and draws it around a vehicle.
.ifndef FROM_C_draw_colored_vehicle_glow
	.section .text.draw_colored_vehicle_glow,"ax",@progbits
	.globl draw_colored_vehicle_glow
	.type draw_colored_vehicle_glow,@function
draw_colored_vehicle_glow:
	lea eax, [rsi - 11]
	cmp eax, -10
	jb .L139693
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	cmp esi, 10
	jne .L139664
	mov eax, dword ptr [rip + menu_frame_counter]
	mov ecx, dword ptr [rip + is_frame_rate_high]
	xor edx, edx
	lea rsi, [rbp - 12]
	cmp ecx, 1
	adc dl, 1
	shlx edi, eax, edx
	call convert_hue_to_rgb
	jmp .L139681
.L139664:
	mov eax, esi
	lea rcx, [rip + data_272720]
	lea rax, [rax + 2*rax]
	mov dl, byte ptr [rcx + rax - 1]
	movzx eax, word ptr [rcx + rax - 3]
	mov byte ptr [rbp - 10], dl
	mov word ptr [rbp - 12], ax
.L139681:
	lea rsi, [rbp - 12]
	mov rdi, rbx
	call draw_vehicle_glow_lights
	add rsp, 8
	pop rbx
	pop rbp
.L139693:
	ret
	.size draw_colored_vehicle_glow, . - draw_colored_vehicle_glow
.endif

// Unsure: packs the palette color of a choice together with a given value.
.ifndef FROM_C_get_packed_glow_color
	.section .text.get_packed_glow_color,"ax",@progbits
	.globl get_packed_glow_color
	.type get_packed_glow_color,@function
get_packed_glow_color:
	lea eax, [rsi - 1]
	cmp eax, 10
	ja .L1396cb
	mov eax, esi
	lea rcx, [rip + data_272eb0]
	lea rax, [rax + 2*rax]
	movzx edx, byte ptr [rcx + rax - 3]
	movzx r8d, byte ptr [rcx + rax - 2]
	movzx esi, byte ptr [rcx + rax - 1]
	shl edx, 16
	shl r8d, 8
	or r8d, edx
	or esi, r8d
	jmp pack_argb_with_value
.L1396cb:
	xor eax, eax
	ret
	.size get_packed_glow_color, . - get_packed_glow_color
.endif

// Unsure: walks a vehicle's render data to its assets and returns a status code.
.ifndef FROM_C_resolve_vehicle_texture_asset
	.section .text.resolve_vehicle_texture_asset,"ax",@progbits
	.globl resolve_vehicle_texture_asset
	.type resolve_vehicle_texture_asset,@function
resolve_vehicle_texture_asset:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r14d, esi
	lea rsi, [rbp - 136]
	mov r15, rdx
	mov rbx, rdi
	call get_vehicle_draw_handler
	mov r13d, eax
	test eax, eax
	jne .L139877
	push 9
	pop rsi
	mov rdi, rbx
	call get_entity_extension
	mov rcx, qword ptr [rbp - 136]
	mov r12, qword ptr [GAME_E0F41C0]
	lea edx, [r14 - 327]
	push 2
	pop r13
	cmp edx, 4294966968
	jb .L139877
	mov rdi, r12
	mov qword ptr [rbp - 128], rax
	mov qword ptr [rbp - 48], rcx
	call is_valid_pointer
	test eax, eax
	je .L139877
	test r14d, r14d
	js .L139766
	mov eax, r14d
	lea rcx, [rip + data_2668f0]
	shl rax, 4
	mov rdi, qword ptr [rax + rcx]
	call find_asset_texture_index
	jmp .L139776
.L139766:
	mov rax, qword ptr [rbp - 48]
	mov rdi, qword ptr [rax + 464]
	call find_dependency_texture_index
.L139776:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	test eax, eax
	je .L139877
	cmp eax, dword ptr [GAME_C54F390]
	je .L139877
	lea rdx, [rbp - 80]
	mov ecx, GAME_CODE_16C1650
	mov rdi, r12
	mov esi, eax
	call rcx
	test al, al
	je .L139877
	mov rdi, qword ptr [rbp - 80]
	call is_valid_heap_pointer
	test eax, eax
	je .L139877
	mov rdi, qword ptr [rbp - 72]
	call is_valid_pointer
	test eax, eax
	je .L139877
	mov rax, qword ptr [rbp - 48]
	lea rsi, [rbp - 80]
	lea r13, [rax + 432]
	test r14d, r14d
	js .L1397e9
	mov eax, GAME_16C1C70
	jmp .L1397ee
.L1397e9:
	mov eax, GAME_CODE_16C3220
.L1397ee:
	mov rdi, r13
	mov edx, 321178074
	call rax
	mov r14, qword ptr [rbp - 80]
	mov rdi, r14
	call is_valid_heap_pointer
	test eax, eax
	je .L139873
	mov rdi, qword ptr [rbp - 72]
	mov qword ptr [rbp - 88], rdi
	call is_valid_pointer
	test eax, eax
	je .L139873
	mov ecx, dword ptr [r14]
	mov qword ptr [rbp - 96], r13
	mov dword ptr [r15], ecx
	lea eax, [rcx - 140]
	push 3
	pop r13
	cmp eax, -2
	jb .L139877
	mov qword ptr [rbp - 120], rcx
	push -3
	pop rdx
	mov rsi, qword ptr [rbp - 88]
	mov eax, GAME_CODE_16C1E60
	mov rdi, r14
	xor ecx, ecx
	call rax
	test al, al
	je .L139877
	mov rax, qword ptr [rbp - 80]
	mov edi, dword ptr [rax + 8]
	mov eax, GAME_CODE_1532540
	call rax
	lea ecx, [rax - 1]
	cmp ecx, -4
	ja .L139889
	mov ecx, GAME_CODE_DF9A20
	mov rdi, r12
	mov esi, eax
	xor edx, edx
	call rcx
	jmp .L13988b
.L139873:
	push 2
	pop r13
.L139877:
	mov eax, r13d
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L139889:
	xor eax, eax
.L13988b:
	push 2
	pop r13
	mov rdi, rax
	mov qword ptr [rbp - 88], rax
	call is_valid_heap_pointer
	test eax, eax
	je .L139877
	push 4
	pop r13
	mov rax, qword ptr [rbp - 48]
	test byte ptr [rax + 494], 8
	je .L139877
	mov rdi, qword ptr [rax + 448]
	movzx r15d, word ptr [rax + 456]
	mov qword ptr [rbp - 112], rdi
	call is_valid_pointer
	test eax, eax
	je .L139877
	lea eax, [r15 - 257]
	cmp ax, 65280
	jb .L139877
	mov rax, qword ptr [rbp - 48]
	cmp r15w, word ptr [rax + 458]
	ja .L139877
	add r15d, r15d
	xor r14d, r14d
	mov qword ptr [rbp - 104], r15
.L1398f1:
	cmp r15, r14
	je .L139877
	mov rcx, qword ptr [rbp - 112]
	mov r12d, dword ptr [rcx + 4*r14]
	test r14, r14
	je .L139914
	lea eax, [r14 - 2]
	and eax, -2
	cmp r12d, dword ptr [rcx + 4*rax]
	jbe .L139877
.L139914:
	mov rdi, qword ptr [rbp - 96]
	mov esi, r12d
	mov eax, GAME_CODE_D0D030
	call rax
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	test eax, eax
	je .L139877
	cmp dword ptr [r15 + 24], r12d
	jne .L139877
	mov qword ptr [rbp - 56], r15
	mov r15, qword ptr [r15 + 16]
	test r15, r15
	je .L139965
	mov rdi, r15
	call is_valid_heap_pointer
	test eax, eax
	je .L139877
	mov rax, qword ptr [rbp - 120]
	cmp dword ptr [r15], eax
	je .L13997f
.L139965:
	mov r15, qword ptr [rbp - 104]
	add r14, 2
	cmp r12d, 321178074
	jne .L1398f1
	jmp .L139877
.L13997f:
	cmp r12d, 321178074
	jne .L139877
	mov rax, qword ptr [rbp - 56]
	mov r12, qword ptr [rax + 8]
	mov rdi, r12
	call is_valid_heap_pointer
	test eax, eax
	je .L139877
	mov r14, qword ptr [rbp - 80]
	cmp r15, r14
	jne .L1399bb
	cmp r12, qword ptr [rbp - 88]
	jne .L1399bb
.L1399b3:
	xor r13d, r13d
	jmp .L139877
.L1399bb:
	mov rdi, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 48]
	call is_draw_handler_ready
	push 6
	pop r13
	test eax, eax
	je .L139877
	cmp dword ptr [rip + is_menu_shutting_down], 0
	jne .L139877
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L139877
	cmp dword ptr [rip + game_blocking_state_flags], 0
	jne .L139877
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 128]
	cmp qword ptr [rcx + 40], rax
	jne .L139877
	mov rax, qword ptr [rbp - 48]
	cmp qword ptr [rax + 176], rbx
	jne .L139877
	mov rbx, qword ptr [rbp - 96]
	lea rsi, [rbp - 80]
	mov eax, GAME_CODE_2B10440
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	mov rdi, rbx
	call rax
	mov eax, GAME_CODE_D0D030
	mov rdi, rbx
	mov esi, 321178074
	call rax
	push 5
	pop r13
	cmp rax, qword ptr [rbp - 56]
	jne .L139877
	mov rax, qword ptr [rbp - 56]
	cmp qword ptr [rax + 16], r14
	jne .L139877
	mov rax, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 56]
	cmp qword ptr [rcx + 8], rax
	jne .L139877
	jmp .L1399b3
	.size resolve_vehicle_texture_asset, . - resolve_vehicle_texture_asset
.endif

// Draws colored lights through a native along a vehicle's bounds.
.ifndef FROM_C_draw_vehicle_glow_lights
	.section .text.draw_vehicle_glow_lights,"ax",@progbits
	.globl draw_vehicle_glow_lights
	.type draw_vehicle_glow_lights,@function
draw_vehicle_glow_lights:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	mov rbx, rsi
	call get_entity_from_handle
	mov r14, rax
	test rax, rax
	je .L139aa3
	mov r15, qword ptr [r14 + 32]
	jmp .L139aa6
.L139aa3:
	xor r15d, r15d
.L139aa6:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L139c23
	lea r12, [rbp - 208]
	mov rdi, r14
	mov rsi, r12
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [r14 + 120]
	vmovss xmm1, dword ptr [r15 + 64]
	vmulss xmm2, xmm1, dword ptr [rip + int_23fd1c]
	vmovss xmm1, dword ptr [r15 + 68]
	vmulss xmm1, xmm1, dword ptr [rip + int_23ffdc]
	vmovss dword ptr [rbp - 48], xmm0
	vmovss xmm0, dword ptr [r15 + 56]
	xor r15d, r15d
	vaddss xmm0, xmm0, dword ptr [rip + int_240764]
	vmovaps xmmword ptr [rbp - 144], xmm2
	vmovaps xmmword ptr [rbp - 192], xmm1
	vmovss dword ptr [rbp - 44], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vxorps xmm2, xmm2, xmm0
	vxorps xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [r12]
	vmovaps xmmword ptr [rbp - 176], xmm2
	vmovaps xmmword ptr [rbp - 128], xmm0
	vmovaps xmmword ptr [rbp - 160], xmm1
	push 7
	pop r12
	lea r13, [rbp - 240]
.L139b4c:
	cmp r15d, 4
	je .L139c23
	vmovaps xmm0, xmmword ptr [rbp - 176]
	test r15d, r15d
	je .L139b6b
	vmovaps xmm0, xmmword ptr [rbp - 144]
.L139b6b:
	vmovaps xmm1, xmmword ptr [rbp - 192]
	cmp r15d, 3
	je .L139b7e
	vmovaps xmm1, xmmword ptr [rbp - 128]
.L139b7e:
	cmp r15d, 2
	jb .L139b8a
	vxorps xmm0, xmm0, xmm0
	jmp .L139b8e
.L139b8a:
	vxorps xmm1, xmm1, xmm1
.L139b8e:
	vxorps xmm2, xmm2, xmm2
	vmovss xmm3, dword ptr [rbp - 48]
	mov edi, NATIVE_DRAW_LIGHT_WITH_RANGE
	lea rsi, [rbp - 112]
	mov edx, r12d
	mov rcx, r13
	vmovups ymmword ptr [rbp - 240], ymm2
	vbroadcastss xmm2, xmm0
	vfmadd132ss xmm0, xmm3, dword ptr [r14 + 72]
	vmovsd xmm3, qword ptr [r14 + 64]
	vfmadd213ps xmm3, xmm2, xmmword ptr [rbp - 160]
	vmovsd xmm2, qword ptr [r14 + 80]
	vfmadd231ss xmm0, xmm1, dword ptr [r14 + 88]
	vbroadcastss xmm1, xmm1
	vaddss xmm0, xmm0, dword ptr [rbp - 44]
	vfmadd213ps xmm1, xmm2, xmm3
	vmovlps qword ptr [rbp - 112], xmm1
	vmovss dword ptr [rbp - 104], xmm0
	and dword ptr [rbp - 100], 0
	vpmovzxbq xmm0, word ptr [rbx]
	vmovdqa xmmword ptr [rbp - 96], xmm0
	movzx eax, byte ptr [rbx + 2]
	mov qword ptr [rbp - 80], rax
	mov qword ptr [rbp - 72], 1080033280
	mov qword ptr [rbp - 64], 1086324736
	vzeroupper
	call call_native_guarded
	inc r15d
	jmp .L139b4c
.L139c23:
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_vehicle_glow_lights, . - draw_vehicle_glow_lights
.endif

// Combines an opaque color and a 32-bit value into one 64-bit number.
.ifndef FROM_C_pack_argb_with_value
	.section .text.pack_argb_with_value,"ax",@progbits
	.globl pack_argb_with_value
	.type pack_argb_with_value,@function
pack_argb_with_value:
	bswap esi
	mov eax, edi
	shr esi, 8
	lea ecx, [rsi + 16777216]
	shl rcx, 32
	or rax, rcx
	ret
	.size pack_argb_with_value, . - pack_argb_with_value
.endif

// Unsure: validates a vehicle's component 9 object and returns a status code.
.ifndef FROM_C_get_vehicle_draw_handler
	.section .text.get_vehicle_draw_handler,"ax",@progbits
	.globl get_vehicle_draw_handler
	.type get_vehicle_draw_handler,@function
get_vehicle_draw_handler:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	mov r14, rdi
	call is_valid_pointer
	test eax, eax
	je .L139c7b
	cmp byte ptr [r14 + 48], 2
	jne .L139c7b
	push 9
	pop rsi
	mov rdi, r14
	call get_entity_extension
	mov r15, rax
	jmp .L139c7e
.L139c7b:
	xor r15d, r15d
.L139c7e:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L139c90
	mov r12, qword ptr [r15 + 40]
	jmp .L139c93
.L139c90:
	xor r12d, r12d
.L139c93:
	and qword ptr [rbx], 0
	mov rdi, r12
	call is_valid_pointer
	mov ecx, eax
	push 1
	pop rax
	test ecx, ecx
	je .L139cf1
	cmp qword ptr [r12], GAME_A786EF0
	jne .L139cf1
	cmp qword ptr [r12 + 176], r14
	jne .L139cf1
	mov qword ptr [rbx], r12
	push 6
	pop rax
	cmp qword ptr [r12 + 432], GAME_A786858
	jne .L139cf1
	cmp qword ptr [r12 + 496], r12
	jne .L139cf1
	cmp qword ptr [r12 + 696], r12
	jne .L139cf1
	mov eax, dword ptr [r15 + 24]
	shl eax, 23
	sar eax, 31
	and eax, 6
.L139cf1:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_vehicle_draw_handler, . - get_vehicle_draw_handler
.endif

// Unsure: searches an asset's parameter list for one key and returns its index.
.ifndef FROM_C_find_dependency_texture_index
	.section .text.find_dependency_texture_index,"ax",@progbits
	.globl find_dependency_texture_index
	.type find_dependency_texture_index,@function
find_dependency_texture_index:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call is_valid_heap_pointer
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L139d4f
	mov ecx, dword ptr [rbx + 4]
	cmp rcx, 256
	ja .L139d4f
	add rcx, rcx
	xor eax, eax
	xor edx, edx
.L139d23:
	cmp rcx, rdx
	je .L139d4f
	add rdx, 2
	mov esi, edx
	cmp dword ptr [rbx + 4*rsi], 321178074
	jne .L139d23
	mov edi, dword ptr [rbx + 4*rdx + 4]
	mov eax, GAME_CODE_1532540
	call rax
	mov ecx, eax
	xor eax, eax
	lea edx, [rcx - 1]
	cmp edx, -3
	cmovb eax, ecx
.L139d4f:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size find_dependency_texture_index, . - find_dependency_texture_index
.endif

// Unsure: loads an asset record by name and searches it for the same key.
.ifndef FROM_C_find_asset_texture_index
	.section .text.find_asset_texture_index,"ax",@progbits
	.globl find_asset_texture_index
	.type find_asset_texture_index,@function
find_asset_texture_index:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, qword ptr [GAME_E0F41C0]
	mov r14, rdi
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L139d89
	push 9
	pop rdx
	mov eax, GAME_CODE_DD36A0
	mov rdi, rbx
	mov rsi, r14
	call rax
	mov r14, rax
	jmp .L139d8c
.L139d89:
	xor r14d, r14d
.L139d8c:
	mov rdi, r14
	call is_valid_heap_pointer
	test eax, eax
	je .L139dab
	mov edi, dword ptr [r14 + 12]
	mov eax, GAME_CODE_1532540
	call rax
	lea ecx, [rax + 2]
	cmp ecx, 3
	jae .L139db2
.L139dab:
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	ret
.L139db2:
	mov ecx, GAME_CODE_DF9A20
	mov rdi, rbx
	mov esi, eax
	mov edx, 168
	call rcx
	mov rdi, rax
	pop rbx
	pop r14
	pop rbp
	jmp find_dependency_texture_index
	.size find_asset_texture_index, . - find_asset_texture_index
.endif

// Unsure: validates an object's linked render data and a count limit.
.ifndef FROM_C_is_draw_handler_ready
	.section .text.is_draw_handler_ready,"ax",@progbits
	.globl is_draw_handler_ready
	.type is_draw_handler_ready,@function
is_draw_handler_ready:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15, qword ptr [rdi]
	mov r14, rdi
	mov r12, rsi
	mov rdi, r15
	call is_valid_pointer
	xor ebx, ebx
	test eax, eax
	je .L139e4c
	cmp qword ptr [r15], GAME_A381800
	jne .L139e4c
	cmp qword ptr [r15 + 64], r12
	jne .L139e4c
	cmp qword ptr [r15 + 72], r14
	jne .L139e4c
	cmp dword ptr [r15 + 120], 1
	jne .L139e4c
	mov r12, qword ptr [r15 + 104]
	mov r14, qword ptr [GAME_B210E58]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L139e4c
	cmp qword ptr [r12 + 8], r15
	je .L139e57
.L139e4c:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L139e57:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L139e4c
	mov rdi, qword ptr [r14]
	call is_valid_pointer
	test eax, eax
	je .L139e4c
	mov rdi, qword ptr [r14 + 32]
	call is_valid_pointer
	test eax, eax
	je .L139e4c
	mov eax, dword ptr [r14 + 24]
	xor ebx, ebx
	cmp eax, 16777214
	setb bl
	jmp .L139e4c
	.size is_draw_handler_ready, . - is_draw_handler_ready
.endif

// Builds the ordered list of 123 part slots, available ones first.
.ifndef FROM_C_build_vehicle_part_order
	.section .text.build_vehicle_part_order,"ax",@progbits
	.globl build_vehicle_part_order
	.type build_vehicle_part_order,@function
build_vehicle_part_order:
	cmp dword ptr [rip + is_sticker_split_enabled], 0
	je .L167822
	xor eax, eax
	lea rcx, [rip + vehicle_part_order]
.L167809:
	cmp rax, 123
	je .L167817
	mov byte ptr [rax + rcx], al
	inc rax
	jmp .L167809
.L167817:
	mov dword ptr [rip + vehicle_part_order_count], 123
	ret
.L167822:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	vxorps xmm0, xmm0, xmm0
	lea r14, [rbp - 176]
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	mov rbx, rsi
	xor r12d, r12d
	vmovups ymmword ptr [r14 + 91], ymm0
	vmovups ymmword ptr [r14 + 64], ymm0
	vmovups ymmword ptr [r14 + 32], ymm0
	vmovups ymmword ptr [r14], ymm0
	vzeroupper
	call list_vehicle_mod_options
	mov ecx, eax
	lea r15, [rip + data_271590]
	sar ecx, 31
	andn r13d, ecx, eax
.L16787e:
	cmp r12, r13
	je .L1678cc
	mov rax, qword ptr [rip + model_entry_table]
	mov edi, dword ptr [rax + 8*r12]
	call find_vehicle_model_info
	mov rdi, rax
	call get_model_info_type_hash
	mov rcx, r14
	xor edx, edx
.L1678a0:
	cmp rdx, 984
	je .L1678c7
	cmp dword ptr [rdx + r15], eax
	jne .L1678be
	mov sil, byte ptr [rcx]
	cmp sil, -1
	je .L1678be
	inc sil
	mov byte ptr [rcx], sil
.L1678be:
	add rdx, 8
	inc rcx
	jmp .L1678a0
.L1678c7:
	inc r12
	jmp .L16787e
.L1678cc:
	mov rdi, rbx
	mov esi, 1606258253
	call find_vehicle_part_of_slot
	xor r12d, r12d
	xor r14d, r14d
	mov qword ptr [rbp - 48], rax
.L1678e3:
	cmp r14, 123
	je .L167996
	cmp r14, 114
	jne .L167905
	xor edi, edi
	mov rsi, rbx
	call is_part_in_slot
	test eax, eax
	je .L16798e
.L167905:
	mov r13b, byte ptr [rbp + r14 - 176]
	cmp r13b, 1
	ja .L16797d
	lea rax, [8*r14]
	mov rdi, rbx
	mov esi, dword ptr [rax + r15]
	call find_vehicle_part_of_slot
	test rax, rax
	setne cl
	cmp r13b, 1
	setne dl
	or dl, cl
	cmp dl, 1
	jne .L16797d
	test rax, rax
	je .L16795e
	cmp qword ptr [rbp - 48], 0
	mov al, byte ptr [r15 + 8*r14 + 7]
	sete cl
	cmp r14, 111
	setb dl
	test al, 1
	jne .L16797d
	or cl, dl
	jne .L167979
	jmp .L16797d
.L16795e:
	cmp qword ptr [rbp - 48], 0
	sete al
	cmp r14, 111
	setb cl
	or cl, al
	cmp cl, 1
	jne .L16797d
	mov al, byte ptr [r15 + 8*r14 + 7]
.L167979:
	test al, 8
	je .L16798e
.L16797d:
	movsxd rax, r12d
	inc r12d
	lea rcx, [rip + vehicle_part_order]
	mov byte ptr [rax + rcx], r14b
.L16798e:
	inc r14
	jmp .L1678e3
.L167996:
	mov dword ptr [rip + vehicle_part_order_count], r12d
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_vehicle_part_order, . - build_vehicle_part_order
.endif

// Collects a vehicle's parts and separates liveries from stickers.
.ifndef FROM_C_split_liveries_and_stickers
	.section .text.split_liveries_and_stickers,"ax",@progbits
	.globl split_liveries_and_stickers
	.type split_liveries_and_stickers,@function
split_liveries_and_stickers:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov qword ptr [rbp - 80], rsi
	mov ecx, dword ptr [rip + open_menu_page_id]
	mov eax, dword ptr [rip + open_menu_page_id]
	cmp ecx, -2
	jg .L1679e1
	xor r13d, r13d
	cmp eax, -2
	jne .L1679ff
	xor eax, eax
	jmp .L167a0c
.L1679e1:
	lea rcx, [rip + data_271590]
	test eax, eax
	js .L167ae1
	movsxd rax, dword ptr [rip + open_menu_page_id]
	mov ebx, dword ptr [rcx + 8*rax]
	jmp .L167ae3
.L1679ff:
	movsxd rcx, dword ptr [rip + open_menu_page_id]
	push -3
	pop rax
	sub rax, rcx
.L167a0c:
	lea rcx, [rbp - 96]
	mov ebx, 255
	and dword ptr [rcx], 0
	lea rcx, [rip + data_271510]
	mov r14d, dword ptr [rcx + 4*rax]
.L167a23:
	mov edi, r14d
	lea rsi, [rbp - 96]
	call find_recipe_token_entry
	movsxd r15, r13d
	test rax, rax
	je .L167a9b
	cmp r13d, 2560
	jge .L167a9b
	mov rdi, rax
	mov r12, rax
	call get_token_paint_data
	test eax, eax
	je .L167a23
	mov edi, eax
	lea rsi, [rbp - 92]
	call get_paint_color_and_finish
	mov edx, eax
	mov ecx, eax
	mov esi, eax
	shl rax, 32
	inc r13d
	shr edx, 8
	shr ecx, 16
	and esi, ebx
	and edx, ebx
	lea ecx, [rsi + 2*rcx]
	lea edx, [rdx + 4*rdx]
	add ecx, edx
	mov rdx, qword ptr [rip + model_entry_table]
	shr ecx, 9
	or ecx, dword ptr [rbp - 92]
	shl rcx, 56
	or rax, rcx
	mov ecx, dword ptr [r12 + 28]
	or rcx, rax
	mov qword ptr [rdx + 8*r15], rcx
	jmp .L167a23
.L167a9b:
	mov rax, qword ptr [rip + model_entry_table]
	push 1
	pop rcx
.L167aa5:
	cmp rcx, r15
	jge .L167ad5
	mov rdx, qword ptr [rax + 8*rcx]
	mov rsi, rcx
	mov rdi, rcx
.L167ab4:
	sub rdi, 1
	jb .L167acc
	mov r8, qword ptr [rax + 8*rdi]
	cmp r8, rdx
	jbe .L167acc
	mov qword ptr [rax + 8*rsi], r8
	mov rsi, rdi
	jmp .L167ab4
.L167acc:
	mov qword ptr [rax + 8*rsi], rdx
	inc rcx
	jmp .L167aa5
.L167ad5:
	mov dword ptr [rip + livery_sticker_split_count], r13d
	jmp .L167f53
.L167ae1:
	xor ebx, ebx
.L167ae3:
	and dword ptr [rbp - 60], 0
	cmp dword ptr [rip + open_menu_page_id], 0
	mov dword ptr [rbp - 44], ebx
	js .L167b02
	mov eax, dword ptr [rip + open_menu_page_id]
	cmp eax, 111
	jae .L167bc1
.L167b02:
	mov ecx, dword ptr [rip + open_menu_page_id]
	mov rsi, qword ptr [rbp - 80]
	mov edx, ebx
	xor r8d, r8d
	xor r13d, r13d
	shr ecx, 31
	call list_vehicle_mod_options
	mov r12d, eax
	lea rbx, [rip + vehicle_paint_data_271970]
.L167b26:
	cmp dword ptr [rbp - 44], 2153615120
	movsxd r15, r12d
	jne .L167b8e
	cmp r13, 550
	ja .L167b8e
	cmp r12d, 2559
	jg .L167b8e
	mov r14d, dword ptr [rbx + 4*r13]
	mov edi, r14d
	call find_vehicle_model_info
	test rax, rax
	je .L167b5e
	cmp byte ptr [rax + 25], 1
	sete al
	jmp .L167b60
.L167b5e:
	xor eax, eax
.L167b60:
	mov rcx, qword ptr [rip + model_entry_table]
	xor edx, edx
.L167b69:
	cmp rdx, r15
	jge .L167b7e
	test al, 1
	je .L167b7e
	cmp r14d, dword ptr [rcx + 8*rdx]
	setne al
	inc rdx
	jmp .L167b69
.L167b7e:
	test al, 1
	je .L167b89
	inc r12d
	mov qword ptr [rcx + 8*r15], r14
.L167b89:
	inc r13
	jmp .L167b26
.L167b8e:
	cmp dword ptr [rip + open_menu_page_id], 0
	js .L167d64
	movsxd rax, dword ptr [rip + open_menu_page_id]
	lea rdx, [rip + data_271590]
	mov ebx, dword ptr [rbp - 44]
	test byte ptr [rdx + 8*rax + 7], 1
	jne .L167f62
	xor ecx, ecx
	mov r14d, r12d
	jmp .L167d73
.L167bc1:
	mov edi, dword ptr [rip + open_menu_page_id]
	call is_livery_slot
	mov dword ptr [rbp - 88], eax
	test eax, eax
	je .L167be0
	cmp dword ptr [rip + selected_livery_slot], 0
	js .L16807b
.L167be0:
	lea r12, [rip + vehicle_paint_data_27a960]
	lea r14, [rip + vehicle_paint_data_27aa10]
	mov qword ptr [rbp - 72], 0
	mov qword ptr [rbp - 56], 0
.L167bfe:
	mov edi, ebx
	lea rsi, [rbp - 60]
	call find_recipe_token_entry
	test rax, rax
	je .L167d5b
	cmp dword ptr [rbp - 56], 2559
	ja .L167d5b
	mov r15d, dword ptr [rax + 28]
	mov r13, rax
	cmp ebx, 2428829447
	je .L167c40
	cmp ebx, 2231115944
	jne .L167c50
	mov rdi, r13
	call find_part_definition
	jmp .L167c4c
.L167c40:
	mov rsi, qword ptr [rbp - 80]
	mov edi, r15d
	call is_part_in_slot
.L167c4c:
	test eax, eax
	je .L167bfe
.L167c50:
	cmp dword ptr [rbp - 88], 0
	je .L167cda
	xor eax, eax
	cmp ebx, 3860399160
	jne .L167c80
.L167c64:
	cmp rax, 168
	je .L167ca9
	lea rcx, [rax + 8]
	cmp dword ptr [rax + r12], r15d
	mov rax, rcx
	jne .L167c64
	lea rax, [rcx + r12 - 8]
	jmp .L167c9a
.L167c80:
	cmp rax, 1512
	je .L167cad
	lea rcx, [rax + 8]
	cmp dword ptr [rax + r14], r15d
	mov rax, rcx
	jne .L167c80
	lea rax, [rcx + r14 - 8]
.L167c9a:
	movzx eax, byte ptr [rax + 4]
	cmp eax, 10
	ja .L167bfe
	jmp .L167cb0
.L167ca9:
	push 4
	jmp .L167caf
.L167cad:
	push 8
.L167caf:
	pop rax
.L167cb0:
	cmp dword ptr [rip + selected_livery_slot], 0
	js .L167cc5
	cmp eax, dword ptr [rip + selected_livery_slot]
	jne .L167bfe
.L167cc5:
	mov ecx, dword ptr [rip + selected_livery_slot]
	mov eax, eax
	lea rdx, [rip + vehicle_part_group_counts]
	shr ecx, 31
	add dword ptr [rdx + 4*rax], ecx
.L167cda:
	lea rax, [rip + vehicle_paint_data_27a570]
	xor ebx, ebx
.L167ce3:
	cmp rbx, -251
	je .L167cfa
	cmp dword ptr [rax], r15d
	je .L167d0b
	dec rbx
	add rax, 4
	jmp .L167ce3
.L167cfa:
	mov rdi, r13
	call find_part_definition
	xor ecx, ecx
	test eax, eax
	sete cl
	jmp .L167d0d
.L167d0b:
	xor ecx, ecx
.L167d0d:
	mov rax, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 72]
	sub ecx, ebx
	mov ebx, dword ptr [rbp - 44]
	shl rcx, 32
	or rcx, r15
	inc eax
	mov rdx, rdi
	mov qword ptr [rbp - 56], rax
	mov rax, qword ptr [rip + model_entry_table]
.L167d31:
	test rdx, rdx
	je .L167d4a
	mov rsi, qword ptr [rax + rdx - 8]
	cmp rsi, rcx
	jbe .L167d4a
	mov qword ptr [rax + rdx], rsi
	add rdx, -8
	jmp .L167d31
.L167d4a:
	add rdi, 8
	mov qword ptr [rax + rdx], rcx
	mov qword ptr [rbp - 72], rdi
	jmp .L167bfe
.L167d5b:
	mov r14, qword ptr [rbp - 56]
	jmp .L167f3b
.L167d64:
	xor ecx, ecx
	mov r14d, r12d
.L167d69:
	mov ebx, dword ptr [rbp - 44]
.L167d6c:
	lea rdx, [rip + data_271590]
.L167d73:
	mov eax, dword ptr [rip + is_sticker_split_enabled]
	test cl, cl
	jne .L167df0
	test eax, eax
	je .L167df0
	test ebx, ebx
	je .L167df0
	movsxd rax, dword ptr [rip + open_menu_page_id]
	test byte ptr [rdx + 8*rax + 7], 1
	jne .L167df0
	lea r13, [rbp - 60]
.L167d97:
	movsxd rbx, r14d
.L167d9a:
	mov edi, dword ptr [rbp - 44]
	mov rsi, r13
	call find_recipe_token_entry
	test rax, rax
	je .L167df0
	cmp r14d, 2559
	jg .L167df0
	mov eax, dword ptr [rax + 28]
	mov rcx, qword ptr [rip + model_entry_table]
	mov dl, 1
	cmp r14d, r12d
	jle .L167dcb
	cmp eax, dword ptr [rcx + 8*rbx - 8]
	setne dl
.L167dcb:
	xor esi, esi
.L167dcd:
	cmp rsi, r15
	jge .L167de2
	test dl, 1
	je .L167de2
	cmp eax, dword ptr [rcx + 8*rsi]
	setne dl
	inc rsi
	jmp .L167dcd
.L167de2:
	test dl, 1
	je .L167d9a
	inc r14d
	mov qword ptr [rcx + 8*rbx], rax
	jmp .L167d97
.L167df0:
	cmp dword ptr [rip + selected_livery_slot], 0
	js .L167e66
.L167df9:
	cmp dword ptr [rip + selected_livery_slot], 0
	js .L167ea4
	mov eax, r14d
	mov qword ptr [rbp - 56], 0
	sar eax, 31
	andn ebx, eax, r14d
	xor r14d, r14d
.L167e1c:
	cmp rbx, r14
	je .L167ea8
	mov rax, qword ptr [rip + model_entry_table]
	mov edi, dword ptr [rax + 8*r14]
	call find_vehicle_model_info
	mov rdi, rax
	call classify_part_category
	cmp eax, dword ptr [rip + selected_livery_slot]
	jne .L167e61
	mov rax, qword ptr [rip + model_entry_table]
	mov rsi, qword ptr [rbp - 56]
	mov rcx, qword ptr [rax + 8*r14]
	movsxd rdx, esi
	inc esi
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rax + 8*rdx], rcx
.L167e61:
	inc r14
	jmp .L167e1c
.L167e66:
	cmp dword ptr [rip + open_menu_page_id], 0
	js .L167df9
	cmp dword ptr [rip + open_menu_page_id], 0
	je .L167e87
	mov eax, dword ptr [rip + open_menu_page_id]
	cmp eax, 84
	jne .L167df9
.L167e87:
	xor eax, eax
	lea rbx, [rip + vehicle_part_group_counts]
.L167e90:
	cmp rax, 44
	je .L167ffd
	and dword ptr [rax + rbx], 0
	add rax, 4
	jmp .L167e90
.L167ea4:
	mov qword ptr [rbp - 56], r14
.L167ea8:
	mov edi, dword ptr [rbp - 44]
	call find_mod_group_info
	test rax, rax
	je .L167f2b
	mov rcx, qword ptr [rbp - 56]
	mov rbx, qword ptr [rip + model_entry_table]
	mov r15, rax
	xor r12d, r12d
	xor r13d, r13d
	mov eax, ecx
	sar eax, 31
	andn r14d, eax, ecx
.L167ed3:
	cmp r13, r14
	je .L167f2b
	mov edi, dword ptr [rbx + 8*r13]
	call find_vehicle_model_info
	mov rdi, r15
	mov rsi, rax
	call find_current_group_choice
	mov ecx, dword ptr [rbx + 8*r13]
	mov eax, eax
	mov rdx, rax
	shl rdx, 32
	or rcx, rdx
	mov rdx, r12
.L167eff:
	test rdx, rdx
	je .L167f1e
	mov rsi, qword ptr [rbx + rdx - 8]
	mov rdi, rsi
	shr rdi, 32
	cmp edi, eax
	jbe .L167f1e
	mov qword ptr [rbx + rdx], rsi
	add rdx, -8
	jmp .L167eff
.L167f1e:
	mov qword ptr [rbx + rdx], rcx
	inc r13
	add r12, 8
	jmp .L167ed3
.L167f2b:
	cmp dword ptr [rip + open_menu_page_id], 0
	mov ebx, dword ptr [rbp - 44]
	mov r14, qword ptr [rbp - 56]
	js .L167f4c
.L167f3b:
	mov rsi, qword ptr [rip + model_entry_table]
	mov edi, ebx
	mov edx, r14d
	call sort_listed_parts_first
.L167f4c:
	mov dword ptr [rip + livery_sticker_split_count], r14d
.L167f53:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L167f62:
	mov rdi, qword ptr [rbp - 80]
	mov esi, ebx
	call find_vehicle_part_of_slot
	mov qword ptr [rbp - 88], rax
	test rax, rax
	je .L168071
	mov eax, r12d
.L167f7d:
	movsxd rbx, eax
	mov qword ptr [rbp - 56], rax
.L167f84:
	mov edi, dword ptr [rbp - 44]
	lea rsi, [rbp - 60]
	call find_recipe_token_entry
	mov cl, 1
	test rax, rax
	je .L168098
	mov r14, qword ptr [rbp - 56]
	cmp r14d, 2559
	jg .L167d69
	mov r14d, dword ptr [rax + 28]
	mov rdi, rax
	call count_slots_of_type_sixteen
	mov rdi, qword ptr [rbp - 88]
	mov r13d, eax
	call count_slots_of_type_sixteen
	cmp r13d, eax
	mov rax, qword ptr [rip + model_entry_table]
	setne cl
	xor edx, edx
.L167fd3:
	cmp rdx, rbx
	jge .L167fe9
	test cl, 1
	jne .L167fe9
	cmp r14d, dword ptr [rax + 8*rdx]
	sete cl
	inc rdx
	jmp .L167fd3
.L167fe9:
	test cl, 1
	jne .L167f84
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rax + 8*rbx], r14
	inc ecx
	mov rax, rcx
	jmp .L167f7d
.L167ffd:
	mov eax, r14d
	mov r12, r14
	xor r15d, r15d
	sar eax, 31
	andn r14d, eax, r14d
.L16800e:
	cmp r14, r15
	je .L16803a
	mov rax, qword ptr [rip + model_entry_table]
	mov edi, dword ptr [rax + 8*r15]
	call find_vehicle_model_info
	mov rdi, rax
	call classify_part_category
	cmp eax, 10
	ja .L168035
	mov eax, eax
	inc dword ptr [rbx + 4*rax]
.L168035:
	inc r15
	jmp .L16800e
.L16803a:
	mov eax, dword ptr [rip + open_menu_page_id]
	mov r14, r12
	cmp eax, 84
	jne .L167df9
	mov esi, dword ptr [rip + vehicle_part_group_counts]
	mov edx, dword ptr [rip + vehicle_paint_int_2eff24]
	mov ecx, dword ptr [rip + is_sticker_split_enabled]
	lea rdi, [rip + aLiverySplitDLi]
	xor eax, eax
	call write_log_line
	jmp .L167df9
.L168071:
	xor ecx, ecx
	mov r14d, r12d
	jmp .L167d6c
.L16807b:
	xor eax, eax
	lea rcx, [rip + vehicle_part_group_counts]
.L168084:
	cmp rax, 44
	je .L167be0
	and dword ptr [rax + rcx], 0
	add rax, 4
	jmp .L168084
.L168098:
	mov ebx, dword ptr [rbp - 44]
	mov r14, qword ptr [rbp - 56]
	jmp .L167d6c
	.size split_liveries_and_stickers, . - split_liveries_and_stickers
.endif

// Stores a slot's original value for the current vehicle once.
.ifndef FROM_C_remember_original_vehicle_part
	.section .text.remember_original_vehicle_part,"ax",@progbits
	.globl remember_original_vehicle_part
	.type remember_original_vehicle_part,@function
remember_original_vehicle_part:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edx
	mov r14d, esi
	call find_remembered_part_slot
	test eax, eax
	mov eax, dword ptr [rip + remembered_part_count]
	sets cl
	cmp eax, 24
	setl dl
	and dl, cl
	cmp dl, 1
	jne .L1680ef
	cdqe
	lea rcx, [rip + original_part_vehicle]
	mov dword ptr [rcx + 4*rax + 16], r14d
	movsxd rax, dword ptr [rip + remembered_part_count]
	lea edx, [rax + 1]
	mov dword ptr [rip + remembered_part_count], edx
	mov dword ptr [rcx + 4*rax + 112], ebx
.L1680ef:
	pop rbx
	pop r14
	pop rbp
	ret
	.size remember_original_vehicle_part, . - remember_original_vehicle_part
.endif

// Checks whether any matching table part shares the fitted part's slot.
.ifndef FROM_C_is_part_in_slot
	.section .text.is_part_in_slot,"ax",@progbits
	.globl is_part_in_slot
	.type is_part_in_slot,@function
is_part_in_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, edi
	mov rdi, rsi
	mov esi, 2243836350
	call find_vehicle_part_of_slot
	lea r12, [rip + vehicle_paint_data_27a134]
	xor r13d, r13d
	mov qword ptr [rbp - 48], rax
.L16811f:
	cmp qword ptr [rbp - 48], 0
	setne al
	cmp r13, 90
	setb r14b
	and r14b, al
	cmp r14b, 1
	jne .L168173
	test ebx, ebx
	je .L168143
	cmp dword ptr [r12 - 4], ebx
	jne .L16816a
.L168143:
	mov edi, dword ptr [r12]
	call find_vehicle_model_info
	test rax, rax
	je .L16816a
	mov rdi, rax
	call count_slots_of_type_sixteen
	mov rdi, qword ptr [rbp - 48]
	mov r15d, eax
	call count_slots_of_type_sixteen
	cmp r15d, eax
	je .L168173
.L16816a:
	inc r13
	add r12, 12
	jmp .L16811f
.L168173:
	movzx eax, r14b
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size is_part_in_slot, . - is_part_in_slot
.endif

// Returns true for slot 115 or 116.
.ifndef FROM_C_is_livery_slot
	.section .text.is_livery_slot,"ax",@progbits
	.globl is_livery_slot
	.type is_livery_slot,@function
is_livery_slot:
	xor eax, eax
	cmp edi, 122
	ja .L16819e
	cmp edi, 115
	jne .L168196
	push 1
	pop rax
	ret
.L168196:
	xor eax, eax
	cmp edi, 116
	sete al
.L16819e:
	ret
	.size is_livery_slot, . - is_livery_slot
.endif

// Binary searches the part definitions by the part's hash.
.ifndef FROM_C_find_part_definition
	.section .text.find_part_definition,"ax",@progbits
	.globl find_part_definition
	.type find_part_definition,@function
find_part_definition:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rdi + 16]
	mov edi, GAME_E0EDB10
	call read_game_global_pointer
	test rbx, rbx
	je .L1681bd
	mov ecx, dword ptr [rbx + 16]
	jmp .L1681bf
.L1681bd:
	xor ecx, ecx
.L1681bf:
	push -1
	pop rdx
	xor esi, esi
	test rax, rax
	je .L1681f1
	mov rdi, qword ptr [rax + 272]
	test ecx, ecx
	setne r8b
	test rdi, rdi
	setne r9b
	and r9b, r8b
	cmp r9b, 1
	jne .L1681f3
	movzx edx, word ptr [rax + 280]
	dec edx
	jmp .L1681f3
.L1681f1:
	xor edi, edi
.L1681f3:
	push 16
	pop r8
.L1681f7:
	cmp esi, edx
	jg .L168273
	lea r10d, [rsi + rdx]
	sar r10d
	movsxd r9, r10d
	imul r11, r9, 48
	mov r9d, dword ptr [rdi + r11]
	cmp r9d, ecx
	jne .L16824f
	mov eax, dword ptr [rdi + r11 + 24]
	mov r10, qword ptr [rdi + r11 + 16]
	cmp ax, 16
	cmovae eax, r8d
	xor ebx, ebx
	movzx r11d, ax
	xor eax, eax
.L16822c:
	test r10, r10
	je .L16826c
	cmp ebx, r11d
	jae .L16826c
	cmp dword ptr [r10], 1930979378
	jne .L168247
	cmp word ptr [r10 + 16], 0
	jne .L168266
.L168247:
	inc ebx
	add r10, 24
	jmp .L16822c
.L16824f:
	lea r11d, [r10 - 1]
	inc r10d
	cmp ecx, r9d
	cmovb r10d, esi
	cmovb edx, r11d
	mov esi, r10d
	jmp .L16826c
.L168266:
	mov rax, qword ptr [r10 + 8]
	mov eax, dword ptr [rax]
.L16826c:
	cmp r9d, ecx
	jne .L1681f7
	jmp .L168275
.L168273:
	xor eax, eax
.L168275:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size find_part_definition, . - find_part_definition
.endif

// Reorders pairs so those matching the vehicle type come first.
.ifndef FROM_C_sort_listed_parts_first
	.section .text.sort_listed_parts_first,"ax",@progbits
	.globl sort_listed_parts_first
	.type sort_listed_parts_first,@function
sort_listed_parts_first:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, edx
	mov r14, rsi
	mov r15d, edi
	call get_saved_item_count
	mov rcx, qword ptr [rip + favorite_vehicle_list]
	movsxd rsi, ebx
	mov eax, eax
	xor edi, edi
	xor r8d, r8d
	lea rdx, [rcx + 16]
.L1682a9:
	cmp rdi, rax
	jae .L168335
	cmp r8d, ebx
	jge .L168335
	mov r9, rdi
	shl r9, 5
	mov r10d, dword ptr [rcx + r9 + 24]
	mov r11d, r10d
	and r10d, 4034920448
	and r11d, 4026531840
	cmp r10d, 1350565888
	sete r10b
	cmp r11d, 1342177280
	setne r11b
	or r11b, r10b
	jne .L16832d
	lea r10, [rcx + r9]
	cmp dword ptr [r10 + 20], r15d
	jne .L16832d
	movsxd r10, r8d
	add r9, rdx
	mov r11, r10
.L168302:
	cmp r11, rsi
	jge .L16832d
	mov r12, qword ptr [r14 + 8*r11]
	cmp dword ptr [r9], r12d
	je .L168321
	inc r11
	jmp .L168302
.L168315:
	mov r9, qword ptr [r14 + 8*r11 - 8]
	mov qword ptr [r14 + 8*r11], r9
	dec r11
.L168321:
	cmp r11, r10
	jg .L168315
	inc r8d
	mov qword ptr [r14 + 8*r10], r12
.L16832d:
	inc rdi
	jmp .L1682a9
.L168335:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size sort_listed_parts_first, . - sort_listed_parts_first
.endif

// Returns the category index of a part from its tags.
.ifndef FROM_C_classify_part_category
	.section .text.classify_part_category,"ax",@progbits
	.globl classify_part_category
	.type classify_part_category,@function
classify_part_category:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov eax, dword ptr [rip + open_menu_page_id]
	cmp eax, 84
	jne .L16836a
	xor ebx, ebx
	test rdi, rdi
	je .L1683a4
	mov r14, qword ptr [rdi + 80]
	mov r12d, dword ptr [rdi + 72]
	movzx r15d, byte ptr [rdi + 113]
	jmp .L1683ad
.L16836a:
	test rdi, rdi
	je .L16837e
	mov rax, qword ptr [rdi + 16]
	test rax, rax
	je .L16837e
	mov rax, qword ptr [rax + 64]
	jmp .L168380
.L16837e:
	xor eax, eax
.L168380:
	lea rdx, [rip + vehicle_paint_data_2250b0]
	xor ecx, ecx
	push 10
	pop rbx
.L16838c:
	cmp rcx, 10
	je .L1683f3
	test qword ptr [rdx], rax
	jne .L1683a0
	inc rcx
	add rdx, 24
	jmp .L16838c
.L1683a0:
	mov ebx, ecx
	jmp .L1683f3
.L1683a4:
	xor r12d, r12d
	xor r14d, r14d
	xor r15d, r15d
.L1683ad:
	mov rdi, r14
	and rdi, -5
	call is_valid_pointer
	mov ecx, r12d
	push 1
	pop rdx
.L1683bf:
	test eax, eax
	je .L1683f3
	cmp ecx, 255
	ja .L1683f3
	cmp r15, rcx
	jae .L1683f3
	mov esi, dword ptr [r14 + 4*r15]
	lea edi, [rsi - 57]
	cmp edi, 2
	jb .L1683e8
	mov edi, edx
	cmp esi, 106
	je .L1683ea
	cmp esi, 27
	jne .L1683f1
.L1683e8:
	mov edi, ebx
.L1683ea:
	inc r15
	mov ebx, edi
	jmp .L1683bf
.L1683f1:
	xor ebx, ebx
.L1683f3:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size classify_part_category, . - classify_part_category
.endif

// Finds a slot in the remembered originals, clearing them when the vehicle changes.
.ifndef FROM_C_find_remembered_part_slot
	.section .text.find_remembered_part_slot,"ax",@progbits
	.globl find_remembered_part_slot
	.type find_remembered_part_slot,@function
find_remembered_part_slot:
	mov rax, qword ptr [rdi]
	cmp qword ptr [rip + original_part_vehicle], rax
	jne .L168429
	mov rcx, qword ptr [rdi + 8]
	cmp qword ptr [rip + vehicle_paint_long_2efdc0], rcx
	jne .L16842d
	mov eax, dword ptr [rip + remembered_part_count]
	mov ecx, eax
	sar ecx, 31
	andn ecx, ecx, eax
	jmp .L168444
.L168429:
	mov rcx, qword ptr [rdi + 8]
.L16842d:
	mov qword ptr [rip + original_part_vehicle], rax
	mov qword ptr [rip + vehicle_paint_long_2efdc0], rcx
	and dword ptr [rip + remembered_part_count], 0
	xor ecx, ecx
.L168444:
	xor edx, edx
	push -1
	pop rax
	lea rdi, [rip + original_part_vehicle]
.L168450:
	cmp rcx, rdx
	je .L168462
	cmp dword ptr [rdi + 4*rdx + 16], esi
	je .L168460
	inc rdx
	jmp .L168450
.L168460:
	mov eax, edx
.L168462:
	ret
	.size find_remembered_part_slot, . - find_remembered_part_slot
.endif

// Converts a list id to a hash from a small table or the game's list.
.ifndef FROM_C_get_part_hash_by_id
	.section .text.get_part_hash_by_id,"ax",@progbits
	.globl get_part_hash_by_id
	.type get_part_hash_by_id,@function
get_part_hash_by_id:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	sub ebx, 100
	jl .L168f31
	call get_saved_item_count
	mov ecx, eax
	xor eax, eax
	cmp ebx, ecx
	jae .L168f48
	mov rcx, qword ptr [rip + favorite_vehicle_list]
	mov edx, ebx
	shl rdx, 5
	mov esi, dword ptr [rcx + rdx + 24]
	mov edi, esi
	and esi, 4034920448
	and edi, 4026531840
	cmp esi, 1350565888
	sete sil
	cmp edi, 1073741824
	setne dil
	or dil, sil
	jne .L168f48
	mov eax, dword ptr [rcx + rdx + 16]
	jmp .L168f48
.L168f31:
	lea ecx, [rdi - 3]
	xor eax, eax
	cmp ecx, 5
	ja .L168f48
	mov eax, edi
	lea rcx, [rip + data_27b260]
	mov eax, dword ptr [rcx + 4*rax - 12]
.L168f48:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_part_hash_by_id, . - get_part_hash_by_id
.endif

// Returns the translated name of a rim category.
.ifndef FROM_C_get_rim_category_name
	.section .text.get_rim_category_name,"ax",@progbits
	.globl get_rim_category_name
	.type get_rim_category_name,@function
get_rim_category_name:
	movsxd rax, edi
	lea rcx, [rip + data_271590]
	lea rdi, [rip + aRims]
	movzx eax, word ptr [rcx + 8*rax + 4]
	add rdi, rax
	jmp translate_text
	.size get_rim_category_name, . - get_rim_category_name
.endif

// Builds the row text and color of one customization part.
.ifndef FROM_C_build_mod_part_row
	.section .text.build_mod_part_row,"ax",@progbits
	.globl build_mod_part_row
	.type build_mod_part_row,@function
build_mod_part_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rax, qword ptr [rip + weapon_editor_data]
	mov ecx, edx
	mov r15, rsi
	mov r12d, edx
	mov rbx, rdi
	shl rcx, 5
	lea r14, [rax + rcx + 56]
	movzx eax, byte ptr [r14 + 27]
	mov esi, dword ptr [r14 + 4]
	mov qword ptr [rbp - 48], rax
	test esi, esi
	je .L1b7eee
	mov rdi, r15
	mov rdx, r14
	xor ecx, ecx
	xor r13d, r13d
	call format_part_name
	push -1
	pop rcx
	xor edx, edx
	mov eax, ecx
.L1b7ec4:
	mov sil, byte ptr [r15 + r13]
	test sil, sil
	je .L1b7f1a
	cmp sil, -64
	jl .L1b7ee9
	cmp edx, 24
	je .L1b7f02
	inc edx
	cmp sil, 59
	cmove eax, ecx
	cmp sil, 38
	cmove eax, r13d
.L1b7ee9:
	inc r13
	jmp .L1b7ec4
.L1b7eee:
	lea rdi, [rip + aNone_0]
	call translate_text
	mov rdi, r15
	mov rsi, rax
	jmp .L1b7f15
.L1b7f02:
	test eax, eax
	lea rsi, [rip + data_25fea9]
	cmovns r13d, eax
	movsxd rdi, r13d
	add rdi, r15
.L1b7f15:
	call append_string
.L1b7f1a:
	mov rax, qword ptr [r14 + 16]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbx], 25857
	mov dword ptr [rbx + 4], r12d
	mov qword ptr [rbx + 8], rax
	vmovups xmmword ptr [rbx + 16], xmm0
	and dword ptr [rbx + 32], 0
	mov qword ptr [rbx + 40], r15
	movzx eax, byte ptr [r14 + 26]
	cmp eax, 2
	je .L1b7f68
	cmp eax, 1
	je .L1b7f61
	test eax, eax
	jne .L1b7f6f
	movzx eax, byte ptr [r14 + 29]
	lea rcx, [rip + vehicle_paint_data_2819b0]
	mov eax, dword ptr [rcx + 4*rax]
	jmp .L1b7f9d
.L1b7f61:
	mov eax, 2232273166
	jmp .L1b7f9d
.L1b7f68:
	mov eax, 2599861815
	jmp .L1b7f9d
.L1b7f6f:
	mov rsi, qword ptr [rbp - 48]
	mov rdx, rsi
	lea rax, [rsi - 100]
	lea ecx, [rsi - 114]
	add rdx, -112
	cmp cl, 3
	push 5
	pop rcx
	cmovb rcx, rdx
	cmp sil, 102
	cmovb rcx, rax
	lea rax, [rip + vehicle_paint_data_2819d0]
	mov eax, dword ptr [rax + 4*rcx]
.L1b7f9d:
	mov dword ptr [rbx + 36], eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_mod_part_row, . - build_mod_part_row
.endif

// Builds a readable name for a part or decoration, marking fitted ones.
.ifndef FROM_C_format_part_name
	.section .text.format_part_name,"ax",@progbits
	.globl format_part_name
	.type format_part_name,@function
format_part_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13, rdi
	mov edi, esi
	mov dword ptr [rbp - 48], ecx
	mov r12, rdx
	mov ebx, esi
	call remap_component_hash
	lea rsi, [rbp - 56]
	mov edi, eax
	mov dword ptr [rbp - 52], eax
	call find_component_definition
	xor r15d, r15d
	cmp byte ptr [r12 + 27], 114
	mov r14d, eax
	mov qword ptr [rbp - 64], r12
	jne .L1b8000
	mov edi, ebx
	call identify_wood_finish
	mov r15d, eax
	and r15d, 3
.L1b8000:
	mov byte ptr [r13], 0
	test r14d, r14d
	je .L1b8027
	mov edi, r14d
	call find_or_queue_cached_entry
	test rax, rax
	jne .L1b8027
	mov edi, r14d
	call lookup_name_override
	test eax, eax
	je .L1b811b
.L1b8027:
	mov r12, r13
	test r15d, r15d
	je .L1b8091
	dec r15d
	lea rax, [rip + vehicle_paint_data_2819e8]
	mov r12d, dword ptr [rax + 4*r15]
	mov edi, r12d
	call find_or_queue_cached_entry
	test rax, rax
	jne .L1b806d
	mov edi, r12d
	call lookup_name_override
	test eax, eax
	je .L1b811b
	lea rax, [rip + vehicle_paint_data_2819f4]
	movsxd rdi, dword ptr [rax + 4*r15]
	add rdi, rax
	call translate_text
.L1b806d:
	lea rsi, [r13 + 189]
	mov rdi, r13
	mov rdx, rax
	call copy_utf8_string
	lea rsi, [rip + data_2655e6]
	mov rdi, rax
	call append_string
	mov r12, rax
.L1b8091:
	mov edi, r14d
	call find_or_queue_cached_entry
	test rax, rax
	je .L1b8102
	mov rdi, r12
	mov rsi, rax
	call append_string
	mov qword ptr [rbp - 48], rax
	cmp dword ptr [rbp - 52], ebx
	jne .L1b811b
	mov edi, dword ptr [rbp - 56]
	test edi, edi
	je .L1b817e
.L1b80bd:
	call find_or_queue_cached_entry
	test rax, rax
	je .L1b811b
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rip + data_264f0c]
	mov rbx, rax
	call append_string
	mov rdi, rax
	mov rsi, rbx
	call append_string
	lea rsi, [rip + data_264efd]
	mov rdi, rax
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp append_string
.L1b8102:
	lea r14, [r13 + 192]
	mov rdi, r12
	mov edx, ebx
	mov rsi, r14
	call name_optic_reticle_tint
	test rax, rax
	je .L1b812a
.L1b811b:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1b812a:
	mov ebx, dword ptr [rbp - 48]
	test ebx, ebx
	je .L1b81e7
	mov rax, qword ptr [rbp - 64]
	add r13, 179
	mov rdi, qword ptr [rax + 16]
	call translate_text
	mov rdi, r12
	mov rsi, r13
	mov rdx, rax
	call copy_utf8_string
	lea rsi, [rip + data_265711]
	mov rdi, rax
	call append_string
	mov rdi, rax
	mov esi, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp append_number
.L1b817e:
	mov rax, qword ptr [rbp - 64]
	cmp byte ptr [rax + 26], 2
	jne .L1b811b
	lea rsi, [rip + aWeapondecoMate_1]
	xor edi, edi
	xor r13d, r13d
	call hash_string_append
	mov r15d, eax
	lea r14, [rip + vehicle_paint_data_281a00]
	lea r12, [rip + aFinishCoatrezM]
.L1b81aa:
	cmp r13, 24
	je .L1b811b
	movsxd rsi, dword ptr [r13 + r14]
	mov edi, r15d
	add rsi, r14
	call hash_string_append
	mov edi, eax
	mov rsi, r12
	call hash_string_append
	mov edi, eax
	call finish_joaat_hash
	add r13, 4
	cmp eax, ebx
	jne .L1b81aa
	mov edi, 287584748
	jmp .L1b80bd
.L1b81e7:
	lea rdi, [rip + aFitted]
	call translate_text
	mov rdi, r12
	mov rsi, r14
	mov rdx, rax
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp copy_utf8_string
	.size format_part_name, . - format_part_name
.endif

// Unsure: returns the text name of a pattern id.
.ifndef FROM_C_get_pattern_name
	.section .text.get_pattern_name,"ax",@progbits
	.globl get_pattern_name
	.type get_pattern_name,@function
get_pattern_name:
	lea rcx, [rip + vehicle_paint_data_282600]
	lea rdx, [rip + vehicle_paint_data_271970]
	xor eax, eax
	xor esi, esi
.L1b9ad2:
	cmp rsi, 573
	je .L1b9b05
	cmp dword ptr [rdx], edi
	je .L1b9aec
	inc rsi
	add rcx, 2
	add rdx, 4
	jmp .L1b9ad2
.L1b9aec:
	cmp rsi, 292
	jae .L1b9af8
	xor eax, eax
	ret
.L1b9af8:
	movzx ecx, word ptr [rcx]
	lea rax, [rip + aAbstract80sgeo]
	add rax, rcx
.L1b9b05:
	ret
	.size get_pattern_name, . - get_pattern_name
.endif

// Puts the menu's logo texture on the wheels or restores the original.
.ifndef FROM_C_apply_wheel_logo_texture
	.section .text.apply_wheel_logo_texture,"ax",@progbits
	.globl apply_wheel_logo_texture
	.type apply_wheel_logo_texture,@function
apply_wheel_logo_texture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, rdi
	mov rdi, rsi
	mov r13d, ecx
	mov r15, rdx
	mov r12, rsi
	call get_texture_registry_entry
	mov r14, rax
	test r13d, r13d
	je .L1ba599
	cmp dword ptr [rbx + 16], 0
	jne .L1ba6a2
	mov eax, GAME_CODE_2CCF2F0
	mov rdi, r12
	call rax
	mov byte ptr [rbx + 24], 0
	cmp eax, -1
	je .L1ba62c
	mov sil, 1
	jmp .L1ba660
.L1ba599:
	mov rax, qword ptr [rbx]
	test rax, rax
	je .L1ba5e1
	lea rdx, [rip + aGoneUnloadedNo]
	test r14, r14
	je .L1ba5c0
	mov rcx, qword ptr [r14]
	cmp rcx, qword ptr [rbx + 8]
	jne .L1ba5c0
	lea rdx, [rip + data_259a9e]
	mov qword ptr [r14], rax
.L1ba5c0:
	lea rdi, [rip + aRwheelLogoSlot]
	mov rsi, r14
	xor eax, eax
	call write_log_line
	and qword ptr [rbx], 0
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 10
	mov dword ptr [rbx + 20], eax
.L1ba5e1:
	mov edi, dword ptr [rbx + 16]
	test edi, edi
	je .L1ba78c
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [rbx + 20]
	js .L1ba78c
	cmp byte ptr [rbx + 24], 0
	je .L1ba76a
	dec edi
	mov eax, GAME_CODE_4536B60
	call rax
	cmp byte ptr [rbx + 24], 0
	mov edi, dword ptr [rbx + 16]
	lea rax, [rip + aDroppedGameS]
	lea rdx, [rip + vehicle_paint_data_25a495]
	cmove rdx, rax
	jmp .L1ba771
.L1ba62c:
	vmovaps xmm0, xmmword ptr [rip + block_2420a0]
	lea rdi, [rbp - 88]
	mov eax, GAME_CODE_71712A0
	and qword ptr [rdi], 0
	vmovups xmmword ptr [rdi + 8], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rdi + 24], xmm0
	mov qword ptr [rdi + 40], r12
	call rax
	cmp eax, -1
	sete sil
	setne byte ptr [rbx + 24]
.L1ba660:
	mov edx, eax
	inc eax
	lea rdi, [rip + vehicle_paint_data_24ef4b]
	lea rcx, [rip + data_24caa3]
	mov dword ptr [rbx + 16], eax
	lea rax, [rip + aRefused_0]
	cmove rdi, rax
	test sil, sil
	mov rsi, r12
	cmovne rcx, rdi
	lea rdi, [rip + aRwheelKeyXRegi]
	xor eax, eax
	call write_log_line
	cmp dword ptr [rbx + 16], 0
	je .L1ba78c
.L1ba6a2:
	test r14, r14
	je .L1ba6f2
	test r15, r15
	je .L1ba6f2
	mov rdx, qword ptr [r14]
	cmp rdx, r15
	je .L1ba78c
	cmp qword ptr [rbx], 0
	je .L1ba71a
	cmp rdx, qword ptr [rbx + 8]
	jne .L1ba71a
	mov qword ptr [rbx + 8], r15
	mov qword ptr [r14], r15
	mov rsi, rdx
	lea rdi, [rip + aRwheelLogoXX]
	mov rdx, r15
	cmp dword ptr [rip + is_radio_station_list_needed], 0
	setne byte ptr [rip + is_texture_update_pending]
	xor eax, eax
	call write_log_line
	jmp .L1ba78c
.L1ba6f2:
	mov al, byte ptr [rbx + 25]
	test al, 1
	jne .L1ba713
	lea rdi, [rip + aRwheelKeyXWait]
	mov rsi, r12
	mov rdx, r15
	mov rcx, r14
	xor eax, eax
	call write_log_line
	mov al, byte ptr [rbx + 25]
.L1ba713:
	or al, 1
.L1ba715:
	mov byte ptr [rbx + 25], al
	jmp .L1ba78c
.L1ba71a:
	lea rax, [rdx - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L1ba74b
	movzx eax, word ptr [rdx + 56]
	add eax, 4294963199
	cmp ax, 61440
	jb .L1ba74b
	movzx eax, word ptr [rdx + 58]
	add eax, 4294963199
	cmp ax, 61439
	ja .L1ba79b
.L1ba74b:
	mov al, byte ptr [rbx + 25]
	test al, 2
	jne .L1ba766
	lea rdi, [rip + aRwheelSlotXHol]
	mov rsi, r14
	xor eax, eax
	call write_log_line
	mov al, byte ptr [rbx + 25]
.L1ba766:
	or al, 2
	jmp .L1ba715
.L1ba76a:
	lea rdx, [rip + aDroppedGameS]
.L1ba771:
	mov esi, edi
	lea rdi, [rip + aRwheelRegistra]
	xor eax, eax
	dec rsi
	call write_log_line
	and dword ptr [rbx + 16], 0
	mov byte ptr [rbx + 25], 0
.L1ba78c:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1ba79b:
	mov qword ptr [rbx], rdx
	mov qword ptr [rbx + 8], r15
	mov qword ptr [r14], r15
	lea rdi, [rip + aRwheelLogoSlot_0]
	mov rsi, r14
	mov r9, r15
	cmp dword ptr [rip + is_radio_station_list_needed], 0
	setne byte ptr [rip + is_texture_update_pending]
	xor eax, eax
	movzx ecx, word ptr [rdx + 56]
	movzx r8d, word ptr [rdx + 58]
	call write_log_line
	jmp .L1ba78c
	.size apply_wheel_logo_texture, . - apply_wheel_logo_texture
.endif

// Returns the registry entry of a texture if it is valid.
.ifndef FROM_C_get_texture_registry_entry
	.section .text.get_texture_registry_entry,"ax",@progbits
	.globl get_texture_registry_entry
	.type get_texture_registry_entry,@function
get_texture_registry_entry:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, GAME_CODE_CD8E00
	call rax
	mov edi, GAME_EB6F230
	mov r14, rax
	call read_game_global_pointer
	mov rbx, rax
	lea rax, [r14 - 65536]
	shr rax, 16
	cmp rax, 2147483647
	setb al
	test rbx, rbx
	setne cl
	and cl, al
	cmp cl, 1
	jne .L1ba829
	movzx eax, word ptr [r14 + 6]
	shl eax, 4
	mov cl, byte ptr [rbx + rax + 12]
	mov dl, byte ptr [rbx + rax + 14]
	cmp cl, dl
	jae .L1ba82d
	test cl, cl
	jne .L1ba831
.L1ba829:
	xor eax, eax
	jmp .L1ba859
.L1ba82d:
	test dl, dl
	je .L1ba829
.L1ba831:
	add rbx, rax
	movabs r14, 140737488289792
	mov rdi, rbx
	call read_pointer_checked
	mov rcx, rax
	xor eax, eax
	add rcx, -65536
	cmp rcx, r14
	cmovb rax, rbx
.L1ba859:
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_texture_registry_entry, . - get_texture_registry_entry
.endif

// Returns the texture behind a pointer chain only if it is 128 by 128.
.ifndef FROM_C_get_128_pixel_texture
	.section .text.get_128_pixel_texture,"ax",@progbits
	.globl get_128_pixel_texture
	.type get_128_pixel_texture,@function
get_128_pixel_texture:
	test rdi, rdi
	je .L1ba8b9
	push rbp
	mov rbp, rsp
	add rdi, 16
	call read_pointer_checked
	test rax, rax
	je .L1ba8b5
	cmp qword ptr [rax], GAME_A7E5C50
	jne .L1ba8b5
	add rax, 96
	mov rdi, rax
	call read_pointer_checked
	test rax, rax
	je .L1ba8b5
	mov rdi, rax
	call read_pointer_checked
	test rax, rax
	je .L1ba8b5
	cmp word ptr [rax + 56], 128
	mov rcx, rax
	jne .L1ba8b5
	xor eax, eax
	cmp word ptr [rcx + 58], 128
	cmove rax, rcx
	jmp .L1ba8b7
.L1ba8b5:
	xor eax, eax
.L1ba8b7:
	pop rbp
	ret
.L1ba8b9:
	xor eax, eax
	ret
	.size get_128_pixel_texture, . - get_128_pixel_texture
.endif

// Unsure: writes values into three 76 byte records.
.ifndef FROM_C_set_three_record_fields
	.section .text.set_three_record_fields,"ax",@progbits
	.globl set_three_record_fields
	.type set_three_record_fields,@function
set_three_record_fields:
	xor eax, eax
.L1be4ce:
	cmp rax, 228
	je .L1be4f1
	mov dword ptr [rdi + rax + 4], esi
	test rax, rax
	jne .L1be4e3
	mov dword ptr [rdi + rax + 16], esi
.L1be4e3:
	test ecx, ecx
	je .L1be4eb
	mov dword ptr [rdi + rax + 32], edx
.L1be4eb:
	add rax, 76
	jmp .L1be4ce
.L1be4f1:
	ret
	.size set_three_record_fields, . - set_three_record_fields
.endif

// Builds the internal name of a suspension, wheel or light tint part.
.ifndef FROM_C_build_mod_part_key
	.section .text.build_mod_part_key,"ax",@progbits
	.globl build_mod_part_key
	.type build_mod_part_key,@function
build_mod_part_key:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14d, edx
	mov r15d, esi
	mov rbx, rdi
	cmp esi, 18
	jl .L1be87c
	lea eax, [r14 - 15]
	cmp eax, -14
	jb .L1be8b4
	cmp r15d, 18
	lea rax, [rip + aLightTintFront]
	lea rsi, [rip + aLightTintRear]
	mov rdi, rbx
	cmove rsi, rax
	call append_string
	dec r14d
	lea rdi, [rip + aNone_1]
	mov r15, rax
	mov esi, r14d
	call skip_to_nth_string_1beacc
	mov rdi, r15
	mov rsi, rax
	call append_string
	jmp .L1be98a
.L1be87c:
	push 3
	pop rcx
	mov eax, r15d
	mov r12d, r14d
	cdq
	idiv ecx
	neg r12d
	cmovs r12d, r14d
	test r14d, r14d
	je .L1be8b4
	lea rcx, [rip + vehicle_paint_data_2c0f48]
	lea rsi, [rip + vehicle_paint_data_2c0f4e]
	mov r13d, eax
	cdqe
	cmovs rsi, rcx
	movzx eax, byte ptr [rsi + rax]
	cmp r12d, eax
	jbe .L1be8bb
.L1be8b4:
	xor ebx, ebx
	jmp .L1be98a
.L1be8bb:
	lea rsi, [rip + aCmnStatmod]
	mov rdi, rbx
	mov dword ptr [rbp - 44], edx
	call append_string
	lea rdi, [rip + aSuspension]
	mov esi, r13d
	mov qword ptr [rbp - 56], rax
	call skip_to_nth_string_1beacc
	mov rdi, qword ptr [rbp - 56]
	mov rsi, rax
	call append_string
	mov esi, dword ptr [rbp - 44]
	lea rcx, [rip + vehicle_paint_data_25d4a5]
	lea rdx, [rip + data_25d5ad]
	mov rdi, rax
	cmp esi, 2
	mov r13d, esi
	cmove rdx, rcx
	cmp esi, 1
	lea rsi, [rip + vehicle_paint_data_25d483]
	cmovne rsi, rdx
	call append_string
	lea ecx, [r15 + 2]
	test r14d, r14d
	lea rdx, [rip + vehicle_paint_data_24fee4]
	lea rdi, [rip + vehicle_paint_data_256558]
	lea r8, [rip + aDecrease]
	lea rsi, [rip + aIncrease]
	cmovs rdi, rdx
	cmovs rsi, r8
	cmp ecx, 5
	cmovb rsi, rdi
	mov rdi, rax
	call append_string
	mov rcx, rax
	cmp r14d, 4
	jl .L1be96b
	cmp r15d, 15
	jl .L1be96b
	test r13d, r13d
	jne .L1be971
.L1be96b:
	mov byte ptr [rcx], 95
	inc rcx
.L1be971:
	movzx eax, r12b
	mov dl, 10
	div dl
	movzx edx, ah
	or dl, 48
	add al, 48
	mov byte ptr [rcx], al
	mov byte ptr [rcx + 1], dl
	mov byte ptr [rcx + 2], 0
.L1be98a:
	mov rax, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_mod_part_key, . - build_mod_part_key
.endif

// Returns the game value for a customization category and choice.
.ifndef FROM_C_get_mod_choice_value
	.section .text.get_mod_choice_value,"ax",@progbits
	.globl get_mod_choice_value
	.type get_mod_choice_value,@function
get_mod_choice_value:
	test esi, esi
	lea eax, [rcx - 3]
	sets r9b
	cmp eax, -2
	setb r10b
	xor eax, eax
	or r10b, r9b
	jne .L1bea6a
	test esi, esi
	je .L1bea64
	cmp edi, 23
	setne r9b
	cmp esi, 16
	setae r10b
	or r10b, r9b
	jne .L1bea03
	test edx, edx
	je .L1bea3c
	lea rdi, [rip + vehicle_paint_data_2c0fb0]
	xor eax, eax
.L1be9df:
	cmp rax, 5
	je .L1bea3c
	xor r9d, r9d
.L1be9e8:
	cmp r9, 15
	je .L1be9fa
	cmp dword ptr [rdi + 4*r9], edx
	lea r9, [r9 + 1]
	jne .L1be9e8
	jmp .L1bea48
.L1be9fa:
	inc rax
	add rdi, 60
	jmp .L1be9df
.L1bea03:
	cmp edi, 24
	setne dl
	cmp esi, 24
	setae r9b
	or r9b, dl
	jne .L1bea1e
	cmp esi, 1
	jne .L1bea6b
.L1bea1a:
	xor edx, edx
	jmp .L1bea64
.L1bea1e:
	cmp edi, 25
	sete dl
	cmp esi, 7
	setb r9b
	push -4
	pop rcx
	test dl, r9b
	je .L1bea7f
	lea rax, [rip + vehicle_paint_data_2c1190]
	jmp .L1bea5b
.L1bea3c:
	xor eax, eax
	cmp ecx, 2
	sete al
	lea rax, [rax + 2*rax]
.L1bea48:
	cdqe
	imul rcx, rax, 60
	lea rax, [rip + vehicle_paint_data_2c0fb0]
	add rax, rcx
	push -4
.L1bea5a:
	pop rcx
.L1bea5b:
	mov edx, esi
	lea rax, [rax + 4*rdx]
	mov edx, dword ptr [rcx + rax]
.L1bea64:
	mov dword ptr [r8], edx
	push 1
	pop rax
.L1bea6a:
	ret
.L1bea6b:
	mov eax, ecx
	imul rcx, rax, 88
	lea rax, [rip + vehicle_paint_data_2c10e0]
	add rax, rcx
	push -96
	jmp .L1bea5a
.L1bea7f:
	cmp edi, 26
	sete dl
	cmp esi, 4
	setb r9b
	test dl, r9b
	je .L1bea9a
	lea rax, [rip + vehicle_paint_data_2c11a8]
	jmp .L1bea5b
.L1bea9a:
	cmp edi, 23
	setae cl
	cmp esi, 13
	setae dl
	or dl, cl
	jne .L1bea6a
	cmp esi, 1
	je .L1bea1a
	mov eax, edi
	imul rcx, rax, 44
	lea rax, [rip + vehicle_paint_data_2c11c0]
	add rax, rcx
	mov rcx, -888
	jmp .L1bea5b
	.size get_mod_choice_value, . - get_mod_choice_value
.endif

// Swaps five vehicle recipes to the wanted or default ones.
.ifndef FROM_C_apply_vehicle_part_set
	.section .text.apply_vehicle_part_set,"ax",@progbits
	.globl apply_vehicle_part_set
	.type apply_vehicle_part_set,@function
apply_vehicle_part_set:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	xor r12d, r12d
	xor ebx, ebx
	mov qword ptr [rbp - 48], rsi
.L1beafb:
	cmp rbx, 20
	je .L1bebef
	lea rax, [rip + data_2c1250]
	mov rdi, r14
	mov r15d, dword ptr [rbx + rax]
	mov esi, r15d
	call get_vehicle_recipe_value
	mov rdi, r14
	mov r13d, eax
	call get_entity_from_handle
	mov rdi, rax
	mov esi, r15d
	call is_protagonist_model_vehicle
	xor r15d, r15d
	test eax, eax
	jne .L1beb99
	mov rax, qword ptr [rbp - 48]
	mov rcx, rax
	test rax, rax
	jne .L1beb95
	lea rcx, [rip + vehicle_paint_data_2c1270]
	cmp rbx, 16
	jne .L1beb95
	mov rdi, r14
	call get_entity_from_handle
	mov rdi, rax
	call get_vehicle_kind
	add eax, -3
	cmp eax, -2
	jb .L1bebe6
	mov edi, 321178074
	call find_mod_group_info
	mov edi, r13d
	mov r15, rax
	call find_vehicle_model_info
	mov rdi, r15
	mov rsi, rax
	call find_current_group_choice
	lea rcx, [rip + vehicle_paint_data_2c1270]
	cmp eax, 4
	je .L1bebe6
.L1beb95:
	mov r15d, dword ptr [rcx + rbx]
.L1beb99:
	cmp r13d, r15d
	je .L1bebe6
	test r13d, r13d
	je .L1bebbc
	mov ecx, r13d
	mov edi, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	mov rsi, r14
	push 3
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L1bebbc:
	push 1
	pop rax
	mov r12d, eax
	test r15d, r15d
	je .L1bebe6
	mov ecx, r15d
	mov edi, NATIVE_ADD_MOD_ITEM_TO_VEHICLE
	mov rsi, r14
	push 3
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	push 1
	pop rax
	mov r12d, eax
.L1bebe6:
	add rbx, 4
	jmp .L1beafb
.L1bebef:
	mov eax, r12d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_vehicle_part_set, . - apply_vehicle_part_set
.endif

// Saves or reapplies three vehicle recipes.
.ifndef FROM_C_sync_vehicle_wheel_recipes
	.section .text.sync_vehicle_wheel_recipes,"ax",@progbits
	.globl sync_vehicle_wheel_recipes
	.type sync_vehicle_wheel_recipes,@function
sync_vehicle_wheel_recipes:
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
	call get_entity_from_handle
	test rax, rax
	je .L1becd1
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_A9CB50
	call rax
	test rax, rax
	je .L1becd1
	mov r15, rax
	xor r13d, r13d
.L1bec3e:
	cmp r13, 12
	je .L1becd1
	lea rax, [rip + data_272264]
	mov rdi, r15
	mov esi, dword ptr [r13 + rax]
	call find_vehicle_part_of_slot
	test rax, rax
	je .L1bec66
	mov eax, dword ptr [rax + 28]
	jmp .L1bec68
.L1bec66:
	xor eax, eax
.L1bec68:
	lea rcx, [rip + data_2682e0]
	mov r12d, dword ptr [r13 + rcx + 72]
	test ebx, ebx
	je .L1bec7f
	mov dword ptr [r14 + r13 + 20], eax
	jmp .L1bec89
.L1bec7f:
	cmp eax, r12d
	jne .L1becc8
	mov r12d, dword ptr [r14 + r13 + 20]
.L1bec89:
	cmp eax, r12d
	je .L1becc8
	test eax, eax
	je .L1becaa
	mov ecx, eax
	mov edi, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	mov rsi, r14
	push 3
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L1becaa:
	test r12d, r12d
	je .L1becc8
	mov ecx, r12d
	mov edi, NATIVE_ADD_MOD_ITEM_TO_VEHICLE
	mov rsi, r14
	push 3
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L1becc8:
	add r13, 4
	jmp .L1bec3e
.L1becd1:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sync_vehicle_wheel_recipes, . - sync_vehicle_wheel_recipes
.endif

// Fits a part or plate on the current vehicle, or says why not.
.ifndef FROM_C_fit_vehicle_part_1bece0
	.section .text.fit_vehicle_part_1bece0,"ax",@progbits
	.globl fit_vehicle_part_1bece0
	.type fit_vehicle_part_1bece0,@function
fit_vehicle_part_1bece0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	vxorps xmm0, xmm0, xmm0
	mov r12, rsi
	mov r15, rdi
	vmovups ymmword ptr [rbp - 160], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	push 4
	pop rax
	movabs rdx, -5208284353448719181
	movabs rcx, -4906343659288453583
	mov qword ptr [rbp - 152], rax
	mov qword ptr [rbp - 144], rax
	mov qword ptr [rbp - 120], rdx
	mov qword ptr [rbp - 112], rcx
	vzeroupper
	call get_entity_from_handle
	mov rbx, rax
	test rax, rax
	je .L1bed51
	mov r14, qword ptr [rbx + 32]
	jmp .L1bed54
.L1bed51:
	xor r14d, r14d
.L1bed54:
	vxorps xmm0, xmm0, xmm0
	mov rdi, r14
	vmovups ymmword ptr [rbp - 192], ymm0
	vmovups xmm0, xmmword ptr [r15]
	vmovaps xmmword ptr [rbp - 96], xmm0
	or qword ptr [rbp - 80], -1
	vzeroupper
	call is_valid_pointer
	lea r13, [rip + aGetInAVehicleF]
	test eax, eax
	je .L1bef16
	mov qword ptr [rbp - 48], r14
	lea rsi, [rbp - 96]
	push 3
	pop rdx
	lea r14, [rbp - 192]
	mov edi, NATIVE_GET_PED_IN_VEHICLE_SEAT
	mov rcx, r14
	call call_native_with_result
	mov rdi, r14
	call get_entity_from_handle
	mov rdi, r12
	mov r14, rax
	call get_entity_from_handle
	cmp r14, rax
	jne .L1bef16
	cmp byte ptr [GAME_D05CEC0], 0
	lea r13, [rip + aNotDuringAMiss]
	jne .L1bef16
	and qword ptr [rsp], 0
	push 2
	pop rsi
	mov edi, NATIVE_UNLOCK_IS_UNLOCKED
	mov edx, 905702011
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test al, 1
	jne .L1bef16
	and qword ptr [rsp], 0
	push 2
	pop rsi
	mov edi, NATIVE_UNLOCK_IS_VISIBLE
	mov edx, 3306457909
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test al, 1
	jne .L1bee2f
	lea r13, [rip + aNotUnlockedInT]
	jmp .L1bef16
.L1bee2f:
	mov rdx, qword ptr [r12]
	mov rcx, qword ptr [r12 + 8]
	and qword ptr [rsp], 0
	push 2
	pop rsi
	mov edi, NATIVE_GET_PLAYER_WANTED_LEVEL
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test eax, eax
	jle .L1bee60
	lea r13, [rip + aLoseTheCopsFir]
	jmp .L1bef16
.L1bee60:
	push 4
	pop rdx
	mov edi, NATIVE_IS_VEHICLE_DRIVEABLE
	mov rsi, r15
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L1bee88
	lea r13, [rip + aThisVehicleIsW]
	jmp .L1bef16
.L1bee88:
	mov rdi, r15
	mov esi, 2354512418
	call get_vehicle_recipe_value
	mov r12d, eax
	push 2
	pop rdx
	mov edi, NATIVE_GET_CURRENT_VEHICLE_ITEM
	mov rsi, r15
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	and qword ptr [rsp], 0
	mov edx, eax
	push 1
	pop r13
	mov edi, NATIVE_GET_ITEM_VARIANT
	mov esi, r13d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov rdi, rbx
	mov qword ptr [rbp - 56], rax
	call is_entity_owned_by_online
	test eax, eax
	je .L1bef36
.L1beee0:
	mov r14, qword ptr [rbp - 48]
.L1beee4:
	mov rax, qword ptr [r14 + 96]
	xor ecx, ecx
	lea rdx, [rip + vehicle_paint_data_245100]
.L1beef1:
	cmp rcx, 32
	je .L1bef0a
	xor esi, esi
	cmp rax, qword ptr [rcx + rdx]
	sete sil
	add rcx, 8
	or r13d, esi
	jmp .L1beef1
.L1bef0a:
	test r13d, r13d
	je .L1bef57
	lea r13, [rip + aTheGameRegiste]
.L1bef16:
	mov rdi, r13
	call translate_text
	mov r13, rax
.L1bef21:
	mov rax, r13
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1bef36:
	movzx eax, byte ptr [rbx + 250]
	mov r14, qword ptr [rbp - 48]
	test al, -3
	jne .L1bf0bf
	cmp r12d, 1828576574
	je .L1beee4
	jmp .L1bf0d6
.L1bef57:
	mov edi, dword ptr [rbx + 156]
	mov eax, GAME_CODE_A9CB50
	call rax
	test rax, rax
	je .L1bef7d
	mov rcx, qword ptr [rax + 776]
	test rcx, rcx
	je .L1bef7d
	mov eax, dword ptr [rax + 772]
	jmp .L1bef81
.L1bef7d:
	xor ecx, ecx
	xor eax, eax
.L1bef81:
	mov edx, dword ptr [rbp - 56]
	mov r14d, eax
	xor ebx, ebx
	mov qword ptr [rbp - 64], 0
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 56], rdx
.L1bef99:
	cmp r14d, 1023
	ja .L1bf0b6
	cmp rbx, r14
	jae .L1bf0b6
	mov rax, qword ptr [rcx + 8*rbx]
	test rax, rax
	je .L1bf03e
	mov r15, qword ptr [rax + 16]
	test r15, r15
	je .L1bf03e
	mov r12d, dword ptr [r15 + 16]
	test r12, r12
	je .L1bf03e
	and qword ptr [rsp], 0
	mov edi, NATIVE_ITEMDATABASE_IS_BUNDLE_VALID
	push 2
	pop rsi
	mov rdx, r12
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test al, 1
	je .L1bf03a
	and qword ptr [rsp], 0
	mov edi, NATIVE_ITEMDATABASE_GET_DEFAULT_ITEM_SLOT
	push 3
	pop rsi
	mov rcx, qword ptr [rbp - 56]
	mov rdx, r12
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	cmp eax, 2703302912
	je .L1bf03a
	test eax, eax
	je .L1bf03a
	and qword ptr [rsp], 0
	mov ecx, eax
	mov edi, NATIVE_ITEMDATABASE_GET_ITEM_MAX_COUNT_IN_SLOT
	push 3
	pop rsi
	mov rdx, r12
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test eax, eax
	je .L1bf046
.L1bf03a:
	mov rcx, qword ptr [rbp - 48]
.L1bf03e:
	inc rbx
	jmp .L1bef99
.L1bf046:
	mov rax, qword ptr [rbp - 48]
	mov r12d, dword ptr [r15 + 12]
	lea rdi, [rip + aRegisterPartXO]
	mov rax, qword ptr [rax + 8*rbx]
	mov rdx, r12
	mov esi, dword ptr [rax + 28]
	xor eax, eax
	call write_log_line
	mov eax, 2721688626
	cmp r12, rax
	je .L1bf079
	cmp r12d, 3860399160
	jne .L1bf08b
.L1bf079:
	lea rdi, [rip + aPutItsOwnPlate]
	call translate_text
	mov qword ptr [rbp - 64], rax
	jmp .L1bf09a
.L1bf08b:
	lea rdi, [rip + aItHasPartsOfAn]
	call translate_text
	mov r13, rax
.L1bf09a:
	mov rcx, qword ptr [rbp - 48]
	cmp r12d, 3860399160
	je .L1bf03e
	cmp r12d, 2721688626
	jne .L1bef21
	jmp .L1bf03e
.L1bf0b6:
	mov r13, qword ptr [rbp - 64]
	jmp .L1bef21
.L1bf0bf:
	cmp al, 7
	setne al
	cmp r12d, 1828576574
	sete cl
	or cl, al
	jne .L1beee4
.L1bf0d6:
	cmp r12d, 1235086316
	mov edx, 4294967295
	setne al
	and rdx, qword ptr [rbp - 56]
	setne cl
	and cl, al
	cmp cl, 1
	jne .L1beee4
	and qword ptr [rsp], 0
	push 2
	pop rsi
	mov edi, NATIVE_ITEMDATABASE_IS_BUNDLE_VALID
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test al, 1
	je .L1beee4
	push 3
	pop rdx
	lea rcx, [rbp - 160]
	mov edi, NATIVE_DOES_VEHICLE_HAVE_ANY_TAG
	mov rsi, r15
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L1beee4
	mov rdi, r15
	mov esi, 4022250353
	call get_vehicle_extra_state
	cmp eax, 1
	je .L1beee4
	mov rdi, r15
	mov esi, 1263317045
	call get_vehicle_extra_state
	cmp eax, 2
	je .L1beee0
	mov rdi, r15
	mov esi, 877142105
	call get_vehicle_extra_state
	cmp eax, 2
	je .L1beee0
	mov rdi, r15
	mov esi, 1354281363
	call get_vehicle_extra_state
	mov r14, qword ptr [rbp - 48]
	cmp eax, 2
	je .L1beee4
	push 3
	pop rdx
	mov edi, NATIVE_DECOR_GET_STRING
	mov ecx, 57191524
	mov rsi, r15
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	xor r13d, r13d
	cmp eax, 315940897
	sete r13b
	jmp .L1beee4
	.size fit_vehicle_part_1bece0, . - fit_vehicle_part_1bece0
.endif

// Returns the color of a particular fitted part.
.ifndef FROM_C_get_vehicle_part_color
	.section .text.get_vehicle_part_color,"ax",@progbits
	.globl get_vehicle_part_color
	.type get_vehicle_part_color,@function
get_vehicle_part_color:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	call get_entity_from_handle
	mov rdi, rax
	mov rbx, rax
	call is_entity_vehicle
	test eax, eax
	je .L1bf29c
	mov edi, dword ptr [rbx + 156]
	mov eax, GAME_CODE_A9CB50
	call rax
	test rax, rax
	je .L1bf29c
	mov rdi, rax
	mov esi, 4256499915
	call find_vehicle_part_of_slot
	xor ebx, ebx
	test rax, rax
	je .L1bf29e
	mov rdi, rax
	call get_token_paint_data
	test eax, eax
	je .L1bf29e
	mov edi, eax
	mov r14d, eax
	call find_paint_definition
	test rax, rax
	je .L1bf29e
	lea rsi, [rbp - 20]
	mov edi, r14d
	call get_paint_color_and_finish
	mov ebx, eax
	or ebx, 16777216
	jmp .L1bf29e
.L1bf29c:
	xor ebx, ebx
.L1bf29e:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_vehicle_part_color, . - get_vehicle_part_color
.endif

// Squares each color channel to convert toward linear color.
.ifndef FROM_C_square_color_channels
	.section .text.square_color_channels,"ax",@progbits
	.globl square_color_channels
	.type square_color_channels,@function
square_color_channels:
	push 16
	pop rsi
	mov r8w, 255
	xor r9d, r9d
	xor ecx, ecx
.L1bf2b6:
	cmp esi, -8
	je .L1bf2e2
	shrx eax, edi, esi
	xor edx, edx
	add esi, -8
	movzx eax, al
	imul eax, eax
	add eax, 127
	div r8w
	movzx eax, ax
	shlx eax, eax, r9d
	add r9d, 8
	or ecx, eax
	jmp .L1bf2b6
.L1bf2e2:
	mov eax, ecx
	ret
	.size square_color_channels, . - square_color_channels
.endif
