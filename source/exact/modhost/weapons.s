// The exact code of modhost/weapons.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Unsure: false if a name matches one of 14 entries.
.ifndef FROM_C_is_name_not_listed
	.section .text.is_name_not_listed,"ax",@progbits
	.globl is_name_not_listed
	.type is_name_not_listed,@function
is_name_not_listed:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	xor r14d, r14d
	lea r15, [rip + weapons_pointer_1ebed8]
.L7b5df:
	mov rsi, qword ptr [r14 + r15]
	mov rdi, rbx
	call strcmp
	test eax, eax
	je .L7b5fc
	lea rcx, [r14 + 8]
	cmp r14, 104
	mov r14, rcx
	jne .L7b5df
.L7b5fc:
	test eax, eax
	sete al
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	cmp dword ptr [rip + weapons_int_372dd8], 0
	.byte 0x74,0x22
	cmp byte ptr [rip + weapons_byte_373000], 0
	.byte 0x75,0x19
	.size is_name_not_listed, . - is_name_not_listed
.endif

// Starts the thread that serves added wheel weapons.
.ifndef FROM_C_start_weapon_wheel_thread
	.section .text.start_weapon_wheel_thread,"ax",@progbits
	.globl start_weapon_wheel_thread
	.type start_weapon_wheel_thread,@function
start_weapon_wheel_thread:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + run_weapon_wheel_thread]
	xor esi, esi
	call forward_two_argument_call
	mov byte ptr [rip + weapons_byte_373000], al
	pop rbp
	.globl inside_7b637
inside_7b637:
	ret
	.size start_weapon_wheel_thread, . - start_weapon_wheel_thread
.endif

// Gives a weapon to a person.
.ifndef FROM_C_giveWeapon
	.section .text.giveWeapon,"ax",@progbits
	.globl giveWeapon
	.type giveWeapon,@function
giveWeapon:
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
	call give_weapon_to_person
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
	.size giveWeapon, . - giveWeapon
.endif

// Gives an item to the player's inventory.
.ifndef FROM_C_giveItem
	.section .text.giveItem,"ax",@progbits
	.globl giveItem
	.type giveItem,@function
giveItem:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 440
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
	mov r12, qword ptr [rcx]
	mov r13, qword ptr [rcx + 8]
	mov qword ptr [rbp - 264], r12
	mov qword ptr [rbp - 256], r13
	xor r15d, r15d
	test edx, edx
	je .L7b991
	mov r14d, r8d
	lea eax, [r14 - 65536]
	cmp eax, 4294901761
	jb .L7b991
	mov ebx, edx
	call is_on_script_thread
	test al, al
	je .L7b991
	mov rdi, r12
	mov rsi, r13
	call check_entity_exists
	test al, al
	je .L7b991
	lea r15, [rbp - 496]
	mov qword ptr [r15], r12
	mov qword ptr [r15 + 8], r13
	mov eax, ebx
	mov qword ptr [rbp - 248], rax
	mov qword ptr [r15 + 16], rax
	xorps xmm0, xmm0
	movups xmmword ptr [r15 + 24], xmm0
	xor eax, eax
	mov qword ptr [r15 + 40], rax
	movabs rdi, 8578186599933890512
	mov rsi, r15
	mov edx, 5
	call call_game_native
	movzx eax, byte ptr [rax]
	mov qword ptr [rbp - 240], rax
	mov rdi, r12
	mov rsi, r13
	mov edx, ebx
	call get_person_item_count
	mov dword ptr [rbp - 228], eax
	mov rax, qword ptr [rbp - 248]
	mov qword ptr [r15], rax
	xor eax, eax
	mov qword ptr [r15 + 8], rax
	movabs rdi, -6697755016708256023
	lea rsi, [rbp - 496]
	mov edx, 1
	call call_game_native
	cmp byte ptr [rax], 0
	je .L7b860
	xor ecx, ecx
	mov r15, qword ptr [rbp - 240]
	test r15, r15
	setne cl
	lea rdi, [rbp - 264]
	mov esi, ebx
	mov edx, r14d
	call add_item_through_natives
	test al, al
	je .L7b90f
	mov rax, r15
	xor r15d, r15d
	test rax, rax
	jne .L7b991
	lea rdi, [rbp - 264]
	mov esi, ebx
	xor edx, edx
.L7b84c:
	mov ecx, dword ptr [rbp - 228]
	call wait_for_item_arrival
	movzx r15d, al
	jmp .L7b991
.L7b860:
	mov r15, qword ptr [rbp - 240]
	lea rsi, [rbp - 496]
	mov rax, qword ptr [rbp - 248]
	mov qword ptr [rsi], rax
	xorps xmm0, xmm0
	movups xmmword ptr [rsi + 8], xmm0
	movabs rdi, 8632485892023561806
	mov edx, 2
	call call_game_native
	cmp byte ptr [rax], 0
	je .L7b937
	call get_player_person_handle
	cmp rax, r12
	jne .L7b95f
	cmp rdx, r13
	jne .L7b95f
	mov esi, r14d
	lea rdx, [rbp - 496]
	mov edi, ebx
	call describe_inventory_item
	test eax, eax
	jne .L7b8e3
	lea rdx, [rbp - 496]
	mov edi, ebx
	mov esi, 3163816904
	call give_item_and_report
	test eax, eax
	je .L7b9ea
.L7b8e3:
	xor r15d, r15d
	cmp dword ptr [rip + weapons_int_372dd4], ebx
	je .L7b991
	mov dword ptr [rip + weapons_int_372dd4], ebx
	lea rdi, [rip + aS0x08xS]
	lea rsi, [rip + aGiveitem]
	lea rcx, [rip + aTheGameTurnedI]
	jmp .L7b985
.L7b90f:
	xor r15d, r15d
	cmp dword ptr [rip + weapons_int_372dd4], ebx
	je .L7b991
	mov dword ptr [rip + weapons_int_372dd4], ebx
	lea rdi, [rip + aS0x08xS]
	lea rsi, [rip + aGiveitem]
	lea rcx, [rip + aTheGameTurnedI_0]
	jmp .L7b985
.L7b937:
	xor r15d, r15d
	cmp dword ptr [rip + weapons_int_372dd4], ebx
	je .L7b991
	mov dword ptr [rip + weapons_int_372dd4], ebx
	lea rdi, [rip + aS0x08xS]
	lea rsi, [rip + aGiveitem]
	lea rcx, [rip + aTheGameHasNoIt]
	jmp .L7b985
.L7b95f:
	xor r15d, r15d
	cmp dword ptr [rip + weapons_int_372dd4], ebx
	je .L7b991
	mov dword ptr [rip + weapons_int_372dd4], ebx
	lea rdi, [rip + aS0x08xS]
	lea rsi, [rip + aGiveitem]
	lea rcx, [rip + aOnlyThePlayerS]
.L7b985:
	xor r15d, r15d
	mov edx, ebx
	xor eax, eax
	call write_log_line_cc1cc
.L7b991:
	mov eax, r15d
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
	add rsp, 440
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L7b9ea:
	xor edx, edx
	test r15, r15
	setne dl
	lea rdi, [rbp - 264]
	mov esi, ebx
	jmp .L7b84c
	.size giveItem, . - giveItem
.endif

// Returns how many of an item a person has.
.ifndef FROM_C_itemCount
	.section .text.itemCount,"ax",@progbits
	.globl itemCount
	.type itemCount,@function
itemCount:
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
	call get_person_item_count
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
	lea rax, [rip + get_money_amount]
	jmp inside_434d7
	lea rax, [rip + moneyAdd]
	jmp inside_434d7
	lea rax, [rip + add_fixed_money_amount]
	jmp inside_434d7
	lea rax, [rip + add_wheel_weapon]
	jmp inside_434d7
	lea rax, [rip + choose_wheel_weapon]
	jmp inside_434d7
	lea rax, [rip + player_has_weapon]
	jmp inside_434d7
	lea rax, [rip + get_weapon_stat]
	jmp inside_434d7
	.size itemCount, . - itemCount
.endif

// Changes a weapon statistic.
.ifndef FROM_C_weaponStatSet
	.section .text.weaponStatSet,"ax",@progbits
	.globl weaponStatSet
	.type weaponStatSet,@function
weaponStatSet:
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
	xor ebx, ebx
	xorps xmm0, xmm0
	ucomiss xmm2, xmm0
	jb .L7bb8b
	movss xmm0, dword ptr [rip + int_16c9f0]
	ucomiss xmm0, xmm2
	jb .L7bb8b
	mov r14d, ecx
	movss dword ptr [rbp - 196], xmm2
	mov rdi, rdx
	call find_weapon_stat_index
	test eax, eax
	je .L7bb8b
	movd xmm0, dword ptr [rbp - 196]
	movd ecx, xmm0
	movabs rdi, 94846975954763
	mov esi, r14d
	mov edx, eax
	call write_weapon_stat
	xor ebx, ebx
	test eax, eax
	sete bl
.L7bb8b:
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
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	int3
	lea rax, [rip + reset_weapon_stat]
	jmp inside_434d7
	.size weaponStatSet, . - weaponStatSet
.endif

// Returns a person's ammunition.
.ifndef FROM_C_pedAmmo
	.section .text.pedAmmo,"ax",@progbits
	.globl pedAmmo
	.type pedAmmo,@function
pedAmmo:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 328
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
	mov r12, qword ptr [rcx]
	mov r13, qword ptr [rcx + 8]
	mov qword ptr [rbp - 240], r12
	mov qword ptr [rbp - 232], r13
	mov r14d, 4294967295
	test r8d, r8d
	js .L7bd1a
	mov r15d, r8d
	mov rbx, rdx
	test rdx, rdx
	jne .L7bcb4
	test r15d, r15d
	jne .L7bd1a
.L7bcb4:
	call is_on_script_thread
	test al, al
	je .L7bd1a
	mov rdi, r12
	mov rsi, r13
	call check_entity_exists
	test al, al
	je .L7bd1a
	lea rdi, [rbp - 240]
	call resolve_handle_pair
	lea rsi, [rbp - 384]
	mov edi, eax
	call get_game_statistic_value
	mov r14d, eax
	cmp eax, r15d
	cmovl r15d, eax
	test r15d, r15d
	jle .L7bd1a
	mov eax, r15d
	shl rax, 3
	lea rax, [rax + 2*rax]
	xor ecx, ecx
