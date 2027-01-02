// The exact code of menu/input.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Tells whether a button was pressed and marks it as used.
.ifndef FROM_C_take_button_press
	.section .text.take_button_press,"ax",@progbits
	.globl take_button_press
	.type take_button_press,@function
take_button_press:
	test dword ptr [rip + player_state_flags], edi
	je .Le0c45
	or dword ptr [rip + taken_button_mask], edi
	push 1
	pop rax
	ret
.Le0c45:
	xor eax, eax
	ret
	.size take_button_press, . - take_button_press
.endif

// Unsure: records a new device in a slot table and forwards the call.
.ifndef FROM_C_hook_device_open_call
	.section .text.hook_device_open_call,"ax",@progbits
	.globl hook_device_open_call
	.type hook_device_open_call,@function
hook_device_open_call:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r10d, dword ptr [rbp + 16]
	mov r15, qword ptr [rip + motion_device_state]
	mov r12, r8
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 72], rdx
	mov ebx, r9d
	mov r13, rsi
	mov r8, rdi
	mov eax, 13472
	xor ecx, ecx
	xor edx, edx
	xor r14d, r14d
.L13251a:
	test r15, r15
	je .L13254b
	cmp rdx, 31
	ja .L13254b
	test r14, r14
	jne .L13254b
	mov rsi, qword ptr [r15 + rax]
	mov r15, qword ptr [rip + motion_device_state]
	lea r14, [r15 + rax]
	cmp rsi, r13
	cmovne r14, rcx
	inc rdx
	add rax, 37248
	jmp .L13251a
.L13254b:
	test r15, r15
	je .L1326d6
	cmp qword ptr [r15 + 11440], r13
	jne .L1326d6
	cmp r10d, 1
	mov qword ptr [rbp - 48], r8
	setne al
	test r8, r8
	sete cl
	or cl, al
	jne .L1325c6
	mov rdi, r8
	call get_skeleton_bone_data
	lea rsi, [rbp - 136]
	mov rdi, rax
	mov qword ptr [r15 + 11456], rax
	call find_face_pose_buffer
	mov ecx, dword ptr [GAME_EB99614]
	mov dword ptr [r15 + 11464], ecx
	test rax, rax
	je .L1325b9
	add r15, 10392
	mov rsi, rax
	mov rdi, r15
	call build_face_control_map
.L1325b9:
	mov r10d, dword ptr [rbp + 16]
	mov r8, qword ptr [rbp - 48]
	jmp .L1326d6
.L1325c6:
	cmp r10d, 2
	jne .L1326d6
	mov rdx, qword ptr [rbp - 64]
	lea rdi, [r15 + 10392]
	mov rsi, r13
	call does_face_map_match
	mov r8, qword ptr [rbp - 48]
	mov r10d, dword ptr [rbp + 16]
	test eax, eax
	je .L1326d6
	mov eax, dword ptr [r15 + 10792]
	mov qword ptr [rbp - 80], r12
	mov qword ptr [rbp - 88], rbx
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	xor r12d, r12d
	or eax, 1
	mov dword ptr [rbp - 52], eax
	mov dword ptr [r15 + 10792], eax
	mov ecx, dword ptr [GAME_EB99614]
	vmovaps xmmword ptr [rbp - 128], xmm0
	mov dword ptr [r15 + 10796], ecx
	movzx ebx, word ptr [r15 + 10400]
.L132636:
	cmp rbx, r12
	je .L1326c2
	movzx eax, word ptr [r15 + 2*r12 + 10404]
	mov rcx, qword ptr [rbp - 72]
	vmovss xmm0, dword ptr [rcx + 4*rax]
	vmovaps xmmword ptr [rbp - 112], xmm0
	call is_finite_float
	xor ecx, ecx
	vxorps xmm0, xmm0, xmm0
	test eax, eax
	je .L13266a
	vmovaps xmm0, xmmword ptr [rbp - 112]
.L13266a:
	mov r10d, dword ptr [rbp + 16]
	mov r8, qword ptr [rbp - 48]
	vmovss dword ptr [r15 + 4*r12 + 10800], xmm0
	je .L1326b2
	cmp byte ptr [r15 + r12 + 10660], 0
	je .L1326ac
	test dword ptr [rip + remote_pose_part_mask], 6
	je .L1326b0
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vandps xmm0, xmm0, xmmword ptr [rbp - 128]
	vucomiss xmm0, dword ptr [rip + int_240af4]
	seta cl
	jmp .L1326b2
.L1326ac:
	mov cl, 1
	jmp .L1326b2
.L1326b0:
	xor ecx, ecx
.L1326b2:
	mov byte ptr [r15 + r12 + 11312], cl
	inc r12
	jmp .L132636
.L1326c2:
	mov eax, dword ptr [rbp - 52]
	inc eax
	mov dword ptr [r15 + 10792], eax
	mov rbx, qword ptr [rbp - 88]
	mov r12, qword ptr [rbp - 80]
.L1326d6:
	test r14, r14
	je .L1326fb
	mov rsi, r8
	mov rcx, qword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 64]
	mov rdi, r14
	mov rdx, r13
	mov r9, r12
	push r10
	push rbx
	call apply_remote_pose_to_ped
	pop rcx
	pop rdx
	jmp .L1326fd
.L1326fb:
	xor eax, eax
.L1326fd:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size hook_device_open_call, . - hook_device_open_call
.endif

// Unsure: per-frame processing of connected input device slots and their timers.
.ifndef FROM_C_poll_usb_input_devices
	.section .text.poll_usb_input_devices,"ax",@progbits
	.globl poll_usb_input_devices
	.type poll_usb_input_devices,@function
poll_usb_input_devices:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, qword ptr [rip + motion_device_state]
	test rbx, rbx
	je .L13274b
	cmp dword ptr [rip + is_online_look_sync_enabled], 0
	je .L13274b
	mov rax, qword ptr [rip + game_world_state]
	cmp byte ptr [rax + 10402], 0
	je .L13274b
	cmp dword ptr [rip + is_menu_shutting_down], 0
	je .L132786
.L13274b:
	mov rax, qword ptr [rip + online_hit_table]
	test rax, rax
	je .L132777
	mov ecx, dword ptr [GAME_EB99614]
	mov dword ptr [rax + 7184], ecx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp collect_world_events
.L132777:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L132786:
	cmp qword ptr [rbx + 11472], 0
	je .L13274b
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov r12, rax
	test rax, rax
	je .L1327af
	mov rdi, r12
	call get_ped_skeleton
	mov r15, rax
	jmp .L1327b2
.L1327af:
	xor r15d, r15d
.L1327b2:
	call get_time_microseconds
	mov r13, rax
	add r13, qword ptr [rbx + 11472]
	vmovss xmm0, dword ptr [GAME_EB9961C]
	mov esi, dword ptr [GAME_EB99614]
	mov rcx, qword ptr [rbx + 11480]
	push 1
	pop rax
	cmp dword ptr [rbx + 11496], esi
	jne .L1327f4
	test rcx, rcx
	je .L13283b
	mov r14, qword ptr [rbx + 11488]
	jmp .L132897
.L1327f4:
	test rcx, rcx
	je .L13283b
	vmovss xmm1, dword ptr [rip + int_2402c0]
	vxorps xmm2, xmm2, xmm2
	vminss xmm1, xmm1, xmm0
	vmulss xmm1, xmm1, dword ptr [rip + int_2404f4]
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
	vcvttss2si rdx, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + int_240254]
	mov rdi, rdx
	sar rdi, 63
	vcvttss2si rax, xmm0
	and rax, rdi
	or rax, rdx
	jmp .L13283d
.L13283b:
	xor ecx, ecx
.L13283d:
	add rcx, rax
	mov r14, r13
	mov qword ptr [rbx + 11480], rcx
	mov rdi, qword ptr [rbx + 11488]
	sub r14, rcx
	sub r14, rdi
	lea rax, [r14 - 250001]
	cmp rax, -500001
	jb .L132887
	lea rax, [r14 - 45001]
	cmp rax, -90002
	ja .L132879
	push 2
	jmp .L13287b
.L132879:
	push 16
.L13287b:
	pop r8
	mov eax, r14d
	cdq
	idiv r8d
	movsxd r14, eax
.L132887:
	add r14, rdi
	mov qword ptr [rbx + 11488], r14
	mov dword ptr [rbx + 11496], esi
.L132897:
	mov rdi, r15
	add r14, rcx
	call is_valid_pointer
	test eax, eax
	je .L13299b
	mov qword ptr [rbp - 56], r12
	mov r12d, dword ptr [rbx + 10384]
	mov rdx, r15
	lea r15, [rbx + 3600]
	mov rsi, rbx
	mov rdi, r15
	or r12d, 1
	mov dword ptr [rbx + 10384], r12d
	mov qword ptr [rbp - 48], rdx
	call capture_ped_bone_pose
	test eax, eax
	je .L132906
	cmp dword ptr [rip + input_int_2ca8cc], 0
	cmovne r13, r14
	mov qword ptr [r15], r13
	test r13, r13
	je .L132980
	mov rdi, qword ptr [rbp - 56]
	call get_ped_network_object
	test rax, rax
	je .L13290c
	push 1
	jmp .L132920
.L132906:
	and qword ptr [r15], 0
	jmp .L132980
.L13290c:
	cmp qword ptr [r15], 0
	je .L132980
	mov rax, qword ptr [rip + long_2e6398]
	test rax, rax
	je .L132980
	push 32
.L132920:
	pop r13
	mov rcx, qword ptr [rbp - 48]
	lea rdi, [rax + 64]
	lea rdx, [rbx + 3680]
	mov r15, rax
	mov rsi, qword ptr [rcx + 8]
	lea rcx, [rbx + 3664]
	call compute_motion_rotation_delta
	mov dword ptr [rbx + 3608], r13d
	mov qword ptr [rbx + 11448], r15
	cmp qword ptr [rip + motion_capture_callback], 0
	je .L132979
	mov rsi, r15
	lea rdi, [rbx + 3696]
	call capture_ped_motion_state
	mov r13d, eax
	shl r13d, 4
	or r13d, dword ptr [rbx + 3608]
.L132979:
	mov dword ptr [rbx + 3608], r13d
.L132980:
	inc r12d
	mov dword ptr [rbx + 10384], r12d
	inc dword ptr [rip + input_event_counters]
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbx + 11440], rax
.L13299b:
	mov eax, dword ptr [GAME_EB99614]
	add r14, -100000
	mov dword ptr [rbx + 11504], eax
	add rbx, 13472
	push 32
	pop r13
	mov r15d, 131071
