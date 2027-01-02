// The exact code of loader/html.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Works out the text encoding of a downloaded page.
.ifndef FROM_C_detect_page_charset
	.section .text.detect_page_charset,"ax",@progbits
	.globl detect_page_charset
	.type detect_page_charset,@function
detect_page_charset:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 4168
	mov rbx, rsi
	mov r14, rdi
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rip + web_content_type]
	lea rsi, [rip + aCharset]
	vmovdqu ymmword ptr [rbp - 80], ymm0
	vzeroupper
	.byte 0x67,0xe8,0x26,0xd5,0x02,0x00
	mov qword ptr [rbp - 96], rbx
	mov qword ptr [rbp - 88], r14
	test rax, rax
	jne .L4728e
	cmp rbx, 4096
	mov r12d, 4096
	lea r15, [rbp - 4208]
	mov rsi, r14
	cmovb r12, rbx
	mov rdi, r15
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbp + r12 - 4208], 0
	test rbx, rbx
	je .L47267
	cmp rbx, 16
	jae .L465d1
	xor eax, eax
	jmp .L4724d
.L465d1:
	cmp rbx, 128
	jae .L465e1
	xor eax, eax
	jmp .L470e5
.L465e1:
	mov eax, r12d
	xor ecx, ecx
	vpxor xmm0, xmm0, xmm0
	and eax, 8064
	jmp .L4660d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L46600:
	sub rcx, -128
	cmp rax, rcx
	je .L470d2
.L4660d:
	vmovdqu ymm4, ymmword ptr [rbp + rcx - 4208]
	vpcmpeqb xmm1, xmm4, xmm0
	vmovd edx, xmm1
	test dl, 1
	je .L4662b
	mov byte ptr [rbp + rcx - 4208], 32
.L4662b:
	vpcmpeqb xmm1, xmm4, xmm0
	vpextrb edx, xmm1, 1
	test dl, 1
	je .L46642
	mov byte ptr [rbp + rcx - 4207], 32
.L46642:
	vpcmpeqb xmm1, xmm4, xmm0
	vpextrb edx, xmm1, 2
	test dl, 1
	je .L46659
	mov byte ptr [rbp + rcx - 4206], 32
.L46659:
	vpcmpeqb xmm1, xmm4, xmm0
	vpextrb edx, xmm1, 3
	test dl, 1
	je .L46670
	mov byte ptr [rbp + rcx - 4205], 32
.L46670:
	vpcmpeqb xmm1, xmm4, xmm0
	vpextrb edx, xmm1, 4
	test dl, 1
	je .L46687
	mov byte ptr [rbp + rcx - 4204], 32
.L46687:
	vpcmpeqb xmm1, xmm4, xmm0
	vpextrb edx, xmm1, 5
	test dl, 1
	je .L4669e
	mov byte ptr [rbp + rcx - 4203], 32
.L4669e:
	vpcmpeqb xmm1, xmm4, xmm0
	vpextrb edx, xmm1, 6
	test dl, 1
	je .L466b5
	mov byte ptr [rbp + rcx - 4202], 32
.L466b5:
	vpcmpeqb xmm1, xmm4, xmm0
	vpextrb edx, xmm1, 7
	test dl, 1
	je .L466cc
	mov byte ptr [rbp + rcx - 4201], 32
.L466cc:
	vpcmpeqb xmm1, xmm4, xmm0
	vpextrb edx, xmm1, 8
	test dl, 1
	je .L466e3
	mov byte ptr [rbp + rcx - 4200], 32
.L466e3:
	vpcmpeqb xmm1, xmm4, xmm0
	vpextrb edx, xmm1, 9
	test dl, 1
	je .L466fa
	mov byte ptr [rbp + rcx - 4199], 32
.L466fa:
	vmovdqu ymm3, ymmword ptr [rbp + rcx - 4176]
	vmovdqu ymm2, ymmword ptr [rbp + rcx - 4144]
	vmovdqu ymm1, ymmword ptr [rbp + rcx - 4112]
	vpcmpeqb xmm5, xmm4, xmm0
	vpextrb edx, xmm5, 10
	test dl, 1
	je .L4672c
	mov byte ptr [rbp + rcx - 4198], 32
.L4672c:
	vpcmpeqb xmm5, xmm4, xmm0
	vpextrb edx, xmm5, 11
	test dl, 1
	je .L46743
	mov byte ptr [rbp + rcx - 4197], 32
.L46743:
	vpcmpeqb xmm5, xmm4, xmm0
	vpextrb edx, xmm5, 12
	test dl, 1
	je .L4675a
	mov byte ptr [rbp + rcx - 4196], 32
.L4675a:
	vpcmpeqb xmm5, xmm4, xmm0
	vpextrb edx, xmm5, 13
	test dl, 1
	je .L46771
	mov byte ptr [rbp + rcx - 4195], 32
.L46771:
	vpcmpeqb xmm5, xmm4, xmm0
	vpextrb edx, xmm5, 14
	test dl, 1
	je .L46788
	mov byte ptr [rbp + rcx - 4194], 32
.L46788:
	vpcmpeqb xmm5, xmm4, xmm0
	vpextrb edx, xmm5, 15
	test dl, 1
	je .L4679f
	mov byte ptr [rbp + rcx - 4193], 32
.L4679f:
	vextracti128 xmm4, ymm4, 1
	vpcmpeqb xmm4, xmm4, xmm0
	vmovd edx, xmm4
	test dl, 1
	je .L467ba
	mov byte ptr [rbp + rcx - 4192], 32
.L467ba:
	vpextrb edx, xmm4, 1
	test dl, 1
	je .L467cd
	mov byte ptr [rbp + rcx - 4191], 32
.L467cd:
	vpextrb edx, xmm4, 2
	test dl, 1
	je .L467e0
	mov byte ptr [rbp + rcx - 4190], 32
.L467e0:
	vpextrb edx, xmm4, 3
	test dl, 1
	je .L467f3
	mov byte ptr [rbp + rcx - 4189], 32
.L467f3:
	vpextrb edx, xmm4, 4
	test dl, 1
	je .L46806
	mov byte ptr [rbp + rcx - 4188], 32
.L46806:
	vpextrb edx, xmm4, 5
	test dl, 1
	je .L46819
	mov byte ptr [rbp + rcx - 4187], 32
.L46819:
	vpextrb edx, xmm4, 6
	test dl, 1
	je .L4682c
	mov byte ptr [rbp + rcx - 4186], 32
.L4682c:
	vpextrb edx, xmm4, 7
	test dl, 1
	je .L4683f
	mov byte ptr [rbp + rcx - 4185], 32
.L4683f:
	vpextrb edx, xmm4, 8
	test dl, 1
	je .L46852
	mov byte ptr [rbp + rcx - 4184], 32
.L46852:
	vpextrb edx, xmm4, 9
	test dl, 1
	je .L46865
	mov byte ptr [rbp + rcx - 4183], 32
.L46865:
	vpextrb edx, xmm4, 10
	test dl, 1
	je .L46878
	mov byte ptr [rbp + rcx - 4182], 32
.L46878:
	vpextrb edx, xmm4, 11
	test dl, 1
	je .L4688b
	mov byte ptr [rbp + rcx - 4181], 32
.L4688b:
	vpextrb edx, xmm4, 12
	test dl, 1
	je .L4689e
	mov byte ptr [rbp + rcx - 4180], 32
.L4689e:
	vpextrb edx, xmm4, 13
	test dl, 1
	je .L468b1
	mov byte ptr [rbp + rcx - 4179], 32
.L468b1:
	vpextrb edx, xmm4, 14
	test dl, 1
	je .L468c4
	mov byte ptr [rbp + rcx - 4178], 32
.L468c4:
	vpextrb edx, xmm4, 15
	test dl, 1
	je .L468d7
	mov byte ptr [rbp + rcx - 4177], 32
.L468d7:
	vpcmpeqb xmm4, xmm3, xmm0
	vmovd edx, xmm4
	test dl, 1
	je .L468ec
	mov byte ptr [rbp + rcx - 4176], 32
.L468ec:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 1
	test dl, 1
	je .L46903
	mov byte ptr [rbp + rcx - 4175], 32
.L46903:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 2
	test dl, 1
	je .L4691a
	mov byte ptr [rbp + rcx - 4174], 32
.L4691a:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 3
	test dl, 1
	je .L46931
	mov byte ptr [rbp + rcx - 4173], 32
.L46931:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 4
	test dl, 1
	je .L46948
	mov byte ptr [rbp + rcx - 4172], 32
.L46948:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 5
	test dl, 1
	je .L4695f
	mov byte ptr [rbp + rcx - 4171], 32
.L4695f:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 6
	test dl, 1
	je .L46976
	mov byte ptr [rbp + rcx - 4170], 32
.L46976:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 7
	test dl, 1
	je .L4698d
	mov byte ptr [rbp + rcx - 4169], 32
.L4698d:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 8
	test dl, 1
	je .L469a4
	mov byte ptr [rbp + rcx - 4168], 32
.L469a4:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 9
	test dl, 1
	je .L469bb
	mov byte ptr [rbp + rcx - 4167], 32
.L469bb:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 10
	test dl, 1
	je .L469d2
	mov byte ptr [rbp + rcx - 4166], 32
.L469d2:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 11
	test dl, 1
	je .L469e9
	mov byte ptr [rbp + rcx - 4165], 32
.L469e9:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 12
	test dl, 1
	je .L46a00
	mov byte ptr [rbp + rcx - 4164], 32
.L46a00:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 13
	test dl, 1
	je .L46a17
	mov byte ptr [rbp + rcx - 4163], 32
.L46a17:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 14
	test dl, 1
	je .L46a2e
	mov byte ptr [rbp + rcx - 4162], 32
.L46a2e:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 15
	test dl, 1
	je .L46a45
	mov byte ptr [rbp + rcx - 4161], 32
.L46a45:
	vextracti128 xmm3, ymm3, 1
	vpcmpeqb xmm3, xmm3, xmm0
	vmovd edx, xmm3
	test dl, 1
	je .L46a60
	mov byte ptr [rbp + rcx - 4160], 32
.L46a60:
	vpextrb edx, xmm3, 1
	test dl, 1
	je .L46a73
	mov byte ptr [rbp + rcx - 4159], 32
.L46a73:
	vpextrb edx, xmm3, 2
	test dl, 1
	je .L46a86
	mov byte ptr [rbp + rcx - 4158], 32
.L46a86:
	vpextrb edx, xmm3, 3
	test dl, 1
	je .L46a99
	mov byte ptr [rbp + rcx - 4157], 32
.L46a99:
	vpextrb edx, xmm3, 4
	test dl, 1
	je .L46aac
	mov byte ptr [rbp + rcx - 4156], 32
.L46aac:
	vpextrb edx, xmm3, 5
	test dl, 1
	je .L46abf
	mov byte ptr [rbp + rcx - 4155], 32
.L46abf:
	vpextrb edx, xmm3, 6
	test dl, 1
	je .L46ad2
	mov byte ptr [rbp + rcx - 4154], 32
.L46ad2:
	vpextrb edx, xmm3, 7
	test dl, 1
	je .L46ae5
	mov byte ptr [rbp + rcx - 4153], 32
.L46ae5:
	vpextrb edx, xmm3, 8
	test dl, 1
	je .L46af8
	mov byte ptr [rbp + rcx - 4152], 32
.L46af8:
	vpextrb edx, xmm3, 9
	test dl, 1
	je .L46b0b
	mov byte ptr [rbp + rcx - 4151], 32
.L46b0b:
	vpextrb edx, xmm3, 10
	test dl, 1
	je .L46b1e
	mov byte ptr [rbp + rcx - 4150], 32
.L46b1e:
	vpextrb edx, xmm3, 11
	test dl, 1
	je .L46b31
	mov byte ptr [rbp + rcx - 4149], 32
.L46b31:
	vpextrb edx, xmm3, 12
	test dl, 1
	je .L46b44
	mov byte ptr [rbp + rcx - 4148], 32
.L46b44:
	vpextrb edx, xmm3, 13
	test dl, 1
	je .L46b57
	mov byte ptr [rbp + rcx - 4147], 32
.L46b57:
	vpextrb edx, xmm3, 14
	test dl, 1
	je .L46b6a
	mov byte ptr [rbp + rcx - 4146], 32
.L46b6a:
	vpextrb edx, xmm3, 15
	test dl, 1
	je .L46b7d
	mov byte ptr [rbp + rcx - 4145], 32
.L46b7d:
	vpcmpeqb xmm3, xmm2, xmm0
	vmovd edx, xmm3
	test dl, 1
	je .L46b92
	mov byte ptr [rbp + rcx - 4144], 32
.L46b92:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 1
	test dl, 1
	je .L46ba9
	mov byte ptr [rbp + rcx - 4143], 32
.L46ba9:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 2
	test dl, 1
	je .L46bc0
	mov byte ptr [rbp + rcx - 4142], 32
.L46bc0:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 3
	test dl, 1
	je .L46bd7
	mov byte ptr [rbp + rcx - 4141], 32
.L46bd7:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 4
	test dl, 1
	je .L46bee
	mov byte ptr [rbp + rcx - 4140], 32
.L46bee:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 5
	test dl, 1
	je .L46c05
	mov byte ptr [rbp + rcx - 4139], 32
.L46c05:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 6
	test dl, 1
	je .L46c1c
	mov byte ptr [rbp + rcx - 4138], 32
.L46c1c:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 7
	test dl, 1
	je .L46c33
	mov byte ptr [rbp + rcx - 4137], 32
.L46c33:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 8
	test dl, 1
	je .L46c4a
	mov byte ptr [rbp + rcx - 4136], 32
.L46c4a:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 9
	test dl, 1
	je .L46c61
	mov byte ptr [rbp + rcx - 4135], 32
.L46c61:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 10
	test dl, 1
	je .L46c78
	mov byte ptr [rbp + rcx - 4134], 32
.L46c78:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 11
	test dl, 1
	je .L46c8f
	mov byte ptr [rbp + rcx - 4133], 32
.L46c8f:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 12
	test dl, 1
	je .L46ca6
	mov byte ptr [rbp + rcx - 4132], 32
.L46ca6:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 13
	test dl, 1
	je .L46cbd
	mov byte ptr [rbp + rcx - 4131], 32
.L46cbd:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 14
	test dl, 1
	je .L46cd4
	mov byte ptr [rbp + rcx - 4130], 32
.L46cd4:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 15
	test dl, 1
	je .L46ceb
	mov byte ptr [rbp + rcx - 4129], 32
.L46ceb:
	vextracti128 xmm2, ymm2, 1
	vpcmpeqb xmm2, xmm2, xmm0
	vmovd edx, xmm2
	test dl, 1
	je .L46d06
	mov byte ptr [rbp + rcx - 4128], 32
.L46d06:
	vpextrb edx, xmm2, 1
	test dl, 1
	je .L46d19
	mov byte ptr [rbp + rcx - 4127], 32
.L46d19:
	vpextrb edx, xmm2, 2
	test dl, 1
	je .L46d2c
	mov byte ptr [rbp + rcx - 4126], 32
.L46d2c:
	vpextrb edx, xmm2, 3
	test dl, 1
	je .L46d3f
	mov byte ptr [rbp + rcx - 4125], 32
.L46d3f:
	vpextrb edx, xmm2, 4
	test dl, 1
	je .L46d52
	mov byte ptr [rbp + rcx - 4124], 32
.L46d52:
	vpextrb edx, xmm2, 5
	test dl, 1
	je .L46d65
	mov byte ptr [rbp + rcx - 4123], 32
.L46d65:
	vpextrb edx, xmm2, 6
	test dl, 1
	je .L46d78
	mov byte ptr [rbp + rcx - 4122], 32
.L46d78:
	vpextrb edx, xmm2, 7
	test dl, 1
	je .L46d8b
	mov byte ptr [rbp + rcx - 4121], 32
.L46d8b:
	vpextrb edx, xmm2, 8
	test dl, 1
	je .L46d9e
	mov byte ptr [rbp + rcx - 4120], 32
.L46d9e:
	vpextrb edx, xmm2, 9
	test dl, 1
	je .L46db1
	mov byte ptr [rbp + rcx - 4119], 32
.L46db1:
	vpextrb edx, xmm2, 10
	test dl, 1
	je .L46dc4
	mov byte ptr [rbp + rcx - 4118], 32
.L46dc4:
	vpextrb edx, xmm2, 11
	test dl, 1
	je .L46dd7
	mov byte ptr [rbp + rcx - 4117], 32
.L46dd7:
	vpextrb edx, xmm2, 12
	test dl, 1
	je .L46dea
	mov byte ptr [rbp + rcx - 4116], 32
.L46dea:
	vpextrb edx, xmm2, 13
	test dl, 1
	je .L46dfd
	mov byte ptr [rbp + rcx - 4115], 32
.L46dfd:
	vpextrb edx, xmm2, 14
	test dl, 1
	je .L46e10
	mov byte ptr [rbp + rcx - 4114], 32
.L46e10:
	vpextrb edx, xmm2, 15
	test dl, 1
	je .L46e23
	mov byte ptr [rbp + rcx - 4113], 32
.L46e23:
	vpcmpeqb xmm2, xmm1, xmm0
	vmovd edx, xmm2
	test dl, 1
	je .L46e38
	mov byte ptr [rbp + rcx - 4112], 32
.L46e38:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 1
	test dl, 1
	je .L46e4f
	mov byte ptr [rbp + rcx - 4111], 32
.L46e4f:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 2
	test dl, 1
	je .L46e66
	mov byte ptr [rbp + rcx - 4110], 32
.L46e66:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 3
	test dl, 1
	je .L46e7d
	mov byte ptr [rbp + rcx - 4109], 32
.L46e7d:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 4
	test dl, 1
	je .L46e94
	mov byte ptr [rbp + rcx - 4108], 32
.L46e94:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 5
	test dl, 1
	je .L46eab
	mov byte ptr [rbp + rcx - 4107], 32
.L46eab:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 6
	test dl, 1
	je .L46ec2
	mov byte ptr [rbp + rcx - 4106], 32
.L46ec2:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 7
	test dl, 1
	je .L46ed9
	mov byte ptr [rbp + rcx - 4105], 32
.L46ed9:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 8
	test dl, 1
	je .L46ef0
	mov byte ptr [rbp + rcx - 4104], 32
.L46ef0:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 9
	test dl, 1
	je .L46f07
	mov byte ptr [rbp + rcx - 4103], 32
.L46f07:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 10
	test dl, 1
	je .L46f1e
	mov byte ptr [rbp + rcx - 4102], 32
.L46f1e:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 11
	test dl, 1
	je .L46f35
	mov byte ptr [rbp + rcx - 4101], 32
.L46f35:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 12
	test dl, 1
	je .L46f4c
	mov byte ptr [rbp + rcx - 4100], 32
.L46f4c:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 13
	test dl, 1
	je .L46f63
	mov byte ptr [rbp + rcx - 4099], 32
.L46f63:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 14
	test dl, 1
	je .L46f7a
	mov byte ptr [rbp + rcx - 4098], 32
.L46f7a:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 15
	test dl, 1
	je .L46f91
	mov byte ptr [rbp + rcx - 4097], 32
.L46f91:
	vextracti128 xmm1, ymm1, 1
	vpcmpeqb xmm1, xmm1, xmm0
	vmovd edx, xmm1
	test dl, 1
	je .L46fac
	mov byte ptr [rbp + rcx - 4096], 32
.L46fac:
	vpextrb edx, xmm1, 1
	test dl, 1
	je .L46fbf
	mov byte ptr [rbp + rcx - 4095], 32
.L46fbf:
	vpextrb edx, xmm1, 2
	test dl, 1
	je .L46fd2
	mov byte ptr [rbp + rcx - 4094], 32
.L46fd2:
	vpextrb edx, xmm1, 3
	test dl, 1
	je .L46fe5
	mov byte ptr [rbp + rcx - 4093], 32
.L46fe5:
	vpextrb edx, xmm1, 4
	test dl, 1
	je .L46ff8
	mov byte ptr [rbp + rcx - 4092], 32
.L46ff8:
	vpextrb edx, xmm1, 5
	test dl, 1
	je .L4700b
	mov byte ptr [rbp + rcx - 4091], 32
.L4700b:
	vpextrb edx, xmm1, 6
	test dl, 1
	je .L4701e
	mov byte ptr [rbp + rcx - 4090], 32
.L4701e:
	vpextrb edx, xmm1, 7
	test dl, 1
	je .L47031
	mov byte ptr [rbp + rcx - 4089], 32
.L47031:
	vpextrb edx, xmm1, 8
	test dl, 1
	je .L47044
	mov byte ptr [rbp + rcx - 4088], 32
.L47044:
	vpextrb edx, xmm1, 9
	test dl, 1
	je .L47057
	mov byte ptr [rbp + rcx - 4087], 32
.L47057:
	vpextrb edx, xmm1, 10
	test dl, 1
	je .L4706a
	mov byte ptr [rbp + rcx - 4086], 32
.L4706a:
	vpextrb edx, xmm1, 11
	test dl, 1
	je .L4707d
	mov byte ptr [rbp + rcx - 4085], 32
.L4707d:
	vpextrb edx, xmm1, 12
	test dl, 1
	je .L47090
	mov byte ptr [rbp + rcx - 4084], 32
.L47090:
	vpextrb edx, xmm1, 13
	test dl, 1
	je .L470a3
	mov byte ptr [rbp + rcx - 4083], 32
.L470a3:
	vpextrb edx, xmm1, 14
	test dl, 1
	je .L470b6
	mov byte ptr [rbp + rcx - 4082], 32
.L470b6:
	vpextrb edx, xmm1, 15
	test dl, 1
	je .L46600
	mov byte ptr [rbp + rcx - 4081], 32
	jmp .L46600
.L470d2:
	cmp r12, rax
	je .L47267
	test r12b, 112
	je .L4724d
.L470e5:
	mov rcx, rax
	mov eax, r12d
	vpxor xmm0, xmm0, xmm0
	and eax, 8176
	jmp .L4710d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47100:
	add rcx, 16
	cmp rax, rcx
	je .L47262
.L4710d:
	vpcmpeqb xmm1, xmm0, xmmword ptr [rbp + rcx - 4208]
	vmovd edx, xmm1
	test dl, 1
	je .L47127
	mov byte ptr [rbp + rcx - 4208], 32
.L47127:
	vpextrb edx, xmm1, 1
	test dl, 1
	je .L4713a
	mov byte ptr [rbp + rcx - 4207], 32
.L4713a:
	vpextrb edx, xmm1, 2
	test dl, 1
	je .L4714d
	mov byte ptr [rbp + rcx - 4206], 32
.L4714d:
	vpextrb edx, xmm1, 3
	test dl, 1
	je .L47160
	mov byte ptr [rbp + rcx - 4205], 32
.L47160:
	vpextrb edx, xmm1, 4
	test dl, 1
	je .L47173
	mov byte ptr [rbp + rcx - 4204], 32
.L47173:
	vpextrb edx, xmm1, 5
	test dl, 1
	je .L47186
	mov byte ptr [rbp + rcx - 4203], 32
.L47186:
	vpextrb edx, xmm1, 6
	test dl, 1
	je .L47199
	mov byte ptr [rbp + rcx - 4202], 32
.L47199:
	vpextrb edx, xmm1, 7
	test dl, 1
	je .L471ac
	mov byte ptr [rbp + rcx - 4201], 32
.L471ac:
	vpextrb edx, xmm1, 8
	test dl, 1
	je .L471bf
	mov byte ptr [rbp + rcx - 4200], 32
.L471bf:
	vpextrb edx, xmm1, 9
	test dl, 1
	je .L471d2
	mov byte ptr [rbp + rcx - 4199], 32
.L471d2:
	vpextrb edx, xmm1, 10
	test dl, 1
	je .L471e5
	mov byte ptr [rbp + rcx - 4198], 32
.L471e5:
	vpextrb edx, xmm1, 11
	test dl, 1
	je .L471f8
	mov byte ptr [rbp + rcx - 4197], 32
.L471f8:
	vpextrb edx, xmm1, 12
	test dl, 1
	je .L4720b
	mov byte ptr [rbp + rcx - 4196], 32
.L4720b:
	vpextrb edx, xmm1, 13
	test dl, 1
	je .L4721e
	mov byte ptr [rbp + rcx - 4195], 32
.L4721e:
	vpextrb edx, xmm1, 14
	test dl, 1
	je .L47231
	mov byte ptr [rbp + rcx - 4194], 32
.L47231:
	vpextrb edx, xmm1, 15
	test dl, 1
	je .L47100
	mov byte ptr [rbp + rcx - 4193], 32
	jmp .L47100
.L4724d:
	cmp byte ptr [rbp + rax - 4208], 0
	jne .L4725f
	mov byte ptr [rbp + rax - 4208], 32
.L4725f:
	inc rax
.L47262:
	cmp r12, rax
	jne .L4724d
.L47267:
	lea rsi, [rip + aCharset]
	mov rdi, r15
	vzeroupper
	.byte 0x67,0xe8,0x26,0xc8,0x02,0x00
	test r14, r14
	je .L472f9
	test rax, rax
	je .L472f9
	mov r14, qword ptr [rbp - 88]
	sub rax, r15
	add rax, r14
.L4728e:
	movzx ecx, byte ptr [rax + 8]
	mov r14, qword ptr [rip + isalnum_ptr]
	mov rbx, qword ptr [rip + tolower_ptr]
	cmp cl, 34
	sete dl
	cmp cl, 39
	sete cl
	xor r13d, r13d
	or cl, dl
	movzx ecx, cl
	lea r12, [rax + rcx + 8]
	jmp .L472d9
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L472c0:
	mov edi, r15d
	call rbx
	mov byte ptr [rbp + r13 - 80], al
	mov byte ptr [rbp + r13 - 79], 0
	inc r13
	cmp r13, 31
	je .L472f9
.L472d9:
	movzx r15d, byte ptr [r12 + r13]
	test r15d, r15d
	je .L472f9
	mov edi, r15d
	call r14
	test eax, eax
	jne .L472c0
	cmp r15d, 95
	je .L472c0
	cmp r15d, 45
	je .L472c0
.L472f9:
	lea rsi, [rip + a1250]
	lea rdi, [rbp - 80]
	call qword ptr [rip + strstr_ptr]
	mov rcx, rax
	mov eax, 2
	test rcx, rcx
	jne .L47350
	lea rsi, [rip + a88592]
	lea rdi, [rbp - 80]
	call qword ptr [rip + strstr_ptr]
	mov rcx, rax
	mov eax, 3
	test rcx, rcx
	jne .L47350
	lea rsi, [rip + a88592_0]
	lea rdi, [rbp - 80]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L47362
.L4734b:
	mov eax, 3
.L47350:
	add rsp, 4168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L47362:
	mov eax, 1769234796
	mov ecx, 3305065
	xor eax, dword ptr [rbp - 80]
	xor ecx, dword ptr [rbp - 77]
	or ecx, eax
	je .L4734b
	mov eax, 12908
	xor eax, dword ptr [rbp - 80]
	movzx ecx, byte ptr [rbp - 78]
	or cx, ax
	mov eax, 3
	je .L47350
	lea rsi, [rip + a1252]
	lea rdi, [rbp - 80]
	call qword ptr [rip + strstr_ptr]
	mov rcx, rax
	mov eax, 1
	test rcx, rcx
	jne .L47350
	lea rsi, [rip + a88591]
	lea rdi, [rbp - 80]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	jne .L473ec
	lea rsi, [rip + a88591_0]
	lea rdi, [rbp - 80]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	jne .L473ec
	lea rsi, [rip + aLatin1]
	lea rdi, [rbp - 80]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L473f6
.L473ec:
	mov eax, 1
	jmp .L47350
.L473f6:
	lea rsi, [rip + aAscii]
	lea rdi, [rbp - 80]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	mov eax, 1
	jne .L47350
	lea rsi, [rip + aUtf]
	lea rdi, [rbp - 80]
	call qword ptr [rip + strstr_ptr]
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	jne .L47350
	mov rdi, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 96]
	call is_valid_utf8
	xor eax, 1
	jmp .L47350
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size detect_page_charset, . - detect_page_charset
.endif

// Converts single byte code page text to UTF-8.
.ifndef FROM_C_convert_codepage_to_utf8
	.section .text.convert_codepage_to_utf8,"ax",@progbits
	.globl convert_codepage_to_utf8
	.type convert_codepage_to_utf8,@function
convert_codepage_to_utf8:
	push rbp
	push rbx
	mov rax, rcx
	test rsi, rsi
	je .L4751b
	mov r8d, edx
	xor r9d, r9d
	lea r10, [rip + data_a36000]
	mov rax, rcx
	jmp .L47482
