// The exact code of modhost/windows_graphics.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Refuses the present hook because there is no Direct3D 12.
.ifndef FROM_C_presentRegister
	.section .text.presentRegister,"ax",@progbits
	.globl presentRegister
	.type presentRegister,@function
presentRegister:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aPresentregiste]
	lea rsi, [rip + aThereIsNoDirec]
	call log_unsupported_picture_call
	xor eax, eax
	pop rbp
	ret
	.size presentRegister, . - presentRegister
.endif

// Returns zero.
.ifndef FROM_C_return_zero_fourth
	.section .text.return_zero_fourth,"ax",@progbits
	.globl return_zero_fourth
	.type return_zero_fourth,@function
return_zero_fourth:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_fourth, . - return_zero_fourth
.endif

// Returns zero.
.ifndef FROM_C_return_zero_fifth
	.section .text.return_zero_fifth,"ax",@progbits
	.globl return_zero_fifth
	.type return_zero_fifth,@function
return_zero_fifth:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_fifth, . - return_zero_fifth
.endif

// Logs that the game's image is already known.
.ifndef FROM_C_gameImageSet
	.section .text.gameImageSet,"ax",@progbits
	.globl gameImageSet
	.type gameImageSet,@function
gameImageSet:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aGameimageset]
	lea rsi, [rip + aTheGameSImageI]
	call log_unsupported_picture_call
	xor eax, eax
	pop rbp
	ret
	.size gameImageSet, . - gameImageSet
.endif

// ANSI CreateFont entry.
.ifndef FROM_C_CreateFontA
	.section .text.CreateFontA,"ax",@progbits
	.globl CreateFontA
	.type CreateFontA,@function
CreateFontA:
	lea rax, [rip + create_font_ansi_to_wide]
	jmp call_function_with_windows_args
	lea rax, [rip + get_module_file_name_ansi]
	jmp inside_434d7
	lea rax, [rip + get_current_directory_ansi]
	jmp inside_434d7
	lea rax, [rip + get_temp_path_ansi]
	jmp inside_434d7
	lea rax, [rip + get_temp_file_name_ansi]
	jmp inside_434d7
	lea rax, [rip + get_windows_directory_ansi]
	jmp inside_434d7
	lea rax, [rip + get_final_path_name_ansi]
	jmp inside_434d7
	lea rax, [rip + get_full_path_name_ansi]
	jmp inside_434d7
	lea rax, [rip + GetPrivateProfileStringA]
	jmp inside_434d7
	lea rax, [rip + GetClassNameA]
	jmp inside_434d7
	lea rax, [rip + FindFirstFileA]
	jmp inside_434d7
	lea rax, [rip + inside_a548b]
	jmp inside_434d7
	lea rax, [rip + FindNextFileA]
	jmp inside_434d7
	lea rax, [rip + Module32First]
	jmp inside_434d7
	lea rax, [rip + Module32Next]
	jmp inside_434d7
	.size CreateFontA, . - CreateFontA
.endif

// Converts the face name and calls CreateFontW.
.ifndef FROM_C_create_font_ansi_to_wide
	.section .text.create_font_ansi_to_wide,"ax",@progbits
	.globl create_font_ansi_to_wide
	.type create_font_ansi_to_wide,@function
create_font_ansi_to_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 664
	mov ebx, r9d
	mov r13d, r8d
	mov dword ptr [rbp - 48], ecx
	mov r12d, edx
	mov dword ptr [rbp - 52], esi
	mov dword ptr [rbp - 44], edi
	mov rsi, qword ptr [rbp + 72]
	cmp byte ptr [rip + windows_graphics_byte_3bf838], 1
	jne .La4b3e
	mov r14, qword ptr [rip + windows_graphics_long_3bf830]
.La4aa2:
	lea r15, [rbp - 584]
	mov rdi, r15
	mov edx, 4294967295
	call convert_ansi_argument
	mov rax, qword ptr [r15 + 520]
	mov qword ptr [rsp + 104], rax
	mov eax, dword ptr [rbp + 64]
	mov dword ptr [rsp + 96], eax
	mov eax, dword ptr [rbp + 56]
	mov dword ptr [rsp + 88], eax
	mov eax, dword ptr [rbp + 48]
	mov dword ptr [rsp + 80], eax
	mov eax, dword ptr [rbp + 40]
	mov dword ptr [rsp + 72], eax
	mov eax, dword ptr [rbp + 32]
	mov dword ptr [rsp + 64], eax
	mov eax, dword ptr [rbp + 24]
	mov dword ptr [rsp + 56], eax
	mov eax, dword ptr [rbp + 16]
	mov dword ptr [rsp + 48], eax
	mov dword ptr [rsp + 40], ebx
	mov dword ptr [rsp + 32], r13d
	mov r8d, r12d
	mov r9d, dword ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 52]
	call r14
	mov rbx, rax
	mov rdi, qword ptr [r15 + 520]
	cmp rdi, r15
	je .La4b29
	cmp rdi, 65536
	jb .La4b29
	call free
.La4b29:
	mov rax, rbx
	add rsp, 664
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La4b3e:
	lea rdi, [rip + aCreatefontw]
	mov r14, rsi
	call find_builtin_windows_function
	mov rsi, r14
	mov r14, rax
	mov qword ptr [rip + windows_graphics_long_3bf830], rax
	mov byte ptr [rip + windows_graphics_byte_3bf838], 1
	jmp .La4aa2
	.size create_font_ansi_to_wide, . - create_font_ansi_to_wide
.endif

// Returns the table of exported drawing functions.
.ifndef FROM_C_get_gdi_export_table
	.section .text.get_gdi_export_table,"ax",@progbits
	.globl get_gdi_export_table
	.type get_gdi_export_table,@function
get_gdi_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_graphics_pointer_1f2be0]
	pop rbp
	ret
	.size get_gdi_export_table, . - get_gdi_export_table
.endif

// Returns the state of a device context handle, or null.
.ifndef FROM_C_get_device_context_data
	.section .text.get_device_context_data,"ax",@progbits
	.globl get_device_context_data
	.type get_device_context_data,@function
get_device_context_data:
	test rdi, rdi
	.byte 0x74,0x2b
	.size get_device_context_data, . - get_device_context_data
.endif

// Checks a device context's type mark and returns its data part.
.ifndef FROM_C_check_device_context_object
	.section .text.check_device_context_object,"ax",@progbits
	.globl check_device_context_object
	.type check_device_context_object,@function
check_device_context_object:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov esi, 40
	call is_memory_readable
	xor ecx, ecx
	test al, al
	je .Lc0301
	cmp dword ptr [rbx], 1448100931
	cmove rcx, rbx
.Lc0301:
	add rsp, 8
	pop rbx
	pop rbp
	jmp .Lc030b
	.globl inside_c0309
inside_c0309:
	xor ecx, ecx
.Lc030b:
	lea rax, [rcx + 16]
	test rcx, rcx
	cmove rax, rcx
	ret
	.size check_device_context_object, . - check_device_context_object
.endif

// Returns a font object if the handle is one.
.ifndef FROM_C_get_font_object
	.section .text.get_font_object,"ax",@progbits
	.globl get_font_object
	.type get_font_object,@function
get_font_object:
	test rdi, rdi
	.byte 0x74,0x25
	.size get_font_object, . - get_font_object
.endif

// Checks readability and type mark of a font object.
.ifndef FROM_C_check_font_type_mark
	.section .text.check_font_type_mark,"ax",@progbits
	.globl check_font_type_mark
	.type check_font_type_mark,@function
check_font_type_mark:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov esi, 16
	call is_memory_readable
	test al, al
	je .Lc0344
	xor eax, eax
	cmp dword ptr [rbx], 1448101460
	cmove rax, rbx
	jmp .Lc0346
	.globl inside_c0341
inside_c0341:
	xor eax, eax
	ret
.Lc0344:
	xor eax, eax
.Lc0346:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size check_font_type_mark, . - check_font_type_mark
.endif

// Gets the pixels and size of the bitmap selected in a device context.
.ifndef FROM_C_get_selected_bitmap_info
	.section .text.get_selected_bitmap_info,"ax",@progbits
	.globl get_selected_bitmap_info
	.type get_selected_bitmap_info,@function
get_selected_bitmap_info:
	test rdi, rdi
	.byte 0x74,0x4c
	.size get_selected_bitmap_info, . - get_selected_bitmap_info
.endif

// Copies the selected bitmap's description out of a device context.
.ifndef FROM_C_copy_selected_bitmap_info
	.section .text.copy_selected_bitmap_info,"ax",@progbits
	.globl copy_selected_bitmap_info
	.type copy_selected_bitmap_info,@function
copy_selected_bitmap_info:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	mov esi, 40
	call is_memory_readable
	test al, al
	je .Lc0397
	cmp dword ptr [r14], 1448100931
	jne .Lc0397
	mov rax, qword ptr [r14 + 8]
	cmp qword ptr [rax + 8], 0
	je .Lc0397
	add rax, 8
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbx + 16], rcx
	movups xmm0, xmmword ptr [rax]
	movups xmmword ptr [rbx], xmm0
	mov al, 1
	jmp .Lc0399
.Lc0397:
	xor eax, eax
.Lc0399:
	pop rbx
	pop r14
	pop rbp
	ret
	.globl inside_c039e
inside_c039e:
	xor eax, eax
	ret
	int3
	lea rax, [rip + create_compatible_dc]
	jmp inside_434d7
	lea rax, [rip + delete_device_context]
	jmp inside_434d7
	lea rax, [rip + select_bitmap_object]
	jmp inside_434d7
	lea rax, [rip + delete_gdi_object]
	jmp inside_434d7
	lea rax, [rip + create_dib_section]
	jmp inside_434d7
	lea rax, [rip + report_gdi_success]
	jmp inside_434d7
	.size copy_selected_bitmap_info, . - copy_selected_bitmap_info
.endif

// Allocates a device context with the default bitmap and font.
.ifndef FROM_C_create_compatible_dc
	.section .text.create_compatible_dc,"ax",@progbits
	.globl create_compatible_dc
	.type create_compatible_dc,@function
create_compatible_dc:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, 40
	call malloc
	mov rbx, rax
	test rax, rax
	je .Lc0435
	call get_default_font_object
	mov dword ptr [rbx], 1448100931
	lea rcx, [rip + aMbpv]
	mov qword ptr [rbx + 8], rcx
	mov qword ptr [rbx + 16], rax
	movabs rax, 72057589742960640
	mov qword ptr [rbx + 24], rax
	mov dword ptr [rbx + 32], 0
	mov byte ptr [rbx + 36], 1
.Lc0435:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size create_compatible_dc, . - create_compatible_dc
.endif

// Deletes a device context and releases its selected bitmap.
.ifndef FROM_C_delete_device_context
	.section .text.delete_device_context,"ax",@progbits
	.globl delete_device_context
	.type delete_device_context,@function
delete_device_context:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor r14d, r14d
	test rdi, rdi
	je .Lc048a
	mov rbx, rdi
	mov esi, 40
	call is_memory_readable
	test al, al
	je .Lc048a
	cmp dword ptr [rbx], 1448100931
	jne .Lc048a
	mov rdi, qword ptr [rbx + 8]
	lea rax, [rip + aMbpv]
	cmp rdi, rax
	je .Lc047c
	call release_selected_bitmap
.Lc047c:
	mov rdi, rbx
	call free
	mov r14d, 1
.Lc048a:
	mov eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
	.size delete_device_context, . - delete_device_context
.endif

// Unselects a bitmap and frees it if deletion was pending.
.ifndef FROM_C_release_selected_bitmap
	.section .text.release_selected_bitmap,"ax",@progbits
	.globl release_selected_bitmap
	.type release_selected_bitmap,@function
release_selected_bitmap:
	mov byte ptr [rdi + 32], 0
	cmp byte ptr [rdi + 33], 0
	.byte 0x74,0x20
	.size release_selected_bitmap, . - release_selected_bitmap
.endif

// Frees a bitmap object.
.ifndef FROM_C_free_bitmap_object
	.section .text.free_bitmap_object,"ax",@progbits
	.globl free_bitmap_object
	.type free_bitmap_object,@function
free_bitmap_object:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 8]
	call free
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp free
	.size free_bitmap_object, . - free_bitmap_object
.endif

// Empty routine called when releasing a bitmap.
.ifndef FROM_C_skip_bitmap_release
	.section .text.skip_bitmap_release,"ax",@progbits
	.globl skip_bitmap_release
	.type skip_bitmap_release,@function
skip_bitmap_release:
	ret
	.size skip_bitmap_release, . - skip_bitmap_release
.endif

// SelectObject: puts a bitmap into a device context and returns the old one.
.ifndef FROM_C_select_bitmap_object
	.section .text.select_bitmap_object,"ax",@progbits
	.globl select_bitmap_object
	.type select_bitmap_object,@function
select_bitmap_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	test rdi, rdi
	je .Lc04f0
	mov r14, rdi
	mov esi, 40
	call is_memory_readable
	test al, al
	je .Lc04f0
	xor r15d, r15d
	cmp dword ptr [r14], 1448100931
	cmove r15, r14
	jmp .Lc04f3
.Lc04f0:
	xor r15d, r15d
.Lc04f3:
	test rbx, rbx
	je .Lc0565
	mov esi, 40
	mov rdi, rbx
	call is_memory_readable
	xor r14d, r14d
	test al, al
	je .Lc0516
	cmp dword ptr [rbx], 1448100429
	cmove r14, rbx
.Lc0516:
	test r15, r15
	je .Lc0565
	mov esi, 16
	mov rdi, rbx
	call is_memory_readable
	test al, al
	je .Lc053e
	cmp dword ptr [rbx], 1448101460
	jne .Lc053e
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [r15 + 16], rbx
	jmp .Lc0567
.Lc053e:
	test r14, r14
	je .Lc0565
	mov rax, qword ptr [r15 + 8]
	lea rcx, [rip + aMbpv]
	cmp rax, rcx
	je .Lc0557
	mov byte ptr [rax + 32], 0
.Lc0557:
	mov qword ptr [r15 + 8], r14
	cmp r14, rcx
	setne byte ptr [r14 + 32]
	jmp .Lc0567
.Lc0565:
	xor eax, eax
.Lc0567:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size select_bitmap_object, . - select_bitmap_object
.endif

// DeleteObject for bitmaps and fonts, deferring a selected bitmap.
.ifndef FROM_C_delete_gdi_object
	.section .text.delete_gdi_object,"ax",@progbits
	.globl delete_gdi_object
	.type delete_gdi_object,@function
delete_gdi_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .Lc05fe
	mov r14, rdi
	mov esi, 40
	call is_memory_readable
	xor ebx, ebx
	test al, al
	je .Lc059f
	cmp dword ptr [r14], 1448100429
	cmove rbx, r14
.Lc059f:
	mov esi, 16
	mov rdi, r14
	call is_memory_readable
	test al, al
	je .Lc05d3
	cmp dword ptr [r14], 1448101460
	jne .Lc05d3
	call get_default_font_object
	mov r15d, 1
	cmp rax, r14
	je .Lc060a
	mov rdi, r14
	call free
	jmp .Lc060a
.Lc05d3:
	test rbx, rbx
	je .Lc0600
	lea rax, [rip + aMbpv]
	cmp rbx, rax
	je .Lc0600
	mov byte ptr [rbx + 33], 1
	mov r15d, 1
	cmp byte ptr [rbx + 32], 0
	jne .Lc060a
	mov rdi, rbx
	call release_selected_bitmap
	jmp .Lc060a
.Lc05fe:
	xor ebx, ebx
.Lc0600:
	xor r15d, r15d
	test rbx, rbx
	setne r15b
.Lc060a:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size delete_gdi_object, . - delete_gdi_object
.endif

// Creates a 32-bit bitmap in memory and returns its pixel pointer.
.ifndef FROM_C_create_dib_section
	.section .text.create_dib_section,"ax",@progbits
	.globl create_dib_section
	.type create_dib_section,@function
create_dib_section:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rcx
	test rsi, rsi
	je .Lc0708
	mov r15, rsi
	mov eax, dword ptr [rsi + 8]
	mov r14d, eax
	neg r14d
	cmovs r14d, eax
	test rbx, rbx
	je .Lc0714
	mov qword ptr [rbx], 0
	cmp word ptr [r15 + 14], 32
	jne .Lc0714
	mov ecx, dword ptr [r15 + 4]
	test ecx, ecx
	jle .Lc0714
	test eax, eax
	je .Lc0714
	cmp ecx, 8192
	ja .Lc0714
	cmp r14d, 8193
	jae .Lc0714
	cmp dword ptr [r15 + 8], 0
	jle .Lc06b0
	cmp byte ptr [rip + windows_graphics_byte_3d82c9], 0
	jne .Lc06b0
	mov byte ptr [rip + windows_graphics_byte_3d82c9], 1
	lea rdi, [rip + aBottomUpBitmap]
	xor eax, eax
	call write_log_line_cc1cc
.Lc06b0:
	mov edi, 40
	call malloc
	mov r12, rax
	movsxd r13, dword ptr [r15 + 4]
	mov edi, r14d
	imul rdi, r13
	mov esi, 4
	call calloc
	mov r15, rax
	test r12, r12
	je .Lc0738
	test r15, r15
	je .Lc0738
	mov dword ptr [r12], 1448100429
	mov qword ptr [r12 + 8], r15
	mov dword ptr [r12 + 16], r13d
	mov dword ptr [r12 + 20], r14d
	mov dword ptr [r12 + 24], r13d
	mov word ptr [r12 + 32], 0
	mov qword ptr [rbx], r15
	jmp .Lc0726
.Lc0708:
	test rbx, rbx
	je .Lc0714
	mov qword ptr [rbx], 0
.Lc0714:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Lc0723:
	xor r12d, r12d
.Lc0726:
	mov rax, r12
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lc0738:
	lea rdi, [rip + aNoMemoryForAWi]
	mov esi, r13d
	mov edx, r14d
	xor eax, eax
	call write_log_line_cc1cc
	mov rdi, r12
	call free
	mov rdi, r15
	call free
	call get_current_thread_block
	mov dword ptr [rax + 7820], 8
	jmp .Lc0723
	.size create_dib_section, . - create_dib_section
.endif

// Returns true without doing anything.
.ifndef FROM_C_report_gdi_success
	.section .text.report_gdi_success,"ax",@progbits
	.globl report_gdi_success
	.type report_gdi_success,@function
report_gdi_success:
	push rbp
	mov rbp, rsp
	mov eax, 1
	pop rbp
	ret
	.size report_gdi_success, . - report_gdi_success
.endif

// Returns the table of exported GDI text functions.
.ifndef FROM_C_get_gdi_text_export_table
	.section .text.get_gdi_text_export_table,"ax",@progbits
	.globl get_gdi_text_export_table
	.type get_gdi_text_export_table,@function
get_gdi_text_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_graphics_pointer_1f2c78]
	pop rbp
	ret
	.size get_gdi_text_export_table, . - get_gdi_text_export_table
.endif

// Returns the built-in default font object.
.ifndef FROM_C_get_default_font_object
	.section .text.get_default_font_object,"ax",@progbits
	.globl get_default_font_object
	.type get_default_font_object,@function
get_default_font_object:
	push rbp
	mov rbp, rsp
	lea rax, [rip + data_1f2c88]
	pop rbp
	ret
	.size get_default_font_object, . - get_default_font_object
.endif

// Table entry that forwards CreateFontW to the common trampoline.
.ifndef FROM_C_CreateFontW
	.section .text.CreateFontW,"ax",@progbits
	.globl CreateFontW
	.type CreateFontW,@function
CreateFontW:
	lea rax, [rip + create_font_from_face]
	jmp call_function_with_windows_args
	lea rax, [rip + create_font_indirect_wide]
	jmp inside_434d7
	lea rax, [rip + create_font_indirect_ansi]
	jmp inside_434d7
	lea rax, [rip + get_stock_object]
	jmp inside_434d7
	lea rax, [rip + draw_text_line_wide]
	jmp inside_434d7
	lea rax, [rip + draw_text_out_ansi]
	jmp inside_434d7
	.size CreateFontW, . - CreateFontW
.endif

// Table entry that forwards ExtTextOutW to the common trampoline.
.ifndef FROM_C_ExtTextOutW
	.section .text.ExtTextOutW,"ax",@progbits
	.globl ExtTextOutW
	.type ExtTextOutW,@function
ExtTextOutW:
	lea rax, [rip + draw_ext_text_wide]
	jmp call_function_with_windows_args
	lea rax, [rip + get_text_extent_wide]
	jmp inside_434d7
	lea rax, [rip + get_text_extent_ansi]
	jmp inside_434d7
	lea rax, [rip + draw_formatted_text_wide]
	jmp inside_434d7
	lea rax, [rip + draw_formatted_text_ansi]
	jmp inside_434d7
	lea rax, [rip + get_text_metrics_wide]
	jmp inside_434d7
	lea rax, [rip + get_text_metrics_ansi]
	jmp inside_434d7
	lea rax, [rip + set_text_color]
	jmp inside_434d7
	lea rax, [rip + get_text_color]
	jmp inside_434d7
	lea rax, [rip + set_background_color]
	jmp inside_434d7
	lea rax, [rip + get_background_color]
	jmp inside_434d7
	lea rax, [rip + set_text_alignment]
	jmp inside_434d7
	lea rax, [rip + get_text_alignment]
	jmp inside_434d7
	lea rax, [rip + set_background_mode]
	jmp inside_434d7
	lea rax, [rip + get_background_mode]
	jmp inside_434d7
	lea rax, [rip + return_zero_graphics_stub]
	jmp inside_434d7
	.size ExtTextOutW, . - ExtTextOutW
.endif

// Makes a font object with pixel size, weight and family guessed from the face name.
.ifndef FROM_C_create_font_from_face
	.section .text.create_font_from_face,"ax",@progbits
	.globl create_font_from_face
	.type create_font_from_face,@function
create_font_from_face:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15d, r9d
	mov r12d, r8d
	mov r14d, edi
	mov edi, 16
	call malloc
	mov rbx, rax
	test rax, rax
	je .Lc08d9
	test r14d, r14d
	js .Lc08ed
	je .Lc08f7
	cvtsi2ss xmm0, r14d
	divss xmm0, dword ptr [rip + int_16c5f0]
	jmp .Lc08ff
.Lc08d9:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 8
	jmp .Lc0a16
.Lc08ed:
	neg r14d
	cvtsi2ss xmm0, r14d
	jmp .Lc08ff
.Lc08f7:
	movss xmm0, dword ptr [rip + windows_graphics_int_16ca04]
.Lc08ff:
	movss dword ptr [rbp - 44], xmm0
	mov r13, qword ptr [rbp + 72]
	mov r14w, 700
	cmp r12d, 649
	jg .Lc096a
	lea rsi, [rip + aBold]
	mov rdi, r13
	call wide_name_contains
	test al, al
	jne .Lc096a
	lea rsi, [rip + aImpact]
	mov rdi, r13
	call wide_name_contains
	test al, al
	jne .Lc096a
	mov r14w, 600
	cmp r12d, 549
	jg .Lc096a
	lea rsi, [rip + aSemi]
	mov rdi, r13
	call wide_name_contains
	test al, al
	mov eax, 600
	mov r14d, 400
	cmovne r14d, eax
.Lc096a:
	mov dword ptr [rbp - 48], r14d
	test r15d, r15d
	setne r14b
	lea rsi, [rip + aConsol]
	mov rdi, r13
	call wide_name_contains
	mov r15b, 1
	mov r12b, 1
	test al, al
	jne .Lc09b3
	lea rsi, [rip + aMono]
	mov rdi, r13
	call wide_name_contains
	test al, al
	jne .Lc09b3
	lea rsi, [rip + aCourier]
	mov rdi, r13
	call wide_name_contains
	mov r12d, eax
.Lc09b3:
	lea rsi, [rip + aCondensed]
	mov rdi, r13
	call wide_name_contains
	test al, al
	jne .Lc09eb
	lea rsi, [rip + aNarrow]
	mov rdi, r13
	call wide_name_contains
	test al, al
	jne .Lc09eb
	lea rsi, [rip + aImpact]
	mov rdi, r13
	call wide_name_contains
	mov r15d, eax
.Lc09eb:
	cmp dword ptr [rbp + 56], 3
	mov dword ptr [rbx], 1448101460
	movss xmm0, dword ptr [rbp - 44]
	movss dword ptr [rbx + 4], xmm0
	mov eax, dword ptr [rbp - 48]
	mov word ptr [rbx + 8], ax
	mov byte ptr [rbx + 10], r14b
	mov byte ptr [rbx + 11], r12b
	mov byte ptr [rbx + 12], r15b
	sete byte ptr [rbx + 13]
.Lc0a16:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size create_font_from_face, . - create_font_from_face
.endif

// Creates a font from a wide LOGFONT structure.
.ifndef FROM_C_create_font_indirect_wide
	.section .text.create_font_indirect_wide,"ax",@progbits
	.globl create_font_indirect_wide
	.type create_font_indirect_wide,@function
create_font_indirect_wide:
	push rbp
	mov rbp, rsp
	sub rsp, 144
	test rdi, rdi
	je .Lc0ae4
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 32], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	mov word ptr [rbp - 16], 0
	xor eax, eax
.Lc0aa7:
	movzx ecx, word ptr [rdi + 2*rax + 28]
	test cx, cx
	je .Lc0abf
	mov word ptr [rbp + 2*rax - 80], cx
	inc rax
	cmp rax, 32
	jne .Lc0aa7
.Lc0abf:
	mov eax, dword ptr [rdi]
	mov r8d, dword ptr [rdi + 16]
	movzx r9d, byte ptr [rdi + 20]
	movzx ecx, byte ptr [rdi + 26]
	lea rdx, [rbp - 80]
	mov qword ptr [rsp + 56], rdx
	mov dword ptr [rsp + 40], ecx
	mov edi, eax
	call create_font_from_face
	jmp .Lc0af5
.Lc0ae4:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Lc0af5:
	add rsp, 144
	pop rbp
	ret
	.size create_font_indirect_wide, . - create_font_indirect_wide
.endif

// Creates a font from a narrow LOGFONT structure.
.ifndef FROM_C_create_font_indirect_ansi
	.section .text.create_font_indirect_ansi,"ax",@progbits
	.globl create_font_indirect_ansi
	.type create_font_indirect_ansi,@function
create_font_indirect_ansi:
	push rbp
	mov rbp, rsp
	sub rsp, 144
	test rdi, rdi
	je .Lc0b66
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 32], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	mov word ptr [rbp - 16], 0
	xor eax, eax
.Lc0b29:
	movsx ecx, byte ptr [rdi + rax + 28]
	test cx, cx
	je .Lc0b41
	mov word ptr [rbp + 2*rax - 80], cx
	inc rax
	cmp rax, 32
	jne .Lc0b29
.Lc0b41:
	mov eax, dword ptr [rdi]
	mov r8d, dword ptr [rdi + 16]
	movzx r9d, byte ptr [rdi + 20]
	movzx ecx, byte ptr [rdi + 26]
	lea rdx, [rbp - 80]
	mov qword ptr [rsp + 56], rdx
	mov dword ptr [rsp + 40], ecx
	mov edi, eax
	call create_font_from_face
	jmp .Lc0b77
.Lc0b66:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Lc0b77:
	add rsp, 144
	pop rbp
	ret
	.size create_font_indirect_ansi, . - create_font_indirect_ansi
.endif

// Returns the default font for stock font ids, else nothing.
.ifndef FROM_C_get_stock_object
	.section .text.get_stock_object,"ax",@progbits
	.globl get_stock_object
	.type get_stock_object,@function
get_stock_object:
	push rbp
	mov rbp, rsp
	lea ecx, [rdi - 10]
	xor edx, edx
	cmp edi, 15
	lea rax, [rip + data_1f2c88]
	cmove rax, rdx
	cmp ecx, 8
	cmovae rax, rdx
	pop rbp
	ret
	.size get_stock_object, . - get_stock_object
.endif

// Places a wide text line by alignment and draws it into the selected bitmap.
.ifndef FROM_C_draw_text_line_wide
	.section .text.draw_text_line_wide,"ax",@progbits
	.globl draw_text_line_wide
	.type draw_text_line_wide,@function
draw_text_line_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov ebx, r8d
	mov r14, rcx
	mov r15d, edx
	mov r13d, esi
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 80]
	call get_drawing_target
	mov ecx, eax
	xor eax, eax
	test cl, cl
	je .Lc0cc1
	test r14, r14
	jne .Lc0be3
	test ebx, ebx
	jne .Lc0cc1
.Lc0be3:
	mov r12, qword ptr [rbp - 56]
	mov rdi, qword ptr [r12]
	test rdi, rdi
	je .Lc0c00
	call get_font_object
	test rax, rax
	je .Lc0c00
	mov rdx, qword ptr [r12]
	jmp .Lc0c07
.Lc0c00:
	lea rdx, [rip + data_1f2c88]
.Lc0c07:
	mov rdi, r14
	mov esi, ebx
	mov qword ptr [rbp - 48], rdx
	call measure_text_width
	movaps xmm1, xmm0
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r13d
	mov eax, dword ptr [r12 + 16]
	mov ecx, eax
	not ecx
	test cl, 6
	jne .Lc0c38
	mulss xmm1, dword ptr [rip + int_16c700]
	jmp .Lc0c3f
.Lc0c38:
	xorps xmm2, xmm2
	test al, 2
	je .Lc0c42
.Lc0c3f:
	movaps xmm2, xmm1
.Lc0c42:
	subss xmm0, xmm2
	and eax, 24
	cmp eax, 8
	je .Lc0c76
	xor ecx, ecx
	cmp eax, 24
	jne .Lc0c91
	mov rax, qword ptr [rbp - 48]
	movss xmm1, dword ptr [rax + 4]
	mulss xmm1, dword ptr [rip + int_16c6f4]
	addss xmm1, dword ptr [rip + int_16c700]
	roundss xmm1, xmm1, 9
	jmp .Lc0c8d
.Lc0c76:
	mov rax, qword ptr [rbp - 48]
	movss xmm1, dword ptr [rax + 4]
	mulss xmm1, dword ptr [rip + int_16c5f0]
	roundss xmm1, xmm1, 10
.Lc0c8d:
	cvttss2si ecx, xmm1
.Lc0c91:
	sub r15d, ecx
	lea rdi, [rbp - 80]
	mov rax, qword ptr [rdi + 8]
	lea r9, [rbp - 96]
	mov qword ptr [r9], 0
	mov qword ptr [r9 + 8], rax
	mov rsi, r12
	mov edx, r15d
	mov rcx, r14
	mov r8d, ebx
	call draw_text_into_bitmap
	mov eax, 1
.Lc0cc1:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_text_line_wide, . - draw_text_line_wide
.endif

// Gets a device context's data and optionally its bitmap.
.ifndef FROM_C_get_drawing_target
	.section .text.get_drawing_target,"ax",@progbits
	.globl get_drawing_target
	.type get_drawing_target,@function
get_drawing_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdx
	mov r15, rsi
	mov r14, rdi
	call ensure_font_weights_loaded
	mov rdi, r14
	call get_device_context_data
	mov qword ptr [r15], rax
	test rax, rax
	je .Lc0d12
	test rbx, rbx
	je .Lc0d16
	mov rdi, r14
	mov rsi, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp get_selected_bitmap_info
.Lc0d12:
	xor eax, eax
	jmp .Lc0d18
.Lc0d16:
	mov al, 1
.Lc0d18:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_drawing_target, . - get_drawing_target
.endif

// Converts narrow text to wide and draws it.
.ifndef FROM_C_draw_text_out_ansi
	.section .text.draw_text_out_ansi,"ax",@progbits
	.globl draw_text_out_ansi
	.type draw_text_out_ansi,@function
draw_text_out_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13d, r8d
	mov r14, rcx
	mov dword ptr [rbp - 44], edx
	mov r15d, esi
	mov r12, rdi
	test r8d, r8d
	mov edi, 1
	cmovg edi, r8d
	add rdi, rdi
	call malloc
	mov rbx, rax
	test rax, rax
	je .Lc1761
	test r13d, r13d
	jle .Lc1766
	mov edi, 65001
	xor esi, esi
	mov rdx, r14
	mov ecx, r13d
	mov r8, rbx
	mov r9d, r13d
	call convert_utf8_to_utf16
	mov r8d, eax
	jmp .Lc1769
.Lc1761:
	xor r14d, r14d
	jmp .Lc177d
.Lc1766:
	xor r8d, r8d
.Lc1769:
	mov rdi, r12
	mov esi, r15d
	mov edx, dword ptr [rbp - 44]
	mov rcx, rbx
	call draw_text_line_wide
	mov r14d, eax
.Lc177d:
	mov rdi, rbx
	call free
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_text_out_ansi, . - draw_text_out_ansi
.endif

// ExtTextOutW argument shuffle into the wide text drawing routine.
.ifndef FROM_C_draw_ext_text_wide
	.section .text.draw_ext_text_wide,"ax",@progbits
	.globl draw_ext_text_wide
	.type draw_ext_text_wide,@function
draw_ext_text_wide:
	push rbp
	mov rbp, rsp
	mov rcx, r9
	mov r8d, dword ptr [rbp + 16]
	pop rbp
	jmp draw_text_line_wide
	.size draw_ext_text_wide, . - draw_ext_text_wide
.endif

// Returns width and height of a wide string.
.ifndef FROM_C_get_text_extent_wide
	.section .text.get_text_extent_wide,"ax",@progbits
	.globl get_text_extent_wide
	.type get_text_extent_wide,@function
get_text_extent_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rcx
	mov r14d, edx
	mov r15, rsi
	mov r12, rdi
	call ensure_font_weights_loaded
	mov rdi, r12
	call get_device_context_data
	mov r12, rax
	xor eax, eax
	test rbx, rbx
	je .Lc183a
	test r12, r12
	je .Lc183a
	test r15, r15
	jne .Lc17e5
	test r14d, r14d
	jne .Lc183a
.Lc17e5:
	mov rdi, qword ptr [r12]
	test rdi, rdi
	je .Lc17fe
	call get_font_object
	test rax, rax
	je .Lc17fe
	mov r12, qword ptr [r12]
	jmp .Lc1805
.Lc17fe:
	lea r12, [rip + data_1f2c88]
.Lc1805:
	mov rdi, r15
	mov esi, r14d
	mov rdx, r12
	call measure_text_width
	movss xmm1, dword ptr [r12 + 4]
	mulss xmm1, dword ptr [rip + int_16c5f0]
	insertps xmm0, xmm1, 16
	roundps xmm0, xmm0, 10
	cvttps2dq xmm0, xmm0
	movlps qword ptr [rbx], xmm0
	mov eax, 1
.Lc183a:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_text_extent_wide, . - get_text_extent_wide
.endif

// Returns width and height of a narrow string.
.ifndef FROM_C_get_text_extent_ansi
	.section .text.get_text_extent_ansi,"ax",@progbits
	.globl get_text_extent_ansi
	.type get_text_extent_ansi,@function
get_text_extent_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rcx
	mov r12d, edx
	mov r13, rsi
	mov r15, rdi
	test edx, edx
	mov edi, 1
	cmovg edi, edx
	add rdi, rdi
	call malloc
	mov r14, rax
	test rax, rax
	je .Lc1898
	test r12d, r12d
	jle .Lc189c
	mov edi, 65001
	xor esi, esi
	mov rdx, r13
	mov ecx, r12d
	mov r8, r14
	mov r9d, r12d
	call convert_utf8_to_utf16
	mov edx, eax
	jmp .Lc189e
.Lc1898:
	xor ebx, ebx
	jmp .Lc18ae
.Lc189c:
	xor edx, edx
.Lc189e:
	mov rdi, r15
	mov rsi, r14
	mov rcx, rbx
	call get_text_extent_wide
	mov ebx, eax
.Lc18ae:
	mov rdi, r14
	call free
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_text_extent_ansi, . - get_text_extent_ansi
.endif

// DrawTextW: wraps, aligns and draws or measures text in a rectangle.
.ifndef FROM_C_draw_formatted_text_wide
	.section .text.draw_formatted_text_wide,"ax",@progbits
	.globl draw_formatted_text_wide
	.type draw_formatted_text_wide,@function
draw_formatted_text_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1592
	mov rbx, rcx
	mov r14d, edx
	mov r13, rsi
	xorps xmm0, xmm0
	lea rdx, [rbp - 160]
	movaps xmmword ptr [rdx], xmm0
	mov qword ptr [rdx + 16], 0
	xor r15d, r15d
	mov dword ptr [rbp - 44], r8d
	bt r8d, 10
	cmovb rdx, r15
	lea rsi, [rbp - 136]
	call get_drawing_target
	mov qword ptr [rbp - 56], rbx
	test rbx, rbx
	je .Lc1d79
	test r13, r13
	je .Lc1d79
	test al, al
	je .Lc1d79
	test r14d, r14d
	jns .Lc194e
	mov r14d, 4294967295
	mov rax, r13
.Lc1941:
	inc r14d
	cmp word ptr [rax], 0
	lea rax, [rax + 2]
	jne .Lc1941
.Lc194e:
	mov edi, 4096
	call malloc
	mov qword ptr [rbp - 72], rax
	test rax, rax
	je .Lc1d79
	xor ebx, ebx
	test r14d, r14d
	je .Lc19ca
	xor eax, eax
	mov esi, dword ptr [rbp - 44]
	mov rdi, qword ptr [rbp - 72]
.Lc1975:
	movsxd rcx, eax
	movzx ecx, word ptr [r13 + 2*rcx]
	cmp ecx, 13
	je .Lc19bb
	cmp ecx, 38
	jne .Lc1995
	bt esi, 11
	jb .Lc1995
	inc eax
	cmp eax, r14d
	jge .Lc19bb
.Lc1995:
	movsxd rcx, eax
	movzx edx, word ptr [r13 + 2*rcx]
	mov ecx, 32
	cmp dx, 10
	je .Lc19ab
	mov ecx, edx
.Lc19ab:
	test sil, 32
	cmove ecx, edx
	movsxd rdx, ebx
	inc ebx
	mov word ptr [rdi + 2*rdx], cx
.Lc19bb:
	inc eax
	cmp eax, r14d
	jge .Lc19ca
	cmp ebx, 2048
	jl .Lc1975
.Lc19ca:
	mov rax, qword ptr [rbp - 136]
	mov qword ptr [rbp - 104], rax
	mov rdi, qword ptr [rax]
	test rdi, rdi
	je .Lc19f0
	call get_font_object
	test rax, rax
	je .Lc19f0
	mov rax, qword ptr [rbp - 104]
	mov rsi, qword ptr [rax]
	jmp .Lc19f7
.Lc19f0:
	lea rsi, [rip + data_1f2c88]
.Lc19f7:
	lea rdi, [rbp - 1624]
	mov qword ptr [rbp - 80], rsi
	call init_text_rasterizer
	mov rcx, qword ptr [rbp - 56]
	mov eax, dword ptr [rcx + 8]
	sub eax, dword ptr [rcx]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	movss dword ptr [rbp - 64], xmm0
	test ebx, ebx
	jle .Lc1bbd
	xor ecx, ecx
	xorps xmm0, xmm0
	movss dword ptr [rbp - 48], xmm0
	xor esi, esi
	mov r8d, dword ptr [rbp - 44]
	mov r10, qword ptr [rbp - 80]
