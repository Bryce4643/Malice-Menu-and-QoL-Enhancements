// The exact code of modhost/input.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Repeating task that reschedules itself each time.
.ifndef FROM_C_run_hotkey_tick
	.section .text.run_hotkey_tick,"ax",@progbits
	.globl run_hotkey_tick
	.type run_hotkey_tick,@function
run_hotkey_tick:
	push rbp
	mov rbp, rsp
	call update_phone_events
	call dispatch_queued_events
	lea rdi, [rip + run_hotkey_tick]
	xor esi, esi
	pop rbp
	jmp schedule_tick_callback
	nop dword ptr [rax]
	.size run_hotkey_tick, . - run_hotkey_tick
.endif

// Marks a virtual key as down, skipping controller and modifier ranges.
.ifndef FROM_C_mark_key_down_state
	.section .text.mark_key_down_state,"ax",@progbits
	.globl mark_key_down_state
	.type mark_key_down_state,@function
mark_key_down_state:
	push rbp
	mov rbp, rsp
	cmp edi, 255
	ja .L131a8
	lea eax, [rdi - 255]
	cmp eax, 4294967049
	jb .L131a8
	lea eax, [rdi - 195]
	cmp eax, 24
	jb .L131a8
	movzx eax, dil
	lea ecx, [rax - 16]
	cmp ecx, 3
	jb .L131a8
	add eax, -91
	cmp eax, 3
	jae .L131aa
.L131a8:
	pop rbp
	ret
.L131aa:
	lea eax, [rdi - 166]
	cmp eax, -7
	ja .L131a8
	mov eax, edi
	lea rcx, [rip + input_data_21aa00]
	mov byte ptr [rax + rcx], 1
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size mark_key_down_state, . - mark_key_down_state
.endif

// Records a key as used by mods when key tracking is on.
.ifndef FROM_C_mark_key_read_by_mods
	.section .text.mark_key_read_by_mods,"ax",@progbits
	.globl mark_key_read_by_mods
	.type mark_key_read_by_mods,@function
mark_key_read_by_mods:
	push rbp
	mov rbp, rsp
	cmp edi, 255
	ja .L13211
	cmp byte ptr [rip + input_byte_21ab00], 0
	je .L13211
	lea eax, [rdi - 255]
	cmp eax, 4294967049
	jb .L13211
	lea eax, [rdi - 195]
	cmp eax, 24
	jb .L13211
	movzx eax, dil
	lea ecx, [rax - 16]
	cmp ecx, 3
	jb .L13211
	add eax, -91
	cmp eax, 3
	jae .L13213
.L13211:
	pop rbp
	ret
.L13213:
	lea eax, [rdi - 166]
	cmp eax, -7
	ja .L13211
	mov eax, edi
	lea rcx, [rip + input_data_21aa00]
	mov byte ptr [rax + rcx], 1
	pop rbp
	ret
	nop dword ptr [rax]
	.size mark_key_read_by_mods, . - mark_key_read_by_mods
.endif

// Turns the recording of used keys on or off.
.ifndef FROM_C_set_key_tracking_enabled
	.section .text.set_key_tracking_enabled,"ax",@progbits
	.globl set_key_tracking_enabled
	.type set_key_tracking_enabled,@function
set_key_tracking_enabled:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + input_byte_21ab00], dil
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_key_tracking_enabled, . - set_key_tracking_enabled
.endif

// Marks a key as down and keeps it for 15 frames.
.ifndef FROM_C_latch_key_press
	.section .text.latch_key_press,"ax",@progbits
	.globl latch_key_press
	.type latch_key_press,@function
latch_key_press:
	push rbp
	mov rbp, rsp
	cmp edi, 255
	ja .L13278
	lea eax, [rdi - 255]
	cmp eax, 4294967049
	jb .L13278
	lea eax, [rdi - 195]
	cmp eax, 24
	jb .L13278
	movzx eax, dil
	lea ecx, [rax - 16]
	cmp ecx, 3
	jb .L13278
	add eax, -91
	cmp eax, 3
	jae .L1327a
.L13278:
	pop rbp
	ret
.L1327a:
	lea eax, [rdi - 166]
	cmp eax, -7
	ja .L13278
	mov eax, edi
	lea rcx, [rip + input_data_21aa00]
	mov byte ptr [rax + rcx], 1
	lea rcx, [rip + input_data_21ab10]
	mov byte ptr [rax + rcx], 15
	pop rbp
	ret
	nop
	.size latch_key_press, . - latch_key_press
.endif

// Counts the keys mods use and assigns them to 15 controller slots.
.ifndef FROM_C_assign_mod_keys_to_buttons
	.section .text.assign_mod_keys_to_buttons,"ax",@progbits
	.globl assign_mod_keys_to_buttons
	.type assign_mod_keys_to_buttons,@function
assign_mod_keys_to_buttons:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	pxor xmm0, xmm0
	xor eax, eax
	lea r12, [rip + input_data_21aa00]
	pxor xmm2, xmm2
	pxor xmm1, xmm1
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L132d0:
	movdqa xmm3, xmmword ptr [rax + r12]
	movd xmm4, dword ptr [rax + r12 + 4]
	punpcklbw xmm3, xmm0
	punpcklwd xmm3, xmm0
	paddd xmm3, xmm2
	punpcklbw xmm4, xmm0
	punpcklwd xmm4, xmm0
	paddd xmm4, xmm1
	movq xmm2, qword ptr [rax + r12 + 8]
	movd xmm1, dword ptr [rax + r12 + 12]
	punpcklbw xmm2, xmm0
	punpcklwd xmm2, xmm0
	paddd xmm2, xmm3
	punpcklbw xmm1, xmm0
	punpcklwd xmm1, xmm0
	paddd xmm1, xmm4
	add rax, 16
	cmp rax, 256
	jne .L132d0
	paddd xmm1, xmm2
	pshufd xmm0, xmm1, 238
	paddd xmm0, xmm1
	pshufd xmm1, xmm0, 85
	paddd xmm1, xmm0
	movd r13d, xmm1
	lea eax, [r13 - 1]
	cmp eax, 11
	ja .L13517
	xor eax, eax
	pxor xmm0, xmm0
	lea rcx, [rip + input_data_21ab10]
	movdqa xmm1, xmmword ptr [rip + input_block_16c410]
	jmp .L13380
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13370:
	add rax, 16
	cmp rax, 256
	je .L13517
.L13380:
	movdqa xmm3, xmmword ptr [rax + r12]
	pcmpeqb xmm3, xmm0
	movdqa xmm2, xmmword ptr [rax + rcx]
	movdqa xmm4, xmm2
	pminub xmm4, xmm1
	pcmpeqb xmm4, xmm2
	pandn xmm3, xmm4
	movdqa xmmword ptr [rbp - 80], xmm3
	test byte ptr [rbp - 80], 1
	je .L133b3
	movd edx, xmm2
	inc dl
	mov byte ptr [rax + rcx], dl
.L133b3:
	movd edx, xmm3
	mov esi, edx
	shr esi, 8
	test sil, 1
	je .L133d1
	movd esi, xmm2
	shr esi, 8
	inc sil
	mov byte ptr [rax + rcx + 1], sil
.L133d1:
	mov esi, edx
	shr esi, 16
	test sil, 1
	je .L133eb
	movd esi, xmm2
	shr esi, 16
	inc sil
	mov byte ptr [rax + rcx + 2], sil
.L133eb:
	shr edx, 24
	test dl, 1
	je .L13400
	movd edx, xmm2
	shr edx, 24
	inc dl
	mov byte ptr [rax + rcx + 3], dl
.L13400:
	pextrw edx, xmm3, 2
	test dl, 1
	je .L13417
	pextrw esi, xmm2, 2
	inc sil
	mov byte ptr [rax + rcx + 4], sil
.L13417:
	shr edx, 8
	test dl, 1
	je .L1342d
	pextrw edx, xmm2, 2
	shr edx, 8
	inc dl
	mov byte ptr [rax + rcx + 5], dl
.L1342d:
	pextrw edx, xmm3, 3
	test dl, 1
	je .L13444
	pextrw esi, xmm2, 3
	inc sil
	mov byte ptr [rax + rcx + 6], sil
.L13444:
	shr edx, 8
	test dl, 1
	je .L1345a
	pextrw edx, xmm2, 3
	shr edx, 8
	inc dl
	mov byte ptr [rax + rcx + 7], dl
.L1345a:
	pextrw edx, xmm3, 4
	test dl, 1
	je .L13471
	pextrw esi, xmm2, 4
	inc sil
	mov byte ptr [rax + rcx + 8], sil
.L13471:
	shr edx, 8
	test dl, 1
	je .L13487
	pextrw edx, xmm2, 4
	shr edx, 8
	inc dl
	mov byte ptr [rax + rcx + 9], dl
.L13487:
	pextrw edx, xmm3, 5
	test dl, 1
	je .L1349e
	pextrw esi, xmm2, 5
	inc sil
	mov byte ptr [rax + rcx + 10], sil
.L1349e:
	shr edx, 8
	test dl, 1
	je .L134b4
	pextrw edx, xmm2, 5
	shr edx, 8
	inc dl
	mov byte ptr [rax + rcx + 11], dl
.L134b4:
	pextrw edx, xmm3, 6
	test dl, 1
	je .L134cb
	pextrw esi, xmm2, 6
	inc sil
	mov byte ptr [rax + rcx + 12], sil
.L134cb:
	shr edx, 8
	test dl, 1
	je .L134e1
	pextrw edx, xmm2, 6
	shr edx, 8
	inc dl
	mov byte ptr [rax + rcx + 13], dl
.L134e1:
	pextrw edx, xmm3, 7
	test dl, 1
	je .L134f8
	pextrw esi, xmm2, 7
	inc sil
	mov byte ptr [rax + rcx + 14], sil
.L134f8:
	shr edx, 8
	test dl, 1
	je .L13370
	pextrw edx, xmm2, 7
	shr edx, 8
	inc dl
	mov byte ptr [rax + rcx + 15], dl
	jmp .L13370
.L13517:
	test r13d, r13d
	je .L136ce
	xor r14d, r14d
	lea r15, [rip + input_data_21ab10]
	lea rbx, [rip + input_byte_21ac10]
	mov dword ptr [rbp - 44], 0
	jmp .L13564
.L1353a:
	mov r13, qword ptr [rbp - 56]
.L1353e:
	lea r15, [rip + input_data_21ab10]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13550:
	lea rax, [r14 + 1]
	cmp r14, 255
	mov r14, rax
	jae .L136b1
.L13564:
	cmp byte ptr [r14 + r12], 0
	je .L13550
	cmp byte ptr [r14 + r15], 15
	jb .L13550
	xor edi, edi
	call get_button_map_entry
	mov eax, dword ptr [rax + 4]
	cmp r14, rax
	je .L13550
	movzx eax, byte ptr [rip + input_byte_21ac10]
	cmp r14, rax
	je .L13550
	mov eax, 1
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L135a0:
	mov r15, rax
	cmp rax, 15
	je .L135c7
	mov edi, r15d
	call get_button_map_entry
	mov eax, dword ptr [rax + 4]
	cmp r14, rax
	je .L135c7
	movzx ecx, byte ptr [r15 + rbx]
	lea rax, [r15 + 1]
	cmp r14, rcx
	jne .L135a0
.L135c7:
	dec r15
	cmp r15, 14
	jb .L1353e
	mov edi, r14d
	call lookup_key_name_entry
	test rax, rax
	lea r15, [rip + input_data_21ab10]
	je .L1362b
	mov edi, dword ptr [rax + 4]
	call find_default_slot_of_key
	movsxd rcx, eax
	cmp byte ptr [rcx + rbx], 0
	jne .L13550
	mov edi, eax
	mov r15d, eax
	call get_button_map_entry
	mov rcx, rax
	mov eax, r15d
	lea r15, [rip + input_data_21ab10]
	mov ecx, dword ptr [rcx + 4]
	cmp byte ptr [rcx + r15], 14
	ja .L13550
	test eax, eax
	jns .L1369d
	jmp .L13550
.L1362b:
	mov qword ptr [rbp - 56], r13
	xor r13d, r13d
	jmp .L1364e
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13640:
	add r13, 4
	cmp r13, 60
	je .L1353a
.L1364e:
	lea rax, [rip + input_data_1847c0]
	mov r15d, dword ptr [r13 + rax]
	mov edi, r15d
	call find_default_slot_of_key
	movsxd rcx, eax
	cmp byte ptr [rcx + rbx], 0
	jne .L13640
	mov edi, eax
	call get_button_map_entry
	mov eax, dword ptr [rax + 4]
	lea rcx, [rip + input_data_21ab10]
	cmp byte ptr [rax + rcx], 14
	ja .L13640
	mov edi, r15d
	call find_default_slot_of_key
	mov r13, qword ptr [rbp - 56]
	lea r15, [rip + input_data_21ab10]
	test eax, eax
	js .L13550
.L1369d:
	mov ecx, eax
	mov byte ptr [rcx + rbx], r14b
	mov ecx, dword ptr [rbp - 44]
	bts ecx, eax
	mov dword ptr [rbp - 44], ecx
	jmp .L13550
.L136b1:
	test r13d, r13d
	je .L136c9
	lea rdi, [rip + input_data_21aa00]
	mov edx, 256
	xor esi, esi
	call memset
.L136c9:
	mov eax, dword ptr [rbp - 44]
	jmp .L136d0
.L136ce:
	xor eax, eax
.L136d0:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop
	.size assign_mod_keys_to_buttons, . - assign_mod_keys_to_buttons
.endif

// Returns the key assigned to a controller slot.
.ifndef FROM_C_get_slot_assigned_key
	.section .text.get_slot_assigned_key,"ax",@progbits
	.globl get_slot_assigned_key
	.type get_slot_assigned_key,@function
get_slot_assigned_key:
	push rbp
	mov rbp, rsp
	movsxd rax, edi
	lea rcx, [rip + input_byte_21ac10]
	movzx eax, byte ptr [rax + rcx]
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_slot_assigned_key, . - get_slot_assigned_key
.endif

// Returns the controller slot holding a key, or -1.
.ifndef FROM_C_find_slot_of_key
	.section .text.find_slot_of_key,"ax",@progbits
	.globl find_slot_of_key
	.type find_slot_of_key,@function
find_slot_of_key:
	push rbp
	mov rbp, rsp
	test edi, edi
	je .L1381a
	movzx ecx, byte ptr [rip + input_byte_21ac10]
	xor eax, eax
	cmp ecx, edi
	je .L13818
	movzx ecx, byte ptr [rip + input_byte_21ac11]
	mov eax, 1
	cmp ecx, edi
	je .L13818
	movzx ecx, byte ptr [rip + input_byte_21ac12]
	mov eax, 2
	cmp ecx, edi
	je .L13818
	movzx ecx, byte ptr [rip + input_byte_21ac13]
	mov eax, 3
	cmp ecx, edi
	je .L13818
	movzx ecx, byte ptr [rip + input_byte_21ac14]
	mov eax, 4
	cmp ecx, edi
	je .L13818
	movzx ecx, byte ptr [rip + input_byte_21ac15]
	mov eax, 5
	cmp ecx, edi
	je .L13818
	movzx ecx, byte ptr [rip + input_byte_21ac16]
	mov eax, 6
	cmp ecx, edi
	je .L13818
	movzx ecx, byte ptr [rip + input_byte_21ac17]
	mov eax, 7
	cmp ecx, edi
	je .L13818
	movzx ecx, byte ptr [rip + input_byte_21ac18]
	mov eax, 8
	cmp ecx, edi
	je .L13818
	movzx ecx, byte ptr [rip + input_byte_21ac19]
	mov eax, 9
	cmp ecx, edi
	je .L13818
	movzx ecx, byte ptr [rip + input_byte_21ac1a]
	mov eax, 10
	cmp ecx, edi
	je .L13818
	movzx ecx, byte ptr [rip + input_byte_21ac1b]
	mov eax, 11
	cmp ecx, edi
	je .L13818
	movzx ecx, byte ptr [rip + input_byte_21ac1c]
	mov eax, 12
	cmp ecx, edi
	je .L13818
	movzx ecx, byte ptr [rip + input_byte_21ac1d]
	mov eax, 13
	cmp ecx, edi
	je .L13818
	movzx ecx, byte ptr [rip + input_byte_21ac1e]
	xor eax, eax
	cmp ecx, edi
	setne al
	neg eax
	or eax, 14
.L13818:
	pop rbp
	ret
.L1381a:
	mov eax, 4294967295
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size find_slot_of_key, . - find_slot_of_key
.endif

// Tells whether a virtual key has a fixed name entry.
.ifndef FROM_C_has_key_name_entry
	.section .text.has_key_name_entry,"ax",@progbits
	.globl has_key_name_entry
	.type has_key_name_entry,@function
has_key_name_entry:
	push rbp
	mov rbp, rsp
	call lookup_key_name_entry
	test rax, rax
	setne al
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size has_key_name_entry, . - has_key_name_entry
.endif

// Returns the table entry for a special virtual key code.
.ifndef FROM_C_lookup_key_name_entry
	.section .text.lookup_key_name_entry,"ax",@progbits
	.globl lookup_key_name_entry
	.type lookup_key_name_entry,@function
lookup_key_name_entry:
	push rbp
	mov rbp, rsp
	xor eax, eax
	add edi, -8
	cmp edi, 96
	ja .L138d8
	lea rcx, [rip + jpt_1386C]
	movsxd rdx, dword ptr [rcx + 4*rdi]
	add rdx, rcx
	jmp rdx
	mov eax, 64
	jmp .L138ce
	mov eax, 80
	jmp .L138ce
	mov eax, 88
	jmp .L138ce
	mov eax, 104
	jmp .L138ce
	mov eax, 56
	jmp .L138ce
	mov eax, 48
	jmp .L138ce
	mov eax, 96
	jmp .L138ce
	mov eax, 24
	jmp .L138ce
	mov eax, 8
	jmp .L138ce
	mov eax, 72
	jmp .L138ce
	mov eax, 32
	jmp .L138ce
	mov eax, 40
	jmp .L138ce
	mov eax, 112
	jmp .L138ce
	mov eax, 16
.L138ce:
	lea rcx, [rip + input_data_184800]
	add rax, rcx
.L138d8:
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size lookup_key_name_entry, . - lookup_key_name_entry
.endif

// Writes a readable name of a key, such as Num or Key with its number.
.ifndef FROM_C_format_key_name
	.section .text.format_key_name,"ax",@progbits
	.globl format_key_name
	.type format_key_name,@function
format_key_name:
	push rbp
	mov rbp, rsp
	mov r8, rsi
	mov eax, edi
	lea ecx, [rax - 65]
	cmp ecx, 26
	jb .L1390f
	lea ecx, [rax - 48]
	cmp ecx, 9
	jbe .L1390f
	lea ecx, [rax - 96]
	cmp ecx, 10
	jae .L13925
	mov esi, edx
	lea rdx, [rip + aNumU]
	mov rdi, r8
	jmp .L1391d
.L1390f:
	mov esi, edx
	lea rdx, [rip + aC_3]
.L13918:
	mov rdi, r8
	mov ecx, eax
.L1391d:
	xor eax, eax
	pop rbp
	jmp measure_text_length_import
.L13925:
	lea ecx, [rax - 8]
	cmp ecx, 137
	ja .L13a16
	lea rsi, [rip + jpt_13942]
	movsxd rcx, dword ptr [rsi + 4*rcx]
	add rcx, rsi
	jmp rcx
	lea rax, [rip + input_data_1bdea0]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdfc0]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdff0]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdf70]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdf40]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdec0]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdee0]
	jmp .L13a3d
	lea rax, [rip + input_data_1be000]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdf60]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdfd0]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdef0]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdf50]
	jmp .L13a3d
	lea rax, [rip + input_data_1bded0]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdeb0]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdf00]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdf10]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdf80]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdf90]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdf30]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdf20]
	jmp .L13a3d
.L13a16:
	mov esi, edx
	lea rdx, [rip + aKeyU]
	jmp .L13918
	lea rax, [rip + input_data_1bdfb0]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdfa0]
	jmp .L13a3d
	lea rax, [rip + input_data_1bdfe0]
.L13a3d:
	mov esi, edx
	mov rcx, qword ptr [rax + 8]
	lea rdx, [rip + aS_5]
	mov rdi, r8
	xor eax, eax
	pop rbp
	jmp measure_text_length_import
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size format_key_name, . - format_key_name
.endif

// Stops key tracking after a stack check.
.ifndef FROM_C_reset_key_tracking
	.section .text.reset_key_tracking,"ax",@progbits
	.globl reset_key_tracking
	.type reset_key_tracking,@function
reset_key_tracking:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + input_data_21aa00]
	mov edx, 256
	xor esi, esi
	call memset
	lea rdi, [rip + input_data_21ab10]
	mov edx, 256
	xor esi, esi
	call memset
	lea rdi, [rip + input_byte_21ac10]
	mov edx, 15
	xor esi, esi
	call memset
	mov byte ptr [rip + input_byte_21ab00], 0
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size reset_key_tracking, . - reset_key_tracking
.endif

// Compares a key with the 15 default assignments and returns the slot.
.ifndef FROM_C_find_default_slot_of_key
	.section .text.find_default_slot_of_key,"ax",@progbits
	.globl find_default_slot_of_key
	.type find_default_slot_of_key,@function
find_default_slot_of_key:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	xor r14d, r14d
	xor edi, edi
	call get_button_map_entry
	cmp dword ptr [rax], ebx
	je .L13c05
	mov r14d, 1
	mov edi, 1
	call get_button_map_entry
	cmp dword ptr [rax], ebx
	je .L13c05
	mov r14d, 2
	mov edi, 2
	call get_button_map_entry
	cmp dword ptr [rax], ebx
	je .L13c05
	mov r14d, 3
	mov edi, 3
	call get_button_map_entry
	cmp dword ptr [rax], ebx
	je .L13c05
	mov r14d, 4
	mov edi, 4
	call get_button_map_entry
	cmp dword ptr [rax], ebx
	je .L13c05
	mov r14d, 5
	mov edi, 5
	call get_button_map_entry
	cmp dword ptr [rax], ebx
	je .L13c05
	mov r14d, 6
	mov edi, 6
	call get_button_map_entry
	cmp dword ptr [rax], ebx
	je .L13c05
	mov r14d, 7
	mov edi, 7
	call get_button_map_entry
	cmp dword ptr [rax], ebx
	je .L13c05
	mov r14d, 8
	mov edi, 8
	call get_button_map_entry
	cmp dword ptr [rax], ebx
	je .L13c05
	mov r14d, 9
	mov edi, 9
	call get_button_map_entry
	cmp dword ptr [rax], ebx
	je .L13c05
	mov r14d, 10
	mov edi, 10
	call get_button_map_entry
	cmp dword ptr [rax], ebx
	je .L13c05
	mov r14d, 11
	mov edi, 11
	call get_button_map_entry
	cmp dword ptr [rax], ebx
	je .L13c05
	mov r14d, 12
	mov edi, 12
	call get_button_map_entry
	cmp dword ptr [rax], ebx
	je .L13c05
	mov r14d, 13
	mov edi, 13
	call get_button_map_entry
	cmp dword ptr [rax], ebx
	je .L13c05
	mov edi, 14
	call get_button_map_entry
	xor r14d, r14d
	cmp dword ptr [rax], ebx
	setne r14b
	neg r14d
	or r14d, 14
.L13c05:
	mov eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	.size find_default_slot_of_key, . - find_default_slot_of_key
.endif

// Stores two function pointers for the controller.
.ifndef FROM_C_set_pad_functions
	.section .text.set_pad_functions,"ax",@progbits
	.globl set_pad_functions
	.type set_pad_functions,@function
set_pad_functions:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + input_long_21ac20], rdi
	mov qword ptr [rip + input_long_21ac28], rsi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_pad_functions, . - set_pad_functions
.endif

// Stores a function and data pointer for the controller.
.ifndef FROM_C_set_pad_data_source
	.section .text.set_pad_data_source,"ax",@progbits
	.globl set_pad_data_source
	.type set_pad_data_source,@function
set_pad_data_source:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + input_long_21ac30], rdi
	mov qword ptr [rip + input_pointer_21ac38], rsi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_pad_data_source, . - set_pad_data_source
.endif

// Flags an event and stores the current time in milliseconds.
.ifndef FROM_C_note_menu_open_time
	.section .text.note_menu_open_time,"ax",@progbits
	.globl note_menu_open_time
	.type note_menu_open_time,@function
note_menu_open_time:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + input_byte_21ac40], 1
	call get_elapsed_milliseconds
	mov dword ptr [rip + input_int_21ac44], eax
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size note_menu_open_time, . - note_menu_open_time
.endif

// Returns whether the first flag was set within the last half second.
.ifndef FROM_C_is_menu_recently_open
	.section .text.is_menu_recently_open,"ax",@progbits
	.globl is_menu_recently_open
	.type is_menu_recently_open,@function
is_menu_recently_open:
	cmp byte ptr [rip + input_byte_21ac40], 1
	.byte 0x75,0x19
	.size is_menu_recently_open, . - is_menu_recently_open
.endif

// Tells whether less than 500 ms passed since the stored time.
.ifndef FROM_C_is_menu_open_time_recent
	.section .text.is_menu_open_time_recent,"ax",@progbits
	.globl is_menu_open_time_recent
	.type is_menu_open_time_recent,@function
is_menu_open_time_recent:
	push rbp
	mov rbp, rsp
	call get_elapsed_milliseconds
	sub eax, dword ptr [rip + input_int_21ac44]
	cmp eax, 500
	setb al
	pop rbp
	ret
	.globl inside_13c92
inside_13c92:
	xor eax, eax
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_menu_open_time_recent, . - is_menu_open_time_recent
.endif

// Stores a callback given at host start.
.ifndef FROM_C_set_pad_report_callback
	.section .text.set_pad_report_callback,"ax",@progbits
	.globl set_pad_report_callback
	.type set_pad_report_callback,@function
set_pad_report_callback:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + input_long_21ac48], rdi
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_pad_report_callback, . - set_pad_report_callback
.endif

// Stores the function that sends key events.
.ifndef FROM_C_set_key_event_sender
	.section .text.set_key_event_sender,"ax",@progbits
	.globl set_key_event_sender
	.type set_key_event_sender,@function
set_key_event_sender:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + input_long_21ac50], rdi
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_key_event_sender, . - set_key_event_sender
.endif

// Stores one input callback pointer.
.ifndef FROM_C_set_input_block_callback
	.section .text.set_input_block_callback,"ax",@progbits
	.globl set_input_block_callback
	.type set_input_block_callback,@function
set_input_block_callback:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + input_long_21ac58], rdi
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_input_block_callback, . - set_input_block_callback
.endif

// Flags a block and stores the current time.
.ifndef FROM_C_note_keyboard_block_time
	.section .text.note_keyboard_block_time,"ax",@progbits
	.globl note_keyboard_block_time
	.type note_keyboard_block_time,@function
note_keyboard_block_time:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + input_byte_21ac60], 1
	call get_elapsed_milliseconds
	mov dword ptr [rip + input_int_21ac64], eax
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size note_keyboard_block_time, . - note_keyboard_block_time
.endif

// Flags a second block and stores the current time.
.ifndef FROM_C_note_mouse_block_time
	.section .text.note_mouse_block_time,"ax",@progbits
	.globl note_mouse_block_time
	.type note_mouse_block_time,@function
note_mouse_block_time:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + input_byte_21ac68], 1
	call get_elapsed_milliseconds
	mov dword ptr [rip + input_int_21ac6c], eax
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	cmp byte ptr [rip + input_byte_21ac68], 1
	.byte 0x75,0x19
	.size note_mouse_block_time, . - note_mouse_block_time
.endif

// Tells whether the second time stamp is younger than 500 ms.
.ifndef FROM_C_is_second_block_recent
	.section .text.is_second_block_recent,"ax",@progbits
	.globl is_second_block_recent
	.type is_second_block_recent,@function
is_second_block_recent:
	push rbp
	mov rbp, rsp
	call get_elapsed_milliseconds
	sub eax, dword ptr [rip + input_int_21ac6c]
	cmp eax, 500
	setb al
	pop rbp
	ret
	.globl inside_13d32
inside_13d32:
	xor eax, eax
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_second_block_recent, . - is_second_block_recent
.endif

// True when either block was set within the last half second.
.ifndef FROM_C_is_input_blocked_recently
	.section .text.is_input_blocked_recently,"ax",@progbits
	.globl is_input_blocked_recently
	.type is_input_blocked_recently,@function
is_input_blocked_recently:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + input_byte_21ac60], 1
	jne .L13d64
	call get_elapsed_milliseconds
	mov ecx, eax
	sub ecx, dword ptr [rip + input_int_21ac64]
	mov al, 1
	cmp ecx, 500
	jb .L13d80
.L13d64:
	cmp byte ptr [rip + input_byte_21ac68], 1
	jne .L13d82
	call get_elapsed_milliseconds
	sub eax, dword ptr [rip + input_int_21ac6c]
	cmp eax, 500
	setb al
.L13d80:
	pop rbp
	ret
.L13d82:
	xor eax, eax
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_input_blocked_recently, . - is_input_blocked_recently
.endif

