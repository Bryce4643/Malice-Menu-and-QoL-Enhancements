// The exact code of loader/files.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Reads a small attempt counter from a file, limited to 99.
.ifndef FROM_C_read_counter_file
	.section .text.read_counter_file,"ax",@progbits
	.globl read_counter_file
	.type read_counter_file,@function
read_counter_file:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rsi, [rip + modes]
	call qword ptr [rip + fopen_ptr]
	mov dword ptr [rbp - 12], 0
	test rax, rax
	je .L152c3
	mov rbx, rax
	mov rdi, rax
	lea rsi, [rip + aD_0]
	lea rdx, [rbp - 12]
	xor eax, eax
	call qword ptr [rip + fscanf_ptr]
	cmp eax, 1
	jne .L152a3
	cmp dword ptr [rbp - 12], 0
	jg .L152aa
.L152a3:
	mov dword ptr [rbp - 12], 1
.L152aa:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	mov ecx, dword ptr [rbp - 12]
	mov eax, 99
	cmp ecx, 99
	cmovl eax, ecx
	jmp .L152c5
.L152c3:
	xor eax, eax
.L152c5:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size read_counter_file, . - read_counter_file
.endif

// Adds one to the counter kept in a file and saves it.
.ifndef FROM_C_increment_counter_file
	.section .text.increment_counter_file,"ax",@progbits
	.globl increment_counter_file
	.type increment_counter_file,@function
increment_counter_file:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea rsi, [rip + modes]
	mov rbx, rdi
	call qword ptr [rip + fopen_ptr]
	mov dword ptr [rbp - 20], 0
	test rax, rax
	je .L1543d
	mov r14, rax
	mov rdi, rax
	lea rsi, [rip + aD_0]
	lea rdx, [rbp - 20]
	xor eax, eax
	call qword ptr [rip + fscanf_ptr]
	cmp eax, 1
	jne .L1541b
	cmp dword ptr [rbp - 20], 0
	jg .L15422
.L1541b:
	mov dword ptr [rbp - 20], 1
.L15422:
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	mov eax, dword ptr [rbp - 20]
	mov ecx, 99
	cmp eax, 99
	cmovl ecx, eax
	inc ecx
	jmp .L15442
.L1543d:
	mov ecx, 1
.L15442:
	lea r14, [rbp - 28]
	lea rdx, [rip + aD]
	mov esi, 8
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	mov rsi, r14
	mov edx, eax
	call write_file_atomically
	add rsp, 16
	pop rbx
	pop r14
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
	.size increment_counter_file, . - increment_counter_file
.endif

// Moves an old data file to its new place, keeping both if the new one exists.
.ifndef FROM_C_move_file_to_folder
	.section .text.move_file_to_folder,"ax",@progbits
	.globl move_file_to_folder
	.type move_file_to_folder,@function
move_file_to_folder:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 632
	mov r15, rsi
	lea rsi, [rbp - 176]
	mov rbx, rdx
	mov r14, rdi
	mov byte ptr [rbp - 432], 0
	call qword ptr [rip + lstat_ptr]
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .L26011
	cmp word ptr [rbp - 168], 36863
	jg .L26011
	lea rsi, [rbp - 552]
	mov rdi, r15
	call qword ptr [rip + lstat_ptr]
	test eax, eax
	je .L25ecc
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	jne .L25ebf
	mov rdi, r14
	mov rsi, r15
	call qword ptr [rip + rename_ptr]
	test eax, eax
	je .L26048
.L25ebf:
	call qword ptr [rip + __error_ptr]
	mov eax, dword ptr [rax]
	jmp .L2606d
.L25ecc:
	mov qword ptr [rbp - 56], r14
	lea r14, [rbp - 432]
	lea rdx, [rip + aSOld]
	mov esi, 256
	mov rcx, r15
	mov r8d, 1
	xor eax, eax
	mov qword ptr [rbp - 48], rbx
	mov rbx, r15
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rbp - 672]
	mov rdi, r14
	call qword ptr [rip + lstat_ptr]
	test eax, eax
	je .L25f1d
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	je .L25f82
.L25f1d:
	mov r13, qword ptr [rip + lstat_ptr]
	mov r12d, 2
	lea r15, [rbp - 432]
	lea r14, [rbp - 672]
	jmp .L25f4d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L25f40:
	inc r12d
	cmp r12d, 100
	je .L26001
.L25f4d:
	mov esi, 256
	mov rdi, r15
	lea rdx, [rip + aSOldD]
	mov rcx, rbx
	mov r8d, r12d
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r15
	mov rsi, r14
	call r13
	test eax, eax
	je .L25f40
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	jne .L25f40
.L25f82:
	mov rax, qword ptr [rbp - 136]
	mov rcx, qword ptr [rbp - 120]
	mov rsi, qword ptr [rbp - 512]
	mov rdx, qword ptr [rbp - 496]
	cmp rax, rcx
	cmovg rcx, rax
	cmp rsi, rdx
	cmovg rdx, rsi
	lea rsi, [rbp - 432]
	cmp rcx, rdx
	jle .L2604d
	mov rdi, rbx
	mov r15, rbx
	call qword ptr [rip + rename_ptr]
	mov r14, qword ptr [rbp - 56]
	test eax, eax
	jne .L26061
	mov rdi, r14
	mov rsi, r15
	call qword ptr [rip + rename_ptr]
	test eax, eax
	je .L260e0
	call qword ptr [rip + __error_ptr]
	mov ebx, dword ptr [rax]
	lea rdi, [rbp - 432]
	mov rsi, r15
	call qword ptr [rip + rename_ptr]
	mov eax, ebx
	jmp .L26069
.L26001:
	mov r15, rbx
	mov r14, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 48]
	mov eax, 4294967279
.L26011:
	mov byte ptr [rbx], 0
	test eax, eax
	jns .L26110
.L2601c:
	mov r9d, eax
	mov rdi, rbx
	mov ebx, eax
	lea rdx, [rip + aFoldersSNotMov]
	mov esi, 700
	mov rcx, r14
	mov r8, r15
	xor eax, eax
	neg r9d
	call qword ptr [rip + snprintf_ptr]
	mov eax, ebx
	jmp .L26110
