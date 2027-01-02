// The exact code of menu/math.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Computes the angle of a vector with a polynomial approximation.
.ifndef FROM_C_atan2_approx
	.section .text.atan2_approx,"ax",@progbits
	.globl atan2_approx
	.type atan2_approx,@function
atan2_approx:
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vxorps xmm3, xmm1, xmm2
	vxorps xmm2, xmm0, xmm2
	vmaxss xmm4, xmm2, xmm0
	vmaxss xmm3, xmm3, xmm1
	vxorps xmm2, xmm2, xmm2
	vmaxss xmm5, xmm3, xmm4
	vucomiss xmm5, xmm2
	jne .L3f1b
	jnp .L3faa
.L3f1b:
	vminss xmm2, xmm4, xmm3
	vmovss xmm6, dword ptr [rip + math_int_23fc00]
	vcmpltss xmm3, xmm3, xmm4
	vxorps xmm4, xmm4, xmm4
	vdivss xmm2, xmm2, xmm5
	vcmpltss xmm1, xmm1, xmm4
	vcmpltss xmm0, xmm0, xmm4
	vmulss xmm5, xmm2, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0xb1,0xca,0x23,0x00
.else
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0x31,0xce,0x23,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0x24,0xca,0x23,0x00
.else
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0xa4,0xcd,0x23,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0x63,0xc6,0x23,0x00
.else
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0xe7,0xc9,0x23,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0x5e,0xc6,0x23,0x00
.else
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0xe2,0xc9,0x23,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0x59,0xc6,0x23,0x00
.else
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0xdd,0xc9,0x23,0x00
.endif
	vmovss xmm5, dword ptr [rip + int_240348]
	vmulss xmm2, xmm2, xmm6
	vsubss xmm5, xmm5, xmm2
	vblendvps xmm2, xmm2, xmm5, xmm3
	vmovss xmm3, dword ptr [rip + int_240844]
	vsubss xmm3, xmm3, xmm2
	vblendvps xmm1, xmm2, xmm3, xmm1
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vxorps xmm2, xmm1, xmm2
	vblendvps xmm2, xmm1, xmm2, xmm0
.L3faa:
	vmovaps xmm0, xmm2
	ret
	.size atan2_approx, . - atan2_approx
.endif

// Stores three words and a float as one four-part vector.
.ifndef FROM_C_store_vector_with_w
	.section .text.store_vector_with_w,"ax",@progbits
	.globl store_vector_with_w
	.type store_vector_with_w,@function
store_vector_with_w:
	vmovss xmm1, dword ptr [rsi]
	vmovss dword ptr [rdi], xmm1
	vmovss xmm1, dword ptr [rsi + 4]
	vmovss dword ptr [rdi + 4], xmm1
	vmovss xmm1, dword ptr [rsi + 8]
	vmovss dword ptr [rdi + 8], xmm1
	vmovss dword ptr [rdi + 12], xmm0
	ret
	.size store_vector_with_w, . - store_vector_with_w
.endif

// Returns the dot product of two 3D vectors.
.ifndef FROM_C_dot_product_3d
	.section .text.dot_product_3d,"ax",@progbits
	.globl dot_product_3d
	.type dot_product_3d,@function
dot_product_3d:
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	vmulss xmm1, xmm1, dword ptr [rsi + 4]
	vfmadd231ss xmm1, xmm0, dword ptr [rsi]
	vmovss xmm0, dword ptr [rdi + 8]
	vfmadd132ss xmm0, xmm1, dword ptr [rsi + 8]
	ret
	.globl inside_3ff0
inside_3ff0:
	cmp dword ptr [rip + int_2cd648], 0
	je .L3fff
	mov eax, 152
	ret
.L3fff:
	mov eax, GAME_CODE_6858C10
	jmp rax
	.globl inside_4006
inside_4006:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp dword ptr [rip + int_2cd648], 0
	mov rbx, rsi
	je .L4052
	mov eax, GAME_CODE_1D624D0
	mov rsi, rbx
	call rax
	mov rax, qword ptr [GAME_EAB75D0]
	mov qword ptr [rbx + 1776], rax
	or qword ptr [rbx + 1800], 8
	mov word ptr [rbx + 1824], 18431
	mov word ptr [rbx + 1826], 1
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L4052:
	mov eax, GAME_CODE_6858D40
	mov rsi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp rax
	.globl inside_4062
inside_4062:
	cmp qword ptr [rdi + 1888], 0
	je .L4073
	mov eax, GAME_CODE_18A7CE0
	jmp rax
.L4073:
	ret
	.size dot_product_3d, . - dot_product_3d
.endif

// Scales a 4D vector to unit length, or returns zero.
.ifndef FROM_C_normalize_vector4
	.section .text.normalize_vector4,"ax",@progbits
	.globl normalize_vector4
	.type normalize_vector4,@function
normalize_vector4:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 16], xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + math_int_23fcb0]
	ja .Ld80c8
	vxorps xmm0, xmm0, xmm0
	jmp .Ld80da
.Ld80c8:
	vsqrtss xmm0, xmm0, xmm0
	vmovaps xmm1, xmmword ptr [rbp - 16]
	vbroadcastss xmm0, xmm0
	vdivps xmm0, xmm1, xmm0
.Ld80da:
	add rsp, 16
	pop rbp
	ret
	.size normalize_vector4, . - normalize_vector4
.endif

// Combines two quaternion rotations.
.ifndef FROM_C_multiply_quaternions
	.section .text.multiply_quaternions,"ax",@progbits
	.globl multiply_quaternions
	.type multiply_quaternions,@function
multiply_quaternions:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	vshufps xmm2, xmm1, xmm1, 255
	vshufps xmm3, xmm0, xmm0, 255
	vmovaps xmmword ptr [rbp - 48], xmm1
	vmovaps xmmword ptr [rbp - 32], xmm0
	vmulps xmm2, xmm0, xmm2
	vfmadd231ps xmm2, xmm1, xmm3
	vmovaps xmmword ptr [rbp - 16], xmm2
	call cross_product
	vaddps xmm0, xmm0, xmmword ptr [rbp - 16]
	vmovaps xmm1, xmmword ptr [rbp - 48]
	vmovaps xmmword ptr [rbp - 16], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 32]
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	call dot_product_4d
	vmovaps xmm1, xmmword ptr [rbp - 16]
	vinsertps xmm0, xmm1, xmm0, 48
	add rsp, 48
	pop rbp
	ret
	.size multiply_quaternions, . - multiply_quaternions
.endif

// Rotates a vector by a quaternion.
.ifndef FROM_C_rotate_vector_by_quaternion
	.section .text.rotate_vector_by_quaternion,"ax",@progbits
	.globl rotate_vector_by_quaternion
	.type rotate_vector_by_quaternion,@function
rotate_vector_by_quaternion:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovaps xmmword ptr [rbp - 16], xmm1
	vmovaps xmmword ptr [rbp - 32], xmm0
	call cross_product
	vaddps xmm1, xmm0, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 32]
	vshufps xmm2, xmm0, xmm0, 255
	vfmadd213ps xmm2, xmm1, xmmword ptr [rbp - 16]
	vmovaps xmmword ptr [rbp - 16], xmm2
	call cross_product
	vaddps xmm0, xmm0, xmmword ptr [rbp - 16]
	add rsp, 32
	pop rbp
	ret
	.size rotate_vector_by_quaternion, . - rotate_vector_by_quaternion
.endif

// Returns the dot product of two 4D vectors.
.ifndef FROM_C_dot_product_4d
	.section .text.dot_product_4d,"ax",@progbits
	.globl dot_product_4d
	.type dot_product_4d,@function
dot_product_4d:
	vmulps xmm0, xmm0, xmm1
	vhaddps xmm1, xmm0, xmm0
	vshufpd xmm2, xmm0, xmm0, 1
	vshufps xmm0, xmm0, xmm0, 255
	vaddss xmm1, xmm2, xmm1
	vaddss xmm0, xmm0, xmm1
	ret
	.size dot_product_4d, . - dot_product_4d
.endif

// Blends between two rotations along the shortest way.
.ifndef FROM_C_slerp_quaternions
	.section .text.slerp_quaternions,"ax",@progbits
	.globl slerp_quaternions
	.type slerp_quaternions,@function
slerp_quaternions:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	vmovaps xmmword ptr [rbp - 64], xmm2
	vmovaps xmmword ptr [rbp - 48], xmm0
	vmovaps xmmword ptr [rbp - 32], xmm1
	call dot_product_4d
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vxorps xmm1, xmm0, xmm2
	vucomiss xmm1, xmm0
	ja .Ld8524
	vmovaps xmm3, xmmword ptr [rbp - 32]
	jmp .Ld852d
.Ld8524:
	vmovaps xmm3, xmmword ptr [rbp - 32]
	vxorps xmm3, xmm3, xmm2
.Ld852d:
	vmaxss xmm0, xmm1, xmm0
	xor ebx, ebx
.Ld8533:
	vmovss xmm1, dword ptr [rip + int_2402cc]
	vucomiss xmm1, xmm0
	jbe .Ld85b0
	cmp ebx, 3
	jae .Ld85b0
	vaddps xmm0, xmm3, xmmword ptr [rbp - 48]
	vmovaps xmmword ptr [rbp - 32], xmm3
	call normalize_vector4
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vaddss xmm3, xmm1, xmm1
	vucomiss xmm3, dword ptr [rip + int_23fd10]
	vaddss xmm2, xmm3, dword ptr [rip + int_23ffc8]
	vmovaps xmm1, xmm0
	jb .Ld8579
	vmovaps xmm1, xmmword ptr [rbp - 32]
.Ld8579:
	jb .Ld8580
	vmovaps xmmword ptr [rbp - 48], xmm0
.Ld8580:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vcmpnless xmm0, xmm0, xmm3
	vblendvps xmm0, xmm2, xmm3, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 48]
	vmovaps xmmword ptr [rbp - 32], xmm1
	call dot_product_4d
	vmovaps xmm3, xmmword ptr [rbp - 32]
	inc ebx
	jmp .Ld8533
.Ld85b0:
	vmovaps xmm2, xmmword ptr [rbp - 48]
	vbroadcastss xmm1, dword ptr [rbp - 64]
	vsubps xmm0, xmm3, xmm2
	vfmadd213ps xmm0, xmm1, xmm2
	add rsp, 56
	pop rbx
	pop rbp
	jmp normalize_vector4
	.size slerp_quaternions, . - slerp_quaternions
.endif

// Returns the cross product of two vectors.
.ifndef FROM_C_cross_product
	.section .text.cross_product,"ax",@progbits
	.globl cross_product
	.type cross_product,@function
cross_product:
	vshufps xmm3, xmm0, xmm0, 201
	vshufps xmm2, xmm1, xmm1, 201
	vmulps xmm1, xmm1, xmm3
	vfmsub231ps xmm1, xmm0, xmm2
	vshufps xmm0, xmm1, xmm1, 201
	ret
	.size cross_product, . - cross_product
.endif

// Builds a rotation from a forward and an up direction.
.ifndef FROM_C_make_quaternion_from_axes
	.section .text.make_quaternion_from_axes,"ax",@progbits
	.globl make_quaternion_from_axes
	.type make_quaternion_from_axes,@function
make_quaternion_from_axes:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	vmovaps xmmword ptr [rbp - 16], xmm1
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 48], xmm0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	call get_rotation_between_vectors
	vmovaps xmm1, xmmword ptr [rip + block_241970]
	vmovaps xmmword ptr [rbp - 64], xmm0
	call rotate_vector_by_quaternion
	vmovaps xmmword ptr [rbp - 32], xmm0
	vmovaps xmm1, xmmword ptr [rbp - 16]
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + math_int_240178]
	vmovaps xmm0, xmmword ptr [rbp - 48]
	jbe .Ld8f05
	vmovaps xmm0, xmmword ptr [rbp - 32]
	vmovaps xmm1, xmmword ptr [rbp - 16]
	call get_rotation_between_vectors
.Ld8f05:
	vmovaps xmm1, xmmword ptr [rbp - 64]
	call multiply_quaternions
	add rsp, 64
	pop rbp
	jmp normalize_vector4
	.size make_quaternion_from_axes, . - make_quaternion_from_axes
.endif

// Returns the quaternion that turns one direction into another.
.ifndef FROM_C_get_rotation_between_vectors
	.section .text.get_rotation_between_vectors,"ax",@progbits
	.globl get_rotation_between_vectors
	.type get_rotation_between_vectors,@function
get_rotation_between_vectors:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	vmovaps xmmword ptr [rbp - 32], xmm0
	vmovaps xmmword ptr [rbp - 48], xmm1
	call dot_product_4d
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm0, dword ptr [rip + int_240a20]
	jbe .Ld9122
	vmovaps xmmword ptr [rbp - 16], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 32]
	vmovaps xmm1, xmmword ptr [rbp - 48]
	call cross_product
	vinsertps xmm0, xmm0, dword ptr [rbp - 16], 48
	add rsp, 48
	pop rbp
	jmp normalize_vector4
.Ld9122:
	vmovaps xmm0, xmmword ptr [rip + block_241970]
	add rsp, 48
	pop rbp
	ret
	.size get_rotation_between_vectors, . - get_rotation_between_vectors
.endif

// Tells whether a float is neither infinite nor NaN.
.ifndef FROM_C_is_finite_float
	.section .text.is_finite_float,"ax",@progbits
	.globl is_finite_float
	.type is_finite_float,@function
is_finite_float:
	vmovd ecx, xmm0
	xor eax, eax
	and ecx, 2147483647
	cmp ecx, 2139095040
	setl al
	ret
	.size is_finite_float, . - is_finite_float
.endif

// Returns a random number from a self-seeded xorshift generator.
.ifndef FROM_C_get_random_number
	.section .text.get_random_number,"ax",@progbits
	.globl get_random_number
	.type get_random_number,@function
get_random_number:
	mov rax, qword ptr [rip + random_number_state]
	test rax, rax
	jne .Ldff77
	push rbp
	mov rbp, rsp
	lea rax, [rip + clock_gettime_function]
	movabs rcx, -7046029254386353131
	imul rcx, rbp
	xor rcx, qword ptr [rax]
	mov rax, qword ptr [rip + loader_arguments]
	xor rcx, qword ptr [rax + 24]
	mov rax, qword ptr [rip + loader_arguments]
	xor rcx, qword ptr [rax + 256]
	mov eax, dword ptr [rip + menu_frame_counter]
	xor rax, rcx
	or rax, 1
	pop rbp
.Ldff77:
	mov rcx, rax
	shl rcx, 13
	xor rcx, rax
	mov rdx, rcx
	shr rdx, 7
	xor rdx, rcx
	mov rax, rdx
	shl rax, 17
	xor rax, rdx
	mov qword ptr [rip + random_number_state], rax
	shr rax, 11
	ret
	.size get_random_number, . - get_random_number
.endif

// Computes a cosine with a polynomial series.
.ifndef FROM_C_cos_approx
	.section .text.cos_approx,"ax",@progbits
	.globl cos_approx
	.type cos_approx,@function
cos_approx:
	vmulss xmm0, xmm0, xmm0
	vdivss xmm1, xmm0, dword ptr [rip + int_240370]
	vdivss xmm3, xmm0, dword ptr [rip + math_int_240b1c]
	vdivss xmm5, xmm0, dword ptr [rip + int_23ffd8]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vdivss xmm4, xmm0, dword ptr [rip + int_2402e4]
	vmulss xmm0, xmm0, dword ptr [rip + int_24022c]
	vaddss xmm1, xmm1, xmm2
	vfmadd213ss xmm3, xmm1, xmm2
	vfmadd213ss xmm5, xmm3, xmm2
	vfmadd213ss xmm4, xmm5, xmm2
	vfmadd213ss xmm0, xmm4, xmm2
	ret
	.size cos_approx, . - cos_approx
.endif

// Computes sine and cosine of an angle.
.ifndef FROM_C_sin_cos_approx
	.section .text.sin_cos_approx,"ax",@progbits
	.globl sin_cos_approx
	.type sin_cos_approx,@function
sin_cos_approx:
	vdivss xmm1, xmm0, dword ptr [rip + int_23fc04]
	vbroadcastss xmm3, dword ptr [rip + int_240138]
	vbroadcastss xmm4, dword ptr [rip + int_24022c]
	vxorps xmm2, xmm2, xmm2
	vcmpless xmm2, xmm2, xmm1
	vblendvps xmm2, xmm4, xmm3, xmm2
	vaddss xmm1, xmm1, xmm2
	vcvttps2dq xmm1, xmm1
	vcvtdq2ps xmm1, xmm1
	vmulss xmm1, xmm1, dword ptr [rip + int_23fd6c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x7c,0x4d,0x15,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0xcf,0x4f,0x15,0x00
.endif
	vucomiss xmm1, dword ptr [rip + int_240348]
	jbe .Lebadc
	vmovss xmm0, dword ptr [rip + int_240844]
	jmp .Lebaf2
.Lebadc:
	vmovss xmm0, dword ptr [rip + int_240258]
	vucomiss xmm0, xmm1
	jbe .Lebb00
	vmovss xmm0, dword ptr [rip + int_240560]
.Lebaf2:
	vsubss xmm1, xmm0, xmm1
	vmovss xmm0, dword ptr [rip + int_23ffc8]
	jmp .Lebb08
.Lebb00:
	vmovss xmm0, dword ptr [rip + int_23fd10]
.Lebb08:
	vmulss xmm2, xmm1, xmm1
	vdivss xmm3, xmm2, dword ptr [rip + math_int_2407ac]
	vdivss xmm5, xmm2, dword ptr [rip + int_240a88]
	vmovss xmm4, dword ptr [rip + int_23fd10]
	vdivss xmm6, xmm2, dword ptr [rip + int_23ffd8]
	vaddss xmm3, xmm3, xmm4
	vfmadd213ss xmm5, xmm3, xmm4
	vdivss xmm3, xmm2, dword ptr [rip + math_int_2402f8]
	vfmadd213ss xmm3, xmm5, xmm4
	vdivss xmm5, xmm2, dword ptr [rip + int_240500]
	vfmadd213ss xmm5, xmm3, xmm4
	vdivss xmm3, xmm2, dword ptr [rip + int_23fc94]
	vfmadd213ss xmm3, xmm5, xmm4
	vdivss xmm5, xmm2, dword ptr [rip + int_2402e4]
	vmulss xmm1, xmm1, xmm3
	vdivss xmm3, xmm2, dword ptr [rip + math_int_240b1c]
	vmovss dword ptr [rdi], xmm1
	vdivss xmm1, xmm2, dword ptr [rip + int_240370]
	vmulss xmm2, xmm2, dword ptr [rip + int_24022c]
	vaddss xmm1, xmm1, xmm4
	vfmadd213ss xmm3, xmm1, xmm4
	vfmadd213ss xmm6, xmm3, xmm4
	vfmadd213ss xmm5, xmm6, xmm4
	vfmadd213ss xmm2, xmm5, xmm4
	vmulss xmm0, xmm0, xmm2
	vmovss dword ptr [rsi], xmm0
	ret
	.size sin_cos_approx, . - sin_cos_approx
.endif

// Returns a random number below a limit.
.ifndef FROM_C_get_random_below
	.section .text.get_random_below,"ax",@progbits
	.globl get_random_below
	.type get_random_below,@function
get_random_below:
	mov eax, dword ptr [rip + outfit_random_state]
	mov ecx, eax
	shl ecx, 13
	xor ecx, eax
	mov edx, ecx
	shr edx, 17
	xor edx, ecx
	mov eax, edx
	shl eax, 5
	xor eax, edx
	mov dword ptr [rip + outfit_random_state], eax
	test edi, edi
	je .Lefe93
	xor edx, edx
	div edi
	mov eax, edx
	ret
.Lefe93:
	xor eax, eax
	ret
	.size get_random_below, . - get_random_below
.endif

// Unsure: combines three bit masks into one.
.ifndef FROM_C_majority_of_three_bits
	.section .text.majority_of_three_bits,"ax",@progbits
	.globl majority_of_three_bits
	.type majority_of_three_bits,@function
majority_of_three_bits:
	xor edi, esi
	xor esi, edx
	andn eax, esi, edi
	xor eax, edx
	ret
	.size majority_of_three_bits, . - majority_of_three_bits
.endif

// Returns a xorshift random number below a limit.
.ifndef FROM_C_get_random_below_1049e0
	.section .text.get_random_below_1049e0,"ax",@progbits
	.globl get_random_below_1049e0
	.type get_random_below_1049e0,@function
get_random_below_1049e0:
	mov eax, dword ptr [rip + vehicle_mod_random_state]
	mov ecx, eax
	shl ecx, 13
	xor ecx, eax
	mov edx, ecx
	shr edx, 17
	xor edx, ecx
	mov eax, edx
	shl eax, 5
	xor eax, edx
	mov dword ptr [rip + vehicle_mod_random_state], eax
	test edi, edi
	je .L104a0c
	xor edx, edx
	div edi
	mov eax, edx
	ret
.L104a0c:
	xor eax, eax
	ret
	.size get_random_below_1049e0, . - get_random_below_1049e0
.endif

// Returns the distance between two 3D points.
.ifndef FROM_C_get_distance_between_points
	.section .text.get_distance_between_points,"ax",@progbits
	.globl get_distance_between_points
	.type get_distance_between_points,@function
get_distance_between_points:
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	vmovss xmm2, dword ptr [rdi + 8]
	vsubss xmm1, xmm1, dword ptr [rsi + 4]
	vsubss xmm0, xmm0, dword ptr [rsi]
	vsubss xmm2, xmm2, dword ptr [rsi + 8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vsqrtss xmm0, xmm1, xmm1
	ret
	.size get_distance_between_points, . - get_distance_between_points
.endif

// Turns a matrix into position and Euler angles in degrees.
.ifndef FROM_C_decompose_matrix_to_transform
	.section .text.decompose_matrix_to_transform,"ax",@progbits
	.globl decompose_matrix_to_transform
	.type decompose_matrix_to_transform,@function
decompose_matrix_to_transform:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	vmovsd xmm0, qword ptr [rdi + 48]
	vmovsd xmm1, qword ptr [rsi + 48]
	lea rax, [rbp - 192]
	lea r14, [rbp - 176]
	xor r15d, r15d
	xor r13d, r13d
	mov qword ptr [rbp - 120], rcx
	mov qword ptr [rbp - 96], rdx
	mov qword ptr [rbp - 128], rdi
	mov qword ptr [rbp - 80], rsi
	vsubps xmm0, xmm0, xmm1
	vmovlps qword ptr [rax], xmm0
	vmovss xmm0, dword ptr [rdi + 56]
	vsubss xmm0, xmm0, dword ptr [rsi + 56]
	vmovss dword ptr [rax + 8], xmm0
.L1068da:
	cmp r15, 3
	je .L1069c1
	mov rbx, r15
	shl rbx, 4
	add rbx, qword ptr [rbp - 80]
	mov rdi, rbx
	mov rsi, rbx
	call dot_product_3d_106b1c
	vsqrtss xmm2, xmm0, xmm0
	vmovss xmm1, dword ptr [rip + int_240918]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm2, xmm1
	vmovss dword ptr [rbp - 44], xmm2
	jbe .L106929
	lea rdi, [rbp - 192]
	mov rsi, rbx
	call dot_product_3d_106b1c
	vdivss xmm0, xmm0, dword ptr [rbp - 44]
.L106929:
	mov rax, qword ptr [rbp - 96]
	mov r12, qword ptr [rbp - 128]
	mov qword ptr [rbp - 56], r15
	vmovss dword ptr [rax + 4*r15], xmm0
	xor r15d, r15d
.L10693e:
	cmp r15, 36
	je .L1069ad
	mov rdi, r12
	mov rsi, r12
	call dot_product_3d_106b1c
	vmovss xmm1, dword ptr [rip + int_240918]
	vmovss xmm2, dword ptr [rbp - 44]
	vucomiss xmm2, xmm1
	jbe .L10698c
	vsqrtss xmm0, xmm0, xmm0
	vucomiss xmm0, xmm1
	jbe .L10698c
	mov rdi, r12
	mov rsi, rbx
	vmovss dword ptr [rbp - 112], xmm0
	call dot_product_3d_106b1c
	vmovss xmm1, dword ptr [rbp - 112]
	vmulss xmm1, xmm1, dword ptr [rbp - 44]
	vdivss xmm0, xmm0, xmm1
	jmp .L10699d
.L10698c:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	cmp r13, r15
	je .L10699d
	vxorps xmm0, xmm0, xmm0
.L10699d:
	vmovss dword ptr [r14 + r15], xmm0
	add r12, 16
	add r15, 12
	jmp .L10693e
.L1069ad:
	mov r15, qword ptr [rbp - 56]
	add r14, 4
	add r13, 12
	inc r15
	jmp .L1068da
.L1069c1:
	vmovss xmm1, dword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rbp - 164]
	vmovss xmm0, dword ptr [rbp - 156]
	vmovss dword ptr [rbp - 56], xmm1
	vmulss xmm1, xmm1, xmm1
	vmovaps xmmword ptr [rbp - 96], xmm2
	vfmadd231ss xmm1, xmm2, xmm2
	vsqrtss xmm1, xmm1, xmm1
	vmovss dword ptr [rbp - 44], xmm1
	call atan2_approx
	vmovaps xmmword ptr [rbp - 112], xmm0
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss xmm0, dword ptr [rbp - 168]
	vmovaps xmmword ptr [rbp - 80], xmm1
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rbp - 144]
	call atan2_approx
	vmovaps xmm1, xmmword ptr [rbp - 112]
	mov rbx, qword ptr [rbp - 120]
	vinsertps xmm0, xmm1, xmm0, 16
	vbroadcastss xmm1, dword ptr [rip + int_240344]
	vmulps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rbp - 44]
	vucomiss xmm1, dword ptr [rip + int_240a60]
	vmovlps qword ptr [rbx], xmm0
	jbe .L106a66
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rbp - 56]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 96]
	jmp .L106a76
