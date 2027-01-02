// The exact code of menu/world_map.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Removes a blip and clears it once it can be removed.
.ifndef FROM_C_remove_blip_if_possible
	.section .text.remove_blip_if_possible,"ax",@progbits
	.globl remove_blip_if_possible
	.type remove_blip_if_possible,@function
remove_blip_if_possible:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	mov rbx, rdi
	mov edi, dword ptr [rdi]
	push 1
	pop r14
	test edi, edi
	je .L1019e3
	call is_blip_gone
	test eax, eax
	jne .L1019e3
	mov eax, dword ptr [rbx]
	lea rsi, [rbp - 32]
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 64]
	vmovups ymmword ptr [rcx], ymm0
	mov qword ptr [rsi], rax
	and qword ptr [rsi + 8], 0
	push 2
	pop rdx
	mov edi, NATIVE_SET_BLIP_SCALE
	vzeroupper
	call call_native_guarded
	xor r14d, r14d
.L1019e3:
	and dword ptr [rbx], 0
	mov eax, r14d
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
	.size remove_blip_if_possible, . - remove_blip_if_possible
.endif

// Tells whether a blip no longer exists.
.ifndef FROM_C_is_blip_gone
	.section .text.is_blip_gone,"ax",@progbits
	.globl is_blip_gone
	.type is_blip_gone,@function
is_blip_gone:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call does_blip_exist
	test eax, eax
	je .L101a16
	mov edi, ebx
	call refresh_blip_on_map
	mov edi, ebx
	call does_blip_exist
	xor eax, 1
	jmp .L101a19
.L101a16:
	push 1
	pop rax
.L101a19:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_blip_gone, . - is_blip_gone
.endif

// Tells whether a blip pool entry is valid and in use.
.ifndef FROM_C_does_blip_exist
	.section .text.does_blip_exist,"ax",@progbits
	.globl does_blip_exist
	.type does_blip_exist,@function
does_blip_exist:
	push rbp
	mov rbp, rsp
	call get_blip_entry
	test rax, rax
	je .L101a3f
	mov rcx, rax
	xor eax, eax
	cmp dword ptr [rcx + 256], 0
	setne al
	jmp .L101a41
.L101a3f:
	xor eax, eax
.L101a41:
	pop rbp
	ret
	.size does_blip_exist, . - does_blip_exist
.endif

// Notifies the map interfaces about a changed blip.
.ifndef FROM_C_refresh_blip_on_map
	.section .text.refresh_blip_on_map,"ax",@progbits
	.globl refresh_blip_on_map
	.type refresh_blip_on_map,@function
refresh_blip_on_map:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	test edi, edi
	je .L101b00
	mov ebx, edi
	call get_blip_entry
	test rax, rax
	je .L101b00
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov edi, GAME_DC3C898
	call read_game_global_pointer
	mov qword ptr [rbp - 48], rax
	test rax, rax
	je .L101b0f
	xor ecx, ecx
	push 16
	pop r15
	push 1
	pop r12
.L101a99:
	movsxd rax, dword ptr [GAME_DC3C8A0]
	cmp rcx, rax
	jge .L101b0f
	cmp rcx, 4096
	jae .L101b0f
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 56], rcx
	lea r13, [rax + 8*rcx]
.L101abb:
	mov r13, qword ptr [r13]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L101af7
	mov r14, qword ptr [r13 + 8]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L101af1
	mov rax, qword ptr [r14]
	mov rdi, r14
	mov esi, r15d
	mov edx, ebx
	xor ecx, ecx
	mov r8d, r12d
	call qword ptr [rax + 176]
.L101af1:
	add r13, 16
	jmp .L101abb
.L101af7:
	mov rcx, qword ptr [rbp - 56]
	inc rcx
	jmp .L101a99
.L101b00:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L101b0f:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
	.size refresh_blip_on_map, . - refresh_blip_on_map
.endif

// Returns the pool entry of a blip handle after validating it.
.ifndef FROM_C_get_blip_entry
	.section .text.get_blip_entry,"ax",@progbits
	.globl get_blip_entry
	.type get_blip_entry,@function
get_blip_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, edi
	mov edi, GAME_EB69488
	call read_game_global_pointer
	test rax, rax
	je .L101ba0
	mov ecx, dword ptr [rax + 12]
	mov r15d, ebx
	mov r12d, dword ptr [rax + 8]
	shr r15d, 8
	cmp r15d, ecx
	setb dl
	cmp ecx, 8192
	setb cl
	and cl, dl
	cmp r12d, 331
	setae dl
	and dl, cl
	cmp dl, 1
	jne .L101ba0
	mov r14, qword ptr [rax]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L101ba0
	test r14, r14
	je .L101ba0
	mov eax, r12d
	mov ecx, r15d
	imul rcx, rax
	add r14, rcx
	cmp byte ptr [r14 + 330], 0
	je .L101bab
.L101ba0:
	xor eax, eax
.L101ba2:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L101bab:
	xor eax, eax
	cmp dword ptr [r14 + 320], ebx
	cmove rax, r14
	jmp .L101ba2
	.size get_blip_entry, . - get_blip_entry
.endif

// Removes a blip, or refreshes it first when it cannot be removed yet.
.ifndef FROM_C_remove_or_refresh_blip
	.section .text.remove_or_refresh_blip,"ax",@progbits
	.globl remove_or_refresh_blip
	.type remove_or_refresh_blip,@function
remove_or_refresh_blip:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov dword ptr [rbp - 12], edi
	test edi, edi
	je .L119e5c
	mov ebx, edi
	call get_blip_entry
	test rax, rax
	je .L119e53
	mov edi, ebx
	call does_blip_exist
	test eax, eax
	je .L119e63
.L119e53:
	lea rdi, [rbp - 12]
	call remove_blip_if_possible
.L119e5c:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L119e63:
	mov edi, ebx
	add rsp, 8
	pop rbx
	pop rbp
	jmp refresh_blip_on_map
	.size remove_or_refresh_blip, . - remove_or_refresh_blip
.endif

// Checks that the game's blip pool exists.
.ifndef FROM_C_is_blip_pool_ready
	.section .text.is_blip_pool_ready,"ax",@progbits
	.globl is_blip_pool_ready
	.type is_blip_pool_ready,@function
is_blip_pool_ready:
	push rbp
	mov rbp, rsp
	mov edi, GAME_EB69488
	call read_game_global_pointer
	xor ecx, ecx
	test rax, rax
	setne cl
	mov eax, ecx
	pop rbp
	ret
	.size is_blip_pool_ready, . - is_blip_pool_ready
.endif

// Unsure: checks whether a helper finds the special map blip.
.ifndef FROM_C_has_waypoint
	.section .text.has_waypoint,"ax",@progbits
	.globl has_waypoint
	.type has_waypoint,@function
has_waypoint:
	push rbp
	mov rbp, rsp
	call get_blip_entry
	xor ecx, ecx
	test rax, rax
	setne cl
	mov eax, ecx
	pop rbp
	ret
	.size has_waypoint, . - has_waypoint
.endif

// Writes an RGB color into a blip's color entries.
.ifndef FROM_C_set_blip_custom_color
	.section .text.set_blip_custom_color,"ax",@progbits
	.globl set_blip_custom_color
	.type set_blip_custom_color,@function
set_blip_custom_color:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, edi
	mov edi, GAME_EB69488
	mov ebx, esi
	call read_game_global_pointer
	mov edi, r14d
	mov r15, rax
	call does_blip_exist
	test eax, eax
	je .L14cce3
	mov ecx, dword ptr [r15 + 8]
	shr r14d, 8
	mov rax, qword ptr [r15]
	mov edx, ebx
	xor esi, esi
	shr edx, 8
	imul rcx, r14
	lea rax, [rax + rcx + 240]
	mov ecx, ebx
	shr ecx, 16
.L14ccce:
	cmp esi, 4
	je .L14cce3
	mov byte ptr [rax + 4*rsi], cl
	mov byte ptr [rax + 4*rsi + 1], dl
	mov byte ptr [rax + 4*rsi + 2], bl
	inc rsi
	jmp .L14ccce
.L14cce3:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_blip_custom_color, . - set_blip_custom_color
.endif

// Brightens a very dark color before use.
.ifndef FROM_C_adjust_blip_color
	.section .text.adjust_blip_color,"ax",@progbits
	.globl adjust_blip_color
	.type adjust_blip_color,@function
adjust_blip_color:
	mov eax, edi
	mov edx, 255
	and eax, 16777215
	lea ecx, [rax - 1]
	cmp ecx, 16777214
	cmovae eax, esi
	mov ecx, eax
	shr ecx, 8
	and ecx, edx
	and edx, eax
	cmp eax, 5242880
	setb sil
	cmp ecx, 80
	setb dil
	cmp edx, 80
	setb r8b
	and r8b, sil
	and r8b, dil
	cmp r8b, 1
	jne .L14cd5b
	shr eax
	shl ecx, 7
	add edx, 255
	add eax, 8355840
	add ecx, 32640
	shr edx
	and eax, 16711680
	and ecx, 65280
	or edx, eax
	or edx, ecx
	mov eax, edx
.L14cd5b:
	ret
	.size adjust_blip_color, . - adjust_blip_color
.endif

// Calls a native with a blip and new coordinates.
.ifndef FROM_C_set_blip_position
	.section .text.set_blip_position,"ax",@progbits
	.globl set_blip_position
	.type set_blip_position,@function
set_blip_position:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	mov ecx, edi
	lea rax, [rbp - 32]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rax], rcx
	lea rcx, [rbp - 64]
	vmovups ymmword ptr [rcx], ymm0
	vmovss xmm0, dword ptr [rsi + 8]
	vmovsd xmm1, qword ptr [rsi]
	vmovsd qword ptr [rax + 8], xmm1
	vmovss dword ptr [rax + 16], xmm0
	and dword ptr [rax + 20], 0
	push 3
	pop rdx
	mov edi, NATIVE_SET_BLIP_COORDS
	mov rsi, rax
	vzeroupper
	call call_native_guarded
	add rsp, 64
	pop rbp
	ret
	.size set_blip_position, . - set_blip_position
.endif

// Sets the size of the special blip to 0.58.
.ifndef FROM_C_enlarge_waypoint_blip
	.section .text.enlarge_waypoint_blip,"ax",@progbits
	.globl enlarge_waypoint_blip
	.type enlarge_waypoint_blip,@function
enlarge_waypoint_blip:
	push rbp
	mov rbp, rsp
	call get_blip_entry
	test rax, rax
	je .L14cde2
	vmovss xmm0, dword ptr [rip + int_240af8]
	mov rdi, rax
	mov esi, 1150085916
	pop rbp
	jmp set_blip_scale_if_sprite
.L14cde2:
	pop rbp
	ret
	.size enlarge_waypoint_blip, . - enlarge_waypoint_blip
.endif

// Unsure: calls a two-value native on a blip.
.ifndef FROM_C_set_blip_attribute
	.section .text.set_blip_attribute,"ax",@progbits
	.globl set_blip_attribute
	.type set_blip_attribute,@function
set_blip_attribute:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	and qword ptr [rsp], 0
	mov edx, edi
	mov ecx, esi
	push 2
	pop rsi
	mov edi, NATIVE_BLIP_ADD_STYLE
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	add rsp, 16
	pop rbp
	ret
	.size set_blip_attribute, . - set_blip_attribute
.endif

// Gives a blip a text label through a native.
.ifndef FROM_C_set_blip_name
	.section .text.set_blip_name,"ax",@progbits
	.globl set_blip_name
	.type set_blip_name,@function
set_blip_name:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	lea rcx, [rbp - 48]
	and qword ptr [rsp], 0
	vxorps xmm0, xmm0, xmm0
	lea rax, [rip + world_map_data_2225b0]
	lea rdx, [rbp - 16]
	and qword ptr [rcx + 16], 0
	mov qword ptr [rdx], rax
	vmovaps xmmword ptr [rcx], xmm0
	mov qword ptr [rdx + 8], rsi
	mov qword ptr [rcx + 24], rdx
	mov edx, edi
	push 2
	pop rsi
	mov edi, NATIVE_BLIP_SET_TEXT
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	add rsp, 64
	pop rbp
	ret
	.size set_blip_name, . - set_blip_name
.endif

// Creates a blip and returns it only if it exists.
.ifndef FROM_C_get_valid_new_blip
	.section .text.get_valid_new_blip,"ax",@progbits
	.globl get_valid_new_blip
	.type get_valid_new_blip,@function
get_valid_new_blip:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, edi
	call add_blip_at_position
	xor ebx, ebx
	test eax, eax
	je .L14cea0
	mov r14d, eax
	mov edi, eax
	cmp r15d, 2889493035
	jne .L14ce8a
	call has_waypoint
	jmp .L14ce8f
.L14ce8a:
	call does_blip_exist
.L14ce8f:
	test eax, eax
	je .L14ce98
	mov ebx, r14d
	jmp .L14cea0
.L14ce98:
	mov edi, r14d
	call remove_blip
.L14cea0:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_valid_new_blip, . - get_valid_new_blip
.endif

// Unsure: saves a two-word value in the slot that matches a player entry.
.ifndef FROM_C_store_blip_attachment
	.section .text.store_blip_attachment,"ax",@progbits
	.globl store_blip_attachment
	.type store_blip_attachment,@function
store_blip_attachment:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vpmovzxdq xmm0, qword ptr [rdi]
	sub rdi, qword ptr [rip + online_blip_records]
	lea rsi, [rbp - 16]
	lea rax, [rdi - 464]
	vmovdqa xmmword ptr [rsi], xmm0
	push 60
	pop rcx
	cqo
	idiv rcx
	lea edi, [rax + 232]
	call store_remote_attachment
	add rsp, 16
	pop rbp
	ret
	.size store_blip_attachment, . - store_blip_attachment
.endif

// Creates a blip at coordinates and returns its handle.
.ifndef FROM_C_add_blip_at_position
	.section .text.add_blip_at_position,"ax",@progbits
	.globl add_blip_at_position
	.type add_blip_at_position,@function
add_blip_at_position:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	mov ecx, edi
	lea rax, [rbp - 32]
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 64]
	mov qword ptr [rax], rcx
	vmovups ymmword ptr [rbx], ymm0
	vmovss xmm0, dword ptr [rsi + 8]
	vmovsd xmm1, qword ptr [rsi]
	vmovsd qword ptr [rax + 8], xmm1
	vmovss dword ptr [rax + 16], xmm0
	and dword ptr [rax + 20], 0
	push 3
	pop rdx
	mov edi, NATIVE_BLIP_ADD_FOR_COORDS
	mov rsi, rax
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [rbx]
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size add_blip_at_position, . - add_blip_at_position
.endif

// Removes a blip through a native.
.ifndef FROM_C_remove_blip
	.section .text.remove_blip,"ax",@progbits
	.globl remove_blip
	.type remove_blip,@function
remove_blip:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	and qword ptr [rsp], 0
	lea rdx, [rbp - 4]
	mov dword ptr [rdx], edi
	push 1
	pop rsi
	mov edi, NATIVE_REMOVE_BLIP
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	add rsp, 16
	pop rbp
	ret
	.size remove_blip, . - remove_blip
.endif

// Sets a blip's two size floats when its sprite matches.
.ifndef FROM_C_set_blip_scale_if_sprite
	.section .text.set_blip_scale_if_sprite,"ax",@progbits
	.globl set_blip_scale_if_sprite
	.type set_blip_scale_if_sprite,@function
set_blip_scale_if_sprite:
	cmp dword ptr [rdi + 256], esi
	jne .L14cf83
	vmovss dword ptr [rdi + 236], xmm0
	vmovss dword ptr [rdi + 232], xmm0
.L14cf83:
	ret
	.size set_blip_scale_if_sprite, . - set_blip_scale_if_sprite
.endif

// Writes a blip's angle from a direction vector.
.ifndef FROM_C_set_blip_rotation
	.section .text.set_blip_rotation,"ax",@progbits
	.globl set_blip_rotation
	.type set_blip_rotation,@function
set_blip_rotation:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, qword ptr [rdi + 176]
	vmovss dword ptr [rbp - 12], xmm1
	vmovaps xmmword ptr [rbp - 32], xmm0
	mov rdi, rbx
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L14cffe
	cmp qword ptr [rbx], GAME_A6C7D38
	jne .L14cffe
	vmovaps xmm2, xmmword ptr [rbp - 32]
	vmovss xmm1, dword ptr [rbp - 12]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm2, xmm0
	jne .L14cfd9
	jp .L14cfd9
	vucomiss xmm1, xmm0
	mov ax, 360
	jne .L14cfd9
	jnp .L14cff7
