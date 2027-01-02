// The exact code of menu/menu_navigation.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Maps a row in a list page to the option table index, skipping unavailable entries.
.ifndef FROM_C_map_row_to_option_index
	.section .text.map_row_to_option_index,"ax",@progbits
	.globl map_row_to_option_index
	.type map_row_to_option_index,@function
map_row_to_option_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov ebx, esi
	cmp edi, 26
	jb .Lfcd5f
	not ebx
	sar ebx, 31
.Lfcd58:
	mov eax, ebx
	jmp .Lfce36
.Lfcd5f:
	mov eax, edi
	lea rcx, [rip + text_26ea10]
	imul rax, rax, 12
	movzx edx, word ptr [rax + rcx + 4]
	movzx eax, word ptr [rax + rcx + 6]
	cmp edi, 1
	jne .Lfcdd5
	mov r12d, dword ptr [rip + menu_navigation_int_2ca200]
	test r12d, r12d
	jns .Lfcdf5
	mov r15d, edx
	lea r13d, [rax + rdx]
	xor r12d, r12d
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 48], rdx
	imul r14, r15, 12
	add r14, qword ptr [rip + local_player_slot_table]
.Lfcda4:
	cmp r15, r13
	jae .Lfcde6
	cmp r12d, 8
	jge .Lfcde6
	mov rdi, qword ptr [r14]
	call is_model_allowed
	test eax, eax
	je .Lfcdcc
	movsxd rax, r12d
	inc r12d
	lea rcx, [rip + menu_navigation_data_2e1b70]
	mov dword ptr [rcx + 4*rax], r15d
.Lfcdcc:
	inc r15
	add r14, 12
	jmp .Lfcda4
.Lfcdd5:
	add edx, ebx
	cmp ebx, eax
	push -1
	pop rcx
	cmovl ecx, edx
	test ebx, ebx
	cmovns eax, ecx
	jmp .Lfce36
.Lfcde6:
	mov dword ptr [rip + menu_navigation_int_2ca200], r12d
	mov rax, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 48]
.Lfcdf5:
	sub eax, r12d
	test ebx, ebx
	js .Lfce36
	cmp ebx, eax
	jge .Lfce33
	mov eax, r12d
	add ebx, edx
	xor ecx, ecx
	lea rdx, [rip + menu_navigation_data_2e1b70]
	sar eax, 31
	andn esi, eax, r12d
	lea eax, [rbx + rsi]
	shl rsi, 2
.Lfce1d:
	cmp rsi, rcx
	je .Lfce36
	cmp dword ptr [rcx + rdx], ebx
	jg .Lfcd58
	inc ebx
	add rcx, 4
	jmp .Lfce1d
.Lfce33:
	push -1
	pop rax
.Lfce36:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size map_row_to_option_index, . - map_row_to_option_index
.endif

// Returns what a menu row points to, across favorites, search results and pinned entries.
.ifndef FROM_C_get_list_row_target
	.section .text.get_list_row_target,"ax",@progbits
	.globl get_list_row_target
	.type get_list_row_target,@function
get_list_row_target:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, esi
	mov ebx, edi
	call count_favorite_entries
	cmp ebx, 115
	jne .Lfce9f
	push 3
	pop rbx
	mov edi, ebx
	call count_search_matches
	not r14d
	mov edi, ebx
	add r14d, eax
	mov esi, r14d
	call find_nth_saved_item
	test eax, eax
	js .Lfcef4
	mov ebx, eax
	mov rax, qword ptr [rip + favorite_vehicle_list]
	mov ecx, ebx
	shl rcx, 5
	mov rdi, qword ptr [rax + rcx + 16]
	call find_option_index_by_key
	add ebx, 3004
	test eax, eax
	cmovns ebx, eax
	jmp .Lfcef7
.Lfce9f:
	lea edi, [r14 - 2]
	mov esi, edi
	sub esi, eax
	jge .Lfcedd
	push -1
	pop rbx
	cmp r14d, 2
	jb .Lfcef7
	call find_nth_favorite_slot
	cmp eax, 229
	ja .Lfcef7
	mov rcx, qword ptr [rip + outfit_config_data]
	mov eax, eax
	mov rdi, qword ptr [rcx + 8*rax + 512]
	test rdi, rdi
	je .Lfcef7
	pop rbx
	pop r14
	pop rbp
	.byte 0xe9,0x71,0x00,0x00,0x00
.Lfcedd:
	xor edi, edi
	call find_nth_saved_item
	lea ecx, [rax + 3004]
	test eax, eax
	push -1
	pop rbx
	cmovns ebx, ecx
	jmp .Lfcef7
.Lfcef4:
	push -1
	pop rbx
.Lfcef7:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_list_row_target, . - get_list_row_target
.endif

// Counts the filled slots of the six custom hotkeys.
.ifndef FROM_C_count_used_hotkeys
	.section .text.count_used_hotkeys,"ax",@progbits
	.globl count_used_hotkeys
	.type count_used_hotkeys,@function
count_used_hotkeys:
	lea rdx, [rip + favourite_slot_targets]
	xor ecx, ecx
	push 6
	pop rax
.L1b51ad:
	cmp rcx, 6
	je .L1b51c3
	cmp dword ptr [rdx], 0
	je .L1b51c1
	inc rcx
	add rdx, 4
	jmp .L1b51ad
.L1b51c1:
	mov eax, ecx
.L1b51c3:
	ret
	.size count_used_hotkeys, . - count_used_hotkeys
.endif

// Finds a favorite by type and two ids.
.ifndef FROM_C_find_favorite_index
	.section .text.find_favorite_index,"ax",@progbits
	.globl find_favorite_index
	.type find_favorite_index,@function
find_favorite_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edx
	mov r14d, esi
	mov r15d, edi
	call get_saved_item_count
	mov rcx, qword ptr [rip + favorite_vehicle_list]
	mov edx, eax
	xor esi, esi
	add rcx, 24
	push -1
	pop rax
	push 6
	pop rdi
.L1b7132:
	cmp rdx, rsi
	je .L1b716e
	mov r8d, dword ptr [rcx]
	mov r9d, r8d
	shr r8d, 28
	and r9d, 4034920448
	cmp r9d, 1350565888
	cmove r8d, edi
	cmp r8d, r15d
	jne .L1b7163
	cmp dword ptr [rcx - 8], r14d
	jne .L1b7163
	cmp dword ptr [rcx - 4], ebx
	je .L1b716c
.L1b7163:
	inc rsi
	add rcx, 32
	jmp .L1b7132
.L1b716c:
	mov eax, esi
.L1b716e:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size find_favorite_index, . - find_favorite_index
.endif

// Searches all pages for the row a stored hotkey id refers to.
.ifndef FROM_C_does_hotkey_target_exist
	.section .text.does_hotkey_target_exist,"ax",@progbits
	.globl does_hotkey_target_exist
	.type does_hotkey_target_exist,@function
does_hotkey_target_exist:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	mov eax, edi
	mov rbx, rsi
	lea r15, [rbp - 256]
	mov dword ptr [rbp - 52], edi
	shr eax, 24
	mov qword ptr [rbp - 64], rax
	xor eax, eax
.L1b75bb:
	mov qword ptr [rbp - 48], rax
	cmp eax, 2
	je .L1b76e8
	xor r12d, r12d
.L1b75cb:
	cmp r12, 256
	je .L1b76dd
	cmp r12, 61
	je .L1b768b
	imul rax, r12, 24
	lea rcx, [rip + pointer_2381d0]
	cmp qword ptr [rax + rcx], 0
	je .L1b768b
	cmp dword ptr [rbp - 48], 0
	setne al
	cmp r12, qword ptr [rbp - 64]
	sete cl
	or cl, al
	jne .L1b7636
	lea eax, [r12 - 235]
	mov ecx, r12d
	cmp eax, 2
	setb al
	and ecx, 254
	cmp ecx, 178
	sete cl
	or cl, al
	push 66
	pop rax
	je .L1b7693
.L1b7631:
	cmp eax, dword ptr [rbp - 64]
	jne .L1b768b
.L1b7636:
	mov edi, r12d
	call get_page_row_count
	mov ecx, eax
	xor r13d, r13d
	sar ecx, 31
	andn r14d, ecx, eax
.L1b764b:
	cmp r14d, r13d
	je .L1b768b
	mov edi, r12d
	mov esi, r13d
	mov rdx, rbx
	mov rcx, r15
	call get_page_row
	test eax, eax
	je .L1b7686
	mov rdi, rbx
	call is_row_bindable
	test eax, eax
	je .L1b7686
	mov edi, r12d
	mov rsi, rbx
	call get_row_binding_id
	xor eax, dword ptr [rbp - 52]
	test eax, 16777215
	je .L1b76e8
.L1b7686:
	inc r13d
	jmp .L1b764b
.L1b768b:
	inc r12
	jmp .L1b75cb
.L1b7693:
	push 33
	pop rax
	cmp r12b, -91
	je .L1b7631
	movzx ecx, r12b
	cmp ecx, 185
	je .L1b7631
	cmp ecx, 167
	je .L1b76d5
	cmp ecx, 182
	je .L1b7631
	mov eax, r12d
	cmp ecx, 166
	jne .L1b7631
	mov eax, 209
	jmp .L1b7631
.L1b76d5:
	push 29
	pop rax
	jmp .L1b7631
.L1b76dd:
	mov rax, qword ptr [rbp - 48]
	inc eax
	jmp .L1b75bb
.L1b76e8:
	xor eax, eax
	cmp dword ptr [rbp - 48], 2
	setb al
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size does_hotkey_target_exist, . - does_hotkey_target_exist
.endif

// Checks whether a row may get a hotkey.
.ifndef FROM_C_is_row_bindable
	.section .text.is_row_bindable,"ax",@progbits
	.globl is_row_bindable
	.type is_row_bindable,@function
is_row_bindable:
	mov dl, byte ptr [rdi]
	mov rcx, qword ptr [rdi + 16]
	cmp dl, 2
	jne .L1b7736
	test rcx, rcx
	lea rdx, [rip + is_pad_modifier_bit_on]
	lea rsi, [rip + int_2eee28]
	setne al
	cmp rcx, rdx
	setne dl
	cmp rcx, rsi
	setne cl
	and cl, dl
	and cl, al
	movzx eax, cl
	ret
.L1b7736:
	lea rsi, [rip + vehicle_feature_hotkey_mode]
	push 1
	pop rax
	cmp rcx, rsi
	je .L1b7786
	lea rsi, [rip + slow_motion_level]
	cmp rcx, rsi
	je .L1b7786
	lea rsi, [rip + vehicle_hotkey_feature_mode]
	cmp rcx, rsi
	je .L1b7786
	movzx ecx, byte ptr [rdi + 2]
	xor eax, eax
	test dl, dl
	je .L1b776f
	movzx edx, dl
	cmp edx, 4
	jne .L1b7786
.L1b776f:
	cmp ecx, 57
	ja .L1b7795
	mov edx, ecx
	movabs rsi, 145100350494408767
	bt rsi, rdx
	jae .L1b7787
.L1b7786:
	ret
.L1b7787:
	cmp rdx, 53
	jne .L1b7795
	cmp dword ptr [rdi + 4], 5
	jne .L1b7786
	jmp .L1b779f
.L1b7795:
	cmp ecx, 79
	je .L1b77a3
	cmp ecx, 81
	je .L1b7786
.L1b779f:
	push 1
	pop rax
	ret
.L1b77a3:
	xor eax, eax
	test byte ptr [rdi + 5], 1
	sete al
	ret
	.size is_row_bindable, . - is_row_bindable
.endif

// Builds an id from page and label hash for hotkeys.
.ifndef FROM_C_get_row_binding_id
	.section .text.get_row_binding_id,"ax",@progbits
	.globl get_row_binding_id
	.type get_row_binding_id,@function
get_row_binding_id:
	mov rcx, qword ptr [rsi + 16]
	mov eax, edi
	lea rdx, [rip + vehicle_hotkey_feature_mode]
	cmp rcx, rdx
	je .L1b77c5
	mov rdi, qword ptr [rsi + 8]
	jmp .L1b77cc
.L1b77c5:
	lea rdi, [rip + aFlyingCarR1UpR]
.L1b77cc:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, 1107296256
	lea edx, [rax - 165]
	cmp edx, 20
	ja .L1b7803
	mov r8d, 1179649
	bt r8d, edx
	jb .L1b7839
	mov r8d, 24576
	bt r8d, edx
	jb .L1b78b4
	cmp edx, 2
	je .L1b7832
.L1b7803:
	lea edx, [rax - 235]
	cmp edx, 2
	jb .L1b78b4
	cmp eax, 81
	je .L1b7840
	cmp eax, 87
	je .L1b786b
	cmp eax, 117
	je .L1b7896
	cmp eax, 119
	jne .L1b78a2
	lea rdx, [rip + world_engine_state_mode]
	cmp rcx, rdx
	jne .L1b78a2
.L1b7832:
	mov ebx, 486539264
	jmp .L1b78b4
.L1b7839:
	mov ebx, 553648128
	jmp .L1b78b4
.L1b7840:
	lea rdx, [rip + vehicle_size_percent]
	mov ebx, 620756992
	cmp rcx, rdx
	je .L1b78b4
	lea rdx, [rip + ped_size_option]
	cmp rcx, rdx
	je .L1b78b4
	cmp byte ptr [rsi + 2], 30
	jne .L1b78a2
	cmp dword ptr [rsi + 4], 2
	jne .L1b78a2
	jmp .L1b78b4
.L1b786b:
	lea rdx, [rip + int_2df830]
	mov ebx, 486539264
	cmp rcx, rdx
	je .L1b78b4
	lea rdx, [rip + world_engine_saved_option]
	cmp rcx, rdx
	je .L1b78b4
	cmp byte ptr [rsi + 2], 45
	jne .L1b78a2
	cmp dword ptr [rsi + 4], 40
	jne .L1b78a2
	jmp .L1b78b4
.L1b7896:
	lea rdx, [rip + int_2ce9e8]
	cmp rcx, rdx
	je .L1b78c7
.L1b78a2:
	mov ecx, eax
	mov ebx, 3506438144
	shl ecx, 24
	cmp eax, 166
	cmovne ebx, ecx
.L1b78b4:
	call hash_string_fnv
	and eax, 16777215
	or eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L1b78c7:
	mov ebx, 620756992
	jmp .L1b78b4
	.size get_row_binding_id, . - get_row_binding_id
.endif

// Follows parent links to list the path from the root to a node.
.ifndef FROM_C_build_parent_index_path
	.section .text.build_parent_index_path,"ax",@progbits
	.globl build_parent_index_path
	.type build_parent_index_path,@function
build_parent_index_path:
	xor r8d, r8d
	mov ecx, 16
.L1b8d97:
	cmp r8, 16
	je .L1b8dcc
	xor eax, eax
	cmp esi, 255
	ja .L1b8dd8
	mov r9d, esi
	movsx r9d, word ptr [rdi + 2*r9]
	test r9d, r9d
	js .L1b8dd8
	mov dword ptr [rsp + 4*r8 - 72], esi
	inc r8
	test esi, esi
	mov esi, r9d
	jne .L1b8d97
	cmp r8d, 16
	jg .L1b8dd8
	mov ecx, r8d
.L1b8dcc:
	movsxd rsi, ecx
	xor eax, eax
	cmp dword ptr [rsp + 4*rsi - 76], 0
	je .L1b8dd9
.L1b8dd8:
	ret
.L1b8dd9:
	mov eax, ecx
.L1b8ddb:
	sub rax, 1
	jb .L1b8ded
	mov esi, dword ptr [rsp + 4*rax - 72]
	mov dword ptr [rdx], esi
	add rdx, 4
	jmp .L1b8ddb
.L1b8ded:
	mov eax, ecx
	ret
	.size build_parent_index_path, . - build_parent_index_path
.endif

// Returns the custom name of a favorite if set.
.ifndef FROM_C_get_favorite_custom_name
	.section .text.get_favorite_custom_name,"ax",@progbits
	.globl get_favorite_custom_name
	.type get_favorite_custom_name,@function
get_favorite_custom_name:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rsi, rdi
	mov rdx, rdi
	xor edi, edi
	xor ebx, ebx
	shr rdx, 32
	call find_favorite_index
	test eax, eax
	js .L1b9b3e
	mov rcx, qword ptr [rip + favorite_vehicle_list]
	mov eax, eax
	xor ebx, ebx
	shl rax, 5
	lea rax, [rcx + rax + 28]
	cmp byte ptr [rax], 0
	cmovne rbx, rax
.L1b9b3e:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_favorite_custom_name, . - get_favorite_custom_name
.endif

// Appends a row to the favorites list if allowed.
.ifndef FROM_C_add_favorite
	.section .text.add_favorite,"ax",@progbits
	.globl add_favorite
	.type add_favorite,@function
add_favorite:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	call get_saved_item_count
	mov r15, qword ptr [rip + favorite_vehicle_list]
	mov r12d, eax
	shl eax, 5
	xor r13d, r13d
	xor ecx, ecx
.L1c1237:
	cmp rax, rcx
	je .L1c1272
	mov edx, dword ptr [r15 + rcx + 24]
	mov esi, edx
	and edx, 4034920448
	and esi, 4026531840
	cmp edx, 1350565888
	setne dl
	cmp esi, 805306368
	sete sil
	add rcx, 32
	and sil, dl
	movzx edx, sil
	add r13d, edx
	jmp .L1c1237
.L1c1272:
	xor r14d, r14d
	cmp dword ptr [rip + are_favorites_loaded], 0
	je .L1c1316
	mov eax, dword ptr [rbx + 8]
	mov ecx, eax
	shr eax, 28
	and ecx, 4034920448
	cmp ecx, 1350565888
	push 6
	pop rsi
	cmovne esi, eax
	mov rdi, rbx
	call is_saved_item_of_kind
	test eax, eax
	sete al
	cmp r12d, 200
	setae cl
	or cl, al
	jne .L1c1316
	mov eax, dword ptr [rbx + 8]
	mov ecx, eax
	and ecx, 4034920448
	cmp ecx, 1350565888
	je .L1c12d6
	and eax, 4026531840
	cmp eax, 805306368
	je .L1c12e3
.L1c12d6:
	mov eax, r12d
	sub eax, r13d
	cmp eax, 189
	jg .L1c1316
.L1c12e3:
	vmovups ymm0, ymmword ptr [rbx]
	mov eax, r12d
	inc r12d
	shl eax, 5
	vmovups ymmword ptr [r15 + rax + 16], ymm0
	mov byte ptr [r15 + rax + 47], 0
	mov word ptr [r15 + 8], r12w
	mov dword ptr [rip + int_2fffd0], 1
	inc dword ptr [rip + game_native_call_count]
	push 1
	pop r14
.L1c1316:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size add_favorite, . - add_favorite
.endif

// Removes a favorite by index and closes the gap.
.ifndef FROM_C_remove_favorite
	.section .text.remove_favorite,"ax",@progbits
	.globl remove_favorite
	.type remove_favorite,@function
remove_favorite:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_saved_item_count
	test ebx, ebx
	setns cl
	cmp ebx, eax
	setb dl
	and dl, cl
	cmp dl, 1
	jne .L1c139b
	mov rcx, qword ptr [rip + favorite_vehicle_list]
	mov esi, ebx
	shl rsi, 5
	lea rdx, [rcx + 16]
	lea rsi, [rsi + rcx + 48]
.L1c135f:
	inc ebx
	cmp eax, ebx
	jle .L1c1374
	vmovups ymm0, ymmword ptr [rsi]
	vmovups ymmword ptr [rsi - 32], ymm0
	add rsi, 32
	jmp .L1c135f
.L1c1374:
	movsxd rsi, eax
	dec eax
	vxorps xmm0, xmm0, xmm0
	shl rsi, 5
	vmovups ymmword ptr [rsi + rdx - 32], ymm0
	mov word ptr [rcx + 8], ax
	mov dword ptr [rip + int_2fffd0], 1
	inc dword ptr [rip + game_native_call_count]
.L1c139b:
	add rsp, 8
	pop rbx
	pop rbp
	vzeroupper
	ret
	.size remove_favorite, . - remove_favorite
.endif

// Computes a checksum over the favorites list.
.ifndef FROM_C_hash_favorites
	.section .text.hash_favorites,"ax",@progbits
	.globl hash_favorites
	.type hash_favorites,@function
hash_favorites:
	mov rcx, qword ptr [rip + favorite_vehicle_list]
	shl edi, 5
	or edi, 16
	push 8
	pop rdx
	mov eax, 2166136261
.L1c13ba:
	cmp edx, edi
	jae .L1c13db
	mov esi, edx
	movzx esi, byte ptr [rcx + rsi]
	xor eax, esi
	xor esi, esi
	imul eax, eax, 16777619
	cmp edx, 11
	sete sil
	lea edx, [rdx + 4*rsi + 1]
	jmp .L1c13ba
.L1c13db:
	ret
	.size hash_favorites, . - hash_favorites
.endif

// Runs the menu each frame: open and close, input, actions, search and hotkeys.
.ifndef FROM_C_handle_menu_frame
	.section .text.handle_menu_frame,"ax",@progbits
	.globl handle_menu_frame
	.type handle_menu_frame,@function
handle_menu_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 568
	lea rax, [rip + clock_gettime_function]
	vxorps xmm0, xmm0, xmm0
	xor r14d, r14d
	mov r15d, edi
	vmovaps xmmword ptr [rbp - 400], xmm0
	cmp qword ptr [rax], 0
	je .L1c18cc
	mov rax, qword ptr [rax]
	lea rbx, [rbp - 400]
	mov rdi, rbx
	call rax
	imul rax, qword ptr [rbx], 1000000
	add rax, qword ptr [rbx + 8]
	jmp .L1c18ce
.L1c18cc:
	xor eax, eax
.L1c18ce:
	mov rbx, rax
	sub rbx, qword ptr [rip + menu_navigation_long_3031d8]
	mov r12d, dword ptr [GAME_E7BE220]
	mov qword ptr [rip + menu_navigation_long_3031d8], rax
	lea r13, [rbx - 4000]
	cmp r12d, 33332
	ja .L1c1917
	cmp r13, 96000
	ja .L1c191e
	mov eax, dword ptr [rip + day_length_setting]
	imul r14d, eax, 15
	add r14d, ebx
	shr r14d, 4
	test eax, eax
	cmove r14d, ebx
.L1c1917:
	mov dword ptr [rip + day_length_setting], r14d
.L1c191e:
	call get_clamped_day_length
	mov ecx, eax
	cmp r13, 96000
	ja .L1c1949
	cmp r12d, 33333
	jb .L1c1947
	push 5
	pop rsi
	mov eax, ecx
	xor edx, edx
	div esi
	add eax, ecx
	cmp rbx, rax
	jb .L1c1949
.L1c1947:
	mov ecx, ebx
.L1c1949:
	mov dword ptr [rip + frame_time_microseconds], ecx
	cmp dword ptr [rip + is_game_input_blocked], 0
	je .L1c197b
	mov dword ptr [rip + menu_navigation_int_3030d4], r15d
	mov dword ptr [rip + menu_navigation_int_3030dc], 1