.L1329c0:
	sub r13, 1
	jb .L132a6a
	cmp qword ptr [rbx], 0
	je .L132a5e
	mov eax, dword ptr [GAME_EB99614]
	sub eax, dword ptr [rbx + 12]
	cmp eax, 2
	ja .L132a5e
	mov edi, dword ptr [rbx + 16]
	and edi, r15d
	call get_ped_by_pool_index
	test rax, rax
	je .L132a5e
	mov r12, rax
	mov eax, dword ptr [rax + 156]
	cmp eax, dword ptr [rbx + 16]
	jne .L132a5e
	mov rdi, r12
	call get_ped_skeleton
	cmp qword ptr [rbx], rax
	jne .L132a5e
	lea rdi, [rbx + 8]
	call try_lock_spinlock
	test eax, eax
	je .L132a5e
	cmp dword ptr [rip + input_int_2ca8d0], 0
	je .L132a3e
	vmovss xmm0, dword ptr [rbx + 24]
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jb .L132a3e
	mov rsi, qword ptr [rbx]
	mov rdi, rbx
	call fit_pose_to_skeleton
.L132a3e:
	mov rdi, rbx
	push 2
	pop rsi
	call blend_face_pose_values
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r14
	call process_motion_input_reports
	mov dword ptr [rbx + 8], 0
.L132a5e:
	add rbx, 37248
	jmp .L1329c0
.L132a6a:
	cmp qword ptr [rip + remote_move_callback], 0
	je .L13274b
	call apply_remote_move_parameters
	jmp .L13274b
	.size poll_usb_input_devices, . - poll_usb_input_devices
.endif

// Unsure: returns one of two constants by a device flag bit.
.ifndef FROM_C_get_axis_dead_zone
	.section .text.get_axis_dead_zone,"ax",@progbits
	.globl get_axis_dead_zone
	.type get_axis_dead_zone,@function
get_axis_dead_zone:
	xor eax, eax
	test byte ptr [rdi + 8], 1
	lea rcx, [rip + input_data_242cd0]
	sete al
	vmovss xmm0, dword ptr [rcx + 4*rax]
	ret
	.size get_axis_dead_zone, . - get_axis_dead_zone
.endif

// Records the longest interval between reports in milliseconds.
.ifndef FROM_C_measure_report_interval
	.section .text.measure_report_interval,"ax",@progbits
	.globl measure_report_interval
	.type measure_report_interval,@function
measure_report_interval:
	mov rax, qword ptr [rdx]
	mov rcx, rdx
	mov rdx, rsi
	test rax, rax
	sete r8b
	sub rdx, rax
	setbe r9b
	xor eax, eax
	or r9b, r8b
	jne .L132ac4
	mov rax, rdx
	mov r8d, 1000
	xor edx, edx
	div r8
.L132ac4:
	mov edx, edi
	lea rdi, [rip + input_event_counters]
	mov r8d, dword ptr [rdi + 4*rdx]
	cmp eax, 59999
	ja .L132ae0
	cmp eax, r8d
	jbe .L132ae0
	mov dword ptr [rdi + 4*rdx], eax
.L132ae0:
	mov qword ptr [rcx], rsi
	ret
	.size measure_report_interval, . - measure_report_interval
.endif

// Unsure: derives rotation and movement differences from two motion samples.
.ifndef FROM_C_compute_motion_rotation_delta
	.section .text.compute_motion_rotation_delta,"ax",@progbits
	.globl compute_motion_rotation_delta
	.type compute_motion_rotation_delta,@function
compute_motion_rotation_delta:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov rbx, rcx
	mov r15, rdx
	mov r12, rsi
	mov r14, rdi
	call get_entity_rotation_quaternion
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	mov rdi, r12
	vmovaps xmmword ptr [rbp - 48], xmm0
	call get_entity_rotation_quaternion
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 48]
	call multiply_quaternions
	call normalize_vector4
	mov rdi, r12
	vmovaps xmmword ptr [r15], xmm0
	call get_entity_position
	mov rdi, r14
	vmovaps xmmword ptr [rbp - 64], xmm0
	call get_entity_position
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vsubps xmm1, xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 48]
	call rotate_vector_by_quaternion
	vmovaps xmmword ptr [rbx], xmm0
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size compute_motion_rotation_delta, . - compute_motion_rotation_delta
.endif

// Unsure: reads queued device reports and turns motion into aim or steering.
.ifndef FROM_C_process_motion_input_reports
	.section .text.process_motion_input_reports,"ax",@progbits
	.globl process_motion_input_reports
	.type process_motion_input_reports,@function
process_motion_input_reports:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	mov rax, qword ptr [rip + motion_device_state]
	mov rbx, rdi
	mov r15, rdx
	mov r14, rsi
	lea r12, [rax + 11508]
	mov qword ptr [rbp - 64], rax
	mov rdi, r12
	call try_lock_spinlock
	test eax, eax
	je .L1334be
	mov qword ptr [rbp - 136], r14
	lea r9, [rbx + 7632]
	xor r14d, r14d
	xor eax, eax
.L132bbc:
	cmp rax, 27136
	je .L132bd7
	mov rcx, qword ptr [r9 + rax]
	cmp rcx, r14
	cmova r14, rcx
	add rax, 3392
	jmp .L132bbc
.L132bd7:
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbp - 144], r12
	mov qword ptr [rbp - 120], r15
	add rax, 12500
	mov qword ptr [rbp - 88], rax
	xor eax, eax
	push -1
	pop r12
.L132bf6:
	mov qword ptr [rbp - 112], rax
	cmp eax, 8
	je .L132ec7
	mov al, byte ptr [rbx + 20]
	test al, al
	je .L132ec7
	mov rcx, qword ptr [rip + online_shared_props]
	test rcx, rcx
	je .L132ec7
	mov rdx, qword ptr [rip + remote_interpolation_data]
	test rdx, rdx
	je .L132ec7
	mov sil, byte ptr [rdx + 16920]
	cmp al, sil
	je .L132c52
	mov edi, dword ptr [rip + remote_input_mode]
	test sil, sil
	je .L132d3f
	cmp edi, 2
	jne .L132d3f
.L132c52:
	mov rax, qword ptr [rbp - 112]
	sub eax, dword ptr [rdx + 10768]
	jae .L132ec7
	not eax
	mov rdi, qword ptr [rbp - 88]
	and eax, 7
	imul rax, rax, 976
	lea rsi, [rdx + rax + 2972]
	mov rax, qword ptr [rbp - 64]
	mov r15, qword ptr [rsi - 12]
	mov qword ptr [rax + 12488], r15
	mov edx, dword ptr [rsi - 4]
	mov dword ptr [rax + 12496], edx
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x9f,0xd3,0xec,0xff
.else
	.byte 0x67,0xe8,0x76,0xd1,0xec,0xff
.endif
	lea r9, [rbx + 7632]
.L132c9f:
	cmp r15, r14
	jbe .L132ec7
	call get_time_microseconds
	mov rcx, qword ptr [rbp - 64]
	lea r9, [rbx + 7632]
	add rax, qword ptr [rcx + 11472]
	sub r15, rax
	cmp r15, 1000000
	jg .L132e3f
	xor edx, edx
	push 1
	pop rax
	xor ecx, ecx
.L132cd6:
	mov esi, edx
	cmp rcx, 23744
	je .L132d07
	imul rdi, rsi, 3392
	mov esi, eax
	mov r8, qword ptr [rbx + rcx + 11024]
	cmp r8, qword ptr [r9 + rdi]
	jb .L132cfa
	mov esi, edx
.L132cfa:
	add rcx, 3392
	inc eax
	mov edx, esi
	jmp .L132cd6
.L132d07:
	mov r13, qword ptr [rbp - 64]
	imul r15, rsi, 3392
	mov rsi, qword ptr [rbp - 88]
	mov edx, dword ptr [r13 + 12496]
	add r15, r9
	mov rdi, r15
	call decode_input_hid_report
	test eax, eax
	je .L132e26
	mov rcx, qword ptr [r13 + 12488]
	push 3
	pop rax
	jmp .L132e2b
.L132d3f:
	mov r8, qword ptr [rbp - 112]
	lea rdx, [rcx + 166864]
	add rcx, 166868
	xor edi, edi
	mov qword ptr [rbp - 80], rdx
	lea esi, [r8 + 1]
.L132d5b:
	cmp rdi, 32
	je .L132ec7
	imul r15, rdi, 7808
	add r15, qword ptr [rbp - 80]
	mov r8, rcx
	xor r9d, r9d
.L132d76:
	cmp r9, 8
	je .L132db2
	mov dl, byte ptr [r8 + 2]
	cmp dl, al
	jne .L132d9c
	cmp word ptr [r8], 0
	je .L132d9c
	movzx edx, word ptr [r8]
	cmp dx, 960
	ja .L132d9c
	mov rdx, qword ptr [r8 + 4]
	jmp .L132d9e
.L132d9c:
	xor edx, edx
.L132d9e:
	mov qword ptr [rbp + 8*r9 - 224], rdx
	inc r9
	add r8, 976
	jmp .L132d76
.L132db2:
	xor r8d, r8d
	mov r9d, r12d
	push -1
	pop r10
.L132dbc:
	cmp r8d, esi
	je .L132e0b
	xor r11d, r11d
	mov r9d, r12d
.L132dc7:
	mov r13d, r9d
	cmp r11, 8
	je .L132df9
	mov rdx, qword ptr [rbp + 8*r11 - 224]
	test rdx, rdx
	je .L132df4
	cmp rdx, r10
	jae .L132df4
	test r9d, r9d
	js .L132df1
	cmp rdx, qword ptr [rbp + 8*r13 - 224]
	jbe .L132df4
.L132df1:
	mov r9d, r11d
.L132df4:
	inc r11
	jmp .L132dc7
.L132df9:
	test r9d, r9d
	js .L132e10
	mov r10, qword ptr [rbp + 8*r13 - 224]
	inc r8d
	jmp .L132dbc
.L132e0b:
	test r9d, r9d
	jns .L132e4a
.L132e10:
	inc rdi
	add rcx, 7808
	lea r9, [rbx + 7632]
	jmp .L132d5b
.L132e26:
	push 4
	pop rax
	xor ecx, ecx
.L132e2b:
	mov qword ptr [r15], rcx
	lea rdx, [rip + input_event_counters]
	lea r9, [rbx + 7632]
	inc dword ptr [rdx + 4*rax]
.L132e3f:
	mov rax, qword ptr [rbp - 112]
	inc eax
	jmp .L132bf6
.L132e4a:
	mov ecx, r9d
	imul rdx, rcx, 976
	mov r13d, dword ptr [r15 + rdx]
	movzx ecx, word ptr [r15 + rdx + 4]
	test r13b, 1
	jne .L132ec0
	lea esi, [rcx - 961]
	cmp si, 64576
	jb .L132ec0
	add r15, rdx
	mov dl, byte ptr [r15 + 6]
	cmp dl, al
	jne .L132ec0
	mov rax, qword ptr [r15 + 8]
	mov rdx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 88]
	lea rsi, [r15 + 16]
	mov qword ptr [rdx + 12488], rax
	mov dword ptr [rdx + 12496], ecx
	mov edx, ecx
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x96,0xd1,0xec,0xff
.else
	.byte 0x67,0xe8,0x6d,0xcf,0xec,0xff
