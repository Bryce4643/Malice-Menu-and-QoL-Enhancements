// The exact code of menu/online_combat.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Queues a pending hit on a target with its position and clears it.
.ifndef FROM_C_flush_pending_hit_event
	.section .text.flush_pending_hit_event,"ax",@progbits
	.globl flush_pending_hit_event
	.type flush_pending_hit_event,@function
flush_pending_hit_event:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	cmp byte ptr [rdi + 1], 2
	mov rbx, rdi
	jne .L119297
	mov rdi, rbx
	call resolve_hit_target_slot
	test rax, rax
	je .L119297
	lea rsi, [rbp - 52]
	lea rdx, [rbp - 80]
	mov rdi, rax
	mov r14, rax
	call get_object_bone_position
	movzx r12d, word ptr [rbx + 4]
	cmp byte ptr [rbx + 2], 0
	mov r13b, byte ptr [rbx]
	mov r15d, dword ptr [rbx + 12]
	je .L119276
	mov rdi, rbx
	mov rsi, r14
	call is_hit_object_breakable
	mov r8d, eax
	jmp .L119279
.L119276:
	xor r8d, r8d
.L119279:
	movzx edi, r13b
	movzx esi, r12w
	lea rcx, [rbp - 52]
	mov edx, r15d
	call queue_outgoing_hit_event
	mov eax, GAME_CODE_5D09280
	mov rdi, r14
	call rax
.L119297:
	mov byte ptr [rbx + 1], 0
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size flush_pending_hit_event, . - flush_pending_hit_event
.endif

// Finds the pool slot of a hit object and checks its model.
.ifndef FROM_C_resolve_hit_target_slot
	.section .text.resolve_hit_target_slot,"ax",@progbits
	.globl resolve_hit_target_slot
	.type resolve_hit_target_slot,@function
resolve_hit_target_slot:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov edi, GAME_DC27178
	call read_game_global_pointer
	test rax, rax
	je .L1192c8
	mov edx, dword ptr [rax + 8]
	jmp .L1192ca
.L1192c8:
	xor edx, edx
.L1192ca:
	mov rcx, qword ptr [rbx + 24]
	test rcx, rcx
	setne sil
	test edx, edx
	setne dil
	and dil, sil
	cmp dil, 1
	jne .L119320
	sub rcx, qword ptr [rax]
	mov esi, edx
	xor edx, edx
	xor r14d, r14d
	mov rax, rcx
	div rsi
	mov edi, eax
	call get_pool_object_slot
	test rax, rax
	je .L119323
	cmp rax, qword ptr [rbx + 24]
	jne .L119323
	mov rcx, qword ptr [rax + 8]
	xor r14d, r14d
	and rcx, -16
	mov ecx, dword ptr [rcx + 156]
	cmp ecx, dword ptr [rbx + 12]
	cmove r14, rax
	jmp .L119323
.L119320:
	xor r14d, r14d
.L119323:
	mov rax, r14
	pop rbx
	pop r14
	pop rbp
	ret
	.size resolve_hit_target_slot, . - resolve_hit_target_slot
.endif

// Returns the world position of a part of a hit object.
.ifndef FROM_C_get_object_bone_position
	.section .text.get_object_bone_position,"ax",@progbits
	.globl get_object_bone_position
	.type get_object_bone_position,@function
get_object_bone_position:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov r15, qword ptr [rdi + 8]
	mov rbx, rdx
	mov r14, rsi
	and r15, -16
	lea rdi, [r15 + 64]
	call get_entity_rotation_quaternion
	mov rdi, r15
	mov rsi, r14
	vmovaps xmmword ptr [rbp - 48], xmm0
	call get_entity_coords_3d
	vmovaps xmm0, xmmword ptr [rbp - 48]
	vmovups xmmword ptr [rbx], xmm0
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_object_bone_position, . - get_object_bone_position
.endif

// Writes a hit event into a 16 entry send ring with a timestamp.
.ifndef FROM_C_queue_outgoing_hit_event
	.section .text.queue_outgoing_hit_event,"ax",@progbits
	.globl queue_outgoing_hit_event
	.type queue_outgoing_hit_event,@function
queue_outgoing_hit_event:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, qword ptr [rip + outgoing_hit_events]
	mov rbx, rcx
	mov eax, dword ptr [r14 + 21004]
	lea ecx, [rax + 1]
	and eax, 15
	imul r15, rax, 24
	mov dword ptr [r14 + 21004], ecx
	mov byte ptr [r14 + r15 + 20620], dil
	mov word ptr [r14 + r15 + 20622], si
	mov dword ptr [r14 + r15 + 20624], edx
	mov byte ptr [r14 + r15 + 20621], r8b
	call get_session_time_ms
	mov dword ptr [r14 + r15 + 20628], eax
	mov rax, qword ptr [rbx]
	mov qword ptr [r14 + r15 + 20632], rax
	mov eax, dword ptr [rbx + 8]
	mov dword ptr [r14 + r15 + 20640], eax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size queue_outgoing_hit_event, . - queue_outgoing_hit_event
.endif

// Checks whether the hit object has the breakable component.
.ifndef FROM_C_is_hit_object_breakable
	.section .text.is_hit_object_breakable,"ax",@progbits
	.globl is_hit_object_breakable
	.type is_hit_object_breakable,@function
is_hit_object_breakable:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rsi, qword ptr [rsi + 8]
	mov rbx, rdi
	mov edi, GAME_CODE_417710
	and rsi, -16
	call get_entity_component_checked
	cmp byte ptr [rbx + 2], 0
	je .L11942c
	test rax, rax
	je .L11942c
	cmp byte ptr [rax + 332], 0
	je .L11942c
	mov rdi, qword ptr [rax + 16]
	add rsp, 8
	pop rbx
	pop rbp
	jmp is_valid_pointer
.L11942c:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_hit_object_breakable, . - is_hit_object_breakable
.endif

// Returns the pool slot of an object index if it is a live object.
.ifndef FROM_C_get_pool_object_slot
	.section .text.get_pool_object_slot,"ax",@progbits
	.globl get_pool_object_slot
	.type get_pool_object_slot,@function
get_pool_object_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edi
	mov edi, GAME_DC27178
	call read_game_global_pointer
	test rax, rax
	je .L11949c
	mov rdx, qword ptr [rax + 32]
	test rdx, rdx
	je .L11949c
	cmp ebx, dword ptr [rax + 12]
	jae .L11949c
	mov ecx, ebx
	mov edx, dword ptr [rdx + 4*rcx]
	not edx
	test edx, 131071
	jne .L11949c
	mov r15d, dword ptr [rax + 8]
	mov r14, qword ptr [rax]
	imul r15, rcx
	mov rbx, qword ptr [r14 + r15 + 8]
	and rbx, -16
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L11949c
	add r14, r15
	xor eax, eax
	cmp byte ptr [rbx + 48], 4
	cmove rax, r14
	jmp .L11949e
.L11949c:
	xor eax, eax
.L11949e:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_pool_object_slot, . - get_pool_object_slot
.endif

// Unsure: applies a remote player's action to peds and vehicles around a point.
.ifndef FROM_C_damage_nearby_entities_from_body
	.section .text.damage_nearby_entities_from_body,"ax",@progbits
	.globl damage_nearby_entities_from_body
	.type damage_nearby_entities_from_body,@function
damage_nearby_entities_from_body:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	vmovss xmm0, dword ptr [rsi + 20]
	lea r12, [rbp - 136]
	lea r13, [rbp - 132]
	mov r14, rsi
	mov qword ptr [rbp - 64], rdi
	mov ebx, edx
	mov rdi, r12
	mov rsi, r13
	call sin_cos_approx
	vmovss xmm0, dword ptr [r12]
	vmovss xmm1, dword ptr [r13]
	mov rdi, qword ptr [r14]
	lea rsi, [rbp - 192]
	mov qword ptr [rbp - 128], r14
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovss dword ptr [rbp - 68], xmm1
	call get_entity_script_handle
	mov edi, GAME_B4F6398
	call read_game_global_pointer
	mov rcx, rax
	xor eax, eax
	mov dword ptr [rbp - 72], ebx
	test ebx, ebx
	push 12
	pop rbx
	push 6
	pop rdx
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	setne al
	cmovne ebx, edx
	xor r13d, r13d
	xor r14d, r14d
	vxorps xmm0, xmm0, xmmword ptr [rbp - 112]
	add rax, 7
	mov qword ptr [rbp - 120], rax
	vmovaps xmmword ptr [rbp - 176], xmm1
	vmovaps xmmword ptr [rbp - 112], xmm0
.L11ff00:
	cmp r13d, 2047
	ja .L1201b2
	cmp r14d, ebx
	jge .L1201b2
	mov edi, r13d
	mov r15, rcx
	call get_ped_by_pool_index
	test rax, rax
	je .L11ff4c
	mov rcx, qword ptr [rbp - 64]
	mov r12, rax
	cmp r12, qword ptr [rcx + 24]
	je .L11ff47
	cmp byte ptr [r12 + 48], 3
	jne .L11ff47
	mov rdi, r12
	call is_entity_script_protected
	test eax, eax
	je .L11ff71
.L11ff47:
	mov rcx, r15
	jmp .L11ff6c
.L11ff4c:
	mov edi, GAME_E0ECE80
	call read_game_global_pointer
	test rax, rax
	je .L1201b2
	mov rcx, r15
	cmp r13d, dword ptr [rax + 12]
	jae .L1201b2
.L11ff6c:
	inc r13d
	jmp .L11ff00
.L11ff71:
	mov rdi, r12
	call is_human_ped
	test eax, eax
	je .L11ff47
	mov rdi, r12
	lea rsi, [rbp - 92]
	call get_entity_coords_3d
	mov rax, qword ptr [rbp - 128]
	vmovss xmm2, dword ptr [rbp - 88]
	vmovss xmm0, dword ptr [rbp - 92]
	cmp dword ptr [rbp - 72], 0
	vsubss xmm2, xmm2, dword ptr [rax + 12]
	vsubss xmm1, xmm0, dword ptr [rax + 8]
	vmovss xmm0, dword ptr [rbp - 84]
	vsubss xmm0, xmm0, dword ptr [rax + 16]
	vmulss xmm3, xmm2, xmm2
	vfmadd231ss xmm3, xmm1, xmm1
	je .L12001a
	vsqrtss xmm3, xmm3, xmm3
	vmovss xmm4, dword ptr [rip + int_240138]
	vucomiss xmm4, xmm3
	ja .L11ff47
	vucomiss xmm3, dword ptr [rip + int_240a0c]
	ja .L11ff47
	vmulss xmm2, xmm2, dword ptr [rbp - 68]
	mov rcx, r15
	vfmadd132ss xmm1, xmm2, dword ptr [rbp - 112]
	vmovss xmm2, dword ptr [rip + int_23fc50]
	vdivss xmm1, xmm1, xmm3
	vucomiss xmm2, xmm1
	ja .L11ff6c
	vandps xmm0, xmm0, xmmword ptr [rbp - 176]
	vucomiss xmm0, dword ptr [rip + int_2407dc]
	ja .L11ff6c
	jmp .L120030
.L12001a:
	vfmadd213ss xmm0, xmm0, xmm3
	vucomiss xmm0, dword ptr [rip + int_24076c]
	mov rcx, r15
	ja .L11ff6c
.L120030:
	mov eax, dword ptr [r12 + 156]
	test rcx, rcx
	mov rdi, r12
	mov qword ptr [rbp - 80], rcx
	setne byte ptr [rbp - 41]
	mov qword ptr [rbp - 56], rax
	call get_ped_network_object
	test rax, rax
	sete al
	and al, byte ptr [rbp - 41]
	cmp al, 1
	jne .L1200d0
	mov rcx, qword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 56]
	and eax, 131071
	cmp byte ptr [rcx + rax], 0
	jne .L11ff6c
	mov rdi, r12
	call has_task_component
	test eax, eax
	je .L11ff47
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rip + online_sync_data]
	mov r8, qword ptr [rbp - 56]
	xor edx, edx
	mov rax, qword ptr [rax]
.L120097:
	cmp rdx, 2048
	je .L1200d9
	mov rsi, qword ptr [rcx + rdx + 1896]
	test rsi, rsi
	je .L1200ca
	mov rdi, rax
	sub rdi, rsi
	cmp rdi, 14999999
	ja .L1200ca
	cmp dword ptr [rcx + rdx + 1904], r8d
	je .L11ff47
.L1200ca:
	add rdx, 16
	jmp .L120097
.L1200d0:
	mov rcx, qword ptr [rbp - 80]
	jmp .L11ff6c
.L1200d9:
	mov rdi, r12
	lea rsi, [rbp - 160]
	call get_entity_script_handle
	mov rcx, qword ptr [rbp - 152]
	mov rax, qword ptr [rbp - 160]
	mov rdx, rcx
	or rdx, rax
	je .L11ff47
	vmovaps xmm0, xmmword ptr [rbp - 192]
	mov qword ptr [rbp - 240], rax
	mov qword ptr [rbp - 232], rcx
	mov edi, NATIVE_TASK_FLEE_PED
	lea rsi, [rbp - 240]
	vmovaps xmmword ptr [rbp - 224], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 208], xmm0
	push 6
	pop rdx
	call call_native_no_result_buffer
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rip + online_sync_data]
	xor esi, esi
	xor r8d, r8d
	mov rax, qword ptr [rax]
	lea rdx, [rcx + 1896]
	mov rdi, rdx
.L12015d:
	mov r9d, r8d
	cmp rsi, 128
	je .L120188
	shl r9, 4
	mov r10d, esi
	mov r11, qword ptr [rdi]
	cmp r11, qword ptr [rdx + r9]
	jb .L12017c
	mov r10d, r8d
.L12017c:
	inc rsi
	add rdi, 16
	mov r8d, r10d
	jmp .L12015d
.L120188:
	mov rsi, qword ptr [rbp - 56]
	shl r9, 4
	inc r14d
	mov dword ptr [rcx + r9 + 1904], esi
	mov qword ptr [rdx + r9], rax
	mov rax, qword ptr [rbp - 120]
	lea rcx, [rip + online_damage_counters]
	inc dword ptr [rcx + 4*rax]
	jmp .L11ff47
.L1201b2:
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size damage_nearby_entities_from_body, . - damage_nearby_entities_from_body
.endif

// Unsure: reads one bit of a ped's component of type 1.
.ifndef FROM_C_is_ped_aiming_or_armed
	.section .text.is_ped_aiming_or_armed,"ax",@progbits
	.globl is_ped_aiming_or_armed
	.type is_ped_aiming_or_armed,@function
is_ped_aiming_or_armed:
	push rbp
	mov rbp, rsp
	push 1
	pop rsi
	call get_entity_extension
	test rax, rax
	je .L12b96b
	movzx eax, byte ptr [rax + 534]
	and eax, 1
	jmp .L12b96d
.L12b96b:
	xor eax, eax
.L12b96d:
	pop rbp
	ret
	.size is_ped_aiming_or_armed, . - is_ped_aiming_or_armed
.endif

// Unsure: returns a value of an entity's weapon-like component.
.ifndef FROM_C_get_current_weapon_hash
	.section .text.get_current_weapon_hash,"ax",@progbits
	.globl get_current_weapon_hash
	.type get_current_weapon_hash,@function
get_current_weapon_hash:
	push rbp
	mov rbp, rsp
	call get_entity_fragment_data
	test rax, rax
	je .L12b985
	mov eax, dword ptr [rax + 740]
	jmp .L12b987
.L12b985:
	xor eax, eax
.L12b987:
	pop rbp
	ret
	.size get_current_weapon_hash, . - get_current_weapon_hash
.endif

// Derives two aim angles from direction vectors.
.ifndef FROM_C_compute_aim_pitch_and_yaw
	.section .text.compute_aim_pitch_and_yaw,"ax",@progbits
	.globl compute_aim_pitch_and_yaw
	.type compute_aim_pitch_and_yaw,@function
compute_aim_pitch_and_yaw:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	vmovss xmm2, dword ptr [rsi + 4]
	vmovss xmm1, dword ptr [rsi]
	vmovss xmm0, dword ptr [rsi + 8]
	mov rbx, r8
	mov r14, rcx
	mov r15, rdx
	mov r12, rdi
	vmulss xmm2, xmm2, xmm2
	vfmadd231ss xmm2, xmm1, xmm1
	vsqrtss xmm1, xmm2, xmm2
	call atan2_approx
	vmovss dword ptr [r14], xmm0
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss xmm0, dword ptr [r12 + 8]
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [r15 + 8]
	call atan2_approx
	vmovss dword ptr [rbx], xmm0
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size compute_aim_pitch_and_yaw, . - compute_aim_pitch_and_yaw
.endif

// Encodes two angles into the low bits of two floats.
.ifndef FROM_C_pack_aim_angles
	.section .text.pack_aim_angles,"ax",@progbits
	.globl pack_aim_angles
	.type pack_aim_angles,@function
pack_aim_angles:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	vdivss xmm0, xmm0, dword ptr [rip + int_240844]
	vmovss xmm2, dword ptr [rip + int_240138]
	vmovss dword ptr [rbp - 12], xmm1
	vmovss xmm1, dword ptr [rdi + 8]
	mov rbx, rdi
	vaddss xmm0, xmm0, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x99,0x05,0x97,0x4d,0x11,0x00
.else
	.byte 0xc4,0xe2,0x69,0x99,0x05,0xe6,0x4f,0x11,0x00
.endif
	vcvttss2si rdi, xmm0
	vmovaps xmm0, xmm1
	call embed_bits_in_float
	vmovss xmm1, dword ptr [rbp - 12]
	vmovss xmm2, dword ptr [rip + online_combat_int_2409b8]
	vmovss dword ptr [rbx + 8], xmm0
	vdivss xmm1, xmm1, dword ptr [rip + int_23fc04]
	vmovss xmm0, dword ptr [rbx + 12]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x31,0x47,0x11,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x84,0x49,0x11,0x00
.endif
	vcvttss2si rdi, xmm2
	call embed_bits_in_float
	vmovss dword ptr [rbx + 12], xmm0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size pack_aim_angles, . - pack_aim_angles
.endif

// Unsure: returns a game data object of an entity when enabled.
.ifndef FROM_C_get_entity_fragment_data
	.section .text.get_entity_fragment_data,"ax",@progbits
	.globl get_entity_fragment_data
	.type get_entity_fragment_data,@function
get_entity_fragment_data:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	push 3
	pop rdi
	call is_online_feature_enabled
	xor r14d, r14d
	test eax, eax
	je .L12c265
	mov rdi, rbx
	xor esi, esi
	call is_live_vehicle_pointer
	test eax, eax
	je .L12c265
	mov edi, dword ptr [rbx + 156]
	mov eax, GAME_CODE_A9CB50
	call rax
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	xor r14d, r14d
	test eax, eax
	cmovne r14, rbx
.L12c265:
	mov rax, r14
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_entity_fragment_data, . - get_entity_fragment_data
.endif

// Tells whether a hash is in the weapon table.
.ifndef FROM_C_is_known_weapon_hash
	.section .text.is_known_weapon_hash,"ax",@progbits
	.globl is_known_weapon_hash
	.type is_known_weapon_hash,@function
is_known_weapon_hash:
	xor eax, eax
	test edi, edi
	je .L12c6bc
	lea rdx, [rip + data_26f930]
	push 1
	pop rcx
	xor esi, esi
.L12c6a5:
	lea r8, [rsi + 28]
	cmp r8, 3136
	je .L12c6bc
	cmp dword ptr [rsi + rdx], edi
	mov rsi, r8
	jne .L12c6a5
	mov eax, ecx
.L12c6bc:
	ret
	.size is_known_weapon_hash, . - is_known_weapon_hash
.endif

// Tells whether an entity is in a 16 entry list.
.ifndef FROM_C_is_entity_in_hit_list
	.section .text.is_entity_in_hit_list,"ax",@progbits
	.globl is_entity_in_hit_list
	.type is_entity_in_hit_list,@function
is_entity_in_hit_list:
	mov rcx, qword ptr [rip + remote_model_table]
	xor eax, eax
	test rcx, rcx
	je .L12fdba
	push 1
	pop rdx
	xor esi, esi
.L12fd9e:
	lea r8, [rsi + 16]
	cmp r8, 272
	je .L12fdba
	cmp qword ptr [rcx + rsi + 13208], rdi
	mov rsi, r8
	jne .L12fd9e
	mov eax, edx
.L12fdba:
	ret
	.size is_entity_in_hit_list, . - is_entity_in_hit_list
.endif

// Unpacks two whole-number floats of an event into a word.
.ifndef FROM_C_unpack_event_values
	.section .text.unpack_event_values,"ax",@progbits
	.globl unpack_event_values
	.type unpack_event_values,@function
unpack_event_values:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	vmovss xmm0, dword ptr [rdi + 32]
	mov rbx, rdi
	vmovss dword ptr [rbp - 16], xmm0
	call is_whole_number_float
	test eax, eax
	je .L12fe21
	vmovss xmm0, dword ptr [rbx + 36]
	vmovss dword ptr [rbp - 12], xmm0
	call is_whole_number_float
	test eax, eax
	je .L12fe21
	vcvttss2si rdx, dword ptr [rbp - 12]
	vcvttss2si rcx, dword ptr [rbp - 16]
	movzx esi, dl
	mov eax, edx
	shr edx, 8
	vcvtsi2ss xmm0, xmm15, esi
	vdivss xmm0, xmm0, dword ptr [rip + int_2400c4]
	shl eax, 8
	and eax, 4278190080
	or eax, ecx
	vmovd ecx, xmm0
	shl rcx, 32
	or rax, rcx
	jmp .L12fe25
.L12fe21:
	xor edx, edx
	xor eax, eax
.L12fe25:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size unpack_event_values, . - unpack_event_values
.endif

// Gives a remote body the weapon its player holds.
.ifndef FROM_C_set_remote_body_weapon
	.section .text.set_remote_body_weapon,"ax",@progbits
	.globl set_remote_body_weapon
	.type set_remote_body_weapon,@function
set_remote_body_weapon:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12, qword ptr [rip + online_local_packet]
	push 1
	pop r15
	test r12, r12
	je .L130278
	mov r13d, esi
	mov rbx, rdi
	mov dword ptr [rbp - 44], edx
	push 2
	pop r14
	mov edi, r14d
	call is_online_feature_enabled
	test eax, eax
	je .L130278
	xor r15d, r15d
	cmp r13d, 2725352035
	je .L130255
	test r13d, r13d
	je .L130255
	cmp r13d, 1435859023
	je .L130255
	mov edi, r13d
	call is_known_weapon_hash
	test eax, eax
	mov r15d, 1668290678
	cmovne r15d, r13d
.L130255:
	xor eax, eax
	mov ecx, 1668290678
.L13025c:
	test r15d, r15d
	je .L130280
	cmp rax, 8
	jae .L130280
	cmp dword ptr [r12 + 4*rax + 8396], r15d
	cmove r15d, ecx
	inc rax
	jmp .L13025c
.L130278:
	mov r14d, r15d
	jmp .L13037c
.L130280:
	cmp r15d, dword ptr [rbx + 88]
	jne .L130290
	cmp byte ptr [rbx + 35], 0
	je .L13034b
.L130290:
	test r15d, r15d
	je .L130324
	mov edi, r15d
	call is_known_weapon_hash
	test eax, eax
	je .L130343
	mov rdi, rbx
	call get_ped_weapon_inventory
	test rax, rax
	je .L130378
	cmp byte ptr [rbx + 35], 0
	je .L130350
	cmp dword ptr [rbx + 92], r15d
	jne .L130350
	mov rdi, rbx
	mov esi, r15d
	call has_ped_weapon
	test eax, eax
	je .L13038e
	mov rdi, qword ptr [rbx + 16]
	call get_weapon_ready_state
	test eax, eax
	jne .L13030f
	vmovups xmm0, xmmword ptr [rbx]
	lea rsi, [rbp - 80]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], 1
	push 3
	pop rdx
	mov edi, NATIVE_SET_ALLOW_ANY_WEAPON_DROP
	call call_native_no_result_buffer
.L13030f:
	mov rdi, rbx
	mov esi, r15d
	call equip_body_weapon_object
	mov byte ptr [rbx + 35], 0
	mov dword ptr [rbx + 88], r15d
	jmp .L13037c
.L130324:
	mov rdi, rbx
	mov esi, 1435859023
	call equip_body_weapon_object
	mov rdi, rbx
	call force_body_motion_state
	and dword ptr [rbx + 88], 0
	mov byte ptr [rbx + 35], 0
	jmp .L13037c
.L130343:
	mov dword ptr [rbx + 88], r15d
.L130347:
	push 3
	jmp .L13037a
.L13034b:
	xor r14d, r14d
	jmp .L13037c
.L130350:
	mov rdi, rbx
	mov esi, r15d
	call has_ped_weapon
	test eax, eax
	jne .L13036a
	mov rdi, rbx
	mov esi, r15d
	call find_ped_weapon_slot
.L13036a:
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rbx + 92], r15d
	mov dword ptr [rbx + 76], eax
	mov byte ptr [rbx + 35], 1
.L130378:
	push 1
.L13037a:
	pop r14
.L13037c:
	mov eax, r14d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L13038e:
	mov eax, dword ptr [rbp - 44]
	sub eax, dword ptr [rbx + 76]
	cmp eax, 5001
	jb .L130378
	mov byte ptr [rbx + 35], 0
	cmp r15d, 1668290678
	jne .L1303b1
	mov dword ptr [rbx + 88], 1668290678
	jmp .L130347
.L1303b1:
	mov rax, qword ptr [rip + online_local_packet]
	mov ecx, dword ptr [rax + 8428]
	lea edx, [rcx + 1]
	and ecx, 7
	mov dword ptr [rax + 8428], edx
	mov dword ptr [rax + 4*rcx + 8396], r15d
	jmp .L130378
	.size set_remote_body_weapon, . - set_remote_body_weapon
.endif

// Returns the distance from a point to an upright body shape.
.ifndef FROM_C_get_capsule_distance
	.section .text.get_capsule_distance,"ax",@progbits
	.globl get_capsule_distance
	.type get_capsule_distance,@function
get_capsule_distance:
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	vmovss xmm3, dword ptr [rdi + 8]
	vmovss xmm2, dword ptr [rsi + 8]
	vsubss xmm1, xmm1, dword ptr [rsi + 4]
	vaddss xmm4, xmm3, dword ptr [rip + int_23fcc8]
	vaddss xmm3, xmm3, dword ptr [rip + int_240778]
	vsubss xmm0, xmm0, dword ptr [rsi]
	vmulss xmm1, xmm1, xmm1
	vminss xmm3, xmm3, xmm2
	vcmpltss xmm5, xmm2, xmm4
	vblendvps xmm3, xmm3, xmm4, xmm5
	vsubss xmm2, xmm3, xmm2
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vsqrtss xmm0, xmm1, xmm1
	vxorps xmm1, xmm1, xmm1
	vaddss xmm0, xmm0, dword ptr [rip + int_2407e8]
	vmaxss xmm0, xmm0, xmm1
	ret
	.size get_capsule_distance, . - get_capsule_distance
.endif

// Calls a script function to make a body hold a weapon.
.ifndef FROM_C_equip_body_weapon_object
	.section .text.equip_body_weapon_object,"ax",@progbits
	.globl equip_body_weapon_object
	.type equip_body_weapon_object,@function
equip_body_weapon_object:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	mov ebx, esi
	mov r14, rdi
	call get_entity_from_handle
	mov rdi, rax
	call has_task_component
	test eax, eax
	je .L130898
	vmovups xmm0, xmmword ptr [r14]
	lea rsi, [rbp - 80]
	mov eax, ebx
	vmovaps xmmword ptr [rsi], xmm0
	vmovss xmm0, dword ptr [rip + int_2404fc]
	mov qword ptr [rsi + 16], rax
	vmovups ymmword ptr [rsi + 24], ymm0
	and qword ptr [rsi + 56], 0
	push 8
	pop rdx
	mov edi, NATIVE_SET_CURRENT_PED_WEAPON
	vzeroupper
	call call_native_no_result_buffer
.L130898:
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	ret
	.size equip_body_weapon_object, . - equip_body_weapon_object
.endif

// Unsure: tests a weapon hash on a ped.
.ifndef FROM_C_has_ped_weapon
	.section .text.has_ped_weapon,"ax",@progbits
	.globl has_ped_weapon
	.type has_ped_weapon,@function
has_ped_weapon:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	vmovups xmm0, xmmword ptr [rdi]
	lea rax, [rbp - 48]
	mov ecx, esi
	vmovaps xmmword ptr [rax], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], rcx
	vmovups xmmword ptr [rax + 24], xmm0
	push 5
	pop rdx
	mov edi, NATIVE_HAS_PED_GOT_WEAPON
	mov rsi, rax
	call call_native_no_result_buffer
	and eax, 1
	add rsp, 48
	pop rbp
	ret
	.size has_ped_weapon, . - has_ped_weapon
.endif

// Returns a state bit of a ped's weapon manager, or -1.
.ifndef FROM_C_get_weapon_ready_state
	.section .text.get_weapon_ready_state,"ax",@progbits
	.globl get_weapon_ready_state
	.type get_weapon_ready_state,@function
get_weapon_ready_state:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	push 2
	pop rdi
	call is_online_feature_enabled
	test eax, eax
	je .L13093b
	mov edi, dword ptr [rbx + 156]
	mov eax, GAME_CODE_798130
	call rax
	mov rbx, rax
	jmp .L13093d
.L13093b:
	xor ebx, ebx
.L13093d:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L13095c
	movzx eax, byte ptr [rbx + 5204]
	mov ecx, 261
	bextr eax, eax, ecx
	jmp .L13095f
.L13095c:
	push -1
	pop rax
.L13095f:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_weapon_ready_state, . - get_weapon_ready_state
.endif

// Looks up a weapon hash in a ped's inventory.
.ifndef FROM_C_find_ped_weapon_slot
	.section .text.find_ped_weapon_slot,"ax",@progbits
	.globl find_ped_weapon_slot
	.type find_ped_weapon_slot,@function
find_ped_weapon_slot:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	call get_ped_weapon_inventory
	movabs r8, 4294967297
	mov rdi, rax
	mov esi, ebx
	xor edx, edx
	xor ecx, ecx
	add rsp, 8
	pop rbx
	pop rbp
	.byte 0xe9,0x52,0x00,0x00,0x00
	.size find_ped_weapon_slot, . - find_ped_weapon_slot
.endif

// Returns a byte from the weapon table for a hash.
.ifndef FROM_C_get_weapon_table_group
	.section .text.get_weapon_table_group,"ax",@progbits
	.globl get_weapon_table_group
	.type get_weapon_table_group,@function
get_weapon_table_group:
	push -1
	pop rax
	test edi, edi
	je .L130bd6
	xor edx, edx
	lea rcx, [rip + data_26f930]
.L130bbc:
	lea rsi, [rdx + 28]
	cmp rsi, 3136
	je .L130bd6
	cmp dword ptr [rdx + rcx], edi
	mov rdx, rsi
	jne .L130bbc
	movzx eax, byte ptr [rsi + rcx - 4]
.L130bd6:
	ret
	.size get_weapon_table_group, . - get_weapon_table_group
.endif

// Unsure: returns a factor from a 16 entry table, else 1.
.ifndef FROM_C_get_weapon_damage_scale
	.section .text.get_weapon_damage_scale,"ax",@progbits
	.globl get_weapon_damage_scale
	.type get_weapon_damage_scale,@function
get_weapon_damage_scale:
	movsxd rax, edi
	lea rcx, [rax - 18]
	cmp rcx, -14
	jae .L130efd
	vmovss xmm0, dword ptr [rip + int_23fd10]
	ret
.L130efd:
	lea rcx, [rip + data_222510]
	mov eax, dword ptr [rcx + 8*rax + 4]
	vmovss xmm0, dword ptr [rax]
	ret
	.size get_weapon_damage_scale, . - get_weapon_damage_scale
.endif

// Unsure: scans two game object lists and records new entries in the combat state.
.ifndef FROM_C_collect_world_events
	.section .text.collect_world_events,"ax",@progbits
	.globl collect_world_events
	.type collect_world_events,@function
collect_world_events:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12, qword ptr [rip + online_hit_table]
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov qword ptr [rbp - 64], rax
	test r12, r12
	je .L134490
	cmp byte ptr [r12 + 8672], 0
	setne al
	cmp qword ptr [rbp - 64], 0
	setne cl
	and cl, al
	cmp cl, 1
	jne .L134490
	mov eax, dword ptr [GAME_DB416F0]
	mov r14d, GAME_DB406F0
	mov qword ptr [rbp - 56], r12
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	mov ecx, 256
	cmp eax, ecx
	cmovl ecx, eax
	xor ebx, ebx
	mov qword ptr [rbp - 80], rcx
.L134317:
	cmp rbx, qword ptr [rbp - 80]
	je .L134490
	mov r13, qword ptr [r14 + 8*rbx + 8224]
	test r13, r13
	je .L134488
	mov rax, qword ptr [r14 + 8*rbx + 12336]
	mov qword ptr [rbp - 48], rax
	cmp r13, qword ptr [rbp - 64]
	je .L134352
	cmp r13, qword ptr [r12 + 7192]
	jne .L134488
.L134352:
	inc dword ptr [r12 + 7176]
	mov rdi, qword ptr [rbp - 48]
	mov r15d, dword ptr [r12 + 7168]
	call is_valid_pointer
	test eax, eax
	je .L134488
	mov rax, qword ptr [rbp - 48]
	cmp byte ptr [rax + 48], 2
	jne .L134488
	mov eax, dword ptr [r12 + 7172]
	mov ecx, r15d
	sub ecx, eax
	cmp ecx, 63
	ja .L134488
	and r15d, 63
	mov rdi, qword ptr [rbp - 48]
	imul rax, r15, 112
	add rax, r12
	lea rsi, [rax + 8]
	mov qword ptr [rbp - 72], rax
	call read_entity_bounds
	test eax, eax
	je .L134488
	mov r12d, dword ptr [GAME_DB406E0]
	xor r15d, r15d
	dec r12d
.L1343c9:
	test r15, r15
	jne .L134402
	cmp r12d, 100
	jae .L134402
	mov eax, r12d
	mov r15, qword ptr [r14 + 8*rax - 816]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L1343fa
	cmp qword ptr [r15 + 72], r13
	mov eax, 0
	cmovne r15, rax
	jmp .L1343fd
.L1343fa:
	xor r15d, r15d
.L1343fd:
	dec r12d
	jmp .L1343c9
.L134402:
	mov rax, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 72]
	mov qword ptr [rsi], rax
	test r15, r15
	je .L13444d
	mov eax, dword ptr [r15 + 644]
	mov edx, GAME_DB406F0
	mov r14d, GAME_DB406F0
	mov dword ptr [rsi + 104], eax
	mov rax, rbx
	shl rax, 4
	mov rcx, qword ptr [rdx + rax]
	mov qword ptr [rsi + 80], rcx
	mov eax, dword ptr [rdx + rax + 8]
	mov dword ptr [rsi + 88], eax
	mov rax, qword ptr [r15]
	mov qword ptr [rsi + 92], rax
	mov eax, dword ptr [r15 + 8]
	mov dword ptr [rsi + 100], eax
	jmp .L134472
.L13444d:
	mov rax, rbx
	and dword ptr [rsi + 104], 0
	mov edx, GAME_DB406F0
	mov r14d, GAME_DB406F0
	shl rax, 4
	mov rcx, qword ptr [rdx + rax]
	mov qword ptr [rsi + 80], rcx
	mov eax, dword ptr [rdx + rax + 8]
	mov dword ptr [rsi + 88], eax
.L134472:
	mov r12, qword ptr [rbp - 56]
	mov eax, dword ptr [r12 + 7168]
	inc eax
	mov dword ptr [r12 + 7168], eax
.L134488:
	inc rbx
	jmp .L134317
.L134490:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size collect_world_events, . - collect_world_events
.endif

// Checks whether an entity is the local one, a protected one or matches a record.
.ifndef FROM_C_is_entity_ours_to_touch
	.section .text.is_entity_ours_to_touch,"ax",@progbits
	.globl is_entity_ours_to_touch
	.type is_entity_ours_to_touch,@function
is_entity_ours_to_touch:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	call is_same_or_related_entity
	push 1
	pop rbx
	test eax, eax
	je .L1355e2
.L1355db:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
.L1355e2:
	lea rdi, [rip + current_vehicle_handle]
	call get_entity_from_handle
	cmp r14, rax
	je .L1355db
	lea rdi, [rip + previous_vehicle_handle]
	call get_entity_from_handle
	cmp r14, rax
	je .L1355db
	xor ebx, ebx
	cmp r14, qword ptr [rip + data_2e6350]
	jne .L1355db
	mov rdi, r14
	call get_entity_sync_value
	xor ebx, ebx
	cmp eax, dword ptr [rip + data_2e6358]
	sete bl
	jmp .L1355db
	.size is_entity_ours_to_touch, . - is_entity_ours_to_touch