.L47470:
	mov byte ptr [rax], 32
.L47473:
	inc rax
.L47476:
	inc r9
	cmp rsi, r9
	je .L4751b
.L47482:
	movzx r11d, byte ptr [rdi + r9]
	test r11, r11
	je .L47470
	test edx, edx
	setne bl
	test r11b, r11b
	sets bpl
	test bl, bpl
	je .L474c0
	and r11d, 127
	mov rbx, qword ptr [r10 + 8*r8]
	movzx r11d, word ptr [rbx + 2*r11]
	cmp r11w, 127
	ja .L474c5
	mov byte ptr [rax], r11b
	jmp .L47473
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L474c0:
	mov byte ptr [rax], r11b
	jmp .L47473
.L474c5:
	cmp r11w, 2047
	ja .L474ea
	mov ebx, r11d
	and r11b, 63
	shr ebx, 6
	or r11b, -128
	or bl, -64
	mov byte ptr [rax], bl
	mov byte ptr [rax + 1], r11b
	add rax, 2
	jmp .L47476
.L474ea:
	movzx ebx, r11w
	and r11b, 63
	mov ebp, ebx
	shr ebx, 6
	or r11b, -128
	shr ebp, 12
	and bl, 63
	or bpl, -32
	or bl, -128
	mov byte ptr [rax], bpl
	mov byte ptr [rax + 1], bl
	mov byte ptr [rax + 2], r11b
	add rax, 3
	jmp .L47476
.L4751b:
	mov byte ptr [rax], 0
	sub rax, rcx
	pop rbx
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
	.size convert_codepage_to_utf8, . - convert_codepage_to_utf8
.endif

// Parses HTML tags and builds the page text, links and pictures.
.ifndef FROM_C_layout_html_page
	.section .text.layout_html_page,"ax",@progbits
	.globl layout_html_page
	.type layout_html_page,@function
layout_html_page:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 6472
	mov ebx, edx
	mov r13, rsi
	mov r14, rdi
	lea rdi, [rip + html_element_stack]
	mov edx, 12384
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	lea r15, [rip + web_page_address_text]
	lea rdx, [rip + aS]
	lea rcx, [rip + web_final_url]
	mov esi, 1024
	xor eax, eax
	mov dword ptr [rip + is_web_page_truncated], 0
	mov dword ptr [rip + web_page_text_length], 0
	mov dword ptr [rip + web_page_line_count], 0
	mov dword ptr [rip + web_page_link_count], 0
	mov dword ptr [rip + web_page_item_count], 0
	mov dword ptr [rip + data_40754ac], ebx
	mov byte ptr [rip + web_page_title], 0
	lea r12, [rip + web_page_output]
	mov byte ptr [rip + web_page_output], 0
	mov rdi, r15
	call qword ptr [rip + snprintf_ptr]
	mov qword ptr [rip + html_element_stack], r12
	mov qword ptr [rip + html_current_text], r15
	mov qword ptr [rip + html_long_40ad124], 65535
	mov qword ptr [rip + html_current_style], 65535
	test ebx, ebx
	je .L477a9
	lea rsi, [rip + aMain]
	mov rdi, r14
	.byte 0x67,0xe8,0x36,0xc3,0x02,0x00
	mov ebx, 1
	test rax, rax
	jne .L477a3
	lea rsi, [rip + aRoleMain]
	mov rdi, r14
	.byte 0x67,0xe8,0x1c,0xc3,0x02,0x00
	test rax, rax
	jne .L477a3
	lea rsi, [rip + aArticle]
	mov rdi, r14
	.byte 0x67,0xe8,0x07,0xc3,0x02,0x00
	xor ebx, ebx
	test rax, rax
	setne bl
	add ebx, ebx
.L477a3:
	mov dword ptr [rip + html_skip_tag], ebx
.L477a9:
	test r13, r13
	je .L492b8
	cmp dword ptr [rip + has_html_pending_space], 0
	jne .L492b8
	mov rax, r13
	xor ebx, ebx
	mov qword ptr [rbp - 72], r13
	neg rax
	mov qword ptr [rbp - 96], rax
	nop
.L477d0:
	cmp byte ptr [r14 + rbx], 60
	lea r15, [r14 + rbx]
	jne .L47840
	mov edx, 4
	mov rdi, r15
	lea rsi, [rip + html_text_a9867b]
	vzeroupper
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .L4788c
	movzx r13d, byte ptr [r14 + rbx + 1]
	cmp r13d, 63
	je .L47811
	cmp r13d, 33
	jne .L478cc
.L47811:
	mov r13, qword ptr [rbp - 72]
	mov rdi, r15
	mov esi, 62
	mov rdx, r13
	sub rdx, rbx
	call qword ptr [rip + memchr_ptr]
	mov rbx, rax
	sub rbx, r14
	inc rbx
	jmp .L478aa
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47840:
	mov rdx, r13
	mov rdi, r15
	mov esi, 60
	sub rdx, rbx
	vzeroupper
	call qword ptr [rip + memchr_ptr]
	mov r12, rax
	mov rdi, r15
	mov rdx, r15
	sub r12, r14
	test rax, rax
	cmove r12, r13
	mov rsi, r12
	sub rsi, rbx
	call html_decode_entities
	lea rdi, [rip + html_element_stack]
	mov rsi, r15
	mov rdx, rax
	call html_add_text
	mov rbx, r12
	jmp .L478b1
.L4788c:
	add r15, 4
	lea rsi, [rip + html_text_a8bcc6]
	mov rdi, r15
	call qword ptr [rip + strstr_ptr]
	mov rbx, rax
	sub rbx, r14
	add rbx, 3
.L478aa:
	test rax, rax
	cmove rbx, r13
.L478b1:
	cmp rbx, r13
	jae .L492b8
	cmp dword ptr [rip + has_html_pending_space], 0
	je .L477d0
	jmp .L492b8
.L478cc:
	inc rbx
	xor r12d, r12d
	cmp r13b, 47
	sete r12b
	add r12, rbx
	movzx edi, byte ptr [r14 + r12]
	call qword ptr [rip + isalpha_ptr]
	test eax, eax
	je .L4794a
	cmp r12, qword ptr [rbp - 72]
	jae .L4796b
	xor r15d, r15d
	jmp .L47909
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47900:
	inc r12
	cmp r12, qword ptr [rbp - 72]
	jae .L4796f
.L47909:
	movzx ebx, byte ptr [r14 + r12]
	mov edi, ebx
	call qword ptr [rip + isalnum_ptr]
	test eax, eax
	jne .L47930
	cmp ebx, 58
	je .L47930
	cmp ebx, 45
	jne .L47973
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47930:
	cmp r15d, 10
	jg .L47900
	mov edi, ebx
	call qword ptr [rip + tolower_ptr]
	movsxd rcx, r15d
	inc r15d
	mov byte ptr [rbp + rcx - 52], al
	jmp .L47900
.L4794a:
	mov edx, 1
	lea rdi, [rip + html_element_stack]
	lea rsi, [rip + html_text_a8be41]
.L4795d:
	call html_add_text
	mov r13, qword ptr [rbp - 72]
	jmp .L478b1
.L4796b:
	xor eax, eax
	jmp .L47976
.L4796f:
	mov r12, qword ptr [rbp - 72]
.L47973:
	movsxd rax, r15d
.L47976:
	mov rbx, qword ptr [rbp - 72]
	mov byte ptr [rbp + rax - 52], 0
	cmp rbx, r12
	.byte 0x0f,0x86,0x7c,0x00,0x00,0x00
	mov rcx, qword ptr [rbp - 96]
	lea rax, [r14 + r12]
	xor r15d, r15d
	xor esi, esi
	xor edi, edi
	add rcx, r12
	jmp .L479b7
	.byte 0x0f,0x1f,0x40,0x00
.L479a0:
	cmp dl, sil
	movzx edx, sil
	cmove edx, edi
.L479aa:
	inc r15
	mov rsi, rcx
	add rsi, r15
	mov esi, edx
	je .L479f4
.L479b7:
	movzx edx, byte ptr [rax + r15]
	test sil, sil
	jne .L479a0
	movzx esi, dl
	cmp esi, 34
	je .L479e0
	cmp esi, 39
	je .L479e0
	cmp esi, 62
	jne .L479f0
	jmp .L47dc5
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L479e0:
	movzx esi, byte ptr [rax + r15 - 1]
	cmp esi, 61
	je .L479aa
	cmp esi, 32
	je .L479aa
.L479f0:
	xor edx, edx
	jmp .L479aa
.L479f4:
	mov rbx, qword ptr [rbp - 72]
	mov r15, rbx
	sub r15, r12
	jne .L47af8
.L47a04:
	xor eax, eax
	xor r15d, r15d
	cmp r13b, 47
	jne .L47b0b
.L47a13:
	mov r12d, dword ptr [rip + html_stack_depth]
	lea rcx, [rip + html_element_stack]
	mov rax, r12
	shl rax, 5
	lea r15, [rax + rcx - 16]
	mov ecx, r12d
.L47a30:
	test ecx, ecx
	jle .L47a77
	mov rdi, r15
	lea rsi, [rbp - 52]
	mov r13d, ecx
	call qword ptr [rip + strcmp_ptr]
	lea ecx, [r13 - 1]
	add r15, -32
	test eax, eax
	jne .L47a30
	cmp r12d, r13d
	jl .L47a6e
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47a60:
	call html_close_element
	cmp dword ptr [rip + html_stack_depth], r13d
	jge .L47a60
.L47a6e:
	mov r13, qword ptr [rbp - 72]
	jmp .L478b1
.L47a77:
	cmp word ptr [rbp - 52], 112
	mov r13, qword ptr [rbp - 72]
	je .L47a98
	movzx eax, word ptr [rbp - 52]
	movzx ecx, byte ptr [rbp - 50]
	xor eax, 29282
	or cx, ax
	jne .L478b1
.L47a98:
	cmp dword ptr [rip + html_pending_break], 0
	je .L47e0c
	lea rdi, [rip + html_element_stack]
	lea rsi, [rip + data_b05470]
	call html_apply_text_style
	cmp dword ptr [rip + has_html_pending_space], 0
	jne .L47df8
	mov rax, qword ptr [rip + html_element_stack]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .L47de2
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + has_html_pending_space], 1
	jmp .L47df8
.L47af8:
	cmp byte ptr [r14 + rbx - 1], 47
.L47afe:
	sete al
	cmp r13b, 47
	je .L47a13
.L47b0b:
	movzx esi, word ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 52]
	mov r13, qword ptr [rbp - 72]
	mov edx, 1819568500
	xor ecx, edx
	xor esi, 101
	or esi, ecx
	je .L47bb4
	mov ecx, dword ptr [rbp - 52]
	mov edi, dword ptr [rbp - 49]
	mov edx, 1769104243
	mov esi, 7630953
	xor ecx, edx
	xor edi, esi
	or edi, ecx
	je .L47bb4
	movzx esi, word ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 52]
	mov edx, 1819898995
	xor ecx, edx
	xor esi, 101
	or esi, ecx
	je .L47bb4
	mov rcx, qword ptr [rbp - 52]
	movabs rdx, 7018141357218227572
	xor rcx, rdx
	movzx edx, byte ptr [rbp - 44]
	or rdx, rcx
	je .L47bb4
	cmp dword ptr [rbp - 52], 7368056
	je .L47bb4
	lea r13, [rbp - 52]
	movzx eax, al
	mov rdi, r13
	mov dword ptr [rbp - 80], eax
	call qword ptr [rip + strlen_ptr]
	lea rdi, [rip + aAreaBaseBrColE]
	mov rsi, r13
	mov qword ptr [rbp - 64], rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L47e27
	lea r13, [rip + aAreaBaseBrColE]
	jmp .L47c7b
.L47bb4:
	lea rdi, [rbp - 52]
	call qword ptr [rip + strlen_ptr]
	mov r12, rax
	lea rax, [rax + rbx + 2]
	mov r15, r13
	cmp rax, r13
	ja .L47c8f
	mov r13, r12
	mov r15, rbx
	add r13, 2
	jmp .L47bf2
	.byte 0x66,0x90
.L47be0:
	lea rax, [r13 + r15 + 1]
	inc r15
	cmp rax, qword ptr [rbp - 72]
	ja .L47c88
.L47bf2:
	cmp byte ptr [r14 + r15], 60
	jne .L47be0
	cmp byte ptr [r14 + r15 + 1], 47
	jne .L47be0
	lea rdi, [r14 + r15 + 2]
	lea rsi, [rbp - 52]
	mov rdx, r12
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	jne .L47be0
	mov r12, qword ptr [rbp - 72]
	lea rdi, [r14 + r15]
	mov esi, 62
	mov rdx, r12
	sub rdx, r15
	call qword ptr [rip + memchr_ptr]
	mov r13, rax
	sub r13, r14
	inc r13
	test rax, rax
	cmove r13, r12
	jmp .L47c8f
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47c50:
	mov rcx, qword ptr [rbp - 64]
	movzx ecx, byte ptr [rax + rcx]
	test cl, -33
	je .L47e1b
.L47c61:
	add rax, qword ptr [rbp - 64]
	lea rsi, [rbp - 52]
	mov rdi, rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L47e22
.L47c7b:
	cmp rax, r13
	je .L47c50
	cmp byte ptr [rax - 1], 32
	je .L47c50
	jmp .L47c61
.L47c88:
	mov r13, qword ptr [rbp - 72]
	mov r15, r13
.L47c8f:
	cmp byte ptr [rbp - 52], 116
	jne .L47d9c
	cmp byte ptr [rbp - 51], 105
	jne .L47d9c
	cmp byte ptr [rip + web_page_title], 0
	jne .L47d9c
	sub r15, rbx
	mov eax, 1023
	cmp r15, 1023
	cmovae r15, rax
	add rbx, r14
	mov rdi, rbx
	lea rbx, [rip + html_data_40ad170]
	mov rsi, r15
	mov rdx, rbx
	call html_decode_entities
	test rax, rax
	je .L47da8
	mov edx, 1
	xor ecx, ecx
	lea rdi, [rip + web_page_output]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47d00:
	movzx esi, byte ptr [rdx + rbx - 1]
	cmp rsi, 32
	ja .L47d2d
	movabs r8, 4294977024
	bt r8, rsi
	jae .L47d2d
	test rcx, rcx
	je .L47d40
	cmp byte ptr [rcx + rdi + 368751], 32
	mov sil, 32
	je .L47d38
.L47d2d:
	mov byte ptr [rcx + rdi + 368752], sil
	inc rcx
.L47d38:
	cmp rdx, rax
	jb .L47d47
	jmp .L47d53
	nop
.L47d40:
	xor ecx, ecx
	cmp rdx, rax
	jae .L47d53
.L47d47:
	inc rdx
	cmp rcx, 255
	jb .L47d00
.L47d53:
	test rcx, rcx
	je .L47d6f
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47d60:
	cmp byte ptr [rcx + rdi + 368751], 32
	jne .L47d80
	dec rcx
	jne .L47d60
.L47d6f:
	xor eax, eax
	jmp .L47db1
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47d80:
	mov rax, rcx
	cmp rcx, 255
	jb .L47db1
	cmp byte ptr [rax + rdi + 368751], -64
	lea rcx, [rax - 1]
	jl .L47d80
	jmp .L47db1
.L47d9c:
	mov rbx, r13
	mov r13, qword ptr [rbp - 72]
	jmp .L478b1
.L47da8:
	xor eax, eax
	lea rdi, [rip + web_page_output]
.L47db1:
	mov rbx, r13
	mov r13, qword ptr [rbp - 72]
	mov byte ptr [rax + rdi + 368752], 0
	jmp .L478b1
.L47dc5:
	lea rbx, [r12 + r15 + 1]
	test r15, r15
	je .L47a04
	lea rax, [r12 + r15]
	cmp byte ptr [r14 + rax - 1], 47
	jmp .L47afe
.L47de2:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.L47df8:
	mov dword ptr [rip + html_pending_break], 0
	mov dword ptr [rip + html_line_width], 0
.L47e0c:
	mov dword ptr [rip + html_data_40ad130], 0
	jmp .L478b1
.L47e1b:
	mov eax, 1
	jmp .L47e24
.L47e22:
	xor eax, eax
.L47e24:
	or dword ptr [rbp - 80], eax
.L47e27:
	lea r13, [rip + aAddressArticle]
	lea rsi, [rbp - 52]
	mov rdi, r13
	call qword ptr [rip + strstr_ptr]
	mov cl, 1
	mov dword ptr [rbp - 88], ecx
	jmp .L47e6e
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L47e50:
	mov rcx, qword ptr [rbp - 64]
	movzx ecx, byte ptr [rax + rcx]
	test cl, -33
	je .L47e89
.L47e5d:
	add rax, qword ptr [rbp - 64]
	lea rsi, [rbp - 52]
	mov rdi, rax
	call qword ptr [rip + strstr_ptr]
.L47e6e:
	test rax, rax
	je .L47e80
	cmp rax, r13
	je .L47e50
	cmp byte ptr [rax - 1], 32
	je .L47e50
	jmp .L47e5d
.L47e80:
	mov dword ptr [rbp - 64], 0
	jmp .L47e95
.L47e89:
	mov al, 1
	mov dword ptr [rbp - 88], 0
	mov dword ptr [rbp - 64], eax
.L47e95:
	mov eax, dword ptr [rbp - 52]
	movzx edx, byte ptr [rbp - 48]
	mov ecx, 1702060386
	add r12, r14
	lea r13, [rbp - 6512]
	xor eax, ecx
	or edx, eax
	je .L47f7e
.L47eb5:
	cmp dword ptr [rbp - 52], 6778217
	je .L48000
	movzx eax, byte ptr [rbp - 52]
	lea ecx, [rax - 98]
	ror cl
	cmp cl, 9
	ja .L4844e
	movzx ecx, cl
	lea rdx, [rip + jpt_47EE5]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	cmp byte ptr [rbp - 51], 114
	jne .L48595
	cmp byte ptr [rbp - 50], 0
	jne .L48595
	cmp dword ptr [rip + html_hidden_depth], 0
	jne .L47a6e
	cmp dword ptr [rip + html_skip_tag], 0
	je .L47f1e
	cmp dword ptr [rip + html_preformatted_depth], 0
	je .L47a6e
.L47f1e:
	cmp dword ptr [rip + html_pending_break], 0
	je .L48a9b
	lea rdi, [rip + html_element_stack]
	lea rsi, [rip + data_b05470]
	call html_apply_text_style
	cmp dword ptr [rip + has_html_pending_space], 0
	jne .L48b17
	mov rax, qword ptr [rip + html_element_stack]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .L48b01
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + has_html_pending_space], 1
	jmp .L48b17
.L47f7e:
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aHref]
	mov rcx, r13
	call html_get_attribute
	test eax, eax
	je .L47eb5
	mov rdi, qword ptr [rip + html_current_text]
	mov rsi, r13
	lea rdx, [rbp - 4464]
	call resolve_link_url
	test eax, eax
	jne .L47eb5
	mov rdi, qword ptr [rip + html_element_stack]
	mov r13d, 369008
	mov esi, 1024
	lea rdx, [rip + aS]
	lea rcx, [rbp - 4464]
	xor eax, eax
	add rdi, r13
	call qword ptr [rip + snprintf_ptr]
	mov rax, qword ptr [rip + html_element_stack]
	add rax, r13
	mov qword ptr [rip + html_current_text], rax
	jmp .L47eb5
.L48000:
	cmp dword ptr [rip + html_hidden_depth], 0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 144], 0
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovups ymmword ptr [rbp - 272], ymm0
	vmovups ymmword ptr [rbp - 304], ymm0
	vmovups ymmword ptr [rbp - 336], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 128], xmm0
	vmovaps xmmword ptr [rbp - 112], xmm0
	jne .L47a6e
	cmp dword ptr [rip + html_skip_tag], 0
	mov r13, qword ptr [rip + html_element_stack]
	je .L48077
	cmp dword ptr [rip + html_preformatted_depth], 0
	je .L47a6e
.L48077:
	mov r8d, 200
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aAlt]
	lea rcx, [rbp - 336]
	vzeroupper
	call html_get_attribute
	mov r8d, 16
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aWidth]
	lea rcx, [rbp - 128]
	call html_get_attribute
	test eax, eax
	je .L480ce
	lea rdi, [rbp - 128]
	call qword ptr [rip + atoi_ptr]
	dec eax
	cmp eax, 23
	jb .L47a6e
.L480ce:
	mov r8d, 16
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aHeight]
	lea rcx, [rbp - 112]
	call html_get_attribute
	test eax, eax
	je .L48103
	lea rdi, [rbp - 112]
	call qword ptr [rip + atoi_ptr]
	dec eax
	cmp eax, 23
	jb .L47a6e
.L48103:
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aSrc]
	lea rcx, [rbp - 3440]
	call html_get_attribute
	test eax, eax
	je .L48147
	mov edx, 5
	lea rdi, [rbp - 3440]
	lea rsi, [rip + aData]
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	jne .L4822b
.L48147:
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aDataSrc]
	lea rcx, [rbp - 3440]
	call html_get_attribute
	test eax, eax
	jne .L4822b
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aDataLazySrc]
	lea rcx, [rbp - 3440]
	call html_get_attribute
	test eax, eax
	jne .L4822b
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aDataOriginal]
	lea rcx, [rbp - 3440]
	call html_get_attribute
	test eax, eax
	jne .L4822b
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aSrcset]
	lea rcx, [rbp - 3440]
	call html_get_attribute
	test eax, eax
	jne .L48202
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aDataSrcset]
	lea rcx, [rbp - 3440]
	call html_get_attribute
	test eax, eax
	je .L48698
.L48202:
	lea rdi, [rbp - 3440]
	lea rsi, [rip + html_text_aa0efa]
	call qword ptr [rip + strcspn_ptr]
	mov byte ptr [rbp + rax - 3440], 0
	cmp byte ptr [rbp - 3440], 0
	je .L48698
.L4822b:
	lea rdi, [rbp - 3440]
	mov esi, 46
	call qword ptr [rip + strrchr_ptr]
	test rax, rax
	je .L4827f
	mov edx, 4
	mov rdi, rax
	lea rsi, [rip + aSvg]
	mov r15, rax
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L48698
	mov edx, 4
	mov rdi, r15
	lea rsi, [rip + aGif_0]
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L48698
.L4827f:
	cmp dword ptr [r13 + 368748], 23
	jg .L48698
	mov rdi, qword ptr [rip + html_current_text]
	lea rsi, [rbp - 3440]
	lea rdx, [rbp - 1392]
	call resolve_link_url
	test eax, eax
	jne .L48698
	lea rdi, [rbp - 1392]
	call qword ptr [rip + strlen_ptr]
	mov r15, rax
	mov eax, dword ptr [r13 + 360452]
	lea rcx, [r15 + rax + 1]
	cmp rcx, 163840
	ja .L48698
	inc r15
	lea rdi, [r13 + rax + 196612]
	lea rsi, [rbp - 1392]
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [r13 + 360452]
	add r15d, eax
	mov dword ptr [rbp - 64], eax
	mov dword ptr [r13 + 360452], r15d
	cmp eax, -1
	je .L48698
	lea rdi, [rbp - 336]
	call qword ptr [rip + strlen_ptr]
	mov r12, rax
	mov eax, r15d
	lea rcx, [r12 + rax + 1]
	cmp rcx, 163840
	ja .L48698
	lea rdi, [r13 + 196612]
	inc r12
	lea rsi, [rbp - 336]
	add rdi, rax
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [r13 + 360452]
	add r12d, eax
	mov dword ptr [r13 + 360452], r12d
	cmp eax, -1
	je .L48698
	movsxd r15, dword ptr [r13 + 368748]
	mov edx, dword ptr [rbp - 64]
	lea rdi, [rip + html_element_stack]
	xor esi, esi
	lea ecx, [r15 + 1]
	mov dword ptr [r13 + 368748], ecx
	mov dword ptr [r13 + 4*r15 + 368460], edx
	mov dword ptr [r13 + 4*r15 + 368556], eax
	movsx eax, word ptr [rip + html_current_style]
	mov dword ptr [r13 + 4*r15 + 368652], eax
	mov r12, qword ptr [rip + html_current_style]
	call html_break_line
	lea r13, [rbp - 368]
	mov esi, 24
	lea rdx, [rip + aPD]
	mov ecx, r15d
	xor eax, eax
	mov rdi, r13
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + html_element_stack]
	mov rsi, r13
	call html_append_raw
	mov r13, qword ptr [rbp - 72]
	mov dword ptr [rip + html_line_width], 0
	mov qword ptr [rip + html_current_style], r12
	jmp .L478b1
	cmp byte ptr [rbp - 51], 0
	jne .L48595
	movsxd rax, dword ptr [rip + html_stack_depth]
	test rax, rax
	je .L48595
	shl rax, 5
	lea rcx, [rip + html_element_stack]
	cmp byte ptr [rax + rcx - 16], 112
	jne .L48595
	lea rcx, [rip + html_element_stack]
	lea rax, [rax + rcx + 16]
	cmp byte ptr [rax - 31], 0
	jne .L48595
	call html_close_element
	movzx eax, byte ptr [rbp - 52]
.L4844e:
	cmp al, 108
	jne .L48595
	cmp byte ptr [rbp - 51], 105
	jne .L48595
	cmp byte ptr [rbp - 50], 0
	jne .L48595
	movsxd rax, dword ptr [rip + html_stack_depth]
	test rax, rax
	jle .L48595
	mov rcx, rax
	lea rdx, [rip + html_element_stack]
	mov r13d, eax
	shl rcx, 5
	lea rcx, [rcx + rdx - 14]
.L48490:
	movzx esi, byte ptr [rcx - 2]
	lea edx, [r13 - 1]
	cmp esi, 108
	je .L484b7
	cmp esi, 111
	je .L484a7
	cmp esi, 117
	jne .L484c6
.L484a7:
	cmp byte ptr [rcx - 1], 108
	jne .L484c6
	cmp byte ptr [rcx], 0
	jne .L484c6
	jmp .L48595
.L484b7:
	cmp byte ptr [rcx - 1], 105
	jne .L484c6
	cmp byte ptr [rcx], 0
	je .L48a7f
.L484c6:
	test edx, edx
	jle .L48595
	add rcx, -32
	mov r13d, edx
	jmp .L48490
	cmp byte ptr [rbp - 51], 114
	jne .L48595
	cmp byte ptr [rbp - 50], 0
	jne .L48595
	cmp dword ptr [rip + html_hidden_depth], 0
	jne .L47a6e
	cmp dword ptr [rip + html_skip_tag], 0
	je .L4850e
	cmp dword ptr [rip + html_preformatted_depth], 0
	je .L47a6e
.L4850e:
	cmp dword ptr [rip + html_pending_break], 0
	je .L48af2
	lea rdi, [rip + html_element_stack]
	lea rsi, [rip + data_b05470]
	call html_apply_text_style
	cmp dword ptr [rip + has_html_pending_space], 0
	jne .L48b4b
	mov rax, qword ptr [rip + html_element_stack]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .L48b35
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + has_html_pending_space], 1
	jmp .L48b4b
	movzx eax, byte ptr [rbp - 51]
	cmp eax, 104
	je .L4857c
	cmp eax, 100
	jne .L48595
.L4857c:
	cmp byte ptr [rbp - 50], 0
	jne .L48595
	cmp dword ptr [rip + html_pending_break], 0
	je .L48595
	mov dword ptr [rip + html_data_40ad130], 1
.L48595:
	cmp byte ptr [rbp - 88], 0
	jne .L48789
	movzx eax, byte ptr [rbp - 52]
	cmp eax, 104
	je .L485b5
	cmp eax, 112
	jne .L485c4
	cmp byte ptr [rbp - 51], 0
	jne .L485c4
	jmp .L48631
.L485b5:
	movzx ecx, byte ptr [rbp - 51]
	mov r13b, 1
	add cl, -49
	cmp cl, 6
	jb .L48634
.L485c4:
	movzx esi, word ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 52]
	mov edx, 1818386804
	xor ecx, edx
	xor esi, 101
	or esi, ecx
	je .L48631
	xor r13d, r13d
	cmp eax, 111
	je .L485e6
	cmp eax, 117
	jne .L48634
.L485e6:
	cmp byte ptr [rbp - 51], 108
	jne .L48634
	cmp byte ptr [rbp - 50], 0
	jne .L48634
	movsxd rax, dword ptr [rip + html_stack_depth]
	test rax, rax
	jle .L48631
	mov rcx, rax
	lea rdx, [rip + html_element_stack]
	shl rcx, 5
	lea rcx, [rcx + rdx - 14]
	jmp .L4861b