// Returns the freshness of the first block when it was set.
.ifndef FROM_C_is_first_block_active
	.section .text.is_first_block_active,"ax",@progbits
	.globl is_first_block_active
	.type is_first_block_active,@function
is_first_block_active:
	cmp byte ptr [rip + input_byte_21ac60], 1
	.byte 0x75,0x19
	.size is_first_block_active, . - is_first_block_active
.endif

// Tells whether the first time stamp is younger than 500 ms.
.ifndef FROM_C_is_first_block_recent
	.section .text.is_first_block_recent,"ax",@progbits
	.globl is_first_block_recent
	.type is_first_block_recent,@function
is_first_block_recent:
	push rbp
	mov rbp, rsp
	call get_elapsed_milliseconds
	sub eax, dword ptr [rip + input_int_21ac64]
	cmp eax, 500
	setb al
	pop rbp
	ret
	.globl inside_13db2
inside_13db2:
	xor eax, eax
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_first_block_recent, . - is_first_block_recent
.endif

// Marks that mods read the pad and records the key.
.ifndef FROM_C_latch_pressed_key
	.section .text.latch_pressed_key,"ax",@progbits
	.globl latch_pressed_key
	.type latch_pressed_key,@function
latch_pressed_key:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + input_byte_21ac70], 1
	pop rbp
	jmp latch_key_press
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size latch_pressed_key, . - latch_pressed_key
.endif

// Returns whether a key is down, from the keyboard or its controller slot.
.ifndef FROM_C_is_mod_key_held
	.section .text.is_mod_key_held,"ax",@progbits
	.globl is_mod_key_held
	.type is_mod_key_held,@function
is_mod_key_held:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call is_typed_key_down
	mov ecx, eax
	mov al, 1
	test cl, cl
	jne .L13e1f
	mov edi, ebx
	call mark_key_down_state
	mov edi, ebx
	call map_key_to_button_index
	test eax, eax
	js .L13e1d
	mov byte ptr [rip + input_byte_21ac70], 1
	movzx ecx, word ptr [rip + input_short_21ac72]
	bt ecx, eax
	setb al
	jmp .L13e1f
.L13e1d:
	xor eax, eax
.L13e1f:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_mod_key_held, . - is_mod_key_held
.endif

// Returns the Windows-style down and pressed bits of a key.
.ifndef FROM_C_read_mod_key_state
	.section .text.read_mod_key_state,"ax",@progbits
	.globl read_mod_key_state
	.type read_mod_key_state,@function
read_mod_key_state:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	call is_typed_key_down
	mov ecx, eax
	mov eax, 32769
	test cl, cl
	jne .L13eaa
	mov edi, ebx
	call mark_key_down_state
	mov edi, ebx
	call map_key_to_button_index
	test eax, eax
	js .L13ea8
	mov byte ptr [rip + input_byte_21ac70], 1
	mov edi, eax
	mov r14d, eax
	call get_button_map_entry
	xor ecx, ecx
	cmp dword ptr [rax + 4], ebx
	setne cl
	lea rdx, [rip + input_int_21ac74]
	movzx eax, word ptr [rip + input_short_21ac72]
	xor esi, esi
	bt eax, r14d
	setb sil
	shl esi, 15
	movzx edi, word ptr [rdx + 2*rcx]
	xor eax, eax
	bt edi, r14d
	setb al
	or eax, esi
	btr edi, r14d
	mov word ptr [rdx + 2*rcx], di
	jmp .L13eaa
.L13ea8:
	xor eax, eax
.L13eaa:
	pop rbx
	pop r14
	pop rbp
	ret
	nop
	.size read_mod_key_state, . - read_mod_key_state
.endif

// Returns the down and toggle bits of a key.
.ifndef FROM_C_read_mod_key_toggle_state
	.section .text.read_mod_key_toggle_state,"ax",@progbits
	.globl read_mod_key_toggle_state
	.type read_mod_key_toggle_state,@function
read_mod_key_toggle_state:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, edi
	call map_key_to_button_index
	mov ebx, eax
	mov edi, r14d
	call is_typed_key_down
	mov ecx, 32768
	test al, al
	jne .L13f03
	mov edi, r14d
	call mark_key_down_state
	mov edi, r14d
	call map_key_to_button_index
	test eax, eax
	js .L13f01
	mov byte ptr [rip + input_byte_21ac70], 1
	movzx edx, word ptr [rip + input_short_21ac72]
	xor ecx, ecx
	bt edx, eax
	setb cl
	shl ecx, 15
	jmp .L13f03
.L13f01:
	xor ecx, ecx
.L13f03:
	mov eax, 1
	cmp r14d, 144
	je .L13f28
	test ebx, ebx
	js .L13f26
	movzx edx, word ptr [rip + input_short_21ac78]
	xor eax, eax
	bt edx, ebx
	setb al
	jmp .L13f28
.L13f26:
	xor eax, eax
.L13f28:
	or eax, ecx
	pop rbx
	pop r14
	pop rbp
	ret
	nop
	.size read_mod_key_toggle_state, . - read_mod_key_toggle_state
.endif

// Each tick turns controller buttons into the keys the mods use and logs assignments.
.ifndef FROM_C_update_controller_key_mapping
	.section .text.update_controller_key_mapping,"ax",@progbits
	.globl update_controller_key_mapping
	.type update_controller_key_mapping,@function
update_controller_key_mapping:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	call process_recorded_key_hints
	xor edi, edi
	cmp qword ptr [rip + input_long_21ac50], 0
	setne dil
	call set_key_tracking_enabled
	call assign_mod_keys_to_buttons
	movzx r14d, ax
	lea rbx, [rbp - 80]
	lea r15, [rbp - 192]
	xor r13d, r13d
	jmp .L13f8d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13f80:
	inc r13d
	cmp r13d, 15
	je .L14018
.L13f8d:
	bt r14d, r13d
	jae .L13f80
	mov edi, r13d
	call get_slot_assigned_key
	mov r12d, eax
	mov edi, eax
	mov rsi, rbx
	mov edx, 24
	call format_key_name
	mov edi, r13d
	call get_button_map_entry
	mov r8, qword ptr [rax + 16]
	mov esi, 80
	mov rdi, r15
	lea rdx, [rip + aKeysAModUsesSS]
	mov rcx, rbx
	xor eax, eax
	call measure_text_length_import
	mov rdi, r15
	call write_log_line
	mov edi, r12d
	call has_key_name_entry
	test al, al
	jne .L13f80
	mov edi, r13d
	call get_button_map_entry
	mov r8, qword ptr [rax + 16]
	mov esi, 80
	mov rdi, r15
	lea rdx, [rip + aSS]
	mov rcx, rbx
	xor eax, eax
	call measure_text_length_import
	mov rdi, r15
	call queue_screen_message
	jmp .L13f80
.L14018:
	mov rax, qword ptr [rip + input_long_21ac58]
	test rax, rax
	je .L14040
	call rax
	mov r14b, 1
	xor ebx, ebx
	xor r12d, r12d
	test al, al
	jne .L140aa
	cmp byte ptr [rip + input_byte_21ac7a], 0
	mov r13b, 1
	je .L14053
	jmp .L140b7
.L14040:
	cmp byte ptr [rip + input_byte_21ac7a], 0
	je .L14053
	mov r14b, 1
	xor ebx, ebx
	mov r13b, 1
	jmp .L140b4
.L14053:
	mov rax, qword ptr [rip + input_long_21ac20]
	test rax, rax
	je .L14077
	call rax
	lea rcx, [rip + input_long_21ac20]
	xor ebx, ebx
	test al, al
	cmovne rbx, rcx
	test rbx, rbx
	jne .L1409a
	jmp .L1407e
.L14077:
	xor ebx, ebx
	test rbx, rbx
	jne .L1409a
.L1407e:
	mov rax, qword ptr [rip + input_long_21ac30]
	mov r14b, 1
	test rax, rax
	je .L140af
	call rax
	test al, al
	je .L140af
	lea rbx, [rip + input_long_21ac30]
.L1409a:
	xor r14d, r14d
	call get_mapping_capture_flag
	mov r12d, eax
	xor r13d, r13d
	jmp .L140b7
.L140aa:
	mov r13b, 1
	jmp .L140b7
.L140af:
	xor ebx, ebx
	xor r13d, r13d
.L140b4:
	xor r12d, r12d
.L140b7:
	mov dword ptr [rbp - 44], r14d
	mov qword ptr [rbp - 88], rbx
	cmp qword ptr [rip + input_long_21ac50], 0
	jne .L140d6
	cmp byte ptr [rip + input_byte_21ac70], 1
	jne .L14164
.L140d6:
	call read_held_buttons
	mov r14d, eax
	and r14d, 4294967036
	test r12b, r12b
	cmove r14d, eax
	and r14d, 4294967039
	call get_pad_button_bits
	mov r15d, eax
	and r15d, 256
	or r14d, r15d
	test r13b, r13b
	jne .L14117
	call get_new_frame_flag
	test al, al
	je .L1438c
.L14117:
	mov edi, r14d
	call take_combo_button_bits
	mov ebx, eax
	xor r14d, r14d
.L14124:
	movzx r15d, bx
	xor ebx, ebx
	jmp .L14137
	.byte 0x0f,0x1f,0x40,0x00
.L14130:
	inc ebx
	cmp ebx, 15
	je .L14164
.L14137:
	mov r12d, 1
	mov ecx, ebx
	shl r12d, cl
	bt r15d, ebx
	jae .L14154
	mov edi, ebx
	mov esi, 1
	call set_controller_key_down
.L14154:
	test r12d, r14d
	je .L14130
	mov edi, ebx
	xor esi, esi
	call set_controller_key_down
	jmp .L14130
.L14164:
	mov rax, qword ptr [rip + input_long_21ac88]
	test rax, rax
	mov rbx, qword ptr [rbp - 88]
	mov r14d, dword ptr [rbp - 44]
	je .L141b2
	cmp rax, rbx
	je .L141b2
	call get_mapping_capture_flag
	test al, al
	je .L141ad
	mov rax, qword ptr [rip + input_long_21ac88]
	mov rax, qword ptr [rax + 8]
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 192], xmm0
	mov word ptr [rbp - 176], 1
	lea rdi, [rbp - 192]
	call rax
.L141ad:
	call reset_controller_mapping
.L141b2:
	mov qword ptr [rip + input_long_21ac88], rbx
	test r14b, r14b
	jne .L142e0
	call read_held_buttons
	mov r14d, eax
	call get_pad_button_bits
	mov ebx, eax
	or ebx, r14d
	mov r12d, dword ptr [rip + input_int_21ac90]
	call get_mapping_capture_flag
	mov r14d, eax
	mov rsi, qword ptr [rip + input_long_21ac48]
	lea rdi, [rbp - 192]
	call parse_key_mapping_entry
	mov dword ptr [rip + input_int_21ac90], ebx
	mov r15d, ebx
	shr r15d, 8
	and r15d, 1
	lea rdi, [rbp - 192]
	mov esi, r15d
	call latch_controller_combination
	test al, al
	je .L142e0
	xor r14b, 1
	movzx eax, r14b
	lea eax, [rax + 2*rax]
	add eax, 4294967036
	not r12d
	and r12d, eax
	mov edi, 259
	call block_keys_for_frames
	mov edi, 259
	call consume_button_presses
	xor r14d, r14d
	test r12d, ebx
	setne r14b
	call get_elapsed_milliseconds
	lea rdi, [rbp - 192]
	mov esi, r15d
	mov edx, r14d
	mov ecx, eax
	call evaluate_controller_combination
	test r12d, ebx
	mov rcx, qword ptr [rbp - 88]
	mov rcx, qword ptr [rcx + 8]
	setne byte ptr [rbp - 65]
	movabs rsi, 281474976710656
	and rsi, rax
	sete dil
	xor edx, edx
	and r14b, dil
	movlps qword ptr [rbp - 80], xmm0
	mov dword ptr [rbp - 72], eax
	cmove edx, ebx
	mov rdi, rax
	shr rdi, 32
	and dil, 1
	mov byte ptr [rbp - 68], dil
	shr rax, 40
	and eax, 1
	mov edi, edx
	and edi, 2
	shr edi
	or edi, eax
	mov byte ptr [rbp - 67], dil
	shr rsi, 48
	mov byte ptr [rbp - 66], sil
	mov byte ptr [rbp - 64], 0
	and dl, 1
	mov byte ptr [rbp - 63], dl
	lea rdi, [rbp - 80]
	call rcx
	cmp r14b, 1
	jne .L142e0
	call reset_controller_mapping
.L142e0:
	call read_new_button_presses
	mov ebx, eax
	mov r14d, dword ptr [rip + input_int_21ac7c]
	not r14d
	and r14d, eax
	mov dword ptr [rip + input_int_21ac7c], eax
	xor edi, edi
	test r13b, r13b
	cmove edi, eax
	call record_latest_tick_number
	cmp byte ptr [rip + input_byte_21ac7a], 0
	sete cl
	movzx r15d, byte ptr [rip + input_byte_21ac84]
	movzx eax, byte ptr [rip + input_byte_21ac94]
	mov byte ptr [rip + input_byte_21ac94], r15b
	mov byte ptr [rip + input_byte_21ac84], 0
	test r13b, cl
	jne .L14457
	test al, al
	sete al
	and r15b, al
	mov dword ptr [rbp - 192], r14d
	cmp byte ptr [rip + input_byte_21ac60], 1
	jne .L14367
	call get_elapsed_milliseconds
	sub eax, dword ptr [rip + input_int_21ac64]
	mov cl, 1
	cmp eax, 500
	jb .L14419
.L14367:
	cmp byte ptr [rip + input_byte_21ac68], 1
	jne .L14417
	call get_elapsed_milliseconds
	sub eax, dword ptr [rip + input_int_21ac6c]
	cmp eax, 500
	setb cl
	jmp .L14419
.L1438c:
	call get_elapsed_milliseconds
	mov edi, r14d
	mov esi, eax
	call update_menu_modifier_combo
	mov qword ptr [rbp - 104], r12
	mov r12, rax
	mov rbx, rdx
	mov qword ptr [rbp - 96], rdx
	mov r14d, ebx
	shr r14d, 16
	shr rbx, 32
	mov edi, r12d
	call block_keys_for_frames
	shr r12, 32
	mov edi, r12d
	mov r12, qword ptr [rbp - 104]
	call consume_button_presses
	test byte ptr [rbp - 96], 1
	sete al
	or r12b, al
	test r15d, r15d
	je .L14511
	test r12b, r12b
	jne .L14511
	cmp byte ptr [rip + input_byte_21ac68], 1
	jne .L14511
	call get_elapsed_milliseconds
	sub eax, dword ptr [rip + input_int_21ac6c]
	cmp eax, 499
	ja .L14511
	mov byte ptr [rip + input_byte_21ac84], 1
	jmp .L14124
.L14417:
	xor ecx, ecx
.L14419:
	mov byte ptr [rbp - 188], cl
	mov byte ptr [rbp - 187], r15b
	lea rsi, [rip + send_mod_key_event]
	lea rdi, [rbp - 192]
	call feed_keyboard_to_mods
	mov byte ptr [rip + input_byte_21ac7a], al
	test al, al
	je .L14457
	mov edi, 4294967295
	call block_keys_for_frames
	mov edi, 4294967295
	call consume_button_presses
.L14457:
	cmp qword ptr [rip + input_long_21ac50], 0
	je .L144ff
	xor r15d, r15d
	lea r12, [rip + input_data_184880]
	jmp .L144b6
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L14480:
	or ecx, eax
	mov dword ptr [rip + input_int_21ac80], ecx
	mov edi, dword ptr [r15 + r12 + 4]
	mov dword ptr [rsp], 0
	mov esi, 1
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
.L144a3:
	call qword ptr [rip + input_long_21ac50]
.L144a9:
	add r15, 8
	cmp r15, 128
	je .L144ff
.L144b6:
	mov eax, dword ptr [r15 + r12]
	test eax, r14d
	sete cl
	or cl, r13b
	mov ecx, dword ptr [rip + input_int_21ac80]
	je .L14480
	test eax, ebx
	jne .L144a9
	mov edx, ecx
	and edx, eax
	je .L144a9
	not eax
	and ecx, eax
	mov dword ptr [rip + input_int_21ac80], ecx
	mov edi, dword ptr [r15 + r12 + 4]
	mov dword ptr [rsp], 1
	mov esi, 1
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	mov r9d, 1
	jmp .L144a3
.L144ff:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14511:
	test r12b, r12b
	jne .L14124
	mov edi, 256
	call clear_consumed_buttons
	mov edi, 256
	call release_keys_for_frames
	jmp .L14124
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size update_controller_key_mapping, . - update_controller_key_mapping
.endif

// Updates the bit of a slot and sends the matching key event.
.ifndef FROM_C_set_controller_key_down
	.section .text.set_controller_key_down,"ax",@progbits
	.globl set_controller_key_down
	.type set_controller_key_down,@function
set_controller_key_down:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov ebx, edi
	mov edx, 1
	mov ecx, ebx
	shl edx, cl
	mov r14d, esi
	movzx eax, word ptr [rip + input_short_21ac72]
	test esi, esi
	je .L1456a
	not edx
	and eax, edx
	jmp .L14590
.L1456a:
	or eax, edx
	movd xmm0, dword ptr [rip + input_int_21ac74]
	movd xmm1, edx
	pshuflw xmm1, xmm1, 0
	por xmm1, xmm0
	movd dword ptr [rip + input_int_21ac74], xmm1
	xor word ptr [rip + input_short_21ac78], dx
.L14590:
	mov word ptr [rip + input_short_21ac72], ax
	cmp qword ptr [rip + input_long_21ac50], 0
	je .L14697
	mov edi, ebx
	call get_button_map_entry
	mov edi, dword ptr [rax + 4]
	movzx r14d, r14b
	mov dword ptr [rsp], r14d
	mov esi, 1
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	mov r9d, r14d
	call qword ptr [rip + input_long_21ac50]
	test r14b, r14b
	jne .L14616
	mov dword ptr [rsp], 0
	mov edi, 218
	mov esi, 1
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + input_long_21ac50]
	mov dword ptr [rsp], 1
	mov edi, 218
	mov esi, 1
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	mov r9d, 1
	call qword ptr [rip + input_long_21ac50]
.L14616:
	cmp qword ptr [rip + input_long_21ac50], 0
	je .L14697
	mov edi, ebx
	call get_slot_assigned_key
	test eax, eax
	je .L14697
	mov edi, ebx
	call get_slot_assigned_key
	mov dword ptr [rsp], r14d
	mov edi, eax
	mov esi, 1
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	mov r9d, r14d
	call qword ptr [rip + input_long_21ac50]
	test r14b, r14b
	jne .L14697
	mov dword ptr [rsp], 0
	mov edi, 218
	mov esi, 1
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + input_long_21ac50]
	mov dword ptr [rsp], 1
	mov edi, 218
	mov esi, 1
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	mov r9d, 1
	call qword ptr [rip + input_long_21ac50]
.L14697:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size set_controller_key_down, . - set_controller_key_down
.endif

// Sends a key down or up event through the stored sender, adding a sync on release.
.ifndef FROM_C_send_mod_key_event
	.section .text.send_mod_key_event,"ax",@progbits
	.globl send_mod_key_event
	.type send_mod_key_event,@function
send_mod_key_event:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, qword ptr [rip + input_long_21ac50]
	test rax, rax
	je .L14713
	movzx ebx, sil
	mov dword ptr [rsp], ebx
	mov esi, 1
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	mov r9d, ebx
	call rax
	test bl, bl
	jne .L14713
	mov dword ptr [rsp], 0
	mov edi, 218
	mov esi, 1
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + input_long_21ac50]
	mov dword ptr [rsp], 1
	mov edi, 218
	mov esi, 1
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	mov r9d, 1
	call qword ptr [rip + input_long_21ac50]
.L14713:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size send_mod_key_event, . - send_mod_key_event
.endif

// Fills a record with default controller values.
.ifndef FROM_C_get_default_pad_settings
	.section .text.get_default_pad_settings,"ax",@progbits
	.globl get_default_pad_settings
	.type get_default_pad_settings,@function
get_default_pad_settings:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov qword ptr [rdi], 0
	mov byte ptr [rdi + 4], 1
	movaps xmm0, xmmword ptr [rip + input_block_16b5a0]
	movups xmmword ptr [rdi + 8], xmm0
	mov dword ptr [rdi + 24], 2107936042
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_default_pad_settings, . - get_default_pad_settings
.endif

// Stores a controller settings record, keeping the type at least one.
.ifndef FROM_C_set_pad_settings
	.section .text.set_pad_settings,"ax",@progbits
	.globl set_pad_settings
	.type set_pad_settings,@function
set_pad_settings:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 12]
	movups xmmword ptr [rip + input_block_229110], xmm0
	movups xmmword ptr [rip + input_data_22911c], xmm1
	cmp byte ptr [rip + input_data_229114], 0
	jne .L2a7a9
	mov byte ptr [rip + input_data_229114], 1
.L2a7a9:
	mov byte ptr [rip + input_byte_22912c], 1
	lea rdi, [rip + input_byte_229130]
	mov edx, 20
	xor esi, esi
	pop rbp
	jmp memset
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	mov rax, rdi
	cmp byte ptr [rip + input_byte_22912c], 0
	.byte 0x75,0x35
	.size set_pad_settings, . - set_pad_settings
.endif

// Sets the defaults and copies them to the caller's record.
.ifndef FROM_C_get_pad_settings_or_default
	.section .text.get_pad_settings_or_default,"ax",@progbits
	.globl get_pad_settings_or_default
	.type get_pad_settings_or_default,@function
get_pad_settings_or_default:
	push rbp
	mov rbp, rsp
	movabs rcx, 4294967296
	mov qword ptr [rip + input_block_229110], rcx
	movaps xmm0, xmmword ptr [rip + input_block_16b5a0]
	movups xmmword ptr [rip + input_data_229118], xmm0
	mov dword ptr [rip + input_int_229128], 2107936042
	mov byte ptr [rip + input_byte_22912c], 1
	pop rbp
	.globl inside_2a811
inside_2a811:
	movups xmm0, xmmword ptr [rip + input_data_22911c]
	movups xmmword ptr [rax + 12], xmm0
	movups xmm0, xmmword ptr [rip + input_block_229110]
	movups xmmword ptr [rax], xmm0
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	cmp byte ptr [rip + input_byte_22912c], 0
	.byte 0x75,0x35
	.size get_pad_settings_or_default, . - get_pad_settings_or_default
.endif

// Writes one button setting over fresh defaults.
.ifndef FROM_C_set_pad_button_setting
	.section .text.set_pad_button_setting,"ax",@progbits
	.globl set_pad_button_setting
	.type set_pad_button_setting,@function
set_pad_button_setting:
	push rbp
	mov rbp, rsp
	movabs rax, 4294967296
	mov qword ptr [rip + input_block_229110], rax
	movaps xmm0, xmmword ptr [rip + input_block_16b5a0]
	movups xmmword ptr [rip + input_data_229118], xmm0
	mov dword ptr [rip + input_int_229128], 2107936042
	mov byte ptr [rip + input_byte_22912c], 1
	pop rbp
	.globl inside_2a86e
inside_2a86e:
	movzx eax, dil
	lea rcx, [rip + input_block_229110]
	mov dword ptr [rcx + 4*rax + 8], esi
	lea rcx, [rip + input_byte_229130]
	mov dword ptr [rcx + 4*rax], 0
	ret
	.byte 0x0f,0x1f,0x40,0x00
	cmp byte ptr [rip + input_byte_22912c], 0
	.byte 0x75,0x35
	.size set_pad_button_setting, . - set_pad_button_setting
.endif

// Writes the first settings value over fresh defaults.
.ifndef FROM_C_set_pad_setting_first_value
	.section .text.set_pad_setting_first_value,"ax",@progbits
	.globl set_pad_setting_first_value
	.type set_pad_setting_first_value,@function
set_pad_setting_first_value:
	push rbp
	mov rbp, rsp
	movabs rax, 4294967296
	mov qword ptr [rip + input_block_229110], rax
	movaps xmm0, xmmword ptr [rip + input_block_16b5a0]
	movups xmmword ptr [rip + input_data_229118], xmm0
	mov dword ptr [rip + input_int_229128], 2107936042
	mov byte ptr [rip + input_byte_22912c], 1
	pop rbp
	.globl inside_2a8ce
inside_2a8ce:
	mov dword ptr [rip + input_block_229110], edi
	lea rdi, [rip + input_byte_229130]
	mov edx, 20
	xor esi, esi
	jmp memset
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_pad_setting_first_value, . - set_pad_setting_first_value
.endif

// Stores a reader function and its data.
.ifndef FROM_C_set_pad_state_reader
	.section .text.set_pad_state_reader,"ax",@progbits
	.globl set_pad_state_reader
	.type set_pad_state_reader,@function
set_pad_state_reader:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + input_long_229148], rdi
	mov qword ptr [rip + input_long_229150], rsi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_pad_state_reader, . - set_pad_state_reader
.endif

// Stores the pointers to the button word and ready flag.
.ifndef FROM_C_set_pad_button_source
	.section .text.set_pad_button_source,"ax",@progbits
	.globl set_pad_button_source
	.type set_pad_button_source,@function
set_pad_button_source:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + input_long_229158], rdi
	mov qword ptr [rip + input_long_229160], rsi
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_pad_button_source, . - set_pad_button_source
.endif

// Returns buttons that are down and were not consumed before.
.ifndef FROM_C_read_new_button_presses
	.section .text.read_new_button_presses,"ax",@progbits
	.globl read_new_button_presses
	.type read_new_button_presses,@function
read_new_button_presses:
	mov rcx, qword ptr [rip + input_long_229158]
	xor eax, eax
	test rcx, rcx
	je .L2a971
	mov rdx, qword ptr [rip + input_long_229160]
	cmp byte ptr [rdx], 0
	je .L2a971
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, dword ptr [rcx]
	call get_pad_button_bits
	mov ecx, eax
	or ecx, ebx
	mov eax, dword ptr [rip + input_int_229168]
	and eax, ecx
	mov dword ptr [rip + input_int_229168], eax
	xor eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
.L2a971:
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size read_new_button_presses, . - read_new_button_presses
.endif

// Returns the current buttons when the source is ready.
.ifndef FROM_C_read_held_buttons
	.section .text.read_held_buttons,"ax",@progbits
	.globl read_held_buttons
	.type read_held_buttons,@function
read_held_buttons:
	mov rcx, qword ptr [rip + input_long_229158]
	xor eax, eax
	test rcx, rcx
	je .L2a9af
	mov rdx, qword ptr [rip + input_long_229160]
	cmp byte ptr [rdx], 0
	je .L2a9af
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, dword ptr [rcx]
	call get_pad_button_bits
	or eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
.L2a9af:
	ret
	.size read_held_buttons, . - read_held_buttons
.endif

// Marks the given held buttons as consumed and returns them.
.ifndef FROM_C_consume_button_presses
	.section .text.consume_button_presses,"ax",@progbits
	.globl consume_button_presses
	.type consume_button_presses,@function
consume_button_presses:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	mov rcx, qword ptr [rip + input_long_229158]
	xor eax, eax
	test rcx, rcx
	je .L2a9de
	mov rdx, qword ptr [rip + input_long_229160]
	cmp byte ptr [rdx], 0
	je .L2a9de
	mov r14d, dword ptr [rcx]
	call get_pad_button_bits
	or eax, r14d
.L2a9de:
	and eax, ebx
	or dword ptr [rip + input_int_229168], eax
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size consume_button_presses, . - consume_button_presses
.endif

// Clears bits of the consumed button mask.
.ifndef FROM_C_clear_consumed_buttons
	.section .text.clear_consumed_buttons,"ax",@progbits
	.globl clear_consumed_buttons
	.type clear_consumed_buttons,@function
clear_consumed_buttons:
	push rbp
	mov rbp, rsp
	not edi
	and dword ptr [rip + input_int_229168], edi
	pop rbp
	ret
	.byte 0x66,0x90
	.size clear_consumed_buttons, . - clear_consumed_buttons
.endif

// Marks all currently held buttons as consumed.
.ifndef FROM_C_ignore_currently_held_buttons
	.section .text.ignore_currently_held_buttons,"ax",@progbits
	.globl ignore_currently_held_buttons
	.type ignore_currently_held_buttons,@function
ignore_currently_held_buttons:
	mov byte ptr [rip + input_byte_22916c], 1
	mov rax, qword ptr [rip + input_long_229158]
	test rax, rax
	je .L2aa2e
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, dword ptr [rax]
	call get_pad_button_bits
	or eax, ebx
	mov dword ptr [rip + input_int_229168], eax
	add rsp, 8
	pop rbx
	pop rbp
.L2aa2e:
	ret
	nop
	.size ignore_currently_held_buttons, . - ignore_currently_held_buttons
.endif

// Reads the controller each frame and derives the menu actions with repeat.
.ifndef FROM_C_update_controller_actions
	.section .text.update_controller_actions,"ax",@progbits
	.globl update_controller_actions
	.type update_controller_actions,@function