.L1c1969:
	add rsp, 568
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1c197b:
	call keep_selection_and_scroll_valid
	call advance_page_index_build
	xor edi, edi
	xor r14d, r14d
	call get_configured_button_code
	mov r12d, eax
	push 1
	pop rdi
	call get_configured_button_code
	movsxd rcx, dword ptr [rip + bound_button_choice_two]
	mov ebx, eax
	movsxd rax, dword ptr [rip + bound_button_choice_one]
	lea rsi, [rip + data_27d71c]
	lea rdx, [rip + data_27d726]
	or ebx, r12d
	movzx ecx, word ptr [rsi + 2*rcx]
	or cx, word ptr [rdx + 2*rax]
	mov eax, ebx
	and eax, r15d
	cmp eax, ebx
	mov dword ptr [rbp - 64], eax
	movzx edx, cx
	sete cl
	andn eax, r15d, edx
	sete al
	or edx, ebx
	or al, cl
	mov ecx, dword ptr [rip + menu_navigation_int_3030d4]
	mov dword ptr [rbp - 152], edx
	and ecx, r15d
	test al, al
	cmovne r14d, edx
	or r14d, ecx
	andn r12d, r14d, r15d
	mov dword ptr [rip + menu_navigation_int_3030d4], r14d
	mov ecx, r12d
	and ecx, 2
	cmp dword ptr [rip + menu_navigation_int_2f646c], 0
	je .L1c1a46
	test ecx, ecx
	je .L1c1a46
	cmp dword ptr [rip + menu_navigation_int_3030d0], 0
	jne .L1c1a46
	cmp dword ptr [rip + is_menu_open], 0
	jne .L1c1a46
	mov edx, dword ptr [rip + vehicle_drive_time_mode]
	cmp edx, 2
	je .L1c1a46
	cmp dword ptr [rip + is_spooner_camera_active], 0
	jne .L1c1a46
	mov dword ptr [rip + int_2eff6c], 1
.L1c1a46:
	mov dword ptr [rip + menu_navigation_int_3030d0], ecx
	movzx esi, al
	cmp dword ptr [rip + menu_navigation_int_3030e0], 0
	je .L1c1a94
	lea rdi, [rbp - 400]
	vxorps xmm0, xmm0, xmm0
	mov r14d, esi
	vmovups ymmword ptr [rdi], ymm0
	vmovups ymmword ptr [rdi + 16], ymm0
	mov eax, dword ptr [rip + menu_navigation_int_3030e0]
	dec eax
	or eax, 2560
	mov dword ptr [rdi + 4], eax
	mov dword ptr [rip + menu_navigation_int_3030e0], 0
	vzeroupper
	call handle_theme_option
	mov esi, r14d
.L1c1a94:
	mov r14d, r12d
	mov r15d, r12d
	mov ecx, dword ptr [rip + int_300028]
	and r14d, 8192
	and r15d, 16384
	mov r13d, r14d
	mov edi, r15d
	shr r13d, 13
	shr edi, 14
	cmp dword ptr [rip + int_30002c], 0
	mov dword ptr [rbp - 72], ecx
	sete dl
	test esi, esi
	je .L1c1e33
	cmp dword ptr [rip + menu_navigation_int_3030dc], 0
	jne .L1c1e33
	cmp dword ptr [rip + is_menu_open], 0
	mov byte ptr [rbp - 48], dl
	mov dword ptr [rbp - 80], edi
	jne .L1c1aff
	movabs rax, 627065227324
	cmp dword ptr [rax], 0
	je .L1c1f3d
.L1c1aff:
	mov dword ptr [rbp - 84], esi
	cmp dword ptr [rip + is_menu_open_blocked], 0
	je .L1c1b18
	cmp dword ptr [rip + is_menu_open], 0
	je .L1c1d14
.L1c1b18:
	xor dword ptr [rip + is_menu_open], 1
	lea rax, [rip + aMenuClose]
	lea rdi, [rip + aMenuOpen]
	cmp dword ptr [rip + is_menu_open], 0
	cmove rdi, rax
	xor eax, eax
	call write_log_line
	cmp dword ptr [rip + is_menu_open], 0
	jne .L1c1baf
	mov rax, qword ptr [rip + menu_navigation_long_3030e8]
	test rax, rax
	je .L1c1baf
	cmp dword ptr [rip + int_2ed714], 0
	je .L1c1baf
	cmp dword ptr [rip + settings_counter_value], 99998
	ja .L1c1baf
	vmovups ymm0, ymmword ptr [rip + menu_frame_settings_copy]
	vmovups ymm1, ymmword ptr [rip + menu_navigation_block_3030f0]
	mov ecx, dword ptr [rip + menu_navigation_int_303130]
	vmovups ymmword ptr [rip + menu_navigation_data_2cabf0], ymm0
	vmovups ymmword ptr [rip + theme_color_slots], ymm1
	mov dword ptr [rip + is_colour_picker_open], ecx
	mov ecx, dword ptr [rip + menu_navigation_int_303134]
	mov dword ptr [rip + weather_override_mode], ecx
	mov ecx, dword ptr [rip + menu_navigation_int_303138]
	mov dword ptr [rax], ecx
	inc dword ptr [rip + game_script_call_count]
.L1c1baf:
	mov eax, dword ptr [rip + is_menu_open]
	xor edi, edi
	mov dword ptr [rip + int_2cebb4], eax
	cmp dword ptr [rip + is_menu_open], 0
	sete dil
	vzeroupper
	call play_ui_sound
	cmp dword ptr [rip + is_menu_open], 0
	je .L1c1dfd
	or dword ptr [rip + menu_navigation_int_3030d4], r12d
	mov dword ptr [rbp - 88], r15d
	mov dword ptr [rbp - 96], r14d
	lea r12, [rip + held_key_codes]
	lea r15, [rip + menu_tab_page_stack]
	lea r14, [rip + menu_page_history]
	mov dword ptr [rbp - 52], r13d
.L1c1c05:
	movsxd r13, dword ptr [rip + menu_tab_depth]
	test r13, r13
	je .L1c1c40
	mov edi, dword ptr [rip + menu_page_number]
	call is_wide_preview_page
	test eax, eax
	je .L1c1c40
	mov edi, dword ptr [r12 + 4*r13 - 4]
	mov esi, dword ptr [r15 + 4*r13 - 4]
	mov edx, dword ptr [r14 + 4*r13 - 4]
	lea rax, [r13 - 1]
	mov dword ptr [rip + menu_tab_depth], eax
	call open_page_at_row
	jmp .L1c1c05
.L1c1c40:
	mov edi, dword ptr [rip + menu_page_number]
	call get_page_row_count
	mov r14d, dword ptr [rip + selected_menu_row]
	mov edi, dword ptr [rip + menu_page_number]
	mov r15d, eax
	call get_visible_row_count
	test r15d, r15d
	jle .L1c1d36
	mov edx, dword ptr [rip + menu_scroll_top_index]
	mov r13d, dword ptr [rbp - 52]
	mov ecx, r15d
	sub ecx, eax
	cmp edx, ecx
	jle .L1c1c8c
	mov eax, ecx
	sar eax, 31
	andn eax, eax, ecx
	mov dword ptr [rip + menu_scroll_top_index], eax
.L1c1c8c:
	dec r15d
	cmp r14d, r15d
	cmovl r15d, r14d
	test r14d, r14d
	mov r14d, 0
	cmovs r15d, r14d
	call get_thread_text_buffer
	mov dword ptr [rax], 1
	lea rdx, [rbp - 592]
	lea rcx, [rbp - 400]
	mov esi, r15d
	mov edi, dword ptr [rip + menu_page_number]
	call get_menu_row
	test eax, eax
	je .L1c1cdd
	lea rdi, [rbp - 592]
	call is_option_selectable
	mov r14d, eax
.L1c1cdd:
	call get_thread_text_buffer
	and dword ptr [rax], 0
	mov edi, dword ptr [rip + menu_page_number]
	test r14b, r14b
	jne .L1c1d0a
	mov r14d, edi
	mov edi, dword ptr [rip + menu_page_number]
	push -1
	pop rdx
	mov esi, r15d
	call step_to_selectable_row
	mov edi, r14d
	mov r15d, eax
.L1c1d0a:
	mov esi, r15d
	call set_page_selection_keep_scroll
	jmp .L1c1d61
.L1c1d14:
	lea rdi, [rip + aTheMenuCannotB]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	mov dl, byte ptr [rbp - 48]
	mov esi, dword ptr [rbp - 84]
	mov edi, dword ptr [rbp - 80]
	jmp .L1c1e33
.L1c1d36:
	and dword ptr [rip + menu_tab_depth], 0
	mov dword ptr [rip + menu_page_number], 4294967295
	push -1
	pop rsi
	push 1
	pop rdx
	xor edi, edi
	call step_to_selectable_row
	xor edi, edi
	mov esi, eax
	call set_page_selection_keep_scroll
	mov r13d, dword ptr [rbp - 52]
.L1c1d61:
	cmp dword ptr [rip + is_spooner_mode_on], 0
	mov r14d, dword ptr [rbp - 96]
	mov r15d, dword ptr [rbp - 88]
	je .L1c1dbf
	mov ecx, dword ptr [rip + menu_page_number]
	xor eax, eax
	cmp ecx, 64
	mov ecx, dword ptr [rip + menu_tab_depth]
	sete al
	mov edx, ecx
	sar edx, 31
	andn edx, edx, ecx
	cmp edx, 8
	push 8
	pop rcx
	cmovl ecx, edx
	xor edx, edx
	shl ecx, 2
.L1c1d9e:
	cmp rcx, rdx
	je .L1c1db6
	xor esi, esi
	cmp dword ptr [rdx + r12], 64
	sete sil
	add rdx, 4
	or eax, esi
	jmp .L1c1d9e
.L1c1db6:
	test eax, eax
	jne .L1c1dbf
	call reset_all_tab_positions
.L1c1dbf:
	call get_selected_theme_id
	xor r12d, r12d
	cmp eax, 32
	jne .L1c1dfd
	cmp dword ptr [rip + is_theme_editing_ready], 0
	mov dl, byte ptr [rbp - 48]
	mov esi, dword ptr [rbp - 84]
	mov edi, dword ptr [rbp - 80]
	jne .L1c1e06
	lea rdi, [rip + aOpenPhotoStudi_0]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	mov edi, dword ptr [rbp - 80]
	mov esi, dword ptr [rbp - 84]
	mov dl, byte ptr [rbp - 48]
	jmp .L1c1e06
.L1c1dfd:
	mov dl, byte ptr [rbp - 48]
	mov esi, dword ptr [rbp - 84]
	mov edi, dword ptr [rbp - 80]
.L1c1e06:
	mov eax, dword ptr [rip + is_menu_open]
	cmp dword ptr [rbp - 64], ebx
	jne .L1c1e2d
	test eax, eax
	je .L1c1e2d
	mov eax, dword ptr [rip + menu_open_first_button]
	mov dword ptr [rip + bound_button_choice_one], eax
	mov eax, dword ptr [rip + menu_open_second_button]
	mov dword ptr [rip + bound_button_choice_two], eax
.L1c1e2d:
	inc dword ptr [rip + game_native_call_count]
.L1c1e33:
	mov eax, r12d
	mov dword ptr [rip + menu_navigation_int_3030dc], esi
	mov dword ptr [rip + int_30002c], r13d
	mov dword ptr [rip + int_300028], edi
	xor ecx, ecx
	and eax, 4096
	cmp dword ptr [rip + is_menu_open], 0
	je .L1c1e81
	cmp dword ptr [rip + is_menu_input_captured], 0
	je .L1c1e81
	cmp dword ptr [rip + integrity_failure_code], 0
	jne .L1c1e81
	test eax, eax
	je .L1c1e87
	cmp dword ptr [rip + menu_navigation_int_30313c], 0
	jne .L1c1e87
	mov ecx, dword ptr [rip + stick_sample_toggle]
	xor ecx, 1
.L1c1e81:
	mov dword ptr [rip + stick_sample_toggle], ecx
.L1c1e87:
	mov dword ptr [rip + menu_navigation_int_30313c], eax
	mov eax, dword ptr [rip + is_menu_open]
	and dword ptr [rip + menu_navigation_int_3030d8], eax
	cmp dword ptr [rip + is_menu_open], 0
	je .L1c1969
	and r13b, dl
	cmp dword ptr [rip + stick_sample_toggle], 0
	sete al
	or al, r13b
	test al, 1
	je .L1c1969
	cmp dword ptr [rip + stick_sample_toggle], 0
	setne al
	and al, r13b
	cmp al, 1
	jne .L1c1ede
	mov dword ptr [rip + stick_sample_toggle], 0
	jmp .L1c1969
.L1c1ede:
	cmp dword ptr [rip + integrity_failure_code], 0
	mov eax, dword ptr [rip + menu_page_number]
	je .L1c1f60
	cmp eax, 243
	je .L1c1f17
	and dword ptr [rip + menu_tab_depth], 0
	mov edi, 243
	xor esi, esi
	mov dword ptr [rip + menu_page_number], 4294967295
	call set_page_selection_keep_scroll
	inc dword ptr [rip + game_native_call_count]
.L1c1f17:
	test r13b, r13b
	je .L1c1969
	mov dword ptr [rip + is_menu_open], 0
	push 1
	pop rdi
	call play_ui_sound
	inc dword ptr [rip + game_native_call_count]
	jmp .L1c1969
.L1c1f3d:
	lea rdi, [rip + aLeonidaIsStill]
	mov ebx, esi
	call translate_text
	mov rdi, rax
	call show_refusal_message
	mov edi, dword ptr [rbp - 80]
	mov dl, byte ptr [rbp - 48]
	mov esi, ebx
	jmp .L1c1e33
.L1c1f60:
	test eax, eax
	jne .L1c1f79
	call is_tab_bar_page
	test eax, eax
	je .L1c1f79
	call get_current_tab_index
	mov edi, eax
	call switch_to_tab
.L1c1f79:
	mov eax, dword ptr [rip + menu_page_number]
	mov dword ptr [rbp - 88], r15d
	cmp eax, 16
	jne .L1c2062
	test dword ptr [rip + menu_frame_counter], 15
	jne .L1c2062
	mov dword ptr [rbp - 52], r13d
	mov dword ptr [rbp - 96], r14d
	call get_picture_shared_block
	mov eax, dword ptr [rax + 8]
	mov dword ptr [rbp - 48], eax
	call clear_picker_preview
	mov ebx, eax
	push 10
	pop r15
	mov eax, dword ptr [rip + page_row_marked_bits]
	xor r13d, r13d
	mov dword ptr [rbp - 64], eax
.L1c1fc6:
	call get_picture_shared_block
	movsxd rax, dword ptr [rax + 8]
	cmp r13, rax
	jge .L1c200e
	call get_picture_shared_block
	cmp dword ptr [rax + 4*r15], 0
	je .L1c2005
	call get_picture_shared_block
	mov r14d, dword ptr [rax + 4*r13 + 1296]
	call get_picture_shared_block
	cmp r14d, dword ptr [rax + 4*r15]
	jne .L1c2005
	mov eax, dword ptr [rbp - 64]
	bt eax, r13d
	push 1
	pop rax
	cmovae ebx, eax
.L1c2005:
	inc r13
	add r15, 10
	jmp .L1c1fc6
.L1c200e:
	mov r14d, dword ptr [rbp - 96]
	mov r13d, dword ptr [rbp - 52]
	test ebx, ebx
	jne .L1c2027
	call get_picture_shared_block
	mov ecx, dword ptr [rbp - 48]
	cmp ecx, dword ptr [rax + 8]
	je .L1c2062
.L1c2027:
	push 16
	pop rdi
	call get_page_row_count
	mov ebx, eax
	call get_picture_shared_block
	mov ecx, dword ptr [rbp - 48]
	cmp ecx, dword ptr [rax + 8]
	je .L1c205c
	mov eax, dword ptr [rip + selected_menu_row]
	cmp eax, ebx
	jge .L1c2050
	mov ebx, dword ptr [rip + selected_menu_row]
	jmp .L1c2052
.L1c2050:
	dec ebx
.L1c2052:
	push 16
	pop rdi
	mov esi, ebx
	call set_page_selection_keep_scroll
.L1c205c:
	inc dword ptr [rip + game_native_call_count]
.L1c2062:
	cmp dword ptr [rip + have_assets_finished], 0
	je .L1c207b
	mov dword ptr [rip + have_assets_finished], 0
	inc dword ptr [rip + game_native_call_count]
.L1c207b:
	mov eax, dword ptr [rip + int_2cb200]
	cmp eax, dword ptr [rip + menu_page_number]
	jne .L1c20c3
	mov edi, dword ptr [rip + menu_page_number]
	call get_page_row_count
	mov ebx, dword ptr [rip + menu_scroll_top_row]
	mov edi, dword ptr [rip + menu_page_number]
	lea esi, [rax - 1]
	lea ecx, [rbx + 6]
	cmp ecx, esi
	cmovl esi, ecx
	call set_page_selection_keep_scroll
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, ebx
	call set_page_selection_keep_scroll
	inc dword ptr [rip + game_native_call_count]
.L1c20c3:
	mov dword ptr [rip + int_2cb200], 4294967295
	mov eax, dword ptr [rip + colour_picker_held_buttons]
	mov dword ptr [rip + colour_picker_held_buttons], r12d
	cmp dword ptr [rip + int_2f34f0], 0
	push 4
	pop r15
	je .L1c211e
	andn ebx, eax, r12d
	test bx, 24576
	je .L1c21bb
	and ebx, 8192
	mov edi, ebx
	shr edi, 13
	xor edi, 1
	call open_colour_picker
	cmp ebx, 1
	sbb r15d, 0
	mov edi, r15d
	call play_ui_sound
	jmp .L1c1969
.L1c211e:
	and dword ptr [rip + int_2f3524], r12d
	jne .L1c1969
	mov dword ptr [rbp - 52], r13d
	mov r13d, dword ptr [rip + menu_page_number]
	mov ebx, dword ptr [rip + menu_scroll_top_index]
	cmp r13, 255
	ja .L1c216f
	cmp dword ptr [rip + selected_menu_row], 0
	js .L1c216f
	mov eax, dword ptr [rip + selected_menu_row]
	cmp eax, 65534
	jg .L1c216f
	mov eax, dword ptr [rip + selected_menu_row]
	mov rcx, qword ptr [rip + long_303238]
	inc eax
	mov word ptr [rcx + 2*r13], ax
.L1c216f:
	push 25
	pop rcx
	mov dword ptr [rbp - 96], r14d
	cmp r13d, dword ptr [rip + menu_navigation_int_2cb9c0]
	jne .L1c2480
	cmp r13d, 105
	je .L1c272b
	cmp ebx, dword ptr [rip + menu_shown_row_limit]
	je .L1c272b
	lea eax, [r13 - 200]
	cmp eax, 5
	jb .L1c272b
	lea eax, [r13 - 108]
	cmp eax, 2
	jae .L1c24a2
	jmp .L1c272b
.L1c21bb:
	vmovups ymm0, ymmword ptr [rip + colour_picker_state]
	vmovups ymmword ptr [rbp - 400], ymm0
	mov r15d, dword ptr [rip + frame_time_microseconds]
	movzx edi, byte ptr [rip + menu_stick_raw_value]
	vzeroupper
	call apply_stick_deadzone_1cd31d
	movzx edi, byte ptr [rip + menu_navigation_data_2f3541]
	vmovss dword ptr [rbp - 48], xmm0
	call apply_stick_deadzone_1cd31d
	vmovss dword ptr [rbp - 64], xmm0
	mov r13d, dword ptr [rip + data_2f355c]
	xor esi, esi
	xchg dword ptr [rip + int_2f3500], esi
	test esi, esi
	je .L1c221c
	and esi, 16777215
	lea rdi, [rip + menu_navigation_data_2f3560]
	call convert_rgb_to_hsv
.L1c221c:
	test bl, 2
	je .L1c2230
	xor byte ptr [rip + menu_navigation_data_2f3558], 1
	push 5
	pop rdi
	call play_ui_sound
.L1c2230:
	test bx, bx
	jns .L1c223f
	mov dword ptr [rip + spooner_action_cooldown], 14
.L1c223f:
	mov eax, 260
	mov ecx, 262
	mov esi, dword ptr [rip + int_2f352c]
	mov edx, dword ptr [rip + menu_navigation_int_2f3530]
	movsx r14d, r12b
	bextr eax, r12d, eax
	bextr ecx, r12d, ecx
	sar r14d, 7
	bt r12d, 5
	lea ebx, [rax + 2*rcx]
	adc r14d, 0
	mov edi, ebx
	call is_hold_repeat_complete
	test r14d, r14d
	sete cl
	or cl, al
	je .L1c2289
	xor r14d, r14d
	jmp .L1c22a8
.L1c2289:
	vmovss xmm0, dword ptr [rip + menu_navigation_long_2f3548]
	xor eax, eax
	vucomiss xmm0, dword ptr [rip + int_2407e0]
	cmovbe eax, ebx
	cmp r14d, dword ptr [rip + int_2f3544]
	cmove ebx, eax
.L1c22a8:
	lea rsi, [rip + int_2f352c]
	lea rdx, [rip + menu_navigation_int_2f3530]
	mov edi, ebx
	call should_fire_repeat_step
	cmp ebx, 3
	je .L1c22f6
	test eax, eax
	je .L1c22f6
	shr r13d, 31
	xor r13d, 7
	test bl, 2
	lea ecx, [r13 - 1]
	push 1
	pop rax
	cmove eax, ecx
	add eax, dword ptr [rip + menu_navigation_data_2f3554]
	cdq
	idiv r13d
	mov dword ptr [rip + menu_navigation_data_2f3554], edx
	push 2
	pop rdi
	call play_ui_sound
	xor r14d, r14d
.L1c22f6:
	mov eax, dword ptr [rip + int_2f3544]
	vcvtsi2ss xmm0, xmm15, r15
	test r14d, r14d
	sete cl
	cmp r14d, eax
	sete dl
	or dl, cl
	jne .L1c2339
	vmovups ymm1, ymmword ptr [rip + colour_picker_state]
	vmovups ymmword ptr [rip + block_2f3570], ymm1
	mov ecx, dword ptr [rip + int_2f350c]
	mov dword ptr [rip + int_2f3590], ecx
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + long_2f3534], ecx
.L1c2339:
	vmulss xmm0, xmm0, dword ptr [rip + int_2408b8]
	movsxd rbx, dword ptr [rip + menu_navigation_data_2f3554]
	mov esi, dword ptr [rip + data_2f355c]
	cmp r14d, eax
	lea rdi, [rip + menu_navigation_data_2f3560]
	sete r15b
	test r14d, r14d
	setne r12b
	mov edx, ebx
	vmovss dword ptr [rbp - 80], xmm0
	vzeroupper
	call get_color_channel_value
	lea rcx, [rip + menu_navigation_data_2c4018]
	movsx edx, word ptr [rcx + 2*rbx]
	test r12b, r15b
	je .L1c2424
	vmovss xmm6, dword ptr [rbp - 80]
	vmovss xmm0, dword ptr [rbp - 48]
	mov ecx, dword ptr [rip + menu_navigation_data_2f3558]
	vaddss xmm5, xmm6, dword ptr [rip + menu_navigation_long_2f3548]
	vaddss xmm1, xmm5, dword ptr [rip + int_240848]
	vmovss dword ptr [rip + menu_navigation_long_2f3548], xmm5
	vminss xmm2, xmm6, xmm1
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm2
	jae .L1c25fa
	vcvtsi2ss xmm3, xmm15, r14d
	vmulss xmm2, xmm2, xmm3
	vcvtsi2ss xmm3, xmm15, edx
	xor edx, edx
	test ecx, ecx
	lea rcx, [rip + data_2443c8]
	sete dl
	vmovss xmm4, dword ptr [rcx + 4*rdx]
	vmulss xmm2, xmm2, xmm3
	vdivss xmm2, xmm2, dword ptr [rip + int_2407dc]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x25,0x57,0x11,0x13,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x25,0x0a,0x0d,0x13,0x00