.L48613:
	add rcx, -32
	dec eax
	jle .L48631
.L4861b:
	cmp byte ptr [rcx - 2], 108
	jne .L48613
	cmp byte ptr [rcx - 1], 105
	jne .L48613
	cmp byte ptr [rcx], 0
	jne .L48613
	xor r13d, r13d
	jmp .L48634
.L48631:
	mov r13b, 1
.L48634:
	cmp dword ptr [rip + html_pending_break], 0
	je .L48689
	lea rdi, [rip + html_element_stack]
	lea rsi, [rip + data_b05470]
	call html_apply_text_style
	cmp dword ptr [rip + has_html_pending_space], 0
	jne .L48707
	mov rax, qword ptr [rip + html_element_stack]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .L486f1
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + has_html_pending_space], 1
	jmp .L48707
.L48689:
	cmp dword ptr [rip + html_line_width], 0
	sete al
	jmp .L4871d
.L48698:
	cmp byte ptr [rbp - 336], 0
	je .L47a6e
	lea r15, [rip + html_element_stack]
	lea r13, [rip + text_a775e1]
	mov edx, 1
	mov rdi, r15
	mov rsi, r13
	call html_add_text
	lea r12, [rbp - 336]
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	mov rdi, r15
	mov rsi, r12
	mov rdx, rax
	call html_add_text
	mov edx, 1
	mov rdi, r15
	mov rsi, r13
	jmp .L4795d
.L486f1:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.L48707:
	mov al, 1
	mov dword ptr [rip + html_pending_break], 0
	mov dword ptr [rip + html_line_width], 0
.L4871d:
	and r13b, al
	cmp r13b, 1
	jne .L4877f
	mov rax, qword ptr [rip + html_element_stack]
	mov ecx, dword ptr [rax + 196608]
	test rcx, rcx
	je .L4877f
	cmp dword ptr [rip + has_html_pending_space], 0
	jne .L48775
	cmp ecx, 196512
	jb .L4875f
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + has_html_pending_space], 1
	jmp .L48775
.L4875f:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.L48775:
	mov dword ptr [rip + html_line_width], 1
.L4877f:
	mov dword ptr [rip + html_data_40ad130], 0
.L48789:
	cmp dword ptr [rbp - 80], 0
	jne .L47a6e
	movsxd r13, dword ptr [rip + html_stack_depth]
	cmp r13, 383
	jg .L47a6e
	lea eax, [r13 + 1]
	shl r13, 5
	vxorps xmm0, xmm0, xmm0
	mov esi, 12
	lea rdx, [rip + aS]
	lea rcx, [rbp - 52]
	mov dword ptr [rip + html_stack_depth], eax
	lea rax, [rip + html_element_stack]
	lea rdi, [r13 + rax + 16]
	vmovups ymmword ptr [r13 + rax + 16], ymm0
	xor eax, eax
	mov qword ptr [rbp - 80], rdi
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov rax, qword ptr [rip + html_current_style]
	lea rcx, [rip + html_element_stack]
	mov qword ptr [r13 + rcx + 40], rax
	mov eax, dword ptr [rbp - 64]
	mov byte ptr [r13 + rcx + 34], al
	lea r13, [rbp - 52]
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	lea rdi, [rip + aScriptStyleTem]
	mov rsi, r13
	mov qword ptr [rbp - 64], rax
	call qword ptr [rip + strstr_ptr]
	lea r13, [rip + aScriptStyleTem]
	test rax, rax
	jne .L488c9
.L48837:
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aHidden]
	lea rcx, [rbp - 6512]
	call html_get_attribute
	mov ecx, 1
	test eax, eax
	jne .L488db
	lea r13, [rbp - 6512]
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aAriaHidden]
	mov rcx, r13
	call html_get_attribute
	test eax, eax
	je .L48a78
	mov rdi, r13
	lea rsi, [rip + aTrue]
	.byte 0x67,0xe8,0x67,0xb1,0x02,0x00
	xor ecx, ecx
	test eax, eax
	sete cl
	jmp .L488db
.L488a2:
	mov rcx, qword ptr [rbp - 64]
	movzx ecx, byte ptr [rax + rcx]
	test cl, -33
	je .L488d6
.L488af:
	add rax, qword ptr [rbp - 64]
	lea rsi, [rbp - 52]
	mov rdi, rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L48837
.L488c9:
	cmp rax, r13
	je .L488a2
	cmp byte ptr [rax - 1], 32
	je .L488a2
	jmp .L488af
.L488d6:
	mov ecx, 1
.L488db:
	lea r13, [rbp - 3440]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 64], ecx
	mov r8d, 512
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aStyle]
	mov rcx, r13
	vmovups ymmword ptr [rbp - 2960], ymm0
	vmovups ymmword ptr [rbp - 2992], ymm0
	vmovups ymmword ptr [rbp - 3024], ymm0
	vmovups ymmword ptr [rbp - 3056], ymm0
	vmovups ymmword ptr [rbp - 3088], ymm0
	vmovups ymmword ptr [rbp - 3120], ymm0
	vmovups ymmword ptr [rbp - 3152], ymm0
	vmovups ymmword ptr [rbp - 3184], ymm0
	vmovups ymmword ptr [rbp - 3216], ymm0
	vmovups ymmword ptr [rbp - 3248], ymm0
	vmovups ymmword ptr [rbp - 3280], ymm0
	vmovups ymmword ptr [rbp - 3312], ymm0
	vmovups ymmword ptr [rbp - 3344], ymm0
	vmovups ymmword ptr [rbp - 3376], ymm0
	vmovups ymmword ptr [rbp - 3408], ymm0
	vmovups ymmword ptr [rbp - 3440], ymm0
	vzeroupper
	call html_get_attribute
	mov rdi, r13
	lea r13, [rip + sys_strcasestr]
	lea rsi, [rip + aDisplayNone]
	call r13
	mov rdi, qword ptr [rbp - 80]
	test rax, rax
	jne .L48e0f
	lea rdi, [rbp - 3440]
	lea rsi, [rip + aDisplayNone_0]
	call r13
	mov rdi, qword ptr [rbp - 80]
	test rax, rax
	jne .L48e0f
	lea rdi, [rbp - 3440]
	lea rsi, [rip + aVisibilityHidd]
	call r13
	mov rdi, qword ptr [rbp - 80]
	test rax, rax
	jne .L48e0f
	mov rax, qword ptr [rip + html_element_stack]
	cmp dword ptr [rax + 370036], 0
	je .L48e08
	mov eax, dword ptr [rbp - 64]
	test eax, eax
	jne .L48e0b
	lea r13, [rbp - 52]
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	lea rdi, [rip + aNavHeaderFoote]
	mov rsi, r13
	mov qword ptr [rbp - 88], rax
	call qword ptr [rip + strstr_ptr]
	mov r13b, 1
	test rax, rax
	je .L48bb7
	mov dword ptr [rbp - 64], 0
	jmp .L48a64
.L48a39:
	mov rcx, qword ptr [rbp - 88]
	movzx ecx, byte ptr [rax + rcx]
	test cl, -33
	je .L48bc0
.L48a4a:
	add rax, qword ptr [rbp - 88]
	lea rsi, [rbp - 52]
	mov rdi, rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L48bca
.L48a64:
	lea rcx, [rip + aNavHeaderFoote]
	cmp rax, rcx
	je .L48a39
	cmp byte ptr [rax - 1], 32
	je .L48a39
	jmp .L48a4a
.L48a78:
	xor ecx, ecx
	jmp .L488db
.L48a7f:
	cmp eax, r13d
	jl .L48595
.L48a88:
	call html_close_element
	cmp dword ptr [rip + html_stack_depth], r13d
	jge .L48a88
	jmp .L48595
.L48a9b:
	cmp dword ptr [rip + html_line_width], 0
	jne .L48ba4
	mov rax, qword ptr [rip + html_element_stack]
	mov ecx, dword ptr [rax + 196608]
	test rcx, rcx
	je .L48ba4
	cmp dword ptr [rip + has_html_pending_space], 0
	jne .L48b9a
	cmp ecx, 196512
	jae .L48b86
.L48ad7:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
	jmp .L48b9a
.L48af2:
	cmp dword ptr [rip + html_line_width], 0
	jne .L48ba4
	jmp .L48b5f
.L48b01:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.L48b17:
	mov r13, qword ptr [rbp - 72]
	mov qword ptr [rip + html_pending_break], 0
	mov dword ptr [rip + html_line_width], 0
	jmp .L478b1
.L48b35:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.L48b4b:
	mov dword ptr [rip + html_pending_break], 0
	mov dword ptr [rip + html_line_width], 0
.L48b5f:
	mov rax, qword ptr [rip + html_element_stack]
	mov ecx, dword ptr [rax + 196608]
	test rcx, rcx
	je .L48ba4
	cmp dword ptr [rip + has_html_pending_space], 0
	jne .L48b9a
	cmp ecx, 196512
	jb .L48ad7
.L48b86:
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + has_html_pending_space], 1
.L48b9a:
	mov dword ptr [rip + html_line_width], 1
.L48ba4:
	mov r13, qword ptr [rbp - 72]
	mov dword ptr [rip + html_data_40ad130], 0
	jmp .L478b1
.L48bb7:
	mov dword ptr [rbp - 64], 0
	jmp .L48bca
.L48bc0:
	mov dword ptr [rbp - 64], 1
	xor r13d, r13d
.L48bca:
	vxorps xmm0, xmm0, xmm0
	mov r8d, 512
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aClass]
	lea rcx, [rbp - 1392]
	vmovups ymmword ptr [rbp - 912], ymm0
	vmovups ymmword ptr [rbp - 944], ymm0
	vmovups ymmword ptr [rbp - 976], ymm0
	vmovups ymmword ptr [rbp - 1008], ymm0
	vmovups ymmword ptr [rbp - 1040], ymm0
	vmovups ymmword ptr [rbp - 1072], ymm0
	vmovups ymmword ptr [rbp - 1104], ymm0
	vmovups ymmword ptr [rbp - 1136], ymm0
	vmovups ymmword ptr [rbp - 1168], ymm0
	vmovups ymmword ptr [rbp - 1200], ymm0
	vmovups ymmword ptr [rbp - 1232], ymm0
	vmovups ymmword ptr [rbp - 1264], ymm0
	vmovups ymmword ptr [rbp - 1296], ymm0
	vmovups ymmword ptr [rbp - 1328], ymm0
	vmovups ymmword ptr [rbp - 1360], ymm0
	vmovups ymmword ptr [rbp - 1392], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovups ymmword ptr [rbp - 272], ymm0
	vmovups ymmword ptr [rbp - 304], ymm0
	vmovups ymmword ptr [rbp - 336], ymm0
	vzeroupper
	call html_get_attribute
	mov r8d, 128
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aId]
	lea rcx, [rbp - 336]
	call html_get_attribute
	test r13b, r13b
	je .L48d26
	lea r13, [rip + html_pointer_a36040]
	mov qword ptr [rbp - 64], 0
.L48cc3:
	mov rsi, qword ptr [r13]
	lea rax, [rip + sys_strcasestr]
	lea rdi, [rbp - 1392]
	mov qword ptr [rbp - 88], r13
	mov r13, rsi
	call rax
	test rax, rax
	jne .L48d1f
	lea rdi, [rbp - 336]
	mov rsi, r13
	.byte 0x67,0xe8,0xad,0xad,0x02,0x00
	mov r13, qword ptr [rbp - 88]
	test rax, rax
	jne .L48d12
	mov rcx, qword ptr [rbp - 64]
	add r13, 8
	cmp rcx, 22
	lea rcx, [rcx + 1]
	mov qword ptr [rbp - 64], rcx
	jbe .L48cc3
.L48d12:
	xor ecx, ecx
	test rax, rax
	setne cl
	mov dword ptr [rbp - 64], ecx
	jmp .L48d26
.L48d1f:
	mov dword ptr [rbp - 64], 1
.L48d26:
	lea r13, [rbp - 6512]
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aRole]
	mov rcx, r13
	call html_get_attribute
	mov rdi, r13
	lea rsi, [rip + aNavigation]
	.byte 0x67,0xe8,0xa8,0xac,0x02,0x00
	test eax, eax
	je .L48d98
	mov rdi, r13
	lea rsi, [rip + aBanner]
	.byte 0x67,0xe8,0x94,0xac,0x02,0x00
	test eax, eax
	je .L48d98
	mov rdi, r13
	lea rsi, [rip + aContentinfo]
	.byte 0x67,0xe8,0x80,0xac,0x02,0x00
	test eax, eax
	je .L48d98
	mov rdi, r13
	lea rsi, [rip + aComplementary]
	.byte 0x67,0xe8,0x6c,0xac,0x02,0x00
	test eax, eax
	jne .L48d9f
.L48d98:
	mov dword ptr [rbp - 64], 1
.L48d9f:
	mov eax, dword ptr [rip + html_skip_tag]
	lea r13, [rip + sys_strcasestr]
	cmp eax, 2
	je .L48dea
	mov rdi, qword ptr [rbp - 80]
	cmp eax, 1
	jne .L48e08
	mov eax, dword ptr [rbp - 52]
	movzx edx, byte ptr [rbp - 48]
	mov ecx, 1852399981
	xor eax, ecx
	or edx, eax
	je .L48dfe
	lea rdi, [rbp - 6512]
	lea rsi, [rip + aMain_0]
	.byte 0x67,0xe8,0x20,0xac,0x02,0x00
	mov rdi, qword ptr [rbp - 80]
	test eax, eax
	jne .L48e08
	jmp .L48dfe
.L48dea:
	mov rdi, qword ptr [rbp - 80]
	movabs rax, 28548146874577505
	cmp qword ptr [rbp - 52], rax
	jne .L48e08
.L48dfe:
	mov byte ptr [rdi + 13], 1
	inc dword ptr [rip + html_preformatted_depth]
.L48e08:
	mov eax, dword ptr [rbp - 64]
.L48e0b:
	test eax, eax
	je .L48e19
.L48e0f:
	mov byte ptr [rdi + 12], 1
	inc dword ptr [rip + html_hidden_depth]
.L48e19:
	movzx eax, byte ptr [rbp - 52]
	cmp eax, 104
	jne .L48e4e
	movzx ecx, byte ptr [rbp - 51]
	lea edx, [rcx - 49]
	cmp dl, 5
	ja .L48e4e
	cmp byte ptr [rbp - 50], 0
	jne .L48e4e
	mov edx, ecx
	add ecx, -48
	mov esi, 3
	mov byte ptr [rdi + 14], 1
	cmp dl, 51
	cmovae ecx, esi
	mov dword ptr [rip + html_int_40ad148], ecx
.L48e4e:
	mov rcx, qword ptr [rbp - 52]
	mov r8, qword ptr [rbp - 49]
	movabs rdx, 8031450216528833634
	movabs rsi, 28556994708335459
	xor rcx, rdx
	xor r8, rsi
	or r8, rcx
	je .L48ed8
	mov rcx, qword ptr [rbp - 52]
	mov r8, qword ptr [rbp - 49]
	movabs rdx, 7598822034862729574
	movabs rsi, 31084746153943395
	xor rcx, rdx
	xor r8, rsi
	or r8, rcx
	je .L48ed8
	cmp dword ptr [rbp - 52], 6648432
	je .L48eeb
.L48ea5:
	cmp eax, 98
	jne .L48efa
.L48eaa:
	cmp byte ptr [rbp - 51], 0
	je .L48f68
	mov ecx, dword ptr [rbp - 52]
	mov r8d, dword ptr [rbp - 49]
	mov edx, 1869771891
	mov esi, 6778479
	xor ecx, edx
	xor r8d, esi
	or r8d, ecx
	jne .L48f6f
	jmp .L48f68
.L48ed8:
	mov byte ptr [rdi + 15], 1
	inc dword ptr [rip + html_list_depths]
	cmp dword ptr [rbp - 52], 6648432
	jne .L48ea5
.L48eeb:
	mov byte ptr [rdi + 16], 1
	inc dword ptr [rip + html_data_40ad150]
	cmp eax, 98
	je .L48eaa
.L48efa:
	mov ecx, dword ptr [rbp - 52]
	mov r8d, dword ptr [rbp - 49]
	mov edx, 1869771891
	mov esi, 6778479
	xor ecx, edx
	xor r8d, esi
	or r8d, ecx
	je .L48f35
	lea ecx, [rax - 100]
	cmp ecx, 16
	ja .L48f6f
	lea rdx, [rip + jpt_48F2B]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	cmp byte ptr [rbp - 51], 116
	je .L48f62
	jmp .L48f6f
.L48f35:
	mov byte ptr [rip + html_data_40ad11e], 1
	cmp eax, 101
	je .L48f4e
	cmp eax, 105
	jne .L48f6f
	cmp byte ptr [rbp - 51], 0
	jne .L48f6f
	jmp .L48f93
.L48f4e:
	cmp byte ptr [rbp - 51], 109
	jne .L48f6f
	cmp byte ptr [rbp - 50], 0
	je .L48f93
	jmp .L48f6f
	cmp byte ptr [rbp - 51], 104
	jne .L48f6f
.L48f62:
	cmp byte ptr [rbp - 50], 0
	jne .L48f6f
.L48f68:
	mov byte ptr [rip + html_data_40ad11e], 1
.L48f6f:
	mov ecx, dword ptr [rbp - 52]
	movzx esi, byte ptr [rbp - 48]
	mov edx, 1702127971
	xor ecx, edx
	or esi, ecx
	je .L48f93
	cmp dword ptr [rbp - 52], 7496054
	je .L48f93
	cmp dword ptr [rbp - 52], 7235172
	jne .L48f9a
.L48f93:
	mov byte ptr [rip + html_data_40ad11f], 1
.L48f9a:
	cmp eax, 108
	je .L48fd1
	cmp eax, 111
	je .L48fad
	cmp eax, 117
	jne .L49075
.L48fad:
	cmp byte ptr [rbp - 51], 108
	jne .L49075
	cmp byte ptr [rbp - 50], 0
	jne .L49075
	cmp eax, 111
	sete al
	inc al
	mov byte ptr [rdi + 17], al
	jmp .L49075
.L48fd1:
	cmp byte ptr [rbp - 51], 105
	jne .L49075
	cmp byte ptr [rbp - 50], 0
	jne .L49075
	cmp dword ptr [rip + html_hidden_depth], 0
	jne .L49075
	cmp dword ptr [rip + html_skip_tag], 0
	je .L49004
	cmp dword ptr [rip + html_preformatted_depth], 0
	je .L49075
.L49004:
	mov eax, dword ptr [rip + html_stack_depth]
	cmp eax, 2
	jl .L49065
	add eax, -2
	lea rdx, [rip + html_element_stack]
	lea rcx, [rax + 1]
	shl rax, 5
	lea rax, [rax + rdx + 36]
.L49026:
	movzx edx, byte ptr [rax - 3]
	test edx, edx
	jne .L49039
	add rax, -32
	dec rcx
	jg .L49026
	jmp .L49065
.L49039:
	cmp edx, 2
	jne .L49065
	mov ecx, dword ptr [rax]
	mov esi, 16
	lea rdi, [rip + html_list_marker_text]
	lea rdx, [rip + aD_1]
	inc ecx
	mov word ptr [rax], cx
	movsx ecx, cx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	jmp .L49075
.L49065:
	mov byte ptr [rip + html_byte_40ad156], 0
	mov word ptr [rip + html_list_marker_text], 8237
.L49075:
	cmp byte ptr [rbp - 3440], 0
	je .L490ec
	lea rdi, [rbp - 3440]
.L49085:
	lea rsi, [rip + aColor]
	call r13
	test rax, rax
	je .L490ec
	lea rcx, [rbp - 3440]
	cmp rax, rcx
	je .L490ba
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 59
	ja .L490d1
	movabs rdx, 576460773778259968
	bt rdx, rcx
	jae .L490d1
.L490ba:
	lea rdi, [rax + 6]
.L490be:
	movzx ecx, byte ptr [rdi - 1]
	cmp ecx, 32
	jne .L490cc
	inc rdi
	jmp .L490be
.L490cc:
	cmp ecx, 58
	je .L490da
.L490d1:
	add rax, 5
	mov rdi, rax
	jmp .L49085
.L490da:
	call css_parse_color
	test eax, eax
	je .L490ec
	lea r13, [rbp - 6512]
	jmp .L49130
.L490ec:
	mov eax, dword ptr [rbp - 52]
	movzx edx, byte ptr [rbp - 48]
	mov ecx, 1953394534
	lea r13, [rbp - 6512]
	xor eax, ecx
	or edx, eax
	jne .L49136
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aColor]
	mov rcx, r13
	call html_get_attribute
	test eax, eax
	je .L49136
	mov rdi, r13
	call css_parse_color
	test eax, eax
	je .L49136
.L49130:
	mov dword ptr [rip + html_data_40ad120], eax
.L49136:
	cmp byte ptr [rbp - 52], 97
	jne .L47a6e
	cmp byte ptr [rbp - 51], 0
	jne .L47a6e
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aHref]
	mov rcx, r13
	call html_get_attribute
	test eax, eax
	je .L47a6e
	mov rdi, qword ptr [rip + html_current_text]
	mov rsi, r13
	lea rdx, [rbp - 4464]
	call resolve_link_url
	test eax, eax
	jne .L47a6e
	mov r12, qword ptr [rip + html_element_stack]
	mov eax, dword ptr [rip + html_hidden_depth]
	cmp dword ptr [r12 + 368456], 1999
	jg .L49272
	test eax, eax
	jne .L47a6e
	mov r13d, dword ptr [rip + html_skip_tag]
	mov r15d, dword ptr [rip + html_preformatted_depth]
	test r13d, r13d
	setne cl
	test r15d, r15d
	sete dl
	xor eax, eax
	test cl, dl
	jne .L49287
	lea rdi, [rbp - 4464]
	call qword ptr [rip + strlen_ptr]
	mov ecx, dword ptr [r12 + 360452]
	mov rsi, rax
	lea rdx, [rax + rcx + 1]
	mov eax, r15d
	cmp rdx, 163840
	ja .L49287
	mov r15, rsi
	lea rdi, [r12 + rcx + 196612]
	lea rsi, [rbp - 4464]
	inc r15
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [r12 + 360452]
	add r15d, eax
	mov dword ptr [r12 + 360452], r15d
	cmp eax, -1
	je .L4926c
	movsxd rcx, dword ptr [r12 + 368456]
	mov r13, qword ptr [rbp - 72]
	mov dword ptr [r12 + 4*rcx + 360456], eax
	mov eax, dword ptr [r12 + 368456]
	lea ecx, [rax + 1]
	mov dword ptr [r12 + 368456], ecx
	mov word ptr [rip + html_current_style], ax
	jmp .L478b1
.L4926c:
	mov eax, dword ptr [rip + html_hidden_depth]
.L49272:
	test eax, eax
	jne .L47a6e
	mov r13d, dword ptr [rip + html_skip_tag]
	mov eax, dword ptr [rip + html_preformatted_depth]
.L49287:
	test r13d, r13d
	je .L49294
	test eax, eax
	je .L47a6e
.L49294:
	mov dword ptr [r12 + 370032], 1
	jmp .L47a6e
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L492b0:
	vzeroupper
	call html_close_element
.L492b8:
	cmp dword ptr [rip + html_stack_depth], 0
	jne .L492b0
	cmp dword ptr [rip + html_pending_break], 0
	lea rbx, [rip + web_page_output]
	je .L49346
	lea rdi, [rip + html_element_stack]
	lea rsi, [rip + data_b05470]
	vzeroupper
	call html_apply_text_style
	cmp dword ptr [rip + has_html_pending_space], 0
	jne .L49332
	mov rax, qword ptr [rip + html_element_stack]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .L4931c
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + has_html_pending_space], 1
	jmp .L49332
.L4931c:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.L49332:
	mov dword ptr [rip + html_pending_break], 0
	mov dword ptr [rip + html_line_width], 0
.L49346:
	mov dword ptr [rip + html_data_40ad130], 0
.L49350:
	mov eax, dword ptr [rip + web_page_text_length]
	test eax, eax
	je .L4937b
	mov ecx, eax
	dec ecx
	je .L4937b
	cmp byte ptr [rcx + rbx], 10
	jne .L4937b
	add eax, -2
	cmp byte ptr [rax + rbx], 10
	jne .L4937b
	mov dword ptr [rip + web_page_text_length], ecx
	mov byte ptr [rcx + rbx], 0
	jmp .L49350
.L4937b:
	add rsp, 6472
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size layout_html_page, . - layout_html_page
.endif

// Checks whether a buffer is valid UTF-8.
.ifndef FROM_C_is_valid_utf8
	.section .text.is_valid_utf8,"ax",@progbits
	.globl is_valid_utf8
	.type is_valid_utf8,@function
is_valid_utf8:
	mov eax, 1
	test rsi, rsi
	je .L4bf6d
	xor ecx, ecx
.L4bed0:
	movzx r8d, byte ptr [rdi + rcx]
	mov edx, 0
	test r8b, r8b
	jns .L4bf30
	mov edx, r8d
	and edx, -32
	cmp edx, 192
	jne .L4befa
	mov edx, 1
	cmp r8b, -62
	jae .L4bf30
	jmp .L4bf6b
.L4befa:
	mov r9d, r8d
	mov edx, 2
	and r9d, -16
	cmp r9d, 224
	je .L4bf30
	and r8d, -8
	mov edx, 3
	cmp r8d, 240
	jne .L4bf6b
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4bf30:
	inc rcx
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4bf40:
	add edx, -1
	jae .L4bf60
	cmp rcx, rsi
	jae .L4bf60
	cmp byte ptr [rdi + rcx], -64
	lea rcx, [rcx + 1]
	jl .L4bf40
	jmp .L4bf6b
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4bf60:
	cmp rcx, rsi
	jb .L4bed0
	jmp .L4bf6d
.L4bf6b:
	xor eax, eax
.L4bf6d:
	ret
	int3
	int3
	.size is_valid_utf8, . - is_valid_utf8
.endif

// Adds text to the page, collapsing white space.
.ifndef FROM_C_html_add_text
	.section .text.html_add_text,"ax",@progbits
	.globl html_add_text
	.type html_add_text,@function
html_add_text:
	cmp dword ptr [rdi + 12340], 0
	je .L4bf7a
	ret
.L4bf7a:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	cmp dword ptr [rdi + 12344], 0
	mov rbx, rdx
	mov r12, rsi
	mov r15, rdi
	je .L4bfab
	cmp dword ptr [r15 + 12348], 0
	je .L4c5e0
.L4bfab:
	cmp dword ptr [r15 + 12336], 0
	setne al
	test rbx, rbx
	sete cl
	or cl, al
	jne .L4c5e0
	movabs rdx, 4294980096
	xor r14d, r14d
	mov qword ptr [rbp - 56], r12
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4bfe0:
	movzx r13d, byte ptr [r12 + r14]
	cmp r13, 32
	ja .L4c0ce
	bt rdx, r13
	jae .L4c040
	cmp dword ptr [r15 + 12360], 0
	je .L4c0b0
	and r13b, 46
	cmp r13b, 12
	je .L4c330
	cmp dword ptr [r15 + 12324], 0
	je .L4c135
	cmp dword ptr [r15 + 12336], 0
	jne .L4c330
	jmp .L4c2a9
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4c040:
	cmp r13, 10
	jne .L4c0ce
	cmp dword ptr [r15 + 12360], 0
	je .L4c0b0
	cmp dword ptr [r15 + 12324], 0
	je .L4c320
	mov rdi, r15
	lea rsi, [rip + data_b05470]
	call html_apply_text_style
	cmp dword ptr [r15 + 12336], 0
	jne .L4c300
	mov rax, qword ptr [r15]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .L4c2ea
	mov dword ptr [rax + 370032], 1
	mov dword ptr [r15 + 12336], 1
	jmp .L4c300
	nop
.L4c0b0:
	cmp dword ptr [r15 + 12324], 0
	je .L4c330
	mov dword ptr [r15 + 12328], 1
	jmp .L4c330
.L4c0ce:
	cmp r13b, 32
	setb al
	cmp r13d, 127
	sete cl
	or cl, al
	jne .L4c330
	cmp r13d, 194
	jne .L4c14e
	lea rax, [r14 + 1]
	cmp rax, rbx
	jae .L4c376
	movzx ecx, byte ptr [r12 + rax]
	cmp ecx, 173
	je .L4c333
	cmp ecx, 160
	jne .L4c376
	cmp dword ptr [r15 + 12324], 0
	je .L4c333
	mov dword ptr [r15 + 12328], 1
	jmp .L4c333