.L7bd02:
	movups xmm0, xmmword ptr [rbp + rcx - 384]
	movups xmmword ptr [rbx], xmm0
	add rcx, 24
	add rbx, 16
	cmp rax, rcx
	jne .L7bd02
.L7bd1a:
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
	add rsp, 328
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
	.size pedAmmo, . - pedAmmo
.endif

// Sets a person's ammunition.
.ifndef FROM_C_pedAmmoSet
	.section .text.pedAmmoSet,"ax",@progbits
	.globl pedAmmoSet
	.type pedAmmoSet,@function
pedAmmoSet:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 392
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
	mov r13, qword ptr [rcx]
	mov rbx, qword ptr [rcx + 8]
	mov qword ptr [rbp - 256], r13
	mov qword ptr [rbp - 248], rbx
	xor r15d, r15d
	test edx, edx
	je .L7bf1e
	mov r14d, r8d
	test r8d, r8d
	js .L7bf1e
	cmp r9d, r14d
	jl .L7bf1e
	cmp r9d, 100000
	jg .L7bf1e
	mov r12d, edx
	mov dword ptr [rbp - 228], r9d
	call is_on_script_thread
	test al, al
	je .L7bf1e
	mov rdi, r13
	mov rsi, rbx
	call check_entity_exists
	test al, al
	je .L7bf1e
	lea rdi, [rbp - 256]
	call resolve_handle_pair
	lea r13, [rbp - 448]
	mov edi, eax
	mov rsi, r13
	call get_game_statistic_value
	test eax, eax
	jle .L7bf1e
	mov eax, eax
.L7be5f:
	cmp dword ptr [r13], r12d
	je .L7be73
	add r13, 24
	dec rax
	jne .L7be5f
	jmp .L7bf1e
.L7be73:
	cmp dword ptr [r13 + 4], r14d
	jge .L7be83
	cmp dword ptr [r13 + 8], r14d
	jl .L7bf1e
.L7be83:
	movaps xmm0, xmmword ptr [rbp - 256]
	lea rsi, [rbp - 304]
	movaps xmmword ptr [rsi], xmm0
	mov eax, r12d
	mov qword ptr [rsi + 16], rax
	mov qword ptr [rsi + 24], 0
	movabs rdi, -3633172847115555724
	mov edx, 3
	call call_game_native
	mov eax, dword ptr [rax]
	test rax, rax
	mov edx, dword ptr [rbp - 228]
	je .L7bf0f
	cmp dword ptr [r13 + 12], edx
	je .L7bf0f
	movaps xmm0, xmmword ptr [rbp - 256]
	lea rsi, [rbp - 304]
	movaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rax
	mov eax, edx
	mov qword ptr [rsi + 24], rax
	mov qword ptr [rsi + 32], 999229322
	mov qword ptr [rsi + 40], 0
	movabs rdi, -1290120207805833713
	mov edx, 5
	call call_game_native
	mov edx, dword ptr [rbp - 228]
.L7bf0f:
	mov rdi, r13
	mov esi, r14d
	call swap_shared_state_pair
	movzx r15d, al
.L7bf1e:
	mov eax, r15d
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
	add rsp, 392
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size pedAmmoSet, . - pedAmmoSet
.endif

// Asks the game to add a weapon and checks that it arrived.
.ifndef FROM_C_give_weapon_to_person
	.section .text.give_weapon_to_person,"ax",@progbits
	.globl give_weapon_to_person
	.type give_weapon_to_person,@function
give_weapon_to_person:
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
	je .L7c0d4
	mov ebx, edx
	mov r15, rsi
	mov r12, rdi
	call is_on_script_thread
	test al, al
	je .L7c0d4
	mov rdi, r12
	mov rsi, r15
	call check_entity_exists
	test al, al
	je .L7c0d4
	mov r13d, ebx
	lea rsi, [rbp - 112]
	mov qword ptr [rsi], r13
	mov qword ptr [rsi + 8], 0
	movabs rdi, -6697755016708256023
	mov edx, 1
	call call_game_native
	cmp byte ptr [rax], 0
	je .L7c094
	lea rsi, [rbp - 112]
	mov qword ptr [rsi], r12
	mov qword ptr [rsi + 8], r15
	mov qword ptr [rsi + 16], r13
	xorps xmm0, xmm0
	movups xmmword ptr [rsi + 24], xmm0
	mov qword ptr [rsi + 40], 0
	movabs rdi, 8578186599933890512
	mov edx, 5
	call call_game_native
	movzx eax, byte ptr [rax]
	xor r13d, r13d
	mov qword ptr [rbp - 48], rax
	test rax, rax
	setne r13b
	mov rdi, r12
	mov rsi, r15
	mov edx, ebx
	call get_person_item_count
	mov r15d, eax
	lea rdi, [rbp - 64]
	mov esi, ebx
	mov edx, 4294967295
	mov ecx, r13d
	call add_item_through_natives
	test al, al
	je .L7c0a5
	mov r14d, 1
	cmp qword ptr [rbp - 48], 0
	jne .L7c0d4
	lea rdi, [rbp - 64]
	mov esi, ebx
	xor edx, edx
	mov ecx, r15d
	call wait_for_item_arrival
	test al, al
	jne .L7c0d4
	mov r14d, 0
	cmp dword ptr [rip + weapons_int_372dd4], ebx
	je .L7c0d4
	lea rcx, [rip + aItNeverReached]
	jmp .L7c0b4
.L7c094:
	cmp dword ptr [rip + weapons_int_372dd4], ebx
	je .L7c0d4
	lea rcx, [rip + aTheGameHasNoWe]
	jmp .L7c0b4
.L7c0a5:
	cmp dword ptr [rip + weapons_int_372dd4], ebx
	je .L7c0d4
	lea rcx, [rip + aTheGameTurnedI_0]
.L7c0b4:
	mov dword ptr [rip + weapons_int_372dd4], ebx
	lea rdi, [rip + aS0x08xS]
	lea rsi, [rip + aGiveweapon]
	xor r14d, r14d
	mov edx, ebx
	xor eax, eax
	call write_log_line_cc1cc
.L7c0d4:
	mov eax, r14d
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size give_weapon_to_person, . - give_weapon_to_person
.endif

// Asks the game how many of an item a person holds.
.ifndef FROM_C_get_person_item_count
	.section .text.get_person_item_count,"ax",@progbits
	.globl get_person_item_count
	.type get_person_item_count,@function
get_person_item_count:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov r14d, 4294967295
	test edx, edx
	je .L7c173
	mov r15, rsi
	mov r12, rdi
	mov rax, rdi
	or rax, rsi
	je .L7c173
	mov ebx, edx
	call is_on_script_thread
	test al, al
	je .L7c173
	lea r14, [rbp - 64]
	mov qword ptr [r14], r12
	mov qword ptr [r14 + 8], r15
	xor r15d, r15d
	mov qword ptr [r14 + 16], r15
	movabs rdi, 6631992029443115869
	mov rsi, r14
	mov edx, 2
	call call_game_native
	mov eax, dword ptr [rax]
	mov qword ptr [r14], rax
	mov eax, ebx
	mov qword ptr [r14 + 8], rax
	mov qword ptr [r14 + 16], 1
	mov qword ptr [r14 + 24], r15
	movabs rdi, 245591457371000738
	lea rsi, [rbp - 64]
	mov edx, 3
	call call_game_native
	mov r14d, dword ptr [rax]
.L7c173:
	mov eax, r14d
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_person_item_count, . - get_person_item_count
.endif

// Adds a number of items through the game's inventory functions.
.ifndef FROM_C_add_item_through_natives
	.section .text.add_item_through_natives,"ax",@progbits
	.globl add_item_through_natives
	.type add_item_through_natives,@function
add_item_through_natives:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov r12d, ecx
	mov dword ptr [rbp - 56], edx
	mov r14d, esi
	mov rbx, rdi
	test ecx, ecx
	je .L7c1e1
	movups xmm0, xmmword ptr [rbx]
	lea rsi, [rbp - 112]
	movaps xmmword ptr [rsi], xmm0
	mov r13d, r14d
	mov qword ptr [rsi + 16], r13
	mov qword ptr [rsi + 24], 0
	movabs rdi, -3633172847115555724
	mov edx, 3
	call call_game_native
	mov r15d, dword ptr [rax]
	test r15, r15
	jne .L7c213
	mov r14b, 1
	jmp .L7c354
.L7c1e1:
	mov r13d, r14d
	lea rsi, [rbp - 112]
	mov qword ptr [rsi], r13
	mov qword ptr [rsi + 8], 0
	movabs rdi, 8128695498902663141
	mov edx, 1
	call call_game_native
	mov r15d, dword ptr [rax]
	test r15, r15
	je .L7c334
.L7c213:
	mov dword ptr [rbp - 44], r12d
	mov dword ptr [rbp - 60], r14d
	xorps xmm0, xmm0
	lea r12, [rbp - 128]
	movaps xmmword ptr [r12], xmm0
	movups xmm0, xmmword ptr [rbx]
	lea r14, [rbp - 112]
	movaps xmmword ptr [r14], xmm0
	mov qword ptr [r14 + 16], r12
	mov qword ptr [r14 + 24], r13
	xor r13d, r13d
	mov qword ptr [r14 + 32], r13
	movabs rdi, -8800254896454898221
	mov rsi, r14
	mov edx, 4
	call call_game_native
	movups xmm0, xmmword ptr [rbx]
	movaps xmmword ptr [r14], xmm0
	mov qword ptr [r14 + 16], r15
	mov qword ptr [r14 + 24], r13
	lea rsi, [rbp - 112]
	movabs rdi, -6159031761118568498
	mov edx, 3
	call call_game_native
	mov ecx, dword ptr [r12]
	test ecx, ecx
	js .L7c2a4
	sub ecx, dword ptr [rax]
	cmovg r13d, ecx
	mov ecx, dword ptr [rbp - 56]
	cmp r13d, ecx
	mov eax, ecx
	cmovl eax, r13d
	test ecx, ecx
	cmovs eax, r13d
	mov r13d, eax
	jmp .L7c2ad
.L7c2a4:
	mov eax, dword ptr [rbp - 56]
	test eax, eax
	cmovg r13d, eax