.endif
	mov eax, dword ptr [r15]
	lea r9, [rbx + 7632]
	cmp eax, r13d
	jne .L132ec7
	mov rax, qword ptr [rbp - 64]
	mov r15, qword ptr [rax + 12488]
	jmp .L132c9f
.L132ec0:
	lea r9, [rbx + 7632]
.L132ec7:
	xor r12d, r12d
	mov r13, r14
.L132ecd:
	cmp r12, 8
	je .L132f41
	imul rax, r12, 3392
	mov rcx, r9
	xor edx, edx
	mov r15, qword ptr [r9 + rax]
	xor eax, eax
.L132ee5:
	cmp r15, r14
	jbe .L132f10
	cmp rdx, 8
	jae .L132f10
	mov rsi, qword ptr [rcx]
	mov rdi, rax
	cmp rsi, rax
	cmova rdi, rsi
	cmp rsi, r15
	cmovb rax, rdi
	inc rdx
	add rcx, 3392
	jmp .L132ee5
.L132f10:
	mov qword ptr [rbp - 224], rax
	test rax, rax
	je .L132f35
	push 14
	pop rdi
	mov rsi, r15
	lea rdx, [rbp - 224]
	call measure_report_interval
	lea r9, [rbx + 7632]
.L132f35:
	cmp r15, r13
	cmova r13, r15
	inc r12
	jmp .L132ecd
.L132f41:
	cmp r13, r14
	jbe .L132f64
	call get_time_microseconds
	lea rdx, [rbx + 34768]
	push 15
	pop rdi
	mov rsi, rax
	call measure_report_interval
	lea r9, [rbx + 7632]
.L132f64:
	vmovaps xmm0, xmmword ptr [rbx + 4256]
	vmovss xmm1, dword ptr [rbx + 24]
	mov r12, qword ptr [rbp - 120]
	xor eax, eax
	xor r14d, r14d
	vmovaps xmmword ptr [rbp - 160], xmm0
	vmovss dword ptr [rbp - 128], xmm1
.L132f87:
	cmp rax, 27136
	je .L132fa2
	mov rcx, qword ptr [r9 + rax]
	cmp rcx, r14
	cmova r14, rcx
	add rax, 3392
	jmp .L132f87
.L132fa2:
	mov rax, r12
	sub rax, qword ptr [rbx + 34784]
	cmp dword ptr [rbx + 34804], 0
	vxorps xmm2, xmm2, xmm2
	lea r13, [rbx + 4240]
	vcvtsi2ss xmm0, xmm15, rax
	vmulss xmm1, xmm0, dword ptr [rip + int_2408b8]
	vcmpltss xmm0, xmm1, dword ptr [rip + int_2402c0]
	vmovss dword ptr [rbp - 88], xmm1
	vcmpltss xmm1, xmm2, xmm1
	vandps xmm0, xmm1, xmm0
	vmovd eax, xmm0
	je .L13315d
	test al, 1
	je .L13315d
	cmp r14, qword ptr [rbx + 34792]
	jbe .L13315d
	mov rcx, qword ptr [rbp - 64]
	mov dword ptr [rbp - 80], eax
	mov rsi, r13
	lea rdi, [rcx + 208]
	mov ecx, 3392
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov rdx, qword ptr [rbx + 34784]
	push 8
	pop rsi
	mov rdi, r9
	mov rcx, r13
	call interpolate_pose_snapshots
	vxorps xmm1, xmm1, xmm1
	mov eax, dword ptr [rbp - 80]
	lea r9, [rbx + 7632]
	vucomiss xmm0, xmm1
	jbe .L13315d
	mov rax, qword ptr [rbp - 64]
	vmovaps xmm0, xmmword ptr [rax + 224]
	vsubps xmm0, xmm0, xmmword ptr [rbx + 4256]
	vmovaps xmmword ptr [rbx + 34816], xmm0
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovaps xmm1, xmmword ptr [rbx + 4272]
	vmovaps xmm0, xmmword ptr [rax + 240]
	vmulps xmm1, xmm1, xmmword ptr [rip + block_240d20]
	call multiply_quaternions
	vmovaps xmmword ptr [rbx + 34832], xmm0
	push -75
	pop r12
	mov r15, qword ptr [rbp - 64]
	mov r13d, 36048
.L13309a:
	test r12, r12
	je .L13311e
	cmp byte ptr [r15 + r12 + 539], 0
	je .L1330f6
	cmp byte ptr [rbx + r12 + 4571], 0
	je .L1330f6
	vmovaps xmm1, xmmword ptr [rip + block_240d20]
	vmovaps xmm0, xmmword ptr [r15 + r13 - 35504]
	vmulps xmm1, xmm1, xmmword ptr [rbx + r13 - 31472]
	call multiply_quaternions
	vmovaps xmmword ptr [rbx + r13 - 1200], xmm0
	vmovaps xmm0, xmmword ptr [r15 + r13 - 34304]
	vsubps xmm0, xmm0, xmmword ptr [rbx + r13 - 30272]
	jmp .L13310c
.L1330f6:
	vmovaps xmm0, xmmword ptr [rip + block_2414b0]
	vmovaps xmmword ptr [rbx + r13 - 1200], xmm0
	vxorps xmm0, xmm0, xmm0
.L13310c:
	vmovaps xmmword ptr [rbx + r13], xmm0
	inc r12
	add r13, 16
	jmp .L13309a
.L13311e:
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_23ff6c]
	xor eax, eax
	mov ecx, 350000
	mov r12, qword ptr [rbp - 120]
	lea r9, [rbx + 7632]
	lea r13, [rbx + 4240]
	vucomiss xmm1, xmm0
	cmovbe ecx, eax
	mov eax, dword ptr [rbp - 80]
	mov dword ptr [rbx + 34800], ecx
.L13315d:
	push 8
	pop rsi
	mov rdi, r9
	mov rdx, r12
	mov rcx, r13
	mov r15d, eax
	call interpolate_pose_snapshots
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	seta cl
	xor eax, eax
	and cl, r15b
	cmp cl, 1
	jne .L1332db
	cmp dword ptr [rbx + 34800], 0
	je .L1332e1
	vmovss dword ptr [rbp - 124], xmm0
	vmovss xmm0, dword ptr [rip + int_240a70]
	vaddss xmm1, xmm0, dword ptr [rbp - 88]
	vdivss xmm2, xmm0, xmm1
	vbroadcastss xmm0, xmm2
	vmovaps xmmword ptr [rbp - 64], xmm2
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmulps xmm0, xmm0, xmmword ptr [rbx + 34816]
	vmovaps xmmword ptr [rbx + 34816], xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovaps xmm0, xmmword ptr [rip + block_2414b0]
	vmovaps xmm1, xmmword ptr [rbx + 34832]
	call slerp_quaternions
	vmovaps xmmword ptr [rbx + 34832], xmm0
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vaddps xmm1, xmm1, xmmword ptr [rbx + 4256]
	vmovaps xmmword ptr [rbx + 4256], xmm1
	vmovaps xmm1, xmmword ptr [rbx + 4272]
	call multiply_quaternions
	call normalize_vector4
	lea r15, [rbx + 4576]
	xor r12d, r12d
	vmovaps xmmword ptr [rbx + 4272], xmm0
.L133227:
	cmp r12, 75
	je .L1332b3
	vmovaps xmm1, xmmword ptr [r15 + 30272]
	vmovaps xmm0, xmmword ptr [rip + block_2414b0]
	vmovaps xmm2, xmmword ptr [rbp - 64]
	call slerp_quaternions
	vmovaps xmmword ptr [r15 + 30272], xmm0
	vmovaps xmm1, xmmword ptr [rbp - 112]
	vmulps xmm1, xmm1, xmmword ptr [r15 + 31472]
	vmovaps xmmword ptr [r15 + 31472], xmm1
	cmp byte ptr [rbx + r12 + 4496], 0
	je .L133295
	vmovaps xmmword ptr [rbp - 80], xmm1
	vmovaps xmm1, xmmword ptr [r15]
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vmovaps xmmword ptr [r15], xmm0
.L133295:
	vaddps xmm0, xmm1, xmmword ptr [r15 + 1200]
	inc r12
	vmovaps xmmword ptr [r15 + 1200], xmm0
	add r15, 16
	jmp .L133227
.L1332b3:
	vmovss xmm0, dword ptr [rbp - 88]
	mov eax, dword ptr [rbx + 34800]
	mov r12, qword ptr [rbp - 120]
	xor edx, edx
	vmulss xmm0, xmm0, dword ptr [rip + int_2404f4]
	vcvttss2si rcx, xmm0
	vmovss xmm0, dword ptr [rbp - 124]
	sub eax, ecx
	cmovb eax, edx
.L1332db:
	mov dword ptr [rbx + 34800], eax
.L1332e1:
	vbroadcastss xmm3, dword ptr [rip + int_23fc0c]
	vbroadcastss xmm1, dword ptr [rip + int_24033c]
	xor eax, eax
.L1332f5:
	cmp rax, 1200
	je .L13331d
	vmovaps xmm2, xmmword ptr [rbx + rax + 5776]
	vmaxps xmm2, xmm2, xmm3
	vminps xmm2, xmm2, xmm1
	vmovaps xmmword ptr [rbx + rax + 5776], xmm2
	add rax, 16
	jmp .L1332f5
.L13331d:
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	seta al
	cmp r12, r14
	seta cl
	and cl, al
	movzx eax, cl
	mov rcx, qword ptr [rbp - 144]
	mov dword ptr [rbx + 34804], eax
	mov qword ptr [rbx + 34784], r12
	mov qword ptr [rbx + 34792], r14
	vmovss dword ptr [rbx + 28], xmm0
	mov dword ptr [rcx], 0
	test byte ptr [rbx + 4248], 1
	je .L133432
	mov r14, qword ptr [rbp - 136]
	mov rdi, r14
	call get_ped_network_object
	test rax, rax
	je .L133432
	add r14, 64
	add rax, 64
	lea r15, [rbp - 240]
	mov rsi, r14
	lea r14, [rbp - 224]
	mov rdi, rax
	mov rcx, r15
	mov rdx, r14
	call compute_motion_rotation_delta
	vmovaps xmm0, xmmword ptr [r14]
	vmovaps xmm1, xmmword ptr [rbx + 4304]
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	vsubps xmm1, xmm1, xmmword ptr [r15]
	vmovaps xmmword ptr [rbp - 64], xmm0
	call rotate_vector_by_quaternion
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovaps xmm1, xmmword ptr [rbx + 4320]
	vmovaps xmm0, xmmword ptr [rbp - 64]
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	ja .L13340f
	vxorps xmm0, xmm0, xmm0
.L13340f:
	vmovaps xmmword ptr [rbx + 4304], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	ja .L133426
	vmovaps xmm0, xmmword ptr [rip + block_2414b0]
.L133426:
	mov al, 1
	vmovaps xmmword ptr [rbx + 4320], xmm0
	jmp .L133434
