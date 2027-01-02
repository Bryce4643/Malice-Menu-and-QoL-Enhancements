// The exact code of menu/spooner.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Loads, saves and unloads Spooner XML maps and spawns their entries.
.ifndef FROM_C_update_spooner_xml_maps
	.section .text.update_spooner_xml_maps,"ax",@progbits
	.globl update_spooner_xml_maps
	.type update_spooner_xml_maps,@function
update_spooner_xml_maps:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 312
	call get_loader_file_channel
	mov qword ptr [rbp - 248], rax
	movabs rdx, 4575657221408423936
	mov r13d, dword ptr [rip + spawn_file_load_step]
	mov rcx, qword ptr [rip + spawn_queue_state]
	mov qword ptr [rbp - 256], rdx
	mov ebx, dword ptr [rcx + 12076]
	mov rax, qword ptr [rip + spawn_queue_state]
	mov eax, dword ptr [rax]
	or eax, ebx
	je .L69771
	cmp qword ptr [rip + spawn_file_list_data], 0
	je .L69771
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 272]
	call get_player_position
	test eax, eax
	je .L69771
	mov r8, qword ptr [rip + spawn_queue_state]
	mov eax, dword ptr [r8]
	test eax, eax
	je .L67c31
	mov r9, qword ptr [rip + spawn_file_list_data]
	test ebx, ebx
	je .L67a40
	mov rcx, qword ptr [r8 + 1288]
	test rcx, rcx
	je .L67a40
	mov r14b, 1
	cmp dword ptr [rcx], ebx
	je .L67a53
.L67a40:
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp ecx, dword ptr [r8 + 16]
	js .L69771
	xor r14d, r14d
.L67a53:
	mov qword ptr [rbp - 56], r9
	cmp eax, 2
	je .L67eb6
	cmp eax, 3
	jne .L6862c
	test r14b, r14b
	jne .L688b5
	lea rax, [r9 + 19784]
	lea rbx, [r9 + 19850]
	xor r15d, r15d
	mov dword ptr [rbp - 44], r13d
	mov qword ptr [rbp - 80], rax
	push 40
	pop r12
	xor r13d, r13d
.L67a92:
	mov eax, dword ptr [r9 + 19752]
	cmp r13, rax
	jae .L688be
	test byte ptr [rbx - 3], 32
	je .L67b6e
	mov r14, qword ptr [rip + spawn_queue_state]
	cmp byte ptr [r14 + r13 + 1888], 2
	je .L67b6e
	movsx rax, byte ptr [rbx]
	mov qword ptr [rbp - 72], r15
	lea r15, [r14 + r12]
	mov qword ptr [rbp - 88], rax
	shl rax, 4
	lea rdi, [r14 + rax + 40]
	mov qword ptr [rbp - 96], rdi
	call get_entity_from_handle
	mov rdi, r15
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 104], r15
	call get_entity_from_handle
	mov r15, rax
	mov rax, qword ptr [rip + spawn_queue_state]
	cmp byte ptr [rax + r13 + 1192], 2
	jne .L67b63
	mov rcx, qword ptr [rbp - 88]
	cmp byte ptr [rax + rcx + 1192], 2
	jne .L67b63
	mov rdi, qword ptr [rbp - 64]
	call is_entity_vehicle
	test eax, eax
	je .L67b63
	mov rdi, r15
	call is_entity_vehicle
	test eax, eax
	je .L67b63
	mov rdi, qword ptr [rbp - 96]
	call get_model_hash_by_handle
	imul rcx, qword ptr [rbp - 88], 96
	mov rdx, qword ptr [rbp - 80]
	cmp rax, qword ptr [rdx + rcx]
	jne .L67b63
	lea rdi, [r14 + r12]
	call get_model_hash_by_handle
	cmp rax, qword ptr [rbx - 66]
	jne .L67b63
	mov rdi, r15
	call get_vehicle_seat_count
	test eax, eax
	je .L67b7e
.L67b63:
	mov r15, qword ptr [rbp - 72]
.L67b67:
	inc r15d
.L67b6a:
	mov r9, qword ptr [rbp - 56]
.L67b6e:
	inc r13
	add rbx, 96
	add r12, 16
	jmp .L67a92
.L67b7e:
	mov rdi, qword ptr [rbp - 96]
	lea r15, [rbp - 176]
	mov rsi, r15
	call get_vehicle_trailer
	test eax, eax
	je .L67bbb
	mov rsi, qword ptr [rbp - 104]
	mov rdi, r15
	call is_same_handle
	mov r15, qword ptr [rbp - 72]
	test eax, eax
	je .L67b67
	mov rax, qword ptr [rip + spawn_queue_state]
	mov byte ptr [rax + r13 + 1888], 2
	jmp .L67b6a
.L67bbb:
	mov rax, qword ptr [rip + spawn_queue_state]
	mov r15, qword ptr [rbp - 72]
	cmp byte ptr [rax + r13 + 1888], 0
	jne .L67b67
	mov rdi, qword ptr [rbp - 64]
	call has_vehicle_attached_part
	test eax, eax
	je .L67b67
	mov edi, NATIVE_IS_TRAILER_ATTACHED
	lea rsi, [r14 + r12]
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L67b67
	mov rcx, qword ptr [r14 + r12]
	mov r8, qword ptr [r14 + r12 + 8]
	mov rsi, qword ptr [rbp - 96]
	mov edi, NATIVE_ATTACH_VEHICLE_TO_TRAILER
	push 5
	pop rdx
	xor r9d, r9d
	call call_native_int
	mov rax, qword ptr [rip + spawn_queue_state]
	mov byte ptr [rax + r13 + 1888], 1
	jmp .L67b67
.L67c31:
	lea rax, [r8 + 696]
	xor r15d, r15d
.L67c3b:
	add r15, -1264
	cmp r15, -11376
	je .L69766
	lea rcx, [rax + 1264]
	cmp dword ptr [rax + 1264], ebx
	mov rax, rcx
	jne .L67c3b
	mov r14d, dword ptr [rcx + 36]
	neg r15
	mov dword ptr [rbp - 96], ebx
	mov qword ptr [rbp - 56], r8
	mov dword ptr [rbp - 44], r13d
	mov qword ptr [rbp - 104], rcx
	mov qword ptr [rbp - 64], 0
	mov dword ptr [rbp - 88], 0
.L67c86:
	mov rbx, r14
	lea r13, [r15 + r14 + 1888]
	shl rbx, 4
	add rbx, r15
.L67c98:
	mov rax, qword ptr [rbp - 56]
	test r14d, r14d
	jle .L67e8d
	lea rdi, [rax + rbx + 720]
	dec r14
	call get_entity_from_handle
	dec r13
	add rbx, -16
	test rax, rax
	je .L67c98
	mov r12, rax
	mov rax, qword ptr [rbp - 56]
	and dword ptr [rbp - 208], 0
	lea rsi, [rbp - 208]
	lea rdi, [rax + rbx + 736]
	mov qword ptr [rbp - 72], rdi
	call find_tracked_entity_slot
	mov rcx, qword ptr [rbp - 56]
	movzx edx, byte ptr [rcx + r13]
	cmp edx, 1
	je .L67d50
	cmp edx, 3
	jne .L67d88
	cmp byte ptr [r12 + 48], 4
	jne .L67d84
	test eax, eax
	js .L67d84
	cmp dword ptr [rbp - 208], 1
	jne .L67d84
	mov rdi, qword ptr [rbp - 72]
	mov dword ptr [rbp - 80], eax
	call is_in_spawned_list
	mov edx, dword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 56]
	test eax, eax
	jne .L67d84
	mov rdi, r12
	mov r12d, edx
	call release_entity_scale_slots
	mov edi, r12d
	shl rdi, 4
	add rdi, qword ptr [rip + spawned_entity_handles]
	push 4
	pop rsi
	call delete_tracked_entity
	jmp .L67e35
.L67d50:
	cmp byte ptr [r12 + 48], 3
	jne .L67d84
	test eax, eax
	js .L67d84
	cmp dword ptr [rbp - 208], 2
	jne .L67d84
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rbp - 224]
	mov dword ptr [rbp - 80], eax
	call is_same_handle
	mov rcx, qword ptr [rbp - 56]
	test eax, eax
	je .L67e55
.L67d84:
	mov dl, byte ptr [rcx + r13]
.L67d88:
	cmp dl, 2
	jne .L67dff
	cmp byte ptr [r12 + 48], 2
	jne .L67dff
	mov rax, qword ptr [rcx + rbx + 736]
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 224]
	mov qword ptr [rbp - 176], rax
	mov rax, qword ptr [rcx + rbx + 744]
	mov qword ptr [rbp - 168], rax
	call delete_entity_by_handle_15446a
	test eax, eax
	je .L67dff
	xor r12d, r12d
	lea r13, [rip + spawned_ped_handles]
.L67dd4:
	cmp r12, 128
	je .L67e07
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [r13 + r12]
	call is_same_handle
	test eax, eax
	je .L67df9
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [r12 + r13], xmm0
.L67df9:
	add r12, 16
	jmp .L67dd4
.L67dff:
	inc dword ptr [rbp - 88]
	jmp .L67c86
.L67e07:
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rip + current_vehicle_handle]
	call is_same_handle
	test eax, eax
	je .L67e35
	and dword ptr [rip + int_2e34b0], 0
	and dword ptr [rip + int_2e34b4], 0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + current_vehicle_handle], xmm0
.L67e35:
	mov rax, qword ptr [rbp - 56]
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rax + rbx + 736], xmm0
	mov rax, qword ptr [rbp - 64]
	inc eax
	mov qword ptr [rbp - 64], rax
	jmp .L67c86
.L67e55:
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov edx, dword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 56]
	cmp r12, rax
	je .L67d84
	mov eax, dword ptr [rip + spawned_ped_first_mask]
	bt eax, edx
	jb .L67d84
	push 1
	pop rax
	shlx edi, eax, edx
	call remove_spawned_peds_by_mask
	jmp .L67e35
.L67e8d:
	mov ebx, dword ptr [rbp - 88]
	test ebx, ebx
	je .L696f9
	mov r13d, dword ptr [rbp - 44]
	mov r15, qword ptr [rbp - 64]
	lea rdi, [rip + aStillInUse]
	lea r14, [rip + aLeaveTheVehicl_0]
	mov r12d, ebx
	jmp .L6971c
.L67eb6:
	lea rax, [r9 + 26696]
	lea r14, [r9 + 19784]
	mov dword ptr [rbp - 44], r13d
	mov qword ptr [rbp - 240], rax
	mov eax, dword ptr [r8 + 1264]
	push 3
	pop rcx
	mov dword ptr [rbp - 112], ecx
	mov qword ptr [rbp - 96], r14
.L67ee0:
	cmp eax, dword ptr [r9 + 19752]
	jge .L68863
	cmp dword ptr [r8 + 1268], 0
	jne .L67f25
	cmp qword ptr [r8 + 1288], 0
	je .L67f25
	mov eax, dword ptr [r8 + 12076]
	mov r8, qword ptr [rip + spawn_queue_state]
	mov rcx, qword ptr [r8 + 1288]
	cmp eax, dword ptr [rcx]
	je .L68863
	mov eax, dword ptr [r8 + 1264]
.L67f25:
	cdqe
	imul rbx, rax, 96
	mov rcx, rax
	shl rcx, 4
	cmp byte ptr [r8 + rax + 1192], 2
	lea r15, [r8 + rcx + 40]
	movzx r12d, word ptr [r14 + rbx + 58]
	jne .L67f5c
	mov rdi, r15
	call get_entity_from_handle
	mov r8, qword ptr [rip + spawn_queue_state]
	mov rcx, rax
	jmp .L67f5e
.L67f5c:
	xor ecx, ecx
.L67f5e:
	add rbx, r14
	movzx r13d, byte ptr [rbx + 67]
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [r8 + 1280]
	and dword ptr [rbp - 128], 0
	mov dword ptr [rbp - 72], eax
	push -1
	pop rdi
	mov qword ptr [rbp - 88], rcx
	test rcx, rcx
	je .L67f9a
	mov rdi, r15
	lea rsi, [rbp - 128]
	mov r14, r8
	call find_tracked_entity_slot
	mov r8, r14
	mov edi, eax
.L67f9a:
	mov r14d, r13d
	movzx ecx, word ptr [rbx + 60]
	mov qword ptr [rbp - 64], r15
	and r14d, 1
	add r14d, r14d
	mov r15d, r14d
	not r15d
	add r15d, ecx
	mov eax, r15d
	cdq
	push 2
	pop rsi
	idiv esi
	cmp byte ptr [rbx + 62], 1
	mov r9, qword ptr [rbp - 56]
	jne .L68566
	movsxd rdx, dword ptr [r8 + 1264]
	mov edx, dword ptr [r9 + 4*rdx + 34888]
	test cx, cx
	jne .L67ff6
	cmp byte ptr [rbx + 68], 0
	sete sil
	test edx, edx
	sete cl
	test sil, cl
	jne .L68566
.L67ff6:
	test edi, edi
	js .L68566
	cmp dword ptr [rbp - 128], 2
	jne .L68566
	mov dword ptr [rbp - 104], edi
	mov rdi, qword ptr [rbp - 88]
	mov dword ptr [rbp - 232], eax
	mov qword ptr [rbp - 80], rdx
	call is_ped_safe_to_use
	mov r8, qword ptr [rip + spawn_queue_state]
	mov ecx, dword ptr [r8 + 1268]
	test eax, eax
	je .L6804f
	mov rax, qword ptr [rbp - 240]
	lea r12, [rax + 4*r12]
	test ecx, ecx
	je .L6806d
	mov r9, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 80]
	mov esi, dword ptr [rbp - 104]
	jmp .L68177
.L6804f:
	mov r9, qword ptr [rbp - 56]
	test ecx, ecx
	jne .L68566
	cmp dword ptr [rbp - 72], 300
	jb .L6aa2e
	jmp .L68566
.L6806d:
	cmp byte ptr [rbx + 68], 0
	lea rdi, [rbp - 176]
	je .L680c3
	lea rsi, [rbp - 208]
	call get_player_position
	test eax, eax
	je .L680af
	push 2
	pop rdi
	mov esi, dword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 64]
	push 1
	pop rcx
	call get_spawned_entity_state
	movzx edx, byte ptr [rbx + 68]
	mov rdi, rax
	lea rsi, [rbp - 176]
	call set_guard_combat_mode
.L680af:
	mov r8, qword ptr [rip + spawn_queue_state]
	cmp dword ptr [r8 + 1268], 0
	sete al
	jmp .L680c5
.L680c3:
	mov al, 1
.L680c5:
	mov r9, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 80]
	mov esi, dword ptr [rbp - 104]
	test al, al
	je .L68177
	cmp r15d, 2
	jl .L68177
	cmp dword ptr [rip + data_2d152c], 0
	jne .L68141
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .L68141
	cmp dword ptr [rip + model_change_stage], 0
	jne .L68141
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .L68141
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .L68141
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	jne .L68141
	cmp dword ptr [rip + soft_swap_wait_stage], 0
	jne .L68141
	mov eax, dword ptr [rip + outfit_request_countdown]
	or eax, dword ptr [rip + outfit_apply_stage]
	jne .L68141
	mov eax, dword ptr [rip + outfit_file_request]
	or eax, dword ptr [rip + menu_command_code]
	je .L683fc
.L68141:
	cmp dword ptr [rbp - 72], 600
	lea rdi, [rip + aSxEntryDOutfit]
	jb .L6aa2e
.L68155:
	mov esi, dword ptr [r8 + 1264]
	xor eax, eax
	inc esi
	call write_log_line
	mov esi, dword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 80]
	mov r9, qword ptr [rbp - 56]
	mov r8, qword ptr [rip + spawn_queue_state]
.L68177:
	mov eax, dword ptr [r8 + 1268]
	cmp eax, 1
	jne .L68199
	cmp dword ptr [rip + outfit_request_countdown], 0
	je .L68199
	cmp dword ptr [rbp - 72], 900
	jb .L6aa2e
.L68199:
	cmp eax, 1
	jg .L681c0
	mov dword ptr [r8 + 1268], 2
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rbp - 72], 0
	mov dword ptr [r8 + 1280], eax
	push 2
	pop rax
.L681c0:
	test r13b, 1
	jne .L68363
	test ecx, ecx
	je .L68363
	cmp dword ptr [rip + integrity_block_frame], 0
	mov rdx, qword ptr [rbp - 64]
	jne .L68863
	cmp qword ptr [r8 + 1288], 0
	je .L6820a
	mov eax, dword ptr [r8 + 12076]
	mov r8, qword ptr [rip + spawn_queue_state]
	mov rcx, qword ptr [r8 + 1288]
	cmp eax, dword ptr [rcx]
	je .L68863
.L6820a:
	push 2
	pop rdi
	xor ecx, ecx
	call get_spawned_entity_state
	mov ecx, dword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 80]
	test rax, rax
	je .L6853d
	cmp dword ptr [rax + 76], edx
	jne .L6853d
	cmp byte ptr [rax + 62], 0
	jne .L6853d
	cmp byte ptr [rax + 58], 0
	jne .L6853d
	cmp byte ptr [rbx + 66], -1
	jne .L6853d
	test byte ptr [rbx + 63], 1
	jne .L6853d
	mov eax, dword ptr [rip + scaled_bodyguard_mask]
	bt eax, ecx
	jb .L6853d
	mov rax, qword ptr [rbp - 88]
	cmp byte ptr [rax + 48], 3
	jne .L6853d
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov rdx, qword ptr [rbp - 80]
	cmp qword ptr [rbp - 88], rax
	je .L6853d
	mov rax, qword ptr [rbp - 88]
	mov r14, qword ptr [rax + 32]
	mov rdi, r14
	call is_valid_pointer
	mov rdx, qword ptr [rbp - 80]
	test eax, eax
	je .L6853d
	cmp dword ptr [r14 + 612], 4138141302
	jne .L6853d
	mov rdi, qword ptr [rbp - 64]
	call get_model_hash_by_handle
	mov rdx, qword ptr [rbp - 80]
	cmp rax, qword ptr [rbx]
	jne .L6853d
	mov rdi, qword ptr [rbp - 88]
	call is_ped_mission_population
	mov rdx, qword ptr [rbp - 80]
	test eax, eax
	jne .L6853d
	mov rax, qword ptr [rip + spawn_queue_state]
	cmp dword ptr [rax + 1268], 4
	jne .L6848a
	mov ecx, dword ptr [rbp - 72]
	cmp ecx, 4
	setb al
	test cl, 3
	setne cl
	or cl, al
	jne .L6851f
	mov rsi, qword ptr [rbp - 64]
	mov edi, NATIVE_IS_PED_USING_ANY_SCENARIO
	push 3
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L6851f
	mov rsi, qword ptr [rbp - 64]
	mov edi, NATIVE_GET_SCENARIO_TYPE_OF_POINT_PED_IS_USING
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	cmp dword ptr [rbp - 80], eax
	jne .L6851f
	mov rax, qword ptr [rip + spawn_queue_state]
	push 1
	pop rcx
	mov rdx, qword ptr [rbp - 80]
	jmp .L6854c
.L68363:
	test r13b, 1
	je .L68566
	mov ecx, dword ptr [rip + animation_request_state]
	mov edx, ecx
	and edx, -3
	cmp edx, 1
	je .L68399
	cmp eax, 3
	jne .L683a6
	cmp ecx, 2
	jne .L683a6
	cmp dword ptr [rip + int_2e2d7c], 1
	jg .L683a6
	cmp dword ptr [rip + int_2e2d78], 10
	jg .L683a6
.L68399:
	cmp dword ptr [rbp - 72], 600
	jb .L6aa2e
.L683a6:
	cmp eax, 2
	jne .L68566
	mov esi, dword ptr [r12]
	mov edi, NATIVE_DOES_ANIM_DICT_EXIST
	call call_native_one_argument
	test eax, eax
	jne .L6a9be
	mov rax, qword ptr [rip + spawn_queue_state]
	mov r9, qword ptr [rbp - 56]
	cmp dword ptr [rax + 1268], 2
	jne .L68566
	mov esi, dword ptr [rax + 1264]
	mov edx, dword ptr [r12]
	lea rdi, [rip + aSxEntryDAnimat]
	xor eax, eax
	inc esi
	call write_log_line
	jmp .L68562
.L683fc:
	mov rax, qword ptr [rbx]
	mov rdi, qword ptr [rip + captured_outfit_buffer]
	mov qword ptr [rdi], rax
	mov eax, r14d
	lea rsi, [r12 + 4*rax + 4]
	mov eax, dword ptr [rsi - 4]
	mov dword ptr [rdi + 12], eax
	mov eax, dword ptr [rbp - 232]
	mov word ptr [rdi + 10], ax
	and word ptr [rdi + 8], 0
	mov edx, eax
	add rdi, 16
	shl rdx, 3
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x01,0x7c,0xf9,0xff
.else
	.byte 0x67,0xe8,0xca,0x7a,0xf9,0xff
.endif
	cmp dword ptr [rbp - 72], 299
	ja .L68453
	push 31
	pop rdi
	mov rsi, qword ptr [rbp - 64]
	call submit_appearance_request
	test eax, eax
	je .L6aa2e
.L68453:
	mov rsi, qword ptr [rbx]
	mov rdi, qword ptr [rbp - 64]
	call is_model_of_protagonist
	test eax, eax
	je .L68477
	mov rdi, qword ptr [rbp - 64]
	push 31
	pop rsi
	call apply_outfit_to_ped
	test eax, eax
	jne .L6b1ac
.L68477:
	mov r8, qword ptr [rip + spawn_queue_state]
	lea rdi, [rip + aSxEntryDOutfit_0]
	jmp .L68155
.L6848a:
	cmp dword ptr [rbp - 72], 2
	jb .L68525
	call has_free_task_slots
	test eax, eax
	je .L68525
	mov edi, GAME_E090BF0
	call read_game_global_pointer
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	push -1
	pop rcx
	cmp dword ptr [rbp - 80], 1820677559
	je .L68531
	test eax, eax
	je .L68531
	mov r15d, dword ptr [r14 + 12]
	mov r14, qword ptr [r14 + 16]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	sete al
	cmp r15d, 8193
	setae cl
	or cl, al
	push -1
	pop rcx
	jne .L68531
	mov r12d, r15d
	push 1
	pop r13
.L684f3:
	cmp r13, r12
	jae .L6859b
	mov r15, qword ptr [r14 + 8*r13]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L6851a
	mov rax, qword ptr [rbp - 80]
	cmp dword ptr [r15 + 8], eax
	je .L685a0
.L6851a:
	inc r13
	jmp .L684f3
.L6851f:
	cmp dword ptr [rbp - 72], 60
	jmp .L68529
.L68525:
	cmp dword ptr [rbp - 72], 90
.L68529:
	mov ecx, 0
	adc ecx, -1
.L68531:
	mov rdx, qword ptr [rbp - 80]
	test ecx, ecx
	je .L6aa2e
.L6853d:
	mov rax, qword ptr [rip + spawn_queue_state]
	xor ecx, ecx
	inc dword ptr [rax + 1276]
.L6854c:
	mov esi, dword ptr [rax + 1264]
	lea rdi, [rip + aSxEntryDScenar]
	xor eax, eax
	inc esi
	call write_log_line
.L68562:
	mov r9, qword ptr [rbp - 56]
.L68566:
	mov r8, qword ptr [rip + spawn_queue_state]
	mov eax, dword ptr [r8 + 1264]
	inc eax
	mov dword ptr [r8 + 1264], eax
	and dword ptr [r8 + 1268], 0
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov r14, qword ptr [rbp - 96]
	mov dword ptr [r8 + 1280], ecx
	jmp .L67ee0
.L6859b:
	push -1
	pop rcx
	jmp .L68531
.L685a0:
	mov rdi, qword ptr [rbp - 64]
	lea rsi, [rbp - 176]
	call get_ped_vehicle
	push -1
	pop rcx
	test rax, rax
	jne .L68531
	mov r14, qword ptr [rbp - 64]
	mov edi, NATIVE_GET_ENTITY_COORDS
	mov rsi, r14
	push 1
	pop rdx
	lea rcx, [rbp - 208]
	call call_native_vector_result
	vmovss xmm3, dword ptr [rip + int_240a68]
	vmovss xmm0, dword ptr [rbp - 208]
	vmovss xmm1, dword ptr [rbp - 204]
	vmovss xmm2, dword ptr [rbp - 200]
	mov rdi, r14
	mov rsi, qword ptr [rbp - 80]
	vmulss xmm3, xmm3, dword ptr [rbx + 28]
	call create_explosion_at
	mov rax, qword ptr [rip + spawn_queue_state]
	mov dword ptr [rax + 1268], 4
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + 1280], ecx
	xor ecx, ecx
	jmp .L68531
.L6862c:
	lea rbx, [rbp - 256]
	mov rdi, rbx
	call get_player_facing_direction
	vmovsd xmm1, qword ptr [rbx]
	vmovsd xmm0, qword ptr [rbp - 272]
	vbroadcastss xmm2, dword ptr [rip + int_24033c]
	mov r9, qword ptr [rbp - 56]
	mov bl, 1
	mov r15d, 0
	mov dword ptr [rbp - 232], r14d
	mov dword ptr [rbp - 44], r13d
	vfmadd213ps xmm2, xmm1, xmm0
	vmovss xmm0, dword ptr [rbp - 264]
	vaddss xmm0, xmm0, dword ptr [rip + int_24084c]
	vmovlps qword ptr [rbp - 128], xmm2
	vmovss dword ptr [rbp - 120], xmm0
	test r14b, r14b
	jne .L68931
	push 40
	pop r13
	mov eax, dword ptr [rip + menu_frame_counter]
	lea rcx, [r9 + 26696]
	lea r12, [r9 + 19849]
	xor r15d, r15d
	mov dword ptr [rbp - 88], 0
	mov dword ptr [rbp - 72], 0
	mov qword ptr [rbp - 104], rcx
	mov dword ptr [rbp - 64], eax
	mov rax, qword ptr [rip + spawn_queue_state]
	mov eax, dword ptr [rax + 16]
	mov dword ptr [rbp - 96], eax
.L686cc:
	mov eax, dword ptr [r9 + 19752]
	cmp r15, rax
	jae .L6891b
	mov rbx, qword ptr [rip + spawn_queue_state]
	cmp byte ptr [rbx + 8*r15 + 1300], 0
	je .L68747
	lea rdi, [rbx + r13]
	call get_entity_from_handle
	test rax, rax
	je .L6873a
	cmp byte ptr [rax + 48], 2
	mov r14, rax
	jne .L6873a
	mov rdi, qword ptr [r14 + 32]
	call is_valid_pointer
	test eax, eax
	je .L6873a
	lea rdi, [rbx + r13]
	call get_model_hash_by_handle
	cmp rax, qword ptr [r12 - 65]
	jne .L6873a
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov eax, dword ptr [rbx + 8*r15 + 1296]
	sub ecx, eax
	cmp ecx, 601
	jb .L68757
.L6873a:
	mov r9, qword ptr [rbp - 56]
	mov byte ptr [rbx + 8*r15 + 1300], 0
.L68747:
	inc r15
	add r12, 96
	add r13, 16
	jmp .L686cc
.L68757:
	cmp dword ptr [rbp - 88], 0
	mov cl, byte ptr [rbx + 8*r15 + 1300]
	je .L6877b
	push 1
	pop rax
	mov dword ptr [rbp - 88], eax
.L6876b:
	mov r9, qword ptr [rbp - 56]
.L6876f:
	xor eax, eax
	test cl, cl
	setne al
	or dword ptr [rbp - 72], eax
	jmp .L68747
.L6877b:
	mov edx, dword ptr [rip + menu_frame_counter]
	mov r9, qword ptr [rbp - 56]
	mov dword ptr [rbp - 88], 0
	test cl, cl
	je .L6885c
	sub edx, eax
	cmp cl, 1
	push 30
	pop rax
	push 10
	pop rcx
	cmove eax, ecx
	mov cl, 1
	cmp edx, eax
	jb .L6876f
	mov rdi, r14
	call is_entity_vehicle
	mov cl, byte ptr [rbx + 8*r15 + 1300]
	test eax, eax
	je .L6876b
	movzx eax, word ptr [r12 - 7]
	mov rdx, qword ptr [rbp - 104]
	movzx r8d, word ptr [r12 - 5]
	movzx r9d, cl
	lea rdi, [rbx + r13]
	mov rsi, r14
	lea rcx, [rdx + 4*rax]
	push 10
	pop rdx
	call apply_saved_vehicle_parts
	mov eax, dword ptr [rip + menu_frame_counter]
	mov edx, 0
	mov dword ptr [rbx + 8*r15 + 1296], eax
	mov cl, byte ptr [rbx + 8*r15 + 1300]
	inc cl
	cmp cl, 4
	movzx eax, cl
	cmovae eax, edx
	mov byte ptr [rbx + 8*r15 + 1300], al
	push 1
	pop rdx
	mov r9, qword ptr [rbp - 56]
	mov dword ptr [rbp - 88], edx
	test al, al
	jne .L6876f
	movzx eax, word ptr [r12 - 7]
	mov rcx, qword ptr [rbp - 104]
	movzx edx, word ptr [r12 - 5]
	lea rdi, [rbx + r13]
	lea rsi, [rcx + 4*rax]
	movzx ecx, byte ptr [r12]
	call apply_saved_vehicle_look
	mov r9, qword ptr [rbp - 56]
	mov cl, byte ptr [rbx + 8*r15 + 1300]
	push 1
	pop rax
	mov dword ptr [rbp - 88], eax
	jmp .L6876f
.L6885c:
	xor ecx, ecx
	jmp .L6876f
.L68863:
	cmp dword ptr [r8 + 1272], 0
	je .L68879
	call poll_pending_map_load
	mov r8, qword ptr [rip + spawn_queue_state]
.L68879:
	cmp dword ptr [r8 + 1276], 0
	mov r13d, dword ptr [rbp - 44]
	je .L688b5
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L688b5
	cmp dword ptr [r8 + 12076], 0
	jne .L688b5
	lea rdi, [rip + aSomeScenariosC]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov r8, qword ptr [rip + spawn_queue_state]
.L688b5:
	and dword ptr [r8], 0
	jmp .L69771
.L688be:
	mov rax, qword ptr [rip + spawn_queue_state]
	test r15d, r15d
	je .L6a15d
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rax + 1280]
	mov r13d, dword ptr [rbp - 44]
	cmp ecx, 150
	jb .L69771
	lea rdi, [rip + aTrailerNotCoup]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	lea rdi, [rip + aSxDTrailerLink]
	mov esi, r15d
	xor eax, eax
	call write_log_line
	mov rax, qword ptr [rip + spawn_queue_state]
	jmp .L6a161
.L6891b:
	mov eax, dword ptr [rbp - 64]
	sub eax, dword ptr [rbp - 96]
	mov r13d, dword ptr [rbp - 44]
	mov r15d, dword ptr [rbp - 72]
	cmp eax, 1800
	setae bl
.L68931:
	mov rax, qword ptr [rip + spawn_parent_table]
	vxorps xmm1, xmm1, xmm1
	lea rdx, [r9 + 19784]
	lea rcx, [r9 + 26696]
	xor bl, 1
	xor r12d, r12d
	mov qword ptr [rbp - 88], rdx
	mov qword ptr [rbp - 104], rcx
	mov byte ptr [rbp - 64], bl
	vmovd xmm0, dword ptr [rax + 216]
	vpinsrd xmm0, xmm0, dword ptr [rax], 1
	vpinsrd xmm0, xmm0, dword ptr [rax + 432], 2
	vpinsrd xmm0, xmm0, dword ptr [rax + 648], 3
	vpcmpeqd xmm0, xmm0, xmm1
	vmovmskps eax, xmm0
	popcnt eax, eax
	mov dword ptr [rbp - 96], eax
.L6898c:
	mov r14, qword ptr [rip + spawn_queue_state]
	cmp dword ptr [r14], 1
	jne .L68fd3
	mov eax, dword ptr [r9 + 19752]
	cmp r12, rax
	jae .L68fd3
	mov cl, byte ptr [r14 + r12 + 1192]
	test cl, cl
	setne al
	or al, bl
	jne .L689cc
.L689be:
	mov byte ptr [r14 + r12 + 1192], 3
	jmp .L68c56
.L689cc:
	cmp cl, 1
	ja .L68c56
	imul r13, r12, 96
	add r13, qword ptr [rbp - 88]
	inc r15d
	movzx eax, byte ptr [r13 + 62]
	cmp cl, 1
	jne .L68a33
	cmp eax, 3
	jne .L68a7d
	mov rcx, qword ptr [rip + spawn_parent_table]
	lea rdx, [r12 + 1]
	xor eax, eax
	xor esi, esi
.L68a03:
	cmp rsi, 864
	je .L68b22
	cmp dword ptr [rcx + rsi], 0
	je .L68a2a
	mov edi, dword ptr [rcx + rsi + 144]
	xor r8d, r8d
	cmp rdx, rdi
	sete r8b
	or eax, r8d
.L68a2a:
	add rsi, 216
	jmp .L68a03
.L68a33:
	cmp eax, 3
	jne .L68b58
	cmp dword ptr [rbp - 96], 0
	je .L68c01
	mov rsi, qword ptr [r13]
	mov edi, NATIVE_IS_MODEL_A_PED
	call call_native_one_argument
	test eax, eax
	jne .L68a6c
	mov rbx, qword ptr [r13]
	mov rdi, rbx
	call find_vehicle_table_index
	test eax, eax
	js .L68ddc
.L68a6c:
	mov bl, byte ptr [rbp - 64]
	mov byte ptr [r14 + r12 + 1192], 3
	jmp .L68c32
.L68a7d:
	mov ecx, dword ptr [rip + ped_preview_load_state]
	cmp eax, 1
	sete dl
	lea esi, [rcx - 3]
	cmp esi, -2
	setb sil
	and sil, dl
	cmp sil, 1
	jne .L68bc1
	cmp ecx, 3
	mov bl, 3
	setne al
	or al, byte ptr [rbp - 232]
	jne .L68c0a
	mov rax, qword ptr [rip + ped_preview_model_hash]
	cmp rax, qword ptr [r13]
	jne .L68c0a
	cmp byte ptr [r13 + 66], -1
	lea rdi, [r13 + 8]
	lea rax, [rbp - 128]
	cmovne rdi, rax
	xor esi, esi
	call create_requested_ped
	mov rcx, qword ptr [rip + spawn_queue_state]
	test eax, eax
	je .L68b19
	mov edx, dword ptr [rip + scale_target_ring_position]
	mov rax, qword ptr [rip + bodyguard_handles]
	mov rdi, r12
	mov bl, 2
	shl rdi, 4
	dec edx
	and edx, 31
	shl edx, 4
	mov rsi, qword ptr [rax + rdx]
	mov qword ptr [rcx + rdi + 40], rsi
	mov rax, qword ptr [rax + rdx + 8]
	mov qword ptr [rcx + rdi + 48], rax
.L68b19:
	mov r9, qword ptr [rbp - 56]
	jmp .L68c0d
.L68b22:
	mov rcx, r12
	mov dword ptr [rbp - 72], r15d
	shl rcx, 4
	test eax, eax
	sete al
	mov rdx, qword ptr [r14 + rcx + 48]
	add al, al
	inc al
	or rdx, qword ptr [r14 + rcx + 40]
	movzx r15d, al
	push 2
	pop rax
	cmovne r15d, eax
.L68b4b:
	mov byte ptr [r14 + r12 + 1192], r15b
	jmp .L68c28
.L68b58:
	cmp eax, 2
	je .L68c5e
	cmp eax, 1
	jne .L68c1c
	cmp dword ptr [r14 + 12], 0
	mov eax, dword ptr [rip + ped_preview_load_state]
	lea edx, [rax - 3]
	sets cl
	cmp edx, -2
	setb dl
	and dl, cl
	cmp dl, 1
	jne .L68c1c
	cmp qword ptr [r14 + 1288], 0
	setne cl
	cmp eax, 3
	sete al
	and al, cl
	cmp al, 1
	jne .L68d05
	mov rax, qword ptr [rip + ped_preview_model_hash]
	cmp rax, qword ptr [r13]
	jne .L68d05
	mov dword ptr [r14 + 12], r12d
	jmp .L68e48
.L68bc1:
	cmp eax, 2
	jne .L68c1c
	cmp dword ptr [rip + is_garage_spawn_pending], 0
	jne .L68c1c
	mov rax, qword ptr [r14 + 1288]
	mov dword ptr [rbp - 72], r15d
	or rax, r12
	je .L68d83
	mov rax, r12
	shl rax, 4
	mov rcx, qword ptr [r14 + rax + 48]
	or rcx, qword ptr [r14 + rax + 40]
	sete r15b
	or r15b, 2
	jmp .L68dc7
.L68c01:
	mov dword ptr [rbp - 96], 0
	jmp .L68c52
.L68c0a:
	mov rcx, r14
.L68c0d:
	mov byte ptr [r14 + r12 + 1192], bl
	or dword ptr [rcx + 12], -1
.L68c19:
	mov bl, byte ptr [rbp - 64]
.L68c1c:
	mov dword ptr [rbp - 72], r15d
	mov r15b, byte ptr [r14 + r12 + 1192]
.L68c28:
	cmp r15b, 3
	mov r15d, dword ptr [rbp - 72]
	jne .L68c52
.L68c32:
	mov rdx, qword ptr [r13]
	movzx ecx, byte ptr [r13 + 62]
	lea esi, [r12 + 1]
	lea rdi, [rip + aSxEntryDModelX]
	xor eax, eax
	call write_log_line
	mov r9, qword ptr [rbp - 56]
.L68c52:
	mov r13d, dword ptr [rbp - 44]
.L68c56:
	inc r12
	jmp .L6898c
.L68c5e:
	cmp dword ptr [r14 + 8], 0
	jns .L68c1c
	cmp dword ptr [rip + is_garage_spawn_pending], 0
	jne .L68c1c
	mov rax, qword ptr [rip + spawn_mod_data]
	cmp dword ptr [rax], 0
	jne .L68c52
	lea rax, [rip + forced_weapon_hash]
	cmp qword ptr [rax], 0
	jne .L68c52
	cmp dword ptr [rip + ped_model_picker_choice], 0
	jns .L68c52
	test byte ptr [rip + is_spawn_request_busy], 1
	jne .L68c52
	cmp dword ptr [rip + is_spawn_request_pending], 0
	jne .L68c52
	mov rdi, qword ptr [r13]
	mov qword ptr [rbp - 80], rdi
	call find_vehicle_table_index
	test eax, eax
	js .L68f3c
	mov rbx, qword ptr [rip + garage_file_io_request]
	mov rax, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 104]
	mov edx, 0
	mov qword ptr [rbx], rax
	movzx eax, word ptr [r13 + 60]
	mov word ptr [rbx + 8], ax
	movzx ecx, byte ptr [r13 + 65]
	cmp cl, 11
	cmovae ecx, edx
	mov byte ptr [rbx + 10], cl
	xor ecx, ecx
.L68ce7:
	cmp rax, rcx
	je .L68e56
	movzx edx, word ptr [r13 + 58]
	lea rdx, [rsi + 4*rdx]
	mov edx, dword ptr [rdx + 4*rcx]
	mov dword ptr [rbx + 4*rcx + 16], edx
	inc rcx
	jmp .L68ce7
.L68d05:
	mov rax, qword ptr [rip + local_player_slot_table]
	xor ecx, ecx
	push -1
	pop rbx
.L68d11:
	cmp rcx, 2491
	ja .L68d34
	test ebx, ebx
	jns .L68d34
	mov rdx, qword ptr [rax]
	cmp rdx, qword ptr [r13]
	push -1
	pop rbx
	cmove ebx, ecx
	inc rcx
	add rax, 12
	jmp .L68d11
.L68d34:
	mov rdi, qword ptr [r13]
	mov dword ptr [rbp - 72], r15d
	mov qword ptr [rbp - 80], rdi
	call find_item_table_index
	mov r15b, 3
	test eax, eax
	je .L68d77
	mov rsi, qword ptr [rbp - 80]
	mov edi, NATIVE_IS_MODEL_A_PED
	call call_native_one_argument
	test eax, eax
	je .L68d77
	mov rdi, qword ptr [r13]
	mov esi, ebx
	call request_ped_spawn_model
	mov rax, qword ptr [rip + spawn_queue_state]
	mov r15b, 1
	mov dword ptr [rax + 12], r12d
.L68d77:
	mov r9, qword ptr [rbp - 56]
	mov bl, byte ptr [rbp - 64]
	jmp .L68b4b
.L68d83:
	mov rbx, qword ptr [rip + data_2e3488]
	mov rcx, qword ptr [rip + current_vehicle_handle]
	mov r15b, 3
	mov rax, rbx
	or rax, rcx
	je .L68dc7
	lea rsi, [r14 + 24]
	lea rdi, [rip + current_vehicle_handle]
	mov qword ptr [rbp - 80], rcx
	call is_same_handle
	mov r9, qword ptr [rbp - 56]
	test eax, eax
	jne .L68dc7
	mov rax, qword ptr [rbp - 80]
	mov r15b, 2
	mov qword ptr [r14 + 40], rax
	mov qword ptr [r14 + 48], rbx
.L68dc7:
	mov byte ptr [r14 + r12 + 1192], r15b
	or dword ptr [r14 + 8], -1
	mov bl, byte ptr [rbp - 64]
	jmp .L68c28
.L68ddc:
	cmp byte ptr [r13 + 66], -1
	lea rsi, [r13 + 8]
	lea rax, [rbp - 128]
	cmovne rsi, rax
	cmp byte ptr [r13 + 72], 0
	je .L68dfa
	lea r8, [r13 + 72]
	jmp .L68e11
.L68dfa:
	lea rdi, [rip + aSpoonerXml]
	mov qword ptr [rbp - 80], rsi
	call translate_text
	mov rsi, qword ptr [rbp - 80]
	mov r8, rax
.L68e11:
	mov rdi, rbx
	xor edx, edx
	xor ecx, ecx
	call queue_object_spawn
	mov r9, qword ptr [rbp - 56]
	mov bl, byte ptr [rbp - 64]
	test eax, eax
	je .L68c1c
	mov eax, eax
	dec dword ptr [rbp - 96]
	mov rcx, qword ptr [rip + spawn_parent_table]
	lea edx, [r12 + 1]
	imul rax, rax, 216
	mov dword ptr [rcx + rax - 72], edx
.L68e48:
	mov byte ptr [r14 + r12 + 1192], 1
	jmp .L68c52
.L68e56:
	vmovaps xmm0, xmmword ptr [rip + current_vehicle_handle]
	mov dword ptr [rbp - 72], r15d
	vmovups xmmword ptr [r14 + 24], xmm0
	cmp dword ptr [r14 + 4], 4
	sete al
	test r12, r12
	setne r15b
	or r15b, al
	movzx eax, r15b
	mov dword ptr [rip + is_spawn_request_pending], eax
	push 10
	pop rdi
	call request_garage_car_spawn
	test eax, eax
	je .L68f49
	mov dword ptr [r14 + 8], r12d
	mov byte ptr [r14 + r12 + 1192], 1
	test r15b, r15b
	je .L68f5d
	lea eax, [r12 + 1]
	mov dword ptr [r14 + 1880], eax
	mov rax, qword ptr [r13]
	mov qword ptr [r14 + 1872], rax
	cmp word ptr [rbx + 8], 0
	push 1
	pop rax
	jne .L68ed4
	xor eax, eax
	cmp byte ptr [rbx + 10], 0
	sete al
.L68ed4:
	mov rcx, r14
	xor ebx, ebx
	mov dword ptr [r14 + 1884], eax
.L68ee0:
	test eax, eax
	je .L68f71
	movzx eax, word ptr [r13 + 60]
	cmp rbx, rax
	jae .L68f71
	mov rax, qword ptr [rip + garage_file_io_request]
	mov edi, dword ptr [rax + 4*rbx + 16]
	call is_missing_custom_part
	test eax, eax
	je .L68f2a
	mov rax, qword ptr [rip + garage_file_io_request]
	mov edi, dword ptr [rax + 4*rbx + 16]
	call is_missing_part_code
	mov rcx, qword ptr [rip + spawn_queue_state]
	test eax, eax
	jne .L68f31
	and dword ptr [rcx + 1884], 0
	jmp .L68f31
.L68f2a:
	mov rcx, qword ptr [rip + spawn_queue_state]
.L68f31:
	mov eax, dword ptr [rcx + 1884]
	inc rbx
	jmp .L68ee0
.L68f3c:
	mov r13d, dword ptr [rbp - 44]
	mov r9, qword ptr [rbp - 56]
	jmp .L689be
.L68f49:
	and dword ptr [rip + is_spawn_request_pending], 0
	mov r9, qword ptr [rbp - 56]
	mov r15d, dword ptr [rbp - 72]
	jmp .L68c19
.L68f5d:
	mov r13d, dword ptr [rbp - 44]
	mov r9, qword ptr [rbp - 56]
	mov r15d, dword ptr [rbp - 72]
	mov bl, byte ptr [rbp - 64]
	jmp .L68c56
.L68f71:
	cmp qword ptr [rcx + 1288], 0
	mov r9, qword ptr [rbp - 56]
	mov r15d, dword ptr [rbp - 72]
	mov bl, byte ptr [rbp - 64]
	je .L68c1c
	cmp byte ptr [r13 + 66], -1
	je .L68f9c
	test byte ptr [r13 + 63], 32
	je .L68c1c
.L68f9c:
	mov eax, dword ptr [r13 + 16]
	vmovss xmm0, dword ptr [rip + int_240a68]
	mov dword ptr [rip + follow_anchor_position_z], eax
	mov rax, qword ptr [r13 + 8]
	mov qword ptr [rip + follow_anchor_position_xy], rax
	vmulss xmm0, xmm0, dword ptr [r13 + 28]
	mov byte ptr [rip + is_spawn_request_busy], 1
	vmovss dword ptr [rip + follow_anchor_heading], xmm0
	jmp .L68c1c
.L68fd3:
	test r15d, r15d
	jne .L69771
	lea rax, [rbp - 224]
	vpbroadcastb xmm1, byte ptr [rip + spooner_byte_244913]
	lea r12, [r9 + 19828]
	xor ecx, ecx
	xor r14d, r14d
	mov dword ptr [rbp - 112], 0
	vmovaps xmm0, xmmword ptr [rax]
	vmovdqa xmmword ptr [rbp - 352], xmm1
	vmovaps xmmword ptr [rbp - 336], xmm0
.L69013:
	mov eax, dword ptr [r9 + 19752]
	cmp rcx, rax
	jae .L69eef
	mov rax, qword ptr [rip + spawn_queue_state]
	mov rbx, r12
	cmp byte ptr [rax + rcx + 1192], 2
	jne .L691e0
	mov qword ptr [rbp - 72], rcx
	mov rcx, qword ptr [rbp - 72]
	shl rcx, 4
	lea r12, [rax + rcx + 40]
	mov rdi, r12
	vzeroupper
	call get_entity_from_handle
	mov rcx, qword ptr [rbp - 72]
	and dword ptr [rbp - 132], 0
	test rax, rax
	je .L691e7
	imul r15, rcx, 96
	add r15, qword ptr [rbp - 88]
	mov rdi, r12
	lea rsi, [rbp - 132]
	mov qword ptr [rbp - 64], rax
	call find_tracked_entity_slot
	mov rsi, qword ptr [rbp - 64]
	mov cl, byte ptr [r15 + 62]
	mov dword ptr [rbp - 104], eax
	xor edx, edx
	cmp cl, 2
	movzx eax, byte ptr [rsi + 48]
	setne dl
	cmp cl, 1
	lea ecx, [rdx + rdx + 2]
	push 3
	pop rdx
	cmove ecx, edx
	cmp ecx, eax
	mov rcx, qword ptr [rbp - 72]
	jne .L691e7
	mov rdi, qword ptr [rsi + 32]
	call is_valid_pointer
	mov rcx, qword ptr [rbp - 72]
	test eax, eax
	je .L691e7
	mov rdi, r12
	call get_model_hash_by_handle
	mov rcx, qword ptr [rbp - 72]
	cmp rax, qword ptr [r15]
	jne .L691e7
	mov qword ptr [rbp - 96], r12
	mov r12, qword ptr [rip + spawn_queue_state]
	mov qword ptr [rbp - 80], r15
	mov rax, qword ptr [r12 + 1288]
	mov qword ptr [rbp - 240], rax
	test rax, rax
	je .L6924a
	mov rax, qword ptr [rbp - 240]
	movsxd rax, dword ptr [rax + 36]
	mov qword ptr [rbp - 304], rax
	cmp rax, 71
	jg .L6924a
	mov rax, qword ptr [rbp - 96]
	mov rcx, qword ptr [rax]
	mov rax, qword ptr [rax + 8]
	or rax, rcx
	mov qword ptr [rbp - 296], rcx
	je .L6924a
	mov al, byte ptr [r15 + 62]
	mov byte ptr [rbp - 105], al
	lea rax, [r12 + 2000]
	mov qword ptr [rbp - 288], rax
	xor eax, eax
.L69156:
	cmp rax, 8
	je .L6920c
	mov qword ptr [rbp - 312], rax
	imul rax, rax, 1264
	lea rcx, [r12 + 1960]
	cmp dword ptr [rcx + rax], 0
	je .L691c6
	lea rcx, [r12 + 1960]
	mov rdi, qword ptr [rbp - 288]
	add rax, rcx
	mov eax, dword ptr [rax + 36]
	mov ecx, eax
	sar ecx, 31
	andn r13d, ecx, eax
	inc r13
.L6919e:
	dec r13
	je .L691c6
	mov rsi, qword ptr [rbp - 96]
	mov r15d, r14d
	lea r14, [rdi + 16]
	call is_same_handle
	mov rdi, r14
	mov r14d, r15d
	mov r15, qword ptr [rbp - 80]
	test eax, eax
	je .L6919e
	jmp .L6924a
.L691c6:
	mov rax, qword ptr [rbp - 312]
	add qword ptr [rbp - 288], 1264
	inc rax
	jmp .L69156
.L691e0:
	and dword ptr [rbp - 132], 0
.L691e7:
	mov rax, qword ptr [rip + spawn_queue_state]
	mov r9, qword ptr [rbp - 56]
	inc r14d
	mov r12, rbx
	mov byte ptr [rax + rcx + 1192], 3
.L69200:
	inc rcx
	add r12, 96
	jmp .L69013
.L6920c:
	mov rsi, qword ptr [rbp - 304]
	mov rdx, qword ptr [rbp - 240]
	mov rcx, qword ptr [rbp - 296]
	mov r8, qword ptr [rbp - 96]
	mov rax, rsi
	lea edi, [rsi + 1]
	shl rax, 4
	mov qword ptr [rdx + rax + 40], rcx
	mov rcx, qword ptr [r8 + 8]
	mov qword ptr [rdx + rax + 48], rcx
	mov cl, byte ptr [rbp - 105]
	mov dword ptr [rdx + 36], edi
	mov byte ptr [rdx + rsi + 1192], cl
.L6924a:
	cmp byte ptr [rbp - 232], 0
	mov rax, r12
	mov r12, rbx
	je .L69266
	mov r13d, dword ptr [rbp - 44]
	mov r9, qword ptr [rbp - 56]
	jmp .L696ec
.L69266:
	cmp byte ptr [r15 + 66], -1
	mov r13, qword ptr [rbp - 96]
	jne .L692a5
	cmp qword ptr [rbp - 72], 0
	jne .L6927e
	cmp dword ptr [rax + 4], 5
	je .L692a5
.L6927e:
	lea rcx, [r15 + 8]
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rsi, r13
	push 8
	pop rdx
	push 1
	pop r8
	xor r9d, r9d
	call call_native_with_position
	lea rsi, [r15 + 20]
	mov rdi, r13
	call set_entity_rotation_radians
.L692a5:
	movzx ecx, byte ptr [r15 + 63]
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r13
	and ecx, 1
	push 3
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov al, byte ptr [r15 + 63]
	test al, 2
	je .L692e8
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, r13
	push 5
	pop rdx
	xor ecx, ecx
	push 1
	pop r8
	xor r9d, r9d
	call call_native_int
	mov al, byte ptr [r15 + 63]
.L692e8:
	test al, 4
	je .L692fe
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r13
	xor edx, edx
	call set_entity_invincible
	mov al, byte ptr [r15 + 63]
.L692fe:
	test al, 8
	je .L6931b
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	mov rsi, r13
	push 3
	pop rdx
	push 1
	pop rcx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L6931b:
	cmp byte ptr [r15 + 62], 3
	movzx esi, word ptr [r15 + 56]
	jne .L69366
	cmp esi, 100
	je .L69393
	vmovss xmm1, dword ptr [rip + int_240a00]
	vcvtsi2ss xmm0, xmm15, esi
	mov rbx, qword ptr [rbp - 64]
	mov rsi, r13
	mov rdi, rbx
	vdivss xmm0, xmm0, xmm1
	call hook_entity_scale
	movzx eax, word ptr [r15 + 56]
	mov rdi, rbx
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	call set_matrix_scale
	jmp .L69393
.L69366:
	cmp esi, 100
	setne al
	cmp dword ptr [rbp - 104], 0
	setns cl
	and cl, al
	cmp cl, 1
	jne .L69393
	mov ebx, dword ptr [rbp - 132]
	mov edi, ebx
	call clamp_size_percent
	mov esi, dword ptr [rbp - 104]
	mov edi, ebx
	mov edx, eax
	call store_entity_extra_value
.L69393:
	mov al, byte ptr [r15 + 69]
	test al, al
	je .L693b6
	not al
	mov edi, NATIVE_SET_ENTITY_ALPHA
	mov rsi, r13
	movzx ecx, al
	push 4
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L693b6:
	inc dword ptr [rbp - 112]
	vxorps xmm0, xmm0, xmm0
	xor r13d, r13d
	vmovups ymmword ptr [rbp - 176], ymm0
.L693c8:
	cmp r13, 3
	je .L69405
	vmovss xmm0, dword ptr [rip + int_240a00]
	vmulss xmm0, xmm0, dword ptr [r12 + 4*r13 - 12]
	vzeroupper
	call round_float_to_int
	mov dword ptr [rbp + 4*r13 - 208], eax
	vmovss xmm0, dword ptr [r12 + 4*r13]
	call round_float_to_int
	mov dword ptr [rbp + 4*r13 - 196], eax
	inc r13
	jmp .L693c8
.L69405:
	movzx ecx, byte ptr [r15 + 66]
	cmp ecx, 253
	je .L69433
	mov r13d, dword ptr [rbp - 44]
	cmp ecx, 254
	jne .L6944f
	vmovaps xmm0, xmmword ptr [rbp - 336]
	vmovaps xmmword ptr [rbp - 176], xmm0
	jmp .L694c4
.L69433:
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 176]
	vzeroupper
	call get_ped_vehicle
	mov r13d, dword ptr [rbp - 44]
	jmp .L694c4
.L6944f:
	test cl, cl
	js .L694c8
	mov rax, qword ptr [rip + spawn_queue_state]
	cmp byte ptr [rax + rcx + 1192], 2
	jne .L694c4
	shl ecx, 4
	lea rdi, [rax + rcx + 40]
	mov qword ptr [rbp - 240], rdi
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L694c4
	mov rdi, qword ptr [rax + 32]
	call is_valid_pointer
	test eax, eax
	je .L694c4
	mov rbx, qword ptr [rbp - 240]
	mov rdi, rbx
	call get_model_hash_by_handle
	movsx rcx, byte ptr [r15 + 66]
	mov rsi, qword ptr [rbp - 88]
	imul rdx, rcx, 96
	cmp rax, qword ptr [rsi + rdx]
	jne .L694c8
	mov rax, qword ptr [rbx]
	mov qword ptr [rbp - 176], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rbp - 168], rax
.L694c4:
	mov cl, byte ptr [r15 + 66]
.L694c8:
	cmp cl, -1
	je .L694f5
	lea r15, [rbp - 176]
	mov rdi, r15
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L694f9
	mov rdi, r15
	call get_entity_from_handle
	cmp rax, qword ptr [rbp - 64]
	setne al
	jmp .L694fb
.L694f5:
	xor eax, eax
	jmp .L694ff
.L694f9:
	xor eax, eax
.L694fb:
	mov r15, qword ptr [rbp - 80]
.L694ff:
	movzx r9d, byte ptr [r15 + 63]
	mov dword ptr [rbp - 276], r14d
	test r9b, 32
	jne .L69544
	movzx ecx, byte ptr [r15 + 66]
	test al, al
	je .L6955a
	push 1
	pop rdx
	lea rsi, [rbp - 176]
	cmp ecx, 254
	je .L69585
	test cl, cl
	js .L69583
	imul rax, rcx, 96
	mov rdi, qword ptr [rbp - 88]
	xor edx, edx
	cmp byte ptr [rdi + rax + 62], 1
	sete dl
	jmp .L69585
.L69544:
	mov rax, qword ptr [rip + spawn_queue_state]
	mov dword ptr [rax], 3
.L69551:
	mov dword ptr [rbp - 64], 0
	jmp .L695a6
.L6955a:
	cmp ecx, 255
	je .L69551
	mov rax, qword ptr [rbp - 72]
	lea rdi, [rip + aSxEntryDItsPar]
	mov dword ptr [rbp - 64], 0
	lea esi, [rax + 1]
	xor eax, eax
	vzeroupper
	call write_log_line
	jmp .L695a6
.L69583:
	xor edx, edx
.L69585:
	movzx ecx, byte ptr [r15 + 64]
	mov rdi, qword ptr [rbp - 96]
	and r9d, 16
	lea r8, [rbp - 208]
	vzeroupper
	call attach_entity_to_target
	mov al, 1
	mov dword ptr [rbp - 64], eax
.L695a6:
	cmp dword ptr [rbp - 104], 0
	mov r9, qword ptr [rbp - 56]
	js .L696e5
	mov edi, dword ptr [rbp - 132]
	mov esi, dword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 96]
	mov ebx, edi
	push 1
	pop rcx
	vzeroupper
	call get_spawned_entity_state
	mov r9, qword ptr [rbp - 56]
	test rax, rax
	je .L696e5
	mov r14, rax
	mov rax, qword ptr [rbp - 72]
	vmovdqa xmm2, xmmword ptr [rbp - 352]
	vmovd xmm3, dword ptr [rip + spooner_int_242260]
	mov eax, dword ptr [r9 + 4*rax + 34888]
	mov dword ptr [r14 + 76], eax
	mov rax, r15
	mov r15b, byte ptr [r15 + 63]
	vmovd xmm0, r15d
	vpbroadcastb xmm0, xmm0
	vpmovzxbw ymm0, xmm0
	vpmullw ymm0, ymm0, ymmword ptr [rip + spooner_block_244a80]
	vpsrlw ymm0, ymm0, 8
	vextracti128 xmm1, ymm0, 1
	vpackuswb xmm0, xmm0, xmm1
	vpand xmm1, xmm0, xmm2
	vpandn xmm0, xmm0, xmm2
	vpblendvb xmm0, xmm0, xmm1, xmm3
	vmovd dword ptr [r14 + 58], xmm0
	cmp byte ptr [rax + 62], 3
	movzx eax, word ptr [rax + 56]
	je .L6965a
	movzx esi, ax
	mov edi, ebx
	vzeroupper
	call clamp_size_percent
	mov r9, qword ptr [rbp - 56]
.L6965a:
	mov rcx, qword ptr [rbp - 80]
	mov word ptr [r14 + 56], ax
	cmp byte ptr [rbp - 64], 0
	mov al, byte ptr [rcx + 69]
	mov byte ptr [r14 + 65], al
	je .L696a1
	movzx ecx, byte ptr [rcx + 66]
	mov al, 1
	cmp rcx, 254
	je .L696a3
	mov al, 3
	test r15b, 64
	jne .L696a3
	test cl, cl
	js .L696f5
	imul rax, rcx, 96
	mov rdx, qword ptr [rbp - 88]
	cmp byte ptr [rdx + rax + 62], 1
	sete al
	add al, al
	add al, 2
	jmp .L696a3
.L696a1:
	xor eax, eax
.L696a3:
	mov byte ptr [r14 + 62], al
	mov rax, qword ptr [rbp - 80]
	shr r15b, 4
	and r15b, 1
	mov al, byte ptr [rax + 64]
	mov byte ptr [r14 + 63], al
	mov byte ptr [r14 + 64], r15b
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vmovups xmmword ptr [r14 + 16], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 208]
	vmovups xmmword ptr [r14 + 32], xmm0
	mov rax, qword ptr [rbp - 192]
	mov qword ptr [r14 + 48], rax
.L696e5:
	mov r14d, dword ptr [rbp - 276]
.L696ec:
	mov rcx, qword ptr [rbp - 72]
	jmp .L69200
.L696f5:
	mov al, 2
	jmp .L696a3
.L696f9:
	mov rax, qword ptr [rbp - 104]
	lea rdi, [rip + aMapUnloaded]
	lea r14, [rip + aSpoonerMapUnlo]
	mov dword ptr [rax], 0
	mov r15, qword ptr [rbp - 64]
	mov r13d, dword ptr [rbp - 44]
	mov r12d, r15d
.L6971c:
	call translate_text
	lea rdi, [rip + spawn_file_status_text]
	mov rsi, rax
	mov edx, r12d
	call set_spawn_status_text
	mov rdi, r14
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov esi, dword ptr [rbp - 96]
	lea rdi, [rip + aSxUnloadDRemov]
	mov edx, r15d
	mov ecx, ebx
	xor eax, eax
	call write_log_line
	inc dword ptr [rip + game_native_call_count]
	mov r8, qword ptr [rip + spawn_queue_state]
.L69766:
	mov dword ptr [r8 + 12076], 0
.L69771:
	cmp dword ptr [rip + spawn_file_operation], 0
	je .L697c4
	cmp dword ptr [rip + is_menu_open], 0
	je .L6979d
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 186
	je .L697c4
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 187
	je .L697c4
.L6979d:
	mov eax, dword ptr [rip + spawn_file_operation]
	cmp eax, 2
	jne .L697ba
	cmp dword ptr [rip + is_ped_control_taken], 0
	jne .L697c4
	cmp dword ptr [rip + spooner_action_cooldown], 0
	jne .L697c4
.L697ba:
	mov dword ptr [rip + spawn_file_operation], 0
.L697c4:
	mov eax, dword ptr [rip + spawn_file_operation]
	cmp eax, 1
	jne .L69805
	cmp dword ptr [rip + spawn_file_load_step], 0
	jne .L69805
	cmp dword ptr [rip + int_2f3040], 0
	jne .L69805
	cmp dword ptr [rip + spawn_file_delete_step], 0
	jne .L69805
	mov eax, dword ptr [rip + is_ped_control_taken]
	or eax, dword ptr [rip + int_2f3048]
	jne .L69805
	cmp dword ptr [rip + spooner_action_cooldown], 0
	je .L6a447
.L69805:
	mov eax, dword ptr [rip + spawn_file_operation]
	cmp eax, 2
	jne .L6982a
	cmp dword ptr [rip + is_ped_control_taken], 0
	jne .L6982a
	cmp dword ptr [rip + spooner_action_cooldown], 0
	jne .L6982a
	xor eax, eax
.L69824:
	mov dword ptr [rip + spawn_file_operation], eax
.L6982a:
	cmp dword ptr [rip + int_2f3048], 0
	je .L699ef
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 176], ymm0
	mov r14d, dword ptr [rip + int_2f3048]
	cmp r14d, 1
	je .L69868
	cmp r14d, 3
	jne .L6986f
	vzeroupper
	call count_two_list_entries
	test eax, eax
	setg al
	jmp .L698f8
.L69868:
	mov al, 1
	jmp .L698f8
.L6986f:
	cmp r14d, 5
	je .L6987b
	cmp r14d, 2
	jne .L698f6
.L6987b:
	lea rdi, [rbp - 208]
	lea rsi, [rbp - 224]
	vzeroupper
	call get_player_position
	test eax, eax
	je .L698f6
	lea rbx, [rbp - 176]
	lea rdi, [rbp - 208]
	mov rsi, rbx
	call get_ped_vehicle
	mov rdi, rbx
	call get_entity_from_handle
	movsxd rcx, dword ptr [rip + selected_spooner_index]
	lea rdi, [rip + spawned_ped_handles]
	shl rcx, 4
	add rdi, rcx
	cmp r14d, 2
	cmove rdi, rbx
	cmp dword ptr [rip + selected_spooner_list], 4
	cmovne rdi, rbx
	test rax, rax
	cmovne rdi, rbx
	call get_model_hash_by_handle
	mov rdi, rax
	call find_vehicle_table_index
	test eax, eax
	setns al
	jmp .L698f8
.L698f6:
	xor eax, eax
.L698f8:
	xor al, 1
	xor ebx, ebx
	lea r15, [rip + spawned_ped_handles]
	xor r12d, r12d
.L69906:
	cmp r14d, 4
	jne .L69978
	cmp r12, 31
	ja .L69978
	test al, 1
	je .L69978
	mov rdi, qword ptr [rip + spawned_entity_handles]
	add rdi, rbx
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L69940
	mov rdi, qword ptr [rip + spawned_entity_handles]
	add rdi, rbx
	call is_in_spawned_list
	test eax, eax
	je .L69954
.L69940:
	mov rdi, qword ptr [rip + bodyguard_handles]
	add rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L6995f
.L69954:
	xor eax, eax
.L69956:
	inc r12
	add rbx, 16
	jmp .L69906
.L6995f:
	mov al, 1
	cmp r12, 7
	ja .L69956
	lea rdi, [r15 + rbx]
	call get_entity_from_handle
	test rax, rax
	sete al
	jmp .L69956
.L69978:
	mov dword ptr [rip + int_2f3048], 0
	and qword ptr [rip + long_2f3028], 0
	test al, 1
	je .L699de
	lea rdi, [rip + aGetInACarFirst_0]
	cmp r14d, 2
	je .L699b7
	cmp r14d, 5
	je .L699b7
	cmp r14d, 4
	lea rax, [rip + aNothingSpawned_0]
	lea rdi, [rip + aNoFavoritesYet]
	cmove rdi, rax
.L699b7:
	vzeroupper
	call translate_text
	mov rbx, rax
	lea rdi, [rip + spawn_file_status_text]
	push -1
	pop rdx
	mov rsi, rax
	call set_spawn_status_text
	mov rdi, rbx
	call show_refusal_message
	jmp .L699ef
.L699de:
	mov dword ptr [rip + int_2f3044], r14d
	mov dword ptr [rip + spooner_action_cooldown], 10
.L699ef:
	cmp byte ptr [rip + spawn_file_load_flags], 0
	je .L69b5c
	cmp dword ptr [rip + data_2d152c], 0
	mov r14b, 1
	jne .L69a60
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .L69a60
	cmp dword ptr [rip + model_change_stage], 0
	jne .L69a60
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .L69a60
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .L69a60
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	jne .L69a60
	cmp dword ptr [rip + soft_swap_wait_stage], 0
	jne .L69a60
	mov eax, dword ptr [rip + outfit_request_countdown]
	or eax, dword ptr [rip + outfit_apply_stage]
	jne .L69a60
	cmp dword ptr [rip + menu_command_code], 0
	jne .L69a60
	cmp dword ptr [rip + outfit_file_request], 0
	setne r14b
.L69a60:
	cmp r13d, dword ptr [rip + spooner_int_2fff00]
	jne .L69ae5
	mov eax, dword ptr [rip + spawn_file_menu_generation]
	cmp eax, dword ptr [rip + menu_page_open_count]
	jne .L69ae5
	cmp dword ptr [rip + is_menu_open], 0
	je .L69ae5
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 245
	jne .L69ae5
	mov eax, dword ptr [rip + spawn_file_page_id]
	cmp eax, dword ptr [rip + spawn_file_loaded_page]
	jne .L69ae5
	mov eax, dword ptr [rip + spawn_file_state]
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 208]
	cmp eax, 1
	sete bl
	setne r15b
	vzeroupper
	call get_player_position
	or r15b, r14b
	test r15b, 1
	jne .L69afd
	test eax, eax
	je .L69afb
	lea rsi, [rip + spawn_file_loaded_entity]
	lea rdi, [rbp - 176]
	call are_handles_equal_1bfc0d
	mov ebx, eax
	jmp .L69afd
.L69ae5:
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 208]
	vzeroupper
	call get_player_position
.L69afb:
	xor ebx, ebx
.L69afd:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + spawn_file_loaded_at]
	cmp eax, 300
	setb al
	and al, bl
	test al, r14b
	jne .L6a2d7
	not al
	mov byte ptr [rip + spawn_file_load_flags], 0
	or al, r14b
	test al, 1
	je .L69bed
	lea rax, [rip + aOutfitsBusyFor]
	lea rdi, [rip + aPageOrPlayerCh]
	test bl, bl
	cmovne rdi, rax
.L69b44:
	call translate_text
	mov rdi, rax
	call show_refusal_message
	inc dword ptr [rip + game_native_call_count]
	jmp .L6a2cd
.L69b5c:
	mov dword ptr [rbp - 44], r13d
	test r13d, r13d
	je .L69c00
.L69b69:
	cmp qword ptr [rbp - 248], 0
	je .L69c4e
	mov edx, dword ptr [rbp - 44]
	mov eax, 1032
	mov r13d, 255
	mov r14d, edx
	bextr ebx, edx, eax
	and r14d, r13d
	cmp dword ptr [rip + spooner_int_2ffef0], 0
	je .L69c5a
	mov rsi, qword ptr [rbp - 248]
	lea rdi, [rip + spooner_data_2ffee8]
	lea rdx, [rbp - 224]
	lea rcx, [rbp - 272]
	vzeroupper
	call poll_loader_file_reply
	test eax, eax
	je .L6a2d7
	and dword ptr [rip + spooner_int_2ffef0], 0
	cmp eax, -1
	je .L6a2d7
	test eax, eax
	js .L69f0b
	mov r15d, dword ptr [rbp - 224]
	jmp .L69f19
.L69bed:
	mov esi, dword ptr [rip + spawn_file_loaded_page]
	push 1
	pop rdi
	call load_spawn_file_step
	jmp .L6a2cd
.L69c00:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 245
	jl .L69c1a
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 248
	jl .L69c3a
.L69c1a:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 186
	je .L69c3a
	mov eax, dword ptr [rip + menu_page_number]
	xor ecx, ecx
	cmp eax, 187
	jne .L69d21
.L69c3a:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 186
	jne .L69cc4
	push 4
	jmp .L69cd3
.L69c4e:
	and dword ptr [rip + spooner_int_2ffef0], 0
	jmp .L6a2cd
.L69c5a:
	mov r12d, r14d
	mov eax, ebx
	mov ecx, edx
	mov r15d, edx
	xor r12d, 14
	xor eax, 1
	and ecx, 61440
	shr r15d, 16
	or eax, r12d
	or ecx, eax
	jne .L69cd6
	mov eax, dword ptr [rip + spawn_file_menu_generation]
	cmp eax, dword ptr [rip + menu_page_open_count]
	jne .L69cad
	cmp dword ptr [rip + is_menu_open], 0
	je .L69cad
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 245
	jne .L69cad
	cmp dword ptr [rip + spawn_file_page_id], 0
	je .L6a5d2
.L69cad:
	lea rdi, [rip + aPageOrPlayerCh]
.L69cb4:
	vzeroupper
	call translate_text
	mov rdi, rax
	jmp .L6a2c8
.L69cc4:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 187
	jne .L69d16
	push 5
.L69cd3:
	pop rcx
	jmp .L69d21
.L69cd6:
	cmp dl, 19
	je .L6a656
	movzx eax, dl
	cmp eax, 15
	je .L6a656
	cmp eax, 13
	jne .L6a600
	mov rcx, qword ptr [rip + spawn_file_list_data]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rcx + 72], ymm0
	vmovups ymmword ptr [rcx + 48], ymm0
	vmovups ymmword ptr [rcx + 16], ymm0
	mov byte ptr [rcx + 99], bl
	jmp .L6a672
.L69d16:
	mov ecx, 4294967052
	add ecx, dword ptr [rip + menu_page_number]
.L69d21:
	mov rax, qword ptr [rip + saved_list_header]
	mov dword ptr [rbp - 44], ecx
	mov r12d, dword ptr [rax + 4]
	mov r8d, dword ptr [rip + int_2f3040]
	mov ebx, dword ptr [rip + spawn_file_delete_step]
	mov esi, dword ptr [rip + spawn_file_operation]
	cmp esi, 3
	mov ecx, r8d
	sete al
	or ecx, ebx
	or ecx, r12d
	setne r13b
	or r13b, al
	jne .L69d72
	cmp dword ptr [rbp - 44], 0
	je .L6a2d7
	mov eax, dword ptr [rip + spawn_file_state]
	cmp eax, dword ptr [rbp - 44]
	je .L6a2d7
.L69d72:
	cmp qword ptr [rbp - 248], 0
	je .L69e6a
	cmp qword ptr [rip + spawn_file_list_data], 0
	jne .L69dbe
	mov r15d, esi
	push 16
	pop rsi
	mov eax, GAME_CODE_9D0100
	mov edi, 37480
	mov r14d, ebx
	mov ebx, r8d
	vzeroupper
	call rax
	mov r8d, ebx
	mov esi, r15d
	mov ebx, r14d
	mov qword ptr [rip + spawn_file_list_data], rax
	test rax, rax
	je .L6a1ff
.L69dbe:
	test r8d, r8d
	je .L69ee5
	mov edx, dword ptr [rbp - 44]
	cmp r8d, 2
	je .L6a06c
	cmp r8d, 1
	jne .L6a087
	cmp dword ptr [rip + data_2d152c], 0
	mov al, 1
	jne .L6a2f6
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .L6a2f6
	cmp dword ptr [rip + model_change_stage], 0
	jne .L6a2f6
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .L6a2f6
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .L6a2f6
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	jne .L6a2f6
	cmp dword ptr [rip + soft_swap_wait_stage], 0
	jne .L6a2f6
	cmp dword ptr [rip + outfit_apply_stage], 0
	jne .L69ee7
	cmp dword ptr [rip + outfit_request_countdown], 0
	jne .L69ee7
	cmp dword ptr [rip + outfit_file_request], 0
	mov edx, dword ptr [rbp - 44]
	je .L6a11d
	jmp .L6a2f6
.L69e6a:
	lea rdi, [rip + aNeedsTheLoader]
.L69e71:
	vzeroupper
	call translate_text
	lea rdi, [rip + spawn_file_status_text]
	push -1
	pop rdx
	mov rsi, rax
	call set_spawn_status_text
	test r13b, r13b
	je .L69eb7
	cmp qword ptr [rbp - 248], 0
	lea rax, [rip + aNeedsTheLoader]
	lea rdi, [rip + aOutOfMemory]
	cmove rdi, rax
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L69eb7:
	mov rax, qword ptr [rip + saved_list_header]
	xor ecx, ecx
	mov dword ptr [rax + 4], ecx
	mov dword ptr [rip + spawn_file_delete_step], ecx
	mov dword ptr [rip + int_2f3040], ecx
	mov dword ptr [rax], ecx
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rip + spawn_file_state], eax
	mov dword ptr [rip + spawn_file_operation], ecx
	jmp .L6a2d7
.L69ee5:
	xor eax, eax
.L69ee7:
	mov edx, dword ptr [rbp - 44]
	jmp .L6a2f6
.L69eef:
	cmp byte ptr [rbp - 232], 0
	mov rax, qword ptr [rip + spawn_queue_state]
	je .L6a178
	and dword ptr [rax], 0
	jmp .L69771
.L69f0b:
	mov dword ptr [rbp - 224], 4294967236
	push -60
	pop r15
.L69f19:
	mov r12, qword ptr [rip + spawn_file_list_data]
	mov r13d, dword ptr [rbp - 44]
	lea rdi, [rip + aCxmlOpDKindDRe]
	mov esi, r14d
	mov edx, ebx
	mov ecx, r15d
	xor eax, eax
	mov r8d, dword ptr [r12 + 4]
	mov r9d, dword ptr [r12 + 8]
	call write_log_line
	test r15d, r15d
	jne .L69fb1
	cmp r14d, 14
	jne .L69fb1
	cmp ebx, 1
	jne .L6a129
	mov eax, dword ptr [rip + spawn_file_menu_generation]
	cmp eax, dword ptr [rip + menu_page_open_count]
	jne .L6a43b
	cmp dword ptr [rip + is_menu_open], 0
	je .L6a43b
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 245
	jne .L6a43b
	mov eax, dword ptr [rip + spawn_file_page_id]
	mov ecx, 1036
	bextr ecx, r13d, ecx
	cmp eax, ecx
	jne .L6a43b
	mov eax, dword ptr [rip + spawn_file_state]
	cmp eax, 1
	setne al
	jmp .L6a12b
.L69fb1:
	test r15d, r15d
	je .L6a20b
	cmp r15d, -17
	lea rax, [rip + aNameAlreadyInU]
	lea rcx, [rip + aRenameFailedRe]
	mov r13d, r15d
	lea rdx, [rip + aLoaderUpdateNe_1]
	lea rdi, [rip + aFileError]
	cmove rcx, rax
	neg r13d
	cmp r15d, -22
	cmove rdi, rdx
	push -1
	pop rax
	cmove r13d, eax
	cmp r14d, 19
	cmove rdi, rcx
	cmove r13d, eax
	call translate_text
	lea rdi, [rip + spawn_file_status_text]
	mov rsi, rax
	mov edx, r13d
	mov r12, rax
	call set_spawn_status_text
	cmp r14d, 13
	je .L6a025
	cmp r15d, -3
	jne .L6a03a
.L6a025:
	xor eax, eax
	cmp r14d, 13
	mov dword ptr [rip + spawn_file_progress_count], eax
	cmove eax, ebx
	mov dword ptr [rip + spawn_file_state], eax
.L6a03a:
	mov ecx, dword ptr [rbp - 44]
	mov eax, r14d
	xor ebx, 3
	xor eax, 14
	or ebx, eax
	and ecx, 61440
	or ecx, ebx
	jne .L6a2b5
	mov rax, qword ptr [rip + saved_list_header]
	xor ecx, ecx
	mov dword ptr [rax], ecx
	mov dword ptr [rip + spawn_file_delete_step], ecx
	jmp .L6a2c5
.L6a06c:
	cmp dword ptr [rip + is_garage_spawn_pending], 0
	setne cl
	cmp dword ptr [rip + garage_spawn_kind], 10
	sete al
	and al, cl
	jmp .L6a2f6
.L6a087:
	cmp r8d, 4
	jl .L6a2ec
	mov rax, qword ptr [rip + spawn_queue_state]
	cmp dword ptr [rax], 0
	mov al, 1
	jne .L6a2f6
	cmp dword ptr [rip + is_garage_spawn_pending], 0
	jne .L6a2f6
	cmp dword ptr [rip + data_2d152c], 0
	jne .L6a2f6
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .L6a2f6
	cmp dword ptr [rip + model_change_stage], 0
	jne .L6a2f6
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .L6a2f6
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .L6a2f6
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	jne .L6a2f6
	cmp dword ptr [rip + soft_swap_wait_stage], 0
	jne .L6a2f6
	mov ecx, dword ptr [rip + outfit_request_countdown]
	or ecx, dword ptr [rip + outfit_apply_stage]
	jne .L6a2f6
.L6a11d:
	cmp dword ptr [rip + menu_command_code], 0
	jmp .L6a2f3
.L6a129:
	xor eax, eax
.L6a12b:
	cmp ebx, 1
	setne cl
	test r13w, 61440
	setne dl
	or dl, al
	or dl, cl
	test dl, 1
	je .L6a3d1
	test al, al
	jne .L6a43b
	cmp ebx, 1
	je .L6a3ff
	jmp .L6a406
.L6a15d:
	mov r13d, dword ptr [rbp - 44]
.L6a161:
	mov dword ptr [rax], 2
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + 1280], ecx
	jmp .L69771
.L6a178:
	mov rcx, qword ptr [rax + 1288]
	mov r15d, r14d
	test rcx, rcx
	je .L6a193
	cmp dword ptr [rcx + 36], 0
	jne .L6a193
	mov dword ptr [rcx], 0
.L6a193:
	mov esi, dword ptr [rax + 4]
	mov r14d, dword ptr [rbp - 112]
	cmp esi, 5
	jne .L6a1c9
	test byte ptr [r9 + 19756], 1
	je .L6a1c9
	mov dword ptr [rip + is_protection_detail_enabled], 1
	mov eax, dword ptr [r9 + 19764]
	cmp eax, 100
	push 100
	pop rcx
	cmovb ecx, eax
	mov dword ptr [rip + protection_target_player], ecx
.L6a1c9:
	mov r8d, dword ptr [r9 + 19760]
	lea rdi, [rip + aSxKindDLoadedD]
	mov edx, r14d
	mov ecx, r15d
	xor eax, eax
	mov rbx, r9
	vzeroupper
	call write_log_line
	test r15d, r15d
	je .L6a465
	lea rdi, [rip + aSpawnedSomeLef]
	jmp .L6a47e
.L6a1ff:
	lea rdi, [rip + aOutOfMemory]
	jmp .L69e71
.L6a20b:
	cmp r13b, 19
	je .L6a222
	movzx eax, r13b
	cmp eax, 15
	jne .L6a22a
	test r13w, 61440
	jne .L6a22a
.L6a222:
	push 3
	pop rdi
	call play_ui_sound
.L6a22a:
	mov eax, dword ptr [r12 + 4]
	xor ecx, ecx
	cmp eax, 201
	cmovb ecx, eax
	mov dword ptr [rip + spawn_file_progress_count], ecx
	mov eax, dword ptr [r12 + 12]
	mov dword ptr [rip + spawn_file_total_count], eax
	mov dword ptr [rip + spawn_file_state], ebx
	mov rax, qword ptr [rip + spawn_file_list_data]
	cmp byte ptr [rax + 48], 0
	je .L6a27f
	cmp dword ptr [rip + int_2f3040], 0
	jne .L6a27f
	cmp dword ptr [rip + int_2e0e14], 0
	jne .L6a27f
	add rax, 48
	vmovups ymm0, ymmword ptr [rax]
	vmovups ymmword ptr [rip + teleport_selected_entry_data], ymm0
.L6a27f:
	cmp dword ptr [r12 + 8], 0
	lea rax, [rip + aFiles]
	lea rdi, [rip + aFilesBadOnesLo]
	cmove rdi, rax
	vzeroupper
	call translate_text
	mov edx, dword ptr [r12 + 12]
	lea rdi, [rip + spawn_file_status_text]
	mov rsi, rax
	call set_spawn_status_text
	jmp .L6a2cd
.L6a2b5:
	mov dword ptr [rip + spawn_file_delete_step], 0
	cmp r14d, 13
	je .L6a2cd
.L6a2c5:
	mov rdi, r12
.L6a2c8:
	call show_refusal_message
.L6a2cd:
	mov dword ptr [rip + spawn_file_load_step], 0
.L6a2d7:
	add rsp, 312
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L6a2ec:
	cmp dword ptr [rip + outfit_file_request], 0
.L6a2f3:
	setne al
.L6a2f6:
	mov rcx, qword ptr [rip + spawn_queue_state]
	cmp dword ptr [rcx], 0
	setne cl
	cmp edx, 4
	setge dl
	test cl, dl
	jne .L6a2d7
	mov r15d, dword ptr [rbp - 44]
	test r15d, r15d
	je .L6a321
	mov ecx, dword ptr [rip + spawn_file_state]
	cmp ecx, r15d
	jne .L6a355
.L6a321:
	test r12d, r12d
	je .L6a377
	shl r12d, 16
	xor eax, eax
	add r12d, 4294902542
	mov dword ptr [rbp - 44], r12d
	lock
	cmpxchg dword ptr [rip + spawn_file_load_step], r12d
	jne .L6a2d7
	mov rax, qword ptr [rip + saved_list_header]
	mov dword ptr [rax + 4], 0
	jmp .L69b69
.L6a355:
	shl r15d, 8
	xor eax, eax
	or r15d, 13
	mov dword ptr [rbp - 44], r15d
	lock
	cmpxchg dword ptr [rip + spawn_file_load_step], r15d
	je .L69b69
	jmp .L6a2d7
.L6a377:
	test r8d, r8d
	sete cl
	or cl, al
	mov byte ptr [rbp - 72], cl
	test cl, 1
	je .L6a4f0
	test r8d, r8d
	je .L6a6c6
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + int_2f3054]
	cmp eax, 301
	jb .L6a6d1
	lea rdi, [rip + aBusyFor10SSave]
	mov dword ptr [rip + int_2f3040], 0
.L6a3bc:
	vzeroupper
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L6a2d7
.L6a3d1:
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 208]
	call get_player_position
	test eax, eax
	je .L6a43b
	lea rsi, [rip + spawn_file_tracked_entity]
	lea rdi, [rbp - 176]
	call are_handles_equal_1bfc0d
	test eax, eax
	je .L6a43b
.L6a3ff:
	mov byte ptr [rip + spooner_data_2fff1d], 0
.L6a406:
	mov eax, 1036
	mov edi, ebx
	bextr esi, r13d, eax
	call load_spawn_file_step
	test eax, eax
	je .L6a2cd
	cmp eax, 2
	je .L6a2d7
	mov eax, dword ptr [rbp - 44]
	add eax, 16777216
	mov dword ptr [rip + spawn_file_load_step], eax
	jmp .L6a2d7
.L6a43b:
	lea rdi, [rip + aPageOrPlayerCh]
	jmp .L69b44
.L6a447:
	push 2
	pop rax
	mov ecx, dword ptr [rip + spawn_file_chosen_slot]
	mov dword ptr [rip + int_2f3044], ecx
	mov dword ptr [rip + spooner_action_cooldown], 10
	jmp .L69824
.L6a465:
	cmp dword ptr [rbx + 19760], 0
	lea rax, [rip + aSpawned]
	lea rdi, [rip + aSpawnedSomeLef]
	cmove rdi, rax
.L6a47e:
	call translate_text
	lea rdi, [rip + spawn_file_status_text]
	mov rsi, rax
	mov edx, r14d
	call set_spawn_status_text
	test r14d, r14d
	je .L6a4a4
	push 3
	pop rdi
	call play_ui_sound
	jmp .L6a4b8
.L6a4a4:
	lea rdi, [rip + aNothingFromThe]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L6a4b8:
	mov rax, qword ptr [rip + spawn_queue_state]
	cmp dword ptr [rax], 3
	je .L6a4ca
	mov dword ptr [rax], 2
.L6a4ca:
	and dword ptr [rax + 1272], 0
	and qword ptr [rax + 1264], 0
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + 1280], ecx
	inc dword ptr [rip + game_native_call_count]
	jmp .L69771
.L6a4f0:
	mov ecx, r8d
	xor eax, eax
	shl ecx, 8
	or ecx, 15
	mov dword ptr [rbp - 44], ecx
	lock
	cmpxchg dword ptr [rip + spawn_file_load_step], ecx
	jne .L6a2d7
	mov dword ptr [rip + int_2f3040], 0
	cmp r8d, 1
	mov r13, qword ptr [rip + spawn_file_list_data]
	push 31
	pop rax
	push 10
	pop r14
	cmove r14d, eax
.L6a52c:
	vxorps xmm0, xmm0, xmm0
	mov dl, byte ptr [rbp - 72]
	cmp r8d, 1
	lea rdi, [r13 + 16]
	movsxd r12, r14d
	mov dword ptr [rbp - 56], r8d
	mov qword ptr [rbp - 64], r13
	vmovups ymmword ptr [r13 + 72], ymm0
	vmovups ymmword ptr [r13 + 48], ymm0
	vmovups ymmword ptr [r13 + 16], ymm0
	mov byte ptr [r13 + 99], r8b
	sete al
	vmovaps xmm0, xmmword ptr [rip + teleport_selected_entry_data]
	and al, dl
	cmp r14d, 30
	setb cl
	and cl, al
	vmovups xmmword ptr [r13 + 48], xmm0
	vmovups xmm0, xmmword ptr [rip + spooner_data_2e0eaf]
	vmovups xmmword ptr [r13 + 63], xmm0
	cmp cl, 1
	jne .L6a6f4
	mov ecx, r14d
	mov rax, qword ptr [rip + outfit_config_data]
	imul rcx, rcx, 24
	cmp byte ptr [rax + rcx + 2352], 0
	je .L6a6fd
	lea rcx, [rax + rcx + 2352]
	inc r14d
	mov rdx, qword ptr [rcx + 16]
	mov qword ptr [rdi + 16], rdx
	vmovups xmm0, xmmword ptr [rcx]
	vmovups xmmword ptr [rdi], xmm0
	mov dword ptr [rip + spawn_file_slot_cursor], r14d
	jmp .L6aa3e
.L6a5d2:
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 208]
	vzeroupper
	call get_player_position
	test eax, eax
	je .L69cad
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vmovaps xmmword ptr [rip + spawn_file_tracked_entity], xmm0
.L6a600:
	mov eax, dword ptr [rip + spawn_file_state]
	cmp eax, ebx
	jne .L6a6a5
	and r13d, r15d
	cmp r13d, dword ptr [rip + spawn_file_progress_count]
	jae .L6a6a5
	mov ecx, r13d
	mov rax, qword ptr [rip + spawn_file_list_data]
	imul rcx, rcx, 88
	vmovups ymm0, ymmword ptr [rax + rcx + 2152]
	vmovups ymm1, ymmword ptr [rax + rcx + 2184]
	vmovups ymm2, ymmword ptr [rax + rcx + 2208]
	vmovups ymmword ptr [rax + 72], ymm2
	vmovups ymmword ptr [rax + 48], ymm1
	vmovups ymmword ptr [rax + 16], ymm0
.L6a656:
	mov rcx, qword ptr [rip + spawn_file_list_data]
	mov eax, ebx
	xor eax, 3
	or r12d, eax
	jne .L6a672
	and r15d, 65280
	mov dword ptr [rcx + 100], r15d
.L6a672:
	mov rsi, qword ptr [rbp - 248]
	cmp ebx, 4
	mov eax, 35176
	mov r8d, 19752
	lea rdi, [rip + spooner_data_2ffee8]
	mov edx, r14d
	cmovae r8d, eax
	xor r9d, r9d
	vzeroupper
	call send_loader_file_request
	jmp .L6a2d7
.L6a6a5:
	xor ebx, 3
	or r12d, ebx
	jne .L6a6ba
	mov rax, qword ptr [rip + saved_list_header]
	mov dword ptr [rax], 0
.L6a6ba:
	lea rdi, [rip + aTheFileListCha]
	jmp .L69cb4
.L6a6c6:
	xor esi, 3
	or esi, ebx
	je .L6a838
.L6a6d1:
	test ebx, ebx
	je .L6a2d7
	cmp ebx, 1
	jne .L6a8d4
	cmp dword ptr [rip + outfit_file_request], 0
	jne .L6a2d7
	jmp .L6a902
.L6a6f4:
	test dl, 1
	je .L6a957
.L6a6fd:
	cmp r8d, 1
	lea rax, [rip + aOutfitSlot]
	lea rsi, [rip + aGarageSlot]
	cmove rsi, rax
	vzeroupper
	call append_string
	imul ecx, dword ptr [rip + garage_last_io_kind], 10
	xor edx, edx
	cmp dword ptr [rbp - 56], 2
	mov rdi, rax
	lea ebx, [r14 + 1]
	cmove edx, ecx
	lea esi, [rdx + r14 + 1]
	call append_number
	mov r8d, dword ptr [rbp - 56]
	mov dword ptr [rip + spawn_file_slot_cursor], ebx
	cmp r8d, 1
	je .L6a98d
	cmp r8d, 2
	jne .L6ab21
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 176], ymm0
.L6a766:
	imul r12, r12, 1016
	mov rcx, qword ptr [rip + garage_file_buffer]
	mov rax, qword ptr [rip + garage_file_io_request]
	cmp r14d, 10
	mov r15, r14
	mov r14b, byte ptr [rbp - 72]
	lea rdx, [rcx + r12 + 16]
	cmove rdx, rax
	mov rsi, qword ptr [rdx]
	mov qword ptr [r13 + 80], rsi
	mov dl, byte ptr [rdx + 10]
	mov byte ptr [r13 + 98], dl
	xor r13d, r13d
.L6a7a0:
	cmp r15d, 10
	lea rcx, [rcx + r12 + 16]
	cmove rcx, rax
	movzx eax, word ptr [rcx + 8]
	cmp r13, rax
	jae .L6aab6
	cmp r13, 249
	ja .L6aab6
	mov ebx, dword ptr [rcx + 4*r13 + 16]
	test r14b, 1
	je .L6a80b
	mov edi, ebx
	vzeroupper
	call find_vehicle_model_info
	test rax, rax
	je .L6a7fc
	cmp byte ptr [rax + 25], 1
	mov r8d, dword ptr [rbp - 56]
	jne .L6a822
	mov rdi, rax
	call get_model_info_type_hash
	mov edi, eax
	call is_model_saveable
	jmp .L6a803
.L6a7fc:
	mov edi, ebx
	call is_missing_part_code
.L6a803:
	mov r8d, dword ptr [rbp - 56]
	test eax, eax
	je .L6a822
.L6a80b:
	mov rcx, qword ptr [rbp - 64]
	movzx eax, word ptr [rcx + 96]
	mov dword ptr [rcx + 8*rax + 104], ebx
	and dword ptr [rcx + 8*rax + 108], 0
	inc eax
	mov word ptr [rcx + 96], ax
.L6a822:
	mov rax, qword ptr [rip + garage_file_io_request]
	mov rcx, qword ptr [rip + garage_file_buffer]
	inc r13
	jmp .L6a7a0
.L6a838:
	mov ecx, dword ptr [rip + spawn_file_chosen_slot]
	xor eax, eax
	shl ecx, 8
	or ecx, 19
	mov dword ptr [rbp - 44], ecx
	lock
	cmpxchg dword ptr [rip + spawn_file_load_step], ecx
	jne .L6a2d7
	vmovups ymm0, ymmword ptr [rip + data_2f2fe8]
	mov rax, qword ptr [rip + spawn_file_list_data]
	mov ecx, 512
	xor esi, esi
	lea r8, [rax + 104]
	mov rdi, r8
	vmovups ymmword ptr [rax + 72], ymm0
	vmovups ymm0, ymmword ptr [rip + spawn_file_entry_record]
	vmovups ymmword ptr [rax + 48], ymm0
	vmovups ymm0, ymmword ptr [rip + spawn_file_name_text]
	vmovups ymmword ptr [rax + 16], ymm0
	xor eax, eax
	rep stosd dword ptr es:[rdi], eax
	lea rax, [rip + spawn_file_operation]
.L6a89e:
	mov rdx, rsi
	cmp rsi, 31
	je .L6a8b2
	cmp byte ptr [rdx + rax + 96], 0
	lea rsi, [rdx + 1]
	jne .L6a89e
.L6a8b2:
	lea rsi, [rip + spooner_data_2f3008]
	mov rdi, r8
	vzeroupper
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x72,0x57,0xf9,0xff
.else
	.byte 0x67,0xe8,0x3b,0x56,0xf9,0xff
.endif
	mov dword ptr [rip + spawn_file_operation], 0
	jmp .L69b69
.L6a8d4:
	cmp dword ptr [rip + garage_io_operation], 0
	jne .L6a2d7
	cmp dword ptr [rip + is_garage_file_loaded], 0
	je .L6a2d7
	vzeroupper
	call get_selected_garage_slot
	cmp eax, dword ptr [rip + garage_last_io_kind]
	jne .L6a2d7
.L6a902:
	mov esi, dword ptr [rip + spawn_file_slot_cursor]
	mov edi, ebx
	vzeroupper
	call find_next_used_slot
	test eax, eax
	js .L6acd7
	mov ecx, ebx
	xor eax, eax
	shl ecx, 8
	or ecx, 4111
	mov dword ptr [rbp - 44], ecx
	lock
	cmpxchg dword ptr [rip + spawn_file_load_step], ecx
	jne .L6a2d7
	mov r13, qword ptr [rip + spawn_file_list_data]
	mov esi, dword ptr [rip + spawn_file_slot_cursor]
	mov edi, ebx
	call find_next_used_slot
	mov r14d, eax
	mov r8d, ebx
	jmp .L6a52c
.L6a957:
	vmovups xmm0, xmmword ptr [rip + spooner_data_2f36df]
	vmovups xmmword ptr [rdi + 15], xmm0
	vmovaps xmm0, xmmword ptr [rip + block_2f36d0]
	vmovups xmmword ptr [rdi], xmm0
	cmp r8d, 1
	jne .L6aabc
	push 31
	pop rdi
	vzeroupper
	call save_player_outfit_slot
	test eax, eax
	je .L6ab15
.L6a98d:
	cmp r14d, 30
	jle .L6aa37
	mov rsi, qword ptr [rip + captured_outfit_buffer]
	mov rax, qword ptr [rsi]
	mov qword ptr [r13 + 80], rax
	mov eax, dword ptr [rsi + 12]
	mov dword ptr [r13 + 88], eax
	movzx ecx, word ptr [rsi + 10]
	add rsi, 16
	mov word ptr [r13 + 96], cx
	jmp .L6aa6d
.L6a9be:
	call poll_pending_map_load
	movzx eax, byte ptr [rbx + 67]
	mov edi, dword ptr [r12]
	mov esi, dword ptr [r12 + 4]
	mov ecx, 257
	bextr r8d, eax, ecx
	push 5
	pop rcx
	xor edx, edx
	xor r9d, r9d
	call request_animation_play
	mov eax, dword ptr [rbp - 104]
	mov ecx, 514
	inc eax
	mov dword ptr [rip + animation_target_selection], eax
	movzx eax, byte ptr [rbx + 67]
	bextr eax, eax, ecx
	inc eax
	mov dword ptr [rip + animation_play_variant], eax
	mov rax, qword ptr [rip + spawn_queue_state]
	mov dword ptr [rax + 1272], 1
.L6aa19:
	mov ecx, dword ptr [rbp - 112]
	mov dword ptr [rax + 1268], ecx
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + 1280], ecx
.L6aa2e:
	mov r13d, dword ptr [rbp - 44]
	jmp .L69771
.L6aa37:
	mov rax, qword ptr [rip + outfit_config_data]
.L6aa3e:
	shl r12, 4
	mov rcx, qword ptr [rax + r12 + 16]
	mov qword ptr [r13 + 80], rcx
	mov ecx, dword ptr [rax + r12 + 28]
	mov dword ptr [r13 + 88], ecx
	movzx ecx, word ptr [rax + r12 + 26]
	mov word ptr [r13 + 96], cx
	movzx edx, word ptr [rax + r12 + 24]
	lea rsi, [rax + 8*rdx + 3072]
.L6aa6d:
	movzx edx, cx
	lea rdi, [r13 + 104]
	shl edx, 3
	vzeroupper
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xb7,0x55,0xf9,0xff
.else
	.byte 0x67,0xe8,0x80,0x54,0xf9,0xff
.endif
.L6aa80:
	mov r8d, dword ptr [rbp - 56]
.L6aa84:
	cmp r8d, 2
	je .L69b69
	cmp word ptr [r13 + 96], 0
	jne .L69b69
.L6aa9a:
	test byte ptr [rbp - 72], 1
	je .L6ab15
	lea rdi, [rip + aAnOldSlotCanno]
	mov dword ptr [rip + spawn_file_delete_step], 0
	jmp .L69cb4
.L6aab6:
	mov r13, qword ptr [rbp - 64]
	jmp .L6aa84
.L6aabc:
	cmp r8d, 2
	jne .L6ab21
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 208]
	lea rsi, [rbp - 224]
	vmovaps xmmword ptr [rbp - 160], xmm0
	vzeroupper
	call get_player_position
	test eax, eax
	je .L6ab15
	lea rbx, [rbp - 176]
	lea rdi, [rbp - 208]
	mov rsi, rbx
	call get_ped_vehicle
	push 10
	pop rsi
	mov rdi, rbx
	call save_current_car_to_garage
	mov r8d, dword ptr [rbp - 56]
	test eax, eax
	jne .L6a766
.L6ab15:
	lea rdi, [rip + aNothingToSave]
	jmp .L69cb4
.L6ab21:
	cmp r8d, 3
	jle .L6ac6b
	mov r14, qword ptr [rip + spawn_file_list_data]
	and dword ptr [rbp - 128], 0
	and dword ptr [rbp - 256], 0
	vxorps xmm0, xmm0, xmm0
	mov ecx, 3856
	xor eax, eax
	xor r12d, r12d
	vmovaps xmmword ptr [rbp - 160], xmm0
	vmovaps xmmword ptr [rbp - 224], xmm0
	lea rdi, [r14 + 19752]
	lea rsi, [r14 + 19768]
	mov qword ptr [rbp - 88], rdi
	rep stosd dword ptr es:[rdi], eax
	lea rdi, [rbp - 208]
	vzeroupper
	call get_player_position
	test eax, eax
	je .L6b172
	lea rdi, [rbp - 208]
	lea rsi, [rbp - 176]
	call get_ped_vehicle
	cmp dword ptr [rbp - 56], 5
	jne .L6ae05
	lea rdi, [rbp - 176]
	call get_entity_from_handle
	test rax, rax
	jne .L6abdc
	cmp dword ptr [rip + selected_spooner_list], 4
	jne .L6abdc
	movsxd rax, dword ptr [rip + selected_spooner_index]
	lea rcx, [rip + spawned_ped_handles]
	shl rax, 4
	vmovaps xmm0, xmmword ptr [rax + rcx]
	vmovaps xmmword ptr [rbp - 176], xmm0
.L6abdc:
	lea rbx, [rbp - 176]
	lea rsi, [rbp - 256]
	mov rdi, rbx
	call find_tracked_entity_slot
	xor r12d, r12d
	mov edi, 0
	test eax, eax
	js .L6ac04
	mov edi, dword ptr [rbp - 256]
.L6ac04:
	push 2
	pop rcx
	lea r9, [rbp - 128]
	mov esi, eax
	mov rdx, rbx
	xor r8d, r8d
	call add_entity_to_map_save
	mov r13, qword ptr [rbp - 64]
	test eax, eax
	jne .L6b172
	mov byte ptr [r14 + 19850], -1
	and byte ptr [r14 + 19847], -81
	xor eax, eax
	cmp dword ptr [rip + is_protection_detail_enabled], 0
	setne al
	mov dword ptr [r14 + 19756], eax
	cmp dword ptr [rip + protection_target_player], 0
	js .L6ada5
	mov eax, dword ptr [rip + protection_target_player]
	cmp eax, 100
	jle .L6ada9
	push 100
	pop rax
	jmp .L6adaf
.L6ac6b:
	mov rbx, qword ptr [rip + outfit_config_data]
	xor r12d, r12d
.L6ac75:
	cmp r12, 230
	je .L6ad17
	movzx eax, word ptr [r13 + 96]
	mov rdi, qword ptr [rbx + 8*r12 + 512]
	test rdi, rdi
	je .L6ad1c
	cmp ax, 255
	jae .L6ad1c
	vzeroupper
	call is_model_allowed
	test eax, eax
	jne .L6acce
	movzx ecx, word ptr [r13 + 96]
	mov rax, qword ptr [rbx + 8*r12 + 512]
	mov edx, ecx
	mov dword ptr [r13 + 8*rcx + 104], eax
	shr rax, 32
	inc edx
	mov word ptr [r13 + 96], dx
	mov dword ptr [r13 + 8*rcx + 108], eax
.L6acce:
	mov r8d, dword ptr [rbp - 56]
	inc r12
	jmp .L6ac75
.L6acd7:
	mov dword ptr [rip + spawn_file_delete_step], 0
	cmp dword ptr [rip + spawn_file_slot_cursor], 0
	jne .L6a2d7
	lea rbx, [rip + aNoSlotsSaved]
	mov rdi, rbx
	call translate_text
	lea rdi, [rip + spawn_file_status_text]
	push -1
	pop rdx
	mov rsi, rax
	call set_spawn_status_text
	mov rdi, rbx
	jmp .L6a3bc
.L6ad17:
	movzx eax, word ptr [r13 + 96]
.L6ad1c:
	mov r14, qword ptr [rip + favorite_vehicle_list]
	xor ebx, ebx
	lea r12, [r14 + 16]
.L6ad29:
	cmp ax, 254
	ja .L6aa84
	xor edi, edi
	mov esi, ebx
	vzeroupper
	call find_nth_saved_item
	test eax, eax
	js .L6ad72
	mov eax, eax
	movzx edx, word ptr [r13 + 96]
	mov r8d, dword ptr [rbp - 56]
	inc ebx
	shl rax, 5
	mov ecx, dword ptr [r12 + rax]
	mov dword ptr [r13 + 8*rdx + 104], ecx
	mov ecx, dword ptr [r14 + rax + 20]
	mov eax, edx
	inc eax
	mov word ptr [r13 + 96], ax
	mov dword ptr [r13 + 8*rdx + 108], ecx
	jmp .L6ad29
.L6ad72:
	cmp word ptr [r13 + 96], 0
	mov r8d, dword ptr [rbp - 56]
	jne .L6aa84
	lea rdi, [rip + aNoFavoritesYet]
	call translate_text
	lea rdi, [rip + spawn_file_status_text]
	push -1
	pop rdx
	mov rsi, rax
	call set_spawn_status_text
	jmp .L6aa80
.L6ada5:
	xor eax, eax
	jmp .L6adaf
.L6ada9:
	mov eax, dword ptr [rip + protection_target_player]
.L6adaf:
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 224]
	mov dword ptr [r14 + 19764], eax
	call get_vehicle_trailer
	test eax, eax
	je .L6ae05
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 128]
	call save_selected_entity
	test eax, eax
	js .L6b16b
	mov eax, eax
	lea rcx, [r14 + 19784]
	imul rax, rax, 96
	mov byte ptr [rcx + rax + 66], 0
	mov dl, byte ptr [rcx + rax + 63]
	and dl, -113
	or dl, 32
	mov byte ptr [rcx + rax + 63], dl
.L6ae05:
	lea rbx, [rip + spawned_ped_handles]
	xor r12d, r12d
	lea r15, [rbp - 128]
	lea r13, [rbp - 224]
.L6ae1a:
	mov eax, dword ptr [rbp - 56]
	cmp r12, 8
	je .L6ae74
	cmp eax, 4
	je .L6ae44
	push 4
	pop rdi
	mov esi, r12d
	mov rdx, rbx
	lea rcx, [rbp - 176]
	mov r8, r13
	call is_attached_to_listed_entity
	test eax, eax
	je .L6ae6b
.L6ae44:
	mov rdi, rbx
	call get_entity_from_handle
	mov rdi, rax
	call is_entity_vehicle
	test eax, eax
	je .L6ae6b
	mov rdi, rbx
	mov rsi, r15
	call save_selected_entity
	test eax, eax
	js .L6b16b
.L6ae6b:
	inc r12
	add rbx, 16
	jmp .L6ae1a
.L6ae74:
	add r14, 19784
	cmp eax, 4
	jne .L6aeec
	mov r13d, 35176
	xor r12d, r12d
	lea rbx, [rbp - 272]
	lea r15, [rbp - 128]
.L6ae94:
	mov rax, qword ptr [rbp - 88]
	mov eax, dword ptr [rax]
	cmp r12, rax
	jae .L6aeec
	mov rdi, qword ptr [rip + spawn_file_list_data]
	mov rsi, rbx
	add rdi, r13
	call get_vehicle_trailer
	test eax, eax
	je .L6aee3
	mov rdi, rbx
	mov rsi, r15
	call save_selected_entity
	test eax, eax
	js .L6b16b
	mov eax, eax
	imul rax, rax, 96
	mov byte ptr [r14 + rax + 66], r12b
	mov cl, byte ptr [r14 + rax + 63]
	and cl, -113
	or cl, 32
	mov byte ptr [r14 + rax + 63], cl
.L6aee3:
	inc r12
	add r13, 16
	jmp .L6ae94
.L6aeec:
	mov qword ptr [rbp - 232], r14
	xor r14d, r14d
	push 1
	pop r15
	xor ebx, ebx
	mov qword ptr [rbp - 96], 0
.L6af04:
	cmp r14, 32
	je .L6af80
	mov r13, qword ptr [rip + spawned_entity_handles]
	lea r12, [r13 + rbx]
	mov rdi, r12
	call is_in_spawned_list
	test eax, eax
	jne .L6af72
	cmp dword ptr [rbp - 56], 4
	je .L6af4f
	mov edi, r15d
	mov esi, r14d
	mov rdx, r12
	lea rcx, [rbp - 176]
	lea r8, [rbp - 224]
	call is_attached_to_listed_entity
	test eax, eax
	je .L6af72
	mov r13, qword ptr [rip + spawned_entity_handles]
.L6af4f:
	mov r8, qword ptr [rip + spooner_catalog_items]
	add r8, qword ptr [rbp - 96]
	add r13, rbx
	mov edi, r15d
	mov esi, r14d
	mov rdx, r13
	push 3
	pop rcx
	lea r9, [rbp - 128]
	call add_entity_to_map_save
.L6af72:
	add qword ptr [rbp - 96], 40
	inc r14
	add rbx, 16
	jmp .L6af04
.L6af80:
	lea r14, [rip + spawned_ped_slot_ids]
	xor ebx, ebx
	push 2
	pop r15
	mov esi, dword ptr [rbp - 56]
	xor r12d, r12d
.L6af93:
	cmp rbx, 32
	je .L6b018
	mov eax, dword ptr [rip + spawned_ped_first_mask]
	bt eax, ebx
	jb .L6b008
	cmp esi, 4
	je .L6afd2
	mov rdx, qword ptr [rip + bodyguard_handles]
	mov edi, r15d
	mov esi, ebx
	lea rcx, [rbp - 176]
	lea r8, [rbp - 224]
	add rdx, r12
	call is_attached_to_listed_entity
	mov esi, dword ptr [rbp - 56]
	test eax, eax
	je .L6b008
.L6afd2:
	mov r13, qword ptr [rip + bodyguard_handles]
	movsx edi, word ptr [r14]
	add r13, r12
	test edi, edi
	js .L6afee
	call get_catalog_entry_name
	mov r8, rax
	jmp .L6aff1
.L6afee:
	xor r8d, r8d
.L6aff1:
	mov esi, ebx
	mov edi, r15d
	mov rdx, r13
	push 1
	pop rcx
	lea r9, [rbp - 128]
	call add_entity_to_map_save
	mov esi, dword ptr [rbp - 56]
.L6b008:
	inc rbx
	add r12, 16
	add r14, 2
	jmp .L6af93
.L6b018:
	xor ebx, ebx
.L6b01a:
	mov rax, qword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 232]
	mov r12d, dword ptr [rax]
	cmp rbx, r12
	jae .L6b13d
	imul r12, rbx, 96
	mov r13, qword ptr [rip + spawn_file_list_data]
	cmp esi, 4
	jne .L6b074
	mov al, byte ptr [r14 + r12 + 63]
	and al, 64
	je .L6b074
	mov rax, rbx
	lea rsi, [rbp - 128]
	shl rax, 4
	lea rdi, [r13 + rax + 36328]
	call save_selected_entity
	test eax, eax
	js .L6b16b
	mov r13, qword ptr [rip + spawn_file_list_data]
	mov esi, dword ptr [rbp - 56]
.L6b074:
	add r12, r14
	mov rax, rbx
	xor r14d, r14d
	mov r15, r12
	mov r12b, byte ptr [r12 + 66]
	shl rax, 4
	mov qword ptr [rbp - 80], rax
	lea rax, [r13 + rax + 36328]
	add r13, 35176
	mov qword ptr [rbp - 96], rax
	mov qword ptr [rbp - 104], r13
.L6b0a4:
	cmp r12b, -3
	jne .L6b135
	mov rax, qword ptr [rbp - 88]
	mov eax, dword ptr [rax]
	cmp r14, rax
	jae .L6b0e4
	mov r12b, -3
	cmp rbx, r14
	je .L6b0db
	mov rsi, qword ptr [rbp - 96]
	mov rdi, r13
	call is_same_handle
	mov esi, dword ptr [rbp - 56]
	test eax, eax
	je .L6b0db
	mov r12d, r14d
	mov byte ptr [r15 + 66], r14b
.L6b0db:
	inc r14
	add r13, 16
	jmp .L6b0a4
.L6b0e4:
	mov r14, qword ptr [rbp - 104]
	add r14, qword ptr [rbp - 80]
	and dword ptr [rbp - 272], 0
	lea rsi, [rbp - 272]
	mov rdi, r14
	call find_tracked_entity_slot
	test eax, eax
	js .L6b12d
	mov edi, dword ptr [rbp - 272]
	mov esi, eax
	mov rdx, r14
	xor ecx, ecx
	call get_spawned_entity_state
	mov esi, dword ptr [rbp - 56]
	cmp esi, 5
	je .L6b16b
	test rax, rax
	je .L6b135
	cmp byte ptr [rax + 62], 4
	jne .L6b135
	jmp .L6b16b
.L6b12d:
	mov esi, dword ptr [rbp - 56]
	cmp esi, 5
	je .L6b16b
.L6b135:
	inc rbx
	jmp .L6b01a
.L6b13d:
	mov rdi, qword ptr [rbp - 88]
	call validate_saved_attachment_tree
	test eax, eax
	je .L6b16b
	mov ecx, dword ptr [rbp - 128]
	mov esi, dword ptr [rbp - 56]
	lea rdi, [rip + aSxSaveKindDDEn]
	mov edx, r12d
	xor eax, eax
	call write_log_line
	mov rax, qword ptr [rbp - 88]
	movzx r12d, word ptr [rax]
	jmp .L6b16e
.L6b16b:
	xor r12d, r12d
.L6b16e:
	mov r13, qword ptr [rbp - 64]
.L6b172:
	cmp dword ptr [rbp - 56], 5
	mov word ptr [r13 + 96], r12w
	jne .L6b199
	test r12d, r12d
	je .L6b199
	mov rax, qword ptr [rip + spawn_file_list_data]
	mov rax, qword ptr [rax + 19784]
	mov qword ptr [r13 + 80], rax
	jmp .L69b69
.L6b199:
	and qword ptr [r13 + 80], 0
	test r12d, r12d
	jne .L69b69
	jmp .L6aa9a
.L6b1ac:
	mov dword ptr [rip + kept_look_state], 1
	mov dword ptr [rip + data_2d1654], 31
	push 1
	pop rax
	mov dword ptr [rbp - 112], eax
	mov rax, qword ptr [rip + spawn_queue_state]
	jmp .L6aa19
	.size update_spooner_xml_maps, . - update_spooner_xml_maps
.endif

// Runs the object spooner with free camera, placing, attaching and favourites.
.ifndef FROM_C_update_spooner_mode
	.section .text.update_spooner_mode,"ax",@progbits
	.globl update_spooner_mode
	.type update_spooner_mode,@function
update_spooner_mode:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1272
	xor r15d, r15d
	push 40
	pop r12
.L6ef58:
	xor eax, eax
	sub r12d, 1
	jb .L6efc4
	mov ebx, r15d
	sub ebx, 32
	setae al
	cmovb ebx, r15d
	lea r14d, [rax + 2*rax + 1]
	mov esi, ebx
	mov edi, r14d
	call is_tracked_slot_used
	test eax, eax
	je .L6efbf
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L6ef9e
	xor edx, edx
	cmp r15d, 32
	mov edi, r14d
	mov esi, ebx
	setb dl
	call give_back_tracked_entity
	jmp .L6efbf
.L6ef9e:
	mov edi, r14d
	mov esi, ebx
	call get_tracked_entity_slot
	mov rdi, rax
	call get_entity_from_handle
	test rax, rax
	jne .L6efbf
	mov edi, r14d
	mov esi, ebx
	call clear_tracked_slot
.L6efbf:
	inc r15d
	jmp .L6ef58
.L6efc4:
	mov rcx, qword ptr [rip + spawn_parent_table]
	xor edx, edx
.L6efcd:
	cmp rdx, 864
	je .L6eff5
	cmp dword ptr [rcx + rdx], 0
	je .L6efec
	xor esi, esi
	cmp dword ptr [rcx + rdx + 168], 4
	sete sil
	or eax, esi
.L6efec:
	add rdx, 216
	jmp .L6efcd
.L6eff5:
	test eax, eax
	je .L6f002
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L6f019
.L6f002:
	and qword ptr [rip + spooner_long_2ed538], 0
	and qword ptr [rip + last_aimed_entity], 0
	and dword ptr [rip + spooner_property_index], 0
.L6f019:
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L6f038
	xor edi, edi
	call check_picked_up_entity_records
	and qword ptr [rip + undo_history_position], 0
	and dword ptr [rip + undo_history_count], 0
.L6f038:
	xor r15d, r15d
	xor r12d, r12d
.L6f03e:
	cmp r12, 1024
	je .L6f106
	mov rbx, qword ptr [rip + entity_extra_value_table]
	cmp dword ptr [rbx + r12 + 24], 0
	je .L6f0b3
	add rbx, r12
	mov rdi, rbx
	vzeroupper
	call get_entity_from_handle
	mov rbx, qword ptr [rip + entity_extra_value_table]
	test rax, rax
	je .L6f0b3
	cmp dword ptr [rip + integrity_block_frame], 0
	mov r14, rax
	je .L6f0ca
.L6f080:
	vmovss xmm0, dword ptr [rbx + r12 + 16]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L6f093
	jnp .L6f0b3
.L6f093:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	lea rsi, [rbx + r12 + 16]
	mov rdi, r14
	call set_entity_physics_scale
	test eax, eax
	je .L6f0bd
	mov rbx, qword ptr [rip + entity_extra_value_table]
.L6f0b3:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + r12], ymm0
.L6f0bd:
	add r12, 32
	add r15, 16
	jmp .L6f03e
.L6f0ca:
	mov rsi, qword ptr [rip + bodyguard_handles]
	lea rdi, [rbx + r12]
	add rsi, r15
	call is_same_handle
	test eax, eax
	je .L6f080
	mov eax, dword ptr [rbx + r12 + 24]
	cmp eax, 100
	je .L6f080
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	lea rsi, [rbx + r12 + 16]
	mov rdi, r14
	call set_entity_physics_scale
	jmp .L6f0bd
.L6f106:
	mov r15d, dword ptr [rip + spooner_camera_switch_state]
	test r15d, r15d
	je .L6f266
	cmp r15d, 4
	je .L6f1c8
	cmp r15d, 2
	jne .L6f1ff
	mov edi, dword ptr [rip + scale_target_ring_position]
	cmp edi, dword ptr [rip + spooner_saved_view_value]
	je .L6f1ff
	cmp dword ptr [rip + int_2ed400], 0
	jne .L6f1ff
	mov eax, dword ptr [rip + scaled_bodyguard_mask]
	dec edi
	and edi, 31
	bt eax, edi
	jb .L6f1ff
	shl edi, 4
	add rdi, qword ptr [rip + bodyguard_handles]
	xor r13d, r13d
.L6f16a:
	test rdi, rdi
	je .L6f1ff
	vzeroupper
	call change_selected_entity
	and dword ptr [rip + spooner_camera_switch_state], 0
	test r13b, r13b
	je .L6f266
	mov rax, qword ptr [rip + spooner_pending_entity]
	mov rcx, qword ptr [rip + spooner_data_2ed920]
	and dword ptr [rip + int_2e34b0], 0
	and dword ptr [rip + int_2e34b4], 0
	mov qword ptr [rip + current_vehicle_handle], rax
	mov qword ptr [rip + data_2e3488], rcx
	mov qword ptr [rip + follow_target_handle], rax
	mov qword ptr [rip + long_2e34a8], rcx
	jmp .L6f266
.L6f1c8:
	mov rax, qword ptr [rip + data_2e3488]
	or rax, qword ptr [rip + current_vehicle_handle]
	je .L6f1ff
	lea rdi, [rip + current_vehicle_handle]
	lea rsi, [rip + spooner_pending_entity]
	vzeroupper
	call is_same_handle
	test eax, eax
	jne .L6f1ff
	call is_vehicle_spawn_pending
	test eax, eax
	je .L72cc6
.L6f1ff:
	cmp r15d, 2
	jne .L6f225
	cmp dword ptr [rip + int_2ed400], 0
	jne .L6f225
	mov eax, dword ptr [rip + scale_target_ring_position]
	cmp eax, dword ptr [rip + spooner_saved_view_value]
	jne .L6f225
	and dword ptr [rip + spooner_camera_switch_state], 0
	jmp .L6f266
.L6f225:
	mov ebx, dword ptr [rip + menu_frame_counter]
	sub ebx, dword ptr [rip + spooner_int_2ed90c]
	mov edi, 300
	vzeroupper
	call scale_by_frame_rate
	cmp ebx, eax
	ja .L6f24b
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L6f266
.L6f24b:
	and dword ptr [rip + spooner_camera_switch_state], 0
	lea rdi, [rip + aTheGameNeverCr]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L6f266:
	vzeroupper
	call finish_held_edit
	mov dword ptr [rbp - 112], 0
	cmp dword ptr [rip + is_spooner_mode_on], 0
	je .L6f28a
	cmp dword ptr [rip + integrity_block_frame], 0
	sete al
	jmp .L6f28c
.L6f28a:
	xor eax, eax
.L6f28c:
	mov ebx, dword ptr [GAME_EAB6FE8]
	mov r12d, dword ptr [rip + is_menu_open]
	test r12d, r12d
	jne .L6f2a8
	mov ecx, dword ptr [rip + spooner_pad_button_bits]
	mov dword ptr [rbp - 112], ecx
.L6f2a8:
	xor r15d, r15d
	xchg qword ptr [rip + spooner_pending_input_bits], r15
	xor ecx, ecx
	lea rdx, [rip + data_2ed8c0]
.L6f2bb:
	cmp rcx, 48
	je .L6f2d3
	xor esi, esi
	xchg dword ptr [rcx + rdx], esi
	mov dword ptr [rbp + rcx - 784], esi
	add rcx, 4
	jmp .L6f2bb
.L6f2d3:
	mov cl, byte ptr [rip + spooner_byte_2cad79]
	test cl, cl
	sete dl
	test al, dl
	je .L6f356
	cmp dword ptr [rip + is_spooner_camera_active], 0
	lea rax, [rip + aTurnedOn]
	lea rsi, [rip + aWasOn]
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + aSpmOnFreeCamS]
	sete byte ptr [rip + is_spooner_first_setup]
	mov dword ptr [rip + is_spooner_camera_active], 1
	cmove rsi, rax
	xor eax, eax
	inc dword ptr [rip + game_native_call_count]
	mov byte ptr [rip + spooner_byte_2cad7c], al
	mov byte ptr [rip + spooner_byte_2cad7a], al
	xor eax, eax
	mov dword ptr [rip + is_spooner_fast_move], 0
	mov dword ptr [rip + spooner_selected_record_index], 79
	vmovups xmmword ptr [rip + highlighted_entity_handle], xmm0
	call write_log_line
	mov r14b, 1
	jmp .L6f3de
.L6f356:
	test al, al
	je .L6f391
	cmp dword ptr [rip + is_spooner_camera_active], 0
	mov r14b, 1
	jne .L6f3de
	mov dword ptr [rip + is_spooner_mode_on], 0
	mov byte ptr [rip + is_spooner_first_setup], 0
	lea rdi, [rip + aSpmOffTheFreeC]
	xor eax, eax
	inc dword ptr [rip + game_native_call_count]
	call write_log_line
	mov cl, byte ptr [rip + spooner_byte_2cad79]
.L6f391:
	test cl, cl
	je .L6f3db
	cmp byte ptr [rip + is_spooner_first_setup], 0
	je .L6f3b7
	cmp dword ptr [rip + is_spooner_camera_active], 0
	je .L6f3b7
	mov dword ptr [rip + is_spooner_camera_active], 0
	inc dword ptr [rip + game_native_call_count]
.L6f3b7:
	lea rdi, [rip + aSpmOff]
	xor eax, eax
	mov byte ptr [rip + is_spooner_first_setup], 0
	mov dword ptr [rip + is_camera_jump_requested], 0
	xor r14d, r14d
	call write_log_line
	jmp .L6f3de
.L6f3db:
	xor r14d, r14d
.L6f3de:
	cmp ebx, 2
	mov byte ptr [rip + spooner_byte_2cad79], r14b
	setb al
	and al, r14b
	cmp al, 1
	jne .L6f413
	cmp dword ptr [rip + is_game_input_blocked], 0
	mov r14, r15
	jne .L6f40e
	test dword ptr [rip + game_blocking_state_flags], 12
	je .L6fa14
.L6f40e:
	xor r13d, r13d
	jmp .L6f419
.L6f413:
	xor r13d, r13d
	mov r14, r15
.L6f419:
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovss xmm2, dword ptr [rip + int_240850]
	xor eax, eax
.L6f42c:
	test r13b, 1
	je .L6f452
	cmp rax, 3
	jae .L6f452
	vmovss xmm0, dword ptr [rbp + 4*rax - 460]
	vandps xmm0, xmm0, xmm1
	vucomiss xmm2, xmm0
	seta r13b
	inc rax
	jmp .L6f42c
.L6f452:
	mov eax, dword ptr [rip + int_2ed690]
	and dword ptr [rip + int_2ed690], 0
	test r12d, r12d
	mov ecx, eax
	cmove ecx, r12d
	mov dword ptr [rbp - 272], ecx
	je .L6f49b
	and r14d, 288
	xor ecx, ecx
	cmp eax, 20
	vxorps xmm0, xmm0, xmm0
	sete cl
	vmovups ymmword ptr [rbp - 768], ymm0
	vmovups ymmword ptr [rbp - 784], ymm0
	shl ecx, 4
	or r14, rcx
	jmp .L6f4b2
.L6f49b:
	cmp byte ptr [rip + spooner_byte_2cad7c], 0
	je .L6f4b2
	mov byte ptr [rip + spooner_byte_2cad7a], 1
	mov byte ptr [rip + spooner_byte_2cad7c], 0
.L6f4b2:
	mov rax, qword ptr [rip + spooner_data_2e38a8]
	or rax, qword ptr [rip + edited_entity_handle]
	vmovaps xmmword ptr [rbp - 656], xmm1
	je .L6f4ef
	lea rdi, [rip + edited_entity_handle]
	vzeroupper
	call get_entity_from_handle
	mov r15, rax
	mov rax, qword ptr [rip + spooner_data_2e38a8]
	or rax, qword ptr [rip + edited_entity_handle]
	sete al
	jmp .L6f4f4
.L6f4ef:
	mov al, 1
	xor r15d, r15d
.L6f4f4:
	mov qword ptr [rbp - 64], r14
	test al, al
	jne .L6f53f
	test r15, r15
	jne .L6f53f
	cmp byte ptr [rip + spooner_byte_2cad7a], 0
	jne .L6f53f
	lea rdi, [rip + edited_entity_handle]
	mov ecx, 328
	xor eax, eax
	rep stosb byte ptr es:[rdi], al
	lea rdi, [rip + aTheObjectIsGon]
	vzeroupper
	call translate_text
	mov rdi, rax
	call set_editor_message
	lea rdi, [rip + aSpmWhatWasInTh]
	xor eax, eax
	call write_log_line
.L6f53f:
	cmp dword ptr [rip + last_edit_kind], 0
	je .L6f5e1
	lea rdi, [rip + last_edited_entity]
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L6f5c7
	mov ebx, dword ptr [rip + last_edit_slot_index]
	mov r14d, dword ptr [rip + last_edit_slot_generation]
	mov edi, ebx
	mov esi, r14d
	call get_tracked_entity_slot
	mov rdi, rax
	lea rsi, [rip + last_edited_entity]
	call is_same_handle
	test eax, eax
	je .L6f5c7
	cmp dword ptr [rip + selected_spooner_list], ebx
	jne .L6f5d0
	cmp dword ptr [rip + selected_spooner_index], r14d
	jne .L6f5d0
	cmp dword ptr [rip + is_spooner_selection_dirty], 0
	jne .L6f5e1
	lea rdi, [rip + selected_spooner_entity]
	lea rsi, [rip + last_edited_entity]
	call is_same_handle
	test eax, eax
	je .L6f5d0
	mov eax, dword ptr [rip + last_edit_kind]
	mov dword ptr [rip + aim_offset_vertical_percent], eax
.L6f5c7:
	and dword ptr [rip + last_edit_kind], 0
	jmp .L6f5e1
.L6f5d0:
	or dword ptr [rip + int_2cae64], -1
	mov edi, ebx
	mov esi, r14d
	call select_spooner_object
.L6f5e1:
	test r12d, r12d
	jne .L6f5f8
	mov eax, r13d
	xor al, 1
	test al, 1
	jne .L6f5f8
	mov r14, qword ptr [rbp - 64]
	jmp .L6f709
.L6f5f8:
	test r15, r15
	je .L6f60e
	cmp byte ptr [rip + spooner_byte_2cad7a], 0
	jne .L6f60e
	vzeroupper
	call finish_placing_entity
.L6f60e:
	mov rax, qword ptr [rip + spooner_data_2cae08]
	or rax, qword ptr [rip + selected_entity_handle]
	mov r14, qword ptr [rbp - 64]
	je .L6f6be
	lea rsi, [rbp - 1040]
	lea rdi, [rip + selected_entity_handle]
	and dword ptr [rsi], 0
	vzeroupper
	call find_tracked_entity_slot
	mov ecx, r13d
	test eax, eax
	mov ebx, eax
	sets al
	not cl
	or cl, al
	test cl, 1
	jne .L6f6a1
	mov r14d, dword ptr [rbp - 1040]
	lea r15, [rbp - 1312]
	push 1
	pop rsi
	mov rdi, r15
	mov edx, r14d
	mov ecx, ebx
	call build_undo_entry
	mov rdi, r15
	call push_undo_entry
	lea rdx, [rbp - 1272]
	mov edi, r14d
	mov esi, ebx
	call apply_entity_state
	shl ebx, 8
	or ebx, r14d
	mov r14, qword ptr [rbp - 64]
	or ebx, 196608
	mov dword ptr [rip + spooner_requested_button_bits], ebx
	jmp .L6f6b2
.L6f6a1:
	test ebx, ebx
	js .L6f6b2
	mov edi, dword ptr [rbp - 1040]
	mov esi, ebx
	call delete_tracked_slot_entity
.L6f6b2:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + selected_entity_handle], xmm0
.L6f6be:
	and qword ptr [rip + long_2ed450], 0
	and dword ptr [rip + is_collision_scale_kept], 0
	vxorps xmm0, xmm0, xmm0
	mov byte ptr [rip + is_catalog_selection_changed], 0
	vmovaps xmmword ptr [rip + edited_entity_handle], xmm0
	test r12d, r12d
	je .L6f6fc
	cmp byte ptr [rip + spooner_byte_2cad7a], 0
	je .L6f6fc
	mov byte ptr [rip + spooner_byte_2cad7a], 0
	mov byte ptr [rip + spooner_byte_2cad7c], 1
.L6f6fc:
	test r13b, 1
	je .L6f8af
	xor r15d, r15d
.L6f709:
	vmovsd xmm0, qword ptr [rbp - 472]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	mov eax, 2147483648
	xor eax, dword ptr [rbp - 464]
	vxorps xmm2, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 608], xmm1
	vmovaps xmmword ptr [rbp - 128], xmm0
	vshufps xmm1, xmm2, xmm2, 245
	vmovlps qword ptr [rbp - 240], xmm2
	vmovaps xmmword ptr [rbp - 160], xmm2
	mov dword ptr [rbp - 232], eax
	vzeroupper
	call atan2_approx
	vmovaps xmm3, xmmword ptr [rbp - 128]
	vxorps xmm2, xmm2, xmm2
	vmovss xmm4, dword ptr [rip + int_240460]
	vxorps xmm5, xmm5, xmm5
	vmovaps xmmword ptr [rbp - 1056], xmm2
	vmulps xmm1, xmm3, xmm3
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm3, xmm3
	vmovss xmm3, dword ptr [GAME_EB9961C]
	vmovaps xmmword ptr [rbp - 864], xmm2
	vmovaps xmmword ptr [rbp - 624], xmm2
	vcmpless xmm2, xmm3, dword ptr [rip + int_240764]
	vsqrtss xmm1, xmm1, xmm1
	vblendvps xmm2, xmm4, xmm3, xmm2
	vcmpltss xmm3, xmm5, xmm3
	vblendvps xmm2, xmm4, xmm2, xmm3
	vucomiss xmm1, dword ptr [rip + int_2403e8]
	jbe .L6f7dd
	vmovaps xmm3, xmmword ptr [rbp - 160]
	vbroadcastss xmm1, xmm1
	vdivps xmm1, xmm3, xmm1
	vmovlps qword ptr [rip + spooner_aim_position], xmm1
.L6f7dd:
	lea rcx, [rbp - 460]
	vmulss xmm0, xmm0, dword ptr [rip + int_240344]
	vmovss xmm1, dword ptr [rip + int_23fd88]
	mov eax, dword ptr [rcx + 8]
	mov dword ptr [rip + spooner_int_2cae40], eax
	mov rax, qword ptr [rcx]
	mov qword ptr [rip + spooner_long_2cae38], rax
	mov rax, qword ptr [rbp - 240]
	vmovss dword ptr [rbp - 160], xmm0
	mov qword ptr [rip + spooner_long_2cae44], rax
	mov eax, dword ptr [rbp - 232]
	mov dword ptr [rip + highlighted_entity_info], eax
	xor eax, eax
.L6f82b:
	cmp rax, 3
	je .L6f852
	vmovss xmm0, dword ptr [rbp + 4*rax - 240]
	vfmadd213ss xmm0, xmm1, dword ptr [rbp + 4*rax - 460]
	vmovss dword ptr [rbp + 4*rax - 1084], xmm0
	inc rax
	jmp .L6f82b
.L6f852:
	and dword ptr [rbp - 248], 0
	and dword ptr [rbp - 244], 0
	vmovaps xmmword ptr [rbp - 672], xmm2
	test r12d, r12d
	je .L6f8a2
	call is_selection_still_current
	test eax, eax
	je .L6f8cf
	mov edi, dword ptr [rip + selected_spooner_list]
	mov esi, dword ptr [rip + selected_spooner_index]
	call get_entity_record_index
	lea rsi, [rbp - 248]
	lea rdx, [rbp - 244]
	mov edi, eax
	call get_listed_entity
	mov qword ptr [rbp - 96], rax
	jmp .L6f8d7
.L6f8a2:
	mov qword ptr [rbp - 96], 0
	jmp .L6fc7d
.L6f8af:
	mov byte ptr [rip + is_ground_probe_wanted], 0
	mov dword ptr [rip + spooner_activity_flags], 0
	mov dword ptr [rip + spooner_double_buffer_index], 0
	jmp .L7387e
.L6f8cf:
	mov qword ptr [rbp - 96], 0
.L6f8d7:
	cmp dword ptr [rip + is_spooner_edit_button_down], 0
	lea rax, [rip + spooner_held_entity]
	lea rcx, [rip + selected_spooner_entity]
	lea rsi, [rbp - 1084]
	cmove rcx, rax
	xor r14d, r14d
	push 19
	pop rdx
	lea r8, [rbp - 1056]
	lea rdi, [rbp - 460]
	xor r9d, r9d
	call raycast_between_points
	mov ebx, eax
	lea rax, [rip + spooner_saved_game_values]
.L6f91c:
	cmp r14, 12
	je .L6f962
	test ebx, ebx
	je .L6f932
	vmovss xmm0, dword ptr [rbp + r14 - 1056]
	jmp .L6f956
.L6f932:
	vmovss xmm1, dword ptr [rbp + r14 - 240]
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + aim_offset_side_percent]
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	vfmadd213ss xmm0, xmm1, dword ptr [rbp + r14 - 460]
.L6f956:
	vmovss dword ptr [r14 + rax], xmm0
	add r14, 4
	jmp .L6f91c
.L6f962:
	cmp dword ptr [rbp - 272], 0
	mov r14, qword ptr [rbp - 64]
	mov byte ptr [rip + is_ground_probe_wanted], 1
	sete al
	cmp qword ptr [rbp - 96], 0
	setne cl
	or cl, al
	jne .L6f99a
	lea rdi, [rip + aItIsInUse]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	xor r14d, r14d
.L6f99a:
	cmp dword ptr [rip + is_spooner_edit_button_down], 0
	je .L6fa59
	cmp dword ptr [rip + is_spooner_selection_dirty], 0
	jne .L6fa59
	cmp qword ptr [rbp - 96], 0
	je .L6f9e9
	mov r12, r15
	mov r15, r14
	mov r14d, dword ptr [rbp - 248]
	mov esi, dword ptr [rbp - 244]
	mov edi, r14d
	call get_tracked_entity_slot
	mov edi, r14d
	mov rsi, rax
	mov r14, r15
	mov r15, r12
	call get_move_block_reason
	jmp .L6fa3a
.L6f9e9:
	mov edi, dword ptr [rip + selected_spooner_list]
	test edi, edi
	je .L6fa2e
	mov esi, dword ptr [rip + selected_spooner_index]
	call get_tracked_entity_slot
	mov rdi, rax
	call get_entity_from_handle
	test rax, rax
	je .L6fa2e
	lea rdi, [rip + aItIsInUse]
	jmp .L6fa35
.L6fa14:
	lea rdi, [rbp - 496]
	vxorps xmm0, xmm0, xmm0
	mov esi, ebx
	call get_camera_view_matrix
	mov r13b, 1
	jmp .L6f419
.L6fa2e:
	lea rdi, [rip + aTheObjectIsGon]
.L6fa35:
	call translate_text
.L6fa3a:
	test rax, rax
	je .L6fa59
	mov dword ptr [rip + is_spooner_edit_button_down], 0
	mov rdi, rax
	inc dword ptr [rip + game_native_call_count]
	call show_refusal_message
	jmp .L6fa81
.L6fa59:
	bt r14d, 8
	jae .L6fa81
	cmp dword ptr [rip + is_spooner_edit_button_down], 0
	je .L6fa81
	mov dword ptr [rip + is_spooner_edit_button_down], 0
	inc dword ptr [rip + game_native_call_count]
	push 3
	pop rdi
	call play_ui_sound
.L6fa81:
	cmp qword ptr [rbp - 96], 0
	setne al
	cmp dword ptr [rip + is_spooner_edit_button_down], 0
	setne cl
	and cl, al
	cmp cl, 1
	jne .L6fc7d
	mov r12d, dword ptr [rip + selected_spooner_list]
	mov r13d, dword ptr [rip + selected_spooner_index]
	mov qword ptr [rbp - 72], r15
	mov qword ptr [rbp - 64], r14
	mov edi, r12d
	mov esi, r13d
	call get_tracked_entity_slot
	lea r14, [rip + raycast_hit_position_xy]
	mov r15, rax
	mov rdi, r14
	mov rsi, r14
	call dot_product_3d_106b1c
	lea rdi, [rip + held_edit_entity]
	mov rsi, r15
	vmovss dword ptr [rbp - 128], xmm0
	call is_same_handle
	test eax, eax
	jne .L6fb51
	vmovups xmm0, xmmword ptr [r15]
	mov dword ptr [rip + held_edit_slot_index], r12d
	lea rdi, [rip + spooner_data_2ed780]
	mov dword ptr [rip + held_edit_slot_generation], r13d
	vmovaps xmmword ptr [rip + held_edit_entity], xmm0
	push 2
	pop rsi
	mov edx, r12d
	mov ecx, r13d
	call build_undo_entry
	push 3
	pop rdx
	push 1
	pop r12
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r15
	mov rcx, r12
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	push 5
	pop rdx
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, r15
	xor ecx, ecx
	mov r8, r12
	xor r9d, r9d
	call call_native_int
.L6fb51:
	mov r15, qword ptr [rbp - 96]
	lea r12, [rbp - 592]
	lea rsi, [rbp - 1040]
	mov rdx, r12
	mov rdi, r15
	call get_entity_bounds
	lea r13, [rbp - 1312]
	mov rdi, r15
	mov rsi, r13
	call copy_scaled_entity_matrix
	vmovss xmm0, dword ptr [rip + int_24005c]
	vmovss xmm1, dword ptr [rbp - 128]
	xor eax, eax
	vucomiss xmm0, xmm1
	cmovbe r14, rax
	vucomiss xmm1, dword ptr [rip + int_23fd1c]
	cmovbe r14, rax
	test ebx, ebx
	cmove r14, rax
	sub rsp, 8
	lea rbx, [rbp - 848]
	lea rcx, [rip + spooner_saved_game_values]
	mov rdi, r13
	lea rsi, [rbp - 1040]
	mov rdx, r12
	mov r8, r14
	xor r9d, r9d
	push rbx
	call push_box_out_of_surface
	pop rax
	pop rcx
	vmovss xmm1, dword ptr [rip + int_240a00]
	mov ecx, dword ptr [rip + menu_page_number]
	vmulss xmm0, xmm1, dword ptr [rbx]
	vmulss xmm2, xmm1, dword ptr [rbx + 4]
	vmulss xmm1, xmm1, dword ptr [rbx + 8]
	vcvttss2si edx, xmm0
	vcvttss2si esi, xmm2
	vcvttss2si eax, xmm1
	sub edx, dword ptr [rip + int_2ed694]
	sub esi, dword ptr [rip + int_2ed698]
	sub eax, dword ptr [rip + aim_offset_base_value]
	mov dword ptr [rip + int_2ed6a0], edx
	mov dword ptr [rip + int_2ed6a4], esi
	cmp ecx, 95
	jne .L6fc6f
	add eax, dword ptr [rip + int_2ed870]
	mov dword ptr [rip + aim_offset_readout_value], eax
	cmp dword ptr [rip + is_aim_offset_readout_on], 0
	mov r14, qword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 72]
	je .L6fc7d
	vmovss xmm0, dword ptr [rip + spooner_aim_position]
	vmovss xmm1, dword ptr [rip + spooner_data_2ca914]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 608]
	call atan2_approx
	vmulss xmm0, xmm0, dword ptr [rip + int_240344]
	vcvttss2si eax, xmm0
	mov dword ptr [rip + int_2ed6c8], eax
	jmp .L6fc7d
.L6fc6f:
	mov dword ptr [rip + aim_offset_readout_value], eax
	mov r14, qword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 72]
.L6fc7d:
	mov eax, dword ptr [rip + menu_frame_counter]
	bt r14d, 19
	mov dword ptr [rip + int_2ed904], eax
	jae .L6fc9f
	xor dword ptr [rip + is_spooner_fast_move], 1
	push 5
	pop rdi
	call play_ui_sound
.L6fc9f:
	bt r14d, 12
	push 4
	pop r12
	jae .L6fcc4
	mov eax, dword ptr [rip + spooner_rotation_mode]
	inc eax
	cdq
	idiv r12d
	mov dword ptr [rip + spooner_rotation_mode], edx
	push 5
	pop rdi
	call play_ui_sound
.L6fcc4:
	push 5
	pop rbx
	bt r14d, 11
	jae .L6fd1d
	test r15, r15
	jne .L6fcdc
	cmp byte ptr [rip + spooner_byte_2cad7a], 0
	je .L6fd1d
.L6fcdc:
	mov eax, dword ptr [rip + placement_move_mode]
	mov edi, ebx
	inc eax
	cdq
	idiv ebx
	mov eax, dword ptr [rip + edited_entity_list]
	mov ecx, edx
	cmp eax, 2
	cmove ecx, eax
	cmp edx, 1
	cmovne ecx, edx
	cmp eax, 2
	mov eax, ecx
	cmove eax, r12d
	cmp ecx, 3
	cmovne eax, ecx
	mov dword ptr [rip + placement_move_mode], eax
	mov dword ptr [rip + spooner_move_mode], eax
	call play_ui_sound
.L6fd1d:
	bt r14d, 21
	jae .L6fd3c
	mov eax, dword ptr [rip + spooner_speed_step]
	mov edi, ebx
	inc eax
	cdq
	idiv ebx
	mov dword ptr [rip + spooner_speed_step], edx
	call play_ui_sound
.L6fd3c:
	bt r14d, 22
	jae .L6fd5f
	mov eax, dword ptr [rip + spooner_snap_mode]
	inc eax
	push 3
	pop rcx
	cdq
	idiv ecx
	mov dword ptr [rip + spooner_snap_mode], edx
	push 5
	pop rdi
	call play_ui_sound
.L6fd5f:
	mov rax, qword ptr [rip + spooner_data_2cae08]
	or rax, qword ptr [rip + selected_entity_handle]
	je .L6fdaa
	lea rsi, [rbp - 1312]
	lea rdi, [rip + selected_entity_handle]
	and dword ptr [rsi], 0
	call find_tracked_entity_slot
	mov ebx, eax
	test eax, eax
	js .L6fdb2
	cmp byte ptr [rip + spooner_byte_2cad7a], 0
	jne .L6fdb2
	test r15, r15
	je .L6fdd9
	cmp dword ptr [rip + is_edited_entity_new], 0
	je .L6fdc2
.L6fda2:
	mov r13, r14
	jmp .L6feeb
.L6fdaa:
	mov r13, r14
	jmp .L6ff04
.L6fdb2:
	mov r13, r14
	test ebx, ebx
	js .L6fef8
	jmp .L6feeb
.L6fdc2:
	lea rdi, [rip + previous_selected_entity]
	lea rsi, [rip + edited_entity_handle]
	call is_same_handle
	test eax, eax
	je .L6fda2
.L6fdd9:
	lea rdi, [rip + selected_entity_handle]
	mov r13, r14
	call get_entity_from_handle
	test rax, rax
	mov r14, rax
	setne al
	test r15, r15
	setne cl
	and cl, al
	cmp cl, 1
	jne .L6fe0f
	cmp dword ptr [rip + is_edit_of_spawned_copy], 0
	je .L6fe24
	mov al, byte ptr [rip + spooner_byte_2e39b8]
	jmp .L6fe39
.L6fe0f:
	test r14, r14
	je .L6feeb
	mov r12, r15
	mov dword ptr [rbp - 128], 0
	jmp .L6fe73
.L6fe24:
	lea rdi, [rip + current_undo_entry]
	mov byte ptr [rip + spooner_byte_2e39b4], 3
	call push_undo_entry
	mov al, 1
.L6fe39:
	lea rdi, [rip + edited_entity_handle]
	lea rsi, [rip + selected_entity_handle]
	mov dword ptr [rbp - 128], eax
	call replace_handle_in_records
	mov edi, dword ptr [rip + edited_entity_list]
	mov esi, dword ptr [rip + edited_entity_index]
	call delete_tracked_slot_entity
	vmovups xmm0, xmmword ptr [rip + selected_entity_handle]
	xor r12d, r12d
	vmovups xmmword ptr [rip + previous_selected_entity], xmm0
.L6fe73:
	mov r15d, dword ptr [rbp - 1312]
	mov edi, r15d
	call is_object_kind
	test eax, eax
	jne .L6febb
	lea rsi, [rip + selected_entity_handle]
	lea rcx, [rip + spooner_marker_position]
	push 8
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	xor r9d, r9d
	call call_native_with_position
	lea rsi, [rip + spooner_data_2ed934]
	lea rdi, [rip + selected_entity_handle]
	call set_entity_rotation_radians
.L6febb:
	lea rcx, [rbp - 496]
	push 1
	pop r9
	mov edi, r15d
	mov esi, ebx
	mov rdx, r14
	xor r8d, r8d
	call start_moving_entity
	mov r15, r12
	test eax, eax
	je .L6feeb
	mov eax, dword ptr [rbp - 128]
	mov r15, r14
	mov byte ptr [rip + spooner_byte_2e39b8], al
	jmp .L6fef8
.L6feeb:
	mov edi, dword ptr [rbp - 1312]
	mov esi, ebx
	call delete_tracked_slot_entity
.L6fef8:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + selected_entity_handle], xmm0
.L6ff04:
	cmp dword ptr [rbp - 112], 3
	mov qword ptr [rbp - 72], r15
	mov r12d, dword ptr [rip + is_edited_entity_new]
	mov ebx, dword ptr [rip + edited_entity_list]
	mov r14d, dword ptr [rip + edited_entity_index]
	setne al
	test r15, r15
	mov r15b, byte ptr [rip + spooner_byte_2cad7a]
	sete cl
	test r15b, r15b
	setne dl
	or cl, al
	or cl, dl
	test r12d, r12d
	setne al
	or al, cl
	jne .L6ff9c
	push 1
	pop r12
	mov dword ptr [rip + is_edited_entity_new], 1
	mov dword ptr [rip + placement_move_mode], 4
	mov edi, ebx
	mov esi, r14d
	vmovsd xmm0, qword ptr [rip + placement_position_xy]
	vmovsd qword ptr [rip + spooner_long_2e38f8], xmm0
	vmovss xmm0, dword ptr [rip + placement_position_z]
	vaddss xmm0, xmm0, dword ptr [rip + held_object_height_offset]
	vsubss xmm0, xmm0, dword ptr [rip + placement_surface_normal_value]
	vmovss dword ptr [rip + placement_base_height], xmm0
	call get_entity_record_index
	mov dword ptr [rip + spooner_selected_record_index], eax
.L6ff9c:
	mov eax, dword ptr [rbp - 112]
	vmovups xmm0, xmmword ptr [rip + spooner_data_2798e0]
	vmovups xmm1, xmmword ptr [rip + spooner_block_2798d4]
	lea rdi, [rbp - 864]
	mov dword ptr [rbp - 44], ebx
	mov dword ptr [rbp - 48], r14d
	and eax, -5
	cmp qword ptr [rbp - 72], 0
	mov dword ptr [rbp - 164], eax
	vmovups xmmword ptr [rbp - 212], xmm0
	vmovaps xmmword ptr [rbp - 224], xmm1
	setne al
	test r15b, r15b
	sete cl
	test r12d, r12d
	sete r15b
	and r15b, cl
	and r15b, al
	call get_player_ped
	cmp byte ptr [rip + spooner_byte_2cad7a], 0
	mov byte ptr [rbp - 49], r15b
	je .L7016f
	call get_catalog_category_count
	mov r14d, dword ptr [rbp - 776]
	mov ebx, eax
	test r14d, r14d
	je .L7004c
	lea eax, [rbx - 1]
	test r14d, r14d
	push 1
	pop r15
	cmovle r15d, eax
.L70028:
	mov eax, dword ptr [rip + spooner_catalog_item_index]
	add eax, r15d
	cdq
	idiv ebx
	mov edi, edx
	mov dword ptr [rip + spooner_catalog_item_index], edx
	call get_category_item_count
	test eax, eax
	je .L70028
	and dword ptr [rip + spooner_catalog_page_offset], 0
.L7004c:
	mov eax, dword ptr [rip + spooner_catalog_item_index]
	xor edi, edi
	cmp eax, ebx
	cmovl edi, eax
	mov dword ptr [rip + spooner_catalog_item_index], edi
	call get_category_item_count
	mov ebx, eax
	mov ecx, dword ptr [rbp - 780]
	mov eax, dword ptr [rip + spooner_catalog_page_offset]
	add eax, ecx
	cdq
	idiv ebx
	lea eax, [rdx + rbx]
	cdq
	idiv ebx
	or r14d, ecx
	mov dword ptr [rip + spooner_catalog_page_offset], edx
	je .L7009b
	call reset_placement_defaults
	push 2
	pop rdi
	call play_ui_sound
	mov edx, dword ptr [rip + spooner_catalog_page_offset]
.L7009b:
	mov edi, dword ptr [rip + spooner_catalog_item_index]
	lea rax, [rbp - 1312]
	mov esi, edx
	mov rdx, rax
	call get_category_item
	mov r14, qword ptr [rbp - 96]
	mov qword ptr [rip + long_2ed450], rax
	mov byte ptr [rip + is_catalog_selection_changed], 1
	mov qword ptr [rbp - 440], rbx
	test rax, rax
	je .L70145
	cmp qword ptr [rip + data_2ed3b0], rax
	jne .L70145
	mov rax, qword ptr [rip + data_2ed3a8]
	or rax, qword ptr [rip + spooner_held_entity]
	je .L70145
	lea rdi, [rip + spooner_held_entity]
	call get_entity_from_handle
	test rax, rax
	je .L70145
	lea rdi, [rip + edited_entity_handle]
	lea rsi, [rip + spooner_held_entity]
	mov r15, rax
	call is_same_handle
	test eax, eax
	jne .L7012e
	mov eax, dword ptr [rip + placement_position_z]
	mov dword ptr [rip + spooner_int_2e3918], eax
	mov rax, qword ptr [rip + placement_position_xy]
	mov qword ptr [rip + placement_start_position_xy], rax
.L7012e:
	mov rax, qword ptr [rip + spooner_held_entity]
	mov qword ptr [rip + edited_entity_handle], rax
	mov rax, qword ptr [rip + data_2ed3a8]
	jmp .L70152
.L70145:
	and qword ptr [rip + edited_entity_handle], 0
	xor r15d, r15d
	xor eax, eax
.L70152:
	push 6
	pop rcx
	mov dword ptr [rbp - 108], ecx
	mov qword ptr [rip + spooner_data_2e38a8], rax
	mov dword ptr [rbp - 76], 9048
	lea rbx, [rip + edited_entity_handle]
	jmp .L701b4
.L7016f:
	test r15b, r15b
	je .L702d1
	mov r15, qword ptr [rbp - 72]
	mov edi, ebx
	mov esi, r14d
	xor ecx, ecx
	mov qword ptr [rbp - 440], 0
	mov rdx, r15
	call get_entity_action_flags
	and eax, 53243
	lea rbx, [rip + edited_entity_handle]
	or eax, 8196
	mov dword ptr [rbp - 76], eax
	push 7
	pop rax
	mov r14, qword ptr [rbp - 96]
	mov dword ptr [rbp - 108], eax
.L701b4:
	mov qword ptr [rbp - 88], r15
.L701b8:
	cmp dword ptr [rbp - 164], 0
	mov qword ptr [rbp - 72], r15
	mov qword ptr [rbp - 64], r13
	mov qword ptr [rbp - 104], rbx
	setne byte ptr [rip + is_spooner_property_changed]
	test r15, r15
	mov cl, byte ptr [rip + spooner_byte_2cad7a]
	setne al
	test cl, cl
	mov byte ptr [rbp - 128], cl
	setne cl
	or cl, al
	cmp cl, 1
	jne .L702a2
	mov edi, dword ptr [rip + edited_entity_list]
	and qword ptr [rbp - 712], 0
	mov dword ptr [rbp - 196], edi
	call is_object_kind
	mov dword ptr [rbp - 632], eax
	movsxd r14, dword ptr [rip + spooner_rotation_mode]
	movzx edi, byte ptr [rip + right_stick_x]
	call read_stick_axis_deadzoned
	vmovaps xmmword ptr [rbp - 368], xmm0
	movzx edi, byte ptr [rip + right_stick_y]
	call read_stick_axis_deadzoned
	bt dword ptr [rip + spooner_pressed_button_bits], 11
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	jae .L70251
	vmovss xmm2, dword ptr [rip + int_23fd10]
.L70251:
	bt dword ptr [rip + spooner_pressed_button_bits], 10
	vmovaps xmm5, xmmword ptr [rbp - 672]
	jae .L7026b
	vmovss xmm1, dword ptr [rip + int_23fd10]
.L7026b:
	xor ecx, ecx
	cmp dword ptr [rip + is_spooner_fast_move], 0
	lea rdi, [rip + spooner_data_242760]
	sete sil
	xor eax, eax
	cmp dword ptr [rip + is_spooner_fast_move], 0
	movsx ebx, word ptr [rdi + 2*r14]
	sete dl
	test r14, r14
	je .L70360
	vcvtsi2ss xmm3, xmm15, ebx
	jmp .L7037a
.L702a2:
	mov esi, dword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 88]
	test esi, esi
	js .L7061e
	test r13, r13
	je .L719bc
	mov edi, dword ptr [rbp - 44]
	lea rcx, [rbp - 224]
	mov rdx, rbx
	call capture_entity_properties
	jmp .L7198f
.L702d1:
	cmp qword ptr [rbp - 96], 0
	je .L715ea
	cmp dword ptr [rbp - 272], 0
	jne .L702f2
	cmp dword ptr [rip + is_spooner_edit_button_down], 0
	je .L715ea
.L702f2:
	mov ebx, dword ptr [rbp - 248]
	mov r14d, dword ptr [rbp - 244]
	mov edi, ebx
	mov esi, r14d
	mov dword ptr [rbp - 44], ebx
	mov dword ptr [rbp - 48], r14d
	call get_tracked_entity_slot
	mov edi, ebx
	mov esi, r14d
	mov r12, rax
	call get_entity_record_index
	mov dword ptr [rip + spooner_selected_record_index], eax
	mov esi, r14d
	mov edi, ebx
	xor ecx, ecx
	mov r15d, dword ptr [rip + is_spooner_edit_button_down]
	mov r14, qword ptr [rbp - 96]
	mov qword ptr [rbp - 440], 0
	mov rdx, r14
	call get_entity_action_flags
	test r15d, r15d
	je .L72bb5
	and eax, 53243
	or eax, 8196
	jmp .L72bb8
.L70360:
	xor edi, edi
	cmp dword ptr [rip + is_spooner_fast_move], 0
	lea r8, [rip + spooner_data_244508]
	sete dil
	vmovss xmm3, dword ptr [r8 + 4*rdi]
.L7037a:
	xor edi, edi
	cmp dword ptr [rip + placement_move_mode], 3
	mov cl, sil
	vmovaps xmmword ptr [rbp - 352], xmm3
	jne .L703a0
	vmovss xmm3, dword ptr [rip + int_23fe98]
	vmovaps xmmword ptr [rbp - 352], xmm3
.L703a0:
	vmovaps xmm3, xmmword ptr [rbp - 368]
	vmulss xmm4, xmm0, xmm0
	cmove ebx, edi
	mov al, dl
	lea rsi, [rip + data_244210]
	vmulss xmm3, xmm3, xmm3
	vucomiss xmm3, xmm4
	vcmpltss xmm3, xmm4, xmm3
	vandnps xmm0, xmm3, xmm0
	vmovaps xmmword ptr [rbp - 288], xmm0
	ja .L703df
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 368], xmm0
.L703df:
	vmovss xmm6, dword ptr [rsi + 4*rcx]
	cmp dword ptr [rbp - 112], 1
	vsubss xmm0, xmm2, xmm1
	lea rdx, [rip + spooner_data_243ea8]
	vmovaps xmmword ptr [rbp - 432], xmm0
	jne .L704af
	vmovaps xmm1, xmmword ptr [rbp - 368]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jne .L70435
	jp .L70435
	vmovaps xmm1, xmmword ptr [rbp - 288]
	vucomiss xmm1, xmm0
	jne .L70435
	jp .L70435
	vmovaps xmm1, xmmword ptr [rbp - 432]
	vucomiss xmm1, xmm0
	jne .L70435
	jnp .L704af
.L70435:
	vmovaps xmm0, xmmword ptr [rbp - 368]
	cmp dword ptr [rbp - 196], 2
	vmulss xmm0, xmm0, dword ptr [rip + int_23fe98]
	vmulss xmm0, xmm0, xmm6
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xad,0x05,0xcb,0x34,0x27,0x00
.else
	.byte 0xc4,0xe2,0x51,0xad,0x05,0x94,0x33,0x27,0x00
.endif
	vmovss dword ptr [rip + placement_rotation_yaw], xmm0
	mov dword ptr [rip + is_placement_surface_locked], 1
	je .L704af
	vmovaps xmm0, xmmword ptr [rbp - 288]
	vbroadcastss xmm1, dword ptr [rip + int_23fe98]
	vmovsd xmm3, qword ptr [rip + placement_rotation_pair]
	vbroadcastss xmm2, xmm5
	vinsertps xmm0, xmm0, dword ptr [rbp - 432], 16
	vmulps xmm0, xmm0, xmm1
	vbroadcastss xmm1, xmm6
	vmulps xmm0, xmm0, xmm1
	vfmadd213ps xmm2, xmm0, xmm3
	vmovlps qword ptr [rip + placement_rotation_pair], xmm2
.L704af:
	vmovss xmm0, dword ptr [rdx + 4*rax]
	xor r14d, r14d
	lea r13, [rip + edited_entity_handle]
	vmovaps xmmword ptr [rbp - 192], xmm6
	vmovss dword ptr [rbp - 384], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 352]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 608]
	vmovaps xmmword ptr [rbp - 144], xmm0
.L704e6:
	cmp r14d, 2
	je .L7055a
	xor eax, eax
	test r14d, r14d
	setne al
	mov r15d, dword ptr [rbp + 4*rax - 768]
	test r15d, r15d
	je .L70555
	xor r12d, r12d
	test r14d, r14d
	sete r12b
	vmovss xmm0, dword ptr [r13 + 8*r12 + 124]
	test ebx, ebx
	je .L70533
	vmovaps xmm1, xmmword ptr [rbp - 352]
	call snap_value_to_step
	vmovaps xmm6, xmmword ptr [rbp - 192]
	vmovaps xmm5, xmmword ptr [rbp - 672]
.L70533:
	vcvtsi2ss xmm1, xmm15, r15d
	vfmadd132ss xmm1, xmm0, dword ptr [rbp - 144]
	add r12d, r12d
	vmovss dword ptr [r13 + 4*r12 + 124], xmm1
	mov dword ptr [rip + is_placement_surface_locked], 1
.L70555:
	inc r14d
	jmp .L704e6
.L7055a:
	mov rax, qword ptr [rbp - 64]
	bt eax, 13
	jae .L70576
	and qword ptr [rip + placement_rotation_pair], 0
	mov dword ptr [rip + is_placement_surface_locked], 1
.L70576:
	mov r15, qword ptr [rbp - 72]
	bt eax, 20
	jae .L70599
	and dword ptr [rip + placement_rotation_yaw], 0
	and qword ptr [rip + placement_rotation_pair], 0
	mov dword ptr [rip + is_placement_surface_locked], 1
.L70599:
	bt eax, 26
	jae .L70642
	cmp dword ptr [rip + spooner_int_2cadb0], 0
	je .L70642
	cmp byte ptr [rbp - 128], 0
	vxorps xmm0, xmm0, xmm0
	je .L705c2
	vmovss xmm0, dword ptr [rbp - 160]
.L705c2:
	mov eax, dword ptr [rip + edit_start_position_z]
	mov rcx, qword ptr [rip + edit_start_position_xy]
	cmp dword ptr [rbp - 196], 2
	mov dword ptr [rip + placement_rotation_yaw], eax
	mov qword ptr [rip + placement_rotation_pair], rcx
	vmovss xmm1, dword ptr [rip + placement_rotation_yaw]
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [rip + placement_rotation_yaw], xmm0
	mov dword ptr [rip + is_placement_surface_locked], 2
	jne .L7060b
	and qword ptr [rip + placement_rotation_pair], 0
.L7060b:
	cmp dword ptr [rip + spooner_data_2e38d8], 0
	je .L70632
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + edit_start_flags]
	jmp .L7063a
.L7061e:
	lea rsi, [rbp - 224]
	mov rdi, r13
	call capture_entity_transform
	jmp .L7198a
.L70632:
	vmovss xmm0, dword ptr [rip + placement_zoom_value]
.L7063a:
	vmovss dword ptr [rip + placement_zoom_value], xmm0
.L70642:
	cmp dword ptr [rbp - 112], 3
	jne .L708f8
	call get_spooner_move_speed
	vmovaps xmm6, xmmword ptr [rbp - 192]
	vmovaps xmm5, xmmword ptr [rbp - 672]
	vmovaps xmm7, xmmword ptr [rbp - 608]
	vmovaps xmm4, xmmword ptr [rbp - 368]
	vmovsd xmm3, qword ptr [rbp - 756]
	vxorps xmm2, xmm2, xmm2
	mov eax, 1065353216
	vmulss xmm1, xmm6, dword ptr [rip + int_23ff68]
	vinsertps xmm4, xmm4, dword ptr [rbp - 288], 16
	vmovups ymmword ptr [rbp - 592], ymm2
	mov dword ptr [rbp - 592], eax
	mov dword ptr [rbp - 576], eax
	mov dword ptr [rbp - 560], eax
	mov eax, dword ptr [rip + spooner_snap_mode]
	vcvtdq2ps xmm3, xmm3
	vmulss xmm1, xmm5, xmm1
	vxorps xmm2, xmm1, xmm7
	vinsertps xmm1, xmm1, xmm2, 16
	vbroadcastss xmm2, xmm0
	vmulps xmm1, xmm4, xmm1
	vfmadd213ps xmm2, xmm3, xmm1
	vmovlps qword ptr [rbp - 848], xmm2
	vcvtsi2ss xmm2, xmm15, dword ptr [rbp - 748]
	vmulss xmm0, xmm0, xmm2
	vmovss dword ptr [rbp - 840], xmm0
	cmp eax, 2
	jne .L70798
	vmovss xmm0, dword ptr [rbp - 160]
	vbroadcastss xmm1, dword ptr [rip + spooner_int_2403f4]
	vbroadcastss xmm2, dword ptr [rip + int_240258]
	vmulss xmm3, xmm0, dword ptr [rip + int_240a68]
	vcmpltss xmm0, xmm3, dword ptr [rip + int_240258]
	vmovss dword ptr [rbp - 268], xmm3
	vblendvps xmm0, xmm2, xmm1, xmm0
	vaddss xmm0, xmm3, xmm0
	vzeroupper
	call cos_approx
	vmovaps xmmword ptr [rbp - 144], xmm0
	vmovss xmm0, dword ptr [rbp - 268]
	call cos_approx
	vmovss dword ptr [rbp - 576], xmm0
	vmovss dword ptr [rbp - 592], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 144]
	vmovaps xmm6, xmmword ptr [rbp - 192]
	vmovaps xmm5, xmmword ptr [rbp - 672]
	vmovss dword ptr [rbp - 588], xmm0
	vxorps xmm0, xmm0, xmmword ptr [rbp - 608]
	vmovss dword ptr [rbp - 580], xmm0
	jmp .L70835
.L70798:
	test r15, r15
	sete cl
	cmp eax, 1
	setne al
	or al, cl
	jne .L70835
	lea r15, [rbp - 1040]
	lea r12, [rbp - 592]
	xor r14d, r14d
.L707bd:
	cmp r14, 3
	je .L70835
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rbp - 1040]
	vzeroupper
	call copy_scaled_entity_matrix
	mov rax, r14
	shl rax, 4
	lea rdi, [rbp + rax - 1040]
	mov rsi, rdi
	call dot_product_3d_106b1c
	vsqrtss xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rip + int_240918]
	jbe .L70818
	xor eax, eax
.L707fd:
	cmp rax, 3
	je .L70818
	vmovss xmm1, dword ptr [r15 + 4*rax]
	vdivss xmm1, xmm1, xmm0
	vmovss dword ptr [r12 + 4*rax], xmm1
	inc rax
	jmp .L707fd
.L70818:
	vmovaps xmm5, xmmword ptr [rbp - 672]
	vmovaps xmm6, xmmword ptr [rbp - 192]
	inc r14
	add r15, 16
	add r12, 12
	jmp .L707bd
.L70835:
	mov dil, 2
	lea r8, [rip + spooner_long_2e38f8]
	xor ecx, ecx
	mov r9b, 3
	push 3
	pop r10
	mov r14, qword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 72]
	lea r11, [rip + placement_surface_normal_value]
.L70857:
	movzx eax, cl
	xor edx, edx
	div r9b
	mov esi, eax
	mov rax, rcx
	div r10
	cmp ecx, 9
	je .L708b6
	imul r12, rax, -12
	movzx eax, cl
	movzx edx, sil
	div r9b
	lea edx, [rdx + 2*rdx]
	vmovss xmm0, dword ptr [rbp + 4*rcx - 592]
	add dl, dil
	add r12, r8
	test dl, dl
	cmove r12, r11
	dec dil
	inc rcx
	add r8, 4
	movzx eax, al
	vmovss xmm1, dword ptr [rbp + 4*rax - 848]
	vfmadd213ss xmm1, xmm0, dword ptr [r12]
	vmovss dword ptr [r12], xmm1
	jmp .L70857
.L708b6:
	bt r14d, 23
	jae .L708f8
	vmovss xmm0, dword ptr [rip + held_object_height_offset]
	xor eax, eax
.L708c7:
	cmp rax, 3
	je .L708f1
	vmovaps xmm1, xmm0
	cmp rax, 2
	je .L708db
	vxorps xmm1, xmm1, xmm1
.L708db:
	vaddss xmm1, xmm1, dword ptr [r13 + 4*rax + 192]
	vmovss dword ptr [r13 + 4*rax + 88], xmm1
	inc rax
	jmp .L708c7
.L708f1:
	and dword ptr [rip + placement_surface_normal_value], 0
.L708f8:
	cmp dword ptr [rbp - 112], 2
	jne .L709ae
	vmovaps xmm0, xmmword ptr [rbp - 432]
	vmovaps xmm1, xmm5
	vmulss xmm0, xmm0, dword ptr [rip + int_23ff68]
	vmulss xmm0, xmm6, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xcd,0x2f,0x27,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x96,0x2e,0x27,0x00
.endif
	vmovss dword ptr [rip + placement_surface_normal_value], xmm1
	cmp dword ptr [rip + spooner_data_2e38d8], 0
	je .L70955
	vmulss xmm0, xmm6, dword ptr [rbp - 288]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xad,0x05,0xcb,0xf3,0x1c,0x00
.else
	.byte 0xc4,0xe2,0x51,0xad,0x05,0x14,0xf7,0x1c,0x00
.endif
	vmulss xmm0, xmm0, dword ptr [rip + placement_zoom_value]
	vmovss dword ptr [rip + placement_zoom_value], xmm0
.L70955:
	cmp dword ptr [rip + is_edited_entity_new], 0
	jne .L709ae
	vmovaps xmm1, xmmword ptr [rbp - 368]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jne .L70972
	jnp .L709ae
.L70972:
	mov dword ptr [rip + placement_move_mode], 4
	vmovss xmm1, dword ptr [rip + int_240138]
	vmovss xmm0, dword ptr [rip + held_object_distance]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x7b,0xf3,0x1c,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xc4,0xf6,0x1c,0x00
.endif
	vmulss xmm1, xmm1, dword ptr [rbp - 368]
	vmulss xmm1, xmm6, xmm1
	vfmadd213ss xmm1, xmm5, xmm0
	vmovss dword ptr [rip + held_object_distance], xmm1
.L709ae:
	vmovss xmm1, dword ptr [rip + placement_zoom_value]
	mov r14d, dword ptr [rbp - 760]
	test r14d, r14d
	je .L709e4
	vmovaps xmm0, xmm1
	vmovss xmm1, dword ptr [rbp - 384]
	vzeroupper
	call snap_value_to_step
	vcvtsi2ss xmm1, xmm15, r14d
	vfmadd132ss xmm1, xmm0, dword ptr [rbp - 384]
.L709e4:
	cmp word ptr [rbp - 64], 0
	jns .L709f3
	vmovss xmm1, dword ptr [rip + int_240a00]
.L709f3:
	mov edi, dword ptr [rip + edited_entity_list]
	mov esi, 9999
	vmovss dword ptr [rbp - 144], xmm1
	vzeroupper
	call clamp_size_percent
	vmovss xmm1, dword ptr [rbp - 144]
	vcvtsi2ss xmm0, xmm15, eax
	vbroadcastss xmm2, dword ptr [rip + int_23fd18]
	mov eax, dword ptr [rbp - 772]
	mov dword ptr [rbp - 628], eax
	vminss xmm0, xmm0, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_23fd18]
	vblendvps xmm0, xmm0, xmm2, xmm1
	vmovss dword ptr [rip + placement_zoom_value], xmm0
	vmovss xmm0, dword ptr [rip + held_object_distance]
	test eax, eax
	je .L70a86
	vmovss xmm2, dword ptr [rip + int_240070]
	vcvtsi2ss xmm1, xmm15, eax
	mov dl, 1
	mov dword ptr [rip + placement_move_mode], 4
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xed,0xfc,0x1c,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x2e,0x00,0x1d,0x00
.endif
	vmulss xmm1, xmm2, xmm1
	vfmadd231ss xmm0, xmm1, dword ptr [rbp - 192]
	jmp .L70a90
.L70a86:
	cmp dword ptr [rip + placement_move_mode], 4
	sete dl
.L70a90:
	vmovss xmm1, dword ptr [rip + int_23fe98]
	vbroadcastss xmm2, dword ptr [rip + int_23ff68]
	cmp byte ptr [rbp - 128], 0
	mov byte ptr [rbp - 268], dl
	setne cl
	test ebx, ebx
	setne bl
	vmovss dword ptr [rbp - 144], xmm1
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23ff68]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss dword ptr [rip + held_object_distance], xmm0
	vmovaps xmmword ptr [rbp - 432], xmm0
	cmp dword ptr [rip + is_placement_surface_locked], 1
	sete al
	or al, cl
	test dl, dl
	je .L70afe
	vaddss xmm0, xmm0, dword ptr [rip + int_2403c8]
	vmovss dword ptr [rbp - 144], xmm0
.L70afe:
	vmovss xmm0, dword ptr [rip + grab_offset_x]
	vmovss xmm2, dword ptr [rip + grab_offset_y]
	vmovss xmm1, dword ptr [rip + grab_offset_z]
	mov r12d, dword ptr [rip + is_edited_entity_new]
	and bl, al
	xor r14d, r14d
	vmovss dword ptr [rbp - 192], xmm0
	vmovss dword ptr [rbp - 288], xmm2
	vmovss dword ptr [rbp - 384], xmm1
.L70b3a:
	cmp r14, 12
	je .L70c27
	vmovss xmm0, dword ptr [r14 + r13 + 124]
	call wrap_angle_degrees
	vmovss xmm1, dword ptr [rbp - 160]
	cmp r14, 8
	je .L70b62
	vxorps xmm1, xmm1, xmm1
.L70b62:
	cmp byte ptr [rbp - 128], 0
	vmovss dword ptr [r14 + r13 + 124], xmm0
	jne .L70b73
	vxorps xmm1, xmm1, xmm1
.L70b73:
	vaddss xmm0, xmm1, xmm0
	call wrap_angle_degrees
	test bl, bl
	je .L70b92
	vmovaps xmm1, xmmword ptr [rbp - 352]
	call snap_value_to_step
	call wrap_angle_degrees
.L70b92:
	vmovss dword ptr [r14 + r13 + 136], xmm0
	vmovss xmm0, dword ptr [rbp - 288]
	vmovss xmm1, dword ptr [rbp - 192]
	vmovss xmm2, dword ptr [rbp - 144]
	vmulss xmm0, xmm0, dword ptr [rbp + r14 - 484]
	vfmadd231ss xmm0, xmm1, dword ptr [rbp + r14 - 496]
	vmovss xmm1, dword ptr [rbp - 384]
	vfnmadd231ss xmm0, xmm1, dword ptr [rbp + r14 - 472]
	vmovss xmm1, dword ptr [rbp + r14 - 460]
	vfmadd213ss xmm2, xmm0, xmm1
	vmovss dword ptr [rbp + r14 - 700], xmm0
	vmovss dword ptr [rbp + r14 - 1120], xmm2
	test r12d, r12d
	je .L70c0b
	vmovss xmm0, dword ptr [r14 + r13 + 88]
	jmp .L70c14
.L70c0b:
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 432]
.L70c14:
	vmovss dword ptr [rbp + r14 - 264], xmm0
	add r14, 4
	jmp .L70b3a
.L70c27:
	mov r14b, 1
	test r12d, r12d
	je .L70c3f
.L70c2f:
	vmovaps xmm2, xmmword ptr [rbp - 656]
	xor r12d, r12d
	jmp .L70d70
.L70c3f:
	lea rcx, [rip + edited_entity_handle]
	lea rsi, [rbp - 1120]
	push 19
	pop rdx
	lea rbx, [rbp - 460]
	lea r8, [rbp - 848]
	lea r9, [rbp - 712]
	mov rdi, rbx
	call raycast_between_points
	test eax, eax
	je .L70c2f
	mov rax, qword ptr [rip + raycast_hit_position_xy]
	mov ecx, dword ptr [rip + raycast_hit_position_z]
	lea rdi, [rbp - 848]
	mov rsi, rbx
	mov qword ptr [rbp - 512], rax
	mov dword ptr [rbp - 504], ecx
	mov rax, qword ptr [rdi]
	vmovss xmm1, dword ptr [rbp - 508]
	vmovss xmm0, dword ptr [rbp - 512]
	mov qword ptr [rbp - 264], rax
	mov eax, dword ptr [rdi + 8]
	mov dword ptr [rbp - 256], eax
	vmovss dword ptr [rbp - 432], xmm1
	vmulss xmm1, xmm1, xmm1
	vmovss dword ptr [rbp - 352], xmm0
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbp - 504]
	vfmadd231ss xmm1, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 144], xmm0
	vmovss dword ptr [rbp - 160], xmm1
	call get_distance_between_points
	vmovss xmm3, dword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rip + int_23fd1c]
	cmp byte ptr [rbp - 268], 0
	vcmpltss xmm1, xmm3, dword ptr [rip + int_24005c]
	vcmpltss xmm2, xmm2, xmm3
	vandps xmm1, xmm2, xmm1
	vmovaps xmm2, xmmword ptr [rbp - 656]
	vmovd r12d, xmm1
	je .L70d65
	vmovss xmm1, dword ptr [rip + held_object_distance]
	vucomiss xmm1, xmm0
	jbe .L70d6d
	vmovaps xmm3, xmmword ptr [rbp - 368]
	cmp dword ptr [rbp - 112], 2
	vxorps xmm1, xmm1, xmm1
	sete al
	vucomiss xmm3, xmm1
	setp dl
	setne cl
	cmp dword ptr [rbp - 628], 0
	jne .L70d65
	or cl, dl
	and al, cl
	je .L70d6d
.L70d65:
	vmovss dword ptr [rip + held_object_distance], xmm0
.L70d6d:
	xor r14d, r14d
.L70d70:
	mov ebx, dword ptr [rip + placement_move_mode]
	cmp ebx, 2
	jne .L70e02
	xor eax, eax
	cmp dword ptr [rip + is_spooner_fast_move], 0
	lea rcx, [rip + data_2443c8]
	vmovss xmm1, dword ptr [rip + int_24099c]
	sete al
	vmovss xmm0, dword ptr [rcx + 4*rax]
	vmovss dword ptr [rbp - 160], xmm0
	vandps xmm0, xmm2, xmmword ptr [rbp - 144]
	vucomiss xmm1, xmm0
	seta bl
	xor r15d, r15d
	and bl, r12b
.L70dbc:
	cmp r15, 2
	je .L70e17
	vmovss xmm1, dword ptr [rbp - 160]
	vxorps xmm0, xmm0, xmm0
	test bl, bl
	je .L70de4
	vmulss xmm0, xmm1, dword ptr [rbp + 4*r15 - 512]
	vmulss xmm0, xmm0, dword ptr [rip + int_24091c]
.L70de4:
	vaddss xmm0, xmm0, dword ptr [rbp + 4*r15 - 264]
	call snap_value_to_step
	vmovss dword ptr [rbp + 4*r15 - 264], xmm0
	inc r15
	jmp .L70dbc
.L70e02:
	vmovss xmm0, dword ptr [rip + placement_surface_normal_value]
	vaddss xmm0, xmm0, dword ptr [rbp - 256]
	jmp .L70eec
.L70e17:
	test r14b, r14b
	je .L70e4d
	vmovss xmm0, dword ptr [rbp - 256]
	vmovss xmm1, dword ptr [rbp - 160]
	call snap_value_to_step
	vmovss xmm1, dword ptr [rbp - 160]
	vmovss dword ptr [rbp - 192], xmm0
	push 2
	pop rbx
	mov r15, qword ptr [rbp - 72]
	jmp .L70ed7
.L70e4d:
	vmovss xmm2, dword ptr [rbp - 256]
	vmovsd xmm0, qword ptr [rbp - 264]
	lea rdi, [rbp - 592]
	lea rsi, [rbp - 688]
	xor r12d, r12d
	lea rcx, [rip + edited_entity_handle]
	vaddss xmm1, xmm2, dword ptr [rip + int_240034]
	vmovsd qword ptr [rdi], xmm0
	vmovsd qword ptr [rsi], xmm0
	vmovss dword ptr [rbp - 192], xmm2
	vmovss dword ptr [rdi + 8], xmm1
	vaddss xmm1, xmm2, dword ptr [rip + int_24055c]
	vmovss dword ptr [rsi + 8], xmm1
	push 19
	pop rdx
	lea r8, [rbp - 848]
	xor r9d, r9d
	call raycast_between_points
	mov r15, qword ptr [rbp - 72]
	test eax, eax
	je .L70ec9
	vmovss xmm0, dword ptr [rbp - 840]
	vmovss dword ptr [rbp - 192], xmm0
.L70ec9:
	vmovss xmm1, dword ptr [rbp - 160]
	mov ebx, dword ptr [rip + placement_move_mode]
.L70ed7:
	vmovss xmm0, dword ptr [rip + placement_surface_normal_value]
	call snap_value_to_step
	vaddss xmm0, xmm0, dword ptr [rbp - 192]
.L70eec:
	cmp dword ptr [rbp - 196], 2
	vmovss dword ptr [rbp - 192], xmm0
	vmovss dword ptr [rbp - 256], xmm0
	setne cl
	cmp ebx, 1
	sete al
	and cl, r12b
	and cl, al
	mov byte ptr [rbp - 288], cl
	cmp cl, 1
	jne .L71015
	vmovss xmm0, dword ptr [rip + placement_third_value]
	vmulss xmm0, xmm0, dword ptr [rip + int_240a68]
	vaddss xmm1, xmm0, dword ptr [rip + int_240258]
	vmovaps xmmword ptr [rbp - 160], xmm1
	call cos_approx
	vmovaps xmm2, xmmword ptr [rbp - 160]
	vmovss dword ptr [rbp - 384], xmm0
	vaddss xmm0, xmm2, dword ptr [rip + int_23fc04]
	vcmpltss xmm1, xmm2, dword ptr [rip + int_240560]
	vblendvps xmm0, xmm2, xmm0, xmm1
	call cos_approx
	vmovss xmm2, dword ptr [rbp - 432]
	vmovss xmm4, dword ptr [rbp - 384]
	vmovss xmm1, dword ptr [rbp - 352]
	vmulss xmm3, xmm2, xmm0
	vmulss xmm2, xmm2, xmm4
	vfnmadd231ss xmm2, xmm1, xmm0
	vfmadd231ss xmm3, xmm1, xmm4
	vxorps xmm0, xmm2, xmmword ptr [rbp - 608]
	vmovaps xmm1, xmmword ptr [rbp - 144]
	vmovss dword ptr [rbp - 160], xmm3
	vmovaps xmmword ptr [rbp - 352], xmm2
	call atan2_approx
	vmovaps xmmword ptr [rbp - 384], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 144]
	vmovaps xmm1, xmmword ptr [rbp - 352]
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
	vsqrtss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbp - 160]
	call atan2_approx
	vmovaps xmm1, xmmword ptr [rbp - 384]
	vbroadcastss xmm2, dword ptr [rip + int_240344]
	vinsertps xmm0, xmm1, xmm0, 16
	vmulps xmm0, xmm0, xmm2
	vmovlps qword ptr [rip + placement_scale_values], xmm0
.L71015:
	cmp dword ptr [rip + is_edited_entity_new], 0
	jne .L7104a
	vmovaps xmm0, xmmword ptr [rbp - 144]
	mov ecx, r12d
	vucomiss xmm0, dword ptr [rip + int_24099c]
	seta al
	xor cl, 1
	xor r14b, 1
	or cl, al
	and r14b, cl
	movzx eax, r14b
	mov dword ptr [rip + has_placement_surface_hit], eax
.L7104a:
	xor eax, eax
	cmp dword ptr [rbp - 112], 2
	vmovss xmm0, dword ptr [rip + placement_zoom_value]
	sete al
	cmp dword ptr [rip + spooner_data_2e38d8], 0
	mov dword ptr [rip + is_collision_scale_kept], eax
	je .L710a0
	vaddss xmm0, xmm0, dword ptr [rip + int_240138]
	vcvttss2si r14d, xmm0
	cmp dword ptr [rip + placement_alpha_and_step], r14d
	je .L710a0
	cmp byte ptr [rbp - 128], 0
	je .L710ad
	mov edi, r14d
	call set_held_object_size
	mov eax, dword ptr [rip + menu_frame_counter]
	mov bl, 1
	mov dword ptr [rip + placement_last_input_frame], eax
	jmp .L71132
.L710a0:
	cmp byte ptr [rbp - 128], 0
	mov bl, 1
	je .L710fe
	jmp .L71132
.L710ad:
	cmp dword ptr [rip + last_edit_kind], 0
	jne .L710fe
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + placement_last_input_frame]
	xor ecx, ecx
	cmp dword ptr [rbp - 632], 0
	sete cl
	lea ecx, [rcx + 2*rcx + 1]
	cmp eax, ecx
	jbe .L710fe
	mov edi, r14d
	call set_held_object_size
	mov eax, dword ptr [rip + menu_frame_counter]
	mov edx, r14d
	mov dword ptr [rip + placement_last_input_frame], eax
	mov edi, dword ptr [rip + edited_entity_list]
	mov esi, dword ptr [rip + edited_entity_index]
	call store_entity_extra_value
.L710fe:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + placement_last_input_frame]
	cmp eax, 7
	ja .L71130
	xor ebx, ebx
	lea rsi, [rip + edited_entity_handle]
	push 5
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COLLISION
	xor ecx, ecx
	xor r9d, r9d
	call call_native_int
	jmp .L71132
.L71130:
	xor ebx, ebx
.L71132:
	mov ecx, dword ptr [rip + placement_alpha_and_step]
	test r15, r15
	setne al
	and al, bl
	cmp ecx, 100
	setne dl
	and dl, al
	cmp dl, 1
	jne .L7118a
	vcvtsi2ss xmm0, xmm15, ecx
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	lea rsi, [rip + edited_entity_handle]
	mov rdi, r15
	call hook_entity_scale
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + placement_alpha_and_step]
	mov rdi, r15
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	call set_matrix_scale
	mov r14, qword ptr [rbp - 96]
	mov rbx, qword ptr [rbp - 104]
	jmp .L7119e
.L7118a:
	mov r14, qword ptr [rbp - 96]
	mov rbx, qword ptr [rbp - 104]
	test al, al
	je .L7119e
	mov rdi, r15
	call release_entity_scale_slots
.L7119e:
	cmp dword ptr [rbp - 196], 2
	mov edx, dword ptr [rip + placement_move_mode]
	mov rsi, r15
	setne al
	test r15, r15
	mov r15, qword ptr [rbp - 712]
	setne cl
	xor edx, 3
	or edx, dword ptr [rip + is_edited_entity_new]
	sete dl
	test r15, r15
	setne dil
	and dil, cl
	and dil, dl
	and dil, al
	cmp dil, 1
	jne .L71751
	cmp byte ptr [r15 + 48], 3
	mov byte ptr [rbp - 384], dil
	je .L7152a
	lea rsi, [rbp - 1108]
	lea rdx, [rbp - 1096]
	mov rdi, r15
	call get_entity_bounds
	test eax, eax
	je .L7152a
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rbp - 336]
	lea rdx, [rbp - 320]
	call get_entity_bounds
	test eax, eax
	je .L7152a
	lea r14, [rbp - 592]
	mov rdi, r15
	mov qword ptr [rbp - 352], r12
	mov rsi, r14
	call copy_scaled_entity_matrix
	lea r15, [rbp - 1072]
	lea rsi, [rip + spooner_data_279900]
	lea rdx, [rbp - 700]
	mov rdi, r14
	mov rcx, r15
	call decompose_matrix_to_transform
	vmovsd xmm0, qword ptr [r15]
	vbroadcastss xmm1, dword ptr [rip + int_23fd10]
	xor ebx, ebx
	mov edx, 0
	vmovaps xmmword ptr [rbp - 432], xmm0
	vandps xmm0, xmm0, xmmword ptr [rbp - 656]
	vcmpltps xmm0, xmm0, xmm1
	vpcmpeqd xmm1, xmm1, xmm1
	vshufps xmm0, xmm0, xmm0, 80
	vtestpd xmm0, xmm1
	jae .L712ca
	vmovss xmm0, dword ptr [rip + placement_rotation_yaw]
	vmovss xmm1, dword ptr [rip + int_23fe98]
	call snap_value_to_step
	vdivss xmm0, xmm0, dword ptr [rip + int_23fe98]
	vcvttss2si edx, xmm0
	and edx, 3
.L712ca:
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + placement_alpha_and_step]
	vmovsd xmm3, qword ptr [rbp - 848]
	vmovsd xmm4, qword ptr [rbp - 544]
	vmovss xmm11, dword ptr [rbp - 328]
	vmovss xmm9, dword ptr [rip + int_240138]
	vmovsd xmm6, qword ptr [rbp - 320]
	lea eax, [4*rdx]
	lea rcx, [rip + spooner_data_2423e0]
	test dl, 1
	mov qword ptr [rbp - 368], rdx
	vmovss xmm1, dword ptr [rax + rcx]
	lea rcx, [rip + spooner_data_242180]
	vmovss xmm2, dword ptr [rax + rcx]
	lea rax, [rbp - 688]
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	vsubps xmm3, xmm3, xmm4
	vmovss xmm4, dword ptr [rbp - 312]
	vmovlps qword ptr [rax], xmm3
	vmovss xmm3, dword ptr [rbp - 840]
	vsubss xmm3, xmm3, dword ptr [rbp - 536]
	vaddss xmm5, xmm11, xmm4
	vmulss xmm5, xmm9, xmm5
	vmulss xmm5, xmm0, xmm5
	vmovss dword ptr [rax + 8], xmm3
	sete al
	xor r12d, r12d
	vmovss dword ptr [rbp - 392], xmm5
	vmovsd xmm5, qword ptr [rbp - 336]
	vaddps xmm7, xmm5, xmm6
	vsubps xmm5, xmm6, xmm5
	vbroadcastss xmm6, dword ptr [rip + int_240138]
	vmulss xmm8, xmm9, xmm7
	vmovshdup xmm7, xmm7
	vmulss xmm7, xmm9, xmm7
	vmulss xmm8, xmm8, xmm0
	vmulss xmm7, xmm0, xmm7
	vmulps xmm5, xmm5, xmm6
	vbroadcastss xmm6, xmm0
	vmulss xmm10, xmm7, xmm2
	vmulps xmm5, xmm6, xmm5
	vfmsub231ss xmm10, xmm8, xmm1
	vmulss xmm1, xmm1, xmm7
	vfmadd231ss xmm1, xmm8, xmm2
	vshufps xmm2, xmm5, xmm5, 225
	vmovss dword ptr [rbp - 400], xmm10
	vmovss dword ptr [rbp - 396], xmm1
	vmovd xmm1, eax
	mov eax, dword ptr [rbp - 536]
	vpbroadcastb xmm1, xmm1
	vpslld xmm1, xmm1, 31
	mov dword ptr [rip + placement_position_z], eax
	mov rax, qword ptr [rbp - 544]
	vblendvps xmm1, xmm2, xmm5, xmm1
	vmovlps qword ptr [rbp - 304], xmm1
	vsubss xmm1, xmm4, xmm11
	mov qword ptr [rip + placement_position_xy], rax
	vmulss xmm1, xmm9, xmm1
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 296], xmm0
.L7141d:
	mov r15d, ebx
	cmp r12, 3
	je .L71613
	mov rdi, r14
	mov rsi, r14
	call dot_product_3d_106b1c
	vsqrtss xmm0, xmm0, xmm0
	vmovss xmm4, dword ptr [rip + int_240918]
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	vmovss xmm6, dword ptr [rbp + 4*r12 - 1096]
	vmovss xmm3, dword ptr [rip + int_240138]
	lea rdi, [rbp - 688]
	mov rsi, r14
	vcmpltss xmm1, xmm4, xmm0
	vblendvps xmm5, xmm2, xmm0, xmm1
	vmovss xmm0, dword ptr [rbp + 4*r12 - 1108]
	vmovaps xmmword ptr [rbp - 144], xmm5
	vmovss dword ptr [rbp + 4*r12 - 736], xmm5
	vaddss xmm2, xmm0, xmm6
	vsubss xmm0, xmm6, xmm0
	vmulss xmm0, xmm0, xmm3
	vmulss xmm2, xmm2, xmm3
	vfmadd213ss xmm0, xmm5, xmm4
	vmulss xmm2, xmm5, xmm2
	vmovss dword ptr [rbp - 160], xmm2
	vmovss dword ptr [rbp + 4*r12 - 724], xmm2
	vmovaps xmmword ptr [rbp - 128], xmm0
	vmovss dword ptr [rbp + 4*r12 - 412], xmm0
	call dot_product_3d_106b1c
	vdivss xmm0, xmm0, dword ptr [rbp - 144]
	vmovaps xmm1, xmmword ptr [rbp - 128]
	mov eax, r12d
	vinsertps xmm1, xmm1, dword ptr [rbp + 4*r15 - 412], 16
	vsubss xmm0, xmm0, dword ptr [rbp - 160]
	vmovss dword ptr [rbp + 4*r12 - 524], xmm0
	vinsertps xmm0, xmm0, dword ptr [rbp + 4*r15 - 524], 16
	vandps xmm0, xmm0, xmmword ptr [rbp - 656]
	vdivps xmm0, xmm0, xmm1
	vmovshdup xmm1, xmm0
	vucomiss xmm0, xmm1
	ja .L7151c
	mov eax, ebx
.L7151c:
	inc r12
	add r14, 16
	mov ebx, eax
	jmp .L7141d
.L7152a:
	lea rdi, [rip + edited_entity_handle]
	lea rsi, [rip + placement_scale_values]
	call set_entity_rotation_radians
	mov r15, qword ptr [rbp - 72]
.L71541:
	lea rsi, [rbp - 336]
	lea rdx, [rbp - 320]
	mov rdi, r15
	call get_entity_bounds
	test eax, eax
	je .L717e2
	movzx ebx, byte ptr [rbp - 288]
	lea r14, [rbp - 1040]
	mov rdi, r15
	mov rsi, r14
	call scale_offset_to_object_size
	xor eax, eax
	test r12b, 1
	lea r8, [rbp - 512]
	cmove r8, rax
	sub rsp, 8
	mov r9d, ebx
	mov rbx, qword ptr [rbp - 104]
	lea r15, [rbp - 336]
	lea rax, [rip + placement_position_xy]
	lea r12, [rbp - 320]
	lea rcx, [rbp - 264]
	mov rdi, r14
	mov rsi, r15
	mov rdx, r12
	push rax
	call push_box_out_of_surface
	pop rax
	pop rcx
	mov rdi, r14
	mov rsi, r15
	mov r14, qword ptr [rbp - 96]
	mov r15, qword ptr [rbp - 72]
	lea rcx, [rip + data_27e408]
	mov rdx, r12
	call get_box_support_distance
	mov rax, qword ptr [rip + long_2ed450]
	jmp .L717bd
.L715ea:
	mov eax, 4294967040
	and eax, dword ptr [rip + spooner_dpad_input_word]
	cmp eax, 1792
	jne .L729f6
	mov r12d, dword ptr [rip + spooner_activity_flags]
	and r12d, 2
	shr r12d
	jmp .L729f9
.L71613:
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovaps xmm5, xmmword ptr [rbp - 608]
	mov r14, qword ptr [rbp - 96]
	mov rbx, qword ptr [rbp - 104]
	mov r12, qword ptr [rbp - 352]
	lea rax, [rbp - 592]
	xor ecx, ecx
	vxorps xmm0, xmm0, xmm0
.L71640:
	cmp rcx, 3
	je .L71706
	cmp rcx, r15
	jne .L7166f
	vmovss xmm2, dword ptr [rbp + 4*r15 - 412]
	vmovss xmm3, dword ptr [rbp + 4*r15 - 524]
	vaddss xmm2, xmm2, dword ptr [rbp + 4*r15 - 304]
	jmp .L716ac
.L7166f:
	vmovss xmm2, dword ptr [rbp + 4*rcx - 412]
	vmovss xmm3, dword ptr [rbp + 4*rcx - 524]
	vxorps xmm4, xmm4, xmm4
	vsubss xmm2, xmm2, dword ptr [rbp + 4*rcx - 304]
	vandps xmm5, xmm3, xmm1
	vandps xmm2, xmm2, xmm1
	vmulss xmm6, xmm2, dword ptr [rip + int_240138]
	vucomiss xmm6, xmm5
	vmovaps xmm5, xmmword ptr [rbp - 608]
	ja .L716bb
.L716ac:
	vxorps xmm4, xmm2, xmm5
	vcmpltss xmm3, xmm3, xmm0
	vblendvps xmm4, xmm2, xmm4, xmm3
.L716bb:
	vaddss xmm3, xmm4, dword ptr [rbp + 4*rcx - 724]
	vmovss xmm2, dword ptr [rbp + 4*rcx - 736]
	xor edx, edx
	vsubss xmm3, xmm3, dword ptr [rbp + 4*rcx - 400]
.L716d8:
	cmp rdx, 3
	je .L716fa
	vmovss xmm4, dword ptr [rax + 4*rdx]
	vdivss xmm4, xmm4, xmm2
	vfmadd213ss xmm4, xmm3, dword ptr [r13 + 4*rdx + 100]
	vmovss dword ptr [r13 + 4*rdx + 100], xmm4
	inc rdx
	jmp .L716d8
.L716fa:
	inc rcx
	add rax, 16
	jmp .L71640
.L71706:
	vmovaps xmm0, xmmword ptr [rbp - 432]
	vcvtsi2ss xmm1, xmm15, dword ptr [rbp - 368]
	vmovlps qword ptr [rip + placement_scale_values], xmm0
	vmovss xmm0, dword ptr [rip + int_23fe98]
	vfmadd213ss xmm0, xmm1, dword ptr [rbp - 1064]
	call wrap_angle_degrees
	mov rsi, qword ptr [rbp - 72]
	mov dil, byte ptr [rbp - 384]
	vmovss dword ptr [rip + placement_third_value], xmm0
	mov dword ptr [rip + has_placement_surface_hit], 1
.L71751:
	mov r15, rsi
	test rsi, rsi
	je .L717e2
	mov qword ptr [rbp - 96], r14
	mov r14, r12
	mov r12d, edi
	lea rdi, [rip + edited_entity_handle]
	lea rsi, [rip + placement_scale_values]
	call set_entity_rotation_radians
	test r12b, r12b
	je .L717ce
	lea rbx, [rbp - 1040]
	mov rdi, r15
	mov rsi, rbx
	call scale_offset_to_object_size
	mov rdi, rbx
	mov rbx, qword ptr [rbp - 104]
	lea rcx, [rip + data_27e408]
	lea rsi, [rbp - 336]
	lea rdx, [rbp - 320]
	call get_box_support_distance
	mov rax, qword ptr [rip + long_2ed450]
	mov r14, qword ptr [rbp - 96]
.L717bd:
	vmovss dword ptr [rip + held_object_height_offset], xmm0
	mov qword ptr [rip + spooner_long_2e38b0], rax
	jmp .L7180a
.L717ce:
	cmp dword ptr [rbp - 196], 2
	mov r12, r14
	mov r14, qword ptr [rbp - 96]
	jne .L71541
.L717e2:
	vmovsd xmm0, qword ptr [rbp - 264]
	vmovsd qword ptr [rip + placement_position_xy], xmm0
	vmovss xmm0, dword ptr [rbp - 192]
	vsubss xmm0, xmm0, dword ptr [rip + held_object_height_offset]
	vmovss dword ptr [rip + placement_position_z], xmm0
.L7180a:
	vxorps xmm0, xmm0, xmm0
	push -3
	pop rax
	vmovss xmm1, dword ptr [rip + int_23ff6c]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmovaps xmm6, xmmword ptr [rbp - 656]
	vmovss xmm7, dword ptr [rip + int_240850]
.L71831:
	test rax, rax
	je .L7187c
	vmovss xmm4, dword ptr [r13 + 4*rax + 112]
	vmovss xmm3, dword ptr [r13 + 4*rax + 124]
	vandps xmm5, xmm4, xmm6
	vucomiss xmm7, xmm5
	ja .L71859
	vmovaps xmm4, xmm3
	vmovss dword ptr [r13 + 4*rax + 112], xmm3
.L71859:
	vsubss xmm5, xmm4, xmm3
	vsubss xmm3, xmm3, xmm4
	inc rax
	vcmpltss xmm3, xmm1, xmm3
	vblendvps xmm0, xmm0, xmm2, xmm3
	vcmpltss xmm3, xmm1, xmm5
	vblendvps xmm0, xmm0, xmm2, xmm3
	jmp .L71831
.L7187c:
	vmovaps xmm1, xmmword ptr [rbp - 672]
	vxorps xmm2, xmm2, xmm2
	cmp dword ptr [rip + is_edited_entity_new], 0
	vmulss xmm1, xmm1, dword ptr [rip + int_240670]
	vcmpneqss xmm2, xmm0, xmm2
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vcmpltss xmm3, xmm0, xmm1
	vorps xmm2, xmm3, xmm2
	vmovd eax, xmm2
	vmovaps xmm2, xmm0
	jne .L718bb
	vmovaps xmm2, xmm1
.L718bb:
	test al, 1
	jne .L718c3
	vmovaps xmm0, xmm2
.L718c3:
	xor eax, eax
.L718c5:
	cmp rax, 3
	je .L718ee
	vmovss xmm1, dword ptr [r13 + 4*rax + 100]
	vmovss xmm2, dword ptr [r13 + 4*rax + 112]
	vsubss xmm1, xmm1, xmm2
	vfmadd213ss xmm1, xmm0, xmm2
	vmovss dword ptr [r13 + 4*rax + 112], xmm1
	inc rax
	jmp .L718c5
.L718ee:
	test r15, r15
	je .L71915
	lea rsi, [rip + edited_entity_handle]
	lea rcx, [rip + placement_start_position_xy]
	push 8
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	xor r9d, r9d
	call call_native_with_position
.L71915:
	mov rax, qword ptr [rip + placement_position_xy]
	mov edx, dword ptr [rip + placement_position_z]
	mov ecx, dword ptr [rip + placement_third_value]
	movzx edi, word ptr [rip + placement_alpha_and_step]
	mov r8, qword ptr [rip + placement_scale_values]
	mov sil, byte ptr [rip + placement_option_bits]
	mov r13, qword ptr [rbp - 88]
	mov byte ptr [rip + is_ground_probe_wanted], 1
	mov dword ptr [rbp - 216], edx
	mov qword ptr [rbp - 224], rax
	mov dword ptr [rbp - 204], ecx
	mov edx, dword ptr [rip + placement_position_z]
	mov rcx, qword ptr [rip + placement_position_xy]
	mov qword ptr [rbp - 212], r8
	mov word ptr [rbp - 200], di
	mov byte ptr [rbp - 198], sil
	mov dword ptr [rip + int_2ed438], edx
	mov qword ptr [rip + spooner_saved_game_values], rcx
.L7198a:
	test r13, r13
	je .L719bc
.L7198f:
	mov edx, dword ptr [rbp - 44]
	cmp r13, r14
	push 7
	pop r8
	cmovne r8d, dword ptr [rbp - 108]
	lea rdi, [rbp - 496]
	mov rsi, rbx
	mov rcx, r13
	call draw_entity_highlight
	mov dword ptr [rbp - 160], 0
	jmp .L719c4
.L719bc:
	mov al, 1
	mov dword ptr [rbp - 160], eax
.L719c4:
	test r14, r14
	je .L719e7
	cmp r14, r13
	je .L719e7
	mov edx, dword ptr [rbp - 44]
	lea rdi, [rbp - 496]
	push 7
	pop r8
	mov rsi, rbx
	mov rcx, r14
	call draw_entity_highlight
.L719e7:
	mov ebx, dword ptr [rip + esp_box_style]
	mov r15d, dword ptr [rip + selection_box_kind]
	mov r12d, dword ptr [rip + selection_box_color_index]
	call get_free_draw_slots
	cmp eax, 2
	jl .L71a8e
	vmovss xmm1, dword ptr [rip + int_240138]
	vmovss xmm0, dword ptr [rip + int_2400dc]
	vmovss xmm2, dword ptr [rip + int_24078c]
	mov dword ptr [rip + esp_box_style], 2
	mov dword ptr [rip + selection_box_kind], 3
	mov esi, 230
	mov r14d, dword ptr [rbp - 108]
	or dword ptr [rip + selection_box_color_index], -1
	mov edi, r14d
	vmovaps xmm3, xmm1
	call draw_screen_line
	vmovss xmm0, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rip + spooner_int_23fc20]
	vmovss xmm3, dword ptr [rip + spooner_int_240868]
	mov edi, r14d
	mov esi, 230
	vmovaps xmm2, xmm0
	call draw_screen_line
	mov dword ptr [rip + esp_box_style], ebx
	mov dword ptr [rip + selection_box_kind], r15d
	mov dword ptr [rip + selection_box_color_index], r12d
.L71a8e:
	mov r15d, dword ptr [rbp - 76]
	xor eax, eax
.L71a94:
	cmp rax, 3
	je .L71aba
	vmovss xmm0, dword ptr [rbp + 4*rax - 224]
	vsubss xmm0, xmm0, dword ptr [rbp + 4*rax - 460]
	vmovss dword ptr [rbp + 4*rax - 412], xmm0
	inc rax
	jmp .L71a94
.L71aba:
	mov dword ptr [rip + spooner_activity_flags], r15d
	vmovss xmm1, dword ptr [rbp - 408]
	vmovss xmm0, dword ptr [rbp - 412]
	cmp byte ptr [rip + spooner_byte_2cad7a], 0
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbp - 404]
	je .L71af4
	lea rax, [rbp - 1312]
	jmp .L71b33
.L71af4:
	cmp byte ptr [rbp - 160], 0
	vmovss dword ptr [rbp - 144], xmm1
	vmovss dword ptr [rbp - 128], xmm0
	je .L71b18
	lea rdi, [rip + aSpoonerMode]
	call translate_text
	jmp .L71b26
.L71b18:
	mov esi, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 48]
	mov rdi, r13
	call get_entity_display_name
.L71b26:
	vmovss xmm0, dword ptr [rbp - 128]
	vmovss xmm1, dword ptr [rbp - 144]
.L71b33:
	mov qword ptr [rbp - 192], rax
	xor r12d, r12d
	vfmadd213ss xmm0, xmm0, xmm1
	cmp byte ptr [rip + spooner_byte_2cad7a], 0
	mov dword ptr [rbp - 128], 0
	jne .L71b58
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rbp - 128], eax
.L71b58:
	vsqrtss xmm0, xmm0, xmm0
	mov eax, dword ptr [rbp - 44]
	lea r14, [rip + spooner_state_records]
	lea rcx, [rip + spooner_data_242760]
	mov dword ptr [rbp - 144], eax
	vmovss dword ptr [rbp - 288], xmm0
	vxorps xmm0, xmm0, xmm0
	mov eax, dword ptr [rip + spooner_double_buffer_index]
	not eax
	and eax, 1
	imul r13, rax, 224
	vmovups ymmword ptr [r13 + r14], ymm0
	mov dword ptr [r13 + r14], r15d
	mov r15d, dword ptr [rbp - 112]
	vmovups ymmword ptr [r13 + r14 + 192], ymm0
	vmovups ymmword ptr [r13 + r14 + 160], ymm0
	vmovups ymmword ptr [r13 + r14 + 128], ymm0
	vmovups ymmword ptr [r13 + r14 + 96], ymm0
	vmovups ymmword ptr [r13 + r14 + 64], ymm0
	vmovups ymmword ptr [r13 + r14 + 32], ymm0
	lea rbx, [r14 + r13]
	mov dword ptr [r13 + r14 + 4], r15d
	mov eax, dword ptr [rip + is_spooner_fast_move]
	mov dword ptr [r13 + r14 + 24], eax
	movsxd rax, dword ptr [rip + spooner_rotation_mode]
	movsx eax, word ptr [rcx + 2*rax]
	mov dword ptr [r13 + r14 + 12], eax
	vzeroupper
	call count_occupied_spooner_slots
	mov dword ptr [r13 + r14 + 28], eax
	or dword ptr [r13 + r14 + 64], -1
	cmp r15d, 3
	jne .L71c2b
	call get_spooner_move_speed
	vmovss xmm1, dword ptr [rip + int_23fc90]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x11,0xe5,0x1c,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x56,0xe8,0x1c,0x00
.endif
	vcvttss2si r12d, xmm1
.L71c2b:
	vmovss xmm0, dword ptr [rbp - 288]
	mov r14d, dword ptr [rbp - 76]
	mov eax, dword ptr [rip + spooner_snap_mode]
	mov dword ptr [rbx + 16], r12d
	lea rcx, [rip + spooner_move_mode]
	vbroadcastss xmm1, dword ptr [rip + int_24022c]
	vbroadcastss xmm2, dword ptr [rip + int_240138]
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	mov dword ptr [rbx + 20], eax
	test r14b, 12
	lea rax, [rip + placement_move_mode]
	cmovne rcx, rax
	mov eax, dword ptr [rcx]
	mov dword ptr [rbx + 8], eax
	vcvttss2si eax, xmm0
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbx + 32], eax
	lea rax, [rbp - 212]
	movsx eax, word ptr [rax + 12]
	mov dword ptr [rbx + 60], eax
	xor eax, eax
.L71c94:
	cmp rax, 3
	je .L71cd8
	vmovss xmm3, dword ptr [rbp + 4*rax - 212]
	vcmpltss xmm4, xmm3, xmm0
	vblendvps xmm4, xmm2, xmm1, xmm4
	vaddss xmm3, xmm3, xmm4
	vcvttss2si ecx, xmm3
	vmovss xmm3, dword ptr [rip + int_240a00]
	vmulss xmm3, xmm3, dword ptr [rbp + 4*rax - 224]
	mov dword ptr [rbx + 4*rax + 48], ecx
	vcvttss2si ecx, xmm3
	mov dword ptr [rbx + 4*rax + 36], ecx
	inc rax
	jmp .L71c94
.L71cd8:
	mov rdx, qword ptr [rbp - 192]
	lea r15, [rbx + 140]
	lea rdi, [rbx + 92]
	mov rsi, r15
	call copy_utf8_string
	cmp byte ptr [rbp - 160], 0
	jne .L71ef4
	mov rax, qword ptr [rbp - 88]
	mov edi, dword ptr [rax + 156]
	mov r14, qword ptr [rax + 32]
	mov eax, GAME_CODE_417710
	call rax
	mov rdi, r14
	mov r13, rax
	call is_valid_pointer
	mov rsi, qword ptr [rbp - 104]
	mov edx, eax
	xor r12d, r12d
	mov r15d, 0
	mov rax, qword ptr [rsi + 8]
	or rax, qword ptr [rsi]
	je .L71d67
	mov r15d, edx
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_ALPHA
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	and eax, 254
	mov edx, r15d
	xor r15d, r15d
	cmp eax, 250
	setb r15b
	shl r15d, 3
.L71d67:
	mov rax, qword ptr [rbp - 88]
	mov eax, dword ptr [rax + 52]
	and dword ptr [rbp - 592], 0
	mov dword ptr [rbp - 192], eax
	test edx, edx
	je .L71d83
	mov r12d, dword ptr [r14 + 104]
.L71d83:
	mov ecx, dword ptr [rbp - 144]
	mov ax, 2
	mov dword ptr [rbx + 84], r12d
	mov qword ptr [rbp - 160], r13
	cmp ecx, 4
	je .L71de6
	cmp ecx, 3
	je .L71dc7
	cmp ecx, 2
	jne .L71dcd
	test edx, edx
	je .L72c9d
	xor eax, eax
	cmp dword ptr [r14 + 612], 4138141302
	setne al
	add eax, 3
	jmp .L72ca1
.L71dc7:
	mov ax, 5
	jmp .L71de6
.L71dcd:
	cmp dword ptr [rbp - 128], 0
	jns .L71de4
	mov rdi, qword ptr [rbp - 88]
	call can_control_entity
	test eax, eax
	je .L7306b
.L71de4:
	xor eax, eax
.L71de6:
	xor r12d, r12d
	mov word ptr [rbx + 88], ax
.L71ded:
	mov r13, qword ptr [rbp - 88]
	lea r14, [rbp - 592]
	lea rdx, [rbp - 848]
	mov eax, GAME_CODE_D08970
	mov rsi, r14
	mov rdi, r13
	call rax
	vmovss xmm0, dword ptr [r14]
.L71e11:
	vcvttss2si eax, xmm0
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	push -1
	pop rcx
	cmova ecx, eax
	test r12b, r12b
	mov edx, dword ptr [rbp - 192]
	cmovne ecx, eax
	cmp dword ptr [rbp - 144], 4
	cmove ecx, eax
	mov eax, 273
	mov dword ptr [rbx + 64], ecx
	bextr ecx, edx, eax
	movzx eax, byte ptr [r13 + 49]
	not eax
	and eax, 2
	test dl, 1
	push 4
	pop rdx
	mov rsi, qword ptr [rbp - 160]
	cmove r15d, edx
	xor edx, edx
	test rsi, rsi
	je .L71e75
	cmp byte ptr [rsi + 332], 0
	setne dl
	shl edx, 4
.L71e75:
	or eax, edx
	or r15d, ecx
	or r15d, eax
	cmp dword ptr [rbp - 128], 0
	mov word ptr [rbx + 90], r15w
	jns .L71e94
	or r15d, dword ptr [rip + removal_block_reason_code]
	mov word ptr [rbx + 90], r15w
.L71e94:
	xor r14d, r14d
	lea r15, [rbp - 1040]
.L71e9e:
	cmp r14d, 80
	je .L71ee9
	mov edi, r14d
	mov rsi, r15
	call get_spawned_entity_slot
	mov rdi, rax
	mov r12, rax
	call get_entity_from_handle
	mov r13d, dword ptr [rbx + 72]
	cmp rax, 1
	sbb r13d, -1
	cmp dword ptr [rbp - 128], 0
	mov dword ptr [rbx + 72], r13d
	js .L71ee4
	mov rsi, qword ptr [rbp - 104]
	mov rdi, r12
	call is_same_handle
	test eax, eax
	je .L71ee4
	mov dword ptr [rbx + 68], r13d
.L71ee4:
	inc r14d
	jmp .L71e9e
.L71ee9:
	mov r14d, dword ptr [rbp - 76]
	lea r15, [rbx + 140]
.L71ef4:
	mov eax, r14d
	and eax, 4
	or eax, dword ptr [rbp - 164]
	je .L71f1c
	movzx eax, word ptr [rbx + 90]
	movzx ecx, byte ptr [rbp - 198]
	and eax, -4
	and ecx, 3
	or ecx, eax
	xor ecx, 2
	mov word ptr [rbx + 90], cx
.L71f1c:
	mov r13, qword ptr [rbp - 88]
	test r14b, 8
	je .L71fbc
	mov eax, dword ptr [rip + spooner_catalog_page_offset]
	and word ptr [rbx + 90], 0
	inc eax
	mov dword ptr [rbx + 76], eax
	mov rax, qword ptr [rbp - 440]
	mov dword ptr [rbx + 80], eax
	movsxd rax, dword ptr [rip + spooner_catalog_item_index]
	cmp rax, 2
	jl .L71f80
	mov rcx, qword ptr [rip + spooner_catalog_categories]
	mov rdx, rax
	shl rdx, 5
	vmovups xmm0, xmmword ptr [rcx + rdx - 56]
	vmovaps xmmword ptr [rbp - 1040], xmm0
	mov rcx, qword ptr [rcx + rdx - 40]
	mov qword ptr [rbp - 1024], rcx
	mov byte ptr [rbp - 1016], 0
.L71f80:
	lea r14, [rbx + 168]
	test eax, eax
	je .L71f99
	cmp eax, 1
	jne .L71faa
	lea rdi, [rip + aRecent]
	jmp .L71fa0
.L71f99:
	lea rdi, [rip + aFavouriteObjec]
.L71fa0:
	call translate_text
	mov rdx, rax
	jmp .L71fb1
.L71faa:
	lea rdx, [rbp - 1040]
.L71fb1:
	mov rdi, r15
	mov rsi, r14
	call copy_utf8_string
.L71fbc:
	mov rdx, qword ptr [rip + editor_message_text]
	test rdx, rdx
	je .L71ffe
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + spooner_int_2cadec]
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 60
	pop rcx
	push 120
	pop rsi
	cmove esi, ecx
	cmp eax, esi
	jae .L71ffe
	lea rdi, [rbx + 168]
	add rbx, 224
	mov rsi, rbx
	call copy_utf8_string
.L71ffe:
	mov eax, dword ptr [rip + spooner_double_buffer_index]
	cmp eax, -1
	push 2
	pop rax
	je .L72014
	mov eax, dword ptr [rip + spooner_double_buffer_index]
	inc eax
.L72014:
	mov dword ptr [rip + spooner_double_buffer_index], eax
	xor r14d, r14d
	movsxd rbx, dword ptr [rbp - 48]
	mov al, byte ptr [rip + spooner_byte_2cad7a]
	mov r15, rbx
	sar r15, 63
	and r15, r13
	cmove r14, r13
	cmp qword ptr [rbp - 72], 0
	sete cl
	test al, al
	setne dl
	or dl, cl
	je .L72079
	mov r12, qword ptr [rbp - 64]
	test r12d, 134283264
	je .L721fd
	xor edi, edi
	bt r12d, 16
	setae dil
	call undo_or_redo_edit
	cmp byte ptr [rip + spooner_byte_2cad7a], 0
	jne .L72205
	jmp .L7387e
.L72079:
	mov r14, qword ptr [rbp - 64]
	mov r15b, byte ptr [rbp - 49]
	mov eax, 265
	bextr eax, r14d, eax
	and al, r15b
	cmp al, 1
	jne .L72102
	mov edi, dword ptr [rbp - 44]
	call is_object_kind
	test eax, eax
	je .L72102
	movzx esi, byte ptr [rip + placement_option_bits]
	lea r14, [rbp - 224]
	mov rdi, r14
	call compose_placement_state
	mov rdi, qword ptr [rip + spooner_long_2e3958]
	mov ecx, dword ptr [rip + spooner_int_2e3998]
	lea rdx, [rip + spooner_data_2e39b9]
	push 1
	pop r8
	mov rsi, r14
	mov r14, qword ptr [rbp - 64]
	call spawn_catalog_object
	test eax, eax
	je .L72102
	vcvttss2si esi, dword ptr [rbp - 224]
	vcvttss2si edx, dword ptr [rbp - 220]
	vcvttss2si ecx, dword ptr [rbp - 216]
	lea rdi, [rip + aSpmCopyPutAtDD]
	xor eax, eax
	call write_log_line
.L72102:
	mov eax, 281
	bextr eax, r14d, eax
	and al, r15b
	mov r15, qword ptr [rbp - 72]
	cmp al, 1
	push -1
	pop r13
	jne .L72167
	mov eax, dword ptr [rip + placement_third_value]
	mov rdx, qword ptr [rip + placement_scale_values]
	mov ecx, dword ptr [rip + placement_alpha_and_step]
	lea rdi, [rip + aRotationAndSiz]
	mov dword ptr [rip + edit_start_position_z], eax
	mov qword ptr [rip + edit_start_position_xy], rdx
	mov dword ptr [rip + edit_start_flags], ecx
	mov dword ptr [rip + spooner_int_2cadb0], 1
	call translate_text
	mov rdi, rax
	call set_editor_message
	push 3
	pop rdi
	call play_ui_sound
.L72167:
	cmp byte ptr [rbp - 49], 0
	je .L724db
	mov esi, dword ptr [rbp - 744]
	mov edx, dword ptr [rbp - 740]
	mov eax, esi
	or eax, edx
	je .L724c5
	mov rdi, qword ptr [rip + spooner_long_2e3958]
	lea rcx, [rbp - 1040]
	call step_catalog_selection
	movzx esi, byte ptr [rip + placement_option_bits]
	lea rdi, [rbp - 224]
	mov r14, rax
	call compose_placement_state
	vmovaps xmm0, xmmword ptr [rip + edited_entity_handle]
	vmovups xmmword ptr [rip + previous_selected_entity], xmm0
	test r14, r14
	je .L724a5
	lea rsi, [rbp - 224]
	lea rdx, [rbp - 1040]
	push 2
	pop r8
	mov rdi, r14
	xor ecx, ecx
	call spawn_catalog_object
	mov r14, qword ptr [rbp - 64]
	test eax, eax
	je .L724c5
	lea rdi, [rip + aCopying]
	jmp .L724b0
.L721fd:
	test al, al
	je .L72290
.L72205:
	test r12b, 2
	je .L7226b
	mov rbx, qword ptr [rip + long_2ed450]
	mov eax, dword ptr [rip + is_placement_alternate_mode]
	cmp eax, 1
	push 6
	pop rsi
	sbb esi, -1
	lea rdi, [rbp - 592]
	call compose_placement_state
	test rbx, rbx
	je .L72253
	mov rax, qword ptr [rip + spooner_data_2e38a8]
	or rax, qword ptr [rip + edited_entity_handle]
	jne .L7235b
	cmp qword ptr [rip + spooner_long_2e38b0], rbx
	je .L7235b
.L72253:
	lea rdi, [rip + aStillLoading]
.L7225a:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L72267:
	mov r12, qword ptr [rbp - 64]
.L7226b:
	test r12b, 4
	je .L7387e
	and qword ptr [rip + long_2ed450], 0
	xor eax, eax
	mov byte ptr [rip + spooner_byte_2cad7a], al
	mov byte ptr [rip + is_catalog_selection_changed], al
	jmp .L72d6a
.L72290:
	mov rax, r15
	or rax, r14
	sete r12b
	je .L722f4
	mov rax, qword ptr [rbp - 64]
	and eax, 33554432
	je .L722f4
	lea rcx, [rbp - 212]
	lea rdi, [rip + aRotationAndSiz]
	mov eax, dword ptr [rcx + 8]
	mov rdx, qword ptr [rcx]
	movsx ecx, word ptr [rbp - 200]
	mov dword ptr [rip + edit_start_position_z], eax
	mov qword ptr [rip + edit_start_position_xy], rdx
	mov dword ptr [rip + edit_start_flags], ecx
	mov dword ptr [rip + spooner_int_2cadb0], 1
	call translate_text
	mov rdi, rax
	call set_editor_message
	push 3
	pop rdi
	call play_ui_sound
.L722f4:
	bt qword ptr [rbp - 64], 32
	setae al
	or al, r12b
	je .L72bd1
	test r12b, r12b
	jne .L73797
	test dword ptr [rbp - 64], 16777232
	je .L73311
	mov esi, dword ptr [rbp - 44]
	test r14, r14
	cmove r14, r15
	test r15, r15
	je .L73362
	push -1
	pop rdx
	mov rdi, r13
	call get_entity_display_name
	bt dword ptr [rbp - 64], 24
	mov rbx, rax
	mov al, 7
	jb .L733e6
	cmp dword ptr [rip + is_placement_alternate_mode], 0
	setne al
	or al, 6
	jmp .L733e6
.L7235b:
	test rax, rax
	je .L72dd1
	call count_occupied_spooner_slots
	cmp eax, 31
	jg .L72d87
	call has_free_object_slot
	test eax, eax
	je .L72d87
	lea rdi, [rbp - 1312]
	call place_held_object
	movsxd rsi, eax
	mov r15d, eax
	mov rdx, rsi
	shl rdx, 4
	add rdx, qword ptr [rip + spawned_entity_handles]
	push 1
	pop rcx
	mov edi, ecx
	call get_spawned_entity_state
	movzx ecx, word ptr [rbp - 568]
	test rax, rax
	je .L723b9
	mov word ptr [rax + 56], cx
.L723b9:
	movsx r14d, cx
	push 1
	pop r12
	lea rdx, [rbp - 592]
	mov edi, r12d
	mov esi, r15d
	call apply_entity_state
	lea r13, [rbp - 1040]
	mov esi, r12d
	mov edx, r12d
	mov ecx, r15d
	mov rdi, r13
	call build_undo_entry
	mov rdi, r13
	call push_undo_entry
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rip + data_2ed3b8], rbx
	lea r15, [rbp - 1312]
	mov rdi, rbx
	vmovaps xmmword ptr [rip + edited_entity_handle], xmm0
	mov rsi, r15
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, -9
	mov dword ptr [rip + int_2ed3c0], eax
	call add_recent_model
	cmp dword ptr [rip + spooner_catalog_item_index], 1
	mov eax, 0
	je .L7243b
	mov eax, dword ptr [rip + spooner_catalog_page_offset]
.L7243b:
	vmovss xmm0, dword ptr [rip + raycast_hit_position_z]
	vcvttss2si edx, dword ptr [rbp - 592]
	vcvttss2si ecx, dword ptr [rbp - 588]
	vcvttss2si r8d, dword ptr [rbp - 584]
	test byte ptr [rbp - 566], 1
	mov dword ptr [rip + spooner_catalog_page_offset], eax
	lea rax, [rip + data_265828]
	lea r11, [rip + aFrozen]
	lea rdi, [rip + aSpmPlaceSAtDDD]
	mov rsi, r15
	mov r9d, r14d
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	cmove r11, rax
	xor eax, eax
	vcvttss2si r10d, xmm0
	push r11
	push r10
	call write_log_line
	pop rax
	pop rcx
	jmp .L72267
.L724a5:
	mov r14, qword ptr [rbp - 64]
	lea rdi, [rip + aStillLoading]
.L724b0:
	call translate_text
	mov rdi, rax
	call set_editor_message
	push 2
	pop rdi
	call play_ui_sound
.L724c5:
	bt r14d, 30
	jb .L725ac
	bt r14d, 10
	jb .L727b4
.L724db:
	mov bl, byte ptr [rbp - 49]
	bt r14d, 14
	jae .L727e4
	vmovss xmm1, dword ptr [rip + placement_position_z]
	vmovsd xmm0, qword ptr [rip + placement_position_xy]
	lea rdi, [rbp - 592]
	lea rsi, [rbp - 848]
	lea rcx, [rip + edited_entity_handle]
	vaddss xmm1, xmm1, dword ptr [rip + held_object_height_offset]
	vaddss xmm1, xmm1, dword ptr [rip + int_23fd10]
	vmovsd qword ptr [rdi], xmm0
	vmovsd qword ptr [rsi], xmm0
	vmovss dword ptr [rdi + 8], xmm1
	vaddss xmm1, xmm1, dword ptr [rip + int_23fd20]
	vmovss dword ptr [rsi + 8], xmm1
	push 19
	pop rdx
	lea r8, [rbp - 1040]
	xor r9d, r9d
	call raycast_between_points
	test eax, eax
	je .L727d0
	vmovss xmm0, dword ptr [rbp - 1032]
	cmp dword ptr [rbp - 164], 0
	mov rcx, qword ptr [rbp - 1040]
	vsubss xmm0, xmm0, dword ptr [rip + held_object_height_offset]
	sete al
	vmovss dword ptr [rip + placement_position_z], xmm0
	and dword ptr [rip + placement_surface_normal_value], 0
	mov dword ptr [rip + has_placement_surface_hit], 1
	mov qword ptr [rip + spooner_long_2e38f8], rcx
	mov ecx, dword ptr [rbp - 1032]
	or bl, al
	mov dword ptr [rip + placement_base_height], ecx
	jne .L72801
	jmp .L7387e
.L725ac:
	vmovss xmm0, dword ptr [rip + grab_offset_x]
	vmovss xmm1, dword ptr [rip + grab_offset_y]
	vmovss xmm2, dword ptr [rip + grab_offset_z]
	vmovss xmm3, dword ptr [rip + int_23fe98]
	xor eax, eax
	lea r14, [rbp - 460]
.L725d5:
	cmp rax, 3
	je .L72610
	vmulss xmm4, xmm1, dword ptr [rbp + 4*rax - 484]
	vfmadd231ss xmm4, xmm0, dword ptr [rbp + 4*rax - 496]
	vfnmadd231ss xmm4, xmm2, dword ptr [rbp + 4*rax - 472]
	vfmadd213ss xmm4, xmm3, dword ptr [rbp + 4*rax - 460]
	vmovss dword ptr [rbp + 4*rax - 524], xmm4
	inc rax
	jmp .L725d5
.L72610:
	lea rbx, [rbp - 524]
	mov rsi, r14
	mov rdi, rbx
	call get_distance_between_points
	lea r9, [rbp - 336]
	and dword ptr [rbp - 320], 0
	lea rcx, [rip + edited_entity_handle]
	vmovss dword ptr [rbp - 128], xmm0
	and qword ptr [r9], 0
	push 31
	pop rdx
	lea r8, [rbp - 688]
	mov rdi, r14
	mov rsi, rbx
	call raycast_between_points
	vmovss xmm0, dword ptr [rbp - 128]
	xor ecx, ecx
.L7265c:
	cmp rcx, 3
	je .L72686
	vmovss xmm1, dword ptr [rbp + 4*rcx - 524]
	vsubss xmm1, xmm1, dword ptr [rbp + 4*rcx - 460]
	vdivss xmm1, xmm1, xmm0
	vmovss dword ptr [rbp + 4*rcx - 724], xmm1
	inc rcx
	jmp .L7265c
.L72686:
	mov r12, qword ptr [rbp - 336]
	test r12, r12
	jne .L726cc
	test eax, eax
	je .L726a5
	lea rdi, [rbp - 688]
	mov rsi, r14
	call get_distance_between_points
.L726a5:
	lea rsi, [rbp - 724]
	mov rdi, r14
	xor edx, edx
	mov rcx, r15
	call find_aimed_entity
	mov r12, rax
	mov qword ptr [rbp - 336], rax
	test rax, rax
	je .L72e23
.L726cc:
	xor ebx, ebx
	lea r14, [rbp - 320]
	lea r15, [rbp - 700]
	mov eax, r13d
.L726df:
	cmp ebx, 79
	ja .L72702
	test eax, eax
	jns .L72702
	mov edi, ebx
	mov rsi, r14
	mov rdx, r15
	call get_listed_entity
	cmp rax, r12
	mov eax, r13d
	cmove eax, ebx
	inc ebx
	jmp .L726df
.L72702:
	test eax, eax
	js .L72b6a
.L7270a:
	mov ebx, dword ptr [rbp - 320]
	mov r14d, dword ptr [rbp - 700]
	mov edi, ebx
	mov esi, r14d
	call get_tracked_entity_slot
	mov edi, ebx
	mov esi, r14d
	mov rdx, rax
	xor ecx, ecx
	mov dword ptr [rbp - 160], ebx
	mov dword ptr [rbp - 144], r14d
	mov qword ptr [rbp - 128], rax
	call get_spawned_entity_state
	mov r14, rax
	lea r13, [rbp - 400]
	lea rbx, [rip + edited_entity_handle]
.L72752:
	test r14, r14
	je .L72831
	cmp byte ptr [r14 + 62], 0
	je .L72831
	and dword ptr [rbp - 400], 0
	add r14, 16
	mov rsi, r13
	mov rdi, r14
	call find_tracked_entity_slot
	mov rdi, r14
	mov rsi, rbx
	mov r15d, eax
	call is_same_handle
	test eax, eax
	jne .L72d0e
	test r15d, r15d
	js .L727af
	mov edi, dword ptr [rbp - 400]
	mov esi, r15d
	mov rdx, r14
	xor ecx, ecx
	call get_spawned_entity_state
	mov r14, rax
	jmp .L72752
.L727af:
	xor r14d, r14d
	jmp .L72752
.L727b4:
	cmp dword ptr [rip + is_edit_of_spawned_copy], 0
	mov edi, dword ptr [rbp - 44]
	je .L72d1a
	mov esi, ebx
	call delete_tracked_slot_entity
	jmp .L72d28
.L727d0:
	lea rdi, [rip + aNoGroundBelow]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L727e4:
	test bl, bl
	je .L727f4
	bt r14d, 8
	jb .L72801
	jmp .L7387e
.L727f4:
	cmp dword ptr [rbp - 164], 0
	jne .L7387e
.L72801:
	mov edi, dword ptr [rbp - 44]
	mov esi, dword ptr [rbp - 48]
	call get_entity_record_index
	lea rdi, [rip + edited_entity_handle]
	xor esi, esi
	mov dword ptr [rip + spooner_selected_record_index], eax
	call set_highlighted_entity
	mov byte ptr [rip + is_spooner_property_changed], 0
	call finish_placing_entity
	jmp .L7387e
.L72831:
	lea rax, [rbp - 1040]
	lea rsi, [rip + current_undo_entry]
	mov ecx, 176
	mov rdi, rax
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov byte ptr [rax + 124], 8
	mov rdx, qword ptr [rbp - 128]
	cmp dword ptr [rip + is_edit_of_spawned_copy], 0
	mov rcx, qword ptr [rdx]
	mov qword ptr [rax + 16], rcx
	mov rcx, qword ptr [rdx + 8]
	mov qword ptr [rax + 24], rcx
	je .L728ad
	mov r15b, 1
	lea rbx, [rbp - 972]
	mov byte ptr [rbx + 56], r15b
	push 7
	pop rsi
	mov rdi, rbx
	call compose_placement_state
	vmovups xmm0, xmmword ptr [rbx]
	vmovups xmm1, xmmword ptr [rbx + 12]
	lea r14, [rbp - 1040]
	mov rdi, r14
	vmovups xmmword ptr [rbx - 16], xmm1
	vmovups xmmword ptr [rbx - 28], xmm0
	call push_undo_entry
	mov byte ptr [r14 + 124], 8
	mov byte ptr [rbx + 60], r15b
.L728ad:
	mov rdi, qword ptr [rbp - 72]
	lea rbx, [rbp - 592]
	lea r15, [rbp - 1024]
	mov rsi, rbx
	call copy_scaled_entity_matrix
	lea r14, [rbp - 848]
	mov rdi, r12
	mov rsi, r14
	call copy_scaled_entity_matrix
	lea rdx, [rbp - 304]
	lea rcx, [rbp - 736]
	mov rdi, rbx
	mov rsi, r14
	call decompose_matrix_to_transform
	vmovss xmm1, dword ptr [rip + int_24022c]
	vmovss xmm2, dword ptr [rip + int_240138]
	lea r8, [rbp - 940]
	xor eax, eax
	vxorps xmm0, xmm0, xmm0
.L7290f:
	cmp rax, 3
	je .L72965
	vmovss xmm3, dword ptr [rbp + 4*rax - 304]
	vcmpltss xmm4, xmm3, xmm0
	vblendvps xmm4, xmm2, xmm1, xmm4
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xb9,0x25,0xce,0xe0,0x1c,0x00
.else
	.byte 0xc4,0xe2,0x61,0xb9,0x25,0x0f,0xe4,0x1c,0x00
.endif
	vmovss xmm3, dword ptr [rbp + 4*rax - 736]
	vcvttss2si ecx, xmm4
	vcmpltss xmm4, xmm3, xmm0
	vblendvps xmm4, xmm2, xmm1, xmm4
	vaddss xmm3, xmm3, xmm4
	mov dword ptr [rbp + 4*rax - 940], ecx
	vcvttss2si ecx, xmm3
	mov dword ptr [rbp + 4*rax - 928], ecx
	inc rax
	jmp .L7290f
.L72965:
	mov r14d, dword ptr [rip + edited_entity_index]
	mov ebx, dword ptr [rip + edited_entity_list]
	lea rdi, [rip + edited_entity_handle]
	mov ecx, 328
	xor eax, eax
	mov rdx, r15
	rep stosb byte ptr es:[rdi], al
	mov rcx, r8
	mov edi, ebx
	mov esi, r14d
	call restore_removed_spooner_object
	test eax, eax
	je .L72dc8
	lea r15, [rbp - 1040]
	mov rdi, r15
	call push_undo_entry
	mov r11d, dword ptr [r15 + 108]
	mov r9d, dword ptr [r15 + 100]
	mov r10d, dword ptr [r15 + 104]
	mov ecx, dword ptr [rbp - 160]
	mov r8d, dword ptr [rbp - 144]
	lea rdi, [rip + aSpmAttachDDToD]
	mov esi, ebx
	mov edx, r14d
	xor eax, eax
	push r11
	push r10
	call write_log_line
	pop rax
	pop rcx
	lea rdi, [rip + aAttached]
	call translate_text
	mov rdi, rax
	call set_editor_message
	push 3
	jmp .L73878
.L729f6:
	xor r12d, r12d
.L729f9:
	mov r15, qword ptr [rbp - 72]
	lea rdi, [rbp - 460]
	lea rsi, [rip + spooner_long_2cae20]
	call get_distance_between_points
	vucomiss xmm0, dword ptr [rip + int_240980]
	ja .L72a3b
	lea rsi, [rip + spooner_long_2cae2c]
	lea rdi, [rbp - 240]
	call dot_product_3d_106b1c
	vmovss xmm1, dword ptr [rip + int_2403f0]
	vucomiss xmm1, xmm0
	jbe .L72a47
.L72a3b:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + highlighted_entity_handle], xmm0
.L72a47:
	cmp dword ptr [rip + has_spooner_carried_entity], 0
	setne al
	and al, r12b
	cmp al, 1
	jne .L72a7d
	lea rdi, [rip + spooner_carried_entity]
	call get_entity_from_handle
	mov qword ptr [rbp - 88], rax
	test rax, rax
	je .L72a7d
	or dword ptr [rbp - 304], -1
	push -1
	pop r14
	jmp .L72afe
.L72a7d:
	test r15, r15
	jne .L72ace
	cmp dword ptr [rip + has_spooner_carried_entity], 0
	sete al
	test r12b, al
	jne .L72ace
	mov rax, qword ptr [rip + spooner_data_2cadf8]
	or rax, qword ptr [rip + highlighted_entity_handle]
	je .L73101
	mov edi, dword ptr [rip + spooner_selected_record_index]
	lea rsi, [rbp - 304]
	call get_spawned_entity_slot
	lea rsi, [rip + highlighted_entity_handle]
	mov rdi, rax
	call is_same_handle
	test eax, eax
	je .L73101
.L72ace:
	mov r14d, dword ptr [rip + spooner_selected_record_index]
	mov qword ptr [rbp - 88], 0
	mov dword ptr [rbp - 304], r14d
.L72ae4:
	test r14d, r14d
	js .L72afe
	lea rsi, [rbp - 44]
	lea rdx, [rbp - 48]
	mov edi, r14d
	call get_listed_entity
	mov rbx, rax
	jmp .L72b00
.L72afe:
	xor ebx, ebx
.L72b00:
	test r15, r15
	je .L72b24
	test rbx, rbx
	jne .L72b24
	call finish_placing_entity
	push 1
	pop rax
	lea rcx, [rip + edited_entity_handle]
	mov dword ptr [rbp - 76], eax
	xor r15d, r15d
	jmp .L72e49
.L72b24:
	test rbx, rbx
	je .L72e3c
	mov dword ptr [rip + spooner_selected_record_index], r14d
	mov r14d, dword ptr [rbp - 44]
	mov r15d, dword ptr [rbp - 48]
	mov edi, r14d
	mov esi, r15d
	call get_tracked_entity_slot
	mov esi, r15d
	mov r15, qword ptr [rbp - 72]
	mov edi, r14d
	mov rdx, rbx
	xor ecx, ecx
	mov qword ptr [rbp - 104], rax
	call get_entity_action_flags
	or eax, 2
	mov dword ptr [rbp - 76], eax
	jmp .L72e4d
.L72b6a:
	lea rbx, [rbp - 400]
	vxorps xmm0, xmm0, xmm0
	mov eax, GAME_CODE_C962F0
	mov rdi, r12
	xor edx, edx
	mov rsi, rbx
	vmovaps xmmword ptr [rbx], xmm0
	call rax
	mov rdi, r12
	mov rsi, rbx
	call take_aimed_entity
	cmp eax, -2
	jne .L72d93
	lea rdi, [rip + aCopyingPressAg]
	call translate_text
	mov rdi, rax
	call set_editor_message
	jmp .L7387e
.L72bb5:
	or eax, 2
.L72bb8:
	mov dword ptr [rbp - 76], eax
	push 7
	pop rax
	mov r15, qword ptr [rbp - 72]
	mov dword ptr [rbp - 108], eax
	mov qword ptr [rbp - 88], r14
	mov rbx, r12
	jmp .L701b8
.L72bd1:
	test r14, r14
	lea rbx, [rbp - 1040]
	cmovne r15, r14
	lea r14, [rbp - 592]
	mov rsi, rbx
	mov rdi, r15
	mov rdx, r14
	call get_entity_bounds
	vmovss xmm1, dword ptr [r14 + 4]
	vmovss xmm0, dword ptr [r14]
	movsx eax, word ptr [rbp - 200]
	lea rcx, [rip + spooner_aim_position]
	vsubss xmm1, xmm1, dword ptr [rbx + 4]
	vsubss xmm0, xmm0, dword ptr [rbx]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	vcvtsi2ss xmm1, xmm15, eax
	xor eax, eax
	vmulss xmm0, xmm0, xmm1
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	vaddss xmm0, xmm0, dword ptr [rip + int_240034]
.L72c4d:
	cmp rax, 12
	je .L72c7e
	vmovaps xmm2, xmm1
	cmp rax, 8
	je .L72c62
	vmulss xmm2, xmm0, dword ptr [rax + rcx]
.L72c62:
	vmovss xmm3, dword ptr [rbp + rax - 224]
	vsubss xmm2, xmm3, xmm2
	vmovss dword ptr [rbp + rax - 848], xmm2
	add rax, 4
	jmp .L72c4d
.L72c7e:
	lea rdi, [rip + aSpmLandBesideI]
	xor eax, eax
	call write_log_line
	lea rdi, [rbp - 848]
	call move_focus_to_point
	jmp .L7387e
.L72c9d:
	mov ax, 4
.L72ca1:
	mov rdi, qword ptr [rbp - 88]
	mov word ptr [rbx + 88], ax
	call is_ped_safe_to_use
	mov r12b, 1
	test eax, eax
	jne .L71ded
	mov r13, qword ptr [rbp - 88]
	vxorps xmm0, xmm0, xmm0
	jmp .L71e11
.L72cc6:
	lea rbx, [rip + spawned_ped_handles]
	xor edi, edi
	lea r14, [rip + current_vehicle_handle]
	xor r12d, r12d
.L72cd9:
	mov r13b, 1
	cmp r12, 7
	ja .L6f16a
	test rdi, rdi
	jne .L6f16a
	mov rdi, rbx
	mov rsi, r14
	call is_same_handle
	test eax, eax
	mov edi, 0
	cmovne rdi, rbx
	inc r12
	add rbx, 16
	jmp .L72cd9
.L72d0e:
	lea rdi, [rip + aThatOneHangsOn]
	jmp .L72e2a
.L72d1a:
	lea rdx, [rip + edited_entity_original_state]
	mov esi, ebx
	call apply_entity_state
.L72d28:
	mov eax, dword ptr [rip + is_edit_of_spawned_copy]
	test eax, eax
	je .L72d48
	cmp byte ptr [rip + spooner_byte_2e39b8], 0
	je .L72d48
	xor edi, edi
	call undo_or_redo_edit
	mov eax, dword ptr [rip + is_edit_of_spawned_copy]
.L72d48:
	test eax, eax
	lea rax, [rip + data_265828]
	lea rsi, [rip + aTheCopyIsDelet]
	lea rdi, [rip + aSpmCancelS]
	cmove rsi, rax
	xor eax, eax
	call write_log_line
.L72d6a:
	push 4
	pop rdi
	call play_ui_sound
	lea rdi, [rip + edited_entity_handle]
	mov ecx, 328
	xor eax, eax
	rep stosb byte ptr es:[rdi], al
	jmp .L7387e
.L72d87:
	lea rdi, [rip + aNoFreePlaceDel]
	jmp .L7225a
.L72d93:
	test eax, eax
	js .L7387e
	lea rsi, [rbp - 320]
	lea rdx, [rbp - 700]
	mov edi, eax
	call get_listed_entity
	mov qword ptr [rbp - 336], rax
	test rax, rax
	je .L7387e
	mov r12, rax
	jmp .L7270a
.L72dc8:
	lea rdi, [rip + aNothingToAttac]
	jmp .L72e2a
.L72dd1:
	xor r14d, r14d
	lea rsi, [rbp - 592]
	lea rdx, [rbp - 1312]
	push 1
	pop r8
	mov rdi, rbx
	xor ecx, ecx
	call spawn_catalog_object
	test eax, eax
	je .L72267
	lea rsi, [rbp - 1312]
	mov rdi, rbx
	call add_recent_model
	cmp dword ptr [rip + spooner_catalog_item_index], 1
	je .L72e17
	mov r14d, dword ptr [rip + spooner_catalog_page_offset]
.L72e17:
	mov dword ptr [rip + spooner_catalog_page_offset], r14d
	jmp .L72267
.L72e23:
	lea rdi, [rip + aAimAtTheThingI]
.L72e2a:
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L7387e
.L72e3c:
	push 1
	pop rax
	lea rcx, [rip + edited_entity_handle]
	mov dword ptr [rbp - 76], eax
.L72e49:
	mov qword ptr [rbp - 104], rcx
.L72e4d:
	movzx eax, r12b
	push 2
	pop rcx
	mov r14, qword ptr [rbp - 96]
	sub ecx, eax
	xor eax, eax
	test rbx, rbx
	cmovne eax, ecx
	mov dword ptr [rbp - 108], eax
	jne .L73015
	mov r12, qword ptr [rbp - 88]
	test r12, r12
	je .L73015
	or dword ptr [rbp - 48], -1
	xor ecx, ecx
	mov al, byte ptr [r12 + 48]
	cmp al, 3
	sete cl
	inc ecx
	cmp al, 2
	push 4
	pop rax
	cmove ecx, eax
	mov eax, 4294967040
	mov dword ptr [rbp - 44], ecx
	and eax, dword ptr [rip + spooner_dpad_input_word]
	cmp eax, 1792
	jne .L72eba
	lea rsi, [rbp - 624]
	mov rdi, r12
	call claim_entity_for_script
	test eax, eax
	jne .L72ecd
.L72eba:
	lea rsi, [rbp - 624]
	mov eax, GAME_CODE_C962F0
	mov rdi, r12
	xor edx, edx
	call rax
.L72ecd:
	lea rsi, [rbp - 624]
	mov rdi, r12
	mov qword ptr [rbp - 104], rsi
	call get_removal_block_reason
	mov edi, dword ptr [rbp - 44]
	mov dword ptr [rip + removal_block_reason_code], eax
	push -1
	pop rbx
	mov esi, ebx
	mov rdx, r12
	mov ecx, eax
	call get_entity_action_flags
	cmp dword ptr [rip + removal_block_reason_code], 0
	mov edx, eax
	push 4
	pop rax
	mov dword ptr [rbp - 108], eax
	jne .L72f25
	mov eax, 4294967040
	and eax, dword ptr [rip + spooner_dpad_input_word]
	xor ecx, ecx
	cmp eax, 1792
	setne cl
	lea eax, [rcx + rcx + 1]
	mov dword ptr [rbp - 108], eax
.L72f25:
	or edx, 2
	xor eax, eax
	lea rcx, [rip + spooner_data_2798cb]
	mov dword ptr [rbp - 76], edx
.L72f34:
	cmp rax, 7
	je .L72f4a
	movzx edx, byte ptr [rax + rcx]
	bt r13, rdx
	cmovb ebx, edx
	inc rax
	jmp .L72f34
.L72f4a:
	test ebx, ebx
	jns .L72f68
	cmp dword ptr [rbp - 164], 0
	je .L7300d
	cmp byte ptr [rip + is_spooner_property_changed], 0
	jne .L7300d
.L72f68:
	mov rdi, qword ptr [rbp - 88]
	lea rsi, [rbp - 624]
	mov qword ptr [rbp - 104], rsi
	call take_aimed_entity
	cmp eax, -2
	jne .L72fa2
	inc ebx
	lea rdi, [rip + aCopying]
	mov dword ptr [rip + spooner_property_index], ebx
	call translate_text
	mov rdi, rax
	call set_editor_message
	xor r13d, r13d
	jmp .L73009
.L72fa2:
	mov r14d, eax
	test eax, eax
	js .L73009
	lea rsi, [rbp - 44]
	lea rdx, [rbp - 48]
	mov edi, r14d
	call get_listed_entity
	test rax, rax
	je .L73009
	mov qword ptr [rbp - 72], r15
	mov r15d, dword ptr [rbp - 44]
	mov r12d, dword ptr [rbp - 48]
	mov rbx, rax
	mov edi, r15d
	mov esi, r12d
	call get_tracked_entity_slot
	mov edi, r15d
	mov r15, qword ptr [rbp - 72]
	mov esi, r12d
	mov rdx, rbx
	xor ecx, ecx
	mov qword ptr [rbp - 104], rax
	mov dword ptr [rip + spooner_selected_record_index], r14d
	call get_entity_action_flags
	or eax, 2
	mov dword ptr [rbp - 76], eax
	push 2
	pop rax
	mov r14, qword ptr [rbp - 96]
	mov dword ptr [rbp - 108], eax
	jmp .L73015
.L73009:
	or dword ptr [rbp - 48], -1
.L7300d:
	mov r14, qword ptr [rbp - 96]
	mov rbx, qword ptr [rbp - 88]
.L73015:
	mov esi, dword ptr [rbp - 48]
	test rbx, rbx
	mov qword ptr [rbp - 88], rbx
	setne al
	test esi, esi
	setns cl
	and cl, al
	cmp cl, 1
	jne .L730ac
	cmp dword ptr [rbp - 164], 0
	je .L73046
	cmp byte ptr [rip + is_spooner_property_changed], 0
	jne .L73046
	mov rbx, qword ptr [rbp - 104]
	jmp .L7305a
.L73046:
	mov rbx, qword ptr [rbp - 104]
	bt r13d, 26
	jae .L730b0
	cmp dword ptr [rip + spooner_int_2cadb0], 0
	je .L730b0
.L7305a:
	test r15, r15
	jne .L730b0
	bt dword ptr [rbp - 76], 13
	jb .L73086
	xor r15d, r15d
	jmp .L730b0
.L7306b:
	test r13, r13
	je .L73359
	xor eax, eax
	cmp byte ptr [r13 + 332], 0
	sete al
	jmp .L71de6
.L73086:
	mov edi, dword ptr [rbp - 44]
	lea rcx, [rbp - 496]
	push 1
	pop r8
	mov rbx, qword ptr [rbp - 88]
	xor r9d, r9d
	mov rdx, rbx
	call start_moving_entity
	test eax, eax
	mov esi, dword ptr [rbp - 48]
	cmovne r15, rbx
.L730ac:
	mov rbx, qword ptr [rbp - 104]
.L730b0:
	cmp qword ptr [rbp - 88], 0
	setne al
	test esi, esi
	mov rsi, qword ptr [rbp - 616]
	sets cl
	xor edx, edx
	and cl, al
	movzx eax, cl
	mov rcx, qword ptr [rbp - 624]
	test al, al
	mov dword ptr [rip + has_spooner_carried_entity], eax
	cmove rsi, rdx
	cmove rcx, rdx
	mov qword ptr [rip + spooner_carried_entity], rcx
	mov ecx, 0
	mov qword ptr [rip + spooner_long_2cadd8], rsi
	mov qword ptr [rbp - 440], rcx
	jmp .L701b8
.L73101:
	vmovsd xmm0, qword ptr [rbp - 240]
	vmovaps xmm1, xmmword ptr [rbp - 608]
	vxorps xmm4, xmm4, xmm4
	lea r14, [rbp - 1312]
	xor r15d, r15d
	mov qword ptr [rbp - 144], 0
	vxorps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 192], xmm0
	vmovss xmm0, dword ptr [rbp - 232]
	vxorps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 288], xmm0
.L7314a:
	vmovss xmm0, dword ptr [rip + int_23fd88]
	cmp r15d, 6
	je .L735c9
	xor eax, eax
.L7315e:
	cmp rax, 3
	je .L7319b
	vmovss xmm3, dword ptr [rbp + 4*rax - 460]
	vmovss xmm1, dword ptr [rbp + 4*rax - 240]
	vmovaps xmm2, xmm4
	vfmadd213ss xmm2, xmm1, xmm3
	vfmadd231ss xmm3, xmm1, xmm0
	vmovss dword ptr [rbp + 4*rax - 1040], xmm2
	vmovss dword ptr [rbp + 4*rax - 592], xmm3
	inc rax
	jmp .L7315e
.L7319b:
	lea rdi, [rbp - 1040]
	lea rsi, [rbp - 592]
	push 31
	pop rdx
	lea rcx, [rbp - 864]
	mov r8, r14
	lea r9, [rbp - 688]
	call raycast_between_points
	test eax, eax
	je .L734e9
	mov rbx, qword ptr [rbp - 688]
	test rbx, rbx
	je .L733ae
	mov al, byte ptr [rbx + 48]
	add al, -2
	cmp al, 2
	ja .L733ae
	mov rdi, qword ptr [rbx + 32]
	call is_valid_pointer
	test eax, eax
	je .L733ae
	mov rdi, rbx
	call get_entry_low_flag
	test eax, eax
	jne .L733b0
	vmovaps xmm0, xmmword ptr [rbp - 192]
	and dword ptr [rbp - 400], 0
	mov rdi, r14
	lea rsi, [rbp - 460]
	vmovlps qword ptr [rbp - 848], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 288]
	vmovss dword ptr [rbp - 840], xmm0
	call get_distance_between_points
	mov rdi, rbx
	lea rsi, [rbp - 592]
	lea rdx, [rbp - 848]
	lea rcx, [rbp - 400]
	vmovss dword ptr [rbp - 128], xmm0
	call intersect_ray_with_object_box
	vmovss xmm0, dword ptr [rip + int_23fd88]
	vxorps xmm2, xmm2, xmm2
	test eax, eax
	je .L73280
	vsubss xmm1, xmm0, dword ptr [rbp - 400]
	vaddss xmm2, xmm1, dword ptr [rip + int_2403e8]
.L73280:
	vmovss xmm1, dword ptr [rbp - 128]
	xor eax, eax
	vaddss xmm1, xmm1, dword ptr [rip + int_2403e8]
	vmaxss xmm2, xmm2, xmm1
.L73293:
	cmp rax, 3
	je .L732ba
	vmovss xmm1, dword ptr [rbp + 4*rax - 240]
	vfmadd213ss xmm1, xmm2, dword ptr [rbp + 4*rax - 460]
	vmovss dword ptr [rbp + 4*rax - 592], xmm1
	inc rax
	jmp .L73293
.L732ba:
	mov rax, qword ptr [rbp - 144]
	test rax, rax
	cmove rax, rbx
	vucomiss xmm2, dword ptr [rip + spooner_int_240468]
	mov qword ptr [rbp - 144], rax
	jae .L735c9
	vmovss dword ptr [rbp - 128], xmm2
	mov rdi, r14
	lea rsi, [rbp - 592]
	push 1
	pop rdx
	xor ecx, ecx
	mov r8, r14
	xor r9d, r9d
	call raycast_between_points
	test eax, eax
	jne .L735b6
	vmovss xmm4, dword ptr [rbp - 128]
	inc r15d
	jmp .L7314a
.L73311:
	test r15, r15
	je .L73374
	mov rax, qword ptr [rbp - 64]
	and eax, 128
	je .L73374
	mov edx, dword ptr [rbp - 44]
	lea rsi, [rbp - 624]
	push -1
	pop rcx
	mov rdi, r13
	call remove_world_entity
.L73336:
	test eax, eax
	je .L73797
	lea rdi, [rip + aDeleted]
.L73345:
	call translate_text
	mov rdi, rax
	call set_editor_message
	push 4
	jmp .L73791
.L73359:
	mov ax, 1
	jmp .L71de6
.L73362:
	cmp esi, 1
	jne .L733c8
	imul rbx, rbx, 40
	add rbx, qword ptr [rip + spooner_catalog_items]
	jmp .L733d7
.L73374:
	test r14, r14
	je .L73797
	mov rax, qword ptr [rbp - 64]
	test eax, 805306368
	je .L734f6
	bt eax, 28
	movzx eax, byte ptr [rbp - 198]
	jb .L73712
	test al, 4
	jne .L73766
	and al, -21
	or al, 4
	jmp .L7377b
.L733ae:
	xor ebx, ebx
.L733b0:
	lea rdi, [rbp - 1312]
	lea rsi, [rbp - 460]
	call get_distance_between_points
	jmp .L735cb
.L733c8:
	lea rdi, [rip + aStashBag]
	call translate_text
	mov rbx, rax
.L733d7:
	bt dword ptr [rbp - 64], 24
	mov al, 7
	jb .L733e6
	mov al, byte ptr [rbp - 198]
.L733e6:
	mov r12d, dword ptr [rbp - 44]
	mov byte ptr [rbp - 198], al
	mov edi, r12d
	call is_object_kind
	test eax, eax
	je .L7345f
	mov rax, qword ptr [r14 + 32]
	xor ecx, ecx
	mov rdi, qword ptr [rax + 96]
	cmp r12d, 3
	jne .L7341f
	movsxd rax, dword ptr [rbp - 48]
	lea rcx, [rip + tracked_spawn_slots]
	imul rax, rax, 24
	mov ecx, dword ptr [rax + rcx + 16]
.L7341f:
	mov eax, 280
	lea rsi, [rbp - 224]
	mov rdx, rbx
	bextr eax, dword ptr [rbp - 64], eax
	lea r8d, [rax + 2*rax + 2]
	call spawn_catalog_object
	test eax, eax
	je .L73797
.L73446:
	lea rdi, [rip + aCopying]
	call translate_text
	mov rdi, rax
	call set_editor_message
	jmp .L73797
.L7345f:
	test r15, r15
	je .L7347f
	lea rsi, [rbp - 624]
	mov rdi, r13
	call claim_entity_for_script
	test eax, eax
	je .L73797
	mov r12d, dword ptr [rbp - 44]
.L7347f:
	cmp dword ptr [rip + spooner_camera_switch_state], 0
	je .L734a1
.L73488:
	lea rdi, [rip + aStillLoading]
.L7348f:
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L73797
.L734a1:
	cmp r12d, 2
	jne .L73716
	mov rax, qword ptr [r14 + 32]
	mov rdi, r14
	mov rbx, qword ptr [rax + 96]
	call find_catalog_index_of_ped
	cmp dword ptr [rip + int_2ed400], 0
	jne .L73488
	dec eax
	cmp eax, 2491
	ja .L738ae
	mov edx, eax
	mov rcx, qword ptr [rip + local_player_slot_table]
	mov esi, eax
	imul rdx, rdx, 12
	mov rdi, qword ptr [rcx + rdx]
	jmp .L738b4
.L734e9:
	vmovss xmm0, dword ptr [rip + int_23fd88]
	jmp .L735c9
.L734f6:
	bt eax, 26
	jb .L73751
	bt rax, 33
	jb .L73893
	bt rax, 34
	jb .L7394c
	test eax, eax
	js .L73976
	cmp dword ptr [rbp - 744], 0
	je .L739f8
	mov rdi, qword ptr [rbp - 104]
	call get_model_hash_by_handle
	mov esi, dword ptr [rbp - 744]
	lea rcx, [rbp - 1040]
	mov rdi, rax
	xor edx, edx
	call step_catalog_selection
	test rax, rax
	je .L73ac6
	lea rsi, [rbp - 224]
	lea rdx, [rbp - 1040]
	push 6
	pop r8
	mov rdi, rax
	xor ecx, ecx
	call spawn_catalog_object
	test eax, eax
	je .L73797
	mov rsi, qword ptr [rbp - 104]
	mov eax, eax
	mov rdx, qword ptr [rip + spawn_parent_table]
	imul rax, rax, 216
	mov rcx, qword ptr [rsi]
	mov qword ptr [rdx + rax - 16], rcx
	mov rcx, qword ptr [rsi + 8]
	mov qword ptr [rdx + rax - 8], rcx
	cmp byte ptr [rbp - 1040], 0
	je .L73b53
	lea rdi, [rip + aCopying]
	jmp .L73acd
.L735b6:
	lea rdi, [rbp - 1312]
	lea rsi, [rbp - 460]
	call get_distance_between_points
.L735c9:
	xor ebx, ebx
.L735cb:
	vaddss xmm1, xmm0, dword ptr [rip + int_2407e0]
	xor r14d, r14d
	vmovss dword ptr [rbp - 192], xmm1
	push -1
	pop r15
	vmovss xmm3, dword ptr [rip + int_2408bc]
	vmovss dword ptr [rbp - 288], xmm0
.L735f2:
	cmp r14d, 80
	je .L7368b
	mov edi, r14d
	lea rsi, [rbp - 1040]
	lea rdx, [rbp - 592]
	vmovss dword ptr [rbp - 128], xmm3
	call get_listed_entity
	test rax, rax
	sete cl
	cmp rax, rbx
	setne dl
	or dl, cl
	je .L7369d
	test rax, rax
	je .L7367e
	mov rdi, rax
	lea rsi, [rbp - 460]
	lea rdx, [rbp - 240]
	lea rcx, [rbp - 1312]
	call intersect_ray_with_object_box
	test eax, eax
	je .L7367e
	vmovss xmm3, dword ptr [rbp - 1312]
	vmovss xmm4, dword ptr [rbp - 128]
	vcmpltss xmm2, xmm3, dword ptr [rbp - 192]
	vcmpltss xmm1, xmm3, xmm4
	vandps xmm1, xmm2, xmm1
	vmovd eax, xmm1
	test al, 1
	jne .L73678
	vmovaps xmm3, xmm4
.L73678:
	cmovne r15d, r14d
	jmp .L73683
.L7367e:
	vmovss xmm3, dword ptr [rbp - 128]
.L73683:
	inc r14d
	jmp .L735f2
.L7368b:
	mov dword ptr [rbp - 304], r15d
	test r15d, r15d
	js .L736aa
	mov cl, 1
	xor eax, eax
	jmp .L736d9
.L7369d:
	mov dword ptr [rbp - 304], r14d
	mov cl, 1
	xor eax, eax
	jmp .L736dc
.L736aa:
	lea rdi, [rbp - 864]
	call get_entity_from_handle
	vmovss xmm0, dword ptr [rbp - 288]
	lea rsi, [rbp - 240]
	lea rdi, [rbp - 460]
	mov rdx, rbx
	mov rcx, rax
	call find_aimed_entity
	xor ecx, ecx
.L736d9:
	mov r14d, r15d
.L736dc:
	mov rbx, qword ptr [rbp - 144]
	test rax, rax
	lea rdi, [rip + spooner_held_entity]
	cmovne rbx, rax
	test cl, cl
	cmovne rbx, rax
	call get_entity_from_handle
	mov r15, qword ptr [rbp - 72]
	xor ecx, ecx
	cmp rbx, rax
	cmovne rcx, rbx
	mov qword ptr [rbp - 88], rcx
	jmp .L72ae4
.L73712:
	xor al, 2
	jmp .L7377b
.L73716:
	cmp dword ptr [rip + ped_model_picker_choice], 0
	jns .L73745
	lea rax, [rip + forced_weapon_hash]
	cmp qword ptr [rax], 0
	jne .L73745
	call is_vehicle_spawn_pending
	test eax, eax
	jne .L73745
	mov rax, qword ptr [rip + spawn_queue_state]
	cmp dword ptr [rax], 0
	je .L73a37
.L73745:
	lea rdi, [rip + aASpawnIsOnItsW]
	jmp .L7348f
.L73751:
	cmp dword ptr [rip + spooner_int_2cadb0], 0
	jne .L73797
	lea rdi, [rip + aCopyARotationA]
	jmp .L7348f
.L73766:
	mov ecx, eax
	mov edx, eax
	or dl, 16
	and cl, -21
	test al, 16
	movzx edx, dl
	movzx eax, cl
	cmove eax, edx
.L7377b:
	mov edi, dword ptr [rbp - 44]
	lea rdx, [rbp - 224]
	mov esi, ebx
	mov byte ptr [rdx + 26], al
	call apply_edit_with_undo
	push 5
.L73791:
	pop rdi
	call play_ui_sound
.L73797:
	mov rbx, qword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 96]
	test bl, 1
	je .L737f4
	mov eax, dword ptr [rip + current_menu_page]
	test eax, eax
	setns cl
	cmp eax, -2
	sete al
	or al, cl
	jne .L737c0
	and dword ptr [rip + current_menu_page], 0
.L737c0:
	mov byte ptr [rip + spooner_byte_2cad7a], 1
	call reset_placement_defaults
	push 3
	pop rdi
	call play_ui_sound
	mov esi, dword ptr [rip + spooner_catalog_item_index]
	mov edx, dword ptr [rip + spooner_catalog_page_offset]
	mov ecx, dword ptr [rip + current_menu_page]
	lea rdi, [rip + aSpmChooseListD]
	xor eax, eax
	call write_log_line
.L737f4:
	mov edi, dword ptr [rbp - 784]
	test edi, edi
	je .L7380a
	lea rsi, [rbp - 240]
	call move_camera_to_next_spawned
.L7380a:
	cmp dword ptr [rbp - 272], 19
	jne .L73847
	test r14, r14
	je .L73847
	mov edi, dword ptr [rbp - 248]
	mov esi, dword ptr [rbp - 244]
	call get_entity_record_index
	add eax, 79
	push 80
	pop rcx
	cdq
	idiv ecx
	mov dword ptr [rip + spooner_selected_record_index], edx
	push 1
	pop rdi
	lea rsi, [rbp - 240]
	call move_camera_to_next_spawned
.L73847:
	bt ebx, 18
	jae .L73860
	lea rdi, [rip + aSpmLand]
	xor eax, eax
	call write_log_line
	call teleport_to_free_camera
.L73860:
	bt ebx, 17
	jae .L7387e
	mov dword ptr [rip + is_spooner_mode_on], 0
	inc dword ptr [rip + game_native_call_count]
	push 4
.L73878:
	pop rdi
	call play_ui_sound
.L7387e:
	add rsp, 1272
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L73893:
	lea rdi, [rip + aItIsInTheSpoon]
.L7389a:
	call translate_text
	mov rdi, rax
	call set_editor_message
.L738a7:
	push 3
	jmp .L73791
.L738ae:
	push -1
	pop rsi
	mov rdi, rbx
.L738b4:
	call request_ped_spawn_model
	cmp dword ptr [rip + ped_preview_load_state], 0
	je .L7396a
	vmovsd xmm0, qword ptr [rbp - 224]
	vmovss xmm1, dword ptr [rbp - 216]
	mov dword ptr [rip + int_2ed400], 2
	vaddps xmm0, xmm0, xmmword ptr [rip + spooner_block_2414d0]
	vmovlps qword ptr [rip + long_2ed498], xmm0
	vmovss dword ptr [rip + int_2ed4a0], xmm1
.L738f8:
	mov dword ptr [rip + spooner_camera_switch_state], r12d
	mov eax, dword ptr [rip + menu_frame_counter]
	vmovaps xmm0, xmmword ptr [rbp - 224]
	vmovups xmm2, xmmword ptr [rbp - 212]
	vmovaps xmm1, xmmword ptr [rip + current_vehicle_handle]
	mov dword ptr [rip + spooner_int_2ed90c], eax
	mov eax, dword ptr [rip + scale_target_ring_position]
	mov dword ptr [rip + spooner_saved_view_value], eax
	vmovups xmmword ptr [rip + spooner_marker_position], xmm0
	vmovups xmmword ptr [rip + spooner_data_2ed934], xmm2
	vmovups xmmword ptr [rip + spooner_pending_entity], xmm1
	jmp .L73446
.L7394c:
	mov edi, dword ptr [rbp - 44]
	mov esi, ebx
	call reset_placed_entity
	test eax, eax
	je .L73797
	lea rdi, [rip + aTheGameHasItAg]
	jmp .L73345
.L7396a:
	lea rdi, [rip + aThisModelIsNot]
	jmp .L7348f
.L73976:
	mov r14d, dword ptr [rbp - 44]
	mov esi, ebx
	mov edi, r14d
	call get_tracked_entity_slot
	mov edi, r14d
	mov esi, ebx
	mov rdx, rax
	xor ecx, ecx
	call get_spawned_entity_state
	mov r15, rax
	lea rdi, [rbp - 1040]
	push 9
	pop rsi
	mov edx, r14d
	mov ecx, ebx
	call build_undo_entry
	test r15, r15
	je .L739e0
	cmp byte ptr [r15 + 62], 2
	jb .L739e0
	vmovups xmm0, xmmword ptr [r15 + 16]
	lea rdi, [rbp - 1040]
	vmovups xmmword ptr [rdi + 16], xmm0
	vmovups xmm0, xmmword ptr [r15 + 32]
	vmovups xmmword ptr [rdi + 100], xmm0
	mov rax, qword ptr [r15 + 48]
	mov qword ptr [rdi + 116], rax
	call push_undo_entry
.L739e0:
	mov edi, r14d
	mov esi, ebx
	xor edx, edx
	call hide_spooner_slot_object
	lea rdi, [rip + aDetached]
	jmp .L7389a
.L739f8:
	test byte ptr [rbp - 64], 64
	jne .L73aed
	cmp byte ptr [rbp - 64], 0
	js .L73b44
	test byte ptr [rbp - 64], 8
	jne .L73b5a
	test byte ptr [rbp - 64], 32
	je .L73797
	shl ebx, 8
	or ebx, dword ptr [rbp - 44]
	or ebx, 65536
	mov dword ptr [rip + spooner_requested_button_bits], ebx
	jmp .L73797
.L73a37:
	mov rdi, r14
	call is_entity_vehicle
	test eax, eax
	je .L73ae1
	cmp dword ptr [rip + is_garage_spawn_pending], 0
	jne .L73ae1
	push 10
	pop rsi
	mov rdi, qword ptr [rbp - 104]
	call save_current_car_to_garage
	test eax, eax
	je .L73ae1
	push 10
	pop rdi
	call request_garage_car_spawn
	test eax, eax
	je .L73ae1
	vmovsd xmm0, qword ptr [rbp - 224]
	mov dword ptr [rip + is_spawn_request_pending], 1
	mov byte ptr [rip + is_spawn_request_busy], 1
	vmovsd qword ptr [rip + follow_anchor_position_xy], xmm0
	vmovss xmm0, dword ptr [rbp - 216]
	vaddss xmm0, xmm0, dword ptr [rip + int_2407dc]
	vmovss dword ptr [rip + follow_anchor_position_z], xmm0
	vmovss xmm0, dword ptr [rbp - 204]
	vmulss xmm0, xmm0, dword ptr [rip + int_240a68]
	vmovss dword ptr [rip + follow_anchor_heading], xmm0
	jmp .L738f8
.L73ac6:
	lea rdi, [rip + aStillLoading]
.L73acd:
	call translate_text
	mov rdi, rax
.L73ad5:
	call set_editor_message
	push 2
	jmp .L73791
.L73ae1:
	lea rdi, [rip + aThisVehicleCan]
	jmp .L7348f
.L73aed:
	lea rdx, [rbp - 224]
	mov r14d, dword ptr [rbp - 44]
	mov esi, ebx
	mov r15b, byte ptr [rdx + 26]
	mov edi, r14d
	mov eax, r15d
	xor al, 1
	mov byte ptr [rdx + 26], al
	call apply_edit_with_undo
	push 5
	pop rdi
	call play_ui_sound
	test r15b, 1
	lea rax, [rip + spooner_data_255b54]
	lea rsi, [rip + aUnfreeze]
	lea rdi, [rip + aSpmSDD]
	mov edx, r14d
	mov ecx, ebx
	cmove rsi, rax
	xor eax, eax
	call write_log_line
	jmp .L73797
.L73b44:
	mov edi, dword ptr [rbp - 44]
	mov esi, ebx
	call delete_placed_entity
	jmp .L73336
.L73b53:
	xor edi, edi
	jmp .L73ad5
.L73b5a:
	mov edi, dword ptr [rbp - 44]
	mov rdx, qword ptr [rbp - 88]
	lea rcx, [rbp - 496]
	mov esi, ebx
	xor r8d, r8d
	xor r9d, r9d
	call start_moving_entity
	test eax, eax
	je .L73797
	jmp .L738a7
	.size update_spooner_mode, . - update_spooner_mode
.endif

// Returns, or creates, the extra state record of a listed entity slot.
.ifndef FROM_C_get_spawned_entity_state
	.section .text.get_spawned_entity_state,"ax",@progbits
	.globl get_spawned_entity_state
	.type get_spawned_entity_state,@function
get_spawned_entity_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15d, ecx
	mov rbx, rdx
	mov r14d, edi
	mov r12d, esi
	cmp edi, 1
	je .L100cca
	cmp r14d, 2
	jne .L100cbc
	lea r12d, [rsi + 32]
	jmp .L100cca
.L100cbc:
	xor eax, eax
	cmp r14d, 3
	setne al
	lea r12d, [rsi + 8*rax + 64]
.L100cca:
	lea eax, [r14 - 5]
	cmp eax, -4
	setb al
	test esi, esi
	sets cl
	cmp r12d, 80
	setge dl
	or dl, cl
	or dl, al
	jne .L100dac
	mov rax, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	or rcx, rax
	je .L100dac
	mov rdx, qword ptr [rip + spawn_placement_data]
	test rdx, rdx
	setne cl
	test r15d, r15d
	sete sil
	or sil, cl
	jne .L100d42
	push 16
	pop rsi
	mov eax, GAME_CODE_9D0100
	mov edi, 6400
	call rax
	mov qword ptr [rip + spawn_placement_data], rax
	test rax, rax
	je .L100dac
	mov rdx, rax
	mov ecx, 1600
	xor eax, eax
	mov rdi, rdx
	rep stosd dword ptr es:[rdi], eax
	mov rax, qword ptr [rbx]
	jmp .L100d47
.L100d42:
	test rdx, rdx
	je .L100dac
.L100d47:
	movsxd rcx, r12d
	imul rsi, rcx, 80
	lea rcx, [rdx + rsi]
	cmp qword ptr [rdx + rsi], rax
	jne .L100d75
	mov rdx, qword ptr [rcx + 8]
	mov rsi, qword ptr [rbx + 8]
	xor eax, eax
	cmp rdx, rsi
	cmove rax, rcx
	test r15d, r15d
	je .L100dae
	cmp rdx, rsi
	jne .L100d7a
	jmp .L100dae
.L100d75:
	test r15d, r15d
	je .L100dac
.L100d7a:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rcx + 48], ymm0
	vmovups ymmword ptr [rcx + 32], ymm0
	vmovups ymmword ptr [rcx], ymm0
	mov rax, qword ptr [rbx]
	mov qword ptr [rcx], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rcx + 8], rax
	cmp r14d, 1
	jne .L100dba
	cmp dword ptr [rip + is_placement_alternate_mode], 0
	setne al
	jmp .L100dbc
.L100dac:
	xor eax, eax
.L100dae:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L100dba:
	xor eax, eax
.L100dbc:
	mov byte ptr [rcx + 58], al
	mov rax, rcx
	mov word ptr [rcx + 59], 257
	mov word ptr [rcx + 56], 100
	jmp .L100dae
	.size get_spawned_entity_state, . - get_spawned_entity_state
.endif

// Tells whether an entity is in a list of handles.
.ifndef FROM_C_is_entity_in_attach_list
	.section .text.is_entity_in_attach_list,"ax",@progbits
	.globl is_entity_in_attach_list
	.type is_entity_in_attach_list,@function
is_entity_in_attach_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, rdi
	push 40
	pop r15
	push -1
	pop r12
	push 1
	pop rbx
.L100de9:
	mov rdi, qword ptr [rip + zombie_mode_state]
	inc r12
	movsxd rax, dword ptr [rdi + 12]
	cmp r12, rax
	jge .L100e0f
	add rdi, r15
	add r15, 16
	call get_entity_from_handle
	cmp rax, r14
	jne .L100de9
	jmp .L100e11
.L100e0f:
	xor ebx, ebx
.L100e11:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size is_entity_in_attach_list, . - is_entity_in_attach_list
.endif

// Finds which list and slot holds an entity handle.
.ifndef FROM_C_find_tracked_entity_slot
	.section .text.find_tracked_entity_slot,"ax",@progbits
	.globl find_tracked_entity_slot
	.type find_tracked_entity_slot,@function
find_tracked_entity_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13, qword ptr [rdi + 8]
	mov r12, qword ptr [rdi]
	mov qword ptr [rbp - 48], rsi
	mov qword ptr [rbp - 56], r13
	or r13, r12
	push 1
	pop r14
.L100e70:
	cmp r14d, 5
	je .L100ed0
	lea eax, [r14 - 3]
	cmp eax, 2
	push 32
	pop rbx
	push 8
	pop rax
	cmovb ebx, eax
	xor r15d, r15d
.L100e89:
	cmp ebx, r15d
	je .L100eb2
	mov edi, r14d
	mov esi, r15d
	call get_tracked_entity_slot
	test r13, r13
	je .L100ead
	cmp qword ptr [rax], r12
	jne .L100ead
	mov rcx, qword ptr [rbp - 56]
	cmp qword ptr [rax + 8], rcx
	je .L100eb7
.L100ead:
	inc r15d
	jmp .L100e89
.L100eb2:
	inc r14d
	jmp .L100e70
.L100eb7:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax], r14d
.L100ebe:
	mov eax, r15d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L100ed0:
	push -1
	pop r15
	jmp .L100ebe
	.size find_tracked_entity_slot, . - find_tracked_entity_slot
.endif

// Returns the address of a handle slot in one of four entity lists.
.ifndef FROM_C_get_tracked_entity_slot
	.section .text.get_tracked_entity_slot,"ax",@progbits
	.globl get_tracked_entity_slot
	.type get_tracked_entity_slot,@function
get_tracked_entity_slot:
	dec edi
	cmp edi, 3
	ja .L100f2d
	lea rax, [rip + jpt_100EEB]
	movsxd rcx, dword ptr [rax + 4*rdi]
	add rcx, rax
	jmp rcx
	movsxd rax, esi
	shl rax, 4
	add rax, qword ptr [rip + spawned_entity_handles]
	ret
	movsxd rax, esi
	imul rcx, rax, 24
	lea rax, [rip + tracked_spawn_slots]
	jmp .L100f1a
	movsxd rcx, esi
	lea rax, [rip + spawned_ped_handles]
	shl rcx, 4
.L100f1a:
	add rax, rcx
	ret
	movsxd rax, esi
	shl rax, 4
	add rax, qword ptr [rip + bodyguard_handles]
	ret
.L100f2d:
	xor eax, eax
	ret
	.size get_tracked_entity_slot, . - get_tracked_entity_slot
.endif

// Unsure: returns the first empty of six slots.
.ifndef FROM_C_find_free_slot_of_six
	.section .text.find_free_slot_of_six,"ax",@progbits
	.globl find_free_slot_of_six
	.type find_free_slot_of_six,@function
find_free_slot_of_six:
	lea rdx, [rip + saved_place_slots]
	xor ecx, ecx
	push 6
	pop rax
.L101857:
	cmp rcx, 6
	je .L10186d
	cmp dword ptr [rdx], 0
	je .L10186b
	inc rcx
	add rdx, 32
	jmp .L101857
.L10186b:
	mov eax, ecx
.L10186d:
	ret
	.size find_free_slot_of_six, . - find_free_slot_of_six
.endif

// Finds a handle in a list of entities with saved state.
.ifndef FROM_C_find_held_entity_index
	.section .text.find_held_entity_index,"ax",@progbits
	.globl find_held_entity_index
	.type find_held_entity_index,@function
find_held_entity_index:
	mov eax, dword ptr [rip + held_entity_count]
	mov rcx, qword ptr [rip + held_entity_states]
	xor esi, esi
	mov edx, eax
	add rcx, 8
	sar edx, 31
	andn edx, edx, eax
	push -1
	pop rax
.L10191a:
	cmp rdx, rsi
	je .L10193c
	mov r8, qword ptr [rcx - 8]
	cmp r8, qword ptr [rdi]
	jne .L101931
	mov r8, qword ptr [rcx]
	cmp r8, qword ptr [rdi + 8]
	je .L10193a
.L101931:
	inc rsi
	add rcx, 24
	jmp .L10191a
.L10193a:
	mov eax, esi
.L10193c:
	ret
	.size find_held_entity_index, . - find_held_entity_index
.endif

// Records an entity's original state in the held list and adds flags.
.ifndef FROM_C_hold_entity_state
	.section .text.hold_entity_state,"ax",@progbits
	.globl hold_entity_state
	.type hold_entity_state,@function
hold_entity_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, esi
	mov r15, rdi
	call find_held_entity_index
	test eax, eax
	js .L101c26
	mov rcx, qword ptr [rip + held_entity_states]
	mov r14d, eax
.L101c16:
	mov eax, r14d
	imul rax, rax, 24
	or byte ptr [rcx + rax + 21], bl
	jmp .L101cca
.L101c26:
	mov r14d, dword ptr [rip + held_entity_count]
	xor eax, eax
	cmp ebx, 2
	setne al
	lea eax, [8*rax + 40]
	cmp r14d, eax
	jge .L101cca
	lea ecx, [r14 + 1]
	movsxd rax, r14d
	mov rdx, qword ptr [rip + held_entity_states]
	mov dword ptr [rip + held_entity_count], ecx
	imul r13, rax, 24
	mov rcx, qword ptr [r15]
	mov qword ptr [rdx + r13], rcx
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [rdx + r13 + 8], rax
	mov byte ptr [rdx + r13 + 21], 0
	push 2
	pop r12
	mov edi, NATIVE_GET_ENTITY_PROOFS
	mov rsi, r15
	mov edx, r12d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rcx, qword ptr [rip + held_entity_states]
	mov edi, NATIVE_GET_ENTITY_CAN_BE_DAMAGED
	mov rsi, r15
	mov edx, r12d
	xor r8d, r8d
	xor r9d, r9d
	mov dword ptr [rcx + r13 + 16], eax
	xor ecx, ecx
	call call_native_int
	mov rcx, qword ptr [rip + held_entity_states]
	and al, 1
	mov byte ptr [rcx + r13 + 20], al
	test r14d, r14d
	jns .L101c16
.L101cca:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size hold_entity_state, . - hold_entity_state
.endif

// Applies a task to a target entity after checks, unless it is protected.
.ifndef FROM_C_drop_object_on_target
	.section .text.drop_object_on_target,"ax",@progbits
	.globl drop_object_on_target
	.type drop_object_on_target,@function
drop_object_on_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	mov r13, rdi
	mov rdi, rsi
	mov dword ptr [rbp - 48], r8d
	mov r12, rcx
	mov r15d, edx
	mov r14, rsi
	call get_story_character_kind
	xor ebx, ebx
	test eax, eax
	je .L102689
.L102675:
	mov eax, ebx
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L102689:
	mov rdi, r14
	mov dword ptr [rbp - 44], r15d
	call is_ped_safe_to_use
	push -1
	pop rbx
	test eax, eax
	je .L102675
	call has_free_task_slots
	test eax, eax
	je .L102675
	vmovups xmm0, xmmword ptr [r13]
	mov r15, r13
	lea rsi, [rbp - 240]
	vmovaps xmmword ptr [rsi], xmm0
	push 2
	pop rdx
	lea rbx, [rbp - 80]
	mov edi, NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH
	mov rcx, rbx
	call call_native_guarded
	mov r13d, dword ptr [rbx]
	mov ebx, 0
	cmp r13d, 1862763509
	je .L102675
	lea rsi, [rbp - 112]
	mov rdi, r15
	call get_ped_vehicle
	test rax, rax
	jne .L1026f7
	mov rdi, r15
	call call_entity_task_native
.L1026f7:
	mov ecx, dword ptr [rbp - 44]
	mov rdi, r15
	mov rsi, r14
	mov edx, r13d
	call make_ped_fearless
	mov rdx, qword ptr [r15]
	mov rcx, qword ptr [r15 + 8]
	and qword ptr [rsp], 0
	push 3
	pop rsi
	push 1
	pop r8
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	xor r9d, r9d
	call call_native_with_arguments
	vmovups xmm0, xmmword ptr [r15]
	vmovups xmm1, xmmword ptr [r12]
	mov eax, dword ptr [rbp - 48]
	lea rsi, [rbp - 176]
	vmovaps xmmword ptr [rsi + 16], xmm1
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 32], rax
	mov qword ptr [rsi + 40], 16
	or qword ptr [rsi + 48], -1
	and qword ptr [rsi + 56], 0
	push 8
	pop rdx
	lea rcx, [rbp - 80]
	mov edi, NATIVE_TASK_COMBAT_PED
	call call_native_guarded
	push 1
	pop rbx
	jmp .L102675
	.size drop_object_on_target, . - drop_object_on_target
.endif

// Applies one of many entity effects, on or off, to a target.
.ifndef FROM_C_apply_toggle_to_entity
	.section .text.apply_toggle_to_entity,"ax",@progbits
	.globl apply_toggle_to_entity
	.type apply_toggle_to_entity,@function
apply_toggle_to_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 160
	mov r15d, edi
	mov rdi, rsi
	mov r14d, edx
	mov rbx, rsi
	call get_entity_from_handle
	test rax, rax
	je .L103216
	mov rdi, rax
	mov r12, rax
	call is_entity_vehicle
	test eax, eax
	je .L103216
	cmp r15d, 13
	ja .L1031b2
	mov eax, r15d
	lea rcx, [rip + jpt_102FCB]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	test r14d, r14d
	je .L102fea
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L102fea:
	mov ecx, r14d
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	jmp .L103195
	lea rsi, [rbp - 48]
	mov rdi, r12
	call get_vehicle_driver_ped
	test rax, rax
	je .L103216
	lea rdi, [rbp - 64]
	lea rsi, [rbp - 108]
	call get_player_position
	test eax, eax
	je .L103216
	call has_free_task_slots
	test eax, eax
	je .L103216
	test r14d, r14d
	je .L1032f5
	vmovups xmm1, xmmword ptr [rbx]
	lea rsi, [rbp - 192]
	vmovaps xmm0, xmmword ptr [rbp - 48]
	vmovaps xmmword ptr [rsi + 16], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vmovaps xmmword ptr [rsi], xmm0
	vmovaps xmmword ptr [rsi + 32], xmm1
	mov qword ptr [rsi + 48], 1097859072
	mov qword ptr [rsi + 56], 9453847
	mov qword ptr [rsi + 64], 1086324736
	push 9
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_TASK_VEHICLE_GO_TO_ENTITY
	jmp .L103211
	xor r14d, 1
	mov rdi, r12
	mov rsi, rbx
	mov edx, r14d
	add rsp, 160
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp set_entity_invincible
	test r14d, r14d
	je .L103226
	mov eax, dword ptr [rip + ped_toggle_choice]
	xor esi, esi
	cmp eax, 1
	sete sil
	inc esi
	jmp .L103228
	mov ecx, r14d
	xor ecx, 1
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_GRAVITY
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test r14d, r14d
	je .L103216
	vmovss xmm2, dword ptr [rip + int_23fd78]
	push 1
	pop rsi
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov rdi, rbx
	add rsp, 160
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp set_entity_velocity
	mov ecx, r14d
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	jmp .L103195
	mov ecx, r14d
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_SPECIAL_LIGHTS
	jmp .L103195
	mov ecx, r14d
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_ALL_LIGHTS_ON
	jmp .L103195
	cmp r14d, 1
	push 2
	pop rcx
	sbb rcx, 0
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_DOORS_LOCKED
	jmp .L103195
	mov rdi, rbx
	mov esi, r14d
	add rsp, 160
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp set_vehicle_doors_or_parts
	test r14d, r14d
	je .L10323f
	push 2
	pop rdx
	mov edi, NATIVE_START_VEHICLE_ALARM
	jmp .L103251
	test r14d, r14d
	je .L103249
	push 3
	pop rdx
	push -1
	pop rcx
	mov edi, NATIVE_PLAY_VEHICLE_HORN_FOR_DURATION
.L103195:
	mov rsi, rbx
.L103198:
	xor r8d, r8d
	xor r9d, r9d
	add rsp, 160
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp call_native_int
.L1031b2:
	mov eax, r15d
	xor eax, 14
	or eax, r14d
	je .L1031ed
	add r15d, -16
	cmp r15d, 3
	ja .L103216
	lea rax, [rip + jpt_1031D5]
	movsxd rcx, dword ptr [rax + 4*r15]
	add rcx, rax
	jmp rcx
	test r14d, r14d
	je .L103334
	push 4
	pop rdx
	push 90
	pop rcx
	mov edi, NATIVE_SET_ENTITY_ALPHA
	jmp .L103195
.L1031ed:
	vmovups xmm0, xmmword ptr [rbx]
	lea rsi, [rbp - 192]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rsi + 16], xmm0
	push 4
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_SET_ENTITY_ANGULAR_VELOCITY
.L103211:
	call call_native_guarded
.L103216:
	add rsp, 160
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L103226:
	xor esi, esi
.L103228:
	mov rdi, rbx
	add rsp, 160
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp set_ped_movement_override
.L10323f:
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_ALARM_TIME
	jmp .L103251
.L103249:
	push 2
	pop rdx
	mov edi, NATIVE_STOP_VEHICLE_HORN
.L103251:
	mov rsi, rbx
	xor ecx, ecx
	jmp .L103198
	lea rdi, [rbp - 48]
	lea rsi, [rbp - 64]
	call get_player_position
	test eax, eax
	je .L103216
	vmovups xmm0, xmmword ptr [rbx]
	vmovaps xmm1, xmmword ptr [rbp - 48]
	lea rsi, [rbp - 192]
	xor r15d, r15d
	test r14d, r14d
	mov eax, r14d
	sete r15b
	vmovaps xmmword ptr [rsi + 16], xmm1
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 32], rax
	push 5
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_SET_VEHICLE_DOORS_LOCKED_FOR_PED
	call call_native_guarded
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_IS_CONSIDERED_BY_PLAYER
	mov rsi, rbx
	mov rcx, r15
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	jmp .L103216
	xor eax, eax
	test r14d, r14d
	mov ecx, 1065353216
	cmove rcx, rax
	push 3
	pop rdx
	mov edi, NATIVE_SET_MUD_LEVEL_FOR_VEHICLE
	jmp .L103195
	xor ecx, ecx
	test r14d, r14d
	sete cl
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_TYRES_CAN_BURST
	jmp .L103195
.L1032f5:
	vmovaps xmm0, xmmword ptr [rbp - 48]
	vmovups xmm1, xmmword ptr [rbx]
	lea rsi, [rbp - 192]
	vmovaps xmmword ptr [rsi + 16], xmm1
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 32], 1101004800
	mov qword ptr [rsi + 40], 1065091
	and qword ptr [rsi + 48], 0
	push 7
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_TASK_VEHICLE_DRIVE_WANDER
	jmp .L103211
.L103334:
	push 2
	pop rdx
	mov edi, NATIVE_RESET_ENTITY_ALPHA
	jmp .L103251
	.size apply_toggle_to_entity, . - apply_toggle_to_entity
.endif

// Tells whether a handle is in the list of one effect.
.ifndef FROM_C_is_entity_in_effect_list
	.section .text.is_entity_in_effect_list,"ax",@progbits
	.globl is_entity_in_effect_list
	.type is_entity_in_effect_list,@function
is_entity_in_effect_list:
	movsxd rax, edi
	mov rcx, qword ptr [rip + effect_entity_lists]
	imul rax, rax, 2056
	lea rax, [rcx + rax + 8]
	mov ecx, dword ptr [rax + 2040]
	mov edx, ecx
	sar edx, 31
	andn ecx, edx, ecx
	xor edx, edx
	shl rcx, 4
.L10336d:
	cmp rcx, rdx
	je .L10338c
	mov rdi, qword ptr [rax + rdx - 8]
	cmp rdi, qword ptr [rsi]
	jne .L103386
	mov rdi, qword ptr [rax + rdx]
	cmp rdi, qword ptr [rsi + 8]
	je .L10338c
.L103386:
	add rdx, 16
	jmp .L10336d
.L10338c:
	xor eax, eax
	cmp rcx, rdx
	setne al
	ret
	.size is_entity_in_effect_list, . - is_entity_in_effect_list
.endif

// Sets an entity's velocity, optionally turned from local to world space.
.ifndef FROM_C_set_entity_velocity
	.section .text.set_entity_velocity,"ax",@progbits
	.globl set_entity_velocity
	.type set_entity_velocity,@function
set_entity_velocity:
	push rbp
	mov rbp, rsp
	sub rsp, 80
	vmovups xmm3, xmmword ptr [rdi]
	vmovaps xmmword ptr [rbp - 48], xmm3
	vxorps xmm3, xmm3, xmm3
	vmovaps xmmword ptr [rbp - 32], xmm3
	test esi, esi
	je .L103658
	lea rsi, [rbp - 48]
	push 2
	pop rdx
	lea rcx, [rbp - 80]
	mov edi, NATIVE_ACTIVATE_PHYSICS
	vmovss dword ptr [rbp - 12], xmm2
	vmovss dword ptr [rbp - 8], xmm1
	vmovss dword ptr [rbp - 4], xmm0
	call call_native_guarded
	vmovss xmm0, dword ptr [rbp - 4]
	vmovss xmm1, dword ptr [rbp - 8]
	vmovss xmm2, dword ptr [rbp - 12]
.L103658:
	lea rsi, [rbp - 48]
	vmovss dword ptr [rsi + 16], xmm0
	vmovss dword ptr [rsi + 20], xmm1
	vmovss dword ptr [rsi + 24], xmm2
	and dword ptr [rsi + 28], 0
	push 4
	pop rdx
	lea rcx, [rbp - 80]
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	call call_native_guarded
	add rsp, 80
	pop rbp
	ret
	.size set_entity_velocity, . - set_entity_velocity
.endif

// Converts a rotation to degrees and sets it on an entity.
.ifndef FROM_C_set_entity_rotation_radians
	.section .text.set_entity_rotation_radians,"ax",@progbits
	.globl set_entity_rotation_radians
	.type set_entity_rotation_radians,@function
set_entity_rotation_radians:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovsd xmm0, qword ptr [rsi]
	vbroadcastss xmm1, dword ptr [rip + int_240a68]
	lea rcx, [rbp - 16]
	mov rax, rdi
	vmulps xmm0, xmm0, xmm1
	vmovlps qword ptr [rcx], xmm0
	vmovss xmm0, dword ptr [rsi + 8]
	vmulss xmm0, xmm0, dword ptr [rip + int_240a68]
	vmovss dword ptr [rcx + 8], xmm0
	push 6
	pop rdx
	push 2
	pop r8
	push 1
	pop r9
	mov edi, NATIVE_SET_ENTITY_ROTATION
	mov rsi, rax
	call call_native_with_position
	add rsp, 16
	pop rbp
	ret
	.size set_entity_rotation_radians, . - set_entity_rotation_radians
.endif

// Finds a handle in a list of up to 64 entities.
.ifndef FROM_C_find_listed_object_index
	.section .text.find_listed_object_index,"ax",@progbits
	.globl find_listed_object_index
	.type find_listed_object_index,@function
find_listed_object_index:
	mov rcx, qword ptr [rip + listed_object_handles]
	xor edx, edx
	add rcx, 8
	push -1
	pop rax
.L105020:
	movsxd rsi, dword ptr [rip + listed_object_count]
	cmp rdx, rsi
	jge .L10504f
	cmp rdx, 63
	ja .L10504f
	mov rsi, qword ptr [rcx - 8]
	cmp rsi, qword ptr [rdi]
	jne .L105044
	mov rsi, qword ptr [rcx]
	cmp rsi, qword ptr [rdi + 8]
	je .L10504d
.L105044:
	inc rdx
	add rcx, 16
	jmp .L105020
.L10504d:
	mov eax, edx
.L10504f:
	ret
	.size find_listed_object_index, . - find_listed_object_index
.endif

// Copies the valid handles from one of two entity lists.
.ifndef FROM_C_get_listed_object_handles
	.section .text.get_listed_object_handles,"ax",@progbits
	.globl get_listed_object_handles
	.type get_listed_object_handles,@function
get_listed_object_handles:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, dword ptr [rip + nearby_object_filter]
	lea rcx, [rip + listed_saved_object_count]
	mov rbx, rdi
	mov dword ptr [rbp - 44], eax
	test eax, eax
	lea rax, [rip + listed_object_count]
	cmove rcx, rax
	mov eax, dword ptr [rcx]
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	cmp eax, 64
	push 64
	pop r13
	cmovl r13d, eax
	xor r12d, r12d
	xor r14d, r14d
.L10509b:
	cmp r12, r13
	je .L1050f0
	mov r15, r12
	imul rax, r12, 40
	add rax, qword ptr [rip + listed_object_records]
	shl r15, 4
	add r15, qword ptr [rip + listed_object_handles]
	cmp dword ptr [rbp - 44], 0
	cmovne r15, rax
	mov rdi, r15
	call get_entity_from_handle
	test rax, rax
	je .L1050eb
	mov rax, qword ptr [r15]
	movsxd r14, r14d
	mov rcx, r14
	inc r14d
	shl rcx, 4
	mov qword ptr [rbx + rcx], rax
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [rbx + rcx + 8], rax
.L1050eb:
	inc r12
	jmp .L10509b
.L1050f0:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_listed_object_handles, . - get_listed_object_handles
.endif

// Restores the state of queued entities one by one.
.ifndef FROM_C_release_deleted_entity_states
	.section .text.release_deleted_entity_states,"ax",@progbits
	.globl release_deleted_entity_states
	.type release_deleted_entity_states,@function
release_deleted_entity_states:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, qword ptr [rbp + 16]
	mov r14, qword ptr [rbp + 32]
	mov r15, qword ptr [rbp + 40]
.L105118:
	mov eax, dword ptr [rbx]
	test eax, eax
	je .L105132
	dec eax
	mov dword ptr [rbx], eax
	mov rdi, qword ptr [r14 + 8*rax]
	movzx esi, byte ptr [r15 + rax]
	call restore_entity_physics_state
	jmp .L105118
.L105132:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size release_deleted_entity_states, . - release_deleted_entity_states
.endif

// Restores an entity's frozen, collision and visibility flags.
.ifndef FROM_C_restore_entity_physics_state
	.section .text.restore_entity_physics_state,"ax",@progbits
	.globl restore_entity_physics_state
	.type restore_entity_physics_state,@function
restore_entity_physics_state:
	mov r8d, esi
	mov edx, esi
	mov eax, 257
	and edx, 1
	bextr ecx, esi, eax
	and r8d, 4
	push 1
	pop rsi
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_10515b
inside_10515b:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r9d, ecx
	mov rbx, rdi
	andn eax, edx, esi
	mov r14d, r8d
	mov r8d, edx
	and r9d, edx
	mov qword ptr [rsp], rax
	push 5
	pop rsi
	push 1
	pop rcx
	mov edi, NATIVE_REQUEST_SET_DOOR_FLAGS
	mov rdx, rbx
	call call_native_with_arguments
	test r14d, r14d
	je .L10519f
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L10519f:
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov eax, GAME_CODE_23BD310
	mov rdi, rbx
	call rax
	test rax, rax
	je .L1051be
	and byte ptr [rax + 34], -3
.L1051be:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp rax
	.size restore_entity_physics_state, . - restore_entity_physics_state
.endif

// Applies one of several effects, on or off, to an object.
.ifndef FROM_C_apply_toggle_to_object
	.section .text.apply_toggle_to_object,"ax",@progbits
	.globl apply_toggle_to_object
	.type apply_toggle_to_object,@function
apply_toggle_to_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r12d, edi
	mov rdi, rsi
	mov r15d, edx
	mov rbx, rsi
	call get_entity_from_handle
	mov rdi, rbx
	mov r13, rax
	call get_saved_object_flags
	xor r14d, r14d
	test r13, r13
	je .L105380
	mov qword ptr [rbp - 48], rbx
	mov ebx, r12d
	test r15d, r15d
	je .L10524d
	cmp r12d, 12
	ja .L10537c
	lea rcx, [rip + jpt_10522F]
	movsxd rdx, dword ptr [rcx + 4*rbx]
	add rdx, rcx
	jmp rdx
	movzx edi, al
	call get_collision_flag_from_state
	test eax, eax
	je .L105380
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r13
	call release_held_object
.L10524d:
	cmp r12d, 12
	ja .L105392
	lea rax, [rip + jpt_105265]
	movsxd rcx, dword ptr [rax + 4*rbx]
	add rcx, rax
	jmp rcx
	mov ecx, r15d
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	jmp .L10536d
	mov rsi, qword ptr [rbp - 48]
	xor edx, edx
	test r15d, r15d
	mov rdi, r13
	sete dl
	call set_entity_invincible
	jmp .L10537c
	mov ecx, r15d
	push 3
	pop rdx
	mov edi, NATIVE_SET_OBJECT_FORCE_VEHICLES_TO_AVOID
	jmp .L10536d
	mov r14d, r15d
	push 3
	pop r15
	mov rbx, qword ptr [rbp - 48]
	mov edi, NATIVE_SET_DISABLE_BREAKING
	mov edx, r15d
	mov rcx, r14
	xor r8d, r8d
	xor r9d, r9d
	mov rsi, rbx
	call call_native_int
	mov edi, NATIVE_SET_DISABLE_FRAG_DAMAGE
	mov rsi, rbx
	mov edx, r15d
	mov rcx, r14
	jmp .L105371
	xor eax, eax
	test r15d, r15d
	mov ecx, 1065353216
	cmovne rcx, rax
	push 3
	pop rdx
	mov edi, NATIVE_SET_LIGHTS_INTENSITY_FOR_ENTITY
	jmp .L10536d
	mov ecx, r15d
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	jmp .L10536d
	mov r12, qword ptr [r13 + 56]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L105380
	mov al, byte ptr [r12 + 24]
	test r15d, r15d
	je .L1053d7
	vmovss xmm2, dword ptr [rip + int_23ff68]
	or al, 64
	mov byte ptr [r12 + 24], al
	push 1
	pop r14
	mov rdi, qword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov esi, r14d
	call set_entity_velocity
	jmp .L105380
	xor ecx, ecx
	test r15d, r15d
	sete cl
	push 5
	pop rdx
	push 1
	pop r8
	mov rsi, qword ptr [rbp - 48]
	mov edi, NATIVE_SET_ENTITY_COLLISION
	jmp .L105374
	test r15d, r15d
	je .L1053c7
	push 4
	pop rdx
	push 90
	pop rcx
	mov edi, NATIVE_SET_ENTITY_ALPHA
.L10536d:
	mov rsi, qword ptr [rbp - 48]
.L105371:
	xor r8d, r8d
.L105374:
	xor r9d, r9d
	call call_native_int
.L10537c:
	push 1
	pop r14
.L105380:
	mov eax, r14d
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L105392:
	xor r12d, 6
	or r12d, r15d
	jne .L10537c
	mov rax, qword ptr [rbp - 48]
	lea rsi, [rbp - 112]
	vmovups xmm0, xmmword ptr [rax]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rsi + 16], xmm0
	push 4
	pop rdx
	lea rcx, [rbp - 80]
	mov edi, NATIVE_SET_ENTITY_ANGULAR_VELOCITY
	call call_native_guarded
	jmp .L10537c
.L1053c7:
	push 2
	pop rdx
	mov rsi, qword ptr [rbp - 48]
	mov edi, NATIVE_RESET_ENTITY_ALPHA
	xor ecx, ecx
	jmp .L105371
.L1053d7:
	and al, -65
	mov byte ptr [r12 + 24], al
	jmp .L10537c
	.size apply_toggle_to_object, . - apply_toggle_to_object
.endif

// Returns the saved flags of a held entity.
.ifndef FROM_C_get_saved_object_flags
	.section .text.get_saved_object_flags,"ax",@progbits
	.globl get_saved_object_flags
	.type get_saved_object_flags,@function
get_saved_object_flags:
	mov rcx, qword ptr [rip + listed_object_records]
	xor eax, eax
	xor edx, edx
.L1053eb:
	movsxd rsi, dword ptr [rip + listed_saved_object_count]
	cmp rdx, rsi
	jge .L10541b
	mov rsi, qword ptr [rcx]
	cmp rsi, qword ptr [rdi]
	jne .L105409
	mov rsi, qword ptr [rcx + 8]
	cmp rsi, qword ptr [rdi + 8]
	je .L105412
.L105409:
	inc rdx
	add rcx, 40
	jmp .L1053eb
.L105412:
	movzx eax, byte ptr [rcx + 34]
	or eax, 256
.L10541b:
	ret
	.size get_saved_object_flags, . - get_saved_object_flags
.endif

// Derives a small flag from saved state bits.
.ifndef FROM_C_get_collision_flag_from_state
	.section .text.get_collision_flag_from_state,"ax",@progbits
	.globl get_collision_flag_from_state
	.type get_collision_flag_from_state,@function
get_collision_flag_from_state:
	mov eax, edi
	and eax, 32
	shr eax, 5
	test dil, 30
	sete cl
	or cl, al
	movzx eax, cl
	ret
	.size get_collision_flag_from_state, . - get_collision_flag_from_state
.endif

// Unfreezes an object, restores collision and clears its velocity.
.ifndef FROM_C_release_held_object
	.section .text.release_held_object,"ax",@progbits
	.globl release_held_object
	.type release_held_object,@function
release_held_object:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov rdi, rsi
	call can_control_entity
	test eax, eax
	je .L10544c
	pop rbx
	pop r14
	pop rbp
	ret
.L10544c:
	push 3
	pop r14
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, rbx
	mov edx, r14d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	push 1
	pop rcx
	mov edi, NATIVE_SET_ENTITY_DYNAMIC
	mov rsi, rbx
	mov edx, r14d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	push 2
	pop rdx
	mov edi, NATIVE_ACTIVATE_PHYSICS
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	pop rbx
	pop r14
	pop rbp
	jmp call_native_int
	.size release_held_object, . - release_held_object
.endif

// Unsure: calls a script function on an entity when a ped has the needed object.
.ifndef FROM_C_detach_entity_from_ped
	.section .text.detach_entity_from_ped,"ax",@progbits
	.globl detach_entity_from_ped
	.type detach_entity_from_ped,@function
detach_entity_from_ped:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, dword ptr [rsi + 156]
	mov eax, GAME_CODE_897140
	call rax
	test rax, rax
	je .L105523
	push 4
	pop rdx
	mov edi, NATIVE_PLACE_OBJECT_ON_GROUND_PROPERLY
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	add rsp, 8
	pop rbx
	pop rbp
	jmp call_native_int
.L105523:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size detach_entity_from_ped, . - detach_entity_from_ped
.endif

// Reads an entity's rotation and wraps it to degrees within 180.
.ifndef FROM_C_get_entity_rotation_degrees
	.section .text.get_entity_rotation_degrees,"ax",@progbits
	.globl get_entity_rotation_degrees
	.type get_entity_rotation_degrees,@function
get_entity_rotation_degrees:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	mov rsi, rdi
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_ROTATION
	mov rcx, rbx
	call call_native_vector_result
	vmovss xmm0, dword ptr [rip + int_240344]
	vmovss xmm1, dword ptr [rip + int_240664]
	vmovss xmm2, dword ptr [rip + int_24004c]
	vmovss xmm3, dword ptr [rip + int_240048]
	vmovss xmm4, dword ptr [rip + int_240558]
	xor eax, eax
.L105570:
	cmp rax, 3
	je .L10559b
	vmulss xmm5, xmm0, dword ptr [rbx + 4*rax]
	vucomiss xmm5, xmm1
	jbe .L105587
	vaddss xmm5, xmm5, xmm2
	jmp .L105591
.L105587:
	vucomiss xmm3, xmm5
	jbe .L105591
	vaddss xmm5, xmm5, xmm4
.L105591:
	vmovss dword ptr [rbx + 4*rax], xmm5
	inc rax
	jmp .L105570
.L10559b:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_entity_rotation_degrees, . - get_entity_rotation_degrees
.endif

// Queues an object spawn and records a second handle with it.
.ifndef FROM_C_queue_spawn_with_parent
	.section .text.queue_spawn_with_parent,"ax",@progbits
	.globl queue_spawn_with_parent
	.type queue_spawn_with_parent,@function
queue_spawn_with_parent:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	mov rsi, rdx
	xor edx, edx
	call queue_object_spawn
	test eax, eax
	je .L1055da
	mov edx, eax
	mov rcx, qword ptr [rbx]
	mov rsi, qword ptr [rip + spawn_parent_table]
	imul rdx, rdx, 216
	mov qword ptr [rsi + rdx - 64], rcx
	mov rcx, qword ptr [rbx + 8]
	mov qword ptr [rsi + rdx - 56], rcx
.L1055da:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size queue_spawn_with_parent, . - queue_spawn_with_parent
.endif

// Attaches an entity to a ped bone or vehicle with offsets and rotation.
.ifndef FROM_C_attach_entity_to_target
	.section .text.attach_entity_to_target,"ax",@progbits
	.globl attach_entity_to_target
	.type attach_entity_to_target,@function
attach_entity_to_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	test edx, edx
	mov r12d, edx
	lea edx, [rcx - 1]
	vxorps xmm0, xmm0, xmm0
	mov r14, r8
	mov r15, rdi
	sete al
	cmp edx, 5
	vmovups ymmword ptr [rbp - 192], ymm0
	setae dl
	or dl, al
	jne .L10566f
	vmovups xmm1, xmmword ptr [rsi]
	mov eax, ecx
	lea rcx, [rip + spooner_data_272740]
	mov qword ptr [rbp - 48], rsi
	lea rsi, [rbp - 224]
	lea r13, [rbp - 160]
	mov eax, dword ptr [rcx + 4*rax]
	vmovups ymmword ptr [r13], ymm0
	vmovaps xmmword ptr [rsi], xmm1
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_BONE_INDEX_BY_NAME
	mov rcx, r13
	mov ebx, r9d
	vzeroupper
	call call_native_guarded
	mov rsi, qword ptr [rbp - 48]
	movsxd rax, dword ptr [r13]
	mov r9d, ebx
	jmp .L105672
.L10566f:
	push -1
	pop rax
.L105672:
	vmovups xmm0, xmmword ptr [r15]
	vmovups xmm1, xmmword ptr [rsi]
	vmovaps xmmword ptr [rbp - 144], xmm1
	vmovaps xmmword ptr [rbp - 160], xmm0
	mov qword ptr [rbp - 128], rax
	push 40
	pop rax
.L105692:
	and qword ptr [rbp + rax - 160], 0
	add rax, 8
	cmp rax, 112
	jne .L105692
	vcvtsi2ss xmm0, xmm15, dword ptr [r14 + 8]
	mov eax, r12d
	xor r13d, r13d
	vdivss xmm1, xmm0, dword ptr [rip + int_240a00]
	vmovsd xmm0, qword ptr [r14]
	vcvtdq2ps xmm2, xmm0
	vbroadcastss xmm0, dword ptr [rip + int_240a00]
	vdivps xmm2, xmm2, xmm0
	vmovlps qword ptr [rbp - 120], xmm2
	vmovss dword ptr [rbp - 112], xmm1
	and dword ptr [rbp - 108], 0
	vcvtsi2ss xmm1, xmm15, dword ptr [r14 + 20]
	vmulss xmm2, xmm1, dword ptr [rip + int_240a68]
	vmovsd xmm1, qword ptr [r14 + 12]
	vcvtdq2ps xmm3, xmm1
	vbroadcastss xmm1, dword ptr [rip + int_240a68]
	vmulps xmm3, xmm3, xmm1
	vmovlps qword ptr [rbp - 104], xmm3
	vmovss dword ptr [rbp - 96], xmm2
	and dword ptr [rbp - 92], 0
	mov qword ptr [rbp - 88], rax
	and qword ptr [rbp - 80], 0
	test r9d, r9d
	setne r13b
	sete cl
	test r12d, r12d
	mov qword ptr [rbp - 72], r13
	mov qword ptr [rbp - 64], rax
	setne al
	mov qword ptr [rbp - 56], 2
	or al, cl
	jne .L105863
	vxorps xmm2, xmm2, xmm2
	lea rax, [rip + spooner_data_2e3790]
	mov word ptr [rip + spooner_short_2e3800], 96
	lea r12, [rip + spooner_block_2e3810]
	vmovups ymmword ptr [rip + spooner_block_2e3810], ymm2
	vmovups ymmword ptr [rip + spooner_block_2e3830], ymm2
	vmovups ymmword ptr [rip + spooner_block_2e3850], ymm2
	mov qword ptr [rip + spooner_block_2e3810], rax
	mov rax, qword ptr [rsi]
	mov qword ptr [rip + spooner_data_2e3818], rax
	mov rax, qword ptr [rsi + 8]
	mov qword ptr [rip + spooner_data_2e3820], rax
	vmovsd xmm2, qword ptr [r14]
	vcvtdq2ps xmm2, xmm2
	vdivps xmm0, xmm2, xmm0
	vmovlps qword ptr [rip + spooner_data_2e3828], xmm0
	vcvtsi2ss xmm0, xmm15, dword ptr [r14 + 8]
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	vmovss dword ptr [rip + spooner_block_2e3830], xmm0
	vmovsd xmm0, qword ptr [r14 + 12]
	vcvtdq2ps xmm0, xmm0
	vmulps xmm0, xmm0, xmm1
	vmovaps xmm1, xmmword ptr [rip + spooner_block_242350]
	vmovlps qword ptr [rip + spooner_data_2e3838], xmm0
	vcvtsi2ss xmm0, xmm15, dword ptr [r14 + 20]
	vmulss xmm0, xmm0, dword ptr [rip + int_240a68]
	vmovss dword ptr [rip + spooner_data_2e3840], xmm0
	vmovups xmmword ptr [rip + spooner_data_2e3858], xmm1
	mov dword ptr [rip + spooner_data_2e386c], 1048576000
	push 3
	pop r14
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r15
	mov edx, r14d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	vzeroupper
	call call_native_int
	push 5
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, r15
	mov r8, rcx
	xor r9d, r9d
	call call_native_int
	vmovups xmm0, xmmword ptr [r15]
	lea rsi, [rbp - 224]
	lea rcx, [rbp - 192]
	mov edi, NATIVE_ATTACH_ENTITY_TO_ENTITY_PHYSICALLY
	mov edx, r14d
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], r12
	call call_native_guarded
	jmp .L10589b
.L105863:
	lea rsi, [rbp - 160]
	push 14
	pop rdx
	lea rcx, [rbp - 192]
	mov edi, NATIVE_ATTACH_ENTITY_TO_ENTITY
	vzeroupper
	call call_native_guarded
	push 5
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, r15
	mov rcx, r13
	xor r9d, r9d
	call call_native_int
.L10589b:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size attach_entity_to_target, . - attach_entity_to_target
.endif

// Deletes a spawned or tracked entity and clears the handle.
.ifndef FROM_C_delete_tracked_entity
	.section .text.delete_tracked_entity,"ax",@progbits
	.globl delete_tracked_entity
	.type delete_tracked_entity,@function
delete_tracked_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, esi
	mov rbx, rdi
	cmp esi, 3
	jne .L1058ff
	mov rcx, qword ptr [rip + bodyguard_handles]
	mov eax, dword ptr [rip + scaled_bodyguard_mask]
	xor edi, edi
	add rcx, 8
.L1058d5:
	cmp rdi, 32
	je .L1058ff
	bt eax, edi
	jae .L1058f6
	mov rdx, qword ptr [rcx - 8]
	cmp rdx, qword ptr [rbx]
	jne .L1058f6
	mov rdx, qword ptr [rcx]
	cmp rdx, qword ptr [rbx + 8]
	je .L10597c
.L1058f6:
	inc rdi
	add rcx, 16
	jmp .L1058d5
.L1058ff:
	mov rdi, rbx
	mov esi, r14d
	call forget_deleted_entity
	test eax, eax
	je .L105922
.L10590e:
	and qword ptr [rbx + 8], 0
	and qword ptr [rbx], 0
.L105917:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L105922:
	cmp qword ptr [rip + data_2e3880], 0
	je .L10594a
	mov rax, qword ptr [rbx]
	cmp rax, qword ptr [rip + modified_entity_record]
	jne .L10594a
	mov rax, qword ptr [rbx + 8]
	cmp rax, qword ptr [rip + data_2e3878]
	jne .L10594a
	call restore_scaled_collision
.L10594a:
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L10590e
	mov r15, rax
	movzx eax, byte ptr [rax + 48]
	cmp r14d, eax
	jne .L10590e
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	cmp r15, rax
	je .L10590e
	mov rdi, r15
	call remove_entity_from_world
	jmp .L10590e
.L10597c:
	call remove_bodyguard_slot
	test eax, eax
	jne .L10590e
	jmp .L105917
	.size delete_tracked_entity, . - delete_tracked_entity
.endif

// Freezes an entity while saving its flags so they can be restored.
.ifndef FROM_C_freeze_entity_once
	.section .text.freeze_entity_once,"ax",@progbits
	.globl freeze_entity_once
	.type freeze_entity_once,@function
freeze_entity_once:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	lea r12, [rbp + 16]
	mov rbx, rdi
	xor ecx, ecx
	mov r14, qword ptr [r12]
	mov r15, qword ptr [r12 + 16]
	mov eax, dword ptr [r14]
.L1059e0:
	cmp rax, rcx
	je .L1059f0
	cmp qword ptr [r15 + 8*rcx], rbx
	je .L1059f4
	inc rcx
	jmp .L1059e0
.L1059f0:
	mov cl, 1
	jmp .L1059f9
.L1059f4:
	cmp eax, ecx
	setbe cl
.L1059f9:
	test rbx, rbx
	je .L105ad6
	cmp eax, dword ptr [r12 + 8]
	setb al
	and cl, al
	cmp cl, 1
	jne .L105ad6
	and qword ptr [rsp], 0
	push 1
	pop rsi
	mov edi, NATIVE_IS_LOCKED_DOOR
	mov rdx, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test al, 1
	je .L105ad6
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov eax, GAME_CODE_23BD310
	mov rdi, rbx
	call rax
	test rax, rax
	je .L105ae5
	mov cl, byte ptr [rax + 144]
	or cl, byte ptr [rax + 136]
	or cl, byte ptr [rax + 160]
	test cl, 1
	jne .L105ae5
	mov r13b, byte ptr [rax + 34]
	mov cl, byte ptr [rax + 128]
	mov al, byte ptr [rax + 132]
	mov edi, GAME_EAB6F10
	add al, al
	add r13b, r13b
	and cl, 1
	and al, 2
	and r13b, 4
	or al, cl
	or r13b, al
	mov eax, GAME_CODE_401000
	call rax
	mov rax, qword ptr [r12 + 24]
	mov ecx, dword ptr [r14]
	mov byte ptr [rax + rcx], r13b
	mov eax, dword ptr [r14]
	lea ecx, [rax + 1]
	mov dword ptr [r14], ecx
	mov qword ptr [r15 + 8*rax], rbx
	and qword ptr [rsp], 0
	push 5
	pop rsi
	push 1
	pop rcx
	mov edi, NATIVE_REQUEST_SET_DOOR_FLAGS
	mov rdx, rbx
	mov r8, rcx
	xor r9d, r9d
	call call_native_with_arguments
.L105ad6:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L105ae5:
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
	.size freeze_entity_once, . - freeze_entity_once
.endif

// Adds a model to the spawn queue, logging when it is full.
.ifndef FROM_C_queue_object_spawn
	.section .text.queue_object_spawn,"ax",@progbits
	.globl queue_object_spawn
	.type queue_object_spawn,@function
queue_object_spawn:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov qword ptr [rbp - 48], r8
	mov r15d, ecx
	mov r12, rdx
	mov r14, rsi
	mov r13, rdi
	call is_model_allowed
	xor ebx, ebx
	test eax, eax
	jne .L105cd5
	mov rax, qword ptr [rip + spawn_parent_table]
	lea rdi, [rax + 104]
	push -4
	pop rbx
	mov rcx, qword ptr [rbp - 48]
.L105c26:
	test rbx, rbx
	je .L105c3d
	cmp dword ptr [rdi - 104], 0
	je .L105c64
	inc rbx
	add rdi, 216
	jmp .L105c26
.L105c3d:
	mov esi, dword ptr [rax]
	mov edx, dword ptr [rax + 216]
	mov ecx, dword ptr [rax + 432]
	mov r8d, dword ptr [rax + 648]
	lea rdi, [rip + aSpoQueueFullDD]
	xor eax, eax
	xor ebx, ebx
	call write_log_line
	jmp .L105cd5
.L105c64:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rdi + 80], ymm0
	vmovups ymmword ptr [rdi - 96], ymm0
	vmovups ymmword ptr [rdi + 64], ymm0
	vmovups ymmword ptr [rdi + 32], ymm0
	vmovups ymmword ptr [rdi], ymm0
	vmovups ymmword ptr [rdi - 32], ymm0
	vmovups ymmword ptr [rdi - 64], ymm0
	mov dword ptr [rdi - 104], 1
	mov dword ptr [rdi - 100], r15d
	mov qword ptr [rdi - 80], r13
	mov rax, qword ptr [r14]
	mov qword ptr [rdi - 72], rax
	mov eax, dword ptr [r14 + 8]
	mov dword ptr [rdi - 64], eax
	test r12, r12
	je .L105cbc
	mov eax, dword ptr [r12 + 8]
	mov dword ptr [rdi - 52], eax
	mov rax, qword ptr [r12]
	mov qword ptr [rdi - 60], rax
.L105cbc:
	test rcx, rcx
	lea rsi, [rip + data_25e0d0]
	cmovne rsi, rcx
	vzeroupper
	call copy_object_short_name
	add ebx, 5
.L105cd5:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size queue_object_spawn, . - queue_object_spawn
.endif

// Copies a model name without its prop prefix into 39 characters.
.ifndef FROM_C_copy_object_short_name
	.section .text.copy_object_short_name,"ax",@progbits
	.globl copy_object_short_name
	.type copy_object_short_name,@function
copy_object_short_name:
	cmp byte ptr [rsi], 112
	jne .L105d1c
	cmp byte ptr [rsi + 1], 114
	jne .L105d1c
	cmp byte ptr [rsi + 2], 111
	jne .L105d1c
	cmp byte ptr [rsi + 3], 112
	jne .L105d1c
	cmp byte ptr [rsi + 4], 95
	jne .L105d1c
	cmp byte ptr [rsi + 5], 97
	jne .L105d1c
	cmp byte ptr [rsi + 6], 109
	jne .L105d1c
	xor eax, eax
	cmp byte ptr [rsi + 7], 95
	sete al
	lea rsi, [rsi + 8*rax]
.L105d1c:
	xor eax, eax
.L105d1e:
	cmp rax, 39
	je .L105d33
	mov cl, byte ptr [rsi + rax]
	test cl, cl
	je .L105d33
	mov byte ptr [rdi + rax], cl
	inc rax
	jmp .L105d1e
.L105d33:
	mov byte ptr [rdi + rax], 0
	ret
	.size copy_object_short_name, . - copy_object_short_name
.endif

// Removes a handle from whichever tracked list holds it.
.ifndef FROM_C_forget_deleted_entity
	.section .text.forget_deleted_entity,"ax",@progbits
	.globl forget_deleted_entity
	.type forget_deleted_entity,@function
forget_deleted_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, rdi
	xor eax, eax
	mov dword ptr [rbp - 48], esi
	cmp esi, 4
	setne cl
	jne .L105fab
	mov r13d, 5808
	mov byte ptr [rbp - 41], cl
	push 32
	pop rbx
	lea r15, [rbp - 64]
.L105f71:
	cmp r13, 10416
	je .L105fb0
	mov r12, qword ptr [rip + picked_up_entity_records]
	mov rsi, r14
	lea rdi, [r12 + r13]
	call is_same_handle
	test eax, eax
	je .L105fa5
	vmovups xmm0, xmmword ptr [r12 + r13 - 48]
	mov rdi, r15
	vmovaps xmmword ptr [rbp - 64], xmm0
	call check_picked_up_entity_records
.L105fa5:
	add r13, 72
	jmp .L105f71
.L105fab:
	push 8
	pop rbx
	jmp .L105fb8
.L105fb0:
	mov esi, dword ptr [rbp - 48]
	mov cl, byte ptr [rbp - 41]
	xor eax, eax
.L105fb8:
	xor r15d, r15d
	cmp esi, 3
	je .L106018
	mov al, cl
	xor r15d, r15d
	xor r13d, r13d
	lea r12d, [rax + 2*rax + 1]
.L105fcd:
	cmp ebx, r13d
	je .L106018
	mov edi, r12d
	mov esi, r13d
	call is_tracked_slot_used
	test eax, eax
	je .L105ffb
	mov edi, r12d
	mov esi, r13d
	call get_tracked_entity_slot
	mov rdi, rax
	mov rsi, r14
	call is_same_handle
	test eax, eax
	jne .L106000
.L105ffb:
	inc r13d
	jmp .L105fcd
.L106000:
	xor edx, edx
	cmp dword ptr [rbp - 48], 4
	mov edi, r12d
	mov esi, r13d
	sete dl
	call give_back_tracked_entity
	push 1
	pop r15
.L106018:
	mov eax, r15d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size forget_deleted_entity, . - forget_deleted_entity
.endif

// Puts back the model's collision after an object was rescaled.
.ifndef FROM_C_restore_scaled_collision
	.section .text.restore_scaled_collision,"ax",@progbits
	.globl restore_scaled_collision
	.type restore_scaled_collision,@function
restore_scaled_collision:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + data_2e3878]
	or rax, qword ptr [rip + modified_entity_record]
	je .L10604c
	lea rdi, [rip + modified_entity_record]
	call get_entity_from_handle
	jmp .L10604e
.L10604c:
	xor eax, eax
.L10604e:
	mov rcx, qword ptr [rip + data_2e3880]
	test rcx, rcx
	setne dl
	test rax, rax
	setne sil
	and sil, dl
	cmp sil, 1
	jne .L1060a0
	cmp qword ptr [rax + 56], rcx
	jne .L1060a0
	mov rax, qword ptr [rcx + 8]
	cmp rax, qword ptr [rip + long_2e39f0]
	jne .L1060a0
	mov rax, qword ptr [rip + data_2e3888]
	mov qword ptr [rcx + 8], rax
	cmp dword ptr [rip + is_collision_scale_kept], 0
	jne .L1060a0
	lea rdi, [rip + aScaleCollision]
	xor eax, eax
	call write_log_line
.L1060a0:
	and qword ptr [rip + long_2e3890], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + modified_entity_record], ymm0
	pop rbp
	vzeroupper
	ret
	.size restore_scaled_collision, . - restore_scaled_collision
.endif

// Maps a list kind and slot to a record index.
.ifndef FROM_C_get_entity_record_index
	.section .text.get_entity_record_index,"ax",@progbits
	.globl get_entity_record_index
	.type get_entity_record_index,@function
get_entity_record_index:
	dec edi
	mov ecx, edi
	shl ecx, 5
	cmp edi, 3
	push 72
	pop rax
	cmovb eax, ecx
	add eax, esi
	ret
	.size get_entity_record_index, . - get_entity_record_index
.endif

// Reapplies a saved position, rotation, scale and flags to an entity.
.ifndef FROM_C_restore_entity_record
	.section .text.restore_entity_record,"ax",@progbits
	.globl restore_entity_record
	.type restore_entity_record,@function
restore_entity_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rsi
	mov r14, rdi
	mov esi, ecx
	mov r13d, edx
	mov edi, edx
	xor ecx, ecx
	mov r12d, r9d
	mov rbx, r8
	mov rdx, r15
	call get_spawned_entity_state
	mov qword ptr [rbp - 48], rax
	test rax, rax
	je .L106216
	mov rax, qword ptr [rbp - 48]
	cmp byte ptr [rax + 62], 0
	je .L106216
	push 4
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_DETACH_ENTITY
	mov rsi, r15
	mov r8, rcx
	xor r9d, r9d
	call call_native_int
.L106216:
	test r12d, r12d
	je .L106254
	cmp r13d, 4
	jne .L10622d
	mov rdi, r14
	call are_vehicle_seats_clear
	test eax, eax
	je .L106254
.L10622d:
	lea rcx, [rbx + 16]
	push 8
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rsi, r15
	xor r9d, r9d
	call call_native_with_position
	lea rsi, [rbx + 28]
	mov rdi, r15
	call set_entity_rotation_radians
.L106254:
	lea rdi, [rip + edited_entity_handle]
	mov rsi, r15
	call is_same_handle
	test eax, eax
	je .L106277
	lea rdi, [rip + edited_entity_handle]
	mov ecx, 328
	xor eax, eax
	rep stosb byte ptr es:[rdi], al
.L106277:
	cmp r13d, 4
	jne .L106295
	mov rdi, r14
	call get_vehicle_scale_percent
	movsx esi, word ptr [rbx + 40]
	cmp eax, esi
	je .L106295
	mov rdi, r15
	call set_vehicle_scale_request
.L106295:
	movzx edx, byte ptr [rbx + 42]
	mov rdi, r14
	mov rsi, r15
	call set_entity_state_flags
	mov rdx, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, r15
	call reset_entity_modifications
	mov rsi, qword ptr [rbx + 64]
	mov rdi, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp restore_entity_collision_bound
	.size restore_entity_record, . - restore_entity_record
.endif

// Changes only the invincible, frozen and collision flags that differ.
.ifndef FROM_C_set_entity_state_flags
	.section .text.set_entity_state_flags,"ax",@progbits
	.globl set_entity_state_flags
	.type set_entity_state_flags,@function
set_entity_state_flags:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14d, edx
	mov rbx, rsi
	mov r15, rdi
	call read_entity_state_flags
	mov r12d, eax
	xor r12d, r14d
	test r12b, 2
	je .L106341
	mov eax, 257
	bextr ecx, r14d, eax
	push 5
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, rbx
	xor r9d, r9d
	call call_native_int
.L106341:
	test r12b, 1
	je .L106363
	mov ecx, r14d
	and ecx, 1
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L106363:
	test r12b, 4
	jne .L106372
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L106372:
	mov eax, 258
	mov rdi, r15
	mov rsi, rbx
	bextr edx, r14d, eax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp set_entity_invincible
	.size set_entity_state_flags, . - set_entity_state_flags
.endif

// Undoes scale and other stored modifications of an entity.
.ifndef FROM_C_reset_entity_modifications
	.section .text.reset_entity_modifications,"ax",@progbits
	.globl reset_entity_modifications
	.type reset_entity_modifications,@function
reset_entity_modifications:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	cmp qword ptr [rip + data_2e3880], 0
	mov r14, rdx
	mov rbx, rsi
	mov r15, rdi
	je .L1063c4
	lea rdi, [rip + modified_entity_record]
	mov rsi, rbx
	call is_same_handle
	test eax, eax
	je .L1063c4
	call restore_scaled_collision
.L1063c4:
	cmp byte ptr [r15 + 48], 4
	jne .L1063e3
	mov rdi, r15
	call release_entity_scale_slots
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov rdi, r15
	call set_matrix_scale
.L1063e3:
	test r14, r14
	je .L106430
	cmp byte ptr [r14 + 65], 0
	je .L106407
	push 2
	pop rdx
	mov edi, NATIVE_RESET_ENTITY_ALPHA
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L106407:
	cmp byte ptr [r14 + 61], 0
	je .L106430
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp call_native_int
.L106430:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size reset_entity_modifications, . - reset_entity_modifications
.endif

// Puts an entity's original physics bound back.
.ifndef FROM_C_restore_entity_collision_bound
	.section .text.restore_entity_collision_bound,"ax",@progbits
	.globl restore_entity_collision_bound
	.type restore_entity_collision_bound,@function
restore_entity_collision_bound:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	mov rbx, rsi
	call rax
	mov rdi, r14
	call find_entity_component
	test rax, rax
	sete cl
	test rbx, rbx
	sete dl
	or dl, cl
	jne .L106489
	cmp qword ptr [rax + 96], rbx
	jne .L106489
	or byte ptr [rax + 112], 1
	add rax, 8
	mov rdi, rbx
	mov rcx, qword ptr [rbx]
	mov rsi, rax
	call qword ptr [rcx + 152]
.L106489:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	pop rbx
	pop r14
	pop rbp
	jmp rax
	.size restore_entity_collision_bound, . - restore_entity_collision_bound
.endif

// Packs an entity's frozen, collision and invincible bits.
.ifndef FROM_C_read_entity_state_flags
	.section .text.read_entity_state_flags,"ax",@progbits
	.globl read_entity_state_flags
	.type read_entity_state_flags,@function
read_entity_state_flags:
	movzx edx, byte ptr [rdi + 49]
	mov eax, dword ptr [rdi + 52]
	mov ecx, 273
	bextr ecx, eax, ecx
	and edx, 2
	and eax, 1
	or edx, ecx
	lea eax, [rdx + 4*rax]
	ret
	.size read_entity_state_flags, . - read_entity_state_flags
.endif

// Returns or restores entities that were taken or moved, using their records.
.ifndef FROM_C_check_picked_up_entity_records
	.section .text.check_picked_up_entity_records,"ax",@progbits
	.globl check_picked_up_entity_records
	.type check_picked_up_entity_records,@function
check_picked_up_entity_records:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	xor r13d, r13d
	mov ebx, 5760
	mov qword ptr [rbp - 56], rdi
.L106519:
	cmp rbx, 10368
	je .L106644
	mov r14, qword ptr [rip + picked_up_entity_records]
	lea r12, [r14 + rbx]
	mov rdi, r12
	call get_entity_from_handle
	mov rsi, qword ptr [rbp - 56]
	and dword ptr [rbp - 44], 0
	mov r15, rax
	test rsi, rsi
	je .L106563
	mov rdi, r12
	call is_same_handle
	test eax, eax
	je .L10663b
	test r15, r15
	jne .L10656c
	jmp .L10662a
.L106563:
	test r15, r15
	je .L10660e
.L10656c:
	mov qword ptr [rbp - 64], r13
	lea r13, [rbp - 92]
	mov rdi, r15
	mov rsi, r13
	call capture_entity_transform
	lea rax, [r14 + rbx + 16]
	mov rdi, r13
	mov rsi, rax
	mov r13, rax
	call get_distance_between_points
	vucomiss xmm0, dword ptr [rip + int_2403c8]
	ja .L1065b4
	lea rsi, [r14 + rbx + 28]
	lea rdi, [rbp - 80]
	call get_distance_between_points
	vucomiss xmm0, dword ptr [rip + int_240764]
	jbe .L1065df
.L1065b4:
	lea r12, [r14 + rbx]
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rsi, r12
	push 8
	pop rdx
	mov rcx, r13
	push 1
	pop r8
	xor r9d, r9d
	call call_native_with_position
	lea rsi, [r14 + rbx + 28]
	mov rdi, r12
	call set_entity_rotation_radians
.L1065df:
	mov r13, qword ptr [rbp - 64]
	movzx edx, byte ptr [r14 + rbx + 42]
	mov rdi, r15
	lea rsi, [r14 + rbx]
	inc r13d
	call set_entity_state_flags
	mov rax, qword ptr [rbp - 56]
	test rax, rax
	jne .L10662a
	mov rsi, qword ptr [r14 + rbx + 64]
	mov rdi, r15
	call restore_entity_collision_bound
.L10660e:
	lea rdi, [r14 + rbx + 48]
	lea rsi, [rbp - 44]
	call find_tracked_entity_slot
	test eax, eax
	js .L10662a
	mov edi, dword ptr [rbp - 44]
	mov esi, eax
	call delete_tracked_slot_entity
.L10662a:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [r14 + rbx + 48], xmm0
	vmovups xmmword ptr [r14 + rbx], xmm0
.L10663b:
	add rbx, 72
	jmp .L106519
.L106644:
	mov eax, r13d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size check_picked_up_entity_records, . - check_picked_up_entity_records
.endif

// Tests the occupancy bit of a tracked entity slot.
.ifndef FROM_C_is_tracked_slot_used
	.section .text.is_tracked_slot_used,"ax",@progbits
	.globl is_tracked_slot_used
	.type is_tracked_slot_used,@function
is_tracked_slot_used:
	test esi, esi
	js .L10666f
	cmp edi, 1
	je .L106672
	cmp edi, 2
	jne .L10667f
	shrx eax, dword ptr [rip + scaled_bodyguard_mask], esi
	jmp .L10667b
.L10666f:
	xor eax, eax
	ret
.L106672:
	shrx eax, dword ptr [rip + tracked_slot_used_mask], esi
.L10667b:
	and eax, 1
	ret
.L10667f:
	movzx ecx, byte ptr [rip + object_slot_used_mask]
	xor eax, eax
	cmp edi, 4
	sete al
	shrx ecx, ecx, esi
	and eax, ecx
	ret
	.size is_tracked_slot_used, . - is_tracked_slot_used
.endif

// Returns a picked entity to its owner state, optionally in place, and logs it.
.ifndef FROM_C_give_back_tracked_entity
	.section .text.give_back_tracked_entity,"ax",@progbits
	.globl give_back_tracked_entity
	.type give_back_tracked_entity,@function
give_back_tracked_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 96
	mov r12, qword ptr [rip + picked_up_entity_records]
	mov r15d, edx
	mov ebx, esi
	mov r14d, edi
	call get_entity_record_index
	cdqe
	mov edi, r14d
	mov esi, ebx
	imul rax, rax, 72
	vmovups ymm0, ymmword ptr [r12 + rax]
	vmovups ymm1, ymmword ptr [r12 + rax + 32]
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymmword ptr [rbp - 96], ymm1
	mov rax, qword ptr [r12 + rax + 64]
	mov qword ptr [rbp - 64], rax
	vzeroupper
	call get_tracked_entity_slot
	mov rax, qword ptr [rax]
	lea r12, [rbp - 48]
	mov edi, r14d
	mov esi, ebx
	mov qword ptr [r12], rax
	call get_tracked_entity_slot
	mov rax, qword ptr [rax + 8]
	mov rdi, r12
	mov qword ptr [r12 + 8], rax
	call get_entity_from_handle
	test rax, rax
	je .L10676b
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 48]
	mov r12, rax
	call is_same_handle
	test eax, eax
	je .L10676b
	lea rsi, [rbp - 48]
	lea r8, [rbp - 128]
	mov rdi, r12
	mov edx, r14d
	mov ecx, ebx
	mov r9d, r15d
	call restore_entity_record
	test r15d, r15d
	lea rax, [rip + data_265828]
	lea rcx, [rip + aInItsPlace]
	lea rdi, [rip + aSpmGivenBackDD]
	mov esi, r14d
	mov edx, ebx
	cmove rcx, rax
	xor eax, eax
	call write_log_line
.L10676b:
	mov edi, r14d
	mov esi, ebx
	call clear_tracked_slot
	add rsp, 96
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size give_back_tracked_entity, . - give_back_tracked_entity
.endif

// Records an entity's position, rotation, scale and state flags.
.ifndef FROM_C_capture_entity_transform
	.section .text.capture_entity_transform,"ax",@progbits
	.globl capture_entity_transform
	.type capture_entity_transform,@function
capture_entity_transform:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	lea r15, [rbp - 96]
	mov rbx, rsi
	mov r14, rdi
	mov rsi, r15
	call copy_scaled_entity_matrix
	lea rcx, [rbx + 12]
	lea rsi, [rip + spooner_data_272760]
	mov rdi, r15
	mov rdx, rbx
	call decompose_matrix_to_transform
	vmovss xmm1, dword ptr [r15 + 36]
	vmovss xmm0, dword ptr [r15 + 32]
	mov rdi, r14
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [r15 + 40]
	vfmadd213ss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_240a00]
	vsqrtss xmm0, xmm0, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x49,0x99,0x13,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xa0,0x9b,0x13,0x00
.endif
	vcvttss2si eax, xmm1
	mov word ptr [rbx + 24], ax
	call read_entity_state_flags
	mov byte ptr [rbx + 26], al
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size capture_entity_transform, . - capture_entity_transform
.endif

// Releases records for a slot's entity and deletes it.
.ifndef FROM_C_delete_tracked_slot_entity
	.section .text.delete_tracked_slot_entity,"ax",@progbits
	.globl delete_tracked_slot_entity
	.type delete_tracked_slot_entity,@function
delete_tracked_slot_entity:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, esi
	mov r14d, edi
	call get_tracked_entity_slot
	mov rdi, rax
	xor esi, esi
	call replace_handle_in_records
	mov edi, r14d
	mov esi, ebx
	call get_tracked_entity_slot
	xor ecx, ecx
	cmp r14d, 4
	setne cl
	cmp r14d, 2
	lea ecx, [rcx + rcx + 2]
	push 3
	pop rsi
	cmovne esi, ecx
	mov rdi, rax
	pop rbx
	pop r14
	pop rbp
	jmp delete_tracked_entity
	.size delete_tracked_slot_entity, . - delete_tracked_slot_entity
.endif

// Copies an entity's matrix with its scale and position applied.
.ifndef FROM_C_copy_scaled_entity_matrix
	.section .text.copy_scaled_entity_matrix,"ax",@progbits
	.globl copy_scaled_entity_matrix
	.type copy_scaled_entity_matrix,@function
copy_scaled_entity_matrix:
	vmovups ymm0, ymmword ptr [rdi + 64]
	vmovups ymm1, ymmword ptr [rdi + 96]
	mov rax, rsi
	vmovups ymmword ptr [rsi + 32], ymm1
	vmovups ymmword ptr [rsi], ymm0
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vaddss xmm0, xmm1, dword ptr [rsi + 28]
	vaddss xmm1, xmm1, dword ptr [rsi + 44]
	push 8
	pop rcx
.L106ac5:
	cmp rcx, 11
	je .L106af2
	vmulss xmm2, xmm0, dword ptr [rax + 4*rcx - 32]
	vmovss dword ptr [rax + 4*rcx - 32], xmm2
	vmulss xmm2, xmm0, dword ptr [rax + 4*rcx - 16]
	vmovss dword ptr [rax + 4*rcx - 16], xmm2
	vmulss xmm2, xmm1, dword ptr [rax + 4*rcx]
	vmovss dword ptr [rax + 4*rcx], xmm2
	inc rcx
	jmp .L106ac5
.L106af2:
	vmovd xmm0, dword ptr [rdi + 124]
	vmovsd xmm1, qword ptr [rax + 48]
	vbroadcastss xmm2, dword ptr [rip + int_2409f8]
	vpmovsxwd xmm0, xmm0
	vcvtdq2ps xmm0, xmm0
	vfmadd213ps xmm2, xmm0, xmm1
	vmovlps qword ptr [rax + 48], xmm2
	vzeroupper
	ret
	.size copy_scaled_entity_matrix, . - copy_scaled_entity_matrix
.endif

// Replaces or clears a handle in the 64 attached records.
.ifndef FROM_C_replace_handle_in_records
	.section .text.replace_handle_in_records,"ax",@progbits
	.globl replace_handle_in_records
	.type replace_handle_in_records,@function
replace_handle_in_records:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12d, 5808
	add r12, qword ptr [rip + picked_up_entity_records]
	mov rbx, rsi
	mov r14, rdi
	xor r13d, r13d
.L106b5f:
	cmp r13, 4608
	je .L106b9d
	lea r15, [r12 + r13]
	mov rsi, r14
	mov rdi, r15
	call is_same_handle
	test eax, eax
	je .L106b97
	test rbx, rbx
	je .L106b8c
	mov rax, qword ptr [rbx]
	mov qword ptr [r15], rax
	mov rax, qword ptr [rbx + 8]
	jmp .L106b92
.L106b8c:
	and qword ptr [r15], 0
	xor eax, eax
.L106b92:
	mov qword ptr [r12 + r13 + 8], rax
.L106b97:
	add r13, 72
	jmp .L106b5f
.L106b9d:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size replace_handle_in_records, . - replace_handle_in_records
.endif

// Empties a tracked entity slot and its state.
.ifndef FROM_C_clear_tracked_slot
	.section .text.clear_tracked_slot,"ax",@progbits
	.globl clear_tracked_slot
	.type clear_tracked_slot,@function
clear_tracked_slot:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, esi
	mov r14d, edi
	call get_tracked_entity_slot
	mov edi, r14d
	mov esi, ebx
	mov rdx, rax
	xor ecx, ecx
	call get_spawned_entity_state
	cmp r14d, 1
	je .L106bfe
	cmp r14d, 2
	jne .L106c0d
	movsxd rax, ebx
	mov rcx, qword ptr [rip + picked_up_entity_records]
	vxorps xmm0, xmm0, xmm0
	mov edi, ebx
	imul rax, rax, 72
	vmovups xmmword ptr [rcx + rax + 2304], xmm0
	pop rbx
	pop r14
	pop rbp
	jmp remove_bodyguard_slot
.L106bfe:
	push -2
	pop rdx
	mov ecx, ebx
	rol edx, cl
	and dword ptr [rip + tracked_slot_used_mask], edx
	jmp .L106c1d
.L106c0d:
	push 1
	pop rcx
	shlx ecx, ecx, ebx
	not cl
	and byte ptr [rip + object_slot_used_mask], cl
.L106c1d:
	test rax, rax
	je .L106c34
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rax + 48], ymm0
	vmovups ymmword ptr [rax + 32], ymm0
	vmovups ymmword ptr [rax], ymm0
.L106c34:
	mov edi, r14d
	mov esi, ebx
	vzeroupper
	call get_tracked_entity_slot
	and qword ptr [rax + 8], 0
	mov edi, r14d
	mov esi, ebx
	call get_tracked_entity_slot
	and qword ptr [rax], 0
	inc dword ptr [rip + game_native_call_count]
	pop rbx
	pop r14
	pop rbp
	ret
	.size clear_tracked_slot, . - clear_tracked_slot
.endif

// Adds a handle to a free place in the list of spawned entities.
.ifndef FROM_C_add_to_spawned_list
	.section .text.add_to_spawned_list,"ax",@progbits
	.globl add_to_spawned_list
	.type add_to_spawned_list,@function
add_to_spawned_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	call is_in_spawned_list
	test eax, eax
	jne .L1553a1
	xor r14d, r14d
	xor r15d, r15d
.L15535f:
	mov rax, qword ptr [rbx + 8]
	or rax, qword ptr [rbx]
	je .L1553a1
	cmp r15, 15
	ja .L1553a1
	mov rdi, qword ptr [rip + spawned_entity_list]
	add rdi, r14
	call get_entity_from_handle
	inc r15
	add r14, 16
	test rax, rax
	jne .L15535f
	mov rax, qword ptr [rbx]
	mov rcx, qword ptr [rip + spawned_entity_list]
	mov qword ptr [rcx + r14 - 16], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rcx + r14 - 8], rax
.L1553a1:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size add_to_spawned_list, . - add_to_spawned_list
.endif

// Clears a handle from the list of spawned entities.
.ifndef FROM_C_remove_from_spawned_list
	.section .text.remove_from_spawned_list,"ax",@progbits
	.globl remove_from_spawned_list
	.type remove_from_spawned_list,@function
remove_from_spawned_list:
	mov rax, qword ptr [rip + spawned_entity_list]
	xor ecx, ecx
	vxorps xmm0, xmm0, xmm0
	add rax, 8
.L1553bd:
	mov rdx, qword ptr [rdi + 8]
	mov rsi, qword ptr [rdi]
	mov r8, rdx
	or r8, rsi
	je .L1553eb
	cmp rcx, 16
	jae .L1553eb
	cmp qword ptr [rax - 8], rsi
	jne .L1553e2
	cmp qword ptr [rax], rdx
	jne .L1553e2
	vmovups xmmword ptr [rax - 8], xmm0
.L1553e2:
	inc rcx
	add rax, 16
	jmp .L1553bd
.L1553eb:
	ret
	.size remove_from_spawned_list, . - remove_from_spawned_list
.endif

// Checks whether a handle is in the list of spawned entities.
.ifndef FROM_C_is_in_spawned_list
	.section .text.is_in_spawned_list,"ax",@progbits
	.globl is_in_spawned_list
	.type is_in_spawned_list,@function
is_in_spawned_list:
	mov rdx, qword ptr [rdi + 8]
	mov rcx, qword ptr [rdi]
	mov rax, rdx
	or rax, rcx
	je .L155426
	mov rsi, qword ptr [rip + spawned_entity_list]
	xor eax, eax
	push 1
	pop rdi
	xor r8d, r8d
.L15540a:
	cmp r8, 256
	je .L155428
	cmp qword ptr [rsi + r8], rcx
	jne .L155420
	cmp qword ptr [rsi + r8 + 8], rdx
	je .L155429
.L155420:
	add r8, 16
	jmp .L15540a
.L155426:
	xor eax, eax
.L155428:
	ret
.L155429:
	mov eax, edi
	ret
	.size is_in_spawned_list, . - is_in_spawned_list
.endif

// Carries each queued object spawn through loading, creation and errors.
.ifndef FROM_C_process_object_spawns
	.section .text.process_object_spawns,"ax",@progbits
	.globl process_object_spawns
	.type process_object_spawns,@function
process_object_spawns:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	push 56
	pop r14
	lea r13, [rbp - 144]
	vxorps xmm1, xmm1, xmm1
	xor ebx, ebx
	mov dword ptr [rbp - 52], 0
.L155458:
	cmp rbx, 4
	je .L1560ce
	imul rax, rbx, 216
	mov r12, qword ptr [rip + spawn_parent_table]
	lea r8, [r12 + rax]
	mov eax, dword ptr [r12 + rax]
	mov qword ptr [rbp - 48], r8
	cmp eax, 3
	je .L15548f
	cmp eax, 2
	je .L1554b9
	cmp eax, 1
	jne .L1560bf
.L15548f:
	cmp dword ptr [r8 + 4], -1
	jne .L1554a7
	mov rcx, qword ptr [r8 + 24]
	cmp rcx, qword ptr [rip + data_2ed3b0]
	jne .L155904
.L1554a7:
	cmp eax, 3
	je .L155764
	cmp eax, 2
	jne .L155840
.L1554b9:
	mov r13b, byte ptr [r8 + 96]
	mov qword ptr [rbp - 72], rbx
	test r13b, r13b
	je .L1554dc
	mov edi, dword ptr [r8 + 88]
	call get_entity_by_script_index
	mov r8, qword ptr [rbp - 48]
	vxorps xmm1, xmm1, xmm1
	mov rbx, rax
	jmp .L1554de
.L1554dc:
	xor ebx, ebx
.L1554de:
	vmovss xmm0, dword ptr [r8 + 44]
	mov r15b, 1
	vucomiss xmm0, xmm1
	jne .L15550d
	jp .L15550d
	vmovss xmm0, dword ptr [r8 + 48]
	vucomiss xmm0, xmm1
	jne .L15550d
	jp .L15550d
	vcmpneqss xmm0, xmm1, dword ptr [r8 + 52]
	vmovd r15d, xmm0
	and r15d, 1
.L15550d:
	test r13b, r13b
	sete al
	test rbx, rbx
	setne cl
	or cl, al
	jne .L15553c
	mov esi, dword ptr [r8 + 88]
	lea rdi, [rip + aSpoBuiltXButNo]
	xor eax, eax
	call write_log_line
	mov r8, qword ptr [rbp - 48]
	vxorps xmm1, xmm1, xmm1
	mov byte ptr [r8 + 96], 0
.L15553c:
	cmp dword ptr [r8 + 144], 0
	je .L15555a
	mov rax, qword ptr [rip + spawn_queue_state]
	mov r13b, 1
	cmp qword ptr [rax + 1288], 0
	jne .L155580
.L15555a:
	mov rax, qword ptr [r8 + 160]
	or rax, qword ptr [r8 + 152]
	mov r13b, 1
	jne .L155580
	cmp dword ptr [r8 + 168], 0
	jne .L155580
	cmp dword ptr [r8 + 4], -1
	sete r13b
.L155580:
	test rbx, rbx
	jne .L1555be
	test r13b, r13b
	je .L155595
	cmp qword ptr [r8 + 80], 0
	jne .L15572e
.L155595:
	vmovss xmm0, dword ptr [rip + int_2407dc]
	mov rdi, qword ptr [r8 + 24]
	lea rsi, [r8 + 32]
	lea rdx, [r8 + 56]
	xor ecx, ecx
	xor r8d, r8d
	call find_ground_for_placement
	mov r8, qword ptr [rbp - 48]
	vxorps xmm1, xmm1, xmm1
	mov rbx, rax
.L1555be:
	test rbx, rbx
	setne al
	and al, r13b
	cmp al, 1
	jne .L155664
	lea rdi, [rip + spooner_held_entity]
	mov dword ptr [rbp - 64], r15d
	mov r15, r14
	call get_entity_from_handle
	xor r13d, r13d
	cmp rbx, rax
	sete r13b
	xor r14d, r14d
.L1555ef:
	cmp r14, 512
	je .L155618
	mov rdi, qword ptr [rip + spawned_entity_handles]
	add rdi, r14
	call get_entity_from_handle
	xor ecx, ecx
	cmp rax, rbx
	sete cl
	add r14, 16
	or r13d, ecx
	jmp .L1555ef
.L155618:
	mov r14, r15
	add r12, r15
	mov r8, qword ptr [rbp - 48]
	mov r15d, dword ptr [rbp - 64]
	xor eax, eax
	vxorps xmm1, xmm1, xmm1
.L15562c:
	test r13d, r13d
	je .L155655
	test rbx, rbx
	je .L155655
	cmp rax, 4
	jae .L155655
	mov rcx, qword ptr [r12 + 8*rax]
	test rcx, rcx
	je .L15564a
	cmp rcx, rbx
	jne .L155650
.L15564a:
	mov qword ptr [r12 + 8*rax], rbx
	xor ebx, ebx
.L155650:
	inc rax
	jmp .L15562c
.L155655:
	test r13d, r13d
	je .L155664
	mov byte ptr [r8 + 96], 0
	jmp .L15572e
.L155664:
	test rbx, rbx
	je .L15572e
	mov rdi, rbx
	lea rsi, [rbp - 192]
	call get_entity_coords_2d
	mov rax, qword ptr [rbp - 48]
	vcvttss2si r8d, dword ptr [rbp - 192]
	vcvttss2si r9d, dword ptr [rbp - 188]
	movzx edx, byte ptr [rbx + 48]
	lea rdi, [rip + aSpoGotXTypeDFU]
	mov rsi, rbx
	mov ecx, dword ptr [rax + 16]
	mov rax, qword ptr [rbp - 48]
	vcvttss2si r10d, dword ptr [rax + 32]
	mov rax, qword ptr [rbp - 48]
	vcvttss2si r11d, dword ptr [rax + 36]
	xor eax, eax
	push r11
	push r10
	call write_log_line
	pop rax
	pop rcx
	lea r13, [rbp - 144]
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	mov rsi, r13
	vmovaps xmmword ptr [rbp - 144], xmm0
	call get_entity_script_handle
	mov rdi, qword ptr [rbp - 48]
	call clear_spawn_request
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rax + 4], -1
	je .L15590c
	mov qword ptr [rbp - 152], r14
	test r15b, r15b
	je .L1559a7
	lea rcx, [rax + 44]
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	mov rsi, r13
	push 4
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_position
	mov r15, qword ptr [rbp - 48]
	push -1
	pop rax
	mov r12d, eax
	jmp .L155f27
.L15572e:
	mov ecx, dword ptr [r8 + 16]
	xor edx, edx
	mov esi, 150
	inc ecx
	mov eax, ecx
	mov dword ptr [r8 + 16], ecx
	div esi
	cmp ecx, 30
	je .L1558aa
	test edx, edx
	je .L1558aa
	mov rbx, qword ptr [rbp - 72]
	lea r13, [rbp - 144]
	jmp .L155bbb
.L155764:
	mov rsi, qword ptr [r8 + 24]
	mov edi, NATIVE_HAS_MODEL_LOADED
	mov r15, r8
	call call_native_one_argument
	test eax, eax
	je .L155947
	cmp dword ptr [rbp - 52], 0
	push 1
	pop rax
	vxorps xmm1, xmm1, xmm1
	mov dword ptr [rbp - 52], eax
	jne .L1560bf
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 72], rbx
	vxorps xmm0, xmm0, xmm0
	mov r13, r14
	add r12, r14
	xor r14d, r14d
	lea r15, [rcx + 56]
	lea rbx, [rcx + 32]
	vmovups ymmword ptr [rcx + 56], ymm0
.L1557b3:
	cmp r14, 4
	je .L1557e8
	vmovss xmm0, dword ptr [rip + int_2407dc]
	mov rdi, qword ptr [rcx + 24]
	mov rsi, rbx
	mov rdx, r15
	xor ecx, ecx
	xor r8d, r8d
	vzeroupper
	call find_ground_for_placement
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [r12 + 8*r14], rax
	inc r14
	test rax, rax
	jne .L1557b3
.L1557e8:
	mov rsi, qword ptr [rcx + 24]
	lea rdx, [rcx + 88]
	mov rdi, rbx
	vzeroupper
	call probe_for_ground_or_obstacle
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [rcx + 8], eax
	test eax, eax
	js .L155cd5
	mov dword ptr [rcx], 2
	and dword ptr [rcx + 16], 0
	mov edx, eax
	lea rdi, [rip + aSpoSentXIdXBag]
	xor eax, eax
	mov rsi, qword ptr [rcx + 24]
	mov ecx, dword ptr [rcx + 4]
	call write_log_line
	push 1
	pop rax
	mov r14, r13
	mov dword ptr [rbp - 52], eax
	lea r13, [rbp - 144]
	jmp .L1560b7
.L155840:
	mov rdi, qword ptr [r8 + 24]
	mov r15, r8
	call find_item_table_index
	test eax, eax
	jne .L155866
	mov rsi, qword ptr [r15 + 24]
	mov edi, NATIVE_IS_MODEL_VALID
	call call_native_one_argument
	test eax, eax
	je .L155c33
.L155866:
	mov rax, qword ptr [r15 + 24]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_REQUEST_MODEL
	lea rsi, [rbp - 96]
	vmovups ymmword ptr [rbp - 144], ymm0
	mov qword ptr [rbp - 96], rax
	and qword ptr [rbp - 88], 0
	push 2
	pop rdx
	mov rcx, r13
	vzeroupper
	call call_native_guarded
	mov qword ptr [r15 + 12], 1
	mov dword ptr [r15], 3
	jmp .L1560bb
.L1558aa:
	mov edi, GAME_DB000C0
	cmp ecx, 601
	lea r15, [rip + aWaiting]
	lea rax, [rip + spooner_data_259c0f]
	cmovae r15, rax
	call read_game_global_pointer
	mov edi, GAME_E0EBCB0
	mov rbx, rax
	call read_game_global_pointer
	mov qword ptr [rbp - 152], r14
	mov qword ptr [rbp - 200], rax
	mov qword ptr [rbp - 184], r15
	test rbx, rbx
	je .L1559dd
	mov r15d, dword ptr [rbx + 28]
	mov rdi, qword ptr [rbx + 32]
	jmp .L1559e2
.L155904:
	mov rdi, r8
	jmp .L155be1
.L15590c:
	cmp dword ptr [rip + int_2ed3c8], 0
	je .L155937
	mov rax, qword ptr [rax + 24]
	cmp rax, qword ptr [rip + data_2ed3b0]
	jne .L155937
	lea rdi, [rip + spooner_held_entity]
	call get_entity_from_handle
	test rax, rax
	je .L155d46
.L155937:
	mov rdi, r13
	push 4
	pop rsi
	call delete_tracked_entity
	jmp .L1560b7
.L155947:
	mov eax, dword ptr [r15 + 16]
	mov r12, r15
	inc eax
	mov dword ptr [r15 + 16], eax
	cmp eax, 181
	jb .L155beb
	mov rsi, qword ptr [r12 + 24]
	lea rdi, [rip + aSpoModelXNever]
	xor eax, eax
	call write_log_line
	mov r15, rbx
	lea rbx, [rip + aThatObjectCanT]
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, rbx
	mov rbx, r15
	call translate_text
	mov rdi, rax
	call show_refusal_message
	mov rdi, r12
	jmp .L155be1
.L1559a7:
	cmp dword ptr [rax + 168], 0
	je .L155c4e
	movzx r12d, byte ptr [rax + 198]
	lea rdx, [rax + 172]
	lea rcx, [rax + 184]
	mov rdi, r13
	mov rsi, rbx
	mov r8d, r12d
	call apply_spawned_object_options
	jmp .L155f1b
.L1559dd:
	xor r15d, r15d
	xor edi, edi
.L1559e2:
	and dword ptr [rbp - 144], 0
	mov qword ptr [rbp - 64], rdi
	call is_valid_pointer
	mov r8, qword ptr [rbp - 48]
	mov r12d, eax
	mov eax, 4096
	mov r14d, 4096
	mov qword ptr [rbp - 176], r15
	cmp r15d, eax
	cmovb r14d, r15d
	xor ebx, ebx
	xor r13d, r13d
.L155a17:
	test r12d, r12d
	je .L155a4f
	cmp rbx, r14
	jae .L155a4f
	mov rax, qword ptr [rbp - 64]
	mov r15, qword ptr [rax + 8*rbx]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L155a46
	mov r8, qword ptr [rbp - 48]
	mov eax, dword ptr [r15]
	cmp eax, dword ptr [r8 + 8]
	cmove r13, r15
	jmp .L155a4a
.L155a46:
	mov r8, qword ptr [rbp - 48]
.L155a4a:
	inc rbx
	jmp .L155a17
.L155a4f:
	vmovss xmm0, dword ptr [rip + int_23fc90]
	and dword ptr [rbp - 96], 0
	lea rsi, [r8 + 32]
	lea rdx, [r8 + 56]
	lea rcx, [rbp - 96]
	mov rbx, r8
	mov rdi, qword ptr [r8 + 24]
	lea r8, [rbp - 144]
	call find_ground_for_placement
	mov edx, dword ptr [rbx + 8]
	mov qword ptr [rbp - 64], rax
	test r13, r13
	je .L155acb
	mov r9d, dword ptr [r13 + 1264]
	mov r10d, dword ptr [r13 + 1268]
	sub rsp, 8
	mov rsi, qword ptr [rbp - 184]
	mov rcx, qword ptr [rbp - 176]
	lea rdi, [rip + aSpoSIdXQURecXF]
	mov r8, r13
	xor eax, eax
	push r10
	call write_log_line
	pop rax
	pop rcx
	mov r15, qword ptr [r13 + 1208]
	mov r12, qword ptr [r13 + 1216]
	jmp .L155afb
.L155acb:
	sub rsp, 8
	mov rsi, qword ptr [rbp - 184]
	mov rcx, qword ptr [rbp - 176]
	lea rdi, [rip + aSpoSIdXQURecXF]
	mov r8, r13
	xor r9d, r9d
	xor eax, eax
	push 0
	call write_log_line
	pop rax
	pop rcx
	xor r15d, r15d
	xor r12d, r12d
.L155afb:
	mov r14, qword ptr [rbp - 48]
	mov edi, NATIVE_HAS_MODEL_LOADED
	mov rsi, qword ptr [r14 + 24]
	movzx r13d, byte ptr [r14 + 96]
	mov ebx, dword ptr [r14 + 88]
	call call_native_one_argument
	mov r10d, dword ptr [r14 + 16]
	sub rsp, 8
	xor r14d, r14d
	mov rsi, r15
	mov r9d, eax
	lea rdi, [rip + aSpoSubXXResUXL]
	mov rdx, r12
	mov ecx, r13d
	mov r8, rbx
	xor eax, eax
	push r10
	call write_log_line
	pop rax
	pop rcx
	mov rsi, qword ptr [rbp - 200]
	test rsi, rsi
	je .L155b5b
	mov edx, dword ptr [rsi + 16]
	mov r8d, dword ptr [rsi + 8]
	mov r14d, dword ptr [rsi + 12]
	jmp .L155b60
.L155b5b:
	xor edx, edx
	xor r8d, r8d
.L155b60:
	vsqrtss xmm0, xmm15, dword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 64]
	mov rbx, qword ptr [rbp - 72]
	mov r9, qword ptr [GAME_EB99520]
	mov r10d, dword ptr [rbp - 144]
	lea r13, [rbp - 144]
	lea rdi, [rip + aSpoPoolXUsedUU]
	cmp rcx, 1
	mov ecx, r14d
	sbb r11d, r11d
	vcvttss2si eax, xmm0
	or r11d, eax
	xor eax, eax
	push r11
	push r10
	call write_log_line
	pop rax
	pop rcx
	mov r8, qword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 152]
	vxorps xmm1, xmm1, xmm1
	mov ecx, dword ptr [r8 + 16]
.L155bbb:
	cmp ecx, 601
	jb .L1560bf
	lea rdi, [rip + aTheGameNeverCr]
	mov r15, r8
.L155bd1:
	call translate_text
	mov rdi, rax
	call show_refusal_message
	mov rdi, r15
.L155be1:
	call clear_spawn_request
	jmp .L1560bb
.L155beb:
	movzx eax, al
	mov cl, 30
	div cl
	movzx eax, ah
	test al, al
	jne .L1560bb
	mov rax, qword ptr [r12 + 24]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_REQUEST_MODEL
	lea rsi, [rbp - 96]
	vmovups ymmword ptr [rbp - 144], ymm0
	mov qword ptr [rbp - 96], rax
	and qword ptr [rbp - 88], 0
	push 2
	pop rdx
	mov rcx, r13
	vzeroupper
	call call_native_guarded
	jmp .L1560bb
.L155c33:
	mov rsi, qword ptr [r15 + 24]
	lea rdi, [rip + aSpoNoModelX]
	xor eax, eax
	call write_log_line
	lea rdi, [rip + aNotAModelOfThi]
	jmp .L155bd1
.L155c4e:
	and dword ptr [rbp - 100], 0
	lea r12, [rax + 152]
	mov r15, rax
	mov rdi, r12
	call get_entity_from_handle
	test rax, rax
	je .L155dc9
	mov rdi, r12
	lea rsi, [rbp - 100]
	call find_tracked_entity_slot
	mov r15, r12
	test eax, eax
	js .L155e59
	mov r13d, dword ptr [rbp - 100]
	mov esi, eax
	mov rdx, r15
	xor ecx, ecx
	mov edi, r13d
	call get_spawned_entity_state
	test rax, rax
	je .L155e46
	vmovd xmm0, dword ptr [rax + 58]
	lea r13, [rbp - 144]
	vpmovzxbw xmm0, xmm0
	vpmullw xmm0, xmm0, xmmword ptr [rip + spooner_block_240c80]
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vpsrld xmm1, xmm0, 16
	vpor xmm0, xmm0, xmm1
	vpextrw r12d, xmm0, 0
	jmp .L155e6c
.L155cd5:
	mov rbx, qword ptr [rbp - 72]
	mov r14, r13
	lea r13, [rbp - 144]
	vxorps xmm1, xmm1, xmm1
	cmp eax, -1
	je .L155d0a
	mov rdx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rdx + 16]
	inc ecx
	mov dword ptr [rdx + 16], ecx
	push 1
	pop rdx
	mov dword ptr [rbp - 52], edx
	cmp ecx, 301
	jb .L1560bf
.L155d0a:
	mov esi, eax
	lea rdi, [rip + aSpoRequestFail]
	xor eax, eax
	call write_log_line
	lea rdi, [rip + aTheGameRefused_7]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	mov rdi, qword ptr [rbp - 48]
	call clear_spawn_request
	vxorps xmm1, xmm1, xmm1
	push 1
	pop rax
	mov dword ptr [rbp - 52], eax
	jmp .L1560bf
.L155d46:
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 164]
	call get_player_position
	test eax, eax
	je .L155937
	vmovaps xmm0, xmmword ptr [rbp - 144]
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, r13
	vmovaps xmmword ptr [rip + spooner_held_entity], xmm0
	and dword ptr [rip + int_2ed3c8], 0
	push 5
	pop rdx
	xor ecx, ecx
	push 1
	pop rbx
	mov r8, rbx
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_SET_ENTITY_ALPHA
	mov ecx, 150
	mov rsi, r13
	push 4
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r13
	push 3
	pop rdx
	mov rcx, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	jmp .L1560b7
.L155dc9:
	cmp dword ptr [r15 + 144], 0
	push -1
	pop rax
	mov r12d, eax
	jne .L155f27
	mov edi, dword ptr [rbx + 156]
	mov eax, GAME_CODE_897140
	call rax
	test rax, rax
	je .L155e07
	mov edi, NATIVE_PLACE_OBJECT_ON_GROUND_PROPERLY
	mov rsi, r13
	push 4
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L155e07:
	cmp dword ptr [rip + is_placement_alternate_mode], 0
	je .L155e33
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rax + 4], 0
	jne .L155e33
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r13
	push 3
	pop rdx
	push 1
	pop rcx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L155e33:
	push 3
	pop rdi
	call play_ui_sound
	push -1
	pop rax
	mov r12d, eax
	jmp .L155f23
.L155e46:
	push 6
	pop rax
	mov r12d, eax
	cmp r13d, 1
	lea r13, [rbp - 144]
	jne .L155e6c
.L155e59:
	mov eax, dword ptr [rip + is_placement_alternate_mode]
	cmp eax, 1
	push 6
	pop rax
	mov r12d, eax
	sbb r12d, -1
.L155e6c:
	mov edi, dword ptr [rbx + 156]
	mov eax, GAME_CODE_897140
	call rax
	test rax, rax
	je .L155ea3
	mov rax, qword ptr [rbp - 48]
	mov edi, NATIVE_SET_ENTITY_NO_COLLISION_ENTITY
	mov rsi, r13
	mov rcx, qword ptr [rax + 152]
	mov r8, qword ptr [rax + 160]
	push 5
	pop rdx
	xor r9d, r9d
	call call_native_int
.L155ea3:
	mov edi, NATIVE_GET_ENTITY_COORDS
	mov rsi, r15
	push 1
	pop rdx
	lea r14, [rbp - 96]
	mov rcx, r14
	call call_native_vector_result
	mov rdi, r15
	lea r15, [rbp - 164]
	mov rsi, r15
	call get_entity_rotation_degrees
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r14
	mov rcx, r15
	mov r8d, r12d
	call apply_spawned_object_options
	vcvttss2si esi, dword ptr [rbp - 96]
	vcvttss2si edx, dword ptr [rbp - 92]
	vcvttss2si ecx, dword ptr [rbp - 88]
	vcvttss2si r8d, dword ptr [rbp - 164]
	vcvttss2si r9d, dword ptr [rbp - 160]
	vcvttss2si r10d, dword ptr [rbp - 156]
	lea rdi, [rip + aSpoDupOnTheOri]
	xor eax, eax
	push r12
	push r10
	call write_log_line
	pop rax
	pop rcx
.L155f1b:
	push 3
	pop rdi
	call play_ui_sound
.L155f23:
	mov r15, qword ptr [rbp - 48]
.L155f27:
	cmp dword ptr [r15 + 4], 0
	je .L155ff8
	mov r15d, dword ptr [rip + menu_frame_counter]
	lea r13, [rip + tracked_spawn_slots]
	xor r14d, r14d
	and r15d, 7
.L155f47:
	cmp r14, 8
	je .L155f65
	mov rdi, r13
	call get_entity_from_handle
	test rax, rax
	cmove r15d, r14d
	inc r14
	add r13, 24
	jmp .L155f47
.L155f65:
	mov eax, r15d
	lea r13, [rip + tracked_spawn_slots]
	imul r14, rax, 24
	lea rdi, [r13 + r14]
	push 4
	pop rsi
	call delete_tracked_entity
	vmovaps xmm0, xmmword ptr [rbp - 144]
	mov qword ptr [rbp - 64], r12
	mov r12, qword ptr [rbp - 48]
	lea rdi, [rip + aSpBagUOutD]
	mov esi, r15d
	xor eax, eax
	vmovups xmmword ptr [r14 + r13], xmm0
	mov edx, dword ptr [r12 + 4]
	mov dword ptr [r14 + r13 + 16], edx
	call write_log_line
	mov edi, dword ptr [r12 + 4]
	lea r13, [rbp - 144]
	mov esi, r15d
	mov rcx, qword ptr [rbp - 64]
	mov rdx, r13
	call set_entity_record_flags
	cmp dword ptr [r12 + 168], 0
	mov r14, qword ptr [rbp - 152]
	je .L1560b7
	mov rdi, r12
	mov esi, r15d
	mov rdx, r13
	mov rcx, rbx
	call change_object_property
	jmp .L1560b7
.L155ff8:
	cmp dword ptr [r15 + 168], 0
	je .L156007
	call has_free_object_slot
.L156007:
	mov rdi, qword ptr [rip + spawned_entity_handles]
	lea rsi, [rip + spooner_slot_cursor]
	mov rdx, r13
	xor ecx, ecx
	call store_placed_entity
	mov r14, qword ptr [rbp - 48]
	mov r15d, eax
	mov rax, qword ptr [rip + spooner_catalog_items]
	mov ecx, r15d
	mov esi, r15d
	imul rcx, rcx, 40
	vmovups ymm0, ymmword ptr [r14 + 104]
	vmovups ymmword ptr [rax + rcx], ymm0
	mov rdx, qword ptr [r14 + 136]
	mov qword ptr [rax + rcx + 32], rdx
	mov rdx, r13
	mov ecx, r12d
	mov edi, dword ptr [r14 + 4]
	vzeroupper
	call set_entity_record_flags
	cmp dword ptr [r14 + 168], 0
	mov rdi, r14
	mov r14, qword ptr [rbp - 152]
	je .L156086
	mov esi, r15d
	mov rdx, r13
	mov rcx, rbx
	call change_object_property
	mov rdi, qword ptr [rbp - 48]
.L156086:
	mov eax, dword ptr [rdi + 144]
	lea ecx, [rax - 1]
	cmp ecx, 71
	ja .L1560b7
	mov rcx, qword ptr [rbp - 144]
	mov rdx, qword ptr [rip + spawn_queue_state]
	shl rax, 4
	mov qword ptr [rdx + rax + 24], rcx
	mov rcx, qword ptr [rbp - 136]
	mov qword ptr [rdx + rax + 32], rcx
.L1560b7:
	mov rbx, qword ptr [rbp - 72]
.L1560bb:
	vxorps xmm1, xmm1, xmm1
.L1560bf:
	inc rbx
	add r14, 216
	jmp .L155458
.L1560ce:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size process_object_spawns, . - process_object_spawns
.endif

// Returns the hash and display name of a catalog entry.
.ifndef FROM_C_get_catalog_model_name
	.section .text.get_catalog_model_name,"ax",@progbits
	.globl get_catalog_model_name
	.type get_catalog_model_name,@function
get_catalog_model_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14d, edi
	push 6
	pop rdi
	mov esi, r14d
	call find_nth_saved_item
	test eax, eax
	js .L15629a
	mov rcx, qword ptr [rip + favorite_vehicle_list]
	mov r15d, eax
	shl r15, 5
	mov r14, qword ptr [rcx + r15 + 16]
	mov rdi, r14
	call find_model_name
	mov rcx, qword ptr [rip + favorite_vehicle_list]
	test rax, rax
	lea rcx, [rcx + r15 + 28]
	cmovne rcx, rax
	mov qword ptr [rbx], rcx
	jmp .L1562d4
.L15629a:
	push 6
	pop rdi
	call count_search_matches
	sub r14d, eax
	cmp r14d, 48
	ja .L1562d1
	mov eax, r14d
	lea rcx, [rip + data_279520]
	lea rsi, [rip + data_2792d0]
	shl rax, 4
	movzx edx, word ptr [rax + rcx + 8]
	add rsi, rdx
	mov qword ptr [rbx], rsi
	mov r14, qword ptr [rax + rcx]
	jmp .L1562d4
.L1562d1:
	xor r14d, r14d
.L1562d4:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_catalog_model_name, . - get_catalog_model_name
.endif

// Moves a model to the front of the list of twelve recent ones.
.ifndef FROM_C_add_recent_model
	.section .text.add_recent_model,"ax",@progbits
	.globl add_recent_model
	.type add_recent_model,@function
add_recent_model:
	mov edx, dword ptr [rip + recent_model_count]
	mov rax, rdi
	mov rdi, qword ptr [rip + spooner_history_block]
	xor r9d, r9d
	mov ecx, edx
	lea r8, [rdi + 2816]
	sar ecx, 31
	andn ecx, ecx, edx
.L156306:
	cmp rcx, r9
	je .L15631c
	cmp qword ptr [r8], rax
	je .L156319
	inc r9
	add r8, 48
	jmp .L156306
.L156319:
	mov ecx, r9d
.L15631c:
	cmp ecx, edx
	jne .L156337
	xor ecx, ecx
	cmp edx, 12
	setl cl
	lea r8d, [rdx + rcx]
	lea ecx, [rdx + rcx - 1]
	mov dword ptr [rip + recent_model_count], r8d
.L156337:
	mov edx, ecx
	imul rdx, rdx, 48
	lea rdx, [rdx + rdi + 2816]
.L156345:
	test ecx, ecx
	jle .L156364
	vmovups ymm0, ymmword ptr [rdx - 48]
	vmovups ymm1, ymmword ptr [rdx - 32]
	dec ecx
	vmovups ymmword ptr [rdx + 16], ymm1
	vmovups ymmword ptr [rdx], ymm0
	add rdx, -48
	jmp .L156345
.L156364:
	mov qword ptr [rdi + 2816], rax
	add rdi, 2824
	vzeroupper
	jmp copy_object_short_name
	.size add_recent_model, . - add_recent_model
.endif

// Finalizes the held entity, adds it to a slot and names it.
.ifndef FROM_C_place_held_object
	.section .text.place_held_object,"ax",@progbits
	.globl place_held_object
	.type place_held_object,@function
place_held_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	vmovaps xmm0, xmmword ptr [rip + spooner_held_entity]
	lea r14, [rbp - 48]
	mov rbx, rdi
	vmovaps xmmword ptr [r14], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps ymmword ptr [rip + spooner_held_entity], ymm0
	and dword ptr [rip + int_2ed3c8], 0
	push 5
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, r14
	mov r8, rcx
	xor r9d, r9d
	vzeroupper
	call call_native_int
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_ALPHA
	mov ecx, 255
	mov rsi, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	xor ecx, ecx
	cmp dword ptr [rip + is_placement_alternate_mode], 0
	setne cl
	push 3
	pop r15
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r14
	mov edx, r15d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rdi, qword ptr [rip + spawned_entity_handles]
	lea rsi, [rip + spooner_slot_cursor]
	mov rdx, r14
	xor ecx, ecx
	call store_placed_entity
	mov r14d, eax
	mov eax, eax
	mov rsi, rbx
	imul rdi, rax, 40
	add rdi, qword ptr [rip + spooner_catalog_items]
	call copy_object_short_name
	mov edi, r15d
	call play_ui_sound
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size place_held_object, . - place_held_object
.endif

// Shows why a model could not be spawned.
.ifndef FROM_C_show_spawn_refused_reason
	.section .text.show_spawn_refused_reason,"ax",@progbits
	.globl show_spawn_refused_reason
	.type show_spawn_refused_reason,@function
show_spawn_refused_reason:
	test rdi, rdi
	je .L156479
	push rbp
	mov rbp, rsp
	call is_model_allowed
	test eax, eax
	lea rax, [rip + aSpawnQueueFull_0]
	lea rdi, [rip + aThisModelIsNot]
	cmove rdi, rax
	pop rbp
	jmp translate_text
.L156479:
	lea rdi, [rip + aModelNotFound]
	jmp translate_text
	.size show_spawn_refused_reason, . - show_spawn_refused_reason
.endif

// Maps a flat list index to its handle slot and kind.
.ifndef FROM_C_get_spawned_entity_slot
	.section .text.get_spawned_entity_slot,"ax",@progbits
	.globl get_spawned_entity_slot
	.type get_spawned_entity_slot,@function
get_spawned_entity_slot:
	cmp edi, 31
	jg .L156a1c
	movsxd rax, edi
	and dword ptr [rsi], 0
	shl rax, 4
	add rax, qword ptr [rip + spawned_entity_handles]
	ret
.L156a1c:
	cmp edi, 63
	ja .L156a3d
	mov dword ptr [rsi], 1
	mov ecx, edi
	mov rax, qword ptr [rip + bodyguard_handles]
	shl rcx, 4
	lea rax, [rax + rcx - 512]
	ret
.L156a3d:
	mov eax, edi
	cmp edi, 71
	ja .L156a5b
	imul rax, rax, 24
	and dword ptr [rsi], 0
	lea rcx, [rip + tracked_spawn_slots]
	lea rax, [rax + rcx - 1536]
	ret
.L156a5b:
	shl rax, 4
	lea rcx, [rip + spawned_ped_handles]
	mov dword ptr [rsi], 2
	lea rax, [rax + rcx - 1152]
	ret
	.size get_spawned_entity_slot, . - get_spawned_entity_slot
.endif

// Releases a queued request's model and clears it.
.ifndef FROM_C_clear_spawn_request
	.section .text.clear_spawn_request,"ax",@progbits
	.globl clear_spawn_request
	.type clear_spawn_request,@function
clear_spawn_request:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp dword ptr [rdi + 12], 0
	mov rbx, rdi
	je .L156a97
	mov rsi, qword ptr [rbx + 24]
	test rsi, rsi
	je .L156a97
	mov edi, NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED
	call call_native_one_argument
.L156a97:
	and dword ptr [rbx], 0
	and dword ptr [rbx + 12], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size clear_spawn_request, . - clear_spawn_request
.endif

// Unsure: searches a game pool for the best match near a position.
.ifndef FROM_C_find_ground_for_placement
	.section .text.find_ground_for_placement,"ax",@progbits
	.globl find_ground_for_placement
	.type find_ground_for_placement,@function
find_ground_for_placement:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov qword ptr [rbp - 120], rdi
	mov edi, GAME_E0EBCB0
	mov r15, r8
	mov r14, rcx
	vmovss dword ptr [rbp - 48], xmm0
	mov qword ptr [rbp - 112], rdx
	mov qword ptr [rbp - 104], rsi
	call read_game_global_pointer
	mov rbx, rax
	test rax, rax
	je .L156ae4
	mov rdi, qword ptr [rbx]
	jmp .L156ae6
.L156ae4:
	xor edi, edi
.L156ae6:
	test r15, r15
	je .L156aef
	and dword ptr [r15], 0
.L156aef:
	mov r12, rdi
	call is_valid_pointer
	test eax, eax
	je .L156c5b
	vmovss xmm0, dword ptr [rbp - 48]
	mov qword ptr [rbp - 88], r15
	mov qword ptr [rbp - 96], r14
	mov eax, dword ptr [rbx + 8]
	mov r15d, dword ptr [rbx + 12]
	mov r14d, dword ptr [rbx + 40]
	mov rbx, qword ptr [rbx + 32]
	mov rdi, rbx
	mov qword ptr [rbp - 128], rax
	vmulss xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 52], xmm0
	call is_valid_pointer
	test r14d, r14d
	mov dword ptr [rbp - 68], r14d
	mov rdx, r12
	mov qword ptr [rbp - 64], 0
	setne r13b
	xor r14d, r14d
	and r13b, al
.L156b4c:
	cmp r15d, 262144
	setb al
	cmp r14, r15
	setb cl
	and cl, al
	test r13b, cl
	je .L156c43
	mov eax, dword ptr [rbx + 4*r14]
	andn eax, eax, dword ptr [rbp - 68]
	jne .L156c37
	mov r12, r15
	mov r15d, r13d
	mov r13, rbx
	mov rbx, qword ptr [rdx + 32]
	mov qword ptr [rbp - 48], rdx
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L156c2a
	mov rax, qword ptr [rbp - 120]
	cmp qword ptr [rbx + 96], rax
	jne .L156c2a
	mov rax, qword ptr [rbp - 112]
	mov rdx, qword ptr [rbp - 48]
	mov rbx, r13
	cmp rdx, qword ptr [rax]
	je .L156c31
	mov r13d, r15d
	cmp rdx, qword ptr [rax + 8]
	je .L156c34
	mov r15, r12
	cmp rdx, qword ptr [rax + 16]
	je .L156c37
	cmp rdx, qword ptr [rax + 24]
	je .L156c37
	mov rax, qword ptr [rbp - 88]
	test rax, rax
	je .L156bd9
	inc dword ptr [rax]
.L156bd9:
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rbp - 76]
	call get_entity_coords_2d
	mov rax, qword ptr [rbp - 104]
	vmovss xmm1, dword ptr [rbp - 72]
	vmovss xmm0, dword ptr [rbp - 76]
	mov rdx, qword ptr [rbp - 48]
	vsubss xmm1, xmm1, dword ptr [rax + 4]
	vsubss xmm0, xmm0, dword ptr [rax]
	mov rax, qword ptr [rbp - 64]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbp - 52]
	vucomiss xmm0, xmm1
	vminss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 52], xmm0
	cmova rax, rdx
	mov qword ptr [rbp - 64], rax
	jmp .L156c37
.L156c2a:
	mov rdx, qword ptr [rbp - 48]
	mov rbx, r13
.L156c31:
	mov r13d, r15d
.L156c34:
	mov r15, r12
.L156c37:
	add rdx, qword ptr [rbp - 128]
	inc r14
	jmp .L156b4c
.L156c43:
	mov rax, qword ptr [rbp - 96]
	test rax, rax
	je .L156c55
	vmovss xmm0, dword ptr [rbp - 52]
	vmovss dword ptr [rax], xmm0
.L156c55:
	mov rax, qword ptr [rbp - 64]
	jmp .L156c5d
.L156c5b:
	xor eax, eax
.L156c5d:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_ground_for_placement, . - find_ground_for_placement
.endif

// Sets position, rotation and the chosen flags on a new object.
.ifndef FROM_C_apply_spawned_object_options
	.section .text.apply_spawned_object_options,"ax",@progbits
	.globl apply_spawned_object_options
	.type apply_spawned_object_options,@function
apply_spawned_object_options:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, r8d
	mov r15, rsi
	mov r14, rdi
	mov r12, rcx
	mov rcx, rdx
	push 8
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rsi, r14
	xor r9d, r9d
	call call_native_with_position
	mov rdi, r14
	mov rsi, r12
	call set_entity_rotation_radians
	test bl, 1
	je .L156cc6
	push 3
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L156cc6:
	test bl, 2
	jne .L156ce4
	push 5
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, r14
	xor ecx, ecx
	xor r9d, r9d
	call call_native_int
.L156ce4:
	test bl, 4
	jne .L156cf6
	mov rdi, r15
	mov rsi, r14
	xor edx, edx
	call set_entity_invincible
.L156cf6:
	test bl, 8
	je .L156d14
	push 3
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	mov rsi, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L156d14:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_spawned_object_options, . - apply_spawned_object_options
.endif

// Unpacks a bit mask into the flag bytes of an entity's record.
.ifndef FROM_C_set_entity_record_flags
	.section .text.set_entity_record_flags,"ax",@progbits
	.globl set_entity_record_flags
	.type set_entity_record_flags,@function
set_entity_record_flags:
	test ecx, ecx
	js .L156d80
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor eax, eax
	test edi, edi
	mov ebx, ecx
	setne al
	lea edi, [rax + rax + 1]
	push 1
	pop rcx
	call get_spawned_entity_state
	test rax, rax
	je .L156d7a
	vpbroadcastb xmm1, byte ptr [rip + spooner_byte_244922]
	vmovd xmm0, ebx
	mov esi, ebx
	mov edx, ebx
	mov ecx, ebx
	shr sil
	shr dl, 2
	shr cl, 3
	vpinsrb xmm0, xmm0, esi, 1
	vpinsrb xmm0, xmm0, edx, 2
	vpinsrb xmm0, xmm0, ecx, 3
	vpand xmm0, xmm0, xmm1
	vmovd dword ptr [rax + 58], xmm0
.L156d7a:
	add rsp, 8
	pop rbx
	pop rbp
.L156d80:
	ret
	.size set_entity_record_flags, . - set_entity_record_flags
.endif

// Applies one edited property to the selected object and records undo.
.ifndef FROM_C_change_object_property
	.section .text.change_object_property,"ax",@progbits
	.globl change_object_property
	.type change_object_property,@function
change_object_property:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	xor eax, eax
	cmp dword ptr [rdi + 4], 0
	mov rbx, rdx
	mov r15d, esi
	mov r14, rdi
	mov qword ptr [rbp - 72], rcx
	setne al
	lea r12d, [rax + rax + 1]
	push 1
	pop rcx
	mov edi, r12d
	call get_spawned_entity_state
	test rax, rax
	je .L156e2f
	mov r13, rax
	movzx eax, word ptr [r14 + 196]
	cmp ax, 100
	je .L156e2f
	cwde
	mov dword ptr [rbp - 56], r12d
	mov r12d, r15d
	mov rsi, rbx
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	mov r15, qword ptr [rbp - 72]
	mov rdi, r15
	call hook_entity_scale
	movsx eax, word ptr [r14 + 196]
	mov rdi, r15
	mov r15d, r12d
	mov r12d, dword ptr [rbp - 56]
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	call set_matrix_scale
	movsx edx, word ptr [r14 + 196]
	mov edi, r12d
	mov esi, r15d
	mov word ptr [r13 + 56], dx
	call remember_last_edit
.L156e2f:
	mov eax, dword ptr [r14 + 168]
	add eax, -2
	cmp eax, 4
	ja .L15713b
	lea rcx, [rip + jpt_156E50]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov rdi, rbx
	call change_selected_entity
	push 5
	pop rdx
	push 1
	pop r14
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, rbx
	xor ecx, ecx
	mov r8, r14
	xor r9d, r9d
	call call_native_int
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, rbx
	mov rcx, r14
	xor r8d, r8d
	xor r9d, r9d
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp call_native_int
	add r14, 200
	mov rdi, r14
	call get_entity_from_handle
	test rax, rax
	je .L156edd
	lea rsi, [rbp - 104]
	mov rdi, rax
	mov r13, rax
	call capture_entity_transform
	mov rdi, r13
	mov rsi, r14
	lea rdx, [rbp - 104]
	call record_removed_entity
	mov rdi, r14
	mov rsi, rbx
	call update_removed_entry_handle
.L156edd:
	lea r13, [rbp - 280]
	push 5
	pop rsi
	mov rdi, r13
	mov edx, r12d
	mov ecx, r15d
	call build_undo_entry
	vmovups xmm0, xmmword ptr [r14]
	mov rdi, r13
	vmovups xmmword ptr [r13 + 16], xmm0
	call push_undo_entry
	and qword ptr [rip + spooner_long_2ed538], 0
	and qword ptr [rip + last_aimed_entity], 0
	mov edi, r12d
	mov esi, r15d
	call get_entity_record_index
	mov rdi, rbx
	xor esi, esi
	mov dword ptr [rip + spooner_selected_record_index], eax
	call set_highlighted_entity
	lea rdi, [rip + spooner_carried_entity]
	mov rsi, r14
	mov byte ptr [rip + is_spooner_property_changed], 0
	call is_same_handle
	test eax, eax
	je .L156f54
	and dword ptr [rip + has_spooner_carried_entity], 0
.L156f54:
	mov eax, dword ptr [rip + spooner_property_index]
	test eax, eax
	je .L1571a5
	dec al
	push 1
	pop rcx
	shlx rax, rcx, rax
	lock
	or qword ptr [rip + spooner_pending_input_bits], rax
	and dword ptr [rip + spooner_property_index], 0
	jmp .L1571a5
	mov r15, qword ptr [rip + spooner_history_block]
	add r14, 200
	push 16
	pop r12
.L156f92:
	sub r12, 1
	jb .L1571a5
	mov rdi, r15
	mov rsi, r14
	call is_same_handle
	test eax, eax
	je .L156fb9
	mov rax, qword ptr [rbx]
	mov qword ptr [r15], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [r15 + 8], rax
.L156fb9:
	mov al, byte ptr [r15 + 124]
	mov ecx, eax
	and cl, -2
	cmp cl, 8
	jne .L156fe8
	lea rdi, [r15 + 16]
	mov rsi, r14
	call is_same_handle
	test eax, eax
	je .L157007
	mov rax, qword ptr [rbx]
	mov qword ptr [r15 + 16], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [r15 + 24], rax
	jmp .L157007
.L156fe8:
	cmp al, 5
	jne .L157007
	mov rdi, r15
	mov rsi, rbx
	call is_same_handle
	test eax, eax
	je .L157007
	lea rdi, [r15 + 16]
	mov rsi, rbx
	call update_removed_entry_handle
.L157007:
	add r15, 176
	jmp .L156f92
	lea rsi, [rbp - 60]
	lea rdi, [r14 + 200]
	and dword ptr [rsi], 0
	call find_tracked_entity_slot
	lea rcx, [r14 + 200]
	lea rdi, [r14 + 200]
	mov r13d, eax
	mov qword ptr [rbp - 56], rcx
	call get_entity_from_handle
	test r13d, r13d
	setns cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L1570f3
	vmovsd xmm0, qword ptr [r14 + 172]
	lea rcx, [rbp - 104]
	mov rdi, rax
	vmovsd qword ptr [rcx], xmm0
	vmovss xmm0, dword ptr [r14 + 180]
	vmovss dword ptr [rbp - 44], xmm0
	call draw_entity_bounds_box
	vaddss xmm0, xmm0, dword ptr [rbp - 44]
	vmovss dword ptr [rbp - 44], xmm0
	mov rdi, qword ptr [rbp - 72]
	call draw_entity_bounds_box
	vmovss xmm1, dword ptr [rbp - 44]
	lea rcx, [rbp - 104]
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [rcx + 8], xmm0
	push 8
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rsi, rbx
	xor r9d, r9d
	call call_native_with_position
	mov r14d, dword ptr [rbp - 60]
	lea rdi, [rbp - 280]
	push 3
	pop rsi
	mov edx, r14d
	mov ecx, r13d
	call build_undo_entry
	lea rdi, [rbp - 280]
	call push_undo_entry
	mov rdi, qword ptr [rbp - 56]
	mov rsi, rbx
	call replace_handle_in_records
	mov edi, r14d
	mov esi, r13d
	call delete_tracked_slot_entity
.L1570f3:
	lea r14, [rbp - 280]
	push 1
	pop rsi
	mov rdi, r14
	mov edx, r12d
	mov ecx, r15d
	call build_undo_entry
	test r13d, r13d
	mov rdi, r14
	setns byte ptr [r14 + 128]
	call push_undo_entry
	mov edi, r12d
	mov esi, r15d
	call get_entity_record_index
	mov rdi, rbx
	xor esi, esi
	mov dword ptr [rip + spooner_selected_record_index], eax
	call set_highlighted_entity
	jmp .L1571a5
.L15713b:
	lea r13, [rbp - 280]
	push 1
	pop rsi
	mov rdi, r13
	mov edx, r12d
	mov ecx, r15d
	call build_undo_entry
	mov rdi, r13
	call push_undo_entry
	cmp dword ptr [r14 + 168], 5
	jne .L1571a5
	mov edi, r12d
	mov esi, r15d
	call get_entity_record_index
	mov rdi, rbx
	xor esi, esi
	mov dword ptr [rip + spooner_selected_record_index], eax
	call set_highlighted_entity
	lea rdi, [rip + aACopyStandsInI]
	call translate_text
	mov rdi, rax
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_editor_message
.L1571a5:
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size change_object_property, . - change_object_property
.endif

// Finds the next empty slot among 32 placed objects.
.ifndef FROM_C_has_free_object_slot
	.section .text.has_free_object_slot,"ax",@progbits
	.globl has_free_object_slot
	.type has_free_object_slot,@function
has_free_object_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, dword ptr [rip + spooner_slot_cursor]
	xor ebx, ebx
.L1571ca:
	cmp ebx, 32
	je .L1571f8
	lea r15d, [r14 + rbx]
	mov edi, r15d
	and edi, 31
	shl edi, 4
	add rdi, qword ptr [rip + spawned_entity_handles]
	call get_entity_from_handle
	test rax, rax
	je .L1571f1
	inc ebx
	jmp .L1571ca
.L1571f1:
	mov dword ptr [rip + spooner_slot_cursor], r15d
.L1571f8:
	xor eax, eax
	cmp ebx, 32
	setb al
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size has_free_object_slot, . - has_free_object_slot
.endif

// Puts a handle in a slot, deleting the oldest when all are full.
.ifndef FROM_C_store_placed_entity
	.section .text.store_placed_entity,"ax",@progbits
	.globl store_placed_entity
	.type store_placed_entity,@function
store_placed_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14d, dword ptr [rsi]
	mov rbx, rdx
	mov r12, rsi
	mov r13, rdi
	test ecx, ecx
	je .L157271
	mov esi, dword ptr [rip + scaled_bodyguard_mask]
	mov edx, r14d
	mov rdi, r13
	and edx, 31
	call find_free_bit_slot
	test eax, eax
	js .L157349
	mov r15d, eax
	mov eax, eax
	mov ecx, r15d
	shl rax, 4
	sub ecx, r14d
	add r13, rax
	and ecx, 31
	lea ecx, [r14 + rcx + 1]
	mov dword ptr [r12], ecx
	push 3
	pop rsi
	mov r12, r13
	jmp .L15732c
.L157271:
	lea eax, [r14 + 1]
	mov qword ptr [rbp - 72], r14
	mov qword ptr [rbp - 56], rbx
	mov dword ptr [r12], eax
	mov eax, r14d
	mov r14, r13
	and eax, 31
	mov r12d, eax
	shl r12d, 4
	add r12, r13
	push 1
	pop r13
	mov qword ptr [rbp - 48], rax
	imul rax, rax, 40
	mov qword ptr [rbp - 64], rax
.L1572a4:
	cmp r13d, 32
	je .L157321
	mov rdi, r12
	vzeroupper
	call is_in_spawned_list
	test eax, eax
	je .L157321
	mov rax, qword ptr [rbp - 72]
	lea r15d, [rax + r13]
	and r15d, 31
	mov ebx, r15d
	shl ebx, 4
	add rbx, r14
	mov rdi, rbx
	call is_in_spawned_list
	test eax, eax
	jne .L15731c
	mov rdi, rbx
	push 4
	pop rsi
	call delete_tracked_entity
	vmovups xmm0, xmmword ptr [r12]
	mov rsi, qword ptr [rbp - 64]
	imul rcx, r15, 40
	vmovups xmmword ptr [rbx], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [r12], xmm0
	mov rax, qword ptr [rip + spooner_catalog_items]
	mov rdx, qword ptr [rax + rsi + 32]
	mov qword ptr [rax + rcx + 32], rdx
	vmovups ymm0, ymmword ptr [rax + rsi]
	vmovups ymmword ptr [rax + rcx], ymm0
.L15731c:
	inc r13d
	jmp .L1572a4
.L157321:
	mov rbx, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 48]
	push 4
	pop rsi
.L15732c:
	mov rdi, r12
	vzeroupper
	call delete_tracked_entity
	mov rax, qword ptr [rbx]
	mov qword ptr [r12], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [r12 + 8], rax
	jmp .L15734d
.L157349:
	push -1
	pop r15
.L15734d:
	mov eax, r15d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size store_placed_entity, . - store_placed_entity
.endif

// Stores the selected entity and the last value applied.
.ifndef FROM_C_remember_last_edit
	.section .text.remember_last_edit,"ax",@progbits
	.globl remember_last_edit
	.type remember_last_edit,@function
remember_last_edit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edx
	mov r14d, esi
	mov r15d, edi
	call get_tracked_entity_slot
	vmovups xmm0, xmmword ptr [rax]
	vmovaps xmmword ptr [rip + last_edited_entity], xmm0
	mov dword ptr [rip + last_edit_slot_index], r15d
	mov dword ptr [rip + last_edit_slot_generation], r14d
	mov dword ptr [rip + last_edit_kind], ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size remember_last_edit, . - remember_last_edit
.endif

// Replaces a handle in the list of removed map things.
.ifndef FROM_C_update_removed_entry_handle
	.section .text.update_removed_entry_handle,"ax",@progbits
	.globl update_removed_entry_handle
	.type update_removed_entry_handle,@function
update_removed_entry_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15d, 5760
	add r15, qword ptr [rip + picked_up_entity_records]
	mov rbx, rsi
	mov r14, rdi
	push 64
	pop r12
.L1573c3:
	sub r12, 1
	jb .L1573ed
	mov rdi, r15
	mov rsi, r14
	call is_same_handle
	test eax, eax
	je .L1573e7
	mov rax, qword ptr [rbx]
	mov qword ptr [r15 + 48], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [r15 + 56], rax
.L1573e7:
	add r15, 72
	jmp .L1573c3
.L1573ed:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size update_removed_entry_handle, . - update_removed_entry_handle
.endif

// Saves a removed map entity's position and model for undo.
.ifndef FROM_C_record_removed_entity
	.section .text.record_removed_entity,"ax",@progbits
	.globl record_removed_entity
	.type record_removed_entity,@function
record_removed_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r12, rdx
	mov r14, rsi
	mov r15, rdi
	call find_free_removed_slot
	mov rbx, rax
	test rax, rax
	je .L15745f
	mov rax, qword ptr [r14]
	mov rdi, r15
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx], rax
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rbx + 8], rax
	vmovups xmmword ptr [rbx + 48], xmm0
	call get_entity_stored_model
	mov qword ptr [rbx + 64], rax
	vmovups xmm0, xmmword ptr [r12]
	vmovups xmm1, xmmword ptr [r12 + 12]
	vmovups xmmword ptr [rbx + 16], xmm0
	vmovups xmmword ptr [rbx + 28], xmm1
	push 1
	pop rdx
	mov rdi, r15
	mov rsi, r14
	call set_entity_state_flags
.L15745f:
	xor eax, eax
	test rbx, rbx
	setne al
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size record_removed_entity, . - record_removed_entity
.endif

// Captures an object's current state into an undo record.
.ifndef FROM_C_build_undo_entry
	.section .text.build_undo_entry,"ax",@progbits
	.globl build_undo_entry
	.type build_undo_entry,@function
build_undo_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13d, esi
	mov rbx, rdi
	mov edi, edx
	mov esi, ecx
	mov r14d, ecx
	mov r15d, edx
	call get_tracked_entity_slot
	vxorps xmm0, xmm0, xmm0
	mov r12, rax
	vmovups ymmword ptr [rbx + 128], ymm0
	vmovups ymmword ptr [rbx], ymm0
	vmovups ymmword ptr [rbx + 32], ymm0
	vmovups ymmword ptr [rbx + 64], ymm0
	vmovups ymmword ptr [rbx + 96], ymm0
	vmovups ymmword ptr [rbx + 144], ymm0
	mov rdi, r12
	mov rax, qword ptr [rax]
	mov qword ptr [rbx], rax
	mov rax, qword ptr [r12 + 8]
	mov qword ptr [rbx + 8], rax
	mov byte ptr [rbx + 124], r13b
	mov byte ptr [rbx + 125], r15b
	vzeroupper
	call get_model_hash_by_handle
	mov qword ptr [rbx + 32], rax
	xor eax, eax
	movsxd r13, r14d
	cmp r15d, 3
	jne .L1574fd
	imul rax, r13, 24
	lea rcx, [rip + tracked_spawn_slots]
	mov eax, dword ptr [rax + rcx + 16]
.L1574fd:
	lea rcx, [rbx + 40]
	mov edi, r15d
	mov esi, r14d
	mov rdx, r12
	mov dword ptr [rbx + 96], eax
	call capture_entity_properties
	vmovups xmm0, xmmword ptr [rbx + 40]
	vmovups xmm1, xmmword ptr [rbx + 52]
	mov rdi, r12
	vmovups xmmword ptr [rbx + 80], xmm1
	vmovups xmmword ptr [rbx + 68], xmm0
	call get_entity_from_handle
	cmp r15d, 1
	jne .L157541
	imul rsi, r13, 40
	add rsi, qword ptr [rip + spooner_catalog_items]
	jmp .L157560
.L157541:
	test rax, rax
	je .L157559
	mov rdi, rax
	mov esi, r15d
	mov edx, r14d
	call get_entity_display_name
	mov rsi, rax
	jmp .L157560
.L157559:
	lea rsi, [rip + data_25e0d0]
.L157560:
	add rbx, 129
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp copy_object_short_name
	.size build_undo_entry, . - build_undo_entry
.endif

// Appends a record to the 16-step undo ring, merging repeats.
.ifndef FROM_C_push_undo_entry
	.section .text.push_undo_entry,"ax",@progbits
	.globl push_undo_entry
	.type push_undo_entry,@function
push_undo_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, dword ptr [rip + spooner_data_2cadc4]
	mov rbx, rdi
	test r15d, r15d
	je .L1575b1
	mov eax, dword ptr [rip + undo_history_position]
	dec eax
	and eax, 15
	imul r14, rax, 176
	add r14, qword ptr [rip + spooner_history_block]
	jmp .L1575b4
.L1575b1:
	xor r14d, r14d
.L1575b4:
	cmp byte ptr [rbx + 124], 2
	jne .L1575d0
	test r14, r14
	je .L1575d0
	mov al, byte ptr [r14 + 124]
	and al, -2
	cmp al, 4
	jne .L1575d0
	cmp byte ptr [r14 + 127], 0
	je .L15761e
.L1575d0:
	and dword ptr [rip + undo_history_count], 0
	xor eax, eax
	cmp r15d, 16
	mov rsi, rbx
	setl al
	add eax, r15d
	mov dword ptr [rip + spooner_data_2cadc4], eax
	mov eax, dword ptr [rip + undo_history_position]
	lea ecx, [rax + 1]
	and eax, 15
	imul rdi, rax, 176
	add rdi, qword ptr [rip + spooner_history_block]
	mov dword ptr [rip + undo_history_position], ecx
	mov ecx, 176
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
.L157613:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L15761e:
	mov rdi, r14
	mov rsi, rbx
	call is_same_handle
	test eax, eax
	je .L1575d0
	vmovups xmm0, xmmword ptr [rbx + 68]
	vmovups xmm1, xmmword ptr [rbx + 80]
	vmovups xmmword ptr [r14 + 80], xmm1
	vmovups xmmword ptr [r14 + 68], xmm0
	mov byte ptr [r14 + 127], 1
	and dword ptr [rip + undo_history_count], 0
	jmp .L157613
	.size push_undo_entry, . - push_undo_entry
.endif

// Remembers the entity and point to mark on screen.
.ifndef FROM_C_set_highlighted_entity
	.section .text.set_highlighted_entity,"ax",@progbits
	.globl set_highlighted_entity
	.type set_highlighted_entity,@function
set_highlighted_entity:
	mov rax, qword ptr [rdi]
	test rsi, rsi
	mov qword ptr [rip + highlighted_entity_handle], rax
	mov rax, qword ptr [rdi + 8]
	mov qword ptr [rip + spooner_data_2cadf8], rax
	lea rax, [rip + spooner_long_2cae38]
	cmovne rax, rsi
	mov rcx, qword ptr [rax]
	mov qword ptr [rip + spooner_long_2cae20], rcx
	mov eax, dword ptr [rax + 8]
	mov dword ptr [rip + spooner_int_2cae28], eax
	mov rax, qword ptr [rip + spooner_long_2cae44]
	mov qword ptr [rip + spooner_long_2cae2c], rax
	mov eax, dword ptr [rip + highlighted_entity_info]
	mov dword ptr [rip + spooner_int_2cae34], eax
	ret
	.size set_highlighted_entity, . - set_highlighted_entity
.endif

// Computes an entity's bounds and draws a box around it.
.ifndef FROM_C_draw_entity_bounds_box
	.section .text.draw_entity_bounds_box,"ax",@progbits
	.globl draw_entity_bounds_box
	.type draw_entity_bounds_box,@function
draw_entity_bounds_box:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	lea rsi, [rbp - 40]
	lea rdx, [rbp - 28]
	mov rbx, rdi
	call get_entity_bounds
	test eax, eax
	je .L1576e9
	lea r14, [rbp - 112]
	mov rdi, rbx
	mov rsi, r14
	call copy_scaled_entity_matrix
	lea rcx, [rip + data_27e408]
	lea rsi, [rbp - 40]
	lea rdx, [rbp - 28]
	mov rdi, r14
	call get_box_support_distance
	jmp .L1576ed
.L1576e9:
	vxorps xmm0, xmm0, xmm0
.L1576ed:
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
	ret
	.size draw_entity_bounds_box, . - draw_entity_bounds_box
.endif

// Switches the selection, releasing the previous one.
.ifndef FROM_C_change_selected_entity
	.section .text.change_selected_entity,"ax",@progbits
	.globl change_selected_entity
	.type change_selected_entity,@function
change_selected_entity:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rsi, [rbp - 12]
	mov rbx, rdi
	lea rdi, [rip + selected_entity_handle]
	and dword ptr [rsi], 0
	call find_tracked_entity_slot
	test eax, eax
	js .L157720
	mov edi, dword ptr [rbp - 12]
	mov esi, eax
	call delete_tracked_slot_entity
.L157720:
	mov rax, qword ptr [rbx]
	mov qword ptr [rip + selected_entity_handle], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rip + spooner_data_2cae08], rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size change_selected_entity, . - change_selected_entity
.endif

// Stores a message and the frame it appeared.
.ifndef FROM_C_set_editor_message
	.section .text.set_editor_message,"ax",@progbits
	.globl set_editor_message
	.type set_editor_message,@function
set_editor_message:
	mov qword ptr [rip + editor_message_text], rdi
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + spooner_int_2cadec], eax
	ret
	.size set_editor_message, . - set_editor_message
.endif

// Returns a free entry for a removed thing, or says the list is full.
.ifndef FROM_C_find_free_removed_slot
	.section .text.find_free_removed_slot,"ax",@progbits
	.globl find_free_removed_slot
	.type find_free_removed_slot,@function
find_free_removed_slot:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, -5688
	mov edi, 5760
.L157763:
	add rbx, -72
	cmp rbx, -10368
	je .L157794
	lea r14, [rdi + 72]
	add rdi, qword ptr [rip + picked_up_entity_records]
	call get_entity_from_handle
	mov rdi, r14
	test rax, rax
	jne .L157763
	mov rax, qword ptr [rip + picked_up_entity_records]
	sub rax, rbx
	jmp .L1577aa
.L157794:
	lea rdi, [rip + aTooManyThingsR]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	xor eax, eax
.L1577aa:
	pop rbx
	pop r14
	pop rbp
	ret
	.size find_free_removed_slot, . - find_free_removed_slot
.endif

// Returns the field at 96 of a found record.
.ifndef FROM_C_get_entity_stored_model
	.section .text.get_entity_stored_model,"ax",@progbits
	.globl get_entity_stored_model
	.type get_entity_stored_model,@function
get_entity_stored_model:
	push rbp
	mov rbp, rsp
	call find_entity_component
	test rax, rax
	je .L1577c3
	mov rax, qword ptr [rax + 96]
	jmp .L1577c5
.L1577c3:
	xor eax, eax
.L1577c5:
	pop rbp
	ret
	.size get_entity_stored_model, . - get_entity_stored_model
.endif

// Reads an entity's position, rotation, size and flags.
.ifndef FROM_C_capture_entity_properties
	.section .text.capture_entity_properties,"ax",@progbits
	.globl capture_entity_properties
	.type capture_entity_properties,@function
capture_entity_properties:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rcx
	xor ecx, ecx
	mov r12, rdx
	mov r15d, edi
	call get_spawned_entity_state
	mov r14, rax
	push 1
	pop rdx
	mov edi, NATIVE_GET_ENTITY_COORDS
	mov rsi, r12
	mov rcx, rbx
	call call_native_vector_result
	lea rsi, [rbx + 12]
	mov rdi, r12
	call get_entity_rotation_degrees
	cmp r15d, 4
	jne .L157827
	mov rdi, r12
	call get_entity_from_handle
	mov rdi, rax
	call get_vehicle_scale_percent
	mov word ptr [rbx + 24], ax
	test r14, r14
	jne .L157835
	mov al, 6
	jmp .L15785e
.L157827:
	test r14, r14
	je .L15786a
	movzx eax, word ptr [r14 + 56]
	mov word ptr [rbx + 24], ax
.L157835:
	mov al, byte ptr [r14 + 60]
	mov dl, byte ptr [r14 + 61]
	mov cl, byte ptr [r14 + 59]
	shl al, 2
	shl dl, 3
	add cl, cl
	or cl, byte ptr [r14 + 58]
	or dl, al
	cmp byte ptr [r14 + 65], 0
	setne al
	shl al, 4
	or al, dl
	or al, cl
.L15785e:
	mov byte ptr [rbx + 26], al
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L15786a:
	mov al, 6
	mov word ptr [rbx + 24], 100
	cmp r15d, 1
	jne .L15785e
	cmp dword ptr [rip + is_placement_alternate_mode], 0
	setne al
	or al, 6
	jmp .L15785e
	.size capture_entity_properties, . - capture_entity_properties
.endif

// Returns a readable name for an entity, or an unknown label.
.ifndef FROM_C_get_entity_display_name
	.section .text.get_entity_display_name,"ax",@progbits
	.globl get_entity_display_name
	.type get_entity_display_name,@function
get_entity_display_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	cmp esi, 1
	mov r13d, dword ptr [rdi + 156]
	mov r14d, esi
	mov rbx, rdi
	setne al
	test edx, edx
	sets cl
	or cl, al
	jne .L1578d1
	mov ecx, edx
	mov rax, qword ptr [rip + spooner_catalog_items]
	imul rcx, rcx, 40
	cmp byte ptr [rax + rcx], 0
	je .L1578d1
	add rax, rcx
	jmp .L1579ca
.L1578d1:
	cmp qword ptr [rip + spooner_long_2ed570], rbx
	jne .L1578f8
	cmp dword ptr [rip + spooner_int_2ed578], r13d
	jne .L1578f8
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + spooner_int_2ed57c]
	cmp eax, 31
	jb .L1579c3
.L1578f8:
	mov r15, qword ptr [rbx + 32]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L15790e
	mov rdi, qword ptr [r15 + 96]
	jmp .L157910
.L15790e:
	xor edi, edi
.L157910:
	cmp r14d, 1
	jne .L157931
	call find_model_name
	test rax, rax
	je .L157984
	lea rdi, [rip + entity_display_name_buffer]
	mov rsi, rax
	call copy_object_short_name
	jmp .L1579a9
.L157931:
	cmp r14d, 3
	jne .L15794d
	lea rdi, [rip + aStashBag]
	call translate_text
	mov r12, rax
	test rax, rax
	je .L157984
	jmp .L157993
.L15794d:
	lea r12, [rbp - 240]
	mov rdi, rbx
	mov rsi, r12
	call write_entity_model_name
	cmp byte ptr [r12], 48
	jne .L157993
	cmp byte ptr [rbp - 239], 120
	jne .L157993
	cmp r14d, 2
	je .L1579dc
	cmp r14d, 4
	jne .L157984
	lea rdi, [rip + aUnknownVehicle]
	jmp .L15798b
.L157984:
	lea rdi, [rip + aUnknownObject]
.L15798b:
	call translate_text
	mov r12, rax
.L157993:
	lea rdi, [rip + entity_display_name_buffer]
	lea rsi, [rip + int_2ed5b0]
	mov rdx, r12
	call copy_utf8_string
.L1579a9:
	mov qword ptr [rip + spooner_long_2ed570], rbx
	mov dword ptr [rip + spooner_int_2ed578], r13d
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + spooner_int_2ed57c], eax
.L1579c3:
	lea rax, [rip + entity_display_name_buffer]
.L1579ca:
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1579dc:
	cmp dword ptr [r15 + 612], 4138141302
	lea rax, [rip + aUnknownPerson]
	lea rdi, [rip + aUnknownAnimal]
	cmove rdi, rax
	jmp .L15798b
	.size get_entity_display_name, . - get_entity_display_name
.endif

// Looks up the readable name of a model hash.
.ifndef FROM_C_find_model_name
	.section .text.find_model_name,"ax",@progbits
	.globl find_model_name
	.type find_model_name,@function
find_model_name:
	xor ecx, ecx
	lea rax, [rip + data_279520]
.L157a04:
	lea rdx, [rcx + 16]
	cmp rdx, 800
	je .L157a2e
	cmp qword ptr [rcx + rax], rdi
	mov rcx, rdx
	jne .L157a04
	movzx eax, word ptr [rdx + rax - 8]
	lea rdi, [rip + data_2792d0]
	add rdi, rax
	jmp translate_text
.L157a2e:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rsi, rdi
	shr rsi, 32
	xor esi, edi
	push 14
	pop rdi
	lea rdx, [rbp - 4]
	call get_data_table_record
	lea rcx, [rax + 4]
	test rax, rax
	cmovne rax, rcx
	add rsp, 16
	pop rbp
	ret
	.size find_model_name, . - find_model_name
.endif

// Writes a model's name, or its hex hash, with extra detail.
.ifndef FROM_C_write_entity_model_name
	.section .text.write_entity_model_name,"ax",@progbits
	.globl write_entity_model_name
	.type write_entity_model_name,@function
write_entity_model_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, qword ptr [rdi + 32]
	mov r15, rdi
	mov rbx, rsi
	mov rdi, r14
	call is_valid_pointer
	mov qword ptr [rbp - 48], r14
	test eax, eax
	je .L157a8a
	mov r12, qword ptr [r14 + 96]
	jmp .L157a8d
.L157a8a:
	xor r12d, r12d
.L157a8d:
	mov byte ptr [rbx], 0
	mov al, byte ptr [r15 + 48]
	cmp al, 3
	jne .L157ad9
	xor r13d, r13d
	xor r14d, r14d
.L157a9e:
	cmp r13, 2492
	je .L157ad5
	cmp byte ptr [rbx], 0
	jne .L157ad5
	mov rax, qword ptr [rip + local_player_slot_table]
	cmp qword ptr [rax + r14], r12
	jne .L157acc
	mov edi, r13d
	call get_catalog_entry_name
	mov rdi, rbx
	mov rsi, rax
	call append_string
.L157acc:
	inc r13
	add r14, 12
	jmp .L157a9e
.L157ad5:
	mov al, byte ptr [r15 + 48]
.L157ad9:
	cmp al, 2
	jne .L157b17
	lea r14, [rip + data_2668f0]
	xor r13d, r13d
.L157ae7:
	cmp r13, 327
	je .L157b17
	mov al, byte ptr [rbx]
	test al, al
	jne .L157b19
	cmp qword ptr [r14], r12
	jne .L157b0e
	mov edi, r13d
	call get_catalog_group_text
	mov rdi, rbx
	mov rsi, rax
	call append_string
.L157b0e:
	inc r13
	add r14, 16
	jmp .L157ae7
.L157b17:
	mov al, byte ptr [rbx]
.L157b19:
	cmp al, 46
	je .L157b24
	movzx eax, al
	test eax, eax
	jne .L157b5e
.L157b24:
	mov rdi, rbx
	mov rsi, r12
	call write_hex_hash
	xor esi, esi
	test r12, r12
	je .L157b48
	cmp byte ptr [r15 + 48], 3
	jne .L157b48
	mov rdi, qword ptr [rbp - 48]
	call get_ped_gender_letter
	mov esi, eax
.L157b48:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp append_gender_tag
.L157b5e:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size write_entity_model_name, . - write_entity_model_name
.endif

// Turns typed text into a model hash and its list index.
.ifndef FROM_C_resolve_typed_model
	.section .text.resolve_typed_model,"ax",@progbits
	.globl resolve_typed_model
	.type resolve_typed_model,@function
resolve_typed_model:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	lea r12, [rbp - 56]
	mov rbx, rsi
	mov r13, rdi
	and qword ptr [r12], 0
	mov rsi, r12
	call parse_integer_text
	xor edi, edi
	mov rsi, r13
	mov r15d, eax
	call update_joaat_hash
	mov edi, eax
	call finish_joaat_hash
	and qword ptr [rbx], 0
	mov qword ptr [rbp - 48], rbx
	test r15d, r15d
	mov edi, eax
	mov r14d, eax
	mov rbx, qword ptr [r12]
	cmovne rdi, rbx
	call is_model_allowed
	push -1
	pop r12
	test eax, eax
	jne .L15840a
	test r15d, r15d
	je .L1583d9
.L15839c:
	mov rax, qword ptr [rip + local_player_slot_table]
	xor ecx, ecx
	add rax, 8
.L1583a9:
	cmp rcx, 2492
	je .L1583f6
	test r15d, r15d
	je .L1583c6
	cmp qword ptr [rax - 8], rbx
	je .L1583d4
	mov edx, dword ptr [rax]
	cmp rbx, rdx
	je .L1583d4
	jmp .L1583cb
.L1583c6:
	cmp dword ptr [rax], r14d
	je .L1583d4
.L1583cb:
	inc rcx
	add rax, 12
	jmp .L1583a9
.L1583d4:
	mov r12d, ecx
	jmp .L15840a
.L1583d9:
	lea rdi, [rip + data_265828]
	mov rsi, r13
	call hash_path_text
	mov rdi, rax
	call is_model_allowed
	test eax, eax
	je .L15839c
	jmp .L15840a
.L1583f6:
	mov esi, NATIVE_IS_MODEL_A_PED
	mov rdi, r13
	call resolve_valid_model
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rcx], rax
.L15840a:
	mov eax, r12d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size resolve_typed_model, . - resolve_typed_model
.endif

// Returns the hash of typed text when it is a valid model of a kind.
.ifndef FROM_C_resolve_valid_model
	.section .text.resolve_valid_model,"ax",@progbits
	.globl resolve_valid_model
	.type resolve_valid_model,@function
resolve_valid_model:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rsi
	lea rsi, [rbp - 24]
	mov r14, rdi
	call parse_integer_text
	test eax, eax
	je .L15847b
	mov r14, qword ptr [rbp - 24]
	jmp .L15848d
.L15847b:
	lea rdi, [rip + data_265828]
	mov rsi, r14
	call hash_path_text
	mov r14, rax
.L15848d:
	test r14, r14
	je .L1584ba
	mov edi, NATIVE_IS_MODEL_IN_CDIMAGE
	mov rsi, r14
	call call_native_one_argument
	test eax, eax
	je .L1584ba
	mov rdi, rbx
	mov rsi, r14
	call call_native_one_argument
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	cmovne rax, r14
	jmp .L1584bc
.L1584ba:
	xor eax, eax
.L1584bc:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size resolve_valid_model, . - resolve_valid_model
.endif

// Restores the released entity's flags and records the change for undo.
.ifndef FROM_C_finish_held_edit
	.section .text.finish_held_edit,"ax",@progbits
	.globl finish_held_edit
	.type finish_held_edit,@function
finish_held_edit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov edi, dword ptr [rip + selected_spooner_list]
	test edi, edi
	je .L1584e6
	mov esi, dword ptr [rip + selected_spooner_index]
	call get_tracked_entity_slot
	jmp .L1584e8
.L1584e6:
	xor eax, eax
.L1584e8:
	mov rcx, qword ptr [rip + spooner_data_2ed708]
	or rcx, qword ptr [rip + held_edit_entity]
	je .L158639
	cmp dword ptr [rip + is_spooner_edit_button_down], 0
	je .L15853c
	cmp dword ptr [rip + is_spooner_mode_on], 0
	je .L15853c
	cmp dword ptr [rip + integrity_block_frame], 0
	sete cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L15853c
	lea rdi, [rip + held_edit_entity]
	mov rsi, rax
	call is_same_handle
	test eax, eax
	jne .L158639
.L15853c:
	lea r14, [rip + held_edit_entity]
	mov rdi, r14
	call get_entity_from_handle
	mov edi, dword ptr [rip + held_edit_slot_index]
	mov esi, dword ptr [rip + held_edit_slot_generation]
	mov rdx, r14
	xor ecx, ecx
	mov rbx, rax
	call get_spawned_entity_state
	mov r14, rax
	test rbx, rbx
	setne al
	test r14, r14
	setne cl
	and cl, al
	cmp cl, 1
	jne .L15862d
	movzx ecx, byte ptr [r14 + 59]
	lea r15, [rip + held_edit_entity]
	push 5
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, r15
	xor r9d, r9d
	call call_native_int
	movzx ecx, byte ptr [r14 + 58]
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r15
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r15d, dword ptr [rip + held_edit_slot_index]
	mov edi, r15d
	call is_object_kind
	test eax, eax
	je .L1585ec
	cmp byte ptr [r14 + 58], 0
	jne .L1585ec
	lea rdi, [rip + held_edit_entity]
	mov rsi, rbx
	call release_held_object
	mov r15d, dword ptr [rip + held_edit_slot_index]
.L1585ec:
	mov esi, dword ptr [rip + held_edit_slot_generation]
	lea rbx, [rip + spooner_data_2ed7c4]
	lea rdx, [rip + held_edit_entity]
	mov edi, r15d
	mov rcx, rbx
	call capture_entity_properties
	lea rdi, [rip + spooner_data_2ed7a8]
	push 28
	pop rdx
	mov rsi, rbx
	call memcmp
	test eax, eax
	je .L15862d
	lea rdi, [rip + spooner_data_2ed780]
	call push_undo_entry
.L15862d:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + held_edit_entity], xmm0
.L158639:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size finish_held_edit, . - finish_held_edit
.endif

// Deletes the selected entity, saving an undo record.
.ifndef FROM_C_delete_placed_entity
	.section .text.delete_placed_entity,"ax",@progbits
	.globl delete_placed_entity
	.type delete_placed_entity,@function
delete_placed_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 240
	mov ebx, esi
	mov r14d, edi
	call get_tracked_entity_slot
	mov rax, qword ptr [rax]
	lea r15, [rbp - 48]
	mov edi, r14d
	mov esi, ebx
	mov qword ptr [r15], rax
	call get_tracked_entity_slot
	mov rax, qword ptr [rax + 8]
	vxorps xmm0, xmm0, xmm0
	mov rdi, r15
	vmovaps xmmword ptr [rbp - 80], xmm0
	mov qword ptr [r15 + 8], rax
	call get_entity_from_handle
	xor r15d, r15d
	test rax, rax
	je .L158764
	mov edi, r14d
	mov esi, ebx
	mov r12, rax
	call is_tracked_slot_used
	test eax, eax
	je .L1586c3
	lea rsi, [rbp - 48]
	mov rdi, r12
	mov edx, r14d
	mov ecx, ebx
	call remove_world_entity
	mov r15d, eax
	jmp .L158764
.L1586c3:
	cmp r14d, 4
	jne .L158710
	lea rdi, [rbp - 64]
	call get_player_ped
	test rax, rax
	je .L158710
	lea rdi, [rbp - 64]
	lea rsi, [rbp - 96]
	call get_ped_vehicle
	test rax, rax
	je .L158710
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 48]
	call is_same_handle
	test eax, eax
	je .L158710
	lea rdi, [rip + aYouAreSittingI]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L158764
.L158710:
	lea rdi, [rbp - 272]
	push 3
	pop rsi
	mov edx, r14d
	mov ecx, ebx
	call build_undo_entry
	mov edi, r14d
	call is_object_kind
	test eax, eax
	je .L15873c
	lea rdi, [rbp - 272]
	call push_undo_entry
.L15873c:
	mov edi, r14d
	mov esi, ebx
	call delete_tracked_slot_entity
	lea rcx, [rbp - 143]
	lea rdi, [rip + aSpmDeleteDDS]
	mov esi, r14d
	mov edx, ebx
	xor eax, eax
	call write_log_line
	push 1
	pop r15
.L158764:
	mov eax, r15d
	add rsp, 240
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size delete_placed_entity, . - delete_placed_entity
.endif

// Unsure: records undo and restores an entity from its stored entry.
.ifndef FROM_C_reset_placed_entity
	.section .text.reset_placed_entity,"ax",@progbits
	.globl reset_placed_entity
	.type reset_placed_entity,@function
reset_placed_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 176
	mov ebx, esi
	mov r14d, edi
	call is_tracked_slot_used
	xor r15d, r15d
	test eax, eax
	je .L158812
	mov edi, r14d
	mov esi, ebx
	call get_tracked_entity_slot
	mov rdi, rax
	call get_entity_from_handle
	test rax, rax
	je .L158812
	lea r15, [rbp - 208]
	push 7
	pop rsi
	mov rdi, r15
	mov edx, r14d
	mov ecx, ebx
	call build_undo_entry
	mov r12, qword ptr [rip + picked_up_entity_records]
	mov edi, r14d
	mov esi, ebx
	call get_entity_record_index
	cdqe
	mov rdi, r15
	imul rax, rax, 72
	vmovups xmm0, xmmword ptr [r12 + rax + 16]
	vmovups xmm1, xmmword ptr [r12 + rax + 28]
	vmovups xmmword ptr [r15 + 68], xmm0
	vmovups xmmword ptr [r15 + 80], xmm1
	call push_undo_entry
	push 1
	pop r15
	mov edi, r14d
	mov esi, ebx
	mov edx, r15d
	call give_back_tracked_entity
.L158812:
	mov eax, r15d
	add rsp, 176
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size reset_placed_entity, . - reset_placed_entity
.endif

// Checks by kind whether an entity can be edited now.
.ifndef FROM_C_can_entity_be_edited
	.section .text.can_entity_be_edited,"ax",@progbits
	.globl can_entity_be_edited
	.type can_entity_be_edited,@function
can_entity_be_edited:
	mov eax, edi
	and eax, -3
	cmp eax, 1
	jne .L158833
	push 1
	pop rax
	ret
.L158833:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	cmp edi, 2
	jne .L158863
	mov rdi, rbx
	call is_ped_safe_to_use
	test eax, eax
	je .L15887f
	mov esi, dword ptr [rbx + 156]
	mov rdi, rbx
	call find_entity_physics_record
	test rax, rax
	setne al
	jmp .L158881
.L158863:
	mov rdi, rbx
	call is_entity_vehicle
	test eax, eax
	je .L15887f
	mov rdi, rbx
	call get_resize_refusal_text
	test rax, rax
	sete al
	jmp .L158881
.L15887f:
	xor eax, eax
.L158881:
	movzx eax, al
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size can_entity_be_edited, . - can_entity_be_edited
.endif

// Saves an extra value for an entity according to its kind.
.ifndef FROM_C_store_entity_extra_value
	.section .text.store_entity_extra_value,"ax",@progbits
	.globl store_entity_extra_value
	.type store_entity_extra_value,@function
store_entity_extra_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edx
	mov r14d, esi
	mov r15d, edi
	call get_tracked_entity_slot
	cmp r15d, 4
	je .L1588db
	cmp r15d, 2
	jne .L1588ef
	mov rcx, qword ptr [rax]
	mov rdx, qword ptr [rip + entity_extra_value_table]
	movsxd rsi, r14d
	shl rsi, 5
	mov qword ptr [rdx + rsi], rcx
	mov rax, qword ptr [rax + 8]
	mov qword ptr [rdx + rsi + 8], rax
	mov dword ptr [rdx + rsi + 24], ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L1588db:
	mov rdi, rax
	mov esi, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp set_vehicle_scale_request
.L1588ef:
	mov edi, r15d
	mov esi, r14d
	mov edx, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp remember_last_edit
	.size store_entity_extra_value, . - store_entity_extra_value
.endif

// Limits a size to 10 up to 200 or 1000 percent.
.ifndef FROM_C_clamp_size_percent
	.section .text.clamp_size_percent,"ax",@progbits
	.globl clamp_size_percent
	.type clamp_size_percent,@function
clamp_size_percent:
	cmp esi, 10
	jge .L15890f
	push 10
	pop rax
	ret
.L15890f:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	call is_object_kind
	test eax, eax
	mov ecx, 200
	mov eax, 1000
	cmove eax, ecx
	cmp ebx, eax
	cmovb eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size clamp_size_percent, . - clamp_size_percent
.endif

// Sets collision, invincibility and freeze on a grabbed entity.
.ifndef FROM_C_freeze_grabbed_entity
	.section .text.freeze_grabbed_entity,"ax",@progbits
	.globl freeze_grabbed_entity
	.type freeze_grabbed_entity,@function
freeze_grabbed_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14d, esi
	mov esi, dword ptr [rip + selected_spooner_index]
	mov rbx, rdi
	xor ecx, ecx
	mov edi, r14d
	mov rdx, rbx
	call get_spawned_entity_state
	test rax, rax
	je .L15897f
	mov byte ptr [rax + 62], 0
	mov byte ptr [rax + 59], 1
	cmp r14d, 1
	jne .L15897a
	cmp dword ptr [rip + is_placement_alternate_mode], 0
	setne cl
	jmp .L15897c
.L15897a:
	xor ecx, ecx
.L15897c:
	mov byte ptr [rax + 58], cl
.L15897f:
	xor r15d, r15d
	push 4
	pop rdx
	push 1
	pop r12
	mov edi, NATIVE_DETACH_ENTITY
	mov rsi, rbx
	mov rcx, r12
	mov r8, r12
	xor r9d, r9d
	call call_native_int
	push 5
	pop rdx
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, rbx
	mov rcx, r12
	mov r8, r12
	xor r9d, r9d
	call call_native_int
	cmp r14d, 1
	jne .L1589cc
	xor r15d, r15d
	cmp dword ptr [rip + is_placement_alternate_mode], 0
	setne r15b
.L1589cc:
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, rbx
	mov rcx, r15
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov dword ptr [rip + is_spooner_selection_dirty], 1
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size freeze_grabbed_entity, . - freeze_grabbed_entity
.endif

// Computes where the player aims on a model and the offsets in centimetres.
.ifndef FROM_C_update_aim_offset_readout
	.section .text.update_aim_offset_readout,"ax",@progbits
	.globl update_aim_offset_readout
	.type update_aim_offset_readout,@function
update_aim_offset_readout:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 152
	mov r14d, esi
	mov esi, dword ptr [GAME_EAB6FE8]
	cmp esi, 1
	ja .L158a2c
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .L158a2c
	test dword ptr [rip + game_blocking_state_flags], 12
	je .L158a3a
.L158a2c:
	add rsp, 152
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L158a3a:
	mov rbx, rdi
	lea rdi, [rbp - 168]
	vxorps xmm0, xmm0, xmm0
	call get_camera_view_matrix
	mov r15, qword ptr [rbx + 56]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L158a6c
	cmp r15, qword ptr [rip + data_2e3880]
	je .L158a71
	mov r15, qword ptr [r15 + 8]
	jmp .L158a78
.L158a6c:
	xor r15d, r15d
	jmp .L158a78
.L158a71:
	mov r15, qword ptr [rip + data_2e3888]
.L158a78:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L158a8a
	mov r15, qword ptr [r15 + 32]
	jmp .L158a8d
.L158a8a:
	xor r15d, r15d
.L158a8d:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L158b42
	vmovss xmm1, dword ptr [rip + int_24068c]
	vmovss xmm2, dword ptr [rip + int_23fd8c]
	vmovss xmm3, dword ptr [rip + int_240138]
	lea rdx, [r15 + 48]
	add r15, 32
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
	lea rcx, [rip + long_2ed860]
	vxorps xmm9, xmm9, xmm9
.L158acf:
	cmp rax, 12
	je .L158b52
	vmovss xmm4, dword ptr [rdx + rax]
	vucomiss xmm4, xmm1
	jb .L158a2c
	vmovss xmm5, dword ptr [rdx + rax - 16]
	vucomiss xmm2, xmm5
	jb .L158a2c
	vucomiss xmm5, xmm4
	jb .L158a2c
	vmovss xmm6, dword ptr [rbx + 4*rax + 72]
	vcvtsi2ss xmm7, xmm15, dword ptr [rip + aim_offset_vertical_percent]
	vsubss xmm8, xmm5, xmm4
	vfmadd213ss xmm7, xmm8, xmm3
	test r14d, r14d
	je .L158b2c
	vcvttss2si esi, xmm7
	cmp dword ptr [rax + rcx], esi
	je .L158b2c
	mov dword ptr [rax + rcx], esi
	inc dword ptr [rip + game_native_call_count]
.L158b2c:
	vcmpltss xmm7, xmm6, xmm0
	add rax, 4
	vblendvps xmm4, xmm4, xmm5, xmm7
	vfmadd231ss xmm9, xmm6, xmm4
	jmp .L158acf
.L158b42:
	test r14d, r14d
	jne .L158a2c
	vxorps xmm9, xmm9, xmm9
	jmp .L158b82
.L158b52:
	test r14d, r14d
	je .L158b82
	cmp dword ptr [rip + is_spooner_mode_on], 0
	jne .L158a2c
	lea rdi, [rbp - 168]
	push 2
	pop r8
	mov rsi, rbx
	mov rcx, r15
	mov r9d, r8d
	call draw_selection_box
	jmp .L158a2c
.L158b82:
	cmp dword ptr [rip + is_spooner_edit_button_down], 0
	je .L158a2c
	vmovss xmm0, dword ptr [rip + int_24057c]
	vbroadcastss xmm4, dword ptr [rip + int_240984]
	vmovss xmm1, dword ptr [rip + int_240850]
	xor eax, eax
.L158baa:
	cmp rax, 3
	je .L158be7
	vmovss xmm2, dword ptr [rbp + 4*rax - 144]
	vcvtsi2ss xmm3, xmm15, dword ptr [rip + aim_offset_side_percent]
	vdivss xmm3, xmm3, xmm0
	vfmadd213ss xmm3, xmm2, dword ptr [rbp + 4*rax - 132]
	vandps xmm2, xmm3, xmm4
	vmovss dword ptr [rbp + 4*rax - 52], xmm3
	inc rax
	vucomiss xmm1, xmm2
	ja .L158baa
	jmp .L158a2c
.L158be7:
	cmp dword ptr [rip + int_2ed86c], 0
	vmovss xmm0, dword ptr [rbp - 52]
	je .L158c9b
	vmovss xmm2, dword ptr [rbp - 44]
	vxorps xmm1, xmm1, xmm1
	lea rdi, [rbp - 112]
	vmovaps xmmword ptr [rbp - 96], xmm4
	vmovaps xmmword ptr [rbp - 80], xmm9
	vmovss dword ptr [rbp - 32], xmm0
	vmovaps xmmword ptr [rdi], xmm1
	vmovss xmm1, dword ptr [rbp - 48]
	vmovss dword ptr [rbp - 40], xmm2
	vaddss xmm2, xmm2, dword ptr [rip + int_2405d4]
	vmovss dword ptr [rbp - 28], xmm1
	vmovss dword ptr [rbp - 36], xmm2
	call get_ground_height_at
	cmp eax, 2
	jne .L158a2c
	vmovss xmm1, dword ptr [rbp - 40]
	vmovss xmm0, dword ptr [rbp - 112]
	vaddss xmm1, xmm1, dword ptr [rip + int_23fd94]
	vucomiss xmm0, xmm1
	jb .L158a2c
	vmovss xmm1, dword ptr [rbp - 36]
	vucomiss xmm1, xmm0
	jb .L158a2c
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vmovss xmm2, dword ptr [rip + int_23fd8c]
	vandps xmm1, xmm1, xmmword ptr [rbp - 80]
	vucomiss xmm2, xmm1
	jbe .L158a2c
	vsubss xmm3, xmm0, dword ptr [rbp - 80]
	vmovss xmm0, dword ptr [rbp - 32]
	vmovss xmm4, dword ptr [rbp - 28]
	jmp .L158ca5
.L158c9b:
	vmovss xmm4, dword ptr [rbp - 48]
	vmovss xmm3, dword ptr [rbp - 44]
.L158ca5:
	vmovss xmm1, dword ptr [rip + int_240a00]
	vmulss xmm2, xmm0, xmm1
	vmulss xmm0, xmm3, xmm1
	vcvttss2si eax, xmm2
	sub eax, dword ptr [rip + int_2ed694]
	vmulss xmm2, xmm4, xmm1
	mov dword ptr [rip + int_2ed6a0], eax
	vcvttss2si eax, xmm2
	sub eax, dword ptr [rip + int_2ed698]
	mov dword ptr [rip + int_2ed6a4], eax
	vcvttss2si eax, xmm0
	sub eax, dword ptr [rip + aim_offset_base_value]
	add eax, dword ptr [rip + int_2ed870]
	mov dword ptr [rip + aim_offset_readout_value], eax
	cmp dword ptr [rip + is_aim_offset_readout_on], 0
	je .L158a2c
	vmovss xmm1, dword ptr [rbp - 140]
	vmovss xmm0, dword ptr [rbp - 144]
	vmulss xmm2, xmm1, xmm1
	vfmadd231ss xmm2, xmm0, xmm0
	vucomiss xmm2, dword ptr [rip + int_240918]
	jbe .L158a2c
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vxorps xmm1, xmm1, xmm2
	call atan2_approx
	vmulss xmm0, xmm0, dword ptr [rip + int_240344]
	vcvttss2si eax, xmm0
	mov dword ptr [rip + int_2ed6c8], eax
	jmp .L158a2c
	.size update_aim_offset_readout, . - update_aim_offset_readout
.endif

// Checks whether a kind number is 1 or 3.
.ifndef FROM_C_is_object_kind
	.section .text.is_object_kind,"ax",@progbits
	.globl is_object_kind
	.type is_object_kind,@function
is_object_kind:
	and edi, -3
	xor eax, eax
	cmp edi, 1
	sete al
	ret
	.size is_object_kind, . - is_object_kind
.endif

// Removes or hides any entity, refusing when it is needed.
.ifndef FROM_C_remove_world_entity
	.section .text.remove_world_entity,"ax",@progbits
	.globl remove_world_entity
	.type remove_world_entity,@function
remove_world_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	vmovups xmm0, xmmword ptr [rsi]
	mov r15d, ecx
	mov ebx, edx
	mov r14, rdi
	vmovaps xmmword ptr [rbp - 80], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 304], ymm0
	test ecx, ecx
	js .L159078
.L15902f:
	lea rsi, [rbp - 80]
	mov rdi, r14
	vzeroupper
	call claim_entity_for_script
	test eax, eax
	je .L159094
	cmp ebx, 2
	jne .L1590b0
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 304]
	call get_ped_vehicle
	xor r12d, r12d
	test rax, rax
	je .L1590d0
	lea rdi, [rip + aItSitsInAVehic]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L159291
.L159078:
	lea rsi, [rbp - 80]
	mov rdi, r14
	vzeroupper
	call get_removal_block_reason
	test eax, eax
	je .L15902f
	mov edi, eax
	call show_removal_block_reason
	jmp .L1590a8
.L159094:
	lea rdi, [rip + aTheGameHasNoRo]
.L15909b:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L1590a8:
	xor r12d, r12d
	jmp .L159291
.L1590b0:
	cmp ebx, 4
	jne .L1590cd
	mov rdi, r14
	call are_vehicle_seats_clear
	mov r12b, 1
	test eax, eax
	jne .L1590d0
	lea rdi, [rip + aSomebodyYouNee]
	jmp .L15909b
.L1590cd:
	xor r12d, r12d
.L1590d0:
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 44], ebx
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymmword ptr [rbp - 160], ymm0
	vmovups ymmword ptr [rbp - 192], ymm0
	vmovups ymmword ptr [rbp - 224], ymm0
	vmovups ymmword ptr [rbp - 256], ymm0
	test r15d, r15d
	js .L15914b
	lea rdx, [rbp - 80]
	mov edi, ebx
	mov esi, r15d
	xor ecx, ecx
	vzeroupper
	call get_spawned_entity_state
	test rax, rax
	je .L15914b
	cmp byte ptr [rax + 62], 0
	mov qword ptr [rbp - 88], rax
	je .L1592a6
	mov qword ptr [rbp - 56], 0
	lea rsi, [rbp - 80]
	push 4
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_DETACH_ENTITY
	mov r8, rcx
	xor r9d, r9d
	call call_native_int
	jmp .L159159
.L15914b:
	mov al, 1
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 56], rax
.L159159:
	lea r13, [rbp - 232]
	mov rdi, r14
	mov rsi, r13
	vzeroupper
	call capture_entity_transform
	lea rdi, [rbp - 80]
	vmovaps xmm0, xmmword ptr [rdi]
	vmovaps xmmword ptr [r13 - 40], xmm0
	call get_model_hash_by_handle
	mov esi, dword ptr [rbp - 44]
	mov rdi, r14
	mov edx, r15d
	mov qword ptr [r13 - 8], rax
	lea rbx, [rbp - 143]
	call get_entity_display_name
	mov rdi, rbx
	mov rsi, rax
	call copy_object_short_name
	cmp byte ptr [rbp - 56], 0
	jne .L1591cd
	mov rcx, qword ptr [rbp - 88]
	mov al, byte ptr [rcx + 61]
	shl al, 3
	cmp byte ptr [rcx + 65], 0
	setne cl
	or al, byte ptr [rbp - 206]
	shl cl, 4
	or al, cl
	mov byte ptr [rbp - 206], al
.L1591cd:
	mov ebx, dword ptr [rbp - 44]
	cmp ebx, 1
	jne .L159238
	mov eax, r15d
	mov rdx, qword ptr [rip + picked_up_entity_records]
	lea rcx, [rbp - 204]
	lea rsi, [rbp - 80]
	mov rdi, r14
	imul rax, rax, 72
	test r15d, r15d
	mov byte ptr [rcx + 56], 6
	setns byte ptr [rcx + 58]
	lea rax, [rdx + rax + 16]
	mov edx, r15d
	cmovns r13, rax
	vmovups xmm0, xmmword ptr [r13]
	vmovups xmm1, xmmword ptr [r13 + 12]
	vmovups xmmword ptr [rcx], xmm0
	vmovups xmmword ptr [rcx + 12], xmm1
	call remove_and_record_entity
	test eax, eax
	je .L1590a8
	lea rdi, [rbp - 272]
	call push_undo_entry
	jmp .L159256
.L159238:
	test r15d, r15d
	js .L159247
	mov edi, ebx
	mov esi, r15d
	call clear_tracked_slot
.L159247:
	cmp ebx, 2
	jne .L159256
	mov rdi, r14
	call get_ped_vehicle_entity
	jmp .L159263
.L159256:
	test r12b, r12b
	je .L159263
	mov rdi, r14
	call remove_entity_from_world
.L159263:
	cmp ebx, 1
	lea rax, [rip + aHidden]
	lea rsi, [rip + aForGood]
	lea rdi, [rip + aSpmRemoveSS]
	lea rdx, [rbp - 143]
	cmove rsi, rax
	xor eax, eax
	call write_log_line
	push 1
	pop r12
.L159291:
	mov eax, r12d
	add rsp, 264
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1592a6:
	mov qword ptr [rbp - 56], 0
	jmp .L159159
	.size remove_world_entity, . - remove_world_entity
.endif

// Returns a code saying why an entity may not be removed.
.ifndef FROM_C_get_removal_block_reason
	.section .text.get_removal_block_reason,"ax",@progbits
	.globl get_removal_block_reason
	.type get_removal_block_reason,@function
get_removal_block_reason:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r15d, dword ptr [rdi + 156]
	mov rbx, rdi
	mov eax, GAME_CODE_417710
	mov r12, rsi
	mov edi, r15d
	call rax
	mov edi, GAME_B4F6398
	mov qword ptr [rbp - 72], rax
	call read_game_global_pointer
	mov r14, rax
	mov rax, qword ptr [rbx + 32]
	mov rdi, rbx
	mov r13, qword ptr [rax + 96]
	call is_entity_owned_by_online
	test eax, eax
	je .L159306
	push 64
	pop r14
	jmp .L159383
.L159306:
	mov qword ptr [rbp - 48], r14
	mov r14d, 5760
	add r14, qword ptr [rip + picked_up_entity_records]
	mov qword ptr [rbp - 56], r15
	mov r15, qword ptr [rbp - 72]
	xor edi, edi
	mov qword ptr [rbp - 64], r13
.L159325:
	lea r13, [rdi + 72]
	cmp r13, 4680
	je .L15934c
	add rdi, r14
	mov rsi, r12
	call is_same_handle
	mov rdi, r13
	test eax, eax
	je .L159325
	mov r14d, 128
	jmp .L159383
.L15934c:
	mov rdi, rbx
	call is_entity_type_state_three
	push 32
	pop r14
	mov r13, qword ptr [rbp - 64]
	test eax, eax
	je .L159377
	mov rax, qword ptr [r12 + 8]
	or rax, qword ptr [r12]
	je .L159383
	mov rdi, r12
	call is_handle_in_remembered_list
	test eax, eax
	je .L159383
.L159377:
	mov rdi, rbx
	call has_entity_component_bit
	test eax, eax
	je .L159395
.L159383:
	mov eax, r14d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L159395:
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov r14d, 128
	cmp rbx, rax
	je .L159383
	mov rdi, r12
	call is_held_entity
	test eax, eax
	jne .L159383
	mov rdi, r12
	call is_in_spawned_list
	test eax, eax
	jne .L159383
	test r15, r15
	je .L1593d1
	cmp byte ptr [r15 + 332], 0
	jne .L159383
.L1593d1:
	movzx eax, byte ptr [rbx + 48]
	cmp eax, 2
	je .L159457
	cmp eax, 3
	jne .L159476
	mov rdi, rbx
	call is_ped_safe_to_use
	test eax, eax
	je .L1594a8
	movabs rax, -292211827658082467
	cmp r13, rax
	je .L159383
	movabs rax, 7715711471892928598
	cmp r13, rax
	je .L159383
	mov rdi, rbx
	call get_story_character_kind
	test eax, eax
	jne .L159383
	mov rdi, rbx
	call is_entity_in_attach_list
	test eax, eax
	jne .L159383
	cmp qword ptr [rbp - 48], 0
	je .L1594b3
	mov rcx, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 48]
	xor r14d, r14d
	and ecx, 131071
	cmp byte ptr [rax + rcx], 5
	setae r14b
	jmp .L15949f
.L159457:
	mov rdi, rbx
	call is_entity_vehicle
	test eax, eax
	je .L1594a8
	mov rdi, rbx
	call are_vehicle_seats_clear
	xor r14d, r14d
	test eax, eax
	sete r14b
	jmp .L15949f
.L159476:
	mov eax, GAME_CODE_7DBE80
	mov rdi, qword ptr [rbp - 56]
	call rax
	test rax, rax
	jne .L159383
	lea rsi, [rbp - 76]
	mov rdi, rbx
	call get_ped_task_info_value
	xor r14d, r14d
	test eax, eax
	setne r14b
.L15949f:
	shl r14d, 7
	jmp .L159383
.L1594a8:
	mov r14d, 256
	jmp .L159383
.L1594b3:
	xor r14d, r14d
	jmp .L159383
	.size get_removal_block_reason, . - get_removal_block_reason
.endif

// Shows the message for a removal code.
.ifndef FROM_C_show_removal_block_reason
	.section .text.show_removal_block_reason,"ax",@progbits
	.globl show_removal_block_reason
	.type show_removal_block_reason,@function
show_removal_block_reason:
	cmp edi, 256
	je .L1594df
	cmp edi, 64
	je .L1594d6
	cmp edi, 32
	jne .L1594e8
	lea rdi, [rip + aAMissionNeedsI]
	jmp .L1594ef
.L1594d6:
	lea rdi, [rip + aItBelongsToVi2]
	jmp .L1594ef
.L1594df:
	lea rdi, [rip + aTooFarAwayFlyN]
	jmp .L1594ef
.L1594e8:
	lea rdi, [rip + aItIsInUse]
.L1594ef:
	push rbp
	mov rbp, rsp
	call translate_text
	mov rdi, rax
	pop rbp
	jmp show_refusal_message
	.size show_removal_block_reason, . - show_removal_block_reason
.endif

// Asks the game for control of an entity and checks the handle.
.ifndef FROM_C_claim_entity_for_script
	.section .text.claim_entity_for_script,"ax",@progbits
	.globl claim_entity_for_script
	.type claim_entity_for_script,@function
claim_entity_for_script:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	mov edi, GAME_EB58108
	mov r14, rsi
	call read_game_global_pointer
	mov edi, GAME_EA3A6C0
	mov r12, rax
	call read_game_global_pointer
	mov r15, rax
	mov eax, GAME_CODE_C962F0
	mov rdi, rbx
	mov rsi, r14
	xor edx, edx
	call rax
	mov rax, qword ptr [r14 + 8]
	or rax, qword ptr [r14]
	sete al
	test r12, r12
	setne cl
	test r15, r15
	setne dl
	and dl, cl
	and dl, al
	cmp dl, 1
	jne .L159586
	mov eax, dword ptr [r12 + 16]
	add eax, 64
	cmp eax, dword ptr [r12 + 12]
	jae .L159586
	mov eax, dword ptr [r15 + 16]
	add eax, 64
	cmp eax, dword ptr [r15 + 12]
	jae .L159586
	push 2
	pop rdx
	mov eax, GAME_CODE_C962F0
	mov rdi, rbx
	mov rsi, r14
	call rax
.L159586:
	mov rdi, r14
	call get_entity_from_handle
	xor ecx, ecx
	cmp rax, rbx
	sete cl
	mov eax, ecx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size claim_entity_for_script, . - claim_entity_for_script
.endif

// Records a removal and then removes the entity.
.ifndef FROM_C_remove_and_record_entity
	.section .text.remove_and_record_entity,"ax",@progbits
	.globl remove_and_record_entity
	.type remove_and_record_entity,@function
remove_and_record_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, rcx
	mov ebx, edx
	mov r15, rsi
	mov r12, rdi
	xor r14d, r14d
	test edx, edx
	js .L1595d6
	push 1
	pop rdi
	mov esi, ebx
	mov rdx, r15
	xor ecx, ecx
	call get_spawned_entity_state
	mov qword ptr [rbp - 48], rax
	jmp .L1595de
.L1595d6:
	mov qword ptr [rbp - 48], 0
.L1595de:
	mov rdi, r12
	mov rsi, r15
	mov rdx, r13
	call record_removed_entity
	test eax, eax
	je .L159617
	test ebx, ebx
	js .L159613
	mov rdx, qword ptr [rbp - 48]
	mov rdi, r12
	mov rsi, r15
	call reset_entity_modifications
	push 1
	pop r14
	mov edi, r14d
	mov esi, ebx
	call clear_tracked_slot
	jmp .L159617
.L159613:
	push 1
	pop r14
.L159617:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_and_record_entity, . - remove_and_record_entity
.endif

// Takes space from a 192 KB temporary buffer.
.ifndef FROM_C_alloc_bound_scratch
	.section .text.alloc_bound_scratch,"ax",@progbits
	.globl alloc_bound_scratch
	.type alloc_bound_scratch,@function
alloc_bound_scratch:
	mov eax, dword ptr [rip + int_2ed850]
	lea rcx, [rip + long_2ed840]
	mov rax, qword ptr [rcx + 8*rax]
	test rax, rax
	je .L1596d9
	mov ecx, dword ptr [rip + bound_scratch_used_bytes]
	add edi, 15
	and edi, 33554416
	add ecx, edi
	cmp ecx, 196608
	jbe .L1596dc
.L1596d9:
	xor eax, eax
	ret
.L1596dc:
	mov dword ptr [rip + bound_scratch_used_bytes], ecx
	mov ecx, ecx
	add rax, rcx
	mov ecx, edi
	sub rax, rcx
	ret
	.size alloc_bound_scratch, . - alloc_bound_scratch
.endif

// Unsure: copies a collision shape and scales its size.
.ifndef FROM_C_clone_scaled_bound
	.section .text.clone_scaled_bound,"ax",@progbits
	.globl clone_scaled_bound
	.type clone_scaled_bound,@function
clone_scaled_bound:
.L1596ed:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov al, byte ptr [rdi + 16]
	cmp esi, 5
	setae cl
	cmp al, 15
	setae dl
	or dl, cl
	jne .L159b5e
	movzx r12d, al
	mov eax, 5248
	bt rax, r12
	setb al
	cmp r12b, 11
	sete cl
	or cl, al
	jne .L159b5e
	lea rax, [rip + spooner_data_279890]
	mov r14, rdi
	mov r15d, esi
	vmovaps xmmword ptr [rbp - 64], xmm0
	movzx ebx, word ptr [rax + 2*r12]
	mov edi, ebx
	call alloc_bound_scratch
	test rax, rax
	je .L159b5e
	mov rdi, rax
	mov rsi, r14
	mov rdx, rbx
	mov r13, rax
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xcb,0x68,0xea,0xff
.else
	.byte 0x67,0xe8,0x42,0x65,0xea,0xff
.endif
	vmovaps xmm0, xmmword ptr [rbp - 64]
	lea rdi, [r13 + 32]
	call scale_vector_in_place
	vmovaps xmm0, xmmword ptr [rbp - 64]
	lea rdi, [r13 + 48]
	call scale_vector_in_place
	vmovaps xmm0, xmmword ptr [rbp - 64]
	lea rdi, [r13 + 64]
	call scale_vector_in_place
	vmovaps xmm0, xmmword ptr [rbp - 64]
	lea rdi, [r13 + 80]
	call scale_vector_in_place
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmulss xmm1, xmm0, dword ptr [r13 + 20]
	vmulss xmm2, xmm0, xmm0
	vmovss dword ptr [r13 + 20], xmm1
	vmulss xmm1, xmm0, dword ptr [r13 + 44]
	vmovss dword ptr [r13 + 44], xmm1
	vmulss xmm1, xmm0, xmm2
	vinsertps xmm1, xmm2, xmm1, 16
	vshufps xmm1, xmm1, xmm1, 64
	vmulps xmm1, xmm1, xmmword ptr [r13 + 96]
	vmovups xmmword ptr [r13 + 96], xmm1
	mov dword ptr [r13 + 60], 1073741824
	cmp r12, 2
	je .L15981b
	cmp r12d, 14
	je .L15981b
	cmp r12d, 13
	jne .L159844
	push 112
	pop rbx
.L1597fd:
	cmp rbx, 240
	je .L15983c
	lea rdi, [r13 + rbx]
	call scale_vector_in_place
	vmovaps xmm0, xmmword ptr [rbp - 64]
	add rbx, 16
	jmp .L1597fd
.L15981b:
	vmovsd xmm2, qword ptr [r13 + 112]
	vbroadcastss xmm1, xmm0
	vmulps xmm1, xmm1, xmm2
	vmovlps qword ptr [r13 + 112], xmm1
	vmulss xmm0, xmm0, dword ptr [r13 + 120]
	vmovss dword ptr [r13 + 120], xmm0
.L15983c:
	mov rbx, r13
	jmp .L159b60
.L159844:
	mov eax, r12d
	and al, 14
	cmp al, 4
	jne .L1598d6
	lea rdi, [r13 + 144]
	call scale_vector_in_place
	vmovaps xmm0, xmmword ptr [rbp - 64]
	mov rdi, r13
	add rdi, 160
	call scale_vector_in_place
	mov r8d, dword ptr [r14 + 212]
	cmp r8, 1000000
	ja .L159b5e
	vmovaps xmm0, xmmword ptr [rbp - 64]
	mov rbx, qword ptr [r14 + 136]
	mov dl, 1
	xor ecx, ecx
	lea rax, [rbx + 3]
.L159899:
	test dl, 1
	je .L159a5c
	test rbx, rbx
	je .L159a5c
	cmp rcx, r8
	jae .L159a5c
	mov dl, byte ptr [rax]
	and dl, 7
	lea esi, [rdx - 3]
	cmp sil, -2
	setb sil
	cmp dl, 4
	setne dl
	inc rcx
	add rax, 16
	and dl, sil
	jmp .L159899
.L1598d6:
	cmp r12d, 6
	jne .L15983c
	movzx eax, word ptr [r14 + 154]
	movzx r12d, word ptr [r14 + 152]
	mov rcx, qword ptr [r14 + 112]
	mov rdi, qword ptr [r14 + 120]
	cmp ax, r12w
	mov qword ptr [rbp - 144], rax
	mov qword ptr [rbp - 136], rcx
	setbe al
	test rcx, rcx
	setne cl
	test rdi, rdi
	setne dl
	and dl, cl
	and dl, al
	cmp dl, 1
	jne .L159b5e
	mov rax, qword ptr [r14 + 128]
	mov qword ptr [rbp - 104], rdi
	cmp rdi, rax
	lea edi, [8*r12]
	mov qword ptr [rbp - 96], rax
	mov qword ptr [rbp - 72], rdi
	setne bl
	call alloc_bound_scratch
	mov qword ptr [rbp - 88], r12
	shl r12d, 6
	mov qword ptr [rbp - 80], rax
	shlx edi, r12d, ebx
	call alloc_bound_scratch
	xor ebx, ebx
	cmp qword ptr [rbp - 80], 0
	je .L159b60
	test rax, rax
	je .L159b60
	mov rdi, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 72]
	xor esi, esi
	mov rbx, rax
	mov qword ptr [rbp - 120], rax
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x71,0x66,0xea,0xff
.else
	.byte 0x67,0xe8,0xe8,0x62,0xea,0xff
.endif
	mov rdi, rbx
	mov rbx, qword ptr [rbp - 104]
	mov rdx, r12
	mov rsi, rbx
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x95,0x66,0xea,0xff
.else
	.byte 0x67,0xe8,0x0c,0x63,0xea,0xff
.endif
	mov rsi, qword ptr [rbp - 96]
	cmp rbx, rsi
	mov rbx, qword ptr [rbp - 120]
	je .L1599bc
	lea rdi, [rbx + r12]
	mov rdx, r12
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x7b,0x66,0xea,0xff
.else
	.byte 0x67,0xe8,0xf2,0x62,0xea,0xff
.endif
.L1599bc:
	mov rax, qword ptr [rbp - 88]
	mov qword ptr [rbp - 128], r12
	lea r12, [rbx + 48]
	inc r15d
	xor ebx, ebx
	xor edx, edx
	shl eax, 6
	mov qword ptr [rbp - 88], rax
.L1599d6:
	vmovaps xmm0, xmmword ptr [rbp - 64]
	cmp qword ptr [rbp - 144], rdx
	je .L159afe
	mov rax, qword ptr [rbp - 136]
	mov rdi, qword ptr [rax + 8*rdx]
	test rdi, rdi
	je .L159a24
	mov esi, r15d
	mov qword ptr [rbp - 112], r12
	mov r12, rdx
	call .L1596ed
	mov rcx, qword ptr [rbp - 80]
	vmovaps xmm0, xmmword ptr [rbp - 64]
	mov rdx, r12
	mov qword ptr [rcx + 8*r12], rax
	mov r12, qword ptr [rbp - 112]
	test rax, rax
	je .L159b60
.L159a24:
	mov rdi, r12
	mov qword ptr [rbp - 72], rdx
	call scale_vector_in_place
	mov rax, qword ptr [rbp - 96]
	cmp qword ptr [rbp - 104], rax
	je .L159a4c
	vmovaps xmm0, xmmword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 88]
	lea rdi, [r12 + rax]
	call scale_vector_in_place
.L159a4c:
	mov rdx, qword ptr [rbp - 72]
	add r12, 64
	inc rdx
	jmp .L1599d6
.L159a5c:
	test dl, 1
	je .L159a8c
.L159a61:
	cmp r12d, 5
	jne .L15983c
	mov rdi, qword ptr [r14 + 304]
	test rdi, rdi
	je .L15983c
	call clone_scaled_bound_tree
	mov qword ptr [r13 + 304], rax
	jmp .L159b55
.L159a8c:
	mov edi, r8d
	mov qword ptr [rbp - 72], r8
	shl edi, 4
	mov dword ptr [rbp - 112], edi
	call alloc_bound_scratch
	test rax, rax
	je .L159b5e
	mov edx, dword ptr [rbp - 112]
	mov rdi, rax
	mov rsi, rbx
	mov r15, rax
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x7e,0x65,0xea,0xff
.else
	.byte 0x67,0xe8,0xf5,0x61,0xea,0xff
.endif
	mov rsi, qword ptr [rbp - 72]
	xor eax, eax
	mov qword ptr [r13 + 136], r15
	shl rsi, 4
	push 22
	pop rcx
	vmovaps xmm0, xmmword ptr [rbp - 64]
.L159ad2:
	cmp rsi, rax
	je .L159a61
	movzx edx, byte ptr [r15 + rax + 3]
	and edx, 7
	cmp edx, 4
	ja .L159af8
	bt ecx, edx
	jae .L159af8
	vmulss xmm1, xmm0, dword ptr [r15 + rax + 4]
	vmovss dword ptr [r15 + rax + 4], xmm1
.L159af8:
	add rax, 16
	jmp .L159ad2
.L159afe:
	mov rcx, qword ptr [rbp - 96]
	xor eax, eax
	cmp qword ptr [rbp - 104], rcx
	mov rcx, qword ptr [rbp - 80]
	mov qword ptr [r13 + 112], rcx
	mov rcx, qword ptr [rbp - 120]
	cmovne rax, qword ptr [rbp - 128]
	mov qword ptr [r13 + 120], rcx
	add rcx, rax
	mov qword ptr [r13 + 128], rcx
	mov al, byte ptr [r13 + 156]
	and al, -12
	or al, 8
	mov byte ptr [r13 + 156], al
	mov rdi, qword ptr [r14 + 160]
	test rdi, rdi
	je .L15983c
	call clone_scaled_bound_tree
	mov qword ptr [r13 + 160], rax
.L159b55:
	test rax, rax
	jne .L15983c
.L159b5e:
	xor ebx, ebx
.L159b60:
	mov rax, rbx
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size clone_scaled_bound, . - clone_scaled_bound
.endif

// Unsure: copies a shape's child data block and scales its vectors.
.ifndef FROM_C_clone_scaled_bound_tree
	.section .text.clone_scaled_bound_tree,"ax",@progbits
	.globl clone_scaled_bound_tree
	.type clone_scaled_bound_tree,@function
clone_scaled_bound_tree:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, rdi
	vmovss dword ptr [rbp - 44], xmm0
	push 112
	pop rdi
	call alloc_bound_scratch
	mov r14d, dword ptr [r12 + 92]
	mov r15, qword ptr [r12 + 80]
	mov rbx, rax
	lea eax, [r14 - 1]
	cmp eax, 65535
	setb al
	test r15, r15
	setne cl
	and cl, al
	cmp cl, 1
	jne .L159be2
	mov edi, r14d
	shl edi, 4
	call alloc_bound_scratch
	mov r13, rax
	jmp .L159be5
.L159be2:
	xor r13d, r13d
.L159be5:
	test rbx, rbx
	je .L159c02
	test r15, r15
	setne al
	test r14d, r14d
	setg cl
	and cl, al
	test r13, r13
	sete al
	test cl, al
	je .L159c09
.L159c02:
	xor ebx, ebx
	jmp .L159ca9
.L159c09:
	vmovups ymm0, ymmword ptr [r12]
	vmovups ymm1, ymmword ptr [r12 + 32]
	vmovups ymm2, ymmword ptr [r12 + 64]
	vmovups ymm3, ymmword ptr [r12 + 80]
	vmovups ymmword ptr [rbx + 80], ymm3
	vmovups ymmword ptr [rbx + 64], ymm2
	vmovups ymmword ptr [rbx + 32], ymm1
	vmovups ymmword ptr [rbx], ymm0
	test r13, r13
	je .L159c56
	shl r14d, 4
	mov rdi, r13
	mov rsi, r15
	mov rdx, r14
	vzeroupper
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xe5,0x63,0xea,0xff
.else
	.byte 0x67,0xe8,0x5c,0x60,0xea,0xff
.endif
	mov qword ptr [rbx + 80], r13
.L159c56:
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, rbx
	vzeroupper
	call scale_vector_in_place
	vmovss xmm0, dword ptr [rbp - 44]
	lea rdi, [rbx + 16]
	call scale_vector_in_place
	vmovss xmm0, dword ptr [rbp - 44]
	lea rdi, [rbx + 32]
	call scale_vector_in_place
	vmovss xmm0, dword ptr [rip + int_23fd10]
	lea rdi, [rbx + 48]
	vdivss xmm0, xmm0, dword ptr [rbp - 44]
	call scale_vector_in_place
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, rbx
	add rdi, 64
	call scale_vector_in_place
.L159ca9:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size clone_scaled_bound_tree, . - clone_scaled_bound_tree
.endif

// Ends the move mode, logging the final position and recording undo.
.ifndef FROM_C_finish_placing_entity
	.section .text.finish_placing_entity,"ax",@progbits
	.globl finish_placing_entity
	.type finish_placing_entity,@function
finish_placing_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov edi, dword ptr [rip + edited_entity_list]
	mov esi, dword ptr [rip + edited_entity_index]
	lea rbx, [rip + edited_entity_handle]
	xor ecx, ecx
	mov rdx, rbx
	call get_spawned_entity_state
	cmp dword ptr [rip + spooner_data_2e38d8], 0
	mov r14, rax
	je .L15a288
	vmovss xmm0, dword ptr [rip + placement_position_z]
	vaddss xmm0, xmm0, dword ptr [rip + held_object_height_offset]
	vmovss dword ptr [rbp - 36], xmm0
	vmovss xmm0, dword ptr [rip + placement_zoom_value]
	vaddss xmm0, xmm0, dword ptr [rip + int_240138]
	vcvttss2si edi, xmm0
	call set_held_object_size
	vmovss xmm0, dword ptr [rbp - 36]
	vsubss xmm0, xmm0, dword ptr [rip + held_object_height_offset]
	vmovss dword ptr [rip + placement_position_z], xmm0
.L15a288:
	movzx eax, byte ptr [rip + placement_option_bits]
	test r14, r14
	je .L15a2a2
	movzx esi, byte ptr [r14 + 59]
	and eax, -3
	add esi, esi
	or esi, eax
	jmp .L15a2a4
.L15a2a2:
	mov esi, eax
.L15a2a4:
	lea r14, [rbp - 64]
	mov rdi, r14
	call compose_placement_state
	cmp dword ptr [rip + is_edit_of_spawned_copy], 0
	movzx eax, word ptr [r14 + 24]
	vmovss xmm0, dword ptr [rip + int_2403c8]
	vmovss xmm1, dword ptr [rip + int_240138]
	sete cl
	movsx r15d, ax
	cmp r15w, word ptr [rip + edited_entity_original_flags]
	sete al
	and al, cl
	xor ecx, ecx
	movzx r12d, al
	xor eax, eax
.L15a2e8:
	cmp rcx, 3
	je .L15a343
	vmovss xmm2, dword ptr [rbp + 4*rcx - 64]
	vmovss xmm3, dword ptr [rbx + 4*rcx + 192]
	xor edx, edx
	vsubss xmm4, xmm2, xmm3
	vucomiss xmm0, xmm4
	jbe .L15a33b
	vsubss xmm2, xmm3, xmm2
	vucomiss xmm0, xmm2
	jbe .L15a33b
	vmovss xmm2, dword ptr [rbp + 4*rcx - 52]
	vmovss xmm3, dword ptr [rbx + 4*rcx + 204]
	vsubss xmm4, xmm2, xmm3
	vucomiss xmm1, xmm4
	jbe .L15a33b
	vsubss xmm2, xmm3, xmm2
	vucomiss xmm1, xmm2
	cmovbe r12d, eax
	mov edx, r12d
.L15a33b:
	inc rcx
	mov r12d, edx
	jmp .L15a2e8
.L15a343:
	mov edi, dword ptr [rip + edited_entity_list]
	mov esi, dword ptr [rip + edited_entity_index]
	test r12d, r12d
	lea rdx, [rip + edited_entity_original_state]
	cmove rdx, r14
	call apply_entity_state
	test r12d, r12d
	jne .L15a40e
	vmovups xmm0, xmmword ptr [rbp - 64]
	vmovups xmm1, xmmword ptr [rbp - 52]
	cmp dword ptr [rip + is_edit_of_spawned_copy], 1
	mov eax, 0
	lea rdi, [rip + current_undo_entry]
	adc al, 1
	mov byte ptr [rip + spooner_byte_2e39b4], al
	vmovups xmmword ptr [rip + spooner_block_2e397c], xmm0
	vmovups xmmword ptr [rip + spooner_data_2e3988], xmm1
	call push_undo_entry
	push 3
	pop rdi
	call play_ui_sound
	vmovss xmm0, dword ptr [rip + raycast_hit_position_z]
	vcvttss2si esi, dword ptr [rbp - 64]
	vcvttss2si edx, dword ptr [rbp - 60]
	vcvttss2si ecx, dword ptr [rbp - 56]
	vcvttss2si r8d, dword ptr [rbp - 52]
	vcvttss2si r9d, dword ptr [rbp - 48]
	vcvttss2si r10d, dword ptr [rbp - 44]
	test byte ptr [rbp - 38], 1
	lea rax, [rip + data_265828]
	lea rbx, [rip + aFrozen]
	lea rdi, [rip + aSpmPutAtDDDRot]
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	cmove rbx, rax
	xor eax, eax
	vcvttss2si r11d, xmm0
	push rbx
	push r11
	push r15
	push r10
	call write_log_line
	add rsp, 32
.L15a40e:
	lea rdi, [rip + edited_entity_handle]
	mov ecx, 328
	xor eax, eax
	rep stosb byte ptr es:[rdi], al
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size finish_placing_entity, . - finish_placing_entity
.endif

// Applies a saved position, rotation, size and flags to an entity.
.ifndef FROM_C_apply_entity_state
	.section .text.apply_entity_state,"ax",@progbits
	.globl apply_entity_state
	.type apply_entity_state,@function
apply_entity_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r12, rdx
	mov ebx, esi
	mov r14d, edi
	call get_tracked_entity_slot
	mov r15, rax
	push 1
	pop rcx
	mov edi, r14d
	mov esi, ebx
	mov rdx, rax
	call get_spawned_entity_state
	mov r13, rax
	test rax, rax
	je .L15a471
	cmp byte ptr [r13 + 62], 0
	mov al, 1
	mov qword ptr [rbp - 56], rax
	jne .L15a4bf
.L15a471:
	mov qword ptr [rbp - 56], 0
	push 8
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rsi, r15
	mov rcx, r12
	xor r9d, r9d
	call call_native_with_position
	lea rsi, [r12 + 12]
	mov rdi, r15
	call set_entity_rotation_radians
	movzx ecx, byte ptr [r12 + 26]
	and ecx, 1
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r15
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L15a4bf:
	movzx eax, byte ptr [r12 + 26]
	mov ecx, 257
	bextr ecx, eax, ecx
	push 5
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, r15
	xor r9d, r9d
	call call_native_int
	mov al, byte ptr [r12 + 26]
	test r13, r13
	je .L15a5f0
	mov cl, byte ptr [r13 + 60]
	movzx edx, al
	bt edx, 2
	sbb cl, 0
	je .L15a52c
	mov rdi, r15
	call get_entity_from_handle
	movzx ecx, byte ptr [r12 + 26]
	mov edx, 258
	mov rdi, rax
	mov rsi, r15
	bextr edx, ecx, edx
	call set_entity_invincible
	mov al, byte ptr [r12 + 26]
.L15a52c:
	mov ecx, eax
	and cl, 16
	shr cl, 4
	cmp byte ptr [r13 + 65], 0
	sete dl
	xor dl, cl
	jne .L15a57d
	lea ecx, [8*rax]
	sar cl, 7
	and cl, -111
	mov byte ptr [r13 + 65], cl
	test al, 16
	jne .L15a564
	push 2
	pop rdx
	mov edi, NATIVE_RESET_ENTITY_ALPHA
	mov rsi, r15
	xor ecx, ecx
	jmp .L15a572
.L15a564:
	push 4
	pop rdx
	push 110
	pop rcx
	mov edi, NATIVE_SET_ENTITY_ALPHA
	mov rsi, r15
.L15a572:
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L15a57d:
	mov edi, r14d
	mov dword ptr [rbp - 44], ebx
	call is_object_kind
	mov ebx, eax
	test eax, eax
	je .L15a657
	movzx ecx, word ptr [r12 + 24]
	mov eax, dword ptr [r13 + 56]
	xor eax, 100
	mov edx, ecx
	xor edx, 100
	or dx, ax
	je .L15a5b7
.L15a5a9:
	mov esi, dword ptr [rbp - 44]
	movsx edx, cx
	mov edi, r14d
	call store_entity_extra_value
.L15a5b7:
	mov al, byte ptr [r12 + 26]
	mov esi, eax
	mov edx, eax
	mov ecx, eax
	shr sil
	shr dl, 2
	and cl, 1
	and sil, 1
	and dl, 1
	mov byte ptr [r13 + 58], cl
	mov byte ptr [r13 + 59], sil
	mov byte ptr [r13 + 60], dl
	test ebx, ebx
	jne .L15a5ed
	movzx ecx, word ptr [r12 + 24]
	mov word ptr [r13 + 56], cx
.L15a5ed:
	mov ebx, dword ptr [rbp - 44]
.L15a5f0:
	mov rcx, qword ptr [rbp - 56]
	or cl, al
	test cl, 1
	jne .L15a61a
	mov edi, r14d
	call is_object_kind
	test eax, eax
	je .L15a61a
	mov rdi, r15
	call get_entity_from_handle
	mov rdi, r15
	mov rsi, rax
	call release_held_object
.L15a61a:
	lea rdi, [rip + selected_spooner_entity]
	mov rsi, r15
	call is_same_handle
	test eax, eax
	je .L15a648
	cmp dword ptr [rip + selected_spooner_list], r14d
	jne .L15a648
	cmp dword ptr [rip + selected_spooner_index], ebx
	jne .L15a648
	mov dword ptr [rip + is_spooner_selection_dirty], 1
.L15a648:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L15a657:
	cmp r14d, 4
	jne .L15a66f
	mov rdi, r15
	call get_entity_from_handle
	mov rdi, rax
	call get_vehicle_scale_percent
	jmp .L15a674
.L15a66f:
	movsx eax, word ptr [r13 + 56]
.L15a674:
	movsx ecx, word ptr [r12 + 24]
	cmp eax, ecx
	jne .L15a5a9
	jmp .L15a5b7
	.size apply_entity_state, . - apply_entity_state
.endif

// Checks the shown menu page's selected entity is unchanged.
.ifndef FROM_C_is_selection_still_current
	.section .text.is_selection_still_current,"ax",@progbits
	.globl is_selection_still_current
	.type is_selection_still_current,@function
is_selection_still_current:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 77
	je .L15a69d
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 95
	jne .L15a6a9
.L15a69d:
	mov edi, dword ptr [rip + selected_spooner_list]
	test edi, edi
	jne .L15a6c4
	jmp .L15a6cd
.L15a6a9:
	mov eax, dword ptr [rip + menu_page_number]
	mov edi, dword ptr [rip + selected_spooner_list]
	cmp eax, 98
	sete al
	test edi, edi
	setne cl
	test al, cl
	je .L15a6cd
.L15a6c4:
	cmp dword ptr [rip + is_spooner_selection_dirty], 0
	je .L15a6d0
.L15a6cd:
	xor eax, eax
	ret
.L15a6d0:
	push rbp
	mov rbp, rsp
	mov esi, dword ptr [rip + selected_spooner_index]
	call get_tracked_entity_slot
	lea rdi, [rip + selected_spooner_entity]
	mov rsi, rax
	pop rbp
	jmp is_same_handle
	.size is_selection_still_current, . - is_selection_still_current
.endif

// Returns the live entity of a list index and its kind.
.ifndef FROM_C_get_listed_entity
	.section .text.get_listed_entity,"ax",@progbits
	.globl get_listed_entity
	.type get_listed_entity,@function
get_listed_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, rsi
	lea rsi, [rbp - 44]
	mov r14, rdx
	mov r13d, edi
	call get_spawned_entity_slot
	mov r15, rax
	mov rax, qword ptr [rax + 8]
	or rax, qword ptr [r15]
	je .L15a728
	mov rdi, r15
	call get_entity_from_handle
	mov rbx, rax
	jmp .L15a72a
.L15a728:
	xor ebx, ebx
.L15a72a:
	cmp r13d, 32
	jge .L15a73a
	mov dword ptr [r12], 1
	jmp .L15a768
.L15a73a:
	cmp r13d, 72
	push 4
	pop rax
	sbb eax, 0
	cmp r13d, 64
	push 2
	pop rcx
	cmovae ecx, eax
	mov dword ptr [r12], ecx
	jae .L15a75a
	add r13d, -32
	jmp .L15a768
.L15a75a:
	xor eax, eax
	cmp r13d, 72
	setb al
	lea r13d, [r13 + 8*rax - 72]
.L15a768:
	mov dword ptr [r14], r13d
	test rbx, rbx
	je .L15a788
	mov rdi, rbx
	call is_entity_owned_by_online
	test eax, eax
	jne .L15a788
	mov rdi, r15
	call is_held_entity
	test eax, eax
	je .L15a799
.L15a788:
	xor eax, eax
.L15a78a:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L15a799:
	mov ecx, dword ptr [r12]
	mov al, byte ptr [rbx + 48]
	cmp ecx, 4
	je .L15a7d4
	cmp ecx, 2
	jne .L15a7ec
	cmp al, 3
	jne .L15a788
	mov rdi, rbx
	call is_ped_safe_to_use
	test eax, eax
	je .L15a788
	mov ecx, dword ptr [rip + spawned_ped_second_mask]
	or ecx, dword ptr [rip + spawned_ped_first_mask]
	mov edx, dword ptr [r14]
	xor eax, eax
	bt ecx, edx
	cmovae rax, rbx
	jmp .L15a78a
.L15a7d4:
	cmp al, 2
	jne .L15a788
	mov rdi, rbx
	call is_entity_vehicle
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	cmovne rax, rbx
	jmp .L15a78a
.L15a7ec:
	cmp al, 4
	jne .L15a788
	mov rdi, r15
	call is_in_spawned_list
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	cmove rax, rbx
	jmp .L15a78a
	.size get_listed_entity, . - get_listed_entity
.endif

// Says why a ped cannot be moved.
.ifndef FROM_C_get_move_block_reason
	.section .text.get_move_block_reason,"ax",@progbits
	.globl get_move_block_reason
	.type get_move_block_reason,@function
get_move_block_reason:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	cmp edi, 2
	jne .L15a865
	mov rbx, rsi
	lea rsi, [rbp - 48]
	mov rdi, rbx
	call get_ped_vehicle
	test rax, rax
	je .L15a82f
	lea rdi, [rip + aItSitsInAVehic_0]
	jmp .L15a85a
.L15a82f:
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	push 2
	pop rsi
	mov edi, NATIVE_GET_PED_HEALTH_STATE
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	cmp eax, 5
	jl .L15a865
	lea rdi, [rip + aItIsDead]
.L15a85a:
	add rsp, 56
	pop rbx
	pop rbp
	jmp translate_text
.L15a865:
	xor eax, eax
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size get_move_block_reason, . - get_move_block_reason
.endif

// Begins grab or edit mode for an entity and logs it.
.ifndef FROM_C_start_moving_entity
	.section .text.start_moving_entity,"ax",@progbits
	.globl start_moving_entity
	.type start_moving_entity,@function
start_moving_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov dword ptr [rbp - 48], r9d
	mov ebx, r8d
	mov r13, rcx
	mov qword ptr [rbp - 64], rdx
	mov r15d, esi
	mov r12d, edi
	call get_tracked_entity_slot
	mov edi, r12d
	mov rsi, rax
	mov r14, rax
	call get_move_block_reason
	test rax, rax
	je .L15a8ba
	mov rdi, rax
	call show_refusal_message
	xor eax, eax
	jmp .L15ac4d
.L15a8ba:
	mov r8d, r15d
	lea r15, [rip + edited_entity_handle]
	mov ecx, 328
	xor eax, eax
	mov rdi, r15
	rep stosb byte ptr es:[rdi], al
	mov qword ptr [rbp - 80], r14
	mov dword ptr [rbp - 44], ebx
	lea rdi, [rip + current_undo_entry]
	vmovups xmm0, xmmword ptr [r14]
	mov eax, dword ptr [rbp - 48]
	vmovaps xmmword ptr [rip + edited_entity_handle], xmm0
	mov dword ptr [rip + edited_entity_list], r12d
	mov dword ptr [rip + edited_entity_index], r8d
	mov dword ptr [rip + is_edited_entity_new], ebx
	mov dword ptr [rip + is_edit_of_spawned_copy], eax
	push 2
	pop rsi
	mov edx, r12d
	mov ecx, r8d
	mov dword ptr [rbp - 48], r8d
	call build_undo_entry
	mov eax, dword ptr [rip + spooner_int_2e3974]
	mov rbx, qword ptr [rbp - 64]
	mov edi, r12d
	mov dword ptr [rip + placement_rotation_yaw], eax
	mov rsi, rbx
	mov rcx, qword ptr [rip + spooner_long_2e396c]
	mov qword ptr [rip + placement_rotation_pair], rcx
	mov qword ptr [rip + placement_scale_values], rcx
	mov dword ptr [rip + placement_third_value], eax
	mov rax, qword ptr [rip + edited_entity_original_state]
	mov qword ptr [rip + placement_start_position_xy], rax
	mov ecx, dword ptr [rip + edited_entity_original_height]
	mov dword ptr [rip + spooner_int_2e3918], ecx
	mov qword ptr [rip + placement_position_xy], rax
	mov dword ptr [rip + placement_position_z], ecx
	movsx eax, word ptr [rip + edited_entity_original_flags]
	vcvtsi2ss xmm0, xmm15, eax
	mov dword ptr [rip + placement_alpha_and_step], eax
	vmovss dword ptr [rip + placement_zoom_value], xmm0
	call can_entity_be_edited
	mov dword ptr [rip + spooner_data_2e38d8], eax
	mov eax, dword ptr [rip + placement_alpha_and_step]
	test eax, eax
	je .L15a9ae
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm3, xmm0, dword ptr [rip + int_240a00]
	jmp .L15a9b6
.L15a9ae:
	vmovss xmm3, dword ptr [rip + int_23fd10]
.L15a9b6:
	cmp r12d, 2
	jne .L15aa25
	vmovss xmm0, dword ptr [rip + edited_entity_original_state]
	vmovss xmm1, dword ptr [rip + spooner_data_2e3964]
	vmovss xmm2, dword ptr [rip + edited_entity_original_height]
	lea rdi, [rbp - 96]
	vmovaps xmmword ptr [rbp - 64], xmm3
	call get_ground_height_at
	vmovaps xmm3, xmmword ptr [rbp - 64]
	cmp eax, 2
	jne .L15aa2f
	vmovss xmm1, dword ptr [rip + edited_entity_original_height]
	vmovss xmm2, dword ptr [rip + int_240194]
	vmovss xmm0, dword ptr [rbp - 96]
	vfmadd213ss xmm2, xmm3, xmm1
	vucomiss xmm0, xmm2
	jbe .L15aa2f
	vmovss xmm2, dword ptr [rip + int_2401e0]
	vfmadd213ss xmm2, xmm3, xmm1
	vucomiss xmm2, xmm0
	jbe .L15aa2f
	vsubss xmm0, xmm0, xmm1
	jmp .L15aa3c
.L15aa25:
	mov rdi, rbx
	call draw_entity_bounds_box
	jmp .L15aa3c
.L15aa2f:
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm3, xmm0
.L15aa3c:
	vmovss xmm1, dword ptr [rip + int_2407e0]
	mov ebx, dword ptr [rbp - 44]
	xor eax, eax
	vmovss dword ptr [rip + held_object_height_offset], xmm0
.L15aa51:
	cmp rax, 12
	je .L15aa9d
	vmovaps xmm2, xmm0
	cmp rax, 8
	je .L15aa65
	vxorps xmm2, xmm2, xmm2
.L15aa65:
	vaddss xmm2, xmm2, dword ptr [rax + r15 + 192]
	vmovss dword ptr [rax + r15 + 88], xmm2
	vsubss xmm3, xmm2, dword ptr [r13 + rax + 36]
	vmovss dword ptr [rbp + rax - 124], xmm3
	vmovaps xmm3, xmm1
	je .L15aa8d
	vxorps xmm3, xmm3, xmm3
.L15aa8d:
	vaddss xmm2, xmm3, xmm2
	vmovss dword ptr [rbp + rax - 112], xmm2
	add rax, 4
	jmp .L15aa51
.L15aa9d:
	lea rdi, [rbp - 112]
	lea rsi, [rbp - 96]
	vmovsd xmm0, qword ptr [rdi]
	vmovsd qword ptr [rsi], xmm0
	vmovss xmm0, dword ptr [rip + placement_base_height]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd90]
	vmovss dword ptr [rsi + 8], xmm0
	push 19
	pop rdx
	mov r15, qword ptr [rbp - 80]
	xor r8d, r8d
	xor r9d, r9d
	mov rcx, r15
	call raycast_between_points
	mov dword ptr [rip + has_placement_surface_hit], eax
	push 4
	pop rcx
	mov edx, ecx
	test eax, eax
	je .L15aaec
	mov edx, dword ptr [rip + spooner_move_mode]
.L15aaec:
	test ebx, ebx
	lea rbx, [rbp - 124]
	mov rsi, r13
	vmovss xmm1, dword ptr [rbx + 4]
	vmovss xmm0, dword ptr [rbx]
	cmove ecx, edx
	mov rdi, rbx
	mov dword ptr [rip + placement_move_mode], ecx
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbx + 8]
	vfmadd213ss xmm0, xmm0, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 68], xmm0
	vmaxss xmm0, xmm0, dword ptr [rip + int_240138]
	vmovss dword ptr [rbp - 64], xmm0
	vmovss dword ptr [rip + held_object_distance], xmm0
	call dot_product_3d_106b1c
	vdivss xmm0, xmm0, dword ptr [rbp - 64]
	lea rsi, [r13 + 12]
	mov rdi, rbx
	vmovss dword ptr [rip + grab_offset_x], xmm0
	call dot_product_3d_106b1c
	vdivss xmm0, xmm0, dword ptr [rbp - 64]
	add r13, 24
	mov rdi, rbx
	mov rsi, r13
	vmovss dword ptr [rip + grab_offset_y], xmm0
	call dot_product_3d_106b1c
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm0, xmm1
	vdivss xmm0, xmm0, dword ptr [rbp - 64]
	vmovss dword ptr [rip + grab_offset_z], xmm0
	push 3
	pop rdx
	push 1
	pop rbx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r15
	mov rcx, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	push 5
	pop rdx
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, r15
	xor ecx, ecx
	mov r8, rbx
	xor r9d, r9d
	call call_native_int
	mov ebx, dword ptr [rip + placement_alpha_and_step]
	mov r15d, dword ptr [rbp - 48]
	cmp ebx, 100
	je .L15abeb
	mov edi, r12d
	call is_object_kind
	test eax, eax
	je .L15abeb
	mov edi, r12d
	mov esi, r15d
	mov edx, ebx
	call remember_last_edit
.L15abeb:
	vmovss xmm0, dword ptr [rbp - 68]
	cmp dword ptr [rbp - 44], 0
	lea rax, [rip + data_25d10b]
	lea rsi, [rip + aEdit]
	lea rcx, [rip + data_265828]
	lea rdi, [rip + aSpmSDDSDistDCm]
	lea r8, [rip + spooner_data_2e39b9]
	mov edx, r12d
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	cmove rsi, rax
	cmp dword ptr [rip + has_placement_surface_hit], 0
	lea rax, [rip + aInTheAir]
	cmove rcx, rax
	xor eax, eax
	vcvttss2si r9d, xmm0
	mov qword ptr [rsp], rcx
	mov ecx, r15d
	call write_log_line
	push 1
	pop rax
.L15ac4d:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size start_moving_entity, . - start_moving_entity
.endif

// Returns the number of model categories.
.ifndef FROM_C_get_catalog_category_count
	.section .text.get_catalog_category_count,"ax",@progbits
	.globl get_catalog_category_count
	.type get_catalog_category_count,@function
get_catalog_category_count:
	mov ecx, dword ptr [rip + extra_catalog_category_count]
	add ecx, 2
	cmp dword ptr [rip + current_menu_page], 2
	push 2
	pop rax
	cmove eax, ecx
	ret
	.size get_catalog_category_count, . - get_catalog_category_count
.endif

// Returns how many items a category holds.
.ifndef FROM_C_get_category_item_count
	.section .text.get_category_item_count,"ax",@progbits
	.globl get_category_item_count
	.type get_category_item_count,@function
get_category_item_count:
	cmp edi, 1
	je .L15ac81
	test edi, edi
	jne .L15ac88
	jmp pick_offset_after_49
.L15ac81:
	mov eax, dword ptr [rip + recent_model_count]
	ret
.L15ac88:
	mov rax, qword ptr [rip + spooner_catalog_categories]
	movsxd rcx, edi
	shl rcx, 5
	mov eax, dword ptr [rax + rcx - 60]
	ret
	.size get_category_item_count, . - get_category_item_count
.endif

// Clears the move state and sets default distance and size.
.ifndef FROM_C_reset_placement_defaults
	.section .text.reset_placement_defaults,"ax",@progbits
	.globl reset_placement_defaults
	.type reset_placement_defaults,@function
reset_placement_defaults:
	vmovss xmm0, dword ptr [rip + held_object_distance]
	vmovss xmm1, dword ptr [rip + int_23ff68]
	vbroadcastss xmm2, dword ptr [rip + int_23fe10]
	lea rdi, [rip + edited_entity_handle]
	mov ecx, 328
	xor eax, eax
	rep stosb byte ptr es:[rdi], al
	movabs rax, 4294967396
	mov dword ptr [rip + edited_entity_list], 1
	mov dword ptr [rip + grab_offset_z], 1065353216
	vcmpltss xmm1, xmm1, xmm0
	vblendvps xmm0, xmm2, xmm0, xmm1
	vmovss dword ptr [rip + held_object_distance], xmm0
	mov dword ptr [rip + placement_zoom_value], 1120403456
	mov qword ptr [rip + placement_alpha_and_step], rax
	mov eax, dword ptr [rip + spooner_move_mode]
	mov dword ptr [rip + placement_move_mode], eax
	ret
	.size reset_placement_defaults, . - reset_placement_defaults
.endif

// Returns the model and name of item N in a category.
.ifndef FROM_C_get_category_item
	.section .text.get_category_item,"ax",@progbits
	.globl get_category_item
	.type get_category_item,@function
get_category_item:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	mov rbx, rdx
	cmp edi, 1
	je .L15ad57
	test edi, edi
	jne .L15ad7e
	lea r15, [rbp - 80]
	lea rax, [rip + data_25e0d0]
	mov edi, esi
	mov rsi, r15
	mov qword ptr [r15], rax
	call get_catalog_model_name
	mov rsi, qword ptr [r15]
	mov rdi, rbx
	mov r14, rax
	call copy_object_short_name
	jmp .L15ade8
.L15ad57:
	movsxd rcx, esi
	mov rax, qword ptr [rip + spooner_history_block]
	mov rdi, rbx
	imul rcx, rcx, 48
	lea r14, [rax + rcx + 2824]
	mov rsi, r14
	call copy_object_short_name
	mov r14, qword ptr [r14 - 8]
	jmp .L15ade8
.L15ad7e:
	add edi, -2
	cmp dword ptr [rip + selected_catalog_category], edi
	je .L15ad95
	mov dword ptr [rip + selected_catalog_category], edi
	mov dword ptr [rip + int_2c9a38], esi
.L15ad95:
	mov edi, esi
	call get_table_record_by_key
	lea rdi, [rip + aLoading]
	mov r14, rax
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call copy_object_short_name
	test r14, r14
	je .L15ade5
	mov rax, qword ptr [r14 + 40]
	lea rsi, [rbp - 80]
	mov rdi, rbx
	mov qword ptr [rsi + 32], rax
	vmovups ymm0, ymmword ptr [r14 + 8]
	vmovups ymmword ptr [rsi], ymm0
	mov byte ptr [rsi + 40], 0
	vzeroupper
	call copy_object_short_name
	mov r14, qword ptr [r14]
	jmp .L15ade8
.L15ade5:
	xor r14d, r14d
.L15ade8:
	mov rax, r14
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_category_item, . - get_category_item
.endif

// Builds the bit mask of actions allowed for an entity.
.ifndef FROM_C_get_entity_action_flags
	.section .text.get_entity_action_flags,"ax",@progbits
	.globl get_entity_action_flags
	.type get_entity_action_flags,@function
get_entity_action_flags:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14d, edi
	mov edi, dword ptr [rdx + 156]
	mov eax, GAME_CODE_417710
	mov dword ptr [rbp - 44], ecx
	mov r15, rdx
	mov ebx, esi
	call rax
	mov r12, rax
	test ebx, ebx
	js .L15ae45
	mov edi, r14d
	mov esi, ebx
	call get_tracked_entity_slot
	mov edi, r14d
	mov esi, ebx
	mov rdx, rax
	xor ecx, ecx
	call get_spawned_entity_state
	mov qword ptr [rbp - 56], rax
	jmp .L15ae4d
.L15ae45:
	mov qword ptr [rbp - 56], 0
.L15ae4d:
	mov edi, r14d
	mov esi, ebx
	call is_tracked_slot_used
	mov edi, r14d
	mov rsi, r15
	mov r13d, eax
	call can_entity_be_edited
	mov r15d, eax
	test ebx, ebx
	js .L15ae84
	mov ebx, 2048
	test r13d, r13d
	jne .L15ae89
	xor ebx, ebx
	cmp r14d, 1
	sete bl
	shl ebx, 15
	jmp .L15ae89
.L15ae84:
	mov ebx, 1024
.L15ae89:
	test r12, r12
	je .L15ae9f
	cmp byte ptr [r12 + 332], 0
	mov r13d, 4096
	jne .L15aec6
.L15ae9f:
	mov rax, qword ptr [rbp - 56]
	test rax, rax
	je .L15aec0
	xor r13d, r13d
	cmp byte ptr [rax + 62], 0
	sete r13b
	shl r13d, 12
	add r13d, 4096
	jmp .L15aec6
.L15aec0:
	mov r13d, 8192
.L15aec6:
	mov edi, r14d
	call is_object_kind
	xor ecx, ecx
	test eax, eax
	mov esi, 512
	sete cl
	xor eax, eax
	shl ecx, 4
	cmp r14d, 2
	sete al
	xor edx, edx
	shl eax, 6
	cmp dword ptr [rbp - 44], 0
	sete dl
	shl edx, 8
	or edx, eax
	test r15d, r15d
	mov eax, 16384
	cmove esi, eax
	add ebx, r13d
	or esi, edx
	add ebx, esi
	lea eax, [rcx + rbx + 80]
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_entity_action_flags, . - get_entity_action_flags
.endif

// Searches three game pools for the entity along the aim line.
.ifndef FROM_C_find_aimed_entity
	.section .text.find_aimed_entity,"ax",@progbits
	.globl find_aimed_entity
	.type find_aimed_entity,@function
find_aimed_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	mov r12, rcx
	xor ebx, ebx
	vmovss dword ptr [rbp - 60], xmm0
	mov qword ptr [rbp - 112], rsi
	mov qword ptr [rbp - 104], rdi
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 72], rdx
	mov qword ptr [rbp - 88], rcx
.L15af4e:
	cmp rbx, 3
	je .L15b1c9
	lea rax, [rip + spooner_data_222620]
	mov rdi, qword ptr [rax + 8*rbx]
	call read_game_global_pointer
	test rax, rax
	je .L15af84
	mov ecx, dword ptr [rax + 12]
	mov r13, qword ptr [rax]
	mov r15, qword ptr [rax + 32]
	mov eax, dword ptr [rax + 8]
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbp - 120], rax
	jmp .L15af9a
.L15af84:
	mov qword ptr [rbp - 56], 0
	xor r13d, r13d
	xor r15d, r15d
	mov qword ptr [rbp - 120], 0
.L15af9a:
	cmp qword ptr [rbp - 128], 0
	mov rdi, r13
	sete r14b
	call is_valid_pointer
	vmovss xmm0, dword ptr [rbp - 60]
	lea rsi, [rbx + 2]
	cmp rbx, 2
	mov qword ptr [rbp - 136], rbx
	mov ebx, dword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 72]
	mov dword ptr [rbp - 92], eax
	setne dl
	mov qword ptr [rbp - 144], rsi
	and dl, r14b
	xor r14d, r14d
	xor dl, 1
	mov byte ptr [rbp - 41], dl
	mov qword ptr [rbp - 80], rcx
	vmovss dword ptr [rbp - 56], xmm0
.L15afe8:
	cmp dword ptr [rbp - 92], 0
	je .L15b1ba
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L15b1a8
	cmp ebx, 32767
	ja .L15b1a8
	cmp r14, rbx
	jae .L15b1a8
	mov eax, dword ptr [r15 + 4*r14]
	not eax
	test eax, 131071
	jne .L15b19c
	cmp r13, r12
	je .L15b19c
	movzx eax, byte ptr [r13 + 48]
	cmp qword ptr [rbp - 144], rax
	jne .L15b19c
	mov rdi, r13
	call get_entry_low_flag
	test eax, eax
	je .L15b19c
	mov rdi, qword ptr [r13 + 32]
	call is_valid_pointer
	test eax, eax
	je .L15b19c
	mov r12, qword ptr [r13 + 56]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L15b08b
	cmp dword ptr [r12 + 16], 0
	je .L15b08b
	mov al, byte ptr [r13 + 49]
	shr al
	test byte ptr [rbp - 41], al
	jne .L15b198
.L15b08b:
	mov rdi, r13
	lea rsi, [rbp - 240]
	call copy_scaled_entity_matrix
	mov rax, qword ptr [rbp - 104]
	vmovsd xmm0, qword ptr [rbp - 192]
	mov rsi, qword ptr [rbp - 112]
	lea rdi, [rbp - 160]
	vmovsd xmm1, qword ptr [rax]
	vsubps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 176], xmm0
	vmovlps qword ptr [rbp - 160], xmm0
	vmovss xmm0, dword ptr [rbp - 184]
	vsubss xmm0, xmm0, dword ptr [rax + 8]
	vmovss dword ptr [rbp - 64], xmm0
	vmovss dword ptr [rbp - 152], xmm0
	call dot_product_3d_106b1c
	vmovss xmm1, dword ptr [rip + int_240500]
	vucomiss xmm1, xmm0
	vmovss xmm1, dword ptr [rbp - 56]
	vaddss xmm1, xmm1, dword ptr [rip + int_2402c8]
	ja .L15b198
	mov r12, qword ptr [rbp - 88]
	vucomiss xmm0, xmm1
	ja .L15b19c
	vmovaps xmm2, xmmword ptr [rbp - 176]
	vmovss xmm3, dword ptr [rbp - 64]
	vmulps xmm1, xmm2, xmm2
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm2, xmm2
	vfmadd213ss xmm3, xmm3, xmm1
	vfnmadd213ss xmm0, xmm0, xmm3
	vucomiss xmm0, dword ptr [rip + int_23ffe0]
	ja .L15b19c
	mov rsi, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 112]
	mov rdi, r13
	lea rcx, [rbp - 96]
	call intersect_ray_with_object_box
	test eax, eax
	je .L15b19c
	vmovss xmm0, dword ptr [rbp - 96]
	vucomiss xmm0, dword ptr [rbp - 56]
	jae .L15b19c
	mov edi, dword ptr [r13 + 156]
	mov eax, GAME_CODE_417710
	vmovss dword ptr [rbp - 64], xmm0
	call rax
	test rax, rax
	je .L15b188
	cmp byte ptr [rax + 332], 0
	jne .L15b19c
.L15b188:
	vmovss xmm0, dword ptr [rbp - 64]
	mov qword ptr [rbp - 80], r13
	vmovss dword ptr [rbp - 56], xmm0
	jmp .L15b19c
.L15b198:
	mov r12, qword ptr [rbp - 88]
.L15b19c:
	add r13, qword ptr [rbp - 120]
	inc r14
	jmp .L15afe8
.L15b1a8:
	vmovss xmm0, dword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [rbp - 72], rax
	vmovss dword ptr [rbp - 60], xmm0
.L15b1ba:
	mov rbx, qword ptr [rbp - 136]
	inc rbx
	jmp .L15af4e
.L15b1c9:
	mov rax, qword ptr [rbp - 72]
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_aimed_entity, . - find_aimed_entity
.endif

// Adopts the aimed entity into the editor, copying map objects.
.ifndef FROM_C_take_aimed_entity
	.section .text.take_aimed_entity,"ax",@progbits
	.globl take_aimed_entity
	.type take_aimed_entity,@function
take_aimed_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	mov rax, qword ptr [rsi]
	mov r14, rdi
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 64], rax
	mov rcx, qword ptr [rsi + 8]
	and dword ptr [rbp - 44], 0
	vmovups ymmword ptr [rbp - 128], ymm0
	mov qword ptr [rbp - 56], rcx
	push -1
	pop rbx
	or rcx, rax
	mov r15d, ebx
	je .L15b230
	lea rdi, [rbp - 64]
	lea rsi, [rbp - 44]
	vzeroupper
	call find_tracked_entity_slot
	mov r15d, eax
.L15b230:
	test r14, r14
	je .L15b2ad
	mov al, byte ptr [r14 + 48]
	add al, -5
	cmp al, -3
	jb .L15b2ad
	mov rdi, qword ptr [r14 + 32]
	vzeroupper
	call is_valid_pointer
	test eax, eax
	je .L15b2ad
	test r15d, r15d
	js .L15b270
	mov edi, dword ptr [rbp - 44]
	mov esi, r15d
	add rsp, 264
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp get_entity_record_index
.L15b270:
	lea rsi, [rbp - 64]
	mov rdi, r14
	call get_removal_block_reason
	test eax, eax
	je .L15b289
	mov edi, eax
	call show_removal_block_reason
	jmp .L15b2ad
.L15b289:
	mov rax, qword ptr [rip + spooner_long_2ed538]
	or rax, qword ptr [rip + last_aimed_entity]
	je .L15b2c4
	lea rdi, [rip + aStillLoading]
.L15b2a0:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L15b2ad:
	mov eax, ebx
	add rsp, 264
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L15b2c4:
	lea rsi, [rbp - 64]
	mov rdi, r14
	call claim_entity_for_script
	test eax, eax
	je .L15b2f7
	mov al, byte ptr [r14 + 48]
	cmp al, 3
	jne .L15b304
	lea rdi, [rbp - 64]
	lea rsi, [rbp - 128]
	call get_ped_vehicle
	test rax, rax
	je .L15b300
	lea rdi, [rip + aItSitsInAVehic_0]
	jmp .L15b2a0
.L15b2f7:
	lea rdi, [rip + aTheGameHasNoRo]
	jmp .L15b2a0
.L15b300:
	mov al, byte ptr [r14 + 48]
.L15b304:
	xor ecx, ecx
	cmp al, 3
	sete cl
	inc ecx
	cmp al, 2
	push 4
	pop r12
	lea r13, [rbp - 264]
	vxorps xmm0, xmm0, xmm0
	mov rdi, r14
	cmovne r12d, ecx
	mov rsi, r13
	vmovups ymmword ptr [r13 + 104], ymm0
	vmovups ymmword ptr [r13 + 88], ymm0
	vmovups ymmword ptr [r13 + 56], ymm0
	vmovups ymmword ptr [r13 + 24], ymm0
	vmovups ymmword ptr [r13 - 8], ymm0
	vmovups ymmword ptr [r13 - 40], ymm0
	vzeroupper
	call capture_entity_transform
	vmovups xmm1, xmmword ptr [r13 + 12]
	lea rdi, [rbp - 64]
	vmovups xmm0, xmmword ptr [r13]
	vmovups xmmword ptr [r13 + 40], xmm1
	vmovaps xmm1, xmmword ptr [rdi]
	vmovups xmmword ptr [r13 + 28], xmm0
	vmovaps xmmword ptr [r13 - 40], xmm1
	call get_model_hash_by_handle
	mov rdi, r14
	mov esi, r12d
	mov edx, ebx
	mov qword ptr [r13 - 8], rax
	lea r15, [rbp - 175]
	call get_entity_display_name
	mov rdi, r15
	mov rsi, rax
	call copy_object_short_name
	cmp r12d, 1
	jne .L15b3b4
	mov rdi, r14
	call can_control_entity
	test eax, eax
	je .L15b40a
.L15b3b4:
	lea rsi, [rbp - 64]
	mov edi, r12d
	mov rdx, r13
	mov rcx, r15
	call claim_spooner_slot_for_object
	test eax, eax
	js .L15b2ad
	lea rdi, [rbp - 304]
	mov r14d, eax
	mov byte ptr [rdi + 124], 4
	call push_undo_entry
	lea rdi, [rip + aSpmTakeSDD]
	mov rsi, r15
	mov edx, r12d
	mov ecx, r14d
	xor eax, eax
	call write_log_line
	mov edi, r12d
	mov esi, r14d
	call get_entity_record_index
	mov ebx, eax
	jmp .L15b2ad
.L15b40a:
	vmovups xmm1, xmmword ptr [r13 + 12]
	vmovups xmm0, xmmword ptr [r13]
	vmovups xmmword ptr [rbp - 84], xmm1
	vmovaps xmmword ptr [rbp - 96], xmm0
	mov byte ptr [rbp - 70], 7
	call find_free_removed_slot
	test rax, rax
	je .L15b2ad
	mov rdi, qword ptr [rbp - 272]
	lea rsi, [rbp - 96]
	push 4
	pop r8
	mov rdx, r15
	xor ecx, ecx
	call spawn_catalog_object
	test eax, eax
	je .L15b2ad
	mov eax, eax
	mov rcx, qword ptr [rbp - 64]
	mov rdx, qword ptr [rip + spawn_parent_table]
	lea rdi, [rip + aSpmTakeSTheMap]
	mov rsi, r15
	imul rax, rax, 216
	mov qword ptr [rip + last_aimed_entity], rcx
	mov qword ptr [rdx + rax - 16], rcx
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rip + spooner_long_2ed538], rcx
	mov qword ptr [rdx + rax - 8], rcx
	xor eax, eax
	call write_log_line
	push -2
	pop rbx
	jmp .L15b2ad
	.size take_aimed_entity, . - take_aimed_entity
.endif

// Draws the box around a highlighted entity.
.ifndef FROM_C_draw_entity_highlight
	.section .text.draw_entity_highlight,"ax",@progbits
	.globl draw_entity_highlight
	.type draw_entity_highlight,@function
draw_entity_highlight:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov ebx, r8d
	mov r14, rcx
	mov r15, rdi
	lea eax, [rbx - 5]
	cmp eax, -3
	ja .L15b4de
	cmp dword ptr [rip + is_menu_open], 0
	jne .L15b4de
	vmovups xmm0, xmmword ptr [rsi]
	cmp edx, 3
	vmovaps xmmword ptr [rip + block_2ed3e0], xmm0
	push 1
	pop rax
	cmovne eax, edx
	mov dword ptr [rip + int_2ed3f0], eax
.L15b4de:
	lea rsi, [rbp - 48]
	lea rdx, [rbp - 36]
	mov rdi, r14
	call get_entity_bounds
	test eax, eax
	je .L15b50c
	lea rdx, [rbp - 48]
	lea rcx, [rbp - 36]
	push 4
	pop r9
	mov rdi, r15
	mov rsi, r14
	mov r8d, ebx
	call draw_selection_box
.L15b50c:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_entity_highlight, . - draw_entity_highlight
.endif

// Builds the position, rotation and flags of the held entity.
.ifndef FROM_C_compose_placement_state
	.section .text.compose_placement_state,"ax",@progbits
	.globl compose_placement_state
	.type compose_placement_state,@function
compose_placement_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov eax, dword ptr [rip + placement_position_z]
	mov r14, rdi
	mov edi, dword ptr [rip + edited_entity_list]
	vmovsd xmm1, qword ptr [rip + placement_scale_values]
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	mov ebx, esi
	mov dword ptr [r14 + 8], eax
	mov rax, qword ptr [rip + placement_position_xy]
	vandps xmm1, xmm1, xmm0
	mov qword ptr [r14], rax
	vcmpnltps xmm1, xmm2, xmm1
	vpcmpeqd xmm2, xmm2, xmm2
	mov rax, qword ptr [rip + placement_scale_values]
	vshufps xmm1, xmm1, xmm1, 80
	vtestpd xmm1, xmm2
	mov qword ptr [r14 + 12], rax
	setb r15b
	mov eax, dword ptr [rip + placement_third_value]
	mov dword ptr [r14 + 20], eax
	movzx eax, word ptr [rip + placement_alpha_and_step]
	mov word ptr [r14 + 24], ax
	mov al, 1
	cmp dword ptr [rip + has_placement_surface_hit], 0
	je .L15b5f0
	vmovss xmm1, dword ptr [rip + placement_surface_normal_value]
	vandps xmm0, xmm1, xmm0
	vucomiss xmm0, dword ptr [rip + int_2403c8]
	ja .L15b5f0
	call is_object_kind
	test eax, eax
	je .L15b5ee
	mov ecx, dword ptr [rip + placement_move_mode]
	mov eax, ecx
	and eax, -2
	cmp eax, 2
	sete al
	or r15b, al
	test r15b, 1
	jne .L15b5f0
	cmp dword ptr [rip + is_placement_surface_locked], 0
	setne dl
	cmp ecx, 1
	sete al
	or al, dl
	jmp .L15b5f0
.L15b5ee:
	xor eax, eax
.L15b5f0:
	movzx eax, al
	or ebx, eax
	mov byte ptr [r14 + 26], bl
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size compose_placement_state, . - compose_placement_state
.endif

// Queues an object spawn when there is a free place.
.ifndef FROM_C_spawn_catalog_object
	.section .text.spawn_catalog_object,"ax",@progbits
	.globl spawn_catalog_object
	.type spawn_catalog_object,@function
spawn_catalog_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13d, ecx
	mov r14, rsi
	xor r12d, r12d
	mov dword ptr [rbp - 44], r8d
	mov qword ptr [rbp - 56], rdx
	mov qword ptr [rbp - 64], rdi
	test ecx, ecx
	jne .L15b63d
	call count_occupied_spooner_slots
	xor r12d, r12d
	cmp eax, 32
	setl r12b
.L15b63d:
	lea rbx, [rip + tracked_spawn_slots]
	xor r15d, r15d
.L15b647:
	test r13d, r13d
	je .L15b66e
	cmp r15, 8
	jae .L15b66e
	mov rdi, rbx
	call get_entity_from_handle
	xor ecx, ecx
	test rax, rax
	sete cl
	inc r15
	add rbx, 24
	or r12d, ecx
	jmp .L15b647
.L15b66e:
	test r12d, r12d
	je .L15b6c3
	mov r15, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 56]
	mov rsi, r14
	xor edx, edx
	mov ecx, r13d
	xor ebx, ebx
	mov rdi, r15
	call queue_object_spawn
	test eax, eax
	je .L15b6db
	mov edx, eax
	mov rcx, qword ptr [rip + spawn_parent_table]
	mov esi, dword ptr [rbp - 44]
	mov ebx, eax
	imul rdx, rdx, 216
	mov dword ptr [rcx + rdx - 48], esi
	vmovups xmm0, xmmword ptr [r14]
	vmovups xmm1, xmmword ptr [r14 + 12]
	vmovups xmmword ptr [rcx + rdx - 44], xmm0
	vmovups xmmword ptr [rcx + rdx - 32], xmm1
	jmp .L15b6eb
.L15b6c3:
	lea rdi, [rip + aNoFreePlaceDel]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	xor ebx, ebx
	jmp .L15b6eb
.L15b6db:
	mov rdi, r15
	call show_spawn_refused_reason
	mov rdi, rax
	call show_refusal_message
.L15b6eb:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size spawn_catalog_object, . - spawn_catalog_object
.endif

// Moves through categories and items and returns the model.
.ifndef FROM_C_step_catalog_selection
	.section .text.step_catalog_selection,"ax",@progbits
	.globl step_catalog_selection
	.type step_catalog_selection,@function
step_catalog_selection:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, rcx
	mov ebx, edx
	mov r13d, esi
	mov r12, rdi
	call get_catalog_category_count
	mov r15d, eax
	test ebx, ebx
	je .L15b75a
	mov eax, r15d
	dec eax
	test ebx, ebx
	push 1
	pop rbx
	cmovle ebx, eax
.L15b731:
	mov eax, dword ptr [rip + spooner_catalog_item_index]
	add eax, ebx
	cdq
	idiv r15d
	mov edi, edx
	mov dword ptr [rip + spooner_catalog_item_index], edx
	call get_category_item_count
	test eax, eax
	je .L15b731
	and dword ptr [rip + spooner_catalog_page_offset], 0
	xor r13d, r13d
	jmp .L15b7d4
.L15b75a:
	cmp qword ptr [rip + spooner_long_2cadb8], r12
	je .L15b7d4
	mov dword ptr [rbp - 44], r13d
	xor r13d, r13d
	mov qword ptr [rbp - 56], r14
.L15b76e:
	cmp r13d, 2
	je .L15b827
	mov r14d, 2816
	xor ebx, ebx
.L15b780:
	mov edi, r13d
	call get_category_item_count
	cdqe
	cmp rbx, rax
	jge .L15b7ba
	test r13d, r13d
	je .L15b7a1
	mov rax, qword ptr [rip + spooner_history_block]
	mov rax, qword ptr [rax + r14]
	jmp .L15b7ac
.L15b7a1:
	mov edi, ebx
	lea rsi, [rbp - 64]
	call get_catalog_model_name
.L15b7ac:
	cmp rax, r12
	je .L15b7bf
	inc rbx
	add r14, 48
	jmp .L15b780
.L15b7ba:
	inc r13d
	jmp .L15b76e
.L15b7bf:
	mov dword ptr [rip + spooner_catalog_item_index], r13d
	mov r14, qword ptr [rbp - 56]
	mov r13d, dword ptr [rbp - 44]
	mov dword ptr [rip + spooner_catalog_page_offset], ebx
.L15b7d4:
	mov edi, dword ptr [rip + spooner_catalog_item_index]
	call get_category_item_count
	add r13d, dword ptr [rip + spooner_catalog_page_offset]
	mov ecx, eax
	mov eax, r13d
	cdq
	idiv ecx
	lea eax, [rdx + rcx]
	cdq
	idiv ecx
	mov byte ptr [rip + is_catalog_selection_changed], 1
	mov dword ptr [rip + spooner_catalog_page_offset], edx
	mov esi, edx
	mov rdx, r14
	mov edi, dword ptr [rip + spooner_catalog_item_index]
	call get_category_item
	mov qword ptr [rip + spooner_long_2cadb8], rax
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L15b827:
	mov edi, dword ptr [rip + spooner_catalog_item_index]
	mov r14, qword ptr [rbp - 56]
	xor r13d, r13d
	mov eax, 0
	cmp edi, r15d
	jge .L15b84d
	call get_category_item_count
	test eax, eax
	je .L15b84d
	mov eax, dword ptr [rip + spooner_catalog_item_index]
.L15b84d:
	mov dword ptr [rip + spooner_catalog_item_index], eax
	jmp .L15b7d4
	.size step_catalog_selection, . - step_catalog_selection
.endif

// Undoes or redoes the last editor action with a message.
.ifndef FROM_C_undo_or_redo_edit
	.section .text.undo_or_redo_edit,"ax",@progbits
	.globl undo_or_redo_edit
	.type undo_or_redo_edit,@function
undo_or_redo_edit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rax, qword ptr [rip + spawn_parent_table]
	xor ecx, ecx
	mov dword ptr [rbp - 44], edi
.L15b875:
	cmp rcx, 864
	je .L15b89b
	cmp dword ptr [rax + rcx], 0
	je .L15b892
	cmp dword ptr [rax + rcx + 168], 3
	jge .L15bdd9
.L15b892:
	add rcx, 216
	jmp .L15b875
.L15b89b:
	cmp dword ptr [rbp - 44], 0
	lea rcx, [rip + aDoneAgain]
	lea rax, [rip + aUndonePutBack]
	lea rsi, [rip + aUndoneTheNewOb]
	mov rdx, rcx
	cmove rdx, rax
	cmovne rsi, rcx
	lea rax, [rip + aRedo]
	mov qword ptr [rbp - 64], rdx
	lea rdx, [rip + aUndoneItIsBack]
	mov qword ptr [rbp - 80], rsi
	cmove rcx, rdx
	mov qword ptr [rbp - 88], rcx
	mov qword ptr [rbp - 72], rax
.L15b8e1:
	cmp dword ptr [rbp - 44], 0
	je .L15b8f5
	call pop_redo_history_slot
	test eax, eax
	jns .L15b902
	jmp .L15bde2
.L15b8f5:
	call pop_undo_history_slot
	test eax, eax
	js .L15bdeb
.L15b902:
	mov eax, eax
	and dword ptr [rbp - 52], 0
	lea rsi, [rbp - 52]
	imul r14, rax, 176
	add r14, qword ptr [rip + spooner_history_block]
	mov rdi, r14
	call find_tracked_entity_slot
	mov dword ptr [rbp - 48], eax
	test eax, eax
	js .L15b93a
	mov rdi, r14
	call get_entity_from_handle
	test rax, rax
	setne r15b
	jmp .L15b93d
.L15b93a:
	xor r15d, r15d
.L15b93d:
	cmp dword ptr [rbp - 44], 0
	lea rdi, [r14 + 16]
	lea r12, [r14 + 68]
	lea rax, [r14 + 40]
	cmove r12, rax
	call get_entity_from_handle
	mov r13, rax
	movzx eax, byte ptr [r14 + 124]
	lea ecx, [rax - 1]
	push 1
	pop rbx
	cmp ecx, 8
	ja .L15ba55
	lea rdx, [rip + jpt_15B97B]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	xor ecx, ecx
	cmp al, 1
	sete cl
	cmp dword ptr [rbp - 44], ecx
	jne .L15bb03
	movzx edi, byte ptr [r14 + 125]
	call is_object_kind
	test eax, eax
	je .L15b8e1
	mov rdi, qword ptr [r14 + 32]
	mov ecx, dword ptr [r14 + 96]
	lea rdx, [r14 + 129]
	mov rsi, r12
	push 3
	pop r8
	call spawn_catalog_object
	test eax, eax
	je .L15bd26
	mov ebx, eax
	jmp .L15ba55
	test r15b, r15b
	je .L15b8e1
	mov edi, dword ptr [rbp - 52]
	xor ecx, ecx
	cmp al, 8
	sete cl
	cmp dword ptr [rbp - 44], ecx
	jne .L15bb90
	mov esi, dword ptr [rbp - 48]
	lea rcx, [r14 + 100]
	lea rdx, [r14 + 16]
	call restore_removed_spooner_object
	mov rdi, qword ptr [rbp - 64]
	test eax, eax
	je .L15b8e1
	jmp .L15bbab
	cmp dword ptr [rbp - 44], 0
	je .L15bbbe
	test r13, r13
	je .L15b8e1
	mov rdi, qword ptr [r14 + 32]
	lea rdx, [r14 + 129]
	lea rsi, [r14 + 68]
	xor ecx, ecx
	push 3
	pop r8
	call spawn_catalog_object
	test eax, eax
	je .L15bd26
	mov rdi, r13
	lea rsi, [r14 + 16]
	lea rdx, [r14 + 40]
	mov ebx, eax
	call record_removed_entity
	test eax, eax
	je .L15bd09
.L15ba55:
	mov edx, ebx
	mov rax, qword ptr [r14]
	mov rcx, qword ptr [rip + spawn_parent_table]
	mov rdi, qword ptr [rbp - 88]
	imul rdx, rdx, 216
	mov qword ptr [rcx + rdx - 16], rax
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rcx + rdx - 8], rax
	jmp .L15bbab
	test r15b, r15b
	je .L15b8e1
	mov edi, dword ptr [rbp - 52]
	mov esi, dword ptr [rbp - 48]
	mov rdx, r12
	call apply_entity_state
	jmp .L15bba7
	cmp dword ptr [rbp - 44], 0
	je .L15bbfb
	cmp dword ptr [rbp - 48], 0
	jns .L15b8e1
	mov rdi, r14
	call get_entity_from_handle
	test rax, rax
	je .L15b8e1
	mov al, byte ptr [rax + 48]
	xor ebx, ebx
	cmp al, 3
	sete bl
	inc ebx
	cmp al, 2
	push 4
	pop rax
	cmove ebx, eax
	lea rcx, [r14 + 129]
	mov rsi, r14
	lea rdx, [r14 + 40]
	mov edi, ebx
	call claim_spooner_slot_for_object
	test eax, eax
	js .L15bd26
	mov edi, ebx
	mov esi, eax
	lea rdx, [r14 + 68]
	call apply_entity_state
	jmp .L15bb87
.L15bb03:
	test r15b, r15b
	je .L15b8e1
	mov edi, dword ptr [rbp - 52]
	mov esi, dword ptr [rbp - 48]
	call delete_tracked_slot_entity
	mov rdi, qword ptr [rbp - 80]
	jmp .L15bbab
	mov rdi, r14
	call get_entity_from_handle
	test rax, rax
	je .L15b8e1
	cmp dword ptr [rbp - 44], 0
	je .L15bc76
	test r15b, r15b
	push -1
	pop rcx
	mov edx, dword ptr [rbp - 48]
	mov rdi, rax
	mov rsi, r14
	cmove edx, ecx
	lea rcx, [r14 + 68]
	call remove_and_record_entity
	lea rdi, [rip + aDoneAgain]
	test eax, eax
	jne .L15bbab
	jmp .L15bd26
	cmp dword ptr [rbp - 44], 0
	je .L15bc1b
	test r15b, r15b
	je .L15b8e1
	mov edi, dword ptr [rbp - 52]
	mov esi, dword ptr [rbp - 48]
	push 1
	pop rdx
	call give_back_tracked_entity
.L15bb87:
	lea rdi, [rip + aDoneAgain]
	jmp .L15bbab
.L15bb90:
	mov esi, dword ptr [rbp - 48]
	cmp al, 8
	mov eax, 0
	lea rdx, [r14 + 40]
	cmovne rdx, rax
	call hide_spooner_slot_object
.L15bba7:
	mov rdi, qword ptr [rbp - 64]
.L15bbab:
	call translate_text
	test rax, rax
	je .L15b8e1
	jmp .L15bd2d
.L15bbbe:
	test r15b, r15b
	je .L15bbd9
	mov edi, dword ptr [rbp - 52]
	mov esi, dword ptr [rbp - 48]
	call get_tracked_entity_slot
	mov rdi, rax
	push 4
	pop rsi
	call delete_tracked_entity
.L15bbd9:
	lea rdi, [r14 + 16]
	call check_picked_up_entity_records
	test eax, eax
	lea rdi, [rip + aUndoneTheGameH]
	setne al
	or al, r15b
	test al, 1
	je .L15b8e1
	jmp .L15bbab
.L15bbfb:
	test r15b, r15b
	je .L15b8e1
	mov edi, dword ptr [rbp - 52]
	mov esi, dword ptr [rbp - 48]
	push 1
	pop rdx
	call give_back_tracked_entity
	lea rdi, [rip + aUndoneTheGameH]
	jmp .L15bbab
.L15bc1b:
	mov rdi, r14
	call get_entity_from_handle
	test rax, rax
	je .L15b8e1
	mov al, byte ptr [rax + 48]
	xor ebx, ebx
	cmp al, 3
	sete bl
	inc ebx
	cmp al, 2
	push 4
	pop rax
	cmove ebx, eax
	lea rcx, [r14 + 129]
	mov rsi, r14
	lea rdx, [r14 + 68]
	mov edi, ebx
	call claim_spooner_slot_for_object
	test eax, eax
	js .L15bd26
	mov edi, ebx
	mov esi, eax
	lea rdx, [r14 + 40]
	call apply_entity_state
	lea rdi, [rip + aUndonePutBack]
	jmp .L15bbab
.L15bc76:
	mov rdi, r14
	call check_picked_up_entity_records
	cmp byte ptr [r14 + 126], 0
	lea rdi, [rip + aUndoneItIsBack]
	je .L15bbab
	lea rcx, [r14 + 129]
	push 1
	pop rdi
	mov rsi, r14
	lea rdx, [r14 + 68]
	call claim_spooner_slot_for_object
	lea rdi, [rip + aUndoneItIsBack]
	test eax, eax
	js .L15bbab
	mov ebx, eax
	push 1
	pop rcx
	mov edi, ecx
	mov esi, eax
	mov rdx, r14
	call get_spawned_entity_state
	test rax, rax
	je .L15bcef
	test byte ptr [r14 + 66], 8
	je .L15bcef
	mov byte ptr [rax + 61], 1
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	mov rsi, r14
	push 3
	pop rdx
	push 1
	pop rcx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L15bcef:
	push 1
	pop rdi
	mov esi, ebx
	lea rdx, [r14 + 40]
	call apply_entity_state
	lea rdi, [rip + aUndoneItIsBack]
	jmp .L15bbab
.L15bd09:
	mov ecx, ebx
	mov rax, qword ptr [rip + spawn_parent_table]
	imul rcx, rcx, 216
	lea rdi, [rax + rcx - 216]
	call clear_spawn_request
.L15bd26:
	lea rax, [rip + data_265828]
.L15bd2d:
	cmp byte ptr [rax], 0
	je .L15be0d
	cmp dword ptr [rbp - 44], 0
	je .L15bd73
	cmp dword ptr [rip + undo_history_count], 0
	je .L15bd8c
	mov rcx, qword ptr [rip + spooner_history_block]
	test rcx, rcx
	je .L15bd8c
	mov edx, dword ptr [rip + undo_history_position]
	and edx, 15
	imul rdx, rdx, 176
	add rcx, rdx
	cmp byte ptr [rcx + 128], 0
	jne .L15b8e1
	jmp .L15bd8c
.L15bd73:
	cmp byte ptr [r14 + 128], 0
	jne .L15b8e1
	lea rcx, [rip + data_25186b]
	mov qword ptr [rbp - 72], rcx
.L15bd8c:
	mov rdi, rax
	call set_editor_message
	push 4
	pop rdi
	call play_ui_sound
	movzx edx, byte ptr [r14 + 124]
	mov r8d, dword ptr [rip + spooner_data_2cadc4]
	mov r9d, dword ptr [rip + undo_history_count]
	mov rsi, qword ptr [rbp - 72]
	add r14, 129
	lea rdi, [rip + aSpmSDSDBackDOn]
	xor eax, eax
	mov rcx, r14
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
.L15bdd9:
	lea rdi, [rip + aStillLoading]
	jmp .L15bdf2
.L15bde2:
	lea rdi, [rip + aNothingToDoAga]
	jmp .L15bdf2
.L15bdeb:
	lea rdi, [rip + aNothingToUndo]
.L15bdf2:
	call translate_text
	mov rdi, rax
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp show_refusal_message
.L15be0d:
	cmp dword ptr [rbp - 44], 0
	je .L15be26
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp pop_undo_history_slot
.L15be26:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp pop_redo_history_slot
	.size undo_or_redo_edit, . - undo_or_redo_edit
.endif

// Records an undo entry and applies a new state.
.ifndef FROM_C_apply_edit_with_undo
	.section .text.apply_edit_with_undo,"ax",@progbits
	.globl apply_edit_with_undo
	.type apply_edit_with_undo,@function
apply_edit_with_undo:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 176
	mov rbx, rdx
	mov r14d, esi
	mov r15d, edi
	lea r12, [rbp - 208]
	push 2
	pop rsi
	mov rdi, r12
	mov edx, r15d
	mov ecx, r14d
	call build_undo_entry
	vmovups xmm0, xmmword ptr [rbx]
	vmovups xmm1, xmmword ptr [rbx + 12]
	mov edi, r15d
	mov esi, r14d
	mov rdx, rbx
	vmovups xmmword ptr [r12 + 80], xmm1
	vmovups xmmword ptr [r12 + 68], xmm0
	call apply_entity_state
	mov rdi, r12
	call push_undo_entry
	add rsp, 176
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_edit_with_undo, . - apply_edit_with_undo
.endif

// Steps through the last 80 spawned entries and moves the free camera to the next live one.
.ifndef FROM_C_move_camera_to_next_spawned
	.section .text.move_camera_to_next_spawned,"ax",@progbits
	.globl move_camera_to_next_spawned
	.type move_camera_to_next_spawned,@function
move_camera_to_next_spawned:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r15d, edi
	mov qword ptr [rbp - 80], rsi
	push 1
	pop rbx
	push 79
	pop r13
.L15bf28:
	cmp r13d, -1
	je .L15bf61
	test r15d, r15d
	mov eax, r13d
	cmovg eax, ebx
	add eax, dword ptr [rip + spooner_selected_record_index]
	cdq
	push 80
	pop rcx
	idiv ecx
	lea rsi, [rbp - 48]
	mov r14d, edx
	mov edi, edx
	lea rdx, [rbp - 44]
	call get_listed_entity
	test rax, rax
	jne .L15bf83
	inc ebx
	dec r13d
	jmp .L15bf28
.L15bf61:
	lea rdi, [rip + aNothingSpawned_1]
	call translate_text
	mov rdi, rax
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp show_refusal_message
.L15bf83:
	lea r15, [rbp - 116]
	lea r13, [rbp - 104]
	mov rdi, rax
	mov r12, rax
	mov rsi, r15
	mov rdx, r13
	call get_entity_bounds
	vmovss xmm0, dword ptr [r15]
	vmovss xmm1, dword ptr [r15 + 4]
	vmovss xmm3, dword ptr [r15 + 8]
	vmovss xmm2, dword ptr [rip + int_240138]
	lea rsi, [rbp - 92]
	mov rdi, r12
	vaddss xmm0, xmm0, dword ptr [r13]
	vaddss xmm1, xmm1, dword ptr [r13 + 4]
	vaddss xmm3, xmm3, dword ptr [r13 + 8]
	vmulss xmm0, xmm0, xmm2
	vmulss xmm1, xmm1, xmm2
	vmulss xmm2, xmm3, xmm2
	call transform_bound_vertex
	mov rbx, qword ptr [rbp - 80]
	xor eax, eax
.L15bfe5:
	cmp rax, 3
	je .L15c002
	vmovss xmm0, dword ptr [rbp + 4*rax - 104]
	vsubss xmm0, xmm0, dword ptr [rbp + 4*rax - 116]
	vmovss dword ptr [rbp + 4*rax - 60], xmm0
	inc rax
	jmp .L15bfe5
.L15c002:
	vmovss xmm1, dword ptr [rbp - 56]
	vmovss xmm0, dword ptr [rbp - 60]
	xor eax, eax
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbp - 52]
	vfmadd213ss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_240840]
	vsqrtss xmm0, xmm0, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x32,0x3f,0x0e,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x25,0x40,0x0e,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_240238]
	vminss xmm0, xmm0, xmm1
.L15c042:
	cmp rax, 3
	je .L15c05f
	vmovss xmm1, dword ptr [rbx + 4*rax]
	vfnmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 92]
	vmovss dword ptr [rbp + 4*rax - 72], xmm1
	inc rax
	jmp .L15c042
.L15c05f:
	mov r15d, dword ptr [rbp - 48]
	mov r12d, dword ptr [rbp - 44]
	mov edi, r15d
	mov esi, r12d
	call get_tracked_entity_slot
	lea rdi, [rbp - 92]
	lea rsi, [rbp - 72]
	push 1
	pop rdx
	lea r8, [rbp - 144]
	mov rcx, rax
	xor r9d, r9d
	call raycast_between_points
	test eax, eax
	je .L15c0bd
	vmovss xmm0, dword ptr [rip + int_2407e0]
	xor eax, eax
.L15c09d:
	cmp rax, 3
	je .L15c0bd
	vmovss xmm1, dword ptr [rbx + 4*rax]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 144]
	vmovss dword ptr [rbp + 4*rax - 72], xmm1
	inc rax
	jmp .L15c09d
.L15c0bd:
	lea rbx, [rbp - 72]
	mov edi, r15d
	mov esi, r12d
	mov eax, dword ptr [rbx + 8]
	mov rcx, qword ptr [rbx]
	mov dword ptr [rip + int_2edb50], eax
	mov qword ptr [rip + long_2edb48], rcx
	mov dword ptr [rip + is_camera_jump_requested], 1
	mov dword ptr [rip + spooner_selected_record_index], r14d
	call get_tracked_entity_slot
	mov rdi, rax
	mov rsi, rbx
	call set_highlighted_entity
	push 2
	pop rdi
	call play_ui_sound
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size move_camera_to_next_spawned, . - move_camera_to_next_spawned
.endif

// Stores the chosen object's group and index and resets the Spooner page state.
.ifndef FROM_C_select_spooner_object
	.section .text.select_spooner_object,"ax",@progbits
	.globl select_spooner_object
	.type select_spooner_object,@function
select_spooner_object:
	and dword ptr [rip + int_2ed6ac], 0
	xor eax, eax
	mov dword ptr [rip + is_spooner_selection_dirty], 1
	mov byte ptr [rip + byte_2ed6bc], 0
	mov dword ptr [rip + selected_object_page_flag], eax
	mov dword ptr [rip + has_selection_extra_rows], eax
	mov dword ptr [rip + selected_spooner_list], edi
	mov dword ptr [rip + selected_spooner_index], esi
	ret
	.size select_spooner_object, . - select_spooner_object
.endif

// Sets the held object's size percentage and scales its height offset to match.
.ifndef FROM_C_set_held_object_size
	.section .text.set_held_object_size,"ax",@progbits
	.globl set_held_object_size
	.type set_held_object_size,@function
set_held_object_size:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov eax, dword ptr [rip + edited_entity_list]
	mov ecx, dword ptr [rip + placement_alpha_and_step]
	test ecx, ecx
	jne .L15c16f
	vmovaps xmm1, xmm0
	jmp .L15c17b
.L15c16f:
	vcvtsi2ss xmm1, xmm15, edi
	vcvtsi2ss xmm2, xmm15, ecx
	vdivss xmm1, xmm1, xmm2
.L15c17b:
	cmp eax, 4
	jne .L15c184
	vmovaps xmm1, xmm0
.L15c184:
	vmulss xmm0, xmm1, dword ptr [rip + held_object_height_offset]
	vmovss dword ptr [rip + held_object_height_offset], xmm0
	mov dword ptr [rip + placement_alpha_and_step], edi
	ret
	.size set_held_object_size, . - set_held_object_size
.endif

// Moves a position along a surface normal so the object's box does not sink into the surface.
.ifndef FROM_C_push_box_out_of_surface
	.section .text.push_box_out_of_surface,"ax",@progbits
	.globl push_box_out_of_surface
	.type push_box_out_of_surface,@function
push_box_out_of_surface:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	vmovss xmm2, dword ptr [rcx]
	mov r12, qword ptr [rbp + 16]
	mov r14d, r9d
	mov rbx, r8
	mov r15, rcx
	mov r13, rdi
	mov qword ptr [rbp - 80], rdx
	mov qword ptr [rbp - 72], rsi
	vmovss dword ptr [r12], xmm2
	vmovss xmm3, dword ptr [rcx + 4]
	vmovss dword ptr [r12 + 4], xmm3
	vmovss xmm1, dword ptr [rcx + 8]
	vmovss dword ptr [r12 + 8], xmm1
	test r9d, r9d
	je .L15c1f9
	vmovaps xmm0, xmm1
	test rbx, rbx
	jne .L15c24f
	jmp .L15c2bf
.L15c1f9:
	lea rcx, [rip + spooner_data_2798f0]
	mov rdi, r13
	vmovaps xmmword ptr [rbp - 64], xmm2
	vmovaps xmmword ptr [rbp - 96], xmm3
	vmovss dword ptr [rbp - 44], xmm1
	call get_box_support_distance
	vmovss xmm1, dword ptr [rbp - 44]
	vmovaps xmm3, xmmword ptr [rbp - 96]
	vmovaps xmm2, xmmword ptr [rbp - 64]
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [r12 + 8], xmm0
	test rbx, rbx
	je .L15c2bf
	vmovss xmm1, dword ptr [rip + int_24099c]
	vucomiss xmm1, dword ptr [rbx + 8]
	jbe .L15c2bf
	vmovss xmm1, dword ptr [r15 + 8]
.L15c24f:
	vsubss xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [r15]
	vinsertps xmm2, xmm2, xmm3, 16
	lea rdi, [rbp - 112]
	mov rsi, rbx
	vsubps xmm1, xmm2, xmm1
	vmovlps qword ptr [rdi], xmm1
	vmovss dword ptr [rdi + 8], xmm0
	call dot_product_3d_106b1c
	mov rsi, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 80]
	mov rdi, r13
	mov rcx, rbx
	vmovss dword ptr [rbp - 64], xmm0
	call get_box_support_distance
	vaddss xmm0, xmm0, dword ptr [rbp - 64]
	test r14d, r14d
	jne .L15c2a1
	vxorps xmm1, xmm1, xmm1
	vminss xmm0, xmm0, xmm1
.L15c2a1:
	xor eax, eax
.L15c2a3:
	cmp rax, 3
	je .L15c2bf
	vmovss xmm1, dword ptr [rbx + 4*rax]
	vfnmadd213ss xmm1, xmm0, dword ptr [r12 + 4*rax]
	vmovss dword ptr [r12 + 4*rax], xmm1
	inc rax
	jmp .L15c2a3
.L15c2bf:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size push_box_out_of_surface, . - push_box_out_of_surface
.endif

// Returns bit 0 of the byte at offset 52 of an entry.
.ifndef FROM_C_get_entry_low_flag
	.section .text.get_entry_low_flag,"ax",@progbits
	.globl get_entry_low_flag
	.type get_entry_low_flag,@function
get_entry_low_flag:
	movzx eax, byte ptr [rdi + 52]
	and eax, 1
	ret
	.size get_entry_low_flag, . - get_entry_low_flag
.endif

// Tests a ray against an object's oriented bounding box and returns the hit distance.
.ifndef FROM_C_intersect_ray_with_object_box
	.section .text.intersect_ray_with_object_box,"ax",@progbits
	.globl intersect_ray_with_object_box
	.type intersect_ray_with_object_box,@function
intersect_ray_with_object_box:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	lea r15, [rbp - 208]
	mov r13, rsi
	mov qword ptr [rbp - 72], rcx
	mov r14, rdx
	mov r12, rdi
	mov rsi, r15
	call copy_scaled_entity_matrix
	lea rbx, [rbp - 160]
	mov rsi, r13
	mov rdi, rbx
	call get_distance_between_points
	lea rsi, [rbp - 96]
	lea rdx, [rbp - 84]
	mov rdi, r12
	vmovss dword ptr [rbp - 44], xmm0
	call get_entity_bounds
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rip + int_240aa8]
	lea r12, [rbp - 144]
	vmovsd xmm2, qword ptr [rip + spooner_long_241f10]
	vminss xmm0, xmm0, dword ptr [rip + int_240a00]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x11,0x42,0x0e,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x04,0x43,0x0e,0x00
.endif
	vmovsd xmm0, qword ptr [r13]
	vmovaps xmmword ptr [rbp - 64], xmm2
	vmovss dword ptr [rbp - 48], xmm1
	vmovsd xmm1, qword ptr [rbx]
	vsubps xmm0, xmm0, xmm1
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovlps qword ptr [r12], xmm0
	vmovss xmm0, dword ptr [r13 + 8]
	vsubss xmm0, xmm0, dword ptr [rbx + 8]
	xor ebx, ebx
	vmovaps xmmword ptr [rbp - 112], xmm1
	vmovss dword ptr [r12 + 8], xmm0
.L15c413:
	cmp rbx, 3
	je .L15c520
	mov rdi, r15
	mov rsi, r15
	call dot_product_3d_106b1c
	vmovss xmm2, dword ptr [rip + int_2408b8]
	vmovaps xmm1, xmm0
	xor r13d, r13d
	vucomiss xmm2, xmm1
	ja .L15c552
	mov rdi, r12
	mov rsi, r15
	vmovss dword ptr [rbp - 44], xmm1
	call dot_product_3d_106b1c
	vdivss xmm0, xmm0, dword ptr [rbp - 44]
	mov rdi, r14
	mov rsi, r15
	vmovaps xmmword ptr [rbp - 128], xmm0
	call dot_product_3d_106b1c
	vmovss xmm1, dword ptr [rbp - 44]
	vmovss xmm2, dword ptr [rbp - 48]
	vmovss xmm3, dword ptr [rip + int_2408b8]
	vdivss xmm0, xmm0, xmm1
	vsqrtss xmm1, xmm1, xmm1
	vdivss xmm1, xmm2, xmm1
	vmovss xmm2, dword ptr [rbp + 4*rbx - 96]
	vsubss xmm2, xmm2, xmm1
	vaddss xmm1, xmm1, dword ptr [rbp + 4*rbx - 84]
	vinsertps xmm1, xmm1, xmm2, 16
	vbroadcastss xmm2, dword ptr [rbp - 128]
	vsubps xmm1, xmm1, xmm2
	vandps xmm2, xmm0, xmmword ptr [rbp - 112]
	vucomiss xmm3, xmm2
	jbe .L15c4d1
	vmovshdup xmm0, xmm1
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm0, xmm2
	vxorps xmm0, xmm0, xmm0
	ja .L15c552
	vucomiss xmm0, xmm1
	ja .L15c552
	jmp .L15c514
.L15c4d1:
	vbroadcastss xmm0, xmm0
	vmovaps xmm3, xmmword ptr [rbp - 64]
	vdivps xmm0, xmm1, xmm0
	vmovshdup xmm1, xmm0
	vshufps xmm2, xmm0, xmm0, 225
	vcmpltss xmm1, xmm0, xmm1
	vbroadcastss xmm1, xmm1
	vblendvps xmm0, xmm2, xmm0, xmm1
	vblendps xmm1, xmm3, xmm0, 2
	vblendps xmm2, xmm0, xmm3, 2
	vcmpltps xmm1, xmm1, xmm2
	vblendvps xmm3, xmm3, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 64], xmm3
.L15c514:
	inc rbx
	add r15, 16
	jmp .L15c413
.L15c520:
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vmovshdup xmm0, xmm1
	vucomiss xmm0, xmm1
	vxorps xmm0, xmm0, xmm0
	setb al
	xor r13d, r13d
	vucomiss xmm1, xmm0
	jbe .L15c552
	test al, al
	jne .L15c552
	vmovaps xmm0, xmmword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 72]
	vmovss dword ptr [rax], xmm0
	push 1
	pop r13
.L15c552:
	mov eax, r13d
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size intersect_ray_with_object_box, . - intersect_ray_with_object_box
.endif

// Takes an existing game object into a free Spooner slot and records its state.
.ifndef FROM_C_claim_spooner_slot_for_object
	.section .text.claim_spooner_slot_for_object,"ax",@progbits
	.globl claim_spooner_slot_for_object
	.type claim_spooner_slot_for_object,@function
claim_spooner_slot_for_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r13, rcx
	mov r14, rdx
	mov rbx, rsi
	mov r12d, edi
	cmp edi, 1
	je .L15c5b9
	cmp r12d, 2
	jne .L15c5f6
	push 1
	pop rsi
	mov rdi, rbx
	call remember_ped_scale_target
	test eax, eax
	je .L15c69a
	mov r15d, dword ptr [rip + scale_target_ring_position]
	mov qword ptr [rbp - 56], r14
	dec r15d
	and r15d, 31
	jmp .L15c6ef
.L15c5b9:
	call count_occupied_spooner_slots
	lea r15, [rip + aNoFreePlaceDel]
	cmp eax, 31
	jg .L15c6c8
	call has_free_object_slot
	test eax, eax
	je .L15c6c8
	mov r15d, dword ptr [rip + spooner_slot_cursor]
	mov qword ptr [rbp - 56], r14
	lea eax, [r15 + 1]
	and r15d, 31
	mov dword ptr [rip + spooner_slot_cursor], eax
	jmp .L15c644
.L15c5f6:
	mov qword ptr [rbp - 48], r13
	mov qword ptr [rbp - 56], r14
	push -1
	pop r15
	lea r13, [rip + spawned_ped_handles]
	xor r14d, r14d
.L15c60c:
	cmp r14, 7
	ja .L15c631
	test r15d, r15d
	jns .L15c631
	mov rdi, r13
	call get_entity_from_handle
	neg rax
	sbb r15d, r15d
	add r13, 16
	or r15d, r14d
	inc r14
	jmp .L15c60c
.L15c631:
	test r15d, r15d
	js .L15c6a3
	mov r13, qword ptr [rbp - 48]
	cmp r12d, 2
	je .L15c6ef
.L15c644:
	mov r14, qword ptr [rbx]
	mov edi, r12d
	mov esi, r15d
	call get_tracked_entity_slot
	mov qword ptr [rax], r14
	mov edi, r12d
	mov esi, r15d
	mov r14, qword ptr [rbx + 8]
	call get_tracked_entity_slot
	mov qword ptr [rax + 8], r14
	cmp r12d, 4
	je .L15c6e1
	cmp r12d, 1
	jne .L15c6ef
	push 1
	pop rax
	shlx eax, eax, r15d
	mov rsi, r13
	or dword ptr [rip + tracked_slot_used_mask], eax
	mov eax, r15d
	imul rdi, rax, 40
	add rdi, qword ptr [rip + spooner_catalog_items]
	call copy_object_short_name
	jmp .L15c6ef
.L15c69a:
	lea r15, [rip + aTheSpoonerCann]
	jmp .L15c6c8
.L15c6a3:
	cmp r12d, 4
	lea rax, [rip + aTheSpoonerHold]
	lea rcx, [rip + aTheSpoonerCann]
	lea r15, [rip + aNoFreePlaceDel]
	cmove rcx, rax
	cmp r12d, 1
	cmovne r15, rcx
.L15c6c8:
	mov rdi, r15
	call translate_text
	mov rdi, rax
	call show_refusal_message
	push -1
	pop r15
	jmp .L15c7b3
.L15c6e1:
	push 1
	pop rax
	shlx eax, eax, r15d
	or byte ptr [rip + object_slot_used_mask], al
.L15c6ef:
	mov r14, qword ptr [rip + picked_up_entity_records]
	mov edi, r12d
	mov esi, r15d
	call get_entity_record_index
	cdqe
	mov rdi, rbx
	imul r13, rax, 72
	lea rax, [r14 + r13]
	mov qword ptr [rbp - 48], rax
	call get_entity_from_handle
	lea rsi, [rbp - 84]
	mov rdi, rax
	call capture_entity_transform
	push 1
	pop rcx
	mov edi, r12d
	mov esi, r15d
	mov rdx, rbx
	call get_spawned_entity_state
	mov rcx, qword ptr [rbx]
	mov rdx, qword ptr [rbp - 56]
	mov qword ptr [r14 + r13], rcx
	mov rcx, qword ptr [rbx + 8]
	mov qword ptr [r14 + r13 + 8], rcx
	vmovups xmm0, xmmword ptr [rdx]
	vmovups xmm1, xmmword ptr [rdx + 12]
	vmovups xmmword ptr [r14 + r13 + 28], xmm1
	vmovups xmmword ptr [r14 + r13 + 16], xmm0
	test rax, rax
	je .L15c78d
	mov cl, byte ptr [rbp - 58]
	mov esi, ecx
	mov edx, ecx
	shr cl, 2
	shr sil
	and dl, 1
	and cl, 1
	and sil, 1
	mov byte ptr [rax + 58], dl
	mov byte ptr [rax + 59], sil
	mov byte ptr [rax + 60], cl
	movzx ecx, word ptr [rbp - 60]
	mov word ptr [rax + 56], cx
.L15c78d:
	mov rdi, rbx
	call does_entity_need_control
	mov rdi, rbx
	call get_entity_from_handle
	mov rdi, rax
	call get_entity_stored_model
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rcx + 64], rax
	inc dword ptr [rip + game_native_call_count]
.L15c7b3:
	mov eax, r15d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size claim_spooner_slot_for_object, . - claim_spooner_slot_for_object
.endif

// Counts used object entries and ready vehicle records.
.ifndef FROM_C_count_occupied_spooner_slots
	.section .text.count_occupied_spooner_slots,"ax",@progbits
	.globl count_occupied_spooner_slots
	.type count_occupied_spooner_slots,@function
count_occupied_spooner_slots:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	xor r14d, r14d
.L15c7d1:
	cmp r14, 512
	je .L15c7f6
	mov rdi, qword ptr [rip + spawned_entity_handles]
	add rdi, r14
	call get_entity_from_handle
	cmp rax, 1
	sbb ebx, -1
	add r14, 16
	jmp .L15c7d1
.L15c7f6:
	mov rax, qword ptr [rip + spawn_parent_table]
	xor ecx, ecx
.L15c7ff:
	cmp rcx, 864
	je .L15c82f
	xor edx, edx
	cmp dword ptr [rax + rcx], 0
	je .L15c824
	cmp dword ptr [rax + rcx + 168], 0
	je .L15c824
	xor edx, edx
	cmp dword ptr [rax + rcx + 4], 0
	sete dl
.L15c824:
	add ebx, edx
	add rcx, 216
	jmp .L15c7ff
.L15c82f:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size count_occupied_spooner_slots, . - count_occupied_spooner_slots
.endif

// Returns the chosen speed step scaled by the slow or fast factor.
.ifndef FROM_C_get_spooner_move_speed
	.section .text.get_spooner_move_speed,"ax",@progbits
	.globl get_spooner_move_speed
	.type get_spooner_move_speed,@function
get_spooner_move_speed:
	movsxd rax, dword ptr [rip + spooner_speed_step]
	lea rcx, [rip + spooner_data_279940]
	movsx eax, word ptr [rcx + 2*rax]
	lea rcx, [rip + data_244210]
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	xor eax, eax
	cmp dword ptr [rip + is_spooner_fast_move], 0
	sete al
	vmulss xmm0, xmm0, dword ptr [rcx + 4*rax]
	ret
	.size get_spooner_move_speed, . - get_spooner_move_speed
.endif

// Rescales an offset vector to the length set by the size percentage in certain modes.
.ifndef FROM_C_scale_offset_to_object_size
	.section .text.scale_offset_to_object_size,"ax",@progbits
	.globl scale_offset_to_object_size
	.type scale_offset_to_object_size,@function
scale_offset_to_object_size:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call copy_scaled_entity_matrix
	lea rdi, [rbx + 32]
	mov rsi, rdi
	call dot_product_3d_106b1c
	vsqrtss xmm0, xmm0, xmm0
	mov edi, dword ptr [rip + edited_entity_list]
	vmovss dword ptr [rbp - 12], xmm0
	call is_object_kind
	vmovss xmm1, dword ptr [rbp - 12]
	vucomiss xmm1, dword ptr [rip + int_240918]
	seta cl
	and cl, al
	cmp cl, 1
	jne .L15c97b
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + placement_alpha_and_step]
	xor eax, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	vdivss xmm0, xmm0, xmm1
.L15c966:
	cmp rax, 12
	je .L15c97b
	vmulss xmm1, xmm0, dword ptr [rbx + 4*rax]
	vmovss dword ptr [rbx + 4*rax], xmm1
	inc rax
	jmp .L15c966
.L15c97b:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size scale_offset_to_object_size, . - scale_offset_to_object_size
.endif

// Brings a slot's object back at its saved position and rotation, used by undo and redo.
.ifndef FROM_C_restore_removed_spooner_object
	.section .text.restore_removed_spooner_object,"ax",@progbits
	.globl restore_removed_spooner_object
	.type restore_removed_spooner_object,@function
restore_removed_spooner_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 56], rcx
	mov r15, rdx
	mov r14d, esi
	mov r12d, edi
	call get_tracked_entity_slot
	mov rdi, r15
	mov r13, rax
	call get_entity_from_handle
	mov rbx, rax
	push 1
	pop rcx
	mov edi, r12d
	mov esi, r14d
	mov rdx, r13
	mov dword ptr [rbp - 48], r12d
	mov dword ptr [rbp - 44], r14d
	call get_spawned_entity_state
	mov r12, rax
	test rbx, rbx
	setne al
	test r12, r12
	setne cl
	xor r14d, r14d
	and cl, al
	cmp cl, 1
	jne .L15caaf
	mov rdi, r13
	call get_entity_from_handle
	test rax, rax
	je .L15caaf
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r13
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	xor edx, edx
	cmp byte ptr [rbx + 48], 3
	mov r14, qword ptr [rbp - 56]
	mov rdi, r13
	mov rsi, r15
	mov r8, r14
	sete dl
	xor ecx, ecx
	xor r9d, r9d
	call attach_entity_to_target
	cmp byte ptr [rbx + 48], 3
	lea rdi, [rip + selected_spooner_entity]
	mov rsi, r13
	sete al
	add al, al
	add al, 2
	mov byte ptr [r12 + 62], al
	and word ptr [r12 + 63], 0
	mov rax, qword ptr [r15]
	mov qword ptr [r12 + 16], rax
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [r12 + 24], rax
	mov byte ptr [r12 + 58], 0
	vmovups xmm0, xmmword ptr [r14]
	vmovups xmmword ptr [r12 + 32], xmm0
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [r12 + 48], rax
	call is_same_handle
	test eax, eax
	je .L15caab
	mov eax, dword ptr [rbp - 48]
	cmp dword ptr [rip + selected_spooner_list], eax
	jne .L15caab
	mov eax, dword ptr [rbp - 44]
	cmp dword ptr [rip + selected_spooner_index], eax
	jne .L15caab
	mov dword ptr [rip + is_spooner_selection_dirty], 1
.L15caab:
	push 1
	pop r14
.L15caaf:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_removed_spooner_object, . - restore_removed_spooner_object
.endif

// Takes the next redo entry and returns its ring index, or -1.
.ifndef FROM_C_pop_redo_history_slot
	.section .text.pop_redo_history_slot,"ax",@progbits
	.globl pop_redo_history_slot
	.type pop_redo_history_slot,@function
pop_redo_history_slot:
	mov eax, dword ptr [rip + undo_history_count]
	test eax, eax
	je .L15caf5
	dec eax
	vpcmpeqd xmm1, xmm1, xmm1
	mov dword ptr [rip + undo_history_count], eax
	vmovq xmm0, qword ptr [rip + undo_history_position]
	mov eax, dword ptr [rip + undo_history_position]
	and eax, 15
	vpsubd xmm0, xmm0, xmm1
	vmovq qword ptr [rip + undo_history_position], xmm0
	ret
.L15caf5:
	push -1
	pop rax
	ret
	.size pop_redo_history_slot, . - pop_redo_history_slot
.endif

// Takes the last undo entry, moves it to redo and returns its ring index, or -1.
.ifndef FROM_C_pop_undo_history_slot
	.section .text.pop_undo_history_slot,"ax",@progbits
	.globl pop_undo_history_slot
	.type pop_undo_history_slot,@function
pop_undo_history_slot:
	mov eax, dword ptr [rip + spooner_data_2cadc4]
	test eax, eax
	je .L15cb23
	dec eax
	mov dword ptr [rip + spooner_data_2cadc4], eax
	inc dword ptr [rip + undo_history_count]
	mov eax, dword ptr [rip + undo_history_position]
	dec eax
	mov dword ptr [rip + undo_history_position], eax
	and eax, 15
	ret
.L15cb23:
	push -1
	pop rax
	ret
	.size pop_undo_history_slot, . - pop_undo_history_slot
.endif

// Marks a slot as gone, applies a native to its object and records the change.
.ifndef FROM_C_hide_spooner_slot_object
	.section .text.hide_spooner_slot_object,"ax",@progbits
	.globl hide_spooner_slot_object
	.type hide_spooner_slot_object,@function
hide_spooner_slot_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdx
	mov r14d, esi
	mov r15d, edi
	call get_tracked_entity_slot
	mov edi, r15d
	mov esi, r14d
	mov rdx, rax
	xor ecx, ecx
	mov r12, rax
	call get_spawned_entity_state
	test rax, rax
	je .L15cb62
	mov byte ptr [rax + 62], 0
.L15cb62:
	push 4
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_DETACH_ENTITY
	mov rsi, r12
	mov r8, rcx
	xor r9d, r9d
	call call_native_int
	lea r13, [rbp - 68]
	mov edi, r15d
	mov esi, r14d
	mov rdx, r12
	mov rcx, r13
	call capture_entity_properties
	test rbx, rbx
	mov edi, r15d
	mov esi, r14d
	cmove rbx, r13
	sete al
	or al, byte ptr [r13 + 26]
	mov rdx, rbx
	or al, 2
	mov byte ptr [r13 + 26], al
	call apply_entity_state
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size hide_spooner_slot_object, . - hide_spooner_slot_object
.endif

// Checks whether an entity is in the 32 entry tracked list.
.ifndef FROM_C_is_tracked_menu_entity
	.section .text.is_tracked_menu_entity,"ax",@progbits
	.globl is_tracked_menu_entity
	.type is_tracked_menu_entity,@function
is_tracked_menu_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	xor ebx, ebx
	push 1
	pop r15
	push 67
	pop r12
	xor r13d, r13d
.L162e83:
	cmp r13, 768
	je .L162eba
	mov rdi, qword ptr [rip + menu_job_work_area]
	movzx eax, byte ptr [rdi + r13 + 16]
	cmp eax, 6
	ja .L162ea4
	bt r12d, eax
	jb .L162eb1
.L162ea4:
	add rdi, r13
	call get_entity_from_handle
	cmp rax, r14
	je .L162eb7
.L162eb1:
	add r13, 24
	jmp .L162e83
.L162eb7:
	mov ebx, r15d
.L162eba:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size is_tracked_menu_entity, . - is_tracked_menu_entity
.endif

// Removes a listed prop's entry from the tracked table.
.ifndef FROM_C_remove_prop_from_tracking
	.section .text.remove_prop_from_tracking,"ax",@progbits
	.globl remove_prop_from_tracking
	.type remove_prop_from_tracking,@function
remove_prop_from_tracking:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	movsxd rax, edi
	mov r14, qword ptr [rip + tracked_prop_list]
	mov ebx, esi
	imul r15, rax, 72
	lea rdi, [r14 + r15 + 8216]
	call find_parked_animation_index
	test eax, eax
	js .L165304
	mov rcx, qword ptr [rip + parked_animation_list]
	mov edx, eax
	mov edi, eax
	shl rdx, 6
	mov sil, byte ptr [rcx + rdx + 24]
	and sil, 1
	or byte ptr [r14 + r15 + 8284], sil
	mov byte ptr [rcx + rdx + 24], 0
	mov esi, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp remove_parked_animation
.L165304:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_prop_from_tracking, . - remove_prop_from_tracking
.endif

// Turns off collision between a new prop and the previous ones.
.ifndef FROM_C_disable_collision_with_recent_props
	.section .text.disable_collision_with_recent_props,"ax",@progbits
	.globl disable_collision_with_recent_props
	.type disable_collision_with_recent_props,@function
disable_collision_with_recent_props:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movsxd r13, edi
	mov rax, qword ptr [rip + tracked_prop_list]
	mov r15, rsi
	mov ebx, edi
	imul rcx, r13, 72
	lea r14, [rax + rcx + 8216]
	push 2
	pop rdx
	mov edi, NATIVE_REMOVE_ALL_NO_COLLISION_ENTITIES
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rcx, qword ptr [r15]
	mov r8, qword ptr [r15 + 8]
	push 5
	pop r15
	mov edi, NATIVE_SET_ENTITY_NO_COLLISION_ENTITY
	mov rsi, r14
	mov edx, r15d
	xor r9d, r9d
	call call_native_int
	lea eax, [r13 - 18]
	mov ecx, eax
	sar ecx, 31
	andn r12d, ecx, eax
	mov eax, r13d
	imul r13, rax, 72
	add r13, 8152
.L16538a:
	cmp r12d, ebx
	jge .L1653ba
	mov rax, qword ptr [rip + tracked_prop_list]
	mov edi, NATIVE_SET_ENTITY_NO_COLLISION_ENTITY
	mov rsi, r14
	mov edx, r15d
	xor r9d, r9d
	mov rcx, qword ptr [rax + r13 - 8]
	mov r8, qword ptr [rax + r13]
	call call_native_int
	dec ebx
	add r13, -72
	jmp .L16538a
.L1653ba:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size disable_collision_with_recent_props, . - disable_collision_with_recent_props
.endif

// Moves a 72 byte prop entry between the two ends of the list.
.ifndef FROM_C_move_prop_list_entry
	.section .text.move_prop_list_entry,"ax",@progbits
	.globl move_prop_list_entry
	.type move_prop_list_entry,@function
move_prop_list_entry:
	push r15
	push r14
	push rbx
	movsxd rdx, edi
	mov rcx, qword ptr [rip + tracked_prop_list]
	imul r8, rdx, 72
	vmovups ymm0, ymmword ptr [rcx + r8 + 8216]
	vmovups ymm1, ymmword ptr [rcx + r8 + 8244]
	vmovups ymmword ptr [rsp - 36], ymm1
	vmovups ymmword ptr [rsp - 64], ymm0
	mov eax, dword ptr [rcx + r8 + 8284]
	test esi, esi
	je .L165450
	mov r10d, dword ptr [rip + marked_prop_count]
	movabs r11, -1
	lea r9d, [r10 + 1]
	mov dword ptr [rip + marked_prop_count], r9d
	jmp .L165464
.L165450:
	mov r10d, dword ptr [rip + tracked_prop_count]
	movabs r11, 1
	dec r10d
.L165464:
	imul rbx, r11, 72
	movsxd r10, r10d
	lea r9, [rcx + 8216]
	sub rdx, r10
	lea r14, [rbx + r8 + 8216]
	add r8, 8216
.L165484:
	test rdx, rdx
	je .L1654b5
	mov r15, qword ptr [rcx + r14 + 64]
	add rdx, r11
	mov qword ptr [rcx + r8 + 64], r15
	vmovups ymm0, ymmword ptr [rcx + r14]
	vmovups ymm1, ymmword ptr [rcx + r14 + 32]
	vmovups ymmword ptr [rcx + r8 + 32], ymm1
	vmovups ymmword ptr [rcx + r8], ymm0
	add rcx, rbx
	jmp .L165484
.L1654b5:
	xor ecx, ecx
	test esi, esi
	jne .L1654c8
	xor ecx, ecx
	cmp edi, dword ptr [rip + marked_prop_count]
	setl cl
	neg ecx
.L1654c8:
	add dword ptr [rip + marked_prop_count], ecx
	imul rcx, r10, 72
	vmovups ymm0, ymmword ptr [rsp - 64]
	vmovups ymm1, ymmword ptr [rsp - 36]
	vmovups ymmword ptr [r9 + rcx + 28], ymm1
	vmovups ymmword ptr [r9 + rcx], ymm0
	and qword ptr [r9 + rcx + 60], 0
	mov dword ptr [r9 + rcx + 68], eax
	pop rbx
	pop r14
	pop r15
	vzeroupper
	ret
	.size move_prop_list_entry, . - move_prop_list_entry
.endif

// Writes Door, Safe, Pickup or Prop and number as an object's name.
.ifndef FROM_C_write_spooner_prop_name
	.section .text.write_spooner_prop_name,"ax",@progbits
	.globl write_spooner_prop_name
	.type write_spooner_prop_name,@function
write_spooner_prop_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	movsxd rcx, edi
	mov rax, qword ptr [rip + listed_object_records]
	mov r14, rdx
	mov rbx, rsi
	imul r15, rcx, 40
	movzx r12d, byte ptr [rax + r15 + 34]
	test r12b, 8
	jne .L173e41
	test r12b, 16
	jne .L173e4a
	test r12b, 4
	jne .L173e53
	add rax, r15
	mov rdi, qword ptr [rax + 16]
	call find_model_name
	jmp .L173e5f
.L173e41:
	lea rdi, [rip + aDoor]
	jmp .L173e5a
.L173e4a:
	lea rdi, [rip + aSafeKeypad]
	jmp .L173e5a
.L173e53:
	lea rdi, [rip + aPickup]
.L173e5a:
	call translate_text
.L173e5f:
	test rax, rax
	je .L173e87
	lea rsi, [rbx + 80]
	lea rcx, [rbx + 40]
	test r12b, 28
	mov rdi, rbx
	mov rdx, rax
	cmove rsi, rcx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp copy_utf8_string
.L173e87:
	test r14, r14
	je .L173e93
	mov dword ptr [r14], 1
.L173e93:
	lea rdi, [rip + aProp]
	lea r14, [rbx + 40]
	call translate_text
	mov rdi, rbx
	mov rsi, r14
	mov rdx, rax
	call copy_utf8_string
	mov rcx, qword ptr [rip + listed_object_records]
	mov rdi, rax
	mov rsi, qword ptr [rcx + r15 + 16]
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp write_hex_hash
	.size write_spooner_prop_name, . - write_spooner_prop_name
.endif

// Unsure: releases and deletes one of the stored entities.
.ifndef FROM_C_delete_preview_object
	.section .text.delete_preview_object,"ax",@progbits
	.globl delete_preview_object
	.type delete_preview_object,@function
delete_preview_object:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movsxd rax, edi
	lea rbx, [rip + preview_object_handles]
	shl rax, 4
	add rbx, rax
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L18daa2
	push 4
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_DETACH_ENTITY
	mov rsi, rbx
	mov r8, rcx
	xor r9d, r9d
	call call_native_int
.L18daa2:
	mov rdi, rbx
	call remove_from_spawned_list
	push 4
	pop rsi
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp delete_tracked_entity
	.size delete_preview_object, . - delete_preview_object
.endif

// Unsure: places a spawn at a distance ahead of the player, snapped to the ground height.
.ifndef FROM_C_spawn_item_ahead_on_ground
	.section .text.spawn_item_ahead_on_ground,"ax",@progbits
	.globl spawn_item_ahead_on_ground
	.type spawn_item_ahead_on_ground,@function
spawn_item_ahead_on_ground:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov r15, rdi
	mov edi, GAME_E0DBCB0
	mov r12, rcx
	mov rbx, rdx
	vmovss dword ptr [rbp - 40], xmm1
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov r14d, esi
	call read_game_global_pointer
	test rax, rax
	je .L18f1f0
	vmovsd xmm2, qword ptr [rax + 80]
	vbroadcastss xmm0, dword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [r12]
	lea rdi, [rbp - 44]
	vfmadd213ps xmm0, xmm2, xmm1
	vmovaps xmmword ptr [rbp - 64], xmm2
	vmovlps qword ptr [rbp - 80], xmm0
	vmovss xmm1, dword ptr [r12 + 8]
	vaddss xmm2, xmm1, dword ptr [rip + int_24014c]
	vmovss dword ptr [rbp - 36], xmm1
	vmovshdup xmm1, xmm0
	call get_ground_height_at
	cmp eax, 2
	je .L18f1f4
	vmovss xmm0, dword ptr [rbp - 36]
	vaddss xmm0, xmm0, dword ptr [rip + int_24084c]
	jmp .L18f201
.L18f1f0:
	xor eax, eax
	jmp .L18f23d
.L18f1f4:
	vmovss xmm0, dword ptr [rbp - 44]
	vaddss xmm0, xmm0, dword ptr [rip + int_2407e0]
.L18f201:
	vaddss xmm0, xmm0, dword ptr [rbp - 40]
	lea r12, [rbp - 80]
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vmovss dword ptr [r12 + 8], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm1, xmm0
	vmovshdup xmm1, xmm1
	call atan2_approx
	mov rdi, r15
	mov esi, r14d
	mov rdx, r12
	mov rcx, rbx
	call request_job_model_spawn
.L18f23d:
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size spawn_item_ahead_on_ground, . - spawn_item_ahead_on_ground
.endif

// Applies one of 14 on/off entity properties such as collision, freeze or velocity.
.ifndef FROM_C_apply_entity_option_toggle
	.section .text.apply_entity_option_toggle,"ax",@progbits
	.globl apply_entity_option_toggle
	.type apply_entity_option_toggle,@function
apply_entity_option_toggle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	dec edi
	cmp edi, 13
	ja .L19092c
	lea rax, [rip + jpt_190768]
	mov r13d, edx
	mov rbx, rsi
	movsxd rcx, dword ptr [rax + 4*rdi]
	add rcx, rax
	jmp rcx
	test r13d, r13d
	je .L190787
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L190787:
	xor ecx, ecx
	test r13d, r13d
	setne cl
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	jmp .L190984
	xor ecx, ecx
	test r13d, r13d
	setne cl
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_HAS_MUTED_SIRENS
	jmp .L190984
	test r13d, r13d
	je .L1909a0
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_ON_FIRE
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L19092c
	push 5
	pop rdx
	mov edi, NATIVE_START_ENTITY_FIRE
	mov ecx, 1065353216
	jmp .L190984
	xor r14d, r14d
	lea r12, [rip + spooner_data_27d710]
	push 5
	pop r15
.L1907fa:
	cmp r14, 12
	je .L190820
	mov ecx, dword ptr [r14 + r12]
	mov edi, NATIVE_CLEAR_NAMED_VEHICLE_CONTROL_INPUT
	mov rsi, rbx
	mov edx, r15d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	add r14, 4
	jmp .L1907fa
.L190820:
	lea r14d, [r13 - 1]
	xor r15d, r15d
	mov qword ptr [rbp - 48], r13
.L19082b:
	cmp r15, 2
	je .L19092c
	cmp r13d, 1
	sete al
	test r15, r15
	sete r12b
	xor r13d, r13d
	and r12b, al
.L190849:
	cmp r13d, 3
	je .L19089e
	xor eax, eax
	cmp r14d, r13d
	sete al
	cmp r15, rax
	setne al
	or al, r12b
	jne .L190899
	test r13d, r13d
	je .L190880
	xor ecx, ecx
	cmp r13d, 1
	mov edi, NATIVE_SET_VEHICLE_INDICATOR_LIGHTS
	mov rsi, rbx
	sete cl
	push 4
	pop rdx
	mov r8, r15
	jmp .L190891
.L190880:
	mov edi, NATIVE_SET_VEHICLE_HEADLIGHT_SHADOWS
	mov rsi, rbx
	push 3
	pop rdx
	mov rcx, r15
	xor r8d, r8d
.L190891:
	xor r9d, r9d
	call call_native_int
.L190899:
	inc r13d
	jmp .L190849
.L19089e:
	mov r13, qword ptr [rbp - 48]
	inc r15
	jmp .L19082b
	xor r15d, r15d
	xor ecx, ecx
	test r13d, r13d
	sete cl
	setne r15b
	push 3
	pop r14
	mov edi, NATIVE_SET_VEHICLE_CAN_BE_VISIBLY_DAMAGED
	mov rsi, rbx
	mov edx, r14d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_SET_VEHICLE_STRONG
	mov rsi, rbx
	mov edx, r14d
	mov rcx, r15
	jmp .L190987
	xor r15d, r15d
	test r13d, r13d
	setne r15b
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_KEEP_ENGINE_ON_WHEN_ABANDONED
	mov rsi, rbx
	mov rcx, r15
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	add r15d, r15d
	mov rdi, rbx
	mov esi, r15d
	call set_ped_movement_override
	test r13d, r13d
	je .L19092c
	push 5
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_VEHICLE_ENGINE_ON
	mov rsi, rbx
	mov r8, rcx
	jmp .L19098a
.L19092c:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	test r13d, r13d
	je .L1909aa
	push 5
	pop rcx
	mov eax, r13d
	cdq
	idiv ecx
	lea rcx, [rip + spooner_data_27d70a]
	movsxd rax, edx
	movzx eax, byte ptr [rax + rcx]
	push 100
	pop rcx
	mov edx, ecx
	sub edx, eax
	imul eax, edx, 255
	cdq
	idiv ecx
	movsxd rcx, eax
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_ALPHA
	jmp .L190984
	xor ecx, ecx
	test r13d, r13d
	setne cl
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_SPECIAL_LIGHTS
.L190984:
	mov rsi, rbx
.L190987:
	xor r8d, r8d
.L19098a:
	xor r9d, r9d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp call_native_int
.L1909a0:
	push 4
	pop rdx
	mov edi, NATIVE_STOP_ENTITY_FIRE
	jmp .L1909b2
.L1909aa:
	push 2
	pop rdx
	mov edi, NATIVE_RESET_ENTITY_ALPHA
.L1909b2:
	mov rsi, rbx
	xor ecx, ecx
	jmp .L190987
	.size apply_entity_option_toggle, . - apply_entity_option_toggle
.endif

// Attaches one stored entity to another with a scaled offset and disables its collision.
.ifndef FROM_C_attach_carried_entity
	.section .text.attach_carried_entity,"ax",@progbits
	.globl attach_carried_entity
	.type attach_carried_entity,@function
attach_carried_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 144
	mov r15d, dword ptr [rip + carry_attach_mode]
	lea rdi, [rip + gun_held_entities]
	mov dword ptr [rip + int_2f4bd4], r15d
	call get_entity_from_handle
	lea rdi, [rip + data_2f4bc0]
	mov rbx, rax
	call get_entity_from_handle
	test rbx, rbx
	sete cl
	test rax, rax
	sete dl
	or dl, cl
	cmp rbx, rax
	sete al
	xor r14d, r14d
	or al, dl
	jne .L196aa3
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	cmp rbx, rax
	je .L196aa3
	vcvtsi2ss xmm0, xmm15, r15d
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	vmovups ymm1, ymmword ptr [rip + gun_held_entities]
	vmovups ymmword ptr [rbp - 144], ymm1
	or qword ptr [rbp - 112], -1
	push 40
	pop rax
.L196a02:
	and qword ptr [rbp + rax - 144], 0
	add rax, 8
	cmp rax, 112
	jne .L196a02
	lea r14, [rbp - 144]
	vxorps xmm1, xmm1, xmm1
	lea rbx, [rbp - 176]
	lea r15, [rip + gun_held_entities]
	and qword ptr [r14 + 40], 0
	vmovss dword ptr [r14 + 48], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx], ymm1
	vmovups xmmword ptr [r14 + 52], xmm0
	and dword ptr [r14 + 68], 0
	mov qword ptr [r14 + 104], 2
	push 4
	pop rdx
	push 1
	pop r12
	mov edi, NATIVE_DETACH_ENTITY
	mov rsi, r15
	mov rcx, r12
	mov r8, r12
	xor r9d, r9d
	vzeroupper
	call call_native_int
	push 5
	pop rdx
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, r15
	xor ecx, ecx
	mov r8, r12
	xor r9d, r9d
	call call_native_int
	push 14
	pop rdx
	mov edi, NATIVE_ATTACH_ENTITY_TO_ENTITY
	mov rsi, r14
	mov rcx, rbx
	call call_native_guarded
	push 1
	pop r14
.L196aa3:
	mov eax, r14d
	add rsp, 144
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size attach_carried_entity, . - attach_carried_entity
.endif

// Lists the filled entries of the recent spawn rings.
.ifndef FROM_C_collect_spawned_history
	.section .text.collect_spawned_history,"ax",@progbits
	.globl collect_spawned_history
	.type collect_spawned_history,@function
collect_spawned_history:
	mov edx, dword ptr [rip + spooner_slot_cursor]
	xor ecx, ecx
	push -1
	pop rsi
	mov rdi, qword ptr [rip + spawned_entity_handles]
	lea rax, [rip + spawned_history_entries]
.L1b559f:
	cmp esi, -33
	je .L1b55d3
	lea r8d, [rdx + rsi]
	and r8d, 31
	mov r9d, r8d
	shl r9d, 4
	mov r10, qword ptr [rdi + r9 + 8]
	or r10, qword ptr [rdi + r9]
	je .L1b55cf
	movsxd r9, ecx
	lea ecx, [r9 + 1]
	mov byte ptr [rax + 2*r9], 1
	mov byte ptr [rax + 2*r9 + 1], r8b
.L1b55cf:
	dec esi
	jmp .L1b559f
.L1b55d3:
	mov edx, dword ptr [rip + scale_target_ring_position]
	push -1
	pop rsi
	mov rdi, qword ptr [rip + bodyguard_handles]
.L1b55e3:
	cmp esi, -33
	je .L1b5617
	lea r8d, [rdx + rsi]
	and r8d, 31
	mov r9d, r8d
	shl r9d, 4
	mov r10, qword ptr [rdi + r9 + 8]
	or r10, qword ptr [rdi + r9]
	je .L1b5613
	movsxd r9, ecx
	lea ecx, [r9 + 1]
	mov byte ptr [rax + 2*r9], 2
	mov byte ptr [rax + 2*r9 + 1], r8b
.L1b5613:
	dec esi
	jmp .L1b55e3
.L1b5617:
	lea rdx, [rip + spooner_data_2e2be8]
	xor esi, esi
.L1b5620:
	cmp rsi, 8
	je .L1b5647
	mov rdi, qword ptr [rdx]
	or rdi, qword ptr [rdx - 8]
	je .L1b563e
	movsxd rdi, ecx
	lea ecx, [rdi + 1]
	mov byte ptr [rax + 2*rdi], 3
	mov byte ptr [rax + 2*rdi + 1], sil
.L1b563e:
	inc rsi
	add rdx, 24
	jmp .L1b5620
.L1b5647:
	push -1
	pop rdx
	mov esi, dword ptr [rip + int_2ed2e8]
	lea rdi, [rip + spawned_ped_handles]
.L1b5657:
	cmp edx, -9
	je .L1b568b
	lea r8d, [rsi + rdx]
	and r8d, 7
	mov r9d, r8d
	shl r9d, 4
	mov r10, qword ptr [r9 + rdi + 8]
	or r10, qword ptr [r9 + rdi]
	je .L1b5687
	movsxd r9, ecx
	lea ecx, [r9 + 1]
	mov byte ptr [rax + 2*r9], 4
	mov byte ptr [rax + 2*r9 + 1], r8b
.L1b5687:
	dec edx
	jmp .L1b5657
.L1b568b:
	mov dword ptr [rip + spawned_history_count], ecx
	ret
	.size collect_spawned_history, . - collect_spawned_history
.endif

// Writes the label of a recently spawned prop, ped, bag or vehicle.
.ifndef FROM_C_format_spawned_entry_label
	.section .text.format_spawned_entry_label,"ax",@progbits
	.globl format_spawned_entry_label
	.type format_spawned_entry_label,@function
format_spawned_entry_label:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, edx
	mov rbx, rdi
	cmp esi, 3
	je .L1b7cd1
	cmp esi, 2
	je .L1b7c82
	cmp esi, 1
	jne .L1b7d02
	lea rdi, [rip + aProp_0]
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call append_string
	movsxd rcx, r14d
	mov rdx, qword ptr [rip + spooner_catalog_items]
	lea rsi, [rip + data_25e0d0]
	imul rcx, rcx, 40
	cmp byte ptr [rdx + rcx], 0
	lea rdi, [rdx + rcx]
	cmovne rsi, rdi
	mov rdi, rax
	jmp .L1b7cc2
.L1b7c82:
	movsxd rdx, r14d
	lea rax, [rip + spawned_ped_slot_ids]
	movsx r14d, word ptr [rax + 2*rdx]
	test r14d, r14d
	js .L1b7d23
	lea rdi, [rip + aPed_0]
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call append_string
	mov edi, r14d
	mov rbx, rax
	call get_catalog_entry_name
	mov rdi, rbx
	mov rsi, rax
.L1b7cc2:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp append_string
.L1b7cd1:
	lea rdi, [rip + aStashBag_0]
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call append_string
	movsxd rcx, r14d
	lea rdx, [rip + tracked_spawn_slots]
	mov rdi, rax
	imul rcx, rcx, 24
	mov esi, dword ptr [rcx + rdx + 16]
	jmp .L1b7dab
.L1b7d02:
	movsxd rax, r14d
	lea rdi, [rip + spawned_ped_handles]
	shl rax, 4
	add rdi, rax
	call get_entity_from_handle
	test rax, rax
	je .L1b7d42
	mov r15, qword ptr [rax + 32]
	jmp .L1b7d45
.L1b7d23:
	shl rdx, 4
	add rdx, qword ptr [rip + bodyguard_handles]
	mov rdi, rbx
	xor esi, esi
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp build_ped_display_name
.L1b7d42:
	xor r15d, r15d
.L1b7d45:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L1b7d8b
	mov rax, qword ptr [r15 + 96]
	test rax, rax
	je .L1b7d8b
	xor ecx, ecx
	lea rdx, [rip + data_2668f0]
	lea r15, [rip + data_26eb50]
.L1b7d6a:
	cmp rcx, 5232
	je .L1b7d8b
	cmp qword ptr [rcx + rdx], rax
	jne .L1b7d85
	movzx esi, word ptr [rcx + rdx + 14]
	cmp byte ptr [rsi + r15], 0
	jne .L1b7dba
.L1b7d85:
	add rcx, 16
	jmp .L1b7d6a
.L1b7d8b:
	lea rdi, [rip + aVehicle]
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call append_string
	inc r14d
	mov rdi, rax
	mov esi, r14d
.L1b7dab:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp append_number
.L1b7dba:
	lea rdi, [rip + aVehicle_0]
	add r15, rsi
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call append_string
	mov rdi, rax
	mov rsi, r15
	jmp .L1b7cc2
	.size format_spawned_entry_label, . - format_spawned_entry_label
.endif

// Loads the next entries of a saved map or spawn file and reports results.
.ifndef FROM_C_load_spawn_file_step
	.section .text.load_spawn_file_step,"ax",@progbits
	.globl load_spawn_file_step
	.type load_spawn_file_step,@function
load_spawn_file_step:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov r11, qword ptr [rip + spawn_file_list_data]
	movzx r15d, word ptr [r11 + 96]
	mov r14d, esi
	mov ebx, edi
	lea r12, [r11 + 104]
	mov qword ptr [rbp - 48], r11
	movzx r13d, r15w
	cmp edi, 1
	jne .L1bfc88
	mov rdi, qword ptr [r11 + 80]
	call is_model_allowed
	test eax, eax
	je .L1bfe35
	lea rdi, [rip + aModelUnavailab]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	xor r13d, r13d
	jmp .L1c01de
.L1bfc88:
	cmp ebx, 2
	mov qword ptr [rbp - 72], r14
	mov qword ptr [rbp - 80], r13
	sete al
	cmp r15w, 251
	setb cl
	and cl, al
	cmp cl, 1
	jne .L1bfd0d
	mov r14, qword ptr [r11 + 80]
	mov rdi, r14
	call find_vehicle_table_index
	xor r13d, r13d
	test eax, eax
	js .L1bfebb
	cmp dword ptr [rip + is_garage_spawn_pending], 0
	jne .L1bfebb
	mov rax, qword ptr [rip + garage_file_io_request]
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 80]
	mov qword ptr [rax], r14
	mov word ptr [rax + 8], r15w
	mov r14, qword ptr [rbp - 72]
	mov r15b, 1
	movzx edx, byte ptr [rcx + 98]
	xor ecx, ecx
	cmp dl, 11
	cmovae edx, ecx
	mov byte ptr [rax + 10], dl
.L1bfcf7:
	cmp rsi, rcx
	je .L1bff12
	mov edx, dword ptr [r12 + 8*rcx]
	mov dword ptr [rax + 4*rcx + 16], edx
	inc rcx
	jmp .L1bfcf7
.L1bfd0d:
	cmp ebx, 4
	jb .L1bfec4
	mov rcx, qword ptr [rip + spawn_queue_state]
	lea rax, [r11 + 19752]
	mov edx, dword ptr [rip + is_garage_spawn_pending]
	mov qword ptr [rbp - 64], rax
	xor eax, eax
	or edx, dword ptr [rcx]
	jne .L1bfd43
	mov rdi, qword ptr [rbp - 64]
	mov esi, ebx
	call validate_saved_attachment_tree
	mov r11, qword ptr [rbp - 48]
.L1bfd43:
	mov edx, dword ptr [r11 + 19752]
	lea r13, [r11 + 19784]
	lea rcx, [r11 + 19851]
	xor esi, esi
.L1bfd5a:
	test eax, eax
	je .L1bff38
	cmp rdx, rsi
	je .L1bff5e
	mov dil, byte ptr [rcx - 5]
	xor eax, eax
	lea r8d, [rdi - 1]
	cmp r8b, 2
	ja .L1bfe10
	mov r8b, byte ptr [rcx - 1]
	movsx r8d, r8b
	cmp r8b, -3
	setl r9b
	cmp edx, r8d
	setle r10b
	or r10b, r9b
	cmp rsi, r8
	sete r8b
	or r8b, r10b
	jne .L1bfe10
	movzx r8d, word ptr [rcx - 7]
	movzx r9d, word ptr [rcx - 9]
	add r9d, r8d
	cmp r9d, 2048
	ja .L1bfe10
	cmp byte ptr [rcx - 3], 5
	ja .L1bfe10
	mov r9d, dword ptr [rcx - 11]
	add r9d, -10
	cmp r9w, 990
	ja .L1bfe10
	movzx eax, byte ptr [rcx]
	cmp dil, 1
	jne .L1bfded
	mov edi, eax
	mov r9d, r8d
	add edi, eax
	and edi, 2
	sub r9d, edi
	jae .L1bfe02
.L1bfde9:
	xor edi, edi
	jmp .L1bfe0c
.L1bfded:
	cmp r8w, 251
	setb r8b
	test al, al
	sete dil
	and dil, r8b
	jmp .L1bfe0c
.L1bfe02:
	jne .L1bfe1c
.L1bfe04:
	not al
	test al, 12
	setne dil
.L1bfe0c:
	movzx eax, dil
.L1bfe10:
	inc rsi
	add rcx, 96
	jmp .L1bfd5a
.L1bfe1c:
	cmp r9d, 3
	jb .L1bfde9
	xor edi, edi
	test r8b, 1
	je .L1bfe0c
	cmp r9d, 511
	jbe .L1bfe04
	jmp .L1bfe0c
.L1bfe35:
	mov qword ptr [rbp - 80], r13
	lea eax, [r15 - 1]
	xor r13d, r13d
	cmp ax, 254
	ja .L1bff29
	cmp dword ptr [rip + data_2d152c], 0
	mov r11, qword ptr [rbp - 48]
	jne .L1bfead
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .L1bfead
	cmp dword ptr [rip + model_change_stage], 0
	jne .L1bfead
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .L1bfead
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .L1bfead
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	jne .L1bfead
	cmp dword ptr [rip + soft_swap_wait_stage], 0
	jne .L1bfead
	mov eax, dword ptr [rip + outfit_request_countdown]
	or eax, dword ptr [rip + outfit_apply_stage]
	jne .L1bfead
	mov eax, dword ptr [rip + outfit_file_request]
	or eax, dword ptr [rip + menu_command_code]
	je .L1c060e
.L1bfead:
	test r14d, r14d
	je .L1c007d
.L1bfeb6:
	xor r12d, r12d
	jmp .L1bff30
.L1bfebb:
	xor r12d, r12d
.L1bfebe:
	mov r14, qword ptr [rbp - 72]
	jmp .L1bff2c
.L1bfec4:
	cmp ebx, 3
	sete al
	cmp r15w, 4097
	mov r15b, 1
	setb cl
	xor r13d, r13d
	and cl, al
	cmp cl, 1
	jne .L1c0171
	mov ecx, dword ptr [r11 + 100]
	mov rax, qword ptr [rbp - 80]
	sub eax, ecx
	mov dword ptr [rbp - 92], ecx
	jb .L1c0171
	test r14d, r14d
	je .L1c0339
	cmp dword ptr [rip + outfit_file_request], 0
	jne .L1c0171
	jmp .L1c034a
.L1bff12:
	push 10
	pop rdi
	call request_garage_car_spawn
	mov r11, qword ptr [rbp - 48]
	mov r12d, eax
	xor r13d, r13d
	jmp .L1c0174
.L1bff29:
	xor r12d, r12d
.L1bff2c:
	mov r11, qword ptr [rbp - 48]
.L1bff30:
	mov r15b, 1
	jmp .L1c0174
.L1bff38:
	mov ecx, dword ptr [r11 + 19760]
	lea rdi, [rip + aSxLoadKindDDEn]
	mov esi, ebx
	xor r8d, r8d
	xor eax, eax
	xor r13d, r13d
	call write_log_line
	mov r11, qword ptr [rbp - 48]
	jmp .L1c016e
.L1bff5e:
	mov ecx, dword ptr [r11 + 19760]
	xor r15d, r15d
	lea rdi, [rip + aSxLoadKindDDEn]
	push 1
	pop r8
	mov esi, ebx
	xor eax, eax
	mov dword ptr [rbp - 52], ebx
	call write_log_line
	mov r14, qword ptr [rip + spawn_queue_state]
	xor r12d, r12d
	mov ecx, 1960
	xor eax, eax
	mov rdi, r14
	rep stosb byte ptr es:[rdi], al
.L1bff95:
	mov rax, qword ptr [rbp - 64]
	movsxd rax, dword ptr [rax]
	cmp r15, rax
	jge .L1bffe8
	mov eax, r15d
.L1bffa4:
	test eax, eax
	js .L1bffc5
	mov eax, eax
	imul rbx, rax, 96
	mov rdi, qword ptr [r13 + rbx]
	call is_model_allowed
	test eax, eax
	jne .L1bffd5
	add rbx, r13
	movsx eax, byte ptr [rbx + 66]
	jmp .L1bffa4
.L1bffc5:
	xor eax, eax
	cmp byte ptr [r14 + r15 + 1192], 0
	sete al
	jmp .L1bffe0
.L1bffd5:
	mov byte ptr [r14 + r15 + 1192], 3
	xor eax, eax
.L1bffe0:
	add r12d, eax
	inc r15
	jmp .L1bff95
.L1bffe8:
	test r12d, r12d
	je .L1c014c
	cmp dword ptr [rbp - 52], 4
	jne .L1c01f3
	mov rax, qword ptr [rip + spawn_file_list_data]
	mov r11, qword ptr [rbp - 48]
	xor ecx, ecx
	add rax, 16
	push 1
	pop r12
.L1c0010:
	lea rdx, [rcx + 1264]
	cmp rdx, 11376
	je .L1c0365
	mov esi, dword ptr [r14 + rcx + 1960]
	mov rcx, rdx
	test esi, esi
	jne .L1c0010
	lea rcx, [r14 + rdx + 696]
	and dword ptr [rcx + 36], 0
	vmovups ymm0, ymmword ptr [rax]
	vmovups ymmword ptr [rcx + 4], ymm0
	mov byte ptr [rcx + 35], 0
	mov eax, dword ptr [r14 + 12072]
	lea edx, [rax + 1]
	cmp eax, 2147483647
	push 1
	pop rax
	cmovne eax, edx
	mov dword ptr [r14 + 12072], eax
	mov dword ptr [rcx], eax
	mov r14, qword ptr [rip + spawn_queue_state]
	mov qword ptr [r14 + 1288], rcx
	jmp .L1c01fb
.L1c007d:
	cmp dword ptr [rip + is_menu_open], 0
	je .L1bfeb6
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 245
	jne .L1bfeb6
	cmp dword ptr [rip + spawn_file_page_id], 0
	jne .L1bfeb6
	mov eax, dword ptr [rip + spawn_file_state]
	cmp eax, 1
	jne .L1bfeb6
	mov eax, dword ptr [rip + spawn_file_menu_generation]
	cmp eax, dword ptr [rip + menu_page_open_count]
	jne .L1bfeb6
	lea rdi, [rbp - 112]
	lea rsi, [rbp - 160]
	call get_player_position
	mov r11, qword ptr [rbp - 48]
	test eax, eax
	je .L1bfeb6
	lea rsi, [rip + spawn_file_tracked_entity]
	lea rdi, [rbp - 112]
	call are_handles_equal_1bfc0d
	mov r11, qword ptr [rbp - 48]
	test eax, eax
	je .L1bfeb6
	cmp byte ptr [rip + spooner_data_2fff1d], 0
	jne .L1bfeb6
	mov eax, dword ptr [rip + spawn_file_load_step]
	mov dword ptr [rip + spooner_int_2fff00], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	vmovdqa xmm0, xmmword ptr [rbp - 112]
	mov dword ptr [rip + spawn_file_loaded_at], eax
	vmovdqu xmmword ptr [rip + spawn_file_loaded_entity], xmm0
	and dword ptr [rip + spawn_file_loaded_page], 0
	mov word ptr [rip + spawn_file_load_flags], 257
	push 2
	pop r13
	jmp .L1c01de
.L1c014c:
	lea rdi, [rip + aModelUnavailab]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov ebx, dword ptr [rbp - 52]
	mov r14, qword ptr [rbp - 72]
	mov r11, qword ptr [rbp - 48]
	xor r13d, r13d
.L1c016e:
	mov r15b, 1
.L1c0171:
	xor r12d, r12d
.L1c0174:
	mov rcx, qword ptr [r11 + 80]
	mov r9d, dword ptr [r11 + 100]
	lea rdi, [rip + aCxmlLoadKindDM]
	mov esi, ebx
	mov edx, r14d
	xor eax, eax
	mov r8, qword ptr [rbp - 80]
	mov dword ptr [rsp], r12d
	vzeroupper
	call write_log_line
	xor ebx, 3
	or ebx, r14d
	setne al
	or ebx, r12d
	jne .L1c01bb
	mov rcx, qword ptr [rip + saved_list_header]
	cmp dword ptr [rcx + 4], 0
	jne .L1c01bb
	mov dword ptr [rcx], 0
.L1c01bb:
	and al, r15b
	cmp al, 1
	jne .L1c01d8
	test r12d, r12d
	je .L1c01d1
	push 3
	pop rdi
	call play_ui_sound
	jmp .L1c01d8
.L1c01d1:
	xor edi, edi
	call show_refusal_message
.L1c01d8:
	inc dword ptr [rip + game_native_call_count]
.L1c01de:
	mov eax, r13d
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1c01f3:
	mov r11, qword ptr [rbp - 48]
	push 1
	pop r12
.L1c01fb:
	mov ebx, dword ptr [rbp - 52]
	mov dword ptr [r14], 1
	vpcmpeqd xmm1, xmm1, xmm1
	vmovd xmm0, ebx
	vpblendd xmm0, xmm1, xmm0, 1
	vpinsrd xmm0, xmm0, dword ptr [rip + menu_frame_counter], 3
	vmovdqu xmmword ptr [r14 + 4], xmm0
	cmp ebx, 4
	jne .L1c032d
	vmovss xmm1, dword ptr [r11 + 19768]
	vmovss xmm2, dword ptr [r11 + 19772]
	vpxor xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jne .L1c0256
	jp .L1c0256
	vucomiss xmm2, xmm0
	jne .L1c0256
	jnp .L1c032d
.L1c0256:
	lea rdi, [rbp - 112]
	lea rsi, [rbp - 132]
	vmovss dword ptr [rbp - 64], xmm1
	vmovss dword ptr [rbp - 88], xmm2
	vzeroupper
	call get_player_position
	vmovss xmm3, dword ptr [rbp - 88]
	vmovss xmm2, dword ptr [rbp - 64]
	mov r11, qword ptr [rbp - 48]
	test eax, eax
	je .L1c032d
	vmovss xmm1, dword ptr [rbp - 128]
	vmovss xmm0, dword ptr [rbp - 132]
	vsubss xmm1, xmm1, xmm3
	vsubss xmm0, xmm0, xmm2
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_240730]
	jbe .L1c032d
	lea r14, [rbp - 160]
	lea rdi, [rbp - 112]
	mov rsi, r14
	call get_vehicle_or_self_entity
	mov rdi, r14
	call record_trailer_chain
	mov rax, qword ptr [rbp - 48]
	vmovss xmm3, dword ptr [rip + int_2408bc]
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 88]
	mov rdi, r14
	vmovss xmm2, dword ptr [rax + 19776]
	call set_entity_position
	mov rax, qword ptr [rbp - 48]
	vmovss xmm2, dword ptr [rax + 19776]
	push 1
	pop rsi
	vmovd xmm0, dword ptr [rbp - 64]
	vmovd xmm1, dword ptr [rbp - 88]
	mov ebx, dword ptr [rbp - 52]
	mov rdi, r14
	call move_entity_with_trailers
	mov r11, qword ptr [rbp - 48]
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rcx, qword ptr [rip + spawn_queue_state]
	add eax, 60
	mov dword ptr [rcx + 16], eax
.L1c032d:
	mov r14, qword ptr [rbp - 72]
.L1c0331:
	xor r13d, r13d
	jmp .L1bff30
.L1c0339:
	mov rcx, qword ptr [rip + saved_list_header]
	cmp dword ptr [rcx + 4], 0
	jne .L1c0171
.L1c034a:
	mov ecx, 256
	mov dword ptr [rbp - 52], ebx
	cmp eax, ecx
	cmovl ecx, eax
	cmp dword ptr [rbp - 92], 0
	je .L1c039a
	mov edx, dword ptr [rip + spooner_int_2fff40]
	jmp .L1c03d5
.L1c0365:
	mov rax, qword ptr [rip + spawn_queue_state]
	lea rdi, [rip + aUnloadASpooner]
	and qword ptr [rax + 1288], 0
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov r11, qword ptr [rbp - 48]
	xor r13d, r13d
	mov r15b, 1
	xor r12d, r12d
	jmp .L1c05c9
.L1c039a:
	lea rax, [r11 + 16]
	and dword ptr [rip + spooner_int_2fff44], 0
	and dword ptr [rip + spooner_int_2fff40], 0
	and dword ptr [rip + spawn_file_entry_state], 0
	xor edx, edx
	vmovdqu xmm0, xmmword ptr [rax]
	vmovdqu xmm1, xmmword ptr [rax + 15]
	vmovdqu xmmword ptr [rip + spawn_file_name], xmm0
	vmovdqu xmmword ptr [rip + spooner_data_2e1da3], xmm1
	mov byte ptr [rip + spooner_byte_2e1db3], 0
.L1c03d5:
	mov eax, ecx
	xor r13d, r13d
	mov r14d, edx
	mov ebx, edx
	mov r15d, edx
	mov dword ptr [rbp - 96], ecx
	sar eax, 31
	andn eax, eax, ecx
	mov qword ptr [rbp - 64], rax
.L1c03f1:
	cmp r13, qword ptr [rbp - 64]
	je .L1c0509
	mov rdi, qword ptr [r12 + 8*r13]
	call is_model_allowed
	test eax, eax
	je .L1c0411
	mov r11, qword ptr [rbp - 48]
	jmp .L1c0501
.L1c0411:
	mov rax, qword ptr [rip + local_player_slot_table]
	mov rcx, qword ptr [rip + saved_list_header]
	mov r11, qword ptr [rbp - 48]
	mov sil, 1
	xor edx, edx
	mov r15d, r14d
.L1c042b:
	test sil, 1
	je .L1c0476
	cmp rdx, 2492
	jae .L1c0476
	mov rsi, qword ptr [rax]
	mov rdi, qword ptr [r12 + 8*r13]
	cmp rsi, rdi
	jne .L1c0466
	cmp r15d, 4095
	jg .L1c0466
	lea r14d, [r15 + 1]
	movsxd r8, r15d
	mov r15d, r14d
	mov dword ptr [rip + spooner_int_2fff40], r14d
	mov word ptr [rcx + 2*r8 + 8], dx
.L1c0466:
	cmp rsi, rdi
	setne sil
	inc rdx
	add rax, 12
	jmp .L1c042b
.L1c0476:
	test sil, 1
	je .L1c0501
	cmp r14d, 4095
	jg .L1c04f7
	mov r15, qword ptr [r12 + 8*r13]
	test r15, r15
	je .L1c04f7
	cmp dword ptr [rip + spawn_file_entry_state], 511
	jg .L1c04f7
	mov edi, NATIVE_IS_MODEL_VALID
	mov rsi, r15
	call call_native_one_argument
	test eax, eax
	je .L1c04f3
	mov edi, NATIVE_IS_MODEL_A_PED
	mov rsi, r15
	call call_native_one_argument
	test eax, eax
	je .L1c04f3
	mov rax, qword ptr [rip + long_2e1db8]
	movsxd rcx, dword ptr [rip + spawn_file_entry_state]
	movsxd rdx, r14d
	inc r14d
	mov qword ptr [rax + 8*rcx], r15
	lea eax, [rcx + 1]
	mov rsi, qword ptr [rip + saved_list_header]
	mov dword ptr [rip + spawn_file_entry_state], eax
	lea eax, [rcx + 2492]
	mov word ptr [rsi + 2*rdx + 8], ax
.L1c04f3:
	mov r11, qword ptr [rbp - 48]
.L1c04f7:
	mov r15d, r14d
	mov dword ptr [rip + spooner_int_2fff40], r14d
.L1c0501:
	inc r13
	jmp .L1c03f1
.L1c0509:
	mov rax, qword ptr [rip + saved_list_header]
	mov ecx, dword ptr [rip + spooner_int_2fff44]
	mov r14, qword ptr [rbp - 72]
	mov qword ptr [rbp - 64], rax
	test r14d, r14d
	je .L1c0592
	mov rax, qword ptr [rip + local_player_slot_table]
	movsxd r13, ebx
	movsxd rdx, r15d
	mov ebx, ecx
	mov qword ptr [rbp - 88], rdx
	mov qword ptr [rbp - 120], rax
.L1c053a:
	cmp r13, qword ptr [rbp - 88]
	jge .L1c0590
	mov rax, qword ptr [rbp - 64]
	xor r14d, r14d
	movzx r12d, word ptr [rax + 2*r13 + 8]
	cmp r12, 2491
	ja .L1c057e
	imul rax, r12, 12
	mov rcx, qword ptr [rbp - 120]
	mov rdi, qword ptr [rcx + rax]
	call find_favorite_slot
	mov r11, qword ptr [rbp - 48]
	test eax, eax
	jns .L1c057e
	mov edi, r12d
	call toggle_favorite_entry
	mov r11, qword ptr [rbp - 48]
	mov r14d, eax
.L1c057e:
	add ebx, r14d
	mov r14, qword ptr [rbp - 72]
	inc r13
	mov dword ptr [rip + spooner_int_2fff44], ebx
	jmp .L1c053a
.L1c0590:
	mov ecx, ebx
.L1c0592:
	mov ebx, dword ptr [rbp - 96]
	add ebx, dword ptr [rbp - 92]
	mov rax, qword ptr [rbp - 80]
	test r14d, r14d
	jne .L1c05b8
	cmp ebx, eax
	jl .L1c05b8
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax], r15d
	push 1
	pop r12
	mov ebx, dword ptr [rbp - 52]
	jmp .L1c0331
.L1c05b8:
	push 1
	pop r12
	xor r14d, r14d
	cmp ebx, eax
	jge .L1c05d5
	xor r15d, r15d
	mov r13d, r12d
.L1c05c9:
	mov ebx, dword ptr [rbp - 52]
	mov r14, qword ptr [rbp - 72]
	jmp .L1c0174
.L1c05d5:
	test ecx, ecx
	je .L1c05e5
	call save_outfits_config
	mov r14d, dword ptr [rip + spooner_int_2fff44]
.L1c05e5:
	lea rdi, [rip + aAddedToMyFavor]
	call translate_text
	lea rdi, [rip + spawn_file_status_text]
	mov rsi, rax
	mov edx, r14d
	call set_spawn_status_text
	mov ebx, dword ptr [rbp - 52]
	xor r13d, r13d
	jmp .L1bfebe
.L1c060e:
	mov rax, qword ptr [r11 + 80]
	mov rdi, qword ptr [rip + captured_outfit_buffer]
	mov rsi, r12
	mov qword ptr [rdi], rax
	mov eax, dword ptr [r11 + 88]
	mov dword ptr [rdi + 12], eax
	mov rax, qword ptr [rbp - 80]
	mov word ptr [rdi + 10], r15w
	and word ptr [rdi + 8], 0
	add rdi, 16
	lea edx, [8*rax]
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xf2,0xf9,0xe3,0xff
.else
	.byte 0x67,0xe8,0xa5,0xf5,0xe3,0xff
.endif
	mov r11, qword ptr [rbp - 48]
	lea eax, [r14 + 16]
	mov dword ptr [rip + menu_command_code], eax
	push 1
	pop r12
	jmp .L1bff30
	.size load_spawn_file_step, . - load_spawn_file_step
.endif

// Unsure: calls a continuation when a load is flagged.
.ifndef FROM_C_poll_pending_map_load
	.section .text.poll_pending_map_load,"ax",@progbits
	.globl poll_pending_map_load
	.type poll_pending_map_load,@function
poll_pending_map_load:
	cmp dword ptr [rip + animation_request_state], 2
	jne .L1c06ae
	cmp dword ptr [rip + data_2e2d44], 0
	jne .L1c06ae
	cmp dword ptr [rip + paired_animation_index], 0
	jne .L1c06ae
	cmp dword ptr [rip + animation_run_stage], 0
	jne park_running_animations
.L1c06ae:
	ret
	.size poll_pending_map_load, . - poll_pending_map_load
.endif

// Checks a saved set of entries has valid parents and no cycles.
.ifndef FROM_C_validate_saved_attachment_tree
	.section .text.validate_saved_attachment_tree,"ax",@progbits
	.globl validate_saved_attachment_tree
	.type validate_saved_attachment_tree,@function
validate_saved_attachment_tree:
	mov ecx, dword ptr [rdi]
	lea eax, [rcx - 73]
	cmp eax, -72
	setb dl
	cmp esi, 6
	setae r8b
	xor eax, eax
	or r8b, dl
	jne .L1c06d9
	cmp esi, 5
	jne .L1c06da
	cmp byte ptr [rdi + 94], 2
	jne .L1c06d9
	cmp byte ptr [rdi + 98], -1
	je .L1c06da
.L1c06d9:
	ret
.L1c06da:
	push rbx
	and qword ptr [rsp - 16], 0
	vxorps xmm0, xmm0, xmm0
	lea rax, [rdi + 32]
	xor edx, edx
	vmovups ymmword ptr [rsp - 48], ymm0
	vmovups ymmword ptr [rsp - 80], ymm0
.L1c06f7:
	cmp rdx, rcx
	je .L1c07d5
	imul r9, rdx, 96
	movsx r8d, byte ptr [rax + r9 + 66]
	cmp r8d, -3
	jl .L1c07d5
	cmp ecx, r8d
	jle .L1c07d5
	movsxd r10, r8d
	test r8b, r8b
	jns .L1c0739
	cmp esi, 5
	jne .L1c0739
	test rdx, rdx
	je .L1c0739
	cmp r10b, -2
	jne .L1c07d5
.L1c0739:
	add r9, rax
	mov r11b, byte ptr [r9 + 68]
	cmp r11b, 2
	ja .L1c07d5
	test r11b, r11b
	jne .L1c0759
	cmp dword ptr [rdi + 4*rdx + 15136], 0
	je .L1c0760
.L1c0759:
	cmp byte ptr [r9 + 62], 1
	jne .L1c07d5
.L1c0760:
	movzx r11d, byte ptr [r9 + 63]
	test r11b, 96
	je .L1c077e
	test r8b, r8b
	js .L1c07d5
	mov ebx, r8d
	imul rbx, rbx, 96
	cmp byte ptr [rax + rbx + 62], 2
	jne .L1c07d5
.L1c077e:
	test r11b, 32
	je .L1c07a4
	test r11b, 80
	jne .L1c07d5
	cmp byte ptr [r9 + 62], 2
	jne .L1c07d5
	mov r9b, byte ptr [rsp + r10 - 80]
	lea r11d, [r9 + 1]
	mov byte ptr [rsp + r10 - 80], r11b
	test r9b, r9b
	jne .L1c07d5
.L1c07a4:
	xor r9d, r9d
.L1c07a7:
	test r8d, r8d
	js .L1c07cd
	mov r10d, r8d
	cmp rdx, r10
	je .L1c07d5
	cmp r8d, ecx
	jge .L1c07d5
	cmp r9d, ecx
	jae .L1c07d5
	imul r8, r10, 96
	inc r9d
	movsx r8d, byte ptr [rax + r8 + 66]
	jmp .L1c07a7
.L1c07cd:
	inc rdx
	jmp .L1c06f7
.L1c07d5:
	xor eax, eax
	cmp rdx, rcx
	setae al
	pop rbx
	vzeroupper
	ret
	.size validate_saved_attachment_tree, . - validate_saved_attachment_tree
.endif

// Appends an entity with its outfit and attachment data to the save list.
.ifndef FROM_C_add_entity_to_map_save
	.section .text.add_entity_to_map_save,"ax",@progbits
	.globl add_entity_to_map_save
	.type add_entity_to_map_save,@function
add_entity_to_map_save:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov r13d, ecx
	mov rcx, qword ptr [rip + spawn_file_list_data]
	push -1
	pop rax
	cmp dword ptr [rcx + 19752], 71
	mov qword ptr [rbp - 56], rcx
	ja .L1c1047
	mov ebx, edi
	mov rdi, rdx
	mov r15, r9
	mov r14, r8
	mov r12d, esi
	mov qword ptr [rbp - 64], rdx
	call get_entity_from_handle
	test rax, rax
	je .L1c1044
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rbp - 88], r15
	mov dword ptr [rbp - 72], r13d
	mov eax, dword ptr [rcx + 19752]
	imul rax, rax, 96
	lea r15, [rcx + rax + 19784]
	test ebx, ebx
	je .L1c090d
	mov r13, qword ptr [rbp - 64]
	mov edi, ebx
	mov esi, r12d
	xor ecx, ecx
	mov rdx, r13
	call get_spawned_entity_state
	mov r12, rax
	jmp .L1c0914
.L1c090d:
	mov r13, qword ptr [rbp - 64]
	xor r12d, r12d
.L1c0914:
	vxorps xmm0, xmm0, xmm0
	mov rdi, r13
	vmovups ymmword ptr [r15 + 64], ymm0
	vmovups ymmword ptr [r15 + 32], ymm0
	vmovups ymmword ptr [r15], ymm0
	vzeroupper
	call get_model_hash_by_handle
	mov r13d, dword ptr [rbp - 72]
	mov qword ptr [r15], rax
	mov byte ptr [r15 + 62], r13b
	mov word ptr [r15 + 56], 100
	mov byte ptr [r15 + 66], -1
	test r14, r14
	je .L1c096a
	xor eax, eax
.L1c0952:
	cmp rax, 23
	je .L1c096a
	mov cl, byte ptr [r14 + rax]
	test cl, cl
	je .L1c096a
	mov byte ptr [r15 + rax + 72], cl
	inc rax
	jmp .L1c0952
.L1c096a:
	lea rcx, [r15 + 8]
	push 1
	pop rdx
	mov r14, qword ptr [rbp - 64]
	mov edi, NATIVE_GET_ENTITY_COORDS
	mov rsi, r14
	call call_native_vector_result
	lea rsi, [r15 + 20]
	mov rdi, r14
	call get_entity_rotation_degrees
	test r12, r12
	je .L1c09e9
	cmp byte ptr [r12 + 58], 0
	lea rbx, [r15 + 63]
	setne al
	cmp byte ptr [r12 + 59], 0
	sete cl
	add cl, cl
	or cl, al
	cmp byte ptr [r12 + 60], 0
	sete al
	shl al, 2
	or al, cl
	cmp byte ptr [r12 + 61], 0
	setne cl
	shl cl, 3
	or cl, al
	mov byte ptr [r15 + 63], cl
	cmp r13d, 2
	je .L1c0a1b
	cmp r13d, 1
	jne .L1c09fa
	lea rdi, [r12 + 68]
	call get_guard_mode_value
	mov byte ptr [r15 + 68], al
	jmp .L1c0a32
.L1c09e9:
	cmp ebx, 1
	jne .L1c0a01
	cmp dword ptr [rip + is_placement_alternate_mode], 0
	setne al
	jmp .L1c0a03
.L1c09fa:
	xor ecx, ecx
	jmp .L1c0aa6
.L1c0a01:
	xor eax, eax
.L1c0a03:
	lea rbx, [r15 + 63]
	mov byte ptr [r15 + 63], al
	cmp r13d, 1
	je .L1c0a32
	cmp r13d, 2
	jne .L1c0acf
.L1c0a1b:
	mov rdi, r14
	call get_entity_from_handle
	mov rdi, rax
	call get_vehicle_scale_percent
	mov r9b, 1
	xor ecx, ecx
	jmp .L1c0aaf
.L1c0a32:
	mov rdi, r14
	call get_entity_from_handle
	mov rdi, rax
	call is_ped_safe_to_use
	test eax, eax
	je .L1c0a89
	push 3
	pop rdx
	mov edi, NATIVE_IS_PED_USING_ANY_SCENARIO
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L1c0a89
	push 2
	pop rdx
	mov edi, NATIVE_GET_SCENARIO_TYPE_OF_POINT_PED_IS_USING
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	cmp eax, 1820677559
	je .L1c0a89
	test eax, eax
	jne .L1c0e81
.L1c0a89:
	test r12, r12
	je .L1c0ad3
	mov rdx, qword ptr [rbp - 56]
	mov eax, dword ptr [r12 + 76]
	mov ecx, dword ptr [rdx + 19752]
	mov dword ptr [rdx + 4*rcx + 34888], eax
	mov cl, 1
.L1c0aa6:
	movsx eax, word ptr [r12 + 56]
	xor r9d, r9d
.L1c0aaf:
	lea edx, [rax - 10]
	cmp edx, 991
	push 100
	pop rdx
	cmovb edx, eax
	mov word ptr [r15 + 56], dx
	test r12, r12
	je .L1c0af1
	mov al, byte ptr [r12 + 65]
	jmp .L1c0af3
.L1c0acf:
	xor ecx, ecx
	jmp .L1c0ae7
.L1c0ad3:
	mov rcx, qword ptr [rbp - 56]
	mov eax, dword ptr [rcx + 19752]
	and dword ptr [rcx + 4*rax + 34888], 0
	mov cl, 1
.L1c0ae7:
	xor r9d, r9d
	mov word ptr [r15 + 56], 100
.L1c0af1:
	xor eax, eax
.L1c0af3:
	mov rdx, qword ptr [rbp - 56]
	mov byte ptr [r15 + 69], al
	vxorps xmm0, xmm0, xmm0
	mov rsi, qword ptr [rip + spawn_file_list_data]
	mov edi, dword ptr [rdx + 19752]
	shl rdi, 4
	vmovups xmmword ptr [rsi + rdi + 36328], xmm0
	mov rax, qword ptr [r14]
	mov qword ptr [rsi + rdi + 35176], rax
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rsi + rdi + 35184], rax
	test r12, r12
	je .L1c0beb
	movzx eax, byte ptr [r12 + 62]
	test eax, eax
	je .L1c0beb
	cmp eax, 1
	lea rdx, [rsi + rdi]
	lea rsi, [rsi + rdi + 36328]
	sete dil
	add dil, -3
	mov byte ptr [r15 + 66], dil
	xor edi, edi
	cmp eax, 4
	je .L1c0b6e
	cmp eax, 1
	jne .L1c0b7c
.L1c0b6e:
	movzx r8d, byte ptr [r12 + 63]
	cmp r8b, 6
	cmovb edi, r8d
.L1c0b7c:
	mov byte ptr [r15 + 64], dil
	cmp byte ptr [r12 + 64], 0
	setne dil
	shl dil, 4
	or dil, byte ptr [r15 + 63]
	mov byte ptr [r15 + 63], dil
	mov r8, qword ptr [r12 + 16]
	mov qword ptr [rsi], r8
	mov rsi, qword ptr [r12 + 24]
	mov qword ptr [rdx + 36336], rsi
	cmp eax, 3
	jne .L1c0bb6
	or dil, 64
	mov byte ptr [rbx], dil
.L1c0bb6:
	push -3
	pop rax
	vmovss xmm0, dword ptr [rip + int_240a00]
.L1c0bc1:
	test rax, rax
	je .L1c0beb
	vcvtsi2ss xmm1, xmm15, dword ptr [r12 + 4*rax + 44]
	vdivss xmm1, xmm1, xmm0
	vmovss dword ptr [r15 + 4*rax + 44], xmm1
	vcvtsi2ss xmm1, xmm15, dword ptr [r12 + 4*rax + 56]
	vmovss dword ptr [r15 + 4*rax + 56], xmm1
	inc rax
	jmp .L1c0bc1
.L1c0beb:
	test cl, cl
	je .L1c0fc0
	mov rax, qword ptr [rbp - 88]
	mov eax, dword ptr [rax]
	lea ecx, [rax + 2]
	cmp ecx, 2048
	ja .L1c0fc0
	mov rcx, qword ptr [rbp - 56]
	mov rdi, r14
	mov dword ptr [rbp - 100], r9d
	lea rax, [rcx + 4*rax + 26696]
	mov qword ptr [rbp - 72], rax
	call find_parked_animation_index
	mov dword ptr [rbp - 44], eax
	movsxd rbx, dword ptr [rip + animation_run_stage]
	mov r13, qword ptr [rip + animated_ped_handles]
	mov edx, dword ptr [rip + animation_request_state]
	mov ecx, dword ptr [rip + data_2e2d44]
	mov eax, dword ptr [rip + paired_animation_index]
	xor r12d, r12d
	xor r14d, r14d
.L1c0c4d:
	cmp edx, 2
	jne .L1c0d17
	test ecx, ecx
	jne .L1c0d17
	test eax, eax
	jne .L1c0d17
	cmp r14, rbx
	jge .L1c0d17
	test r12d, r12d
	jne .L1c0d17
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r13
	call are_handles_equal
	test eax, eax
	je .L1c0d01
	mov eax, dword ptr [rip + animation_primary_id]
	mov ecx, dword ptr [rip + playing_animation_key]
	test eax, eax
	cmove eax, ecx
	test r14, r14
	cmove eax, ecx
	mov rcx, qword ptr [rbp - 72]
	mov dword ptr [rcx], eax
	cmp dword ptr [rip + animation_primary_id], 0
	push 28
	pop rsi
	mov rax, rsi
	push 80
	pop rdx
	cmovne rax, rdx
	test r14, r14
	lea rdx, [rip + animation_request_state]
	cmove rax, rsi
	mov eax, dword ptr [rax + rdx]
	mov dword ptr [rcx + 4], eax
	xor eax, eax
	cmp dword ptr [rip + animation_loop_option], 0
	mov ecx, dword ptr [rip + animation_play_variant]
	mov edx, dword ptr [rip + animation_request_state]
	setne al
	cmp ecx, 1
	adc ecx, -1
	shl ecx, 2
	lea r12d, [rcx + 2*rax + 1]
	mov ecx, dword ptr [rip + data_2e2d44]
	mov eax, dword ptr [rip + paired_animation_index]
	jmp .L1c0d0b
.L1c0d01:
	xor eax, eax
	xor ecx, ecx
	push 2
	pop rdx
	xor r12d, r12d
.L1c0d0b:
	inc r14
	add r13, 16
	jmp .L1c0c4d
.L1c0d17:
	mov edx, dword ptr [rbp - 44]
	test r12d, r12d
	sete al
	test edx, edx
	setns cl
	test al, cl
	je .L1c0d5a
	mov rcx, qword ptr [rip + parked_animation_list]
	mov edx, edx
	mov rdi, qword ptr [rbp - 72]
	mov r14, qword ptr [rbp - 64]
	shl rdx, 6
	mov eax, dword ptr [rcx + rdx + 16]
	mov dword ptr [rdi], eax
	mov esi, dword ptr [rcx + rdx + 20]
	mov dword ptr [rdi + 4], esi
	movzx ecx, byte ptr [rcx + rdx + 59]
	and ecx, 7
	lea r12d, [rcx + rcx + 1]
	jmp .L1c0d69
.L1c0d5a:
	mov r14, qword ptr [rbp - 64]
	test r12d, r12d
	je .L1c0de1
	mov rax, qword ptr [rbp - 72]
	mov eax, dword ptr [rax]
.L1c0d69:
	xor edx, edx
	test eax, eax
	je .L1c0de3
	mov ecx, r12d
	mov esi, 0
	and ecx, 12
	cmp ecx, 12
	je .L1c0de5
	vmovups xmm0, xmmword ptr [r14]
	mov rdx, qword ptr [rbp - 72]
	lea rsi, [rbp - 144]
	mov eax, eax
	lea rbx, [rbp - 176]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rax
	vxorps xmm0, xmm0, xmm0
	mov eax, dword ptr [rdx + 4]
	vmovups ymmword ptr [rbx], ymm0
	mov qword ptr [rsi + 24], rax
	mov qword ptr [rsi + 32], 1
	push 5
	pop rdx
	mov edi, NATIVE_IS_ENTITY_PLAYING_ANIM
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [rbx]
	xor ecx, ecx
	and eax, 1
	test rax, rax
	lea esi, [rax + rax]
	cmove r12d, ecx
	mov edx, r12d
	jmp .L1c0de5
.L1c0de1:
	xor edx, edx
.L1c0de3:
	xor esi, esi
.L1c0de5:
	mov rax, qword ptr [r15]
	mov rdi, r14
	mov dword ptr [rbp - 96], edx
	mov dword ptr [rbp - 44], esi
	mov qword ptr [rbp - 80], rax
	mov rax, qword ptr [rbp - 88]
	mov eax, dword ptr [rax]
	add eax, esi
	mov dword ptr [rbp - 92], eax
	call get_entity_from_handle
	mov rbx, rax
	xor r13d, r13d
	test rax, rax
	je .L1c0e16
	mov r12, qword ptr [rbx + 32]
	jmp .L1c0e19
.L1c0e16:
	xor r12d, r12d
.L1c0e19:
	vxorps xmm0, xmm0, xmm0
	mov rdi, r12
	vmovups ymmword ptr [rbp - 144], ymm0
	vzeroupper
	call is_valid_pointer
	test eax, eax
	je .L1c0f9b
	mov rdi, rbx
	call is_ped_safe_to_use
	test eax, eax
	je .L1c0f9b
	mov rdi, r14
	mov dword ptr [rip + has_outfit_config_changed], 1
	call capture_ped_appearance
	and dword ptr [rip + has_outfit_config_changed], 0
	test eax, eax
	js .L1c0f9b
	mov ebx, eax
	mov rax, qword ptr [rip + ped_appearance_data]
	mov r13d, dword ptr [rax + 108]
	test r13d, r13d
	je .L1c0ea2
	mov r14, qword ptr [rax + 112]
	jmp .L1c0ea5
.L1c0e81:
	mov rdx, qword ptr [rbp - 56]
	mov ecx, dword ptr [rdx + 19752]
	mov dword ptr [rdx + 4*rcx + 34888], eax
	mov cl, 1
	test r12, r12
	jne .L1c0aa6
	jmp .L1c0ae7
.L1c0ea2:
	xor r14d, r14d
.L1c0ea5:
	mov rdi, qword ptr [rbp - 80]
	mov r12d, dword ptr [r12 + 104]
	mov eax, GAME_CODE_2EC0430
	xor esi, esi
	call rax
	test r14, r14
	je .L1c1059
	mov ecx, dword ptr [r14]
.L1c0ec3:
	mov dword ptr [rbp - 80], ecx
.L1c0ec6:
	cmp r13d, 1
	jne .L1c0ed8
	test eax, eax
	je .L1c0ed8
	xor r12d, r12d
	cmp dword ptr [r14], eax
	je .L1c0ee9
.L1c0ed8:
	mov rdi, qword ptr [rip + ped_appearance_data]
	mov esi, ebx
	call save_outfit_tag_maps
	mov r12d, eax
.L1c0ee9:
	mov eax, dword ptr [rip + captured_outfit_header]
	lea rsi, [rbp - 176]
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	lea rcx, [rbp - 144]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	call call_native_guarded
	lea eax, [r12 - 256]
	cmp eax, 4294967041
	jae .L1c0f2a
	mov r14, qword ptr [rbp - 64]
	test r12d, r12d
	jg .L1c0f84
	xor r13d, r13d
	jmp .L1c0f9b
.L1c0f2a:
	mov eax, 2048
	sub eax, dword ptr [rbp - 92]
	mov r14, qword ptr [rbp - 64]
	lea r13d, [r12 + r12]
	cmp r13d, eax
	jge .L1c0f84
	mov eax, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 72]
	mov ebx, dword ptr [rbp - 80]
	lea edx, [8*r12]
	or r13d, 1
	lea rdi, [rcx + 4*rax]
	mov dword ptr [rdi], ebx
	add rdi, 4
	mov rsi, qword ptr [rip + outfit_work_buffer]
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xcb,0xf0,0xe3,0xff
.else
	.byte 0x67,0xe8,0x7e,0xec,0xe3,0xff
.endif
	mov rsi, qword ptr [r14]
	mov edx, ebx
	lea rdi, [rip + aSxPedXWearsIts]
	mov ecx, r12d
	xor eax, eax
	call write_log_line
	jmp .L1c0f9b
.L1c0f84:
	mov rsi, qword ptr [r14]
	lea rdi, [rip + aSxPedXNoRoomFo]
	mov edx, r12d
	xor eax, eax
	xor r13d, r13d
	call write_log_line
.L1c0f9b:
	mov eax, dword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 88]
	add r13d, dword ptr [rbp - 44]
	mov r9d, dword ptr [rbp - 100]
	mov byte ptr [r15 + 67], al
	mov eax, dword ptr [rcx]
	mov word ptr [r15 + 58], ax
	mov word ptr [r15 + 60], r13w
	add r13d, eax
	mov dword ptr [rcx], r13d
.L1c0fc0:
	test r9b, r9b
	je .L1c102f
	push 10
	pop rsi
	mov rdi, r14
	call save_current_car_to_garage
	test eax, eax
	je .L1c1044
	mov r14, qword ptr [rbp - 88]
	mov rbx, qword ptr [rip + garage_file_io_request]
	mov esi, dword ptr [r14]
	movzx edx, word ptr [rbx + 8]
	lea ecx, [rsi + rdx]
	cmp ecx, 2048
	push -1
	pop rax
	ja .L1c1047
	mov rcx, qword ptr [rbp - 56]
	and byte ptr [r15 + 63], -9
	shl edx, 2
	lea rdi, [rcx + 4*rsi + 26696]
	lea rsi, [rbx + 16]
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x25,0xf0,0xe3,0xff
.else
	.byte 0x67,0xe8,0xd8,0xeb,0xe3,0xff
.endif
	mov eax, dword ptr [r14]
	mov word ptr [r15 + 58], ax
	movzx ecx, word ptr [rbx + 8]
	mov word ptr [r15 + 60], cx
	add eax, ecx
	mov dl, byte ptr [rbx + 10]
	mov byte ptr [r15 + 65], dl
	mov dword ptr [r14], eax
.L1c102f:
	mov rcx, qword ptr [rbp - 56]
	mov eax, dword ptr [rcx + 19752]
	lea edx, [rax + 1]
	mov dword ptr [rcx + 19752], edx
	jmp .L1c1047
.L1c1044:
	push -1
	pop rax
.L1c1047:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1c1059:
	mov ecx, dword ptr [rip + active_outfit_base_slot]
	mov dword ptr [rbp - 80], 0
	imul rdx, rcx, 96
	lea rcx, [rip + outfit_base_slots]
	cmp dword ptr [rdx + rcx + 8], 0
	je .L1c0ec6
	add rcx, rdx
	cmp qword ptr [rcx], r12
	jne .L1c0ec6
	mov ecx, dword ptr [rcx + 16]
	jmp .L1c0ec3
	.size add_entity_to_map_save, . - add_entity_to_map_save
.endif

// Adds one entity to the save list unless already present.
.ifndef FROM_C_save_selected_entity
	.section .text.save_selected_entity,"ax",@progbits
	.globl save_selected_entity
	.type save_selected_entity,@function
save_selected_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13, qword ptr [rip + spawn_file_list_data]
	and dword ptr [rbp - 44], 0
	mov rax, rdi
	xor r15d, r15d
	xor r14d, r14d
	mov qword ptr [rbp - 56], rsi
	mov ecx, dword ptr [r13 + 19752]
	lea r12, [r13 + 35176]
	add r13, 19846
	mov qword ptr [rbp - 64], rcx
.L1c10d2:
	cmp qword ptr [rbp - 64], r15
	je .L1c1107
	mov rdi, r12
	mov rsi, rax
	mov rbx, rax
	call is_same_handle
	test eax, eax
	jne .L1c1165
	xor eax, eax
	cmp byte ptr [r13], 2
	sete al
	inc r15
	add r12, 16
	add r13, 96
	add r14d, eax
	mov rax, rbx
	jmp .L1c10d2
.L1c1107:
	push -1
	pop r15
	cmp r14d, 7
	ja .L1c1165
	mov rdi, rax
	mov r14, rax
	call get_entity_from_handle
	mov rdi, rax
	call is_entity_vehicle
	test eax, eax
	je .L1c1165
	lea rsi, [rbp - 44]
	mov rdi, r14
	mov rbx, r14
	call find_tracked_entity_slot
	mov edi, 0
	test eax, eax
	js .L1c1143
	mov edi, dword ptr [rbp - 44]
.L1c1143:
	push 2
	pop rcx
	mov r9, qword ptr [rbp - 56]
	mov esi, eax
	mov rdx, rbx
	xor r8d, r8d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp add_entity_to_map_save
.L1c1165:
	mov eax, r15d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size save_selected_entity, . - save_selected_entity
.endif

// Follows an entity's attachments looking for two given ones.
.ifndef FROM_C_is_attached_to_listed_entity
	.section .text.is_attached_to_listed_entity,"ax",@progbits
	.globl is_attached_to_listed_entity
	.type is_attached_to_listed_entity,@function
is_attached_to_listed_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	lea rax, [rbp - 44]
	mov rbx, r8
	mov r14, rcx
	mov r12, rdx
	xor r15d, r15d
	mov dword ptr [rax], edi
.L1c1197:
	cmp r15d, 71
	ja .L1c11fa
	test esi, esi
	js .L1c11fa
	mov edi, dword ptr [rbp - 44]
	mov rdx, r12
	xor ecx, ecx
	xor r13d, r13d
	call get_spawned_entity_state
	test rax, rax
	je .L1c11fd
	cmp byte ptr [rax + 62], 2
	mov r12, rax
	jb .L1c11fd
	add r12, 16
	mov rsi, r14
	mov rdi, r12
	call is_same_handle
	test eax, eax
	jne .L1c11f4
	mov rdi, r12
	mov rsi, rbx
	call is_same_handle
	test eax, eax
	jne .L1c11f4
	mov rdi, r12
	lea rsi, [rbp - 44]
	call find_tracked_entity_slot
	mov esi, eax
	inc r15d
	jmp .L1c1197
.L1c11f4:
	push 1
	pop r13
	jmp .L1c11fd
.L1c11fa:
	xor r13d, r13d
.L1c11fd:
	mov eax, r13d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size is_attached_to_listed_entity, . - is_attached_to_listed_entity
.endif