.L106a66:
	vmovss xmm1, dword ptr [rbp - 176]
	vmovss xmm0, dword ptr [rbp - 172]
.L106a76:
	call atan2_approx
	vmulss xmm0, xmm0, dword ptr [rip + int_240344]
	vmovss dword ptr [rbx + 8], xmm0
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size decompose_matrix_to_transform, . - decompose_matrix_to_transform
.endif

// Returns the dot product of two 3D vectors.
.ifndef FROM_C_dot_product_3d_106b1c
	.section .text.dot_product_3d_106b1c,"ax",@progbits
	.globl dot_product_3d_106b1c
	.type dot_product_3d_106b1c,@function
dot_product_3d_106b1c:
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	vmulss xmm1, xmm1, dword ptr [rsi + 4]
	vfmadd231ss xmm1, xmm0, dword ptr [rsi]
	vmovss xmm0, dword ptr [rdi + 8]
	vfmadd132ss xmm0, xmm1, dword ptr [rsi + 8]
	ret
	.size dot_product_3d_106b1c, . - dot_product_3d_106b1c
.endif

// Returns the squared distance from a point to an entity.
.ifndef FROM_C_get_squared_distance_to_entity
	.section .text.get_squared_distance_to_entity,"ax",@progbits
	.globl get_squared_distance_to_entity
	.type get_squared_distance_to_entity,@function
get_squared_distance_to_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rsi
	mov rsi, rdx
	mov rbx, rdx
	mov r15, rdi
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [r15 + 120]
	vmovss dword ptr [rbx + 8], xmm0
	vmovss xmm2, dword ptr [rbx + 4]
	vmovss xmm1, dword ptr [rbx]
	vsubss xmm0, xmm0, dword ptr [r14 + 8]
	vsubss xmm2, xmm2, dword ptr [r14 + 4]
	vsubss xmm1, xmm1, dword ptr [r14]
	vmulss xmm2, xmm2, xmm2
	vfmadd231ss xmm2, xmm1, xmm1
	vfmadd213ss xmm0, xmm0, xmm2
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_squared_distance_to_entity, . - get_squared_distance_to_entity
.endif

// Tells whether a number lies strictly between minus and plus a limit.
.ifndef FROM_C_is_within_symmetric_range
	.section .text.is_within_symmetric_range,"ax",@progbits
	.globl is_within_symmetric_range
	.type is_within_symmetric_range,@function
is_within_symmetric_range:
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x15,0xac,0xab,0x12,0x00
.else
	.byte 0xc5,0xfb,0x12,0x15,0xe3,0xad,0x12,0x00
.endif
	vxorpd xmm2, xmm1, xmm2
	vcmpltsd xmm1, xmm0, xmm1
	vcmpltsd xmm0, xmm2, xmm0
	vandpd xmm0, xmm0, xmm1
	vmovd eax, xmm0
	and eax, 1
	ret
	.size is_within_symmetric_range, . - is_within_symmetric_range
.endif

// Tells whether a float is a finite number.
.ifndef FROM_C_is_finite_float_118b6f
	.section .text.is_finite_float_118b6f,"ax",@progbits
	.globl is_finite_float_118b6f
	.type is_finite_float_118b6f,@function
is_finite_float_118b6f:
	vsubss xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vcmpeqss xmm0, xmm0, xmm1
	vmovd eax, xmm0
	and eax, 1
	ret
	.size is_finite_float_118b6f, . - is_finite_float_118b6f
.endif

// Returns the angle of a 2D direction.
.ifndef FROM_C_get_heading_from_vector
	.section .text.get_heading_from_vector,"ax",@progbits
	.globl get_heading_from_vector
	.type get_heading_from_vector,@function
get_heading_from_vector:
	vmovss xmm0, dword ptr [rdi]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rdi + 4]
	jmp atan2_approx
	.size get_heading_from_vector, . - get_heading_from_vector
.endif

// Converts a packed quaternion into Euler angles.
.ifndef FROM_C_convert_quaternion_to_angles
	.section .text.convert_quaternion_to_angles,"ax",@progbits
	.globl convert_quaternion_to_angles
	.type convert_quaternion_to_angles,@function
convert_quaternion_to_angles:
	movzx ecx, word ptr [rdi]
	movsx eax, word ptr [rdi + 2]
	vmovd xmm2, ecx
	vpinsrw xmm2, xmm2, word ptr [rdi + 6], 1
	vcvtsi2ss xmm0, xmm15, eax
	movsx eax, word ptr [rdi + 4]
	and dword ptr [rsi + 8], 0
	and qword ptr [rsi], 0
	vmulss xmm4, xmm0, xmm0
	vcvtsi2ss xmm1, xmm15, eax
	vpmovsxwd xmm2, xmm2
	vcvtdq2ps xmm2, xmm2
	vfmadd231ss xmm4, xmm2, xmm2
	vmovshdup xmm3, xmm2
	vfmadd231ss xmm4, xmm1, xmm1
	vfmadd231ss xmm4, xmm3, xmm3
	vsqrtss xmm3, xmm4, xmm4
	vmovss xmm4, dword ptr [rip + int_23fc90]
	vucomiss xmm4, xmm3
	ja .L11b615
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	vbroadcastss xmm4, xmm3
	vdivss xmm5, xmm1, xmm3
	mov rbx, rsi
	vdivps xmm2, xmm2, xmm4
	vdivss xmm4, xmm0, xmm3
	vmulss xmm6, xmm5, xmm5
	vmovss dword ptr [rbp - 28], xmm5
	vmovshdup xmm1, xmm2
	vmovaps xmm0, xmm4
	vmovss dword ptr [rbp - 12], xmm2
	vmovss dword ptr [rbp - 16], xmm4
	vmulss xmm3, xmm5, xmm1
	vmovaps xmmword ptr [rbp - 48], xmm1
	vmovss dword ptr [rbp - 20], xmm6
	vfmsub213ss xmm0, xmm2, xmm3
	vmovss dword ptr [rbp - 24], xmm3
	vaddss xmm3, xmm0, xmm0
	vmulss xmm0, xmm2, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd6c]
	vfmadd213ss xmm2, xmm2, xmm6
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0xcd,0x47,0x12,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x24,0x4a,0x12,0x00
.endif
	vmovaps xmmword ptr [rbp - 64], xmm3
	vmulss xmm1, xmm2, xmm2
	vmovaps xmmword ptr [rbp - 80], xmm2
	vfmadd231ss xmm1, xmm3, xmm3
	vsqrtss xmm1, xmm1, xmm1
	vfmadd231ss xmm0, xmm4, xmm5
	vaddss xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 32], xmm1
	call atan2_approx
	vmovss xmm1, dword ptr [rbp - 32]
	vmovss dword ptr [rbx], xmm0
	vucomiss xmm1, dword ptr [rip + math_int_2402fc]
	jbe .L11b5d6
	vmovss xmm1, dword ptr [rbp - 16]
	vmovss xmm2, dword ptr [rbp - 12]
	vmovss xmm4, dword ptr [rbp - 28]
	vmovss xmm3, dword ptr [rip + int_23fd6c]
	vmulss xmm0, xmm1, dword ptr [rbp - 48]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm2, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0x62,0x47,0x12,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0xb9,0x49,0x12,0x00
.endif
	vfmsub213ss xmm4, xmm2, xmm0
	vmulss xmm0, xmm4, xmm3
	call atan2_approx
	vmovss dword ptr [rbx + 4], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 64]
	jmp .L11b605
.L11b5d6:
	vmovss xmm1, dword ptr [rbp - 16]
	vmovss xmm2, dword ptr [rbp - 20]
	vmovss xmm0, dword ptr [rbp - 24]
	vfmadd231ss xmm0, xmm1, dword ptr [rbp - 12]
	vfmadd231ss xmm2, xmm1, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd6c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0x0f,0x47,0x12,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0x66,0x49,0x12,0x00
.endif
	vaddss xmm0, xmm0, xmm0
.L11b605:
	call atan2_approx
	vmovss dword ptr [rbx + 8], xmm0
	add rsp, 72
	pop rbx
	pop rbp
.L11b615:
	ret
	.size convert_quaternion_to_angles, . - convert_quaternion_to_angles
.endif

// Returns the distance between two points.
.ifndef FROM_C_get_distance_3d_world
	.section .text.get_distance_3d_world,"ax",@progbits
	.globl get_distance_3d_world
	.type get_distance_3d_world,@function