.endif

// Returns true when two entities are equal or a helper relates them.
.ifndef FROM_C_is_same_or_related_entity
	.section .text.is_same_or_related_entity,"ax",@progbits
	.globl is_same_or_related_entity
	.type is_same_or_related_entity,@function
is_same_or_related_entity:
	cmp rdi, rsi
	jne is_entity_in_exempt_list
	push 1
	pop rax
	ret
	.size is_same_or_related_entity, . - is_same_or_related_entity
.endif

// Normalises a vector and packs it into three 16-bit values.
.ifndef FROM_C_pack_direction_int16
	.section .text.pack_direction_int16,"ax",@progbits
	.globl pack_direction_int16
	.type pack_direction_int16,@function
pack_direction_int16:
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	xor eax, eax
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rdi + 8]
	vfmadd213ss xmm0, xmm0, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rip + int_240a60]
	jbe .L135f2a
	vmovss xmm1, dword ptr [rip + int_2404f4]
	vucomiss xmm1, xmm0
	jbe .L135f2a
	xor ecx, ecx
	push 1
	pop rax
	vbroadcastss xmm2, dword ptr [rip + int_24022c]
	vbroadcastss xmm3, dword ptr [rip + int_240138]
	vmovss xmm4, dword ptr [rip + int_23ff0c]
	vxorps xmm1, xmm1, xmm1
.L135efe:
	cmp rcx, 3
	je .L135f2a
	vmovss xmm5, dword ptr [rdi + 4*rcx]
	vdivss xmm6, xmm5, xmm0
	vcmpltss xmm5, xmm5, xmm1
	vblendvps xmm5, xmm3, xmm2, xmm5
	vfmadd231ss xmm5, xmm6, xmm4
	vcvttss2si edx, xmm5
	mov word ptr [rsi + 2*rcx], dx
	inc rcx
	jmp .L135efe
.L135f2a:
	ret
	.size pack_direction_int16, . - pack_direction_int16
.endif

// Looks up a key in an 8-entry table, adding it with value 1.0.
.ifndef FROM_C_get_or_add_scale_entry
	.section .text.get_or_add_scale_entry,"ax",@progbits
	.globl get_or_add_scale_entry
	.type get_or_add_scale_entry,@function
get_or_add_scale_entry:
	mov rcx, qword ptr [rip + online_scale_table]
	lea rsi, [rcx + 12]
	push 8
	pop rdx
.L1361ab:
	sub rdx, 1
	jb .L1361be
	lea rax, [rsi + 8]
	cmp dword ptr [rsi + 4], edi
	mov rsi, rax
	jne .L1361ab
	ret
.L1361be:
	mov eax, dword ptr [rcx + 80]
	lea edx, [rax + 1]
	and eax, 7
	lea rax, [rcx + 8*rax + 20]
	mov dword ptr [rcx + 80], edx
	mov dword ptr [rax - 4], edi
	mov dword ptr [rax], 1065353216
	ret
	.size get_or_add_scale_entry, . - get_or_add_scale_entry
.endif

// Copies a projectile's ids, owner, position, rotation and velocity to a struct.
.ifndef FROM_C_snapshot_projectile_state
	.section .text.snapshot_projectile_state,"ax",@progbits
	.globl snapshot_projectile_state
	.type snapshot_projectile_state,@function
snapshot_projectile_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, qword ptr [rdi + 8]
	mov r13, qword ptr [rdi + 24]
	mov r12, rdi
	mov rbx, rsi
	mov edi, GAME_CODE_417710
	and r14, -16
	mov rsi, r14
	call get_entity_component_checked
	lea rdi, [r14 + 64]
	mov r15, rax
	call get_entity_rotation_quaternion
	lea rsi, [rbp - 80]
	mov rdi, r14
	vmovaps xmmword ptr [rbp - 64], xmm0
	call get_entity_script_handle
	mov qword ptr [rbx], r12
	mov rdi, r13
	mov eax, dword ptr [r14 + 156]
	mov dword ptr [rbx + 8], eax
	mov eax, dword ptr [r12 + 364]
	mov dword ptr [rbx + 12], eax
	mov eax, dword ptr [r12 + 360]
	mov dword ptr [rbx + 16], eax
	call is_valid_pointer
	test eax, eax
	je .L13631d
	mov eax, dword ptr [r13 + 28]
	jmp .L13631f
.L13631d:
	xor eax, eax
.L13631f:
	mov dword ptr [rbx + 20], eax
	mov rdi, r14
	mov r13, qword ptr [r12 + 32]
	mov qword ptr [rbx + 32], r13
	call get_entity_model_hash
	mov qword ptr [rbx + 40], rax
	bt r13d, 17
	vmovss xmm0, dword ptr [r12 + 692]
	vmovss dword ptr [rbx + 100], xmm0
	jae .L136379
	test r15, r15
	je .L136379
	cmp byte ptr [r15 + 332], 0
	je .L136379
	mov qword ptr [rbx + 104], r15
	mov r15, qword ptr [r15 + 16]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L13637e
	mov eax, dword ptr [r15 + 156]
	jmp .L136380
.L136379:
	and qword ptr [rbx + 104], 0
.L13637e:
	xor eax, eax
.L136380:
	lea rsi, [rbx + 48]
	mov rdi, r14
	mov dword ptr [rbx + 24], eax
	call get_entity_coords_3d
	lea r14, [rbp - 80]
	lea rdx, [rbx + 60]
	mov edi, NATIVE_GET_ENTITY_VELOCITY
	mov rsi, r14
	call call_vector_native
	lea rdx, [rbx + 72]
	mov edi, NATIVE_GET_ENTITY_ROTATION_VELOCITY
	mov rsi, r14
	call call_vector_native
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovups xmmword ptr [rbx + 84], xmm0
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size snapshot_projectile_state, . - snapshot_projectile_state
.endif

// Sends a record that a tracked projectile ended and clears its slot.
.ifndef FROM_C_send_projectile_removed
	.section .text.send_projectile_removed,"ax",@progbits
	.globl send_projectile_removed
	.type send_projectile_removed,@function
send_projectile_removed:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov r15, rsi
	mov r14d, edx
	movzx esi, word ptr [rdi + 28]
	mov edx, dword ptr [rdi + 8]
	mov rbx, rdi
	xor edi, edi
	xor r8d, r8d
	mov rcx, r15
	call queue_outgoing_hit_event
	vmovsd xmm0, qword ptr [r15]
	lea rsi, [rbp - 48]
	vmovsd qword ptr [rsi], xmm0
	vmovss xmm0, dword ptr [r15 + 8]
	vmovss dword ptr [rsi + 8], xmm0
	mov eax, dword ptr [rbx + 12]
	mov dword ptr [rsi + 12], eax
	movzx eax, word ptr [rbx + 28]
	mov word ptr [rsi + 16], ax
	mov byte ptr [rsi + 18], r14b
	mov byte ptr [rsi + 19], 0
	push 4
	pop rdi
	push 20
	pop rdx
	call queue_outgoing_record
	mov rax, qword ptr [rip + outgoing_hit_events]
	vxorps xmm0, xmm0, xmm0
	inc dword ptr [rax + 21020]
	vmovups ymmword ptr [rbx + 32], ymm0
	vmovups ymmword ptr [rbx], ymm0
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size send_projectile_removed, . - send_projectile_removed
.endif

// Packs position, velocity and rotation of a projectile and queues it.
.ifndef FROM_C_send_projectile_state
	.section .text.send_projectile_state,"ax",@progbits
	.globl send_projectile_state
	.type send_projectile_state,@function
send_projectile_state:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 80
	vxorps xmm0, xmm0, xmm0
	and qword ptr [rbp - 28], 0
	mov r14d, r8d
	mov rbx, rdi
	vmovups xmmword ptr [rbp - 44], xmm0
	mov eax, dword ptr [rdx + 8]
	mov dword ptr [rbp - 80], eax
	mov rax, qword ptr [rdx]
	mov qword ptr [rbp - 88], rax
	mov rax, qword ptr [rcx]
	mov qword ptr [rbp - 72], rax
	mov eax, dword ptr [rcx + 8]
	mov dword ptr [rbp - 64], eax
	mov eax, dword ptr [rdi + 12]
	mov dword ptr [rbp - 76], eax
	mov rax, qword ptr [rdi + 16]
	mov qword ptr [rbp - 60], rax
	mov rax, qword ptr [rdi + 40]
	mov qword ptr [rbp - 52], rax
	movzx eax, word ptr [rsi + 28]
	mov word ptr [rbp - 30], ax
	vmovss xmm0, dword ptr [rdi + 100]
	call quantize_time_to_u16
	mov word ptr [rbp - 28], ax
	call get_send_timestamp
	mov word ptr [rbp - 26], ax
	mov byte ptr [rbp - 24], r14b
	push 21
	pop r14
.L1364cf:
	cmp r14, 25
	je .L1364f3
	vmovss xmm0, dword ptr [rbx + 4*r14]
	vmovss xmm1, dword ptr [rip + int_23ff0c]
	call scale_float_to_int16
	mov word ptr [rbp + 2*r14 - 86], ax
	inc r14
	jmp .L1364cf
.L1364f3:
	xor r14d, r14d
.L1364f6:
	cmp r14, 3
	je .L13651b
	vmovss xmm0, dword ptr [rbx + 4*r14 + 72]
	vmovss xmm1, dword ptr [rip + int_240a00]
	call scale_float_to_int16
	mov word ptr [rbp + 2*r14 - 36], ax
	inc r14
	jmp .L1364f6
.L13651b:
	push 2
	pop rdi
	lea rsi, [rbp - 88]
	push 68
	pop rdx
	call queue_outgoing_record
	add rsp, 80
	pop rbx
	pop r14
	pop rbp
	ret
	.size send_projectile_state, . - send_projectile_state
.endif

// Finds which player or part a hit object belongs to.
.ifndef FROM_C_get_hit_player_id
	.section .text.get_hit_player_id,"ax",@progbits
	.globl get_hit_player_id
	.type get_hit_player_id,@function
get_hit_player_id:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp dword ptr [rdi + 24], 0
	mov r14, rdx
	mov ebx, esi
	je .L136583
	mov rax, qword ptr [rdi + 104]
	mov r15, qword ptr [rax + 16]
	jmp .L136586
.L136583:
	xor r15d, r15d
.L136586:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L1365fa
	cmp r15, qword ptr [r14 + 24]
	je .L1365b3
	cmp r15, qword ptr [r14 + 112]
	je .L1365b3
	mov al, byte ptr [r15 + 48]
	cmp al, 3
	jne .L1365b8
	mov rdi, r15
	call find_player_number_of_ped
	mov r12d, eax
	jmp .L1365fd
.L1365b3:
	mov r12d, ebx
	jmp .L1365fd
.L1365b8:
	cmp al, 2
	jne .L1365fa
	push 16
	pop r13
.L1365c0:
	cmp r13, 5392
	je .L1365fa
	mov rax, qword ptr [r14 + 152]
	mov r12b, byte ptr [rax + r13]
	test r12b, r12b
	je .L1365f1
	cmp r12b, bl
	je .L1365f1
	movzx edi, r12b
	call find_car_copy_of_player
	test rax, rax
	je .L1365f1
	cmp qword ptr [rax], r15
	je .L1365fd
.L1365f1:
	add r13, 168
	jmp .L1365c0
.L1365fa:
	xor r12d, r12d
.L1365fd:
	mov eax, r12d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_hit_player_id, . - get_hit_player_id
.endif

// Scales a float by 100 to 16 bits, with 0xFFFF for out of range.
.ifndef FROM_C_quantize_time_to_u16
	.section .text.quantize_time_to_u16,"ax",@progbits
	.globl quantize_time_to_u16
	.type quantize_time_to_u16,@function
quantize_time_to_u16:
	vmovss xmm1, dword ptr [rip + int_24094c]
	mov ecx, 65535
	vucomiss xmm1, xmm0
	vmulss xmm1, xmm0, dword ptr [rip + int_240a00]
	vcvttss2si eax, xmm1
	vxorps xmm1, xmm1, xmm1
	cmovbe eax, ecx
	vucomiss xmm0, xmm1
	cmovb eax, ecx
	ret
	.size quantize_time_to_u16, . - quantize_time_to_u16
.endif

// Sends a short message of kind 7 carrying one value.
.ifndef FROM_C_send_hit_notice
	.section .text.send_hit_notice,"ax",@progbits
	.globl send_hit_notice
	.type send_hit_notice,@function
send_hit_notice:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rbp - 12]
	mov byte ptr [rbx], dil
	mov byte ptr [rbx + 1], 0
	and word ptr [rbx + 2], 0
	call record_player_hit_time
	push 7
	pop rdi
	push 4
	pop rdx
	mov rsi, rbx
	call queue_outgoing_online_message
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size send_hit_notice, . - send_hit_notice
.endif

// Stores the time for a player id in a 32-slot table, replacing the oldest.
.ifndef FROM_C_record_player_hit_time
	.section .text.record_player_hit_time,"ax",@progbits
	.globl record_player_hit_time
	.type record_player_hit_time,@function
record_player_hit_time:
	push -1
	pop rdx
	mov rax, qword ptr [rip + online_local_packet]
	xor r8d, r8d
	mov ecx, edx
.L136a9a:
	cmp r8, 31
	ja .L136ab7
	test ecx, ecx
	jns .L136ab7
	cmp byte ptr [rax + 8*r8 + 6976], dil
	mov ecx, edx
	cmove ecx, r8d
	inc r8
	jmp .L136a9a
.L136ab7:
	xor edx, edx
	xor r8d, r8d
.L136abc:
	cmp r8, 31
	ja .L136ad8
	test ecx, ecx
	jns .L136ad8
	cmp dl, byte ptr [rax + 8*r8 + 6976]
	sbb ecx, ecx
	or ecx, r8d
	inc r8
	jmp .L136abc
.L136ad8:
	test ecx, ecx
	js .L136af5
.L136adc:
	cmp esi, 1
	movsxd rcx, ecx
	adc esi, 0
	mov byte ptr [rax + 8*rcx + 6976], dil
	mov dword ptr [rax + 8*rcx + 6980], esi
	ret
.L136af5:
	xor edx, edx
	xor ecx, ecx
.L136af9:
	cmp rdx, 31
	je .L136adc
	mov r9d, dword ptr [rax + 8*rdx + 6988]
	inc rdx
	mov r10d, ecx
	mov r8d, edx
	cmp r9d, dword ptr [rax + 8*r10 + 6980]
	js .L136b1d
	mov r8d, ecx
.L136b1d:
	mov ecx, r8d
	jmp .L136af9
	.size record_player_hit_time, . - record_player_hit_time
.endif

// Builds a 72-byte record of a shot and queues it.
.ifndef FROM_C_send_shot_record
	.section .text.send_shot_record,"ax",@progbits
	.globl send_shot_record
	.type send_shot_record,@function
send_shot_record:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 88
	vmovsd xmm0, qword ptr [rcx]
	vmovsd qword ptr [rbp - 96], xmm0
	vmovss xmm0, dword ptr [rcx + 8]
	vmovss dword ptr [rbp - 88], xmm0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	and dword ptr [rbp - 84], 0
	mov dword ptr [rbp - 80], esi
	and dword ptr [rbp - 76], 0
	vmovups ymmword ptr [rbp - 72], ymm0
	and qword ptr [rbp - 40], 0
	and dword ptr [rbp - 32], 0
	and word ptr [rbp - 28], 0
	mov byte ptr [rbp - 26], 0
	mov byte ptr [rbp - 25], dil
	test rdx, rdx
	je .L136e13
	mov eax, dword ptr [rdx + 412]
	xor ebx, ebx
	mov dword ptr [rbp - 76], eax
	vbroadcastsd ymm0, qword ptr [rdx + 400]
	vinsertps xmm1, xmm0, dword ptr [rdx + 468], 48
	vblendps ymm0, ymm0, ymm1, 15
	vbroadcastss ymm1, dword ptr [rdx + 228]
	vblendps ymm0, ymm0, ymm1, 16
	vmovsd xmm1, qword ptr [rdx + 212]
	vblendps ymm0, ymm0, ymm1, 3
	vbroadcastsd ymm1, qword ptr [rdx + 220]
	vblendps ymm0, ymm0, ymm1, 192
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovups ymmword ptr [rbp - 72], ymm0
	mov eax, dword ptr [rdx + 264]
	mov dword ptr [rbp - 40], eax
	mov rax, qword ptr [rdx + 168]
	mov qword ptr [rbp - 36], rax
	vmovsd xmm0, qword ptr [rdx + 128]
	vbroadcastss xmm2, dword ptr [rdx + 140]
	vxorps xmm1, xmm0, xmm1
	vmovshdup xmm3, xmm0
	vinsertps xmm1, xmm3, xmm1, 16
	vmulps xmm1, xmm2, xmm1
	vbroadcastss xmm2, dword ptr [rdx + 136]
	vfmadd213ps xmm2, xmm0, xmm1
	vaddps xmm1, xmm2, xmm2
	vmovss xmm2, dword ptr [rip + int_23fd6c]
	vmovlps qword ptr [rbp - 24], xmm1
	vmulps xmm1, xmm0, xmm0
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x6b,0x8f,0x10,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x62,0x90,0x10,0x00
.endif
	vmovss dword ptr [rbp - 16], xmm2
.L136daa:
	cmp rbx, 3
	je .L136e13
	vmovss xmm0, dword ptr [rbp + 4*rbx - 24]
	vmovss dword ptr [rbp - 12], xmm0
	vzeroupper
	call is_finite_float_118b6f
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovaps xmm0, xmm1
	cmp rbx, 2
	je .L136dd9
	vxorps xmm0, xmm0, xmm0
.L136dd9:
	test eax, eax
	je .L136de2
	vmovss xmm0, dword ptr [rbp - 12]
.L136de2:
	vminss xmm1, xmm1, xmm0
	vmulss xmm1, xmm1, dword ptr [rip + int_2403d8]
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vbroadcastss xmm2, dword ptr [rip + int_24027c]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vcvttss2si eax, xmm0
	mov byte ptr [rbp + rbx - 28], al
	inc rbx
	jmp .L136daa
.L136e13:
	push 6
	pop rdi
	lea rsi, [rbp - 96]
	push 72
	pop rdx
	vzeroupper
	call queue_outgoing_record
	mov rcx, qword ptr [rip + remote_model_table]
	add dword ptr [rcx + 10824], eax
	add rsp, 88
	pop rbx
	pop rbp
	ret
	.size send_shot_record, . - send_shot_record
.endif

// Checks whether the value at offset 196 is 6 or 10.
.ifndef FROM_C_is_state_six_or_ten
	.section .text.is_state_six_or_ten,"ax",@progbits
	.globl is_state_six_or_ten
	.type is_state_six_or_ten,@function
is_state_six_or_ten:
	mov ecx, dword ptr [rdi + 196]
	xor eax, eax
	add ecx, -6
	test ecx, 4294967291
	sete al
	ret
	.size is_state_six_or_ten, . - is_state_six_or_ten
.endif

// Stores an impact on a player in an eight-slot queue.
.ifndef FROM_C_queue_remote_impact
	.section .text.queue_remote_impact,"ax",@progbits
	.globl queue_remote_impact
	.type queue_remote_impact,@function
queue_remote_impact:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, rsi
	lea rsi, [rbp - 56]
	mov dword ptr [rbp - 52], r9d
	mov r15, r8
	vmovss dword ptr [rbp - 48], xmm1
	vmovss dword ptr [rbp - 44], xmm0
	mov r12d, ecx
	mov r13d, edx
	mov rbx, rdi
	call is_live_vehicle_pointer
	test eax, eax
	je .L136f31
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 48]
	mov rdi, r15
	mov rsi, rbx
	mov edx, r12d
	mov ecx, r13d
	mov r8, r14
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	vmovss dword ptr [rbp - 44], xmm0
	call apply_hit_on_target
	mov eax, 4672
	add rax, qword ptr [rip + remote_model_table]
	xor edx, edx
.L136ec6:
	lea rcx, [rdx + 48]
	cmp rcx, 432
	je .L136f31
	cmp qword ptr [rax + rdx], 0
	mov rdx, rcx
	jne .L136ec6
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 48]
	mov qword ptr [rax + rcx - 48], rbx
	mov edx, dword ptr [rbp - 56]
	mov dword ptr [rax + rcx - 40], edx
	mov dword ptr [rax + rcx - 36], r13d
	mov dword ptr [rax + rcx - 32], r12d
	vmovss dword ptr [rax + rcx - 12], xmm0
	vmovss dword ptr [rax + rcx - 8], xmm1
	test r15, r15
	je .L136f14
	mov dl, byte ptr [r15 + 28]
	jmp .L136f16
.L136f14:
	xor edx, edx
.L136f16:
	mov esi, dword ptr [rbp - 52]
	mov byte ptr [rax + rcx - 4], dl
	mov dword ptr [rax + rcx - 28], esi
	mov rdx, qword ptr [r14]
	mov qword ptr [rax + rcx - 24], rdx
	mov edx, dword ptr [r14 + 8]
	mov dword ptr [rax + rcx - 16], edx
.L136f31:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size queue_remote_impact, . - queue_remote_impact
.endif

// Fires another player's shot locally and marks the bullet as replayed.
.ifndef FROM_C_replay_remote_shot
	.section .text.replay_remote_shot,"ax",@progbits
	.globl replay_remote_shot
	.type replay_remote_shot,@function
replay_remote_shot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov r13d, dword ptr [rdi + 160]
	mov qword ptr [rbp - 56], rsi
	mov rbx, rdi
	xor r14d, r14d
	test ecx, ecx
	lea rsi, [rbp - 124]
	mov edi, r8d
	vmovss dword ptr [rbp - 84], xmm1
	vmovss dword ptr [rbp - 80], xmm0
	mov dword ptr [rbp - 72], r9d
	mov r12d, ecx
	mov qword ptr [rbp - 48], rdx
	mov dword ptr [rbp - 76], r8d
	sete r15b
	call read_weapon_stats
	test eax, eax
	je .L1371c5
	mov edi, r13d
	call is_instant_hit_weapon
	xor ecx, ecx
	test eax, eax
	vxorps xmm0, xmm0, xmm0
	sete cl
	vmovss xmm5, dword ptr [rbp + 4*rcx - 108]
	vucomiss xmm5, xmm0
	jbe .L1371c5
	vmulss xmm2, xmm5, dword ptr [rbp - 116]
	vmovss xmm3, dword ptr [rip + int_240a60]
	mov r14b, r15b
	lea rcx, [rip + online_combat_data_244260]
	mov dword ptr [rbp - 68], r13d
	vmovss xmm6, dword ptr [rcx + 4*r14]
	vmulss xmm0, xmm2, dword ptr [rbp - 112]
	vsubss xmm1, xmm2, xmm0
	vucomiss xmm3, xmm1
	jbe .L136ffc
	xor ecx, ecx
	vucomiss xmm6, xmm2
	setae cl
	vmovss xmm1, dword ptr [rbp + 4*rcx - 124]
	jmp .L137030
.L136ffc:
	vsubss xmm0, xmm6, xmm0
	vmovss xmm2, dword ptr [rbp - 124]
	vmovss xmm3, dword ptr [rbp - 120]
	vxorps xmm4, xmm4, xmm4
	vdivss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vsubss xmm3, xmm3, xmm2
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm4
	vandnps xmm1, xmm0, xmm1
	vfmadd213ss xmm1, xmm3, xmm2
.L137030:
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L1371c5
	lea r15, [rbp - 172]
	mov rdi, rbx
	vmovaps xmmword ptr [rbp - 160], xmm1
	vmovss dword ptr [rbp - 64], xmm5
	mov r13d, eax
	vmovss dword ptr [rbp - 60], xmm6
	mov rsi, r15
	call get_entity_coords_3d
	vmovss xmm0, dword ptr [rbp - 60]
	mov rsi, qword ptr [rbp - 48]
	lea r14, [rbp - 96]
	mov rdi, r15
	vaddss xmm0, xmm0, dword ptr [rip + int_240038]
	mov rdx, r14
	call compute_bullet_end_point
	mov rsi, qword ptr [rbp - 56]
	lea rdx, [rbp - 136]
	mov rdi, rbx
	call read_entity_velocity_if_physical
	xor ebx, ebx
.L13709a:
	cmp rbx, 12
	je .L137115
	test r12d, r12d
	mov rax, r15
	cmove rax, r14
	vmovss xmm0, dword ptr [rax + rbx]
	vmovss dword ptr [rbp - 56], xmm0
	vmovss xmm0, dword ptr [rbp + rbx - 136]
	vmovss dword ptr [rbp - 48], xmm0
	call is_finite_float_118b6f
	vmovss xmm0, dword ptr [rbp - 48]
	vmulss xmm1, xmm0, dword ptr [rip + int_2403e8]
	vxorps xmm0, xmm0, xmm0
	test eax, eax
	je .L1370e0
	vmovaps xmm0, xmm1
.L1370e0:
	vmovss xmm1, dword ptr [rip + int_240138]
	vbroadcastss xmm2, dword ptr [rip + int_24022c]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_24022c]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vaddss xmm0, xmm0, dword ptr [rbp - 56]
	vmovss dword ptr [rbp + rbx - 96], xmm0
	add rbx, 4
	jmp .L13709a
.L137115:
	vmovsd xmm0, qword ptr [rbp - 96]
	lea rbx, [rbp - 224]
	mov eax, dword ptr [rbp - 72]
	shl r13b, 4
	mov esi, dword ptr [rbp + 24]
	or r13b, 2
	mov rdi, rbx
	vmovsd qword ptr [rbx], xmm0
	vmovss xmm0, dword ptr [rbp - 88]
	vmovss dword ptr [rbx + 8], xmm0
	vmovss xmm0, dword ptr [rip + int_23ffdc]
	mov dword ptr [rbx + 12], eax
	mov eax, dword ptr [rbp - 76]
	and qword ptr [rbx + 16], 0
	vdivss xmm0, xmm0, dword ptr [rbp - 64]
	vmovss dword ptr [rbx + 24], xmm0
	and qword ptr [rbx + 28], 0
	and dword ptr [rbx + 36], 0
	and word ptr [rbx + 40], 0
	mov byte ptr [rbx + 42], 127
	mov byte ptr [rbx + 43], al
	mov byte ptr [rbx + 44], r13b
	mov byte ptr [rbx + 45], 0
	and word ptr [rbx + 46], 0
	call log_replayed_shot
	vmovss xmm0, dword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rbp - 84]
	mov rsi, qword ptr [rbp + 16]
	mov edx, dword ptr [rbp - 68]
	mov rdi, rbx
	xor ecx, ecx
	vdivss xmm0, xmm0, dword ptr [rbp - 160]
	call fire_replayed_bullet
	mov rdi, rbx
	call find_spawned_bullet
	test rax, rax
	je .L1371c5
	mov byte ptr [rax + 4398], 1
	mov dword ptr [rax + 4296], 1057971241
.L1371c5:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size replay_remote_shot, . - replay_remote_shot
.endif

// Raycasts toward a target and builds the hit, faking one if the ray misses.
.ifndef FROM_C_apply_hit_on_target
	.section .text.apply_hit_on_target,"ax",@progbits
	.globl apply_hit_on_target
	.type apply_hit_on_target,@function
apply_hit_on_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	cmp qword ptr [rip + online_hit_table], 0
	vmovss dword ptr [rbp - 68], xmm1
	vmovss dword ptr [rbp - 64], xmm0
	je .L1373aa
	mov r13, rdi
	mov rdi, rsi
	mov r15, r8
	mov r14d, ecx
	mov r12d, edx
	mov rbx, rsi
	call is_vehicle_with_physics
	test eax, eax
	je .L1373aa
	lea rsi, [rbp - 224]
	mov rdi, rbx
	call read_entity_bounds
	test eax, eax
	je .L1373aa
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 152]
	lea rdx, [rbp - 80]
	vmovss xmm0, dword ptr [rdi + 56]
	and qword ptr [rsi], 0
	vaddss xmm0, xmm0, dword ptr [rdi + 68]
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	vmovss dword ptr [rsi + 8], xmm0
	call add_bounds_centre_offset
	xor eax, eax
.L13726d:
	cmp rax, 3
	je .L13728a
	vmovss xmm0, dword ptr [rbp + 4*rax - 80]
	vsubss xmm0, xmm0, dword ptr [r15 + 4*rax]
	vmovss dword ptr [rbp + 4*rax - 56], xmm0
	inc rax
	jmp .L13726d
.L13728a:
	mov qword ptr [rbp - 88], r13
	mov r13d, r12d
	mov r12d, r14d
	lea r14, [rbp - 56]
	mov rdi, r14
	call get_length_via_dot
	mov rdi, r14
	vmovss dword ptr [rbp - 60], xmm0
	call normalize_vector
	test eax, eax
	jne .L1372bd
	and qword ptr [rbp - 56], 0
	mov dword ptr [rbp - 48], 3212836864
.L1372bd:
	vmovss xmm0, dword ptr [rbp - 60]
	mov r14d, r12d
	mov r12d, r13d
	mov r13, qword ptr [rbp - 88]
	xor eax, eax
	vmaxss xmm0, xmm0, dword ptr [rip + int_24033c]
.L1372d6:
	cmp rax, 3
	je .L1372f7
	vmovss xmm1, dword ptr [rbp + 4*rax - 56]
	vfnmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 80]
	vmovss dword ptr [rbp + 4*rax - 140], xmm1
	inc rax
	jmp .L1372d6
.L1372f7:
	lea rdi, [rbp - 140]
	lea rsi, [rbp - 80]
	lea rdx, [rbp - 128]
	call raycast_line
	test eax, eax
	je .L137322
	cmp qword ptr [rbp - 128], rbx
	mov eax, dword ptr [rbp - 96]
	sete cl
	test eax, eax
	setne dl
	test cl, dl
	jne .L137356
.L137322:
	xor eax, eax
	mov ecx, 2147483648
	mov dword ptr [rbp - 96], 1744947660
.L137330:
	cmp rax, 3
	je .L137351
	vmovss xmm0, dword ptr [r15 + 4*rax]
	mov edx, dword ptr [rbp + 4*rax - 56]
	xor edx, ecx
	vmovss dword ptr [rbp + 4*rax - 120], xmm0
	mov dword ptr [rbp + 4*rax - 108], edx
	inc rax
	jmp .L137330
.L137351:
	mov eax, 1744947660
.L137356:
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 68]
	lea rsi, [rbp - 288]
	mov rdi, rbx
	mov qword ptr [rsi], r13
	mov dword ptr [rsi + 8], r12d
	mov dword ptr [rsi + 12], 7
	mov dword ptr [rsi + 16], eax
	lea rax, [rbp - 120]
	vmovss dword ptr [rsi + 20], xmm0
	mov qword ptr [rsi + 24], rax
	lea rax, [rbp - 108]
	mov qword ptr [rsi + 32], rax
	lea rax, [rbp - 56]
	mov qword ptr [rsi + 40], rax
	mov qword ptr [rsi + 48], r15
	vmovss dword ptr [rsi + 56], xmm1
	mov dword ptr [rsi + 60], r14d
	call apply_damage_event
.L1373aa:
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_hit_on_target, . - apply_hit_on_target
.endif

// Builds a damage event for a hit entity and raises it through a native.
.ifndef FROM_C_apply_damage_event
	.section .text.apply_damage_event,"ax",@progbits
	.globl apply_damage_event
	.type apply_damage_event,@function
apply_damage_event:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 392
	vxorps xmm0, xmm0, xmm0
	mov r14, rsi
	mov rbx, rdi
	xor r12d, r12d
	vmovups ymmword ptr [rbp - 88], ymm0
	vmovups ymmword ptr [rbp - 152], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 320], ymm0
	vmovups ymmword ptr [rbp - 352], ymm0
	vmovups ymmword ptr [rbp - 384], ymm0
	vmovups ymmword ptr [rbp - 256], ymm0
	vmovups ymmword ptr [rbp - 288], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	mov r13, qword ptr [rsi + 48]
	mov r15d, dword ptr [rsi + 16]
	test r13, r13
	jne .L1376c5
	mov edi, r15d
	vzeroupper
	call find_hit_body_part
	cmp eax, 21
	jg .L1376af
	movsxd rdx, eax
	lea rax, [rip + online_combat_data_272d70]
	imul rcx, rdx, 12
	add rdx, -4
	mov esi, dword ptr [rcx + rax + 4]
	mov dword ptr [rbp - 52], esi
	cmp rdx, 18
	jb .L1376b3
	add rax, rcx
	mov eax, dword ptr [rax + 8]
	mov dword ptr [rbp - 48], eax
	push 2
	jmp .L1376b5
.L1376af:
	mov dword ptr [rbp - 52], r15d
.L1376b3:
	push 1
.L1376b5:
	pop r12
	mov eax, r12d
	inc r12d
	mov dword ptr [rbp + 4*rax - 52], 1970334199
.L1376c5:
	mov dword ptr [rbp - 104], r15d
	mov rax, qword ptr [r14 + 24]
	mov ecx, dword ptr [rax + 8]
	mov dword ptr [rbp - 80], ecx
	mov rax, qword ptr [rax]
	mov qword ptr [rbp - 88], rax
	test r13, r13
	jne .L1376ef
	mov edi, r15d
	vzeroupper
	call find_hit_body_part
	cmp eax, 8
	jl .L137700
.L1376ef:
	mov rax, qword ptr [r14 + 32]
	mov ecx, dword ptr [rax + 8]
	mov dword ptr [rbp - 64], ecx
	mov rax, qword ptr [rax]
	mov qword ptr [rbp - 72], rax
.L137700:
	mov rax, qword ptr [r14 + 40]
	lea rdx, [rbp - 320]
	mov ecx, dword ptr [rax + 8]
	mov dword ptr [rdx + 16], ecx
	mov rax, qword ptr [rax]
	mov qword ptr [rdx + 8], rax
	mov eax, dword ptr [r14 + 8]
	mov dword ptr [rdx + 24], eax
	mov eax, dword ptr [r14 + 20]
	mov dword ptr [rbp - 200], eax
	mov eax, dword ptr [r14 + 12]
	mov dword ptr [rbp - 192], eax
	mov byte ptr [rbp - 160], 1
	mov qword ptr [rbp - 144], rdx
	test r15d, r15d
	je .L137751
	lea rax, [rbp - 112]
	mov qword ptr [rbp - 152], rax
.L137751:
	test r12d, r12d
	je .L13778a
	lea rdi, [rbp - 248]
	lea rsi, [rbp - 52]
	mov dword ptr [rdi - 32], r12d
	shl r12d, 2
	mov dword ptr [rdi - 24], 4
	mov rdx, r12
	vzeroupper
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xbb,0x88,0xec,0xff
.else
	.byte 0x67,0xe8,0x32,0x85,0xec,0xff
.endif
	lea rax, [rbp - 288]
	mov qword ptr [rbp - 168], rax
.L13778a:
	test r13, r13
	je .L1377ba
	mov eax, dword ptr [r14 + 60]
	lea rcx, [rbp - 384]
	mov dword ptr [rcx + 24], eax
	mov rax, qword ptr [r13]
	mov qword ptr [rcx + 40], rax
	mov eax, dword ptr [r13 + 8]
	mov dword ptr [rcx + 48], eax
	mov eax, dword ptr [r14 + 56]
	mov qword ptr [rbp - 136], rcx
	mov dword ptr [rcx + 56], eax
.L1377ba:
	mov rax, qword ptr [r14]
	test rax, rax
	je .L1377ce
	vmovups xmm0, xmmword ptr [rax]
	vmovups xmmword ptr [rbp - 188], xmm0
.L1377ce:
	lea r14, [rbp - 224]
	mov rdi, rbx
	mov rsi, r14
	vzeroupper
	call get_entity_script_handle
	vmovaps xmm0, xmmword ptr [r14]
	lea rsi, [rbp - 432]
	lea rax, [rbp - 208]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rax
	mov eax, 4294967295
	mov qword ptr [rsi + 24], rax
	and qword ptr [rsi + 32], 0
	push 5
	pop rdx
	mov edi, GAME_4EF0C30
	call call_native_no_result_buffer
	mov rax, qword ptr [rip + online_hit_table]
	inc dword ptr [rax + 8692]
	add rsp, 392
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_damage_event, . - apply_damage_event
.endif

// Finds a hash in a 22-entry table and returns its index.
.ifndef FROM_C_find_hit_body_part
	.section .text.find_hit_body_part,"ax",@progbits
	.globl find_hit_body_part
	.type find_hit_body_part,@function
find_hit_body_part:
	lea rdx, [rip + online_combat_data_272d70]
	xor ecx, ecx
	push 22
	pop rax
.L13797a:
	cmp rcx, 22
	je .L13798f
	cmp dword ptr [rdx], edi
	je .L13798d
	inc rcx
	add rdx, 12
	jmp .L13797a