.L133432:
	xor eax, eax
.L133434:
	test byte ptr [rbx + 4248], 1
	je .L133451
	cmp dword ptr [rip + input_int_2ca8d4], 0
	vxorps xmm0, xmm0, xmm0
	sete cl
	xor al, 1
	or al, cl
	jne .L133463
.L133451:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vsubss xmm0, xmm0, dword ptr [rbx + 32]
	vmulss xmm0, xmm0, dword ptr [rbx + 28]
.L133463:
	vxorps xmm1, xmm1, xmm1
	vmovss dword ptr [rbx + 24], xmm0
	vucomiss xmm0, xmm1
	jbe .L1334ba
	vmovss xmm0, dword ptr [rbp - 128]
	vucomiss xmm0, xmm1
	jbe .L1334b4
	cmp byte ptr [rbx + 21], 0
	jne .L1334b4
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vsubps xmm0, xmm0, xmmword ptr [rbx + 4256]
	vmovaps xmm1, xmm0
	call dot_product_4d
	mov rdi, r13
	vmovss dword ptr [rbp - 80], xmm0
	call get_axis_dead_zone
	vmovss xmm1, dword ptr [rbp - 80]
	vucomiss xmm1, xmm0
	jbe .L1334ba
.L1334b4:
	inc dword ptr [rbx + 4160]
.L1334ba:
	mov byte ptr [rbx + 21], 0
.L1334be:
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size process_motion_input_reports, . - process_motion_input_reports
.endif

// Parses a report's button bits and analog values into input state.
.ifndef FROM_C_decode_input_hid_report
	.section .text.decode_input_hid_report,"ax",@progbits
	.globl decode_input_hid_report
	.type decode_input_hid_report,@function
decode_input_hid_report:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	xor r12d, r12d
	cmp edx, 2
	jb .L13351d
	mov r8b, byte ptr [rsi + 1]
	mov r15, rsi
	mov eax, r8d
	and al, 33
	push 83
	pop rsi
	mov ecx, 190
	cmove ecx, esi
	cmp edx, 35
	jb .L13351d
	cmp byte ptr [r15], 6
	mov r14, rdi
	setne sil
	cmp r8b, 64
	setae dil
	or dil, sil
	je .L13352f
.L13351d:
	mov eax, r12d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L13352f:
	and r8b, 49
	cmp r8b, 16
	je .L13351d
	cmp al, 33
	je .L13351d
	xor r10d, r10d
	lea r9, [rip + data_265c90]
	xor eax, eax
.L133549:
	cmp r10, 80
	je .L1335b1
	mov esi, r10d
	mov edi, r10d
	shr esi, 3
	and dil, 7
	movzx esi, byte ptr [r15 + rsi + 2]
	shrx esi, esi, edi
	and esi, 1
	sete dil
	cmp r10, 75
	setb r8b
	or r8b, dil
	cmp r8b, 1
	jne .L1336e2
	cmp r10, 74
	ja .L133591
	mov byte ptr [r14 + r10 + 256], sil
.L133591:
	test esi, esi
	je .L1335ac
	movzx esi, byte ptr [r9 + 8*r10 + 4]
	movzx edi, byte ptr [r9 + 8*r10 + 5]
	inc eax
	add edi, esi
	lea esi, [rdi + 2*rdi]
	lea ecx, [rcx + rsi + 2]
.L1335ac:
	inc r10
	jmp .L133549
.L1335b1:
	xor r12d, r12d
	test eax, eax
	je .L13351d
	movzx r8d, byte ptr [r15 + 1]
	mov esi, r8d
	mov edi, r8d
	shl esi, 27
	shl edi, 28
	sar esi, 31
	sar edi, 31
	and esi, 42
	and edi, 24
	add ecx, esi
	lea ecx, [rdi + rcx + 7]
	shr ecx, 3
	add ecx, 24
	cmp edx, ecx
	jb .L13351d
	vmovsd xmm0, qword ptr [r15 + 12]
	vbroadcastss xmm2, dword ptr [rip + input_int_240384]
	vmulps xmm1, xmm0, xmm0
	vcmpltps xmm1, xmm1, xmm2
	vshufps xmm1, xmm1, xmm1, 80
	vmovmskpd ecx, xmm1
	test cl, 1
	je .L13351d
	shr cl
	je .L13351d
	vmovss xmm1, dword ptr [r15 + 20]
	vmovss xmm3, dword ptr [rip + input_int_240384]
	vmulss xmm2, xmm1, xmm1
	vucomiss xmm3, xmm2
	jbe .L13351d
	lea rbx, [rbp - 56]
	vinsertps xmm0, xmm0, xmm1, 40
	lea ecx, [8*rdx]
	mov qword ptr [rbp - 88], rdx
	mov qword ptr [rbx], r15
	mov dword ptr [rbx + 8], 192
	mov dword ptr [rbx + 12], ecx
	mov dword ptr [r14 + 8], r8d
	mov dword ptr [r14 + 12], eax
	vmovaps xmmword ptr [r14 + 16], xmm0
	push 15
	pop rsi
	mov rdi, rbx
	call read_packed_quaternion
	vmovaps xmmword ptr [r14 + 32], xmm0
	vxorps xmm0, xmm0, xmm0
	xor r12d, r12d
	vmovaps xmmword ptr [r14 + 48], xmm0
	push 12
	pop r13
.L13368d:
	cmp r12d, 3
	je .L1336ea
	mov rdi, rbx
	mov esi, r13d
	vmovaps xmmword ptr [rbp - 80], xmm0
	call read_signed_unit_float
	vmovd xmm1, r12d
	vmulss xmm0, xmm0, dword ptr [rip + int_23fc24]
	vmovaps xmm2, xmmword ptr [rbp - 80]
	inc r12d
	vpbroadcastd xmm1, xmm1
	vpcmpeqd xmm1, xmm1, xmmword ptr [rip + block_2412c0]
	vbroadcastss xmm0, xmm0
	vblendvps xmm2, xmm2, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 80], xmm2
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovaps xmmword ptr [r14 + 48], xmm0
	jmp .L13368d
.L1336e2:
	xor r12d, r12d
	jmp .L13351d
.L1336ea:
	test byte ptr [r15 + 1], 33
	je .L1336ff
	lea rdi, [rbp - 56]
	push 15
	pop rsi
	call read_packed_quaternion
	jmp .L133707
.L1336ff:
	vmovaps xmm0, xmmword ptr [rip + block_2414b0]
.L133707:
	vmovaps xmmword ptr [r14 + 80], xmm0
	vxorps xmm0, xmm0, xmm0
	test byte ptr [r15 + 1], 33
	je .L133724
	lea rdi, [rbp - 56]
	push 20
	pop rsi
	call read_packed_vector3
.L133724:
	lea r13, [r14 + 336]
	xor r12d, r12d
	vmovaps xmmword ptr [r14 + 64], xmm0
.L133734:
	cmp r12, 75
	je .L1337a1
	vmovaps xmm0, xmmword ptr [rip + block_2414b0]
	vmovaps xmmword ptr [r13], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [r13 + 1200], xmm0
	cmp byte ptr [r14 + r12 + 256], 0
	je .L133798
	lea rbx, [rip + data_265c90]
	lea rdi, [rbp - 56]
	movzx esi, byte ptr [rbx + 8*r12 + 4]
	call read_packed_quaternion
	vmovaps xmmword ptr [r13], xmm0
	movzx esi, byte ptr [rbx + 8*r12 + 5]
	test esi, esi
	je .L133798
	lea rdi, [rbp - 56]
	call read_packed_vector3
	vmovaps xmmword ptr [r13 + 1200], xmm0
.L133798:
	inc r12
	add r13, 16
	jmp .L133734
.L1337a1:
	and word ptr [r14 + 96], 0
	and dword ptr [r14 + 2736], 0
	test byte ptr [r15 + 1], 16
	je .L133943
	lea r12, [rbp - 56]
	push 4
	pop rbx
	mov rdi, r12
	mov esi, ebx
	call read_stream_bits
	mov rdi, r12
	mov esi, ebx
	mov dword ptr [rbp - 80], eax
	mov byte ptr [r14 + 96], al
	call read_stream_bits
	mov r13d, eax
	mov byte ptr [r14 + 97], r13b
	push 10
	pop rsi
	mov rdi, r12
	mov rbx, rsi
	call read_signed_unit_float
	vmovss dword ptr [r14 + 100], xmm0
	push 8
	pop r12
	lea rdi, [rbp - 56]
	mov esi, r12d
	call read_signed_unit_float
	lea rdi, [rbp - 56]
	mov esi, r12d
	vmovss dword ptr [r14 + 104], xmm0
	call read_signed_unit_float
	lea rdi, [rbp - 56]
	mov esi, r12d
	vmovss dword ptr [r14 + 108], xmm0
	call read_stream_bits
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_240880]
	xor r12d, r12d
	vmovss dword ptr [r14 + 112], xmm0
.L133840:
	cmp r12, 3
	je .L133868
	vxorps xmm0, xmm0, xmm0
	test r13b, 4
	je .L13385c
	lea rdi, [rbp - 56]
	push 8
	pop rsi
	call read_signed_unit_float
.L13385c:
	vmovss dword ptr [r14 + 4*r12 + 116], xmm0
	inc r12
	jmp .L133840
.L133868:
	movzx eax, byte ptr [rbp - 80]
	mov dword ptr [rbp - 60], r13d
	lea r12, [rbp - 56]
	cmp eax, 10
	cmovb ebx, eax
	xor r13d, r13d
.L13387d:
	cmp rbx, r13
	je .L1338f1
	mov rdi, r12
	push 16
	pop rsi
	call read_stream_bits
	cwde
	vmovss xmm1, dword ptr [rip + int_23fc90]
	vbroadcastss xmm2, dword ptr [rip + int_23fe88]
	mov rdi, r12
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_240340]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23fe88]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss dword ptr [r14 + 4*r13 + 128], xmm0
	push 8
	pop rsi
	call read_stream_bits
	movsx eax, al
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + input_int_2406c0]
	vmovss dword ptr [r14 + 4*r13 + 168], xmm0
	inc r13
	jmp .L13387d
.L1338f1:
	test byte ptr [rbp - 60], 8
	je .L133936
	lea r12, [rbp - 56]
	push 16
	pop rsi
	mov rdi, r12
	call read_stream_bits
	mov word ptr [r14 + 208], ax
	push 15
	pop rsi
	mov rdi, r12
	call read_packed_quaternion
	vmovaps xmmword ptr [r14 + 240], xmm0
	push 20
	pop rsi
	mov rdi, r12
	call read_packed_vector3
	vmovaps xmmword ptr [r14 + 224], xmm0
.L133936:
	xor r12d, r12d
	cmp byte ptr [rbp - 80], 10
	ja .L13351d