get_distance_3d_world:
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	vmovss xmm2, dword ptr [rdi + 8]
	vsubss xmm1, xmm1, dword ptr [rsi + 4]
	vsubss xmm0, xmm0, dword ptr [rsi]
	vsubss xmm2, xmm2, dword ptr [rsi + 8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vsqrtss xmm0, xmm1, xmm1
	ret
	.size get_distance_3d_world, . - get_distance_3d_world
.endif

// Returns the squared distance between two points.
.ifndef FROM_C_get_squared_distance_points
	.section .text.get_squared_distance_points,"ax",@progbits
	.globl get_squared_distance_points
	.type get_squared_distance_points,@function
get_squared_distance_points:
	vmovss xmm0, dword ptr [rdi]
	vmovss xmm1, dword ptr [rdi + 4]
	vsubss xmm2, xmm0, dword ptr [rsi]
	vsubss xmm0, xmm1, dword ptr [rsi + 4]
	vmovss xmm1, dword ptr [rdi + 8]
	vsubss xmm1, xmm1, dword ptr [rsi + 8]
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm2, xmm2
	vfmadd231ss xmm0, xmm1, xmm1
	ret
	.size get_squared_distance_points, . - get_squared_distance_points
.endif

// Returns the distance between two points.
.ifndef FROM_C_get_distance_for_players
	.section .text.get_distance_for_players,"ax",@progbits
	.globl get_distance_for_players
	.type get_distance_for_players,@function
get_distance_for_players:
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	vmovss xmm2, dword ptr [rdi + 8]
	vsubss xmm1, xmm1, dword ptr [rsi + 4]
	vsubss xmm0, xmm0, dword ptr [rsi]
	vsubss xmm2, xmm2, dword ptr [rsi + 8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vsqrtss xmm0, xmm1, xmm1
	ret
	.size get_distance_for_players, . - get_distance_for_players
.endif

// Returns the distance between two points.
.ifndef FROM_C_get_distance_for_sync
	.section .text.get_distance_for_sync,"ax",@progbits
	.globl get_distance_for_sync
	.type get_distance_for_sync,@function
get_distance_for_sync:
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	vmovss xmm2, dword ptr [rdi + 8]
	vsubss xmm1, xmm1, dword ptr [rsi + 4]
	vsubss xmm0, xmm0, dword ptr [rsi]
	vsubss xmm2, xmm2, dword ptr [rsi + 8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vsqrtss xmm0, xmm1, xmm1
	ret
	.size get_distance_for_sync, . - get_distance_for_sync
.endif

// Stores 12 bits in the low part of a float.
.ifndef FROM_C_embed_bits_in_float
	.section .text.embed_bits_in_float,"ax",@progbits
	.globl embed_bits_in_float
	.type embed_bits_in_float,@function
embed_bits_in_float:
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vbroadcastss xmm2, dword ptr [rip + math_int_240278]
	and edi, 4095
	vandps xmm1, xmm0, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + math_int_240278]
	vblendvps xmm0, xmm0, xmm2, xmm1
	vextractps eax, xmm0, 0
	and eax, 4294963200
	or edi, eax
	vmovd xmm0, edi
	ret
	.size embed_bits_in_float, . - embed_bits_in_float
.endif

// Returns the yaw angle of a quaternion.
.ifndef FROM_C_get_heading_from_quaternion
	.section .text.get_heading_from_quaternion,"ax",@progbits
	.globl get_heading_from_quaternion
	.type get_heading_from_quaternion,@function
get_heading_from_quaternion:
	vmovss xmm1, dword ptr [rdi + 8]
	vmovss xmm0, dword ptr [rdi]
	vmulss xmm2, xmm1, dword ptr [rdi + 12]
	vfmsub231ss xmm2, xmm0, dword ptr [rdi + 4]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rip + int_23fd6c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x34,0x21,0x11,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x8b,0x23,0x11,0x00
.endif
	vmulss xmm0, xmm2, xmm0
	jmp atan2_approx
	.size get_heading_from_quaternion, . - get_heading_from_quaternion
.endif

// Wraps an angle into minus pi to pi.
.ifndef FROM_C_wrap_angle_to_pi
	.section .text.wrap_angle_to_pi,"ax",@progbits
	.globl wrap_angle_to_pi
	.type wrap_angle_to_pi,@function
wrap_angle_to_pi:
	vdivss xmm2, xmm0, dword ptr [rip + int_23fc04]
	vbroadcastss xmm3, dword ptr [rip + int_240984]
	vmovss xmm5, dword ptr [rip + int_23fc90]
	vxorps xmm1, xmm1, xmm1
	vandps xmm4, xmm2, xmm3
	vucomiss xmm5, xmm4
	jbe .L12dcdc
	vandps xmm1, xmm0, xmm3
	vucomiss xmm1, dword ptr [rip + int_240844]
	jbe .L12dcd8
	vbroadcastss xmm3, dword ptr [rip + int_240138]
	vbroadcastss xmm4, dword ptr [rip + int_24022c]
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm1, xmm1, xmm2
	vblendvps xmm1, xmm4, xmm3, xmm1
	vaddss xmm1, xmm2, xmm1
	vcvttps2dq xmm1, xmm1
	vcvtdq2ps xmm1, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x29,0x2a,0x11,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x78,0x2c,0x11,0x00
.endif
	ret
.L12dcd8:
	vmovaps xmm1, xmm0
.L12dcdc:
	vmovaps xmm0, xmm1
	ret
	.size wrap_angle_to_pi, . - wrap_angle_to_pi
.endif

// Tells whether a float is a whole number from 0 to 65535.
.ifndef FROM_C_is_valid_id_float
	.section .text.is_valid_id_float,"ax",@progbits
	.globl is_valid_id_float
	.type is_valid_id_float,@function
is_valid_id_float:
	vsubss xmm1, xmm0, xmm0
	vxorps xmm2, xmm2, xmm2
	vcmpless xmm3, xmm2, xmm0
	vcmpeqss xmm1, xmm1, xmm2
	vandps xmm1, xmm3, xmm1
	vmovd eax, xmm1
	vmovss xmm1, dword ptr [rip + int_240b20]
	vucomiss xmm1, xmm0
	setae cl
	and cl, al
	vcvttss2si rax, xmm0
	mov eax, eax
	vcvtsi2ss xmm1, xmm15, rax
	vucomiss xmm0, xmm1
	setnp al
	sete dl
	and dl, al
	and dl, cl
	movzx eax, dl
	ret
	.size is_valid_id_float, . - is_valid_id_float
.endif

// Converts a double precision position to three floats.
.ifndef FROM_C_convert_position_to_floats
	.section .text.convert_position_to_floats,"ax",@progbits
	.globl convert_position_to_floats
	.type convert_position_to_floats,@function
convert_position_to_floats:
	vcvtpd2ps xmm0, xmmword ptr [rdi + 8]
	vmovlpd qword ptr [rsi], xmm0
	vcvtsd2ss xmm0, xmm15, qword ptr [rdi + 24]
	vmovss dword ptr [rsi + 8], xmm0
	ret
	.size convert_position_to_floats, . - convert_position_to_floats
.endif

// Extracts the low 12 bits of a float and resets them.
.ifndef FROM_C_take_embedded_float_bits
	.section .text.take_embedded_float_bits,"ax",@progbits
	.globl take_embedded_float_bits
	.type take_embedded_float_bits,@function
take_embedded_float_bits:
	mov ecx, dword ptr [rdi]
	mov eax, ecx
	and ecx, 4294963200
	and eax, 4095
	or ecx, 2048
	mov dword ptr [rdi], ecx
	ret
	.size take_embedded_float_bits, . - take_embedded_float_bits
.endif

// Returns the distance between two points.
.ifndef FROM_C_get_distance_for_copies
	.section .text.get_distance_for_copies,"ax",@progbits
	.globl get_distance_for_copies
	.type get_distance_for_copies,@function
get_distance_for_copies:
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	vmovss xmm2, dword ptr [rdi + 8]
	vsubss xmm1, xmm1, dword ptr [rsi + 4]
	vsubss xmm0, xmm0, dword ptr [rsi]
	vsubss xmm2, xmm2, dword ptr [rsi + 8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vsqrtss xmm0, xmm1, xmm1
	ret
	.size get_distance_for_copies, . - get_distance_for_copies
.endif

// Tells whether a float is a whole non-negative number below 2 to the 24th.
.ifndef FROM_C_is_whole_number_float
	.section .text.is_whole_number_float,"ax",@progbits
	.globl is_whole_number_float
	.type is_whole_number_float,@function
is_whole_number_float:
	vsubss xmm1, xmm0, xmm0
	vxorps xmm2, xmm2, xmm2
	vcmpless xmm3, xmm2, xmm0
	vcmpeqss xmm1, xmm1, xmm2
	vandps xmm1, xmm3, xmm1
	vmovd eax, xmm1
	vmovss xmm1, dword ptr [rip + math_int_23ff94]
	vucomiss xmm1, xmm0
	seta cl
	and cl, al
	vcvttss2si rax, xmm0
	mov eax, eax
	vcvtsi2ss xmm1, xmm15, rax
	vucomiss xmm0, xmm1
	setnp al
	sete dl
	and dl, al
	and dl, cl
	movzx eax, dl
	ret
	.size is_whole_number_float, . - is_whole_number_float
.endif

// Returns the signed fraction of a number, within half.
.ifndef FROM_C_get_wrapped_fraction
	.section .text.get_wrapped_fraction,"ax",@progbits
	.globl get_wrapped_fraction
	.type get_wrapped_fraction,@function
get_wrapped_fraction:
	vcvttps2dq xmm1, xmm0
	vcvtdq2ps xmm1, xmm1
	vsubss xmm0, xmm0, xmm1
	vucomiss xmm0, dword ptr [rip + int_240138]
	jbe .L130f2c
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	ret
.L130f2c:
	vaddss xmm1, xmm0, dword ptr [rip + int_23fd10]
	vcmpltss xmm2, xmm0, dword ptr [rip + int_24022c]
	vblendvps xmm0, xmm0, xmm1, xmm2
	ret
	.size get_wrapped_fraction, . - get_wrapped_fraction
.endif

// Turns orientation axes into a normalized quaternion.
.ifndef FROM_C_convert_axes_to_quaternion
	.section .text.convert_axes_to_quaternion,"ax",@progbits
	.globl convert_axes_to_quaternion
	.type convert_axes_to_quaternion,@function
convert_axes_to_quaternion:
	vmovss xmm6, dword ptr [rdi]
	vmovss xmm7, dword ptr [rsi + 4]
	vmovss xmm8, dword ptr [rdx + 8]
	vmovss xmm0, dword ptr [rsi]
	vmovsd xmm1, qword ptr [rdx]
	vmovsd xmm2, qword ptr [rdi + 4]
	vmovss xmm3, dword ptr [rsi + 8]
	vxorps xmm5, xmm5, xmm5
	vaddss xmm4, xmm6, xmm7
	vaddss xmm4, xmm8, xmm4
	vucomiss xmm4, xmm5
	jbe .L131eee
	vaddss xmm4, xmm4, dword ptr [rip + int_23fd10]
	vunpcklps xmm3, xmm3, xmm1
	vinsertps xmm1, xmm2, xmm1, 76
	vmovlhps xmm3, xmm3, xmm2
	vsqrtss xmm4, xmm4, xmm4
	vinsertps xmm0, xmm1, xmm0, 32
	vsubps xmm0, xmm3, xmm0
	vaddss xmm2, xmm4, xmm4
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x69,0x0c,0x15,0xc4,0xf2,0x10,0x00,0x0e
.else
	.byte 0xc4,0xe3,0x69,0x0c,0x15,0xfb,0xf4,0x10,0x00,0x0e
.endif
	vinsertps xmm5, xmm3, xmm4, 48
	vaddps xmm1, xmm5, xmm5
	vshufps xmm2, xmm2, xmm2, 64
	vdivps xmm0, xmm0, xmm2
	vmulps xmm1, xmm1, xmm2
	vblendps xmm0, xmm0, xmm1, 8
	jmp .L131ffc
.L131eee:
	vmovss xmm4, dword ptr [rdx + 4]
	vmovss xmm5, dword ptr [rdi + 8]
	vucomiss xmm6, xmm7
	jbe .L131f55
	vucomiss xmm6, xmm8
	jbe .L131f55
	vaddss xmm6, xmm6, dword ptr [rip + int_23fd10]
	vaddss xmm1, xmm1, xmm5
	vsubss xmm6, xmm6, xmm7
	vsubss xmm6, xmm6, xmm8
	vsqrtss xmm6, xmm6, xmm6
	vaddss xmm0, xmm0, xmm2
	vsubss xmm2, xmm3, xmm4
	vbroadcastss xmm0, xmm0
	vinsertps xmm0, xmm0, xmm1, 32
	vinsertps xmm0, xmm0, xmm2, 48
	vaddss xmm6, xmm6, xmm6
	vbroadcastss xmm1, xmm6
	vdivps xmm0, xmm0, xmm1
	vmulss xmm1, xmm6, dword ptr [rip + int_240038]
	vmovss xmm0, xmm0, xmm1
	jmp .L131ffc
.L131f55:
	vucomiss xmm7, xmm8
	jbe .L131fab
	vaddss xmm7, xmm7, dword ptr [rip + int_23fd10]
	vsubss xmm1, xmm1, xmm5
	vsubss xmm6, xmm7, xmm6
	vsubss xmm6, xmm6, xmm8
	vsqrtss xmm6, xmm6, xmm6
	vaddss xmm0, xmm0, xmm2
	vaddss xmm2, xmm4, xmm3
	vinsertps xmm0, xmm0, xmm2, 32
	vinsertps xmm0, xmm0, xmm1, 48
	vaddss xmm6, xmm6, xmm6
	vbroadcastss xmm1, xmm6
	vdivps xmm0, xmm0, xmm1
	vmulss xmm1, xmm1, dword ptr [rip + int_240038]
	vbroadcastss xmm1, xmm1
	vblendps xmm0, xmm0, xmm1, 2
	jmp .L131ffc
.L131fab:
	vaddss xmm8, xmm8, dword ptr [rip + int_23fd10]
	vaddss xmm1, xmm1, xmm5
	vaddss xmm3, xmm4, xmm3
	vinsertps xmm1, xmm1, xmm3, 16
	vsubss xmm6, xmm8, xmm6
	vsubss xmm6, xmm6, xmm7
	vsqrtss xmm6, xmm6, xmm6
	vsubss xmm0, xmm2, xmm0
	vinsertps xmm0, xmm1, xmm0, 52
	vaddss xmm6, xmm6, xmm6
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x49,0x0c,0x35,0xab,0xf1,0x10,0x00,0x0e
.else
	.byte 0xc4,0xe3,0x49,0x0c,0x35,0xe2,0xf3,0x10,0x00,0x0e
.endif
	vshufps xmm7, xmm6, xmm6, 16
	vmovddup xmm1, xmm6
	vdivps xmm0, xmm0, xmm7
	vmulps xmm1, xmm1, xmm7
	vblendps xmm0, xmm0, xmm1, 4
.L131ffc:
	vmulps xmm1, xmm0, xmm0
	vshufpd xmm2, xmm0, xmm0, 1
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd213ss xmm2, xmm2, xmm1
	vshufps xmm1, xmm0, xmm0, 255
	vfmadd213ss xmm1, xmm1, xmm2
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm1, xmm2
	ja .L132031
	vmovaps xmm0, xmmword ptr [rip + block_2414b0]
	jmp .L13203e
.L132031:
	vsqrtss xmm1, xmm1, xmm1
	vbroadcastss xmm1, xmm1
	vdivps xmm0, xmm0, xmm1
.L13203e:
	vmovups xmmword ptr [rcx], xmm0
	ret
	.size convert_axes_to_quaternion, . - convert_axes_to_quaternion
.endif

// Clamps a float to a signed 16 bit integer.
.ifndef FROM_C_clamp_to_int16
	.section .text.clamp_to_int16,"ax",@progbits
	.globl clamp_to_int16
	.type clamp_to_int16,@function
clamp_to_int16:
	vmovss xmm1, dword ptr [rip + int_23fc54]
	vucomiss xmm0, dword ptr [rip + int_23ff0c]
	mov eax, 32767
	vmaxss xmm0, xmm1, xmm0
	vcvttss2si ecx, xmm0
	cmovbe eax, ecx
	ret
	.size clamp_to_int16, . - clamp_to_int16
.endif

// Builds an entity matrix with sector position from a position and quaternion.
.ifndef FROM_C_build_world_matrix
	.section .text.build_world_matrix,"ax",@progbits
	.globl build_world_matrix
	.type build_world_matrix,@function
build_world_matrix:
	vbroadcastss xmm3, dword ptr [rdx + 8]
	vmovss xmm7, dword ptr [rdx + 12]
	vmovsd xmm0, qword ptr [rdx]
	vmovups ymm5, ymmword ptr [rdi + 64]
	vmovups ymm6, ymmword ptr [rdi + 96]
	vmovss xmm10, dword ptr [rip + int_23fd10]
	vmovss xmm11, dword ptr [rip + int_23fd6c]
	vmulss xmm1, xmm3, xmm3
	vmulss xmm2, xmm3, xmm7
	vmulss xmm8, xmm0, xmm7
	vmovshdup xmm4, xmm0
	vmovups ymmword ptr [rcx], ymm5
	vmovups ymmword ptr [rcx + 32], ymm6
	vmovaps xmm6, xmm4
	vmulss xmm5, xmm4, xmm7
	vmovaps xmm7, xmm3
	vmulss xmm9, xmm4, xmm4
	vfmadd213ss xmm6, xmm0, xmm2
	vfmsub231ss xmm2, xmm0, xmm4
	vfmadd213ss xmm7, xmm4, xmm8
	vfmadd213ss xmm4, xmm4, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm9, xmm0, xmm0
	vfmadd213ss xmm4, xmm11, xmm10
	vfmadd213ss xmm1, xmm11, xmm10
	vaddss xmm2, xmm2, xmm2
	vfmadd213ss xmm9, xmm11, xmm10
	vmovss dword ptr [rcx], xmm4
	vaddss xmm4, xmm6, xmm6
	vmovss dword ptr [rcx + 4], xmm4
	vbroadcastss xmm4, dword ptr [rip + int_2402b4]
	vxorps xmm4, xmm8, xmm4
	vinsertps xmm4, xmm5, xmm4, 16
	vfmadd231ps xmm4, xmm0, xmm3
	vfmsub213ss xmm3, xmm0, xmm5
	vaddss xmm3, xmm3, xmm3
	vmovss dword ptr [rcx + 8], xmm3
	vmovss dword ptr [rcx + 16], xmm2
	vmovss dword ptr [rcx + 20], xmm1
	vaddss xmm1, xmm7, xmm7
	vmovss dword ptr [rcx + 24], xmm1
	vaddps xmm1, xmm4, xmm4
	vmovss xmm4, dword ptr [rip + int_2401d0]
	vmovlps qword ptr [rcx + 32], xmm1
	vmovss dword ptr [rcx + 40], xmm9
	vbroadcastss xmm1, dword ptr [rip + int_240340]
	vmovsd xmm0, qword ptr [rsi]
	vmulps xmm1, xmm0, xmm1
	vcvttps2dq xmm1, xmm1
	vmovd eax, xmm1
	vpshuflw xmm2, xmm1, 232
	cwde
	vcvtsi2ss xmm3, xmm15, eax
	vpextrd eax, xmm1, 1
	cwde
	vfmadd213ss xmm3, xmm4, xmm0
	vcvtsi2ss xmm0, xmm15, eax
	vmovss dword ptr [rcx + 48], xmm3
	vfmadd213ss xmm0, xmm4, dword ptr [rsi + 4]
	vmovss dword ptr [rcx + 52], xmm0
	vmovss xmm0, dword ptr [rsi + 8]
	vmovss dword ptr [rcx + 56], xmm0
	vmovd dword ptr [rcx + 60], xmm2
	vzeroupper
	ret
	.size build_world_matrix, . - build_world_matrix
.endif

// Wraps an angle difference back into the range -pi to pi.
.ifndef FROM_C_wrap_angle_delta
	.section .text.wrap_angle_delta,"ax",@progbits
	.globl wrap_angle_delta
	.type wrap_angle_delta,@function
wrap_angle_delta:
	vucomiss xmm0, dword ptr [rip + int_240844]
	jbe .L134286
	vaddss xmm0, xmm0, dword ptr [rip + int_240700]
	ret
.L134286:
	vaddss xmm1, xmm0, dword ptr [rip + int_23fc04]
	vcmpltss xmm2, xmm0, dword ptr [rip + int_240560]
	vblendvps xmm0, xmm0, xmm1, xmm2
	ret
	.size wrap_angle_delta, . - wrap_angle_delta
.endif

// Rounds a float and clamps it into the signed 16-bit range.
.ifndef FROM_C_clamp_float_to_int16
	.section .text.clamp_float_to_int16,"ax",@progbits
	.globl clamp_float_to_int16
	.type clamp_float_to_int16,@function
clamp_float_to_int16:
	vucomiss xmm0, dword ptr [rip + int_23ff0c]
	mov ax, 32767
	ja .L134e64
	vmovss xmm1, dword ptr [rip + int_23fc54]
	mov ax, 32769
	vucomiss xmm1, xmm0
	ja .L134e64
	vbroadcastss xmm2, dword ptr [rip + int_24022c]
	vbroadcastss xmm3, dword ptr [rip + int_240138]
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm1, xmm0, xmm1
	vblendvps xmm1, xmm3, xmm2, xmm1
	vaddss xmm0, xmm0, xmm1
	vcvttss2si eax, xmm0
.L134e64:
	ret
	.size clamp_float_to_int16, . - clamp_float_to_int16
.endif

// Returns the difference of two angles wrapped into -pi to pi.
.ifndef FROM_C_wrap_angle_difference
	.section .text.wrap_angle_difference,"ax",@progbits
	.globl wrap_angle_difference
	.type wrap_angle_difference,@function
wrap_angle_difference:
	vsubss xmm0, xmm1, xmm0
	vdivss xmm2, xmm0, dword ptr [rip + int_23fc04]
	vbroadcastss xmm3, dword ptr [rip + int_240984]
	vmovss xmm5, dword ptr [rip + int_23fc90]
	vxorps xmm1, xmm1, xmm1
	vandps xmm4, xmm2, xmm3
	vucomiss xmm5, xmm4
	jbe .L1352ef
	vandps xmm1, xmm0, xmm3
	vucomiss xmm1, dword ptr [rip + int_240844]
	jbe .L1352eb
	vbroadcastss xmm3, dword ptr [rip + int_240138]
	vbroadcastss xmm4, dword ptr [rip + int_24022c]
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm1, xmm1, xmm2
	vblendvps xmm1, xmm4, xmm3, xmm1
	vaddss xmm1, xmm2, xmm1
	vcvttps2dq xmm1, xmm1
	vcvtdq2ps xmm1, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x16,0xb4,0x10,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x65,0xb6,0x10,0x00
.endif
	ret
.L1352eb:
	vmovaps xmm1, xmm0
.L1352ef:
	vmovaps xmm0, xmm1
	ret
	.size wrap_angle_difference, . - wrap_angle_difference
.endif

// Checks that all three floats of a vector are finite.
.ifndef FROM_C_is_vector_finite
	.section .text.is_vector_finite,"ax",@progbits
	.globl is_vector_finite
	.type is_vector_finite,@function
is_vector_finite:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdi
	push 2
	pop r15
	push 1
	pop rbx
.L136673:
	cmp r15, -1
	je .L13668d
	vmovss xmm0, dword ptr [r14 + 4*r15]
	call is_finite_float_118b6f
	dec r15
	test eax, eax
	jne .L136673
	xor ebx, ebx
.L13668d:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_vector_finite, . - is_vector_finite
.endif

// Returns the length of a 3D vector.
.ifndef FROM_C_get_vector_length
	.section .text.get_vector_length,"ax",@progbits
	.globl get_vector_length
	.type get_vector_length,@function
get_vector_length:
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rdi + 8]
	vfmadd213ss xmm0, xmm0, xmm1
	vsqrtss xmm0, xmm0, xmm0
	ret
	.size get_vector_length, . - get_vector_length
.endif

// Multiplies a float by a factor and clamps it to 16 bits.
.ifndef FROM_C_scale_float_to_int16
	.section .text.scale_float_to_int16,"ax",@progbits
	.globl scale_float_to_int16
	.type scale_float_to_int16,@function
scale_float_to_int16:
	vmulss xmm0, xmm0, xmm1
	vucomiss xmm0, dword ptr [rip + int_23ff0c]
	mov ax, 32767
	ja .L136791
	vmovss xmm1, dword ptr [rip + int_23fc54]
	mov ax, 32769
	vucomiss xmm1, xmm0
	ja .L136791
	vbroadcastss xmm2, dword ptr [rip + int_24022c]
	vbroadcastss xmm3, dword ptr [rip + int_240138]
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm1, xmm0, xmm1
	vblendvps xmm1, xmm3, xmm2, xmm1
	vaddss xmm0, xmm0, xmm1
	vcvttss2si eax, xmm0
.L136791:
	ret
	.size scale_float_to_int16, . - scale_float_to_int16
.endif

// Returns the distance between two 3D points.
.ifndef FROM_C_get_distance_between_points_1367d5
	.section .text.get_distance_between_points_1367d5,"ax",@progbits
	.globl get_distance_between_points_1367d5
	.type get_distance_between_points_1367d5,@function
get_distance_between_points_1367d5:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovsd xmm0, qword ptr [rdi]
	vmovsd xmm1, qword ptr [rsi]
	lea rax, [rbp - 16]
	vsubps xmm0, xmm0, xmm1
	vmovlps qword ptr [rax], xmm0
	vmovss xmm0, dword ptr [rdi + 8]
	mov rdi, rax
	vsubss xmm0, xmm0, dword ptr [rsi + 8]
	vmovss dword ptr [rax + 8], xmm0
	call get_vector_length
	add rsp, 16
	pop rbp
	ret
	.size get_distance_between_points_1367d5, . - get_distance_between_points_1367d5
.endif

// Adds the offset vector of a bounds struct to a point.
.ifndef FROM_C_add_bounds_centre_offset
	.section .text.add_bounds_centre_offset,"ax",@progbits
	.globl add_bounds_centre_offset
	.type add_bounds_centre_offset,@function
add_bounds_centre_offset:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdx
	mov r14, rdi
	call transform_by_matrix
	xor eax, eax
.L1373d0:
	cmp rax, 3
	je .L1373ec
	vmovss xmm0, dword ptr [r14 + 4*rax + 36]
	vaddss xmm0, xmm0, dword ptr [rbx + 4*rax]
	vmovss dword ptr [rbx + 4*rax], xmm0
	inc rax
	jmp .L1373d0
.L1373ec:
	pop rbx
	pop r14
	pop rbp
	ret
	.size add_bounds_centre_offset, . - add_bounds_centre_offset
.endif

// Normalises a vector if its length is sensible.
.ifndef FROM_C_normalize_vector
	.section .text.normalize_vector,"ax",@progbits
	.globl normalize_vector
	.type normalize_vector,@function
normalize_vector:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call get_length_via_dot
	xor eax, eax
	vucomiss xmm0, dword ptr [rip + int_240a60]
	jbe .L137449
	vmovss xmm1, dword ptr [rip + int_2404f4]
	vucomiss xmm1, xmm0
	jbe .L137449
	xor ecx, ecx
	push 1
	pop rax
.L137430:
	cmp rcx, 3
	je .L137449
	vmovss xmm1, dword ptr [rbx + 4*rcx]
	vdivss xmm1, xmm1, xmm0
	vmovss dword ptr [rbx + 4*rcx], xmm1
	inc rcx
	jmp .L137430
.L137449:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size normalize_vector, . - normalize_vector
.endif

// Multiplies a vector by a 3x3 matrix.
.ifndef FROM_C_transform_by_matrix
	.section .text.transform_by_matrix,"ax",@progbits
	.globl transform_by_matrix
	.type transform_by_matrix,@function
transform_by_matrix:
	xor eax, eax
.L13783a:
	cmp rax, 3
	je .L13786b
	vmovss xmm1, dword ptr [rsi + 4]
	vmovss xmm0, dword ptr [rsi]
	vmulss xmm1, xmm1, dword ptr [rdi + 4*rax + 12]
	vfmadd231ss xmm1, xmm0, dword ptr [rdi + 4*rax]
	vmovss xmm0, dword ptr [rsi + 8]
	vfmadd132ss xmm0, xmm1, dword ptr [rdi + 4*rax + 24]
	vmovss dword ptr [rdx + 4*rax], xmm0
	inc rax
	jmp .L13783a
.L13786b:
	ret
	.size transform_by_matrix, . - transform_by_matrix
.endif

// Returns the dot product of two vectors.
.ifndef FROM_C_dot_product
	.section .text.dot_product,"ax",@progbits
	.globl dot_product
	.type dot_product,@function
dot_product:
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	vmulss xmm1, xmm1, dword ptr [rsi + 4]
	vfmadd231ss xmm1, xmm0, dword ptr [rsi]
	vmovss xmm0, dword ptr [rdi + 8]
	vfmadd132ss xmm0, xmm1, dword ptr [rsi + 8]
	ret
	.size dot_product, . - dot_product
.endif

// Multiplies a value by eight with limits of 1 and 64000.
.ifndef FROM_C_scale_time_to_ticks
	.section .text.scale_time_to_ticks,"ax",@progbits
	.globl scale_time_to_ticks
	.type scale_time_to_ticks,@function
scale_time_to_ticks:
	vmovss xmm1, dword ptr [rip + int_2409b0]
	mov ecx, 64000
	vucomiss xmm1, xmm0
	vmulss xmm1, xmm0, dword ptr [rip + int_23fe10]
	vcvttss2si rax, xmm1
	cmova ecx, eax
	test ecx, ecx
	push 1
	pop rax
	vxorps xmm1, xmm1, xmm1
	cmovne eax, ecx
	vucomiss xmm0, xmm1
	cmovbe eax, ecx
	ret
	.size scale_time_to_ticks, . - scale_time_to_ticks
.endif

// Scales a float by 1000 into 16 bits, limited to plus or minus 32.
.ifndef FROM_C_pack_float_millimetres
	.section .text.pack_float_millimetres,"ax",@progbits
	.globl pack_float_millimetres
	.type pack_float_millimetres,@function
pack_float_millimetres:
	vucomiss xmm0, dword ptr [rip + int_2409f8]
	jbe .L13907e
	vmovss xmm1, dword ptr [rip + int_24038c]
	jmp .L1390c5
.L13907e:
	vucomiss xmm0, dword ptr [rip + int_2401d0]
	jbe .L1390b4
	vbroadcastss xmm2, dword ptr [rip + int_24022c]
	vbroadcastss xmm3, dword ptr [rip + int_240138]
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm1, xmm0, xmm1
	vblendvps xmm1, xmm3, xmm2, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xde,0x6b,0x10,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xd5,0x6c,0x10,0x00
.endif
	jmp .L1390c5
.L1390b4:
	vmovss xmm1, dword ptr [rip + int_24008c]
	vcmpordss xmm0, xmm0, xmm0
	vandps xmm1, xmm0, xmm1
.L1390c5:
	vcvttss2si eax, xmm1
	ret
	.size pack_float_millimetres, . - pack_float_millimetres
.endif

// Splits a packed color into hue, saturation and value.
.ifndef FROM_C_convert_rgb_to_hsv
	.section .text.convert_rgb_to_hsv,"ax",@progbits
	.globl convert_rgb_to_hsv
	.type convert_rgb_to_hsv,@function
convert_rgb_to_hsv:
	mov edx, esi
	mov eax, 2064
	mov dword ptr [rdi + 12], esi
	bextr ecx, esi, eax
	shr edx, 8
	mov eax, 255
	and edx, eax
	mov r8d, ecx
	and eax, esi
	sub r8d, edx
	mov r9d, edx
	mov r11d, edx
	cmova r9d, ecx
	cmovb r11d, ecx
	cmp r9d, eax
	cmovbe r9d, eax
	cmp r11d, eax
	vcvtsi2ss xmm0, xmm15, r9d
	vdivss xmm1, xmm0, dword ptr [rip + int_240660]
	cmovae r11d, eax
	mov r10d, r9d
	sub r10d, r11d
	vmovss dword ptr [rdi + 8], xmm1
	test r9d, r9d
	je .L139502
	vcvtsi2ss xmm1, xmm15, r10d
	vdivss xmm0, xmm1, xmm0
	vmovss dword ptr [rdi + 4], xmm0
.L139502:
	cmp r9d, r11d
	je .L139568
	cmp r9d, ecx
	jne .L13952d
	xor ecx, ecx
	sub edx, eax
	vcvtsi2ss xmm0, xmm15, edx
	vcvtsi2ss xmm1, xmm15, r10d
	vdivss xmm0, xmm0, xmm1
	push 6
	pop rax
	cmovae eax, ecx
	vcvtsi2ss xmm1, xmm15, eax
	vaddss xmm0, xmm0, xmm1
	jmp .L13955c
.L13952d:
	vcvtsi2ss xmm0, xmm15, r10d
	cmp r9d, edx
	jne .L13954b
	sub eax, ecx
	vcvtsi2ss xmm1, xmm15, eax
	vdivss xmm0, xmm1, xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_2401d4]
	jmp .L13955c
.L13954b:
	vcvtsi2ss xmm1, xmm15, r8d
	vdivss xmm0, xmm1, xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_24033c]
.L13955c:
	vmulss xmm0, xmm0, dword ptr [rip + int_240238]
	vmovss dword ptr [rdi], xmm0
.L139568:
	ret
	.size convert_rgb_to_hsv, . - convert_rgb_to_hsv
.endif

// Builds a packed RGB color from hue, saturation and value.
.ifndef FROM_C_convert_hsv_to_rgb
	.section .text.convert_hsv_to_rgb,"ax",@progbits
	.globl convert_hsv_to_rgb
	.type convert_hsv_to_rgb,@function
convert_hsv_to_rgb:
	vaddss xmm3, xmm0, dword ptr [rip + int_24004c]
	vmovss xmm4, dword ptr [rip + int_240558]
	lea rcx, [rip + math_data_272e90]
	movabs rdx, -3
	vcmpless xmm4, xmm4, xmm0
	vblendvps xmm0, xmm0, xmm3, xmm4
	vdivss xmm0, xmm0, dword ptr [rip + int_240238]
	vcvttps2dq xmm3, xmm0
	vcvttss2si eax, xmm0
	vcvtdq2ps xmm3, xmm3
	cdqe
	lea rax, [rax + 2*rax]
	add rcx, rax
	xor eax, eax
	vsubss xmm0, xmm0, xmm3
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vsubss xmm5, xmm3, xmm0
	vfnmadd213ss xmm0, xmm1, xmm3
	vsubss xmm4, xmm3, xmm1
	vfnmadd213ss xmm5, xmm1, xmm3
	vbroadcastss xmm1, xmm2
	vinsertps xmm2, xmm3, xmm4, 16
	vinsertps xmm0, xmm2, xmm0, 32
	vinsertps xmm0, xmm0, xmm5, 48
	vmulps xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_240138]
	vmovaps xmmword ptr [rsp - 24], xmm0
	vmovss xmm0, dword ptr [rip + int_240660]