.L14cfd9:
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm2, xmm0
	call atan2_approx
	vmulss xmm0, xmm0, dword ptr [rip + int_240344]
	vcvttss2si eax, xmm0
.L14cff7:
	mov word ptr [rbx + 8], ax
	push 1
	pop rax
.L14cffe:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size set_blip_rotation, . - set_blip_rotation
.endif

// Undoes interior changes and releases the loaded area.
.ifndef FROM_C_release_loaded_interior
	.section .text.release_loaded_interior,"ax",@progbits
	.globl release_loaded_interior
	.type release_loaded_interior,@function
release_loaded_interior:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	lea rax, [rip + data_2ca958]
	lea rdx, [rip + door_state_keys]
	lea rcx, [rip + door_state_values]
	mov qword ptr [rbp - 32], rax
	mov qword ptr [rbp - 24], 48
	mov qword ptr [rbp - 16], rdx
	mov qword ptr [rbp - 8], rcx
	vmovups ymm0, ymmword ptr [rbp - 32]
	vmovups ymmword ptr [rsp], ymm0
	vzeroupper
	call release_deleted_entity_states
	cmp dword ptr [rip + loaded_interior_id], 0
	je .L14eefb
	xor edi, edi
	call apply_interior_entity_sets
	and qword ptr [rsp], 0
	mov edx, dword ptr [rip + loaded_interior_id]
	push 1
	pop rsi
	mov edi, NATIVE_UNPIN_INTERIOR
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
.L14eefb:
	or dword ptr [rip + int_2ca940], -1
	and dword ptr [rip + loaded_interior_id], 0
	add rsp, 64
	pop rbp
	ret
	.size release_loaded_interior, . - release_loaded_interior
.endif

// Switches up to four named parts of an interior on or back.
.ifndef FROM_C_apply_interior_entity_sets
	.section .text.apply_interior_entity_sets,"ax",@progbits
	.globl apply_interior_entity_sets
	.type apply_interior_entity_sets,@function
apply_interior_entity_sets:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, edi
	xor r15d, r15d
	lea r12, [rip + data_277ea0]
	push 2
	pop r14
.L14ef2d:
	cmp r15, 3
	ja .L14efe6
	mov edx, dword ptr [rip + loaded_interior_id]
	test edx, edx
	je .L14efe6
	movsxd rax, dword ptr [rip + int_2ca940]
	shl rax, 5
	add rax, r12
	mov r13d, dword ptr [rax + 4*r15 + 16]
	test ebx, ebx
	je .L14efb2
	test r13d, r13d
	je .L14efb2
	and qword ptr [rsp], 0
	mov edi, NATIVE_IS_INTERIOR_ENTITY_SET_ACTIVE
	mov esi, r14d
	mov rcx, r13
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test al, 1
	jne .L14efde
	and qword ptr [rsp], 0
	mov edx, dword ptr [rip + loaded_interior_id]
	mov edi, NATIVE_ACTIVATE_INTERIOR_ENTITY_SET
	push 4
	pop rsi
	mov rcx, r13
	xor r8d, r8d
	push 1
	pop r9
	call call_native_with_arguments
	push 1
	pop rax
	shlx eax, eax, r15d
	or dword ptr [rip + interior_entity_set_mask], eax
	jmp .L14efde
.L14efb2:
	test ebx, ebx
	jne .L14efde
	mov eax, dword ptr [rip + interior_entity_set_mask]
	bt eax, r15d
	jae .L14efde
	and qword ptr [rsp], 0
	mov edi, NATIVE_DEACTIVATE_INTERIOR_ENTITY_SET
	push 3
	pop rsi
	mov rcx, r13
	push 1
	pop r8
	xor r9d, r9d
	call call_native_with_arguments
.L14efde:
	inc r15
	jmp .L14ef2d
.L14efe6:
	test ebx, ebx
	jne .L14eff1
	and dword ptr [rip + interior_entity_set_mask], 0
.L14eff1:
	mov dword ptr [rip + int_2ca944], ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_interior_entity_sets, . - apply_interior_entity_sets
.endif

// Unsure: puts back a saved global value.
.ifndef FROM_C_restore_streaming_setting
	.section .text.restore_streaming_setting,"ax",@progbits
	.globl restore_streaming_setting
	.type restore_streaming_setting,@function
restore_streaming_setting:
	mov eax, dword ptr [rip + saved_streaming_setting]
	test eax, eax
	js .L14f01d
	mov dword ptr [rip + is_map_switch_streaming], eax
	or dword ptr [rip + saved_streaming_setting], -1
.L14f01d:
	ret
	.size restore_streaming_setting, . - restore_streaming_setting
.endif

// Reverts up to two switched map files.
.ifndef FROM_C_revert_switched_map_parts
	.section .text.revert_switched_map_parts,"ax",@progbits
	.globl revert_switched_map_parts
	.type revert_switched_map_parts,@function
revert_switched_map_parts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor ebx, ebx
	lea r14, [rip + switched_map_part_id]
	lea r15, [rip + data_277fa0]
.L14f038:
	cmp rbx, 2
	je .L14f06c
	mov eax, dword ptr [rip + int_2ca1c4]
	bt eax, ebx
	jae .L14f067
	movsxd rax, dword ptr [rip + switched_map_part_id]
	movzx esi, byte ptr [rbx + r14 + 36]
	shl rax, 5
	add rax, r15
	mov rdi, qword ptr [rax + 8*rbx + 16]
	call set_map_file_state
.L14f067:
	inc rbx
	jmp .L14f038
.L14f06c:
	and dword ptr [rip + int_2ca1c4], 0
	or dword ptr [rip + switched_map_part_id], -1
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size revert_switched_map_parts, . - revert_switched_map_parts
.endif

// Reports the stored destination and clears the pending switch.
.ifndef FROM_C_finish_map_switch
	.section .text.finish_map_switch,"ax",@progbits
	.globl finish_map_switch
	.type finish_map_switch,@function
finish_map_switch:
	and dword ptr [rip + is_map_teleport_pending], 0
	and dword ptr [rip + int_2c9a7c], 0
	xor eax, eax
	cmp dword ptr [rip + map_switch_state], eax
	je .L14f102
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call release_map_requests
	call restore_saved_streaming_value
	cmp dword ptr [rip + pending_map_area_value], 0
	je .L14f0c0
	xor edi, edi
	call apply_map_area_value
.L14f0c0:
	test rbx, rbx
	je .L14f0eb
	vmovss xmm0, dword ptr [rip + long_2ca220]
	vmovss dword ptr [rbx], xmm0
	vmovss xmm0, dword ptr [rip + data_2ca224]
	vmovss dword ptr [rbx + 4], xmm0
	vmovss xmm0, dword ptr [rip + int_2ca228]
	vmovss dword ptr [rbx + 8], xmm0
.L14f0eb:
	and dword ptr [rip + map_switch_state], 0
	and dword ptr [rip + int_2ca214], 0
	push 1
	pop rax
	add rsp, 8
	pop rbx
	pop rbp
.L14f102:
	ret
	.size finish_map_switch, . - finish_map_switch
.endif

// Looks up a map file hash in the game's table and returns its state.
.ifndef FROM_C_get_map_file_state
	.section .text.get_map_file_state,"ax",@progbits
	.globl get_map_file_state
	.type get_map_file_state,@function
get_map_file_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 56], rsi
	mov r14, rdi
	mov edi, GAME_EB6ABC0
	mov r15d, dword ptr [GAME_EB6ABB8]
	call read_game_global_pointer
	test rax, rax
	mov rcx, rax
	setne al
	test r15d, r15d
	setne dl
	and dl, al
	push -1
	pop rax
	cmp dl, 1
	jne .L14f1dc
	lea edx, [r15 - 1]
	test r15d, edx
	jne .L14f1dc
	mov esi, r14d
	mov edi, r14d
	xor r8d, r8d
	mov dword ptr [rbp - 44], edx
	shr esi, 7
	and edi, 127
.L14f169:
	cmp r8d, r15d
	je .L14f1dc
	and esi, edx
	xor r12d, r12d
	xor r10d, r10d
	mov r9d, esi
	imul r11, r9, 528
	add r11, rcx
	mov r13, r11
.L14f186:
	cmp r10, 512
	je .L14f1b2
	movzx ebx, byte ptr [r13]
	cmp edi, ebx
	jne .L14f19f
	cmp qword ptr [r11 + r10 + 16], r14
	je .L14f1c1
.L14f19f:
	xor edx, edx
	neg bl
	seto dl
	inc r13
	add r10, 32
	or r12d, edx
	jmp .L14f186
.L14f1b2:
	test r12d, r12d
	jne .L14f1dc
	mov edx, dword ptr [rbp - 44]
	inc r8d
	inc esi
	jmp .L14f169
.L14f1c1:
	imul rax, r9, 528
	mov rdx, qword ptr [rbp - 56]
	add rcx, rax
	mov eax, dword ptr [r10 + rcx + 28]
	mov dword ptr [rdx], eax
	movzx eax, byte ptr [r10 + rcx + 40]
.L14f1dc:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_map_file_state, . - get_map_file_state
.endif

// Requests, removes or restores a map file by mode.
.ifndef FROM_C_set_map_file_state
	.section .text.set_map_file_state,"ax",@progbits
	.globl set_map_file_state
	.type set_map_file_state,@function
set_map_file_state:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	cmp esi, 2
	mov eax, NATIVE_RELEASE_IPL_HASH
	mov ecx, NATIVE_REMOVE_IPL_HASH
	mov rdx, rdi
	mov edi, NATIVE_REQUEST_IPL_HASH
	cmove rcx, rax
	test esi, esi
	cmovne rdi, rcx
	and qword ptr [rsp], 0
	push 1
	pop rsi
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	add rsp, 16
	pop rbp
	ret
	.size set_map_file_state, . - set_map_file_state
.endif

// Releases all loaded map resources and restores switched files.
.ifndef FROM_C_release_map_requests
	.section .text.release_map_requests,"ax",@progbits
	.globl release_map_requests
	.type release_map_requests,@function
release_map_requests:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea r14, [rip + map_switch_state]
	push 1
	pop rbx
.L14f242:
	mov eax, dword ptr [rip + int_2ca794]
	test eax, eax
	je .L14f277
	dec eax
	and qword ptr [rsp], 0
	mov edi, NATIVE_UNPIN_INTERIOR
	mov esi, ebx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov dword ptr [rip + int_2ca794], eax
	mov edx, dword ptr [r14 + 4*rax + 1456]
	call call_native_with_arguments
	jmp .L14f242
.L14f277:
	push 3
	pop rbx
.L14f27a:
	mov eax, dword ptr [rip + queued_map_request_count]
	test eax, eax
	je .L14f2d0
	dec eax
	and qword ptr [rsp], 0
	mov edi, NATIVE_REMOVE_MAP_STATE_REQUEST
	mov edx, 424303892
	mov esi, ebx
	xor r8d, r8d
	xor r9d, r9d
	mov dword ptr [rip + queued_map_request_count], eax
	mov ecx, dword ptr [r14 + 4*rax + 1424]
	call call_native_with_arguments
	jmp .L14f27a
.L14f2b2:
	dec eax
	mov dword ptr [rip + requested_map_file_count], eax
	mov rdi, qword ptr [r14 + 8*rax + 296]
	movzx esi, byte ptr [rax + r14 + 1320]
	call set_map_file_state
.L14f2d0:
	mov eax, dword ptr [rip + requested_map_file_count]
	test eax, eax
	jne .L14f2b2
	and dword ptr [rip + long_2ca774], 0
	and dword ptr [rip + int_2ca78c], 0
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size release_map_requests, . - release_map_requests
.endif

// Puts back a global value saved before a switch.
.ifndef FROM_C_restore_saved_streaming_value
	.section .text.restore_saved_streaming_value,"ax",@progbits
	.globl restore_saved_streaming_value
	.type restore_saved_streaming_value,@function
restore_saved_streaming_value:
	mov eax, dword ptr [rip + saved_streaming_value]
	test eax, eax
	js .L14f308
	mov dword ptr [rip + is_map_switch_streaming], eax
	or dword ptr [rip + saved_streaming_value], -1
.L14f308:
	ret
	.size restore_saved_streaming_value, . - restore_saved_streaming_value
.endif

// Unsure: calls a three-value native and remembers the value.
.ifndef FROM_C_apply_map_area_value
	.section .text.apply_map_area_value,"ax",@progbits
	.globl apply_map_area_value
	.type apply_map_area_value,@function
apply_map_area_value:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	mov ebx, edi
	lea rdi, [rbp - 32]
	lea rsi, [rbp - 44]
	call get_player_position
	test eax, eax
	je .L14f345
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 32]
	mov rcx, qword ptr [rbp - 24]
	mov r8d, ebx
	push 3
	pop rsi
	mov edi, NATIVE_SET_ENTITY_SHOULD_FREEZE_WAITING_ON_COLLISION
	xor r9d, r9d
	call call_native_with_arguments
.L14f345:
	mov dword ptr [rip + pending_map_area_value], ebx
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size apply_map_area_value, . - apply_map_area_value
.endif

// Loads or unloads the map files of a chosen place step by step.
.ifndef FROM_C_switch_map_location
	.section .text.switch_map_location,"ax",@progbits
	.globl switch_map_location
	.type switch_map_location,@function
switch_map_location:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov al, byte ptr [rip + world_map_data_2ca2cf]
	movzx ebx, byte ptr [rip + world_map_data_2ca2ed]
	movzx r13d, byte ptr [rip + world_map_data_2ca2ee]
	mov r14d, esi
	mov r15, rdi
	mov byte ptr [rbp - 41], al
	test al, 64
	je .L14f391
	cmp dword ptr [rip + map_switch_state], 0
	jne .L14f3b6
.L14f391:
	call release_map_requests
	vmovups ymm0, ymmword ptr [rip + block_2ca2d0]
	vmovups ymmword ptr [rip + block_2ca250], ymm0
	vmovups ymm0, ymmword ptr [rip + block_2ca2b0]
	vmovups ymmword ptr [rip + block_2ca230], ymm0
.L14f3b6:
	mov eax, ebx
	mov qword ptr [rbp - 56], r15
	shr al
	cmp r14d, 2
	setae cl
	and cl, al
	cmp cl, 1
	jne .L14f3d5
	dec r14d
	mov r15, qword ptr [r15 + 8*r14]
	jmp .L14f3d8
.L14f3d5:
	xor r15d, r15d
.L14f3d8:
	lea r12d, [r14 - 1]
	cmp r13d, r12d
	cmovl r12d, r13d
	test r15, r15
	je .L14f4cc
	cmp dword ptr [rip + queued_map_request_count], 7
	ja .L14f4cc
	vmovss xmm0, dword ptr [rip + world_map_int_240424]
	mov r13, r15
	lea rsi, [rbp - 208]
	mov eax, r15d
	lea rcx, [rbp - 144]
	shr r13, 32
	mov qword ptr [rsi], 424303892
	mov qword ptr [rsi + 8], r13
	mov qword ptr [rsi + 16], rax
	vmovups ymmword ptr [rsi + 24], ymm0
	and qword ptr [rsi + 56], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rcx], ymm0
	push 8
	pop rdx
	mov edi, NATIVE_ADD_MAP_STATE_REQUEST
	vzeroupper
	call call_native_guarded
	mov dword ptr [rip + int_2ca784], r13d
	lea rax, [rip + map_switch_state]
	mov rsi, qword ptr [rbp - 56]
	lea rdi, [rip + data_2ca530]
	mov ecx, dword ptr [rip + queued_map_request_count]
	lea edx, [rcx + 1]
	mov dword ptr [rip + queued_map_request_count], edx
	mov dword ptr [rax + 4*rcx + 1424], r13d
	mov dword ptr [rip + int_2ca788], r15d
	mov qword ptr [rip + long_2ca774], 1
	vmovups ymm0, ymmword ptr [rip + block_2ca2b0]
	vmovups ymmword ptr [rip + block_2ca2f0], ymm0
	vmovups ymm0, ymmword ptr [rip + block_2ca2d0]
	vmovups ymmword ptr [rip + world_map_data_2ca310], ymm0
	mov dword ptr [rip + int_2ca77c], r14d
	shl r14d, 3
	mov dword ptr [rip + int_2ca780], r12d
	mov rdx, r14
	vzeroupper
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x6d,0x0b,0xeb,0xff
.else
	.byte 0x67,0xe8,0xe4,0x07,0xeb,0xff
.endif
	jmp .L14f504