.L7c2ad:
	mov eax, dword ptr [rbp - 44]
	test al, al
	mov r14d, dword ptr [rbp - 60]
	je .L7c337
	mov r14b, 1
	test r13d, r13d
	jle .L7c354
	mov r12, qword ptr [rbx]
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rbp - 56], rax
	lea rbx, [rbp - 112]
	mov qword ptr [rbx], r12
	mov qword ptr [rbx + 8], rax
	mov qword ptr [rbx + 16], r15
	mov qword ptr [rbx + 24], 0
	movabs rdi, -6159031761118568498
	mov rsi, rbx
	mov edx, 3
	call call_game_native
	add r13d, dword ptr [rax]
	mov qword ptr [rbx], r12
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbx + 8], rax
	mov qword ptr [rbx + 16], r15
	mov qword ptr [rbx + 24], r13
	xorps xmm0, xmm0
	movaps xmmword ptr [rbx + 32], xmm0
	movabs rdi, -1290120207805833713
	lea rsi, [rbp - 112]
	mov edx, 5
	call call_game_native
	jmp .L7c354
.L7c334:
	xor r13d, r13d
.L7c337:
	mov rdi, rbx
	call resolve_handle_pair
	mov edi, eax
	mov esi, r14d
	mov edx, r13d
	mov ecx, 3839837909
	call check_item_owned_state
	mov r14d, eax
.L7c354:
	mov eax, r14d
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size add_item_through_natives, . - add_item_through_natives
.endif

// Waits up to 120 tries until the item count rises.
.ifndef FROM_C_wait_for_item_arrival
	.section .text.wait_for_item_arrival,"ax",@progbits
	.globl wait_for_item_arrival
	.type wait_for_item_arrival,@function
wait_for_item_arrival:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov dword ptr [rbp - 44], ecx
	mov dword ptr [rbp - 48], edx
	mov r12d, esi
	mov r13, rdi
	mov eax, esi
	mov qword ptr [rbp - 56], rax
	xor r14d, r14d
	mov bl, 1
.L7c38e:
	cmp byte ptr [rbp - 48], 0
	jne .L7c3d4
	movups xmm0, xmmword ptr [r13]
	movaps xmmword ptr [rbp - 112], xmm0
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 96], rax
	lea rax, [rbp - 88]
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	movabs rdi, 8578186599933890512
	lea rsi, [rbp - 112]
	mov edx, 5
	call call_game_native
	cmp byte ptr [rax], 0
	jne .L7c40c
.L7c3d4:
	mov rdi, qword ptr [r13]
	mov rsi, qword ptr [r13 + 8]
	mov edx, r12d
	call get_person_item_count
	cmp eax, dword ptr [rbp - 44]
	jg .L7c40c
	xor r15d, r15d
	xor edi, edi
	call give_mods_frame_turn
	test al, al
	je .L7c40f
	cmp r14d, 119
	lea eax, [r14 + 1]
	setb bl
	mov r14d, eax
	cmp eax, 120
	jne .L7c38e
	jmp .L7c40f
.L7c40c:
	mov r15b, 1
.L7c40f:
	and bl, r15b
	and bl, 1
	mov eax, ebx
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size wait_for_item_arrival, . - wait_for_item_arrival
.endif

// Adds or updates a weapon in the added wheel list.
.ifndef FROM_C_add_wheel_weapon
	.section .text.add_wheel_weapon,"ax",@progbits
	.globl add_wheel_weapon
	.type add_wheel_weapon,@function
add_wheel_weapon:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	xor r14d, r14d
	test edi, edi
	je .L7c6e5
	mov ebx, edi
	call is_on_script_thread
	test al, al
	je .L7c6e5
	mov ecx, dword ptr [rip + weapons_int_372dd8]
	lea r15, [rip + weapons_data_372de0]
	test ecx, ecx
	jle .L7c624
	xor edx, edx
	mov rax, r15
.L7c5ef:
	cmp dword ptr [rax], ebx
	je .L7c60c
	inc rdx
	add rax, 16
	cmp rcx, rdx
	jne .L7c5ef
	xor r14d, r14d
	cmp ecx, 32
	jne .L7c624
	jmp .L7c6e5
.L7c60c:
	cmp ecx, 32
	jne .L7c61c
	xor r14d, r14d
	test edx, edx
	js .L7c6e5
.L7c61c:
	test edx, edx
	js .L7c624
	mov byte ptr [rax + 5], 0
.L7c624:
	call get_player_person_handle
	lea rsi, [rbp - 80]
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 8], rdx
	mov eax, ebx
	mov qword ptr [rsi + 16], rax
	xorps xmm0, xmm0
	movups xmmword ptr [rsi + 24], xmm0
	mov qword ptr [rsi + 40], 0
	movabs rdi, 8578186599933890512
	mov edx, 5
	call call_game_native
	movzx r12d, byte ptr [rax]
	test r12, r12
	jne .L7c677
	mov edi, ebx
	call give_weapon_to_player
	mov r14d, 0
	test eax, eax
	je .L7c6e5
.L7c677:
	movsxd rax, dword ptr [rip + weapons_int_372dd8]
	mov ecx, eax
	test rax, rax
	jle .L7c6b7
	lea rdx, [rip + weapons_data_372de4]
	xor esi, esi
.L7c68e:
	cmp dword ptr [rdx - 4], ebx
	je .L7c6a1
	inc rsi
	add rdx, 16
	cmp rcx, rsi
	jne .L7c68e
	jmp .L7c6b7
.L7c6a1:
	test esi, esi
	js .L7c6b7
	test r12, r12
	sete al
	cmp byte ptr [rdx], 0
	setne cl
	or cl, al
	mov byte ptr [rdx], cl
	jmp .L7c6df
.L7c6b7:
	inc ecx
	shl rax, 4
	test r12, r12
	mov dword ptr [rax + r15], ebx
	sete byte ptr [rax + r15 + 4]
	mov dword ptr [rip + weapons_int_372dd8], ecx
	mov byte ptr [rax + r15 + 5], 0
	mov qword ptr [rax + r15 + 8], 0
.L7c6df:
	mov r14d, 1
.L7c6e5:
	mov eax, r14d
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size add_wheel_weapon, . - add_wheel_weapon
.endif

// Gives the player a weapon and notes the time.
.ifndef FROM_C_give_weapon_to_player
	.section .text.give_weapon_to_player,"ax",@progbits
	.globl give_weapon_to_player
	.type give_weapon_to_player,@function
give_weapon_to_player:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_player_person_handle
	mov rdi, rax
	mov rsi, rdx
	mov edx, ebx
	call give_weapon_to_person
	mov ebx, eax
	call get_game_tick_time
	mov dword ptr [rip + weapons_int_372fe0], eax
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size give_weapon_to_player, . - give_weapon_to_player
.endif

// Selects a listed wheel weapon, giving it first if needed.
.ifndef FROM_C_choose_wheel_weapon
	.section .text.choose_wheel_weapon,"ax",@progbits
	.globl choose_wheel_weapon
	.type choose_wheel_weapon,@function
choose_wheel_weapon:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	xor r14d, r14d
	call is_on_script_thread
	test al, al
	je .L7c78b
	mov ecx, dword ptr [rip + weapons_int_372dd8]
	test ecx, ecx
	jle .L7c78b
	lea rax, [rip + weapons_data_372de5]
	xor edx, edx
.L7c74d:
	cmp dword ptr [rax - 5], ebx
	je .L7c763
	inc rdx
	add rax, 16
	cmp rcx, rdx
	jne .L7c74d
	xor r14d, r14d
	jmp .L7c78b
.L7c763:
	xor r14d, r14d
	test edx, edx
	js .L7c78b
	cmp byte ptr [rax - 1], 0
	je .L7c77e
	mov byte ptr [rax], 1
	mov edi, ebx
	call equip_player_weapon
	test al, al
	je .L7c78b
.L7c77e:
	mov edi, ebx
	call remove_wheel_weapon
	mov r14d, 1
.L7c78b:
	mov eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
	.size choose_wheel_weapon, . - choose_wheel_weapon
.endif

// Removes a weapon from the wheel list.
.ifndef FROM_C_remove_wheel_weapon
	.section .text.remove_wheel_weapon,"ax",@progbits
	.globl remove_wheel_weapon
	.type remove_wheel_weapon,@function
remove_wheel_weapon:
	push rbp
	mov rbp, rsp
	mov ecx, dword ptr [rip + weapons_int_372dd8]
	test ecx, ecx
	jle .L7c7e1
	lea rax, [rip + weapons_data_372de0]
	xor edx, edx
.L7c7aa:
	cmp dword ptr [rax], edi
	je .L7c7bc
	inc rdx
	add rax, 16
	cmp rcx, rdx
	jne .L7c7aa
	jmp .L7c7e1
.L7c7bc:
	test edx, edx
	js .L7c7e1
	movsxd rcx, ecx
	mov rdx, rcx
	shl rdx, 4
	dec ecx
	mov dword ptr [rip + weapons_int_372dd8], ecx
	lea rcx, [rip + weapons_data_372de0]
	movaps xmm0, xmmword ptr [rdx + rcx - 16]
	movaps xmmword ptr [rax], xmm0
.L7c7e1:
	pop rbp
	ret
	.size remove_wheel_weapon, . - remove_wheel_weapon
.endif

// Makes the player hold a weapon and retries until held.
.ifndef FROM_C_equip_player_weapon
	.section .text.equip_player_weapon,"ax",@progbits
	.globl equip_player_weapon
	.type equip_player_weapon,@function
equip_player_weapon:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov ebx, edi
	call get_player_person_handle
	lea rdi, [rbp - 80]
	mov qword ptr [rdi], rax
	mov qword ptr [rdi + 8], rdx
	call resolve_handle_pair
	lea r12, [rip + weapons_data_372ff0]
	mov edi, eax
	mov esi, ebx
	mov rdx, r12
	call read_item_record_values
	mov r14b, 1
	test al, al
	je .L7c89e
	movaps xmm0, xmmword ptr [rbp - 80]
	lea r15, [rbp - 128]
	movaps xmmword ptr [r15], xmm0
	mov qword ptr [r15 + 16], r12
	mov qword ptr [r15 + 24], 999229322
	mov qword ptr [r15 + 32], 0
	movabs rdi, 7962060103379339498
	mov rsi, r15
	mov edx, 4
	call call_game_native
	mov r13d, 30
	lea r12, [rbp - 56]
.L7c866:
	xor edi, edi
	call give_mods_frame_turn
	test al, al
	je .L7c89b
	call get_player_person_handle
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 48], rdx
	mov rdi, r12
	call resolve_handle_pair
	mov edi, eax
	mov esi, ebx
	mov rdx, r15
	call read_item_record_values
	test al, al
	je .L7c89e
	dec r13d
	jne .L7c866