update_controller_actions:
	cmp byte ptr [rip + input_byte_22912c], 0
	jne .L2aa69
	movabs rax, 4294967296
	mov qword ptr [rip + input_block_229110], rax
	movaps xmm0, xmmword ptr [rip + input_block_16b5a0]
	movups xmmword ptr [rip + input_data_229118], xmm0
	mov dword ptr [rip + input_int_229128], 2107936042
	mov byte ptr [rip + input_byte_22912c], 1
.L2aa69:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	inc qword ptr [rip + input_block_229170]
	mov rbx, qword ptr [rip + input_long_229148]
	test rbx, rbx
	jne .L2aaca
	mov rax, qword ptr [rip + input_long_229158]
	test rax, rax
	je .L2aaca
	mov rcx, qword ptr [rip + input_long_229160]
	cmp byte ptr [rcx], 0
	je .L2ab84
	cmp byte ptr [rcx], 0
	je .L2abae
	mov ebx, dword ptr [rax]
	call get_pad_button_bits
	or eax, ebx
	mov ecx, dword ptr [rip + input_int_229168]
	and ecx, eax
	mov dword ptr [rip + input_int_229168], ecx
	xor ecx, eax
	jmp .L2abb0
.L2aaca:
	mov esi, dword ptr [rip + input_data_229118]
	mov edi, dword ptr [rip + input_block_229110]
	test rbx, rbx
	je .L2aae7
	mov r14, rbx
	mov rbx, qword ptr [rip + input_long_229150]
	jmp .L2aaee
.L2aae7:
	lea r14, [rip + read_pad_through_library]
.L2aaee:
	mov byte ptr [rbp - 21], 0
	lea rdx, [rbp - 21]
	mov rcx, rbx
	call r14
	test al, al
	je .L2ab84
	lea rdx, [rbp - 20]
	mov byte ptr [rbp - 20], 0
	mov edi, dword ptr [rip + input_block_229110]
	mov esi, dword ptr [rip + input_data_22911c]
	mov rcx, rbx
	call r14
	test al, al
	je .L2ab84
	lea rdx, [rbp - 19]
	mov byte ptr [rbp - 19], 0
	mov edi, dword ptr [rip + input_block_229110]
	mov esi, dword ptr [rip + input_int_229120]
	mov rcx, rbx
	call r14
	test al, al
	je .L2ab84
	lea rdx, [rbp - 18]
	mov byte ptr [rbp - 18], 0
	mov edi, dword ptr [rip + input_block_229110]
	mov esi, dword ptr [rip + input_int_229124]
	mov rcx, rbx
	call r14
	test al, al
	je .L2ab84
	lea rdx, [rbp - 17]
	mov byte ptr [rbp - 17], 0
	mov edi, dword ptr [rip + input_block_229110]
	mov esi, dword ptr [rip + input_int_229128]
	mov rcx, rbx
	call r14
	mov byte ptr [rip + input_byte_229188], al
	test al, al
	je .L2ab8b
	jmp .L2abe8
.L2ab84:
	mov byte ptr [rip + input_byte_229188], 0
.L2ab8b:
	inc qword ptr [rip + input_data_229178]
	lea rdi, [rip + input_byte_229130]
	mov edx, 20
	xor esi, esi
	call memset
.L2aba5:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L2abae:
	xor ecx, ecx
.L2abb0:
	mov eax, ecx
	shr eax, 12
	and al, 1
	mov byte ptr [rbp - 21], al
	mov eax, ecx
	shr eax, 14
	and al, 1
	mov byte ptr [rbp - 20], al
	mov eax, ecx
	shr al, 6
	and al, 1
	mov byte ptr [rbp - 19], al
	mov eax, ecx
	shr al, 5
	and al, 1
	mov byte ptr [rbp - 18], al
	shr ecx, 10
	and cl, 1
	mov byte ptr [rbp - 17], cl
	mov byte ptr [rip + input_byte_229188], 1
.L2abe8:
	cmp byte ptr [rip + input_byte_22916c], 0
	je .L2ac7e
	mov byte ptr [rip + input_byte_22916c], 0
	movzx eax, byte ptr [rbp - 21]
	movzx ecx, byte ptr [rbp - 20]
	mov byte ptr [rip + input_byte_229130], al
	mov byte ptr [rip + input_byte_229131], al
	mov word ptr [rip + input_short_229132], 0
	mov byte ptr [rip + input_byte_229134], cl
	mov byte ptr [rip + input_byte_229135], cl
	mov word ptr [rip + input_short_229136], 0
	movzx eax, byte ptr [rbp - 19]
	mov byte ptr [rip + input_byte_229138], al
	mov byte ptr [rip + input_byte_229139], al
	mov word ptr [rip + input_short_22913a], 0
	movzx eax, byte ptr [rbp - 18]
	mov byte ptr [rip + input_byte_22913c], al
	mov byte ptr [rip + input_byte_22913d], al
	mov word ptr [rip + input_short_22913e], 0
	movzx eax, byte ptr [rbp - 17]
	mov byte ptr [rip + input_byte_229140], al
	mov byte ptr [rip + input_byte_229141], al
	mov word ptr [rip + input_short_229142], 0
	jmp .L2aba5
.L2ac7e:
	movzx eax, byte ptr [rip + input_data_229114]
	mov rcx, qword ptr [rip + input_long_229180]
	xor edx, edx
	lea rsi, [rip + input_byte_229130]
	jmp .L2acb2
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L2aca0:
	mov byte ptr [rsi + 4*rdx + 2], 0
.L2aca5:
	inc rdx
	cmp rdx, 5
	je .L2aba5
.L2acb2:
	movzx edi, byte ptr [rbp + rdx - 21]
	mov byte ptr [rsi + 4*rdx + 3], 0
	cmp byte ptr [rsi + 4*rdx], dil
	je .L2aca0
	movzx r8d, byte ptr [rsi + 4*rdx + 2]
	test r8b, r8b
	je .L2acd4
	cmp byte ptr [rsi + 4*rdx + 1], dil
	je .L2acdc
.L2acd4:
	mov byte ptr [rsi + 4*rdx + 1], dil
	xor r8d, r8d
.L2acdc:
	inc r8b
	mov byte ptr [rsi + 4*rdx + 2], r8b
	cmp r8b, al
	jb .L2aca5
	lea r8, [4*rdx]
	mov byte ptr [r8 + rsi], dil
	mov byte ptr [rsi + 4*rdx + 2], 0
	mov byte ptr [rsi + 4*rdx + 3], dil
	test dil, dil
	je .L2aca5
	inc rcx
	mov qword ptr [rip + input_long_229180], rcx
	jmp .L2aca5
	.size update_controller_actions, . - update_controller_actions
.endif

// Returns the controller ready flag.
.ifndef FROM_C_is_controller_active
	.section .text.is_controller_active,"ax",@progbits
	.globl is_controller_active
	.type is_controller_active,@function
is_controller_active:
	push rbp
	mov rbp, rsp
	movzx eax, byte ptr [rip + input_byte_229188]
	pop rbp
	ret
	nop dword ptr [rax]
	.size is_controller_active, . - is_controller_active
.endif

// Tells whether an action is down.
.ifndef FROM_C_is_button_action_down
	.section .text.is_button_action_down,"ax",@progbits
	.globl is_button_action_down
	.type is_button_action_down,@function
is_button_action_down:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + input_byte_229188], 0
	je .L2ad41
	movzx eax, dil
	lea rcx, [rip + input_byte_229130]
	cmp byte ptr [rcx + 4*rax], 0
	setne al
	pop rbp
	ret
.L2ad41:
	xor eax, eax
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_button_action_down, . - is_button_action_down
.endif

// Tells whether an action fired with repeat.
.ifndef FROM_C_is_button_action_repeating
	.section .text.is_button_action_repeating,"ax",@progbits
	.globl is_button_action_repeating
	.type is_button_action_repeating,@function
is_button_action_repeating:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + input_byte_229188], 0
	je .L2ad72
	movzx eax, dil
	lea rcx, [rip + input_byte_229130]
	cmp byte ptr [rcx + 4*rax + 3], 0
	setne al
	pop rbp
	ret
.L2ad72:
	xor eax, eax
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_button_action_repeating, . - is_button_action_repeating
.endif

// Tells whether the first menu navigation action fired.
.ifndef FROM_C_is_menu_first_action_pressed
	.section .text.is_menu_first_action_pressed,"ax",@progbits
	.globl is_menu_first_action_pressed
	.type is_menu_first_action_pressed,@function
is_menu_first_action_pressed:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + input_byte_229188], 0
	setne cl
	cmp byte ptr [rip + input_data_229133], 0
	setne al
	and al, cl
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size is_menu_first_action_pressed, . - is_menu_first_action_pressed
.endif

// Tells whether the second menu navigation action fired.
.ifndef FROM_C_is_menu_second_action_pressed
	.section .text.is_menu_second_action_pressed,"ax",@progbits
	.globl is_menu_second_action_pressed
	.type is_menu_second_action_pressed,@function
is_menu_second_action_pressed:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + input_byte_229188], 0
	setne cl
	cmp byte ptr [rip + input_data_229137], 0
	setne al
	and al, cl
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size is_menu_second_action_pressed, . - is_menu_second_action_pressed
.endif

// Tells whether the third menu navigation action fired.
.ifndef FROM_C_is_menu_third_action_pressed
	.section .text.is_menu_third_action_pressed,"ax",@progbits
	.globl is_menu_third_action_pressed
	.type is_menu_third_action_pressed,@function
is_menu_third_action_pressed:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + input_byte_229188], 0
	setne cl
	cmp byte ptr [rip + input_data_22913b], 0
	setne al
	and al, cl
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size is_menu_third_action_pressed, . - is_menu_third_action_pressed
.endif

// Tells whether the fourth menu navigation action fired.
.ifndef FROM_C_is_menu_fourth_action_pressed
	.section .text.is_menu_fourth_action_pressed,"ax",@progbits
	.globl is_menu_fourth_action_pressed
	.type is_menu_fourth_action_pressed,@function
is_menu_fourth_action_pressed:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + input_byte_229188], 0
	setne cl
	cmp byte ptr [rip + input_data_22913f], 0
	setne al
	and al, cl
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size is_menu_fourth_action_pressed, . - is_menu_fourth_action_pressed
.endif

// Tells whether the fifth menu action fired.
.ifndef FROM_C_is_menu_fifth_action_pressed
	.section .text.is_menu_fifth_action_pressed,"ax",@progbits
	.globl is_menu_fifth_action_pressed
	.type is_menu_fifth_action_pressed,@function
is_menu_fifth_action_pressed:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + input_byte_229188], 0
	setne cl
	cmp byte ptr [rip + input_data_229143], 0
	setne al
	and al, cl
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size is_menu_fifth_action_pressed, . - is_menu_fifth_action_pressed
.endif

// Copies the controller counters into the caller's record.
.ifndef FROM_C_get_controller_statistics
	.section .text.get_controller_statistics,"ax",@progbits
	.globl get_controller_statistics
	.type get_controller_statistics,@function
get_controller_statistics:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov rcx, qword ptr [rip + input_long_229180]
	mov qword ptr [rdi + 16], rcx
	movups xmm0, xmmword ptr [rip + input_block_229170]
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.byte 0x66,0x90
	.size get_controller_statistics, . - get_controller_statistics
.endif

// Clears the controller sources and flags.
.ifndef FROM_C_reset_controller_state
	.section .text.reset_controller_state,"ax",@progbits
	.globl reset_controller_state
	.type reset_controller_state,@function
reset_controller_state:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + input_byte_22912c], 0
	mov qword ptr [rip + input_long_229148], 0
	mov qword ptr [rip + input_long_229150], 0
	mov qword ptr [rip + input_long_229158], 0
	mov qword ptr [rip + input_long_229160], 0
	mov byte ptr [rip + input_byte_229188], 0
	mov byte ptr [rip + input_byte_22916c], 0
	mov dword ptr [rip + input_int_229168], 0
	lea rdi, [rip + input_byte_229130]
	mov edx, 20
	xor esi, esi
	call memset
	lea rdi, [rip + input_block_229170]
	mov edx, 24
	xor esi, esi
	pop rbp
	jmp memset
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size reset_controller_state, . - reset_controller_state
.endif

// Reads a controller state through a library after checking it is available.
.ifndef FROM_C_read_pad_through_library
	.section .text.read_pad_through_library,"ax",@progbits
	.globl read_pad_through_library
	.type read_pad_through_library,@function
read_pad_through_library:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 152
	mov rbx, rdx
	mov r14d, esi
	mov r15d, edi
	mov edi, 2
	call is_drawing_native_usable
	test al, al
	je .L2af22
	movsxd rax, r15d
	mov qword ptr [rbp - 48], rax
	mov eax, r14d
	mov qword ptr [rbp - 40], rax
	lea rsi, [rbp - 48]
	lea rcx, [rbp - 176]
	mov edx, 2
	mov edi, 2
	call call_drawing_native
	test al, al
	sete al
	jne .L2af24
	cmp byte ptr [rbp - 176], 0
	setne byte ptr [rbx]
	jmp .L2af24
.L2af22:
	xor eax, eax
.L2af24:
	add rsp, 152
	pop rbx
	pop r14
	pop r15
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
	int3
	int3
	int3
	int3
	int3
	.size read_pad_through_library, . - read_pad_through_library
.endif

// Stores the game's controller read function.
.ifndef FROM_C_set_pad_read_routine
	.section .text.set_pad_read_routine,"ax",@progbits
	.globl set_pad_read_routine
	.type set_pad_read_routine,@function
set_pad_read_routine:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + input_long_229190], rdi
	pop rbp
	ret
	nop dword ptr [rax]
	.size set_pad_read_routine, . - set_pad_read_routine
.endif

// Calls the game's controller read and clears the buttons the menu consumes.
.ifndef FROM_C_hook_pad_read
	.section .text.hook_pad_read,"ax",@progbits
	.globl hook_pad_read
	.type hook_pad_read,@function
hook_pad_read:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	mov r14d, edi
	call qword ptr [rip + input_long_229190]
	test rbx, rbx
	je .L2b1e3
	test eax, eax
	jne .L2b1e3
	movzx ecx, byte ptr [rip + input_byte_2291d8]
	test cl, cl
	je .L2af9b
	cmp dword ptr [rip + input_int_2291d0], r14d
	jne .L2af9b
	lea r15, [rip + input_int_2291d0]
	jmp .L2b05d
.L2af9b:
	movzx edx, byte ptr [rip + input_byte_2291e4]
	test dl, dl
	je .L2afbb
	cmp dword ptr [rip + input_int_2291dc], r14d
	jne .L2afbb
	lea r15, [rip + input_int_2291dc]
	jmp .L2b05d
.L2afbb:
	movzx esi, byte ptr [rip + input_byte_2291f0]
	test sil, sil
	je .L2afdc
	cmp dword ptr [rip + input_int_2291e8], r14d
	jne .L2afdc
	lea r15, [rip + input_int_2291e8]
	jmp .L2b05d
.L2afdc:
	movzx edi, byte ptr [rip + input_byte_2291fc]
	test dil, dil
	je .L2affa
	cmp dword ptr [rip + input_int_2291f4], r14d
	jne .L2affa
	lea r15, [rip + input_int_2291f4]
	jmp .L2b05d
.L2affa:
	test sil, sil
	sete r8b
	test dl, dl
	sete r9b
	test cl, cl
	sete sil
	or sil, r9b
	or sil, r8b
	jne .L2b01e
	test dil, dil
	jne .L2b1e3
.L2b01e:
	test dl, dl
	lea rdx, [rip + input_int_2291dc]
	lea rdi, [rip + input_int_2291e8]
	cmove rdi, rdx
	test cl, cl
	lea rcx, [rip + input_int_2291d0]
	cmovne rcx, rdi
	lea r15, [rip + input_int_2291f4]
	test sil, sil
	cmovne r15, rcx
	mov dword ptr [r15], r14d
	mov dword ptr [r15 + 4], 0
	mov byte ptr [r15 + 8], 1
.L2b05d:
	xor edx, edx
	lea rsi, [rip + input_byte_2291a0]
	xor ecx, ecx
	jmp .L2b07a
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L2b070:
	add rdx, 2
	cmp rdx, 16
	je .L2b0a9
.L2b07a:
	movzx edi, byte ptr [rdx + rsi]
	test dil, dil
	je .L2b08d
	bts ecx, edx
	dec dil
	mov byte ptr [rdx + rsi], dil
.L2b08d:
	movzx edi, byte ptr [rdx + rsi + 1]
	test dil, dil
	je .L2b070
	lea r8d, [rdx + 1]
	bts ecx, r8d
	dec dil
	mov byte ptr [rdx + rsi + 1], dil
	jmp .L2b070
.L2b0a9:
	mov r14d, dword ptr [r15 + 4]
	xor edx, edx
	lea rsi, [rip + input_byte_2291b0]
	xor r12d, r12d
	jmp .L2b0ca
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L2b0c0:
	add rdx, 2
	cmp rdx, 16
	je .L2b0fa
.L2b0ca:
	movzx edi, byte ptr [rdx + rsi]
	test dil, dil
	je .L2b0de
	bts r12d, edx
	dec dil
	mov byte ptr [rdx + rsi], dil
.L2b0de:
	movzx edi, byte ptr [rdx + rsi + 1]
	test dil, dil
	je .L2b0c0
	lea r8d, [rdx + 1]
	bts r12d, r8d
	dec dil
	mov byte ptr [rdx + rsi + 1], dil
	jmp .L2b0c0
.L2b0fa:
	or r14d, ecx
	mov ecx, r12d
	or ecx, r14d
	je .L2b1e3
	mov r13d, eax
	lea rdi, [rbp - 44]
	mov edx, 4
	mov rsi, rbx
	call memcpy_import
	cmp byte ptr [rbx + 76], 0
	mov eax, dword ptr [rbp - 44]
	je .L2b147
	mov ecx, eax
	and ecx, 65534
	rol cx, 8
	movzx edx, cx
	mov ecx, eax
	shr ecx, 12
	and ecx, 256
	or ecx, edx
	and ecx, r14d
	jmp .L2b149
.L2b147:
	xor ecx, ecx
.L2b149:
	mov dword ptr [r15 + 4], ecx
	mov ecx, dword ptr [rip + input_int_2291e0]
	or ecx, dword ptr [rip + input_int_2291d4]
	or ecx, dword ptr [rip + input_int_2291ec]
	or ecx, dword ptr [rip + input_int_2291f8]
	mov dword ptr [rip + input_int_2291c0], ecx
	mov ecx, r14d
	and ecx, 65279
	rol cx, 8
	movzx ecx, cx
	mov edx, r14d
	shl edx, 12
	and edx, 1048576
	or edx, ecx
	not edx
	and eax, edx
	mov dword ptr [rbp - 44], eax
	cmp byte ptr [rbx + 76], 0
	je .L2b1bb
	mov ecx, r12d
	and ecx, 65279
	rol cx, 8
	movzx ecx, cx
	shl r12d, 12
	and r12d, 1048576
	or r12d, ecx
	or r12d, eax
	mov dword ptr [rbp - 44], r12d
.L2b1bb:
	lea rsi, [rbp - 44]
	mov edx, 4
	mov rdi, rbx
	call memcpy_import
	test r14b, 1
	je .L2b1d6
	mov byte ptr [rbx + 8], 0
.L2b1d6:
	test r14b, 2
	mov eax, r13d
	je .L2b1e3
	mov byte ptr [rbx + 9], 0
.L2b1e3:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size hook_pad_read, . - hook_pad_read
.endif

// Sets an eight-frame hold on each button selected by the bits.
.ifndef FROM_C_block_keys_for_frames
	.section .text.block_keys_for_frames,"ax",@progbits
	.globl block_keys_for_frames
	.type block_keys_for_frames,@function
block_keys_for_frames:
	push rbp
	mov rbp, rsp
	test dil, 1
	jne .L2b2b2
	test dil, 2
	jne .L2b2c3
.L2b218:
	test dil, 4
	jne .L2b2d4
.L2b222:
	test dil, 8
	jne .L2b2e5
.L2b22c:
	test dil, 16
	jne .L2b2f6
.L2b236:
	test dil, 32
	jne .L2b307
.L2b240:
	test dil, 64
	jne .L2b318
.L2b24a:
	test dil, dil
	js .L2b328
.L2b253:
	test edi, 256
	jne .L2b33b
.L2b25f:
	test edi, 512
	jne .L2b34e
.L2b26b:
	test edi, 1024
	jne .L2b361
.L2b277:
	test edi, 2048
	jne .L2b374
.L2b283:
	test edi, 4096
	jne .L2b387
.L2b28f:
	test edi, 8192
	jne .L2b39a
.L2b29b:
	test edi, 16384
	jne .L2b3ad
.L2b2a7:
	test di, di
	js .L2b3bd
.L2b2b0:
	pop rbp
	ret
.L2b2b2:
	mov byte ptr [rip + input_byte_2291a0], 8
	test dil, 2
	je .L2b218
.L2b2c3:
	mov byte ptr [rip + input_byte_2291a1], 8
	test dil, 4
	je .L2b222
.L2b2d4:
	mov byte ptr [rip + input_byte_2291a2], 8
	test dil, 8
	je .L2b22c
.L2b2e5:
	mov byte ptr [rip + input_byte_2291a3], 8
	test dil, 16
	je .L2b236
.L2b2f6:
	mov byte ptr [rip + input_byte_2291a4], 8
	test dil, 32
	je .L2b240
.L2b307:
	mov byte ptr [rip + input_byte_2291a5], 8
	test dil, 64
	je .L2b24a
.L2b318:
	mov byte ptr [rip + input_byte_2291a6], 8
	test dil, dil
	jns .L2b253
.L2b328:
	mov byte ptr [rip + input_byte_2291a7], 8
	test edi, 256
	je .L2b25f
.L2b33b:
	mov byte ptr [rip + input_byte_2291a8], 8
	test edi, 512
	je .L2b26b
.L2b34e:
	mov byte ptr [rip + input_byte_2291a9], 8
	test edi, 1024
	je .L2b277
.L2b361:
	mov byte ptr [rip + input_byte_2291aa], 8
	test edi, 2048
	je .L2b283
.L2b374:
	mov byte ptr [rip + input_byte_2291ab], 8
	test edi, 4096
	je .L2b28f
.L2b387:
	mov byte ptr [rip + input_byte_2291ac], 8
	test edi, 8192
	je .L2b29b
.L2b39a:
	mov byte ptr [rip + input_byte_2291ad], 8
	test edi, 16384
	je .L2b2a7
.L2b3ad:
	mov byte ptr [rip + input_byte_2291ae], 8
	test di, di
	jns .L2b2b0
.L2b3bd:
	mov byte ptr [rip + input_byte_2291af], 8
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size block_keys_for_frames, . - block_keys_for_frames
.endif

// Sets an eight-frame counter for each button of a second set by bits.
.ifndef FROM_C_release_keys_for_frames
	.section .text.release_keys_for_frames,"ax",@progbits
	.globl release_keys_for_frames
	.type release_keys_for_frames,@function
release_keys_for_frames:
	push rbp
	mov rbp, rsp
	test dil, 1
	jne .L2b482
	test dil, 2
	jne .L2b493
.L2b3e8:
	test dil, 4
	jne .L2b4a4
.L2b3f2:
	test dil, 8
	jne .L2b4b5
.L2b3fc:
	test dil, 16
	jne .L2b4c6
.L2b406:
	test dil, 32
	jne .L2b4d7
.L2b410:
	test dil, 64
	jne .L2b4e8
.L2b41a:
	test dil, dil
	js .L2b4f8
.L2b423:
	test edi, 256
	jne .L2b50b
.L2b42f:
	test edi, 512
	jne .L2b51e
.L2b43b:
	test edi, 1024
	jne .L2b531
.L2b447:
	test edi, 2048
	jne .L2b544
.L2b453:
	test edi, 4096
	jne .L2b557
.L2b45f:
	test edi, 8192
	jne .L2b56a
.L2b46b:
	test edi, 16384
	jne .L2b57d
.L2b477:
	test di, di
	js .L2b58d
.L2b480:
	pop rbp
	ret
.L2b482:
	mov byte ptr [rip + input_byte_2291b0], 8
	test dil, 2
	je .L2b3e8
.L2b493:
	mov byte ptr [rip + input_byte_2291b1], 8
	test dil, 4
	je .L2b3f2
.L2b4a4:
	mov byte ptr [rip + input_byte_2291b2], 8
	test dil, 8
	je .L2b3fc
.L2b4b5:
	mov byte ptr [rip + input_byte_2291b3], 8
	test dil, 16
	je .L2b406
.L2b4c6:
	mov byte ptr [rip + input_byte_2291b4], 8
	test dil, 32
	je .L2b410
.L2b4d7:
	mov byte ptr [rip + input_byte_2291b5], 8
	test dil, 64
	je .L2b41a
.L2b4e8:
	mov byte ptr [rip + input_byte_2291b6], 8
	test dil, dil
	jns .L2b423
.L2b4f8:
	mov byte ptr [rip + input_byte_2291b7], 8
	test edi, 256
	je .L2b42f
.L2b50b:
	mov byte ptr [rip + input_byte_2291b8], 8
	test edi, 512
	je .L2b43b
.L2b51e:
	mov byte ptr [rip + input_byte_2291b9], 8
	test edi, 1024
	je .L2b447
.L2b531:
	mov byte ptr [rip + input_byte_2291ba], 8
	test edi, 2048
	je .L2b453
.L2b544:
	mov byte ptr [rip + input_byte_2291bb], 8
	test edi, 4096
	je .L2b45f
.L2b557:
	mov byte ptr [rip + input_byte_2291bc], 8
	test edi, 8192
	je .L2b46b
.L2b56a:
	mov byte ptr [rip + input_byte_2291bd], 8
	test edi, 16384
	je .L2b477
.L2b57d:
	mov byte ptr [rip + input_byte_2291be], 8
	test di, di
	jns .L2b480
.L2b58d:
	mov byte ptr [rip + input_byte_2291bf], 8
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size release_keys_for_frames, . - release_keys_for_frames
.endif

// Returns the stored controller button bits.
.ifndef FROM_C_get_pad_button_bits
	.section .text.get_pad_button_bits,"ax",@progbits
	.globl get_pad_button_bits
	.type get_pad_button_bits,@function
get_pad_button_bits:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + input_int_2291c0]
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size get_pad_button_bits, . - get_pad_button_bits
.endif

// Clears the read function and button bits.
.ifndef FROM_C_reset_pad_read_hook
	.section .text.reset_pad_read_hook,"ax",@progbits
	.globl reset_pad_read_hook
	.type reset_pad_read_hook,@function
reset_pad_read_hook:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + input_long_229190], 0
	lea rdi, [rip + input_byte_2291a0]
	mov edx, 16
	xor esi, esi
	call memset
	lea rdi, [rip + input_byte_2291b0]
	mov edx, 16
	xor esi, esi
	call memset
	lea rdi, [rip + input_int_2291d0]
	mov edx, 48
	xor esi, esi
	call memset
	mov dword ptr [rip + input_int_2291c0], 0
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
	int3
	int3
	int3
	.size reset_pad_read_hook, . - reset_pad_read_hook
.endif

// Returns the 24-byte table entry of a controller button.
.ifndef FROM_C_get_button_map_entry
	.section .text.get_button_map_entry,"ax",@progbits
	.globl get_button_map_entry
	.type get_button_map_entry,@function
get_button_map_entry:
	push rbp
	mov rbp, rsp
	movsxd rax, edi
	lea rax, [rax + 2*rax]
	lea rcx, [rip + data_1be3c0]
	lea rax, [rcx + 8*rax]
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_button_map_entry, . - get_button_map_entry
.endif

// Maps a virtual key to a controller button number.
.ifndef FROM_C_map_key_to_button_index
	.section .text.map_key_to_button_index,"ax",@progbits
	.globl map_key_to_button_index
	.type map_key_to_button_index,@function
map_key_to_button_index:
	push rbp
	mov rbp, rsp
	lea eax, [rdi - 36]
	cmp eax, 87
	ja .L2d4ad
	lea rcx, [rip + jpt_2D47A]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov eax, 13
	pop rbp
	ret
	mov eax, 10
	pop rbp
	ret
	mov eax, 7
	pop rbp
	ret
	mov eax, 9
	pop rbp
	ret
	mov eax, 14
	pop rbp
	ret
	mov eax, 2
	pop rbp
	ret
	mov eax, 8
	pop rbp
	ret
.L2d4ad:
	pop rbp
	jmp find_slot_of_key
	mov eax, 12
	pop rbp
	ret
	mov eax, 3
	pop rbp
	ret
	mov eax, 4
	pop rbp
	ret
	mov eax, 11
	pop rbp
	ret
	xor eax, eax
	pop rbp
	ret
	mov eax, 1
	pop rbp
	ret
	mov eax, 6
	pop rbp
	ret
	mov eax, 5
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size map_key_to_button_index, . - map_key_to_button_index
.endif

// Tracks a modifier button with others and returns the combined bits.
.ifndef FROM_C_update_menu_modifier_combo
	.section .text.update_menu_modifier_combo,"ax",@progbits
	.globl update_menu_modifier_combo
	.type update_menu_modifier_combo,@function
update_menu_modifier_combo:
	push rbp
	mov rbp, rsp
	cmp byte ptr [rip + input_byte_22b330], 0
	je .L2d67b