.L14f4cc:
	test bl, 4
	jne .L14f4ec
	mov rsi, qword ptr [rbp - 56]
	lea rdi, [rip + block_2ca2b0]
	mov edx, r14d
	mov ecx, r12d
	vzeroupper
	call switch_map_file_family
	jmp .L14f504
.L14f4ec:
	mov rsi, qword ptr [rip + block_2ca2b0]
	lea rdi, [rip + aIplXHeldByTheS]
	xor eax, eax
	vzeroupper
	call write_log_line
.L14f504:
	mov rsi, qword ptr [rip + block_2ca2b0]
	movzx r9d, byte ptr [rip + world_map_data_2ca2cf]
	mov rcx, r15
	mov r8d, r15d
	lea rdi, [rip + aIplLoadXKindDS]
	mov edx, ebx
	xor eax, eax
	shr rcx, 32
	call write_log_line
	test byte ptr [rbp - 41], 64
	je .L14f54f
	cmp dword ptr [rip + map_switch_state], 0
	jne .L14f690
	mov dword ptr [rip + map_switch_state], 3
	jmp .L14f690
.L14f54f:
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 108]
	call get_player_position
	test eax, eax
	je .L14f5e7
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 80]
	call get_vehicle_or_self_entity
	mov dword ptr [rip + int_2ca214], 1
	cmp dword ptr [rip + pending_map_area_value], 0
	je .L14f58b
	xor edi, edi
	call apply_map_area_value
.L14f58b:
	test bl, 1
	jne .L14f603
	cmp dword ptr [rip + saved_streaming_value], 0
	jns .L14f5a5
	mov eax, dword ptr [rip + is_map_switch_streaming]
	mov dword ptr [rip + saved_streaming_value], eax
.L14f5a5:
	mov dword ptr [rip + is_map_switch_streaming], 1
	vmovss xmm3, dword ptr [rip + int_2408bc]
	lea rdi, [rbp - 80]
	vmovss xmm0, dword ptr [rip + world_map_data_2ca2b8]
	vmovss xmm1, dword ptr [rip + world_map_data_2ca2bc]
	vmovss xmm2, dword ptr [rip + world_map_data_2ca2c0]
	call set_entity_position
	mov dword ptr [rip + map_switch_state], 4
	jmp .L14f690
.L14f5e7:
	cmp dword ptr [rip + map_switch_state], 0
	jne .L14f698
	mov dword ptr [rip + map_switch_state], 3
	jmp .L14f698
.L14f603:
	vmovss xmm2, dword ptr [rip + world_map_data_2ca2c0]
	vmovsd xmm1, qword ptr [rip + world_map_data_2ca2b8]
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 208]
	lea rcx, [rbp - 144]
	vmovaps xmmword ptr [rsi + 16], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rcx], ymm0
	vmovsd qword ptr [rsi], xmm1
	vmovss dword ptr [rsi + 8], xmm2
	and dword ptr [rsi + 12], 0
	push 4
	pop rdx
	mov edi, NATIVE_SET_FOCUS_POS_AND_VEL
	vzeroupper
	call call_native_guarded
	vmovss xmm0, dword ptr [rip + world_map_data_2ca2b8]
	vmovss xmm1, dword ptr [rip + world_map_data_2ca2bc]
	vmovss xmm2, dword ptr [rip + world_map_data_2ca2c0]
	vmovss xmm3, dword ptr [rip + int_2408bc]
	lea rdi, [rbp - 80]
	call set_entity_position
	mov dword ptr [rip + map_switch_state], 2
	and dword ptr [rip + int_2ca218], 0
	and dword ptr [rip + int_2ca78c], 0
.L14f690:
	push 3
	pop rdi
	call play_ui_sound
.L14f698:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size switch_map_location, . - switch_map_location
.endif

// Records and switches a map file and the files it depends on.
.ifndef FROM_C_switch_map_file_family
	.section .text.switch_map_file_family,"ax",@progbits
	.globl switch_map_file_family
	.type switch_map_file_family,@function
switch_map_file_family:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, edx
	mov r12, rsi
	mov r15, rdi
	movsxd r14, edx
	xor r13d, r13d
	mov dword ptr [rbp - 52], ecx
	mov dword ptr [rbp - 48], edx
	sub eax, ecx
	cdqe
	mov qword ptr [rbp - 64], rax
.L14f810:
	mov r8d, dword ptr [rip + requested_map_file_count]
	cmp r13, r14
	jge .L14f8af
	cmp r8d, 64
	jae .L14f8af
	and dword ptr [rbp - 44], 0
	lea rsi, [rbp - 44]
	mov rdi, qword ptr [r12 + 8*r13]
	call get_map_file_state
	mov rdi, qword ptr [r12 + 8*r13]
	mov ebx, eax
	cmp rdi, qword ptr [r15]
	jne .L14f850
	test byte ptr [r15 + 31], 32
	sete al
	jmp .L14f857
.L14f850:
	cmp r13, qword ptr [rbp - 64]
	setge al
.L14f857:
	test ebx, ebx
	js .L14f89e
	cmp ebx, 1
	je .L14f89e
	cmp dword ptr [rbp - 44], 0
	je .L14f89e
	test al, al
	je .L14f8a6
	xor esi, esi
	test ebx, ebx
	je .L14f89e
.L14f870:
	call set_map_file_state
	mov ecx, dword ptr [rip + requested_map_file_count]
	mov rax, qword ptr [r12 + 8*r13]
	lea rdx, [rip + map_switch_state]
	lea esi, [rcx + 1]
	mov qword ptr [rdx + 8*rcx + 296], rax
	mov dword ptr [rip + requested_map_file_count], esi
	mov byte ptr [rcx + rdx + 1320], bl
.L14f89e:
	inc r13
	jmp .L14f810
.L14f8a6:
	push 3
	pop rsi
	test ebx, ebx
	je .L14f870
	jmp .L14f89e
.L14f8af:
	mov rsi, qword ptr [r15]
	mov edx, dword ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 52]
	lea rdi, [rip + aIplRawXFamDDep]
	xor eax, eax
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
	.size switch_map_file_family, . - switch_map_file_family
.endif

// Returns a status code from 1 to 6 for a world change entry.
.ifndef FROM_C_get_world_change_status
	.section .text.get_world_change_status,"ax",@progbits
	.globl get_world_change_status
	.type get_world_change_status,@function
get_world_change_status:
	movsxd rax, edi
	imul rcx, rax, 24
	lea rax, [rip + data_278410]
	cmp byte ptr [rcx + rax + 19], 0
	je .L14f8ed
	push 6
	pop rax
	ret
.L14f8ed:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	cmp dword ptr [rip + world_change_step_count], 0
	mov r15, rsi
	je .L14f919
	cmp dword ptr [rip + world_change_active_id], edi
	jne .L14f919
	push 5
	jmp .L14f9c5
.L14f919:
	add rax, rcx
	xor r8d, r8d
	lea r12, [rip + data_278120]
	movzx r14d, byte ptr [rax + 16]
	movzx edi, byte ptr [rax + 17]
	lea rax, [rip + data_2781c0]
	add rdi, r14
	lea r11, [rax + 4*r14]
	push -1
	pop r13
	xor ebx, ebx
	mov qword ptr [rbp - 56], rdi
.L14f947:
	cmp r14, rdi
	jae .L14f9b5
	cmp byte ptr [r14 + r12], 0
	mov eax, r13d
	jne .L14f976
	mov edi, dword ptr [r11]
	mov dword ptr [rbp - 44], ebx
	mov ebx, r8d
	mov qword ptr [rbp - 64], r11
	call get_object_state_flags
	mov r8d, ebx
	mov r11, qword ptr [rbp - 64]
	mov ebx, dword ptr [rbp - 44]
	mov rdi, qword ptr [rbp - 56]
.L14f976:
	mov ecx, eax
	and ecx, 2147483776
	cmp ecx, 128
	jne .L14f9a5
	test r15, r15
	sete cl
	test r8d, r8d
	setne dl
	or dl, cl
	jne .L14f9a2
	mov ecx, dword ptr [r11]
	mov dword ptr [r15], ecx
	push 1
	pop r8
	jmp .L14f9a5
.L14f9a2:
	inc r8d
.L14f9a5:
	not eax
	inc r14
	add r11, 4
	shr eax, 31
	or ebx, eax
	jmp .L14f947
.L14f9b5:
	test ebx, ebx
	je .L14f9c3
	cmp r8d, 1
	jle .L14f9d5
	push 4
	jmp .L14f9c5
.L14f9c3:
	push 1
.L14f9c5:
	pop rax
.L14f9c6:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14f9d5:
	push 3
	pop rax
	sbb eax, 0
	jmp .L14f9c6
	.size get_world_change_status, . - get_world_change_status
.endif

// Unsure: searches a game list for an entry and notes two flag kinds.
.ifndef FROM_C_find_world_change_target
	.section .text.find_world_change_target,"ax",@progbits
	.globl find_world_change_target
	.type find_world_change_target,@function
find_world_change_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov dword ptr [rbp - 64], edi
	mov rbx, rdx
	mov r15, rsi
	mov r14d, dword ptr [GAME_C754770]
	mov r12, qword ptr [GAME_C754778]
	mov byte ptr [rdx], 0
	mov rdi, r12
	call is_valid_pointer
	cmp r14d, 65537
	setb cl
	and cl, al
	cmp cl, 1
	jne .L14fa98
	mov qword ptr [rbp - 72], r15
	mov eax, r14d
	lea r15, [r12 + 24]
	xor ecx, ecx
	mov qword ptr [rbp - 80], rax
.L14fa35:
	cmp rcx, rax
	je .L14fa98
	xor r13d, r13d
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 56], r12
.L14fa45:
	cmp r13, 256
	je .L14fa7c
	cmp byte ptr [r12], 0
	js .L14fa5b
	mov r14, qword ptr [r15 + r13]
	jmp .L14fa5e
.L14fa5b:
	xor r14d, r14d
.L14fa5e:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L14fa73
	mov eax, dword ptr [rbp - 64]
	cmp dword ptr [r14 + 16], eax
	je .L14faa0
.L14fa73:
	inc r12
	add r13, 16
	jmp .L14fa45
.L14fa7c:
	mov r12, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 48]
	mov eax, 272
	add r15, rax
	add r12, rax
	mov rax, qword ptr [rbp - 80]
	inc rcx
	jmp .L14fa35
.L14fa98:
	xor r14d, r14d
	jmp .L14fb61
.L14faa0:
	vmovups xmm0, xmmword ptr [r14]
	mov rax, qword ptr [rbp - 72]
	vmovups xmmword ptr [rax], xmm0
	mov rdi, qword ptr [r14 + 128]
	mov qword ptr [rbp - 48], rdi
	call is_valid_pointer
	test eax, eax
	je .L14fb61
	movzx eax, word ptr [r14 + 136]
	cmp ax, 32
	push 32
	pop rcx
	cmovb ecx, eax
	movzx eax, cx
	xor ecx, ecx
	mov qword ptr [rbp - 56], rax
	push 1
	pop r15
.L14fae4:
	cmp rcx, qword ptr [rbp - 56]
	je .L14fb61
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 64], rcx
	mov r12, qword ptr [rax + 8*rcx]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L14fb13
	cmp qword ptr [r12], GAME_A50EE10
	jne .L14fb13
	mov r13, qword ptr [r12 + 24]
	jmp .L14fb16
.L14fb13:
	xor r13d, r13d
.L14fb16:
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L14fb58
	xor eax, eax
.L14fb24:
	mov ecx, dword ptr [r12 + 16]
	cmp rax, rcx
	jae .L14fb58
	cmp rax, 8
	jae .L14fb58
	mov ecx, dword ptr [r13 + 8*rax]
	cmp ecx, 803581780
	sete dl
	add dl, dl
	cmp ecx, 629037996
	movzx ecx, dl
	cmove ecx, r15d
	inc rax
	or byte ptr [rbx], cl
	jmp .L14fb24
.L14fb58:
	mov rcx, qword ptr [rbp - 64]
	inc rcx
	jmp .L14fae4
.L14fb61:
	mov rax, r14
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_world_change_target, . - find_world_change_target
.endif

// Arms the replay of a world change and keeps its callback.
.ifndef FROM_C_start_world_change_replay
	.section .text.start_world_change_replay,"ax",@progbits
	.globl start_world_change_replay
	.type start_world_change_replay,@function
start_world_change_replay:
	mov dword ptr [rip + world_change_step_count], 4
	and qword ptr [rip + long_2cab18], 0
	mov qword ptr [rip + world_change_definition], rdi
	mov eax, dword ptr [rip + world_change_active_id]
	mov dword ptr [rip + int_2cab28], eax
	inc dword ptr [rip + game_native_call_count]
	ret
	.size start_world_change_replay, . - start_world_change_replay
.endif

// Reads a value for the current key from a game hash map.
.ifndef FROM_C_get_world_state_value
	.section .text.get_world_state_value,"ax",@progbits
	.globl get_world_state_value
	.type get_world_state_value,@function
get_world_state_value:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call hash_change_key
	push 16
	pop rdx
	push 1
	pop rcx
	mov edi, GAME_C754BB8
	mov rsi, rax
	call find_in_game_hash_map
	test rax, rax
	je .L14fbc8
	mov rbx, qword ptr [rax + 8]
	jmp .L14fbca
.L14fbc8:
	xor ebx, ebx
.L14fbca:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L14fbda
	mov eax, dword ptr [rbx]
	jmp .L14fbdd
.L14fbda:
	push -1
	pop rax
.L14fbdd:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_world_state_value, . - get_world_state_value
.endif

// Applies or undoes one step of a world change and logs it.
.ifndef FROM_C_replay_world_change_step
	.section .text.replay_world_change_step,"ax",@progbits
	.globl replay_world_change_step
	.type replay_world_change_step,@function
replay_world_change_step:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	movsxd rax, edi
	lea rcx, [rip + world_change_step_count]
	mov r12d, esi
	mov ebx, edi
	movzx r14d, byte ptr [rcx + 8*rax + 60]
	mov r15d, dword ptr [rcx + 8*rax + 64]
	cmp r14d, 3
	je .L14fc51
	cmp r14d, 2
	je .L14fc3f
	cmp r14d, 1
	jne .L14fc6e
	mov rcx, qword ptr [rip + world_change_target_key_high]
	mov rdx, qword ptr [rip + world_change_target_key_low]
	and qword ptr [rsp], 0
	mov r8d, r12d
	push 3
	pop rsi
	mov edi, NATIVE_SET_UNLOCKED_FOR_GUID
	jmp .L14fc9b
.L14fc3f:
	and qword ptr [rsp], 0
	mov ecx, r12d
	push 2
	pop rsi
	mov edi, NATIVE_SET_DISCOVERED_CONTENT_LOCATION
	jmp .L14fc95
.L14fc51:
	mov edi, r15d
	call find_door_like_object
	test rax, rax
	je .L14fca3
	mov cl, byte ptr [rax + 18]
	cmp cl, r12b
	jne .L14fca3
	xor cl, 1
	mov byte ptr [rax + 18], cl
	jmp .L14fca3
.L14fc6e:
	test r12d, r12d
	mov eax, NATIVE_SET_STATE_FLAG_OF_CONTENT_LOCATION
	mov edi, NATIVE_CLEAR_STATE_FLAG_OF_CONTENT_LOCATION
	cmove rdi, rax
	xor eax, eax
	cmp r14d, 5
	sete al
	and qword ptr [rsp], 0
	lea rcx, [rax + 2*rax + 7]
	push 2
	pop rsi
.L14fc95:
	mov rdx, r15
	xor r8d, r8d
.L14fc9b:
	xor r9d, r9d
	call call_native_with_arguments
.L14fca3:
	mov esi, dword ptr [rip + int_2cab2c]
	test r12d, r12d
	lea rax, [rip + data_25186b]
	lea r9, [rip + data_252677]
	lea rdi, [rip + aMreplayXRowDKi]
	mov edx, ebx
	mov ecx, r14d
	mov r8, r15
	cmove r9, rax
	xor eax, eax
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
	.size replay_world_change_step, . - replay_world_change_step
.endif

// Checks whether one step of a world change is already in effect.
.ifndef FROM_C_is_change_step_applied
	.section .text.is_change_step_applied,"ax",@progbits
	.globl is_change_step_applied
	.type is_change_step_applied,@function
is_change_step_applied:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	movsxd r14, edi
	lea r15, [rip + world_change_step_count]
	xor eax, eax
	movzx ebx, byte ptr [r15 + 8*r14 + 60]
	mov ecx, ebx
	or ecx, 2
	cmp ecx, 3
	je .L14fd10
	mov edi, dword ptr [r15 + 8*r14 + 64]
	call get_object_state_flags