.L4c135:
	movsxd rax, dword ptr [r15 + 12352]
	test rax, rax
	je .L4c193
	lea rcx, [rip + html_pointer_a36020]
	mov r12, qword ptr [rcx + 8*rax]
	jmp .L4c1aa
.L4c14e:
	cmp r13b, -16
	jb .L4c1fe
	inc r14
	cmp rbx, r14
	mov rax, r14
	cmova rax, rbx
	dec rax
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4c170:
	cmp r14, rbx
	jae .L4c333
	cmp byte ptr [r12 + r14], -64
	lea rcx, [r14 + 1]
	mov r14, rcx
	jl .L4c170
	add rcx, -2
	mov rax, rcx
	jmp .L4c333
.L4c193:
	lea r12, [r15 + 12364]
	lea rax, [rip + html_text_aa33b4]
	cmp byte ptr [r12], 0
	cmove r12, rax
.L4c1aa:
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	cmp dword ptr [r15 + 12336], 0
	movabs rdx, 4294980096
	jne .L4c279
	mov rcx, qword ptr [r15]
	mov r13, rax
	mov edi, dword ptr [rcx + 196608]
	lea rax, [rax + rdi - 196513]
	cmp rax, -196610
	ja .L4c248
	mov dword ptr [rcx + 370032], 1
	mov dword ptr [r15 + 12336], 1
	jmp .L4c279
.L4c1fe:
	cmp r13d, 239
	je .L4c347
	cmp r13d, 226
	jne .L4c376
	lea rax, [r14 + 2]
	cmp rax, rbx
	jae .L4c376
	xor ecx, ecx
	cmp cl, byte ptr [r12 + r14 + 1]
	jno .L4c376
	movzx ecx, byte ptr [r12 + rax]
	add cl, 117
	cmp cl, 5
	jb .L4c333
	jmp .L4c376
.L4c248:
	mov rsi, r12
	add rdi, rcx
	mov rdx, r13
	mov r12, rcx
	call qword ptr [rip + memcpy_ptr]
	add r13d, dword ptr [r12 + 196608]
	movabs rdx, 4294980096
	mov dword ptr [r12 + 196608], r13d
	mov byte ptr [r12 + r13], 0
.L4c279:
	mov r12, qword ptr [rbp - 56]
	mov byte ptr [r15 + 12364], 0
	mov qword ptr [r15 + 12324], 1
	mov dword ptr [r15 + 12332], 0
	cmp dword ptr [r15 + 12336], 0
	jne .L4c330
.L4c2a9:
	mov rax, qword ptr [r15]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .L4c2d2
.L4c2bb:
	mov dword ptr [rax + 370032], 1
	mov dword ptr [r15 + 12336], 1
	jmp .L4c330
.L4c2d2:
	mov byte ptr [rax + rcx], 32
.L4c2d6:
	mov ecx, dword ptr [rax + 196608]
	inc ecx
.L4c2de:
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
	jmp .L4c330
.L4c2ea:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.L4c300:
	movabs rdx, 4294980096
	mov dword ptr [r15 + 12324], 0
	mov dword ptr [r15 + 12332], 0
.L4c320:
	mov dword ptr [r15 + 12328], 0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L4c330:
	mov rax, r14
.L4c333:
	inc rax
	mov r14, rax
	cmp rax, rbx
	jb .L4bfe0
	jmp .L4c5e0
.L4c347:
	lea rax, [r14 + 2]
	cmp rax, rbx
	jae .L4c376
	movzx ecx, byte ptr [r12 + r14 + 1]
	cmp ecx, 187
	je .L4c36f
	cmp ecx, 184
	jne .L4c376
	cmp byte ptr [r12 + rax], -112
	jl .L4c333
	jmp .L4c376
.L4c36f:
	cmp byte ptr [r12 + rax], -65
	je .L4c333
.L4c376:
	cmp dword ptr [r15 + 12324], 0
	je .L4c3e9
	cmp dword ptr [r15 + 12328], 0
	je .L4c547
	mov rax, qword ptr [r15 + 12316]
	mov ecx, 65535
	cmp word ptr [r15 + 12308], ax
	mov rdx, rax
	cmove ecx, eax
	shr rdx, 32
	mov word ptr [rbp - 48], cx
	xor ecx, ecx
	cmp dword ptr [r15 + 12312], edx
	cmovne edx, ecx
	mov dword ptr [rbp - 44], edx
	test eax, 16711680
	je .L4c3d1
	cmp byte ptr [r15 + 12310], 0
	setne cl
.L4c3d1:
	shr rax, 24
	mov byte ptr [rbp - 46], cl
	test al, al
	je .L4c405
	cmp byte ptr [r15 + 12311], 0
	setne al
	jmp .L4c407
.L4c3e9:
	movsxd rax, dword ptr [r15 + 12352]
	test rax, rax
	je .L4c454
	lea rcx, [rip + html_pointer_a36020]
	mov r12, qword ptr [rcx + 8*rax]
	jmp .L4c48d
.L4c405:
	xor eax, eax
.L4c407:
	mov rdi, r15
	lea rsi, [rbp - 48]
	mov byte ptr [rbp - 45], al
	call html_apply_text_style
	cmp dword ptr [r15 + 12336], 0
	jne .L4c4eb
	mov rax, qword ptr [r15]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .L4c4d5
	mov dword ptr [rax + 370032], 1
	mov dword ptr [r15 + 12336], 1
	jmp .L4c4eb
.L4c454:
	lea r12, [r15 + 12364]
	cmp byte ptr [r12], 0
	jne .L4c48d
	cmp dword ptr [r15 + 12360], 0
	lea r12, [rip + html_text_aa33b4]
	jne .L4c48d
	cmp dword ptr [r15 + 12356], 0
	lea r12, [rip + html_text_a87d83]
	lea rax, [rip + byte_a816a4]
	cmove r12, rax
.L4c48d:
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	cmp dword ptr [r15 + 12336], 0
	jne .L4c525
	mov rdx, qword ptr [r15]
	mov edi, dword ptr [rdx + 196608]
	lea rcx, [rax + rdi - 196513]
	cmp rcx, -196610
	ja .L4c4f8
	mov dword ptr [rdx + 370032], 1
	mov dword ptr [r15 + 12336], 1
	jmp .L4c525
.L4c4d5:
	mov byte ptr [rax + rcx], 32
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.L4c4eb:
	mov dword ptr [r15 + 12328], 0
	jmp .L4c547
.L4c4f8:
	mov rsi, r12
	add rdi, rdx
	mov qword ptr [rbp - 64], rdx
	mov rdx, rax
	mov r12, rax
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rbp - 64]
	add r12d, dword ptr [rax + 196608]
	mov dword ptr [rax + 196608], r12d
	mov byte ptr [rax + r12], 0
.L4c525:
	mov r12, qword ptr [rbp - 56]
	mov byte ptr [r15 + 12364], 0
	mov qword ptr [r15 + 12324], 1
	mov dword ptr [r15 + 12332], 0
.L4c547:
	mov rdi, r15
	lea rsi, [r15 + 12308]
	call html_apply_text_style
	mov rax, qword ptr [r15]
	mov ecx, dword ptr [r15 + 12336]
	cmp r13d, 123
	jne .L4c5a4
	movabs rdx, 4294980096
	test ecx, ecx
	jne .L4c330
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196510
	jae .L4c2bb
	mov byte ptr [rax + rcx + 2], 125
	mov word ptr [rax + rcx], 31611
	mov ecx, dword ptr [rax + 196608]
	add ecx, 3
	jmp .L4c2de
.L4c5a4:
	movabs rdx, 4294980096
	test ecx, ecx
	jne .L4c330
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jae .L4c2bb
	movzx edx, byte ptr [r12 + r14]
	mov byte ptr [rax + rcx], dl
	movabs rdx, 4294980096
	jmp .L4c2d6
.L4c5e0:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size html_add_text, . - html_add_text
.endif

// Decodes HTML character references.
.ifndef FROM_C_html_decode_entities
	.section .text.html_decode_entities,"ax",@progbits
	.globl html_decode_entities
	.type html_decode_entities,@function
html_decode_entities:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r15, rdx
	mov qword ptr [rbp - 88], rdx
	test rsi, rsi
	je .L4cf55
	mov r15, qword ptr [rbp - 88]
	mov r12, rsi
	mov r13, rdi
	xor ecx, ecx
	mov r10d, 4294967295
	lea r11, [rbp - 44]
	movabs rbx, 1729382536083144704
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4cc10:
	movzx eax, byte ptr [r13 + rcx]
	lea r14, [rcx + 1]
	cmp al, 38
	jne .L4cd40
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 96], r14
	cmp r14, r12
	jae .L4ce40
	mov rcx, qword ptr [rbp - 64]
	mov eax, 2
	lea rsi, [r13 + rcx]
	lea r14, [rcx + 1]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4cc50:
	movzx ecx, byte ptr [r13 + r14]
	cmp rcx, 60
	ja .L4cc62
	bt rbx, rcx
	jb .L4cc80
.L4cc62:
	inc r14
	cmp r14, r12
	jae .L4cc74
	cmp rax, 12
	lea rax, [rax + 1]
	jb .L4cc50
.L4cc74:
	cmp r14, r12
	jae .L4ce40
	nop dword ptr [rax]
.L4cc80:
	cmp byte ptr [r13 + r14], 59
	jne .L4ce40
	mov rdx, qword ptr [rbp - 64]
	lea rax, [rdx + 1]
	cmp byte ptr [r13 + rax], 35
	jne .L4cd48
	movzx ecx, byte ptr [r13 + rdx + 2]
	xor eax, eax
	and cl, -33
	cmp cl, 88
	sete al
	lea rdx, [rdx + rax + 2]
	cmp rdx, r14
	jae .L4ce40
	cmp cl, 88
	mov esi, 10
	mov eax, 16
	cmove esi, eax
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4cce0:
	movsx r8d, byte ptr [r13 + rdx]
	lea edi, [r8 - 48]
	cmp edi, 10
	jb .L4cd05
	or r8d, 32
	lea edi, [r8 - 97]
	add r8d, -87
	cmp edi, 6
	cmovae r8d, r10d
	mov edi, r8d
.L4cd05:
	cmp cl, 88
	sete r8b
	cmp edi, 10
	setl r9b
	test edi, edi
	js .L4ce40
	or r8b, r9b
	je .L4ce40
	imul eax, esi
	inc rdx
	add eax, edi
	cmp rdx, r14
	jb .L4cce0
	jmp .L4cdfc
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4cd40:
	mov byte ptr [r15], al
	jmp .L4ce48
.L4cd48:
	mov rbx, rdx
	not rbx
	lea rax, [r14 + rbx - 1]
	cmp rax, 7
	ja .L4cdd4
	add rbx, r14
	inc rsi
	lea rdi, [rbp - 105]
	mov qword ptr [rbp - 56], r15
	mov qword ptr [rbp - 72], r13
	mov qword ptr [rbp - 80], r12
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	xor r12d, r12d
	mov r13d, 252
	mov byte ptr [rbp + rbx - 105], 0
	jmp .L4cd9b
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4cd90:
	inc r15d
	mov r12d, r15d
	cmp r12d, r13d
	jg .L4cdd0
.L4cd9b:
	lea r15d, [r13 + r12]
	lea rcx, [rip + aAelig]
	lea rdi, [rbp - 105]
	shr r15d
	lea rax, [r15 + 2*r15]
	lea rbx, [rcx + 4*rax]
	mov rsi, rbx
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .L4cdd8
	jns .L4cd90
	dec r15d
	mov r13d, r15d
	cmp r12d, r13d
	jle .L4cd9b
.L4cdd0:
	xor eax, eax
	jmp .L4cddc
.L4cdd4:
	xor eax, eax
	jmp .L4cdf2
.L4cdd8:
	movzx eax, word ptr [rbx + 10]
.L4cddc:
	mov r12, qword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 72]
	mov r15, qword ptr [rbp - 56]
	mov r10d, 4294967295
	lea r11, [rbp - 44]
.L4cdf2:
	movabs rbx, 1729382536083144704
.L4cdfc:
	mov ecx, eax
	and ecx, -32
	cmp ecx, 128
	jne .L4ce1a
	mov eax, eax
	lea rcx, [rip + html_data_b05170]
	movzx eax, word ptr [rcx + 2*rax - 256]
.L4ce1a:
	lea ecx, [rax - 1114112]
	mov edx, eax
	cmp ecx, 4293853185
	setae cl
	and edx, 2095104
	cmp edx, 55296
	setne dl
	test cl, dl
	jne .L4ce5c
	.byte 0x66,0x90
.L4ce40:
	mov r14, qword ptr [rbp - 96]
	mov byte ptr [r15], 38
.L4ce48:
	inc r15
.L4ce4b:
	mov rcx, r14
	cmp r14, r12
	jb .L4cc10
	jmp .L4cf55
.L4ce5c:
	cmp eax, 127
	ja .L4ce71
	mov rdx, qword ptr [rbp - 64]
	mov byte ptr [rbp - 44], al
	lea rbx, [rbp - 43]
	jmp .L4cef5
.L4ce71:
	mov rdx, qword ptr [rbp - 64]
	cmp eax, 2047
	ja .L4ce94
	mov ecx, eax
	and al, 63
	lea rbx, [rbp - 42]
	shr ecx, 6
	or al, -128
	or cl, -64
	mov byte ptr [rbp - 44], cl
	mov byte ptr [rbp - 43], al
	jmp .L4cef5
.L4ce94:
	cmp eax, 65535
	ja .L4cec1
	mov ecx, eax
	lea rbx, [rbp - 41]
	shr ecx, 12
	or cl, -32
	mov byte ptr [rbp - 44], cl
	mov ecx, eax
	and al, 63
	shr ecx, 6
	or al, -128
	and cl, 63
	or cl, -128
	mov byte ptr [rbp - 43], cl
	mov byte ptr [rbp - 42], al
	jmp .L4cef5
.L4cec1:
	vmovd xmm0, eax
	lea rbx, [rbp - 40]
	vpbroadcastd xmm0, xmm0
	vpsrlvd xmm0, xmm0, xmmword ptr [rip + html_block_ab5d60]
	vpshufb xmm0, xmm0, xmmword ptr [rip + block_ab7310]
	vpand xmm0, xmm0, xmmword ptr [rip + html_block_ab8fa0]
	vpor xmm0, xmm0, xmmword ptr [rip + html_block_ab5b50]
	vmovd dword ptr [rbp - 44], xmm0
.L4cef5:
	inc r14
	sub rbx, r11
	mov rax, r14
	sub rax, rdx
	cmp rbx, rax
	jbe .L4cf20
	mov r14, qword ptr [rbp - 96]
	mov byte ptr [r15], 38
	inc r15
	movabs rbx, 1729382536083144704
	jmp .L4ce4b
.L4cf20:
	mov rdi, r15
	mov rsi, r11
	mov rdx, rbx
	mov qword ptr [rbp - 56], r15
	mov r15, r11
	call qword ptr [rip + memcpy_ptr]
	mov r11, r15
	mov r15, qword ptr [rbp - 56]
	mov r10d, 4294967295
	add r15, rbx
	movabs rbx, 1729382536083144704
	jmp .L4ce4b
.L4cf55:
	sub r15, qword ptr [rbp - 88]
	mov rax, r15
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size html_decode_entities, . - html_decode_entities
.endif

// Pops the top open element and restores the style from before it.
.ifndef FROM_C_html_close_element
	.section .text.html_close_element,"ax",@progbits
	.globl html_close_element
	.type html_close_element,@function
html_close_element:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movsxd r13, dword ptr [rip + html_stack_depth]
	lea r12, [rip + html_element_stack]
	lea r15, [r13 - 1]
	mov rax, r15
	mov dword ptr [rip + html_stack_depth], r15d
	shl rax, 5
	movzx ecx, byte ptr [rax + r12 + 28]
	lea rbx, [rax + r12 + 16]
	sub dword ptr [rip + html_hidden_depth], ecx
	movzx ecx, byte ptr [rax + r12 + 29]
	sub dword ptr [rip + html_preformatted_depth], ecx
	movzx ecx, word ptr [rax + r12 + 31]
	vmovq xmm1, qword ptr [rip + html_list_depths]
	vmovd xmm0, ecx
	vpmovzxbd xmm0, xmm0
	vpsubd xmm0, xmm1, xmm0
	vmovq qword ptr [rip + html_list_depths], xmm0
	movzx eax, byte ptr [rax + r12 + 30]
	test al, al
	je .L4cff2
	mov dword ptr [rip + html_int_40ad148], 0
.L4cff2:
	mov rcx, qword ptr [rbx + 24]
	mov qword ptr [rip + html_current_style], rcx
	movzx ecx, byte ptr [rbx]
	cmp cl, 108
	jne .L4d018
	cmp byte ptr [rbx + 1], 105
	jne .L4d018
	cmp byte ptr [rbx + 2], 0
	jne .L4d018
	mov byte ptr [rip + html_list_marker_text], 0
.L4d018:
	cmp byte ptr [rbx + 18], 0
	je .L4d19d
	mov r14b, 1
	test al, al
	je .L4d089
.L4d029:
	cmp dword ptr [rip + html_pending_break], 0
	je .L4d0f9
	lea rdi, [rip + html_element_stack]
	lea rsi, [rip + data_b05470]
	call html_apply_text_style
	cmp dword ptr [rip + has_html_pending_space], 0
	jne .L4d11b
	mov rax, qword ptr [rip + html_element_stack]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .L4d105
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + has_html_pending_space], 1
	jmp .L4d11b
.L4d089:
	cmp cl, 112
	jne .L4d094
	cmp byte ptr [rbx + 1], 0
	je .L4d029
.L4d094:
	lea rsi, [rip + aTable]
	mov rdi, rbx
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .L4d029
	cmp byte ptr [rbx + 17], 0
	je .L4d0f1
	cmp r13d, 2
	jl .L4d029
	mov eax, r15d
	shl rax, 5
	lea rax, [rax + r12 - 14]
	jmp .L4d0e0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4d0d0:
	dec r15d
	add rax, -32
	test r15d, r15d
	jle .L4d029
.L4d0e0:
	cmp byte ptr [rax - 2], 108
	jne .L4d0d0
	cmp byte ptr [rax - 1], 105
	jne .L4d0d0
	cmp byte ptr [rax], 0
	jne .L4d0d0
.L4d0f1:
	xor r14d, r14d
	jmp .L4d029
.L4d0f9:
	cmp dword ptr [rip + html_line_width], 0
	sete al
	jmp .L4d131
.L4d105:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.L4d11b:
	mov al, 1
	mov dword ptr [rip + html_pending_break], 0
	mov dword ptr [rip + html_line_width], 0
.L4d131:
	and r14b, al
	cmp r14b, 1
	jne .L4d193
	mov rax, qword ptr [rip + html_element_stack]
	mov ecx, dword ptr [rax + 196608]
	test rcx, rcx
	je .L4d193
	cmp dword ptr [rip + has_html_pending_space], 0
	jne .L4d189
	cmp ecx, 196512
	jb .L4d173
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + has_html_pending_space], 1
	jmp .L4d189
.L4d173:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.L4d189:
	mov dword ptr [rip + html_line_width], 1
.L4d193:
	mov dword ptr [rip + html_data_40ad130], 0
.L4d19d:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size html_close_element, . - html_close_element
.endif

// Finds an attribute in a tag and copies its decoded value.
.ifndef FROM_C_html_get_attribute
	.section .text.html_get_attribute,"ax",@progbits
	.globl html_get_attribute
	.type html_get_attribute,@function
html_get_attribute:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r13, rdi
	mov rdi, rdx
	mov r14, r8
	mov rbx, rcx
	mov r12, rsi
	mov qword ptr [rbp - 88], rdx
	call qword ptr [rip + strlen_ptr]
	test r12, r12
	je .L4d3fd
	mov qword ptr [rbp - 48], r14
	mov qword ptr [rbp - 56], rbx
	mov r8, rax
	lea r9, [r13 + 2]
	xor r14d, r14d
	movabs r10, 2305983750997026304
	lea r11, [rip + byte_a816a4]
	movabs r15, 4294977024
	movabs rbx, 140741783332352
	mov qword ptr [rbp - 80], rax
	.byte 0x66,0x90
.L4d220:
	mov rdi, r14
	inc r14
	cmp r12, r14
	cmova r14, r12
	nop dword ptr [rax]
.L4d230:
	movzx eax, byte ptr [r13 + rdi]
	cmp rax, 47
	ja .L4d257
	bt rbx, rax
	jae .L4d257
	inc rdi
	cmp rdi, r12
	jb .L4d230
.L4d24a:
	inc r14
.L4d24d:
	cmp r14, r12
	jb .L4d220
	jmp .L4d3fd
.L4d257:
	mov rax, rdi
	cmp rdi, r12
	jae .L4d28e
	mov rax, rdi
	jmp .L4d27c
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4d270:
	inc rax
	cmp r12, rax
	je .L4d369
.L4d27c:
	movzx ecx, byte ptr [r13 + rax]
	cmp rcx, 61
	ja .L4d270
	bt r10, rcx
	jae .L4d270
.L4d28e:
	cmp rax, r12
	jae .L4d2c5
	lea rcx, [rax + 2]
	lea rdx, [r9 + rax]
	mov r14, rax
	.byte 0x66,0x90
.L4d2a0:
	movzx esi, byte ptr [r13 + r14]
	cmp rsi, 61
	ja .L4d2c8
	bt r15, rsi
	jae .L4d323
	inc r14
	inc rcx
	inc rdx
	cmp r12, r14
	jne .L4d2a0
	mov r14, r12
	jmp .L4d2c8
.L4d2c5:
	mov r14, rax
.L4d2c8:
	cmp rax, rdi
	je .L4d24a
	mov rdx, r11
	xor esi, esi
.L4d2d6:
	mov rcx, r8
	sub rcx, rax
	add rcx, rdi
	jne .L4d24d
	mov qword ptr [rbp - 64], rsi
	mov rsi, qword ptr [rbp - 88]
	mov qword ptr [rbp - 72], rdx
	add rdi, r13
	mov rdx, r8
	call qword ptr [rip + strncasecmp_ptr]
	mov r8, qword ptr [rbp - 80]
	lea r11, [rip + byte_a816a4]
	movabs r10, 2305983750997026304
	lea r9, [r13 + 2]
	test eax, eax
	jne .L4d24d
	jmp .L4d40e
.L4d323:
	cmp rsi, 61
	jne .L4d2c8
	inc r14
	mov rsi, r14
	cmp r14, r12
	jae .L4d3bc
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4d340:
	movzx esi, byte ptr [r13 + rcx - 1]
	cmp rsi, 39
	ja .L4d3b6
	bt r15, rsi
	jae .L4d374
	inc rdx
	cmp rcx, r12
	lea rcx, [rcx + 1]
	jb .L4d340
	mov rsi, r12
.L4d361:
	mov r14, r12
	jmp .L4d3ea
.L4d369:
	mov rax, r12
	mov r14, r12
	jmp .L4d2c8
.L4d374:
	movabs r14, 566935683072
	bt r14, rsi
	jae .L4d3b6
	mov r14, rcx
	cmp rcx, r12
	jae .L4d3a3
	mov r14, rcx
	nop
.L4d390:
	cmp byte ptr [rdx], sil
	je .L4d3a3
	inc r14
	inc rdx
	cmp r14, r12
	jb .L4d390
	mov r14, r12
.L4d3a3:
	mov rsi, r14
	lea rdx, [r13 + rcx]
	inc r14
	sub rsi, rcx
	jmp .L4d2d6
.L4d3b6:
	dec rcx
	mov rsi, rcx
.L4d3bc:
	mov r14, rsi
	cmp rsi, r12
	jb .L4d3d8
	jmp .L4d3ea
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4d3d0:
	inc r14
	cmp r12, r14
	je .L4d361
.L4d3d8:
	movzx ecx, byte ptr [r13 + r14]
	cmp rcx, 32
	ja .L4d3d0
	bt r15, rcx
	jae .L4d3d0
.L4d3ea:
	mov rcx, r14
	lea rdx, [r13 + rsi]
	sub rcx, rsi
	mov rsi, rcx
	jmp .L4d2d6
.L4d3fd:
	xor eax, eax
.L4d3ff:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L4d40e:
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 64]
	mov rbx, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 72]
	dec rsi
	mov rdx, rbx
	cmp rax, rsi
	cmovb rsi, rax
	call html_decode_entities
	mov byte ptr [rbx + rax], 0
	mov eax, 1
	jmp .L4d3ff
	int3
	int3
	int3
	int3
	int3
	.size html_get_attribute, . - html_get_attribute
.endif

// Works out the text encoding of a downloaded page.
.ifndef FROM_C_detect_page_charset_b3100
	.section .text.detect_page_charset_b3100,"ax",@progbits
	.globl detect_page_charset_b3100
	.type detect_page_charset_b3100,@function
detect_page_charset_b3100:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 4168
	mov rbx, rsi
	mov r14, rdi
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rip + web_content_type_v1003]
	lea rsi, [rip + aCharset]
	vmovdqu ymmword ptr [rbp - 80], ymm0
	vzeroupper
	.byte 0x67,0xe8,0x66,0x09,0xfc,0xff
	mov qword ptr [rbp - 96], rbx
	mov qword ptr [rbp - 88], r14
	test rax, rax
	jne .Lb3e4e
	cmp rbx, 4096
	mov r12d, 4096
	lea r15, [rbp - 4208]
	mov rsi, r14
	cmovb r12, rbx
	mov rdi, r15
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbp + r12 - 4208], 0
	test rbx, rbx
	je .Lb3e27
	cmp rbx, 16
	jae .Lb3191
	xor eax, eax
	jmp .Lb3e0d
.Lb3191:
	cmp rbx, 128
	jae .Lb31a1
	xor eax, eax
	jmp .Lb3ca5
.Lb31a1:
	mov eax, r12d
	xor ecx, ecx
	vpxor xmm0, xmm0, xmm0
	and eax, 8064
	jmp .Lb31cd
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb31c0:
	sub rcx, -128
	cmp rax, rcx
	je .Lb3c92
.Lb31cd:
	vmovdqu ymm4, ymmword ptr [rbp + rcx - 4208]
	vpcmpeqb xmm1, xmm4, xmm0
	vmovd edx, xmm1
	test dl, 1
	je .Lb31eb
	mov byte ptr [rbp + rcx - 4208], 32
.Lb31eb:
	vpcmpeqb xmm1, xmm4, xmm0
	vpextrb edx, xmm1, 1
	test dl, 1
	je .Lb3202
	mov byte ptr [rbp + rcx - 4207], 32
.Lb3202:
	vpcmpeqb xmm1, xmm4, xmm0
	vpextrb edx, xmm1, 2
	test dl, 1
	je .Lb3219
	mov byte ptr [rbp + rcx - 4206], 32
.Lb3219:
	vpcmpeqb xmm1, xmm4, xmm0
	vpextrb edx, xmm1, 3
	test dl, 1
	je .Lb3230
	mov byte ptr [rbp + rcx - 4205], 32
.Lb3230:
	vpcmpeqb xmm1, xmm4, xmm0
	vpextrb edx, xmm1, 4
	test dl, 1
	je .Lb3247
	mov byte ptr [rbp + rcx - 4204], 32
.Lb3247:
	vpcmpeqb xmm1, xmm4, xmm0
	vpextrb edx, xmm1, 5
	test dl, 1
	je .Lb325e
	mov byte ptr [rbp + rcx - 4203], 32
.Lb325e:
	vpcmpeqb xmm1, xmm4, xmm0
	vpextrb edx, xmm1, 6
	test dl, 1
	je .Lb3275
	mov byte ptr [rbp + rcx - 4202], 32
.Lb3275:
	vpcmpeqb xmm1, xmm4, xmm0
	vpextrb edx, xmm1, 7
	test dl, 1
	je .Lb328c
	mov byte ptr [rbp + rcx - 4201], 32
.Lb328c:
	vpcmpeqb xmm1, xmm4, xmm0
	vpextrb edx, xmm1, 8
	test dl, 1
	je .Lb32a3
	mov byte ptr [rbp + rcx - 4200], 32
.Lb32a3:
	vpcmpeqb xmm1, xmm4, xmm0
	vpextrb edx, xmm1, 9
	test dl, 1
	je .Lb32ba
	mov byte ptr [rbp + rcx - 4199], 32
.Lb32ba:
	vmovdqu ymm3, ymmword ptr [rbp + rcx - 4176]
	vmovdqu ymm2, ymmword ptr [rbp + rcx - 4144]
	vmovdqu ymm1, ymmword ptr [rbp + rcx - 4112]
	vpcmpeqb xmm5, xmm4, xmm0
	vpextrb edx, xmm5, 10
	test dl, 1
	je .Lb32ec
	mov byte ptr [rbp + rcx - 4198], 32