.L2d501:
	mov eax, dword ptr [rip + input_int_22b334]
	not eax
	and eax, edi
	mov ecx, dword ptr [rip + input_int_22b338]
	mov dword ptr [rip + input_int_22b334], edi
	test eax, 256
	jne .L2d547
	movzx edx, byte ptr [rip + input_byte_22b33c]
	mov r8d, edi
	and r8d, 256
	jne .L2d536
	test dl, 1
	jne .L2d567
.L2d536:
	test dl, 1
	jne .L2d595
	xor esi, esi
	mov eax, ecx
	xor r9d, r9d
	jmp .L2d60f
.L2d547:
	mov byte ptr [rip + input_byte_22b33c], 1
	mov byte ptr [rip + input_byte_22b33d], 0
	mov dword ptr [rip + input_int_22b340], esi
	mov r8d, edi
	and r8d, 256
	jne .L2d595
.L2d567:
	mov byte ptr [rip + input_byte_22b33c], 0
	movzx eax, byte ptr [rip + input_byte_22b33d]
	sub esi, dword ptr [rip + input_int_22b340]
	cmp esi, 900
	setb dl
	not al
	and al, dl
	movzx r9d, al
	xor r8d, r8d
	mov eax, ecx
	xor esi, esi
	jmp .L2d60f
.L2d595:
	and eax, dword ptr [rip + input_int_22b32c]
	movzx edx, ax
	shr edx, 12
	mov r9d, eax
	and r9d, 240
	or r9d, edx
	mov edx, eax
	and edx, 12
	shl edx, 6
	or edx, r9d
	mov r9d, eax
	and r9d, 3
	shl r9d, 10
	or r9d, edx
	mov edx, eax
	and edx, 3584
	lea r9d, [r9 + 8*rdx]
	shl r9d, 16
	test eax, eax
	je .L2d5e6
	mov byte ptr [rip + input_byte_22b33d], 1
	xor edx, edx
	jmp .L2d5f0
.L2d5e6:
	movzx edx, byte ptr [rip + input_byte_22b33d]
	xor dl, 1
.L2d5f0:
	or eax, ecx
	sub esi, dword ptr [rip + input_int_22b340]
	cmp esi, 900
	setae sil
	and sil, dl
	movzx edx, sil
	or r9, rdx
	mov sil, 1
.L2d60f:
	not edi
	and ecx, edi
	movzx edx, cx
	shr edx, 12
	mov r10d, ecx
	and r10d, 240
	or r10d, edx
	mov edx, ecx
	and edx, 12
	shl edx, 6
	or edx, r10d
	mov r10d, ecx
	and r10d, 3
	shl r10d, 10
	or r10d, edx
	mov edx, ecx
	and edx, 3584
	lea edx, [r10 + 8*rdx]
	shl rdx, 32
	or rdx, r9
	xor ecx, eax
	and edi, dword ptr [rip + input_int_22b32c]
	xor eax, eax
	test sil, sil
	cmovne eax, edi
	mov dword ptr [rip + input_int_22b338], ecx
	or eax, ecx
	or eax, 256
	or ecx, r8d
	shl rcx, 32
	or rax, rcx
	pop rbp
	ret
.L2d67b:
	mov dword ptr [rip + input_int_22b32c], 65279
	mov byte ptr [rip + input_byte_22b330], 1
	jmp .L2d501
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size update_menu_modifier_combo, . - update_menu_modifier_combo
.endif

// Returns the collected combination bits rearranged and resets them.
.ifndef FROM_C_take_combo_button_bits
	.section .text.take_combo_button_bits,"ax",@progbits
	.globl take_combo_button_bits
	.type take_combo_button_bits,@function
take_combo_button_bits:
	push rbp
	mov rbp, rsp
	movzx eax, word ptr [rip + input_int_22b338]
	mov ecx, eax
	shr ecx, 12
	mov edx, eax
	and edx, 240
	or edx, ecx
	mov ecx, eax
	and ecx, 12
	shl ecx, 6
	or ecx, edx
	mov edx, eax
	and edx, 3
	shl edx, 10
	or edx, ecx
	and eax, 3584
	lea eax, [rdx + 8*rax]
	mov dword ptr [rip + input_int_22b334], edi
	mov dword ptr [rip + input_int_22b338], 0
	mov byte ptr [rip + input_byte_22b33d], 0
	mov byte ptr [rip + input_byte_22b33c], 0
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size take_combo_button_bits, . - take_combo_button_bits
.endif

// Unsure: forwards two arguments and returns a flag.
.ifndef FROM_C_forward_pair_flag_2c1d0
	.section .text.forward_pair_flag_2c1d0,"ax",@progbits
	.globl forward_pair_flag_2c1d0
	.type forward_pair_flag_2c1d0,@function
forward_pair_flag_2c1d0:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp begin_game_map_overlay
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_pair_flag_2c1d0, . - forward_pair_flag_2c1d0
.endif

// Unsure: forwards to a routine with no arguments.
.ifndef FROM_C_forward_to_query_2c3e0
	.section .text.forward_to_query_2c3e0,"ax",@progbits
	.globl forward_to_query_2c3e0
	.type forward_to_query_2c3e0,@function
forward_to_query_2c3e0:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp restore_game_overlay_textures
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_to_query_2c3e0, . - forward_to_query_2c3e0
.endif

// Unsure: forwards four arguments to a routine.
.ifndef FROM_C_forward_four_to_2c6f0
	.section .text.forward_four_to_2c6f0,"ax",@progbits
	.globl forward_four_to_2c6f0
	.type forward_four_to_2c6f0,@function
forward_four_to_2c6f0:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp mark_overlay_dirty_rectangle
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_four_to_2c6f0, . - forward_four_to_2c6f0
.endif

// Unsure: forwards to a routine and returns a flag.
.ifndef FROM_C_forward_flag_query_2c800
	.section .text.forward_flag_query_2c800,"ax",@progbits
	.globl forward_flag_query_2c800
	.type forward_flag_query_2c800,@function
forward_flag_query_2c800:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp is_overlay_texture_clean
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size forward_flag_query_2c800, . - forward_flag_query_2c800
.endif

// Prepares the game's pad action fields and records the changed ranges.
.ifndef FROM_C_init_pad_action_patches
	.section .text.init_pad_action_patches,"ax",@progbits
	.globl init_pad_action_patches
	.type init_pad_action_patches,@function
init_pad_action_patches:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov qword ptr [rip + input_long_2aa218], rdi
	mov byte ptr [rip + input_byte_2aa220], 0
	lea rdi, [rip + input_byte_2aa220]
	call read_game_name_flag
	mov rax, qword ptr [rip + input_long_2aa218]
	mov cl, byte ptr [rip + input_byte_2aa220]
	mov byte ptr [rax + 165940792], cl
	lea rdi, [rbp - 4]
	call get_game_name_count
	test rax, rax
	je .L58d49
	cmp dword ptr [rbp - 4], 858
	jne .L58d49
	mov edi, 102306368
	add rdi, qword ptr [rip + input_long_2aa218]
	mov edx, 3432
	mov rsi, rax
	call memcpy_import
	mov edi, 102306368
	mov esi, 3432
	call add_patched_game_range
	jmp .L58d57
.L58d49:
	lea rdi, [rip + aNoListOfThePad]
	xor eax, eax
	call write_log_line_cc1cc
.L58d57:
	call update_pad_actions_if_ready
	mov edi, 165940792
	mov esi, 1
	call add_patched_game_range
	mov edi, 129849920
	mov esi, 12
	call add_patched_game_range
	mov edi, 65617664
	mov esi, 72
	call add_patched_game_range
	add rsp, 16
	pop rbp
	ret
	.size init_pad_action_patches, . - init_pad_action_patches
.endif

// Runs the pad action update only when set up.
.ifndef FROM_C_update_pad_actions_if_ready
	.section .text.update_pad_actions_if_ready,"ax",@progbits
	.globl update_pad_actions_if_ready
	.type update_pad_actions_if_ready,@function
update_pad_actions_if_ready:
	cmp qword ptr [rip + input_long_2aa218], 0
	je inside_58ecd
	.size update_pad_actions_if_ready, . - update_pad_actions_if_ready
.endif

// Each turn copies the pad's state into the game's action fields for mods.
.ifndef FROM_C_update_pad_actions
	.section .text.update_pad_actions,"ax",@progbits
	.globl update_pad_actions
	.type update_pad_actions,@function
update_pad_actions:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	lea rdi, [rbp - 48]
	call read_game_name_flag
	test al, al
	je .L58e11
	mov rax, qword ptr [rip + input_long_2aa218]
	mov bl, byte ptr [rax + 165940792]
	cmp bl, byte ptr [rip + input_byte_2aa220]
	jne .L58dd0
	add rax, 165940792
	jmp .L58e06
.L58dd0:
	movabs rdi, 4010075311583503689
	call begin_native_call
	xor edi, edi
	test bl, bl
	setne dil
	call push_native_argument
	call finish_native_call
	lea rdi, [rbp - 48]
	call read_game_name_flag
	mov eax, 165940792
	add rax, qword ptr [rip + input_long_2aa218]
.L58e06:
	mov cl, byte ptr [rbp - 48]
	mov byte ptr [rax], cl
	mov byte ptr [rip + input_byte_2aa220], cl
.L58e11:
	xorps xmm0, xmm0
	lea rbx, [rbp - 48]
	movaps xmmword ptr [rbx], xmm0
	mov rdi, rbx
	call read_game_array_header
	mov rax, qword ptr [rip + input_long_2aa218]
	mov rcx, qword ptr [rbx]
	mov qword ptr [rax + 129849920], rcx
	mov rax, qword ptr [rip + input_long_2aa218]
	movzx ecx, word ptr [rbx + 8]
	mov word ptr [rax + 129849928], cx
	mov rax, qword ptr [rip + input_long_2aa218]
	movzx ecx, word ptr [rbx + 10]
	mov word ptr [rax + 129849930], cx
	lea rdi, [rbp - 48]
	call read_game_pool_header
	test al, al
	je .L58eaa
	movups xmm0, xmmword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 32]
	mov edx, dword ptr [rbp - 24]
	mov rsi, qword ptr [rip + input_long_2aa218]
	movups xmmword ptr [rsi + 65617680], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [rsi + 65617696], xmm0
	mov qword ptr [rsi + 65617712], 0
	mov qword ptr [rsi + 65617720], rcx
	mov dword ptr [rsi + 65617728], edx
	mov dword ptr [rsi + 65617732], 0
.L58eaa:
	mov rcx, qword ptr [rip + input_long_2aa218]
	lea rdx, [rcx + 65617680]
	xor esi, esi
	test al, al
	cmovne rsi, rdx
	mov qword ptr [rcx + 65617664], rsi
	add rsp, 40
	pop rbx
	pop rbp
	.globl inside_58ecd
inside_58ecd:
	ret
	.size update_pad_actions, . - update_pad_actions
.endif

// Gives a repeated press while a direction is held.
.ifndef FROM_C_repeat_held_direction_keys
	.section .text.repeat_held_direction_keys,"ax",@progbits
	.globl repeat_held_direction_keys
	.type repeat_held_direction_keys,@function
repeat_held_direction_keys:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edx
	mov r15d, esi
	mov r14, rdi
	and r15d, 61440
	call get_game_tick_time
	cmp r15d, dword ptr [r14]
	jne .L6492e
	xor ebx, ebx
	test r15d, r15d
	je .L64940
	cmp eax, dword ptr [r14 + 4]
	js .L64940
	add eax, 70
	mov dword ptr [r14 + 4], eax
	mov ebx, r15d
	jmp .L64940
.L6492e:
	mov dword ptr [r14], r15d
	add eax, 350
	mov dword ptr [r14 + 4], eax
	and ebx, 61440
.L64940:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size repeat_held_direction_keys, . - repeat_held_direction_keys
.endif

// True if any mod holds the input.
.ifndef FROM_C_is_input_captured
	.section .text.is_input_captured,"ax",@progbits
	.globl is_input_captured
	.type is_input_captured,@function
is_input_captured:
	push rbp
	mov rbp, rsp
	cmp dword ptr [rip + input_int_3700a4], 0
	setg al
	pop rbp
	ret
	.size is_input_captured, . - is_input_captured
.endif

// Returns false when nothing holds input, else checks the owner.
.ifndef FROM_C_check_input_held_elsewhere
	.section .text.check_input_held_elsewhere,"ax",@progbits
	.globl check_input_held_elsewhere
	.type check_input_held_elsewhere,@function
check_input_held_elsewhere:
	cmp dword ptr [rip + input_int_3700a4], 0
	.byte 0x74,0x64
	.size check_input_held_elsewhere, . - check_input_held_elsewhere
.endif

// Tells whether another module holds the input.
.ifndef FROM_C_is_input_held_by_other
	.section .text.is_input_held_by_other,"ax",@progbits
	.globl is_input_held_by_other
	.type is_input_held_by_other,@function
is_input_held_by_other:
	push rbp
	mov rbp, rsp
	call find_module_by_address
	test rax, rax
	je .L7a6cb
	mov rcx, qword ptr [rax + 16]
	test rcx, rcx
	je .L7a6cb
	movsxd rsi, dword ptr [rip + input_int_3700a4]
	mov rdi, rsi
	shl rdi, 7
	lea rdx, [rip + input_int_3700b0]
	xor eax, eax
	cmp qword ptr [rdi + rdx - 120], rcx
	je .L7a6cd
	test esi, esi
	jle .L7a6cd
	mov esi, esi
	shl rsi, 7
	add rsi, -128
	xor edi, edi
.L7a6b0:
	cmp qword ptr [rdi + rdx + 8], rcx
	sete al
	je .L7a6cd
	lea r8, [rdi + 128]
	cmp rsi, rdi
	mov rdi, r8
	jne .L7a6b0
	jmp .L7a6cd
.L7a6cb:
	xor eax, eax
.L7a6cd:
	pop rbp
	ret
	.globl inside_7a6cf
inside_7a6cf:
	xor eax, eax
	ret
	.size is_input_held_by_other, . - is_input_held_by_other
.endif

// Passes a value of the top input layer to the pad code.
.ifndef FROM_C_apply_top_layer_cursor
	.section .text.apply_top_layer_cursor,"ax",@progbits
	.globl apply_top_layer_cursor
	.type apply_top_layer_cursor,@function
apply_top_layer_cursor:
	push rbp
	mov rbp, rsp
	movsxd rax, dword ptr [rip + input_int_3700a4]
	test rax, rax
	je .L7a6fb
	shl rax, 7
	lea rcx, [rip + input_int_3700b0]
	mov edi, dword ptr [rax + rcx - 112]
	test edi, edi
	je .L7a6fb
	pop rbp
	jmp export_block_game_input
.L7a6fb:
	pop rbp
	ret
	int3
	lea rax, [rip + add_key_handler]
	jmp inside_434d7
	lea rax, [rip + remove_key_handler]
	jmp inside_434d7
	lea rax, [rip + export_block_game_input]
	jmp inside_434d7
	lea rax, [rip + ignore_input_call]
	jmp inside_434d7
	lea rax, [rip + get_key_name_text]
	jmp inside_434d7
	xor eax, eax
	test rcx, rcx
	je inside_7a882
	.size apply_top_layer_cursor, . - apply_top_layer_cursor
.endif

// Fills a record with mouse position, buttons and wheel.
.ifndef FROM_C_get_mouse_state
	.section .text.get_mouse_state,"ax",@progbits
	.globl get_mouse_state
	.type get_mouse_state,@function
get_mouse_state:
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
	mov rbx, rcx
	cmp dword ptr [rcx], 24
	jb .L7a839
	cmp dword ptr [rip + input_int_3721b0], 0
	jne .L7a7b9
	lea rdi, [rip + check_mouse_timeout_start]
	lea rsi, [rip + move_mouse_from_touchpad]
	call forward_pair_to_13c30
.L7a7b9:
	call get_game_tick_time
	or eax, 1
	mov dword ptr [rip + input_int_3721b0], eax
	mov rdi, qword ptr [rbp + 8]
	call check_input_held_elsewhere
	mov r14d, eax
	call is_active_window_shown
	mov ecx, eax
	xor cl, 1
	xorps xmm0, xmm0
	xorps xmm1, xmm1
	test al, al
	jne .L7a7ef
	movss xmm1, dword ptr [rip + input_int_1ebcb8]
.L7a7ef:
	jne .L7a7f9
	movss xmm0, dword ptr [rip + input_int_1ebcbc]
.L7a7f9:
	cmp byte ptr [rip + input_byte_3721b4], 0
	setne al
	and al, cl
	movzx eax, al
	xor edx, edx
	mov r8d, 0
	test r14b, r14b
	jne .L7a822
	mov edx, dword ptr [rip + input_int_3721b8]
	mov r8d, dword ptr [rip + input_int_3721bc]
.L7a822:
	movss dword ptr [rbx + 4], xmm1
	movss dword ptr [rbx + 8], xmm0
	mov dword ptr [rbx + 12], eax
	mov dword ptr [rbx + 16], edx
	mov dword ptr [rbx + 20], r8d
	movzx eax, cl
.L7a839:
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
	.globl inside_7a882
inside_7a882:
	ret
	.size get_mouse_state, . - get_mouse_state
.endif

// Returns the pad state, or nothing while input is held elsewhere.
.ifndef FROM_C_getPadState
	.section .text.getPadState,"ax",@progbits
	.globl getPadState
	.type getPadState,@function
getPadState:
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
	mov rbx, rcx
	test rcx, rcx
	je .L7a900
	call is_on_script_thread
	test al, al
	je .L7a900
	mov rdi, qword ptr [rbp + 8]
	call check_input_held_elsewhere
	test al, al
	je .L7a900
	mov dword ptr [rbx + 8], 0
	mov qword ptr [rbx], 0
	mov eax, 1
	jmp .L7a908
.L7a900:
	mov rdi, rbx
	call export_fill_info_record
.L7a908:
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
	lea rax, [rip + return_two_constant]
	jmp inside_434d7
	lea rax, [rip + register_mod_hotkey]
	jmp inside_434d7
	lea rax, [rip + unregister_mod_hotkey]
	jmp inside_434d7
	lea rax, [rip + get_hotkey_label]
	jmp inside_434d7
	lea rax, [rip + list_hotkeys_text]
	jmp inside_434d7
	lea rax, [rip + push_input_layer]
	jmp inside_434d7
	lea rax, [rip + remove_input_layer]
	jmp inside_434d7
	lea rax, [rip + is_top_input_layer]
	jmp inside_434d7
	lea rax, [rip + get_top_input_layer]
	jmp inside_434d7
	.size getPadState, . - getPadState
.endif

// Stores a key handler in a free slot.
.ifndef FROM_C_add_key_handler
	.section .text.add_key_handler,"ax",@progbits
	.globl add_key_handler
	.type add_key_handler,@function
add_key_handler:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L7a9f0
	xor eax, eax
	lea rcx, [rip + input_data_3720b0]
.L7a9ce:
	cmp qword ptr [rax + rcx], 0
	je .L7a9f2
	add rax, 8
	cmp rax, 256
	jne .L7a9ce
	lea rdi, [rip + aNoRoomForMoreK]
	xor eax, eax
	pop rbp
	jmp write_log_line_cc1cc
.L7a9f0:
	pop rbp
	ret
.L7a9f2:
	mov qword ptr [rax + rcx], rdi
	lea rdi, [rip + dispatch_key_to_mods]
	pop rbp
	jmp export_empty_setter
	.size add_key_handler, . - add_key_handler
.endif

// Calls a mod's key handler on its thread block.
.ifndef FROM_C_dispatch_key_to_mods
	.section .text.dispatch_key_to_mods,"ax",@progbits
	.globl dispatch_key_to_mods
	.type dispatch_key_to_mods,@function
dispatch_key_to_mods:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov dword ptr [rbp - 60], r8d
	mov dword ptr [rbp - 56], ecx
	mov dword ptr [rbp - 52], edx
	mov dword ptr [rbp - 48], esi
	mov r13d, dword ptr [rbp + 16]
	xor esi, esi
	mov dword ptr [rbp - 64], r9d
	test r9d, r9d
	setne sil
	xor edx, edx
	test r13d, r13d
	setne dl
	mov dword ptr [rbp - 44], edi
	call request_plugin_reload
	test al, al
	jne .L7aad2
	xor ebx, ebx
	lea r14, [rip + input_data_3720b0]
	lea r15, [rbp - 68]
.L7aa57:
	mov r12, qword ptr [rbx + r14]
	test r12, r12
	je .L7aac5
	test r13d, r13d
	jne .L7aa71
	mov rdi, r12
	call check_input_held_elsewhere
	test al, al
	jne .L7aac5
.L7aa71:
	mov rdi, r12
	call find_current_caller_mod
	mov rdi, r15
	mov esi, eax
	mov edx, 4
	call enter_mod_context
	call get_main_thread_block
	mov rdi, rax
	call switch_thread_block_start
	test al, al
	je .L7aabd
	mov dword ptr [rsp + 48], r13d
	mov eax, dword ptr [rbp - 64]
	mov dword ptr [rsp + 40], eax
	mov eax, dword ptr [rbp - 60]
	mov dword ptr [rsp + 32], eax
	mov ecx, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 48]
	mov r8d, dword ptr [rbp - 52]
	mov r9d, dword ptr [rbp - 56]
	call r12
.L7aabd:
	mov rdi, r15
	call leave_mod_context
.L7aac5:
	add rbx, 8
	cmp rbx, 256
	jne .L7aa57
.L7aad2:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size dispatch_key_to_mods, . - dispatch_key_to_mods
.endif

// Removes a handler from the list.
.ifndef FROM_C_remove_key_handler
	.section .text.remove_key_handler,"ax",@progbits
	.globl remove_key_handler
	.type remove_key_handler,@function
remove_key_handler:
	push rbp
	mov rbp, rsp
	movq xmm0, rdi
	pshufd xmm0, xmm0, 68
	xor eax, eax
	lea rcx, [rip + input_data_3720b0]
.L7aaf8:
	movdqa xmm1, xmmword ptr [rcx + 8*rax]
	pcmpeqq xmm1, xmm0
	movd edx, xmm1
	test dl, 1
	je .L7ab1b
	lea rdx, [8*rax]
	mov qword ptr [rdx + rcx], 0
.L7ab1b:
	pextrb edx, xmm1, 8
	test dl, 1
	je .L7ab2f
	mov qword ptr [rcx + 8*rax + 8], 0
.L7ab2f:
	add rax, 2
	cmp rax, 32
	jne .L7aaf8
	pop rbp
	ret
	.size remove_key_handler, . - remove_key_handler
.endif

// Does nothing.
.ifndef FROM_C_ignore_input_call
	.section .text.ignore_input_call,"ax",@progbits
	.globl ignore_input_call
	.type ignore_input_call,@function
ignore_input_call:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size ignore_input_call, . - ignore_input_call
.endif

// Returns the name of a virtual key.
.ifndef FROM_C_get_key_name_text
	.section .text.get_key_name_text,"ax",@progbits
	.globl get_key_name_text
	.type get_key_name_text,@function
get_key_name_text:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov ebx, edx
	mov r14, rsi
	cmp edi, 231
	jne .L7ab70
	mov edi, 231
	mov rsi, r14
	mov edx, ebx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp forward_three_argument_query
.L7ab70:
	lea eax, [rdi - 65]
	cmp eax, 25
	ja .L7ab7e
	mov eax, edi
	or al, 32
	jmp .L7ab9a
.L7ab7e:
	cmp edi, 32
	je .L7ab98
	lea eax, [rdi - 48]
	cmp eax, 9
	jbe .L7ab98
	lea eax, [rdi - 96]
	cmp eax, 10
	jae .L7abc6
	lea eax, [rdi - 48]
	jmp .L7ab9a
.L7ab98:
	mov eax, edi
.L7ab9a:
	mov byte ptr [rbp - 18], al
	mov byte ptr [rbp - 17], 0
.L7aba1:
	call forward_to_query_13e30
	test ax, ax
	jns .L7abaf
	mov byte ptr [rbp - 18], 0
.L7abaf:
	lea rdi, [rbp - 18]
	mov rsi, r14
	mov edx, ebx
	call copy_text_to_buffer
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L7abc6:
	xor eax, eax
	lea rcx, [rip + input_data_1867e0]
.L7abcf:
	movzx edx, byte ptr [rax + rcx]
	cmp edx, edi
	je .L7abe9
	add rax, 2
	cmp rax, 32
	jne .L7abcf
	mov word ptr [rbp - 18], 0
	jmp .L7abaf
.L7abe9:
	mov al, byte ptr [rax + rcx + 1]
	mov byte ptr [rbp - 18], al
	mov byte ptr [rbp - 17], 0
	test al, al
	jne .L7aba1
	jmp .L7abaf
	.size get_key_name_text, . - get_key_name_text
.endif

// Returns when the mouse is unused, else checks the timeout.
.ifndef FROM_C_check_mouse_timeout_start
	.section .text.check_mouse_timeout_start,"ax",@progbits
	.globl check_mouse_timeout_start
	.type check_mouse_timeout_start,@function
check_mouse_timeout_start:
	cmp dword ptr [rip + input_int_3721b0], 0
	.byte 0x74,0x1b
	.size check_mouse_timeout_start, . - check_mouse_timeout_start
.endif

// Stops mouse handling after half a second without use.
.ifndef FROM_C_release_idle_mouse
	.section .text.release_idle_mouse,"ax",@progbits
	.globl release_idle_mouse
	.type release_idle_mouse,@function
release_idle_mouse:
	push rbp
	mov rbp, rsp
	call get_game_tick_time
	sub eax, dword ptr [rip + input_int_3721b0]
	cmp eax, 499
	pop rbp
	jbe check_either_of_two_states
	.globl inside_7ac1e
inside_7ac1e:
	xor eax, eax
	ret
	.size release_idle_mouse, . - release_idle_mouse
.endif

// Turns a touch position into cursor movement.
.ifndef FROM_C_move_mouse_from_touchpad
	.section .text.move_mouse_from_touchpad,"ax",@progbits
	.globl move_mouse_from_touchpad
	.type move_mouse_from_touchpad,@function
move_mouse_from_touchpad:
	movsd xmm1, qword ptr [rdi]
	divps xmm1, xmmword ptr [rip + input_block_16ba30]
	movss xmm0, dword ptr [rip + input_int_1ebcb8]
.if GAME_VERSION == 1002
	.byte 0x66,0x0f,0x3a,0x21,0x05,0x7e,0x10,0x17,0x00,0x10
.else
	.byte 0x66,0x0f,0x3a,0x21,0x05,0x6e,0x11,0x17,0x00,0x10
.endif
	addps xmm0, xmm1
	movss xmm3, dword ptr [rip + int_16c594]
	xorps xmm1, xmm1
	movaps xmm2, xmm0
	cmpltps xmm2, xmm1
	unpcklps xmm2, xmm2
	movmskpd eax, xmm2
	xorps xmm1, xmm1
	xorps xmm2, xmm2
	test al, 1
	jne .L7ac6b
	movaps xmm2, xmm3
	minss xmm2, xmm0
.L7ac6b:
	movss dword ptr [rip + input_int_1ebcb8], xmm2
	test al, 2
	.byte 0x75,0x0b
	movshdup xmm0, xmm0
	movaps xmm1, xmm3
	minss xmm1, xmm0
	.size move_mouse_from_touchpad, . - move_mouse_from_touchpad
.endif

// Updates buttons and wheel from the device and reports the cursor.
.ifndef FROM_C_update_mouse_buttons
	.section .text.update_mouse_buttons,"ax",@progbits
	.globl update_mouse_buttons
	.type update_mouse_buttons,@function
update_mouse_buttons:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	movss dword ptr [rip + input_int_1ebcbc], xmm1
	movzx eax, byte ptr [rdi + 12]
	movzx ecx, byte ptr [rdi + 13]
	lea eax, [rax + 2*rcx]
	mov dword ptr [rip + input_int_3721b8], eax
	mov eax, dword ptr [rdi + 8]
	add dword ptr [rip + input_int_3721bc], eax
	cmp byte ptr [rdi + 16], 0
	je .L7accc
.L7acb2:
	xor eax, eax
.L7acb4:
	mov byte ptr [rip + input_byte_3721b4], al
	cmp dword ptr [rip + input_int_1ebcc0], 0
	jns .L7acf9
	test al, al
	jne .L7ace6
	jmp .L7adbf
.L7accc:
	cmp byte ptr [rdi + 14], 0
	je .L7adc5
	mov byte ptr [rip + input_byte_3721b4], 1
	cmp dword ptr [rip + input_int_1ebcc0], 0
	jns .L7acf9
.L7ace6:
	call init_blur_with_allocator
	mov dword ptr [rip + input_int_1ebcc0], eax
	test eax, eax
	js .L7adbf
.L7acf9:
	lea rdi, [rbp - 24]
	xor esi, esi
	mov edx, 4
	call get_cursor_image
	mov al, 1
	cmp byte ptr [rip + input_byte_3721c0], 0
	jne .L7ad39
	mov edi, dword ptr [rip + input_int_1ebcc0]
	mov rsi, qword ptr [rbp - 8]
	mov edx, dword ptr [rbp - 24]
	mov ecx, dword ptr [rbp - 20]
	lea r9, [rip + ignore_cursor_call]
	mov r8d, edx
	call draw_blurred_window
	mov byte ptr [rip + input_byte_3721c0], al