.L14fd10:
	cmp ebx, 3
	je .L14fd29
	cmp ebx, 1
	jne .L14fd46
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp is_change_key_registered
.L14fd29:
	mov edi, dword ptr [r15 + 8*r14 + 64]
	call find_door_like_object
	test rax, rax
	je .L14fd59
	mov rcx, rax
	xor eax, eax
	cmp byte ptr [rcx + 18], 0
	sete al
	jmp .L14fd71
.L14fd46:
	test eax, eax
	js .L14fd59
	cmp ebx, 5
	je .L14fd5d
	cmp ebx, 2
	jne .L14fd68
	and eax, 1
	jmp .L14fd71
.L14fd59:
	xor eax, eax
	jmp .L14fd71
.L14fd5d:
	xor ecx, ecx
	bt eax, 10
	setae cl
	jmp .L14fd6f
.L14fd68:
	xor ecx, ecx
	test al, al
	setns cl
.L14fd6f:
	mov eax, ecx
.L14fd71:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_change_step_applied, . - is_change_step_applied
.endif

// Returns the state flags stored for a key.
.ifndef FROM_C_get_object_state_flags
	.section .text.get_object_state_flags,"ax",@progbits
	.globl get_object_state_flags
	.type get_object_state_flags,@function
get_object_state_flags:
	push rbp
	mov rbp, rsp
	mov esi, edi
	mov edi, GAME_C759118
	mov edx, 208
	xor ecx, ecx
	call find_in_game_hash_map
	test rax, rax
	je .L14fda5
	mov rcx, rax
	mov eax, 2147483647
	and eax, dword ptr [rcx + 24]
	jmp .L14fda8
.L14fda5:
	push -1
	pop rax
.L14fda8:
	pop rbp
	ret
	.size get_object_state_flags, . - get_object_state_flags
.endif

// Checks whether the combined key is in a game map.
.ifndef FROM_C_is_change_key_registered
	.section .text.is_change_key_registered,"ax",@progbits
	.globl is_change_key_registered
	.type is_change_key_registered,@function
is_change_key_registered:
	push rbp
	mov rbp, rsp
	call hash_change_key
	push 8
	pop rdx
	push 1
	pop rcx
	mov edi, GAME_B424D90
	mov rsi, rax
	call find_in_game_hash_map
	xor ecx, ecx
	test rax, rax
	setne cl
	mov eax, ecx
	pop rbp
	ret
	.size is_change_key_registered, . - is_change_key_registered
.endif

// Appends a step kind and key to the list of up to twelve.
.ifndef FROM_C_add_world_change_step
	.section .text.add_world_change_step,"ax",@progbits
	.globl add_world_change_step
	.type add_world_change_step,@function
add_world_change_step:
	movzx eax, byte ptr [rip + world_change_step_total]
	cmp rax, 11
	ja .L14ff2f
	lea rcx, [rip + world_change_step_count]
	lea edx, [rax + 1]
	mov byte ptr [rcx + 8*rax + 60], dil
	mov byte ptr [rcx + 8*rax + 61], 0
	mov byte ptr [rip + world_change_step_total], dl
	mov dword ptr [rcx + 8*rax + 64], esi
.L14ff2f:
	ret
	.size add_world_change_step, . - add_world_change_step
.endif

// Hashes two 64-bit values into one key.
.ifndef FROM_C_hash_change_key
	.section .text.hash_change_key,"ax",@progbits
	.globl hash_change_key
	.type hash_change_key,@function
hash_change_key:
	mov rdx, qword ptr [rip + world_change_target_key_low]
	movabs rax, -8663945395140668459
	movabs rcx, -8601547726154366976
	mov r8, qword ptr [rip + world_change_target_key_high]
	movabs r10, 1817814447989719040
	movabs rdi, 5545529020109919103
	movabs r9, 5659660229084708864
	mov rsi, rdx
	imul rdx, rcx
	imul r9, r8
	imul rsi, rax
	shr rsi, 33
	or rsi, rdx
	imul r10, rsi
	imul rsi, rdi
	imul rdi, r8
	shr rdi, 31
	shr rsi, 37
	or rdi, r9
	or rsi, r10
	imul rax, rdi
	imul rdi, rcx
	lea rdx, [rsi + 4*rsi + 1390208809]
	movabs rcx, -49064778989728563
	shr rax, 33
	or rax, rdi
	add rax, rdx
	xor rdx, 16
	lea rax, [rax + 4*rax + 944331445]
	xor rax, 16
	add rdx, rax
	add rax, rdx
	mov qword ptr [rsp - 24], rdx
	movabs rdx, -4265267296055464877
	mov qword ptr [rsp - 16], rax
	xor eax, eax
.L14fff0:
	cmp rax, 2
	je .L15002b
	mov rsi, qword ptr [rsp + 8*rax - 24]
	mov rdi, rsi
	shr rdi, 33
	xor rdi, rsi
	imul rdi, rcx
	mov rsi, rdi
	shr rsi, 33
	xor rsi, rdi
	imul rsi, rdx
	mov rdi, rsi
	shr rdi, 33
	xor rdi, rsi
	mov qword ptr [rsp + 8*rax - 24], rdi
	inc rax
	jmp .L14fff0
.L15002b:
	mov rax, qword ptr [rsp - 16]
	add rax, qword ptr [rsp - 24]
	ret
	.size hash_change_key, . - hash_change_key
.endif

// Unsure: resolves a key to a checked game object.
.ifndef FROM_C_find_door_like_object
	.section .text.find_door_like_object,"ax",@progbits
	.globl find_door_like_object
	.type find_door_like_object,@function
find_door_like_object:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov esi, edi
	push 16
	pop rdx
	mov edi, GAME_B5424A0
	xor ecx, ecx
	xor ebx, ebx
	call find_in_game_hash_map
	test rax, rax
	je .L150059
	mov rbx, qword ptr [rax + 8]
.L150059:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L15006e
	mov r14, qword ptr [rbx + 344]
	jmp .L150071
.L15006e:
	xor r14d, r14d
.L150071:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L150092
	cmp qword ptr [r14], GAME_A55C690
	jne .L150092
	xor eax, eax
	cmp qword ptr [r14 + 32], rbx
	cmove rax, r14
	jmp .L150094
.L150092:
	xor eax, eax
.L150094:
	pop rbx
	pop r14
	pop rbp
	ret
	.size find_door_like_object, . - find_door_like_object
.endif

// Removes map icons no longer used and logs how many.
.ifndef FROM_C_sweep_leftover_blips
	.section .text.sweep_leftover_blips,"ax",@progbits
	.globl sweep_leftover_blips
	.type sweep_leftover_blips,@function
sweep_leftover_blips:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	mov edi, GAME_EB69488
	call read_game_global_pointer
	mov r15, rax
	xor esi, esi
	test rax, rax
	je .L156503
	mov r12d, dword ptr [r15 + 8]
	mov eax, dword ptr [r15 + 12]
	jmp .L156508
.L156503:
	xor eax, eax
	xor r12d, r12d
.L156508:
	vmovss xmm2, dword ptr [rip + int_240b04]
	mov r13d, eax
	xor ebx, ebx
.L156515:
	cmp r13d, 8191
	ja .L156601
	cmp rbx, r13
	jae .L156601
	mov rax, r12
	mov rcx, qword ptr [r15]
	imul rax, rbx
	test r14, r14
	je .L156569
	vmovss xmm1, dword ptr [rcx + rax + 212]
	vmovss xmm0, dword ptr [rcx + rax + 208]
	vsubss xmm1, xmm1, dword ptr [r14 + 4]
	vsubss xmm0, xmm0, dword ptr [r14]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	seta dl
	jmp .L15656b
.L156569:
	mov dl, 1
.L15656b:
	cmp byte ptr [rcx + rax + 330], 0
	je .L15657a
.L156575:
	inc rbx
	jmp .L156515
.L15657a:
	cmp dword ptr [rcx + rax + 256], 0
	je .L156575
	mov edi, dword ptr [rcx + rax + 320]
	mov r8d, edi
	shr r8d, 8
	cmp rbx, r8
	jne .L156575
	mov eax, dword ptr [rcx + rax + 136]
	cmp eax, 2592059583
	je .L1565bc
	test r14, r14
	setne cl
	cmp eax, 1050715200
	sete al
	and cl, dl
	and cl, al
	cmp cl, 1
	jne .L156575
.L1565bc:
	mov rax, qword ptr [rip + long_2ed508]
	mov cl, 1
	xor edx, edx
.L1565c7:
	cmp rdx, 79
	ja .L1565e0
	test cl, 1
	je .L1565e0
	cmp dword ptr [rax], edi
	setne cl
	inc rdx
	add rax, 40
	jmp .L1565c7
.L1565e0:
	test cl, 1
	je .L156575
	mov qword ptr [rbp - 48], rsi
	call is_blip_gone
	vmovss xmm2, dword ptr [rip + int_240b04]
	mov rsi, qword ptr [rbp - 48]
	add esi, eax
	jmp .L156575
.L156601:
	lea rdi, [rip + aSpBlipSweepDLe]
	xor eax, eax
	mov rbx, rsi
	call write_log_line
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sweep_leftover_blips, . - sweep_leftover_blips
.endif

// Unsure: queries a height at a point by native and returns -1 on failure.
.ifndef FROM_C_get_ground_height
	.section .text.get_ground_height,"ax",@progbits
	.globl get_ground_height
	.type get_ground_height,@function
get_ground_height:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	lea rax, [rbp - 32]
	lea rcx, [rbp - 8]
	and qword ptr [rsp], 0
	mov dword ptr [rax], edi
	mov dword ptr [rax + 4], esi
	mov dword ptr [rax + 8], edx
	and dword ptr [rax + 12], 0
	and qword ptr [rcx], 0
	push 2
	pop rsi
	mov edi, NATIVE_STAT_ID_GET_FLOAT
	mov rdx, rax
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test al, 1
	jne .L1840fb
	vmovss xmm0, dword ptr [rip + int_23ffc8]
	jmp .L184126
.L1840fb:
	vmovss xmm0, dword ptr [rbp - 8]
	vmovss xmm2, dword ptr [rip + int_23ffc8]
	vxorps xmm3, xmm3, xmm3
	vcmpltss xmm1, xmm0, dword ptr [rip + int_2408bc]
	vblendvps xmm1, xmm2, xmm0, xmm1
	vcmpless xmm0, xmm3, xmm0
	vblendvps xmm0, xmm2, xmm1, xmm0
.L184126:
	add rsp, 48
	pop rbp
	ret
	.size get_ground_height, . - get_ground_height
.endif

// Unsure: asks a native about a position and tests the returned type against known values.
.ifndef FROM_C_is_special_surface_at_point
	.section .text.is_special_surface_at_point,"ax",@progbits
	.globl is_special_surface_at_point
	.type is_special_surface_at_point,@function
is_special_surface_at_point:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	vmovups xmm0, xmmword ptr [rdi]
	lea rsi, [rbp - 32]
	lea rcx, [rbp - 64]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rcx], ymm0
	push 2
	pop rdx
	mov edi, NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH
	vzeroupper
	call call_native_with_result
	mov rbx, rax
	mov edi, ebx
	call get_player_info_byte
	cmp ebx, 1862763509
	sete cl
	dec al
	cmp al, 2
	setb al
	or al, cl
	movzx eax, al
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size is_special_surface_at_point, . - is_special_surface_at_point
.endif

// Reads the current waypoint or objective route and stores its points.
.ifndef FROM_C_collect_gps_route_points
	.section .text.collect_gps_route_points,"ax",@progbits
	.globl collect_gps_route_points
	.type collect_gps_route_points,@function
collect_gps_route_points:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	lea r14, [rbp - 64]
	mov rdi, r14
	call get_waypoint_position
	mov rcx, qword ptr [rip + current_vehicle_state]
	mov r15d, eax
	lea r13, [rbp - 56]
	mov ebx, r15d
	xor ebx, 1
	and dword ptr [rcx + 824], 0
	and dword ptr [rcx + 28], 0
.L1971f0:
	cmp ebx, 4
	je .L1972ef
	mov edi, NATIVE_GET_POINTS_COUNT_OF_ROUTE_IN_GPS_SLOT
	mov esi, ebx
	xor edx, edx
	xor ecx, ecx
	call call_route_native
	mov r12, rax
	add eax, 4294961295
	cmp eax, 4294961297
	jb .L197274
	lea edx, [r12 - 1]
	mov edi, NATIVE_GET_POINT_OF_ROUTE_IN_GPS_SLOT
	mov esi, ebx
	mov rcx, r13
	call call_route_native
	test al, 1
	je .L197274
	test r15d, r15d
	je .L19724c
	mov rdi, r13
	mov rsi, r14
	call get_flat_distance_squared
	vucomiss xmm0, dword ptr [rip + int_2407f4]
	ja .L197274
	jmp .L19727b
.L19724c:
	mov edi, NATIVE_HAS_ROUTE_IN_GPS_SLOT
	mov esi, ebx
	xor edx, edx
	xor ecx, ecx
	call call_route_native
	test al, 1
	je .L197274
	mov edi, NATIVE_GET_RENDER_ROUTE_IN_GPS_SLOT
	mov esi, ebx
	xor edx, edx
	xor ecx, ecx
	call call_route_native
	test al, 1
	jne .L19727f
.L197274:
	inc ebx
	jmp .L1971f0
.L19727b:
	push 1
	jmp .L197281
.L19727f:
	push 2
.L197281:
	pop r14
	mov edi, NATIVE_GET_ROUTE_LENGTH_IN_GPS_SLOT
	mov esi, ebx
	xor edx, edx
	xor ecx, ecx
	call call_route_native
	mov rcx, qword ptr [rip + current_vehicle_state]
	cmp r12d, 64
	mov dword ptr [rcx + 40], eax
	vmovsd xmm0, qword ptr [rbp - 56]
	vmovsd qword ptr [rcx + 44], xmm0
	mov dword ptr [rcx + 824], r14d
	push 64
	pop r14
	mov edx, dword ptr [rcx + 28]
	cmovb r14d, r12d
.L1972bd:
	cmp edx, r14d
	jge .L1972ef
	movsxd rax, edx
	mov edi, NATIVE_GET_POINT_OF_ROUTE_IN_GPS_SLOT
	mov esi, ebx
	imul rax, rax, 12
	lea rcx, [rcx + rax + 52]
	call call_route_native
	test al, 1
	je .L1972ef
	mov rcx, qword ptr [rip + current_vehicle_state]
	mov edx, dword ptr [rcx + 28]
	inc edx
	mov dword ptr [rcx + 28], edx
	jmp .L1972bd
.L1972ef:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size collect_gps_route_points, . - collect_gps_route_points
.endif

// Draws animated arrow markers along the stored route.
.ifndef FROM_C_draw_route_markers
	.section .text.draw_route_markers,"ax",@progbits
	.globl draw_route_markers
	.type draw_route_markers,@function
draw_route_markers:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 344
	xor eax, eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	lea rcx, [rip + data_2438b8]
	vmovss xmm1, dword ptr [rip + int_23fe10]
	mov rbx, qword ptr [rip + current_vehicle_state]
	sete al
	vmovss xmm0, dword ptr [rcx + 4*rax]
	xor eax, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x44,0xe1,0x15,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x0d,0xdd,0x15,0x00
.endif
	vmulss xmm0, xmm1, dword ptr [rip + int_240764]
	vcvttps2dq xmm0, xmm0
	vcvtdq2ps xmm4, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x25,0x13,0x94,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x25,0x54,0x94,0x0a,0x00
.endif
	vmovss dword ptr [rip + world_map_int_2f5488], xmm4
	cmp dword ptr [rbx + 824], 1
	jne .L1973a5
	vmovss xmm0, dword ptr [rbx + 40]
	vmovss xmm1, dword ptr [rip + int_23fd18]
	vmovss xmm2, dword ptr [rip + int_23fe10]
	vmovss xmm3, dword ptr [rip + int_23fd30]
	mov esi, dword ptr [rbx + 28]
	mov rdx, rdi
	lea rdi, [rbx + 52]
	lea rcx, [rbp - 384]
	push 12
	pop r8
	call sample_route_ahead
.L1973a5:
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	mov ecx, eax
	mov dword ptr [rbx + 820], eax
	xor r13d, r13d
	lea rbx, [rip + world_map_data_27e420]
	lea r14, [rbp - 72]
	lea r15, [rbp - 56]
	sar ecx, 31
	andn eax, ecx, eax
	imul r12, rax, 24
	vmovaps xmmword ptr [rbp - 96], xmm0