.Lc1a38:
	mov qword ptr [rbp - 128], rcx
	mov r13d, 4294967295
	xorps xmm0, xmm0
	xorps xmm1, xmm1
	mov dword ptr [rbp - 60], esi
	mov r12d, esi
.Lc1a4e:
	mov r15d, r12d
	movsxd rax, r12d
	mov rcx, qword ptr [rbp - 72]
	movzx r14d, word ptr [rcx + 2*rax]
	cmp r14d, 10
	je .Lc1b25
	lea r12d, [r15 + 1]
	lea eax, [r14 - 55296]
	cmp eax, 1023
	movss dword ptr [rbp - 92], xmm1
	movss dword ptr [rbp - 88], xmm0
	ja .Lc1ab5
	cmp r12d, ebx
	jge .Lc1ab5
	movsxd rcx, r12d
	mov rdx, qword ptr [rbp - 72]
	movzx ecx, word ptr [rdx + 2*rcx]
	mov edx, ecx
	and edx, 64512
	cmp edx, 56320
	jne .Lc1ab5
	shl eax, 10
	lea r12d, [r15 + 2]
	lea r14d, [rax + rcx]
	add r14d, 9216
.Lc1ab5:
	mov edi, r14d
	lea rsi, [rbp - 1624]
	call measure_glyph_advance
	xor eax, eax
	mov r10, qword ptr [rbp - 80]
	cmp byte ptr [r10 + 12], 0
	sete cl
	movss xmm2, dword ptr [rbp - 88]
	movaps xmm1, xmm2
	cmp r14d, 32
	je .Lc1ae5
	movss xmm1, dword ptr [rbp - 92]
.Lc1ae5:
	cmove r13d, r15d
	mov al, cl
	lea rcx, [rip + data_16d2d0]
	mulss xmm0, dword ptr [rcx + 4*rax]
	addss xmm0, xmm2
	mov r8d, dword ptr [rbp - 44]
	test r8b, 16
	je .Lc1b17
	ucomiss xmm0, dword ptr [rbp - 64]
	jbe .Lc1b17
	cmp r15d, dword ptr [rbp - 60]
	jle .Lc1b17
	cmp r14d, 32
	jne .Lc1b2a
.Lc1b17:
	mov r15d, r12d
	cmp r12d, ebx
	jl .Lc1a4e
	jmp .Lc1b42
.Lc1b25:
	mov r12d, r15d
	jmp .Lc1b42
.Lc1b2a:
	lea r12d, [r13 + 1]
	cmp r13d, dword ptr [rbp - 60]
	cmovle r12d, r15d
	cmovg r15d, r13d
	jg .Lc1b3f
	movaps xmm1, xmm2
.Lc1b3f:
	movaps xmm0, xmm1
.Lc1b42:
	mov rdx, qword ptr [rbp - 128]
	lea rax, [rdx + 2*rdx]
	mov ecx, dword ptr [rbp - 60]
	mov dword ptr [rbp + 4*rax - 928], ecx
	mov dword ptr [rbp + 4*rax - 924], r15d
	movss dword ptr [rbp + 4*rax - 920], xmm0
	cmp r12d, ebx
	jge .Lc1b81
	movsxd rax, r12d
	xor esi, esi
	mov rcx, qword ptr [rbp - 72]
	cmp word ptr [rcx + 2*rax], 10
	sete sil
	add esi, r12d
	jmp .Lc1b84
.Lc1b81:
	mov esi, r12d
.Lc1b84:
	lea rax, [rdx + 1]
	movss xmm3, dword ptr [rbp - 48]
	movaps xmm1, xmm3
	cmpunordss xmm1, xmm3
	movaps xmm2, xmm1
	andps xmm2, xmm0
	maxss xmm0, xmm3
	andnps xmm1, xmm0
	orps xmm1, xmm2
	movss dword ptr [rbp - 48], xmm1
	cmp esi, ebx
	jge .Lc1bcf
	cmp rdx, 63
	mov rcx, rax
	jb .Lc1a38
	jmp .Lc1bcf
.Lc1bbd:
	xor eax, eax
	xorps xmm0, xmm0
	movss dword ptr [rbp - 48], xmm0
	mov r8d, dword ptr [rbp - 44]
	mov r10, qword ptr [rbp - 80]
.Lc1bcf:
	movss xmm0, dword ptr [r10 + 4]
	mulss xmm0, dword ptr [rip + int_16c5f0]
	roundss xmm0, xmm0, 10
	cvttss2si esi, xmm0
	imul esi, eax
	bt r8d, 10
	jae .Lc1c1a
	xorps xmm0, xmm0
	roundss xmm0, dword ptr [rbp - 48], 10
	cvttss2si ecx, xmm0
	mov rdx, qword ptr [rbp - 56]
	movq xmm0, qword ptr [rdx]
	movd xmm1, ecx
	pinsrd xmm1, esi, 1
	paddd xmm1, xmm0
	movq qword ptr [rdx + 8], xmm1
.Lc1c1a:
	mov ecx, r8d
	not ecx
	test cl, 36
	jne .Lc1c3b
	mov rdx, qword ptr [rbp - 56]
	mov ecx, dword ptr [rdx + 4]
	sub ecx, esi
	add ecx, dword ptr [rdx + 12]
	mov ebx, ecx
	shr ebx, 31
	add ebx, ecx
	sar ebx
	jmp .Lc1c52
.Lc1c3b:
	test cl, 40
	jne .Lc1c4b
	mov rcx, qword ptr [rbp - 56]
	mov ebx, dword ptr [rcx + 12]
	sub ebx, esi
	jmp .Lc1c52
.Lc1c4b:
	mov rcx, qword ptr [rbp - 56]
	mov ebx, dword ptr [rcx + 4]
.Lc1c52:
	mov qword ptr [rbp - 88], rsi
	mov rcx, qword ptr [rbp - 152]
	mov qword ptr [rbp - 120], 0
	mov qword ptr [rbp - 112], rcx
	bt r8d, 8
	jb .Lc1ca5
	mov rdx, rcx
	shr rdx, 32
	mov r9, qword ptr [rbp - 56]
	mov esi, dword ptr [r9 + 8]
	mov edi, dword ptr [r9 + 12]
	cmp ecx, esi
	cmovl esi, ecx
	cmp edx, edi
	cmovl edi, edx
	movq xmm0, qword ptr [r9]
	xorps xmm1, xmm1
	pmaxsd xmm1, xmm0
	movq qword ptr [rbp - 120], xmm1
	mov dword ptr [rbp - 112], esi
	mov dword ptr [rbp - 108], edi
.Lc1ca5:
	bt r8d, 10
	jb .Lc1d60
	test eax, eax
	je .Lc1d60
	mov r15d, eax
	lea r13, [rbp - 920]
	xor r14d, r14d
	lea r12, [rbp - 120]
.Lc1cc9:
	mov rax, qword ptr [rbp - 56]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, dword ptr [rax]
	test r8b, 1
	jne .Lc1ced
	test r8b, 2
	je .Lc1d04
	addss xmm0, dword ptr [rbp - 64]
	subss xmm0, dword ptr [r13]
	jmp .Lc1d04
.Lc1ced:
	movss xmm1, dword ptr [rbp - 64]
	subss xmm1, dword ptr [r13]
	mulss xmm1, dword ptr [rip + int_16c700]
	addss xmm0, xmm1
.Lc1d04:
	movss xmm1, dword ptr [r10 + 4]
	mulss xmm1, dword ptr [rip + int_16c5f0]
	roundss xmm1, xmm1, 10
	cvttss2si edx, xmm1
	imul edx, r14d
	add edx, ebx
	movsxd rax, dword ptr [r13 - 8]
	mov rcx, qword ptr [rbp - 72]
	lea rcx, [rcx + 2*rax]
	mov r8d, dword ptr [r13 - 4]
	sub r8d, eax
	lea rdi, [rbp - 160]
	mov rsi, qword ptr [rbp - 104]
	mov r9, r12
	call draw_text_into_bitmap
	mov r10, qword ptr [rbp - 80]
	inc r14
	add r13, 12
	cmp r14, r15
	mov r8d, dword ptr [rbp - 44]
	jb .Lc1cc9
.Lc1d60:
	mov rdi, qword ptr [rbp - 72]
	call free
	lea rdi, [rbp - 1624]
	call destroy_text_rasterizer
	mov r15, qword ptr [rbp - 88]
.Lc1d79:
	mov eax, r15d
	add rsp, 1592
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_formatted_text_wide, . - draw_formatted_text_wide
.endif

// DrawTextA: converts to wide and calls the wide version.
.ifndef FROM_C_draw_formatted_text_ansi
	.section .text.draw_formatted_text_ansi,"ax",@progbits
	.globl draw_formatted_text_ansi
	.type draw_formatted_text_ansi,@function
draw_formatted_text_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rsi, rsi
	je .Lc1df6
	mov r14, rcx
	mov ebx, edx
	mov r13, rsi
	mov r15, rdi
	mov dword ptr [rbp - 44], r8d
	test edx, edx
	jns .Lc1dbf
	mov rdi, r13
	call strlen
	mov rbx, rax
.Lc1dbf:
	movsxd rax, ebx
	lea rdi, [2*rax + 2]
	call malloc
	mov r12, rax
	test rax, rax
	je .Lc1dfa
	test ebx, ebx
	je .Lc1dfe
	mov edi, 65001
	xor esi, esi
	mov rdx, r13
	mov ecx, ebx
	mov r8, r12
	mov r9d, ebx
	call convert_utf8_to_utf16
	mov edx, eax
	jmp .Lc1e00
.Lc1df6:
	xor ebx, ebx
	jmp .Lc1e1c
.Lc1dfa:
	xor ebx, ebx
	jmp .Lc1e14
.Lc1dfe:
	xor edx, edx
.Lc1e00:
	mov rdi, r15
	mov rsi, r12
	mov rcx, r14
	mov r8d, dword ptr [rbp - 44]
	call draw_formatted_text_wide
	mov ebx, eax
.Lc1e14:
	mov rdi, r12
	call free
.Lc1e1c:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_formatted_text_ansi, . - draw_formatted_text_ansi
.endif

// Fills the wide text metrics of the selected font.
.ifndef FROM_C_get_text_metrics_wide
	.section .text.get_text_metrics_wide,"ax",@progbits
	.globl get_text_metrics_wide
	.type get_text_metrics_wide,@function
get_text_metrics_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 744
	mov rbx, rsi
	mov r14, rdi
	call ensure_font_weights_loaded
	mov rdi, r14
	call get_device_context_data
	mov r14, rax
	xor eax, eax
	test rbx, rbx
	je .Lc1fca
	test r14, r14
	je .Lc1fca
	mov rdi, qword ptr [r14]
	test rdi, rdi
	je .Lc1e82
	call get_font_object
	test rax, rax
	je .Lc1e82
	mov r15, qword ptr [r14]
	jmp .Lc1e89
.Lc1e82:
	lea r15, [rip + data_1f2c88]
.Lc1e89:
	lea rdi, [rbp - 776]
	mov rsi, r15
	call init_text_rasterizer
	movss xmm0, dword ptr [r15 + 4]
	movss xmm1, dword ptr [rip + int_16c5f0]
	mulss xmm1, xmm0
	roundss xmm1, xmm1, 10
	cvttss2si r13d, xmm1
	cvttss2si eax, xmm0
	mulss xmm0, dword ptr [rip + int_16c6f4]
	addss xmm0, dword ptr [rip + int_16c700]
	roundss xmm0, xmm0, 9
	cvttss2si ecx, xmm0
	mov dword ptr [rbp - 44], ecx
	mov r12d, r13d
	sub r12d, ecx
	mov r14d, r13d
	sub r14d, eax
	mov edi, 120
	lea rsi, [rbp - 776]
	call measure_glyph_advance
	movaps xmmword ptr [rbp - 80], xmm0
	movd xmm0, dword ptr [r15 + 12]
	movdqa xmmword ptr [rbp - 64], xmm0
	mov edi, 87
	lea rsi, [rbp - 776]
	call measure_glyph_advance
	movdqa xmm1, xmm0
	movzx edx, word ptr [r15 + 8]
	mov cl, byte ptr [r15 + 10]
	mov al, byte ptr [r15 + 11]
	xor al, 1
	movdqa xmm2, xmmword ptr [rbp - 64]
	pinsrb xmm2, byte ptr [r15 + 12], 1
	mov dword ptr [rbx], r13d
	mov esi, dword ptr [rbp - 44]
	mov dword ptr [rbx + 4], esi
	mov dword ptr [rbx + 8], r12d
	mov dword ptr [rbx + 12], r14d
	pxor xmm0, xmm0
	pcmpeqb xmm0, xmm2
	pmovsxbd xmm0, xmm0
	movaps xmm2, xmmword ptr [rip + windows_graphics_block_16b840]
	blendvps xmm2, xmmword ptr [rip + block_16b8d0], xmm0
	mov dword ptr [rbx + 16], 0
	movaps xmm0, xmmword ptr [rbp - 80]
	insertps xmm0, xmm1, 16
	mulps xmm0, xmm2
	roundps xmm0, xmm0, 10
	cvttps2dq xmm0, xmm0
	movlps qword ptr [rbx + 20], xmm0
	mov dword ptr [rbx + 28], edx
	movabs rdx, 412316860416
	mov qword ptr [rbx + 32], rdx
	mov dword ptr [rbx + 40], 96
	movabs rdx, 9007469854392352
	mov qword ptr [rbx + 44], rdx
	mov byte ptr [rbx + 52], cl
	mov word ptr [rbx + 53], 0
	mov byte ptr [rbx + 55], al
	mov byte ptr [rbx + 56], 0
	lea rdi, [rbp - 776]
	call destroy_text_rasterizer
	mov eax, 1
.Lc1fca:
	add rsp, 744
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_text_metrics_wide, . - get_text_metrics_wide
.endif

// Fills the narrow text metrics of the selected font.
.ifndef FROM_C_get_text_metrics_ansi
	.section .text.get_text_metrics_ansi,"ax",@progbits
	.globl get_text_metrics_ansi
	.type get_text_metrics_ansi,@function
get_text_metrics_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 744
	mov rbx, rsi
	mov r14, rdi
	call ensure_font_weights_loaded
	mov rdi, r14
	call get_device_context_data
	mov r14, rax
	xor eax, eax
	test rbx, rbx
	je .Lc2172
	test r14, r14
	je .Lc2172
	mov rdi, qword ptr [r14]
	test rdi, rdi
	je .Lc2031
	call get_font_object
	test rax, rax
	je .Lc2031
	mov r15, qword ptr [r14]
	jmp .Lc2038
.Lc2031:
	lea r15, [rip + data_1f2c88]
.Lc2038:
	lea rdi, [rbp - 776]
	mov rsi, r15
	call init_text_rasterizer
	movss xmm0, dword ptr [r15 + 4]
	movss xmm1, dword ptr [rip + int_16c5f0]
	mulss xmm1, xmm0
	roundss xmm1, xmm1, 10
	cvttss2si r12d, xmm1
	cvttss2si eax, xmm0
	mulss xmm0, dword ptr [rip + int_16c6f4]
	addss xmm0, dword ptr [rip + int_16c700]
	roundss xmm0, xmm0, 9
	cvttss2si ecx, xmm0
	mov dword ptr [rbp - 44], ecx
	mov r13d, r12d
	sub r13d, ecx
	mov r14d, r12d
	sub r14d, eax
	mov edi, 120
	lea rsi, [rbp - 776]
	call measure_glyph_advance
	movaps xmmword ptr [rbp - 80], xmm0
	movd xmm0, dword ptr [r15 + 12]
	movdqa xmmword ptr [rbp - 64], xmm0
	mov edi, 87
	lea rsi, [rbp - 776]
	call measure_glyph_advance
	movdqa xmm1, xmm0
	movzx edx, word ptr [r15 + 8]
	mov cl, byte ptr [r15 + 10]
	mov al, byte ptr [r15 + 11]
	movdqa xmm2, xmmword ptr [rbp - 64]
	pinsrb xmm2, byte ptr [r15 + 12], 1
	xor al, 1
	mov dword ptr [rbx], r12d
	mov esi, dword ptr [rbp - 44]
	mov dword ptr [rbx + 4], esi
	mov dword ptr [rbx + 8], r13d
	pxor xmm0, xmm0
	pcmpeqb xmm0, xmm2
	pmovsxbd xmm0, xmm0
	movaps xmm2, xmmword ptr [rip + windows_graphics_block_16b840]
	blendvps xmm2, xmmword ptr [rip + block_16b8d0], xmm0
	mov dword ptr [rbx + 12], r14d
	mov dword ptr [rbx + 16], 0
	movaps xmm0, xmmword ptr [rbp - 80]
	insertps xmm0, xmm1, 16
	mulps xmm0, xmm2
	roundps xmm0, xmm0, 10
	cvttps2dq xmm0, xmm0
	movlps qword ptr [rbx + 20], xmm0
	mov dword ptr [rbx + 28], edx
	movabs rdx, 412316860416
	mov qword ptr [rbx + 32], rdx
	movabs rdx, 2323856445650501728
	mov qword ptr [rbx + 40], rdx
	mov byte ptr [rbx + 48], cl
	mov word ptr [rbx + 49], 0
	mov byte ptr [rbx + 51], al
	mov byte ptr [rbx + 52], 0
	lea rdi, [rbp - 776]
	call destroy_text_rasterizer
	mov eax, 1
.Lc2172:
	add rsp, 744
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_text_metrics_ansi, . - get_text_metrics_ansi
.endif

// Sets the text color and returns the old one.
.ifndef FROM_C_set_text_color
	.section .text.set_text_color,"ax",@progbits
	.globl set_text_color
	.type set_text_color,@function
set_text_color:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	call get_device_context_data
	test rax, rax
	je .Lc21a1
	mov rcx, rax
	mov eax, dword ptr [rax + 8]
	mov dword ptr [rcx + 8], ebx
	jmp .Lc21a6
.Lc21a1:
	mov eax, 4294967295
.Lc21a6:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size set_text_color, . - set_text_color
.endif

// Returns the text color of a device context.
.ifndef FROM_C_get_text_color
	.section .text.get_text_color,"ax",@progbits
	.globl get_text_color
	.type get_text_color,@function
get_text_color:
	push rbp
	mov rbp, rsp
	call get_device_context_data
	test rax, rax
	je .Lc21c0
	mov eax, dword ptr [rax + 8]
	jmp .Lc21c5
.Lc21c0:
	mov eax, 4294967295
.Lc21c5:
	pop rbp
	ret
	.size get_text_color, . - get_text_color
.endif

// Sets the background color and returns the old one.
.ifndef FROM_C_set_background_color
	.section .text.set_background_color,"ax",@progbits
	.globl set_background_color
	.type set_background_color,@function
set_background_color:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	call get_device_context_data
	test rax, rax
	je .Lc21e4
	mov rcx, rax
	mov eax, dword ptr [rax + 12]
	mov dword ptr [rcx + 12], ebx
	jmp .Lc21e9
.Lc21e4:
	mov eax, 4294967295
.Lc21e9:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size set_background_color, . - set_background_color
.endif

// Returns the background color of a device context.
.ifndef FROM_C_get_background_color
	.section .text.get_background_color,"ax",@progbits
	.globl get_background_color
	.type get_background_color,@function
get_background_color:
	push rbp
	mov rbp, rsp
	call get_device_context_data
	test rax, rax
	je .Lc2203
	mov eax, dword ptr [rax + 12]
	jmp .Lc2208
.Lc2203:
	mov eax, 4294967295
.Lc2208:
	pop rbp
	ret
	.size get_background_color, . - get_background_color
.endif

// Sets the text alignment and returns the old one.
.ifndef FROM_C_set_text_alignment
	.section .text.set_text_alignment,"ax",@progbits
	.globl set_text_alignment
	.type set_text_alignment,@function
set_text_alignment:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	call get_device_context_data
	test rax, rax
	je .Lc2227
	mov rcx, rax
	mov eax, dword ptr [rax + 16]
	mov dword ptr [rcx + 16], ebx
	jmp .Lc222c
.Lc2227:
	mov eax, 4294967295
.Lc222c:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size set_text_alignment, . - set_text_alignment
.endif

// Returns the text alignment of a device context.
.ifndef FROM_C_get_text_alignment
	.section .text.get_text_alignment,"ax",@progbits
	.globl get_text_alignment
	.type get_text_alignment,@function
get_text_alignment:
	push rbp
	mov rbp, rsp
	call get_device_context_data
	test rax, rax
	je .Lc2246
	mov eax, dword ptr [rax + 16]
	jmp .Lc224b
.Lc2246:
	mov eax, 4294967295
.Lc224b:
	pop rbp
	ret
	.size get_text_alignment, . - get_text_alignment
.endif

// Sets transparent or opaque background and returns the old mode.
.ifndef FROM_C_set_background_mode
	.section .text.set_background_mode,"ax",@progbits
	.globl set_background_mode
	.type set_background_mode,@function
set_background_mode:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, esi
	mov r15, rdi
	call get_device_context_data
	test rax, rax
	je .Lc2285
	cmp byte ptr [rax + 20], 1
	mov r14d, 2
	sbb r14d, 0
	mov rdi, r15
	call get_device_context_data
	cmp ebx, 1
	setne byte ptr [rax + 20]
	jmp .Lc2288
.Lc2285:
	xor r14d, r14d
.Lc2288:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_background_mode, . - set_background_mode
.endif

// Returns the background mode.
.ifndef FROM_C_get_background_mode
	.section .text.get_background_mode,"ax",@progbits
	.globl get_background_mode
	.type get_background_mode,@function
get_background_mode:
	push rbp
	mov rbp, rsp
	call get_device_context_data
	test rax, rax
	je .Lc22b2
	cmp byte ptr [rax + 20], 1
	mov eax, 2
	sbb eax, 0
	jmp .Lc22b4
.Lc22b2:
	xor eax, eax
.Lc22b4:
	pop rbp
	ret
	.size get_background_mode, . - get_background_mode
.endif

// Stub that returns zero.
.ifndef FROM_C_return_zero_graphics_stub
	.section .text.return_zero_graphics_stub,"ax",@progbits
	.globl return_zero_graphics_stub
	.type return_zero_graphics_stub,@function
return_zero_graphics_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	int3
	int3
	.size return_zero_graphics_stub, . - return_zero_graphics_stub
.endif

// Checks that the first four bytes of an object can be read.
.ifndef FROM_C_is_gdiplus_object_readable
	.section .text.is_gdiplus_object_readable,"ax",@progbits
	.globl is_gdiplus_object_readable
	.type is_gdiplus_object_readable,@function
is_gdiplus_object_readable:
	push rbp
	mov rbp, rsp
	mov esi, 4
	pop rbp
	jmp is_memory_readable
	int3
	.size is_gdiplus_object_readable, . - is_gdiplus_object_readable
.endif

// Multiplies the color channels of a pixel by its alpha.
.ifndef FROM_C_premultiply_color_by_alpha
	.section .text.premultiply_color_by_alpha,"ax",@progbits
	.globl premultiply_color_by_alpha
	.type premultiply_color_by_alpha,@function
premultiply_color_by_alpha:
	push rbp
	mov rbp, rsp
	mov eax, edi
	shr eax, 24
	mov ecx, edi
	and ecx, 16711935
	imul ecx, eax
	lea edx, [rcx + 8388736]
	mov esi, edi
	shr esi, 8
	and esi, 16711935
	imul esi, eax
	lea eax, [rsi + 8388736]
	shr edx, 8
	and edx, 16711935
	add ecx, edx
	add ecx, 8388736
	shr ecx, 8
	and ecx, 16711935
	movzx eax, ah
	add eax, esi
	add eax, 8388736
	and eax, 65280
	and edi, 4278190080
	or eax, edi
	or eax, ecx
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
	.size premultiply_color_by_alpha, . - premultiply_color_by_alpha
.endif

// Rasterizes outlines with anti-aliasing and blends the color into a target.
.ifndef FROM_C_fill_path_with_coverage
	.section .text.fill_path_with_coverage,"ax",@progbits
	.globl fill_path_with_coverage
	.type fill_path_with_coverage,@function
fill_path_with_coverage:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1240
	mov dword ptr [rbp - 140], r9d
	mov qword ptr [rbp - 56], r8
	mov eax, dword ptr [rbp + 24]
	add edx, dword ptr [rsi]
	mov r14d, dword ptr [rbp + 16]
	add ecx, dword ptr [rsi + 4]
	cmp edx, r14d
	cmovg r14d, edx
	mov ebx, dword ptr [rsi + 8]
	add ebx, edx
	cmp ebx, eax
	cmovge ebx, eax
	xor r8d, r8d
	test ecx, ecx
	mov r10d, 0
	cmovg r10d, ecx
	mov qword ptr [rbp - 224], rsi
	mov eax, dword ptr [rsi + 12]
	add eax, ecx
	mov r11d, dword ptr [rdi + 16]
	mov r9d, dword ptr [rdi + 20]
	cmp eax, r9d
	cmovge eax, r9d
	mov rsi, rdi
	test r14d, r14d
	cmovle r14d, r8d
	cmp ebx, r11d
	cmovge ebx, r11d
	cmp byte ptr [rdi + 60], 0
	je .Lc23e5
	mov edi, dword ptr [rsi + 64]
	mov r8d, dword ptr [rsi + 68]
	cmp r14d, edi
	cmovle r14d, edi
	add edi, dword ptr [rsi + 72]
	cmp ebx, edi
	cmovge ebx, edi
	cmp r10d, r8d
	cmovle r10d, r8d
	add r8d, dword ptr [rsi + 76]
	cmp eax, r8d
	cmovge eax, r8d
.Lc23e5:
	mov r15d, ebx
	mov dword ptr [rbp - 68], r14d
	sub r15d, r14d
	jle .Lc2d8e
	cmp r10d, eax
	jge .Lc2d8e
	mov edi, dword ptr [rbp - 68]
	mov r8d, edi
	sub edi, edx
	movsxd rdi, edi
	mov qword ptr [rbp - 200], rdi
	movsxd rdx, edx
	mov edi, ebx
	mov qword ptr [rbp - 232], rdi
	mov r12d, r10d
	movsxd rcx, ecx
	mov eax, eax
	mov qword ptr [rbp - 216], rax
	mov rax, rdx
	neg rax
	mov qword ptr [rbp - 160], rax
	mov rax, r12
	mov qword ptr [rbp - 192], rcx
	sub rax, rcx
	mov qword ptr [rbp - 88], rax
	not rdx
	mov qword ptr [rbp - 208], rdx
	lea rax, [4*r12]
	mov qword ptr [rbp - 80], rax
	mov qword ptr [rbp - 152], r8
	lea rax, [4*r8]
	mov qword ptr [rbp - 184], rax
	mov dword ptr [rbp - 48], ebx
	mov qword ptr [rbp - 64], rsi
	mov dword ptr [rbp - 44], r15d
	jmp .Lc24ad
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc2490:
	mov r12, qword ptr [rbp - 96]
	inc r12
	inc qword ptr [rbp - 88]
	add qword ptr [rbp - 80], 4
	cmp r12, qword ptr [rbp - 216]
	jae .Lc2d8e
.Lc24ad:
	test r12b, 7
	jne .Lc24c5
	cmp byte ptr [rbp - 140], 0
	je .Lc24c5
	call yield_if_running_too_long
	mov rsi, qword ptr [rbp - 64]
.Lc24c5:
	mov rax, qword ptr [rbp - 224]
	movsxd rcx, dword ptr [rax + 8]
	mov qword ptr [rbp - 136], rcx
	mov rax, qword ptr [rax + 16]
	mov qword ptr [rbp - 128], rax
	cmp byte ptr [rsi + 60], 0
	mov qword ptr [rbp - 96], r12
	je .Lc2510
	movsxd rax, dword ptr [rsi + 68]
	mov rcx, r12
	sub rcx, rax
	movsxd r13, dword ptr [rsi + 72]
	imul r13, rcx
	add r13, qword ptr [rsi + 80]
	jmp .Lc2513
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc2510:
	xor r13d, r13d
.Lc2513:
	mov rcx, qword ptr [rsi + 8]
	movsxd rsi, dword ptr [rsi + 24]
	mov rax, qword ptr [rbp - 56]
	mov r9, qword ptr [rax + 24]
	test r9, r9
	mov qword ptr [rbp - 176], rcx
	mov qword ptr [rbp - 168], rsi
	je .Lc2820
	mov rax, qword ptr [rbp - 160]
	mov rdx, qword ptr [rbp - 128]
	lea r14, [rdx + rax]
	mov rdi, qword ptr [rbp - 88]
	imul rdi, qword ptr [rbp - 136]
	add r14, rdi
	mov rax, qword ptr [rbp - 208]
	add rax, rdx
	add rdi, rax
	mov qword ptr [rbp - 104], rdi
	lea rax, [r13 - 1]
	mov qword ptr [rbp - 248], rax
	mov rax, qword ptr [rbp - 80]
	imul rax, rsi
	add rax, rcx
	mov qword ptr [rbp - 240], rax
	mov eax, dword ptr [rbp - 68]
	mov r15d, eax
	.byte 0x0f,0x1f,0x40,0x00
.Lc2590:
	lea eax, [r15 + 256]
	cmp eax, ebx
	mov ecx, ebx
	mov dword ptr [rbp - 112], eax
	cmovl ecx, eax
	cmp ebx, r15d
	mov dword ptr [rbp - 120], ecx
	jle .Lc25e0
	mov rax, qword ptr [rbp - 64]
	movsxd rdx, dword ptr [rax + 64]
	movsxd r15, r15d
	movsxd rax, ecx
	mov rcx, r13
	sub rcx, rdx
	jmp .Lc25cc
	nop
.Lc25c0:
	inc r15
	cmp r15, rax
	jge .Lc27f0
.Lc25cc:
	cmp byte ptr [r14 + r15], 0
	je .Lc25c0
	test r13, r13
	je .Lc25e0
	cmp byte ptr [rcx + r15], 0
	je .Lc25c0
	nop
.Lc25e0:
	movsxd rbx, r15d
	mov eax, dword ptr [rbp - 120]
	mov r12d, eax
	cmp eax, r15d
	mov rsi, qword ptr [rbp - 104]
	jle .Lc265b
	mov eax, dword ptr [rbp - 48]
	mov r12d, dword ptr [rbp - 112]
	cmp eax, r12d
	cmovl r12d, eax
	mov rax, qword ptr [rbp - 64]
	movsxd rdx, dword ptr [rax + 64]
	movsxd rax, r12d
	mov rcx, qword ptr [rbp - 248]
	sub rcx, rdx
	jmp .Lc262b
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc2620:
	dec rax
	dec r12d
	cmp rax, rbx
	jle .Lc265b
.Lc262b:
	cmp byte ptr [rsi + rax], 0
	je .Lc2620
	test r13, r13
	je .Lc263c
	cmp byte ptr [rcx + rax], 0
	je .Lc2620
.Lc263c:
	mov rax, qword ptr [rbp - 56]
	mov rdi, qword ptr [rax + 16]
	mov ecx, r12d
	sub ecx, r15d
	mov esi, r15d
	mov rdx, qword ptr [rbp - 96]
	lea r8, [rbp - 1280]
	call r9
.Lc265b:
	cmp r15d, r12d
	jge .Lc27f0
	movsxd rax, r12d
	lea rcx, [r14 + rbx]
	mov rdx, qword ptr [rbp - 240]
	lea rdx, [rdx + 4*rbx]
	lea rsi, [rbx + r13]
	sub rax, rbx
	xor edi, edi
	jmp .Lc26a0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc2690:
	mov dword ptr [rdx + 4*rdi], r8d
	inc rdi
	cmp rax, rdi
	je .Lc27f0
.Lc26a0:
	movzx r8d, byte ptr [rcx + rdi]
	movzx r9d, r8w
	test r13, r13
	je .Lc26d8
	mov r8, qword ptr [rbp - 64]
	movsxd r8, dword ptr [r8 + 64]
	mov r10, rsi
	sub r10, r8
	movzx r8d, byte ptr [r10 + rdi]
	imul r8d, r9d
	add r8d, 127
	movzx r8d, r8w
	imul r9d, r8d, 32897
	shr r9d, 23
.Lc26d8:
	mov r8d, dword ptr [rbp + 4*rdi - 1280]
	cmp r9d, 255
	je .Lc2753
	mov r10d, r8d
	and r10d, 16711935
	imul r10d, r9d
	lea r11d, [r10 + 8388736]
	shr r8d, 8
	and r8d, 16711935
	imul r8d, r9d
	lea r9d, [r8 + 8388736]
	shr r11d, 8
	and r11d, 16711935
	add r10d, r11d
	add r10d, 8388736
	shr r10d, 8
	and r10d, 16711935
	shr r9d, 8
	and r9d, 16711935
	add r8d, r9d
	add r8d, 8388736
	and r8d, 4278255360
	or r8d, r10d
.Lc2753:
	cmp r8d, 4278190079
	ja .Lc2690
	mov r9d, dword ptr [rdx + 4*rdi]
	mov r10d, r8d
	not r10d
	shr r10d, 24
	mov r11d, r9d
	and r11d, 16711935
	imul r11d, r10d
	lea ebx, [r11 + 8388736]
	shr r9d, 8
	and r9d, 16711935
	imul r9d, r10d
	lea r10d, [r9 + 8388736]
	shr ebx, 8
	and ebx, 16711935
	add r11d, ebx
	add r11d, 8388736
	shr r11d, 8
	and r11d, 16711935
	shr r10d, 8
	and r10d, 16711935
	add r9d, r10d
	add r9d, 8388736
	and r9d, 4278255360
	add r9d, r8d
	add r9d, r11d
	mov r8d, r9d
	jmp .Lc2690
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc27f0:
	mov rax, qword ptr [rbp - 56]
	mov r9, qword ptr [rax + 24]
	test r9, r9
	setne al
	mov ebx, dword ptr [rbp - 48]
	cmp dword ptr [rbp - 112], ebx
	jge .Lc2815
	mov ecx, dword ptr [rbp - 120]
	mov r15d, ecx
	test r9, r9
	jne .Lc2590
.Lc2815:
	test al, al
	je .Lc282d
	jmp .Lc2beb
	.byte 0x66,0x90
.Lc2820:
	xor r9d, r9d
	xor eax, eax
	test al, al
	jne .Lc2beb
.Lc282d:
	mov rax, qword ptr [rbp - 56]
	cmp qword ptr [rax + 8], 0
	mov edx, dword ptr [rbp - 68]
	mov r15d, dword ptr [rbp - 44]
	jne .Lc2beb
	mov rax, qword ptr [rbp - 64]
	movsxd rcx, dword ptr [rax + 64]
	movsxd rax, edx
	sub rax, rcx
	add rax, r13
	test r13, r13
	cmove rax, r13
	test r15d, r15d
	jle .Lc2beb
	mov rdx, qword ptr [rbp - 96]
	mov rcx, rdx
	sub rcx, qword ptr [rbp - 192]
	mov rbx, qword ptr [rbp - 136]
	imul rcx, rbx
	mov r14, qword ptr [rbp - 128]
	add rcx, r14
	mov r12, qword ptr [rbp - 168]
	imul rdx, r12
	mov r10, qword ptr [rbp - 176]
	lea rdx, [r10 + 4*rdx]
	mov r11, qword ptr [rbp - 200]
	add rcx, r11
	mov qword ptr [rbp - 120], rcx
	mov rcx, qword ptr [rbp - 152]
	lea rcx, [rdx + 4*rcx]
	mov qword ptr [rbp - 104], rcx
	mov rcx, qword ptr [rbp - 56]
	mov esi, dword ptr [rcx]
	mov edi, esi
	and edi, 16711935
	mov r8d, esi
	shr r8d, 8
	and r8d, 16711935
	movd xmm0, esi
	pshufd xmm0, xmm0, 0
	mov r9d, esi
	not r9d
	shr r9d, 24
	movd xmm1, r9d
	pshuflw xmm1, xmm1, 0
	pshufd xmm1, xmm1, 0
	mov rcx, qword ptr [rbp - 184]
	add r10, rcx
	mov r9, qword ptr [rbp - 80]
	imul r9, r12
	add r9, r10
	add r11, r14
	mov rcx, qword ptr [rbp - 88]
	imul rcx, rbx
	add rcx, r11
	mov qword ptr [rbp - 112], rcx
	xor r14d, r14d
	jmp .Lc2943
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc2930:
	mov ebx, r11d
.Lc2933:
	mov r15d, dword ptr [rbp - 44]
.Lc2937:
	mov r14d, ebx
	cmp ebx, r15d
	jge .Lc2be0
.Lc2943:
	lea ebx, [r14 + 8]
	cmp ebx, r15d
	jle .Lc2ab0
.Lc2950:
	mov r15d, dword ptr [rbp - 44]
	cmp r14d, r15d
	jge .Lc2ac0
	cmp ebx, r15d
	cmovge ebx, r15d
	movsxd r11, r14d
	movsxd rbx, ebx
	mov rcx, qword ptr [rbp - 112]
	lea r14, [rcx + r11]
	jmp .Lc298f
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc2980:
	mov dword ptr [r9 + 4*r11], r15d
.Lc2984:
	inc r11
	inc r14
	cmp r11, rbx
	jge .Lc2930
.Lc298f:
	movzx r15d, byte ptr [r14]
	test rax, rax
	je .Lc29c0
	movzx r12d, byte ptr [rax + r11]
	movzx r15d, r15w
	imul r15d, r12d
	add r15d, 127
	movzx r15d, r15w
	imul r12d, r15d, 32897
	shr r12d, 23
	test r12d, r12d
	jne .Lc29c9
	jmp .Lc2984
	nop
.Lc29c0:
	movzx r12d, r15w
	test r12d, r12d
	je .Lc2984
.Lc29c9:
	mov r15d, esi
	cmp r12d, 255
	je .Lc2a2a
	mov r15d, r12d
	imul r15d, edi
	lea edx, [r15 + 8388736]
	imul r12d, r8d
	lea r10d, [r12 + 8388736]
	shr edx, 8
	and edx, 16711935
	add edx, r15d
	add edx, 8388736
	shr edx, 8
	and edx, 16711935
	shr r10d, 8
	and r10d, 16711935
	lea r15d, [r10 + r12]
	add r15d, 8388736
	and r15d, 4278255360
	or r15d, edx
.Lc2a2a:
	cmp r15d, 4278190079
	ja .Lc2980
	mov r12d, dword ptr [r9 + 4*r11]
	mov edx, r15d
	not edx
	shr edx, 24
	mov r10d, r12d
	and r10d, 16711935
	imul r10d, edx
	lea ecx, [r10 + 8388736]
	shr r12d, 8
	and r12d, 16711935
	imul r12d, edx
	lea edx, [r12 + 8388736]
	shr ecx, 8
	and ecx, 16711935
	add ecx, r10d
	add ecx, 8388736
	shr ecx, 8
	and ecx, 16711935
	shr edx, 8
	and edx, 16711935
	add edx, r12d
	add edx, 8388736
	and edx, 4278255360
	add edx, r15d
	add edx, ecx
	mov r15d, edx
	jmp .Lc2980
	nop