.L13798d:
	mov eax, ecx
.L13798f:
	ret
	.size find_hit_body_part, . - find_hit_body_part
.endif

// Computes a short, height-limited end point from start toward target.
.ifndef FROM_C_compute_bullet_end_point
	.section .text.compute_bullet_end_point,"ax",@progbits
	.globl compute_bullet_end_point
	.type compute_bullet_end_point,@function
compute_bullet_end_point:
	vmovss xmm3, dword ptr [rsi + 4]
	vmovss xmm1, dword ptr [rdi]
	vmovss xmm2, dword ptr [rsi]
	vsubss xmm3, xmm3, dword ptr [rdi + 4]
	vsubss xmm2, xmm2, xmm1
	vmulss xmm4, xmm3, xmm3
	vfmadd231ss xmm4, xmm2, xmm2
	vsqrtss xmm4, xmm4, xmm4
	vmaxss xmm4, xmm4, dword ptr [rip + int_2403e8]
	vdivss xmm2, xmm2, xmm4
	vminss xmm0, xmm0, xmm4
	vfmadd213ss xmm2, xmm0, xmm1
	vdivss xmm1, xmm3, xmm4
	vmovss dword ptr [rdx], xmm2
	vfmadd213ss xmm1, xmm0, dword ptr [rdi + 4]
	vmovss dword ptr [rdx + 4], xmm1
	vmovss xmm1, dword ptr [rdi + 8]
	vmovss xmm0, dword ptr [rsi + 8]
	vaddss xmm2, xmm1, dword ptr [rip + int_23fd90]
	vaddss xmm1, xmm1, dword ptr [rip + int_240980]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss dword ptr [rdx + 8], xmm0
	ret
	.size compute_bullet_end_point, . - compute_bullet_end_point
.endif

// Records a shot's position and weapon in a ring of sixteen.
.ifndef FROM_C_log_replayed_shot
	.section .text.log_replayed_shot,"ax",@progbits
	.globl log_replayed_shot
	.type log_replayed_shot,@function
log_replayed_shot:
	mov rax, qword ptr [rip + remote_model_table]
	mov ecx, dword ptr [rax + 13480]
	lea edx, [rcx + 1]
	and ecx, 15
	mov dword ptr [rax + 13480], edx
	imul rcx, rcx, 20
	mov edx, dword ptr [rdi + 8]
	mov dword ptr [rax + rcx + 520], edx
	mov rdx, qword ptr [rdi]
	mov qword ptr [rax + rcx + 512], rdx
	mov dword ptr [rax + rcx + 524], esi
	mov dl, byte ptr [rdi + 43]
	mov byte ptr [rax + rcx + 528], dl
	mov byte ptr [rax + rcx + 529], 1
	ret
	.size log_replayed_shot, . - log_replayed_shot
.endif

// Fires a game bullet for a remote player and keeps existing bullets apart.
.ifndef FROM_C_fire_replayed_bullet
	.section .text.fire_replayed_bullet,"ax",@progbits
	.globl fire_replayed_bullet
	.type fire_replayed_bullet,@function
fire_replayed_bullet:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 512
	mov ebx, 5056
	add rbx, qword ptr [rip + remote_model_table]
	mov r12d, ecx
	mov r15, rdi
	xor r14d, r14d
	vmovss dword ptr [rsp + 12], xmm1
	vmovss dword ptr [rsp + 20], xmm0
	mov dword ptr [rsp + 16], edx
	mov qword ptr [rsp + 24], rsi
.L137a98:
	cmp r14, 16
	je .L137b2b
	mov eax, GAME_DB44800
	mov r13, qword ptr [rax + 8*r14]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L137aca
	cmp byte ptr [r13 + 4403], 0
	mov eax, 0
	cmove rax, r13
	jmp .L137acc
.L137aca:
	xor eax, eax
.L137acc:
	mov rcx, rbx
	xor edx, edx
	mov qword ptr [rsp + 8*r14 + 352], rax
.L137ad9:
	test r12b, r12b
	je .L137b17
	test rax, rax
	je .L137b17
	cmp rdx, 16
	jae .L137b17
	cmp qword ptr [rcx], r13
	jne .L137b0b
	cmp byte ptr [rcx + 36], r12b
	jne .L137b0b
	mov esi, dword ptr [rcx + 8]
	cmp esi, dword ptr [r13 + 6760]
	jne .L137b0b
	and qword ptr [rsp + 8*r14 + 352], 0
	xor eax, eax
.L137b0b:
	inc rdx
	add rcx, 136
	jmp .L137ad9
.L137b17:
	test rax, rax
	je .L137b23
	mov byte ptr [rax + 4403], 1
.L137b23:
	inc r14
	jmp .L137a98
.L137b2b:
	xor esi, esi
	push 80
	pop rcx
	lea rdx, [rsp + 32]
	xor eax, eax
	vpbroadcastb xmm1, byte ptr [rip + online_combat_byte_24491f]
	mov rdi, rdx
	rep stosd dword ptr es:[rdi], eax
	movzx eax, byte ptr [r15 + 43]
	mov rbx, qword ptr [rsp + 24]
	mov dword ptr [rdx], eax
	mov rax, qword ptr [r15]
	mov qword ptr [rdx + 16], rax
	mov eax, dword ptr [r15 + 8]
	mov dword ptr [rdx + 24], eax
	vmovss xmm0, dword ptr [r15 + 24]
	vmovss dword ptr [rdx + 60], xmm0
	vmovss xmm0, dword ptr [rsp + 12]
	vmovss dword ptr [rdx + 64], xmm0
	vmovsd xmm0, qword ptr [r15 + 32]
	vmovsd qword ptr [rdx + 72], xmm0
	movzx eax, byte ptr [r15 + 44]
	vmovd xmm0, eax
	vpinsrb xmm0, xmm0, eax, 2
	vpinsrb xmm0, xmm0, eax, 4
	vpinsrb xmm0, xmm0, eax, 6
	vpmullw xmm0, xmm0, xmmword ptr [rip + online_combat_block_241ab0]
	vpshufb xmm0, xmm0, xmmword ptr [rip + online_combat_block_241410]
	vpand xmm0, xmm0, xmm1
	vmovd dword ptr [rdx + 84], xmm0
	vmovss xmm0, dword ptr [rip + int_2403d8]
.L137bbd:
	cmp rsi, 3
	je .L137bdf
	movsx eax, byte ptr [r15 + rsi + 40]
	vcvtsi2ss xmm1, xmm15, eax
	vdivss xmm1, xmm1, xmm0
	vmovss dword ptr [rsp + 4*rsi + 128], xmm1
	inc rsi
	jmp .L137bbd
.L137bdf:
	or dword ptr [rsp + 164], -1
	vmovss xmm2, dword ptr [rsp + 12]
	vmovss xmm1, dword ptr [rsp + 20]
	mov edi, GAME_EAB6F10
	mov eax, dword ptr [r15 + 20]
	mov dword ptr [rsp + 168], eax
	mov eax, dword ptr [rsp + 16]
	vmovq xmm0, qword ptr [r15 + 12]
	vpshufd xmm0, xmm0, 225
	vmovq qword ptr [rsp + 176], xmm0
	vpcmpeqd xmm0, xmm0, xmm0
	mov dword ptr [rsp + 200], eax
	mov eax, GAME_CODE_401050
	vmovdqu xmmword ptr [rsp + 212], xmm0
	mov dword ptr [rsp + 228], 8
	mov dword ptr [rsp + 300], 1065353216
	vmovss dword ptr [rsp + 304], xmm2
	vmovss dword ptr [rsp + 308], xmm1
	mov byte ptr [rsp + 328], -1
	mov byte ptr [rsp + 343], 1
	or dword ptr [rsp + 348], -1
	call rax
	test rbx, rbx
	je .L137c8a
	lea rdi, [rsp + 72]
	mov eax, GAME_CODE_C79890
	mov rsi, rbx
	call rax
.L137c8a:
	lea rdi, [rsp + 32]
	push 1
	pop rsi
	push 6
	pop rdx
	mov eax, GAME_CODE_86538D0
	call rax
	xor ebx, ebx
	lea r14, [rip + aP0]
	mov r15d, GAME_CODE_1C32910
.L137cab:
	cmp rbx, 4
	je .L137ccd
	movzx eax, byte ptr [rbx + r14]
	mov rdi, qword ptr [rsp + rax + 32]
	test rdi, rdi
	je .L137cc8
	lea rsi, [rsp + rax + 32]
	call r15
.L137cc8:
	inc rbx
	jmp .L137cab
.L137ccd:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
	xor eax, eax
.L137cdb:
	cmp rax, 16
	je .L137d08
	mov rcx, qword ptr [rsp + 8*rax + 352]
	test rcx, rcx
	je .L137d03
	mov edx, GAME_DB44800
	mov rdx, qword ptr [rdx + 8*rax]
	cmp rdx, rcx
	jne .L137d03
	mov byte ptr [rcx + 4403], 0
.L137d03:
	inc rax
	jmp .L137cdb
.L137d08:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size fire_replayed_bullet, . - fire_replayed_bullet
.endif

// Finds the new bullet object matching owner, frame and start position.
.ifndef FROM_C_find_spawned_bullet
	.section .text.find_spawned_bullet,"ax",@progbits
	.globl find_spawned_bullet
	.type find_spawned_bullet,@function
find_spawned_bullet:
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
	call read_game_frame_id
	mov qword ptr [rbp - 48], rax
	push 12
	pop r12
	xor r15d, r15d
.L137d3a:
	cmp r15, 16
	je .L137d89
	mov r13, qword ptr [8*r15 + GAME_DB44800]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L137d84
	movzx eax, byte ptr [r14 + 43]
	cmp dword ptr [r13], eax
	jne .L137d84
	mov eax, dword ptr [r13 + 6760]
	cmp eax, dword ptr [GAME_EB99610]
	jne .L137d84
	lea rdi, [r13 + 96]
	mov rsi, r14
	mov rdx, r12
	call memcmp
	test eax, eax
	cmove rbx, r13
.L137d84:
	inc r15
	jmp .L137d3a
.L137d89:
	mov rdi, qword ptr [rbp - 48]
	mov eax, GAME_CODE_13E65A0
	call rax
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_spawned_bullet, . - find_spawned_bullet
.endif

// Builds centre, axes and half sizes of a box from min and max.
.ifndef FROM_C_build_oriented_box
	.section .text.build_oriented_box,"ax",@progbits
	.globl build_oriented_box
	.type build_oriented_box,@function
build_oriented_box:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov r14, rdx
	mov r15, rsi
	mov rbx, rdi
	xor r12d, r12d
	vmovaps xmmword ptr [rbp - 48], xmm1
	vmovaps xmmword ptr [rbp - 64], xmm0
.L13c12b:
	vmovss xmm2, dword ptr [rip + int_23fd10]
	cmp r12, 12
	je .L13c19c
	vmovaps xmm0, xmm2
	test r12, r12
	je .L13c146
	vxorps xmm0, xmm0, xmm0
.L13c146:
	vmovaps xmm1, xmm2
	cmp r12, 4
	je .L13c154
	vxorps xmm1, xmm1, xmm1
.L13c154:
	cmp r12, 8
	je .L13c15e
	vxorps xmm2, xmm2, xmm2
.L13c15e:
	vinsertps xmm0, xmm0, xmm1, 28
	vinsertps xmm1, xmm0, xmm2, 40
	vmovaps xmm0, xmmword ptr [rbp - 48]
	call rotate_vector_by_quaternion
	vmovaps xmmword ptr [rbx + 4*r12 + 16], xmm0
	vmovss xmm0, dword ptr [r14 + r12]
	vsubss xmm0, xmm0, dword ptr [r15 + r12]
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	vmovss dword ptr [rbx + r12 + 64], xmm0
	add r12, 4
	jmp .L13c12b
.L13c19c:
	vmovsd xmm1, qword ptr [r15 + 4]
	vmovsd xmm2, qword ptr [r14 + 4]
	vmovss xmm0, dword ptr [r15]
	vaddss xmm0, xmm0, dword ptr [r14]
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	vaddps xmm1, xmm1, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_240138]
	vmulps xmm1, xmm1, xmm2
	vxorps xmm2, xmm2, xmm2
	vmovss xmm0, xmm2, xmm0
	vshufps xmm0, xmm0, xmm1, 76
	vshufps xmm1, xmm0, xmm0, 120
	vmovaps xmm0, xmmword ptr [rbp - 48]
	call rotate_vector_by_quaternion
	vaddps xmm0, xmm0, xmmword ptr [rbp - 64]
	vmovaps xmmword ptr [rbx], xmm0
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size build_oriented_box, . - build_oriented_box
.endif

// Tests two oriented boxes on 15 axes and returns the fraction of movement.
.ifndef FROM_C_sweep_box_against_box
	.section .text.sweep_box_against_box,"ax",@progbits
	.globl sweep_box_against_box
	.type sweep_box_against_box,@function
sweep_box_against_box:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	vmovaps xmm0, xmmword ptr [rsi]
	vmovss xmm2, dword ptr [rip + int_2408bc]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	mov rbx, rsi
	mov r14, rdi
	lea r15, [rdi + 16]
	xor r13d, r13d
	vsubps xmm0, xmm0, xmmword ptr [rdi]
	vmovss dword ptr [rbp - 44], xmm2
	vmovaps xmmword ptr [rbp - 96], xmm1
	vmovaps xmmword ptr [rbp - 112], xmm0
.L13c243:
	cmp r13, 15
	je .L13c39b
	cmp r13, 2
	ja .L13c262
	mov rax, r13
	shl rax, 4
	vmovaps xmm0, xmmword ptr [r15 + rax]
	jmp .L13c2a2
.L13c262:
	cmp r13, 5
	ja .L13c277
	mov rax, r13
	shl rax, 4
	vmovaps xmm0, xmmword ptr [rbx + rax - 32]
	jmp .L13c2a2
.L13c277:
	lea eax, [r13 - 6]
	mov cl, 3
	lea rdx, [rbx + 16]
	movzx eax, al
	div cl
	movzx ecx, ah
	shl ecx, 4
	vmovaps xmm1, xmmword ptr [rdx + rcx]
	movzx eax, al
	shl eax, 4
	vmovaps xmm0, xmmword ptr [r15 + rax]
	call cross_product
.L13c2a2:
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	call dot_product_4d
	vmovss xmm2, dword ptr [rip + int_2403c8]
	vmovaps xmm1, xmm0
	vucomiss xmm2, xmm1
	ja .L13c393
	vmovss dword ptr [rbp - 48], xmm1
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	call dot_product_4d
	vorps xmm3, xmm0, xmmword ptr [rbp - 96]
	push -12
	pop r12
.L13c2e3:
	test r12, r12
	je .L13c372
	vmovss xmm0, dword ptr [r14 + r12 + 76]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vmovaps xmmword ptr [rbp - 144], xmm3
	vmovss dword ptr [rbp - 56], xmm0
	vmovaps xmm0, xmmword ptr [r14 + 4*r12 + 64]
	call dot_product_4d
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vandps xmm0, xmm0, xmm1
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vmovaps xmmword ptr [rbp - 128], xmm0
	vmovss xmm0, dword ptr [rbx + r12 + 76]
	vmovss dword ptr [rbp - 52], xmm0
	vmovaps xmm0, xmmword ptr [rbx + 4*r12 + 64]
	call dot_product_4d
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovaps xmm2, xmmword ptr [rbp - 128]
	vmovaps xmm3, xmmword ptr [rbp - 144]
	add r12, 4
	vandps xmm0, xmm0, xmm1
	vmulss xmm0, xmm0, dword ptr [rbp - 52]
	vfmadd231ss xmm0, xmm2, dword ptr [rbp - 56]
	vaddss xmm3, xmm3, xmm0
	jmp .L13c2e3
.L13c372:
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, xmm3
	jae .L13c3a0
	vsqrtss xmm0, xmm15, dword ptr [rbp - 48]
	vmovss xmm1, dword ptr [rbp - 44]
	vdivss xmm0, xmm3, xmm0
	vminss xmm1, xmm0, xmm1
	vmovss dword ptr [rbp - 44], xmm1
.L13c393:
	inc r13
	jmp .L13c243
.L13c39b:
	vmovss xmm0, dword ptr [rbp - 44]
.L13c3a0:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sweep_box_against_box, . - sweep_box_against_box
.endif

// Corrects a contact point for the car's movement and checks it lies in bounds.
.ifndef FROM_C_compute_contact_local_point
	.section .text.compute_contact_local_point,"ax",@progbits
	.globl compute_contact_local_point
	.type compute_contact_local_point,@function
compute_contact_local_point:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	and dword ptr [rbp - 72], 0
	and qword ptr [rbp - 80], 0
	vxorps xmm0, xmm0, xmm0
	mov rbx, r8
	mov r13d, ecx
	mov r15, rdx
	mov r14, rsi
	mov r12, rdi
	vmovaps xmmword ptr [rbp - 64], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 44], xmm0
	test ecx, ecx
	je .L13cc5c
	vmovss xmm0, dword ptr [GAME_EB9961C]
.L13cc5c:
	lea rsi, [rbp - 176]
	mov rdi, r12
	vmovss dword ptr [rbp - 96], xmm0
	call get_entity_script_handle
	test r13d, r13d
	je .L13cd2b
	vmovss xmm1, dword ptr [rbp - 96]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L13cd2b
	vmovss xmm0, dword ptr [rip + int_2402c0]
	vucomiss xmm0, xmm1
	jbe .L13cd2b
	lea rsi, [rbp - 176]
	lea r13, [rbp - 80]
	vxorps xmm0, xmm0, xmm0
	mov rdi, r12
	vmovaps xmm1, xmmword ptr [rsi]
	mov rdx, r13
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovaps xmmword ptr [rbp - 112], xmm1
	vzeroupper
	call read_entity_velocity_if_physical
	vmovss xmm1, dword ptr [r13 + 4]
	vmovss xmm0, dword ptr [r13]
	vmovss xmm2, dword ptr [r13 + 8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd213ss xmm2, xmm2, xmm1
	vucomiss xmm2, dword ptr [rip + int_2403c8]
	jbe .L13cd21
	lea rsi, [rbp - 112]
	push 2
	pop rdx
	lea r12, [rbp - 144]
	mov edi, NATIVE_GET_ENTITY_ROTATION_VELOCITY
	mov rcx, r12
	call call_native_with_result
	mov rax, qword ptr [r12]
	mov ecx, dword ptr [r12 + 8]
	mov qword ptr [rbp - 64], rax
	mov dword ptr [rbp - 56], ecx
.L13cd21:
	vmovss xmm0, dword ptr [rbp - 96]
	vmovss dword ptr [rbp - 44], xmm0
.L13cd2b:
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	xor r12d, r12d
	vmovaps xmmword ptr [rbp - 160], xmm0
.L13cd3f:
	cmp r12, 3
	je .L13cd9d
	vmovss xmm0, dword ptr [r15 + 4*r12]
	vsubss xmm0, xmm0, dword ptr [r14 + 4*r12 + 36]
	vmovss dword ptr [rbp + 4*r12 - 144], xmm0
	vmovss xmm0, dword ptr [rbp + 4*r12 - 64]
	vmovaps xmmword ptr [rbp - 96], xmm0
	call is_finite_float_118b6f
	test eax, eax
	je .L13cd8d
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vandps xmm0, xmm1, xmmword ptr [rbp - 160]
	vcmpltss xmm0, xmm0, dword ptr [rip + int_2402c8]
	vandps xmm0, xmm0, xmm1
	jmp .L13cd91
.L13cd8d:
	vxorps xmm0, xmm0, xmm0
.L13cd91:
	vmovss dword ptr [rbp + 4*r12 - 64], xmm0
	inc r12
	jmp .L13cd3f
.L13cd9d:
	xor eax, eax
	push 2
	pop rcx
.L13cda2:
	cmp rax, 3
	je .L13ce00
	lea rdx, [rax + 1]
	mov esi, 0
	lea edi, [rax - 1]
	cmp rdx, 3
	cmovne rsi, rdx
	cmp rdx, 1
	cmove rdi, rcx
	vmovss xmm0, dword ptr [rbp + 4*rsi - 64]
	vmovss xmm1, dword ptr [rbp + 4*rdi - 144]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 80]
	vmovss xmm0, dword ptr [rbp + 4*rdi - 64]
	vfnmadd132ss xmm0, xmm1, dword ptr [rbp + 4*rsi - 144]
	vmovss xmm1, dword ptr [rbp - 44]
	vfmadd213ss xmm0, xmm1, dword ptr [r15 + 4*rax]
	vmovss dword ptr [rbp + 4*rax - 112], xmm0
	mov rax, rdx
	jmp .L13cda2
.L13ce00:
	lea rsi, [rbp - 112]
	mov rdi, r14
	mov rdx, rbx
	call world_to_local_point
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov rdi, r14
	mov rsi, rbx
	call is_point_inside_bounds
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size compute_contact_local_point, . - compute_contact_local_point
.endif

// Sends the queued hit points to their owner and resets the count.
.ifndef FROM_C_flush_pending_hit_record
	.section .text.flush_pending_hit_record,"ax",@progbits
	.globl flush_pending_hit_record
	.type flush_pending_hit_record,@function
flush_pending_hit_record:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14b, byte ptr [rdi + 19]
	test r14b, r14b
	je .L13cea0
	movzx eax, word ptr [rdi + 16]
	mov rbx, rdi
	cmp ax, 61440
	setb cl
	test ax, 1020
	sete dl
	or dl, cl
	jne .L13ce74
	movzx edi, byte ptr [rsi + 53]
	mov ecx, 2050
	bextr esi, eax, ecx
	call can_players_interact
	test eax, eax
	je .L13ce9c
.L13ce74:
	movzx eax, r14b
	imul eax, eax, 6
	add al, 24
	movzx edx, al
	push 10
	pop rdi
	mov rsi, rbx
	call queue_outgoing_record
	test eax, eax
	je .L13ce9c
	mov rax, qword ptr [rip + online_hit_table]
	inc dword ptr [rax + 8676]
.L13ce9c:
	mov byte ptr [rbx + 19], 0
.L13cea0:
	pop rbx
	pop r14
	pop rbp
	ret
	.size flush_pending_hit_record, . - flush_pending_hit_record
.endif

// Finds where our vehicle struck another player's and queues the dents.
.ifndef FROM_C_detect_vehicle_impacts
	.section .text.detect_vehicle_impacts,"ax",@progbits
	.globl detect_vehicle_impacts
	.type detect_vehicle_impacts,@function
detect_vehicle_impacts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 728
	mov r15d, dword ptr [rdi + 8]
	mov qword ptr [rbp - 280], rdi
	mov rdi, rsi
	mov r13d, edx
	mov r14, rsi
	call get_entity_network_id
	mov word ptr [rbp - 46], ax
	test ax, ax
	je .L13d0df
	mov rdi, r14
	call is_vehicle_with_physics
	test eax, eax
	je .L13d0df
	lea rsi, [rbp - 568]
	mov rdi, r14
	call read_entity_bounds
	test eax, eax
	je .L13d0df
	lea rbx, [rbp - 496]
	mov rdi, r14
	mov rsi, rbx
	call get_entity_script_handle
	lea r12, [rbp - 96]
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r12
	call read_entity_velocity_if_physical
	mov rdi, r14
	mov rsi, r12
	mov edx, r15d
	call get_recent_entity_velocity
	mov qword ptr [rbp - 104], rax
	test r13d, r13d
	je .L13d0f1
	vmovss xmm1, dword ptr [rbp - 92]
	vmovss xmm0, dword ptr [rbp - 96]
	vmovss xmm3, dword ptr [rbp - 88]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd213ss xmm3, xmm3, xmm1
	vucomiss xmm2, xmm3
	jbe .L13d0f1
	mov rdi, qword ptr [rbp - 104]
	mov rsi, rdi
	call dot_product
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm1, xmm0
	jbe .L13d0f1
.L13d0df:
	add rsp, 728
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L13d0f1:
	call refresh_player_position_table
	xor ebx, ebx
	mov dword ptr [rbp - 140], eax
	mov dword ptr [rbp - 52], 0
.L13d105:
	movsxd r11, dword ptr [rbp - 52]
	cmp ebx, dword ptr [rbp - 140]
	je .L13d912
	vmovss xmm0, dword ptr [rip + int_240040]
	mov edi, ebx
	lea rsi, [rbp - 532]
	mov qword ptr [rbp - 296], r11
	call is_player_near_point
	test eax, eax
	je .L13d508
	mov edi, ebx
	call get_vehicle_by_pool_index
	test rax, rax
	je .L13d508
	mov rdi, rax
	cmp rax, r14
	je .L13d508
	mov rax, qword ptr [rip + online_hit_table]
	cmp rdi, qword ptr [rax + 8640]
	je .L13d508
	cmp dword ptr [rbp - 52], 8
	je .L13d508
	mov qword ptr [rbp - 64], rdi
	call get_entity_network_id
	test ax, ax
	je .L13d508
	movzx edi, ax
	mov dword ptr [rbp - 84], eax
	call is_network_id_current
	cmp eax, r13d
	jne .L13d508
	mov r12d, r15d
	mov r15d, r13d
	mov r13, qword ptr [rbp - 64]
	mov rdi, r13
	call is_vehicle_with_physics
	test eax, eax
	je .L13d4e3
	mov rdi, r13
	lea rsi, [rbp - 424]
	call read_entity_bounds
	test eax, eax
	je .L13d4e3
	vmovss xmm1, dword ptr [rbp - 512]
	vmovss xmm2, dword ptr [rbp - 376]
	vmovss xmm0, dword ptr [rbp - 520]
	vmovss xmm3, dword ptr [rip + int_2408bc]
	xor r13d, r13d
	mov dword ptr [rbp - 76], r15d
	mov dword ptr [rbp - 80], r12d
	mov qword ptr [rbp - 176], r14
	mov qword ptr [rbp - 288], rbx
	vmovss dword ptr [rbp - 132], xmm1
	vmovss xmm1, dword ptr [rbp - 368]
	vmovss dword ptr [rbp - 120], xmm2
	vmovss xmm2, dword ptr [rbp - 508]
	vmovss dword ptr [rbp - 136], xmm0
	vmovss dword ptr [rbp - 116], xmm1
	vmovss xmm1, dword ptr [rbp - 364]
	vmovss dword ptr [rbp - 128], xmm2
	vmovss xmm2, dword ptr [rbp - 500]
	vmovss dword ptr [rbp - 112], xmm1
	vmovss xmm1, dword ptr [rbp - 356]
	vmovss dword ptr [rbp - 124], xmm2
	vmovss dword ptr [rbp - 108], xmm1
.L13d25a:
	lea rcx, [rbp - 424]
	cmp r13d, 2
	je .L13d4eb
	vmovss xmm0, dword ptr [rbp - 136]
	mov rdx, rcx
	lea rax, [rbp - 568]
	lea r12, [rbp - 508]
	lea r14, [rbp - 520]
	vmovaps xmmword ptr [rbp - 272], xmm0
	vmovss xmm0, dword ptr [rbp - 128]
	test r13d, r13d
	cmove rdx, rax
	cmove rax, rcx
	mov qword ptr [rbp - 72], rax
	lea rax, [rbp - 364]
	mov qword ptr [rbp - 304], rdx
	cmove r12, rax
	lea rax, [rbp - 376]
	cmove r14, rax
	je .L13d2d8
	vmovss xmm0, dword ptr [rbp - 120]
	vmovaps xmmword ptr [rbp - 272], xmm0
	vmovss xmm0, dword ptr [rbp - 112]
.L13d2d8:
	vmovss xmm1, dword ptr [rbp - 132]
	vmovss xmm2, dword ptr [rbp - 124]
	je .L13d2f1
	vmovss xmm1, dword ptr [rbp - 116]
	vmovss xmm2, dword ptr [rbp - 108]
.L13d2f1:
	vsubss xmm2, xmm2, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x15,0x6a,0x32,0x10,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x15,0x5d,0x33,0x10,0x00
.endif
	vsubss xmm0, xmm0, dword ptr [rbp - 272]
	xor r15d, r15d
	vmovaps xmmword ptr [rbp - 464], xmm0
	vmovss dword ptr [rbp - 144], xmm2
.L13d319:
	cmp r15, 12
	je .L13d4d4
	mov rdi, qword ptr [rbp - 304]
	vmovss dword ptr [rbp - 44], xmm3
	lea rax, [rip + online_combat_data_272f00]
	vmovaps xmm3, xmmword ptr [rbp - 464]
	vmovaps xmm4, xmmword ptr [rbp - 272]
	lea rbx, [rbp - 168]
	lea rsi, [rbp - 352]
	vmovsd xmm2, qword ptr [rax + 8*r15]
	mov rdx, rbx
	vmovss xmm0, dword ptr [rdi + 52]
	vmovss xmm1, dword ptr [rdi + 64]
	vsubss xmm1, xmm1, xmm0
	vinsertps xmm0, xmm4, xmm0, 16
	vinsertps xmm1, xmm3, xmm1, 16
	vfmadd231ps xmm0, xmm2, xmm1
	vmovss xmm1, dword ptr [rbp - 144]
	vmovlps qword ptr [rbp - 352], xmm0
	vmovss dword ptr [rbp - 344], xmm1
	call add_bounds_centre_offset
	mov rdi, qword ptr [rbp - 72]
	mov rsi, rbx
	lea rdx, [rbp - 224]
	call world_to_local_point
	xor eax, eax
.L13d3ae:
	cmp rax, 2
	je .L13d3df
	vmovss xmm0, dword ptr [rbp + 4*rax - 224]
	vmovss xmm2, dword ptr [r14 + 4*rax]
	vsubss xmm1, xmm0, dword ptr [r12 + 4*rax]
	vsubss xmm0, xmm2, xmm0
	vmaxss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp + 4*rax - 232], xmm0
	inc rax
	jmp .L13d3ae
.L13d3df:
	vmovss xmm0, dword ptr [rbp - 232]
	vmovss xmm1, dword ptr [rbp - 228]
	xor ecx, ecx
	vucomiss xmm1, xmm0
	seta cl
	imul rax, rcx, 12
	shl ecx, 2
	add rax, qword ptr [rbp - 72]
	vmovss xmm2, dword ptr [rbp + rcx - 224]
	vmovss xmm4, dword ptr [r14 + rcx]
	vsubss xmm3, xmm2, dword ptr [r12 + rcx]
	xor ecx, ecx
	vsubss xmm2, xmm4, xmm2
	vcmpltss xmm2, xmm2, xmm3
.L13d423:
	cmp rcx, 3
	je .L13d44f
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
	vmovss xmm4, dword ptr [rax + 4*rcx]
	vxorps xmm3, xmm4, xmm3
	vblendvps xmm3, xmm3, xmm4, xmm2
	vmovss dword ptr [rbp + 4*rcx - 156], xmm3
	inc rcx
	jmp .L13d423
.L13d44f:
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm1, xmm2
	jbe .L13d46e
	vucomiss xmm0, xmm2
	jbe .L13d46e
	vmulss xmm1, xmm1, xmm1
	vfmadd213ss xmm0, xmm0, xmm1
	vsqrtss xmm0, xmm0, xmm0
	jmp .L13d472
.L13d46e:
	vmaxss xmm0, xmm1, xmm0
.L13d472:
	vmovss xmm3, dword ptr [rbp - 44]
	vaddss xmm1, xmm3, dword ptr [rip + int_23fe84]
	vucomiss xmm0, xmm1
	jae .L13d4cc
	xor eax, eax
.L13d487:
	cmp rax, 3
	je .L13d4c8
	vmovss xmm1, dword ptr [rbp + 4*rax - 168]
	vmovss dword ptr [rbp + 4*rax - 248], xmm1
	vmovss xmm1, dword ptr [rbp + 4*rax - 156]
	test r13d, r13d
	jne .L13d4ba
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vxorps xmm1, xmm1, xmm2
.L13d4ba:
	vmovss dword ptr [rbp + 4*rax - 436], xmm1
	inc rax
	jmp .L13d487
.L13d4c8:
	vmovaps xmm3, xmm0
.L13d4cc:
	inc r15
	jmp .L13d319
.L13d4d4:
	mov rbx, qword ptr [rbp - 288]
	inc r13d
	jmp .L13d25a
.L13d4e3:
	mov r13d, r15d
	mov r15d, r12d
	jmp .L13d504
.L13d4eb:
	vucomiss xmm3, dword ptr [rip + int_23fd78]
	jbe .L13d50f
	mov r14, qword ptr [rbp - 176]
	mov r15d, dword ptr [rbp - 80]
	mov r13d, dword ptr [rbp - 76]
.L13d504:
	lea r12, [rbp - 96]
.L13d508:
	inc ebx
	jmp .L13d105
.L13d50f:
	mov r12, qword ptr [rbp - 64]
	lea r14, [rbp - 480]
	vmovss dword ptr [rbp - 44], xmm3
	mov rsi, r14
	mov rdi, r12
	call get_entity_script_handle
	mov rsi, r14
	lea r14, [rbp - 316]
	mov rdi, r12
	mov rdx, r14
	call read_entity_velocity_if_physical
	mov r15d, dword ptr [rbp - 80]
	mov rdi, r12
	mov rsi, r14
	mov edx, r15d
	call get_recent_entity_velocity
	vmovss xmm2, dword ptr [rip + int_2407e0]
	vmovss xmm0, dword ptr [rbp - 44]
	imul rdx, qword ptr [rbp - 296], 24
	inc dword ptr [rbp - 52]
	mov rcx, qword ptr [rbp - 316]
	mov esi, dword ptr [rbp - 308]
	mov r14, qword ptr [rbp - 176]
	mov r13d, dword ptr [rbp - 76]
	vucomiss xmm0, xmm2
	mov qword ptr [rbp + rdx - 768], r12
	lea r12, [rbp - 96]
	mov qword ptr [rbp + rdx - 760], rcx
	mov dword ptr [rbp + rdx - 752], esi
	ja .L13d508
	vmovss xmm0, dword ptr [rbp - 380]
	vmovss xmm3, dword ptr [rbp - 240]
	vaddss xmm1, xmm0, dword ptr [rbp - 356]
	vaddss xmm1, xmm1, xmm2
	vucomiss xmm3, xmm1
	ja .L13d508
	vaddss xmm0, xmm0, dword ptr [rbp - 368]
	vaddss xmm0, xmm0, dword ptr [rip + int_240848]
	vucomiss xmm0, xmm3
	ja .L13d508
	vmovaps xmm0, xmmword ptr [rbp - 496]
	vmovaps xmm1, xmmword ptr [rbp - 480]
	vmovss dword ptr [rbp - 44], xmm3
	mov qword ptr [rbp - 72], rax
	mov edi, NATIVE_IS_ENTITY_TOUCHING_ENTITY
	lea rsi, [rbp - 352]
	vmovaps xmmword ptr [rbp - 336], xmm1
	vmovaps xmmword ptr [rbp - 352], xmm0
	push 4
	pop rdx
	call call_native_no_result_buffer
	test al, 1
	je .L13d508
	mov rax, qword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 72]
	lea rdi, [rbp - 168]
	vmovsd xmm0, qword ptr [rax]
	vmovsd xmm1, qword ptr [rcx]
	vsubps xmm0, xmm0, xmm1
	vmovlps qword ptr [rbp - 168], xmm0
	vmovss xmm0, dword ptr [rax + 8]
	vsubss xmm0, xmm0, dword ptr [rcx + 8]
	vmovss dword ptr [rbp - 160], xmm0
	call get_length_via_dot
	vmovss xmm1, dword ptr [rbp - 44]
	mov rax, qword ptr [rip + online_hit_table]
	movzx r10d, word ptr [rbp - 46]
	mov r11d, dword ptr [rbp - 84]
	xor edx, edx
	xor edi, edi
	lea rsi, [rax + 7456]
	lea rcx, [rax + 7464]
.L13d68c:
	mov r8d, edi
	cmp rdx, 16
	je .L13d6e0
	movzx r9d, word ptr [rcx - 8]
	cmp r9w, r10w
	jne .L13d6a7
	cmp word ptr [rcx - 6], r11w
	je .L13d705
.L13d6a7:
	cmp r9w, r11w
	jne .L13d6b4
	cmp word ptr [rcx - 6], r10w
	je .L13d705
.L13d6b4:
	imul r8, r8, 12
	cmp word ptr [rsi + r8], 0
	je .L13d6d7
	test r9w, r9w
	je .L13d6d5
	add r8, rsi
	mov r8d, dword ptr [r8 + 8]
	sub r8d, dword ptr [rcx]
	test r8d, r8d
	jle .L13d6d7
.L13d6d5:
	mov edi, edx
.L13d6d7:
	inc rdx
	add rcx, 12
	jmp .L13d68c