.L1973d9:
	cmp r12, r13
	je .L197491
	vmovss xmm0, dword ptr [rbp + r13 - 364]
	vmovss xmm2, dword ptr [rip + int_23fd30]
	mov rdi, r14
	mov rsi, r15
	mov rdx, rbx
	vaddss xmm1, xmm0, dword ptr [rip + int_24035c]
	vmulss xmm1, xmm1, dword ptr [rip + world_map_int_240218]
	vsubss xmm0, xmm2, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_23ff90]
	vmovss xmm2, dword ptr [rip + int_2405d8]
	vminss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vminss xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rbp + r13 - 384]
	vmulss xmm3, xmm0, dword ptr [rip + world_map_int_240320]
	vmovss xmm0, dword ptr [rip + int_23fca8]
	vmovsd qword ptr [rbp - 72], xmm1
	vmovss xmm1, dword ptr [rip + int_2407e0]
	vaddss xmm1, xmm1, dword ptr [rbp + r13 - 376]
	vmovss dword ptr [rbp - 64], xmm1
	vmovsd xmm1, qword ptr [rbp + r13 - 372]
	vxorps xmm1, xmm1, xmmword ptr [rbp - 96]
	vmovlps qword ptr [rbp - 56], xmm1
	and dword ptr [rbp - 48], 0
	vxorps xmm1, xmm1, xmm1
	call queue_route_arrow
	add r13, 24
	jmp .L1973d9
.L197491:
	add rsp, 344
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_route_markers, . - draw_route_markers
.endif

// Finds how far along the route polyline the point closest to a position is.
.ifndef FROM_C_get_distance_along_route
	.section .text.get_distance_along_route,"ax",@progbits
	.globl get_distance_along_route
	.type get_distance_along_route,@function
get_distance_along_route:
	vmovss xmm2, dword ptr [rip + int_240688]
	vmovss xmm0, dword ptr [rip + int_23ffc8]
	movsxd rax, esi
	add rdi, 16
	vxorps xmm1, xmm1, xmm1
	push 1
	pop rsi
	vmovss xmm3, dword ptr [rip + int_240918]
	vmovss xmm4, dword ptr [rip + int_23fd10]
	vxorps xmm5, xmm5, xmm5
.L19760c:
	cmp rsi, rax
	jge .L1976ba
	vmovss xmm8, dword ptr [rdi - 4]
	vmovss xmm7, dword ptr [rdi - 16]
	vmovss xmm6, dword ptr [rdi - 12]
	vmovss xmm11, dword ptr [rdx]
	vmovss xmm10, dword ptr [rdx + 4]
	vxorps xmm13, xmm13, xmm13
	vsubss xmm9, xmm8, xmm7
	vmovss xmm8, dword ptr [rdi]
	vsubss xmm8, xmm8, xmm6
	vmulss xmm12, xmm8, xmm8
	vfmadd231ss xmm12, xmm9, xmm9
	vucomiss xmm12, xmm3
	jbe .L197665
	vsubss xmm14, xmm10, xmm6
	vsubss xmm13, xmm11, xmm7
	vmulss xmm14, xmm8, xmm14
	vfmadd231ss xmm14, xmm9, xmm13
	vdivss xmm13, xmm14, xmm12
.L197665:
	vminss xmm14, xmm4, xmm13
	vcmpltss xmm13, xmm13, xmm1
	vsqrtss xmm12, xmm12, xmm12
	add rdi, 12
	inc rsi
	vandnps xmm13, xmm13, xmm14
	vfmadd213ss xmm8, xmm13, xmm6
	vfmadd213ss xmm9, xmm13, xmm7
	vsubss xmm6, xmm8, xmm10
	vsubss xmm7, xmm9, xmm11
	vmulss xmm6, xmm6, xmm6
	vfmadd231ss xmm6, xmm7, xmm7
	vfmadd213ss xmm13, xmm12, xmm5
	vaddss xmm5, xmm12, xmm5
	vcmpltss xmm7, xmm6, xmm2
	vminss xmm2, xmm6, xmm2
	vblendvps xmm0, xmm0, xmm13, xmm7
	jmp .L19760c
.L1976ba:
	vmovss dword ptr [rcx], xmm5
	ret
	.size get_distance_along_route, . - get_distance_along_route
.endif

// Produces evenly spaced points along the route ahead of the position.
.ifndef FROM_C_sample_route_ahead
	.section .text.sample_route_ahead,"ax",@progbits
	.globl sample_route_ahead
	.type sample_route_ahead,@function
sample_route_ahead:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov rbx, rcx
	lea rcx, [rbp - 56]
	vmovss dword ptr [rbp - 40], xmm4
	mov r15d, r8d
	vmovss dword ptr [rbp - 44], xmm3
	vmovss dword ptr [rbp - 52], xmm2
	vmovss dword ptr [rbp - 36], xmm1
	vmovss dword ptr [rbp - 48], xmm0
	mov r12d, esi
	mov r14, rdi
	call get_distance_along_route
	vxorps xmm1, xmm1, xmm1
	xor eax, eax
	vucomiss xmm1, xmm0
	ja .L197853
	vmovss xmm1, dword ptr [rbp - 48]
	vmaxss xmm2, xmm1, dword ptr [rbp - 56]
	vaddss xmm1, xmm0, dword ptr [rbp - 52]
	vucomiss xmm1, xmm2
	ja .L197853
	vmovss xmm4, dword ptr [rbp - 40]
	vxorps xmm3, xmm3, xmm3
	vucomiss xmm4, xmm3
	jae .L197751
	vmovss xmm12, dword ptr [rbp - 36]
	vsubss xmm1, xmm2, xmm1
	vdivss xmm1, xmm1, xmm12
	vcvttps2dq xmm1, xmm1
	vcvtdq2ps xmm1, xmm1
	vfnmadd213ss xmm1, xmm12, xmm2
	jmp .L19775a
.L197751:
	vmovss xmm12, dword ptr [rbp - 36]
	vaddss xmm1, xmm4, xmm1
.L19775a:
	vaddss xmm2, xmm0, dword ptr [rbp - 44]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmovss xmm4, dword ptr [rip + int_2403c8]
	mov ecx, r15d
	movsxd rdx, r12d
	lea rsi, [r14 + 12]
	xor edi, edi
	vxorps xmm5, xmm5, xmm5
	xor eax, eax
.L197781:
	mov r8, rdi
	inc rdi
	cmp rdi, rdx
	jge .L197853
	imul r8, r8, 12
	imul r9, rdi, 12
	vmovaps xmm6, xmm5
	cdqe
	vmovsd xmm7, qword ptr [r14 + r8]
	vmovsd xmm5, qword ptr [r14 + r9]
	imul r8, rax, 24
	add r8, rbx
	vsubps xmm8, xmm5, xmm7
	vmulps xmm5, xmm8, xmm8
	vmovshdup xmm5, xmm5
	vfmadd231ss xmm5, xmm8, xmm8
	vsqrtss xmm5, xmm5, xmm5
	vdivss xmm7, xmm3, xmm5
	vcmpltss xmm9, xmm4, xmm5
	vaddss xmm5, xmm6, xmm5
	vandps xmm7, xmm9, xmm7
	vbroadcastss xmm9, xmm7
	vmulps xmm8, xmm8, xmm9
.L1977e2:
	vucomiss xmm5, xmm1
	jb .L19784a
	vucomiss xmm2, xmm1
	jb .L19784a
	cmp rax, rcx
	jge .L19784a
	vsubss xmm9, xmm1, xmm6
	imul r9, rax, 24
	xor r10d, r10d
	vmulss xmm9, xmm9, xmm7
	add r9, rbx
.L197805:
	cmp r10, 3
	je .L19782d
	vmovss xmm10, dword ptr [rsi + 4*r10 - 12]
	vmovss xmm11, dword ptr [rsi + 4*r10]
	vsubss xmm11, xmm11, xmm10
	vfmadd213ss xmm11, xmm9, xmm10
	vmovss dword ptr [r8 + 4*r10], xmm11
	inc r10
	jmp .L197805
.L19782d:
	vsubss xmm9, xmm1, xmm0
	vmovlps qword ptr [r9 + 12], xmm8
	vaddss xmm1, xmm12, xmm1
	inc rax
	add r8, 24
	vmovss dword ptr [r9 + 20], xmm9
	jmp .L1977e2
.L19784a:
	add rsi, 12
	jmp .L197781
.L197853:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size sample_route_ahead, . - sample_route_ahead
.endif

// Adjusts route points at bends to make a smoother line.
.ifndef FROM_C_smooth_route_turns
	.section .text.smooth_route_turns,"ax",@progbits
	.globl smooth_route_turns
	.type smooth_route_turns,@function
smooth_route_turns:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 608
	mov r15, rdx
	movsxd r13, esi
	lea rbx, [rdi + 28]
	vxorps xmm3, xmm3, xmm3
	mov dword ptr [rsp + 128], esi
	mov qword ptr [rsp + 24], rdi
	push 1
	pop r14
.L197896:
	cmp r14, r13
	jge .L19793b
	vmovss xmm2, dword ptr [rbx]
	vmovss xmm0, dword ptr [rbx - 4]
	vsubss xmm2, xmm2, dword ptr [rbx - 24]
	vsubss xmm1, xmm0, dword ptr [rbx - 28]
	vmulss xmm0, xmm2, xmm2
	vfmadd231ss xmm0, xmm1, xmm1
	vucomiss xmm0, dword ptr [rip + int_2403c8]
	vmovaps xmm0, xmm3
	jbe .L1978de
	vmovaps xmm0, xmm2
	vmovss dword ptr [rsp + 32], xmm3
	call atan2_approx
	vmovss xmm3, dword ptr [rsp + 32]
.L1978de:
	vxorps xmm1, xmm1, xmm1
	cmp r14, 1
	je .L197921
	vsubss xmm1, xmm0, xmm3
	vucomiss xmm1, dword ptr [rip + int_240844]
	jbe .L197900
	vaddss xmm1, xmm1, dword ptr [rip + int_240700]
	jmp .L197917
.L197900:
	vaddss xmm2, xmm1, dword ptr [rip + int_23fc04]
	vcmpltss xmm3, xmm1, dword ptr [rip + int_240560]
	vblendvps xmm1, xmm1, xmm2, xmm3
.L197917:
	vaddss xmm1, xmm1, dword ptr [rsp + 4*r14 + 152]
.L197921:
	vmovss dword ptr [rsp + 4*r14 + 156], xmm1
	inc r14
	add rbx, 24
	vmovaps xmm3, xmm0
	jmp .L197896
.L19793b:
	mov rax, qword ptr [rsp + 24]
	vxorps xmm0, xmm0, xmm0
	add r13, -6
	mov qword ptr [rsp + 64], r15
	vmovaps xmmword ptr [rsp + 32], xmm0
	lea r14, [rax + 164]
	push -1
	pop rax
	push 6
	pop r15
	mov r8d, eax
	mov r12d, eax
.L197967:
	cmp r15, r13
	jge .L197a43
	vmovss xmm0, dword ptr [r14]
	test r12d, r12d
	jns .L19798c
	vmovss xmm1, dword ptr [rip + int_240664]
	vucomiss xmm1, xmm0
	jb .L197af1
.L19798c:
	vucomiss xmm0, dword ptr [rip + int_24035c]
	jb .L1979c5
	vmovss xmm0, dword ptr [rsp + 4*r15 + 180]
	mov rbx, r8
	vsubss xmm0, xmm0, dword ptr [rsp + 4*r15 + 136]
	vmovaps xmmword ptr [rsp + 48], xmm0
	call absolute_float_198274
	vucomiss xmm0, dword ptr [rip + world_map_int_240834]
	mov r8, rbx
	jae .L1979d5
.L1979c5:
	vxorps xmm0, xmm0, xmm0
	test r12d, r12d
	jns .L197a0a
	push -1
	pop rcx
	mov eax, ecx
	jmp .L197a2b
.L1979d5:
	vmovss dword ptr [rsp + 20], xmm0
	vmovaps xmm0, xmmword ptr [rsp + 32]
	test r12d, r12d
	cmovs r12d, r15d
	call absolute_float_198274
	vcmpltss xmm0, xmm0, dword ptr [rsp + 20]
	vmovaps xmm1, xmmword ptr [rsp + 32]
	mov eax, r15d
	mov ecx, r12d
	vblendvps xmm0, xmm1, xmmword ptr [rsp + 48], xmm0
	jmp .L197a2b
.L197a0a:
	movsxd rdx, r8d
	mov rcx, qword ptr [rsp + 24]
	imul rax, rdx, 24
	vmovss xmm1, dword ptr [rcx + rax + 20]
	vucomiss xmm1, dword ptr [rip + int_2403d0]
	push -1
	pop rcx
	mov eax, ecx
	jae .L197a6f
.L197a2b:
	inc r15
	add r14, 24
	mov r8d, eax
	mov r12d, ecx
	vmovaps xmmword ptr [rsp + 32], xmm0
	jmp .L197967
.L197a43:
	xor r14d, r14d
	test r12d, r12d
	js .L197dd4
	movsxd rdx, r8d
	mov rcx, qword ptr [rsp + 24]
	vmovss xmm0, dword ptr [rip + int_2403d0]
	imul rax, rdx, 24
	vucomiss xmm0, dword ptr [rcx + rax + 20]
	ja .L197dd4
.L197a6f:
	mov eax, r12d
	mov qword ptr [rsp + 80], rdx
	lea r15, [rsp + 4*rax + 180]
	mov qword ptr [rsp + 96], rax
	push -1
	pop r13
	mov ebx, r12d
	mov dword ptr [rsp + 48], 0
.L197a93:
	cmp r8d, ebx
	jl .L197af9
	vmovss xmm0, dword ptr [r15]
	mov r14, r8
	vsubss xmm0, xmm0, dword ptr [r15 - 44]
	call absolute_float_198274
	vmovss dword ptr [rsp + 20], xmm0
	vmovaps xmm0, xmmword ptr [rsp + 32]
	call absolute_float_198274
	vaddss xmm0, xmm0, dword ptr [rip + world_map_int_24043c]
	vmovss xmm1, dword ptr [rsp + 20]
	test r13d, r13d
	mov eax, r13d
	mov ecx, dword ptr [rsp + 48]
	mov r8, r14
	cmovs eax, ebx
	vucomiss xmm1, xmm0
	cmovae ecx, ebx
	cmovae r13d, eax
	add r15, 4
	inc ebx
	mov dword ptr [rsp + 48], ecx
	jmp .L197a93
.L197af1:
	xor r14d, r14d
	jmp .L197dd4
.L197af9:
	mov r9d, r8d
	sub r9d, r12d
	cmp r9d, 21
	jle .L197b0b
	add r12d, 6
	jmp .L197b1c
.L197b0b:
	add r13d, dword ptr [rsp + 48]
	push 2
	pop rcx
	mov eax, r13d
	cdq
	idiv ecx
	mov r12d, eax
.L197b1c:
	mov rcx, qword ptr [rsp + 80]
	mov eax, dword ptr [rsp + 128]
	lea r13d, [r8 + 1]
	mov r15, qword ptr [rsp + 64]
	mov rdi, qword ptr [rsp + 24]
	lea r10d, [r12 - 6]
	vmovss xmm0, dword ptr [rsp + 4*rcx + 180]
	mov rcx, qword ptr [rsp + 96]
	dec eax
	cmp r13d, eax
	cmovge r13d, eax
	add r8d, 6
	cmp r8d, eax
	vmovss xmm1, dword ptr [rsp + 4*rcx + 136]
	cmovge r8d, eax
	lea eax, [r12 - 1]
	xor ecx, ecx
.L197b6d:
	cmp rcx, 2
	je .L197be6
	test rcx, rcx
	mov edx, r13d
	mov esi, r8d
	cmove edx, r10d
	cmove esi, eax
	movsxd rdx, edx
	movsxd rsi, esi
	imul rdx, rdx, 24
	imul rsi, rsi, 24
	vmovsd xmm2, qword ptr [rdi + rsi]
	vmovsd xmm3, qword ptr [rdi + rdx]
	vsubps xmm2, xmm2, xmm3
	vmulps xmm3, xmm2, xmm2
	vmovshdup xmm3, xmm3
	vfmadd231ss xmm3, xmm2, xmm2
	vsqrtss xmm3, xmm3, xmm3
	vucomiss xmm3, dword ptr [rip + int_2403c8]
	vbroadcastss xmm3, xmm3
	vdivps xmm2, xmm2, xmm3
	seta dl
	vmovd xmm3, edx
	vpbroadcastb xmm3, xmm3
	vpslld xmm3, xmm3, 31
	vpsrad xmm3, xmm3, 31
	vpand xmm2, xmm3, xmm2
	vmovq qword ptr [rsp + 8*rcx + 112], xmm2
	inc rcx
	jmp .L197b6d