.L139603:
	test rdx, rdx
	je .L139629
	mov esi, eax
	movzx eax, byte ptr [rcx + rdx + 3]
	inc rdx
	shl esi, 8
	vmovss xmm2, dword ptr [rsp + 4*rax - 24]
	vfmadd132ss xmm2, xmm1, xmm0
	vcvttss2si rax, xmm2
	or eax, esi
	jmp .L139603
.L139629:
	ret
	.size convert_hsv_to_rgb, . - convert_hsv_to_rgb
.endif

// Returns the float when it is finite, else zero.
.ifndef FROM_C_sanitize_float
	.section .text.sanitize_float,"ax",@progbits
	.globl sanitize_float
	.type sanitize_float,@function
sanitize_float:
	vmovss xmm0, dword ptr [rdi]
	vxorps xmm2, xmm2, xmm2
	vsubss xmm1, xmm0, xmm0
	vcmpeqss xmm1, xmm1, xmm2
	vandps xmm0, xmm1, xmm0
	ret
	.size sanitize_float, . - sanitize_float
.endif

// Shortens a vector to a maximum length.
.ifndef FROM_C_clamp_vector_length
	.section .text.clamp_vector_length,"ax",@progbits
	.globl clamp_vector_length
	.type clamp_vector_length,@function
clamp_vector_length:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovss dword ptr [rbp - 4], xmm1
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 32], xmm0
	call dot_product_4d
	vmovss xmm2, dword ptr [rbp - 4]
	vmulss xmm1, xmm2, xmm2
	vucomiss xmm0, xmm1
	ja .L13c3e0
	vmovaps xmm0, xmmword ptr [rbp - 32]
	jmp .L13c3f6
.L13c3e0:
	vsqrtss xmm0, xmm0, xmm0
	vmovaps xmm1, xmmword ptr [rbp - 32]
	vdivss xmm0, xmm2, xmm0
	vbroadcastss xmm0, xmm0
	vmulps xmm0, xmm1, xmm0
.L13c3f6:
	add rsp, 32
	pop rbp
	ret
	.size clamp_vector_length, . - clamp_vector_length
.endif

// Projects a world vector onto a matrix's three axes.
.ifndef FROM_C_rotate_into_local_space
	.section .text.rotate_into_local_space,"ax",@progbits
	.globl rotate_into_local_space
	.type rotate_into_local_space,@function
rotate_into_local_space:
	add rdi, 8
	xor eax, eax
.L13ceab:
	cmp rax, 3
	je .L13cedd
	vmovss xmm1, dword ptr [rsi + 4]
	vmovss xmm0, dword ptr [rsi]
	vmulss xmm1, xmm1, dword ptr [rdi - 4]
	vfmadd231ss xmm1, xmm0, dword ptr [rdi - 8]
	vmovss xmm0, dword ptr [rsi + 8]
	vfmadd132ss xmm0, xmm1, dword ptr [rdi]
	add rdi, 12
	vmovss dword ptr [rdx + 4*rax], xmm0
	inc rax
	jmp .L13ceab
.L13cedd:
	ret
	.size rotate_into_local_space, . - rotate_into_local_space
.endif

// Packs a unit vector into three signed bytes.
.ifndef FROM_C_pack_vector_int8
	.section .text.pack_vector_int8,"ax",@progbits
	.globl pack_vector_int8
	.type pack_vector_int8,@function
pack_vector_int8:
	vbroadcastss xmm1, dword ptr [rip + int_24022c]
	vbroadcastss xmm2, dword ptr [rip + int_240138]
	vmovss xmm3, dword ptr [rip + int_2403d8]
	xor eax, eax
	vxorps xmm0, xmm0, xmm0
.L13cefe:
	cmp rax, 3
	je .L13cf25
	vmovss xmm4, dword ptr [rdi + 4*rax]
	vcmpltss xmm5, xmm4, xmm0
	vblendvps xmm5, xmm2, xmm1, xmm5
	vfmadd231ss xmm5, xmm4, xmm3
	vcvttss2si ecx, xmm5
	mov byte ptr [rsi + rax], cl
	inc rax
	jmp .L13cefe
.L13cf25:
	ret
	.size pack_vector_int8, . - pack_vector_int8
.endif

// Packs a small vector into 16-bit millimetres, failing beyond 32.
.ifndef FROM_C_pack_vector_millimetres
	.section .text.pack_vector_millimetres,"ax",@progbits
	.globl pack_vector_millimetres
	.type pack_vector_millimetres,@function
pack_vector_millimetres:
	xor ecx, ecx
	push 1
	pop rax
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vmovss xmm1, dword ptr [rip + int_2409f8]
	vbroadcastss xmm3, dword ptr [rip + int_24022c]
	vbroadcastss xmm4, dword ptr [rip + int_240138]
	vmovss xmm5, dword ptr [rip + int_23fc90]
	vxorps xmm2, xmm2, xmm2
.L13cf5a:
	cmp rcx, 3
	je .L13cf8e
	vmovss xmm6, dword ptr [rdi + 4*rcx]
	vandps xmm7, xmm6, xmm0
	vucomiss xmm1, xmm7
	jbe .L13cf8c
	vcmpltss xmm7, xmm6, xmm2
	vblendvps xmm7, xmm4, xmm3, xmm7
	vfmadd231ss xmm7, xmm6, xmm5
	vcvttss2si edx, xmm7
	mov word ptr [rsi + 2*rcx], dx
	inc rcx
	jmp .L13cf5a
.L13cf8c:
	xor eax, eax
.L13cf8e:
	ret
	.size pack_vector_millimetres, . - pack_vector_millimetres
.endif

// Converts a world point into an entity's local space.
.ifndef FROM_C_world_to_local_point
	.section .text.world_to_local_point,"ax",@progbits
	.globl world_to_local_point
	.type world_to_local_point,@function
world_to_local_point:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovsd xmm0, qword ptr [rsi]
	vmovsd xmm1, qword ptr [rdi + 36]
	lea rax, [rbp - 16]
	vsubps xmm0, xmm0, xmm1
	vmovlps qword ptr [rax], xmm0
	vmovss xmm0, dword ptr [rsi + 8]
	mov rsi, rax
	vsubss xmm0, xmm0, dword ptr [rdi + 44]
	vmovss dword ptr [rax + 8], xmm0
	call rotate_into_local_space
	add rsp, 16
	pop rbp
	ret
	.size world_to_local_point, . - world_to_local_point
.endif

// Checks a local point lies within a box plus margin.
.ifndef FROM_C_is_point_inside_bounds
	.section .text.is_point_inside_bounds,"ax",@progbits
	.globl is_point_inside_bounds
	.type is_point_inside_bounds,@function
is_point_inside_bounds:
	xor ecx, ecx
	push 1
	pop rdx
.L13cfce:
	cmp rcx, 3
	je .L13cffb
	vmovss xmm2, dword ptr [rdi + 4*rcx + 48]
	vmovss xmm1, dword ptr [rsi + 4*rcx]
	xor eax, eax
	vsubss xmm2, xmm2, xmm0
	vucomiss xmm1, xmm2
	jbe .L13cffa
	vaddss xmm2, xmm0, dword ptr [rdi + 4*rcx + 60]
	inc rcx
	vucomiss xmm2, xmm1
	ja .L13cfce
.L13cffa:
	ret
.L13cffb:
	mov eax, edx
	ret
	.size is_point_inside_bounds, . - is_point_inside_bounds
.endif

// Unpacks a byte vector and normalises it if near unit length.
.ifndef FROM_C_unpack_vector_int8
	.section .text.unpack_vector_int8,"ax",@progbits
	.globl unpack_vector_int8
	.type unpack_vector_int8,@function
unpack_vector_int8:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	vmovss xmm0, dword ptr [rip + int_2403d8]
	mov rbx, rsi
	xor eax, eax
.L13da69:
	cmp rax, 3
	je .L13da85
	movsx ecx, byte ptr [rdi + rax]
	vcvtsi2ss xmm1, xmm15, ecx
	vdivss xmm1, xmm1, xmm0
	vmovss dword ptr [rbx + 4*rax], xmm1
	inc rax
	jmp .L13da69
.L13da85:
	mov rdi, rbx
	call get_length_via_dot
	vucomiss xmm0, dword ptr [rip + int_23fd1c]
	jbe .L13dab3
	vmovss xmm1, dword ptr [rip + int_24005c]
	vucomiss xmm1, xmm0
	jbe .L13dab3
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp normalize_vector
.L13dab3:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size unpack_vector_int8, . - unpack_vector_int8
.endif

// Moves a value toward a target by at most 0.07.
.ifndef FROM_C_step_toward_value
	.section .text.step_toward_value,"ax",@progbits
	.globl step_toward_value
	.type step_toward_value,@function
step_toward_value:
	test edi, edi
	jne .L144b5c
	vmovss xmm2, dword ptr [rip + int_240498]
	vmovss xmm3, dword ptr [rip + int_240a70]
	vbroadcastss xmm4, dword ptr [rip + int_240a70]
	vsubss xmm1, xmm1, xmm0
	vmaxss xmm2, xmm2, xmm1
	vcmpltss xmm1, xmm3, xmm1
	vblendvps xmm1, xmm2, xmm4, xmm1
	vaddss xmm1, xmm0, xmm1
.L144b5c:
	vmovaps xmm0, xmm1
	ret
	.size step_toward_value, . - step_toward_value
.endif

// Returns the distance between two points.
.ifndef FROM_C_get_point_distance
	.section .text.get_point_distance,"ax",@progbits
	.globl get_point_distance
	.type get_point_distance,@function
get_point_distance:
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	vmovss xmm2, dword ptr [rdi + 8]
	vsubss xmm1, xmm1, dword ptr [rsi + 4]
	vsubss xmm0, xmm0, dword ptr [rsi]
	vsubss xmm2, xmm2, dword ptr [rsi + 8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vsqrtss xmm0, xmm1, xmm1
	ret
	.size get_point_distance, . - get_point_distance
.endif

// Clamps a float to -1..1, with zero for non-finite.
.ifndef FROM_C_clamp_to_unit_range
	.section .text.clamp_to_unit_range,"ax",@progbits
	.globl clamp_to_unit_range
	.type clamp_to_unit_range,@function
clamp_to_unit_range:
	vsubss xmm2, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm2, xmm1
	jne .L14736b
	jp .L14736b
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm0, xmm1
	ja .L14736b
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	vmaxss xmm1, xmm1, xmm0
.L14736b:
	vmovaps xmm0, xmm1
	ret
	.size clamp_to_unit_range, . - clamp_to_unit_range
.endif

// Converts a 0..1 float to 0..255.
.ifndef FROM_C_float_to_byte
	.section .text.float_to_byte,"ax",@progbits
	.globl float_to_byte
	.type float_to_byte,@function
float_to_byte:
	vmovss xmm2, dword ptr [rip + int_240660]
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	vsubss xmm1, xmm0, xmm0
	mov eax, 255
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xa6,0x8d,0x0f,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x99,0x8e,0x0f,0x00
.endif
	vcvttss2si ecx, xmm2
	vxorps xmm2, xmm2, xmm2
	cmovb eax, ecx
	xor ecx, ecx
	vucomiss xmm1, xmm2
	cmovne eax, ecx
	cmovp eax, ecx
	vucomiss xmm0, xmm2
	cmovbe eax, ecx
	ret
	.size float_to_byte, . - float_to_byte
.endif

// Moves 40 percent toward a target, snapping when very close.
.ifndef FROM_C_smooth_toward_value
	.section .text.smooth_toward_value,"ax",@progbits
	.globl smooth_toward_value
	.type smooth_toward_value,@function
smooth_toward_value:
	vbroadcastss xmm3, dword ptr [rip + int_240984]
	vsubss xmm2, xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0xd1,0x94,0x0f,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0xc0,0x95,0x0f,0x00
.endif
	vandps xmm3, xmm2, xmm3
	vcmpltss xmm2, xmm3, dword ptr [rip + int_2403c8]
	vblendvps xmm0, xmm0, xmm1, xmm2
	ret
	.size smooth_toward_value, . - smooth_toward_value
.endif

// Converts seconds to milliseconds, zero when out of range.
.ifndef FROM_C_seconds_to_milliseconds
	.section .text.seconds_to_milliseconds,"ax",@progbits
	.globl seconds_to_milliseconds
	.type seconds_to_milliseconds,@function
seconds_to_milliseconds:
	vmovss xmm1, dword ptr [rip + int_240a08]
	xor ecx, ecx
	vucomiss xmm1, xmm0
	vmulss xmm1, xmm0, dword ptr [rip + int_23fc90]
	vcvttss2si rax, xmm1
	vxorps xmm1, xmm1, xmm1
	cmovbe eax, ecx
	vucomiss xmm0, xmm1
	cmovbe eax, ecx
	ret
	.size seconds_to_milliseconds, . - seconds_to_milliseconds
.endif

// Multiplies two quaternions.
.ifndef FROM_C_multiply_quaternions_14bd50
	.section .text.multiply_quaternions_14bd50,"ax",@progbits
	.globl multiply_quaternions_14bd50
	.type multiply_quaternions_14bd50,@function
multiply_quaternions_14bd50:
	vmovups xmm1, xmmword ptr [rsi]
	vmovsd xmm0, qword ptr [rdi + 4]
	vbroadcastss xmm4, dword ptr [rip + int_2402b4]
	vmovss xmm3, dword ptr [rdi + 8]
	vbroadcastss xmm6, dword ptr [rdi]
	vbroadcastss xmm7, dword ptr [rdi + 12]
	vxorps xmm3, xmm3, xmm4
	vxorps xmm5, xmm0, xmm4
	vxorps xmm4, xmm1, xmm4
	vshufps xmm2, xmm1, xmm1, 177
	vblendps xmm4, xmm4, xmm1, 10
	vshufps xmm4, xmm4, xmm4, 27
	vmulps xmm4, xmm6, xmm4
	vfmadd213ps xmm7, xmm1, xmm4
	vshufps xmm4, xmm0, xmm5, 0
	vshufpd xmm1, xmm1, xmm1, 1
	vinsertps xmm0, xmm3, xmm0, 92
	vshufps xmm0, xmm0, xmm0, 20
	vfmadd213ps xmm1, xmm4, xmm7
	vfmadd213ps xmm0, xmm2, xmm1
	vmovups xmmword ptr [rdx], xmm0
	ret
	.size multiply_quaternions_14bd50, . - multiply_quaternions_14bd50
.endif

// Returns the absolute value of a float.
.ifndef FROM_C_absolute_float
	.section .text.absolute_float,"ax",@progbits
	.globl absolute_float
	.type absolute_float,@function
absolute_float:
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm1, xmm0, xmm1
	vmaxss xmm0, xmm1, xmm0
	ret
	.size absolute_float, . - absolute_float
.endif

// Unsure: converts a count using a value measured by another helper.
.ifndef FROM_C_scale_by_frame_rate
	.section .text.scale_by_frame_rate,"ax",@progbits
	.globl scale_by_frame_rate
	.type scale_by_frame_rate,@function
scale_by_frame_rate:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_clamped_day_length
	cmp eax, 33332
	ja .L14e83b
	imul edx, ebx, 33333
	mov ecx, eax
	shr eax
	add eax, edx
	xor edx, edx
	div ecx
	mov ebx, eax
.L14e83b:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size scale_by_frame_rate, . - scale_by_frame_rate
.endif

// Applies the smootherstep curve to a 0..1 value.
.ifndef FROM_C_smootherstep
	.section .text.smootherstep,"ax",@progbits
	.globl smootherstep
	.type smootherstep,@function
smootherstep:
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	jae .L14eace
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm0, xmm1
	jae .L14eace
	vmovss xmm2, dword ptr [rip + int_23ffcc]
	vmulss xmm1, xmm0, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xeb,0x1e,0x0f,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xda,0x1f,0x0f,0x00
.endif
	vmulss xmm1, xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x4e,0x12,0x0f,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x45,0x13,0x0f,0x00
.endif
	vmulss xmm1, xmm1, xmm2
.L14eace:
	vmovaps xmm0, xmm1
	ret
	.size smootherstep, . - smootherstep
.endif

// Computes a sine with a polynomial.
.ifndef FROM_C_fast_sine
	.section .text.fast_sine,"ax",@progbits
	.globl fast_sine
	.type fast_sine,@function
fast_sine:
	vmulss xmm0, xmm0, dword ptr [rip + math_int_240958]
	vcvttps2dq xmm1, xmm0
	vcvtdq2ps xmm1, xmm1
	vsubss xmm0, xmm0, xmm1
	vucomiss xmm0, dword ptr [rip + int_240138]
	jbe .L14eafb
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	jmp .L14eb12
.L14eafb:
	vaddss xmm1, xmm0, dword ptr [rip + int_23fd10]
	vcmpltss xmm2, xmm0, dword ptr [rip + int_24022c]
	vblendvps xmm0, xmm0, xmm1, xmm2
.L14eb12:
	vmulss xmm0, xmm0, dword ptr [rip + int_23fc04]
	vucomiss xmm0, dword ptr [rip + int_240148]
	jbe .L14eb32
	vmovss xmm1, dword ptr [rip + int_240844]
	vsubss xmm0, xmm1, xmm0
	jmp .L14eb4d
.L14eb32:
	vmovss xmm1, dword ptr [rip + int_240560]
	vcmpltss xmm2, xmm0, dword ptr [rip + int_23fca8]
	vsubss xmm1, xmm1, xmm0
	vblendvps xmm0, xmm0, xmm1, xmm2
.L14eb4d:
	vmulss xmm1, xmm0, xmm0
	vdivss xmm2, xmm1, dword ptr [rip + math_int_23fdc0]
	vaddss xmm2, xmm2, dword ptr [rip + math_int_240280]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x3a,0x1f,0x0f,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x29,0x20,0x0f,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0xa9,0x1c,0x0f,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x98,0x1d,0x0f,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x94,0x11,0x0f,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x8b,0x12,0x0f,0x00
.endif
	vmulss xmm0, xmm0, xmm2
	ret
	.size fast_sine, . - fast_sine
.endif

// Returns a smooth rise and fall around zero.
.ifndef FROM_C_smooth_pulse_window
	.section .text.smooth_pulse_window,"ax",@progbits
	.globl smooth_pulse_window
	.type smooth_pulse_window,@function
smooth_pulse_window:
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
	vxorps xmm3, xmm1, xmm3
	vucomiss xmm3, xmm0
	vxorps xmm3, xmm3, xmm3
	ja .L14ebc9
	vucomiss xmm0, xmm2
	ja .L14ebc9
	vucomiss xmm3, xmm0
	jbe .L14ebb5
	vdivss xmm0, xmm0, xmm1
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	jmp smootherstep
.L14ebb5:
	vdivss xmm0, xmm0, xmm2
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vsubss xmm0, xmm1, xmm0
	vmulss xmm3, xmm0, xmm0
.L14ebc9:
	vmovaps xmm0, xmm3
	ret
	.size smooth_pulse_window, . - smooth_pulse_window
.endif

// Unsure: passes its arguments and a 16-byte value on to a helper.
.ifndef FROM_C_forward_with_vector
	.section .text.forward_with_vector,"ax",@progbits
	.globl forward_with_vector
	.type forward_with_vector,@function
forward_with_vector:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovups ymm0, ymmword ptr [rdx]
	mov rdi, rsi
	vmovups ymmword ptr [rsp], ymm0
	vzeroupper
	call freeze_entity_once
	add rsp, 32
	pop rbp
	ret
	.size forward_with_vector, . - forward_with_vector
.endif

// Picks a random unit vector.
.ifndef FROM_C_random_direction_2d
	.section .text.random_direction_2d,"ax",@progbits
	.globl random_direction_2d
	.type random_direction_2d,@function
random_direction_2d:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov dword ptr [rdi], 1065353216
	and dword ptr [rsi], 0
	mov rbx, rsi
	mov r14, rdi
	push 9
	pop r15
.L152d12:
	dec r15d
	je .L152d8d
	mov edi, 201
	call get_random_below_1049e0
	vmovss xmm1, dword ptr [rip + int_24057c]
	mov eax, eax
	mov edi, 201
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 28], xmm0
	call get_random_below_1049e0
	mov eax, eax
	vmovss xmm3, dword ptr [rbp - 28]
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm0, xmm0, dword ptr [rip + int_24057c]
	vmulss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm3, xmm3
	vucomiss xmm1, dword ptr [rip + int_240a00]
	jbe .L152d12
	vmovss xmm2, dword ptr [rip + int_240a04]
	vucomiss xmm2, xmm1
	jb .L152d12
	vsqrtss xmm1, xmm1, xmm1
	vdivss xmm2, xmm3, xmm1
	vdivss xmm0, xmm0, xmm1
	vmovss dword ptr [r14], xmm2
	vmovss dword ptr [rbx], xmm0
.L152d8d:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size random_direction_2d, . - random_direction_2d
.endif

// Turns a 2D unit vector by a small amount and renormalises it.
.ifndef FROM_C_rotate_vector_2d
	.section .text.rotate_vector_2d,"ax",@progbits
	.globl rotate_vector_2d
	.type rotate_vector_2d,@function
rotate_vector_2d:
	vmovss xmm1, dword ptr [rdi]
	vmovss xmm2, dword ptr [rdi + 4]
	vmovaps xmm3, xmm0
	vfmadd213ss xmm0, xmm1, xmm2
	vfnmadd213ss xmm3, xmm2, xmm1
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmulss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm3, xmm3
	vsqrtss xmm1, xmm1, xmm1
	vdivss xmm1, xmm2, xmm1
	vmulss xmm2, xmm3, xmm1
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [rdi], xmm2
	vmovss dword ptr [rdi + 4], xmm0
	ret
	.size rotate_vector_2d, . - rotate_vector_2d
.endif

// Returns how far a box reaches along a direction.
.ifndef FROM_C_get_box_support_distance
	.section .text.get_box_support_distance,"ax",@progbits
	.globl get_box_support_distance
	.type get_box_support_distance,@function
get_box_support_distance:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rcx
	mov r14, rdx
	mov r15, rsi
	mov r12, rdi
	xor r13d, r13d
	vxorps xmm0, xmm0, xmm0
.L157ea6:
	cmp r13, 3
	je .L157ee4
	mov rdi, r12
	mov rsi, rbx
	vmovss dword ptr [rbp - 44], xmm0
	call dot_product_3d_106b1c
	vxorps xmm1, xmm1, xmm1
	mov rax, r14
	vucomiss xmm1, xmm0
	ja .L157ecc
	mov rax, r15