.Lb32ec:
	vpcmpeqb xmm5, xmm4, xmm0
	vpextrb edx, xmm5, 11
	test dl, 1
	je .Lb3303
	mov byte ptr [rbp + rcx - 4197], 32
.Lb3303:
	vpcmpeqb xmm5, xmm4, xmm0
	vpextrb edx, xmm5, 12
	test dl, 1
	je .Lb331a
	mov byte ptr [rbp + rcx - 4196], 32
.Lb331a:
	vpcmpeqb xmm5, xmm4, xmm0
	vpextrb edx, xmm5, 13
	test dl, 1
	je .Lb3331
	mov byte ptr [rbp + rcx - 4195], 32
.Lb3331:
	vpcmpeqb xmm5, xmm4, xmm0
	vpextrb edx, xmm5, 14
	test dl, 1
	je .Lb3348
	mov byte ptr [rbp + rcx - 4194], 32
.Lb3348:
	vpcmpeqb xmm5, xmm4, xmm0
	vpextrb edx, xmm5, 15
	test dl, 1
	je .Lb335f
	mov byte ptr [rbp + rcx - 4193], 32
.Lb335f:
	vextracti128 xmm4, ymm4, 1
	vpcmpeqb xmm4, xmm4, xmm0
	vmovd edx, xmm4
	test dl, 1
	je .Lb337a
	mov byte ptr [rbp + rcx - 4192], 32
.Lb337a:
	vpextrb edx, xmm4, 1
	test dl, 1
	je .Lb338d
	mov byte ptr [rbp + rcx - 4191], 32
.Lb338d:
	vpextrb edx, xmm4, 2
	test dl, 1
	je .Lb33a0
	mov byte ptr [rbp + rcx - 4190], 32
.Lb33a0:
	vpextrb edx, xmm4, 3
	test dl, 1
	je .Lb33b3
	mov byte ptr [rbp + rcx - 4189], 32
.Lb33b3:
	vpextrb edx, xmm4, 4
	test dl, 1
	je .Lb33c6
	mov byte ptr [rbp + rcx - 4188], 32
.Lb33c6:
	vpextrb edx, xmm4, 5
	test dl, 1
	je .Lb33d9
	mov byte ptr [rbp + rcx - 4187], 32
.Lb33d9:
	vpextrb edx, xmm4, 6
	test dl, 1
	je .Lb33ec
	mov byte ptr [rbp + rcx - 4186], 32
.Lb33ec:
	vpextrb edx, xmm4, 7
	test dl, 1
	je .Lb33ff
	mov byte ptr [rbp + rcx - 4185], 32
.Lb33ff:
	vpextrb edx, xmm4, 8
	test dl, 1
	je .Lb3412
	mov byte ptr [rbp + rcx - 4184], 32
.Lb3412:
	vpextrb edx, xmm4, 9
	test dl, 1
	je .Lb3425
	mov byte ptr [rbp + rcx - 4183], 32
.Lb3425:
	vpextrb edx, xmm4, 10
	test dl, 1
	je .Lb3438
	mov byte ptr [rbp + rcx - 4182], 32
.Lb3438:
	vpextrb edx, xmm4, 11
	test dl, 1
	je .Lb344b
	mov byte ptr [rbp + rcx - 4181], 32
.Lb344b:
	vpextrb edx, xmm4, 12
	test dl, 1
	je .Lb345e
	mov byte ptr [rbp + rcx - 4180], 32
.Lb345e:
	vpextrb edx, xmm4, 13
	test dl, 1
	je .Lb3471
	mov byte ptr [rbp + rcx - 4179], 32
.Lb3471:
	vpextrb edx, xmm4, 14
	test dl, 1
	je .Lb3484
	mov byte ptr [rbp + rcx - 4178], 32
.Lb3484:
	vpextrb edx, xmm4, 15
	test dl, 1
	je .Lb3497
	mov byte ptr [rbp + rcx - 4177], 32
.Lb3497:
	vpcmpeqb xmm4, xmm3, xmm0
	vmovd edx, xmm4
	test dl, 1
	je .Lb34ac
	mov byte ptr [rbp + rcx - 4176], 32
.Lb34ac:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 1
	test dl, 1
	je .Lb34c3
	mov byte ptr [rbp + rcx - 4175], 32
.Lb34c3:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 2
	test dl, 1
	je .Lb34da
	mov byte ptr [rbp + rcx - 4174], 32
.Lb34da:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 3
	test dl, 1
	je .Lb34f1
	mov byte ptr [rbp + rcx - 4173], 32
.Lb34f1:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 4
	test dl, 1
	je .Lb3508
	mov byte ptr [rbp + rcx - 4172], 32
.Lb3508:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 5
	test dl, 1
	je .Lb351f
	mov byte ptr [rbp + rcx - 4171], 32
.Lb351f:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 6
	test dl, 1
	je .Lb3536
	mov byte ptr [rbp + rcx - 4170], 32
.Lb3536:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 7
	test dl, 1
	je .Lb354d
	mov byte ptr [rbp + rcx - 4169], 32
.Lb354d:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 8
	test dl, 1
	je .Lb3564
	mov byte ptr [rbp + rcx - 4168], 32
.Lb3564:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 9
	test dl, 1
	je .Lb357b
	mov byte ptr [rbp + rcx - 4167], 32
.Lb357b:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 10
	test dl, 1
	je .Lb3592
	mov byte ptr [rbp + rcx - 4166], 32
.Lb3592:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 11
	test dl, 1
	je .Lb35a9
	mov byte ptr [rbp + rcx - 4165], 32
.Lb35a9:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 12
	test dl, 1
	je .Lb35c0
	mov byte ptr [rbp + rcx - 4164], 32
.Lb35c0:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 13
	test dl, 1
	je .Lb35d7
	mov byte ptr [rbp + rcx - 4163], 32
.Lb35d7:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 14
	test dl, 1
	je .Lb35ee
	mov byte ptr [rbp + rcx - 4162], 32
.Lb35ee:
	vpcmpeqb xmm4, xmm3, xmm0
	vpextrb edx, xmm4, 15
	test dl, 1
	je .Lb3605
	mov byte ptr [rbp + rcx - 4161], 32
.Lb3605:
	vextracti128 xmm3, ymm3, 1
	vpcmpeqb xmm3, xmm3, xmm0
	vmovd edx, xmm3
	test dl, 1
	je .Lb3620
	mov byte ptr [rbp + rcx - 4160], 32
.Lb3620:
	vpextrb edx, xmm3, 1
	test dl, 1
	je .Lb3633
	mov byte ptr [rbp + rcx - 4159], 32
.Lb3633:
	vpextrb edx, xmm3, 2
	test dl, 1
	je .Lb3646
	mov byte ptr [rbp + rcx - 4158], 32
.Lb3646:
	vpextrb edx, xmm3, 3
	test dl, 1
	je .Lb3659
	mov byte ptr [rbp + rcx - 4157], 32
.Lb3659:
	vpextrb edx, xmm3, 4
	test dl, 1
	je .Lb366c
	mov byte ptr [rbp + rcx - 4156], 32
.Lb366c:
	vpextrb edx, xmm3, 5
	test dl, 1
	je .Lb367f
	mov byte ptr [rbp + rcx - 4155], 32
.Lb367f:
	vpextrb edx, xmm3, 6
	test dl, 1
	je .Lb3692
	mov byte ptr [rbp + rcx - 4154], 32
.Lb3692:
	vpextrb edx, xmm3, 7
	test dl, 1
	je .Lb36a5
	mov byte ptr [rbp + rcx - 4153], 32
.Lb36a5:
	vpextrb edx, xmm3, 8
	test dl, 1
	je .Lb36b8
	mov byte ptr [rbp + rcx - 4152], 32
.Lb36b8:
	vpextrb edx, xmm3, 9
	test dl, 1
	je .Lb36cb
	mov byte ptr [rbp + rcx - 4151], 32
.Lb36cb:
	vpextrb edx, xmm3, 10
	test dl, 1
	je .Lb36de
	mov byte ptr [rbp + rcx - 4150], 32
.Lb36de:
	vpextrb edx, xmm3, 11
	test dl, 1
	je .Lb36f1
	mov byte ptr [rbp + rcx - 4149], 32
.Lb36f1:
	vpextrb edx, xmm3, 12
	test dl, 1
	je .Lb3704
	mov byte ptr [rbp + rcx - 4148], 32
.Lb3704:
	vpextrb edx, xmm3, 13
	test dl, 1
	je .Lb3717
	mov byte ptr [rbp + rcx - 4147], 32
.Lb3717:
	vpextrb edx, xmm3, 14
	test dl, 1
	je .Lb372a
	mov byte ptr [rbp + rcx - 4146], 32
.Lb372a:
	vpextrb edx, xmm3, 15
	test dl, 1
	je .Lb373d
	mov byte ptr [rbp + rcx - 4145], 32
.Lb373d:
	vpcmpeqb xmm3, xmm2, xmm0
	vmovd edx, xmm3
	test dl, 1
	je .Lb3752
	mov byte ptr [rbp + rcx - 4144], 32
.Lb3752:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 1
	test dl, 1
	je .Lb3769
	mov byte ptr [rbp + rcx - 4143], 32
.Lb3769:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 2
	test dl, 1
	je .Lb3780
	mov byte ptr [rbp + rcx - 4142], 32
.Lb3780:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 3
	test dl, 1
	je .Lb3797
	mov byte ptr [rbp + rcx - 4141], 32
.Lb3797:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 4
	test dl, 1
	je .Lb37ae
	mov byte ptr [rbp + rcx - 4140], 32
.Lb37ae:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 5
	test dl, 1
	je .Lb37c5
	mov byte ptr [rbp + rcx - 4139], 32
.Lb37c5:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 6
	test dl, 1
	je .Lb37dc
	mov byte ptr [rbp + rcx - 4138], 32
.Lb37dc:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 7
	test dl, 1
	je .Lb37f3
	mov byte ptr [rbp + rcx - 4137], 32
.Lb37f3:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 8
	test dl, 1
	je .Lb380a
	mov byte ptr [rbp + rcx - 4136], 32
.Lb380a:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 9
	test dl, 1
	je .Lb3821
	mov byte ptr [rbp + rcx - 4135], 32
.Lb3821:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 10
	test dl, 1
	je .Lb3838
	mov byte ptr [rbp + rcx - 4134], 32
.Lb3838:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 11
	test dl, 1
	je .Lb384f
	mov byte ptr [rbp + rcx - 4133], 32
.Lb384f:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 12
	test dl, 1
	je .Lb3866
	mov byte ptr [rbp + rcx - 4132], 32
.Lb3866:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 13
	test dl, 1
	je .Lb387d
	mov byte ptr [rbp + rcx - 4131], 32
.Lb387d:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 14
	test dl, 1
	je .Lb3894
	mov byte ptr [rbp + rcx - 4130], 32
.Lb3894:
	vpcmpeqb xmm3, xmm2, xmm0
	vpextrb edx, xmm3, 15
	test dl, 1
	je .Lb38ab
	mov byte ptr [rbp + rcx - 4129], 32
.Lb38ab:
	vextracti128 xmm2, ymm2, 1
	vpcmpeqb xmm2, xmm2, xmm0
	vmovd edx, xmm2
	test dl, 1
	je .Lb38c6
	mov byte ptr [rbp + rcx - 4128], 32
.Lb38c6:
	vpextrb edx, xmm2, 1
	test dl, 1
	je .Lb38d9
	mov byte ptr [rbp + rcx - 4127], 32
.Lb38d9:
	vpextrb edx, xmm2, 2
	test dl, 1
	je .Lb38ec
	mov byte ptr [rbp + rcx - 4126], 32
.Lb38ec:
	vpextrb edx, xmm2, 3
	test dl, 1
	je .Lb38ff
	mov byte ptr [rbp + rcx - 4125], 32
.Lb38ff:
	vpextrb edx, xmm2, 4
	test dl, 1
	je .Lb3912
	mov byte ptr [rbp + rcx - 4124], 32
.Lb3912:
	vpextrb edx, xmm2, 5
	test dl, 1
	je .Lb3925
	mov byte ptr [rbp + rcx - 4123], 32
.Lb3925:
	vpextrb edx, xmm2, 6
	test dl, 1
	je .Lb3938
	mov byte ptr [rbp + rcx - 4122], 32
.Lb3938:
	vpextrb edx, xmm2, 7
	test dl, 1
	je .Lb394b
	mov byte ptr [rbp + rcx - 4121], 32
.Lb394b:
	vpextrb edx, xmm2, 8
	test dl, 1
	je .Lb395e
	mov byte ptr [rbp + rcx - 4120], 32
.Lb395e:
	vpextrb edx, xmm2, 9
	test dl, 1
	je .Lb3971
	mov byte ptr [rbp + rcx - 4119], 32
.Lb3971:
	vpextrb edx, xmm2, 10
	test dl, 1
	je .Lb3984
	mov byte ptr [rbp + rcx - 4118], 32
.Lb3984:
	vpextrb edx, xmm2, 11
	test dl, 1
	je .Lb3997
	mov byte ptr [rbp + rcx - 4117], 32
.Lb3997:
	vpextrb edx, xmm2, 12
	test dl, 1
	je .Lb39aa
	mov byte ptr [rbp + rcx - 4116], 32
.Lb39aa:
	vpextrb edx, xmm2, 13
	test dl, 1
	je .Lb39bd
	mov byte ptr [rbp + rcx - 4115], 32
.Lb39bd:
	vpextrb edx, xmm2, 14
	test dl, 1
	je .Lb39d0
	mov byte ptr [rbp + rcx - 4114], 32
.Lb39d0:
	vpextrb edx, xmm2, 15
	test dl, 1
	je .Lb39e3
	mov byte ptr [rbp + rcx - 4113], 32
.Lb39e3:
	vpcmpeqb xmm2, xmm1, xmm0
	vmovd edx, xmm2
	test dl, 1
	je .Lb39f8
	mov byte ptr [rbp + rcx - 4112], 32
.Lb39f8:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 1
	test dl, 1
	je .Lb3a0f
	mov byte ptr [rbp + rcx - 4111], 32
.Lb3a0f:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 2
	test dl, 1
	je .Lb3a26
	mov byte ptr [rbp + rcx - 4110], 32
.Lb3a26:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 3
	test dl, 1
	je .Lb3a3d
	mov byte ptr [rbp + rcx - 4109], 32
.Lb3a3d:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 4
	test dl, 1
	je .Lb3a54
	mov byte ptr [rbp + rcx - 4108], 32
.Lb3a54:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 5
	test dl, 1
	je .Lb3a6b
	mov byte ptr [rbp + rcx - 4107], 32
.Lb3a6b:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 6
	test dl, 1
	je .Lb3a82
	mov byte ptr [rbp + rcx - 4106], 32
.Lb3a82:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 7
	test dl, 1
	je .Lb3a99
	mov byte ptr [rbp + rcx - 4105], 32
.Lb3a99:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 8
	test dl, 1
	je .Lb3ab0
	mov byte ptr [rbp + rcx - 4104], 32
.Lb3ab0:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 9
	test dl, 1
	je .Lb3ac7
	mov byte ptr [rbp + rcx - 4103], 32
.Lb3ac7:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 10
	test dl, 1
	je .Lb3ade
	mov byte ptr [rbp + rcx - 4102], 32
.Lb3ade:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 11
	test dl, 1
	je .Lb3af5
	mov byte ptr [rbp + rcx - 4101], 32
.Lb3af5:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 12
	test dl, 1
	je .Lb3b0c
	mov byte ptr [rbp + rcx - 4100], 32
.Lb3b0c:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 13
	test dl, 1
	je .Lb3b23
	mov byte ptr [rbp + rcx - 4099], 32
.Lb3b23:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 14
	test dl, 1
	je .Lb3b3a
	mov byte ptr [rbp + rcx - 4098], 32
.Lb3b3a:
	vpcmpeqb xmm2, xmm1, xmm0
	vpextrb edx, xmm2, 15
	test dl, 1
	je .Lb3b51
	mov byte ptr [rbp + rcx - 4097], 32
.Lb3b51:
	vextracti128 xmm1, ymm1, 1
	vpcmpeqb xmm1, xmm1, xmm0
	vmovd edx, xmm1
	test dl, 1
	je .Lb3b6c
	mov byte ptr [rbp + rcx - 4096], 32
.Lb3b6c:
	vpextrb edx, xmm1, 1
	test dl, 1
	je .Lb3b7f
	mov byte ptr [rbp + rcx - 4095], 32
.Lb3b7f:
	vpextrb edx, xmm1, 2
	test dl, 1
	je .Lb3b92
	mov byte ptr [rbp + rcx - 4094], 32
.Lb3b92:
	vpextrb edx, xmm1, 3
	test dl, 1
	je .Lb3ba5
	mov byte ptr [rbp + rcx - 4093], 32
.Lb3ba5:
	vpextrb edx, xmm1, 4
	test dl, 1
	je .Lb3bb8
	mov byte ptr [rbp + rcx - 4092], 32
.Lb3bb8:
	vpextrb edx, xmm1, 5
	test dl, 1
	je .Lb3bcb
	mov byte ptr [rbp + rcx - 4091], 32
.Lb3bcb:
	vpextrb edx, xmm1, 6
	test dl, 1
	je .Lb3bde
	mov byte ptr [rbp + rcx - 4090], 32
.Lb3bde:
	vpextrb edx, xmm1, 7
	test dl, 1
	je .Lb3bf1
	mov byte ptr [rbp + rcx - 4089], 32
.Lb3bf1:
	vpextrb edx, xmm1, 8
	test dl, 1
	je .Lb3c04
	mov byte ptr [rbp + rcx - 4088], 32
.Lb3c04:
	vpextrb edx, xmm1, 9
	test dl, 1
	je .Lb3c17
	mov byte ptr [rbp + rcx - 4087], 32
.Lb3c17:
	vpextrb edx, xmm1, 10
	test dl, 1
	je .Lb3c2a
	mov byte ptr [rbp + rcx - 4086], 32
.Lb3c2a:
	vpextrb edx, xmm1, 11
	test dl, 1
	je .Lb3c3d
	mov byte ptr [rbp + rcx - 4085], 32
.Lb3c3d:
	vpextrb edx, xmm1, 12
	test dl, 1
	je .Lb3c50
	mov byte ptr [rbp + rcx - 4084], 32
.Lb3c50:
	vpextrb edx, xmm1, 13
	test dl, 1
	je .Lb3c63
	mov byte ptr [rbp + rcx - 4083], 32
.Lb3c63:
	vpextrb edx, xmm1, 14
	test dl, 1
	je .Lb3c76
	mov byte ptr [rbp + rcx - 4082], 32
.Lb3c76:
	vpextrb edx, xmm1, 15
	test dl, 1
	je .Lb31c0
	mov byte ptr [rbp + rcx - 4081], 32
	jmp .Lb31c0
.Lb3c92:
	cmp r12, rax
	je .Lb3e27
	test r12b, 112
	je .Lb3e0d
.Lb3ca5:
	mov rcx, rax
	mov eax, r12d
	vpxor xmm0, xmm0, xmm0
	and eax, 8176
	jmp .Lb3ccd
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb3cc0:
	add rcx, 16
	cmp rax, rcx
	je .Lb3e22
.Lb3ccd:
	vpcmpeqb xmm1, xmm0, xmmword ptr [rbp + rcx - 4208]
	vmovd edx, xmm1
	test dl, 1
	je .Lb3ce7
	mov byte ptr [rbp + rcx - 4208], 32
.Lb3ce7:
	vpextrb edx, xmm1, 1
	test dl, 1
	je .Lb3cfa
	mov byte ptr [rbp + rcx - 4207], 32
.Lb3cfa:
	vpextrb edx, xmm1, 2
	test dl, 1
	je .Lb3d0d
	mov byte ptr [rbp + rcx - 4206], 32
.Lb3d0d:
	vpextrb edx, xmm1, 3
	test dl, 1
	je .Lb3d20
	mov byte ptr [rbp + rcx - 4205], 32
.Lb3d20:
	vpextrb edx, xmm1, 4
	test dl, 1
	je .Lb3d33
	mov byte ptr [rbp + rcx - 4204], 32
.Lb3d33:
	vpextrb edx, xmm1, 5
	test dl, 1
	je .Lb3d46
	mov byte ptr [rbp + rcx - 4203], 32
.Lb3d46:
	vpextrb edx, xmm1, 6
	test dl, 1
	je .Lb3d59
	mov byte ptr [rbp + rcx - 4202], 32
.Lb3d59:
	vpextrb edx, xmm1, 7
	test dl, 1
	je .Lb3d6c
	mov byte ptr [rbp + rcx - 4201], 32
.Lb3d6c:
	vpextrb edx, xmm1, 8
	test dl, 1
	je .Lb3d7f
	mov byte ptr [rbp + rcx - 4200], 32
.Lb3d7f:
	vpextrb edx, xmm1, 9
	test dl, 1
	je .Lb3d92
	mov byte ptr [rbp + rcx - 4199], 32
.Lb3d92:
	vpextrb edx, xmm1, 10
	test dl, 1
	je .Lb3da5
	mov byte ptr [rbp + rcx - 4198], 32
.Lb3da5:
	vpextrb edx, xmm1, 11
	test dl, 1
	je .Lb3db8
	mov byte ptr [rbp + rcx - 4197], 32
.Lb3db8:
	vpextrb edx, xmm1, 12
	test dl, 1
	je .Lb3dcb
	mov byte ptr [rbp + rcx - 4196], 32
.Lb3dcb:
	vpextrb edx, xmm1, 13
	test dl, 1
	je .Lb3dde
	mov byte ptr [rbp + rcx - 4195], 32
.Lb3dde:
	vpextrb edx, xmm1, 14
	test dl, 1
	je .Lb3df1
	mov byte ptr [rbp + rcx - 4194], 32
.Lb3df1:
	vpextrb edx, xmm1, 15
	test dl, 1
	je .Lb3cc0
	mov byte ptr [rbp + rcx - 4193], 32
	jmp .Lb3cc0
.Lb3e0d:
	cmp byte ptr [rbp + rax - 4208], 0
	jne .Lb3e1f
	mov byte ptr [rbp + rax - 4208], 32
.Lb3e1f:
	inc rax
.Lb3e22:
	cmp r12, rax
	jne .Lb3e0d
.Lb3e27:
	lea rsi, [rip + aCharset]
	mov rdi, r15
	vzeroupper
	.byte 0x67,0xe8,0x66,0xfc,0xfb,0xff
	test r14, r14
	je .Lb3eb9
	test rax, rax
	je .Lb3eb9
	mov r14, qword ptr [rbp - 88]
	sub rax, r15
	add rax, r14
.Lb3e4e:
	movzx ecx, byte ptr [rax + 8]
	mov r14, qword ptr [rip + isalnum_ptr]
	mov rbx, qword ptr [rip + tolower_ptr]
	cmp cl, 34
	sete dl
	cmp cl, 39
	sete cl
	xor r13d, r13d
	or cl, dl
	movzx ecx, cl
	lea r12, [rax + rcx + 8]
	jmp .Lb3e99
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lb3e80:
	mov edi, r15d
	call rbx
	mov byte ptr [rbp + r13 - 80], al
	mov byte ptr [rbp + r13 - 79], 0
	inc r13
	cmp r13, 31
	je .Lb3eb9
.Lb3e99:
	movzx r15d, byte ptr [r12 + r13]
	test r15d, r15d
	je .Lb3eb9
	mov edi, r15d
	call r14
	test eax, eax
	jne .Lb3e80
	cmp r15d, 95
	je .Lb3e80
	cmp r15d, 45
	je .Lb3e80
.Lb3eb9:
	lea rsi, [rip + a1250]
	lea rdi, [rbp - 80]
	call qword ptr [rip + strstr_ptr]
	mov rcx, rax
	mov eax, 2
	test rcx, rcx
	jne .Lb3f10
	lea rsi, [rip + a88592]
	lea rdi, [rbp - 80]
	call qword ptr [rip + strstr_ptr]
	mov rcx, rax
	mov eax, 3
	test rcx, rcx
	jne .Lb3f10
	lea rsi, [rip + a88592_0]
	lea rdi, [rbp - 80]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lb3f22
.Lb3f0b:
	mov eax, 3
.Lb3f10:
	add rsp, 4168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lb3f22:
	mov eax, 1769234796
	mov ecx, 3305065
	xor eax, dword ptr [rbp - 80]
	xor ecx, dword ptr [rbp - 77]
	or ecx, eax
	je .Lb3f0b
	mov eax, 12908
	xor eax, dword ptr [rbp - 80]
	movzx ecx, byte ptr [rbp - 78]
	or cx, ax
	mov eax, 3
	je .Lb3f10
	lea rsi, [rip + a1252]
	lea rdi, [rbp - 80]
	call qword ptr [rip + strstr_ptr]
	mov rcx, rax
	mov eax, 1
	test rcx, rcx
	jne .Lb3f10
	lea rsi, [rip + a88591]
	lea rdi, [rbp - 80]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	jne .Lb3fac
	lea rsi, [rip + a88591_0]
	lea rdi, [rbp - 80]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	jne .Lb3fac
	lea rsi, [rip + aLatin1]
	lea rdi, [rbp - 80]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lb3fb6
.Lb3fac:
	mov eax, 1
	jmp .Lb3f10
.Lb3fb6:
	lea rsi, [rip + aAscii]
	lea rdi, [rbp - 80]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	mov eax, 1
	jne .Lb3f10
	lea rsi, [rip + aUtf]
	lea rdi, [rbp - 80]
	call qword ptr [rip + strstr_ptr]
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	jne .Lb3f10
	mov rdi, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 96]
	call is_valid_utf8_b8a80
	xor eax, 1
	jmp .Lb3f10
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size detect_page_charset_b3100, . - detect_page_charset_b3100
.endif

// Converts single byte code page text to UTF-8.
.ifndef FROM_C_convert_codepage_to_utf8_b4010
	.section .text.convert_codepage_to_utf8_b4010,"ax",@progbits
	.globl convert_codepage_to_utf8_b4010
	.type convert_codepage_to_utf8_b4010,@function
convert_codepage_to_utf8_b4010:
	push rbp
	push rbx
	mov rax, rcx
	test rsi, rsi
	je .Lb40db
	mov r8d, edx
	xor r9d, r9d
	lea r10, [rip + data_a394d0]
	mov rax, rcx
	jmp .Lb4042
.Lb4030:
	mov byte ptr [rax], 32
.Lb4033:
	inc rax
.Lb4036:
	inc r9
	cmp rsi, r9
	je .Lb40db
.Lb4042:
	movzx r11d, byte ptr [rdi + r9]
	test r11, r11
	je .Lb4030
	test edx, edx
	setne bl
	test r11b, r11b
	sets bpl
	test bl, bpl
	je .Lb4080
	and r11d, 127
	mov rbx, qword ptr [r10 + 8*r8]
	movzx r11d, word ptr [rbx + 2*r11]
	cmp r11w, 127
	ja .Lb4085
	mov byte ptr [rax], r11b
	jmp .Lb4033
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb4080:
	mov byte ptr [rax], r11b
	jmp .Lb4033
.Lb4085:
	cmp r11w, 2047
	ja .Lb40aa
	mov ebx, r11d
	and r11b, 63
	shr ebx, 6
	or r11b, -128
	or bl, -64
	mov byte ptr [rax], bl
	mov byte ptr [rax + 1], r11b
	add rax, 2
	jmp .Lb4036
.Lb40aa:
	movzx ebx, r11w
	and r11b, 63
	mov ebp, ebx
	shr ebx, 6
	or r11b, -128
	shr ebp, 12
	and bl, 63
	or bpl, -32
	or bl, -128
	mov byte ptr [rax], bpl
	mov byte ptr [rax + 1], bl
	mov byte ptr [rax + 2], r11b
	add rax, 3
	jmp .Lb4036
.Lb40db:
	mov byte ptr [rax], 0
	sub rax, rcx
	pop rbx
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
	.size convert_codepage_to_utf8_b4010, . - convert_codepage_to_utf8_b4010
.endif

// Parses HTML tags and builds the page text, links and pictures.
.ifndef FROM_C_layout_html_page_b4250
	.section .text.layout_html_page_b4250,"ax",@progbits
	.globl layout_html_page_b4250
	.type layout_html_page_b4250,@function