.L7ad39:
	movss xmm0, dword ptr [rip + input_int_1ebcb8]
	movss xmm6, dword ptr [rbp - 16]
	movss xmm5, dword ptr [rbp - 12]
	movss xmm8, dword ptr [rip + int_16c8f8]
	divss xmm6, xmm8
	xorps xmm2, xmm2
	cvtsi2ss xmm2, dword ptr [rbp - 24]
	movss xmm1, dword ptr [rip + input_int_1ebcbc]
	xorps xmm3, xmm3
	cvtsi2ss xmm3, dword ptr [rbp - 20]
	movss xmm7, dword ptr [rip + int_16c76c]
	divss xmm5, xmm7
	cmp byte ptr [rip + input_byte_3721b4], 0
	movss xmm4, dword ptr [rip + int_16c594]
	jne .L7ad91
	xorps xmm4, xmm4
.L7ad91:
	mov edi, dword ptr [rip + input_int_1ebcc0]
	subss xmm0, xmm6
	subss xmm1, xmm5
	divss xmm2, xmm8
	divss xmm3, xmm7
	test al, al
	jne .L7adaf
	xorps xmm4, xmm4
.L7adaf:
	call forward_to_blur_draw
	mov edi, dword ptr [rip + input_int_1ebcc0]
	call ignore_blur_argument
.L7adbf:
	add rsp, 32
	pop rbp
	ret
.L7adc5:
	cmp byte ptr [rip + input_byte_3721b4], 0
	je .L7acb2
	mov al, byte ptr [rdi + 15]
	xor al, 1
	jmp .L7acb4
	.size update_mouse_buttons, . - update_mouse_buttons
.endif

// Does nothing.
.ifndef FROM_C_ignore_cursor_call
	.section .text.ignore_cursor_call,"ax",@progbits
	.globl ignore_cursor_call
	.type ignore_cursor_call,@function
ignore_cursor_call:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size ignore_cursor_call, . - ignore_cursor_call
.endif

// Returns 2.
.ifndef FROM_C_return_two_constant
	.section .text.return_two_constant,"ax",@progbits
	.globl return_two_constant
	.type return_two_constant,@function
return_two_constant:
	push rbp
	mov rbp, rsp
	mov eax, 2
	pop rbp
	ret
	.size return_two_constant, . - return_two_constant
.endif

// Records a mod's key combination with its label.
.ifndef FROM_C_register_mod_hotkey
	.section .text.register_mod_hotkey,"ax",@progbits
	.globl register_mod_hotkey
	.type register_mod_hotkey,@function
register_mod_hotkey:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	xor r12d, r12d
	test rdx, rdx
	je .L7af65
	lea eax, [rcx - 4]
	cmp eax, -3
	jb .L7af65
	mov rbx, r8
	mov r14, rsi
	mov r15, rdi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 48], 0
	mov ecx, ecx
	xor esi, esi
	xor eax, eax
.L7ae32:
	mov edi, dword ptr [rdx + 4*rsi]
	test edi, edi
	je .L7ae9d
	lea r8d, [rdi - 255]
	cmp r8d, 4294967042
	jb .L7af00
	test eax, eax
	jle .L7ae6b
	mov r9d, eax
	xor r8d, r8d
.L7ae57:
	cmp byte ptr [rbp + r8 - 60], dil
	jae .L7ae70
	inc r8
	cmp r9, r8
	jne .L7ae57
	mov r8d, r9d
	jmp .L7ae72
.L7ae6b:
	xor r8d, r8d
	jmp .L7ae72
.L7ae70:
	je .L7ae9d
.L7ae72:
	cmp eax, r8d
	jle .L7ae93
	movsxd r10, eax
	movsxd r9, r8d
.L7ae7d:
	mov r11b, byte ptr [rbp + r10 - 61]
	mov byte ptr [rbp + r10 - 60], r11b
	lea r11, [r10 - 1]
	mov r10, r11
	cmp r11, r9
	jg .L7ae7d
.L7ae93:
	inc eax
	mov r8d, r8d
	mov byte ptr [rbp + r8 - 60], dil
.L7ae9d:
	inc rsi
	cmp rsi, rcx
	jne .L7ae32
	xor r12d, r12d
	test eax, eax
	je .L7af65
	cmp dword ptr [rip + input_int_3721c4], 128
	je .L7af65
	cmp eax, 1
	jne .L7aece
	movzx edi, byte ptr [rbp - 60]
	call forward_to_query_13dc0
.L7aece:
	mov rdi, r15
	call find_module_by_address
	mov r12d, dword ptr [rip + input_int_3721c8]
	inc r12d
	mov dword ptr [rip + input_int_3721c8], r12d
	mov dword ptr [rbp - 64], r12d
	test r14, r14
	je .L7aef6
	cmp byte ptr [r14], 0
	jne .L7af0c
.L7aef6:
	test rax, rax
	je .L7af05
	mov r14, qword ptr [rax]
	jmp .L7af0c
.L7af00:
	xor r12d, r12d
	jmp .L7af65
.L7af05:
	lea r14, [rip + aAPlugin]
.L7af0c:
	mov rdi, r14
	call duplicate_text
	mov qword ptr [rbp - 56], rax
	test rbx, rbx
	je .L7af2d
	cmp byte ptr [rbx], 0
	lea rdi, [rip + aNoLabel]
	cmovne rdi, rbx
	jmp .L7af34
.L7af2d:
	lea rdi, [rip + aNoLabel]
.L7af34:
	call duplicate_text
	mov qword ptr [rbp - 48], rax
	movsxd rcx, dword ptr [rip + input_int_3721c4]
	lea edx, [rcx + 1]
	mov dword ptr [rip + input_int_3721c4], edx
	lea rcx, [rcx + 2*rcx]
	lea rdx, [rip + input_data_3721d0]
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [rdx + 8*rcx], xmm0
	mov qword ptr [rdx + 8*rcx + 16], rax
.L7af65:
	mov eax, r12d
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size register_mod_hotkey, . - register_mod_hotkey
.endif

// Removes a hotkey by id.
.ifndef FROM_C_unregister_mod_hotkey
	.section .text.unregister_mod_hotkey,"ax",@progbits
	.globl unregister_mod_hotkey
	.type unregister_mod_hotkey,@function
unregister_mod_hotkey:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15d, dword ptr [rip + input_int_3721c4]
	test r15d, r15d
	jle .L7afb1
	lea rax, [8*r15]
	lea rax, [rax + 2*rax]
	xor r12d, r12d
	lea rbx, [rip + input_data_3721d0]
.L7afa2:
	cmp dword ptr [r12 + rbx], edi
	je .L7afba
	add r12, 24
	cmp rax, r12
	jne .L7afa2
.L7afb1:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L7afba:
	lea r14, [r12 + rbx]
	add r14, 24
	add rbx, r12
	mov rdi, qword ptr [r14 - 16]
	call free
	mov rdi, qword ptr [r14 - 8]
	call free
	dec r15d
	mov dword ptr [rip + input_int_3721c4], r15d
	movsxd rax, r15d
	shl rax, 3
	lea rdx, [rax + 2*rax]
	sub rdx, r12
	mov rdi, rbx
	mov rsi, r14
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp memmove
	.size unregister_mod_hotkey, . - unregister_mod_hotkey
.endif

// Copies the label of a hotkey and reports conflicts.
.ifndef FROM_C_get_hotkey_label
	.section .text.get_hotkey_label,"ax",@progbits
	.globl get_hotkey_label
	.type get_hotkey_label,@function
get_hotkey_label:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov ebx, edx
	mov r14, rsi
	mov ecx, dword ptr [rip + input_int_3721c4]
	test ecx, ecx
	jle .L7b034
	lea rax, [rip + input_data_3721d0]
.L7b027:
	cmp dword ptr [rax], edi
	je .L7b04d
	add rax, 24
	dec rcx
	jne .L7b027
.L7b034:
	lea rdi, [rip + data_15b0c2]
	mov rsi, r14
	mov edx, ebx
	call copy_text_to_buffer
	mov r15d, 4294967295
	jmp .L7b095
.L7b04d:
	xorps xmm0, xmm0
	lea r12, [rbp - 64]
	movaps xmmword ptr [r12], xmm0
	mov qword ptr [r12 + 16], 0
	mov rdi, rax
	mov rsi, r12
	call count_hotkey_conflicts
	mov r15d, eax
	mov rax, qword ptr [r12]
	test rax, rax
	lea rdi, [rip + data_15b0c2]
	cmovne rdi, rax
	mov rsi, r14
	mov edx, ebx
	call copy_text_to_buffer
	mov rdi, qword ptr [r12]
	call free
.L7b095:
	mov eax, r15d
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_hotkey_label, . - get_hotkey_label
.endif

// Counts other hotkeys using the same keys.
.ifndef FROM_C_count_hotkey_conflicts
	.section .text.count_hotkey_conflicts,"ax",@progbits
	.globl count_hotkey_conflicts
	.type count_hotkey_conflicts,@function
count_hotkey_conflicts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov qword ptr [rbp - 48], rsi
	mov ecx, dword ptr [rip + input_int_3721c4]
	test ecx, ecx
	jle .L7b16a
	mov r14, rdi
	xor r12d, r12d
	lea r13, [rip + input_data_3721e0]
	lea r15, [rip + data_15b0c2]
	xor eax, eax
.L7b0db:
	mov edx, dword ptr [r13 - 16]
	cmp edx, dword ptr [r14]
	je .L7b155
	movzx edx, word ptr [r13 - 12]
	xor dx, word ptr [r14 + 4]
	mov sil, byte ptr [r13 - 10]
	xor sil, byte ptr [r14 + 6]
	movzx esi, sil
	or si, dx
	jne .L7b155
	lea ebx, [rax + 1]
	test eax, eax
	lea rsi, [rip + input_text_1606ec]
	cmove rsi, r15
	mov rdi, qword ptr [rbp - 48]
	call append_text_to_builder
	mov rsi, qword ptr [r13 - 8]
	test rsi, rsi
	cmove rsi, r15
	mov rdi, rax
	call append_text_to_builder
	mov rdi, rax
	lea rsi, [rip + text_168893]
	call append_text_to_builder
	mov rsi, qword ptr [r13]
	test rsi, rsi
	cmove rsi, r15
	mov rdi, rax
	call append_text_to_builder
	mov ecx, dword ptr [rip + input_int_3721c4]
	mov eax, ebx
.L7b155:
	inc r12
	movsxd rdx, ecx
	add r13, 24
	cmp r12, rdx
	jl .L7b0db
	jmp .L7b16c
.L7b16a:
	xor eax, eax
.L7b16c:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size count_hotkey_conflicts, . - count_hotkey_conflicts
.endif

// Writes all hotkeys with key names into a text.
.ifndef FROM_C_list_hotkeys_text
	.section .text.list_hotkeys_text,"ax",@progbits
	.globl list_hotkeys_text
	.type list_hotkeys_text,@function
list_hotkeys_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov dword ptr [rbp - 48], esi
	mov qword ptr [rbp - 56], rdi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	mov qword ptr [rbp - 128], 0
	cmp dword ptr [rip + input_int_3721c4], 0
	jle .L7b379
	lea r15, [rip + input_data_3721d4]
	xor ecx, ecx
	lea rbx, [rip + input_data_3721d0]
.L7b1c5:
	mov qword ptr [rbp - 80], rcx
	lea rax, [rcx + 2*rcx]
	mov qword ptr [rbp - 64], rax
	lea rax, [rbx + 8*rax]
	mov qword ptr [rbp - 72], rax
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	mov qword ptr [rbp - 96], 0
	mov word ptr [rbp - 42], 1
	mov bl, 1
	xor eax, eax
.L7b1f2:
	mov qword ptr [rbp - 88], rax
	mov r12b, byte ptr [rbp + rax - 42]
	mov r13, -3
.L7b202:
	movzx r14d, byte ptr [r15 + r13 + 3]
	test r14d, r14d
	je .L7b28b
	lea eax, [r14 - 16]
	cmp al, 3
	mov eax, r12d
	sbb al, 0
	jne .L7b28b
	mov edi, r14d
	lea rsi, [rbp - 176]
	mov edx, 24
	call format_key_name
	test bl, 1
	lea rsi, [rip + data_15b0c2]
	lea rax, [rip + text_158c61]
	cmove rsi, rax
	lea rdi, [rbp - 144]
	call append_text_to_builder
	cmp r14d, 16
	je .L7b27a
	lea rsi, [rip + aAlt]
	cmp r14d, 18
	je .L7b281
	cmp r14d, 17
	lea rsi, [rbp - 176]
	lea rcx, [rip + aCtrl]
	cmove rsi, rcx
	jmp .L7b281
.L7b27a:
	lea rsi, [rip + aShift]
.L7b281:
	mov rdi, rax
	call append_text_to_builder
	xor ebx, ebx
.L7b28b:
	inc r13
	jne .L7b202
	mov rax, qword ptr [rbp - 88]
	inc rax
	cmp rax, 2
	jne .L7b1f2
	lea r14, [rbp - 144]
	mov rdi, r14
	lea rsi, [rip + text_168893]
	call append_text_to_builder
	lea rbx, [rip + input_data_3721d0]
	mov r13, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbx + 8*r13 + 16]
	test rsi, rsi
	lea r12, [rip + data_15b0c2]
	cmove rsi, r12
	mov rdi, rax
	call append_text_to_builder
	mov rdi, rax
	lea rsi, [rip + input_text_15f037]
	call append_text_to_builder
	mov rsi, qword ptr [rbx + 8*r13 + 8]
	test rsi, rsi
	cmove rsi, r12
	mov rdi, rax
	call append_text_to_builder
	mov rdi, rax
	lea rsi, [rip + text_15dc7c]
	call append_text_to_builder
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rbp - 112]
	call count_hotkey_conflicts
	test eax, eax
	je .L7b346
	mov rdi, r14
	lea rsi, [rip + aAlso]
	call append_text_to_builder
	mov rsi, qword ptr [rbp - 112]
	test rsi, rsi
	cmove rsi, r12
	mov rdi, rax
	call append_text_to_builder
.L7b346:
	mov rdi, r14
	lea rsi, [rip + data_1632a9]
	call append_text_to_builder
	mov rdi, qword ptr [rbp - 112]
	call free
	mov rcx, qword ptr [rbp - 80]
	inc rcx
	movsxd rax, dword ptr [rip + input_int_3721c4]
	add r15, 24
	cmp rcx, rax
	jl .L7b1c5
.L7b379:
	lea rsi, [rip + input_text_1693f1]
	lea rbx, [rbp - 144]
	mov rdi, rbx
	call append_text_to_builder
	mov rax, qword ptr [rbx]
	test rax, rax
	lea rdi, [rip + data_15b0c2]
	cmovne rdi, rax
	mov rsi, qword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 48]
	call copy_text_to_buffer
	mov r14d, eax
	mov rdi, qword ptr [rbx]
	call free
	mov eax, r14d
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size list_hotkeys_text, . - list_hotkeys_text
.endif

// Adds a mod's layer that takes over input.
.ifndef FROM_C_push_input_layer
	.section .text.push_input_layer,"ax",@progbits
	.globl push_input_layer
	.type push_input_layer,@function
push_input_layer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14d, edx
	mov rbx, rsi
	mov r12, rdi
	mov esi, 100
	mov rdi, rbx
	call measure_text_length_limited
	dec rax
	xor r15d, r15d
	cmp rax, 99
	ja .L7b498
	mov eax, dword ptr [rip + input_int_3700a4]
	cmp eax, 64
	je .L7b498
	movsxd rcx, eax
	inc eax
	mov dword ptr [rip + input_int_3700a4], eax
	shl rcx, 7
	lea r13, [rip + input_int_3700b0]
	add r13, rcx
	mov r15d, dword ptr [rip + input_int_372dd0]
	inc r15d
	mov dword ptr [rip + input_int_372dd0], r15d
	mov rdi, r12
	call find_module_by_address
	test rax, rax
	je .L7b44c
	mov rax, qword ptr [rax + 16]
	jmp .L7b44e
.L7b44c:
	xor eax, eax
.L7b44e:
	and r14d, 15
	mov dword ptr [r13], r15d
	mov dword ptr [r13 + 4], 0
	mov qword ptr [r13 + 8], rax
	mov dword ptr [r13 + 16], r14d
	lea rdi, [r13 + 20]
	xorps xmm0, xmm0
	movups xmmword ptr [r13 + 20], xmm0
	movups xmmword ptr [r13 + 36], xmm0
	movups xmmword ptr [r13 + 52], xmm0
	movups xmmword ptr [r13 + 68], xmm0
	movups xmmword ptr [r13 + 84], xmm0
	movups xmmword ptr [r13 + 100], xmm0
	movups xmmword ptr [r13 + 112], xmm0
	mov rsi, rbx
	call copy_string_bounded_import
.L7b498:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size push_input_layer, . - push_input_layer
.endif

// Removes an input layer by id.
.ifndef FROM_C_remove_input_layer
	.section .text.remove_input_layer,"ax",@progbits
	.globl remove_input_layer
	.type remove_input_layer,@function
remove_input_layer:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ecx, dword ptr [rip + input_int_3700a4]
	test ecx, ecx
	jle .L7b4d4
	mov eax, edi
	lea rsi, [rip + input_int_3700b0]
	cmp dword ptr [rip + input_int_3700b0], edi
	jne .L7b4d8
	mov bl, 1
	xor edx, edx
	mov rdi, rsi
	jmp .L7b508
.L7b4d4:
	xor ebx, ebx
	jmp .L7b52d
.L7b4d8:
	mov edx, 1
	lea r8, [rip + input_int_3700b0]
.L7b4e4:
	cmp rcx, rdx
	je .L7b52a
	lea rdi, [r8 + 128]
	inc rdx
	cmp dword ptr [r8 + 128], eax
	mov r8, rdi
	jne .L7b4e4
	dec rdx
	cmp rdx, rcx
	setb bl
.L7b508:
	lea eax, [rdx + 1]
	shl rax, 7
	add rsi, rax
	dec ecx
	mov dword ptr [rip + input_int_3700a4], ecx
	sub ecx, edx
	movsxd rdx, ecx
	shl rdx, 7
	call memmove
	jmp .L7b52d
.L7b52a:
	seta bl
.L7b52d:
	movzx eax, bl
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size remove_input_layer, . - remove_input_layer
.endif

// Tells whether this layer is on top.
.ifndef FROM_C_is_top_input_layer
	.section .text.is_top_input_layer,"ax",@progbits
	.globl is_top_input_layer
	.type is_top_input_layer,@function
is_top_input_layer:
	push rbp
	mov rbp, rsp
	movsxd rcx, dword ptr [rip + input_int_3700a4]
	test rcx, rcx
	je .L7b55d
	shl rcx, 7
	lea rdx, [rip + input_int_3700b0]
	xor eax, eax
	cmp dword ptr [rcx + rdx - 128], edi
	sete al
	jmp .L7b55f
.L7b55d:
	xor eax, eax
.L7b55f:
	pop rbp
	ret
	.size is_top_input_layer, . - is_top_input_layer
.endif

// Copies the name of the top layer and returns its id.
.ifndef FROM_C_get_top_input_layer
	.section .text.get_top_input_layer,"ax",@progbits
	.globl get_top_input_layer
	.type get_top_input_layer,@function
get_top_input_layer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov edx, esi
	mov rsi, rdi
	mov r15d, dword ptr [rip + input_int_3700a4]
	lea eax, [r15 - 1]
	cdqe
	shl rax, 7
	lea r14, [rip + input_int_3700b0]
	add r14, rax
	xor ebx, ebx
	cmp r15d, 1
	mov eax, 0
	cmovae rax, r14
	add rax, 20
	cmp r15d, 1
	lea rdi, [rip + data_15b0c2]
	cmovae rdi, rax
	call copy_text_to_buffer
	cmp r15d, 1
	jb .L7b5bb
	mov ebx, dword ptr [r14]
.L7b5bb:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_top_input_layer, . - get_top_input_layer
.endif

// Looks up inputBlocked and calls it.
.ifndef FROM_C_is_input_blocked
	.section .text.is_input_blocked,"ax",@progbits
	.globl is_input_blocked
	.type is_input_blocked,@function
is_input_blocked:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 192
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
	lea rdi, [rip + aInputblocked]
	call find_script_api_function
	mov ecx, 1
	call rax
	xor ecx, ecx
	test eax, eax
	setne cl
	mov eax, ecx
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
	add rsp, 192
	pop rdi
	pop rsi
	pop rbp
	ret
	.size is_input_blocked, . - is_input_blocked
.endif

// Script function that tells whether a key or pad button is down.
.ifndef FROM_C_keyIsDown
	.section .text.keyIsDown,"ax",@progbits
	.globl keyIsDown
	.type keyIsDown,@function
keyIsDown:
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
	mov r14d, ecx
	lea eax, [r14 - 255]
	xor ebx, ebx
	cmp eax, 4294967042
	jb .L8a21c
	call get_game_tick_time
	sub eax, dword ptr [rip + int_38eba4]
	cmp eax, 500
	ja .L8a21c
	call return_one
	test eax, eax
	je .L8a21c
	mov rdi, qword ptr [rbp + 8]
	call check_input_held_elsewhere
	test al, al
	jne .L8a21c
	lea ebx, [r14 - 195]
	cmp ebx, 15
	ja .L8a211
	call forward_to_query_2a930
	mov ecx, ebx
	lea rdx, [rip + input_text_1a0730]
	test dword ptr [rdx + 4*rcx], eax
	setne al
	jmp .L8a219
.L8a211:
	mov edi, r14d
	call forward_to_query_13de0
.L8a219:
	movzx ebx, al
.L8a21c:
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	lea rax, [rip + holdGamePad]
	jmp inside_434d7
	.size keyIsDown, . - keyIsDown
.endif

// Keeps chosen pad buttons from reaching the game.
.ifndef FROM_C_holdGamePad
	.section .text.holdGamePad,"ax",@progbits
	.globl holdGamePad
	.type holdGamePad,@function
holdGamePad:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor ebx, ebx
	mov eax, 4
	lea rcx, [rip + input_data_1a0770]
.L8a61c:
	mov esi, 0
	test dword ptr [rax + rcx - 4], edx
	je .L8a62a
	mov esi, dword ptr [rax + rcx]
.L8a62a:
	or ebx, esi
	add rax, 8
	cmp rax, 124
	jne .L8a61c
	xor eax, eax
	test edx, 4293921792
	jne .L8a678
	cmp edx, 262144
	jb .L8a666
	cmp byte ptr [rip + input_byte_38eba8], 0
	jne .L8a666
	mov byte ptr [rip + input_byte_38eba8], 1
	lea rdi, [rip + aHoldgamepadThe]
	xor eax, eax
	call write_log_line_cc1cc
.L8a666:
	test ebx, ebx
	je .L8a671
	mov edi, ebx
	call ignore_value_hook
.L8a671:
	xor eax, eax
	test ebx, ebx
	setne al
.L8a678:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size holdGamePad, . - holdGamePad
.endif

// Returns the recently read values of the pad sticks.
.ifndef FROM_C_get_pad_stick_values
	.section .text.get_pad_stick_values,"ax",@progbits
	.globl get_pad_stick_values
	.type get_pad_stick_values,@function
get_pad_stick_values:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	cmp byte ptr [rip + byte_38eba9], 0
	jne .L8a69f
	call is_on_script_thread
	test al, al
	je .L8a69f
	call read_pad_sticks
.L8a69f:
	mov byte ptr [rip + byte_38eba9], 1
	call get_game_tick_time
	sub eax, dword ptr [rip + input_int_38ebac]
	test rbx, rbx
	je .L8a6ca
	mov ecx, 2147483648
	cmp eax, 251
	jae .L8a6c8
	mov ecx, dword ptr [rip + input_int_1eca08]
.L8a6c8:
	mov dword ptr [rbx], ecx
.L8a6ca:
	mov ecx, 2147483648
	cmp eax, 251
	jae .L8a6dc
	mov ecx, dword ptr [rip + input_int_1eca0c]
.L8a6dc:
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_pad_stick_values, . - get_pad_stick_values
.endif

// Reads the controller and stores its stick values.
.ifndef FROM_C_read_pad_sticks
	.section .text.read_pad_sticks,"ax",@progbits
	.globl read_pad_sticks
	.type read_pad_sticks,@function
read_pad_sticks:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	call get_player_person_handle
	mov qword ptr [rbp - 64], rax
	mov rdi, rax
	mov qword ptr [rbp - 56], rdx
	mov rsi, rdx
	call check_entity_exists
	mov r12d, 2147486720
	xor ebx, ebx
	mov r14d, 12
	lea r15, [rip + input_data_1a07f0]
	mov byte ptr [rbp - 41], al
	not al
	mov byte ptr [rbp - 42], al
.L8a72b:
	mov r13, qword ptr [r14 + r15 - 12]
	mov rdi, r13
	call is_native_hash_known
	test eax, eax
	je .L8a7c0
	mov al, byte ptr [r14 + r15]
	test al, al
	setne cl
	test byte ptr [rbp - 42], cl
	jne .L8a7c0
	mov rcx, r15
	mov r15d, ebx
	mov ebx, r12d
	mov r12d, dword ptr [r14 + rcx - 4]
	test al, al
	je .L8a78e
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbp - 96], rax
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 80], 1
	mov qword ptr [rbp - 72], 0
	mov rdi, r13
	lea rsi, [rbp - 96]
	mov edx, 3
	jmp .L8a79f
.L8a78e:
	mov qword ptr [rbp - 96], 0
	mov rdi, r13
	lea rsi, [rbp - 96]
	xor edx, edx
.L8a79f:
	call call_game_native
	xor ecx, ecx
	cmp byte ptr [rax], 0
	je .L8a7ae
	mov ecx, r12d
.L8a7ae:
	or ebx, r12d
	mov r12d, ebx
	mov ebx, r15d
	or ebx, ecx
	lea r15, [rip + input_data_1a07f0]
.L8a7c0:
	add r14, 16
	cmp r14, 124
	jne .L8a72b
	call export_is_phone_open_again
	mov ecx, ebx
	or ebx, 1024
	test eax, eax
	cmove ebx, ecx
	call is_input_captured
	mov ecx, ebx
	or ecx, 2048
	test al, al
	cmove ecx, ebx
	mov eax, ecx
	or eax, 2147483648
	cmp byte ptr [rbp - 41], 0
	cmovne eax, ecx
	mov dword ptr [rip + input_int_1eca0c], eax
	mov dword ptr [rip + input_int_1eca08], r12d
	call get_game_tick_time
	mov dword ptr [rip + input_int_38ebac], eax
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_pad_sticks, . - read_pad_sticks
.endif

// Returns the table of exported key and controller functions.
.ifndef FROM_C_get_keyboard_export_table
	.section .text.get_keyboard_export_table,"ax",@progbits
	.globl get_keyboard_export_table
	.type get_keyboard_export_table,@function
get_keyboard_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + input_pointer_1f32e0]
	pop rbp
	ret
	.size get_keyboard_export_table, . - get_keyboard_export_table
.endif

// Records the current tick and sets a flag.
.ifndef FROM_C_note_input_event_time
	.section .text.note_input_event_time,"ax",@progbits
	.globl note_input_event_time
	.type note_input_event_time,@function
note_input_event_time:
	push rbp
	mov rbp, rsp
	call get_mod_tick_count
	mov dword ptr [rip + input_int_3d82dc], eax
	mov byte ptr [rip + input_byte_3d82e0], 1
	pop rbp
	ret
	.size note_input_event_time, . - note_input_event_time
.endif

// Tells whether the recorded event is set and recent.
.ifndef FROM_C_is_input_event_recent
	.section .text.is_input_event_recent,"ax",@progbits
	.globl is_input_event_recent
	.type is_input_event_recent,@function
is_input_event_recent:
	cmp byte ptr [rip + input_byte_3d82e0], 1
	.byte 0x75,0x19
	.size is_input_event_recent, . - is_input_event_recent
.endif

// Tells whether less than 1000 ticks have passed since the event.
.ifndef FROM_C_check_event_within_second
	.section .text.check_event_within_second,"ax",@progbits
	.globl check_event_within_second
	.type check_event_within_second,@function
check_event_within_second:
	push rbp
	mov rbp, rsp
	call get_mod_tick_count
	sub eax, dword ptr [rip + input_int_3d82dc]
	cmp eax, 1000
	setb al
	pop rbp
	ret
	.globl inside_cbe3b
inside_cbe3b:
	xor eax, eax
	ret
	.size check_event_within_second, . - check_event_within_second
.endif

// Returns the age of the recorded event and clears its flag.
.ifndef FROM_C_take_input_event_age
	.section .text.take_input_event_age,"ax",@progbits
	.globl take_input_event_age
	.type take_input_event_age,@function
take_input_event_age:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov r14b, byte ptr [rip + input_byte_3d82e0]
	call get_mod_tick_count
	sub eax, dword ptr [rip + input_int_3d82dc]
	mov dword ptr [rbx], eax
	mov byte ptr [rip + input_byte_3d82e0], 0
	mov eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	.size take_input_event_age, . - take_input_event_age
.endif