.endif
	vminss xmm2, xmm3, xmm4
	vcmpltss xmm3, xmm4, xmm1
	vcmpeqss xmm1, xmm5, xmm1
	vandnps xmm2, xmm3, xmm2
	vmovd edx, xmm1
	vmovss dword ptr [rip + menu_navigation_data_2f354c], xmm2
	vaddss xmm2, xmm2, dword ptr [rip + int_240138]
	and edx, 1
	vcvttss2si ecx, xmm2
	jmp .L1c245a
.L1c2424:
	lea esi, [rax + r14]
	mov dword ptr [rip + int_2f3544], r14d
	and dword ptr [rip + menu_navigation_long_2f3548], 0
	vmovss xmm6, dword ptr [rbp - 80]
	cmp esi, edx
	cmovl edx, esi
	xor ecx, ecx
	test esi, esi
	cmovns ecx, edx
	mov dl, 1
	vcvtsi2ss xmm0, xmm15, ecx
	vmovss dword ptr [rip + menu_navigation_data_2f354c], xmm0
	vmovss xmm0, dword ptr [rbp - 48]
.L1c245a:
	cmp ecx, eax
	je .L1c25fa
	test r14d, r14d
	setne r14b
	and r14b, dl
	cmp ebx, 6
	jne .L1c253f
	mov dword ptr [rip + data_2f355c], ecx
	jmp .L1c25e3
.L1c2480:
	lea eax, [r13 - 200]
	cmp eax, 5
	jb .L1c272b
	lea eax, [r13 - 105]
	cmp eax, 4
	ja .L1c24a2
	bt ecx, eax
	jb .L1c272b
.L1c24a2:
	mov edi, r13d
	xor esi, esi
	call get_page_note_rows
	test eax, eax
	jne .L1c272b
	mov edi, r13d
	call get_visible_row_count
	mov edi, r13d
	mov r15d, eax
	call get_page_row_count
	cmp r13d, dword ptr [rip + menu_navigation_int_2cb9c0]
	mov dword ptr [rbp - 64], eax
	mov qword ptr [rbp - 48], r13
	sete al
	cmp ebx, dword ptr [rip + menu_shown_row_limit]
	setl r13b
	and r13b, al
	push 22
	pop rax
	sub eax, r15d
	mov ecx, eax
	sar ecx, 31
	andn r14d, ecx, eax
	cmp r14d, 4
	push 4
	pop rax
	cmovge r14d, eax
	mov rax, rbx
	dec ebx
	add r15d, eax
	mov qword ptr [rbp - 80], rax
.L1c250c:
	sub r14d, 1
	jb .L1c2723
	test r13b, r13b
	mov esi, r15d
	cmovne esi, ebx
	test esi, esi
	js .L1c2538
	cmp esi, dword ptr [rbp - 64]
	jge .L1c2538
	lea rdx, [rbp - 400]
	mov rdi, qword ptr [rbp - 48]
	call get_row_label_state
.L1c2538:
	dec ebx
	inc r15d
	jmp .L1c250c
.L1c253f:
	cmp ebx, 3
	jl .L1c2581
	lea eax, [8*rbx]
	mov dl, 40
	lea rdi, [rip + menu_navigation_data_2f3560]
	sub dl, al
	mov eax, 255
	shlx eax, eax, edx
	andn eax, eax, dword ptr [rip + data_2f356c]
	shlx esi, ecx, edx
	or esi, eax
	call convert_rgb_to_hsv
	vmovss xmm6, dword ptr [rbp - 80]
	vmovss xmm0, dword ptr [rbp - 48]
	jmp .L1c25e3
.L1c2581:
	vcvtsi2ss xmm0, xmm15, ecx
	xor eax, eax
	cmp ebx, 1
	setne dl
	test ebx, ebx
	je .L1c2599
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
.L1c2599:
	mov al, dl
	lea rax, [4*rax + 116]
	push 112
	pop rcx
	cmovne rcx, rax
	lea rax, [rip + int_2f34f0]
	vmovss dword ptr [rcx + rax], xmm0
	vmovss xmm0, dword ptr [rip + menu_navigation_data_2f3560]
	vmovss xmm1, dword ptr [rip + menu_navigation_data_2f3564]
	vmovss xmm2, dword ptr [rip + menu_navigation_data_2f3568]
	call convert_hsv_to_rgb
	vmovss xmm0, dword ptr [rbp - 48]
	vmovss xmm6, dword ptr [rbp - 80]
	mov dword ptr [rip + data_2f356c], eax
.L1c25e3:
	test r14b, r14b
	je .L1c25fa
	push 5
	pop rdi
	call play_ui_sound
	vmovss xmm6, dword ptr [rbp - 80]
	vmovss xmm0, dword ptr [rbp - 48]
.L1c25fa:
	vxorps xmm3, xmm3, xmm3
	vcmpeqss xmm1, xmm3, dword ptr [rbp - 64]
	vcmpeqss xmm2, xmm0, xmm3
	vandps xmm1, xmm2, xmm1
	vmovd eax, xmm1
	and eax, 1
	or dword ptr [rip + menu_navigation_int_2f353c], eax
	je .L1c26ad
	vucomiss xmm0, xmm3
	jne .L1c2639
	jp .L1c2639
	vmovss xmm1, dword ptr [rbp - 64]
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm1, xmm2
	jne .L1c2639
	jnp .L1c26ad
.L1c2639:
	xor eax, eax
	cmp dword ptr [rip + menu_navigation_data_2f3558], 0
	lea rcx, [rip + data_2443c8]
	sete al
	vmulss xmm1, xmm6, dword ptr [rcx + 4*rax]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x0a,0x0f,0x13,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xbd,0x0a,0x13,0x00
.endif
	vmovss dword ptr [rbp - 80], xmm1
	call clamp_to_unit_range_1cd541
	vmovss dword ptr [rbp - 48], xmm0
	vmovss dword ptr [rip + menu_navigation_data_2f3564], xmm0
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 80]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xad,0x05,0xe4,0x0e,0x13,0x00
.else
	.byte 0xc4,0xe2,0x71,0xad,0x05,0x97,0x0a,0x13,0x00
.endif
	call clamp_to_unit_range_1cd541
	vmovss dword ptr [rip + menu_navigation_data_2f3568], xmm0
	vmovaps xmm2, xmm0
	vmovss xmm1, dword ptr [rbp - 48]
	vmovss xmm0, dword ptr [rip + menu_navigation_data_2f3560]
	call convert_hsv_to_rgb
	mov dword ptr [rip + data_2f356c], eax
.L1c26ad:
	mov eax, dword ptr [rip + data_2f356c]
	cmp eax, dword ptr [rbp - 372]
	jne .L1c26f1
	mov eax, dword ptr [rip + data_2f355c]
	cmp eax, dword ptr [rbp - 388]
	jne .L1c26f1
	vmovss xmm0, dword ptr [rip + menu_navigation_data_2f3560]
	vucomiss xmm0, dword ptr [rbp - 384]
	jne .L1c26f1
	jp .L1c26f1
	vmovss xmm0, dword ptr [rip + menu_navigation_data_2f3564]
	vucomiss xmm0, dword ptr [rbp - 380]
	jne .L1c26f1
	jnp .L1c26fb
.L1c26f1:
	mov dword ptr [rip + int_2f350c], 1
.L1c26fb:
	lea rdi, [rip + colour_picker_state]
	lea rsi, [rbp - 400]
	push 32
	pop rdx
	call memcmp
	test eax, eax
	je .L1c1969
	call commit_colour_picker_change
	jmp .L1c1969
.L1c2723:
	mov rbx, qword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 48]
.L1c272b:
	mov dword ptr [rip + menu_navigation_int_2cb9c0], r13d
	mov dword ptr [rip + menu_shown_row_limit], ebx
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 12
	pop rax
	push 24
	pop rbx
	cmove ebx, eax
	xor edi, edi
	call get_configured_button_code
	mov r15d, eax
	push 1
	pop r14
	mov edi, r14d
	call get_configured_button_code
	movsxd rcx, dword ptr [rip + bound_button_choice_one]
	lea rdx, [rip + data_27d726]
	lea rsi, [rip + data_27d71c]
	movzx ecx, word ptr [rdx + 2*rcx]
	movsxd rdx, dword ptr [rip + bound_button_choice_two]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, dword ptr [rip + menu_frame_counter]
	sub esi, dword ptr [rip + menu_navigation_int_30321c]
	cmp esi, 2
	jb .L1c27a1
	and dword ptr [rip + menu_navigation_int_30322c], 0
	and dword ptr [rip + menu_navigation_int_303228], 0
.L1c27a1:
	mov esi, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + menu_navigation_int_30321c], esi
	cmp dword ptr [rip + int_2f37f8], 0
	je .L1c29a2
	mov dword ptr [rip + menu_navigation_int_30322c], 3
	mov ebx, dword ptr [rip + menu_navigation_int_2f3804]
	mov eax, dword ptr [rip + int_2f37f8]
	test r12w, 64758
	je .L1c27e4
	xor r13d, r13d
	cmp eax, 1
	je .L1c32db
.L1c27e4:
	mov eax, dword ptr [rip + int_2f37f8]
	cmp eax, 1
	jne .L1c29e0
	cmp dword ptr [rip + int_2f3800], 0
	jne .L1c29e0
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 133
	jne .L1c2812
	call restore_saved_menu_position
.L1c2812:
	mov eax, dword ptr [rip + menu_page_number]
	mov rdi, qword ptr [rip + menu_search_data]
	lea rbx, [rip + typed_name_text]
	mov rdx, rbx
	mov dword ptr [rdi + 1524], eax
	mov eax, dword ptr [rip + selected_menu_row]
	mov dword ptr [rdi + 1528], eax
	mov eax, dword ptr [rip + menu_scroll_top_index]
	mov dword ptr [rdi + 1532], eax
	mov eax, dword ptr [rip + menu_tab_depth]
	mov dword ptr [rdi + 1536], eax
	vmovups ymm0, ymmword ptr [rip + menu_page_history]
	vmovups ymmword ptr [rdi + 1604], ymm0
	vmovups ymm0, ymmword ptr [rip + held_key_codes]
	vmovups ymmword ptr [rdi + 1540], ymm0
	vmovups ymm0, ymmword ptr [rip + menu_tab_page_stack]
	vmovups ymmword ptr [rdi + 1572], ymm0
	mov esi, dword ptr [rip + menu_page_number]
	vzeroupper
	call build_menu_search_results
	lea rdi, [rip + data_2f6a60]
	lea rsi, [rip + data_265287]
	call append_string
	lea rsi, [rip + menu_navigation_data_2f6aa0]
	mov rdi, rax
	mov rdx, rbx
	call copy_utf8_string
	lea rsi, [rip + menu_navigation_text_2656f6]
	mov rdi, rax
	call append_string
	mov r14, qword ptr [rip + menu_search_data]
	mov rdi, rax
	mov esi, dword ptr [r14 + 1504]
	call append_number
	cmp dword ptr [r14 + 1512], 0
	lea rcx, [rip + data_265828]
	lea rsi, [rip + text_25fec2]
	mov rdi, rax
	cmove rsi, rcx
	call append_string
	mov esi, dword ptr [rip + menu_page_number]
	mov eax, dword ptr [r14 + 1516]
	mov ecx, dword ptr [r14 + 1504]
	mov r8d, dword ptr [r14 + 1508]
	mov r9d, dword ptr [r14 + 1512]
	lea rdi, [rip + aSearchPDSDHits]
	mov rdx, rbx
	mov dword ptr [rsp], eax
	xor eax, eax
	call write_log_line
	mov rax, qword ptr [rip + menu_search_data]
	mov ecx, dword ptr [rax + 1504]
	test ecx, ecx
	je .L1c2ca2
	mov dword ptr [rip + int_2f37f8], 0
	cmp ecx, 1
	jne .L1c2964
	cmp dword ptr [rax + 1516], 0
	je .L1c32b0
.L1c2964:
	mov edi, 133
	xor esi, esi
	xor r13d, r13d
	call open_menu_page
	push -1
	pop rsi
	push 1
	pop rdx
	mov edi, 133
	call step_to_selectable_row
	mov edi, 133
	mov esi, eax
	call set_page_selection_keep_scroll
	inc dword ptr [rip + game_native_call_count]
	push 3
	pop rdi
	call play_ui_sound
	jmp .L1c32db
.L1c29a2:
	or r15d, eax
	or r15d, ecx
	or r15d, edx
	or r15d, 64754
	and r15d, r12d
	and r15d, 65531
	cmp dword ptr [rip + menu_navigation_int_303228], 0
	je .L1c2ad9
	and r12d, 4
	xor eax, eax
	or r12d, r15d
	setne al
	mov dword ptr [rip + menu_navigation_int_303228], eax
	jmp .L1c1969
.L1c29e0:
	mov eax, dword ptr [rip + int_2f37f8]
	cmp eax, 1
	jne .L1c2a42
	and dword ptr [rip + int_2f3800], 0
	mov ebx, dword ptr [rip + menu_page_number]
	mov dword ptr [rip + menu_navigation_int_2f3804], ebx
	mov edi, ebx
	mov eax, dword ptr [rip + selected_menu_row]
	mov dword ptr [rip + menu_cursor_row], eax
	call get_page_row_count
	mov dword ptr [rip + menu_page_row_count], eax
	mov eax, dword ptr [rip + selected_menu_row]
	inc eax
	mov dword ptr [rip + menu_navigation_int_2f380c], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + menu_navigation_int_2f3818], eax
	or dword ptr [rip + menu_navigation_int_2f3814], -1
	mov dword ptr [rip + int_2f37f8], 2
.L1c2a42:
	mov edi, ebx
	call get_page_row_count
	mov edi, ebx
	mov r13d, eax
	call get_visible_row_count
	mov qword ptr [rbp - 48], rax
	mov eax, dword ptr [rip + menu_page_number]
	xor eax, ebx
	test r13d, r13d
	setle cl
	and r12d, 64758
	or r12d, eax
	mov eax, dword ptr [rip + menu_page_row_count]
	setne r15b
	or r15b, cl
	test eax, eax
	setle cl
	or cl, r15b
	jne .L1c2aae
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rip + menu_navigation_int_2f3818]
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov edx, 600
	mov esi, 1200
	cmove esi, edx
	cmp ecx, esi
	jbe .L1c2cbe
.L1c2aae:
	mov dword ptr [rip + int_2f37f8], 0
	test r13d, r13d
	mov ecx, dword ptr [rip + menu_page_number]
	setle al
	cmp ecx, ebx
	setne cl
	or cl, al
	je .L1c2bea
	mov r13d, r14d
	jmp .L1c32db
.L1c2ad9:
	mov eax, dword ptr [rip + menu_navigation_int_30322c]
	test eax, eax
	setne cl
	test r12b, 4
	sete dl
	or dl, cl
	jne .L1c2b0d
	xor eax, eax
	test r15d, r15d
	mov ecx, dword ptr [rbp - 72]
	setne al
	and dword ptr [rip + menu_navigation_int_303220], 0
	lea eax, [rax + rax + 1]
	mov dword ptr [rip + menu_navigation_int_30322c], eax
	jmp .L1c2b5d
.L1c2b0d:
	cmp eax, 1
	jne .L1c2b33
	test r15d, r15d
	jne .L1c2b50
	mov ecx, dword ptr [rip + menu_navigation_int_303220]
	inc ecx
	mov dword ptr [rip + menu_navigation_int_303220], ecx
	cmp ecx, ebx
	ja .L1c2b50
	test r12b, 4
	je .L1c37bd
.L1c2b33:
	mov ecx, r12d
	and ecx, 4
	or ecx, r15d
	setne cl
	cmp eax, 2
	jne .L1c3237
	test cl, cl
	je .L1c3237
.L1c2b50:
	mov ecx, dword ptr [rbp - 72]
	mov dword ptr [rip + menu_navigation_int_30322c], 3
.L1c2b5d:
	test ecx, ecx
	mov ecx, r12d
	lea rdx, [rbp - 144]
	sete byte ptr [rbp - 84]
	cmp dword ptr [rbp - 88], 0
	setne byte ptr [rbp - 88]
	and ecx, 4294918143
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + menu_repeat_last_at]
	cmp eax, 2
	cmovae ecx, r12d
	setae byte ptr [rbp - 80]
	mov dword ptr [rbp - 48], ecx
	lea rcx, [rbp - 592]
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, dword ptr [rip + selected_menu_row]
	mov qword ptr [rbp - 64], rdx
	call get_menu_row
	test eax, eax
	je .L1c2bcc
	lea rdi, [rbp - 144]
	call is_option_selectable
	mov r12b, 1
	test eax, eax
	jne .L1c2f2e
.L1c2bcc:
	mov edi, dword ptr [rip + menu_page_number]
	cmp dword ptr [rip + selected_menu_row], 0
	js .L1c2eb0
	mov esi, dword ptr [rip + selected_menu_row]
	jmp .L1c2eb2
.L1c2bea:
	mov eax, dword ptr [rip + menu_cursor_row]
	dec r13d
	mov edi, ebx
	cmp eax, r13d
	cmovl r13d, eax
	mov esi, r13d
	call set_page_selection_keep_scroll
	mov r13d, r14d
	test r15b, r15b
	jne .L1c32db
	lea rdi, [rip + aLeonidaNoRowOn]
	call translate_text
	lea rbx, [rip + menu_navigation_data_303300]
	lea rsi, [rip + menu_navigation_data_30335a]
	mov rdx, rax
	mov rdi, rbx
	call copy_utf8_string
	lea r15, [rip + data_265287]
	lea rsi, [rip + menu_navigation_data_30335c]
	mov rdi, rax
	mov rdx, r15
	call copy_utf8_string
	lea r14, [rip + typed_name_text]
	lea rsi, [rip + menu_navigation_data_30339e]
	mov rdi, rax
	mov rdx, r14
	call copy_utf8_string
	lea rsi, [rip + menu_navigation_data_3033a0]
	mov rdi, rax
	mov rdx, r15
	call copy_utf8_string
	mov rdi, rbx
	call set_game_text_translated
	lea rdi, [rip + aNoRowOnThisPag]
	call translate_text
	lea rdi, [rip + aSS]
	xor r13d, r13d
	mov rsi, rax
	mov rdx, r14
	jmp .L1c322b
.L1c2ca2:
	cmp dword ptr [rax + 1516], 0
	je .L1c3194
	mov dword ptr [rip + int_2f3800], 1
	jmp .L1c32d8
.L1c2cbe:
	lea r12, [rbp - 400]
	xor edx, edx
	mov dword ptr [rbp - 80], r13d
	mov dword ptr [rbp - 64], ebx
.L1c2cce:
	xor ecx, ecx
	mov dword ptr [rbp - 152], edx
	cmp edx, 2
	je .L1c32d8
	mov r13d, dword ptr [rip + menu_navigation_int_2f380c]
	mov edx, dword ptr [rbp - 80]
	cmp r13d, edx
	cmovge r13d, ecx
	mov rcx, qword ptr [rbp - 48]
	sub edx, r13d
	cmp edx, ecx
	cmovge edx, ecx
	cmp edx, eax
	cmovge edx, eax
	mov eax, dword ptr [rip + menu_navigation_int_2f3814]
	mov qword ptr [rbp - 72], rdx
	test eax, eax
	jns .L1c2de3
	mov dword ptr [rip + menu_navigation_int_2f380c], r13d
	and dword ptr [rip + menu_navigation_int_2f3814], 0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + menu_row_action_at], eax
	cmp r13d, dword ptr [rip + menu_scroll_top_index]
	jl .L1c2d48
	mov eax, dword ptr [rip + menu_scroll_top_index]
	add eax, dword ptr [rbp - 48]
	lea r14d, [rdx + r13]
	cmp r14d, eax
	jle .L1c2dbf
.L1c2d48:
	mov rax, qword ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 80]
	mov edi, ebx
	mov r14, rdx
	lea esi, [r13 + rax]
	cmp esi, ecx
	cmovge esi, ecx
	dec esi
	call set_page_selection_keep_scroll
	call get_active_theme_id
	cmp eax, 13
	je .L1c2da2
	call get_active_theme_id
	cmp eax, 18
	je .L1c2da2
	call get_active_theme_id
	cmp eax, 52
	je .L1c2da2
	call get_active_theme_id
	cmp eax, 53
	je .L1c2da2
	call get_active_theme_id
	cmp eax, 54
	je .L1c2da2
	mov edi, dword ptr [rbp - 64]
	mov esi, r13d
	call set_page_selection_keep_scroll
.L1c2da2:
	xor eax, eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov ebx, dword ptr [rbp - 64]
	lea r14d, [r14 + r13]
	setne al
	lea eax, [rax + 2*rax + 3]
	mov dword ptr [rip + menu_navigation_int_2f3814], eax
.L1c2dbf:
	mov r15d, r13d
.L1c2dc2:
	cmp r15d, r14d
	jge .L1c2dd9
	mov edi, ebx
	mov esi, r15d
	mov rdx, r12
	call get_row_label_state
	inc r15d
	jmp .L1c2dc2
.L1c2dd9:
	mov eax, dword ptr [rip + menu_navigation_int_2f3814]
	mov rdx, qword ptr [rbp - 72]
.L1c2de3:
	mov rbx, r12
	mov r12d, dword ptr [rip + menu_frame_counter]
	sub r12d, dword ptr [rip + menu_row_action_at]
	cmp r12d, eax
	jb .L1c32d8
	lea r14d, [rdx + r13]
	mov r15d, r13d
.L1c2e04:
	cmp r15d, r14d
	jge .L1c2e3a
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 90
	pop rax
	push 45
	pop rcx
	cmove eax, ecx
	cmp r12d, eax
	jae .L1c2e3a
	mov edi, dword ptr [rbp - 64]
	mov esi, r15d
	mov rdx, rbx
	call get_row_label_state
	inc r15d
	cmp eax, 1
	je .L1c32d8
	jmp .L1c2e04
.L1c2e3a:
	mov r12, rbx
	mov ebx, dword ptr [rbp - 64]
	lea r15, [rip + typed_name_text]
.L1c2e47:
	cmp r13d, r14d
	jge .L1c2e7a
	mov edi, ebx
	mov esi, r13d
	mov rdx, r12
	call get_row_label_state
	cmp eax, 3
	jne .L1c2e75
	mov rdi, qword ptr [rbp - 400]
	mov rsi, r15
	call match_text_prefix
	test eax, eax
	jne .L1c32bc
.L1c2e75:
	inc r13d
	jmp .L1c2e47
.L1c2e7a:
	mov edx, dword ptr [rbp - 152]
	mov eax, dword ptr [rip + menu_page_row_count]
	or dword ptr [rip + menu_navigation_int_2f3814], -1
	mov r13d, 0
	inc edx
	sub eax, dword ptr [rbp - 72]
	mov dword ptr [rip + menu_page_row_count], eax
	mov dword ptr [rip + menu_navigation_int_2f380c], r14d
	jg .L1c2cce
	jmp .L1c32db
.L1c2eb0:
	xor esi, esi
.L1c2eb2:
	call find_selectable_row_near
	mov edi, dword ptr [rip + menu_page_number]
	lea r14, [rbp - 144]
	lea rcx, [rbp - 592]
	mov esi, eax
	mov r15d, eax
	mov rdx, r14
	call get_menu_row
	test eax, eax
	je .L1c2f03
	lea rdi, [rbp - 144]
	mov qword ptr [rbp - 64], rdi
	call is_option_selectable
	test eax, eax
	je .L1c2f03
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, r15d
	call set_page_selection_keep_scroll
	mov r12b, 1
	jmp .L1c2f2e