.L26048:
	mov byte ptr [rbx], 0
	jmp .L2607f
.L2604d:
	mov r14, qword ptr [rbp - 56]
	mov rdi, r14
	call qword ptr [rip + rename_ptr]
	mov r15, rbx
	test eax, eax
	je .L260ae
.L26061:
	call qword ptr [rip + __error_ptr]
	mov eax, dword ptr [rax]
.L26069:
	mov rbx, qword ptr [rbp - 48]
.L2606d:
	mov byte ptr [rbx], 0
	cmp eax, -3
	je .L260b5
	cmp eax, -2
	je .L260e7
	cmp eax, -1
	jne .L260a3
.L2607f:
	lea rdx, [rip + aFoldersMovedSS]
	mov esi, 700
	mov rdi, rbx
	mov rcx, r14
	mov r8, r15
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov eax, 1
	jmp .L26110
.L260a3:
	neg eax
	test eax, eax
	jns .L26110
	jmp .L2601c
.L260ae:
	mov rbx, qword ptr [rbp - 48]
	mov byte ptr [rbx], 0
.L260b5:
	lea rdx, [rip + aFoldersSIsTheN]
	lea r9, [rbp - 432]
	mov esi, 700
	mov rdi, rbx
	mov rcx, r15
	mov r8, r14
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov eax, 3
	jmp .L26110
.L260e0:
	mov rbx, qword ptr [rbp - 48]
	mov byte ptr [rbx], 0
.L260e7:
	lea rdx, [rip + aFoldersMovedSS_0]
	lea r9, [rbp - 432]
	mov esi, 700
	mov rdi, rbx
	mov rcx, r14
	mov r8, r15
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov eax, 2
.L26110:
	add rsp, 632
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
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size move_file_to_folder, . - move_file_to_folder
.endif

// Creates all of Leonida's folders under /data.
.ifndef FROM_C_create_data_folders
	.section .text.create_data_folders,"ax",@progbits
	.globl create_data_folders
	.type create_data_folders,@function
create_data_folders:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rip + mkdir_ptr]
	lea rdi, [rip + path]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaCon_14]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaLan]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaLog]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaDat_0]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaXml]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaXml_0]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaIma_0]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaRep]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaPlu]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaPlu_0]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaHan]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaRun_0]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaMod_4]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaMod_5]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaMod]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaMod_0]
	mov esi, 511
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp rax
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
	.size create_data_folders, . - create_data_folders
.endif

// Writes a file through a temporary copy and renames it into place.
.ifndef FROM_C_write_file_atomically
	.section .text.write_file_atomically,"ax",@progbits
	.globl write_file_atomically
	.type write_file_atomically,@function
write_file_atomically:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov rbx, rdi
	lea r12, [rbp - 144]
	mov r15d, edx
	mov r14, rsi
	lea rdx, [rip + aSTmp]
	mov esi, 96
	xor eax, eax
	mov rdi, r12
	mov rcx, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r12
	mov esi, 1537
	mov edx, 438
	xor eax, eax
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .L268f2
.L268a4:
	movsxd r15, r15d
	mov edi, eax
	mov rsi, r14
	mov r12d, eax
	mov rdx, r15
	call qword ptr [rip + write_ptr]
	mov edi, r12d
	mov r13, rax
	call qword ptr [rip + fsync_ptr]
	mov edi, r12d
	mov r14d, eax
	call qword ptr [rip + close_ptr]
	cmp r13, r15
	jne .L2692e
	or eax, r14d
	jne .L2692e
	lea rdi, [rbp - 144]
	mov rsi, rbx
	call qword ptr [rip + rename_ptr]
	test eax, eax
	jne .L2691f
	xor eax, eax
	jmp .L26940
.L268f2:
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	jne .L2691f
	call create_data_folders
	lea rdi, [rbp - 144]
	mov esi, 1537
	mov edx, 438
	xor eax, eax
	call qword ptr [rip + open_ptr]
	test eax, eax
	jns .L268a4
.L2691f:
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	sub eax, dword ptr [rcx]
	jmp .L26940
.L2692e:
	lea rdi, [rbp - 144]
	call qword ptr [rip + remove_ptr]
	mov eax, 4294967291
.L26940:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size write_file_atomically, . - write_file_atomically
.endif

// Reads a file of at most 64 KB and terminates it.
.ifndef FROM_C_read_xml_file
	.section .text.read_xml_file,"ax",@progbits
	.globl read_xml_file
	.type read_xml_file,@function
read_xml_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	lea rsi, [rip + aRb]
	mov r14, rdx
	call qword ptr [rip + fopen_ptr]
	mov qword ptr [r14], 0
	test rax, rax
	je .L39b70
	mov esi, 1
	mov edx, 65537
	mov rdi, rbx
	mov rcx, rax
	mov r15, rax
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov qword ptr [r14], rax
	cmp dword ptr [rcx], 0
	je .L39b7f
	mov rdi, r15
	call qword ptr [rip + ferror_ptr]
	mov r12d, eax
	jmp .L39b8a
.L39b70:
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	sub eax, dword ptr [rcx]
	jmp .L39bb4
.L39b7f:
	mov eax, 262
	bextr r12d, dword ptr [r15 + 16], eax
.L39b8a:
	mov rdi, r15
	call qword ptr [rip + fclose_ptr]
	mov eax, 4294967291
	test r12d, r12d
	jne .L39bb4
	mov rcx, qword ptr [r14]
	mov eax, 4294967269
	cmp rcx, 65536
	ja .L39bb4
	xor eax, eax
	mov byte ptr [rbx + rcx], 0
.L39bb4:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	.size read_xml_file, . - read_xml_file
.endif

// Turns a display name into a safe file name with a fallback.
.ifndef FROM_C_make_safe_file_name
	.section .text.make_safe_file_name,"ax",@progbits
	.globl make_safe_file_name
	.type make_safe_file_name,@function
make_safe_file_name:
	push rbp
	mov rbp, rsp
	movzx r8d, byte ptr [rsi]
	mov rcx, rdi
	test r8b, r8b
	je .L3abfa
	inc rsi
	xor eax, eax
	mov rcx, rdi
	.byte 0x0f,0x1f,0x40,0x00