// Returns the state of a key or mouse button, Shift from the pad.
.ifndef FROM_C_GetAsyncKeyState
	.section .text.GetAsyncKeyState,"ax",@progbits
	.globl GetAsyncKeyState
	.type GetAsyncKeyState,@function
GetAsyncKeyState:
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
	mov ebx, ecx
	call throttle_busy_polling_thread
	cmp ebx, 160
	je .Lcbeca
	cmp ebx, 16
	jne .Lcbf1d
.Lcbeca:
	call is_pointer_button_held
	movzx eax, al
	shl eax, 15
.Lcbed5:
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
.Lcbf1d:
	lea eax, [rbx - 1]
	mov edi, ebx
	cmp eax, 1
	ja .Lcbf2e
	call take_mouse_button_state
	jmp .Lcbed5
.Lcbf2e:
	call forward_to_query_13e30
	jmp .Lcbed5
	int3
	.size GetAsyncKeyState, . - GetAsyncKeyState
.endif

// Returns the held state of a key or mouse button, Shift from the pad.
.ifndef FROM_C_GetKeyState
	.section .text.GetKeyState,"ax",@progbits
	.globl GetKeyState
	.type GetKeyState,@function
GetKeyState:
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
	mov ebx, ecx
	call throttle_busy_polling_thread
	cmp ebx, 160
	je .Lcbf94
	cmp ebx, 16
	jne .Lcbfe7
.Lcbf94:
	call is_pointer_button_held
	movzx eax, al
	shl eax, 15
.Lcbf9f:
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
.Lcbfe7:
	lea eax, [rbx - 1]
	mov edi, ebx
	cmp eax, 1
	ja .Lcbff8
	call take_mouse_button_state
	jmp .Lcbf9f
.Lcbff8:
	call forward_to_query_13eb0
	jmp .Lcbf9f
	int3
	lea rax, [rip + deny_access_input_stub]
	jmp inside_434d7
	lea rax, [rip + get_xinput_state]
	jmp inside_434d7
	lea rax, [rip + set_xinput_vibration]
	jmp inside_434d7
	lea rax, [rip + get_xinput_capabilities]
	jmp inside_434d7
	lea rax, [rip + deny_access_window_stub]
	jmp inside_434d7
	lea rax, [rip + return_true_user_stub]
	jmp inside_434d7
	lea rax, [rip + return_true_window_stub]
	jmp inside_434d7
	lea rax, [rip + return_zero_user_stub]
	jmp inside_434d7
	lea rax, [rip + return_zero_window_stub]
	jmp inside_434d7
	lea rax, [rip + return_zero_input_stub]
	jmp inside_434d7
	.size GetKeyState, . - GetKeyState
.endif

// Sets access denied and returns false.
.ifndef FROM_C_deny_access_input_stub
	.section .text.deny_access_input_stub,"ax",@progbits
	.globl deny_access_input_stub
	.type deny_access_input_stub,@function
deny_access_input_stub:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
	pop rbp
	ret
	.size deny_access_input_stub, . - deny_access_input_stub
.endif

// XInputGetState: fills the controller state from the pad and counts changes.
.ifndef FROM_C_get_xinput_state
	.section .text.get_xinput_state,"ax",@progbits
	.globl get_xinput_state
	.type get_xinput_state,@function
get_xinput_state:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rsi
	mov r14d, edi
	call throttle_busy_polling_thread
	mov eax, 1167
	test r14d, r14d
	jne .Lcc14b
	test rbx, rbx
	je .Lcc14b
	lea r14, [rbp - 32]
	mov dword ptr [r14 + 8], 0
	mov qword ptr [r14], 0
	mov rdi, r14
	call export_fill_info_record
	mov rax, qword ptr [r14]
	xor rax, qword ptr [rip + input_data_3d82e8]
	mov ecx, dword ptr [r14 + 8]
	xor ecx, dword ptr [rip + input_data_3d82f0]
	or rcx, rax
	je .Lcc12c
	movzx eax, word ptr [rbp - 32]
	mov ecx, dword ptr [rip + input_data_3d82e8]
	not ecx
	test ecx, eax
	je .Lcc112
	call get_mod_tick_count
	mov dword ptr [rip + input_int_3d82dc], eax
	mov byte ptr [rip + input_byte_3d82e0], 1
.Lcc112:
	mov eax, dword ptr [rbp - 24]
	mov dword ptr [rip + input_data_3d82f0], eax
	mov rax, qword ptr [rbp - 32]
	mov qword ptr [rip + input_data_3d82e8], rax
	inc dword ptr [rip + input_block_3d82e4]
.Lcc12c:
	movups xmm0, xmmword ptr [rip + input_block_3d82e4]
	movups xmmword ptr [rbx], xmm0
	call is_active_window_shown
	test al, al
	je .Lcc149
	mov edi, 4294967295
	call ignore_value_hook
.Lcc149:
	xor eax, eax
.Lcc14b:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_xinput_state, . - get_xinput_state
.endif

// XInputSetState: succeeds for the first controller only.
.ifndef FROM_C_set_xinput_vibration
	.section .text.set_xinput_vibration,"ax",@progbits
	.globl set_xinput_vibration
	.type set_xinput_vibration,@function
set_xinput_vibration:
	push rbp
	mov rbp, rsp
	test edi, edi
	mov eax, 1167
	cmove eax, edi
	pop rbp
	ret
	.size set_xinput_vibration, . - set_xinput_vibration
.endif

// Fills gamepad capabilities for the first controller.
.ifndef FROM_C_get_xinput_capabilities
	.section .text.get_xinput_capabilities,"ax",@progbits
	.globl get_xinput_capabilities
	.type get_xinput_capabilities,@function
get_xinput_capabilities:
	push rbp
	mov rbp, rsp
	mov eax, 1167
	test edi, edi
	jne .Lcc185
	xorps xmm0, xmm0
	movups xmmword ptr [rdx + 2], xmm0
	mov word ptr [rdx + 18], 0
	mov word ptr [rdx], 257
	xor eax, eax
.Lcc185:
	pop rbp
	ret
	.size get_xinput_capabilities, . - get_xinput_capabilities
.endif

// Returns the virtual key and shift state for a narrow character.
.ifndef FROM_C_VkKeyScanA
	.section .text.VkKeyScanA,"ax",@progbits
	.globl VkKeyScanA
	.type VkKeyScanA,@function
VkKeyScanA:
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
	movzx edi, cl
	call scan_character_to_key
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
	.size VkKeyScanA, . - VkKeyScanA
.endif

// Returns the virtual key and shift state for a wide character.
.ifndef FROM_C_VkKeyScanW
	.section .text.VkKeyScanW,"ax",@progbits
	.globl VkKeyScanW
	.type VkKeyScanW,@function
VkKeyScanW:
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
	movzx edi, cx
	call scan_character_to_key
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
	.size VkKeyScanW, . - VkKeyScanW
.endif

// Layout variant of VkKeyScanA.
.ifndef FROM_C_VkKeyScanExA
	.section .text.VkKeyScanExA,"ax",@progbits
	.globl VkKeyScanExA
	.type VkKeyScanExA,@function
VkKeyScanExA:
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
	movzx edi, cl
	call scan_character_to_key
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
	.size VkKeyScanExA, . - VkKeyScanExA
.endif

// Layout variant of VkKeyScanW.
.ifndef FROM_C_VkKeyScanExW
	.section .text.VkKeyScanExW,"ax",@progbits
	.globl VkKeyScanExW
	.type VkKeyScanExW,@function
VkKeyScanExW:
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
	movzx edi, cx
	call scan_character_to_key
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
	lea rax, [rip + map_virtual_key]
	jmp inside_434d7
	lea rax, [rip + map_virtual_key_thunk]
	jmp inside_434d7
	lea rax, [rip + get_key_name_text_ansi]
	jmp inside_434d7
	lea rax, [rip + get_key_name_text_wide]
	jmp inside_434d7
	lea rax, [rip + get_keyboard_state]
	jmp inside_434d7
	lea rax, [rip + translate_key_to_unicode]
	jmp inside_434d7
	.size VkKeyScanExW, . - VkKeyScanExW
.endif

// Table entry that forwards ToUnicodeEx to the common trampoline.
.ifndef FROM_C_ToUnicodeEx
	.section .text.ToUnicodeEx,"ax",@progbits
	.globl ToUnicodeEx
	.type ToUnicodeEx,@function
ToUnicodeEx:
	lea rax, [rip + to_unicode]
	jmp call_function_with_windows_args
	lea rax, [rip + get_keyboard_layout]
	jmp inside_434d7
	lea rax, [rip + deny_keyboard_call]
	jmp inside_434d7
	lea rax, [rip + get_keyboard_layout_name]
	jmp inside_434d7
	lea rax, [rip + fail_with_not_found]
	jmp inside_434d7
	lea rax, [rip + fail_hid_preparsed_data]
	jmp inside_434d7
	lea rax, [rip + report_no_more_devices]
	jmp inside_434d7
	lea rax, [rip + fail_with_invalid_device_handle]
	jmp inside_434d7
	.size ToUnicodeEx, . - ToUnicodeEx
.endif

// Returns false for null, else fills the last input time.
.ifndef FROM_C_get_last_input_info
	.section .text.get_last_input_info,"ax",@progbits
	.globl get_last_input_info
	.type get_last_input_info,@function
get_last_input_info:
	xor eax, eax
	test rdi, rdi
	.byte 0x74,0x21
	.size get_last_input_info, . - get_last_input_info
.endif

// Writes the current tick into a last-input structure.
.ifndef FROM_C_fill_last_input_time
	.section .text.fill_last_input_time,"ax",@progbits
	.globl fill_last_input_time
	.type fill_last_input_time,@function
fill_last_input_time:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	cmp dword ptr [rdi], 8
	jne .Ld3824
	call get_mod_tick_count
	mov dword ptr [rbx + 4], eax
	mov eax, 1
.Ld3824:
	add rsp, 8
	pop rbx
	pop rbp
	.globl inside_d382a
inside_d382a:
	ret
	.size fill_last_input_time, . - fill_last_input_time
.endif

// Maps a character to a virtual key code with shift state.
.ifndef FROM_C_scan_character_to_key
	.section .text.scan_character_to_key,"ax",@progbits
	.globl scan_character_to_key
	.type scan_character_to_key,@function
scan_character_to_key:
	push rbp
	mov rbp, rsp
	lea eax, [rdi - 97]
	cmp eax, 25
	ja .Ld383c
	add edi, -32
	jmp .Ld3863
.Ld383c:
	lea eax, [rdi - 65]
	cmp eax, 25
	ja .Ld384c
	or edi, 256
	jmp .Ld3863
.Ld384c:
	cmp edi, 32
	ja .Ld3867
	mov eax, edi
	movabs rcx, 4429193984
	bt rcx, rax
	jae .Ld3867
.Ld3863:
	mov eax, edi
.Ld3865:
	pop rbp
	ret
.Ld3867:
	xor ecx, ecx
	lea rdx, [rip + a0123456789]
	lea rsi, [rip + input_text_1a06e0]
.Ld3877:
	movzx eax, byte ptr [rcx + rdx]
	cmp eax, edi
	je .Ld3896
	movzx eax, byte ptr [rcx + rsi]
	cmp eax, edi
	je .Ld389a
	inc rcx
	mov ax, 65535
	cmp rcx, 21
	jne .Ld3877
	jmp .Ld3865
.Ld3896:
	xor eax, eax
	jmp .Ld389e
.Ld389a:
	mov ax, 256
.Ld389e:
	lea rdx, [rip + input_data_1bc460]
	movzx ecx, byte ptr [rcx + rdx]
	movzx eax, ax
	or eax, ecx
	jmp .Ld3865
	.size scan_character_to_key, . - scan_character_to_key
.endif

// MapVirtualKey: converts between virtual keys, scan codes and characters.
.ifndef FROM_C_map_virtual_key
	.section .text.map_virtual_key,"ax",@progbits
	.globl map_virtual_key
	.type map_virtual_key,@function
map_virtual_key:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp esi, 4
	je .Ld38c4
	cmp esi, 2
	je .Ld38da
	test esi, esi
	jne .Ld3901
.Ld38c4:
	cmp dil, 16
	je .Ld3941
	movzx eax, dil
	cmp eax, 17
	jne .Ld3948
	mov eax, 162
	jmp .Ld3957
.Ld38da:
	mov ebx, 255
	and edi, ebx
	xor esi, esi
	call convert_key_to_character
	movzx ecx, al
	lea edx, [rcx - 97]
	lea eax, [rcx + 224]
	cmp dl, 26
	cmovae eax, ecx
	and eax, ebx
	jmp .Ld399c
.Ld3901:
	movzx edx, dil
	and edi, 65280
	cmp edi, 57344
	jne .Ld39a3
	or edx, 256
	xor eax, eax
	lea rcx, [rip + input_data_1f4a30]
.Ld3926:
	movzx edi, word ptr [rax + rcx + 2]
	cmp edx, edi
	je .Ld3a01
	add rax, 16
	cmp rax, 1600
	jne .Ld3926
	jmp .Ld3979
.Ld3941:
	mov eax, 160
	jmp .Ld3957
.Ld3948:
	movzx ecx, dil
	cmp ecx, 18
	mov eax, 164
	cmovne eax, ecx
.Ld3957:
	mov ecx, 2
	lea rdx, [rip + input_data_1f4a30]
.Ld3963:
	movzx edi, byte ptr [rcx + rdx - 2]
	cmp eax, edi
	je .Ld397d
	add rcx, 16
	cmp rcx, 1602
	jne .Ld3963
.Ld3979:
	xor eax, eax
	jmp .Ld399c
.Ld397d:
	movzx eax, word ptr [rcx + rdx]
	movzx ecx, al
	mov edx, eax
	shl edx, 23
	sar edx, 31
	and edx, 57344
	xor eax, eax
	cmp esi, 4
	cmove eax, edx
	or eax, ecx
.Ld399c:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Ld39a3:
	mov eax, 2
	lea rcx, [rip + input_data_1f4a30]
.Ld39af:
	movzx edi, word ptr [rax + rcx]
	cmp edx, edi
	je .Ld39e5
	add rax, 16
	cmp rax, 1602
	jne .Ld39af
	or edx, 256
	xor edi, edi
.Ld39cb:
	movzx eax, word ptr [rdi + rcx + 2]
	cmp edx, eax
	je .Ld3a06
	add rdi, 16
	xor eax, eax
	cmp rdi, 1600
	jne .Ld39cb
	jmp .Ld399c
.Ld39e5:
	xor eax, eax
.Ld39e7:
	movzx edi, word ptr [rax + rcx + 2]
	cmp edx, edi
	je .Ld3a01
	add rax, 16
	cmp rax, 1600
	jne .Ld39e7
	jmp .Ld3979
.Ld3a01:
	add rcx, rax
	jmp .Ld3a09
.Ld3a06:
	add rcx, rdi
.Ld3a09:
	mov edx, esi
	and edx, -3
	xor eax, eax
	cmp edx, 1
	jne .Ld399c
	movzx eax, byte ptr [rcx]
	cmp esi, 1
	jne .Ld399c
	lea ecx, [rax + 96]
	cmp cl, 5
	ja .Ld399c
	add eax, 4294967136
	shr eax
	or eax, 16
	jmp .Ld399c
	.size map_virtual_key, . - map_virtual_key
.endif

// Returns the character of a virtual key, shifted or not.
.ifndef FROM_C_convert_key_to_character
	.section .text.convert_key_to_character,"ax",@progbits
	.globl convert_key_to_character
	.type convert_key_to_character,@function
convert_key_to_character:
	lea eax, [rdi - 65]
	cmp eax, 25
	ja .Ld3a52
	mov eax, edi
	or al, 32
	movzx eax, al
	test sil, sil
	cmovne eax, edi
.Ld3a51:
	ret
.Ld3a52:
	lea eax, [rdi - 96]
	cmp eax, 9
	ja .Ld3a60
	add dil, -48
	jmp .Ld3a77
.Ld3a60:
	cmp edi, 32
	ja .Ld3a7a
	mov eax, edi
	movabs rcx, 4429193984
	bt rcx, rax
	jae .Ld3a7a
.Ld3a77:
	mov eax, edi
	ret
.Ld3a7a:
	xor ecx, ecx
	lea rdx, [rip + input_data_1bc460]
.Ld3a83:
	movzx eax, byte ptr [rcx + rdx]
	cmp eax, edi
	.byte 0x74,0x0d
	inc rcx
	xor eax, eax
	cmp rcx, 21
	jne .Ld3a83
	jmp .Ld3a51
	.size convert_key_to_character, . - convert_key_to_character
.endif

// Takes a character from the shifted or plain punctuation table.
.ifndef FROM_C_pick_key_character
	.section .text.pick_key_character,"ax",@progbits
	.globl pick_key_character
	.type pick_key_character,@function
pick_key_character:
	push rbp
	mov rbp, rsp
	lea rax, [rip + input_text_1a06e0]
	lea rdx, [rip + a0123456789]
	test sil, sil
	cmovne rdx, rax
	mov al, byte ptr [rdx + rcx]
	pop rbp
	ret
	.size pick_key_character, . - pick_key_character
.endif

// Passes its arguments on to MapVirtualKey.
.ifndef FROM_C_map_virtual_key_thunk
	.section .text.map_virtual_key_thunk,"ax",@progbits
	.globl map_virtual_key_thunk
	.type map_virtual_key_thunk,@function
map_virtual_key_thunk:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp map_virtual_key
	.size map_virtual_key_thunk, . - map_virtual_key_thunk
.endif

// Writes the narrow name of a key from a table.
.ifndef FROM_C_get_key_name_text_ansi
	.section .text.get_key_name_text_ansi,"ax",@progbits
	.globl get_key_name_text_ansi
	.type get_key_name_text_ansi,@function
get_key_name_text_ansi:
	shr edi, 16
	and edi, 511
	mov ecx, 8
	lea r8, [rip + input_data_1f4a30]
.Ld3ad5:
	movzx eax, word ptr [rcx + r8 - 6]
	cmp edi, eax
	je .Ld3aef
	add rcx, 16
	cmp rcx, 1608
	jne .Ld3ad5
	xor eax, eax
.Ld3aee:
	ret
.Ld3aef:
	xor eax, eax
	test rsi, rsi
	je .Ld3aee
	test edx, edx
	jle .Ld3aee
	.size get_key_name_text_ansi, . - get_key_name_text_ansi
.endif

// Copies a key name into a narrow buffer.
.ifndef FROM_C_copy_key_name_narrow
	.section .text.copy_key_name_narrow,"ax",@progbits
	.globl copy_key_name_narrow
	.type copy_key_name_narrow,@function
copy_key_name_narrow:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rcx + r8]
	mov dil, byte ptr [rcx]
	xor eax, eax
	test dil, dil
	je .Ld3b37
	mov r8d, 0
	cmp edx, 2
	jb .Ld3b3a
	dec edx
	xor r8d, r8d
.Ld3b1c:
	mov byte ptr [rsi + r8], dil
	mov dil, byte ptr [rcx + r8 + 1]
	inc r8
	test dil, dil
	je .Ld3b32
	cmp r8, rdx
	jb .Ld3b1c
.Ld3b32:
	mov eax, r8d
	jmp .Ld3b3a
.Ld3b37:
	xor r8d, r8d
.Ld3b3a:
	mov byte ptr [rsi + r8], 0
	pop rbp
	ret
	.size copy_key_name_narrow, . - copy_key_name_narrow
.endif

// Writes the wide name of a key from a table.
.ifndef FROM_C_get_key_name_text_wide
	.section .text.get_key_name_text_wide,"ax",@progbits
	.globl get_key_name_text_wide
	.type get_key_name_text_wide,@function
get_key_name_text_wide:
	shr edi, 16
	and edi, 511
	mov ecx, 8
	lea r8, [rip + input_data_1f4a30]
.Ld3b56:
	movzx eax, word ptr [rcx + r8 - 6]
	cmp edi, eax
	je .Ld3b70
	add rcx, 16
	cmp rcx, 1608
	jne .Ld3b56
	xor eax, eax
.Ld3b6f:
	ret
.Ld3b70:
	xor eax, eax
	test rsi, rsi
	je .Ld3b6f
	test edx, edx
	jle .Ld3b6f
	.size get_key_name_text_wide, . - get_key_name_text_wide
.endif

// Copies a key name into a wide buffer.
.ifndef FROM_C_copy_key_name_wide
	.section .text.copy_key_name_wide,"ax",@progbits
	.globl copy_key_name_wide
	.type copy_key_name_wide,@function
copy_key_name_wide:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rcx + r8]
	mov dil, byte ptr [rcx]
	xor eax, eax
	test dil, dil
	je .Ld3bbd
	mov r8d, 0
	cmp edx, 2
	jb .Ld3bc0
	dec edx
	xor r8d, r8d
.Ld3b9d:
	movsx eax, dil
	mov word ptr [rsi + 2*r8], ax
	mov dil, byte ptr [rcx + r8 + 1]
	inc r8
	test dil, dil
	je .Ld3bb8
	cmp r8, rdx
	jb .Ld3b9d
.Ld3bb8:
	mov eax, r8d
	jmp .Ld3bc0
.Ld3bbd:
	xor r8d, r8d
.Ld3bc0:
	mov word ptr [rsi + 2*r8], 0
	pop rbp
	ret
	.size copy_key_name_wide, . - copy_key_name_wide
.endif

// Fills the 256 key states.
.ifndef FROM_C_get_keyboard_state
	.section .text.get_keyboard_state,"ax",@progbits
	.globl get_keyboard_state
	.type get_keyboard_state,@function
get_keyboard_state:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	call throttle_busy_polling_thread
	xor r14d, r14d
.Ld3bdb:
	mov edi, r14d
	call forward_to_query_13eb0
	mov ecx, eax
	shr ecx, 8
	and ecx, 128
	and eax, 1
	or eax, ecx
	mov byte ptr [rbx + r14], al
	inc r14
	cmp r14, 256
	jne .Ld3bdb
	mov eax, 1
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_keyboard_state, . - get_keyboard_state
.endif

// Turns a virtual key and key state into a character, honoring shift and caps.
.ifndef FROM_C_translate_key_to_unicode
	.section .text.translate_key_to_unicode,"ax",@progbits
	.globl translate_key_to_unicode
	.type translate_key_to_unicode,@function
translate_key_to_unicode:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, r8d
	mov r14, rcx
	xor ebx, ebx
	mov ecx, 0
	mov eax, 0
	test rdx, rdx
	je .Ld3c4a
	lea eax, [rdi - 65]
	cmp eax, 26
	setb cl
	cmp byte ptr [rdx + 17], 0
	js .Ld3c80
	movzx eax, byte ptr [rdx + 16]
	shr eax, 7
	and cl, byte ptr [rdx + 20]
	movzx ecx, cl
.Ld3c4a:
	xor esi, esi
	cmp eax, ecx
	setne sil
	call convert_key_to_character
	test r15d, r15d
	jle .Ld3c82
	test r14, r14
	je .Ld3c82
	test al, al
	je .Ld3c82
	movsx eax, al
	mov word ptr [r14], ax
	mov ebx, 1
	cmp r15d, 2
	jb .Ld3c82
	mov word ptr [r14 + 2], 0
	jmp .Ld3c82
.Ld3c80:
	xor ebx, ebx
.Ld3c82:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size translate_key_to_unicode, . - translate_key_to_unicode
.endif

// Passes its arguments on to the key translation.
.ifndef FROM_C_to_unicode
	.section .text.to_unicode,"ax",@progbits
	.globl to_unicode
	.type to_unicode,@function
to_unicode:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp translate_key_to_unicode
	.size to_unicode, . - to_unicode
.endif

// Returns the US English keyboard layout handle.
.ifndef FROM_C_get_keyboard_layout
	.section .text.get_keyboard_layout,"ax",@progbits
	.globl get_keyboard_layout
	.type get_keyboard_layout,@function
get_keyboard_layout:
	push rbp
	mov rbp, rsp
	mov eax, 67699721
	pop rbp
	ret
	.size get_keyboard_layout, . - get_keyboard_layout
.endif

// Sets access denied and returns false.
.ifndef FROM_C_deny_keyboard_call
	.section .text.deny_keyboard_call,"ax",@progbits
	.globl deny_keyboard_call
	.type deny_keyboard_call,@function
deny_keyboard_call:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
	pop rbp
	ret
	.size deny_keyboard_call, . - deny_keyboard_call
.endif

// Writes the fixed layout name.
.ifndef FROM_C_get_keyboard_layout_name
	.section .text.get_keyboard_layout_name,"ax",@progbits
	.globl get_keyboard_layout_name
	.type get_keyboard_layout_name,@function
get_keyboard_layout_name:
	push rbp
	mov rbp, rsp
	movaps xmm0, xmmword ptr [rip + input_block_16bd10]
	movups xmmword ptr [rdi], xmm0
	pop rbp
	ret
	.size get_keyboard_layout_name, . - get_keyboard_layout_name
.endif

// Sets error 1168 and returns false.
.ifndef FROM_C_fail_with_not_found
	.section .text.fail_with_not_found,"ax",@progbits
	.globl fail_with_not_found
	.type fail_with_not_found,@function
fail_with_not_found:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1168
	xor eax, eax
	pop rbp
	ret
	.size fail_with_not_found, . - fail_with_not_found
.endif

// Returns the HID invalid preparsed data status.
.ifndef FROM_C_fail_hid_preparsed_data
	.section .text.fail_hid_preparsed_data,"ax",@progbits
	.globl fail_hid_preparsed_data
	.type fail_hid_preparsed_data,@function
fail_hid_preparsed_data:
	push rbp
	mov rbp, rsp
	mov eax, 3222339585
	pop rbp
	ret
	.size fail_hid_preparsed_data, . - fail_hid_preparsed_data
.endif

// Sets error 259 and returns false.
.ifndef FROM_C_report_no_more_devices
	.section .text.report_no_more_devices,"ax",@progbits
	.globl report_no_more_devices
	.type report_no_more_devices,@function
report_no_more_devices:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 259
	xor eax, eax
	pop rbp
	ret
	.size report_no_more_devices, . - report_no_more_devices
.endif

// Sets invalid handle and returns -1.
.ifndef FROM_C_fail_with_invalid_device_handle
	.section .text.fail_with_invalid_device_handle,"ax",@progbits
	.globl fail_with_invalid_device_handle
	.type fail_with_invalid_device_handle,@function
fail_with_invalid_device_handle:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	mov eax, 4294967295
	pop rbp
	ret
	.size fail_with_invalid_device_handle, . - fail_with_invalid_device_handle
.endif

// Unsure: stores a drawn character's screen rectangle and returns whether it is highlighted.
.ifndef FROM_C_record_key_hint_area
	.section .text.record_key_hint_area,"ax",@progbits
	.globl record_key_hint_area
	.type record_key_hint_area,@function
record_key_hint_area:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	movss dword ptr [rbp - 36], xmm2
	movss dword ptr [rbp - 40], xmm1
	movss dword ptr [rbp - 32], xmm0
	mov r14, rdi
	call get_screen_size
	mov rbx, rax
	mov r15, rax
	shr r15, 32
	mov dword ptr [rbp - 28], 0
	movzx eax, byte ptr [r14]
	test al, al
	je .L10d9ea
	mov edx, 1
	jns .L10d9ec
	mov edx, 2
	cmp al, -32
	jb .L10d9ec
	cmp al, -16
	mov edx, 4
	sbb rdx, 0
	jmp .L10d9ec
.L10d9ea:
	xor edx, edx
.L10d9ec:
	lea rdi, [rbp - 28]
	mov rsi, r14
	call memcpy_import
	mov eax, ebx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, rax
	mov eax, r15d
	xorps xmm1, xmm1
	cvtsi2ss xmm1, rax
	mulss xmm0, dword ptr [rbp - 32]
	mov ecx, dword ptr [rbp - 28]
	movss xmm5, dword ptr [rbp - 40]
	mulss xmm5, xmm1
	movss xmm6, dword ptr [rbp - 36]
	mulss xmm6, xmm1
	mov edx, dword ptr [rip + input_int_477d88]
	lea rax, [rip + input_data_477d80]
	movsxd rsi, dword ptr [rax + 4*rdx]
	cmp rsi, 191
	jg .L10da85
	lea edi, [rsi + 1]
	mov dword ptr [rax + 4*rdx], edi
	lea rdi, [rdx + 8*rdx]
	shl rdi, 9
	lea r8, [rip + input_data_477d90]
	add r8, rdi
	lea rsi, [rsi + 2*rsi]
	mov dword ptr [r8 + 8*rsi], ecx
	movss dword ptr [r8 + 8*rsi + 4], xmm0
	movss dword ptr [r8 + 8*rsi + 8], xmm5
	movss dword ptr [r8 + 8*rsi + 12], xmm6
	mov dword ptr [r8 + 8*rsi + 16], 4294967295
	mov byte ptr [r8 + 8*rsi + 20], 0
.L10da85:
	xor esi, esi
	test rdx, rdx
	sete sil
	mov edx, dword ptr [rax + 4*rsi]
	mov al, 1
	test edx, edx
	jle .L10db39
	mulss xmm6, dword ptr [rip + int_16c910]
	lea rsi, [rsi + 8*rsi]
	shl esi, 9
	lea rdi, [rip + input_data_477d90]
	add rdi, rsi
	xor esi, esi
	jmp .L10dacd
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10dac0:
	cmove rsi, rdi
	add rdi, 24
	dec rdx
	je .L10db2d