.Lc2ab0:
	movsxd r11, r14d
	test rax, rax
	je .Lc2ac8
	mov r15, qword ptr [rax + r11]
	jmp .Lc2acf
	.byte 0x66,0x90
.Lc2ac0:
	mov ebx, r14d
	jmp .Lc2937
.Lc2ac8:
	mov r15, -1
.Lc2acf:
	mov rcx, qword ptr [rbp - 120]
	mov r12, qword ptr [rcx + r11]
	test r12, r12
	je .Lc2933
	test r15, r15
	je .Lc2933
	cmp r12, -1
	jne .Lc2950
	cmp r15, -1
	jne .Lc2950
	cmp esi, 4278190080
	jb .Lc2b1b
	mov rcx, qword ptr [rbp - 104]
	movdqu xmmword ptr [rcx + 4*r11], xmm0
	movdqu xmmword ptr [rcx + 4*r11 + 16], xmm0
	jmp .Lc2933
.Lc2b1b:
	mov rcx, qword ptr [rbp - 104]
	movdqu xmm3, xmmword ptr [rcx + 4*r11]
	movdqu xmm2, xmmword ptr [rcx + 4*r11 + 16]
	pmovzxbw xmm4, xmm3
	pmullw xmm4, xmm1
	movdqa xmm6, xmmword ptr [rip + windows_graphics_block_16b850]
	paddw xmm4, xmm6
	movdqa xmm5, xmm4
	psrlw xmm5, 8
	paddw xmm5, xmm4
	psrlw xmm5, 8
	pxor xmm7, xmm7
	punpckhbw xmm3, xmm7
	pmullw xmm3, xmm1
	paddw xmm3, xmm6
	movdqa xmm4, xmm3
	psrlw xmm4, 8
	paddw xmm4, xmm3
	psrlw xmm4, 8
	packuswb xmm5, xmm4
	paddd xmm5, xmm0
	movdqu xmmword ptr [rcx + 4*r11], xmm5
	pmovzxbw xmm3, xmm2
	pmullw xmm3, xmm1
	paddw xmm3, xmm6
	movdqa xmm4, xmm3
	psrlw xmm4, 8
	paddw xmm4, xmm3
	psrlw xmm4, 8
	punpckhbw xmm2, xmm7
	pmullw xmm2, xmm1
	paddw xmm2, xmm6
	movdqa xmm3, xmm2
	psrlw xmm3, 8
	paddw xmm3, xmm2
	psrlw xmm3, 8
	packuswb xmm4, xmm3
	paddd xmm4, xmm0
	movdqu xmmword ptr [rcx + 4*r11 + 16], xmm4
	jmp .Lc2933
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc2be0:
	mov rax, qword ptr [rbp - 56]
	mov r9, qword ptr [rax + 24]
	mov ebx, dword ptr [rbp - 48]
.Lc2beb:
	test r9, r9
	mov rsi, qword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 176]
	jne .Lc2490
	mov rax, qword ptr [rbp - 168]
	imul rax, qword ptr [rbp - 80]
	add r14, rax
	mov rax, qword ptr [rbp - 128]
	add rax, qword ptr [rbp - 160]
	mov r12, qword ptr [rbp - 136]
	imul r12, qword ptr [rbp - 88]
	add r12, rax
	mov r15, qword ptr [rbp - 152]
	jmp .Lc2c51
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc2c40:
	xor eax, eax
	mov ebx, dword ptr [rbp - 48]
.Lc2c45:
	inc r15
	test rax, rax
	jne .Lc2490
.Lc2c51:
	mov rax, qword ptr [rbp - 56]
	mov rax, qword ptr [rax + 8]
	test rax, rax
	je .Lc2490
	cmp r15, qword ptr [rbp - 232]
	jae .Lc2490
	movzx ebx, byte ptr [r12 + r15]
	test r13, r13
	je .Lc2c9a
	movsxd rcx, dword ptr [rsi + 64]
	mov rdx, r13
	sub rdx, rcx
	movzx ecx, byte ptr [rdx + r15]
	imul ecx, ebx
	add ecx, 127
	movzx ecx, cx
	imul ebx, ecx, 32897
	shr ebx, 23
.Lc2c9a:
	test ebx, ebx
	je .Lc2c40
	mov rcx, qword ptr [rbp - 56]
	mov rdi, qword ptr [rcx + 16]
	mov esi, r15d
	mov rdx, qword ptr [rbp - 96]
	call rax
	cmp ebx, 255
	je .Lc2d0a
	mov ecx, eax
	and ecx, 16711935
	imul ecx, ebx
	lea edx, [rcx + 8388736]
	shr eax, 8
	and eax, 16711935
	imul eax, ebx
	lea esi, [rax + 8388736]
	shr edx, 8
	and edx, 16711935
	add ecx, edx
	add ecx, 8388736
	shr ecx, 8
	and ecx, 16711935
	shr esi, 8
	and esi, 16711935
	add eax, esi
	add eax, 8388736
	and eax, 4278255360
	or eax, ecx
.Lc2d0a:
	cmp eax, 4278190079
	ja .Lc2d76
	mov ecx, dword ptr [r14 + 4*r15]
	mov edx, eax
	not edx
	shr edx, 24
	mov esi, ecx
	and esi, 16711935
	imul esi, edx
	lea edi, [rsi + 8388736]
	shr ecx, 8
	and ecx, 16711935
	imul ecx, edx
	lea edx, [rcx + 8388736]
	shr edi, 8
	and edi, 16711935
	add esi, edi
	add esi, 8388736
	shr esi, 8
	and esi, 16711935
	shr edx, 8
	and edx, 16711935
	add ecx, edx
	add ecx, 8388736
	and ecx, 4278255360
	add ecx, eax
	add ecx, esi
	mov eax, ecx
.Lc2d76:
	mov ebx, dword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 64]
	mov dword ptr [r14 + 4*r15], eax
	mov rax, qword ptr [rbp - 56]
	mov rax, qword ptr [rax + 24]
	jmp .Lc2c45
.Lc2d8e:
	add rsp, 1240
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size fill_path_with_coverage, . - fill_path_with_coverage
.endif

// Prepares edge lists from points and fills them.
.ifndef FROM_C_fill_outlines_in_target
	.section .text.fill_outlines_in_target,"ax",@progbits
	.globl fill_outlines_in_target
	.type fill_outlines_in_target,@function
fill_outlines_in_target:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 32], 0
	mov rax, qword ptr [rsi]
	cmp rax, qword ptr [rsi + 8]
	je .Lc2e1e
	mov rbx, rdx
	mov r14, rdi
	mov eax, dword ptr [rdi + 16]
	mov r8d, dword ptr [rdi + 20]
	sub rsp, 8
	movzx r10d, cl
	lea r9, [rbp - 64]
	mov rdi, rsi
	xor esi, esi
	xor edx, edx
	mov ecx, eax
	push r10
	call rasterize_path
	add rsp, 16
	cmp dword ptr [rbp - 56], 0
	je .Lc2e1e
	lea rsi, [rbp - 64]
	mov rdi, r14
	xor edx, edx
	xor ecx, ecx
	mov r8, rbx
	mov r9d, 1
	push 1048576
	push 0
	call fill_path_with_coverage
	add rsp, 16
.Lc2e1e:
	mov rdi, qword ptr [rbp - 48]
	test rdi, rdi
	je .Lc2e30
	mov qword ptr [rbp - 40], rdi
	call operator_delete
.Lc2e30:
	add rsp, 48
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
	.size fill_outlines_in_target, . - fill_outlines_in_target
.endif

// Returns the table of exported GDI+ functions.
.ifndef FROM_C_get_gdiplus_export_table
	.section .text.get_gdiplus_export_table,"ax",@progbits
	.globl get_gdiplus_export_table
	.type get_gdiplus_export_table,@function
get_gdiplus_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_graphics_pointer_1f2e10]
	pop rbp
	ret
	int3
	int3
	int3
	lea rax, [rip + start_gdiplus]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + shutdown_gdiplus]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + create_graphics_path]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + delete_graphics_path]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	.size get_gdiplus_export_table, . - get_gdiplus_export_table
.endif

// Adds an elliptic arc to a path as points.
.ifndef FROM_C_GdipAddPathArc
	.section .text.GdipAddPathArc,"ax",@progbits
	.globl GdipAddPathArc
	.type GdipAddPathArc,@function
GdipAddPathArc:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 240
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
	movaps xmmword ptr [rbp - 240], xmm3
	movaps xmmword ptr [rbp - 256], xmm1
	mov r14d, 2
	test rcx, rcx
	je .Lc30c6
	mov rbx, rcx
	movaps xmmword ptr [rbp - 272], xmm2
	mov esi, 4
	mov rdi, rcx
	call is_memory_readable
	test al, al
	je .Lc30c6
	cmp dword ptr [rbx], 1447514115
	jne .Lc30c6
	movss xmm0, dword ptr [rbp + 48]
	movaps xmm3, xmmword ptr [rbp - 240]
	insertps xmm3, xmm0, 16
	mulps xmm3, xmmword ptr [rip + block_16c210]
	movss xmm0, dword ptr [rbp + 64]
	movss xmm1, dword ptr [rip + windows_graphics_int_16c6d8]
	maxss xmm1, xmm0
	movss xmm2, dword ptr [rip + windows_graphics_int_16c86c]
	movaps xmm4, xmm2
	cmpltss xmm4, xmm0
	movaps xmm0, xmm4
	andnps xmm0, xmm1
	andps xmm4, xmm2
	orps xmm4, xmm0
	movaps xmm0, xmmword ptr [rip + block_16bde0]
	movaps xmmword ptr [rbp - 240], xmm3
	movaps xmm1, xmm3
	andps xmm1, xmm0
	pshufd xmm2, xmm1, 245
	addss xmm2, xmm1
	xorps xmm1, xmm1
	sqrtss xmm1, xmm2
	movaps xmmword ptr [rbp - 288], xmm4
	andps xmm0, xmm4
	mulss xmm0, xmm1
	divss xmm0, dword ptr [rip + windows_graphics_int_16c790]
	cvttss2si eax, xmm0
	xor r14d, r14d
	cmp eax, -2
	jl .Lc30c6
	cmp eax, 94
	mov r15d, 94
	cmovl r15d, eax
	lea eax, [r15 + 2]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	movss dword ptr [rbp - 212], xmm0
	lea r14, [rbx + 8]
	movaps xmm0, xmmword ptr [rbp - 256]
	insertps xmm0, dword ptr [rbp - 272], 16
	addps xmm0, xmmword ptr [rbp - 240]
	movaps xmmword ptr [rbp - 256], xmm0
	add r15d, 3
	xor r12d, r12d
	jmp .Lc3024
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc3010:
	mov rdi, r14
	call path_move_to
.Lc3018:
	inc r12d
	cmp r15d, r12d
	je .Lc30c3
.Lc3024:
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r12d
	mulss xmm0, dword ptr [rbp - 288]
	divss xmm0, dword ptr [rbp - 212]
	addss xmm0, dword ptr [rbp + 56]
	mulss xmm0, dword ptr [rip + windows_graphics_int_16ca3c]
	movss dword ptr [rbp - 216], xmm0
	call import_thunk_math_1e0
	movaps xmmword ptr [rbp - 272], xmm0
	movss xmm0, dword ptr [rbp - 216]
	call import_thunk_math_268
	movaps xmm1, xmmword ptr [rbp - 272]
	insertps xmm1, xmm0, 16
	movaps xmm0, xmm1
	mulps xmm0, xmmword ptr [rbp - 240]
	addps xmm0, xmmword ptr [rbp - 256]
	mov rcx, qword ptr [rbx + 8]
	mov rax, qword ptr [rbx + 16]
	cmp rcx, rax
	je .Lc3010
	mov rdx, qword ptr [rbx + 40]
	cmp qword ptr [rbx + 32], rdx
	je .Lc30b6
	mov edx, dword ptr [rdx - 4]
	sub rax, rcx
	sar rax, 3
	cmp rax, rdx
	je .Lc3010
.Lc30b6:
	mov rdi, r14
	call push_path_point
	jmp .Lc3018
.Lc30c3:
	xor r14d, r14d
.Lc30c6:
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
	add rsp, 240
	pop rbx
	pop rdi
	pop rsi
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
	.size GdipAddPathArc, . - GdipAddPathArc
.endif

// Adds a Bezier curve to a path.
.ifndef FROM_C_GdipAddPathBezier
	.section .text.GdipAddPathBezier,"ax",@progbits
	.globl GdipAddPathBezier
	.type GdipAddPathBezier,@function
GdipAddPathBezier:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 208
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
	mov ebx, 2
	test rcx, rcx
	je .Lc323d
	mov r14, rcx
	movaps xmmword ptr [rbp - 208], xmm2
	movaps xmmword ptr [rbp - 224], xmm1
	movaps xmmword ptr [rbp - 240], xmm3
	mov esi, 4
	mov rdi, rcx
	call is_memory_readable
	test al, al
	je .Lc323d
	cmp dword ptr [r14], 1447514115
	jne .Lc323d
	lea rbx, [r14 + 8]
	movaps xmm0, xmmword ptr [rbp - 224]
	insertps xmm0, dword ptr [rbp - 208], 16
	mov rcx, qword ptr [r14 + 8]
	mov rax, qword ptr [r14 + 16]
	cmp rcx, rax
	je .Lc31ef
	mov rdx, qword ptr [r14 + 40]
	cmp qword ptr [r14 + 32], rdx
	je .Lc31f9
	mov edx, dword ptr [rdx - 4]
	sub rax, rcx
	sar rax, 3
	cmp rax, rdx
	jne .Lc31f9
.Lc31ef:
	mov rdi, rbx
	call path_move_to
	jmp .Lc3201
.Lc31f9:
	mov rdi, rbx
	call push_path_point
.Lc3201:
	movaps xmm0, xmmword ptr [rbp - 240]
	movss xmm1, dword ptr [rbp + 48]
	insertps xmm0, xmm1, 16
	movss xmm1, dword ptr [rbp + 56]
	movss xmm2, dword ptr [rbp + 64]
	insertps xmm1, xmm2, 16
	movss xmm2, dword ptr [rbp + 72]
	movss xmm3, dword ptr [rbp + 80]
	insertps xmm2, xmm3, 16
	mov rdi, rbx
	call add_cubic_curve
	xor ebx, ebx
.Lc323d:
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
	add rsp, 208
	pop rbx
	pop rdi
	pop rsi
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
	.size GdipAddPathBezier, . - GdipAddPathBezier
.endif

// Adds a line segment to a path.
.ifndef FROM_C_GdipAddPathLine
	.section .text.GdipAddPathLine,"ax",@progbits
	.globl GdipAddPathLine
	.type GdipAddPathLine,@function
GdipAddPathLine:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 208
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
	mov ebx, 2
	test rcx, rcx
	je .Lc3385
	mov r14, rcx
	movaps xmmword ptr [rbp - 208], xmm2
	movaps xmmword ptr [rbp - 224], xmm1
	movaps xmmword ptr [rbp - 240], xmm3
	mov esi, 4
	mov rdi, rcx
	call is_memory_readable
	test al, al
	je .Lc3385
	cmp dword ptr [r14], 1447514115
	jne .Lc3385
	lea rbx, [r14 + 8]
	movaps xmm0, xmmword ptr [rbp - 224]
	insertps xmm0, dword ptr [rbp - 208], 16
	mov rcx, qword ptr [r14 + 8]
	mov rax, qword ptr [r14 + 16]
	cmp rcx, rax
	je .Lc3357
	mov rdx, qword ptr [r14 + 40]
	cmp qword ptr [r14 + 32], rdx
	je .Lc3361
	mov edx, dword ptr [rdx - 4]
	sub rax, rcx
	sar rax, 3
	cmp rax, rdx
	jne .Lc3361
.Lc3357:
	mov rdi, rbx
	call path_move_to
	jmp .Lc3369
.Lc3361:
	mov rdi, rbx
	call push_path_point
.Lc3369:
	movaps xmm0, xmmword ptr [rbp - 240]
	movss xmm1, dword ptr [rbp + 48]
	insertps xmm0, xmm1, 16
	mov rdi, rbx
	call push_path_point
	xor ebx, ebx
.Lc3385:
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
	add rsp, 208
	pop rbx
	pop rdi
	pop rsi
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
	int3
	int3
	lea rax, [rip + close_path_figure]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + create_solid_brush]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + delete_brush]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	.size GdipAddPathLine, . - GdipAddPathLine
.endif

// Creates a pen with color and width.
.ifndef FROM_C_GdipCreatePen1
	.section .text.GdipCreatePen1,"ax",@progbits
	.globl GdipCreatePen1
	.type GdipCreatePen1,@function
GdipCreatePen1:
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
	mov rbx, r9
	movss dword ptr [rbp - 196], xmm1
	mov r14d, ecx
	mov edi, 12
	call operator_new
	mov dword ptr [rax + 4], r14d
	movss xmm0, dword ptr [rbp - 196]
	movss dword ptr [rax + 8], xmm0
	test rbx, rbx
	je .Lc3497
	mov dword ptr [rax], 1447514116
	mov qword ptr [rbx], rax
	xor eax, eax
	jmp .Lc34a4
.Lc3497:
	mov rdi, rax
	call operator_delete
	mov eax, 2
.Lc34a4:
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
	int3
	lea rax, [rip + delete_pen]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + create_graphics_from_image]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + create_graphics_from_dc]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + delete_graphics_context]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + set_pixel_offset_mode]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + accept_quality_setting]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + check_graphics_context]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + reset_world_transform]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	.size GdipCreatePen1, . - GdipCreatePen1
.endif

// Applies a translation to the drawing transform.
.ifndef FROM_C_GdipTranslateWorldTransform
	.section .text.GdipTranslateWorldTransform,"ax",@progbits
	.globl GdipTranslateWorldTransform
	.type GdipTranslateWorldTransform,@function
GdipTranslateWorldTransform:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 232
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
	movaps xmm0, xmmword ptr [rip + block_16c4f0]
	movaps xmmword ptr [rbp - 240], xmm0
	movss dword ptr [rbp - 224], xmm1
	movss dword ptr [rbp - 220], xmm2
	mov r15d, 2
	test rcx, rcx
	je .Lc364c
	mov r14d, r9d
	mov rbx, rcx
	mov esi, 4
	mov rdi, rcx
	call is_memory_readable
	test al, al
	je .Lc364c
	cmp dword ptr [rbx], 1447514113
	jne .Lc364c
	add rbx, 32
	lea rdi, [rbp - 264]
	test r14d, r14d
	je .Lc3625
	lea rsi, [rbp - 240]
	mov rdx, rbx
	jmp .Lc362f
.Lc3625:
	lea rdx, [rbp - 240]
	mov rsi, rbx
.Lc362f:
	call multiply_affine_transforms
	mov rax, qword ptr [rbp - 248]
	mov qword ptr [rbx + 16], rax
	movups xmm0, xmmword ptr [rbp - 264]
	movups xmmword ptr [rbx], xmm0
	xor r15d, r15d
.Lc364c:
	mov eax, r15d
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
	add rsp, 232
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size GdipTranslateWorldTransform, . - GdipTranslateWorldTransform
.endif

// Applies a scale to the drawing transform.
.ifndef FROM_C_GdipScaleWorldTransform
	.section .text.GdipScaleWorldTransform,"ax",@progbits
	.globl GdipScaleWorldTransform
	.type GdipScaleWorldTransform,@function
GdipScaleWorldTransform:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 216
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
	movss dword ptr [rbp - 232], xmm1
	mov qword ptr [rbp - 228], 0
	movss dword ptr [rbp - 220], xmm2
	mov qword ptr [rbp - 216], 0
	mov r15d, 2
	test rcx, rcx
	je .Lc3784
	mov r14d, r9d
	mov rbx, rcx
	mov esi, 4
	mov rdi, rcx
	call is_memory_readable
	test al, al
	je .Lc3784
	cmp dword ptr [rbx], 1447514113
	jne .Lc3784
	add rbx, 32
	lea rdi, [rbp - 256]
	test r14d, r14d
	je .Lc375d
	lea rsi, [rbp - 232]
	mov rdx, rbx
	jmp .Lc3767
.Lc375d:
	lea rdx, [rbp - 232]
	mov rsi, rbx
.Lc3767:
	call multiply_affine_transforms
	mov rax, qword ptr [rbp - 240]
	mov qword ptr [rbx + 16], rax
	movups xmm0, xmmword ptr [rbp - 256]
	movups xmmword ptr [rbx], xmm0
	xor r15d, r15d
.Lc3784:
	mov eax, r15d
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
	add rsp, 216
	pop rbx
	pop rdi
	pop rsi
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
	.size GdipScaleWorldTransform, . - GdipScaleWorldTransform
.endif

// Applies a rotation to the drawing transform.
.ifndef FROM_C_GdipRotateWorldTransform
	.section .text.GdipRotateWorldTransform,"ax",@progbits
	.globl GdipRotateWorldTransform
	.type GdipRotateWorldTransform,@function
GdipRotateWorldTransform:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 232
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
	mov r14d, r8d
	movaps xmm0, xmm1
	mov rbx, rcx
	mulss xmm0, dword ptr [rip + int_16c96c]
	divss xmm0, dword ptr [rip + int_16c8c0]
	movss dword ptr [rbp - 212], xmm0
	call import_thunk_math_1e0
	movss dword ptr [rbp - 216], xmm0
	movss xmm0, dword ptr [rbp - 212]
	call import_thunk_math_268
	movss xmm1, dword ptr [rbp - 216]
	movss dword ptr [rbp - 240], xmm1
	movss dword ptr [rbp - 236], xmm0
	xorps xmm0, xmmword ptr [rip + block_16c1e0]
	movss dword ptr [rbp - 232], xmm0
	movss dword ptr [rbp - 228], xmm1
	mov qword ptr [rbp - 224], 0
	mov r15d, 2
	test rbx, rbx
	je .Lc390d
	mov esi, 4
	mov rdi, rbx
	call is_memory_readable
	test al, al
	je .Lc390d
	cmp dword ptr [rbx], 1447514113
	jne .Lc390d
	add rbx, 32
	lea rdi, [rbp - 264]
	test r14d, r14d
	je .Lc38e6
	lea rsi, [rbp - 240]
	mov rdx, rbx
	jmp .Lc38f0
.Lc38e6:
	lea rdx, [rbp - 240]
	mov rsi, rbx
.Lc38f0:
	call multiply_affine_transforms
	mov rax, qword ptr [rbp - 248]
	mov qword ptr [rbx + 16], rax
	movups xmm0, xmmword ptr [rbp - 264]
	movups xmmword ptr [rbx], xmm0
	xor r15d, r15d
.Lc390d:
	mov eax, r15d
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
	add rsp, 232
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	int3
	lea rax, [rip + reset_clip_region]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + set_clip_path]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + inside_c4e30]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	.size GdipRotateWorldTransform, . - GdipRotateWorldTransform
.endif

// Fills a transformed rectangle with a brush.
.ifndef FROM_C_GdipFillRectangle
	.section .text.GdipFillRectangle,"ax",@progbits
	.globl GdipFillRectangle
	.type GdipFillRectangle,@function
GdipFillRectangle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 480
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
	movss dword ptr [rbp - 212], xmm3
	movss dword ptr [rbp - 216], xmm2
	mov r14, rdx
	test rcx, rcx
	je .Lc3a1e
	mov r15, rcx
	mov esi, 4
	mov rdi, rcx
	call is_memory_readable
	xor ebx, ebx
	test al, al
	je .Lc3a20
	cmp dword ptr [r15], 1447514113
	cmove rbx, r15
	jmp .Lc3a20
.Lc3a1e:
	xor ebx, ebx
.Lc3a20:
	mov r15d, 2
	test r14, r14
	je .Lc3cf9
	mov esi, 4
	mov rdi, r14
	call is_memory_readable
	test al, al
	je .Lc3cf9
	test rbx, rbx
	je .Lc3cf9
	cmp dword ptr [r14], 1447514117
	jne .Lc3cf9
	movss xmm0, dword ptr [rbp + 56]
	movss xmm1, dword ptr [rbp + 48]
	movss xmm2, dword ptr [rbp - 216]
	movss dword ptr [rbp - 256], xmm2
	movss xmm3, dword ptr [rbp - 212]
	movss dword ptr [rbp - 252], xmm3
	addss xmm1, xmm2
	movss dword ptr [rbp - 248], xmm1
	movss dword ptr [rbp - 244], xmm3
	movss dword ptr [rbp - 240], xmm1
	addss xmm0, xmm3
	movss dword ptr [rbp - 236], xmm0
	movss dword ptr [rbp - 232], xmm2
	movss dword ptr [rbp - 228], xmm0
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 416], xmm0
	movaps xmmword ptr [rbp - 432], xmm0
	movaps xmmword ptr [rbp - 448], xmm0
	movaps xmmword ptr [rbp - 464], xmm0
	mov qword ptr [rbp - 400], 0
	lea r15, [rbp - 464]
	lea rsi, [rbp - 256]
	mov rdi, r15
	mov edx, 4
	call append_oriented_polygon
	movaps xmm0, xmmword ptr [rip + block_16c4f0]
	movaps xmmword ptr [rbp - 384], xmm0
	movss xmm0, dword ptr [rbx + 56]
	movss dword ptr [rbp - 368], xmm0
	movss dword ptr [rbp - 364], xmm0
	lea rdx, [rbx + 32]
	lea r12, [rbp - 520]
	lea rsi, [rbp - 384]
	mov rdi, r12
	call multiply_affine_transforms
	lea rdi, [rbp - 384]
	mov rsi, r15
	mov rdx, r12
	call transform_path_points
	mov eax, dword ptr [r14 + 4]
	mov ecx, eax
	shr ecx, 24
	mov edx, eax
	and edx, 16711935
	imul edx, ecx
	lea r8d, [rdx + 8388736]
	mov r9d, eax
	shr r9d, 8
	and r9d, 16711935
	imul r9d, ecx
	lea ecx, [r9 + 8388736]
	shr r8d, 8
	and r8d, 16711935
	add edx, r8d
	add edx, 8388736
	shr edx, 8
	and edx, 16711935
	movzx ecx, ch
	add ecx, r9d
	add ecx, 8388736
	and ecx, 65280
	and eax, 4278190080
	or eax, ecx
	or eax, edx
	mov dword ptr [rbp - 496], eax
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 488], xmm0
	mov qword ptr [rbp - 472], 0
	movaps xmmword ptr [rbp - 288], xmm0
	movaps xmmword ptr [rbp - 304], xmm0
	mov qword ptr [rbp - 272], 0
	mov rax, qword ptr [rbp - 384]
	cmp rax, qword ptr [rbp - 376]
	je .Lc3c5c
	mov ecx, dword ptr [rbx + 16]
	mov r8d, dword ptr [rbx + 20]
	sub rsp, 8
	lea rdi, [rbp - 384]
	lea r9, [rbp - 304]
	xor esi, esi
	xor edx, edx
	push 0
	call rasterize_path
	add rsp, 16
	cmp dword ptr [rbp - 296], 0
	je .Lc3c5c
	lea rsi, [rbp - 304]
	lea r8, [rbp - 496]
	mov rdi, rbx
	xor edx, edx
	xor ecx, ecx
	mov r9d, 1
	push 1048576
	push 0
	call fill_path_with_coverage
	add rsp, 16
.Lc3c5c:
	mov rdi, qword ptr [rbp - 288]
	test rdi, rdi
	je .Lc3c74
	mov qword ptr [rbp - 280], rdi
	call operator_delete
.Lc3c74:
	mov rdi, qword ptr [rbp - 336]
	test rdi, rdi
	je .Lc3c85
	call operator_delete
.Lc3c85:
	mov rdi, qword ptr [rbp - 360]
	test rdi, rdi
	je .Lc3c9d
	mov qword ptr [rbp - 352], rdi
	call operator_delete
.Lc3c9d:
	mov rdi, qword ptr [rbp - 384]
	test rdi, rdi
	je .Lc3cb5
	mov qword ptr [rbp - 376], rdi
	call operator_delete
.Lc3cb5:
	mov rdi, qword ptr [rbp - 416]
	test rdi, rdi
	je .Lc3cc6
	call operator_delete
.Lc3cc6:
	mov rdi, qword ptr [rbp - 440]
	test rdi, rdi
	je .Lc3cde
	mov qword ptr [rbp - 432], rdi
	call operator_delete
.Lc3cde:
	mov rdi, qword ptr [rbp - 464]
	test rdi, rdi
	je .Lc3cf6
	mov qword ptr [rbp - 456], rdi
	call operator_delete
.Lc3cf6:
	xor r15d, r15d
.Lc3cf9:
	mov eax, r15d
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
	add rsp, 480
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	lea rax, [rip + clear_graphics_surface]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + draw_graphics_path]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	.size GdipFillRectangle, . - GdipFillRectangle
.endif

// Draws a line with a pen.
.ifndef FROM_C_GdipDrawLine
	.section .text.GdipDrawLine,"ax",@progbits
	.globl GdipDrawLine
	.type GdipDrawLine,@function
GdipDrawLine:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 440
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
	movaps xmmword ptr [rbp - 240], xmm3
	mov r14, rdx
	test rcx, rcx
	movaps xmmword ptr [rbp - 256], xmm2
	je .Lc3dfa
	mov r15, rcx
	mov esi, 4
	mov rdi, rcx
	call is_memory_readable
	xor ebx, ebx
	test al, al
	je .Lc3dfc
	cmp dword ptr [r15], 1447514113
	cmove rbx, r15
	jmp .Lc3dfc
.Lc3dfa:
	xor ebx, ebx
.Lc3dfc:
	mov r15d, 2
	test r14, r14
	je .Lc4136
	mov esi, 4
	mov rdi, r14
	call is_memory_readable
	test al, al
	je .Lc4136
	test rbx, rbx
	je .Lc4136
	cmp dword ptr [r14], 1447514116
	jne .Lc4136
	movaps xmm0, xmmword ptr [rip + block_16c4f0]
	movaps xmmword ptr [rbp - 336], xmm0
	movss xmm0, dword ptr [rbx + 56]
	movss dword ptr [rbp - 320], xmm0
	movss dword ptr [rbp - 316], xmm0
	lea rdx, [rbx + 32]
	lea rdi, [rbp - 360]
	lea rsi, [rbp - 336]
	call multiply_affine_transforms
	movddup xmm0, qword ptr [rbp - 360]
	movddup xmm1, qword ptr [rbp - 352]
	movddup xmm2, qword ptr [rbp - 344]
	movaps xmm4, xmmword ptr [rbp - 240]
	movss xmm3, dword ptr [rbp + 56]
	shufps xmm4, xmm3, 0
	mulps xmm4, xmm1
	movaps xmm3, xmmword ptr [rbp - 256]
	movss xmm1, dword ptr [rbp + 48]
	shufps xmm3, xmm1, 0
	mulps xmm3, xmm0
	addps xmm3, xmm4
	addps xmm3, xmm2
	movaps xmm0, xmm3
	unpckhpd xmm0, xmm3
	movaps xmm2, xmm0
	subss xmm2, xmm3
	subps xmm0, xmm3
	movshdup xmm4, xmm0
	movaps xmm0, xmm4
	mulss xmm0, xmm4
	movaps xmm1, xmm2
	mulss xmm1, xmm2
	addss xmm1, xmm0
	sqrtss xmm1, xmm1
	movss xmm0, dword ptr [rip + int_16c9ac]
	ucomiss xmm0, xmm1
	ja .Lc4133
	movss xmm0, dword ptr [r14 + 8]
	movss dword ptr [rbp - 212], xmm0
	lea rdi, [rbp - 360]
	movaps xmmword ptr [rbp - 256], xmm3
	movaps xmmword ptr [rbp - 240], xmm2
	movaps xmmword ptr [rbp - 416], xmm4
	movss dword ptr [rbp - 216], xmm1
	call get_transform_scale
	mulss xmm0, dword ptr [rbp - 212]
	movss xmm1, dword ptr [rip + int_16c700]
	mulss xmm0, xmm1
	maxss xmm0, xmm1
	divss xmm0, dword ptr [rbp - 216]
	movaps xmm1, xmmword ptr [rbp - 416]
	xorps xmm1, xmmword ptr [rip + block_16c1e0]
	insertps xmm1, dword ptr [rbp - 240], 28
	movddup xmm1, xmm1
	shufps xmm0, xmm0, 0
	mulps xmm0, xmm1
	movaps xmm2, xmmword ptr [rbp - 256]
	movaps xmm1, xmm2
	addps xmm1, xmm0
	movaps xmmword ptr [rbp - 480], xmm1
	shufps xmm2, xmm2, 78
	subps xmm2, xmm0
	movaps xmmword ptr [rbp - 464], xmm2
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 288], xmm0
	movaps xmmword ptr [rbp - 304], xmm0
	movaps xmmword ptr [rbp - 320], xmm0
	movaps xmmword ptr [rbp - 336], xmm0
	mov qword ptr [rbp - 272], 0
	lea rdi, [rbp - 336]
	lea rsi, [rbp - 480]
	mov edx, 4
	call append_oriented_polygon
	mov eax, dword ptr [r14 + 4]
	mov ecx, eax
	shr ecx, 24
	mov edx, eax
	and edx, 16711935
	imul edx, ecx
	lea r8d, [rdx + 8388736]
	mov r9d, eax
	shr r9d, 8
	and r9d, 16711935
	imul r9d, ecx
	lea ecx, [r9 + 8388736]
	shr r8d, 8
	and r8d, 16711935
	add edx, r8d
	add edx, 8388736
	shr edx, 8
	and edx, 16711935
	movzx ecx, ch
	add ecx, r9d
	add ecx, 8388736
	and ecx, 65280
	and eax, 4278190080
	or eax, ecx
	or eax, edx
	mov dword ptr [rbp - 448], eax
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 440], xmm0
	mov qword ptr [rbp - 424], 0
	movaps xmmword ptr [rbp - 384], xmm0
	movaps xmmword ptr [rbp - 400], xmm0
	mov qword ptr [rbp - 368], 0
	mov rax, qword ptr [rbp - 336]
	cmp rax, qword ptr [rbp - 328]
	je .Lc40da
	mov ecx, dword ptr [rbx + 16]
	mov r8d, dword ptr [rbx + 20]
	sub rsp, 8
	lea rdi, [rbp - 336]
	lea r9, [rbp - 400]
	xor esi, esi
	xor edx, edx
	push 0
	call rasterize_path
	add rsp, 16
	cmp dword ptr [rbp - 392], 0
	je .Lc40da
	lea rsi, [rbp - 400]
	lea r8, [rbp - 448]
	mov rdi, rbx
	xor edx, edx
	xor ecx, ecx
	mov r9d, 1
	push 1048576
	push 0
	call fill_path_with_coverage
	add rsp, 16
.Lc40da:
	mov rdi, qword ptr [rbp - 384]
	test rdi, rdi
	je .Lc40f2
	mov qword ptr [rbp - 376], rdi
	call operator_delete
.Lc40f2:
	mov rdi, qword ptr [rbp - 288]
	test rdi, rdi
	je .Lc4103
	call operator_delete
.Lc4103:
	mov rdi, qword ptr [rbp - 312]
	test rdi, rdi
	je .Lc411b
	mov qword ptr [rbp - 304], rdi
	call operator_delete
.Lc411b:
	mov rdi, qword ptr [rbp - 336]
	test rdi, rdi
	je .Lc4133
	mov qword ptr [rbp - 328], rdi
	call operator_delete
.Lc4133:
	xor r15d, r15d
.Lc4136:
	mov eax, r15d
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
	add rsp, 440
	pop rbx
	pop rdi
	pop rsi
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
	lea rax, [rip + create_bitmap_from_pixels]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + load_image_from_file]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + dispose_image]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + get_image_width]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + get_image_height]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + create_image_attributes]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + dispose_image_attributes]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	lea rax, [rip + set_image_attribute]
	jmp inside_434d7
	int3
	int3
	int3
	int3
	.size GdipDrawLine, . - GdipDrawLine
.endif

// Draws a whole image into a rectangle.
.ifndef FROM_C_GdipDrawImageRect
	.section .text.GdipDrawImageRect,"ax",@progbits
	.globl GdipDrawImageRect
	.type GdipDrawImageRect,@function
GdipDrawImageRect:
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
	movss dword ptr [rbp - 200], xmm3
	movss dword ptr [rbp - 196], xmm2
	test rdx, rdx
	je .Lc42cd
	mov rbx, rdx
	mov r14, rcx
	mov esi, 4
	mov rdi, rdx
	call is_memory_readable
	test al, al
	je .Lc42cd
	cmp dword ptr [rbx], 1447514114
	jne .Lc42cd
	movss xmm3, dword ptr [rbp + 56]
	xorps xmm6, xmm6
	cvtsi2ss xmm6, dword ptr [rbx + 16]
	movss xmm2, dword ptr [rbp + 48]
	xorps xmm7, xmm7
	cvtsi2ss xmm7, dword ptr [rbx + 20]
	xorps xmm4, xmm4
	xorps xmm5, xmm5
	mov rdi, r14
	mov rsi, rbx
	movss xmm0, dword ptr [rbp - 196]
	movss xmm1, dword ptr [rbp - 200]
	call draw_image_transformed
	jmp .Lc42d2
.Lc42cd:
	mov eax, 2
.Lc42d2:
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
	int3
	int3
	int3
	.size GdipDrawImageRect, . - GdipDrawImageRect
.endif

// Draws part of an image into a rectangle.
.ifndef FROM_C_GdipDrawImageRectRect
	.section .text.GdipDrawImageRectRect,"ax",@progbits
	.globl GdipDrawImageRectRect
	.type GdipDrawImageRectRect,@function
GdipDrawImageRectRect:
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
	movaps xmm1, xmm3
	movaps xmm0, xmm2
	movss xmm2, dword ptr [rbp + 48]
	movss xmm3, dword ptr [rbp + 56]
	movss xmm4, dword ptr [rbp + 64]
	movss xmm5, dword ptr [rbp + 72]
	movss xmm6, dword ptr [rbp + 80]
	movss xmm7, dword ptr [rbp + 88]
	mov rdi, rcx
	mov rsi, rdx
	call draw_image_transformed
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
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size GdipDrawImageRectRect, . - GdipDrawImageRectRect
.endif

// GdiplusStartup: returns a token of 1.
.ifndef FROM_C_start_gdiplus
	.section .text.start_gdiplus,"ax",@progbits
	.globl start_gdiplus
	.type start_gdiplus,@function
start_gdiplus:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .Lc43f4
	mov qword ptr [rdi], 1
	xor eax, eax
	pop rbp
	ret
.Lc43f4:
	mov eax, 2
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size start_gdiplus, . - start_gdiplus
.endif

// GdiplusShutdown: does nothing.
.ifndef FROM_C_shutdown_gdiplus
	.section .text.shutdown_gdiplus,"ax",@progbits
	.globl shutdown_gdiplus
	.type shutdown_gdiplus,@function