.L3ab60:
	movzx r9d, r8b
	mov r10d, r9d
	or r10d, 32
	add r10d, -97
	cmp r10d, 26
	jae .L3ab80
.L3ab75:
	inc rax
	mov byte ptr [rcx], r8b
	jmp .L3ab90
	nop dword ptr [rax]
.L3ab80:
	mov r10d, r9d
	and r10d, -64
	cmp r10d, 128
	jne .L3abb0
.L3ab90:
	movzx r8d, byte ptr [rsi]
	lea rcx, [rdi + rax]
	test r8b, r8b
	je .L3abfa
	inc rsi
	cmp rax, 40
	jl .L3ab60
	jmp .L3abfa
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3abb0:
	lea r10d, [r8 - 48]
	cmp r10b, 10
	jb .L3ab75
	cmp r8b, 95
	je .L3ab75
	cmp r9d, 45
	je .L3ab75
	cmp r9d, 32
	jne .L3abdc
	test rax, rax
	je .L3abec
	cmp byte ptr [rcx - 1], 32
	mov r8b, 32
	jne .L3ab75
	jmp .L3ab90
.L3abdc:
	mov r8b, 95
	test rax, rax
	je .L3ab75
	cmp byte ptr [rcx - 1], 95
	jne .L3ab75
	jmp .L3ab90
.L3abec:
	xor eax, eax
	jmp .L3ab90
.L3abf0:
	cmp byte ptr [rax - 1], 32
	lea rcx, [rax - 1]
	jne .L3ac02
.L3abfa:
	mov rax, rcx
	cmp rcx, rdi
	ja .L3abf0
.L3ac02:
	cmp rax, rdi
	jne .L3ac10
	mov rsi, rdx
	call qword ptr [rip + stpcpy_ptr]
.L3ac10:
	mov byte ptr [rax], 0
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
	.size make_safe_file_name, . - make_safe_file_name
.endif

// Reads a file up to a size limit and terminates it.
.ifndef FROM_C_read_text_file_limited
	.section .text.read_text_file_limited,"ax",@progbits
	.globl read_text_file_limited
	.type read_text_file_limited,@function
read_text_file_limited:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	lea rsi, [rip + aRb]
	mov r14, rcx
	mov r15, rdx
	call qword ptr [rip + fopen_ptr]
	mov qword ptr [r15], 0
	test rax, rax
	je .L3c535
	lea rdx, [r14 + 1]
	mov esi, 1
	mov rdi, rbx
	mov rcx, rax
	mov r12, rax
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov qword ptr [r15], rax
	cmp dword ptr [rcx], 0
	je .L3c544
	mov rdi, r12
	call qword ptr [rip + ferror_ptr]
	mov r13d, eax
	jmp .L3c550
.L3c535:
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	sub eax, dword ptr [rcx]
	jmp .L3c576
.L3c544:
	mov eax, 262
	bextr r13d, dword ptr [r12 + 16], eax
.L3c550:
	mov rdi, r12
	call qword ptr [rip + fclose_ptr]
	mov eax, 4294967291
	test r13d, r13d
	jne .L3c576
	mov rcx, qword ptr [r15]
	mov eax, 4294967269
	cmp rcx, r14
	ja .L3c576
	xor eax, eax
	mov byte ptr [rbx + rcx], 0
.L3c576:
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
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_text_file_limited, . - read_text_file_limited
.endif

// Reads a small attempt counter from a file, limited to 99.
.ifndef FROM_C_read_counter_file_81e20
	.section .text.read_counter_file_81e20,"ax",@progbits
	.globl read_counter_file_81e20
	.type read_counter_file_81e20,@function
read_counter_file_81e20:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rsi, [rip + modes]
	call qword ptr [rip + fopen_ptr]
	mov dword ptr [rbp - 12], 0
	test rax, rax
	je .L81e83
	mov rbx, rax
	mov rdi, rax
	lea rsi, [rip + aD_0]
	lea rdx, [rbp - 12]
	xor eax, eax
	call qword ptr [rip + fscanf_ptr]
	cmp eax, 1
	jne .L81e63
	cmp dword ptr [rbp - 12], 0
	jg .L81e6a
.L81e63:
	mov dword ptr [rbp - 12], 1
.L81e6a:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	mov ecx, dword ptr [rbp - 12]
	mov eax, 99
	cmp ecx, 99
	cmovl eax, ecx
	jmp .L81e85
.L81e83:
	xor eax, eax
.L81e85:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size read_counter_file_81e20, . - read_counter_file_81e20
.endif

// Adds one to the counter kept in a file and saves it.
.ifndef FROM_C_increment_counter_file_81f90
	.section .text.increment_counter_file_81f90,"ax",@progbits
	.globl increment_counter_file_81f90
	.type increment_counter_file_81f90,@function
increment_counter_file_81f90:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea rsi, [rip + modes]
	mov rbx, rdi
	call qword ptr [rip + fopen_ptr]
	mov dword ptr [rbp - 20], 0
	test rax, rax
	je .L81ffd
	mov r14, rax
	mov rdi, rax
	lea rsi, [rip + aD_0]
	lea rdx, [rbp - 20]
	xor eax, eax
	call qword ptr [rip + fscanf_ptr]
	cmp eax, 1
	jne .L81fdb
	cmp dword ptr [rbp - 20], 0
	jg .L81fe2
.L81fdb:
	mov dword ptr [rbp - 20], 1
.L81fe2:
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	mov eax, dword ptr [rbp - 20]
	mov ecx, 99
	cmp eax, 99
	cmovl ecx, eax
	inc ecx
	jmp .L82002
.L81ffd:
	mov ecx, 1
.L82002:
	lea r14, [rbp - 28]
	lea rdx, [rip + aD]
	mov esi, 8
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	mov rsi, r14
	mov edx, eax
	call write_file_atomically_93410
	add rsp, 16
	pop rbx
	pop r14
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
	.size increment_counter_file_81f90, . - increment_counter_file_81f90
.endif