.L10dacd:
	movss xmm2, dword ptr [rdi + 4]
	movaps xmm1, xmm0
	subss xmm1, xmm2
	movaps xmm3, xmm2
	subss xmm3, xmm0
	cmpltss xmm2, xmm0
	andps xmm1, xmm2
	andnps xmm2, xmm3
	orps xmm2, xmm1
	movss xmm1, dword ptr [rdi + 8]
	movaps xmm3, xmm5
	subss xmm3, xmm1
	movaps xmm4, xmm1
	subss xmm4, xmm5
	cmpltss xmm1, xmm5
	andps xmm3, xmm1
	andnps xmm1, xmm4
	orps xmm1, xmm3
	cmp dword ptr [rdi], ecx
	addss xmm1, xmm2
	setne r8b
	ucomiss xmm6, xmm1
	setb r9b
	or r9b, r8b
	test r9b, r9b
	jne .L10dac0
	movaps xmm6, xmm1
	jmp .L10dac0
.L10db2d:
	test rsi, rsi
	je .L10db39
	cmp byte ptr [rsi + 20], 0
	setne al
.L10db39:
	mov byte ptr [rip + input_byte_47a190], al
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size record_key_hint_area, . - record_key_hint_area
.endif

// Unsure: checks the previous frame's recorded characters to decide on the highlight.
.ifndef FROM_C_is_key_hint_row_selected
	.section .text.is_key_hint_row_selected,"ax",@progbits
	.globl is_key_hint_row_selected
	.type is_key_hint_row_selected,@function
is_key_hint_row_selected:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rsi, rdi
	mov dword ptr [rbp - 4], 0
	movzx eax, byte ptr [rdi]
	test al, al
	je .L10db86
	mov edx, 1
	jns .L10db88
	mov edx, 2
	cmp al, -32
	jb .L10db88
	cmp al, -16
	mov edx, 4
	sbb rdx, 0
	jmp .L10db88
.L10db86:
	xor edx, edx
.L10db88:
	lea rdi, [rbp - 4]
	call memcpy_import
	xor eax, eax
	cmp dword ptr [rip + input_int_477d88], 0
	sete al
	lea rcx, [rip + input_data_477d80]
	mov edi, dword ptr [rcx + 4*rax]
	test edi, edi
	jle .L10dc17
	mov edx, dword ptr [rbp - 4]
	cmp edi, 1
	jne .L10dc1f
	xor r8d, r8d
	xor ecx, ecx
	xor esi, esi
.L10dbba:
	test dil, 1
	je .L10dbfd
	lea rax, [rax + 8*rax]
	mov r9d, eax
	shl r9d, 9
	lea rdi, [rip + input_data_477d90]
	add r9, rdi
	lea r8, [r8 + 2*r8]
	cmp dword ptr [r9 + 8*r8], edx
	jne .L10dbfd
	shl eax, 9
	add rdi, rax
	cmp byte ptr [rdi + 8*r8 + 20], 0
	movzx esi, sil
	mov eax, 1
	cmove esi, eax
	movzx ecx, cl
	cmovne ecx, eax
.L10dbfd:
	test sil, 1
	sete al
	je .L10dc19
	and cl, 1
	je .L10dc19
	cmp byte ptr [rip + input_byte_47a190], 0
	setne al
	jmp .L10dc19
.L10dc17:
	mov al, 1
.L10dc19:
	add rsp, 16
	pop rbp
	ret
.L10dc1f:
	mov r9d, edi
	and r9d, 2147483646
	lea rcx, [rax + 8*rax]
	shl ecx, 9
	lea r10, [rip + input_data_477d90]
	add r10, rcx
	xor r8d, r8d
	mov r11d, 1
	xor ecx, ecx
	xor esi, esi
	jmp .L10dc61
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L10dc50:
	add r8, 2
	add r10, 48
	cmp r9, r8
	je .L10dbba
.L10dc61:
	cmp dword ptr [r10], edx
	jne .L10dc7a
	cmp byte ptr [r10 + 20], 0
	movzx esi, sil
	cmove esi, r11d
	movzx ecx, cl
	cmovne ecx, r11d
.L10dc7a:
	cmp dword ptr [r10 + 24], edx
	jne .L10dc50
	cmp byte ptr [r10 + 44], 0
	movzx esi, sil
	cmove esi, r11d
	movzx ecx, cl
	cmovne ecx, r11d
	jmp .L10dc50
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_key_hint_row_selected, . - is_key_hint_row_selected
.endif

// Unsure: each tick reads the recorded character areas and swaps the two buffers.
.ifndef FROM_C_process_recorded_key_hints
	.section .text.process_recorded_key_hints,"ax",@progbits
	.globl process_recorded_key_hints
	.type process_recorded_key_hints,@function
process_recorded_key_hints:
	mov ecx, dword ptr [rip + input_int_477d88]
	lea rax, [rip + input_data_477d80]
	mov edx, dword ptr [rax + 4*rcx]
	test edx, edx
	jle .L10de79
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea rdi, [rcx + 8*rcx]
	shl rdi, 9
	lea r8, [rip + input_data_477d90]
	lea rsi, [r8 + rdi]
	add rdi, r8
	add rdi, 12
	xor r8d, r8d
	movss xmm0, dword ptr [rip + int_16c900]
	movss xmm1, dword ptr [rip + int_16c648]
	movss xmm2, dword ptr [rip + int_16c78c]
	jmp .L10dd0c
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10dd00:
	inc r8
	cmp r8, rdx
	je .L10de1b
.L10dd0c:
	lea r10, [r8 + 2*r8]
	lea r9, [rsi + 8*r10]
	add r9, 16
	mov dword ptr [rsi + 8*r10 + 16], 4294967295
	mov byte ptr [rsi + 8*r10 + 20], 0
	movss xmm3, dword ptr [rsi + 8*r10 + 4]
	mov r11d, 4294967295
	mov r10, rdi
	xor ebx, ebx
	jmp .L10dd5c
.L10dd3b:
	mov dword ptr [r9], ebx
	mov r11d, ebx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10dd50:
	inc rbx
	add r10, 24
	cmp rdx, rbx
	je .L10dd00
.L10dd5c:
	movss xmm4, dword ptr [r10 - 8]
	ucomiss xmm4, xmm3
	jae .L10dd50
	movss xmm7, dword ptr [r9 - 8]
	movss xmm5, dword ptr [r10 - 4]
	movaps xmm6, xmm5
	subss xmm6, xmm7
	movaps xmm8, xmm7
	subss xmm8, xmm5
	cmpltss xmm7, xmm5
	andps xmm6, xmm7
	andnps xmm7, xmm8
	orps xmm7, xmm6
	movss xmm5, dword ptr [r9 - 4]
	movaps xmm6, xmm5
	mulss xmm6, xmm0
	ucomiss xmm7, xmm6
	ja .L10dd50
	movss xmm7, dword ptr [r10]
	movaps xmm8, xmm5
	subss xmm8, xmm7
	movaps xmm9, xmm5
	cmpltss xmm9, xmm7
	subss xmm7, xmm5
	andps xmm7, xmm9
	andnps xmm9, xmm8
	orps xmm9, xmm7
	ucomiss xmm9, xmm6
	ja .L10dd50
	movaps xmm6, xmm3
	subss xmm6, xmm4
	movaps xmm7, xmm5
	mulss xmm7, xmm1
	ucomiss xmm6, xmm7
	mulss xmm5, xmm2
	ja .L10dd50
	ucomiss xmm5, xmm6
	ja .L10dd50
	test r11d, r11d
	js .L10dd3b
	mov r14d, r11d
	lea r14, [r14 + 2*r14]
	ucomiss xmm4, dword ptr [rsi + 8*r14 + 4]
	ja .L10dd3b
	jmp .L10dd50
.L10de1b:
	xor edi, edi
	pop rbx
	pop r14
	pop rbp
	jmp .L10de36
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10de30:
	inc edi
	cmp edi, edx
	je .L10de79
.L10de36:
	xor r8d, r8d
	mov r9d, edi
	.byte 0x0f,0x1f,0x40,0x00
.L10de40:
	mov r9d, r9d
	lea r9, [r9 + 2*r9]
	mov r9d, dword ptr [rsi + 8*r9 + 16]
	inc r8d
	test r9d, r9d
	jns .L10de40
	cmp r8d, 3
	jb .L10de30
	mov r8d, edi
	nop dword ptr [rax]
.L10de60:
	mov r8d, r8d
	lea r8, [r8 + 2*r8]
	mov byte ptr [rsi + 8*r8 + 20], 1
	mov r8d, dword ptr [rsi + 8*r8 + 16]
	test r8d, r8d
	jns .L10de60
	jmp .L10de30
.L10de79:
	xor edx, edx
	test rcx, rcx
	sete dl
	mov dword ptr [rip + input_int_477d88], edx
	mov dword ptr [rax + 4*rdx], 0
	mov byte ptr [rip + input_byte_47a190], 0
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
	int3
	.size process_recorded_key_hints, . - process_recorded_key_hints
.endif

// Unpacks a packed controller mapping into a structure with defaults.
.ifndef FROM_C_parse_key_mapping_entry
	.section .text.parse_key_mapping_entry,"ax",@progbits
	.globl parse_key_mapping_entry
	.type parse_key_mapping_entry,@function
parse_key_mapping_entry:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	movups xmm0, xmmword ptr [rip + input_data_1bcba8]
	movups xmmword ptr [rdi + 12], xmm0
	movups xmm0, xmmword ptr [rip + input_block_1bcb9c]
	movups xmmword ptr [rdi], xmm0
	test rsi, rsi
	je .L119880
	cmp byte ptr [rsi], 0
	je .L119880
	movzx ecx, byte ptr [rsi + 10]
	movzx edx, byte ptr [rsi + 2]
	movzx edi, byte ptr [rsi + 3]
	shl edi, 8
	or edi, edx
	movzx edx, byte ptr [rsi + 4]
	movzx r8d, byte ptr [rsi + 5]
	shl r8d, 8
	or r8d, edx
	mov byte ptr [rax + 4], cl
	mov dword ptr [rax + 8], edi
	mov dword ptr [rax + 12], r8d
	cmp cl, -1
	je .L119840
	xor ecx, ecx
	cmp byte ptr [rsi], 0
	setne cl
	jmp .L119842
.L119840:
	xor ecx, ecx
.L119842:
	movzx edx, byte ptr [rsi + 20]
	movzx edi, byte ptr [rsi + 12]
	movzx r8d, byte ptr [rsi + 13]
	shl r8d, 8
	or r8d, edi
	movzx edi, byte ptr [rsi + 14]
	movzx r9d, byte ptr [rsi + 15]
	shl r9d, 8
	or r9d, edi
	mov byte ptr [rax + 16], dl
	mov dword ptr [rax + 20], r8d
	mov dword ptr [rax + 24], r9d
	cmp dl, -1
	je .L11987e
	movzx edx, byte ptr [rsi]
	cmp ecx, edx
	adc ecx, 0
.L11987e:
	mov dword ptr [rax], ecx
.L119880:
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size parse_key_mapping_entry, . - parse_key_mapping_entry
.endif

// Returns the flag saying a button combination is latched.
.ifndef FROM_C_get_mapping_capture_flag
	.section .text.get_mapping_capture_flag,"ax",@progbits
	.globl get_mapping_capture_flag
	.type get_mapping_capture_flag,@function
get_mapping_capture_flag:
	push rbp
	mov rbp, rsp
	movzx eax, byte ptr [rip + input_byte_48460c]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_mapping_capture_flag, . - get_mapping_capture_flag
.endif

// Compares the held buttons with the mapping and stores a new combination.
.ifndef FROM_C_latch_controller_combination
	.section .text.latch_controller_combination,"ax",@progbits
	.globl latch_controller_combination
	.type latch_controller_combination,@function
latch_controller_combination:
	mov al, 1
	cmp byte ptr [rip + input_byte_48460c], 0
	jne .L1199bf
	push rbp
	mov rbp, rsp
	movzx r8d, byte ptr [rip + input_byte_1fa2a0]
	movzx edx, byte ptr [rip + input_byte_1fa2ac]
	movzx r9d, byte ptr [rdi + 4]
	xor ecx, ecx
	cmp r9b, -1
	je .L119915
	cmp r8b, r9b
	jne .L1198dd
	lea rcx, [rip + input_byte_1fa2a0]
	jmp .L1198e9
.L1198dd:
	cmp dl, r9b
	jne .L119915
	lea rcx, [rip + input_byte_1fa2ac]
.L1198e9:
	movq xmm0, qword ptr [rdi + 8]
	movq xmm1, qword ptr [rcx + 4]
	psubd xmm0, xmm1
	movdqa xmm1, xmm0
	psrad xmm1, 31
	pxor xmm0, xmm1
	psubd xmm0, xmm1
	pshufd xmm1, xmm0, 85
	paddd xmm1, xmm0
	movd ecx, xmm1
.L119915:
	movzx r9d, byte ptr [rdi + 16]
	cmp r9b, -1
	je .L11996b
	cmp r8b, r9b
	jne .L11992e
	lea rdx, [rip + input_byte_1fa2a0]
	jmp .L11993a
.L11992e:
	cmp dl, r9b
	jne .L11996b
	lea rdx, [rip + input_byte_1fa2ac]
.L11993a:
	movq xmm0, qword ptr [rdi + 20]
	movq xmm1, qword ptr [rdx + 4]
	psubd xmm0, xmm1
	movdqa xmm1, xmm0
	psrad xmm1, 31
	pxor xmm0, xmm1
	psubd xmm0, xmm1
	pshufd xmm1, xmm0, 85
	paddd xmm1, xmm0
	movd edx, xmm1
	cmp edx, ecx
	cmovg ecx, edx
.L11996b:
	mov edx, dword ptr [rdi]
	add ecx, dword ptr [rip + input_int_484610]
	xor r8d, r8d
	test sil, sil
	cmove r8d, ecx
	test edx, edx
	cmove r8d, edx
	mov dword ptr [rip + input_int_484610], r8d
	cmp r8d, 120
	jl .L1199a3
	mov byte ptr [rip + input_byte_48460c], 1
	mov dword ptr [rip + input_int_484610], 0
	jmp .L1199be
.L1199a3:
	movdqu xmm0, xmmword ptr [rdi]
	movdqu xmm1, xmmword ptr [rdi + 12]
	movdqu xmmword ptr [rip + input_data_1fa2a8], xmm1
	movdqu xmmword ptr [rip + input_data_1fa29c], xmm0
	xor eax, eax
.L1199be:
	pop rbp
.L1199bf:
	ret
	.size latch_controller_combination, . - latch_controller_combination
.endif

// Turns controller state into menu key results, with hold and repeat handling.
.ifndef FROM_C_evaluate_controller_combination
	.section .text.evaluate_controller_combination,"ax",@progbits
	.globl evaluate_controller_combination
	.type evaluate_controller_combination,@function
evaluate_controller_combination:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	cmp dword ptr [rdi], 0
	setg al
	movzx r11d, byte ptr [rip + input_byte_1fa2a0]
	movzx r9d, byte ptr [rip + input_byte_1fa2ac]
	movzx ebx, byte ptr [rdi + 4]
	pxor xmm2, xmm2
	xor r10d, r10d
	cmp bl, -1
	je .L119a01
	cmp r11b, bl
	jne .L119a06
	lea r8, [rip + input_byte_1fa2a0]
	jmp .L119a18
.L119a01:
	xor r8d, r8d
	jmp .L119a71
.L119a06:
	mov r8d, 0
	cmp r9b, bl
	jne .L119a71
	lea r8, [rip + input_byte_1fa2ac]
.L119a18:
	movq xmm0, qword ptr [rdi + 8]
	movq xmm1, qword ptr [r8 + 4]
	psubd xmm0, xmm1
	movd r8d, xmm0
	mov r10d, r8d
	neg r10d
	cmovs r10d, r8d
	pshufd xmm1, xmm0, 85
	movd r8d, xmm1
	mov ebx, r8d
	neg ebx
	cmovs ebx, r8d
	xor r14d, r14d
	add ebx, r10d
	sete r14b
	movd xmm1, r14d
	pshufd xmm2, xmm1, 80
	pslld xmm2, 31
	psrad xmm2, 31
	pandn xmm2, xmm0
	mov r10d, 1
.L119a71:
	or al, sil
	movzx ebx, byte ptr [rdi + 16]
	cmp bl, -1
	je .L119b27
	cmp r11b, bl
	jne .L119a8f
	lea r9, [rip + input_byte_1fa2a0]
	jmp .L119a9f
.L119a8f:
	cmp r9b, bl
	jne .L119b27
	lea r9, [rip + input_byte_1fa2ac]
.L119a9f:
	movq xmm0, qword ptr [rdi + 20]
	movq xmm1, qword ptr [r9 + 4]
	psubd xmm0, xmm1
	inc r10d
	pshufd xmm1, xmm0, 85
	movd r9d, xmm1
	add r8d, r9d
	movd r11d, xmm0
	mov ebx, r11d
	neg ebx
	cmovs ebx, r11d
	mov r11d, r9d
	neg r11d
	cmovs r11d, r9d
	add r11d, ebx
	movdqa xmm1, xmm2
	psrad xmm1, 31
	movdqa xmm3, xmm2
	pxor xmm3, xmm1
	psubd xmm3, xmm1
	pshufd xmm1, xmm3, 85
	paddd xmm1, xmm3
	movd r9d, xmm1
	xor ebx, ebx
	cmp r11d, r9d
	seta bl
	movd xmm1, ebx
	pshufd xmm1, xmm1, 80
	pslld xmm1, 31
	psrad xmm1, 31
	pand xmm0, xmm1
	pandn xmm1, xmm2
	por xmm1, xmm0
	movdqa xmm2, xmm1
.L119b27:
	movzx r9d, al
	movdqu xmm0, xmmword ptr [rdi]
	movdqu xmm1, xmmword ptr [rdi + 12]
	movdqu xmmword ptr [rip + input_data_1fa2a8], xmm1
	movdqu xmmword ptr [rip + input_data_1fa29c], xmm0
	mov eax, dword ptr [rip + input_int_484614]
	mov r11d, ecx
	sub r11d, eax
	test eax, eax
	mov eax, 33
	cmove r11d, eax
	cmp r11d, 100
	mov ebx, 100
	cmovl ebx, r11d
	test r11d, r11d
	cmovle ebx, eax
	mov dword ptr [rip + input_int_484614], ecx
	mov r11d, dword ptr [rdi]
	mov eax, esi
	or al, dl
	cmp al, 1
	jne .L119ba7
	test r11d, r11d
	jne .L119ba7
	mov byte ptr [rip + input_byte_1fa270], 1
	pxor xmm0, xmm0
	movdqu xmmword ptr [rip + input_block_1fa271], xmm0
	movdqu xmmword ptr [rip + input_block_1fa281], xmm0
	movdqu xmmword ptr [rip + input_data_1fa28c], xmm0
.L119ba7:
	mov edi, dword ptr [rip + input_int_484618]
	test edi, edi
	jne .L119bdd
	test sil, sil
	je .L119bdd
	movzx eax, dl
	lea edi, [rax + 2*rax]
	inc edi
	mov dword ptr [rip + input_int_484618], edi
	mov dword ptr [rip + input_int_48461c], ecx
	mov dword ptr [rip + input_int_484620], 0
	mov byte ptr [rip + input_byte_484624], 0
	jmp .L119c0d
.L119bdd:
	cmp edi, 3
	jne .L119c0d
	mov eax, dword ptr [rip + input_int_484628]
	lea edx, [rax - 1]
	mov dword ptr [rip + input_int_484628], edx
	cmp eax, 2
	jl .L119cbe
	mov edi, 3
	test sil, sil
	je .L119cca
	jmp .L119cbe
.L119c0d:
	lea eax, [rdi - 1]
	cmp eax, 1
	ja .L119c4b
	cmp r11d, 2
	jl .L119c36
	cmp edi, 1
	sete al
	cmp byte ptr [rip + input_byte_484624], 0
	setne r14b
	or r14b, al
	mov byte ptr [rip + input_byte_484624], r14b
.L119c36:
	test dl, dl
	je .L119c4b
	mov dword ptr [rip + input_int_484618], 4
	mov edi, 4
	jmp .L119cb9
.L119c4b:
	cmp edi, 4
	je .L119cb9
	cmp edi, 2
	je .L119cb9
	cmp edi, 1
	jne .L119cca
	movd eax, xmm2
	mov edx, eax
	neg edx
	cmovs edx, eax
	pshufd xmm0, xmm2, 85
	movd edi, xmm0
	mov eax, edi
	neg eax
	cmovs eax, edi
	add eax, edx
	add eax, dword ptr [rip + input_int_484620]
	mov dword ptr [rip + input_int_484620], eax
	test sil, sil
	je .L119db9
	cmp eax, 40
	jg .L119ca4
	mov eax, ecx
	sub eax, dword ptr [rip + input_int_48461c]
	cmp eax, 300
	jb .L11a40d
.L119ca4:
	mov dword ptr [rip + input_int_484618], 2
	pxor xmm2, xmm2
	mov edi, 2
	jmp .L119cca
.L119cb9:
	test sil, sil
	jne .L119cca
.L119cbe:
	mov dword ptr [rip + input_int_484618], 0
	xor edi, edi
.L119cca:
	shl r9, 48
	mov eax, 4294967176
	cmp r11d, 2
	jge .L119ce8
	mov dword ptr [rip + input_int_48462c], 0
	jmp .L119e4e
.L119ce8:
	test edi, edi
	jne .L119e4e
	test sil, sil
	jne .L119e4e
	mov r14d, dword ptr [rip + input_int_48462c]
	test r10d, r10d
	je .L119d1d
	mov eax, r8d
	cdq
	idiv r10d
	mov edx, eax
	mov eax, 4294967176
	sub r14d, edx
	mov dword ptr [rip + input_int_48462c], r14d
.L119d1d:
	cmp r14d, 60
	jl .L119d87
	movabs rdx, -4294967296
	lea r8d, [r14 - 60]
	mov r15d, 2290649225
	imul r15, r8
	shr r15, 37
	inc r15d
	and r15d, 3
	je .L119ddb
	imul r12d, r15d, 60
	xor r15d, r15d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L119d60:
	lea r13d, [r9 + 120]
	and r9, rdx
	or r9, r13
	add r15d, 60
	cmp r12d, r15d
	jne .L119d60
	sub r14d, r15d
	mov r15d, r14d
	cmp r8d, 180
	jae .L119df0
	jmp .L119e17
.L119d87:
	cmp r14d, -60
	jg .L119e2b
	movabs rdx, -4294967296
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L119da0:
	lea r8d, [r9 + rax]
	and r9, rdx
	or r9, r8
	lea r15d, [r14 + 60]
	cmp r14d, -119
	mov r14d, r15d
	jb .L119da0
	jmp .L119e17
.L119db9:
	mov dword ptr [rip + input_int_484618], 3
	mov dword ptr [rip + input_int_484628], 3
	pxor xmm2, xmm2
	mov edi, 3
	jmp .L119cca
.L119ddb:
	cmp r8d, 180
	jb .L119e17
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L119df0:
	mov r8, r9
	and r8, rdx
	add r9d, 480
	or r9, r8
	lea r15d, [r14 - 240]
	add r14d, 4294966996
	cmp r14d, -120
	mov r14d, r15d
	jb .L119df0
.L119e17:
	mov dword ptr [rip + input_int_48462c], r15d
	movabs rdx, -281470681743361
	and r9, rdx
.L119e2b:
	mov byte ptr [rip + input_byte_1fa270], 1
	pxor xmm2, xmm2
	movdqu xmmword ptr [rip + input_block_1fa271], xmm2
	movdqu xmmword ptr [rip + input_block_1fa281], xmm2
	movdqu xmmword ptr [rip + input_data_1fa28c], xmm2
.L119e4e:
	cmp edi, 1
	je .L119e88
	movzx edx, byte ptr [rip + input_byte_1fa270]
	cmp edi, 2
	jne .L119ee6
	pshufd xmm0, xmm2, 80
	pxor xmm1, xmm1
	pcmpeqd xmm1, xmm0
	movmskpd r8d, xmm1
	xor r8d, 3
	test r8b, 1
	jne .L119ee6
	shr r8b
	jne .L119ee6
	test dl, dl
	je .L119ee6
.L119e88:
	mov byte ptr [rip + input_byte_1fa270], 1
	pxor xmm0, xmm0
	movdqu xmmword ptr [rip + input_block_1fa271], xmm0
	movdqu xmmword ptr [rip + input_block_1fa281], xmm0
	movdqu xmmword ptr [rip + input_data_1fa28c], xmm0
.L119eab:
	and edi, -2
	add rax, 120
	xor ecx, ecx
	cmp byte ptr [rip + input_byte_484624], 0
	cmovne rax, rcx
	setne dl
	cmp edi, 2
	cmovne rax, rcx
	sete cl
	and cl, dl
	movzx ecx, cl
	shl rcx, 40
	or rax, r9
	or rax, rcx
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L119ee6:
	xorps xmm1, xmm1
	cvtsi2ss xmm1, ebx
	test r10d, r10d
	je .L11a0b8
	pxor xmm0, xmm0
	cmp r11d, 2
	jl .L119f09
	test edi, edi
	jne .L119f09
	test sil, sil
	je .L119eab
.L119f09:
	cvtdq2ps xmm2, xmm2
	movaps xmm7, xmmword ptr [rip + input_block_16c130]
	mulps xmm7, xmm2
	movaps xmm6, xmm1
	shufps xmm6, xmm1, 0
	divps xmm7, xmm6
	movaps xmm3, xmm7
	mulps xmm3, xmm7
	shufps xmm3, xmm3, 85
	movaps xmm5, xmm7
	mulss xmm5, xmm7
	addss xmm5, xmm3
	movaps xmm3, xmm5
	maxss xmm3, dword ptr [rip + int_16c594]
	movaps xmm4, xmm5
	divss xmm4, xmm3
	addss xmm4, xmm3
	movss xmm3, dword ptr [rip + int_16c700]
	mulss xmm4, xmm3
	movaps xmm8, xmm5
	divss xmm8, xmm4
	addss xmm8, xmm4
	mulss xmm8, xmm3
	movaps xmm4, xmm5
	divss xmm4, xmm8
	addss xmm4, xmm8
	mulss xmm4, xmm3
	movaps xmm8, xmm5
	divss xmm8, xmm4
	addss xmm8, xmm4
	mulss xmm8, xmm3
	movaps xmm4, xmm5
	divss xmm4, xmm8
	addss xmm4, xmm8
	mulss xmm4, xmm3
	movaps xmm8, xmm5
	divss xmm8, xmm4
	addss xmm8, xmm4
	mulss xmm8, xmm3
	movaps xmm4, xmm5
	divss xmm4, xmm8
	addss xmm4, xmm8
	mulss xmm4, xmm3
	movaps xmm8, xmm5
	divss xmm8, xmm4
	addss xmm8, xmm4
	mulss xmm8, xmm3
	movaps xmm4, xmm5
	divss xmm4, xmm8
	addss xmm4, xmm8
	mulss xmm4, xmm3
	movaps xmm8, xmm5
	divss xmm8, xmm4
	addss xmm8, xmm4
	mulss xmm8, xmm3
	movaps xmm4, xmm5
	divss xmm4, xmm8
	addss xmm4, xmm8
	mulss xmm4, xmm3
	movaps xmm8, xmm5
	divss xmm8, xmm4
	addss xmm8, xmm4
	mulss xmm8, xmm3
	movaps xmm4, xmm5
	divss xmm4, xmm8
	addss xmm4, xmm8
	mulss xmm4, xmm3
	movaps xmm8, xmm5
	divss xmm8, xmm4
	addss xmm8, xmm4
	mulss xmm8, xmm3
	movaps xmm4, xmm5
	divss xmm4, xmm8
	addss xmm4, xmm8
	mulss xmm4, xmm3
	movaps xmm9, xmm5
	divss xmm9, xmm4
	addss xmm9, xmm4
	mulss xmm9, xmm3
	xorps xmm8, xmm8
	cmpltss xmm8, xmm5
	andps xmm8, xmm9
	movaps xmm4, xmm2
	shufps xmm4, xmm2, 85
	test dl, dl
	jne .L11a396
	movss xmm9, dword ptr [rip + input_data_1fa28c]
	ucomiss xmm9, dword ptr [rip + input_int_16c908]
	jbe .L11a396
	mulss xmm9, dword ptr [rip + int_16c6b0]
	ucomiss xmm9, xmm8
	seta dl
	movss dword ptr [rip + input_data_1fa28c], xmm8
	jmp .L11a41d