.L197be6:
	mov eax, r12d
	vsubss xmm0, xmm0, xmm1
	vmovsd xmm2, qword ptr [rsp + 112]
	vmovss xmm3, dword ptr [rsp + 116]
	vxorps xmm1, xmm1, xmm1
	mov dword ptr [rsp + 20], r10d
	imul rbx, rax, 24
	vucomiss xmm0, xmm1
	vmovss xmm5, dword ptr [rdi + rbx + 8]
	vmovsd xmm4, qword ptr [rdi + rbx]
	vmovss xmm6, dword ptr [rdi + rbx + 20]
	setbe r14b
	neg r14b
	or r14b, 1
	vmovaps xmmword ptr [rsp + 32], xmm2
	vmovss dword ptr [rsp + 48], xmm3
	cmp r9d, 21
	jle .L197c3c
	xor eax, eax
	jmp .L197c8b
.L197c3c:
	mov r12d, r9d
	vmovaps ymmword ptr [rsp + 128], ymm4
	vmovaps xmmword ptr [rsp + 64], xmm5
	vmovaps xmmword ptr [rsp + 80], xmm6
	vzeroupper
	call absolute_float_198274
	vucomiss xmm0, dword ptr [rip + world_map_int_240a54]
	vmovaps xmm6, xmmword ptr [rsp + 80]
	vmovaps xmm5, xmmword ptr [rsp + 64]
	vmovaps ymm4, ymmword ptr [rsp + 128]
	vmovss xmm3, dword ptr [rsp + 48]
	vmovaps xmm2, xmmword ptr [rsp + 32]
	mov r9d, r12d
	setae al
.L197c8b:
	imul rcx, qword ptr [rsp + 96], 24
	mov rdx, qword ptr [rsp + 24]
	vmovss xmm0, dword ptr [rip + int_23fc94]
	vbroadcastss xmm1, xmm4
	vinsertps xmm1, xmm1, xmm5, 32
	vucomiss xmm0, dword ptr [rdx + rcx + 20]
	vshufps xmm0, xmm4, xmm2, 1
	vshufps xmm0, xmm0, xmm2, 216
	vinsertf128 ymm0, ymm1, xmm0, 1
	vbroadcastss ymm1, xmm6
	vblendps ymm0, ymm0, ymm1, 128
	vblendps ymm0, ymm0, ymm4, 3
	setae byte ptr [r15 + 34]
	vmovups ymmword ptr [r15], ymm0
	mov byte ptr [r15 + 32], r14b
	mov byte ptr [r15 + 33], al
	mov byte ptr [r15 + 35], 0
	push 1
	pop r14
	cmp r9d, 21
	jg .L197dd4
	vmovss xmm0, dword ptr [rsp + 120]
	vmovss xmm1, dword ptr [rsp + 124]
	vmovaps xmmword ptr [rsp + 96], xmm0
	vmulss xmm0, xmm3, xmm0
	vmovss dword ptr [rsp + 128], xmm1
	vfmsub231ss xmm0, xmm2, xmm1
	vmovss dword ptr [rsp + 64], xmm0
	vzeroupper
	call absolute_float_198274
	vucomiss xmm0, dword ptr [rip + world_map_int_2403b0]
	jbe .L197dd4
	movsxd rcx, dword ptr [rsp + 20]
	movsxd rax, r13d
	mov rdx, qword ptr [rsp + 24]
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	imul rax, rax, 24
	vxorps xmm0, xmm0, xmmword ptr [rsp + 96]
	imul rcx, rcx, 24
	add rbx, rdx
	vmovss xmm2, dword ptr [rdx + rax + 4]
	vmovss xmm1, dword ptr [rdx + rax]
	vmovss xmm4, dword ptr [rdx + rcx + 4]
	vmovss xmm3, dword ptr [rdx + rcx]
	vsubss xmm2, xmm2, xmm4
	vsubss xmm1, xmm1, xmm3
	vmulss xmm0, xmm2, xmm0
	vmovss xmm2, dword ptr [rsp + 128]
	vfmadd213ss xmm2, xmm1, xmm0
	vdivss xmm0, xmm2, dword ptr [rsp + 64]
	vmovaps xmm2, xmmword ptr [rsp + 32]
	vfmadd213ss xmm2, xmm0, xmm3
	vmovss xmm3, dword ptr [rsp + 48]
	vfmadd213ss xmm3, xmm0, xmm4
	vsubss xmm1, xmm3, dword ptr [rbx + 4]
	vsubss xmm0, xmm2, dword ptr [rbx]
	vmovss xmm4, dword ptr [rip + int_240784]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm4, xmm1
	jbe .L197dd4
	vmovss dword ptr [r15 + 12], xmm2
	vmovss dword ptr [r15 + 16], xmm3
.L197dd4:
	mov eax, r14d
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size smooth_route_turns, . - smooth_route_turns
.endif

// Selects and orders the route markers to draw, at most a fixed count.
.ifndef FROM_C_build_route_marker_list
	.section .text.build_route_marker_list,"ax",@progbits
	.globl build_route_marker_list
	.type build_route_marker_list,@function
build_route_marker_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 840
	vmovss dword ptr [rbp - 76], xmm1
	vmovss dword ptr [rbp - 44], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_2406a8]
	vaddss xmm1, xmm1, dword ptr [rip + int_2401d4]
	vmovss xmm4, dword ptr [rip + int_2403c8]
	vmovss xmm5, dword ptr [rip + int_23fd10]
	vmovss xmm7, dword ptr [rip + int_240040]
	mov eax, esi
	mov r10, rdx
	movsxd r12, ecx
	xor ecx, ecx
	vxorps xmm6, xmm6, xmm6
	xor edx, edx
	sar eax, 31
	andn eax, eax, esi
	vmovss dword ptr [rbp - 72], xmm0
	vmovaps xmm0, xmm1
.L197e50:
	movsxd r11, edx
	cmp rcx, rax
	je .L197fae
	vmovss xmm10, dword ptr [rip + int_2408bc]
	vmovss xmm11, dword ptr [rip + int_24033c]
	mov rsi, rcx
	xor r9d, r9d
	shl rsi, 5
	add rsi, rdi
.L197e79:
	imul r8, r9, 24
	add r8, r10
.L197e80:
	inc r9
	cmp r9, r12
	jge .L197f63
	vmovss xmm1, dword ptr [r8 + 24]
	vmovss xmm14, dword ptr [r8]
	vmovss xmm13, dword ptr [r8 + 4]
	vmovss xmm8, dword ptr [rsi + 4]
	vxorps xmm2, xmm2, xmm2
	vsubss xmm9, xmm1, xmm14
	vmovss xmm1, dword ptr [r8 + 28]
	vsubss xmm15, xmm1, xmm13
	vmovss xmm1, dword ptr [rsi]
	vmulss xmm12, xmm15, xmm15
	vfmadd231ss xmm12, xmm9, xmm9
	vucomiss xmm12, xmm4
	jbe .L197ee2
	vsubss xmm3, xmm8, xmm13
	vsubss xmm2, xmm1, xmm14
	vmulss xmm3, xmm15, xmm3
	vfmadd231ss xmm3, xmm9, xmm2
	vdivss xmm2, xmm3, xmm12
.L197ee2:
	vminss xmm3, xmm5, xmm2
	vcmpltss xmm2, xmm2, xmm6
	vandnps xmm12, xmm2, xmm3
	vfmadd213ss xmm15, xmm12, xmm13
	vfmadd213ss xmm9, xmm12, xmm14
	vsubss xmm2, xmm15, xmm8
	vsubss xmm1, xmm9, xmm1
	vmulss xmm9, xmm2, xmm2
	vfmadd231ss xmm9, xmm1, xmm1
	vucomiss xmm11, xmm9
	jbe .L197f36
	vmovss xmm1, dword ptr [r8 + 8]
	vmovss xmm2, dword ptr [r8 + 32]
	vsubss xmm2, xmm2, xmm1
	vfmadd213ss xmm2, xmm12, xmm1
	vsubss xmm1, xmm2, dword ptr [rsi + 8]
	vmulss xmm1, xmm1, xmm1
	vucomiss xmm7, xmm1
	ja .L197f3f
.L197f36:
	add r8, 24
	jmp .L197e80
.L197f3f:
	vmovss xmm1, dword ptr [r8 + 20]
	vmovss xmm2, dword ptr [r8 + 44]
	vmovaps xmm11, xmm9
	vsubss xmm2, xmm2, xmm1
	vfmadd213ss xmm12, xmm2, xmm1
	vmovaps xmm10, xmm12
	jmp .L197e79
.L197f63:
	vucomiss xmm0, xmm10
	jb .L197fa6
	vucomiss xmm10, dword ptr [rbp - 72]
	jae .L197f8a
	vucomiss xmm10, dword ptr [rip + int_2400d4]
	jbe .L197fa6
	vmovss xmm1, dword ptr [rsi + 28]
	vucomiss xmm1, dword ptr [rip + int_240af0]
	jbe .L197fa6
.L197f8a:
	vmovups ymm1, ymmword ptr [rsi]
	mov rdx, r11
	inc r11d
	shl rdx, 5
	vmovups ymmword ptr [rdi + rdx], ymm1
	vmovss dword ptr [rdi + rdx + 24], xmm10
	mov edx, r11d
.L197fa6:
	inc rcx
	jmp .L197e50
.L197fae:
	vmovss xmm2, dword ptr [rbp - 44]
	lea rax, [r10 + 44]
	add r12, -2
	xor esi, esi
	movabs r13, 4294967296
	xor ebx, ebx
	mov qword ptr [rbp - 56], rdi
	mov qword ptr [rbp - 96], r10
	mov qword ptr [rbp - 104], rax
	xor eax, eax
.L197fd7:
	mov rcx, rsi
	movsxd rbx, ebx
	mov qword ptr [rbp - 112], rsi
	shl rcx, 5
	mov qword ptr [rbp - 88], rbx
	add rcx, rdi
	mov qword ptr [rbp - 64], rcx
	mov rcx, rbx
	shl rcx, 5
	lea r14, [rbp + rcx - 880]
.L197fff:
	cmp rbx, 23
	jg .L198189
	vmovss xmm0, dword ptr [rbp - 76]
	vucomiss xmm0, xmm2
	jae .L198033
	cmp rsi, r11
	jge .L198198
	mov rcx, qword ptr [rbp - 64]
	vmovss xmm0, dword ptr [rbp - 44]
	vucomiss xmm0, dword ptr [rcx + 24]
	jbe .L198198
	jmp .L198038
.L198033:
	cmp rsi, r11
	jge .L198053
.L198038:
	mov rcx, qword ptr [rbp - 64]
	vaddss xmm1, xmm2, dword ptr [rip + int_2401d4]
	vmovss xmm0, dword ptr [rcx + 24]
	vucomiss xmm1, xmm0
	ja .L19813f
.L198053:
	movsxd rcx, eax
	imul rdx, rcx, 24
	add rdx, qword ptr [rbp - 104]
	mov rdi, rcx
	dec rcx
	shl rdi, 32
.L198068:
	mov r15d, eax
	mov rsi, rdi
	inc rcx
	cmp rcx, r12
	jge .L198088
	vucomiss xmm2, dword ptr [rdx]
	lea eax, [r15 + 1]
	lea rdi, [rsi + r13]
	lea rdx, [rdx + 24]
	ja .L198068
.L198088:
	sar rsi, 32
	mov rcx, rbx
	vmovss dword ptr [rbp - 80], xmm2
	imul rax, rsi, 24
	shl rcx, 5
	lea rdi, [rbp + rcx - 880]
	xor ecx, ecx
	vsubss xmm0, xmm2, dword ptr [r10 + rax + 20]
	and qword ptr [rdi], 0
	and dword ptr [rdi + 8], 0
	vmovsd xmm1, qword ptr [r10 + rax + 12]
	movsxd rax, r15d
	imul rax, rax, 24
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	add rax, r10
	vmovsd qword ptr [rdi + 12], xmm1
	and dword ptr [rdi + 20], 0
	vmovss dword ptr [rdi + 24], xmm2
	and dword ptr [rdi + 28], 0
.L1980e0:
	cmp rcx, 3
	je .L198105
	vmovss xmm1, dword ptr [rax + 4*rcx]
	vmovss xmm2, dword ptr [rax + 4*rcx + 24]
	vsubss xmm2, xmm2, xmm1
	vfmadd213ss xmm2, xmm0, xmm1
	vmovss dword ptr [r14 + 4*rcx], xmm2
	inc rcx
	jmp .L1980e0
.L198105:
	inc rbx
	mov qword ptr [rbp - 72], rbx
	mov rbx, r11
	vzeroupper
	call fit_marker_to_ground
	vmovss xmm2, dword ptr [rbp - 80]
	mov r11, rbx
	mov rbx, qword ptr [rbp - 72]
	mov r10, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 112]
	add r14, 32
	mov eax, r15d
	vaddss xmm2, xmm2, dword ptr [rip + int_24033c]
	jmp .L197fff
.L19813f:
	vaddss xmm1, xmm2, dword ptr [rip + int_23fd6c]
	vucomiss xmm0, xmm1
	jae .L19815a
	vmovss xmm1, dword ptr [rbp - 44]
	vucomiss xmm1, xmm0
	ja .L198162
	jmp .L19817d
.L19815a:
	vaddss xmm2, xmm0, dword ptr [rip + int_24033c]
.L198162:
	mov rdi, qword ptr [rbp - 64]
	movsxd rcx, ebx
	inc rbx
	shl rcx, 5
	vmovups ymm0, ymmword ptr [rdi]
	vmovups ymmword ptr [rbp + rcx - 880], ymm0
.L19817d:
	mov rdi, qword ptr [rbp - 56]
	inc rsi
	jmp .L197fd7
.L198189:
	mov rax, qword ptr [rbp - 88]
	cmp rax, 25
	push 24
	pop rbx
	cmovge rbx, rax
.L198198:
	mov rdi, qword ptr [rbp - 56]
	mov edx, ebx
	lea rsi, [rbp - 880]
	shl rdx, 5
	vzeroupper
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x85,0x7e,0xe6,0xff
.else
	.byte 0x67,0xe8,0x4e,0x7a,0xe6,0xff
.endif
	mov eax, ebx
	add rsp, 840
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size build_route_marker_list, . - build_route_marker_list
.endif

// Sets a marker's height and slope from the ground below it.
.ifndef FROM_C_fit_marker_to_ground
	.section .text.fit_marker_to_ground,"ax",@progbits
	.globl fit_marker_to_ground
	.type fit_marker_to_ground,@function
fit_marker_to_ground:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea r14, [rbp - 32]
	mov rbx, rdi
	and qword ptr [r14], 0
	mov rsi, r14
	mov dword ptr [r14 + 8], 1065353216
	call probe_ground_height
	vaddss xmm0, xmm0, dword ptr [rip + int_2400cc]
	vxorps xmm1, xmm1, xmm1
	vmovss dword ptr [rbx + 8], xmm0
	vmovss xmm0, dword ptr [r14 + 8]
	vucomiss xmm0, dword ptr [rip + int_24099c]
	jbe .L198233
	vmovss xmm2, dword ptr [rbp - 28]
	vmovss xmm1, dword ptr [rbp - 32]
	vmulss xmm2, xmm2, dword ptr [rbx + 16]
	vfmadd231ss xmm2, xmm1, dword ptr [rbx + 12]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm1, xmm2, xmm1
	vdivss xmm1, xmm1, xmm0
.L198233:
	vmovss dword ptr [rbx + 20], xmm1
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size fit_marker_to_ground, . - fit_marker_to_ground
.endif

// Appends a colored arrow shape with alpha to the draw list.
.ifndef FROM_C_queue_route_arrow
	.section .text.queue_route_arrow,"ax",@progbits
	.globl queue_route_arrow
	.type queue_route_arrow,@function
queue_route_arrow:
	vmovss xmm4, dword ptr [rip + int_240858]
	vucomiss xmm4, xmm3
	jae .L198365
	mov rax, qword ptr [rip + route_arrow_buffer]
	mov ecx, dword ptr [rax]
	cmp rcx, 80
	ja .L198365
	lea r8d, [rcx + 1]
	imul rcx, rcx, 112
	vxorps xmm4, xmm4, xmm4
	mov dword ptr [rax], r8d
	lea rax, [rax + rcx + 16]
	xor ecx, ecx
	vmovups ymmword ptr [rax + 80], ymm4
	vmovups ymmword ptr [rax + 64], ymm4
	vmovups ymmword ptr [rax + 32], ymm4
	vmovups ymmword ptr [rax], ymm4