.L133943:
	xor r12d, r12d
	test byte ptr [r15 + 1], 8
	mov r13d, 0
	je .L13399f
	lea rbx, [rbp - 56]
	push 8
	pop rsi
	mov rdi, rbx
	call read_stream_bits
	mov r13d, eax
	mov word ptr [r14 + 2736], r13w
	push 16
	pop rsi
	mov rdi, rbx
	call read_stream_bits
	mov word ptr [r14 + 2738], ax
	mov ecx, r13d
	mov al, byte ptr [r15 + 1]
	add ecx, 4294967167
	shr al, 3
	cmp cx, -128
	setb cl
	test al, cl
	jne .L13351d
.L13399f:
	movzx r13d, r13w
	xor r15d, r15d
	lea rbx, [rbp - 56]
	push 1
	pop r12
.L1339ae:
	cmp r13, r15
	je .L1339cb
	mov rdi, rbx
	mov esi, r12d
	call read_stream_bits
	mov byte ptr [r14 + r15 + 2740], al
	inc r15
	jmp .L1339ae
.L1339cb:
	xor r15d, r15d
	lea rbx, [rbp - 56]
	push 8
	pop r12
.L1339d6:
	cmp r13, r15
	je .L133a39
	cmp byte ptr [r14 + r15 + 2740], 0
	je .L133a26
	mov rdi, rbx
	mov esi, r12d
	call read_stream_bits
	add eax, -127
	vmovss xmm1, dword ptr [rip + int_240814]
	vbroadcastss xmm2, dword ptr [rip + int_23fec8]
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_2403c8]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23fec8]
	vblendvps xmm0, xmm1, xmm2, xmm0
	jmp .L133a2a
.L133a26:
	vxorps xmm0, xmm0, xmm0
.L133a2a:
	vmovss dword ptr [r14 + 4*r15 + 2868], xmm0
	inc r15
	jmp .L1339d6
.L133a39:
	mov eax, 4294967111
	add eax, dword ptr [rbp - 48]
	xor r12d, r12d
	shr eax, 3
	add eax, 24
	cmp eax, dword ptr [rbp - 88]
	sete r12b
	jmp .L13351d
	.size decode_input_hid_report, . - decode_input_hid_report
.endif

// Converts a stick byte to -1..1 and zeroes values inside the deadzone.
.ifndef FROM_C_read_stick_axis_deadzoned
	.section .text.read_stick_axis_deadzoned,"ax",@progbits
	.globl read_stick_axis_deadzoned
	.type read_stick_axis_deadzoned,@function
read_stick_axis_deadzoned:
	vcvtsi2ss xmm0, xmm15, edi
	vaddss xmm0, xmm0, dword ptr [rip + int_2402f0]
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vdivss xmm0, xmm0, dword ptr [rip + int_2403d8]
	vandps xmm1, xmm0, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_240234]
	vandnps xmm0, xmm1, xmm0
	ret
	.size read_stick_axis_deadzoned, . - read_stick_axis_deadzoned
.endif

// Tracks a button and reports a tap or a hold.
.ifndef FROM_C_detect_tap_or_hold
	.section .text.detect_tap_or_hold,"ax",@progbits
	.globl detect_tap_or_hold
	.type detect_tap_or_hold,@function
detect_tap_or_hold:
	test esi, esi
	je .L16249c
	and dword ptr [rdi + 4], 0
	cmp byte ptr [rdi + 8], 0
	je .L1624b7
	xor eax, eax
	cmp byte ptr [rdi + 9], 0
	je .L1624c2
.L16249b:
	ret
.L16249c:
	xor eax, eax
	cmp byte ptr [rdi + 8], 0
	je .L16249b
	mov ecx, dword ptr [rdi + 4]
	inc ecx
	mov dword ptr [rdi + 4], ecx
	cmp ecx, 4
	jb .L16249b
	and word ptr [rdi + 8], 0
	ret
.L1624b7:
	xor eax, eax
	mov word ptr [rdi + 8], 1
	mov dword ptr [rdi], edx
	ret
.L1624c2:
	sub edx, dword ptr [rdi]
	cmp edx, 15
	jb .L16249b
	mov byte ptr [rdi + 9], 1
	push 1
	pop rax
	ret
	.size detect_tap_or_hold, . - detect_tap_or_hold
.endif

// Reads a game control value and zeroes it inside the deadzone.
.ifndef FROM_C_read_control_axis_deadzoned
	.section .text.read_control_axis_deadzoned,"ax",@progbits
	.globl read_control_axis_deadzoned
	.type read_control_axis_deadzoned,@function
read_control_axis_deadzoned:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	and qword ptr [rsp], 0
	mov ecx, edi
	push 2
	pop rsi
	mov edi, NATIVE_GET_CONTROL_NORMAL
	xor edx, edx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	vpbroadcastd xmm1, dword ptr [rip + int_240984]
	vmovd xmm0, eax
	vpand xmm1, xmm0, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_240234]
	vandnps xmm0, xmm1, xmm0
	add rsp, 16
	pop rbp
	ret
	.size read_control_axis_deadzoned, . - read_control_axis_deadzoned
.endif

// Returns which of three particular keys is down.
.ifndef FROM_C_get_special_key_pressed
	.section .text.get_special_key_pressed,"ax",@progbits
	.globl get_special_key_pressed
	.type get_special_key_pressed,@function
get_special_key_pressed:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + int_2cb3b8]
	or eax, dword ptr [rip + int_2f3834]
	je .L173527
	mov edi, 230
	call is_key_down
	test eax, eax
	je .L17352b
	push 2
	jmp .L17353b
.L173527:
	xor eax, eax
	jmp .L17353c
.L17352b:
	mov edi, 233
	call is_key_down
	test eax, eax
	je .L17353e
	push 4
.L17353b:
	pop rax
.L17353c:
	pop rbp
	ret
.L17353e:
	mov edi, 244
	pop rbp
	.byte 0xe9,0x0c,0x00,0x00,0x00
	.size get_special_key_pressed, . - get_special_key_pressed
.endif

// Checks a key code against the currently pressed keys.
.ifndef FROM_C_is_key_down
	.section .text.is_key_down,"ax",@progbits
	.globl is_key_down
	.type is_key_down,@function
is_key_down:
	cmp dword ptr [rip + is_menu_open], 0
	je .L17359f
	mov ecx, dword ptr [rip + menu_page_number]
	push 1
	pop rax
	cmp ecx, edi
	je .L17359e
	mov ecx, dword ptr [rip + menu_tab_depth]
	mov edx, ecx
	sar edx, 31
	andn edx, edx, ecx
	cmp edx, 8
	push 8
	pop rcx
	cmovl ecx, edx
	xor edx, edx
	lea rsi, [rip + held_key_codes]
	shl ecx, 2
.L173590:
	cmp rcx, rdx
	je .L17359f
	cmp dword ptr [rdx + rsi], edi
	lea rdx, [rdx + 4]
	jne .L173590
.L17359e:
	ret
.L17359f:
	xor eax, eax
	ret
	.size is_key_down, . - is_key_down
.endif

// Unsure: chooses a state code from four flags.
.ifndef FROM_C_get_key_state_code
	.section .text.get_key_state_code,"ax",@progbits
	.globl get_key_state_code
	.type get_key_state_code,@function
get_key_state_code:
	xor eax, eax
	test ecx, ecx
	je .L174144
	ret
.L174144:
	test esi, esi
	je .L17414c
	push 3
	pop rax
	ret
.L17414c:
	xor eax, eax
	cmp edx, 1
	sete al
	inc eax
	test edi, edi
	cmove eax, edi
	ret
	.size get_key_state_code, . - get_key_state_code
.endif

// Returns the button bits of the current step of a sequence.
.ifndef FROM_C_get_scripted_button_mask
	.section .text.get_scripted_button_mask,"ax",@progbits
	.globl get_scripted_button_mask
	.type get_scripted_button_mask,@function
get_scripted_button_mask:
	xor eax, eax
	cmp dword ptr [rip + int_2f46ec], 0
	je .L185b0b
.L185b0a:
	ret
.L185b0b:
	mov ecx, dword ptr [rip + scripted_camera_step]
	cmp ecx, 7
	ja .L185b0a
	movsxd rax, dword ptr [rip + scripted_camera_step]
	lea rcx, [rip + data_243e98]
	mov dl, byte ptr [rip + byte_2f46e0]
	or dl, byte ptr [rax + rcx]
	movzx eax, dl
	ret
	.size get_scripted_button_mask, . - get_scripted_button_mask
.endif

// Returns the button mask for the configured key combination.
.ifndef FROM_C_get_bound_button_mask
	.section .text.get_bound_button_mask,"ax",@progbits
	.globl get_bound_button_mask
	.type get_bound_button_mask,@function
get_bound_button_mask:
	push rbp
	mov rbp, rsp
	push 1
	pop rdi
	call get_configured_button_code
	mov ecx, eax
	xor eax, eax
	cmp ecx, 4
	jne .L1909d5
	xor edi, edi
	call get_configured_button_code
.L1909d5:
	cmp dword ptr [rip + bound_button_choice_two], 0
	jne .L1909f2
	movsxd rcx, dword ptr [rip + bound_button_choice_one]
	lea rdx, [rip + data_27d726]
	movzx ecx, word ptr [rdx + 2*rcx]
	or eax, ecx
.L1909f2:
	pop rbp
	ret
	.size get_bound_button_mask, . - get_bound_button_mask
.endif

// Returns the button code for one of the two configurable bindings.
.ifndef FROM_C_get_configured_button_code
	.section .text.get_configured_button_code,"ax",@progbits
	.globl get_configured_button_code
	.type get_configured_button_code,@function
get_configured_button_code:
	mov eax, dword ptr [rip + menu_open_first_button]
	mov edx, dword ptr [rip + menu_open_second_button]
	cmp rax, 7
	setae cl
	cmp rdx, 5
	setae sil
	xor r8d, r8d
	or sil, cl
	lea rcx, [rip + data_27d71c]
	lea rsi, [rip + data_27d726]
	cmovne rax, r8
	cmovne rdx, r8
	test edi, edi
	lea rcx, [rcx + 2*rdx]
	lea rax, [rsi + 2*rax]
	cmovne rax, rcx
	movzx eax, word ptr [rax]
	ret
	.size get_configured_button_code, . - get_configured_button_code
.endif

// Turns a raw stick value into -1..1 with a 0.15 dead zone.
.ifndef FROM_C_apply_stick_deadzone
	.section .text.apply_stick_deadzone,"ax",@progbits
	.globl apply_stick_deadzone
	.type apply_stick_deadzone,@function
apply_stick_deadzone:
	vcvtsi2ss xmm0, xmm15, edi
	vdivss xmm0, xmm0, dword ptr [rip + int_2403d8]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vbroadcastss xmm2, dword ptr [rip + int_23ffc8]
	vbroadcastss xmm3, dword ptr [rip + int_24071c]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss xmm1, dword ptr [rip + int_240234]
	vcmpltss xmm2, xmm0, dword ptr [rip + int_24071c]
	vminss xmm1, xmm1, xmm0
	vblendvps xmm1, xmm1, xmm3, xmm2
	vsubss xmm0, xmm0, xmm1
	vdivss xmm0, xmm0, dword ptr [rip + int_24006c]
	ret
	.size apply_stick_deadzone, . - apply_stick_deadzone