shutdown_gdiplus:
	push rbp
	mov rbp, rsp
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
	.size shutdown_gdiplus, . - shutdown_gdiplus
.endif

// Allocates an empty path object with its fill mode.
.ifndef FROM_C_create_graphics_path
	.section .text.create_graphics_path,"ax",@progbits
	.globl create_graphics_path
	.type create_graphics_path,@function
create_graphics_path:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14d, edi
	mov edi, 88
	call operator_new
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 8], xmm0
	movups xmmword ptr [rax + 24], xmm0
	movups xmmword ptr [rax + 40], xmm0
	movups xmmword ptr [rax + 56], xmm0
	mov qword ptr [rax + 72], 0
	test r14d, r14d
	sete byte ptr [rax + 80]
	test rbx, rbx
	je .Lc445b
	mov dword ptr [rax], 1447514115
	mov qword ptr [rbx], rax
	xor eax, eax
	jmp .Lc4468
.Lc445b:
	mov rdi, rax
	call operator_delete
	mov eax, 2
.Lc4468:
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	.size create_graphics_path, . - create_graphics_path
.endif

// Frees a path object and its arrays.
.ifndef FROM_C_delete_graphics_path
	.section .text.delete_graphics_path,"ax",@progbits
	.globl delete_graphics_path
	.type delete_graphics_path,@function
delete_graphics_path:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, 2
	test rdi, rdi
	je .Lc44de
	mov rbx, rdi
	mov esi, 4
	call is_memory_readable
	test al, al
	je .Lc44de
	cmp dword ptr [rbx], 1447514115
	jne .Lc44de
	mov dword ptr [rbx], 0
	mov rdi, qword ptr [rbx + 56]
	test rdi, rdi
	je .Lc44af
	call operator_delete
.Lc44af:
	mov rdi, qword ptr [rbx + 32]
	test rdi, rdi
	je .Lc44c1
	mov qword ptr [rbx + 40], rdi
	call operator_delete
.Lc44c1:
	mov rdi, qword ptr [rbx + 8]
	test rdi, rdi
	je .Lc44d3
	mov qword ptr [rbx + 16], rdi
	call operator_delete
.Lc44d3:
	mov rdi, rbx
	call operator_delete
	xor r14d, r14d
.Lc44de:
	mov eax, r14d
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
	.size delete_graphics_path, . - delete_graphics_path
.endif

// Unsure: closes the current figure of a path.
.ifndef FROM_C_close_path_figure
	.section .text.close_path_figure,"ax",@progbits
	.globl close_path_figure
	.type close_path_figure,@function
close_path_figure:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, 2
	test rdi, rdi
	je .Lc4529
	mov r14, rdi
	mov esi, 4
	call is_memory_readable
	test al, al
	je .Lc4529
	cmp dword ptr [r14], 1447514115
	jne .Lc4529
	add r14, 8
	mov rdi, r14
	call close_path_contour
	xor ebx, ebx
.Lc4529:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size close_path_figure, . - close_path_figure
.endif

// Allocates a one-color brush.
.ifndef FROM_C_create_solid_brush
	.section .text.create_solid_brush,"ax",@progbits
	.globl create_solid_brush
	.type create_solid_brush,@function
create_solid_brush:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14d, edi
	mov edi, 8
	call operator_new
	mov dword ptr [rax + 4], r14d
	test rbx, rbx
	je .Lc455d
	mov dword ptr [rax], 1447514117
	mov qword ptr [rbx], rax
	xor eax, eax
	jmp .Lc456a
.Lc455d:
	mov rdi, rax
	call operator_delete
	mov eax, 2
.Lc456a:
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	.size create_solid_brush, . - create_solid_brush
.endif

// Deletes a brush object.
.ifndef FROM_C_delete_brush
	.section .text.delete_brush,"ax",@progbits
	.globl delete_brush
	.type delete_brush,@function
delete_brush:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, 2
	test rdi, rdi
	je .Lc45a5
	mov r14, rdi
	mov esi, 4
	call is_memory_readable
	test al, al
	je .Lc45a5
	cmp dword ptr [r14], 1447514117
	jne .Lc45a5
	mov rdi, r14
	call operator_delete
	xor ebx, ebx
.Lc45a5:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size delete_brush, . - delete_brush
.endif

// Deletes a pen object.
.ifndef FROM_C_delete_pen
	.section .text.delete_pen,"ax",@progbits
	.globl delete_pen
	.type delete_pen,@function
delete_pen:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, 2
	test rdi, rdi
	je .Lc45e5
	mov r14, rdi
	mov esi, 4
	call is_memory_readable
	test al, al
	je .Lc45e5
	cmp dword ptr [r14], 1447514116
	jne .Lc45e5
	mov rdi, r14
	call operator_delete
	xor ebx, ebx
.Lc45e5:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size delete_pen, . - delete_pen
.endif

// Makes a drawing context that paints on an image.
.ifndef FROM_C_create_graphics_from_image
	.section .text.create_graphics_from_image,"ax",@progbits
	.globl create_graphics_from_image
	.type create_graphics_from_image,@function
create_graphics_from_image:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, 2
	test rdi, rdi
	je .Lc4695
	mov r14, rdi
	mov r15, rsi
	mov esi, 4
	call is_memory_readable
	test al, al
	je .Lc4695
	cmp dword ptr [r14], 1447514114
	jne .Lc4695
	cmp qword ptr [r14 + 8], 0
	je .Lc4695
	add r14, 8
	mov edi, 104
	call operator_new
	movaps xmm0, xmmword ptr [rip + block_16c4f0]
	movups xmmword ptr [rax + 32], xmm0
	mov qword ptr [rax + 48], 0
	mov dword ptr [rax + 56], 1056964608
	mov byte ptr [rax + 60], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 64], xmm0
	movups xmmword ptr [rax + 80], xmm0
	mov qword ptr [rax + 96], 0
	movups xmm0, xmmword ptr [r14]
	movups xmmword ptr [rax + 8], xmm0
	mov rcx, qword ptr [r14 + 16]
	mov qword ptr [rax + 24], rcx
	test r15, r15
	je .Lc468d
	mov dword ptr [rax], 1447514113
	mov qword ptr [r15], rax
	xor ebx, ebx
	jmp .Lc4695
.Lc468d:
	mov rdi, rax
	call operator_delete
.Lc4695:
	mov eax, ebx
	add rsp, 8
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
	.size create_graphics_from_image, . - create_graphics_from_image
.endif

// Makes a drawing context that paints on a device context's bitmap.
.ifndef FROM_C_create_graphics_from_dc
	.section .text.create_graphics_from_dc,"ax",@progbits
	.globl create_graphics_from_dc
	.type create_graphics_from_dc,@function
create_graphics_from_dc:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, rsi
	lea rsi, [rbp - 32]
	call get_selected_bitmap_info
	mov ecx, eax
	mov eax, 2
	test cl, cl
	je .Lc473a
	mov edi, 104
	call operator_new
	movaps xmm0, xmmword ptr [rip + block_16c4f0]
	movups xmmword ptr [rax + 32], xmm0
	mov qword ptr [rax + 48], 0
	mov dword ptr [rax + 56], 1056964608
	mov byte ptr [rax + 60], 0
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 64], xmm0
	movups xmmword ptr [rax + 80], xmm0
	mov qword ptr [rax + 96], 0
	movups xmm0, xmmword ptr [rbp - 32]
	movups xmmword ptr [rax + 8], xmm0
	mov rcx, qword ptr [rbp - 16]
	mov qword ptr [rax + 24], rcx
	test rbx, rbx
	je .Lc472d
	mov dword ptr [rax], 1447514113
	mov qword ptr [rbx], rax
	xor eax, eax
	jmp .Lc473a
.Lc472d:
	mov rdi, rax
	call operator_delete
	mov eax, 2
.Lc473a:
	add rsp, 24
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
	int3
	int3
	int3
	.size create_graphics_from_dc, . - create_graphics_from_dc
.endif

// Frees a drawing context.
.ifndef FROM_C_delete_graphics_context
	.section .text.delete_graphics_context,"ax",@progbits
	.globl delete_graphics_context
	.type delete_graphics_context,@function
delete_graphics_context:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, 2
	test rdi, rdi
	je .Lc479e
	mov rbx, rdi
	mov esi, 4
	call is_memory_readable
	test al, al
	je .Lc479e
	cmp dword ptr [rbx], 1447514113
	jne .Lc479e
	mov dword ptr [rbx], 0
	mov rdi, qword ptr [rbx + 80]
	test rdi, rdi
	je .Lc4793
	mov qword ptr [rbx + 88], rdi
	call operator_delete
.Lc4793:
	mov rdi, rbx
	call operator_delete
	xor r14d, r14d
.Lc479e:
	mov eax, r14d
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
	.size delete_graphics_context, . - delete_graphics_context
.endif

// Sets the drawing offset to zero or half a pixel.
.ifndef FROM_C_set_pixel_offset_mode
	.section .text.set_pixel_offset_mode,"ax",@progbits
	.globl set_pixel_offset_mode
	.type set_pixel_offset_mode,@function
set_pixel_offset_mode:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, 2
	test rdi, rdi
	je .Lc4801
	mov r15d, esi
	mov rbx, rdi
	mov esi, 4
	call is_memory_readable
	test al, al
	je .Lc4801
	cmp dword ptr [rbx], 1447514113
	jne .Lc4801
	add r15d, -2
	xorps xmm0, xmm0
	test r15d, 4294967293
	je .Lc47f9
	movss xmm0, dword ptr [rip + int_16c700]
.Lc47f9:
	movss dword ptr [rbx + 56], xmm0
	xor r14d, r14d
.Lc4801:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size set_pixel_offset_mode, . - set_pixel_offset_mode
.endif

// Accepts a GDI+ quality setting and does nothing.
.ifndef FROM_C_accept_quality_setting
	.section .text.accept_quality_setting,"ax",@progbits
	.globl accept_quality_setting
	.type accept_quality_setting,@function
accept_quality_setting:
	push rbp
	mov rbp, rsp
	xor eax, eax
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
	.size accept_quality_setting, . - accept_quality_setting
.endif

// Succeeds if the handle is a valid drawing context.
.ifndef FROM_C_check_graphics_context
	.section .text.check_graphics_context,"ax",@progbits
	.globl check_graphics_context
	.type check_graphics_context,@function
check_graphics_context:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, 2
	test rdi, rdi
	je .Lc4850
	mov r14, rdi
	mov esi, 4
	call is_memory_readable
	test al, al
	je .Lc4850
	xor ebx, ebx
	cmp dword ptr [r14], 1447514113
	setne bl
	add ebx, ebx
.Lc4850:
	mov eax, ebx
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
	.size check_graphics_context, . - check_graphics_context
.endif

// Sets the drawing transform back to identity.
.ifndef FROM_C_reset_world_transform
	.section .text.reset_world_transform,"ax",@progbits
	.globl reset_world_transform
	.type reset_world_transform,@function
reset_world_transform:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, 2
	test rdi, rdi
	je .Lc48a1
	mov r14, rdi
	mov esi, 4
	call is_memory_readable
	test al, al
	je .Lc48a1
	cmp dword ptr [r14], 1447514113
	jne .Lc48a1
	movaps xmm0, xmmword ptr [rip + block_16c4f0]
	movups xmmword ptr [r14 + 32], xmm0
	mov qword ptr [r14 + 48], 0
	xor ebx, ebx
.Lc48a1:
	mov eax, ebx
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
	.size reset_world_transform, . - reset_world_transform
.endif

// Removes all clipping from a drawing context.
.ifndef FROM_C_reset_clip_region
	.section .text.reset_clip_region,"ax",@progbits
	.globl reset_clip_region
	.type reset_clip_region,@function
reset_clip_region:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, 2
	test rdi, rdi
	je .Lc490e
	mov rbx, rdi
	mov esi, 4
	call is_memory_readable
	test al, al
	je .Lc490e
	cmp dword ptr [rbx], 1447514113
	jne .Lc490e
	mov byte ptr [rbx + 60], 0
	lea r14, [rbx + 80]
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 64], xmm0
	mov rdi, qword ptr [rbx + 80]
	test rdi, rdi
	je .Lc48ff
	mov qword ptr [rbx + 88], rdi
	call operator_delete
	xorps xmm0, xmm0
.Lc48ff:
	movups xmmword ptr [r14], xmm0
	mov qword ptr [r14 + 16], 0
	xor r14d, r14d
.Lc490e:
	mov eax, r14d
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
	.size reset_clip_region, . - reset_clip_region
.endif

// Sets the clip region from a path, treating other combine modes as intersect.
.ifndef FROM_C_set_clip_path
	.section .text.set_clip_path,"ax",@progbits
	.globl set_clip_path
	.type set_clip_path,@function
set_clip_path:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov ebx, edx
	mov r14, rsi
	test rdi, rdi
	je .Lc495f
	mov r15, rdi
	mov esi, 4
	call is_memory_readable
	xor r13d, r13d
	test al, al
	je .Lc4962
	cmp dword ptr [r15], 1447514113
	cmove r13, r15
	jmp .Lc4962
.Lc495f:
	xor r13d, r13d
.Lc4962:
	mov r15d, 2
	test r14, r14
	je .Lc4b97
	mov esi, 4
	mov rdi, r14
	call is_memory_readable
	test al, al
	je .Lc4b97
	test r13, r13
	je .Lc4b97
	cmp dword ptr [r14], 1447514115
	jne .Lc4b97
	cmp ebx, 2
	jb .Lc49c1
	cmp byte ptr [rip + windows_graphics_byte_3d82ca], 0
	jne .Lc49c1
	mov byte ptr [rip + windows_graphics_byte_3d82ca], 1
	lea rdi, [rip + aGdiClipCombine]
	mov esi, ebx
	xor eax, eax
	call write_log_line_cc1cc
.Lc49c1:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	mov qword ptr [rbp - 48], 0
	mov rax, qword ptr [r14 + 8]
	cmp rax, qword ptr [r14 + 16]
	je .Lc4a95
	lea r15, [r14 + 8]
	movaps xmm0, xmmword ptr [rip + block_16c4f0]
	movaps xmmword ptr [rbp - 160], xmm0
	movss xmm0, dword ptr [r13 + 56]
	movss dword ptr [rbp - 144], xmm0
	movss dword ptr [rbp - 140], xmm0
	lea rdx, [r13 + 32]
	lea r12, [rbp - 184]
	lea rsi, [rbp - 160]
	mov rdi, r12
	call multiply_affine_transforms
	lea rdi, [rbp - 160]
	mov rsi, r15
	mov rdx, r12
	call transform_path_points
	mov ecx, dword ptr [r13 + 16]
	mov r8d, dword ptr [r13 + 20]
	movzx eax, byte ptr [r14 + 80]
	mov dword ptr [rsp], eax
	lea r9, [rbp - 80]
	lea rdi, [rbp - 160]
	xor esi, esi
	xor edx, edx
	call rasterize_path
	mov rdi, qword ptr [rbp - 112]
	test rdi, rdi
	je .Lc4a68
	call operator_delete
.Lc4a68:
	mov rdi, qword ptr [rbp - 136]
	test rdi, rdi
	je .Lc4a7d
	mov qword ptr [rbp - 128], rdi
	call operator_delete
.Lc4a7d:
	mov rdi, qword ptr [rbp - 160]
	test rdi, rdi
	je .Lc4a95
	mov qword ptr [rbp - 152], rdi
	call operator_delete
.Lc4a95:
	test ebx, ebx
	je .Lc4b63
	cmp byte ptr [r13 + 60], 0
	je .Lc4b63
	mov ecx, dword ptr [rbp - 68]
	test ecx, ecx
	jle .Lc4b63
	mov edx, dword ptr [rbp - 72]
	xor eax, eax
	jmp .Lc4ad2
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lc4ac0:
	mov ecx, dword ptr [rbp - 68]
.Lc4ac3:
	inc rax
	movsxd rsi, ecx
	cmp rax, rsi
	jge .Lc4b63
.Lc4ad2:
	test edx, edx
	jle .Lc4ac3
	xor ecx, ecx
	jmp .Lc4aff
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lc4ae0:
	mov rdx, qword ptr [rbp - 64]
.Lc4ae4:
	imul rdi, rax
	add rdi, rcx
	add rdx, rdi
.Lc4aee:
	xor esi, esi
.Lc4af0:
	mov byte ptr [rdx], sil
	inc rcx
	movsxd rdx, dword ptr [rbp - 72]
	cmp rcx, rdx
	jge .Lc4ac0
.Lc4aff:
	mov esi, dword ptr [rbp - 80]
	sub esi, dword ptr [r13 + 64]
	add rsi, rcx
	movsxd rdi, edx
	test esi, esi
	js .Lc4ae0
	mov r9d, dword ptr [rbp - 76]
	add r9d, eax
	sub r9d, dword ptr [r13 + 68]
	js .Lc4ae0
	mov r8d, dword ptr [r13 + 72]
	mov rdx, qword ptr [rbp - 64]
	cmp esi, r8d
	jge .Lc4ae4
	imul rdi, rax
	add rdi, rcx
	add rdx, rdi
	cmp r9d, dword ptr [r13 + 76]
	jge .Lc4aee
	movzx edi, byte ptr [rdx]
	mov r9d, r9d
	imul r8, r9
	mov esi, esi
	add r8, qword ptr [r13 + 80]
	movzx esi, byte ptr [rsi + r8]
	imul esi, edi
	add esi, 127
	movzx esi, si
	imul esi, esi, 32897
	shr esi, 23
	jmp .Lc4af0
.Lc4b63:
	mov byte ptr [r13 + 60], 1
	movaps xmm0, xmmword ptr [rbp - 80]
	movups xmmword ptr [r13 + 64], xmm0
	mov rdi, qword ptr [r13 + 80]
	test rdi, rdi
	je .Lc4b83
	mov qword ptr [r13 + 88], rdi
	call operator_delete
.Lc4b83:
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [r13 + 80], xmm0
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r13 + 96], rax
	xor r15d, r15d
.Lc4b97:
	mov eax, r15d
	add rsp, 152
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
	.size set_clip_path, . - set_clip_path
.endif

// Unsure: GDI+ path fill, decompiled together with a vector length error throw.
.ifndef FROM_C_fill_graphics_path
	.section .text.fill_graphics_path,"ax",@progbits
	.globl fill_graphics_path
	.type fill_graphics_path,@function
fill_graphics_path:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aVector]
	call throw_length_error
	.globl inside_c4e30
inside_c4e30:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov r14, rdx
	mov r15, rsi
	test rdi, rdi
	je .Lc4e94
	mov r12, rdi
	mov esi, 4
	call is_memory_readable
	xor ebx, ebx
	test al, al
	je .Lc4e6e
	cmp dword ptr [r12], 1447514113
	cmove rbx, r12
.Lc4e6e:
	test r15, r15
	je .Lc4e9b
.Lc4e73:
	mov esi, 4
	mov rdi, r15
	call is_memory_readable
	xor r13d, r13d
	test al, al
	je .Lc4e9e
	cmp dword ptr [r15], 1447514117
	cmove r13, r15
	jmp .Lc4e9e
.Lc4e94:
	xor ebx, ebx
	test r15, r15
	jne .Lc4e73
.Lc4e9b:
	xor r13d, r13d
.Lc4e9e:
	mov r15d, 2
	test r14, r14
	je .Lc507b
	mov esi, 4
	mov rdi, r14
	call is_memory_readable
	test al, al
	je .Lc507b
	test rbx, rbx
	je .Lc507b
	test r13, r13
	je .Lc507b
	cmp dword ptr [r14], 1447514115
	jne .Lc507b
	lea r15, [r14 + 8]
	movaps xmm0, xmmword ptr [rip + block_16c4f0]
	movaps xmmword ptr [rbp - 160], xmm0
	movss xmm0, dword ptr [rbx + 56]
	movss dword ptr [rbp - 144], xmm0
	movss dword ptr [rbp - 140], xmm0
	lea rdx, [rbx + 32]
	lea r12, [rbp - 216]
	lea rsi, [rbp - 160]
	mov rdi, r12
	call multiply_affine_transforms
	lea rdi, [rbp - 160]
	mov rsi, r15
	mov rdx, r12
	call transform_path_points
	mov eax, dword ptr [r13 + 4]
	mov ecx, eax
	shr ecx, 24
	mov edx, eax
	and edx, 16711935
	imul edx, ecx
	lea esi, [rdx + 8388736]
	mov edi, eax
	shr edi, 8
	and edi, 16711935
	imul edi, ecx
	lea ecx, [rdi + 8388736]
	shr esi, 8
	and esi, 16711935
	add edx, esi
	add edx, 8388736
	shr edx, 8
	and edx, 16711935
	movzx ecx, ch
	add ecx, edi
	add ecx, 8388736
	and ecx, 65280
	and eax, 4278190080
	or eax, ecx
	or eax, edx
	mov dword ptr [rbp - 192], eax
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 184], xmm0
	mov qword ptr [rbp - 168], 0
	movzx eax, byte ptr [r14 + 80]
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	mov qword ptr [rbp - 48], 0
	mov rcx, qword ptr [rbp - 160]
	cmp rcx, qword ptr [rbp - 152]
	je .Lc502b
	mov ecx, dword ptr [rbx + 16]
	mov r8d, dword ptr [rbx + 20]
	sub rsp, 8
	movzx eax, al
	lea rdi, [rbp - 160]
	lea r9, [rbp - 80]
	xor esi, esi
	xor edx, edx
	push rax
	call rasterize_path
	add rsp, 16
	cmp dword ptr [rbp - 72], 0
	je .Lc502b
	lea rsi, [rbp - 80]
	lea r8, [rbp - 192]
	mov rdi, rbx
	xor edx, edx
	xor ecx, ecx
	mov r9d, 1
	push 1048576
	push 0
	call fill_path_with_coverage
	add rsp, 16
.Lc502b:
	mov rdi, qword ptr [rbp - 64]
	test rdi, rdi
	je .Lc503d
	mov qword ptr [rbp - 56], rdi
	call operator_delete
.Lc503d:
	mov rdi, qword ptr [rbp - 112]
	test rdi, rdi
	je .Lc504b
	call operator_delete
.Lc504b:
	mov rdi, qword ptr [rbp - 136]
	test rdi, rdi
	je .Lc5060
	mov qword ptr [rbp - 128], rdi
	call operator_delete
.Lc5060:
	mov rdi, qword ptr [rbp - 160]
	test rdi, rdi
	je .Lc5078
	mov qword ptr [rbp - 152], rdi
	call operator_delete
.Lc5078:
	xor r15d, r15d
.Lc507b:
	mov eax, r15d
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size fill_graphics_path, . - fill_graphics_path
.endif

// Fills the whole drawing target with one color.
.ifndef FROM_C_clear_graphics_surface
	.section .text.clear_graphics_surface,"ax",@progbits
	.globl clear_graphics_surface
	.type clear_graphics_surface,@function
clear_graphics_surface:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, 2
	test rdi, rdi
	je .Lc5193
	mov rbx, rdi
	mov r15d, esi
	mov esi, 4
	call is_memory_readable
	test al, al
	je .Lc5193
	cmp dword ptr [rbx], 1447514113
	jne .Lc5193
	mov ecx, dword ptr [rbx + 20]
	test ecx, ecx
	jle .Lc5190
	mov eax, r15d
	mov edx, r15d
	shr edx, 24
	mov esi, r15d
	and esi, 16711935
	imul esi, edx
	lea edi, [rsi + 8388736]
	mov r8d, r15d
	shr r8d, 8
	and r8d, 16711935
	imul r8d, edx
	lea edx, [r8 + 8388736]
	shr edi, 8
	and edi, 16711935
	add esi, edi
	add esi, 8388736
	shr esi, 8
	and esi, 16711935
	movzx edx, dh
	add edx, r8d
	add edx, 8388736
	and edx, 65280
	and eax, 4278190080
	or eax, edx
	or eax, esi
	mov edi, dword ptr [rbx + 16]
	xor edx, edx
	xor esi, esi
	jmp .Lc515f
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lc5150:
	inc rsi
	movsxd r8, ecx
	add rdx, 4
	cmp rsi, r8
	jge .Lc5190
.Lc515f:
	test edi, edi
	jle .Lc5150
	mov rcx, qword ptr [rbx + 8]
	xor r8d, r8d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lc5170:
	movsxd rdi, dword ptr [rbx + 24]
	imul rdi, rdx
	add rdi, rcx
	mov dword ptr [rdi + 4*r8], eax
	inc r8
	movsxd rdi, dword ptr [rbx + 16]
	cmp r8, rdi
	jl .Lc5170
	mov ecx, dword ptr [rbx + 20]
	jmp .Lc5150
.Lc5190:
	xor r14d, r14d
.Lc5193:
	mov eax, r14d
	add rsp, 8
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
	int3
	.size clear_graphics_surface, . - clear_graphics_surface
.endif

// Strokes the outline of a path with a pen.
.ifndef FROM_C_draw_graphics_path
	.section .text.draw_graphics_path,"ax",@progbits
	.globl draw_graphics_path
	.type draw_graphics_path,@function
draw_graphics_path:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	mov r14, rdx
	mov r15, rsi
	test rdi, rdi
	je .Lc5214
	mov r12, rdi
	mov esi, 4
	call is_memory_readable
	xor ebx, ebx
	test al, al
	je .Lc51ee
	cmp dword ptr [r12], 1447514113
	cmove rbx, r12
.Lc51ee:
	test r15, r15
	je .Lc521b
.Lc51f3:
	mov esi, 4
	mov rdi, r15
	call is_memory_readable
	xor r13d, r13d
	test al, al
	je .Lc521e
	cmp dword ptr [r15], 1447514116
	cmove r13, r15
	jmp .Lc521e
.Lc5214:
	xor ebx, ebx
	test r15, r15
	jne .Lc51f3
.Lc521b:
	xor r13d, r13d
.Lc521e:
	mov r15d, 2
	test r14, r14
	je .Lc5492
	mov esi, 4
	mov rdi, r14
	call is_memory_readable
	test al, al
	je .Lc5492
	test rbx, rbx
	je .Lc5492
	test r13, r13
	je .Lc5492
	cmp dword ptr [r14], 1447514115
	jne .Lc5492
	movaps xmm0, xmmword ptr [rip + block_16c4f0]
	movaps xmmword ptr [rbp - 128], xmm0
	movss xmm0, dword ptr [rbx + 56]
	movss dword ptr [rbp - 112], xmm0
	movss dword ptr [rbp - 108], xmm0
	lea rdx, [rbx + 32]
	lea r15, [rbp - 264]
	lea rsi, [rbp - 128]
	mov rdi, r15
	call multiply_affine_transforms
	movss xmm0, dword ptr [r13 + 8]
	movss dword ptr [rbp - 44], xmm0
	mov rdi, r15
	call get_transform_scale
	movss xmm1, dword ptr [rbp - 44]
	mulss xmm1, xmm0
	movss xmm0, dword ptr [rip + int_16c700]
	mulss xmm1, xmm0
	maxss xmm1, xmm0
	movss dword ptr [rbp - 44], xmm1
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	mov qword ptr [rbp - 64], 0
	add r14, 8
	lea r12, [rbp - 208]
	mov rdi, r12
	mov rsi, r14
	mov rdx, r15
	call transform_path_points
	lea rsi, [rbp - 128]
	mov rdi, r12
	movss xmm0, dword ptr [rbp - 44]
	movaps xmm1, xmm0
	call stroke_path_outline
	mov rdi, qword ptr [rbp - 160]
	test rdi, rdi
	je .Lc531c
	call operator_delete
.Lc531c:
	mov rdi, qword ptr [rbp - 184]
	test rdi, rdi
	je .Lc5334
	mov qword ptr [rbp - 176], rdi
	call operator_delete
.Lc5334:
	mov rdi, qword ptr [rbp - 208]
	test rdi, rdi
	je .Lc534c
	mov qword ptr [rbp - 200], rdi
	call operator_delete
.Lc534c:
	mov eax, dword ptr [r13 + 4]
	mov ecx, eax
	shr ecx, 24
	mov edx, eax
	and edx, 16711935
	imul edx, ecx
	lea esi, [rdx + 8388736]
	mov edi, eax
	shr edi, 8
	and edi, 16711935
	imul edi, ecx
	lea ecx, [rdi + 8388736]
	shr esi, 8
	and esi, 16711935
	add edx, esi
	add edx, 8388736
	shr edx, 8
	and edx, 16711935
	movzx ecx, ch
	add ecx, edi
	add ecx, 8388736
	and ecx, 65280
	and eax, 4278190080
	or eax, ecx
	or eax, edx
	mov dword ptr [rbp - 240], eax
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 232], xmm0
	mov qword ptr [rbp - 216], 0
	movaps xmmword ptr [rbp - 192], xmm0
	movaps xmmword ptr [rbp - 208], xmm0
	mov qword ptr [rbp - 176], 0
	mov rax, qword ptr [rbp - 128]
	cmp rax, qword ptr [rbp - 120]
	je .Lc5445
	mov ecx, dword ptr [rbx + 16]
	mov r8d, dword ptr [rbx + 20]
	sub rsp, 8
	lea rdi, [rbp - 128]
	lea r9, [rbp - 208]
	xor esi, esi
	xor edx, edx
	push 0
	call rasterize_path
	add rsp, 16
	cmp dword ptr [rbp - 200], 0
	je .Lc5445
	lea rsi, [rbp - 208]
	lea r8, [rbp - 240]
	mov rdi, rbx
	xor edx, edx
	xor ecx, ecx
	mov r9d, 1
	push 1048576
	push 0
	call fill_path_with_coverage
	add rsp, 16
.Lc5445:
	mov rdi, qword ptr [rbp - 192]
	test rdi, rdi
	je .Lc545d
	mov qword ptr [rbp - 184], rdi
	call operator_delete
.Lc545d:
	mov rdi, qword ptr [rbp - 80]
	test rdi, rdi
	je .Lc546b
	call operator_delete
.Lc546b:
	mov rdi, qword ptr [rbp - 104]
	test rdi, rdi
	je .Lc547d
	mov qword ptr [rbp - 96], rdi
	call operator_delete
.Lc547d:
	mov rdi, qword ptr [rbp - 128]
	test rdi, rdi
	je .Lc548f
	mov qword ptr [rbp - 120], rdi
	call operator_delete
.Lc548f:
	xor r15d, r15d
.Lc5492:
	mov eax, r15d
	add rsp, 232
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
	.size draw_graphics_path, . - draw_graphics_path
.endif

// Creates an image of a given size and format, from caller pixels or new ones.
.ifndef FROM_C_create_bitmap_from_pixels
	.section .text.create_bitmap_from_pixels,"ax",@progbits
	.globl create_bitmap_from_pixels
	.type create_bitmap_from_pixels,@function
create_bitmap_from_pixels:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov ebx, esi
	mov r14d, edi
	test edi, edi
	jle .Lc55b9
	test ebx, ebx
	jle .Lc55b9
	mov r15d, edx
	cmp ecx, 139273
	je .Lc54f5
	cmp ecx, 2498570
	je .Lc54f5
	cmp ecx, 925707
	jne .Lc55b9
.Lc54f5:
	test r8, r8
	je .Lc5517
	lea eax, [4*r14]
	cmp eax, r15d
	jg .Lc55b9
	mov eax, r15d
	and eax, 3
	jne .Lc55b9
.Lc5517:
	mov qword ptr [rbp - 56], r9
	mov edi, 64
	mov qword ptr [rbp - 48], r8
	mov r13d, ecx
	call operator_new
	mov rcx, qword ptr [rbp - 48]
	mov r12, rax
	cmp r13d, 2498570
	sete byte ptr [rax + 33]
	xorps xmm0, xmm0
	movups xmmword ptr [rax + 40], xmm0
	mov qword ptr [rax + 56], 0
	mov rax, rcx
	test rcx, rcx
	sete byte ptr [r12 + 32]
	jne .Lc5572
	mov eax, r14d
	mov edi, ebx
	imul rdi, rax
	mov esi, 4
	call calloc
	mov rcx, qword ptr [rbp - 48]
.Lc5572:
	mov edx, r14d
	test rcx, rcx
	je .Lc5588
	lea edx, [r15 + 3]
	test r15d, r15d
	cmovns edx, r15d
	sar edx, 2
.Lc5588:
	mov qword ptr [r12 + 8], rax
	mov dword ptr [r12 + 16], r14d
	mov dword ptr [r12 + 20], ebx
	mov dword ptr [r12 + 24], edx
	test rax, rax
	mov rdx, qword ptr [rbp - 56]
	je .Lc55e0
	test rdx, rdx
	je .Lc55ef
	mov dword ptr [r12], 1447514114
	mov qword ptr [rdx], r12
	xor eax, eax
	jmp .Lc55d1
.Lc55b9:
	lea rdi, [rip + aGdiBitmapOfDxD]
	mov esi, r14d
	mov edx, ebx
	xor eax, eax
	call write_log_line_cc1cc
.Lc55cc:
	mov eax, 2
.Lc55d1:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lc55e0:
	mov rdi, r12
	call operator_delete
	mov eax, 3
	jmp .Lc55d1
.Lc55ef:
	test rcx, rcx
	jne .Lc55fc
	mov rdi, rax
	call free
.Lc55fc:
	mov rdi, r12
	call operator_delete
	jmp .Lc55cc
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
	.size create_bitmap_from_pixels, . - create_bitmap_from_pixels
.endif

// Reads a picture file and decodes it into an image object.
.ifndef FROM_C_load_image_from_file
	.section .text.load_image_from_file,"ax",@progbits
	.globl load_image_from_file
	.type load_image_from_file,@function
load_image_from_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	mov ebx, 10
	test rdi, rdi
	je .Lc57a6
	mov r13, rsi
	lea rsi, [rbp - 320]
	mov edx, 260
	call translate_windows_path
	test al, al
	je .Lc57a6
	lea rsi, [rip + aRb_0]
	lea rdi, [rbp - 320]
	call open_c_file_stream
	test rax, rax
	je .Lc57a6
	mov r15, rax
	mov edi, 64
	call operator_new
	mov rbx, rax
	add rax, 8
	mov qword ptr [rbp - 48], rax
	mov word ptr [rbx + 32], 0
	lea r14, [rbx + 40]
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 40], xmm0
	mov qword ptr [rbx + 56], 0
	movups xmmword ptr [rbx + 8], xmm0
	mov dword ptr [rbx + 24], 0
	mov rdi, r15
	xor esi, esi
	mov edx, 2
	call seek_c_stream
	mov rdi, r15
	call tell_c_stream
	mov r12, rax
	mov rdi, r15
	xor esi, esi
	xor edx, edx
	call seek_c_stream
	test r12, r12
	jle .Lc571b
	mov qword ptr [rbp - 56], r14
	mov rdi, r14
	mov rsi, r12
	xor edx, edx
	call basic_string_resize
	movzx eax, byte ptr [rbx + 40]
	lea rdi, [rbx + 41]
	mov edx, eax
	shr edx
	test al, 1
	cmovne rdi, qword ptr [rbx + 56]
	cmovne rdx, qword ptr [rbx + 48]
	mov esi, 1
	mov rcx, r15
	call read_from_c_stream
	mov r12, rax
	movzx r14d, byte ptr [rbx + 40]
	test r14b, 1
	je .Lc5725
	mov r14, qword ptr [rbx + 48]
	jmp .Lc5728
.Lc571b:
	mov rdi, r15
	call close_c_stream_if_set
	jmp .Lc5763
.Lc5725:
	shr r14d
.Lc5728:
	mov rdi, r15
	call close_c_stream_if_set
	cmp r12, r14
	mov r14, qword ptr [rbp - 56]
	jne .Lc5763
	lea rsi, [rbx + 16]
	mov rdx, rbx
	add rdx, 20
	mov rdi, r14
	call stbi_info_from_memory
	test al, al
	je .Lc5763
	test r13, r13
	je .Lc57ba
	mov dword ptr [rbx], 1447514114
	mov qword ptr [r13], rbx
	xor ebx, ebx
	jmp .Lc57a6
.Lc5763:
	lea rdi, [rip + aGdiCannotReadT]
	lea rsi, [rbp - 320]
	xor eax, eax
	call write_log_line_cc1cc
	cmp byte ptr [rbx + 32], 0
	je .Lc578a
	mov rax, qword ptr [rbp - 48]
	mov rdi, qword ptr [rax]
	call free
.Lc578a:
	test byte ptr [r14], 1
	je .Lc5799
	mov rdi, qword ptr [rbx + 56]
	call operator_delete
.Lc5799:
	mov rdi, rbx
	call operator_delete
	mov ebx, 3
.Lc57a6:
	mov eax, ebx
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lc57ba:
	cmp byte ptr [rbx + 32], 0
	je .Lc57cc
	mov rax, qword ptr [rbp - 48]
	mov rdi, qword ptr [rax]
	call free
.Lc57cc:
	test byte ptr [r14], 1
	je .Lc57db
	mov rdi, qword ptr [rbx + 56]
	call operator_delete
.Lc57db:
	mov rdi, rbx
	call operator_delete
	mov ebx, 2
	jmp .Lc57a6
	int3
	int3
	int3
	int3
	int3
	int3
	.size load_image_from_file, . - load_image_from_file
.endif

// Frees an image and its pixels.
.ifndef FROM_C_dispose_image
	.section .text.dispose_image,"ax",@progbits
	.globl dispose_image
	.type dispose_image,@function
dispose_image:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, 2
	test rdi, rdi
	je .Lc584a
	mov rbx, rdi
	mov esi, 4
	call is_memory_readable
	test al, al
	je .Lc584a
	cmp dword ptr [rbx], 1447514114
	jne .Lc584a
	mov dword ptr [rbx], 0
	cmp byte ptr [rbx + 32], 0
	je .Lc5830
	mov rdi, qword ptr [rbx + 8]
	call free
.Lc5830:
	test byte ptr [rbx + 40], 1
	je .Lc583f
	mov rdi, qword ptr [rbx + 56]
	call operator_delete
.Lc583f:
	mov rdi, rbx
	call operator_delete
	xor r14d, r14d
.Lc584a:
	mov eax, r14d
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
	int3
	.size dispose_image, . - dispose_image
.endif

// Returns the width of an image.
.ifndef FROM_C_get_image_width
	.section .text.get_image_width,"ax",@progbits
	.globl get_image_width
	.type get_image_width,@function
get_image_width:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, 2
	test rdi, rdi
	je .Lc589f
	mov r14, rsi
	mov r15, rdi
	mov esi, 4
	call is_memory_readable
	test al, al
	je .Lc589f
	test r14, r14
	je .Lc589f
	cmp dword ptr [r15], 1447514114
	jne .Lc589f
	mov eax, dword ptr [r15 + 16]
	mov dword ptr [r14], eax
	xor ebx, ebx
.Lc589f:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size get_image_width, . - get_image_width
.endif

// Returns the height of an image.
.ifndef FROM_C_get_image_height
	.section .text.get_image_height,"ax",@progbits
	.globl get_image_height
	.type get_image_height,@function