layout_html_page_b4250:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 6472
	mov ebx, edx
	mov r13, rsi
	mov r14, rdi
	lea rdi, [rip + html_element_stack_v1003]
	mov edx, 12384
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	lea r15, [rip + web_page_address_text_v1003]
	lea rdx, [rip + aS]
	lea rcx, [rip + web_final_url_v1003]
	mov esi, 1024
	xor eax, eax
	mov dword ptr [rip + is_web_page_truncated_v1003], 0
	mov dword ptr [rip + web_page_text_length_v1003], 0
	mov dword ptr [rip + web_page_line_count_v1003], 0
	mov dword ptr [rip + web_page_link_count_v1003], 0
	mov dword ptr [rip + web_page_item_count_v1003], 0
	mov dword ptr [rip + data_4e4b9cc], ebx
	mov byte ptr [rip + web_page_title_v1003], 0
	lea r12, [rip + web_page_output_v1003]
	mov byte ptr [rip + web_page_output_v1003], 0
	mov rdi, r15
	call qword ptr [rip + snprintf_ptr]
	mov qword ptr [rip + html_element_stack_v1003], r12
	mov qword ptr [rip + html_current_text_v1003], r15
	mov qword ptr [rip + html_long_4e83644], 65535
	mov qword ptr [rip + html_current_style_v1003], 65535
	test ebx, ebx
	je .Lb4369
	lea rsi, [rip + aMain]
	mov rdi, r14
	.byte 0x67,0xe8,0x76,0xf7,0xfb,0xff
	mov ebx, 1
	test rax, rax
	jne .Lb4363
	lea rsi, [rip + aRoleMain]
	mov rdi, r14
	.byte 0x67,0xe8,0x5c,0xf7,0xfb,0xff
	test rax, rax
	jne .Lb4363
	lea rsi, [rip + aArticle]
	mov rdi, r14
	.byte 0x67,0xe8,0x47,0xf7,0xfb,0xff
	xor ebx, ebx
	test rax, rax
	setne bl
	add ebx, ebx
.Lb4363:
	mov dword ptr [rip + html_skip_tag_v1003], ebx
.Lb4369:
	test r13, r13
	je .Lb5e78
	cmp dword ptr [rip + has_html_pending_space_v1003], 0
	jne .Lb5e78
	mov rax, r13
	xor ebx, ebx
	mov qword ptr [rbp - 72], r13
	neg rax
	mov qword ptr [rbp - 96], rax
	nop
.Lb4390:
	cmp byte ptr [r14 + rbx], 60
	lea r15, [r14 + rbx]
	jne .Lb4400
	mov edx, 4
	mov rdi, r15
	lea rsi, [rip + html_text_a9867b]
	vzeroupper
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .Lb444c
	movzx r13d, byte ptr [r14 + rbx + 1]
	cmp r13d, 63
	je .Lb43d1
	cmp r13d, 33
	jne .Lb448c
.Lb43d1:
	mov r13, qword ptr [rbp - 72]
	mov rdi, r15
	mov esi, 62
	mov rdx, r13
	sub rdx, rbx
	call qword ptr [rip + memchr_ptr]
	mov rbx, rax
	sub rbx, r14
	inc rbx
	jmp .Lb446a
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb4400:
	mov rdx, r13
	mov rdi, r15
	mov esi, 60
	sub rdx, rbx
	vzeroupper
	call qword ptr [rip + memchr_ptr]
	mov r12, rax
	mov rdi, r15
	mov rdx, r15
	sub r12, r14
	test rax, rax
	cmove r12, r13
	mov rsi, r12
	sub rsi, rbx
	call html_decode_entities_b9780
	lea rdi, [rip + html_element_stack_v1003]
	mov rsi, r15
	mov rdx, rax
	call html_add_text_b8b30
	mov rbx, r12
	jmp .Lb4471
.Lb444c:
	add r15, 4
	lea rsi, [rip + html_text_a8bcc6]
	mov rdi, r15
	call qword ptr [rip + strstr_ptr]
	mov rbx, rax
	sub rbx, r14
	add rbx, 3
.Lb446a:
	test rax, rax
	cmove rbx, r13
.Lb4471:
	cmp rbx, r13
	jae .Lb5e78
	cmp dword ptr [rip + has_html_pending_space_v1003], 0
	je .Lb4390
	jmp .Lb5e78
.Lb448c:
	inc rbx
	xor r12d, r12d
	cmp r13b, 47
	sete r12b
	add r12, rbx
	movzx edi, byte ptr [r14 + r12]
	call qword ptr [rip + isalpha_ptr]
	test eax, eax
	je .Lb450a
	cmp r12, qword ptr [rbp - 72]
	jae .Lb452b
	xor r15d, r15d
	jmp .Lb44c9
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb44c0:
	inc r12
	cmp r12, qword ptr [rbp - 72]
	jae .Lb452f
.Lb44c9:
	movzx ebx, byte ptr [r14 + r12]
	mov edi, ebx
	call qword ptr [rip + isalnum_ptr]
	test eax, eax
	jne .Lb44f0
	cmp ebx, 58
	je .Lb44f0
	cmp ebx, 45
	jne .Lb4533
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb44f0:
	cmp r15d, 10
	jg .Lb44c0
	mov edi, ebx
	call qword ptr [rip + tolower_ptr]
	movsxd rcx, r15d
	inc r15d
	mov byte ptr [rbp + rcx - 52], al
	jmp .Lb44c0
.Lb450a:
	mov edx, 1
	lea rdi, [rip + html_element_stack_v1003]
	lea rsi, [rip + html_text_a8be41]
.Lb451d:
	call html_add_text_b8b30
	mov r13, qword ptr [rbp - 72]
	jmp .Lb4471
.Lb452b:
	xor eax, eax
	jmp .Lb4536
.Lb452f:
	mov r12, qword ptr [rbp - 72]
.Lb4533:
	movsxd rax, r15d
.Lb4536:
	mov rbx, qword ptr [rbp - 72]
	mov byte ptr [rbp + rax - 52], 0
	cmp rbx, r12
	.byte 0x0f,0x86,0x7c,0x00,0x00,0x00
	mov rcx, qword ptr [rbp - 96]
	lea rax, [r14 + r12]
	xor r15d, r15d
	xor esi, esi
	xor edi, edi
	add rcx, r12
	jmp .Lb4577
	.byte 0x0f,0x1f,0x40,0x00
.Lb4560:
	cmp dl, sil
	movzx edx, sil
	cmove edx, edi
.Lb456a:
	inc r15
	mov rsi, rcx
	add rsi, r15
	mov esi, edx
	je .Lb45b4
.Lb4577:
	movzx edx, byte ptr [rax + r15]
	test sil, sil
	jne .Lb4560
	movzx esi, dl
	cmp esi, 34
	je .Lb45a0
	cmp esi, 39
	je .Lb45a0
	cmp esi, 62
	jne .Lb45b0
	jmp .Lb4985
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb45a0:
	movzx esi, byte ptr [rax + r15 - 1]
	cmp esi, 61
	je .Lb456a
	cmp esi, 32
	je .Lb456a
.Lb45b0:
	xor edx, edx
	jmp .Lb456a
.Lb45b4:
	mov rbx, qword ptr [rbp - 72]
	mov r15, rbx
	sub r15, r12
	jne .Lb46b8
.Lb45c4:
	xor eax, eax
	xor r15d, r15d
	cmp r13b, 47
	jne .Lb46cb
.Lb45d3:
	mov r12d, dword ptr [rip + html_stack_depth_v1003]
	lea rcx, [rip + html_element_stack_v1003]
	mov rax, r12
	shl rax, 5
	lea r15, [rax + rcx - 16]
	mov ecx, r12d
.Lb45f0:
	test ecx, ecx
	jle .Lb4637
	mov rdi, r15
	lea rsi, [rbp - 52]
	mov r13d, ecx
	call qword ptr [rip + strcmp_ptr]
	lea ecx, [r13 - 1]
	add r15, -32
	test eax, eax
	jne .Lb45f0
	cmp r12d, r13d
	jl .Lb462e
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb4620:
	call html_close_element_b9b30
	cmp dword ptr [rip + html_stack_depth_v1003], r13d
	jge .Lb4620
.Lb462e:
	mov r13, qword ptr [rbp - 72]
	jmp .Lb4471
.Lb4637:
	cmp word ptr [rbp - 52], 112
	mov r13, qword ptr [rbp - 72]
	je .Lb4658
	movzx eax, word ptr [rbp - 52]
	movzx ecx, byte ptr [rbp - 50]
	xor eax, 29282
	or cx, ax
	jne .Lb4471
.Lb4658:
	cmp dword ptr [rip + html_pending_break_v1003], 0
	je .Lb49cc
	lea rdi, [rip + html_element_stack_v1003]
	lea rsi, [rip + data_b4b110]
	call html_apply_text_style_b92b0
	cmp dword ptr [rip + has_html_pending_space_v1003], 0
	jne .Lb49b8
	mov rax, qword ptr [rip + html_element_stack_v1003]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .Lb49a2
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + has_html_pending_space_v1003], 1
	jmp .Lb49b8
.Lb46b8:
	cmp byte ptr [r14 + rbx - 1], 47
.Lb46be:
	sete al
	cmp r13b, 47
	je .Lb45d3
.Lb46cb:
	movzx esi, word ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 52]
	mov r13, qword ptr [rbp - 72]
	mov edx, 1819568500
	xor ecx, edx
	xor esi, 101
	or esi, ecx
	je .Lb4774
	mov ecx, dword ptr [rbp - 52]
	mov edi, dword ptr [rbp - 49]
	mov edx, 1769104243
	mov esi, 7630953
	xor ecx, edx
	xor edi, esi
	or edi, ecx
	je .Lb4774
	movzx esi, word ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 52]
	mov edx, 1819898995
	xor ecx, edx
	xor esi, 101
	or esi, ecx
	je .Lb4774
	mov rcx, qword ptr [rbp - 52]
	movabs rdx, 7018141357218227572
	xor rcx, rdx
	movzx edx, byte ptr [rbp - 44]
	or rdx, rcx
	je .Lb4774
	cmp dword ptr [rbp - 52], 7368056
	je .Lb4774
	lea r13, [rbp - 52]
	movzx eax, al
	mov rdi, r13
	mov dword ptr [rbp - 80], eax
	call qword ptr [rip + strlen_ptr]
	lea rdi, [rip + aAreaBaseBrColE]
	mov rsi, r13
	mov qword ptr [rbp - 64], rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lb49e7
	lea r13, [rip + aAreaBaseBrColE]
	jmp .Lb483b
.Lb4774:
	lea rdi, [rbp - 52]
	call qword ptr [rip + strlen_ptr]
	mov r12, rax
	lea rax, [rax + rbx + 2]
	mov r15, r13
	cmp rax, r13
	ja .Lb484f
	mov r13, r12
	mov r15, rbx
	add r13, 2
	jmp .Lb47b2
	.byte 0x66,0x90
.Lb47a0:
	lea rax, [r13 + r15 + 1]
	inc r15
	cmp rax, qword ptr [rbp - 72]
	ja .Lb4848
.Lb47b2:
	cmp byte ptr [r14 + r15], 60
	jne .Lb47a0
	cmp byte ptr [r14 + r15 + 1], 47
	jne .Lb47a0
	lea rdi, [r14 + r15 + 2]
	lea rsi, [rbp - 52]
	mov rdx, r12
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	jne .Lb47a0
	mov r12, qword ptr [rbp - 72]
	lea rdi, [r14 + r15]
	mov esi, 62
	mov rdx, r12
	sub rdx, r15
	call qword ptr [rip + memchr_ptr]
	mov r13, rax
	sub r13, r14
	inc r13
	test rax, rax
	cmove r13, r12
	jmp .Lb484f
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb4810:
	mov rcx, qword ptr [rbp - 64]
	movzx ecx, byte ptr [rax + rcx]
	test cl, -33
	je .Lb49db
.Lb4821:
	add rax, qword ptr [rbp - 64]
	lea rsi, [rbp - 52]
	mov rdi, rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lb49e2
.Lb483b:
	cmp rax, r13
	je .Lb4810
	cmp byte ptr [rax - 1], 32
	je .Lb4810
	jmp .Lb4821
.Lb4848:
	mov r13, qword ptr [rbp - 72]
	mov r15, r13
.Lb484f:
	cmp byte ptr [rbp - 52], 116
	jne .Lb495c
	cmp byte ptr [rbp - 51], 105
	jne .Lb495c
	cmp byte ptr [rip + web_page_title_v1003], 0
	jne .Lb495c
	sub r15, rbx
	mov eax, 1023
	cmp r15, 1023
	cmovae r15, rax
	add rbx, r14
	mov rdi, rbx
	lea rbx, [rip + html_data_4e83690]
	mov rsi, r15
	mov rdx, rbx
	call html_decode_entities_b9780
	test rax, rax
	je .Lb4968
	mov edx, 1
	xor ecx, ecx
	lea rdi, [rip + web_page_output_v1003]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb48c0:
	movzx esi, byte ptr [rdx + rbx - 1]
	cmp rsi, 32
	ja .Lb48ed
	movabs r8, 4294977024
	bt r8, rsi
	jae .Lb48ed
	test rcx, rcx
	je .Lb4900
	cmp byte ptr [rcx + rdi + 368751], 32
	mov sil, 32
	je .Lb48f8
.Lb48ed:
	mov byte ptr [rcx + rdi + 368752], sil
	inc rcx
.Lb48f8:
	cmp rdx, rax
	jb .Lb4907
	jmp .Lb4913
	nop
.Lb4900:
	xor ecx, ecx
	cmp rdx, rax
	jae .Lb4913
.Lb4907:
	inc rdx
	cmp rcx, 255
	jb .Lb48c0
.Lb4913:
	test rcx, rcx
	je .Lb492f
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb4920:
	cmp byte ptr [rcx + rdi + 368751], 32
	jne .Lb4940
	dec rcx
	jne .Lb4920
.Lb492f:
	xor eax, eax
	jmp .Lb4971
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb4940:
	mov rax, rcx
	cmp rcx, 255
	jb .Lb4971
	cmp byte ptr [rax + rdi + 368751], -64
	lea rcx, [rax - 1]
	jl .Lb4940
	jmp .Lb4971
.Lb495c:
	mov rbx, r13
	mov r13, qword ptr [rbp - 72]
	jmp .Lb4471
.Lb4968:
	xor eax, eax
	lea rdi, [rip + web_page_output_v1003]
.Lb4971:
	mov rbx, r13
	mov r13, qword ptr [rbp - 72]
	mov byte ptr [rax + rdi + 368752], 0
	jmp .Lb4471
.Lb4985:
	lea rbx, [r12 + r15 + 1]
	test r15, r15
	je .Lb45c4
	lea rax, [r12 + r15]
	cmp byte ptr [r14 + rax - 1], 47
	jmp .Lb46be
.Lb49a2:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.Lb49b8:
	mov dword ptr [rip + html_pending_break_v1003], 0
	mov dword ptr [rip + html_line_width_v1003], 0
.Lb49cc:
	mov dword ptr [rip + html_data_4e83650], 0
	jmp .Lb4471
.Lb49db:
	mov eax, 1
	jmp .Lb49e4
.Lb49e2:
	xor eax, eax
.Lb49e4:
	or dword ptr [rbp - 80], eax
.Lb49e7:
	lea r13, [rip + aAddressArticle]
	lea rsi, [rbp - 52]
	mov rdi, r13
	call qword ptr [rip + strstr_ptr]
	mov cl, 1
	mov dword ptr [rbp - 88], ecx
	jmp .Lb4a2e
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb4a10:
	mov rcx, qword ptr [rbp - 64]
	movzx ecx, byte ptr [rax + rcx]
	test cl, -33
	je .Lb4a49
.Lb4a1d:
	add rax, qword ptr [rbp - 64]
	lea rsi, [rbp - 52]
	mov rdi, rax
	call qword ptr [rip + strstr_ptr]
.Lb4a2e:
	test rax, rax
	je .Lb4a40
	cmp rax, r13
	je .Lb4a10
	cmp byte ptr [rax - 1], 32
	je .Lb4a10
	jmp .Lb4a1d
.Lb4a40:
	mov dword ptr [rbp - 64], 0
	jmp .Lb4a55
.Lb4a49:
	mov al, 1
	mov dword ptr [rbp - 88], 0
	mov dword ptr [rbp - 64], eax
.Lb4a55:
	mov eax, dword ptr [rbp - 52]
	movzx edx, byte ptr [rbp - 48]
	mov ecx, 1702060386
	add r12, r14
	lea r13, [rbp - 6512]
	xor eax, ecx
	or edx, eax
	je .Lb4b3e
.Lb4a75:
	cmp dword ptr [rbp - 52], 6778217
	je .Lb4bc0
	movzx eax, byte ptr [rbp - 52]
	lea ecx, [rax - 98]
	ror cl
	cmp cl, 9
	ja .Lb500e
	movzx ecx, cl
	lea rdx, [rip + jpt_B4AA5]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	cmp byte ptr [rbp - 51], 114
	jne .Lb5155
	cmp byte ptr [rbp - 50], 0
	jne .Lb5155
	cmp dword ptr [rip + html_hidden_depth_v1003], 0
	jne .Lb462e
	cmp dword ptr [rip + html_skip_tag_v1003], 0
	je .Lb4ade
	cmp dword ptr [rip + html_preformatted_depth_v1003], 0
	je .Lb462e
.Lb4ade:
	cmp dword ptr [rip + html_pending_break_v1003], 0
	je .Lb565b
	lea rdi, [rip + html_element_stack_v1003]
	lea rsi, [rip + data_b4b110]
	call html_apply_text_style_b92b0
	cmp dword ptr [rip + has_html_pending_space_v1003], 0
	jne .Lb56d7
	mov rax, qword ptr [rip + html_element_stack_v1003]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .Lb56c1
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + has_html_pending_space_v1003], 1
	jmp .Lb56d7
.Lb4b3e:
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aHref]
	mov rcx, r13
	call html_get_attribute_b9d70
	test eax, eax
	je .Lb4a75
	mov rdi, qword ptr [rip + html_current_text_v1003]
	mov rsi, r13
	lea rdx, [rbp - 4464]
	call resolve_link_url_b83e0
	test eax, eax
	jne .Lb4a75
	mov rdi, qword ptr [rip + html_element_stack_v1003]
	mov r13d, 369008
	mov esi, 1024
	lea rdx, [rip + aS]
	lea rcx, [rbp - 4464]
	xor eax, eax
	add rdi, r13
	call qword ptr [rip + snprintf_ptr]
	mov rax, qword ptr [rip + html_element_stack_v1003]
	add rax, r13
	mov qword ptr [rip + html_current_text_v1003], rax
	jmp .Lb4a75
.Lb4bc0:
	cmp dword ptr [rip + html_hidden_depth_v1003], 0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 144], 0
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovups ymmword ptr [rbp - 272], ymm0
	vmovups ymmword ptr [rbp - 304], ymm0
	vmovups ymmword ptr [rbp - 336], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 128], xmm0
	vmovaps xmmword ptr [rbp - 112], xmm0
	jne .Lb462e
	cmp dword ptr [rip + html_skip_tag_v1003], 0
	mov r13, qword ptr [rip + html_element_stack_v1003]
	je .Lb4c37
	cmp dword ptr [rip + html_preformatted_depth_v1003], 0
	je .Lb462e
.Lb4c37:
	mov r8d, 200
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aAlt]
	lea rcx, [rbp - 336]
	vzeroupper
	call html_get_attribute_b9d70
	mov r8d, 16
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aWidth]
	lea rcx, [rbp - 128]
	call html_get_attribute_b9d70
	test eax, eax
	je .Lb4c8e
	lea rdi, [rbp - 128]
	call qword ptr [rip + atoi_ptr]
	dec eax
	cmp eax, 23
	jb .Lb462e
.Lb4c8e:
	mov r8d, 16
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aHeight]
	lea rcx, [rbp - 112]
	call html_get_attribute_b9d70
	test eax, eax
	je .Lb4cc3
	lea rdi, [rbp - 112]
	call qword ptr [rip + atoi_ptr]
	dec eax
	cmp eax, 23
	jb .Lb462e
.Lb4cc3:
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aSrc]
	lea rcx, [rbp - 3440]
	call html_get_attribute_b9d70
	test eax, eax
	je .Lb4d07
	mov edx, 5
	lea rdi, [rbp - 3440]
	lea rsi, [rip + aData]
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	jne .Lb4deb
.Lb4d07:
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aDataSrc]
	lea rcx, [rbp - 3440]
	call html_get_attribute_b9d70
	test eax, eax
	jne .Lb4deb
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aDataLazySrc]
	lea rcx, [rbp - 3440]
	call html_get_attribute_b9d70
	test eax, eax
	jne .Lb4deb
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aDataOriginal]
	lea rcx, [rbp - 3440]
	call html_get_attribute_b9d70
	test eax, eax
	jne .Lb4deb
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aSrcset]
	lea rcx, [rbp - 3440]
	call html_get_attribute_b9d70
	test eax, eax
	jne .Lb4dc2
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aDataSrcset]
	lea rcx, [rbp - 3440]
	call html_get_attribute_b9d70
	test eax, eax
	je .Lb5258
.Lb4dc2:
	lea rdi, [rbp - 3440]
	lea rsi, [rip + html_text_aa0efa]
	call qword ptr [rip + strcspn_ptr]
	mov byte ptr [rbp + rax - 3440], 0
	cmp byte ptr [rbp - 3440], 0
	je .Lb5258
.Lb4deb:
	lea rdi, [rbp - 3440]
	mov esi, 46
	call qword ptr [rip + strrchr_ptr]
	test rax, rax
	je .Lb4e3f
	mov edx, 4
	mov rdi, rax
	lea rsi, [rip + aSvg]
	mov r15, rax
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .Lb5258
	mov edx, 4
	mov rdi, r15
	lea rsi, [rip + aGif_0]
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .Lb5258
.Lb4e3f:
	cmp dword ptr [r13 + 368748], 23
	jg .Lb5258
	mov rdi, qword ptr [rip + html_current_text_v1003]
	lea rsi, [rbp - 3440]
	lea rdx, [rbp - 1392]
	call resolve_link_url_b83e0
	test eax, eax
	jne .Lb5258
	lea rdi, [rbp - 1392]
	call qword ptr [rip + strlen_ptr]
	mov r15, rax
	mov eax, dword ptr [r13 + 360452]
	lea rcx, [r15 + rax + 1]
	cmp rcx, 163840
	ja .Lb5258
	inc r15
	lea rdi, [r13 + rax + 196612]
	lea rsi, [rbp - 1392]
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [r13 + 360452]
	add r15d, eax
	mov dword ptr [rbp - 64], eax
	mov dword ptr [r13 + 360452], r15d
	cmp eax, -1
	je .Lb5258
	lea rdi, [rbp - 336]
	call qword ptr [rip + strlen_ptr]
	mov r12, rax
	mov eax, r15d
	lea rcx, [r12 + rax + 1]
	cmp rcx, 163840
	ja .Lb5258
	lea rdi, [r13 + 196612]
	inc r12
	lea rsi, [rbp - 336]
	add rdi, rax
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [r13 + 360452]
	add r12d, eax
	mov dword ptr [r13 + 360452], r12d
	cmp eax, -1
	je .Lb5258
	movsxd r15, dword ptr [r13 + 368748]
	mov edx, dword ptr [rbp - 64]
	lea rdi, [rip + html_element_stack_v1003]
	xor esi, esi
	lea ecx, [r15 + 1]
	mov dword ptr [r13 + 368748], ecx
	mov dword ptr [r13 + 4*r15 + 368460], edx
	mov dword ptr [r13 + 4*r15 + 368556], eax
	movsx eax, word ptr [rip + html_current_style_v1003]
	mov dword ptr [r13 + 4*r15 + 368652], eax
	mov r12, qword ptr [rip + html_current_style_v1003]
	call html_break_line_b91b0
	lea r13, [rbp - 368]
	mov esi, 24
	lea rdx, [rip + aPD]
	mov ecx, r15d
	xor eax, eax
	mov rdi, r13
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + html_element_stack_v1003]
	mov rsi, r13
	call html_append_raw_b96f0
	mov r13, qword ptr [rbp - 72]
	mov dword ptr [rip + html_line_width_v1003], 0
	mov qword ptr [rip + html_current_style_v1003], r12
	jmp .Lb4471
	cmp byte ptr [rbp - 51], 0
	jne .Lb5155
	movsxd rax, dword ptr [rip + html_stack_depth_v1003]
	test rax, rax
	je .Lb5155
	shl rax, 5
	lea rcx, [rip + html_element_stack_v1003]
	cmp byte ptr [rax + rcx - 16], 112
	jne .Lb5155
	lea rcx, [rip + html_element_stack_v1003]
	lea rax, [rax + rcx + 16]
	cmp byte ptr [rax - 31], 0
	jne .Lb5155
	call html_close_element_b9b30
	movzx eax, byte ptr [rbp - 52]
.Lb500e:
	cmp al, 108
	jne .Lb5155
	cmp byte ptr [rbp - 51], 105
	jne .Lb5155
	cmp byte ptr [rbp - 50], 0
	jne .Lb5155
	movsxd rax, dword ptr [rip + html_stack_depth_v1003]
	test rax, rax
	jle .Lb5155
	mov rcx, rax
	lea rdx, [rip + html_element_stack_v1003]
	mov r13d, eax
	shl rcx, 5
	lea rcx, [rcx + rdx - 14]
.Lb5050:
	movzx esi, byte ptr [rcx - 2]
	lea edx, [r13 - 1]
	cmp esi, 108
	je .Lb5077
	cmp esi, 111
	je .Lb5067
	cmp esi, 117
	jne .Lb5086
.Lb5067:
	cmp byte ptr [rcx - 1], 108
	jne .Lb5086
	cmp byte ptr [rcx], 0
	jne .Lb5086
	jmp .Lb5155
.Lb5077:
	cmp byte ptr [rcx - 1], 105
	jne .Lb5086
	cmp byte ptr [rcx], 0
	je .Lb563f
.Lb5086:
	test edx, edx
	jle .Lb5155
	add rcx, -32
	mov r13d, edx
	jmp .Lb5050
	cmp byte ptr [rbp - 51], 114
	jne .Lb5155
	cmp byte ptr [rbp - 50], 0
	jne .Lb5155
	cmp dword ptr [rip + html_hidden_depth_v1003], 0
	jne .Lb462e
	cmp dword ptr [rip + html_skip_tag_v1003], 0
	je .Lb50ce
	cmp dword ptr [rip + html_preformatted_depth_v1003], 0
	je .Lb462e
.Lb50ce:
	cmp dword ptr [rip + html_pending_break_v1003], 0
	je .Lb56b2
	lea rdi, [rip + html_element_stack_v1003]
	lea rsi, [rip + data_b4b110]
	call html_apply_text_style_b92b0
	cmp dword ptr [rip + has_html_pending_space_v1003], 0
	jne .Lb570b
	mov rax, qword ptr [rip + html_element_stack_v1003]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .Lb56f5
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + has_html_pending_space_v1003], 1
	jmp .Lb570b
	movzx eax, byte ptr [rbp - 51]
	cmp eax, 104
	je .Lb513c
	cmp eax, 100
	jne .Lb5155
.Lb513c:
	cmp byte ptr [rbp - 50], 0
	jne .Lb5155
	cmp dword ptr [rip + html_pending_break_v1003], 0
	je .Lb5155
	mov dword ptr [rip + html_data_4e83650], 1
.Lb5155:
	cmp byte ptr [rbp - 88], 0
	jne .Lb5349
	movzx eax, byte ptr [rbp - 52]
	cmp eax, 104
	je .Lb5175
	cmp eax, 112
	jne .Lb5184
	cmp byte ptr [rbp - 51], 0
	jne .Lb5184
	jmp .Lb51f1
.Lb5175:
	movzx ecx, byte ptr [rbp - 51]
	mov r13b, 1
	add cl, -49
	cmp cl, 6
	jb .Lb51f4
.Lb5184:
	movzx esi, word ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 52]
	mov edx, 1818386804
	xor ecx, edx
	xor esi, 101
	or esi, ecx
	je .Lb51f1
	xor r13d, r13d
	cmp eax, 111
	je .Lb51a6
	cmp eax, 117
	jne .Lb51f4
.Lb51a6:
	cmp byte ptr [rbp - 51], 108
	jne .Lb51f4
	cmp byte ptr [rbp - 50], 0
	jne .Lb51f4
	movsxd rax, dword ptr [rip + html_stack_depth_v1003]
	test rax, rax
	jle .Lb51f1
	mov rcx, rax
	lea rdx, [rip + html_element_stack_v1003]
	shl rcx, 5
	lea rcx, [rcx + rdx - 14]
	jmp .Lb51db