.endif

// Converts a stick byte to -1..1 with a dead zone.
.ifndef FROM_C_read_stick_axis
	.section .text.read_stick_axis,"ax",@progbits
	.globl read_stick_axis
	.type read_stick_axis,@function
read_stick_axis:
	lea eax, [rdi - 113]
	cmp al, 31
	jae .L1be74f
	vxorps xmm0, xmm0, xmm0
	ret
.L1be74f:
	movzx eax, dil
	vmovss xmm1, dword ptr [rip + int_23fd10]
	add eax, -128
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_2403d8]
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size read_stick_axis, . - read_stick_axis
.endif

// Packs buttons and stick values into one 64 bit state.
.ifndef FROM_C_pack_pad_state
	.section .text.pack_pad_state,"ax",@progbits
	.globl pack_pad_state
	.type pack_pad_state,@function
pack_pad_state:
	mov eax, 32768
	test rsi, rsi
	je .L1c1480
	mov ecx, 513
	mov edx, 3076
	bextr ecx, edi, ecx
	bextr edx, edi, edx
	shr edi, 6
	lea ecx, [rcx + 4*rdx]
	and edi, 16384
	or edi, ecx
	test rdi, rdi
	je .L1c146c
	mov rcx, qword ptr [rip + packed_pad_state]
	cmp rcx, 32768
	je .L1c1480
.L1c146c:
	movzx eax, word ptr [rsi + 4]
	mov ecx, dword ptr [rsi]
	shl rcx, 16
	shl rax, 48
	or rax, rcx
	or rax, rdi
.L1c1480:
	mov qword ptr [rip + packed_pad_state], rax
	ret
	.size pack_pad_state, . - pack_pad_state
.endif

// Removes buttons from the game's pad state while the menu uses them.
.ifndef FROM_C_block_game_input_for_menu
	.section .text.block_game_input_for_menu,"ax",@progbits
	.globl block_game_input_for_menu
	.type block_game_input_for_menu,@function
block_game_input_for_menu:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp dword ptr [rip + is_menu_open], 0
	mov r15d, edx
	mov r14d, esi
	mov rbx, rdi
	je .L1c4cd2
	cmp dword ptr [rip + is_game_input_blocked], 0
	sete r13b
	jmp .L1c4cd5
.L1c4cd2:
	xor r13d, r13d
.L1c4cd5:
	cmp dword ptr [rip + is_portal_view_blocking], 0
	je .L1c4d68
	call is_tab_bar_page
	mov ecx, 4294966527
	test eax, eax
	jne .L1c4d60
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 77
	je .L1c4d60
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 95
	je .L1c4d60
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 98
	je .L1c4d60
	mov eax, dword ptr [rip + menu_page_number]
	mov ecx, 4294963455
	cmp eax, 77
	je .L1c4d60
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 95
	je .L1c4d60
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 98
	je .L1c4d60
	mov edi, dword ptr [rip + menu_page_number]
	call get_page_row_count
	mov edi, dword ptr [rip + menu_page_number]
	mov r12d, eax
	call get_visible_row_count
	cmp r12d, eax
	mov eax, 4294966527
	mov ecx, 4294963455
	cmovg ecx, eax
.L1c4d60:
	mov eax, dword ptr [rip + menu_page_number]
	jmp .L1c4d6b
.L1c4d68:
	push -1
	pop rcx
.L1c4d6b:
	movzx eax, r13b
	test r15d, r15d
	je .L1c4da7
	mov edx, dword ptr [rip + blocked_input_text]
	and edx, r14d
	and r14d, ecx
	and r14d, 1110005
	test al, 1
	cmovne r14d, edx
	cmp dword ptr [rip + input_int_3038d4], 0
	mov dword ptr [rip + input_int_3038d4], eax
	cmove r14d, edx
	mov dword ptr [rip + blocked_input_text], r14d
	jmp .L1c4dae
.L1c4da7:
	mov r14d, dword ptr [rip + blocked_input_text]
.L1c4dae:
	test eax, eax
	je .L1c4dcc
	and ecx, 1110005
	cmp dword ptr [rip + is_menu_input_captured], 0
	lea r14d, [rcx + 4096]
	cmove r14d, ecx
	jmp .L1c4dd1
.L1c4dcc:
	test r14d, r14d
	je .L1c4df6
.L1c4dd1:
	mov ecx, r14d
	not ecx
	and dword ptr [rbx], ecx
	bt r14d, 8
	jae .L1c4de3
	mov byte ptr [rbx + 8], 0
.L1c4de3:
	bt r14d, 9
	jae .L1c4dee
	mov byte ptr [rbx + 9], 0
.L1c4dee:
	test eax, eax
	je .L1c4df6
	mov byte ptr [rbx + 52], 0
.L1c4df6:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size block_game_input_for_menu, . - block_game_input_for_menu
.endif

// Unsure: adjusts pad input for a mode that needs a vehicle.
.ifndef FROM_C_filter_input_in_vehicle
	.section .text.filter_input_in_vehicle,"ax",@progbits
	.globl filter_input_in_vehicle
	.type filter_input_in_vehicle,@function
filter_input_in_vehicle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	test esi, esi
	je .L1c4f1e
	cmp dword ptr [rip + int_2f34f0], 0
	je .L1c4eb4
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L1c4e70
	cmp dword ptr [rip + is_menu_shutting_down], 0
	jne .L1c4e70
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, dword ptr [rip + int_2f3504]
	jne .L1c4e70
	cmp dword ptr [rip + is_menu_input_captured], 0
	jne .L1c4e70
	cmp dword ptr [rip + colour_picker_owner], 0
	jne .L1c4e70
	mov eax, dword ptr [rip + int_2f3520]
	andn eax, eax, dword ptr [rip + game_blocking_state_flags]
	test eax, 4294967293
	je .L1c4f4b
.L1c4e70:
	xor eax, eax
.L1c4e72:
	cmp dword ptr [rip + int_2f350c], 0
	setne cl
	and cl, al
	movzx edi, cl
	vzeroupper
	call open_colour_picker
.L1c4e89:
	mov eax, dword ptr [rip + colour_picker_owner]
	cmp eax, 1
	jne .L1c4eb4
	cmp dword ptr [rip + is_menu_open], 0
	je .L1c4eb4
	lea rdi, [rip + aNotInAVehicle]
	vzeroupper
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L1c4eb4:
	cmp dword ptr [rip + int_2f34f0], 0
	mov r14d, dword ptr [rip + data_2f3538]
	sete al
	test r14d, r14d
	setne cl
	and cl, al
	cmp cl, 1
	jne .L1c4f1e
	movzx edi, byte ptr [rbx + 4]
	vzeroupper
	call apply_stick_deadzone_1cd31d
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L1c4eff
	jp .L1c4eff
	movzx edi, byte ptr [rbx + 5]
	call apply_stick_deadzone_1cd31d
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L1c4eff
	jnp .L1c4f16
.L1c4eff:
	push 45
	pop rdi
	call scale_by_frame_rate
	cmp r14d, eax
	jge .L1c4f16
	mov eax, dword ptr [rip + data_2f3538]
	inc eax
	jmp .L1c4f18
.L1c4f16:
	xor eax, eax
.L1c4f18:
	mov dword ptr [rip + data_2f3538], eax
.L1c4f1e:
	xor eax, eax
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .L1c4f43
	mov ecx, dword ptr [rip + data_2f3538]
	or ecx, dword ptr [rip + int_2f34f0]
	je .L1c4f43
	mov word ptr [rbx + 4], 32896
	and byte ptr [rbx], -3
	push 2
	pop rax
.L1c4f43:
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
.L1c4f4b:
	cmp dword ptr [rip + is_menu_open], 0
	jne .L1c4f94
	cmp dword ptr [rip + int_2f3544], 0
	je .L1c4f94
	mov r14d, dword ptr [rip + menu_frame_counter]
	sub r14d, dword ptr [rip + long_2f3534]
	push 3
	pop rdi
	call scale_by_frame_rate
	cmp r14d, eax
	ja .L1c4f94
	vmovups ymm0, ymmword ptr [rip + block_2f3570]
	vmovups ymmword ptr [rip + colour_picker_state], ymm0
	mov eax, dword ptr [rip + int_2f3590]
	mov dword ptr [rip + int_2f350c], eax
.L1c4f94:
	cmp dword ptr [rip + is_menu_open], 0
	jne .L1c4e89
	mov al, 1
	jmp .L1c4e72
	.size filter_input_in_vehicle, . - filter_input_in_vehicle
.endif

// Keeps swallowed buttons hidden until they are released.
.ifndef FROM_C_mask_consumed_buttons
	.section .text.mask_consumed_buttons,"ax",@progbits
	.globl mask_consumed_buttons
	.type mask_consumed_buttons,@function
mask_consumed_buttons:
	mov eax, dword ptr [rip + int_2ff728]
	test eax, eax
	setne r8b
	sub eax, ecx
	test eax, eax
	setg al
	xor ecx, ecx
	and al, r8b
	test al, 1
	mov eax, 24816
	cmove eax, ecx
	test edx, edx
	mov edx, dword ptr [rdi]
	cmovne eax, ecx
	mov ecx, dword ptr [rip + input_int_30ba50]
	test esi, esi
	je .L1c5b01
	or ecx, eax
	and ecx, edx
	mov dword ptr [rip + input_int_30ba50], ecx
.L1c5b01:
	or ecx, eax
	andn eax, ecx, edx
	mov dword ptr [rdi], eax
	ret
	.size mask_consumed_buttons, . - mask_consumed_buttons
.endif

// Removes given buttons from a pad state and centers a stick if asked.
.ifndef FROM_C_clear_pad_buttons
	.section .text.clear_pad_buttons,"ax",@progbits
	.globl clear_pad_buttons
	.type clear_pad_buttons,@function
clear_pad_buttons:
	test sil, 2
	je .L1c5b1c
	mov word ptr [rdi + 4], 32896
	and word ptr [rdi + 8], 0
.L1c5b1c:
	not esi
	and dword ptr [rdi], esi
	ret
	.size clear_pad_buttons, . - clear_pad_buttons
.endif

// Sets a pad state to no buttons and centered sticks.
.ifndef FROM_C_neutralize_pad_state
	.section .text.neutralize_pad_state,"ax",@progbits
	.globl neutralize_pad_state
	.type neutralize_pad_state,@function
neutralize_pad_state:
	movabs rax, -9187201952591642624
	mov qword ptr [rdi], rax
	and word ptr [rdi + 8], 0
	mov byte ptr [rdi + 52], 0
	ret
	.size neutralize_pad_state, . - neutralize_pad_state
.endif