get_image_height:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, 2
	test rdi, rdi
	je .Lc58ef
	mov r14, rsi
	mov r15, rdi
	mov esi, 4
	call is_memory_readable
	test al, al
	je .Lc58ef
	test r14, r14
	je .Lc58ef
	cmp dword ptr [r15], 1447514114
	jne .Lc58ef
	mov eax, dword ptr [r15 + 20]
	mov dword ptr [r14], eax
	xor ebx, ebx
.Lc58ef:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size get_image_height, . - get_image_height
.endif

// Allocates an image attributes object.
.ifndef FROM_C_create_image_attributes
	.section .text.create_image_attributes,"ax",@progbits
	.globl create_image_attributes
	.type create_image_attributes,@function
create_image_attributes:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, 4
	call operator_new
	test rbx, rbx
	je .Lc5925
	mov dword ptr [rax], 1447514121
	mov qword ptr [rbx], rax
	xor eax, eax
	jmp .Lc5932
.Lc5925:
	mov rdi, rax
	call operator_delete
	mov eax, 2
.Lc5932:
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
	int3
	.size create_image_attributes, . - create_image_attributes
.endif

// Accepts disposal of an image attributes object.
.ifndef FROM_C_dispose_image_attributes
	.section .text.dispose_image_attributes,"ax",@progbits
	.globl dispose_image_attributes
	.type dispose_image_attributes,@function
dispose_image_attributes:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, 2
	test rdi, rdi
	je .Lc5975
	mov r14, rdi
	mov esi, 4
	call is_memory_readable
	test al, al
	je .Lc5975
	cmp dword ptr [r14], 1447514121
	jne .Lc5975
	mov rdi, r14
	call operator_delete
	xor ebx, ebx
.Lc5975:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size dispose_image_attributes, . - dispose_image_attributes
.endif

// Accepts a setting on image attributes after checking the handle.
.ifndef FROM_C_set_image_attribute
	.section .text.set_image_attribute,"ax",@progbits
	.globl set_image_attribute
	.type set_image_attribute,@function
set_image_attribute:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, 2
	test rdi, rdi
	je .Lc59b0
	mov r14, rdi
	mov esi, 4
	call is_memory_readable
	test al, al
	je .Lc59b0
	xor ebx, ebx
	cmp dword ptr [r14], 1447514121
	setne bl
	add ebx, ebx
.Lc59b0:
	mov eax, ebx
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
	.size set_image_attribute, . - set_image_attribute
.endif

// Draws an image rectangle through the transform with clipping.
.ifndef FROM_C_draw_image_transformed
	.section .text.draw_image_transformed,"ax",@progbits
	.globl draw_image_transformed
	.type draw_image_transformed,@function
draw_image_transformed:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 520
	movdqa xmmword ptr [rbp - 448], xmm7
	movdqa xmmword ptr [rbp - 144], xmm6
	movdqa xmmword ptr [rbp - 416], xmm5
	movdqa xmmword ptr [rbp - 432], xmm4
	movdqa xmmword ptr [rbp - 464], xmm3
	movdqa xmmword ptr [rbp - 128], xmm2
	movaps xmmword ptr [rbp - 512], xmm1
	movaps xmmword ptr [rbp - 528], xmm0
	mov r12, rsi
	test rdi, rdi
	je .Lc5a37
	mov r14, rdi
	mov esi, 4
	call is_memory_readable
	xor ebx, ebx
	test al, al
	je .Lc5a39
	cmp dword ptr [r14], 1447514113
	cmove rbx, r14
	jmp .Lc5a39
.Lc5a37:
	xor ebx, ebx
.Lc5a39:
	mov r15d, 2
	test r12, r12
	je .Lc6346
	mov esi, 4
	mov rdi, r12
	call is_memory_readable
	test al, al
	je .Lc6346
	mov eax, dword ptr [r12]
	xor r13d, r13d
	cmp eax, 1447514114
	cmove r13, r12
	test rbx, rbx
	je .Lc6346
	cmp eax, 1447514114
	jne .Lc6346
	xor r15d, r15d
	xorps xmm0, xmm0
	movaps xmm1, xmmword ptr [rbp - 128]
	ucomiss xmm1, xmm0
	jne .Lc5a96
	jnp .Lc6346
.Lc5a96:
	movaps xmm1, xmmword ptr [rbp - 464]
	ucomiss xmm1, xmm0
	jne .Lc5aa8
	jnp .Lc6346
.Lc5aa8:
	ucomiss xmm0, dword ptr [rbp - 144]
	jae .Lc6346
	ucomiss xmm0, dword ptr [rbp - 448]
	jae .Lc6346
	lea r14, [r12 + 8]
	cmp qword ptr [r12 + 8], 0
	je .Lc5e34
.Lc5ad3:
	mov r12, r14
	movaps xmm0, xmmword ptr [rip + block_16c4f0]
	movaps xmmword ptr [rbp - 352], xmm0
	movss xmm0, dword ptr [rbx + 56]
	movss dword ptr [rbp - 336], xmm0
	movss dword ptr [rbp - 332], xmm0
	lea rdx, [rbx + 32]
	lea r15, [rbp - 224]
	lea rsi, [rbp - 352]
	mov rdi, r15
	call multiply_affine_transforms
	movaps xmm1, xmmword ptr [rbp - 128]
	movaps xmm0, xmm1
	movaps xmm3, xmmword ptr [rbp - 144]
	divss xmm0, xmm3
	movss dword ptr [rbp - 352], xmm0
	mov qword ptr [rbp - 348], 0
	movaps xmm2, xmmword ptr [rbp - 464]
	insertps xmm1, xmm2, 16
	movaps xmm0, xmmword ptr [rbp - 448]
	divss xmm2, xmm0
	movss dword ptr [rbp - 340], xmm2
	movaps xmm2, xmmword ptr [rbp - 432]
	insertps xmm2, dword ptr [rbp - 416], 16
	movaps xmmword ptr [rbp - 128], xmm2
	mulps xmm1, xmm2
	insertps xmm3, xmm0, 16
	movaps xmmword ptr [rbp - 144], xmm3
	divps xmm1, xmm3
	movaps xmm0, xmmword ptr [rbp - 528]
	insertps xmm0, dword ptr [rbp - 512], 16
	subps xmm0, xmm1
	movlps qword ptr [rbp - 336], xmm0
	lea rdi, [rbp - 400]
	lea r14, [rbp - 352]
	mov rsi, r15
	mov rdx, r14
	call multiply_affine_transforms
	movsd xmm2, qword ptr [rbp - 400]
	movsd xmm1, qword ptr [rbp - 392]
	movshdup xmm3, xmm2
	movshdup xmm0, xmm1
	movaps xmm4, xmm1
	mulss xmm4, xmm3
	mulss xmm0, xmm2
	subss xmm0, xmm4
	movaps xmm4, xmmword ptr [rip + block_16bde0]
	andps xmm4, xmm0
	movss xmm5, dword ptr [rip + windows_graphics_int_16ca68]
	ucomiss xmm5, xmm4
	ja .Lc6343
	xorps xmm3, xmmword ptr [rip + block_16c1e0]
	mov rax, qword ptr [r12 + 16]
	mov qword ptr [rbp - 336], rax
	movups xmm5, xmmword ptr [r12]
	movaps xmmword ptr [rbp - 352], xmm5
	movaps xmm5, xmmword ptr [rip + block_16c1e0]
	xorps xmm5, xmm1
	movaps xmm6, xmm1
	shufps xmm6, xmm2, 37
	insertps xmm6, xmm3, 16
	insertps xmm6, xmm5, 32
	movsldup xmm5, xmm0
	shufps xmm0, xmm0, 0
	divps xmm6, xmm0
	movups xmmword ptr [rbp - 328], xmm6
	movsd xmm3, qword ptr [rbp - 384]
	movaps xmm0, xmm3
	shufps xmm0, xmm3, 225
	movaps xmm6, xmm2
	blendps xmm6, xmm1, 2
	shufps xmm6, xmm6, 225
	mulps xmm6, xmm3
	movaps xmm7, xmm1
	blendps xmm7, xmm2, 2
	mulps xmm7, xmm0
	subps xmm7, xmm6
	divps xmm7, xmm5
	movlps qword ptr [rbp - 312], xmm7
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm6, xmmword ptr [rbp - 128]
	addps xmm9, xmm6
	mov dword ptr [rbp - 288], 1
	movzx eax, byte ptr [r13 + 33]
	mov byte ptr [rbp - 284], al
	xorps xmm5, xmm5
	xorps xmm0, xmm0
	cmpltps xmm0, xmm6
	roundps xmm6, xmm6, 9
	andps xmm6, xmm0
	movups xmmword ptr [rbp - 248], xmm5
	movups xmmword ptr [rbp - 264], xmm5
	movups xmmword ptr [rbp - 280], xmm5
	mov dword ptr [rbp - 232], 0
	movlps qword ptr [rbp - 304], xmm6
	movsd xmm0, qword ptr [r13 + 16]
	cvtdq2ps xmm7, xmm0
	movaps xmm0, xmm9
	cmpltps xmm0, xmm7
	roundps xmm8, xmm9, 10
	blendvps xmm7, xmm8, xmm0
	movlps qword ptr [rbp - 296], xmm7
	cmpnleps xmm7, xmm6
	unpcklps xmm7, xmm7
	movmskpd eax, xmm7
	cmp eax, 3
	jne .Lc632b
	xorps xmm0, xmm0
	sqrtss xmm0, xmm4
	movss xmm4, dword ptr [rip + int_16c594]
	divss xmm4, xmm0
	ucomiss xmm4, dword ptr [rip + int_16c5f8]
	xorps xmm0, xmm0
	roundss xmm0, xmm4, 10
	cvttss2si eax, xmm0
	mov ecx, 8
	cmovb ecx, eax
	movss xmm0, dword ptr [rip + windows_graphics_int_16ca6c]
	ucomiss xmm0, xmm4
	mov eax, 1
	cmovb eax, ecx
	mov dword ptr [rbp - 288], eax
	movsldup xmm0, xmmword ptr [rbp - 416]
	mulps xmm0, xmm1
	movsldup xmm4, xmmword ptr [rbp - 432]
	mulps xmm4, xmm2
	movaps xmm6, xmm4
	addps xmm6, xmm0
	addps xmm6, xmm3
	movsldup xmm7, xmm9
	mulps xmm7, xmm2
	addps xmm0, xmm7
	addps xmm0, xmm3
	movlhps xmm6, xmm0
	movaps xmmword ptr [rbp - 560], xmm6
	movshdup xmm0, xmm9
	mulps xmm0, xmm1
	addps xmm7, xmm0
	addps xmm7, xmm3
	addps xmm0, xmm4
	addps xmm0, xmm3
	movlhps xmm7, xmm0
	movaps xmmword ptr [rbp - 544], xmm7
	movaps xmmword ptr [rbp - 176], xmm5
	movaps xmmword ptr [rbp - 192], xmm5
	movaps xmmword ptr [rbp - 208], xmm5
	movaps xmmword ptr [rbp - 224], xmm5
	mov qword ptr [rbp - 160], 0
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 560]
	mov edx, 4
	call append_oriented_polygon
	movss xmm1, dword ptr [rbp - 396]
	xor eax, eax
	xorps xmm0, xmm0
	ucomiss xmm1, xmm0
	jne .Lc6224
	jp .Lc6224
	movss xmm1, dword ptr [rbp - 392]
	ucomiss xmm1, xmm0
	jne .Lc6224
	jp .Lc6224
	cmp byte ptr [r13 + 33], 0
	je .Lc61aa
	xor eax, eax
	jmp .Lc6224
.Lc5e34:
	movzx eax, byte ptr [r12 + 40]
	test al, 1
	je .Lc5e45
	mov rax, qword ptr [r12 + 48]
	jmp .Lc5e47
.Lc5e45:
	shr eax
.Lc5e47:
	mov r15d, 3
	test rax, rax
	je .Lc6346
	lea rax, [r12 + 40]
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 336], rcx
	movdqu xmm0, xmmword ptr [rax]
	movdqa xmmword ptr [rbp - 352], xmm0
	pxor xmm0, xmm0
	movdqu xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	mov dword ptr [rbp - 224], 0
	mov dword ptr [rbp - 96], 0
	lea rcx, [rip + yield_if_running_too_long]
	lea rdi, [rbp - 352]
	lea rsi, [rbp - 224]
	lea rdx, [rbp - 96]
	call stbi_load_from_memory
	test rax, rax
	mov qword ptr [rbp - 48], rax
	je .Lc6167
	mov edx, dword ptr [rbp - 96]
	test edx, edx
	jle .Lc614b
	mov qword ptr [rbp - 360], r14
	mov qword ptr [rbp - 368], r13
	mov qword ptr [rbp - 376], rbx
	mov rcx, rax
	not rcx
	mov qword ptr [rbp - 112], rcx
	lea rcx, [rax + 4]
	mov qword ptr [rbp - 104], rcx
	mov r12d, 4
	xor r15d, r15d
	movdqa xmm4, xmmword ptr [rip + windows_graphics_block_16b230]
	movdqa xmm5, xmmword ptr [rip + windows_graphics_block_16b850]
	movdqa xmm6, xmmword ptr [rip + windows_graphics_block_16b140]
	movdqa xmm7, xmmword ptr [rip + block_16ba20]
	xor r13d, r13d
	xor r14d, r14d
	jmp .Lc5f4c
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc5f30:
	inc r14
	movsxd rdx, dword ptr [rbp - 96]
	add r13, 4
	add r12, 4
	add r15, -4
	cmp r14, rdx
	jge .Lc6130
.Lc5f4c:
	test r14b, 7
	jne .Lc5f7b
	call yield_if_running_too_long
	movdqa xmm7, xmmword ptr [rip + block_16ba20]
	movdqa xmm6, xmmword ptr [rip + windows_graphics_block_16b140]
	movdqa xmm5, xmmword ptr [rip + windows_graphics_block_16b850]
	movdqa xmm4, xmmword ptr [rip + windows_graphics_block_16b230]
	mov rax, qword ptr [rbp - 48]
.Lc5f7b:
	movsxd rcx, dword ptr [rbp - 224]
	test rcx, rcx
	jle .Lc5f30
	lea r8, [4*r14]
	lea rdi, [4*r14 + 4]
	mov rsi, r8
	neg rsi
	mov rdx, r14
	imul rdx, rcx
	lea rdx, [rax + 4*rdx]
	imul r8, rcx
	add r8, qword ptr [rbp - 104]
	imul rdi, rcx
	add rdi, rax
	cmp r8, rdi
	cmova rdi, r8
	imul rsi, rcx
	add rsi, qword ptr [rbp - 112]
	add rsi, rdi
	mov r11, rdx
	cmp rsi, 12
	jb .Lc60aa
	shr rsi, 2
	inc rsi
	mov rdi, rsi
	and rdi, -4
	lea r11, [rdx + 4*rdi]
	mov r9, r13
	imul r9, rcx
	lea r8, [rax + r9]
	add r9, qword ptr [rbp - 104]
	mov r10, r12
	imul r10, rcx
	add r10, rax
	cmp r9, r10
	cmova r10, r9
	mov r9, r15
	imul r9, rcx
	add r9, qword ptr [rbp - 112]
	add r9, r10
	shr r9, 2
	inc r9
	and r9, -4
	xor r10d, r10d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc6030:
	movdqu xmm0, xmmword ptr [r8 + 4*r10]
	movdqa xmm1, xmm0
	pshufb xmm1, xmm4
	movdqa xmm2, xmm0
	psrld xmm2, 24
	pmulld xmm1, xmm2
	paddd xmm1, xmm5
	movdqa xmm3, xmm0
	psrlw xmm3, 8
	pmulld xmm3, xmm2
	paddd xmm3, xmm5
	movdqa xmm2, xmm1
	psrlw xmm2, 8
	paddd xmm2, xmm1
	psrlw xmm2, 8
	movdqa xmm1, xmm3
	psrlw xmm1, 8
	paddd xmm1, xmm3
	pand xmm1, xmm6
	pand xmm0, xmm7
	por xmm0, xmm2
	por xmm0, xmm1
	movdqu xmmword ptr [r8 + 4*r10], xmm0
	add r10, 4
	cmp r9, r10
	jne .Lc6030
	cmp rsi, rdi
	je .Lc5f30
.Lc60aa:
	lea rcx, [rdx + 4*rcx]
	.byte 0x66,0x90
.Lc60b0:
	mov edx, dword ptr [r11]
	mov esi, edx
	rol esi, 16
	and esi, 16711935
	mov edi, edx
	shr edi, 24
	imul esi, edi
	lea r8d, [rsi + 8388736]
	mov r9d, edx
	shr r9d, 8
	and r9d, 16711935
	imul r9d, edi
	lea ebx, [r9 + 8388736]
	shr r8d, 8
	and r8d, 16711935
	add esi, r8d
	add esi, 8388736
	shr esi, 8
	and esi, 16711935
	movzx edi, bh
	add edi, r9d
	add edi, 8388736
	and edi, 65280
	and edx, 4278190080
	or edx, edi
	or edx, esi
	mov dword ptr [r11], edx
	add r11, 4
	cmp r11, rcx
	jb .Lc60b0
	jmp .Lc5f30
.Lc6130:
	mov rbx, qword ptr [rbp - 376]
	mov r13, qword ptr [rbp - 368]
	mov r14, qword ptr [rbp - 360]
	mov r15d, 3
.Lc614b:
	mov ecx, dword ptr [rbp - 224]
	mov qword ptr [r14], rax
	mov dword ptr [r13 + 16], ecx
	mov dword ptr [r13 + 20], edx
	mov dword ptr [r13 + 24], ecx
	mov byte ptr [r13 + 32], 1
	jmp .Lc6183
.Lc6167:
	mov esi, dword ptr [r12 + 16]
	mov edx, dword ptr [r12 + 20]
	lea rdi, [rip + aGdiPictureBrok]
	xor eax, eax
	call write_log_line_cc1cc
	mov rax, qword ptr [rbp - 48]
.Lc6183:
	test byte ptr [rbp - 352], 1
	je .Lc619c
	mov rdi, qword ptr [rbp - 336]
	call operator_delete
	mov rax, qword ptr [rbp - 48]
.Lc619c:
	test rax, rax
	jne .Lc5ad3
	jmp .Lc6346
.Lc61aa:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 96]
	call get_path_bounds
	cvtsi2ss xmm3, dword ptr [rbx + 16]
	movss xmm0, dword ptr [rbp - 96]
	movaps xmm4, xmm3
	minss xmm4, xmm0
	xorps xmm2, xmm2
	movaps xmm1, xmm0
	cmpltss xmm1, xmm2
	andnps xmm1, xmm4
	addss xmm0, dword ptr [rbp - 88]
	ucomiss xmm2, xmm0
	ja .Lc61f5
	ucomiss xmm0, xmm3
	movaps xmm2, xmm3
	ja .Lc61f5
	movaps xmm2, xmm0
.Lc61f5:
	xorps xmm0, xmm0
	roundss xmm0, xmm1, 9
	cvttss2si esi, xmm0
	xorps xmm0, xmm0
	roundss xmm0, xmm2, 10
	cvttss2si edx, xmm0
	inc edx
	lea rdi, [rbp - 352]
	call draw_image_rows
	lea rax, [rip + scale_image_row_filtered]
.Lc6224:
	mov dword ptr [rbp - 496], 0
	lea rcx, [rip + inside_c6bb0]
	mov qword ptr [rbp - 488], rcx
	mov qword ptr [rbp - 480], r14
	mov qword ptr [rbp - 472], rax
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 64], 0
	mov rax, qword ptr [rbp - 224]
	cmp rax, qword ptr [rbp - 216]
	je .Lc62c0
	mov ecx, dword ptr [rbx + 16]
	mov r8d, dword ptr [rbx + 20]
	sub rsp, 8
	lea rdi, [rbp - 224]
	lea r9, [rbp - 96]
	xor esi, esi
	xor edx, edx
	push 0
	call rasterize_path
	add rsp, 16
	cmp dword ptr [rbp - 88], 0
	je .Lc62c0
	lea rsi, [rbp - 96]
	lea r8, [rbp - 496]
	mov rdi, rbx
	xor edx, edx
	xor ecx, ecx
	mov r9d, 1
	push 1048576
	push 0
	call fill_path_with_coverage
	add rsp, 16
.Lc62c0:
	mov rdi, qword ptr [rbp - 80]
	test rdi, rdi
	je .Lc62d2
	mov qword ptr [rbp - 72], rdi
	call operator_delete
.Lc62d2:
	mov rdi, qword ptr [rbp - 176]
	test rdi, rdi
	je .Lc62e3
	call operator_delete
.Lc62e3:
	mov rdi, qword ptr [rbp - 200]
	test rdi, rdi
	je .Lc62fb
	mov qword ptr [rbp - 192], rdi
	call operator_delete
.Lc62fb:
	mov rdi, qword ptr [rbp - 224]
	test rdi, rdi
	je .Lc6313
	mov qword ptr [rbp - 216], rdi
	call operator_delete
.Lc6313:
	mov rdi, qword ptr [rbp - 256]
	test rdi, rdi
	je .Lc632b
	mov qword ptr [rbp - 248], rdi
	call operator_delete
.Lc632b:
	mov rdi, qword ptr [rbp - 280]
	test rdi, rdi
	je .Lc6343
	mov qword ptr [rbp - 272], rdi
	call operator_delete
.Lc6343:
	xor r15d, r15d
.Lc6346:
	mov eax, r15d
	add rsp, 520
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
	.size draw_image_transformed, . - draw_image_transformed
.endif

// Draws a band of rows of a scaled image into the target.
.ifndef FROM_C_draw_image_rows
	.section .text.draw_image_rows,"ax",@progbits
	.globl draw_image_rows
	.type draw_image_rows,@function
draw_image_rows:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov dword ptr [rdi + 120], esi
	mov dword ptr [rbp - 88], edx
	cmp esi, edx
	jge .Lc6b7e
	mov r15d, esi
	mov rbx, rdi
	movabs rcx, 9223372036854775800
	movabs rdx, 4611686018427387903
	lea rax, [rdi + 72]
	mov qword ptr [rbp - 64], rax
	lea rax, [rdi + 96]
	mov qword ptr [rbp - 120], rax
	lea rax, [rcx + 4]
	mov qword ptr [rbp - 80], rax
	mov qword ptr [rbp - 72], rdi
	jmp .Lc63dd
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc63c0:
	mov word ptr [r14], r15w
	add r14, 2
	mov r15d, dword ptr [rbp - 48]
.Lc63cc:
	mov qword ptr [rbx + 104], r14
.Lc63d0:
	inc r15d
	cmp r15d, dword ptr [rbp - 88]
	je .Lc6b7e
.Lc63dd:
	mov eax, dword ptr [rbx + 64]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r15d
	movss dword ptr [rbp - 56], xmm0
	cmp eax, 2
	mov dword ptr [rbp - 48], r15d
	jl .Lc664d
	mov r12, qword ptr [rbx + 80]
	xor r14d, r14d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc6410:
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r14d
	addss xmm0, dword ptr [rip + int_16c700]
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	divss xmm0, xmm1
	addss xmm0, dword ptr [rbp - 56]
	mulss xmm0, dword ptr [rbx + 24]
	addss xmm0, dword ptr [rbx + 40]
	movss xmm1, dword ptr [rbx + 48]
	movss xmm2, dword ptr [rbx + 56]
	addss xmm2, dword ptr [rip + int_16c684]
	minss xmm2, xmm0
	cmpltss xmm0, xmm1
	movaps xmm3, xmm0
	andnps xmm3, xmm2
	andps xmm0, xmm1
	orps xmm0, xmm3
	cvttss2si esi, xmm0
	mov rax, qword ptr [rbx + 88]
	cmp r12, rax
	jae .Lc6480
	mov dword ptr [r12], esi
	add r12, 4
	jmp .Lc655c
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lc6480:
	mov dword ptr [rbp - 44], r14d
	mov rcx, qword ptr [rbp - 64]
	mov r13, qword ptr [rcx]
	mov r14, r12
	sub r14, r13
	mov rbx, r14
	sar rbx, 2
	lea rcx, [rbx + 1]
	cmp rcx, rdx
	ja .Lc6b8d
	sub rax, r13
	mov r15, rax
	sar r15
	cmp r15, rcx
	cmovbe r15, rcx
	cmp rax, qword ptr [rbp - 80]
	cmovae r15, rdx
	test r15, r15
	je .Lc64e0
	mov dword ptr [rbp - 112], esi
	cmp r15, rdx
	ja .Lc6b96
	lea rdi, [4*r15]
	call operator_new
	mov esi, dword ptr [rbp - 112]
	jmp .Lc64e2
.Lc64e0:
	xor eax, eax
.Lc64e2:
	lea rcx, [rax + 4*rbx]
	mov dword ptr [rax + 4*rbx], esi
	mov rdx, r12
	sub rdx, r13
	je .Lc6525
	add rdx, -4
	cmp rdx, 236
	jae .Lc657d
.Lc64fe:
	mov rsi, r12
	mov r14d, dword ptr [rbp - 44]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc6510:
	mov edx, dword ptr [rsi - 4]
	add rsi, -4
	mov dword ptr [rcx - 4], edx
	add rcx, -4
	cmp rsi, r13
	jne .Lc6510
	jmp .Lc6529
.Lc6525:
	mov r14d, dword ptr [rbp - 44]
.Lc6529:
	lea rdx, [rax + 4*r15]
	lea r12, [rax + 4*rbx]
	add r12, 4
	mov rbx, qword ptr [rbp - 72]
	mov qword ptr [rbx + 72], rcx
	mov qword ptr [rbx + 80], r12
	mov qword ptr [rbx + 88], rdx
	test r13, r13
	je .Lc6552
	mov rdi, r13
	call operator_delete
.Lc6552:
	movabs rdx, 4611686018427387903
.Lc655c:
	mov qword ptr [rbx + 80], r12
	mov eax, dword ptr [rbx + 64]
	cmp eax, 2
	jl .Lc6640
	inc r14d
	cmp r14d, eax
	jl .Lc6410
	jmp .Lc6640
.Lc657d:
	lea rsi, [r12 - 4]
	mov rdi, rsi
	sub rdi, r13
	and rdi, -4
	lea r8, [rax + r14]
	add r8, -4
	mov r9, r8
	sub r9, rdi
	cmp r9, r8
	ja .Lc64fe
	mov r8, rsi
	sub r8, rdi
	cmp r8, rsi
	ja .Lc64fe
	add r14, rax
	mov rsi, r12
	sub rsi, r14
	cmp rsi, 32
	jb .Lc64fe
	shr rdx, 2
	inc rdx
	mov rdi, rdx
	movabs rsi, 9223372036854775800
	and rdi, rsi
	lea r8, [4*rdi]
	sub rcx, r8
	mov rsi, r12
	sub rsi, r8
	lea r8, [rax + 4*rbx]
	add r8, -16
	mov r9, rdx
	and r9, -8
	neg r9
	xor r10d, r10d
	mov r14d, dword ptr [rbp - 44]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc6610:
	movups xmm0, xmmword ptr [r12 + 4*r10 - 32]
	movups xmm1, xmmword ptr [r12 + 4*r10 - 16]
	movups xmmword ptr [r8 + 4*r10], xmm1
	movups xmmword ptr [r8 + 4*r10 - 16], xmm0
	add r10, -8
	cmp r9, r10
	jne .Lc6610
	cmp rdx, rdi
	jne .Lc6510
	jmp .Lc6529
	.byte 0x66,0x90
.Lc6640:
	cmp eax, 1
	mov r15d, dword ptr [rbp - 48]
	jg .Lc63d0
.Lc664d:
	movss xmm0, dword ptr [rbp - 56]
	addss xmm0, dword ptr [rip + int_16c700]
	mulss xmm0, dword ptr [rbx + 24]
	addss xmm0, dword ptr [rbx + 40]
	addss xmm0, dword ptr [rip + int_16c744]
	movss dword ptr [rbp - 56], xmm0
	xorps xmm3, xmm3
	roundss xmm3, xmm0, 9
	movss xmm4, dword ptr [rbx + 48]
	movss xmm5, dword ptr [rbx + 56]
	addss xmm5, dword ptr [rip + int_16c684]
	movaps xmm0, xmm5
	minss xmm0, xmm3
	movaps xmm1, xmm3
	cmpltss xmm1, xmm4
	movaps xmm2, xmm1
	andnps xmm2, xmm0
	andps xmm1, xmm4
	orps xmm1, xmm2
	cvttss2si esi, xmm1
	mov r12, qword ptr [rbx + 80]
	mov rcx, qword ptr [rbx + 88]
	cmp r12, rcx
	movss dword ptr [rbp - 44], xmm3
	jae .Lc66d0
	mov dword ptr [r12], esi
	add r12, 4
	jmp .Lc6851
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lc66d0:
	mov rax, qword ptr [rbp - 64]
	mov r13, qword ptr [rax]
	mov r15, r12
	sub r15, r13
	mov rbx, r15
	sar rbx, 2
	lea rax, [rbx + 1]
	cmp rax, rdx
	ja .Lc6b8d
	sub rcx, r13
	mov r14, rcx
	sar r14
	cmp r14, rax
	cmovbe r14, rax
	cmp rcx, qword ptr [rbp - 80]
	cmovae r14, rdx
	test r14, r14
	je .Lc6747
	mov dword ptr [rbp - 84], esi
	movaps xmmword ptr [rbp - 144], xmm5
	movaps xmmword ptr [rbp - 112], xmm4
	cmp r14, rdx
	ja .Lc6b96
	lea rdi, [4*r14]
	call operator_new
	movss xmm3, dword ptr [rbp - 44]
	movaps xmm4, xmmword ptr [rbp - 112]
	movaps xmm5, xmmword ptr [rbp - 144]
	mov esi, dword ptr [rbp - 84]
	jmp .Lc6749
.Lc6747:
	xor eax, eax
.Lc6749:
	lea rdx, [rax + 4*rbx]
	mov dword ptr [rax + 4*rbx], esi
	mov rsi, r12
	sub rsi, r13
	je .Lc6803
	add rsi, -4
	cmp rsi, 28
	jae .Lc676e
	mov rcx, r12
	jmp .Lc67f0
.Lc676e:
	add r15, rax
	mov rcx, r12
	sub rcx, r15
	cmp rcx, 32
	jae .Lc6782
	mov rcx, r12
	jmp .Lc67f0
.Lc6782:
	shr rsi, 2
	inc rsi
	mov rdi, rsi
	movabs rcx, 9223372036854775800
	and rdi, rcx
	lea r8, [4*rdi]
	sub rdx, r8
	mov rcx, r12
	sub rcx, r8
	lea r8, [rax + 4*rbx]
	add r8, -16
	mov r9, rsi
	and r9, -8
	neg r9
	xor r10d, r10d
	nop
.Lc67c0:
	movups xmm0, xmmword ptr [r12 + 4*r10 - 32]
	movups xmm1, xmmword ptr [r12 + 4*r10 - 16]
	movups xmmword ptr [r8 + 4*r10], xmm1
	movups xmmword ptr [r8 + 4*r10 - 16], xmm0
	add r10, -8
	cmp r9, r10
	jne .Lc67c0
	cmp rsi, rdi
	je .Lc6803
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc67f0:
	mov esi, dword ptr [rcx - 4]
	add rcx, -4
	mov dword ptr [rdx - 4], esi
	add rdx, -4
	cmp rcx, r13
	jne .Lc67f0
.Lc6803:
	lea rcx, [rax + 4*r14]
	lea r12, [rax + 4*rbx]
	add r12, 4
	mov rbx, qword ptr [rbp - 72]
	mov qword ptr [rbx + 72], rdx
	mov qword ptr [rbx + 80], r12
	mov qword ptr [rbx + 88], rcx
	test r13, r13
	je .Lc6847
	mov rdi, r13
	call operator_delete
	movss xmm3, dword ptr [rbp - 44]
	movss xmm4, dword ptr [rbx + 48]
	mov rcx, qword ptr [rbx + 88]
	movss xmm5, dword ptr [rbx + 56]
	addss xmm5, dword ptr [rip + int_16c684]
.Lc6847:
	movabs rdx, 4611686018427387903
.Lc6851:
	mov qword ptr [rbx + 80], r12
	movaps xmm0, xmm3
	addss xmm0, dword ptr [rip + int_16c594]
	minss xmm5, xmm0
	cmpltss xmm0, xmm4
	movaps xmm1, xmm0
	andnps xmm1, xmm5
	andps xmm0, xmm4
	orps xmm0, xmm1
	cvttss2si esi, xmm0
	cmp r12, rcx
	jae .Lc6890
	mov dword ptr [r12], esi
	add r12, 4
	jmp .Lc69eb
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lc6890:
	mov rax, qword ptr [rbp - 64]
	mov r13, qword ptr [rax]
	mov r15, r12
	sub r15, r13
	mov rbx, r15
	sar rbx, 2
	lea rax, [rbx + 1]
	cmp rax, rdx
	ja .Lc6b8d
	sub rcx, r13
	mov r14, rcx
	sar r14
	cmp r14, rax
	cmovbe r14, rax
	cmp rcx, qword ptr [rbp - 80]
	cmovae r14, rdx
	test r14, r14
	je .Lc68f1
	mov dword ptr [rbp - 112], esi
	cmp r14, rdx
	ja .Lc6b96
	lea rdi, [4*r14]
	call operator_new
	movss xmm3, dword ptr [rbp - 44]
	mov esi, dword ptr [rbp - 112]
	jmp .Lc68f3
.Lc68f1:
	xor eax, eax
.Lc68f3:
	lea rcx, [rax + 4*rbx]
	mov dword ptr [rax + 4*rbx], esi
	mov rsi, r12
	sub rsi, r13
	je .Lc69b3
	add rsi, -4
	cmp rsi, 28
	jae .Lc6918
	mov rdx, r12
	jmp .Lc69a0
.Lc6918:
	add r15, rax
	mov rdx, r12
	sub rdx, r15
	cmp rdx, 32
	jae .Lc692c
	mov rdx, r12
	jmp .Lc69a0
.Lc692c:
	shr rsi, 2
	inc rsi
	mov rdi, rsi
	movabs rdx, 9223372036854775800
	and rdi, rdx
	lea r8, [4*rdi]
	sub rcx, r8
	mov rdx, r12
	sub rdx, r8
	lea r8, [rax + 4*rbx]
	add r8, -16
	mov r9, rsi
	and r9, -8
	neg r9
	xor r10d, r10d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lc6970:
	movups xmm0, xmmword ptr [r12 + 4*r10 - 32]
	movups xmm1, xmmword ptr [r12 + 4*r10 - 16]
	movups xmmword ptr [r8 + 4*r10], xmm1
	movups xmmword ptr [r8 + 4*r10 - 16], xmm0
	add r10, -8
	cmp r9, r10
	jne .Lc6970
	cmp rsi, rdi
	je .Lc69b3
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc69a0:
	mov esi, dword ptr [rdx - 4]
	add rdx, -4
	mov dword ptr [rcx - 4], esi
	add rcx, -4
	cmp rdx, r13
	jne .Lc69a0
.Lc69b3:
	lea rdx, [rax + 4*r14]
	lea r12, [rax + 4*rbx]
	add r12, 4
	mov rbx, qword ptr [rbp - 72]
	mov qword ptr [rbx + 72], rcx
	mov qword ptr [rbx + 80], r12
	mov qword ptr [rbx + 88], rdx
	test r13, r13
	je .Lc69e1
	mov rdi, r13
	call operator_delete
	movss xmm3, dword ptr [rbp - 44]
.Lc69e1:
	movabs rdx, 4611686018427387903
.Lc69eb:
	movss xmm0, dword ptr [rbp - 56]
	subss xmm0, xmm3
	mulss xmm0, dword ptr [rip + int_16c54c]
	addss xmm0, dword ptr [rip + int_16c700]
	cvttss2si r15d, xmm0
	mov qword ptr [rbx + 80], r12
	mov r14, qword ptr [rbx + 104]
	mov rax, qword ptr [rbx + 112]
	cmp r14, rax
	jb .Lc63c0
	mov rcx, qword ptr [rbp - 120]
	mov r13, qword ptr [rcx]
	mov r12, r14
	sub r12, r13
	mov rbx, r12
	sar rbx
	cmp rbx, -2
	jle .Lc6b9b
	lea rcx, [rbx + 1]
	sub rax, r13
	movabs rsi, 9223372036854775800
	lea rdx, [rsi + 6]
	cmp rax, rcx
	cmova rcx, rax
	add rsi, 7
	cmp rax, rdx
	cmovb rsi, rcx
	test rsi, rsi
	mov qword ptr [rbp - 56], rsi
	je .Lc6a7c
	js .Lc6b96
	lea rdi, [rsi + rsi]
	call operator_new
	jmp .Lc6a7e
.Lc6a7c:
	xor eax, eax
.Lc6a7e:
	lea rcx, [rax + 2*rbx]
	mov word ptr [rax + 2*rbx], r15w
	mov rsi, r14
	sub rsi, r13
	je .Lc6ad7
	add rsi, -2
	cmp rsi, 30
	mov r11, qword ptr [rbp - 56]
	jb .Lc6aac
	add r12, rax
	mov rdx, r14
	sub rdx, r12
	cmp rdx, 32
	jae .Lc6b17
.Lc6aac:
	mov rdx, r14
	mov r15d, dword ptr [rbp - 48]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc6ac0:
	movzx esi, word ptr [rdx - 2]
	add rdx, -2
	mov word ptr [rcx - 2], si
	add rcx, -2
	cmp rdx, r13
	jne .Lc6ac0
	jmp .Lc6adf
.Lc6ad7:
	mov r15d, dword ptr [rbp - 48]
	mov r11, qword ptr [rbp - 56]
.Lc6adf:
	lea rdx, [rax + 2*r11]
	lea r14, [rax + 2*rbx]
	add r14, 2
	mov rbx, qword ptr [rbp - 72]
	mov qword ptr [rbx + 96], rcx
	mov qword ptr [rbx + 104], r14
	mov qword ptr [rbx + 112], rdx
	test r13, r13
	je .Lc6b08
	mov rdi, r13
	call operator_delete
.Lc6b08:
	movabs rdx, 4611686018427387903
	jmp .Lc63cc
.Lc6b17:
	shr rsi
	inc rsi
	mov rdi, rsi
	and rdi, -16
	lea r8, [rdi + rdi]
	sub rcx, r8
	mov rdx, r14
	sub rdx, r8
	lea r8, [rax + 2*rbx]
	add r8, -16
	mov r9, rdi
	neg r9
	xor r10d, r10d
	mov r15d, dword ptr [rbp - 48]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc6b50:
	movups xmm0, xmmword ptr [r14 + 2*r10 - 32]
	movups xmm1, xmmword ptr [r14 + 2*r10 - 16]
	movups xmmword ptr [r8 + 2*r10], xmm1
	movups xmmword ptr [r8 + 2*r10 - 16], xmm0
	add r10, -16
	cmp r9, r10
	jne .Lc6b50
	cmp rsi, rdi
	jne .Lc6ac0
	jmp .Lc6adf
.Lc6b7e:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lc6b8d:
	mov rdi, qword ptr [rbp - 64]
	call throw_font_index_vector_error