// Moves an old data file to its new place, keeping both if the new one exists.
.ifndef FROM_C_move_file_to_folder_92a00
	.section .text.move_file_to_folder_92a00,"ax",@progbits
	.globl move_file_to_folder_92a00
	.type move_file_to_folder_92a00,@function
move_file_to_folder_92a00:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 632
	mov r15, rsi
	lea rsi, [rbp - 176]
	mov rbx, rdx
	mov r14, rdi
	mov byte ptr [rbp - 432], 0
	call qword ptr [rip + lstat_ptr]
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	jne .L92bd1
	cmp word ptr [rbp - 168], 36863
	jg .L92bd1
	lea rsi, [rbp - 552]
	mov rdi, r15
	call qword ptr [rip + lstat_ptr]
	test eax, eax
	je .L92a8c
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	jne .L92a7f
	mov rdi, r14
	mov rsi, r15
	call qword ptr [rip + rename_ptr]
	test eax, eax
	je .L92c08
.L92a7f:
	call qword ptr [rip + __error_ptr]
	mov eax, dword ptr [rax]
	jmp .L92c2d
.L92a8c:
	mov qword ptr [rbp - 56], r14
	lea r14, [rbp - 432]
	lea rdx, [rip + aSOld]
	mov esi, 256
	mov rcx, r15
	mov r8d, 1
	xor eax, eax
	mov qword ptr [rbp - 48], rbx
	mov rbx, r15
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rbp - 672]
	mov rdi, r14
	call qword ptr [rip + lstat_ptr]
	test eax, eax
	je .L92add
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	je .L92b42
.L92add:
	mov r13, qword ptr [rip + lstat_ptr]
	mov r12d, 2
	lea r15, [rbp - 432]
	lea r14, [rbp - 672]
	jmp .L92b0d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L92b00:
	inc r12d
	cmp r12d, 100
	je .L92bc1
.L92b0d:
	mov esi, 256
	mov rdi, r15
	lea rdx, [rip + aSOldD]
	mov rcx, rbx
	mov r8d, r12d
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r15
	mov rsi, r14
	call r13
	test eax, eax
	je .L92b00
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	jne .L92b00
.L92b42:
	mov rax, qword ptr [rbp - 136]
	mov rcx, qword ptr [rbp - 120]
	mov rsi, qword ptr [rbp - 512]
	mov rdx, qword ptr [rbp - 496]
	cmp rax, rcx
	cmovg rcx, rax
	cmp rsi, rdx
	cmovg rdx, rsi
	lea rsi, [rbp - 432]
	cmp rcx, rdx
	jle .L92c0d
	mov rdi, rbx
	mov r15, rbx
	call qword ptr [rip + rename_ptr]
	mov r14, qword ptr [rbp - 56]
	test eax, eax
	jne .L92c21
	mov rdi, r14
	mov rsi, r15
	call qword ptr [rip + rename_ptr]
	test eax, eax
	je .L92ca0
	call qword ptr [rip + __error_ptr]
	mov ebx, dword ptr [rax]
	lea rdi, [rbp - 432]
	mov rsi, r15
	call qword ptr [rip + rename_ptr]
	mov eax, ebx
	jmp .L92c29
.L92bc1:
	mov r15, rbx
	mov r14, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 48]
	mov eax, 4294967279
.L92bd1:
	mov byte ptr [rbx], 0
	test eax, eax
	jns .L92cd0
.L92bdc:
	mov r9d, eax
	mov rdi, rbx
	mov ebx, eax
	lea rdx, [rip + aFoldersSNotMov]
	mov esi, 700
	mov rcx, r14
	mov r8, r15
	xor eax, eax
	neg r9d
	call qword ptr [rip + snprintf_ptr]
	mov eax, ebx
	jmp .L92cd0
.L92c08:
	mov byte ptr [rbx], 0
	jmp .L92c3f
.L92c0d:
	mov r14, qword ptr [rbp - 56]
	mov rdi, r14
	call qword ptr [rip + rename_ptr]
	mov r15, rbx
	test eax, eax
	je .L92c6e
.L92c21:
	call qword ptr [rip + __error_ptr]
	mov eax, dword ptr [rax]
.L92c29:
	mov rbx, qword ptr [rbp - 48]
.L92c2d:
	mov byte ptr [rbx], 0
	cmp eax, -3
	je .L92c75
	cmp eax, -2
	je .L92ca7
	cmp eax, -1
	jne .L92c63
.L92c3f:
	lea rdx, [rip + aFoldersMovedSS]
	mov esi, 700
	mov rdi, rbx
	mov rcx, r14
	mov r8, r15
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov eax, 1
	jmp .L92cd0
.L92c63:
	neg eax
	test eax, eax
	jns .L92cd0
	jmp .L92bdc
.L92c6e:
	mov rbx, qword ptr [rbp - 48]
	mov byte ptr [rbx], 0
.L92c75:
	lea rdx, [rip + aFoldersSIsTheN]
	lea r9, [rbp - 432]
	mov esi, 700
	mov rdi, rbx
	mov rcx, r15
	mov r8, r14
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov eax, 3
	jmp .L92cd0
.L92ca0:
	mov rbx, qword ptr [rbp - 48]
	mov byte ptr [rbx], 0
.L92ca7:
	lea rdx, [rip + aFoldersMovedSS_0]
	lea r9, [rbp - 432]
	mov esi, 700
	mov rdi, rbx
	mov rcx, r14
	mov r8, r15
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov eax, 2
.L92cd0:
	add rsp, 632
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
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size move_file_to_folder_92a00, . - move_file_to_folder_92a00
.endif

// Creates all of Leonida's folders under /data.
.ifndef FROM_C_create_data_folders_92cf0
	.section .text.create_data_folders_92cf0,"ax",@progbits
	.globl create_data_folders_92cf0
	.type create_data_folders_92cf0,@function
create_data_folders_92cf0:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rip + mkdir_ptr]
	lea rdi, [rip + path]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaCon_14]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaLan]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaLog]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaDat_0]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaXml]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaXml_0]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaIma_0]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaRep]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaPlu]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaPlu_0]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaHan]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaRun_0]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaMod_4]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaMod_5]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaMod]
	mov esi, 511
	call rbx
	lea rdi, [rip + aDataLeonidaMod_0]
	mov esi, 511
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp rax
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
	.size create_data_folders_92cf0, . - create_data_folders_92cf0