.L13d6e0:
	vucomiss xmm0, dword ptr [rip + int_2407dc]
	jb .L13d508
	imul rcx, r8, 12
	mov rdx, r8
	mov word ptr [rsi + rcx], r10w
	mov word ptr [rax + rcx + 7458], r11w
	jmp .L13d728
.L13d705:
	vucomiss xmm0, dword ptr [rip + int_2407dc]
	jae .L13d717
	mov dword ptr [rcx], r15d
	jmp .L13d508
.L13d717:
	mov esi, r15d
	sub esi, dword ptr [rcx]
	cmp esi, 300
	jbe .L13d8ef
.L13d728:
	imul rcx, rdx, 12
	mov dword ptr [rax + rcx + 7464], r15d
	mov dword ptr [rax + rcx + 7460], r15d
.L13d73c:
	mov rcx, qword ptr [rbp - 64]
	test r13d, r13d
	lea rsi, [rax + 7656]
	cmovne rcx, r14
	xor edx, edx
	xor edi, edi
	mov qword ptr [rbp - 64], rcx
	lea rcx, [rax + 7648]
.L13d75d:
	cmp rdx, 8
	je .L13d79c
	mov r9, qword ptr [rsi - 8]
	cmp r9, qword ptr [rbp - 64]
	je .L13d79a
	mov r8d, edi
	shl r8, 4
	cmp qword ptr [rcx + r8], 0
	je .L13d791
	test r9, r9
	je .L13d78f
	add r8, rcx
	mov r8d, dword ptr [r8 + 8]
	sub r8d, dword ptr [rsi]
	test r8d, r8d
	jle .L13d791
.L13d78f:
	mov edi, edx
.L13d791:
	inc rdx
	add rsi, 16
	jmp .L13d75d
.L13d79a:
	mov edi, edx
.L13d79c:
	mov rsi, qword ptr [rbp - 64]
	movsxd rdx, edi
	shl rdx, 4
	mov qword ptr [rcx + rdx], rsi
	mov dword ptr [rax + rdx + 7656], r15d
	inc dword ptr [rax + 8708]
	test r13d, r13d
	jne .L13d508
	cmp r11w, 61440
	jb .L13d7fa
	mov rax, qword ptr [rbp - 280]
	movzx edi, byte ptr [rax + 53]
	mov eax, 2050
	bextr esi, r11d, eax
	call can_players_interact
	vmovss xmm1, dword ptr [rbp - 44]
	movzx r10d, word ptr [rbp - 46]
	mov r11d, dword ptr [rbp - 84]
	test eax, eax
	je .L13d508
.L13d7fa:
	vmovsd xmm0, qword ptr [rbp - 248]
	lea rdi, [rbp - 424]
	lea rsi, [rbp - 248]
	lea rdx, [rbp - 156]
	vmovsd qword ptr [rbp - 224], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 216], xmm1
	mov dword ptr [rbp - 212], 3471980635
	mov word ptr [rbp - 208], r11w
	mov word ptr [rbp - 206], r10w
	and dword ptr [rbp - 204], 0
	and word ptr [rbp - 200], 0
	and dword ptr [rbp - 198], 0
	vmovups xmmword ptr [rbp - 194], xmm0
	and word ptr [rbp - 178], 0
	call world_to_local_point
	lea rdi, [rbp - 156]
	lea rsi, [rbp - 204]
	call pack_vector_millimetres
	test eax, eax
	je .L13d508
	lea rdi, [rbp - 424]
	lea rsi, [rbp - 436]
	lea rdx, [rbp - 156]
	call rotate_into_local_space
	lea rdi, [rbp - 156]
	lea rsi, [rbp - 198]
	call pack_vector_int8
	mov rdi, qword ptr [rbp - 104]
	lea rsi, [rbp - 194]
	call pack_velocity_int16
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rbp - 188]
	call pack_velocity_int16
	push 11
	pop rdi
	lea rsi, [rbp - 224]
	push 48
	pop rdx
	call queue_outgoing_record
	jmp .L13d508
.L13d8ef:
	mov edx, dword ptr [rcx - 4]
	mov esi, r15d
	mov dword ptr [rcx], r15d
	sub esi, edx
	cmp esi, 1001
	cmovae edx, r15d
	mov dword ptr [rcx - 4], edx
	jae .L13d73c
	jmp .L13d508
.L13d912:
	mov rax, qword ptr [rip + online_hit_table]
	lea rcx, [rax + 7776]
	push -1
	pop rdx
	push -1
	pop rsi
.L13d926:
	cmp rdx, r11
	jge .L13d0df
	mov rdi, r14
	test rdx, rdx
	js .L13d943
	imul rdi, rdx, 24
	mov rdi, qword ptr [rbp + rdi - 768]
.L13d943:
	mov r9, rcx
	xor r10d, r10d
	mov r8d, esi
.L13d94c:
	cmp r10, 15
	ja .L13d96a
	test r8d, r8d
	jns .L13d96a
	cmp qword ptr [r9], rdi
	mov r8d, esi
	cmove r8d, r10d
	inc r10
	add r9, 24
	jmp .L13d94c
.L13d96a:
	test r8d, r8d
	jns .L13d985
	mov r8d, dword ptr [rax + 8652]
	lea r9d, [r8 + 1]
	and r8d, 15
	mov dword ptr [rax + 8652], r9d
.L13d985:
	mov r8d, r8d
	imul r9, rdx, 24
	imul r8, r8, 24
	test rdx, rdx
	mov qword ptr [rcx + r8], rdi
	lea rdi, [rbp + r9 - 760]
	mov dword ptr [rax + r8 + 7796], r15d
	cmovs rdi, r12
	inc rdx
	mov r9, qword ptr [rdi]
	mov qword ptr [rax + r8 + 7784], r9
	mov edi, dword ptr [rdi + 8]
	mov dword ptr [rax + r8 + 7792], edi
	jmp .L13d926
	.size detect_vehicle_impacts, . - detect_vehicle_impacts
.endif

// Returns the velocity cached for an entity within 150 frames.
.ifndef FROM_C_get_recent_entity_velocity
	.section .text.get_recent_entity_velocity,"ax",@progbits
	.globl get_recent_entity_velocity
	.type get_recent_entity_velocity,@function
get_recent_entity_velocity:
	mov rcx, qword ptr [rip + online_hit_table]
	mov rax, rsi
	xor esi, esi
.L13d9d5:
	cmp rsi, 384
	je .L13da0a
	cmp qword ptr [rcx + rsi + 7776], rdi
	jne .L13d9fc
	mov r8d, edx
	sub r8d, dword ptr [rcx + rsi + 7796]
	cmp r8d, 150
	jb .L13da02
.L13d9fc:
	add rsi, 24
	jmp .L13d9d5
.L13da02:
	lea rax, [rcx + rsi + 7784]
.L13da0a:
	ret
	.size get_recent_entity_velocity, . - get_recent_entity_velocity
.endif

// Scales a velocity by 100 into 16-bit values with limits.
.ifndef FROM_C_pack_velocity_int16
	.section .text.pack_velocity_int16,"ax",@progbits
	.globl pack_velocity_int16
	.type pack_velocity_int16,@function
pack_velocity_int16:
	vmovss xmm0, dword ptr [rip + online_combat_int_23fd40]
	vmovss xmm1, dword ptr [rip + int_2407ec]
	vmovss xmm2, dword ptr [rip + int_240a00]
	xor eax, eax
.L13da25:
	cmp rax, 3
	je .L13da55
	vmovss xmm3, dword ptr [rdi + 4*rax]
	mov cx, 35536
	vucomiss xmm0, xmm3
	ja .L13da4c
	vucomiss xmm3, xmm1
	mov cx, 30000
	ja .L13da4c
	vmulss xmm3, xmm3, xmm2
	vcvttss2si ecx, xmm3
.L13da4c:
	mov word ptr [rsi + 2*rax], cx
	inc rax
	jmp .L13da25
.L13da55:
	ret
	.size pack_velocity_int16, . - pack_velocity_int16
.endif

// Checks a point is within a radius of a stored player record.
.ifndef FROM_C_is_point_near_body_record
	.section .text.is_point_near_body_record,"ax",@progbits
	.globl is_point_near_body_record
	.type is_point_near_body_record,@function
is_point_near_body_record:
	mov rcx, qword ptr [rdi + 152]
	xor eax, eax
	test rcx, rcx
	je .L13db24
	add rcx, 56
	push 32
	pop rdi
.L13dad1:
	sub rdi, 1
	jb .L13db24
	cmp byte ptr [rcx - 40], sil
	jne .L13dae3
	cmp byte ptr [rcx - 39], 0
	jne .L13daec
.L13dae3:
	add rcx, 168
	jmp .L13dad1
.L13daec:
	vxorpd xmm1, xmm1, xmm1
	xor eax, eax
.L13daf2:
	cmp rax, 3
	je .L13db13
	vcvtss2sd xmm3, xmm15, dword ptr [rdx + 4*rax]
	vmovsd xmm2, qword ptr [rcx]
	inc rax
	add rcx, 8
	vsubsd xmm2, xmm2, xmm3
	vfmadd231sd xmm1, xmm2, xmm2
	jmp .L13daf2
.L13db13:
	vcvtss2sd xmm0, xmm0, xmm0
	xor eax, eax
	vmulsd xmm0, xmm0, xmm0
	vucomisd xmm0, xmm1
	setae al
.L13db24:
	ret
	.size is_point_near_body_record, . - is_point_near_body_record
.endif

// Reads a float from a native and clamps it, with 1500 as fallback.
.ifndef FROM_C_get_vehicle_mass_or_default
	.section .text.get_vehicle_mass_or_default,"ax",@progbits
	.globl get_vehicle_mass_or_default
	.type get_vehicle_mass_or_default,@function
get_vehicle_mass_or_default:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_MASS
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovd xmm0, eax
	vcmpltss xmm1, xmm0, dword ptr [rip + online_combat_int_240950]
	vmovss xmm2, dword ptr [rip + int_24023c]
	vmovss xmm3, dword ptr [rip + int_2400c4]
	vblendvps xmm1, xmm2, xmm0, xmm1
	vcmpltss xmm0, xmm3, xmm0
	vblendvps xmm0, xmm2, xmm1, xmm0
	pop rbp
	ret
	.size get_vehicle_mass_or_default, . - get_vehicle_mass_or_default
.endif

// Raycasts a received hit on a ped and adds blood where it landed.
.ifndef FROM_C_replay_remote_blow
	.section .text.replay_remote_blow,"ax",@progbits
	.globl replay_remote_blow
	.type replay_remote_blow,@function
replay_remote_blow:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	vmovss dword ptr [rbp - 44], xmm0
	vmovss xmm0, dword ptr [rip + int_23ff64]
	mov rbx, r9
	mov r14, r8
	mov r12d, ecx
	mov r13d, edx
	mov r15, rsi
	xor eax, eax
	mov qword ptr [rbp - 56], rdi
.L13dba7:
	cmp rax, 3
	je .L13dbd7
	vmovss xmm1, dword ptr [r14 + 4*rax]
	vmovss xmm2, dword ptr [rbx + 4*rax]
	vmovaps xmm3, xmm0
	vfnmadd213ss xmm3, xmm2, xmm1
	vfmadd213ss xmm2, xmm0, xmm1
	vmovss dword ptr [rbp + 4*rax - 120], xmm3
	vmovss dword ptr [rbp + 4*rax - 108], xmm2
	inc rax
	jmp .L13dba7
.L13dbd7:
	lea rdi, [rbp - 120]
	lea rsi, [rbp - 108]
	lea rdx, [rbp - 96]
	call raycast_line
	test eax, eax
	je .L13dcad
	cmp qword ptr [rbp - 96], r15
	jne .L13dcad
	mov eax, dword ptr [rbp - 64]
.L13dbfd:
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rbp - 184], rcx
	mov dword ptr [rbp - 176], r13d
	mov dword ptr [rbp - 172], r12d
	test eax, eax
	jne .L13dc25
	push -1
	pop rsi
	mov rdi, r15
	call get_bone_tag_by_index
.L13dc25:
	vmovss xmm0, dword ptr [rbp - 44]
	lea rsi, [rbp - 184]
	mov rdi, r15
	lea r14, [rbp - 88]
	lea r12, [rbp - 76]
	mov dword ptr [rsi + 16], eax
	vmovss dword ptr [rsi + 20], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 24], r14
	mov qword ptr [rsi + 32], r12
	mov qword ptr [rsi + 40], rbx
	vmovups xmmword ptr [rsi + 48], xmm0
	call apply_damage_event
	mov edi, dword ptr [r12 + 12]
	call find_hit_body_part
	and eax, -2
	cmp eax, 6
	jne .L13dc9b
	mov rdi, r15
	call find_other_vehicle_occupant
	mov qword ptr [rsp], rax
	lea rdx, [rip + online_combat_data_272f60]
	push 1
	pop r8
	mov rdi, qword ptr [rbp - 56]
	mov esi, 908866430
	mov rcx, r14
	mov r9, rbx
	call add_blood_decals
.L13dc9b:
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L13dcad:
	and dword ptr [rbp - 64], 0
	xor eax, eax
	mov ecx, 2147483648
	xor edx, edx
.L13dcba:
	cmp rdx, 3
	je .L13dbfd
	vmovss xmm0, dword ptr [r14 + 4*rdx]
	vmovss dword ptr [rbp + 4*rdx - 88], xmm0
	mov esi, dword ptr [rbx + 4*rdx]
	xor esi, ecx
	mov dword ptr [rbp + 4*rdx - 76], esi
	inc rdx
	jmp .L13dcba
	.size replay_remote_blow, . - replay_remote_blow
.endif

// Adds several blood marks on a ped around a hit point.
.ifndef FROM_C_add_blood_decals
	.section .text.add_blood_decals,"ax",@progbits
	.globl add_blood_decals
	.type add_blood_decals,@function
add_blood_decals:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	mov qword ptr [rbp - 144], rdi
	mov dword ptr [rbp - 48], r8d
	mov qword ptr [rbp - 112], rcx
	vmovss xmm2, dword ptr [rip + online_combat_int_2408f4]
	mov rdi, qword ptr [rbp + 16]
	mov rbx, r9
	mov r15, rdx
	mov r14d, esi
	vmovss xmm0, dword ptr [GAME_EB9961C]
	vucomiss xmm0, dword ptr [rip + int_240af4]
	jbe .L13dd45
	vmovss xmm0, dword ptr [rip + int_240764]
	vucomiss xmm0, dword ptr [GAME_EB9961C]
	jbe .L13dd45
	vmovss xmm2, dword ptr [GAME_EB9961C]
.L13dd45:
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vmovss dword ptr [rbp - 56], xmm2
	vmovups ymmword ptr [rbp - 240], ymm1
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovaps xmmword ptr [rbp - 208], xmm0
	vmovups ymmword ptr [rbp - 256], ymm1
	vmovups ymmword ptr [rbp - 288], ymm1
	vmovaps xmmword ptr [rbp - 192], xmm0
	test rdi, rdi
	je .L13dd98
	lea rsi, [rbp - 192]
	vzeroupper
	call get_entity_script_handle
	vmovss xmm2, dword ptr [rbp - 56]
.L13dd98:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmulss xmm1, xmm2, dword ptr [rip + int_23ff68]
	vmovss xmm3, dword ptr [rip + int_240848]
	movsxd r13, dword ptr [rbp - 48]
	mov eax, r14d
	xor ecx, ecx
	mov dword ptr [rbp - 52], 0
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 120], r15
	mov qword ptr [rbp - 136], rax
	vdivss xmm0, xmm0, xmm2
	vmovss dword ptr [rbp - 92], xmm1
	vmovd eax, xmm0
	mov qword ptr [rbp - 128], rax
.L13dde3:
	mov r14, qword ptr [rbp - 144]
	mov eax, dword ptr [rbp - 48]
	sub eax, ecx
	mov qword ptr [rbp - 88], rcx
	mov qword ptr [rbp - 104], rax
	jle .L13e0a2
	movsxd rcx, dword ptr [rbp - 88]
	imul rax, rcx, 12
	add rax, qword ptr [rbp - 112]
	mov qword ptr [rbp - 160], rcx
	xor ecx, ecx
.L13de12:
	cmp rcx, 3
	je .L13de3f
	vmovss xmm0, dword ptr [rax + 4*rcx]
	vmovss xmm1, dword ptr [rbx + 4*rcx]
	vaddss xmm2, xmm0, xmm1
	vfmadd231ss xmm0, xmm1, xmm3
	vmovss dword ptr [rbp + 4*rcx - 208], xmm2
	vmovss dword ptr [rbp + 4*rcx - 80], xmm0
	inc rcx
	jmp .L13de12
.L13de3f:
	vmovss xmm0, dword ptr [rip + int_240138]
	mov rcx, qword ptr [rbp - 136]
	vaddss xmm0, xmm0, dword ptr [r15]
	vcvttss2si eax, xmm0
	mov qword ptr [rbp - 304], rax
	mov qword ptr [rbp - 296], 1
	mov qword ptr [rbp - 288], rcx
	test r14, r14
	je .L13de85
	mov rax, qword ptr [r14]
	mov qword ptr [rbp - 280], rax
	mov rax, qword ptr [r14 + 8]
	jmp .L13de8f
.L13de85:
	and qword ptr [rbp - 280], 0
	xor eax, eax
.L13de8f:
	vmovaps xmm0, xmmword ptr [rbp - 192]
	vmovaps xmm2, xmmword ptr [rbp - 80]
	vmovaps xmm1, xmmword ptr [rbp - 208]
	mov qword ptr [rbp - 272], rax
	mov rax, qword ptr [rbp - 128]
	mov qword ptr [rbp - 264], 1
	mov qword ptr [rbp - 256], rax
	lea rax, [rbp - 320]
	vmovaps xmmword ptr [rbp - 240], xmm0
	vmovaps xmmword ptr [rbp - 336], xmm2
	vmovaps xmmword ptr [rax], xmm1
	mov rax, qword ptr [r15 + 16]
	test rax, rax
	je .L13def4
	mov ecx, dword ptr [rax]
	mov dword ptr [rbp - 52], ecx
	mov rcx, qword ptr [rbp - 104]
	lea ecx, [rcx + rcx - 1]
	mov dword ptr [rax], ecx
.L13def4:
	mov edi, NATIVE_SHOOT_SINGLE_BULLET_BETWEEN_COORDS_IGNORE_ENTITY
	lea rsi, [rbp - 336]
	push 16
	pop rdx
	vzeroupper
	call call_native_no_result_buffer
	mov rax, qword ptr [r15 + 16]
	test rax, rax
	je .L13df19
	mov ecx, dword ptr [rbp - 52]
	mov dword ptr [rax], ecx
.L13df19:
	mov eax, dword ptr [GAME_DB406E0]
	lea ecx, [rax - 1]
	cmp ecx, 99
	ja .L13df32
	mov r12, qword ptr [8*rax + GAME_DB403B8]
	jmp .L13df35
.L13df32:
	xor r12d, r12d
.L13df35:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L13e0a2
	test r14, r14
	je .L13df50
	mov rax, qword ptr [r14 + 16]
	jmp .L13df52
.L13df50:
	xor eax, eax
.L13df52:
	cmp qword ptr [r12 + 72], rax
	jne .L13e0a2
	mov eax, dword ptr [r12 + 272]
	cmp eax, dword ptr [GAME_EB99614]
	jne .L13e0a2
	mov ecx, dword ptr [r12 + 496]
	cmp ecx, 16
	push 16
	pop rax
	cmovb eax, ecx
	xor r14d, r14d
	mov qword ptr [rbp - 152], rcx
	mov qword ptr [rbp - 168], rax
.L13df94:
	cmp r14, qword ptr [rbp - 168]
	je .L13e06d
	mov r15, r12
	mov r12, qword ptr [r12 + 8*r14 + 368]
	mov rdi, r12
	call is_valid_pointer
	vmovss xmm2, dword ptr [rbp - 56]
	vmovss xmm3, dword ptr [rip + int_240848]
	test eax, eax
	je .L13e062
	mov rax, qword ptr [rbp - 160]
	mov rcx, qword ptr [rbp - 88]
	add rax, r14
	cmp rax, r13
	cmovl ecx, eax
	xor edx, edx
	movsxd rcx, ecx
	imul rcx, rcx, 12
	add rcx, qword ptr [rbp - 112]
.L13dfea:
	cmp rdx, 3
	je .L13e020
	vmovss xmm0, dword ptr [rbx + 4*rdx]
	vmovss xmm1, dword ptr [rcx + 4*rdx]
	vfmadd231ss xmm1, xmm0, xmm3
	vmovss dword ptr [rbp + 4*rdx - 80], xmm1
	cmp rax, r13
	jl .L13e010
	vxorps xmm0, xmm0, xmm0
	jmp .L13e014
.L13e010:
	vdivss xmm0, xmm0, xmm2
.L13e014:
	vmovss dword ptr [r12 + 4*rdx + 32], xmm0
	inc rdx
	jmp .L13dfea
.L13e020:
	mov ecx, dword ptr [rbp - 72]
	vmovss xmm0, dword ptr [rbp - 92]
	mov dword ptr [r12 + 8], ecx
	mov rcx, qword ptr [rbp - 80]
	mov qword ptr [r12], rcx
	mov ecx, dword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 80]
	and dword ptr [r12 + 148], 0
	mov qword ptr [r12 + 16], rdx
	mov dword ptr [r12 + 24], ecx
	cmp rax, r13
	jl .L13e058
	vxorps xmm0, xmm0, xmm0
.L13e058:
	vmovss dword ptr [r12 + 144], xmm0
.L13e062:
	inc r14
	mov r12, r15
	jmp .L13df94
.L13e06d:
	mov rax, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 152]
	vmovss xmm3, dword ptr [rip + int_240848]
	mov rcx, qword ptr [rbp - 88]
	mov r15, qword ptr [rbp - 120]
	cmp edx, eax
	cmovl eax, edx
	add eax, dword ptr [rbp - 44]
	cmp edx, 1
	mov dword ptr [rbp - 44], eax
	adc edx, -1
	lea ecx, [rcx + rdx + 1]
	jmp .L13dde3
.L13e0a2:
	mov eax, dword ptr [rbp - 44]
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size add_blood_decals, . - add_blood_decals
.endif

// Returns another ped seated in a vehicle.
.ifndef FROM_C_find_other_vehicle_occupant
	.section .text.find_other_vehicle_occupant,"ax",@progbits
	.globl find_other_vehicle_occupant
	.type find_other_vehicle_occupant,@function
find_other_vehicle_occupant:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	call get_vehicle_seat_count
	mov r14d, eax
	xor r15d, r15d
.L13e0d3:
	cmp r15d, r14d
	ja .L13e119
	mov r12d, 0
	cmp r15d, 15
	ja .L13e11c
	mov rdi, rbx
	mov esi, r15d
	call get_vehicle_seat_occupant
	cmp eax, 131071
	je .L13e114
	mov edi, eax
	call get_ped_by_pool_index
	test rax, rax
	je .L13e114
	mov rdi, rbx
	mov rsi, rax
	mov r12, rax
	call get_ped_seat_in_vehicle
	test eax, eax
	je .L13e11c
.L13e114:
	inc r15d
	jmp .L13e0d3
.L13e119:
	xor r12d, r12d
.L13e11c:
	mov rax, r12
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_other_vehicle_occupant, . - find_other_vehicle_occupant
.endif

// Detects health lost on a remote ped, reports the damage and restores it.
.ifndef FROM_C_sync_remote_ped_health
	.section .text.sync_remote_ped_health,"ax",@progbits
	.globl sync_remote_ped_health
	.type sync_remote_ped_health,@function
sync_remote_ped_health:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	cmp byte ptr [rsi + 2], 0
	mov rbx, rdi
	je .L14185d
	mov byte ptr [rbx + 46], 0
.L14184e:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14185d:
	cmp qword ptr [rip + online_local_packet], 0
	je .L14184e
	test edx, edx
	je .L14184e
	cmp byte ptr [rbx + 30], 0
	jne .L14184e
	cmp byte ptr [rbx + 266], 0
	je .L14184e
	mov rdi, rbx
	mov r14d, ecx
	mov r15, rsi
	call clear_ped_tasks
	vcvtsi2ss xmm0, xmm15, eax
	cmp byte ptr [rbx + 46], 0
	je .L14190f
	vmovss xmm1, dword ptr [rbx + 144]
	vmovss dword ptr [rbp - 48], xmm1
	vaddss xmm1, xmm1, dword ptr [rip + int_24022c]
	vucomiss xmm1, xmm0
	jbe .L14190f
	mov rax, qword ptr [rip + online_local_packet]
	push 2
	pop r12
	cmp byte ptr [rax + 6937], 0
	je .L141928
	mov ecx, r14d
	sub ecx, dword ptr [rax + 6948]
	cmp ecx, 1499
	ja .L141928
	vmovss xmm1, dword ptr [rbp - 48]
	vmovss xmm2, dword ptr [rip + int_240b20]
	vsubss xmm0, xmm1, xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm1, xmm0
	vminss xmm0, xmm2, xmm0
	vcvttss2si eax, xmm0
	push 1
	pop r12
	cmova eax, r12d
	mov r13b, 1
	mov dword ptr [rbp - 44], eax
	jmp .L141932
.L14190f:
	test eax, eax
	jle .L14184e
	vmovss dword ptr [rbx + 144], xmm0
	mov byte ptr [rbx + 46], 1
	jmp .L14184e
.L141928:
	mov dword ptr [rbp - 44], 0
	xor r13d, r13d
.L141932:
	mov rsi, qword ptr [rbx + 16]
	push 4
	pop rdi
	call has_ped_task_type
	test eax, eax
	je .L1419c6
	mov rax, qword ptr [rip + online_player_table]
	mov rdi, qword ptr [rax + 12816]
	test rdi, rdi
	je .L1419c6
	vmovups xmm0, xmmword ptr [rbx]
	lea r12, [rbp - 128]
	mov rsi, r12
	vmovaps xmmword ptr [rbp - 112], xmm0
	call get_entity_script_handle
	vmovups xmm0, xmmword ptr [rbx]
	vmovaps xmm1, xmmword ptr [r12]
	vmovaps xmmword ptr [rbp - 80], xmm1
	vmovaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 64], 1
	and qword ptr [rbp - 56], 0
	test r13b, r13b
	je .L1419b1
	lea rsi, [rbp - 96]
	push 6
	pop rdx
	mov edi, NATIVE_HAS_ENTITY_BEEN_DAMAGED_BY_ENTITY
	call call_native_no_result_buffer
	and eax, 1
	push 2
	pop r12
	sub r12d, eax
	jmp .L1419b5
.L1419b1:
	push 2
	pop r12
.L1419b5:
	lea rsi, [rbp - 112]
	push 2
	pop rdx
	mov edi, NATIVE_CLEAR_ENTITY_LAST_DAMAGE_ENTITY
	call call_native_no_result_buffer
.L1419c6:
	cmp r12d, 1
	jne .L141a14
	mov al, byte ptr [r15]
	lea rsi, [rbp - 96]
	mov byte ptr [rsi], al
	mov eax, dword ptr [rbp - 44]
	mov byte ptr [rsi + 1], 0
	mov word ptr [rsi + 2], ax
	push 7
	pop rdi
	push 4
	pop rdx
	call queue_outgoing_online_message
	mov r12, qword ptr [rip + online_local_packet]
	test eax, eax
	jne .L1419fe
	inc dword ptr [r12 + 8372]
.L1419fe:
	movzx edi, byte ptr [r15]
	mov esi, r14d
	call record_player_hit_time
	inc dword ptr [r12 + 8348]
	jmp .L141a21
.L141a14:
	mov rax, qword ptr [rip + online_local_packet]
	inc dword ptr [rax + 8352]
.L141a21:
	vcvttss2si edx, dword ptr [rbp - 48]
	mov rdi, qword ptr [rbx + 16]
	mov rsi, rbx
	call task_ped_play_move
	jmp .L14184e
	.size sync_remote_ped_health, . - sync_remote_ped_health
.endif

// Unsure: loads an asset and creates it at a point with a heading from a table.
.ifndef FROM_C_spawn_remote_throw_effect
	.section .text.spawn_remote_throw_effect,"ax",@progbits
	.globl spawn_remote_throw_effect
	.type spawn_remote_throw_effect,@function
spawn_remote_throw_effect:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 152
	and qword ptr [rsp], 0
	mov r15, rdx
	mov rbx, rsi
	mov r14d, edi
	push 1
	pop rsi
	mov edi, NATIVE_HAS_NAMED_PTFX_ASSET_LOADED
	mov edx, 3057138200
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test al, 1
	jne .L144087
	mov rax, qword ptr [rip + online_local_packet]
	inc dword ptr [rax + 8464]
	jmp .L14417a
.L144087:
	and qword ptr [rsp], 0
	push 1
	pop rsi
	mov edi, NATIVE_USE_PARTICLE_FX_ASSET
	mov edx, 3057138200
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	vmovss xmm0, dword ptr [r15 + 4]
	vmovss xmm1, dword ptr [r15]
	vmovss dword ptr [rbp - 28], xmm0
	vmulss xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm1
	vfmadd231ss xmm0, xmm1, xmm1
	vsqrtss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbx + 8]
	vmaxss xmm1, xmm1, dword ptr [rip + int_240a60]
	vmovss dword ptr [rbp - 36], xmm0
	vmovss xmm0, dword ptr [r15 + 8]
	call atan2_approx
	vmovss dword ptr [rbp - 32], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vmovss xmm1, dword ptr [rbp - 28]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 64]
	call atan2_approx
	movsxd rax, r14d
	lea rcx, [rip + online_combat_data_272f90]
	lea rsi, [rbp - 160]
	vxorps xmm1, xmm1, xmm1
	vmovss xmm3, dword ptr [rbp - 36]
	vmovss xmm2, dword ptr [rbp - 32]
	mov eax, dword ptr [rcx + 4*rax]
	vmovups ymmword ptr [rsi + 48], ymm1
	and qword ptr [rsi + 80], 0
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 40], 1065353216
	vmovsd xmm1, qword ptr [rbx]
	vmovsd qword ptr [rsi + 8], xmm1
	vmovss dword ptr [rsi + 16], xmm3
	and dword ptr [rsi + 20], 0
	vmovss dword ptr [rsi + 24], xmm2
	and dword ptr [rsi + 28], 0
	vmovss dword ptr [rsi + 32], xmm0
	and dword ptr [rsi + 36], 0
	push 11
	pop rdx
	mov edi, NATIVE_TRIGGER_PARTICLE_FX_NON_LOOPED_AT_COORD
	vzeroupper
	call call_native_no_result_buffer
	mov rax, qword ptr [rip + online_local_packet]
	inc dword ptr [rax + 8456]
.L14417a:
	add rsp, 152
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size spawn_remote_throw_effect, . - spawn_remote_throw_effect
.endif

// Returns the stored hit time of a player id.
.ifndef FROM_C_get_player_hit_time
	.section .text.get_player_hit_time,"ax",@progbits
	.globl get_player_hit_time
	.type get_player_hit_time,@function
get_player_hit_time:
	mov rcx, qword ptr [rip + online_local_packet]
	test edi, edi
	sete dl
	test rcx, rcx
	sete sil
	xor eax, eax
	or sil, dl
	jne .L144b27
	xor eax, eax
	xor edx, edx
.L144b09:
	cmp rdx, 32
	je .L144b27
	lea rsi, [rdx + 1]
	cmp byte ptr [rcx + 8*rdx + 6976], dil
	mov rdx, rsi
	jne .L144b09
	mov eax, dword ptr [rcx + 8*rsi + 6972]
.L144b27:
	ret
	.size get_player_hit_time, . - get_player_hit_time
.endif

// Unsure: fills a large parameter struct with defaults.
.ifndef FROM_C_init_damage_parameters
	.section .text.init_damage_parameters,"ax",@progbits
	.globl init_damage_parameters
	.type init_damage_parameters,@function
init_damage_parameters:
	vmovsd xmm1, qword ptr [rip + online_combat_long_2420f0]
	mov r9, rcx
	mov ecx, 272
	xor eax, eax
	mov r10, rdi
	rep stosb byte ptr es:[rdi], al
	movabs rax, 18014398509481983
	vmovsd qword ptr [r10 + 36], xmm1
	or dword ptr [r10 + 48], -1
	or qword ptr [r10 + 56], -1
	mov byte ptr [r10 + 72], 2
	mov qword ptr [r10 + 80], rsi
	mov qword ptr [r10 + 104], rdx
	mov qword ptr [r10 + 112], r9
	mov qword ptr [r10 + 120], r8
	or qword ptr [r10 + 196], -1
	mov qword ptr [r10 + 208], rax
	mov al, 1
	mov dword ptr [r10 + 216], 18
	mov byte ptr [r10 + 220], al
	vmovss dword ptr [r10 + 232], xmm0
	vmovsd xmm0, qword ptr [rip + online_combat_long_241a20]
	vmovsd qword ptr [r10 + 236], xmm0
	mov dword ptr [r10 + 256], 3212836864
	vmovsd qword ptr [r10 + 248], xmm1
	mov word ptr [r10 + 265], 257
	mov byte ptr [r10 + 260], al
	ret
	.size init_damage_parameters, . - init_damage_parameters
.endif

// Finds or creates the relationship group used for player versus player.
.ifndef FROM_C_choose_pvp_group
	.section .text.choose_pvp_group,"ax",@progbits
	.globl choose_pvp_group
	.type choose_pvp_group,@function
choose_pvp_group:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 312
	mov rax, qword ptr [rip + online_local_packet]
	mov ebx, dword ptr [rax + 8256]
	test ebx, ebx
	jne .L1463aa
	cmp byte ptr [rax + 8268], 0
	mov r14, rdi
	je .L146156
	mov ecx, esi
	sub ecx, dword ptr [rax + 8260]
	xor ebx, ebx
	cmp ecx, 1000
	jb .L1463aa
.L146156:
	xor r15d, r15d
	xor ebx, ebx
	mov byte ptr [rax + 8268], 1
	mov dword ptr [rax + 8260], esi
.L146168:
	cmp rbx, 9472
	je .L1461b4
	mov rdi, qword ptr [rip + online_player_table]
	cmp byte ptr [rdi + rbx + 29], 0
	je .L1461ab
	mov rsi, qword ptr [r14 + 24]
	add rdi, rbx
	call is_remote_body_valid
	test eax, eax
	je .L1461ab
	mov rdi, qword ptr [rip + online_player_table]
	add rdi, rbx
	call get_ped_model_native
	movsxd rcx, r15d
	inc r15d
	mov dword ptr [rbp + 4*rcx - 336], eax
.L1461ab:
	add rbx, 296
	jmp .L146168
.L1461b4:
	xor ebx, ebx
	lea r13, [rip + online_combat_data_243478]
	mov qword ptr [rbp - 56], r15
	mov qword ptr [rbp - 64], r14
	push 1
	pop r12
	xor r14d, r14d
.L1461cc:
	cmp r14, 1
	ja .L146222
	test ebx, ebx
	jne .L146222
	mov r15d, dword ptr [r13]
	and qword ptr [rsp], 0
	mov edi, NATIVE_IS_RELATIONSHIP_GROUP_ADDED
	mov esi, r12d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	xor ebx, ebx
	mov rdx, r15
	call call_native_with_arguments
	test al, 1
	je .L146219
	mov edi, r15d
	lea rsi, [rbp - 336]
	mov rdx, qword ptr [rbp - 56]
	call is_group_hash_unused
	test eax, eax
	cmove r15d, eax
	mov ebx, r15d
.L146219:
	inc r14
	add r13, 4
	jmp .L1461cc
.L146222:
	test ebx, ebx
	jne .L14638a
	mov r14, qword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	xor ebx, ebx
	lea r15, [rbp - 44]
	xor eax, eax
	xor r13d, r13d
	vmovups ymmword ptr [rbp - 192], ymm0
	vmovups ymmword ptr [rbp - 160], ymm0
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymmword ptr [rbp - 96], ymm0
.L146257:
	cmp r13d, 4095
	ja .L14633b
	test eax, eax
	jne .L14633b
	mov edi, r13d
	mov rsi, r15
	vzeroupper
	call get_vehicle_pool_entity
	test rax, rax
	je .L146294
	mov r12, rax
	cmp rax, qword ptr [r14 + 24]
	je .L146294
	mov rdi, r12
	call is_entity_remote_player_body
	test eax, eax
	je .L14629c
.L146294:
	mov eax, dword ptr [rbp - 44]
	inc r13d
	jmp .L146257
.L14629c:
	mov rdi, r12
	call is_human_ped
	test eax, eax
	je .L146294
	mov rdi, r12
	call has_task_component
	test eax, eax
	je .L146294
	mov rdi, r12
	lea r12, [rbp - 208]
	mov rsi, r12
	call get_entity_script_handle
	mov rdi, r12
	call get_ped_model_native
	mov edi, eax
	lea rsi, [rbp - 336]
	mov rdx, qword ptr [rbp - 56]
	mov r12d, eax
	call is_group_hash_unused
	test eax, eax
	je .L146294
	mov eax, ebx
	xor ecx, ecx
	sar eax, 31
	andn eax, eax, ebx