.L7c89b:
	xor r14d, r14d
.L7c89e:
	mov eax, r14d
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size equip_player_weapon, . - equip_player_weapon
.endif

// Asks the game whether the player has a weapon.
.ifndef FROM_C_player_has_weapon
	.section .text.player_has_weapon,"ax",@progbits
	.globl player_has_weapon
	.type player_has_weapon,@function
player_has_weapon:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	xor ebx, ebx
	test edi, edi
	je .L7c90f
	mov r14d, edi
	call is_on_script_thread
	test al, al
	je .L7c90f
	call get_player_person_handle
	lea rsi, [rbp - 64]
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 8], rdx
	mov eax, r14d
	mov qword ptr [rsi + 16], rax
	xorps xmm0, xmm0
	movups xmmword ptr [rsi + 24], xmm0
	mov qword ptr [rsi + 40], 0
	movabs rdi, 8578186599933890512
	mov edx, 5
	call call_game_native
	xor ebx, ebx
	cmp byte ptr [rax], 0
	setne bl
.L7c90f:
	mov eax, ebx
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
	.size player_has_weapon, . - player_has_weapon
.endif

// Reads a named weapon statistic.
.ifndef FROM_C_get_weapon_stat
	.section .text.get_weapon_stat,"ax",@progbits
	.globl get_weapon_stat
	.type get_weapon_stat,@function
get_weapon_stat:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdx, rdx
	je .L7c972
	mov rbx, rdx
	mov r15d, edi
	mov rdi, rsi
	call find_weapon_stat_index
	test eax, eax
	je .L7c972
	lea rdx, [rbp - 28]
	xor r14d, r14d
	mov edi, r15d
	mov esi, eax
	xor ecx, ecx
	call read_weapon_stat_value
	test eax, eax
	jne .L7c975
	mov eax, dword ptr [rbp - 28]
	mov dword ptr [rbx], eax
	movd xmm0, eax
	subss xmm0, xmm0
	xorps xmm1, xmm1
	cmpeqss xmm1, xmm0
	movd r14d, xmm1
	and r14d, 1
	jmp .L7c975
.L7c972:
	xor r14d, r14d
.L7c975:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_weapon_stat, . - get_weapon_stat
.endif

// Maps a statistic name to its number.
.ifndef FROM_C_find_weapon_stat_index
	.section .text.find_weapon_stat_index,"ax",@progbits
	.globl find_weapon_stat_index
	.type find_weapon_stat_index,@function
find_weapon_stat_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	test rdi, rdi
	je .L7c9df
	mov r14, rdi
	mov ebx, 1
	lea r15, [rip + weapons_pointer_1ebeb8]
.L7c9a2:
	xor r12d, r12d
.L7c9a5:
	mov rsi, qword ptr [r12 + r15]
	mov rdi, r14
	call strcmp
	test eax, eax
	jne .L7c9cb
	mov edi, ebx
	call get_weapon_stat_definition
	mov rsi, qword ptr [rax]
	mov rdi, r14
	call strcmp
	test eax, eax
	je .L7c9e1
.L7c9cb:
	add r12, 8
	cmp r12, 32
	jne .L7c9a5
	lea eax, [rbx + 1]
	cmp ebx, 33
	mov ebx, eax
	jb .L7c9a2
.L7c9df:
	xor ebx, ebx
.L7c9e1:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_weapon_stat_index, . - find_weapon_stat_index
.endif

// Removes a changed weapon statistic.
.ifndef FROM_C_reset_weapon_stat
	.section .text.reset_weapon_stat,"ax",@progbits
	.globl reset_weapon_stat
	.type reset_weapon_stat,@function
reset_weapon_stat:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rsi
	mov ebx, edi
	mov rdi, rsi
	call find_weapon_stat_index
	test r14, r14
	je .L7ca0b
	xor ecx, ecx
	test eax, eax
	je .L7ca25
.L7ca0b:
	movabs rdi, 94846975954763
	mov esi, ebx
	mov edx, eax
	call restore_weapon_stats
	xor ecx, ecx
	test eax, eax
	setg cl
.L7ca25:
	mov eax, ecx
	pop rbx
	pop r14
	pop rbp
	ret
	.size reset_weapon_stat, . - reset_weapon_stat
.endif

// Returns zero.
.ifndef FROM_C_return_zero_sixth
	.section .text.return_zero_sixth,"ax",@progbits
	.globl return_zero_sixth
	.type return_zero_sixth,@function
return_zero_sixth:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_sixth, . - return_zero_sixth
.endif

// Returns zero.
.ifndef FROM_C_return_zero_seventh
	.section .text.return_zero_seventh,"ax",@progbits
	.globl return_zero_seventh
	.type return_zero_seventh,@function
return_zero_seventh:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_seventh, . - return_zero_seventh
.endif

// Returns -1.
.ifndef FROM_C_return_minus_one_weapon
	.section .text.return_minus_one_weapon,"ax",@progbits
	.globl return_minus_one_weapon
	.type return_minus_one_weapon,@function
return_minus_one_weapon:
	push rbp
	mov rbp, rsp
	mov eax, 4294967295
	pop rbp
	ret
	.size return_minus_one_weapon, . - return_minus_one_weapon
.endif

// Returns zero.
.ifndef FROM_C_return_zero_eighth
	.section .text.return_zero_eighth,"ax",@progbits
	.globl return_zero_eighth
	.type return_zero_eighth,@function
return_zero_eighth:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_eighth, . - return_zero_eighth
.endif

// Returns zero.
.ifndef FROM_C_return_zero_ninth
	.section .text.return_zero_ninth,"ax",@progbits
	.globl return_zero_ninth
	.type return_zero_ninth,@function
return_zero_ninth:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_ninth, . - return_zero_ninth
.endif

// Thread that keeps wheel weapons and reports chosen items.
.ifndef FROM_C_run_weapon_wheel_thread
	.section .text.run_weapon_wheel_thread,"ax",@progbits
	.globl run_weapon_wheel_thread
	.type run_weapon_wheel_thread,@function
run_weapon_wheel_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
.L7ca6b:
	call get_main_thread_block
	mov rdi, rax
	call switch_thread_block_start
	mov r14d, dword ptr [rip + weapons_int_372dd8]
	test r14d, r14d
	jle .L7cd5a
	mov rax, r14
	shl rax, 4
	xor ecx, ecx
	lea rdx, [rbp - 304]
	lea rdi, [rip + weapons_data_372de0]
.L7ca9f:
	mov esi, dword ptr [rcx + rdi]
	mov dword ptr [rdx], esi
	add rdx, 4
	add rcx, 16
	cmp rax, rcx
	jne .L7ca9f
	test r14d, r14d
	jle .L7cd63
	xor ebx, ebx
.L7cabc:
	mov eax, dword ptr [rip + weapons_int_372dd8]
	test eax, eax
	jle .L7cd45
	mov r13d, dword ptr [rbp + 4*rbx - 304]
	mov rdx, rdi
	xor ecx, ecx
.L7cad7:
	cmp dword ptr [rdx], r13d
	je .L7caed
	inc rcx
	add rdx, 16
	cmp rax, rcx
	jne .L7cad7
	jmp .L7cd45
.L7caed:
	test ecx, ecx
	js .L7cd45
	call get_player_person_handle
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 160], rax
	mov qword ptr [rbp - 48], rdx
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 144], r13
	lea rax, [rbp - 136]
	xorps xmm0, xmm0
	movups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	movabs rdi, 8578186599933890512
	lea rsi, [rbp - 160]
	mov edx, 5
	call call_game_native
	mov ecx, dword ptr [rip + weapons_int_372dd8]
	mov r12, -1
	lea r15, [rip + weapons_data_372de0]
	test ecx, ecx
	jle .L7cb7a
	mov rsi, r15
	xor edx, edx
.L7cb64:
	cmp dword ptr [rsi], r13d
	je .L7cb77
	inc rdx
	add rsi, 16
	cmp rcx, rdx
	jne .L7cb64
	jmp .L7cb7a
.L7cb77:
	mov r12, rdx
.L7cb7a:
	shl r12, 4
	cmp byte ptr [r12 + r15 + 5], 0
	je .L7cbad
	mov edi, r13d
	call equip_player_weapon
	test al, al
	mov rdi, r15
	je .L7cd45
	mov edi, r13d
	call remove_wheel_weapon
.L7cba1:
	lea rdi, [rip + weapons_data_372de0]
	jmp .L7cd45
.L7cbad:
	movzx eax, byte ptr [rax]
	mov qword ptr [rbp - 168], rax
	call get_game_tick_time
	lea rcx, [r12 + r15]
	add rcx, 8
	cmp qword ptr [rbp - 168], 0
	mov rdi, r15
	je .L7cbdc
	mov dword ptr [rcx], 0
	jmp .L7cd45
.L7cbdc:
	mov edx, dword ptr [rcx]
	test edx, edx
	jne .L7cbec
	cmp eax, 1
	mov edx, eax
	adc edx, 0
	mov dword ptr [rcx], edx
.L7cbec:
	mov ecx, eax
	sub ecx, edx
	cmp ecx, 3000
	jb .L7cd45
	lea rcx, [r12 + rdi]
	add rcx, 12
	mov edx, dword ptr [rcx]
	test edx, edx
	je .L7cc1a
	mov esi, eax
	sub esi, edx
	cmp esi, 5000
	jb .L7cd45
.L7cc1a:
	cmp eax, 1
	adc eax, 0
	mov dword ptr [rcx], eax
	mov rdi, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 48]
	call check_entity_exists
	lea rdi, [rip + weapons_data_372de0]
	test al, al
	je .L7cd45
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 160], rax
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 152], rax
	lea rax, [rbp - 80]
	mov qword ptr [rbp - 144], rax
	lea rax, [rbp - 136]
	movups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	movabs rdi, 5071020932822735796
	lea rsi, [rbp - 160]
	mov edx, 5
	call call_game_native
	mov r12d, dword ptr [rbp - 80]
	mov edi, r13d
	call give_weapon_to_player
	lea rdi, [rip + weapons_data_372de0]
	test eax, eax
	je .L7cd45
	mov eax, dword ptr [rip + weapons_int_372dd8]
	test eax, eax
	jle .L7ccdc
	lea rcx, [rip + weapons_data_372de4]
	xor edx, edx