.endif

// Writes a file through a temporary copy and renames it into place.
.ifndef FROM_C_write_file_atomically_93410
	.section .text.write_file_atomically_93410,"ax",@progbits
	.globl write_file_atomically_93410
	.type write_file_atomically_93410,@function
write_file_atomically_93410:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov rbx, rdi
	lea r12, [rbp - 144]
	mov r15d, edx
	mov r14, rsi
	lea rdx, [rip + aSTmp]
	mov esi, 96
	xor eax, eax
	mov rdi, r12
	mov rcx, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r12
	mov esi, 1537
	mov edx, 438
	xor eax, eax
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .L934b2
.L93464:
	movsxd r15, r15d
	mov edi, eax
	mov rsi, r14
	mov r12d, eax
	mov rdx, r15
	call qword ptr [rip + write_ptr]
	mov edi, r12d
	mov r13, rax
	call qword ptr [rip + fsync_ptr]
	mov edi, r12d
	mov r14d, eax
	call qword ptr [rip + close_ptr]
	cmp r13, r15
	jne .L934ee
	or eax, r14d
	jne .L934ee
	lea rdi, [rbp - 144]
	mov rsi, rbx
	call qword ptr [rip + rename_ptr]
	test eax, eax
	jne .L934df
	xor eax, eax
	jmp .L93500
.L934b2:
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	jne .L934df
	call create_data_folders_92cf0
	lea rdi, [rbp - 144]
	mov esi, 1537
	mov edx, 438
	xor eax, eax
	call qword ptr [rip + open_ptr]
	test eax, eax
	jns .L93464
.L934df:
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	sub eax, dword ptr [rcx]
	jmp .L93500
.L934ee:
	lea rdi, [rbp - 144]
	call qword ptr [rip + remove_ptr]
	mov eax, 4294967291
.L93500:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size write_file_atomically_93410, . - write_file_atomically_93410
.endif

// Reads a file of at most 64 KB and terminates it.
.ifndef FROM_C_read_xml_file_a66d0
	.section .text.read_xml_file_a66d0,"ax",@progbits
	.globl read_xml_file_a66d0
	.type read_xml_file_a66d0,@function
read_xml_file_a66d0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	lea rsi, [rip + aRb]
	mov r14, rdx
	call qword ptr [rip + fopen_ptr]
	mov qword ptr [r14], 0
	test rax, rax
	je .La6730
	mov esi, 1
	mov edx, 65537
	mov rdi, rbx
	mov rcx, rax
	mov r15, rax
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov qword ptr [r14], rax
	cmp dword ptr [rcx], 0
	je .La673f
	mov rdi, r15
	call qword ptr [rip + ferror_ptr]
	mov r12d, eax
	jmp .La674a
.La6730:
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	sub eax, dword ptr [rcx]
	jmp .La6774
.La673f:
	mov eax, 262
	bextr r12d, dword ptr [r15 + 16], eax
.La674a:
	mov rdi, r15
	call qword ptr [rip + fclose_ptr]
	mov eax, 4294967291
	test r12d, r12d
	jne .La6774
	mov rcx, qword ptr [r14]
	mov eax, 4294967269
	cmp rcx, 65536
	ja .La6774
	xor eax, eax
	mov byte ptr [rbx + rcx], 0
.La6774:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	.size read_xml_file_a66d0, . - read_xml_file_a66d0
.endif

// Turns a display name into a safe file name with a fallback.
.ifndef FROM_C_make_safe_file_name_a7700
	.section .text.make_safe_file_name_a7700,"ax",@progbits
	.globl make_safe_file_name_a7700
	.type make_safe_file_name_a7700,@function
make_safe_file_name_a7700:
	push rbp
	mov rbp, rsp
	movzx r8d, byte ptr [rsi]
	mov rcx, rdi
	test r8b, r8b
	je .La77ba
	inc rsi
	xor eax, eax
	mov rcx, rdi
	.byte 0x0f,0x1f,0x40,0x00
.La7720:
	movzx r9d, r8b
	mov r10d, r9d
	or r10d, 32
	add r10d, -97
	cmp r10d, 26
	jae .La7740
.La7735:
	inc rax
	mov byte ptr [rcx], r8b
	jmp .La7750
	nop dword ptr [rax]
.La7740:
	mov r10d, r9d
	and r10d, -64
	cmp r10d, 128
	jne .La7770
.La7750:
	movzx r8d, byte ptr [rsi]
	lea rcx, [rdi + rax]
	test r8b, r8b
	je .La77ba
	inc rsi
	cmp rax, 40
	jl .La7720
	jmp .La77ba
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La7770:
	lea r10d, [r8 - 48]
	cmp r10b, 10
	jb .La7735
	cmp r8b, 95
	je .La7735
	cmp r9d, 45
	je .La7735
	cmp r9d, 32
	jne .La779c
	test rax, rax
	je .La77ac
	cmp byte ptr [rcx - 1], 32
	mov r8b, 32
	jne .La7735
	jmp .La7750
.La779c:
	mov r8b, 95
	test rax, rax
	je .La7735
	cmp byte ptr [rcx - 1], 95
	jne .La7735
	jmp .La7750
.La77ac:
	xor eax, eax
	jmp .La7750
.La77b0:
	cmp byte ptr [rax - 1], 32
	lea rcx, [rax - 1]
	jne .La77c2
.La77ba:
	mov rax, rcx
	cmp rcx, rdi
	ja .La77b0
.La77c2:
	cmp rax, rdi
	jne .La77d0
	mov rsi, rdx
	call qword ptr [rip + stpcpy_ptr]
.La77d0:
	mov byte ptr [rax], 0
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
	.size make_safe_file_name_a7700, . - make_safe_file_name_a7700
.endif

// Reads a file up to a size limit and terminates it.
.ifndef FROM_C_read_text_file_limited_a9090
	.section .text.read_text_file_limited_a9090,"ax",@progbits
	.globl read_text_file_limited_a9090
	.type read_text_file_limited_a9090,@function