.Lb51d3:
	add rcx, -32
	dec eax
	jle .Lb51f1
.Lb51db:
	cmp byte ptr [rcx - 2], 108
	jne .Lb51d3
	cmp byte ptr [rcx - 1], 105
	jne .Lb51d3
	cmp byte ptr [rcx], 0
	jne .Lb51d3
	xor r13d, r13d
	jmp .Lb51f4
.Lb51f1:
	mov r13b, 1
.Lb51f4:
	cmp dword ptr [rip + html_pending_break_v1003], 0
	je .Lb5249
	lea rdi, [rip + html_element_stack_v1003]
	lea rsi, [rip + data_b4b110]
	call html_apply_text_style_b92b0
	cmp dword ptr [rip + has_html_pending_space_v1003], 0
	jne .Lb52c7
	mov rax, qword ptr [rip + html_element_stack_v1003]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .Lb52b1
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + has_html_pending_space_v1003], 1
	jmp .Lb52c7
.Lb5249:
	cmp dword ptr [rip + html_line_width_v1003], 0
	sete al
	jmp .Lb52dd
.Lb5258:
	cmp byte ptr [rbp - 336], 0
	je .Lb462e
	lea r15, [rip + html_element_stack_v1003]
	lea r13, [rip + text_a775e1]
	mov edx, 1
	mov rdi, r15
	mov rsi, r13
	call html_add_text_b8b30
	lea r12, [rbp - 336]
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	mov rdi, r15
	mov rsi, r12
	mov rdx, rax
	call html_add_text_b8b30
	mov edx, 1
	mov rdi, r15
	mov rsi, r13
	jmp .Lb451d
.Lb52b1:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.Lb52c7:
	mov al, 1
	mov dword ptr [rip + html_pending_break_v1003], 0
	mov dword ptr [rip + html_line_width_v1003], 0
.Lb52dd:
	and r13b, al
	cmp r13b, 1
	jne .Lb533f
	mov rax, qword ptr [rip + html_element_stack_v1003]
	mov ecx, dword ptr [rax + 196608]
	test rcx, rcx
	je .Lb533f
	cmp dword ptr [rip + has_html_pending_space_v1003], 0
	jne .Lb5335
	cmp ecx, 196512
	jb .Lb531f
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + has_html_pending_space_v1003], 1
	jmp .Lb5335
.Lb531f:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.Lb5335:
	mov dword ptr [rip + html_line_width_v1003], 1
.Lb533f:
	mov dword ptr [rip + html_data_4e83650], 0
.Lb5349:
	cmp dword ptr [rbp - 80], 0
	jne .Lb462e
	movsxd r13, dword ptr [rip + html_stack_depth_v1003]
	cmp r13, 383
	jg .Lb462e
	lea eax, [r13 + 1]
	shl r13, 5
	vxorps xmm0, xmm0, xmm0
	mov esi, 12
	lea rdx, [rip + aS]
	lea rcx, [rbp - 52]
	mov dword ptr [rip + html_stack_depth_v1003], eax
	lea rax, [rip + html_element_stack_v1003]
	lea rdi, [r13 + rax + 16]
	vmovups ymmword ptr [r13 + rax + 16], ymm0
	xor eax, eax
	mov qword ptr [rbp - 80], rdi
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov rax, qword ptr [rip + html_current_style_v1003]
	lea rcx, [rip + html_element_stack_v1003]
	mov qword ptr [r13 + rcx + 40], rax
	mov eax, dword ptr [rbp - 64]
	mov byte ptr [r13 + rcx + 34], al
	lea r13, [rbp - 52]
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	lea rdi, [rip + aScriptStyleTem]
	mov rsi, r13
	mov qword ptr [rbp - 64], rax
	call qword ptr [rip + strstr_ptr]
	lea r13, [rip + aScriptStyleTem]
	test rax, rax
	jne .Lb5489
.Lb53f7:
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aHidden]
	lea rcx, [rbp - 6512]
	call html_get_attribute_b9d70
	mov ecx, 1
	test eax, eax
	jne .Lb549b
	lea r13, [rbp - 6512]
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aAriaHidden]
	mov rcx, r13
	call html_get_attribute_b9d70
	test eax, eax
	je .Lb5638
	mov rdi, r13
	lea rsi, [rip + aTrue]
	.byte 0x67,0xe8,0xa7,0xe5,0xfb,0xff
	xor ecx, ecx
	test eax, eax
	sete cl
	jmp .Lb549b
.Lb5462:
	mov rcx, qword ptr [rbp - 64]
	movzx ecx, byte ptr [rax + rcx]
	test cl, -33
	je .Lb5496
.Lb546f:
	add rax, qword ptr [rbp - 64]
	lea rsi, [rbp - 52]
	mov rdi, rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lb53f7
.Lb5489:
	cmp rax, r13
	je .Lb5462
	cmp byte ptr [rax - 1], 32
	je .Lb5462
	jmp .Lb546f
.Lb5496:
	mov ecx, 1
.Lb549b:
	lea r13, [rbp - 3440]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 64], ecx
	mov r8d, 512
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aStyle]
	mov rcx, r13
	vmovups ymmword ptr [rbp - 2960], ymm0
	vmovups ymmword ptr [rbp - 2992], ymm0
	vmovups ymmword ptr [rbp - 3024], ymm0
	vmovups ymmword ptr [rbp - 3056], ymm0
	vmovups ymmword ptr [rbp - 3088], ymm0
	vmovups ymmword ptr [rbp - 3120], ymm0
	vmovups ymmword ptr [rbp - 3152], ymm0
	vmovups ymmword ptr [rbp - 3184], ymm0
	vmovups ymmword ptr [rbp - 3216], ymm0
	vmovups ymmword ptr [rbp - 3248], ymm0
	vmovups ymmword ptr [rbp - 3280], ymm0
	vmovups ymmword ptr [rbp - 3312], ymm0
	vmovups ymmword ptr [rbp - 3344], ymm0
	vmovups ymmword ptr [rbp - 3376], ymm0
	vmovups ymmword ptr [rbp - 3408], ymm0
	vmovups ymmword ptr [rbp - 3440], ymm0
	vzeroupper
	call html_get_attribute_b9d70
	mov rdi, r13
	lea r13, [rip + sys_strcasestr]
	lea rsi, [rip + aDisplayNone]
	call r13
	mov rdi, qword ptr [rbp - 80]
	test rax, rax
	jne .Lb59cf
	lea rdi, [rbp - 3440]
	lea rsi, [rip + aDisplayNone_0]
	call r13
	mov rdi, qword ptr [rbp - 80]
	test rax, rax
	jne .Lb59cf
	lea rdi, [rbp - 3440]
	lea rsi, [rip + aVisibilityHidd]
	call r13
	mov rdi, qword ptr [rbp - 80]
	test rax, rax
	jne .Lb59cf
	mov rax, qword ptr [rip + html_element_stack_v1003]
	cmp dword ptr [rax + 370036], 0
	je .Lb59c8
	mov eax, dword ptr [rbp - 64]
	test eax, eax
	jne .Lb59cb
	lea r13, [rbp - 52]
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	lea rdi, [rip + aNavHeaderFoote]
	mov rsi, r13
	mov qword ptr [rbp - 88], rax
	call qword ptr [rip + strstr_ptr]
	mov r13b, 1
	test rax, rax
	je .Lb5777
	mov dword ptr [rbp - 64], 0
	jmp .Lb5624
.Lb55f9:
	mov rcx, qword ptr [rbp - 88]
	movzx ecx, byte ptr [rax + rcx]
	test cl, -33
	je .Lb5780
.Lb560a:
	add rax, qword ptr [rbp - 88]
	lea rsi, [rbp - 52]
	mov rdi, rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Lb578a
.Lb5624:
	lea rcx, [rip + aNavHeaderFoote]
	cmp rax, rcx
	je .Lb55f9
	cmp byte ptr [rax - 1], 32
	je .Lb55f9
	jmp .Lb560a
.Lb5638:
	xor ecx, ecx
	jmp .Lb549b
.Lb563f:
	cmp eax, r13d
	jl .Lb5155
.Lb5648:
	call html_close_element_b9b30
	cmp dword ptr [rip + html_stack_depth_v1003], r13d
	jge .Lb5648
	jmp .Lb5155
.Lb565b:
	cmp dword ptr [rip + html_line_width_v1003], 0
	jne .Lb5764
	mov rax, qword ptr [rip + html_element_stack_v1003]
	mov ecx, dword ptr [rax + 196608]
	test rcx, rcx
	je .Lb5764
	cmp dword ptr [rip + has_html_pending_space_v1003], 0
	jne .Lb575a
	cmp ecx, 196512
	jae .Lb5746
.Lb5697:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
	jmp .Lb575a
.Lb56b2:
	cmp dword ptr [rip + html_line_width_v1003], 0
	jne .Lb5764
	jmp .Lb571f
.Lb56c1:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.Lb56d7:
	mov r13, qword ptr [rbp - 72]
	mov qword ptr [rip + html_pending_break_v1003], 0
	mov dword ptr [rip + html_line_width_v1003], 0
	jmp .Lb4471
.Lb56f5:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.Lb570b:
	mov dword ptr [rip + html_pending_break_v1003], 0
	mov dword ptr [rip + html_line_width_v1003], 0
.Lb571f:
	mov rax, qword ptr [rip + html_element_stack_v1003]
	mov ecx, dword ptr [rax + 196608]
	test rcx, rcx
	je .Lb5764
	cmp dword ptr [rip + has_html_pending_space_v1003], 0
	jne .Lb575a
	cmp ecx, 196512
	jb .Lb5697
.Lb5746:
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + has_html_pending_space_v1003], 1
.Lb575a:
	mov dword ptr [rip + html_line_width_v1003], 1
.Lb5764:
	mov r13, qword ptr [rbp - 72]
	mov dword ptr [rip + html_data_4e83650], 0
	jmp .Lb4471
.Lb5777:
	mov dword ptr [rbp - 64], 0
	jmp .Lb578a
.Lb5780:
	mov dword ptr [rbp - 64], 1
	xor r13d, r13d
.Lb578a:
	vxorps xmm0, xmm0, xmm0
	mov r8d, 512
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aClass]
	lea rcx, [rbp - 1392]
	vmovups ymmword ptr [rbp - 912], ymm0
	vmovups ymmword ptr [rbp - 944], ymm0
	vmovups ymmword ptr [rbp - 976], ymm0
	vmovups ymmword ptr [rbp - 1008], ymm0
	vmovups ymmword ptr [rbp - 1040], ymm0
	vmovups ymmword ptr [rbp - 1072], ymm0
	vmovups ymmword ptr [rbp - 1104], ymm0
	vmovups ymmword ptr [rbp - 1136], ymm0
	vmovups ymmword ptr [rbp - 1168], ymm0
	vmovups ymmword ptr [rbp - 1200], ymm0
	vmovups ymmword ptr [rbp - 1232], ymm0
	vmovups ymmword ptr [rbp - 1264], ymm0
	vmovups ymmword ptr [rbp - 1296], ymm0
	vmovups ymmword ptr [rbp - 1328], ymm0
	vmovups ymmword ptr [rbp - 1360], ymm0
	vmovups ymmword ptr [rbp - 1392], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovups ymmword ptr [rbp - 272], ymm0
	vmovups ymmword ptr [rbp - 304], ymm0
	vmovups ymmword ptr [rbp - 336], ymm0
	vzeroupper
	call html_get_attribute_b9d70
	mov r8d, 128
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aId]
	lea rcx, [rbp - 336]
	call html_get_attribute_b9d70
	test r13b, r13b
	je .Lb58e6
	lea r13, [rip + html_pointer_a39510]
	mov qword ptr [rbp - 64], 0
.Lb5883:
	mov rsi, qword ptr [r13]
	lea rax, [rip + sys_strcasestr]
	lea rdi, [rbp - 1392]
	mov qword ptr [rbp - 88], r13
	mov r13, rsi
	call rax
	test rax, rax
	jne .Lb58df
	lea rdi, [rbp - 336]
	mov rsi, r13
	.byte 0x67,0xe8,0xed,0xe1,0xfb,0xff
	mov r13, qword ptr [rbp - 88]
	test rax, rax
	jne .Lb58d2
	mov rcx, qword ptr [rbp - 64]
	add r13, 8
	cmp rcx, 22
	lea rcx, [rcx + 1]
	mov qword ptr [rbp - 64], rcx
	jbe .Lb5883
.Lb58d2:
	xor ecx, ecx
	test rax, rax
	setne cl
	mov dword ptr [rbp - 64], ecx
	jmp .Lb58e6
.Lb58df:
	mov dword ptr [rbp - 64], 1
.Lb58e6:
	lea r13, [rbp - 6512]
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aRole]
	mov rcx, r13
	call html_get_attribute_b9d70
	mov rdi, r13
	lea rsi, [rip + aNavigation]
	.byte 0x67,0xe8,0xe8,0xe0,0xfb,0xff
	test eax, eax
	je .Lb5958
	mov rdi, r13
	lea rsi, [rip + aBanner]
	.byte 0x67,0xe8,0xd4,0xe0,0xfb,0xff
	test eax, eax
	je .Lb5958
	mov rdi, r13
	lea rsi, [rip + aContentinfo]
	.byte 0x67,0xe8,0xc0,0xe0,0xfb,0xff
	test eax, eax
	je .Lb5958
	mov rdi, r13
	lea rsi, [rip + aComplementary]
	.byte 0x67,0xe8,0xac,0xe0,0xfb,0xff
	test eax, eax
	jne .Lb595f
.Lb5958:
	mov dword ptr [rbp - 64], 1
.Lb595f:
	mov eax, dword ptr [rip + html_skip_tag_v1003]
	lea r13, [rip + sys_strcasestr]
	cmp eax, 2
	je .Lb59aa
	mov rdi, qword ptr [rbp - 80]
	cmp eax, 1
	jne .Lb59c8
	mov eax, dword ptr [rbp - 52]
	movzx edx, byte ptr [rbp - 48]
	mov ecx, 1852399981
	xor eax, ecx
	or edx, eax
	je .Lb59be
	lea rdi, [rbp - 6512]
	lea rsi, [rip + aMain_0]
	.byte 0x67,0xe8,0x60,0xe0,0xfb,0xff
	mov rdi, qword ptr [rbp - 80]
	test eax, eax
	jne .Lb59c8
	jmp .Lb59be
.Lb59aa:
	mov rdi, qword ptr [rbp - 80]
	movabs rax, 28548146874577505
	cmp qword ptr [rbp - 52], rax
	jne .Lb59c8
.Lb59be:
	mov byte ptr [rdi + 13], 1
	inc dword ptr [rip + html_preformatted_depth_v1003]
.Lb59c8:
	mov eax, dword ptr [rbp - 64]
.Lb59cb:
	test eax, eax
	je .Lb59d9
.Lb59cf:
	mov byte ptr [rdi + 12], 1
	inc dword ptr [rip + html_hidden_depth_v1003]
.Lb59d9:
	movzx eax, byte ptr [rbp - 52]
	cmp eax, 104
	jne .Lb5a0e
	movzx ecx, byte ptr [rbp - 51]
	lea edx, [rcx - 49]
	cmp dl, 5
	ja .Lb5a0e
	cmp byte ptr [rbp - 50], 0
	jne .Lb5a0e
	mov edx, ecx
	add ecx, -48
	mov esi, 3
	mov byte ptr [rdi + 14], 1
	cmp dl, 51
	cmovae ecx, esi
	mov dword ptr [rip + html_int_4e83668], ecx
.Lb5a0e:
	mov rcx, qword ptr [rbp - 52]
	mov r8, qword ptr [rbp - 49]
	movabs rdx, 8031450216528833634
	movabs rsi, 28556994708335459
	xor rcx, rdx
	xor r8, rsi
	or r8, rcx
	je .Lb5a98
	mov rcx, qword ptr [rbp - 52]
	mov r8, qword ptr [rbp - 49]
	movabs rdx, 7598822034862729574
	movabs rsi, 31084746153943395
	xor rcx, rdx
	xor r8, rsi
	or r8, rcx
	je .Lb5a98
	cmp dword ptr [rbp - 52], 6648432
	je .Lb5aab
.Lb5a65:
	cmp eax, 98
	jne .Lb5aba
.Lb5a6a:
	cmp byte ptr [rbp - 51], 0
	je .Lb5b28
	mov ecx, dword ptr [rbp - 52]
	mov r8d, dword ptr [rbp - 49]
	mov edx, 1869771891
	mov esi, 6778479
	xor ecx, edx
	xor r8d, esi
	or r8d, ecx
	jne .Lb5b2f
	jmp .Lb5b28
.Lb5a98:
	mov byte ptr [rdi + 15], 1
	inc dword ptr [rip + html_list_depths_v1003]
	cmp dword ptr [rbp - 52], 6648432
	jne .Lb5a65
.Lb5aab:
	mov byte ptr [rdi + 16], 1
	inc dword ptr [rip + html_data_4e83670]
	cmp eax, 98
	je .Lb5a6a
.Lb5aba:
	mov ecx, dword ptr [rbp - 52]
	mov r8d, dword ptr [rbp - 49]
	mov edx, 1869771891
	mov esi, 6778479
	xor ecx, edx
	xor r8d, esi
	or r8d, ecx
	je .Lb5af5
	lea ecx, [rax - 100]
	cmp ecx, 16
	ja .Lb5b2f
	lea rdx, [rip + jpt_B5AEB]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	cmp byte ptr [rbp - 51], 116
	je .Lb5b22
	jmp .Lb5b2f
.Lb5af5:
	mov byte ptr [rip + html_data_4e8363e], 1
	cmp eax, 101
	je .Lb5b0e
	cmp eax, 105
	jne .Lb5b2f
	cmp byte ptr [rbp - 51], 0
	jne .Lb5b2f
	jmp .Lb5b53
.Lb5b0e:
	cmp byte ptr [rbp - 51], 109
	jne .Lb5b2f
	cmp byte ptr [rbp - 50], 0
	je .Lb5b53
	jmp .Lb5b2f
	cmp byte ptr [rbp - 51], 104
	jne .Lb5b2f
.Lb5b22:
	cmp byte ptr [rbp - 50], 0
	jne .Lb5b2f
.Lb5b28:
	mov byte ptr [rip + html_data_4e8363e], 1
.Lb5b2f:
	mov ecx, dword ptr [rbp - 52]
	movzx esi, byte ptr [rbp - 48]
	mov edx, 1702127971
	xor ecx, edx
	or esi, ecx
	je .Lb5b53
	cmp dword ptr [rbp - 52], 7496054
	je .Lb5b53
	cmp dword ptr [rbp - 52], 7235172
	jne .Lb5b5a
.Lb5b53:
	mov byte ptr [rip + html_data_4e8363f], 1
.Lb5b5a:
	cmp eax, 108
	je .Lb5b91
	cmp eax, 111
	je .Lb5b6d
	cmp eax, 117
	jne .Lb5c35
.Lb5b6d:
	cmp byte ptr [rbp - 51], 108
	jne .Lb5c35
	cmp byte ptr [rbp - 50], 0
	jne .Lb5c35
	cmp eax, 111
	sete al
	inc al
	mov byte ptr [rdi + 17], al
	jmp .Lb5c35
.Lb5b91:
	cmp byte ptr [rbp - 51], 105
	jne .Lb5c35
	cmp byte ptr [rbp - 50], 0
	jne .Lb5c35
	cmp dword ptr [rip + html_hidden_depth_v1003], 0
	jne .Lb5c35
	cmp dword ptr [rip + html_skip_tag_v1003], 0
	je .Lb5bc4
	cmp dword ptr [rip + html_preformatted_depth_v1003], 0
	je .Lb5c35
.Lb5bc4:
	mov eax, dword ptr [rip + html_stack_depth_v1003]
	cmp eax, 2
	jl .Lb5c25
	add eax, -2
	lea rdx, [rip + html_element_stack_v1003]
	lea rcx, [rax + 1]
	shl rax, 5
	lea rax, [rax + rdx + 36]
.Lb5be6:
	movzx edx, byte ptr [rax - 3]
	test edx, edx
	jne .Lb5bf9
	add rax, -32
	dec rcx
	jg .Lb5be6
	jmp .Lb5c25
.Lb5bf9:
	cmp edx, 2
	jne .Lb5c25
	mov ecx, dword ptr [rax]
	mov esi, 16
	lea rdi, [rip + html_list_marker_text_v1003]
	lea rdx, [rip + aD_1]
	inc ecx
	mov word ptr [rax], cx
	movsx ecx, cx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	jmp .Lb5c35
.Lb5c25:
	mov byte ptr [rip + html_byte_4e83676], 0
	mov word ptr [rip + html_list_marker_text_v1003], 8237
.Lb5c35:
	cmp byte ptr [rbp - 3440], 0
	je .Lb5cac
	lea rdi, [rbp - 3440]
.Lb5c45:
	lea rsi, [rip + aColor]
	call r13
	test rax, rax
	je .Lb5cac
	lea rcx, [rbp - 3440]
	cmp rax, rcx
	je .Lb5c7a
	movzx ecx, byte ptr [rax - 1]
	cmp rcx, 59
	ja .Lb5c91
	movabs rdx, 576460773778259968
	bt rdx, rcx
	jae .Lb5c91
.Lb5c7a:
	lea rdi, [rax + 6]
.Lb5c7e:
	movzx ecx, byte ptr [rdi - 1]
	cmp ecx, 32
	jne .Lb5c8c
	inc rdi
	jmp .Lb5c7e
.Lb5c8c:
	cmp ecx, 58
	je .Lb5c9a
.Lb5c91:
	add rax, 5
	mov rdi, rax
	jmp .Lb5c45
.Lb5c9a:
	call css_parse_color_ba000
	test eax, eax
	je .Lb5cac
	lea r13, [rbp - 6512]
	jmp .Lb5cf0
.Lb5cac:
	mov eax, dword ptr [rbp - 52]
	movzx edx, byte ptr [rbp - 48]
	mov ecx, 1953394534
	lea r13, [rbp - 6512]
	xor eax, ecx
	or edx, eax
	jne .Lb5cf6
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aColor]
	mov rcx, r13
	call html_get_attribute_b9d70
	test eax, eax
	je .Lb5cf6
	mov rdi, r13
	call css_parse_color_ba000
	test eax, eax
	je .Lb5cf6
.Lb5cf0:
	mov dword ptr [rip + html_data_4e83640], eax
.Lb5cf6:
	cmp byte ptr [rbp - 52], 97
	jne .Lb462e
	cmp byte ptr [rbp - 51], 0
	jne .Lb462e
	mov r8d, 2048
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rip + aHref]
	mov rcx, r13
	call html_get_attribute_b9d70
	test eax, eax
	je .Lb462e
	mov rdi, qword ptr [rip + html_current_text_v1003]
	mov rsi, r13
	lea rdx, [rbp - 4464]
	call resolve_link_url_b83e0
	test eax, eax
	jne .Lb462e
	mov r12, qword ptr [rip + html_element_stack_v1003]
	mov eax, dword ptr [rip + html_hidden_depth_v1003]
	cmp dword ptr [r12 + 368456], 1999
	jg .Lb5e32
	test eax, eax
	jne .Lb462e
	mov r13d, dword ptr [rip + html_skip_tag_v1003]
	mov r15d, dword ptr [rip + html_preformatted_depth_v1003]
	test r13d, r13d
	setne cl
	test r15d, r15d
	sete dl
	xor eax, eax
	test cl, dl
	jne .Lb5e47
	lea rdi, [rbp - 4464]
	call qword ptr [rip + strlen_ptr]
	mov ecx, dword ptr [r12 + 360452]
	mov rsi, rax
	lea rdx, [rax + rcx + 1]
	mov eax, r15d
	cmp rdx, 163840
	ja .Lb5e47
	mov r15, rsi
	lea rdi, [r12 + rcx + 196612]
	lea rsi, [rbp - 4464]
	inc r15
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [r12 + 360452]
	add r15d, eax
	mov dword ptr [r12 + 360452], r15d
	cmp eax, -1
	je .Lb5e2c
	movsxd rcx, dword ptr [r12 + 368456]
	mov r13, qword ptr [rbp - 72]
	mov dword ptr [r12 + 4*rcx + 360456], eax
	mov eax, dword ptr [r12 + 368456]
	lea ecx, [rax + 1]
	mov dword ptr [r12 + 368456], ecx
	mov word ptr [rip + html_current_style_v1003], ax
	jmp .Lb4471
.Lb5e2c:
	mov eax, dword ptr [rip + html_hidden_depth_v1003]
.Lb5e32:
	test eax, eax
	jne .Lb462e
	mov r13d, dword ptr [rip + html_skip_tag_v1003]
	mov eax, dword ptr [rip + html_preformatted_depth_v1003]
.Lb5e47:
	test r13d, r13d
	je .Lb5e54
	test eax, eax
	je .Lb462e
.Lb5e54:
	mov dword ptr [r12 + 370032], 1
	jmp .Lb462e
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb5e70:
	vzeroupper
	call html_close_element_b9b30
.Lb5e78:
	cmp dword ptr [rip + html_stack_depth_v1003], 0
	jne .Lb5e70
	cmp dword ptr [rip + html_pending_break_v1003], 0
	lea rbx, [rip + web_page_output_v1003]
	je .Lb5f06
	lea rdi, [rip + html_element_stack_v1003]
	lea rsi, [rip + data_b4b110]
	vzeroupper
	call html_apply_text_style_b92b0
	cmp dword ptr [rip + has_html_pending_space_v1003], 0
	jne .Lb5ef2
	mov rax, qword ptr [rip + html_element_stack_v1003]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .Lb5edc
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + has_html_pending_space_v1003], 1
	jmp .Lb5ef2
.Lb5edc:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.Lb5ef2:
	mov dword ptr [rip + html_pending_break_v1003], 0
	mov dword ptr [rip + html_line_width_v1003], 0
.Lb5f06:
	mov dword ptr [rip + html_data_4e83650], 0
.Lb5f10:
	mov eax, dword ptr [rip + web_page_text_length_v1003]
	test eax, eax
	je .Lb5f3b
	mov ecx, eax
	dec ecx
	je .Lb5f3b
	cmp byte ptr [rcx + rbx], 10
	jne .Lb5f3b
	add eax, -2
	cmp byte ptr [rax + rbx], 10
	jne .Lb5f3b
	mov dword ptr [rip + web_page_text_length_v1003], ecx
	mov byte ptr [rcx + rbx], 0
	jmp .Lb5f10
.Lb5f3b:
	add rsp, 6472
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size layout_html_page_b4250, . - layout_html_page_b4250
.endif

// Checks whether a buffer is valid UTF-8.
.ifndef FROM_C_is_valid_utf8_b8a80
	.section .text.is_valid_utf8_b8a80,"ax",@progbits
	.globl is_valid_utf8_b8a80
	.type is_valid_utf8_b8a80,@function
is_valid_utf8_b8a80:
	mov eax, 1
	test rsi, rsi
	je .Lb8b2d
	xor ecx, ecx
.Lb8a90:
	movzx r8d, byte ptr [rdi + rcx]
	mov edx, 0
	test r8b, r8b
	jns .Lb8af0
	mov edx, r8d
	and edx, -32
	cmp edx, 192
	jne .Lb8aba
	mov edx, 1
	cmp r8b, -62
	jae .Lb8af0
	jmp .Lb8b2b
.Lb8aba:
	mov r9d, r8d
	mov edx, 2
	and r9d, -16
	cmp r9d, 224
	je .Lb8af0
	and r8d, -8
	mov edx, 3
	cmp r8d, 240
	jne .Lb8b2b
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb8af0:
	inc rcx
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb8b00:
	add edx, -1
	jae .Lb8b20
	cmp rcx, rsi
	jae .Lb8b20
	cmp byte ptr [rdi + rcx], -64
	lea rcx, [rcx + 1]
	jl .Lb8b00
	jmp .Lb8b2b
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb8b20:
	cmp rcx, rsi
	jb .Lb8a90
	jmp .Lb8b2d
.Lb8b2b:
	xor eax, eax
.Lb8b2d:
	ret
	int3
	int3
	.size is_valid_utf8_b8a80, . - is_valid_utf8_b8a80
.endif

// Adds text to the page, collapsing white space.
.ifndef FROM_C_html_add_text_b8b30
	.section .text.html_add_text_b8b30,"ax",@progbits
	.globl html_add_text_b8b30
	.type html_add_text_b8b30,@function
html_add_text_b8b30:
	cmp dword ptr [rdi + 12340], 0
	je .Lb8b3a
	ret