.L157ecc:
	vmovss xmm1, dword ptr [rbp - 44]
	add r12, 16
	vfmadd231ss xmm1, xmm0, dword ptr [rax + 4*r13]
	inc r13
	vmovaps xmm0, xmm1
	jmp .L157ea6
.L157ee4:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_box_support_distance, . - get_box_support_distance
.endif

// Multiplies a 3D vector by a factor.
.ifndef FROM_C_scale_vector_in_place
	.section .text.scale_vector_in_place,"ax",@progbits
	.globl scale_vector_in_place
	.type scale_vector_in_place,@function
scale_vector_in_place:
	vmovsd xmm1, qword ptr [rdi]
	vbroadcastss xmm2, xmm0
	vmulps xmm1, xmm2, xmm1
	vmovlps qword ptr [rdi], xmm1
	vmulss xmm0, xmm0, dword ptr [rdi + 8]
	vmovss dword ptr [rdi + 8], xmm0
	ret
	.size scale_vector_in_place, . - scale_vector_in_place
.endif

// Converts a packed vertex with offsets into a world point.
.ifndef FROM_C_transform_bound_vertex
	.section .text.transform_bound_vertex,"ax",@progbits
	.globl transform_bound_vertex
	.type transform_bound_vertex,@function
transform_bound_vertex:
	vmovss xmm3, dword ptr [rip + int_23fd10]
	movsx eax, word ptr [rdi + 124]
	vaddss xmm4, xmm3, dword ptr [rdi + 92]
	vaddss xmm3, xmm3, dword ptr [rdi + 108]
	vmulss xmm0, xmm0, xmm4
	vmulss xmm1, xmm1, xmm4
	vmovss xmm4, dword ptr [rip + int_2409f8]
	vmulss xmm2, xmm2, xmm3
	vcvtsi2ss xmm3, xmm15, eax
	vfmadd213ss xmm3, xmm4, dword ptr [rdi + 112]
	vfmadd231ss xmm3, xmm0, dword ptr [rdi + 64]
	vfmadd231ss xmm3, xmm1, dword ptr [rdi + 80]
	vfmadd231ss xmm3, xmm2, dword ptr [rdi + 96]
	vmovss dword ptr [rsi], xmm3
	movsx eax, word ptr [rdi + 126]
	vcvtsi2ss xmm3, xmm15, eax
	vfmadd213ss xmm3, xmm4, dword ptr [rdi + 116]
	vfmadd231ss xmm3, xmm0, dword ptr [rdi + 68]
	vfmadd231ss xmm3, xmm1, dword ptr [rdi + 84]
	vfmadd231ss xmm3, xmm2, dword ptr [rdi + 100]
	vmovss dword ptr [rsi + 4], xmm3
	vmovss xmm3, dword ptr [rdi + 72]
	vfmadd213ss xmm3, xmm0, dword ptr [rdi + 120]
	vfmadd231ss xmm3, xmm1, dword ptr [rdi + 88]
	vfmadd231ss xmm3, xmm2, dword ptr [rdi + 104]
	vmovss dword ptr [rsi + 8], xmm3
	ret
	.size transform_bound_vertex, . - transform_bound_vertex
.endif

// Searches the table and stores the key in the header when it is not found.
.ifndef FROM_C_find_or_note_missing_key
	.section .text.find_or_note_missing_key,"ax",@progbits
	.globl find_or_note_missing_key
	.type find_or_note_missing_key,@function
find_or_note_missing_key:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edx
	mov r14, rdi
	call get_cached_item_index
	test eax, eax
	jns .L15c342
	mov dword ptr [r14 + 12], ebx
.L15c342:
	pop rbx
	pop r14
	pop rbp
	ret
	.size find_or_note_missing_key, . - find_or_note_missing_key
.endif

// Wraps an angle into -180 to 180 degrees.
.ifndef FROM_C_wrap_angle_degrees
	.section .text.wrap_angle_degrees,"ax",@progbits
	.globl wrap_angle_degrees
	.type wrap_angle_degrees,@function
wrap_angle_degrees:
	vmovss xmm1, dword ptr [rip + int_240664]
	vmovss xmm2, dword ptr [rip + int_24004c]
.L15c8e2:
	vucomiss xmm0, xmm1
	jbe .L15c8ee
	vaddss xmm0, xmm0, xmm2
	jmp .L15c8e2
.L15c8ee:
	vmovss xmm1, dword ptr [rip + int_240048]
	vmovss xmm2, dword ptr [rip + int_240558]
.L15c8fe:
	vucomiss xmm1, xmm0
	jbe .L15c90a
	vaddss xmm0, xmm0, xmm2
	jmp .L15c8fe
.L15c90a:
	ret
	.size wrap_angle_degrees, . - wrap_angle_degrees
.endif

// Wraps an angle into -pi to pi.
.ifndef FROM_C_wrap_angle_radians
	.section .text.wrap_angle_radians,"ax",@progbits
	.globl wrap_angle_radians
	.type wrap_angle_radians,@function
wrap_angle_radians:
	vucomiss xmm0, dword ptr [rip + int_240844]
	jbe .L15feba
	vaddss xmm0, xmm0, dword ptr [rip + int_240700]
	ret
.L15feba:
	vaddss xmm1, xmm0, dword ptr [rip + int_23fc04]
	vcmpltss xmm2, xmm0, dword ptr [rip + int_240560]
	vblendvps xmm0, xmm0, xmm1, xmm2
	ret
	.size wrap_angle_radians, . - wrap_angle_radians
.endif

// Checks two points are within a horizontal distance.
.ifndef FROM_C_is_within_flat_distance
	.section .text.is_within_flat_distance,"ax",@progbits
	.globl is_within_flat_distance
	.type is_within_flat_distance,@function
is_within_flat_distance:
	vmovss xmm2, dword ptr [rdi + 4]
	vmovss xmm1, dword ptr [rdi]
	vmulss xmm0, xmm0, xmm0
	xor eax, eax
	vsubss xmm2, xmm2, dword ptr [rsi + 4]
	vsubss xmm1, xmm1, dword ptr [rsi]
	vmulss xmm2, xmm2, xmm2
	vfmadd231ss xmm2, xmm1, xmm1
	vucomiss xmm0, xmm2
	seta al
	ret
	.size is_within_flat_distance, . - is_within_flat_distance
.endif

// Approximates the two argument arctangent.
.ifndef FROM_C_compute_atan2
	.section .text.compute_atan2,"ax",@progbits
	.globl compute_atan2
	.type compute_atan2,@function
compute_atan2:
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
	vinsertps xmm2, xmm0, xmm1, 16
	vxorps xmm7, xmm7, xmm7
	vcmpltss xmm1, xmm1, xmm7
	vcmpltss xmm0, xmm7, xmm0
	vxorps xmm4, xmm2, xmm3
	vmaxps xmm2, xmm4, xmm2
	vmovshdup xmm4, xmm2
	vminss xmm5, xmm2, xmm4
	vmaxss xmm6, xmm4, xmm2
	vcmpltss xmm2, xmm4, xmm2
	vmovss xmm4, dword ptr [rip + int_240844]
	vdivss xmm5, xmm5, xmm6
	vcmpltss xmm6, xmm7, xmm6
	vandps xmm5, xmm6, xmm5
	vmulss xmm6, xmm5, dword ptr [rip + math_int_24095c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0xdd,0xce,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0xd0,0xcf,0x0d,0x00
.endif
	vmulss xmm5, xmm5, xmm6
	vmovss xmm6, dword ptr [rip + int_240348]
	vsubss xmm6, xmm6, xmm5
	vblendvps xmm2, xmm5, xmm6, xmm2
	vsubss xmm4, xmm4, xmm2
	vblendvps xmm1, xmm2, xmm4, xmm1
	vxorps xmm2, xmm1, xmm3
	vblendvps xmm0, xmm1, xmm2, xmm0
	ret
	.size compute_atan2, . - compute_atan2
.endif

// Returns the 3D distance between two points.
.ifndef FROM_C_get_point_distance_1654ff
	.section .text.get_point_distance_1654ff,"ax",@progbits
	.globl get_point_distance_1654ff
	.type get_point_distance_1654ff,@function
get_point_distance_1654ff:
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	vmovss xmm2, dword ptr [rdi + 8]
	vsubss xmm1, xmm1, dword ptr [rsi + 4]
	vsubss xmm0, xmm0, dword ptr [rsi]
	vsubss xmm2, xmm2, dword ptr [rsi + 8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vsqrtss xmm0, xmm1, xmm1
	ret
	.size get_point_distance_1654ff, . - get_point_distance_1654ff
.endif

// Approximates the sine of an angle with a series.
.ifndef FROM_C_compute_sine
	.section .text.compute_sine,"ax",@progbits
	.globl compute_sine
	.type compute_sine,@function
compute_sine:
	vdivsd xmm1, xmm0, qword ptr [rip + math_long_242ec8]
	vcvttsd2si rax, xmm1
	vcvtsi2sd xmm1, xmm15, rax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0x99,0x0d,0x46,0xbb,0x0d,0x00
.else
	.byte 0xc4,0xe2,0xf9,0x99,0x0d,0xb0,0xbb,0x0d,0x00
.endif
	vucomisd xmm1, qword ptr [rip + math_long_2435f0]
	jbe .L1674d6
	vaddsd xmm0, xmm1, qword ptr [rip + math_long_243008]
	jmp .L1674ed
.L1674d6:
	vaddsd xmm0, xmm1, qword ptr [rip + math_long_242ec8]
	vcmpltsd xmm2, xmm1, qword ptr [rip + math_long_243a48]
	vblendvpd xmm0, xmm1, xmm0, xmm2
.L1674ed:
	vmulsd xmm1, xmm0, xmm0
	vdivsd xmm2, xmm1, qword ptr [rip + long_2426e8]
	vdivsd xmm4, xmm1, qword ptr [rip + long_2427a0]
	vdivsd xmm5, xmm1, qword ptr [rip + long_243a20]
	vmovsd xmm3, qword ptr [rip + long_243370]
	vdivsd xmm1, xmm1, qword ptr [rip + long_242ae0]
	vaddsd xmm2, xmm2, xmm3
	vfmadd213sd xmm4, xmm2, xmm3
	vfmadd213sd xmm5, xmm4, xmm3
	vfmadd213sd xmm1, xmm5, xmm3
	vmulsd xmm0, xmm0, xmm1
	ret
	.size compute_sine, . - compute_sine
.endif

// Unsure: converts degrees to radians and calls a trig function.
.ifndef FROM_C_trig_from_degrees
	.section .text.trig_from_degrees,"ax",@progbits
	.globl trig_from_degrees
	.type trig_from_degrees,@function
trig_from_degrees:
	vcvtsi2ss xmm0, xmm15, edi
	vmulss xmm0, xmm0, dword ptr [rip + int_240a68]
	jmp cos_approx
	.size trig_from_degrees, . - trig_from_degrees
.endif

// Divides three integers by 1000 into a vector.
.ifndef FROM_C_convert_millimetres_to_metres
	.section .text.convert_millimetres_to_metres,"ax",@progbits
	.globl convert_millimetres_to_metres
	.type convert_millimetres_to_metres,@function
convert_millimetres_to_metres:
	vcvtsi2ss xmm0, xmm15, dword ptr [rdi]
	vbroadcastss xmm2, dword ptr [rip + int_23fc90]
	vcvtsi2ss xmm1, xmm15, dword ptr [rdi + 4]
	vinsertps xmm0, xmm0, xmm1, 28
	vcvtsi2ss xmm1, xmm15, dword ptr [rdi + 8]
	vinsertps xmm0, xmm0, xmm1, 40
	vdivps xmm0, xmm0, xmm2
	ret
	.size convert_millimetres_to_metres, . - convert_millimetres_to_metres
.endif

// Builds a half angle rotation vector about one axis.
.ifndef FROM_C_make_axis_rotation
	.section .text.make_axis_rotation,"ax",@progbits
	.globl make_axis_rotation
	.type make_axis_rotation,@function
make_axis_rotation:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	vcvtsi2ss xmm0, xmm15, esi
	vmulss xmm0, xmm0, dword ptr [rip + int_240aac]
	mov ebx, edi
	vmovss dword ptr [rbp - 12], xmm0
	call cos_approx
	vinsertps xmm0, xmm0, xmm0, 55
	vmovaps xmmword ptr [rbp - 32], xmm0
	vmovss xmm0, dword ptr [rbp - 12]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fca8]
	call cos_approx
	vmovd xmm1, ebx
	vmovaps xmm2, xmmword ptr [rbp - 32]
	vbroadcastss xmm0, xmm0
	vpbroadcastd xmm1, xmm1
	vpcmpeqd xmm1, xmm1, xmmword ptr [rip + block_2412c0]
	vblendvps xmm0, xmm2, xmm0, xmm1
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size make_axis_rotation, . - make_axis_rotation
.endif

// Returns the squared distance from a point to a line segment.
.ifndef FROM_C_get_squared_distance_to_segment
	.section .text.get_squared_distance_to_segment,"ax",@progbits
	.globl get_squared_distance_to_segment
	.type get_squared_distance_to_segment,@function
get_squared_distance_to_segment:
	vxorps xmm1, xmm1, xmm1
	xor eax, eax
	vxorps xmm2, xmm2, xmm2
.L16af9a:
	cmp rax, 3
	je .L16afc6
	vmovss xmm0, dword ptr [rdx + 4*rax]
	vmovss xmm3, dword ptr [rsi + 4*rax]
	vmovss xmm4, dword ptr [rdi + 4*rax]
	inc rax
	vsubss xmm0, xmm0, xmm3
	vsubss xmm3, xmm4, xmm3
	vfmadd231ss xmm2, xmm0, xmm0
	vfmadd231ss xmm1, xmm0, xmm3
	jmp .L16af9a
.L16afc6:
	vxorps xmm0, xmm0, xmm0
	vxorps xmm3, xmm3, xmm3
	vucomiss xmm2, xmm0
	jbe .L16afed
	vdivss xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vminss xmm2, xmm2, xmm1
	vcmpltss xmm1, xmm1, xmm3
	vandnps xmm3, xmm1, xmm2
.L16afed:
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	xor eax, eax
	vxorps xmm1, xmm3, xmm1
.L16affc:
	cmp rax, 3
	je .L16b028
	vmovss xmm2, dword ptr [rdi + 4*rax]
	vmovss xmm3, dword ptr [rsi + 4*rax]
	vmovss xmm4, dword ptr [rdx + 4*rax]
	inc rax
	vsubss xmm2, xmm2, xmm3
	vsubss xmm3, xmm4, xmm3
	vfmadd213ss xmm3, xmm1, xmm2
	vfmadd231ss xmm0, xmm3, xmm3
	jmp .L16affc
.L16b028:
	ret
	.size get_squared_distance_to_segment, . - get_squared_distance_to_segment
.endif

// Evaluates an easing curve that overshoots before settling at one.
.ifndef FROM_C_ease_out_with_overshoot
	.section .text.ease_out_with_overshoot,"ax",@progbits
	.globl ease_out_with_overshoot
	.type ease_out_with_overshoot,@function
ease_out_with_overshoot:
	vmulss xmm0, xmm0, dword ptr [rip + int_24033c]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vxorps xmm3, xmm3, xmm3
	vminss xmm2, xmm1, xmm0
	vaddss xmm2, xmm2, dword ptr [rip + int_23ffc8]
	vcmpltss xmm0, xmm0, xmm3
	vbroadcastss xmm3, dword ptr [rip + int_23ffc8]
	vblendvps xmm2, xmm2, xmm3, xmm0
	vmulss xmm0, xmm2, dword ptr [rip + int_23fd48]
	vmulss xmm3, xmm2, xmm0
	vmulss xmm0, xmm2, dword ptr [rip + int_240680]
	vfmadd213ss xmm3, xmm2, xmm1
	vfmadd213ss xmm0, xmm2, xmm3
	ret
	.size ease_out_with_overshoot, . - ease_out_with_overshoot
.endif

// Normalises a three value vector if it is long enough.
.ifndef FROM_C_normalize_vector_16d80d
	.section .text.normalize_vector_16d80d,"ax",@progbits
	.globl normalize_vector_16d80d
	.type normalize_vector_16d80d,@function
normalize_vector_16d80d:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rsi, rdi
	mov rbx, rdi
	call dot_product_3d
	vsqrtss xmm0, xmm0, xmm0
	xor eax, eax
	vucomiss xmm0, dword ptr [rip + int_240a60]
	jbe .L16d84c
	xor ecx, ecx
	push 1
	pop rax
.L16d833:
	cmp rcx, 3
	je .L16d84c
	vmovss xmm1, dword ptr [rbx + 4*rcx]
	vdivss xmm1, xmm1, xmm0
	vmovss dword ptr [rbx + 4*rcx], xmm1
	inc rcx
	jmp .L16d833
.L16d84c:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size normalize_vector_16d80d, . - normalize_vector_16d80d
.endif

// Writes the cross product of two vectors.
.ifndef FROM_C_cross_product_16d853
	.section .text.cross_product_16d853,"ax",@progbits
	.globl cross_product_16d853
	.type cross_product_16d853,@function
cross_product_16d853:
	vmovsd xmm2, qword ptr [rdi + 4]
	vmovsd xmm3, qword ptr [rsi + 4]
	vmovss xmm1, dword ptr [rdi]
	vmovss xmm0, dword ptr [rsi]
	vmovshdup xmm4, xmm2
	vmovshdup xmm5, xmm3
	vinsertps xmm4, xmm4, xmm1, 16
	vinsertps xmm5, xmm5, xmm0, 16
	vmulss xmm0, xmm2, xmm0
	vmulps xmm4, xmm4, xmm3
	vfmsub231ss xmm0, xmm1, xmm3
	vfmsub213ps xmm5, xmm2, xmm4
	vmovlps qword ptr [rdx], xmm5
	vmovss dword ptr [rdx + 8], xmm0
	ret
	.size cross_product_16d853, . - cross_product_16d853
.endif

// Returns the absolute value of a float.
.ifndef FROM_C_absolute_float_16da5d
	.section .text.absolute_float_16da5d,"ax",@progbits
	.globl absolute_float_16da5d
	.type absolute_float_16da5d,@function
absolute_float_16da5d:
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm1, xmm0, xmm1
	vmaxss xmm0, xmm1, xmm0
	ret
	.size absolute_float_16da5d, . - absolute_float_16da5d
.endif

// Clamps to 0..1 and applies the smoothstep curve.
.ifndef FROM_C_smoothstep_clamped
	.section .text.smoothstep_clamped,"ax",@progbits
	.globl smoothstep_clamped
	.type smoothstep_clamped,@function
smoothstep_clamped:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vxorps xmm2, xmm2, xmm2
	vmovss xmm3, dword ptr [rip + int_23fd6c]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0x43,0x2d,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0xc5,0x2d,0x0d,0x00
.endif
	vmulss xmm1, xmm0, xmm0
	vmulss xmm0, xmm1, xmm3
	ret
	.size smoothstep_clamped, . - smoothstep_clamped
.endif

// Computes the sine and cosine of an angle.
.ifndef FROM_C_compute_sine_cosine
	.section .text.compute_sine_cosine,"ax",@progbits
	.globl compute_sine_cosine
	.type compute_sine_cosine,@function
compute_sine_cosine:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	vaddss xmm1, xmm0, dword ptr [rip + int_240700]
	vmovss xmm2, dword ptr [rip + int_240844]
	mov r14, rsi
	mov rbx, rdi
	vcmpltss xmm2, xmm2, xmm0
	vblendvps xmm0, xmm0, xmm1, xmm2
	vmovaps xmmword ptr [rbp - 32], xmm0
	call absolute_float_16da5d
	vmovaps xmm5, xmmword ptr [rbp - 32]
	vbroadcastss xmm2, dword ptr [rip + int_240844]
	vbroadcastss xmm3, dword ptr [rip + int_240560]
	vxorps xmm1, xmm1, xmm1
	vmovss xmm4, dword ptr [rip + int_23fd10]
	vcmpltss xmm1, xmm1, xmm5
	vblendvps xmm1, xmm3, xmm2, xmm1
	vmovss xmm2, dword ptr [rip + int_240348]
	vmovss xmm3, dword ptr [rip + math_int_240624]
	vsubss xmm1, xmm1, xmm5
	vcmpltss xmm0, xmm2, xmm0
	vblendvps xmm0, xmm5, xmm1, xmm0
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm2, xmm0, xmm1
	vmulss xmm2, xmm0, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0x69,0x2a,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0xef,0x2a,0x0d,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0x24,0x29,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0xaa,0x29,0x0d,0x00
.endif
	vfmadd213ss xmm3, xmm2, xmm4
	vmulss xmm3, xmm0, xmm3
	vcmpeqss xmm0, xmm0, xmm5
	vmovss dword ptr [r14], xmm3
	vmovss xmm3, dword ptr [rip + math_int_240abc]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0x30,0x28,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0xb6,0x28,0x0d,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0x2b,0x24,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0xb1,0x24,0x0d,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0xba,0x25,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0x40,0x26,0x0d,0x00
.endif
	vfmadd213ss xmm3, xmm2, xmm4
	vxorps xmm1, xmm3, xmm1
	vblendvps xmm0, xmm1, xmm3, xmm0
	vmovss dword ptr [rbx], xmm0
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size compute_sine_cosine, . - compute_sine_cosine
.endif

// Turns a phase into a smoothed up and down wave.
.ifndef FROM_C_compute_triangle_wave
	.section .text.compute_triangle_wave,"ax",@progbits
	.globl compute_triangle_wave
	.type compute_triangle_wave,@function
compute_triangle_wave:
	vroundss xmm1, xmm0, xmm0, 9
	vmovss xmm2, dword ptr [rip + int_23fd6c]
	vsubss xmm0, xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x62,0x25,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xe8,0x25,0x0d,0x00
.endif
	vaddss xmm1, xmm0, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_240138]
	vblendvps xmm0, xmm2, xmm1, xmm0
	jmp smoothstep_clamped
	.size compute_triangle_wave, . - compute_triangle_wave
.endif

// Returns the heading angle of a direction vector.
.ifndef FROM_C_get_heading_from_direction
	.section .text.get_heading_from_direction,"ax",@progbits
	.globl get_heading_from_direction
	.type get_heading_from_direction,@function
get_heading_from_direction:
	vmovss xmm0, dword ptr [rdi]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rdi + 4]
	jmp atan2_approx
	.size get_heading_from_direction, . - get_heading_from_direction
.endif

// Approximates the two argument arctangent.
.ifndef FROM_C_compute_atan2_fast
	.section .text.compute_atan2_fast,"ax",@progbits
	.globl compute_atan2_fast
	.type compute_atan2_fast,@function