read_text_file_limited_a9090:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	lea rsi, [rip + aRb]
	mov r14, rcx
	mov r15, rdx
	call qword ptr [rip + fopen_ptr]
	mov qword ptr [r15], 0
	test rax, rax
	je .La90f5
	lea rdx, [r14 + 1]
	mov esi, 1
	mov rdi, rbx
	mov rcx, rax
	mov r12, rax
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov qword ptr [r15], rax
	cmp dword ptr [rcx], 0
	je .La9104
	mov rdi, r12
	call qword ptr [rip + ferror_ptr]
	mov r13d, eax
	jmp .La9110
.La90f5:
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	sub eax, dword ptr [rcx]
	jmp .La9136
.La9104:
	mov eax, 262
	bextr r13d, dword ptr [r12 + 16], eax
.La9110:
	mov rdi, r12
	call qword ptr [rip + fclose_ptr]
	mov eax, 4294967291
	test r13d, r13d
	jne .La9136
	mov rcx, qword ptr [r15]
	mov eax, 4294967269
	cmp rcx, r14
	ja .La9136
	xor eax, eax
	mov byte ptr [rbx + rcx], 0
.La9136:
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
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_text_file_limited_a9090, . - read_text_file_limited_a9090
.endif

// Checks for a safe .mp3 or .flac file name.
.ifndef FROM_C_is_station_song_name
	.section .text.is_station_song_name,"ax",@progbits
	.globl is_station_song_name
	.type is_station_song_name,@function
is_station_song_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r12d, esi
	mov rbx, rdi
	call qword ptr [rip + strlen_ptr]
	mov r14, rax
	xor ecx, ecx
	cmp rax, 5
	jb .Lee2d7
	lea rdi, [rbx + r14 - 4]
	lea rsi, [rip + aMp3]
	.byte 0x67,0xe8,0x6c,0x57,0xf8,0xff
	test eax, eax
	je .Lee2d5
	cmp r12d, 2
	mov ecx, 0
	sete al
	cmp r14, 5
	setne dl
	xor r15d, r15d
	test al, dl
	je .Lee2d7
	lea rdi, [rbx + r14]
	lea rsi, [rip + aFlac]
	add rdi, -5
	.byte 0x67,0xe8,0x39,0x57,0xf8,0xff
	test eax, eax
	movzx eax, byte ptr [rbx]
	sete cl
	cmp al, 46
	je .Lee347
	jmp .Lee2f7
.Lee2d5:
	mov cl, 1
.Lee2d7:
	movzx eax, byte ptr [rbx]
	cmp al, 46
	jne .Lee2e3
	xor r15d, r15d
	jmp .Lee347
.Lee2e3:
	cmp r12d, 1
	jne .Lee2f7
	mov r15d, 0
	cmp r14, 63
	ja .Lee347
	jmp .Lee304
.Lee2f7:
	xor r15d, r15d
	cmp r14, 127
	ja .Lee347
	test cl, cl
	je .Lee347
.Lee304:
	test al, al
	je .Lee341
	mov r12, qword ptr [rip + memchr_ptr]
	inc rbx
	lea r14, [rip + text_aafbc2]
	xor r15d, r15d
	.byte 0x0f,0x1f,0x40,0x00
.Lee320:
	cmp al, 32
	jb .Lee347
	movsx esi, al
	mov edx, 10
	mov rdi, r14
	call r12
	test rax, rax
	jne .Lee347
	movzx eax, byte ptr [rbx]
	inc rbx
	test al, al
	jne .Lee320
.Lee341:
	mov r15d, 1
.Lee347:
	mov eax, r15d
	pop rbx
	pop r12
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
	.size is_station_song_name, . - is_station_song_name
.endif

// Reads a whole file into memory if it is within a size limit.
.ifndef FROM_C_read_small_file
	.section .text.read_small_file,"ax",@progbits
	.globl read_small_file
	.type read_small_file,@function
read_small_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rsi
	lea rsi, [rip + aRb]
	mov r13, rdx
	mov r15, rdi
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .Lf4e6f
	mov rdi, rax
	xor esi, esi
	mov edx, 2
	mov rbx, rax
	xor r12d, r12d
	call qword ptr [rip + fseek_ptr]
	test eax, eax
	jne .Lf4e64
	mov rdi, rbx
	mov qword ptr [rbp - 48], r13
	call qword ptr [rip + ftell_ptr]
	mov r13, rax
	test rax, rax
	setle al
	cmp r13, r14
	setg cl
	xor r12d, r12d
	or cl, al
	jne .Lf4e3b
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	call qword ptr [rip + fseek_ptr]
	test eax, eax
	je .Lf4e84
.Lf4e3b:
	cmp r13, r14
	jle .Lf4e58
	shr r14, 10
	lea rdi, [rip + aPlayerSOverLdK]
	mov rsi, r15
	xor eax, eax
	mov rdx, r14
	call write_airplay_logf
.Lf4e58:
	mov rdi, r12
	call qword ptr [rip + free_ptr]
	xor r12d, r12d
.Lf4e64:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	jmp .Lf4e72
.Lf4e6f:
	xor r12d, r12d
.Lf4e72:
	mov rax, r12
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf4e84:
	lea rdi, [r13 + 1]
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .Lf4ebd
	mov esi, 1
	mov rdi, rax
	mov rdx, r13
	mov rcx, rbx
	mov r12, rax
	call qword ptr [rip + fread_ptr]
	cmp rax, r13
	jne .Lf4e3b
	mov rax, qword ptr [rbp - 48]
	mov byte ptr [r12 + r13], 0
	mov qword ptr [rax], r13
	jmp .Lf4e64
.Lf4ebd:
	xor r12d, r12d
	jmp .Lf4e3b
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
	.size read_small_file, . - read_small_file
.endif

// Checks a song or folder name for length and forbidden characters.
.ifndef FROM_C_is_safe_song_name
	.section .text.is_safe_song_name,"ax",@progbits
	.globl is_safe_song_name
	.type is_safe_song_name,@function