.L1982d4:
	cmp rcx, 3
	je .L1982fa
	vmovss xmm4, dword ptr [rdi + 4*rcx]
	vmovss dword ptr [rax + 4*rcx], xmm4
	vmovss xmm4, dword ptr [rsi + 4*rcx]
	vmovss dword ptr [rax + 4*rcx + 16], xmm4
	vmovss dword ptr [rax + 4*rcx + 48], xmm2
	inc rcx
	jmp .L1982d4
.L1982fa:
	vmovss dword ptr [rax + 32], xmm0
	movabs rcx, -4290772993
	vmulss xmm0, xmm3, dword ptr [rip + int_240660]
	vmovss dword ptr [rax + 36], xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	mov dword ptr [rax + 80], 207306805
	vbroadcastss xmm2, dword ptr [rip + int_240660]
	mov qword ptr [rax + 96], rcx
	vcvttss2si rsi, dword ptr [rdx + 4]
	vcvttss2si rcx, dword ptr [rdx]
	vcvttss2si rdx, dword ptr [rdx + 8]
	vcmpltss xmm1, xmm1, xmm3
	vblendvps xmm0, xmm0, xmm2, xmm1
	vcvttss2si rdi, xmm0
	shl esi, 8
	shl edx, 16
	or esi, ecx
	shl edi, 24
	or esi, edx
	or esi, edi
	mov dword ptr [rax + 84], esi
.L198365:
	vzeroupper
	ret
	.size queue_route_arrow, . - queue_route_arrow
.endif

// Makes the new marker values current and resets the blend counters.
.ifndef FROM_C_reset_route_marker_blend
	.section .text.reset_route_marker_blend,"ax",@progbits
	.globl reset_route_marker_blend
	.type reset_route_marker_blend,@function
reset_route_marker_blend:
	mov eax, dword ptr [rdi + 68]
	mov dword ptr [rdi + 32], eax
	movabs rax, 4294967296
	vmovups ymm0, ymmword ptr [rdi + 36]
	vmovups ymmword ptr [rdi], ymm0
	mov qword ptr [rdi + 108], rax
	mov byte ptr [rdi + 116], 0
	vzeroupper
	ret
	.size reset_route_marker_blend, . - reset_route_marker_blend
.endif

// Checks two markers are of the same kind and within 15 units.
.ifndef FROM_C_are_route_markers_close
	.section .text.are_route_markers_close,"ax",@progbits
	.globl are_route_markers_close
	.type are_route_markers_close,@function
are_route_markers_close:
	xor eax, eax
	mov cl, byte ptr [rdi + 32]
	cmp cl, byte ptr [rsi + 32]
	jne .L1983c4
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	vmovss xmm2, dword ptr [rip + int_24013c]
	xor eax, eax
	vsubss xmm1, xmm1, dword ptr [rsi + 4]
	vsubss xmm0, xmm0, dword ptr [rsi]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	seta al
.L1983c4:
	ret
	.size are_route_markers_close, . - are_route_markers_close
.endif

// Casts downward probes from rising heights to find the closest ground.
.ifndef FROM_C_probe_ground_height
	.section .text.probe_ground_height,"ax",@progbits
	.globl probe_ground_height
	.type probe_ground_height,@function
probe_ground_height:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	vmovss xmm0, dword ptr [rdi + 8]
	vmovss xmm1, dword ptr [rip + int_24033c]
	mov r14, rdi
	lea r13, [rbp - 52]
	lea rbx, [rbp - 80]
	lea r15, [rbp - 128]
	mov qword ptr [rbp - 88], rsi
	vmovss dword ptr [rbp - 48], xmm0
	vmovss xmm0, dword ptr [rip + int_240138]
	vmovss dword ptr [rbp - 44], xmm1
	push 4
	pop r12
.L19840c:
	vmovss xmm1, dword ptr [rip + int_24066c]
	vucomiss xmm1, xmm0
	jbe .L1984d0
	vmovss xmm1, dword ptr [rbp - 44]
	vucomiss xmm1, dword ptr [rip + int_23ff64]
	jbe .L1984d0
	vxorps xmm1, xmm1, xmm1
	and dword ptr [rbp - 52], 0
	vmovss dword ptr [rbp - 60], xmm0
	mov edi, NATIVE_GET_GROUND_Z_AND_NORMAL_FOR_3D_COORD
	mov rsi, r15
	mov edx, r12d
	vmovaps xmmword ptr [rbp - 80], xmm1
	vaddss xmm0, xmm0, dword ptr [r14 + 8]
	vmovsd xmm1, qword ptr [r14]
	vmovsd qword ptr [rbp - 128], xmm1
	vmovss dword ptr [rbp - 120], xmm0
	and dword ptr [rbp - 116], 0
	mov qword ptr [rbp - 112], r13
	mov qword ptr [rbp - 104], rbx
	call call_native_no_result_buffer
	test al, 1
	je .L1984be
	vmovss xmm0, dword ptr [rbp - 52]
	vmovss dword ptr [rbp - 56], xmm0
	vsubss xmm0, xmm0, dword ptr [r14 + 8]
	call absolute_float_198274
	vmovss xmm1, dword ptr [rbp - 44]
	vucomiss xmm1, xmm0
	jbe .L1984be
	vmovsd xmm1, qword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 88]
	vmovss xmm2, dword ptr [rbp - 56]
	vmovss dword ptr [rbp - 44], xmm0
	vmovsd qword ptr [rax], xmm1
	vmovss dword ptr [rbp - 48], xmm2
	vmovss xmm1, dword ptr [rbp - 72]
	vmovss dword ptr [rax + 8], xmm1
.L1984be:
	vmovss xmm0, dword ptr [rbp - 60]
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd78]
	jmp .L19840c
.L1984d0:
	vmovss xmm0, dword ptr [rbp - 48]
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size probe_ground_height, . - probe_ground_height
.endif

// Saves a float in an undo list and writes a new value.
.ifndef FROM_C_override_float_with_backup
	.section .text.override_float_with_backup,"ax",@progbits
	.globl override_float_with_backup
	.type override_float_with_backup,@function
override_float_with_backup:
	mov eax, dword ptr [rip + is_burnout_tuning_applied]
	cmp rax, 511
	ja .L1a989a
	mov rcx, qword ptr [rip + burnout_float_backup]
	mov rdx, rax
	inc eax
	shl rdx, 4
	mov qword ptr [rcx + rdx], rdi
	vmovss xmm1, dword ptr [rdi]
	mov dword ptr [rip + is_burnout_tuning_applied], eax
	vmovss dword ptr [rcx + rdx + 8], xmm1
	vmovss dword ptr [rdi], xmm0
.L1a989a:
	ret
	.size override_float_with_backup, . - override_float_with_backup
.endif

// Unsure: applies the distance override to each marked entry of a list.
.ifndef FROM_C_scale_all_entry_distances
	.section .text.scale_all_entry_distances,"ax",@progbits
	.globl scale_all_entry_distances
	.type scale_all_entry_distances,@function
scale_all_entry_distances:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
.L1a98a4:
	cmp qword ptr [rbx], GAME_A6CCDF0
	jne .L1a98bf
	mov esi, dword ptr [rbx + 40]
	lea rdi, [rbx + 8]
	call scale_entry_distances
	add rbx, 64
	jmp .L1a98a4
.L1a98bf:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size scale_all_entry_distances, . - scale_all_entry_distances
.endif

// Unsure: enlarges distance values of one entry, with factors by type hash.
.ifndef FROM_C_scale_entry_distances
	.section .text.scale_entry_distances,"ax",@progbits
	.globl scale_entry_distances
	.type scale_entry_distances,@function
scale_entry_distances:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	vmovss xmm0, dword ptr [rip + int_23fee0]
	mov rbx, qword ptr [rdi]
	and qword ptr [rbp - 64], 0
	mov r14d, esi
	vmovss dword ptr [rbp - 44], xmm0
	cmp esi, 2680448299
	je .L1a9937
	cmp r14d, 1834445965
	je .L1a9aba
	cmp r14d, 3709383922
	je .L1a9920
	cmp r14d, 3505353669
	jne .L1a992a
	vmovss xmm0, dword ptr [rip + int_2405f8]
	jmp .L1a9932
.L1a9920:
	vmovss xmm0, dword ptr [rip + int_2407dc]
	jmp .L1a9932
.L1a992a:
	vmovss xmm0, dword ptr [rip + int_23fd10]
.L1a9932:
	vmovss dword ptr [rbp - 44], xmm0
.L1a9937:
	movzx eax, word ptr [rdi + 8]
	vxorps xmm0, xmm0, xmm0
	xor r13d, r13d
	vmovss dword ptr [rbp - 52], xmm0
	mov qword ptr [rbp - 72], rax
	dec eax
	mov dword ptr [rbp - 56], eax
.L1a9950:
	cmp r13d, dword ptr [rbp - 72]
	je .L1a9aba
	mov rdi, rbx
	call is_valid_pointer
	vmovss xmm1, dword ptr [rip + int_23fd10]
	test eax, eax
	je .L1a9aba
	cmp r14d, 3505353669
	je .L1a99a4
	cmp r14d, 3887012396
	je .L1a99a4
	cmp r14d, 1690827813
	je .L1a99a4
	vmovss xmm2, dword ptr [rbx]
	vmovss xmm0, dword ptr [rip + int_23ff64]
	vucomiss xmm0, xmm2
	vmovss dword ptr [rbp - 48], xmm2
	jbe .L1a99b5
.L1a99a4:
	vmovss xmm0, dword ptr [rbx]
	vdivss xmm0, xmm0, dword ptr [rip + int_23fee0]
	vmovss dword ptr [rbp - 48], xmm0
.L1a99b5:
	test r13d, r13d
	je .L1a99ee
	vmovss xmm0, dword ptr [rbp - 48]
	mov rdi, rbx
	call override_float_with_backup
	vmovss xmm0, dword ptr [rbp - 48]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	lea rdi, [rbx + 4]
	vsubss xmm0, xmm0, dword ptr [rbp - 52]
	vdivss xmm0, xmm1, xmm0
	call override_float_with_backup
	vmovss xmm1, dword ptr [rip + int_23fd10]
.L1a99ee:
	vmovss xmm0, dword ptr [rbp - 44]
	vucomiss xmm0, xmm1
	jne .L1a99fb
	jnp .L1a9a1f
.L1a99fb:
	push 16
	pop r15
.L1a99ff:
	cmp r15, 28
	je .L1a9a1f
	vmovss xmm0, dword ptr [rbp - 44]
	lea rdi, [rbx + r15]
	vmulss xmm0, xmm0, dword ptr [rbx + r15]
	call override_float_with_backup
	add r15, 4
	jmp .L1a99ff
.L1a9a1f:
	test r13d, r13d
	setne al
	cmp r13d, dword ptr [rbp - 56]
	sete r12b
	and r12b, al
	push 16
	pop r15
.L1a9a34:
	cmp r15, 24
	je .L1a9aa4
	vmovss xmm0, dword ptr [rbx + r15]
	vmaxss xmm1, xmm0, dword ptr [rbp + r15 - 80]
	vmovss dword ptr [rbp + r15 - 80], xmm1
	test r12b, r12b
	je .L1a9a9e
	cmp r14d, 3887012396
	je .L1a9a6e
	cmp r14d, 1036484760
	je .L1a9a6e
	cmp r14d, 526652232
	jne .L1a9a9e
.L1a9a6e:
	vxorps xmm0, xmm0, xmm0
	cmp r14d, 3887012396
	je .L1a9a95
	vmulss xmm1, xmm1, dword ptr [rip + int_2407dc]
	vmovss xmm0, dword ptr [rip + world_map_int_240b44]
	vucomiss xmm0, xmm1
	jbe .L1a9a95
	vmovaps xmm0, xmm1
.L1a9a95:
	lea rdi, [rbx + r15]
	call override_float_with_backup
.L1a9a9e:
	add r15, 4
	jmp .L1a9a34
.L1a9aa4:
	vmovss xmm0, dword ptr [rbp - 48]
	inc r13d
	add rbx, 32
	vmovss dword ptr [rbp - 52], xmm0
	jmp .L1a9950
.L1a9aba:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size scale_entry_distances, . - scale_entry_distances
.endif

// Puts back the minimap values that were overridden.
.ifndef FROM_C_restore_minimap_values
	.section .text.restore_minimap_values,"ax",@progbits
	.globl restore_minimap_values
	.type restore_minimap_values,@function
restore_minimap_values:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rip + minimap_overridden_object]
	test rbx, rbx
	je .L20a3f1
	call find_minimap_data
	cmp rbx, rax
	je .L20a407
.L20a3f1:
	and qword ptr [rip + minimap_overridden_object], 0
	and dword ptr [rip + world_map_int_319c64], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L20a407:
	vmovss xmm0, dword ptr [rbx]
	vucomiss xmm0, dword ptr [rip + int_240a60]
	jne .L20a423
	jp .L20a423
	vmovss xmm0, dword ptr [rip + world_map_int_319c50]
	vmovss dword ptr [rbx], xmm0
.L20a423:
	vmovss xmm0, dword ptr [rip + world_map_int_319c64]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L20a437
	jnp .L20a3f1
.L20a437:
	vmovss xmm1, dword ptr [rbx + 648]
	vucomiss xmm1, dword ptr [rip + world_map_int_319c68]
	jne .L20a3f1
	jp .L20a3f1
	vmovss dword ptr [rbx + 648], xmm0
	jmp .L20a3f1
	.size restore_minimap_values, . - restore_minimap_values
.endif

// Searches the game's display list for the minimap by its size.
.ifndef FROM_C_find_minimap_hud_object
	.section .text.find_minimap_hud_object,"ax",@progbits
	.globl find_minimap_hud_object
	.type find_minimap_hud_object,@function
find_minimap_hud_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15, rdi
	lea r12, [rsi + 1408]
	lea r13, [rsi + 1360]
	lea rbx, [rsi + 1312]
	xor r14d, r14d
	mov qword ptr [rbp - 48], rsi
.L20a485:
	cmp r14d, 16
	je .L20a5aa
	mov rdi, r12
	call release_flash_value
	mov rdi, r13
	call release_flash_value
	mov rdi, rbx
	call release_flash_value
	mov rdi, r15
	movabs rsi, 627065229336
	mov edx, r14d
	mov rcx, rbx
	call get_flash_child_at
	test eax, eax
	je .L20a4e1
	mov rdi, r15
	mov rsi, rbx
	lea rdx, [rip + aNumchildren]
	call get_flash_number_member
	vucomisd xmm0, qword ptr [rip + long_2429a0]
	jne .L20a4e1
	jnp .L20a4e6
.L20a4e1:
	inc r14d
	jmp .L20a485
.L20a4e6:
	mov rdi, r15
	mov rsi, rbx
	push 3
	pop rdx
	mov rcx, r13
	call get_flash_child_at
	test eax, eax
	je .L20a4e1
	mov rdi, r15
	mov rsi, r13
	lea rdx, [rip + aNumchildren]
	call get_flash_number_member
	vmovsd xmm1, qword ptr [rip + long_243230]
	vucomisd xmm1, xmm0
	ja .L20a4e1
	mov rdi, r15
	mov rsi, r13
	push 1
	pop rdx
	mov rcx, r12
	call get_flash_child_at
	test eax, eax
	je .L20a4e1
	mov rdi, r15
	mov rsi, r12
	lea rdx, [rip + data_25497f]
	call get_flash_number_member
	mov rdi, r15
	mov rsi, r12
	lea rdx, [rip + data_24b5b3]
	vmovsd qword ptr [rbp - 56], xmm0
	call get_flash_number_member
	vmovsd xmm1, qword ptr [rbp - 56]
	vucomisd xmm1, qword ptr [rip + world_map_long_243300]
	jne .L20a576
	jp .L20a576
	vucomisd xmm0, qword ptr [rip + long_242d88]
	jne .L20a576
	jnp .L20a5b9
.L20a576:
	vucomisd xmm1, qword ptr [rip + world_map_long_243468]
	jne .L20a4e1
	jp .L20a4e1
	vucomisd xmm0, qword ptr [rip + world_map_long_242e30]
	jne .L20a4e1
	jp .L20a4e1
	mov ecx, 464
	mov edx, 834
	jmp .L20a5c3
.L20a5aa:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L20a5b9:
	mov ecx, 336
	mov edx, 604