.Lc6b96:
	call throw_bad_array_new_length
.Lc6b9b:
	mov rdi, qword ptr [rbp - 120]
	call throw_font_vector_error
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
	.globl inside_c6bb0
inside_c6bb0:
	mov r9d, dword ptr [rdi + 64]
	cvtsi2ss xmm6, edx
	cmp r9d, 2
	jl inside_c7263
	.size draw_image_rows, . - draw_image_rows
.endif

// Averages several source samples into one destination pixel.
.ifndef FROM_C_sample_image_supersampled
	.section .text.sample_image_supersampled,"ax",@progbits
	.globl sample_image_supersampled
	.type sample_image_supersampled,@function
sample_image_supersampled:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	cvtsi2ss xmm3, r9d
	cvtsi2ss xmm4, esi
	movsd xmm5, qword ptr [rdi + 24]
	movsd xmm7, qword ptr [rdi + 40]
	movsd xmm8, qword ptr [rdi + 48]
	movsd xmm15, qword ptr [rdi + 56]
	addps xmm15, xmmword ptr [rip + block_16b2f0]
	movaps xmm0, xmm15
	shufps xmm0, xmm15, 0
	movaps xmmword ptr [rbp - 384], xmm0
	movaps xmm0, xmm15
	shufps xmm0, xmm15, 85
	movaps xmmword ptr [rbp - 64], xmm0
	mov r12, qword ptr [rdi]
	movsxd r10, dword ptr [rdi + 16]
	movzx r11d, byte ptr [rdi + 68]
	xor eax, eax
	test r11b, r11b
	sete al
	mov ecx, r9d
	and ecx, 2147483644
	mov dword ptr [rbp - 44], ecx
	movaps xmm0, xmm5
	shufps xmm0, xmm5, 0
	movaps xmmword ptr [rbp - 368], xmm0
	movaps xmm0, xmm5
	shufps xmm0, xmm5, 85
	movaps xmmword ptr [rbp - 352], xmm0
	movd xmm0, eax
	pshufd xmm1, xmm0, 0
	movaps xmm0, xmm3
	shufps xmm0, xmm3, 0
	movaps xmmword ptr [rbp - 320], xmm0
	movaps xmm0, xmm4
	shufps xmm0, xmm4, 0
	movaps xmmword ptr [rbp - 304], xmm0
	movaps xmm0, xmm7
	shufps xmm0, xmm7, 0
	movaps xmmword ptr [rbp - 288], xmm0
	movaps xmm0, xmm7
	shufps xmm0, xmm7, 85
	movaps xmmword ptr [rbp - 272], xmm0
	movaps xmm0, xmm8
	shufps xmm0, xmm8, 85
	movaps xmmword ptr [rbp - 256], xmm0
	movq xmm0, r10
	pshufd xmm0, xmm0, 68
	movdqa xmmword ptr [rbp - 240], xmm0
	xor eax, eax
	pslld xmm1, 31
	movdqa xmmword ptr [rbp - 336], xmm1
	xor r8d, r8d
	xor esi, esi
	xor ecx, ecx
	xor edx, edx
	movsd xmm9, qword ptr [rdi + 32]
	movshdup xmm10, xmm8
	movshdup xmm11, xmm15
	movss xmm12, dword ptr [rip + int_16c700]
	movaps xmmword ptr [rbp - 208], xmm6
	movaps xmmword ptr [rbp - 192], xmm3
	movaps xmmword ptr [rbp - 176], xmm4
	movaps xmmword ptr [rbp - 160], xmm5
	movaps xmmword ptr [rbp - 144], xmm7
	movaps xmmword ptr [rbp - 80], xmm15
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 96], xmm11
	jmp .Lc6d3e
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc6d30:
	mov edx, dword ptr [rbp - 48]
	inc edx
	cmp edx, r9d
	je .Lc74ba
.Lc6d3e:
	xorps xmm0, xmm0
	cvtsi2ss xmm0, edx
	addss xmm0, xmm12
	divss xmm0, xmm3
	addss xmm0, xmm6
	movsldup xmm13, xmm0
	mulps xmm13, xmm9
	cmp r9d, 4
	mov dword ptr [rbp - 48], edx
	jae .Lc6d70
	xor edi, edi
	jmp .Lc7175
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lc6d70:
	movd xmm5, eax
	movd xmm14, r8d
	movd xmm10, esi
	movd xmm3, ecx
	movaps xmm0, xmm13
	shufps xmm0, xmm13, 0
	movaps xmmword ptr [rbp - 416], xmm0
	movaps xmmword ptr [rbp - 224], xmm13
	shufps xmm13, xmm13, 85
	movaps xmmword ptr [rbp - 400], xmm13
	xor eax, eax
	jmp .Lc6fb9
	.byte 0x66,0x90
.Lc6db0:
	cmpltss xmm9, xmm8
	movaps xmm1, xmm9
	andnps xmm1, xmm13
	andps xmm9, xmm8
	orps xmm9, xmm1
	cmpltss xmm11, xmm8
	movaps xmm1, xmm11
	andnps xmm1, xmm12
	andps xmm11, xmm8
	orps xmm11, xmm1
	cmpltss xmm7, xmm8
	movaps xmm1, xmm7
	andnps xmm1, xmm15
	andps xmm7, xmm8
	orps xmm7, xmm1
	cmpltss xmm4, xmm8
	movaps xmm1, xmm4
	andnps xmm1, xmm6
	andps xmm4, xmm8
	orps xmm4, xmm1
	cvttss2si ecx, xmm9
	cvttss2si esi, xmm11
	cvttss2si edi, xmm7
	cvttss2si r8d, xmm4
	movaps xmm4, xmm2
	movaps xmm1, xmmword ptr [rbp - 256]
	cmpltps xmm4, xmm1
	blendvps xmm2, xmmword ptr [rbp - 64], xmm0
	movaps xmm0, xmm4
	blendvps xmm2, xmm1, xmm0
	cvttps2dq xmm1, xmm2
	pmovsxdq xmm0, xmm1
	movdqa xmm7, xmmword ptr [rbp - 240]
	movdqa xmm2, xmm7
	psrlq xmm2, 32
	movdqa xmm4, xmm2
	pmuludq xmm4, xmm0
	movdqa xmm6, xmm7
	pmuludq xmm6, xmm0
	psrlq xmm0, 32
	pmuludq xmm0, xmm7
	paddq xmm0, xmm4
	pshufd xmm1, xmm1, 238
	pmovsxdq xmm1, xmm1
	psllq xmm0, 32
	paddq xmm0, xmm6
	pmuludq xmm2, xmm1
	movdqa xmm4, xmm7
	pmuludq xmm4, xmm1
	psrlq xmm1, 32
	pmuludq xmm1, xmm7
	paddq xmm1, xmm2
	psllq xmm1, 32
	paddq xmm1, xmm4
	movsxd rcx, ecx
	movsxd rdx, esi
	movsxd rsi, edi
	movsxd rdi, r8d
	pextrq r8, xmm1, 1
	lea r8, [r12 + 4*r8]
	movq rbx, xmm1
	lea rbx, [r12 + 4*rbx]
	pextrq r13, xmm0, 1
	lea r13, [r12 + 4*r13]
	movq r14, xmm0
	lea r14, [r12 + 4*r14]
	movd xmm1, dword ptr [r8 + 4*rcx]
	pinsrd xmm1, dword ptr [rbx + 4*rdx], 1
	pinsrd xmm1, dword ptr [r13 + 4*rsi], 2
	pinsrd xmm1, dword ptr [r14 + 4*rdi], 3
	movdqa xmm0, xmm1
	psrld xmm0, 24
	movdqa xmm2, xmm1
	pand xmm2, xmmword ptr [rip + block_16b740]
	pmulld xmm2, xmm0
	movdqa xmm6, xmmword ptr [rip + windows_graphics_block_16b850]
	paddd xmm2, xmm6
	movdqa xmm4, xmm1
	psrlw xmm4, 8
	pmulld xmm4, xmm0
	paddd xmm4, xmm6
	movdqa xmm0, xmm2
	psrlw xmm0, 8
	paddd xmm0, xmm2
	psrlw xmm0, 8
	movdqa xmm2, xmm4
	psrlw xmm2, 8
	paddd xmm2, xmm4
	movdqa xmm4, xmm1
	pand xmm4, xmmword ptr [rip + block_16ba20]
	por xmm4, xmm0
	pand xmm2, xmmword ptr [rip + windows_graphics_block_16b140]
	por xmm4, xmm2
	movaps xmm0, xmmword ptr [rbp - 336]
	blendvps xmm4, xmm1, xmm0
	movaps xmm0, xmm4
	andps xmm0, xmmword ptr [rip + block_16c1d0]
	paddd xmm5, xmm0
	movaps xmm0, xmm4
	pshufb xmm0, xmmword ptr [rip + windows_graphics_block_16c280]
	paddd xmm14, xmm0
	movaps xmm0, xmm4
	pshufb xmm0, xmmword ptr [rip + windows_graphics_block_16c2f0]
	paddd xmm10, xmm0
	psrld xmm4, 24
	paddd xmm3, xmm4
	add eax, 4
	cmp eax, dword ptr [rbp - 44]
	movaps xmm15, xmmword ptr [rbp - 80]
	je .Lc70a0
.Lc6fb9:
	lea ecx, [rax + 1]
	lea edx, [rax + 2]
	movd xmm0, eax
	pinsrd xmm0, ecx, 1
	pinsrd xmm0, edx, 2
	lea ecx, [rax + 3]
	pinsrd xmm0, ecx, 3
	cvtdq2ps xmm2, xmm0
	addps xmm2, xmmword ptr [rip + block_16c150]
	divps xmm2, xmmword ptr [rbp - 320]
	addps xmm2, xmmword ptr [rbp - 304]
	movaps xmm4, xmmword ptr [rbp - 368]
	mulps xmm4, xmm2
	addps xmm4, xmmword ptr [rbp - 416]
	shufps xmm4, xmm4, 27
	addps xmm4, xmmword ptr [rbp - 288]
	movaps xmm9, xmm4
	shufps xmm9, xmm4, 255
	movaps xmm6, xmmword ptr [rbp - 384]
	cmpltps xmm6, xmm4
	pextrb ecx, xmm6, 12
	movaps xmm13, xmm15
	test cl, 1
	jne .Lc7033
	movaps xmm13, xmm9
.Lc7033:
	movaps xmm11, xmm4
	unpckhpd xmm11, xmm4
	pextrb ecx, xmm6, 8
	movaps xmm12, xmm15
	test cl, 1
	jne .Lc704f
	movaps xmm12, xmm11
.Lc704f:
	movshdup xmm7, xmm4
	pextrb ecx, xmm6, 4
	test cl, 1
	jne .Lc7062
	movaps xmm15, xmm7
.Lc7062:
	mulps xmm2, xmmword ptr [rbp - 352]
	addps xmm2, xmmword ptr [rbp - 400]
	shufps xmm2, xmm2, 27
	addps xmm2, xmmword ptr [rbp - 272]
	movaps xmm0, xmmword ptr [rbp - 64]
	cmpltps xmm0, xmm2
	pextrb ecx, xmm6, 0
	movaps xmm6, xmmword ptr [rbp - 80]
	test cl, 1
	jne .Lc6db0
	movaps xmm6, xmm4
	jmp .Lc6db0
	.byte 0x66,0x90
.Lc70a0:
	pshufd xmm0, xmm5, 238
	paddd xmm0, xmm5
	pshufd xmm1, xmm0, 85
	paddd xmm1, xmm0
	movd eax, xmm1
	pshufd xmm0, xmm14, 238
	paddd xmm0, xmm14
	pshufd xmm1, xmm0, 85
	paddd xmm1, xmm0
	movd r8d, xmm1
	pshufd xmm0, xmm10, 238
	paddd xmm0, xmm10
	pshufd xmm1, xmm0, 85
	paddd xmm1, xmm0
	movd esi, xmm1
	pshufd xmm0, xmm3, 238
	paddd xmm0, xmm3
	pshufd xmm1, xmm0, 85
	paddd xmm1, xmm0
	movd ecx, xmm1
	mov edx, dword ptr [rbp - 44]
	mov edi, edx
	cmp r9d, edx
	movaps xmm6, xmmword ptr [rbp - 208]
	movaps xmm3, xmmword ptr [rbp - 192]
	movaps xmm4, xmmword ptr [rbp - 176]
	movaps xmm5, xmmword ptr [rbp - 160]
	movaps xmm7, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movss xmm12, dword ptr [rip + int_16c700]
	movaps xmm13, xmmword ptr [rbp - 224]
	jne .Lc7175
	jmp .Lc6d30
	nop
.Lc7150:
	movzx edx, bl
	add eax, edx
	movzx edx, bh
	add r8d, edx
	mov edx, ebx
	shr edx, 16
	movzx edx, dl
	add esi, edx
	shr ebx, 24
	add ecx, ebx
	inc edi
	cmp r9d, edi
	je .Lc6d30
.Lc7175:
	xorps xmm0, xmm0
	cvtsi2ss xmm0, edi
	addss xmm0, xmm12
	divss xmm0, xmm3
	addss xmm0, xmm4
	movsldup xmm0, xmm0
	mulps xmm0, xmm5
	addps xmm0, xmm13
	addps xmm0, xmm7
	movaps xmm1, xmm0
	cmpltps xmm1, xmm8
	unpcklps xmm1, xmm1
	movmskpd ebx, xmm1
	movaps xmm1, xmm8
	test bl, 1
	jne .Lc71b7
	movaps xmm1, xmm15
	minss xmm1, xmm0
.Lc71b7:
	movaps xmm2, xmm10
	test bl, 2
	jne .Lc71cc
	movshdup xmm0, xmm0
	movaps xmm2, xmm11
	minss xmm2, xmm0
.Lc71cc:
	cvttss2si edx, xmm2
	movsxd rdx, edx
	imul rdx, r10
	cvttss2si ebx, xmm1
	movsxd rbx, ebx
	lea rdx, [r12 + 4*rdx]
	mov ebx, dword ptr [rdx + 4*rbx]
	test r11b, r11b
	je .Lc7150
	mov edx, ebx
	shr edx, 24
	mov r14d, ebx
	and r14d, 16711935
	imul r14d, edx
	lea r13d, [r14 + 8388736]
	mov r15d, ebx
	shr r15d, 8
	and r15d, 16711935
	imul r15d, edx
	lea edx, [r15 + 8388736]
	shr r13d, 8
	and r13d, 16711935
	add r14d, r13d
	add r14d, 8388736
	shr r14d, 8
	and r14d, 16711935
	movzx edx, dh
	add edx, r15d
	add edx, 8388736
	and edx, 65280
	and ebx, 4278190080
	or ebx, edx
	or ebx, r14d
	jmp .Lc7150
	.globl inside_c7263
inside_c7263:
	cvtsi2ss xmm1, esi
	movss xmm0, dword ptr [rip + int_16c700]
	addss xmm1, xmm0
	addss xmm6, xmm0
	movss xmm4, dword ptr [rdi + 48]
	movss xmm3, dword ptr [rdi + 52]
	movsd xmm2, qword ptr [rdi + 24]
	movsd xmm5, qword ptr [rdi + 32]
	movsldup xmm6, xmm6
	mulps xmm6, xmm5
	movsldup xmm5, xmm1
	mulps xmm5, xmm2
	addps xmm5, xmm6
	movsd xmm1, qword ptr [rdi + 40]
	addps xmm1, xmm5
	addps xmm1, xmmword ptr [rip + block_16bdd0]
	roundps xmm2, xmm1, 9
	movshdup xmm5, xmm2
	movsd xmm6, qword ptr [rdi + 56]
	addps xmm6, xmmword ptr [rip + block_16b2f0]
	movaps xmm7, xmm6
	minss xmm7, xmm2
	movaps xmm8, xmm2
	cmpltss xmm8, xmm4
	movaps xmm9, xmm8
	andnps xmm9, xmm7
	andps xmm8, xmm4
	orps xmm8, xmm9
	movaps xmm7, xmmword ptr [rip + block_16b8d0]
	addps xmm7, xmm2
	movaps xmm9, xmm6
	cmpltps xmm9, xmm7
	unpcklps xmm9, xmm9
	movmskpd ecx, xmm9
	movaps xmm9, xmm6
	test cl, 1
	jne .Lc730b
	movaps xmm9, xmm7
.Lc730b:
	cvttss2si eax, xmm8
	movaps xmm8, xmm7
	cmpltss xmm8, xmm4
	movaps xmm10, xmm8
	andnps xmm10, xmm9
	andps xmm8, xmm4
	orps xmm8, xmm10
	movshdup xmm4, xmm6
	movaps xmm6, xmm4
	minss xmm6, xmm5
	cmpltss xmm5, xmm3
	movaps xmm9, xmm5
	andnps xmm9, xmm6
	andps xmm5, xmm3
	orps xmm5, xmm9
	cvttss2si edx, xmm5
	movshdup xmm5, xmm7
	test cl, 2
	jne .Lc7359
	movaps xmm4, xmm5
.Lc7359:
	cvttss2si r8d, xmm8
	cmpltss xmm5, xmm3
	movaps xmm6, xmm5
	andnps xmm6, xmm4
	andps xmm5, xmm3
	orps xmm5, xmm6
	cvttss2si esi, xmm5
	mov rcx, qword ptr [rdi]
	movsxd r9, edx
	movsxd rdx, dword ptr [rdi + 16]
	imul r9, rdx
	cdqe
	lea r10, [rcx + 4*r9]
	mov r9d, dword ptr [r10 + 4*rax]
	cmp byte ptr [rdi + 68], 0
	je .Lc7516
	movsxd rdi, r8d
	movd xmm9, dword ptr [r10 + 4*rdi]
	pinsrd xmm9, r9d, 1
	movdqa xmm3, xmm9
	psrld xmm3, 24
	movdqa xmm5, xmmword ptr [rip + windows_graphics_block_16c510]
	movdqa xmm7, xmm9
	pshufb xmm7, xmm5
	pmulld xmm7, xmm3
	movdqa xmm4, xmmword ptr [rip + windows_graphics_block_16b3b0]
	paddd xmm7, xmm4
	movdqa xmm6, xmmword ptr [rip + windows_graphics_block_16bd80]
	movdqa xmm8, xmm9
	pand xmm8, xmm6
	pmulld xmm8, xmm3
	paddd xmm8, xmm4
	movdqa xmm3, xmm8
	psrlw xmm3, 8
	paddd xmm3, xmm8
	movdqa xmm10, xmm7
	psrlw xmm10, 8
	paddd xmm10, xmm7
	movdqa xmm7, xmmword ptr [rip + windows_graphics_block_16c390]
	pand xmm10, xmm7
	movdqa xmm8, xmmword ptr [rip + block_16c140]
	pand xmm9, xmm8
	por xmm9, xmm10
	pshufb xmm3, xmm5
	por xmm3, xmm9
	movsxd rsi, esi
	imul rsi, rdx
	lea rcx, [rcx + 4*rsi]
	movd xmm9, dword ptr [rcx + 4*rdi]
	pinsrd xmm9, dword ptr [rcx + 4*rax], 1
	movdqa xmm10, xmm9
	psrld xmm10, 24
	movdqa xmm11, xmm9
	pshufb xmm11, xmm5
	pmulld xmm11, xmm10
	paddd xmm11, xmm4
	pand xmm6, xmm9
	pmulld xmm6, xmm10
	paddd xmm6, xmm4
	movdqa xmm4, xmm6
	psrlw xmm4, 8
	paddd xmm4, xmm6
	movdqa xmm6, xmm11
	psrlw xmm6, 8
	paddd xmm6, xmm11
	pand xmm6, xmm7
	pand xmm9, xmm8
	por xmm9, xmm6
	pshufb xmm4, xmm5
	por xmm4, xmm9
	jmp .Lc753d
.Lc74ba:
	imul r9d, r9d
	mov r10d, r9d
	shr r10d
	add eax, r10d
	xor edx, edx
	div r9d
	mov edi, eax
	add r8d, r10d
	mov eax, r8d
	xor edx, edx
	div r9d
	mov r8d, eax
	shl r8d, 8
	or r8d, edi
	add esi, r10d
	mov eax, esi
	xor edx, edx
	div r9d
	mov esi, eax
	shl esi, 16
	or esi, r8d
	add ecx, r10d
	mov eax, ecx
	xor edx, edx
	div r9d
	shl eax, 24
	or eax, esi
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lc7516:
	movsxd rdi, r8d
	movsxd rsi, esi
	imul rsi, rdx
	lea rcx, [rcx + 4*rsi]
	movd xmm4, dword ptr [rcx + 4*rdi]
	pinsrd xmm4, dword ptr [rcx + 4*rax], 1
	movd xmm3, dword ptr [r10 + 4*rdi]
	pinsrd xmm3, r9d, 1
.Lc753d:
	movdqa xmm8, xmmword ptr [rip + windows_graphics_block_16bd80]
	movdqa xmm5, xmm4
	subps xmm1, xmm2
	movss xmm2, dword ptr [rip + int_16c898]
	movaps xmm6, xmm1
	mulss xmm6, xmm2
	addss xmm6, xmm0
	cvttss2si rcx, xmm6
	pand xmm5, xmm8
	mov eax, 255
	mov edx, 255
	sub edx, ecx
	pand xmm8, xmm3
	movd xmm6, ecx
	pinsrd xmm6, edx, 1
	pmulld xmm8, xmm6
	movdqa xmm7, xmmword ptr [rip + windows_graphics_block_16b3b0]
	paddd xmm8, xmm7
	movdqa xmm9, xmm8
	psrlw xmm9, 8
	paddd xmm9, xmm8
	movdqa xmm8, xmmword ptr [rip + windows_graphics_block_16c510]
	pshufb xmm9, xmm8
	pshufb xmm3, xmm8
	pmulld xmm3, xmm6
	paddd xmm3, xmm7
	movdqa xmm10, xmm3
	psrlw xmm10, 8
	paddd xmm10, xmm3
	movdqa xmm3, xmmword ptr [rip + windows_graphics_block_16c0e0]
	pand xmm10, xmm3
	por xmm10, xmm9
	pshufd xmm9, xmm10, 85
	paddd xmm9, xmm10
	movshdup xmm1, xmm1
	mulss xmm1, xmm2
	addss xmm1, xmm0
	cvttss2si rcx, xmm1
	movd esi, xmm9
	pmulld xmm5, xmm6
	paddd xmm5, xmm7
	pshufb xmm4, xmm8
	pmulld xmm4, xmm6
	paddd xmm4, xmm7
	movdqa xmm0, xmm5
	psrlw xmm0, 8
	paddd xmm0, xmm5
	pshufb xmm0, xmm8
	movdqa xmm1, xmm4
	psrlw xmm1, 8
	paddd xmm1, xmm4
	pand xmm1, xmm3
	por xmm1, xmm0
	pshufd xmm0, xmm1, 85
	paddd xmm0, xmm1
	movd edx, xmm0
	sub eax, ecx
	mov edi, esi
	and edi, 16711935
	imul edi, eax
	lea r8d, [rdi + 8388736]
	shr esi, 8
	and esi, 16711935
	imul esi, eax
	lea eax, [rsi + 8388736]
	shr r8d, 8
	and r8d, 16711935
	add edi, r8d
	add edi, 8388736
	shr edi, 8
	and edi, 16711935
	shr eax, 8
	and eax, 16711935
	add esi, eax
	add esi, 8388736
	and esi, 4278255360
	or esi, edi
	mov eax, edx
	and eax, 16711935
	imul eax, ecx
	lea edi, [rax + 8388736]
	shr edx, 8
	and edx, 16711935
	imul edx, ecx
	lea ecx, [rdx + 8388736]
	shr edi, 8
	and edi, 16711935
	add edi, eax
	add edi, 8388736
	shr edi, 8
	and edi, 16711935
	shr ecx, 8
	and ecx, 16711935
	lea eax, [rcx + rdx]
	add eax, 8388736
	and eax, 4278255360
	add eax, esi
	add eax, edi
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size sample_image_supersampled, . - sample_image_supersampled
.endif

// Produces one row of a scaled image by blending source pixels.
.ifndef FROM_C_scale_image_row_filtered
	.section .text.scale_image_row_filtered,"ax",@progbits
	.globl scale_image_row_filtered
	.type scale_image_row_filtered,@function
scale_image_row_filtered:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov r9d, dword ptr [rdi + 64]
	cmp r9d, 2
	jl .Lc7a30
	movss xmm0, dword ptr [rdi + 36]
	cvtsi2ss xmm1, edx
	cvtsi2ss xmm2, r9d
	movss xmm4, dword ptr [rdi + 44]
	mov rax, qword ptr [rdi]
	movss xmm5, dword ptr [rdi + 60]
	addss xmm5, dword ptr [rip + int_16c684]
	movss xmm6, dword ptr [rdi + 52]
	movsxd rdx, dword ptr [rdi + 16]
	mov r10d, r9d
	and r10d, 2147483646
	movaps xmmword ptr [rbp - 64], xmm2
	movsldup xmm7, xmm2
	movaps xmmword ptr [rbp - 80], xmm1
	movsldup xmm8, xmm1
	movaps xmmword ptr [rbp - 96], xmm0
	movsldup xmm9, xmm0
	movsldup xmm10, xmm4
	movsldup xmm11, xmm6
	movsldup xmm2, xmm5
	movq xmm0, rdx
	pshufd xmm3, xmm0, 68
	mov r11d, r9d
	shr r11d
	and r11d, 1073741823
	shl r11, 4
	movaps xmm14, xmmword ptr [rip + block_16b7d0]
	xor ebx, ebx
	movaps xmm15, xmmword ptr [rip + block_16c210]
	movdqa xmm1, xmmword ptr [rip + block_16b210]
	.byte 0x66,0x90
.Lc77c0:
	cvtdq2ps xmm0, xmm14
	addps xmm0, xmm15
	divps xmm0, xmm7
	addps xmm0, xmm8
	mulps xmm0, xmm9
	addps xmm0, xmm10
	movaps xmm12, xmm2
	minps xmm12, xmm0
	cmpltps xmm0, xmm11
	blendvps xmm12, xmm11, xmm0
	cvttps2dq xmm0, xmm12
	movdqa xmm12, xmm3
	psrlq xmm12, 32
	pmovsxdq xmm0, xmm0
	pmuludq xmm12, xmm0
	movdqa xmm13, xmm3
	pmuludq xmm13, xmm0
	psrlq xmm0, 32
	pmuludq xmm0, xmm3
	paddq xmm0, xmm12
	psllq xmm0, 32
	paddq xmm0, xmm13
	psllq xmm0, 2
	movq xmm12, rax
	pshufd xmm12, xmm12, 68
	paddq xmm12, xmm0
	movdqa xmmword ptr [rbp + rbx - 160], xmm12
	paddd xmm14, xmm1
	add rbx, 16
	cmp r11, rbx
	jne .Lc77c0
	cmp r10, r9
	movaps xmm7, xmmword ptr [rbp - 96]
	movaps xmm8, xmmword ptr [rbp - 80]
	movaps xmm9, xmmword ptr [rbp - 64]
	je .Lc78d6
	movss xmm0, dword ptr [rip + int_16c700]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc7880:
	xorps xmm1, xmm1
	cvtsi2ss xmm1, r10d
	addss xmm1, xmm0
	divss xmm1, xmm9
	addss xmm1, xmm8
	mulss xmm1, xmm7
	addss xmm1, xmm4
	movaps xmm2, xmm5
	minss xmm2, xmm1
	cmpltss xmm1, xmm6
	movaps xmm3, xmm1
	andnps xmm3, xmm2
	andps xmm1, xmm6
	orps xmm1, xmm3
	cvttss2si r11d, xmm1
	movsxd r11, r11d
	imul r11, rdx
	lea r11, [rax + 4*r11]
	mov qword ptr [rbp + 8*r10 - 160], r11
	inc r10
	cmp r9, r10
	jne .Lc7880
.Lc78d6:
	mov r10d, r9d
	imul r10d, r10d
	lea eax, [r10 + 65535]
	xor edx, edx
	div r10d
	test ecx, ecx
	jle .Lc7c52
	shr r10d
	movd xmm0, r10d
	pshuflw xmm0, xmm0, 0
	pshufd xmm0, xmm0, 0
	movd xmm1, eax
	pshuflw xmm1, xmm1, 0
	pshufd xmm1, xmm1, 0
	movsxd rdx, dword ptr [rdi + 120]
	movsxd rax, esi
	sub rax, rdx
	imul rax, r9
	shl rax, 2
	add rax, qword ptr [rdi + 72]
	mov ecx, ecx
	xor edx, edx
	jmp .Lc7952
	nop dword ptr [rax]
.Lc7930:
	pmulhuw xmm2, xmm1
	packuswb xmm2, xmm2
	movd dword ptr [r8 + 4*rdx], xmm2
	inc rdx
	movsxd r9, dword ptr [rdi + 64]
	lea rax, [rax + 4*r9]
	cmp rdx, rcx
	je .Lc7c52
.Lc7952:
	movdqa xmm2, xmm0
	test r9d, r9d
	jle .Lc7930
	mov esi, r9d
	mov r10d, esi
	and r10d, 3
	mov r11d, esi
	and r11d, 2147483644
	xor ebx, ebx
	movdqa xmm2, xmm0
	jmp .Lc7988
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc7980:
	inc rbx
	cmp rbx, rsi
	je .Lc7930
.Lc7988:
	mov r14, qword ptr [rbp + 8*rbx - 160]
	xor r15d, r15d
	cmp r9d, 4
	jb .Lc79f8
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lc79a0:
	movsxd r12, dword ptr [rax + 4*r15]
	movd xmm3, dword ptr [r14 + 4*r12]
	pmovzxbw xmm3, xmm3
	paddw xmm3, xmm2
	movsxd r12, dword ptr [rax + 4*r15 + 4]
	movd xmm2, dword ptr [r14 + 4*r12]
	pmovzxbw xmm2, xmm2
	movsxd r12, dword ptr [rax + 4*r15 + 8]
	movd xmm4, dword ptr [r14 + 4*r12]
	pmovzxbw xmm4, xmm4
	paddw xmm4, xmm2
	paddw xmm4, xmm3
	movsxd r12, dword ptr [rax + 4*r15 + 12]
	movd xmm2, dword ptr [r14 + 4*r12]
	pmovzxbw xmm2, xmm2
	paddw xmm2, xmm4
	add r15, 4
	cmp r11, r15
	jne .Lc79a0
.Lc79f8:
	test r10, r10
	je .Lc7980
	lea r15, [rax + 4*r15]
	xor r12d, r12d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc7a10:
	movsxd r13, dword ptr [r15 + 4*r12]
	movd xmm3, dword ptr [r14 + 4*r13]
	pmovzxbw xmm3, xmm3
	paddw xmm2, xmm3
	inc r12
	cmp r10, r12
	jne .Lc7a10
	jmp .Lc7980
.Lc7a30:
	test ecx, ecx
	jle .Lc7c52
	cvtsi2ss xmm0, edx
	movss xmm1, dword ptr [rip + int_16c700]
	addss xmm0, xmm1
	mulss xmm0, dword ptr [rdi + 36]
	addss xmm0, dword ptr [rdi + 44]
	addss xmm0, dword ptr [rip + int_16c744]
	roundss xmm2, xmm0, 9
	mov rdx, qword ptr [rdi]
	movss xmm3, dword ptr [rdi + 52]
	movss xmm4, dword ptr [rdi + 60]
	addss xmm4, dword ptr [rip + int_16c684]
	movaps xmm5, xmm4
	minss xmm5, xmm2
	movaps xmm6, xmm2
	cmpltss xmm6, xmm3
	movaps xmm7, xmm6
	andnps xmm7, xmm5
	andps xmm6, xmm3
	orps xmm6, xmm7
	cvttss2si eax, xmm6
	cdqe
	movsxd r9, dword ptr [rdi + 16]
	imul rax, r9
	lea rax, [rdx + 4*rax]
	subss xmm0, xmm2
	addss xmm2, dword ptr [rip + int_16c594]
	minss xmm4, xmm2
	cmpltss xmm2, xmm3
	movaps xmm5, xmm2
	andnps xmm5, xmm4
	andps xmm2, xmm3
	orps xmm2, xmm5
	cvttss2si r10d, xmm2
	movsxd r10, r10d
	imul r10, r9
	lea rdx, [rdx + 4*r10]
	mulss xmm0, dword ptr [rip + int_16c54c]
	addss xmm0, xmm1
	cvttss2si r9d, xmm0
	movd xmm0, r9d
	pshuflw xmm0, xmm0, 0
	pshufd xmm0, xmm0, 0
	sub esi, dword ptr [rdi + 120]
	movsxd rsi, esi
	lea r9, [rsi + rsi]
	add r9, qword ptr [rdi + 96]
	shl rsi, 3
	add rsi, qword ptr [rdi + 72]
	mov ecx, ecx
	xor edi, edi
	xorps xmm1, xmm1
	movdqa xmm2, xmmword ptr [rip + windows_graphics_block_16b850]
	movdqa xmm3, xmmword ptr [rip + windows_graphics_block_16b240]
	jmp .Lc7b43
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc7b30:
	movd dword ptr [r8 + 4*rdi], xmm4
.Lc7b36:
	add rdi, 2
	cmp rdi, rcx
	jae .Lc7c52
.Lc7b43:
	lea r10, [rsi + 8*rdi]
	lea r11, [r9 + 2*rdi]
	lea rbx, [rdi + 1]
	xor r14d, r14d
	cmp rbx, rcx
	setb r14b
	movzx ebx, word ptr [r9 + 2*rdi]
	movd xmm4, ebx
	pshuflw xmm5, xmm4, 0
	movzx r11d, word ptr [r11 + 2*r14]
	movd xmm4, r11d
	pshuflw xmm4, xmm4, 0
	punpcklqdq xmm5, xmm4
	movsxd r11, dword ptr [rsi + 8*rdi]
	movsxd rbx, dword ptr [r10 + 8*r14]
	movd xmm6, dword ptr [rax + 4*r11]
	pinsrd xmm6, dword ptr [rax + 4*rbx], 1
	movsxd r15, dword ptr [rsi + 8*rdi + 4]
	movsxd r10, dword ptr [r10 + 8*r14 + 4]
	movd xmm4, dword ptr [rax + 4*r15]
	pinsrd xmm4, dword ptr [rax + 4*r10], 1
	pmovzxbw xmm7, xmm6
	pmovzxbw xmm8, xmm4
	psubw xmm8, xmm7
	pxor xmm4, xmm4
	punpcklbw xmm4, xmm6
	pmullw xmm8, xmm5
	paddw xmm4, xmm2
	paddw xmm4, xmm8
	movdqa xmm6, xmm4
	movd xmm7, dword ptr [rdx + 4*r11]
	pinsrd xmm7, dword ptr [rdx + 4*rbx], 1
	psrlw xmm6, 8
	movd xmm8, dword ptr [rdx + 4*r15]
	pinsrd xmm8, dword ptr [rdx + 4*r10], 1
	pmovzxbw xmm9, xmm7
	pmovzxbw xmm8, xmm8
	psubw xmm8, xmm9
	pxor xmm9, xmm9
	punpcklbw xmm9, xmm7
	pmullw xmm8, xmm5
	paddw xmm9, xmm2
	paddw xmm9, xmm8
	psrlw xmm9, 8
	psubw xmm9, xmm6
	pmullw xmm9, xmm0
	pand xmm4, xmm3
	paddw xmm4, xmm2
	paddw xmm4, xmm9
	psrlw xmm4, 8
	packuswb xmm4, xmm1
	jae .Lc7b30
	movq qword ptr [r8 + 4*rdi], xmm4
	jmp .Lc7b36
.Lc7c52:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size scale_image_row_filtered, . - scale_image_row_filtered
.endif

// Returns the table of exported GDI+ text functions.
.ifndef FROM_C_get_gdiplus_text_export_table
	.section .text.get_gdiplus_text_export_table,"ax",@progbits
	.globl get_gdiplus_text_export_table
	.type get_gdiplus_text_export_table,@function
get_gdiplus_text_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_graphics_pointer_1f30c0]
	pop rbp
	ret
	int3
	lea rax, [rip + create_font_family_from_name]
	jmp inside_434d7
	lea rax, [rip + delete_font_family]
	jmp inside_434d7
	.size get_gdiplus_text_export_table, . - get_gdiplus_text_export_table
.endif

// Creates a GDI+ font from a family, size and style.
.ifndef FROM_C_GdipCreateFont
	.section .text.GdipCreateFont,"ax",@progbits
	.globl GdipCreateFont
	.type GdipCreateFont,@function