// Clears most buttons and centers sticks.
.ifndef FROM_C_clear_pad_except_basics
	.section .text.clear_pad_except_basics,"ax",@progbits
	.globl clear_pad_except_basics
	.type clear_pad_except_basics,@function
clear_pad_except_basics:
	and dword ptr [rdi], 4294901769
	and word ptr [rdi + 8], 0
	mov word ptr [rdi + 4], 32896
	cmp dword ptr [rip + spooner_pad_button_bits], 0
	je .L1c5b63
	mov eax, dword ptr [rip + spooner_pad_button_bits]
	cmp eax, 4
	je .L1c5b63
	mov word ptr [rdi + 6], 32896
.L1c5b63:
	ret
	.size clear_pad_except_basics, . - clear_pad_except_basics
.endif

// Clears buttons except a few and centers both sticks.
.ifndef FROM_C_clear_pad_and_sticks
	.section .text.clear_pad_and_sticks,"ax",@progbits
	.globl clear_pad_and_sticks
	.type clear_pad_and_sticks,@function
clear_pad_and_sticks:
	and dword ptr [rdi], 4294901769
	and word ptr [rdi + 8], 0
	mov dword ptr [rdi + 4], 2155905152
	ret
	.size clear_pad_and_sticks, . - clear_pad_and_sticks
.endif

// Gathers newly pressed buttons from the pad history.
.ifndef FROM_C_collect_new_button_presses
	.section .text.collect_new_button_presses,"ax",@progbits
	.globl collect_new_button_presses
	.type collect_new_button_presses,@function
collect_new_button_presses:
	mov eax, esi
	mov r9, qword ptr [rip + input_long_301e50]
	mov r8d, dword ptr [rip + input_int_301e40]
	imul rcx, rax, 120
	xor eax, eax
	push -1
	pop rdx
	xor esi, esi
	xor r11d, r11d
.L1c5b95:
	cmp ecx, esi
	je .L1c5bda
	cmp byte ptr [rdi + rsi + 76], 1
	ja .L1c5bd8
	mov r10, qword ptr [rdi + rsi + 80]
	cmp r10, r11
	jb .L1c5bd8
	cmp r10, r9
	jbe .L1c5bcf
	mov r9d, dword ptr [rdi + rsi]
	mov qword ptr [rip + input_long_301e50], r10
	andn r8d, r8d, r9d
	mov dword ptr [rip + input_int_301e40], r9d
	or eax, r8d
	mov r8d, r9d
	mov r9, r10
.L1c5bcf:
	add rsi, 120
	mov r11, r10
	jmp .L1c5b95
.L1c5bd8:
	mov eax, edx
.L1c5bda:
	ret
	.size collect_new_button_presses, . - collect_new_button_presses
.endif

// Unsure: says whether an input flag is set while a game screen state does not forbid it.
.ifndef FROM_C_is_menu_input_blocked
	.section .text.is_menu_input_blocked,"ax",@progbits
	.globl is_menu_input_blocked
	.type is_menu_input_blocked,@function
is_menu_input_blocked:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor ebx, ebx
	test dword ptr [rip + game_blocking_state_flags], 64
	je .L1c8f63
	cmp dword ptr [rip + menu_input_block_value], 0
	je .L1c8f3b
	push 1
	pop rbx
	jmp .L1c8f63
.L1c8f3b:
	cmp dword ptr [rip + script_time_offset_level], 0
	jne .L1c8f4d
	cmp dword ptr [rip + int_2f4724], 0
	je .L1c8f63
.L1c8f4d:
	call is_game_flag_set
	test eax, eax
	jne .L1c8f63
	xor ebx, ebx
	cmp byte ptr [GAME_D05CEC0], 0
	sete bl
.L1c8f63:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_menu_input_blocked, . - is_menu_input_blocked
.endif

// Unsure: true when the same held item has lasted at least 199999 microseconds.
.ifndef FROM_C_is_hold_repeat_complete
	.section .text.is_hold_repeat_complete,"ax",@progbits
	.globl is_hold_repeat_complete
	.type is_hold_repeat_complete,@function
is_hold_repeat_complete:
	test edi, edi
	setne al
	cmp edi, esi
	sete cl
	and cl, al
	cmp edx, 199999
	setae al
	and al, cl
	movzx eax, al
	ret
	.size is_hold_repeat_complete, . - is_hold_repeat_complete
.endif

// Tracks how long an item is held and says when the next repeat step is due.
.ifndef FROM_C_should_fire_repeat_step
	.section .text.should_fire_repeat_step,"ax",@progbits
	.globl should_fire_repeat_step
	.type should_fire_repeat_step,@function
should_fire_repeat_step:
	test edi, edi
	je .L1cc46f
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	cmp edi, dword ptr [rsi]
	jne .L1cc444
	mov ebx, dword ptr [rdx]
.L1cc444:
	mov dword ptr [rsi], edi
	mov edi, dword ptr [rip + frame_time_microseconds]
	add edi, ebx
	mov dword ptr [rdx], edi
	test ebx, ebx
	je .L1cc478
	call get_repeat_step_number
	mov edi, ebx
	mov r14d, eax
	call get_repeat_step_number
	mov ecx, eax
	xor eax, eax
	cmp r14d, ecx
	seta al
	jmp .L1cc47b
.L1cc46f:
	and dword ptr [rsi], 0
	and dword ptr [rdx], 0
	xor eax, eax
	ret
.L1cc478:
	push 1
	pop rax
.L1cc47b:
	pop rbx
	pop r14
	pop rbp
	ret
	.size should_fire_repeat_step, . - should_fire_repeat_step
.endif

// Sets the repeat interval and time to the next step from how long a button is held.
.ifndef FROM_C_update_repeat_phase_timing
	.section .text.update_repeat_phase_timing,"ax",@progbits
	.globl update_repeat_phase_timing
	.type update_repeat_phase_timing,@function
update_repeat_phase_timing:
	xor ecx, ecx
	cmp edi, 199999
	jb .L1cc4bc
	lea edx, [rdi - 466662]
	lea eax, [rdi - 199998]
	cmp edi, 466663
	mov esi, 66666
	mov ecx, 33333
	cmovae eax, edx
	cmovb ecx, esi
	xor edx, edx
	dec eax
	div ecx
	not edx
	add edx, ecx
	mov dword ptr [rip + menu_repeat_phase_remaining], edx
.L1cc4bc:
	mov dword ptr [rip + menu_scroll_repeat_phase], ecx
	ret
	.size update_repeat_phase_timing, . - update_repeat_phase_timing
.endif

// Turns a stick byte into -1 to 1 with a 0.15 dead zone.
.ifndef FROM_C_apply_stick_deadzone_1cd31d
	.section .text.apply_stick_deadzone_1cd31d,"ax",@progbits
	.globl apply_stick_deadzone_1cd31d
	.type apply_stick_deadzone_1cd31d,@function
apply_stick_deadzone_1cd31d:
	add edi, -128
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	vcvtsi2ss xmm0, xmm15, edi
	vdivss xmm0, xmm0, dword ptr [rip + int_2403d8]
	vmaxss xmm0, xmm1, xmm0
	vucomiss xmm0, dword ptr [rip + int_240234]
	jbe .L1cd353
	vaddss xmm0, xmm0, dword ptr [rip + int_24071c]
	vdivss xmm0, xmm0, dword ptr [rip + int_24006c]
	ret
.L1cd353:
	vaddss xmm1, xmm0, dword ptr [rip + int_240234]
	vcmpltss xmm0, xmm0, dword ptr [rip + int_24071c]
	vdivss xmm1, xmm1, dword ptr [rip + int_24006c]
	vandps xmm0, xmm0, xmm1
	ret
	.size apply_stick_deadzone_1cd31d, . - apply_stick_deadzone_1cd31d
.endif

// Unsure: returns the first of ten button slots that no binding uses.
.ifndef FROM_C_find_free_shortcut_key
	.section .text.find_free_shortcut_key,"ax",@progbits
	.globl find_free_shortcut_key
	.type find_free_shortcut_key,@function
find_free_shortcut_key:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	xor r14d, r14d
	lea r15, [rip + hotkey_slot_values]
	lea rbx, [rip + favourite_slot_targets]
	lea r12, [rip + option_shortcut_keys]
.L1cd8f5:
	cmp r14, 10
	je .L1cd998
	lea rax, [rip + data_2c4030]
	movzx r13d, word ptr [rax + 2*r14]
	call get_bound_button_mask
	push 1
	pop rcx
	test eax, r13d
	jne .L1cd946
	call find_free_slot_of_six
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	xor ecx, ecx
	shl rax, 2
.L1cd92d:
	cmp rax, rcx
	je .L1cd944
	mov edx, dword ptr [rcx + r15]
	add rcx, 4
	cmp r14, rdx
	jne .L1cd92d
	push 1
	pop rcx
	jmp .L1cd946
.L1cd944:
	xor ecx, ecx
.L1cd946:
	xor eax, eax
	lea rdi, [rip + favourite_slot_values]
.L1cd94f:
	cmp rax, 16
	je .L1cd96a
	mov edx, dword ptr [rax + r12]
	xor esi, esi
	cmp r14, rdx
	sete sil
	add rax, 4
	or ecx, esi
	jmp .L1cd94f
.L1cd96a:
	xor eax, eax
.L1cd96c:
	cmp rax, 24
	je .L1cd98c
	cmp dword ptr [rax + rbx], 0
	je .L1cd98c
	mov edx, dword ptr [rax + rdi]
	xor esi, esi
	cmp r14, rdx
	sete sil
	add rax, 4
	or ecx, esi
	jmp .L1cd96c
.L1cd98c:
	test ecx, ecx
	je .L1cd99d
	inc r14
	jmp .L1cd8f5
.L1cd998:
	push 10
	pop rax
	jmp .L1cd9a0
.L1cd99d:
	mov eax, r14d
.L1cd9a0:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_free_shortcut_key, . - find_free_shortcut_key
.endif

// Unsure: removes one of six saved bindings, shifts the rest and saves.
.ifndef FROM_C_remove_hotkey_slot
	.section .text.remove_hotkey_slot,"ax",@progbits
	.globl remove_hotkey_slot
	.type remove_hotkey_slot,@function
remove_hotkey_slot:
	movsxd rcx, edi
	lea rdx, [rip + saved_place_slots]
	mov rax, rcx
	shl rax, 5
	lea rax, [rax + rdx + 32]
	lea rdx, [rip + hotkey_slot_values]
.L1cd9cc:
	cmp rcx, 4
	jg .L1cd9eb
	vmovups ymm0, ymmword ptr [rax]
	vmovups ymmword ptr [rax - 32], ymm0
	add rax, 32
	mov esi, dword ptr [rdx + 4*rcx + 4]
	mov dword ptr [rdx + 4*rcx], esi
	inc rcx
	jmp .L1cd9cc
.L1cd9eb:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + input_block_2e2f10], ymm0
	mov dword ptr [rip + input_int_2f68b4], 10
	inc dword ptr [rip + game_native_call_count]
	push 4
	pop rdi
	vzeroupper
	jmp play_ui_sound
	.size remove_hotkey_slot, . - remove_hotkey_slot