.L1462f3:
	cmp rax, rcx
	je .L146309
	cmp dword ptr [rbp + 8*rcx - 192], r12d
	je .L146307
	inc rcx
	jmp .L1462f3
.L146307:
	mov eax, ecx
.L146309:
	cmp eax, ebx
	setne cl
	cmp ebx, 16
	setge dl
	or dl, cl
	jne .L146325
	movsxd rcx, ebx
	inc ebx
	mov dword ptr [rbp + 8*rcx - 192], r12d
.L146325:
	cmp eax, ebx
	jge .L146294
	mov eax, eax
	inc dword ptr [rbp + 8*rax - 188]
	jmp .L146294
.L14633b:
	mov eax, ebx
	xor ecx, ecx
	xor esi, esi
	sar eax, 31
	andn eax, eax, ebx
	xor ebx, ebx
.L14634b:
	cmp rax, rcx
	je .L146386
	mov edx, dword ptr [rbp + 8*rcx - 188]
	cmp edx, esi
	jbe .L146364
	mov ebx, dword ptr [rbp + 8*rcx - 192]
	jmp .L14637f
.L146364:
	test esi, esi
	je .L14637d
	cmp edx, esi
	jne .L14637d
	mov edi, dword ptr [rbp + 8*rcx - 192]
	cmp edi, ebx
	cmova ebx, edi
	cmovbe edx, esi
	jmp .L14637f
.L14637d:
	mov edx, esi
.L14637f:
	inc rcx
	mov esi, edx
	jmp .L14634b
.L146386:
	test ebx, ebx
	je .L1463c1
.L14638a:
	lea rdi, [rip + aRvPvpBodiesPvp]
	mov esi, ebx
	xor eax, eax
	vzeroupper
	call write_log_line
	mov rax, qword ptr [rip + online_local_packet]
	mov dword ptr [rax + 8256], ebx
.L1463aa:
	mov eax, ebx
	add rsp, 312
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L1463c1:
	xor ebx, ebx
	jmp .L1463aa
	.size choose_pvp_group, . - choose_pvp_group
.endif

// Checks a group hash is valid and not already taken.
.ifndef FROM_C_is_group_hash_unused
	.section .text.is_group_hash_unused,"ax",@progbits
	.globl is_group_hash_unused
	.type is_group_hash_unused,@function
is_group_hash_unused:
	xor eax, eax
	cmp edi, 2761840924
	je .L146444
	test edi, edi
	je .L146444
	cmp edi, 1862763509
	je .L146444
	mov eax, edx
	sar eax, 31
	andn ecx, eax, edx
	xor edx, edx
	push 1
	pop rax
.L146434:
	cmp rcx, rdx
	je .L146444
	cmp dword ptr [rsi + 4*rdx], edi
	lea rdx, [rdx + 1]
	jne .L146434
	xor eax, eax
.L146444:
	ret
	.size is_group_hash_unused, . - is_group_hash_unused
.endif

// Returns a player's pose time in ms, or an estimate from the clock.
.ifndef FROM_C_get_projectile_time_ms
	.section .text.get_projectile_time_ms,"ax",@progbits
	.globl get_projectile_time_ms
	.type get_projectile_time_ms,@function
get_projectile_time_ms:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, esi
	call get_player_pose_time
	test rax, rax
	je .L147b1b
	mov ecx, 1000
	xor edx, edx
	div rcx
	jmp .L147b32
.L147b1b:
	call get_session_time_ms
	mov ecx, dword ptr [rbx + 16]
	cmp ecx, 50
	push 50
	pop rdx
	cmovb edx, ecx
	neg edx
	lea eax, [rax + rdx - 100]
.L147b32:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_projectile_time_ms, . - get_projectile_time_ms
.endif

// Replays other players' shots, blasts, projectiles and hits locally.
.ifndef FROM_C_replay_remote_combat_events
	.section .text.replay_remote_combat_events,"ax",@progbits
	.globl replay_remote_combat_events
	.type replay_remote_combat_events,@function
replay_remote_combat_events:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 728
	mov qword ptr [rbp - 56], rdi
	mov edi, esi
	mov r13d, r9d
	mov ebx, r8d
	mov r14, rcx
	mov r12d, edx
	mov dword ptr [rbp - 192], esi
	call find_remote_player_record
	mov r15, rax
	lea eax, [r12 - 12]
	mov qword ptr [rbp - 136], r12
	mov qword ptr [rbp - 152], rbx
	cmp al, -11
	setb al
	cmp bl, 16
	setb cl
	or cl, al
	jne .L147c88
	vmovups xmm0, xmmword ptr [r14]
	lea rdi, [rbp - 768]
	vmovaps xmmword ptr [rdi], xmm0
	call is_vector_finite
	test eax, eax
	je .L147c6f
	mov dword ptr [rbp - 48], r13d
	mov r13, qword ptr [rbp - 136]
	xor ecx, ecx
	mov r12d, dword ptr [rbp - 192]
	mov rdi, qword ptr [rbp - 56]
	lea rdx, [rbp - 768]
	lea eax, [r13 - 3]
	movzx ebx, r12b
	cmp al, 2
	lea rax, [rip + online_combat_data_242ec0]
	mov esi, ebx
	setb cl
	vmovss xmm0, dword ptr [rax + 4*rcx]
	call is_point_near_body_record
	test eax, eax
	je .L147c77
	mov eax, r13d
	mov r13d, dword ptr [rbp - 48]
	mov qword ptr [rbp - 160], r14
	mov dword ptr [rbp - 44], ebx
	and al, 7
	dec al
	cmp al, 1
	ja .L147c39
	mov ebx, dword ptr [rbp - 756]
	mov r14d, 66752
	test ebx, ebx
	je .L147c7d
	mov edi, ebx
	call is_known_weapon_hash
	test eax, eax
	jne .L147c39
	mov eax, GAME_CODE_1ED7BE0
	mov edi, ebx
	call rax
	test rax, rax
	je .L147c7d
.L147c39:
	mov rax, qword ptr [rip + player_link_state]
	inc dword ptr [rax + 66740]
	test r15, r15
	je .L147c9d
	mov rax, qword ptr [rbp - 56]
	mov rdi, r15
	mov rsi, qword ptr [rax + 24]
	call is_remote_body_valid
	test eax, eax
	je .L147c9d
	xor eax, eax
	cmp byte ptr [r15 + 266], 0
	cmove r15, rax
	jmp .L147ca0
.L147c6f:
	mov r14d, 66748
	jmp .L147c7d
.L147c77:
	mov r14d, 66736
.L147c7d:
	mov rax, qword ptr [rip + player_link_state]
	inc dword ptr [rax + r14]
.L147c88:
	add rsp, 728
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L147c9d:
	xor r15d, r15d
.L147ca0:
	mov rcx, qword ptr [rbp - 136]
	movzx edx, byte ptr [rbp - 152]
	mov qword ptr [rbp - 88], r15
	movzx eax, cl
	mov qword ptr [rbp - 288], rdx
	mov dword ptr [rbp - 140], eax
	or eax, 8
	cmp eax, 9
	jne .L148376
	lea rax, [rip + aPlayShot]
	mov qword ptr [rip + online_current_step_name], rax
	cmp byte ptr [rbp - 152], 24
	mov r14, qword ptr [rip + online_scale_table]
	jne .L147de5
	cmp byte ptr [rbp - 136], 9
	jne .L147de5
	test r14, r14
	je .L147de5
	mov rcx, qword ptr [rbp - 160]
	lea rbx, [rbp - 734]
	mov rdi, rbx
	mov rax, qword ptr [rcx + 16]
	mov qword ptr [rbx - 2], rax
	vmovups xmm0, xmmword ptr [rcx]
	vmovaps xmmword ptr [rbx - 18], xmm0
	call is_packed_direction_unit
	cmp r13d, 1000
	ja .L147de5
	test eax, eax
	je .L147de5
	lea rax, [r14 + 140]
	push -1
	pop rsi
	xor ecx, ecx
	mov rdx, rax
.L147d51:
	cmp rcx, 32
	je .L147d7d
	mov dil, byte ptr [rdx]
	mov r8d, esi
	test dil, dil
	cmove r8d, ecx
	test esi, esi
	cmovns r8d, esi
	cmp dil, r12b
	cmove r8d, ecx
	inc rcx
	add rdx, 16
	mov esi, r8d
	jmp .L147d51
.L147d7d:
	test esi, esi
	js .L147de5
	mov ecx, esi
	mov sil, byte ptr [rbp - 736]
	shl rcx, 4
	cmp byte ptr [rax + rcx], r12b
	jne .L147d9f
	xor edx, edx
	test sil, sil
	cmovne edx, dword ptr [rbp - 44]
	jmp .L147da7
.L147d9f:
	mov edx, r12d
	test sil, sil
	je .L147de5
.L147da7:
	add rax, rcx
	mov byte ptr [rax], dl
	mov rdx, qword ptr [rbp - 56]
	mov eax, dword ptr [rbp - 740]
	mov dword ptr [r14 + rcx + 148], eax
	mov eax, 250
	add eax, dword ptr [rdx + 8]
	mov dword ptr [r14 + rcx + 152], eax
	mov eax, dword ptr [rbx]
	mov dword ptr [r14 + rcx + 142], eax
	movzx eax, word ptr [rbx + 4]
	mov word ptr [r14 + rcx + 146], ax
.L147de5:
	cmp r13d, 1000
	ja .L14828a
	mov rax, qword ptr [rbp - 152]
	add eax, 95
	cmp al, 125
	jb .L14828a
	cmp byte ptr [rbp - 136], 1
	jne .L14828a
	test r14, r14
	je .L14828a
	mov rax, qword ptr [rbp - 160]
	mov eax, dword ptr [rax + 12]
	test eax, eax
	je .L147e53
	push -59
	pop rcx
	xor edx, edx
	lea rsi, [rip + data_26f930]
.L147e34:
	cmp rdx, 3108
	je .L147e53
	cmp dword ptr [rdx + rsi], eax
	je .L147e4a
	inc ecx
	add rdx, 28
	jmp .L147e34
.L147e4a:
	cmp ecx, -10
	ja .L14828a
.L147e53:
	mov rsi, qword ptr [rbp - 160]
	mov rdx, qword ptr [rbp - 288]
	lea rbx, [rbp - 528]
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	vmovups ymmword ptr [rbx + 128], ymm0
	vmovups ymmword ptr [rbx + 96], ymm0
	vmovups ymmword ptr [rbx + 64], ymm0
	vmovups ymmword ptr [rbx + 32], ymm0
	vmovups ymmword ptr [rbx], ymm0
	vzeroupper
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xa4,0x81,0xeb,0xff
.else
	.byte 0x67,0xe8,0x1b,0x7e,0xeb,0xff
.endif
	movzx r15d, byte ptr [rbx + 16]
	cmp r15, 16
	ja .L14828a
	lea eax, [8*r15 + 30]
	cmp eax, dword ptr [rbp - 288]
	jne .L14828a
	test r15d, r15d
	je .L147ee4
	push 1
	pop r14
	lea rdi, [rbp - 498]
	lea rbx, [r15 + 1]
.L147eca:
	dec rbx
	je .L147f43
	lea r12, [rdi + 8]
	call is_packed_direction_unit
	mov rdi, r12
	test eax, eax
	jne .L147eca
	jmp .L14828a
.L147ee4:
	cmp qword ptr [rbp - 88], 0
	je .L14828a
	mov rax, qword ptr [rbp - 88]
	mov rdi, qword ptr [rax + 16]
	call get_ped_weapon_manager
	test rax, rax
	je .L14828a
	mov rbx, rax
	mov eax, dword ptr [rax + 16]
	cmp eax, dword ptr [rbp - 516]
	jne .L14828a
	mov rax, qword ptr [rbp - 88]
	lea r14, [rbp - 528]
	mov rdi, rbx
	movzx edx, byte ptr [r14 + 17]
	mov rsi, qword ptr [rax + 16]
	call shatter_more_glass_pieces
	mov rdi, rbx
	mov rsi, r14
	call apply_remote_glass_break
	jmp .L14828a
.L147f43:
	mov rax, qword ptr [rbp - 88]
	test rax, rax
	je .L14810a
	mov rdi, qword ptr [rax + 16]
	call get_ped_weapon_manager
	test rax, rax
	je .L14810a
	mov rbx, rax
	mov eax, dword ptr [rax + 16]
	cmp eax, dword ptr [rbp - 516]
	jne .L14810a
	mov rax, qword ptr [rbp - 88]
	vxorps xmm0, xmm0, xmm0
	vmovaps ymm1, ymmword ptr [rip + online_combat_block_244ca0]
	vmovaps xmmword ptr [rbp - 224], xmm0
	vmovups xmm0, xmmword ptr [rax]
	vmovaps xmmword ptr [rbp - 656], xmm0
	vmovups ymmword ptr [rbp - 624], ymm1
	mov r14, qword ptr [rbx + 24]
	mov rdi, r14
	vzeroupper
	call is_valid_pointer
	test eax, eax
	je .L147fb9
	mov r14, qword ptr [r14 + 48]
	jmp .L147fbc
.L147fb9:
	xor r14d, r14d
.L147fbc:
	mov rdi, r14
	call is_valid_pointer
	xor r12d, r12d
	test eax, eax
	je .L147fd1
	mov r14, qword ptr [r14 + 16]
	jmp .L147fd4
.L147fd1:
	xor r14d, r14d
.L147fd4:
	mov rdi, r14
	call is_valid_pointer
	mov r13b, 1
	test eax, eax
	je .L147ffa
	mov r12d, dword ptr [r14 + 76]
	lea eax, [r12 - 2]
	cmp eax, 14
	ja .L147fff
	add r14, 76
	xor r13d, r13d
	jmp .L148005
.L147ffa:
	xor r14d, r14d
	jmp .L148005
.L147fff:
	xor r14d, r14d
	xor r12d, r12d
.L148005:
	vmovss xmm0, dword ptr [rip + int_23ff0c]
	vmovss xmm1, dword ptr [rip + int_240a00]
	lea rax, [rbp - 640]
	xor ecx, ecx
.L14801e:
	cmp rcx, 3
	je .L14804c
	movsx edx, word ptr [rbp + 2*rcx - 498]
	vcvtsi2ss xmm2, xmm15, edx
	vdivss xmm2, xmm2, xmm0
	vfmadd213ss xmm2, xmm1, dword ptr [rbp + 4*rcx - 528]
	vmovss dword ptr [rbp + 4*rcx - 224], xmm2
	inc rcx
	jmp .L14801e
.L14804c:
	vmovaps xmm0, xmmword ptr [rbp - 224]
	vmovaps xmmword ptr [rax], xmm0
	test r13b, r13b
	jne .L148065
	lea eax, [r15 + r15 - 1]
	mov dword ptr [r14], eax
.L148065:
	mov r15d, dword ptr [GAME_DB00108]
	lea rsi, [rbp - 656]
	push 8
	pop rdx
	mov edi, NATIVE_SHOOT_TRIGGER_AT_COORDS
	call call_native_no_result_buffer
	test r13b, r13b
	jne .L148089
	mov dword ptr [r14], r12d
.L148089:
	mov eax, dword ptr [GAME_DB00108]
	mov r13d, dword ptr [rbp - 48]
	cmp eax, r15d
	mov rax, qword ptr [rbp - 88]
	je .L1480fa
	mov rdi, qword ptr [rax + 16]
	lea rsi, [rbp - 528]
	call update_remote_fire_points
	test eax, eax
	je .L1480fa
	lea r14, [rbp - 528]
	mov rdi, rbx
	mov rsi, r14
	call apply_remote_glass_break
	mov rcx, qword ptr [rip + online_scale_table]
	inc dword ptr [rcx + 656]
	movzx edx, byte ptr [r14 + 17]
	test edx, edx
	je .L148276
	test eax, eax
	jne .L148276
	mov rax, qword ptr [rbp - 88]
	mov rdi, rbx
	mov rsi, qword ptr [rax + 16]
	call shatter_more_glass_pieces
	jmp .L148276
.L1480fa:
	mov rax, qword ptr [rip + online_scale_table]
	xor r14d, r14d
	inc dword ptr [rax + 672]
.L14810a:
	mov rax, qword ptr [rip + online_scale_table]
	vmovss xmm1, dword ptr [rip + int_240a00]
	add dword ptr [rax + 668], r14d
	xor eax, eax
	vmovsd xmm0, qword ptr [rbp - 528]
	vmovsd qword ptr [rbp - 224], xmm0
	vmovss xmm0, dword ptr [rbp - 520]
	vmovss dword ptr [rbp - 216], xmm0
	vxorps xmm0, xmm0, xmm0
	and dword ptr [rbp - 212], 0
	vmovaps xmmword ptr [rbp - 304], xmm0
	vmovss xmm0, dword ptr [rip + int_23ff0c]
.L14815d:
	cmp rax, 3
	je .L14818b
	movsx ecx, word ptr [rbp + 2*rax - 498]
	vcvtsi2ss xmm2, xmm15, ecx
	vdivss xmm2, xmm2, xmm0
	vfmadd213ss xmm2, xmm1, dword ptr [rbp + 4*rax - 224]
	vmovss dword ptr [rbp + 4*rax - 304], xmm2
	inc rax
	jmp .L14815d
.L14818b:
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 656]
	vmovups ymmword ptr [rsi + 32], ymm0
	vmovups ymmword ptr [rsi + 64], ymm0
	vmovups ymmword ptr [rsi + 96], ymm0
	push 1
	pop rax
	vmovaps xmm0, xmmword ptr [rbp - 224]
	vmovaps xmm1, xmmword ptr [rbp - 304]
	mov ebx, dword ptr [rbp - 516]
	mov qword ptr [rsi + 40], rax
	mov qword ptr [rsi + 48], rbx
	mov qword ptr [rsi + 72], rax
	mov eax, 3212836864
	mov qword ptr [rsi + 80], rax
	vmovaps xmmword ptr [rsi], xmm0
	vmovaps xmmword ptr [rsi + 16], xmm1
	mov r14d, dword ptr [GAME_DB00108]
	push 16
	pop rdx
	mov edi, NATIVE_SHOOT_SINGLE_BULLET_BETWEEN_COORDS_IGNORE_ENTITY
	vzeroupper
	call call_native_no_result_buffer
	mov rcx, qword ptr [rip + online_scale_table]
	xor eax, eax
	inc dword ptr [rcx + 660]
	mov edx, dword ptr [GAME_DB00108]
	cmp edx, r14d
	je .L148224
	lea rsi, [rbp - 528]
	xor edi, edi
	call update_remote_fire_points
	mov rcx, qword ptr [rip + online_scale_table]
.L148224:
	add dword ptr [rcx + 664], eax
	mov edi, ebx
	call get_weapon_table_group
	mov rbx, qword ptr [rbp - 88]
	cmp eax, 8
	ja .L148271
	xor ecx, ecx
.L14823c:
	cmp rcx, 3
	je .L14825c
	movsx edx, word ptr [rbp + 2*rcx - 498]
	vcvtsi2ss xmm0, xmm15, edx
	vmovss dword ptr [rbp + 4*rcx - 304], xmm0
	inc rcx
	jmp .L14823c
.L14825c:
	lea rsi, [rbp - 224]
	lea rdx, [rbp - 304]
	mov edi, eax
	call spawn_remote_throw_effect
.L148271:
	test rbx, rbx
	je .L14828a
.L148276:
	mov rax, qword ptr [rbp - 88]
	lea rsi, [rbp - 528]
	mov rdi, qword ptr [rax + 16]
	call queue_position_fix
.L14828a:
	mov rcx, qword ptr [rbp - 136]
	mov r15, qword ptr [rbp - 88]
	cmp cl, 1
	jne .L148376
	mov eax, dword ptr [GAME_DB406E0]
	lea ecx, [rax - 1]
	cmp ecx, 99
	ja .L1482b7
	mov rbx, qword ptr [8*rax + GAME_DB403B8]
	jmp .L1482b9
.L1482b7:
	xor ebx, ebx
.L1482b9:
	mov rax, qword ptr [rbp - 56]
	vmovss xmm1, dword ptr [rip + online_combat_int_2408f4]
	vcvtpd2ps xmm0, xmmword ptr [rax + 72]
	vmovlpd qword ptr [rbp - 752], xmm0
	vcvtsd2ss xmm0, xmm15, qword ptr [rax + 88]
	vmovss dword ptr [rbp - 744], xmm0
	vmovss xmm0, dword ptr [GAME_EB9961C]
	vmovss dword ptr [rbp - 256], xmm1
	vucomiss xmm0, dword ptr [rip + int_240af4]
	jbe .L14831e
	vmovss xmm0, dword ptr [rip + int_240764]
	vucomiss xmm0, dword ptr [GAME_EB9961C]
	jbe .L14831e
	vmovss xmm0, dword ptr [GAME_EB9961C]
	vmovss dword ptr [rbp - 256], xmm0
.L14831e:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L148332
	mov eax, dword ptr [rbx + 496]
	jmp .L148334
.L148332:
	xor eax, eax
.L148334:
	cmp qword ptr [rip + online_hit_table], 0
	je .L14836b
	lea ecx, [rax - 17]
	cmp ecx, -16
	jb .L14836b
	mov ecx, dword ptr [rbx + 272]
	cmp ecx, dword ptr [GAME_EB99614]
	jne .L14836b
	vmovss xmm0, dword ptr [rbx + 264]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L1485c7
.L14836b:
	mov rcx, qword ptr [rbp - 136]
	mov r15, qword ptr [rbp - 88]
.L148376:
	lea eax, [rcx - 2]
	cmp al, 2
	ja .L1488b4
	lea rax, [rip + aPlayFlight]
	mov qword ptr [rip + online_current_step_name], rax
	mov r12, qword ptr [rip + outgoing_hit_events]
	test r12, r12
	je .L1488a5
	mov rax, qword ptr [rbp - 56]
	cmp byte ptr [rbp - 136], 3
	mov r15d, dword ptr [rax + 8]
	je .L1484e5
	cmp dword ptr [rbp - 140], 2
	mov rax, qword ptr [rbp - 152]
	jne .L148596
	cmp al, 68
	jne .L14889d
	mov rcx, qword ptr [rbp - 160]
	lea r14, [rbp - 640]
	mov rdi, r14
	mov eax, dword ptr [rcx + 64]
	mov dword ptr [r14 + 48], eax
	vmovups ymm0, ymmword ptr [rcx]
	vmovups ymm1, ymmword ptr [rcx + 32]
	vmovups ymmword ptr [r14 + 16], ymm1
	vmovups ymmword ptr [r14 - 16], ymm0
	vzeroupper
	call is_vector_finite
	test eax, eax
	je .L14889d
	mov rdi, r14
	call get_vector_length
	vmovss xmm1, dword ptr [rip + int_23ffe0]
	vucomiss xmm1, xmm0
	jb .L14889d
	movzx ebx, word ptr [rbp - 598]
	mov edi, dword ptr [rbp - 44]
	movzx esi, bx
	call find_remote_projectile
	test rax, rax
	jne .L1488a5
	mov edi, dword ptr [rbp - 624]
	call is_recipe_hash_kind_one
	test eax, eax
	je .L1488a5
	mov al, byte ptr [rbp - 592]
	mov r13, qword ptr [rip + outgoing_hit_events]
	mov word ptr [rbp - 128], bx
	mov byte ptr [rbp - 112], al
	test al, 2
	je .L149668
	lea rax, [rbp - 656]
	mov ebx, 1024
	mov r12d, dword ptr [rax + 12]
.L148481:
	cmp rbx, 20224
	jae .L14960b
	cmp byte ptr [r13 + rbx + 1], 0
	je .L1484dc
	mov eax, dword ptr [rbp - 192]
	cmp byte ptr [r13 + rbx], al
	jne .L1484dc
	cmp dword ptr [r13 + rbx + 8], r12d
	jne .L1484dc
	mov eax, r15d
	sub eax, dword ptr [r13 + rbx + 16]
	cmp eax, 501
	jb .L1484dc
	lea rdi, [r13 + rbx + 100]
	lea rsi, [rbp - 656]
	call get_distance_between_points_1367d5
	vmovss xmm1, dword ptr [rip + int_2407e0]
	vucomiss xmm1, xmm0
	ja .L14a719
.L1484dc:
	add rbx, 200
	jmp .L148481
.L1484e5:
	mov r14, qword ptr [rbp - 152]
	cmp r14b, 92
	je .L1484ff
	cmp dword ptr [rbp - 288], 52
	jne .L14889d
.L1484ff:
	mov rsi, qword ptr [rbp - 160]
	mov rdx, qword ptr [rbp - 288]
	lea rdi, [rbp - 528]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rdi + 60], ymm0
	vmovups ymmword ptr [rdi + 32], ymm0
	vmovups ymmword ptr [rdi], ymm0
	vzeroupper
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x08,0x7b,0xeb,0xff
.else
	.byte 0x67,0xe8,0x7f,0x77,0xeb,0xff
.endif
	lea rbx, [rbp - 512]
	mov rdi, rbx
	call is_vector_finite
	test eax, eax
	je .L14889d
	mov rdi, rbx
	call get_vector_length
	vucomiss xmm0, dword ptr [rip + int_23ffe0]
	ja .L14889d
	mov al, byte ptr [rbp - 480]
	cmp al, 3
	ja .L14889d
	mov ecx, r14d
	mov edx, eax
	xor cl, 92
	xor dl, 3
	or dl, cl
	je .L148871
	cmp al, 3
	setne al
	cmp r14b, 92
	setne cl
	xor cl, al
	jne .L14889d
	jmp .L149004
.L148596:
	cmp al, 20
	jne .L14889d
	mov rax, qword ptr [rbp - 160]
	mov edi, dword ptr [rbp - 44]
	movzx esi, word ptr [rax + 16]
	call find_remote_projectile
	test rax, rax
	je .L1488a5
	mov rdi, rax
	call flush_pending_hit_event
	jmp .L1488a5
.L1485c7:
	mov eax, eax
	mov qword ptr [rbp - 128], rax
	xor eax, eax
.L1485cf:
	cmp qword ptr [rbp - 128], rax
	je .L1485e5
	mov dword ptr [rbp + 4*rax - 656], 1091567616
	inc rax
	jmp .L1485cf
.L1485e5:
	mov qword ptr [rbp - 112], rbx
	call refresh_player_position_table
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	mov r14d, eax
	xor r13d, r13d
	lea r12, [rbp - 480]
	mov dword ptr [rbp - 280], eax
	vmovaps xmmword ptr [rbp - 176], xmm0
.L148612:
	cmp r13d, r14d
	je .L1487dd
	vmovss xmm0, dword ptr [rip + int_240a00]
	mov edi, r13d
	lea rsi, [rbp - 752]
	call is_player_near_point
	test eax, eax
	je .L1487d5
	mov edi, r13d
	call get_vehicle_by_pool_index
	test rax, rax
	je .L1487d5
	mov rdi, rax
	lea rsi, [rbp - 528]
	mov qword ptr [rbp - 328], r13
	mov qword ptr [rbp - 240], rax
	call read_entity_bounds
	test eax, eax
	je .L1487c7
	xor r14d, r14d
	push -1
	pop r13
.L148677:
	cmp r14, qword ptr [rbp - 128]
	jae .L1487c7
	test r13d, r13d
	je .L1487c7
	mov rax, qword ptr [rbp - 112]
	vmovss xmm0, dword ptr [rbp + 4*r14 - 656]
	mov rbx, qword ptr [rax + 8*r14 + 368]
	mov rdi, rbx
	vmovss dword ptr [rbp - 80], xmm0
	call is_valid_pointer
	test eax, eax
	je .L1487bf
	lea r15, [rbp - 528]
	mov rsi, rbx
	lea rdx, [rbp - 224]
	mov rdi, r15
	call world_to_local_point
	add rbx, 32
	mov rdi, r15
	lea rdx, [rbp - 304]
	mov rsi, rbx
	call rotate_into_local_space
	vmovss xmm7, dword ptr [rbp - 80]
	vmovaps xmm4, xmmword ptr [rbp - 176]
	vmovss xmm5, dword ptr [rip + int_240a60]
	vbroadcastss xmm6, dword ptr [rip + int_240a60]
	vxorps xmm8, xmm8, xmm8
	xor eax, eax
	vmovaps xmm0, xmm7
.L14870d:
	cmp rax, 2
	ja .L14876a
	vucomiss xmm0, xmm8
	jbe .L14876a
	vmovss xmm1, dword ptr [rbp + 4*rax - 304]
	vbroadcastss xmm3, dword ptr [rbp + 4*rax - 224]
	vandps xmm2, xmm1, xmm4
	vcmpltss xmm2, xmm5, xmm2
	vblendvps xmm1, xmm6, xmm1, xmm2
	vpermilps xmm2, xmmword ptr [r12 + 4*rax], 236
	inc rax
	vbroadcastss xmm1, xmm1
	vsubps xmm2, xmm2, xmm3
	vdivps xmm1, xmm2, xmm1
	vmovshdup xmm2, xmm1
	vminss xmm3, xmm1, xmm2
	vmaxss xmm1, xmm2, xmm1
	vmaxss xmm8, xmm3, xmm8
	vminss xmm0, xmm1, xmm0
	jmp .L14870d
.L14876a:
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm8, xmm1
	jbe .L1487bf
	vucomiss xmm0, xmm8
	jbe .L1487bf
	test r13d, r13d
	jns .L1487ac
	mov rdi, qword ptr [rbp - 240]
	vmovss dword ptr [rbp - 320], xmm8
	call get_entity_network_id
	movzx edi, ax
	call is_network_id_current
	vmovss xmm8, dword ptr [rbp - 320]
	vmovss xmm7, dword ptr [rbp - 80]
	mov r13d, eax
.L1487ac:
	test r13d, r13d
	je .L1487b5
	vmovaps xmm7, xmm8
.L1487b5:
	vmovss dword ptr [rbp + 4*r14 - 656], xmm7
.L1487bf:
	inc r14
	jmp .L148677
.L1487c7:
	mov r14d, dword ptr [rbp - 280]
	mov r13, qword ptr [rbp - 328]
.L1487d5:
	inc r13d
	jmp .L148612
.L1487dd:
	mov r15, qword ptr [rbp - 112]
	mov r13d, dword ptr [rbp - 48]
	xor r14d, r14d
.L1487e8:
	cmp r14, qword ptr [rbp - 128]
	je .L14836b
	mov rbx, qword ptr [r15 + 8*r14 + 368]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L148869
	vmovss xmm1, dword ptr [rbp + 4*r14 - 656]
	vucomiss xmm1, dword ptr [rip + int_2403d0]
	jae .L148869
	vmovss xmm2, dword ptr [rbp - 256]
	vdivss xmm0, xmm1, xmm2
	vcvttss2si eax, xmm0
	inc eax
	vcvtsi2ss xmm0, xmm15, eax
	xor eax, eax
	vmulss xmm2, xmm2, xmm0
	vdivss xmm1, xmm1, xmm2
.L14883a:
	cmp rax, 3
	je .L148851
	vmulss xmm2, xmm1, dword ptr [rbx + 4*rax + 32]
	vmovss dword ptr [rbx + 4*rax + 32], xmm2
	inc rax
	jmp .L14883a
.L148851:
	vaddss xmm0, xmm0, dword ptr [rip + int_24022c]
	vmulss xmm0, xmm0, dword ptr [rbp - 256]
	vmovss dword ptr [rbx + 144], xmm0
.L148869:
	inc r14
	jmp .L1487e8
.L148871:
	lea rdi, [rbp - 468]
	call is_vector_finite
	test eax, eax
	je .L14889d
	movzx eax, byte ptr [rbp - 438]
	test eax, eax
	je .L149004
	cmp eax, 1
	je .L14889d
	cmp al, 4
	jbe .L149004
.L14889d:
	inc dword ptr [r12 + 21032]
.L1488a5:
	mov r15, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 136]
	mov r13d, dword ptr [rbp - 48]
.L1488b4:
	lea eax, [rcx - 5]
	cmp al, 3
	ja .L1491a5
	lea rax, [rip + aPlayBlast]
	mov qword ptr [rip + online_current_step_name], rax
	mov r14, qword ptr [rip + remote_model_table]
	test r14, r14
	je .L1491a5
	mov rdx, qword ptr [rbp - 136]
	mov r12, qword ptr [rbp - 152]
	cmp dl, 5
	setne al
	cmp r12b, 48
	setb cl
	or cl, al
	jne .L148a4b
	mov rax, qword ptr [rbp - 160]
	vmovups ymm0, ymmword ptr [rax]
	vmovups ymm1, ymmword ptr [rax + 16]
	vmovups ymmword ptr [rbp - 512], ymm1
	vmovups ymmword ptr [rbp - 528], ymm0
	movzx r13d, byte ptr [rbp - 485]
	cmp word ptr [GAME_DB455F8], r13w
	jbe .L14919a
	vmovss xmm0, dword ptr [rbp - 504]
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm0, xmm2
	jbe .L14919a
	vmovss xmm1, dword ptr [rbp - 500]
	vucomiss xmm1, xmm2
	jb .L14919a
	vmovss xmm2, dword ptr [rbp - 496]
	vucomiss xmm2, dword ptr [rip + int_23ffc8]
	jb .L14919a
	vmovss xmm3, dword ptr [rbp - 492]
	vucomiss xmm3, dword ptr [rip + int_23ffc8]
	jb .L14919a
	vinsertps xmm4, xmm0, xmm1, 16
	vmovss xmm7, dword ptr [rip + int_2402c8]
	vinsertps xmm1, xmm1, xmm2, 16
	vmovaps xmm5, xmmword ptr [rip + online_combat_block_242360]
	mov rax, qword ptr [rbp - 56]
	movzx r12d, r13w
	lea rcx, [r14 + 7232]
	vinsertps xmm4, xmm4, xmm2, 32
	vmovsd xmm2, qword ptr [rip + online_combat_long_2421f0]
	vinsertps xmm4, xmm4, xmm3, 48
	vminss xmm0, xmm7, xmm0
	vcmpltps xmm6, xmm4, xmm5
	vcmpltps xmm4, xmm5, xmm4
	vminps xmm1, xmm2, xmm1
	vinsertps xmm0, xmm0, xmm3, 54
	vblendps xmm4, xmm6, xmm4, 8
	vshufps xmm0, xmm0, xmm1, 76
	vshufps xmm0, xmm0, xmm0, 120
	vblendvps xmm0, xmm0, xmm5, xmm4
	vmovups xmmword ptr [rbp - 504], xmm0
	vmovaps xmmword ptr [rbp - 320], xmm0
	mov rax, qword ptr [rax + 8]
	push -1
	pop rdx
	mov r11d, dword ptr [rbp - 192]
	xor esi, esi
	mov rdi, rcx
.L148a1b:
	cmp rsi, 32
	je .L148fda
	mov r8b, byte ptr [rdi]
	mov r9d, edx
	test r8b, r8b
	cmove r9d, esi
	test edx, edx
	cmovns r9d, edx
	cmp r8b, r11b
	cmove r9d, esi
	inc rsi
	add rdi, 12
	mov edx, r9d
	jmp .L148a1b
.L148a4b:
	cmp dl, 6
	setne al
	cmp r12b, 72
	setb cl
	or cl, al
	jne .L148c97
	mov rcx, qword ptr [rbp - 160]
	mov rax, qword ptr [rcx + 64]
	mov qword ptr [rbp - 464], rax
	vmovups ymm0, ymmword ptr [rcx]
	vmovups ymm1, ymmword ptr [rcx + 32]
	vmovups ymmword ptr [rbp - 496], ymm1
	vmovups ymmword ptr [rbp - 528], ymm0
	mov bl, byte ptr [rbp - 457]
	cmp bl, 3
	ja .L14919a
	vmovss xmm1, dword ptr [rbp - 504]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L14919a
	vmovss xmm2, dword ptr [rbp - 500]
	vucomiss xmm2, xmm0
	jb .L14919a
	vmovss xmm3, dword ptr [rbp - 496]
	vucomiss xmm3, xmm0
	jb .L14919a
	vmovss xmm4, dword ptr [rbp - 492]
	vucomiss xmm4, xmm0
	jb .L14919a
	vmovss xmm5, dword ptr [rbp - 488]
	vucomiss xmm5, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm5
	jb .L14919a
	vmovss xmm5, dword ptr [rbp - 484]
	vucomiss xmm5, xmm0
	vmovaps xmmword ptr [rbp - 128], xmm5
	jb .L14919a
	vmovss xmm0, dword ptr [rbp - 480]
	vmovss dword ptr [rbp - 112], xmm1
	vmovaps xmmword ptr [rbp - 176], xmm2
	vmovaps xmmword ptr [rbp - 320], xmm3
	vmovaps xmmword ptr [rbp - 240], xmm4
	vmovaps xmmword ptr [rbp - 256], xmm0
	vzeroupper
	call is_finite_float_118b6f
	test eax, eax
	je .L14919a
	vmovss xmm0, dword ptr [rbp - 476]
	vmovss dword ptr [rbp - 140], xmm0
	call is_finite_float_118b6f
	vmovaps xmm5, xmmword ptr [rbp - 240]
	vmovaps xmm4, xmmword ptr [rbp - 320]
	vmovaps xmm3, xmmword ptr [rbp - 176]
	vmovss xmm2, dword ptr [rbp - 112]
	test eax, eax
	je .L14919a
	vmovss xmm0, dword ptr [rip + int_23ffcc]
	vmovss xmm1, dword ptr [rip + int_2403e8]
	mov rax, qword ptr [rbp - 56]
	vminss xmm0, xmm0, xmm2
	vcmpltss xmm2, xmm2, xmm1
	vblendvps xmm0, xmm0, xmm1, xmm2
	vinsertps xmm1, xmm3, xmm4, 16
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x79,0x0c,0x1d,0x52,0x94,0x0f,0x00,0x0e
.else
	.byte 0xc4,0xe3,0x79,0x0c,0x1d,0x29,0x95,0x0f,0x00,0x0e