compute_atan2_fast:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovss dword ptr [rbp - 4], xmm0
	vmovaps xmm0, xmm1
	vmovss dword ptr [rbp - 12], xmm1
	call absolute_float_16da5d
	vmovss dword ptr [rbp - 8], xmm0
	vmovss xmm0, dword ptr [rbp - 4]
	call absolute_float_16da5d
	vmovss xmm4, dword ptr [rbp - 8]
	vmovss xmm3, dword ptr [rip + math_int_23fdc8]
	vmaxss xmm2, xmm4, xmm0
	vaddss xmm2, xmm2, dword ptr [rip + int_240b34]
	vminss xmm1, xmm4, xmm0
	vcmpltss xmm0, xmm4, xmm0
	vmovss xmm4, dword ptr [rbp - 4]
	vdivss xmm1, xmm1, xmm2
	vmulss xmm2, xmm1, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0x60,0x11,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0xe6,0x11,0x0d,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0x27,0x0b,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0xb1,0x0b,0x0d,0x00
.endif
	vmulss xmm2, xmm2, xmm3
	vmovss xmm3, dword ptr [rbp - 12]
	vfmadd213ss xmm2, xmm1, xmm1
	vmovss xmm1, dword ptr [rip + int_240348]
	vsubss xmm1, xmm1, xmm2
	vblendvps xmm0, xmm2, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_240844]
	vxorps xmm2, xmm2, xmm2
	vcmpltss xmm3, xmm3, xmm2
	vcmpltss xmm2, xmm4, xmm2
	vsubss xmm1, xmm1, xmm0
	vblendvps xmm0, xmm0, xmm1, xmm3
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm1, xmm0, xmm1
	vblendvps xmm0, xmm0, xmm1, xmm2
	add rsp, 16
	pop rbp
	ret
	.size compute_atan2_fast, . - compute_atan2_fast
.endif

// Unsure: computes a two argument arctangent from constants.
.ifndef FROM_C_arctangent_of_pair
	.section .text.arctangent_of_pair,"ax",@progbits
	.globl arctangent_of_pair
	.type arctangent_of_pair,@function
arctangent_of_pair:
	sub rsp, 56
	vmovups ymmword ptr [rsp], ymm6
	vmovups ymmword ptr [rsp - 32], ymm5
	vmovups ymmword ptr [rsp - 64], ymm4
	vmovups ymmword ptr [rsp - 96], ymm3
	vmovups ymmword ptr [rsp - 128], ymm2
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vxorps xmm3, xmm1, xmm2
	vxorps xmm2, xmm0, xmm2
	vmaxss xmm4, xmm2, xmm0
	vmaxss xmm3, xmm3, xmm1
	vxorps xmm2, xmm2, xmm2
	vmaxss xmm5, xmm3, xmm4
	vucomiss xmm5, xmm2
	jne .L179bfd
	jnp .L179c8c
.L179bfd:
	vminss xmm2, xmm4, xmm3
	vmovss xmm6, dword ptr [rip + math_int_23fc00]
	vcmpltss xmm3, xmm3, xmm4
	vxorps xmm4, xmm4, xmm4
	vdivss xmm2, xmm2, xmm5
	vcmpltss xmm1, xmm1, xmm4
	vcmpltss xmm0, xmm0, xmm4
	vmulss xmm5, xmm2, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0xcf,0x6d,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0x51,0x6e,0x0c,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0x42,0x6d,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0xc4,0x6d,0x0c,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0x81,0x69,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0x07,0x6a,0x0c,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0x7c,0x69,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0x02,0x6a,0x0c,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0x77,0x69,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x51,0xa9,0x35,0xfd,0x69,0x0c,0x00
.endif
	vmovss xmm5, dword ptr [rip + int_240348]
	vmulss xmm2, xmm2, xmm6
	vsubss xmm5, xmm5, xmm2
	vblendvps xmm2, xmm2, xmm5, xmm3
	vmovss xmm3, dword ptr [rip + int_240844]
	vsubss xmm3, xmm3, xmm2
	vblendvps xmm1, xmm2, xmm3, xmm1
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vxorps xmm2, xmm1, xmm2
	vblendvps xmm2, xmm1, xmm2, xmm0
.L179c8c:
	vmovaps xmm0, xmm2
	vmovups ymm2, ymmword ptr [rsp - 128]
	vmovups ymm3, ymmword ptr [rsp - 96]
	vmovups ymm4, ymmword ptr [rsp - 64]
	vmovups ymm5, ymmword ptr [rsp - 32]
	vmovups ymm6, ymmword ptr [rsp]
	add rsp, 56
	vzeroupper
	ret
	.size arctangent_of_pair, . - arctangent_of_pair
.endif

// Computes the arccosine of a clamped value.
.ifndef FROM_C_arccosine_clamped
	.section .text.arccosine_clamped,"ax",@progbits
	.globl arccosine_clamped
	.type arccosine_clamped,@function
arccosine_clamped:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vbroadcastss xmm3, dword ptr [rip + int_23ffc8]
	vminss xmm2, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vblendvps xmm0, xmm2, xmm3, xmm0
	vmovaps xmm2, xmm0
	vfnmadd213ss xmm2, xmm0, xmm1
	vsqrtss xmm1, xmm2, xmm2
	jmp arctangent_of_pair
	.size arccosine_clamped, . - arccosine_clamped
.endif

// Applies an angle rotation to a quaternion.
.ifndef FROM_C_rotate_quaternion_about_axis
	.section .text.rotate_quaternion_about_axis,"ax",@progbits
	.globl rotate_quaternion_about_axis
	.type rotate_quaternion_about_axis,@function
rotate_quaternion_about_axis:
	push rbp
	mov rbp, rsp
	vmovaps xmm1, xmm0
	call cosine_radians
	vmovaps xmm2, xmm0
	vmovaps xmm0, xmm1
	call sine_radians
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
	vmovsd xmm5, qword ptr [rsi]
	vmovups xmm7, xmmword ptr [rsi]
	vmovups xmm8, xmmword ptr [rsi + 12]
	vbroadcastss xmm2, xmm2
	vxorps xmm4, xmm0, xmm3
	vshufps xmm6, xmm5, xmm5, 225
	vmovups xmmword ptr [rdi], xmm7
	vmovups xmmword ptr [rdi + 12], xmm8
	vinsertps xmm0, xmm4, xmm0, 28
	vmulps xmm0, xmm5, xmm0
	vfmadd213ps xmm2, xmm6, xmm0
	vmovlps qword ptr [rdi], xmm2
	test edx, edx
	je .L179d4d
	vxorps xmm1, xmm1, xmm3
.L179d4d:
	vaddss xmm0, xmm1, dword ptr [rsi + 12]
	call wrap_angle_signed
	vmovss dword ptr [rdi + 12], xmm0
	pop rbp
	ret
	.size rotate_quaternion_about_axis, . - rotate_quaternion_about_axis
.endif

// Clamps to 0..1 and applies the smoothstep curve.
.ifndef FROM_C_smoothstep_unit
	.section .text.smoothstep_unit,"ax",@progbits
	.globl smoothstep_unit
	.type smoothstep_unit,@function
smoothstep_unit:
	vmovups ymmword ptr [rsp - 56], ymm2
	vmovups ymmword ptr [rsp - 88], ymm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vxorps xmm2, xmm2, xmm2
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vmovss xmm2, dword ptr [rip + int_23fd6c]
	vandnps xmm0, xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xa0,0x5a,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x22,0x5b,0x0c,0x00
.endif
	vmulss xmm1, xmm0, xmm0
	vmulss xmm0, xmm1, xmm2
	vmovups ymm1, ymmword ptr [rsp - 88]
	vmovups ymm2, ymmword ptr [rsp - 56]
	vzeroupper
	ret
	.size smoothstep_unit, . - smoothstep_unit
.endif

// Unsure: wraps an angle difference into the signed range.
.ifndef FROM_C_wrap_angle_signed
	.section .text.wrap_angle_signed,"ax",@progbits
	.globl wrap_angle_signed
	.type wrap_angle_signed,@function
wrap_angle_signed:
	vmovups ymmword ptr [rsp - 56], ymm2
	vmovups ymmword ptr [rsp - 88], ymm1
	vmulss xmm1, xmm0, dword ptr [rip + math_int_240958]
	vcvttps2dq xmm1, xmm1
	vcvtdq2ps xmm1, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x87,0x59,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x09,0x5a,0x0c,0x00
.endif
	vucomiss xmm1, dword ptr [rip + int_240844]
	jbe .L17ad8d
	vaddss xmm0, xmm1, dword ptr [rip + int_240700]
	jmp .L17ada4
.L17ad8d:
	vaddss xmm0, xmm1, dword ptr [rip + int_23fc04]
	vcmpltss xmm2, xmm1, dword ptr [rip + int_240560]
	vblendvps xmm0, xmm1, xmm0, xmm2
.L17ada4:
	vmovups ymm1, ymmword ptr [rsp - 88]
	vmovups ymm2, ymmword ptr [rsp - 56]
	vzeroupper
	ret
	.size wrap_angle_signed, . - wrap_angle_signed
.endif

// Computes sine through cosine with a quarter turn offset.
.ifndef FROM_C_sine_radians
	.section .text.sine_radians,"ax",@progbits
	.globl sine_radians
	.type sine_radians,@function
sine_radians:
	push rbp
	mov rbp, rsp
	vaddss xmm0, xmm0, dword ptr [rip + int_240258]
	call cosine_radians
	pop rbp
	ret
	.size sine_radians, . - sine_radians
.endif

// Approximates the cosine of an angle.
.ifndef FROM_C_cosine_radians
	.section .text.cosine_radians,"ax",@progbits
	.globl cosine_radians
	.type cosine_radians,@function
cosine_radians:
	vmovups ymmword ptr [rsp - 56], ymm3
	vmovups ymmword ptr [rsp - 88], ymm2
	vmovups ymmword ptr [rsp - 120], ymm1
	vmulss xmm1, xmm0, dword ptr [rip + math_int_240958]
	vcvttps2dq xmm1, xmm1
	vcvtdq2ps xmm1, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x0e,0x59,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x90,0x59,0x0c,0x00
.endif
	vucomiss xmm1, dword ptr [rip + int_240844]
	jbe .L17ae06
	vaddss xmm0, xmm1, dword ptr [rip + int_240700]
	jmp .L17ae1d
.L17ae06:
	vaddss xmm0, xmm1, dword ptr [rip + int_23fc04]
	vcmpltss xmm2, xmm1, dword ptr [rip + int_240560]
	vblendvps xmm0, xmm1, xmm0, xmm2
.L17ae1d:
	vmulss xmm0, xmm0, xmm0
	vdivss xmm1, xmm0, dword ptr [rip + int_240370]
	vdivss xmm3, xmm0, dword ptr [rip + math_int_240b1c]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vaddss xmm1, xmm1, xmm2
	vfmadd213ss xmm3, xmm1, xmm2
	vdivss xmm1, xmm0, dword ptr [rip + int_23ffd8]
	vfmadd213ss xmm1, xmm3, xmm2
	vdivss xmm3, xmm0, dword ptr [rip + int_2402e4]
	vmulss xmm0, xmm0, dword ptr [rip + int_24022c]
	vfmadd213ss xmm3, xmm1, xmm2
	vmovups ymm1, ymmword ptr [rsp - 120]
	vfmadd213ss xmm0, xmm3, xmm2
	vmovups ymm2, ymmword ptr [rsp - 88]
	vmovups ymm3, ymmword ptr [rsp - 56]
	vzeroupper
	ret
	.size cosine_radians, . - cosine_radians
.endif

// Interpolates toward a target with an exponential time factor.
.ifndef FROM_C_approach_value_exponential
	.section .text.approach_value_exponential,"ax",@progbits
	.globl approach_value_exponential
	.type approach_value_exponential,@function
approach_value_exponential:
	vmovups ymmword ptr [rsp - 56], ymm5
	vmovups ymmword ptr [rsp - 88], ymm4
	vmulss xmm2, xmm2, xmm3
	vaddss xmm5, xmm2, dword ptr [rip + int_23ffcc]
	vmovss xmm3, dword ptr [rip + int_240a0c]
	vsubss xmm1, xmm1, xmm0
	vmulss xmm4, xmm2, xmm3
	vfmadd213ss xmm5, xmm2, xmm3
	vdivss xmm3, xmm4, xmm5
	vmovss xmm4, dword ptr [rip + int_23fd48]
	vmovups ymm5, ymmword ptr [rsp - 56]
	vcmpltss xmm2, xmm4, xmm2
	vbroadcastss xmm4, dword ptr [rip + int_23fd1c]
	vblendvps xmm2, xmm3, xmm4, xmm2
	vmovups ymm4, ymmword ptr [rsp - 88]
	vfmadd231ss xmm0, xmm2, xmm1
	vzeroupper
	ret
	.size approach_value_exponential, . - approach_value_exponential
.endif

// Returns the absolute value of a float.
.ifndef FROM_C_absolute_value_camera
	.section .text.absolute_value_camera,"ax",@progbits
	.globl absolute_value_camera
	.type absolute_value_camera,@function
absolute_value_camera:
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm1, xmm0, xmm1
	vmaxss xmm0, xmm1, xmm0
	ret
	.size absolute_value_camera, . - absolute_value_camera
.endif

// Normalises a three value vector.
.ifndef FROM_C_normalize_path_vector
	.section .text.normalize_path_vector,"ax",@progbits
	.globl normalize_path_vector
	.type normalize_path_vector,@function
normalize_path_vector:
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rdi + 8]
	vfmadd213ss xmm0, xmm0, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rip + int_2408b8]
	jbe .L1830f2
	xor eax, eax
.L1830d9:
	cmp rax, 3
	je .L1830f2
	vmovss xmm1, dword ptr [rdi + 4*rax]
	vdivss xmm1, xmm1, xmm0
	vmovss dword ptr [rdi + 4*rax], xmm1
	inc rax
	jmp .L1830d9
.L1830f2:
	ret
	.size normalize_path_vector, . - normalize_path_vector
.endif

// Returns the absolute value of a float.
.ifndef FROM_C_absolute_value_drone
	.section .text.absolute_value_drone,"ax",@progbits
	.globl absolute_value_drone
	.type absolute_value_drone,@function
absolute_value_drone:
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm1, xmm0, xmm1
	vmaxss xmm0, xmm1, xmm0
	ret
	.size absolute_value_drone, . - absolute_value_drone
.endif

// Approximates the sine of an angle.
.ifndef FROM_C_sine_approximation
	.section .text.sine_approximation,"ax",@progbits
	.globl sine_approximation
	.type sine_approximation,@function
sine_approximation:
	vucomiss xmm0, dword ptr [rip + int_240348]
	jbe .L1836fe
	vmovss xmm1, dword ptr [rip + int_240844]
	vsubss xmm0, xmm1, xmm0
	jmp .L183719
.L1836fe:
	vmovss xmm1, dword ptr [rip + int_240560]
	vcmpltss xmm2, xmm0, dword ptr [rip + int_240258]
	vsubss xmm1, xmm1, xmm0
	vblendvps xmm0, xmm0, xmm1, xmm2
.L183719:
	vmulss xmm1, xmm0, xmm0
	vdivss xmm2, xmm1, dword ptr [rip + math_int_23fdc0]
	vaddss xmm2, xmm2, dword ptr [rip + math_int_240280]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x6e,0xd3,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0xf0,0xd3,0x0b,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0xdd,0xd0,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x5f,0xd1,0x0b,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0xc8,0xc5,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x52,0xc6,0x0b,0x00
.endif
	vmulss xmm0, xmm0, xmm2
	ret
	.size sine_approximation, . - sine_approximation
.endif

// Normalises a three value vector.
.ifndef FROM_C_normalize_drone_vector
	.section .text.normalize_drone_vector,"ax",@progbits
	.globl normalize_drone_vector
	.type normalize_drone_vector,@function
normalize_drone_vector:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rsi, rdi
	mov rbx, rdi
	call dot_product_18378e
	vsqrtss xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rip + int_2408b8]
	jbe .L183787
	xor eax, eax
.L18376e:
	cmp rax, 3
	je .L183787
	vmovss xmm1, dword ptr [rbx + 4*rax]
	vdivss xmm1, xmm1, xmm0
	vmovss dword ptr [rbx + 4*rax], xmm1
	inc rax
	jmp .L18376e
.L183787:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size normalize_drone_vector, . - normalize_drone_vector
.endif

// Returns the dot product of two vectors.
.ifndef FROM_C_dot_product_18378e
	.section .text.dot_product_18378e,"ax",@progbits
	.globl dot_product_18378e
	.type dot_product_18378e,@function
dot_product_18378e:
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	vmulss xmm1, xmm1, dword ptr [rsi + 4]
	vfmadd231ss xmm1, xmm0, dword ptr [rsi]
	vmovss xmm0, dword ptr [rdi + 8]
	vfmadd132ss xmm0, xmm1, dword ptr [rsi + 8]
	ret
	.size dot_product_18378e, . - dot_product_18378e
.endif

// Advances an xorshift random generator.
.ifndef FROM_C_next_random_number
	.section .text.next_random_number,"ax",@progbits
	.globl next_random_number
	.type next_random_number,@function
next_random_number:
	mov eax, dword ptr [rip + drone_status_block]
	mov ecx, eax
	shl ecx, 13
	xor ecx, eax
	mov eax, ecx
	shr eax, 17
	xor eax, ecx
	mov ecx, eax
	shl ecx, 5
	xor ecx, eax
	vcvtsi2ss xmm0, xmm15, ecx
	vmulss xmm0, xmm0, dword ptr [rip + int_2406d8]
	mov dword ptr [rip + drone_status_block], ecx
	ret
	.size next_random_number, . - next_random_number
.endif

// Writes the cross product of two vectors.
.ifndef FROM_C_cross_product_drone
	.section .text.cross_product_drone,"ax",@progbits
	.globl cross_product_drone
	.type cross_product_drone,@function
cross_product_drone:
	vmovsd xmm2, qword ptr [rsi + 4]
	vmovsd xmm3, qword ptr [rdx + 4]
	vmovss xmm1, dword ptr [rsi]
	vmovss xmm0, dword ptr [rdx]
	vmovshdup xmm4, xmm2
	vmovshdup xmm5, xmm3
	vinsertps xmm4, xmm4, xmm1, 16
	vinsertps xmm5, xmm5, xmm0, 16
	vmulss xmm0, xmm2, xmm0
	vmulps xmm4, xmm4, xmm3
	vfmsub231ss xmm0, xmm1, xmm3
	vfmsub213ps xmm5, xmm2, xmm4
	vmovlps qword ptr [rdi], xmm5
	vmovss dword ptr [rdi + 8], xmm0
	ret
	.size cross_product_drone, . - cross_product_drone
.endif

// Applies two stage smoothing toward a target and snaps when close.
.ifndef FROM_C_smooth_value_double
	.section .text.smooth_value_double,"ax",@progbits
	.globl smooth_value_double
	.type smooth_value_double,@function
smooth_value_double:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	vmovss xmm5, dword ptr [rdi]
	vaddss xmm1, xmm1, xmm3
	vmovss dword ptr [rbp - 20], xmm2
	vmovss xmm2, dword ptr [rdi + 4]
	vmovss dword ptr [rbp - 16], xmm0
	mov rbx, rdi
	vsubss xmm4, xmm0, xmm5
	vmulss xmm4, xmm3, xmm4
	vdivss xmm4, xmm4, xmm1
	vaddss xmm5, xmm5, xmm4
	vsubss xmm4, xmm5, xmm2
	vsubss xmm0, xmm5, xmm0
	vmovss dword ptr [rdi], xmm5
	vmulss xmm3, xmm3, xmm4
	vdivss xmm1, xmm3, xmm1
	vaddss xmm1, xmm2, xmm1
	vmovss dword ptr [rbp - 12], xmm1
	vmovss dword ptr [rdi + 4], xmm1
	call absolute_value_smoothing
	vmovss xmm1, dword ptr [rbp - 20]
	vucomiss xmm1, xmm0
	jbe .L183e9a
	vmovss xmm0, dword ptr [rbp - 12]
	vsubss xmm0, xmm0, dword ptr [rbp - 16]
	call absolute_value_smoothing
	vmovss xmm1, dword ptr [rbp - 20]
	vucomiss xmm1, xmm0
	vmovss xmm0, dword ptr [rbp - 12]
	jbe .L183e9f
	vmovss xmm0, dword ptr [rbp - 16]
	vmovss dword ptr [rbx + 4], xmm0
	vmovss dword ptr [rbx], xmm0
	jmp .L183e9f
.L183e9a:
	vmovss xmm0, dword ptr [rbp - 12]
.L183e9f:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size smooth_value_double, . - smooth_value_double
.endif

// Returns the absolute value of a float.
.ifndef FROM_C_absolute_value_smoothing
	.section .text.absolute_value_smoothing,"ax",@progbits
	.globl absolute_value_smoothing
	.type absolute_value_smoothing,@function
absolute_value_smoothing:
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm1, xmm0, xmm1
	vmaxss xmm0, xmm1, xmm0
	ret
	.size absolute_value_smoothing, . - absolute_value_smoothing
.endif

// Computes a sine with the sign handled separately.
.ifndef FROM_C_sine_wrapped
	.section .text.sine_wrapped,"ax",@progbits
	.globl sine_wrapped
	.type sine_wrapped,@function
sine_wrapped:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovaps xmmword ptr [rbp - 16], xmm0
	vxorps xmm2, xmm0, xmm1
	vmaxss xmm1, xmm0, xmm2
	vaddss xmm0, xmm1, dword ptr [rip + int_23fca8]
	vmovaps xmmword ptr [rbp - 32], xmm2
	call cos_approx
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovaps xmm2, xmmword ptr [rbp - 32]
	vcmpltss xmm2, xmm2, dword ptr [rbp - 16]
	vxorps xmm1, xmm0, xmm1
	vblendvps xmm0, xmm1, xmm0, xmm2
	add rsp, 32
	pop rbp
	ret
	.size sine_wrapped, . - sine_wrapped
.endif

// Wraps an angle into -pi to pi.
.ifndef FROM_C_wrap_angle_radians_18665d
	.section .text.wrap_angle_radians_18665d,"ax",@progbits
	.globl wrap_angle_radians_18665d
	.type wrap_angle_radians_18665d,@function
wrap_angle_radians_18665d:
	vucomiss xmm0, dword ptr [rip + int_240844]
	jbe .L186670
	vaddss xmm0, xmm0, dword ptr [rip + int_240700]
	ret
.L186670:
	vaddss xmm1, xmm0, dword ptr [rip + int_23fc04]
	vcmpltss xmm2, xmm0, dword ptr [rip + int_240560]
	vblendvps xmm0, xmm0, xmm1, xmm2
	ret
	.size wrap_angle_radians_18665d, . - wrap_angle_radians_18665d
.endif

// Clamps to 0..1 and applies the smoothstep curve.
.ifndef FROM_C_smoothstep_dive
	.section .text.smoothstep_dive,"ax",@progbits
	.globl smoothstep_dive
	.type smoothstep_dive,@function
smoothstep_dive:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vxorps xmm2, xmm2, xmm2
	vmovss xmm3, dword ptr [rip + int_23fd6c]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0x91,0x9a,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0x13,0x9b,0x0b,0x00