.L7ccc1:
	cmp dword ptr [rcx - 4], r13d
	je .L7ccd5
	inc rdx
	add rcx, 16
	cmp rax, rdx
	jne .L7ccc1
	jmp .L7ccdc
.L7ccd5:
	test edx, edx
	js .L7ccdc
	mov byte ptr [rcx], 1
.L7ccdc:
	test r12, r12
	je .L7cd45
	cmp r12d, r13d
	je .L7cd45
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 160], rax
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 152], rax
	mov qword ptr [rbp - 144], r12
	mov ecx, 1
	mov qword ptr [rbp - 136], rcx
	lea rax, [rbp - 136]
	xorps xmm0, xmm0
	movaps xmmword ptr [rax + 8], xmm0
	mov qword ptr [rbp - 112], rcx
	movups xmmword ptr [rax + 32], xmm0
	movabs rdi, -6095477014569325235
	lea rsi, [rbp - 160]
	mov edx, 8
	call call_game_native
	jmp .L7cba1
.L7cd45:
	inc rbx
	cmp rbx, r14
	jne .L7cabc
	mov r14d, dword ptr [rip + weapons_int_372dd8]
	jmp .L7cd69
.L7cd5a:
	lea rdi, [rip + weapons_data_372de0]
	jmp .L7cd69
.L7cd63:
	mov r14d, 1
.L7cd69:
	mov ebx, dword ptr [rip + weapons_int_373004]
	test r14d, r14d
	je .L7cdd2
	call get_player_person_handle
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	mov qword ptr [rbp - 160], rax
	mov qword ptr [rbp - 152], rdx
	lea rax, [rbp - 80]
	mov qword ptr [rbp - 144], rax
	lea rax, [rbp - 136]
	movups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	movabs rdi, 5071020932822735796
	lea rsi, [rbp - 160]
	mov edx, 5
	call call_game_native
	lea rdi, [rip + weapons_data_372de0]
	mov eax, dword ptr [rbp - 80]
	jmp .L7cdd4
.L7cdd2:
	xor eax, eax
.L7cdd4:
	mov dword ptr [rip + weapons_int_373004], eax
	test ebx, ebx
	je .L7ce4b
	cmp eax, ebx
	je .L7ce4b
	mov ecx, dword ptr [rip + weapons_int_372dd8]
	test ecx, ecx
	jle .L7ce4b
	mov rsi, rdi
	xor edx, edx
.L7cdf1:
	cmp dword ptr [rsi], eax
	je .L7ce03
	inc rdx
	add rsi, 16
	cmp rcx, rdx
	jne .L7cdf1
	jmp .L7ce4b
.L7ce03:
	test edx, edx
	js .L7ce4b
	call get_game_tick_time
	sub eax, dword ptr [rip + weapons_int_372fe0]
	cmp eax, 2000
	jb .L7ce4b
	mov ecx, dword ptr [rip + weapons_int_373004]
	mov esi, 24
	lea rbx, [rbp - 160]
	mov rdi, rbx
	lea rdx, [rip + aKeyU_0]
	xor eax, eax
	call measure_text_length_import
	lea rdi, [rip + aWheelItemChose]
	mov rsi, rbx
	call export_queue_event
.L7ce4b:
	mov edi, 250
	call sleep_or_keep_waiting
	jmp .L7ca6b
	.size run_weapon_wheel_thread, . - run_weapon_wheel_thread
.endif

// Returns whether any weapon data entry can be listed.
.ifndef FROM_C_is_weapon_data_ready
	.section .text.is_weapon_data_ready,"ax",@progbits
	.globl is_weapon_data_ready
	.type is_weapon_data_ready,@function
is_weapon_data_ready:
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
	xor ebx, ebx
	call is_on_script_thread
	test al, al
	je .L9e686
	xor edi, edi
	xor esi, esi
	call list_record_ids
	xor ebx, ebx
	test eax, eax
	setg bl
.L9e686:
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
	mov eax, 1
	test r9, r9
	je inside_9e7ef
	.size is_weapon_data_ready, . - is_weapon_data_ready
.endif

// Fills descriptions of the 33 weapon stats.
.ifndef FROM_C_list_vise_weapon_stats
	.section .text.list_vise_weapon_stats,"ax",@progbits
	.globl list_vise_weapon_stats
	.type list_vise_weapon_stats,@function
list_vise_weapon_stats:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 168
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
	mov rbx, r9
	mov r14, rdx
	test rdx, rdx
	jne .L9e746
	test r8d, r8d
	jne .L9e79a
.L9e746:
	lea ecx, [r8 - 1]
	cmp ecx, 32
	mov r12d, 33
	cmovb r12d, r8d
	cmp r8d, 1
	jb .L9e795
	mov r13d, r12d
	xor ecx, ecx
	mov rdx, r14
.L9e765:
	cmp dword ptr [rdx], 104
	jb .L9e79a
	inc rcx
	add rdx, 104
	cmp rcx, r13
	jb .L9e765
	test r8d, r8d
	je .L9e795
	xor r15d, r15d
.L9e77e:
	inc r15
	mov edi, r15d
	mov rsi, r14
	call fill_weapon_stat_info
	add r14, 104
	cmp r15, r13
	jb .L9e77e
.L9e795:
	mov dword ptr [rbx], r12d
	xor eax, eax
.L9e79a:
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
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_9e7ef
inside_9e7ef:
	ret
	mov eax, 1
	test r8, r8
	je inside_9e921
	.size list_vise_weapon_stats, . - list_vise_weapon_stats
.endif

// Finds a weapon stat by name or alias and describes it.
.ifndef FROM_C_find_vise_weapon_stat
	.section .text.find_vise_weapon_stat,"ax",@progbits
	.globl find_vise_weapon_stat
	.type find_vise_weapon_stat,@function
find_vise_weapon_stat:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 160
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
	mov r14, rdx
	test rdx, rdx
	je .L9e8d1
	mov rbx, r8
	cmp dword ptr [r8], 104
	jb .L9e8d1
	cmp byte ptr [r14], 0
	je .L9e8d1
	mov r15d, 1
.L9e86e:
	mov edi, r15d
	call get_weapon_stat_definition
	mov rsi, qword ptr [rax]
	mov rdi, r14
	call strstr
	test eax, eax
	je .L9e8c4
	inc r15d
	cmp r15d, 34
	jne .L9e86e
	mov r15d, 8
	lea r12, [rip + weapons_pointer_1ed700]
.L9e89b:
	mov rsi, qword ptr [r15 + r12 - 8]
	mov rdi, r14
	call strstr
	test eax, eax
	je .L9e8c0
	add r15, 16
	cmp r15, 184
	jne .L9e89b
	mov eax, 6
	jmp .L9e8d1
.L9e8c0:
	mov r15d, dword ptr [r15 + r12]
.L9e8c4:
	mov edi, r15d
	mov rsi, rbx
	call fill_weapon_stat_info
	xor eax, eax
.L9e8d1:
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	.globl inside_9e921
inside_9e921:
	ret
	.size find_vise_weapon_stat, . - find_vise_weapon_stat
.endif

// Copies the list of weapons up to a limit.
.ifndef FROM_C_list_vise_weapons
	.section .text.list_vise_weapons,"ax",@progbits
	.globl list_vise_weapons
	.type list_vise_weapons,@function
list_vise_weapons:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 160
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
	mov r14d, 1
	test r9, r9
	je .L9e9ce
	mov rbx, r9
	mov r15d, r8d
	mov r12, rdx
	test rdx, rdx
	jne .L9e993
	test r15d, r15d
	jne .L9e9ce
.L9e993:
	mov r14d, 7
	call is_on_script_thread
	test al, al
	je .L9e9ce
	mov esi, 4096
	cmp r15d, esi
	cmovb esi, r15d
	mov rdi, r12
	call list_record_ids
	test eax, eax
	je .L9e9ce
	cmp eax, r15d
	mov ecx, r15d
	cmovb ecx, eax
	test r15d, r15d
	cmove ecx, eax
	mov dword ptr [rbx], ecx
	xor r14d, r14d
.L9e9ce:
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size list_vise_weapons, . - list_vise_weapons
.endif

// Reads one stat of a weapon.
.ifndef FROM_C_get_vise_weapon_stat
	.section .text.get_vise_weapon_stat,"ax",@progbits
	.globl get_vise_weapon_stat
	.type get_vise_weapon_stat,@function
get_vise_weapon_stat:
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
	mov esi, r8d
	mov edi, edx
	mov rdx, r9
	xor ecx, ecx
	call read_weapon_stat_if_set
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
	.size get_vise_weapon_stat, . - get_vise_weapon_stat
.endif

// Unsure: second reader of one weapon stat.
.ifndef FROM_C_get_vise_weapon_base_stat
	.section .text.get_vise_weapon_base_stat,"ax",@progbits
	.globl get_vise_weapon_base_stat
	.type get_vise_weapon_base_stat,@function
get_vise_weapon_base_stat:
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
	mov esi, r8d
	mov edi, edx
	mov rdx, r9
	mov ecx, 1
	call read_weapon_stat_if_set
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
	.size get_vise_weapon_base_stat, . - get_vise_weapon_base_stat
.endif

// Changes a weapon stat for a plugin and counts failures.
.ifndef FROM_C_set_vise_weapon_stat
	.section .text.set_vise_weapon_stat,"ax",@progbits
	.globl set_vise_weapon_stat
	.type set_vise_weapon_stat,@function
set_vise_weapon_stat:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 184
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
	mov r12d, 1
	test rdx, rdx
	je .L9ebdd
	mov r14d, r8d
	test r8d, r8d
	je .L9ebdd
	mov ebx, r9d
	lea eax, [rbx - 1]
	cmp eax, 32
	ja .L9ebdd
	mov r13, qword ptr [rbp + 48]
	test r13, r13
	je .L9ebdd
	cmp dword ptr [r13], 24
	jae .L9ec36
.L9ebdd:
	mov eax, r12d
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
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L9ec36:
	mov r15, rdx
	mov eax, dword ptr [r13 + 4]
	mov dword ptr [rbp - 228], eax
	mov edi, ebx
	call get_weapon_stat_definition
	cmp dword ptr [rbp + 56], 1
	ja .L9ebdd
	movzx eax, byte ptr [rax + 9]
	cmp dword ptr [rbp - 228], eax
	jne .L9ebdd
	mov edi, ebx
	call get_weapon_stat_definition
	movzx ecx, byte ptr [rax + 9]
	cmp ecx, 1
	je .L9ec78
	test ecx, ecx
	jne .L9ec7e
	cvtss2sd xmm0, dword ptr [r13 + 8]
	jmp .L9ec8b