is_safe_song_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movzx r12d, byte ptr [rdi]
	xor ebx, ebx
	cmp r12b, 46
	.byte 0x0f,0x84,0x7d,0x00,0x00,0x00
	mov r15d, esi
	mov r14, rdi
	call qword ptr [rip + strlen_ptr]
	xor ecx, ecx
	test r15d, r15d
	sete cl
	shl ecx, 6
	add rcx, 64
	cmp rax, rcx
	jae .L11949b
	test r15d, r15d
	jne .L11944f
	mov rdi, r14
	call get_song_file_type
	test eax, eax
	je .L11949b
.L11944f:
	test r12b, r12b
	je .L119496
	mov r13, qword ptr [rip + memchr_ptr]
	inc r14
	lea r15, [rip + text_aafbc2]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L119470:
	cmp r12b, 32
	jb .L11949b
	movsx esi, r12b
	mov edx, 10
	mov rdi, r15
	call r13
	test rax, rax
	jne .L11949b
	movzx r12d, byte ptr [r14]
	inc r14
	test r12b, r12b
	jne .L119470
.L119496:
	mov ebx, 1
.L11949b:
	mov eax, ebx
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
	.size is_safe_song_name, . - is_safe_song_name
.endif

// Lists and sorts song files or folders of a directory.
.ifndef FROM_C_list_song_entries
	.section .text.list_song_entries,"ax",@progbits
	.globl list_song_entries
	.type list_song_entries,@function
list_song_entries:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r15d, r9d
	mov r14d, r8d
	mov rbx, rcx
	mov r12d, edx
	mov qword ptr [rbp - 72], rsi
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	je .L119634
	mov qword ptr [rbp - 64], rbx
	mov r13, rax
	mov ebx, r14d
	mov dword ptr [rbp - 52], r14d
	cmp r14d, r15d
	jge .L1195fa
	xor eax, eax
	test r12d, r12d
	mov ebx, dword ptr [rbp - 52]
	mov qword ptr [rbp - 48], r13
	sete al
	shl eax, 6
	add rax, 64
	mov qword ptr [rbp - 88], rax
	jmp .L119550
.L119513:
	movsxd rax, ebx
	mov rcx, qword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 80]
	mov esi, 192
	lea rdx, [rip + aSS_3]
	inc ebx
	lea rdi, [rax + 2*rax]
	xor eax, eax
	shl rdi, 6
	add rdi, qword ptr [rbp - 64]
	call qword ptr [rip + snprintf_ptr]
.L119540:
	mov r15d, r13d
	mov r13, qword ptr [rbp - 48]
.L119547:
	cmp ebx, r15d
	jge .L1195fa
.L119550:
	mov rdi, r13
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .L1195fa
	mov r14, rax
	test r12d, r12d
	sete al
	cmp byte ptr [r14 + 6], 4
	sete cl
	cmp al, cl
	je .L119547
	mov r13d, r15d
	movzx r15d, byte ptr [r14 + 8]
	cmp r15b, 46
	je .L119540
	lea rdi, [r14 + 8]
	mov qword ptr [rbp - 80], rdi
	call qword ptr [rip + strlen_ptr]
	cmp rax, qword ptr [rbp - 88]
	jae .L119540
	test r12d, r12d
	jne .L1195ab
	lea rdi, [r14 + 8]
	call get_song_file_type
	test eax, eax
	je .L119540
.L1195ab:
	test r15b, r15b
	je .L119513
	add r14, 9
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1195c0:
	cmp r15b, 32
	jb .L119540
	movsx esi, r15b
	mov edx, 10
	lea rdi, [rip + text_aafbc2]
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	jne .L119540
	movzx r15d, byte ptr [r14]
	inc r14
	test r15b, r15b
	jne .L1195c0
	jmp .L119513
.L1195fa:
	mov rdi, r13
	call qword ptr [rip + closedir_ptr]
	mov ecx, dword ptr [rbp - 52]
	mov rdi, qword ptr [rbp - 64]
	mov edx, ebx
	movsxd rax, ecx
	sub edx, ecx
	lea rcx, [rip + compare_song_names]
	lea rax, [rax + 2*rax]
	movsxd rsi, edx
	mov edx, 192
	shl rax, 6
	add rdi, rax
	call qword ptr [rip + qsort_ptr]
	mov r14d, ebx
.L119634:
	mov eax, r14d
	add rsp, 56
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
	int3
	int3
	int3
	int3
	int3
	.size list_song_entries, . - list_song_entries
.endif

// Thunk to strcmp used to sort songs.
.ifndef FROM_C_compare_song_names
	.section .text.compare_song_names,"ax",@progbits
	.globl compare_song_names
	.type compare_song_names,@function
compare_song_names:
	jmp qword ptr [rip + strcmp_ptr]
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
	.size compare_song_names, . - compare_song_names
.endif

// Collects the songs of a folder and its subfolders.
.ifndef FROM_C_list_station_songs
	.section .text.list_station_songs,"ax",@progbits
	.globl list_station_songs
	.type list_station_songs,@function
list_station_songs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 632
	mov r15, rdi
	mov edi, 49152
	mov r14d, edx
	mov rbx, rsi
	call qword ptr [rip + malloc_ptr]
	lea rsi, [rip + byte_a816a4]
	mov rdi, r15
	xor edx, edx
	mov rcx, rbx
	xor r8d, r8d
	mov r9d, r14d
	mov r12, rax
	mov qword ptr [rbp - 80], rbx
	call list_song_entries
	mov r13d, eax
	mov qword ptr [rbp - 56], r12
	test r12, r12
	je .L119786
	lea rsi, [rip + byte_a816a4]
	mov rdi, r15
	mov edx, 1
	mov rcx, r12
	xor r8d, r8d
	mov r9d, 256
	call list_song_entries
	test eax, eax
	setg cl
	cmp r13d, r14d
	setl dl
	and dl, cl
	cmp dl, 1
	jne .L119786
	mov eax, eax
	mov ebx, 1
	mov qword ptr [rbp - 72], r15
	mov qword ptr [rbp - 64], rax
	.byte 0x66,0x90