.L1c2f03:
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, dword ptr [rip + selected_menu_row]
	lea rcx, [rbp - 592]
	mov rdx, r14
	call get_menu_row
	xor ecx, ecx
	test eax, eax
	setne r12b
	cmovne rcx, r14
	mov qword ptr [rbp - 64], rcx
.L1c2f2e:
	mov r13d, dword ptr [rbp - 48]
	and r13d, 32768
	test r12b, r12b
	je .L1c2f6a
	test r13d, r13d
	je .L1c2f6a
	cmp dword ptr [rip + menu_navigation_int_303440], 0
	jne .L1c2f6a
	cmp byte ptr [rbp - 142], 16
	jne .L1c2f6a
	mov eax, dword ptr [rbp - 140]
	cmp eax, 2491
	ja .L1c2f6a
	inc eax
	mov dword ptr [rip + pending_menu_row_action], eax
.L1c2f6a:
	test r13d, r13d
	mov dword ptr [rip + menu_navigation_int_303440], r13d
	mov byte ptr [rbp - 72], r12b
	setne al
	cmp dword ptr [rip + menu_navigation_int_303444], 0
	mov dword ptr [rip + menu_navigation_int_303444], r13d
	sete cl
	and cl, r12b
	and cl, al
	cmp cl, 1
	jne .L1c334a
	movzx eax, byte ptr [rbp - 142]
	cmp eax, 16
	je .L1c2fe9
	cmp eax, 25
	jne .L1c3028
	mov ecx, dword ptr [rbp - 140]
	cmp rcx, 326
	ja .L1c3028
	mov edx, dword ptr [rip + menu_page_number]
	cmp edx, 39
	je .L1c2fd0
	mov edx, dword ptr [rip + menu_page_number]
	cmp edx, 113
	jne .L1c3028
.L1c2fd0:
	shl rcx, 4
	lea rax, [rip + data_2668f0]
	mov rdx, qword ptr [rcx + rax]
	push 1
	pop rdi
	mov esi, edi
	jmp .L1c3185
.L1c2fe9:
	mov edi, dword ptr [rbp - 140]
	cmp edi, 2492
	jl .L1c3028
	call get_list_item_hash
	cmp dword ptr [rbp - 140], 3003
	mov r14, rax
	jg .L1c332c
	cmp dword ptr [rip + spawn_file_entry_state], 1
	jne .L1c332c
	lea r8, [rip + spawn_file_name]
	jmp .L1c3337
.L1c3028:
	mov ecx, dword ptr [rip + menu_page_number]
	cmp al, 28
	jne .L1c308b
	cmp ecx, 41
	jne .L1c308b
	cmp dword ptr [rip + open_menu_page_id], 0
	js .L1c308b
	mov ecx, dword ptr [rip + open_menu_page_id]
	cmp ecx, 122
	jg .L1c308b
	movsxd rcx, dword ptr [rbp - 140]
	test rcx, rcx
	js .L1c308b
	cmp ecx, dword ptr [rip + livery_sticker_split_count]
	jge .L1c308b
	movsxd rax, dword ptr [rip + open_menu_page_id]
	lea rdx, [rip + data_271590]
	mov eax, dword ptr [rdx + 8*rax]
	mov rdx, qword ptr [rip + model_entry_table]
	mov edx, dword ptr [rdx + 8*rcx]
	shl rax, 32
	or rdx, rax
	push 1
	pop rdi
	push 5
	jmp .L1c3184
.L1c308b:
	mov ecx, dword ptr [rip + menu_page_number]
	cmp al, 82
	jne .L1c30f3
	cmp ecx, 121
	jne .L1c30f3
	mov edi, dword ptr [rbp - 140]
	call get_part_hash_by_id
	test eax, eax
	je .L1c30f3
	mov edi, dword ptr [rbp - 140]
	call get_part_hash_by_id
	mov r15d, dword ptr [rbp - 140]
	mov r14d, eax
	cmp r15d, 100
	jl .L1c3312
	add r15d, -100
	call get_saved_item_count
	mov rdx, qword ptr [rip + favorite_vehicle_list]
	mov rcx, r15
	xor r8d, r8d
	shl rcx, 5
	cmp r15d, eax
	lea rax, [rdx + rcx + 28]
	cmovb r8, rax
	jmp .L1c3324
.L1c30f3:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 65
	jne .L1c3136
	cmp byte ptr [rbp - 142], 54
	jne .L1c3136
	mov ebx, dword ptr [rbp - 140]
	push 6
	pop rdi
	call count_search_matches
	cmp ebx, eax
	jge .L1c3136
	mov edi, dword ptr [rbp - 140]
	lea rsi, [rbp - 400]
	call get_catalog_model_name
	push 1
	pop rdi
	push 6
	pop rsi
	mov rdx, rax
	jmp .L1c3185
.L1c3136:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 114
	jne .L1c334a
	cmp byte ptr [rbp - 142], 53
	jne .L1c334a
	mov esi, 4294901754
	add esi, dword ptr [rbp - 140]
	push 2
	pop rdi
	call find_nth_saved_item
	test eax, eax
	js .L1c334a
	mov rcx, qword ptr [rip + favorite_vehicle_list]
	mov eax, eax
	shl rax, 5
	mov rdx, qword ptr [rcx + rax + 16]
	push 1
	pop rdi
	push 2
.L1c3184:
	pop rsi
.L1c3185:
	xor ecx, ecx
	xor r8d, r8d
	call queue_favorite_change
	jmp .L1c334a
.L1c3194:
	lea rdi, [rip + aLeonidaNoRowIn]
	mov dword ptr [rip + int_2f37f8], 0
	lea rbx, [rip + typed_name_text]
	call translate_text
	lea r14, [rip + menu_navigation_data_3033a0]
	lea rsi, [rip + menu_navigation_data_3033fa]
	mov rdx, rax
	mov rdi, r14
	call copy_utf8_string
	lea r15, [rip + data_265287]
	lea rsi, [rip + menu_navigation_data_3033fc]
	mov rdi, rax
	mov rdx, r15
	call copy_utf8_string
	lea rsi, [rip + menu_navigation_data_30343e]
	mov rdi, rax
	mov rdx, rbx
	call copy_utf8_string
	lea rsi, [rip + menu_navigation_int_303440]
	mov rdi, rax
	mov rdx, r15
	call copy_utf8_string
	mov rdi, r14
	call set_game_text_translated
	lea rdi, [rip + aNoRowInTheMenu]
	call translate_text
	lea rdi, [rip + aSS]
	xor r13d, r13d
	mov rsi, rax
	mov rdx, rbx
.L1c322b:
	xor eax, eax
	call notify_formatted
	jmp .L1c32db
.L1c3237:
	cmp eax, 2
	jne .L1c32e7
	mov eax, dword ptr [rip + menu_navigation_int_303224]
	mov ecx, dword ptr [rbp - 72]
	shr ebx
	inc eax
	mov dword ptr [rip + menu_navigation_int_303224], eax
	cmp eax, ebx
	jb .L1c2b5d
	and dword ptr [rip + menu_navigation_int_30322c], 0
	cmp dword ptr [rip + is_theme_header_art_shown], 0
	je .L1c2b5d
	lea eax, [r13 - 105]
	cmp eax, 4
	ja .L1c3284
	push 25
	pop rdx
	bt edx, eax
	jb .L1c2b5d
.L1c3284:
	lea eax, [r13 - 200]
	cmp eax, 5
	jb .L1c2b5d
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	jne .L1c2b5d
	mov dword ptr [rip + int_2f37f4], 1
	jmp .L1c2b5d
.L1c32b0:
	xor edi, edi
	xor r13d, r13d
	call jump_to_search_result
	jmp .L1c32db
.L1c32bc:
	mov edi, ebx
	mov esi, r13d
	mov dword ptr [rip + int_2f37f8], 0
	call set_page_selection_keep_scroll
	push 3
	pop rdi
	call play_ui_sound
.L1c32d8:
	xor r13d, r13d
.L1c32db:
	mov dword ptr [rip + menu_navigation_int_303228], r13d
	jmp .L1c1969
.L1c32e7:
	mov ecx, dword ptr [rbp - 72]
	test r12b, 4
	jne .L1c2b5d
	cmp eax, 3
	jne .L1c2b5d
	test r15d, r15d
	jne .L1c2b5d
	and dword ptr [rip + menu_navigation_int_30322c], 0
	jmp .L1c2b5d
.L1c3312:
	mov edi, r15d
	call get_part_hash_by_id
	mov edi, eax
	call get_vehicle_name_by_hash
	mov r8, rax
.L1c3324:
	push 1
	pop rdi
	push 4
	pop rsi
	jmp .L1c333c
.L1c332c:
	mov rdi, r14
	call get_favorite_custom_name
	mov r8, rax
.L1c3337:
	push 1
	pop rdi
	xor esi, esi
.L1c333c:
	mov rdx, r14
	xor ecx, ecx
	call queue_favorite_change
	mov r12b, byte ptr [rbp - 72]
.L1c334a:
	test r13d, r13d
	setne bl
	cmp dword ptr [rip + menu_navigation_int_303448], 0
	mov dword ptr [rip + menu_navigation_int_303448], r13d
	sete r14b
	call count_used_hotkeys
	and r14b, r12b
	and r14b, bl
	cmp r14b, 1
	jne .L1c34df
	mov ecx, dword ptr [rip + menu_page_number]
	mov r15d, eax
	cmp ecx, 61
	jne .L1c33ea
	mov edi, dword ptr [rip + selected_menu_row]
	sub edi, 7
	setge al
	cmp edi, r15d
	setl cl
	and cl, al
	cmp cl, 1
	jne .L1c34df
	call remove_favourite_slot
	mov ebx, dword ptr [rip + selected_menu_row]
	mov edi, dword ptr [rip + menu_page_number]
	call get_page_row_count
	cmp ebx, eax
	jl .L1c34df
	mov r14d, dword ptr [rip + menu_page_number]
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, dword ptr [rip + selected_menu_row]
	push -1
	pop rdx
	call step_to_selectable_row
	mov edi, r14d
	mov esi, eax
	call set_page_selection_keep_scroll
	jmp .L1c34df
.L1c33ea:
	movsxd rax, dword ptr [rip + menu_page_number]
	lea rcx, [rip + pointer_2381d0]
	imul rax, rax, 24
	cmp qword ptr [rax + rcx], 0
	je .L1c34df
	mov rdi, qword ptr [rbp - 64]
	call is_row_bindable
	test eax, eax
	je .L1c34df
	mov edi, dword ptr [rip + menu_page_number]
	mov rsi, qword ptr [rbp - 64]
	call get_row_binding_id
	mov ecx, r15d
	mov r14d, eax
	xor edi, edi
	sar ecx, 31
	andn eax, ecx, r15d
	lea rcx, [rip + favourite_slot_targets]
.L1c343e:
	cmp rax, rdi
	je .L1c3451
	cmp dword ptr [rcx], r14d
	je .L1c3474
	inc rdi
	add rcx, 4
	jmp .L1c343e
.L1c3451:
	cmp r15d, 6
	jne .L1c3491
	lea rdi, [rip + aAll6CustomHotk]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	lea rsi, [rip + aAll6CustomHotk_0]
	jmp .L1c3480
.L1c3474:
	call remove_favourite_slot
	lea rsi, [rip + aHotkeyRemoved]
.L1c3480:
	mov rdi, qword ptr [rbp - 136]
	push -1
	pop rdx
	call show_leonida_message
	jmp .L1c34db
.L1c3491:
	call find_free_shortcut_key
	movsxd rcx, r15d
	lea rdx, [rip + favourite_slot_targets]
	lea rsi, [rip + aHotkey_0]
	mov dword ptr [rdx + 4*rcx], r14d
	lea rdx, [rip + favourite_slot_values]
	mov dword ptr [rdx + 4*rcx], eax
	mov dword ptr [rip + int_2cb86c], 0
	mov edx, eax
	mov rdi, qword ptr [rbp - 136]
	call show_leonida_message
	inc dword ptr [rip + game_native_call_count]
	push 3
	pop rdi
	call play_ui_sound
.L1c34db:
	mov r12b, byte ptr [rbp - 72]
.L1c34df:
	test r13d, r13d
	setne al
	cmp dword ptr [rip + menu_message_text], 0
	mov dword ptr [rip + menu_message_text], r13d
	sete cl
	and al, r12b
	and al, cl
	cmp al, 1
	jne .L1c3854
	call find_free_slot_of_six
	mov r15d, eax
	mov eax, dword ptr [rbp - 140]
	mov ecx, dword ptr [rip + menu_page_number]
	cmp ecx, 61
	jne .L1c358e
	mov r14d, dword ptr [rip + selected_menu_row]
	call count_used_hotkeys
	sub r14d, eax
	add r14d, -8
	setns al
	cmp r14d, r15d
	setl cl
	and cl, al
	cmp cl, 1
	jne .L1c3854
	mov edi, r14d
	call remove_hotkey_slot
	mov ebx, dword ptr [rip + selected_menu_row]
	mov edi, dword ptr [rip + menu_page_number]
	call get_page_row_count
	cmp ebx, eax
	jl .L1c3854
	mov r14d, dword ptr [rip + menu_page_number]
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, dword ptr [rip + selected_menu_row]
	push -1
	pop rdx
	call step_to_selectable_row
	mov edi, r14d
	mov esi, eax
	call set_page_selection_keep_scroll
	jmp .L1c3854
.L1c358e:
	mov ecx, dword ptr [rip + menu_page_number]
	cmp ecx, 70
	je .L1c35a8
	mov ecx, dword ptr [rip + menu_page_number]
	cmp ecx, 71
	jne .L1c3854
.L1c35a8:
	cmp byte ptr [rbp - 142], 53
	jne .L1c3854
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 208], ymm0
	cmp eax, 4096
	jl .L1c3619
	add eax, 4294963200
	cmp eax, dword ptr [rip + data_2c9c68]
	jge .L1c3850
	cmp dword ptr [rip + animation_play_state], 2
	jne .L1c3850
	lea rdx, [rip + menu_page_key_cache_id]
	mov eax, eax
	mov esi, dword ptr [rip + selected_animation_state]
	lea rcx, [rbp - 200]
	mov eax, dword ptr [rdx + 4*rax + 536]
	mov dword ptr [rcx - 8], esi
	mov dword ptr [rcx - 4], eax
	xor eax, eax
	cmp dword ptr [rip + animation_list_category], 0
	sete al
	mov edx, eax
	jmp .L1c364d
.L1c3619:
	lea ecx, [rax - 16]
	cmp ecx, 180
	ja .L1c370d
	imul rax, rax, 24
	lea rdx, [rip + data_223360]
	lea rcx, [rbp - 204]
	mov esi, dword ptr [rax + rdx - 384]
	mov eax, dword ptr [rax + rdx - 380]
	xor edx, edx
	mov dword ptr [rcx - 4], esi
.L1c364d:
	mov dword ptr [rcx], eax
	xor r8d, r8d
	mov eax, dword ptr [rip + animation_flag_choice]
	mov ecx, dword ptr [rip + animation_flag_choice]
	mov esi, dword ptr [rip + selected_spooner_list]
	mov edi, dword ptr [rip + selected_spooner_index]
	shl edi, 9
	xor ecx, 5
	xor esi, 2
	shl eax, 4
	add edi, 512
	or esi, ecx
	cmove r8d, edi
	or eax, edx
	or eax, r8d
.L1c3687:
	xor ecx, ecx
	cmp dword ptr [rip + animation_option_second], 0
	mov rdi, qword ptr [rbp - 136]
	lea r14, [rbp - 196]
	setne cl
	shl ecx, 8
	or ecx, eax
	mov dword ptr [r14 - 4], ecx
	vzeroupper
	call translate_text
	xor ecx, ecx
.L1c36b4:
	cmp rcx, 19
	je .L1c36d3
	mov dl, byte ptr [rax + rcx]
	test dl, dl
	je .L1c36d3
	mov byte ptr [rbp + rcx - 196], dl
	inc rcx
	jmp .L1c36b4
.L1c36cd:
	cmp byte ptr [rax + rdx], -65
	jg .L1c36dc
.L1c36d3:
	mov rdx, rcx
	sub rcx, 1
	jae .L1c36cd
.L1c36dc:
	mov byte ptr [rbp + rdx - 196], 0
	cmp dword ptr [rip + int_2cb930], 0
	je .L1c373f
	mov rdx, qword ptr [rbp - 208]
	mov ecx, dword ptr [rbp - 200]
	push 1
	pop rdi
	push 2
	pop rsi
	mov r8, r14
	call queue_favorite_change
	jmp .L1c3850
.L1c370d:
	add eax, 4294965248
	cmp eax, 9
	ja .L1c3850
	mov ecx, eax
	lea rdx, [rip + data_224d80]
	shl rcx, 4
	mov ecx, dword ptr [rcx + rdx]
	mov dword ptr [rbp - 208], ecx
	mov dword ptr [rbp - 204], eax
	push 2
	pop rax
	jmp .L1c3687
.L1c373f:
	lea r14, [rbp - 208]
	lea rdi, [rbp - 400]
	mov rsi, r14
	call format_place_label
	mov eax, dword ptr [r14]
	mov ecx, dword ptr [r14 + 4]
	mov edx, dword ptr [r14 + 8]
	mov esi, r15d
	lea r8, [rip + menu_navigation_data_2e2e78]
	xor edi, edi
	sar esi, 31
	andn esi, esi, r15d
.L1c3774:
	cmp rsi, rdi
	je .L1c3797
	cmp dword ptr [r8 - 8], eax
	jne .L1c378e
	cmp dword ptr [r8 - 4], ecx
	jne .L1c378e
	cmp dword ptr [r8], edx
	je .L1c3835
.L1c378e:
	inc rdi
	add r8, 32
	jmp .L1c3774
.L1c3797:
	cmp r15d, 6
	jne .L1c37d6
	lea rdi, [rip + aAll6AnimationH]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	lea rsi, [rip + aAll6AnimationH_0]
	jmp .L1c3841
.L1c37bd:
	and dword ptr [rip + menu_navigation_int_303224], 0
	mov ecx, dword ptr [rbp - 72]
	mov dword ptr [rip + menu_navigation_int_30322c], 2
	jmp .L1c2b5d
.L1c37d6:
	call find_free_shortcut_key
	vmovups ymm0, ymmword ptr [rbp - 208]
	movsxd rcx, r15d
	lea rsi, [rip + saved_place_slots]
	lea rdi, [rbp - 400]
	mov rdx, rcx
	shl rdx, 5
	vmovups ymmword ptr [rdx + rsi], ymm0
	lea rdx, [rip + hotkey_slot_values]
	lea rsi, [rip + aHotkey_0]
	mov dword ptr [rdx + 4*rcx], eax
	mov edx, eax
	mov dword ptr [rip + int_2cb86c], 0
	vzeroupper
	call show_leonida_message
	inc dword ptr [rip + game_native_call_count]
	push 3
	pop rdi
	call play_ui_sound
	jmp .L1c3850
.L1c3835:
	call remove_hotkey_slot
	lea rsi, [rip + aHotkeyRemoved]
.L1c3841:
	lea rdi, [rbp - 400]
	push -1
	pop rdx
	call show_leonida_message
.L1c3850:
	mov r12b, byte ptr [rbp - 72]
.L1c3854:
	mov r14d, dword ptr [rip + menu_navigation_int_303554]
	mov dword ptr [rip + menu_navigation_int_303554], r13d
	mov ebx, dword ptr [rip + selected_menu_row]
	mov edi, dword ptr [rip + menu_page_number]
	vzeroupper
	call get_value_for_special_id
	test r13d, r13d
	je .L1c396c
	test r14d, r14d
	jne .L1c396c
	mov ecx, dword ptr [rip + menu_page_number]
	mov r15d, eax
	cmp ecx, 233
	jne .L1c38ce
	mov eax, dword ptr [rip + selected_menu_row]
	cmp eax, 9
	jl .L1c38ce
	mov eax, dword ptr [rip + selected_menu_row]
	add eax, -9
	cmp eax, dword ptr [rip + int_2e35e0]
	jge .L1c38ce
	mov eax, 759
	add eax, dword ptr [rip + selected_menu_row]
	mov dword ptr [rip + chosen_ped_voice_index], eax
	push 3
	pop rdi
	call play_ui_sound
.L1c38ce:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 244
	jne .L1c3910
	mov eax, dword ptr [rip + selected_menu_row]
	cmp eax, 9
	jl .L1c3910
	mov eax, dword ptr [rip + selected_menu_row]
	add eax, -9
	cmp eax, dword ptr [rip + int_2e39fc]
	jge .L1c3910
	mov eax, 1271
	add eax, dword ptr [rip + selected_menu_row]
	mov dword ptr [rip + chosen_ped_style_index], eax
	push 3
	pop rdi
	call play_ui_sound
.L1c3910:
	mov eax, dword ptr [rip + menu_page_number]
	sub ebx, r15d
	cmp eax, 251
	je .L1c392d
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 230
	jne .L1c3933
.L1c392d:
	test ebx, ebx
	jns .L1c394a
	jmp .L1c396c
.L1c3933:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 231
	sete al
	test ebx, ebx
	setns cl
	test al, cl
	je .L1c396c
.L1c394a:
	cmp ebx, dword ptr [rip + nearby_ped_count]
	jge .L1c396c
	mov eax, ebx
	imul rdi, rax, 24
	add rdi, qword ptr [rip + nearby_ped_list]
	call toggle_picked_entity
	push 3
	pop rdi
	call play_ui_sound
.L1c396c:
	test r13d, r13d
	setne al
	cmp dword ptr [rip + menu_navigation_int_303558], 0
	sete bl
	xor edi, edi
	and bl, al
	cmp qword ptr [rbp - 64], 0
	je .L1c39a1
	cmp dword ptr [rip + is_menu_input_captured], 0
	jne .L1c39a1
	mov edi, dword ptr [rip + menu_page_number]
	mov rsi, qword ptr [rbp - 64]
	call get_color_list_kind
	mov edi, eax
.L1c39a1:
	xor eax, eax
	test edi, edi
	mov dword ptr [rip + menu_navigation_int_303558], r13d
	setne al
	and bl, al
	mov dword ptr [rip + int_2f34f8], eax
	cmp bl, 1
	jne .L1c3b77
	cmp edi, 60
	jne .L1c39d2
	cmp dword ptr [rip + is_portal_view_blocking], 0
	je .L1c3b63
.L1c39d2:
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 92], 16777215
	vmovups ymmword ptr [rip + colour_picker_state], ymm0
	cmp edi, 64
	jl .L1c3a5c
	lea rbx, [rbp - 208]
	mov dword ptr [rbp - 64], edi
	mov rsi, rbx
	vzeroupper
	call get_picker_color_entry
	mov r14, rax
	call get_theme_settings_block
	movsxd r13, dword ptr [rbx]
	mov edi, 16777215
	mov r15, rax
	and edi, dword ptr [rax + 4*r13 + 44]
	mov esi, dword ptr [rip + theme_accent_setting]
	call shift_color_hue_30
	mov rdi, r14
	mov ebx, eax
	mov dword ptr [rbp - 92], eax
	call theme_has_second_feature
	test eax, eax
	je .L1c3d00
	movzx eax, byte ptr [r14]
	mov cx, 100
	xor edx, edx
	movzx eax, byte ptr [r15 + 4*rax + 47]
	imul eax, eax, 255
	add eax, 50
	div cx
	movzx r12d, ax
	jmp .L1c3d04