.L20a5c3:
	mov rax, qword ptr [rbp - 48]
	lea rdi, [rip + aMinimapHudPath]
	mov esi, r14d
	mov dword ptr [rax + 1492], 1
	xor eax, eax
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
	.size find_minimap_hud_object, . - find_minimap_hud_object
.endif

// Returns the game's minimap structure if its marker matches.
.ifndef FROM_C_find_minimap_data
	.section .text.find_minimap_data,"ax",@progbits
	.globl find_minimap_data
	.type find_minimap_data,@function
find_minimap_data:
	push rbp
	mov rbp, rsp
	mov edi, GAME_B3AEF78
	call read_game_global_pointer
	cmp rax, GAME_B300000
	jb .L20a723
	mov ecx, dword ptr [rax + 280]
	cmp ecx, 2244253819
	jne .L20a723
	add rax, 536
	jmp .L20a725
.L20a723:
	xor eax, eax
.L20a725:
	pop rbp
	ret
	.size find_minimap_data, . - find_minimap_data
.endif

// Changes minimap zoom values while wanted and restores them afterwards.
.ifndef FROM_C_override_minimap_scale
	.section .text.override_minimap_scale,"ax",@progbits
	.globl override_minimap_scale
	.type override_minimap_scale,@function
override_minimap_scale:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov ebx, esi
	vmovss dword ptr [rbp - 20], xmm0
	mov r14, rdi
	call find_minimap_data
	test ebx, ebx
	sete cl
	test rax, rax
	sete dl
	or dl, cl
	mov rcx, qword ptr [rip + minimap_overridden_object]
	test rcx, rcx
	setne sil
	or sil, dl
	je .L20a9f6
.L20a9ac:
	test ebx, ebx
	setne al
	test rcx, rcx
	setne dl
	and dl, al
	cmp dl, 1
	jne .L20aab3
	cmp dword ptr [rip + world_map_int_319c74], 0
	mov rax, qword ptr [r14 + 72]
	je .L20ab64
.L20a9d3:
	vmovss xmm0, dword ptr [rax]
	vucomiss xmm0, dword ptr [rip + minimap_original_value]
	jne .L20ab84
	jp .L20ab84
	mov dword ptr [rax], 1056964608
	jmp .L20ab84
.L20a9f6:
	vmovss xmm0, dword ptr [rax]
	vaddss xmm1, xmm0, dword ptr [rip + world_map_int_23fe00]
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vandps xmm2, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_2403c8]
	vucomiss xmm1, xmm2
	jbe .L20ac1c
	mov rcx, qword ptr [r14 + 64]
	vmovss xmm2, dword ptr [rcx]
	vaddss xmm2, xmm2, dword ptr [rip + world_map_int_23fe00]
	vandps xmm0, xmm2, xmm0
	vucomiss xmm1, xmm0
	jbe .L20ac1c
	mov qword ptr [rip + minimap_overridden_object], rax
	vmovss xmm0, dword ptr [rax]
	vmovss dword ptr [rip + world_map_int_319c50], xmm0
	vmovss xmm0, dword ptr [rcx]
	vmovss dword ptr [rip + world_map_int_319c54], xmm0
	vmovss xmm0, dword ptr [rax + 648]
	vucomiss xmm0, dword ptr [rip + int_240138]
	jb .L20aa9e
	vmovss xmm1, dword ptr [rip + int_2401d4]
	vucomiss xmm1, xmm0
	jb .L20aa9e
	vmovss dword ptr [rip + world_map_int_319c64], xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_2406a0]
	vmovss dword ptr [rip + world_map_int_319c68], xmm0
	vmovss dword ptr [rax + 648], xmm0
.L20aa9e:
	mov edx, 981668463
	mov dword ptr [rax], edx
	mov dword ptr [rcx], edx
	mov rcx, qword ptr [rip + minimap_overridden_object]
	jmp .L20a9ac
.L20aab3:
	test ebx, ebx
	jne .L20ac1c
	vmovss xmm0, dword ptr [rip + world_map_int_319c6c]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L20aacf
	jnp .L20aae7
.L20aacf:
	mov rax, qword ptr [r14 + 88]
	vmovss xmm1, dword ptr [rax]
	vucomiss xmm1, dword ptr [rip + minimap_override_scale]
	jne .L20aae7
	jp .L20aae7
	vmovss dword ptr [rax], xmm0
.L20aae7:
	and dword ptr [rip + world_map_int_319c6c], 0
	test rcx, rcx
	je .L20ab2a
	mov rax, qword ptr [r14 + 64]
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovss xmm2, dword ptr [rip + int_240a60]
	vmovss xmm0, dword ptr [rax]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fe94]
	vandps xmm0, xmm0, xmm1
	vucomiss xmm2, xmm0
	jbe .L20ab2a
	vmovss xmm0, dword ptr [rip + world_map_int_319c54]
	vmovss dword ptr [rax], xmm0
.L20ab2a:
	call restore_minimap_values
	cmp dword ptr [rip + world_map_int_319c74], 0
	je .L20ab58
	mov rax, qword ptr [r14 + 72]
	vmovss xmm0, dword ptr [rax]
	vucomiss xmm0, dword ptr [rip + int_240138]
	jne .L20ab58
	jp .L20ab58
	vmovss xmm0, dword ptr [rip + minimap_original_value]
	vmovss dword ptr [rax], xmm0
.L20ab58:
	and dword ptr [rip + world_map_int_319c74], 0
	jmp .L20ac1c
.L20ab64:
	vmovss xmm0, dword ptr [rax]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L20ab84
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm0, dword ptr [rax]
	jae .L20ad4c
.L20ab84:
	mov rax, qword ptr [r14 + 96]
	vxorps xmm3, xmm3, xmm3
	vmovss xmm0, dword ptr [rax]
	mov rax, qword ptr [r14 + 88]
	vmovss xmm1, dword ptr [rax]
	vmovss xmm2, dword ptr [rip + world_map_int_319c6c]
	vucomiss xmm2, xmm3
	jne .L20abc8
	jp .L20abc8
	vucomiss xmm1, dword ptr [rip + world_map_int_2409ec]
	jne .L20abc8
	jp .L20abc8
	vmovss xmm2, dword ptr [rip + world_map_int_2409ec]
	mov dword ptr [rip + world_map_int_319c6c], 1111031808
	jmp .L20abd0
.L20abc8:
	vucomiss xmm2, xmm3
	jne .L20abd0
	jnp .L20ac1c
.L20abd0:
	vucomiss xmm1, xmm2
	jne .L20abd8
	jnp .L20abe4
.L20abd8:
	vucomiss xmm1, dword ptr [rip + minimap_override_scale]
	jne .L20ac1c
	jp .L20ac1c
.L20abe4:
	vucomiss xmm0, dword ptr [rip + int_2403e8]
	jbe .L20ac1c
	vmovss xmm2, dword ptr [rip + int_2403cc]
	vucomiss xmm2, xmm0
	jbe .L20ac1c
	vmovss xmm2, dword ptr [rip + int_23fc5c]
	vdivss xmm0, xmm2, xmm0
	vucomiss xmm1, xmm0
	vmovss dword ptr [rip + minimap_override_scale], xmm0
	jne .L20ac18
	jnp .L20ac1c
.L20ac18:
	vmovss dword ptr [rax], xmm0
.L20ac1c:
	mov rax, qword ptr [r14 + 56]
	vmovss xmm0, dword ptr [rax]
	vmovss xmm1, dword ptr [rip + world_map_long_319c5c]
	test ebx, ebx
	je .L20ac98
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm1, xmm2
	jne .L20ac98
	jp .L20ac98
	mov rcx, qword ptr [r14 + 48]
	vmovss xmm2, dword ptr [rcx]
	vucomiss xmm2, dword ptr [rip + int_23fd10]
	jne .L20ac98
	jp .L20ac98
	vmovss xmm2, dword ptr [rip + world_map_int_240028]
	vbroadcastss xmm3, dword ptr [rip + int_240984]
	vmovss xmm4, dword ptr [rip + int_240918]
	vfmadd132ss xmm2, xmm0, dword ptr [rbp - 20]
	vandps xmm2, xmm2, xmm3
	vucomiss xmm4, xmm2
	jbe .L20ac98
	vbroadcastss xmm1, dword ptr [rip + world_map_int_23fc8c]
	vinsertps xmm1, xmm1, xmm0, 16
	vmovlps qword ptr [rip + world_map_long_319c5c], xmm1
	vmovss xmm1, dword ptr [rip + world_map_int_23fc8c]
.L20ac98:
	test ebx, ebx
	je .L20ace0
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm1, xmm2
	jne .L20ace0
	jp .L20ace0
	vucomiss xmm0, dword ptr [rip + int_23ffdc]
	jb .L20ace0
	vmovss xmm2, dword ptr [rip + int_240034]
	vucomiss xmm2, xmm0
	jb .L20ace0
	mov rcx, qword ptr [r14 + 48]
	vmovss xmm2, dword ptr [rcx]
	vucomiss xmm2, dword ptr [rip + int_23fd10]
	jne .L20ace0
	jp .L20ace0
	vmovaps xmm1, xmm0
	vmovss dword ptr [rip + world_map_long_319c5c], xmm0
.L20ace0:
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm1, xmm2
	jne .L20acec
	jnp .L20ad37
.L20acec:
	vucomiss xmm0, xmm1
	jne .L20acf4
	jnp .L20ad17
.L20acf4:
	vsubss xmm2, xmm0, dword ptr [rip + world_map_data_319c60]
	vbroadcastss xmm3, dword ptr [rip + int_240984]
	vmovss xmm4, dword ptr [rip + int_240a60]
	vandps xmm2, xmm2, xmm3
	vucomiss xmm4, xmm2
	jbe .L20ad37
.L20ad17:
	vmulss xmm1, xmm1, dword ptr [rbp - 20]
	vucomiss xmm0, xmm1
	vmovss dword ptr [rip + world_map_data_319c60], xmm1
	jne .L20ad2c
	jnp .L20ad37
.L20ad2c:
	vmovss dword ptr [rax], xmm1
	mov rax, qword ptr [r14 + 80]
	mov byte ptr [rax], 1
.L20ad37:
	test ebx, ebx
	jne .L20ad43
	and qword ptr [rip + world_map_long_319c5c], 0
.L20ad43:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L20ad4c:
	vmovss xmm0, dword ptr [rax]
	vmovss dword ptr [rip + minimap_original_value], xmm0
	mov dword ptr [rip + world_map_int_319c74], 1
	jmp .L20a9d3
	.size override_minimap_scale, . - override_minimap_scale
.endif

// Adds or removes a sprite around the minimap and positions it.
.ifndef FROM_C_layer_minimap_mask
	.section .text.layer_minimap_mask,"ax",@progbits
	.globl layer_minimap_mask
	.type layer_minimap_mask,@function
layer_minimap_mask:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov r15, rsi
	mov r13, rdi
	lea rbx, [rsi + 1704]
	test rdx, rdx
	je .L20aeaa
	cmp dword ptr [r15 + 1804], 1
	mov r12, rdx
	jne .L20af32
.L20ad9f:
	lea rsi, [r15 + 1360]
	lea rdx, [rip + data_248a8d]
	mov rdi, r13
	call get_flash_number_member
	lea rdx, [rip + data_2476bd]
	mov rdi, r13
	lea rsi, [r15 + 1360]
	vmovapd xmmword ptr [rbp - 64], xmm0
	mov r14, r13
	call get_flash_number_member
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x0d,0xad,0x85,0x03,0x00
.else
	.byte 0xc5,0xfb,0x12,0x0d,0x96,0x85,0x03,0x00
.endif
	vmovsd xmm2, qword ptr [rip + world_map_long_242960]
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	vandpd xmm1, xmm0, xmm1
	vucomisd xmm2, xmm1
	vmovapd xmm1, xmmword ptr [rbp - 64]
	seta al
	xor r13d, r13d
	vmovd xmm2, eax
	vpbroadcastb xmm2, xmm2
	vunpcklpd xmm0, xmm1, xmm0
	vbroadcastss xmm1, dword ptr [rip + int_2402c8]
	vpslld xmm2, xmm2, 31
	vcvtpd2ps xmm0, xmm0
	vmulps xmm1, xmm0, xmm1
	vblendvps xmm0, xmm0, xmm1, xmm2
	vmovlps qword ptr [r15 + 1808], xmm0
	vmovsd xmm1, qword ptr [r12 + 28]
	vmovshdup xmm2, xmm1
	vmulss xmm2, xmm2, dword ptr [r12 + 4]
	vsubps xmm3, xmm3, xmm1
	vmovss dword ptr [r15 + 1816], xmm2
	vmovsd xmm2, qword ptr [r12 + 20]
	lea r12, [rbp - 160]
	vfmadd213ps xmm3, xmm0, xmm2
	vmovlhps xmm0, xmm3, xmm1
	vmovaps xmmword ptr [r12], xmm0
	push 5
	pop r15
.L20ae71:
	cmp r13, 32
	je .L20af2c
	vcvtss2sd xmm0, xmm15, dword ptr [r12]
	lea rax, [rip + pointer_23fb00]
	mov rdi, r14
	mov rsi, rbx
	mov ecx, r15d
	mov rdx, qword ptr [r13 + rax]
	vmovq r8, xmm0
	call set_flash_property
	add r13, 8
	add r12, 4
	jmp .L20ae71
.L20aeaa:
	vmovups ymm0, ymmword ptr [r15 + 1360]
	vmovups ymm1, ymmword ptr [r15 + 1376]
	lea rdi, [rbp - 112]
	vmovups ymmword ptr [rdi - 32], ymm1
	vmovups ymmword ptr [rdi - 48], ymm0
	vmovsd xmm0, qword ptr [rip + long_2439f0]
	vzeroupper
	call set_flash_number
	lea r12, [r15 + 1312]
	lea rdx, [rip + aAddchildat]
	lea rcx, [rbp - 160]
	push 2
	pop r8
	mov rdi, r13
	mov rsi, r12
	call invoke_flash_method
	test eax, eax
	je .L20afa7
	lea rdx, [rip + aRemovechild]
	push 1
	pop r14
	mov rdi, r13
	mov rsi, r12
	mov rcx, rbx
	mov r8d, r14d
	call invoke_flash_method
	and dword ptr [r15 + 1816], 0
	jmp .L20afaa
.L20af2c:
	push 1
	pop r14
	jmp .L20afaa
.L20af32:
	lea r14, [r15 + 1312]
	mov rdi, r14
	call is_flash_object_valid
	test eax, eax
	je .L20afa7
	lea rdx, [rip + aNumchildren]
	mov rdi, r13
	mov rsi, r14
	call get_flash_number_member
	vucomisd xmm0, qword ptr [rip + long_2429a0]
	jne .L20afa7
	jp .L20afa7
	lea rsi, [r15 + 1360]
	lea rdx, [rip + aScalex]
	mov rdi, r13
	call get_flash_number_member
	vucomisd xmm0, qword ptr [rip + long_243370]
	jne .L20afa7
	jp .L20afa7
	lea rdx, [rip + aScaley]
	mov rdi, r13
	lea rsi, [r15 + 1360]
	call get_flash_number_member
	vucomisd xmm0, qword ptr [rip + long_243370]
	jne .L20afa7
	jnp .L20afbc
.L20afa7:
	xor r14d, r14d
.L20afaa:
	mov eax, r14d
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L20afbc:
	mov eax, dword ptr [r15 + 1820]
	cmp eax, -1
	je .L20afa7
	cmp eax, 1
	je .L20b012
	or dword ptr [r15 + 1820], -1
	mov rdi, rbx
	call release_flash_value
	lea rdx, [rip + aFlashDisplaySp]
	mov eax, GAME_CODE_214F9B0
	mov rdi, r13
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	xor r14d, r14d
	call rax
	test al, al
	je .L20afaa
	lea r14, [r15 + 1312]
	mov dword ptr [r15 + 1820], 1
.L20b012:
	mov rdi, rbx
	call is_flash_object_valid
	test eax, eax
	je .L20afa7
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rdi, r13
	mov rsi, r14
	mov rcx, rbx
	call invoke_flash_method
	test eax, eax
	je .L20afa7
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rdi, r13
	mov rsi, rbx
	lea rcx, [r15 + 1360]
	call invoke_flash_method
	test eax, eax
	jne .L20ad9f
	lea rdx, [rip + aRemovechild]
	push 1
	pop r8
	mov rdi, r13
	mov rsi, r14
	mov rcx, rbx
	call invoke_flash_method
	jmp .L20afa7
	.size layer_minimap_mask, . - layer_minimap_mask
.endif