GdipCreateFont:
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
	mov ebx, 2
	test rcx, rcx
	je .Lc80b3
	mov r13d, r9d
	mov r12d, r8d
	mov r14, rcx
	movss dword ptr [rbp - 228], xmm1
	mov rdi, rcx
	call is_gdiplus_object_readable
	test al, al
	je .Lc80b3
	xorps xmm0, xmm0
	movss xmm1, dword ptr [rbp - 228]
	ucomiss xmm1, xmm0
	jbe .Lc80b3
	cmp dword ptr [r14], 1447514119
	jne .Lc80b3
	mov edi, 712
	call operator_new
	mov r15, rax
	xor ecx, ecx
	mov dword ptr [rax + 8], ecx
	mov qword ptr [rax + 16], rcx
	mov dword ptr [rax + 23], ecx
	mov byte ptr [rax + 27], -1
	movsd xmm0, qword ptr [rip + long_16b980]
	movsd qword ptr [rax + 32], xmm0
	mov byte ptr [rax + 40], cl
	mov word ptr [rax + 42], 400
	mov dword ptr [rax + 44], ecx
	mov byte ptr [rax + 48], cl
	mov dword ptr [rax + 49], 2
	mov al, 1
	mov byte ptr [r15 + 53], al
	mov qword ptr [r15 + 64], rcx
	mov byte ptr [r15 + 72], cl
	mov qword ptr [r15 + 76], rcx
	mov byte ptr [r15 + 84], cl
	mov byte ptr [r15 + 96], cl
	mov qword ptr [r15 + 88], rcx
	mov byte ptr [r15 + 108], cl
	mov qword ptr [r15 + 100], rcx
	mov byte ptr [r15 + 120], cl
	mov qword ptr [r15 + 112], rcx
	mov qword ptr [r15 + 124], rcx
	mov byte ptr [r15 + 132], cl
	mov word ptr [r15 + 136], 0
	mov byte ptr [r15 + 138], cl
	mov qword ptr [r15 + 140], rcx
	mov dword ptr [r15 + 54], ecx
	mov dword ptr [r15 + 57], ecx
	mov byte ptr [r15 + 148], al
	mov qword ptr [r15 + 152], rcx
	mov byte ptr [r15 + 160], al
	mov qword ptr [r15 + 164], rcx
	mov byte ptr [r15 + 172], al
	mov qword ptr [r15 + 176], rcx
	mov byte ptr [r15 + 184], al
	mov qword ptr [r15 + 188], rcx
	mov byte ptr [r15 + 196], al
	mov qword ptr [r15 + 200], rcx
	mov byte ptr [r15 + 208], al
	mov qword ptr [r15 + 212], rcx
	mov byte ptr [r15 + 220], al
	mov qword ptr [r15 + 224], rcx
	mov byte ptr [r15 + 232], al
	mov byte ptr [r15 + 244], cl
	mov qword ptr [r15 + 236], rcx
	mov byte ptr [r15 + 256], cl
	mov qword ptr [r15 + 248], rcx
	mov byte ptr [r15 + 268], cl
	mov qword ptr [r15 + 260], rcx
	mov byte ptr [r15 + 280], cl
	mov qword ptr [r15 + 272], rcx
	movaps xmm0, xmmword ptr [rip + block_16b830]
	movups xmmword ptr [r15 + 284], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [r15 + 300], xmm0
	movabs rdx, 72340172821233664
	mov qword ptr [r15 + 316], rdx
	mov qword ptr [r15 + 324], rcx
	mov byte ptr [r15 + 332], al
	mov qword ptr [r15 + 336], rcx
	mov byte ptr [r15 + 344], al
	mov qword ptr [r15 + 348], rcx
	mov byte ptr [r15 + 356], al
	mov qword ptr [r15 + 360], rcx
	mov byte ptr [r15 + 368], al
	movups xmmword ptr [r15 + 372], xmm0
	movups xmmword ptr [r15 + 424], xmm0
	movups xmmword ptr [r15 + 408], xmm0
	movups xmmword ptr [r15 + 392], xmm0
	mov dword ptr [r15 + 440], 1065353216
	mov byte ptr [r15 + 452], cl
	mov qword ptr [r15 + 444], rcx
	mov byte ptr [r15 + 488], cl
	movups xmmword ptr [r15 + 472], xmm0
	movups xmmword ptr [r15 + 456], xmm0
	movsd xmm1, qword ptr [rip + block_16c170]
	movsd qword ptr [r15 + 492], xmm1
	mov qword ptr [r15 + 500], rcx
	mov byte ptr [r15 + 508], cl
	mov byte ptr [r15 + 512], cl
	mov qword ptr [r15 + 516], rcx
	mov qword ptr [r15 + 576], rcx
	movups xmmword ptr [r15 + 560], xmm0
	movups xmmword ptr [r15 + 544], xmm0
	movups xmmword ptr [r15 + 528], xmm0
	movaps xmm1, xmmword ptr [rip + block_16bba0]
	movups xmmword ptr [r15 + 584], xmm1
	mov dword ptr [r15 + 600], ecx
	mov byte ptr [r15 + 604], cl
	mov dword ptr [r15 + 608], ecx
	mov byte ptr [r15 + 612], cl
	mov byte ptr [r15 + 624], cl
	mov qword ptr [r15 + 616], rcx
	movups xmmword ptr [r15 + 641], xmm0
	movups xmmword ptr [r15 + 632], xmm0
	mov qword ptr [r15 + 695], rcx
	movups xmmword ptr [r15 + 680], xmm0
	movups xmmword ptr [r15 + 664], xmm0
	cmp r13d, 3
	je .Lc801d
	movss xmm0, dword ptr [rbp - 228]
	jmp .Lc8035
.Lc801d:
	movss xmm0, dword ptr [rbp - 228]
	mulss xmm0, dword ptr [rip + windows_graphics_int_16c970]
	divss xmm0, dword ptr [rip + int_16c710]
.Lc8035:
	mov rcx, qword ptr [rbp + 48]
	movss dword ptr [r15 + 28], xmm0
	mov dx, 700
	test r12b, al
	jne .Lc804d
	movzx edx, word ptr [r14 + 4]
.Lc804d:
	mov word ptr [r15 + 42], dx
	shr r12b
	and r12b, 1
	mov byte ptr [r15 + 45], r12b
	mov al, byte ptr [r14 + 7]
	mov byte ptr [r15 + 46], al
	mov al, byte ptr [r14 + 8]
	mov byte ptr [r15 + 44], al
	xor eax, eax
	cmp byte ptr [r14 + 6], 0
	sete al
	lea rdx, [rip + data_16d2d0]
	movss xmm0, dword ptr [rdx + 4*rax]
	movss dword ptr [r15 + 704], xmm0
	test rcx, rcx
	je .Lc809f
	mov dword ptr [r15], 1447514118
	mov qword ptr [rcx], r15
	xor ebx, ebx
	jmp .Lc80b3
.Lc809f:
	mov rdi, r15
	add rdi, 8
	call destroy_text_rasterizer
	mov rdi, r15
	call operator_delete
.Lc80b3:
	mov eax, ebx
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
	int3
	lea rax, [rip + delete_gdiplus_font]
	jmp inside_434d7
	.size GdipCreateFont, . - GdipCreateFont
.endif

// Allocates a string format with default settings.
.ifndef FROM_C_GdipCreateStringFormat
	.section .text.GdipCreateStringFormat,"ax",@progbits
	.globl GdipCreateStringFormat
	.type GdipCreateStringFormat,@function
GdipCreateStringFormat:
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
	mov rbx, r8
	mov r14d, ecx
	mov edi, 20
	call operator_new
	mov qword ptr [rax + 4], 0
	mov dword ptr [rax + 16], 1
	mov dword ptr [rax + 12], r14d
	test rbx, rbx
	je .Lc8199
	mov dword ptr [rax], 1447514120
	mov qword ptr [rbx], rax
	xor eax, eax
	jmp .Lc81a6
.Lc8199:
	mov rdi, rax
	call operator_delete
	mov eax, 2
.Lc81a6:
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
	lea rax, [rip + delete_string_format]
	jmp inside_434d7
	lea rax, [rip + set_string_alignment]
	jmp inside_434d7
	lea rax, [rip + set_line_alignment]
	jmp inside_434d7
	lea rax, [rip + set_string_format_flags]
	jmp inside_434d7
	lea rax, [rip + set_string_trimming]
	jmp inside_434d7
	.size GdipCreateStringFormat, . - GdipCreateStringFormat
.endif

// Table entry that forwards GdipDrawString to the common trampoline.
.ifndef FROM_C_GdipDrawString
	.section .text.GdipDrawString,"ax",@progbits
	.globl GdipDrawString
	.type GdipDrawString,@function
GdipDrawString:
	lea rax, [rip + layout_and_draw_string]
	jmp call_function_with_windows_args
	.size GdipDrawString, . - GdipDrawString
.endif

// Table entry that forwards GdipMeasureString to the common trampoline.
.ifndef FROM_C_GdipMeasureString
	.section .text.GdipMeasureString,"ax",@progbits
	.globl GdipMeasureString
	.type GdipMeasureString,@function
GdipMeasureString:
	lea rax, [rip + inside_ca38c]
	jmp call_function_with_windows_args
	.size GdipMeasureString, . - GdipMeasureString
.endif

// Makes a font family, guessing weight and kind from words in the name.
.ifndef FROM_C_create_font_family_from_name
	.section .text.create_font_family_from_name,"ax",@progbits
	.globl create_font_family_from_name
	.type create_font_family_from_name,@function
create_font_family_from_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15d, 2
	test rdi, rdi
	je .Lc83f7
	mov rbx, rdx
	test rdx, rdx
	je .Lc83f7
	mov r14, rdi
	mov qword ptr [rbx], 0
	lea rsi, [rip + aMdl]
	call family_name_contains
	mov r15d, 14
	test al, al
	jne .Lc83f7
	lea rsi, [rip + aIcons_0]
	mov rdi, r14
	call family_name_contains
	test al, al
	jne .Lc83f7
	lea rsi, [rip + aSymbol]
	mov rdi, r14
	call family_name_contains
	test al, al
	jne .Lc83f7
	lea rsi, [rip + aEmoji]
	mov rdi, r14
	call family_name_contains
	test al, al
	jne .Lc83f7
	call ensure_font_weights_loaded
	mov edi, 12
	call operator_new
	mov r15, rax
	lea rsi, [rip + aSemibold]
	mov rdi, r14
	call family_name_contains
	mov r12w, 600
	test al, al
	jne .Lc8348
	lea rsi, [rip + aDemi]
	mov rdi, r14
	call family_name_contains
	test al, al
	jne .Lc8348
	lea rsi, [rip + aBold]
	mov rdi, r14
	call family_name_contains
	mov r12w, 700
	test al, al
	jne .Lc8348
	lea rsi, [rip + aBlack]
	mov rdi, r14
	call family_name_contains
	test al, al
	mov eax, 700
	mov r12d, 400
	cmovne r12d, eax
.Lc8348:
	mov word ptr [r15 + 4], r12w
	lea rsi, [rip + aImpact]
	mov rdi, r14
	call family_name_contains
	test al, al
	jne .Lc8399
	lea rsi, [rip + aHaettenschweil]
	mov rdi, r14
	call family_name_contains
	test al, al
	jne .Lc8399
	lea rsi, [rip + aAnton]
	mov rdi, r14
	call family_name_contains
	test al, al
	jne .Lc8399
	lea rsi, [rip + aBebas]
	mov rdi, r14
	call family_name_contains
	test al, al
	je .Lc8403
.Lc8399:
	mov byte ptr [r15 + 8], 1
.Lc839e:
	mov word ptr [r15 + 4], 700
	mov al, 1
.Lc83a7:
	mov byte ptr [r15 + 6], al
	lea rsi, [rip + aConsol]
	mov rdi, r14
	call family_name_contains
	mov r12b, 1
	test al, al
	jne .Lc83e6
	lea rsi, [rip + aMono]
	mov rdi, r14
	call family_name_contains
	test al, al
	jne .Lc83e6
	lea rsi, [rip + aCourier]
	mov rdi, r14
	call family_name_contains
	mov r12d, eax
.Lc83e6:
	mov byte ptr [r15 + 7], r12b
	mov dword ptr [r15], 1447514119
	mov qword ptr [rbx], r15
	xor r15d, r15d
.Lc83f7:
	mov eax, r15d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lc8403:
	lea rsi, [rip + aLeagueGothic]
	mov rdi, r14
	call family_name_contains
	mov byte ptr [r15 + 8], al
	test al, al
	jne .Lc839e
	lea rsi, [rip + aCondensed]
	mov rdi, r14
	call family_name_contains
	mov ecx, eax
	mov al, 1
	test cl, cl
	jne .Lc83a7
	lea rsi, [rip + aNarrow]
	mov rdi, r14
	call family_name_contains
	jmp .Lc83a7
	.size create_font_family_from_name, . - create_font_family_from_name
.endif

// Accepts deletion of a font family object.
.ifndef FROM_C_delete_font_family
	.section .text.delete_font_family,"ax",@progbits
	.globl delete_font_family
	.type delete_font_family,@function
delete_font_family:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, 2
	test rdi, rdi
	je .Lc84c9
	mov r14, rdi
	call is_gdiplus_object_readable
	test al, al
	je .Lc84c9
	cmp dword ptr [r14], 1447514119
	jne .Lc84c9
	mov rdi, r14
	call operator_delete
	xor ebx, ebx
.Lc84c9:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size delete_font_family, . - delete_font_family
.endif

// Deletes a font and its glyph rendering state.
.ifndef FROM_C_delete_gdiplus_font
	.section .text.delete_gdiplus_font,"ax",@progbits
	.globl delete_gdiplus_font
	.type delete_gdiplus_font,@function
delete_gdiplus_font:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, 2
	test rdi, rdi
	je .Lc8510
	mov r14, rdi
	call is_gdiplus_object_readable
	test al, al
	je .Lc8510
	cmp dword ptr [r14], 1447514118
	jne .Lc8510
	mov dword ptr [r14], 0
	lea rdi, [r14 + 8]
	call destroy_text_rasterizer
	mov rdi, r14
	call operator_delete
	xor ebx, ebx
.Lc8510:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size delete_gdiplus_font, . - delete_gdiplus_font
.endif

// Accepts deletion of a string format.
.ifndef FROM_C_delete_string_format
	.section .text.delete_string_format,"ax",@progbits
	.globl delete_string_format
	.type delete_string_format,@function
delete_string_format:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, 2
	test rdi, rdi
	je .Lc8547
	mov r14, rdi
	call is_gdiplus_object_readable
	test al, al
	je .Lc8547
	cmp dword ptr [r14], 1447514120
	jne .Lc8547
	mov rdi, r14
	call operator_delete
	xor ebx, ebx
.Lc8547:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size delete_string_format, . - delete_string_format
.endif

// Sets the horizontal alignment of a string format.
.ifndef FROM_C_set_string_alignment
	.section .text.set_string_alignment,"ax",@progbits
	.globl set_string_alignment
	.type set_string_alignment,@function
set_string_alignment:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, 2
	test rdi, rdi
	je .Lc8580
	mov r14d, esi
	mov r15, rdi
	call is_gdiplus_object_readable
	test al, al
	je .Lc8580
	cmp dword ptr [r15], 1447514120
	jne .Lc8580
	mov dword ptr [r15 + 4], r14d
	xor ebx, ebx
.Lc8580:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_string_alignment, . - set_string_alignment
.endif

// Sets the vertical alignment of a string format.
.ifndef FROM_C_set_line_alignment
	.section .text.set_line_alignment,"ax",@progbits
	.globl set_line_alignment
	.type set_line_alignment,@function
set_line_alignment:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, 2
	test rdi, rdi
	je .Lc85bf
	mov r14d, esi
	mov r15, rdi
	call is_gdiplus_object_readable
	test al, al
	je .Lc85bf
	cmp dword ptr [r15], 1447514120
	jne .Lc85bf
	mov dword ptr [r15 + 8], r14d
	xor ebx, ebx
.Lc85bf:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_line_alignment, . - set_line_alignment
.endif

// Sets the flags of a string format.
.ifndef FROM_C_set_string_format_flags
	.section .text.set_string_format_flags,"ax",@progbits
	.globl set_string_format_flags
	.type set_string_format_flags,@function
set_string_format_flags:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, 2
	test rdi, rdi
	je .Lc85fe
	mov r14d, esi
	mov r15, rdi
	call is_gdiplus_object_readable
	test al, al
	je .Lc85fe
	cmp dword ptr [r15], 1447514120
	jne .Lc85fe
	mov dword ptr [r15 + 12], r14d
	xor ebx, ebx
.Lc85fe:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_string_format_flags, . - set_string_format_flags
.endif

// Sets the trimming mode of a string format.
.ifndef FROM_C_set_string_trimming
	.section .text.set_string_trimming,"ax",@progbits
	.globl set_string_trimming
	.type set_string_trimming,@function
set_string_trimming:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, 2
	test rdi, rdi
	je .Lc863d
	mov r14d, esi
	mov r15, rdi
	call is_gdiplus_object_readable
	test al, al
	je .Lc863d
	cmp dword ptr [r15], 1447514120
	jne .Lc863d
	mov dword ptr [r15 + 16], r14d
	xor ebx, ebx
.Lc863d:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_string_trimming, . - set_string_trimming
.endif

// Core of drawing and measuring a string: wraps, aligns and renders it.
.ifndef FROM_C_layout_and_draw_string
	.section .text.layout_and_draw_string,"ax",@progbits
	.globl layout_and_draw_string
	.type layout_and_draw_string,@function
layout_and_draw_string:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2216
	mov r12, r9
	mov qword ptr [rbp - 48], r8
	mov r13, rcx
	mov ebx, edx
	mov qword ptr [rbp - 80], rsi
	test rdi, rdi
	je .Lc868e
	mov r14, rdi
	call is_gdiplus_object_readable
	test al, al
	je .Lc868e
	xor eax, eax
	cmp dword ptr [r14], 1447514113
	cmove rax, r14
	jmp .Lc8690
.Lc868e:
	xor eax, eax
.Lc8690:
	mov qword ptr [rbp - 56], rax
	mov r14, qword ptr [rbp + 16]
	test r13, r13
	je .Lc86ba
	mov rdi, r13
	call is_gdiplus_object_readable
	test al, al
	je .Lc86ba
	xor r15d, r15d
	cmp dword ptr [r13], 1447514118
	cmove r15, r13
	jmp .Lc86bd
.Lc86ba:
	xor r15d, r15d
.Lc86bd:
	test r14, r14
	je .Lc86de
	mov rdi, r14
	call is_gdiplus_object_readable
	test al, al
	je .Lc86de
	xor r13d, r13d
	cmp dword ptr [r14], 1447514117
	cmove r13, r14
	jmp .Lc86e1
.Lc86de:
	xor r13d, r13d
.Lc86e1:
	test r12, r12
	mov r14, qword ptr [rbp - 48]
	je .Lc8706
	mov rdi, r12
	call is_gdiplus_object_readable
	test al, al
	je .Lc8706
	xor ecx, ecx
	cmp dword ptr [r12], 1447514120
	cmove rcx, r12
	jmp .Lc8708
.Lc8706:
	xor ecx, ecx
.Lc8708:
	mov eax, 2
	test r14, r14
	je .Lc8e94
	mov rdx, qword ptr [rbp - 80]
	test rdx, rdx
	je .Lc8e94
	cmp qword ptr [rbp - 56], 0
	je .Lc8e94
	test r15, r15
	je .Lc8e94
	test r13, r13
	je .Lc8e94
	mov qword ptr [rbp - 88], r13
	test rcx, rcx
	lea rax, [rip + windows_graphics_data_1bc040]
	cmovne rax, rcx
	mov qword ptr [rbp - 136], rax
	test ebx, ebx
	jns .Lc8771
	mov ebx, 4294967295
	mov rax, rdx
.Lc8765:
	inc ebx
	cmp word ptr [rax], 0
	lea rax, [rax + 2]
	jne .Lc8765
.Lc8771:
	lea rsi, [rbp - 384]
	mov qword ptr [rsi], rdx
	mov dword ptr [rsi + 8], ebx
	lea rdi, [rbp - 1232]
	call set_layout_line_text
	lea r14, [rbp - 432]
	lea r13, [r15 + 8]
	movss xmm1, dword ptr [r15 + 28]
	mulss xmm1, dword ptr [rip + windows_graphics_int_16c80c]
	mov rax, qword ptr [rbp - 48]
	movss xmm0, dword ptr [rax + 8]
	movaps xmmword ptr [rbp - 256], xmm1
	addss xmm1, xmm1
	movaps xmm2, xmm0
	subss xmm2, xmm1
	xorps xmm1, xmm1
	cmpnltss xmm1, xmm0
	andnps xmm1, xmm2
	movaps xmmword ptr [rbp - 128], xmm1
	cmp ebx, 3
	jg .Lc88f7
	cmp byte ptr [rbp - 416], 0
	je .Lc88f7
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jbe .Lc88f7
	mov ecx, dword ptr [rbp - 424]
	cmp ecx, 7
	jl .Lc88f7
	mov rax, qword ptr [rbp - 432]
	cmp word ptr [rax], 84
	jne .Lc88f7
	cmp word ptr [rax + 10], 43
	jne .Lc88f7
	xor eax, eax
.Lc881c:
	mov rsi, qword ptr [rbp - 432]
	lea ebx, [rax + 1]
	movsxd rdx, eax
	movzx edi, word ptr [rsi + 2*rdx]
	lea edx, [rdi - 55296]
	cmp edx, 1023
	movss dword ptr [rbp - 80], xmm1
	ja .Lc886c
	cmp ebx, ecx
	jge .Lc886c
	movsxd rcx, ebx
	movzx ecx, word ptr [rsi + 2*rcx]
	mov esi, ecx
	and esi, 64512
	cmp esi, 56320
	jne .Lc886c
	shl edx, 10
	add eax, 2
	lea edi, [rdx + rcx]
	add edi, 9216
	mov ebx, eax
.Lc886c:
	mov rsi, r13
	call measure_glyph_advance
	mulss xmm0, dword ptr [r15 + 704]
	movss xmm1, dword ptr [rbp - 80]
	addss xmm1, xmm0
	mov ecx, dword ptr [rbp - 424]
	mov eax, ebx
	cmp ebx, ecx
	jl .Lc881c
	mov rax, qword ptr [rbp - 48]
	movss xmm0, dword ptr [rax + 8]
	ucomiss xmm1, dword ptr [rbp - 128]
	jbe .Lc88f7
	movss xmm1, dword ptr [r15 + 28]
	mulss xmm1, dword ptr [rip + int_16c5ec]
	ucomiss xmm1, xmm0
	jbe .Lc88f7
	call get_glyph_cache
	mov rax, qword ptr [rbp - 88]
	mov edi, dword ptr [rax + 4]
	call premultiply_color_by_alpha
	lea r8, [rbp - 2256]
	mov dword ptr [r8], eax
	xorps xmm0, xmm0
	movups xmmword ptr [r8 + 8], xmm0
	mov qword ptr [r8 + 24], 0
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r14
	mov rdx, r15
	mov rcx, qword ptr [rbp - 48]
	call draw_string_line
	jmp .Lc8e92
.Lc88f7:
	movaps xmm1, xmmword ptr [rbp - 128]
	xorps xmm2, xmm2
	cmpleps xmm1, xmm2
	cmpltps xmm2, xmm0
	andps xmm2, xmm1
	movd eax, xmm2
	test al, 1
	jne .Lc8917
	movaps xmm0, xmmword ptr [rbp - 128]
	jmp .Lc891f
.Lc8917:
	movss xmm0, dword ptr [rip + int_16c7c0]
.Lc891f:
	lea rcx, [rbp - 2256]
	mov rdi, r14
	mov rsi, r15
	mov rbx, qword ptr [rbp - 136]
	mov rdx, rbx
	call wrap_string_into_lines
	mov r12d, eax
	movss xmm0, dword ptr [r15 + 28]
	movss xmm2, dword ptr [rip + int_16c5f0]
	movss dword ptr [rbp - 60], xmm0
	mulss xmm2, xmm0
	mov rcx, qword ptr [rbp - 48]
	movss xmm0, dword ptr [rcx + 12]
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	movss dword ptr [rbp - 140], xmm2
	mulss xmm1, xmm2
	subss xmm0, xmm1
	mov eax, dword ptr [rbx + 8]
	movaps xmm1, xmm0
	cmp eax, 2
	je .Lc8983
	xorps xmm1, xmm1
.Lc8983:
	cmp eax, 1
	jne .Lc8993
	mulss xmm0, dword ptr [rip + int_16c700]
	movaps xmm1, xmm0
.Lc8993:
	addss xmm1, dword ptr [rcx + 4]
	movaps xmmword ptr [rbp - 192], xmm1
	movaps xmm0, xmmword ptr [rip + block_16c4f0]
	lea rsi, [rbp - 336]
	movaps xmmword ptr [rsi], xmm0
	mov rax, qword ptr [rbp - 56]
	movss xmm0, dword ptr [rax + 56]
	movss dword ptr [rsi + 16], xmm0
	movss dword ptr [rsi + 20], xmm0
	lea rdx, [rax + 32]
	lea r14, [rbp - 112]
	mov rdi, r14
	call multiply_affine_transforms
	movss xmm0, dword ptr [r14 + 4]
	xor eax, eax
	mov qword ptr [rbp - 176], rax
	ucomiss xmm0, dword ptr [rip + int_16c598]
	jne .Lc8a1f
	jp .Lc8a1f
	movss xmm1, dword ptr [rbp - 104]
	xorps xmm0, xmm0
	ucomiss xmm1, xmm0
	jne .Lc8a1f
	jp .Lc8a1f
	movss xmm1, dword ptr [rbp - 112]
	ucomiss xmm1, xmm0
	mov eax, 0
	mov rbx, qword ptr [rbp - 48]
	jbe .Lc8a25
	movss xmm0, dword ptr [rbp - 100]
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	seta al
	jmp .Lc8a25
.Lc8a1f:
	xor eax, eax
	mov rbx, qword ptr [rbp - 48]
.Lc8a25:
	mov dword ptr [rbp - 64], eax
	mov rax, qword ptr [rbp - 88]
	mov edi, dword ptr [rax + 4]
	call premultiply_color_by_alpha
	mov dword ptr [rbp - 368], eax
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 360], xmm0
	mov qword ptr [rbp - 344], 0
	mov eax, 1048576
	mov qword ptr [rbp - 168], rax
	cmp byte ptr [rbp - 64], 0
	je .Lc8ad2
	movss xmm0, dword ptr [rbx + 8]
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jbe .Lc8ad2
	mov rax, qword ptr [rbp - 136]
	test byte ptr [rax + 13], 64
	jne .Lc8ad2
	movss xmm1, dword ptr [rbx]
	xorps xmm2, xmm2
	mulss xmm2, dword ptr [rbp - 104]
	movss xmm3, dword ptr [rbp - 112]
	movss xmm4, dword ptr [rbp - 96]
	addss xmm0, xmm1
	mulss xmm0, xmm3
	mulss xmm3, xmm1
	addss xmm3, xmm2
	addss xmm3, xmm4
	xorps xmm1, xmm1
	roundss xmm1, xmm3, 9
	cvttss2si eax, xmm1
	mov qword ptr [rbp - 176], rax
	addss xmm0, xmm2
	addss xmm0, xmm4
	roundss xmm0, xmm0, 10
	cvttss2si eax, xmm0
	mov qword ptr [rbp - 168], rax
.Lc8ad2:
	call get_glyph_cache
	test r12d, r12d
	movaps xmm3, xmmword ptr [rbp - 192]
	jle .Lc8e92
	movss xmm0, dword ptr [rbp - 60]
	mulss xmm0, dword ptr [rip + int_16c6f4]
	movss dword ptr [rbp - 60], xmm0
	mov eax, r12d
	mov qword ptr [rbp - 200], rax
	xor eax, eax
	mov qword ptr [rbp - 208], r15
.Lc8b0c:
	test rax, rax
	je .Lc8b2d
	movss xmm0, dword ptr [rbx + 12]
	ucomiss xmm0, dword ptr [rip + int_16c598]
	jbe .Lc8b2d
	addss xmm0, dword ptr [rbx + 4]
	ucomiss xmm3, xmm0
	jae .Lc8e92
.Lc8b2d:
	mov qword ptr [rbp - 160], rax
	mov rax, qword ptr [rbp - 136]
	mov ecx, dword ptr [rax + 4]
	xorps xmm4, xmm4
	movaps xmm1, xmmword ptr [rbp - 256]
	test ecx, ecx
	je .Lc8b4f
	xorps xmm1, xmm1
.Lc8b4f:
	mov rax, qword ptr [rbp - 160]
	shl rax, 4
	movss xmm0, dword ptr [rbx + 8]
	cmpltss xmm4, xmm0
	movaps xmm2, xmm4
	andnps xmm2, xmm1
	andps xmm4, xmmword ptr [rbp - 256]
	orps xmm4, xmm2
	cmp ecx, 2
	je .Lc8b91
	cmp ecx, 1
	jne .Lc8ba1
	subss xmm0, dword ptr [rbp + rax - 2248]
	mulss xmm0, dword ptr [rip + int_16c700]
	jmp .Lc8b9e
.Lc8b91:
	subss xmm0, dword ptr [rbp + rax - 2248]
	subss xmm0, xmm4
.Lc8b9e:
	movaps xmm4, xmm0
.Lc8ba1:
	addss xmm4, dword ptr [rbx]
	movaps xmmword ptr [rbp - 80], xmm4
	lea r14, [rax + rbp]
	add r14, -2256
	mov eax, dword ptr [r14]
	movss xmm0, dword ptr [rbp - 60]
	addss xmm0, xmm3
	movss dword ptr [rbp - 128], xmm0
	movaps xmmword ptr [rbp - 192], xmm3
	mov qword ptr [rbp - 216], r14
.Lc8bd3:
	cmp eax, dword ptr [r14 + 4]
	jge .Lc8c31
	mov rdx, qword ptr [rbp - 432]
	lea ebx, [rax + 1]
	movsxd rcx, eax
	movzx r12d, word ptr [rdx + 2*rcx]
	lea ecx, [r12 - 55296]
	cmp ecx, 1023
	movaps xmm4, xmmword ptr [rbp - 80]
	ja .Lc8c50
	cmp ebx, dword ptr [rbp - 424]
	jge .Lc8c50
	movsxd rsi, ebx
	movzx edx, word ptr [rdx + 2*rsi]
	mov esi, edx
	and esi, 64512
	cmp esi, 56320
	jne .Lc8c50
	shl ecx, 10
	add eax, 2
	lea r12d, [rcx + rdx]
	add r12d, 9216
	jmp .Lc8c4e
.Lc8c31:
	movaps xmm4, xmmword ptr [rbp - 80]
	jne .Lc8e6f
	cmp byte ptr [r14 + 12], 0
	je .Lc8e6f
	inc eax
	mov r12d, 8230
.Lc8c4e:
	mov ebx, eax
.Lc8c50:
	cmp byte ptr [rbp - 64], 0
	je .Lc8d41
	movss xmm1, dword ptr [rbp - 104]
	mulss xmm1, dword ptr [rbp - 128]
	movss xmm0, dword ptr [rbp - 112]
	movss xmm2, dword ptr [rbp - 108]
	movss dword ptr [rbp - 152], xmm2
	movaps xmm2, xmm0
	mulss xmm2, xmm4
	addss xmm2, xmm1
	addss xmm2, dword ptr [rbp - 96]
	movss xmm3, dword ptr [rbp - 100]
	movss xmm1, dword ptr [rbp - 92]
	movss dword ptr [rbp - 148], xmm1
	mulss xmm0, dword ptr [r15 + 704]
	mov edi, r12d
	mov rsi, r13
	movss dword ptr [rbp - 144], xmm3
	movaps xmm1, xmm3
	movss dword ptr [rbp - 88], xmm2
	movaps xmmword ptr [rbp - 80], xmm4
	call get_font_for_weight
	test rax, rax
	je .Lc8e3c
	movss xmm1, dword ptr [rbp - 144]
	mulss xmm1, dword ptr [rbp - 128]
	movss xmm0, dword ptr [rbp - 152]
	mulss xmm0, dword ptr [rbp - 80]
	addss xmm0, xmm1
	movss xmm1, dword ptr [rbp - 148]
	addss xmm1, xmm0
	addss xmm1, dword ptr [rip + int_16c700]
	xorps xmm0, xmm0
	roundss xmm0, xmm1, 9
	xorps xmm1, xmm1
	roundss xmm1, dword ptr [rbp - 88], 9
	cvttss2si edx, xmm1
	cvttss2si ecx, xmm0
	mov rdi, qword ptr [rbp - 56]
	mov rsi, rax
	lea r8, [rbp - 368]
	xor r9d, r9d
	push qword ptr [rbp - 168]
	push qword ptr [rbp - 176]
	call fill_path_with_coverage
	add rsp, 16
	jmp .Lc8e3c
.Lc8d41:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 288], xmm0
	movaps xmmword ptr [rbp - 304], xmm0
	movaps xmmword ptr [rbp - 320], xmm0
	movaps xmmword ptr [rbp - 336], xmm0
	xor eax, eax
	mov qword ptr [rbp - 272], rax
	movss xmm0, dword ptr [r15 + 704]
	movss dword ptr [rbp - 240], xmm0
	mov qword ptr [rbp - 236], rax
	mov dword ptr [rbp - 228], 1065353216
	movss dword ptr [rbp - 224], xmm4
	movss xmm0, dword ptr [rbp - 128]
	movss dword ptr [rbp - 220], xmm0
	lea r15, [rbp - 408]
	mov rdi, r15
	lea rsi, [rbp - 112]
	lea rdx, [rbp - 240]
	call multiply_affine_transforms
	mov edi, r12d
	mov r14, r13
	mov rsi, r13
	mov rdx, r15
	lea r15, [rbp - 336]
	mov rcx, r15
	call draw_glyph
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r15
	lea rdx, [rbp - 368]
	xor ecx, ecx
	call fill_outlines_in_target
	mov rdi, qword ptr [rbp - 288]
	test rdi, rdi
	je .Lc8dfb
	call operator_delete
.Lc8dfb:
	mov rdi, qword ptr [rbp - 312]
	test rdi, rdi
	je .Lc8e13
	mov qword ptr [rbp - 304], rdi
	call operator_delete
.Lc8e13:
	mov rdi, qword ptr [rbp - 336]
	test rdi, rdi
	mov r15, qword ptr [rbp - 208]
	je .Lc8e32
	mov qword ptr [rbp - 328], rdi
	call operator_delete
.Lc8e32:
	mov r13, r14
	mov r14, qword ptr [rbp - 216]
.Lc8e3c:
	mov edi, r12d
	mov rsi, r13
	call measure_glyph_advance
	mulss xmm0, dword ptr [r15 + 704]
	movaps xmm1, xmmword ptr [rbp - 80]
	addss xmm1, xmm0
	movaps xmmword ptr [rbp - 80], xmm1
	call yield_if_running_too_long
	mov eax, ebx
	movaps xmm3, xmmword ptr [rbp - 192]
	jmp .Lc8bd3
.Lc8e6f:
	mov rax, qword ptr [rbp - 160]
	inc rax
	addss xmm3, dword ptr [rbp - 140]
	cmp rax, qword ptr [rbp - 200]
	mov rbx, qword ptr [rbp - 48]
	jne .Lc8b0c
.Lc8e92:
	xor eax, eax
.Lc8e94:
	add rsp, 2216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size layout_and_draw_string, . - layout_and_draw_string
.endif

// Unsure: stores a text piece in the string layout state and checks it for a special form.
.ifndef FROM_C_set_layout_line_text
	.section .text.set_layout_line_text,"ax",@progbits
	.globl set_layout_line_text
	.type set_layout_line_text,@function
set_layout_line_text:
	movups xmm0, xmmword ptr [rsi]
	movups xmmword ptr [rdi + 800], xmm0
	mov byte ptr [rdi + 816], 0
	mov eax, dword ptr [rsi + 8]
	test eax, eax
	jle inside_c90ca
	.size set_layout_line_text, . - set_layout_line_text
.endif

// Unsure: recognizes short texts of capital letters and arrows and marks them in the layout state.
.ifndef FROM_C_detect_button_prompt_text
	.section .text.detect_button_prompt_text,"ax",@progbits
	.globl detect_button_prompt_text
	.type detect_button_prompt_text,@function
detect_button_prompt_text:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 1808
	mov rbx, rdi
	mov rcx, qword ptr [rsi]
	mov edx, 1
.Lc8edb:
	movzx edi, word ptr [rcx + 2*rdx - 2]
	lea r8d, [rdi - 65]
	cmp r8w, 26
	setb r8b
	and edi, -4
	cmp edi, 8592
	sete dil
	or dil, r8b
	jne .Lc8f0b
	lea r8, [rdx + 1]
	cmp rdx, rax
	mov rdx, r8
	jb .Lc8edb
.Lc8f0b:
	cmp eax, 201
	setl cl
	test dil, cl
	je .Lc90bf
	mov rcx, qword ptr [rsi]
	xor edx, edx
	xor edi, edi
.Lc8f23:
	movzx esi, word ptr [rcx + 2*rdx]
	test si, si
	je .Lc90bf
	mov r8d, esi
	and r8d, 63488
	movzx r8d, r8w
	cmp r8d, 55296
	je .Lc90bf
	mov r8d, edi
	cmp si, 127
	ja .Lc8f5c
	mov r10d, 1
	jmp .Lc8fc9
.Lc8f5c:
	movzx r10d, si
	lea r9, [r8 + 1]
	cmp r10d, 2047
	ja .Lc8f91
	mov edi, esi
	shr edi, 6
	or dil, -64
	mov byte ptr [rbp + r8 - 624], dil
	and sil, 63
	or sil, -128
	mov r10d, 2
	mov edi, r9d
	jmp .Lc8fc9
.Lc8f91:
	mov r11d, r10d
	shr r11d, 12
	or r11b, -32
	mov byte ptr [rbp + r8 - 624], r11b
	shr r10d, 6
	and r10b, 63
	or r10b, -128
	add edi, 2
	mov byte ptr [rbp + r9 - 624], r10b
	and sil, 63
	or sil, -128
	mov r10d, 3
.Lc8fc9:
	mov r9d, r10d
	add r9, r8
	movsxd rdi, edi
	mov byte ptr [rbp + rdi - 624], sil
	inc rdx
	mov edi, r9d
	cmp rax, rdx
	jne .Lc8f23
	mov byte ptr [rbp + r9 - 624], 0
	lea r14, [rbp - 624]
	lea rsi, [rbp - 1824]
	mov edx, 1200
	mov rdi, r14
	mov ecx, 1
	call forward_four_argument_search
	cmp rax, r14
	je .Lc90bf
	mov sil, byte ptr [rax]
	xor ecx, ecx
	test sil, sil
	je .Lc90ab
	mov edx, 1
.Lc902e:
	cmp rcx, 400
	je .Lc90bf
	movzx edi, sil
	test dil, dil
	jns .Lc9083
	movzx edi, di
	cmp sil, -33
	ja .Lc905b
	and edi, 31
	shl edi, 6
	mov r8d, 1
	jmp .Lc9077
.Lc905b:
	shl edi, 12
	movzx r9d, byte ptr [rax + 1]
	and r9d, 63
	shl r9d, 6
	or r9d, edi
	mov r8d, 2
	mov edi, r9d
.Lc9077:
	movzx r8d, byte ptr [rax + r8]
	and r8d, 63
	or edi, r8d
.Lc9083:
	cmp sil, -32
	mov r8d, 3
	sbb r8, 0
	test sil, sil
	cmovns r8, rdx
	mov word ptr [rbx + 2*rcx], di
	mov sil, byte ptr [rax + r8]
	add rax, r8
	inc rcx
	test sil, sil
	jne .Lc902e
.Lc90ab:
	mov qword ptr [rbx + 800], rbx
	mov dword ptr [rbx + 808], ecx
	mov byte ptr [rbx + 816], 1
.Lc90bf:
	add rsp, 1808
	pop rbx
	pop r14
	pop rbp
	.globl inside_c90ca
inside_c90ca:
	ret
	.size detect_button_prompt_text, . - detect_button_prompt_text
.endif

// Draws one laid-out line of a GDI+ string through the transform.
.ifndef FROM_C_draw_string_line
	.section .text.draw_string_line,"ax",@progbits
	.globl draw_string_line
	.type draw_string_line,@function
draw_string_line:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1176
	mov qword ptr [rbp - 112], r8
	mov qword ptr [rbp - 176], rdx
	mov r12, rsi
	mov qword ptr [rbp - 104], rdi
	movss xmm3, dword ptr [rcx + 8]
	movss xmm4, dword ptr [rcx + 12]
	xorps xmm0, xmm0
	ucomiss xmm4, xmm0
	cmpltss xmm0, xmm4
	movaps xmm1, xmm0
	andps xmm1, xmm4
	andnps xmm0, xmm3
	orps xmm0, xmm1
	movaps xmm2, xmm3
	cmpunordss xmm2, xmm3
	movaps xmm1, xmm2
	andps xmm1, xmm0
	minss xmm0, xmm3
	andnps xmm2, xmm0
	orps xmm2, xmm1
	movaps xmm1, xmm2
	subss xmm3, xmm2
	movss xmm0, dword ptr [rip + int_16c700]
	mulss xmm3, xmm0
	addss xmm3, dword ptr [rcx]
	movaps xmmword ptr [rbp - 96], xmm3
	ja .Lc919f
	movaps xmm4, xmm1