.L11a0b8:
	test r11d, r11d
	jne .L119e88
	pxor xmm0, xmm0
	test dl, dl
	jne .L119eab
	movss xmm0, dword ptr [rip + input_data_1fa284]
	movss xmm2, dword ptr [rip + input_data_1fa288]
	mulss xmm2, xmm2
	mulss xmm0, xmm0
	addss xmm0, xmm2
	movss xmm3, dword ptr [rip + int_16c594]
	movaps xmm14, xmm0
	movaps xmm12, xmm0
	movaps xmm10, xmm0
	movaps xmm8, xmm0
	movaps xmm4, xmm0
	movaps xmm5, xmm0
	movaps xmm6, xmm0
	movaps xmm7, xmm0
	movaps xmm9, xmm0
	movaps xmm11, xmm0
	movaps xmm13, xmm0
	movaps xmm15, xmm0
	movaps xmm2, xmm0
	maxss xmm2, xmm3
	divss xmm14, xmm2
	addss xmm14, xmm2
	movss xmm2, dword ptr [rip + int_16c700]
	mulss xmm14, xmm2
	divss xmm12, xmm14
	addss xmm12, xmm14
	movaps xmm14, xmm0
	mulss xmm12, xmm2
	divss xmm10, xmm12
	addss xmm10, xmm12
	movaps xmm12, xmm0
	mulss xmm10, xmm2
	divss xmm8, xmm10
	addss xmm8, xmm10
	movaps xmm10, xmm0
	mulss xmm8, xmm2
	divss xmm4, xmm8
	addss xmm4, xmm8
	xorps xmm8, xmm8
	cmpltss xmm8, xmm0
	mulss xmm4, xmm2
	divss xmm5, xmm4
	addss xmm5, xmm4
	mulss xmm5, xmm2
	divss xmm6, xmm5
	addss xmm6, xmm5
	mulss xmm6, xmm2
	divss xmm7, xmm6
	addss xmm7, xmm6
	mulss xmm7, xmm2
	divss xmm9, xmm7
	addss xmm9, xmm7
	mulss xmm9, xmm2
	divss xmm11, xmm9
	addss xmm11, xmm9
	mulss xmm11, xmm2
	divss xmm13, xmm11
	addss xmm13, xmm11
	mulss xmm13, xmm2
	divss xmm15, xmm13
	addss xmm15, xmm13
	mulss xmm15, xmm2
	divss xmm14, xmm15
	addss xmm14, xmm15
	mulss xmm14, xmm2
	divss xmm12, xmm14
	addss xmm12, xmm14
	mulss xmm12, xmm2
	divss xmm10, xmm12
	addss xmm10, xmm12
	mulss xmm10, xmm2
	divss xmm0, xmm10
	addss xmm0, xmm10
	mulss xmm0, xmm2
	xorps xmm4, xmm4
	andps xmm8, xmm0
	mulss xmm8, dword ptr [rip + input_int_16c634]
	addss xmm8, dword ptr [rip + int_16c738]
	mulss xmm8, dword ptr [rip + input_int_16c5c4]
	movss xmm0, dword ptr [rip + int_16c578]
	divss xmm0, xmm8
	addss xmm0, xmm1
	divss xmm1, xmm0
	movsd xmm5, qword ptr [rip + input_data_1fa27c]
	shufps xmm1, xmm1, 0
	movaps xmm0, xmm1
	mulps xmm0, xmm5
	subps xmm5, xmm0
	movlps qword ptr [rip + input_data_1fa27c], xmm5
	movaps xmm1, xmm5
	mulps xmm1, xmm5
	shufps xmm1, xmm1, 85
	mulss xmm5, xmm5
	addss xmm5, xmm1
	movaps xmm1, xmm5
	maxss xmm1, xmm3
	movaps xmm3, xmm5
	divss xmm3, xmm1
	addss xmm3, xmm1
	mulss xmm3, xmm2
	movaps xmm1, xmm5
	divss xmm1, xmm3
	addss xmm1, xmm3
	mulss xmm1, xmm2
	movaps xmm3, xmm5
	divss xmm3, xmm1
	addss xmm3, xmm1
	mulss xmm3, xmm2
	movaps xmm1, xmm5
	divss xmm1, xmm3
	addss xmm1, xmm3
	mulss xmm1, xmm2
	movaps xmm3, xmm5
	divss xmm3, xmm1
	addss xmm3, xmm1
	mulss xmm3, xmm2
	movaps xmm1, xmm5
	divss xmm1, xmm3
	addss xmm1, xmm3
	mulss xmm1, xmm2
	movaps xmm3, xmm5
	divss xmm3, xmm1
	addss xmm3, xmm1
	mulss xmm3, xmm2
	movaps xmm1, xmm5
	divss xmm1, xmm3
	addss xmm1, xmm3
	mulss xmm1, xmm2
	movaps xmm3, xmm5
	divss xmm3, xmm1
	addss xmm3, xmm1
	mulss xmm3, xmm2
	movaps xmm1, xmm5
	divss xmm1, xmm3
	addss xmm1, xmm3
	mulss xmm1, xmm2
	movaps xmm3, xmm5
	divss xmm3, xmm1
	addss xmm3, xmm1
	mulss xmm3, xmm2
	movaps xmm1, xmm5
	divss xmm1, xmm3
	addss xmm1, xmm3
	mulss xmm1, xmm2
	movaps xmm3, xmm5
	divss xmm3, xmm1
	addss xmm3, xmm1
	mulss xmm3, xmm2
	movaps xmm1, xmm5
	divss xmm1, xmm3
	addss xmm1, xmm3
	mulss xmm1, xmm2
	movaps xmm3, xmm5
	divss xmm3, xmm1
	addss xmm3, xmm1
	mulss xmm3, xmm2
	cmpltss xmm4, xmm5
	divss xmm5, xmm3
	addss xmm5, xmm3
	mulss xmm5, xmm2
	andps xmm5, xmm4
	ucomiss xmm2, xmm5
	jbe .L119eab
	jmp .L11a6af
.L11a396:
	movss dword ptr [rip + input_data_1fa28c], xmm8
	test dl, dl
	je .L11a41b
	movsd xmm6, qword ptr [rip + input_data_1fa274]
	addps xmm6, xmm2
	movlps qword ptr [rip + input_data_1fa274], xmm6
	movaps xmm8, xmm6
	shufps xmm8, xmm6, 85
	movss xmm9, dword ptr [rip + int_16c660]
	ucomiss xmm9, xmm8
	ja .L11a3ea
	ucomiss xmm6, dword ptr [rip + int_16c888]
	ja .L11a3ea
	ucomiss xmm9, xmm6
	ja .L11a3ea
	ucomiss xmm8, dword ptr [rip + int_16c888]
	jbe .L119eab
.L11a3ea:
	mov byte ptr [rip + input_byte_1fa270], 0
	movlps qword ptr [rip + input_data_1fa284], xmm7
	mov qword ptr [rip + input_data_1fa290], 0
	mov dword ptr [rip + input_int_1fa298], ecx
	xor edx, edx
	jmp .L11a464
.L11a40d:
	pxor xmm2, xmm2
	mov edi, 1
	jmp .L119cca
.L11a41b:
	xor edx, edx
.L11a41d:
	movss xmm0, dword ptr [rip + input_int_16c934]
	addss xmm0, xmm1
	movsd xmm5, qword ptr [rip + input_data_1fa284]
	subps xmm7, xmm5
	mulps xmm7, xmm6
	shufps xmm0, xmm0, 0
	divps xmm7, xmm0
	addps xmm7, xmm5
	movlps qword ptr [rip + input_data_1fa284], xmm7
	movaps xmm0, xmm7
	mulps xmm0, xmm7
	shufps xmm0, xmm0, 85
	mulss xmm7, xmm7
	addss xmm7, xmm0
	movaps xmm5, xmm7
	movaps xmm8, xmm4
	movaps xmm6, xmm2
.L11a464:
	movss xmm0, dword ptr [rip + int_16c594]
	movaps xmm7, xmm5
	maxss xmm7, xmm0
	movaps xmm9, xmm5
	divss xmm9, xmm7
	addss xmm9, xmm7
	mulss xmm9, xmm3
	movaps xmm7, xmm5
	divss xmm7, xmm9
	addss xmm7, xmm9
	mulss xmm7, xmm3
	movaps xmm9, xmm5
	divss xmm9, xmm7
	addss xmm9, xmm7
	mulss xmm9, xmm3
	movaps xmm7, xmm5
	divss xmm7, xmm9
	addss xmm7, xmm9
	mulss xmm7, xmm3
	movaps xmm9, xmm5
	divss xmm9, xmm7
	addss xmm9, xmm7
	mulss xmm9, xmm3
	movaps xmm7, xmm5
	divss xmm7, xmm9
	addss xmm7, xmm9
	mulss xmm7, xmm3
	movaps xmm9, xmm5
	divss xmm9, xmm7
	addss xmm9, xmm7
	mulss xmm9, xmm3
	movaps xmm7, xmm5
	divss xmm7, xmm9
	addss xmm7, xmm9
	mulss xmm7, xmm3
	movaps xmm9, xmm5
	divss xmm9, xmm7
	addss xmm9, xmm7
	mulss xmm9, xmm3
	movaps xmm7, xmm5
	divss xmm7, xmm9
	addss xmm7, xmm9
	mulss xmm7, xmm3
	movaps xmm9, xmm5
	divss xmm9, xmm7
	addss xmm9, xmm7
	mulss xmm9, xmm3
	movaps xmm7, xmm5
	divss xmm7, xmm9
	addss xmm7, xmm9
	mulss xmm7, xmm3
	movaps xmm9, xmm5
	divss xmm9, xmm7
	addss xmm9, xmm7
	mulss xmm9, xmm3
	movaps xmm7, xmm5
	divss xmm7, xmm9
	addss xmm7, xmm9
	mulss xmm7, xmm3
	movaps xmm9, xmm5
	divss xmm9, xmm7
	addss xmm9, xmm7
	mulss xmm9, xmm3
	movaps xmm10, xmm5
	divss xmm10, xmm9
	addss xmm10, xmm9
	mulss xmm10, xmm3
	xorps xmm7, xmm7
	cmpltss xmm7, xmm5
	andps xmm7, xmm10
	movaps xmm10, xmm7
	divss xmm10, dword ptr [rip + input_int_16c644]
	xorps xmm9, xmm9
	minss xmm10, xmm0
	movaps xmm0, xmm10
	mulss xmm0, xmm10
	addss xmm10, xmm10
	movss xmm5, dword ptr [rip + int_16c910]
	subss xmm5, xmm10
	mulss xmm5, xmm0
	addss xmm5, xmm3
	mulss xmm6, xmm5
	addss xmm6, dword ptr [rip + input_data_1fa27c]
	mulss xmm5, xmm8
	addss xmm5, dword ptr [rip + input_data_1fa280]
	test dl, dl
	je .L11a602
	unpcklps xmm6, xmm5
	movaps xmm0, xmm6
	xorps xmm6, xmm6
	jmp .L11a648
.L11a602:
	mulss xmm7, dword ptr [rip + input_int_16c634]
	addss xmm7, dword ptr [rip + int_16c738]
	mulss xmm7, dword ptr [rip + input_int_16c5c4]
	movss xmm0, dword ptr [rip + int_16c578]
	divss xmm0, xmm7
	addss xmm0, xmm1
	divss xmm1, xmm0
	movaps xmm0, xmm1
	mulss xmm0, xmm6
	mulss xmm1, xmm5
	subss xmm6, xmm0
	unpcklps xmm0, xmm1
	subss xmm5, xmm1
	movaps xmm9, xmm5
.L11a648:
	movss dword ptr [rip + input_data_1fa280], xmm9
	movss dword ptr [rip + input_data_1fa27c], xmm6
	addss xmm2, dword ptr [rip + input_data_1fa290]
	movss dword ptr [rip + input_data_1fa290], xmm2
	addss xmm4, dword ptr [rip + input_int_1fa294]
	movss dword ptr [rip + input_int_1fa294], xmm4
	movss xmm1, dword ptr [rip + int_16c660]
	ucomiss xmm1, xmm4
	ja .L11a6d3
	ucomiss xmm2, dword ptr [rip + int_16c888]
	ja .L11a6d3
	ucomiss xmm1, xmm2
	ja .L11a6d3
	ucomiss xmm4, dword ptr [rip + int_16c888]
	ja .L11a6d3
	sub ecx, dword ptr [rip + input_int_1fa298]
	cmp ecx, 150
	jb .L119eab
.L11a6af:
	mov byte ptr [rip + input_byte_1fa270], 1
	xorps xmm1, xmm1
	movups xmmword ptr [rip + input_block_1fa271], xmm1
	movups xmmword ptr [rip + input_block_1fa281], xmm1
	movups xmmword ptr [rip + input_data_1fa28c], xmm1
	jmp .L119eab
.L11a6d3:
	mov qword ptr [rip + input_data_1fa290], 0
	mov dword ptr [rip + input_int_1fa298], ecx
	jmp .L119eab
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size evaluate_controller_combination, . - evaluate_controller_combination
.endif

// Restores the default mapping and clears the button state.
.ifndef FROM_C_reset_controller_mapping
	.section .text.reset_controller_mapping,"ax",@progbits
	.globl reset_controller_mapping
	.type reset_controller_mapping,@function
reset_controller_mapping:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rip + input_data_1bcba8]
	movups xmmword ptr [rip + input_data_1fa2a8], xmm0
	movups xmm0, xmmword ptr [rip + input_block_1bcb9c]
	movups xmmword ptr [rip + input_data_1fa29c], xmm0
	mov dword ptr [rip + input_int_484618], 0
	mov dword ptr [rip + input_int_48462c], 0
	mov dword ptr [rip + input_int_484628], 0
	mov dword ptr [rip + input_int_484620], 0
	mov byte ptr [rip + input_byte_484624], 0
	mov byte ptr [rip + input_byte_1fa270], 1
	xorps xmm0, xmm0
	movups xmmword ptr [rip + input_block_1fa271], xmm0
	movups xmmword ptr [rip + input_block_1fa281], xmm0
	movups xmmword ptr [rip + input_data_1fa28c], xmm0
	mov dword ptr [rip + input_int_484614], 0
	mov byte ptr [rip + input_byte_48460c], 0
	mov dword ptr [rip + input_int_484610], 0
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size reset_controller_mapping, . - reset_controller_mapping
.endif

// Stores the console keyboard read functions.
.ifndef FROM_C_set_keyboard_functions
	.section .text.set_keyboard_functions,"ax",@progbits
	.globl set_keyboard_functions
	.type set_keyboard_functions,@function
set_keyboard_functions:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi + 16]
	mov qword ptr [rip + input_long_484688], rax
	movups xmm0, xmmword ptr [rdi]
	movups xmmword ptr [rip + input_block_484678], xmm0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size set_keyboard_functions, . - set_keyboard_functions
.endif

// Reads the console keyboard and turns typed input into key events.
.ifndef FROM_C_feed_keyboard_to_mods
	.section .text.feed_keyboard_to_mods,"ax",@progbits
	.globl feed_keyboard_to_mods
	.type feed_keyboard_to_mods,@function
feed_keyboard_to_mods:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	xor r14d, r14d
	test rsi, rsi
	je .L11b3fe
	cmp qword ptr [rip + input_block_484678], 0
	je .L11b3fe
	mov rbx, rsi
	movzx eax, byte ptr [rip + input_byte_484690]
	lea rcx, [rip + jpt_11AEB0]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	cmp byte ptr [rdi + 5], 0
	setne dl
	movzx ecx, byte ptr [rdi + 4]
	test cl, cl
	setne sil
	xor eax, eax
	and sil, dl
	mov byte ptr [rip + input_byte_484691], sil
	jne .L11aee7
	test cl, cl
	je .L11b3fb
	mov eax, 3
	test byte ptr [rdi], -48
	je .L11b3fb
.L11aee7:
	mov byte ptr [rip + input_byte_484690], 1
	mov dword ptr [rip + input_int_484694], eax
	jmp .L11b3fb
	mov edi, dword ptr [rip + input_int_4846b0]
	test edi, edi
	je .L11b102
	mov esi, 1
	call rbx
	mov edi, dword ptr [rip + input_int_4846b4]
	test edi, edi
	je .L11af1f
	mov esi, 1
	call rbx
.L11af1f:
	mov dword ptr [rip + input_int_4846b4], 0
	mov dword ptr [rip + input_int_4846b0], 0
	mov byte ptr [rip + input_byte_484690], 5
	mov r14b, 1
	jmp .L11b3fe
	mov edi, dword ptr [rip + input_int_4846b0]
	test edi, edi
	je .L11af53
	mov esi, 1
	call rbx
.L11af53:
	mov edi, dword ptr [rip + input_int_4846b4]
	test edi, edi
	je .L11af64
	mov esi, 1
	call rbx
.L11af64:
	mov dword ptr [rip + input_int_4846b4], 0
	mov dword ptr [rip + input_int_4846b0], 0
	cmp byte ptr [rip + input_byte_484698], 0
	je .L11b097
	mov byte ptr [rip + input_byte_484690], 0
	cmp byte ptr [rip + input_byte_484691], 0
	jne .L11b0c9
	cmp byte ptr [rip + input_byte_4846a6], 0
	je .L11b0c9
	jmp .L11b3fb
	call qword ptr [rip + input_data_484680]
	mov r14b, 1
	test al, al
	je .L11b3fe
	mov byte ptr [rip + input_byte_4846a7], 0
	mov qword ptr [rip + input_long_4846a8], 0
	cmp al, 1
	jne .L11b0f5
	call qword ptr [rip + input_long_484688]
	cmp word ptr [rax], 0
	je .L11b0f5
	movzx eax, byte ptr [rip + input_byte_484698]
	xor al, 5
	mov byte ptr [rip + input_byte_484690], al
	jmp .L11b3fe
	mov eax, dword ptr [rip + input_int_484694]
	lea ecx, [rax - 1]
	mov dword ptr [rip + input_int_484694], ecx
	test eax, eax
	jg .L11b3fb
	mov byte ptr [rip + input_byte_484698], 0
	mov byte ptr [rip + input_byte_484699], 0
	mov byte ptr [rip + input_byte_484690], 2
	mov dword ptr [rip + input_int_484694], 3
	mov dword ptr [rip + input_int_4846b0], 231
	mov dword ptr [rip + input_int_4846b4], 0
	xor r14d, r14d
	mov edi, 231
	xor esi, esi
	call rbx
	jmp .L11b3fe
	mov edi, dword ptr [rip + input_int_4846b0]
	test edi, edi
	je .L11b130
	mov esi, 1
	call rbx
	mov edi, dword ptr [rip + input_int_4846b4]
	test edi, edi
	je .L11b07b
	mov esi, 1
	call rbx
.L11b07b:
	mov dword ptr [rip + input_int_4846b4], 0
	mov dword ptr [rip + input_int_4846b0], 0
	mov r14b, 1
	jmp .L11b3fe
.L11b097:
	mov eax, dword ptr [rip + input_int_484694]
	lea ecx, [rax - 1]
	mov dword ptr [rip + input_int_484694], ecx
	test eax, eax
	jg .L11b3fb
	mov byte ptr [rip + input_byte_484690], 0
	mov byte ptr [rip + input_byte_4846a6], 0
	cmp byte ptr [rip + input_byte_484691], 0
	je .L11b3fb
.L11b0c9:
	mov byte ptr [rip + input_byte_4846a6], 1
	call qword ptr [rip + input_block_484678]
	mov r14d, eax
	mov byte ptr [rip + input_byte_4846a7], al
	xor eax, eax
	test r14b, r14b
	setne al
	lea eax, [rax + 2*rax]
	mov byte ptr [rip + input_byte_484690], al
	jmp .L11b3fe
.L11b0f5:
	xor eax, eax
	mov byte ptr [rip + input_byte_484690], al
	jmp .L11b3fe
.L11b102:
	mov dword ptr [rip + input_int_4846b0], 65
	mov dword ptr [rip + input_int_4846b4], 17
	mov edi, 17
	xor esi, esi
	call rbx
	mov edi, 65
.L11b124:
	xor esi, esi
	call rbx
	mov r14b, 1
	jmp .L11b3fe
.L11b130:
	call qword ptr [rip + input_long_484688]
	cmp byte ptr [rip + input_byte_484698], 0
	je .L11b260
	call qword ptr [rip + input_long_484688]
	mov r12, qword ptr [rip + input_long_4846a8]
	movzx ecx, word ptr [rax + 2*r12]
	test cx, cx
	je .L11b354
	mov r14, rax
	xor edi, edi
	lea r15, [rbp - 44]
.L11b167:
	movzx eax, cx
	lea rdx, [r12 + 1]
	and ecx, 64512
	cmp ecx, 55296
	jne .L11b213
	movzx ecx, word ptr [r14 + 2*r12 + 2]
	mov esi, ecx
	and esi, 64512
	cmp esi, 56320
	jne .L11b213
	shl eax, 10
	add r12, 2
	add eax, ecx
	add eax, 4238353408
	cmp eax, 127
	jbe .L11b21b
.L11b1aa:
	cmp eax, 65536
	mov edx, 3
	sbb edx, 0
	cmp eax, 2048
	mov ecx, 1
	cmovb edx, ecx
	mov esi, edx
	add esi, esi
	lea ecx, [rsi + 2*rsi]
	mov r8d, eax
	shr r8d, cl
	lea rcx, [rip + input_data_16c938]
	or r8b, byte ptr [rdx + rcx]
	mov byte ptr [rbp - 44], r8b
	lea ecx, [rsi + 2*rsi]
	add ecx, -6
	xor esi, esi
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11b1f0:
	mov r8d, eax
	shr r8d, cl
	and r8b, 63
	or r8b, -128
	mov byte ptr [rbp + rsi - 43], r8b
	inc rsi
	add ecx, -6
	cmp rdx, rsi
	jne .L11b1f0
	inc rdx
	jmp .L11b223
.L11b213:
	mov r12, rdx
	cmp eax, 127
	ja .L11b1aa
.L11b21b:
	mov byte ptr [rbp - 44], al
	mov edx, 1
.L11b223:
	lea r13, [rdx + rdi]
	cmp r13, 13
	jae .L11b359
	lea rax, [rip + input_byte_484699]
	add rdi, rax
	mov rsi, r15
	call memcpy_import
	mov qword ptr [rip + input_long_4846a8], r12
	movzx ecx, word ptr [r14 + 2*r12]
	mov rdi, r13
	test cx, cx
	jne .L11b167
	jmp .L11b35c
.L11b260:
	mov rcx, qword ptr [rip + input_long_4846a8]
	movzx r9d, word ptr [rax + 2*rcx]
	test r9w, r9w
	je .L11b3ed
	lea rdx, [rip + input_data_1bcbd0]
	lea rsi, [rip + input_data_1bcbd9]
	lea rdi, [rip + input_data_1bcbd6]
	lea r8, [rip + input_data_1bcbd3]
	jmp .L11b2b1
.L11b294:
	add r14d, -32
	jne .L11b39d
.L11b29e:
	movzx r9d, word ptr [rax + 2*rcx + 2]
	inc rcx
	test r9w, r9w
	je .L11b3e6
.L11b2b1:
	movzx r14d, r9w
	add r9d, -65
	cmp r9w, 25
	jbe .L11b3ba
	cmp r14d, 32
	je .L11b39d
	lea r9d, [r14 - 48]
	cmp r9w, 9
	jbe .L11b39d
	lea r9d, [r14 - 97]
	cmp r9w, 26
	jb .L11b294
	cmp r14d, 45
	jg .L11b2ff
	cmp r14d, 44
	je .L11b310
	mov r9, rdx
	cmp r14d, 45
	je .L11b318
	jmp .L11b29e
.L11b2ff:
	cmp r14d, 46
	je .L11b315
	cmp r14d, 95
	jne .L11b29e
	mov r9, r8
	jmp .L11b318
.L11b310:
	mov r9, rsi
	jmp .L11b318
.L11b315:
	mov r9, rdi
.L11b318:
	movzx r14d, byte ptr [r9 + 1]
	test r14d, r14d
	je .L11b29e
	movzx eax, byte ptr [r9 + 2]
	inc rcx
	mov edx, eax
	shl edx, 4
	mov qword ptr [rip + input_long_4846a8], rcx
	mov dword ptr [rip + input_int_4846b0], r14d
	mov dword ptr [rip + input_int_4846b4], edx
	test eax, eax
	jne .L11b3d5
	jmp .L11b3de
.L11b354:
	xor r13d, r13d
	jmp .L11b35c
.L11b359:
	mov r13, rdi
.L11b35c:
	lea rax, [rip + input_byte_484699]
	mov byte ptr [r13 + rax], 0
	cmp byte ptr [rip + input_byte_484699], 0
	je .L11b3ed
	mov dword ptr [rip + input_int_4846b0], 231
	mov dword ptr [rip + input_int_4846b4], 0
	mov edi, 231
	xor esi, esi
	call rbx
	mov r14b, 1
	cmp byte ptr [rip + input_byte_484699], 0
	jne .L11b3fe
	jmp .L11b3ed
.L11b39d:
	inc rcx
	mov qword ptr [rip + input_long_4846a8], rcx
	mov dword ptr [rip + input_int_4846b0], r14d
	mov dword ptr [rip + input_int_4846b4], 0
	jmp .L11b3de
.L11b3ba:
	inc rcx
	mov qword ptr [rip + input_long_4846a8], rcx
	mov dword ptr [rip + input_int_4846b0], r14d
	mov dword ptr [rip + input_int_4846b4], 16
.L11b3d5:
	mov edi, 16
	xor esi, esi
	call rbx
.L11b3de:
	mov edi, r14d
	jmp .L11b124
.L11b3e6:
	mov qword ptr [rip + input_long_4846a8], rcx
.L11b3ed:
	mov byte ptr [rip + input_byte_484690], 0
	mov byte ptr [rip + input_byte_4846a6], 0
.L11b3fb:
	xor r14d, r14d
.L11b3fe:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size feed_keyboard_to_mods, . - feed_keyboard_to_mods
.endif

// For the packet key copies the typed character to the caller's buffer.
.ifndef FROM_C_get_typed_character
	.section .text.get_typed_character,"ax",@progbits
	.globl get_typed_character
	.type get_typed_character,@function
get_typed_character:
	xor eax, eax
	test rsi, rsi
	.byte 0x74,0x61
	test edx, edx
	.byte 0x7e,0x5d
	mov byte ptr [rsi], 0
	cmp edi, 231
	.byte 0x75,0x52
	.size get_typed_character, . - get_typed_character
.endif

// Copies the stored typed character if it fits the buffer.
.ifndef FROM_C_copy_typed_character
	.section .text.copy_typed_character,"ax",@progbits
	.globl copy_typed_character
	.type copy_typed_character,@function
copy_typed_character:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov byte ptr [rip + input_byte_484698], 1
	lea rdi, [rip + input_byte_484699]
	mov r15d, edx
	call strlen
	mov r14, rax
	xor eax, eax
	mov ecx, r15d
	cmp r14, rcx
	jae .L11b46e
	mov rdx, r14
	inc rdx
	lea rsi, [rip + input_byte_484699]
	mov rdi, rbx
	call memcpy_import
	mov eax, r14d
.L11b46e:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	.globl inside_11b478
inside_11b478:
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size copy_typed_character, . - copy_typed_character
.endif

// Returns one keyboard state bit.
.ifndef FROM_C_is_keyboard_active
	.section .text.is_keyboard_active,"ax",@progbits
	.globl is_keyboard_active
	.type is_keyboard_active,@function
is_keyboard_active:
	push rbp
	mov rbp, rsp
	movzx eax, byte ptr [rip + input_byte_4846a7]
	and al, 1
	pop rbp
	ret
	nop
	.size is_keyboard_active, . - is_keyboard_active
.endif

// Tells whether a key is one of the two currently pressed typed keys.
.ifndef FROM_C_is_typed_key_down
	.section .text.is_typed_key_down,"ax",@progbits
	.globl is_typed_key_down
	.type is_typed_key_down,@function
is_typed_key_down:
	push rbp
	mov rbp, rsp
	test edi, edi
	je .L11b4a8
	cmp dword ptr [rip + input_int_4846b0], edi
	je .L11b4ac
	cmp dword ptr [rip + input_int_4846b4], edi
	je .L11b4ac
.L11b4a8:
	xor eax, eax
	pop rbp
	ret
.L11b4ac:
	cmp edi, 231
	setne cl
	cmp byte ptr [rip + input_byte_484699], 0
	setne al
	or al, cl
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_typed_key_down, . - is_typed_key_down
.endif

// Clears all keyboard globals.
.ifndef FROM_C_reset_keyboard_state
	.section .text.reset_keyboard_state,"ax",@progbits
	.globl reset_keyboard_state
	.type reset_keyboard_state,@function
reset_keyboard_state:
	push rbp
	mov rbp, rsp
	xorps xmm0, xmm0
	movups xmmword ptr [rip + input_block_484678], xmm0
	mov qword ptr [rip + input_long_484688], 0
	mov byte ptr [rip + input_byte_484690], 0
	mov byte ptr [rip + input_byte_4846a7], 0
	mov dword ptr [rip + input_int_484694], 0
	mov qword ptr [rip + input_long_4846a8], 0
	mov dword ptr [rip + input_int_4846b4], 0
	mov dword ptr [rip + input_int_4846b0], 0
	mov byte ptr [rip + input_byte_4846a6], 0
	mov byte ptr [rip + input_byte_484691], 0
	mov byte ptr [rip + input_byte_484698], 0
	mov byte ptr [rip + input_byte_484699], 0
	pop rbp
	ret
	int3
	int3
	.size reset_keyboard_state, . - reset_keyboard_state
.endif