.L1c3a5c:
	mov eax, r12d
	xor ebx, ebx
	lea rcx, [rbp - 144]
	mov r12d, edi
	test al, al
	mov eax, 0
	cmovne rax, rcx
	mov rdi, qword ptr [rax + 8]
	vzeroupper
	call translate_text
	mov qword ptr [rbp - 48], rax
	mov edi, dword ptr [rip + menu_page_number]
	call get_page_row_count
	mov r13d, eax
	lea r14, [rbp - 208]
	lea r15, [rbp - 400]
.L1c3aa2:
	mov rax, qword ptr [rbp - 64]
	cmp byte ptr [rax], 3
	jne .L1c3af7
	cmp ebx, r13d
	jge .L1c3af7
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, ebx
	mov rdx, r14
	mov rcx, r15
	call get_menu_row
	test eax, eax
	je .L1c3af3
	cmp byte ptr [rbp - 208], 4
	jne .L1c3af3
	mov edi, dword ptr [rip + menu_page_number]
	mov rsi, r14
	call get_color_list_kind
	cmp eax, r12d
	jne .L1c3af3
	mov rdi, qword ptr [rbp - 200]
	call translate_text
	mov qword ptr [rbp - 48], rax
.L1c3af3:
	inc ebx
	jmp .L1c3aa2
.L1c3af7:
	mov rdx, qword ptr [rbp - 48]
	lea rdi, [rip + data_2f35d8]
	lea rsi, [rip + browser_option_flags]
	call copy_utf8_string
	mov r15d, r12d
	cmp r12d, 60
	jne .L1c3b26
	call get_current_color_value
	mov ebx, eax
	mov dword ptr [rbp - 92], eax
	jmp .L1c44fa
.L1c3b26:
	cmp r15d, 40
	jl .L1c3dab
	mov eax, r12d
	lea rcx, [rip + theme_color_slots]
	mov r15d, r12d
	shl rax, 4
	mov edx, dword ptr [rax + rcx - 636]
	mov ebx, dword ptr [rax + rcx - 632]
	shl edx, 16
	shl ebx, 8
	or ebx, edx
	or ebx, dword ptr [rax + rcx - 628]
	jmp .L1c44f7
.L1c3b63:
	lea rdi, [rip + aNotInAVehicle]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L1c3b77:
	mov cl, byte ptr [rbp - 88]
	and cl, byte ptr [rbp - 84]
	mov al, byte ptr [rbp - 80]
	mov r13d, dword ptr [rbp - 52]
	and al, cl
	mov byte ptr [rbp - 80], al
	test r13b, r13b
	je .L1c3c64
	cmp dword ptr [rip + is_spooner_mode_on], 0
	je .L1c3bb3
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 64
	jne .L1c3bb3
	call is_tab_bar_page
	test eax, eax
	je .L1c4285
.L1c3bb3:
	movsxd rbx, dword ptr [rip + menu_tab_depth]
	test rbx, rbx
	je .L1c3cbe
	call is_tab_bar_page
	cmp ebx, 1
	jne .L1c3bde
	test eax, eax
	je .L1c3bde
	cmp dword ptr [rip + held_key_codes], 0
	je .L1c3cd5
.L1c3bde:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 70
	jne .L1c3de2
	mov eax, dword ptr [rip + menu_back_stack_depth]
	test eax, eax
	je .L1c3e01
.L1c3bfb:
	movsxd rdx, eax
	lea ecx, [rdx - 1]
	lea rax, [rdx - 1]
	mov dword ptr [rip + menu_back_stack_depth], ecx
	lea rcx, [rip + menu_page_key_cache_id]
	mov edx, dword ptr [rcx + 4*rdx + 280]
	test edx, edx
	js .L1c3c43
	mov esi, dword ptr [rip + menu_page_number]
	cmp esi, 70
	jne .L1c3c43
	mov dword ptr [rip + menu_page_key_cache_id], edx
	or dword ptr [rip + data_2c9a8c], -1
	and dword ptr [rip + menu_navigation_data_2c9a9c], 0
	and dword ptr [rip + menu_page_scroll_offset], 0
.L1c3c43:
	mov esi, dword ptr [rcx + 4*rax + 380]
	mov edx, dword ptr [rcx + 4*rax + 1560]
	push 70
	pop rdi
	call open_page_at_row
	inc dword ptr [rip + int_30355c]
	jmp .L1c3e32
.L1c3c64:
	and al, r12b
	cmp al, 1
	jne .L1c3e48
	inc dword ptr [rip + int_303170]
	movzx eax, byte ptr [rbp - 144]
	cmp eax, 1
	jne .L1c3d84
	movzx esi, byte ptr [rbp - 143]
	mov rdx, qword ptr [rbp - 136]
	mov ecx, dword ptr [rbp - 140]
	lea rdi, [rip + aPageDSAD]
	xor eax, eax
	call write_log_line
	movzx edi, byte ptr [rbp - 143]
	mov esi, dword ptr [rbp - 140]
	call open_menu_page
	jmp .L1c3e40
.L1c3cbe:
	cmp dword ptr [rip + menu_page_number], 0
	je .L1c3cd5
	xor edi, edi
	xor esi, esi
	call set_page_selection_keep_scroll
	jmp .L1c3e32
.L1c3cd5:
	lea rdi, [rip + aMenuClose]
	xor eax, eax
	mov dword ptr [rip + is_menu_open], 0
	call write_log_line
	push 1
	pop rdi
	call play_ui_sound
	inc dword ptr [rip + game_native_call_count]
	jmp .L1c3e40
.L1c3d00:
	push -1
	pop r12
.L1c3d04:
	mov esi, dword ptr [rbp - 64]
	lea rdi, [rip + aHeader_0]
	and esi, 63
	call skip_to_nth_string
	mov rdi, rax
	call translate_text
	lea rdi, [rip + data_2f35d8]
	lea rsi, [rip + browser_option_flags]
	mov rdx, rax
	call copy_utf8_string
	test byte ptr [r14 + 1], 1
	je .L1c3d7b
	lea rsi, [rip + data_2655e6]
	mov rdi, rax
	call append_string
	movzx edx, byte ptr [r14]
	xor ecx, ecx
	mov r15, rax
	lea rax, [rip + pointer_23e020]
	cmp r13d, edx
	setne cl
	mov rdi, qword ptr [rax + 8*rcx]
	call translate_text
	lea rsi, [rip + browser_option_flags]
	mov rdi, r15
	mov rdx, rax
	call copy_utf8_string
.L1c3d7b:
	mov r15d, dword ptr [rbp - 64]
	jmp .L1c44fe
.L1c3d84:
	cmp eax, 4
	jne .L1c4231
	cmp byte ptr [rbp - 142], 0
	je .L1c4231
.L1c3d9a:
	lea rdi, [rbp - 144]
	call activate_menu_option
	jmp .L1c3e40
.L1c3dab:
	xor eax, eax
	cmp byte ptr [rbp - 72], 0
	lea rcx, [rbp - 144]
	lea rdx, [rbp - 92]
	cmovne rax, rcx
	mov rax, qword ptr [rax + 16]
	mov esi, dword ptr [rax]
	mov rdi, qword ptr [rbp - 64]
	call get_choice_color
	test eax, eax
	je .L1c44e1
	mov ebx, dword ptr [rbp - 92]
	mov r15d, r12d
	jmp .L1c44fa
.L1c3de2:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 71
	mov eax, dword ptr [rip + menu_back_stack_depth]
	sete cl
	test eax, eax
	setne dl
	test cl, dl
	jne .L1c3bfb
.L1c3e01:
	lea rcx, [rip + held_key_codes]
	lea r8, [rip + menu_tab_page_stack]
	lea rax, [rbx - 1]
	mov edi, dword ptr [rcx + 4*rbx - 4]
	lea rcx, [rip + menu_page_history]
	mov esi, dword ptr [r8 + 4*rbx - 4]
	mov dword ptr [rip + menu_tab_depth], eax
	mov edx, dword ptr [rcx + 4*rbx - 4]
	call open_page_at_row
.L1c3e32:
	inc dword ptr [rip + game_native_call_count]
	push 4
	pop rdi
	call play_ui_sound
.L1c3e40:
	mov r13d, dword ptr [rbp - 52]
	mov r12b, byte ptr [rbp - 72]
.L1c3e48:
	mov edx, dword ptr [rbp - 48]
	mov ecx, 262
	mov ebx, edx
	bextr ecx, edx, ecx
	shr ebx, 4
	mov eax, ebx
	and ebx, 2
	and eax, 1
	lea r15d, [rax + 2*rcx]
	mov eax, 263
	bextr eax, edx, eax
	or ebx, eax
	test r13b, r13b
	jne .L1c3ed8
	mov al, byte ptr [rbp - 80]
	and al, r12b
	cmp al, 1
	jne .L1c3e8a
	cmp byte ptr [rbp - 144], 1
	je .L1c3ed8
.L1c3e8a:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, dword ptr [rip + menu_navigation_int_2cb9a8]
	jne .L1c3ed8
	mov eax, dword ptr [rip + menu_tab_depth]
	cmp eax, dword ptr [rip + menu_navigation_int_303174]
	mov ecx, dword ptr [rip + menu_page_number]
	mov dword ptr [rip + menu_navigation_int_2cb9a8], ecx
	mov dword ptr [rip + menu_navigation_int_303174], eax
	jne .L1c3ef0
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + menu_repeat_last_at]
	mov r12d, ebx
	cmp eax, 2
	jb .L1c3f0f
	mov r12d, dword ptr [rip + menu_navigation_int_303178]
	and r12d, ebx
	jmp .L1c3f0f
.L1c3ed8:
	mov eax, dword ptr [rip + menu_page_number]
	mov ecx, dword ptr [rip + menu_tab_depth]
	mov dword ptr [rip + menu_navigation_int_2cb9a8], eax
	mov dword ptr [rip + menu_navigation_int_303174], ecx
.L1c3ef0:
	mov dword ptr [rip + menu_shoulder_button_bits], r15d
	test r15d, r15d
	je .L1c3f04
	mov eax, dword ptr [rip + frame_time_microseconds]
	jmp .L1c3f06
.L1c3f04:
	xor eax, eax
.L1c3f06:
	mov r12d, ebx
	mov dword ptr [rip + menu_hold_repeat_value], eax
.L1c3f0f:
	mov esi, dword ptr [rip + menu_shoulder_button_bits]
	mov edx, dword ptr [rip + menu_hold_repeat_value]
	mov edi, r15d
	mov dword ptr [rip + menu_navigation_int_303178], r12d
	call is_hold_repeat_complete
	xor r14d, r14d
	test eax, eax
	jne .L1c3f52
	mov esi, dword ptr [rip + int_2ed714]
	mov edx, dword ptr [rip + settings_counter_value]
	andn r14d, r12d, ebx
	mov edi, r14d
	call is_hold_repeat_complete
	xor ecx, ecx
	test eax, eax
	cmovne r15d, ecx
.L1c3f52:
	lea rsi, [rip + menu_shoulder_button_bits]
	lea rdx, [rip + menu_hold_repeat_value]
	mov edi, r15d
	call should_fire_repeat_step
	cmp r15d, 3
	je .L1c3faf
	test eax, eax
	je .L1c3faf
	mov edi, dword ptr [rip + menu_hold_repeat_value]
	call update_repeat_phase_timing
	mov r12d, dword ptr [rip + menu_page_number]
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, dword ptr [rip + selected_menu_row]
	mov edx, r15d
	and edx, -2
	dec edx
	call step_to_selectable_row
	mov edi, r12d
	mov esi, eax
	call set_page_selection_keep_scroll
	push 2
	pop rdi
	call play_ui_sound
.L1c3faf:
	mov r12d, dword ptr [rip + int_2ed714]
	and r12d, r14d
	cmp dword ptr [rip + wardrobe_rebuild_flags], 0
	je .L1c3fd0
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 27
	sete bl
	jmp .L1c3fd2
.L1c3fd0:
	xor ebx, ebx
.L1c3fd2:
	test r12d, r12d
	jne .L1c3fdf
	and qword ptr [rip + menu_navigation_long_3030e8], 0
.L1c3fdf:
	lea rsi, [rip + int_2ed714]
	lea rdx, [rip + settings_counter_value]
	mov edi, r14d
	call should_fire_repeat_step
	mov dl, byte ptr [rbp - 72]
	cmp r14d, 3
	setne cl
	and dl, al
	and dl, cl
	mov ecx, r13d
	or cl, byte ptr [rbp - 80]
	not dl
	or bl, cl
	mov byte ptr [rbp - 64], cl
	or bl, dl
	test bl, 1
	jne .L1c4043
	cmp byte ptr [rbp - 144], 2
	je .L1c4043
	test r12d, r12d
	je .L1c4173
.L1c4029:
	mov esi, r14d
	lea rdi, [rbp - 144]
	mov edx, r12d
	and esi, -2
	dec esi
	vzeroupper
	call change_option_value
.L1c4043:
	mov r12d, dword ptr [rbp - 48]
	lea rsi, [rip + menu_navigation_data_303184]
	lea rdx, [rip + menu_navigation_int_303188]
	and r12d, 3072
	mov edi, r12d
	call should_fire_repeat_step
	mov ecx, dword ptr [rip + menu_page_number]
	cmp ecx, 77
	je .L1c407a
	mov ecx, dword ptr [rip + menu_page_number]
	cmp ecx, 95
	jne .L1c4081
.L1c407a:
	test r12d, r12d
	jne .L1c4091
	jmp .L1c409e
.L1c4081:
	mov ecx, dword ptr [rip + menu_page_number]
	test r12d, r12d
	je .L1c409e
	cmp ecx, 98
	jne .L1c409e
.L1c4091:
	cmp r12d, dword ptr [rip + menu_navigation_int_303180]
	jne .L1c412a
.L1c409e:
	test eax, eax
	sete al
	cmp r12d, 3072
	sete cl
	or cl, r13b
	or cl, al
	or cl, byte ptr [rbp - 80]
	test cl, 1
	jne .L1c43a2
	push 2
	pop rbx
	call is_tab_navigation_active
	test eax, eax
	je .L1c41dd
	xor r13d, r13d
	bt dword ptr [rbp - 48], 11
	mov eax, dword ptr [rip + menu_page_number]
	adc r13d, -1
	or r13d, 1
	cmp eax, 193
	jne .L1c4207
	call get_theme_tab_index
	test eax, eax
	js .L1c4378
	lea eax, [r13 + rax + 7]
	push 7
	pop rcx
	xor edx, edx
	mov edi, 193
	xor esi, esi
	div ecx
	movsxd rax, dword ptr [rip + menu_tab_depth]
	lea rcx, [rip + menu_tab_page_stack]
	mov dword ptr [rcx + 4*rax - 4], edx
	xor edx, edx
	call set_selection_and_scroll
	jmp .L1c4168
.L1c412a:
	xor eax, eax
	bt dword ptr [rbp - 48], 11
	mov ecx, 0
	adc ecx, -1
	or ecx, 1
	add dword ptr [rip + note_page_selection], ecx
	cmp dword ptr [rip + note_page_selection], 0
	js .L1c415f
	mov ecx, dword ptr [rip + note_page_selection]
	push 4
	pop rax
	cmp ecx, 4
	jg .L1c415f
	mov eax, dword ptr [rip + note_page_selection]
.L1c415f:
	push 5
	pop rbx
	mov dword ptr [rip + note_page_selection], eax
.L1c4168:
	inc dword ptr [rip + game_native_call_count]
	jmp .L1c439b
.L1c4173:
	mov eax, dword ptr [rbp - 152]
	and eax, dword ptr [rbp - 48]
	test al, -96
	je .L1c4029
	mov rax, qword ptr [rbp - 128]
	mov qword ptr [rip + menu_navigation_long_3030e8], rax
	test rax, rax
	je .L1c4029
	vmovups ymm0, ymmword ptr [rip + menu_navigation_data_2cabf0]
	vmovups ymm1, ymmword ptr [rip + theme_color_slots]
	vmovups ymmword ptr [rip + menu_frame_settings_copy], ymm0
	vmovups ymmword ptr [rip + menu_navigation_block_3030f0], ymm1
	mov ecx, dword ptr [rip + is_colour_picker_open]
	mov dword ptr [rip + menu_navigation_int_303130], ecx
	mov ecx, dword ptr [rip + weather_override_mode]
	mov dword ptr [rip + menu_navigation_int_303134], ecx
	mov eax, dword ptr [rax]
	mov dword ptr [rip + menu_navigation_int_303138], eax
	jmp .L1c4029
.L1c41dd:
	call is_tab_bar_page
	test eax, eax
	je .L1c4294
	call get_current_tab_index
	xor edx, edx
	bt dword ptr [rbp - 48], 11
	mov esi, eax
	adc edx, -1
	xor edi, edi
	or edx, 1
	call step_to_selectable_row
	jmp .L1c4225
.L1c4207:
	call get_current_tab_index
	xor edi, edi
	mov esi, eax
	mov edx, r13d
	call step_to_selectable_row
	cmp dword ptr [rip + menu_page_number], 0
	je .L1c4392
.L1c4225:
	mov edi, eax
	call switch_to_tab
	jmp .L1c439b
.L1c4231:
	test eax, eax
	je .L1c3d9a
	mov r13d, dword ptr [rbp - 52]
	mov r12b, byte ptr [rbp - 72]
	cmp eax, 4
	je .L1c424f
	cmp eax, 2
	jne .L1c3e48
.L1c424f:
	mov ecx, dword ptr [rip + menu_page_number]
	push 1
	pop rsi
	cmp eax, 4
	jne .L1c4272
	cmp ecx, 148
	jne .L1c4272
	mov rax, qword ptr [rbp - 128]
	cmp dword ptr [rax], 0
	jle .L1c4272
	xor esi, esi
	sub esi, dword ptr [rax]
.L1c4272:
	lea rdi, [rbp - 144]
	xor edx, edx
	call change_option_value
	jmp .L1c3e40
.L1c4285:
	mov dword ptr [rip + menu_navigation_int_3030d8], 1
	jmp .L1c3e48
.L1c4294:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 77
	je .L1c43a2
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 95
	je .L1c43a2
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 98
	je .L1c43a2
	mov edi, dword ptr [rip + menu_page_number]
	call get_page_row_count
	mov edi, dword ptr [rip + menu_page_number]
	mov r13d, eax
	call get_visible_row_count
	cmp r13d, eax
	jle .L1c43a2
	mov edi, dword ptr [rip + menu_navigation_int_303188]
	call update_repeat_phase_timing
	mov eax, dword ptr [rip + menu_page_number]
	mov dword ptr [rbp - 72], eax
	mov r13d, dword ptr [rip + menu_page_number]
	mov eax, dword ptr [rip + selected_menu_row]
	mov qword ptr [rbp - 152], rax
	push -1
	pop rsi
	push 1
	pop rdx
	mov edi, r13d
	mov dword ptr [rbp - 84], edx
	call step_to_selectable_row
	mov edi, r13d
	mov dword ptr [rbp - 80], eax
	mov dword ptr [rbp - 88], r13d
	xor esi, esi
	push -1
	pop rdx
	mov r13d, edx
	call step_to_selectable_row
	mov rcx, qword ptr [rbp - 152]
	bt dword ptr [rbp - 48], 11
	lea edx, [rcx + 10]
	mov rdi, rcx
	lea ecx, [rcx - 10]
	cmovb ecx, edx
	jb .L1c460a
	mov esi, eax
	cmp edi, dword ptr [rbp - 80]
	jle .L1c4629
	mov eax, dword ptr [rbp - 80]
	mov esi, eax
	cmp ecx, eax
	jle .L1c4629
	push -1
	pop rax
	mov dword ptr [rbp - 84], eax
	push 1
	pop r13
	jmp .L1c4617
.L1c4378:
	mov esi, dword ptr [rip + selected_menu_row]
	mov edi, 193
	mov edx, r13d
	call step_to_selectable_row
	mov edi, 193
	jmp .L1c4394
.L1c4392:
	xor edi, edi
.L1c4394:
	mov esi, eax
.L1c4396:
	call set_page_selection_keep_scroll
.L1c439b:
	mov edi, ebx
	call play_ui_sound
.L1c43a2:
	or r15d, r12d
	mov dword ptr [rip + menu_navigation_int_303180], r12d
	jne .L1c43b8
	mov dword ptr [rip + menu_scroll_repeat_phase], 0
.L1c43b8:
	mov ecx, dword ptr [rip + menu_navigation_direction]
	mov ebx, dword ptr [rbp - 96]
	xor eax, eax
	test ebx, ebx
	je .L1c43cf
	mov eax, dword ptr [rip + frame_time_microseconds]
	add eax, ecx
.L1c43cf:
	mov dword ptr [rip + menu_navigation_direction], eax
	cmp ecx, 499994
	ja .L1c4419
	cmp eax, 499995
	jb .L1c4419
	cmp dword ptr [rip + menu_tab_depth], 0
	je .L1c4419
	and dword ptr [rip + menu_tab_depth], 0
	mov edi, dword ptr [rip + held_key_codes]
	mov esi, dword ptr [rip + menu_tab_page_stack]
	mov edx, dword ptr [rip + menu_page_history]
	call open_page_at_row
	inc dword ptr [rip + game_native_call_count]
	push 4
	pop rdi
	call play_ui_sound
.L1c4419:
	mov eax, dword ptr [rip + menu_page_number]
	xor ecx, ecx
	cmp eax, 64
	sete cl
	and dword ptr [rip + menu_navigation_int_3030d8], ecx
	je .L1c445e
	test ebx, ebx
	jne .L1c445e
	xor eax, eax
	lea rdi, [rip + aMenuClose]
	mov dword ptr [rip + is_menu_open], eax
	xor eax, eax
	and dword ptr [rip + menu_navigation_int_3030d8], 0
	call write_log_line
	push 1
	pop rdi
	call play_ui_sound
	inc dword ptr [rip + game_native_call_count]
.L1c445e:
	test byte ptr [rbp - 64], 1
	jne .L1c446d
	and dword ptr [rbp - 48], 35840
	je .L1c4472
.L1c446d:
	call keep_selection_and_scroll_valid
.L1c4472:
	mov rax, qword ptr [rip + edited_option_value_pointer]
	test rax, rax
	sete cl
	test r14d, r14d
	setne dl
	or dl, cl
	jne .L1c1969
	mov edx, dword ptr [rax]
	and qword ptr [rip + edited_option_value_pointer], 0
	mov esi, dword ptr [rip + menu_page_number]
	mov rax, qword ptr [rip + edited_option_callback]
	mov ecx, edx
	test rax, rax
	setne dil
	test edx, edx
	setns dl
	and dl, dil
	cmp dl, 1
	jne .L1c44c0
	mov r8, qword ptr [rax + 8*rcx]
	jmp .L1c44c7
.L1c44c0:
	lea r8, [rip + data_265828]
.L1c44c7:
	lea rdi, [rip + aSetPDSDS]
	lea rdx, [rip + data_3031a0]
	xor eax, eax
	call write_log_line
	jmp .L1c1969
.L1c44e1:
	movsxd rax, r12d
	lea rcx, [rip + theme_palette_colors]
	mov ebx, 16777215
	mov r15d, r12d
	and ebx, dword ptr [rcx + 4*rax - 4]
.L1c44f7:
	mov dword ptr [rbp - 92], ebx
.L1c44fa:
	push -1
	pop r12