.Lc919f:
	movss dword ptr [rbp - 164], xmm1
	subss xmm4, xmm2
	mulss xmm4, xmm0
	addss xmm4, dword ptr [rcx + 4]
	movaps xmmword ptr [rbp - 160], xmm4
	movaps xmm0, xmmword ptr [rip + block_16c4f0]
	lea rsi, [rbp - 1216]
	movaps xmmword ptr [rsi], xmm0
	mov r15, qword ptr [rbp - 104]
	movss xmm0, dword ptr [r15 + 56]
	movss dword ptr [rsi + 16], xmm0
	movss dword ptr [rsi + 20], xmm0
	lea rdx, [r15 + 32]
	lea r13, [rbp - 376]
	mov rdi, r13
	movaps xmmword ptr [rbp - 64], xmm2
	call multiply_affine_transforms
	movaps xmm4, xmmword ptr [rbp - 64]
	mulss xmm4, dword ptr [rip + int_16c7ac]
	movaps xmmword ptr [rbp - 64], xmm4
	xor r14d, r14d
	lea rbx, [rbp - 496]
	mov qword ptr [rbx + 64], r14
	xorps xmm0, xmm0
	movaps xmmword ptr [rbx + 48], xmm0
	movaps xmmword ptr [rbx + 32], xmm0
	movaps xmmword ptr [rbx + 16], xmm0
	movaps xmmword ptr [rbx], xmm0
	movss xmm0, dword ptr [rip + int_16c888]
	mulss xmm0, xmm4
	addss xmm0, dword ptr [rbp - 96]
	movaps xmm1, xmm4
	addss xmm1, xmm4
	movaps xmmword ptr [rbp - 128], xmm1
	addss xmm1, dword ptr [rbp - 160]
	movss xmm2, dword ptr [rip + windows_graphics_int_16c5f4]
	mulss xmm2, xmm4
	movss xmm3, dword ptr [rip + int_16ca00]
	mulss xmm3, xmm4
	movss dword ptr [rbp - 144], xmm3
	mov rdi, rbx
	mov rsi, r13
	call add_transformed_rectangle
	movss xmm0, dword ptr [rip + int_16c8a0]
	movaps xmm4, xmmword ptr [rbp - 64]
	mulss xmm0, xmm4
	addss xmm0, dword ptr [rbp - 96]
	movss xmm1, dword ptr [rip + int_16c7a8]
	mulss xmm1, xmm4
	addss xmm1, dword ptr [rbp - 160]
	movss xmm2, dword ptr [rip + windows_graphics_int_16c8c4]
	mulss xmm2, xmm4
	movss xmm3, dword ptr [rip + int_16c5f8]
	mulss xmm3, xmm4
	movss dword ptr [rbp - 44], xmm3
	mov rdi, rbx
	mov rsi, r13
	call add_transformed_rectangle
	mov rdi, r15
	mov rsi, rbx
	mov rdx, qword ptr [rbp - 112]
	mov ecx, 1
	call fill_outlines_in_target
	lea rbx, [rbp - 352]
	mov qword ptr [rbx + 64], r14
	xorps xmm0, xmm0
	movaps xmmword ptr [rbx + 48], xmm0
	movaps xmmword ptr [rbx + 32], xmm0
	movaps xmmword ptr [rbx + 16], xmm0
	movaps xmmword ptr [rbx], xmm0
	movss xmm0, dword ptr [rbp - 144]
	addss xmm0, dword ptr [rbp - 96]
	movss xmm1, dword ptr [rip + windows_graphics_int_16ca70]
	mulss xmm1, dword ptr [rbp - 64]
	addss xmm1, dword ptr [rbp - 160]
	mov rdi, rbx
	mov rsi, r13
	movss xmm2, dword ptr [rbp - 44]
	movaps xmm3, xmmword ptr [rbp - 128]
	call add_transformed_rectangle
	movss xmm1, dword ptr [rip + int_16c550]
	movaps xmm2, xmmword ptr [rbp - 64]
	mulss xmm1, xmm2
	movaps xmm0, xmm1
	addss xmm0, dword ptr [rbp - 96]
	movss dword ptr [rbp - 144], xmm0
	addss xmm1, dword ptr [rbp - 160]
	movss xmm3, dword ptr [rip + int_16c648]
	mulss xmm3, xmm2
	movss dword ptr [rbp - 44], xmm3
	mov rdi, rbx
	mov rsi, r13
	movaps xmm2, xmmword ptr [rbp - 128]
	call add_transformed_rectangle
	movss xmm1, dword ptr [rip + windows_graphics_int_16c9b4]
	mulss xmm1, dword ptr [rbp - 64]
	addss xmm1, dword ptr [rbp - 160]
	mov rdi, rbx
	mov rsi, r13
	movss xmm0, dword ptr [rbp - 144]
	movaps xmm2, xmmword ptr [rbp - 128]
	movss xmm3, dword ptr [rbp - 44]
	call add_transformed_rectangle
	mov qword ptr [rbp - 80], r14
	mov word ptr [rbp - 72], 0
	mov edx, dword ptr [r12 + 8]
	cmp edx, 7
	jl .Lc93e6
	mov rax, qword ptr [r12]
	add edx, -7
	cmp rdx, 8
	mov ecx, 8
	cmovb rcx, rdx
	inc rcx
	xor edx, edx
.Lc93d4:
	mov sil, byte ptr [rax + 2*rdx + 12]
	mov byte ptr [rbp + rdx - 80], sil
	inc rdx
	cmp rcx, rdx
	jne .Lc93d4
.Lc93e6:
	movabs rax, 32491047111389263
	cmp qword ptr [rbp - 80], rax
	je .Lc9669
	lea rsi, [rbp - 352]
	xor r12d, r12d
	mov rdi, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 112]
	xor ecx, ecx
	call fill_outlines_in_target
	lea r13, [rip + windows_graphics_pointer_1f3190]
	lea rbx, [rbp - 80]
	xor r14d, r14d
.Lc9421:
	mov rsi, qword ptr [r12 + r13]
	mov rdi, rbx
	call strcmp
	test eax, eax
	jne .Lc9443
	mov eax, dword ptr [r12 + r13 + 8]
	movsxd rcx, r14d
	inc r14d
	mov dword ptr [rbp + 4*rcx - 416], eax
.Lc9443:
	add r12, 16
	cmp r12, 64
	jne .Lc9421
	test r14d, r14d
	je .Lc979f
.Lc9456:
	mov rsi, qword ptr [rbp - 176]
	add rsi, 8
	lea rbx, [rbp - 1216]
	mov rdi, rbx
	call copy_text_rasterizer
	movss xmm0, dword ptr [rip + windows_graphics_int_16ca40]
	mulss xmm0, dword ptr [rbp - 64]
	movss dword ptr [rbx + 20], xmm0
	mov word ptr [rbx + 34], 700
	test r14d, r14d
	jle .Lc9658
	mov r13d, r14d
	xorps xmm5, xmm5
	xor r15d, r15d
.Lc949a:
	movss dword ptr [rbp - 128], xmm5
	mov edi, dword ptr [rbp + 4*r15 - 416]
	mov rsi, rbx
	call measure_glyph_advance
	movss xmm5, dword ptr [rbp - 128]
	addss xmm5, xmm0
	inc r15
	cmp r13, r15
	jne .Lc949a
	test r14d, r14d
	movaps xmm2, xmmword ptr [rbp - 64]
	movaps xmm3, xmmword ptr [rbp - 96]
	jle .Lc9658
	movss xmm4, dword ptr [rip + int_16c824]
	mulss xmm4, xmm2
	movaps xmm0, xmm4
	divss xmm0, xmm5
	cmpltss xmm4, xmm5
	andps xmm0, xmm4
	movss xmm1, dword ptr [rip + int_16c594]
	andnps xmm4, xmm1
	orps xmm4, xmm0
	mulss xmm5, xmm4
	movss xmm0, dword ptr [rbp - 164]
	subss xmm0, xmm5
	mulss xmm0, dword ptr [rip + int_16c700]
	addss xmm3, xmm0
	mulss xmm2, dword ptr [rip + windows_graphics_int_16c794]
	addss xmm2, dword ptr [rbp - 160]
	xor r15d, r15d
	movaps xmmword ptr [rbp - 64], xmm2
	movaps xmmword ptr [rbp - 144], xmm4
.Lc9534:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 224], xmm0
	movaps xmmword ptr [rbp - 240], xmm0
	movaps xmmword ptr [rbp - 256], xmm0
	movaps xmmword ptr [rbp - 272], xmm0
	xor eax, eax
	mov qword ptr [rbp - 208], rax
	mov r12d, dword ptr [rbp + 4*r15 - 416]
	movss dword ptr [rbp - 200], xmm4
	mov qword ptr [rbp - 196], rax
	mov dword ptr [rbp - 188], 1065353216
	movaps xmmword ptr [rbp - 96], xmm3
	movss dword ptr [rbp - 184], xmm3
	movss dword ptr [rbp - 180], xmm2
	lea rbx, [rbp - 520]
	mov rdi, rbx
	lea rsi, [rbp - 376]
	lea rdx, [rbp - 200]
	call multiply_affine_transforms
	mov edi, r12d
	lea r14, [rbp - 1216]
	mov rsi, r14
	mov rdx, rbx
	lea rbx, [rbp - 272]
	mov rcx, rbx
	call draw_glyph
	mov rdi, qword ptr [rbp - 104]
	mov rsi, rbx
	mov rdx, qword ptr [rbp - 112]
	xor ecx, ecx
	call fill_outlines_in_target
	mov edi, r12d
	mov rsi, r14
	call measure_glyph_advance
	movss dword ptr [rbp - 128], xmm0
	mov rdi, qword ptr [rbp - 224]
	test rdi, rdi
	je .Lc9600
	call operator_delete
.Lc9600:
	mov rdi, qword ptr [rbp - 248]
	test rdi, rdi
	je .Lc9618
	mov qword ptr [rbp - 240], rdi
	call operator_delete
.Lc9618:
	mov rdi, qword ptr [rbp - 272]
	test rdi, rdi
	je .Lc9630
	mov qword ptr [rbp - 264], rdi
	call operator_delete
.Lc9630:
	movaps xmm4, xmmword ptr [rbp - 144]
	movss xmm0, dword ptr [rbp - 128]
	mulss xmm0, xmm4
	movaps xmm3, xmmword ptr [rbp - 96]
	addss xmm3, xmm0
	inc r15
	cmp r13, r15
	movaps xmm2, xmmword ptr [rbp - 64]
	jne .Lc9534
.Lc9658:
	lea rdi, [rbp - 1216]
	call destroy_text_rasterizer
	jmp .Lc970b
.Lc9669:
	movss xmm1, dword ptr [rip + int_16c7d8]
	movaps xmm0, xmmword ptr [rbp - 64]
	mulss xmm1, xmm0
	addss xmm1, dword ptr [rbp - 96]
	movss dword ptr [rbp - 96], xmm1
	movss xmm1, dword ptr [rip + windows_graphics_int_16c55c]
	mulss xmm1, xmm0
	movss dword ptr [rbp - 144], xmm1
	xor r15d, r15d
	lea rbx, [rbp - 352]
	lea r14, [rbp - 376]
.Lc96a8:
	xorps xmm1, xmm1
	cvtsi2ss xmm1, r15d
	mulss xmm1, dword ptr [rip + int_16ca14]
	addss xmm1, dword ptr [rip + windows_graphics_int_16c6dc]
	mulss xmm1, xmm0
	addss xmm1, dword ptr [rbp - 160]
	mov rdi, rbx
	mov rsi, r14
	movss xmm0, dword ptr [rbp - 96]
	movss xmm2, dword ptr [rbp - 144]
	movaps xmm3, xmmword ptr [rbp - 128]
	call add_transformed_rectangle
	movaps xmm0, xmmword ptr [rbp - 64]
	inc r15d
	cmp r15d, 3
	jne .Lc96a8
	lea rsi, [rbp - 352]
	mov rdi, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 112]
	xor ecx, ecx
	call fill_outlines_in_target
.Lc970b:
	mov rdi, qword ptr [rbp - 304]
	test rdi, rdi
	je .Lc971c
	call operator_delete
.Lc971c:
	mov rdi, qword ptr [rbp - 328]
	test rdi, rdi
	je .Lc9734
	mov qword ptr [rbp - 320], rdi
	call operator_delete
.Lc9734:
	mov rdi, qword ptr [rbp - 352]
	test rdi, rdi
	je .Lc974c
	mov qword ptr [rbp - 344], rdi
	call operator_delete
.Lc974c:
	mov rdi, qword ptr [rbp - 448]
	test rdi, rdi
	je .Lc975d
	call operator_delete
.Lc975d:
	mov rdi, qword ptr [rbp - 472]
	test rdi, rdi
	je .Lc9775
	mov qword ptr [rbp - 464], rdi
	call operator_delete
.Lc9775:
	mov rdi, qword ptr [rbp - 496]
	test rdi, rdi
	je .Lc978d
	mov qword ptr [rbp - 488], rdi
	call operator_delete
.Lc978d:
	add rsp, 1176
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lc979f:
	mov al, byte ptr [rbp - 80]
	xor r14d, r14d
.Lc97a5:
	test al, al
	je .Lc9456
	movzx eax, al
	mov dword ptr [rbp + 4*r14 - 416], eax
	mov al, byte ptr [rbp + r14 - 79]
	inc r14
	jmp .Lc97a5
	.size draw_string_line, . - draw_string_line
.endif

// Breaks a string into at most 64 lines that fit a width.
.ifndef FROM_C_wrap_string_into_lines
	.section .text.wrap_string_into_lines,"ax",@progbits
	.globl wrap_string_into_lines
	.type wrap_string_into_lines,@function
wrap_string_into_lines:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov r15d, dword ptr [rdi + 8]
	test r15d, r15d
	jle .Lc9ad5
	mov rbx, rcx
	mov r13, rdi
	mov eax, dword ptr [rdx + 12]
	mov dword ptr [rbp - 116], eax
	bt eax, 12
	setae al
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	seta r12b
	mov ecx, dword ptr [rdx + 16]
	mov dword ptr [rbp - 92], ecx
	mov qword ptr [rbp - 144], rsi
	lea rcx, [rsi + 8]
	mov qword ptr [rbp - 136], rcx
	movss xmm1, dword ptr [rip + int_16c7c0]
	addss xmm1, xmm0
	movss dword ptr [rbp - 120], xmm1
	and r12b, al
	xor ecx, ecx
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	movss dword ptr [rbp - 124], xmm0
	mov qword ptr [rbp - 72], rbx
	mov byte ptr [rbp - 41], r12b
.Lc983e:
	mov qword ptr [rbp - 88], rcx
	mov rax, qword ptr [rbp - 56]
	mov dword ptr [rbp - 76], eax
	xorps xmm0, xmm0
	cmp dword ptr [rbp - 92], 3
	jl .Lc9876
	mov edi, 8230
	mov rsi, qword ptr [rbp - 136]
	call measure_glyph_advance
	mov rax, qword ptr [rbp - 144]
	mulss xmm0, dword ptr [rax + 704]
	mov r15d, dword ptr [r13 + 8]
.Lc9876:
	mov rsi, qword ptr [rbp - 56]
	cmp esi, r15d
	jge .Lc99bc
	movss dword ptr [rbp - 96], xmm0
	mov eax, 4294967295
	mov qword ptr [rbp - 112], rax
	xorps xmm2, xmm2
	mov r12d, esi
	mov eax, esi
	mov dword ptr [rbp - 60], esi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 160], xmm0
	movss dword ptr [rbp - 100], xmm0
	mov dword ptr [rbp - 64], esi
.Lc98ae:
	mov rax, qword ptr [r13]
	movsxd rbx, r12d
	cmp word ptr [rax + 2*rbx], 10
	je .Lc99cd
	movss dword ptr [rbp - 104], xmm2
	mov r14, r13
	mov rdi, r13
	lea rsi, [rbp - 76]
	call read_next_utf16_code_point
	cmp eax, 13
	jne .Lc98ed
	mov r12d, dword ptr [rbp - 76]
	movss xmm2, dword ptr [rbp - 104]
	movaps xmm0, xmm2
	mov r13, r14
	jmp .Lc99ac
.Lc98ed:
	mov r13d, eax
	mov edi, eax
	mov rsi, qword ptr [rbp - 136]
	call measure_glyph_advance
	movss xmm2, dword ptr [rbp - 104]
	movaps xmm1, xmm2
	cmp r13d, 32
	mov rax, qword ptr [rbp - 112]
	cmove eax, r12d
	mov qword ptr [rbp - 112], rax
	je .Lc991d
	movss xmm1, dword ptr [rbp - 100]
.Lc991d:
	movss xmm3, dword ptr [rbp - 124]
	ucomiss xmm3, dword ptr [rip + int_16c598]
	mov rax, qword ptr [rbp - 144]
	mulss xmm0, dword ptr [rax + 704]
	addss xmm0, xmm2
	mov rdx, qword ptr [rbp - 88]
	mov r15d, dword ptr [rbp - 64]
	jbe .Lc9963
	ucomiss xmm0, dword ptr [rbp - 120]
	jbe .Lc9963
	cmp dword ptr [rbp - 92], 2
	jg .Lc9959
	bt dword ptr [rbp - 116], 12
	jb .Lc9963
.Lc9959:
	cmp r13d, 32
	jne .Lc9a4e
.Lc9963:
	mov r12d, dword ptr [rbp - 76]
	movss xmm2, dword ptr [rbp - 96]
	addss xmm2, xmm0
	ucomiss xmm3, xmm2
	cmpnless xmm2, xmm3
	movaps xmm3, xmmword ptr [rbp - 160]
	andps xmm3, xmm2
	andnps xmm2, xmm0
	orps xmm3, xmm2
	movaps xmmword ptr [rbp - 160], xmm3
	mov eax, dword ptr [rbp - 60]
	cmovae eax, r12d
	mov dword ptr [rbp - 60], eax
	mov r13, r14
	mov r15d, dword ptr [r14 + 8]
	mov dword ptr [rbp - 64], r12d
	movaps xmm2, xmm0
	movss dword ptr [rbp - 100], xmm1
.Lc99ac:
	cmp r12d, r15d
	jl .Lc98ae
	xor eax, eax
	movaps xmm2, xmm0
	jmp .Lc99cf
.Lc99bc:
	xorps xmm2, xmm2
	xor eax, eax
	mov r12d, esi
	mov r15d, esi
	mov rdx, qword ptr [rbp - 88]
	jmp .Lc99df
.Lc99cd:
	xor eax, eax
.Lc99cf:
	mov rbx, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 56]
	mov r15d, dword ptr [rbp - 64]
.Lc99df:
	mov rcx, rdx
	shl rcx, 4
	mov dword ptr [rbx + rcx], esi
	mov dword ptr [rbx + rcx + 4], r15d
	movss dword ptr [rbx + rcx + 8], xmm2
	mov byte ptr [rbx + rcx + 12], al
	mov r15d, dword ptr [r13 + 8]
	cmp r12d, r15d
	jge .Lc9a17
	mov rax, qword ptr [r13]
	movsxd rcx, r12d
	cmp word ptr [rax + 2*rcx], 10
	jne .Lc9a17
	inc r12d
	mov edx, r12d
	jmp .Lc9a27
.Lc9a17:
	mov rax, qword ptr [rbp - 56]
	cmp r12d, eax
	lea eax, [rax + 1]
	cmovg eax, r12d
	mov edx, eax
.Lc9a27:
	mov rcx, qword ptr [rbp - 88]
	lea rax, [rcx + 1]
	mov qword ptr [rbp - 56], rdx
	cmp edx, r15d
	jge .Lc9ad7
	cmp rcx, 63
	mov rcx, rax
	jb .Lc983e
	jmp .Lc9ad7
.Lc9a4e:
	mov rsi, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 112]
	cmp edi, esi
	setg al
	mov cl, byte ptr [rbp - 41]
	and al, cl
	cmp al, 1
	jne .Lc9a7c
	lea r12d, [rdi + 1]
	xor eax, eax
	mov r15d, edi
	movaps xmm2, xmm1
	mov rbx, qword ptr [rbp - 72]
	mov r13, r14
	jmp .Lc99df
.Lc9a7c:
	cmp r15d, esi
	setg al
	test cl, al
	mov r13, r14
	je .Lc9a8d
	xor eax, eax
	jmp .Lc9ac8
.Lc9a8d:
	movss xmm0, dword ptr [rbp - 96]
	addss xmm0, dword ptr [rbp - 160]
	mov ecx, dword ptr [r13 + 8]
	mov al, 1
	cmp r12d, ecx
	jge .Lc9ac1
	add rbx, rbx
	add rbx, qword ptr [r13]
.Lc9aac:
	cmp word ptr [rbx], 10
	je .Lc9ac1
	inc r12d
	add rbx, 2
	cmp ecx, r12d
	jne .Lc9aac
	mov r12d, ecx
.Lc9ac1:
	mov r15d, dword ptr [rbp - 60]
	movaps xmm2, xmm0
.Lc9ac8:
	mov rbx, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 56]
	jmp .Lc99df
.Lc9ad5:
	xor eax, eax
.Lc9ad7:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size wrap_string_into_lines, . - wrap_string_into_lines
.endif

// Appends a rectangle, run through the matrix, to a point list as a closed figure.
.ifndef FROM_C_add_transformed_rectangle
	.section .text.add_transformed_rectangle,"ax",@progbits
	.globl add_transformed_rectangle
	.type add_transformed_rectangle,@function
add_transformed_rectangle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	movaps xmmword ptr [rbp - 48], xmm3
	movaps xmmword ptr [rbp - 32], xmm2
	movaps xmmword ptr [rbp - 96], xmm1
	movaps xmm4, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	mov r14, rsi
	mov rbx, rdi
	movsldup xmm3, xmm1
	movaps xmmword ptr [rbp - 80], xmm3
	movsd xmm0, qword ptr [rsi]
	movsd xmm1, qword ptr [rsi + 8]
	movsd xmm2, qword ptr [rsi + 16]
	mulps xmm1, xmm3
	movsldup xmm3, xmm4
	movaps xmmword ptr [rbp - 112], xmm3
	mulps xmm0, xmm3
	addps xmm0, xmm1
	addps xmm0, xmm2
	call path_move_to
	movaps xmm3, xmmword ptr [rbp - 32]
	addss xmm3, dword ptr [rbp - 64]
	movsd xmm0, qword ptr [r14]
	movsd xmm1, qword ptr [r14 + 8]
	movsd xmm2, qword ptr [r14 + 16]
	mulps xmm1, xmmword ptr [rbp - 80]
	movsldup xmm3, xmm3
	movaps xmmword ptr [rbp - 32], xmm3
	mulps xmm0, xmm3
	addps xmm0, xmm1
	addps xmm0, xmm2
	mov rdi, rbx
	call push_path_point
	movaps xmm0, xmmword ptr [rbp - 48]
	addss xmm0, dword ptr [rbp - 96]
	movsldup xmm3, xmm0
	movaps xmmword ptr [rbp - 48], xmm3
	movsd xmm0, qword ptr [r14]
	movsd xmm1, qword ptr [r14 + 8]
	movsd xmm2, qword ptr [r14 + 16]
	mulps xmm1, xmm3
	mulps xmm0, xmmword ptr [rbp - 32]
	addps xmm0, xmm1
	addps xmm0, xmm2
	mov rdi, rbx
	call push_path_point
	movsd xmm0, qword ptr [r14]
	movsd xmm1, qword ptr [r14 + 8]
	movsd xmm2, qword ptr [r14 + 16]
	mulps xmm1, xmmword ptr [rbp - 48]
	mulps xmm0, xmmword ptr [rbp - 112]
	addps xmm0, xmm1
	addps xmm0, xmm2
	mov rdi, rbx
	call push_path_point
	mov rdi, rbx
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
	jmp close_path_contour
	.size add_transformed_rectangle, . - add_transformed_rectangle
.endif

// Unsure: array allocator decompiled together with code that lays out and measures a string.
.ifndef FROM_C_measure_gdiplus_string
	.section .text.measure_gdiplus_string,"ax",@progbits
	.globl measure_gdiplus_string
	.type measure_gdiplus_string,@function
measure_gdiplus_string:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 1537228672809129302
	cmp rsi, rax
	jae .Lca387
	mov rbx, rsi
	lea rax, [4*rsi]
	lea rdi, [rax + 2*rax]
	call operator_new
	mov rdx, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lca387:
	call throw_bad_array_new_length
	.globl inside_ca38c
inside_ca38c:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1880
	mov r15, r9
	mov qword ptr [rbp - 64], r8
	mov ebx, edx
	mov r14, rsi
	mov r13, rdi
	test rcx, rcx
	je .Lca3d3
	mov r12, rcx
	mov rdi, rcx
	call is_gdiplus_object_readable
	test al, al
	je .Lca3d3
	xor eax, eax
	cmp dword ptr [r12], 1447514118
	cmove rax, r12
	jmp .Lca3d5
.Lca3d3:
	xor eax, eax
.Lca3d5:
	mov qword ptr [rbp - 48], rax
	test r15, r15
	je .Lca3fa
	mov rdi, r15
	call is_gdiplus_object_readable
	test al, al
	je .Lca3fa
	xor r12d, r12d
	cmp dword ptr [r15], 1447514120
	cmove r12, r15
	jmp .Lca3fd
.Lca3fa:
	xor r12d, r12d
.Lca3fd:
	mov r15, qword ptr [rbp + 16]
	test r13, r13
	je .Lca41f
	mov rdi, r13
	call is_gdiplus_object_readable
	test al, al
	je .Lca41f
	cmp dword ptr [r13], 1447514113
	sete cl
	jmp .Lca421
.Lca41f:
	xor ecx, ecx
.Lca421:
	mov eax, 2
	test r15, r15
	je .Lca63f
	cmp qword ptr [rbp - 64], 0
	je .Lca63f
	test r14, r14
	je .Lca63f
	cmp qword ptr [rbp - 48], 0
	je .Lca63f
	test cl, cl
	je .Lca63f
	test r12, r12
	lea r13, [rip + windows_graphics_data_1bc040]
	cmovne r13, r12
	mov eax, ebx
	test ebx, ebx
	jns .Lca47e
	mov eax, 4294967295
	mov rcx, r14
.Lca472:
	inc eax
	cmp word ptr [rcx], 0
	lea rcx, [rcx + 2]
	jne .Lca472
.Lca47e:
	lea rsi, [rbp - 1920]
	mov qword ptr [rsi], r14
	mov dword ptr [rsi + 8], eax
	lea rdi, [rbp - 888]
	call set_layout_line_text
	lea rdi, [rbp - 88]
	mov rax, qword ptr [rbp - 48]
	movss xmm2, dword ptr [rax + 28]
	mulss xmm2, dword ptr [rip + windows_graphics_int_16c80c]
	mov r12, qword ptr [rbp - 64]
	movss xmm1, dword ptr [r12 + 8]
	xorps xmm0, xmm0
	ucomiss xmm1, xmm0
	addss xmm2, xmm2
	jbe .Lca4d2
	subss xmm1, xmm2
	maxss xmm1, dword ptr [rip + int_16c7c0]
	movaps xmm0, xmm1
.Lca4d2:
	movss dword ptr [rbp - 52], xmm2
	lea rcx, [rbp - 1920]
	mov rsi, qword ptr [rbp - 48]
	mov rdx, r13
	call wrap_string_into_lines
	test eax, eax
	xorps xmm4, xmm4
	jle .Lca529
	mov ecx, eax
	shl rcx, 4
	xorps xmm0, xmm0
	xor edx, edx
	movaps xmm4, xmm0
.Lca4ff:
	movss xmm1, dword ptr [rbp + rdx - 1912]
	cmpunordss xmm4, xmm4
	movaps xmm2, xmm4
	andps xmm2, xmm1
	maxss xmm1, xmm0
	andnps xmm4, xmm1
	orps xmm4, xmm2
	add rdx, 16
	movaps xmm0, xmm4
	cmp rcx, rdx
	jne .Lca4ff
.Lca529:
	xorps xmm3, xmm3
	xorps xmm0, xmm0
	test eax, eax
	je .Lca53c
	movss xmm0, dword ptr [rbp - 52]
	addss xmm0, xmm4
.Lca53c:
	mov rcx, qword ptr [rbp - 48]
	movss xmm1, dword ptr [rcx + 28]
	mulss xmm1, dword ptr [rip + int_16c5f0]
	xorps xmm4, xmm4
	cvtsi2ss xmm4, eax
	movss xmm2, dword ptr [r12]
	mov ecx, dword ptr [r13 + 4]
	cmp ecx, 1
	je .Lca575
	cmp ecx, 2
	jne .Lca588
	movss xmm3, dword ptr [r12 + 8]
	subss xmm3, xmm0
	jmp .Lca588
.Lca575:
	movss xmm3, dword ptr [r12 + 8]
	subss xmm3, xmm0
	mulss xmm3, dword ptr [rip + int_16c700]
.Lca588:
	addss xmm2, xmm3
	mov rcx, qword ptr [rbp + 24]
	mulss xmm1, xmm4
	movss xmm3, dword ptr [r12 + 4]
	mov edx, dword ptr [r13 + 8]
	cmp edx, 2
	je .Lca5c1
	xorps xmm4, xmm4
	cmp edx, 1
	jne .Lca5cc
	movss xmm4, dword ptr [r12 + 12]
	subss xmm4, xmm1
	mulss xmm4, dword ptr [rip + int_16c700]
	jmp .Lca5cc
.Lca5c1:
	movss xmm4, dword ptr [r12 + 12]
	subss xmm4, xmm1
.Lca5cc:
	addss xmm3, xmm4
	mov rdx, qword ptr [rbp + 32]
	movss dword ptr [r15], xmm2
	movss dword ptr [r15 + 4], xmm3
	movss dword ptr [r15 + 8], xmm0
	movss dword ptr [r15 + 12], xmm1
	test rcx, rcx
	je .Lca636
	test eax, eax
	je .Lca608
	movsxd rsi, eax
	shl rsi, 4
	lea rdi, [rbp - 1920]
	mov esi, dword ptr [rsi + rdi - 12]
	jmp .Lca60a
.Lca608:
	xor esi, esi
.Lca60a:
	test ebx, ebx
	jns .Lca620
	mov ebx, 4294967295
.Lca613:
	inc ebx
	cmp word ptr [r14], 0
	lea r14, [r14 + 2]
	jne .Lca613
.Lca620:
	cmp byte ptr [rbp - 72], 0
	je .Lca634
	cmp esi, dword ptr [rbp - 80]
	jge .Lca632
	cmp esi, ebx
	cmovge esi, ebx
	jmp .Lca634
.Lca632:
	mov esi, ebx
.Lca634:
	mov dword ptr [rcx], esi
.Lca636:
	test rdx, rdx
	je .Lca63d
	mov dword ptr [rdx], eax
.Lca63d:
	xor eax, eax
.Lca63f:
	add rsp, 1880
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size measure_gdiplus_string, . - measure_gdiplus_string
.endif

// Unsure: returns a table of exported functions, likely the Direct3D stubs.
.ifndef FROM_C_get_direct3d_export_table
	.section .text.get_direct3d_export_table,"ax",@progbits
	.globl get_direct3d_export_table
	.type get_direct3d_export_table,@function
get_direct3d_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_graphics_pointer_1f40f0]
	pop rbp
	ret
	.size get_direct3d_export_table, . - get_direct3d_export_table
.endif

// Table entry that forwards D3D11CreateDevice to the common trampoline.
.ifndef FROM_C_D3D11CreateDevice
	.section .text.D3D11CreateDevice,"ax",@progbits
	.globl D3D11CreateDevice
	.type D3D11CreateDevice,@function
D3D11CreateDevice:
	lea rax, [rip + fail_d3d11_create_device]
	jmp call_function_with_windows_args
	.size D3D11CreateDevice, . - D3D11CreateDevice
.endif

// Table entry that forwards device and swap chain creation to the common trampoline.
.ifndef FROM_C_D3D11CreateDeviceAndSwapChain
	.section .text.D3D11CreateDeviceAndSwapChain,"ax",@progbits
	.globl D3D11CreateDeviceAndSwapChain
	.type D3D11CreateDeviceAndSwapChain,@function
D3D11CreateDeviceAndSwapChain:
	lea rax, [rip + fail_d3d11_create_with_swap_chain]
	jmp call_function_with_windows_args
	lea rax, [rip + fail_direct3d_call_fourth_output]
	jmp inside_434d7
	lea rax, [rip + fail_direct3d_factory_call]
	jmp inside_434d7
	lea rax, [rip + fail_direct3d_two_outputs]
	jmp inside_434d7
	.size D3D11CreateDeviceAndSwapChain, . - D3D11CreateDeviceAndSwapChain
.endif

// Table entry that forwards D3DCompile to the common trampoline.
.ifndef FROM_C_D3DCompile
	.section .text.D3DCompile,"ax",@progbits
	.globl D3DCompile
	.type D3DCompile,@function
D3DCompile:
	lea rax, [rip + fail_direct3d_compile_call]
	jmp call_function_with_windows_args
	lea rax, [rip + fail_direct3d_call_third_output]
	jmp inside_434d7
	lea rax, [rip + fail_direct3d_call_fifth_output]
	jmp inside_434d7
	.size D3DCompile, . - D3DCompile
.endif

// Clears the device outputs and returns not implemented.
.ifndef FROM_C_fail_d3d11_create_device
	.section .text.fail_d3d11_create_device,"ax",@progbits
	.globl fail_d3d11_create_device
	.type fail_d3d11_create_device,@function
fail_d3d11_create_device:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rbp + 40]
	mov rcx, qword ptr [rbp + 24]
	test rcx, rcx
	je .Ld02e2
	mov qword ptr [rcx], 0
.Ld02e2:
	mov rcx, qword ptr [rbp + 32]
	test rax, rax
	je .Ld02f2
	mov qword ptr [rax], 0
.Ld02f2:
	test rcx, rcx
	je .Ld02fd
	mov dword ptr [rcx], 0
.Ld02fd:
	mov eax, 2147500033
	pop rbp
	ret
	.size fail_d3d11_create_device, . - fail_d3d11_create_device
.endif

// Clears all device and swap chain outputs and returns not implemented.
.ifndef FROM_C_fail_d3d11_create_with_swap_chain
	.section .text.fail_d3d11_create_with_swap_chain,"ax",@progbits
	.globl fail_d3d11_create_with_swap_chain
	.type fail_d3d11_create_with_swap_chain,@function
fail_d3d11_create_with_swap_chain:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rbp + 40]
	mov rcx, qword ptr [rbp + 32]
	test rcx, rcx
	je .Ld031c
	mov qword ptr [rcx], 0
.Ld031c:
	mov rcx, qword ptr [rbp + 56]
	test rax, rax
	je .Ld032c
	mov qword ptr [rax], 0
.Ld032c:
	mov rax, qword ptr [rbp + 48]
	test rcx, rcx
	je .Ld033c
	mov qword ptr [rcx], 0
.Ld033c:
	test rax, rax
	je .Ld0347
	mov dword ptr [rax], 0
.Ld0347:
	mov eax, 2147500033
	pop rbp
	ret
	.size fail_d3d11_create_with_swap_chain, . - fail_d3d11_create_with_swap_chain
.endif

// Clears the output in the fourth argument and returns not implemented.
.ifndef FROM_C_fail_direct3d_call_fourth_output
	.section .text.fail_direct3d_call_fourth_output,"ax",@progbits
	.globl fail_direct3d_call_fourth_output
	.type fail_direct3d_call_fourth_output,@function
fail_direct3d_call_fourth_output:
	push rbp
	mov rbp, rsp
	test rcx, rcx
	je .Ld035e
	mov qword ptr [rcx], 0
.Ld035e:
	mov eax, 2147500033
	pop rbp
	ret
	.size fail_direct3d_call_fourth_output, . - fail_direct3d_call_fourth_output
.endif

// Clears the output in the second argument and returns not implemented.
.ifndef FROM_C_fail_direct3d_factory_call
	.section .text.fail_direct3d_factory_call,"ax",@progbits
	.globl fail_direct3d_factory_call
	.type fail_direct3d_factory_call,@function
fail_direct3d_factory_call:
	push rbp
	mov rbp, rsp
	test rsi, rsi
	je .Ld0375
	mov qword ptr [rsi], 0
.Ld0375:
	mov eax, 2147500033
	pop rbp
	ret
	.size fail_direct3d_factory_call, . - fail_direct3d_factory_call
.endif

// Clears outputs in the third and fourth arguments and returns not implemented.
.ifndef FROM_C_fail_direct3d_two_outputs
	.section .text.fail_direct3d_two_outputs,"ax",@progbits
	.globl fail_direct3d_two_outputs
	.type fail_direct3d_two_outputs,@function
fail_direct3d_two_outputs:
	push rbp
	mov rbp, rsp
	test rdx, rdx
	je .Ld038c
	mov qword ptr [rdx], 0
.Ld038c:
	test rcx, rcx
	je .Ld0398
	mov qword ptr [rcx], 0
.Ld0398:
	mov eax, 2147500033
	pop rbp
	ret
	.size fail_direct3d_two_outputs, . - fail_direct3d_two_outputs
.endif

// Clears two outputs passed on the stack and returns not implemented.
.ifndef FROM_C_fail_direct3d_compile_call
	.section .text.fail_direct3d_compile_call,"ax",@progbits
	.globl fail_direct3d_compile_call
	.type fail_direct3d_compile_call,@function
fail_direct3d_compile_call:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rbp + 48]
	mov rcx, qword ptr [rbp + 40]
	test rcx, rcx
	je .Ld03b7
	mov qword ptr [rcx], 0
.Ld03b7:
	test rax, rax
	je .Ld03c3
	mov qword ptr [rax], 0
.Ld03c3:
	mov eax, 2147500033
	pop rbp
	ret
	.size fail_direct3d_compile_call, . - fail_direct3d_compile_call
.endif

// Clears the output in the third argument and returns not implemented.
.ifndef FROM_C_fail_direct3d_call_third_output
	.section .text.fail_direct3d_call_third_output,"ax",@progbits
	.globl fail_direct3d_call_third_output
	.type fail_direct3d_call_third_output,@function
fail_direct3d_call_third_output:
	push rbp
	mov rbp, rsp
	test rdx, rdx
	je .Ld03da
	mov qword ptr [rdx], 0
.Ld03da:
	mov eax, 2147500033
	pop rbp
	ret
	.size fail_direct3d_call_third_output, . - fail_direct3d_call_third_output
.endif

// Clears the output in the fifth argument and returns not implemented.
.ifndef FROM_C_fail_direct3d_call_fifth_output
	.section .text.fail_direct3d_call_fifth_output,"ax",@progbits
	.globl fail_direct3d_call_fifth_output
	.type fail_direct3d_call_fifth_output,@function
fail_direct3d_call_fifth_output:
	push rbp
	mov rbp, rsp
	test r8, r8
	je .Ld03f1
	mov qword ptr [r8], 0
.Ld03f1:
	mov eax, 2147500033
	pop rbp
	ret
	.size fail_direct3d_call_fifth_output, . - fail_direct3d_call_fifth_output
.endif