.L119700:
	mov dword ptr [rbp - 44], r13d
	mov r13d, r14d
	mov rcx, qword ptr [rbp - 72]
	mov r14, qword ptr [rip + snprintf_ptr]
	mov esi, 512
	lea rdi, [rbp - 672]
	lea rdx, [rip + aSS]
	mov r8, r12
	xor eax, eax
	call r14
	lea r15, [rbp - 160]
	mov esi, 80
	lea rdx, [rip + aS_4]
	mov rcx, r12
	xor eax, eax
	mov rdi, r15
	call r14
	mov rcx, qword ptr [rbp - 80]
	mov r8d, dword ptr [rbp - 44]
	lea rdi, [rbp - 672]
	mov rsi, r15
	xor edx, edx
	mov r9d, r13d
	mov r14d, r13d
	call list_song_entries
	mov r13d, eax
	cmp rbx, qword ptr [rbp - 64]
	jae .L119786
	add r12, 192
	inc rbx
	cmp r13d, r14d
	jl .L119700
.L119786:
	mov rdi, qword ptr [rbp - 56]
	call qword ptr [rip + free_ptr]
	mov eax, r13d
	add rsp, 632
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
	int3
	int3
	int3
	int3
	int3
	int3
	.size list_station_songs, . - list_station_songs
.endif

// Picks the best jpg or png cover file in a folder.
.ifndef FROM_C_find_cover_image_file
	.section .text.find_cover_image_file,"ax",@progbits
	.globl find_cover_image_file
	.type find_cover_image_file,@function
find_cover_image_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 312
	mov rbx, r8
	mov r12, rcx
	mov r13, rdx
	mov dword ptr [rbp - 48], esi
	mov r14, rdi
	call qword ptr [rip + opendir_ptr]
	vxorps xmm0, xmm0, xmm0
	mov rdi, r13
	mov esi, 46
	mov r15, rax
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymmword ptr [rbp - 160], ymm0
	vmovups ymmword ptr [rbp - 192], ymm0
	vmovups ymmword ptr [rbp - 224], ymm0
	vmovups ymmword ptr [rbp - 256], ymm0
	vmovups ymmword ptr [rbp - 288], ymm0
	vmovups ymmword ptr [rbp - 320], ymm0
	vmovups ymmword ptr [rbp - 352], ymm0
	vzeroupper
	call qword ptr [rip + strrchr_ptr]
	test rax, rax
	je .L119838
	sub rax, r13
	jmp .L119841
.L119838:
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
.L119841:
	mov qword ptr [rbp - 64], rax
	test r15, r15
	je .L119a27
	mov qword ptr [rbp - 88], r14
	xor r14d, r14d
	cmp dword ptr [rbp - 48], 1
	mov eax, 0
	mov rdi, r15
	mov qword ptr [rbp - 96], r13
	mov qword ptr [rbp - 80], r12
	adc eax, 2
	mov dword ptr [rbp - 52], eax
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .L119a2c
	mov qword ptr [rbp - 72], rbx
	mov rbx, qword ptr [rip + readdir_ptr]
	mov r12, rax
	mov dword ptr [rbp - 44], 3
	jmp .L1198c1
.L119895:
	lea rdi, [rbp - 352]
	mov rsi, r14
	call qword ptr [rip + strcpy_ptr]
	mov dword ptr [rbp - 44], r12d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1198b0:
	mov rdi, r15
	call rbx
	mov r12, rax
	test rax, rax
	je .L1199e5
.L1198c1:
	lea r14, [r12 + 8]
	mov esi, 46
	mov rdi, r14
	call qword ptr [rip + strrchr_ptr]
	cmp byte ptr [r12 + 6], 4
	je .L1198b0
	test rax, rax
	mov r13, rax
	setne al
	cmp byte ptr [r14], 46
	setne cl
	and cl, al
	cmp cl, 1
	jne .L1198b0
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	cmp rax, 255
	ja .L1198b0
	lea r12, [rip + strcasecmp]
	mov rdi, r13
	lea rsi, [rip + aJpg]
	call r12
	test eax, eax
	je .L119942
	mov rdi, r13
	lea rsi, [rip + aJpeg]
	call r12
	test eax, eax
	je .L119942
	mov rdi, r13
	lea rsi, [rip + aPng]
	call r12
	test eax, eax
	jne .L1198b0
.L119942:
	sub r13, r14
	cmp dword ptr [rbp - 48], 0
	je .L119981
	cmp r13, 6
	je .L119968
	cmp r13, 5
	jne .L119981
	mov edx, 5
	mov rdi, r14
	lea rsi, [rip + aCover]
	jmp .L119977
.L119968:
	mov edx, 6
	mov rdi, r14
	lea rsi, [rip + aFolder]
.L119977:
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L1199e0
.L119981:
	mov rdx, qword ptr [rbp - 64]
	cmp r13, rdx
	jne .L11999b
	mov rsi, qword ptr [rbp - 96]
	mov rdi, r14
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L1199d8
.L11999b:
	mov r12d, dword ptr [rbp - 52]
.L11999f:
	cmp r12d, dword ptr [rbp - 44]
	jl .L119895
	setne al
	cmp r12d, 3
	sete cl
	or cl, al
	jne .L1198b0
	mov rdi, r14
	lea rsi, [rbp - 352]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	js .L119895
	jmp .L1198b0
.L1199d8:
	mov r12d, 1
	jmp .L11999f
.L1199e0:
	xor r12d, r12d
	jmp .L11999f
.L1199e5:
	mov rdi, r15
	call qword ptr [rip + closedir_ptr]
	cmp dword ptr [rbp - 44], 2
	jg .L119a27
	mov rbx, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 88]
	lea rdx, [rip + aSS]
	lea r8, [rbp - 352]
	xor eax, eax
	mov rsi, rbx
	call qword ptr [rip + snprintf_ptr]
	cdqe
	xor r14d, r14d
	cmp rbx, rax
	seta r14b
	jmp .L119a35
.L119a27:
	xor r14d, r14d
	jmp .L119a35
.L119a2c:
	mov rdi, r15
	call qword ptr [rip + closedir_ptr]
.L119a35:
	mov eax, r14d
	add rsp, 312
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
	int3
	.size find_cover_image_file, . - find_cover_image_file
.endif