.endif
	vmulss xmm1, xmm0, xmm0
	vmulss xmm0, xmm1, xmm3
	ret
	.size smoothstep_dive, . - smoothstep_dive
.endif

// Returns the distance between two 3D points.
.ifndef FROM_C_get_vector_distance
	.section .text.get_vector_distance,"ax",@progbits
	.globl get_vector_distance
	.type get_vector_distance,@function
get_vector_distance:
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
.L190d01:
	cmp rax, 3
	je .L190d1b
	vmovss xmm1, dword ptr [rdi + 4*rax]
	vsubss xmm1, xmm1, dword ptr [rsi + 4*rax]
	inc rax
	vfmadd231ss xmm0, xmm1, xmm1
	jmp .L190d01
.L190d1b:
	vsqrtss xmm0, xmm0, xmm0
	ret
	.size get_vector_distance, . - get_vector_distance
.endif

// Builds two axes perpendicular to a direction.
.ifndef FROM_C_build_perpendicular_axes
	.section .text.build_perpendicular_axes,"ax",@progbits
	.globl build_perpendicular_axes
	.type build_perpendicular_axes,@function
build_perpendicular_axes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov dword ptr [rbp - 32], 1065353216
	and qword ptr [rbp - 40], 0
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	vmovss xmm0, dword ptr [rdi + 8]
	vmulss xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rip + int_23fd1c]
	jbe .L191e06
	mov dword ptr [rbp - 40], 1065353216
	and dword ptr [rbp - 32], 0
.L191e06:
	lea rdi, [rbp - 40]
	mov rsi, r15
	mov rdx, r14
	call cross_product_1923da
	lea rsi, [rip + math_data_27d980]
	mov rdi, r14
	call normalize_vector_192282
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp cross_product_1923da
	.size build_perpendicular_axes, . - build_perpendicular_axes
.endif

// Normalizes a 3D vector, using a fallback vector when it is near zero.
.ifndef FROM_C_normalize_vector_192282
	.section .text.normalize_vector_192282,"ax",@progbits
	.globl normalize_vector_192282
	.type normalize_vector_192282,@function
normalize_vector_192282:
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	xor eax, eax
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rdi + 8]
	vfmadd213ss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_240a20]
	vsqrtss xmm0, xmm0, xmm0
.L1922ac:
	cmp rax, 3
	je .L1922d2
	vucomiss xmm0, xmm1
	jbe .L1922c3
	vmovss xmm2, dword ptr [rdi + 4*rax]
	vdivss xmm2, xmm2, xmm0
	jmp .L1922c8
.L1922c3:
	vmovss xmm2, dword ptr [rsi + 4*rax]
.L1922c8:
	vmovss dword ptr [rdi + 4*rax], xmm2
	inc rax
	jmp .L1922ac
.L1922d2:
	ret
	.size normalize_vector_192282, . - normalize_vector_192282
.endif

// Computes the cross product of two 3D vectors.
.ifndef FROM_C_cross_product_1923da
	.section .text.cross_product_1923da,"ax",@progbits
	.globl cross_product_1923da
	.type cross_product_1923da,@function
cross_product_1923da:
	vmovss xmm1, dword ptr [rdi + 8]
	vmovss xmm0, dword ptr [rdi + 4]
	vmulss xmm1, xmm1, dword ptr [rsi + 4]
	vfmsub231ss xmm1, xmm0, dword ptr [rsi + 8]
	vmovss dword ptr [rdx], xmm1
	vmovss xmm0, dword ptr [rdi]
	vmovss xmm1, dword ptr [rdi + 8]
	vmulss xmm0, xmm0, dword ptr [rsi + 8]
	vfmsub231ss xmm0, xmm1, dword ptr [rsi]
	vmovss dword ptr [rdx + 4], xmm0
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	vmulss xmm1, xmm1, dword ptr [rsi]
	vfmsub231ss xmm1, xmm0, dword ptr [rsi + 4]
	vmovss dword ptr [rdx + 8], xmm1
	ret
	.size cross_product_1923da, . - cross_product_1923da
.endif

// Rescales the three axes of a matrix to given lengths.
.ifndef FROM_C_scale_matrix_axes_193df3
	.section .text.scale_matrix_axes_193df3,"ax",@progbits
	.globl scale_matrix_axes_193df3
	.type scale_matrix_axes_193df3,@function
scale_matrix_axes_193df3:
	vmovss xmm2, dword ptr [rip + int_240918]
	xor eax, eax
.L193dfd:
	cmp rax, 48
	je .L193e5a
	vmovsd xmm3, qword ptr [rdi + rax]
	vmulps xmm4, xmm3, xmm3
	vmovshdup xmm5, xmm4
	vmovss xmm4, dword ptr [rdi + rax + 8]
	vfmadd231ss xmm5, xmm3, xmm3
	vfmadd231ss xmm5, xmm4, xmm4
	vsqrtss xmm5, xmm5, xmm5
	vucomiss xmm5, xmm2
	jbe .L193e54
	vmovaps xmm6, xmm1
	cmp rax, 32
	je .L193e38
	vmovaps xmm6, xmm0
.L193e38:
	vdivss xmm5, xmm6, xmm5
	vbroadcastss xmm6, xmm5
	vmulss xmm4, xmm4, xmm5
	vmulps xmm3, xmm3, xmm6
	vmovlps qword ptr [rdi + rax], xmm3
	vmovss dword ptr [rdi + rax + 8], xmm4
.L193e54:
	add rax, 16
	jmp .L193dfd
.L193e5a:
	ret
	.size scale_matrix_axes_193df3, . - scale_matrix_axes_193df3
.endif

// Wraps an angle into -pi to pi.
.ifndef FROM_C_wrap_angle
	.section .text.wrap_angle,"ax",@progbits
	.globl wrap_angle
	.type wrap_angle,@function
wrap_angle:
	vucomiss xmm0, dword ptr [rip + int_240844]
	jbe .L196270
	vaddss xmm0, xmm0, dword ptr [rip + int_240700]
	ret
.L196270:
	vaddss xmm1, xmm0, dword ptr [rip + int_23fc04]
	vcmpltss xmm2, xmm0, dword ptr [rip + int_240560]
	vblendvps xmm0, xmm0, xmm1, xmm2
	ret
	.size wrap_angle, . - wrap_angle
.endif

// Returns the squared horizontal distance between two points.
.ifndef FROM_C_get_flat_distance_squared
	.section .text.get_flat_distance_squared,"ax",@progbits
	.globl get_flat_distance_squared
	.type get_flat_distance_squared,@function
get_flat_distance_squared:
	vmovss xmm0, dword ptr [rdi]
	vmovss xmm1, dword ptr [rdi + 4]
	vsubss xmm2, xmm0, dword ptr [rsi]
	vsubss xmm0, xmm1, dword ptr [rsi + 4]
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm2, xmm2
	ret
	.size get_flat_distance_squared, . - get_flat_distance_squared
.endif

// Clamps to 0..1 and applies the smoothstep curve.
.ifndef FROM_C_smoothstep_unit_198241
	.section .text.smoothstep_unit_198241,"ax",@progbits
	.globl smoothstep_unit_198241
	.type smoothstep_unit_198241,@function
smoothstep_unit_198241:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vxorps xmm2, xmm2, xmm2
	vmovss xmm3, dword ptr [rip + int_23fd6c]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0x71,0x85,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0xb2,0x85,0x0a,0x00
.endif
	vmulss xmm1, xmm0, xmm0
	vmulss xmm0, xmm1, xmm3
	ret
	.size smoothstep_unit_198241, . - smoothstep_unit_198241
.endif

// Returns the absolute value of a float.
.ifndef FROM_C_absolute_float_198274
	.section .text.absolute_float_198274,"ax",@progbits
	.globl absolute_float_198274
	.type absolute_float_198274,@function
absolute_float_198274:
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm1, xmm0, xmm1
	vmaxss xmm0, xmm1, xmm0
	ret
	.size absolute_float_198274, . - absolute_float_198274
.endif

// Advances a linear congruential generator and returns a value in -1..1.
.ifndef FROM_C_random_signed_float
	.section .text.random_signed_float,"ax",@progbits
	.globl random_signed_float
	.type random_signed_float,@function
random_signed_float:
	imul eax, dword ptr [rdi], 1664525
	add eax, 1013904223
	mov dword ptr [rdi], eax
	shr eax, 8
	vcvtsi2ss xmm1, xmm15, eax
	vmovss xmm0, dword ptr [rip + int_24018c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x26,0x26,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x6b,0x26,0x0a,0x00
.endif
	ret
	.size random_signed_float, . - random_signed_float
.endif

// Computes a plus b times a scalar.
.ifndef FROM_C_add_scaled_vector
	.section .text.add_scaled_vector,"ax",@progbits
	.globl add_scaled_vector
	.type add_scaled_vector,@function
add_scaled_vector:
	xor eax, eax
.L19d9a5:
	cmp rax, 3
	je .L19d9c0
	vmovss xmm1, dword ptr [rsi + 4*rax]
	vfmadd213ss xmm1, xmm0, dword ptr [rdi + 4*rax]
	vmovss dword ptr [rdx + 4*rax], xmm1
	inc rax
	jmp .L19d9a5
.L19d9c0:
	ret
	.size add_scaled_vector, . - add_scaled_vector
.endif

// Returns the squared distance between two 3D points.
.ifndef FROM_C_get_distance_squared
	.section .text.get_distance_squared,"ax",@progbits
	.globl get_distance_squared
	.type get_distance_squared,@function
get_distance_squared:
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	vsubss xmm1, xmm1, dword ptr [rsi + 4]
	vsubss xmm0, xmm0, dword ptr [rsi]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rdi + 8]
	vsubss xmm0, xmm0, dword ptr [rsi + 8]
	vfmadd213ss xmm0, xmm0, xmm1
	ret
	.size get_distance_squared, . - get_distance_squared
.endif

// Converts a float sample to a signed 16 bit value.
.ifndef FROM_C_convert_float_to_pcm16
	.section .text.convert_float_to_pcm16,"ax",@progbits
	.globl convert_float_to_pcm16
	.type convert_float_to_pcm16,@function
convert_float_to_pcm16:
	vucomiss xmm0, dword ptr [rip + int_23ffc8]
	mov ax, 32769
	jbe .L19fd65
	vminss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rip + int_23ff0c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xd8,0x07,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x1d,0x08,0x0a,0x00
.endif
	vcvttss2si eax, xmm1
	xor eax, 32768
.L19fd65:
	ret
	.size convert_float_to_pcm16, . - convert_float_to_pcm16
.endif

// Sums several octaves of value noise, optionally ridged.
.ifndef FROM_C_get_fractal_noise
	.section .text.get_fractal_noise,"ax",@progbits
	.globl get_fractal_noise
	.type get_fractal_noise,@function
get_fractal_noise:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	vbroadcastss xmm4, dword ptr [rip + int_240984]
	vmovss xmm3, dword ptr [rip + int_240138]
	mov ebx, edx
	mov r14d, esi
	mov r15d, edi
	vxorps xmm2, xmm2, xmm2
	vmovaps xmmword ptr [rbp - 64], xmm4
	vxorps xmm4, xmm4, xmm4
.L1a014b:
	sub r14d, 1
	jb .L1a01ed
	mov edi, r15d
	vmovss dword ptr [rbp - 32], xmm4
	vmovss dword ptr [rbp - 36], xmm2
	vmovss dword ptr [rbp - 40], xmm0
	vmovss dword ptr [rbp - 44], xmm1
	vmovss dword ptr [rbp - 28], xmm3
	call get_value_noise
	vmovss xmm1, dword ptr [rip + int_2401d4]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x41,0xfe,0x09,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x86,0xfe,0x09,0x00
.endif
	test ebx, ebx
	je .L1a019c
	vandps xmm0, xmm1, xmmword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vsubss xmm0, xmm2, xmm0
.L1a019c:
	vmovss xmm2, dword ptr [rbp - 36]
	vmovss xmm5, dword ptr [rbp - 28]
	vmovss xmm4, dword ptr [rbp - 32]
	vmovss xmm3, dword ptr [rip + math_int_240124]
	vmovss xmm1, dword ptr [rbp - 44]
	add r15d, 7
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0xd3,0xfd,0x09,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0x18,0xfe,0x09,0x00
.endif
	vfmadd231ss xmm2, xmm5, xmm0
	vmovss xmm0, dword ptr [rbp - 40]
	vaddss xmm4, xmm5, xmm4
	vmulss xmm5, xmm5, dword ptr [rip + int_240138]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x05,0x28,0x00,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x05,0x6d,0x00,0x0a,0x00
.endif
	vmovaps xmm3, xmm5
	jmp .L1a014b
.L1a01ed:
	vdivss xmm0, xmm2, xmm4
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_fractal_noise, . - get_fractal_noise
.endif

// Smoothstep of a value between two edges.
.ifndef FROM_C_smoothstep_range
	.section .text.smoothstep_range,"ax",@progbits
	.globl smoothstep_range
	.type smoothstep_range,@function
smoothstep_range:
	vsubss xmm2, xmm2, xmm0
	vsubss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss xmm3, dword ptr [rip + int_23fd6c]
	vdivss xmm0, xmm2, xmm0
	vxorps xmm2, xmm2, xmm2
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0xaa,0x05,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0xeb,0x05,0x0a,0x00
.endif
	vmulss xmm1, xmm0, xmm0
	vmulss xmm0, xmm1, xmm3
	ret
	.size smoothstep_range, . - smoothstep_range
.endif

// Smoothly interpolated 2D value noise.
.ifndef FROM_C_get_value_noise
	.section .text.get_value_noise,"ax",@progbits
	.globl get_value_noise
	.type get_value_noise,@function
get_value_noise:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	vmovss xmm2, dword ptr [rip + int_23fc90]
	mov r13d, 4294966296
	mov ebx, edi
	mov edx, ebx
	vaddss xmm3, xmm0, xmm2
	vaddss xmm2, xmm1, xmm2
	vcvttss2si r14d, xmm3
	vcvttss2si r15d, xmm2
	lea r12d, [r14 + r13]
	add r13d, r15d
	vcvtsi2ss xmm2, xmm15, r12d
	mov edi, r12d
	mov esi, r13d
	vsubss xmm0, xmm0, xmm2
	vmovss dword ptr [rbp - 52], xmm0
	vcvtsi2ss xmm0, xmm15, r13d
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 60], xmm0
	call hash_noise_value
	mov eax, 4294966297
	mov esi, r13d
	mov edx, ebx
	vmovss dword ptr [rbp - 56], xmm0
	add r14d, eax
	mov edi, r14d
	call hash_noise_value
	mov eax, 4294966297
	mov edi, r12d
	mov edx, ebx
	vmovss dword ptr [rbp - 48], xmm0
	add r15d, eax
	mov esi, r15d
	call hash_noise_value
	mov edi, r14d
	mov esi, r15d
	mov edx, ebx
	vmovss dword ptr [rbp - 44], xmm0
	call hash_noise_value
	vmovss xmm4, dword ptr [rbp - 52]
	vmovss xmm2, dword ptr [rip + int_2407dc]
	vmovss xmm3, dword ptr [rip + int_23fd6c]
	vmovss xmm5, dword ptr [rbp - 60]
	vmovss xmm6, dword ptr [rbp - 48]
	vmovss xmm7, dword ptr [rbp - 44]
	vmulss xmm1, xmm4, xmm4
	vfmadd213ss xmm4, xmm3, xmm2
	vfmadd213ss xmm3, xmm5, xmm2
	vmulss xmm1, xmm1, xmm4
	vmulss xmm4, xmm5, xmm5
	vmovss xmm5, dword ptr [rbp - 56]
	vmulss xmm2, xmm4, xmm3
	vsubss xmm3, xmm6, xmm5
	vsubss xmm4, xmm7, xmm5
	vfmadd213ss xmm3, xmm1, xmm5
	vsubss xmm5, xmm5, xmm6
	vsubss xmm5, xmm5, xmm7
	vaddss xmm0, xmm5, xmm0
	vfmadd213ss xmm0, xmm1, xmm4
	vfmadd213ss xmm0, xmm2, xmm3
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_value_noise, . - get_value_noise
.endif

// Value noise that wraps around on one axis.
.ifndef FROM_C_get_tiled_value_noise
	.section .text.get_tiled_value_noise,"ax",@progbits
	.globl get_tiled_value_noise
	.type get_tiled_value_noise,@function
get_tiled_value_noise:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	vmovss xmm2, dword ptr [rip + int_23fc90]
	mov ebx, esi
	mov esi, 4294966296
	vaddss xmm3, xmm0, xmm2
	vaddss xmm2, xmm1, xmm2
	vcvttss2si r14d, xmm3
	vcvttss2si ecx, xmm2
	lea r15d, [r14 + rsi]
	add ecx, esi
	vcvtsi2ss xmm2, xmm15, r15d
	mov eax, ecx
	cdq
	idiv edi
	lea eax, [rdx + rdi]
	cwd
	idiv di
	lea eax, [rdx + 1]
	movsx r13d, dx
	cwd
	idiv di
	mov edi, r15d
	mov esi, r13d
	vsubss xmm0, xmm0, xmm2
	movsx r12d, dx
	mov edx, ebx
	vmovss dword ptr [rbp - 52], xmm0
	vcvtsi2ss xmm0, xmm15, ecx
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 60], xmm0
	call hash_noise_value
	add r14d, 4294966297
	mov esi, r13d
	mov edx, ebx
	vmovss dword ptr [rbp - 56], xmm0
	mov edi, r14d
	call hash_noise_value
	mov edi, r15d
	mov esi, r12d
	mov edx, ebx
	vmovss dword ptr [rbp - 48], xmm0
	call hash_noise_value
	mov edi, r14d
	mov esi, r12d
	mov edx, ebx
	vmovss dword ptr [rbp - 44], xmm0
	call hash_noise_value
	vmovss xmm4, dword ptr [rbp - 52]
	vmovss xmm2, dword ptr [rip + int_2407dc]
	vmovss xmm3, dword ptr [rip + int_23fd6c]
	vmovss xmm5, dword ptr [rbp - 60]
	vmovss xmm6, dword ptr [rbp - 48]
	vmovss xmm7, dword ptr [rbp - 44]
	vmulss xmm1, xmm4, xmm4
	vfmadd213ss xmm4, xmm3, xmm2
	vfmadd213ss xmm3, xmm5, xmm2
	vmulss xmm1, xmm1, xmm4
	vmulss xmm4, xmm5, xmm5
	vmovss xmm5, dword ptr [rbp - 56]
	vmulss xmm2, xmm4, xmm3
	vsubss xmm3, xmm6, xmm5
	vsubss xmm4, xmm7, xmm5
	vfmadd213ss xmm3, xmm1, xmm5
	vsubss xmm5, xmm5, xmm6
	vsubss xmm5, xmm5, xmm7
	vaddss xmm0, xmm5, xmm0
	vfmadd213ss xmm0, xmm1, xmm4
	vfmadd213ss xmm0, xmm2, xmm3
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_tiled_value_noise, . - get_tiled_value_noise
.endif

// Advances a linear congruential generator and returns 0..1.
.ifndef FROM_C_random_unit_float
	.section .text.random_unit_float,"ax",@progbits
	.globl random_unit_float
	.type random_unit_float,@function
random_unit_float:
	imul eax, dword ptr [rdi], 1664525
	add eax, 1013904223
	mov dword ptr [rdi], eax
	shr eax, 8
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + math_int_240754]
	ret
	.size random_unit_float, . - random_unit_float
.endif

// Finds a key in a sorted array and returns the paired value.
.ifndef FROM_C_binary_search_value
	.section .text.binary_search_value,"ax",@progbits
	.globl binary_search_value
	.type binary_search_value,@function
binary_search_value:
	xor eax, eax
	test ecx, ecx
	je .L1ba32a
	dec edx
	xor r8d, r8d
.L1ba2fa:
	cmp r8d, edx
	jg .L1ba32a
	lea r9d, [rdx + r8]
	shr r9d
	mov r10d, dword ptr [rdi + 4*r9]
	cmp r10d, ecx
	je .L1ba326
	lea r11d, [r9 + 1]
	dec r9d
	cmp r10d, ecx
	cmovb r9d, edx
	cmovb r8d, r11d
	mov edx, r9d
	jmp .L1ba2fa
.L1ba326:
	mov rax, qword ptr [rsi + 8*r9]
.L1ba32a:
	ret
	.size binary_search_value, . - binary_search_value
.endif

// Truncates a value into the range 0 to count minus one.
.ifndef FROM_C_clamp_to_index
	.section .text.clamp_to_index,"ax",@progbits
	.globl clamp_to_index
	.type clamp_to_index,@function
clamp_to_index:
	vxorpd xmm1, xmm1, xmm1
	xor eax, eax
	vucomisd xmm1, xmm0
	ja .L1bdf1e
	vcvtsi2sd xmm1, xmm15, edi
	vcvttsd2si eax, xmm0
	dec edi
	vucomisd xmm0, xmm1
	cmovae eax, edi
.L1bdf1e:
	ret
	.size clamp_to_index, . - clamp_to_index
.endif

// Clamps a value between minus and plus a limit.
.ifndef FROM_C_clamp_symmetric
	.section .text.clamp_symmetric,"ax",@progbits
	.globl clamp_symmetric
	.type clamp_symmetric,@function
clamp_symmetric:
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vxorps xmm2, xmm1, xmm2
	vmaxss xmm2, xmm2, xmm0
	vcmpltss xmm0, xmm1, xmm0
	vblendvps xmm0, xmm2, xmm1, xmm0
	ret
	.size clamp_symmetric, . - clamp_symmetric
.endif

// Computes the up or down angle of a direction vector.
.ifndef FROM_C_get_pitch_angle
	.section .text.get_pitch_angle,"ax",@progbits
	.globl get_pitch_angle
	.type get_pitch_angle,@function
get_pitch_angle:
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm0, dword ptr [rdi]
	vmovss xmm2, dword ptr [rsi + 8]
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
	vxorps xmm4, xmm4, xmm4
	vmulss xmm1, xmm1, xmm1
	vcmpltss xmm2, xmm2, xmm4
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm1, xmm1, xmm1
	vmovss xmm0, dword ptr [rdi + 8]
	vxorps xmm3, xmm1, xmm3
	vblendvps xmm1, xmm1, xmm3, xmm2
	jmp atan2_approx
	.size get_pitch_angle, . - get_pitch_angle
.endif

// Rounds a float to the nearest integer.
.ifndef FROM_C_round_float_to_int
	.section .text.round_float_to_int,"ax",@progbits
	.globl round_float_to_int
	.type round_float_to_int,@function
round_float_to_int:
	vbroadcastss xmm2, dword ptr [rip + int_24022c]
	vbroadcastss xmm3, dword ptr [rip + int_240138]
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm1, xmm0, xmm1
	vblendvps xmm1, xmm3, xmm2, xmm1
	vaddss xmm0, xmm0, xmm1
	vcvttss2si eax, xmm0
	ret
	.size round_float_to_int, . - round_float_to_int