.endif

// Turns a hold time into the number of repeat steps passed.
.ifndef FROM_C_get_repeat_step_number
	.section .text.get_repeat_step_number,"ax",@progbits
	.globl get_repeat_step_number
	.type get_repeat_step_number,@function
get_repeat_step_number:
	cmp edi, 199999
	jae .L1cddb4
	push 1
	pop rax
	ret
.L1cddb4:
	cmp edi, 466662
	ja .L1cddd1
	add edi, 4294767297
	mov ecx, 66666
	xor edx, edx
	mov eax, edi
	div ecx
	add eax, 2
	ret
.L1cddd1:
	add edi, 4294500633
	mov ecx, 33333
	xor edx, edx
	mov eax, edi
	div ecx
	add eax, 6
	ret
	.size get_repeat_step_number, . - get_repeat_step_number
.endif

// Unsure: reads a shared 16 bit value from the loader block, default 432.
.ifndef FROM_C_get_pointer_x_from_loader
	.section .text.get_pointer_x_from_loader,"ax",@progbits
	.globl get_pointer_x_from_loader
	.type get_pointer_x_from_loader,@function
get_pointer_x_from_loader:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, qword ptr [rip + phone_browser_shared_data]
	mov bx, 432
	test r14, r14
	je .L1cdf16
	lea rdi, [r14 + 4096]
	mov esi, 1040384
	call is_valid_picture_header
	test eax, eax
	je .L1cdf16
	movzx ebx, word ptr [r14 + 4124]
.L1cdf16:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_pointer_x_from_loader, . - get_pointer_x_from_loader
.endif

// Unsure: reads a second shared 16 bit value from the loader block, default 600.
.ifndef FROM_C_get_pointer_y_from_loader
	.section .text.get_pointer_y_from_loader,"ax",@progbits
	.globl get_pointer_y_from_loader
	.type get_pointer_y_from_loader,@function
get_pointer_y_from_loader:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, qword ptr [rip + phone_browser_shared_data]
	mov bx, 600
	test r14, r14
	je .L1cdf51
	lea rdi, [r14 + 4096]
	mov esi, 1040384
	call is_valid_picture_header
	test eax, eax
	je .L1cdf51
	movzx ebx, word ptr [r14 + 4126]
.L1cdf51:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_pointer_y_from_loader, . - get_pointer_y_from_loader
.endif

// Applies a dead zone of 20 and a squared response curve to a signed input.
.ifndef FROM_C_curve_mouse_motion
	.section .text.curve_mouse_motion,"ax",@progbits
	.globl curve_mouse_motion
	.type curve_mouse_motion,@function
curve_mouse_motion:
	mov eax, edi
	neg eax
	cmovs eax, edi
	vcvtsi2ss xmm0, xmm15, eax
	vaddss xmm1, xmm0, dword ptr [rip + int_240500]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, xmm1
	jae .L1cdf98
	vmovss xmm2, dword ptr [rip + input_int_23fd54]
	vmulss xmm1, xmm1, xmm1
	sar edi, 31
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0xf3,0x29,0x07,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0xf4,0x29,0x07,0x00
.endif
	or edi, 1
	vcvtsi2ss xmm0, xmm15, edi
	vmulss xmm0, xmm2, xmm0
.L1cdf98:
	ret
	.size curve_mouse_motion, . - curve_mouse_motion
.endif

// Appends an event record to the shared ring buffer unless it is full.
.ifndef FROM_C_push_input_event_to_loader
	.section .text.push_input_event_to_loader,"ax",@progbits
	.globl push_input_event_to_loader
	.type push_input_event_to_loader,@function
push_input_event_to_loader:
	push rbx
	mov r9, qword ptr [rip + phone_browser_shared_data]
	mov ebx, 64
	mov r10d, dword ptr [r9 + 28]
	mov eax, dword ptr [r9 + 4116]
	mov r11d, r10d
	sub r11d, eax
	xor eax, eax
	cmp edi, 4
	setne al
	shl eax, 6
	add eax, 64
	cmp edi, 1
	cmovne ebx, eax
	xor eax, eax
	cmp r11d, ebx
	jae .L1ce02b
	vmovss xmm0, dword ptr [rip + browser_cursor_x]
	mov eax, r10d
	inc r10d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x79,0x21,0x05,0x9a,0x50,0x12,0x00,0x10
.else
	.byte 0xc4,0xe3,0x79,0x21,0x05,0x23,0x4c,0x12,0x00,0x10
.endif
	and eax, 127
	shl eax, 4
	mov byte ptr [r9 + rax + 64], dil
	mov byte ptr [r9 + rax + 65], 0
	mov word ptr [r9 + rax + 66], si
	vcvttps2dq xmm0, xmm0
	vpshuflw xmm0, xmm0, 232
	vmovd dword ptr [r9 + rax + 68], xmm0
	mov word ptr [r9 + rax + 72], dx
	mov word ptr [r9 + rax + 74], cx
	mov dword ptr [r9 + rax + 76], r8d
	mov eax, 1
	mov dword ptr [r9 + 28], r10d
.L1ce02b:
	pop rbx
	ret
	.size push_input_event_to_loader, . - push_input_event_to_loader
.endif

// Checks whether pressed buttons match a stored combination and key.
.ifndef FROM_C_is_hotkey_match
	.section .text.is_hotkey_match,"ax",@progbits
	.globl is_hotkey_match
	.type is_hotkey_match,@function
is_hotkey_match:
	movzx ecx, word ptr [rdi]
	mov r8d, esi
	xor eax, eax
	and r8d, ecx
	test r8b, 15
	je .L1cfb15
	andn ecx, esi, ecx
	cmp ecx, 15
	ja .L1cfb15
	movzx ecx, byte ptr [rdi + 2]
	xor eax, eax
	cmp edx, ecx
	sete al
.L1cfb15:
	ret
	.size is_hotkey_match, . - is_hotkey_match
.endif

// Turns a stick value into -1 to 1 with a 0.08 dead zone.
.ifndef FROM_C_normalize_trigger_axis
	.section .text.normalize_trigger_axis,"ax",@progbits
	.globl normalize_trigger_axis
	.type normalize_trigger_axis,@function
normalize_trigger_axis:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vcvtsi2ss xmm0, xmm15, edi
	vdivss xmm0, xmm0, dword ptr [rip + int_2403d8]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vbroadcastss xmm2, dword ptr [rip + int_23ffc8]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovaps xmmword ptr [rbp - 16], xmm0
	call absolute_value_drone
	vmovss xmm2, dword ptr [rip + int_2405e4]
	vmovaps xmm1, xmm0
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm2, xmm1
	ja .L1cfb9f
	vaddss xmm0, xmm1, dword ptr [rip + int_240400]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovaps xmm3, xmmword ptr [rbp - 16]
	vxorps xmm2, xmm2, xmm2
	vcmpltss xmm2, xmm3, xmm2
	vxorps xmm1, xmm0, xmm1
	vblendvps xmm0, xmm0, xmm1, xmm2
	vdivss xmm0, xmm0, dword ptr [rip + int_24086c]
.L1cfb9f:
	add rsp, 16
	pop rbp
	ret
	.size normalize_trigger_axis, . - normalize_trigger_axis
.endif

// Turns a trigger byte into 0 to 1 with a dead zone of 16.
.ifndef FROM_C_normalize_trigger_pressure
	.section .text.normalize_trigger_pressure,"ax",@progbits
	.globl normalize_trigger_pressure
	.type normalize_trigger_pressure,@function
normalize_trigger_pressure:
	add edi, -16
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vxorps xmm2, xmm2, xmm2
	vcvtsi2ss xmm0, xmm15, edi
	vdivss xmm0, xmm0, dword ptr [rip + input_int_24001c]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
	ret
	.size normalize_trigger_pressure, . - normalize_trigger_pressure
.endif

// Raises a stick value toward full according to a second input past a threshold.
.ifndef FROM_C_merge_analog_override
	.section .text.merge_analog_override,"ax",@progbits
	.globl merge_analog_override
	.type merge_analog_override,@function
merge_analog_override:
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
	xor eax, eax
	vxorps xmm3, xmm0, xmm3
	vmaxss xmm3, xmm3, xmm0
	vucomiss xmm3, xmm1
	jbe .L1cfc3d
	vsubss xmm1, xmm3, xmm1
	vmulss xmm1, xmm2, xmm1
	vucomiss xmm1, dword ptr [rip + int_23fd10]
	jae .L1cfc2b
	vcvtsi2ss xmm2, xmm15, edi
	push 127
	pop rcx
	mov eax, ecx
	sub eax, edi
	vcvtsi2ss xmm3, xmm15, eax
	vfmadd213ss xmm3, xmm1, xmm2
	vaddss xmm1, xmm3, dword ptr [rip + int_240138]
	vcvttss2si eax, xmm1
	mov edx, eax
	sar edx, 31
	andn eax, edx, eax
	cmp eax, 127
	cmovl ecx, eax
	jmp .L1cfc2e
.L1cfc2b:
	push 127
	pop rcx
.L1cfc2e:
	mov eax, ecx
	vxorps xmm1, xmm1, xmm1
	neg eax
	vucomiss xmm1, xmm0
	cmovbe eax, ecx
.L1cfc3d:
	ret
	.size merge_analog_override, . - merge_analog_override
.endif

// Returns the text name of a controller button.
.ifndef FROM_C_get_button_name_text
	.section .text.get_button_name_text,"ax",@progbits
	.globl get_button_name_text
	.type get_button_name_text,@function
get_button_name_text:
	lea rax, [rip + input_data_27b048]
	push 22
	pop rcx
.L1fd38d:
	dec rcx
	je .L1fd39f
	movzx edx, byte ptr [rax + 46]
	add rax, 24
	cmp edi, edx
	jne .L1fd38d
	ret
.L1fd39f:
	cmp edi, 17
	lea rcx, [rip + data_25da04]
	lea rax, [rip + input_data_25d8a2]
	cmove rax, rcx
	ret
	.size get_button_name_text, . - get_button_name_text
.endif

// Unsure: calls a release method on a held object and clears a shared flag.
.ifndef FROM_C_release_loader_pointer_state
	.section .text.release_loader_pointer_state,"ax",@progbits
	.globl release_loader_pointer_state
	.type release_loader_pointer_state,@function
release_loader_pointer_state:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rip + browser_cursor_picture]
	test rdi, rdi
	je .L220eca
	mov rax, qword ptr [rdi]
	call qword ptr [rax + 24]
	and qword ptr [rip + browser_cursor_picture], 0
.L220eca:
	mov rax, qword ptr [rip + phone_browser_shared_data]
	test rax, rax
	je .L220eda
	and dword ptr [rax + 24], 0
.L220eda:
	pop rbp
	ret
	.size release_loader_pointer_state, . - release_loader_pointer_state
.endif