.endif
	vxorps xmm2, xmm2, xmm2
	vinsertps xmm1, xmm1, xmm5, 32
	vinsertps xmm1, xmm1, dword ptr [rbp - 80], 48
	vmovss dword ptr [rbp - 504], xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x79,0x0c,0x05,0x5f,0x90,0x0f,0x00,0x0e
.else
	.byte 0xc4,0xe3,0x79,0x0c,0x05,0x36,0x91,0x0f,0x00,0x0e
.endif
	vminps xmm3, xmm3, xmm1
	vcmpnltps xmm1, xmm1, xmm2
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x15,0x06,0xa8,0x0f,0x00
.else
	.byte 0xc5,0xfb,0x12,0x15,0xdd,0xa8,0x0f,0x00
.endif
	vandps xmm1, xmm1, xmm3
	vmovaps xmmword ptr [rbp - 112], xmm1
	vmovups xmmword ptr [rbp - 500], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 128]
	vinsertps xmm1, xmm1, dword ptr [rbp - 256], 16
	vcmpltps xmm3, xmm1, xmm2
	vminps xmm0, xmm0, xmm1
	vxorps xmm1, xmm1, xmm1
	vblendvps xmm0, xmm0, xmm2, xmm3
	vmovss xmm2, dword ptr [rbp - 140]
	vmovlps qword ptr [rbp - 484], xmm0
	vmovss xmm0, dword ptr [rip + int_240a00]
	vcmpltss xmm1, xmm2, xmm1
	vminss xmm0, xmm0, xmm2
	vandnps xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 476], xmm0
	mov eax, dword ptr [rax + 8]
	mov dword ptr [rbp - 80], eax
	cmp bl, 1
	jbe .L14a72d
	push -1
	pop rcx
	mov edi, dword ptr [rbp - 192]
	xor eax, eax
.L148c6c:
	cmp rax, 32
	je .L14a78b
	mov dl, byte ptr [r14 + 8*rax + 10304]
	mov esi, ecx
	test dl, dl
	cmove esi, eax
	test ecx, ecx
	cmovns esi, ecx
	cmp dl, dil
	cmove esi, eax
	inc rax
	mov ecx, esi
	jmp .L148c6c
.L148c97:
	cmp dl, 7
	setne al
	cmp r12b, 20
	setb cl
	or cl, al
	jne .L148d19
	cmp r12b, 80
	push 80
	pop rax
	cmovb eax, dword ptr [rbp - 288]
	movzx ebx, al
	push 80
	pop rax
	sub rax, rbx
	xor edx, edx
	cmp r12b, 80
	lea rdi, [rbp + rbx - 528]
	cmovb rdx, rax
	xor esi, esi
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x27,0x73,0xeb,0xff
.else
	.byte 0x67,0xe8,0x9e,0x6f,0xeb,0xff
.endif
	mov rsi, qword ptr [rbp - 160]
	lea r15, [rbp - 528]
	mov rdx, rbx
	mov rdi, r15
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x44,0x73,0xeb,0xff
.else
	.byte 0x67,0xe8,0xbb,0x6f,0xeb,0xff
.endif
	mov dl, byte ptr [r15 + 17]
	cmp dl, 10
	ja .L148d0d
	movzx eax, dl
	imul eax, eax, 6
	add al, 20
	cmp r12b, al
	jae .L148ec8
.L148d0d:
	inc dword ptr [r14 + 13492]
	jmp .L1491a5
.L148d19:
	cmp r12b, 20
	setb al
	cmp dl, 8
	setne cl
	or cl, al
	jne .L1491a5
	mov rax, qword ptr [rbp - 160]
	mov rcx, qword ptr [rbp - 56]
	mov al, byte ptr [rax + 16]
	cmp al, byte ptr [rcx + 53]
	jne .L147c88
	mov rax, qword ptr [rbp - 56]
	cmp byte ptr [rax + 50], 0
	je .L147c88
	mov rax, qword ptr [rbp - 56]
	cmp byte ptr [rax + 49], 0
	jne .L147c88
	test r15, r15
	je .L147c88
	mov rax, qword ptr [rbp - 56]
	cmp byte ptr [rax + 59], 0
	jne .L147c88
	mov rax, qword ptr [rbp - 56]
	mov rdi, r15
	mov rsi, qword ptr [rax + 24]
	call is_remote_body_valid
	test eax, eax
	je .L147c88
	mov rax, qword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 44]
	movzx edi, byte ptr [rax + 53]
	call can_players_interact
	test eax, eax
	je .L147c88
	mov rax, qword ptr [rbp - 56]
	mov edx, 1500
	mov edi, dword ptr [rax + 8]
	mov rax, qword ptr [rip + remote_model_table]
	mov esi, dword ptr [rax + 13476]
	call is_within_time_window
	test eax, eax
	jne .L147c88
	mov rax, qword ptr [rbp - 56]
	lea rsi, [rax + 32]
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_BEING_STUNNED
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L147c88
	mov rdx, qword ptr [rbp - 56]
	mov rcx, qword ptr [rip + remote_model_table]
	lea rbx, [rbp - 528]
	lea r14, [rbp - 656]
	mov r13, r15
	mov rsi, r14
	mov r12d, dword ptr [rdx + 8]
	mov eax, r12d
	or eax, 1
	mov dword ptr [rcx + 13476], eax
	vcvtpd2ps xmm0, xmmword ptr [rdx + 72]
	vmovlpd qword ptr [rbx], xmm0
	vcvtsd2ss xmm0, xmm15, qword ptr [rdx + 88]
	vaddss xmm0, xmm0, dword ptr [rip + int_2402c0]
	vmovss dword ptr [rbx + 8], xmm0
	vmovss dword ptr [rbp - 80], xmm0
	mov rdi, qword ptr [r15 + 16]
	call get_entity_coords_3d
	vmovss xmm0, dword ptr [rip + int_23ffdc]
	lea r15, [rbp - 752]
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r15
	call compute_bullet_end_point
	vmovss xmm0, dword ptr [rbp - 80]
	mov rax, qword ptr [rip + online_local_packet]
	mov r14d, dword ptr [rbp - 44]
	cmp r12d, 1
	adc r12d, 0
	vmovss dword ptr [r15 + 8], xmm0
	mov dword ptr [rax + 6952], r14d
	mov dword ptr [rax + 6956], r12d
	mov byte ptr [rax + 6938], 1
	push 1
	pop r8
	mov rdi, r13
	mov rsi, r15
	mov rdx, rbx
	mov ecx, 4119978453
	call shoot_bullet_between_points
	lea rdi, [rip + aBoomDSStunGunH]
	mov esi, r14d
	xor eax, eax
	call write_log_line
	jmp .L147c88
.L148ec8:
	mov rax, qword ptr [rbp - 56]
	cmp byte ptr [rax + 55], 0
	je .L1491a5
	mov rcx, qword ptr [rbp - 56]
	mov al, byte ptr [rbp - 510]
	cmp al, byte ptr [rcx + 53]
	jne .L1491a5
	mov rax, qword ptr [rbp - 56]
	vmovss xmm0, dword ptr [rbp - 528]
	vmovss xmm1, dword ptr [rbp - 524]
	lea r15, [r14 + 5056]
	mov byte ptr [rbp - 128], dl
	mov eax, dword ptr [rax + 8]
	mov qword ptr [rbp - 320], rax
	vmovss dword ptr [rbp - 240], xmm0
	vmovss dword ptr [rbp - 256], xmm1
	push 16
	pop r12
	mov r13b, byte ptr [rbp - 512]
	mov qword ptr [rbp - 80], 0
.L148f34:
	sub r12, 1
	jb .L14909f
	vmovss xmm0, dword ptr [r15 + 16]
	vmovss xmm1, dword ptr [r15 + 20]
	mov ebx, dword ptr [r15 + 12]
	mov edx, 3000
	mov rdi, qword ptr [rbp - 320]
	mov esi, ebx
	vmovss dword ptr [rbp - 112], xmm0
	vmovss dword ptr [rbp - 176], xmm1
	call is_within_time_window
	test eax, eax
	je .L148fce
	mov eax, dword ptr [rbp - 192]
	cmp byte ptr [r15 + 36], al
	jne .L148fce
	cmp byte ptr [r15 + 37], r13b
	jne .L148fce
	vmovss xmm1, dword ptr [rbp - 176]
	vmovss xmm0, dword ptr [rbp - 112]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vsubss xmm1, xmm1, dword ptr [rbp - 256]
	vsubss xmm0, xmm0, dword ptr [rbp - 240]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	jbe .L148fce
	cmp qword ptr [rbp - 80], 0
	je .L148fca
	mov rax, qword ptr [rbp - 80]
	sub ebx, dword ptr [rax + 12]
	test ebx, ebx
	jle .L148fce
.L148fca:
	mov qword ptr [rbp - 80], r15
.L148fce:
	add r15, 136
	jmp .L148f34
.L148fda:
	test edx, edx
	js .L1494ae
.L148fe2:
	movsxd rdx, edx
	imul rsi, rdx, 12
	lea rdx, [rcx + rsi]
	cmp byte ptr [rcx + rsi], r11b
	jne .L149131
	vmovss xmm0, dword ptr [rdx + 8]
	mov ecx, dword ptr [rdx + 4]
	jmp .L14913e
.L149004:
	movzx esi, word ptr [rbp - 486]
	mov edi, dword ptr [rbp - 44]
	call find_remote_projectile
	test rax, rax
	je .L1488a5
	vmovups ymm0, ymmword ptr [rbp - 528]
	vmovups ymm1, ymmword ptr [rbp - 496]
	vmovups ymm2, ymmword ptr [rbp - 468]
	mov esi, dword ptr [rbp - 44]
	mov rdx, qword ptr [rbp - 56]
	mov rbx, rax
	vmovups ymmword ptr [rax + 160], ymm2
	vmovups ymmword ptr [rax + 132], ymm1
	vmovups ymmword ptr [rax + 100], ymm0
	mov dword ptr [rax + 16], r15d
	movzx edi, word ptr [rbp - 482]
	vzeroupper
	call expand_short_timestamp
	mov dword ptr [rbx + 192], eax
	mov byte ptr [rbx + 3], 0
	cmp byte ptr [rbx + 1], 2
	jne .L1488a5
	mov rdi, rbx
	call resolve_hit_target_slot
	test rax, rax
	je .L1488a5
	mov rdx, qword ptr [rbp - 56]
	mov rdi, rbx
	mov rsi, rax
	call drive_remote_projectile
	jmp .L1488a5
.L14909f:
	add r14, 8896
	mov dword ptr [rbp - 328], 0
	push 48
	pop r15
	mov r12, qword ptr [rbp - 88]
	mov r13d, dword ptr [rbp - 48]
	lea rbx, [rbp - 528]
.L1490c3:
	sub r15, 1
	jb .L149104
	cmp byte ptr [r14 + 13], 0
	je .L1490fe
	mov eax, dword ptr [rbp - 192]
	cmp byte ptr [r14 + 12], al
	jne .L1490fe
	mov rdi, rbx
	mov rsi, r14
	call get_capsule_distance
	vmovss xmm1, dword ptr [rip + int_24033c]
	xor eax, eax
	vucomiss xmm1, xmm0
	seta al
	or dword ptr [rbp - 328], eax
.L1490fe:
	add r14, 28
	jmp .L1490c3
.L149104:
	test r12, r12
	je .L149969
	mov rax, qword ptr [rbp - 56]
	mov rdi, r12
	mov rsi, qword ptr [rax + 24]
	call is_remote_body_valid
	xor ecx, ecx
	test eax, eax
	cmovne rcx, r12
	mov qword ptr [rbp - 280], rcx
	jmp .L149974
.L149131:
	vmovss xmm0, dword ptr [rip + int_240058]
	mov ecx, eax
	mov byte ptr [rdx], r11b
.L14913e:
	mov esi, eax
	vxorps xmm2, xmm2, xmm2
	sub esi, ecx
	vcvtsi2ss xmm1, xmm15, rsi
	vmulss xmm1, xmm1, dword ptr [rip + int_2402c8]
	vdivss xmm1, xmm1, dword ptr [rip + int_23fc90]
	vaddss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_240058]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vandnps xmm0, xmm0, xmm1
	vmovss dword ptr [rdx + 8], xmm0
	mov dword ptr [rdx + 4], eax
	vucomiss xmm2, xmm0
	ja .L14919a
	mov eax, dword ptr [r14 + 13472]
	cmp eax, 16
	jb .L1498c6
.L14919a:
	inc dword ptr [r14 + 13492]
.L1491a1:
	mov r13d, dword ptr [rbp - 48]
.L1491a5:
	mov r14, qword ptr [rbp - 160]
	mov rax, qword ptr [rbp - 136]
	and al, 14
	cmp al, 10
	jne .L147c88
	lea rax, [rip + aPlayCarHit]
	mov qword ptr [rip + online_current_step_name], rax
	mov r12, qword ptr [rip + online_hit_table]
	test r12, r12
	sete al
	cmp r13d, 1001
	setae cl
	or cl, al
	jne .L147c88
	push 3
	pop rdi
	vzeroupper
	call is_online_feature_enabled
	test eax, eax
	je .L147c88
	mov rsi, qword ptr [rbp - 136]
	mov rdx, qword ptr [rbp - 152]
	cmp sil, 10
	lea ecx, [rdx - 30]
	setne al
	cmp cl, 91
	setae cl
	or cl, al
	jne .L149336
	mov rsi, r14
	mov r14, qword ptr [rbp - 288]
	lea rbx, [rbp - 656]
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	vmovups ymmword ptr [rbx + 88], ymm0
	vmovups ymmword ptr [rbx + 64], ymm0
	vmovups ymmword ptr [rbx + 32], ymm0
	vmovups ymmword ptr [rbx], ymm0
	mov rdx, r14
	vzeroupper
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xdd,0x6d,0xeb,0xff
.else
	.byte 0x67,0xe8,0x54,0x6a,0xeb,0xff
.endif
	movzx r15d, byte ptr [rbx + 19]
	imul eax, r15d, 6
	add eax, 24
	cmp eax, r14d
	mov r14b, byte ptr [rbx + 18]
	sete al
	cmp r14b, 2
	setb cl
	and cl, al
	cmp cl, 1
	jne .L14946c
	movzx r13d, word ptr [rbp - 640]
	movzx ebx, r13w
	mov edi, ebx
	call is_network_id_current
	test eax, eax
	je .L149479
	mov edi, ebx
	call get_usable_network_entity
	test rax, rax
	je .L149479
	mov r12, rax
	cmp r13w, 61440
	jb .L1492d0
	mov rax, qword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 44]
	movzx edi, byte ptr [rax + 53]
	call can_players_interact
	test eax, eax
	je .L1494a7
.L1492d0:
	lea rsi, [rbp - 752]
	mov rdi, r12
	call read_entity_bounds
	mov ebx, 8696
	test eax, eax
	je .L14947e
	vmovss xmm0, dword ptr [rip + int_24094c]
	mov rdi, qword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 44]
	lea rdx, [rbp - 716]
	call is_point_near_body_record
	test eax, eax
	je .L14947e
	mov edi, dword ptr [rbp - 644]
	mov qword ptr [rbp - 136], r12
	mov dword ptr [rbp - 80], edi
	test edi, edi
	je .L1494e6
	mov eax, GAME_CODE_1ED7BE0
	call rax
	mov r12, rax
	jmp .L1494e9
.L149336:
	xor sil, 11
	xor dl, 48
	or dl, sil
	jne .L14946c
	vmovups xmm0, xmmword ptr [r14]
	mov rax, qword ptr [rbp - 56]
	vmovaps xmmword ptr [rbp - 656], xmm0
	vmovups xmm0, xmmword ptr [r14 + 32]
	movzx ebx, word ptr [r14 + 16]
	movzx r15d, word ptr [r14 + 18]
	movzx edi, bx
	vmovups xmmword ptr [rbp - 516], xmm0
	vmovups xmm0, xmmword ptr [r14 + 20]
	vmovaps xmmword ptr [rbp - 528], xmm0
	mov r14d, dword ptr [rax + 8]
	call is_network_id_current
	test eax, eax
	je .L14948d
	test r15w, r15w
	je .L1493b7
	cmp r15w, 61440
	mov ecx, r15d
	setae al
	shr ecx, 2
	cmp byte ptr [rbp - 192], cl
	sete cl
	test al, cl
	je .L14948d
.L1493b7:
	cmp bx, 61440
	jb .L1493d6
	mov rax, qword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 44]
	movzx edi, byte ptr [rax + 53]
	call can_players_interact
	test eax, eax
	je .L14949a
.L1493d6:
	push 4
	pop rsi
	mov edi, dword ptr [rbp - 44]
	call spend_player_event_budget
	test eax, eax
	je .L14949a
	xor ecx, ecx
.L1493eb:
	lea rax, [rcx + 56]
	cmp rax, 280
	je .L147c88
	cmp byte ptr [r12 + rcx + 8208], 0
	mov rcx, rax
	jne .L1493eb
	mov ecx, dword ptr [rbp - 192]
	mov byte ptr [r12 + rax + 8152], cl
	vmovaps xmm0, xmmword ptr [rbp - 656]
	vmovups xmmword ptr [r12 + rax + 8104], xmm0
	mov word ptr [r12 + rax + 8120], bx
	mov word ptr [r12 + rax + 8122], r15w
	vmovaps xmm0, xmmword ptr [rbp - 528]
	vmovups xmmword ptr [r12 + rax + 8124], xmm0
	vmovups xmm0, xmmword ptr [rbp - 516]
	vmovups xmmword ptr [r12 + rax + 8136], xmm0
	mov dword ptr [r12 + rax + 8156], r14d
	jmp .L147c88
.L14946c:
	inc dword ptr [r12 + 8700]
	jmp .L147c88
.L149479:
	mov ebx, 8704
.L14947e:
	mov rax, qword ptr [rip + online_hit_table]
	inc dword ptr [rax + rbx]
	jmp .L147c88
.L14948d:
	inc dword ptr [r12 + 8704]
	jmp .L147c88
.L14949a:
	inc dword ptr [r12 + 8696]
	jmp .L147c88
.L1494a7:
	mov ebx, 8696
	jmp .L14947e
.L1494ae:
	lea rsi, [r14 + 7236]
	xor edi, edi
	xor edx, edx
.L1494b9:
	cmp rdi, 32
	je .L148fe2
	mov r8d, edx
	mov r10d, dword ptr [rsi]
	imul r9, r8, 12
	mov r8d, edi
	cmp r10d, dword ptr [rcx + r9 + 4]
	js .L1494da
	mov r8d, edx
.L1494da:
	inc rdi
	add rsi, 12
	mov edx, r8d
	jmp .L1494b9
.L1494e6:
	xor r12d, r12d
.L1494e9:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L1494fc
	mov r12, qword ptr [r12 + 40]
	jmp .L1494ff
.L1494fc:
	xor r12d, r12d
.L1494ff:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L14947e
	cmp word ptr [r12 + 272], 0
	je .L14947e
	mov rdi, qword ptr [r12 + 264]
	mov qword ptr [rbp - 128], rdi
	call is_valid_pointer
	test eax, eax
	je .L14947e
	mov rax, qword ptr [rbp - 128]
	mov rdi, qword ptr [rax]
	mov qword ptr [rbp - 112], rdi
	call is_valid_pointer
	test eax, eax
	je .L14947e
	mov rax, qword ptr [rbp - 112]
	mov rdi, qword ptr [rax + 16]
	mov qword ptr [rbp - 128], rdi
	call is_valid_pointer
	test eax, eax
	je .L14947e
	mov rax, qword ptr [rbp - 128]
	vmovss xmm0, dword ptr [rax + 24]
	mov eax, dword ptr [rax + 28]
	mov dword ptr [rbp - 128], eax
	mov dword ptr [rbp - 216], eax
	mov rax, qword ptr [rbp - 112]
	vmovaps xmmword ptr [rbp - 192], xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x79,0x0c,0x05,0xbc,0x8c,0x0f,0x00,0x0e
.else
	.byte 0xc4,0xe3,0x79,0x0c,0x05,0x93,0x8d,0x0f,0x00,0x0e
.endif
	vmovlps qword ptr [rbp - 224], xmm0
	and qword ptr [rbp - 208], 0
	mov rdi, qword ptr [rax + 56]
	mov qword ptr [rbp - 152], rdi
	call is_valid_pointer
	test eax, eax
	jne .L1495d4
	mov rdi, qword ptr [r12 + 136]
	mov qword ptr [rbp - 152], rdi
	call is_valid_pointer
	test eax, eax
	je .L14a9e0
.L1495d4:
	mov rax, qword ptr [rbp - 152]
	mov r12, qword ptr [rax + 16]
.L1495df:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L14a30a
	vmovss xmm0, dword ptr [r12 + 40]
	vmovss dword ptr [rbp - 152], xmm0
	vmovss dword ptr [rbp - 220], xmm0
	jmp .L14a31a
.L14960b:
	mov r9d, dword ptr [rbp - 192]
	xor eax, eax
	mov edx, 1025
	xor ecx, ecx
.L14961b:
	cmp rdx, 20225
	je .L149656
	mov dil, byte ptr [r13 + rdx]
	xor esi, esi
	test dil, dil
	setne dil
	je .L149642
	xor r8d, r8d
	cmp byte ptr [r13 + rdx - 1], r9b
	sete r8b
	jmp .L149645
.L149642:
	xor r8d, r8d
.L149645:
	mov sil, dil
	add eax, r8d
	add rdx, 200
	add ecx, esi
	jmp .L14961b
.L149656:
	cmp eax, 15
	ja .L1488a5
	cmp ecx, 95
	ja .L1488a5
.L149668:
	mov r12d, dword ptr [rbp - 192]
	mov ecx, 1024
	xor r9d, r9d
	xor ebx, ebx
	xor esi, esi
	xor eax, eax
.L14967d:
	cmp rcx, 20224
	jae .L1496e0
	cmp byte ptr [r13 + rcx + 1], 0
	lea rdi, [r13 + rcx]
	je .L1496ca
	mov rdx, rdi
	test rsi, rsi
	je .L1496ac
	mov rdx, rdi
	mov r8d, dword ptr [r13 + rcx + 20]
	cmp r8d, dword ptr [rsi + 20]
	js .L1496ac
	mov rdx, rsi
.L1496ac:
	cmp byte ptr [rdi], r12b
	jne .L1496d4
	inc eax
	test rbx, rbx
	je .L1496c5
	mov esi, dword ptr [r13 + rcx + 20]
	cmp esi, dword ptr [rbx + 20]
	js .L1496c5
	mov rdi, rbx
.L1496c5:
	mov rbx, rdi
	jmp .L1496d4
.L1496ca:
	test r9, r9
	mov rdx, rsi
	cmove r9, rdi
.L1496d4:
	add rcx, 200
	mov rsi, rdx
	jmp .L14967d
.L1496e0:
	cmp eax, 15
	jg .L1496ea
	test r9, r9
	jne .L1496fb
.L1496ea:
	test eax, eax
	cmove rbx, rsi
	mov rdi, rbx
	call flush_pending_hit_event
	mov r9, rbx
.L1496fb:
	movzx eax, word ptr [rbp - 128]
	vxorps xmm0, xmm0, xmm0
	and qword ptr [r9 + 192], 0
	mov r13, qword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 44]
	mov qword ptr [rbp - 80], r9
	vmovups ymmword ptr [r9], ymm0
	vmovups ymmword ptr [r9 + 160], ymm0
	vmovups ymmword ptr [r9 + 128], ymm0
	vmovups ymmword ptr [r9 + 96], ymm0
	vmovups ymmword ptr [r9 + 64], ymm0
	vmovups ymmword ptr [r9 + 32], ymm0
	mov byte ptr [r9], r12b
	mov rdx, r13
	mov word ptr [r9 + 4], ax
	mov eax, dword ptr [rbp - 644]
	mov dword ptr [r9 + 8], eax
	mov dword ptr [r9 + 16], r15d
	mov dword ptr [r9 + 20], r15d
	movzx edi, word ptr [rbp - 594]
	vzeroupper
	call expand_short_timestamp
	mov rcx, qword ptr [rbp - 80]
	test byte ptr [rbp - 112], 2
	mov dword ptr [rcx + 192], eax
	mov rcx, qword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 80]
	sete byte ptr [rcx + 3]
	mov rcx, qword ptr [rbp - 80]
	vmovups ymm0, ymmword ptr [rbp - 656]
	vmovups ymm1, ymmword ptr [rbp - 624]
	vmovups ymmword ptr [rax + 32], ymm0
	mov rax, qword ptr [rbp - 80]
	vmovups ymmword ptr [rax + 64], ymm1
	mov eax, dword ptr [rbp - 592]
	mov dword ptr [rcx + 96], eax
	mov edi, dword ptr [rbp - 628]
	vzeroupper
	call is_recipe_hash_kind_one
	mov rdi, qword ptr [rbp - 80]
	mov r12, qword ptr [rbp - 88]
	test eax, eax
	jne .L1497ce
	and dword ptr [rdi + 60], 0
.L1497ce:
	vmovaps xmm0, xmmword ptr [rbp - 656]
	mov rsi, r13
	lea rbx, [rdi + 100]
	vmovups xmmword ptr [rdi + 100], xmm0
	mov rax, qword ptr [r14]
	mov qword ptr [rdi + 116], rax
	mov eax, dword ptr [r14 + 8]
	lea r14, [rbp - 512]
	mov dword ptr [rdi + 124], eax
	mov rax, qword ptr [rbp - 612]
	mov qword ptr [rdi + 128], rax
	movzx eax, word ptr [rbp - 600]
	mov word ptr [rdi + 140], ax
	mov eax, dword ptr [rbp - 604]
	mov dword ptr [rdi + 136], eax
	mov eax, dword ptr [rbp - 598]
	mov dword ptr [rdi + 142], eax
	vmovups ymm0, ymmword ptr [rbp - 656]
	vmovups ymm1, ymmword ptr [rbp - 624]
	mov eax, dword ptr [rbp - 592]
	mov dword ptr [r14 + 48], eax
	vmovups ymmword ptr [r14 + 16], ymm1
	vmovups ymmword ptr [r14 - 16], ymm0
	vzeroupper
	call get_projectile_lead_time
	push 1
	pop rsi
	lea rdx, [rbp - 528]
	mov rdi, rbx
	mov rcx, r14
	call predict_ballistic_motion
	test r12, r12
	je .L14a697
	test byte ptr [rbp - 592], 2
	jne .L14a697
	push 2
	pop rdi
	call is_online_feature_enabled
	test eax, eax
	je .L149e30
	mov rsi, qword ptr [r12 + 16]
	mov edi, GAME_A3A4F0
	call get_entity_component_checked
	test rax, rax
	je .L149e30
	add rax, 5136
	mov ecx, GAME_CODE_792A50
	xor esi, esi
	mov rdi, rax
	call rcx
	mov rbx, rax
	jmp .L149e32
.L1498c6:
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	inc eax
	vmovss dword ptr [rdx + 8], xmm0
	mov dword ptr [r14 + 13472], eax
	movzx r15d, word ptr [rbp - 482]
	test r15w, r15w
	je .L149ddb
	cmp qword ptr [rip + outgoing_hit_events], 0
	mov dword ptr [rbp - 80], r12d
	je .L149d75
	mov edi, dword ptr [rbp - 44]
	movzx esi, r15w
	vzeroupper
	call find_remote_projectile
	test rax, rax
	je .L149d75
	cmp byte ptr [rax + 1], 2
	mov rbx, rax
	jne .L149d75
	mov rdi, rbx
	call resolve_hit_target_slot
	test rax, rax
	je .L149d75
	lea rsi, [rbp - 272]
	lea rdx, [rbp - 656]
	mov rdi, rax
	mov r14, rax
	call get_object_bone_position
	cmp byte ptr [rbx + 2], 0
	je .L149dd7
	mov rdi, rbx
	mov rsi, r14
	call is_hit_object_breakable
	jmp .L14a965
.L149969:
	mov qword ptr [rbp - 280], 0
.L149974:
	mov rbx, qword ptr [rbp - 80]
	mov r15b, byte ptr [rbp - 128]
	lea rdx, [rbp - 508]
	xor esi, esi
	lea rax, [rbx + 16]
	mov qword ptr [rbp - 664], rax
.L149990:
	movzx eax, r15b
	cmp rsi, rax
	jae .L1491a5
	imul rax, rsi, 6
	movzx ecx, word ptr [rdx + rax + 2]
	movzx r12d, byte ptr [rdx + rax + 5]
	vcvtsi2ss xmm0, xmm15, ecx
	vmulss xmm0, xmm0, dword ptr [rip + int_240710]
	movzx ecx, byte ptr [rdx + rax + 4]
	vmovss dword ptr [rbp - 176], xmm0
	vcvtsi2ss xmm0, xmm15, ecx
	vdivss xmm1, xmm0, dword ptr [rip + int_240554]
	test rbx, rbx
	jne .L1499ed
	test r12b, 2
	je .L149d6d
	cmp dword ptr [rbp - 328], 0
	je .L149d6d
.L1499ed:
	add rax, rdx
	movzx r13d, word ptr [rax]
	mov dword ptr [rbp - 240], r12d
	and r12d, 1
	mov ebx, 600
	mov qword ptr [rbp - 112], rsi
	mov byte ptr [rbp - 128], r15b
	je .L149a25
	vmovss dword ptr [rbp - 256], xmm1
	call get_vehicle_pool_size
	vmovss xmm1, dword ptr [rbp - 256]
	mov ebx, eax
.L149a25:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	movzx eax, r13w
	xor r15d, r15d
	mov dword ptr [rbp - 256], eax
	vminss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 140], xmm0
.L149a46:
	cmp ebx, r15d
	je .L149d56
	mov edi, r15d
	test r12d, r12d
	jne .L149a5e
	call get_ped_by_pool_index
	jmp .L149a63
.L149a5e:
	call get_vehicle_by_pool_index
.L149a63:
	mov r14, rax
	test rax, rax
	je .L149a99
	cmp r13w, word ptr [r14 + 156]
	jne .L149a99
	test r12d, r12d
	jne .L149a8d
	cmp byte ptr [r14 + 48], 3
	jne .L149a99
	mov rdi, r14
	call is_ped_safe_to_use
	test eax, eax
	je .L149a99
.L149a8d:
	mov rdi, r14
	call is_entity_taken_already
	test eax, eax
	je .L149a9e
.L149a99:
	inc r15d
	jmp .L149a46
.L149a9e:
	mov rdi, r14
	lea rsi, [rbp - 752]
	call get_entity_script_handle
	lea rbx, [rbp - 224]
	mov rdi, r14
	mov rsi, rbx
	call get_entity_coords_3d
	mov rdi, rbx
	lea rsi, [rbp - 528]
	call get_capsule_distance
	vxorps xmm1, xmm1, xmm1
	test r12d, r12d
	je .L149adf
	vmovss xmm1, dword ptr [rip + int_23ffcc]
.L149adf:
	vmovss xmm2, dword ptr [rip + int_23fe10]
	mov rbx, qword ptr [rbp - 80]
	mov r15b, byte ptr [rbp - 128]
	test rbx, rbx
	je .L149b01
	vmovss xmm2, dword ptr [rip + int_24033c]
	vaddss xmm2, xmm2, dword ptr [rbx + 28]
.L149b01:
	vsubss xmm0, xmm0, xmm1
	vucomiss xmm0, xmm2
	ja .L149c8b
	mov eax, dword ptr [rbp - 240]
	and eax, 3
	cmp eax, 2
	jne .L149b56
	test byte ptr [r14 + 177], 4
	jne .L149b56
	mov edi, NATIVE_START_ENTITY_FIRE
	mov ecx, 1065353216
	lea rsi, [rbp - 752]
	push 5
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	vmovss dword ptr [rbp - 240], xmm0
	call call_native_int
	vmovss xmm0, dword ptr [rbp - 240]
.L149b56:
	test rbx, rbx
	je .L149c8b
	mov rax, rbx
	mov ebx, r12d
	xor ecx, ecx
	xor edx, edx
	shl ebx, 16
	add ebx, dword ptr [rbp - 256]
	movzx eax, byte ptr [rax + 39]
.L149b76:
	cmp rax, rdx
	je .L149b90
	mov rdi, qword ptr [rbp - 80]
	xor esi, esi
	cmp dword ptr [rdi + 4*rdx + 40], ebx
	sete sil
	inc rdx
	or ecx, esi
	jmp .L149b76
.L149b90:
	test ecx, ecx
	je .L149b9d
.L149b94:
	mov r13d, dword ptr [rbp - 48]
	jmp .L149d5e
.L149b9d:
	cmp al, 23
	ja .L149b94
	vmovss xmm1, dword ptr [rip + int_240138]
	vmovss dword ptr [rbp - 240], xmm0
	vucomiss xmm1, dword ptr [rbp - 176]
	ja .L149b94
	mov rax, qword ptr [rbp - 80]
	lea rsi, [rbp - 656]
	movzx edi, byte ptr [rax + 37]
	call read_weapon_stats
	test eax, eax
	je .L149b94
	mov rdx, qword ptr [rbp - 80]
	vmovss xmm0, dword ptr [rbp - 176]
	movzx eax, byte ptr [rdx + 39]
	lea ecx, [rax + 1]
	mov byte ptr [rdx + 39], cl
	mov dword ptr [rdx + 4*rax + 40], ebx
	mov rbx, rdx
	vminss xmm0, xmm0, dword ptr [rbp - 632]
	vmovss dword ptr [rbp - 176], xmm0
	test r12d, r12d
	jne .L149c50
	vmovss xmm0, dword ptr [rbp - 240]
	vucomiss xmm0, dword ptr [rbx + 28]
	jb .L149ccf
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov rax, qword ptr [rbp - 80]
	cmp qword ptr [rbp - 280], 0
	vsubss xmm0, xmm0, dword ptr [rbp - 140]
	vmulss xmm0, xmm0, dword ptr [rax + 32]
	vmulss xmm1, xmm0, dword ptr [rip + int_2405d8]
	je .L149c94
	mov rax, qword ptr [rbp - 280]
	mov rax, qword ptr [rax + 16]
	jmp .L149c96
.L149c50:
	vmovss xmm1, dword ptr [rbx + 28]
	vmovss xmm0, dword ptr [rbp - 176]
	movzx edx, byte ptr [rbx + 37]
	mov ecx, dword ptr [rbp - 516]
	mov rsi, qword ptr [rbp - 664]
	mov r8, qword ptr [rbp - 280]
	mov rdi, r14
	mov r9, qword ptr [rbp - 320]
	call queue_remote_impact
	mov r15b, byte ptr [rbp - 511]
.L149c8b:
	mov r13d, dword ptr [rbp - 48]
	jmp .L149d62
.L149c94:
	xor eax, eax
.L149c96:
	mov rcx, qword ptr [rbp - 80]
	vmovss xmm0, dword ptr [rbp - 176]
	mov r9d, dword ptr [rbp - 516]
	mov rdx, qword ptr [rbp - 664]
	mov rdi, r14
	lea rsi, [rbp - 752]
	movzx r8d, byte ptr [rcx + 37]
	xor ecx, ecx
	push qword ptr [rbp - 320]
	push rax
	call replay_remote_shot
	pop rax
	pop rcx