.L1c44fe:
	lea rdi, [rip + menu_navigation_data_2f3560]
	mov esi, ebx
	call convert_rgb_to_hsv
	mov dword ptr [rip + colour_picker_state], r15d
	mov dword ptr [rip + data_2f355c], r12d
	mov dword ptr [rip + int_2f3510], ebx
	mov dword ptr [rip + menu_navigation_int_2f3514], r12d
	lea rcx, [rbp - 144]
	vmovups ymm0, ymmword ptr [rip + colour_picker_state]
	vmovups ymmword ptr [rip + block_2f3570], ymm0
	mov eax, dword ptr [rip + menu_page_number]
	mov dword ptr [rip + int_2f3504], eax
	xor eax, eax
	cmp byte ptr [rbp - 72], 0
	cmove rcx, rax
	mov edx, dword ptr [rcx + 28]
	mov dword ptr [rip + int_2f3508], edx
	mov rcx, qword ptr [rcx + 16]
	mov qword ptr [rip + long_2f3518], rcx
	mov ecx, dword ptr [rip + game_blocking_state_flags]
	mov dword ptr [rip + int_2f3520], ecx
	mov dword ptr [rip + colour_picker_owner], eax
	and dword ptr [rip + menu_navigation_int_2f353c], 0
	and dword ptr [rip + int_2f350c], 0
	mov dword ptr [rip + int_2f3500], eax
	and dword ptr [rip + int_2f3524], 0
	and dword ptr [rip + int_2f352c], 0
	and dword ptr [rip + int_2f3544], 0
	and qword ptr [rip + menu_navigation_long_2f3548], 0
	and qword ptr [rip + long_2f3534], 0
	vzeroupper
	call commit_colour_picker_change
	inc dword ptr [rip + int_2f34f4]
	lea r14, [rbp - 400]
	mov esi, ebx
	inc dword ptr [rip + game_script_call_count]
	mov rdi, r14
	mov dword ptr [rip + int_2f34f0], 1
	call format_hex_color
	lea rdi, [rip + aColourPickerDS]
	mov esi, r15d
	mov rdx, r14
	xor eax, eax
	call write_log_line
	push 3
	pop rdi
	call play_ui_sound
	and dword ptr [rip + int_2ed714], 0
	jmp .L1c1969
.L1c460a:
	mov esi, dword ptr [rbp - 80]
	cmp edi, eax
	jge .L1c4629
	mov esi, eax
	cmp ecx, eax
	jge .L1c4629
.L1c4617:
	mov edi, dword ptr [rbp - 88]
	mov edx, dword ptr [rbp - 84]
	mov esi, r13d
	add esi, ecx
	call step_to_selectable_row
	mov esi, eax
.L1c4629:
	mov edi, dword ptr [rbp - 72]
	jmp .L1c4396
	.size handle_menu_frame, . - handle_menu_frame
.endif

// Says whether an option's kind byte is one the highlight may rest on.
.ifndef FROM_C_is_option_selectable
	.section .text.is_option_selectable,"ax",@progbits
	.globl is_option_selectable
	.type is_option_selectable,@function
is_option_selectable:
	mov cl, byte ptr [rdi]
	xor eax, eax
	add cl, -7
	cmp cl, -2
	setb al
	ret
	.size is_option_selectable, . - is_option_selectable
.endif

// Restores a pending selection and repairs highlight and scroll when page or row count changes.
.ifndef FROM_C_keep_selection_and_scroll_valid
	.section .text.keep_selection_and_scroll_valid,"ax",@progbits
	.globl keep_selection_and_scroll_valid
	.type keep_selection_and_scroll_valid,@function
keep_selection_and_scroll_valid:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp dword ptr [rip + is_menu_open], 0
	je .L1c8fc0
	mov edi, dword ptr [rip + menu_page_number]
	call get_page_row_count
	mov ebx, eax
	jmp .L1c8fc3
.L1c8fc0:
	push -1
	pop rbx
.L1c8fc3:
	mov eax, dword ptr [rip + pending_page_row]
	test eax, eax
	js .L1c900b
	mov ecx, dword ptr [rip + menu_page_number]
	cmp ecx, eax
	jne .L1c9004
	mov eax, dword ptr [rip + selected_menu_row]
	cmp eax, dword ptr [rip + menu_opened_row]
	jne .L1c9004
	mov r14d, dword ptr [rip + menu_frame_counter]
	sub r14d, dword ptr [rip + menu_navigation_int_3031ec]
	push 60
	pop rdi
	call scale_by_frame_rate
	cmp r14d, eax
	jbe .L1c9152
.L1c9004:
	or dword ptr [rip + pending_page_row], -1
.L1c900b:
	mov ecx, dword ptr [rip + menu_page_number]
	mov eax, dword ptr [rip + menu_navigation_int_2cb9ac]
	cmp ecx, eax
	jne .L1c9027
	cmp ebx, dword ptr [rip + menu_navigation_int_2cb9b0]
	je .L1c9143
.L1c9027:
	mov ecx, dword ptr [rip + menu_page_number]
	mov edx, dword ptr [rip + menu_page_number]
	xor r15d, r15d
	mov dword ptr [rip + menu_navigation_int_2cb9b0], ebx
	cmp ecx, eax
	mov dword ptr [rip + menu_navigation_int_2cb9ac], edx
	sete cl
	test ebx, ebx
	jle .L1c9143
	mov byte ptr [rbp - 41], cl
	mov edi, dword ptr [rip + menu_page_number]
	call get_visible_row_count
	mov ecx, ebx
	sub ecx, eax
	mov eax, ecx
	sar eax, 31
	cmp dword ptr [rip + selected_menu_row], 0
	js .L1c9082
	mov edx, dword ptr [rip + selected_menu_row]
	cmp edx, ebx
	jge .L1c9087
	mov r14d, dword ptr [rip + selected_menu_row]
	jmp .L1c908b
.L1c9082:
	xor r14d, r14d
	jmp .L1c908b
.L1c9087:
	lea r14d, [rbx - 1]
.L1c908b:
	andn r13d, eax, ecx
	cmp dword ptr [rip + selected_menu_row], 0
	js .L1c90c6
	mov eax, dword ptr [rip + selected_menu_row]
	cmp eax, ebx
	jge .L1c90c6
	mov eax, dword ptr [rip + menu_scroll_top_index]
	mov r12b, 1
	cmp eax, r13d
	jle .L1c90c9
	mov edi, dword ptr [rip + menu_page_number]
	xor esi, esi
	call get_page_note_rows
	test eax, eax
	setne r12b
	jmp .L1c90c9
.L1c90c6:
	xor r12d, r12d
.L1c90c9:
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, r14d
	call find_selectable_row_near
	mov ebx, eax
	test r12b, r12b
	je .L1c90e5
	cmp ebx, r14d
	jne .L1c9103
	jmp .L1c9136
.L1c90e5:
	cmp dword ptr [rip + selected_menu_row], 0
	jns .L1c9103
	mov edi, dword ptr [rip + menu_page_number]
	push -1
	pop rsi
	push 1
	pop rdx
	call step_to_selectable_row
	test eax, eax
	js .L1c9136
.L1c9103:
	mov eax, dword ptr [rip + menu_scroll_top_index]
	cmp eax, r13d
	jle .L1c9115
	mov dword ptr [rip + menu_scroll_top_index], r13d
.L1c9115:
	mov edi, dword ptr [rip + menu_page_number]
	mov esi, ebx
	call set_page_selection_keep_scroll
	inc dword ptr [rip + game_native_call_count]
	mov eax, dword ptr [rip + selected_menu_row]
	mov dword ptr [rip + menu_opened_row], eax
	jmp .L1c9143
.L1c9136:
	mov al, byte ptr [rbp - 41]
	mov r15b, al
	add dword ptr [rip + game_native_call_count], r15d
.L1c9143:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1c9152:
	mov esi, dword ptr [rip + menu_navigation_int_3031e0]
	cmp esi, ebx
	jge .L1c900b
	mov edi, dword ptr [rip + menu_page_number]
	mov edx, dword ptr [rip + menu_navigation_int_3031e4]
	call set_selection_and_scroll
	or dword ptr [rip + pending_page_row], -1
	inc dword ptr [rip + game_native_call_count]
	jmp .L1c900b
	.size keep_selection_and_scroll_valid, . - keep_selection_and_scroll_valid
.endif

// Puts every tab back to its start position.
.ifndef FROM_C_reset_all_tab_positions
	.section .text.reset_all_tab_positions,"ax",@progbits
	.globl reset_all_tab_positions
	.type reset_all_tab_positions,@function
reset_all_tab_positions:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor r14d, r14d
	push 8
	pop rbx
.L1c9970:
	cmp r14d, 8
	je .L1c997e
	cmp r14d, 19
	je .L1c998a
	jmp .L1c9985
.L1c997e:
	mov edi, ebx
	call switch_to_tab
.L1c9985:
	inc r14d
	jmp .L1c9970
.L1c998a:
	pop rbx
	pop r14
	pop rbp
	ret
	.size reset_all_tab_positions, . - reset_all_tab_positions
.endif

// Selects a row on a page, keeping the scroll position if it is the current page.
.ifndef FROM_C_set_page_selection_keep_scroll
	.section .text.set_page_selection_keep_scroll,"ax",@progbits
	.globl set_page_selection_keep_scroll
	.type set_page_selection_keep_scroll,@function
set_page_selection_keep_scroll:
	xor edx, edx
	cmp edi, dword ptr [rip + menu_page_number]
	jne set_selection_and_scroll
	mov edx, dword ptr [rip + menu_scroll_top_index]
	jmp set_selection_and_scroll
	.size set_page_selection_keep_scroll, . - set_page_selection_keep_scroll
.endif

// Unsure: says whether the current menu style and page allow the tab-like handling.
.ifndef FROM_C_is_tab_bar_page
	.section .text.is_tab_bar_page,"ax",@progbits
	.globl is_tab_bar_page
	.type is_tab_bar_page,@function
is_tab_bar_page:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call is_new_menu_style_active
	test eax, eax
	je .L1c99ec
.L1c99b7:
	mov eax, dword ptr [rip + menu_page_number]
	xor ebx, ebx
	cmp eax, 77
	je .L1c9a04
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 95
	je .L1c9a04
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 98
	je .L1c9a04
	mov eax, dword ptr [rip + menu_page_number]
	xor ebx, ebx
	cmp eax, 243
	setne bl
	jmp .L1c9a04
.L1c99ec:
	mov eax, dword ptr [rip + menu_page_number]
	xor ebx, ebx
	cmp eax, 143
	jne .L1c9a04
	call does_theme_use_new_style
	test eax, eax
	jne .L1c99b7
.L1c9a04:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_tab_bar_page, . - is_tab_bar_page
.endif

// Clears the page history and opens the start page of the chosen tab.
.ifndef FROM_C_switch_to_tab
	.section .text.switch_to_tab,"ax",@progbits
	.globl switch_to_tab
	.type switch_to_tab,@function
switch_to_tab:
	cmp edi, 18
	ja .L1c9a4d
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	and dword ptr [rip + menu_tab_depth], 0
	mov eax, edi
	mov esi, edi
	xor edi, edi
	lea r14, [rip + data_225d50]
	imul rbx, rax, 48
	call set_page_selection_keep_scroll
	movzx edi, byte ptr [rbx + r14 + 1]
	xor esi, esi
	call open_menu_page
	inc dword ptr [rip + game_native_call_count]
	pop rbx
	pop r14
	pop rbp
.L1c9a4d:
	ret
	.size switch_to_tab, . - switch_to_tab
.endif

// Finds which tab the current page or its history root belongs to.
.ifndef FROM_C_get_current_tab_index
	.section .text.get_current_tab_index,"ax",@progbits
	.globl get_current_tab_index
	.type get_current_tab_index,@function
get_current_tab_index:
	push rbp
	mov rbp, rsp
	xor edi, edi
	call get_page_row_count
	cmp dword ptr [rip + menu_page_number], 0
	mov ecx, eax
	je .L1c9a81
	cmp dword ptr [rip + menu_tab_depth], 1
	mov eax, dword ptr [rip + held_key_codes]
	sbb edx, edx
	neg eax
	sbb eax, eax
	or eax, dword ptr [rip + menu_tab_page_stack]
	or eax, edx
	jmp .L1c9a87
.L1c9a81:
	mov eax, dword ptr [rip + selected_menu_row]
.L1c9a87:
	cmp eax, ecx
	jb .L1c9ad0
	cmp dword ptr [rip + menu_tab_depth], 0
	je .L1c9a9c
	mov edx, dword ptr [rip + held_key_codes]
	jmp .L1c9aa2
.L1c9a9c:
	mov edx, dword ptr [rip + menu_page_number]
.L1c9aa2:
	mov eax, ecx
	lea rsi, [rip + menu_navigation_data_225d51]
	xor edi, edi
	sar eax, 31
	andn ecx, eax, ecx
	xor eax, eax
.L1c9ab7:
	cmp rcx, rdi
	je .L1c9ad0
	movzx r8d, byte ptr [rsi]
	cmp edx, r8d
	je .L1c9ace
	inc rdi
	add rsi, 48
	jmp .L1c9ab7
.L1c9ace:
	mov eax, edi
.L1c9ad0:
	pop rbp
	ret
	.size get_current_tab_index, . - get_current_tab_index
.endif

// Keeps the given row if selectable, else finds the nearest selectable row.
.ifndef FROM_C_find_selectable_row_near
	.section .text.find_selectable_row_near,"ax",@progbits
	.globl find_selectable_row_near
	.type find_selectable_row_near,@function
find_selectable_row_near:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 248
	mov ebx, esi
	mov r14d, edi
	call get_thread_text_buffer
	lea rdx, [rbp - 72]
	lea rcx, [rbp - 272]
	mov edi, r14d
	mov esi, ebx
	mov dword ptr [rax], 1
	call get_menu_row
	test eax, eax
	je .L1c9b28
	lea rdi, [rbp - 72]
	call is_option_selectable
	mov r15d, eax
	call get_thread_text_buffer
	and dword ptr [rax], 0
	test r15d, r15d
	je .L1c9b30
	mov eax, ebx
	jmp .L1c9b4e
.L1c9b28:
	call get_thread_text_buffer
	and dword ptr [rax], 0
.L1c9b30:
	push -1
	pop rdx
	mov edi, r14d
	mov esi, ebx
	call step_to_selectable_row
	cmp eax, ebx
	jle .L1c9b4e
	push 1
	pop rdx
	mov edi, r14d
	mov esi, ebx
	call step_to_selectable_row
.L1c9b4e:
	add rsp, 248
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size find_selectable_row_near, . - find_selectable_row_near
.endif

// Selects a row on a page and remembers it for retry if the page is not filled yet.
.ifndef FROM_C_open_page_at_row
	.section .text.open_page_at_row,"ax",@progbits
	.globl open_page_at_row
	.type open_page_at_row,@function
open_page_at_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, edx
	mov r14d, esi
	mov r15d, edi
	cmp edi, 193
	jne .L1c9b8a
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 193
	jne .L1c9b8a
	inc dword ptr [rip + game_native_call_count]
.L1c9b8a:
	mov edi, r15d
	call get_page_row_count
	cmp r14d, eax
	jge .L1c9ba0
	push -1
	pop r12
	mov esi, r14d
	jmp .L1c9bb2
.L1c9ba0:
	push -1
	pop rdx
	mov edi, r15d
	xor esi, esi
	call step_to_selectable_row
	mov esi, eax
	mov r12d, r15d
.L1c9bb2:
	mov edi, r15d
	mov edx, ebx
	call set_selection_and_scroll
	mov dword ptr [rip + pending_page_row], r12d
	mov dword ptr [rip + menu_navigation_int_3031e0], r14d
	mov dword ptr [rip + menu_navigation_int_3031e4], ebx
	mov eax, dword ptr [rip + selected_menu_row]
	mov dword ptr [rip + menu_opened_row], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + menu_navigation_int_3031ec], eax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size open_page_at_row, . - open_page_at_row
.endif

// Enters a page: prepares its data, pushes history and picks the selected row.
.ifndef FROM_C_open_menu_page
	.section .text.open_menu_page,"ax",@progbits
	.globl open_menu_page
	.type open_menu_page,@function
open_menu_page:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	mov r14d, esi
	cmp edi, 63
	mov ebx, edi
	mov r15d, esi
	lea r12d, [r14 - 1]
	setne al
	cmp r12d, 6
	setae cl
	or cl, al
	jne .L1c9c97
	mov dword ptr [rip + animation_flag_choice], r14d
.L1c9c29:
	lea eax, [rbx - 245]
	mov ecx, ebx
	cmp eax, 3
	setae al
	and ecx, 254
	cmp ecx, 186
	setne cl
	test al, cl
	jne .L1c9c5e
	xor eax, eax
	mov dword ptr [rip + spawn_file_page_id], eax
	mov dword ptr [rip + spawn_file_state], eax
	inc dword ptr [rip + menu_page_open_count]
.L1c9c5e:
	mov r13d, ebx
	cmp ebx, 129
	je .L1c9c72
	cmp ebx, 125
	jne .L1c9d48
.L1c9c72:
	cmp r14d, 14
	ja .L1c9d2b
	imul rax, r15, 24
	mov dword ptr [rip + open_model_list_id], r14d
	lea rcx, [rip + pointer_23be60]
	mov eax, dword ptr [rax + rcx + 12]
	jmp .L1c9d42
.L1c9c97:
	lea eax, [rbx - 72]
	cmp eax, -2
	jae .L1c9d08
	lea eax, [rbx - 163]
	cmp eax, 1
	ja .L1c9cb4
	mov edi, ebx
	mov esi, r14d
	call store_preview_color_request
.L1c9cb4:
	cmp ebx, 120
	je .L1ca310
	cmp ebx, 172
	je .L1ca2e9
	cmp ebx, 194
	je .L1ca27a
	cmp ebx, 254
	je .L1ca2a2
	cmp ebx, 216
	je .L1ca296
	cmp ebx, 210
	jne .L1ca2bb
	mov dword ptr [rip + is_mods_page_refresh_needed], 1
	jmp .L1c9c29
.L1c9d08:
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 70
	jne .L1c9e11
	mov eax, dword ptr [rip + menu_back_stack_depth]
	cmp eax, 23
	jle .L1c9e33
	jmp .L1c9f99
.L1c9d2b:
	cmp ebx, 125
	setne al
	cmp r14d, 65536
	setb cl
	or cl, al
	mov eax, r14d
	jne .L1c9d48
.L1c9d42:
	mov dword ptr [rip + vehicle_list_range], eax
.L1c9d48:
	movzx eax, r13b
	mov dword ptr [rip + is_spooner_edit_button_down], 0
	lea ecx, [rax - 73]
	cmp ecx, 4
	ja .L1c9d84
	lea rax, [rip + jpt_1C9D6C]
	movsxd rcx, dword ptr [rax + 4*rcx]
	add rcx, rax
	jmp rcx
	mov dword ptr [rip + selected_catalog_category], r14d
	and dword ptr [rip + int_2c9a38], 0
	mov r13b, 73
	jmp .L1ca329
.L1c9d84:
	cmp eax, 95
	je .L1c9ebe
	cmp eax, 98
	jne .L1c9edd
	mov rdx, qword ptr [rip + current_page_row_table]
	mov ecx, 128
	xor eax, eax
	and dword ptr [rip + option_page_row_base], 0
	xor esi, esi
	mov r13b, 98
	mov rdi, rdx
	rep stosd dword ptr es:[rdi], eax
	cmp dword ptr [rip + selected_spooner_list], 1
	jne .L1c9edd
	mov rax, qword ptr [rip + bodyguard_handles]
	mov ecx, dword ptr [rip + spawned_ped_first_mask]
	push 8
	pop rdi
	xor r8d, r8d
.L1c9dd5:
	cmp r8, 32
	je .L1c9edd
	mov r9, qword ptr [rax + rdi - 8]
	mov r10, qword ptr [rax + rdi]
	or r10, r9
	je .L1c9e08
	bt ecx, r8d
	jb .L1c9e08
	mov qword ptr [rdx + rdi - 8], r9
	inc esi
	mov r9, qword ptr [rax + rdi]
	mov qword ptr [rdx + rdi], r9
	mov dword ptr [rip + option_page_row_base], esi
.L1c9e08:
	inc r8
	add rdi, 16
	jmp .L1c9dd5
.L1c9e11:
	mov ecx, dword ptr [rip + menu_page_number]
	mov eax, dword ptr [rip + menu_back_stack_depth]
	cmp ecx, 71
	sete dl
	cmp eax, 24
	setl sil
	test dl, sil
	je .L1c9f3b
.L1c9e33:
	mov edx, dword ptr [rip + menu_page_number]
	lea rcx, [rip + menu_page_key_cache_id]
	cmp edx, 70
	jne .L1c9f5c
	mov edx, dword ptr [rip + menu_page_key_cache_id]
	jmp .L1c9f5f
	xor edi, edi
	mov dword ptr [rip + int_2cae64], r14d
	mov dword ptr [rip + note_page_selection], 2
	test r14d, r14d
	js .L1ca31f
	mov esi, 0
	cmp r14d, dword ptr [rip + spawned_history_count]
	jge .L1ca321
	lea rax, [rip + spawned_history_entries]
	movzx edi, byte ptr [rax + 2*r15]
	movzx esi, byte ptr [rax + 2*r15 + 1]
	jmp .L1ca321
	xor eax, eax
	cmp r14d, 26
	mov r13b, 75
	cmovb eax, r14d
	mov dword ptr [rip + edited_weapon_index], eax
	jmp .L1ca329
	call collect_spawned_history
	mov r13b, 76
	jmp .L1ca329
.L1c9ebe:
	and dword ptr [rip + menu_navigation_int_2ed868], 0
	and qword ptr [rip + long_2ed860], 0
	mov r13b, 95
	lea rax, [rip + int_2ed870]
.L1c9ed7:
	mov dword ptr [rax], 0
.L1c9edd:
	cmp ebx, 72
	jne .L1c9f01
	mov eax, dword ptr [rip + current_menu_page]
	test eax, eax
	jns .L1c9f01
	cmp eax, -2
	je .L1c9f01
	and dword ptr [rip + current_menu_page], 0
	mov qword ptr [rbp - 48], r15
	jmp .L1ca345
.L1c9f01:
	cmp ebx, 161
	je .L1ca267
	cmp ebx, 150
	je .L1ca24a
	cmp ebx, 99
	jne .L1ca329
	xor eax, eax
	cmp r12d, 2
	mov qword ptr [rbp - 48], r15
	cmovb eax, r14d
	mov dword ptr [rip + int_2ee27c], eax
	jmp .L1ca345
.L1c9f3b:
	cmp ecx, 71
	je .L1c9f99
	and dword ptr [rip + menu_back_stack_depth], 0
	call push_page_history
	or dword ptr [rip + menu_page_key_cache_id], -1
	mov dword ptr [rip + animation_list_category], r14d
	jmp .L1c9f99
.L1c9f5c:
	push -1
	pop rdx
.L1c9f5f:
	cdqe
	mov dword ptr [rcx + 4*rax + 284], edx
	mov eax, dword ptr [rip + menu_scroll_top_index]
	movsxd rdx, dword ptr [rip + menu_back_stack_depth]
	mov dword ptr [rcx + 4*rdx + 1560], eax
	mov eax, dword ptr [rip + selected_menu_row]
	movsxd rdx, dword ptr [rip + menu_back_stack_depth]
	lea esi, [rdx + 1]
	mov dword ptr [rip + menu_back_stack_depth], esi
	mov dword ptr [rcx + 4*rdx + 380], eax
