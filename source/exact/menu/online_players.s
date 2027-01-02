// The exact code of menu/online_players.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Blends two received pose frames into one.
.ifndef FROM_C_blend_stored_pose_frames
	.section .text.blend_stored_pose_frames,"ax",@progbits
	.globl blend_stored_pose_frames
	.type blend_stored_pose_frames,@function
blend_stored_pose_frames:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	cmp dword ptr [rdx + 12], 0
	movsxd rax, dword ptr [rdx + 24]
	mov r14, rdi
	je .Lddeff
	movsxd rdi, dword ptr [rdx + 20]
	imul rdi, rdi, 1072
	lea r15, [rsi + rdi + 1680]
	mov edi, dword ptr [r15 + 12]
	cmp edi, dword ptr [rdx + 12]
	jne .Lddeff
	mov edi, dword ptr [r15 + 8]
	cmp edi, dword ptr [rdx + 4]
	jne .Lddeff
	cmp qword ptr [r15], rcx
	je .Lddf02
.Lddeff:
	xor r15d, r15d
.Lddf02:
	cmp dword ptr [rdx + 16], 0
	je .Lddf3a
	imul rax, rax, 1072
	lea r12, [rsi + rax + 1680]
	mov eax, dword ptr [r12 + 12]
	cmp eax, dword ptr [rdx + 16]
	jne .Lddf3a
	mov eax, dword ptr [r12 + 8]
	cmp eax, dword ptr [rdx + 4]
	jne .Lddf3a
	cmp qword ptr [r12], rcx
	jne .Lddf3a
	test r15, r15
	cmove r15, r12
	jmp .Lddf46
.Lddf3a:
	mov r12, r15
	test r15, r15
	je .Lde05c
.Lddf46:
	and dword ptr [r14 + 12], 0
	add r15, 16
	add r12, 16
	lea r13, [r14 + 1536]
	xor ebx, ebx
	mov qword ptr [rbp - 96], rdx
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 88], r14
.Lddf6b:
	cmp rbx, 75
	je .Lde057
	mov rdi, r15
	call decode_packed_quaternion
	mov rdi, r12
	vmovaps xmmword ptr [rbp - 80], xmm0
	call decode_packed_quaternion
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_240138]
	jae .Lddfb5
	mov byte ptr [r14 + rbx + 256], 0
	jmp .Lde043
.Lddfb5:
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_240138]
	setae byte ptr [r14 + rbx + 256]
	jb .Lde043
	mov r14, qword ptr [rbp - 96]
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vmovss xmm2, dword ptr [r14 + 28]
	call slerp_quaternions
	mov rdi, r15
	vmovaps xmmword ptr [r13 - 1200], xmm0
	call decode_packed_position
	vmovaps xmmword ptr [r13], xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov rdi, r12
	vbroadcastss xmm0, dword ptr [r14 + 28]
	mov r14, qword ptr [rbp - 88]
	vmovaps xmmword ptr [rbp - 80], xmm0
	call decode_packed_position
	vmovaps xmm1, xmmword ptr [rbp - 64]
	mov eax, dword ptr [rbp - 44]
	inc eax
	mov dword ptr [rbp - 44], eax
	vsubps xmm0, xmm0, xmm1
	vfmadd132ps xmm0, xmm1, xmmword ptr [rbp - 80]
	vmovaps xmmword ptr [r13], xmm0
	mov dword ptr [r14 + 12], eax
.Lde043:
	inc rbx
	add r15, 14
	add r12, 14
	add r13, 16
	jmp .Lddf6b
.Lde057:
	push 1
	pop rax
	jmp .Lde05e
.Lde05c:
	xor eax, eax
.Lde05e:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size blend_stored_pose_frames, . - blend_stored_pose_frames
.endif

// Turns four 16-bit numbers back into a rotation.
.ifndef FROM_C_decode_packed_quaternion
	.section .text.decode_packed_quaternion,"ax",@progbits
	.globl decode_packed_quaternion
	.type decode_packed_quaternion,@function
decode_packed_quaternion:
	vpmovsxwd xmm0, qword ptr [rdi]
	vcvtdq2ps xmm0, xmm0
	jmp normalize_vector4
	.size decode_packed_quaternion, . - decode_packed_quaternion
.endif

// Turns three 16-bit numbers back into a position.
.ifndef FROM_C_decode_packed_position
	.section .text.decode_packed_position,"ax",@progbits
	.globl decode_packed_position
	.type decode_packed_position,@function
decode_packed_position:
	movsx eax, word ptr [rdi + 8]
	vmovd xmm1, dword ptr [rdi + 10]
	vxorps xmm2, xmm2, xmm2
	vcvtsi2ss xmm0, xmm15, eax
	vpmovsxwd xmm1, xmm1
	vmovss xmm0, xmm2, xmm0
	vbroadcastss xmm2, dword ptr [rip + int_23fdb4]
	vcvtdq2ps xmm1, xmm1
	vshufps xmm0, xmm0, xmm1, 76
	vshufps xmm0, xmm0, xmm0, 120
	vmulps xmm0, xmm0, xmm2
	ret
	.size decode_packed_position, . - decode_packed_position
.endif

// Packs a ped's pose into a compact bit stream for other players.
.ifndef FROM_C_pack_ped_pose_message
	.section .text.pack_ped_pose_message,"ax",@progbits
	.globl pack_ped_pose_message
	.type pack_ped_pose_message,@function
pack_ped_pose_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov ecx, dword ptr [rdi + 2736]
	mov eax, dword ptr [rdi + 8]
	xor r14d, r14d
	mov r13d, edx
	mov rbx, rdi
	mov r8d, 0
	mov qword ptr [rbp - 56], rsi
	cmp cx, 129
	cmovae ecx, r14d
	test al, 33
	movzx r12d, cx
	push 83
	pop rcx
	mov r15d, 190
	cmove r15d, ecx
	je .Lde2ef
	and eax, 16
	je .Lde2ef
	movzx edi, byte ptr [rbx + 96]
	xor r8d, r8d
	mov r14d, 0
	cmp edi, 10
	ja .Lde2ef
	movzx esi, byte ptr [rbx + 97]
	call get_bone_bit_offset
	mov r14d, eax
	mov r8b, 1
.Lde2ef:
	add r14d, r15d
	mov esi, r12d
	xor eax, eax
.Lde2f7:
	cmp rsi, rax
	je .Lde313
	xor ecx, ecx
	cmp byte ptr [rbx + rax + 2740], 0
	setne cl
	inc rax
	lea r14d, [r14 + 8*rcx + 1]
	jmp .Lde2f7
.Lde313:
	test r12d, r12d
	push 24
	pop rax
	cmove eax, r12d
	lea rdi, [rip + data_265c90]
	add r14d, eax
	xor eax, eax
.Lde329:
	cmp rax, 75
	je .Lde355
	cmp byte ptr [rbx + rax + 256], 0
	je .Lde34b
	movzx ecx, byte ptr [rdi + 8*rax + 4]
	movzx edx, byte ptr [rdi + 8*rax + 5]
	add edx, ecx
	lea ecx, [rdx + 2*rdx + 2]
	jmp .Lde34d
.Lde34b:
	xor ecx, ecx
.Lde34d:
	add r14d, ecx
	inc rax
	jmp .Lde329
.Lde355:
	xor eax, eax
	cmp dword ptr [rbx + 12], 0
	je .Lde795
	add r14d, 7
	shr r14d, 3
	add r14d, 24
	cmp r14d, r13d
	ja .Lde795
	mov r13, qword ptr [rbp - 56]
	xor r15d, r15d
	test r12d, r12d
	mov qword ptr [rbp - 88], rsi
	mov edx, r14d
	mov dword ptr [rbp - 76], r12d
	mov dword ptr [rbp - 44], r8d
	setne r15b
	xor esi, esi
	xor r12d, r12d
	mov rdi, r13
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x5f,0x1c,0xf2,0xff
.else
	.byte 0x67,0xe8,0x3a,0x1a,0xf2,0xff
.endif
	movzx ecx, byte ptr [rbp - 44]
	mov byte ptr [r13], 6
	shl r15d, 3
	mov eax, dword ptr [rbx + 8]
	shl ecx, 4
	or ecx, r15d
	and eax, 39
	lea r15, [rbp - 72]
	or ecx, eax
	mov byte ptr [r13 + 1], cl
	lea ecx, [8*r14]
	mov eax, dword ptr [rbx + 24]
	mov dword ptr [r13 + 20], eax
	mov rax, qword ptr [rbx + 16]
	mov qword ptr [r13 + 12], rax
	mov qword ptr [r15], r13
	mov dword ptr [r15 + 8], 192
	mov dword ptr [r15 + 12], ecx
	vmovaps xmm0, xmmword ptr [rbx + 32]
	push 15
	pop rsi
	mov rdi, r15
	call write_compressed_quaternion
	push 12
	pop r13
.Lde3fe:
	cmp r12d, 3
	je .Lde428
	mov eax, r12d
	vmovss xmm0, dword ptr [rip + int_240804]
	mov rdi, r15
	mov esi, r13d
	and eax, 3
	vmulss xmm0, xmm0, dword ptr [rbx + 4*rax + 48]
	call write_quantized_float_bits
	inc r12d
	jmp .Lde3fe
.Lde428:
	test byte ptr [rbx + 8], 33
	je .Lde452
	vmovaps xmm0, xmmword ptr [rbx + 80]
	lea r15, [rbp - 72]
	push 15
	pop rsi
	mov rdi, r15
	call write_compressed_quaternion
	vmovaps xmm0, xmmword ptr [rbx + 64]
	push 20
	pop rsi
	mov rdi, r15
	call write_quantized_vector_bits
.Lde452:
	push 42
	pop r12
	xor r13d, r13d
.Lde459:
	cmp r13, 75
	je .Lde4c4
	cmp byte ptr [rbx + r13 + 256], 0
	je .Lde4bb
	mov ecx, r13d
	mov rdx, qword ptr [rbp - 56]
	mov al, 1
	lea r15, [rip + data_265c90]
	lea rdi, [rbp - 72]
	and cl, 7
	shl al, cl
	mov ecx, r13d
	shr ecx, 3
	or byte ptr [rdx + rcx + 2], al
	vmovaps xmm0, xmmword ptr [rbx + 8*r12]
	movzx esi, byte ptr [r15 + 8*r13 + 4]
	call write_compressed_quaternion
	movzx esi, byte ptr [r15 + 8*r13 + 5]
	test esi, esi
	je .Lde4bb
	vmovaps xmm0, xmmword ptr [rbx + 8*r12 + 1200]
	lea rdi, [rbp - 72]
	call write_quantized_vector_bits
.Lde4bb:
	inc r13
	add r12, 2
	jmp .Lde459
.Lde4c4:
	cmp byte ptr [rbp - 44], 0
	je .Lde6c4
	mov eax, dword ptr [rbx + 96]
	xor ecx, ecx
	lea r13, [rbp - 72]
	cmp al, 11
	cmovb ecx, eax
	movzx esi, cl
	push 4
	pop r15
	mov rdi, r13
	mov edx, r15d
	mov qword ptr [rbp - 56], rsi
	call write_bits
	movzx esi, byte ptr [rbx + 97]
	mov rdi, r13
	mov edx, r15d
	and esi, 15
	call write_bits
	vmovss xmm0, dword ptr [rbx + 100]
	push 10
	pop rsi
	mov rdi, r13
	call write_quantized_float_bits
	vmovss xmm0, dword ptr [rbx + 104]
	push 8
	pop r15
	mov rdi, r13
	mov esi, r15d
	call write_quantized_float_bits
	vmovss xmm0, dword ptr [rbx + 108]
	mov rdi, r13
	mov esi, r15d
	call write_quantized_float_bits
	vmovss xmm0, dword ptr [rbx + 112]
	vmovss xmm1, dword ptr [rip + int_23ffd4]
	vmovss xmm2, dword ptr [rip + int_240880]
	mov rdi, r13
	mov edx, r15d
	vminss xmm1, xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0xd8,0x1b,0x16,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x2f,0x1e,0x16,0x00
.endif
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm0, xmm0, xmm1
	vbroadcastss xmm1, dword ptr [rip + int_240138]
	vblendvps xmm0, xmm2, xmm1, xmm0
	vcvttss2si rsi, xmm0
	call write_bits
	push 29
	pop r12
.Lde586:
	test byte ptr [rbx + 97], 4
	je .Lde5ad
	lea rax, [r12 - 25]
	cmp rax, 7
	jae .Lde5ad
	vmovss xmm0, dword ptr [rbx + 4*r12]
	mov rdi, r13
	mov esi, r15d
	call write_quantized_float_bits
	inc r12
	jmp .Lde586
.Lde5ad:
	xor r13d, r13d
	lea r15, [rbp - 72]
	push 8
	pop r12
.Lde5b8:
	cmp qword ptr [rbp - 56], r13
	je .Lde682
	vmovss xmm0, dword ptr [rbx + 4*r13 + 128]
	vmovss xmm1, dword ptr [rip + int_23fc90]
	vbroadcastss xmm2, dword ptr [rip + int_24008c]
	vbroadcastss xmm4, dword ptr [rip + int_240138]
	vbroadcastss xmm3, dword ptr [rip + int_24022c]
	mov rdi, r15
	vminss xmm1, xmm1, xmm0
	vmulss xmm1, xmm1, dword ptr [rip + int_2409f8]
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23fe88]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm1, xmm0, xmm1
	vblendvps xmm1, xmm4, xmm3, xmm1
	vaddss xmm0, xmm0, xmm1
	vcvttss2si esi, xmm0
	push 16
	pop rdx
	call write_bits
	vmovss xmm0, dword ptr [rbx + 4*r13 + 168]
	vmovss xmm1, dword ptr [rip + int_24033c]
	vmovss xmm2, dword ptr [rip + online_players_int_240a8c]
	mov rdi, r15
	mov edx, r12d
	vminss xmm1, xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x99,0x0d,0x67,0x20,0x16,0x00
.else
	.byte 0xc4,0xe2,0x69,0x99,0x0d,0xba,0x22,0x16,0x00
.endif
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23fc0c]
	vbroadcastss xmm2, dword ptr [rip + online_players_int_240b18]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vcvttss2si esi, xmm0
	call write_bits
	inc r13
	jmp .Lde5b8
.Lde682:
	test byte ptr [rbx + 97], 8
	je .Lde6c4
	movzx esi, word ptr [rbx + 208]
	lea r15, [rbp - 72]
	push 16
	pop rdx
	mov rdi, r15
	call write_bits
	vmovaps xmm0, xmmword ptr [rbx + 240]
	push 15
	pop rsi
	mov rdi, r15
	call write_compressed_quaternion
	vmovaps xmm0, xmmword ptr [rbx + 224]
	push 20
	pop rsi
	mov rdi, r15
	call write_quantized_vector_bits
.Lde6c4:
	mov esi, dword ptr [rbp - 76]
	test esi, esi
	je .Lde6ec
	lea r15, [rbp - 72]
	push 8
	pop rdx
	mov rdi, r15
	call write_bits
	movzx esi, word ptr [rbx + 2738]
	push 16
	pop rdx
	mov rdi, r15
	call write_bits
.Lde6ec:
	xor r13d, r13d
	lea r15, [rbp - 72]
	push 1
	pop r12
.Lde6f7:
	mov rax, qword ptr [rbp - 88]
	cmp rax, r13
	je .Lde71f
	xor esi, esi
	cmp byte ptr [rbx + r13 + 2740], 0
	mov rdi, r15
	mov edx, r12d
	setne sil
	call write_bits
	inc r13
	jmp .Lde6f7
.Lde71f:
	xor r13d, r13d
	lea r15, [rbp - 72]
	push 8
	pop r12
.Lde72a:
	cmp rax, r13
	je .Lde792
	cmp byte ptr [rbx + r13 + 2740], 0
	je .Lde78d
	vmovss xmm0, dword ptr [rbx + 4*r13 + 2868]
	vmovss xmm1, dword ptr [rip + int_240814]
	vmovss xmm2, dword ptr [rip + int_23fd7c]
	mov rdi, r15
	mov edx, r12d
	vminss xmm1, xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x99,0x0d,0x99,0x22,0x16,0x00
.else
	.byte 0xc4,0xe2,0x69,0x99,0x0d,0xec,0x24,0x16,0x00
.endif
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23fec8]
	vbroadcastss xmm2, dword ptr [rip + online_players_int_240514]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vcvttss2si rsi, xmm0
	call write_bits
	mov rax, qword ptr [rbp - 88]
.Lde78d:
	inc r13
	jmp .Lde72a
.Lde792:
	mov eax, r14d
.Lde795:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size pack_ped_pose_message, . - pack_ped_pose_message
.endif

// Returns where a bone's data lies in the pose message.
.ifndef FROM_C_get_bone_bit_offset
	.section .text.get_bone_bit_offset,"ax",@progbits
	.globl get_bone_bit_offset
	.type get_bone_bit_offset,@function
get_bone_bit_offset:
	imul eax, edi, 24
	lea ecx, [rax + 66]
	add eax, 42
	test sil, 4
	cmovne eax, ecx
	shl esi, 28
	sar esi, 31
	and esi, 123
	add eax, esi
	ret
	.size get_bone_bit_offset, . - get_bone_bit_offset
.endif

// Writes a rotation as its three smallest parts into the bit stream.
.ifndef FROM_C_write_compressed_quaternion
	.section .text.write_compressed_quaternion,"ax",@progbits
	.globl write_compressed_quaternion
	.type write_compressed_quaternion,@function
write_compressed_quaternion:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 96
	mov ebx, esi
	mov r14, rdi
	push 1
	pop rax
	vbroadcastss xmm3, dword ptr [rip + int_240984]
	xor r15d, r15d
.Lde7e3:
	cmp eax, 4
	je .Lde81e
	mov ecx, eax
	vmovaps xmmword ptr [rbp - 64], xmm0
	and ecx, 3
	vmovss xmm1, dword ptr [rbp + 4*rcx - 64]
	mov ecx, r15d
	and ecx, 3
	vmovss xmm2, dword ptr [rbp + 4*rcx - 64]
	mov ecx, eax
	vandps xmm1, xmm1, xmm3
	vandps xmm2, xmm2, xmm3
	vucomiss xmm1, xmm2
	ja .Lde817
	mov ecx, r15d
.Lde817:
	inc eax
	mov r15d, ecx
	jmp .Lde7e3
.Lde81e:
	push 2
	pop rdx
	mov rdi, r14
	mov esi, r15d
	vmovaps xmmword ptr [rbp - 48], xmm0
	call write_bits
	vmovaps xmm2, xmmword ptr [rbp - 48]
	mov eax, r15d
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	xor r12d, r12d
	and eax, 3
	vmovaps xmmword ptr [rbp - 128], xmm2
	vmovss xmm0, dword ptr [rbp + 4*rax - 128]
	vmovaps xmmword ptr [rbp - 96], xmm1
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 80], xmm0
.Lde866:
	cmp r12d, 4
	je .Lde8ae
	cmp r15d, r12d
	je .Lde8a9
	mov eax, r12d
	vmovaps xmmword ptr [rbp - 112], xmm2
	mov rdi, r14
	mov esi, ebx
	and eax, 3
	vmovaps xmm2, xmmword ptr [rbp - 80]
	vmovss xmm0, dword ptr [rbp + 4*rax - 112]
	vxorps xmm1, xmm0, xmmword ptr [rbp - 96]
	vblendvps xmm0, xmm0, xmm1, xmm2
	vmulss xmm0, xmm0, dword ptr [rip + online_players_int_23fe40]
	call write_quantized_float_bits
	vmovaps xmm2, xmmword ptr [rbp - 48]
.Lde8a9:
	inc r12d
	jmp .Lde866
.Lde8ae:
	add rsp, 96
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size write_compressed_quaternion, . - write_compressed_quaternion
.endif

// Writes a value from -1 to 1 with a chosen number of bits.
.ifndef FROM_C_write_quantized_float_bits
	.section .text.write_quantized_float_bits,"ax",@progbits
	.globl write_quantized_float_bits
	.type write_quantized_float_bits,@function
write_quantized_float_bits:
	mov edx, esi
	lea eax, [rdx - 1]
	push -1
	pop rcx
	vmovss xmm2, dword ptr [rip + int_23fd10]
	shlx eax, ecx, eax
	vbroadcastss xmm3, dword ptr [rip + int_23ffc8]
	vbroadcastss xmm5, dword ptr [rip + int_24022c]
	vbroadcastss xmm4, dword ptr [rip + int_240138]
	not eax
	vcvtsi2ss xmm1, xmm15, eax
	vcvttss2si esi, xmm1
	vminss xmm2, xmm2, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vblendvps xmm0, xmm2, xmm3, xmm0
	vxorps xmm2, xmm2, xmm2
	vmulss xmm0, xmm0, xmm1
	vcmpltss xmm2, xmm0, xmm2
	vblendvps xmm2, xmm4, xmm5, xmm2
	vaddss xmm0, xmm0, xmm2
	vcvttss2si eax, xmm0
	add esi, eax
	.byte 0xe9,0x7f,0x00,0x00,0x00
	.size write_quantized_float_bits, . - write_quantized_float_bits
.endif

// Writes a scaled vector of three values into the bit stream.
.ifndef FROM_C_write_quantized_vector_bits
	.section .text.write_quantized_vector_bits,"ax",@progbits
	.globl write_quantized_vector_bits
	.type write_quantized_vector_bits,@function
write_quantized_vector_bits:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov ebx, esi
	mov r14, rdi
	xor eax, eax
	cmp esi, 14
	vmovaps xmmword ptr [rbp - 48], xmm0
	setae al
	lea ecx, [rbx - 1]
	push -1
	pop rdx
	shlx ecx, edx, ecx
	lea rdx, [rip + online_players_data_243dd0]
	xor r15d, r15d
	not ecx
	vcvtsi2ss xmm0, xmm15, ecx
	vmulss xmm0, xmm0, dword ptr [rdx + 4*rax]
	vmovss dword ptr [rbp - 28], xmm0
.Lde96e:
	cmp r15d, 3
	je .Lde99e
	vmovaps xmm0, xmmword ptr [rbp - 48]
	mov eax, r15d
	mov rdi, r14
	mov esi, ebx
	and eax, 3
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rbp + 4*rax - 64]
	vdivss xmm0, xmm0, dword ptr [rbp - 28]
	call write_quantized_float_bits
	inc r15d
	jmp .Lde96e
.Lde99e:
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size write_quantized_vector_bits, . - write_quantized_vector_bits
.endif

// Appends a number of bits to a bit stream.
.ifndef FROM_C_write_bits
	.section .text.write_bits,"ax",@progbits
	.globl write_bits
	.type write_bits,@function
write_bits:
	mov eax, dword ptr [rdi + 8]
	bzhi ecx, esi, edx
	mov r8d, dword ptr [rdi + 12]
	mov esi, eax
	shr eax, 3
	mov r10d, r8d
	and sil, 7
	mov r9d, eax
	shr r10d, 3
	shlx ecx, ecx, esi
	mov rsi, qword ptr [rdi]
	add r9d, 4
	cmp r9d, r10d
	ja .Lde9eb
	or dword ptr [rsi + rax], ecx
	jmp .Lde9f4
.Lde9de:
	or byte ptr [rsi + rax], cl
	shr ecx, 8
	inc rax
	mov r8d, dword ptr [rdi + 12]
.Lde9eb:
	shr r8d, 3
	cmp eax, r8d
	jb .Lde9de
.Lde9f4:
	add dword ptr [rdi + 8], edx
	ret
	.size write_bits, . - write_bits
.endif

// Finds the remote ped's slot and applies its received pose.
.ifndef FROM_C_apply_pose_for_remote_ped
	.section .text.apply_pose_for_remote_ped,"ax",@progbits
	.globl apply_pose_for_remote_ped
	.type apply_pose_for_remote_ped,@function
apply_pose_for_remote_ped:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, qword ptr [rip + camera_frame_data]
	xor eax, eax
	test rbx, rbx
	je .Ldea66
	mov r14d, dword ptr [rbp + 16]
	mov r10d, r9d
	mov r9, r8
	mov r8, rcx
	mov rcx, rdx
	mov rdx, rsi
	mov rsi, rdi
	add rbx, 392640
	push 18
	pop rdi
.Ldea2d:
	dec rdi
	je .Ldea66
	mov r11, qword ptr [rbx + 37264]
	add rbx, 37264
	cmp r11, rdx
	jne .Ldea2d
	mov rdi, rbx
	push r14
	push r10
	call apply_remote_pose_to_ped
	pop rcx
	pop rdx
	cmp r14d, 2
	jne .Ldea66
	mov ecx, dword ptr [GAME_EB99614]
	mov dword ptr [rbx + 37248], ecx
.Ldea66:
	pop rbx
	pop r14
	pop rbp
	ret
	.size apply_pose_for_remote_ped, . - apply_pose_for_remote_ped
.endif

// Blends a received body and face pose onto a remote player's ped.
.ifndef FROM_C_apply_remote_pose_to_ped
	.section .text.apply_remote_pose_to_ped,"ax",@progbits
	.globl apply_remote_pose_to_ped
	.type apply_remote_pose_to_ped,@function
apply_remote_pose_to_ped:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1320
	lea rbx, [rdi + 8]
	mov r15, rdi
	mov r12, r9
	mov r13, r8
	mov qword ptr [rbp - 48], rcx
	mov r14, rdx
	mov qword ptr [rbp - 64], rsi
	mov rdi, rbx
	call try_lock_spinlock
	test eax, eax
	je .Ldeb80
	mov qword ptr [rbp - 128], rbx
	push 1
	pop rbx
	cmp qword ptr [r15], r14
	jne .Ldf294
	vmovss xmm0, dword ptr [r15 + 24]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .Ldf294
	mov qword ptr [rbp - 120], r12
	mov r12d, dword ptr [r14 + 468]
	mov eax, dword ptr [GAME_EB99614]
	sub eax, dword ptr [r15 + 12]
	cmp eax, 8
	setb al
	cmp r12d, 4096
	setb cl
	and cl, al
	cmp cl, 1
	jne .Ldf294
	lea rdi, [r15 + 40]
	mov rsi, r14
	mov qword ptr [rbp - 88], r14
	call build_skeleton_bone_map
	test eax, eax
	je .Ldf294
	mov r14d, dword ptr [rbp + 16]
	test r14d, r14d
	je .Ldeb34
	mov rdi, r13
	mov esi, r12d
	call find_highest_vertex_index
	shl eax, 2
	cmp eax, r14d
	ja .Ldf294
.Ldeb34:
	mov eax, dword ptr [rbp + 24]
	mov r9, qword ptr [r13 - 32]
	xor r8d, r8d
	lea rdx, [r15 + 208]
	lea r11, [r15 - 104]
	mov ecx, 312
	test eax, eax
	mov rsi, r9
	mov eax, 208
	sete r8b
	xor rsi, r8
.Ldeb5f:
	cmp rax, 3327
	ja .Ldeb88
	mov rdi, qword ptr [r11 + 312]
	add r11, rcx
	test rdi, rdi
	je .Ldeb97
	add rax, rcx
	cmp rdi, rsi
	jne .Ldeb5f
	jmp .Ldeb97
.Ldeb80:
	push 1
	pop rbx
	jmp .Ldf29e
.Ldeb88:
	mov r11, rdx
	mov ecx, 3120
	xor eax, eax
	mov rdi, rdx
	rep stosb byte ptr es:[rdi], al
.Ldeb97:
	mov qword ptr [rbp - 56], r11
	cmp r9, r8
	je .Ldeba9
	cmp qword ptr [r11], rsi
	je .Ldee1e
.Ldeba9:
	inc dword ptr [rip + online_players_int_2cedc8]
	xor edx, edx
	xor eax, eax
	lea rdi, [rbp - 1360]
	mov ecx, 1028
	vxorps xmm0, xmm0, xmm0
	rep stosb byte ptr es:[rdi], al
	vmovups ymmword ptr [rbp - 202], ymm0
	vmovups ymmword ptr [rbp - 224], ymm0
	vmovups ymmword ptr [rbp - 256], ymm0
	vmovups ymmword ptr [rbp - 288], ymm0
	vmovups ymmword ptr [rbp - 320], ymm0
	push 1
	pop rax
.Ldebf0:
	cmp edx, 150
	je .Ldec51
	mov ecx, edx
	and ecx, -2
	movzx ecx, word ptr [r15 + rcx + 52]
	test cx, cx
	js .Ldec4d
	movzx ecx, cx
	xor edi, edi
	imul rcx, rcx, 10
	add rcx, r13
	test dl, 1
	sete dil
	movzx ecx, word ptr [rcx + 2*rdi]
	xor edi, edi
	and ecx, 32767
.Ldec27:
	cmp edi, 4
	jae .Ldec4d
	lea r8d, [rcx + rdi]
	add edi, 3
	mov r9d, r8d
	shr r8d, 7
	shr r9b, 2
	shlx r9d, eax, r9d
	or dword ptr [rbp + 4*r8 - 1360], r9d
	jmp .Ldec27
.Ldec4d:
	inc edx
	jmp .Ldebf0
.Ldec51:
	vpbroadcastw xmm0, word ptr [rip + online_players_short_24491c]
	xor eax, eax
.Ldec5c:
	cmp rax, r12
	je .Lded57
	imul rcx, rax, 10
	vmovd xmm1, dword ptr [r13 + rcx]
	vpand xmm1, xmm1, xmm0
	vpmovzxwd xmm1, xmm1
	vmovq qword ptr [rbp - 144], xmm1
	movzx ecx, word ptr [r13 + rcx + 4]
	and ecx, 32767
	mov dword ptr [rbp - 136], ecx
	xor ecx, ecx
.Ldec95:
	cmp rcx, 3
	je .Lded4f
	mov edx, dword ptr [rbp + 4*rcx - 144]
	mov edi, edx
	mov r8d, edx
	shr edi, 7
	shr r8b, 2
	shrx edi, dword ptr [rbp + 4*rdi - 1360], r8d
	lea r8d, [rdx + 3]
	mov r9d, r8d
	shr r8b, 2
	shr r9d, 7
	shrx r8d, dword ptr [rbp + 4*r9 - 1360], r8d
	or r8d, edi
	test r8b, 1
	jne .Ldece3
.Ldecde:
	inc rcx
	jmp .Ldec95
.Ldece3:
	xor edi, edi
	xor r8d, r8d
.Ldece8:
	cmp r8, 150
	je .Ldecde
	mov r9d, r8d
	and r9d, -2
	movsx r9, word ptr [r15 + r9 + 52]
	test r9, r9
	js .Lded46
	imul r9, r9, 10
	mov r10d, edi
	not r10d
	and r10d, 2
	add r9, r13
	movzx r9d, word ptr [r10 + r9]
	and r9d, 32767
	sub r9d, edx
	add r9d, 3
	cmp r9d, 6
	ja .Lded46
	mov r9b, byte ptr [rbp + r8 - 320]
	cmp r9b, 1
	ja .Lded46
	inc r9b
	mov byte ptr [rbp + r8 - 320], r9b
.Lded46:
	inc r8
	add rdi, 2
	jmp .Ldece8
.Lded4f:
	inc rax
	jmp .Ldec5c
.Lded57:
	mov r12d, dword ptr [rbp + 24]
	xor ecx, ecx
	lea rdx, [r11 + 158]
	lea rdi, [r11 + 8]
	xor r8d, r8d
	xor eax, eax
.Lded6d:
	cmp r8, 150
	je .Ldee10
	mov r9d, r8d
	and r9d, -2
	movsx r10, word ptr [r15 + r9 + 52]
	mov r9w, 65535
	test r10, r10
	js .Ldedde
	cmp byte ptr [rbp + r8 - 320], 1
	jne .Ldedde
	test r12d, r12d
	je .Ldedbb
	xor r11d, r11d
	test r8b, 1
	sete r11b
	imul rbx, r10, 10
	add rbx, r13
	cmp word ptr [rbx + 2*r11], 0
	js .Ldedde
.Ldedbb:
	xor r9d, r9d
	test r8b, 1
	sete r9b
	imul r10, r10, 10
	add r10, r13
	movzx r9d, word ptr [r10 + 2*r9]
	mov r10b, 1
	and r9d, 32767
	jmp .Ldede1
.Ldedde:
	xor r10d, r10d
.Ldede1:
	mov r11d, r8d
	mov ebx, r8d
	mov r14, rdx
	shr r11d
	and ebx, 1
	cmove r14, rdi
	xor ebx, 1
	test r10b, r10b
	mov word ptr [r14 + 2*r11], r9w
	mov r11, qword ptr [rbp - 56]
	cmovne ebx, ecx
	inc r8
	add eax, ebx
	jmp .Lded6d
.Ldee10:
	test r12d, r12d
	je .Ldee1b
	mov dword ptr [rip + online_players_int_2cedac], eax
.Ldee1b:
	mov qword ptr [r11], rsi
.Ldee1e:
	mov rax, qword ptr [rbp - 88]
	lea rdi, [r15 + 4240]
	lea rdx, [rbp - 1360]
	lea rcx, [rbp - 320]
	mov rsi, qword ptr [rax + 8]
	vzeroupper
	call compute_pose_root_transform
	mov rsi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 48]
	lea rbx, [r15 + 4576]
	xor r12d, r12d
.Ldee55:
	cmp r12, 75
	je .Ldefdb
	cmp byte ptr [r15 + r12 + 4496], 0
	je .Ldefcf
	lea rcx, [rbx + 1200]
	test r12, r12
	lea r8, [rbp - 320]
	movzx r14d, word ptr [rsi + 2*r12 + 8]
	mov rax, rbx
	lea rdi, [rbp - 1360]
	cmove rcx, r8
	cmove rax, rdi
	vmovaps xmm2, xmmword ptr [rcx]
	cmp r14, 65535
	je .Ldef1b
	movsx rcx, word ptr [r15 + 2*r12 + 52]
	test rcx, rcx
	js .Ldef1b
	vmovss xmm3, dword ptr [r15 + 24]
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovaps xmm1, xmmword ptr [rax]
	vucomiss xmm0, xmm3
	jbe .Ldef15
	lea rax, [r15 + 40]
	imul rsi, rcx, 80
	lea rdi, [rdx + 4*r14]
	vmovaps xmmword ptr [rbp - 80], xmm2
	vmovaps xmmword ptr [rbp - 160], xmm1
	vmovss dword ptr [rbp - 112], xmm3
	add rsi, qword ptr [rax]
	call fill_missing_vector_parts
	call normalize_vector4
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rbp - 112]
	call slerp_quaternions
	vmovaps xmm2, xmmword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 48]
	vmovaps xmm1, xmm0
.Ldef15:
	vmovups xmmword ptr [rdx + 4*r14], xmm1
.Ldef1b:
	movzx r14d, word ptr [rsi + 2*r12 + 158]
	cmp r14, 65535
	je .Ldefcf
	movsx rcx, word ptr [r15 + 2*r12 + 52]
	test rcx, rcx
	js .Ldefcf
	lea rax, [rip + data_265c90]
	cmp byte ptr [rax + 8*r12 + 5], 0
	jne .Ldef6e
	mov rdi, r15
	mov esi, r12d
	mov qword ptr [rbp - 80], rcx
	call get_bone_byte_offset
	mov rcx, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 48]
	vmovaps xmm2, xmm0
.Ldef6e:
	vmovss xmm1, dword ptr [r15 + 24]
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm0, xmm1
	jbe .Ldefc1
	lea rax, [r15 + 40]
	imul rcx, rcx, 80
	lea rdi, [rdx + 4*r14]
	vmovaps xmmword ptr [rbp - 80], xmm2
	vmovaps xmmword ptr [rbp - 112], xmm1
	mov rax, qword ptr [rax]
	lea rsi, [rax + rcx + 16]
	call fill_missing_vector_parts
	vmovaps xmm2, xmmword ptr [rbp - 80]
	vbroadcastss xmm1, dword ptr [rbp - 112]
	mov rsi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 48]
	vsubps xmm2, xmm2, xmm0
	vfmadd213ps xmm2, xmm1, xmm0
.Ldefc1:
	vextractps dword ptr [rdx + 4*r14 + 8], xmm2, 2
	vmovlps qword ptr [rdx + 4*r14], xmm2
.Ldefcf:
	inc r12
	add rbx, 16
	jmp .Ldee55
.Ldefdb:
	mov rbx, qword ptr [rbp - 64]
	mov r14d, dword ptr [rbp + 24]
	test rbx, rbx
	sete al
	cmp r14d, 1
	setne cl
	or cl, al
	jne .Ldf179
	mov rdi, rbx
	call get_skeleton_bone_data
	mov qword ptr [r15 + 4128], rax
	lea rsi, [rbp - 320]
	mov rdi, rax
	mov ecx, dword ptr [GAME_EB99614]
	mov dword ptr [r15 + 4136], ecx
	call find_face_pose_buffer
	test rax, rax
	je .Ldf25c
	cmp dword ptr [rip + remote_pose_part_mask], 0
	je .Ldf25c
	lea rdi, [r15 + 3328]
	mov rsi, rax
	call build_face_control_map
	mov rbx, qword ptr [rbx + 48]
	mov r12, qword ptr [rbx + 8]
	mov r14d, dword ptr [rbx + 56]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	sete al
	cmp r14d, 8193
	setae cl
	or cl, al
	jne .Ldf25c
	cmp word ptr [r15 + 6976], 0
	je .Ldf25c
	cmp byte ptr [r15 + 6980], 0
	je .Ldf25c
	movzx eax, word ptr [r15 + 6978]
	cmp ax, word ptr [r15 + 3338]
	jne .Ldf25c
	mov rcx, qword ptr [rbx + 48]
	cmp qword ptr [r15 + 4144], rcx
	jne .Ldf0be
	movzx eax, word ptr [r15 + 4152]
	jmp .Ldf12f
.Ldf0be:
	mov qword ptr [r15 + 4144], rcx
	movabs rax, 3309858606790648161
	xor ecx, ecx
	mov edx, r14d
	mov qword ptr [rbp - 1360], rax
.Ldf0db:
	cmp ecx, edx
	jae .Ldf0f8
	lea esi, [rcx + rdx]
	shr esi
	imul rdi, rsi, 12
	cmp qword ptr [r12 + rdi], rax
	jb .Ldf0f2
	mov edx, esi
	jmp .Ldf0db
.Ldf0f2:
	inc esi
	mov ecx, esi
	jmp .Ldf0db
.Ldf0f8:
	mov ax, 65535
	cmp ecx, r14d
	jae .Ldf127
	imul eax, ecx, 12
	lea rsi, [rbp - 1360]
	add r12, rax
	push 8
	pop rdx
	mov rdi, r12
	call memcmp
	test eax, eax
	mov ax, 65535
	jne .Ldf127
	movzx eax, word ptr [r12 + 10]
.Ldf127:
	mov word ptr [r15 + 4152], ax
.Ldf12f:
	mov ecx, dword ptr [rbx + 60]
	mov r14d, dword ptr [rbp + 24]
	movzx eax, ax
	shr ecx, 2
	cmp ecx, eax
	jbe .Ldf179
	mov rcx, qword ptr [rbp - 48]
	lea rbx, [rcx + 4*rax]
	vmovss xmm0, dword ptr [rbx]
	call is_finite_float
	lea rcx, [r15 + 7108]
	test eax, eax
	vmovss xmm1, dword ptr [r15 + 7108]
	cmovne rcx, rbx
	vmovss xmm0, dword ptr [rcx]
	vsubss xmm1, xmm1, xmm0
	vfmadd132ss xmm1, xmm0, dword ptr [r15 + 24]
	vmovss dword ptr [rbx], xmm1
.Ldf179:
	cmp r14d, 2
	jne .Ldf25c
	test dword ptr [rip + remote_pose_part_mask], 6
	je .Ldf25c
	mov rsi, qword ptr [rbp - 88]
	lea rdi, [r15 + 3328]
	mov rdx, r13
	call does_face_map_match
	test eax, eax
	je .Ldf251
	movzx ebx, word ptr [r15 + 6976]
	cmp bx, word ptr [r15 + 3336]
	jne .Ldf251
	movzx eax, word ptr [r15 + 6978]
	cmp ax, word ptr [r15 + 3338]
	jne .Ldf251
	mov rcx, qword ptr [rbp - 48]
	xor r14d, r14d
.Ldf1dd:
	cmp rbx, r14
	je .Ldf24b
	movzx r12d, word ptr [r15 + 2*r14 + 3340]
	vmovss xmm0, dword ptr [rcx + 4*r12]
	vmovss dword ptr [rbp - 64], xmm0
	call is_finite_float
	vxorps xmm0, xmm0, xmm0
	test eax, eax
	je .Ldf208
	vmovss xmm0, dword ptr [rbp - 64]
.Ldf208:
	cmp byte ptr [r15 + r14 + 3596], 0
	mov rcx, qword ptr [rbp - 48]
	je .Ldf246
	cmp byte ptr [r15 + r14 + 6980], 0
	je .Ldf22e
	vmovss xmm1, dword ptr [r15 + 4*r14 + 7108]
	jmp .Ldf236
.Ldf22e:
	vxorps xmm1, xmm1, xmm1
	test eax, eax
	je .Ldf246
.Ldf236:
	vsubss xmm1, xmm1, xmm0
	vfmadd132ss xmm1, xmm0, dword ptr [r15 + 24]
	vmovss dword ptr [rcx + 4*r12], xmm1
.Ldf246:
	inc r14
	jmp .Ldf1dd
.Ldf24b:
	inc dword ptr [rip + online_players_int_2cedc4]
.Ldf251:
	push 1
	pop rsi
	mov rdi, r15
	call blend_face_pose_values
.Ldf25c:
	mov eax, dword ptr [rbp + 24]
	lea rcx, [rip + input_event_counters]
	mov rdx, rax
	add eax, 5
	inc dword ptr [rcx + 4*rax]
	test edx, edx
	je .Ldf278
	push 1
	pop rbx
	jmp .Ldf294
.Ldf278:
	mov rsi, qword ptr [rbp - 120]
	add r15, 4160
	mov rdi, r15
	call track_posed_cloth_object
	cmp eax, 1
	push 2
	pop rbx
	sbb ebx, 0
.Ldf294:
	mov rax, qword ptr [rbp - 128]
	mov dword ptr [rax], 0
.Ldf29e:
	mov eax, ebx
	add rsp, 1320
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_remote_pose_to_ped, . - apply_remote_pose_to_ped
.endif

// Checks whether an entity is the body of another player.
.ifndef FROM_C_is_entity_remote_player_body
	.section .text.is_entity_remote_player_body,"ax",@progbits
	.globl is_entity_remote_player_body
	.type is_entity_remote_player_body,@function
is_entity_remote_player_body:
	mov rcx, qword ptr [rip + online_player_table]
	test rdi, rdi
	sete dl
	test rcx, rcx
	sete sil
	xor eax, eax
	or sil, dl
	jne .Le1a04
	mov rdx, rcx
	mov r8, -528
	add rdx, 16
	push 1
	pop rsi
	mov r9, -528
.Le19dd:
	add r9, 16
	je .Le1a04
	cmp byte ptr [rdx + 13], 0
	je .Le19ee
	cmp qword ptr [rdx], rdi
	je .Le1a02
.Le19ee:
	add rdx, 296
	cmp qword ptr [rcx + r8 + 11032], rdi
	mov r8, r9
	jne .Le19dd
.Le1a02:
	mov eax, esi
.Le1a04:
	ret
	.size is_entity_remote_player_body, . - is_entity_remote_player_body
.endif

// Unsure: checks whether an entity is among the items of a remote player.
.ifndef FROM_C_is_entity_in_remote_attachments
	.section .text.is_entity_in_remote_attachments,"ax",@progbits
	.globl is_entity_in_remote_attachments
	.type is_entity_in_remote_attachments,@function
is_entity_in_remote_attachments:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	mov rdi, qword ptr [rip + remote_attachment_table]
	mov r15d, 1256
	xor r13d, r13d
.Le1b1d:
	test rdi, rdi
	je .Le1b89
	cmp r13, 31
	ja .Le1b89
	imul r12, r13, 1640
	xor ebx, ebx
	mov qword ptr [rbp - 48], r15
.Le1b35:
	cmp byte ptr [rdi + r12], 0
	je .Le1b67
	cmp rbx, 4
	ja .Le1b67
	cmp byte ptr [rdi + r15 + 52], 2
	jne .Le1b5e
	add rdi, r15
	call get_entity_from_handle
	cmp rax, r14
	je .Le1b77
	mov rdi, qword ptr [rip + remote_attachment_table]
.Le1b5e:
	inc rbx
	add r15, 56
	jmp .Le1b35
.Le1b67:
	mov r15, qword ptr [rbp - 48]
	inc r13
	add r15, 1640
	jmp .Le1b1d
.Le1b77:
	push 1
	pop rax
.Le1b7a:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le1b89:
	xor eax, eax
	jmp .Le1b7a
	.size is_entity_in_remote_attachments, . - is_entity_in_remote_attachments
.endif

// Returns the remote slot number that owns an entity.
.ifndef FROM_C_find_entity_in_remote_slots
	.section .text.find_entity_in_remote_slots,"ax",@progbits
	.globl find_entity_in_remote_slots
	.type find_entity_in_remote_slots,@function
find_entity_in_remote_slots:
	push 1
	pop rcx
	xor eax, eax
	lea rdx, [rip + remote_entity_slots]
	xor esi, esi
.Le1cf2:
	cmp rsi, 3360
	je .Le1d26
	cmp byte ptr [rsi + rdx + 1416], 0
	je .Le1d19
	cmp qword ptr [rsi + rdx + 1344], rdi
	jne .Le1d19
	cmp byte ptr [rsi + rdx + 1616], 0
	je .Le1d24
.Le1d19:
	inc ecx
	add rsi, 280
	jmp .Le1cf2
.Le1d24:
	mov eax, ecx
.Le1d26:
	ret
	.size find_entity_in_remote_slots, . - find_entity_in_remote_slots
.endif

// Creates, dresses, animates and removes the bodies of other players.
.ifndef FROM_C_update_remote_player_bodies
	.section .text.update_remote_player_bodies,"ax",@progbits
	.globl update_remote_player_bodies
	.type update_remote_player_bodies,@function
update_remote_player_bodies:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1320
	mov r15, qword ptr [rip + online_player_table]
	test r15, r15
	je .L115db0
	mov rax, qword ptr [rdi + 8]
	lea r14, [r15 + 11016]
	mov qword ptr [rbp - 96], rdi
	mov qword ptr [rbp - 48], rax
	mov rax, qword ptr [rdi + 24]
	mov qword ptr [r15 + 12816], rax
	inc dword ptr [rip + online_update_counter]
	and dword ptr [r15 + 12808], 0
	push 16
	pop r12
	mov rax, qword ptr [rip + remote_interpolation_data]
	xor r13d, r13d
	mov qword ptr [rbp - 88], rax
.L11185c:
	mov rax, qword ptr [rbp - 96]
	mov rbx, qword ptr [rax + 152]
	test rbx, rbx
	je .L111aaa
	cmp r13, 32
	jae .L111aaa
	mov al, byte ptr [rbx + r12]
	test al, al
	je .L111a9b
	cmp byte ptr [rbx + r12 + 1], 0
	je .L111a9b
	mov rcx, qword ptr [rbp - 96]
	cmp al, byte ptr [rcx + 53]
	je .L111a9b
	vcvtpd2ps xmm0, xmmword ptr [rbx + r12 + 40]
	vmovsd xmm1, qword ptr [rbx + r12 + 56]
	vmovsd qword ptr [rbp - 208], xmm1
	vmovapd xmmword ptr [rbp - 64], xmm0
	vzeroupper
	call is_finite_float_118b6f
	test eax, eax
	je .L111a9b
	vmovshdup xmm0, xmmword ptr [rbp - 64]
	call is_finite_float_118b6f
	test eax, eax
	je .L111a9b
	vcvtsd2ss xmm0, xmm15, qword ptr [rbp - 208]
	vmovss dword ptr [rbp - 208], xmm0
	call is_finite_float_118b6f
	test eax, eax
	je .L111a9b
	vmovss xmm0, dword ptr [rbx + r12 + 36]
	call is_finite_float_118b6f
	test eax, eax
	je .L111a9b
	mov eax, dword ptr [r15 + 12808]
	vxorpd xmm0, xmm0, xmm0
	imul rdx, rax, 56
	lea ecx, [rax + 1]
	mov dword ptr [r15 + 12808], ecx
	vmovupd ymmword ptr [r14 + rdx + 24], ymm0
	vmovupd ymmword ptr [r14 + rdx], ymm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	mov sil, byte ptr [rbx + r12 + 1]
	mov al, byte ptr [rbx + r12]
	cmp sil, 4
	mov byte ptr [r14 + rdx], al
	mov byte ptr [r14 + rdx + 9], r13b
	sete byte ptr [r14 + rdx + 1]
	vmovlps qword ptr [r14 + rdx + 20], xmm0
	vmovss xmm0, dword ptr [rbp - 208]
	vmovss dword ptr [r14 + rdx + 28], xmm0
	vmovss xmm0, dword ptr [rbx + r12 + 36]
	vmovss dword ptr [r14 + rdx + 32], xmm0
	movzx ecx, byte ptr [rbx + r12 + 10]
	mov edi, ecx
	cmp cl, 3
	push 3
	pop r8
	vmovss xmm0, dword ptr [rip + int_23fd10]
	cmovae ecx, r8d
	test dil, dil
	je .L11199f
	movsx ecx, cl
	vcvtsi2ss xmm0, xmm15, ecx
.L11199f:
	lea rcx, [r14 + rdx]
	vmovss dword ptr [r14 + rdx + 36], xmm0
	cmp sil, 4
	je .L1119c1
	mov edx, dword ptr [rbx + r12 + 72]
	mov dword ptr [rcx + 48], edx
	mov rdx, qword ptr [rbx + r12 + 64]
	mov qword ptr [rcx + 40], rdx
.L1119c1:
	movzx edx, word ptr [rbx + r12 + 8]
	mov esi, edx
	shr sil, 4
	and sil, 1
	mov byte ptr [rcx + 2], sil
	mov rsi, qword ptr [rbx + r12 + 24]
	mov qword ptr [rcx + 12], rsi
	cmp byte ptr [rbx + r12 + 15], 0
	je .L111a00
	cmp byte ptr [rbx + r12 + 152], 0
	je .L111a04
	test byte ptr [rbx + r12 + 155], 1
	sete sil
	jmp .L111a07
.L111a00:
	xor esi, esi
	jmp .L111a07
.L111a04:
	mov sil, 1
.L111a07:
	mov edi, edx
	mov byte ptr [rcx + 7], sil
	shr dil, 2
	and dil, 1
	mov byte ptr [rcx + 3], dil
	je .L111a4f
	mov sil, byte ptr [rbx + r12 + 12]
	test sil, sil
	je .L111a4f
	movzx esi, sil
	vcvtsi2ss xmm0, xmm15, esi
	vaddss xmm0, xmm0, dword ptr [rip + int_2402f0]
	mov sil, 1
	vdivss xmm0, xmm0, dword ptr [rip + int_240680]
	vmulss xmm0, xmm0, dword ptr [rip + int_240a68]
	vmovss dword ptr [rcx + 52], xmm0
	jmp .L111a51
.L111a4f:
	xor esi, esi
.L111a51:
	mov edi, edx
	mov r8d, edx
	shr edx, 10
	mov byte ptr [rcx + 8], sil
	shr r8d, 9
	shr dil, 5
	and dl, 1
	and dil, 1
	and r8b, 1
	cmp qword ptr [rbp - 88], 0
	mov byte ptr [rcx + 4], dil
	mov byte ptr [rcx + 5], r8b
	mov byte ptr [rcx + 6], dl
	je .L111a9b
	mov rdx, qword ptr [rbp - 88]
	cmp byte ptr [rdx + 16920], al
	jne .L111a9b
	mov rax, qword ptr [rbp - 96]
	mov eax, dword ptr [rax + 188]
	mov dword ptr [rcx + 16], eax
.L111a9b:
	inc r13
	add r12, 168
	jmp .L11185c
.L111aaa:
	mov rdi, qword ptr [rbp - 48]
	xor r14d, r14d
	lea rbx, [rbp - 1344]
.L111ab8:
	cmp r14, 512
	je .L111b1a
	and dword ptr [rbp - 1344], 0
	mov rsi, qword ptr [r15 + r14 + 10504]
	test rsi, rsi
	je .L111b14
	mov edi, GAME_E0ECE80
	mov rdx, rbx
	vzeroupper
	call get_pool_handle_of_pointer
	mov r15, qword ptr [rip + online_player_table]
	test eax, eax
	je .L111b00
	mov eax, dword ptr [rbp - 1344]
	cmp eax, dword ptr [r15 + r14 + 10512]
	je .L111b10
.L111b00:
	and qword ptr [r15 + r14 + 10504], 0
	inc dword ptr [r15 + 12832]
.L111b10:
	mov rdi, qword ptr [rbp - 48]
.L111b14:
	add r14, 16
	jmp .L111ab8
.L111b1a:
	xor r12d, r12d
.L111b1d:
	cmp r12, 32
	je .L111c94
	mov r13, qword ptr [rip + online_player_table]
	imul rax, r12, 296
	cmp byte ptr [r13 + rax + 29], 0
	je .L111c8c
	add r13, rax
	movzx edi, byte ptr [r13 + 28]
	vzeroupper
	call find_connected_player_entry
	mov r15, rax
	xor r14d, r14d
	test rax, rax
	je .L111b6c
	cmp byte ptr [r13 + 30], 0
	je .L111b6c
	cmp byte ptr [r15 + 2], 0
	sete r14b
.L111b6c:
	mov rax, qword ptr [rbp - 96]
	mov rdi, r13
	mov rsi, qword ptr [rax + 24]
	call is_remote_body_valid
	mov ebx, eax
	test r14b, r14b
	je .L111b90
	mov rax, qword ptr [rip + online_player_table]
	inc dword ptr [rax + 12836]
.L111b90:
	test r15, r15
	mov rdi, qword ptr [rbp - 48]
	sete al
	test ebx, ebx
	sete cl
	or cl, r14b
	or cl, al
	test cl, 1
	je .L111c8c
	mov rdi, r13
	call release_player_body_outfit
	lea rdx, [rip + aGoneAlready]
	test ebx, ebx
	je .L111c3e
	mov rax, qword ptr [rip + online_player_table]
	xor edi, edi
	lea rcx, [rax + 10504]
	push 1
	pop rdx
	xor esi, esi
.L111bd5:
	mov r8d, edi
	cmp rsi, 496
	je .L111c0a
	cmp qword ptr [rax + rsi + 10520], 0
	je .L111bf1
.L111bec:
	mov r8d, edi
	jmp .L111bff
.L111bf1:
	shl r8, 4
	cmp qword ptr [rcx + r8], 0
	mov r8d, edx
	je .L111bec
.L111bff:
	add rsi, 16
	inc edx
	mov edi, r8d
	jmp .L111bd5
.L111c0a:
	mov rdx, qword ptr [r13 + 16]
	shl r8, 4
	mov rdi, r13
	mov qword ptr [rcx + r8], rdx
	mov ecx, dword ptr [r13 + 24]
	mov dword ptr [rax + r8 + 10512], ecx
	call delete_entity_by_handle
	mov rax, qword ptr [rip + online_player_table]
	lea rdx, [rip + data_25970d]
	inc dword ptr [rax + 12828]
.L111c3e:
	movzx esi, byte ptr [r13 + 28]
	test r15, r15
	lea rcx, [rip + online_players_data_256e06]
	lea rax, [rip + aItsPedWasLost]
	lea rdi, [rip + aRvBodyOfDSS]
	cmovne rcx, rax
	test r14b, r14b
	lea rax, [rip + aRespawned]
	cmovne rcx, rax
	xor eax, eax
	call write_log_line
	mov edi, r12d
	call clear_entity_shared_record
	mov ecx, 296
	xor eax, eax
	mov rdi, r13
	rep stosb byte ptr es:[rdi], al
	mov rdi, qword ptr [rbp - 48]
.L111c8c:
	inc r12
	jmp .L111b1d
.L111c94:
	mov rax, qword ptr [rip + online_local_packet]
	test rax, rax
	je .L1121ab
	mov ecx, dword ptr [rax + 6656]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x15,0x96,0x1f,0x13,0x00
.else
	.byte 0xc5,0xfb,0x12,0x15,0xcd,0x21,0x13,0x00
.endif
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	mov edx, 128
	vxorps xmm0, xmm0, xmm0
	lea r14, [rbp - 416]
	vmovups ymmword ptr [rbp - 1120], ymm0
	vmovups ymmword ptr [rbp - 1152], ymm0
	vmovups ymmword ptr [rbp - 1184], ymm0
	vmovups ymmword ptr [rbp - 1216], ymm0
	vmovups ymmword ptr [rbp - 1248], ymm0
	vmovups ymmword ptr [rbp - 1280], ymm0
	vmovups ymmword ptr [rbp - 1312], ymm0
	vmovups ymmword ptr [rbp - 1344], ymm0
	cmp ecx, edx
	cmovb edx, ecx
	and dword ptr [rax + 6656], 0
	lea eax, [rdi + 1500]
	xor ebx, ebx
	imul r15, rdx, 48
	mov dword ptr [rbp - 88], eax
	vmovaps xmmword ptr [rbp - 64], xmm2
	vmovapd xmmword ptr [rbp - 128], xmm1
.L111d30:
	cmp r15, rbx
	je .L112002
	mov rax, qword ptr [rip + online_local_packet]
	movzx edi, byte ptr [rax + rbx]
	vzeroupper
	call find_remote_player_record
	test rax, rax
	je .L111f4c
	mov r12, rax
	mov rax, qword ptr [rbp - 96]
	mov rdi, r12
	mov rsi, qword ptr [rax + 24]
	call is_remote_body_valid
	test eax, eax
	je .L111f4c
	cmp byte ptr [r12 + 266], 0
	je .L111f4c
	mov rax, qword ptr [rip + online_local_packet]
	movzx edi, byte ptr [rax + rbx]
	call is_player_link_ready
	test eax, eax
	jne .L111f4c
	mov rax, qword ptr [rip + online_local_packet]
	mov r13d, dword ptr [rax + rbx + 4]
	test r13d, r13d
	je .L111db4
	cmp dword ptr [r12 + 88], 0
	je .L111f23
.L111db4:
	vmovsd xmm0, qword ptr [rax + rbx + 32]
	vmovapd xmm1, xmmword ptr [rbp - 64]
	mov rsi, r14
	vmovaps xmmword ptr [rbp - 208], xmm0
	vcvtps2pd xmm0, xmm0
	vfmadd213pd xmm0, xmm1, xmmword ptr [rax + rbx + 8]
	vmovsd xmm1, qword ptr [rip + long_243c48]
	vcvtpd2ps xmm0, xmm0
	vmovlpd qword ptr [rbp - 352], xmm0
	vcvtss2sd xmm0, xmm15, dword ptr [rax + rbx + 40]
	vfmadd213sd xmm0, xmm1, qword ptr [rax + rbx + 24]
	vcvtsd2ss xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 344], xmm0
	mov rdi, qword ptr [r12 + 16]
	call get_entity_coords_3d
	cmp byte ptr [r12 + 221], 0
	jne .L111e89
	vmovaps xmm3, xmmword ptr [rbp - 208]
	vxorps xmm0, xmm3, xmmword ptr [rbp - 128]
	vmovshdup xmm1, xmm3
	vmulss xmm2, xmm1, xmm1
	vfmadd231ss xmm2, xmm3, xmm3
	vsqrtss xmm2, xmm2, xmm2
	vmaxss xmm2, xmm2, dword ptr [rip + int_240a60]
	vdivss xmm0, xmm0, xmm2
	vdivss xmm1, xmm1, xmm2
	call atan2_approx
	mov rdi, r12
	vmovss dword ptr [rbp - 208], xmm0
	call set_ped_heading
	vmovss xmm0, dword ptr [rbp - 208]
	mov eax, dword ptr [rbp - 88]
	vmovss dword ptr [r12 + 148], xmm0
	mov dword ptr [r12 + 80], eax
	mov byte ptr [r12 + 44], 1
	cmp byte ptr [r12 + 221], 0
	je .L111f59
.L111e89:
	mov rax, qword ptr [rip + online_local_packet]
	mov esi, r13d
	mov edi, 0
	movzx ecx, byte ptr [rax + rbx]
	mov al, byte ptr [rbp + rcx - 1344]
	cmp al, 2
	lea edx, [rax + 1]
	cmovae esi, edi
	mov byte ptr [rbp + rcx - 1344], dl
	test r13d, r13d
	jne .L111ec0
	cmp al, 1
	ja .L111ec0
	mov esi, dword ptr [r12 + 88]
.L111ec0:
	mov rdi, r12
	mov rdx, r14
	lea rcx, [rbp - 352]
	call task_remote_ped_movement
	mov rax, qword ptr [rip + online_local_packet]
	mov rsi, r14
	inc dword ptr [rax + 8324]
	mov rdi, qword ptr [r12 + 16]
	call queue_position_fix
	mov rdi, r12
	lea rsi, [rbp - 224]
	call get_ped_target_entity
	test eax, eax
	je .L111f4c
	cmp byte ptr [r12 + 45], 0
	mov eax, dword ptr [rbp - 224]
	je .L111f34
	mov rcx, qword ptr [rip + online_local_packet]
	cmp eax, dword ptr [r12 + 96]
	jge .L111f3b
	inc dword ptr [rcx + 8328]
	jmp .L111f3b
.L111f23:
	mov rdi, r12
	mov esi, r13d
	mov rdx, qword ptr [rbp - 48]
	call set_remote_body_weapon
	jmp .L111f4c
.L111f34:
	mov rcx, qword ptr [rip + online_local_packet]
.L111f3b:
	mov dword ptr [r12 + 96], eax
	mov byte ptr [r12 + 45], 1
	mov dword ptr [rcx + 8368], eax
.L111f4c:
	mov rdi, qword ptr [rbp - 48]
	add rbx, 48
	jmp .L111d30
.L111f59:
	movzx edi, byte ptr [r12 + 28]
	call find_connected_player_entry
	test rax, rax
	je .L111e89
	cmp byte ptr [rax + 7], 0
	jne .L111e89
	mov qword ptr [rbp - 208], rax
	call is_body_task_feature_enabled
	test eax, eax
	je .L111e89
	mov rdi, r12
	call require_task_support
	mov rcx, qword ptr [rbp - 208]
	test eax, eax
	je .L111e89
	mov eax, dword ptr [rbp - 344]
	mov dword ptr [r12 + 140], eax
	mov rax, qword ptr [rbp - 352]
	mov qword ptr [r12 + 132], rax
	cmp byte ptr [rcx + 3], 0
	mov rcx, qword ptr [rbp - 48]
	jne .L111ff2
	cmp byte ptr [r12 + 104], 0
	je .L111fdf
	mov eax, ecx
	sub eax, dword ptr [r12 + 124]
	cmp eax, 1000
	jb .L111ff2
.L111fdf:
	mov byte ptr [r12 + 37], 0
	mov rax, qword ptr [rip + online_local_packet]
	inc dword ptr [rax + 8380]
.L111ff2:
	mov byte ptr [r12 + 104], 1
	mov dword ptr [r12 + 124], ecx
	jmp .L111e89
.L112002:
	xor r13d, r13d
	xor r15d, r15d
.L112008:
	cmp r15, 32
	je .L1121ab
	mov r14, qword ptr [rip + online_player_table]
	imul r12, r15, 296
	cmp byte ptr [r14 + r12 + 29], 0
	je .L11208c
	add r12, r14
	cmp dword ptr [r12 + 108], 0
	je .L11208c
	movzx edi, byte ptr [r12 + 28]
	vzeroupper
	call find_connected_player_entry
	mov rsi, qword ptr [r14 + 12816]
	mov rdi, r12
	mov rbx, rax
	call is_remote_body_valid
	mov rdi, qword ptr [rbp - 48]
	test eax, eax
	je .L11207c
	mov rdi, r12
	call require_task_support
	mov rdi, qword ptr [rbp - 48]
	test rbx, rbx
	je .L11207c
	test eax, eax
	je .L11207c
	cmp byte ptr [rbx + 7], 0
	jne .L11207c
	cmp byte ptr [rbx + 2], 0
	je .L112094
.L11207c:
	mov byte ptr [r12 + 100], r13b
	and dword ptr [r12 + 108], 0
	mov byte ptr [r12 + 37], r13b
.L11208c:
	inc r15
	jmp .L112008
.L112094:
	mov edi, NATIVE_IS_PED_SHOOTING
	mov rsi, r12
	call call_ped_boolean_native
	mov cl, byte ptr [r12 + 100]
	test eax, eax
	je .L1120ec
	test cl, cl
	je .L1120fb
	cmp byte ptr [r12 + 101], 0
	mov rdi, qword ptr [rbp - 48]
	je .L1120c6
	mov edx, edi
	sub edx, dword ptr [r12 + 120]
	cmp edx, 99
	jbe .L11211c
.L1120c6:
	dec cl
	mov byte ptr [r12 + 100], cl
	mov byte ptr [r12 + 102], 0
	mov dword ptr [r12 + 120], edi
	mov dword ptr [r12 + 116], edi
	mov rdx, qword ptr [rip + online_local_packet]
	inc dword ptr [rdx + 8384]
	jmp .L1120f0
.L1120ec:
	mov rdi, qword ptr [rbp - 48]
.L1120f0:
	mov byte ptr [r12 + 101], al
	test cl, cl
	je .L112105
	jmp .L112122
.L1120fb:
	mov rdi, qword ptr [rbp - 48]
	mov byte ptr [r12 + 101], 1
.L112105:
	mov eax, edi
	sub eax, dword ptr [r12 + 116]
	cmp eax, 149
	ja .L11207c
	jmp .L11208c
.L11211c:
	mov byte ptr [r12 + 101], 1
.L112122:
	mov eax, edi
	sub eax, dword ptr [r12 + 116]
	cmp eax, 600
	jb .L11208c
	mov rax, qword ptr [rip + online_local_packet]
	lea rsi, [rbp - 352]
	movzx r14d, cl
	inc dword ptr [rax + 8392]
	mov rdi, qword ptr [r12 + 16]
	call get_entity_coords_3d
	lea rbx, [r12 + 132]
.L11215e:
	sub r14d, 1
	jb .L11217d
	mov esi, dword ptr [r12 + 88]
	mov rdi, r12
	lea rdx, [rbp - 352]
	mov rcx, rbx
	call task_remote_ped_movement
	jmp .L11215e
.L11217d:
	mov al, byte ptr [r12 + 102]
	mov rdi, qword ptr [rbp - 48]
	inc al
	mov byte ptr [r12 + 102], al
	cmp al, 3
	jne .L112199
	mov dword ptr [r12 + 128], edi
.L112199:
	mov rax, qword ptr [rip + online_local_packet]
	inc dword ptr [rax + 8388]
	jmp .L11207c
.L1121ab:
	mov rbx, qword ptr [rip + online_player_table]
	mov r14d, 1184
.L1121b8:
	cmp r14, 1216
	je .L1121e7
	mov al, byte ptr [rbx + 8*r14]
	test al, al
	je .L1121e2
	movzx edi, al
	vzeroupper
	call find_connected_player_entry
	mov rdi, qword ptr [rbp - 48]
	test rax, rax
	jne .L1121e2
	mov byte ptr [rbx + 8*r14], 0
.L1121e2:
	inc r14
	jmp .L1121b8
.L1121e7:
	mov r12d, dword ptr [rbx + 12808]
	lea r13, [rbx + 11036]
	vxorps xmm3, xmm3, xmm3
	xor r14d, r14d
	mov qword ptr [rbp - 208], 0
.L112207:
	cmp r14, r12
	je .L1122e5
	imul rax, r14, 56
	lea rcx, [rbx + 11016]
	vmovss dword ptr [rbp - 64], xmm3
	mov r15b, byte ptr [rcx + rax]
	lea rdx, [rcx + rax]
	mov qword ptr [rbp - 88], rdx
	movzx edi, r15b
	vzeroupper
	call find_remote_player_record
	mov rdi, qword ptr [rbp - 48]
	test rax, rax
	setne al
	xor ecx, ecx
.L112244:
	cmp rcx, 31
	ja .L112272
	test al, 1
	jne .L112272
	cmp byte ptr [rbx + 8*rcx + 9472], r15b
	jne .L11226b
	mov eax, edi
	sub eax, dword ptr [rbx + 8*rcx + 9476]
	cmp eax, 2000
	setb al
	jmp .L11226d
.L11226b:
	xor eax, eax
.L11226d:
	inc rcx
	jmp .L112244
.L112272:
	vmovss xmm3, dword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 96]
	vxorps xmm0, xmm0, xmm0
	xor ecx, ecx
.L112281:
	cmp rcx, 3
	je .L1122a2
	vcvtsd2ss xmm2, xmm15, qword ptr [rdx + 8*rcx + 72]
	vmovss xmm1, dword ptr [r13 + 4*rcx]
	inc rcx
	vsubss xmm1, xmm1, xmm2
	vfmadd231ss xmm0, xmm1, xmm1
	jmp .L112281
.L1122a2:
	test al, 1
	jne .L1122d9
	cmp qword ptr [rbp - 208], 0
	sete al
	vucomiss xmm3, xmm0
	seta cl
	or cl, al
	test cl, cl
	jne .L1122c2
	vmovaps xmm0, xmm3
.L1122c2:
	mov rax, qword ptr [rbp - 208]
	cmovne rax, qword ptr [rbp - 88]
	vmovaps xmm3, xmm0
	mov qword ptr [rbp - 208], rax
.L1122d9:
	inc r14
	add r13, 56
	jmp .L112207
.L1122e5:
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	mov r14, qword ptr [rbp - 96]
	lea eax, [rdi + 12000]
	xor r13d, r13d
	mov dword ptr [rbp - 464], eax
	lea eax, [rdi + 300]
	mov dword ptr [rbp - 460], eax
	vmovaps xmmword ptr [rbp - 496], xmm0
.L112315:
	mov eax, r12d
	cmp r13, rax
	jae .L11587d
	cmp byte ptr [r14 + 50], 0
	je .L113d5e
	imul rax, r13, 56
	mov qword ptr [rbp - 88], r13
	lea rax, [rbx + rax + 11016]
	mov qword ptr [rbp - 64], rax
	cmp rax, qword ptr [rbp - 208]
	je .L112503
.L11234d:
	mov r15, qword ptr [rbp - 64]
	movzx edi, byte ptr [r15]
	vzeroupper
	call find_remote_player_record
	mov rdi, qword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 96]
	mov r13, qword ptr [rbp - 88]
	test rax, rax
	je .L113d5e
	mov r12, rax
	mov qword ptr [rbp - 176], rax
	lea rax, [rip + aBodyDress]
	mov qword ptr [rip + online_current_step_name], rax
	mov rdi, r12
	mov rsi, qword ptr [r14 + 24]
	call is_remote_body_valid
	mov ebx, eax
	mov dword ptr [rbp - 128], eax
	test eax, eax
	je .L1123cd
	cmp byte ptr [r12 + 266], 0
	je .L1123cd
	mov rax, r12
	sub rax, qword ptr [rip + online_player_table]
	mov ecx, 296
	cqo
	idiv rcx
	mov edi, eax
	call is_player_turn_this_frame
	test eax, eax
	je .L113a17
.L1123cd:
	mov rax, qword ptr [rbp - 176]
	movzx r14d, byte ptr [r15]
	add rax, 252
	mov qword ptr [rbp - 112], rax
	call are_outfit_functions_usable
	mov dword ptr [rbp - 192], r14d
	test eax, eax
	je .L112540
	test ebx, ebx
	mov edi, r14d
	sete r13b
	xor esi, esi
	call find_player_outfit_slot
	test rax, rax
	mov r15, rax
	sete al
	setne r14b
	or al, r13b
	jne .L112556
	lea r14, [rbp - 1344]
	mov rdi, r15
	mov rdx, qword ptr [rbp - 48]
	mov rsi, r14
	call read_outfit_piece_words
	test eax, eax
	je .L11262a
	mov rdi, r14
	mov esi, eax
	mov byte ptr [rbp - 432], 1
	mov dword ptr [rbp - 384], eax
	call compute_outfit_checksum
	cmp byte ptr [r12 + 267], 0
	mov rbx, qword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 88]
	mov r14d, eax
	mov qword ptr [rbp - 136], r15
	je .L112494
	cmp byte ptr [r12 + 266], 0
	je .L112494
	cmp byte ptr [r15 + 2], 0
	je .L112494
	cmp dword ptr [r15 + 8], r14d
	jne .L112494
	cmp byte ptr [r15 + 547], 0
	je .L112fc5
.L112494:
	mov al, byte ptr [r12 + 264]
	test al, al
	je .L112642
	cmp byte ptr [r12 + 265], 0
	je .L1124e7
	mov ecx, ebx
	sub ecx, dword ptr [r12 + 260]
	cmp ecx, 1000
	jb .L1124e7
	cmp byte ptr [r12 + 267], 0
	je .L1124d2
	cmp dword ptr [r15 + 8], r14d
	je .L1124e7
.L1124d2:
	mov rdi, qword ptr [rbp - 112]
	call release_body_outfit
	mov rbx, qword ptr [rbp - 48]
	mov al, byte ptr [r12 + 264]
.L1124e7:
	cmp byte ptr [r12 + 267], 0
	jne .L1126ae
	test al, al
	je .L11264d
	jmp .L113838
.L112503:
	mov rax, qword ptr [rbp - 64]
	xor edx, edx
	mov al, byte ptr [rax]
	push -1
	pop rcx
.L11250e:
	cmp rdx, 32
	je .L112523
	cmp byte ptr [rbx + 8*rdx + 9472], al
	cmove ecx, edx
	inc rdx
	jmp .L11250e
.L112523:
	test ecx, ecx
	js .L112567
	mov ecx, ecx
	mov edx, edi
	sub edx, dword ptr [rbx + 8*rcx + 9476]
	cmp edx, 2000
	jb .L11234d
	jmp .L11258d
.L112540:
	mov cl, 1
	xor r14d, r14d
	mov byte ptr [rbp - 432], bl
	xor r15d, r15d
	mov dword ptr [rbp - 80], ecx
	jmp .L113842
.L112556:
	mov r13, qword ptr [rbp - 88]
	mov al, 1
	mov byte ptr [rbp - 432], bl
	jmp .L11263a
.L112567:
	xor edx, edx
.L112569:
	cmp rdx, 31
	ja .L112583
	test ecx, ecx
	jns .L112583
	cmp byte ptr [rbx + 8*rdx + 9472], 0
	cmove ecx, edx
	inc rdx
	jmp .L112569
.L112583:
	test ecx, ecx
	js .L11234d
	mov ecx, ecx
.L11258d:
	mov byte ptr [rbx + 8*rcx + 9472], al
	mov dword ptr [rbx + 8*rcx + 9476], edi
	mov rdx, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 64]
	mov r14d, 0
	mov r13, qword ptr [rdx + 64]
	mov r15d, dword ptr [rcx + 12]
	test r15d, r15d
	je .L1125f1
	mov eax, dword ptr [rbx + 10496]
	cmp eax, 16
	push 16
	pop rcx
	cmovae eax, ecx
	xor ecx, ecx
	shl eax, 4
	add rax, 16
.L1125ce:
	lea rdx, [rcx + 16]
	cmp rax, rdx
	je .L1125f8
	cmp dword ptr [rbx + rcx + 10240], r15d
	mov rcx, rdx
	jne .L1125ce
	mov rbx, qword ptr [rbx + rdx + 10232]
	jmp .L112867
.L1125f1:
	xor ebx, ebx
	jmp .L112867
.L1125f8:
	mov edi, r15d
	vzeroupper
	call find_loaded_ped_model
	mov rbx, rax
	mov rax, qword ptr [rip + online_player_table]
	mov ecx, dword ptr [rax + 10496]
	cmp ecx, 15
	ja .L11284b
	lea edx, [rcx + 1]
	mov dword ptr [rax + 10496], edx
	jmp .L112851
.L11262a:
	mov r13, qword ptr [rbp - 88]
	mov al, 1
	mov byte ptr [rbp - 432], 1
	mov r14b, 1
.L11263a:
	mov dword ptr [rbp - 80], eax
	jmp .L113842
.L112642:
	cmp byte ptr [r12 + 267], 0
	jne .L1126b6
.L11264d:
	mov ecx, r14d
	mov r14d, dword ptr [rbp - 384]
	mov r9, rbx
	lea rbx, [rbp - 1344]
	mov rdi, r15
	xor r8d, r8d
	mov rsi, rbx
	mov dword ptr [rbp - 80], ecx
	mov edx, r14d
	call apply_remote_outfit
	test eax, eax
	je .L11268f
	mov rdi, qword ptr [rbp - 112]
	mov rsi, r15
	mov rdx, rbx
	mov ecx, r14d
	mov r8, qword ptr [rbp - 48]
	call apply_and_cache_outfit
.L11268f:
	cmp byte ptr [r12 + 267], 0
	je .L113838
	mov al, byte ptr [r12 + 264]
	mov rbx, qword ptr [rbp - 48]
	mov r14d, dword ptr [rbp - 80]
.L1126ae:
	test al, al
	jne .L113838
.L1126b6:
	cmp byte ptr [r12 + 266], 0
	jne .L112714
	mov eax, ebx
	sub eax, dword ptr [r12 + 256]
	cmp eax, 12001
	jb .L112714
	mov rdi, qword ptr [rbp - 112]
	mov ecx, dword ptr [rbp - 384]
	mov rsi, r15
	lea rdx, [rbp - 1344]
	mov r8, rbx
	mov dword ptr [r12 + 256], ebx
	call apply_and_cache_outfit
	cmp byte ptr [r12 + 267], 0
	je .L113838
	cmp byte ptr [r12 + 264], 0
	jne .L113838
.L112714:
	cmp byte ptr [r12 + 266], 0
	je .L113838
	cmp byte ptr [r15 + 2], 0
	je .L11273e
	cmp dword ptr [r15 + 8], r14d
	jne .L11273e
	cmp byte ptr [r15 + 547], 0
	je .L11318f
.L11273e:
	mov al, byte ptr [r15 + 547]
	lea rsi, [rbp - 352]
	mov qword ptr [rbp - 152], r12
	test al, al
	je .L112ec4
.L11275b:
	mov rcx, qword ptr [rbp - 48]
	mov r12d, ecx
	sub r12d, dword ptr [r15 + 564]
	cmp al, 1
	jne .L112cf9
	cmp r12d, 501
	push 3
	pop r14
	push 15
	pop rax
	cmovb r14d, eax
	cmp r12d, 5001
	mov r12, qword ptr [rbp - 152]
	setb byte ptr [rbp - 272]
.L112798:
	mov rax, r15
	xor ebx, ebx
	add rax, 1724
	mov qword ptr [rbp - 80], rax
	push 1
	pop rax
	mov dword ptr [rbp - 144], eax
.L1127b0:
	movzx eax, byte ptr [r15 + 545]
	cmp rbx, rax
	jae .L112c32
	imul r13, rbx, 12
	add r13, qword ptr [rbp - 80]
	push 15
	pop r15
.L1127cd:
	cmp r15d, r14d
	jb .L11281f
	mov rax, qword ptr [r13]
	mov r12d, r15d
	mov ecx, 4278255615
	lea rdi, [rbp - 352]
	shl r12d, 16
	mov qword ptr [rbp - 352], rax
	mov eax, dword ptr [r13 + 8]
	and eax, ecx
	or r12d, eax
	mov dword ptr [rbp - 344], r12d
	call apply_outfit_handle_to_ped
	mov rcx, qword ptr [rbp - 48]
	shr r15d
	test eax, eax
	je .L1127cd
	mov dword ptr [rbp + 4*rbx - 416], r12d
	test r12d, r12d
	je .L112827
	jmp .L112831
.L11281f:
	and dword ptr [rbp + 4*rbx - 416], 0
.L112827:
	mov dword ptr [rbp - 144], 0
.L112831:
	mov r13, qword ptr [rbp - 88]
	mov r12, qword ptr [rbp - 152]
	mov r15, qword ptr [rbp - 136]
	inc rbx
	jmp .L1127b0
.L11284b:
	mov ecx, r15d
	and ecx, 15
.L112851:
	mov ecx, ecx
	shl rcx, 4
	mov dword ptr [rax + rcx + 10240], r15d
	mov qword ptr [rax + rcx + 10248], rbx
.L112867:
	cmp rbx, r13
	mov r12, rbx
	mov r15d, 0
	cmove r12, r14
	test r12, r12
	je .L1128fa
	mov rax, qword ptr [rbp - 64]
	mov rdi, r12
	mov r14b, byte ptr [rax]
	vzeroupper
	call is_usable_ped_model
	test eax, eax
	je .L1128f7
	mov rdi, r12
	call has_model_loaded
	mov r15, rbx
	test eax, eax
	jne .L1128fa
	movzx ebx, r14b
	xor esi, esi
	mov edi, ebx
	call find_player_model_slot
	test eax, eax
	jns .L1128f7
	mov edi, ebx
	push 1
	pop rsi
	call find_player_model_slot
	mov rdi, r12
	mov r15d, eax
	call request_model
	mov rax, qword ptr [rip + online_player_table]
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, r15d
	shl rcx, 4
	mov byte ptr [rax + rcx + 9728], bl
	mov byte ptr [rax + rcx + 9729], 1
	mov qword ptr [rax + rcx + 9736], r12
	mov dword ptr [rax + rcx + 9732], edx
.L1128f7:
	xor r15d, r15d
.L1128fa:
	mov rax, qword ptr [rbp - 64]
	xor esi, esi
	xor ebx, ebx
	movzx edi, byte ptr [rax]
	vzeroupper
	call find_player_model_slot
	mov rdx, qword ptr [rbp - 48]
	test eax, eax
	js .L11292b
	mov rcx, qword ptr [rip + online_player_table]
	mov eax, eax
	mov ebx, edx
	shl rax, 4
	sub ebx, dword ptr [rcx + rax + 9732]
.L11292b:
	test r12, r12
	je .L112941
	test r15, r15
	jne .L112941
	cmp ebx, 10000
	jb .L11234d
.L112941:
	cmp qword ptr [rip + online_player_bodies], 0
	je .L11296b
	mov rax, qword ptr [rbp - 64]
	xor esi, esi
	xor r12d, r12d
	movzx edi, byte ptr [rax]
	call find_player_outfit_slot
	test rax, rax
	je .L11296e
	cmp byte ptr [rax + 1], 0
	setne r12b
	jmp .L11296e
.L11296b:
	xor r12d, r12d
.L11296e:
	test r15, r15
	sete r14b
	or r14b, r12b
	test r14b, 1
	jne .L1129ce
	cmp ebx, 14999
	ja .L1129ce
	mov rax, qword ptr [rbp - 64]
	xor esi, esi
	mov al, byte ptr [rax]
	movzx ebx, al
	mov edi, ebx
	call find_player_model_slot
	test eax, eax
	jns .L11234d
	mov edi, ebx
	push 1
	pop rsi
	call find_player_model_slot
	mov rcx, qword ptr [rip + online_player_table]
	mov rdx, qword ptr [rbp - 48]
	cdqe
	shl rax, 4
	mov byte ptr [rcx + rax + 9728], bl
	mov dword ptr [rcx + rax + 9732], edx
	jmp .L11234d
.L1129ce:
	test r15, r15
	mov eax, 0
	sete bl
	test r14b, 1
	cmove r15, rax
	test r15, r15
	cmove r15, r13
	push 1
	pop rdi
	call is_online_feature_enabled
	test eax, eax
	je .L112c20
	mov rdi, r15
	call is_usable_ped_model
	mov rcx, qword ptr [rip + online_player_table]
	test eax, eax
	je .L112c27
	xor bl, r14b
	add rcx, 29
	xor eax, eax
	push -1
	pop r12
	xor edx, edx
.L112a1e:
	cmp rax, 31
	ja .L112a3d
	test r12d, r12d
	jns .L112a3d
	cmp dl, byte ptr [rcx]
	sbb r12d, r12d
	add rcx, 296
	or r12d, eax
	inc rax
	jmp .L112a1e
.L112a3d:
	and dword ptr [rbp - 416], 0
	vxorps xmm0, xmm0, xmm0
	mov r14d, 12880
	vmovaps xmmword ptr [rbp - 352], xmm0
	test r12d, r12d
	js .L113329
	mov rax, qword ptr [rbp - 64]
	mov rdi, r15
	lea rdx, [rbp - 352]
	vmovss xmm0, dword ptr [rax + 32]
	lea rsi, [rax + 20]
	mov qword ptr [rbp - 128], rsi
	call spawn_outfitted_ped_copy
	test rax, rax
	je .L113329
	mov rcx, qword ptr [rbp - 96]
	mov r13, rax
	cmp r13, qword ptr [rcx + 24]
	je .L113329
	mov edi, GAME_E0ECE80
	mov rsi, r13
	lea rdx, [rbp - 416]
	call get_pool_handle_of_pointer
	test eax, eax
	je .L113329
	mov eax, r12d
	mov r15, qword ptr [rip + online_player_table]
	mov ecx, 296
	lea rsi, [rbp - 352]
	imul r14, rax, 296
	xor eax, eax
	lea rdx, [r15 + r14]
	mov rdi, rdx
	rep stosb byte ptr es:[rdi], al
	mov byte ptr [r15 + r14 + 29], 1
	mov edi, r12d
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 128]
	mov al, byte ptr [rax]
	mov byte ptr [r15 + r14 + 28], al
	mov qword ptr [r15 + r14 + 16], r13
	mov r13, rdx
	mov eax, dword ptr [rbp - 416]
	mov dword ptr [r15 + r14 + 24], eax
	mov rax, qword ptr [rbp - 352]
	mov qword ptr [r15 + r14], rax
	mov rax, qword ptr [rbp - 344]
	mov qword ptr [r15 + r14 + 8], rax
	mov rax, qword ptr [rcx]
	mov qword ptr [r15 + r14 + 152], rax
	mov eax, dword ptr [rcx + 8]
	mov dword ptr [r15 + r14 + 160], eax
	call store_remote_attachment
	mov rdi, r13
	xor esi, esi
	call set_ped_invincible_for_sync
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [r15 + r14 + 248], eax
	test bl, 1
	je .L112b62
	mov rax, qword ptr [rip + online_player_table]
	inc dword ptr [rax + 12840]
.L112b62:
	mov r15, qword ptr [rbp - 64]
	mov bl, byte ptr [r15]
	call are_outfit_functions_usable
	test eax, eax
	je .L11330f
	movzx edi, bl
	xor esi, esi
	call find_player_outfit_slot
	mov r14, qword ptr [rbp - 48]
	test rax, rax
	je .L113313
	mov rdi, rax
	lea rsi, [rbp - 1344]
	mov edx, r14d
	mov rbx, rax
	call read_outfit_piece_words
	mov rdi, rbx
	mov r12d, eax
	call free_player_outfit_entries
	mov byte ptr [rbx + 541], 0
	and dword ptr [rbx + 1820], 0
	and dword ptr [rbx + 1856], 0
	test r12d, r12d
	je .L113313
	lea r15, [rbp - 1344]
	mov esi, r12d
	mov rdi, r15
	call compute_outfit_checksum
	mov rsi, r15
	mov r15, qword ptr [rbp - 64]
	mov rdi, rbx
	mov edx, r12d
	mov ecx, eax
	xor r8d, r8d
	mov r9d, r14d
	call apply_remote_outfit
	test eax, eax
	je .L113313
	lea rdi, [r13 + 252]
	mov rsi, rbx
	lea rdx, [rbp - 1344]
	mov ecx, r12d
	mov r8d, r14d
	call apply_and_cache_outfit
	jmp .L113313
.L112c20:
	mov rcx, qword ptr [rip + online_player_table]
.L112c27:
	inc dword ptr [rcx + 12880]
	jmp .L11234d
.L112c32:
	cmp dword ptr [rbp - 144], 0
	je .L11317a
	xor r14d, r14d
.L112c42:
	movzx eax, byte ptr [r15 + 546]
	cmp r14, rax
	jae .L112f33
	cmp dword ptr [r15 + 1844], 0
	je .L112cc5
	vmovups xmm0, xmmword ptr [r12]
	mov ebx, dword ptr [r15 + 4*r14 + 1796]
	mov edi, ebx
	vmovaps xmmword ptr [rbp - 352], xmm0
	and qword ptr [rbp - 336], 0
	call classify_local_player_model
	xor ecx, ecx
	cmp eax, 1
	mov edi, ebx
	sete cl
	mov qword ptr [rbp - 328], rcx
	call classify_local_player_model
	xor ecx, ecx
	cmp eax, 2
	mov edi, NATIVE_KNOCK_OFF_PED_PROP
	lea rsi, [rbp - 352]
	sete cl
	mov qword ptr [rbp - 320], rcx
	and qword ptr [rbp - 312], 0
	push 6
	pop rdx
	call call_native_no_result_buffer
	jmp .L112ced
.L112cc5:
	mov rsi, qword ptr [r12]
	mov rdx, qword ptr [r12 + 8]
	mov ecx, dword ptr [r15 + 4*r14 + 1796]
	mov edi, NATIVE_REMOVE_OUTFIT_KIT_FROM_PED
	xor r8d, r8d
	xor r9d, r9d
	mov dword ptr [rsp], 3
	call call_native_with_arguments_11a49b
.L112ced:
	mov rcx, qword ptr [rbp - 48]
	inc r14
	jmp .L112c42
.L112cf9:
	mov rdi, qword ptr [rbp - 152]
	call read_ped_items_to_buffer
	mov rsi, qword ptr [rbp - 352]
	cdqe
	movzx edx, byte ptr [r15 + 545]
	xor r8d, r8d
	mov ecx, eax
	sar ecx, 31
	andn ecx, ecx, eax
	lea rdi, [rsi + 4]
	push 1
	pop rbx
	lea r14, [rbp - 1344]
.L112d31:
	cmp r8, rdx
	jae .L112d7e
	test ebx, ebx
	je .L112d7e
	imul r10, r8, 12
	lea r9, [r15 + 1724]
	mov r11, rdi
	add r10, r9
	xor r9d, r9d
.L112d4e:
	cmp rcx, r9
	je .L112d6e
	mov ebx, dword ptr [r11 - 4]
	cmp ebx, dword ptr [r10]
	jne .L112d65
	mov ebx, dword ptr [r11]
	cmp ebx, dword ptr [r10 + 4]
	je .L112d71
.L112d65:
	inc r9
	add r11, 16
	jmp .L112d4e
.L112d6e:
	mov r9, rcx
.L112d71:
	xor ebx, ebx
	cmp r9, rax
	setl bl
	inc r8
	jmp .L112d31
.L112d7e:
	movzx ecx, byte ptr [r15 + 546]
	xor edi, edi
.L112d88:
	cmp rdi, rcx
	jae .L112dc1
	test ebx, ebx
	je .L112dc1
	mov r8, rsi
	xor r9d, r9d
	push 1
	pop rbx
.L112d9a:
	cmp r9, rax
	jge .L112dbc
	test ebx, ebx
	je .L112dbc
	mov r10d, dword ptr [r8]
	xor ebx, ebx
	cmp r10d, dword ptr [r15 + 4*rdi + 1796]
	setne bl
	inc r9
	add r8, 16
	jmp .L112d9a
.L112dbc:
	inc rdi
	jmp .L112d88
.L112dc1:
	cmp r12d, 699
	mov r12, qword ptr [rbp - 152]
	ja .L112ddc
	push 1
	pop rax
	test ebx, ebx
	je .L113302
.L112ddc:
	cmp dword ptr [r15 + 1844], 0
	movzx esi, byte ptr [r15]
	lea r8, [rip + aFell]
	lea rax, [rip + data_265828]
	lea r9, [rip + aNotWornDressed]
	lea rdi, [rip + aRvOutfitDDetai]
	cmove r8, rax
	test ebx, ebx
	lea rax, [rip + data_251c29]
	cmovne r9, rax
	xor eax, eax
	call write_log_line
	test ebx, ebx
	je .L1132e9
	movzx ecx, byte ptr [r15 + 541]
	xor eax, eax
	xor edx, edx
.L112e30:
	movsxd rsi, eax
	cmp rdx, rcx
	je .L113267
	movzx r8d, byte ptr [r15 + 546]
	mov dil, 1
	xor r9d, r9d
.L112e4a:
	cmp r9, r8
	jae .L112e6e
	test dil, 1
	je .L112e6e
	mov edi, dword ptr [r15 + 8*rdx + 892]
	cmp edi, dword ptr [r15 + 4*r9 + 1796]
	setne dil
	inc r9
	jmp .L112e4a
.L112e6e:
	movzx r8d, byte ptr [r15 + 545]
	lea r9, [r15 + 1724]
	xor r10d, r10d
.L112e80:
	cmp r10, r8
	jae .L112ea3
	test dil, 1
	je .L112ea3
	mov edi, dword ptr [r15 + 8*rdx + 892]
	cmp edi, dword ptr [r9]
	setne dil
	inc r10
	add r9, 12
	jmp .L112e80
.L112ea3:
	test dil, 1
	je .L112ebc
	mov rdi, qword ptr [r15 + 8*rdx + 892]
	lea eax, [rsi + 1]
	mov qword ptr [r15 + 8*rsi + 892], rdi
.L112ebc:
	inc rdx
	jmp .L112e30
.L112ec4:
	mov edx, dword ptr [rbp - 384]
	mov rdi, r15
	lea rsi, [rbp - 1344]
	mov ecx, r14d
	xor r8d, r8d
	mov r9, qword ptr [rbp - 48]
	call apply_remote_outfit
	test eax, eax
	je .L1136bf
	mov al, byte ptr [r15 + 547]
	lea rsi, [rbp - 352]
	test al, al
	jne .L11275b
	mov al, byte ptr [r15 + 541]
	mov r12, qword ptr [rbp - 152]
	add al, -99
	cmp al, -98
	jb .L113818
	mov rdi, r12
	call get_entity_from_handle
	test rax, rax
	je .L113339
	mov rbx, qword ptr [rax + 32]
	jmp .L11333b
.L112f33:
	xor r14d, r14d
	push 1
	pop rbx
.L112f39:
	movzx eax, byte ptr [r15 + 545]
	cmp r14, rax
	jae .L112f88
	mov r13, qword ptr [rbp - 80]
	mov rdi, r12
	lea rsi, [rbp - 224]
	mov rax, qword ptr [r13]
	mov qword ptr [rbp - 224], rax
	mov eax, dword ptr [rbp + 4*r14 - 416]
	mov dword ptr [rbp - 216], eax
	push 1
	pop rdx
	call apply_outfit_to_ped_11aab8
	mov rcx, qword ptr [rbp - 48]
	add r13, 12
	and ebx, eax
	inc r14
	mov qword ptr [rbp - 80], r13
	jmp .L112f39
.L112f88:
	mov byte ptr [r15 + 547], 2
	mov dword ptr [r15 + 564], ecx
	push 1
	pop rax
	mov r13, qword ptr [rbp - 88]
	test ebx, ebx
	jne .L112fb9
.L112fa2:
	mov rdi, r15
	call free_player_outfit_entries
	mov rax, qword ptr [rip + online_player_bodies]
	inc dword ptr [rax + 103256]
	xor eax, eax
.L112fb9:
	lea r14, [rbp - 1344]
	jmp .L113302
.L112fc5:
	cmp byte ptr [r12 + 264], 0
	je .L112ff4
	cmp byte ptr [r12 + 265], 0
	je .L112494
	mov eax, ebx
	sub eax, dword ptr [r12 + 260]
	cmp eax, 1000
	jb .L112494
.L112ff4:
	mov eax, ebx
	sub eax, dword ptr [r15 + 1824]
	cmp eax, 1000
	jb .L112494
	mov dword ptr [r15 + 1824], ebx
	mov eax, dword ptr [r15 + 1832]
	test eax, eax
	je .L11303b
	mov ecx, ebx
	sub ecx, dword ptr [r15 + 1828]
	cmp ecx, 20000
	jb .L11303b
	dec eax
	mov dword ptr [r15 + 1832], eax
	mov dword ptr [r15 + 1828], ebx
.L11303b:
	mov rdi, r12
	call compute_own_outfit_checksum
	test eax, eax
	je .L113558
	mov ebx, eax
	cmp eax, dword ptr [r15 + 1820]
	je .L113558
	cmp dword ptr [r15 + 1832], 5
	ja .L113558
	mov rdi, r12
	lea rsi, [rbp - 352]
	mov dword ptr [rbp - 80], r14d
	mov qword ptr [rbp - 152], r12
	call read_ped_items_to_buffer
	mov dword ptr [r15 + 1820], ebx
	mov edx, eax
	xor r8d, r8d
	xor r12d, r12d
	mov dword ptr [rbp - 440], 0
	mov rcx, qword ptr [rbp - 352]
	sar edx, 31
	andn ebx, edx, eax
	lea r10, [rcx + 4]
	mov qword ptr [rbp - 144], rcx
	mov qword ptr [rbp - 272], r10
.L1130bc:
	mov rcx, qword ptr [rbp - 136]
	movzx edx, byte ptr [rcx + 541]
	cmp r12, rdx
	jae .L1133f9
	mov edi, dword ptr [rcx + 8*r12 + 892]
	mov rcx, r10
	xor r9d, r9d
.L1130e1:
	cmp rbx, r9
	je .L113107
	cmp dword ptr [rcx - 4], edi
	jne .L1130fe
	mov rsi, qword ptr [rbp - 136]
	mov edx, dword ptr [rcx]
	cmp edx, dword ptr [rsi + 8*r12 + 896]
	je .L11310a
.L1130fe:
	inc r9
	add rcx, 16
	jmp .L1130e1
.L113107:
	mov r9d, ebx
.L11310a:
	cmp r9d, eax
	jne .L11314f
	mov r14d, eax
	mov r15, r8
	call is_local_model_category_two
	test eax, eax
	je .L113133
	inc dword ptr [rbp - 440]
	mov r10, qword ptr [rbp - 272]
	mov r8, r15
	mov eax, r14d
	jmp .L113172
.L113133:
	mov rax, qword ptr [rbp - 136]
	mov r10, qword ptr [rbp - 272]
	mov r8, r15
	mov edi, dword ptr [rax + 8*r12 + 892]
	mov eax, r14d
.L11314f:
	mov rdx, qword ptr [rbp - 136]
	movsxd rsi, r8d
	inc r8d
	mov dword ptr [rdx + 8*rsi + 892], edi
	mov ecx, dword ptr [rdx + 8*r12 + 896]
	mov dword ptr [rdx + 8*rsi + 896], ecx
.L113172:
	inc r12
	jmp .L1130bc
.L11317a:
	push 1
	pop rax
	cmp byte ptr [rbp - 272], 0
	je .L112fa2
	jmp .L112fb9
.L11318f:
	cmp dword ptr [r15 + 556], r14d
	jne .L1132c4
	cmp byte ptr [r15 + 544], 0
	je .L1132c4
	cmp byte ptr [r15 + 543], 2
	jne .L1132c4
	mov esi, dword ptr [rbp - 384]
	lea rdi, [rbp - 1344]
	lea rdx, [rbp - 416]
	lea rcx, [rbp - 224]
	lea r8, [rbp - 352]
	call parse_outfit_tail_block
	test eax, eax
	je .L113838
	mov ebx, eax
	lea eax, [rbx - 1]
	mov qword ptr [rbp - 80], rax
	imul rax, rax, 12
	cmp byte ptr [r15 + 3], 0
	lea r14, [rbp + rax - 352]
	je .L11321d
	mov rdi, r15
	mov rsi, r14
	add rdi, 12
	push 12
	pop rdx
	call memcmp
	test eax, eax
	je .L11362e
.L11321d:
	mov rdi, r15
	lea rsi, [rbp - 352]
	mov edx, ebx
	call apply_remote_overlays
	mov rcx, qword ptr [r14]
	movzx eax, byte ptr [r15 + 2033]
	mov qword ptr [r15 + 12], rcx
	mov ecx, dword ptr [r14 + 8]
	mov dword ptr [r15 + 20], ecx
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r15 + 24], ecx
	mov rcx, qword ptr [rbp - 80]
	bt eax, ecx
	setae al
	add al, al
	mov byte ptr [r15 + 4], al
	mov byte ptr [r15 + 3], 1
	jmp .L113838
.L113267:
	movzx ecx, byte ptr [r15 + 545]
	lea rdx, [r15 + 8*rsi + 896]
	mov rsi, r15
	xor edi, edi
	add rsi, 1728
.L113283:
	cmp rcx, rdi
	je .L1132a1
	mov r8d, dword ptr [rsi - 4]
	mov dword ptr [rdx + 8*rdi - 4], r8d
	mov r8d, dword ptr [rsi]
	add rsi, 12
	mov dword ptr [rdx + 8*rdi], r8d
	inc rdi
	jmp .L113283
.L1132a1:
	add eax, edi
	mov byte ptr [r15 + 541], al
	mov eax, dword ptr [r15 + 568]
	mov dword ptr [r15 + 8], eax
	and dword ptr [r15 + 1820], 0
	mov eax, 103252
	jmp .L1132ee
.L1132c4:
	mov edx, dword ptr [rbp - 384]
	mov rdi, r15
	lea rsi, [rbp - 1344]
	mov ecx, r14d
	push 1
	pop r8
	mov r9, qword ptr [rbp - 48]
	call apply_remote_outfit
	jmp .L113838
.L1132e9:
	mov eax, 103256
.L1132ee:
	mov rcx, qword ptr [rip + online_player_bodies]
	mov rdi, r15
	inc dword ptr [rcx + rax]
	call free_player_outfit_entries
	mov eax, ebx
.L113302:
	test eax, eax
	je .L11381f
	jmp .L113838
.L11330f:
	mov r14, qword ptr [rbp - 48]
.L113313:
	mov dword ptr [r13 + 272], r14d
	movzx edi, byte ptr [r15]
	call release_player_model_slot
	mov r14d, 12824
.L113329:
	mov rax, qword ptr [rip + online_player_table]
	inc dword ptr [rax + r14]
	jmp .L11234d
.L113339:
	xor ebx, ebx
.L11333b:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L113818
	cmp dword ptr [rbx + 612], 4138141302
	jne .L113818
	movzx eax, byte ptr [r15 + 541]
	mov ecx, dword ptr [rbp - 384]
	xor ebx, ebx
	xor edx, edx
.L11336d:
	cmp rdx, rcx
	je .L113561
	mov esi, dword ptr [rbp + 8*rdx - 1344]
	xor edi, edi
.L11337f:
	cmp rax, rdi
	je .L1133a5
	cmp dword ptr [r15 + 8*rdi + 892], esi
	jne .L1133a0
	mov r8d, dword ptr [r15 + 8*rdi + 896]
	cmp r8d, dword ptr [rbp + 8*rdx - 1340]
	je .L1133e5
.L1133a0:
	inc rdi
	jmp .L11337f
.L1133a5:
	cmp esi, 1381388081
	je .L113818
	cmp ebx, 6
	je .L113818
	movsxd rdi, ebx
	lea r8, [r15 + 1724]
	inc ebx
	imul rdi, rdi, 12
	mov dword ptr [r8 + rdi], esi
	mov esi, dword ptr [rbp + 8*rdx - 1340]
	mov dword ptr [r8 + rdi + 4], esi
	mov dword ptr [r8 + rdi + 8], 4279174145
	jmp .L1133f1
.L1133e5:
	cmp esi, 1381388081
	je .L113818
.L1133f1:
	inc rdx
	jmp .L11336d
.L1133f9:
	mov ecx, r8d
	movsxd rdi, eax
	xor ebx, ebx
	mov r9d, r8d
	mov dword ptr [rbp - 436], 0
	mov qword ptr [rbp - 232], r8
	sar ecx, 31
	mov qword ptr [rbp - 272], rdi
	andn r14d, ecx, r8d
.L113424:
	cmp rbx, rdi
	jge .L1134ef
	cmp r9d, 103
	jg .L1134ef
	mov r12, rbx
	xor eax, eax
	shl r12, 4
	add r12, qword ptr [rbp - 144]
.L113447:
	cmp r14, rax
	je .L113481
	mov rcx, qword ptr [rbp - 136]
	mov ecx, dword ptr [rcx + 8*rax + 892]
	cmp dword ptr [r12], ecx
	jne .L113475
	mov rsi, qword ptr [rbp - 136]
	mov edx, dword ptr [r12 + 4]
	cmp edx, dword ptr [rsi + 8*rax + 896]
	je .L113484
.L113475:
	cmp dword ptr [r12 + 12], ecx
	je .L113484
	inc rax
	jmp .L113447
.L113481:
	mov eax, r14d
.L113484:
	cmp eax, r8d
	jne .L1134e7
	mov edi, dword ptr [r12]
	mov r15d, r9d
	call is_local_model_category_two
	test eax, eax
	je .L1134d6
	mov eax, dword ptr [r12]
	mov rdx, qword ptr [rbp - 136]
	movsxd rcx, r15d
	inc dword ptr [rbp - 436]
	mov r8, qword ptr [rbp - 232]
	mov rdi, qword ptr [rbp - 272]
	mov r9d, r15d
	inc r9d
	mov dword ptr [rdx + 8*rcx + 892], eax
	mov eax, dword ptr [r12 + 4]
	mov dword ptr [rdx + 8*rcx + 896], eax
	jmp .L1134e7
.L1134d6:
	mov r8, qword ptr [rbp - 232]
	mov rdi, qword ptr [rbp - 272]
	mov r9d, r15d
.L1134e7:
	inc rbx
	jmp .L113424
.L1134ef:
	mov edx, dword ptr [rbp - 440]
	mov ecx, dword ptr [rbp - 436]
	mov r15, qword ptr [rbp - 136]
	mov r12, qword ptr [rbp - 152]
	mov r14d, dword ptr [rbp - 80]
	mov eax, edx
	mov byte ptr [r15 + 541], r9b
	or eax, ecx
	je .L113558
	and dword ptr [r15 + 8], 0
	mov esi, dword ptr [r15 + 1832]
	lea eax, [rsi + 1]
	mov dword ptr [r15 + 1832], eax
	mov rax, qword ptr [rbp - 48]
	test esi, esi
	je .L11353f
	mov eax, dword ptr [r15 + 1828]
.L11353f:
	mov dword ptr [r15 + 1828], eax
	lea rdi, [rip + aRvOutfitDTheGa]
	xor eax, eax
	movzx esi, byte ptr [r15]
	call write_log_line
.L113558:
	mov rbx, qword ptr [rbp - 48]
	jmp .L112494
.L113561:
	xor edx, edx
	mov qword ptr [rbp - 144], 0
.L11356e:
	cmp rdx, rax
	je .L1135d7
	mov esi, dword ptr [r15 + 8*rdx + 892]
	xor edi, edi
.L11357d:
	cmp rcx, rdi
	je .L11359d
	cmp dword ptr [rbp + 8*rdi - 1344], esi
	lea rdi, [rdi + 1]
	jne .L11357d
	cmp esi, 1381388081
	je .L113818
	jmp .L1135d2
.L11359d:
	cmp esi, 1381388081
	je .L113818
	cmp dword ptr [rbp - 144], 6
	je .L113818
	mov r8, qword ptr [rbp - 144]
	movsxd rdi, r8d
	inc r8d
	mov qword ptr [rbp - 144], r8
	mov dword ptr [r15 + 4*rdi + 1796], esi
.L1135d2:
	inc rdx
	jmp .L11356e
.L1135d7:
	test rax, rax
	je .L113818
	mov rdx, qword ptr [rbp - 144]
	test ebx, ebx
	mov esi, 0
	mov dword ptr [rbp - 80], r14d
	sete al
	test edx, edx
	setne cl
	cmovg esi, edx
	xor r12d, r12d
	and cl, al
	mov qword ptr [rbp - 272], rsi
	movzx r14d, cl
.L11360d:
	cmp qword ptr [rbp - 272], r12
	je .L11367a
	mov edi, dword ptr [r15 + 4*r12 + 1796]
	call classify_local_player_model
	test eax, eax
	cmove r14d, eax
	inc r12
	jmp .L11360d
.L11362e:
	cmp byte ptr [r15 + 4], 0
	jne .L113838
	mov rdi, r14
	call apply_outfit_handle_to_ped
	test eax, eax
	je .L115860
	mov rdi, qword ptr [rbp - 112]
	mov edx, dword ptr [rbp - 384]
	lea rsi, [rbp - 1344]
	mov rcx, qword ptr [rbp - 48]
	call dress_copy_with_items
	mov byte ptr [r15 + 4], 1
	mov rax, qword ptr [rip + online_player_bodies]
	inc dword ptr [rax + 103244]
	jmp .L113838
.L11367a:
	xor eax, eax
	test r14d, r14d
	je .L1136a3
	mov ecx, dword ptr [rbp - 80]
	lea rdi, [rbp - 1344]
	cmp dword ptr [r15 + 1840], ecx
	jne .L1136ac
	xor eax, eax
	cmp dword ptr [r15 + 1836], 0
	setne al
	jmp .L1136d5
.L1136a3:
	lea rdi, [rbp - 1344]
	jmp .L1136d5
.L1136ac:
	mov rcx, qword ptr [rbp - 48]
	sub ecx, dword ptr [r15 + 548]
	cmp ecx, 399
	ja .L1136d5
.L1136bf:
	mov r12, qword ptr [rbp - 152]
	mov dword ptr [rbp - 80], 0
	mov r14b, 1
	jmp .L113842
.L1136d5:
	mov esi, dword ptr [rbp - 384]
	mov dword ptr [r15 + 1844], eax
	call preload_outfit_item_assets
	mov eax, ebx
	xor r12d, r12d
	sar eax, 31
	andn eax, eax, ebx
	imul rax, rax, 12
	mov qword ptr [rbp - 232], rax
	push 1
	pop r14
.L113703:
	cmp qword ptr [rbp - 232], r12
	je .L113738
	mov edi, dword ptr [r15 + r12 + 1724]
	call does_clothing_item_exist
	test eax, eax
	je .L11372f
	mov edi, dword ptr [r15 + r12 + 1724]
	call is_local_model_category_range
	and r14d, eax
	jmp .L113732
.L11372f:
	xor r14d, r14d
.L113732:
	add r12, 12
	jmp .L113703
.L113738:
	xor r12d, r12d
.L11373b:
	cmp qword ptr [rbp - 272], r12
	je .L11376f
	mov edi, dword ptr [r15 + 4*r12 + 1796]
	call does_clothing_item_exist
	test eax, eax
	je .L113767
	mov edi, dword ptr [r15 + 4*r12 + 1796]
	call is_local_model_category_range
	and r14d, eax
	jmp .L11376a
.L113767:
	xor r14d, r14d
.L11376a:
	inc r12
	jmp .L11373b
.L11376f:
	mov r12, qword ptr [rbp - 152]
	test r14d, r14d
	setne al
	xor r14d, r14d
.L11377f:
	cmp r14d, ebx
	jge .L1137d1
	test al, 1
	je .L1137d1
	movsxd rax, r14d
	lea rdx, [r15 + 1724]
	lea rdi, [rbp - 352]
	imul rax, rax, 12
	mov rcx, qword ptr [rdx + rax]
	mov qword ptr [rbp - 352], rcx
	mov eax, dword ptr [rdx + rax + 8]
	mov dword ptr [rbp - 344], eax
	and dword ptr [rbp - 340], 0
	call start_asset_request
	cmp eax, 1
	sbb r14d, 0
	inc r14d
	mov byte ptr [r15 + 545], r14b
	jmp .L11377f
.L1137d1:
	mov rcx, qword ptr [rbp - 144]
	mov edx, dword ptr [rbp - 80]
	mov byte ptr [r15 + 546], cl
	mov rcx, qword ptr [rbp - 48]
	mov byte ptr [r15 + 547], 1
	mov dword ptr [r15 + 564], ecx
	mov dword ptr [r15 + 568], edx
	test al, 1
	je .L113810
	mov byte ptr [rbp - 272], 1
	push 15
	pop r14
	jmp .L112798
.L113810:
	mov rdi, r15
	call free_player_outfit_entries
.L113818:
	lea r14, [rbp - 1344]
.L11381f:
	mov rdi, qword ptr [rbp - 112]
	mov ecx, dword ptr [rbp - 384]
	mov rsi, r15
	mov rdx, r14
	mov r8, qword ptr [rbp - 48]
	call apply_and_cache_outfit
.L113838:
	mov r14b, 1
	mov dword ptr [rbp - 80], 0
.L113842:
	mov rdi, qword ptr [rbp - 112]
	mov bl, byte ptr [r12 + 265]
	mov rsi, r12
	mov rdx, qword ptr [rbp - 48]
	call apply_remote_outfit_step
	mov rcx, r15
	test r15, r15
	je .L1138a8
	test bl, bl
	jne .L1138a8
	cmp byte ptr [r12 + 265], 0
	je .L1138a8
	cmp byte ptr [r12 + 267], 0
	je .L1138a8
	cmp dword ptr [r12 + 268], 0
	jne .L1138a8
	and dword ptr [rcx + 8], 0
	mov eax, dword ptr [rbp - 464]
	mov byte ptr [rcx + 541], 0
	mov dword ptr [rcx + 1848], 1
	mov dword ptr [rcx + 1852], eax
.L1138a8:
	mov rsi, qword ptr [rbp - 48]
	mov bl, byte ptr [rbp - 432]
	test r14b, r14b
	mov r14d, dword ptr [rbp - 192]
	je .L1139ea
	cmp dword ptr [r12 + 288], 1
	ja .L1139ea
	mov eax, dword ptr [rcx + 1856]
	mov r15, rcx
	cmp eax, 1
	je .L113927
	test eax, eax
	jne .L1139ea
	cmp byte ptr [r12 + 267], 0
	je .L1139ea
	cmp byte ptr [r12 + 265], 0
	je .L1139ea
	cmp dword ptr [r12 + 268], 0
	je .L1139ea
	mov r15, rcx
	mov dword ptr [rcx + 1856], 1
	mov dword ptr [rcx + 1860], esi
.L113927:
	mov rdi, r12
	lea rsi, [rbp - 352]
	call read_ped_items_to_buffer
	movzx edx, byte ptr [r15 + 541]
	mov rcx, qword ptr [rbp - 352]
	mov esi, eax
	xor r8d, r8d
	xor edi, edi
	sar esi, 31
	andn esi, esi, eax
.L113954:
	cmp rdi, rdx
	je .L11399e
	mov r10d, dword ptr [r15 + 8*rdi + 892]
	cmp r10d, 1381388081
	je .L11399e
	mov r11, rcx
	xor r9d, r9d
.L113970:
	cmp rsi, r9
	je .L113989
	cmp dword ptr [r11], r10d
	je .L11398c
	cmp dword ptr [r11 + 12], r10d
	je .L11398c
	inc r9
	add r11, 16
	jmp .L113970
.L113989:
	mov r9d, esi
.L11398c:
	xor r10d, r10d
	cmp r9d, eax
	sete r10b
	inc rdi
	add r8d, r10d
	jmp .L113954
.L11399e:
	mov rsi, qword ptr [rbp - 48]
	mov ecx, esi
	sub ecx, dword ptr [r15 + 1860]
	test r8d, r8d
	je .L1139b8
	cmp ecx, 2500
	jbe .L1139d9
.L1139b8:
	mov dword ptr [r15 + 1856], 2
	lea rdi, [rip + aRvOutfitDWears]
	xor eax, eax
	movzx esi, byte ptr [r15]
	call write_log_line
	mov rsi, qword ptr [rbp - 48]
.L1139d9:
	cmp dword ptr [r15 + 1856], 2
	sete byte ptr [r12 + 266]
.L1139ea:
	test bl, bl
	je .L1139fd
	cmp byte ptr [r12 + 266], 0
	je .L113bb8
.L1139fd:
	mov ebx, dword ptr [rbp - 128]
	mov r14, qword ptr [rbp - 96]
	mov r15, qword ptr [rbp - 64]
	test ebx, ebx
	je .L113a4a
	cmp byte ptr [r12 + 266], 0
	je .L113a4a
.L113a17:
	cmp byte ptr [r12 + 30], 0
	jne .L113a4a
	xor ecx, ecx
	cmp byte ptr [r12 + 220], 0
	movzx edi, byte ptr [r15]
	mov rsi, qword ptr [r12 + 16]
	mov rdx, r12
	mov r8, r14
	sete cl
	call apply_remote_player_look
	mov byte ptr [r12 + 220], 1
.L113a4a:
	lea rax, [rip + aBodyArmsHits]
	mov qword ptr [rip + online_current_step_name], rax
	test ebx, ebx
	je .L113a9b
	cmp byte ptr [r12 + 244], 0
	jne .L113a9b
	cmp byte ptr [r12 + 266], 0
	jne .L113a85
	mov rax, qword ptr [rbp - 48]
	sub eax, dword ptr [r12 + 248]
	cmp eax, 3001
	jb .L113aa3
.L113a85:
	mov byte ptr [r12 + 244], 1
	mov rdi, r12
	push 1
	pop rsi
	call set_ped_invincible_for_sync
	jmp .L113aa3
.L113a9b:
	test ebx, ebx
	je .L113ba2
.L113aa3:
	cmp byte ptr [r12 + 266], 0
	je .L113c33
	cmp byte ptr [r15 + 7], 0
	mov esi, dword ptr [r15 + 16]
	setne al
	test esi, esi
	sete cl
	and cl, al
	cmp cl, 1
	jne .L113ad8
	xor esi, esi
	cmp dword ptr [r12 + 88], 0
	je .L113c33
.L113ad8:
	mov rdi, r12
	mov rdx, qword ptr [rbp - 48]
	call set_remote_body_weapon
	mov rcx, qword ptr [rip + online_local_packet]
	test rcx, rcx
	je .L113c33
	mov eax, eax
	lea rdx, [rip + jpt_113B04]
	movsxd rax, dword ptr [rdx + 4*rax]
	add rax, rdx
	jmp rax
	mov ebx, dword ptr [r12 + 88]
	test ebx, ebx
	je .L114581
	mov edi, ebx
	call is_known_weapon_hash
	test eax, eax
	je .L113c33
	cmp byte ptr [r12 + 42], 0
	je .L113b3e
	mov rax, qword ptr [rbp - 48]
	sub eax, dword ptr [r12 + 72]
	cmp eax, 1500
	jb .L113c33
.L113b3e:
	mov rax, qword ptr [rbp - 48]
	mov rdi, r12
	mov byte ptr [r12 + 42], 1
	mov dword ptr [r12 + 72], eax
	call get_vehicle_ped_is_in
	cmp eax, ebx
	jne .L1148d0
	mov rdi, r12
	mov byte ptr [r12 + 34], 0
	call get_entity_from_handle
	mov rdi, rax
	call has_ped_task_data
	test eax, eax
	je .L113c33
	vmovups xmm0, xmmword ptr [r12]
	mov edi, NATIVE_REFILL_AMMO_IN_CURRENT_PED_WEAPON
	lea rsi, [rbp - 1344]
	vmovaps xmmword ptr [rbp - 1344], xmm0
	push 2
	pop rdx
	call call_native_no_result_buffer
	jmp .L113c33
.L113ba2:
	mov rdi, r12
	mov rsi, r15
	xor edx, edx
	mov rcx, qword ptr [rbp - 48]
	call sync_remote_ped_health
	jmp .L113c5c
.L113bb8:
	cmp byte ptr [r12 + 265], 0
	je .L113bd2
	cmp dword ptr [r12 + 268], 0
	jne .L1139fd
.L113bd2:
	cmp dword ptr [r12 + 288], 1
	ja .L1139fd
	mov eax, esi
	sub eax, dword ptr [r12 + 272]
	cmp eax, 2500
	jb .L1139fd
	call are_outfit_functions_usable
	test eax, eax
	je .L1147e8
	mov rdi, r12
	call get_entity_from_handle
	jmp .L1147ea
	inc dword ptr [rcx + 8332]
	mov rax, qword ptr [rbp - 48]
	mov byte ptr [r12 + 42], 1
	mov dword ptr [r12 + 72], eax
.L113c25:
	mov byte ptr [r12 + 34], 0
	jmp .L113c33
	inc dword ptr [rcx + 8336]
.L113c33:
	mov ebx, dword ptr [rbp - 128]
	mov rdi, r12
	mov rsi, r15
	mov rcx, qword ptr [rbp - 48]
	mov edx, ebx
	call sync_remote_ped_health
	movzx edi, byte ptr [r15]
	call is_player_pose_missing
	test eax, eax
	jne .L113cb4
	mov rdi, r12
	call stop_body_driving
.L113c5c:
	cmp qword ptr [rip + online_local_packet], 0
	je .L113cb4
	cmp byte ptr [r15 + 2], 0
	je .L113cb4
	test ebx, ebx
	je .L113cb4
	cmp byte ptr [r12 + 30], 0
	jne .L113cb4
	mov edi, NATIVE_SET_PED_CAN_RAGDOLL
	mov rsi, r12
	push 1
	pop rdx
	call call_entity_value_native
	mov rdi, qword ptr [r12 + 16]
	mov rsi, r12
	xor edx, edx
	call task_ped_play_move
	mov rax, qword ptr [rbp - 48]
	mov byte ptr [r12 + 30], 1
	mov dword ptr [r12 + 48], eax
	mov rax, qword ptr [rip + online_local_packet]
	inc dword ptr [rax + 8356]
.L113cb4:
	test ebx, ebx
	je .L113d0f
	cmp byte ptr [r12 + 30], 0
	jne .L113d0f
	lea rax, [rip + aBodyCar]
	mov rdi, r14
	mov qword ptr [rip + online_current_step_name], rax
	movzx ecx, byte ptr [r15 + 9]
	mov rax, qword ptr [r14 + 152]
	mov rdx, qword ptr [r12 + 16]
	imul rcx, rcx, 168
	lea rsi, [rax + rcx + 16]
	mov rcx, r12
	call sync_remote_player_vehicle
	test eax, eax
	je .L113d74
	mov rdi, r12
	push 1
	pop rsi
	call restore_body_movement_rate
	mov rdi, r12
	call stop_body_driving
	jmp .L113d5a
.L113d0f:
	mov rdi, r12
	mov esi, ebx
	call restore_body_movement_rate
	cmp byte ptr [r12 + 30], 0
	mov rdi, qword ptr [rbp - 48]
	je .L113d5e
	call is_car_sync_enabled
	mov rdi, qword ptr [rbp - 48]
	test eax, eax
	je .L113d5e
	movzx edi, byte ptr [r15]
	call find_car_copy_of_player
	mov rdi, qword ptr [rbp - 48]
	test rax, rax
	je .L113d5e
	cmp byte ptr [rax + 120], 0
	jne .L113d50
	cmp byte ptr [rax + 96], 0
	je .L113d5e
.L113d50:
	mov rdi, rax
	xor esi, esi
	call set_vehicle_hidden_state
.L113d5a:
	mov rdi, qword ptr [rbp - 48]
.L113d5e:
	mov rbx, qword ptr [rip + online_player_table]
	inc r13
	mov r12d, dword ptr [rbx + 12808]
	jmp .L112315
.L113d74:
	lea rax, [rip + aBodyPlace]
	mov qword ptr [rip + online_current_step_name], rax
	mov rdi, qword ptr [r12 + 16]
	call has_vehicle_physics_type
	test eax, eax
	je .L113fe6
	movzx edi, byte ptr [r15]
	mov rsi, r15
	lea rdx, [rbp - 248]
	lea rcx, [rbp - 416]
	call sample_remote_car_pose
	test eax, eax
	je .L113fe6
	mov rax, qword ptr [rbp - 176]
	mov rsi, r12
	mov rdx, qword ptr [rbp - 48]
	lea rdi, [rax + 252]
	call apply_remote_outfit_step
	cmp byte ptr [r15 + 3], 0
	je .L113df6
	cmp dword ptr [r12 + 88], 0
	je .L113df6
	vmovss xmm0, dword ptr [r15 + 32]
	mov rdi, qword ptr [r12 + 16]
	lea rsi, [rbp - 248]
	call queue_heading_fix
.L113df6:
	lea rdi, [rbp - 416]
	call get_matrix_heading
	vmovups xmm1, xmmword ptr [r12]
	vmovss dword ptr [rbp - 128], xmm0
	vmovaps xmmword ptr [rbp - 352], xmm1
	mov rdi, qword ptr [r12 + 16]
	call get_entity_pool_byte
	lea rbx, [rbp - 352]
	cmp eax, 4
	push 2
	pop r13
	jb .L113ec0
	mov edi, NATIVE_RESURRECT_PED
	mov rsi, rbx
	mov edx, r13d
	call call_native_no_result_buffer
	mov edi, NATIVE_WAS_PED_KNOCKED_OUT
	mov rsi, rbx
	mov edx, r13d
	call call_native_no_result_buffer
	test al, 1
	je .L113e67
	mov edi, NATIVE_REMOVE_KNOCKED_OUT_STATE
	mov rsi, rbx
	mov edx, r13d
	call call_native_no_result_buffer
.L113e67:
	mov rbx, qword ptr [r12 + 16]
	mov edi, NATIVE_GET_PED_MAX_HEALTH
	lea rsi, [rbp - 352]
	mov edx, r13d
	call call_native_no_result_buffer
	mov rdi, rbx
	mov rsi, r12
	mov edx, eax
	call task_ped_play_move
	mov byte ptr [r12 + 221], 0
	mov rdi, qword ptr [r12 + 16]
	movzx ebx, byte ptr [r12 + 28]
	call get_entity_pool_byte
	mov edx, eax
	mov rsi, rbx
	lea rdi, [rip + aRvDriveBodyOfD]
	xor eax, eax
	lea rbx, [rbp - 352]
	call write_log_line
.L113ec0:
	cmp byte ptr [r12 + 221], 0
	jne .L11422d
	mov al, 1
	mov rdi, r12
	mov byte ptr [r12 + 223], al
	mov byte ptr [r12 + 221], al
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [r12 + 224], eax
	push 1
	pop rsi
	call restore_body_movement_rate
	mov rdi, qword ptr [r12 + 16]
	call get_ped_network_object
	test rax, rax
	je .L113f16
	mov rdi, r12
	lea rsi, [rbp - 248]
	call warp_remote_ped
.L113f16:
	mov rdi, r12
	call require_task_support
	test eax, eax
	je .L113f5d
	mov rsi, qword ptr [r12 + 16]
	push 3
	pop rdi
	call has_ped_task_type
	test eax, eax
	je .L113f5d
	vmovups xmm0, xmmword ptr [r12]
	mov edi, NATIVE_CLEAR_PED_TASKS_IMMEDIATELY
	mov rsi, rbx
	vmovaps xmmword ptr [rbp - 352], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 336], xmm0
	push 4
	pop rdx
	call call_native_no_result_buffer
.L113f5d:
	mov r15, rbx
	mov esi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	mov rdi, r12
	push 1
	pop rbx
	mov edx, ebx
	call call_body_toggle_native
	mov esi, NATIVE_STOP_PED_SPEAKING
	mov rdi, r12
	mov edx, ebx
	call call_body_toggle_native
	mov esi, NATIVE_FREEZE_ENTITY_POSITION
	mov rdi, r12
	mov edx, ebx
	call call_body_toggle_native
	mov rdi, r12
	xor esi, esi
	call set_body_collision_state
	mov rbx, qword ptr [r12 + 16]
	mov rsi, r15
	mov rdi, rbx
	call get_entity_coords_3d
	mov r13, qword ptr [rbp - 176]
	mov r15, qword ptr [rbp - 64]
	xor eax, eax
	add r13, 228
.L113fbe:
	cmp rax, 3
	je .L1141cf
	vmovss xmm0, dword ptr [rbp + 4*rax - 352]
	vsubss xmm0, xmm0, dword ptr [rbp + 4*rax - 248]
	vmovss dword ptr [r13 + 4*rax], xmm0
	inc rax
	jmp .L113fbe
.L113fe6:
	mov rdi, r12
	call stop_body_driving
	cmp qword ptr [rip + online_control_state], 0
	mov rbx, qword ptr [rbp - 176]
	je .L114044
	movzx edi, byte ptr [r15]
	xor esi, esi
	call find_player_vehicle_record
	mov rbx, qword ptr [rbp - 176]
	mov rdi, qword ptr [rbp - 48]
	test eax, eax
	js .L114044
	mov eax, eax
	mov rcx, qword ptr [rip + online_control_state]
	imul rax, rax, 176
	cmp byte ptr [rcx + rax + 88], 1
	ja .L113d5e
	add rcx, rax
	cmp byte ptr [rcx + 172], 0
	jne .L113d5e
.L114044:
	mov rdi, qword ptr [r12 + 16]
	lea r14, [rbp - 352]
	mov rsi, r14
	call get_entity_coords_3d
	lea rsi, [rbx + 152]
	mov rdi, r14
	call get_point_distance
	mov rax, qword ptr [rip + online_player_table]
	lea rdi, [rbx + 252]
	mov rsi, r12
	mov rdx, qword ptr [rbp - 48]
	vmaxss xmm0, xmm0, dword ptr [rax + 12900]
	vmovss dword ptr [rax + 12900], xmm0
	call apply_remote_outfit_step
	vmovsd xmm0, qword ptr [r15 + 20]
	vmovsd qword ptr [rbp - 416], xmm0
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovaps xmmword ptr [rbp - 432], xmm0
	vmovss xmm0, dword ptr [r15 + 28]
	vmovss dword ptr [rbp - 408], xmm0
	vmovss dword ptr [rbp - 136], xmm0
	vmovss xmm0, dword ptr [r15 + 40]
	vmovaps xmmword ptr [rbp - 192], xmm0
	call is_finite_float_118b6f
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 128], xmm0
	test eax, eax
	je .L114177
	vmovss xmm0, dword ptr [r15 + 44]
	vmovaps xmmword ptr [rbp - 80], xmm0
	call is_finite_float_118b6f
	test eax, eax
	je .L114177
	vmovss xmm0, dword ptr [r15 + 48]
	call is_finite_float_118b6f
	vmovaps xmm4, xmmword ptr [rbp - 112]
	test eax, eax
	je .L11417c
	vmovaps xmm5, xmmword ptr [rbp - 192]
	vmovaps xmm6, xmmword ptr [rbp - 80]
	vbroadcastss xmm1, dword ptr [rip + int_24091c]
	vbroadcastss xmm3, dword ptr [rip + int_23fd6c]
	vbroadcastss xmm2, dword ptr [rip + int_2401d4]
	vinsertps xmm0, xmm5, xmm6, 16
	vmulps xmm0, xmm0, xmm1
	vcmpltps xmm1, xmm0, xmm3
	vminps xmm0, xmm2, xmm0
	vblendvps xmm0, xmm0, xmm3, xmm1
	vaddps xmm0, xmm4, xmm0
	vmovaps xmmword ptr [rbp - 432], xmm0
	vmovlps qword ptr [rbp - 416], xmm0
	vmulss xmm0, xmm6, xmm6
	vfmadd231ss xmm0, xmm5, xmm5
	vsqrtss xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 128], xmm0
	jmp .L11417c
.L114177:
	vmovaps xmm4, xmmword ptr [rbp - 112]
.L11417c:
	vmovsd xmm0, qword ptr [rbp - 352]
	vmovss xmm2, dword ptr [rbp - 344]
	cmp byte ptr [r12 + 104], 0
	mov rdx, qword ptr [rbp - 48]
	je .L11485f
	mov eax, edx
	sub eax, dword ptr [r12 + 124]
	mov bl, 1
	cmp eax, 1000
	jb .L114861
	mov byte ptr [r12 + 104], 0
	cmp byte ptr [r12 + 37], 0
	je .L114858
	cmp byte ptr [r15 + 3], 0
	setne al
	jmp .L11485a
.L1141cf:
	mov rdi, rbx
	call get_entity_heading
	vmovaps xmm1, xmm0
	vmovss xmm0, dword ptr [rbp - 128]
	call wrap_angle_difference
	lea rbx, [rbp - 352]
	lea rsi, [rbp - 248]
	vmovss dword ptr [r12 + 240], xmm0
	mov rdi, rbx
	call get_point_distance
	vucomiss xmm0, dword ptr [rip + int_2407dc]
	jbe .L114219
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [r13], xmm0
.L114219:
	movzx esi, byte ptr [r12 + 28]
	lea rdi, [rip + aRvDriveBodyOfD_0]
	xor eax, eax
	call write_log_line
.L11422d:
	mov rax, qword ptr [rbp - 48]
	sub eax, dword ptr [r12 + 224]
	cmp eax, 250
	jae .L114297
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + online_players_int_240418]
	vmovss xmm2, dword ptr [rip + int_23fd6c]
	xor eax, eax
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vmulss xmm1, xmm0, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0x71,0xc5,0x12,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0xc0,0xc7,0x12,0x00
.endif
	vmulss xmm0, xmm1, xmm0
.L11426f:
	cmp rax, 3
	je .L1142ae
	vmovss xmm1, dword ptr [r12 + 4*rax + 228]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 248]
	vmovss dword ptr [rbp + 4*rax - 248], xmm1
	inc rax
	jmp .L11426f
.L114297:
	vmovss xmm0, dword ptr [rbp - 416]
	vmovaps xmmword ptr [rbp - 128], xmm0
	vmovss xmm0, dword ptr [rbp - 412]
	jmp .L114316
.L1142ae:
	vmulss xmm0, xmm0, dword ptr [r12 + 240]
	mov rdi, rbx
	lea rsi, [rbp - 348]
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	call sin_cos_approx
	vmovaps xmm0, xmmword ptr [rbp - 416]
	vbroadcastss xmm2, dword ptr [rbp - 352]
	vbroadcastss xmm3, dword ptr [rbp - 348]
	vxorps xmm1, xmm0, xmmword ptr [rbp - 496]
	vblendps xmm1, xmm1, xmm0, 9
	vshufps xmm1, xmm1, xmm1, 177
	vmulps xmm1, xmm2, xmm1
	vfmadd213ps xmm3, xmm0, xmm1
	vmovshdup xmm0, xmm3
	vmovaps xmmword ptr [rbp - 416], xmm3
	vmovaps xmmword ptr [rbp - 128], xmm3
.L114316:
	mov rdi, qword ptr [r12 + 16]
	lea rsi, [rbp - 480]
	vmovaps xmmword ptr [rbp - 176], xmm0
	call get_entity_coords_3d
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vmovaps xmm1, xmmword ptr [rbp - 128]
	vmovss xmm2, dword ptr [rip + int_23fd6c]
	vcvtpd2ps xmm6, xmmword ptr [r14 + 72]
	xor esi, esi
	cmp byte ptr [r14 + 59], 0
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0xad,0xb9,0x12,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0x04,0xbc,0x12,0x00
.endif
	vmovsd xmm2, qword ptr [rbp - 480]
	jne .L114378
	cmp byte ptr [r14 + 49], 0
	je .L114721
.L114378:
	movzx eax, byte ptr [r12 + 222]
	cmp esi, eax
	je .L1143a5
	mov rdi, r12
	vmovaps xmmword ptr [rbp - 64], xmm2
	call set_body_collision_state
	vcvtpd2ps xmm6, xmmword ptr [r14 + 72]
	vmovaps xmm2, xmmword ptr [rbp - 64]
	mov al, byte ptr [r12 + 222]
.L1143a5:
	test al, al
	je .L114444
	vsubps xmm0, xmm2, xmm6
	vmovsd xmm2, qword ptr [rbp - 248]
	vmulps xmm1, xmm0, xmm0
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsubps xmm2, xmm2, xmm6
	vmulps xmm4, xmm2, xmm2
	vsqrtss xmm3, xmm1, xmm1
	vmovshdup xmm4, xmm4
	vfmadd231ss xmm4, xmm2, xmm2
	vminss xmm1, xmm3, dword ptr [rip + int_2403d4]
	vsqrtss xmm4, xmm4, xmm4
	vucomiss xmm4, xmm1
	jae .L114444
	vcmpltss xmm5, xmm4, dword ptr [rip + int_240858]
	vblendvps xmm3, xmm4, xmm3, xmm5
	vucomiss xmm3, dword ptr [rip + int_240a60]
	jbe .L114444
	vmovss xmm5, dword ptr [rip + int_240858]
	vbroadcastss xmm3, xmm3
	vbroadcastss xmm1, xmm1
	vucomiss xmm5, xmm4
	seta al
	vmovd xmm4, eax
	vpbroadcastb xmm4, xmm4
	vpslld xmm4, xmm4, 31
	vblendvps xmm0, xmm2, xmm0, xmm4
	vdivps xmm0, xmm0, xmm3
	vfmadd213ps xmm1, xmm0, xmm6
	vmovlps qword ptr [rbp - 248], xmm1
.L114444:
	mov rbx, qword ptr [r12 + 16]
	lea r13, [rbp - 248]
	mov r15, r12
	lea r12, [rbp - 1344]
	lea rdx, [rbp - 416]
	vmovaps xmmword ptr [rbp - 64], xmm6
	mov rsi, r13
	mov rcx, r12
	mov rdi, rbx
	call build_world_matrix
	vmovaps xmm0, xmmword ptr [rbp - 64]
	lea rdi, [rbp - 480]
	mov rsi, r13
	vmovlps qword ptr [rbp - 512], xmm0
	vcvtsd2ss xmm0, xmm15, qword ptr [r14 + 88]
	vmovss dword ptr [rbp - 504], xmm0
	call get_point_distance
	xor r14d, r14d
	vucomiss xmm0, dword ptr [rip + int_2401d4]
	lea rdi, [rbp - 512]
	mov rsi, r13
	vmovss dword ptr [rbp - 64], xmm0
	seta byte ptr [rbp - 128]
	call get_point_distance
	mov rax, r15
	sub rax, qword ptr [rip + online_player_table]
	mov ecx, 296
	vmovss dword ptr [rbp - 176], xmm0
	cqo
	idiv rcx
	mov edi, eax
	call is_player_turn_this_frame
	add rbx, 64
	mov dword ptr [rbp - 112], eax
	mov rdi, r12
	mov rsi, rbx
	push 64
	pop rdx
	call memcmp
	vmovss xmm0, dword ptr [rip + int_23ffcc]
	xor ebx, ebx
	mov r12, r15
	mov r15b, byte ptr [r15 + 223]
	vucomiss xmm0, dword ptr [rbp - 176]
	seta sil
	push 1
	pop rcx
	mov r13, qword ptr [rbp - 88]
	ja .L114693
	mov byte ptr [rbp - 192], sil
	lea rdi, [rbp - 352]
	lea rsi, [rbp - 224]
	mov dword ptr [rbp - 176], eax
	call get_camera_ray
	push 1
	pop rcx
	test eax, eax
	je .L114686
	xor eax, eax
.L114553:
	cmp rax, 3
	je .L114611
	vmovss xmm0, dword ptr [rbp + 4*rax - 248]
	vcvtsd2ss xmm1, xmm15, qword ptr [rbp + 8*rax - 352]
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp + 4*rax - 364], xmm0
	inc rax
	jmp .L114553
.L114581:
	cmp byte ptr [r12 + 42], 0
	je .L11459d
	mov rax, qword ptr [rbp - 48]
	sub eax, dword ptr [r12 + 72]
	cmp eax, 1500
	jb .L113c33
.L11459d:
	mov rax, qword ptr [rbp - 48]
	mov rdi, r12
	mov byte ptr [r12 + 42], 1
	mov dword ptr [r12 + 72], eax
	call get_vehicle_ped_is_in
	cmp eax, 2725352035
	je .L113c25
	test eax, eax
	je .L113c25
	mov edi, eax
	call is_known_weapon_hash
	test eax, eax
	je .L113c25
	mov al, byte ptr [r12 + 34]
	cmp al, 5
	ja .L113c33
	inc al
	mov rdi, r12
	mov esi, 1435859023
	mov byte ptr [r12 + 34], al
	mov rax, qword ptr [rip + online_local_packet]
	inc dword ptr [rax + 8344]
	call equip_body_weapon_object
	mov rdi, r12
	call force_body_motion_state
	jmp .L113c33
.L114611:
	vmovss xmm1, dword ptr [rbp - 360]
	vmovss xmm0, dword ptr [rbp - 364]
	and qword ptr [rbp - 456], 0
	and dword ptr [rbp - 448], 0
	lea rdi, [rbp - 364]
	lea rsi, [rbp - 456]
	vmulss xmm1, xmm1, dword ptr [rbp - 220]
	vfmadd231ss xmm1, xmm0, dword ptr [rbp - 224]
	vmovss xmm0, dword ptr [rbp - 356]
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 216]
	vmovss dword ptr [rbp - 432], xmm0
	call get_point_distance
	vmulss xmm0, xmm0, dword ptr [rip + int_240980]
	vmovss xmm1, dword ptr [rbp - 432]
	xor ecx, ecx
	vucomiss xmm1, xmm0
	seta cl
.L114686:
	mov eax, dword ptr [rbp - 176]
	mov sil, byte ptr [rbp - 192]
.L114693:
	vmovss xmm0, dword ptr [rbp - 64]
	mov dl, byte ptr [rbp - 128]
	vucomiss xmm0, dword ptr [rip + int_2401d4]
	mov r14b, dl
	ja .L1146bd
	mov edx, dword ptr [rbp - 112]
	mov bl, sil
	test eax, eax
	setne sil
	or edx, ebx
	je .L1146eb
	or r15b, sil
	je .L1146eb
.L1146bd:
	mov rdi, qword ptr [r12 + 16]
	lea rsi, [rbp - 1344]
	push 3
	pop rdx
	mov ecx, r14d
	call set_body_physics_mode
	xor eax, eax
.L1146d6:
	mov r14, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 48]
	mov byte ptr [r12 + 223], al
	jmp .L113d5e
.L1146eb:
	or ecx, ebx
	or ecx, dword ptr [rbp - 112]
	lea rsi, [rbp - 1344]
	je .L114717
	mov rdi, qword ptr [r12 + 16]
	xor edx, edx
	test eax, eax
	mov ecx, r14d
	mov ebx, eax
	setne dl
	inc edx
	call set_body_physics_mode
	mov al, 1
	test ebx, ebx
	jne .L1146d6
.L114717:
	mov al, byte ptr [r12 + 223]
	jmp .L1146d6
.L114721:
	cmp byte ptr [r14 + 50], 0
	je .L114378
	vucomiss xmm0, dword ptr [rip + int_23ffdc]
	jbe .L114378
	cmp byte ptr [r15 + 2], 0
	jne .L114378
	vcvtsd2ss xmm0, xmm15, qword ptr [r14 + 88]
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovss xmm3, dword ptr [rip + int_240354]
	vsubss xmm0, xmm0, dword ptr [rbp - 472]
	vandps xmm0, xmm0, xmm1
	vucomiss xmm3, xmm0
	jbe .L114378
	vsubps xmm0, xmm6, xmm2
	xor eax, eax
	cmp byte ptr [r12 + 222], 0
	vmulps xmm1, xmm0, xmm0
	setne cl
	sete dl
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vucomiss xmm0, dword ptr [rip + int_2403d4]
	setbe dil
	test dil, dl
	jne .L114378
	mov al, cl
	lea rdx, [rip + online_players_data_242d90]
	vmovss xmm1, dword ptr [rdx + 4*rax]
	vucomiss xmm1, xmm0
	jbe .L114378
	movzx ecx, byte ptr [r15 + 9]
	mov rax, qword ptr [r14 + 152]
	xor esi, esi
	imul rcx, rcx, 168
	cmp byte ptr [rax + rcx + 31], 0
	sete sil
	jmp .L114378
.L1147e8:
	xor eax, eax
.L1147ea:
	mov ecx, dword ptr [r12 + 288]
	test ecx, ecx
	sete dl
	test rax, rax
	setne sil
	and sil, dl
	cmp sil, 1
	jne .L114908
	mov rdi, rax
	call get_entity_model_hash
	mov rcx, qword ptr [rbp - 176]
	mov rdi, rax
	lea r15, [rcx + 276]
	mov rsi, r15
	call prepare_saved_outfit_handle
	test eax, eax
	je .L114900
	mov rdi, r15
	push 40
	pop rsi
	call request_outfit_from_cache
	test eax, eax
	je .L114900
	mov dword ptr [r12 + 288], 1
	jmp .L114911
.L114858:
	xor eax, eax
.L11485a:
	mov byte ptr [r12 + 37], al
.L11485f:
	xor ebx, ebx
.L114861:
	vmovshdup xmm1, xmm0
	vmovaps xmmword ptr [rbp - 112], xmm0
	vsubps xmm0, xmm0, xmm4
	mov rax, r15
	add r15, 20
	vmovaps xmmword ptr [rbp - 80], xmm1
	cmp byte ptr [rax + 2], 0
	vmulps xmm1, xmm0, xmm0
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vmovss dword ptr [rbp - 192], xmm0
	jne .L114fdc
	cmp byte ptr [rax + 7], 0
	jne .L114fdc
	cmp byte ptr [rax + 4], 0
	mov qword ptr [rbp - 144], r15
	setne r14b
	je .L114997
.L1148bc:
	cmp byte ptr [r12 + 32], 0
	je .L114a7c
	mov r15, r12
	jmp .L114ab5
.L1148d0:
	mov al, byte ptr [r12 + 34]
	cmp al, 5
	ja .L113c33
	inc al
	mov rdi, r12
	mov esi, ebx
	mov byte ptr [r12 + 34], al
	mov rax, qword ptr [rip + online_local_packet]
	inc dword ptr [rax + 8340]
	call equip_body_weapon_object
	jmp .L113c33
.L114900:
	mov ecx, dword ptr [r12 + 288]
.L114908:
	cmp ecx, 1
	jne .L1139fd
.L114911:
	mov rax, qword ptr [rbp - 176]
	lea r15, [rax + 276]
	mov rdi, r15
	call apply_outfit_handle_to_ped
	test eax, eax
	je .L1139fd
	mov rdi, r12
	mov rsi, r15
	xor edx, edx
	call apply_outfit_to_ped_11aab8
	test eax, eax
	je .L1139fd
	cmp byte ptr [rbp - 80], 0
	lea rdx, [rip + aHisListHasNotC]
	mov dword ptr [r12 + 288], 2
	mov byte ptr [r12 + 266], 1
	jne .L114981
	cmp byte ptr [r12 + 264], 0
	lea rdx, [rip + aHisOwnLoad]
	lea rax, [rip + aNoOutfitLeftFo]
	cmove rdx, rax
.L114981:
	lea rdi, [rip + aRvOutfitDStand]
	mov esi, r14d
	xor eax, eax
	call write_log_line
	jmp .L1139fd
.L114997:
	mov rax, qword ptr [rbp - 64]
	mov r15, r12
	mov r12b, 1
	cmp byte ptr [rax + 5], 0
	jne .L114ab8
	vmovss xmm0, dword ptr [rax + 48]
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vandps xmm0, xmm0, xmm1
	vucomiss xmm0, dword ptr [rip + int_23ff68]
	ja .L114ab8
	mov rax, qword ptr [rbp - 64]
	mov r12, r15
	mov al, byte ptr [rax + 6]
	cmp al, byte ptr [r15 + 36]
	jne .L1149ed
	mov eax, edx
	sub eax, dword ptr [r12 + 84]
	cmp eax, 1000
	jb .L114a77
.L1149ed:
	mov rdi, r12
	vmovss dword ptr [rbp - 112], xmm2
	call is_ped_shooting_native
	mov rdi, qword ptr [rbp - 64]
	cmp eax, 2
	setae sil
	mov cl, byte ptr [rdi + 6]
	movzx edx, cl
	cmp eax, edx
	sete al
	or al, sil
	jne .L114a5a
	vmovups xmm0, xmmword ptr [r12]
	mov edi, NATIVE_SET_PED_MODE_TYPE
	lea rsi, [rbp - 1344]
	vmovaps xmmword ptr [rbp - 1344], xmm0
	mov qword ptr [rbp - 1328], rdx
	and qword ptr [rbp - 1320], 0
	push 4
	pop rdx
	call call_native_no_result_buffer
	mov rax, qword ptr [rip + online_player_table]
	mov rdi, qword ptr [rbp - 64]
	inc dword ptr [rax + 12888]
	mov cl, byte ptr [rdi + 6]
.L114a5a:
	mov rdx, qword ptr [rbp - 48]
	vmovss xmm2, dword ptr [rbp - 112]
	mov byte ptr [r12 + 36], cl
	mov dword ptr [r12 + 84], edx
	cmp byte ptr [rdi + 4], 0
	jne .L1148bc
.L114a77:
	xor r12d, r12d
	jmp .L114ab8
.L114a7c:
	mov esi, NATIVE_TASK_JUMP
	mov rdi, r12
	xor edx, edx
	vmovss dword ptr [rbp - 112], xmm2
	call call_native_if_allowed
	mov rax, qword ptr [rip + online_player_table]
	vmovss xmm2, dword ptr [rbp - 112]
	mov rdx, qword ptr [rbp - 48]
	mov r15, r12
	inc dword ptr [rax + 12856]
	xor eax, eax
	mov byte ptr [r12 + 39], al
	mov byte ptr [r12 + 37], al
.L114ab5:
	mov r12d, r14d
.L114ab8:
	mov rax, qword ptr [rbp - 64]
	mov al, byte ptr [rax + 5]
	test al, al
	je .L114b0b
	cmp byte ptr [r15 + 33], 0
	mov r14d, 0
	jne .L114b0d
	mov esi, NATIVE_TASK_CLIMB
	mov rdi, r15
	xor edx, edx
	vmovss dword ptr [rbp - 112], xmm2
	call call_native_if_allowed
	mov rax, qword ptr [rip + online_player_table]
	vmovss xmm2, dword ptr [rbp - 112]
	mov rdx, qword ptr [rbp - 48]
	inc dword ptr [rax + 12860]
	mov rax, qword ptr [rbp - 64]
	mov byte ptr [r15 + 39], r14b
	mov byte ptr [r15 + 37], r14b
	mov al, byte ptr [rax + 5]
	jmp .L114b0d
.L114b0b:
	xor eax, eax
.L114b0d:
	vmovaps xmm0, xmmword ptr [rbp - 128]
	mov rcx, qword ptr [rbp - 64]
	mov rsi, r15
	vucomiss xmm0, dword ptr [rip + int_240138]
	mov cl, byte ptr [rcx + 4]
	mov byte ptr [r15 + 32], cl
	mov ecx, r12d
	mov byte ptr [r15 + 33], al
	setbe al
	xor cl, 1
	test al, cl
	jne .L114b3d
	mov byte ptr [rsi + 31], 0
.L114b3d:
	vsubss xmm0, xmm2, dword ptr [rbp - 136]
	mov r15, qword ptr [rbp - 144]
	lea r14, [rbp - 1344]
	vxorps xmm1, xmm0, xmmword ptr [rbp - 496]
	vmaxss xmm0, xmm1, xmm0
	vucomiss xmm0, dword ptr [rip + int_24091c]
	vmovss xmm1, dword ptr [rip + int_2407dc]
	setbe al
	vucomiss xmm1, dword ptr [rbp - 192]
	jbe .L114b8f
	or r12b, al
	jne .L114b8f
	cmp byte ptr [rsi + 40], 0
	mov rax, rsi
	je .L114b98
	mov eax, dword ptr [rax + 64]
	jmp .L114ba1
.L114b8f:
	mov r12, rsi
	mov byte ptr [rsi + 40], 0
	jmp .L114bd8
.L114b98:
	mov byte ptr [rax + 40], 1
	mov dword ptr [rax + 64], edx
	mov eax, edx
.L114ba1:
	mov ecx, edx
	mov r12, rsi
	sub ecx, eax
	cmp ecx, 399
	jbe .L114bd8
	cmp byte ptr [r12 + 41], 0
	je .L114bfe
	mov eax, edx
	sub eax, dword ptr [r12 + 68]
	cmp eax, 1999
	ja .L114bfe
	vmovss xmm0, dword ptr [rip + int_240138]
	vucomiss xmm0, dword ptr [rbp - 128]
	setae al
	jmp .L114c00
.L114bd8:
	cmp byte ptr [r12 + 31], 0
	je .L114c5f
	vucomiss xmm0, dword ptr [rip + int_240234]
	ja .L114c1d
	vmovss xmm0, dword ptr [rbp - 192]
	vucomiss xmm0, dword ptr [rip + int_2407e0]
	ja .L114c1d
	jmp .L114c5f
.L114bfe:
	xor eax, eax
.L114c00:
	mov byte ptr [r12 + 31], al
	mov byte ptr [r12 + 41], 1
	mov dword ptr [r12 + 68], edx
	mov rax, qword ptr [rip + online_player_table]
	inc dword ptr [rax + 12864]
.L114c1d:
	mov rdi, r12
	mov rsi, r15
	call warp_remote_ped
	mov rax, qword ptr [rbp - 64]
	mov rdi, r12
	vmovss xmm0, dword ptr [rax + 32]
	call set_ped_heading
	mov eax, dword ptr [r15 + 8]
	mov rdx, qword ptr [rbp - 48]
	mov dword ptr [rbp - 344], eax
	mov rax, qword ptr [r15]
	mov qword ptr [rbp - 352], rax
	and dword ptr [r12 + 37], 0
	vmovss xmm2, dword ptr [rbp - 344]
.L114c5f:
	vmovaps xmm0, xmmword ptr [rbp - 128]
	vmovss xmm1, dword ptr [rbp - 192]
	vbroadcastss xmm3, dword ptr [rip + int_240984]
	vaddss xmm0, xmm0, dword ptr [rip + int_240034]
	vucomiss xmm1, xmm0
	ja .L114ca4
	mov rax, qword ptr [rbp - 64]
	vsubss xmm1, xmm2, dword ptr [rax + 28]
	vandps xmm1, xmm1, xmm3
	vucomiss xmm1, dword ptr [rip + int_2407dc]
	ja .L114ca4
	mov byte ptr [r12 + 38], 0
	xor eax, eax
	jmp .L114ccd
.L114ca4:
	cmp byte ptr [r12 + 38], 0
	je .L114cb3
	mov eax, dword ptr [r12 + 56]
	jmp .L114cc0
.L114cb3:
	mov eax, edx
	mov byte ptr [r12 + 38], 1
	mov dword ptr [r12 + 56], edx
.L114cc0:
	mov ecx, edx
	sub ecx, eax
	cmp ecx, 2000
	setae al
.L114ccd:
	vmovss xmm1, dword ptr [rip + int_23fe10]
	vmovss xmm2, dword ptr [rbp - 192]
	vaddss xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 384], xmm3
	vmaxss xmm0, xmm1, xmm0
	vucomiss xmm2, xmm0
	ja .L114cf7
	test al, al
	je .L114d41
.L114cf7:
	mov rdi, r12
	mov rsi, r15
	call warp_remote_ped
	mov rax, qword ptr [rbp - 64]
	mov rdi, r12
	vmovss xmm0, dword ptr [rax + 32]
	call set_ped_heading
	mov eax, dword ptr [r15 + 8]
	mov dword ptr [rbp - 344], eax
	mov rax, qword ptr [r15]
	mov qword ptr [rbp - 352], rax
	mov byte ptr [r12 + 39], 0
	and word ptr [r12 + 37], 0
	mov rax, qword ptr [rip + online_player_table]
	inc dword ptr [rax + 12868]
.L114d41:
	vmovsd xmm0, qword ptr [rbp - 352]
	mov rax, qword ptr [rbp - 64]
	mov ecx, ebx
	not cl
	vsubss xmm2, xmm0, dword ptr [rax + 20]
	cmp byte ptr [rax + 3], 0
	vmovshdup xmm1, xmm0
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovaps xmmword ptr [rbp - 80], xmm1
	vsubss xmm1, xmm1, dword ptr [rax + 24]
	sete al
	test cl, al
	jne .L114d9b
	vmovss dword ptr [rbp - 192], xmm2
	vmovss dword ptr [rbp - 272], xmm1
	call is_body_task_feature_enabled
	vmovss xmm1, dword ptr [rbp - 272]
	vmovss xmm2, dword ptr [rbp - 192]
	jmp .L114d9d
.L114d9b:
	xor eax, eax
.L114d9d:
	vmulss xmm0, xmm1, xmm1
	vmovaps xmm1, xmmword ptr [rbp - 128]
	vcmpnltss xmm1, xmm1, dword ptr [rip + int_2407e0]
	vfmadd213ss xmm2, xmm2, xmm0
	vsqrtss xmm0, xmm2, xmm2
	vmovss dword ptr [rbp - 192], xmm0
	vcmpnless xmm0, xmm0, dword ptr [rip + int_23ff64]
	vorps xmm0, xmm1, xmm0
	vmovd ecx, xmm0
	or cl, al
	test cl, 1
	je .L114de8
	mov eax, 219
	mov byte ptr [r12 + 39], 0
	jmp .L114fd7
.L114de8:
	mov rdi, qword ptr [r12 + 16]
	call get_entity_heading
	mov rax, qword ptr [rbp - 64]
	vmovd xmm1, dword ptr [rax + 32]
	vmovd dword ptr [rbp - 232], xmm1
	call wrap_angle_difference
	vmovaps xmm2, xmmword ptr [rbp - 384]
	cmp byte ptr [r12 + 218], 0
	vandps xmm0, xmm0, xmm2
	vmovaps xmmword ptr [rbp - 272], xmm0
	je .L114e6c
	vucomiss xmm0, dword ptr [rip + online_players_int_240204]
	mov rsi, qword ptr [rbp - 48]
	jbe .L114e9f
	vmovss xmm0, dword ptr [r12 + 208]
	vmovd xmm1, dword ptr [rbp - 232]
	call wrap_angle_difference
	vandps xmm0, xmm0, xmmword ptr [rbp - 384]
	mov rsi, qword ptr [rbp - 48]
	vucomiss xmm0, dword ptr [rip + online_players_int_240204]
	vmovaps xmm0, xmmword ptr [rbp - 272]
	ja .L114e7a
	jmp .L114ea8
.L114e6c:
	vucomiss xmm0, dword ptr [rip + online_players_int_240204]
	mov rsi, qword ptr [rbp - 48]
	jbe .L114e9f
.L114e7a:
	vmovd xmm1, dword ptr [rbp - 232]
	mov byte ptr [r12 + 218], 1
	mov dword ptr [r12 + 212], esi
	vmovd dword ptr [r12 + 208], xmm1
	jmp .L114ea8
.L114e9f:
	mov byte ptr [r12 + 218], 0
.L114ea8:
	cmp byte ptr [r12 + 39], 0
	je .L114ef6
	vucomiss xmm0, dword ptr [rip + online_players_int_240204]
	mov edx, esi
	seta al
	sub edx, dword ptr [r12 + 60]
	cmp edx, 500
	setae cl
	cmp edx, 1999
	ja .L114ef6
	and al, cl
	jne .L114ef6
	vucomiss xmm0, dword ptr [rip + online_players_int_240204]
	ja .L114fdc
	cmp byte ptr [r12 + 219], 0
	je .L114fdc
	jmp .L114f71
.L114ef6:
	vucomiss xmm0, dword ptr [rip + online_players_int_240204]
	jbe .L114f71
	mov eax, esi
	sub eax, dword ptr [r12 + 212]
	cmp eax, 2000
	setb byte ptr [r12 + 219]
	jae .L114f7a
	vmovd xmm1, dword ptr [rbp - 232]
	vmovups xmm0, xmmword ptr [r12]
	mov rdi, r12
	vmovd eax, xmm1
	vmovaps xmmword ptr [rbp - 1344], xmm0
	mov qword ptr [rbp - 1328], rax
	mov qword ptr [rbp - 1320], 1000
	call require_task_support
	test eax, eax
	je .L114f62
	mov edi, NATIVE_TASK_ACHIEVE_HEADING
	mov rsi, r14
	push 4
	pop rdx
	call call_native_no_result_buffer
.L114f62:
	mov rax, qword ptr [rip + online_player_table]
	inc dword ptr [rax + 12892]
	jmp .L114fc5
.L114f71:
	mov byte ptr [r12 + 219], 0
.L114f7a:
	mov esi, NATIVE_TASK_STAND_STILL
	mov edx, 2600
	mov rdi, r12
	call call_native_if_allowed
	mov rax, qword ptr [rip + online_player_table]
	vmovaps xmm0, xmmword ptr [rbp - 272]
	inc dword ptr [rax + 12872]
	vucomiss xmm0, dword ptr [rip + online_players_int_240204]
	jbe .L114fc5
	mov rax, qword ptr [rbp - 64]
	mov rdi, r12
	vmovss xmm0, dword ptr [rax + 32]
	call set_ped_heading
	mov byte ptr [r12 + 218], 0
.L114fc5:
	mov rax, qword ptr [rbp - 48]
	mov byte ptr [r12 + 39], 1
	mov dword ptr [r12 + 60], eax
	push 37
	pop rax
.L114fd7:
	mov byte ptr [r12 + rax], 0
.L114fdc:
	mov r14b, byte ptr [r12 + 39]
	call is_body_task_feature_enabled
	mov rcx, qword ptr [rbp - 64]
	mov cl, byte ptr [rcx + 3]
	test eax, eax
	je .L114ffa
	test cl, cl
	setne al
	or bl, al
	jmp .L114ffc
.L114ffa:
	xor ebx, ebx
.L114ffc:
	mov rdx, qword ptr [rbp - 176]
	mov rax, qword ptr [rbp - 48]
	test cl, cl
	je .L115038
	cmp dword ptr [r12 + 88], 0
	je .L115038
	mov rax, qword ptr [rbp - 64]
	mov rdi, qword ptr [r12 + 16]
	lea rsi, [rbp - 352]
	vmovss xmm0, dword ptr [rax + 32]
	call queue_heading_fix
	mov rdx, qword ptr [rbp - 176]
	mov rax, qword ptr [rbp - 48]
.L115038:
	test bl, bl
	je .L11506d
	mov rcx, qword ptr [rbp - 64]
	mov bl, byte ptr [rcx + 3]
	test bl, bl
	je .L1151c5
	cmp byte ptr [rcx + 8], 0
	lea r14, [rbp - 224]
	mov qword ptr [rbp - 152], r12
	je .L1151f8
	vmovss xmm0, dword ptr [rcx + 52]
	jmp .L1151fc
.L11506d:
	vmovaps xmm0, xmmword ptr [rbp - 128]
	vucomiss xmm0, dword ptr [rip + int_2407e0]
	jb .L1150a3
	test r14b, r14b
	jne .L1150a3
	mov rcx, qword ptr [rbp - 64]
	cmp byte ptr [rcx + 4], 0
	jne .L1150a3
	mov rcx, qword ptr [rbp - 64]
	cmp byte ptr [rcx + 5], 0
	jne .L1150a3
	mov rcx, qword ptr [rbp - 64]
	cmp byte ptr [rcx + 7], 0
	je .L115524
.L1150a3:
	vmovss xmm0, dword ptr [rip + int_2407e0]
	vucomiss xmm0, dword ptr [rbp - 128]
	jbe .L11546a
	test r14b, r14b
	jne .L11546a
	mov rcx, qword ptr [rbp - 64]
	cmp byte ptr [rcx + 4], 0
	jne .L11546a
	mov rcx, qword ptr [rbp - 64]
	cmp byte ptr [rcx + 5], 0
	jne .L11546a
	mov rcx, qword ptr [rbp - 64]
	cmp byte ptr [rcx + 7], 0
	jne .L11546a
	mov rcx, qword ptr [rbp - 64]
	vmovaps xmm3, xmmword ptr [rbp - 80]
	vmovaps xmm2, xmmword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rcx + 24]
	vmovss xmm0, dword ptr [rcx + 20]
	vsubss xmm3, xmm3, xmm1
	vsubss xmm2, xmm2, xmm0
	vmulss xmm3, xmm3, xmm3
	vfmadd231ss xmm3, xmm2, xmm2
	vsqrtss xmm2, xmm3, xmm3
	vucomiss xmm2, dword ptr [rip + int_24091c]
	jbe .L11546a
	cmp byte ptr [r12 + 37], 0
	je .L115147
	cmp byte ptr [r12 + 216], 0
	jne .L115147
	sub eax, dword ptr [r12 + 52]
	cmp eax, 2999
	jbe .L115819
.L115147:
	vmovss xmm0, dword ptr [rip + int_2407dc]
	vbroadcastss xmm1, dword ptr [rip + int_2401d4]
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	mov rax, qword ptr [rbp - 64]
	mov rdi, r12
	mov rsi, r15
	vcmpltss xmm0, xmm0, dword ptr [rbp - 192]
	vblendvps xmm0, xmm2, xmm1, xmm0
	vmovd xmm1, dword ptr [rax + 32]
	call task_ped_go_to_point_146042
	mov eax, dword ptr [r15 + 8]
	mov dword ptr [r12 + 172], eax
	mov rax, qword ptr [r15]
	mov qword ptr [r12 + 164], rax
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [r12 + 52], eax
	mov byte ptr [r12 + 37], 1
	mov byte ptr [r12 + 216], 0
	mov rax, qword ptr [rip + online_player_table]
	inc dword ptr [rax + 12844]
	jmp .L11546a
.L1151c5:
	mov eax, dword ptr [r12 + 140]
	mov r14, rcx
	lea rdi, [rbp - 364]
	lea r15, [rbp - 456]
	mov dword ptr [rbp - 1336], eax
	mov rax, qword ptr [r12 + 132]
	mov qword ptr [rbp - 1344], rax
	jmp .L1152bc
.L1151f8:
	vxorps xmm0, xmm0, xmm0
.L1151fc:
	vmovss dword ptr [rbp - 192], xmm0
	vmovss xmm0, dword ptr [rcx + 32]
	lea rsi, [rbp - 364]
	mov rdi, r14
	mov r14, rcx
	mov r12, rsi
	call sin_cos_approx
	vmovss xmm0, dword ptr [rbp - 192]
	lea r15, [rbp - 456]
	lea rsi, [rbp - 248]
	mov rdi, r15
	call sin_cos_approx
	vmovss xmm0, dword ptr [rbp - 248]
	vmovss xmm2, dword ptr [rbp - 224]
	mov rdi, r12
	mov r12, qword ptr [rbp - 152]
	mov rdx, qword ptr [rbp - 176]
	vxorps xmm1, xmm0, xmmword ptr [rbp - 496]
	vinsertps xmm1, xmm1, dword ptr [rbp - 364], 28
	vinsertps xmm0, xmm2, xmm0, 16
	vmulps xmm0, xmm0, xmm1
	vbroadcastss xmm1, dword ptr [rip + int_2402c8]
	vfmadd213ps xmm0, xmm1, xmmword ptr [rbp - 432]
	vmovss xmm1, dword ptr [rip + int_2402c8]
	vmovlps qword ptr [rbp - 1344], xmm0
	vmovss xmm0, dword ptr [rbp - 136]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ff64]
	vfmadd231ss xmm0, xmm1, dword ptr [rbp - 456]
	vmovss dword ptr [rbp - 1336], xmm0
.L1152bc:
	lea rax, [r14 + 32]
	lea rcx, [rdx + 148]
	test bl, bl
	mov rsi, r15
	mov r15, rdx
	cmove rax, rcx
	vmovss xmm0, dword ptr [rax]
	call sin_cos_approx
	vmovss xmm0, dword ptr [rip + int_2407e0]
	vbroadcastss xmm1, dword ptr [rip + int_24033c]
	lea rbx, [rbp - 416]
	lea rax, [rbp - 224]
	mov r14b, 1
	vucomiss xmm0, dword ptr [rbp - 128]
	vmovss xmm0, dword ptr [rbp - 364]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 496]
	vinsertps xmm0, xmm0, dword ptr [rbp - 456], 28
	vfmadd213ps xmm0, xmm1, xmmword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rbp - 344]
	cmova rbx, rax
	vmovlps qword ptr [rbp - 224], xmm0
	vmovss dword ptr [rbp - 216], xmm1
	cmp byte ptr [r12 + 43], 0
	je .L115382
	lea rdi, [r15 + 176]
	lea rsi, [rbp - 1344]
	call get_point_distance
	vucomiss xmm0, dword ptr [rip + int_23ff68]
	ja .L115382
	add r15, 188
	mov rsi, rbx
	mov rdi, r15
	call get_point_distance
	vucomiss xmm0, dword ptr [rip + int_23ff64]
	seta r14b
.L115382:
	cmp byte ptr [r12 + 37], 0
	mov rax, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 64]
	je .L1153b3
	mov ecx, eax
	sub ecx, dword ptr [r12 + 52]
	cmp ecx, 350
	setae al
	cmp ecx, 2999
	ja .L1153b3
	and r14b, al
	je .L11546a
.L1153b3:
	mov eax, dword ptr [rbp - 1336]
	vmovss xmm0, dword ptr [rip + int_2407e0]
	vucomiss xmm0, dword ptr [rbp - 128]
	mov dword ptr [r12 + 184], eax
	mov rax, qword ptr [rbp - 1344]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [r12 + 176], rax
	mov rax, qword ptr [rbx]
	mov qword ptr [r12 + 188], rax
	mov eax, dword ptr [rbx + 8]
	mov dword ptr [r12 + 196], eax
	mov byte ptr [r12 + 43], 1
	ja .L115416
	vmovss xmm1, dword ptr [rdx + 36]
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm1, xmm0
	jbe .L115416
	vmovaps xmm0, xmm1
.L115416:
	mov rdi, r12
	mov rsi, rbx
	lea rdx, [rbp - 1344]
	call task_body_move_to_point
	mov eax, dword ptr [rbp - 408]
	mov dword ptr [r12 + 172], eax
	mov rax, qword ptr [rbp - 416]
	mov qword ptr [r12 + 164], rax
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [r12 + 52], eax
	mov byte ptr [r12 + 37], 1
	mov byte ptr [r12 + 216], 2
	mov rax, qword ptr [rip + online_player_table]
	inc dword ptr [rax + 12852]
.L11546a:
	mov rdi, r12
	push 1
	pop rsi
	call restore_body_movement_rate
.L115475:
	mov rcx, qword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 48]
	cmp byte ptr [rcx + 3], 0
	je .L1154a9
	vmovss xmm0, dword ptr [rcx + 32]
	mov eax, dword ptr [rbp - 460]
	vmovss dword ptr [r12 + 148], xmm0
	mov dword ptr [r12 + 80], eax
	mov byte ptr [r12 + 44], 1
	jmp .L1154ba
.L1154a9:
	cmp byte ptr [r12 + 44], 0
	je .L113d5e
	mov eax, dword ptr [r12 + 80]
.L1154ba:
	cmp edi, eax
	js .L1154c9
	mov byte ptr [r12 + 44], 0
	jmp .L113d5e
.L1154c9:
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vsubss xmm1, xmm1, dword ptr [rcx + 24]
	vsubss xmm0, xmm0, dword ptr [rcx + 20]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm1, xmm0
	jb .L113d5e
	vmovss xmm0, dword ptr [r12 + 148]
	mov rdi, r12
	call set_ped_heading
	mov rax, qword ptr [rip + online_player_table]
	mov rdi, qword ptr [rbp - 48]
	inc dword ptr [rax + 12848]
	jmp .L113d5e
.L115524:
	vmovaps xmm2, xmmword ptr [rbp - 128]
	vmovss xmm0, dword ptr [rip + int_2408c4]
	vpxor xmm1, xmm1, xmm1
	mov r15, qword ptr [rbp - 64]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0xf6,0xab,0x12,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0x49,0xae,0x12,0x00
.endif
	lea rdi, [r15 + 40]
	vcmpltss xmm1, xmm1, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_240138]
	vblendvps xmm0, xmm2, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd18]
	vbroadcastss xmm2, dword ptr [rip + int_23ff68]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23ff68]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovaps xmmword ptr [rbp - 192], xmm0
	call get_heading_from_vector
	vmovsd xmm1, qword ptr [r15 + 40]
	vbroadcastss xmm2, dword ptr [rbp - 128]
	vmovss dword ptr [rbp - 176], xmm0
	vmovsd xmm0, qword ptr [r15 + 20]
	lea r14, [rbp - 1344]
	vdivps xmm2, xmm1, xmm2
	vbroadcastss xmm1, dword ptr [rbp - 192]
	vfmadd213ps xmm1, xmm2, xmm0
	vmovaps xmmword ptr [rbp - 192], xmm2
	vmovlps qword ptr [rbp - 1344], xmm1
	vmovss xmm0, dword ptr [r15 + 28]
	vmovss dword ptr [rbp - 1336], xmm0
	cmp byte ptr [r12 + 37], 0
	je .L11563d
	cmp byte ptr [r12 + 216], 1
	jne .L11563d
	vmovss xmm1, dword ptr [r12 + 204]
	mov rax, qword ptr [rbp - 48]
	vmovss xmm0, dword ptr [r12 + 200]
	mov ebx, eax
	sub ebx, dword ptr [r12 + 52]
	vmovss dword ptr [rbp - 432], xmm1
	vmovss xmm1, dword ptr [r15 + 36]
	vmovss dword ptr [rbp - 136], xmm1
	vmovss xmm1, dword ptr [rbp - 176]
	call wrap_angle_difference
	cmp ebx, 999
	jbe .L1157d4
.L11563d:
	vmovss xmm0, dword ptr [r15 + 36]
	vmovss xmm1, dword ptr [rip + int_240730]
	mov rdi, r12
	mov rsi, r14
	call task_ped_go_to_point_146042
	mov eax, dword ptr [rbp - 1336]
	vmovss xmm0, dword ptr [rbp - 176]
	mov cl, 1
	mov dword ptr [r12 + 172], eax
	mov rax, qword ptr [rbp - 1344]
	mov qword ptr [r12 + 164], rax
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [r12 + 52], eax
	mov byte ptr [r12 + 37], cl
	mov byte ptr [r12 + 216], cl
	vmovss dword ptr [r12 + 200], xmm0
	vmovss xmm0, dword ptr [r15 + 36]
	vmovss dword ptr [r12 + 204], xmm0
	mov rax, qword ptr [rip + online_player_table]
	inc dword ptr [rax + 12844]
.L1156ba:
	cmp byte ptr [r12 + 31], 0
	jne .L11546a
	vmovaps xmm1, xmmword ptr [rbp - 128]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L11546a
	vmovss xmm0, dword ptr [r15 + 20]
	vmovss xmm1, dword ptr [r15 + 24]
	vmovaps xmm3, xmmword ptr [rbp - 192]
	vsubss xmm2, xmm0, dword ptr [rbp - 112]
	vsubss xmm0, xmm1, dword ptr [rbp - 80]
	vmovshdup xmm1, xmm3
	vmulss xmm0, xmm1, xmm0
	vfmadd231ss xmm0, xmm3, xmm2
	vucomiss xmm0, dword ptr [rip + int_23ffdc]
	jbe .L11546a
	vmovaps xmm3, xmmword ptr [rbp - 128]
	vmovss xmm1, dword ptr [rip + int_240680]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0xe8,0xa5,0x12,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0x3f,0xa8,0x12,0x00
.endif
	vminss xmm1, xmm1, dword ptr [rip + online_players_int_240378]
	vmovaps xmm2, xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0x27,0xa8,0x12,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0x7a,0xaa,0x12,0x00
.endif
	vmulss xmm3, xmm3, dword ptr [rip + int_240138]
	vminss xmm1, xmm1, xmm2
	vcmpltss xmm2, xmm2, xmm3
	vblendvps xmm1, xmm1, xmm3, xmm2
	vmovss xmm3, dword ptr [rip + int_240734]
	vucomiss xmm3, xmm1
	ja .L11546a
	vaddss xmm0, xmm0, dword ptr [rip + int_23ff74]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vxorps xmm1, xmm1, xmm1
	vdivss xmm0, xmm0, dword ptr [rip + int_23ff68]
	vucomiss xmm1, xmm0
	vminss xmm0, xmm2, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x99,0x05,0xa1,0xaa,0x12,0x00
.else
	.byte 0xc4,0xe2,0x69,0x99,0x05,0xf4,0xac,0x12,0x00
.endif
	ja .L11546a
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jbe .L11546a
	cmp byte ptr [r12 + 217], 1
	mov rax, qword ptr [rip + online_player_table]
	mov rdi, r12
	adc dword ptr [rax + 12896], 0
	call set_ped_movement_rate
	mov byte ptr [r12 + 217], 1
	jmp .L115475
.L1157d4:
	cmp ebx, 120
	jb .L1156ba
	vmovss xmm1, dword ptr [rbp - 432]
	vucomiss xmm1, dword ptr [rbp - 136]
	jne .L11563d
	jp .L11563d
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vandps xmm0, xmm0, xmm1
	vucomiss xmm0, dword ptr [rip + online_players_int_24088c]
	ja .L11563d
	jmp .L1156ba
.L115819:
	cmp eax, 450
	jb .L11546a
	vmovss xmm3, dword ptr [r12 + 168]
	vmovss xmm2, dword ptr [r12 + 164]
	vsubss xmm1, xmm3, xmm1
	vsubss xmm0, xmm2, xmm0
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vucomiss xmm0, dword ptr [rip + int_24091c]
	ja .L115147
	jmp .L11546a
.L115860:
	mov rax, qword ptr [rbp - 48]
	sub eax, dword ptr [r15 + 24]
	cmp eax, 25001
	jb .L113838
	mov byte ptr [r15 + 4], 2
	jmp .L113838
.L11587d:
	lea rax, [rip + aBodiesPvp]
	mov qword ptr [rip + online_current_step_name], rax
	cmp byte ptr [r14 + 50], 0
	je .L115db0
	cmp qword ptr [rip + online_local_packet], 0
	je .L115db0
	mov rax, qword ptr [r14 + 8]
	mov r15, r14
	xor ebx, ebx
	xor r14d, r14d
	mov qword ptr [rbp - 112], rax
.L1158b4:
	cmp r14, 9472
	je .L115912
	mov rdi, qword ptr [rip + online_player_table]
	cmp byte ptr [rdi + r14 + 29], 0
	je .L115909
	mov rsi, qword ptr [r15 + 24]
	add rdi, r14
	vzeroupper
	call is_remote_body_valid
	test eax, eax
	je .L115909
	mov rax, qword ptr [rip + online_player_table]
	cmp byte ptr [rax + r14 + 266], 0
	je .L115909
	cmp byte ptr [rax + r14 + 30], 0
	jne .L115909
	movsxd rcx, ebx
	add rax, r14
	inc ebx
	mov qword ptr [rbp + 8*rcx - 1344], rax
.L115909:
	add r14, 296
	jmp .L1158b4
.L115912:
	mov rax, qword ptr [rip + online_local_packet]
	mov esi, ebx
	vxorps xmm0, xmm0, xmm0
	sar esi, 31
	andn r15d, esi, ebx
	xor esi, esi
	lea rcx, [rax + 7232]
	lea rdx, [rax + 7744]
.L115937:
	cmp rsi, 32
	je .L1159b0
	mov rdi, rsi
	xor r10d, r10d
	xor r11d, r11d
	xor r9d, r9d
	shl rdi, 4
	lea r8, [rcx + rdi]
	add rdi, rdx
.L115954:
	cmp r15, r11
	je .L115998
	mov rbx, qword ptr [rbp + 8*r11 - 1344]
	mov r14b, byte ptr [rbx + 28]
	cmp byte ptr [r8], r14b
	jne .L11597c
	mov r12, qword ptr [r8 + 8]
	xor r13d, r13d
	cmp r12, qword ptr [rbx + 16]
	sete r13b
	or r10d, r13d
.L11597c:
	cmp byte ptr [rdi], r14b
	jne .L115993
	mov r14, qword ptr [rdi + 8]
	xor r12d, r12d
	cmp r14, qword ptr [rbx + 16]
	sete r12b
	or r9d, r12d
.L115993:
	inc r11
	jmp .L115954
.L115998:
	test r10d, r10d
	jne .L1159a2
	vmovups xmmword ptr [r8], xmm0
.L1159a2:
	test r9d, r9d
	jne .L1159ab
	vmovups xmmword ptr [rdi], xmm0
.L1159ab:
	inc rsi
	jmp .L115937
.L1159b0:
	xor r14d, r14d
	push -1
	pop r12
.L1159b7:
	cmp r14, r15
	je .L115a69
	mov rbx, qword ptr [rbp + 8*r14 - 1344]
	lea rsi, [rax + 7752]
	xor edx, edx
	xor edi, edi
	mov r13d, r12d
	mov cl, byte ptr [rbx + 28]
.L1159d9:
	cmp rdi, 32
	je .L115a13
	mov r8b, byte ptr [rsi - 8]
	cmp r8b, cl
	jne .L1159f9
	mov r9, qword ptr [rsi]
	xor r10d, r10d
	cmp r9, qword ptr [rbx + 16]
	sete r10b
	or edx, r10d
.L1159f9:
	test r8b, r8b
	mov r9d, r13d
	cmove r9d, edi
	test r13d, r13d
	cmovs r13d, r9d
	inc rdi
	add rsi, 16
	jmp .L1159d9
.L115a13:
	test edx, edx
	jne .L115a61
	test r13d, r13d
	js .L115a61
	mov edi, NATIVE_SET_PED_CAN_RAGDOLL
	mov rsi, rbx
	xor edx, edx
	vzeroupper
	call call_entity_value_native
	mov edi, NATIVE_SET_PED_CAN_RAGDOLL_FROM_PLAYER_IMPACT
	mov rsi, rbx
	xor edx, edx
	call call_entity_value_native
	mov rax, qword ptr [rip + online_local_packet]
	mov cl, byte ptr [rbx + 28]
	mov edx, r13d
	shl rdx, 4
	mov byte ptr [rax + rdx + 7744], cl
	mov rcx, qword ptr [rbx + 16]
	mov qword ptr [rax + rdx + 7752], rcx
.L115a61:
	inc r14
	jmp .L1159b7
.L115a69:
	mov rcx, qword ptr [rbp - 112]
	sub ecx, dword ptr [rax + 8264]
	cmp ecx, 1000
	jbe .L115acd
	mov r14, qword ptr [rbp - 112]
	mov rdi, qword ptr [rbp - 96]
	mov esi, r14d
	vzeroupper
	call choose_pvp_group
	mov rcx, qword ptr [rip + online_local_packet]
	mov ebx, eax
	mov dword ptr [rcx + 8264], r14d
	test ebx, ebx
	je .L115acd
	xor r12d, r12d
.L115aa5:
	cmp r15, r12
	je .L115acd
	mov r14, qword ptr [rbp + 8*r12 - 1344]
	mov rdi, r14
	call get_ped_model_native
	cmp eax, ebx
	je .L115ac8
	mov rdi, r14
	mov esi, ebx
	call reset_ped_task_value
.L115ac8:
	inc r12
	jmp .L115aa5
.L115acd:
	lea r13, [rbp - 352]
	xor ebx, ebx
.L115ad6:
	cmp rbx, r15
	je .L115db0
	mov r12, qword ptr [rbp + 8*rbx - 1344]
	mov rax, qword ptr [rbp - 96]
	mov r14b, byte ptr [r12 + 28]
	movzx edi, byte ptr [rax + 53]
	movzx esi, r14b
	mov dword ptr [rbp - 64], esi
	vzeroupper
	call can_players_interact
	mov rcx, qword ptr [rip + online_local_packet]
	mov edi, eax
	xor eax, eax
	xor edx, edx
.L115b10:
	cmp rdx, 512
	je .L115b2f
	xor esi, esi
	cmp byte ptr [rcx + rdx + 7232], r14b
	sete sil
	add rdx, 16
	or eax, esi
	jmp .L115b10
.L115b2f:
	cmp edi, eax
	je .L115da8
	mov dword ptr [rbp - 88], edi
	test edi, edi
	je .L115b54
	mov rdi, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 112]
	call choose_pvp_group
	test eax, eax
	jne .L115b56
	jmp .L115da8
.L115b54:
	xor eax, eax
.L115b56:
	mov rdi, r12
	mov dword ptr [rbp - 176], eax
	mov qword ptr [rbp - 128], rbx
	call get_ped_model_native
	vmovss xmm0, dword ptr [rip + int_240598]
	xor ebx, ebx
	mov dword ptr [rbp - 208], eax
	vmovss dword ptr [rbp - 48], xmm0
.L115b7d:
	cmp rbx, 19
	je .L115bbf
	vmovups xmm0, xmmword ptr [r12]
	mov edi, NATIVE_GET_DAMAGE_MODIFIER_FOR_DAMAGE_TYPE
	mov rsi, r13
	vmovaps xmmword ptr [rbp - 352], xmm0
	mov qword ptr [rbp - 336], rbx
	push 3
	pop rdx
	call call_native_no_result_buffer
	vmovss xmm1, dword ptr [rbp - 48]
	vmovd xmm0, eax
	inc rbx
	vminss xmm1, xmm0, xmm1
	vmovss dword ptr [rbp - 48], xmm1
	jmp .L115b7d
.L115bbf:
	mov rax, qword ptr [rip + online_local_packet]
	xor esi, esi
	lea rcx, [rax + 7232]
	mov rdx, rcx
	push -1
	pop rbx
	mov edi, dword ptr [rbp - 88]
.L115bd8:
	cmp rsi, 32
	je .L115bed
	cmp byte ptr [rdx], r14b
	cmove ebx, esi
	inc rsi
	add rdx, 16
	jmp .L115bd8
.L115bed:
	test edi, edi
	je .L115d1d
	mov esi, dword ptr [rbp - 176]
	cmp esi, dword ptr [rbp - 208]
	je .L115c0b
	mov rdi, r12
	call reset_ped_task_value
.L115c0b:
	mov edi, NATIVE_SET_ENTITY_CAN_BE_DAMAGED
	mov rsi, r12
	push 1
	pop rdx
	call call_entity_value_native
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	mov rsi, r12
	xor edx, edx
	call call_entity_value_native
	vmovups xmm0, xmmword ptr [r12]
	mov edi, NATIVE_SET_ENTITY_CAN_BE_DAMAGED_BY_RELATIONSHIP_GROUP
	lea rsi, [rbp - 416]
	vmovaps xmmword ptr [rbp - 416], xmm0
	mov qword ptr [rbp - 400], 1
	mov qword ptr [rbp - 392], 1862763509
	push 4
	pop rdx
	call call_native_no_result_buffer
	vmovss xmm0, dword ptr [rip + int_240138]
	vucomiss xmm0, dword ptr [rbp - 48]
	jbe .L115cb3
	xor r13d, r13d
.L115c74:
	cmp r13, 19
	je .L115cb3
	vmovupd xmm0, xmmword ptr [r12]
	mov edi, NATIVE_SET_DAMAGE_MODIFIER_FOR_DAMAGE_TYPE
	lea rsi, [rbp - 352]
	vmovapd xmmword ptr [rbp - 352], xmm0
	mov qword ptr [rbp - 336], r13
	mov qword ptr [rbp - 328], 1065353216
	push 4
	pop rdx
	call call_native_no_result_buffer
	inc r13
	jmp .L115c74
.L115cb3:
	mov rax, qword ptr [rip + online_local_packet]
	xor esi, esi
	lea r13, [rbp - 352]
	lea rcx, [rax + 7232]
	mov rdx, rcx
.L115ccd:
	test ebx, ebx
	jns .L115ce6
	cmp rsi, 32
	jae .L115ce6
	cmp byte ptr [rdx], 0
	cmove ebx, esi
	inc rsi
	add rdx, 16
	jmp .L115ccd
.L115ce6:
	test ebx, ebx
	js .L115d0e
	mov edx, ebx
	mov esi, dword ptr [rbp - 208]
	shl rdx, 4
	mov byte ptr [rcx + rdx], r14b
	mov rcx, qword ptr [r12 + 16]
	mov qword ptr [rax + rdx + 7240], rcx
	mov dword ptr [rax + rdx + 7236], esi
.L115d0e:
	inc dword ptr [rax + 8360]
	lea rbx, [rip + aOpenToOurShots]
	jmp .L115d6e
.L115d1d:
	test ebx, ebx
	js .L115d4b
	mov edx, ebx
	vxorps xmm0, xmm0, xmm0
	shl rdx, 4
	mov esi, dword ptr [rax + rdx + 7236]
	vmovups xmmword ptr [rcx + rdx], xmm0
	test esi, esi
	je .L115d4b
	cmp esi, dword ptr [rbp - 208]
	je .L115d4b
	mov rdi, r12
	call reset_ped_task_value
.L115d4b:
	mov edi, NATIVE_SET_ENTITY_CAN_BE_DAMAGED
	mov rsi, r12
	xor edx, edx
	call call_entity_value_native
	mov rax, qword ptr [rip + online_local_packet]
	lea rbx, [rip + online_players_data_2599ea]
	inc dword ptr [rax + 8364]
.L115d6e:
	mov rdi, r12
	call get_ped_model_native
	vmovss xmm0, dword ptr [rbp - 48]
	mov esi, dword ptr [rbp - 64]
	mov ecx, dword ptr [rbp - 208]
	mov r8d, eax
	lea rdi, [rip + aRvPvpBodyDSGro]
	mov rdx, rbx
	xor eax, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	vcvttss2si r9d, xmm0
	call write_log_line
	mov rbx, qword ptr [rbp - 128]
.L115da8:
	inc rbx
	jmp .L115ad6
.L115db0:
	add rsp, 1320
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size update_remote_player_bodies, . - update_remote_player_bodies
.endif

// Handles joining, seating, waypoints, teleports and death messages with other players.
.ifndef FROM_C_update_online_player_actions
	.section .text.update_online_player_actions,"ax",@progbits
	.globl update_online_player_actions
	.type update_online_player_actions,@function
update_online_player_actions:
	mov rax, qword ptr [rip + online_blip_records]
	test rax, rax
	je .L118a8f
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 3560
	mov rdx, qword ptr [rdi + 8]
	mov qword ptr [rbp - 48], rax
	add rax, 4304
	mov r13, rdi
	xor ecx, ecx
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 192], rdx
	push 120
	pop rbx
	xor r14d, r14d
.L115e0d:
	mov r15, qword ptr [r13 + 152]
	movsxd r12, ecx
	test r15, r15
	je .L116016
	cmp r14, 31
	ja .L116016
	mov al, byte ptr [r15 + rbx - 104]
	test al, al
	je .L115f08
	cmp byte ptr [r15 + rbx - 103], 0
	je .L115f08
	cmp al, byte ptr [r13 + 53]
	je .L115f08
	vcvtsd2ss xmm0, xmm15, qword ptr [r15 + rbx - 64]
	mov qword ptr [rbp - 96], rcx
	call is_finite_float_118b6f
	test eax, eax
	je .L115f04
	vcvtsd2ss xmm0, xmm15, qword ptr [r15 + rbx - 56]
	call is_finite_float_118b6f
	test eax, eax
	je .L115f04
	vcvtsd2ss xmm0, xmm15, qword ptr [r15 + rbx - 48]
	call is_finite_float_118b6f
	test eax, eax
	je .L115f04
	vmovss xmm0, dword ptr [r15 + rbx - 68]
	call is_finite_float_118b6f
	test eax, eax
	je .L115f04
	imul r12, r12, 88
	mov rsi, qword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rsi + r12 + 56], ymm0
	vmovups ymmword ptr [rsi + r12 + 32], ymm0
	vmovups ymmword ptr [rsi + r12], ymm0
	mov al, byte ptr [r15 + rbx - 104]
	mov byte ptr [rsi + r12], al
	movzx eax, word ptr [r15 + rbx - 96]
	mov edx, eax
	shr dl, 4
	and dl, 1
	mov byte ptr [rsi + r12 + 1], dl
	cmp byte ptr [r15 + rbx - 103], 4
	sete byte ptr [rsi + r12 + 2]
	mov cl, byte ptr [r15 + rbx - 89]
	mov byte ptr [rsi + r12 + 3], cl
	test dl, dl
	jne .L115f17
	movzx edx, byte ptr [r15 + rbx - 93]
	lea esi, [rdx - 101]
	cmp sil, -100
	push 100
	pop rsi
	cmovb edx, esi
	jmp .L115f19
.L115f04:
	mov rcx, qword ptr [rbp - 96]
.L115f08:
	inc r14
	add rbx, 168
	jmp .L115e0d
.L115f17:
	xor edx, edx
.L115f19:
	add r12, qword ptr [rbp - 64]
	mov byte ptr [r12 + 4], dl
	vmovss xmm0, dword ptr [r15 + rbx - 68]
	vmovss dword ptr [r12 + 12], xmm0
	test cl, cl
	je .L115f9b
	vmovss xmm1, dword ptr [r15 + rbx + 4]
	vmovss xmm0, dword ptr [r15 + rbx]
	vmovss xmm2, dword ptr [r15 + rbx + 8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [r15 + rbx + 12]
	vfmadd213ss xmm2, xmm2, xmm1
	vfmadd213ss xmm0, xmm0, xmm2
	vmovss dword ptr [rbp - 80], xmm0
	vzeroupper
	call is_finite_float_118b6f
	vmovss xmm0, dword ptr [rip + int_240034]
	vmovss xmm1, dword ptr [rbp - 80]
	vucomiss xmm0, xmm1
	jbe .L115fcb
	test eax, eax
	je .L115fcb
	vucomiss xmm1, dword ptr [rip + int_23ffdc]
	jbe .L115fcb
	lea rdi, [r15 + rbx]
	call get_heading_from_quaternion
	jmp .L115fc4
.L115f9b:
	test al, 4
	je .L115fcb
	cmp byte ptr [r15 + rbx - 87], 0
	je .L115fcb
	vmovss xmm0, dword ptr [r15 + rbx + 40]
	vmovss dword ptr [rbp - 80], xmm0
	vzeroupper
	call is_finite_float_118b6f
	vmovss xmm0, dword ptr [rbp - 80]
	test eax, eax
	je .L115fcb
.L115fc4:
	vmovss dword ptr [r12 + 12], xmm0
.L115fcb:
	lea rax, [r15 + rbx - 64]
	mov r15, qword ptr [rbp - 96]
	mov rdi, r13
	mov rsi, r12
	mov rcx, qword ptr [rax + 16]
	inc r15d
	mov qword ptr [r12 + 32], rcx
	vmovups xmm0, xmmword ptr [rax]
	vmovups xmmword ptr [r12 + 16], xmm0
	vmovups xmm0, xmmword ptr [rax + 40]
	vmovups xmmword ptr [r12 + 40], xmm0
	mov rax, qword ptr [rax + 56]
	mov qword ptr [r12 + 56], rax
	vzeroupper
	call fill_player_tag_info
	mov rcx, r15
	jmp .L115f08
.L116016:
	imul rax, r12, 88
	mov r8, qword ptr [rbp - 64]
	mov rdx, qword ptr [rip + game_world_state]
	mov qword ptr [rbp - 96], rcx
	lea rcx, [r8 + rax]
	mov qword ptr [rbp - 224], rcx
	push 64
	pop rcx
	mov rsi, qword ptr [rbp - 48]
	sub ecx, r12d
	lea rdi, [rdx + 8752]
	lea r14, [rdx + 8760]
	xor ebx, ebx
	xor r12d, r12d
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 80], r13
	mov dword ptr [rbp - 176], ecx
	mov qword ptr [rbp - 88], rdi
	lea r15, [rsi + 9936]
	lea rax, [rsi + rax + 4344]
	mov qword ptr [rbp - 232], rax
.L11607c:
	mov qword ptr [rbp - 144], rbx
	cmp r12, 64
	je .L116389
	mov rax, qword ptr [rbp - 152]
	movzx eax, byte ptr [rax + 8740]
	cmp r12, rax
	jae .L116389
	cmp ebx, dword ptr [rbp - 176]
	jge .L116389
	imul rax, r12, 24
	mov rcx, qword ptr [rbp - 88]
	mov qword ptr [rbp - 112], r12
	mov r12b, byte ptr [rcx + rax]
	lea rdx, [rcx + rax]
	mov qword ptr [rbp - 128], rdx
	push 1
	pop rbx
	test r12b, r12b
	je .L1160e9
	cmp r12b, byte ptr [r13 + 53]
	je .L1160e9
	mov rax, qword ptr [rbp - 128]
	vmovss xmm0, dword ptr [rax + 4]
	call is_finite_float_118b6f
	mov ebx, eax
	xor ebx, 1
.L1160e9:
	xor r13d, r13d
.L1160ec:
	cmp r13, 3
	je .L11610f
	vcvtss2sd xmm0, xmm15, dword ptr [r14 + 4*r13]
	vmovsd xmm1, qword ptr [rip + long_243210]
	call is_within_symmetric_range
	xor eax, 1
	inc r13
	or ebx, eax
	jmp .L1160ec
.L11610f:
	mov r13, qword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	test ebx, ebx
	sete dl
	xor esi, esi
	mov rax, qword ptr [r13 + 152]
	lea rcx, [rax + 16]
.L11612d:
	test rax, rax
	je .L11614f
	cmp rsi, 31
	ja .L11614f
	test dl, 1
	je .L11614f
	cmp byte ptr [rcx], r12b
	setne dl
	inc rsi
	add rcx, 168
	jmp .L11612d
.L11614f:
	test dl, 1
	je .L1161cf
	mov rbx, qword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 224]
	vxorps xmm0, xmm0, xmm0
	mov r12, qword ptr [rbp - 112]
	xor r8d, r8d
	xor edx, edx
	lea r11, [rbp - 3296]
	movsxd rax, ebx
	inc ebx
	imul rax, rax, 88
	vmovups ymmword ptr [rcx + rax + 56], ymm0
	lea rsi, [rcx + rax]
	vmovups ymmword ptr [rcx + rax + 32], ymm0
	vmovups ymmword ptr [rcx + rax], ymm0
	mov rcx, qword ptr [rbp - 128]
	mov cl, byte ptr [rcx]
.L11619a:
	cmp r8, 2304
	je .L1161df
	mov dil, byte ptr [r15 + r8]
	cmp dil, cl
	je .L1161f2
	test rdx, rdx
	je .L1161c5
	cmp byte ptr [rdx], 0
	je .L1161c9
	test dil, dil
	je .L1161c5
	mov edi, dword ptr [r15 + r8 + 8]
	cmp edi, dword ptr [rdx + 8]
	jns .L1161c9
.L1161c5:
	lea rdx, [r15 + r8]
.L1161c9:
	add r8, 36
	jmp .L11619a
.L1161cf:
	mov rbx, qword ptr [rbp - 144]
	mov r12, qword ptr [rbp - 112]
	jmp .L1162fb
.L1161df:
	mov rdi, qword ptr [rbp - 128]
	mov edi, dword ptr [rdi + 20]
	cmp byte ptr [rdx], cl
	je .L1161ff
	mov r8b, 1
	xor r9d, r9d
	jmp .L116232
.L1161f2:
	mov rdx, qword ptr [rbp - 128]
	add r8, r15
	mov edi, dword ptr [rdx + 20]
	mov rdx, r8
.L1161ff:
	movzx r8d, word ptr [rdx + 2]
	mov r9b, 1
	test r8w, r8w
	je .L11622f
	mov r10, qword ptr [rbp - 192]
	sub r10d, dword ptr [rdx + 8]
	movzx r8d, r8w
	vcvtsi2ss xmm0, xmm15, r10
	vcvtsi2ss xmm1, xmm15, r8d
	xor r8d, r8d
	vdivss xmm0, xmm0, xmm1
	jmp .L116236
.L11622f:
	xor r8d, r8d
.L116232:
	vmovaps xmm0, xmm2
.L116236:
	vminss xmm1, xmm2, xmm0
	vxorps xmm0, xmm0, xmm0
	xor r10d, r10d
.L116241:
	cmp r10, 3
	je .L11627c
	vmovss xmm2, dword ptr [rdx + 4*r10 + 12]
	vmovss xmm3, dword ptr [rdx + 4*r10 + 24]
	vsubss xmm3, xmm3, xmm2
	vfmadd213ss xmm3, xmm1, xmm2
	vmovss dword ptr [rbp + 4*r10 - 3296], xmm3
	vmovss xmm2, dword ptr [r14 + 4*r10]
	inc r10
	vsubss xmm2, xmm2, xmm3
	vfmadd231ss xmm0, xmm2, xmm2
	jmp .L116241
.L11627c:
	mov r10w, 200
	test r9b, r9b
	je .L116325
	mov r10d, edi
	sub r10d, dword ptr [rdx + 4]
	jne .L116307
.L116293:
	mov rdi, qword ptr [rbp - 128]
	mov byte ptr [rsi], cl
	mov byte ptr [rsi + 5], 1
	mov cl, byte ptr [rdi + 1]
	mov edx, ecx
	shr cl
	and dl, 1
	and cl, 1
	mov byte ptr [rsi + 3], dl
	mov byte ptr [rsi + 1], cl
	mov ecx, 0
	push 100
	pop rdx
	cmove ecx, edx
	add rax, qword ptr [rbp - 232]
	mov byte ptr [rsi + 4], cl
	xor ecx, ecx
	vmovss xmm0, dword ptr [rdi + 4]
	vmovss dword ptr [rsi + 12], xmm0
.L1162d1:
	cmp rcx, 3
	je .L1162f0
	vcvtss2sd xmm0, xmm15, dword ptr [rbp + 4*rcx - 3296]
	vmovsd qword ptr [rax + 8*rcx], xmm0
	vmovsd qword ptr [rax + 8*rcx - 24], xmm0
	inc rcx
	jmp .L1162d1
.L1162f0:
	mov rdi, r13
	vzeroupper
	call fill_player_tag_info
.L1162fb:
	inc r12
	add r14, 24
	jmp .L11607c
.L116307:
	cmp r10d, 201
	mov r9d, 200
	cmovb r10d, r9d
	mov r9d, 1500
	cmp r10d, r9d
	cmovae r10d, r9d
.L116325:
	vmovss xmm1, dword ptr [rip + online_players_int_240890]
	mov byte ptr [rdx], cl
	mov dword ptr [rdx + 4], edi
	mov rdi, qword ptr [rbp - 192]
	mov dword ptr [rdx + 8], edi
	mov word ptr [rdx + 2], r10w
	vucomiss xmm1, xmm0
	setbe r9b
	xor edi, edi
	or r8b, r9b
.L11634e:
	cmp rdi, 12
	je .L116293
	test r8b, r8b
	mov r9, r11
	cmovne r9, r14
	vmovss xmm0, dword ptr [r9 + rdi]
	vmovss dword ptr [rbp + rdi - 3296], xmm0
	vmovss dword ptr [rdx + rdi + 12], xmm0
	vmovss xmm0, dword ptr [r14 + rdi]
	vmovss dword ptr [rdx + rdi + 24], xmm0
	add rdi, 4
	jmp .L11634e
.L116389:
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 192]
	mov dword ptr [rax + 8], ecx
	mov rcx, qword ptr [rbp - 96]
	inc dword ptr [rax + 12]
	mov eax, ecx
	sar eax, 31
	andn eax, eax, ecx
	cmp eax, 32
	push 32
	pop rcx
	mov r14d, ecx
	mov dword ptr [rbp - 224], eax
	cmovl r14d, eax
	xor r15d, r15d
	push -1
	pop r13
.L1163c2:
	mov r12, qword ptr [rip + online_blip_records]
.L1163c9:
	cmp r15, r14
	je .L116466
	imul rbx, r15, 88
	add rbx, qword ptr [rbp - 64]
	movzx ecx, byte ptr [r12]
	xor edx, edx
	mov eax, r13d
.L1163e4:
	cmp rcx, rdx
	je .L1163fe
	mov sil, byte ptr [r12 + 2*rdx + 16]
	cmp sil, byte ptr [rbx]
	jne .L1163f9
	movzx eax, byte ptr [r12 + 2*rdx + 17]
.L1163f9:
	inc rdx
	jmp .L1163e4
.L1163fe:
	mov cl, byte ptr [rbx]
	mov byte ptr [rbp + r15 - 3296], cl
	mov dl, byte ptr [rbx + 1]
	mov byte ptr [rbp + r15 - 1168], dl
	inc r15
	test dl, dl
	je .L1163c9
	test eax, eax
	jne .L1163c9
	movzx edi, cl
	mov dword ptr [rbp - 128], edi
	call get_player_hit_time
	inc dword ptr [r12 + 12268]
	test eax, eax
	mov rdx, qword ptr [rbp - 192]
	mov esi, dword ptr [rbp - 128]
	setne cl
	sub edx, eax
	cmp edx, 3000
	setb al
	add rbx, 64
	xor edx, edx
	and al, cl
	mov rcx, rbx
	movzx edi, al
	add edi, 3
	call add_online_feed_message
	jmp .L1163c2
.L116466:
	mov r13, qword ptr [rbp - 80]
	xor eax, eax
.L11646c:
	cmp r14, rax
	je .L11648e
	mov cl, byte ptr [rbp + rax - 3296]
	mov byte ptr [r12 + 2*rax + 16], cl
	mov cl, byte ptr [rbp + rax - 1168]
	mov byte ptr [r12 + 2*rax + 17], cl
	inc rax
	jmp .L11646c
.L11648e:
	mov byte ptr [r12], r14b
	mov r12, qword ptr [rbp - 144]
	mov rax, qword ptr [rip + online_local_packet]
	test rax, rax
	je .L116822
	mov ecx, dword ptr [rax + 6960]
	test ecx, ecx
	je .L116822
	cmp ecx, dword ptr [rax + 6968]
	jne .L116822
	mov rsi, qword ptr [r13 + 24]
	mov r15b, byte ptr [rax + 6940]
	mov edi, GAME_CODE_6864E0
	call get_entity_component_checked
	test rax, rax
	je .L1164e3
	mov rbx, qword ptr [rax + 32]
	jmp .L1164e5
.L1164e3:
	xor ebx, ebx
.L1164e5:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1164fa
	mov rbx, qword ptr [rbx + 216]
	jmp .L1164fc
.L1164fa:
	xor ebx, ebx
.L1164fc:
	mov rdi, rbx
	call is_valid_pointer
	xor r14d, r14d
	test eax, eax
	mov qword ptr [rbp - 128], rbx
	cmovne r14, rbx
	test r15b, r15b
	je .L11653e
.L116516:
	mov rdi, qword ptr [rbp - 64]
	movzx ebx, r15b
	mov rsi, qword ptr [rbp - 96]
	mov edx, ebx
	call find_entry_by_id
	test rax, rax
	jne .L116692
	mov edi, ebx
	call find_player_name_by_id
	jmp .L116692
.L11653e:
	test r14, r14
	je .L11668d
	mov r13, qword ptr [rbp - 80]
	mov rbx, qword ptr [r13 + 24]
	push 28
	pop r15
	mov rcx, qword ptr [rip + online_player_table]
	xor r12d, r12d
.L11655d:
	test rcx, rcx
	je .L116597
	cmp r12, 32
	jae .L116597
	cmp qword ptr [rcx + r15 - 12], r14
	jne .L11658b
	lea rdi, [rcx + r15 - 28]
	mov rsi, rbx
	call is_remote_body_valid
	mov rcx, qword ptr [rip + online_player_table]
	test eax, eax
	jne .L116677
.L11658b:
	inc r12
	add r15, 296
	jmp .L11655d
.L116597:
	mov rcx, qword ptr [rip + synced_vehicle_table]
	mov r12, qword ptr [rbp - 144]
	xor ebx, ebx
	xor r15d, r15d
.L1165aa:
	test rcx, rcx
	je .L1165e5
	cmp r15, 32
	jae .L1165e5
	cmp byte ptr [rcx + rbx + 72], 0
	je .L1165d9
	lea rdi, [rcx + rbx]
	cmp qword ptr [rdi], r14
	jne .L1165d9
	call is_remote_entity_still_ours
	mov rcx, qword ptr [rip + synced_vehicle_table]
	test eax, eax
	jne .L11667c
.L1165d9:
	inc r15
	add rbx, 200
	jmp .L1165aa
.L1165e5:
	xor edx, edx
.L1165e7:
	xor eax, eax
	mov r15d, 0
	test rcx, rcx
	je .L11669d
	cmp rdx, 31
	ja .L11669d
	imul r13, rdx, 200
	mov r12d, 16024
	xor ebx, ebx
	mov qword ptr [rbp - 112], rdx
.L116615:
	cmp byte ptr [rcx + r13 + 6472], 0
	je .L116660
	lea rdi, [rcx + r13 + 6400]
	cmp qword ptr [rdi], r14
	jne .L116660
	call is_remote_entity_still_ours
	mov rcx, qword ptr [rip + synced_vehicle_table]
	test eax, eax
	je .L116660
	cmp rbx, 31
	ja .L116660
	mov r15b, byte ptr [rcx + r12 - 24]
	test r15b, r15b
	je .L116657
	cmp qword ptr [rcx + r12], r14
	je .L116516
.L116657:
	inc rbx
	add r12, 96
	jmp .L116615
.L116660:
	mov rdx, qword ptr [rbp - 112]
	mov r13, qword ptr [rbp - 80]
	mov r12, qword ptr [rbp - 144]
	inc rdx
	jmp .L1165e7
.L116677:
	add rcx, r15
	jmp .L116681
.L11667c:
	lea rcx, [rcx + rbx + 79]
.L116681:
	mov r15b, byte ptr [rcx]
	test r15b, r15b
	jne .L116516
.L11668d:
	xor r15d, r15d
	xor eax, eax
.L116692:
	mov r13, qword ptr [rbp - 80]
	mov r12, qword ptr [rbp - 144]
.L11669d:
	mov rcx, qword ptr [rip + online_blip_records]
	xor edx, edx
	xor edi, edi
	inc dword ptr [rcx + 12268]
	test rax, rax
	movzx ecx, r15b
	mov r15, rax
	cmove ecx, edx
	sete dil
	xor edx, edx
	movzx esi, cl
	add edi, 5
	mov rcx, rax
	call add_online_feed_message
	mov rcx, qword ptr [r13 + 24]
	test r15, r15
	jne .L116733
	test r14, r14
	je .L116733
	mov rbx, qword ptr [rbp - 128]
	cmp r14, rcx
	je .L11674d
	cmp r14, qword ptr [r13 + 112]
	je .L116746
	mov rdi, rbx
	call is_ped_safe_to_use
	test eax, eax
	je .L116751
	mov rdi, rbx
	lea rbx, [rbp - 3296]
	mov rsi, rbx
	call get_entity_script_handle
	mov rax, qword ptr [rbx + 8]
	or rax, qword ptr [rbx]
	je .L116751
	lea rsi, [rbp - 3296]
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_A_COP
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	and al, 1
	jmp .L116753
.L116733:
	test r15, r15
	je .L116741
	lea rdi, [rip + aKilledByS]
	jmp .L116793
.L116741:
	test r14, r14
	je .L116785
.L116746:
	xor eax, eax
	mov rbx, rcx
	jmp .L116757
.L11674d:
	xor eax, eax
	jmp .L116757
.L116751:
	xor eax, eax
.L116753:
	mov rbx, qword ptr [r13 + 24]
.L116757:
	cmp r14, rbx
	lea rdi, [rip + aKilledByThePol]
	lea r15, [rip + data_265828]
	sete cl
	cmp r14, qword ptr [r13 + 112]
	sete dl
	or dl, cl
	lea rdx, [rip + aYouKilledYours]
	cmovne rdi, rdx
	jne .L116793
	test al, al
	jne .L116793
.L116785:
	lea rdi, [rip + aYouDied]
	lea r15, [rip + data_265828]
.L116793:
	mov rax, qword ptr [rip + online_blip_records]
	mov ebx, dword ptr [rax + 8]
	call translate_text
	xor esi, esi
	lea rcx, [rip + online_player_action_data]
.L1167ab:
	mov dil, byte ptr [rax]
	movsxd rdx, esi
	test dil, dil
	je .L1167fe
	cmp esi, 190
	jg .L1167fe
	cmp dil, 37
	jne .L1167ee
	cmp byte ptr [rax + 1], 115
	jne .L1167ee
	inc rax
	mov rsi, r15
.L1167d0:
	mov dil, byte ptr [rsi]
	test dil, dil
	je .L1167f7
	cmp rdx, 190
	jg .L1167f7
	mov byte ptr [rdx + rcx + 12], dil
	inc rdx
	inc rsi
	jmp .L1167d0
.L1167ee:
	inc esi
	mov byte ptr [rdx + rcx + 12], dil
	mov edx, esi
.L1167f7:
	inc rax
	mov esi, edx
	jmp .L1167ab
.L1167fe:
	cmp ebx, 1
	mov byte ptr [rdx + rcx + 12], 0
	adc ebx, 0
	mov dword ptr [rip + online_players_int_2e8ea8], ebx
	mov byte ptr [rip + is_player_action_active], 1
	lock
	or dword ptr [rsp - 64], 0
	inc dword ptr [rip + online_player_action_data]
.L116822:
	add r12d, dword ptr [rbp - 96]
	mov al, byte ptr [r13 + 49]
	cmp byte ptr [rip + is_player_action_active], 0
	je .L116858
	test al, al
	je .L11684b
	mov rax, qword ptr [rbp - 192]
	sub eax, dword ptr [rip + online_players_int_2e8ea8]
	cmp eax, 20001
	jb .L116858
.L11684b:
	mov byte ptr [rip + is_player_action_active], 0
	inc dword ptr [rip + online_player_action_data]
.L116858:
	mov eax, r12d
	lea rcx, [r13 + 32]
	xor r14d, r14d
	mov qword ptr [rbp - 144], r12
	sar eax, 31
	mov qword ptr [rbp - 152], rcx
	andn r15d, eax, r12d
	push 2
	pop rax
	mov dword ptr [rbp - 196], eax
	mov qword ptr [rbp - 128], r15
.L116885:
	cmp byte ptr [r13 + 50], 0
	je .L116e99
	mov r12, qword ptr [rip + online_blip_records]
	movzx eax, byte ptr [r12 + 1]
	cmp r14, rax
	jae .L116d0e
	mov rdx, qword ptr [rbp - 64]
	mov rcx, r15
	xor eax, eax
.L1168af:
	sub rcx, 1
	jb .L1168ca
	mov sil, byte ptr [rdx]
	cmp sil, byte ptr [r12 + 4*r14 + 12241]
	cmove rax, rdx
	add rdx, 88
	jmp .L1168af
.L1168ca:
	inc dword ptr [r12 + 12296]
	mov cl, byte ptr [r12 + 4*r14 + 12240]
	cmp cl, 2
	jne .L1169bf
	cmp qword ptr [rip + synced_vehicle_table], 0
	lea rdi, [rip + aTheyHaveNoCarH]
	je .L116c8d
	movzx edi, byte ptr [r12 + 4*r14 + 12241]
	call find_car_copy_of_player
	lea rdi, [rip + aTheyHaveNoCarH]
	test rax, rax
	je .L116c8d
	mov rdi, rax
	mov r15, rax
	call is_remote_entity_still_ours
	lea rdi, [rip + aTheyHaveNoCarH]
	test eax, eax
	je .L116c8d
	mov rbx, qword ptr [r15 + 8]
	mov edi, NATIVE_GET_VEHICLE_MAX_NUMBER_OF_PASSENGERS
	mov qword ptr [rbp - 1168], rbx
	mov r12, qword ptr [r15 + 16]
	and qword ptr [rsp], 0
	mov qword ptr [rbp - 1160], r12
	push 2
	pop rsi
	mov rdx, rbx
	mov rcx, r12
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov ecx, eax
	sar ecx, 31
	andn r13d, ecx, eax
	cmp r13d, 15
	push 15
	pop rax
	cmovge r13d, eax
	xor r15d, r15d
	push -1
	pop rax
.L11697f:
	cmp r15, r13
	jae .L116bea
	test eax, eax
	jns .L116bea
	and qword ptr [rsp], 0
	mov edi, NATIVE_IS_VEHICLE_SEAT_FREE
	push 3
	pop rsi
	mov rdx, rbx
	mov rcx, r12
	mov r8, r15
	xor r9d, r9d
	call call_native_with_arguments
	and eax, 1
	cmp rax, 1
	sbb eax, eax
	or eax, r15d
	inc r15
	jmp .L11697f
.L1169bf:
	test rax, rax
	je .L116bde
	vcvtpd2ps xmm0, xmmword ptr [rax + 16]
	vmovlpd qword ptr [rbp - 1168], xmm0
	vcvtsd2ss xmm0, xmm15, qword ptr [rax + 32]
	and dword ptr [rbp - 528], 0
	and dword ptr [rbp - 1376], 0
	vmovss dword ptr [rbp - 1160], xmm0
	cmp byte ptr [rax + 5], 0
	jne .L116a30
	movzx edi, byte ptr [rax]
	lea rsi, [rbp - 1168]
	lea rdx, [rbp - 528]
	lea rcx, [rbp - 1376]
	call get_player_marker_data
	test eax, eax
	je .L116cd6
	cmp dword ptr [rbp - 528], 0
	je .L116cd6
	mov cl, byte ptr [r12 + 4*r14 + 12240]
.L116a30:
	lea rbx, [rbp - 3296]
	cmp cl, 3
	je .L116ca0
	movzx eax, cl
	cmp eax, 1
	jne .L116cea
	vmovsd xmm0, qword ptr [r13 + 72]
	vmovss xmm1, dword ptr [rbp - 1168]
	vmovsd qword ptr [rbp - 88], xmm0
	vmovsd xmm0, qword ptr [r13 + 80]
	vmovss dword ptr [rbp - 236], xmm1
	vmovsd qword ptr [rbp - 96], xmm0
	vmovsd xmm0, qword ptr [r13 + 88]
	vmovsd qword ptr [rbp - 232], xmm0
	vmovss xmm0, dword ptr [rbp - 1164]
	vmovss dword ptr [rbp - 112], xmm0
	vmovss xmm0, dword ptr [rbp - 1160]
	vmovss dword ptr [rbp - 176], xmm0
	vmovaps xmm0, xmm1
	call is_finite_float_118b6f
	test eax, eax
	je .L116ccd
	vmovss xmm0, dword ptr [rbp - 112]
	call is_finite_float_118b6f
	test eax, eax
	je .L116ccd
	vmovss xmm0, dword ptr [rbp - 176]
	call is_finite_float_118b6f
	test eax, eax
	je .L116ccd
	vcvtsd2ss xmm0, xmm15, qword ptr [rbp - 88]
	vmovss xmm3, dword ptr [rbp - 236]
	vcvtsd2ss xmm1, xmm15, qword ptr [rbp - 96]
	vcvtsd2ss xmm2, xmm15, qword ptr [rbp - 232]
	vsubss xmm3, xmm3, xmm0
	vmovss xmm0, dword ptr [rbp - 112]
	vsubss xmm1, xmm0, xmm1
	vmovss xmm0, dword ptr [rbp - 176]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm3, xmm3
	vsubss xmm0, xmm0, xmm2
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm2, xmm1, xmm1
	vmovss xmm1, dword ptr [rip + int_24025c]
	vucomiss xmm1, xmm2
	vmovss dword ptr [rbp - 112], xmm2
	jb .L116b4b
	call absolute_float
	vmovss xmm1, dword ptr [rip + int_2407dc]
	vucomiss xmm1, xmm0
	jb .L116b4b
	cmp byte ptr [r13 + 59], 0
	je .L116cf2
.L116b4b:
	mov rax, qword ptr [rip + online_blip_records]
	lea rdi, [rip + aLoadingTheDest]
	mov word ptr [rax + 2], 257
	mov ecx, dword ptr [rax + 8]
	mov dword ptr [rax + 4], ecx
	mov rcx, qword ptr [rbp - 1168]
	mov qword ptr [rax + 12256], rcx
	mov ecx, dword ptr [rbp - 1160]
	mov dword ptr [rax + 12264], ecx
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call copy_string
	mov rdi, rax
	lea rsi, [rip + data_264f0c]
	call copy_string
	vmovss xmm0, dword ptr [rbp - 112]
	mov rdi, rax
	vaddss xmm0, xmm0, dword ptr [rip + int_240138]
	vcvttss2si rsi, xmm0
	call write_number_text
	mov rdi, rax
	lea rsi, [rip + data_2536a2]
	call copy_string
	mov rdi, rax
	lea rsi, [rip + online_players_text_25fe58]
	call copy_string
	mov rdi, rbx
	jmp .L116ce5
.L116bde:
	lea rdi, [rip + aTheyLeft]
	jmp .L116cdd
.L116bea:
	mov r13, qword ptr [rbp - 80]
	lea rdi, [rip + aNoFreeSeatInTh]
	test eax, eax
	js .L116c8d
	mov r15, qword ptr [rbp - 152]
	mov eax, eax
	mov edi, NATIVE_SET_PED_INTO_VEHICLE
	vmovups xmm0, xmmword ptr [r15]
	vmovaps xmmword ptr [rbp - 3296], xmm0
	mov qword ptr [rbp - 3280], rbx
	lea rbx, [rbp - 3296]
	mov qword ptr [rbp - 3272], r12
	mov qword ptr [rbp - 3264], rax
	mov rsi, rbx
	push 5
	pop rdx
	call call_native_no_result_buffer
	mov rdi, r15
	mov rsi, rbx
	call is_ped_in_vehicle
	test eax, eax
	je .L116c86
	lea rdi, [rbp - 3296]
	call get_entity_from_handle
	test rax, rax
	je .L116c86
	lea rdi, [rbp - 3296]
	call get_entity_from_handle
	lea rdi, [rbp - 1168]
	mov rbx, rax
	call get_entity_from_handle
	lea rdi, [rip + aInTheirCar]
	cmp rbx, rax
	je .L116c8d
.L116c86:
	lea rdi, [rip + aTheGameDidnTSe]
.L116c8d:
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov r15, qword ptr [rbp - 128]
	jmp .L116cea
.L116ca0:
	and qword ptr [rsp], 0
	mov edx, dword ptr [rbp - 1168]
	mov ecx, dword ptr [rbp - 1164]
	mov edi, NATIVE_SET_NEW_WAYPOINT_AT_COORD
	push 4
	pop rsi
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	lea rdi, [rip + aWaypointSet]
	jmp .L116cdd
.L116ccd:
	lea rdi, [rip + aDestinationIsN]
	jmp .L116cdd
.L116cd6:
	lea rdi, [rip + aTheirBodyIsSti]
.L116cdd:
	call translate_text
	mov rdi, rax
.L116ce5:
	call set_game_text_translated
.L116cea:
	inc r14
	jmp .L116885
.L116cf2:
	mov rdi, qword ptr [rbp - 152]
	lea rsi, [rbp - 1168]
	call set_entity_coords
	lea rdi, [rip + aTeleported]
	jmp .L116cdd
.L116d0e:
	mov byte ptr [r12 + 1], 0
	cmp byte ptr [r12 + 2], 0
	je .L116e99
	vmovss xmm0, dword ptr [r12 + 12256]
	vmovss xmm1, dword ptr [r12 + 12260]
	cmp byte ptr [r12 + 3], 0
	lea rbx, [r12 + 12256]
	vmovss dword ptr [rbp - 176], xmm0
	vmovss dword ptr [rbp - 88], xmm1
	je .L116d65
	vmovss xmm0, dword ptr [r12 + 12264]
	vaddss xmm0, xmm0, dword ptr [rip + int_2407dc]
	jmp .L116d6d
.L116d65:
	vmovss xmm0, dword ptr [rip + int_24023c]
.L116d6d:
	lea r15, [rbp - 1376]
	mov rdi, rbx
	vmovss dword ptr [rbp - 112], xmm0
	and dword ptr [r15], 0
	call call_vehicle_query_native
	vmovss xmm0, dword ptr [rbp - 176]
	vmovss xmm1, dword ptr [rbp - 88]
	vmovss xmm2, dword ptr [rbp - 112]
	mov rdi, r15
	call get_ground_height_at
	mov r14, qword ptr [rip + online_blip_records]
	cmp eax, 2
	jne .L116de1
	vmovss xmm2, dword ptr [rbp - 1376]
	cmp byte ptr [r14 + 3], 0
	je .L116e09
	vsubss xmm0, xmm2, dword ptr [r12 + 12264]
	vmovss dword ptr [rbp - 112], xmm2
	call absolute_float
	vmovss xmm1, dword ptr [rip + int_23ffcc]
	vmovss xmm2, dword ptr [rbp - 112]
	vucomiss xmm1, xmm0
	jae .L116e09
.L116de1:
	mov eax, dword ptr [r14 + 8]
	sub eax, dword ptr [r14 + 4]
	mov r15, qword ptr [rbp - 128]
	cmp eax, 10000
	jb .L116e99
	lea rdi, [rip + aDestinationDid]
	mov byte ptr [r14 + 2], 0
	jmp .L116e8c
.L116e09:
	vaddss xmm1, xmm2, dword ptr [rip + int_2402c0]
	vmovsd xmm0, qword ptr [rbx]
	mov rbx, qword ptr [rbp - 152]
	lea rsi, [rbp - 3296]
	mov rdi, rbx
	vmovsd qword ptr [rbp - 1168], xmm0
	vmovsd qword ptr [rbp - 528], xmm0
	vmovss dword ptr [rbp - 1160], xmm1
	vaddss xmm1, xmm2, dword ptr [rip + int_240034]
	vmovss dword ptr [rbp - 520], xmm1
	call is_ped_in_vehicle
	mov r15, qword ptr [rbp - 128]
	test eax, eax
	je .L116e6b
	lea rdi, [rbp - 3296]
	lea rsi, [rbp - 528]
	jmp .L116e75
.L116e6b:
	lea rsi, [rbp - 1168]
	mov rdi, rbx
.L116e75:
	call set_entity_coords
	mov rax, qword ptr [rip + online_blip_records]
	lea rdi, [rip + aTeleported]
	mov byte ptr [rax + 2], 0
.L116e8c:
	call translate_text
	mov rdi, rax
	call set_game_text_translated
.L116e99:
	push 7
	pop rdi
	call is_online_feature_enabled
	mov r12, qword ptr [rbp - 64]
	test eax, eax
	je .L11774e
	call is_blip_pool_ready
	test eax, eax
	je .L11771d
	xor ebx, ebx
.L116ebc:
	cmp rbx, 3840
	je .L116f1d
	mov r14, qword ptr [rip + online_blip_records]
	cmp byte ptr [r14 + rbx + 473], 0
	je .L116f17
	movzx edx, byte ptr [r14 + rbx + 472]
	mov rdi, r12
	mov rsi, qword ptr [rbp - 144]
	call find_entry_by_id
	test rax, rax
	jne .L116f17
	mov rax, qword ptr [rbp - 192]
	sub eax, dword ptr [r14 + rbx + 492]
	cmp eax, 3001
	jb .L116f17
	lea rdi, [r14 + rbx + 464]
	call count_and_drop_blip_record
.L116f17:
	add rbx, 60
	jmp .L116ebc
.L116f1d:
	mov rax, qword ptr [rbp - 192]
	mov rcx, qword ptr [rbp - 48]
	xor ebx, ebx
	add eax, 1000
	lea r14, [rcx + 4368]
	mov dword ptr [rbp - 96], eax
.L116f39:
	cmp rbx, r15
	je .L11774e
	imul rcx, rbx, 88
	lea rdx, [r12 + rcx + 16]
	lea r13, [r12 + rcx]
	lea rcx, [r12 + rcx + 40]
	mov al, byte ptr [rdx - 13]
	test al, al
	cmovne rdx, rcx
	vcvtpd2ps xmm0, xmmword ptr [rdx]
	vmovlpd qword ptr [rbp - 528], xmm0
	vcvtsd2ss xmm1, xmm15, qword ptr [rdx + 16]
	vmovss dword ptr [rbp - 520], xmm1
	cmp byte ptr [rcx - 38], 0
	jne .L1170ee
	cmp byte ptr [r13 + 1], 0
	jne .L1170ee
	cmp byte ptr [r13 + 5], 0
	jne .L1170ee
	movzx r15d, byte ptr [r13]
	test al, al
	je .L117064
	cmp qword ptr [rip + synced_vehicle_table], 0
	je .L117064
	mov edi, r15d
	mov qword ptr [rbp - 88], rbx
	call find_car_copy_of_player
	and dword ptr [rbp - 1168], 0
	test rax, rax
	je .L117060
	mov rdi, qword ptr [rax]
	mov rbx, rax
	test rdi, rdi
	je .L117060
	lea rsi, [rbp - 1168]
	call is_live_vehicle_pointer
	test eax, eax
	je .L117060
	mov eax, dword ptr [rbp - 1168]
	cmp eax, dword ptr [rbx + 56]
	jne .L117060
	mov rdi, qword ptr [rbx]
	lea rsi, [rbp - 3296]
	call get_entity_coords_3d
	vmovss xmm0, dword ptr [rbp - 3296]
	call is_finite_float_118b6f
	test eax, eax
	je .L117060
	vmovss xmm0, dword ptr [rbp - 3292]
	call is_finite_float_118b6f
	test eax, eax
	je .L117060
	vmovss xmm0, dword ptr [rbp - 3288]
	call is_finite_float_118b6f
	test eax, eax
	je .L117060
	mov eax, dword ptr [rbp - 3288]
	mov rcx, qword ptr [rbp - 3296]
	mov r15, qword ptr [rbp - 128]
	mov rbx, qword ptr [rbp - 88]
	mov dword ptr [rbp - 520], eax
	mov qword ptr [rbp - 528], rcx
	jmp .L1170e6
.L117060:
	mov rbx, qword ptr [rbp - 88]
.L117064:
	and dword ptr [rbp - 1168], 0
	mov edi, r15d
	lea rsi, [rbp - 3296]
	lea rdx, [rbp - 1168]
	lea rcx, [rbp - 1376]
	call get_player_marker_data
	test eax, eax
	je .L1170e2
	cmp dword ptr [rbp - 1168], 0
	je .L1170e2
	vmovss xmm0, dword ptr [rbp - 3296]
	call is_finite_float_118b6f
	test eax, eax
	je .L1170e2
	vmovss xmm0, dword ptr [rbp - 3292]
	call is_finite_float_118b6f
	test eax, eax
	je .L1170e2
	vmovss xmm0, dword ptr [rbp - 3288]
	call is_finite_float_118b6f
	test eax, eax
	je .L1170e2
	mov eax, dword ptr [rbp - 3288]
	mov rcx, qword ptr [rbp - 3296]
	mov dword ptr [rbp - 520], eax
	mov qword ptr [rbp - 528], rcx
.L1170e2:
	mov r15, qword ptr [rbp - 128]
.L1170e6:
	vmovss xmm0, dword ptr [rbp - 528]
.L1170ee:
	vmovaps xmmword ptr [rbp - 112], xmm0
	call is_finite_float_118b6f
	test eax, eax
	je .L1174d2
	vmovss xmm0, dword ptr [rbp - 524]
	vmovss dword ptr [rbp - 152], xmm0
	call is_finite_float_118b6f
	test eax, eax
	je .L1174d2
	vmovss xmm0, dword ptr [rbp - 520]
	vmovss dword ptr [rbp - 176], xmm0
	call is_finite_float_118b6f
	test eax, eax
	je .L1174d2
	mov rax, qword ptr [rip + online_blip_records]
	lea rcx, [rax + 464]
	push 64
	pop rdx
	xor r15d, r15d
	xor r12d, r12d
.L117151:
	sub rdx, 1
	jb .L117178
	cmp byte ptr [rcx + 9], 0
	je .L11716b
	mov sil, byte ptr [rcx + 8]
	cmp sil, byte ptr [r13]
	cmove r15, rcx
	jmp .L117172
.L11716b:
	test r12, r12
	cmove r12, rcx
.L117172:
	add rcx, 60
	jmp .L117151
.L117178:
	test r15, r15
	je .L1171d1
	cmp byte ptr [r13 + 5], 0
	je .L1171a1
	mov eax, dword ptr [rax + 12]
	xor edx, edx
	add eax, ebx
	push 3
	pop rcx
	div ecx
	test edx, edx
	je .L1171a1
	mov rax, qword ptr [rbp - 192]
	mov dword ptr [r15 + 28], eax
	jmp .L1171d6
.L1171a1:
	mov edi, dword ptr [r15]
	call has_waypoint
	test eax, eax
	je .L1171ed
	mov al, byte ptr [r15 + 10]
	cmp al, byte ptr [r13 + 3]
	jne .L1171e3
	cmp byte ptr [r15 + 11], 0
	je .L1171c5
	cmp byte ptr [r13 + 1], 0
	je .L1171e3
.L1171c5:
	mov qword ptr [rbp - 88], rbx
	mov r12, r15
	jmp .L11733b
.L1171d1:
	test r12, r12
	jne .L117212
.L1171d6:
	mov r12, qword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 128]
	jmp .L1174d2
.L1171e3:
	mov rdi, r15
	call count_and_drop_blip_record
	jmp .L11720b
.L1171ed:
	mov rax, qword ptr [rip + online_blip_records]
	inc dword ptr [rax + 12288]
	mov edi, dword ptr [r15 + 4]
	call remove_or_refresh_blip
	mov rdi, r15
	call release_remote_blip_record
.L11720b:
	test r12, r12
	cmove r12, r15
.L117212:
	lea r15, [rbp - 528]
	mov edi, 2889493035
	mov qword ptr [rbp - 88], rbx
	mov rsi, r15
	call get_valid_new_blip
	mov ebx, eax
	test eax, eax
	je .L117235
	mov r15d, ebx
	jmp .L11725a
.L117235:
	cmp byte ptr [r13 + 3], 0
	mov edi, 2892655483
	mov eax, 4205537449
	mov rsi, r15
	cmove edi, eax
	call get_valid_new_blip
	test eax, eax
	je .L1174e2
.L117257:
	mov r15d, eax
.L11725a:
	lea rsi, [r13 + 64]
	mov edi, r15d
	call set_blip_name
	test ebx, ebx
	jne .L117277
	mov edi, r15d
	mov esi, 4205537449
	call set_blip_attribute
.L117277:
	cmp byte ptr [r13 + 1], 0
	je .L117291
	mov edi, r15d
	mov esi, 2622093818
	call set_blip_attribute
	mov al, byte ptr [r13 + 1]
	jmp .L117293
.L117291:
	xor eax, eax
.L117293:
	mov dword ptr [r12], r15d
	test ebx, ebx
	lea rdi, [r12 + 36]
	lea rsi, [r13 + 64]
	mov cl, byte ptr [r13]
	mov byte ptr [r12 + 8], cl
	mov byte ptr [r12 + 9], 1
	mov cl, byte ptr [r13 + 3]
	mov byte ptr [r12 + 10], cl
	mov byte ptr [r12 + 11], al
	mov rax, qword ptr [rbp - 192]
	setne byte ptr [r12 + 12]
	mov dword ptr [r12 + 28], eax
	mov rax, qword ptr [rbp - 528]
	mov qword ptr [r12 + 16], rax
	mov eax, dword ptr [rbp - 520]
	mov dword ptr [r12 + 24], eax
	call copy_name_capped
	mov rdi, r12
	call store_blip_attachment
	test ebx, ebx
	je .L117301
	mov edi, r15d
	call enlarge_waypoint_blip
.L117301:
	mov rax, qword ptr [rip + online_blip_records]
	inc dword ptr [rax + 12276]
	vmovss xmm0, dword ptr [rbp - 528]
	vmovss xmm2, dword ptr [rbp - 524]
	vmovss xmm1, dword ptr [rbp - 520]
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovss dword ptr [rbp - 152], xmm2
	vmovss dword ptr [rbp - 176], xmm1
.L11733b:
	mov rax, qword ptr [rbp - 192]
	mov dword ptr [r12 + 28], eax
	mov ebx, dword ptr [r12]
	mov r15d, dword ptr [r13 + 8]
	call get_theme_accent_color
	mov edi, r15d
	mov esi, eax
	call adjust_blip_color
	mov edi, ebx
	mov esi, eax
	call set_blip_custom_color
	vmovss xmm3, dword ptr [rbp - 152]
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovss xmm2, dword ptr [rbp - 176]
	vsubss xmm1, xmm3, dword ptr [r12 + 20]
	vsubss xmm0, xmm0, dword ptr [r12 + 16]
	vsubss xmm2, xmm2, dword ptr [r12 + 24]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vucomiss xmm1, dword ptr [rip + int_240044]
	vmovaps xmm2, xmm3
	vmovss dword ptr [rbp - 176], xmm1
	jbe .L1173f2
	mov edi, dword ptr [r12]
	lea rsi, [rbp - 528]
	lea rbx, [r12 + 16]
	call set_blip_position
	mov eax, dword ptr [rbp - 520]
	vmovss xmm2, dword ptr [rbp - 152]
	mov dword ptr [rbx + 8], eax
	mov rax, qword ptr [rbp - 528]
	mov qword ptr [rbx], rax
	mov rax, qword ptr [rip + online_blip_records]
	inc dword ptr [rax + 12284]
.L1173f2:
	cmp byte ptr [r12 + 12], 0
	mov r15, qword ptr [rbp - 128]
	je .L117417
	mov edi, dword ptr [r12]
	vmovss dword ptr [rbp - 152], xmm2
	call enlarge_waypoint_blip
	vmovss xmm2, dword ptr [rbp - 152]
.L117417:
	mov rax, qword ptr [rbp - 80]
	cmp byte ptr [rax + 50], 0
	je .L11743d
	mov rax, qword ptr [rbp - 80]
	cmp byte ptr [rax + 48], 0
	je .L11743d
	cmp byte ptr [r13 + 1], 0
	jne .L11743d
	cmp byte ptr [r13 + 2], 0
	je .L117519
.L11743d:
	mov edi, dword ptr [r12 + 4]
	test edi, edi
	je .L117459
	call remove_or_refresh_blip
	and dword ptr [r12 + 4], 0
	mov rdi, r12
	call store_blip_attachment
.L117459:
	cmp byte ptr [r12 + 11], 0
	jne .L11747c
	cmp byte ptr [r13 + 1], 0
	je .L11747c
	mov edi, dword ptr [r12]
	mov esi, 2622093818
	call set_blip_attribute
	mov byte ptr [r12 + 11], 1
.L11747c:
	add r13, 64
	lea rbx, [r12 + 36]
	mov cl, 1
	xor eax, eax
.L117489:
	cmp rax, 23
	ja .L1174ae
	test cl, 1
	je .L1174ae
	mov cl, byte ptr [r12 + rax + 36]
	mov dl, byte ptr [r14 + rax]
	mov esi, ecx
	or sil, dl
	je .L1174ca
	cmp cl, dl
	sete cl
	inc rax
	jmp .L117489
.L1174ae:
	test cl, 1
	jne .L1174ca
	mov edi, dword ptr [r12]
	mov rsi, r13
	call set_blip_name
	mov rdi, rbx
	mov rsi, r13
	call copy_name_capped
.L1174ca:
	mov r12, qword ptr [rbp - 64]
.L1174ce:
	mov rbx, qword ptr [rbp - 88]
.L1174d2:
	mov r13, qword ptr [rbp - 80]
	inc rbx
	add r14, 88
	jmp .L116f39
.L1174e2:
	cmp byte ptr [r13 + 3], 0
	je .L117502
	mov edi, 4205537449
	lea rsi, [rbp - 528]
	call get_valid_new_blip
	test eax, eax
	jne .L117257
.L117502:
	mov rax, qword ptr [rip + online_blip_records]
	mov r12, qword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 128]
	inc dword ptr [rax + 12292]
	jmp .L1174ce
.L117519:
	mov rax, qword ptr [rbp - 80]
	vcvtsd2ss xmm0, xmm15, qword ptr [rax + 72]
	vmovaps xmm1, xmmword ptr [rbp - 112]
	vsubss xmm3, xmm1, xmm0
	vcvtsd2ss xmm1, xmm15, qword ptr [rax + 80]
	vsubss xmm1, xmm2, xmm1
	vmulss xmm0, xmm1, xmm1
	vfmadd231ss xmm0, xmm3, xmm3
	vmovss dword ptr [rbp - 112], xmm0
	call is_finite_float_118b6f
	test eax, eax
	je .L11743d
	mov edi, dword ptr [r12 + 4]
	xor eax, eax
	lea rcx, [rip + online_players_data_242790]
	test edi, edi
	sete al
	vmovss xmm0, dword ptr [rcx + 4*rax]
	vucomiss xmm0, dword ptr [rbp - 112]
	jbe .L11743d
	test edi, edi
	je .L117656
	call has_waypoint
	test eax, eax
	jne .L117591
	and dword ptr [r12 + 4], 0
	mov rdi, r12
	call store_blip_attachment
.L117591:
	mov ebx, dword ptr [r12 + 4]
	test ebx, ebx
	je .L117656
.L11759e:
	vmovss xmm0, dword ptr [rbp - 176]
	vucomiss xmm0, dword ptr [rip + int_240044]
	jbe .L1175c3
	mov edi, ebx
	lea rsi, [rbp - 528]
	call set_blip_position
	mov ebx, dword ptr [r12 + 4]
.L1175c3:
	vmovss xmm0, dword ptr [r13 + 12]
	mov edi, ebx
	vmovss dword ptr [rbp - 112], xmm0
	call get_blip_entry
	test rax, rax
	je .L11764d
	vmovss xmm0, dword ptr [rbp - 112]
	mov r15, rax
	call is_finite_float_118b6f
	test eax, eax
	je .L11764d
	vmovss xmm0, dword ptr [rbp - 112]
	lea rdi, [rbp - 3296]
	lea rsi, [rbp - 1168]
	call sin_cos_approx
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vmovss xmm1, dword ptr [rbp - 3296]
	mov rdi, r15
	vxorps xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rbp - 1168]
	call set_blip_rotation
	test eax, eax
	je .L11764d
	vmovss xmm0, dword ptr [rip + int_240a10]
	mov rdi, r15
	mov esi, 2031478856
	call set_blip_scale_if_sprite
	mov edi, ebx
	mov esi, 16777215
	call set_blip_custom_color
.L11764d:
	mov r15, qword ptr [rbp - 128]
	jmp .L117459
.L117656:
	cmp dword ptr [rbp - 196], 0
	jle .L117459
	mov rax, qword ptr [rbp - 192]
	cmp eax, dword ptr [r12 + 32]
	js .L117459
	dec dword ptr [rbp - 196]
	mov edi, 2731323842
	lea rsi, [rbp - 528]
	call add_blip_at_position
	test eax, eax
	je .L11770a
	mov edi, eax
	mov ebx, eax
	call get_blip_entry
	test rax, rax
	je .L117703
	mov eax, ebx
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_SET_BLIP_SPRITE
	lea rsi, [rbp - 1168]
	mov qword ptr [rbp - 1168], rax
	mov qword ptr [rbp - 1160], 2031478856
	and qword ptr [rbp - 1152], 0
	vmovups ymmword ptr [rbp - 3296], ymm0
	push 3
	pop rdx
	lea rcx, [rbp - 3296]
	vzeroupper
	call call_native_guarded
	mov rdi, r12
	mov dword ptr [r12 + 4], ebx
	call store_blip_attachment
	mov ebx, dword ptr [r12 + 4]
	test ebx, ebx
	je .L117459
	jmp .L11759e
.L117703:
	mov edi, ebx
	call remove_blip
.L11770a:
	and dword ptr [r12 + 4], 0
	mov eax, dword ptr [rbp - 96]
	mov dword ptr [r12 + 32], eax
	jmp .L117459
.L11771d:
	mov ebx, 473
.L117722:
	cmp rbx, 4313
	je .L11774e
	mov rax, qword ptr [rip + online_blip_records]
	cmp byte ptr [rax + rbx], 0
	je .L117748
	inc dword ptr [rax + 12288]
	lea rdi, [rax + rbx - 9]
	call release_remote_blip_record
.L117748:
	add rbx, 60
	jmp .L117722
.L11774e:
	mov sil, byte ptr [r13 + 53]
	mov rax, qword ptr [r13 + 144]
	push -1
	pop r13
	test rax, rax
	je .L117790
	mov rcx, qword ptr [rax + 32]
	test rcx, rcx
	je .L117790
	add rcx, 500
	mov edi, 1000
	xor edx, edx
	mov r13d, 9999
	mov rax, rcx
	div rdi
	cmp rcx, 9999000
	cmovb r13d, eax
.L117790:
	mov rax, qword ptr [rbp - 80]
	xor r14d, r14d
	movzx r15d, byte ptr [rax + 54]
	mov bl, byte ptr [rax + 55]
	mov rax, qword ptr [rbp - 144]
	mov byte ptr [rbp - 3456], r14b
	mov byte ptr [rbp - 252], r14b
	mov byte ptr [rbp - 264], r14b
	mov byte ptr [rbp - 1376], r14b
	test eax, eax
	je .L1178f0
	mov rcx, qword ptr [rbp - 48]
	cdqe
	add rcx, 4392
	push 1
	pop rdx
.L1177da:
	cmp rdx, rax
	jge .L1177fa
	mov rdi, rcx
	mov r8b, byte ptr [rcx]
	cmp r8b, byte ptr [r12]
	jb .L1177ee
	mov rdi, r12
.L1177ee:
	inc rdx
	add rcx, 88
	mov r12, rdi
	jmp .L1177da
.L1177fa:
	test sil, sil
	je .L117829
	cmp byte ptr [r12], sil
	jae .L11780b
	add r12, 64
	jmp .L11781a
.L11780b:
	lea rdi, [rip + aYou]
	call translate_text
	mov r12, rax
.L11781a:
	lea rdi, [rbp - 1376]
	mov rsi, r12
	call copy_string
.L117829:
	mov rsi, qword ptr [rbp - 144]
	lea rdi, [rbp - 264]
	inc esi
	call write_number_text
	lea rsi, [rip + online_players_data_25e5c2]
	mov rdi, rax
	call copy_string
	cmp r13d, -1
	je .L117871
	lea rdi, [rbp - 252]
	mov esi, r13d
	call write_number_text
	lea rsi, [rip + online_players_data_24d8a1]
	mov rdi, rax
	call copy_string
.L117871:
	test r15d, r15d
	je .L11788a
	test bl, bl
	je .L11788a
	lea rbx, [rbp - 3456]
	lea rdi, [rip + aYourArea]
	jmp .L1178e0
.L11788a:
	test r15d, r15d
	je .L1178f0
	mov rax, qword ptr [rbp - 48]
	xor esi, esi
	add rax, 4368
.L11789b:
	sub qword ptr [rbp - 128], 1
	jb .L1178b0
	cmp byte ptr [rax - 64], r15b
	cmove rsi, rax
	add rax, 88
	jmp .L11789b
.L1178b0:
	test rsi, rsi
	je .L1178c3
	lea rdi, [rbp - 3456]
	call copy_string
	jmp .L1178d6
.L1178c3:
	lea rdi, [rbp - 3455]
	mov esi, r15d
	mov byte ptr [rdi - 1], 35
	call write_number_text
.L1178d6:
	mov rbx, rax
	lea rdi, [rip + aSArea]
.L1178e0:
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call copy_string
.L1178f0:
	mov edi, 1928758361
	call find_hash_table_entry
	test rax, rax
	je .L117903
	mov r14d, dword ptr [rax + 4]
.L117903:
	mov dword ptr [rip + is_draw_overridden], r14d
	call get_free_draw_slots
	mov rbx, qword ptr [rbp - 80]
	mov dword ptr [rip + esp_box_style], eax
	or dword ptr [rip + selection_box_color_index], -1
	cmp byte ptr [rbx + 48], 0
	je .L11793a
	call is_game_in_single_session
	mov r15, qword ptr [rbp - 48]
	test eax, eax
	je .L11793e
	call get_menu_texture
	jmp .L117940
.L11793a:
	mov r15, qword ptr [rbp - 48]
.L11793e:
	xor eax, eax
.L117940:
	vmovss xmm0, dword ptr [rip + online_tag_text_size]
	vxorps xmm2, xmm2, xmm2
	mov qword ptr [rbp - 152], rax
	vdivss xmm1, xmm0, dword ptr [rip + int_2405e8]
	vcmpltss xmm0, xmm2, xmm0
	vbroadcastss xmm2, dword ptr [rip + int_2406a0]
	vaddss xmm1, xmm1, dword ptr [rip + int_2403e8]
	vblendvps xmm0, xmm2, xmm1, xmm0
	vmovss xmm2, dword ptr [rip + int_2406a0]
	vmaxss xmm0, xmm2, xmm0
	vmovss dword ptr [rip + int_2ca920], xmm0
	test rax, rax
	je .L117d2c
	movabs rax, 627065227264
	xor edx, edx
	mov r13, rbx
	cmp qword ptr [rax], 0
	je .L1179b4
	mov r14d, 64800
	add r14, qword ptr [rax]
	jmp .L1179b7
.L1179b4:
	xor r14d, r14d
.L1179b7:
	lea rdi, [rbp - 3296]
	mov ecx, 128
	xor eax, eax
	mov rbx, qword ptr [rip + shared_helper_state]
	rep stosd dword ptr es:[rdi], eax
	mov rax, qword ptr [r13 + 144]
	test rax, rax
	je .L1179dd
	mov edx, dword ptr [rax + 84]
.L1179dd:
	lea r15, [rbp - 3296]
	lea rsi, [rip + data_25d888]
	mov qword ptr [rbp - 64], rdx
	mov rdi, r15
	call copy_string
	push 1
	pop r12
	test rbx, rbx
	je .L117a25
	cmp byte ptr [rbx + 24], 0
	je .L117a25
	add rbx, 24
	mov rax, qword ptr [rbx + 31]
	mov qword ptr [rbp - 3201], rax
	vmovups ymm0, ymmword ptr [rbx]
	vmovups ymmword ptr [rbp - 3232], ymm0
	push 2
	pop r12
.L117a25:
	test r14, r14
	je .L117a8c
	cmp byte ptr [r14 + 348], 0
	je .L117a8c
	lea r13d, [r12 + 1]
	shl r12d, 6
	lea rdi, [rip + aServer]
	lea rbx, [rbp + r12 - 3296]
	vzeroupper
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call copy_string
	lea rsi, [rip + data_265711]
	mov rdi, rax
	call copy_string
	lea rcx, [r14 + 348]
	mov r12d, r13d
	mov r13, qword ptr [rbp - 80]
	vmovups xmm0, xmmword ptr [rcx]
	vmovups xmmword ptr [rax], xmm0
	mov rcx, qword ptr [rcx + 15]
	mov qword ptr [rax + 15], rcx
.L117a8c:
	cmp byte ptr [rbp - 1376], 0
	je .L117ae5
	lea r13d, [r12 + 1]
	shl r12d, 6
	lea rdi, [rip + aHost]
	lea rbx, [rbp + r12 - 3296]
	vzeroupper
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call copy_string
	lea rsi, [rip + data_2655e6]
	mov rdi, rax
	call copy_string
	lea rsi, [rbp - 1376]
	mov rdi, rax
	call copy_string
	mov r12d, r13d
	mov r13, qword ptr [rbp - 80]
.L117ae5:
	mov eax, r12d
	lea rdi, [rip + aPlayers]
	shl eax, 6
	lea rbx, [rbp + rax - 3296]
	vzeroupper
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call copy_string
	lea rsi, [rip + data_2655e6]
	mov rdi, rax
	call copy_string
	movzx esi, byte ptr [r13 + 58]
	mov rdi, rax
	inc esi
	call write_number_text
	lea rsi, [rip + data_25f1c7]
	mov rdi, rax
	call copy_string
	test r14, r14
	je .L117b50
	cmp byte ptr [r14 + 53], 0
	push 32
	pop rsi
	je .L117b53
	movzx esi, byte ptr [r14 + 53]
	jmp .L117b53
.L117b50:
	push 32
	pop rsi
.L117b53:
	mov rdi, rax
	lea r13d, [r12 + 1]
	call write_number_text
	cmp byte ptr [rbp - 252], 0
	je .L117bb1
	shl r13d, 6
	lea rdi, [rip + aPing]
	add r12d, 2
	lea rbx, [rbp + r13 - 3296]
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call copy_string
	lea rsi, [rip + data_2655e6]
	mov rdi, rax
	call copy_string
	lea rsi, [rbp - 252]
	mov rdi, rax
	call copy_string
	mov r13d, r12d
.L117bb1:
	mov eax, r13d
	lea rdi, [rip + aPacketLoss]
	lea r14d, [r13 + 1]
	shl eax, 6
	lea rbx, [rbp + rax - 3296]
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call copy_string
	lea rsi, [rip + data_2655e6]
	mov rdi, rax
	call copy_string
	mov rdi, rax
	push 10
	pop rcx
	xor edx, edx
	mov rax, qword ptr [rbp - 64]
	xor r12d, r12d
	div ecx
	mov ebx, edx
	mov esi, eax
	call write_number_text
	lea rsi, [rip + data_25feb0]
	mov rdi, rax
	call copy_string
	mov rdi, rax
	mov esi, ebx
	call write_number_text
	lea rsi, [rip + data_265118]
	mov rdi, rax
	call copy_string
	vcvtsi2sd xmm0, xmm15, r13d
	lea rbx, [rip + online_players_text_246b8b]
	vmovsd qword ptr [rbp - 144], xmm0
	vmovss xmm0, dword ptr [rip + int_23ff30]
.L117c47:
	cmp r14, r12
	je .L117d24
	vmovss dword ptr [rbp - 64], xmm0
	test r12, r12
	je .L117cae
	vmovss xmm1, dword ptr [rip + online_players_int_23fe44]
	vmovss xmm2, dword ptr [rip + int_2403e4]
	mov r13, qword ptr [rbp - 152]
	mov rsi, rbx
	mov edx, 11898018
	mov ecx, 255
	mov rdi, r13
	call draw_long_text
	vmovss xmm0, dword ptr [rip + int_2403e4]
	mov rdi, rbx
	call measure_text_width
	vaddss xmm0, xmm0, dword ptr [rip + int_23fc10]
	vmovss xmm1, dword ptr [rbp - 64]
	vaddss xmm1, xmm1, xmm0
	vmovss dword ptr [rbp - 64], xmm1
	jmp .L117cb5
.L117cae:
	mov r13, qword ptr [rbp - 152]
.L117cb5:
	vcvtsi2sd xmm0, xmm15, r12d
	vdivsd xmm0, xmm0, qword ptr [rbp - 144]
	mov edi, 15306688
	call blend_color_toward_accent
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rip + online_players_int_23fe44]
	vmovss xmm2, dword ptr [rip + int_2403e4]
	mov rdi, r13
	mov rsi, r15
	mov edx, eax
	mov ecx, 255
	call draw_long_text
	vmovss xmm0, dword ptr [rip + int_2403e4]
	mov rdi, r15
	call measure_text_width
	vmovss xmm1, dword ptr [rip + int_23fc10]
	vmovss xmm2, dword ptr [rbp - 64]
	inc r12
	add r15, 64
	vaddss xmm0, xmm0, xmm1
	vaddss xmm0, xmm2, xmm0
	jmp .L117c47
.L117d24:
	mov r15, qword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 80]
.L117d2c:
	mov eax, dword ptr [GAME_EAB6FE8]
	mov dword ptr [rbp - 128], eax
	cmp eax, 1
	ja .L117d5d
	mov esi, dword ptr [rbp - 128]
	lea rdi, [rbp - 1224]
	vxorps xmm0, xmm0, xmm0
	call get_camera_view_matrix
	and dword ptr [rip + box_world_position_z], 0
	and qword ptr [rip + box_world_position_xy], 0
.L117d5d:
	lea rax, [rbp - 1224]
	mov r12d, dword ptr [rbp - 224]
	add r15, 4368
	xor r13d, r13d
	vmovss xmm0, dword ptr [rax + 44]
	vmovss dword ptr [rbp - 96], xmm0
	vmovsd xmm0, qword ptr [rax + 36]
	vmovaps xmmword ptr [rbp - 192], xmm0
	vmovshdup xmm0, xmm0
	vmovaps xmmword ptr [rbp - 224], xmm0
.L117d98:
	sub r12, 1
	jb .L118345
	cmp byte ptr [rbx + 50], 0
	je .L118345
	cmp dword ptr [rip + online_players_int_2ca928], 0
	je .L118345
	and qword ptr [rbp - 1504], 0
	and dword ptr [rbp - 204], 0
	and dword ptr [rbp - 200], 0
	lea rsi, [rbp - 1168]
	lea rdx, [rbp - 204]
	lea rcx, [rbp - 200]
	movzx edi, byte ptr [r15 - 64]
	call get_player_marker_data
	mov qword ptr [rbp - 48], r15
	test eax, eax
	je .L1182c0
	cmp dword ptr [rbp - 204], 0
	je .L1182c0
	mov r14d, dword ptr [rbp - 200]
	test r14d, r14d
	je .L117e3c
	vmovsd xmm1, qword ptr [rbp - 1168]
	vmovss xmm0, dword ptr [rip + int_2407e0]
.L117e23:
	vmovshdup xmm2, xmm1
	vmovsd qword ptr [rbp - 656], xmm1
	vaddss xmm0, xmm0, dword ptr [rbp - 1160]
	jmp .L117eca
.L117e3c:
	mov rax, qword ptr [rbp - 48]
	cmp byte ptr [rax - 61], 0
	jne .L117eac
	cmp qword ptr [rip + synced_vehicle_table], 0
	je .L117e9e
	mov rax, qword ptr [rbp - 48]
	xor esi, esi
	movzx ebx, byte ptr [rax - 64]
	mov edi, ebx
	call get_player_vehicle_slot
	test rax, rax
	je .L117e9e
	mov edi, ebx
	mov r15, rax
	call find_car_copy_of_player
	test rax, rax
	jne .L1182c0
	cmp byte ptr [r15 + 1], 0
	je .L117e9e
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov rax, qword ptr [rax + 19168]
	sub rax, qword ptr [r15 + 40]
	cmp rax, 2499
	jbe .L1182c0
.L117e9e:
	mov rax, qword ptr [rbp - 48]
	cmp byte ptr [rax - 61], 0
	je .L118330
.L117eac:
	vcvtpd2ps xmm1, xmmword ptr [rax - 24]
	vmovlpd qword ptr [rbp - 656], xmm1
	vmovshdup xmm2, xmm1
	vcvtsd2ss xmm0, xmm15, qword ptr [rax - 8]
	vaddss xmm0, xmm0, dword ptr [rip + int_240680]
.L117eca:
	cmp dword ptr [rbp - 128], 1
	vmovss dword ptr [rbp - 648], xmm0
	jbe .L117ef7
	vxorps xmm0, xmm0, xmm0
	mov r14, qword ptr [rbp - 48]
	mov r15b, 1
	mov bl, 1
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovss xmm0, dword ptr [rip + online_players_int_240a90]
	jmp .L117fc1
.L117ef7:
	lea rdi, [rbp - 1224]
	lea rsi, [rbp - 656]
	lea rdx, [rbp - 1504]
	lea rcx, [rbp - 1500]
	vmovaps xmmword ptr [rbp - 176], xmm2
	vmovaps xmmword ptr [rbp - 64], xmm1
	vmovss dword ptr [rbp - 144], xmm0
	call project_world_to_screen
	vmovaps xmm3, xmmword ptr [rbp - 64]
	vbroadcastss xmm1, dword ptr [rip + int_2401d4]
	vmovss xmm4, dword ptr [rbp - 144]
	mov ebx, eax
	mov r15b, 1
	or r14d, eax
	vmovaps xmm0, xmm3
	vfmsub231ps xmm0, xmm1, xmmword ptr [rbp - 192]
	vmovlps qword ptr [rbp - 1632], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 1624], xmm4
	je .L117f79
	mov r14, qword ptr [rbp - 48]
.L117f72:
	vmovaps xmmword ptr [rbp - 112], xmm0
	jmp .L117f8d
.L117f79:
	mov r14, qword ptr [rbp - 48]
	vmovaps xmmword ptr [rbp - 112], xmm0
	cmp byte ptr [r14 - 61], 0
	je .L1182d1
.L117f8d:
	vmovaps xmm2, xmmword ptr [rbp - 176]
	vsubss xmm1, xmm3, dword ptr [rbp - 192]
	vsubss xmm0, xmm4, dword ptr [rbp - 96]
	test ebx, ebx
	vsubss xmm2, xmm2, dword ptr [rbp - 224]
	sete bl
	vmulss xmm2, xmm2, xmm2
	vfmadd231ss xmm2, xmm1, xmm1
	vfmadd231ss xmm2, xmm0, xmm0
	vsqrtss xmm0, xmm2, xmm2
.L117fc1:
	cmp byte ptr [r14 - 63], 0
	je .L117fd4
	mov dword ptr [rbp - 176], 0
	jmp .L117fe2
.L117fd4:
	cmp byte ptr [r14 - 62], 0
	sete al
	mov dword ptr [rbp - 176], eax
.L117fe2:
	mov dword ptr [rbp - 144], r15d
	vmovss dword ptr [rbp - 64], xmm0
	call is_finite_float_118b6f
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	vmovss xmm5, dword ptr [rbp - 64]
	vmovaps xmm0, xmm3
	test eax, eax
	je .L118065
	vaddss xmm1, xmm5, dword ptr [rip + int_240208]
	vdivss xmm0, xmm5, dword ptr [rip + int_23fd20]
	vmovss xmm4, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rip + int_23fd88]
	vdivss xmm1, xmm1, dword ptr [rip + online_players_int_240818]
	vcmpltss xmm2, xmm2, xmm5
	vaddss xmm0, xmm0, dword ptr [rip + int_24005c]
	vaddss xmm1, xmm1, xmm4
	vblendvps xmm1, xmm4, xmm1, xmm2
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x25,0xf0,0xb9,0x12,0x00
.else
	.byte 0xc5,0xfb,0x12,0x25,0x27,0xbc,0x12,0x00
.endif
	vinsertps xmm0, xmm0, xmm1, 16
	vcmpltps xmm2, xmm0, xmm4
	vminps xmm0, xmm3, xmm0
	vblendvps xmm0, xmm0, xmm4, xmm2
.L118065:
	movsxd r15, r13d
	vmovsd xmm1, qword ptr [rip + online_players_long_242580]
	imul rcx, r15, 52
	lea r14, [rbp + rcx - 3296]
	and dword ptr [r14 + 28], 0
	lea rdi, [r14 + 28]
	vmovsd qword ptr [r14 + 40], xmm1
	mov dword ptr [r14 + 48], 1065353216
	test bl, bl
	je .L1180fb
	cmp byte ptr [rbp - 144], 0
	jne .L1182c0
	vmovss xmm0, dword ptr [rip + online_players_int_2409b4]
	vmovaps xmm1, xmmword ptr [rbp - 112]
	vbroadcastss xmm2, dword ptr [rip + int_240a94]
	mov dword ptr [r14 + 28], 2
	vminss xmm0, xmm0, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_240a94]
	vblendvps xmm0, xmm0, xmm2, xmm1
	vmovsd xmm1, qword ptr [rip + online_players_long_242460]
	vmovss dword ptr [r14 + 32], xmm0
	vmovsd qword ptr [r14 + 36], xmm1
	call keep_label_clear_of_area
	vmovsd xmm3, qword ptr [rbp - 1504]
	jmp .L118264
.L1180fb:
	vmovsd xmm3, qword ptr [rbp - 1504]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm3, xmm1
	jb .L118187
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm1, xmm3
	jb .L118187
	vmovshdup xmm1, xmm3
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm1, xmm2
	jb .L118187
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vucomiss xmm2, xmm1
	jb .L118187
	vmovss xmm1, dword ptr [rbp - 64]
	vucomiss xmm1, dword ptr [rip + int_23fd8c]
	seta cl
	test cl, al
	jne .L1182c0
	mov dword ptr [r14 + 28], 1
	vmovlps qword ptr [r14 + 32], xmm3
	vmovss dword ptr [r14 + 44], xmm0
	vmovshdup xmm0, xmm0
	vmulss xmm1, xmm0, dword ptr [rip + int_240138]
	cmp byte ptr [rbp - 176], 0
	jne .L11817c
	vmovaps xmm0, xmm1
.L11817c:
	vmovss dword ptr [r14 + 48], xmm0
	jmp .L118264
.L118187:
	vbroadcastss xmm0, dword ptr [rip + int_24022c]
	mov dword ptr [r14 + 28], 2
	vmovaps xmmword ptr [rbp - 112], xmm3
	mov rbx, rdi
	vaddps xmm0, xmm3, xmm0
	vmovaps xmmword ptr [rbp - 144], xmm0
	call absolute_float
	vmovss dword ptr [rbp - 88], xmm0
	vmovshdup xmm0, xmmword ptr [rbp - 144]
	vmovaps xmmword ptr [rbp - 176], xmm0
	call absolute_float
	vmovss xmm1, dword ptr [rbp - 88]
	vmovaps xmm4, xmmword ptr [rbp - 144]
	vmovsd xmm3, qword ptr [rip + online_players_long_242590]
	vmaxss xmm0, xmm1, xmm0
	vmaxss xmm0, xmm0, dword ptr [rip + int_2408b8]
	vmovss xmm1, dword ptr [rip + int_240138]
	vdivss xmm0, xmm1, xmm0
	vbroadcastss xmm1, dword ptr [rip + int_240138]
	vbroadcastss xmm0, xmm0
	vfmadd213ps xmm0, xmm4, xmm1
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x0d,0x15,0xc2,0x12,0x00
.else
	.byte 0xc5,0xfb,0x12,0x0d,0x4c,0xc4,0x12,0x00
.endif
	vcmpltps xmm2, xmm0, xmm1
	vminps xmm0, xmm3, xmm0
	vblendvps xmm0, xmm0, xmm1, xmm2
	vmovaps xmm1, xmm4
	vmovlps qword ptr [r14 + 32], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vmulss xmm0, xmm0, dword ptr [rip + int_2403d0]
	vmulss xmm0, xmm0, dword ptr [rip + int_240694]
	call atan2_approx
	vmulss xmm0, xmm0, dword ptr [rip + int_23fca4]
	mov rdi, rbx
	vmovss dword ptr [r14 + 40], xmm0
	call keep_label_clear_of_area
	vmovaps xmm3, xmmword ptr [rbp - 112]
.L118264:
	mov rcx, qword ptr [rbp - 48]
	vmovss xmm0, dword ptr [rbp - 64]
	mov al, byte ptr [rcx - 64]
	mov byte ptr [r14], al
	mov al, byte ptr [rcx - 60]
	mov qword ptr [rbp + 8*r15 - 528], rcx
	mov byte ptr [r14 + 2], al
	mov rax, qword ptr [rbp - 656]
	vmovss dword ptr [r14 + 4], xmm0
	vmovlps qword ptr [r14 + 20], xmm3
	mov qword ptr [r14 + 8], rax
	mov eax, dword ptr [rbp - 648]
	mov dword ptr [r14 + 16], eax
	mov ebx, dword ptr [rcx - 56]
	call get_theme_accent_color
	mov edi, ebx
	mov esi, eax
	call adjust_blip_color
	lea r13d, [r15 + 1]
	mov dword ptr [rbp + 4*r15 - 3584], eax
.L1182c0:
	mov r15, qword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 80]
	add r15, 88
	jmp .L117d98
.L1182d1:
	lea rdi, [rbp - 1224]
	lea rsi, [rbp - 1632]
	lea rdx, [rbp - 240]
	lea rcx, [rbp - 256]
	call project_world_to_screen
	vmovss xmm4, dword ptr [rbp - 144]
	vmovaps xmm3, xmmword ptr [rbp - 64]
	test eax, eax
	je .L117f8d
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vxorps xmm2, xmm2, xmm2
	xor r15d, r15d
	vsubss xmm0, xmm1, dword ptr [rbp - 240]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
	jmp .L117f72
.L118330:
	vmovsd xmm1, qword ptr [rbp - 1168]
	vmovss xmm0, dword ptr [rip + int_23fd1c]
	jmp .L117e23
.L118345:
	mov eax, r13d
	sar eax, 31
	andn eax, eax, r13d
	cmp eax, 32
	push 32
	pop r14
	cmovl r14d, eax
	xor ebx, ebx
	mov dword ptr [rbp - 176], eax
.L118363:
	cmp rbx, r14
	je .L1183dc
	imul rax, rbx, 52
	vmovss xmm0, dword ptr [rbp + rax - 3292]
	vmovss dword ptr [rbp - 64], xmm0
	call is_finite_float_118b6f
	vmovss xmm0, dword ptr [rip + online_players_int_24037c]
	test eax, eax
	je .L118390
	vmovss xmm0, dword ptr [rbp - 64]
.L118390:
	mov rax, rbx
.L118393:
	test rax, rax
	jle .L1183c3
	vmovss xmm1, dword ptr [rbp + 4*rax - 1636]
	vucomiss xmm1, xmm0
	jbe .L1183c5
	mov ecx, dword ptr [rbp + 4*rax - 660]
	vmovss dword ptr [rbp + 4*rax - 1632], xmm1
	mov dword ptr [rbp + 4*rax - 656], ecx
	dec rax
	jmp .L118393
.L1183c3:
	xor eax, eax
.L1183c5:
	cdqe
	mov dword ptr [rbp + 4*rax - 656], ebx
	vmovss dword ptr [rbp + 4*rax - 1632], xmm0
	inc rbx
	jmp .L118363
.L1183dc:
	mov dword ptr [rbp - 112], r13d
	xor r13d, r13d
	mov qword ptr [rbp - 192], r14
.L1183ea:
	cmp r13, r14
	je .L1185c8
	movsxd rax, dword ptr [rbp + 4*r13 - 656]
	imul rcx, rax, 52
	mov rax, qword ptr [rbp + 8*rax - 528]
	lea r14, [rbp + rcx - 3296]
	xor ecx, ecx
	vmovss xmm0, dword ptr [r14 + 32]
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [r14 + 36]
	vmovss dword ptr [rbp - 144], xmm0
	vmovss xmm0, dword ptr [r14 + 44]
.L118430:
	mov dl, byte ptr [rax]
	test dl, dl
	je .L118446
	xor esi, esi
	cmp dl, -64
	setge sil
	inc rax
	add ecx, esi
	jmp .L118430
.L118446:
	mov eax, ecx
	xor ecx, ecx
	vcvtsi2ss xmm1, xmm15, rax
	vmulss xmm1, xmm1, dword ptr [rip + online_players_int_240518]
	vbroadcastss xmm0, xmm0
	vmulss xmm1, xmm1, dword ptr [rip + int_2408c4]
	vmaxss xmm1, xmm1, dword ptr [rip + int_240238]
	vmulss xmm1, xmm1, dword ptr [rip + int_240354]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x71,0x0c,0x0d,0xe2,0x88,0x12,0x00,0x0e
.else
	.byte 0xc4,0xe3,0x71,0x0c,0x0d,0x29,0x8b,0x12,0x00,0x0e
.endif
	vmulps xmm0, xmm0, xmm1
	vdivps xmm0, xmm0, xmmword ptr [rip + block_241dd0]
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovshdup xmm0, xmm0
	vmovaps xmmword ptr [rbp - 128], xmm0
.L118498:
	cmp ecx, 8
	je .L118573
	lea r12, [rbp - 1156]
	xor r15d, r15d
	mov dword ptr [rbp - 48], ecx
	push -1
	pop rbx
.L1184b1:
	cmp r15, r13
	jae .L118530
	test ebx, ebx
	jns .L118530
	mov eax, dword ptr [rbp + 4*r15 - 1504]
	cmp eax, dword ptr [r14 + 28]
	jne .L118527
	vmovss xmm0, dword ptr [rbp - 64]
	vsubss xmm0, xmm0, dword ptr [r12 - 12]
	call absolute_float
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rip + int_240138]
	vaddss xmm1, xmm1, dword ptr [r12 - 4]
	vmulss xmm1, xmm1, xmm2
	vucomiss xmm1, xmm0
	jbe .L118527
	vmovss xmm0, dword ptr [rbp - 144]
	vsubss xmm0, xmm0, dword ptr [r12 - 8]
	call absolute_float
	vmovaps xmm1, xmmword ptr [rbp - 128]
	vaddss xmm1, xmm1, dword ptr [r12]
	vmulss xmm1, xmm1, dword ptr [rip + int_240138]
	vucomiss xmm1, xmm0
	jbe .L118527
	mov ebx, r15d
.L118527:
	inc r15
	add r12, 16
	jmp .L1184b1
.L118530:
	mov ecx, dword ptr [rbp - 48]
	test ebx, ebx
	js .L118573
	mov eax, ebx
	vmovaps xmm0, xmmword ptr [rbp - 128]
	inc ecx
	shl rax, 4
	vaddss xmm0, xmm0, dword ptr [rbp + rax - 1156]
	vmulss xmm0, xmm0, dword ptr [rip + int_24022c]
	vaddss xmm0, xmm0, dword ptr [rbp + rax - 1164]
	vaddss xmm0, xmm0, dword ptr [rip + int_2408c8]
	vmovss dword ptr [rbp - 144], xmm0
	jmp .L118498
.L118573:
	vmovss xmm1, dword ptr [rbp - 144]
	vmovss xmm0, dword ptr [rbp - 64]
	mov rax, r13
	shl rax, 4
	vmovss dword ptr [r14 + 36], xmm1
	vmovss dword ptr [rbp + rax - 1168], xmm0
	vmovss dword ptr [rbp + rax - 1164], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 80]
	mov ecx, dword ptr [r14 + 28]
	mov r14, qword ptr [rbp - 192]
	mov dword ptr [rbp + 4*r13 - 1504], ecx
	inc r13
	vmovlps qword ptr [rbp + rax - 1160], xmm1
	jmp .L1183ea
.L1185c8:
	mov eax, dword ptr [rbp - 176]
	mov r10, qword ptr [rip + online_blip_records]
	imul r12, rax, 52
	lea r13, [r10 + 80]
	xor eax, eax
.L1185df:
	cmp rax, 32
	je .L118621
	imul rcx, rax, 12
	xor edx, edx
	xor edi, edi
	lea rsi, [r13 + rcx]
.L1185f2:
	cmp r12, rdi
	je .L118612
	mov r8b, byte ptr [rbp + rdi - 3296]
	xor r9d, r9d
	cmp r8b, byte ptr [rsi]
	sete r9b
	add rdi, 52
	or edx, r9d
	jmp .L1185f2
.L118612:
	test edx, edx
	jne .L11861c
	mov byte ptr [r10 + rcx + 82], 0
.L11861c:
	inc rax
	jmp .L1185df
.L118621:
	xor r14d, r14d
	mov qword ptr [rbp - 80], r10
	mov qword ptr [rbp - 128], r13
.L11862c:
	cmp r12, r14
	je .L11878c
	mov al, byte ptr [rbp + r14 - 3296]
	movzx edi, al
	mov byte ptr [rbp - 64], al
	call find_player_slot_index
	mov r15d, dword ptr [rbp + r14 - 3268]
	cmp r15d, 1
	jne .L118670
	vmovss xmm0, dword ptr [rbp + r14 - 3260]
	vxorps xmm1, xmm1, xmm1
	vsubss xmm0, xmm0, dword ptr [rbp + r14 - 3272]
	jmp .L11868c
.L118670:
	vmovss xmm1, dword ptr [rip + int_23ff14]
	vmovss xmm0, dword ptr [rbp + r14 - 3260]
	vmulss xmm1, xmm1, dword ptr [rbp + r14 - 3264]
.L11868c:
	mov eax, eax
	vmulss xmm3, xmm0, dword ptr [rip + int_2405e8]
	mov r10, qword ptr [rbp - 80]
	imul rbx, rax, 12
	cmp byte ptr [r10 + rbx + 82], 0
	lea r13, [r13 + rbx]
	je .L11875a
	movzx eax, byte ptr [r10 + rbx + 81]
	cmp r15d, eax
	jne .L11875a
	vmovss xmm2, dword ptr [r13 + 4]
	vmovss dword ptr [rbp - 144], xmm3
	vmovss dword ptr [rbp - 48], xmm1
	vsubss xmm0, xmm1, xmm2
	vmovss dword ptr [rbp - 176], xmm2
	vmovss dword ptr [rbp - 88], xmm0
	call absolute_float
	vmovss dword ptr [rbp - 192], xmm0
	vmovss xmm1, dword ptr [r13 + 8]
	vmovss xmm0, dword ptr [rbp - 144]
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 96], xmm1
	vmovss dword ptr [rbp - 224], xmm0
	call absolute_float
	vaddss xmm0, xmm0, dword ptr [rbp - 192]
	vmovss xmm1, dword ptr [rbp - 48]
	vmovss xmm3, dword ptr [rbp - 144]
	mov r10, qword ptr [rbp - 80]
	vucomiss xmm0, dword ptr [rip + online_players_int_23fc4c]
	ja .L11875a
	vmovss xmm0, dword ptr [rip + int_23ff64]
	vmovss xmm1, dword ptr [rbp - 88]
	vmovss xmm3, dword ptr [rbp - 224]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp - 176]
	vfmadd213ss xmm3, xmm0, dword ptr [rbp - 96]
.L11875a:
	vmovss dword ptr [r13 + 4], xmm1
	mov al, byte ptr [rbp - 64]
	add rbx, r10
	vmovss dword ptr [r13 + 8], xmm3
	add r14, 52
	mov byte ptr [r13], al
	mov byte ptr [rbx + 82], 1
	mov byte ptr [rbx + 81], r15b
	inc dword ptr [r10 + 12272]
	mov r13, qword ptr [rbp - 128]
	jmp .L11862c
.L11878c:
	cmp qword ptr [rbp - 152], 0
	mov eax, dword ptr [rbp - 112]
	je .L118a7e
	mov r13d, eax
.L1187a0:
	mov eax, dword ptr [rbp - 112]
	test eax, eax
	jle .L118a7e
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	dec eax
	xor ebx, ebx
	lea r14, [rbp - 3292]
	xor r15d, r15d
	mov dword ptr [rbp - 112], eax
.L1187c4:
	cmp r13, rbx
	je .L118827
	cmp byte ptr [r14 - 4], 0
	je .L11881e
	vmovss xmm0, dword ptr [r14]
	vmovss dword ptr [rbp - 64], xmm1
	vmovss dword ptr [rbp - 80], xmm0
	call is_finite_float_118b6f
	vmovss xmm1, dword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, xmm1
	ja .L11880a
	vmovss xmm0, dword ptr [rip + online_players_int_24037c]
	test eax, eax
	je .L118804
	vmovss xmm0, dword ptr [rbp - 80]
.L118804:
	vucomiss xmm0, xmm1
	jbe .L11881e
.L11880a:
	vmovss xmm1, dword ptr [rip + online_players_int_24037c]
	test eax, eax
	je .L11881b
	vmovss xmm1, dword ptr [rbp - 80]
.L11881b:
	mov r15d, ebx
.L11881e:
	inc rbx
	add r14, 52
	jmp .L1187c4
.L118827:
	movsxd r15, r15d
	imul rax, r15, 52
	lea r14, [rbp + rax - 3296]
	movzx edi, byte ptr [r14]
	call find_player_slot_index
	cmp dword ptr [r14 + 28], 1
	jne .L118a6e
	vmovss xmm0, dword ptr [r14 + 20]
	vmovss xmm1, dword ptr [r14 + 24]
	lea rdi, [r14 + 8]
	mov ebx, eax
	vmovss dword ptr [rbp - 80], xmm0
	vmovss dword ptr [rbp - 64], xmm1
	call set_world_draw_origin
	vmovss xmm0, dword ptr [rbp - 80]
	mov eax, ebx
	mov rcx, qword ptr [rip + online_blip_records]
	vmovss xmm1, dword ptr [rbp - 64]
	mov r12, qword ptr [rbp + 8*r15 - 528]
	mov ebx, dword ptr [rbp + 4*r15 - 3584]
	movzx r15d, byte ptr [r14 + 2]
	vmulss xmm0, xmm0, dword ptr [rip + int_23ff14]
	imul rax, rax, 12
	mov rdi, r12
	vmovss dword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rip + int_2405e8]
	vfmadd213ss xmm1, xmm0, dword ptr [rcx + rax + 88]
	vmovss xmm0, dword ptr [rip + int_240354]
	vmulss xmm0, xmm0, dword ptr [r14 + 44]
	vmovss dword ptr [rbp - 48], xmm0
	vmovss dword ptr [rbp - 64], xmm1
	vmulss xmm1, xmm0, dword ptr [rip + int_2402c8]
	vmulss xmm0, xmm0, dword ptr [rip + int_2405d4]
	vmovss dword ptr [rbp - 144], xmm0
	vmovaps xmm0, xmm1
	vmovss dword ptr [rbp - 128], xmm1
	call measure_text_width
	vmovss xmm4, dword ptr [rbp - 48]
	vmulss xmm1, xmm0, dword ptr [rip + int_2408c4]
	cmp r15b, 100
	vmulss xmm2, xmm4, dword ptr [rip + int_240238]
	vmulss xmm3, xmm4, dword ptr [rip + int_24014c]
	vmaxss xmm2, xmm1, xmm2
	vmovss xmm1, dword ptr [rbp - 64]
	vmovss dword ptr [rbp - 192], xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0xb9,0x0d,0x65,0x73,0x12,0x00
.else
	.byte 0xc4,0xe2,0x59,0xb9,0x0d,0xbc,0x75,0x12,0x00
.endif
	vsubss xmm3, xmm1, xmm3
	push 100
	pop rax
	cmovae r15d, eax
	vmovss dword ptr [rbp - 64], xmm2
	mov rdi, qword ptr [rbp - 152]
	mov rsi, r12
	mov edx, 16777215
	vmovss dword ptr [rbp - 176], xmm3
	movsx eax, r15b
	vcvtsi2ss xmm1, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	vmulss xmm1, xmm2, xmm1
	vdivss xmm1, xmm1, dword ptr [rip + int_240a00]
	vmovss xmm2, dword ptr [rbp - 128]
	vmovss dword ptr [rbp - 48], xmm1
	vmovss xmm1, dword ptr [rip + int_240660]
	vmulss xmm1, xmm1, dword ptr [r14 + 48]
	vcvttss2si r15d, xmm1
	vmovss xmm1, dword ptr [rbp - 80]
	mov ecx, r15d
	vsubss xmm0, xmm1, xmm0
	vmovaps xmm1, xmm3
	call draw_long_text
	test eax, eax
	je .L118a6e
	vmovss xmm0, dword ptr [rbp - 176]
	vmovss xmm1, dword ptr [rip + int_240138]
	vmovss xmm3, dword ptr [rbp - 144]
	imul eax, r15d, 35
	vaddss xmm0, xmm0, dword ptr [rbp - 192]
	cdq
	vmulss xmm1, xmm3, xmm1
	vsubss xmm1, xmm0, xmm1
	vmovss xmm0, dword ptr [rip + int_2401d4]
	vaddss xmm2, xmm0, dword ptr [rbp - 64]
	vmovss dword ptr [rbp - 128], xmm1
	vaddss xmm3, xmm3, xmm0
	push 100
	pop rcx
	idiv ecx
	vmovss xmm0, dword ptr [rbp - 80]
	xor edi, edi
	mov esi, eax
	mov r12d, eax
	call draw_sprite_pixels
	vmovss xmm0, dword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rbp - 128]
	vmovss xmm2, dword ptr [rbp - 64]
	vmovss xmm3, dword ptr [rbp - 144]
	mov edi, ebx
	mov esi, r12d
	call draw_sprite_pixels
	vmovss xmm0, dword ptr [rbp - 48]
	vucomiss xmm0, dword ptr [rip + int_240138]
	jbe .L118a6e
	vmovss xmm1, dword ptr [rip + int_240138]
	vmovss xmm2, dword ptr [rbp - 80]
	vmovss xmm3, dword ptr [rbp - 144]
	mov edi, ebx
	mov esi, r15d
	vmulss xmm0, xmm1, dword ptr [rbp - 64]
	vsubss xmm0, xmm2, xmm0
	vmovss xmm2, dword ptr [rbp - 48]
	vmulss xmm1, xmm2, xmm1
	vaddss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rbp - 128]
	call draw_sprite_pixels
.L118a6e:
	or dword ptr [rip + selection_box_color_index], -1
	mov byte ptr [r14], 0
	jmp .L1187a0
.L118a7e:
	add rsp, 3560
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L118a8f:
	ret
	.size update_online_player_actions, . - update_online_player_actions
.endif

// Computes a double precision world position from sector and local coordinates.
.ifndef FROM_C_get_entity_world_position
	.section .text.get_entity_world_position,"ax",@progbits
	.globl get_entity_world_position
	.type get_entity_world_position,@function
get_entity_world_position:
	vmovd xmm1, dword ptr [rdi + 124]
	vcvtps2pd xmm0, qword ptr [rdi + 112]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x15,0x2e,0xaa,0x12,0x00
.else
	.byte 0xc5,0xfb,0x12,0x15,0x65,0xac,0x12,0x00
.endif
	vpmovsxwd xmm1, xmm1
	vcvtdq2pd xmm1, xmm1
	vfmadd213pd xmm2, xmm1, xmm0
	vmovupd xmmword ptr [rsi], xmm2
	vcvtss2sd xmm0, xmm15, dword ptr [rdi + 120]
	vmovsd qword ptr [rsi + 16], xmm0
	ret
	.size get_entity_world_position, . - get_entity_world_position
.endif

// Tells whether an entity's model is a human ped type.
.ifndef FROM_C_is_human_ped
	.section .text.is_human_ped,"ax",@progbits
	.globl is_human_ped
	.type is_human_ped,@function
is_human_ped:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	test rdi, rdi
	je .L118bb3
	mov r14, qword ptr [rdi + 32]
	jmp .L118bb6
.L118bb3:
	xor r14d, r14d
.L118bb6:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L118bdb
	mov eax, dword ptr [r14 + 612]
	test eax, eax
	sete cl
	cmp eax, 4138141302
	sete al
	or al, cl
	movzx ebx, al
.L118bdb:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_human_ped, . - is_human_ped
.endif

// Returns a ped's component of one type if flagged present.
.ifndef FROM_C_get_ped_network_object
	.section .text.get_ped_network_object,"ax",@progbits
	.globl get_ped_network_object
	.type get_ped_network_object,@function
get_ped_network_object:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rsi, rdi
	mov edi, GAME_CODE_411560
	call get_entity_component_checked
	test rax, rax
	je .L118c00
	test byte ptr [rax + 16], 32
	jne .L118c04
.L118c00:
	xor ebx, ebx
	jmp .L118c0b
.L118c04:
	mov rbx, qword ptr [rax + 2216]
.L118c0b:
	mov rdi, rbx
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	cmovne rcx, rbx
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_ped_network_object, . - get_ped_network_object
.endif

// Releases all five prop slots of a remote player record.
.ifndef FROM_C_release_all_remote_props
	.section .text.release_all_remote_props,"ax",@progbits
	.globl release_all_remote_props
	.type release_all_remote_props,@function
release_all_remote_props:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	lea r15, [rdi + 1308]
	xor r14d, r14d
.L119a5a:
	cmp r14, 5
	je .L119a7a
	cmp byte ptr [r15], 0
	je .L119a71
	mov rdi, rbx
	mov esi, r14d
	call release_remote_prop_slot
.L119a71:
	inc r14
	add r15, 56
	jmp .L119a5a
.L119a7a:
	and qword ptr [rbx + 8], 0
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size release_all_remote_props, . - release_all_remote_props
.endif

// Deletes one remote prop or releases its slot and clears the record.
.ifndef FROM_C_release_remote_prop_slot
	.section .text.release_remote_prop_slot,"ax",@progbits
	.globl release_remote_prop_slot
	.type release_remote_prop_slot,@function
release_remote_prop_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	movsxd rax, esi
	mov r14d, esi
	mov r15, rdi
	imul rax, rax, 56
	lea rbx, [rdi + rax + 1256]
	mov al, byte ptr [rbx + 52]
	cmp al, 2
	jne .L119acb
	push 4
	pop rsi
	mov rdi, rbx
	call delete_tracked_entity
	mov rax, qword ptr [rip + remote_attachment_table]
	inc dword ptr [rax + 72460]
	mov al, byte ptr [rbx + 52]
.L119acb:
	cmp al, 1
	jne .L119b05
	push 22
	pop rax
	lea rcx, [rip + remote_prop_slots]
.L119ad9:
	cmp rax, 166
	je .L119b05
	cmp byte ptr [rax + rcx - 2], 0
	je .L119aff
	mov dl, byte ptr [rax + rcx - 1]
	cmp dl, byte ptr [r15]
	jne .L119aff
	movzx edx, byte ptr [rax + rcx]
	cmp r14d, edx
	jne .L119aff
	mov byte ptr [rax + rcx - 1], 0
.L119aff:
	add rax, 24
	jmp .L119ad9
.L119b05:
	mov rdi, r15
	mov esi, r14d
	call get_prop_slot_index
	mov edi, eax
	xor esi, esi
	call set_prop_shared_value
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 24], ymm0
	vmovups ymmword ptr [rbx], ymm0
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size release_remote_prop_slot, . - release_remote_prop_slot
.endif

// Writes one of 160 values in the shared block for a prop slot.
.ifndef FROM_C_set_prop_shared_value
	.section .text.set_prop_shared_value,"ax",@progbits
	.globl set_prop_shared_value
	.type set_prop_shared_value,@function
set_prop_shared_value:
	mov rax, qword ptr [rip + online_shared_props]
	test rax, rax
	sete cl
	cmp edi, 160
	setae dl
	or dl, cl
	jne .L119b57
	mov ecx, edi
	mov dword ptr [rax + 4*rcx + 18708], esi
.L119b57:
	ret
	.size set_prop_shared_value, . - set_prop_shared_value
.endif

// Computes a global prop slot index from player record and prop number.
.ifndef FROM_C_get_prop_slot_index
	.section .text.get_prop_slot_index,"ax",@progbits
	.globl get_prop_slot_index
	.type get_prop_slot_index,@function
get_prop_slot_index:
	mov rax, rdi
	sub rax, qword ptr [rip + remote_attachment_table]
	mov ecx, 1640
	cqo
	idiv rcx
	lea eax, [rax + 4*rax]
	add eax, esi
	ret
	.size get_prop_slot_index, . - get_prop_slot_index
.endif

// Counts a removal and releases a remote blip record.
.ifndef FROM_C_count_and_drop_blip_record
	.section .text.count_and_drop_blip_record,"ax",@progbits
	.globl count_and_drop_blip_record
	.type count_and_drop_blip_record,@function
count_and_drop_blip_record:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, dword ptr [rdi + 4]
	call remove_or_refresh_blip
	mov edi, dword ptr [rbx]
	call remove_or_refresh_blip
	mov rax, qword ptr [rip + online_blip_records]
	mov rdi, rbx
	inc dword ptr [rax + 12280]
	add rsp, 8
	pop rbx
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size count_and_drop_blip_record, . - count_and_drop_blip_record
.endif

// Releases a remote player's blip record and clears it.
.ifndef FROM_C_release_remote_blip_record
	.section .text.release_remote_blip_record,"ax",@progbits
	.globl release_remote_blip_record
	.type release_remote_blip_record,@function
release_remote_blip_record:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rdi
	sub rax, qword ptr [rip + online_blip_records]
	mov rbx, rdi
	add rax, -464
	push 60
	pop rcx
	cqo
	idiv rcx
	lea edi, [rax + 232]
	call clear_entity_shared_record
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 28], ymm0
	vmovups ymmword ptr [rbx], ymm0
	add rsp, 8
	pop rbx
	pop rbp
	vzeroupper
	ret
	.size release_remote_blip_record, . - release_remote_blip_record
.endif

// Checks that a remote player record still has its own live body.
.ifndef FROM_C_is_remote_body_valid
	.section .text.is_remote_body_valid,"ax",@progbits
	.globl is_remote_body_valid
	.type is_remote_body_valid,@function
is_remote_body_valid:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	and dword ptr [rbp - 20], 0
	xor ebx, ebx
	cmp byte ptr [rdi + 29], 0
	je .L11a222
	mov rax, qword ptr [rdi + 16]
	mov r14, rdi
	test rax, rax
	je .L11a222
	cmp rax, rsi
	je .L11a222
	lea rdx, [rbp - 20]
	mov edi, GAME_E0ECE80
	mov rsi, rax
	call get_pool_handle_of_pointer
	test eax, eax
	je .L11a222
	mov eax, dword ptr [rbp - 20]
	xor ebx, ebx
	cmp eax, dword ptr [r14 + 24]
	sete bl
.L11a222:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_remote_body_valid, . - is_remote_body_valid
.endif

// Cancels a body's pending outfit and releases its loaded one.
.ifndef FROM_C_release_body_outfit
	.section .text.release_body_outfit,"ax",@progbits
	.globl release_body_outfit
	.type release_body_outfit,@function
release_body_outfit:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov byte ptr [rdi + 13], 0
	mov rbx, rdi
	mov eax, dword ptr [rdi + 36]
	dec eax
	cmp eax, 1
	ja .L11a288
	lea rdi, [rbx + 24]
	call release_outfit_reference
	xor eax, eax
	cmp dword ptr [rbx + 36], 2
	sete al
	lea eax, [rax + 2*rax]
	mov dword ptr [rbx + 36], eax
.L11a288:
	cmp byte ptr [rbx + 12], 0
	je .L11a2a8
	mov byte ptr [rbx + 12], 0
	call are_outfit_functions_usable
	test eax, eax
	je .L11a2a8
	mov edi, dword ptr [rbx]
	add rsp, 8
	pop rbx
	pop rbp
	jmp release_appearance_request
.L11a2a8:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size release_body_outfit, . - release_body_outfit
.endif

// Thunk to releasing an outfit reference.
.ifndef FROM_C_thunk_release_outfit_reference
	.section .text.thunk_release_outfit_reference,"ax",@progbits
	.globl thunk_release_outfit_reference
	.type thunk_release_outfit_reference,@function
thunk_release_outfit_reference:
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size thunk_release_outfit_reference, . - thunk_release_outfit_reference
.endif

// Drops one reference of a shared outfit entry and frees it at zero.
.ifndef FROM_C_release_outfit_reference
	.section .text.release_outfit_reference,"ax",@progbits
	.globl release_outfit_reference
	.type release_outfit_reference,@function
release_outfit_reference:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call are_outfit_functions_usable
	test eax, eax
	je .L11a319
	mov rdi, rbx
	xor esi, esi
	call find_outfit_cache_entry
	test rax, rax
	je .L11a319
	dec dword ptr [rax + 12]
	je .L11a320
.L11a319:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L11a320:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp free_cached_outfit_memory
	.size release_outfit_reference, . - release_outfit_reference
.endif

// Tells whether the game's outfit functions may be used, logging once if not.
.ifndef FROM_C_are_outfit_functions_usable
	.section .text.are_outfit_functions_usable,"ax",@progbits
	.globl are_outfit_functions_usable
	.type are_outfit_functions_usable,@function
are_outfit_functions_usable:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, qword ptr [rip + online_player_bodies]
	xor ebx, ebx
	test r14, r14
	je .L11a38f
	cmp dword ptr [r14 + 86824], 0
	jne .L11a38f
	push 4
	pop rdi
	call is_online_feature_enabled
	test eax, eax
	je .L11a35e
	push 1
	pop rbx
	jmp .L11a38f
.L11a35e:
	cmp dword ptr [r14 + 85784], 0
	jne .L11a38f
	call is_online_session_ready
	test eax, eax
	je .L11a38f
	xor ebx, ebx
	mov dword ptr [r14 + 85784], 1
	lea rdi, [rip + aRvOutfitOffRvf]
	push 4
	pop rsi
	xor eax, eax
	call write_log_line
.L11a38f:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size are_outfit_functions_usable, . - are_outfit_functions_usable
.endif

// Finds, or gives a free, entry of the 768 slot outfit cache.
.ifndef FROM_C_find_outfit_cache_entry
	.section .text.find_outfit_cache_entry,"ax",@progbits
	.globl find_outfit_cache_entry
	.type find_outfit_cache_entry,@function
find_outfit_cache_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, 90928
	add rbx, qword ptr [rip + online_player_bodies]
	mov r12, rdi
	xor r14d, r14d
	mov dword ptr [rbp - 44], esi
	push 12
	pop r13
	xor r15d, r15d
.L11a3c0:
	cmp r15, 768
	je .L11a3f3
	cmp dword ptr [rbx + 12], 0
	je .L11a3e3
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r13
	call memcmp
	test eax, eax
	je .L11a3f3
	jmp .L11a3ea
.L11a3e3:
	test r14, r14
	cmove r14, rbx
.L11a3ea:
	inc r15
	add rbx, 16
	jmp .L11a3c0
.L11a3f3:
	xor eax, eax
	cmp dword ptr [rbp - 44], 0
	cmove r14, rax
	cmp r15, 768
	cmovb r14, rbx
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_outfit_cache_entry, . - find_outfit_cache_entry
.endif

// Frees the game memory of a cached outfit entry.
.ifndef FROM_C_free_cached_outfit_memory
	.section .text.free_cached_outfit_memory,"ax",@progbits
	.globl free_cached_outfit_memory
	.type free_cached_outfit_memory,@function
free_cached_outfit_memory:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rcx, qword ptr [rdi]
	lea rax, [rbp - 16]
	mov qword ptr [rax], rcx
	mov ecx, dword ptr [rdi + 8]
	mov rdi, rax
	mov dword ptr [rax + 8], ecx
	and dword ptr [rax + 12], 0
	mov ecx, GAME_CODE_2EEE7D0
	call rcx
	add rsp, 16
	pop rbp
	ret
	.size free_cached_outfit_memory, . - free_cached_outfit_memory
.endif

// Unmarks an appearance request as ours and releases it.
.ifndef FROM_C_release_appearance_request
	.section .text.release_appearance_request,"ax",@progbits
	.globl release_appearance_request
	.type release_appearance_request,@function
release_appearance_request:
	movzx ecx, di
	cmp ecx, 255
	ja .L11a470
	mov rax, qword ptr [rip + online_player_bodies]
	mov ecx, ecx
	mov edx, dword ptr [rax + 4*rcx + 85792]
	xor edx, edi
	cmp edx, -1
	jne .L11a470
	and dword ptr [rax + 4*rcx + 85792], 0
.L11a470:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov esi, edi
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov dword ptr [rsp], 3
	call call_native_with_arguments_11a49b
	add rsp, 16
	pop rbp
	ret
	.size release_appearance_request, . - release_appearance_request
.endif

// Once an outfit is loaded, applies it to the ped and records success.
.ifndef FROM_C_apply_remote_outfit_step
	.section .text.apply_remote_outfit_step,"ax",@progbits
	.globl apply_remote_outfit_step
	.type apply_remote_outfit_step,@function
apply_remote_outfit_step:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 96
	cmp byte ptr [rdi + 12], 0
	je .L11a9f7
	cmp byte ptr [rdi + 13], 0
	mov r14d, edx
	mov rbx, rdi
	je .L11aa04
	sub r14d, dword ptr [rbx + 8]
	cmp r14d, 8001
	jae .L11aa11
.L11a9f7:
	add rsp, 96
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L11aa04:
	mov eax, r14d
	sub eax, dword ptr [rbx + 4]
	cmp eax, 10001
	jb .L11aa25
.L11aa11:
	mov rdi, rbx
	add rsp, 96
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp release_body_outfit
.L11aa25:
	mov r15, rsi
	call are_outfit_functions_usable
	test eax, eax
	je .L11a9f7
	mov eax, dword ptr [rbx]
	lea rsi, [rbp - 80]
	vxorps xmm0, xmm0, xmm0
	lea r12, [rbp - 112]
	mov qword ptr [rsi], rax
	vmovups xmmword ptr [rsi + 8], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r12], ymm0
	push 1
	pop rdx
	mov edi, NATIVE_GET_APPEARANCE_OF_OUTFIT_COLLECTION
	mov rcx, r12
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [r12 + 8]
	mov rsi, qword ptr [r12]
	mov edi, NATIVE_HAS_OUTFIT_REQUEST_LOADED
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov edx, eax
	mov qword ptr [rbp - 48], rsi
	mov dword ptr [rbp - 40], eax
	mov dword ptr [rsp], 2
	call call_native_with_arguments_11a49b
	test al, 1
	je .L11a9f7
	lea rsi, [rbp - 48]
	mov rdi, r15
	xor edx, edx
	call apply_outfit_to_ped_11aab8
	mov dword ptr [rbx + 16], eax
	or byte ptr [rbx + 14], al
	mov byte ptr [rbx + 13], 1
	mov dword ptr [rbx + 8], r14d
	jmp .L11a9f7
	.size apply_remote_outfit_step, . - apply_remote_outfit_step
.endif

// Applies an appearance request to a ped when outfit functions are usable.
.ifndef FROM_C_apply_outfit_to_ped_11aab8
	.section .text.apply_outfit_to_ped_11aab8,"ax",@progbits
	.globl apply_outfit_to_ped_11aab8
	.type apply_outfit_to_ped_11aab8,@function
apply_outfit_to_ped_11aab8:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edx
	mov r14, rsi
	mov r15, rdi
	call are_outfit_functions_usable
	test eax, eax
	je .L11aafa
	mov rsi, qword ptr [r15]
	mov rdx, qword ptr [r15 + 8]
	mov rcx, qword ptr [r14]
	mov r8d, dword ptr [r14 + 8]
	mov r9d, ebx
	mov edi, NATIVE_APPLY_INVENTORY_ITEM_TO_PED
	mov dword ptr [rsp], 5
	call call_native_with_arguments_11a49b
	and eax, 1
	jmp .L11aafc
.L11aafa:
	xor eax, eax
.L11aafc:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_outfit_to_ped_11aab8, . - apply_outfit_to_ped_11aab8
.endif

// Resets a remote body's movement rate if it was changed.
.ifndef FROM_C_restore_body_movement_rate
	.section .text.restore_body_movement_rate,"ax",@progbits
	.globl restore_body_movement_rate
	.type restore_body_movement_rate,@function
restore_body_movement_rate:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	test esi, esi
	je .L11ab2d
	cmp byte ptr [rbx + 217], 0
	je .L11ab2d
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov rdi, rbx
	call set_ped_movement_rate
.L11ab2d:
	mov byte ptr [rbx + 217], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size restore_body_movement_rate, . - restore_body_movement_rate
.endif

// Releases the outfit of a remote player record.
.ifndef FROM_C_release_player_body_outfit
	.section .text.release_player_body_outfit,"ax",@progbits
	.globl release_player_body_outfit
	.type release_player_body_outfit,@function
release_player_body_outfit:
	add rdi, 252
	jmp release_body_outfit
	.size release_player_body_outfit, . - release_player_body_outfit
.endif

// Releases the model held for a remote player and clears the slot.
.ifndef FROM_C_release_player_model_slot
	.section .text.release_player_model_slot,"ax",@progbits
	.globl release_player_model_slot
	.type release_player_model_slot,@function
release_player_model_slot:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor esi, esi
	call find_player_model_slot
	test eax, eax
	js .L11ab99
	mov rcx, qword ptr [rip + online_player_table]
	mov ebx, eax
	shl rbx, 4
	cmp byte ptr [rcx + rbx + 9729], 0
	je .L11ab8c
	lea rax, [rcx + rbx + 9728]
	mov rdi, qword ptr [rax + 8]
	call release_model_by_hash
	mov rcx, qword ptr [rip + online_player_table]
.L11ab8c:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rcx + rbx + 9728], xmm0
.L11ab99:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size release_player_model_slot, . - release_player_model_slot
.endif

// Sets a ped's animation rate, limited to 1.15.
.ifndef FROM_C_set_ped_movement_rate
	.section .text.set_ped_movement_rate,"ax",@progbits
	.globl set_ped_movement_rate
	.type set_ped_movement_rate,@function
set_ped_movement_rate:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovups xmm1, xmmword ptr [rdi]
	lea rsi, [rbp - 32]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vbroadcastss xmm4, dword ptr [rip + int_23fd10]
	xor edx, edx
	mov edi, NATIVE_CLEAR_PED_MOVE_RATE_OVERRIDE
	vmovaps xmmword ptr [rsi], xmm1
	vmovss xmm1, dword ptr [rip + int_2408c4]
	vcmpltss xmm3, xmm0, xmm2
	vucomiss xmm0, xmm2
	seta dl
	vminss xmm1, xmm1, xmm0
	vblendvps xmm1, xmm1, xmm4, xmm3
	vextractps eax, xmm1, 0
	mov qword ptr [rsi + 16], rax
	mov eax, NATIVE_SET_PED_MOVE_RATE_OVERRIDE
	cmova rdi, rax
	or edx, 2
	call call_native_no_result_buffer
	add rsp, 32
	pop rbp
	ret
	.size set_ped_movement_rate, . - set_ped_movement_rate
.endif

// Finds or allocates one of 32 per-player model slots.
.ifndef FROM_C_find_player_model_slot
	.section .text.find_player_model_slot,"ax",@progbits
	.globl find_player_model_slot
	.type find_player_model_slot,@function
find_player_model_slot:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, qword ptr [rip + online_player_table]
	lea rcx, [rax + 9728]
	push -1
	pop rbx
	xor edx, edx
	mov r8, rcx
.L11ac27:
	cmp rdx, 32
	je .L11ac4e
	mov r9b, byte ptr [r8]
	cmp r9b, dil
	je .L11ac8b
	test r9b, r9b
	mov r10d, ebx
	cmove r10d, edx
	test ebx, ebx
	cmovs ebx, r10d
	inc rdx
	add r8, 16
	jmp .L11ac27
.L11ac4e:
	test esi, esi
	je .L11ac8f
	test ebx, ebx
	jns .L11acb2
	xor ebx, ebx
	mov edx, 9748
	push 1
	pop rsi
.L11ac60:
	mov edi, ebx
	cmp rdx, 10244
	je .L11ac94
	shl rdi, 4
	mov r8d, esi
	mov r9d, dword ptr [rax + rdx]
	cmp r9d, dword ptr [rcx + rdi + 4]
	js .L11ac80
	mov r8d, ebx
.L11ac80:
	add rdx, 16
	inc esi
	mov ebx, r8d
	jmp .L11ac60
.L11ac8b:
	mov ebx, edx
	jmp .L11acc6
.L11ac8f:
	push -1
	pop rbx
	jmp .L11acc6
.L11ac94:
	shl rdi, 4
	cmp byte ptr [rcx + rdi + 1], 0
	je .L11acb2
	add rcx, rdi
	mov rdi, qword ptr [rcx + 8]
	call release_model_by_hash
	mov rax, qword ptr [rip + online_player_table]
.L11acb2:
	movsxd rcx, ebx
	vxorps xmm0, xmm0, xmm0
	shl rcx, 4
	vmovups xmmword ptr [rax + rcx + 9728], xmm0
.L11acc6:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size find_player_model_slot, . - find_player_model_slot
.endif

// Clears a passenger state and puts the ped's flags back.
.ifndef FROM_C_leave_remote_seat_state
	.section .text.leave_remote_seat_state,"ax",@progbits
	.globl leave_remote_seat_state
	.type leave_remote_seat_state,@function
leave_remote_seat_state:
	cmp byte ptr [rdi + 120], 0
	je .L11ae7c
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov byte ptr [rdi + 120], 0
	call is_remote_entity_still_ours
	test eax, eax
	je .L11ae65
	lea r14, [rbx + 8]
	xor esi, esi
	xor edx, edx
	mov rdi, r14
	call set_ped_in_vehicle_task
	push 1
	pop rdx
	mov rdi, r14
	xor esi, esi
	call set_ped_in_vehicle_task
.L11ae65:
	movzx edi, byte ptr [rbx + 121]
	add rbx, 136
	mov rsi, rbx
	pop rbx
	pop r14
	pop rbp
	.byte 0xe9,0x43,0x00,0x00,0x00
.L11ae7c:
	ret
	.size leave_remote_seat_state, . - leave_remote_seat_state
.endif

// Calls a script function linking a ped to a vehicle with a mode.
.ifndef FROM_C_set_ped_in_vehicle_task
	.section .text.set_ped_in_vehicle_task,"ax",@progbits
	.globl set_ped_in_vehicle_task
	.type set_ped_in_vehicle_task,@function
set_ped_in_vehicle_task:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	vmovups xmm0, xmmword ptr [rdi]
	vmovaps xmmword ptr [rbp - 48], xmm0
	test rsi, rsi
	je .L11ae99
	vmovups xmm0, xmmword ptr [rsi]
	jmp .L11ae9d
.L11ae99:
	vxorps xmm0, xmm0, xmm0
.L11ae9d:
	lea rsi, [rbp - 48]
	mov eax, edx
	vmovaps xmmword ptr [rsi + 16], xmm0
	mov qword ptr [rsi + 32], rax
	push 5
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_EXCLUSIVE_DRIVER
	call call_native_no_result_buffer
	add rsp, 48
	pop rbp
	ret
	.size set_ped_in_vehicle_task, . - set_ped_in_vehicle_task
.endif

// Clears a config flag and restores a remote ped's relationship group.
.ifndef FROM_C_restore_ped_relationship_group
	.section .text.restore_ped_relationship_group,"ax",@progbits
	.globl restore_ped_relationship_group
	.type restore_ped_relationship_group,@function
restore_ped_relationship_group:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov r14, rsi
	mov ebx, edi
	call get_remote_player_ped
	test rax, rax
	je .L11af63
	lea r15, [rbp - 48]
	movzx edi, bl
	mov rsi, r15
	call get_remote_player_handle
	mov r15, qword ptr [r15]
	cmp r15, qword ptr [r14]
	jne .L11af63
	mov r12, qword ptr [rbp - 40]
	cmp r12, qword ptr [r14 + 8]
	jne .L11af63
	lea rdi, [rbp - 48]
	mov esi, 193
	xor edx, edx
	xor r14d, r14d
	call set_ped_config_flag
	mov rax, qword ptr [rip + online_local_packet]
	xor ecx, ecx
.L11af1e:
	lea rdx, [rcx + 16]
	cmp rdx, 528
	je .L11af3e
	cmp byte ptr [rax + rcx + 7232], bl
	mov rcx, rdx
	jne .L11af1e
	mov r14d, dword ptr [rax + 8256]
.L11af3e:
	mov eax, r14d
	mov qword ptr [rbp - 80], r15
	mov qword ptr [rbp - 72], r12
	mov qword ptr [rbp - 64], rax
	test r14d, r14d
	je .L11af63
	lea rsi, [rbp - 80]
	push 3
	pop rdx
	mov edi, NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH
	call call_native_no_result_buffer
.L11af63:
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_ped_relationship_group, . - restore_ped_relationship_group
.endif

// Returns the ped handle of a remote player by number.
.ifndef FROM_C_get_remote_player_ped
	.section .text.get_remote_player_ped,"ax",@progbits
	.globl get_remote_player_ped
	.type get_remote_player_ped,@function
get_remote_player_ped:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	call find_remote_player_record
	test rax, rax
	je .L11afa3
	mov rbx, rax
	mov rax, qword ptr [rip + online_player_table]
	mov rdi, rbx
	mov rsi, qword ptr [rax + 12816]
	call is_remote_body_valid
	test eax, eax
	je .L11afa3
	mov rax, qword ptr [rbx + 16]
	jmp .L11afa5
.L11afa3:
	xor eax, eax
.L11afa5:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_remote_player_ped, . - get_remote_player_ped
.endif

// Copies the entity handle of a remote player by number.
.ifndef FROM_C_get_remote_player_handle
	.section .text.get_remote_player_handle,"ax",@progbits
	.globl get_remote_player_handle
	.type get_remote_player_handle,@function
get_remote_player_handle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	call find_remote_player_record
	test rax, rax
	je .L11afeb
	mov r14, rax
	mov rax, qword ptr [rip + online_player_table]
	mov rdi, r14
	mov rsi, qword ptr [rax + 12816]
	call is_remote_body_valid
	test eax, eax
	je .L11afeb
	mov rax, qword ptr [r14]
	mov qword ptr [rbx], rax
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rbx + 8], rax
.L11afeb:
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_remote_player_handle, . - get_remote_player_handle
.endif

// Finds the record of a remote player by number among 32.
.ifndef FROM_C_find_remote_player_record
	.section .text.find_remote_player_record,"ax",@progbits
	.globl find_remote_player_record
	.type find_remote_player_record,@function
find_remote_player_record:
	mov rcx, qword ptr [rip + online_player_table]
	test edi, edi
	sete al
	test rcx, rcx
	sete dl
	or dl, al
	jne .L11b060
	xor eax, eax
	xor edx, edx
.L11b040:
	cmp rdx, 9472
	je .L11b062
	cmp byte ptr [rcx + rdx + 29], 0
	je .L11b057
	cmp byte ptr [rcx + rdx + 28], dil
	je .L11b063
.L11b057:
	add rdx, 296
	jmp .L11b040
.L11b060:
	xor eax, eax
.L11b062:
	ret
.L11b063:
	add rcx, rdx
	mov rax, rcx
	ret
	.size find_remote_player_record, . - find_remote_player_record
.endif

// Clears all 32 remote outfit records.
.ifndef FROM_C_clear_all_outfit_records
	.section .text.clear_all_outfit_records,"ax",@progbits
	.globl clear_all_outfit_records
	.type clear_all_outfit_records,@function
clear_all_outfit_records:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, 1808
.L11b075:
	cmp rbx, 69392
	je .L11b096
	mov rdi, qword ptr [rip + online_player_bodies]
	add rdi, rbx
	call clear_player_outfit_record
	add rbx, 2112
	jmp .L11b075
.L11b096:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size clear_all_outfit_records, . - clear_all_outfit_records
.endif

// Frees every cached outfit entry and returns the count.
.ifndef FROM_C_free_all_cached_outfits
	.section .text.free_all_cached_outfits,"ax",@progbits
	.globl free_all_cached_outfits
	.type free_all_cached_outfits,@function
free_all_cached_outfits:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	mov r14d, 90928
.L11b0ac:
	cmp r14, 103216
	je .L11b0da
	mov rdi, qword ptr [rip + online_player_bodies]
	cmp dword ptr [rdi + r14 + 12], 0
	je .L11b0d4
	and dword ptr [rdi + r14 + 12], 0
	add rdi, r14
	call free_cached_outfit_memory
	inc ebx
.L11b0d4:
	add r14, 16
	jmp .L11b0ac
.L11b0da:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size free_all_cached_outfits, . - free_all_cached_outfits
.endif

// Releases one player's outfit references and zeroes the record.
.ifndef FROM_C_clear_player_outfit_record
	.section .text.clear_player_outfit_record,"ax",@progbits
	.globl clear_player_outfit_record
	.type clear_player_outfit_record,@function
clear_player_outfit_record:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call free_player_outfit_entries
	lea rdi, [rbx + 1960]
	call release_outfit_entry_list
	lea rdi, [rbx + 2036]
	call release_outfit_entry_list
.L11b107:
	cmp byte ptr [rbx + 542], 0
	je .L11b11c
	mov rdi, rbx
	xor esi, esi
	call drop_player_outfit_blip
	jmp .L11b107
.L11b11c:
	mov rax, qword ptr [rip + online_player_bodies]
	mov cl, byte ptr [rax + 856]
	cmp cl, byte ptr [rbx]
	jne .L11b134
	mov byte ptr [rax + 856], 0
.L11b134:
	mov ecx, 528
	xor eax, eax
	mov rdi, rbx
	rep stosd dword ptr es:[rdi], eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size clear_player_outfit_record, . - clear_player_outfit_record
.endif

// Releases the outfit cache entries listed in a record.
.ifndef FROM_C_free_player_outfit_entries
	.section .text.free_player_outfit_entries,"ax",@progbits
	.globl free_player_outfit_entries
	.type free_player_outfit_entries,@function
free_player_outfit_entries:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	lea r14, [rdi + 1724]
	xor r15d, r15d
.L11b15e:
	movzx eax, byte ptr [rbx + 545]
	cmp r15, rax
	jae .L11b17b
	mov rdi, r14
	call free_cached_outfit_memory
	inc r15
	add r14, 12
	jmp .L11b15e
.L11b17b:
	and word ptr [rbx + 545], 0
	mov byte ptr [rbx + 547], 0
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size free_player_outfit_entries, . - free_player_outfit_entries
.endif

// Releases the marked entries of a short outfit list.
.ifndef FROM_C_release_outfit_entry_list
	.section .text.release_outfit_entry_list,"ax",@progbits
	.globl release_outfit_entry_list
	.type release_outfit_entry_list,@function
release_outfit_entry_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	xor r15d, r15d
	mov r14, rdi
.L11b1a8:
	movzx eax, byte ptr [rbx + 72]
	cmp r15, rax
	jae .L11b1cc
	movzx eax, byte ptr [rbx + 73]
	bt eax, r15d
	jae .L11b1c3
	mov rdi, r14
	call release_outfit_reference
.L11b1c3:
	inc r15
	add r14, 12
	jmp .L11b1a8
.L11b1cc:
	and word ptr [rbx + 72], 0
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size release_outfit_entry_list, . - release_outfit_entry_list
.endif

// Unsure: removes one handle from a player's short list of held items.
.ifndef FROM_C_drop_player_outfit_blip
	.section .text.drop_player_outfit_blip,"ax",@progbits
	.globl drop_player_outfit_blip
	.type drop_player_outfit_blip,@function
drop_player_outfit_blip:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movsxd r14, esi
	mov rbx, rdi
	xor esi, esi
	mov rdi, qword ptr [rdi + 8*r14 + 1864]
	call request_model_asset
	mov rax, qword ptr [rip + online_player_bodies]
	dec dword ptr [rax + 103260]
	mov al, byte ptr [rbx + 542]
	dec al
	mov byte ptr [rbx + 542], al
	movzx eax, al
	mov rax, qword ptr [rbx + 8*rax + 1864]
	mov qword ptr [rbx + 8*r14 + 1864], rax
	pop rbx
	pop r14
	pop rbp
	ret
	.size drop_player_outfit_blip, . - drop_player_outfit_blip
.endif

// Finds or creates a player's prop record among 32.
.ifndef FROM_C_find_remote_prop_record
	.section .text.find_remote_prop_record,"ax",@progbits
	.globl find_remote_prop_record
	.type find_remote_prop_record,@function
find_remote_prop_record:
	mov rax, qword ptr [rip + remote_attachment_table]
	mov edx, edi
	xor r8d, r8d
	xor ecx, ecx
.L11b23e:
	test dl, dl
	je .L11b26c
	cmp rcx, 31
	ja .L11b26c
	mov dil, byte ptr [rax]
	cmp dil, dl
	je .L11b28d
	test dil, dil
	mov r9, r8
	cmove r9, rax
	test r8, r8
	cmove r8, r9
	inc rcx
	add rax, 1640
	jmp .L11b23e
.L11b26c:
	xor eax, eax
	test dl, dl
	je .L11b28d
	test esi, esi
	je .L11b28d
	test r8, r8
	je .L11b28d
	mov ecx, 1640
	xor eax, eax
	mov rdi, r8
	rep stosb byte ptr es:[rdi], al
	mov rax, r8
	mov byte ptr [r8], dl
.L11b28d:
	ret
	.size find_remote_prop_record, . - find_remote_prop_record
.endif

// Attaches a prop to a remote body with offset and rotation from the packet.
.ifndef FROM_C_attach_remote_prop
	.section .text.attach_remote_prop,"ax",@progbits
	.globl attach_remote_prop
	.type attach_remote_prop,@function
attach_remote_prop:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov rbx, rsi
	mov esi, dword ptr [rdx + 8]
	mov r14, rdx
	mov r15, rdi
	call get_prop_bone_index
	vmovups xmm0, xmmword ptr [rbx]
	vmovups xmm1, xmmword ptr [r15 + 16]
	cdqe
	vmovaps xmmword ptr [rbp - 160], xmm1
	vmovaps xmmword ptr [rbp - 176], xmm0
	mov qword ptr [rbp - 144], rax
	push 40
	pop rax
.L11b2d9:
	and qword ptr [rbp + rax - 176], 0
	add rax, 8
	cmp rax, 112
	jne .L11b2d9
	lea r13, [rbp - 56]
	vxorps xmm0, xmm0, xmm0
	lea r15, [rbp - 208]
	lea rdi, [r14 + 18]
	mov rsi, r13
	vmovups ymmword ptr [r15], ymm0
	vzeroupper
	call convert_quaternion_to_angles
	vmovd xmm1, dword ptr [r14 + 12]
	movsx eax, word ptr [r14 + 16]
	vbroadcastss xmm2, dword ptr [rip + int_2406fc]
	lea r12, [rbp - 176]
	xor ecx, ecx
	mov edx, 262
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_2406fc]
	vpmovsxwd xmm1, xmm1
	vcvtdq2ps xmm1, xmm1
	vdivps xmm1, xmm1, xmm2
	vmovlps qword ptr [r12 + 40], xmm1
	vmovss dword ptr [r12 + 48], xmm0
	vmovss xmm0, dword ptr [r13 + 8]
	vmovsd xmm1, qword ptr [r13]
	and dword ptr [r12 + 52], 0
	vmovsd qword ptr [r12 + 56], xmm1
	vmovss dword ptr [r12 + 64], xmm0
	and dword ptr [r12 + 68], 0
	vpbroadcastb xmm1, byte ptr [rip + online_players_byte_24491e]
	movzx eax, byte ptr [r14 + 26]
	test al, 3
	setne cl
	bextr edx, eax, edx
	mov qword ptr [r12 + 72], rcx
	mov ecx, eax
	shr al, 5
	shr cl, 2
	vmovd xmm0, ecx
	vpinsrb xmm0, xmm0, eax, 1
	vpand xmm0, xmm0, xmm1
	vpmovzxbq xmm0, xmm0
	vmovdqa xmmword ptr [r12 + 80], xmm0
	mov qword ptr [r12 + 96], rdx
	mov qword ptr [r12 + 104], 2
	push 3
	pop r13
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, rbx
	mov edx, r13d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	push 5
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, rbx
	xor ecx, ecx
	xor r9d, r9d
	call call_native_int
	push 14
	pop rdx
	mov edi, NATIVE_ATTACH_ENTITY_TO_ENTITY
	mov rsi, r12
	mov rcx, r15
	call call_native_guarded
	movzx ecx, byte ptr [r14 + 27]
	mov edi, NATIVE_SET_OBJECT_TINT_INDEX
	mov rsi, rbx
	mov edx, r13d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovups ymm0, ymmword ptr [r14]
	vmovups ymmword ptr [rbx + 16], ymm0
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size attach_remote_prop, . - attach_remote_prop
.endif

// Returns the bone index for a bone tag, or -1.
.ifndef FROM_C_get_prop_bone_index
	.section .text.get_prop_bone_index,"ax",@progbits
	.globl get_prop_bone_index
	.type get_prop_bone_index,@function
get_prop_bone_index:
	test esi, esi
	je .L11b476
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov ecx, esi
	add rax, 16
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_BONE_INDEX_BY_NAME
	mov rsi, rax
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	pop rbp
	ret
.L11b476:
	push -1
	pop rax
	ret
	.size get_prop_bone_index, . - get_prop_bone_index
.endif

// Turns a ped's targeting focus off or back and logs it.
.ifndef FROM_C_toggle_ped_focus_rules
	.section .text.toggle_ped_focus_rules,"ax",@progbits
	.globl toggle_ped_focus_rules
	.type toggle_ped_focus_rules,@function
toggle_ped_focus_rules:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov dword ptr [rbp - 44], edx
	mov dword ptr [rbp - 48], esi
	mov qword ptr [rbp - 56], rdi
	call get_entity_from_handle
	test rax, rax
	je .L11b81e
	mov edi, dword ptr [rax + 156]
	mov r13, rax
	mov eax, GAME_CODE_9856F0
	call rax
	mov r13, qword ptr [r13 + 32]
	mov r12, rax
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L11b825
	mov rdi, r13
	call get_protagonist_index
	test eax, eax
	setns bl
	jmp .L11b827
.L11b81e:
	xor eax, eax
	jmp .L11b972
.L11b825:
	xor ebx, ebx
.L11b827:
	push 1
	pop rax
	test r12, r12
	je .L11b972
	xor r13d, r13d
.L11b836:
	cmp r13, 2
	je .L11b96f
	mov r15, qword ptr [r12 + 8*r13 + 112]
	test r15, r15
	je .L11b967
	cmp dword ptr [r15 + 120], 2
	jne .L11b967
	cmp r15, qword ptr [rip + ped_focus_rule_state]
	mov rax, qword ptr [rip + online_players_data_2e9a78]
	mov esi, ebx
	sete cl
	cmp r15, rax
	sete r14b
	or r14b, cl
	cmp r14b, 1
	jne .L11b88a
	cmp dword ptr [rip + int_2e9ae0], 0
	setne sil
	or sil, bl
.L11b88a:
	movzx ecx, byte ptr [r15 + 185]
	mov edx, ecx
	and edx, 1
	cmp dword ptr [rbp - 48], 0
	jne .L11b8b5
	cmp dword ptr [rbp - 44], 0
	je .L11b967
	test dl, dl
	jne .L11b967
	movzx edx, sil
	add edx, edx
.L11b8b5:
	cmp edx, 2
	je .L11b93f
	cmp edx, 1
	jne .L11b967
	test cl, 2
	je .L11b904
	mov rax, qword ptr [rbp - 56]
	mov edi, NATIVE_SPECIAL_ABILITY_DEACTIVATE
	lea rsi, [rbp - 96]
	vmovups xmm0, xmmword ptr [rax]
	vmovaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 80], r13
	mov qword ptr [rbp - 72], 1
	push 4
	pop rdx
	call call_native_no_result_buffer
	mov cl, byte ptr [r15 + 185]
	mov rax, qword ptr [rip + online_players_data_2e9a78]
.L11b904:
	and cl, -2
	or r14b, bl
	mov byte ptr [r15 + 185], cl
	jne .L11b930
	test rax, rax
	jne .L11b930
	xor eax, eax
	cmp qword ptr [rip + ped_focus_rule_state], 0
	lea rcx, [rip + ped_focus_rule_state]
	setne al
	mov qword ptr [rcx + 8*rax], r15
.L11b930:
	inc dword ptr [rip + online_players_int_2e9a84]
	lea rdi, [rip + aRvRulesFocusOf]
	jmp .L11b956
.L11b93f:
	or cl, 1
	lea rdi, [rip + aRvRulesFocusBa]
	mov byte ptr [r15 + 185], cl
	inc dword ptr [rip + online_players_int_2e9a88]
.L11b956:
	mov rax, qword ptr [rbp - 56]
	mov edx, r13d
	mov rsi, qword ptr [rax]
	xor eax, eax
	call write_log_line
.L11b967:
	inc r13
	jmp .L11b836
.L11b96f:
	push 1
	pop rax
.L11b972:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size toggle_ped_focus_rules, . - toggle_ped_focus_rules
.endif

// Finds or creates a player's outfit record.
.ifndef FROM_C_find_player_outfit_slot
	.section .text.find_player_outfit_slot,"ax",@progbits
	.globl find_player_outfit_slot
	.type find_player_outfit_slot,@function
find_player_outfit_slot:
	mov eax, 1808
	add rax, qword ptr [rip + online_player_bodies]
	xor ecx, ecx
	xor edx, edx
.L11d8ef:
	test dil, dil
	je .L11d921
	cmp rdx, 31
	ja .L11d921
	mov r8b, byte ptr [rax]
	cmp r8b, dil
	je .L11d935
	test r8b, r8b
	mov r8d, 0
	cmove r8, rax
	test rcx, rcx
	cmove rcx, r8
	inc rdx
	add rax, 2112
	jmp .L11d8ef
.L11d921:
	test esi, esi
	je .L11d92d
	test rcx, rcx
	je .L11d92d
	mov byte ptr [rcx], dil
.L11d92d:
	xor eax, eax
	test esi, esi
	cmovne rax, rcx
.L11d935:
	ret
	.size find_player_outfit_slot, . - find_player_outfit_slot
.endif

// Chooses a slot of the 64 entry name table for a player.
.ifndef FROM_C_assign_player_name_slot
	.section .text.assign_player_name_slot,"ax",@progbits
	.globl assign_player_name_slot
	.type assign_player_name_slot,@function
assign_player_name_slot:
	test edi, edi
	je .L11f95c
	cmp byte ptr [rsi], 0
	je .L11f95c
	push -1
	pop rcx
	lea rdx, [rip + player_name_slots]
	xor r8d, r8d
	mov eax, ecx
.L11f940:
	cmp r8, 63
	ja .L11f95d
	test eax, eax
	jns .L11f95d
	cmp byte ptr [rdx], dil
	mov eax, ecx
	cmove eax, r8d
	inc r8
	add rdx, 25
	jmp .L11f940
.L11f95c:
	ret
.L11f95d:
	lea rcx, [rip + player_name_slots]
	xor edx, edx
	xor r8d, r8d
.L11f969:
	cmp r8, 63
	ja .L11f983
	test eax, eax
	jns .L11f983
	cmp dl, byte ptr [rcx]
	sbb eax, eax
	add rcx, 25
	or eax, r8d
	inc r8
	jmp .L11f969
.L11f983:
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	lea rcx, [rip + online_feed_state]
	imul rax, rax, 25
	lea rax, [rax + rcx + 981]
	mov byte ptr [rax - 1], dil
	mov rdi, rax
	jmp inside_11fa82
	.size assign_player_name_slot, . - assign_player_name_slot
.endif

// Returns the stored name of a player number.
.ifndef FROM_C_find_player_name_by_id
	.section .text.find_player_name_by_id,"ax",@progbits
	.globl find_player_name_by_id
	.type find_player_name_by_id,@function
find_player_name_by_id:
	lea rdx, [rip + online_players_data_2ea20c]
	push 65
	pop rcx
.L11fab9:
	dec rcx
	je .L11facc
	lea rax, [rdx + 25]
	cmp byte ptr [rdx + 24], dil
	mov rdx, rax
	jne .L11fab9
	ret
.L11facc:
	xor eax, eax
	ret
	.size find_player_name_by_id, . - find_player_name_by_id
.endif

// Runs an entity test if the entity is not null.
.ifndef FROM_C_is_entity_script_protected
	.section .text.is_entity_script_protected,"ax",@progbits
	.globl is_entity_script_protected
	.type is_entity_script_protected,@function
is_entity_script_protected:
	test rdi, rdi
	jne is_entity_remote_player_body
	xor eax, eax
	ret
	.size is_entity_script_protected, . - is_entity_script_protected
.endif

// Looks up a byte stored for a player number.
.ifndef FROM_C_get_player_color_index
	.section .text.get_player_color_index,"ax",@progbits
	.globl get_player_color_index
	.type get_player_color_index,@function
get_player_color_index:
	mov rcx, qword ptr [rip + online_sync_data]
	xor eax, eax
	xor esi, esi
	movzx edx, byte ptr [rcx + 90]
	shl edx, 4
	add rdx, 16
.L1201fc:
	lea r8, [rsi + 16]
	cmp rdx, r8
	je .L120215
	cmp byte ptr [rcx + rsi + 104], dil
	mov rsi, r8
	jne .L1201fc
	movzx eax, byte ptr [rcx + r8 + 89]
.L120215:
	ret
	.size get_player_color_index, . - get_player_color_index
.endif

// Combines two state bits of a ped.
.ifndef FROM_C_get_ped_movement_bits
	.section .text.get_ped_movement_bits,"ax",@progbits
	.globl get_ped_movement_bits
	.type get_ped_movement_bits,@function
get_ped_movement_bits:
	mov eax, 257
	movzx ecx, word ptr [rdi + 238]
	bextr eax, dword ptr [rdi + 176], eax
	and ecx, 1
	lea eax, [rax + 2*rcx]
	ret
	.size get_ped_movement_bits, . - get_ped_movement_bits
.endif

// Makes sure a ped has the task component, creating it if needed.
.ifndef FROM_C_ensure_ped_task_tree
	.section .text.ensure_ped_task_tree,"ax",@progbits
	.globl ensure_ped_task_tree
	.type ensure_ped_task_tree,@function
ensure_ped_task_tree:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call has_ped_base_task_component
	test eax, eax
	je .L12bbd6
	mov edi, GAME_CODE_6864E0
	mov rsi, rbx
	call get_entity_component_checked
	test rax, rax
	jne .L12bbbc
	xor edi, edi
	call is_online_feature_enabled
	test eax, eax
	je .L12bbbc
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov edi, GAME_DB9FF48
	call read_game_global_pointer
	movzx edx, word ptr [rbx + 192]
	sub rsp, 8
	push 1
	pop r8
	push 21
	pop rcx
	mov r10d, GAME_CODE_23DCDE0
	mov rdi, rax
	mov rsi, rbx
	mov r9d, r8d
	push 5
	push r8
	push r8
	call r10
	add rsp, 32
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
.L12bbbc:
	mov edi, GAME_CODE_6864E0
	mov rsi, rbx
	call get_entity_component_checked
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	setne al
	jmp .L12bbd8
.L12bbd6:
	xor eax, eax
.L12bbd8:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size ensure_ped_task_tree, . - ensure_ped_task_tree
.endif

// Tells whether task functions are enabled and the ped has the component.
.ifndef FROM_C_can_use_ped_tasks
	.section .text.can_use_ped_tasks,"ax",@progbits
	.globl can_use_ped_tasks
	.type can_use_ped_tasks,@function
can_use_ped_tasks:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	push 6
	pop rdi
	call is_online_feature_enabled
	test eax, eax
	je .L12bc02
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp has_task_component
.L12bc02:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size can_use_ped_tasks, . - can_use_ped_tasks
.endif

// Returns the nearest remote player record within a range.
.ifndef FROM_C_find_nearest_player_to_point
	.section .text.find_nearest_player_to_point,"ax",@progbits
	.globl find_nearest_player_to_point
	.type find_nearest_player_to_point,@function
find_nearest_player_to_point:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov qword ptr [rbp - 80], rdi
	mov edi, GAME_E0DBCB0
	mov qword ptr [rbp - 72], rdx
	vmovss dword ptr [rbp - 44], xmm0
	mov dword ptr [rbp - 60], esi
	call read_game_global_pointer
	mov r13, rax
	xor ebx, ebx
	xor r14d, r14d
	mov qword ptr [rbp - 56], 0
.L12bc46:
	mov r15, qword ptr [rip + online_player_table]
	test r15, r15
	je .L12bcc0
	cmp r14, 32
	jae .L12bcc0
	lea r12, [r15 + rbx]
	mov rsi, r13
	mov rdi, r12
	call is_remote_body_valid
	test eax, eax
	je .L12bcb4
	cmp dword ptr [rbp - 60], 0
	je .L12bc79
	cmp dword ptr [r15 + rbx + 88], 0
	je .L12bcb4
.L12bc79:
	mov rdi, qword ptr [r15 + rbx + 16]
	lea r15, [rbp - 92]
	mov rsi, r15
	call get_entity_coords_3d
	mov rsi, qword ptr [rbp - 80]
	mov rdi, r15
	call get_distance_for_sync
	vmovss xmm1, dword ptr [rbp - 44]
	mov rax, qword ptr [rbp - 56]
	vucomiss xmm1, xmm0
	vminss xmm1, xmm0, xmm1
	vmovss dword ptr [rbp - 44], xmm1
	cmova rax, r12
	mov qword ptr [rbp - 56], rax
.L12bcb4:
	inc r14
	add rbx, 296
	jmp .L12bc46
.L12bcc0:
	mov rax, qword ptr [rbp - 72]
	test rax, rax
	je .L12bcd2
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss dword ptr [rax], xmm0
.L12bcd2:
	mov rax, qword ptr [rbp - 56]
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_nearest_player_to_point, . - find_nearest_player_to_point
.endif

// Tells whether a ped has one of the listed components.
.ifndef FROM_C_has_ped_task_type
	.section .text.has_ped_task_type,"ax",@progbits
	.globl has_ped_task_type
	.type has_ped_task_type,@function
has_ped_task_type:
	push rbp
	mov rbp, rsp
	mov eax, edi
	lea rcx, [rip + online_players_data_2224e0]
	mov rdi, qword ptr [rcx + 8*rax]
	call get_entity_component_checked
	xor ecx, ecx
	test rax, rax
	setne cl
	mov eax, ecx
	pop rbp
	ret
	.size has_ped_task_type, . - has_ped_task_type
.endif

// Ensures the task component and calls a seven argument task.
.ifndef FROM_C_task_ped_play_move
	.section .text.task_ped_play_move,"ax",@progbits
	.globl task_ped_play_move
	.type task_ped_play_move,@function
task_ped_play_move:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rsi]
	mov eax, edx
	sar eax, 31
	andn eax, eax, edx
	vmovaps xmmword ptr [rbp - 64], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 48], rax
	vmovups ymmword ptr [rbp - 40], ymm0
	vzeroupper
	call ensure_ped_task_tree
	test eax, eax
	je .L12bfa9
	lea rsi, [rbp - 64]
	push 7
	pop rdx
	mov edi, NATIVE_SET_ENTITY_HEALTH
	call call_native_no_result_buffer
.L12bfa9:
	add rsp, 64
	pop rbp
	ret
	.size task_ped_play_move, . - task_ped_play_move
.endif

// Computes a rotating xor checksum of item pairs.
.ifndef FROM_C_compute_outfit_checksum
	.section .text.compute_outfit_checksum,"ax",@progbits
	.globl compute_outfit_checksum
	.type compute_outfit_checksum,@function
compute_outfit_checksum:
	mov ecx, esi
	mov eax, esi
	xor edx, edx
	sar ecx, 31
	andn ecx, ecx, esi
.L12bfcc:
	cmp rcx, rdx
	je .L12bfe9
	rorx esi, eax, 27
	xor esi, dword ptr [rdi + 8*rdx]
	rorx eax, dword ptr [rdi + 8*rdx + 4], 19
	inc rdx
	xor eax, esi
	jmp .L12bfcc
.L12bfe9:
	ret
	.size compute_outfit_checksum, . - compute_outfit_checksum
.endif

// Splits off a trailing tagged tint block from an item list.
.ifndef FROM_C_parse_outfit_tail_block
	.section .text.parse_outfit_tail_block,"ax",@progbits
	.globl parse_outfit_tail_block
	.type parse_outfit_tail_block,@function
parse_outfit_tail_block:
	push rbp
	push rbx
	mov eax, esi
	add rdi, 24
	mov r11d, esi
	xor r9d, r9d
	sar eax, 31
	andn r10d, eax, esi
	neg r10
.L12c003:
	cmp r10, r9
	je .L12c042
	mov eax, dword ptr [rdi - 20]
	cmp dword ptr [rdi - 24], 1381388081
	lea ebp, [rax - 1]
	sete bl
	cmp ebp, 6
	setb bpl
	and bpl, bl
	cmp bpl, 1
	jne .L12c039
	lea ebx, [rax + 2*rax + 1]
	lea ebp, [r11 + r9]
	shr ebx
	sub ebp, ebx
	cmp ebp, 2
	je .L12c04c
.L12c039:
	add rdi, 8
	dec r9
	jmp .L12c003
.L12c042:
	xor eax, eax
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rdx], esi
	jmp .L12c0a2
.L12c04c:
	vmovss xmm0, dword ptr [rdi - 16]
	mov esi, eax
	neg r9
	xor r10d, r10d
	imul rsi, rsi, 12
.L12c05d:
	cmp rsi, r10
	je .L12c085
	mov r11d, dword ptr [rdi - 8]
	mov dword ptr [r8 + r10], r11d
	mov r11d, dword ptr [rdi - 4]
	mov dword ptr [r8 + r10 + 4], r11d
	mov r11d, dword ptr [rdi]
	add rdi, 12
	mov dword ptr [r8 + r10 + 8], r11d
	add r10, 12
	jmp .L12c05d
.L12c085:
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	mov dword ptr [rdx], r9d
	vandps xmm1, xmm0, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_23fd18]
	vandps xmm0, xmm1, xmm0
.L12c0a2:
	vmovss dword ptr [rcx], xmm0
	pop rbx
	pop rbp
	ret
	.size parse_outfit_tail_block, . - parse_outfit_tail_block
.endif

// Tests the first of the listed ped components.
.ifndef FROM_C_has_ped_first_task_type
	.section .text.has_ped_first_task_type,"ax",@progbits
	.globl has_ped_first_task_type
	.type has_ped_first_task_type,@function
has_ped_first_task_type:
	mov rsi, rdi
	xor edi, edi
	jmp has_ped_task_type
	.size has_ped_first_task_type, . - has_ped_first_task_type
.endif

// Tells whether a ped has one component type.
.ifndef FROM_C_has_ped_base_task_component
	.section .text.has_ped_base_task_component,"ax",@progbits
	.globl has_ped_base_task_component
	.type has_ped_base_task_component,@function
has_ped_base_task_component:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	mov edi, GAME_CODE_4226D0
	call get_entity_component_checked
	xor ecx, ecx
	test rax, rax
	setne cl
	mov eax, ecx
	pop rbp
	ret
	.size has_ped_base_task_component, . - has_ped_base_task_component
.endif

// Tells whether a ped's task component has valid data.
.ifndef FROM_C_has_ped_task_data
	.section .text.has_ped_task_data,"ax",@progbits
	.globl has_ped_task_data
	.type has_ped_task_data,@function
has_ped_task_data:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .L12c30b
	call get_ped_task_component
	test rax, rax
	je .L12c30b
	mov rdi, qword ptr [rax + 1616]
	pop rbp
	jmp is_valid_pointer
.L12c30b:
	xor eax, eax
	pop rbp
	ret
	.size has_ped_task_data, . - has_ped_task_data
.endif

// Tells whether a ped has one component type.
.ifndef FROM_C_has_ped_special_component
	.section .text.has_ped_special_component,"ax",@progbits
	.globl has_ped_special_component
	.type has_ped_special_component,@function
has_ped_special_component:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	mov edi, GAME_CODE_985520
	call get_entity_component_checked
	xor ecx, ecx
	test rax, rax
	setne cl
	mov eax, ecx
	pop rbp
	ret
	.size has_ped_special_component, . - has_ped_special_component
.endif

// Creates a new appearance request, logging when the game has none left.
.ifndef FROM_C_create_appearance_request
	.section .text.create_appearance_request,"ax",@progbits
	.globl create_appearance_request
	.type create_appearance_request,@function
create_appearance_request:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	and dword ptr [rsp], 0
	mov edi, NATIVE_REQUEST_OUTFIT_COLLECTION
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments_11a49b
	mov rbx, rax
	test bx, 65280
	je .L12c3ed
	mov rax, qword ptr [rip + online_player_bodies]
	mov ecx, dword ptr [rax + 86816]
	lea r8d, [rcx + 1]
	mov dword ptr [rax + 86816], r8d
	test ecx, ecx
	je .L12c38f
	mov ecx, dword ptr [rax + 103264]
	sub ecx, dword ptr [rax + 86820]
	cmp ecx, 10001
	jb .L12c402
.L12c38f:
	xor esi, esi
	mov edx, GAME_B5065EA
	xor edi, edi
	xor ecx, ecx
.L12c39a:
	cmp rdi, 256
	je .L12c3ca
	mov r9d, dword ptr [GAME_B50656C]
	cmp rdi, r9
	jae .L12c3ca
	cmp byte ptr [rdx], 1
	sbb esi, -1
	cmp dword ptr [rax + 4*rdi + 85792], 1
	sbb ecx, -1
	inc rdi
	sub rdx, -128
	jmp .L12c39a
.L12c3ca:
	mov edx, dword ptr [rax + 103264]
	lea rdi, [rip + aRvOutfitTheGam]
	mov dword ptr [rax + 86820], edx
	xor eax, eax
	mov edx, dword ptr [GAME_B50656C]
	call write_log_line
	jmp .L12c402
.L12c3ed:
	mov rcx, qword ptr [rip + online_player_bodies]
	mov eax, ebx
	movzx edx, bx
	not eax
	mov dword ptr [rcx + 4*rdx + 85792], eax
.L12c402:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size create_appearance_request, . - create_appearance_request
.endif

// Merges a ped's look into an appearance request.
.ifndef FROM_C_merge_ped_look_into_request
	.section .text.merge_ped_look_into_request,"ax",@progbits
	.globl merge_ped_look_into_request
	.type merge_ped_look_into_request,@function
merge_ped_look_into_request:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rax, qword ptr [rdi]
	mov rdx, qword ptr [rdi + 8]
	mov ecx, esi
	mov edi, NATIVE_COPY_PED_OUTFIT_TO_COLLECTION
	xor r8d, r8d
	xor r9d, r9d
	mov dword ptr [rsp], 3
	mov rsi, rax
	call call_native_with_arguments_11a49b
	and eax, 1
	add rsp, 16
	pop rbp
	ret
	.size merge_ped_look_into_request, . - merge_ped_look_into_request
.endif

// Copies items and tint entries out of an appearance request.
.ifndef FROM_C_read_request_items_and_tints
	.section .text.read_request_items_and_tints,"ax",@progbits
	.globl read_request_items_and_tints
	.type read_request_items_and_tints,@function
read_request_items_and_tints:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r12, qword ptr [rbp + 16]
	mov r15d, edi
	mov eax, GAME_CODE_401050
	mov edi, GAME_B4F8B50
	mov r14, r9
	mov rbx, r8
	mov qword ptr [rbp - 48], rcx
	mov dword ptr [rbp - 52], edx
	mov r13, rsi
	call rax
	mov edi, r15d
	call get_appearance_request_record
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 64], rbx
	and dword ptr [rdx], 0
	and dword ptr [rbx], 0
	and dword ptr [r12], 0
	test rax, rax
	je .L12c4d9
	mov rsi, rax
	mov rax, qword ptr [rax + 80]
	test rax, rax
	je .L12c4e2
	mov ecx, dword ptr [rsi + 76]
	mov r15d, 255
	cmp ecx, r15d
	cmovb r15d, ecx
	mov ecx, dword ptr [rbp - 52]
	mov dword ptr [rdx], r15d
	cmp r15d, ecx
	cmovae r15d, ecx
	xor ecx, ecx
.L12c4be:
	cmp r15, rcx
	je .L12c4e5
	mov edx, dword ptr [rax + 8*rcx]
	mov dword ptr [r13 + 8*rcx], edx
	mov edx, dword ptr [rax + 8*rcx + 4]
	mov dword ptr [r13 + 8*rcx + 4], edx
	inc rcx
	jmp .L12c4be
.L12c4d9:
	push -1
	pop r15
	jmp .L12c563
.L12c4e2:
	xor r15d, r15d
.L12c4e5:
	mov eax, dword ptr [rsi + 108]
	cmp eax, 6
	push 6
	pop rbx
	cmovb ebx, eax
	test eax, eax
	je .L12c55a
	mov r13, qword ptr [rsi + 112]
	mov qword ptr [rbp - 48], rsi
	mov rdi, r13
	call is_valid_pointer
	mov rsi, qword ptr [rbp - 48]
	test eax, eax
	je .L12c55a
	mov eax, dword ptr [r12]
.L12c511:
	cmp eax, ebx
	jge .L12c55a
	lea ecx, [rax + 2*rax]
	cdqe
	movsxd rcx, ecx
	imul rax, rax, 12
	mov ecx, dword ptr [r13 + 4*rcx]
	mov dword ptr [r14 + rax], ecx
	movsxd rax, dword ptr [r12]
	imul rax, rax, 12
	mov ecx, dword ptr [r13 + rax + 4]
	mov dword ptr [r14 + rax + 4], ecx
	movsxd rax, dword ptr [r12]
	imul rax, rax, 12
	mov ecx, dword ptr [r13 + rax + 8]
	mov dword ptr [r14 + rax + 8], ecx
	mov eax, dword ptr [r12]
	inc eax
	mov dword ptr [r12], eax
	jmp .L12c511
.L12c55a:
	mov eax, dword ptr [rsi + 92]
	mov rcx, qword ptr [rbp - 64]
	mov dword ptr [rcx], eax
.L12c563:
	mov eax, GAME_CODE_401000
	mov edi, GAME_B4F8B50
	call rax
	mov eax, r15d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_request_items_and_tints, . - read_request_items_and_tints
.endif

// Appends a tagged tint block after an item list.
.ifndef FROM_C_append_tint_block_to_items
	.section .text.append_tint_block_to_items,"ax",@progbits
	.globl append_tint_block_to_items
	.type append_tint_block_to_items,@function
append_tint_block_to_items:
	test ecx, ecx
	jle .L12c5e0
	cmp ecx, 6
	mov eax, 6
	mov dword ptr [rsp - 104], 1381388081
	cmovb eax, ecx
	mov dword ptr [rsp - 100], eax
	vmovss dword ptr [rsp - 96], xmm0
	and dword ptr [rsp - 92], 0
	lea rcx, [rax + 2*rax]
	xor eax, eax
.L12c5ad:
	cmp rcx, rax
	je .L12c5cb
	mov r9, qword ptr [rdx + 4*rax]
	mov qword ptr [rsp + 4*rax - 88], r9
	mov r9d, dword ptr [rdx + 4*rax + 8]
	mov dword ptr [rsp + 4*rax - 80], r9d
	add rax, 3
	jmp .L12c5ad
.L12c5cb:
	lea r9, [rax + 4]
	test r9b, 1
	je .L12c5e3
	and dword ptr [rsp + 4*rax - 88], 0
	lea r9d, [rax + 5]
	jmp .L12c5e3
.L12c5e0:
	xor r9d, r9d
.L12c5e3:
	mov eax, r9d
	mov ecx, 2
	cdq
	idiv ecx
	mov ecx, 64
	sub ecx, eax
	cmp esi, ecx
	cmovl ecx, esi
	xor edx, edx
.L12c5fc:
	cmp rcx, rdx
	je .L12c616
	mov esi, dword ptr [rdi + 8*rdx]
	mov dword ptr [r8 + 8*rdx], esi
	mov esi, dword ptr [rdi + 8*rdx + 4]
	mov dword ptr [r8 + 8*rdx + 4], esi
	inc rdx
	jmp .L12c5fc
.L12c616:
	movsxd rsi, ecx
	movsxd rdx, r9d
	xor edi, edi
	lea rsi, [r8 + 8*rsi]
.L12c622:
	cmp rdi, rdx
	jae .L12c636
	mov r8, qword ptr [rsp + 4*rdi - 104]
	mov qword ptr [rsi + 4*rdi], r8
	add rdi, 2
	jmp .L12c622
.L12c636:
	add ecx, eax
	mov eax, ecx
	ret
	.size append_tint_block_to_items, . - append_tint_block_to_items
.endif

// Returns the player number whose body is the given ped.
.ifndef FROM_C_find_player_number_of_ped
	.section .text.find_player_number_of_ped,"ax",@progbits
	.globl find_player_number_of_ped
	.type find_player_number_of_ped,@function
find_player_number_of_ped:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	test r14, r14
	je .L12c76f
	mov r15, rax
	xor ebx, ebx
	xor r12d, r12d
	xor r13d, r13d
.L12c734:
	mov rdi, qword ptr [rip + online_player_table]
	test rdi, rdi
	je .L12c779
	cmp r13, 31
	ja .L12c779
	add rdi, r12
	mov rsi, r15
	call is_remote_body_valid
	test eax, eax
	je .L12c763
	mov rax, qword ptr [rip + online_player_table]
	cmp qword ptr [rax + r12 + 16], r14
	je .L12c773
.L12c763:
	inc r13
	add r12, 296
	jmp .L12c734
.L12c76f:
	xor ebx, ebx
	jmp .L12c779
.L12c773:
	movzx ebx, byte ptr [rax + r12 + 28]
.L12c779:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_player_number_of_ped, . - find_player_number_of_ped
.endif

// Unsure: asks the game to load an appearance request.
.ifndef FROM_C_start_outfit_streaming
	.section .text.start_outfit_streaming,"ax",@progbits
	.globl start_outfit_streaming
	.type start_outfit_streaming,@function
start_outfit_streaming:
	push rbp
	mov rbp, rsp
	sub rsp, 96
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 32], ymm0
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	push 6
	pop rsi
	mov eax, GAME_CODE_6048470
	vzeroupper
	call rax
	and al, 1
	movzx eax, al
	add rsp, 96
	pop rbp
	ret
	.size start_outfit_streaming, . - start_outfit_streaming
.endif

// Tells whether a ped has all four components.
.ifndef FROM_C_has_all_ped_task_types
	.section .text.has_all_ped_task_types,"ax",@progbits
	.globl has_all_ped_task_types
	.type has_all_ped_task_types,@function
has_all_ped_task_types:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call has_task_component
	test eax, eax
	je .L12cb7e
	xor edi, edi
	mov rsi, rbx
	call has_ped_task_type
	test eax, eax
	je .L12cb7e
	push 1
	pop rdi
	mov rsi, rbx
	call has_ped_task_type
	test eax, eax
	je .L12cb7e
	push 2
	pop rdi
	mov rsi, rbx
	call has_ped_task_type
	test eax, eax
	je .L12cb7e
	push 3
	pop rdi
	mov rsi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp has_ped_task_type
.L12cb7e:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size has_all_ped_task_types, . - has_all_ped_task_types
.endif

// Tells whether the player or a remote body is in that vehicle.
.ifndef FROM_C_is_entity_used_by_player
	.section .text.is_entity_used_by_player,"ax",@progbits
	.globl is_entity_used_by_player
	.type is_entity_used_by_player,@function
is_entity_used_by_player:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov rdi, rax
	call get_ped_network_object
	cmp rax, rbx
	sete cl
	push 29
	pop r14
	mov rax, qword ptr [rip + online_player_table]
	xor r15d, r15d
.L12eec5:
	test rax, rax
	je .L12ef08
	cmp r15, 31
	ja .L12ef08
	test cl, 1
	jne .L12ef08
	cmp byte ptr [rax + r14], 0
	je .L12eefa
	mov rdi, qword ptr [rax + r14 - 13]
	test rdi, rdi
	je .L12eefa
	call get_ped_network_object
	cmp rax, rbx
	mov rax, qword ptr [rip + online_player_table]
	sete cl
	jmp .L12eefc
.L12eefa:
	xor ecx, ecx
.L12eefc:
	inc r15
	add r14, 296
	jmp .L12eec5
.L12ef08:
	movzx eax, cl
	and eax, 1
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_entity_used_by_player, . - is_entity_used_by_player
.endif

// Creates a ped with a prepared outfit and returns it.
.ifndef FROM_C_spawn_outfitted_ped_copy
	.section .text.spawn_outfitted_ped_copy,"ax",@progbits
	.globl spawn_outfitted_ped_copy
	.type spawn_outfitted_ped_copy,@function
spawn_outfitted_ped_copy:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	lea r12, [rbp - 80]
	lea r13, [rbp - 76]
	vxorps xmm1, xmm1, xmm1
	mov r14, rsi
	mov r15, rdi
	mov rbx, rdx
	mov rdi, r12
	mov rsi, r13
	vmovups ymmword ptr [rbp - 112], ymm1
	vmovups ymmword ptr [rbp - 128], ymm1
	vmovups ymmword ptr [rbp - 160], ymm1
	vmovups ymmword ptr [rbp - 192], ymm1
	vzeroupper
	call sin_cos_approx
	vmovss xmm0, dword ptr [r13]
	vmovss xmm1, dword ptr [r12]
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	lea rsi, [rbp - 56]
	mov rdi, r15
	and dword ptr [rsi + 8], 0
	and qword ptr [rsi], 0
	vmovss dword ptr [rbp - 128], xmm0
	vmovss dword ptr [rbp - 124], xmm1
	vxorps xmm1, xmm1, xmm2
	vmovss dword ptr [rbp - 112], xmm1
	vmovss dword ptr [rbp - 108], xmm0
	mov dword ptr [rbp - 88], 1065353216
	call prepare_saved_outfit_handle
	test eax, eax
	jne .L12f3a2
	push 4
	pop rdi
	call is_online_feature_enabled
	test eax, eax
	je .L12f3a2
	mov eax, GAME_CODE_2EC0430
	mov rdi, r15
	xor esi, esi
	call rax
	mov qword ptr [rbp - 56], rax
	mov dword ptr [rbp - 48], edx
.L12f3a2:
	mov rax, qword ptr [rbp - 56]
	mov rdi, r15
	mov qword ptr [rbp - 72], rax
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rbp - 64], eax
	and dword ptr [rbp - 60], 0
	call find_item_table_index
	test eax, eax
	je .L12f3ea
	lea rdx, [rbp - 192]
	lea rcx, [rbp - 72]
	mov edi, eax
	mov rsi, r14
	call create_explosion
	test rax, rax
	je .L12f3ea
	mov rdi, rax
	mov rsi, rbx
	mov r14, rax
	call get_entity_script_handle
	jmp .L12f3ed
.L12f3ea:
	xor r14d, r14d
.L12f3ed:
	mov rax, r14
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size spawn_outfitted_ped_copy, . - spawn_outfitted_ped_copy
.endif

// Searches the game's lists for a usable ped model hash.
.ifndef FROM_C_find_loaded_ped_model
	.section .text.find_loaded_ped_model,"ax",@progbits
	.globl find_loaded_ped_model
	.type find_loaded_ped_model,@function
find_loaded_ped_model:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, dword ptr [GAME_E961804]
	cmp eax, 1048575
	jbe .L12f4e4
.L12f4e0:
	xor eax, eax
	jmp .L12f54b
.L12f4e4:
	mov eax, eax
	mov r14d, edi
	xor r13d, r13d
	mov qword ptr [rbp - 48], rax
.L12f4f0:
	cmp r13, qword ptr [rbp - 48]
	je .L12f4e0
	imul rax, r13, 88
	mov r15, qword ptr [rax + GAME_E961810]
	mov ebx, dword ptr [rax + GAME_E96180C]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	sete al
	cmp ebx, 65536
	setae cl
	or cl, al
	jne .L12f542
	mov ebx, ebx
	xor r12d, r12d
.L12f526:
	cmp rbx, r12
	je .L12f542
	mov rdi, qword ptr [r15 + 8*r12]
	cmp r14d, edi
	jne .L12f53d
	call is_usable_ped_model
	test eax, eax
	jne .L12f547
.L12f53d:
	inc r12
	jmp .L12f526
.L12f542:
	inc r13
	jmp .L12f4f0
.L12f547:
	mov rax, qword ptr [r15 + 8*r12]
.L12f54b:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_loaded_ped_model, . - find_loaded_ped_model
.endif

// Tells whether a model hash is a valid human ped model.
.ifndef FROM_C_is_usable_ped_model
	.section .text.is_usable_ped_model,"ax",@progbits
	.globl is_usable_ped_model
	.type is_usable_ped_model,@function
is_usable_ped_model:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	test rdi, rdi
	je .L12f579
	mov rdi, rbx
	call find_item_table_index
	mov r15d, eax
	jmp .L12f57c
.L12f579:
	xor r15d, r15d
.L12f57c:
	mov edi, GAME_EB58058
	call read_game_global_pointer
	test r15d, r15d
	setne cl
	test rax, rax
	setne dl
	xor r14d, r14d
	and dl, cl
	cmp dl, 1
	jne .L12f5b0
	mov edx, dword ptr [GAME_EB58060]
	mov ecx, r15d
	imul rdx, rcx
	mov r15, qword ptr [rax + rdx]
	jmp .L12f5b3
.L12f5b0:
	xor r15d, r15d
.L12f5b3:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L12f5db
	mov al, byte ptr [r15 + 153]
	and al, 7
	cmp al, 6
	jne .L12f5db
	mov rdi, rbx
	call is_model_allowed
	mov r14d, eax
	xor r14d, 1
.L12f5db:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_usable_ped_model, . - is_usable_ped_model
.endif

// Looks up a metaped outfit and checks its handle.
.ifndef FROM_C_prepare_saved_outfit_handle
	.section .text.prepare_saved_outfit_handle,"ax",@progbits
	.globl prepare_saved_outfit_handle
	.type prepare_saved_outfit_handle,@function
prepare_saved_outfit_handle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	call are_outfit_functions_usable
	test eax, eax
	je .L12f655
	mov eax, GAME_CODE_2EC0430
	mov rdi, r14
	xor esi, esi
	call rax
	mov qword ptr [rbx], rax
	mov dword ptr [rbx + 8], edx
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	.byte 0xe9,0x46,0x00,0x00,0x00
.L12f655:
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	ret
	.size prepare_saved_outfit_handle, . - prepare_saved_outfit_handle
.endif

// Calls a script function applying an outfit handle when allowed.
.ifndef FROM_C_apply_outfit_handle_to_ped
	.section .text.apply_outfit_handle_to_ped,"ax",@progbits
	.globl apply_outfit_handle_to_ped
	.type apply_outfit_handle_to_ped,@function
apply_outfit_handle_to_ped:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call are_outfit_functions_usable
	test eax, eax
	je .L12f692
	mov rsi, qword ptr [rbx]
	mov edx, dword ptr [rbx + 8]
	mov edi, NATIVE_HAS_OUTFIT_REQUEST_LOADED
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov dword ptr [rsp], 2
	call call_native_with_arguments_11a49b
	and eax, 1
	jmp .L12f694
.L12f692:
	xor eax, eax
.L12f694:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size apply_outfit_handle_to_ped, . - apply_outfit_handle_to_ped
.endif

// Tests whether a handle is of kind 4.
.ifndef FROM_C_is_outfit_handle_type_four
	.section .text.is_outfit_handle_type_four,"ax",@progbits
	.globl is_outfit_handle_type_four
	.type is_outfit_handle_type_four,@function
is_outfit_handle_type_four:
	xor eax, eax
	cmp dword ptr [rdi], 0
	je .L12f6b8
	mov ecx, dword ptr [rdi + 8]
	cmp ecx, 4278190080
	jb .L12f6b8
	and ecx, 15
	xor eax, eax
	cmp ecx, 4
	sete al
.L12f6b8:
	ret
	.size is_outfit_handle_type_four, . - is_outfit_handle_type_four
.endif

// Requests an outfit with a limit of 200.
.ifndef FROM_C_request_outfit_default_limit
	.section .text.request_outfit_default_limit,"ax",@progbits
	.globl request_outfit_default_limit
	.type request_outfit_default_limit,@function
request_outfit_default_limit:
	mov esi, 200
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size request_outfit_default_limit, . - request_outfit_default_limit
.endif

// Takes an outfit from the cache or loads it within the game's limit.
.ifndef FROM_C_request_outfit_from_cache
	.section .text.request_outfit_from_cache,"ax",@progbits
	.globl request_outfit_from_cache
	.type request_outfit_from_cache,@function
request_outfit_from_cache:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov r12d, esi
	mov rbx, rdi
	call are_outfit_functions_usable
	xor r13d, r13d
	test eax, eax
	je .L12f71a
	push 1
	pop r14
	mov rdi, rbx
	mov esi, r14d
	call find_outfit_cache_entry
	test rax, rax
	je .L12f71a
	mov r15, rax
	mov eax, dword ptr [rax + 12]
	test eax, eax
	je .L12f72c
.L12f704:
	mov ecx, dword ptr [rbx + 8]
	mov r13d, r14d
	inc eax
	mov dword ptr [r15 + 8], ecx
	mov rcx, qword ptr [rbx]
	mov qword ptr [r15], rcx
	mov dword ptr [r15 + 12], eax
.L12f71a:
	mov eax, r13d
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L12f72c:
	mov edi, GAME_B50C580
	call read_game_global_pointer
	mov rdi, rax
	mov r13, rax
	call is_valid_pointer
	xor edx, edx
	test eax, eax
	je .L12f75c
	mov eax, dword ptr [r13 + 12]
	mov esi, 0
	test eax, eax
	je .L12f75e
	mov esi, dword ptr [r13 + 16]
	mov edx, eax
	jmp .L12f75e
.L12f75c:
	xor esi, esi
.L12f75e:
	add r12d, esi
	cmp r12d, edx
	jbe .L12f7a1
	mov rax, qword ptr [rip + online_player_bodies]
	mov ecx, dword ptr [rax + 85788]
	test ecx, ecx
	je .L12f783
	cmp dword ptr [rax + 103264], ecx
	js .L12f81b
.L12f783:
	xor ecx, ecx
	xor edi, edi
.L12f787:
	cmp rdi, 12288
	je .L12f7f0
	cmp dword ptr [rax + rdi + 90940], 1
	sbb ecx, -1
	add rdi, 16
	jmp .L12f787
.L12f7a1:
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 96]
	lea rdx, [rip + online_players_data_2ea950]
	vmovups ymmword ptr [rbp - 80], ymm0
	mov rax, qword ptr [rbx]
	mov qword ptr [rdi], rax
	mov eax, dword ptr [rbx + 8]
	mov dword ptr [rdi + 8], eax
	and dword ptr [rdi + 12], 0
	vmovups ymm0, ymmword ptr [rbp - 80]
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	push 6
	pop rsi
	mov eax, GAME_CODE_1D07E80
	vzeroupper
	call rax
	test rax, rax
	je .L12f81b
	mov eax, dword ptr [r15 + 12]
	jmp .L12f704
.L12f7f0:
	mov edi, dword ptr [rax + 103264]
	xor r13d, r13d
	or edi, 1
	add edi, 10000
	mov dword ptr [rax + 85788], edi
	lea rdi, [rip + aRvOutfitTheGam_0]
	xor eax, eax
	call write_log_line
	jmp .L12f71a
.L12f81b:
	xor r13d, r13d
	jmp .L12f71a
	.size request_outfit_from_cache, . - request_outfit_from_cache
.endif

// Builds an appearance request from received items and applies it.
.ifndef FROM_C_dress_copy_with_items
	.section .text.dress_copy_with_items,"ax",@progbits
	.globl dress_copy_with_items
	.type dress_copy_with_items,@function
dress_copy_with_items:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	mov r15d, ecx
	mov r13d, edx
	mov r12, rsi
	mov rbx, rdi
	call release_body_outfit
	call are_outfit_functions_usable
	test eax, eax
	je .L12f97d
	call create_appearance_request
	mov r14d, eax
	cmp r14w, -1
	je .L12f97d
	mov dword ptr [rbx], r14d
	mov dword ptr [rbx + 4], r15d
	lea r15, [rbp - 224]
	lea rdx, [rbp - 68]
	mov esi, r13d
	lea rcx, [rbp - 52]
	mov rdi, r12
	mov qword ptr [rbp - 64], rbx
	mov byte ptr [rbx + 12], 1
	mov r8, r15
	mov r13, rdx
	call parse_outfit_tail_block
	mov ebx, r14d
	mov r14d, dword ptr [r13]
	mov rdi, r12
	mov dword ptr [rbp - 48], eax
	mov esi, r14d
	call preload_outfit_item_assets
	mov eax, r14d
	mov dword ptr [rbp - 44], ebx
	mov r13d, ebx
	xor ebx, ebx
	sar eax, 31
	andn r14d, eax, r14d
.L12f8bf:
	cmp r14, rbx
	je .L12f8fa
	mov rdx, qword ptr [r12 + 8*rbx]
	mov edi, NATIVE_INSERT_OUTFIT_COLLECTION_ITEM
	mov rsi, r13
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov dword ptr [rsp], 2
	call call_native_with_arguments_11a49b
	test al, 1
	jne .L12f8f5
	mov rax, qword ptr [rip + online_player_bodies]
	inc dword ptr [rax + 103220]
.L12f8f5:
	inc rbx
	jmp .L12f8bf
.L12f8fa:
	mov ecx, dword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 64]
	test ecx, ecx
	je .L12f969
	mov eax, ecx
	xor r12d, r12d
	sar eax, 31
	andn r14d, eax, ecx
.L12f912:
	sub r14, 1
	jb .L12f94a
	mov rdi, r15
	call apply_outfit_if_valid
	test eax, eax
	je .L12f944
	movsxd rax, r12d
	mov ecx, dword ptr [r15 + 8]
	mov rdx, qword ptr [r15]
	inc r12d
	imul rax, rax, 12
	mov dword ptr [rbp + rax - 136], ecx
	mov qword ptr [rbp + rax - 144], rdx
.L12f944:
	add r15, 12
	jmp .L12f912
.L12f94a:
	mov edi, dword ptr [rbp - 44]
	test r12d, r12d
	je .L12f969
	vmovss xmm0, dword ptr [rbp - 52]
	lea rsi, [rbp - 144]
	push 1
	pop rcx
	mov edx, r12d
	call set_request_tint_array
.L12f969:
	mov edi, dword ptr [rbp - 44]
	call start_outfit_streaming
	test eax, eax
	jne .L12f97d
	mov rdi, rbx
	call release_body_outfit
.L12f97d:
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size dress_copy_with_items, . - dress_copy_with_items
.endif

// Loads the assets of new outfit items once each.
.ifndef FROM_C_preload_outfit_item_assets
	.section .text.preload_outfit_item_assets,"ax",@progbits
	.globl preload_outfit_item_assets
	.type preload_outfit_item_assets,@function
preload_outfit_item_assets:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14d, esi
	mov rbx, rdi
	push 5
	pop rdi
	call is_online_feature_enabled
	test eax, eax
	je .L12f9d7
	movsxd r15, r14d
	mov al, 1
	xor r12d, r12d
.L12f9ba:
	cmp r12, r15
	jge .L12f9d3
	test al, 1
	je .L12f9d3
	mov rdi, qword ptr [rbx + 8*r12]
	xor esi, esi
	call is_item_already_loaded
	inc r12
	jmp .L12f9ba
.L12f9d3:
	test al, 1
	je .L12f9e6
.L12f9d7:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L12f9e6:
	mov eax, GAME_CODE_401050
	mov edi, GAME_B4F8B50
	call rax
	mov eax, r14d
	xor r12d, r12d
	sar eax, 31
	andn r14d, eax, r14d
	mov qword ptr [rbp - 64], r14
.L12fa04:
	cmp r12, r14
	je .L12fb95
	mov r15, qword ptr [rbx + 8*r12]
	xor esi, esi
	mov rdi, r15
	call is_item_already_loaded
	test eax, eax
	jne .L12fb8d
	mov qword ptr [rbp - 72], r15
	mov r15d, dword ptr [rbx + 8*r12]
	mov r13d, dword ptr [rbx + 8*r12 + 4]
	mov r14, qword ptr [GAME_E95FB00]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L12fa5b
	mov rdi, r14
	mov esi, r15d
	mov edx, r13d
	xor ecx, ecx
	mov eax, GAME_CODE_8F074D0
	call rax
	mov r15, rax
	jmp .L12fa5e
.L12fa5b:
	xor r15d, r15d
.L12fa5e:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L12fb7d
	mov r14, qword ptr [r15 + 8]
	mov r13, qword ptr [GAME_B50C578]
	mov r15d, dword ptr [GAME_B50C574]
	test r13, r13
	je .L12fa9e
	xor eax, eax
.L12fa89:
	cmp r15, rax
	je .L12fa9e
	cmp qword ptr [r13 + 8*rax], r14
	lea rax, [rax + 1]
	jne .L12fa89
	jmp .L12fb70
.L12fa9e:
	cmp r15d, dword ptr [GAME_B50C570]
	jne .L12fb33
	cmp r15d, 3
	push 2
	pop rax
	cmovae eax, r15d
	shr eax
	add eax, r15d
	mov qword ptr [rbp - 56], rax
	lea rdi, [8*rax]
	push 8
	pop rsi
	mov eax, GAME_CODE_9D0100
	call rax
	mov rdi, rax
	mov qword ptr [rbp - 48], rax
	call is_valid_pointer
	test eax, eax
	je .L12fb70
	test r13, r13
	sete al
	test r15, r15
	sete cl
	or cl, al
	jne .L12fb0d
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [8*r15]
	mov rsi, r13
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x2c,0x05,0xed,0xff
.else
	.byte 0x67,0xe8,0x03,0x03,0xed,0xff
.endif
	jmp .L12fb12
.L12fb0d:
	test r13, r13
	je .L12fb1c
.L12fb12:
	mov rdi, r13
	mov eax, GAME_CODE_7A4CA0
	call rax
.L12fb1c:
	mov r13, qword ptr [rbp - 48]
	mov qword ptr [GAME_B50C578], r13
	mov rax, qword ptr [rbp - 56]
	mov dword ptr [GAME_B50C570], eax
.L12fb33:
	lea eax, [r15 + 1]
	mov qword ptr [r13 + 8*r15], r14
	mov dword ptr [GAME_B50C574], eax
	mov rax, qword ptr [rip + online_player_bodies]
	inc dword ptr [rax + 103224]
	mov ecx, dword ptr [rax + 85780]
	cmp rcx, 511
	ja .L12fb70
	lea edx, [rcx + 1]
	mov dword ptr [rax + 85780], edx
	mov qword ptr [rax + 8*rcx + 86832], r14
.L12fb70:
	mov rax, qword ptr [rip + online_player_bodies]
	inc dword ptr [rax + 103228]
.L12fb7d:
	mov rdi, qword ptr [rbp - 72]
	push 1
	pop rsi
	call is_item_already_loaded
	mov r14, qword ptr [rbp - 64]
.L12fb8d:
	inc r12
	jmp .L12fa04
.L12fb95:
	mov eax, GAME_CODE_401000
	mov edi, GAME_B4F8B50
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
	.size preload_outfit_item_assets, . - preload_outfit_item_assets
.endif

// Applies an outfit handle if it is valid.
.ifndef FROM_C_apply_outfit_if_valid
	.section .text.apply_outfit_if_valid,"ax",@progbits
	.globl apply_outfit_if_valid
	.type apply_outfit_if_valid,@function
apply_outfit_if_valid:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call is_valid_outfit_handle
	test eax, eax
	je .L12fbcf
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp apply_outfit_handle_to_ped
.L12fbcf:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size apply_outfit_if_valid, . - apply_outfit_if_valid
.endif

// Replaces the tint array of an appearance request with a new copy.
.ifndef FROM_C_set_request_tint_array
	.section .text.set_request_tint_array,"ax",@progbits
	.globl set_request_tint_array
	.type set_request_tint_array,@function
set_request_tint_array:
	test ecx, ecx
	sete al
	cmp edx, 7
	setae cl
	or cl, al
	je .L12fbe8
	ret
.L12fbe8:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r15d, edi
	mov eax, GAME_CODE_401050
	mov edi, GAME_B4F8B50
	mov ebx, edx
	mov r14, rsi
	vmovss dword ptr [rbp - 36], xmm0
	call rax
	mov edi, r15d
	call get_appearance_request_record
	test rax, rax
	je .L12fcc2
	cmp byte ptr [rax + 123], 1
	mov r15, rax
	jne .L12fcc2
	cmp byte ptr [r15 + 125], 0
	jne .L12fcc2
	imul edi, ebx, 12
	push 4
	pop rsi
	mov eax, GAME_CODE_9D0100
	call rax
	mov rdi, rax
	mov r12, rax
	call is_valid_pointer
	test eax, eax
	je .L12fcc2
	vmovss xmm0, dword ptr [rbp - 36]
	mov eax, ebx
	xor ecx, ecx
	imul rax, rax, 12
.L12fc62:
	cmp rax, rcx
	je .L12fc89
	mov edx, dword ptr [r14 + rcx]
	mov dword ptr [r12 + rcx], edx
	mov edx, dword ptr [r14 + rcx + 4]
	mov dword ptr [r12 + rcx + 4], edx
	mov edx, dword ptr [r14 + rcx + 8]
	mov dword ptr [r12 + rcx + 8], edx
	add rcx, 12
	jmp .L12fc62
.L12fc89:
	mov r14, qword ptr [r15 + 112]
	mov qword ptr [r15 + 112], r12
	mov dword ptr [r15 + 104], ebx
	mov dword ptr [r15 + 108], ebx
	vmovss dword ptr [r15 + 92], xmm0
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L12fcb5
	mov eax, GAME_CODE_7A4CA0
	mov rdi, r14
	call rax
.L12fcb5:
	mov rax, qword ptr [rip + online_player_bodies]
	inc dword ptr [rax + 103232]
.L12fcc2:
	mov eax, GAME_CODE_401000
	mov edi, GAME_B4F8B50
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp rax
	.size set_request_tint_array, . - set_request_tint_array
.endif

// Checks, and optionally adds, an item in a 2048 slot hash set.
.ifndef FROM_C_is_item_already_loaded
	.section .text.is_item_already_loaded,"ax",@progbits
	.globl is_item_already_loaded
	.type is_item_already_loaded,@function
is_item_already_loaded:
	xor eax, eax
	test rdi, rdi
	je .L12fd2c
	movabs rdx, -7046029254386353131
	mov rcx, qword ptr [rip + online_player_bodies]
	mov r9d, 2048
	imul rdx, rdi
	shr rdx, 53
	push 1
	pop r8
.L12fd04:
	sub r9d, 1
	jb .L12fd2c
	mov r10d, edx
	mov r11, qword ptr [rcx + 8*r10 + 69392]
	cmp r11, rdi
	je .L12fd29
	test r11, r11
	je .L12fd2d
	inc edx
	and edx, 2047
	jmp .L12fd04
.L12fd29:
	mov eax, r8d
.L12fd2c:
	ret
.L12fd2d:
	test esi, esi
	je .L12fd2c
	mov edx, dword ptr [rcx + 85776]
	cmp edx, 1791
	ja .L12fd2c
	inc edx
	mov qword ptr [rcx + 8*r10 + 69392], rdi
	mov dword ptr [rcx + 85776], edx
	ret
	.size is_item_already_loaded, . - is_item_already_loaded
.endif

// Tells whether an outfit handle is of an accepted kind.
.ifndef FROM_C_is_valid_outfit_handle
	.section .text.is_valid_outfit_handle,"ax",@progbits
	.globl is_valid_outfit_handle
	.type is_valid_outfit_handle,@function
is_valid_outfit_handle:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call is_outfit_handle_type_four
	test eax, eax
	je .L12fd6c
	push 1
	pop rax
.L12fd65:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L12fd6c:
	xor eax, eax
	cmp dword ptr [rbx], 0
	je .L12fd65
	mov ecx, dword ptr [rbx + 8]
	cmp ecx, 4278190080
	jb .L12fd65
	and ecx, 15
	xor eax, eax
	cmp ecx, 1
	sete al
	jmp .L12fd65
	.size is_valid_outfit_handle, . - is_valid_outfit_handle
.endif

// Puts a remote body into a free or wanted seat of a vehicle.
.ifndef FROM_C_seat_body_in_vehicle
	.section .text.seat_body_in_vehicle,"ax",@progbits
	.globl seat_body_in_vehicle
	.type seat_body_in_vehicle,@function
seat_body_in_vehicle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r15, rcx
	xor ebx, ebx
	mov dword ptr [rbp - 44], r8d
	mov qword ptr [rbp - 88], rdx
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 80], rdi
	push 2
	pop rdx
	mov rsi, rcx
	mov edi, NATIVE_GET_VEHICLE_MAX_NUMBER_OF_PASSENGERS
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov ecx, eax
	vxorps xmm0, xmm0, xmm0
	sar ecx, 31
	vmovaps xmmword ptr [rbp - 64], xmm0
	andn r13d, ecx, eax
	cmp r13d, 15
	push 15
	pop rax
	mov r12d, eax
	cmovl r12d, r13d
	push 3
	pop r14
.L12fecf:
	cmp r12, rbx
	je .L12fef8
	mov edi, NATIVE_IS_VEHICLE_SEAT_FREE
	mov rsi, r15
	mov edx, r14d
	mov rcx, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	and al, 1
	mov byte ptr [rbp + rbx - 64], al
	inc rbx
	jmp .L12fecf
.L12fef8:
	movzx ecx, byte ptr [rbp - 44]
	cmp r13d, 15
	lea eax, [rcx - 2]
	push 15
	pop rsi
	cmovl esi, r13d
	cmp cl, 2
	setae cl
	cmp eax, esi
	setb dl
	and dl, cl
	cmp dl, 1
	jne .L12ff57
	mov ecx, eax
	mov edx, eax
	cmp byte ptr [rbp + rcx - 64], 0
	je .L12ff57
.L12ff27:
	xor ecx, ecx
	cmp edx, eax
	mov rsi, r15
	setne cl
	add dword ptr [rip + online_players_int_2cedf8], ecx
	mov rdi, qword ptr [rbp - 72]
	call warp_body_into_seat
	mov rdi, qword ptr [rbp - 80]
	call get_network_object_if_entity
	mov rcx, rax
	xor eax, eax
	cmp rcx, qword ptr [rbp - 88]
	sete al
	jmp .L12ff74
.L12ff57:
	mov ecx, esi
	xor edx, edx
.L12ff5b:
	cmp rcx, rdx
	je .L12ff6c
	cmp byte ptr [rbp + rdx - 64], 0
	jne .L12ff27
	inc rdx
	jmp .L12ff5b
.L12ff6c:
	inc dword ptr [rip + online_players_int_2cedfc]
	xor eax, eax
.L12ff74:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size seat_body_in_vehicle, . - seat_body_in_vehicle
.endif

// Places a remote body into a vehicle seat.
.ifndef FROM_C_warp_body_into_seat
	.section .text.warp_body_into_seat,"ax",@progbits
	.globl warp_body_into_seat
	.type warp_body_into_seat,@function
warp_body_into_seat:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov ebx, edx
	mov r14, rsi
	mov r15, rdi
	xor r12d, r12d
.L12ff9d:
	cmp r12, 9472
	je .L12ffda
	mov rax, qword ptr [rip + online_player_table]
	cmp byte ptr [rax + r12 + 29], 0
	je .L12ffd1
	lea rdi, [rax + r12]
	mov rcx, qword ptr [rdi]
	cmp rcx, qword ptr [r15]
	jne .L12ffd1
	mov rax, qword ptr [rax + r12 + 8]
	cmp rax, qword ptr [r15 + 8]
	jne .L12ffd1
	call stop_body_driving
.L12ffd1:
	add r12, 296
	jmp .L12ff9d
.L12ffda:
	vmovups xmm0, xmmword ptr [r15]
	vmovups xmm1, xmmword ptr [r14]
	lea rsi, [rbp - 80]
	movsxd rax, ebx
	vmovaps xmmword ptr [rsi + 16], xmm1
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 32], rax
	push 5
	pop rdx
	mov edi, NATIVE_SET_PED_INTO_VEHICLE
	call call_native_no_result_buffer
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size warp_body_into_seat, . - warp_body_into_seat
.endif

// Makes a remote body steer or look at a target point in its vehicle.
.ifndef FROM_C_start_body_driving_task
	.section .text.start_body_driving_task,"ax",@progbits
	.globl start_body_driving_task
	.type start_body_driving_task,@function
start_body_driving_task:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 144
	mov rbx, rdx
	mov r14, rsi
	test ecx, ecx
	je .L13010c
	push 2
	pop rdx
	mov edi, NATIVE_GET_SEAT_PED_IS_USING
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	lea r15, [rbp - 96]
	xor r12d, r12d
	test al, 1
	mov rdi, rbx
	mov rsi, r15
	sete r12b
	call get_entity_coords_3d
	lea rax, [rip + online_players_long_242a00]
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	mov rdi, rbx
	vmovss xmm1, dword ptr [rax + 4*r12]
	vxorps xmm0, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm1
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [r15 + 8]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rbp - 36], xmm0
	vmovdqu xmm0, xmmword ptr [r14]
	lea r14, [rbp - 176]
	vmovdqa xmmword ptr [r14], xmm0
	call get_entity_forward_heading
	vmovd eax, xmm0
	vpxor xmm0, xmm0, xmm0
	vmovaps xmm2, xmmword ptr [rbp - 80]
	vinsertps xmm2, xmm2, dword ptr [rbp - 64], 28
	mov qword ptr [r14 + 32], rax
	vmovdqu xmmword ptr [r14 + 40], xmm0
	and qword ptr [r14 + 56], 0
	vmovsd xmm0, qword ptr [r15]
	vmovsd xmm1, qword ptr [rbx + 80]
	vshufps xmm1, xmm1, xmm1, 225
	vfmadd213ps xmm2, xmm1, xmm0
	vmovss xmm1, dword ptr [rbp - 36]
	vmovlps qword ptr [r14 + 16], xmm2
	vmovss dword ptr [r14 + 24], xmm1
	and dword ptr [r14 + 28], 0
	push 8
	pop rdx
	mov edi, NATIVE_SET_ENTITY_COORDS_AND_HEADING_NO_OFFSET
	mov rsi, r14
	jmp .L130154
.L13010c:
	call can_task_remote_body
	test eax, eax
	je .L13015c
	lea r15, [rbp - 96]
	mov rdi, rbx
	mov rsi, r15
	call get_entity_script_handle
	vmovups xmm0, xmmword ptr [r14]
	vmovaps xmm1, xmmword ptr [r15]
	lea rsi, [rbp - 176]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rsi + 16], xmm1
	vmovups ymmword ptr [rsi + 32], ymm0
	and qword ptr [rsi + 64], 0
	push 9
	pop rdx
	mov edi, NATIVE_TASK_LEAVE_VEHICLE
.L130154:
	vzeroupper
	call call_native_no_result_buffer
.L13015c:
	add rsp, 144
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size start_body_driving_task, . - start_body_driving_task
.endif

// Gives a remote body a timed task towards a point.
.ifndef FROM_C_task_body_aim_at_point
	.section .text.task_body_aim_at_point,"ax",@progbits
	.globl task_body_aim_at_point
	.type task_body_aim_at_point,@function
task_body_aim_at_point:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	vmovups xmm1, xmmword ptr [rdi]
	vmovd eax, xmm0
	vmovaps xmmword ptr [rbp - 48], xmm1
	mov qword ptr [rbp - 16], rax
	and qword ptr [rbp - 8], 0
	vmovss xmm0, dword ptr [rsi + 8]
	vmovsd xmm1, qword ptr [rsi]
	vmovsd qword ptr [rbp - 32], xmm1
	vmovss dword ptr [rbp - 24], xmm0
	and dword ptr [rbp - 20], 0
	call require_task_support
	test eax, eax
	je .L1301bb
	lea rsi, [rbp - 48]
	push 6
	pop rdx
	mov edi, NATIVE_TASK_SHARK_CIRCLE_COORD
	call call_native_no_result_buffer
.L1301bb:
	add rsp, 48
	pop rbp
	ret
	.size task_body_aim_at_point, . - task_body_aim_at_point
.endif

// Calls the animation stop function on a remote body.
.ifndef FROM_C_stop_body_animation
	.section .text.stop_body_animation,"ax",@progbits
	.globl stop_body_animation
	.type stop_body_animation,@function
stop_body_animation:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovups xmm0, xmmword ptr [rdi]
	lea rsi, [rbp - 32]
	vmovaps xmmword ptr [rsi], xmm0
	and qword ptr [rsi + 16], 0
	push 3
	pop rdx
	mov edi, NATIVE_CLEAR_PED_TASKS
	call call_native_no_result_buffer
	add rsp, 32
	pop rbp
	ret
	.size stop_body_animation, . - stop_body_animation
.endif

// Converts a speed into a walk or run blend value.
.ifndef FROM_C_get_move_blend_for_speed
	.section .text.get_move_blend_for_speed,"ax",@progbits
	.globl get_move_blend_for_speed
	.type get_move_blend_for_speed,@function
get_move_blend_for_speed:
	vmovss xmm1, dword ptr [rip + int_240054]
	vucomiss xmm1, xmm0
	jae .L130419
	vmovss xmm1, dword ptr [rip + int_24033c]
	vucomiss xmm1, xmm0
	jae .L13044e
	vaddss xmm0, xmm0, dword ptr [rip + int_23fc0c]
	vmovss xmm1, dword ptr [rip + int_2407dc]
	vdivss xmm0, xmm0, xmm1
	vaddss xmm0, xmm0, dword ptr [rip + int_2401d4]
	vminss xmm0, xmm0, xmm1
	ret
.L130419:
	vaddss xmm0, xmm0, dword ptr [rip + int_2400c8]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vbroadcastss xmm2, dword ptr [rip + int_240764]
	vdivss xmm0, xmm0, dword ptr [rip + int_24005c]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_240764]
	vblendvps xmm0, xmm1, xmm2, xmm0
	ret
.L13044e:
	vaddss xmm0, xmm0, dword ptr [rip + int_23ff98]
	vdivss xmm0, xmm0, dword ptr [rip + online_players_int_23fd2c]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	ret
	.size get_move_blend_for_speed, . - get_move_blend_for_speed
.endif

// Gives a remote body a movement task with speed and aim point.
.ifndef FROM_C_task_body_move_to_point
	.section .text.task_body_move_to_point,"ax",@progbits
	.globl task_body_move_to_point
	.type task_body_move_to_point,@function
task_body_move_to_point:
	push rbp
	mov rbp, rsp
	sub rsp, 112
	mov eax, dword ptr [rdi + 108]
	vmovups xmm1, xmmword ptr [rdi]
	xor ecx, ecx
	vmovd r8d, xmm0
	vpxor xmm0, xmm0, xmm0
	test rax, rax
	setne cl
	shl ecx, 6
	or rcx, 16
	vmovaps xmmword ptr [rbp - 112], xmm1
	mov qword ptr [rbp - 64], r8
	mov qword ptr [rbp - 56], 1056964608
	mov qword ptr [rbp - 48], 1
	mov qword ptr [rbp - 40], rcx
	mov qword ptr [rbp - 32], rax
	vmovdqu xmmword ptr [rbp - 24], xmm0
	vmovss xmm0, dword ptr [rsi + 8]
	vmovsd xmm2, qword ptr [rsi]
	vmovss xmm1, dword ptr [rdx + 8]
	vmovsd qword ptr [rbp - 96], xmm2
	vmovss dword ptr [rbp - 88], xmm0
	and dword ptr [rbp - 84], 0
	vmovsd xmm0, qword ptr [rdx]
	vmovsd qword ptr [rbp - 80], xmm0
	vmovss dword ptr [rbp - 72], xmm1
	and dword ptr [rbp - 68], 0
	call require_task_support
	test eax, eax
	je .L1304fc
	lea rsi, [rbp - 112]
	push 13
	pop rdx
	mov edi, NATIVE_TASK_GO_TO_COORD_WHILE_AIMING_AT_COORD
	call call_native_no_result_buffer
.L1304fc:
	add rsp, 112
	pop rbp
	ret
	.size task_body_move_to_point, . - task_body_move_to_point
.endif

// Returns a non-null entity's network object.
.ifndef FROM_C_get_network_object_if_entity
	.section .text.get_network_object_if_entity,"ax",@progbits
	.globl get_network_object_if_entity
	.type get_network_object_if_entity,@function
get_network_object_if_entity:
	test rdi, rdi
	jne get_ped_network_object
	xor eax, eax
	ret
	.size get_network_object_if_entity, . - get_network_object_if_entity
.endif

// Returns a remote body from driving to standing and logs it.
.ifndef FROM_C_stop_body_driving
	.section .text.stop_body_driving,"ax",@progbits
	.globl stop_body_driving
	.type stop_body_driving,@function
stop_body_driving:
	cmp byte ptr [rdi + 221], 0
	je .L130625
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	mov byte ptr [rdi + 221], 0
	mov rbx, rdi
	cmp byte ptr [rdi + 223], 0
	je .L1305da
	mov rdi, qword ptr [rbx + 16]
	lea rsi, [rbp - 80]
	vmovups ymm0, ymmword ptr [rdi + 64]
	vmovups ymm1, ymmword ptr [rdi + 96]
	vmovups ymmword ptr [rsi + 32], ymm1
	vmovups ymmword ptr [rsi], ymm0
	push 3
	pop rdx
	xor ecx, ecx
	vzeroupper
	call set_body_physics_mode
	mov byte ptr [rbx + 223], 0
.L1305da:
	mov esi, NATIVE_FREEZE_ENTITY_POSITION
	mov rdi, rbx
	xor edx, edx
	call call_body_toggle_native
	push 1
	pop rsi
	mov rdi, rbx
	call set_body_collision_state
	mov byte ptr [rbx + 33], 0
	and word ptr [rbx + 218], 0
	and word ptr [rbx + 31], 0
	and dword ptr [rbx + 37], 0
	and dword ptr [rbx + 84], 0
	lea rdi, [rip + aRvDriveBodyOfD_1]
	xor eax, eax
	movzx esi, byte ptr [rbx + 28]
	call write_log_line
	add rsp, 72
	pop rbx
	pop rbp
.L130625:
	ret
	.size stop_body_driving, . - stop_body_driving
.endif

// Switches a body's physics between modes.
.ifndef FROM_C_set_body_physics_mode
	.section .text.set_body_physics_mode,"ax",@progbits
	.globl set_body_physics_mode
	.type set_body_physics_mode,@function
set_body_physics_mode:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, rdi
	mov r13, rsi
	mov edi, GAME_CODE_4113B0
	mov dword ptr [rbp - 44], ecx
	mov r14d, edx
	mov rsi, r12
	call get_entity_component_checked
	mov edi, GAME_575EF0
	mov rsi, r12
	mov rbx, rax
	call get_entity_component_checked
	mov r15, rax
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	cmp r14d, 2
	jl .L13068f
	xor ecx, ecx
	cmp r14d, 3
	sete cl
	push 1
	pop rdx
	mov r8d, dword ptr [rbp - 44]
	mov eax, GAME_CODE_57BA70
	mov rdi, r12
	mov rsi, r13
	call rax
.L13068f:
	cmp r14d, 3
	setl al
	test r15, r15
	setne cl
	and cl, al
	cmp cl, 1
	jne .L1306af
	mov eax, GAME_CODE_13F67B0
	mov rdi, r15
	xor esi, esi
	call rax
.L1306af:
	test rbx, rbx
	je .L1306bb
	or byte ptr [rbx + 552], 32
.L1306bb:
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
	.size set_body_physics_mode, . - set_body_physics_mode
.endif

// Calls a given toggle script function on a body.
.ifndef FROM_C_call_body_toggle_native
	.section .text.call_body_toggle_native,"ax",@progbits
	.globl call_body_toggle_native
	.type call_body_toggle_native,@function
call_body_toggle_native:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovups xmm0, xmmword ptr [rdi]
	mov rax, rsi
	lea rsi, [rbp - 32]
	mov ecx, edx
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rcx
	push 3
	pop rdx
	mov rdi, rax
	call call_native_no_result_buffer
	add rsp, 32
	pop rbp
	ret
	.size call_body_toggle_native, . - call_body_toggle_native
.endif

// Sets protection and clears physics flags of a remote body.
.ifndef FROM_C_set_body_collision_state
	.section .text.set_body_collision_state,"ax",@progbits
	.globl set_body_collision_state
	.type set_body_collision_state,@function
set_body_collision_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	vmovups xmm0, xmmword ptr [rdi]
	mov ebx, esi
	lea rsi, [rbp - 80]
	mov r14, rdi
	mov eax, ebx
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rax
	mov qword ptr [rsi + 24], 1
	and qword ptr [rsi + 32], 0
	push 5
	pop rdx
	mov edi, NATIVE_SET_ENTITY_COLLISION
	call call_native_no_result_buffer
	test ebx, ebx
	je .L1307c5
	cmp byte ptr [r14 + 221], 0
	je .L1307c5
	mov r12, qword ptr [r14 + 16]
	mov edi, GAME_CODE_4113B0
	mov rsi, r12
	call get_entity_component_checked
	mov edi, GAME_575EF0
	mov rsi, r12
	mov r15, rax
	call get_entity_component_checked
	test r15, r15
	je .L130780
	mov r15, qword ptr [r15 + 2128]
	jmp .L130783
.L130780:
	xor r15d, r15d
.L130783:
	test rax, rax
	je .L13078e
	mov r12, qword ptr [rax + 40]
	jmp .L130791
.L13078e:
	xor r12d, r12d
.L130791:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L1307a8
	and qword ptr [r15 + 248], 2295296
.L1307a8:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L1307c5
	cmp r12, r15
	je .L1307c5
	and qword ptr [r12 + 248], 10682368
.L1307c5:
	mov byte ptr [r14 + 222], bl
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size set_body_collision_state, . - set_body_collision_state
.endif

// Tells whether task functions work for this entity.
.ifndef FROM_C_can_task_remote_body
	.section .text.can_task_remote_body,"ax",@progbits
	.globl can_task_remote_body
	.type can_task_remote_body,@function
can_task_remote_body:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	push 6
	pop rdi
	call is_online_feature_enabled
	test eax, eax
	je .L1307fc
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp has_task_component
.L1307fc:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size can_task_remote_body, . - can_task_remote_body
.endif

// Checks task support and counts failures.
.ifndef FROM_C_require_task_support
	.section .text.require_task_support,"ax",@progbits
	.globl require_task_support
	.type require_task_support,@function
require_task_support:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	push 6
	pop rdi
	call is_online_feature_enabled
	test eax, eax
	je .L13082c
	mov rdi, qword ptr [rbx + 16]
	call has_task_component
	test eax, eax
	je .L13082c
	push 1
	pop rax
	jmp .L13083b
.L13082c:
	mov rax, qword ptr [rip + online_player_table]
	inc dword ptr [rax + 12884]
	xor eax, eax
.L13083b:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size require_task_support, . - require_task_support
.endif

// Calls a script function with two fixed values on a body.
.ifndef FROM_C_force_body_motion_state
	.section .text.force_body_motion_state,"ax",@progbits
	.globl force_body_motion_state
	.type force_body_motion_state,@function
force_body_motion_state:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovups xmm0, xmmword ptr [rdi]
	lea rsi, [rbp - 32]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], 2
	mov qword ptr [rsi + 24], 1
	push 4
	pop rdx
	mov edi, NATIVE_HIDE_PED_EQUIPPED_WEAPONS
	call call_native_no_result_buffer
	add rsp, 32
	pop rbp
	ret
	.size force_body_motion_state, . - force_body_motion_state
.endif

// Computes a checksum of a ped's worn items.
.ifndef FROM_C_compute_own_outfit_checksum
	.section .text.compute_own_outfit_checksum,"ax",@progbits
	.globl compute_own_outfit_checksum
	.type compute_own_outfit_checksum,@function
compute_own_outfit_checksum:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rbx, [rbp - 16]
	mov rsi, rbx
	call read_ped_items_to_buffer
	mov edx, eax
	mov rcx, qword ptr [rbx]
	xor esi, esi
	sar edx, 31
	andn edx, edx, eax
	xor eax, eax
	shl rdx, 4
.L130e17:
	cmp rdx, rsi
	je .L130e35
	rorx edi, eax, 27
	xor edi, dword ptr [rcx + rsi]
	rorx eax, dword ptr [rcx + rsi + 4], 19
	add rsi, 16
	xor eax, edi
	jmp .L130e17
.L130e35:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size compute_own_outfit_checksum, . - compute_own_outfit_checksum
.endif

// Reads a ped's worn items into the shared buffer.
.ifndef FROM_C_read_ped_items_to_buffer
	.section .text.read_ped_items_to_buffer,"ax",@progbits
	.globl read_ped_items_to_buffer
	.type read_ped_items_to_buffer,@function
read_ped_items_to_buffer:
	mov rax, qword ptr [rip + worn_item_buffer]
	mov qword ptr [rsi], rax
	mov rsi, rax
	jmp read_worn_items
	.size read_ped_items_to_buffer, . - read_ped_items_to_buffer
.endif

// Reads a smallest-three compressed quaternion from a bit stream.
.ifndef FROM_C_read_packed_quaternion
	.section .text.read_packed_quaternion,"ax",@progbits
	.globl read_packed_quaternion
	.type read_packed_quaternion,@function
read_packed_quaternion:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov r14d, esi
	mov r15, rdi
	push 2
	pop rsi
	call read_stream_bits
	vmovss xmm2, dword ptr [rip + int_23fd10]
	mov ebx, eax
	xor r12d, r12d
	vxorps xmm3, xmm3, xmm3
.L133a84:
	cmp r12d, 4
	je .L133add
	cmp ebx, r12d
	je .L133ad8
	mov rdi, r15
	mov esi, r14d
	vmovaps xmmword ptr [rbp - 64], xmm3
	vmovss dword ptr [rbp - 36], xmm2
	call read_signed_unit_float
	vmovd xmm2, r12d
	vmulss xmm0, xmm0, dword ptr [rip + int_23ff24]
	vmovaps xmm3, xmmword ptr [rbp - 64]
	vpbroadcastd xmm2, xmm2
	vpcmpeqd xmm2, xmm2, xmmword ptr [rip + block_2412c0]
	vbroadcastss xmm1, xmm0
	vblendvps xmm3, xmm3, xmm1, xmm2
	vmovss xmm2, dword ptr [rbp - 36]
	vfnmadd231ss xmm2, xmm0, xmm0
.L133ad8:
	inc r12d
	jmp .L133a84
.L133add:
	vmovss xmm0, dword ptr [rip + int_2403c8]
	vsqrtss xmm1, xmm2, xmm2
	vucomiss xmm2, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vmovss xmm2, dword ptr [rip + int_240764]
	vblendvps xmm0, xmm2, xmm1, xmm0
	vmovd xmm1, ebx
	vbroadcastss xmm0, xmm0
	vpbroadcastd xmm1, xmm1
	vpcmpeqd xmm1, xmm1, xmmword ptr [rip + block_2412c0]
	vblendvps xmm0, xmm3, xmm0, xmm1
	jbe .L133b2b
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L133b2b:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp normalize_vector4
	.size read_packed_quaternion, . - read_packed_quaternion
.endif

// Reads a given number of bits and maps them to a float from -1 to 1.
.ifndef FROM_C_read_signed_unit_float
	.section .text.read_signed_unit_float,"ax",@progbits
	.globl read_signed_unit_float
	.type read_signed_unit_float,@function
read_signed_unit_float:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea eax, [rsi - 1]
	push -1
	pop rcx
	shlx eax, ecx, eax
	not eax
	vcvtsi2ss xmm0, xmm15, eax
	vmovss dword ptr [rbp - 4], xmm0
	call read_stream_bits
	vmovss xmm1, dword ptr [rbp - 4]
	vcvtsi2ss xmm0, xmm15, eax
	vbroadcastss xmm2, dword ptr [rip + int_23ffc8]
	vsubss xmm0, xmm0, xmm1
	vdivss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vblendvps xmm0, xmm1, xmm2, xmm0
	add rsp, 16
	pop rbp
	ret
	.size read_signed_unit_float, . - read_signed_unit_float
.endif

// Reads three packed floats from a bit stream, scaled by the bit width.
.ifndef FROM_C_read_packed_vector3
	.section .text.read_packed_vector3,"ax",@progbits
	.globl read_packed_vector3
	.type read_packed_vector3,@function
read_packed_vector3:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov ebx, esi
	mov r14, rdi
	xor eax, eax
	cmp esi, 14
	setae al
	lea ecx, [rbx - 1]
	push -1
	pop rdx
	shlx ecx, edx, ecx
	lea rdx, [rip + online_players_data_243dd0]
	xor r15d, r15d
	not ecx
	vcvtsi2ss xmm0, xmm15, ecx
	vmulss xmm0, xmm0, dword ptr [rdx + 4*rax]
	vmovss dword ptr [rbp - 28], xmm0
	vxorps xmm0, xmm0, xmm0
.L133bdd:
	cmp r15d, 3
	je .L133c28
	mov rdi, r14
	mov esi, ebx
	vmovaps xmmword ptr [rbp - 48], xmm0
	call read_signed_unit_float
	vmovd xmm1, r15d
	vmulss xmm0, xmm0, dword ptr [rbp - 28]
	vmovaps xmm2, xmmword ptr [rbp - 48]
	inc r15d
	vpbroadcastd xmm1, xmm1
	vpcmpeqd xmm1, xmm1, xmmword ptr [rip + block_2412c0]
	vbroadcastss xmm0, xmm0
	vblendvps xmm2, xmm2, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 48], xmm2
	vmovaps xmm0, xmmword ptr [rbp - 48]
	jmp .L133bdd
.L133c28:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size read_packed_vector3, . - read_packed_vector3
.endif

// Reads the next N bits from a bit stream and advances it.
.ifndef FROM_C_read_stream_bits
	.section .text.read_stream_bits,"ax",@progbits
	.globl read_stream_bits
	.type read_stream_bits,@function
read_stream_bits:
	mov eax, dword ptr [rdi + 8]
	mov r8d, dword ptr [rdi + 12]
	mov edx, eax
	shr r8d, 3
	shr edx, 3
	mov ecx, edx
	add ecx, 4
	cmp ecx, r8d
	jbe .L133c70
	xor ecx, ecx
	xor r9d, r9d
.L133c52:
	cmp rdx, r8
	jae .L133c76
	mov r10, qword ptr [rdi]
	movzx r10d, byte ptr [r10 + rdx]
	inc rdx
	shlx r10d, r10d, r9d
	add r9d, 8
	or ecx, r10d
	jmp .L133c52
.L133c70:
	mov rcx, qword ptr [rdi]
	mov ecx, dword ptr [rcx + rdx]
.L133c76:
	lea edx, [rax + rsi]
	and al, 7
	shrx eax, ecx, eax
	mov dword ptr [rdi + 8], edx
	bzhi eax, eax, esi
	ret
	.size read_stream_bits, . - read_stream_bits
.endif

// Finds the snapshots around a time and blends them into one output pose.
.ifndef FROM_C_interpolate_pose_snapshots
	.section .text.interpolate_pose_snapshots,"ax",@progbits
	.globl interpolate_pose_snapshots
	.type interpolate_pose_snapshots,@function
interpolate_pose_snapshots:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov eax, esi
	mov rbx, rcx
	xor r15d, r15d
	mov rsi, rdi
	xor r14d, r14d
	mov rcx, rax
.L133cab:
	sub rcx, 1
	jb .L133ce5
	mov r8, qword ptr [rsi]
	lea r9, [r8 - 1]
	cmp r9, rdx
	jae .L133cca
	test r14, r14
	je .L133cc7
	cmp r8, qword ptr [r14]
	jbe .L133cca
.L133cc7:
	mov r14, rsi
.L133cca:
	cmp r8, rdx
	jbe .L133cdc
	test r15, r15
	je .L133cd9
	cmp r8, qword ptr [r15]
	jae .L133cdc
.L133cd9:
	mov r15, rsi
.L133cdc:
	add rsi, 3392
	jmp .L133cab
.L133ce5:
	test r14, r14
	je .L133d91
.L133cee:
	xor r12d, r12d
	xor ecx, ecx
.L133cf3:
	test r14, r14
	je .L133d24
	cmp rcx, rax
	jae .L133d24
	mov rsi, qword ptr [rdi]
	test rsi, rsi
	je .L133d18
	cmp rsi, qword ptr [r14]
	jae .L133d18
	test r12, r12
	je .L133d15
	cmp rsi, qword ptr [r12]
	jbe .L133d18
.L133d15:
	mov r12, rdi
.L133d18:
	inc rcx
	add rdi, 3392
	jmp .L133cf3
.L133d24:
	test r14, r14
	setne al
	test r15, r15
	setne cl
	test al, cl
	je .L133d55
	mov rax, qword ptr [r15]
	sub rax, qword ptr [r14]
	cmp rax, 600000
	ja .L133d52
	mov eax, dword ptr [r15 + 8]
	test al, 4
	jne .L133d52
	xor eax, dword ptr [r14 + 8]
	test al, 1
	je .L133d55
.L133d52:
	xor r15d, r15d
.L133d55:
	test r14, r14
	cmove r14, r15
	cmp rbx, r14
	je .L133d6e
	mov ecx, 3392
	mov rdi, rbx
	mov rsi, r14
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
.L133d6e:
	mov rax, qword ptr [r14]
	test r15, r15
	je .L133db6
	cmp r14, r15
	je .L133db6
	mov rcx, rdx
	sub rcx, rax
	js .L133f86
	vcvtsi2ss xmm0, xmm15, rcx
	jmp .L133f9b
.L133d91:
	vxorps xmm0, xmm0, xmm0
	test r15, r15
	je .L133f77
	mov rcx, qword ptr [r15]
	sub rcx, rdx
	cmp rcx, 249999
	jbe .L133cee
	jmp .L133f77
.L133db6:
	mov rcx, rdx
	xor esi, esi
	sub rcx, rax
	cmovae rsi, rcx
	test byte ptr [r14 + 8], 1
	jne .L133e08
	mov ecx, 240000
	cmp rsi, rcx
	cmovb rcx, rsi
	vcvtsi2ss xmm0, xmm15, rcx
	vmulss xmm0, xmm0, dword ptr [rip + int_2408b8]
	vmulss xmm1, xmm0, xmm0
	vdivss xmm1, xmm1, dword ptr [rip + int_24051c]
	vaddss xmm0, xmm0, xmm1
	vmovaps xmm1, xmmword ptr [r14 + 48]
	vbroadcastss xmm0, xmm0
	vfmadd213ps xmm1, xmm0, xmmword ptr [r14 + 16]
	vmovaps xmmword ptr [rbx + 16], xmm1
.L133e08:
	mov ecx, 120000
	cmp rsi, rcx
	cmovb rcx, rsi
	cmp rdx, rax
	seta al
	test r12, r12
	setne dl
	and dl, al
	cmp dl, 1
	jne .L133f3b
	mov rax, qword ptr [r14]
	sub rax, qword ptr [r12]
	lea rdx, [rax - 20000]
	cmp rdx, 100000
	ja .L133f3b
	mov edx, dword ptr [r14 + 8]
	test dl, 4
	jne .L133f3b
	xor edx, dword ptr [r12 + 8]
	test dl, 1
	jne .L133f3b
	vcvtsi2ss xmm0, xmm15, rcx
	vmulss xmm0, xmm0, dword ptr [rip + int_2408b8]
	mov qword ptr [rbp - 64], rsi
	vmulss xmm1, xmm0, xmm0
	vdivss xmm1, xmm1, dword ptr [rip + online_players_int_2409bc]
	vaddss xmm0, xmm0, xmm1
	vcvtsi2ss xmm1, xmm15, rax
	vmulss xmm1, xmm1, dword ptr [rip + int_2408b8]
	vdivss xmm2, xmm0, xmm1
	vmovaps xmm0, xmmword ptr [r12 + 32]
	vmovaps xmm1, xmmword ptr [r14 + 32]
	vmovaps xmmword ptr [rbp - 80], xmm2
	vaddss xmm2, xmm2, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rbp - 96], xmm2
	call slerp_quaternions
	vbroadcastss xmm1, dword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 64]
	mov r13d, 256
	mov r15d, 336
	vmovaps xmmword ptr [rbx + 32], xmm0
	vmovaps xmmword ptr [rbp - 80], xmm1
.L133ed7:
	cmp r13, 331
	je .L133f3b
	cmp byte ptr [r14 + r13], 0
	je .L133f32
	cmp byte ptr [r12 + r13], 0
	je .L133f32
	vmovaps xmm0, xmmword ptr [r12 + r15]
	vmovaps xmm1, xmmword ptr [r14 + r15]
	vmovss xmm2, dword ptr [rbp - 96]
	call slerp_quaternions
	vmovaps xmmword ptr [rbx + r15], xmm0
	mov rsi, qword ptr [rbp - 64]
	vmovaps xmm0, xmmword ptr [r14 + r15 + 1200]
	vsubps xmm1, xmm0, xmmword ptr [r12 + r15 + 1200]
	vfmadd132ps xmm1, xmm0, xmmword ptr [rbp - 80]
	vmovaps xmmword ptr [rbx + r15 + 1200], xmm1
.L133f32:
	inc r13
	add r15, 16
	jmp .L133ed7
.L133f3b:
	cmp rsi, 400001
	jae .L133f4e
	vmovss xmm0, dword ptr [rip + int_23fd10]
	jmp .L133f77
.L133f4e:
	vxorps xmm0, xmm0, xmm0
	cmp rsi, 699999
	ja .L133f77
	add rsi, -400000
	vcvtsi2ss xmm0, xmm15, rsi
	vdivss xmm0, xmm0, dword ptr [rip + online_players_int_24041c]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
.L133f77:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L133f86:
	mov rsi, rcx
	and ecx, 1
	shr rsi
	or rcx, rsi
	vcvtsi2ss xmm0, xmm15, rcx
	vaddss xmm0, xmm0, xmm0
.L133f9b:
	mov rcx, qword ptr [r15]
	sub rcx, rax
	js .L133faa
	vcvtsi2ss xmm1, xmm15, rcx
	jmp .L133fbf
.L133faa:
	mov rax, rcx
	and ecx, 1
	shr rax
	or rcx, rax
	vcvtsi2ss xmm1, xmm15, rcx
	vaddss xmm1, xmm1, xmm1
.L133fbf:
	mov qword ptr [rbx], rdx
	vdivss xmm2, xmm0, xmm1
	vmovaps xmm0, xmmword ptr [r14 + 16]
	vmovaps xmm1, xmmword ptr [r15 + 16]
	vsubps xmm1, xmm1, xmm0
	vbroadcastss xmm3, xmm2
	vmovaps xmmword ptr [rbp - 64], xmm2
	vmovaps xmmword ptr [rbp - 96], xmm3
	vfmadd213ps xmm1, xmm3, xmm0
	vmovaps xmmword ptr [rbx + 16], xmm1
	vmovaps xmm0, xmmword ptr [r14 + 48]
	vmovaps xmm1, xmmword ptr [r15 + 48]
	vsubps xmm1, xmm1, xmm0
	vfmadd213ps xmm1, xmm3, xmm0
	vmovaps xmmword ptr [rbx + 48], xmm1
	vmovaps xmm0, xmmword ptr [r14 + 32]
	vmovaps xmm1, xmmword ptr [r15 + 32]
	call slerp_quaternions
	vmovaps xmmword ptr [rbx + 32], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	lea rdx, [rbx + 96]
	mov rdi, r14
	mov rsi, r15
	call blend_two_pose_snapshots
	mov r12d, 256
	mov r13d, 336
.L13403f:
	cmp r12, 331
	je .L1340a3
	cmp byte ptr [r14 + r12], 0
	je .L13409a
	cmp byte ptr [r15 + r12], 0
	je .L13409a
	vmovaps xmm0, xmmword ptr [r14 + r13]
	vmovaps xmm1, xmmword ptr [r15 + r13]
	vmovaps xmm2, xmmword ptr [rbp - 64]
	call slerp_quaternions
	vmovaps xmmword ptr [rbx + r13], xmm0
	vmovaps xmm0, xmmword ptr [r14 + r13 + 1200]
	vmovaps xmm1, xmmword ptr [r15 + r13 + 1200]
	vsubps xmm1, xmm1, xmm0
	vfmadd132ps xmm1, xmm0, xmmword ptr [rbp - 96]
	vmovaps xmmword ptr [rbx + r13 + 1200], xmm1
.L13409a:
	inc r12
	add r13, 16
	jmp .L13403f
.L1340a3:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	xor eax, eax
.L1340ad:
	movzx ecx, word ptr [r14 + 2736]
	cmp cx, word ptr [r15 + 2736]
	jne .L133f77
	movzx edx, word ptr [r14 + 2738]
	cmp dx, word ptr [r15 + 2738]
	jne .L133f77
	cmp rax, rcx
	jae .L133f77
	mov cl, byte ptr [r15 + rax + 2740]
	or cl, byte ptr [r14 + rax + 2740]
	je .L134123
	mov byte ptr [rbx + rax + 2740], 1
	vmovss xmm1, dword ptr [r14 + 4*rax + 2868]
	vmovss xmm2, dword ptr [r15 + 4*rax + 2868]
	vsubss xmm2, xmm2, xmm1
	vfmadd132ss xmm2, xmm1, dword ptr [rbp - 64]
	vmovss dword ptr [rbx + 4*rax + 2868], xmm2
.L134123:
	inc rax
	jmp .L1340ad
	.size interpolate_pose_snapshots, . - interpolate_pose_snapshots
.endif

// Linearly blends weights, angles and position of two compatible pose snapshots.
.ifndef FROM_C_blend_two_pose_snapshots
	.section .text.blend_two_pose_snapshots,"ax",@progbits
	.globl blend_two_pose_snapshots
	.type blend_two_pose_snapshots,@function
blend_two_pose_snapshots:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rdi + 8]
	and eax, dword ptr [rsi + 8]
	vmovaps xmmword ptr [rbp - 64], xmm0
	test al, 16
	je .L134264
	movzx r12d, byte ptr [rdi + 96]
	mov r14, rsi
	mov r15, rdi
	cmp r12b, byte ptr [rsi + 96]
	jne .L134264
	mov rbx, rdx
	xor eax, eax
.L134166:
	cmp rax, 7
	je .L13418f
	vmovss xmm0, dword ptr [r15 + 4*rax + 100]
	vmovss xmm1, dword ptr [r14 + 4*rax + 100]
	vsubss xmm1, xmm1, xmm0
	vfmadd132ss xmm1, xmm0, dword ptr [rbp - 64]
	vmovss dword ptr [rbx + 4*rax + 4], xmm1
	inc rax
	jmp .L134166
.L13418f:
	xor r13d, r13d
.L134192:
	cmp r12, r13
	je .L1341fa
	vmovss xmm0, dword ptr [r15 + 4*r13 + 128]
	vmovss xmm1, dword ptr [r14 + 4*r13 + 128]
	vsubss xmm1, xmm1, xmm0
	vfmadd132ss xmm1, xmm0, dword ptr [rbp - 64]
	vmovss dword ptr [rbx + 4*r13 + 32], xmm1
	vmovss xmm1, dword ptr [r15 + 4*r13 + 168]
	vmovss xmm0, dword ptr [r14 + 4*r13 + 168]
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 44], xmm1
	call wrap_angle_delta
	vmovss xmm1, dword ptr [rbp - 44]
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 64]
	call wrap_angle_delta
	vmovss dword ptr [rbx + 4*r13 + 72], xmm0
	inc r13
	jmp .L134192
.L1341fa:
	mov al, byte ptr [r15 + 97]
	and al, byte ptr [r14 + 97]
	test al, 8
	je .L134264
	movzx eax, word ptr [r15 + 208]
	cmp ax, word ptr [r14 + 208]
	jne .L134264
	vmovaps xmm0, xmmword ptr [r15 + 224]
	vmovaps xmm3, xmmword ptr [r14 + 224]
	vmovaps xmm2, xmmword ptr [rbp - 64]
	vsubps xmm3, xmm3, xmm0
	vbroadcastss xmm1, xmm2
	vfmadd213ps xmm3, xmm1, xmm0
	vmovaps xmmword ptr [rbx + 128], xmm3
	vmovaps xmm0, xmmword ptr [r15 + 240]
	vmovaps xmm1, xmmword ptr [r14 + 240]
	call slerp_quaternions
	vmovaps xmmword ptr [rbx + 144], xmm0
.L134264:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size blend_two_pose_snapshots, . - blend_two_pose_snapshots
.endif

// Converts a float to a rounded fixed-point integer scaled by 16384.
.ifndef FROM_C_quantize_float_14_bits
	.section .text.quantize_float_14_bits,"ax",@progbits
	.globl quantize_float_14_bits
	.type quantize_float_14_bits,@function
quantize_float_14_bits:
	vbroadcastss xmm2, dword ptr [rip + int_24022c]
	vbroadcastss xmm3, dword ptr [rip + int_240138]
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm1, xmm0, xmm1
	vblendvps xmm1, xmm3, xmm2, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xcd,0xc1,0x10,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x1c,0xc4,0x10,0x00
.endif
	vcvttss2si eax, xmm1
	ret
	.size quantize_float_14_bits, . - quantize_float_14_bits
.endif

// Checks an object's latest entry number against a stored one and updates it.
.ifndef FROM_C_is_sequence_newer
	.section .text.is_sequence_newer,"ax",@progbits
	.globl is_sequence_newer
	.type is_sequence_newer,@function
is_sequence_newer:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	test rdi, rdi
	je .L1346e1
	mov esi, dword ptr [rdi + 5140]
	test esi, esi
	je .L1346e1
	dec esi
	call get_vehicle_part_definition
	mov ecx, dword ptr [rbx]
	test rax, rax
	je .L1346e3
	mov edx, dword ptr [rax + 96]
	xor eax, eax
	cmp edx, ecx
	cmova ecx, edx
	seta al
	jmp .L1346e5
.L1346e1:
	mov ecx, dword ptr [rbx]
.L1346e3:
	xor eax, eax
.L1346e5:
	mov dword ptr [rbx], ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_sequence_newer, . - is_sequence_newer
.endif

// Packs four floats of a rotation into four 16-bit values.
.ifndef FROM_C_pack_quaternion_int16
	.section .text.pack_quaternion_int16,"ax",@progbits
	.globl pack_quaternion_int16
	.type pack_quaternion_int16,@function
pack_quaternion_int16:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	vmovss xmm0, dword ptr [rdi + 12]
	vbroadcastss xmm3, dword ptr [rip + int_23fc54]
	vbroadcastss xmm2, dword ptr [rip + int_23ff0c]
	vxorps xmm1, xmm1, xmm1
	mov rbx, rsi
	mov r14, rdi
	xor r15d, r15d
	vcmpltss xmm0, xmm0, xmm1
	vblendvps xmm0, xmm2, xmm3, xmm0
	vmovaps xmmword ptr [rbp - 48], xmm0
.L134ea6:
	cmp r15, 4
	je .L134ec6
	vmovaps xmm0, xmmword ptr [rbp - 48]
	vmulss xmm0, xmm0, dword ptr [r14 + 4*r15]
	call clamp_float_to_int16
	mov word ptr [rbx + 2*r15], ax
	inc r15
	jmp .L134ea6
.L134ec6:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size pack_quaternion_int16, . - pack_quaternion_int16
.endif

// Checks whether a player slot was stamped less than 1500 ms ago.
.ifndef FROM_C_was_player_recently_active
	.section .text.was_player_recently_active,"ax",@progbits
	.globl was_player_recently_active
	.type was_player_recently_active,@function
was_player_recently_active:
	mov rcx, qword ptr [rip + online_session_data]
	xor eax, eax
	test rcx, rcx
	je .L13558c
	mov edx, 5156
.L13554e:
	cmp rdx, 89636
	je .L13558c
	cmp byte ptr [rcx + rdx - 2612], dil
	jne .L135568
	cmp dword ptr [rcx + rdx - 4], 0
	jne .L135571
.L135568:
	add rdx, 2640
	jmp .L13554e
.L135571:
	mov rax, qword ptr [rip + world_copy_table]
	mov esi, dword ptr [rax + 376748]
	sub esi, dword ptr [rcx + rdx]
	xor eax, eax
	cmp esi, 1500
	setb al
.L13558c:
	ret
	.size was_player_recently_active, . - was_player_recently_active
.endif

// Checks that the current handle is still listed in the shared slot table.
.ifndef FROM_C_is_own_handle_registered
	.section .text.is_own_handle_registered,"ax",@progbits
	.globl is_own_handle_registered
	.type is_own_handle_registered,@function
is_own_handle_registered:
	push rbp
	mov rbp, rsp
	call get_vehicle_pool_handle
	test eax, eax
	je .L135650
	mov rdx, qword ptr [rip + synced_vehicle_table]
	mov esi, eax
	mov ecx, eax
	xor eax, eax
	and esi, 1023
	cmp dword ptr [rdx + 4*rsi + 247204], ecx
	sete al
	jmp .L135652
.L135650:
	xor eax, eax
.L135652:
	pop rbp
	ret
	.size is_own_handle_registered, . - is_own_handle_registered
.endif

// Finds the sync record of an entity and returns its key and 16-byte id.
.ifndef FROM_C_find_entity_network_key
	.section .text.find_entity_network_key,"ax",@progbits
	.globl find_entity_network_key
	.type find_entity_network_key,@function
find_entity_network_key:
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
	call find_car_copy_of_player
	mov edi, r14d
	xor esi, esi
	mov r15, rax
	call get_player_vehicle_slot
	mov r14, rax
	test r15, r15
	je .L135d41
	cmp byte ptr [r15 + 97], 0
	jne .L135d8d
	mov rdi, r15
	call is_remote_entity_still_ours
	test eax, eax
	je .L135d41
	cmp qword ptr [r15 + 32], 0
	jne .L135d2d
	cmp byte ptr [r15 + 75], 0
	je .L135d41
.L135d2d:
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [rbx], rax
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [rbx + 8], rax
	mov r15, qword ptr [r15]
	jmp .L135d90
.L135d41:
	test r14, r14
	je .L135d8d
	mov r12d, 6400
	xor r15d, r15d
	xor r13d, r13d
.L135d52:
	mov rax, qword ptr [r14 + 24]
	test rax, rax
	je .L135d90
	cmp r13, 31
	ja .L135d90
	mov rdi, qword ptr [rip + synced_vehicle_table]
	cmp byte ptr [rdi + r12 + 72], 0
	je .L135d81
	add rdi, r12
	cmp qword ptr [rdi], rax
	jne .L135d81
	call is_remote_entity_still_ours
	test eax, eax
	jne .L135da2
.L135d81:
	inc r13
	add r12, 200
	jmp .L135d52
.L135d8d:
	xor r15d, r15d
.L135d90:
	mov rax, r15
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L135da2:
	mov rax, qword ptr [rip + synced_vehicle_table]
	mov rcx, qword ptr [rax + r12 + 8]
	mov qword ptr [rbx], rcx
	mov rcx, qword ptr [rax + r12 + 16]
	mov qword ptr [rbx + 8], rcx
	mov r15, qword ptr [rax + r12]
	jmp .L135d90
	.size find_entity_network_key, . - find_entity_network_key
.endif

// Returns the object held in a ped or vehicle slot of the shared tables.
.ifndef FROM_C_get_network_slot_object
	.section .text.get_network_slot_object,"ax",@progbits
	.globl get_network_slot_object
	.type get_network_slot_object,@function
get_network_slot_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor eax, eax
	cmp edi, 208
	setge al
	mov dword ptr [rdx], eax
	mov rbx, qword ptr [rip + world_copy_table]
	test rbx, rbx
	je .L136bdc
	cmp edi, 207
	jle .L136b9e
	mov eax, edi
	imul r14, rax, 304
	movzx r15d, word ptr [rbx + r14 + 45196]
	mov word ptr [rsi], r15w
	movzx edi, byte ptr [rbx + r14 + 45198]
	call is_state_one_or_two
	cmp r15w, 61440
	setb cl
	and cl, al
	cmp cl, 1
	jne .L136bdc
	lea rbx, [rbx + r14 + 44928]
	mov rdi, rbx
	call is_remote_entity_still_ours
	test eax, eax
	je .L136bdc
	mov rax, qword ptr [rbx]
	jmp .L136bde
.L136b9e:
	movsxd rax, edi
	imul r14, rax, 520
	movzx eax, word ptr [rbx + r14 + 368]
	mov word ptr [rsi], ax
	cmp byte ptr [rbx + r14 + 370], 1
	jne .L136bdc
	add rbx, r14
	mov rdi, rbx
	call is_synced_ped_alive_local
	test eax, eax
	je .L136bdc
	mov rax, qword ptr [rip + world_copy_table]
	mov rax, qword ptr [rax + r14 + 16]
	jmp .L136bde
.L136bdc:
	xor eax, eax
.L136bde:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_network_slot_object, . - get_network_slot_object
.endif

// Checks a per-player ready byte for the owner of an id.
.ifndef FROM_C_is_player_slot_ready
	.section .text.is_player_slot_ready,"ax",@progbits
	.globl is_player_slot_ready
	.type is_player_slot_ready,@function
is_player_slot_ready:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test edi, edi
	jne .L138759
	cmp si, 61440
	jb .L138746
	shr esi, 2
	mov edi, esi
	jmp .L138754
.L138746:
	mov rax, qword ptr [rip + online_receive_state]
	mov dil, byte ptr [rax + 615829]
.L138754:
	test dil, dil
	je .L13877e
.L138759:
	movzx ebx, dil
	mov edi, ebx
	call is_player_link_ready
	test eax, eax
	je .L13877e
	mov rcx, qword ptr [rip + online_receive_state]
	xor eax, eax
	cmp byte ptr [rcx + rbx + 615864], 0
	setne al
	jmp .L138780
.L13877e:
	xor eax, eax
.L138780:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_player_slot_ready, . - is_player_slot_ready
.endif

// Records a ped's movement, task, aim and vehicle state for sending.
.ifndef FROM_C_capture_ped_motion_state
	.section .text.capture_ped_motion_state,"ax",@progbits
	.globl capture_ped_motion_state
	.type capture_ped_motion_state,@function
capture_ped_motion_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov rbx, rdi
	mov rdi, rsi
	mov r14, rsi
	call get_ped_motion_component_13bc89
	and dword ptr [rbp - 56], 0
	vxorps xmm0, xmm0, xmm0
	xor r12d, r12d
	vmovups ymmword ptr [rbx + 128], ymm0
	vmovups ymmword ptr [rbx + 96], ymm0
	vmovups ymmword ptr [rbx + 64], ymm0
	vmovups ymmword ptr [rbx + 32], ymm0
	vmovups ymmword ptr [rbx], ymm0
	test rax, rax
	je .L13a0fa
	lea rdx, [rbx + 4]
	mov rdi, rax
	mov esi, 1960173713
	mov r15, rax
	vzeroupper
	call read_motion_parameter
	test eax, eax
	je .L13a0fa
	lea rdx, [rbx + 8]
	mov rdi, r15
	mov esi, 3925955036
	call read_motion_parameter
	test eax, eax
	je .L13a0fa
	lea rdx, [rbx + 12]
	mov rdi, r15
	mov esi, 243491644
	call read_motion_parameter
	test eax, eax
	je .L13a0fa
	lea r12, [rbp - 56]
	mov rdi, r15
	mov esi, 673079717
	mov rdx, r12
	call read_motion_parameter
	mov rdi, r14
	call get_ped_component_flag
	vmovss xmm0, dword ptr [r12]
	xor ecx, ecx
	mov rdi, r14
	mov qword ptr [rbp - 48], r14
	vucomiss xmm0, dword ptr [rip + int_240138]
	seta cl
	lea eax, [rax + 2*rcx]
	mov byte ptr [rbx + 1], al
	call is_ped_motion_state_kind
	xor eax, 1
	lea r14, [rip + online_players_data_272ee0]
	imul rax, rax, 12
	add r14, rax
	push 20
	pop r13
.L139f81:
	cmp r13, 32
	je .L139fbf
	mov esi, dword ptr [r14 + r13 - 20]
	test esi, esi
	je .L139fbf
	lea r12, [rbx + r13]
	mov rdi, r15
	mov rdx, r12
	call read_motion_parameter
	test eax, eax
	je .L139fb9
	vmovss xmm0, dword ptr [r12]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L139fb5
	jnp .L139fb9
.L139fb5:
	or byte ptr [rbx + 1], 4
.L139fb9:
	add r13, 4
	jmp .L139f81
.L139fbf:
	mov r14, qword ptr [rbp - 48]
	lea rsi, [rbp - 60]
	mov rdi, r14
	call get_ped_weapon_object
	test rax, rax
	je .L13a005
	lea rdi, [rax + 112]
	mov r15, rax
	call sanitize_float
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jbe .L13a005
	add r15, 52
	vmovss dword ptr [rbp - 52], xmm0
	mov rdi, r15
	call sanitize_float
	vdivss xmm0, xmm0, dword ptr [rbp - 52]
	vmovss dword ptr [rbx + 16], xmm0
.L13a005:
	push 1
	pop rax
	vxorps xmm0, xmm0, xmm0
.L13a00c:
	cmp rax, 8
	je .L13a02e
	vmovss xmm1, dword ptr [rbx + 4*rax]
	vsubss xmm2, xmm1, xmm1
	vcmpeqss xmm2, xmm2, xmm0
	vandps xmm1, xmm2, xmm1
	vmovss dword ptr [rbx + 4*rax], xmm1
	inc rax
	jmp .L13a00c
.L13a02e:
	lea rsi, [rbp - 144]
	mov rdi, r14
	call copy_ped_task_list
	movzx r13d, al
	xor r14d, r14d
	mov byte ptr [rbx], al
.L13a046:
	cmp r13, r14
	je .L13a09a
	mov r15, qword ptr [rbp + 8*r14 - 144]
	mov r12, qword ptr [r15 + 4488]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L13a074
	add r12, 20
	mov rdi, r12
	call sanitize_float
	jmp .L13a078
.L13a074:
	vxorps xmm0, xmm0, xmm0
.L13a078:
	add r15, 4736
	vmovss dword ptr [rbx + 4*r14 + 32], xmm0
	mov rdi, r15
	call sanitize_float
	vmovss dword ptr [rbx + 4*r14 + 72], xmm0
	inc r14
	jmp .L13a046
.L13a09a:
	cmp word ptr [rip + data_2e6348], 0
	je .L13a0b2
	mov r14, qword ptr [rbp - 48]
	mov rdi, r14
	call get_carried_or_linked_ped
	jmp .L13a0b8
.L13a0b2:
	mov r14, qword ptr [rbp - 48]
	xor eax, eax
.L13a0b8:
	push 1
	pop r12
	test rax, rax
	je .L13a0fa
	cmp rax, qword ptr [rip + remote_driven_vehicle_state]
	jne .L13a0fa
	add r14, 64
	add rax, 64
	lea rdx, [rbx + 144]
	lea rcx, [rbx + 128]
	mov rdi, r14
	mov rsi, rax
	call compute_motion_rotation_delta
	movzx eax, word ptr [rip + data_2e6348]
	mov word ptr [rbx + 112], ax
	or byte ptr [rbx + 1], 8
.L13a0fa:
	mov eax, r12d
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size capture_ped_motion_state, . - capture_ped_motion_state
.endif

// Drives a remote player's ped: position, movement, carrying and car seat.
.ifndef FROM_C_apply_remote_player_body
	.section .text.apply_remote_player_body,"ax",@progbits
	.globl apply_remote_player_body
	.type apply_remote_player_body,@function
apply_remote_player_body:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1048
	mov r15, rdx
	lea rax, [rip + aBodyCarry]
	mov qword ptr [rbp - 128], r8
	mov qword ptr [rbp - 288], rcx
	mov qword ptr [rbp - 64], rdi
	mov ebx, esi
	mov qword ptr [rip + online_current_step_name], rax
	push 1
	pop r12
	mov edi, esi
	mov esi, r12d
	call find_remote_body_slot
	movzx r13d, bl
	test rax, rax
	je .L13aa57
	mov edi, r13d
	mov r14, rax
	call get_player_pose_time
	mov rbx, rax
	call get_session_time_us
	sub rax, rbx
	mov ebx, 0
	mov qword ptr [rbp - 144], 0
	cmovae rbx, rax
	cmp qword ptr [r14], r15
	jne .L13a1a9
	mov eax, dword ptr [r14 + 132]
	add eax, 3
	cmp eax, dword ptr [rip + online_update_counter]
	seta al
	mov qword ptr [rbp - 144], rax
.L13a1a9:
	mov rdi, r15
	mov qword ptr [rbp - 88], r14
	call is_vehicle_recently_hit
	mov dword ptr [rbp - 80], eax
	mov rax, qword ptr [rip + online_hit_table]
	mov rcx, qword ptr [rip + synced_vehicle_table]
	mov r14d, 300000
	vxorps xmm0, xmm0, xmm0
	cmp rbx, r14
	cmovb r14, rbx
	test rax, rax
	setne dl
	test rcx, rcx
	setne sil
	test r15, r15
	je .L13a21c
	and dl, sil
	je .L13a21c
	xor edx, edx
.L13a1f0:
	cmp rdx, 32
	je .L13a20d
	cmp byte ptr [rcx + 72], 0
	je .L13a201
	cmp qword ptr [rcx], r15
	je .L13a213
.L13a201:
	inc rdx
	add rcx, 200
	jmp .L13a1f0
.L13a20d:
	vxorps xmm0, xmm0, xmm0
	jmp .L13a21c
.L13a213:
	vmovss xmm0, dword ptr [rax + 4*rdx + 8384]
.L13a21c:
	mov rdi, r15
	vmovss dword ptr [rbp - 176], xmm0
	call is_automobile_entity
	mov qword ptr [rbp - 112], r13
	test eax, eax
	je .L13a35c
	cmp byte ptr [rbp - 144], 0
	je .L13a24f
	mov rax, qword ptr [rbp - 88]
	mov rax, qword ptr [rax + 16]
	mov qword ptr [rbp - 104], rax
	jmp .L13a257
.L13a24f:
	mov qword ptr [rbp - 104], 0
.L13a257:
	mov edi, r13d
	call get_current_player_buffer
	test rax, rax
	je .L13a35c
	test byte ptr [rax + 4248], 33
	mov rbx, rax
	je .L13a35c
	lea rdi, [rbx + 8]
	call try_lock_spinlock
	test eax, eax
	je .L13a35c
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rbp - 176]
	vxorps xmm1, xmm1, xmm1
	lea r8, [rbp - 384]
	lea r9, [rbp - 368]
	lea rdx, [rbp - 416]
	vminss xmm0, xmm0, xmm2
	vcmpltss xmm1, xmm2, xmm1
	vandnps xmm0, xmm1, xmm0
	vcvtsi2ss xmm1, xmm15, r14
	mov r14, rbx
	add r14, 7632
	mov rdi, r14
	vmulss xmm0, xmm0, xmm1
	vcvttss2si rax, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + int_240254]
	mov rcx, rax
	sar rcx, 63
	vcvttss2si r13, xmm0
	and r13, rcx
	lea rcx, [rbp - 400]
	or r13, rax
	add r13, qword ptr [rbx + 34784]
	mov rsi, r13
	call sample_remote_player_motion
	test eax, eax
	je .L13a5c6
	mov rsi, qword ptr [rbp - 104]
	test rsi, rsi
	je .L13a347
	lea rdx, [rbp - 352]
	lea rcx, [rbp - 336]
	lea r9, [rbp - 496]
	lea r8, [rbp - 512]
	mov rdi, r14
	call sample_remote_player_motion
	test eax, eax
	jne .L13a5c9
.L13a347:
	vmovups ymm0, ymmword ptr [rbp - 416]
	vmovups ymmword ptr [rbp - 352], ymm0
	jmp .L13a5c9
.L13a35c:
	xor r13d, r13d
	mov dword ptr [rbp - 104], eax
.L13a362:
	mov ebx, dword ptr [rbp - 80]
	lea r14, [r15 + 64]
	mov rdi, r14
	call get_entity_position
	mov rdi, r14
	vmovaps xmmword ptr [rbp - 80], xmm0
	call get_entity_rotation_quaternion
	mov r14, qword ptr [rbp - 88]
	test ebx, ebx
	je .L13a401
	mov rdi, r15
	mov qword ptr [r14], r15
	vmovaps xmmword ptr [rbp - 176], xmm0
	call get_entity_sync_value
	mov dword ptr [r14 + 8], eax
	mov qword ptr [r14 + 16], r13
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm1, xmmword ptr [rbp - 176]
	mov eax, dword ptr [rip + online_update_counter]
	mov dword ptr [r14 + 132], eax
	mov rax, qword ptr [rbp - 64]
	vmovaps xmmword ptr [r14 + 32], xmm0
	vmovaps xmmword ptr [r14 + 48], xmm1
	mov eax, dword ptr [rax + 8]
	cmp eax, 1
	adc eax, 0
	mov dword ptr [r14 + 136], eax
	test r13, r13
	je .L13a49e
	add r14, 144
	lea rsi, [rbp - 928]
	mov ecx, 160
	mov rdi, r14
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	jmp .L13a49e
.L13a401:
	test r13, r13
	je .L13a48b
	vmovaps xmmword ptr [rbp - 176], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 384]
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 208], xmm0
	call dot_product_4d
	vsqrtss xmm0, xmm0, xmm0
	mov rax, qword ptr [rbp - 128]
	vmovaps xmm2, xmmword ptr [rbp - 416]
	vmovss xmm1, dword ptr [rax]
	vmovaps xmmword ptr [rbp - 128], xmm2
	vmovss dword ptr [rbp - 92], xmm0
	vmovsd xmm0, qword ptr [rax + 4]
	vshufps xmm0, xmm1, xmm0, 76
	vshufps xmm0, xmm0, xmm0, 120
	vsubps xmm0, xmm2, xmm0
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_240138]
	vmovss xmm2, dword ptr [rbp - 92]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0x9d,0x58,0x10,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0x94,0x59,0x10,0x00
.endif
	vmulss xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L13a4a7
	and qword ptr [r14], 0
	jmp .L13a49b
.L13a48b:
	mov eax, dword ptr [rip + online_update_counter]
	add eax, -3
	mov dword ptr [r14 + 132], eax
.L13a49b:
	xor r12d, r12d
.L13a49e:
	mov r13, qword ptr [rbp - 112]
	jmp .L13aa5a
.L13a4a7:
	cmp byte ptr [rbp - 144], 0
	je .L13a552
	mov rdi, r15
	call is_vehicle_with_physics
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 148], xmm0
	test eax, eax
	je .L13a535
	lea rdi, [rbp - 512]
	lea rsi, [rbp - 1008]
	call get_camera_ray
	test eax, eax
	je .L13a535
	vmovaps xmm0, xmmword ptr [rbp - 512]
	vcvtsd2ss xmm1, xmm15, qword ptr [rbp - 496]
	vcvtpd2ps xmm0, ymm0
	vinsertps xmm0, xmm0, xmm1, 40
	vsubps xmm0, xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm1, xmm0
	vzeroupper
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_240688]
	vmovss dword ptr [rbp - 148], xmm0
	jbe .L13a535
	mov eax, dword ptr [rip + online_update_counter]
	mov rcx, qword ptr [rbp - 112]
	add ecx, eax
	test cl, 1
	jne .L13b290
.L13a535:
	mov rax, r13
	sub rax, qword ptr [r14 + 16]
	jbe .L13a607
	js .L13a61d
	vcvtsi2ss xmm0, xmm15, rax
	jmp .L13a632
.L13a552:
	mov rax, qword ptr [rbp - 64]
	mov rdi, r15
	mov eax, dword ptr [rax + 16]
	mov qword ptr [r14], r15
	vcvtsi2ss xmm0, xmm15, rax
	vmulss xmm0, xmm0, dword ptr [rip + int_240a60]
	vmovss dword ptr [rbp - 44], xmm0
	call get_entity_sync_value
	vmovaps xmm0, xmmword ptr [rbp - 80]
	mov dword ptr [r14 + 8], eax
	vmovaps xmmword ptr [r14 + 32], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vmovaps xmmword ptr [r14 + 48], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 128]
	vmovaps xmmword ptr [rbp - 352], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 400]
	vmovaps xmmword ptr [rbp - 336], xmm0
	and dword ptr [r14 + 136], 0
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 148], xmm0
	jmp .L13a63f
.L13a5c6:
	xor r13d, r13d
.L13a5c9:
	mov rsi, qword ptr [rbx + 34784]
	lea rdx, [rbp - 928]
	mov rdi, r14
	mov r14, rdx
	vzeroupper
	call sample_player_pose_at
	mov cl, byte ptr [r14 + 1]
	or cl, -128
	test eax, eax
	movzx ecx, cl
	cmove ecx, eax
	mov dword ptr [rbp - 104], ecx
	mov byte ptr [r14 + 1], cl
	mov dword ptr [rbx + 8], 0
	jmp .L13a362
.L13a607:
	mov rax, qword ptr [rbp - 64]
	mov eax, dword ptr [rax + 16]
	vcvtsi2ss xmm0, xmm15, rax
	vmulss xmm0, xmm0, dword ptr [rip + int_240a60]
	jmp .L13a63a
.L13a61d:
	mov rcx, rax
	and eax, 1
	shr rcx
	or rax, rcx
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm0, xmm0, xmm0
.L13a632:
	vmulss xmm0, xmm0, dword ptr [rip + int_2408b8]
.L13a63a:
	vmovss dword ptr [rbp - 44], xmm0
.L13a63f:
	vmovaps xmm0, xmmword ptr [rbp - 208]
	mov qword ptr [r14 + 16], r13
	mov rdi, r14
	lea rsi, [rbp - 928]
	mov ecx, 160
	mov eax, dword ptr [rip + online_update_counter]
	add rdi, 144
	mov dword ptr [r14 + 132], eax
	vmovaps xmmword ptr [r14 + 64], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 368]
	vmovaps xmmword ptr [r14 + 80], xmm0
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	vmovaps xmmword ptr [rbp - 544], xmm0
	mov eax, dword ptr [r14 + 136]
	test eax, eax
	je .L13a6b9
	mov rcx, qword ptr [rbp - 64]
	mov ecx, dword ptr [rcx + 8]
	sub ecx, eax
	xor eax, eax
	cmp ecx, 600
	lea rcx, [rip + online_players_data_243000]
	setb al
	vmovss xmm0, dword ptr [rcx + 4*rax]
	jmp .L13a6c1
.L13a6b9:
	vmovss xmm0, dword ptr [rip + int_240a70]
.L13a6c1:
	vmovaps xmm1, xmmword ptr [r14 + 32]
	vmovss dword ptr [rbp - 192], xmm0
	vaddss xmm0, xmm0, dword ptr [rbp - 44]
	mov r13, qword ptr [rbp - 112]
	vsubps xmm1, xmm1, xmmword ptr [rbp - 352]
	vmovss dword ptr [rbp - 228], xmm0
	vmovaps xmm0, xmmword ptr [r14 + 48]
	vmovaps xmmword ptr [rbp - 208], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 336]
	vmulps xmm1, xmm1, xmmword ptr [rip + block_240d20]
	call multiply_quaternions
	vmovaps xmmword ptr [rbp - 528], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 208]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_240458]
	vmovaps xmm0, xmmword ptr [rip + block_2414b0]
	vmovaps xmm1, xmm0
	ja .L13a742
	vmovaps xmm1, xmmword ptr [rbp - 528]
.L13a742:
	vmovss xmm2, dword ptr [rbp - 192]
	vxorps xmm3, xmm3, xmm3
	vdivss xmm2, xmm2, dword ptr [rbp - 228]
	ja .L13a760
	vmovaps xmm3, xmmword ptr [rbp - 208]
.L13a760:
	vbroadcastss xmm4, xmm2
	vfmadd213ps xmm4, xmm3, xmmword ptr [rbp - 128]
	vmovaps xmmword ptr [rbp - 128], xmm4
	call slerp_quaternions
	vmovaps xmm1, xmmword ptr [rbp - 400]
	call multiply_quaternions
	call normalize_vector4
	vmovss xmm1, dword ptr [rip + int_240864]
	vmovaps xmmword ptr [rbp - 208], xmm0
	vucomiss xmm1, dword ptr [rbp - 92]
	jbe .L13a7cc
	vmovaps xmm0, xmmword ptr [rbp - 544]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_240044]
	vucomiss xmm1, xmm0
	jbe .L13a7cc
	vxorps xmm0, xmm0, xmm0
	mov r12b, 1
	vmovups ymmword ptr [r14 + 64], ymm0
	jmp .L13a7cf
.L13a7cc:
	xor r12d, r12d
.L13a7cf:
	vmovaps xmm0, xmmword ptr [rbp - 128]
	mov rax, qword ptr [rbp - 64]
	vmovaps xmmword ptr [r14 + 32], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 208]
	vmovaps xmmword ptr [r14 + 48], xmm0
	vmovss xmm0, dword ptr [rip + int_240a74]
	mov rbx, qword ptr [rax + 112]
	test rbx, rbx
	je .L13a817
	cmp rbx, r15
	je .L13a817
	lea rdi, [rbx + 64]
	vzeroupper
	call get_entity_position
	vmovaps xmm1, xmmword ptr [rbp - 128]
	vsubps xmm0, xmm1, xmm0
.L13a817:
	vmovaps xmm1, xmm0
	vzeroupper
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_23ffe0]
	vucomiss xmm1, xmm0
	jbe .L13aa31
	lea rsi, [rbp - 316]
	lea rdx, [rbp - 240]
	mov rdi, rbx
	call read_bounds_with_height_check
	test eax, eax
	je .L13aa31
	mov rax, qword ptr [rbp - 64]
	mov rbx, qword ptr [rax + 112]
	add rbx, 64
	mov rdi, rbx
	call get_entity_position
	mov rdi, rbx
	vmovaps xmmword ptr [rbp - 192], xmm0
	call get_entity_rotation_quaternion
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 192]
	lea rbx, [rbp - 316]
	lea r14, [rbp - 240]
	lea rdi, [rbp - 1008]
	mov rsi, rbx
	mov rdx, r14
	call build_oriented_box
	mov rdx, r14
	mov r14, qword ptr [rbp - 88]
	mov rdi, r15
	mov rsi, rbx
	call read_bounds_with_height_check
	test eax, eax
	je .L13aa31
	vmovaps xmm0, xmmword ptr [rbp - 128]
	vmovaps xmm1, xmmword ptr [rbp - 208]
	lea rbx, [rbp - 1088]
	lea r14, [rbp - 316]
	lea rdx, [rbp - 240]
	mov rdi, rbx
	mov rsi, r14
	call build_oriented_box
	lea rdi, [rbp - 1008]
	mov rsi, rbx
	call sweep_box_against_box
	vmovss dword ptr [rbp - 192], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm1, xmmword ptr [rbp - 176]
	mov rsi, r14
	mov r14, qword ptr [rbp - 88]
	mov rdi, rbx
	lea rdx, [rbp - 240]
	call build_oriented_box
	vmovss xmm1, dword ptr [rbp - 192]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L13aa31
	lea rdi, [rbp - 1008]
	lea rsi, [rbp - 1088]
	call sweep_box_against_box
	vaddss xmm0, xmm0, dword ptr [rip + int_2403e8]
	vmovss xmm1, dword ptr [rbp - 192]
	vucomiss xmm1, xmm0
	jbe .L13aa31
	vmovaps xmm0, xmmword ptr [r14 + 80]
	vmovss xmm1, dword ptr [rip + int_2401d4]
	vmovss xmm2, dword ptr [rip + int_23fd6c]
	vbroadcastss xmm3, dword ptr [rip + int_23fd6c]
	vpmovsxbd xmm4, dword ptr [rip + int_240610]
	vmovaps xmm7, xmmword ptr [rbp - 80]
	vmovaps xmm8, xmmword ptr [rbp - 128]
	xor eax, eax
	vmovlps qword ptr [rbp - 224], xmm0
	vextractps dword ptr [rbp - 216], xmm0, 2
	vmovaps xmm0, xmmword ptr [r14 + 64]
.L13a9b3:
	cmp rax, 3
	je .L13b2a3
	mov ecx, eax
	vmovaps xmmword ptr [rbp - 736], xmm0
	vmovaps xmmword ptr [rbp - 752], xmm8
	and ecx, 3
	shl ecx, 2
	vmovss xmm5, dword ptr [rbp + rcx - 752]
	vmovaps xmmword ptr [rbp - 768], xmm7
	vsubss xmm5, xmm5, dword ptr [rbp + rcx - 768]
	vaddss xmm5, xmm5, xmm5
	vminss xmm6, xmm1, xmm5
	vcmpltss xmm5, xmm5, xmm2
	vblendvps xmm5, xmm6, xmm3, xmm5
	vaddss xmm5, xmm5, dword ptr [rbp + rcx - 736]
	vmovd xmm6, eax
	vpbroadcastd xmm6, xmm6
	vpcmpeqd xmm6, xmm6, xmm4
	vmovss dword ptr [rbp + 4*rax - 512], xmm5
	vbroadcastss xmm5, xmm5
	inc rax
	vblendvps xmm0, xmm0, xmm5, xmm6
	jmp .L13a9b3
.L13aa31:
	vmovaps xmm0, xmmword ptr [rbp - 128]
	vsubps xmm0, xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_23ffe0]
	jbe .L13aa8a
	and qword ptr [r14], 0
.L13aa57:
	xor r12d, r12d
.L13aa5a:
	lea rax, [rip + aBodyCar]
	mov edi, r13d
	xor esi, esi
	mov qword ptr [rip + online_current_step_name], rax
	vzeroupper
	call find_remote_body_slot
	mov eax, r12d
	add rsp, 1048
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L13aa8a:
	vmovss dword ptr [rbp - 192], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vmulps xmm1, xmm0, xmmword ptr [rip + block_240d20]
	vmovaps xmm0, xmmword ptr [rbp - 208]
	call multiply_quaternions
	vshufps xmm1, xmm0, xmm0, 255
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm2, xmm1
	jbe .L13aacb
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm0, xmm1
.L13aacb:
	vxorps xmm1, xmm1, xmm1
	mov r14d, r12d
	mov rcx, qword ptr [rbp - 144]
	vblendps xmm0, xmm0, xmm1, 8
	xor r14b, 1
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rbp - 44]
	vmaxss xmm0, xmm0, dword ptr [rip + int_2403c8]
	vmovss dword ptr [rbp - 176], xmm0
	vmovss xmm0, dword ptr [rip + int_240038]
	vucomiss xmm0, dword ptr [rbp - 192]
	vxorps xmm0, xmm0, xmm0
	seta al
	and cl, r14b
	and cl, al
	cmp cl, 1
	jne .L13ab8c
	vmovss xmm0, dword ptr [rip + int_240980]
	mov rbx, qword ptr [rbp - 88]
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vdivss xmm0, xmm0, dword ptr [rbp - 176]
	vbroadcastss xmm0, xmm0
	vfmadd213ps xmm0, xmm1, xmmword ptr [rbx + 96]
	vmovss xmm1, dword ptr [rip + int_2407dc]
	call clamp_vector_length
	vmovaps xmmword ptr [rbp - 144], xmm0
	vmovss xmm0, dword ptr [rip + int_23ffdc]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vdivss xmm0, xmm0, dword ptr [rbp - 176]
	vbroadcastss xmm0, xmm0
	vfmadd213ps xmm0, xmm1, xmmword ptr [rbx + 112]
	vmovss xmm1, dword ptr [rip + int_24033c]
	call clamp_vector_length
	vmovaps xmm1, xmmword ptr [rbp - 144]
.L13ab8c:
	mov rax, qword ptr [rbp - 88]
	lea rbx, [rbp - 512]
	mov rdi, r15
	mov rsi, rbx
	vmovaps xmmword ptr [rax + 96], xmm1
	vmovaps xmmword ptr [rax + 112], xmm0
	call copy_ped_task_list
	vmovaps xmm8, xmmword ptr [rbp - 128]
	vmovaps xmm9, xmmword ptr [rbp - 64]
	vmovaps xmm10, xmmword ptr [rbp - 80]
	mov ecx, eax
	xor esi, esi
	sar ecx, 31
	andn edx, ecx, eax
	xor ecx, ecx
.L13abc9:
	cmp rdx, rsi
	je .L13abe5
	mov rdi, qword ptr [rbp + 8*rsi - 512]
	cmp dword ptr [rdi + 160], 1
	sbb ecx, -1
	inc rsi
	jmp .L13abc9
.L13abe5:
	mov dword ptr [rbp - 44], r12d
	test eax, eax
	je .L13abf9
	cmp ecx, eax
	jne .L13abf9
	mov rax, qword ptr [rbp - 88]
	and dword ptr [rax + 104], 0
.L13abf9:
	vmovss xmm0, dword ptr [rbp - 148]
	mov r12b, 1
	vucomiss xmm0, dword ptr [rip + int_24013c]
	jbe .L13acc5
	vmovss xmm0, dword ptr [rbp - 92]
	vmovss xmm1, dword ptr [rip + int_240858]
	vxorps xmm2, xmm2, xmm2
	vmulss xmm0, xmm0, dword ptr [rip + int_2400fc]
	vminss xmm1, xmm1, xmm0
	vaddss xmm1, xmm1, dword ptr [rip + int_23fd28]
	vcmpltss xmm0, xmm0, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_23fd28]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss xmm1, dword ptr [rbp - 192]
	vmulss xmm0, xmm0, xmm0
	vucomiss xmm0, xmm1
	vmovaps xmm0, xmm1
	jbe .L13accd
	vmovss xmm0, dword ptr [rip + int_240918]
	vmovss xmm1, dword ptr [rbp - 92]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x71,0x5e,0x10,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x60,0x5f,0x10,0x00
.endif
	vmovaps xmm1, xmm10
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	vmovss dword ptr [rbp - 144], xmm0
	vmovaps xmm0, xmm10
	call dot_product_4d
	vmovss xmm1, dword ptr [rbp - 144]
	vmovaps xmm10, xmmword ptr [rbp - 80]
	vmovaps xmm9, xmmword ptr [rbp - 64]
	vmovaps xmm8, xmmword ptr [rbp - 128]
	vmulss xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	vmovss xmm0, dword ptr [rbp - 192]
	setbe r12b
	or r12b, byte ptr [rbp - 44]
	jmp .L13accd
.L13acc5:
	vmovss xmm0, dword ptr [rbp - 192]
.L13accd:
	vucomiss xmm0, dword ptr [rip + online_players_int_240894]
	seta al
	or r14b, al
	jne .L13ad07
	vmovaps xmm0, xmm10
	vmovaps xmm1, xmm10
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + online_players_int_240738]
	vmovaps xmm10, xmmword ptr [rbp - 80]
	vmovaps xmm9, xmmword ptr [rbp - 64]
	vmovaps xmm8, xmmword ptr [rbp - 128]
	jbe .L13ae65
.L13ad07:
	vmovaps xmm0, xmmword ptr [rbp - 208]
	vxorps xmm11, xmm11, xmm11
	vmovaps xmmword ptr [rbp - 224], xmm0
	test r12b, r12b
	jne .L13ad31
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vdivss xmm11, xmm0, dword ptr [rbp - 176]
.L13ad31:
	mov rax, qword ptr [rbp - 88]
	vmovss xmm5, dword ptr [rip + int_2402b4]
	vaddss xmm4, xmm11, xmm11
	vmovaps xmm0, xmmword ptr [rax + 64]
	vmovaps xmm1, xmmword ptr [rax + 80]
	vmovaps xmm2, xmmword ptr [rax + 96]
	vmovaps xmm3, xmmword ptr [rax + 112]
	xor eax, eax
.L13ad58:
	cmp rax, 3
	je .L13ae17
	lea rcx, [4*rax]
	vmovaps xmmword ptr [rbp - 624], xmm0
	and ecx, 12
	vmovss xmm6, dword ptr [rbp + rcx - 624]
	vmovaps xmmword ptr [rbp - 640], xmm2
	vaddss xmm6, xmm6, dword ptr [rbp + rcx - 640]
	vmovaps xmmword ptr [rbp - 656], xmm9
	vfmadd231ss xmm6, xmm11, dword ptr [rbp + rcx - 656]
	vmovss dword ptr [rbp + 4*rax - 304], xmm6
	vmovaps xmmword ptr [rbp - 672], xmm1
	vmovss xmm7, dword ptr [rbp + rcx - 672]
	vmovaps xmmword ptr [rbp - 688], xmm3
	vaddss xmm7, xmm7, dword ptr [rbp + rcx - 688]
	vmovaps xmmword ptr [rbp - 704], xmm10
	vfmadd231ss xmm7, xmm4, dword ptr [rbp + rcx - 704]
	vmovss dword ptr [rbp + 4*rax - 264], xmm7
	vmovaps xmmword ptr [rbp - 720], xmm8
	vmovss xmm7, dword ptr [GAME_EB9961C]
	vmulss xmm7, xmm7, xmm5
	vfmadd213ss xmm7, xmm6, dword ptr [rbp + rcx - 720]
	vmovss dword ptr [rbp + 4*rax - 252], xmm7
	inc rax
	jmp .L13ad58
.L13ae17:
	lea rsi, [rbp - 252]
	lea rdx, [rbp - 224]
	mov rdi, r15
	mov rcx, rbx
	vmovss dword ptr [rbp - 64], xmm11
	call build_world_matrix
	vmovss xmm1, dword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	xor edx, edx
	mov rsi, qword ptr [rbp - 288]
	lea rcx, [rbp - 304]
	lea r8, [rbp - 264]
	mov rdi, r15
	vucomiss xmm1, xmm0
	cmovbe rdx, rbx
	call apply_vehicle_transform_and_speed
.L13ae65:
	cmp byte ptr [rbp - 104], 0
	jns .L13b384
	lea rsi, [rbp - 512]
	mov rdi, r15
	call copy_ped_task_list
	movzx ecx, byte ptr [rbp - 928]
	cmp eax, ecx
	jne .L13af5f
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	mov ecx, eax
	xor r13d, r13d
	sar ecx, 31
	andn r12d, ecx, eax
	vmovaps xmmword ptr [rbp - 144], xmm0
.L13aeab:
	cmp r12, r13
	je .L13af5f
	mov rbx, qword ptr [rbp + 8*r13 - 512]
	mov r14, qword ptr [rbx + 4488]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L13aef8
	lea rdi, [r14 + 20]
	call sanitize_float
	vmovss xmm1, dword ptr [rbp + 4*r13 - 896]
	vucomiss xmm0, xmm1
	jne .L13aeea
	jnp .L13aef8
.L13aeea:
	mov eax, dword ptr [r14 + 20]
	mov dword ptr [r14 + 24], eax
	vmovss dword ptr [r14 + 20], xmm1
.L13aef8:
	add rbx, 4736
	mov rdi, rbx
	call sanitize_float
	vmovss xmm1, dword ptr [rbp + 4*r13 - 856]
	vmovss dword ptr [rbp - 64], xmm0
	vsubss xmm0, xmm1, xmm0
	call wrap_angle_delta
	vmovss xmm1, dword ptr [rip + int_2407dc]
	vucomiss xmm1, dword ptr [rbp - 92]
	jbe .L13af57
	vandps xmm1, xmm0, xmmword ptr [rbp - 144]
	vucomiss xmm1, dword ptr [rip + int_240858]
	jbe .L13af57
	vmovss xmm1, dword ptr [rbp - 64]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x92,0x58,0x10,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x81,0x59,0x10,0x00
.endif
	call wrap_angle_delta
	vmovss dword ptr [rbx], xmm0
.L13af57:
	inc r13
	jmp .L13aeab
.L13af5f:
	lea r14, [rbp - 224]
	mov rdi, r15
	mov rsi, r14
	call get_ped_weapon_object
	vmovss xmm0, dword ptr [rbp - 912]
	mov r12d, dword ptr [r14]
	mov rbx, rax
	xor r13d, r13d
	vmovss dword ptr [rbp - 64], xmm0
.L13af87:
	test rbx, rbx
	je .L13afc0
	cmp r13d, r12d
	jge .L13afc0
	lea r14, [rbx + 112]
	mov rdi, r14
	call sanitize_float
	vmulss xmm0, xmm0, dword ptr [rbp - 64]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L13afb1
	vmovss dword ptr [rbx + 52], xmm0
.L13afb1:
	add r14, 176
	inc r13d
	mov rbx, r14
	jmp .L13af87
.L13afc0:
	mov rdi, r15
	call is_ped_motion_state_kind
	mov rdi, r15
	mov r14d, eax
	call get_ped_motion_component_13bc89
	mov rbx, rax
	test rax, rax
	mov eax, dword ptr [rbp - 104]
	je .L13b04b
	xor r14d, 1
	lea r12, [rip + online_players_data_272ee0]
	xor r13d, r13d
	imul rax, r14, 12
	lea r14, [rbp - 304]
	add r12, rax
.L13affa:
	cmp r13, 3
	je .L13b045
	mov r15d, dword ptr [r12 + 4*r13]
	test r15d, r15d
	je .L13b045
	mov rdi, rbx
	mov esi, r15d
	mov rdx, r14
	call read_motion_parameter
	test eax, eax
	je .L13b040
	vmovss xmm1, dword ptr [rbp - 304]
	vmovss xmm0, dword ptr [rbp + 4*r13 - 908]
	vucomiss xmm1, xmm0
	jne .L13b035
	jnp .L13b040
.L13b035:
	mov rdi, rbx
	mov esi, r15d
	call set_vehicle_named_parameter
.L13b040:
	inc r13
	jmp .L13affa
.L13b045:
	mov al, byte ptr [rbp - 927]
.L13b04b:
	mov r13, qword ptr [rbp - 112]
	test al, 8
	je .L13b384
	movzx r14d, word ptr [rbp - 816]
	mov edi, r14d
	call get_usable_network_entity
	test rax, rax
	je .L13b384
	mov rcx, qword ptr [rbp - 88]
	mov rbx, rax
	cmp rbx, qword ptr [rcx]
	je .L13b384
	cmp rbx, qword ptr [rip + remote_driven_vehicle_state]
	je .L13b384
	vmovaps xmm0, xmmword ptr [rbp - 800]
	mov edi, r14d
	vmovaps xmmword ptr [rbp - 64], xmm0
	call is_network_id_current
	test eax, eax
	je .L13b0b9
	push 1
	pop rsi
	mov rdi, rbx
	call is_vehicle_occupied
	test eax, eax
	jne .L13b384
.L13b0b9:
	mov rdi, rbx
	call is_automobile_entity
	test eax, eax
	je .L13b384
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_240688]
	ja .L13b384
	mov r14, qword ptr [rbp - 88]
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vmovaps xmm0, xmmword ptr [r14 + 32]
	vmovaps xmmword ptr [rbp - 144], xmm0
	vmovaps xmm0, xmmword ptr [r14 + 48]
	vmovaps xmmword ptr [rbp - 80], xmm0
	call rotate_vector_by_quaternion
	vaddps xmm0, xmm0, xmmword ptr [rbp - 144]
	vmovaps xmm1, xmmword ptr [rbp - 784]
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmmword ptr [rbp - 128], xmm0
	vmovaps xmm0, xmmword ptr [r14 + 64]
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vsubps xmm1, xmm1, xmmword ptr [rbp - 144]
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovaps xmm0, xmmword ptr [r14 + 80]
	vmovaps xmmword ptr [rbp - 144], xmm0
	call cross_product
	mov r14, rbx
	vmovaps xmmword ptr [rbp - 288], xmm0
	add r14, 64
	mov rdi, r14
	call get_entity_rotation_quaternion
	vmovaps xmmword ptr [rbp - 176], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L13b1ee
	jp .L13b1ee
	mov rdi, r14
	call get_entity_position
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vsubps xmm0, xmm1, xmm0
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + online_players_int_240894]
	vucomiss xmm1, xmm0
	jbe .L13b1ee
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vmovaps xmm1, xmmword ptr [rbp - 128]
	call dot_product_4d
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vandps xmm0, xmm0, xmm1
	vucomiss xmm0, dword ptr [rip + online_players_int_2406cc]
	ja .L13b384
.L13b1ee:
	vmovaps xmm0, xmmword ptr [rbp - 128]
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vmovaps xmm2, xmmword ptr [rbp - 80]
	vmovaps xmm3, xmmword ptr [rbp - 144]
	vmovaps xmm4, xmmword ptr [rbp - 288]
	xor eax, eax
	vmovaps xmmword ptr [rbp - 224], xmm0
.L13b217:
	cmp rax, 3
	je .L13b336
	lea rcx, [4*rax]
	vmovaps xmmword ptr [rbp - 560], xmm1
	and ecx, 12
	vmovss xmm0, dword ptr [rbp + rcx - 560]
	vmovss dword ptr [rbp + 4*rax - 428], xmm0
	vmovaps xmmword ptr [rbp - 576], xmm2
	vmovss xmm0, dword ptr [rbp + rcx - 576]
	vmovaps xmmword ptr [rbp - 592], xmm4
	vaddss xmm0, xmm0, dword ptr [rbp + rcx - 592]
	vmovss dword ptr [rbp + 4*rax - 264], xmm0
	vmovaps xmmword ptr [rbp - 608], xmm3
	vmovss xmm0, dword ptr [rbp + rcx - 608]
	vmovss dword ptr [rbp + 4*rax - 252], xmm0
	inc rax
	jmp .L13b217
.L13b290:
	mov dword ptr [r14 + 132], eax
	mov r12d, dword ptr [r14 + 128]
	jmp .L13a49e
.L13b2a3:
	vmovaps xmmword ptr [r14 + 64], xmm0
	push 4
	pop rbx
	mov r15, qword ptr [rbp - 288]
	lea rcx, [rbp - 512]
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	mov edx, ebx
	xor r8d, r8d
	xor r9d, r9d
	mov rsi, r15
	call call_native_with_position
	lea rcx, [rbp - 224]
	mov edi, NATIVE_SET_ENTITY_ANGULAR_VELOCITY
	mov rsi, r15
	mov edx, ebx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_position
	vmovaps xmm0, xmmword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 64]
	vmovaps xmmword ptr [r14 + 32], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vmovaps xmmword ptr [r14 + 48], xmm0
	vxorps xmm0, xmm0, xmm0
	mov eax, dword ptr [rax + 8]
	cmp eax, 1
	adc eax, 0
	mov dword ptr [r14 + 136], eax
	vmovups ymmword ptr [r14 + 96], ymm0
	mov dword ptr [r14 + 128], 1
	push 1
	pop r12
	jmp .L13aa5a
.L13b336:
	lea r14, [rbp - 304]
	mov rdi, rbx
	mov rsi, r14
	call get_entity_script_handle
	lea r15, [rbp - 512]
	lea rsi, [rbp - 428]
	lea rdx, [rbp - 224]
	mov rdi, rbx
	mov rcx, r15
	call build_world_matrix
	lea rcx, [rbp - 264]
	lea r8, [rbp - 252]
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r15
	call apply_vehicle_transform_and_speed
.L13b384:
	movzx r12d, byte ptr [rbp - 44]
	mov rax, qword ptr [rbp - 88]
	inc r12d
	mov dword ptr [rax + 128], r12d
	jmp .L13aa5a
	.size apply_remote_player_body, . - apply_remote_player_body
.endif

// Returns a player's stored aim vector and flags if seen this frame.
.ifndef FROM_C_get_remote_player_aim
	.section .text.get_remote_player_aim,"ax",@progbits
	.globl get_remote_player_aim
	.type get_remote_player_aim,@function
get_remote_player_aim:
	xor eax, eax
	test rdi, rdi
	je .L13b3e3
	mov r8d, dword ptr [rip + online_update_counter]
	mov ecx, 156
	lea rdx, [rip + remote_vehicle_records]
.L13b3b6:
	cmp rcx, 10396
	je .L13b3e3
	cmp qword ptr [rcx + rdx - 156], rdi
	jne .L13b3d0
	cmp dword ptr [rcx + rdx - 24], r8d
	je .L13b3d9
.L13b3d0:
	add rcx, 320
	jmp .L13b3b6
.L13b3d9:
	mov dil, byte ptr [rcx + rdx - 11]
	test dil, dil
	js .L13b3e4
.L13b3e3:
	ret
.L13b3e4:
	vmovss xmm0, dword ptr [rcx + rdx - 8]
	vpbroadcastb xmm1, byte ptr [rip + online_players_byte_244920]
	mov eax, edi
	shr dil
	vmovss dword ptr [rsi], xmm0
	vmovss xmm0, dword ptr [rcx + rdx - 4]
	vmovss dword ptr [rsi + 4], xmm0
	vmovss xmm0, dword ptr [rcx + rdx]
	vmovss dword ptr [rsi + 8], xmm0
	vmovd xmm0, edi
	vpinsrb xmm0, xmm0, eax, 1
	vpand xmm0, xmm0, xmm1
	vpmovzxbd xmm0, xmm0
	vcvtdq2ps xmm0, xmm0
	vmovlps qword ptr [rsi + 12], xmm0
	push 1
	pop rax
	ret
	.size get_remote_player_aim, . - get_remote_player_aim
.endif

// Blends a received pose over time and applies it to a ped.
.ifndef FROM_C_apply_interpolated_ped_pose
	.section .text.apply_interpolated_ped_pose,"ax",@progbits
	.globl apply_interpolated_ped_pose
	.type apply_interpolated_ped_pose,@function
apply_interpolated_ped_pose:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 328
	vmovss xmm1, dword ptr [rdx + 56]
	vmovss xmm2, dword ptr [rdx + 52]
	vmovss xmm0, dword ptr [rdx + 48]
	mov eax, 300
	mov rbx, rdx
	mov r12, rsi
	mov dword ptr [rbp - 112], r8d
	mov qword ptr [rbp - 64], rdi
	cmp ecx, eax
	cmovb eax, ecx
	mov dword ptr [rbp - 44], eax
	mov eax, 1065353216
	vmovss dword ptr [rbp - 128], xmm1
	vmovss xmm1, dword ptr [rdx + 40]
	vmovss dword ptr [rbp - 208], xmm2
	vmovss dword ptr [rbp - 96], xmm0
	vmovss dword ptr [rbp - 368], xmm1
	vmovss xmm2, dword ptr [rdx + 44]
	and dword ptr [rbp - 152], 0
	and dword ptr [rbp - 52], 0
	mov dword ptr [rbp - 140], eax
	mov dword ptr [rbp - 48], eax
	vmovss dword ptr [rbp - 256], xmm2
	mov r14b, byte ptr [rdx + 3]
	test r14b, 8
	je .L13b556
	lea rdi, [rbp - 368]
	call take_embedded_float_bits
	lea rdi, [rbp - 256]
	mov r15d, eax
	call take_embedded_float_bits
	vcvtsi2ss xmm0, xmm15, r15d
	vdivss xmm0, xmm0, dword ptr [rip + online_players_int_2407b8]
	lea rdi, [rbp - 152]
	lea rsi, [rbp - 140]
	mov r13, r12
	mov r12d, eax
	vaddss xmm0, xmm0, dword ptr [rip + int_24022c]
	vmulss xmm0, xmm0, dword ptr [rip + int_240844]
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	call sin_cos_approx
	vcvtsi2ss xmm0, xmm15, r12d
	vmulss xmm0, xmm0, dword ptr [rip + online_players_int_24073c]
	lea rdi, [rbp - 52]
	lea rsi, [rbp - 48]
	mov r12, r13
	vmulss xmm0, xmm0, dword ptr [rip + int_240844]
	call sin_cos_approx
	lea rax, [rbp - 368]
	lea rcx, [rbp - 256]
	vmovss xmm1, dword ptr [rax]
	vmovss xmm2, dword ptr [rcx]
.L13b556:
	vmulss xmm3, xmm2, xmm2
	vfmadd231ss xmm3, xmm1, xmm1
	vucomiss xmm3, dword ptr [rip + int_240138]
	jbe .L13b7e9
	vmovss xmm0, dword ptr [rip + int_23ff68]
	vucomiss xmm0, xmm3
	jbe .L13b7e9
	xor r13d, r13d
	test r14b, 8
	je .L13b7ec
	vmovss dword ptr [rbp - 192], xmm1
	vmovss xmm1, dword ptr [rbp - 48]
	vmovss dword ptr [rbp - 176], xmm2
	vmovss xmm0, dword ptr [rbp - 140]
	vmovss xmm2, dword ptr [rbp - 152]
	mov rdi, qword ptr [rbp - 64]
	vmovss dword ptr [rbp - 240], xmm3
	vmovss dword ptr [rbp - 76], xmm1
	vmovss xmm1, dword ptr [rbp - 52]
	vmovss dword ptr [rbp - 224], xmm0
	vmovss dword ptr [rbp - 72], xmm2
	vmovss dword ptr [rbp - 68], xmm1
	call is_automobile_entity
	test eax, eax
	je .L13b7ec
	vmovss xmm0, dword ptr [rbp - 208]
	vmovss xmm1, dword ptr [rbp - 96]
	vmovss xmm2, dword ptr [rbp - 224]
	vmovss xmm3, dword ptr [rbp - 76]
	vmovss xmm4, dword ptr [rbp - 72]
	vmovss xmm5, dword ptr [rbp - 68]
	mov rax, qword ptr [rbp - 64]
	lea r15, [rax + 64]
	mov rdi, r15
	vmulss xmm0, xmm0, xmm0
	vfmadd213ss xmm1, xmm1, xmm0
	vmovss xmm0, dword ptr [rbp - 128]
	vfmadd213ss xmm0, xmm0, xmm1
	vmulss xmm1, xmm4, xmm5
	vmovss dword ptr [rbp - 128], xmm0
	vmulss xmm0, xmm2, xmm3
	vmulss xmm3, xmm3, xmm4
	vsqrtss xmm4, xmm15, dword ptr [rbp - 240]
	vmulss xmm2, xmm2, xmm5
	vmovss xmm5, dword ptr [rip + int_23fd10]
	vdivss xmm4, xmm5, xmm4
	vmulss xmm5, xmm4, dword ptr [rbp - 192]
	vmulss xmm4, xmm4, dword ptr [rbp - 176]
	vmulss xmm6, xmm5, xmm2
	vfmsub231ss xmm6, xmm4, xmm3
	vmulss xmm3, xmm5, xmm3
	vfmadd231ss xmm3, xmm4, xmm2
	vinsertps xmm2, xmm6, xmm3, 16
	vmulss xmm3, xmm5, xmm0
	vfmadd231ss xmm3, xmm4, xmm1
	vmulss xmm1, xmm5, xmm1
	vfmsub231ss xmm1, xmm4, xmm0
	vinsertps xmm2, xmm2, xmm3, 32
	vinsertps xmm0, xmm2, xmm1, 48
	vmovaps xmmword ptr [rbp - 96], xmm0
	call get_entity_position
	mov rdi, r15
	vmovaps xmmword ptr [rbp - 208], xmm0
	call get_entity_rotation_quaternion
	vmovupd xmm2, xmmword ptr [rbx + 8]
	vcvtsd2ss xmm1, xmm15, qword ptr [rbx + 24]
	vmovaps xmmword ptr [rbp - 240], xmm0
	vcvtpd2ps xmm2, ymm2
	vinsertps xmm1, xmm2, xmm1, 40
	vmovaps xmmword ptr [rbp - 224], xmm1
	vsubps xmm1, xmm1, xmmword ptr [rbp - 208]
	vmovaps xmmword ptr [rbp - 192], xmm1
	vmovaps xmm1, xmmword ptr [rip + block_241970]
	vzeroupper
	call rotate_vector_by_quaternion
	vmovaps xmmword ptr [rbp - 176], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovaps xmm1, xmmword ptr [rip + block_241970]
	call rotate_vector_by_quaternion
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 176]
	call dot_product_4d
	vmovss dword ptr [rbp - 176], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 192]
	xor r14d, r14d
	cmp dword ptr [rbp - 112], 0
	sete r15b
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm2, dword ptr [rip + online_players_int_2409c0]
	vmovaps xmm1, xmm0
	xor r13d, r13d
	mov eax, 0
	vucomiss xmm2, xmm1
	jbe .L13b798
	vmovss dword ptr [rbp - 192], xmm1
	vmovaps xmm0, xmmword ptr [rbp - 240]
	vmovaps xmm1, xmmword ptr [rbp - 96]
	call dot_product_4d
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vandps xmm0, xmm0, xmm1
	vucomiss xmm0, dword ptr [rip + online_players_int_23fccc]
	vmovss xmm1, dword ptr [rbp - 192]
	seta al
.L13b798:
	vmovss xmm0, dword ptr [rip + int_240a04]
	vucomiss xmm0, dword ptr [rbp - 128]
	jbe .L13b7ec
	cmp dword ptr [rbp - 112], 1
	jne .L13b7b7
	vucomiss xmm1, dword ptr [rip + int_2403d0]
	ja .L13b7ec
.L13b7b7:
	cmp dword ptr [rbp - 112], 2
	mov r14b, r15b
	lea rdx, [rip + online_players_data_2435e0]
	vmovss xmm0, dword ptr [rbp - 176]
	setne cl
	vucomiss xmm0, dword ptr [rdx + 4*r14]
	jbe .L13b801
	or cl, al
	je .L13b801
	xor r13d, r13d
	cmp dword ptr [rbp - 112], 2
	sete r13b
	jmp .L13b7ec
.L13b7e9:
	xor r13d, r13d
.L13b7ec:
	mov eax, r13d
	add rsp, 328
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L13b801:
	vcvtsi2ss xmm0, xmm15, dword ptr [rbp - 44]
	vbroadcastss xmm1, dword ptr [rip + int_23fd10]
	vbroadcastss xmm2, dword ptr [rip + int_240568]
	vmovss dword ptr [rbp - 44], xmm0
	vmovss xmm0, dword ptr [rbp - 128]
	vcmpltss xmm0, xmm0, dword ptr [rip + int_2408f0]
	vblendvps xmm2, xmm2, xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 240]
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vmovaps xmmword ptr [rbp - 128], xmm2
	call slerp_quaternions
	vmulps xmm1, xmm0, xmmword ptr [rip + block_240d20]
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	call multiply_quaternions
	vshufps xmm1, xmm0, xmm0, 255
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm2, xmm1
	jbe .L13b87b
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm0, xmm1
.L13b87b:
	vmovss xmm1, dword ptr [rbp - 44]
	vmovaps xmm8, xmmword ptr [rbp - 208]
	vmovaps xmm9, xmmword ptr [rbp - 224]
	vmovss xmm2, dword ptr [rip + int_240764]
	vmovss xmm3, dword ptr [rip + int_240a0c]
	vmovss xmm4, dword ptr [rip + int_2402e4]
	vbroadcastss xmm5, dword ptr [rip + int_2402e4]
	vmovaps xmm10, xmmword ptr [rbp - 128]
	add rbx, 48
	xor eax, eax
	vmulss xmm1, xmm1, dword ptr [rip + int_240a60]
.L13b8c4:
	cmp rax, 3
	je .L13b948
	lea rcx, [4*rax]
	vmovaps xmmword ptr [rbp - 272], xmm8
	and ecx, 12
	vmovss xmm6, dword ptr [rbp + rcx - 272]
	vmovaps xmmword ptr [rbp - 288], xmm9
	vmovss xmm7, dword ptr [rbx + 4*rax]
	vfmadd213ss xmm7, xmm1, dword ptr [rbp + rcx - 288]
	vsubss xmm7, xmm7, xmm6
	vfmadd213ss xmm7, xmm10, xmm6
	vmovss dword ptr [rbp + 4*rax - 140], xmm7
	vmovaps xmmword ptr [rbp - 304], xmm0
	vmovss xmm6, dword ptr [rbp + rcx - 304]
	vaddss xmm6, xmm6, xmm6
	vdivss xmm6, xmm6, xmm2
	vminss xmm7, xmm3, xmm6
	vcmpltss xmm6, xmm6, xmm4
	vblendvps xmm6, xmm7, xmm5, xmm6
	vmovss dword ptr [rbp + 4*rax - 152], xmm6
	inc rax
	jmp .L13b8c4
.L13b948:
	vmovaps xmm0, xmmword ptr [rbp - 112]
	mov r15, qword ptr [rbp - 64]
	lea r14, [rbp - 368]
	lea rdx, [rbp - 256]
	lea rsi, [rbp - 140]
	mov rcx, r14
	mov rdi, r15
	vmovaps xmmword ptr [rdx], xmm0
	call build_world_matrix
	lea r8, [rbp - 152]
	mov rdi, r15
	mov rsi, r12
	mov rdx, r14
	mov rcx, rbx
	call apply_vehicle_transform_and_speed
	push 1
	pop r13
	jmp .L13b7ec
	.size apply_interpolated_ped_pose, . - apply_interpolated_ped_pose
.endif

// Returns the other ped linked to a ped by its component 45.
.ifndef FROM_C_get_carried_or_linked_ped
	.section .text.get_carried_or_linked_ped,"ax",@progbits
	.globl get_carried_or_linked_ped
	.type get_carried_or_linked_ped,@function
get_carried_or_linked_ped:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	call is_entity_vehicle
	test eax, eax
	je .L13b9bc
	push 45
	pop rsi
	mov rdi, rbx
	call get_entity_extension
	mov r14, rax
	jmp .L13b9bf
.L13b9bc:
	xor r14d, r14d
.L13b9bf:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L13b9e5
	test byte ptr [r14 + 289], 4
	mov rbx, qword ptr [r14 + 136]
	je .L13b9e7
	mov r15, qword ptr [r14 + 216]
	jmp .L13b9ea
.L13b9e5:
	xor ebx, ebx
.L13b9e7:
	xor r15d, r15d
.L13b9ea:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L13ba02
	mov rbx, qword ptr [rbx + 264]
	test rbx, rbx
	jne .L13ba1b
.L13ba02:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L13ba19
	mov r14, qword ptr [r15 + 456]
	xor ebx, ebx
	jmp .L13ba1e
.L13ba19:
	xor ebx, ebx
.L13ba1b:
	xor r14d, r14d
.L13ba1e:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L13ba33
	mov eax, dword ptr [r15 + 452]
	jmp .L13ba35
.L13ba33:
	xor eax, eax
.L13ba35:
	mov eax, eax
	xor ecx, ecx
	xor edx, edx
.L13ba3b:
	cmp eax, 8
	ja .L13ba63
	cmp rdx, rax
	jae .L13ba63
	test rbx, rbx
	jne .L13ba63
	mov esi, ecx
	inc rdx
	add rcx, 640
	and esi, -128
	mov rbx, qword ptr [r14 + rsi + 216]
	jmp .L13ba3b
.L13ba63:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L13ba8a
	cmp byte ptr [rbx + 48], 2
	jne .L13ba8a
	mov rdi, rbx
	xor esi, esi
	xor r14d, r14d
	call is_live_vehicle_pointer
	test eax, eax
	cmove rbx, r14
	jmp .L13ba8c
.L13ba8a:
	xor ebx, ebx
.L13ba8c:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_carried_or_linked_ped, . - get_carried_or_linked_ped
.endif

// Each frame sets the motion parameters of all remote player peds.
.ifndef FROM_C_apply_remote_move_parameters
	.section .text.apply_remote_move_parameters,"ax",@progbits
	.globl apply_remote_move_parameters
	.type apply_remote_move_parameters,@function
apply_remote_move_parameters:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	xor r13d, r13d
.L13bab1:
	cmp r13, 32
	je .L13bc77
	imul rax, r13, 320
	lea rcx, [rip + remote_vehicle_records]
	cmp qword ptr [rax + rcx], 0
	lea r15, [rcx + rax]
	je .L13bbb3
	cmp byte ptr [r15 + 145], 0
	jns .L13bbb3
	mov eax, dword ptr [rip + online_update_counter]
	sub eax, dword ptr [r15 + 132]
	cmp eax, 2
	ja .L13bbb3
	mov rdi, r15
	call is_remote_body_still_valid
	test eax, eax
	je .L13bbb3
	mov rdi, qword ptr [r15]
	call get_ped_motion_component_13bc89
	test rax, rax
	je .L13bbb3
	mov rdi, qword ptr [r15]
	mov r14, rax
	call is_ped_motion_state_kind
	xor eax, 1
	movzx edi, byte ptr [r15 + 12]
	xor esi, esi
	imul r12, rax, 12
	lea rax, [rip + online_players_data_272ee0]
	add r12, rax
	call find_player_pose_buffer
	lea rsi, [r15 + 144]
	mov ecx, 160
	lea rdi, [rbp - 240]
	mov bl, 1
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	test rax, rax
	je .L13bbd3
	mov ecx, dword ptr [r15 + 312]
	cmp ecx, dword ptr [GAME_EB99614]
	jne .L13bb93
	mov rsi, qword ptr [r15 + 304]
	lea rdi, [rax + 7632]
	lea rdx, [rbp - 240]
	mov qword ptr [rbp - 48], rax
	call sample_player_pose_at
	mov rax, qword ptr [rbp - 48]
.L13bb93:
	mov rax, qword ptr [rax + 34784]
	mov qword ptr [r15 + 304], rax
	mov eax, dword ptr [GAME_EB99614]
	inc eax
	mov dword ptr [r15 + 312], eax
	jmp .L13bbd3
.L13bbb3:
	add r15, 144
	mov ecx, 160
	lea rdi, [rbp - 240]
	xor ebx, ebx
	xor r14d, r14d
	xor r12d, r12d
	mov rsi, r15
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
.L13bbd3:
	vmovsd xmm0, qword ptr [rbp - 236]
	movzx eax, byte ptr [rbp - 239]
	vmovsd xmm2, qword ptr [rbp - 220]
	vmovss xmm1, dword ptr [rbp - 212]
	mov ecx, 257
	bextr eax, eax, ecx
	vmovsd qword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rbp - 228]
	vmovss dword ptr [rbp - 72], xmm0
	vcvtsi2ss xmm0, xmm15, eax
	vmovss dword ptr [rbp - 68], xmm0
	vmovsd qword ptr [rbp - 64], xmm2
	vmovss dword ptr [rbp - 56], xmm1
	test bl, bl
	je .L13bc6f
	add r12, -16
	lea rbx, [rip + data_241b10]
	xor r15d, r15d
.L13bc33:
	cmp r15, 7
	je .L13bc6f
	cmp r15, 4
	mov rax, r12
	cmovb rax, rbx
	mov esi, dword ptr [rax]
	test esi, esi
	je .L13bc62
	mov rdi, r14
	call find_motion_parameter_pointer
	test rax, rax
	je .L13bc62
	vmovss xmm0, dword ptr [rbp + 4*r15 - 80]
	vmovss dword ptr [rax], xmm0
.L13bc62:
	inc r15
	add rbx, 4
	add r12, 4
	jmp .L13bc33
.L13bc6f:
	inc r13
	jmp .L13bab1
.L13bc77:
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_remote_move_parameters, . - apply_remote_move_parameters
.endif

// Finds, or creates, the 320-byte record of a player id.
.ifndef FROM_C_find_remote_body_slot
	.section .text.find_remote_body_slot,"ax",@progbits
	.globl find_remote_body_slot
	.type find_remote_body_slot,@function
find_remote_body_slot:
	mov r8d, edi
	lea rax, [rip + remote_vehicle_records]
	xor edx, edx
	xor ecx, ecx
.L13c023:
	test r8b, r8b
	je .L13c053
	cmp rcx, 31
	ja .L13c053
	mov dil, byte ptr [rax + 12]
	cmp dil, r8b
	je .L13c072
	test dil, dil
	mov r9, rdx
	cmove r9, rax
	test rdx, rdx
	cmove rdx, r9
	inc rcx
	add rax, 320
	jmp .L13c023
.L13c053:
	test esi, esi
	je .L13c06a
	test rdx, rdx
	je .L13c06a
	push 80
	pop rcx
	xor eax, eax
	mov rdi, rdx
	rep stosd dword ptr es:[rdi], eax
	mov byte ptr [rdx + 12], r8b
.L13c06a:
	xor eax, eax
	test esi, esi
	cmovne rax, rdx
.L13c072:
	ret
	.size find_remote_body_slot, . - find_remote_body_slot
.endif

// Returns the timestamp stored in a player's pose buffer.
.ifndef FROM_C_get_player_pose_time
	.section .text.get_player_pose_time,"ax",@progbits
	.globl get_player_pose_time
	.type get_player_pose_time,@function
get_player_pose_time:
	push rbp
	mov rbp, rsp
	call get_live_player_buffer
	test rax, rax
	je .L13c08a
	mov rax, qword ptr [rax + 34784]
	jmp .L13c08c
.L13c08a:
	xor eax, eax
.L13c08c:
	pop rbp
	ret
	.size get_player_pose_time, . - get_player_pose_time
.endif

// Copies an entity's bounds and checks the height is plausible.
.ifndef FROM_C_read_bounds_with_height_check
	.section .text.read_bounds_with_height_check,"ax",@progbits
	.globl read_bounds_with_height_check
	.type read_bounds_with_height_check,@function
read_bounds_with_height_check:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, qword ptr [rdi + 32]
	mov r14, rdx
	mov rbx, rsi
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L13c0f9
	mov eax, dword ptr [r15 + 56]
	vmovss xmm2, dword ptr [rip + int_2407e0]
	mov dword ptr [rbx + 8], eax
	mov rax, qword ptr [r15 + 48]
	mov qword ptr [rbx], rax
	mov rax, qword ptr [r15 + 64]
	mov qword ptr [r14], rax
	mov eax, dword ptr [r15 + 72]
	mov dword ptr [r14 + 8], eax
	vmovss xmm0, dword ptr [r14 + 4]
	vsubss xmm0, xmm0, dword ptr [rbx + 4]
	vcmpltss xmm1, xmm0, dword ptr [rip + int_240a00]
	vcmpltss xmm0, xmm2, xmm0
	vandps xmm0, xmm0, xmm1
	vmovd eax, xmm0
	and eax, 1
	jmp .L13c0fb
.L13c0f9:
	xor eax, eax
.L13c0fb:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size read_bounds_with_height_check, . - read_bounds_with_height_check
.endif

// Returns a player's pose buffer when current and alive.
.ifndef FROM_C_get_live_player_buffer
	.section .text.get_live_player_buffer,"ax",@progbits
	.globl get_live_player_buffer
	.type get_live_player_buffer,@function
get_live_player_buffer:
	xor eax, eax
	test edi, edi
	je .L13c444
	cmp qword ptr [rip + motion_device_state], 0
	je .L13c444
	push rbp
	mov rbp, rsp
	movzx edi, dil
	xor esi, esi
	call find_player_pose_buffer
	test rax, rax
	je .L13c441
	cmp qword ptr [rax], 0
	je .L13c441
	mov ecx, dword ptr [rax + 12]
	cmp ecx, dword ptr [GAME_EB99614]
	jne .L13c441
	vmovss xmm0, dword ptr [rax + 28]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	ja .L13c443
.L13c441:
	xor eax, eax
.L13c443:
	pop rbp
.L13c444:
	ret
	.size get_live_player_buffer, . - get_live_player_buffer
.endif

// Finds, or creates, the large pose buffer of a player id.
.ifndef FROM_C_find_player_pose_buffer
	.section .text.find_player_pose_buffer,"ax",@progbits
	.globl find_player_pose_buffer
	.type find_player_pose_buffer,@function
find_player_pose_buffer:
	mov eax, 13472
	add rax, qword ptr [rip + motion_device_state]
	mov edx, edi
	xor r8d, r8d
	xor ecx, ecx
.L13c458:
	cmp rcx, 1191936
	je .L13c492
	mov r9b, byte ptr [rax + rcx + 20]
	cmp r9b, dl
	je .L13c4b1
	lea rdi, [rax + rcx]
	cmp qword ptr [rdi], 0
	jne .L13c489
	test r8, r8
	je .L13c486
	test r9b, r9b
	jne .L13c489
	cmp byte ptr [r8 + 20], 0
	je .L13c489
.L13c486:
	mov r8, rdi
.L13c489:
	add rcx, 37248
	jmp .L13c458
.L13c492:
	xor eax, eax
	test esi, esi
	je .L13c4b4
	test r8, r8
	je .L13c4b4
	mov ecx, 9312
	xor eax, eax
	mov rdi, r8
	rep stosd dword ptr es:[rdi], eax
	mov rax, r8
	mov byte ptr [r8 + 20], dl
	ret
.L13c4b1:
	add rax, rcx
.L13c4b4:
	ret
	.size find_player_pose_buffer, . - find_player_pose_buffer
.endif

// Returns a player's pose buffer when from this session and alive.
.ifndef FROM_C_get_current_player_buffer
	.section .text.get_current_player_buffer,"ax",@progbits
	.globl get_current_player_buffer
	.type get_current_player_buffer,@function
get_current_player_buffer:
	xor eax, eax
	test edi, edi
	je .L13c4f7
	cmp qword ptr [rip + motion_device_state], 0
	je .L13c4f7
	push rbp
	mov rbp, rsp
	movzx edi, dil
	xor esi, esi
	call find_player_pose_buffer
	test rax, rax
	je .L13c4f4
	mov ecx, dword ptr [rax + 12]
	cmp ecx, dword ptr [GAME_EB99614]
	jne .L13c4f4
	vmovss xmm0, dword ptr [rax + 28]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	ja .L13c4f6
.L13c4f4:
	xor eax, eax
.L13c4f6:
	pop rbp
.L13c4f7:
	ret
	.size get_current_player_buffer, . - get_current_player_buffer
.endif

// Interpolates or extrapolates a player's position and velocity at a time.
.ifndef FROM_C_sample_remote_player_motion
	.section .text.sample_remote_player_motion,"ax",@progbits
	.globl sample_remote_player_motion
	.type sample_remote_player_motion,@function
sample_remote_player_motion:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	mov qword ptr [rbp - 80], rdx
	mov r15, rsi
	lea rdx, [rsi + 1]
	xor esi, esi
	mov qword ptr [rbp - 112], r9
	mov qword ptr [rbp - 64], r8
	mov qword ptr [rbp - 96], rcx
	mov rbx, rdi
	xor r12d, r12d
	call find_newest_snapshot_before
	mov r13, rax
	xor eax, eax
.L13c535:
	cmp rax, 27136
	je .L13c55d
	mov rcx, qword ptr [rbx + rax]
	cmp rcx, r15
	jbe .L13c555
	test r12, r12
	je .L13c551
	cmp rcx, qword ptr [r12]
	jae .L13c555
.L13c551:
	lea r12, [rbx + rax]
.L13c555:
	add rax, 3392
	jmp .L13c535
.L13c55d:
	test r12, r12
	setne al
	test r13, r13
	sete r14b
	or r14b, al
	je .L13c579
	mov rcx, r13
	xor eax, eax
	mov r13, r12
	jmp .L13c5bd
.L13c579:
	mov rdi, rbx
	mov rsi, r13
	xor edx, edx
	xor r12d, r12d
	call find_newest_snapshot_before
	mov rcx, rax
	mov eax, 0
	test rcx, rcx
	je .L13c5a9
	mov rdi, rbx
	mov rsi, rcx
	xor edx, edx
	mov rbx, rcx
	call find_newest_snapshot_before
	mov rcx, rbx
.L13c5a9:
	mov rdx, r15
	sub rdx, qword ptr [r13]
	cmp rdx, 240000
	ja .L13c95a
.L13c5bd:
	mov rdi, rcx
	mov rsi, r13
	mov qword ptr [rbp - 72], rax
	mov rbx, rcx
	call can_interpolate_snapshots
	test eax, eax
	je .L13c5f0
	mov rcx, qword ptr [r13]
	mov rax, qword ptr [rbx]
	mov rdi, rbx
	sub rcx, rax
	js .L13c673
	vcvtsi2ss xmm0, xmm15, rcx
	jmp .L13c688
.L13c5f0:
	test rbx, rbx
	sete al
	xor r14b, 1
	or r14b, al
	jne .L13c616
	test byte ptr [rbx + 8], 33
	mov rdi, rbx
	je .L13c616
	mov rax, r15
	sub rax, qword ptr [rdi]
	cmp rax, 240000
	jb .L13c630
.L13c616:
	xor r12d, r12d
	test r13, r13
	je .L13c95a
	test byte ptr [r13 + 8], 33
	mov rdi, r13
	je .L13c95a
.L13c630:
	mov rax, qword ptr [rdi]
	sub rax, r15
	seta cl
	cmp rax, 250001
	setae al
	xor r12d, r12d
	test cl, al
	jne .L13c95a
	mov rsi, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 96]
	call extrapolate_from_snapshot
	mov rax, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rax], xmm0
	vmovaps xmmword ptr [rcx], xmm0
	jmp .L13c956
.L13c673:
	mov rdx, rcx
	and ecx, 1
	shr rdx
	or rcx, rdx
	vcvtsi2ss xmm0, xmm15, rcx
	vaddss xmm0, xmm0, xmm0
.L13c688:
	vmovss xmm1, dword ptr [rip + int_2404f4]
	mov rcx, r15
	lea rbx, [rbp - 256]
	lea rsi, [rbp - 192]
	mov qword ptr [rbp - 104], rdi
	sub rcx, rax
	mov rdx, rbx
	vdivss xmm1, xmm1, xmm0
	vcvtsi2ss xmm0, xmm15, rcx
	vmulss xmm0, xmm0, dword ptr [rip + int_2408b8]
	vmulss xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 128], xmm1
	vmovaps xmmword ptr [rbp - 160], xmm0
	call extrapolate_from_snapshot
	lea r12, [rbp - 240]
	lea rsi, [rbp - 176]
	mov rdi, r13
	mov rdx, r12
	call extrapolate_from_snapshot
	vmovaps xmm1, xmmword ptr [rbx]
	vmovaps xmm0, xmmword ptr [r12]
	vmovaps xmmword ptr [rbp - 144], xmm1
	vmulps xmm1, xmm1, xmmword ptr [rip + block_240d20]
	call multiply_quaternions
	vmovaps xmm1, xmm0
	vshufps xmm0, xmm0, xmm0, 255
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm2, xmm0
	jbe .L13c72a
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vxorps xmm1, xmm1, xmm0
.L13c72a:
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vshufps xmm0, xmm1, xmm1, 255
	vmovss xmm2, dword ptr [rip + online_players_int_240100]
	vmovaps xmm5, xmmword ptr [rbp - 192]
	vmovaps xmm4, xmmword ptr [rbp - 128]
	mov r12, qword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 112]
	vfnmadd213ss xmm0, xmm0, xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xbe,0x3c,0x10,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xb1,0x3d,0x10,0x00
.endif
	vmovaps xmmword ptr [rbp - 64], xmm5
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xfc,0x3c,0x10,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xef,0x3d,0x10,0x00
.endif
	vfmadd213ss xmm2, xmm0, xmm3
	vmovaps xmm3, xmmword ptr [rbp - 176]
	vbroadcastss xmm0, xmm4
	vsubps xmm3, xmm3, xmm5
	vmulps xmm0, xmm0, xmm3
	vmovaps xmmword ptr [r12], xmm0
	vaddss xmm0, xmm4, xmm4
	vmulss xmm0, xmm0, xmm2
	vxorps xmm2, xmm2, xmm2
	vbroadcastss xmm0, xmm0
	vmulps xmm0, xmm1, xmm0
	vblendps xmm0, xmm0, xmm2, 8
	vmovaps xmm2, xmmword ptr [rbp - 160]
	vmovaps xmmword ptr [rax], xmm0
	mov rax, qword ptr [rbp - 80]
	vbroadcastss xmm0, xmm2
	vfmadd213ps xmm0, xmm3, xmm5
	vmovaps xmmword ptr [rax], xmm0
	vmovaps xmm0, xmmword ptr [rip + block_2414b0]
	call slerp_quaternions
	vmovaps xmm1, xmmword ptr [rbp - 144]
	call multiply_quaternions
	call normalize_vector4
	mov rax, qword ptr [rbp - 96]
	vmovaps xmmword ptr [rax], xmm0
	test r14b, r14b
	jne .L13c956
	mov rdi, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 104]
	call can_interpolate_snapshots
	test eax, eax
	je .L13c956
	mov rax, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 72]
	mov rcx, qword ptr [rax]
	mov rax, rcx
	sub rax, qword ptr [rdx]
	cmp rax, 120000
	ja .L13c956
	mov r14, qword ptr [r13]
	mov rdx, r14
	sub rdx, rcx
	cmp rdx, 120000
	ja .L13c956
	vcvtsi2ss xmm0, xmm15, rax
	mov rdi, qword ptr [rbp - 72]
	lea rbx, [rbp - 224]
	lea rdx, [rbp - 208]
	mov rsi, rbx
	vmovaps xmmword ptr [rbp - 96], xmm0
	call extrapolate_from_snapshot
	vmovaps xmm1, xmmword ptr [rbp - 128]
	vmovsd xmm2, qword ptr [rip + online_players_long_2411a0]
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vinsertps xmm1, xmm1, dword ptr [rbp - 96], 16
	vsubps xmm0, xmm0, xmmword ptr [rbx]
	vdivps xmm3, xmm2, xmm1
	vshufps xmm2, xmm3, xmm3, 85
	vfnmadd213ps xmm2, xmm0, xmmword ptr [r12]
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovshdup xmm1, xmm3
	vmovaps xmmword ptr [rbp - 64], xmm3
	vdivss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_2401d4]
	vaddss xmm0, xmm3, xmm0
	vdivss xmm0, xmm1, xmm0
	vxorps xmm1, xmm1, xmm1
	vbroadcastss xmm0, xmm0
	vmulps xmm0, xmm2, xmm0
	vblendps xmm0, xmm0, xmm1, 4
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 96], xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_24076c]
	vucomiss xmm1, xmm0
	jbe .L13c956
	sub r15, r14
	js .L13c8f2
	vcvtsi2ss xmm0, xmm15, r15
	jmp .L13c908
.L13c8f2:
	mov rax, r15
	and r15d, 1
	shr rax
	or r15, rax
	vcvtsi2ss xmm0, xmm15, r15
	vaddss xmm0, xmm0, xmm0
.L13c908:
	vmulss xmm0, xmm0, dword ptr [rip + int_2408b8]
	vmovss xmm1, dword ptr [rip + int_240138]
	mov rax, qword ptr [rbp - 80]
	vaddss xmm3, xmm0, dword ptr [rbp - 64]
	vmulss xmm2, xmm0, xmm1
	vdivss xmm1, xmm1, dword ptr [rbp - 128]
	vmulss xmm2, xmm2, xmm3
	vmovaps xmm3, xmmword ptr [rbp - 96]
	vbroadcastss xmm2, xmm2
	vfmadd213ps xmm2, xmm3, xmmword ptr [rax]
	vaddss xmm0, xmm1, xmm0
	vmovaps xmmword ptr [rax], xmm2
	vbroadcastss xmm0, xmm0
	vfmadd213ps xmm0, xmm3, xmmword ptr [r12]
	vmovaps xmmword ptr [r12], xmm0
.L13c956:
	push 1
	pop r12
.L13c95a:
	mov eax, r12d
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sample_remote_player_motion, . - sample_remote_player_motion
.endif

// Gets the pose snapshot for a time, blending with the next one.
.ifndef FROM_C_sample_player_pose_at
	.section .text.sample_player_pose_at,"ax",@progbits
	.globl sample_player_pose_at
	.type sample_player_pose_at,@function
sample_player_pose_at:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdx
	mov r15, rsi
	lea rdx, [rsi + 1]
	xor esi, esi
	mov r12, rdi
	xor r14d, r14d
	call find_newest_snapshot_before
	xor ecx, ecx
.L13c993:
	cmp rcx, 27136
	je .L13c9bc
	mov rdx, qword ptr [r12 + rcx]
	cmp rdx, r15
	jbe .L13c9b3
	test r14, r14
	je .L13c9af
	cmp rdx, qword ptr [r14]
	jae .L13c9b3
.L13c9af:
	lea r14, [r12 + rcx]
.L13c9b3:
	add rcx, 3392
	jmp .L13c993
.L13c9bc:
	xor r12d, r12d
	test rax, rax
	je .L13ca2f
	test byte ptr [rax + 8], 16
	je .L13ca2f
	mov rsi, rax
	mov ecx, 160
	mov rdi, rbx
	add rsi, 96
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	push 1
	pop r12
	test r14, r14
	je .L13ca2f
	mov rcx, qword ptr [r14]
	mov rdx, qword ptr [rax]
	sub rcx, rdx
	cmp rcx, 600000
	ja .L13ca2f
	sub r15, rdx
	js .L13ca02
	vcvtsi2ss xmm0, xmm15, r15
	jmp .L13ca18
.L13ca02:
	mov rdx, r15
	and r15d, 1
	shr rdx
	or r15, rdx
	vcvtsi2ss xmm0, xmm15, r15
	vaddss xmm0, xmm0, xmm0
.L13ca18:
	vcvtsi2ss xmm1, xmm15, rcx
	mov rdi, rax
	mov rsi, r14
	mov rdx, rbx
	vdivss xmm0, xmm0, xmm1
	call blend_two_pose_snapshots
.L13ca2f:
	mov eax, r12d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size sample_player_pose_at, . - sample_player_pose_at
.endif

// Returns the latest of eight snapshots older than a time.
.ifndef FROM_C_find_newest_snapshot_before
	.section .text.find_newest_snapshot_before,"ax",@progbits
	.globl find_newest_snapshot_before
	.type find_newest_snapshot_before,@function
find_newest_snapshot_before:
	test rsi, rsi
	je .L13ca43
	mov rdx, qword ptr [rsi]
.L13ca43:
	xor eax, eax
	xor ecx, ecx
.L13ca47:
	cmp rcx, 27136
	je .L13ca75
	mov rsi, qword ptr [rdi + rcx]
	test rsi, rsi
	je .L13ca6c
	cmp rsi, rdx
	jae .L13ca6c
	test rax, rax
	je .L13ca68
	cmp rsi, qword ptr [rax]
	jbe .L13ca6c
.L13ca68:
	lea rax, [rdi + rcx]
.L13ca6c:
	add rcx, 3392
	jmp .L13ca47
.L13ca75:
	ret
	.size find_newest_snapshot_before, . - find_newest_snapshot_before
.endif

// Checks that two snapshots are valid and 20 to 600 ms apart.
.ifndef FROM_C_can_interpolate_snapshots
	.section .text.can_interpolate_snapshots,"ax",@progbits
	.globl can_interpolate_snapshots
	.type can_interpolate_snapshots,@function
can_interpolate_snapshots:
	test rdi, rdi
	sete cl
	test rsi, rsi
	sete dl
	xor eax, eax
	or dl, cl
	jne .L13cabc
	test byte ptr [rdi + 8], 33
	je .L13cabc
	mov ecx, dword ptr [rsi + 8]
	test cl, 33
	sete dl
	and ecx, 4
	shr ecx, 2
	or cl, dl
	jne .L13cabc
	mov rcx, qword ptr [rsi]
	sub rcx, qword ptr [rdi]
	cmp rcx, 20000
	jb .L13cabc
	xor eax, eax
	cmp rcx, 600001
	setb al
.L13cabc:
	ret
	.size can_interpolate_snapshots, . - can_interpolate_snapshots
.endif

// Predicts position and velocity from one snapshot's motion.
.ifndef FROM_C_extrapolate_from_snapshot
	.section .text.extrapolate_from_snapshot,"ax",@progbits
	.globl extrapolate_from_snapshot
	.type extrapolate_from_snapshot,@function
extrapolate_from_snapshot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	vmovaps xmm1, xmmword ptr [rdi + 80]
	vmovaps xmm0, xmmword ptr [rdi + 32]
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	vmulps xmm1, xmm1, xmmword ptr [rip + block_240d20]
	call multiply_quaternions
	call normalize_vector4
	vmovaps xmmword ptr [rbx], xmm0
	vmovaps xmm1, xmmword ptr [r15 + 16]
	vmovaps xmmword ptr [rbp - 48], xmm1
	vmovaps xmm1, xmmword ptr [r15 + 64]
	call rotate_vector_by_quaternion
	vmovaps xmm1, xmmword ptr [rbp - 48]
	vsubps xmm0, xmm1, xmm0
	vmovaps xmmword ptr [r14], xmm0
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size extrapolate_from_snapshot, . - extrapolate_from_snapshot
.endif

// Checks that a record's ped still has the same generation value.
.ifndef FROM_C_is_remote_body_still_valid
	.section .text.is_remote_body_still_valid,"ax",@progbits
	.globl is_remote_body_still_valid
	.type is_remote_body_still_valid,@function
is_remote_body_still_valid:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	lea rsi, [rbp - 12]
	call is_live_vehicle_pointer
	test eax, eax
	je .L13cbb3
	mov ecx, dword ptr [rbp - 12]
	xor eax, eax
	cmp ecx, dword ptr [rbx + 8]
	sete al
	jmp .L13cbb5
.L13cbb3:
	xor eax, eax
.L13cbb5:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_remote_body_still_valid, . - is_remote_body_still_valid
.endif

// Spreads per-player work over every fourth frame.
.ifndef FROM_C_is_player_turn_this_frame
	.section .text.is_player_turn_this_frame,"ax",@progbits
	.globl is_player_turn_this_frame
	.type is_player_turn_this_frame,@function
is_player_turn_this_frame:
	add edi, dword ptr [rip + online_update_counter]
	xor eax, eax
	test dil, 3
	sete al
	ret
	.size is_player_turn_this_frame, . - is_player_turn_this_frame
.endif

// Sets invincibility with reason 3 on a remote ped.
.ifndef FROM_C_set_ped_invincible_for_sync
	.section .text.set_ped_invincible_for_sync,"ax",@progbits
	.globl set_ped_invincible_for_sync
	.type set_ped_invincible_for_sync,@function
set_ped_invincible_for_sync:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rdx, qword ptr [rdi]
	mov rcx, qword ptr [rdi + 8]
	and qword ptr [rsp], 0
	mov r8d, esi
	push 3
	pop rsi
	mov edi, NATIVE_SET_ENTITY_VISIBLE
	xor r9d, r9d
	call call_native_with_arguments
	add rsp, 16
	pop rbp
	ret
	.size set_ped_invincible_for_sync, . - set_ped_invincible_for_sync
.endif

// Checks the player's vehicle is valid but has no live pose flag.
.ifndef FROM_C_is_player_pose_missing
	.section .text.is_player_pose_missing,"ax",@progbits
	.globl is_player_pose_missing
	.type is_player_pose_missing,@function
is_player_pose_missing:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call read_remote_car_pose
	test eax, eax
	je .L141a62
	movzx edi, bl
	call get_live_player_buffer
	test rax, rax
	je .L141a66
	mov eax, dword ptr [rax + 4248]
	not eax
	and eax, 1
	jmp .L141a69
.L141a62:
	xor eax, eax
	jmp .L141a69
.L141a66:
	push 1
	pop rax
.L141a69:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_player_pose_missing, . - is_player_pose_missing
.endif

// Sets an entity's heading through a native.
.ifndef FROM_C_set_ped_heading
	.section .text.set_ped_heading,"ax",@progbits
	.globl set_ped_heading
	.type set_ped_heading,@function
set_ped_heading:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovups xmm1, xmmword ptr [rdi]
	vmovd eax, xmm0
	lea rsi, [rbp - 32]
	vmovaps xmmword ptr [rsi], xmm1
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_HEADING
	call call_native_no_result_buffer
	add rsp, 32
	pop rbp
	ret
	.size set_ped_heading, . - set_ped_heading
.endif

// Gives a remote ped the movement task matching its speed and target.
.ifndef FROM_C_task_remote_ped_movement
	.section .text.task_remote_ped_movement,"ax",@progbits
	.globl task_remote_ped_movement
	.type task_remote_ped_movement,@function
task_remote_ped_movement:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	mov r15, rdi
	mov edi, dword ptr [rdi + 88]
	mov r14, rcx
	mov qword ptr [rbp - 104], rdx
	mov r12d, esi
	call get_weapon_table_group
	mov edi, r12d
	mov ebx, eax
	call get_weapon_table_group
	mov r13d, eax
	cmp eax, 9
	cmovae r13d, ebx
	cmp ebx, 8
	ja .L143e47
	vmovups xmm0, xmmword ptr [r15]
	lea rsi, [rbp - 96]
	mov qword ptr [rbp - 64], r15
	lea r15, [rbp - 256]
	vmovaps xmmword ptr [rsi], xmm0
	and qword ptr [rsi + 16], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r15], ymm0
	push 3
	pop rdx
	mov edi, NATIVE_GET_CURRENT_PED_WEAPON_ENTITY_INDEX
	mov rcx, r15
	vzeroupper
	call call_native_with_result
	mov rax, qword ptr [r15 + 8]
	or rax, qword ptr [r15]
	je .L143e43
	lea rdi, [rbp - 256]
	call get_entity_from_handle
	test rax, rax
	je .L143e43
	lea rsi, [rbp - 256]
	lea rcx, [rbp - 120]
	mov edi, NATIVE_GET_ENTITY_COORDS
	xor edx, edx
	xor r15d, r15d
	call call_native_vector_result
	lea rcx, [rbp - 120]
	vmovsd xmm0, qword ptr [r14]
	lea rax, [rbp - 256]
	vmovsd xmm1, qword ptr [rcx]
	vsubps xmm0, xmm0, xmm1
	vmulps xmm2, xmm0, xmm0
	vmovlps qword ptr [rax], xmm0
	vmovss xmm1, dword ptr [r14 + 8]
	vsubss xmm1, xmm1, dword ptr [rcx + 8]
	lea rcx, [rip + online_players_data_272f78]
	vmovshdup xmm2, xmm2
	vfmadd231ss xmm2, xmm0, xmm0
	vsqrtss xmm0, xmm2, xmm2
	vmovss dword ptr [rax + 8], xmm1
	vmulss xmm1, xmm1, xmm1
	mov eax, ebx
	movzx eax, byte ptr [rax + rcx]
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm1, xmm1, xmm1
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	vmaxss xmm1, xmm1, dword ptr [rip + int_240a60]
.L143e18:
	cmp r15, 3
	je .L143fd4
	vmovss xmm2, dword ptr [rbp + 4*r15 - 256]
	vdivss xmm2, xmm2, xmm1
	vfmadd213ss xmm2, xmm0, dword ptr [rbp + 4*r15 - 120]
	vmovss dword ptr [rbp + 4*r15 - 56], xmm2
	inc r15
	jmp .L143e18
.L143e43:
	mov r15, qword ptr [rbp - 64]
.L143e47:
	mov rax, qword ptr [rip + online_local_packet]
	inc dword ptr [rax + 8460]
	mov al, 1
.L143e56:
	mov rcx, qword ptr [rbp - 104]
	vmovsd xmm0, qword ptr [r14]
	vbroadcastss xmm4, dword ptr [rip + int_2402c0]
	vmovsd xmm1, qword ptr [rcx]
	vsubps xmm2, xmm0, xmm1
	vmulps xmm3, xmm2, xmm2
	vmovshdup xmm3, xmm3
	vfmadd231ss xmm3, xmm2, xmm2
	vsqrtss xmm3, xmm3, xmm3
	vmaxss xmm3, xmm3, dword ptr [rip + int_240a60]
	vbroadcastss xmm3, xmm3
	vdivps xmm2, xmm2, xmm3
	vbroadcastss xmm3, dword ptr [rip + int_240138]
	vfmadd213ps xmm3, xmm2, xmm1
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm1, xmm2, xmm1
	vmovshdup xmm2, xmm2
	vinsertps xmm1, xmm2, xmm1, 16
	vfmadd213ps xmm4, xmm1, xmm3
	vmovlps qword ptr [rbp - 96], xmm4
	vmovss xmm1, dword ptr [rcx + 8]
	vaddss xmm1, xmm1, dword ptr [rip + int_24091c]
	vmovss dword ptr [rbp - 88], xmm1
	and dword ptr [rbp - 84], 0
	vmovss xmm1, dword ptr [r14 + 8]
	test al, al
	je .L143f5d
.L143ee1:
	vxorps xmm2, xmm2, xmm2
	lea rsi, [rbp - 256]
	vmovups ymmword ptr [rsi + 32], ymm2
	vmovups ymmword ptr [rsi + 96], ymm2
	vmovups ymmword ptr [rsi + 64], ymm2
	push 1
	pop rax
	vmovaps xmm2, xmmword ptr [rbp - 96]
	mov qword ptr [rsi + 40], rax
	mov ecx, dword ptr [r15 + 88]
	mov qword ptr [rsi + 48], rcx
	mov qword ptr [rsi + 72], rax
	mov eax, 3212836864
	mov qword ptr [rsi + 80], rax
	vmovaps xmmword ptr [rsi], xmm2
	vmovlps qword ptr [rsi + 16], xmm0
	vmovss dword ptr [rsi + 24], xmm1
	and dword ptr [rsi + 28], 0
	push 16
	pop rdx
	mov edi, NATIVE_SHOOT_SINGLE_BULLET_BETWEEN_COORDS_IGNORE_ENTITY
	vzeroupper
	call call_native_no_result_buffer
	mov rax, qword ptr [rip + online_local_packet]
	inc dword ptr [rax + 8320]
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L143f5d:
	vmovsd xmm2, qword ptr [rbp - 56]
	vsubss xmm3, xmm1, dword ptr [rbp - 48]
	xor eax, eax
	vsubps xmm2, xmm0, xmm2
	vmulps xmm4, xmm2, xmm2
	vmovlps qword ptr [rbp - 256], xmm2
	vmovss dword ptr [rbp - 248], xmm3
	vmulss xmm3, xmm3, xmm3
	vmovshdup xmm4, xmm4
	vfmadd231ss xmm4, xmm2, xmm2
	vsqrtss xmm2, xmm4, xmm4
	vfmadd231ss xmm3, xmm2, xmm2
	vsqrtss xmm2, xmm3, xmm3
	vmovss xmm3, dword ptr [rip + int_240764]
	vmaxss xmm2, xmm2, dword ptr [rip + int_240a60]
.L143fab:
	cmp rax, 3
	je .L143ee1
	vmovss xmm4, dword ptr [rbp + 4*rax - 256]
	vdivss xmm4, xmm4, xmm2
	vfmadd213ss xmm4, xmm3, dword ptr [rbp + 4*rax - 56]
	vmovss dword ptr [rbp + 4*rax - 96], xmm4
	inc rax
	jmp .L143fab
.L143fd4:
	test r12d, r12d
	je .L143fec
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 256]
	mov edi, r13d
	call spawn_remote_throw_effect
.L143fec:
	mov r15, qword ptr [rbp - 64]
	xor eax, eax
	jmp .L143e56
	.size task_remote_ped_movement, . - task_remote_ped_movement
.endif

// Adds an entity and position to a sixteen-entry list.
.ifndef FROM_C_queue_position_fix
	.section .text.queue_position_fix,"ax",@progbits
	.globl queue_position_fix
	.type queue_position_fix,@function
queue_position_fix:
	mov rax, qword ptr [rip + online_sync_data]
	test rax, rax
	je .L144038
	mov ecx, dword ptr [rax + 1120]
	cmp rcx, 15
	ja .L144038
	imul rdx, rcx, 24
	inc ecx
	mov qword ptr [rax + rdx + 1128], rdi
	mov dword ptr [rax + 1120], ecx
	mov ecx, dword ptr [rsi + 8]
	mov dword ptr [rax + rdx + 1144], ecx
	mov rcx, qword ptr [rsi]
	mov qword ptr [rax + rdx + 1136], rcx
.L144038:
	ret
	.size queue_position_fix, . - queue_position_fix
.endif

// Adds an entity, position and heading to a sixteen-entry list.
.ifndef FROM_C_queue_heading_fix
	.section .text.queue_heading_fix,"ax",@progbits
	.globl queue_heading_fix
	.type queue_heading_fix,@function
queue_heading_fix:
	mov rax, qword ptr [rip + online_sync_data]
	test rax, rax
	je .L145f00
	mov ecx, dword ptr [rax + 1124]
	cmp rcx, 15
	ja .L145f00
	lea edx, [rcx + 1]
	imul rcx, rcx, 24
	mov dword ptr [rax + 1124], edx
	mov qword ptr [rax + rcx + 1512], rdi
	vmovss dword ptr [rax + rcx + 1532], xmm0
	mov rdx, qword ptr [rsi]
	mov qword ptr [rax + rcx + 1520], rdx
	mov edx, dword ptr [rsi + 8]
	mov dword ptr [rax + rcx + 1528], edx
.L145f00:
	ret
	.size queue_heading_fix, . - queue_heading_fix
.endif

// Calls a native to place an entity at a position.
.ifndef FROM_C_warp_remote_ped
	.section .text.warp_remote_ped,"ax",@progbits
	.globl warp_remote_ped
	.type warp_remote_ped,@function
warp_remote_ped:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rdi]
	lea rax, [rbp - 64]
	vmovaps xmmword ptr [rax], xmm0
	vmovss xmm0, dword ptr [rip + int_2404fc]
	vmovups ymmword ptr [rax + 32], ymm0
	vmovss xmm0, dword ptr [rsi + 8]
	vmovsd xmm1, qword ptr [rsi]
	vmovsd qword ptr [rax + 16], xmm1
	vmovss dword ptr [rax + 24], xmm0
	and dword ptr [rax + 28], 0
	push 8
	pop rdx
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rsi, rax
	vzeroupper
	call call_native_no_result_buffer
	add rsp, 64
	pop rbp
	ret
	.size warp_remote_ped, . - warp_remote_ped
.endif

// Calls an entity native only when a check passes.
.ifndef FROM_C_call_native_if_allowed
	.section .text.call_native_if_allowed,"ax",@progbits
	.globl call_native_if_allowed
	.type call_native_if_allowed,@function
call_native_if_allowed:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	vmovups xmm0, xmmword ptr [rdi]
	mov rbx, rsi
	vmovaps xmmword ptr [rbp - 32], xmm0
	mov qword ptr [rbp - 16], rdx
	call require_task_support
	test eax, eax
	je .L14603b
	lea rsi, [rbp - 32]
	push 3
	pop rdx
	mov rdi, rbx
	call call_native_no_result_buffer
.L14603b:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size call_native_if_allowed, . - call_native_if_allowed
.endif

// Orders a remote ped to move to a point at speed 1 to 3.
.ifndef FROM_C_task_ped_go_to_point_146042
	.section .text.task_ped_go_to_point_146042,"ax",@progbits
	.globl task_ped_go_to_point_146042
	.type task_ped_go_to_point_146042,@function
task_ped_go_to_point_146042:
	push rbp
	mov rbp, rsp
	sub rsp, 176
	vmovups xmm2, xmmword ptr [rdi]
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	vmovaps xmmword ptr [rbp - 176], xmm2
	vmovsd xmm2, qword ptr [rsi]
	vmovsd qword ptr [rbp - 80], xmm2
	vmovss xmm2, dword ptr [rsi + 8]
	vmovss dword ptr [rbp - 72], xmm2
	vmovss xmm2, dword ptr [rip + int_2407dc]
	and dword ptr [rbp - 68], 0
	vminss xmm2, xmm2, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vblendvps xmm0, xmm2, xmm3, xmm0
	vmovsd xmm2, qword ptr [rip + online_players_block_241190]
	vmovss dword ptr [rbp - 64], xmm0
	vmovsd qword ptr [rbp - 56], xmm2
	vmovss dword ptr [rbp - 48], xmm1
	push 36
	pop rax
.L1460ae:
	and dword ptr [rbp + rax - 80], 0
	add rax, 4
	cmp rax, 80
	jne .L1460ae
	or dword ptr [rbp - 60], -1
	vmovups ymm0, ymmword ptr [rbp - 48]
	vmovups ymm1, ymmword ptr [rbp - 32]
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymmword ptr [rbp - 112], ymm1
	vmovups ymm1, ymmword ptr [rbp - 80]
	vmovups ymmword ptr [rbp - 160], ymm1
	vzeroupper
	call require_task_support
	test eax, eax
	je .L146102
	lea rsi, [rbp - 176]
	push 12
	pop rdx
	mov edi, NATIVE_TASK_GO_STRAIGHT_TO_COORD
	call call_native_no_result_buffer
.L146102:
	add rsp, 176
	pop rbp
	ret
	.size task_ped_go_to_point_146042, . - task_ped_go_to_point_146042
.endif

// Unsure: calls two natives in turn with a ped and one value.
.ifndef FROM_C_reset_ped_task_value
	.section .text.reset_ped_task_value,"ax",@progbits
	.globl reset_ped_task_value
	.type reset_ped_task_value,@function
reset_ped_task_value:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	vmovups xmm0, xmmword ptr [rdi]
	lea rbx, [rbp - 48]
	mov eax, esi
	vmovaps xmmword ptr [rbx], xmm0
	mov qword ptr [rbx + 16], rax
	push 3
	pop r14
	mov edi, NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH
	mov rsi, rbx
	mov edx, r14d
	call call_native_no_result_buffer
	mov edi, NATIVE_SET_PED_RELATIONSHIP_GROUP_DEFAULT_HASH
	mov rsi, rbx
	mov edx, r14d
	call call_native_no_result_buffer
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size reset_ped_task_value, . - reset_ped_task_value
.endif

// Looks up a player's color and name, using a number when there is no name.
.ifndef FROM_C_fill_player_tag_info
	.section .text.fill_player_tag_info,"ax",@progbits
	.globl fill_player_tag_info
	.type fill_player_tag_info,@function
fill_player_tag_info:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	mov r15, rdi
	push 36
	pop r12
	xor r13d, r13d
.L14cacd:
	mov r14, qword ptr [r15 + 160]
	test r14, r14
	je .L14cb1d
	cmp r13, 64
	jae .L14cb1d
	mov al, byte ptr [r14 + r12 - 20]
	cmp al, byte ptr [rbx]
	jne .L14cb14
	lea rsi, [r14 + r12]
	lea rdi, [rbx + 64]
	call copy_name_capped
	movzx eax, byte ptr [r14 + r12 - 15]
	movzx ecx, byte ptr [r14 + r12 - 14]
	movzx edx, byte ptr [r14 + r12 - 13]
	shl eax, 16
	shl ecx, 8
	or ecx, eax
	or edx, ecx
	mov dword ptr [rbx + 8], edx
.L14cb14:
	inc r13
	add r12, 48
	jmp .L14cacd
.L14cb1d:
	lea rax, [rbx + 64]
	cmp byte ptr [rax], 0
	je .L14cb35
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14cb35:
	mov byte ptr [rbx + 64], 35
	movzx esi, byte ptr [rbx]
	add rbx, 65
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_number_text
	.size fill_player_tag_info, . - fill_player_tag_info
.endif

// Returns a matching player's position and two status bytes.
.ifndef FROM_C_get_player_marker_data
	.section .text.get_player_marker_data,"ax",@progbits
	.globl get_player_marker_data
	.type get_player_marker_data,@function
get_player_marker_data:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rcx
	mov r15, rdx
	mov rbx, rsi
	call find_remote_player_record
	xor r12d, r12d
	test rax, rax
	je .L14cc01
	mov r13, rax
	mov rax, qword ptr [rip + online_player_table]
	mov rdi, r13
	mov rsi, qword ptr [rax + 12816]
	call is_remote_body_valid
	test eax, eax
	je .L14cc01
	movzx eax, byte ptr [r13 + 266]
	mov rsi, rbx
	mov dword ptr [r15], eax
	movzx eax, byte ptr [r13 + 30]
	mov dword ptr [r14], eax
	mov rdi, qword ptr [r13 + 16]
	call get_entity_coords_3d
	push 1
	pop r12
.L14cc01:
	mov eax, r12d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_player_marker_data, . - get_player_marker_data
.endif

// Finds the slot of a player id, or a free one.
.ifndef FROM_C_find_player_slot_index
	.section .text.find_player_slot_index,"ax",@progbits
	.globl find_player_slot_index
	.type find_player_slot_index,@function
find_player_slot_index:
	mov rdx, qword ptr [rip + online_blip_records]
	add rdx, 82
	push -1
	pop rcx
	xor eax, eax
.L14d916:
	cmp rax, 32
	je .L14d937
	cmp byte ptr [rdx], 0
	je .L14d929
	cmp byte ptr [rdx - 2], dil
	je .L14d942
	jmp .L14d92e
.L14d929:
	test ecx, ecx
	cmovs ecx, eax
.L14d92e:
	inc rax
	add rdx, 12
	jmp .L14d916
.L14d937:
	mov eax, ecx
	sar eax, 31
	andn eax, eax, ecx
	ret
.L14d942:
	ret
	.size find_player_slot_index, . - find_player_slot_index
.endif

// Unsure: resolves the chosen target (self, player by index) to a player value.
.ifndef FROM_C_resolve_wanted_target
	.section .text.resolve_wanted_target,"ax",@progbits
	.globl resolve_wanted_target
	.type resolve_wanted_target,@function
resolve_wanted_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rbx, rdx
	mov r12d, esi
	cmp edi, 2
	jne .L1603f9
	cmp dword ptr [rip + wanted_target_player_choice], 0
	mov edi, r12d
	jle .L1603ea
	mov eax, dword ptr [rip + wanted_target_player_choice]
	mov edi, r12d
	cmp eax, 50
	jg .L1603ea
	mov edi, dword ptr [rip + wanted_target_player_choice]
	dec edi
.L1603ea:
	call get_bodyguard_slot
	mov r15, rax
	test r12d, r12d
	jne .L16041b
	jmp .L160432
.L1603f9:
	mov r14d, edi
	push -1
	pop rdi
	call get_bodyguard_handle
	test r14d, r14d
	je .L16048e
	mov r15, rax
	test r12d, r12d
	je .L160432
	cmp r14d, 1
	je .L160489
.L16041b:
	xor r14d, r14d
	cmp dword ptr [rip + wanted_target_player_choice], 0
	jne .L1604af
	test r15, r15
	jne .L160437
	jmp .L1604af
.L160432:
	test r15, r15
	je .L160489
.L160437:
	mov rdi, r15
	call get_entity_from_handle
	xor r14d, r14d
	test rax, rax
	je .L1604af
	mov rdi, rax
	mov r12, rax
	call is_ped_safe_to_use
	test eax, eax
	je .L1604af
	mov r12, qword ptr [r12 + 32]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L1604af
	cmp dword ptr [r12 + 612], 4138141302
	jne .L1604af
	mov rax, qword ptr [r15]
	mov qword ptr [rbx], rax
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [rbx + 8], rax
	push 1
	pop r14
	jmp .L1604af
.L160489:
	xor r14d, r14d
	jmp .L1604af
.L16048e:
	xor r14d, r14d
	test r12d, r12d
	jne .L1604af
	call get_player_inventory
	test rax, rax
	je .L1604af
	lea rsi, [rbp - 44]
	mov rdi, rbx
	call get_player_position
	mov r14d, eax
.L1604af:
	mov eax, r14d
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size resolve_wanted_target, . - resolve_wanted_target
.endif