.L149ccf:
	mov rax, qword ptr [rip + world_copy_table]
	cmp dword ptr [rax + 276172], 31
	ja .L149d56
	mov rdi, r14
	call ensure_ped_task_tree
	test eax, eax
	je .L149d56
	mov rax, qword ptr [rip + world_copy_table]
	lea rdi, [rbp - 752]
	mov ecx, dword ptr [rax + 276172]
	shl rcx, 4
	mov word ptr [rax + rcx + 275660], r13w
	call clear_ped_tasks
	mov rdi, qword ptr [rip + world_copy_table]
	vmovss xmm1, dword ptr [rbp - 176]
	vcvtsi2ss xmm0, xmm15, eax
	mov ecx, dword ptr [rdi + 276172]
	lea edx, [rcx + 1]
	shl rcx, 4
	vmovss dword ptr [rdi + rcx + 275664], xmm0
	vmovss dword ptr [rdi + rcx + 275668], xmm1
	mov esi, dword ptr [rdi + 376748]
	mov dword ptr [rdi + 276172], edx
	mov dword ptr [rdi + rcx + 275672], esi
.L149d56:
	mov r13d, dword ptr [rbp - 48]
	mov r15b, byte ptr [rbp - 128]
.L149d5e:
	mov rbx, qword ptr [rbp - 80]
.L149d62:
	mov rsi, qword ptr [rbp - 112]
	lea rdx, [rbp - 508]
.L149d6d:
	inc rsi
	jmp .L149990
.L149d75:
	mov r12d, dword ptr [rbp - 192]
	test r12b, r12b
	je .L149dd7
	mov rcx, qword ptr [rip + outgoing_hit_events]
	xor ebx, ebx
	xor r14d, r14d
.L149d8d:
	test rcx, rcx
	je .L149dd7
	cmp r14, 15
	ja .L149dd7
	cmp byte ptr [rcx + rbx + 20620], r12b
	jne .L149dce
	cmp word ptr [rcx + rbx + 20622], r15w
	jne .L149dce
	vzeroupper
	call get_session_time_ms
	mov rcx, qword ptr [rip + outgoing_hit_events]
	sub eax, dword ptr [rcx + rbx + 20628]
	cmp eax, 999
	jbe .L14a941
.L149dce:
	inc r14
	add rbx, 24
	jmp .L149d8d
.L149dd7:
	mov r12d, dword ptr [rbp - 80]
.L149ddb:
	mov r14, qword ptr [rbp - 56]
	lea rsi, [rbp - 752]
	mov edi, r12d
	vcvtpd2ps xmm0, xmmword ptr [r14 + 72]
	mov eax, dword ptr [r14 + 8]
	mov dword ptr [rbp - 256], eax
	vmovlpd qword ptr [rbp - 304], xmm0
	vcvtsd2ss xmm0, xmm15, qword ptr [r14 + 88]
	vmovss dword ptr [rbp - 296], xmm0
	vzeroupper
	call read_weapon_stats
	test eax, eax
	je .L149e4e
	lea rdi, [rbp - 752]
	lea rsi, [rbp - 528]
	call get_weapon_damage_value
	jmp .L149e52
.L149e30:
	xor ebx, ebx
.L149e32:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L14a240
	mov r12, qword ptr [rbx + 832]
	jmp .L14a243
.L149e4e:
	vxorps xmm0, xmm0, xmm0
.L149e52:
	xor ebx, ebx
	cmp byte ptr [r14 + 50], 0
	vmovss dword ptr [rbp - 80], xmm0
	je .L149e8f
	lea rdi, [rbp - 304]
	lea rsi, [rbp - 528]
	call get_capsule_distance
	vmovss xmm1, dword ptr [rbp - 80]
	vaddss xmm1, xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm1, xmm0
	seta al
	mov dword ptr [rbp - 240], eax
	jmp .L149e99
.L149e8f:
	mov dword ptr [rbp - 240], 0
.L149e99:
	mov r14d, dword ptr [rbp - 44]
	mov edi, r12d
	call is_plain_bullet_weapon
	mov dword ptr [rbp - 140], eax
	call get_native_position_entity
	vmovss xmm1, dword ptr [rbp - 80]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 128], rax
	vucomiss xmm1, xmm0
	vmovaps xmm0, xmm1
	jbe .L149ed3
	call get_vehicle_pool_size
	vmovss xmm0, dword ptr [rbp - 80]
	mov ebx, eax
.L149ed3:
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffcc]
	xor r12d, r12d
	xor r15d, r15d
	mov dword ptr [rbp - 176], ebx
	vmovss dword ptr [rbp - 112], xmm0
.L149eec:
	cmp r12d, ebx
	jae .L149f9c
	cmp r15d, 3
	jg .L149f9c
	mov edi, r12d
	call get_vehicle_by_pool_index
	test rax, rax
	je .L149f90
	mov rcx, qword ptr [rbp - 56]
	mov r14, rax
	cmp r14, qword ptr [rcx + 112]
	je .L149f45
	mov rsi, qword ptr [rbp - 128]
	mov rdi, r14
	call is_entity_ours_to_touch
	test eax, eax
	je .L149f90
	mov rdi, r14
	call is_entity_excluded_from_sync
	test eax, eax
	jne .L149f90
	mov rdi, r14
	call is_own_handle_registered
	test eax, eax
	jne .L149f90
.L149f45:
	mov ebx, r15d
	lea r15, [rbp - 224]
	mov rdi, r14
	mov rsi, r15
	call get_entity_coords_3d
	mov rdi, r15
	lea rsi, [rbp - 528]
	call get_capsule_distance
	vmovss xmm1, dword ptr [rbp - 112]
	vucomiss xmm1, xmm0
	jbe .L149f87
	mov r15d, ebx
	movsxd rax, ebx
	inc r15d
	mov qword ptr [rbp + 8*rax - 656], r14
	jmp .L149f8a
.L149f87:
	mov r15d, ebx
.L149f8a:
	mov ebx, dword ptr [rbp - 176]
.L149f90:
	mov r14d, dword ptr [rbp - 44]
	inc r12d
	jmp .L149eec
.L149f9c:
	test r15d, r15d
	setne bl
	or bl, byte ptr [rbp - 240]
	cmp bl, 1
	jne .L149fc5
	mov rax, qword ptr [rbp - 56]
	mov esi, r14d
	movzx edi, byte ptr [rax + 53]
	call can_players_interact
	test eax, eax
	je .L14a2f9
.L149fc5:
	cmp dword ptr [rbp - 140], 0
	mov dword ptr [rbp - 112], 0
	setne al
	and al, bl
	mov dword ptr [rbp - 128], eax
.L149fdb:
	mov esi, dword ptr [rbp - 256]
	lea rdi, [rbp - 528]
	call log_replayed_shot
	mov rax, qword ptr [rbp - 88]
	test rax, rax
	je .L149ffc
	mov rax, qword ptr [rax + 16]
	jmp .L149ffe
.L149ffc:
	xor eax, eax
.L149ffe:
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rbp - 224], rax
	mov qword ptr [rbp - 176], rax
	mov r12b, byte ptr [rbp - 484]
	mov rax, qword ptr [rcx + 24]
	mov qword ptr [rbp - 216], rax
	test r12b, 16
	jne .L14a03e
.L14a028:
	mov r14d, 4294770687
.L14a02e:
	cmp byte ptr [rbp - 128], 0
	vxorps xmm1, xmm1, xmm1
	jne .L14a06b
	vxorps xmm0, xmm0, xmm0
	jmp .L14a073
.L14a03e:
	xor ebx, ebx
.L14a040:
	cmp rbx, 2
	je .L14a028
	mov rax, qword ptr [rbp + 8*rbx - 224]
	test rax, rax
	je .L14a066
	mov r14d, dword ptr [rax + 160]
	mov edi, r14d
	call is_instant_hit_weapon
	test eax, eax
	jne .L14a02e
.L14a066:
	inc rbx
	jmp .L14a040
.L14a06b:
	vmovss xmm0, dword ptr [rip + online_combat_int_240954]
.L14a073:
	vmovshdup xmm2, xmmword ptr [rbp - 320]
	cmp byte ptr [rbp - 112], 0
	mov rsi, qword ptr [rbp - 176]
	jne .L14a08c
	vmovaps xmm1, xmm2
.L14a08c:
	mov ecx, dword ptr [rbp - 44]
	lea rdi, [rbp - 528]
	mov edx, r14d
	vmovaps xmmword ptr [rbp - 176], xmm2
	call fire_replayed_bullet
	mov rax, qword ptr [rip + remote_model_table]
	inc dword ptr [rax + 13488]
	cmp dword ptr [rbp - 140], 0
	je .L14a0d4
	lea rdi, [rbp - 528]
	call find_spawned_bullet
	mov rbx, rax
	mov rax, qword ptr [rip + remote_model_table]
	jmp .L14a0d6
.L14a0d4:
	xor ebx, ebx
.L14a0d6:
	vmovaps xmm1, xmmword ptr [rbp - 176]
	mov ecx, dword ptr [rbp - 112]
	mov esi, dword ptr [rbp - 256]
	and cl, byte ptr [rbp - 240]
	or esi, 1
	cmp cl, 1
	jne .L14a0fb
	mov dword ptr [rax + 10828], esi
.L14a0fb:
	mov ecx, dword ptr [rax + 13468]
	vxorps xmm0, xmm0, xmm0
	shr r12b, 4
	and r12b, 1
	lea edx, [rcx + 1]
	and ecx, 15
	imul rcx, rcx, 136
	mov dword ptr [rax + 13468], edx
	vmovups ymmword ptr [rax + rcx + 5152], ymm0
	vmovups ymmword ptr [rax + rcx + 5120], ymm0
	vmovups ymmword ptr [rax + rcx + 5088], ymm0
	vmovups ymmword ptr [rax + rcx + 5056], ymm0
	and qword ptr [rax + rcx + 5184], 0
	vmovss xmm0, dword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 528]
	mov qword ptr [rax + rcx + 5072], rdx
	mov edx, dword ptr [rbp - 520]
	mov dword ptr [rax + rcx + 5080], edx
	mov edx, dword ptr [rbp - 192]
	mov dword ptr [rax + rcx + 5068], esi
	vmovss dword ptr [rax + rcx + 5084], xmm0
	vmovss dword ptr [rax + rcx + 5088], xmm1
	mov byte ptr [rax + rcx + 5092], dl
	mov byte ptr [rax + rcx + 5093], r13b
	mov r13d, dword ptr [rbp - 48]
	mov byte ptr [rax + rcx + 5094], r12b
	test rbx, rbx
	je .L1491a5
	lea rax, [rax + rcx + 5056]
	mov qword ptr [rax], rbx
	mov ecx, dword ptr [rbx + 6760]
	mov dword ptr [rax + 8], ecx
	mov eax, dword ptr [rbp - 240]
	and al, byte ptr [rbp - 128]
	mov byte ptr [rbx + 4398], 1
	cmp al, 1
	jne .L14a1f5
	vmovss xmm0, dword ptr [rbp - 80]
	mov edx, dword ptr [rbp - 44]
	lea rcx, [rbp - 528]
	mov rdi, rbx
	xor esi, esi
	vzeroupper
	call queue_replayed_projectile
.L14a1f5:
	cmp byte ptr [rbp - 128], 0
	je .L1491a5
	mov eax, r15d
	xor r12d, r12d
	lea r14, [rbp - 528]
	sar eax, 31
	andn r15d, eax, r15d
.L14a214:
	vmovss xmm0, dword ptr [rbp - 80]
	cmp r15, r12
	je .L1491a5
	mov rsi, qword ptr [rbp + 8*r12 - 656]
	mov edx, dword ptr [rbp - 44]
	mov rdi, rbx
	mov rcx, r14
	vzeroupper
	call queue_replayed_projectile
	inc r12
	jmp .L14a214
.L14a240:
	xor r12d, r12d
.L14a243:
	and qword ptr [rbp - 752], 0
	mov rdi, r14
	call get_vector_length
	mov rdi, r12
	vmovss dword ptr [rbp - 128], xmm0
	call is_valid_pointer
	test eax, eax
	je .L14a697
	mov eax, dword ptr [rbx + 16]
	cmp eax, dword ptr [rbp - 516]
	jne .L14a697
	cmp byte ptr [rbx + 4168], 0
	jne .L14a697
	vmovss xmm0, dword ptr [rbp - 128]
	vucomiss xmm0, dword ptr [rip + int_240138]
	jbe .L14a697
	lea rdi, [rip + online_combat_data_2eb8a0]
	mov ecx, 272
	xor eax, eax
	vmovss xmm0, dword ptr [rip + int_24014c]
	xor edx, edx
	rep stosb byte ptr es:[rdi], al
	lea rax, [rip + online_combat_block_2eb9f0]
	lea rcx, [rip + online_combat_data_2eba00]
	vmovss xmm3, dword ptr [rbp - 128]
.L14a2c4:
	cmp rdx, 12
	je .L14a4a1
	vmovss xmm2, dword ptr [rbp + rdx - 512]
	vmovss xmm1, dword ptr [rbp + rdx - 528]
	vdivss xmm2, xmm2, xmm3
	vmovss dword ptr [rdx + rax], xmm1
	vfmadd132ss xmm2, xmm1, xmm0
	vmovss dword ptr [rdx + rcx], xmm2
	add rdx, 4
	jmp .L14a2c4
.L14a2f9:
	mov al, 1
	mov dword ptr [rbp - 128], 0
	mov dword ptr [rbp - 112], eax
	jmp .L149fdb
.L14a30a:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rbp - 152], xmm0
.L14a31a:
	mov rax, qword ptr [rbp - 112]
	mov r12, qword ptr [rax + 48]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L14a335
	mov r12, qword ptr [r12 + 16]
	jmp .L14a338
.L14a335:
	xor r12d, r12d
.L14a338:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L14a35c
	mov eax, dword ptr [r12 + 76]
	add eax, -2
	cmp eax, 14
	ja .L14a35c
	add r12, 76
	mov qword ptr [rbp - 208], r12
.L14a35c:
	vmovaps xmm1, xmmword ptr [rbp - 192]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jb .L14947e
	vmovss xmm0, dword ptr [rip + int_240a04]
	vucomiss xmm0, xmm1
	jbe .L14947e
	vmovss xmm1, dword ptr [rbp - 152]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jb .L14947e
	vmovss xmm0, dword ptr [rip + int_23fc90]
	vucomiss xmm0, dword ptr [rbp - 152]
	jbe .L14947e
	lea rdi, [rbp - 636]
	lea rsi, [rbp - 304]
	call unpack_vector_int8
	test eax, eax
	je .L14947e
	mov edi, dword ptr [rbp - 44]
	mov esi, r15d
	call spend_player_event_budget
	test eax, eax
	je .L14947e
	lea rdi, [rbp - 752]
	lea rsi, [rbp - 304]
	lea rdx, [rbp - 272]
	call transform_by_matrix
	imul rax, r15, 6
	xor r15d, r15d
	xor ebx, ebx
	mov qword ptr [rbp - 112], rax
.L14a405:
	movsxd r12, r15d
	cmp qword ptr [rbp - 112], rbx
	je .L14a8e6
	vmovd xmm0, dword ptr [rbp + rbx - 632]
	vbroadcastss xmm1, dword ptr [rip + int_23fc90]
	movsx eax, word ptr [rbp + rbx - 628]
	lea rdi, [rbp - 752]
	lea rsi, [rbp - 680]
	vpmovsxwd xmm0, xmm0
	vcvtdq2ps xmm0, xmm0
	vdivps xmm0, xmm0, xmm1
	vmovlps qword ptr [rbp - 680], xmm0
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_23fc90]
	vmovss dword ptr [rbp - 672], xmm0
	vmovss xmm0, dword ptr [rip + int_240138]
	call is_point_inside_bounds
	test eax, eax
	je .L14a498
	imul rax, r12, 12
	lea rdi, [rbp - 752]
	lea rsi, [rbp - 680]
	lea r15d, [r12 + 1]
	lea rdx, [rbp + rax - 528]
	call add_bounds_centre_offset
.L14a498:
	add rbx, 6
	jmp .L14a405
.L14a4a1:
	vmovups ymm0, ymmword ptr [r12 + 64]
	vmovups ymm1, ymmword ptr [r12 + 80]
	mov rsi, qword ptr [rbp - 88]
	lea rdx, [rip + online_combat_block_2eb9b0]
	movzx edi, word ptr [rbp - 468]
	mov r13b, 1
	lea r12, [rip + online_combat_data_2eb8a0]
	vmovups ymmword ptr [rip + online_combat_data_2eb9c0], ymm1
	vmovups ymmword ptr [rip + online_combat_block_2eb9b0], ymm0
	vmovaps xmm0, xmmword ptr [rip + online_combat_block_2eb9f0]
	vmovaps xmmword ptr [rip + online_combat_block_2eb9e0], xmm0
	vmovsd xmm0, qword ptr [rip + online_combat_long_2420f0]
	vmovsd qword ptr [rip + online_combat_long_2eb8c4], xmm0
	or dword ptr [rip + online_combat_int_2eb8d0], -1
	or qword ptr [rip + online_combat_long_2eb8d8], -1
	mov byte ptr [rip + online_combat_byte_2eb8e8], 2
	vmovsd xmm0, qword ptr [rip + long_2417c0]
	mov rsi, qword ptr [rsi + 16]
	mov qword ptr [rip + online_combat_long_2eb8f0], rsi
	mov qword ptr [rip + online_combat_long_2eb908], rdx
	mov qword ptr [rip + online_combat_long_2eb910], rax
	mov qword ptr [rip + online_combat_long_2eb918], rcx
	or qword ptr [rip + online_combat_long_2eb964], -1
	movabs rax, 18014398509481983
	mov qword ptr [rip + online_combat_long_2eb970], rax
	mov byte ptr [rip + online_combat_byte_2eb97c], r13b
	vmovsd qword ptr [rip + online_combat_long_2eb988], xmm0
	vzeroupper
	call decode_projectile_lifetime
	vmovss xmm2, dword ptr [rbp - 128]
	vmovsd xmm1, qword ptr [rip + online_combat_long_2420f0]
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	vmovss dword ptr [rip + online_combat_int_2eb990], xmm0
	vmovss dword ptr [rip + online_combat_int_2eb994], xmm2
	vmovsd qword ptr [rip + online_combat_long_2eb998], xmm1
	mov dword ptr [rip + online_combat_int_2eb9a0], 3212836864
	mov byte ptr [rip + online_combat_byte_2eb9a4], r13b
	mov word ptr [rip + online_combat_short_2eb9a9], 257
	call rax
	lea r13, [rbp - 752]
	mov eax, GAME_CODE_385CBB0
	mov rdi, rbx
	mov rsi, r12
	xor ecx, ecx
	mov rdx, r13
	call rax
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
	mov rbx, qword ptr [r13]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L14a697
	mov edi, GAME_CODE_C68B50
	mov rsi, rbx
	call get_entity_component_checked
	test rax, rax
	je .L14a697
	mov rdi, qword ptr [rbp - 80]
	mov rsi, rax
	mov rbx, rax
	call bind_projectile_object
	mov rax, qword ptr [rip + outgoing_hit_events]
	vbroadcastss xmm1, dword ptr [rip + int_240a00]
	lea rsi, [rbp - 752]
	lea rdi, [rbp - 612]
	inc dword ptr [rax + 21024]
	vmovd xmm0, dword ptr [rbp - 604]
	movsx eax, word ptr [rbp - 600]
	vpmovsxwd xmm0, xmm0
	vcvtdq2ps xmm0, xmm0
	vdivps xmm0, xmm0, xmm1
	vmovlps qword ptr [rbp - 224], xmm0
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	vmovss dword ptr [rbp - 216], xmm0
	call unpack_quaternion_int16
	test byte ptr [rbp - 592], 1
	jne .L14aa2c
	lea rdx, [rbp - 224]
	mov rdi, rbx
	mov rsi, r14
	call set_projectile_velocity
	jmp .L1488a5
.L14a697:
	mov r14, qword ptr [rbp - 620]
	lea rbx, [rip + remote_combat_records]
	xor r15d, r15d
.L14a6a8:
	cmp r15, 8
	je .L14a707
	cmp byte ptr [rbx + 20], 0
	je .L14a6bd
	inc r15
	add rbx, 24
	jmp .L14a6a8
.L14a6bd:
	mov rdi, r14
	call is_model_large_enough
	test eax, eax
	je .L14a707
	call has_free_script_handle_slots
	test eax, eax
	je .L14a707
	lea rdi, [rbp - 656]
	mov rsi, r14
	mov rdx, rbx
	call probe_for_ground_or_obstacle
	test eax, eax
	js .L14a707
	mov al, 1
	mov byte ptr [rbx + 20], al
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov rdx, qword ptr [rbp - 80]
	mov dword ptr [rbx + 16], ecx
	mov byte ptr [rdx + 1], al
	mov word ptr [rdx + 6], r15w
	jmp .L1488a5
.L14a707:
	mov rax, qword ptr [rip + outgoing_hit_events]
	inc dword ptr [rax + 21032]
	jmp .L1488a5
.L14a719:
	movzx eax, word ptr [rbp - 128]
	mov word ptr [r13 + rbx + 4], ax
	mov dword ptr [r13 + rbx + 16], r15d
	jmp .L1488a5
.L14a72d:
	push -1
	pop r13
	mov r12d, dword ptr [rbp - 512]
	xor ecx, ecx
	xor r15d, r15d
	xor eax, eax
.L14a73f:
	cmp rcx, 48
	je .L14a7bf
	mov dl, byte ptr [r14 + r15 + 8909]
	test dl, dl
	je .L14a773
	mov esi, dword ptr [rbp - 192]
	cmp byte ptr [r14 + r15 + 8908], sil
	jne .L14a773
	cmp dword ptr [r14 + r15 + 8916], r12d
	je .L14aa01
	inc eax
	jmp .L14a782
.L14a773:
	test r13d, r13d
	mov esi, ecx
	cmovns esi, r13d
	test dl, dl
	cmove r13d, esi
.L14a782:
	inc rcx
	add r15, 28
	jmp .L14a73f
.L14a78b:
	test ecx, ecx
	js .L1491a1
	mov eax, ecx
	mov ecx, dword ptr [rbp - 192]
	mov edx, dword ptr [rbp - 80]
	cmp bl, 2
	mov byte ptr [r14 + 8*rax + 10304], cl
	sete byte ptr [r14 + 8*rax + 10305]
	mov dword ptr [r14 + 8*rax + 10308], edx
	jmp .L1491a1
.L14a7bf:
	test bl, bl
	setne cl
	test r13d, r13d
	sets dl
	or dl, cl
	cmp eax, 24
	setge al
	or al, dl
	jne .L1491a1
	mov rax, qword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 44]
	movzx edi, byte ptr [rax + 53]
	call can_players_interact
	test eax, eax
	je .L1491a1
	vmovsd xmm0, qword ptr [rbp - 528]
	vmovss xmm2, dword ptr [rbp - 520]
	vmovsd xmm1, qword ptr [rip + block_242250]
	lea rbx, [rbp - 656]
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	vmovsd qword ptr [rbx], xmm0
	vmovss dword ptr [rbx + 8], xmm2
	and dword ptr [rbx + 12], 0
	and qword ptr [rbx + 16], 0
	or dword ptr [rbx + 24], -1
	vmovsd qword ptr [rbx + 28], xmm1
	vmovaps xmm2, xmmword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	vextractps dword ptr [rbx + 36], xmm2, 2
	and dword ptr [rbx + 40], 0
	vmovlps qword ptr [rbx + 44], xmm1
	and qword ptr [rbx + 52], 0
	and dword ptr [rbx + 60], 0
	call rax
	mov eax, GAME_CODE_859D4F0
	mov rdi, rbx
	call rax
	mov ebx, eax
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
	cmp ebx, -1
	je .L1491a1
	mov ecx, r13d
	mov rax, qword ptr [rip + remote_model_table]
	mov edx, dword ptr [rbp - 192]
	mov esi, dword ptr [rbp - 80]
	imul rcx, rcx, 28
	mov byte ptr [rax + rcx + 8908], dl
	mov byte ptr [rax + rcx + 8909], 1
	mov dword ptr [rax + rcx + 8912], ebx
	mov dword ptr [rax + rcx + 8916], r12d
	mov dword ptr [rax + rcx + 8920], esi
	lea rsi, [rbp - 528]
	mov rdx, qword ptr [rsi]
	mov qword ptr [rax + rcx + 8896], rdx
	mov edx, dword ptr [rsi + 8]
	mov dword ptr [rax + rcx + 8904], edx
	push 1
	pop rdx
	mov edi, ebx
	call apply_spawned_projectile_data
	jmp .L1491a1
.L14a8e6:
	mov rax, qword ptr [rip + online_hit_table]
	add dword ptr [rax + 8684], r15d
	test r15d, r15d
	je .L14a931
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 136]
	cmp rcx, qword ptr [rax + 112]
	jne .L14a931
	mov rax, qword ptr [rip + online_local_packet]
	mov ecx, dword ptr [rbp - 44]
	mov dword ptr [rax + 6952], ecx
	mov rcx, qword ptr [rbp - 56]
	mov ecx, dword ptr [rcx + 8]
	or ecx, 1
	mov dword ptr [rax + 6956], ecx
	mov byte ptr [rax + 6938], 1
.L14a931:
	test r14b, r14b
	je .L14a9e8
	xor ebx, ebx
	jmp .L14ab03
.L14a941:
	mov eax, dword ptr [rcx + rbx + 20640]
	mov dword ptr [rbp - 264], eax
	mov rax, qword ptr [rcx + rbx + 20632]
	mov qword ptr [rbp - 272], rax
	movzx eax, byte ptr [rcx + rbx + 20621]
.L14a965:
	mov r12d, dword ptr [rbp - 80]
	test eax, eax
	je .L149ddb
	vmovss xmm1, dword ptr [rbp - 268]
	vmovss xmm0, dword ptr [rbp - 272]
	vmovss xmm2, dword ptr [rip + int_240a00]
	vsubss xmm1, xmm1, dword ptr [rbp - 524]
	vsubss xmm0, xmm0, dword ptr [rbp - 528]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbp - 264]
	vsubss xmm0, xmm0, dword ptr [rbp - 520]
	vfmadd213ss xmm0, xmm0, xmm1
	vucomiss xmm2, xmm0
	jbe .L149ddb
	mov eax, dword ptr [rbp - 264]
	mov rcx, qword ptr [rbp - 272]
	mov dword ptr [rbp - 520], eax
	mov qword ptr [rbp - 528], rcx
	jmp .L149ddb
.L14a9e0:
	xor r12d, r12d
	jmp .L1495df
.L14a9e8:
	cmp r13w, 61440
	jb .L14aabc
	mov rax, qword ptr [rbp - 56]
	mov rax, qword ptr [rax + 24]
	jmp .L14aac8
.L14aa01:
	mov edi, dword ptr [r14 + r15 + 8912]
	cmp bl, 1
	jne .L14abad
	call release_model_request
	mov rax, qword ptr [rip + remote_model_table]
	mov byte ptr [rax + r15 + 8909], 0
	jmp .L1491a1
.L14aa2c:
	lea rsi, [rbp - 528]
	lea rcx, [rbp - 752]
	lea r8, [rbp - 224]
	mov rdi, rbx
	mov rdx, r14
	xor r9d, r9d
	xor r12d, r12d
	call apply_projectile_transform
	mov rax, qword ptr [rip + outgoing_hit_events]
.L14aa59:
	lea rcx, [r12 + 12]
	cmp rcx, 396
	je .L1488a5
	mov dl, byte ptr [rax + r12 + 20224]
	cmp dl, byte ptr [rbp - 192]
	je .L14aa82
	mov r12, rcx
	test dl, dl
	jne .L14aa59
.L14aa82:
	mov edx, dword ptr [rbp - 192]
	mov byte ptr [rax + rcx + 20212], dl
	mov edx, dword ptr [rbp - 644]
	mov dword ptr [rax + rcx + 20216], edx
	mov dword ptr [rax + rcx + 20220], r15d
	mov rcx, qword ptr [rbp - 88]
	mov byte ptr [rcx + 35], 1
	mov dword ptr [rcx + 92], edx
	mov dword ptr [rcx + 76], r15d
	and dword ptr [rcx + 88], 0
	jmp .L1488a5
.L14aabc:
	mov rdi, qword ptr [rbp - 136]
	call find_other_vehicle_occupant
.L14aac8:
	sub rsp, 8
	mov rdi, qword ptr [rbp - 88]
	mov esi, dword ptr [rbp - 80]
	lea rdx, [rbp - 224]
	lea rcx, [rbp - 528]
	lea r9, [rbp - 272]
	mov r8d, r15d
	push rax
	call add_blood_decals
	pop rcx
	pop rdx
	mov rcx, qword ptr [rip + online_hit_table]
	movsxd rbx, eax
	add dword ptr [rcx + 8688], eax
.L14ab03:
	vmovss xmm0, dword ptr [rbp - 152]
	xor r13d, r13d
	cmp dword ptr [rbp - 128], 3
	vmulss xmm0, xmm0, dword ptr [rbp - 192]
	sete r13b
	or r13d, 2
	cmp dword ptr [rbp - 80], 3983433736
	vmovss dword ptr [rbp - 56], xmm0
	push 70
	pop rax
	push 50
	pop rcx
	cmove ecx, eax
	lea r15, [rip + online_combat_data_273050]
	vcvtsi2ss xmm0, xmm15, ecx
	vmovss dword ptr [rbp - 112], xmm0
.L14ab47:
	cmp rbx, r12
	jge .L147c88
	vmovss xmm0, dword ptr [rbp - 56]
	mov ecx, dword ptr [rbp - 128]
	mov edx, dword ptr [rbp - 80]
	cmp r14b, 1
	jne .L14ab85
	xor eax, eax
.L14ab63:
	cmp rax, 44
	je .L14ab7d
	cmp dword ptr [rax + r15], edx
	lea rax, [rax + 4]
	jne .L14ab63
	vmovss xmm0, dword ptr [rip + int_240a00]
	jmp .L14ab82
.L14ab7d:
	vmovss xmm0, dword ptr [rbp - 112]
.L14ab82:
	mov ecx, r13d
.L14ab85:
	imul rax, rbx, 12
	mov rdi, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 136]
	lea r9, [rbp - 272]
	lea r8, [rbp + rax - 528]
	call replay_remote_blow
	inc rbx
	jmp .L14ab47
.L14abad:
	lea rsi, [rbp - 528]
	xor edx, edx
	call apply_spawned_projectile_data
	mov rax, qword ptr [rip + remote_model_table]
	mov ecx, dword ptr [rbp - 80]
	mov dword ptr [rax + r15 + 8920], ecx
	jmp .L1491a1
	.size replay_remote_combat_events, . - replay_remote_combat_events
.endif

// Checks a 16-bit vector has about unit length.
.ifndef FROM_C_is_packed_direction_unit
	.section .text.is_packed_direction_unit,"ax",@progbits
	.globl is_packed_direction_unit
	.type is_packed_direction_unit,@function
is_packed_direction_unit:
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
.L14abd8:
	cmp rax, 3
	je .L14abf0
	movsx ecx, word ptr [rdi + 2*rax]
	inc rax
	vcvtsi2ss xmm1, xmm15, ecx
	vfmadd231ss xmm0, xmm1, xmm1
	jmp .L14abd8
.L14abf0:
	vmovss xmm1, dword ptr [rip + int_2408bc]
	vcmpltss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + online_combat_int_2404a0]
	vandps xmm0, xmm1, xmm0
	vmovd eax, xmm0
	and eax, 1
	ret
	.size is_packed_direction_unit, . - is_packed_direction_unit
.endif

// Unsure: moves a matching game effect and its child points to received data.
.ifndef FROM_C_update_remote_fire_points
	.section .text.update_remote_fire_points,"ax",@progbits
	.globl update_remote_fire_points
	.type update_remote_fire_points,@function
update_remote_fire_points:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, dword ptr [GAME_DB406E0]
	mov rbx, rsi
	mov r12, rdi
	xor r14d, r14d
	lea ecx, [rax - 1]
	cmp ecx, 99
	ja .L14ad9d
	mov r15, qword ptr [8*rax + GAME_DB403B8]
	jmp .L14ada0
.L14ad9d:
	xor r15d, r15d
.L14ada0:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L14aedc
	cmp qword ptr [r15 + 72], r12
	jne .L14aedc
	mov eax, dword ptr [r15 + 272]
	cmp eax, dword ptr [GAME_EB99614]
	jne .L14aedc
	mov eax, dword ptr [rbx + 8]
	xor r13d, r13d
	mov dword ptr [r15 + 8], eax
	mov rax, qword ptr [rbx]
	mov qword ptr [r15], rax
	push 1
	pop r14
.L14ade2:
	mov eax, dword ptr [r15 + 496]
	cmp r13, rax
	jae .L14aedc
	cmp r13, 15
	ja .L14aedc
	mov r12, qword ptr [r15 + 8*r13 + 368]
	mov rdi, r12
	call is_valid_pointer
	vmovss xmm2, dword ptr [rip + int_23ff0c]
	test eax, eax
	je .L14aed4
	vmovss xmm1, dword ptr [r12 + 36]
	vmovss xmm0, dword ptr [r12 + 32]
	movzx eax, byte ptr [rbx + 16]
	mov ecx, 0
	cmp r13, rax
	cmovb rcx, r13
	lea rcx, [rbx + 8*rcx]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [r12 + 40]
	vfmadd213ss xmm0, xmm0, xmm1
	vsqrtss xmm0, xmm0, xmm0
	push 8
	pop rdx
.L14ae5a:
	cmp rdx, 11
	je .L14ae7c
	movsx esi, word ptr [rcx + 2*rdx + 14]
	vcvtsi2ss xmm1, xmm15, esi
	vdivss xmm1, xmm1, xmm2
	vmulss xmm1, xmm0, xmm1
	vmovss dword ptr [r12 + 4*rdx], xmm1
	inc rdx
	jmp .L14ae5a
.L14ae7c:
	vmovss xmm0, dword ptr [rip + int_24018c]
	cmp r13, rax
	jae .L14aeab
	vmovss xmm0, dword ptr [rip + int_24018c]
	movzx eax, word ptr [rbx + 8*r13 + 36]
	test ax, ax
	je .L14aeab
	movzx eax, ax
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_240b00]
.L14aeab:
	vmovss dword ptr [r12 + 168], xmm0
	mov rax, qword ptr [rbx]
	mov qword ptr [r12], rax
	mov eax, dword ptr [rbx + 8]
	mov dword ptr [r12 + 8], eax
	mov rax, qword ptr [rbx]
	mov qword ptr [r12 + 16], rax
	mov eax, dword ptr [rbx + 8]
	mov dword ptr [r12 + 24], eax
.L14aed4:
	inc r13
	jmp .L14ade2
.L14aedc:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_remote_fire_points, . - update_remote_fire_points
.endif

// Finds a tracked projectile by owner and id.
.ifndef FROM_C_find_remote_projectile
	.section .text.find_remote_projectile,"ax",@progbits
	.globl find_remote_projectile
	.type find_remote_projectile,@function
find_remote_projectile:
	test edi, edi
	je .L14af28
	mov ecx, 1024
	add rcx, qword ptr [rip + outgoing_hit_events]
	xor eax, eax
	xor edx, edx
.L14af02:
	cmp rdx, 19200
	je .L14af2a
	cmp byte ptr [rcx + rdx + 1], 0
	je .L14af1f
	cmp byte ptr [rcx + rdx], dil
	jne .L14af1f
	cmp word ptr [rcx + rdx + 4], si
	je .L14af2b
.L14af1f:
	add rdx, 200
	jmp .L14af02
.L14af28:
	xor eax, eax
.L14af2a:
	ret
.L14af2b:
	add rcx, rdx
	mov rax, rcx
	ret
	.size find_remote_projectile, . - find_remote_projectile
.endif

// Rebuilds a full time from its low 16 bits.
.ifndef FROM_C_expand_short_timestamp
	.section .text.expand_short_timestamp,"ax",@progbits
	.globl expand_short_timestamp
	.type expand_short_timestamp,@function
expand_short_timestamp:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	mov rdi, rdx
	call get_projectile_time_ms
	mov ecx, eax
	sub ecx, ebx
	movsx ecx, cx
	sub eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size expand_short_timestamp, . - expand_short_timestamp
.endif

// Computes position and velocity after a time, with optional gravity.
.ifndef FROM_C_predict_ballistic_motion
	.section .text.predict_ballistic_motion,"ax",@progbits
	.globl predict_ballistic_motion
	.type predict_ballistic_motion,@function
predict_ballistic_motion:
	vxorps xmm2, xmm2, xmm2
	test esi, esi
	je .L14b044
	vmovss xmm2, dword ptr [rip + int_23fe0c]
.L14b044:
	vmulss xmm1, xmm0, xmm2
	vmulss xmm2, xmm2, dword ptr [rip + int_240138]
	xor eax, eax
	vmulss xmm2, xmm0, xmm2
	vmulss xmm2, xmm0, xmm2
.L14b05a:
	cmp rax, 3
	je .L14b0a1
	vmovaps xmm3, xmm1
	cmp rax, 2
	je .L14b06e
	vxorps xmm3, xmm3, xmm3