.L9ec78:
	add r13, 12
	jmp .L9ec82
.L9ec7e:
	add r13, 16
.L9ec82:
	mov edx, dword ptr [r13]
	cvtsi2sd xmm0, rdx
.L9ec8b:
	movaps xmm1, xmmword ptr [rip + block_16b0e0]
	andps xmm1, xmm0
	ucomisd xmm1, qword ptr [rip + long_16d0d0]
	je .L9ebdd
	movsd xmm1, qword ptr [rax + 16]
	cmp dword ptr [rbp + 56], 0
	je .L9ecb5
	movsd xmm2, qword ptr [rax + 24]
	jmp .L9ecce
.L9ecb5:
	ucomisd xmm1, xmm0
	ja .L9ebdd
	movsd xmm2, qword ptr [rax + 24]
	ucomisd xmm0, xmm2
	ja .L9ebdd
.L9ecce:
	minsd xmm2, xmm0
	cmpltsd xmm0, xmm1
	movapd xmm3, xmm0
	andnpd xmm3, xmm2
	andpd xmm0, xmm1
	orpd xmm0, xmm3
	xorps xmm1, xmm1
	cvtsd2ss xmm1, xmm0
	xor eax, eax
	cvttsd2si edx, xmm0
	cmp cl, 2
	cmovne edx, eax
	cmp cl, 1
	cvttsd2si rax, xmm0
	cmovne eax, edx
	test cl, cl
	movd ecx, xmm1
	cmovne ecx, eax
	mov rdi, r15
	mov esi, r14d
	mov edx, ebx
	call write_weapon_stat
	cmp eax, 1
	adc qword ptr [rip + weapons_long_3b93c0], 0
	mov r12d, 7
	cmp eax, 5
	ja .L9ebdd
	mov eax, eax
	lea rcx, [rip + weapons_data_1bb3e4]
	mov r12d, dword ptr [rcx + 4*rax]
	jmp .L9ebdd
	.size set_vise_weapon_stat, . - set_vise_weapon_stat
.endif

// Restores one changed weapon stat.
.ifndef FROM_C_restore_vise_weapon_stat
	.section .text.restore_vise_weapon_stat,"ax",@progbits
	.globl restore_vise_weapon_stat
	.type restore_vise_weapon_stat,@function
restore_vise_weapon_stat:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 160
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
	mov ebx, 1
	test rdx, rdx
	je .L9edec
	mov r15d, r8d
	test r8d, r8d
	je .L9edec
	mov r14d, r9d
	lea eax, [r14 - 1]
	cmp eax, 32
	ja .L9edec
	mov r12, rdx
	mov ebx, 7
	call is_on_script_thread
	test al, al
	je .L9edec
	mov rdi, r12
	mov esi, r15d
	mov edx, r14d
	call restore_weapon_stats
	cdqe
	add qword ptr [rip + weapons_long_3b93c8], rax
	xor ecx, ecx
	test eax, eax
	mov ebx, 6
	cmovne ebx, ecx
.L9edec:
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	test rdx, rdx
	je inside_9eee8
	.size restore_vise_weapon_stat, . - restore_vise_weapon_stat
.endif

// Restores all changes of one weapon.
.ifndef FROM_C_restore_vise_weapon_stats
	.section .text.restore_vise_weapon_stats,"ax",@progbits
	.globl restore_vise_weapon_stats
	.type restore_vise_weapon_stats,@function
restore_vise_weapon_stats:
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
	mov rdi, rdx
	xor esi, esi
	xor edx, edx
	call restore_weapon_stats
	movsxd rcx, eax
	add qword ptr [rip + weapons_long_3b93c8], rcx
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
	.globl inside_9eee8
inside_9eee8:
	xor eax, eax
	ret
	.size restore_vise_weapon_stats, . - restore_vise_weapon_stats
.endif

// Restores every changed weapon stat.
.ifndef FROM_C_restore_all_weapon_stats
	.section .text.restore_all_weapon_stats,"ax",@progbits
	.globl restore_all_weapon_stats
	.type restore_all_weapon_stats,@function
restore_all_weapon_stats:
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
	xor edi, edi
	xor esi, esi
	xor edx, edx
	call restore_weapon_stats
	cdqe
	add qword ptr [rip + weapons_long_3b93c8], rax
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
	.size restore_all_weapon_stats, . - restore_all_weapon_stats
.endif

// Fills counts of weapons, changes, writes and failures.
.ifndef FROM_C_get_weapon_stat_statistics
	.section .text.get_weapon_stat_statistics,"ax",@progbits
	.globl get_weapon_stat_statistics
	.type get_weapon_stat_statistics,@function
get_weapon_stat_statistics:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 168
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
	mov ebx, 1
	test rdx, rdx
	je .L9f05e
	mov r14, rdx
	cmp dword ptr [rdx], 56
	jb .L9f05e
	xor ebx, ebx
	call is_on_script_thread
	mov r15d, 0
	test al, al
	je .L9f009
	xor edi, edi
	xor esi, esi
	call list_record_ids
	mov r15d, eax
.L9f009:
	call count_weapon_stat_changes
	xor ecx, ecx
	test r15d, r15d
	setg cl
	mov r8, qword ptr [rip + weapons_long_3b93b8]
	mov r9, qword ptr [rip + weapons_long_3b93c0]
	mov r10, qword ptr [rip + weapons_long_3b93c8]
	mov dword ptr [r14], 56
	mov dword ptr [r14 + 4], ecx
	mov dword ptr [r14 + 8], r15d
	mov dword ptr [r14 + 12], eax
	shr rax, 32
	mov dword ptr [r14 + 16], eax
	mov dword ptr [r14 + 20], edx
	mov qword ptr [r14 + 24], r8
	mov qword ptr [r14 + 32], r9
	mov qword ptr [r14 + 40], r10
	mov qword ptr [r14 + 48], 0
.L9f05e:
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
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size get_weapon_stat_statistics, . - get_weapon_stat_statistics
.endif

// Fills a structure with a stat's name and type.
.ifndef FROM_C_fill_weapon_stat_info
	.section .text.fill_weapon_stat_info,"ax",@progbits
	.globl fill_weapon_stat_info
	.type fill_weapon_stat_info,@function
fill_weapon_stat_info:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14d, edi
	call get_weapon_stat_definition
	xorps xmm0, xmm0
	movups xmmword ptr [rbx], xmm0
	movups xmmword ptr [rbx + 16], xmm0
	movups xmmword ptr [rbx + 32], xmm0
	movups xmmword ptr [rbx + 48], xmm0
	movups xmmword ptr [rbx + 64], xmm0
	movups xmmword ptr [rbx + 80], xmm0
	mov qword ptr [rbx + 96], 0
	movzx ecx, byte ptr [rax + 8]
	cmp ecx, 6
	ja .L9f0f8
	xor edx, edx
	mov esi, 67
	bt esi, ecx
	jb .L9f102
.L9f0f8:
	xor edx, edx
	cmp ecx, 7
	setne dl
	add edx, edx
.L9f102:
	movzx esi, byte ptr [rax + 9]
	movzx edi, word ptr [rax + 10]
	cmp r14d, 33
	mov r8d, 1
	cmovne r8d, edx
	movups xmm0, xmmword ptr [rax + 16]
	mov dword ptr [rbx], 104
	mov dword ptr [rbx + 4], r14d
	mov dword ptr [rbx + 8], esi
	mov dword ptr [rbx + 12], ecx
	mov dword ptr [rbx + 16], edi
	mov dword ptr [rbx + 20], r8d
	movups xmmword ptr [rbx + 24], xmm0
	lea rdi, [rbx + 40]
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 40], xmm0
	movups xmmword ptr [rbx + 56], xmm0
	movups xmmword ptr [rbx + 72], xmm0
	movups xmmword ptr [rbx + 88], xmm0
	mov rsi, qword ptr [rax]
	pop rbx
	pop r14
	pop rbp
	jmp copy_string_bounded_import
	.size fill_weapon_stat_info, . - fill_weapon_stat_info
.endif

// Reads a stat only when the output is given.
.ifndef FROM_C_read_weapon_stat_if_set
	.section .text.read_weapon_stat_if_set,"ax",@progbits
	.globl read_weapon_stat_if_set
	.type read_weapon_stat_if_set,@function
read_weapon_stat_if_set:
	mov eax, 1
	test rdx, rdx
	je inside_9f239
	.size read_weapon_stat_if_set, . - read_weapon_stat_if_set
.endif

// Reads a weapon stat into a typed value structure.
.ifndef FROM_C_read_weapon_stat
	.section .text.read_weapon_stat,"ax",@progbits
	.globl read_weapon_stat
	.type read_weapon_stat,@function
read_weapon_stat:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov r14, rdx
	mov ebx, esi
	lea edx, [rbx - 1]
	cmp edx, 32
	ja .L9f22f
	test edi, edi
	je .L9f22f
	cmp dword ptr [r14], 24
	jb .L9f22f
	lea rdx, [rbp - 28]
	mov dword ptr [rdx], 0
	movzx ecx, cl
	mov esi, ebx
	call read_weapon_stat_value
	cmp eax, 5
	ja .L9f1ca
	mov ecx, eax
	lea rdx, [rip + jpt_9F1C1]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	mov eax, 6
	jmp .L9f22f
.L9f1ca:
	mov eax, 7
	jmp .L9f22f
	mov r15d, dword ptr [rbp - 28]
	xorps xmm0, xmm0
	movups xmmword ptr [r14 + 4], xmm0
	mov dword ptr [r14 + 20], 0
	mov dword ptr [r14], 24
	mov edi, ebx
	call get_weapon_stat_definition
	movzx eax, byte ptr [rax + 9]
	mov dword ptr [r14 + 4], eax
	inc qword ptr [rip + weapons_long_3b93b8]
	lea rax, [r14 + 8]
	mov qword ptr [rbp - 64], rax
	lea rax, [r14 + 12]
	mov qword ptr [rbp - 56], rax
	add r14, 16
	mov qword ptr [rbp - 48], r14
	mov edi, ebx
	call get_weapon_stat_definition
	movzx eax, byte ptr [rax + 9]
	mov rax, qword ptr [rbp + 8*rax - 64]
	mov dword ptr [rax], r15d
	xor eax, eax