.L1c9f99:
	or dword ptr [rip + menu_page_subgroup], -1
	cmp ebx, 70
	mov qword ptr [rbp - 64], rbx
	setne al
	cmp r14d, 1048576
	setl cl
	or cl, al
	jne .L1ca104
	xor r12d, r12d
	lea edx, [r14 - 1048576]
	cmp r14d, 1048585
	cmovae edx, r12d
	mov dword ptr [rip + menu_page_subgroup], edx
	cmp edx, 5
	push 10
	pop rax
	mov ecx, 181
	lea rsi, [rip + data_223360]
	cmove rcx, rax
	xor r13d, r13d
	mov qword ptr [rbp - 72], rcx
	mov dword ptr [rbp - 48], edx
.L1c9ff7:
	cmp r12, qword ptr [rbp - 72]
	je .L1ca18e
	cmp edx, 5
	jne .L1ca01b
	mov rax, r12
	lea rcx, [rip + data_224d80]
	shl rax, 4
	lea rax, [rax + rcx + 8]
	jmp .L1ca036
.L1ca01b:
	imul rax, r12, 24
	movzx ecx, byte ptr [rax + rsi + 8]
	and ecx, 15
	cmp edx, ecx
	jne .L1ca0f1
	add rax, rsi
	add rax, 16
.L1ca036:
	mov rdi, qword ptr [rax]
	call translate_text
	lea ecx, [r13 + 1]
	mov r15d, r13d
	mov r14, rax
	mov ebx, r13d
	lea rsi, [rip + data_223360]
	mov dword ptr [rbp - 52], ecx
	sar r15d, 31
	mov edx, dword ptr [rbp - 48]
	and r15d, r13d
.L1ca05f:
	test ebx, ebx
	jle .L1ca0ff
	lea rax, [rip + menu_page_key_cache_id]
	movzx r13d, byte ptr [rbx + rax + 71]
	imul rcx, r13, 24
	mov eax, r13d
	shl eax, 4
	cmp edx, 5
	lea rdx, [rip + data_224d80]
	lea rax, [rax + rdx + 8]
	lea rcx, [rcx + rsi + 16]
	cmove rcx, rax
	mov rdi, qword ptr [rcx]
	call translate_text
	xor ecx, ecx
.L1ca0a0:
	mov dl, byte ptr [rax + rcx]
	test dl, dl
	je .L1ca0cf
	cmp dl, byte ptr [r14 + rcx]
	jne .L1ca0b2
	inc rcx
	jmp .L1ca0a0
.L1ca0b2:
	mov edx, dword ptr [rbp - 48]
	lea rsi, [rip + data_223360]
	jbe .L1ca0d9
	lea rax, [rip + menu_page_key_cache_id]
	mov byte ptr [rbx + rax + 72], r13b
	dec rbx
	jmp .L1ca05f
.L1ca0cf:
	mov edx, dword ptr [rbp - 48]
	lea rsi, [rip + data_223360]
.L1ca0d9:
	movsxd rax, ebx
	lea rcx, [rip + menu_page_key_cache_id]
	mov rbx, qword ptr [rbp - 64]
	mov byte ptr [rax + rcx + 72], r12b
	mov eax, dword ptr [rbp - 52]
	jmp .L1ca0f4
.L1ca0f1:
	mov eax, r13d
.L1ca0f4:
	inc r12
	mov r13d, eax
	jmp .L1c9ff7
.L1ca0ff:
	mov ebx, r15d
	jmp .L1ca0d9
.L1ca104:
	cmp ebx, 70
	jne .L1ca1a5
	cmp dword ptr [rip + menu_page_key_cache_id], 0
	js .L1ca1f0
	mov eax, dword ptr [rip + long_2c9a88]
	mov edi, r14d
	sub edi, eax
	jl .L1ca1f0
	add eax, dword ptr [rip + data_2c9a8c]
	cmp r14d, eax
	jge .L1ca1f0
	call find_entry_by_name
	mov byte ptr [rip + has_custom_page_title], 0
	test rax, rax
	je .L1ca1f7
	mov rbx, rax
	add rax, 8
	lea rdi, [rip + has_custom_page_title]
	mov rsi, rax
	call copy_name_24
	mov dword ptr [rip + menu_page_key_cache_id], r14d
	and dword ptr [rip + menu_navigation_data_2c9a9c], 0
	and dword ptr [rip + menu_page_scroll_offset], 0
	mov eax, dword ptr [rbx]
	mov dword ptr [rip + long_2c9a88], eax
	mov eax, dword ptr [rbx + 4]
	mov rbx, qword ptr [rbp - 64]
	jmp .L1ca216
.L1ca18e:
	mov dword ptr [rip + menu_subgroup_row_count], r13d
	or dword ptr [rip + menu_page_key_cache_id], -1
	and dword ptr [rip + data_2c9a8c], 0
	jmp .L1ca21c
.L1ca1a5:
	sub r14d, dword ptr [rip + long_2c9a88]
	mov edi, r14d
	call find_entry_by_name
	test rax, rax
	je .L1cafcc
	mov rbx, rax
	add rax, 8
	lea rdi, [rip + data_2c9c80]
	mov rsi, rax
	call copy_name_24
	vmovss xmm0, dword ptr [rbx]
	mov rbx, qword ptr [rbp - 64]
	mov qword ptr [rip + animation_play_state], 1
	vmovups xmmword ptr [rip + selected_animation_state], xmm0
	jmp .L1ca21c
.L1ca1f0:
	mov byte ptr [rip + has_custom_page_title], 0
.L1ca1f7:
	push -1
	pop rax
	mov dword ptr [rip + menu_page_key_cache_id], r14d
	and dword ptr [rip + menu_navigation_data_2c9a9c], 0
	and dword ptr [rip + menu_page_scroll_offset], 0
	and dword ptr [rip + long_2c9a88], 0
.L1ca216:
	mov dword ptr [rip + data_2c9a8c], eax
.L1ca21c:
	mov edi, ebx
	xor esi, esi
	call set_page_selection_keep_scroll
	inc dword ptr [rip + int_30355c]
	inc dword ptr [rip + game_native_call_count]
	push 3
	pop rdi
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp play_ui_sound
.L1ca24a:
	mov qword ptr [rbp - 48], r15
	mov dword ptr [rip + nearby_ped_count], 0
	mov dword ptr [rip + nearby_list_refresh_flags], 1
	jmp .L1ca345
.L1ca267:
	mov qword ptr [rbp - 48], r15
	mov dword ptr [rip + has_parked_animations_changed], 1
	jmp .L1ca345
.L1ca27a:
	mov dword ptr [rip + int_2f68c8], 0
	push 10
	pop rcx
	xor eax, eax
	lock
	cmpxchg dword ptr [rip + teleport_file_request], ecx
	jmp .L1c9c29
.L1ca296:
	mov dword ptr [rip + selected_mission_category], r14d
	jmp .L1c9c29
.L1ca2a2:
	mov dword ptr [rip + selected_media_folder], r14d
	and dword ptr [rip + int_2c9a6c], 0
	inc dword ptr [rip + game_native_call_count]
	jmp .L1c9c29
.L1ca2bb:
	cmp ebx, 217
	setne al
	cmp r14d, 111
	setae cl
	or cl, al
	jne .L1ca98c
	mov dword ptr [rip + selected_mission_index], r14d
	mov dword ptr [rip + last_option_press_frame], 2147483648
	jmp .L1c9c29
.L1ca2e9:
	mov rax, qword ptr [rip + shared_helper_state]
	test rax, rax
	sete cl
	test r14d, r14d
	setle dl
	or dl, cl
	jne .L1c9c29
	mov byte ptr [rax + 48735], r14b
	jmp .L1c9c29
.L1ca310:
	mov dword ptr [rip + dress_target_mode], 0
	jmp .L1c9c29
.L1ca31f:
	xor esi, esi
.L1ca321:
	call select_spooner_object
	mov r13b, 77
.L1ca329:
	cmp ebx, 123
	mov qword ptr [rbp - 48], r15
	setne al
	cmp r14d, 24
	setae cl
	or cl, al
	jne .L1ca345
	mov dword ptr [rip + open_vehicle_class], r14d
.L1ca345:
	movzx r15d, r13b
	lea eax, [r15 - 100]
	cmp eax, 9
	ja .L1ca388
	lea rcx, [rip + jpt_1CA360]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov rax, qword ptr [rip + weapon_editor_data]
	and dword ptr [rax], 0
	xor eax, eax
	cmp r12d, 2
	mov dword ptr [rip + int_2f2404], 1
	cmovb eax, r14d
	mov dword ptr [rip + weapon_editor_target_kind], eax
	jmp .L1ca3f7
.L1ca388:
	cmp r15d, 188
	je .L1ca3ed
	cmp r15d, 199
	jne .L1ca3f7
	lea rax, [rip + selected_list_entry]
	jmp .L1ca3f4
	mov rax, qword ptr [rip + weapon_mod_option_list]
	mov dword ptr [rip + selected_list_owner_id], r14d
	and dword ptr [rax + 4], 0
	lea eax, [r14 + 2]
	mov dword ptr [rip + int_2f2404], eax
	jmp .L1ca3f7
	mov dword ptr [rip + open_entry_type], r14d
	jmp .L1ca3f7
	mov dword ptr [rip + radio_list_page_id], r14d
	or dword ptr [rip + sorted_list_page_id], -1
	jmp .L1ca3f7
	mov dword ptr [rip + sorted_list_source_id], r14d
	mov dword ptr [rip + radio_list_cache_id], 4294967294
	jmp .L1ca3f7
.L1ca3ed:
	lea rax, [rip + channel_filter_kind]
.L1ca3f4:
	mov dword ptr [rax], r14d
.L1ca3f7:
	cmp ebx, 22
	je .L1ca4a8
	cmp ebx, 168
	je .L1ca42b
	cmp ebx, 148
	je .L1ca434
	cmp ebx, 142
	jne .L1ca445
	mov dword ptr [rip + title_page_variant], r14d
	mov dword ptr [rip + int_2fffd8], 1
	jmp .L1ca445
.L1ca42b:
	mov dword ptr [rip + collectibles_category_index], r14d
	jmp .L1ca445
.L1ca434:
	mov rdi, qword ptr [rip + menu_shared_list_data]
	push -1
	pop rsi
	xor edx, edx
	call build_menu_search_results
.L1ca445:
	vmovd xmm0, ebx
	xor eax, eax
	test r14d, r14d
	setne al
	vpbroadcastd ymm0, xmm0
	vpand ymm0, ymm0, ymmword ptr [rip + menu_navigation_block_244d20]
	vpcmpeqd ymm0, ymm0, ymmword ptr [rip + menu_navigation_block_244cc0]
	vextracti128 xmm1, ymm0, 1
	vpackssdw xmm0, xmm0, xmm1
	vpbroadcastb xmm1, byte ptr [rip + menu_navigation_byte_24492a]
	vpinsrw xmm1, xmm1, eax, 7
	vpand xmm0, xmm0, xmm1
	vpsllw xmm0, xmm0, 15
	vpmovmskb eax, xmm0
	test ax, 43690
	je .L1ca4fb
	lea eax, [rbx - 233]
	cmp eax, 1
	ja .L1ca4a8
	mov dword ptr [rip + has_fearless_list_changed], 1
	jmp .L1ca505
.L1ca4a8:
	cmp r13b, -12
	je .L1ca4b7
	cmp r15d, 189
	jne .L1ca4c3
.L1ca4b7:
	mov dword ptr [rip + has_object_list_changed], 1
	jmp .L1ca4fb
.L1ca4c3:
	mov eax, ebx
	and eax, 254
	cmp eax, 230
	je .L1ca4f1
	add r15d, 4294967067
	cmp r15d, 22
	ja .L1caa4a
	mov eax, 4194313
	bt eax, r15d
	jae .L1caa4a
.L1ca4f1:
	mov dword ptr [rip + nearby_list_refresh_flags], 1
.L1ca4fb:
	mov eax, ebx
	xor eax, 24
	or eax, r14d
	je .L1ca563
.L1ca505:
	vzeroupper
	call push_page_history
	movzx eax, bl
	lea ecx, [rax - 9]
	cmp ecx, 46
	ja .L1ca660
	lea rax, [rip + jpt_1CA52A]
	movsxd rcx, dword ptr [rax + 4*rcx]
	add rcx, rax
	jmp rcx
	movabs rax, 18014398507634433
	mov dword ptr [rip + open_vehicle_list_id], r14d
	bt rax, r14
	jae .L1ca55c
	movsxd rax, r14d
	lea rcx, [rip + data_23bfd0]
	imul rax, rax, 24
	mov rax, qword ptr [rax + rcx]
	mov qword ptr [rip + long_2cebb8], rax
.L1ca55c:
	push 9
	jmp .L1cafb0
.L1ca563:
	mov dword ptr [rip + dress_target_mode], 0
	vzeroupper
	call push_page_history
.L1ca575:
	push -1
	pop rsi
	push 1
	pop rdx
	mov edi, ebx
	call step_to_selectable_row
	mov rdx, qword ptr [rip + long_303560]
	mov ecx, ebx
	mov r15d, eax
	mov rax, qword ptr [rip + long_303238]
	movzx eax, word ptr [rax + 2*rcx]
	cmp dword ptr [rdx + 4*rcx], r14d
	mov dword ptr [rdx + 4*rcx], r14d
	setne sil
	cmp dword ptr [rip + menu_navigation_int_2cb898], 0
	sete cl
	test ax, ax
	sete dl
	or dl, cl
	or dl, sil
	jne .L1ca64f
	mov edi, ebx
	movzx r14d, ax
	call get_page_row_count
	cmp eax, r14d
	jl .L1ca64f
	mov edi, ebx
	xor esi, esi
	call get_page_note_rows
	test eax, eax
	mov edx, ebx
	setne al
	cmp ebx, 105
	sete cl
	and edx, 254
	cmp edx, 108
	sete dl
	or dl, cl
	or dl, al
	lea eax, [rbx - 200]
	cmp eax, 5
	setb al
	or al, dl
	jne .L1ca64f
	mov edi, ebx
	call is_wide_preview_page
	test eax, eax
	jne .L1ca64f
	dec r14d
	call get_thread_text_buffer
	lea rdx, [rbp - 128]
	lea rcx, [rbp - 320]
	mov edi, ebx
	mov esi, r14d
	mov dword ptr [rax], 1
	call get_menu_row
	test eax, eax
	je .L1ca647
	lea rdi, [rbp - 128]
	call is_option_selectable
	test eax, eax
	cmovne r15d, r14d
.L1ca647:
	call get_thread_text_buffer
	and dword ptr [rax], 0
.L1ca64f:
	mov edi, ebx
	mov esi, r15d
.L1ca654:
	xor edx, edx
	call set_selection_and_scroll
	jmp .L1cafbe
.L1ca660:
	cmp eax, 2
	je .L1caa2a
	cmp eax, 68
	je .L1ca711
	cmp eax, 128
	je .L1ca9bb
	cmp eax, 193
	je .L1ca9d6
	cmp eax, 214
	je .L1caa19
	cmp eax, 255
	jne .L1ca575
	lea rax, [rip + selected_item_group]
	jmp .L1ca70e
	xor eax, eax
	lea rcx, [rip + vehicle_part_group_counts]
	mov dword ptr [rip + open_menu_page_id], r14d
	mov dword ptr [rip + selected_livery_slot], 4294967295
	mov dword ptr [rip + livery_sticker_split_count], 0
	mov dword ptr [rip + menu_page_open_direction], 1
.L1ca6d5:
	cmp rax, 44
	je .L1ca6e5
	and dword ptr [rax + rcx], 0
	add rax, 4
	jmp .L1ca6d5
.L1ca6e5:
	push 44
	jmp .L1cafb0
	mov dword ptr [rip + color_picker_target], r14d
	mov dword ptr [rip + theme_color_edit_value], 0
	call load_color_edit_channels
	jmp .L1ca575
	lea rax, [rip + selected_brand_group]
.L1ca70e:
	mov dword ptr [rax], r14d
.L1ca711:
	mov edi, ebx
	jmp .L1cafb1
	mov dword ptr [rip + selected_vehicle_category], r14d
	push 39
	jmp .L1cafb0
	cmp r14d, 515
	jae .L1caa5d
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rip + item_info_records]
	mov dword ptr [rip + open_submenu_index], r14d
	imul rcx, rsi, 20
	test byte ptr [rax + rcx + 19], 4
	jne .L1caaa3
	cmp dword ptr [rip + dress_target_mode], 0
	je .L1cac01
	lea rdi, [rbp - 320]
	lea rsi, [rbp - 128]
	call get_outfit_target_ped
	test eax, eax
	je .L1cac10
	lea rdi, [rbp - 320]
	call get_entity_from_handle
	jmp .L1cac0b
	mov dword ptr [rip + label_group_id], r14d
	push 35
	jmp .L1cafb0
	mov dword ptr [rip + wardrobe_rebuild_flags], 1
	push 27
	jmp .L1cafb0
	mov dword ptr [rip + open_item_category], r14d
	push 48
	jmp .L1cafb0
	xor eax, eax
	mov dword ptr [rip + wardrobe_entry_count], eax
	mov dword ptr [rip + wardrobe_refresh_state], 1
	and dword ptr [rip + wardrobe_page_age], 0
	push 26
	jmp .L1cafb0
	cmp r14d, 16
	jl .L1caa57
	cmp r14d, 2431
	ja .L1caa5d
	add r14d, -16
	push 16
	pop rdi
	lea rdx, [rbp - 320]
	mov esi, r14d
	call get_data_table_record
	test rax, rax
	je .L1caa5d
	mov ebx, dword ptr [rax]
	movzx r13d, word ptr [rax + 8]
	and dword ptr [rbp - 128], 0
	mov r15, rax
	cmp rbx, 2
	jb .L1caa5d
	mov rdi, rbx
	call is_model_allowed
	test eax, eax
	jne .L1caa5d
	lea eax, [r13 - 321]
	cmp ax, 65216
	jb .L1caa5d
	lea rsi, [rbp - 128]
	mov edi, ebx
	call get_ready_outfit_list
	mov rdi, rax
	mov qword ptr [rbp - 48], rax
	call is_valid_pointer
	test eax, eax
	je .L1caa5d
	cmp dword ptr [rbp - 128], r13d
	jne .L1caa5d
	mov rsi, r15
	xor eax, eax
	xor r12d, r12d
	add rsi, 10
.L1ca87b:
	cmp r13d, eax
	je .L1caf42
	mov ecx, eax
	shr ecx, 2
	movzx ecx, byte ptr [rsi + rcx]
	mov edx, ecx
	and edx, -16
	cmp edx, 64
	jne .L1caa5d
	mov edx, eax
	and edx, 3
	bt ecx, edx
	adc r12d, 0
	inc eax
	jmp .L1ca87b
	mov dword ptr [rip + selected_first_table_list], r14d
	push 13
	jmp .L1cafb0
	call clear_picker_preview
	push 16
	jmp .L1cafb0
	mov dword ptr [rip + vehicle_part_order_count], 0
	mov dword ptr [rip + menu_page_open_direction], 2
	push 40
	jmp .L1cafb0
	mov dword ptr [rip + selected_second_table_list], r14d
	push 15
	jmp .L1cafb0
	xor eax, eax
	cmp r14d, 11
	mov ecx, 0
	cmovl ecx, r14d
	and dword ptr [rip + first_person_row_count], 0
	and dword ptr [rip + first_person_row_offset], 0
	mov dword ptr [rip + open_submenu_kind], ecx
	mov rcx, qword ptr [rip + item_info_records]
	add rcx, 18
	push 1
	pop rdx
	xor esi, esi
.L1ca921:
	cmp rsi, 515
	je .L1ca950
	movzx edi, byte ptr [rcx]
	cmp r14d, edi
	jne .L1ca947
	test eax, eax
	lea eax, [rax + 1]
	mov dword ptr [rip + first_person_row_count], eax
	jne .L1ca947
	mov eax, edx
	mov dword ptr [rip + first_person_row_offset], esi
.L1ca947:
	inc rsi
	add rcx, 20
	jmp .L1ca921
.L1ca950:
	push 25
	jmp .L1cafb0
	mov dword ptr [rip + option_list_page_id], r14d
	push 18
	jmp .L1cafb0
	cmp r14d, 1000
	jl .L1caa68
	add r14d, 4294966296
	jmp .L1caa73
	mov dword ptr [rip + vehicle_part_page_id], r14d
	push 43
	jmp .L1cafb0
.L1ca98c:
	cmp ebx, 248
	jne .L1c9c29
	mov rax, qword ptr [rip + saved_list_header]
	lea ecx, [r14 + 1]
	mov r13b, -8
	mov dword ptr [rax], 4294967295
	mov dword ptr [rax + 4], ecx
	lea rax, [rip + is_spooner_edit_button_down]
	jmp .L1c9ed7
.L1ca9bb:
	cmp r14d, 21
	jae .L1caa5d
	mov dword ptr [rip + open_costume_category], r14d
	mov edi, 128
	jmp .L1cafb1
.L1ca9d6:
	mov eax, dword ptr [rip + menu_page_number]
	cmp r14d, 6
	ja .L1ca575
	cmp eax, 193
	jne .L1ca575
	mov eax, dword ptr [rip + menu_tab_depth]
	test eax, eax
	je .L1ca575
	cdqe
	lea rcx, [rip + menu_tab_page_stack]
	mov edi, 193
	xor esi, esi
	mov dword ptr [rcx + 4*rax - 4], r14d
	jmp .L1ca654
.L1caa19:
	mov dword ptr [rip + first_person_group_id], r14d
	mov edi, 214
	jmp .L1cafb1
.L1caa2a:
	mov dword ptr [rip + open_picture_setting_index], r14d
	call get_theme_settings_block
	movsxd rcx, r14d
	mov esi, dword ptr [rax + 4*rcx + 8]
	push 2
	pop rdi
	call set_page_selection_keep_scroll
	jmp .L1cafbe
.L1caa4a:
	cmp r14d, 255
	jle .L1caa95
	push 3
	jmp .L1caaa0
.L1caa57:
	cmp r14d, 5
	jb .L1caaab
.L1caa5d:
	dec dword ptr [rip + menu_tab_depth]
	jmp .L1cafcc
.L1caa68:
	mov dword ptr [rip + open_menu_page_id], r14d
	push -1
	pop r14
.L1caa73:
	mov dword ptr [rip + selected_livery_slot], r14d
	mov dword ptr [rip + livery_sticker_split_count], 0
	mov dword ptr [rip + menu_page_open_direction], 1
	push 41
	jmp .L1cafb0
.L1caa95:
	lea eax, [r14 - 16]
	cmp eax, 51
	jae .L1caabe
	push 2
.L1caaa0:
	pop rax
	jmp .L1caac8
.L1caaa3:
	push 2
	pop rcx
	jmp .L1cac5a
.L1caaab:
	cmp r14d, 4
	jne .L1cab7d
	push 2
	pop r14
	jmp .L1cab92
.L1caabe:
	xor eax, eax
	cmp r12d, 2
	cmovb eax, r14d
.L1caac8:
	mov dword ptr [rip + dress_target_mode], eax
	mov eax, dword ptr [rip + dress_target_mode]
	cmp r14d, 16
	jl .L1caae9
	cmp eax, 2
	jne .L1caae9
	lea eax, [r14 - 16]
	mov dword ptr [rip + dress_bodyguard_number], eax