.endif

// Approximates a sine of a phase value.
.ifndef FROM_C_fast_sine_wave
	.section .text.fast_sine_wave,"ax",@progbits
	.globl fast_sine_wave
	.type fast_sine_wave,@function
fast_sine_wave:
	vcvttps2dq xmm1, xmm0
	vxorps xmm3, xmm3, xmm3
	vcvtdq2ps xmm1, xmm1
	vsubss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vcmpltss xmm3, xmm0, xmm3
	vaddss xmm2, xmm0, xmm1
	vblendvps xmm0, xmm0, xmm2, xmm3
	vmovss xmm2, dword ptr [rip + int_2401d4]
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x9b,0x85,0x07,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xca,0x85,0x07,0x00
.endif
	vmulss xmm0, xmm2, dword ptr [rip + int_24033c]
	vxorps xmm4, xmm2, xmm3
	vmaxss xmm2, xmm4, xmm2
	vsubss xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [rip + int_23fee8]
	vmulss xmm0, xmm0, xmm1
	vxorps xmm1, xmm0, xmm3
	vmaxss xmm1, xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0xf2,0x82,0x07,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x25,0x83,0x07,0x00
.endif
	vxorps xmm1, xmm2, xmm3
	vmulss xmm0, xmm0, xmm1
	ret
	.size fast_sine_wave, . - fast_sine_wave
.endif

// Returns the part of a count beyond a margin of 1000, limited to a difference.
.ifndef FROM_C_clamp_window_after_margin
	.section .text.clamp_window_after_margin,"ax",@progbits
	.globl clamp_window_after_margin
	.type clamp_window_after_margin,@function
clamp_window_after_margin:
	lea eax, [rdx - 1]
	cmp eax, edi
	jae .L1c8f0b
	mov eax, edi
	sub eax, edx
	sub edi, esi
	setb cl
	cmp eax, 1001
	setb dl
	or dl, cl
	je .L1c8f0e
.L1c8f0b:
	xor eax, eax
	ret
.L1c8f0e:
	add eax, 4294966296
	cmp eax, edi
	cmovae eax, edi
	ret
	.size clamp_window_after_margin, . - clamp_window_after_margin
.endif

// Converts 0 to 255 into percent with rounding.
.ifndef FROM_C_byte_to_percent
	.section .text.byte_to_percent,"ax",@progbits
	.globl byte_to_percent
	.type byte_to_percent,@function
byte_to_percent:
	imul eax, edi, 100
	mov ecx, 255
	xor edx, edx
	add eax, 127
	div ecx
	ret
	.size byte_to_percent, . - byte_to_percent
.endif

// Clamps a float to between zero and an upper limit.
.ifndef FROM_C_clamp_to_unit_range_1cd541
	.section .text.clamp_to_unit_range_1cd541,"ax",@progbits
	.globl clamp_to_unit_range_1cd541
	.type clamp_to_unit_range_1cd541,@function
clamp_to_unit_range_1cd541:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vxorps xmm2, xmm2, xmm2
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
	ret
	.size clamp_to_unit_range_1cd541, . - clamp_to_unit_range_1cd541
.endif

// Divides two values by constants and returns the smaller.
.ifndef FROM_C_min_of_two_ratios
	.section .text.min_of_two_ratios,"ax",@progbits
	.globl min_of_two_ratios
	.type min_of_two_ratios,@function
min_of_two_ratios:
	vunpcklpd xmm0, xmm1, xmm0
	vdivpd xmm0, xmm0, xmmword ptr [rip + math_block_242230]
	vshufpd xmm1, xmm0, xmm0, 1
	vminsd xmm0, xmm0, xmm1
	ret
	.size min_of_two_ratios, . - min_of_two_ratios
.endif

// Adds to a byte and keeps it within 0 to 255.
.ifndef FROM_C_add_clamped_byte
	.section .text.add_clamped_byte,"ax",@progbits
	.globl add_clamped_byte
	.type add_clamped_byte,@function
add_clamped_byte:
	movzx eax, byte ptr [rdi]
	add eax, esi
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	mov ecx, 255
	cmp eax, ecx
	cmovl ecx, eax
	mov byte ptr [rdi], cl
	ret
	.size add_clamped_byte, . - add_clamped_byte
.endif

// Moves a value toward zero by a step.
.ifndef FROM_C_move_toward_zero
	.section .text.move_toward_zero,"ax",@progbits
	.globl move_toward_zero
	.type move_toward_zero,@function
move_toward_zero:
	vucomisd xmm0, xmm1
	jbe .L1f705b
	vsubsd xmm0, xmm0, xmm1
	ret
.L1f705b:
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x15,0x5d,0xc6,0x04,0x00
.else
	.byte 0xc5,0xfb,0x12,0x15,0x46,0xc6,0x04,0x00
.endif
	vxorpd xmm2, xmm1, xmm2
	vaddsd xmm1, xmm0, xmm1
	vcmpltsd xmm0, xmm0, xmm2
	vandpd xmm0, xmm0, xmm1
	ret
	.size move_toward_zero, . - move_toward_zero
.endif

// Limits a value between a low and high bound.
.ifndef FROM_C_clamp_double
	.section .text.clamp_double,"ax",@progbits
	.globl clamp_double
	.type clamp_double,@function
clamp_double:
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x15,0xd2,0xa8,0x04,0x00
.else
	.byte 0xc5,0xfb,0x12,0x15,0xbb,0xa8,0x04,0x00
.endif
	vxorpd xmm2, xmm1, xmm2
	vmaxsd xmm2, xmm2, xmm0
	vcmpltsd xmm0, xmm1, xmm0
	vblendvpd xmm0, xmm2, xmm1, xmm0
	ret
	.size clamp_double, . - clamp_double
.endif

// Rounds a value and keeps it between zero and a maximum.
.ifndef FROM_C_round_and_clamp
	.section .text.round_and_clamp,"ax",@progbits
	.globl round_and_clamp
	.type round_and_clamp,@function
round_and_clamp:
	vxorpd xmm1, xmm1, xmm1
	xor eax, eax
	vucomisd xmm1, xmm0
	jae .L1f9f0b
	vcvtsi2sd xmm1, xmm15, edi
	vucomisd xmm0, xmm1
	vaddsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vcvttsd2si eax, xmm0
	cmovae eax, edi
.L1f9f0b:
	ret
	.size round_and_clamp, . - round_and_clamp
.endif

// Reads a 17 entry byte curve with linear interpolation as 0 to 1.
.ifndef FROM_C_interpolate_byte_table
	.section .text.interpolate_byte_table,"ax",@progbits
	.globl interpolate_byte_table
	.type interpolate_byte_table,@function
interpolate_byte_table:
	vmulsd xmm1, xmm0, qword ptr [rip + long_2430f0]
	vcvttsd2si eax, xmm1
	cmp eax, 16
	jl .L1f9f27
	movzx eax, byte ptr [rdi + 16]
	vcvtsi2sd xmm0, xmm15, eax
	jmp .L1f9f5c
.L1f9f27:
	vcvtsi2sd xmm1, xmm15, eax
	cdqe
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xbb,0x0d,0xba,0x91,0x04,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xbb,0x0d,0xa3,0x91,0x04,0x00
.endif
	movzx ecx, byte ptr [rdi + rax]
	movzx eax, byte ptr [rdi + rax + 1]
	vcvtsi2sd xmm2, xmm15, ecx
	vmovsd xmm0, qword ptr [rip + long_243370]
	vsubsd xmm3, xmm0, xmm1
	vcvtsi2sd xmm0, xmm15, eax
	vmulsd xmm0, xmm1, xmm0
	vfmadd231sd xmm0, xmm2, xmm3
.L1f9f5c:
	vdivsd xmm0, xmm0, qword ptr [rip + long_2445f8]
	ret
	.size interpolate_byte_table, . - interpolate_byte_table
.endif

// Applies smooth step easing to a value limited to 0 to 1.
.ifndef FROM_C_smoothstep_clamped_202f8d
	.section .text.smoothstep_clamped_202f8d,"ax",@progbits
	.globl smoothstep_clamped_202f8d
	.type smoothstep_clamped_202f8d,@function
smoothstep_clamped_202f8d:
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	jae .L202fbe
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm0, xmm1
	jae .L202fbe
	vmovss xmm2, dword ptr [rip + int_23fd6c]
	vmulss xmm1, xmm0, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x22,0xd8,0x03,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x23,0xd8,0x03,0x00
.endif
	vmulss xmm1, xmm1, xmm2
.L202fbe:
	vmovaps xmm0, xmm1
	ret
	.size smoothstep_clamped_202f8d, . - smoothstep_clamped_202f8d
.endif

// Rounds a float to the nearest whole number.
.ifndef FROM_C_round_to_nearest_float
	.section .text.round_to_nearest_float,"ax",@progbits
	.globl round_to_nearest_float
	.type round_to_nearest_float,@function
round_to_nearest_float:
	vbroadcastss xmm2, dword ptr [rip + int_24022c]
	vbroadcastss xmm3, dword ptr [rip + int_240138]
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm1, xmm0, xmm1
	vblendvps xmm1, xmm3, xmm2, xmm1
	vaddss xmm0, xmm0, xmm1
	vcvttps2dq xmm0, xmm0
	vcvtdq2ps xmm0, xmm0
	ret
	.size round_to_nearest_float, . - round_to_nearest_float
.endif

// Moves a value toward a target by at most a step.
.ifndef FROM_C_approach_value
	.section .text.approach_value,"ax",@progbits
	.globl approach_value
	.type approach_value,@function
approach_value:
	vucomiss xmm1, xmm0
	jbe .L2045f0
	vaddss xmm0, xmm0, xmm2
	vminss xmm0, xmm0, xmm1
	ret
.L2045f0:
	vsubss xmm0, xmm0, xmm2
	vmaxss xmm0, xmm0, xmm1
	ret
	.size approach_value, . - approach_value
.endif

// Approximates e to the minus x with a short series.
.ifndef FROM_C_exp_decay_factor
	.section .text.exp_decay_factor,"ax",@progbits
	.globl exp_decay_factor
	.type exp_decay_factor,@function
exp_decay_factor:
	vdivss xmm1, xmm0, dword ptr [rip + int_240058]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vaddss xmm1, xmm1, dword ptr [rip + int_24046c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x1e,0xbb,0x03,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x23,0xbb,0x03,0x00
.endif
	vfmadd213ss xmm1, xmm0, xmm2
	vfmadd213ss xmm1, xmm0, xmm2
	vdivss xmm0, xmm2, xmm1
	ret
	.size exp_decay_factor, . - exp_decay_factor
.endif

// Returns a pseudo random number between two bounds.
.ifndef FROM_C_random_float_in_range
	.section .text.random_float_in_range,"ax",@progbits
	.globl random_float_in_range
	.type random_float_in_range,@function
random_float_in_range:
	mov eax, dword ptr [rip + random_float_state]
	vsubss xmm1, xmm1, xmm0
	mov ecx, eax
	shl ecx, 13
	xor ecx, eax
	mov eax, ecx
	shr eax, 17
	xor eax, ecx
	mov ecx, eax
	shl ecx, 5
	xor ecx, eax
	mov dword ptr [rip + random_float_state], ecx
	shr ecx, 8
	vcvtsi2ss xmm2, xmm15, ecx
	vmulss xmm1, xmm1, xmm2
	vmulss xmm1, xmm1, dword ptr [rip + math_int_240754]
	vaddss xmm0, xmm0, xmm1
	ret
	.size random_float_in_range, . - random_float_in_range
.endif

// Applies a cubic ease out to a value limited to 0 to 1.
.ifndef FROM_C_ease_out_cubic
	.section .text.ease_out_cubic,"ax",@progbits
	.globl ease_out_cubic
	.type ease_out_cubic,@function
ease_out_cubic:
	vxorpd xmm1, xmm1, xmm1
	vucomisd xmm1, xmm0
	jae .L2053f5
	vmovsd xmm1, qword ptr [rip + long_243370]
	vucomisd xmm0, xmm1
	jae .L2053f5
	vmovsd xmm1, qword ptr [rip + long_243370]
	vsubsd xmm2, xmm1, xmm0
	vmulsd xmm0, xmm2, xmm2
	vfnmadd213sd xmm0, xmm2, xmm1
	ret
.L2053f5:
	vmovapd xmm0, xmm1
	ret
	.size ease_out_cubic, . - ease_out_cubic
.endif

// Takes the fraction of a value and returns a trigonometric function of its angle.
.ifndef FROM_C_sine_of_turns
	.section .text.sine_of_turns,"ax",@progbits
	.globl sine_of_turns
	.type sine_of_turns,@function
sine_of_turns:
	push rbp
	mov rbp, rsp
	vcvttsd2si rax, xmm0
	vmovsd xmm2, qword ptr [rip + long_2436a0]
	vcvtsi2sd xmm1, xmm15, rax
	vsubsd xmm0, xmm0, xmm1
	vaddsd xmm1, xmm0, qword ptr [rip + long_242880]
	vcmpltsd xmm2, xmm2, xmm0
	vblendvpd xmm0, xmm0, xmm1, xmm2
	vmulsd xmm0, xmm0, qword ptr [rip + math_long_242ec8]
	vcvtsd2ss xmm0, xmm0, xmm0
	call sine_approximation
	vcvtss2sd xmm0, xmm0, xmm0
	pop rbp
	ret
	.size sine_of_turns, . - sine_of_turns
.endif

// Blends two colours according to position within a range.
.ifndef FROM_C_interpolate_rgb_by_row
	.section .text.interpolate_rgb_by_row,"ax",@progbits
	.globl interpolate_rgb_by_row
	.type interpolate_rgb_by_row,@function
interpolate_rgb_by_row:
	test edx, edx
	jle .L2088f1
	cmp edi, esi
	je .L2088f1
	cmp ecx, 2
	jl .L2088f1
	dec ecx
	cmp edx, ecx
	jae .L2088ef
	mov eax, ecx
	shl edx, 8
	mov r8d, edi
	mov r10d, 65280
	mov r9d, esi
	shr eax
	and edi, r10d
	and esi, r10d
	add eax, edx
	xor edx, edx
	div ecx
	mov ecx, 256
	mov edx, 16711935
	and r9d, edx
	and r8d, edx
	sub ecx, eax
	imul r9d, eax
	imul esi, eax
	imul r8d, ecx
	imul edi, ecx
	lea edi, [rsi + rdi + 32768]
	lea r8d, [r9 + r8 + 8388736]
	shr edi, 8
	shr r8d, 8
	and r8d, edx
	and edi, r10d
	or edi, r8d
	jmp .L2088f1
.L2088ef:
	mov edi, esi
.L2088f1:
	mov eax, edi
	ret
	.size interpolate_rgb_by_row, . - interpolate_rgb_by_row
.endif

// Computes sine and cosine of an angle in degrees with series.
.ifndef FROM_C_compute_sin_cos_degrees
	.section .text.compute_sin_cos_degrees,"ax",@progbits
	.globl compute_sin_cos_degrees
	.type compute_sin_cos_degrees,@function
compute_sin_cos_degrees:
	vmulsd xmm0, xmm0, qword ptr [rip + math_long_244398]
	vmovsd xmm1, qword ptr [rip + math_long_2448e0]
	vmovsd xmm2, qword ptr [rip + math_long_242d50]
.L209335:
	vucomisd xmm0, xmm1
	jbe .L209341
	vaddsd xmm0, xmm0, xmm2
	jmp .L209335
.L209341:
	vmovsd xmm1, qword ptr [rip + math_long_243460]
	vmovsd xmm2, qword ptr [rip + math_long_2441b8]
.L209351:
	vucomisd xmm1, xmm0
	jbe .L20935d
	vaddsd xmm0, xmm0, xmm2
	jmp .L209351
.L20935d:
	vmulsd xmm1, xmm0, xmm0
	vdivsd xmm2, xmm1, qword ptr [rip + math_long_2444b0]
	vdivsd xmm4, xmm1, qword ptr [rip + long_2426e8]
	vmovsd xmm3, qword ptr [rip + long_243370]
	vdivsd xmm6, xmm1, qword ptr [rip + long_243c80]
	vdivsd xmm5, xmm1, qword ptr [rip + long_243ff0]
	vaddsd xmm2, xmm2, xmm3
	vfmadd213sd xmm4, xmm2, xmm3
	vdivsd xmm2, xmm1, qword ptr [rip + long_2427a0]
	vfmadd213sd xmm2, xmm4, xmm3
	vdivsd xmm4, xmm1, qword ptr [rip + long_243a20]
	vfmadd213sd xmm4, xmm2, xmm3
	vdivsd xmm2, xmm1, qword ptr [rip + long_242ae0]
	vfmadd213sd xmm2, xmm4, xmm3
	vdivsd xmm4, xmm1, qword ptr [rip + long_244828]
	vmulsd xmm0, xmm0, xmm2
	vdivsd xmm2, xmm1, qword ptr [rip + math_long_242750]
	vmovsd qword ptr [rdi], xmm0
	vdivsd xmm0, xmm1, qword ptr [rip + math_long_242c38]
	vmulsd xmm1, xmm1, qword ptr [rip + long_2435c8]
	vaddsd xmm0, xmm0, xmm3
	vfmadd213sd xmm2, xmm0, xmm3
	vfmadd213sd xmm6, xmm2, xmm3
	vfmadd213sd xmm5, xmm6, xmm3
	vfmadd213sd xmm4, xmm5, xmm3
	vfmadd213sd xmm1, xmm4, xmm3
	vmovsd qword ptr [rsi], xmm1
	ret
	.size compute_sin_cos_degrees, . - compute_sin_cos_degrees
.endif

// Compares two four float vectors for equality.
.ifndef FROM_C_are_vectors_equal
	.section .text.are_vectors_equal,"ax",@progbits
	.globl are_vectors_equal
	.type are_vectors_equal,@function
are_vectors_equal:
	vmovlhps xmm0, xmm0, xmm1
	vmovlhps xmm1, xmm2, xmm3
	xor eax, eax
	vcmpeqps xmm0, xmm0, xmm1
	vpcmpeqd xmm1, xmm1, xmm1
	vtestps xmm0, xmm1
	setb al
	ret
	.size are_vectors_equal, . - are_vectors_equal
.endif

// Computes four Catmull-Rom interpolation weights.
.ifndef FROM_C_compute_cubic_weights
	.section .text.compute_cubic_weights,"ax",@progbits
	.globl compute_cubic_weights
	.type compute_cubic_weights,@function
compute_cubic_weights:
	vmovss xmm1, dword ptr [rip + int_240138]
	vcvtsi2ss xmm0, xmm15, edi
	vmovss xmm5, dword ptr [rip + int_23ff68]
	vmovss xmm3, dword ptr [rip + int_24022c]
	vaddss xmm0, xmm0, xmm1
	vdivss xmm0, xmm0, dword ptr [rip + int_23ffb0]
	vmovaps xmm4, xmm3
	vaddss xmm0, xmm0, xmm1
	vcvttps2dq xmm2, xmm0
	vcvttss2si eax, xmm0
	vcvtdq2ps xmm2, xmm2
	add eax, -2
	vsubss xmm0, xmm0, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x2d,0x5c,0x33,0x03,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x2d,0x61,0x33,0x03,0x00
.endif
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmulss xmm6, xmm0, xmm0
	vfmadd213ss xmm4, xmm0, xmm2
	vfmadd213ss xmm5, xmm6, xmm2
	vmovss xmm2, dword ptr [rip + int_23fc18]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x11,0x31,0x03,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x16,0x31,0x03,0x00
.endif
	vfmadd213ss xmm4, xmm0, xmm3
	vmulss xmm4, xmm0, xmm4
	vmovss dword ptr [rsi], xmm4
	vmovss dword ptr [rsi + 4], xmm5
	vfmadd213ss xmm2, xmm0, xmm1
	vfmadd213ss xmm1, xmm0, xmm3
	vmulss xmm2, xmm0, xmm2
	vmulss xmm0, xmm6, xmm1
	vmovss dword ptr [rsi + 8], xmm2
	vmovss dword ptr [rsi + 12], xmm0
	ret
	.size compute_cubic_weights, . - compute_cubic_weights
.endif

// Alpha blends one colour onto a four byte pixel.
.ifndef FROM_C_blend_pixel_over
	.section .text.blend_pixel_over,"ax",@progbits
	.globl blend_pixel_over
	.type blend_pixel_over,@function
blend_pixel_over:
	push rbp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, 255
	movzx eax, byte ptr [rdi + 3]
	mov r14d, 255
	mov r11d, edx
	mov ebp, 255
	mov r10d, 510
	mov r15d, 16
	sub ebx, ecx
	cmp dword ptr [rip + math_int_30e870], 0
	cmove r14d, eax
	imul ecx, ecx, 255
	imul eax, ebx
	xor edx, edx
	lea r8d, [rcx + rax + 127]
	xor ecx, ecx
	mov eax, r8d
	div ebp
	xor edx, edx
	mov r9d, eax
	mov eax, r8d
	div r10d
	mov r10d, eax
.L20e284:
	cmp rcx, 3
	je .L20e2df
	movzx eax, byte ptr [rdi + rcx]
	shrx r12d, esi, r15d
	xor edx, edx
	and r12d, ebp
	imul r12d, r11d
	imul eax, r14d
	div ebp
	imul eax, ebx
	xor edx, edx
	lea eax, [r12 + rax + 127]
	div ebp
	cmp dword ptr [rip + math_int_30e870], 0
	jne .L20e2ce
	cmp r8d, 255
	jb .L20e2ce
	imul eax, eax, 255
	xor edx, edx
	add eax, r10d
	div r9d
.L20e2ce:
	cmp eax, ebp
	cmovae eax, ebp
	add r15d, -8
	mov byte ptr [rdi + rcx], al
	inc rcx
	jmp .L20e284
.L20e2df:
	mov byte ptr [rdi + 3], r9b
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size blend_pixel_over, . - blend_pixel_over
.endif

// Scales a position within a range to a pixel width.
.ifndef FROM_C_scale_to_width
	.section .text.scale_to_width,"ax",@progbits
	.globl scale_to_width
	.type scale_to_width,@function
scale_to_width:
	cmp edx, esi
	setle r8b
	cmp ecx, esi
	setle r9b
	xor eax, eax
	or r9b, r8b
	jne .L220707
	cmp ecx, edx
	jge .L220708
	vcvtsi2sd xmm0, xmm15, ecx
	vcvtsi2sd xmm1, xmm15, esi
	vsubsd xmm0, xmm0, xmm1
	vcvtsi2sd xmm2, xmm15, edx
	vsubsd xmm1, xmm2, xmm1
	vdivsd xmm0, xmm0, xmm1
	vcvtsi2sd xmm1, xmm15, edi
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0x9d,0x2f,0x02,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0x86,0x2f,0x02,0x00
.endif
	vcvttsd2si eax, xmm1
.L220707:
	ret
.L220708:
	mov eax, edi
	ret
	.size scale_to_width, . - scale_to_width
.endif