.L9f22f:
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	.globl inside_9f239
inside_9f239:
	ret
	.size read_weapon_stat, . - read_weapon_stat
.endif

// Returns the table row of a weapon stat number.
.ifndef FROM_C_get_weapon_stat_definition
	.section .text.get_weapon_stat_definition,"ax",@progbits
	.globl get_weapon_stat_definition
	.type get_weapon_stat_definition,@function
get_weapon_stat_definition:
	push rbp
	mov rbp, rsp
	movsxd rax, edi
	shl rax, 5
	lea rcx, [rip + weapons_pointer_1ed7c0]
	add rax, rcx
	add rax, -32
	pop rbp
	ret
	.size get_weapon_stat_definition, . - get_weapon_stat_definition
.endif

// Returns a stat's current or remembered original value.
.ifndef FROM_C_read_weapon_stat_value
	.section .text.read_weapon_stat_value,"ax",@progbits
	.globl read_weapon_stat_value
	.type read_weapon_stat_value,@function
read_weapon_stat_value:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14d, ecx
	mov rbx, rdx
	lea rdx, [rbp - 24]
	call locate_weapon_stat
	test eax, eax
	jne .La1bc8
	mov rcx, qword ptr [rbp - 24]
	xor eax, eax
	test r14b, r14b
	je .La1bb7
	mov esi, dword ptr [rip + weapons_int_3bf5d0]
	lea edx, [rsi + 1]
	shl rsi, 5
	add rsi, qword ptr [rip + weapons_long_3bf5d8]
.La1ba2:
	dec edx
	test edx, edx
	jle .La1bb7
	lea rdi, [rsi - 32]
	cmp qword ptr [rsi - 8], rcx
	mov rsi, rdi
	jne .La1ba2
	jmp .La1bb9
.La1bb7:
	xor edi, edi
.La1bb9:
	lea rdx, [rdi + 20]
	test rdi, rdi
	cmove rdx, rcx
	mov ecx, dword ptr [rdx]
	mov dword ptr [rbx], ecx
.La1bc8:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size read_weapon_stat_value, . - read_weapon_stat_value
.endif

// Finds the memory address of a weapon's stat.
.ifndef FROM_C_locate_weapon_stat
	.section .text.locate_weapon_stat,"ax",@progbits
	.globl locate_weapon_stat
	.type locate_weapon_stat,@function
locate_weapon_stat:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14d, esi
	lea eax, [r14 - 34]
	cmp eax, -33
	jae .La1bf8
.La1bee:
	mov ebx, 3
	jmp .La1eee
.La1bf8:
	mov r12, rdx
	mov r15d, edi
	mov ebx, 1
	call is_on_script_thread
	test al, al
	je .La1eee
	xor edi, edi
	xor esi, esi
	call list_record_ids
	test eax, eax
	je .La1eee
	mov qword ptr [rbp - 56], r12
	mov edi, r15d
	call find_record_by_id
	test rax, rax
	je .La1c80
	mov r12, rax
	dec r14d
	shl r14, 5
	lea rax, [rip + weapons_pointer_1ed7c0]
	movzx eax, byte ptr [r14 + rax + 8]
	mov qword ptr [rbp - 64], rax
	lea rbx, [r12 + 16]
	mov esi, 8
	mov rdi, rbx
	call is_memory_readable
	test al, al
	je .La1c8a
	mov rax, qword ptr [rbx]
	xor ecx, ecx
	test al, 3
	mov r13d, 0
	cmove r13, rax
	cmp rax, 65536
	cmovb r13, rcx
	jmp .La1c8d
.La1c80:
	mov ebx, 2
	jmp .La1eee
.La1c8a:
	xor r13d, r13d
.La1c8d:
	lea rbx, [r12 + 264]
	mov esi, 8
	mov rdi, rbx
	call is_memory_readable
	test al, al
	je .La1cc2
	mov rax, qword ptr [rbx]
	xor ecx, ecx
	test al, 3
	mov edi, 0
	cmove rdi, rax
	cmp rax, 65536
	cmovb rdi, rcx
	jmp .La1cc4
.La1cc2:
	xor edi, edi
.La1cc4:
	mov qword ptr [rbp - 48], r13
	lea rsi, [r12 + 272]
	call read_weapon_info_pointer
	mov rbx, rax
	test rax, rax
	je .La1d10
	lea r13, [rbx + 16]
	mov esi, 8
	mov rdi, r13
	call is_memory_readable
	test al, al
	je .La1d10
	mov rax, qword ptr [r13]
	xor ecx, ecx
	test al, 3
	mov r13d, 0
	cmove r13, rax
	cmp rax, 65536
	cmovb r13, rcx
	jmp .La1d13
.La1d10:
	xor r13d, r13d
.La1d13:
	mov rcx, qword ptr [rbp - 64]
	dec ecx
	cmp ecx, 6
	ja .La1bee
	lea rax, [rip + jpt_A1D30]
	movsxd rcx, dword ptr [rax + 4*rcx]
	add rcx, rax
	jmp rcx
	mov r13, qword ptr [rbp - 48]
	jmp .La1eb6
	test rbx, rbx
	je .La1bee
	add rbx, 48
	mov esi, 8
	mov rdi, rbx
	call is_memory_readable
	test al, al
	je .La1bee
	mov rbx, qword ptr [rbx]
	cmp rbx, 65536
	jb .La1bee
	mov eax, ebx
	and eax, 3
	jne .La1bee
	add rbx, 16
	mov esi, 8
	mov rdi, rbx
	call is_memory_readable
	test al, al
	je .La1bee
	mov rax, qword ptr [rbx]
	cmp rax, 65536
	jb .La1bee
	mov ecx, eax
	and ecx, 3
	je .La1e8c
	jmp .La1bee
	mov edi, r15d
	call get_validated_float_record
	test rax, rax
	je .La1bee
	mov r13, rax
	add r13, -4
	jmp .La1eb6
	add r12, 224
	mov esi, 8
	mov rdi, r12
	call is_memory_readable
	test al, al
	je .La1bee
	mov rdi, qword ptr [r12]
	cmp rdi, 65536
	jb .La1bee
	mov eax, edi
	and eax, 3
	jne .La1bee
	lea rsi, [rdi + 8]
	call read_weapon_info_pointer
	mov r13, rax
	jmp .La1eb6
	test r13, r13
	je .La1e46
	add r13, 232
	mov esi, 8
	mov rdi, r13
	call is_memory_readable
	test al, al
	je .La1e46
	mov rax, qword ptr [r13]
	cmp rax, 65536
	jb .La1e46
	mov ecx, eax
	and ecx, 3
	je .La1e8c
.La1e46:
	mov r13, qword ptr [rbp - 48]
	test r13, r13
	je .La1bee
	add r13, 404
	jmp .La1eb6
	test r13, r13
	je .La1ea2
	add r13, 256
	mov esi, 8
	mov rdi, r13
	call is_memory_readable
	test al, al
	je .La1ea2
	mov rax, qword ptr [r13]
	cmp rax, 65536
	jb .La1ea2
	mov ecx, eax
	and ecx, 3
	jne .La1ea2
.La1e8c:
	lea rcx, [rip + weapons_pointer_1ed7c0]
	movzx r13d, word ptr [r14 + rcx + 10]
	add r13, rax
	mov r15, qword ptr [rbp - 56]
	jmp .La1ed3
.La1ea2:
	mov r13, qword ptr [rbp - 48]
	test r13, r13
	je .La1bee
	add r13, 208
.La1eb6:
	test r13, r13
	mov r15, qword ptr [rbp - 56]
	je .La1bee
	lea rax, [rip + weapons_pointer_1ed7c0]
	movzx eax, word ptr [r14 + rax + 10]
	add r13, rax
.La1ed3:
	mov esi, 4
	mov rdi, r13
	call is_memory_readable
	mov ebx, 3
	test al, al
	je .La1eee
	mov qword ptr [r15], r13
	xor ebx, ebx
.La1eee:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size locate_weapon_stat, . - locate_weapon_stat
.endif

// Writes a stat and remembers the original for restoring.
.ifndef FROM_C_write_weapon_stat
	.section .text.write_weapon_stat,"ax",@progbits
	.globl write_weapon_stat
	.type write_weapon_stat,@function
write_weapon_stat:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r12d, ecx
	mov r13d, edx
	mov qword ptr [rbp - 64], rdi
	lea rdx, [rbp - 88]
	mov dword ptr [rbp - 56], esi
	mov edi, esi
	mov esi, r13d
	call locate_weapon_stat
	test eax, eax
	jne .La20d2
	mov rbx, qword ptr [rbp - 88]
	mov esi, 4
	mov rdi, rbx
	call is_memory_writable
	mov ecx, eax
	mov eax, 3
	test cl, cl
	je .La20d2
	mov r14d, dword ptr [rip + weapons_int_3bf5d0]
	cmp r14d, dword ptr [rip + weapons_int_3bf5d4]
	mov qword ptr [rbp - 80], rbx
	jne .La1fd7
	lea eax, [r14 + r14]
	test r14d, r14d
	mov r15d, 64
	cmovne r15d, eax
	movsxd rdi, r15d
	shl rdi, 5
	call malloc
	test rax, rax
	je .La20e1
	movsxd r14, dword ptr [rip + weapons_int_3bf5d0]
	mov rbx, qword ptr [rip + weapons_long_3bf5d8]
	test r14, r14
	mov qword ptr [rbp - 48], rax
	je .La1fb7
	mov rdx, r14
	shl rdx, 5
	mov rdi, qword ptr [rbp - 48]
	mov rsi, rbx
	call memcpy_import
.La1fb7:
	mov rdi, rbx
	call free
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rip + weapons_long_3bf5d8], rcx
	mov dword ptr [rip + weapons_int_3bf5d4], r15d
	mov rbx, qword ptr [rbp - 80]
	jmp .La1fde
.La1fd7:
	mov rcx, qword ptr [rip + weapons_long_3bf5d8]
.La1fde:
	mov r15d, r14d
	mov rax, r15
	shl rax, 5
	mov rdx, rcx
	mov qword ptr [rbp - 48], rcx
	lea rdx, [rcx + rax]
	lea ecx, [r14 + 1]
	mov edi, dword ptr [rbp - 56]