.Lb8b3a:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	cmp dword ptr [rdi + 12344], 0
	mov rbx, rdx
	mov r12, rsi
	mov r15, rdi
	je .Lb8b6b
	cmp dword ptr [r15 + 12348], 0
	je .Lb91a0
.Lb8b6b:
	cmp dword ptr [r15 + 12336], 0
	setne al
	test rbx, rbx
	sete cl
	or cl, al
	jne .Lb91a0
	movabs rdx, 4294980096
	xor r14d, r14d
	mov qword ptr [rbp - 56], r12
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb8ba0:
	movzx r13d, byte ptr [r12 + r14]
	cmp r13, 32
	ja .Lb8c8e
	bt rdx, r13
	jae .Lb8c00
	cmp dword ptr [r15 + 12360], 0
	je .Lb8c70
	and r13b, 46
	cmp r13b, 12
	je .Lb8ef0
	cmp dword ptr [r15 + 12324], 0
	je .Lb8cf5
	cmp dword ptr [r15 + 12336], 0
	jne .Lb8ef0
	jmp .Lb8e69
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb8c00:
	cmp r13, 10
	jne .Lb8c8e
	cmp dword ptr [r15 + 12360], 0
	je .Lb8c70
	cmp dword ptr [r15 + 12324], 0
	je .Lb8ee0
	mov rdi, r15
	lea rsi, [rip + data_b4b110]
	call html_apply_text_style_b92b0
	cmp dword ptr [r15 + 12336], 0
	jne .Lb8ec0
	mov rax, qword ptr [r15]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .Lb8eaa
	mov dword ptr [rax + 370032], 1
	mov dword ptr [r15 + 12336], 1
	jmp .Lb8ec0
	nop
.Lb8c70:
	cmp dword ptr [r15 + 12324], 0
	je .Lb8ef0
	mov dword ptr [r15 + 12328], 1
	jmp .Lb8ef0
.Lb8c8e:
	cmp r13b, 32
	setb al
	cmp r13d, 127
	sete cl
	or cl, al
	jne .Lb8ef0
	cmp r13d, 194
	jne .Lb8d0e
	lea rax, [r14 + 1]
	cmp rax, rbx
	jae .Lb8f36
	movzx ecx, byte ptr [r12 + rax]
	cmp ecx, 173
	je .Lb8ef3
	cmp ecx, 160
	jne .Lb8f36
	cmp dword ptr [r15 + 12324], 0
	je .Lb8ef3
	mov dword ptr [r15 + 12328], 1
	jmp .Lb8ef3
.Lb8cf5:
	movsxd rax, dword ptr [r15 + 12352]
	test rax, rax
	je .Lb8d53
	lea rcx, [rip + html_pointer_a394f0]
	mov r12, qword ptr [rcx + 8*rax]
	jmp .Lb8d6a
.Lb8d0e:
	cmp r13b, -16
	jb .Lb8dbe
	inc r14
	cmp rbx, r14
	mov rax, r14
	cmova rax, rbx
	dec rax
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb8d30:
	cmp r14, rbx
	jae .Lb8ef3
	cmp byte ptr [r12 + r14], -64
	lea rcx, [r14 + 1]
	mov r14, rcx
	jl .Lb8d30
	add rcx, -2
	mov rax, rcx
	jmp .Lb8ef3
.Lb8d53:
	lea r12, [r15 + 12364]
	lea rax, [rip + html_text_aa33b4]
	cmp byte ptr [r12], 0
	cmove r12, rax
.Lb8d6a:
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	cmp dword ptr [r15 + 12336], 0
	movabs rdx, 4294980096
	jne .Lb8e39
	mov rcx, qword ptr [r15]
	mov r13, rax
	mov edi, dword ptr [rcx + 196608]
	lea rax, [rax + rdi - 196513]
	cmp rax, -196610
	ja .Lb8e08
	mov dword ptr [rcx + 370032], 1
	mov dword ptr [r15 + 12336], 1
	jmp .Lb8e39
.Lb8dbe:
	cmp r13d, 239
	je .Lb8f07
	cmp r13d, 226
	jne .Lb8f36
	lea rax, [r14 + 2]
	cmp rax, rbx
	jae .Lb8f36
	xor ecx, ecx
	cmp cl, byte ptr [r12 + r14 + 1]
	jno .Lb8f36
	movzx ecx, byte ptr [r12 + rax]
	add cl, 117
	cmp cl, 5
	jb .Lb8ef3
	jmp .Lb8f36
.Lb8e08:
	mov rsi, r12
	add rdi, rcx
	mov rdx, r13
	mov r12, rcx
	call qword ptr [rip + memcpy_ptr]
	add r13d, dword ptr [r12 + 196608]
	movabs rdx, 4294980096
	mov dword ptr [r12 + 196608], r13d
	mov byte ptr [r12 + r13], 0
.Lb8e39:
	mov r12, qword ptr [rbp - 56]
	mov byte ptr [r15 + 12364], 0
	mov qword ptr [r15 + 12324], 1
	mov dword ptr [r15 + 12332], 0
	cmp dword ptr [r15 + 12336], 0
	jne .Lb8ef0
.Lb8e69:
	mov rax, qword ptr [r15]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .Lb8e92
.Lb8e7b:
	mov dword ptr [rax + 370032], 1
	mov dword ptr [r15 + 12336], 1
	jmp .Lb8ef0
.Lb8e92:
	mov byte ptr [rax + rcx], 32
.Lb8e96:
	mov ecx, dword ptr [rax + 196608]
	inc ecx
.Lb8e9e:
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
	jmp .Lb8ef0
.Lb8eaa:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.Lb8ec0:
	movabs rdx, 4294980096
	mov dword ptr [r15 + 12324], 0
	mov dword ptr [r15 + 12332], 0
.Lb8ee0:
	mov dword ptr [r15 + 12328], 0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lb8ef0:
	mov rax, r14
.Lb8ef3:
	inc rax
	mov r14, rax
	cmp rax, rbx
	jb .Lb8ba0
	jmp .Lb91a0
.Lb8f07:
	lea rax, [r14 + 2]
	cmp rax, rbx
	jae .Lb8f36
	movzx ecx, byte ptr [r12 + r14 + 1]
	cmp ecx, 187
	je .Lb8f2f
	cmp ecx, 184
	jne .Lb8f36
	cmp byte ptr [r12 + rax], -112
	jl .Lb8ef3
	jmp .Lb8f36
.Lb8f2f:
	cmp byte ptr [r12 + rax], -65
	je .Lb8ef3
.Lb8f36:
	cmp dword ptr [r15 + 12324], 0
	je .Lb8fa9
	cmp dword ptr [r15 + 12328], 0
	je .Lb9107
	mov rax, qword ptr [r15 + 12316]
	mov ecx, 65535
	cmp word ptr [r15 + 12308], ax
	mov rdx, rax
	cmove ecx, eax
	shr rdx, 32
	mov word ptr [rbp - 48], cx
	xor ecx, ecx
	cmp dword ptr [r15 + 12312], edx
	cmovne edx, ecx
	mov dword ptr [rbp - 44], edx
	test eax, 16711680
	je .Lb8f91
	cmp byte ptr [r15 + 12310], 0
	setne cl
.Lb8f91:
	shr rax, 24
	mov byte ptr [rbp - 46], cl
	test al, al
	je .Lb8fc5
	cmp byte ptr [r15 + 12311], 0
	setne al
	jmp .Lb8fc7
.Lb8fa9:
	movsxd rax, dword ptr [r15 + 12352]
	test rax, rax
	je .Lb9014
	lea rcx, [rip + html_pointer_a394f0]
	mov r12, qword ptr [rcx + 8*rax]
	jmp .Lb904d
.Lb8fc5:
	xor eax, eax
.Lb8fc7:
	mov rdi, r15
	lea rsi, [rbp - 48]
	mov byte ptr [rbp - 45], al
	call html_apply_text_style_b92b0
	cmp dword ptr [r15 + 12336], 0
	jne .Lb90ab
	mov rax, qword ptr [r15]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .Lb9095
	mov dword ptr [rax + 370032], 1
	mov dword ptr [r15 + 12336], 1
	jmp .Lb90ab
.Lb9014:
	lea r12, [r15 + 12364]
	cmp byte ptr [r12], 0
	jne .Lb904d
	cmp dword ptr [r15 + 12360], 0
	lea r12, [rip + html_text_aa33b4]
	jne .Lb904d
	cmp dword ptr [r15 + 12356], 0
	lea r12, [rip + html_text_a87d83]
	lea rax, [rip + byte_a816a4]
	cmove r12, rax
.Lb904d:
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	cmp dword ptr [r15 + 12336], 0
	jne .Lb90e5
	mov rdx, qword ptr [r15]
	mov edi, dword ptr [rdx + 196608]
	lea rcx, [rax + rdi - 196513]
	cmp rcx, -196610
	ja .Lb90b8
	mov dword ptr [rdx + 370032], 1
	mov dword ptr [r15 + 12336], 1
	jmp .Lb90e5
.Lb9095:
	mov byte ptr [rax + rcx], 32
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.Lb90ab:
	mov dword ptr [r15 + 12328], 0
	jmp .Lb9107
.Lb90b8:
	mov rsi, r12
	add rdi, rdx
	mov qword ptr [rbp - 64], rdx
	mov rdx, rax
	mov r12, rax
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rbp - 64]
	add r12d, dword ptr [rax + 196608]
	mov dword ptr [rax + 196608], r12d
	mov byte ptr [rax + r12], 0
.Lb90e5:
	mov r12, qword ptr [rbp - 56]
	mov byte ptr [r15 + 12364], 0
	mov qword ptr [r15 + 12324], 1
	mov dword ptr [r15 + 12332], 0
.Lb9107:
	mov rdi, r15
	lea rsi, [r15 + 12308]
	call html_apply_text_style_b92b0
	mov rax, qword ptr [r15]
	mov ecx, dword ptr [r15 + 12336]
	cmp r13d, 123
	jne .Lb9164
	movabs rdx, 4294980096
	test ecx, ecx
	jne .Lb8ef0
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196510
	jae .Lb8e7b
	mov byte ptr [rax + rcx + 2], 125
	mov word ptr [rax + rcx], 31611
	mov ecx, dword ptr [rax + 196608]
	add ecx, 3
	jmp .Lb8e9e
.Lb9164:
	movabs rdx, 4294980096
	test ecx, ecx
	jne .Lb8ef0
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jae .Lb8e7b
	movzx edx, byte ptr [r12 + r14]
	mov byte ptr [rax + rcx], dl
	movabs rdx, 4294980096
	jmp .Lb8e96
.Lb91a0:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size html_add_text_b8b30, . - html_add_text_b8b30
.endif

// Decodes HTML character references.
.ifndef FROM_C_html_decode_entities_b9780
	.section .text.html_decode_entities_b9780,"ax",@progbits
	.globl html_decode_entities_b9780
	.type html_decode_entities_b9780,@function
html_decode_entities_b9780:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r15, rdx
	mov qword ptr [rbp - 88], rdx
	test rsi, rsi
	je .Lb9b15
	mov r15, qword ptr [rbp - 88]
	mov r12, rsi
	mov r13, rdi
	xor ecx, ecx
	mov r10d, 4294967295
	lea r11, [rbp - 44]
	movabs rbx, 1729382536083144704
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb97d0:
	movzx eax, byte ptr [r13 + rcx]
	lea r14, [rcx + 1]
	cmp al, 38
	jne .Lb9900
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 96], r14
	cmp r14, r12
	jae .Lb9a00
	mov rcx, qword ptr [rbp - 64]
	mov eax, 2
	lea rsi, [r13 + rcx]
	lea r14, [rcx + 1]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb9810:
	movzx ecx, byte ptr [r13 + r14]
	cmp rcx, 60
	ja .Lb9822
	bt rbx, rcx
	jb .Lb9840
.Lb9822:
	inc r14
	cmp r14, r12
	jae .Lb9834
	cmp rax, 12
	lea rax, [rax + 1]
	jb .Lb9810
.Lb9834:
	cmp r14, r12
	jae .Lb9a00
	nop dword ptr [rax]
.Lb9840:
	cmp byte ptr [r13 + r14], 59
	jne .Lb9a00
	mov rdx, qword ptr [rbp - 64]
	lea rax, [rdx + 1]
	cmp byte ptr [r13 + rax], 35
	jne .Lb9908
	movzx ecx, byte ptr [r13 + rdx + 2]
	xor eax, eax
	and cl, -33
	cmp cl, 88
	sete al
	lea rdx, [rdx + rax + 2]
	cmp rdx, r14
	jae .Lb9a00
	cmp cl, 88
	mov esi, 10
	mov eax, 16
	cmove esi, eax
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb98a0:
	movsx r8d, byte ptr [r13 + rdx]
	lea edi, [r8 - 48]
	cmp edi, 10
	jb .Lb98c5
	or r8d, 32
	lea edi, [r8 - 97]
	add r8d, -87
	cmp edi, 6
	cmovae r8d, r10d
	mov edi, r8d
.Lb98c5:
	cmp cl, 88
	sete r8b
	cmp edi, 10
	setl r9b
	test edi, edi
	js .Lb9a00
	or r8b, r9b
	je .Lb9a00
	imul eax, esi
	inc rdx
	add eax, edi
	cmp rdx, r14
	jb .Lb98a0
	jmp .Lb99bc
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb9900:
	mov byte ptr [r15], al
	jmp .Lb9a08
.Lb9908:
	mov rbx, rdx
	not rbx
	lea rax, [r14 + rbx - 1]
	cmp rax, 7
	ja .Lb9994
	add rbx, r14
	inc rsi
	lea rdi, [rbp - 105]
	mov qword ptr [rbp - 56], r15
	mov qword ptr [rbp - 72], r13
	mov qword ptr [rbp - 80], r12
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	xor r12d, r12d
	mov r13d, 252
	mov byte ptr [rbp + rbx - 105], 0
	jmp .Lb995b
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb9950:
	inc r15d
	mov r12d, r15d
	cmp r12d, r13d
	jg .Lb9990
.Lb995b:
	lea r15d, [r13 + r12]
	lea rcx, [rip + aAelig_0]
	lea rdi, [rbp - 105]
	shr r15d
	lea rax, [r15 + 2*r15]
	lea rbx, [rcx + 4*rax]
	mov rsi, rbx
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lb9998
	jns .Lb9950
	dec r15d
	mov r13d, r15d
	cmp r12d, r13d
	jle .Lb995b
.Lb9990:
	xor eax, eax
	jmp .Lb999c
.Lb9994:
	xor eax, eax
	jmp .Lb99b2
.Lb9998:
	movzx eax, word ptr [rbx + 10]
.Lb999c:
	mov r12, qword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 72]
	mov r15, qword ptr [rbp - 56]
	mov r10d, 4294967295
	lea r11, [rbp - 44]
.Lb99b2:
	movabs rbx, 1729382536083144704
.Lb99bc:
	mov ecx, eax
	and ecx, -32
	cmp ecx, 128
	jne .Lb99da
	mov eax, eax
	lea rcx, [rip + html_data_b4ae10]
	movzx eax, word ptr [rcx + 2*rax - 256]
.Lb99da:
	lea ecx, [rax - 1114112]
	mov edx, eax
	cmp ecx, 4293853185
	setae cl
	and edx, 2095104
	cmp edx, 55296
	setne dl
	test cl, dl
	jne .Lb9a1c
	.byte 0x66,0x90
.Lb9a00:
	mov r14, qword ptr [rbp - 96]
	mov byte ptr [r15], 38
.Lb9a08:
	inc r15
.Lb9a0b:
	mov rcx, r14
	cmp r14, r12
	jb .Lb97d0
	jmp .Lb9b15
.Lb9a1c:
	cmp eax, 127
	ja .Lb9a31
	mov rdx, qword ptr [rbp - 64]
	mov byte ptr [rbp - 44], al
	lea rbx, [rbp - 43]
	jmp .Lb9ab5
.Lb9a31:
	mov rdx, qword ptr [rbp - 64]
	cmp eax, 2047
	ja .Lb9a54
	mov ecx, eax
	and al, 63
	lea rbx, [rbp - 42]
	shr ecx, 6
	or al, -128
	or cl, -64
	mov byte ptr [rbp - 44], cl
	mov byte ptr [rbp - 43], al
	jmp .Lb9ab5
.Lb9a54:
	cmp eax, 65535
	ja .Lb9a81
	mov ecx, eax
	lea rbx, [rbp - 41]
	shr ecx, 12
	or cl, -32
	mov byte ptr [rbp - 44], cl
	mov ecx, eax
	and al, 63
	shr ecx, 6
	or al, -128
	and cl, 63
	or cl, -128
	mov byte ptr [rbp - 43], cl
	mov byte ptr [rbp - 42], al
	jmp .Lb9ab5
.Lb9a81:
	vmovd xmm0, eax
	lea rbx, [rbp - 40]
	vpbroadcastd xmm0, xmm0
	vpsrlvd xmm0, xmm0, xmmword ptr [rip + html_block_ab5d60]
	vpshufb xmm0, xmm0, xmmword ptr [rip + block_ab7310]
	vpand xmm0, xmm0, xmmword ptr [rip + html_block_ab8fa0]
	vpor xmm0, xmm0, xmmword ptr [rip + html_block_ab5b50]
	vmovd dword ptr [rbp - 44], xmm0
.Lb9ab5:
	inc r14
	sub rbx, r11
	mov rax, r14
	sub rax, rdx
	cmp rbx, rax
	jbe .Lb9ae0
	mov r14, qword ptr [rbp - 96]
	mov byte ptr [r15], 38
	inc r15
	movabs rbx, 1729382536083144704
	jmp .Lb9a0b
.Lb9ae0:
	mov rdi, r15
	mov rsi, r11
	mov rdx, rbx
	mov qword ptr [rbp - 56], r15
	mov r15, r11
	call qword ptr [rip + memcpy_ptr]
	mov r11, r15
	mov r15, qword ptr [rbp - 56]
	mov r10d, 4294967295
	add r15, rbx
	movabs rbx, 1729382536083144704
	jmp .Lb9a0b
.Lb9b15:
	sub r15, qword ptr [rbp - 88]
	mov rax, r15
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size html_decode_entities_b9780, . - html_decode_entities_b9780
.endif

// Pops the top open element and restores the style from before it.
.ifndef FROM_C_html_close_element_b9b30
	.section .text.html_close_element_b9b30,"ax",@progbits
	.globl html_close_element_b9b30
	.type html_close_element_b9b30,@function
html_close_element_b9b30:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movsxd r13, dword ptr [rip + html_stack_depth_v1003]
	lea r12, [rip + html_element_stack_v1003]
	lea r15, [r13 - 1]
	mov rax, r15
	mov dword ptr [rip + html_stack_depth_v1003], r15d
	shl rax, 5
	movzx ecx, byte ptr [rax + r12 + 28]
	lea rbx, [rax + r12 + 16]
	sub dword ptr [rip + html_hidden_depth_v1003], ecx
	movzx ecx, byte ptr [rax + r12 + 29]
	sub dword ptr [rip + html_preformatted_depth_v1003], ecx
	movzx ecx, word ptr [rax + r12 + 31]
	vmovq xmm1, qword ptr [rip + html_list_depths_v1003]
	vmovd xmm0, ecx
	vpmovzxbd xmm0, xmm0
	vpsubd xmm0, xmm1, xmm0
	vmovq qword ptr [rip + html_list_depths_v1003], xmm0
	movzx eax, byte ptr [rax + r12 + 30]
	test al, al
	je .Lb9bb2
	mov dword ptr [rip + html_int_4e83668], 0
.Lb9bb2:
	mov rcx, qword ptr [rbx + 24]
	mov qword ptr [rip + html_current_style_v1003], rcx
	movzx ecx, byte ptr [rbx]
	cmp cl, 108
	jne .Lb9bd8
	cmp byte ptr [rbx + 1], 105
	jne .Lb9bd8
	cmp byte ptr [rbx + 2], 0
	jne .Lb9bd8
	mov byte ptr [rip + html_list_marker_text_v1003], 0
.Lb9bd8:
	cmp byte ptr [rbx + 18], 0
	je .Lb9d5d
	mov r14b, 1
	test al, al
	je .Lb9c49
.Lb9be9:
	cmp dword ptr [rip + html_pending_break_v1003], 0
	je .Lb9cb9
	lea rdi, [rip + html_element_stack_v1003]
	lea rsi, [rip + data_b4b110]
	call html_apply_text_style_b92b0
	cmp dword ptr [rip + has_html_pending_space_v1003], 0
	jne .Lb9cdb
	mov rax, qword ptr [rip + html_element_stack_v1003]
	mov ecx, dword ptr [rax + 196608]
	cmp rcx, 196512
	jb .Lb9cc5
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + has_html_pending_space_v1003], 1
	jmp .Lb9cdb
.Lb9c49:
	cmp cl, 112
	jne .Lb9c54
	cmp byte ptr [rbx + 1], 0
	je .Lb9be9
.Lb9c54:
	lea rsi, [rip + aTable]
	mov rdi, rbx
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lb9be9
	cmp byte ptr [rbx + 17], 0
	je .Lb9cb1
	cmp r13d, 2
	jl .Lb9be9
	mov eax, r15d
	shl rax, 5
	lea rax, [rax + r12 - 14]
	jmp .Lb9ca0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb9c90:
	dec r15d
	add rax, -32
	test r15d, r15d
	jle .Lb9be9
.Lb9ca0:
	cmp byte ptr [rax - 2], 108
	jne .Lb9c90
	cmp byte ptr [rax - 1], 105
	jne .Lb9c90
	cmp byte ptr [rax], 0
	jne .Lb9c90
.Lb9cb1:
	xor r14d, r14d
	jmp .Lb9be9
.Lb9cb9:
	cmp dword ptr [rip + html_line_width_v1003], 0
	sete al
	jmp .Lb9cf1
.Lb9cc5:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.Lb9cdb:
	mov al, 1
	mov dword ptr [rip + html_pending_break_v1003], 0
	mov dword ptr [rip + html_line_width_v1003], 0
.Lb9cf1:
	and r14b, al
	cmp r14b, 1
	jne .Lb9d53
	mov rax, qword ptr [rip + html_element_stack_v1003]
	mov ecx, dword ptr [rax + 196608]
	test rcx, rcx
	je .Lb9d53
	cmp dword ptr [rip + has_html_pending_space_v1003], 0
	jne .Lb9d49
	cmp ecx, 196512
	jb .Lb9d33
	mov dword ptr [rax + 370032], 1
	mov dword ptr [rip + has_html_pending_space_v1003], 1
	jmp .Lb9d49
.Lb9d33:
	mov byte ptr [rax + rcx], 10
	mov ecx, dword ptr [rax + 196608]
	inc ecx
	mov dword ptr [rax + 196608], ecx
	mov byte ptr [rax + rcx], 0
.Lb9d49:
	mov dword ptr [rip + html_line_width_v1003], 1
.Lb9d53:
	mov dword ptr [rip + html_data_4e83650], 0
.Lb9d5d:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size html_close_element_b9b30, . - html_close_element_b9b30
.endif

// Finds an attribute in a tag and copies its decoded value.
.ifndef FROM_C_html_get_attribute_b9d70
	.section .text.html_get_attribute_b9d70,"ax",@progbits
	.globl html_get_attribute_b9d70
	.type html_get_attribute_b9d70,@function
html_get_attribute_b9d70:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r13, rdi
	mov rdi, rdx
	mov r14, r8
	mov rbx, rcx
	mov r12, rsi
	mov qword ptr [rbp - 88], rdx
	call qword ptr [rip + strlen_ptr]
	test r12, r12
	je .Lb9fbd
	mov qword ptr [rbp - 48], r14
	mov qword ptr [rbp - 56], rbx
	mov r8, rax
	lea r9, [r13 + 2]
	xor r14d, r14d
	movabs r10, 2305983750997026304
	lea r11, [rip + byte_a816a4]
	movabs r15, 4294977024
	movabs rbx, 140741783332352
	mov qword ptr [rbp - 80], rax
	.byte 0x66,0x90
.Lb9de0:
	mov rdi, r14
	inc r14
	cmp r12, r14
	cmova r14, r12
	nop dword ptr [rax]
.Lb9df0:
	movzx eax, byte ptr [r13 + rdi]
	cmp rax, 47
	ja .Lb9e17
	bt rbx, rax
	jae .Lb9e17
	inc rdi
	cmp rdi, r12
	jb .Lb9df0
.Lb9e0a:
	inc r14
.Lb9e0d:
	cmp r14, r12
	jb .Lb9de0
	jmp .Lb9fbd
.Lb9e17:
	mov rax, rdi
	cmp rdi, r12
	jae .Lb9e4e
	mov rax, rdi
	jmp .Lb9e3c
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb9e30:
	inc rax
	cmp r12, rax
	je .Lb9f29
.Lb9e3c:
	movzx ecx, byte ptr [r13 + rax]
	cmp rcx, 61
	ja .Lb9e30
	bt r10, rcx
	jae .Lb9e30
.Lb9e4e:
	cmp rax, r12
	jae .Lb9e85
	lea rcx, [rax + 2]
	lea rdx, [r9 + rax]
	mov r14, rax
	.byte 0x66,0x90
.Lb9e60:
	movzx esi, byte ptr [r13 + r14]
	cmp rsi, 61
	ja .Lb9e88
	bt r15, rsi
	jae .Lb9ee3
	inc r14
	inc rcx
	inc rdx
	cmp r12, r14
	jne .Lb9e60
	mov r14, r12
	jmp .Lb9e88
.Lb9e85:
	mov r14, rax
.Lb9e88:
	cmp rax, rdi
	je .Lb9e0a
	mov rdx, r11
	xor esi, esi
.Lb9e96:
	mov rcx, r8
	sub rcx, rax
	add rcx, rdi
	jne .Lb9e0d
	mov qword ptr [rbp - 64], rsi
	mov rsi, qword ptr [rbp - 88]
	mov qword ptr [rbp - 72], rdx
	add rdi, r13
	mov rdx, r8
	call qword ptr [rip + strncasecmp_ptr]
	mov r8, qword ptr [rbp - 80]
	lea r11, [rip + byte_a816a4]
	movabs r10, 2305983750997026304
	lea r9, [r13 + 2]
	test eax, eax
	jne .Lb9e0d
	jmp .Lb9fce
.Lb9ee3:
	cmp rsi, 61
	jne .Lb9e88
	inc r14
	mov rsi, r14
	cmp r14, r12
	jae .Lb9f7c
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb9f00:
	movzx esi, byte ptr [r13 + rcx - 1]
	cmp rsi, 39
	ja .Lb9f76
	bt r15, rsi
	jae .Lb9f34
	inc rdx
	cmp rcx, r12
	lea rcx, [rcx + 1]
	jb .Lb9f00
	mov rsi, r12
.Lb9f21:
	mov r14, r12
	jmp .Lb9faa
.Lb9f29:
	mov rax, r12
	mov r14, r12
	jmp .Lb9e88
.Lb9f34:
	movabs r14, 566935683072
	bt r14, rsi
	jae .Lb9f76
	mov r14, rcx
	cmp rcx, r12
	jae .Lb9f63
	mov r14, rcx
	nop
.Lb9f50:
	cmp byte ptr [rdx], sil
	je .Lb9f63
	inc r14
	inc rdx
	cmp r14, r12
	jb .Lb9f50
	mov r14, r12
.Lb9f63:
	mov rsi, r14
	lea rdx, [r13 + rcx]
	inc r14
	sub rsi, rcx
	jmp .Lb9e96
.Lb9f76:
	dec rcx
	mov rsi, rcx
.Lb9f7c:
	mov r14, rsi
	cmp rsi, r12
	jb .Lb9f98
	jmp .Lb9faa
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb9f90:
	inc r14
	cmp r12, r14
	je .Lb9f21
.Lb9f98:
	movzx ecx, byte ptr [r13 + r14]
	cmp rcx, 32
	ja .Lb9f90
	bt r15, rcx
	jae .Lb9f90
.Lb9faa:
	mov rcx, r14
	lea rdx, [r13 + rsi]
	sub rcx, rsi
	mov rsi, rcx
	jmp .Lb9e96
.Lb9fbd:
	xor eax, eax
.Lb9fbf:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lb9fce:
	mov rsi, qword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 64]
	mov rbx, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 72]
	dec rsi
	mov rdx, rbx
	cmp rax, rsi
	cmovb rsi, rax
	call html_decode_entities_b9780
	mov byte ptr [rbx + rax], 0
	mov eax, 1
	jmp .Lb9fbf
	int3
	int3
	int3
	int3
	int3
	.size html_get_attribute_b9d70, . - html_get_attribute_b9d70
.endif