.L14b06e:
	vmovss xmm4, dword ptr [rdi + 4*rax + 16]
	vsubss xmm3, xmm4, xmm3
	vmovss dword ptr [rcx + 4*rax], xmm3
	vmovaps xmm3, xmm2
	je .L14b087
	vxorps xmm3, xmm3, xmm3
.L14b087:
	vmovss xmm4, dword ptr [rdi + 4*rax + 16]
	vfmadd213ss xmm4, xmm0, dword ptr [rdi + 4*rax]
	vsubss xmm3, xmm4, xmm3
	vmovss dword ptr [rdx + 4*rax], xmm3
	inc rax
	jmp .L14b05a
.L14b0a1:
	ret
	.size predict_ballistic_motion, . - predict_ballistic_motion
.endif

// Returns how far ahead to extrapolate a remote projectile.
.ifndef FROM_C_get_projectile_lead_time
	.section .text.get_projectile_lead_time,"ax",@progbits
	.globl get_projectile_lead_time
	.type get_projectile_lead_time,@function
get_projectile_lead_time:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rsi
	movzx esi, byte ptr [rdi]
	mov rbx, rdi
	mov rdi, rax
	call get_projectile_time_ms
	mov ecx, dword ptr [rbx + 192]
	mov dl, byte ptr [rbx + 3]
	xor esi, esi
	test dl, dl
	jne .L14b103
	vmovss xmm0, dword ptr [GAME_EB9961C]
	vmovss xmm2, dword ptr [rip + int_23fc90]
	vmovss xmm1, dword ptr [rip + int_240764]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x4e,0x50,0x0f,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x41,0x51,0x0f,0x00
.endif
	vucomiss xmm1, xmm0
	vcvttss2si esi, xmm2
	push 33
	pop rdi
	cmovbe esi, edi
	vucomiss xmm0, dword ptr [rip + int_240a60]
	cmovbe esi, edi
.L14b103:
	test dl, dl
	vxorps xmm0, xmm0, xmm0
	sete dl
	add ecx, esi
	sub eax, ecx
	setns cl
	cmp byte ptr [rbx + 148], 1
	ja .L14b143
	or dl, cl
	je .L14b143
	cmp eax, 4294967097
	mov ecx, 4294967096
	mov edx, 1000
	cmovge ecx, eax
	cmp ecx, edx
	cmovge ecx, edx
	vcvtsi2ss xmm0, xmm15, ecx
	vdivss xmm0, xmm0, dword ptr [rip + int_23fc90]
.L14b143:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_projectile_lead_time, . - get_projectile_lead_time
.endif

// Links a record to a game projectile and prepares it.
.ifndef FROM_C_bind_projectile_object
	.section .text.bind_projectile_object,"ax",@progbits
	.globl bind_projectile_object
	.type bind_projectile_object,@function
bind_projectile_object:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	mov qword ptr [rdi + 24], rsi
	mov rdi, rsi
	mov rbx, rsi
	call get_physics_object_id
	mov dword ptr [r14 + 12], eax
	mov byte ptr [r14 + 1], 2
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp prepare_projectile_for_remote
	.size bind_projectile_object, . - bind_projectile_object
.endif

// Unpacks and normalises a 16-bit quaternion.
.ifndef FROM_C_unpack_quaternion_int16
	.section .text.unpack_quaternion_int16,"ax",@progbits
	.globl unpack_quaternion_int16
	.type unpack_quaternion_int16,@function
unpack_quaternion_int16:
	vmovss xmm1, dword ptr [rip + int_23ff0c]
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
.L14b186:
	cmp rax, 4
	je .L14b1a7
	movsx ecx, word ptr [rdi + 2*rax]
	vcvtsi2ss xmm2, xmm15, ecx
	vdivss xmm2, xmm2, xmm1
	vmovss dword ptr [rsi + 4*rax], xmm2
	vfmadd231ss xmm0, xmm2, xmm2
	inc rax
	jmp .L14b186
.L14b1a7:
	vsqrtss xmm0, xmm0, xmm0
	vmovss xmm1, dword ptr [rip + int_240138]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	xor eax, eax
.L14b1bd:
	cmp rax, 4
	je .L14b1ec
	vucomiss xmm0, xmm1
	jbe .L14b1d4
	vmovss xmm3, dword ptr [rsi + 4*rax]
	vdivss xmm3, xmm3, xmm0
	jmp .L14b1e2
.L14b1d4:
	vmovaps xmm3, xmm2
	cmp rax, 3
	je .L14b1e2
	vxorps xmm3, xmm3, xmm3
.L14b1e2:
	vmovss dword ptr [rsi + 4*rax], xmm3
	inc rax
	jmp .L14b1bd
.L14b1ec:
	ret
	.size unpack_quaternion_int16, . - unpack_quaternion_int16
.endif

// Sets a projectile's position, rotation and velocities.
.ifndef FROM_C_apply_projectile_transform
	.section .text.apply_projectile_transform,"ax",@progbits
	.globl apply_projectile_transform
	.type apply_projectile_transform,@function
apply_projectile_transform:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov rbx, qword ptr [rdi + 8]
	mov r15, rdi
	mov dword ptr [rbp - 44], r9d
	mov qword ptr [rbp - 64], r8
	mov r13, rcx
	mov qword ptr [rbp - 56], rdx
	mov r14, rsi
	and rbx, -16
	mov r12, qword ptr [rbx]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L14b2f7
	cmp qword ptr [r12 + 376], GAME_CODE_57A760
	jne .L14b2f7
	lea rcx, [rbp - 144]
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r13
	mov r12, r14
	call build_world_matrix
	lea r14, [rbp - 80]
	mov rdi, rbx
	mov rsi, r14
	call get_entity_script_handle
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	push 1
	pop r13
	mov r8d, dword ptr [rbp - 44]
	mov eax, GAME_CODE_57A760
	mov rdi, rbx
	lea rsi, [rbp - 144]
	mov edx, r13d
	mov ecx, r13d
	call rax
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
	mov eax, dword ptr [r12 + 8]
	mov rbx, qword ptr [rbp - 56]
	mov rdi, r15
	mov dword ptr [r15 + 600], eax
	mov rsi, rbx
	mov rax, qword ptr [r12]
	mov qword ptr [r15 + 592], rax
	call set_projectile_direction
	vmovss xmm0, dword ptr [rbx]
	vmovss xmm1, dword ptr [rbx + 4]
	vmovss xmm2, dword ptr [rbx + 8]
	mov rdi, r14
	mov esi, r13d
	call set_entity_velocity
	push 4
	pop rdx
	mov rcx, qword ptr [rbp - 64]
	mov edi, NATIVE_SET_ENTITY_ANGULAR_VELOCITY
	mov rsi, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_position
.L14b2f7:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_projectile_transform, . - apply_projectile_transform
.endif

// Sets a projectile's linear and angular velocity.
.ifndef FROM_C_set_projectile_velocity
	.section .text.set_projectile_velocity,"ax",@progbits
	.globl set_projectile_velocity
	.type set_projectile_velocity,@function
set_projectile_velocity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	call set_projectile_direction
	mov rdi, qword ptr [r15 + 8]
	lea r15, [rbp - 48]
	mov rsi, r15
	and rdi, -16
	call get_entity_script_handle
	vmovss xmm0, dword ptr [r14]
	vmovss xmm1, dword ptr [r14 + 4]
	vmovss xmm2, dword ptr [r14 + 8]
	push 1
	pop rsi
	mov rdi, r15
	call set_entity_velocity
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_ANGULAR_VELOCITY
	mov rsi, r15
	mov rcx, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_position
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_projectile_velocity, . - set_projectile_velocity
.endif

// Converts a 16-bit value to seconds, with minimum and infinite.
.ifndef FROM_C_decode_projectile_lifetime
	.section .text.decode_projectile_lifetime,"ax",@progbits
	.globl decode_projectile_lifetime
	.type decode_projectile_lifetime,@function
decode_projectile_lifetime:
	cmp edi, 65535
	je .L14b393
	cmp di, 5
	jb .L14b39c
	movzx eax, di
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	ret
.L14b393:
	vmovss xmm0, dword ptr [rip + online_combat_int_240390]
	ret
.L14b39c:
	vmovss xmm0, dword ptr [rip + int_2403e8]
	ret
	.size decode_projectile_lifetime, . - decode_projectile_lifetime
.endif

// Changes flags and timers so a projectile is controlled remotely.
.ifndef FROM_C_prepare_projectile_for_remote
	.section .text.prepare_projectile_for_remote,"ax",@progbits
	.globl prepare_projectile_for_remote
	.type prepare_projectile_for_remote,@function
prepare_projectile_for_remote:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rsi, qword ptr [rdi + 8]
	mov rbx, rdi
	mov edi, GAME_54809B0
	and rsi, -16
	call get_entity_component_checked
	or qword ptr [rbx + 32], 8
	vmovss xmm0, dword ptr [rip + int_2403e8]
	and qword ptr [rbx + 528], 0
	vucomiss xmm0, dword ptr [rbx + 692]
	jbe .L14b3e9
	mov dword ptr [rbx + 692], 1028443341
.L14b3e9:
	test rax, rax
	je .L14b3f2
	and dword ptr [rax + 56], 0
.L14b3f2:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size prepare_projectile_for_remote, . - prepare_projectile_for_remote
.endif

// Writes the normalised velocity as the projectile's heading.
.ifndef FROM_C_set_projectile_direction
	.section .text.set_projectile_direction,"ax",@progbits
	.globl set_projectile_direction
	.type set_projectile_direction,@function
set_projectile_direction:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov rsi, qword ptr [rdi + 8]
	mov edi, GAME_CODE_5480960
	and rsi, -16
	call get_entity_component_checked
	mov rdi, rbx
	mov r14, rax
	call get_vector_length
	test r14, r14
	setne al
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	seta cl
	and cl, al
	cmp cl, 1
	jne .L14b455
	xor eax, eax
.L14b43a:
	cmp rax, 3
	je .L14b455
	vmovss xmm1, dword ptr [rbx + 4*rax]
	vdivss xmm1, xmm1, xmm0
	vmovss dword ptr [r14 + 4*rax + 32], xmm1
	inc rax
	jmp .L14b43a
.L14b455:
	pop rbx
	pop r14
	pop rbp
	ret
	.size set_projectile_direction, . - set_projectile_direction
.endif

// Each frame moves a remote player's projectile along its predicted path.
.ifndef FROM_C_drive_remote_projectile
	.section .text.drive_remote_projectile,"ax",@progbits
	.globl drive_remote_projectile
	.type drive_remote_projectile,@function
drive_remote_projectile:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	cmp byte ptr [rdi + 148], 3
	mov r15, rdx
	mov r14, rsi
	mov rbx, rdi
	jne .L14b49f
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r15
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp drive_stuck_projectile
.L14b49f:
	cmp byte ptr [rbx + 2], 0
	je .L14b4b1
	mov rdi, r14
	call freeze_projectile_in_place
	mov byte ptr [rbx + 2], 0
.L14b4b1:
	movzx edi, word ptr [rbx + 144]
	call decode_projectile_lifetime
	mov rdi, rbx
	mov rsi, r15
	vmovss dword ptr [r14 + 692], xmm0
	call get_projectile_lead_time
	vmovss dword ptr [rbp - 44], xmm0
	vmovd xmm0, dword ptr [rbx + 136]
	vbroadcastss xmm1, dword ptr [rip + int_240a00]
	xor esi, esi
	lea r15, [rbx + 100]
	vpmovsxwd xmm0, xmm0
	vcvtdq2ps xmm0, xmm0
	vdivps xmm0, xmm0, xmm1
	vmovlps qword ptr [rbp - 56], xmm0
	vmovaps xmmword ptr [rbp - 160], xmm0
	movsx eax, word ptr [rbx + 140]
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	vmovss dword ptr [rbp - 48], xmm0
	vmovss dword ptr [rbp - 60], xmm0
	cmp byte ptr [rbx + 148], 1
	ja .L14b548
	mov rsi, qword ptr [r14 + 8]
	mov edi, GAME_CODE_5480960
	and rsi, -16
	call get_entity_component_checked
	xor esi, esi
	test rax, rax
	sete sil
.L14b548:
	mov qword ptr [rbp - 104], r14
	lea rdx, [rbp - 116]
	lea rcx, [rbp - 92]
	mov rdi, r15
	vmovss xmm0, dword ptr [rbp - 44]
	call predict_ballistic_motion
	lea rdi, [rbx + 128]
	lea rsi, [rbp - 176]
	call unpack_quaternion_int16
	lea rdi, [rbp - 56]
	call get_vector_length
	vmovaps xmmword ptr [rbp - 144], xmm0
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 240]
	vmulss xmm1, xmm0, dword ptr [rbp - 44]
	vmulss xmm0, xmm1, dword ptr [rip + int_240138]
	call sin_cos_approx
	vmovaps xmm3, xmmword ptr [rbp - 144]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm3, dword ptr [rip + int_240a60]
	jbe .L14b5e4
	vmovss xmm2, dword ptr [rbp - 60]
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vbroadcastss xmm0, xmm3
	vdivps xmm0, xmm1, xmm0
	vdivss xmm2, xmm2, xmm3
	vbroadcastss xmm1, dword ptr [rbp - 80]
	vmulps xmm0, xmm0, xmm1
	vmulss xmm1, xmm2, xmm1
.L14b5e4:
	lea r15, [rbp - 192]
	lea r12, [rbp - 240]
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	lea r13, [rbp - 176]
	vmovlps qword ptr [r15], xmm0
	vmovss xmm0, dword ptr [rip + int_240a60]
	vmovss dword ptr [r15 + 8], xmm1
	vmovss xmm1, dword ptr [r12]
	mov rdi, r15
	mov rsi, r13
	mov rdx, r13
	vcmpltss xmm0, xmm0, xmm3
	vblendvps xmm0, xmm2, xmm1, xmm0
	vmovss dword ptr [r15 + 12], xmm0
	call multiply_quaternions_14bd50
	mov rdi, qword ptr [rbp - 104]
	lea r14, [rbp - 216]
	mov rdx, r12
	mov rsi, r14
	call get_object_bone_position
	lea rdi, [rbp - 116]
	mov rsi, r14
	call get_distance_between_points_1367d5
	vmovss dword ptr [rbp - 144], xmm0
	vmovsd xmm0, qword ptr [r12]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	mov eax, 2147483648
	xor eax, dword ptr [r12 + 8]
	lea r14, [rbp - 80]
	lea rsi, [rbp - 192]
	mov rdi, r13
	mov rdx, r14
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [r12 + 12]
	vmovlps qword ptr [r15], xmm0
	mov dword ptr [r15 + 8], eax
	vmovss dword ptr [r15 + 12], xmm1
	call multiply_quaternions_14bd50
	vmovss xmm1, dword ptr [r14 + 12]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, xmm1
	jbe .L14b6d4
	xor eax, eax
.L14b6bf:
	cmp rax, 4
	je .L14b6cf
	xor byte ptr [rbp + 4*rax - 77], -128
	inc rax
	jmp .L14b6bf
.L14b6cf:
	vmovss xmm1, dword ptr [rbp - 68]
.L14b6d4:
	lea rdi, [rbp - 80]
	vmovss dword ptr [rbp - 160], xmm1
	call get_vector_length
	vmovss dword ptr [rbp - 44], xmm0
	vmovss xmm1, dword ptr [rbp - 160]
	call atan2_approx
	vmovss xmm1, dword ptr [rip + int_240918]
	vmovss xmm3, dword ptr [rbp - 44]
	mov r14, qword ptr [rbp - 104]
	vaddss xmm0, xmm0, xmm0
	xor eax, eax
.L14b70e:
	cmp rax, 3
	je .L14b73b
	vucomiss xmm3, xmm1
	vxorps xmm2, xmm2, xmm2
	jbe .L14b72d
	vmovss xmm2, dword ptr [rbp + 4*rax - 80]
	vdivss xmm2, xmm2, dword ptr [rbp - 44]
	vmulss xmm2, xmm0, xmm2
.L14b72d:
	vmovss dword ptr [rbp + 4*rax - 204], xmm2
	inc rax
	jmp .L14b70e
.L14b73b:
	mov al, byte ptr [rbx + 148]
	test al, al
	je .L14b782
	vmovss xmm1, dword ptr [rbp - 144]
	cmp al, 2
	je .L14b7e5
	vucomiss xmm1, dword ptr [rip + int_240858]
	ja .L14b7e5
	vucomiss xmm0, dword ptr [rip + int_2403e8]
	ja .L14b7e5
.L14b76d:
	lea rsi, [rbp - 92]
	lea rdx, [rbp - 56]
	mov rdi, r14
	call set_projectile_velocity
	jmp .L14b80f
.L14b782:
	vmovss xmm1, dword ptr [rbp - 144]
	vucomiss xmm1, dword ptr [rip + int_23ff64]
	ja .L14b7e5
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	ja .L14b7e5
	vmovss xmm0, dword ptr [rip + int_2403d0]
	xor eax, eax
.L14b7a8:
	cmp rax, 3
	je .L14b76d
	vmovss xmm1, dword ptr [rbp + 4*rax - 116]
	vmovss xmm2, dword ptr [rbp + 4*rax - 204]
	vsubss xmm1, xmm1, dword ptr [rbp + 4*rax - 216]
	vfmadd213ss xmm2, xmm0, dword ptr [rbp + 4*rax - 56]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 92]
	vmovss dword ptr [rbp + 4*rax - 56], xmm2
	vmovss dword ptr [rbp + 4*rax - 92], xmm1
	inc rax
	jmp .L14b7a8
.L14b7e5:
	xor r9d, r9d
	vucomiss xmm1, dword ptr [rip + int_2401d4]
	lea rsi, [rbp - 116]
	lea rdx, [rbp - 92]
	lea rcx, [rbp - 176]
	lea r8, [rbp - 56]
	mov rdi, r14
	seta r9b
	call apply_projectile_transform
.L14b80f:
	cmp byte ptr [rbx + 148], 2
	jne .L14b84c
	mov rdi, qword ptr [r14 + 8]
	lea r14, [rbp - 192]
	mov rsi, r14
	and rdi, -16
	call get_entity_script_handle
	push 3
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov byte ptr [rbx + 2], 1
.L14b84c:
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size drive_remote_projectile, . - drive_remote_projectile
.endif

// Keeps a remote projectile attached to the thing it stuck to.
.ifndef FROM_C_drive_stuck_projectile
	.section .text.drive_stuck_projectile,"ax",@progbits
	.globl drive_stuck_projectile
	.type drive_stuck_projectile,@function
drive_stuck_projectile:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	movzx ebx, byte ptr [rdi + 190]
	mov r15, rdx
	mov r14, rdi
	mov qword ptr [rbp - 112], rsi
	mov qword ptr [rbp - 48], rdi
	mov qword ptr [rbp - 104], rdx
	cmp ebx, 2
	je .L14b8af
	cmp ebx, 3
	jne .L14b8ef
	mov al, byte ptr [r14 + 191]
	test al, al
	je .L14b8ef
	cmp al, byte ptr [r15 + 53]
	jne .L14b8c6
	mov r12, qword ptr [r15 + 24]
	jmp .L14b9dd
.L14b8af:
	mov al, byte ptr [r14 + 191]
	test al, al
	je .L14b8ef
	cmp al, byte ptr [r15 + 53]
	jne .L14b8d6
	mov r12, qword ptr [r15 + 112]
	jmp .L14b8e6
.L14b8c6:
	movzx edi, al
	call get_remote_player_ped
	mov r12, rax
	jmp .L14b9dd
.L14b8d6:
	movzx edi, al
	call find_car_copy_of_player
	test rax, rax
	je .L14b8ef
	mov r12, qword ptr [rax]
.L14b8e6:
	test r12, r12
	jne .L14b9dd
.L14b8ef:
	mov rax, qword ptr [r14 + 152]
	lea rdi, [8*rbx + GAME_EB99500]
	mov qword ptr [rbp - 128], rax
	call read_game_global_pointer
	test rax, rax
	je .L14b91a
	mov r14, qword ptr [rax + 32]
	test r14, r14
	je .L14b91a
	mov ebx, dword ptr [rax + 12]
	jmp .L14b91f
.L14b91a:
	xor r14d, r14d
	xor ebx, ebx
.L14b91f:
	mov rcx, qword ptr [rbp - 48]
	vmovss xmm0, dword ptr [rip + int_24033c]
	xor r13d, r13d
	mov qword ptr [rbp - 64], 0
	mov qword ptr [rbp - 72], rax
	mov r15b, byte ptr [rcx + 190]
	add rcx, 160
	mov qword ptr [rbp - 120], rcx
	vmovss dword ptr [rbp - 52], xmm0
.L14b951:
	test r15b, r15b
	je .L14b9d5
	cmp r13, rbx
	jae .L14b9d5
	mov ecx, dword ptr [r14 + 4*r13]
	not ecx
	test ecx, 131071
	jne .L14b9cd
	mov r12, qword ptr [rax]
	test r12, r12
	je .L14b9cd
	mov ecx, dword ptr [rax + 8]
	imul rcx, r13
	add r12, rcx
	cmp byte ptr [r12 + 48], r15b
	jne .L14b9cd
	mov rdi, r12
	call get_entity_model_hash
	cmp rax, qword ptr [rbp - 128]
	jne .L14b9c9
	mov rdi, r12
	lea rsi, [rbp - 256]
	call get_entity_coords_3d
	mov rsi, qword ptr [rbp - 120]
	lea rdi, [rbp - 256]
	call get_distance_between_points_1367d5
	vmovss xmm1, dword ptr [rbp - 52]
	mov rax, qword ptr [rbp - 72]
	vucomiss xmm1, xmm0
	jbe .L14b9cd
	mov qword ptr [rbp - 64], r12
	vmovss dword ptr [rbp - 52], xmm0
	jmp .L14b9cd
.L14b9c9:
	mov rax, qword ptr [rbp - 72]
.L14b9cd:
	inc r13
	jmp .L14b951
.L14b9d5:
	mov r14, qword ptr [rbp - 48]
	mov r12, qword ptr [rbp - 64]
.L14b9dd:
	cmp byte ptr [r14 + 2], 0
	mov rbx, qword ptr [rbp - 112]
	lea rsi, [r14 + 100]
	je .L14b9ff
	mov rdi, rbx
	mov rdx, r12
	call is_projectile_stuck_to
	test eax, eax
	jne .L14bc56
.L14b9ff:
	test r12, r12
	je .L14ba4c
	mov r13, r12
	mov r12d, dword ptr [r14 + 172]
	test r12, r12
	je .L14ba55
	lea rsi, [rbp - 256]
	mov rdi, r13
	call get_entity_script_handle
	xor r15d, r15d
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_BONE_INDEX_BY_NAME
	lea rsi, [rbp - 256]
	mov rcx, r12
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r12, rax
	test r12d, r12d
	jns .L14ba59
	jmp .L14ba8c
.L14ba4c:
	push -1
	pop r12
	xor r15d, r15d
	jmp .L14ba8c
.L14ba55:
	push -1
	pop r12
.L14ba59:
	lea r15, [rbp - 268]
	mov rdi, r13
	mov rsi, r15
	call get_entity_coords_3d
	vmovss xmm0, dword ptr [rip + int_24094c]
	movzx esi, byte ptr [r14]
	mov rdi, qword ptr [rbp - 104]
	mov rdx, r15
	call is_point_near_body_record
	xor r15d, r15d
	test eax, eax
	cmovne r15, r13
.L14ba8c:
	cmp byte ptr [r14 + 2], 0
	lea r13, [r14 + 100]
	je .L14bab1
	test r15, r15
	jne .L14bab1
	mov rdi, rbx
	mov rsi, r13
	xor edx, edx
	call is_projectile_stuck_to
	test eax, eax
	jne .L14bc51
.L14bab1:
	mov r14, qword ptr [rbx + 8]
	lea rsi, [rbp - 96]
	and r14, -16
	mov rdi, r14
	call get_entity_script_handle
	mov edi, GAME_CODE_417710
	mov rsi, r14
	call get_entity_component_checked
	test rax, rax
	je .L14baf0
	lea rsi, [rbp - 96]
	push 4
	pop rdx
	mov edi, NATIVE_DETACH_ENTITY
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L14baf0:
	test r15, r15
	je .L14bbef
	lea r14, [rbp - 320]
	mov rdi, r15
	mov rsi, r14
	call get_entity_script_handle
	mov rax, qword ptr [rbp - 48]
	lea rsi, [rbp - 144]
	lea rdi, [rax + 182]
	call convert_quaternion_to_angles
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovaps xmm1, xmmword ptr [r14]
	movsxd rax, r12d
	vmovaps xmmword ptr [rbp - 240], xmm1
	vmovaps xmmword ptr [rbp - 256], xmm0
	mov qword ptr [rbp - 224], rax
	push 40
	pop rax
.L14bb49:
	and qword ptr [rbp + rax - 256], 0
	add rax, 8
	cmp rax, 112
	jne .L14bb49
	mov r14, qword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 304]
	vbroadcastss xmm2, dword ptr [rip + int_23fc90]
	lea rsi, [rbp - 256]
	vmovups ymmword ptr [rcx], ymm0
	vmovd xmm1, dword ptr [r14 + 176]
	movsx eax, word ptr [r14 + 180]
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_23fc90]
	vpmovsxwd xmm1, xmm1
	vcvtdq2ps xmm1, xmm1
	vdivps xmm1, xmm1, xmm2
	vmovsd xmm2, qword ptr [rbp - 144]
	vmovlps qword ptr [rsi + 40], xmm1
	vmovss dword ptr [rsi + 48], xmm0
	vmovss xmm0, dword ptr [rbp - 136]
	and dword ptr [rsi + 52], 0
	vmovsd qword ptr [rsi + 56], xmm2
	vmovss dword ptr [rsi + 64], xmm0
	and dword ptr [rsi + 68], 0
	mov qword ptr [rsi + 104], 2
	push 14
	pop rdx
	mov edi, NATIVE_ATTACH_ENTITY_TO_ENTITY
	vzeroupper
	call call_native_guarded
	jmp .L14bc51
.L14bbef:
	lea r14, [rbp - 304]
	mov r12, rbx
	mov rbx, qword ptr [rbp - 48]
	lea r15, [rbp - 256]
	and dword ptr [r14 + 8], 0
	and qword ptr [r14], 0
	mov rsi, r15
	lea rdi, [rbx + 128]
	call unpack_quaternion_int16
	push 1
	pop r9
	mov rdi, r12
	mov rsi, r13
	mov rdx, r14
	mov r8, r14
	mov rcx, r15
	mov r14, rbx
	call apply_projectile_transform
	lea rsi, [rbp - 96]
	push 3
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L14bc51:
	mov byte ptr [r14 + 2], 1
.L14bc56:
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size drive_stuck_projectile, . - drive_stuck_projectile
.endif

// Turns a property of a projectile's entity on and another off through natives.
.ifndef FROM_C_freeze_projectile_in_place
	.section .text.freeze_projectile_in_place,"ax",@progbits
	.globl freeze_projectile_in_place
	.type freeze_projectile_in_place,@function
freeze_projectile_in_place:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rdi, qword ptr [rdi + 8]
	lea rbx, [rbp - 32]
	mov rsi, rbx
	and rdi, -16
	call get_entity_script_handle
	push 4
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_DETACH_ENTITY
	mov rsi, rbx
	mov r8, rcx
	xor r9d, r9d
	call call_native_int
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size freeze_projectile_in_place, . - freeze_projectile_in_place
.endif

// Checks a projectile is attached to the expected object or rests at the point.
.ifndef FROM_C_is_projectile_stuck_to
	.section .text.is_projectile_stuck_to,"ax",@progbits
	.globl is_projectile_stuck_to
	.type is_projectile_stuck_to,@function
is_projectile_stuck_to:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rbx, rsi
	mov rsi, qword ptr [rdi + 8]
	mov r15, rdi
	mov edi, GAME_CODE_417710
	mov r14, rdx
	and rsi, -16
	call get_entity_component_checked
	test rax, rax
	je .L14bcfb
	cmp byte ptr [rax + 332], 0
	je .L14bcfb
	mov r12, qword ptr [rax + 16]
	jmp .L14bcfe
.L14bcfb:
	xor r12d, r12d
.L14bcfe:
	mov rdi, qword ptr [r15 + 8]
	lea rsi, [rbp - 44]
	and rdi, -16
	call get_entity_coords_3d
	test r14, r14
	je .L14bd1c
	cmp r12, r14
	sete al
	jmp .L14bd40
.L14bd1c:
	test r12, r12
	je .L14bd25
	xor eax, eax
	jmp .L14bd40
.L14bd25:
	lea rdi, [rbp - 44]
	mov rsi, rbx
	call get_distance_between_points_1367d5
	vmovss xmm1, dword ptr [rip + int_240864]
	vucomiss xmm1, xmm0
	seta al
.L14bd40:
	movzx eax, al
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size is_projectile_stuck_to, . - is_projectile_stuck_to
.endif

// Stores a replayed projectile's data in a free entry of an 80-slot list.
.ifndef FROM_C_queue_replayed_projectile
	.section .text.queue_replayed_projectile,"ax",@progbits
	.globl queue_replayed_projectile
	.type queue_replayed_projectile,@function
queue_replayed_projectile:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rax, qword ptr [rip + remote_model_table]
	xor r8d, r8d
	lea rbx, [rax + 832]
.L14bdd3:
	lea r14, [r8 + 48]
	cmp r14, 3888
	je .L14be4f
	cmp qword ptr [rbx + r8], 0
	mov r8, r14
	jne .L14bdd3
	mov qword ptr [rbx + r14 - 48], rdi
	mov qword ptr [rbx + r14 - 40], rsi
	mov edi, dword ptr [rdi + 6760]
	mov dword ptr [rbx + r14 - 32], edi
	mov edi, dword ptr [rcx + 12]
	mov dword ptr [rbx + r14 - 28], edi
	mov byte ptr [rbx + r14 - 4], dl
	mov dl, byte ptr [rcx + 43]
	mov byte ptr [rbx + r14 - 3], dl
	vmovss dword ptr [rbx + r14 - 8], xmm0
	mov rdx, qword ptr [rcx]
	mov qword ptr [rbx + r14 - 20], rdx
	mov ecx, dword ptr [rcx + 8]
	mov dword ptr [rbx + r14 - 12], ecx
	test rsi, rsi
	je .L14be4f
	lea rax, [rax + r14 + 808]
	mov rdi, rsi
	mov rsi, rax
	call is_live_vehicle_pointer
	test eax, eax
	jne .L14be4f
	add rbx, r14
	and qword ptr [rbx - 48], 0
.L14be4f:
	pop rbx
	pop r14
	pop rbp
	ret
	.size queue_replayed_projectile, . - queue_replayed_projectile
.endif

// Finds the new pool object of an owner and copies the received fields into it.
.ifndef FROM_C_apply_spawned_projectile_data
	.section .text.apply_spawned_projectile_data,"ax",@progbits
	.globl apply_spawned_projectile_data
	.type apply_spawned_projectile_data,@function
apply_spawned_projectile_data:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	mov r12d, edi
	xor r13d, r13d
	lea r15, [rbp - 48]
	mov dword ptr [rbp - 44], edx
.L14be72:
	cmp r13d, 128
	je .L14bf96
	mov edi, r13d
	mov rsi, r15
	call get_pool_object_by_index
	test rax, rax
	je .L14be9b
	mov r14, rax
	cmp dword ptr [rax + 272], r12d
	je .L14bea0
.L14be9b:
	inc r13d
	jmp .L14be72
.L14bea0:
	vmovss xmm0, dword ptr [rbx + 24]
	cmp dword ptr [rbp - 44], 0
	vmovss dword ptr [r14 + 212], xmm0
	vmovss xmm0, dword ptr [rbx + 40]
	vmovss dword ptr [r14 + 228], xmm0
	vmovss xmm0, dword ptr [rbx + 44]
	vmovss dword ptr [r14 + 404], xmm0
	vmovss xmm0, dword ptr [rbx + 32]
	vmovss dword ptr [r14 + 400], xmm0
	vmovss xmm0, dword ptr [rbx + 36]
	vmovss dword ptr [r14 + 468], xmm0
	je .L14bf96
	mov eax, dword ptr [rbx + 20]
	mov r12, qword ptr [GAME_E8F0558]
	mov r15, qword ptr [rbx + 60]
	mov edi, GAME_DA5C528
	mov dword ptr [r14 + 412], eax
	vmovss xmm0, dword ptr [rbx + 28]
	vmovss dword ptr [r14 + 216], xmm0
	vmovss xmm0, dword ptr [rbx + 48]
	vmovss dword ptr [r14 + 220], xmm0
	vmovss xmm0, dword ptr [rbx + 52]
	vmovss dword ptr [r14 + 224], xmm0
	mov r13d, dword ptr [rbx + 56]
	call read_game_global_pointer
	test rax, rax
	je .L14bf78
	movzx ecx, word ptr [GAME_DA5C530]
	xor edx, edx
	shl ecx, 4
	add rcx, 16
.L14bf54:
	lea rsi, [rdx + 16]
	cmp rcx, rsi
	je .L14bf78
	cmp dword ptr [rax + rdx], r13d
	mov rdx, rsi
	jne .L14bf54
	cmp qword ptr [rax + rsi - 8], 0
	je .L14bf78
	mov eax, dword ptr [rbx + 56]
	mov dword ptr [r14 + 264], eax
.L14bf78:
	test r12, r12
	je .L14bf96
	mov rax, qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 24]
	and rax, r15
	cmp rax, rcx
	jae .L14bf96
	mov qword ptr [r14 + 168], r15
.L14bf96:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_spawned_projectile_data, . - apply_spawned_projectile_data
.endif

// Calls the game native that fires a bullet from one point to another.
.ifndef FROM_C_shoot_bullet_between_points
	.section .text.shoot_bullet_between_points,"ax",@progbits
	.globl shoot_bullet_between_points
	.type shoot_bullet_between_points,@function
shoot_bullet_between_points:
	push rbp
	mov rbp, rsp
	sub rsp, 96
	mov r8d, r8d
	lea rax, [rbp - 96]
	mov qword ptr [rax + 32], r8
	push 1
	pop r8
	mov ecx, ecx
	mov qword ptr [rax + 40], r8
	mov qword ptr [rax + 48], rcx
	mov ecx, 3212836864
	vmovups xmm0, xmmword ptr [rdi]
	vmovups xmmword ptr [rax + 56], xmm0
	mov qword ptr [rax + 72], r8
	mov qword ptr [rax + 80], rcx
	mov qword ptr [rax + 88], r8
	vmovss xmm0, dword ptr [rsi + 8]
	vmovsd xmm1, qword ptr [rsi]
	vmovsd qword ptr [rax], xmm1
	vmovss dword ptr [rax + 8], xmm0
	and dword ptr [rax + 12], 0
	vmovss xmm0, dword ptr [rdx + 8]
	vmovsd xmm1, qword ptr [rdx]
	vmovsd qword ptr [rax + 16], xmm1
	vmovss dword ptr [rax + 24], xmm0
	and dword ptr [rax + 28], 0
	push 12
	pop rdx
	mov edi, NATIVE_SHOOT_SINGLE_BULLET_BETWEEN_COORDS
	mov rsi, rax
	call call_native_no_result_buffer
	add rsp, 96
	pop rbp
	ret
	.size shoot_bullet_between_points, . - shoot_bullet_between_points
.endif

// Limits events per player with a 32-slot allowance table.
.ifndef FROM_C_spend_player_event_budget
	.section .text.spend_player_event_budget,"ax",@progbits
	.globl spend_player_event_budget
	.type spend_player_event_budget,@function
spend_player_event_budget:
	push -1
	pop rdx
	mov rcx, qword ptr [rip + online_hit_table]
	xor eax, eax
.L14c02f:
	cmp rax, 32
	je .L14c05c
	mov r8b, byte ptr [rcx + 8*rax + 7200]
	mov r9d, edx
	test r8b, r8b
	cmove r9d, eax
	test edx, edx
	cmovns r9d, edx
	cmp r8b, dil
	cmove r9d, eax
	inc rax
	mov edx, r9d
	jmp .L14c02f
.L14c05c:
	xor eax, eax
	test edx, edx
	js .L14c085
	mov edx, edx
	cmp byte ptr [rcx + 8*rdx + 7200], dil
	jne .L14c086
	vmovss xmm0, dword ptr [rcx + 8*rdx + 7204]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm1, xmm0
	jbe .L14c096
.L14c085:
	ret
.L14c086:
	vmovss xmm0, dword ptr [rip + int_2409f8]
	mov byte ptr [rcx + 8*rdx + 7200], dil
.L14c096:
	vcvtsi2ss xmm1, xmm15, esi
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rcx + 8*rdx + 7204], xmm0
	push 1
	pop rax
	ret
	.size spend_player_event_budget, . - spend_player_event_budget
.endif