.L1caae9:
	mov eax, dword ptr [rip + dress_target_mode]
	cmp eax, 3
	jne .L1ca4fb
	mov ecx, dword ptr [rip + nearby_ped_count]
	lea eax, [r14 - 256]
	cmp eax, ecx
	jge .L1cab35
	movsxd rdx, eax
	mov rdi, qword ptr [rip + nearby_ped_list]
	imul rsi, rdx, 24
	mov r8, qword ptr [rdi + rsi]
	mov qword ptr [rip + dress_target_ped_handle], r8
	mov r8, qword ptr [rdi + rsi + 8]
	mov byte ptr [rip + bodyguard_name_title], 0
	movsx esi, word ptr [rdi + rsi + 16]
	jmp .L1cab53
.L1cab35:
	and qword ptr [rip + dress_target_ped_handle], 0
	mov rdi, qword ptr [rip + nearby_ped_list]
	movsxd rdx, eax
	mov byte ptr [rip + bodyguard_name_title], 0
	xor r8d, r8d
	xor esi, esi
.L1cab53:
	imul r9, rdx, 24
	xor edx, edx
	mov qword ptr [rip + menu_navigation_long_2e14c8], r8
	add r9, rdi
	cmp eax, ecx
	lea rdi, [rip + bodyguard_name_title]
	cmovl rdx, r9
	vzeroupper
	call build_ped_display_name
	jmp .L1ca4fb
.L1cab7d:
	cmp r14d, 2
	jb .L1cab92
	add r14d, -2
	mov edi, r14d
	call is_entry_currently_chosen
	mov r14d, eax
.L1cab92:
	and qword ptr [rip + model_group_entries], 0
	and dword ptr [rip + model_group_entry_count], 0
	and dword ptr [rip + open_theme_part_index], 0
	mov edi, GAME_E0DBCB0
	mov dword ptr [rip + model_list_kind], r14d
	call read_game_global_pointer
	mov edi, GAME_B50C730
	mov rbx, rax
	call read_game_global_pointer
	test rbx, rbx
	setne cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L1cafae
	mov ecx, dword ptr [rip + model_list_kind]
	test rcx, rcx
	je .L1caeb1
	cmp ecx, 2
	jne .L1caec7
	lea rdx, [rip + chosen_bodyguard_model]
	jmp .L1caece
.L1cac01:
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
.L1cac0b:
	mov rbx, rax
	jmp .L1cac12
.L1cac10:
	xor ebx, ebx
.L1cac12:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1cac24
	mov rbx, qword ptr [rbx + 32]
	jmp .L1cac26
.L1cac24:
	xor ebx, ebx
.L1cac26:
	mov rdi, rbx
	call is_valid_pointer
	push 2
	pop rcx
	test eax, eax
	je .L1cac4d
	cmp dword ptr [rbx + 612], 4138141302
	jne .L1cac4d
	xor ecx, ecx
	test byte ptr [rbx + 660], 4
	sete cl
.L1cac4d:
	mov rax, qword ptr [rip + item_info_records]
	mov esi, dword ptr [rip + open_submenu_index]
.L1cac5a:
	and dword ptr [rip + int_2e15b8], 0
	and dword ptr [rip + int_2e10f0], 0
	and qword ptr [rip + category_count_work_buffer], 0
	and qword ptr [rip + category_model_counts], 0
	mov dword ptr [rbp - 64], ecx
	mov dword ptr [rip + selected_item_category], ecx
	mov dword ptr [rip + item_index_build_state], 1
	inc dword ptr [rip + item_index_version]
	mov rdi, qword ptr [GAME_E95FB18]
	mov r13, qword ptr [GAME_E95FB28]
	mov r8d, dword ptr [GAME_E95FB20]
	test rdi, rdi
	mov dword ptr [rbp - 76], r8d
	sete cl
	test r13, r13
	sete dl
	or dl, cl
	cmp r8d, 65537
	setae cl
	or cl, dl
	je .L1cacd8
	mov dword ptr [rip + item_index_build_state], 0
	jmp .L1caeaa
.L1cacd8:
	imul rcx, rsi, 20
	xor r11d, r11d
	lea r9, [rip + data_26bd60]
	mov ebx, dword ptr [rax + rcx]
	xor eax, eax
	mov dword ptr [rbp - 52], ebx
	mov qword ptr [rbp - 72], rdi
.L1cacf2:
	cmp eax, dword ptr [rbp - 76]
	je .L1cadfb
	xor r15d, r15d
	mov dword ptr [rbp - 80], eax
.L1cad01:
	cmp r15, 16
	je .L1cadea
	cmp byte ptr [r13 + r15], 0
	js .L1cade2
	imul r12, r15, 12
	mov eax, dword ptr [r13 + r12 + 20]
	imul r14, rax, 88
	add r14, rdi
	cmp dword ptr [r14 + 24], ebx
	sete al
	cmp r11d, 2560
	setl cl
	and cl, al
	cmp cl, 1
	jne .L1cade2
	mov ebx, dword ptr [r13 + r12 + 16]
	mov qword ptr [rbp - 48], r11
	mov edi, ebx
	call is_hash_in_sorted_list
	test eax, eax
	je .L1cad6b
	mov r11, qword ptr [rbp - 48]
	mov ebx, dword ptr [rbp - 52]
	mov rdi, qword ptr [rbp - 72]
	lea r9, [rip + data_26bd60]
	jmp .L1cade2
.L1cad6b:
	push 2
	pop rax
	cmp dword ptr [rbp - 64], 2
	je .L1cad83
	mov rdi, r14
	call classify_item_tags
	mov ebx, dword ptr [r13 + r12 + 16]
	mov eax, eax
.L1cad83:
	mov rcx, rax
	xor edx, edx
	shl rcx, 32
	push -42
	pop rsi
	mov r11, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 72]
	lea r9, [rip + data_26bd60]
.L1cad9e:
	cmp rdx, 1824
	je .L1cadbf
	cmp esi, 14
	ja .L1cadb3
	cmp dword ptr [rdx + r9 + 20], ebx
	je .L1cadbb
.L1cadb3:
	inc esi
	add rdx, 32
	jmp .L1cad9e
.L1cadbb:
	mov ebx, dword ptr [rdx + r9]
.L1cadbf:
	mov r8, qword ptr [rip + model_entry_table]
	mov edx, ebx
	movsxd rsi, r11d
	mov ebx, dword ptr [rbp - 52]
	inc r11d
	or rcx, rdx
	lea rdx, [rip + category_count_work_buffer]
	mov qword ptr [r8 + 8*rsi], rcx
	inc dword ptr [rdx + 4*rax]
.L1cade2:
	inc r15
	jmp .L1cad01
.L1cadea:
	mov eax, dword ptr [rbp - 80]
	add r13, 208
	inc eax
	jmp .L1cacf2
.L1cadfb:
	mov rax, qword ptr [rip + model_entry_table]
	xor ecx, ecx
	movabs rdx, 144113366871744768
	push 2
	pop rsi
	mov r10d, dword ptr [rbp - 64]
.L1cae15:
	cmp rcx, 56
	ja .L1cae6f
	cmp r11d, 2560
	jge .L1cae6f
	cmp dword ptr [r9 + 4], ebx
	jne .L1cae66
	bt rdx, rcx
	jae .L1cae66
	mov rdi, rsi
	cmp r10d, 2
	je .L1cae3e
	movzx edi, byte ptr [r9 + 12]
.L1cae3e:
	mov r14, r9
	mov r9d, dword ptr [r9]
	mov r8, rdi
	shl r8, 32
	or r9, r8
	movsxd r8, r11d
	inc r11d
	mov qword ptr [rax + 8*r8], r9
	mov r9, r14
	lea r14, [rip + category_count_work_buffer]
	inc dword ptr [r14 + 4*rdi]
.L1cae66:
	inc rcx
	add r9, 32
	jmp .L1cae15
.L1cae6f:
	movsxd rax, dword ptr [rip + open_submenu_index]
	mov rcx, qword ptr [rip + menu_navigation_long_2d16e8]
	mov dword ptr [rip + page_index_build_cursor], eax
	mov edx, dword ptr [rcx + 4*rax]
	mov dword ptr [rip + page_index_build_limit], edx
	mov eax, dword ptr [rcx + 4*rax + 4]
	and qword ptr [rip + page_index_built_bits], 0
	mov dword ptr [rip + page_index_build_position], r11d
	mov dword ptr [rip + page_index_build_step], eax
	call advance_page_index_build
.L1caeaa:
	push 23
	jmp .L1cafb0
.L1caeb1:
	mov rdi, qword ptr [rbx + 32]
	mov r15d, dword ptr [rax]
	mov rbx, qword ptr [rax + 8]
	mov r14d, dword ptr [rdi + 104]
	call get_ped_gender_letter
	jmp .L1caee2
.L1caec7:
	lea rdx, [rip + chosen_entry_hash]
.L1caece:
	mov r14d, dword ptr [rdx]
	mov r15d, dword ptr [rax]
	mov rbx, qword ptr [rax + 8]
	lea rax, [rip + menu_navigation_data_2e1140]
	mov eax, dword ptr [rax + 4*rcx]
.L1caee2:
	mov dword ptr [rip + open_theme_part_index], eax
	mov eax, r15d
	add eax, -1
	setb cl
	test rbx, rbx
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L1cafae
	mov ecx, r14d
.L1caf05:
	sub r15d, 1
	jb .L1cafae
	and ecx, eax
	mov edx, ecx
	imul rdx, rdx, 24
	mov esi, dword ptr [rbx + rdx]
	test esi, esi
	je .L1cafae
	cmp esi, r14d
	je .L1caf2b
	inc ecx
	jmp .L1caf05
.L1caf2b:
	mov rax, qword ptr [rbx + rdx + 16]
	mov qword ptr [rip + model_group_entries], rax
	test rax, rax
	je .L1cafa6
	mov eax, dword ptr [rbx + rdx + 12]
	jmp .L1cafa8
.L1caf42:
	test r12d, r12d
	je .L1caa5d
	movzx eax, word ptr [r15 + 6]
	cmp r12d, eax
	jne .L1caa5d
	lea edx, [r13 + 3]
	lea rdi, [rip + menu_navigation_data_2e1010]
	shr edx, 2
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xca,0x50,0xe3,0xff
.else
	.byte 0x67,0xe8,0x53,0x4c,0xe3,0xff
.endif
	mov rax, qword ptr [rbp - 48]
	mov edi, r14d
	mov dword ptr [rip + ready_outfit_list_id], ebx
	mov dword ptr [rip + int_2e100c], r13d
	mov dword ptr [rip + model_list_kind], 3
	mov dword ptr [rip + model_group_entry_count], r12d
	mov qword ptr [rip + model_group_entries], rax
	call get_entry_category
	mov dword ptr [rip + open_theme_part_index], eax
	jmp .L1cafae
.L1cafa6:
	xor eax, eax
.L1cafa8:
	mov dword ptr [rip + model_group_entry_count], eax
.L1cafae:
	push 20
.L1cafb0:
	pop rdi
.L1cafb1:
	xor esi, esi
	call set_page_selection_keep_scroll
	inc dword ptr [rip + game_native_call_count]
.L1cafbe:
	inc dword ptr [rip + game_native_call_count]
	push 3
	pop rdi
	call play_ui_sound
.L1cafcc:
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size open_menu_page, . - open_menu_page
.endif

// Moves in a direction with wrap-around to the next selectable row of a page.
.ifndef FROM_C_step_to_selectable_row
	.section .text.step_to_selectable_row,"ax",@progbits
	.globl step_to_selectable_row
	.type step_to_selectable_row,@function
step_to_selectable_row:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	mov r13d, edx
	mov ebx, esi
	mov dword ptr [rbp - 44], edi
	call get_page_row_count
	mov r12d, eax
	call get_thread_text_buffer
	mov ecx, r12d
	mov qword ptr [rbp - 64], r13
	add r13d, ebx
	lea r15, [rbp - 112]
	mov dword ptr [rax], 1
	mov qword ptr [rbp - 56], rbx
	sar ecx, 31
	andn r14d, ecx, r12d
.L1cc50c:
	sub r14d, 1
	jb .L1cc54d
	mov eax, r13d
	lea rcx, [rbp - 304]
	cdq
	idiv r12d
	lea eax, [rdx + r12]
	cdq
	idiv r12d
	mov edi, dword ptr [rbp - 44]
	mov ebx, edx
	mov esi, edx
	mov rdx, r15
	call get_menu_row
	test eax, eax
	je .L1cc547
	mov rdi, r15
	call is_option_selectable
	test eax, eax
	jne .L1cc553
.L1cc547:
	add r13d, dword ptr [rbp - 64]
	jmp .L1cc50c
.L1cc54d:
	mov rbx, qword ptr [rbp - 56]
	jmp .L1cc553
.L1cc553:
	call get_thread_text_buffer
	and dword ptr [rax], 0
	mov eax, ebx
	add rsp, 264
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size step_to_selectable_row, . - step_to_selectable_row
.endif

// Unsure: says whether a menu style of kind 56 handles tabs on the current page.
.ifndef FROM_C_is_tab_navigation_active
	.section .text.is_tab_navigation_active,"ax",@progbits
	.globl is_tab_navigation_active
	.type is_tab_navigation_active,@function
is_tab_navigation_active:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call get_active_theme_id
	xor ebx, ebx
	cmp eax, 56
	jne .L1cc98b
	call is_new_menu_style_active
	test eax, eax
	jne .L1cc98b
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 77
	je .L1cc98b
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 95
	je .L1cc98b
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 98
	je .L1cc98b
	mov eax, dword ptr [rip + menu_page_number]
	xor ebx, ebx
	cmp eax, 243
	setne bl
.L1cc98b:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_tab_navigation_active, . - is_tab_navigation_active
.endif

// Sets the selected row and moves the scroll so that it stays visible.
.ifndef FROM_C_set_selection_and_scroll
	.section .text.set_selection_and_scroll,"ax",@progbits
	.globl set_selection_and_scroll
	.type set_selection_and_scroll,@function
set_selection_and_scroll:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15d, edx
	mov ebx, esi
	mov r14d, edi
	call get_visible_row_count
	cmp ebx, r15d
	mov r12d, eax
	mov r13d, ebx
	cmovl r15d, ebx
	sub r13d, r12d
	lea eax, [r12 + r15]
	inc r13d
	cmp ebx, eax
	cmovge r15d, r13d
	call get_active_theme_id
	cmp eax, 13
	je .L1cc9fe
	call get_active_theme_id
	cmp eax, 18
	je .L1cc9fe
	call get_active_theme_id
	cmp eax, 52
	je .L1cc9fe
	call get_active_theme_id
	cmp eax, 53
	je .L1cc9fe
	call get_active_theme_id
	cmp eax, 54
	jne .L1cca0a
.L1cc9fe:
	xor eax, eax
	cmp ebx, r12d
	cmovl r13d, eax
	mov r15d, r13d
.L1cca0a:
	call get_active_theme_id
	cmp eax, 33
	je .L1cca1e
	call get_active_theme_id
	cmp eax, 51
	jne .L1cca5f
.L1cca1e:
	mov edi, r14d
	xor esi, esi
	call get_page_note_rows
	test eax, eax
	jne .L1cca5f
	mov edi, r14d
	call get_page_row_count
	mov r13d, eax
	sub r13d, r12d
	call get_active_theme_id
	xor ecx, ecx
	cmp eax, 51
	mov eax, r12d
	sete cl
	sub eax, ecx
	push -2
	pop rcx
	cdq
	idiv ecx
	mov r15d, eax
	add r15d, ebx
	cmp r15d, r13d
	cmovge r15d, r13d
.L1cca5f:
	mov edi, r14d
	xor esi, esi
	call get_page_note_rows
	test eax, eax
	je .L1cca92
	mov ecx, r15d
.L1cca70:
	mov eax, ecx
	mov edi, r14d
	xor esi, esi
	sar eax, 31
	andn r15d, eax, ecx
	call get_page_note_rows
	test eax, eax
	je .L1ccae8
	mov edi, r14d
	call count_page_options
	jmp .L1ccaeb
.L1cca92:
	mov edi, r14d
	call get_page_row_count
	mov r13d, eax
	sub r13d, r12d
	cmp r15d, r13d
	mov eax, r13d
	cmovl eax, r15d
	test eax, eax
	mov dword ptr [rbp - 44], eax
	setg al
	cmp ebx, r12d
	setl cl
	and cl, al
	cmp cl, 1
	jne .L1ccad3
	push -1
	pop rsi
	push 1
	pop rdx
	mov edi, r14d
	call step_to_selectable_row
	xor ecx, ecx
	cmp eax, ebx
	je .L1cca70
.L1ccad3:
	cmp r15d, r13d
	setge al
	cmp ebx, r13d
	setl cl
	or cl, al
	je .L1ccb46
	mov ecx, dword ptr [rbp - 44]
	jmp .L1cca70
.L1ccae8:
	push -1
	pop rax
.L1ccaeb:
	mov ecx, ebx
	sub ecx, eax
	test eax, eax
	cmovs ecx, r15d
	cmp ebx, eax
	cmovl ecx, r15d
	cmp r14d, dword ptr [rip + menu_page_number]
	mov esi, dword ptr [rip + menu_scroll_top_index]
	mov dword ptr [rip + menu_page_number], r14d
	mov dword ptr [rip + menu_scroll_top_index], ecx
	mov dword ptr [rip + selected_menu_row], ebx
	jne .L1ccb2e
	lea rdx, [rip + option_change_revision]
	test eax, eax
	jns .L1ccb35
	cmp ecx, esi
	jne .L1ccb35
	jmp .L1ccb37
.L1ccb2e:
	lea rdx, [rip + game_native_call_count]
.L1ccb35:
	inc dword ptr [rdx]
.L1ccb37:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1ccb46:
	push -1
	pop rdx
	mov edi, r14d
	xor esi, esi
	call step_to_selectable_row
	mov ecx, dword ptr [rbp - 44]
	cmp eax, ebx
	cmove ecx, r13d
	jmp .L1cca70
	.size set_selection_and_scroll, . - set_selection_and_scroll
.endif

// Restores page history, page, row and scroll saved before the search.
.ifndef FROM_C_restore_saved_menu_position
	.section .text.restore_saved_menu_position,"ax",@progbits
	.globl restore_saved_menu_position
	.type restore_saved_menu_position,@function
restore_saved_menu_position:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + menu_search_data]
	vmovups ymm0, ymmword ptr [rax + 1540]
	vmovups ymmword ptr [rip + held_key_codes], ymm0
	vmovups ymm0, ymmword ptr [rax + 1572]
	vmovups ymmword ptr [rip + menu_tab_page_stack], ymm0
	vmovups ymm0, ymmword ptr [rax + 1604]
	vmovups ymmword ptr [rip + menu_page_history], ymm0
	mov ecx, dword ptr [rax + 1536]
	mov dword ptr [rip + menu_tab_depth], ecx
	mov edi, dword ptr [rax + 1524]
	mov esi, dword ptr [rax + 1528]
	mov edx, dword ptr [rax + 1532]
	vzeroupper
	call open_page_at_row
	inc dword ptr [rip + game_native_call_count]
	pop rbp
	ret
	.size restore_saved_menu_position, . - restore_saved_menu_position
.endif

// Saves the current page, row and scroll on the history stack of eight.
.ifndef FROM_C_push_page_history
	.section .text.push_page_history,"ax",@progbits
	.globl push_page_history
	.type push_page_history,@function
push_page_history:
	mov edx, dword ptr [rip + menu_tab_depth]
	lea rcx, [rip + held_key_codes]
	lea rax, [rip + menu_tab_page_stack]
	cmp edx, 8
	jne .L1cdabd
	push 2
	pop rsi
	push 7
	pop rdx
	lea rdi, [rip + menu_page_history]
.L1cda97:
	cmp rsi, 8
	je .L1cdabd
	mov r8d, dword ptr [rcx + 4*rsi]
	mov r10d, dword ptr [rax + 4*rsi]
	mov r9d, dword ptr [rdi + 4*rsi]
	mov dword ptr [rcx + 4*rsi - 4], r8d
	mov dword ptr [rax + 4*rsi - 4], r10d
	mov dword ptr [rdi + 4*rsi - 4], r9d
	inc rsi
	jmp .L1cda97
.L1cdabd:
	mov esi, dword ptr [rip + menu_page_number]
	movsxd rdx, edx
	mov dword ptr [rcx + 4*rdx], esi
	mov ecx, dword ptr [rip + selected_menu_row]
	mov dword ptr [rax + 4*rdx], ecx
	lea rcx, [rip + menu_page_history]
	mov eax, dword ptr [rip + menu_scroll_top_index]
	mov dword ptr [rcx + 4*rdx], eax
	inc edx
	mov dword ptr [rip + menu_tab_depth], edx
	ret
	.size push_page_history, . - push_page_history
.endif

// Returns the number of rows of a page, adding header rows for grid pages.
.ifndef FROM_C_get_row_count_for_page
	.section .text.get_row_count_for_page,"ax",@progbits
	.globl get_row_count_for_page
	.type get_row_count_for_page,@function
get_row_count_for_page:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor esi, esi
	mov ebx, edi
	call get_page_note_rows
	test eax, eax
	je .L1cde31
	mov edi, ebx
	call count_page_options
	mov edi, ebx
	mov r14d, eax
	call get_rows_per_page
	add eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
.L1cde31:
	mov edi, ebx
	pop rbx
	pop r14
	pop rbp
	jmp get_page_row_count
	.size get_row_count_for_page, . - get_row_count_for_page
.endif

// Returns the page at a history depth, skipping repeats.
.ifndef FROM_C_get_history_page_at
	.section .text.get_history_page_at,"ax",@progbits
	.globl get_history_page_at
	.type get_history_page_at,@function
get_history_page_at:
	mov r8d, dword ptr [rip + menu_tab_depth]
	lea rdx, [rip + held_key_codes]
	mov ecx, esi
	cmp edi, r8d
	jge .L1fe13f
	movsxd rax, edi
	mov ecx, dword ptr [rdx + 4*rax]
.L1fe13f:
	test r8d, r8d
	je .L1fe161
	push -1
	pop rax
	test ecx, ecx
	je .L1fe163
	cmp edi, r8d
	jge .L1fe161
	inc edi
	cmp edi, r8d
	jge .L1fe15d
	movsxd rsi, edi
	mov esi, dword ptr [rdx + 4*rsi]
.L1fe15d:
	cmp ecx, esi
	je .L1fe163
.L1fe161:
	mov eax, ecx
.L1fe163:
	ret
	.size get_history_page_at, . - get_history_page_at
.endif

// Unsure: says whether grid style rows fit so no scrolling is needed.
.ifndef FROM_C_is_list_end_visible
	.section .text.is_list_end_visible,"ax",@progbits
	.globl is_list_end_visible
	.type is_list_end_visible,@function
is_list_end_visible:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov edi, dword ptr [rip + menu_page_number]
	xor esi, esi
	xor ebx, ebx
	call get_page_note_rows
	test eax, eax
	je .L20f5df
	mov r14d, dword ptr [rip + selected_menu_row]
	mov edi, dword ptr [rip + menu_page_number]
	call count_page_options
	cmp r14d, eax
	jge .L20f5e2
	mov eax, dword ptr [rip + selected_menu_row]
	sub eax, dword ptr [rip + menu_scroll_top_index]
	vmovsd xmm1, qword ptr [rip + menu_visible_height]
	xor ebx, ebx
	inc eax
	vcvtsi2sd xmm0, xmm15, eax
	vucomisd xmm1, xmm0
	setae bl
	jmp .L20f5e2
.L20f5df:
	push 1
	pop rbx
.L20f5e2:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_list_end_visible, . - is_list_end_visible
.endif