.La1ffa:
	dec ecx
	test ecx, ecx
	jle .La200f
	lea rsi, [rdx - 32]
	cmp qword ptr [rdx - 8], rbx
	mov rdx, rsi
	jne .La1ffa
	jmp .La2011
.La200f:
	xor esi, esi
.La2011:
	mov dword ptr [rbp - 52], r13d
	mov dword ptr [rbp - 72], r12d
	lea rcx, [rsi + 20]
	test rsi, rsi
	cmove rcx, rbx
	mov ecx, dword ptr [rcx]
	mov dword ptr [rbp - 68], ecx
	test r14d, r14d
	jle .La208f
	mov rcx, qword ptr [rbp - 48]
	lea rbx, [rax + rcx]
	add rbx, -32
	inc r15
	mov r13d, r14d
	neg r13d
	mov rcx, qword ptr [rbp - 64]
.La2047:
	cmp qword ptr [rbx], rcx
	jne .La207d
	cmp dword ptr [rbx + 8], edi
	jne .La207d
	mov eax, dword ptr [rbp - 52]
	cmp dword ptr [rbx + 12], eax
	jne .La207d
	lea rsi, [rbx + 32]
	lea r12d, [r14 - 1]
	add r14d, r13d
	movsxd rdx, r14d
	shl rdx, 5
	mov rdi, rbx
	call memmove
	mov rcx, qword ptr [rbp - 64]
	mov edi, dword ptr [rbp - 56]
	mov r14d, r12d
.La207d:
	add rbx, -32
	dec r15
	inc r13d
	cmp r15, 1
	jg .La2047
	jmp .La2093
.La208f:
	mov rcx, qword ptr [rbp - 64]
.La2093:
	lea eax, [r14 + 1]
	mov dword ptr [rip + weapons_int_3bf5d0], eax
	movsxd rax, r14d
	shl rax, 5
	mov rsi, qword ptr [rbp - 48]
	mov qword ptr [rsi + rax], rcx
	mov dword ptr [rsi + rax + 8], edi
	mov ecx, dword ptr [rbp - 52]
	mov dword ptr [rsi + rax + 12], ecx
	mov ecx, dword ptr [rbp - 72]
	mov dword ptr [rsi + rax + 16], ecx
	mov edx, dword ptr [rbp - 68]
	mov dword ptr [rsi + rax + 20], edx
	mov rdx, qword ptr [rbp - 80]
	mov qword ptr [rsi + rax + 24], rdx
	mov dword ptr [rdx], ecx
	xor eax, eax
.La20d2:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La20e1:
	mov eax, 5
	jmp .La20d2
	.size write_weapon_stat, . - write_weapon_stat
.endif

// Writes originals back for matching changes and returns how many.
.ifndef FROM_C_restore_weapon_stats
	.section .text.restore_weapon_stats,"ax",@progbits
	.globl restore_weapon_stats
	.type restore_weapon_stats,@function
restore_weapon_stats:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov ebx, edx
	mov dword ptr [rbp - 44], esi
	mov qword ptr [rbp - 72], rdi
	mov r14d, dword ptr [rip + weapons_int_3bf5d0]
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	call is_on_script_thread
	test al, al
	je .La2275
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	mov dword ptr [rbp - 60], ebx
.La2125:
	mov rax, r14
	test eax, eax
	jle .La2275
	lea r14, [rax - 1]
	mov rsi, qword ptr [rip + weapons_long_3bf5d8]
	mov rcx, r14
	shl rcx, 5
	lea r15, [rsi + rcx]
	mov r12d, dword ptr [rsi + rcx + 8]
	mov r9d, dword ptr [rsi + rcx + 12]
	mov r8d, dword ptr [rsi + rcx + 20]
	mov r13, qword ptr [rsi + rcx + 24]
	mov rdi, qword ptr [rbp - 72]
	test rdi, rdi
	je .La2180
	mov edx, dword ptr [rbp - 44]
	test edx, edx
	sete cl
	cmp r12d, edx
	sete dl
	cmp qword ptr [r15], rdi
	jne .La21fd
	or cl, dl
	jne .La218c
	jmp .La21fd
.La2180:
	cmp dword ptr [rbp - 44], 0
	je .La218c
	cmp r12d, dword ptr [rbp - 44]
	jne .La21fd
.La218c:
	test ebx, ebx
	je .La2195
	cmp r9d, ebx
	jne .La21fd
.La2195:
	mov dword ptr [rbp - 64], r9d
	mov dword ptr [rbp - 48], r8d
	mov ecx, dword ptr [rip + weapons_int_3bf5d0]
	mov rdx, rcx
	shl rdx, 5
	add rdx, rsi
	lea edi, [rcx + 1]
.La21b0:
	dec edi
	test edi, edi
	jle .La21c5
	lea rbx, [rdx - 32]
	cmp qword ptr [rdx - 8], r13
	mov rdx, rbx
	jne .La21b0
	jmp .La21c7
.La21c5:
	xor ebx, ebx
.La21c7:
	mov rdx, rax
	shl rdx, 5
	add rsi, rdx
	lea edx, [rcx - 1]
	mov dword ptr [rip + weapons_int_3bf5d0], edx
	sub ecx, eax
	movsxd rdx, ecx
	shl rdx, 5
	mov rdi, r15
	call memmove
	cmp rbx, r15
	je .La220c
.La21f0:
	mov rax, qword ptr [rbp - 56]
	inc eax
	mov qword ptr [rbp - 56], rax
	mov ebx, dword ptr [rbp - 60]
.La21fd:
	call is_on_script_thread
	test al, al
	jne .La2125
	jmp .La2275
.La220c:
	mov edi, r12d
	mov esi, dword ptr [rbp - 64]
	lea rdx, [rbp - 80]
	call locate_weapon_stat
	test eax, eax
	jne .La21f0
	cmp qword ptr [rbp - 80], r13
	jne .La21f0
	mov ecx, dword ptr [rip + weapons_int_3bf5d0]
	mov rdx, qword ptr [rip + weapons_long_3bf5d8]
	lea eax, [rcx + 1]
	shl rcx, 5
	add rcx, rdx
	add rcx, 16
.La2240:
	dec eax
	test eax, eax
	jle .La2258
	lea rdx, [rcx - 32]
	cmp qword ptr [rcx - 24], r13
	mov rcx, rdx
	jne .La2240
	mov eax, dword ptr [rdx]
	mov dword ptr [rbp - 48], eax
.La2258:
	mov esi, 4
	mov rdi, r13
	call is_memory_writable
	test al, al
	je .La21f0
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [r13], eax
	jmp .La21f0
.La2275:
	mov rax, qword ptr [rbp - 56]
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_weapon_stats, . - restore_weapon_stats
.endif

// Counts changes only when there are some.
.ifndef FROM_C_count_weapon_stat_changes
	.section .text.count_weapon_stat_changes,"ax",@progbits
	.globl count_weapon_stat_changes
	.type count_weapon_stat_changes,@function
count_weapon_stat_changes:
	mov ecx, dword ptr [rip + weapons_int_3bf5d0]
	test ecx, ecx
	jle inside_a232f
	.size count_weapon_stat_changes, . - count_weapon_stat_changes
.endif

// Counts changed records and distinct weapons.
.ifndef FROM_C_tally_weapon_stat_changes
	.section .text.tally_weapon_stat_changes,"ax",@progbits
	.globl tally_weapon_stat_changes
	.type tally_weapon_stat_changes,@function
tally_weapon_stat_changes:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rsi, qword ptr [rip + weapons_long_3bf5d8]
	xor edi, edi
	xor r8d, r8d
	xor edx, edx
	xor eax, eax
.La22ad:
	test r8, r8
	je .La2305
	mov r10, r8
	shl r10, 5
	lea r9, [rsi + r10]
	lea r11, [rsi + r10]
	add r11, 24
	mov r10b, 1
	xor ebx, ebx
	mov r14b, 1
.La22cd:
	test r14b, 1
	je .La22e0
	mov r14, qword ptr [rsi + rbx]
	cmp r14, qword ptr [r9]
	setne r14b
	jmp .La22e3
.La22e0:
	xor r14d, r14d
.La22e3:
	test r10b, 1
	je .La22f7
	mov r10, qword ptr [rsi + rbx + 24]
	cmp r10, qword ptr [r11]
	setne r10b
	jmp .La22fa
.La22f7:
	xor r10d, r10d
.La22fa:
	add rbx, 32
	cmp rdi, rbx
	jne .La22cd
	jmp .La230b
.La2305:
	mov r14b, 1
	mov r10b, 1
.La230b:
	movzx r9d, r14b
	add edx, r9d
	movzx r9d, r10b
	add eax, r9d
	inc r8
	add rdi, 32
	cmp r8, rcx
	jne .La22ad
	shl rax, 32
	pop rbx
	pop r14
	pop rbp
	jmp .La2333
	.globl inside_a232f
inside_a232f:
	xor eax, eax
	xor edx, edx
.La2333:
	or rax, rcx
	ret
	.size tally_weapon_stat_changes, . - tally_weapon_stat_changes
.endif

// Forwards to the pointer check when the address is set.
.ifndef FROM_C_read_weapon_info_pointer
	.section .text.read_weapon_info_pointer,"ax",@progbits
	.globl read_weapon_info_pointer
	.type read_weapon_info_pointer,@function
read_weapon_info_pointer:
	test rdi, rdi
	.byte 0x74,0x5b
	.size read_weapon_info_pointer, . - read_weapon_info_pointer
.endif

// Returns a readable pointer of a non empty array.
.ifndef FROM_C_get_checked_array_pointer
	.section .text.get_checked_array_pointer,"ax",@progbits
	.globl get_checked_array_pointer
	.type get_checked_array_pointer,@function
get_checked_array_pointer:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rsi
	mov rbx, rdi
	mov esi, 2
	mov rdi, r14
	call is_memory_readable
	test al, al
	je .La2390
	cmp word ptr [r14], 0
	je .La2390
	mov esi, 8
	mov rdi, rbx
	call is_memory_readable
	test al, al
	je .La2390
	mov rcx, qword ptr [rbx]
	xor edx, edx
	test cl, 3
	mov eax, 0
	cmove rax, rcx
	cmp rcx, 65536
	cmovb rax, rdx
	jmp .La2392
.La2390:
	xor eax, eax
.La2392:
	pop rbx
	pop r14
	pop rbp
	ret
	.globl inside_a2397
inside_a2397:
	xor eax, eax
	ret
	.size get_checked_array_pointer, . - get_checked_array_pointer
.endif
