// All data of the program with the names the code uses: numbers, texts, tables, pictures and variables.
	.include "goodloader/names.inc"

	.section .leonida.eh_frame_hdr,"a",@progbits
	.globl data_a4000
data_a4000:
	.incbin "assets/goodloader/data_a4000.bin"

	.section .leonida.eh_frame,"a",@progbits
	.globl data_a74b0
data_a74b0:
	.incbin "assets/goodloader/data_a74b0.bin"

	.section .leonida.gcc_except_table,"a",@progbits
	.globl data_b6928
data_b6928:
	.incbin "assets/goodloader/data_b6928.bin"

	.section .leonida.dynsym,"a",@progbits
	.incbin "assets/goodloader/data_b8668.bin"

	.section .leonida.gnu.hash,"a",@progbits
	.globl elf_gnu_hash_nbuckets
elf_gnu_hash_nbuckets:
	.long 0x58
	.globl elf_gnu_hash_symbias
elf_gnu_hash_symbias:
	.long 0x86
	.globl elf_gnu_hash_bitmask_nwords
elf_gnu_hash_bitmask_nwords:
	.long 0x80
	.globl elf_gnu_hash_shift
elf_gnu_hash_shift:
	.long 0x1a
	.globl elf_gnu_hash_indexes
elf_gnu_hash_indexes:
	.quad 0x40100410, 0, 0, 0x208060000
	.quad 0xf000000429800408, 0x20000401ed7bb, 0x800000001000052, 0xdf9000000c080100
	.quad 0x2200000820f63d, 0, 0x7b06efc8, 0x1000020000180
	.quad 0x28080100a20024, 0x40008004030002a, 0x4a000020010010, 0
	.quad 0x6008000000100000, 0, 0x90, 0
	.quad 0x4010864000000, 0x824218000000080, 0x220, 0x3000004000000010
	.quad 0, 0x22004100404000, 0x2000000000008000, 0xcfbbf00002200000
	.quad 0xa0404045908011e, 0x2000000000004000, 0x400100000000000, 0x8000100000
	.quad 0x20000000001, 0xc808000000000000, 0, 0
	.quad 0x8000040000, 0x104200029000000, 0x2000140000018000, 0
	.quad 0x400800002000040, 0x1008000000, 0x20000000800000, 0x2000000000010000
	.quad 0x400000000800, 0x8031000000, 0x40200c000000000, 0x401220000005014
	.quad 0x2000010008140000, 0x200000000000008, 0x840a200001000000, 0x2040018010080006
	.quad 0x400100000000000, 0x4080000000048000, 0x4000010000000, 0x4000200000018000
	.quad 0x1204005000020, 0x80000480040100, 0x440000000000, 0x2c800000
	.quad 0x2000000000020000, 0, 0x2000004129082000, 0x18c4000000000080
	.quad 0x3000000000000, 0x22001100000, 0, 0x2508002000422
	.quad 0xa0400ad000110000, 0xefc0000000000000, 0x882200000004fb0e, 0x2000000000000100
	.quad 0x8000c00000058000, 0x2004009140000, 0x80862241, 0x400840000000008
	.quad 0x820020000004000, 0, 0x1000400000000, 0x4000004110102000
	.quad 0x8008000008020000, 0x10001000000, 0x2040000, 0x20018000020010
	.quad 0x6000006004100, 0x200024a001a00404, 0x800000010, 0x100000000010018
	.quad 0xa014100008003, 0x10801000000080, 0x4408081118000, 0x400000080001400
	.quad 0x1040000000000, 0, 0x8000004000, 0
	.quad 0x8000004120202000, 0x800000100000000, 0x840000008040000, 0x42080400
	.quad 0x10002002030412, 0x4020000, 0xa100020, 0x100010
	.quad 0x400080, 0x2008044000400, 0, 0x10000140008
	.quad 0x100004000000000, 0, 0x2008000000000, 0x2001000000000
	.quad 0x4000000004, 0, 0x28000002800000, 0x2400508408000000
	.quad 0x8000042100800, 0x4000000000008b2, 0x1000008504334d, 0x2bd8377e
	.quad 0x28100040088, 0, 0x2003010801140200, 0x428000000000100
	.quad 0x80008, 0, 0, 0
	.globl elf_gnu_hash_bucket
elf_gnu_hash_bucket:
	.long 0x86, 0x8d, 0x92, 0x99, 0x9a, 0x9e, 0xa1, 0xa4
	.long 0xa7, 0xaa, 0xab, 0xae, 0xaf, 0xb5, 0xb7, 0xb9
	.long 0, 0xbd, 0xbf, 0xc3, 0xc4, 0xc6, 0xca, 0xce
	.long 0xd5, 0xda, 0xe1, 0xe7, 0xef, 0xf0, 0xf7, 0xfe
	.long 0xff, 0x103, 0x107, 0x10d, 0, 0x110, 0x114, 0x117
	.long 0x11e, 0x121, 0x126, 0x12a, 0x12d, 0x12f, 0x138, 0x13d
	.long 0x142, 0x145, 0x148, 0x14e, 0x151, 0x156, 0x159, 0x15b
	.long 0x15d, 0x163, 0x16a, 0x16e, 0x175, 0x17c, 0x180, 0x185
	.long 0x18a, 0x18c, 0x191, 0x198, 0x19f, 0x1a9, 0x1ac, 0x1ae
	.long 0x1b1, 0x1b6, 0x1b9, 0x1bc, 0x1be, 0x1c0, 0x1c2, 0x1c5
	.long 0x1c8, 0x1ce, 0x1d2, 0x1d8, 0x1db, 0x1df, 0x1e3, 0x1e5
	.globl elf_gnu_hash_chain
elf_gnu_hash_chain:
	.incbin "assets/goodloader/elf_gnu_hash_chain.bin"

	.section .leonida.dynstr,"a",@progbits
	.zero 1
	.globl aUnwindResume
aUnwindResume:
	.asciz "_Unwind_Resume"
	.globl aUnwindGetip
aUnwindGetip:
	.asciz "_Unwind_GetIP"
	.globl aZst14setUnexpe
aZst14setUnexpe:
	.asciz "_ZSt14set_unexpectedPFvvE"
	.globl aZst13setTermin
aZst13setTermin:
	.asciz "_ZSt13set_terminatePFvvE"
	.globl aZst15setNewHan
aZst15setNewHan:
	.asciz "_ZSt15set_new_handlerPFvvE"
	.globl aCxaDemangle
aCxaDemangle:
	.asciz "__cxa_demangle"
	.globl aCxaGetGlobals
aCxaGetGlobals:
	.asciz "__cxa_get_globals"
	.globl aCxaGetGlobalsF
aCxaGetGlobalsF:
	.asciz "__cxa_get_globals_fast"
	.globl aCxaGuardAcquir
aCxaGuardAcquir:
	.asciz "__cxa_guard_acquire"
	.globl aCxaGuardReleas
aCxaGuardReleas:
	.asciz "__cxa_guard_release"
	.globl aCxaGuardAbort
aCxaGuardAbort:
	.asciz "__cxa_guard_abort"
	.globl aZst14getUnexpe
aZst14getUnexpe:
	.asciz "_ZSt14get_unexpectedv"
	.globl aZst9terminatev
aZst9terminatev:
	.asciz "_ZSt9terminatev"
	.globl aZst13getTermin
aZst13getTermin:
	.asciz "_ZSt13get_terminatev"
	.globl aZst10unexpecte
aZst10unexpecte:
	.asciz "_ZSt10unexpectedv"
	.globl aZst15getNewHan
aZst15getNewHan:
	.asciz "_ZSt15get_new_handlerv"
	.globl aCxaPureVirtual
aCxaPureVirtual:
	.asciz "__cxa_pure_virtual"
	.globl aZnst9exception
aZnst9exception:
	.asciz "_ZNSt9exceptionD2Ev"
	.globl aZnst9exception_0
aZnst9exception_0:
	.asciz "_ZNSt9exceptionD0Ev"
	.globl aZnst9exception_1
aZnst9exception_1:
	.asciz "_ZNSt9exceptionD1Ev"
	.globl aZnkst9exceptio
aZnkst9exceptio:
	.asciz "_ZNKSt9exception4whatEv"
	.globl aZnst13badExcep
aZnst13badExcep:
	.asciz "_ZNSt13bad_exceptionD0Ev"
	.globl aZnst13badExcep_0
aZnst13badExcep_0:
	.asciz "_ZNSt13bad_exceptionD1Ev"
	.globl aZtvst9badAlloc
aZtvst9badAlloc:
	.asciz "_ZTVSt9bad_alloc"
	.globl aZnst9badAllocd
aZnst9badAllocd:
	.asciz "_ZNSt9bad_allocD0Ev"
	.globl aZnst9badAllocd_0
aZnst9badAllocd_0:
	.asciz "_ZNSt9bad_allocD1Ev"
	.globl aZnkst9badAlloc
aZnkst9badAlloc:
	.asciz "_ZNKSt9bad_alloc4whatEv"
	.globl aZtvst20badArra
aZtvst20badArra:
	.asciz "_ZTVSt20bad_array_new_length"
	.globl aZnst20badArray
aZnst20badArray:
	.asciz "_ZNSt20bad_array_new_lengthD0Ev"
	.globl aZnst20badArray_0
aZnst20badArray_0:
	.asciz "_ZNSt20bad_array_new_lengthD1Ev"
	.globl aZtist9badAlloc
aZtist9badAlloc:
	.asciz "_ZTISt9bad_alloc"
	.globl aZtist20badArra
aZtist20badArra:
	.asciz "_ZTISt20bad_array_new_length"
	.globl aZtvst9exceptio
aZtvst9exceptio:
	.asciz "_ZTVSt9exception"
	.globl aZtist9exceptio
aZtist9exceptio:
	.asciz "_ZTISt9exception"
	.globl aZtsst9exceptio
aZtsst9exceptio:
	.asciz "_ZTSSt9exception"
	.globl aZtvst13badExce
aZtvst13badExce:
	.asciz "_ZTVSt13bad_exception"
	.globl aZtist13badExce
aZtist13badExce:
	.asciz "_ZTISt13bad_exception"
	.globl aZtsst13badExce
aZtsst13badExce:
	.asciz "_ZTSSt13bad_exception"
	.globl aZtsst20badArra
aZtsst20badArra:
	.asciz "_ZTSSt20bad_array_new_length"
	.globl aZtsst9badAlloc
aZtsst9badAlloc:
	.asciz "_ZTSSt9bad_alloc"
	.globl aZnst13badExcep_1
aZnst13badExcep_1:
	.asciz "_ZNSt13bad_exceptionD2Ev"
	.globl aZnst9badAllocd_1
aZnst9badAllocd_1:
	.asciz "_ZNSt9bad_allocD2Ev"
	.globl aZnst20badArray_1
aZnst20badArray_1:
	.asciz "_ZNSt20bad_array_new_lengthD2Ev"
	.globl aZnst11logicErr
aZnst11logicErr:
	.asciz "_ZNSt11logic_errorD2Ev"
	.globl aZtvst11logicEr
aZtvst11logicEr:
	.asciz "_ZTVSt11logic_error"
	.globl aZnst11logicErr_0
aZnst11logicErr_0:
	.asciz "_ZNSt11logic_errorD0Ev"
	.globl aZnst11logicErr_1
aZnst11logicErr_1:
	.asciz "_ZNSt11logic_errorD1Ev"
	.globl aZnkst11logicEr
aZnkst11logicEr:
	.asciz "_ZNKSt11logic_error4whatEv"
	.globl aZnst13runtimeE
aZnst13runtimeE:
	.asciz "_ZNSt13runtime_errorD2Ev"
	.globl aZtvst13runtime
aZtvst13runtime:
	.asciz "_ZTVSt13runtime_error"
	.globl aZnst13runtimeE_0
aZnst13runtimeE_0:
	.asciz "_ZNSt13runtime_errorD0Ev"
	.globl aZnst13runtimeE_1
aZnst13runtimeE_1:
	.asciz "_ZNSt13runtime_errorD1Ev"
	.globl aZnkst13runtime
aZnkst13runtime:
	.asciz "_ZNKSt13runtime_error4whatEv"
	.globl aZnst12domainEr
aZnst12domainEr:
	.asciz "_ZNSt12domain_errorD0Ev"
	.globl aZnst12domainEr_0
aZnst12domainEr_0:
	.asciz "_ZNSt12domain_errorD1Ev"
	.globl aZnst16invalidA
aZnst16invalidA:
	.asciz "_ZNSt16invalid_argumentD0Ev"
	.globl aZnst16invalidA_0
aZnst16invalidA_0:
	.asciz "_ZNSt16invalid_argumentD1Ev"
	.globl aZnst12lengthEr
aZnst12lengthEr:
	.asciz "_ZNSt12length_errorD0Ev"
	.globl aZnst12lengthEr_0
aZnst12lengthEr_0:
	.asciz "_ZNSt12length_errorD1Ev"
	.globl aZnst12outOfRan
aZnst12outOfRan:
	.asciz "_ZNSt12out_of_rangeD0Ev"
	.globl aZnst12outOfRan_0
aZnst12outOfRan_0:
	.asciz "_ZNSt12out_of_rangeD1Ev"
	.globl aZnst11rangeErr
aZnst11rangeErr:
	.asciz "_ZNSt11range_errorD0Ev"
	.globl aZnst11rangeErr_0
aZnst11rangeErr_0:
	.asciz "_ZNSt11range_errorD1Ev"
	.globl aZnst14overflow
aZnst14overflow:
	.asciz "_ZNSt14overflow_errorD0Ev"
	.globl aZnst14overflow_0
aZnst14overflow_0:
	.asciz "_ZNSt14overflow_errorD1Ev"
	.globl aZnst15underflo
aZnst15underflo:
	.asciz "_ZNSt15underflow_errorD0Ev"
	.globl aZnst15underflo_0
aZnst15underflo_0:
	.asciz "_ZNSt15underflow_errorD1Ev"
	.globl aZtist11logicEr
aZtist11logicEr:
	.asciz "_ZTISt11logic_error"
	.globl aZtist13runtime
aZtist13runtime:
	.asciz "_ZTISt13runtime_error"
	.globl aZtvst12domainE
aZtvst12domainE:
	.asciz "_ZTVSt12domain_error"
	.globl aZtist12domainE
aZtist12domainE:
	.asciz "_ZTISt12domain_error"
	.globl aZtsst12domainE
aZtsst12domainE:
	.asciz "_ZTSSt12domain_error"
	.globl aZtsst11logicEr
aZtsst11logicEr:
	.asciz "_ZTSSt11logic_error"
	.globl aZtvst16invalid
aZtvst16invalid:
	.asciz "_ZTVSt16invalid_argument"
	.globl aZtist16invalid
aZtist16invalid:
	.asciz "_ZTISt16invalid_argument"
	.globl aZtsst16invalid
aZtsst16invalid:
	.asciz "_ZTSSt16invalid_argument"
	.globl aZtvst12lengthE
aZtvst12lengthE:
	.asciz "_ZTVSt12length_error"
	.globl aZtist12lengthE
aZtist12lengthE:
	.asciz "_ZTISt12length_error"
	.globl aZtsst12lengthE
aZtsst12lengthE:
	.asciz "_ZTSSt12length_error"
	.globl aZtvst12outOfRa
aZtvst12outOfRa:
	.asciz "_ZTVSt12out_of_range"
	.globl aZtist12outOfRa
aZtist12outOfRa:
	.asciz "_ZTISt12out_of_range"
	.globl aZtsst12outOfRa
aZtsst12outOfRa:
	.asciz "_ZTSSt12out_of_range"
	.globl aZtvst11rangeEr
aZtvst11rangeEr:
	.asciz "_ZTVSt11range_error"
	.globl aZtist11rangeEr
aZtist11rangeEr:
	.asciz "_ZTISt11range_error"
	.globl aZtsst11rangeEr
aZtsst11rangeEr:
	.asciz "_ZTSSt11range_error"
	.globl aZtsst13runtime
aZtsst13runtime:
	.asciz "_ZTSSt13runtime_error"
	.globl aZtvst14overflo
aZtvst14overflo:
	.asciz "_ZTVSt14overflow_error"
	.globl aZtist14overflo
aZtist14overflo:
	.asciz "_ZTISt14overflow_error"
	.globl aZtsst14overflo
aZtsst14overflo:
	.asciz "_ZTSSt14overflow_error"
	.globl aZtvst15underfl
aZtvst15underfl:
	.asciz "_ZTVSt15underflow_error"
	.globl aZtist15underfl
aZtist15underfl:
	.asciz "_ZTISt15underflow_error"
	.globl aZtsst15underfl
aZtsst15underfl:
	.asciz "_ZTSSt15underflow_error"
	.globl aZnst12domainEr_1
aZnst12domainEr_1:
	.asciz "_ZNSt12domain_errorD2Ev"
	.globl aZnst16invalidA_1
aZnst16invalidA_1:
	.asciz "_ZNSt16invalid_argumentD2Ev"
	.globl aZnst12lengthEr_1
aZnst12lengthEr_1:
	.asciz "_ZNSt12length_errorD2Ev"
	.globl aZnst12outOfRan_1
aZnst12outOfRan_1:
	.asciz "_ZNSt12out_of_rangeD2Ev"
	.globl aZnst11rangeErr_1
aZnst11rangeErr_1:
	.asciz "_ZNSt11range_errorD2Ev"
	.globl aZnst14overflow_1
aZnst14overflow_1:
	.asciz "_ZNSt14overflow_errorD2Ev"
	.globl aZnst15underflo_1
aZnst15underflo_1:
	.asciz "_ZNSt15underflow_errorD2Ev"
	.globl aZnst9typeInfod
aZnst9typeInfod:
	.asciz "_ZNSt9type_infoD2Ev"
	.globl aZnst9typeInfod_0
aZnst9typeInfod_0:
	.asciz "_ZNSt9type_infoD0Ev"
	.globl aZnst9typeInfod_1
aZnst9typeInfod_1:
	.asciz "_ZNSt9type_infoD1Ev"
	.globl aZtvst8badCast
aZtvst8badCast:
	.asciz "_ZTVSt8bad_cast"
	.globl aZnst8badCastd2
aZnst8badCastd2:
	.asciz "_ZNSt8bad_castD2Ev"
	.globl aZnst8badCastd0
aZnst8badCastd0:
	.asciz "_ZNSt8bad_castD0Ev"
	.globl aZnst8badCastd1
aZnst8badCastd1:
	.asciz "_ZNSt8bad_castD1Ev"
	.globl aZnkst8badCast4
aZnkst8badCast4:
	.asciz "_ZNKSt8bad_cast4whatEv"
	.globl aZtvst10badType
aZtvst10badType:
	.asciz "_ZTVSt10bad_typeid"
	.globl aZnst10badTypei
aZnst10badTypei:
	.asciz "_ZNSt10bad_typeidD2Ev"
	.globl aZnst10badTypei_0
aZnst10badTypei_0:
	.asciz "_ZNSt10bad_typeidD0Ev"
	.globl aZnst10badTypei_1
aZnst10badTypei_1:
	.asciz "_ZNSt10bad_typeidD1Ev"
	.globl aZnkst10badType
aZnkst10badType:
	.asciz "_ZNKSt10bad_typeid4whatEv"
	.globl aZtist8badCast
aZtist8badCast:
	.asciz "_ZTISt8bad_cast"
	.globl aZtist10badType
aZtist10badType:
	.asciz "_ZTISt10bad_typeid"
	.globl aZtvst9typeInfo
aZtvst9typeInfo:
	.asciz "_ZTVSt9type_info"
	.globl aZtist9typeInfo
aZtist9typeInfo:
	.asciz "_ZTISt9type_info"
	.globl aZtsst9typeInfo
aZtsst9typeInfo:
	.asciz "_ZTSSt9type_info"
	.globl aZtsst8badCast
aZtsst8badCast:
	.asciz "_ZTSSt8bad_cast"
	.globl aZtsst10badType
aZtsst10badType:
	.asciz "_ZTSSt10bad_typeid"
	.globl aZn10Cxxabiv123
aZn10Cxxabiv123:
	.asciz "_ZN10__cxxabiv123__fundamental_type_infoD0Ev"
	.globl aZn10Cxxabiv123_0
aZn10Cxxabiv123_0:
	.asciz "_ZN10__cxxabiv123__fundamental_type_infoD1Ev"
	.globl aZn10Cxxabiv117
aZn10Cxxabiv117:
	.asciz "_ZN10__cxxabiv117__array_type_infoD0Ev"
	.globl aZn10Cxxabiv117_0
aZn10Cxxabiv117_0:
	.asciz "_ZN10__cxxabiv117__array_type_infoD1Ev"
	.globl aZn10Cxxabiv120
aZn10Cxxabiv120:
	.asciz "_ZN10__cxxabiv120__function_type_infoD0Ev"
	.globl aZn10Cxxabiv120_0
aZn10Cxxabiv120_0:
	.asciz "_ZN10__cxxabiv120__function_type_infoD1Ev"
	.globl aZn10Cxxabiv116
aZn10Cxxabiv116:
	.asciz "_ZN10__cxxabiv116__enum_type_infoD0Ev"
	.globl aZn10Cxxabiv116_0
aZn10Cxxabiv116_0:
	.asciz "_ZN10__cxxabiv116__enum_type_infoD1Ev"
	.globl aZn10Cxxabiv117_1
aZn10Cxxabiv117_1:
	.asciz "_ZN10__cxxabiv117__class_type_infoD0Ev"
	.globl aZn10Cxxabiv117_2
aZn10Cxxabiv117_2:
	.asciz "_ZN10__cxxabiv117__class_type_infoD1Ev"
	.globl aZn10Cxxabiv120_1
aZn10Cxxabiv120_1:
	.asciz "_ZN10__cxxabiv120__si_class_type_infoD0Ev"
	.globl aZn10Cxxabiv120_2
aZn10Cxxabiv120_2:
	.asciz "_ZN10__cxxabiv120__si_class_type_infoD1Ev"
	.globl aZn10Cxxabiv121
aZn10Cxxabiv121:
	.asciz "_ZN10__cxxabiv121__vmi_class_type_infoD0Ev"
	.globl aZn10Cxxabiv121_0
aZn10Cxxabiv121_0:
	.asciz "_ZN10__cxxabiv121__vmi_class_type_infoD1Ev"
	.globl aZn10Cxxabiv117_3
aZn10Cxxabiv117_3:
	.asciz "_ZN10__cxxabiv117__pbase_type_infoD0Ev"
	.globl aZn10Cxxabiv117_4
aZn10Cxxabiv117_4:
	.asciz "_ZN10__cxxabiv117__pbase_type_infoD1Ev"
	.globl aZn10Cxxabiv119
aZn10Cxxabiv119:
	.asciz "_ZN10__cxxabiv119__pointer_type_infoD0Ev"
	.globl aZn10Cxxabiv119_0
aZn10Cxxabiv119_0:
	.asciz "_ZN10__cxxabiv119__pointer_type_infoD1Ev"
	.globl aZn10Cxxabiv129
aZn10Cxxabiv129:
	.asciz "_ZN10__cxxabiv129__pointer_to_member_type_infoD0Ev"
	.globl aZn10Cxxabiv129_0
aZn10Cxxabiv129_0:
	.asciz "_ZN10__cxxabiv129__pointer_to_member_type_infoD1Ev"
	.globl aZtin10Cxxabiv1
aZtin10Cxxabiv1:
	.asciz "_ZTIN10__cxxabiv117__class_type_infoE"
	.globl aDynamicCast
aDynamicCast:
	.asciz "__dynamic_cast"
	.globl aZtin10Cxxabiv1_0
aZtin10Cxxabiv1_0:
	.asciz "_ZTIN10__cxxabiv117__pbase_type_infoE"
	.globl aZtsdn
aZtsdn:
	.asciz "_ZTSDn"
	.globl aZtin10Cxxabiv1_1
aZtin10Cxxabiv1_1:
	.asciz "_ZTIN10__cxxabiv119__pointer_type_infoE"
	.globl aZtsv
aZtsv:
	.asciz "_ZTSv"
	.globl aZtin10Cxxabiv1_2
aZtin10Cxxabiv1_2:
	.asciz "_ZTIN10__cxxabiv120__function_type_infoE"
	.globl aZtin10Cxxabiv1_3
aZtin10Cxxabiv1_3:
	.asciz "_ZTIN10__cxxabiv129__pointer_to_member_type_infoE"
	.globl aZtvn10Cxxabiv1
aZtvn10Cxxabiv1:
	.asciz "_ZTVN10__cxxabiv120__si_class_type_infoE"
	.globl aZtsn10Cxxabiv1
aZtsn10Cxxabiv1:
	.asciz "_ZTSN10__cxxabiv117__class_type_infoE"
	.globl aZtsn10Cxxabiv1_0
aZtsn10Cxxabiv1_0:
	.asciz "_ZTSN10__cxxabiv117__pbase_type_infoE"
	.globl aZtsn10Cxxabiv1_1
aZtsn10Cxxabiv1_1:
	.asciz "_ZTSN10__cxxabiv119__pointer_type_infoE"
	.globl aZtsn10Cxxabiv1_2
aZtsn10Cxxabiv1_2:
	.asciz "_ZTSN10__cxxabiv120__function_type_infoE"
	.globl aZtsn10Cxxabiv1_3
aZtsn10Cxxabiv1_3:
	.asciz "_ZTSN10__cxxabiv129__pointer_to_member_type_infoE"
	.globl aZtvn10Cxxabiv1_0
aZtvn10Cxxabiv1_0:
	.asciz "_ZTVN10__cxxabiv123__fundamental_type_infoE"
	.globl aZtin10Cxxabiv1_4
aZtin10Cxxabiv1_4:
	.asciz "_ZTIN10__cxxabiv123__fundamental_type_infoE"
	.globl aZtsn10Cxxabiv1_4
aZtsn10Cxxabiv1_4:
	.asciz "_ZTSN10__cxxabiv123__fundamental_type_infoE"
	.globl aZtiv
aZtiv:
	.asciz "_ZTIv"
	.globl aZtspv
aZtspv:
	.asciz "_ZTSPv"
	.globl aZtipv
aZtipv:
	.asciz "_ZTIPv"
	.globl aZtvn10Cxxabiv1_1
aZtvn10Cxxabiv1_1:
	.asciz "_ZTVN10__cxxabiv119__pointer_type_infoE"
	.globl aZtspkv
aZtspkv:
	.asciz "_ZTSPKv"
	.globl aZtipkv
aZtipkv:
	.asciz "_ZTIPKv"
	.globl aZtidn
aZtidn:
	.asciz "_ZTIDn"
	.globl aZtspdn
aZtspdn:
	.asciz "_ZTSPDn"
	.globl aZtipdn
aZtipdn:
	.asciz "_ZTIPDn"
	.globl aZtspkdn
aZtspkdn:
	.asciz "_ZTSPKDn"
	.globl aZtipkdn
aZtipkdn:
	.asciz "_ZTIPKDn"
	.globl aZtsb
aZtsb:
	.asciz "_ZTSb"
	.globl aZtib
aZtib:
	.asciz "_ZTIb"
	.globl aZtspb
aZtspb:
	.asciz "_ZTSPb"
	.globl aZtipb
aZtipb:
	.asciz "_ZTIPb"
	.globl aZtspkb
aZtspkb:
	.asciz "_ZTSPKb"
	.globl aZtipkb
aZtipkb:
	.asciz "_ZTIPKb"
	.globl aZtsw
aZtsw:
	.asciz "_ZTSw"
	.globl aZtiw
aZtiw:
	.asciz "_ZTIw"
	.globl aZtspw
aZtspw:
	.asciz "_ZTSPw"
	.globl aZtipw
aZtipw:
	.asciz "_ZTIPw"
	.globl aZtspkw
aZtspkw:
	.asciz "_ZTSPKw"
	.globl aZtipkw
aZtipkw:
	.asciz "_ZTIPKw"
	.globl aZtsc
aZtsc:
	.asciz "_ZTSc"
	.globl aZtic
aZtic:
	.asciz "_ZTIc"
	.globl aZtspc
aZtspc:
	.asciz "_ZTSPc"
	.globl aZtipc
aZtipc:
	.asciz "_ZTIPc"
	.globl aZtspkc
aZtspkc:
	.asciz "_ZTSPKc"
	.globl aZtipkc
aZtipkc:
	.asciz "_ZTIPKc"
	.globl aZtsh
aZtsh:
	.asciz "_ZTSh"
	.globl aZtih
aZtih:
	.asciz "_ZTIh"
	.globl aZtsph
aZtsph:
	.asciz "_ZTSPh"
	.globl aZtiph
aZtiph:
	.asciz "_ZTIPh"
	.globl aZtspkh
aZtspkh:
	.asciz "_ZTSPKh"
	.globl aZtipkh
aZtipkh:
	.asciz "_ZTIPKh"
	.globl aZtsa
aZtsa:
	.asciz "_ZTSa"
	.globl aZtia
aZtia:
	.asciz "_ZTIa"
	.globl aZtspa
aZtspa:
	.asciz "_ZTSPa"
	.globl aZtipa
aZtipa:
	.asciz "_ZTIPa"
	.globl aZtspka
aZtspka:
	.asciz "_ZTSPKa"
	.globl aZtipka
aZtipka:
	.asciz "_ZTIPKa"
	.globl aZtss
aZtss:
	.asciz "_ZTSs"
	.globl aZtis
aZtis:
	.asciz "_ZTIs"
	.globl aZtsps
aZtsps:
	.asciz "_ZTSPs"
	.globl aZtips
aZtips:
	.asciz "_ZTIPs"
	.globl aZtspks
aZtspks:
	.asciz "_ZTSPKs"
	.globl aZtipks
aZtipks:
	.asciz "_ZTIPKs"
	.globl aZtst
aZtst:
	.asciz "_ZTSt"
	.globl aZtit
aZtit:
	.asciz "_ZTIt"
	.globl aZtspt
aZtspt:
	.asciz "_ZTSPt"
	.globl aZtipt
aZtipt:
	.asciz "_ZTIPt"
	.globl aZtspkt
aZtspkt:
	.asciz "_ZTSPKt"
	.globl aZtipkt
aZtipkt:
	.asciz "_ZTIPKt"
	.globl aZtsi
aZtsi:
	.asciz "_ZTSi"
	.globl aZtii
aZtii:
	.asciz "_ZTIi"
	.globl aZtspi
aZtspi:
	.asciz "_ZTSPi"
	.globl aZtipi
aZtipi:
	.asciz "_ZTIPi"
	.globl aZtspki
aZtspki:
	.asciz "_ZTSPKi"
	.globl aZtipki
aZtipki:
	.asciz "_ZTIPKi"
	.globl aZtsj
aZtsj:
	.asciz "_ZTSj"
	.globl aZtij
aZtij:
	.asciz "_ZTIj"
	.globl aZtspj
aZtspj:
	.asciz "_ZTSPj"
	.globl aZtipj
aZtipj:
	.asciz "_ZTIPj"
	.globl aZtspkj
aZtspkj:
	.asciz "_ZTSPKj"
	.globl aZtipkj
aZtipkj:
	.asciz "_ZTIPKj"
	.globl aZtsl
aZtsl:
	.asciz "_ZTSl"
	.globl aZtil
aZtil:
	.asciz "_ZTIl"
	.globl aZtspl
aZtspl:
	.asciz "_ZTSPl"
	.globl aZtipl
aZtipl:
	.asciz "_ZTIPl"
	.globl aZtspkl
aZtspkl:
	.asciz "_ZTSPKl"
	.globl aZtipkl
aZtipkl:
	.asciz "_ZTIPKl"
	.globl aZtsm
aZtsm:
	.asciz "_ZTSm"
	.globl aZtim
aZtim:
	.asciz "_ZTIm"
	.globl aZtspm
aZtspm:
	.asciz "_ZTSPm"
	.globl aZtipm
aZtipm:
	.asciz "_ZTIPm"
	.globl aZtspkm
aZtspkm:
	.asciz "_ZTSPKm"
	.globl aZtipkm
aZtipkm:
	.asciz "_ZTIPKm"
	.globl aZtsx
aZtsx:
	.asciz "_ZTSx"
	.globl aZtix
aZtix:
	.asciz "_ZTIx"
	.globl aZtspx
aZtspx:
	.asciz "_ZTSPx"
	.globl aZtipx
aZtipx:
	.asciz "_ZTIPx"
	.globl aZtspkx
aZtspkx:
	.asciz "_ZTSPKx"
	.globl aZtipkx
aZtipkx:
	.asciz "_ZTIPKx"
	.globl aZtsy
aZtsy:
	.asciz "_ZTSy"
	.globl aZtiy
aZtiy:
	.asciz "_ZTIy"
	.globl aZtspy
aZtspy:
	.asciz "_ZTSPy"
	.globl aZtipy
aZtipy:
	.asciz "_ZTIPy"
	.globl aZtspky
aZtspky:
	.asciz "_ZTSPKy"
	.globl aZtipky
aZtipky:
	.asciz "_ZTIPKy"
	.globl aZtin
aZtin:
	.asciz "_ZTIn"
	.globl aZtipn
aZtipn:
	.asciz "_ZTIPn"
	.globl aZtipkn
aZtipkn:
	.asciz "_ZTIPKn"
	.globl aZtio
aZtio:
	.asciz "_ZTIo"
	.globl aZtipo
aZtipo:
	.asciz "_ZTIPo"
	.globl aZtipko
aZtipko:
	.asciz "_ZTIPKo"
	.globl aZtidh
aZtidh:
	.asciz "_ZTIDh"
	.globl aZtipdh
aZtipdh:
	.asciz "_ZTIPDh"
	.globl aZtipkdh
aZtipkdh:
	.asciz "_ZTIPKDh"
	.globl aZtsf
aZtsf:
	.asciz "_ZTSf"
	.globl aZtif
aZtif:
	.asciz "_ZTIf"
	.globl aZtspf
aZtspf:
	.asciz "_ZTSPf"
	.globl aZtipf
aZtipf:
	.asciz "_ZTIPf"
	.globl aZtspkf
aZtspkf:
	.asciz "_ZTSPKf"
	.globl aZtipkf
aZtipkf:
	.asciz "_ZTIPKf"
	.globl aZtsd
aZtsd:
	.asciz "_ZTSd"
	.globl aZtid
aZtid:
	.asciz "_ZTId"
	.globl aZtspd
aZtspd:
	.asciz "_ZTSPd"
	.globl aZtipd
aZtipd:
	.asciz "_ZTIPd"
	.globl aZtspkd
aZtspkd:
	.asciz "_ZTSPKd"
	.globl aZtipkd
aZtipkd:
	.asciz "_ZTIPKd"
	.globl aZtse
aZtse:
	.asciz "_ZTSe"
	.globl aZtie
aZtie:
	.asciz "_ZTIe"
	.globl aZtspe
aZtspe:
	.asciz "_ZTSPe"
	.globl aZtipe
aZtipe:
	.asciz "_ZTIPe"
	.globl aZtspke
aZtspke:
	.asciz "_ZTSPKe"
	.globl aZtipke
aZtipke:
	.asciz "_ZTIPKe"
	.globl aZtsds
aZtsds:
	.asciz "_ZTSDs"
	.globl aZtids
aZtids:
	.asciz "_ZTIDs"
	.globl aZtspds
aZtspds:
	.asciz "_ZTSPDs"
	.globl aZtipds
aZtipds:
	.asciz "_ZTIPDs"
	.globl aZtspkds
aZtspkds:
	.asciz "_ZTSPKDs"
	.globl aZtipkds
aZtipkds:
	.asciz "_ZTIPKDs"
	.globl aZtsdi
aZtsdi:
	.asciz "_ZTSDi"
	.globl aZtidi
aZtidi:
	.asciz "_ZTIDi"
	.globl aZtspdi
aZtspdi:
	.asciz "_ZTSPDi"
	.globl aZtipdi
aZtipdi:
	.asciz "_ZTIPDi"
	.globl aZtspkdi
aZtspkdi:
	.asciz "_ZTSPKDi"
	.globl aZtipkdi
aZtipkdi:
	.asciz "_ZTIPKDi"
	.globl aZtvn10Cxxabiv1_2
aZtvn10Cxxabiv1_2:
	.asciz "_ZTVN10__cxxabiv117__array_type_infoE"
	.globl aZtin10Cxxabiv1_5
aZtin10Cxxabiv1_5:
	.asciz "_ZTIN10__cxxabiv117__array_type_infoE"
	.globl aZtsn10Cxxabiv1_5
aZtsn10Cxxabiv1_5:
	.asciz "_ZTSN10__cxxabiv117__array_type_infoE"
	.globl aZtvn10Cxxabiv1_3
aZtvn10Cxxabiv1_3:
	.asciz "_ZTVN10__cxxabiv120__function_type_infoE"
	.globl aZtvn10Cxxabiv1_4
aZtvn10Cxxabiv1_4:
	.asciz "_ZTVN10__cxxabiv116__enum_type_infoE"
	.globl aZtin10Cxxabiv1_6
aZtin10Cxxabiv1_6:
	.asciz "_ZTIN10__cxxabiv116__enum_type_infoE"
	.globl aZtsn10Cxxabiv1_6
aZtsn10Cxxabiv1_6:
	.asciz "_ZTSN10__cxxabiv116__enum_type_infoE"
	.globl aZtvn10Cxxabiv1_5
aZtvn10Cxxabiv1_5:
	.asciz "_ZTVN10__cxxabiv117__class_type_infoE"
	.globl aZtin10Cxxabiv1_7
aZtin10Cxxabiv1_7:
	.asciz "_ZTIN10__cxxabiv120__si_class_type_infoE"
	.globl aZtsn10Cxxabiv1_7
aZtsn10Cxxabiv1_7:
	.asciz "_ZTSN10__cxxabiv120__si_class_type_infoE"
	.globl aZtvn10Cxxabiv1_6
aZtvn10Cxxabiv1_6:
	.asciz "_ZTVN10__cxxabiv121__vmi_class_type_infoE"
	.globl aZtin10Cxxabiv1_8
aZtin10Cxxabiv1_8:
	.asciz "_ZTIN10__cxxabiv121__vmi_class_type_infoE"
	.globl aZtsn10Cxxabiv1_8
aZtsn10Cxxabiv1_8:
	.asciz "_ZTSN10__cxxabiv121__vmi_class_type_infoE"
	.globl aZtvn10Cxxabiv1_7
aZtvn10Cxxabiv1_7:
	.asciz "_ZTVN10__cxxabiv117__pbase_type_infoE"
	.globl aZtvn10Cxxabiv1_8
aZtvn10Cxxabiv1_8:
	.asciz "_ZTVN10__cxxabiv129__pointer_to_member_type_infoE"
	.globl aZn10Cxxabiv123_1
aZn10Cxxabiv123_1:
	.asciz "_ZN10__cxxabiv123__fundamental_type_infoD2Ev"
	.globl aZn10Cxxabiv117_5
aZn10Cxxabiv117_5:
	.asciz "_ZN10__cxxabiv117__array_type_infoD2Ev"
	.globl aZn10Cxxabiv120_3
aZn10Cxxabiv120_3:
	.asciz "_ZN10__cxxabiv120__function_type_infoD2Ev"
	.globl aZn10Cxxabiv116_1
aZn10Cxxabiv116_1:
	.asciz "_ZN10__cxxabiv116__enum_type_infoD2Ev"
	.globl aZn10Cxxabiv117_6
aZn10Cxxabiv117_6:
	.asciz "_ZN10__cxxabiv117__class_type_infoD2Ev"
	.globl aZn10Cxxabiv120_4
aZn10Cxxabiv120_4:
	.asciz "_ZN10__cxxabiv120__si_class_type_infoD2Ev"
	.globl aZn10Cxxabiv121_1
aZn10Cxxabiv121_1:
	.asciz "_ZN10__cxxabiv121__vmi_class_type_infoD2Ev"
	.globl aZn10Cxxabiv117_7
aZn10Cxxabiv117_7:
	.asciz "_ZN10__cxxabiv117__pbase_type_infoD2Ev"
	.globl aZn10Cxxabiv119_1
aZn10Cxxabiv119_1:
	.asciz "_ZN10__cxxabiv119__pointer_type_infoD2Ev"
	.globl aZn10Cxxabiv129_1
aZn10Cxxabiv129_1:
	.asciz "_ZN10__cxxabiv129__pointer_to_member_type_infoD2Ev"
	.globl aZnwm
aZnwm:
	.asciz "_Znwm"
	.globl aZnwmrkst9nothr
aZnwmrkst9nothr:
	.asciz "_ZnwmRKSt9nothrow_t"
	.globl aZnam
aZnam:
	.asciz "_Znam"
	.globl aZnamrkst9nothr
aZnamrkst9nothr:
	.asciz "_ZnamRKSt9nothrow_t"
	.globl aZdlpv
aZdlpv:
	.asciz "_ZdlPv"
	.globl aZdlpvrkst9noth
aZdlpvrkst9noth:
	.asciz "_ZdlPvRKSt9nothrow_t"
	.globl aZdlpvm
aZdlpvm:
	.asciz "_ZdlPvm"
	.globl aZdapv
aZdapv:
	.asciz "_ZdaPv"
	.globl aZdapvrkst9noth
aZdapvrkst9noth:
	.asciz "_ZdaPvRKSt9nothrow_t"
	.globl aZdapvm
aZdapvm:
	.asciz "_ZdaPvm"
	.globl aZnwmst11alignV
aZnwmst11alignV:
	.asciz "_ZnwmSt11align_val_t"
	.globl aZnwmst11alignV_0
aZnwmst11alignV_0:
	.asciz "_ZnwmSt11align_val_tRKSt9nothrow_t"
	.globl aZnamst11alignV
aZnamst11alignV:
	.asciz "_ZnamSt11align_val_t"
	.globl aZnamst11alignV_0
aZnamst11alignV_0:
	.asciz "_ZnamSt11align_val_tRKSt9nothrow_t"
	.globl aZdlpvst11align
aZdlpvst11align:
	.asciz "_ZdlPvSt11align_val_t"
	.globl aZdlpvst11align_0
aZdlpvst11align_0:
	.asciz "_ZdlPvSt11align_val_tRKSt9nothrow_t"
	.globl aZdlpvmst11alig
aZdlpvmst11alig:
	.asciz "_ZdlPvmSt11align_val_t"
	.globl aZdapvst11align
aZdapvst11align:
	.asciz "_ZdaPvSt11align_val_t"
	.globl aZdapvst11align_0
aZdapvst11align_0:
	.asciz "_ZdaPvSt11align_val_tRKSt9nothrow_t"
	.globl aZdapvmst11alig
aZdapvmst11alig:
	.asciz "_ZdaPvmSt11align_val_t"
	.globl aCxaAllocateExc
aCxaAllocateExc:
	.asciz "__cxa_allocate_exception"
	.globl aCxaBeginCatch
aCxaBeginCatch:
	.asciz "__cxa_begin_catch"
	.globl aCxaFreeExcepti
aCxaFreeExcepti:
	.asciz "__cxa_free_exception"
	.globl aCxaAllocateDep
aCxaAllocateDep:
	.asciz "__cxa_allocate_dependent_exception"
	.globl aCxaFreeDepende
aCxaFreeDepende:
	.asciz "__cxa_free_dependent_exception"
	.globl aCxaThrow
aCxaThrow:
	.asciz "__cxa_throw"
	.globl aCxaGetExceptio
aCxaGetExceptio:
	.asciz "__cxa_get_exception_ptr"
	.globl aCxaEndCatch
aCxaEndCatch:
	.asciz "__cxa_end_catch"
	.globl aCxaDecrementEx
aCxaDecrementEx:
	.asciz "__cxa_decrement_exception_refcount"
	.globl aCxaCurrentExce
aCxaCurrentExce:
	.asciz "__cxa_current_exception_type"
	.globl aCxaRethrow
aCxaRethrow:
	.asciz "__cxa_rethrow"
	.globl aCxaIncrementEx
aCxaIncrementEx:
	.asciz "__cxa_increment_exception_refcount"
	.globl aCxaCurrentPrim
aCxaCurrentPrim:
	.asciz "__cxa_current_primary_exception"
	.globl aCxaRethrowPrim
aCxaRethrowPrim:
	.asciz "__cxa_rethrow_primary_exception"
	.globl aGxxPersonality
aGxxPersonality:
	.asciz "__gxx_personality_v0"
	.globl aCxaCallUnexpec
aCxaCallUnexpec:
	.asciz "__cxa_call_unexpected"
	.globl aZst18uncaughtE
aZst18uncaughtE:
	.asciz "_ZSt18uncaught_exceptionv"
	.globl aZtvst16nestedE
aZtvst16nestedE:
	.asciz "_ZTVSt16nested_exception"
	.globl aZnst16nestedEx
aZnst16nestedEx:
	.asciz "_ZNSt16nested_exceptionD2Ev"
	.globl aZnst16nestedEx_0
aZnst16nestedEx_0:
	.asciz "_ZNSt16nested_exceptionD0Ev"
	.globl aZnst16nestedEx_1
aZnst16nestedEx_1:
	.asciz "_ZNSt16nested_exceptionD1Ev"
	.globl aZtist16nestedE
aZtist16nestedE:
	.asciz "_ZTISt16nested_exception"
	.globl aZtsst16nestedE
aZtsst16nestedE:
	.asciz "_ZTSSt16nested_exception"
	.globl aStrcasecmp
aStrcasecmp:
	.asciz "strcasecmp"
	.globl aDup
aDup:
	.asciz "dup"
	.globl aMemmove
aMemmove:
	.asciz "memmove"
	.globl aOpen
aOpen:
	.asciz "open"
	.globl aWrite
aWrite:
	.asciz "write"
	.globl aMemcmp
aMemcmp:
	.asciz "memcmp"
	.globl aClose
aClose:
	.asciz "close"
	.globl aRename
aRename:
	.asciz "rename"
	.globl aUnlink
aUnlink:
	.asciz "unlink"
	.globl aFstat
aFstat:
	.asciz "fstat"
	.globl aRead
aRead:
	.asciz "read"
	.globl aMemset
aMemset:
	.asciz "memset"
	.globl aPthreadCreate
aPthreadCreate:
	.asciz "pthread_create"
	.globl aPthreadSetspec
aPthreadSetspec:
	.asciz "pthread_setspecific"
	.globl aMalloc
aMalloc:
	.asciz "malloc"
	.globl aFree
aFree:
	.asciz "free"
	.globl aAlignedAlloc
aAlignedAlloc:
	.asciz "aligned_alloc"
	.globl aPthreadOnce
aPthreadOnce:
	.asciz "pthread_once"
	.globl aPthreadGetspec
aPthreadGetspec:
	.asciz "pthread_getspecific"
	.globl aPthreadKeyCrea
aPthreadKeyCrea:
	.asciz "pthread_key_create"
	.globl aPthreadMutexLo
aPthreadMutexLo:
	.asciz "pthread_mutex_lock"
	.globl aPthreadMutexUn
aPthreadMutexUn:
	.asciz "pthread_mutex_unlock"
	.globl aCalloc
aCalloc:
	.asciz "calloc"
	.globl aStderrp
aStderrp:
	.asciz "__stderrp"
	.globl aFwrite
aFwrite:
	.asciz "fwrite"
	.globl aVfprintf
aVfprintf:
	.asciz "vfprintf"
	.globl aFputc
aFputc:
	.asciz "fputc"
	.globl aAbort
aAbort:
	.asciz "abort"
	.globl aFprintf
aFprintf:
	.asciz "fprintf"
	.globl aFflush
aFflush:
	.asciz "fflush"
	.globl aGetenv
aGetenv:
	.asciz "getenv"
	.globl aPthreadRwlockW
aPthreadRwlockW:
	.asciz "pthread_rwlock_wrlock"
	.globl aPthreadRwlockU
aPthreadRwlockU:
	.asciz "pthread_rwlock_unlock"
	.globl aMemcpy
aMemcpy:
	.asciz "memcpy"
	.globl aPthreadRwlockR
aPthreadRwlockR:
	.asciz "pthread_rwlock_rdlock"
	.globl aStrcmp
aStrcmp:
	.asciz "strcmp"
	.globl aStrlen
aStrlen:
	.asciz "strlen"
	.globl aRealloc
aRealloc:
	.asciz "realloc"
	.globl aFputs
aFputs:
	.asciz "fputs"
	.globl aMemchr
aMemchr:
	.asciz "memchr"
	.globl aIsxdigit
aIsxdigit:
	.asciz "isxdigit"
	.globl aSnprintf
aSnprintf:
	.asciz "snprintf"
	.globl aClockGettime
aClockGettime:
	.asciz "clock_gettime"
	.globl aError
aError:
	.asciz "__error"
	.globl aStrerrorR
aStrerrorR:
	.asciz "strerror_r"
	.globl aPthreadCondWai
aPthreadCondWai:
	.asciz "pthread_cond_wait"
	.globl aPthreadCondBro
aPthreadCondBro:
	.asciz "pthread_cond_broadcast"
	.globl aWcslen
aWcslen:
	.asciz "wcslen"
	.globl aWmemchr
aWmemchr:
	.asciz "wmemchr"
	.globl aWmemcmp
aWmemcmp:
	.asciz "wmemcmp"
	.globl aStrtoul
aStrtoul:
	.asciz "strtoul"
	.globl aStrtoll
aStrtoll:
	.asciz "strtoll"
	.globl aStrtoull
aStrtoull:
	.asciz "strtoull"
	.globl aStrtof
aStrtof:
	.asciz "strtof"
	.globl aStrtod
aStrtod:
	.asciz "strtod"
	.globl aStrtold
aStrtold:
	.asciz "strtold"
	.globl aWcstoul
aWcstoul:
	.asciz "wcstoul"
	.globl aWcstoll
aWcstoll:
	.asciz "wcstoll"
	.globl aWcstoull
aWcstoull:
	.asciz "wcstoull"
	.globl aWcstof
aWcstof:
	.asciz "wcstof"
	.globl aWcstod
aWcstod:
	.asciz "wcstod"
	.globl aWcstold
aWcstold:
	.asciz "wcstold"
	.globl aSwprintf
aSwprintf:
	.asciz "swprintf"
	.globl aStrtol
aStrtol:
	.asciz "strtol"
	.globl aWcstol
aWcstol:
	.asciz "wcstol"
	.globl aPthreadJoin
aPthreadJoin:
	.asciz "pthread_join"
	.globl aPthreadDetach
aPthreadDetach:
	.asciz "pthread_detach"
	.globl aSysconf
aSysconf:
	.asciz "sysconf"
	.globl aNanosleep
aNanosleep:
	.asciz "nanosleep"
	.globl aPthreadCondSig
aPthreadCondSig:
	.asciz "pthread_cond_signal"
	.globl aPthreadCondTim
aPthreadCondTim:
	.asciz "pthread_cond_timedwait"
	.globl aPthreadMutexTr
aPthreadMutexTr:
	.asciz "pthread_mutex_trylock"
	.globl aPthreadMutexat
aPthreadMutexat:
	.asciz "pthread_mutexattr_init"
	.globl aPthreadMutexat_0
aPthreadMutexat_0:
	.asciz "pthread_mutexattr_settype"
	.globl aPthreadMutexIn
aPthreadMutexIn:
	.asciz "pthread_mutex_init"
	.globl aPthreadMutexat_1
aPthreadMutexat_1:
	.asciz "pthread_mutexattr_destroy"
	.globl aPthreadMutexDe
aPthreadMutexDe:
	.asciz "pthread_mutex_destroy"
	.globl aPthreadSelf
aPthreadSelf:
	.asciz "pthread_self"
	.globl aPthreadCondDes
aPthreadCondDes:
	.asciz "pthread_cond_destroy"
	.globl aStdoutp
aStdoutp:
	.asciz "__stdoutp"
	.globl aSetvbuf
aSetvbuf:
	.asciz "setvbuf"
	.globl aSignal
aSignal:
	.asciz "signal"
	.globl aAtexit
aAtexit:
	.asciz "atexit"
	.globl aSocket
aSocket:
	.asciz "socket"
	.globl aBind
aBind:
	.asciz "bind"
	.globl aUsleep
aUsleep:
	.asciz "usleep"
	.globl aListen
aListen:
	.asciz "listen"
	.globl aScekernelsetpr
aScekernelsetpr:
	.asciz "sceKernelSetProcessName"
	.globl aStrchr
aStrchr:
	.asciz "strchr"
	.globl aMkdir
aMkdir:
	.asciz "mkdir"
	.globl aFopen
aFopen:
	.asciz "fopen"
	.globl aFgets
aFgets:
	.asciz "fgets"
	.globl aStrstr
aStrstr:
	.asciz "strstr"
	.globl aFclose
aFclose:
	.asciz "fclose"
	.globl aGetpid
aGetpid:
	.asciz "getpid"
	.globl aKevent
aKevent:
	.asciz "kevent"
	.globl aPread
aPread:
	.asciz "pread"
	.globl aOpendir
aOpendir:
	.asciz "opendir"
	.globl aReaddir
aReaddir:
	.asciz "readdir"
	.globl aStrncmp
aStrncmp:
	.asciz "strncmp"
	.globl aRmdir
aRmdir:
	.asciz "rmdir"
	.globl aStrrchr
aStrrchr:
	.asciz "strrchr"
	.globl aClosedir
aClosedir:
	.asciz "closedir"
	.globl aStrerror
aStrerror:
	.asciz "strerror"
	.globl aStrcpy
aStrcpy:
	.asciz "strcpy"
	.globl aVsnprintf
aVsnprintf:
	.asciz "vsnprintf"
	.globl aScekernelsendn
aScekernelsendn:
	.asciz "sceKernelSendNotificationRequest"
	.globl aGettimeofday
aGettimeofday:
	.asciz "gettimeofday"
	.globl aSysctl
aSysctl:
	.asciz "sysctl"
	.globl aKqueue
aKqueue:
	.asciz "kqueue"
	.globl aStat
aStat:
	.asciz "stat"
	.globl aQsort
aQsort:
	.asciz "qsort"
	.globl aSetsockopt
aSetsockopt:
	.asciz "setsockopt"
	.globl aRaise
aRaise:
	.asciz "raise"
	.globl aFsync
aFsync:
	.asciz "fsync"
	.globl aStrncasecmp
aStrncasecmp:
	.asciz "strncasecmp"
	.globl aStrdup
aStrdup:
	.asciz "strdup"
	.globl aTime
aTime:
	.asciz "time"
	.globl aStrftime
aStrftime:
	.asciz "strftime"
	.globl aLseek
aLseek:
	.asciz "lseek"
	.globl aAtoi
aAtoi:
	.asciz "atoi"
	.globl aStrcspn
aStrcspn:
	.asciz "strcspn"
	.globl aAccess
aAccess:
	.asciz "access"
	.globl aScekernelgetap
aScekernelgetap:
	.asciz "sceKernelGetAppInfo"
	.globl aFgetc
aFgetc:
	.asciz "fgetc"
	.globl aFlock
aFlock:
	.asciz "flock"
	.globl aSinf
aSinf:
	.asciz "sinf"
	.globl aTolower
aTolower:
	.asciz "tolower"
	.globl aLocaltimeS
aLocaltimeS:
	.asciz "localtime_s"
	.globl aCxaAtexit
aCxaAtexit:
	.asciz "__cxa_atexit"
	.globl aLdexp
aLdexp:
	.asciz "ldexp"
	.globl aFrexp
aFrexp:
	.asciz "frexp"
	.globl aSscanf
aSscanf:
	.asciz "sscanf"
	.globl aSync
aSync:
	.asciz "sync"
	.globl aFerror
aFerror:
	.asciz "ferror"
	.globl aLibkernelWebSp
aLibkernelWebSp:
	.asciz "libkernel_web.sprx"
	.globl aLibscelibcinte
aLibscelibcinte:
	.asciz "libSceLibcInternal.sprx"
	.globl aLibscenetSprx
aLibscenetSprx:
	.asciz "libSceNet.sprx"

	.section .leonida.rela.dyn,"a",@progbits
	.incbin "assets/goodloader/data_be040.bin"
	.globl record_c53f0
record_c53f0:
	.incbin "assets/goodloader/record_c53f0.bin"

	.section .leonida.data.rel.ro,"aw",@progbits
	.globl data_ca720
data_ca720:
	.zero 16
	.globl data_ca730
data_ca730:
	.quad 0		// filled in when the program is loaded: _ZN9libunwind20AbstractUnwindCursorD2Ev
	.quad 0		// filled in when the program is loaded: _ZN9libunwind12UnwindCursorINS_17LocalAddressSpaceENS_16Registers_x86_64EED0Ev
	.quad 0		// filled in when the program is loaded: _ZN9libunwind12UnwindCursorINS_17LocalAddressSpaceENS_16Registers_x86_64EE8valid
	.quad 0		// filled in when the program is loaded: _ZN9libunwind12UnwindCursorINS_17LocalAddressSpaceENS_16Registers_x86_64EE6getRe
	.quad 0		// filled in when the program is loaded: _ZN9libunwind12UnwindCursorINS_17LocalAddressSpaceENS_16Registers_x86_64EE6setRe
	.quad 0		// filled in when the program is loaded: _ZN9libunwind12UnwindCursorINS_17LocalAddressSpaceENS_16Registers_x86_64EE13vali
	.quad 0		// filled in when the program is loaded: _ZN9libunwind12UnwindCursorINS_17LocalAddressSpaceENS_16Registers_x86_64EE11getF
	.quad 0		// filled in when the program is loaded: _ZN9libunwind12UnwindCursorINS_17LocalAddressSpaceENS_16Registers_x86_64EE11setF
	.quad 0		// filled in when the program is loaded: _ZN9libunwind12UnwindCursorINS_17LocalAddressSpaceENS_16Registers_x86_64EE4stepE
	.quad 0		// filled in when the program is loaded: _ZN9libunwind12UnwindCursorINS_17LocalAddressSpaceENS_16Registers_x86_64EE7getIn
	.quad 0		// filled in when the program is loaded: _ZN9libunwind12UnwindCursorINS_17LocalAddressSpaceENS_16Registers_x86_64EE6jumpt
	.quad 0		// filled in when the program is loaded: _ZN9libunwind12UnwindCursorINS_17LocalAddressSpaceENS_16Registers_x86_64EE13isSi
	.quad 0		// filled in when the program is loaded: _ZN9libunwind12UnwindCursorINS_17LocalAddressSpaceENS_16Registers_x86_64EE15getF
	.quad 0		// filled in when the program is loaded: _ZN9libunwind12UnwindCursorINS_17LocalAddressSpaceENS_16Registers_x86_64EE24setI
	.quad 0		// filled in when the program is loaded: _ZN9libunwind12UnwindCursorINS_17LocalAddressSpaceENS_16Registers_x86_64EE15getR
	.globl _ZTVSt9bad_alloc
_ZTVSt9bad_alloc:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTISt9bad_alloc
	.globl data_ca7b8
data_ca7b8:
	.quad 0		// filled in when the program is loaded: _ZNSt9exceptionD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt9bad_allocD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt9bad_alloc4whatEv
	.globl _ZTVSt20bad_array_new_length
_ZTVSt20bad_array_new_length:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTISt20bad_array_new_length
	.globl data_ca7e0
data_ca7e0:
	.quad 0		// filled in when the program is loaded: _ZNSt9exceptionD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt20bad_array_new_lengthD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt20bad_array_new_length4whatEv
	.globl _ZTVSt9exception
_ZTVSt9exception:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTISt9exception
	.quad 0		// filled in when the program is loaded: _ZNSt9exceptionD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt9exceptionD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt9exception4whatEv
	.globl _ZTISt9exception
_ZTISt9exception:
	.quad 0		// filled in when the program is loaded: pointer_cb270
	.quad 0		// filled in when the program is loaded: _ZTSSt9exception
	.globl _ZTVSt13bad_exception
_ZTVSt13bad_exception:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTISt13bad_exception
	.quad 0		// filled in when the program is loaded: _ZNSt9exceptionD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt13bad_exceptionD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt13bad_exception4whatEv
	.globl _ZTISt13bad_exception
_ZTISt13bad_exception:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSSt13bad_exception
	.quad 0		// filled in when the program is loaded: _ZTISt9exception
	.globl _ZTISt9bad_alloc
_ZTISt9bad_alloc:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSSt9bad_alloc
	.quad 0		// filled in when the program is loaded: _ZTISt9exception
	.globl _ZTISt20bad_array_new_length
_ZTISt20bad_array_new_length:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSSt20bad_array_new_length
	.quad 0		// filled in when the program is loaded: _ZTISt9bad_alloc
	.globl _ZTIN10__cxxabiv116__shim_type_infoE
_ZTIN10__cxxabiv116__shim_type_infoE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN10__cxxabiv116__shim_type_infoE
	.quad 0		// filled in when the program is loaded: _ZTISt9type_info
	.globl _ZTIN10__cxxabiv117__class_type_infoE
_ZTIN10__cxxabiv117__class_type_infoE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN10__cxxabiv117__class_type_infoE
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv116__shim_type_infoE
	.globl _ZTIN10__cxxabiv117__pbase_type_infoE
_ZTIN10__cxxabiv117__pbase_type_infoE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN10__cxxabiv117__pbase_type_infoE
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv116__shim_type_infoE
	.globl _ZTIN10__cxxabiv119__pointer_type_infoE
_ZTIN10__cxxabiv119__pointer_type_infoE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN10__cxxabiv119__pointer_type_infoE
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv117__pbase_type_infoE
	.globl _ZTIN10__cxxabiv120__function_type_infoE
_ZTIN10__cxxabiv120__function_type_infoE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN10__cxxabiv120__function_type_infoE
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv116__shim_type_infoE
	.globl _ZTIN10__cxxabiv129__pointer_to_member_type_infoE
_ZTIN10__cxxabiv129__pointer_to_member_type_infoE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN10__cxxabiv129__pointer_to_member_type_infoE
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv117__pbase_type_infoE
	.globl _ZTVN10__cxxabiv116__shim_type_infoE
_ZTVN10__cxxabiv116__shim_type_infoE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv116__shim_type_infoE
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv129__pointer_to_member_type_infoD2Ev
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv116__shim_type_infoD0Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop1Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop2Ev
	.quad 0		// filled in when the program is loaded: __cxa_pure_virtual
	.globl _ZTVN10__cxxabiv123__fundamental_type_infoE
_ZTVN10__cxxabiv123__fundamental_type_infoE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv123__fundamental_type_infoE
	.globl pointer_ca978
pointer_ca978:
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv129__pointer_to_member_type_infoD2Ev
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv123__fundamental_type_infoD0Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop1Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop2Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv123__fundamental_type_info9can_catchEPKNS_16__shim_type_infoERPv
	.globl _ZTIN10__cxxabiv123__fundamental_type_infoE
_ZTIN10__cxxabiv123__fundamental_type_infoE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN10__cxxabiv123__fundamental_type_infoE
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv116__shim_type_infoE
	.globl _ZTIv
_ZTIv:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSv
	.globl _ZTIPv
_ZTIPv:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPv
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIv
	.globl _ZTIPKv
_ZTIPKv:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKv
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIv
	.globl _ZTIDn
_ZTIDn:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSDn
	.globl _ZTIPDn
_ZTIPDn:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPDn
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIDn
	.globl _ZTIPKDn
_ZTIPKDn:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKDn
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIDn
	.globl _ZTIb
_ZTIb:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSb
	.globl _ZTIPb
_ZTIPb:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPb
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIb
	.globl _ZTIPKb
_ZTIPKb:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKb
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIb
	.globl _ZTIw
_ZTIw:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSw
	.globl _ZTIPw
_ZTIPw:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPw
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIw
	.globl _ZTIPKw
_ZTIPKw:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKw
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIw
	.globl _ZTIc
_ZTIc:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSc
	.globl _ZTIPc
_ZTIPc:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPc
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIc
	.globl _ZTIPKc
_ZTIPKc:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKc
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIc
	.globl _ZTIh
_ZTIh:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSh
	.globl _ZTIPh
_ZTIPh:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPh
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIh
	.globl _ZTIPKh
_ZTIPKh:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKh
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIh
	.globl _ZTIa
_ZTIa:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSa
	.globl _ZTIPa
_ZTIPa:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPa
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIa
	.globl _ZTIPKa
_ZTIPKa:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKa
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIa
	.globl _ZTIs
_ZTIs:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSs
	.globl _ZTIPs
_ZTIPs:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPs
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIs
	.globl _ZTIPKs
_ZTIPKs:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKs
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIs
	.globl _ZTIt
_ZTIt:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSt
	.globl _ZTIPt
_ZTIPt:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPt
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIt
	.globl _ZTIPKt
_ZTIPKt:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKt
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIt
	.globl _ZTIi
_ZTIi:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSi
	.globl _ZTIPi
_ZTIPi:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPi
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIi
	.globl _ZTIPKi
_ZTIPKi:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKi
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIi
	.globl _ZTIj
_ZTIj:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSj
	.globl _ZTIPj
_ZTIPj:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPj
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIj
	.globl _ZTIPKj
_ZTIPKj:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKj
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIj
	.globl _ZTIl
_ZTIl:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSl
	.globl _ZTIPl
_ZTIPl:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPl
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIl
	.globl _ZTIPKl
_ZTIPKl:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKl
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIl
	.globl _ZTIm
_ZTIm:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSm
	.globl _ZTIPm
_ZTIPm:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPm
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIm
	.globl _ZTIPKm
_ZTIPKm:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKm
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIm
	.globl _ZTIx
_ZTIx:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSx
	.globl _ZTIPx
_ZTIPx:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPx
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIx
	.globl _ZTIPKx
_ZTIPKx:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKx
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIx
	.globl _ZTIy
_ZTIy:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSy
	.globl _ZTIPy
_ZTIPy:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPy
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIy
	.globl _ZTIPKy
_ZTIPKy:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKy
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIy
	.globl _ZTIn
_ZTIn:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSn
	.globl _ZTIPn
_ZTIPn:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPn
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIn
	.globl _ZTIPKn
_ZTIPKn:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKn
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIn
	.globl _ZTIo
_ZTIo:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSo
	.globl _ZTIPo
_ZTIPo:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPo
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIo
	.globl _ZTIPKo
_ZTIPKo:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKo
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIo
	.globl _ZTIDh
_ZTIDh:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSDh
	.globl _ZTIPDh
_ZTIPDh:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPDh
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIDh
	.globl _ZTIPKDh
_ZTIPKDh:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKDh
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIDh
	.globl _ZTIf
_ZTIf:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSf
	.globl _ZTIPf
_ZTIPf:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPf
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIf
	.globl _ZTIPKf
_ZTIPKf:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKf
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIf
	.globl _ZTId
_ZTId:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSd
	.globl _ZTIPd
_ZTIPd:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPd
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTId
	.globl _ZTIPKd
_ZTIPKd:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKd
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTId
	.globl _ZTIe
_ZTIe:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSe
	.globl _ZTIPe
_ZTIPe:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPe
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIe
	.globl _ZTIPKe
_ZTIPKe:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKe
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIe
	.globl _ZTIg
_ZTIg:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSg
	.globl _ZTIPg
_ZTIPg:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPg
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIg
	.globl _ZTIPKg
_ZTIPKg:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKg
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIg
	.globl _ZTIDu
_ZTIDu:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSDu
	.globl _ZTIPDu
_ZTIPDu:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPDu
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIDu
	.globl _ZTIPKDu
_ZTIPKDu:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKDu
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIDu
	.globl _ZTIDs
_ZTIDs:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSDs
	.globl _ZTIPDs
_ZTIPDs:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPDs
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIDs
	.globl _ZTIPKDs
_ZTIPKDs:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKDs
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIDs
	.globl _ZTIDi
_ZTIDi:
	.quad 0		// filled in when the program is loaded: pointer_ca978
	.quad 0		// filled in when the program is loaded: _ZTSDi
	.globl _ZTIPDi
_ZTIPDi:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPDi
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIDi
	.globl _ZTIPKDi
_ZTIPKDi:
	.quad 0		// filled in when the program is loaded: pointer_cb3c8
	.quad 0		// filled in when the program is loaded: _ZTSPKDi
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTIDi
	.globl _ZTVN10__cxxabiv117__array_type_infoE
_ZTVN10__cxxabiv117__array_type_infoE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv117__array_type_infoE
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv129__pointer_to_member_type_infoD2Ev
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv117__array_type_infoD0Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop1Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop2Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv117__array_type_info9can_catchEPKNS_16__shim_type_infoERPv
	.globl _ZTIN10__cxxabiv117__array_type_infoE
_ZTIN10__cxxabiv117__array_type_infoE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN10__cxxabiv117__array_type_infoE
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv116__shim_type_infoE
	.globl _ZTVN10__cxxabiv120__function_type_infoE
_ZTVN10__cxxabiv120__function_type_infoE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv120__function_type_infoE
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv129__pointer_to_member_type_infoD2Ev
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv120__function_type_infoD0Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop1Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop2Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv120__function_type_info9can_catchEPKNS_16__shim_type_infoERPv
	.globl _ZTVN10__cxxabiv116__enum_type_infoE
_ZTVN10__cxxabiv116__enum_type_infoE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv116__enum_type_infoE
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv129__pointer_to_member_type_infoD2Ev
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv116__enum_type_infoD0Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop1Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop2Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__enum_type_info9can_catchEPKNS_16__shim_type_infoERPv
	.globl _ZTIN10__cxxabiv116__enum_type_infoE
_ZTIN10__cxxabiv116__enum_type_infoE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN10__cxxabiv116__enum_type_infoE
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv116__shim_type_infoE
	.globl _ZTVN10__cxxabiv117__class_type_infoE
_ZTVN10__cxxabiv117__class_type_infoE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv117__class_type_infoE
	.globl pointer_cb270
pointer_cb270:
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv129__pointer_to_member_type_infoD2Ev
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv117__class_type_infoD0Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop1Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop2Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv117__class_type_info9can_catchEPKNS_16__shim_type_infoERPv
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv117__class_type_info16search_above_dstEPNS_19__dynamic_cast_infoE
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv117__class_type_info16search_below_dstEPNS_19__dynamic_cast_infoE
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv117__class_type_info27has_unambiguous_public_baseEPNS_19__dynamic
	.globl _ZTVN10__cxxabiv120__si_class_type_infoE
_ZTVN10__cxxabiv120__si_class_type_infoE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv120__si_class_type_infoE
	.globl pointer_cb2c0
pointer_cb2c0:
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv129__pointer_to_member_type_infoD2Ev
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv120__si_class_type_infoD0Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop1Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop2Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv117__class_type_info9can_catchEPKNS_16__shim_type_infoERPv
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv120__si_class_type_info16search_above_dstEPNS_19__dynamic_cast_in
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv120__si_class_type_info16search_below_dstEPNS_19__dynamic_cast_in
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv120__si_class_type_info27has_unambiguous_public_baseEPNS_19__dyna
	.globl _ZTIN10__cxxabiv120__si_class_type_infoE
_ZTIN10__cxxabiv120__si_class_type_infoE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN10__cxxabiv120__si_class_type_infoE
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv117__class_type_infoE
	.globl _ZTVN10__cxxabiv121__vmi_class_type_infoE
_ZTVN10__cxxabiv121__vmi_class_type_infoE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv121__vmi_class_type_infoE
	.globl pointer_cb328
pointer_cb328:
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv129__pointer_to_member_type_infoD2Ev
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv121__vmi_class_type_infoD0Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop1Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop2Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv117__class_type_info9can_catchEPKNS_16__shim_type_infoERPv
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv121__vmi_class_type_info16search_above_dstEPNS_19__dynamic_cast_i
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv121__vmi_class_type_info16search_below_dstEPNS_19__dynamic_cast_i
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv121__vmi_class_type_info27has_unambiguous_public_baseEPNS_19__dyn
	.globl _ZTIN10__cxxabiv121__vmi_class_type_infoE
_ZTIN10__cxxabiv121__vmi_class_type_infoE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN10__cxxabiv121__vmi_class_type_infoE
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv117__class_type_infoE
	.globl _ZTVN10__cxxabiv117__pbase_type_infoE
_ZTVN10__cxxabiv117__pbase_type_infoE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv117__pbase_type_infoE
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv129__pointer_to_member_type_infoD2Ev
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv117__pbase_type_infoD0Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop1Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop2Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv117__pbase_type_info9can_catchEPKNS_16__shim_type_infoERPv
	.globl _ZTVN10__cxxabiv119__pointer_type_infoE
_ZTVN10__cxxabiv119__pointer_type_infoE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv119__pointer_type_infoE
	.globl pointer_cb3c8
pointer_cb3c8:
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv129__pointer_to_member_type_infoD2Ev
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv119__pointer_type_infoD0Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop1Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop2Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv119__pointer_type_info9can_catchEPKNS_16__shim_type_infoERPv
	.globl _ZTVN10__cxxabiv129__pointer_to_member_type_infoE
_ZTVN10__cxxabiv129__pointer_to_member_type_infoE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN10__cxxabiv129__pointer_to_member_type_infoE
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv129__pointer_to_member_type_infoD2Ev
	.quad 0		// filled in when the program is loaded: _ZN10__cxxabiv129__pointer_to_member_type_infoD0Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop1Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv116__shim_type_info5noop2Ev
	.quad 0		// filled in when the program is loaded: _ZNK10__cxxabiv129__pointer_to_member_type_info9can_catchEPKNS_16__shim_type_inf
	.globl _ZTVSt8bad_cast
_ZTVSt8bad_cast:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTISt8bad_cast
	.globl data_cb438
data_cb438:
	.quad 0		// filled in when the program is loaded: _ZNSt8bad_castD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt8bad_castD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt8bad_cast4whatEv
	.globl _ZTVSt10bad_typeid
_ZTVSt10bad_typeid:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTISt10bad_typeid
	.globl data_cb460
data_cb460:
	.quad 0		// filled in when the program is loaded: _ZNSt10bad_typeidD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt10bad_typeidD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt10bad_typeid4whatEv
	.globl _ZTVSt9type_info
_ZTVSt9type_info:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTISt9type_info
	.quad 0		// filled in when the program is loaded: _ZNSt9type_infoD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt9type_infoD0Ev
	.globl _ZTISt9type_info
_ZTISt9type_info:
	.quad 0		// filled in when the program is loaded: pointer_cb270
	.quad 0		// filled in when the program is loaded: _ZTSSt9type_info
	.globl _ZTISt8bad_cast
_ZTISt8bad_cast:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSSt8bad_cast
	.quad 0		// filled in when the program is loaded: _ZTISt9exception
	.globl _ZTISt10bad_typeid
_ZTISt10bad_typeid:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSSt10bad_typeid
	.quad 0		// filled in when the program is loaded: _ZTISt9exception
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle11SpecialNameE
_ZTVN12_GLOBAL__N_116itanium_demangle11SpecialNameE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle11SpecialNameE
	.globl pointer_cb4e8
pointer_cb4e8:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle11SpecialName9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle11SpecialNameD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
_ZTIN12_GLOBAL__N_116itanium_demangle4NodeE:
	.quad 0		// filled in when the program is loaded: pointer_cb270
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle11SpecialNameE
_ZTIN12_GLOBAL__N_116itanium_demangle11SpecialNameE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle11SpecialNameE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle21CtorVtableSpecialNameE
_ZTVN12_GLOBAL__N_116itanium_demangle21CtorVtableSpecialNameE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle21CtorVtableSpecialNameE
	.globl pointer_cb568
pointer_cb568:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle21CtorVtableSpecialName9printLeftERNS0_12Out
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle21CtorVtableSpecialNameD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle21CtorVtableSpecialNameE
_ZTIN12_GLOBAL__N_116itanium_demangle21CtorVtableSpecialNameE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle21CtorVtableSpecialNameE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle8NameTypeE
_ZTVN12_GLOBAL__N_116itanium_demangle8NameTypeE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle8NameTypeE
	.globl pointer_cb5d8
pointer_cb5d8:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle8NameType9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle8NameType11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle8NameTypeD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle8NameTypeE
_ZTIN12_GLOBAL__N_116itanium_demangle8NameTypeE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle8NameTypeE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle10ModuleNameE
_ZTVN12_GLOBAL__N_116itanium_demangle10ModuleNameE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle10ModuleNameE
	.globl pointer_cb648
pointer_cb648:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle10ModuleName9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle10ModuleNameD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle10ModuleNameE
_ZTIN12_GLOBAL__N_116itanium_demangle10ModuleNameE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle10ModuleNameE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle24ForwardTemplateReferenceE
_ZTVN12_GLOBAL__N_116itanium_demangle24ForwardTemplateReferenceE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle24ForwardTemplateReferenceE
	.globl pointer_cb6b8
pointer_cb6b8:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle24ForwardTemplateReference19hasRHSComponentS
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle24ForwardTemplateReference12hasArraySlowERNS
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle24ForwardTemplateReference15hasFunctionSlowE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle24ForwardTemplateReference13getSyntaxNodeERN
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle24ForwardTemplateReference9printLeftERNS0_12
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle24ForwardTemplateReference10printRightERNS0_
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle24ForwardTemplateReferenceD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle24ForwardTemplateReferenceE
_ZTIN12_GLOBAL__N_116itanium_demangle24ForwardTemplateReferenceE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle24ForwardTemplateReferenceE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.zero 8
	.globl data_cb720
data_cb720:
	.byte 0x61, 0x4e, 2, 0x22, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_5
	.byte 0x61, 0x53, 2, 0x22, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_6
	.byte 0x61, 0x61, 2, 0x1c, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_7
	.byte 0x61, 0x64, 0, 4, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_8
	.byte 0x61, 0x6e, 2, 0x16, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_8
	.byte 0x61, 0x74, 0xc, 5, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aAlignof
	.byte 0x61, 0x77, 0xa, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperatorCoAwai_1
	.byte 0x61, 0x7a, 0xc, 4, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aAlignof
	.byte 0x63, 0x63, 0xb, 2, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aConstCast
	.byte 0x63, 0x6c, 7, 2, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_9
	.byte 0x63, 0x6d, 2, 0x24, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_10
	.byte 0x63, 0x6f, 0, 4, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_11
	.byte 0x63, 0x76, 8, 6, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_12
	.byte 0x64, 0x56, 2, 0x22, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_13
	.byte 0x64, 0x61, 6, 5, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperatorDelete
	.byte 0x64, 0x63, 0xb, 2, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aDynamicCast_0
	.byte 0x64, 0x65, 0, 4, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_14
	.byte 0x64, 0x6c, 6, 4, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperatorDelete_0
	.byte 0x64, 0x73, 4, 8, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_15
	.byte 0x64, 0x74, 4, 2, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_16
	.byte 0x64, 0x76, 2, 0x22, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_17
	.byte 0x65, 0x4f, 2, 0x22, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_18
	.byte 0x65, 0x6f, 2, 0x18, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_19
	.byte 0x65, 0x71, 2, 0x14, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_20
	.byte 0x67, 0x65, 2, 0x12, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_21
	.byte 0x67, 0x74, 2, 0x12, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_22
	.byte 0x69, 0x78, 3, 2, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_23
	.byte 0x6c, 0x53, 2, 0x22, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_24
	.byte 0x6c, 0x65, 2, 0x12, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_25
	.byte 0x6c, 0x73, 2, 0xe, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_26
	.byte 0x6c, 0x74, 2, 0x12, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_27
	.byte 0x6d, 0x49, 2, 0x22, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_28
	.byte 0x6d, 0x4c, 2, 0x22, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_29
	.byte 0x6d, 0x69, 2, 0xc, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_30
	.byte 0x6d, 0x6c, 2, 0xa, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_14
	.byte 0x6d, 0x6d, 1, 2, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_31
	.byte 0x6e, 0x61, 5, 5, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperatorNew
	.byte 0x6e, 0x65, 2, 0x14, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_32
	.byte 0x6e, 0x67, 0, 4, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_30
	.byte 0x6e, 0x74, 0, 4, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_33
	.byte 0x6e, 0x77, 5, 4, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperatorNew_0
	.byte 0x6f, 0x52, 2, 0x22, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_34
	.byte 0x6f, 0x6f, 2, 0x1e, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_35
	.byte 0x6f, 0x72, 2, 0x1a, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_36
	.byte 0x70, 0x4c, 2, 0x22, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_37
	.byte 0x70, 0x6c, 2, 0xc, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_38
	.byte 0x70, 0x6d, 4, 8, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_39
	.byte 0x70, 0x70, 1, 2, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_40
	.byte 0x70, 0x73, 0, 4, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_38
	.byte 0x70, 0x74, 4, 3, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_41
	.globl aQu
aQu:
	.asciz "qu\t "
	.zero 3
	.quad 0		// filled in when the program is loaded: aOperator_42
	.byte 0x72, 0x4d, 2, 0x22, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_43
	.byte 0x72, 0x53, 2, 0x22, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_44
	.byte 0x72, 0x63, 0xb, 2, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aReinterpretCas
	.byte 0x72, 0x6d, 2, 0xa, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_45
	.byte 0x72, 0x73, 2, 0xe, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_46
	.byte 0x73, 0x63, 0xb, 2, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aStaticCast
	.byte 0x73, 0x73, 2, 0x10, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aOperator_47
	.byte 0x73, 0x74, 0xc, 5, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aSizeof_0
	.byte 0x73, 0x7a, 0xc, 4, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aSizeof_0
	.byte 0x74, 0x65, 0xc, 2, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aTypeid
	.byte 0x74, 0x69, 0xc, 3, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aTypeid
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle10BinaryExprE
_ZTVN12_GLOBAL__N_116itanium_demangle10BinaryExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle10BinaryExprE
	.globl pointer_cbb10
pointer_cbb10:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle10BinaryExpr9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle10BinaryExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle10BinaryExprE
_ZTIN12_GLOBAL__N_116itanium_demangle10BinaryExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle10BinaryExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle10PrefixExprE
_ZTVN12_GLOBAL__N_116itanium_demangle10PrefixExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle10PrefixExprE
	.globl pointer_cbb80
pointer_cbb80:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle10PrefixExpr9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle10PrefixExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle10PrefixExprE
_ZTIN12_GLOBAL__N_116itanium_demangle10PrefixExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle10PrefixExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle11PostfixExprE
_ZTVN12_GLOBAL__N_116itanium_demangle11PostfixExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle11PostfixExprE
	.globl pointer_cbbf0
pointer_cbbf0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle11PostfixExpr9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle11PostfixExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle11PostfixExprE
_ZTIN12_GLOBAL__N_116itanium_demangle11PostfixExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle11PostfixExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle18ArraySubscriptExprE
_ZTVN12_GLOBAL__N_116itanium_demangle18ArraySubscriptExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle18ArraySubscriptExprE
	.globl pointer_cbc60
pointer_cbc60:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle18ArraySubscriptExpr9printLeftERNS0_12Output
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle18ArraySubscriptExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle18ArraySubscriptExprE
_ZTIN12_GLOBAL__N_116itanium_demangle18ArraySubscriptExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle18ArraySubscriptExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle10MemberExprE
_ZTVN12_GLOBAL__N_116itanium_demangle10MemberExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle10MemberExprE
	.globl pointer_cbcd0
pointer_cbcd0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle10MemberExpr9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle10MemberExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle10MemberExprE
_ZTIN12_GLOBAL__N_116itanium_demangle10MemberExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle10MemberExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle7NewExprE
_ZTVN12_GLOBAL__N_116itanium_demangle7NewExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle7NewExprE
	.globl pointer_cbd40
pointer_cbd40:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle7NewExpr9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle7NewExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle7NewExprE
_ZTIN12_GLOBAL__N_116itanium_demangle7NewExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle7NewExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle10DeleteExprE
_ZTVN12_GLOBAL__N_116itanium_demangle10DeleteExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle10DeleteExprE
	.globl pointer_cbdb0
pointer_cbdb0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle10DeleteExpr9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle10DeleteExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle10DeleteExprE
_ZTIN12_GLOBAL__N_116itanium_demangle10DeleteExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle10DeleteExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle8CallExprE
_ZTVN12_GLOBAL__N_116itanium_demangle8CallExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle8CallExprE
	.globl pointer_cbe20
pointer_cbe20:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle8CallExpr9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle8CallExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle8CallExprE
_ZTIN12_GLOBAL__N_116itanium_demangle8CallExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle8CallExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle14ConversionExprE
_ZTVN12_GLOBAL__N_116itanium_demangle14ConversionExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle14ConversionExprE
	.globl pointer_cbe90
pointer_cbe90:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle14ConversionExpr9printLeftERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle14ConversionExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle14ConversionExprE
_ZTIN12_GLOBAL__N_116itanium_demangle14ConversionExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle14ConversionExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle15ConditionalExprE
_ZTVN12_GLOBAL__N_116itanium_demangle15ConditionalExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle15ConditionalExprE
	.globl pointer_cbf00
pointer_cbf00:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle15ConditionalExpr9printLeftERNS0_12OutputBuf
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle15ConditionalExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle15ConditionalExprE
_ZTIN12_GLOBAL__N_116itanium_demangle15ConditionalExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle15ConditionalExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle8CastExprE
_ZTVN12_GLOBAL__N_116itanium_demangle8CastExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle8CastExprE
	.globl pointer_cbf70
pointer_cbf70:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle8CastExpr9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle8CastExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle8CastExprE
_ZTIN12_GLOBAL__N_116itanium_demangle8CastExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle8CastExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle13EnclosingExprE
_ZTVN12_GLOBAL__N_116itanium_demangle13EnclosingExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle13EnclosingExprE
	.globl pointer_cbfe0
pointer_cbfe0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle13EnclosingExpr9printLeftERNS0_12OutputBuffe
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle13EnclosingExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle13EnclosingExprE
_ZTIN12_GLOBAL__N_116itanium_demangle13EnclosingExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle13EnclosingExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle14IntegerLiteralE
_ZTVN12_GLOBAL__N_116itanium_demangle14IntegerLiteralE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle14IntegerLiteralE
	.globl pointer_cc050
pointer_cc050:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle14IntegerLiteral9printLeftERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle14IntegerLiteralD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle14IntegerLiteralE
_ZTIN12_GLOBAL__N_116itanium_demangle14IntegerLiteralE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle14IntegerLiteralE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle8BoolExprE
_ZTVN12_GLOBAL__N_116itanium_demangle8BoolExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle8BoolExprE
	.globl pointer_cc0c0
pointer_cc0c0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle8BoolExpr9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle8BoolExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle8BoolExprE
_ZTIN12_GLOBAL__N_116itanium_demangle8BoolExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle8BoolExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIfEE
_ZTVN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIfEE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIfEE
	.globl pointer_cc130
pointer_cc130:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIfE9printLeftERNS0_12Outpu
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIfED0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIfEE
_ZTIN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIfEE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIfEE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIdEE
_ZTVN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIdEE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIdEE
	.globl pointer_cc1a0
pointer_cc1a0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIdE9printLeftERNS0_12Outpu
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIdED0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIdEE
_ZTIN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIdEE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIdEE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIeEE
_ZTVN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIeEE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIeEE
	.globl pointer_cc210
pointer_cc210:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIeE9printLeftERNS0_12Outpu
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIeED0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIeEE
_ZTIN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIeEE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIeEE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle13StringLiteralE
_ZTVN12_GLOBAL__N_116itanium_demangle13StringLiteralE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle13StringLiteralE
	.globl pointer_cc280
pointer_cc280:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle13StringLiteral9printLeftERNS0_12OutputBuffe
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle13StringLiteralD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle13StringLiteralE
_ZTIN12_GLOBAL__N_116itanium_demangle13StringLiteralE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle13StringLiteralE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle15UnnamedTypeNameE
_ZTVN12_GLOBAL__N_116itanium_demangle15UnnamedTypeNameE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle15UnnamedTypeNameE
	.globl pointer_cc2f0
pointer_cc2f0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle15UnnamedTypeName9printLeftERNS0_12OutputBuf
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle15UnnamedTypeNameD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle15UnnamedTypeNameE
_ZTIN12_GLOBAL__N_116itanium_demangle15UnnamedTypeNameE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle15UnnamedTypeNameE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle26SyntheticTemplateParamNameE
_ZTVN12_GLOBAL__N_116itanium_demangle26SyntheticTemplateParamNameE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle26SyntheticTemplateParamNameE
	.globl pointer_cc360
pointer_cc360:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle26SyntheticTemplateParamName9printLeftERNS0_
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle26SyntheticTemplateParamNameD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle26SyntheticTemplateParamNameE
_ZTIN12_GLOBAL__N_116itanium_demangle26SyntheticTemplateParamNameE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle26SyntheticTemplateParamNameE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle21TypeTemplateParamDeclE
_ZTVN12_GLOBAL__N_116itanium_demangle21TypeTemplateParamDeclE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle21TypeTemplateParamDeclE
	.globl pointer_cc3d0
pointer_cc3d0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle21TypeTemplateParamDecl9printLeftERNS0_12Out
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle21TypeTemplateParamDecl10printRightERNS0_12O
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle21TypeTemplateParamDeclD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle21TypeTemplateParamDeclE
_ZTIN12_GLOBAL__N_116itanium_demangle21TypeTemplateParamDeclE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle21TypeTemplateParamDeclE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle32ConstrainedTypeTemplateParamDeclE
_ZTVN12_GLOBAL__N_116itanium_demangle32ConstrainedTypeTemplateParamDeclE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle32ConstrainedTypeTemplateParamDeclE
	.globl pointer_cc440
pointer_cc440:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle32ConstrainedTypeTemplateParamDecl9printLeft
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle32ConstrainedTypeTemplateParamDecl10printRig
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle32ConstrainedTypeTemplateParamDeclD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle32ConstrainedTypeTemplateParamDeclE
_ZTIN12_GLOBAL__N_116itanium_demangle32ConstrainedTypeTemplateParamDeclE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle32ConstrainedTypeTemplateParamDeclE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle24NonTypeTemplateParamDeclE
_ZTVN12_GLOBAL__N_116itanium_demangle24NonTypeTemplateParamDeclE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle24NonTypeTemplateParamDeclE
	.globl pointer_cc4b0
pointer_cc4b0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle24NonTypeTemplateParamDecl9printLeftERNS0_12
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle24NonTypeTemplateParamDecl10printRightERNS0_
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle24NonTypeTemplateParamDeclD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle24NonTypeTemplateParamDeclE
_ZTIN12_GLOBAL__N_116itanium_demangle24NonTypeTemplateParamDeclE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle24NonTypeTemplateParamDeclE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle25TemplateTemplateParamDeclE
_ZTVN12_GLOBAL__N_116itanium_demangle25TemplateTemplateParamDeclE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle25TemplateTemplateParamDeclE
	.globl pointer_cc520
pointer_cc520:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle25TemplateTemplateParamDecl9printLeftERNS0_1
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle25TemplateTemplateParamDecl10printRightERNS0
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle25TemplateTemplateParamDeclD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle25TemplateTemplateParamDeclE
_ZTIN12_GLOBAL__N_116itanium_demangle25TemplateTemplateParamDeclE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle25TemplateTemplateParamDeclE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle21TemplateParamPackDeclE
_ZTVN12_GLOBAL__N_116itanium_demangle21TemplateParamPackDeclE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle21TemplateParamPackDeclE
	.globl pointer_cc590
pointer_cc590:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle21TemplateParamPackDecl9printLeftERNS0_12Out
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle21TemplateParamPackDecl10printRightERNS0_12O
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle21TemplateParamPackDeclD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle21TemplateParamPackDeclE
_ZTIN12_GLOBAL__N_116itanium_demangle21TemplateParamPackDeclE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle21TemplateParamPackDeclE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle15ClosureTypeNameE
_ZTVN12_GLOBAL__N_116itanium_demangle15ClosureTypeNameE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle15ClosureTypeNameE
	.globl pointer_cc600
pointer_cc600:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle15ClosureTypeName9printLeftERNS0_12OutputBuf
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle15ClosureTypeNameD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle15ClosureTypeNameE
_ZTIN12_GLOBAL__N_116itanium_demangle15ClosureTypeNameE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle15ClosureTypeNameE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle10LambdaExprE
_ZTVN12_GLOBAL__N_116itanium_demangle10LambdaExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle10LambdaExprE
	.globl pointer_cc670
pointer_cc670:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle10LambdaExpr9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle10LambdaExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle10LambdaExprE
_ZTIN12_GLOBAL__N_116itanium_demangle10LambdaExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle10LambdaExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle11EnumLiteralE
_ZTVN12_GLOBAL__N_116itanium_demangle11EnumLiteralE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle11EnumLiteralE
	.globl pointer_cc6e0
pointer_cc6e0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle11EnumLiteral9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle11EnumLiteralD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle11EnumLiteralE
_ZTIN12_GLOBAL__N_116itanium_demangle11EnumLiteralE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle11EnumLiteralE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle13FunctionParamE
_ZTVN12_GLOBAL__N_116itanium_demangle13FunctionParamE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle13FunctionParamE
	.globl pointer_cc750
pointer_cc750:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle13FunctionParam9printLeftERNS0_12OutputBuffe
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle13FunctionParamD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle13FunctionParamE
_ZTIN12_GLOBAL__N_116itanium_demangle13FunctionParamE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle13FunctionParamE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle8FoldExprE
_ZTVN12_GLOBAL__N_116itanium_demangle8FoldExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle8FoldExprE
	.globl pointer_cc7c0
pointer_cc7c0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle8FoldExpr9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle8FoldExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle8FoldExprE
_ZTIN12_GLOBAL__N_116itanium_demangle8FoldExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle8FoldExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle22ParameterPackExpansionE
_ZTVN12_GLOBAL__N_116itanium_demangle22ParameterPackExpansionE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle22ParameterPackExpansionE
	.globl pointer_cc830
pointer_cc830:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle22ParameterPackExpansion9printLeftERNS0_12Ou
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle22ParameterPackExpansionD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle22ParameterPackExpansionE
_ZTIN12_GLOBAL__N_116itanium_demangle22ParameterPackExpansionE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle22ParameterPackExpansionE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle10BracedExprE
_ZTVN12_GLOBAL__N_116itanium_demangle10BracedExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle10BracedExprE
	.globl pointer_cc8a0
pointer_cc8a0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle10BracedExpr9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle10BracedExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle10BracedExprE
_ZTIN12_GLOBAL__N_116itanium_demangle10BracedExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle10BracedExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle15BracedRangeExprE
_ZTVN12_GLOBAL__N_116itanium_demangle15BracedRangeExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle15BracedRangeExprE
	.globl pointer_cc910
pointer_cc910:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle15BracedRangeExpr9printLeftERNS0_12OutputBuf
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle15BracedRangeExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle15BracedRangeExprE
_ZTIN12_GLOBAL__N_116itanium_demangle15BracedRangeExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle15BracedRangeExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle12InitListExprE
_ZTVN12_GLOBAL__N_116itanium_demangle12InitListExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle12InitListExprE
	.globl pointer_cc980
pointer_cc980:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle12InitListExpr9printLeftERNS0_12OutputBuffer
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle12InitListExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle12InitListExprE
_ZTIN12_GLOBAL__N_116itanium_demangle12InitListExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle12InitListExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle29PointerToMemberConversionExprE
_ZTVN12_GLOBAL__N_116itanium_demangle29PointerToMemberConversionExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle29PointerToMemberConversionExprE
	.globl pointer_cc9f0
pointer_cc9f0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle29PointerToMemberConversionExpr9printLeftERN
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle29PointerToMemberConversionExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle29PointerToMemberConversionExprE
_ZTIN12_GLOBAL__N_116itanium_demangle29PointerToMemberConversionExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle29PointerToMemberConversionExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle15ExprRequirementE
_ZTVN12_GLOBAL__N_116itanium_demangle15ExprRequirementE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle15ExprRequirementE
	.globl pointer_cca60
pointer_cca60:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle15ExprRequirement9printLeftERNS0_12OutputBuf
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle15ExprRequirementD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle15ExprRequirementE
_ZTIN12_GLOBAL__N_116itanium_demangle15ExprRequirementE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle15ExprRequirementE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle15TypeRequirementE
_ZTVN12_GLOBAL__N_116itanium_demangle15TypeRequirementE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle15TypeRequirementE
	.globl pointer_ccad0
pointer_ccad0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle15TypeRequirement9printLeftERNS0_12OutputBuf
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle15TypeRequirementD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle15TypeRequirementE
_ZTIN12_GLOBAL__N_116itanium_demangle15TypeRequirementE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle15TypeRequirementE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle17NestedRequirementE
_ZTVN12_GLOBAL__N_116itanium_demangle17NestedRequirementE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle17NestedRequirementE
	.globl pointer_ccb40
pointer_ccb40:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle17NestedRequirement9printLeftERNS0_12OutputB
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle17NestedRequirementD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle17NestedRequirementE
_ZTIN12_GLOBAL__N_116itanium_demangle17NestedRequirementE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle17NestedRequirementE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle12RequiresExprE
_ZTVN12_GLOBAL__N_116itanium_demangle12RequiresExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle12RequiresExprE
	.globl pointer_ccbb0
pointer_ccbb0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle12RequiresExpr9printLeftERNS0_12OutputBuffer
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle12RequiresExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle12RequiresExprE
_ZTIN12_GLOBAL__N_116itanium_demangle12RequiresExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle12RequiresExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle13SubobjectExprE
_ZTVN12_GLOBAL__N_116itanium_demangle13SubobjectExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle13SubobjectExprE
	.globl pointer_ccc20
pointer_ccc20:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle13SubobjectExpr9printLeftERNS0_12OutputBuffe
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle13SubobjectExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle13SubobjectExprE
_ZTIN12_GLOBAL__N_116itanium_demangle13SubobjectExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle13SubobjectExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle19SizeofParamPackExprE
_ZTVN12_GLOBAL__N_116itanium_demangle19SizeofParamPackExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle19SizeofParamPackExprE
	.globl pointer_ccc90
pointer_ccc90:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle19SizeofParamPackExpr9printLeftERNS0_12Outpu
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle19SizeofParamPackExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle19SizeofParamPackExprE
_ZTIN12_GLOBAL__N_116itanium_demangle19SizeofParamPackExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle19SizeofParamPackExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle13NodeArrayNodeE
_ZTVN12_GLOBAL__N_116itanium_demangle13NodeArrayNodeE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle13NodeArrayNodeE
	.globl pointer_ccd00
pointer_ccd00:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle13NodeArrayNode9printLeftERNS0_12OutputBuffe
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle13NodeArrayNodeD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle13NodeArrayNodeE
_ZTIN12_GLOBAL__N_116itanium_demangle13NodeArrayNodeE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle13NodeArrayNodeE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle9ThrowExprE
_ZTVN12_GLOBAL__N_116itanium_demangle9ThrowExprE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle9ThrowExprE
	.globl pointer_ccd70
pointer_ccd70:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle9ThrowExpr9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle9ThrowExprD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle9ThrowExprE
_ZTIN12_GLOBAL__N_116itanium_demangle9ThrowExprE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle9ThrowExprE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle13QualifiedNameE
_ZTVN12_GLOBAL__N_116itanium_demangle13QualifiedNameE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle13QualifiedNameE
	.globl pointer_ccde0
pointer_ccde0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle13QualifiedName9printLeftERNS0_12OutputBuffe
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle13QualifiedName11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle13QualifiedNameD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle13QualifiedNameE
_ZTIN12_GLOBAL__N_116itanium_demangle13QualifiedNameE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle13QualifiedNameE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle8DtorNameE
_ZTVN12_GLOBAL__N_116itanium_demangle8DtorNameE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle8DtorNameE
	.globl pointer_cce50
pointer_cce50:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle8DtorName9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle8DtorNameD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle8DtorNameE
_ZTIN12_GLOBAL__N_116itanium_demangle8DtorNameE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle8DtorNameE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle22ConversionOperatorTypeE
_ZTVN12_GLOBAL__N_116itanium_demangle22ConversionOperatorTypeE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle22ConversionOperatorTypeE
	.globl pointer_ccec0
pointer_ccec0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle22ConversionOperatorType9printLeftERNS0_12Ou
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle22ConversionOperatorTypeD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle22ConversionOperatorTypeE
_ZTIN12_GLOBAL__N_116itanium_demangle22ConversionOperatorTypeE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle22ConversionOperatorTypeE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle15LiteralOperatorE
_ZTVN12_GLOBAL__N_116itanium_demangle15LiteralOperatorE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle15LiteralOperatorE
	.globl pointer_ccf30
pointer_ccf30:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle15LiteralOperator9printLeftERNS0_12OutputBuf
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle15LiteralOperatorD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle15LiteralOperatorE
_ZTIN12_GLOBAL__N_116itanium_demangle15LiteralOperatorE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle15LiteralOperatorE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle19GlobalQualifiedNameE
_ZTVN12_GLOBAL__N_116itanium_demangle19GlobalQualifiedNameE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle19GlobalQualifiedNameE
	.globl pointer_ccfa0
pointer_ccfa0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle19GlobalQualifiedName9printLeftERNS0_12Outpu
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle19GlobalQualifiedName11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle19GlobalQualifiedNameD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle19GlobalQualifiedNameE
_ZTIN12_GLOBAL__N_116itanium_demangle19GlobalQualifiedNameE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle19GlobalQualifiedNameE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle19SpecialSubstitutionE
_ZTVN12_GLOBAL__N_116itanium_demangle19SpecialSubstitutionE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle19SpecialSubstitutionE
	.globl pointer_cd010
pointer_cd010:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle19SpecialSubstitution9printLeftERNS0_12Outpu
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle19SpecialSubstitution11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle19SpecialSubstitutionD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle27ExpandedSpecialSubstitutionE
_ZTIN12_GLOBAL__N_116itanium_demangle27ExpandedSpecialSubstitutionE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle27ExpandedSpecialSubstitutionE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle19SpecialSubstitutionE
_ZTIN12_GLOBAL__N_116itanium_demangle19SpecialSubstitutionE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle19SpecialSubstitutionE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle27ExpandedSpecialSubstitutionE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle27ExpandedSpecialSubstitutionE
_ZTVN12_GLOBAL__N_116itanium_demangle27ExpandedSpecialSubstitutionE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle27ExpandedSpecialSubstitutionE
	.globl pointer_cd098
pointer_cd098:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle27ExpandedSpecialSubstitution9printLeftERNS0
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle27ExpandedSpecialSubstitution11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle27ExpandedSpecialSubstitutionD0Ev
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle10AbiTagAttrE
_ZTVN12_GLOBAL__N_116itanium_demangle10AbiTagAttrE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle10AbiTagAttrE
	.globl pointer_cd0f0
pointer_cd0f0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle10AbiTagAttr9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle10AbiTagAttr11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle10AbiTagAttrD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle10AbiTagAttrE
_ZTIN12_GLOBAL__N_116itanium_demangle10AbiTagAttrE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle10AbiTagAttrE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle21StructuredBindingNameE
_ZTVN12_GLOBAL__N_116itanium_demangle21StructuredBindingNameE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle21StructuredBindingNameE
	.globl pointer_cd160
pointer_cd160:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle21StructuredBindingName9printLeftERNS0_12Out
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle21StructuredBindingNameD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle21StructuredBindingNameE
_ZTIN12_GLOBAL__N_116itanium_demangle21StructuredBindingNameE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle21StructuredBindingNameE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle12CtorDtorNameE
_ZTVN12_GLOBAL__N_116itanium_demangle12CtorDtorNameE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle12CtorDtorNameE
	.globl pointer_cd1d0
pointer_cd1d0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle12CtorDtorName9printLeftERNS0_12OutputBuffer
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle12CtorDtorNameD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle12CtorDtorNameE
_ZTIN12_GLOBAL__N_116itanium_demangle12CtorDtorNameE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle12CtorDtorNameE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle12ModuleEntityE
_ZTVN12_GLOBAL__N_116itanium_demangle12ModuleEntityE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle12ModuleEntityE
	.globl pointer_cd240
pointer_cd240:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle12ModuleEntity9printLeftERNS0_12OutputBuffer
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle12ModuleEntity11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle12ModuleEntityD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle12ModuleEntityE
_ZTIN12_GLOBAL__N_116itanium_demangle12ModuleEntityE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle12ModuleEntityE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle20MemberLikeFriendNameE
_ZTVN12_GLOBAL__N_116itanium_demangle20MemberLikeFriendNameE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle20MemberLikeFriendNameE
	.globl pointer_cd2b0
pointer_cd2b0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle20MemberLikeFriendName9printLeftERNS0_12Outp
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle20MemberLikeFriendName11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle20MemberLikeFriendNameD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle20MemberLikeFriendNameE
_ZTIN12_GLOBAL__N_116itanium_demangle20MemberLikeFriendNameE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle20MemberLikeFriendNameE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle10NestedNameE
_ZTVN12_GLOBAL__N_116itanium_demangle10NestedNameE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle10NestedNameE
	.globl pointer_cd320
pointer_cd320:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle10NestedName9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle10NestedName11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle10NestedNameD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle10NestedNameE
_ZTIN12_GLOBAL__N_116itanium_demangle10NestedNameE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle10NestedNameE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle9LocalNameE
_ZTVN12_GLOBAL__N_116itanium_demangle9LocalNameE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle9LocalNameE
	.globl pointer_cd390
pointer_cd390:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle9LocalName9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle9LocalNameD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle9LocalNameE
_ZTIN12_GLOBAL__N_116itanium_demangle9LocalNameE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle9LocalNameE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle13ParameterPackE
_ZTVN12_GLOBAL__N_116itanium_demangle13ParameterPackE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle13ParameterPackE
	.globl pointer_cd400
pointer_cd400:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle13ParameterPack19hasRHSComponentSlowERNS0_12
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle13ParameterPack12hasArraySlowERNS0_12OutputB
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle13ParameterPack15hasFunctionSlowERNS0_12Outp
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle13ParameterPack13getSyntaxNodeERNS0_12Output
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle13ParameterPack9printLeftERNS0_12OutputBuffe
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle13ParameterPack10printRightERNS0_12OutputBuf
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle13ParameterPackD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle13ParameterPackE
_ZTIN12_GLOBAL__N_116itanium_demangle13ParameterPackE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle13ParameterPackE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle12TemplateArgsE
_ZTVN12_GLOBAL__N_116itanium_demangle12TemplateArgsE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle12TemplateArgsE
	.globl pointer_cd470
pointer_cd470:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle12TemplateArgs9printLeftERNS0_12OutputBuffer
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle12TemplateArgsD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle12TemplateArgsE
_ZTIN12_GLOBAL__N_116itanium_demangle12TemplateArgsE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle12TemplateArgsE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle20NameWithTemplateArgsE
_ZTVN12_GLOBAL__N_116itanium_demangle20NameWithTemplateArgsE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle20NameWithTemplateArgsE
	.globl pointer_cd4e0
pointer_cd4e0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle20NameWithTemplateArgs9printLeftERNS0_12Outp
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle20NameWithTemplateArgs11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle20NameWithTemplateArgsD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle20NameWithTemplateArgsE
_ZTIN12_GLOBAL__N_116itanium_demangle20NameWithTemplateArgsE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle20NameWithTemplateArgsE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle20TemplateArgumentPackE
_ZTVN12_GLOBAL__N_116itanium_demangle20TemplateArgumentPackE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle20TemplateArgumentPackE
	.globl pointer_cd550
pointer_cd550:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle20TemplateArgumentPack9printLeftERNS0_12Outp
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle20TemplateArgumentPackD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle20TemplateArgumentPackE
_ZTIN12_GLOBAL__N_116itanium_demangle20TemplateArgumentPackE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle20TemplateArgumentPackE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle25TemplateParamQualifiedArgE
_ZTVN12_GLOBAL__N_116itanium_demangle25TemplateParamQualifiedArgE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle25TemplateParamQualifiedArgE
	.globl pointer_cd5c0
pointer_cd5c0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle25TemplateParamQualifiedArg9printLeftERNS0_1
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle25TemplateParamQualifiedArgD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle25TemplateParamQualifiedArgE
_ZTIN12_GLOBAL__N_116itanium_demangle25TemplateParamQualifiedArgE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle25TemplateParamQualifiedArgE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle12EnableIfAttrE
_ZTVN12_GLOBAL__N_116itanium_demangle12EnableIfAttrE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle12EnableIfAttrE
	.globl pointer_cd630
pointer_cd630:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle12EnableIfAttr9printLeftERNS0_12OutputBuffer
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle12EnableIfAttrD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle12EnableIfAttrE
_ZTIN12_GLOBAL__N_116itanium_demangle12EnableIfAttrE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle12EnableIfAttrE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle23ExplicitObjectParameterE
_ZTVN12_GLOBAL__N_116itanium_demangle23ExplicitObjectParameterE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle23ExplicitObjectParameterE
	.globl pointer_cd6a0
pointer_cd6a0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle23ExplicitObjectParameter9printLeftERNS0_12O
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle23ExplicitObjectParameterD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle23ExplicitObjectParameterE
_ZTIN12_GLOBAL__N_116itanium_demangle23ExplicitObjectParameterE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle23ExplicitObjectParameterE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle16FunctionEncodingE
_ZTVN12_GLOBAL__N_116itanium_demangle16FunctionEncodingE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle16FunctionEncodingE
	.globl pointer_cd710
pointer_cd710:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle16FunctionEncoding19hasRHSComponentSlowERNS0
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle16FunctionEncoding15hasFunctionSlowERNS0_12O
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle16FunctionEncoding9printLeftERNS0_12OutputBu
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle16FunctionEncoding10printRightERNS0_12Output
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle16FunctionEncodingD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle16FunctionEncodingE
_ZTIN12_GLOBAL__N_116itanium_demangle16FunctionEncodingE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle16FunctionEncodingE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle9DotSuffixE
_ZTVN12_GLOBAL__N_116itanium_demangle9DotSuffixE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle9DotSuffixE
	.globl pointer_cd780
pointer_cd780:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle9DotSuffix9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle9DotSuffixD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle9DotSuffixE
_ZTIN12_GLOBAL__N_116itanium_demangle9DotSuffixE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle9DotSuffixE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle12NoexceptSpecE
_ZTVN12_GLOBAL__N_116itanium_demangle12NoexceptSpecE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle12NoexceptSpecE
	.globl pointer_cd7f0
pointer_cd7f0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle12NoexceptSpec9printLeftERNS0_12OutputBuffer
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle12NoexceptSpecD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle12NoexceptSpecE
_ZTIN12_GLOBAL__N_116itanium_demangle12NoexceptSpecE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle12NoexceptSpecE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle20DynamicExceptionSpecE
_ZTVN12_GLOBAL__N_116itanium_demangle20DynamicExceptionSpecE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle20DynamicExceptionSpecE
	.globl pointer_cd860
pointer_cd860:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle20DynamicExceptionSpec9printLeftERNS0_12Outp
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle20DynamicExceptionSpecD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle20DynamicExceptionSpecE
_ZTIN12_GLOBAL__N_116itanium_demangle20DynamicExceptionSpecE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle20DynamicExceptionSpecE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle12FunctionTypeE
_ZTVN12_GLOBAL__N_116itanium_demangle12FunctionTypeE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle12FunctionTypeE
	.globl pointer_cd8d0
pointer_cd8d0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle12FunctionType19hasRHSComponentSlowERNS0_12O
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle12FunctionType15hasFunctionSlowERNS0_12Outpu
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle12FunctionType9printLeftERNS0_12OutputBuffer
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle12FunctionType10printRightERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle12FunctionTypeD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle12FunctionTypeE
_ZTIN12_GLOBAL__N_116itanium_demangle12FunctionTypeE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle12FunctionTypeE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle13ObjCProtoNameE
_ZTVN12_GLOBAL__N_116itanium_demangle13ObjCProtoNameE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle13ObjCProtoNameE
	.globl pointer_cd940
pointer_cd940:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle13ObjCProtoName9printLeftERNS0_12OutputBuffe
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle13ObjCProtoNameD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle13ObjCProtoNameE
_ZTIN12_GLOBAL__N_116itanium_demangle13ObjCProtoNameE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle13ObjCProtoNameE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle17VendorExtQualTypeE
_ZTVN12_GLOBAL__N_116itanium_demangle17VendorExtQualTypeE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle17VendorExtQualTypeE
	.globl pointer_cd9b0
pointer_cd9b0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle17VendorExtQualType9printLeftERNS0_12OutputB
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle17VendorExtQualTypeD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle17VendorExtQualTypeE
_ZTIN12_GLOBAL__N_116itanium_demangle17VendorExtQualTypeE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle17VendorExtQualTypeE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle8QualTypeE
_ZTVN12_GLOBAL__N_116itanium_demangle8QualTypeE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle8QualTypeE
	.globl pointer_cda20
pointer_cda20:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle8QualType19hasRHSComponentSlowERNS0_12Output
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle8QualType12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle8QualType15hasFunctionSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle8QualType9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle8QualType10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle8QualTypeD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle8QualTypeE
_ZTIN12_GLOBAL__N_116itanium_demangle8QualTypeE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle8QualTypeE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle15TransformedTypeE
_ZTVN12_GLOBAL__N_116itanium_demangle15TransformedTypeE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle15TransformedTypeE
	.globl pointer_cda90
pointer_cda90:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle15TransformedType9printLeftERNS0_12OutputBuf
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle15TransformedTypeD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle15TransformedTypeE
_ZTIN12_GLOBAL__N_116itanium_demangle15TransformedTypeE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle15TransformedTypeE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle12BinaryFPTypeE
_ZTVN12_GLOBAL__N_116itanium_demangle12BinaryFPTypeE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle12BinaryFPTypeE
	.globl pointer_cdb00
pointer_cdb00:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle12BinaryFPType9printLeftERNS0_12OutputBuffer
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle12BinaryFPTypeD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle12BinaryFPTypeE
_ZTIN12_GLOBAL__N_116itanium_demangle12BinaryFPTypeE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle12BinaryFPTypeE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle10BitIntTypeE
_ZTVN12_GLOBAL__N_116itanium_demangle10BitIntTypeE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle10BitIntTypeE
	.globl pointer_cdb70
pointer_cdb70:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle10BitIntType9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle10BitIntTypeD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle10BitIntTypeE
_ZTIN12_GLOBAL__N_116itanium_demangle10BitIntTypeE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle10BitIntTypeE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle20PostfixQualifiedTypeE
_ZTVN12_GLOBAL__N_116itanium_demangle20PostfixQualifiedTypeE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle20PostfixQualifiedTypeE
	.globl pointer_cdbe0
pointer_cdbe0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle20PostfixQualifiedType9printLeftERNS0_12Outp
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle20PostfixQualifiedTypeD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle20PostfixQualifiedTypeE
_ZTIN12_GLOBAL__N_116itanium_demangle20PostfixQualifiedTypeE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle20PostfixQualifiedTypeE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle15PixelVectorTypeE
_ZTVN12_GLOBAL__N_116itanium_demangle15PixelVectorTypeE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle15PixelVectorTypeE
	.globl pointer_cdc50
pointer_cdc50:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle15PixelVectorType9printLeftERNS0_12OutputBuf
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle15PixelVectorTypeD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle15PixelVectorTypeE
_ZTIN12_GLOBAL__N_116itanium_demangle15PixelVectorTypeE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle15PixelVectorTypeE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle10VectorTypeE
_ZTVN12_GLOBAL__N_116itanium_demangle10VectorTypeE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle10VectorTypeE
	.globl pointer_cdcc0
pointer_cdcc0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle10VectorType9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle10VectorTypeD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle10VectorTypeE
_ZTIN12_GLOBAL__N_116itanium_demangle10VectorTypeE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle10VectorTypeE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle9ArrayTypeE
_ZTVN12_GLOBAL__N_116itanium_demangle9ArrayTypeE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle9ArrayTypeE
	.globl pointer_cdd30
pointer_cdd30:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle9ArrayType19hasRHSComponentSlowERNS0_12Outpu
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle9ArrayType12hasArraySlowERNS0_12OutputBuffer
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle9ArrayType9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle9ArrayType10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle9ArrayTypeD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle9ArrayTypeE
_ZTIN12_GLOBAL__N_116itanium_demangle9ArrayTypeE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle9ArrayTypeE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle19PointerToMemberTypeE
_ZTVN12_GLOBAL__N_116itanium_demangle19PointerToMemberTypeE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle19PointerToMemberTypeE
	.globl pointer_cdda0
pointer_cdda0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle19PointerToMemberType19hasRHSComponentSlowER
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle19PointerToMemberType9printLeftERNS0_12Outpu
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle19PointerToMemberType10printRightERNS0_12Out
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle19PointerToMemberTypeD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle19PointerToMemberTypeE
_ZTIN12_GLOBAL__N_116itanium_demangle19PointerToMemberTypeE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle19PointerToMemberTypeE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle22ElaboratedTypeSpefTypeE
_ZTVN12_GLOBAL__N_116itanium_demangle22ElaboratedTypeSpefTypeE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle22ElaboratedTypeSpefTypeE
	.globl pointer_cde10
pointer_cde10:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node19hasRHSComponentSlowERNS0_12OutputBuff
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle22ElaboratedTypeSpefType9printLeftERNS0_12Ou
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node10printRightERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle22ElaboratedTypeSpefTypeD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle22ElaboratedTypeSpefTypeE
_ZTIN12_GLOBAL__N_116itanium_demangle22ElaboratedTypeSpefTypeE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle22ElaboratedTypeSpefTypeE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle11PointerTypeE
_ZTVN12_GLOBAL__N_116itanium_demangle11PointerTypeE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle11PointerTypeE
	.globl pointer_cde80
pointer_cde80:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle11PointerType19hasRHSComponentSlowERNS0_12Ou
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle11PointerType9printLeftERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle11PointerType10printRightERNS0_12OutputBuffe
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle11PointerTypeD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle11PointerTypeE
_ZTIN12_GLOBAL__N_116itanium_demangle11PointerTypeE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle11PointerTypeE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVN12_GLOBAL__N_116itanium_demangle13ReferenceTypeE
_ZTVN12_GLOBAL__N_116itanium_demangle13ReferenceTypeE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle13ReferenceTypeE
	.globl pointer_cdef0
pointer_cdef0:
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle13ReferenceType19hasRHSComponentSlowERNS0_12
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node12hasArraySlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node15hasFunctionSlowERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node13getSyntaxNodeERNS0_12OutputBufferE
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle13ReferenceType9printLeftERNS0_12OutputBuffe
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle13ReferenceType10printRightERNS0_12OutputBuf
	.quad 0		// filled in when the program is loaded: _ZNK12_GLOBAL__N_116itanium_demangle4Node11getBaseNameEv
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle4NodeD2Ev
	.quad 0		// filled in when the program is loaded: _ZN12_GLOBAL__N_116itanium_demangle13ReferenceTypeD0Ev
	.globl _ZTIN12_GLOBAL__N_116itanium_demangle13ReferenceTypeE
_ZTIN12_GLOBAL__N_116itanium_demangle13ReferenceTypeE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSN12_GLOBAL__N_116itanium_demangle13ReferenceTypeE
	.quad 0		// filled in when the program is loaded: _ZTIN12_GLOBAL__N_116itanium_demangle4NodeE
	.globl _ZTVNSt3__124__generic_error_categoryE
_ZTVNSt3__124__generic_error_categoryE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTINSt3__124__generic_error_categoryE
	.globl pointer_cdf60
pointer_cdf60:
	.quad 0		// filled in when the program is loaded: _ZNSt3__114error_categoryD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt3__124__generic_error_categoryD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt3__124__generic_error_category4nameEv
	.quad 0		// filled in when the program is loaded: _ZNKSt3__114error_category23default_error_conditionEi
	.quad 0		// filled in when the program is loaded: _ZNKSt3__114error_category10equivalentEiRKNS_15error_conditionE
	.quad 0		// filled in when the program is loaded: _ZNKSt3__114error_category10equivalentERKNS_10error_codeEi
	.quad 0		// filled in when the program is loaded: _ZNKSt3__124__generic_error_category7messageEi
	.globl _ZTVNSt3__123__system_error_categoryE
_ZTVNSt3__123__system_error_categoryE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTINSt3__123__system_error_categoryE
	.globl pointer_cdfa8
pointer_cdfa8:
	.quad 0		// filled in when the program is loaded: _ZNSt3__114error_categoryD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt3__123__system_error_categoryD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt3__123__system_error_category4nameEv
	.quad 0		// filled in when the program is loaded: _ZNKSt3__123__system_error_category23default_error_conditionEi
	.quad 0		// filled in when the program is loaded: _ZNKSt3__114error_category10equivalentEiRKNS_15error_conditionE
	.quad 0		// filled in when the program is loaded: _ZNKSt3__114error_category10equivalentERKNS_10error_codeEi
	.quad 0		// filled in when the program is loaded: _ZNKSt3__123__system_error_category7messageEi
	.globl _ZTVNSt3__112system_errorE
_ZTVNSt3__112system_errorE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTINSt3__112system_errorE
	.globl data_cdff0
data_cdff0:
	.quad 0		// filled in when the program is loaded: _ZNSt3__112system_errorD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt3__112system_errorD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt13runtime_error4whatEv
	.globl _ZTINSt3__112system_errorE
_ZTINSt3__112system_errorE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSNSt3__112system_errorE
	.quad 0		// filled in when the program is loaded: _ZTISt13runtime_error
	.globl _ZTVNSt3__112__do_messageE
_ZTVNSt3__112__do_messageE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTINSt3__112__do_messageE
	.quad 0		// filled in when the program is loaded: _ZNSt3__114error_categoryD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt3__112__do_messageD0Ev
	.quad 0		// filled in when the program is loaded: __cxa_pure_virtual
	.quad 0		// filled in when the program is loaded: _ZNKSt3__114error_category23default_error_conditionEi
	.quad 0		// filled in when the program is loaded: _ZNKSt3__114error_category10equivalentEiRKNS_15error_conditionE
	.quad 0		// filled in when the program is loaded: _ZNKSt3__114error_category10equivalentERKNS_10error_codeEi
	.quad 0		// filled in when the program is loaded: _ZNKSt3__112__do_message7messageEi
	.globl _ZTINSt3__112__do_messageE
_ZTINSt3__112__do_messageE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSNSt3__112__do_messageE
	.quad 0		// filled in when the program is loaded: _ZTINSt3__114error_categoryE
	.globl _ZTINSt3__124__generic_error_categoryE
_ZTINSt3__124__generic_error_categoryE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSNSt3__124__generic_error_categoryE
	.quad 0		// filled in when the program is loaded: _ZTINSt3__112__do_messageE
	.globl _ZTINSt3__123__system_error_categoryE
_ZTINSt3__123__system_error_categoryE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSNSt3__123__system_error_categoryE
	.quad 0		// filled in when the program is loaded: _ZTINSt3__112__do_messageE
	.globl _ZTVSt11logic_error
_ZTVSt11logic_error:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTISt11logic_error
	.globl data_ce0c0
data_ce0c0:
	.quad 0		// filled in when the program is loaded: _ZNSt16invalid_argumentD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt11logic_errorD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt11logic_error4whatEv
	.globl _ZTVSt13runtime_error
_ZTVSt13runtime_error:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTISt13runtime_error
	.globl data_ce0e8
data_ce0e8:
	.quad 0		// filled in when the program is loaded: _ZNSt15underflow_errorD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt13runtime_errorD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt13runtime_error4whatEv
	.globl _ZTVSt12domain_error
_ZTVSt12domain_error:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTISt12domain_error
	.quad 0		// filled in when the program is loaded: _ZNSt16invalid_argumentD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt12domain_errorD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt11logic_error4whatEv
	.globl _ZTISt11logic_error
_ZTISt11logic_error:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSSt11logic_error
	.quad 0		// filled in when the program is loaded: _ZTISt9exception
	.globl _ZTISt12domain_error
_ZTISt12domain_error:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSSt12domain_error
	.quad 0		// filled in when the program is loaded: _ZTISt11logic_error
	.globl _ZTVSt16invalid_argument
_ZTVSt16invalid_argument:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTISt16invalid_argument
	.globl data_ce168
data_ce168:
	.quad 0		// filled in when the program is loaded: _ZNSt16invalid_argumentD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt16invalid_argumentD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt11logic_error4whatEv
	.globl _ZTISt16invalid_argument
_ZTISt16invalid_argument:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSSt16invalid_argument
	.quad 0		// filled in when the program is loaded: _ZTISt11logic_error
	.globl _ZTVSt12length_error
_ZTVSt12length_error:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTISt12length_error
	.globl data_ce1a8
data_ce1a8:
	.quad 0		// filled in when the program is loaded: _ZNSt16invalid_argumentD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt12length_errorD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt11logic_error4whatEv
	.globl _ZTISt12length_error
_ZTISt12length_error:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSSt12length_error
	.quad 0		// filled in when the program is loaded: _ZTISt11logic_error
	.globl _ZTVSt12out_of_range
_ZTVSt12out_of_range:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTISt12out_of_range
	.globl data_ce1e8
data_ce1e8:
	.quad 0		// filled in when the program is loaded: _ZNSt16invalid_argumentD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt12out_of_rangeD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt11logic_error4whatEv
	.globl _ZTISt12out_of_range
_ZTISt12out_of_range:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSSt12out_of_range
	.quad 0		// filled in when the program is loaded: _ZTISt11logic_error
	.globl _ZTVSt11range_error
_ZTVSt11range_error:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTISt11range_error
	.quad 0		// filled in when the program is loaded: _ZNSt15underflow_errorD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt11range_errorD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt13runtime_error4whatEv
	.globl _ZTISt13runtime_error
_ZTISt13runtime_error:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSSt13runtime_error
	.quad 0		// filled in when the program is loaded: _ZTISt9exception
	.globl _ZTISt11range_error
_ZTISt11range_error:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSSt11range_error
	.quad 0		// filled in when the program is loaded: _ZTISt13runtime_error
	.globl _ZTVSt14overflow_error
_ZTVSt14overflow_error:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTISt14overflow_error
	.globl data_ce280
data_ce280:
	.quad 0		// filled in when the program is loaded: _ZNSt15underflow_errorD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt14overflow_errorD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt13runtime_error4whatEv
	.globl _ZTISt14overflow_error
_ZTISt14overflow_error:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSSt14overflow_error
	.quad 0		// filled in when the program is loaded: _ZTISt13runtime_error
	.globl _ZTVSt15underflow_error
_ZTVSt15underflow_error:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTISt15underflow_error
	.quad 0		// filled in when the program is loaded: _ZNSt15underflow_errorD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt15underflow_errorD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt13runtime_error4whatEv
	.globl _ZTISt15underflow_error
_ZTISt15underflow_error:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSSt15underflow_error
	.quad 0		// filled in when the program is loaded: _ZTISt13runtime_error
	.globl _ZTVNSt3__114error_categoryE
_ZTVNSt3__114error_categoryE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTINSt3__114error_categoryE
	.globl data_ce300
data_ce300:
	.quad 0		// filled in when the program is loaded: _ZNSt3__114error_categoryD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt3__114error_categoryD0Ev
	.quad 0		// filled in when the program is loaded: __cxa_pure_virtual
	.quad 0		// filled in when the program is loaded: _ZNKSt3__114error_category23default_error_conditionEi
	.quad 0		// filled in when the program is loaded: _ZNKSt3__114error_category10equivalentEiRKNS_15error_conditionE
	.quad 0		// filled in when the program is loaded: _ZNKSt3__114error_category10equivalentERKNS_10error_codeEi
	.quad 0		// filled in when the program is loaded: __cxa_pure_virtual
	.globl _ZTINSt3__114error_categoryE
_ZTINSt3__114error_categoryE:
	.quad 0		// filled in when the program is loaded: pointer_cb270
	.quad 0		// filled in when the program is loaded: _ZTSNSt3__114error_categoryE
	.globl _ZTVNSt3__123__future_error_categoryE
_ZTVNSt3__123__future_error_categoryE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTINSt3__123__future_error_categoryE
	.globl pointer_ce358
pointer_ce358:
	.quad 0		// filled in when the program is loaded: _ZNSt3__114error_categoryD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt3__123__future_error_categoryD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt3__123__future_error_category4nameEv
	.quad 0		// filled in when the program is loaded: _ZNKSt3__114error_category23default_error_conditionEi
	.quad 0		// filled in when the program is loaded: _ZNKSt3__114error_category10equivalentEiRKNS_15error_conditionE
	.quad 0		// filled in when the program is loaded: _ZNKSt3__114error_category10equivalentERKNS_10error_codeEi
	.quad 0		// filled in when the program is loaded: _ZNKSt3__123__future_error_category7messageEi
	.globl _ZTVNSt3__112future_errorE
_ZTVNSt3__112future_errorE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTINSt3__112future_errorE
	.globl data_ce3a0
data_ce3a0:
	.quad 0		// filled in when the program is loaded: _ZNSt3__112future_errorD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt3__112future_errorD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt11logic_error4whatEv
	.globl _ZTINSt3__112future_errorE
_ZTINSt3__112future_errorE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSNSt3__112future_errorE
	.quad 0		// filled in when the program is loaded: _ZTISt11logic_error
	.globl _ZTVNSt3__117__assoc_sub_stateE
_ZTVNSt3__117__assoc_sub_stateE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTINSt3__117__assoc_sub_stateE
	.globl data_ce3e0
data_ce3e0:
	.quad 0		// filled in when the program is loaded: _ZNSt3__117__assoc_sub_stateD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt3__117__assoc_sub_stateD0Ev
	.quad 0		// filled in when the program is loaded: _ZNSt3__117__assoc_sub_state16__on_zero_sharedEv
	.quad 0		// filled in when the program is loaded: _ZNSt3__117__assoc_sub_state9__executeEv
	.globl _ZTINSt3__117__assoc_sub_stateE
_ZTINSt3__117__assoc_sub_stateE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSNSt3__117__assoc_sub_stateE
	.quad 0		// filled in when the program is loaded: _ZTINSt3__114__shared_countE
	.globl _ZTINSt3__123__future_error_categoryE
_ZTINSt3__123__future_error_categoryE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSNSt3__123__future_error_categoryE
	.quad 0		// filled in when the program is loaded: _ZTINSt3__112__do_messageE
	.globl _ZTVSt16nested_exception
_ZTVSt16nested_exception:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTISt16nested_exception
	.globl data_ce440
data_ce440:
	.quad 0		// filled in when the program is loaded: _ZNSt16nested_exceptionD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt16nested_exceptionD0Ev
	.globl _ZTISt16nested_exception
_ZTISt16nested_exception:
	.quad 0		// filled in when the program is loaded: pointer_cb270
	.quad 0		// filled in when the program is loaded: _ZTSSt16nested_exception
	.globl _ZTVNSt3__112bad_weak_ptrE
_ZTVNSt3__112bad_weak_ptrE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTINSt3__112bad_weak_ptrE
	.quad 0		// filled in when the program is loaded: _ZNSt3__112bad_weak_ptrD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt3__112bad_weak_ptrD0Ev
	.quad 0		// filled in when the program is loaded: _ZNKSt3__112bad_weak_ptr4whatEv
	.globl _ZTINSt3__112bad_weak_ptrE
_ZTINSt3__112bad_weak_ptrE:
	.quad 0		// filled in when the program is loaded: pointer_cb2c0
	.quad 0		// filled in when the program is loaded: _ZTSNSt3__112bad_weak_ptrE
	.quad 0		// filled in when the program is loaded: _ZTISt9exception
	.globl _ZTVNSt3__114__shared_countE
_ZTVNSt3__114__shared_countE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTINSt3__114__shared_countE
	.quad 0		// filled in when the program is loaded: _ZNSt3__119__shared_weak_countD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt3__114__shared_countD0Ev
	.quad 0		// filled in when the program is loaded: __cxa_pure_virtual
	.globl _ZTINSt3__114__shared_countE
_ZTINSt3__114__shared_countE:
	.quad 0		// filled in when the program is loaded: pointer_cb270
	.quad 0		// filled in when the program is loaded: _ZTSNSt3__114__shared_countE
	.globl _ZTVNSt3__119__shared_weak_countE
_ZTVNSt3__119__shared_weak_countE:
	.zero 8
	.quad 0		// filled in when the program is loaded: _ZTINSt3__119__shared_weak_countE
	.quad 0		// filled in when the program is loaded: _ZNSt3__119__shared_weak_countD2Ev
	.quad 0		// filled in when the program is loaded: _ZNSt3__119__shared_weak_countD0Ev
	.quad 0		// filled in when the program is loaded: __cxa_pure_virtual
	.quad 0		// filled in when the program is loaded: _ZNKSt3__119__shared_weak_count13__get_deleterERKSt9type_info
	.quad 0		// filled in when the program is loaded: __cxa_pure_virtual
	.globl _ZTINSt3__119__shared_weak_countE
_ZTINSt3__119__shared_weak_countE:
	.quad 0		// filled in when the program is loaded: pointer_cb328
	.quad 0		// filled in when the program is loaded: _ZTSNSt3__119__shared_weak_countE
	.byte 0, 0, 0, 0, 1, 0, 0, 0
	.quad 0		// filled in when the program is loaded: _ZTINSt3__114__shared_countE
	.zero 8
	.globl kPrepareHooks
kPrepareHooks:
	.quad 0		// filled in when the program is loaded: prepare_say
	.quad 0		// filled in when the program is loaded: prepare_notice
	.quad 0		// filled in when the program is loaded: mod_is_off
	.globl kKinds
kKinds:
	.quad 0		// filled in when the program is loaded: aAsi_2
	.quad 0		// filled in when the program is loaded: aDll_2
	.globl switch_from_kWords
switch_from_kWords:
	.quad 0		// filled in when the program is loaded: aOn
	.zero 8
	.quad 0		// filled in when the program is loaded: aOff
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aCrashed
	.byte 2, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: a1
	.zero 8
	.quad 0		// filled in when the program is loaded: a0
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aTrue
	.zero 8
	.quad 0		// filled in when the program is loaded: src
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aYes_1
	.zero 8
	.quad 0		// filled in when the program is loaded: aNo
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.globl kMachines
kMachines:
	.quad 0		// filled in when the program is loaded: aLuau
	.quad 0		// filled in when the program is loaded: aViseViseLuauAs
	.quad 0		// filled in when the program is loaded: aMainLua
	.quad 0		// filled in when the program is loaded: aViceluaAsi
	.globl need_given_kStarts
need_given_kStarts:
	.quad 0		// filled in when the program is loaded: aApiMs
	.quad 0		// filled in when the program is loaded: aExtMs
	.quad 0		// filled in when the program is loaded: aD3d
	.quad 0		// filled in when the program is loaded: aDxgi
	.quad 0		// filled in when the program is loaded: aXinput
	.quad 0		// filled in when the program is loaded: aXaudio
	.quad 0		// filled in when the program is loaded: aX3daudio
	.quad 0		// filled in when the program is loaded: aVcruntime
	.quad 0		// filled in when the program is loaded: aMsvcp
	.quad 0		// filled in when the program is loaded: aMsvcr
	.quad 0		// filled in when the program is loaded: aConcrt
	.quad 0		// filled in when the program is loaded: aUcrtbase
	.quad 0		// filled in when the program is loaded: aMfplat
	.quad 0		// filled in when the program is loaded: aMfreadwrite
	.quad 0		// filled in when the program is loaded: aWinmm_1
	.quad 0		// filled in when the program is loaded: aBcrypt
	.quad 0		// filled in when the program is loaded: aCrypt
	.quad 0		// filled in when the program is loaded: aGdi
	.quad 0		// filled in when the program is loaded: aOle
	.zero 8
	.globl kGames
kGames:
	.quad 0		// filled in when the program is loaded: a01002001
	.byte 0x11, 0x4a, 0xf, 0, 0, 0, 0, 0, 0x60, 0x2b, 0xfa, 6, 0, 0, 0, 0, 7, 0x31, 0xd2, 0x49, 0xf7, 0xf0, 0x8b, 0x14
	.byte 0x91, 0x31, 0xc0, 0x83, 0xfa, 0xff, 0x74, 0x22, 0x48, 0x8b, 0xd, 0xb1, 0xf8, 0xbe, 7, 0x31, 0xc0, 0x41, 0x89, 0xd0, 0x49, 0xc1, 0xe0, 4
	.byte 0xc0, 0x8d, 0x23, 7, 0, 0, 0, 0, 0xb8, 0, 0, 0, 0x4c, 0x8b, 0x25, 0xdd, 0x11, 0x5b, 3, 0x48, 0x89, 0xfb, 0x49, 0x8b
	.byte 4, 0x24, 0x48, 0x89, 0x45, 0xd0, 0xc5, 0xf8, 0x10, 0x77, 0xc, 0x48, 0x63, 0x47, 0x30, 0x48, 0x20, 0xe, 0xf, 9, 0, 0, 0, 0
	.byte 0x68, 0x89, 0xd3, 0x48, 0x8b, 0x15, 0x7e, 0x91, 0x6f, 1, 0x48, 0x8b, 2, 0x48, 0x89, 0x45, 0xd0, 0x48, 0x85, 0xff, 0xf, 0x84, 0x49, 5
	.byte 0, 0, 0x81, 0xc9, 1, 1, 0, 0, 0x30, 0xc4, 0x77, 1, 0, 0, 0, 0, 0x18, 0x48, 0x8b, 5, 0x70, 0xdb, 6, 9
	.byte 0x49, 0x89, 0xf4, 0x48, 0x8b, 0, 0x48, 0x89, 0x45, 0xd0, 0x48, 0x8b, 0x46, 8, 0x48, 0x8b, 0x70, 0x10, 0x48, 0x85, 0xf6, 0xf, 0x84, 0xf6
	.byte 0x60, 0xa6, 0x39, 1, 0, 0, 0, 0, 0x48, 0x4c, 0x8b, 0x2d, 0x40, 0xf9, 0x44, 9, 0x48, 0x89, 0xfb, 0x49, 0x89, 0xf6, 0x49, 0x8b
	.byte 0x45, 0, 0x48, 0x89, 0x45, 0xd0, 0xf, 0xb7, 0x57, 0x70, 0x64, 0x48, 0x8b, 0x3c, 0x25, 0, 0x70, 0x3c, 0x2c, 2, 0, 0, 0, 0
	.byte 0x38, 0x4c, 0x8b, 0x3d, 0x30, 0x63, 0x52, 8, 0x49, 0x8b, 7, 0x48, 0x89, 0x45, 0xd0, 0x48, 0x85, 0xf6, 0xf, 0x84, 0x49, 3, 0, 0
	.byte 0xf, 0xb6, 0x47, 0xb, 0x49, 0x89, 0xf6, 0x49, 0xd0, 0xc1, 7, 7, 0, 0, 0, 0, 0x90, 0x4f, 0xea, 6, 0, 0, 0, 0
	.byte 0x55, 0x48, 0x89, 0xe5, 0x41, 0x56, 0, 0, 0, 0, 0xa1, 0xf, 0, 0, 0, 0, 0xdc, 0x92, 0x36, 9, 0, 0, 0, 0
	.byte 0, 0xc0, 0x36, 9, 0, 0, 0, 0, 0, 0x40, 0x4e, 0xe, 0, 0, 0, 0, 0, 0x46, 0x4e, 0xe, 0, 0, 0, 0
	.byte 0xe8, 0x54, 0xbc, 0xe, 0, 0, 0, 0, 0, 0x80, 0xbc, 0xe, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 0x80, 0xa7, 0x7e, 0xa, 0, 0, 0, 0, 0xc8, 0xa9, 0x7e, 0xa, 0, 0, 0, 0, 0x10, 0xa4, 0x7e, 0xa, 0, 0, 0, 0
	.byte 0xd0, 0xa9, 0x7e, 0xa, 0, 0, 0, 0, 0x28, 0xa6, 0x7e, 0xa, 0, 0, 0, 0, 0x68, 0xa8, 0x7e, 0xa, 0, 0, 0, 0
	.byte 0x80, 0xdd, 0x59, 9, 0, 0, 0, 0, 0x28, 0, 0, 0, 0xf4, 0x70, 1, 0, 0xe8, 0x97, 0xb8, 0xf9, 0x84, 2, 0, 0
	.byte 0, 0x41, 0xe, 0x10, 0x86, 2, 0x43, 0xd, 6, 0x46, 0x83, 5, 0x8e, 4, 0x8f, 3, 0, 0xfb, 0x7c, 9, 0, 0, 0, 0
	.byte 0x8e, 4, 0x8f, 3, 2, 0x47, 0xc, 7, 8, 0x41, 0xc, 6, 0x10, 0, 0, 0, 0x24, 0, 0, 0, 0x84, 0x8e, 0x24, 0
	.byte 0x98, 9, 0xd6, 0xfb, 0x41, 1, 0, 0, 0xc0, 0x18, 0xa0, 9, 0, 0, 0, 0, 0x2c, 0, 0, 0, 0x34, 0xac, 0x47, 0
	.byte 0x68, 0x55, 0x9b, 0xf8, 7, 9, 0, 0, 0, 0x41, 0xe, 0x10, 0x86, 2, 0x43, 0xd, 6, 0x50, 0x83, 7, 0x8c, 6, 0x8d, 5
	.byte 0x20, 0x36, 0xc3, 9, 0, 0, 0, 0, 0x20, 0, 0, 0, 0x94, 0xc9, 0x6a, 0, 0x58, 0x4c, 0x23, 0xf7, 0xcf, 0, 0, 0
	.byte 0, 2, 0x47, 0xe, 0x10, 0x86, 2, 0x43, 0xd, 6, 0x42, 0x83, 3, 0x56, 0xc, 7, 0xe0, 0x53, 0xe6, 9, 0, 0, 0, 0
	.byte 0xe0, 0xd4, 0x2d, 0xff, 0x48, 0, 0, 0, 0, 0x41, 0xe, 0x10, 0x86, 2, 0x43, 0xd, 6, 2, 0x43, 0xc, 7, 8, 0, 0
	.byte 0x10, 0, 0, 0, 0x6c, 0xe7, 0x8d, 0, 0x20, 0x71, 9, 0xa, 0, 0, 0, 0, 0x30, 0x3b, 0x3f, 0x5a, 0x6c, 0x50, 0x2a, 0x6d
	.byte 0xfc, 0x62, 0x67, 0xc1, 0xf4, 0xd9, 0xea, 0xec, 0xb9, 0xe5, 0x86, 0xe2, 0xb2, 0xd4, 0x9d, 0xf2, 0x61, 0x3c, 0xbb, 0x83, 0xc0, 0xad, 0xf, 0x1b
	.byte 0x88, 0x86, 0x2d, 0xa, 0, 0, 0, 0, 0xf0, 0x53, 0x39, 1, 0, 0, 0, 0, 0xa0, 0xa, 0x7b, 0xa, 0, 0, 0, 0
	.byte 0, 0x51, 0x1f, 7, 0, 0, 0, 0, 0x38, 0xf, 0x7b, 0xa, 0, 0, 0, 0, 0xa0, 0xbe, 0x79, 2, 0, 0, 0, 0
	.globl pointer_ce970
pointer_ce970:
	.quad 0		// filled in when the program is loaded: a01003001
	.byte 0xf9, 0x4d, 0xf, 0, 0, 0, 0, 0, 0xa0, 0x46, 0xec, 6, 0, 0, 0, 0, 7, 0x31, 0xd2, 0x49, 0xf7, 0xf0, 0x8b, 0x14
	.byte 0x91, 0x31, 0xc0, 0x83, 0xfa, 0xff, 0x74, 0x22, 0x48, 0x8b, 0xd, 0x91, 0xa4, 0xbe, 7, 0x31, 0xc0, 0x41, 0x89, 0xd0, 0x49, 0xc1, 0xe0, 4
	.byte 0xd0, 0x1f, 0x15, 7, 0, 0, 0, 0, 0xb8, 0, 0, 0, 0x4c, 0x8b, 0x25, 0xbd, 0x40, 0x5f, 3, 0x48, 0x89, 0xfb, 0x49, 0x8b
	.byte 4, 0x24, 0x48, 0x89, 0x45, 0xd0, 0xc5, 0xf8, 0x10, 0x77, 0xc, 0x48, 0x63, 0x47, 0x30, 0x48, 0, 0xb8, 5, 9, 0, 0, 0, 0
	.byte 0x68, 0x89, 0xd3, 0x48, 0x8b, 0x15, 0x8e, 0xa8, 0x6e, 1, 0x48, 0x8b, 2, 0x48, 0x89, 0x45, 0xd0, 0x48, 0x85, 0xff, 0xf, 0x84, 0x49, 5
	.byte 0, 0, 0x81, 0xc9, 1, 1, 0, 0, 0x20, 0x3a, 0x5a, 1, 0, 0, 0, 0, 0x18, 0x48, 0x8b, 5, 0x70, 0x26, 0x1a, 9
	.byte 0x49, 0x89, 0xf4, 0x48, 0x8b, 0, 0x48, 0x89, 0x45, 0xd0, 0x48, 0x8b, 0x46, 8, 0x48, 0x8b, 0x70, 0x10, 0x48, 0x85, 0xf6, 0xf, 0x84, 0xf6
	.byte 0xe0, 0x99, 0x1d, 1, 0, 0, 0, 0, 0x48, 0x4c, 0x8b, 0x35, 0xb0, 0xc6, 0x56, 9, 0x48, 0x89, 0xfb, 0x49, 0x8b, 6, 0x48, 0x89
	.byte 0x45, 0xd0, 0xf, 0xb7, 0x47, 0x70, 0xf, 0xb7, 0xd0, 0x48, 0x83, 0xc2, 8, 0x48, 0x85, 0xf6, 0xd0, 0xe8, 0x14, 2, 0, 0, 0, 0
	.byte 0x38, 0x4c, 0x8b, 0x3d, 0xc0, 0x77, 0x5f, 8, 0x49, 0x8b, 7, 0x48, 0x89, 0x45, 0xd0, 0x48, 0x85, 0xf6, 0xf, 0x84, 0x43, 3, 0, 0
	.byte 0xf, 0xb6, 0x47, 0xb, 0x49, 0x89, 0xf6, 0x49, 0xb0, 0x8e, 0xf9, 6, 0, 0, 0, 0, 0xf0, 0x6d, 0xdc, 6, 0, 0, 0, 0
	.byte 0x55, 0x48, 0x89, 0xe5, 0x41, 0x56, 0, 0, 0, 0xc0, 0x92, 0xf, 0, 0, 0, 0, 0xcc, 0x92, 0x2c, 9, 0, 0, 0, 0
	.byte 0, 0xc0, 0x2c, 9, 0, 0, 0, 0, 0xa8, 0x1d, 0xae, 0xe, 0, 0, 0, 0, 0, 0x40, 0xae, 0xe, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 0x78, 0x68, 0x74, 0xa, 0, 0, 0, 0, 0xc0, 0x6a, 0x74, 0xa, 0, 0, 0, 0, 0, 0x65, 0x74, 0xa, 0, 0, 0, 0
	.byte 0xc8, 0x6a, 0x74, 0xa, 0, 0, 0, 0, 0x18, 0x67, 0x74, 0xa, 0, 0, 0, 0, 0x60, 0x69, 0x74, 0xa, 0, 0, 0, 0
	.byte 0x60, 0xdb, 0x4f, 9, 0, 0, 0, 0, 6, 0x4d, 0x83, 7, 0x8c, 6, 0x8d, 5, 0x8e, 4, 0x8f, 3, 3, 0xb, 2, 0xc
	.byte 7, 8, 0x41, 0xc, 6, 0x10, 0, 0, 0x2c, 0, 0, 0, 0x6c, 0x72, 1, 0, 0xe0, 0xf6, 0x72, 9, 0, 0, 0, 0
	.byte 0xd0, 0x8d, 0x24, 0, 0x3c, 0x17, 0, 0xfa, 0x2d, 1, 0, 0, 0, 0x41, 0xe, 0x10, 0x86, 2, 0x43, 0xd, 6, 0x43, 0x83, 4
	.byte 0x8e, 3, 2, 0xe2, 0xc, 7, 8, 0x41, 0x80, 0x12, 0x96, 9, 0, 0, 0, 0, 6, 0x42, 0x83, 3, 0x6f, 0xc, 7, 8
	.byte 0x20, 0, 0, 0, 0x7c, 0xa9, 0x47, 0, 0x30, 0x7f, 0x86, 0xfc, 0xc6, 0, 0, 0, 0, 0x41, 0xe, 0x10, 0x86, 2, 0x43, 0xd
	.byte 0xa0, 0x2d, 0xb9, 9, 0, 0, 0, 0, 0x86, 2, 0x43, 0xd, 6, 0x47, 0x83, 4, 0x8e, 3, 2, 0xf6, 0xc, 7, 8, 0x41
	.byte 0xc, 6, 0x10, 0, 0x24, 0, 0, 0, 0xa8, 0xc4, 0x6a, 0, 0x14, 0xe2, 0x16, 0xfe, 0x20, 0x49, 0xdc, 9, 0, 0, 0, 0
	.byte 6, 0x4d, 0x83, 7, 0x8c, 6, 0x8d, 5, 0x8e, 4, 0x8f, 3, 3, 0xdc, 1, 0xc, 7, 8, 0x41, 0xc, 6, 0x10, 0, 0
	.byte 0x2c, 0, 0, 0, 0x2c, 0xe0, 0x8d, 0, 0xc0, 0x64, 0xff, 9, 0, 0, 0, 0, 0xb5, 0x9d, 0xad, 0xb3, 0xa4, 0xbb, 0x49, 0x37
	.byte 0x17, 0xa6, 0xd5, 0x46, 0x2c, 0x1f, 0x31, 0xad, 0x6d, 0x3b, 0xff, 0xc2, 0x87, 0x80, 0x7a, 0xb7, 0xff, 0x34, 0x78, 0x36, 0xf3, 0xea, 0x6f, 0xb4
	.byte 0x98, 0x44, 0x23, 0xa, 0, 0, 0, 0, 0xb0, 0x3f, 0x1d, 1, 0, 0, 0, 0, 0x90, 0xcb, 0x70, 0xa, 0, 0, 0, 0
	.byte 0xd0, 0xf2, 0x10, 7, 0, 0, 0, 0, 0x28, 0xd0, 0x70, 0xa, 0, 0, 0, 0, 0x40, 0xec, 0xd2, 2, 0, 0, 0, 0
	.globl _ZZN7convert12_GLOBAL__N_16piecesERKNS_4BodyEPNSt3__16vectorIiNS4_9allocatorIiEEEEE5kLids
_ZZN7convert12_GLOBAL__N_16piecesERKNS_4BodyEPNSt3__16vectorIiNS4_9allocatorIiEEEEE5kLids:
	.quad 0		// filled in when the program is loaded: aDoorDsideF
	.quad 0		// filled in when the program is loaded: aDoorDsideR
	.quad 0		// filled in when the program is loaded: aDoorPsideF
	.quad 0		// filled in when the program is loaded: aDoorPsideR
	.quad 0		// filled in when the program is loaded: aBonnet
	.quad 0		// filled in when the program is loaded: aBoot
	.globl _ZN7convert12_GLOBAL__N_18kPcKindsE
_ZN7convert12_GLOBAL__N_18kPcKindsE:
	.quad 0		// filled in when the program is loaded: aDr
	.byte 0xb1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aDd_1
	.byte 0xb1, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aFt
	.byte 0x62, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aTd
	.byte 3, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aPt
	.byte 0x6a, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aBdr
	.byte 6, 0, 0, 0, 1, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aBdd
	.byte 7, 0, 0, 0, 1, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aBft
	.byte 6, 0, 0, 0, 1, 0, 0, 0
	.globl sysmodtab
sysmodtab:
	.quad 0		// filled in when the program is loaded: aLibsceabstract
	.globl data_cece8
data_cece8:
	.byte 0x5f, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceabstract_0
	.byte 0x58, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceabstract_1
	.byte 0xa1, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceabstract_2
	.byte 0x62, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceabstract_3
	.byte 0x61, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceac3encSp
	.byte 0x13, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceagcSprx
	.byte 0x94, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceagcdrive
	.byte 0x80, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceagcresou
	.byte 0x93, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceagcvshSp
	.byte 0x86, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceagcvshde
	.byte 0x87, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceajmNativ
	.byte 0x23, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceajmiSprx
	.byte 0x7e, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceamprSprx
	.byte 0xb7, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceappcheck
	.byte 0x32, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceappdbshe
	.byte 0xa7, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceappinstu
	.byte 0x14, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceasyncsto
	.byte 0x77, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceaudioinS
	.byte 2, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceaudioout
	.byte 1, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceaudiosys
	.byte 0x83, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceaudiodec
	.byte 0x2d, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceaudiodec_0
	.byte 0x2e, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceaudiodec_1
	.byte 0x82, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceavsettin
	.byte 0x21, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceavcap2Sp
	.byte 0x85, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscebackupre
	.byte 0x3f, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscebgftSprx
	.byte 0x2a, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscebgsstora
	.byte 0xa3, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscecameraSp
	.byte 0x1a, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscecdlgutil
	.byte 7, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscecommondi
	.byte 0x18, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscecomposit
	.byte 0x8a, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscecomposit_0
	.byte 0x8b, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscecontentl
	.byte 0xad, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscedatatran
	.byte 0x57, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscedbgSprx
	.byte 0x25, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscedipswSpr
	.byte 0x29, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscedseehxSp
	.byte 0x56, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscedtsencSp
	.byte 0x28, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceembedded
	.byte 0x9c, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceembedded_0
	.byte 0x9b, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscefsintern
	.byte 0x66, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceglslimvs
	.byte 0xa9, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscegifparse
	.byte 0x5e, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscegpucaptu
	.byte 0x7f, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscegputrace
	.byte 0x7b, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscegvmp4par
	.byte 0x5c, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscehidcontr
	.byte 0x17, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscehttpSprx
	.byte 0xa, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscehttp2Spr
	.byte 0x8c, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscehttpcach
	.byte 0x78, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceicuSprx
	.byte 0xa8, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceiduSprx
	.byte 0xa6, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceimageuti
	.byte 0x59, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceipmiSprx
	.byte 0x1d, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscejemspace
	.byte 0x9e, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscejitbridg
	.byte 0x6f, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscejpegpars
	.byte 0x5b, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscejscSprx
	.byte 0xb0, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscejsccompi
	.byte 0x70, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscejxrSprx
	.byte 0xb4, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscejxrparse
	.byte 0xb5, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscekbemulat
	.byte 0x31, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscelibressl
	.byte 0x65, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscelibressl_0
	.byte 0xb8, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceloginmgr
	.byte 0x45, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscemarlinSp
	.byte 0x27, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscematSprx
	.byte 0x48, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscembusSprx
	.byte 0x1e, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscemediafra
	.byte 0x95, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscemediafra_0
	.byte 0xb6, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscemetadata
	.byte 0x5a, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscenkwebSpr
	.byte 0x79, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscenkwebkit
	.byte 0x7a, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscenetSprx_0
	.byte 0x1c, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscenetctlSp
	.byte 9, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscengs2Sprx
	.byte 0x90, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscenpcommon
	.byte 0xc, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscenpgamein
	.byte 0x8d, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscenpmanage
	.byte 0xd, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscenpremote
	.byte 0x9a, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscenpsnsSpr
	.byte 0x1b, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscenptcsSpr
	.byte 0xa0, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscenpwebapi
	.byte 0xe, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscenpwebapi_0
	.byte 0x8f, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceopuscelt
	.byte 0x44, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceopuscelt_0
	.byte 0x43, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceopusdecS
	.byte 0x69, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceopussilk
	.byte 0x68, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceorbiscom
	.byte 0x71, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscepadSprx
	.byte 0x24, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscepngparse
	.byte 0x5d, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceposixfor
	.byte 0x98, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscepsmSprx
	.byte 0x30, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscerazorcpu
	.byte 0x75, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceregmgrSp
	.byte 0x1f, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceremotepl
	.byte 0xb9, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceresource
	.byte 0x92, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscernpsappm
	.byte 0x76, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscertcSprx
	.byte 0x20, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscesavedata
	.byte 0xf, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceshareint
	.byte 0x8e, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscesocialsc
	.byte 0xae, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscesslSprx
	.byte 0xb, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscesulphadr
	.byte 0x3b, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscesyscoreS
	.byte 4, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscesysutilS
	.byte 0x26, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscesystemlo
	.byte 0xb3, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscesystemlo_0
	.byte 0x89, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscesystemlo_1
	.byte 0x9f, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscesystemlo_2
	.byte 0x88, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscesystemse
	.byte 0x10, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscesystemtt
	.byte 0x97, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceteeclien
	.byte 0xa2, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibsceuserserv
	.byte 0x11, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscevcodecSp
	.byte 0x91, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscevdeccore
	.byte 0x15, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscevdecsavc
	.byte 0x36, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscevdecshev
	.byte 0x3c, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscevdecsvp9
	.byte 0xaf, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscevencSprx
	.byte 0x84, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscevideoout
	.byte 0x22, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscevideoout_0
	.byte 0x46, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscevideostr
	.byte 0xb2, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscevisionma
	.byte 0x12, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscevnainter
	.byte 0x7c, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscevnawebso
	.byte 0x7d, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscevoicecom
	.byte 0x99, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscewebSprx
	.byte 0x72, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscewebkit2S
	.byte 0x73, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscewebkit2s
	.byte 0x74, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibscewebmpars
	.byte 0xa4, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibcairoSprx
	.byte 0xac, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibcurlSprx
	.byte 0xb1, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibicuSprx
	.byte 0xaa, 0, 0, 0x80, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: aLibpng16Sprx
	.byte 0xab, 0, 0, 0x80, 0, 0, 0, 0

	.section .leonida.got,"aw",@progbits
	.globl _ZN9libunwind13DwarfFDECacheINS_17LocalAddressSpaceEE14_initialBufferE_ptr
_ZN9libunwind13DwarfFDECacheINS_17LocalAddressSpaceEE14_initialBufferE_ptr:
	.quad 0		// filled in when the program is loaded: data_671f50
	.globl _ZTSDn_ptr
_ZTSDn_ptr:
	.quad 0		// filled in when the program is loaded: _ZTSDn
	.globl _ZTSv_ptr
_ZTSv_ptr:
	.quad 0		// filled in when the program is loaded: _ZTSv
	.globl memmove_ptr
memmove_ptr:
	.zero 8
	.globl open_ptr
open_ptr:
	.zero 8
	.globl write_ptr
write_ptr:
	.zero 8
	.globl memcmp_ptr
memcmp_ptr:
	.zero 8
	.globl close_ptr
close_ptr:
	.zero 8
	.globl rename_ptr
rename_ptr:
	.zero 8
	.globl unlink_ptr
unlink_ptr:
	.zero 8
	.globl fstat_ptr
fstat_ptr:
	.zero 8
	.globl read_ptr
read_ptr:
	.zero 8
	.globl memset_ptr
memset_ptr:
	.zero 8
	.globl pthread_create_ptr
pthread_create_ptr:
	.zero 8
	.globl pthread_setspecific_ptr
pthread_setspecific_ptr:
	.zero 8
	.globl malloc_ptr
malloc_ptr:
	.zero 8
	.globl free_ptr
free_ptr:
	.zero 8
	.globl aligned_alloc_ptr
aligned_alloc_ptr:
	.zero 8
	.globl pthread_once_ptr
pthread_once_ptr:
	.zero 8
	.globl pthread_getspecific_ptr
pthread_getspecific_ptr:
	.zero 8
	.globl pthread_key_create_ptr
pthread_key_create_ptr:
	.zero 8
	.globl pthread_mutex_lock_ptr
pthread_mutex_lock_ptr:
	.zero 8
	.globl pthread_mutex_unlock_ptr
pthread_mutex_unlock_ptr:
	.zero 8
	.globl calloc_ptr
calloc_ptr:
	.zero 8
	.globl __stderrp_ptr
__stderrp_ptr:
	.zero 8
	.globl fwrite_ptr
fwrite_ptr:
	.zero 8
	.globl vfprintf_ptr
vfprintf_ptr:
	.zero 8
	.globl fputc_ptr
fputc_ptr:
	.zero 8
	.globl abort_ptr
abort_ptr:
	.zero 8
	.globl fprintf_ptr
fprintf_ptr:
	.zero 8
	.globl fflush_ptr
fflush_ptr:
	.zero 8
	.globl getenv_ptr
getenv_ptr:
	.zero 8
	.globl pthread_rwlock_wrlock_ptr
pthread_rwlock_wrlock_ptr:
	.zero 8
	.globl pthread_rwlock_unlock_ptr
pthread_rwlock_unlock_ptr:
	.zero 8
	.globl memcpy_ptr
memcpy_ptr:
	.zero 8
	.globl __eh_frame_start_ptr
__eh_frame_start_ptr:
	.quad 0		// filled in when the program is loaded: data_a74b0
	.globl pthread_rwlock_rdlock_ptr
pthread_rwlock_rdlock_ptr:
	.zero 8
	.globl strcmp_ptr
strcmp_ptr:
	.zero 8
	.globl strlen_ptr
strlen_ptr:
	.zero 8
	.globl realloc_ptr
realloc_ptr:
	.zero 8
	.globl fputs_ptr
fputs_ptr:
	.zero 8
	.globl memchr_ptr
memchr_ptr:
	.zero 8
	.globl isxdigit_ptr
isxdigit_ptr:
	.zero 8
	.globl snprintf_ptr
snprintf_ptr:
	.zero 8
	.globl clock_gettime_ptr
clock_gettime_ptr:
	.zero 8
	.globl __error_ptr
__error_ptr:
	.zero 8
	.globl strerror_r_ptr
strerror_r_ptr:
	.zero 8
	.globl pthread_cond_wait_ptr
pthread_cond_wait_ptr:
	.zero 8
	.globl pthread_cond_broadcast_ptr
pthread_cond_broadcast_ptr:
	.zero 8
	.globl wcslen_ptr
wcslen_ptr:
	.zero 8
	.globl wmemchr_ptr
wmemchr_ptr:
	.zero 8
	.globl wmemcmp_ptr
wmemcmp_ptr:
	.zero 8
	.globl strtoul_ptr
strtoul_ptr:
	.zero 8
	.globl strtoll_ptr
strtoll_ptr:
	.zero 8
	.globl strtoull_ptr
strtoull_ptr:
	.zero 8
	.globl strtof_ptr
strtof_ptr:
	.zero 8
	.globl strtod_ptr
strtod_ptr:
	.zero 8
	.globl strtold_ptr
strtold_ptr:
	.zero 8
	.globl wcstoul_ptr
wcstoul_ptr:
	.zero 8
	.globl wcstoll_ptr
wcstoll_ptr:
	.zero 8
	.globl wcstoull_ptr
wcstoull_ptr:
	.zero 8
	.globl wcstof_ptr
wcstof_ptr:
	.zero 8
	.globl wcstod_ptr
wcstod_ptr:
	.zero 8
	.globl wcstold_ptr
wcstold_ptr:
	.zero 8
	.globl swprintf_ptr
swprintf_ptr:
	.zero 8
	.globl strtol_ptr
strtol_ptr:
	.zero 8
	.globl wcstol_ptr
wcstol_ptr:
	.zero 8
	.globl pthread_join_ptr
pthread_join_ptr:
	.zero 8
	.globl pthread_detach_ptr
pthread_detach_ptr:
	.zero 8
	.globl sysconf_ptr
sysconf_ptr:
	.zero 8
	.globl nanosleep_ptr
nanosleep_ptr:
	.zero 8
	.globl pthread_cond_signal_ptr
pthread_cond_signal_ptr:
	.zero 8
	.globl pthread_cond_timedwait_ptr
pthread_cond_timedwait_ptr:
	.zero 8
	.globl pthread_mutex_trylock_ptr
pthread_mutex_trylock_ptr:
	.zero 8
	.globl pthread_mutexattr_init_ptr
pthread_mutexattr_init_ptr:
	.zero 8
	.globl pthread_mutexattr_settype_ptr
pthread_mutexattr_settype_ptr:
	.zero 8
	.globl pthread_mutex_init_ptr
pthread_mutex_init_ptr:
	.zero 8
	.globl pthread_mutexattr_destroy_ptr
pthread_mutexattr_destroy_ptr:
	.zero 8
	.globl pthread_mutex_destroy_ptr
pthread_mutex_destroy_ptr:
	.zero 8
	.globl pthread_self_ptr
pthread_self_ptr:
	.zero 8
	.globl pthread_cond_destroy_ptr
pthread_cond_destroy_ptr:
	.zero 8
	.globl __stdoutp_ptr
__stdoutp_ptr:
	.zero 8
	.globl setvbuf_ptr
setvbuf_ptr:
	.zero 8
	.globl signal_ptr
signal_ptr:
	.zero 8
	.globl atexit_ptr
atexit_ptr:
	.zero 8
	.globl socket_ptr
socket_ptr:
	.zero 8
	.globl bind_ptr
bind_ptr:
	.zero 8
	.globl usleep_ptr
usleep_ptr:
	.zero 8
	.globl listen_ptr
listen_ptr:
	.zero 8
	.globl sceKernelSetProcessName_ptr
sceKernelSetProcessName_ptr:
	.zero 8
	.globl strchr_ptr
strchr_ptr:
	.zero 8
	.globl mkdir_ptr
mkdir_ptr:
	.zero 8
	.globl fopen_ptr
fopen_ptr:
	.zero 8
	.globl fgets_ptr
fgets_ptr:
	.zero 8
	.globl strstr_ptr
strstr_ptr:
	.zero 8
	.globl fclose_ptr
fclose_ptr:
	.zero 8
	.globl getpid_ptr
getpid_ptr:
	.zero 8
	.globl kevent_ptr
kevent_ptr:
	.zero 8
	.globl pread_ptr
pread_ptr:
	.zero 8
	.globl opendir_ptr
opendir_ptr:
	.zero 8
	.globl readdir_ptr
readdir_ptr:
	.zero 8
	.globl strncmp_ptr
strncmp_ptr:
	.zero 8
	.globl rmdir_ptr
rmdir_ptr:
	.zero 8
	.globl strrchr_ptr
strrchr_ptr:
	.zero 8
	.globl closedir_ptr
closedir_ptr:
	.zero 8
	.globl strerror_ptr
strerror_ptr:
	.zero 8
	.globl strcpy_ptr
strcpy_ptr:
	.zero 8
	.globl vsnprintf_ptr
vsnprintf_ptr:
	.zero 8
	.globl sceKernelSendNotificationRequest_ptr
sceKernelSendNotificationRequest_ptr:
	.zero 8
	.globl gettimeofday_ptr
gettimeofday_ptr:
	.zero 8
	.globl sysctl_ptr
sysctl_ptr:
	.zero 8
	.globl vp_host_begin_ptr
vp_host_begin_ptr:
	.quad 0		// filled in when the program is loaded: vp_host_begin
	.globl kqueue_ptr
kqueue_ptr:
	.zero 8
	.globl stat_ptr
stat_ptr:
	.zero 8
	.globl qsort_ptr
qsort_ptr:
	.zero 8
	.globl setsockopt_ptr
setsockopt_ptr:
	.zero 8
	.globl raise_ptr
raise_ptr:
	.zero 8
	.globl fsync_ptr
fsync_ptr:
	.zero 8
	.globl strncasecmp_ptr
strncasecmp_ptr:
	.zero 8
	.globl strdup_ptr
strdup_ptr:
	.zero 8
	.globl time_ptr
time_ptr:
	.zero 8
	.globl strftime_ptr
strftime_ptr:
	.zero 8
	.globl lseek_ptr
lseek_ptr:
	.zero 8
	.globl atoi_ptr
atoi_ptr:
	.zero 8
	.globl strcspn_ptr
strcspn_ptr:
	.zero 8
	.globl access_ptr
access_ptr:
	.zero 8
	.globl sceKernelGetAppInfo_ptr
sceKernelGetAppInfo_ptr:
	.zero 8
	.globl fgetc_ptr
fgetc_ptr:
	.zero 8
	.globl flock_ptr
flock_ptr:
	.zero 8
	.globl sinf_ptr
sinf_ptr:
	.zero 8
	.globl tolower_ptr
tolower_ptr:
	.zero 8
	.globl localtime_s_ptr
localtime_s_ptr:
	.zero 8
	.globl __cxa_atexit_ptr
__cxa_atexit_ptr:
	.zero 8
	.globl ldexp_ptr
ldexp_ptr:
	.zero 8
	.globl frexp_ptr
frexp_ptr:
	.zero 8
	.globl sscanf_ptr
sscanf_ptr:
	.zero 8
	.globl sync_ptr
sync_ptr:
	.zero 8
	.globl ferror_ptr
ferror_ptr:
	.zero 8
	.globl _end_ptr
_end_ptr:
	.quad 0		// filled in when the program is loaded: data_7c7d80
	.globl __init_array_start_ptr
__init_array_start_ptr:
	.quad 0		// filled in when the program is loaded: __init_array_start
	.globl __init_array_end_ptr
__init_array_end_ptr:
	.quad 0		// filled in when the program is loaded: data_664718

	.section .leonida.rodata,"a",@progbits
	.globl long_cf9e0
long_cf9e0:
	.quad 8
	.globl long_cf9e8
long_cf9e8:
	.quad 0xf
	.globl long_cf9f0
long_cf9f0:
	.quad 0x41cdcd6500000000
	.globl long_cf9f8
long_cf9f8:
	.quad 0xe0c0a0806040200
	.globl long_cfa00
long_cfa00:
	.quad 0xbff0000000000000
	.globl long_cfa08
long_cfa08:
	.quad 0x3f847ae147ae147b
	.globl long_cfa10
long_cfa10:
	.quad 0x41adcd6500000000
	.globl long_cfa18
long_cfa18:
	.quad 0x3f0000001f
	.globl long_cfa20
long_cfa20:
	.ascii "\372~j\274t\223h?"
	.globl long_cfa28
long_cfa28:
	.quad 0x400000000
	.globl long_cfa30
long_cfa30:
	.quad 0x7ff0000000000000
	.globl long_cfa38
long_cfa38:
	.quad 0x80800f0903808080
	.globl long_cfa40
long_cfa40:
	.quad 0x4030000000000000
	.globl long_cfa48
long_cfa48:
	.quad 0x3cb0000000000000
	.globl long_cfa50
long_cfa50:
	.quad 0x3ff0000000000000
	.globl long_cfa58
long_cfa58:
	.quad 0x3d719799812dea11
	.globl long_cfa60
long_cfa60:
	.quad 0x7fffffffffffffff
	.globl long_cfa68
long_cfa68:
	.zero 8
	.globl long_cfa70
long_cfa70:
	.quad 0x43e0000000000000
	.globl long_cfa78
long_cfa78:
	.quad 0xd0c090805040100
	.globl long_cfa80
long_cfa80:
	.quad 0x8080800a04808080
	.globl long_cfa88
long_cfa88:
	.quad 0xa048080800c0600
	.globl data_cfa90
data_cfa90:
	.byte 0x89, 0x50, 0x4e, 0x47, 0xd, 0xa, 0x1a, 0xa
	.globl long_cfa98
long_cfa98:
	.quad 0x4024000000000000
	.globl long_cfaa0
long_cfaa0:
	.quad 0x8000000000000000
	.globl long_cfaa8
long_cfaa8:
	.quad 0x80800e0802808080
	.globl long_cfab0
long_cfab0:
	.quad 0x3fe0000000000000
	.globl long_cfab8
long_cfab8:
	.quad 0xb058080800d0701
	.globl long_cfac0
long_cfac0:
	.quad 0x3e112e0be826d695
	.globl long_cfac8
long_cfac8:
	.quad 0x1fffffff0
	.globl long_cfad0
long_cfad0:
	.quad 0x42b8000043200000
	.globl long_cfad8
long_cfad8:
	.quad 0x3f30624dd2f1a9fc
	.globl long_cfae0
long_cfae0:
	.quad 0x4008000000000000
	.globl long_cfae8
long_cfae8:
	.quad 0xf0d0b0907050301
	.globl long_cfaf0
long_cfaf0:
	.quad 0x50000000b
	.globl long_cfaf8
long_cfaf8:
	.quad 0x1d1c191815141110
	.globl long_cfb00
long_cfb00:
	.quad 0x412e848000000000
	.globl long_cfb08
long_cfb08:
	.quad 0x3fb0000000000000
	.globl long_cfb10
long_cfb10:
	.quad 0x40efffe000000000
	.globl long_cfb18
long_cfb18:
	.quad 0x427c000041f80000
	.globl long_cfb20
long_cfb20:
	.quad 0x3f50624dd2f1a9fc
	.globl long_cfb28
long_cfb28:
	.quad 0x3f1a36e2eb1c432d
	.globl long_cfb30
long_cfb30:
	.quad 0xbf1a36e2eb1c432d
	.globl long_cfb38
long_cfb38:
	.quad 0xc060080800e0802
	.globl block_cfb40
block_cfb40:
	.byte 0, 0, 0, 0, 0, 0, 0x30, 0x43, 0, 0, 0, 0, 0, 0, 0x30, 0x45, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f
	.byte 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f
	.globl block_cfb60
block_cfb60:
	.byte 3, 9, 0xf, 0x80, 0x80, 1, 7, 0xd, 0, 0, 0, 0, 0, 0, 0, 0
	.globl block_cfb70
block_cfb70:
	.byte 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 3, 7, 0xb, 0xf, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0x7f, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0x7f
	.byte 0xf, 0xf, 0xf, 0xf, 0xf, 0xf, 0xf, 0xf, 0xf, 0xf, 0xf, 0xf, 0xf, 0xf, 0xf, 0xf, 8, 0, 8, 0, 8, 0, 8, 0
	.byte 8, 0, 8, 0, 8, 0, 8, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.globl block_cfbd0
block_cfbd0:
	.byte 9, 9, 9, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.globl block_cfbe0
block_cfbe0:
	.byte 0, 0, 0x30, 0x43, 0, 0, 0x30, 0x45, 0, 0, 0, 0, 0, 0, 0, 0
	.globl block_cfbf0
block_cfbf0:
	.byte 0x52, 0x53, 0x43, 0x38, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0xff, 0xff, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.globl block_cfc20
block_cfc20:
	.byte 1, 0x23, 0x45, 0x67, 0x89, 0xab, 0xcd, 0xef, 0xfe, 0xdc, 0xba, 0x98, 0x76, 0x54, 0x32, 0x10, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 4, 0, 0, 0
	.globl block_cfc40
block_cfc40:
	.byte 0xfe, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xfd, 0xff, 0xff, 0xff, 0xfc, 0xff, 0xff, 0xff, 0x80, 0x80, 0x80, 2, 8, 0xe, 0x80, 0x80
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0xe0, 0x3f, 0, 0, 0, 0, 0, 0, 0xe0, 0x3f
	.globl block_cfc70
block_cfc70:
	.byte 0, 4, 8, 0xc, 0, 4, 8, 0xc, 0, 4, 8, 0xc, 0, 4, 8, 0xc
	.globl block_cfc80
block_cfc80:
	.byte 1, 0, 3, 2, 5, 4, 7, 6, 9, 8, 0xb, 0xa, 0xd, 0xc, 0xf, 0xe, 0, 0, 0x20, 0x43, 0, 0, 0xb8, 0x42
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 2, 6, 0xa, 0xe, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 0, 0xff, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.globl block_cfcc0
block_cfcc0:
	.byte 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0, 0, 0, 0, 0, 0xff, 0, 0xff, 0, 0xff, 0, 0xff, 0
	.byte 0xff, 0, 0xff, 0, 0xff, 0, 0xff, 0, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19
	.globl block_cfcf0
block_cfcf0:
	.byte 1, 0, 0, 0, 4, 0, 0, 0, 7, 0, 0, 0, 2, 0, 0, 0
	.globl block_cfd00
block_cfd00:
	.byte 0, 0, 1, 0, 2, 0, 3, 0, 4, 0, 5, 0, 6, 0, 7, 0
	.globl block_cfd10
block_cfd10:
	.byte 0, 4, 8, 0xc, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0xa9, 0xa9, 0xa9, 0xa9, 0xa9, 0xa9, 0xa9, 0xa9
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 4, 6, 0, 2, 4, 6, 0, 0, 0, 0, 0, 0, 0, 0
	.globl block_cfd40
block_cfd40:
	.byte 5, 0, 0, 0, 0xb, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.globl block_cfd50
block_cfd50:
	.byte 0x80, 0x80, 0x80, 5, 0xb, 0x80, 0x80, 0x80, 0, 0, 0, 0, 0, 0, 0, 0, 0xa9, 0xa9, 0xa9, 0xa9, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0x7e, 0xfa, 0x7e, 0xfa, 0x7e, 0xfa, 0x7e, 0xfa, 0x7e, 0xfa, 0x7e, 0xfa, 0x7e, 0xfa, 0x7e, 0xfa
	.globl block_cfd80
block_cfd80:
	.byte 0x80, 0x80, 0x80, 0x80, 1, 0, 7, 6, 0xd, 0xc, 0x80, 0x80, 0x80, 0x80, 0x80, 0x80
	.globl block_cfd90
block_cfd90:
	.byte 0xd0, 0xd0, 0xd0, 0xd0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.globl block_cfda0
block_cfda0:
	.byte 0xf0, 0xf0, 0xf0, 0xf0, 0xf0, 0xf0, 0xf0, 0xf0, 0xf0, 0xf0, 0xf0, 0xf0, 0xf0, 0xf0, 0xf0, 0xf0
	.globl block_cfdb0
block_cfdb0:
	.byte 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.globl block_cfdc0
block_cfdc0:
	.byte 0xf0, 0xff, 0xff, 0x7f, 0, 0, 0xff, 0x7f, 0, 0, 0, 0, 0, 0, 0, 0
	.globl aGoodloader_2
aGoodloader_2:
	.asciz "GoodLoader"
	.zero 5
	.globl block_cfde0
block_cfde0:
	.byte 0, 8, 0, 0, 0, 0x10, 0, 0, 0, 0x20, 0, 0, 0, 0x40, 0, 0, 1, 7, 0xd, 0x80, 0x80, 0x80, 5, 0xb
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0x6f, 0x16, 0x6f, 0x16, 0x6f, 0x16, 0x6f, 0x16, 0x6f, 0x16, 0x6f, 0x16, 0x6f, 0x16, 0x6f, 0x16
	.globl block_cfe10
block_cfe10:
	.byte 0, 0, 0, 0, 3, 0, 0, 0, 6, 0, 0, 0, 1, 0, 0, 0, 1, 5, 9, 0xd, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0xf0, 0x3f, 0, 0, 0, 0, 0, 0, 0xf0, 0x3f
	.byte 0, 6, 0xc, 0x80, 0x80, 0x80, 4, 0xa, 0, 0, 0, 0, 0, 0, 0, 0, 0x80, 0x80, 0x80, 3, 9, 0xf, 0x80, 0x80
	.byte 0, 0, 0, 0, 0, 0, 0, 0
	.globl block_cfe60
block_cfe60:
	.byte 0x80, 0x80, 0x80, 4, 0xa, 0x80, 0x80, 0x80, 0, 0, 0, 0, 0, 0, 0, 0
	.globl block_cfe70
block_cfe70:
	.byte 5, 4, 0xb, 0xa, 0x80, 0x80, 0x80, 0x80, 0x80, 0x80, 3, 2, 9, 8, 0xf, 0xe
	.globl block_cfe80
block_cfe80:
	.byte 0, 0, 0, 0, 0xe0, 0xff, 0xef, 0x40, 0, 0, 0, 0, 0xe0, 0xff, 0xef, 0x40, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf
	.byte 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf
	.globl block_cfea0
block_cfea0:
	.ascii "converted models"
	.globl data_cfeb0
data_cfeb0:
	.byte 0x51, 0x8d, 0x64, 0xa6, 0x35, 0xde, 0xd8, 0xc1, 0xe6, 0xb0, 0x39, 0xb1, 0xc3, 0xe5, 0x52, 0x30
	.globl block_cfec0
block_cfec0:
	.zero 16
	.globl block_cfed0
block_cfed0:
	.byte 0x20, 0x31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.globl block_cfee0
block_cfee0:
	.byte 0xd0, 0xd0, 0xd0, 0xd0, 0xd0, 0xd0, 0xd0, 0xd0, 0, 0, 0, 0, 0, 0, 0, 0
	.globl block_cfef0
block_cfef0:
	.byte 0, 0, 0, 0, 0, 0, 0, 0x80, 0, 0, 0, 0, 0, 0, 0, 0x80, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10
	.byte 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10
	.globl block_cff10
block_cff10:
	.byte 0, 3, 6, 9, 0xc, 0xf, 2, 5, 8, 0xb, 0xe, 1, 4, 7, 0xa, 0xd, 0x80, 0x80, 0x80, 0x80, 0x80, 0x80, 0x80, 0x80
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0x5a, 0x1c, 0x5a, 0x1c, 0x5a, 0x1c, 0x5a, 0x1c, 0x5a, 0x1c, 0x5a, 0x1c, 0x5a, 0x1c, 0x5a, 0x1c
	.globl block_cff40
block_cff40:
	.byte 9, 9, 9, 9, 9, 9, 9, 9, 0, 0, 0, 0, 0, 0, 0, 0, 2, 8, 0xe, 0x80, 0x80, 0, 6, 0xc
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0xf0, 0xbf, 0, 0, 0, 0, 0, 0, 0xf0, 0xbf
	.globl block_cff70
block_cff70:
	.byte 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 0xa, 0xb, 0xc, 0xd, 0xe, 0xf
	.globl block_cff80
block_cff80:
	.byte 0x56, 0x50, 0x41, 0x4b, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 3, 5, 7, 9, 0xb, 0xd, 0xf
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0x93, 0xf4, 0x93, 0xf4, 0x93, 0xf4, 0x93, 0xf4, 0x93, 0xf4, 0x93, 0xf4, 0x93, 0xf4, 0x93, 0xf4
	.byte 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20
	.globl data_cffc0
data_cffc0:
	.byte 0, 0, 0, 0, 0, 0, 0xf8, 0x7f, 0, 0, 0, 0, 0, 0, 0xf0, 0x7f
	.globl format
format:
	.asciz "libunwind: _Unwind_RaiseException(ex_obj=%p)\n"
	.globl aLibunwindUnwin_23
aLibunwindUnwin_23:
	.asciz "libunwind: unwind_phase2_forced(ex_obj=%p): __unw_get_proc_info failed => _URC_END_OF_STACK\n"
	.globl aGetfloatregist
aGetfloatregist:
	.asciz "getFloatRegister"
	.globl aDwCfaAdvanceLo_0
aDwCfaAdvanceLo_0:
	.asciz "DW_CFA_advance_loc4: new offset=%lu\n"
	.globl aDwCfaDefCfaSfR
aDwCfaDefCfaSfR:
	.asciz "DW_CFA_def_cfa_sf(reg=%lu, offset=%ld)\n"
	.globl aDwCfaRestoreRe
aDwCfaRestoreRe:
	.asciz "DW_CFA_restore(reg=%lu)\n"
	.globl aRbp
aRbp:
	.asciz "rbp"
	.globl aScanEhTab
aScanEhTab:
	.asciz "scan_eh_tab"
	.globl aBase0DwEhPeDat
aBase0DwEhPeDat:
	.asciz "(base != 0) && \"DW_EH_PE_datarel is invalid with a base of 0\""
	.globl aPureVirtualFun
aPureVirtualFun:
	.asciz "Pure virtual function called!"
	.globl src
src:
	.asciz "false"
	.globl aVectortype
aVectortype:
	.asciz "VectorType"
	.globl aTypetemplatepa
aTypetemplatepa:
	.asciz "TypeTemplateParamDecl"
	.globl aNodePrecSpaces
aNodePrecSpaces:
	.asciz "Node::Prec::Spaceship"
	.globl aBlockInvoke
aBlockInvoke:
	.asciz "_block_invoke"
	.globl aVttFor
aVttFor:
	.asciz "VTT for "
	.globl aOperator_37
aOperator_37:
	.asciz "operator+="
	.globl aWcharT
aWcharT:
	.asciz "wchar_t"
	.globl aUnsignedShort
aUnsignedShort:
	.asciz "unsigned short"
	.globl aUnsignedLongLo
aUnsignedLongLo:
	.asciz "unsigned long long"
	.globl aDecltypeAuto
aDecltypeAuto:
	.asciz " decltype(auto)"
	.globl block_d01d7
block_d01d7:
	.asciz "unspecified system_category error"
	.globl aDataLeonidaMod_7
aDataLeonidaMod_7:
	.asciz "/data/leonida/mods/thirdparty/switches.cfg"
	.globl aScripts
aScripts:
	.asciz "scripts/"
	.globl aJpg
aJpg:
	.asciz ".jpg"
	.globl aShell32Dll
aShell32Dll:
	.asciz "shell32.dll"
	.globl aUserenvDll
aUserenvDll:
	.asciz "userenv.dll"
	.globl aViceluaAsi
aViceluaAsi:
	.asciz "ViceLua.asi"
	.globl aSuspectedTheGa_0
aSuspectedTheGa_0:
	.asciz "suspected: the game ended %u s after the mods were started and nothing names a mod; this one ran last (%s)%s"
	.globl aSS_3
aSS_3:
	.asciz "%s: %s"
	.globl aDataLeonidaMod_12
aDataLeonidaMod_12:
	.asciz "/data/leonida/mods/thirdparty/.goodloader/mode.txt"
	.globl aTheFirstBytesO
aTheFirstBytesO:
	.asciz "the first bytes of PLAYER_PED_ID are not the expected ones\n"
	.globl aAStartWithoutM
aAStartWithoutM:
	.asciz "a start without mods: the game has ended early twice and nothing names a mod\n"
	.globl aSPfsmntSS
aSPfsmntSS:
	.asciz "%s/pfsmnt/%s-%s"
	.globl aGameFileSSLluB
aGameFileSSLluB:
	.asciz "game file: %s: %s, %llu bytes, %u textures from %llu,"
	.globl aInSS
aInSS:
	.asciz "in %s:%s"
	.globl aModsNoMemoryFo
aModsNoMemoryFo:
	.asciz "mods: no memory for the index of %u files\n"
	.globl aBadCodeLengths
aBadCodeLengths:
	.asciz "bad code lengths"
	.globl aBadSizes
aBadSizes:
	.asciz "bad sizes"
	.globl aMemoryAskedFor
aMemoryAskedFor:
	.asciz "memory: asked for %s\n"
	.globl aMunmap
aMunmap:
	.asciz "munmap"
	.globl aTheInGamePartA
aTheInGamePartA:
	.asciz "the in-game part and the mods"
	.globl aModelsCouldNot
aModelsCouldNot:
	.asciz " models could not be prepared: "
	.globl aPc
aPc:
	.asciz "pc\t"
	.globl aBadSS
aBadSS:
	.asciz "bad\t%s\t%s\n"
	.globl aLibscefsintern
aLibscefsintern:
	.asciz "libSceFsInternalForVsh.sprx"
	.globl aSDS
aSDS:
	.asciz "%s:%d: %s"
	.globl aLibunwindSS
aLibunwindSS:
	.asciz "libunwind: %s - %s\n"
	.globl aLibunwindUnwGe_0
aLibunwindUnwGe_0:
	.asciz "libunwind: __unw_get_fpreg(cursor=%p, regNum=%d, &value=%p)\n"
	.globl aDwCfaSetLoc
aDwCfaSetLoc:
	.asciz "DW_CFA_set_loc\n"
	.globl aDwEhPeFuncrelP
aDwEhPeFuncrelP:
	.asciz "DW_EH_PE_funcrel pointer encoding not supported"
	.globl aTmpTmp8nl3sbag_4
aTmpTmp8nl3sbag_4:
	.asciz "/tmp/tmp.8nl3SbAGCF/llvm-project-18.1.8.src/libcxxabi/src/private_typeinfo.cpp"
	.globl aQualrestrict
aQualrestrict:
	.asciz "QualRestrict"
	.globl aExpandedspecia
aExpandedspecia:
	.asciz "ExpandedSpecialSubstitution"
	.globl aConditionalexp
aConditionalexp:
	.asciz "ConditionalExpr"
	.globl aRequiresexpr
aRequiresexpr:
	.asciz "RequiresExpr"
	.globl aUa9enableIfi
aUa9enableIfi:
	.asciz "Ua9enable_ifI"
	.globl aLong
aLong:
	.asciz "long"
	.globl aFloat128
aFloat128:
	.asciz "__float128"
	.globl aDecltypeAuto_0
aDecltypeAuto_0:
	.asciz "decltype(auto)"
	.globl aImaginary
aImaginary:
	.asciz " imaginary"
	.globl aSFailedToRelea
aSFailedToRelea:
	.asciz "%s failed to release mutex"
	.globl text_d0625
text_d0625:
	.asciz "%f"
	.globl aToldToStopData
aToldToStopData:
	.asciz "told to stop (/data/leonida/mods/thirdparty/.goodloader/stop)%s\n"
	.globl aNoticeS
aNoticeS:
	.asciz "notice: %s\n"
	.globl aXinput13Dll
aXinput13Dll:
	.asciz "xinput1_3.dll"
	.globl aMz
aMz:
	.asciz "MZ"
	.globl aApiMs
aApiMs:
	.asciz "api-ms-"
	.globl aS_3
aS_3:
	.asciz ", %s,"
	.globl aInItsScript
aInItsScript:
	.asciz "in its script"
	.globl aSIsNotWrittenW
aSIsNotWrittenW:
	.asciz "%s is not written: what lies there did not go into the game at its start, and the mod does not know it"
	.globl aSDOfDOfItsCons
aSDOfDOfItsCons:
	.asciz " %s (%d of %d of its constants)"
	.globl aTitleOfTheGame
aTitleOfTheGame:
	.asciz "title of the game: %s\n"
	.globl aLargeDllsInPla
aLargeDllsInPla:
	.asciz "large DLLs in place"
	.globl aMemoryAPieceDi
aMemoryAPieceDi:
	.asciz "memory: a piece did not become executable\n"
	.globl aCouldNotBeSet
aCouldNotBeSet:
	.asciz "could not be set"
	.globl block_d0790
block_d0790:
	.ascii "Check that it was copied complet"
	.globl aEly
aEly:
	.asciz "ely."
	.globl aModelsOf
aModelsOf:
	.asciz " models of "
	.globl aUserHomebrewLi
aUserHomebrewLi:
	.asciz "/user/homebrew/lib/%s"
	.globl aGetenv_0
aGetenv_0:
	.asciz "getenv"
	.globl aMprotect
aMprotect:
	.asciz "mprotect"
	.globl aScesysmodulelo
aScesysmodulelo:
	.asciz "sceSysmoduleLoadModuleInternal: 0x%x\n"
	.globl aLibsceabstract_3
aLibsceabstract_3:
	.asciz "libSceAbstractYoutube.sprx"
	.globl aLibsceac3encSp
aLibsceac3encSp:
	.asciz "libSceAc3Enc.sprx"
	.globl aLibscemediafra_0
aLibscemediafra_0:
	.asciz "libSceMediaFrameworkUtil.sprx"
	.globl aUnableToLoadS
aUnableToLoadS:
	.asciz "Unable to load %s\n"
	.globl aDwCfaDefCfaExp
aDwCfaDefCfaExp:
	.asciz "DW_CFA_def_cfa_expression(expression=0x%lx, length=%lu)\n"
	.globl aDwCfaValOffset
aDwCfaValOffset:
	.asciz "DW_CFA_val_offset(reg=%lu, offset=%ld\n"
	.globl aDwCfaGnuArgsSi
aDwCfaGnuArgsSi:
	.asciz "DW_CFA_GNU_args_size(%lu)\n"
	.globl aRcx
aRcx:
	.asciz "rcx"
	.globl aTmpTmp8nl3sbag
aTmpTmp8nl3sbag:
	.asciz "/tmp/tmp.8nl3SbAGCF/llvm-project-18.1.8.src/libcxxabi/src/cxa_demangle.cpp"
	.globl aS
aS:
	.asciz "%s("
	.globl aNodePrecAdditi
aNodePrecAdditi:
	.asciz "Node::Prec::Additive"
	.globl aNodePrecComma
aNodePrecComma:
	.asciz "Node::Prec::Comma"
	.globl aNewexpr
aNewexpr:
	.asciz "NewExpr"
	.globl aAuto_0
aAuto_0:
	.asciz "auto"
	.globl aTypename
aTypename:
	.asciz "typename "
	.globl aId_1
aId_1:
	.asciz "id<"
	.globl aAlreadyRunning
aAlreadyRunning:
	.asciz "already running."
	.globl a02d02d02d03dSS
a02d02d02d03dSS:
	.asciz "%02d:%02d:%02d.%03d %s%s%s%s%s\n"
	.globl aSwitchesDataLe
aSwitchesDataLe:
	.asciz "switches: /data/leonida/mods/thirdparty/switches.cfg cannot be read: every mod is on, and the file stays as it is"
	.globl aO6meta
aO6meta:
	.asciz ".o6meta"
	.globl aXinput14Dll
aXinput14Dll:
	.asciz "xinput1_4.dll"
	.globl aPlugins_1
aPlugins_1:
	.asciz "/plugins/"
	.globl aWinmm_1
aWinmm_1:
	.asciz "winmm"
	.globl aVicehookDll
aVicehookDll:
	.asciz "vicehook.dll"
	.globl aComctl32Dll
aComctl32Dll:
	.asciz "comctl32.dll"
	.globl aDnsapiDll
aDnsapiDll:
	.asciz "dnsapi.dll"
	.globl aSSSS
aSSSS:
	.asciz "%s | %s | %s | %s"
	.globl aStillInUseTake
aStillInUseTake:
	.asciz "still in use, taken away later"
	.globl aOnlyDataIsChan
aOnlyDataIsChan:
	.asciz "only data is changed"
	.globl aAsExpected
aAsExpected:
	.asciz "as expected"
	.globl aLibkernelPrx
aLibkernelPrx:
	.asciz "libkernel.prx"
	.globl text_d0ac9
text_d0ac9:
	.asciz " "
	.globl aCreatetexture
aCreatetexture:
	.asciz "createTexture"
	.globl aViseUiDrawImag
aViseUiDrawImag:
	.asciz "vise.ui.draw_image"
	.globl aCouldNotWriteT
aCouldNotWriteT:
	.asciz "could not write the in-game part\n"
	.globl aInGamePartWrit
aInGamePartWrit:
	.asciz "in-game part written"
	.globl aGateTheNearPag
aGateTheNearPag:
	.asciz "gate: the near page is out of reach\n"
	.globl aItWillBeKnownW
aItWillBeKnownW:
	.asciz "it will be known when they are chosen"
	.globl aTheNumberOfVer
aTheNumberOfVer:
	.asciz "the number of vertices cannot be made even"
	.globl aNeitherTheVert
aNeitherTheVert:
	.asciz "neither the vertices nor the header name the bone"
	.globl aItsChunksDoNot
aItsChunksDoNot:
	.asciz "its chunks do not add up to its size"
	.globl aIsthreaded
aIsthreaded:
	.asciz "__isthreaded"
	.globl aSprintf
aSprintf:
	.asciz "sprintf"
	.globl aCalloc_0
aCalloc_0:
	.asciz "calloc"
	.globl aLibsceappinstu
aLibsceappinstu:
	.asciz "libSceAppInstUtil.sprx"
	.globl aLibscehttp2Spr
aLibscehttp2Spr:
	.asciz "libSceHttp2.sprx"
	.globl aLibscenpwebapi
aLibscenpwebapi:
	.asciz "libSceNpWebApi.sprx"
	.globl aLibscevdecsvp9
aLibscevdecsvp9:
	.asciz "libSceVdecSvp9.native.sprx"
	.globl aLibscevencSprx
aLibscevencSprx:
	.asciz "libSceVenc.sprx"
	.globl aUnexpectedHand
aUnexpectedHand:
	.asciz "unexpected_handler unexpectedly returned"
	.globl aLibunwindUnwin_11
aLibunwindUnwin_11:
	.asciz "libunwind: unwind_phase2(ex_obj=%p): __unw_step_stage2() reached bottom => _URC_END_OF_STACK\n"
	.globl aLibunwindUnwin_12
aLibunwindUnwin_12:
	.asciz "libunwind: unwind_phase2(ex_obj=%p): _URC_INSTALL_CONTEXT\n"
	.globl aLibunwindUnwAd
aLibunwindUnwAd:
	.asciz "libunwind: __unw_add_dynamic_fde: bad fde: %s\n"
	.globl aStepwithdwarf
aStepwithdwarf:
	.asciz "stepWithDwarf"
	.globl aLibunwindMalfo_2
aLibunwindMalfo_2:
	.asciz "libunwind: malformed DW_CFA_def_cfa DWARF unwind, reg too big\n"
	.globl aDwCfaDefCfaOff_0
aDwCfaDefCfaOff_0:
	.asciz "DW_CFA_def_cfa_offset_sf(%d)\n"
	.globl aFindfde
aFindfde:
	.asciz "findFDE"
	.globl aLld
aLld:
	.asciz "%lld"
	.globl aNodePrecMultip
aNodePrecMultip:
	.asciz "Node::Prec::Multiplicative"
	.globl aNodePrecIor
aNodePrecIor:
	.asciz "Node::Prec::Ior"
	.globl aNodePrecOrif
aNodePrecOrif:
	.asciz "Node::Prec::OrIf"
	.globl aCastexpr
aCastexpr:
	.asciz "CastExpr"
	.globl aInitlistexpr
aInitlistexpr:
	.asciz "InitListExpr"
	.globl aSz
aSz:
	.asciz "sZ"
	.globl aOperator_6
aOperator_6:
	.asciz "operator="
	.globl aOperator_10
aOperator_10:
	.asciz "operator,"
	.globl aOperator_21
aOperator_21:
	.asciz "operator>="
	.globl aInt128
aInt128:
	.asciz "__int128"
	.globl aStoll
aStoll:
	.asciz "stoll"
	.globl aStoull
aStoull:
	.asciz "stoull"
	.globl aConditionVaria_1
aConditionVaria_1:
	.asciz "condition_variable::timed wait: mutex not locked"
	.globl aNoGame
aNoGame:
	.asciz "no game\n"
	.globl aO6tail
aO6tail:
	.asciz ".o6tail"
	.globl aSPackages
aSPackages:
	.asciz "%s/packages"
	.globl aSS
aSS:
	.asciz "%s%s"
	.globl aDwmapiDll
aDwmapiDll:
	.asciz "dwmapi.dll"
	.globl aUnderTheConsol
aUnderTheConsol:
	.asciz ", under the console's own menu"
	.globl aTheGameEndedUS_0
aTheGameEndedUS_0:
	.asciz "the game ended %u s after it was left without mods: %s"
	.globl aItIsSwitchedOf
aItIsSwitchedOf:
	.asciz "It is switched off (crashed) in switches.cfg; to try it again write on there"
	.globl aTheGameSRecord
aTheGameSRecord:
	.asciz "the game's record is not as on the firmware we know: only its pid is asked before a write\n"
	.globl aDoesNotMatch
aDoesNotMatch:
	.asciz "does not match"
	.globl aTheGameIsClosi
aTheGameIsClosi:
	.asciz "the game is closing: nothing more is written into it\n"
	.globl aTmp
aTmp:
	.asciz ".tmp"
	.globl aCouldNotWriteS
aCouldNotWriteS:
	.asciz "could not write %s: %s"
	.globl a01003001
a01003001:
	.asciz "01.003.001"
	.globl aSomethingIsMis
aSomethingIsMis:
	.asciz "something is missing"
	.globl aSNotFound
aSNotFound:
	.asciz "%s: not found\n"
	.globl stbi__process_marker_tag_423
stbi__process_marker_tag_423:
	.asciz "Adobe"
	.globl aBadCompression
aBadCompression:
	.asciz "bad compression"
	.globl aBadSosLen
aBadSosLen:
	.asciz "bad SOS len"
	.globl aDataUBytesAt0x
aDataUBytesAt0x:
	.asciz "data: %u bytes at 0x%llx\n"
	.globl path
path:
	.asciz "/data/leonida"
	.globl aThisStartIsWit
aThisStartIsWit:
	.asciz "this start is without mods: the game closed twice within a minute and nothing says which mod it was.\nThey are back at the next start after a minute of play. Best switch off first what you added last."
	.globl aWatchDSetAt0xL
aWatchDSetAt0xL:
	.asciz "watch %d set at 0x%llx\n"
	.globl aABufferLiesOut
aABufferLiesOut:
	.asciz "a buffer lies outside the physical section"
	.globl aTheSkeletonRun
aTheSkeletonRun:
	.asciz "the skeleton runs out of its section"
	.globl aP
aP:
	.asciz "p"
	.globl aDd_1
aDd_1:
	.asciz "dd"
	.globl aThereIsSomethi_0
aThereIsSomethi_0:
	.asciz "there is something else behind the meshes"
	.globl aLibscesysmodul
aLibscesysmodul:
	.asciz "libSceSysmodule.sprx"
	.globl aLibsceagcvshSp
aLibsceagcvshSp:
	.asciz "libSceAgcVsh.sprx"
	.globl aLibscecdlgutil
aLibscecdlgutil:
	.asciz "libSceCdlgUtilServer.sprx"
	.globl aLibscegvmp4par
aLibscegvmp4par:
	.asciz "libSceGvMp4Parser.sprx"
	.globl aLibsceorbiscom
aLibsceorbiscom:
	.asciz "libSceOrbisCompat.sprx"
	.globl aLibscewebkit2S
aLibscewebkit2S:
	.asciz "libSceWebKit2.sprx"
	.globl aTmpTmp8nl3sbag_0
aTmpTmp8nl3sbag_0:
	.asciz "/tmp/tmp.8nl3SbAGCF/llvm-project-18.1.8.src/libcxxabi/src/fallback_malloc.cpp"
	.globl aLibunwindUnwin_13
aLibunwindUnwin_13:
	.asciz "libunwind: unwind_phase2(ex_obj=%p): re-entering user code with ip=0x%lx, sp=0x%lx\n"
	.globl aLibunwindUnwSt
aLibunwindUnwSt:
	.asciz "libunwind: __unw_step(cursor=%p)\n"
	.globl aLastregIntCiei
aLastregIntCiei:
	.asciz "lastReg >= (int)cieInfo.returnAddressRegister && \"register range does not contain return address register\""
	.globl aDwCfaRestoreSt
aDwCfaRestoreSt:
	.asciz "DW_CFA_restore_state\n"
	.globl aLibunwindMalfo_4
aLibunwindMalfo_4:
	.asciz "libunwind: malformed DW_CFA_val_offset DWARF unwind, reg (%lu) out of range\n\n"
	.globl aXmm12
aXmm12:
	.asciz "xmm12"
	.globl aCieVersionIsNo
aCieVersionIsNo:
	.asciz "CIE version is not 1 or 3"
	.globl aStdException
aStdException:
	.asciz "std::exception"
	.globl aStdBadCast
aStdBadCast:
	.asciz "std::bad_cast"
	.globl aSpecialsubkind_3
aSpecialsubkind_3:
	.asciz "SpecialSubKind::basic_string"
	.globl aNodePrecUnary
aNodePrecUnary:
	.asciz "Node::Prec::Unary"
	.globl aNodePrecCondit
aNodePrecCondit:
	.asciz "Node::Prec::Conditional"
	.globl aOperator_15
aOperator_15:
	.asciz "operator.*"
	.globl aSizeof_0
aSizeof_0:
	.asciz "sizeof "
	.globl aB0e
aB0e:
	.asciz "b0E"
	.globl aRq
aRq:
	.asciz "rQ"
	.globl aDc
aDc:
	.asciz "DC"
	.globl aEnableIf
aEnableIf:
	.asciz " [enable_if:"
	.globl aThis_0
aThis_0:
	.asciz "this "
	.globl aThreadSpecific
aThreadSpecific:
	.asciz "__thread_specific_ptr construction failed"
	.globl aRecursiveTimed
aRecursiveTimed:
	.asciz "recursive_timed_mutex lock limit reached"
	.globl block_d1517
block_d1517:
	.ascii "The future has already been retr"
	.globl block_d1537
block_d1537:
	.ascii "ieved from the promise or packag"
	.globl aEdTask
aEdTask:
	.asciz "ed_task."
	.globl block_d1560
block_d1560:
	.ascii "Operation not permitted on an ob"
	.globl block_d1580
block_d1580:
	.asciz "ject without an associated state."
	.globl aWb
aWb:
	.asciz "wb"
	.globl aGoodloader_3
aGoodloader_3:
	.asciz "GoodLoader "
	.globl aSS_0
aSS_0:
	.asciz "%s/%s"
	.globl aLuau
aLuau:
	.asciz ".luau"
	.globl aFailed
aFailed:
	.asciz "failed"
	.globl aGoodloader01Wr
aGoodloader01Wr:
	.asciz "# GoodLoader 0.1 wrote this on %Y-%m-%d at %H:%M:%S. One line per mod: name | file | on, off, loaded, failed or crashed | why | milliseconds of a frame, while the game runs\n"
	.globl aACleanEnd
aACleanEnd:
	.asciz "a clean end"
	.globl aSSUU
aSSUU:
	.asciz "%s %s %u.%u"
	.globl aDataLeonidaMod_4
aDataLeonidaMod_4:
	.asciz "/data/leonida/mods/thirdparty/.goodloader/saves/%s"
	.globl aNoFreePaddingL_0
aNoFreePaddingL_0:
	.asciz "no free padding left in the game's data\n"
	.globl aItsTableCannot
aItsTableCannot:
	.asciz "its table cannot be read"
	.globl aSIsNotA64BitWi
aSIsNotA64BitWi:
	.asciz "%s is not a 64-bit Windows mod"
	.globl aBadCodelengths
aBadCodelengths:
	.asciz "bad codelengths"
	.globl aErrorTheModsTa
aErrorTheModsTa:
	.asciz "error: the mods take %llu bytes and %u fit: the game is left alone\n"
	.globl aAskingTheSyste
aAskingTheSyste:
	.asciz ": asking the system's pool"
	.globl aCouldNotLoadTh
aCouldNotLoadTh:
	.asciz "could not load the mods. Check /data/leonida/logs/goodloader.log"
	.globl aAPieceBelongsT
aAPieceBelongsT:
	.asciz "a piece belongs to a bone that does not exist"
	.globl aTruncatedBody
aTruncatedBody:
	.asciz "truncated body"
	.globl aExtract
aExtract:
	.asciz "Extract "
	.globl aOpen_0
aOpen_0:
	.asciz "open"
	.globl aLibscecontentl
aLibscecontentl:
	.asciz "libSceContentListController.sprx"
	.globl aLibscenetSprx_0
aLibscenetSprx_0:
	.asciz "libSceNet.sprx"
	.globl aLibscepsmSprx
aLibscepsmSprx:
	.asciz "libScePsm.sprx"
	.globl aLibscesavedata
aLibscesavedata:
	.asciz "libSceSaveData.sprx"
	.globl aLibscevideostr
aLibscevideostr:
	.asciz "libSceVideoStreamingEngine_sys.sprx"
	.globl aThreadConstruc
aThreadConstruc:
	.asciz "thread constructor failed"
	.globl aUnwindResumeCa
aUnwindResumeCa:
	.asciz "_Unwind_Resume() can't return"
	.globl aLibunwindUnwin_26
aLibunwindUnwin_26:
	.asciz "libunwind: _Unwind_ForcedUnwind(ex_obj=%p, stop=%p)\n"
	.globl aParsefdeinstru_0
aParsefdeinstru_0:
	.asciz "parseFDEInstructions"
	.globl aLibunwindMalfo_12
aLibunwindMalfo_12:
	.asciz "libunwind: malformed DW_CFA_def_cfa_sf DWARF unwind, reg too big\n"
	.globl aCanTBinarySear
aCanTBinarySear:
	.asciz "Can't binary search on variable length encoded data."
	.globl aR15
aR15:
	.asciz "r15"
	.globl aXmm7
aXmm7:
	.asciz "xmm7"
	.globl aLibunwindLockL
aLibunwindLockL:
	.asciz "libunwind: _lock.lock() failed in %s\n"
	.globl aBadArrayNewLen
aBadArrayNewLen:
	.asciz "bad_array_new_length"
	.globl aCanCatch
aCanCatch:
	.asciz "can_catch"
	.globl text_d19d7
text_d19d7:
	.asciz ", "
	.globl aQualvolatile
aQualvolatile:
	.asciz "QualVolatile"
	.globl aFunctiontype
aFunctiontype:
	.asciz "FunctionType"
	.globl aFunctionrefqua_0
aFunctionrefqua_0:
	.asciz "FunctionRefQual::FrefQualRValue"
	.globl aBitinttype
aBitinttype:
	.asciz "BitIntType"
	.globl aNodePrecAssign
aNodePrecAssign:
	.asciz "Node::Prec::Assign"
	.globl aArraysubscript
aArraysubscript:
	.asciz "ArraySubscriptExpr"
	.globl aMemberexpr
aMemberexpr:
	.asciz "MemberExpr"
	.globl aFoldexpr
aFoldexpr:
	.asciz "FoldExpr"
	.globl aStringliteral
aStringliteral:
	.asciz "StringLiteral"
	.globl aNestedrequirem
aNestedrequirem:
	.asciz "NestedRequirement"
	.globl aExplicitobject
aExplicitobject:
	.asciz "ExplicitObjectParameter"
	.globl aGs
aGs:
	.asciz "gs"
	.globl aOperator_8
aOperator_8:
	.asciz "operator&"
	.globl aOperator_26
aOperator_26:
	.asciz "operator<<"
	.globl aOperator_36
aOperator_36:
	.asciz "operator|"
	.globl aOperator_46
aOperator_46:
	.asciz "operator>>"
	.globl aDn
aDn:
	.asciz "Dn"
	.globl aYptnk
aYptnk:
	.asciz "yptnk"
	.globl aDn_0
aDn_0:
	.asciz "dn"
	.globl aLi
aLi:
	.asciz "li"
	.globl aFriend
aFriend:
	.asciz "::friend "
	.globl aChar8T
aChar8T:
	.asciz "char8_t"
	.globl aStdNullptrT
aStdNullptrT:
	.asciz "std::nullptr_t"
	.globl aObjcproto
aObjcproto:
	.asciz "objcproto"
	.globl aDv
aDv:
	.asciz "Dv"
	.globl aClockGettimeCl_0
aClockGettimeCl_0:
	.asciz "clock_gettime(CLOCK_MONOTONIC) failed"
	.globl aDataLeonidaLog
aDataLeonidaLog:
	.asciz "/data/leonida/logs/goodloader/%s.log"
	.globl aCrashed
aCrashed:
	.asciz "crashed"
	.globl aViseCoreDll
aViseCoreDll:
	.asciz "vise_core.dll"
	.globl aD3d12Dll
aD3d12Dll:
	.asciz "d3d12.dll"
	.globl aXaudio
aXaudio:
	.asciz "xaudio"
	.globl aMsvcp
aMsvcp:
	.asciz "msvcp"
	.globl aUxthemeDll
aUxthemeDll:
	.asciz "uxtheme.dll"
	.globl aNeedsSWhichIsN
aNeedsSWhichIsN:
	.asciz "needs %s, which is not here"
	.globl aDataLeonidaMod_8
aDataLeonidaMod_8:
	.asciz "/data/leonida/mods/thirdparty/state.txt"
	.globl aAndItIsNotTheF
aAndItIsNotTheF:
	.asciz ", and it is not the first time"
	.globl aBelongsToTheSy
aBelongsToTheSy:
	.asciz "belongs to the system"
	.globl aErrorCouldNotS
aErrorCouldNotS:
	.asciz "error: could not save %s: %s"
	.globl aNoModsToStart
aNoModsToStart:
	.asciz "no mods to start\n"
	.globl aMapZuPieces
aMapZuPieces:
	.asciz "map: %zu pieces\n"
	.globl a0xLlxLluKbRigh
a0xLlxLluKbRigh:
	.asciz "  0x%llx %llu KB rights %d page 0x%016llx level %d\n"
	.globl aS_4
aS_4:
	.asciz " %s"
	.globl aLayerRowsOffTx
aLayerRowsOffTx:
	.asciz "layer/rows_off.txt"
	.globl aReadPastBuffer
aReadPastBuffer:
	.asciz "read past buffer"
	.globl aItSeesItAlread
aItSeesItAlread:
	.asciz "it sees it already"
	.globl aFt
aFt:
	.asciz "ft"
	.globl aShortLineInThe
aShortLineInThe:
	.asciz "short line in the mod list"
	.globl aModelsZuFilesO
aModelsZuFilesO:
	.asciz "models: %zu files of the PC, %zu are left out: the game takes %zu"
	.globl aS_5
aS_5:
	.asciz "%s\n"
	.globl aGetargv
aGetargv:
	.asciz "getargv"
	.globl a118SS_0
a118SS_0:
	.asciz "<118>[%s] %s\n"
	.globl aSystemCommonLi_0
aSystemCommonLi_0:
	.asciz "/system/common/lib/libSceSysmodule.sprx"
	.globl aLibsceaudioinS
aLibsceaudioinS:
	.asciz "libSceAudioIn.sprx"
	.globl aLibscehidcontr
aLibscehidcontr:
	.asciz "libSceHidControl.sprx"
	.globl aLibscesyscoreS
aLibscesyscoreS:
	.asciz "libSceSysCore.sprx"
	.globl aLibscewebmpars
aLibscewebmpars:
	.asciz "libSceWebmParserMdrw.sprx"
	.globl aATreeForRayTra
aATreeForRayTra:
	.asciz "a tree for ray tracing is made for the graphics chip of the PC; its model works without it"
	.globl aLibunwindUnwin_16
aLibunwindUnwin_16:
	.asciz "libunwind: _Unwind_Resume(ex_obj=%p)\n"
	.globl aLibunwindUnwin_32
aLibunwindUnwin_32:
	.asciz "libunwind: _Unwind_GetIP(context=%p) => 0x%lx\n"
	.globl aLibunwindUnwGe
aLibunwindUnwGe:
	.asciz "libunwind: __unw_get_reg(cursor=%p, regNum=%d, &value=%p)\n"
	.globl aLengthStaticCa
aLengthStaticCa:
	.asciz "length < static_cast<pint_t>(~0) && \"pointer overflow\""
	.globl aGetuleb128
aGetuleb128:
	.asciz "getULEB128"
	.globl aLibunwindEhhea
aLibunwindEhhea:
	.asciz "libunwind: EHHeaderParser::decodeTableEntry: bad fde: %s\n"
	.globl aR11
aR11:
	.asciz "r11"
	.globl aQualnone
aQualnone:
	.asciz "QualNone"
	.globl aCtorvtablespec
aCtorvtablespec:
	.asciz "CtorVtableSpecialName"
	.globl aTemplatetempla
aTemplatetempla:
	.asciz "TemplateTemplateParamDecl"
	.globl aParameterpack
aParameterpack:
	.asciz "ParameterPack"
	.globl aNodePrecPrimar
aNodePrecPrimar:
	.asciz "Node::Prec::Primary"
	.globl aNodePrecShift
aNodePrecShift:
	.asciz "Node::Prec::Shift"
	.globl aPrefixexpr
aPrefixexpr:
	.asciz "PrefixExpr"
	.globl aOperator_20
aOperator_20:
	.asciz "operator=="
	.globl aOperator_40
aOperator_40:
	.asciz "operator++"
	.globl aStaticCast
aStaticCast:
	.byte 0x73, 0x74, 0x61, 0x74, 0x69, 0x63, 0x5f, 0x63, 0x61, 0x73, 0x74, 0, 0x20, 0x3a, 0x20, 0
	.globl aFp
aFp:
	.asciz "fp"
	.globl aAbi
aAbi:
	.asciz "[abi:"
	.globl aBool
aBool:
	.asciz "bool"
	.globl block_d1fb6
block_d1fb6:
	.asciz "unspecified generic_category error"
	.globl aSFailedToAcqui
aSFailedToAcqui:
	.asciz "%s failed to acquire mutex"
	.globl aThreadJoinFail
aThreadJoinFail:
	.asciz "thread::join failed"
	.globl aGoodloader01Gp
aGoodloader01Gp:
	.asciz "GoodLoader 0.1 (GPL-3.0, see README), firmware %08x\n"
	.globl aDll
aDll:
	.asciz ".dll"
	.globl text_d2042
text_d2042:
	.asciz "/"
	.globl aDModelFileS
aDModelFileS:
	.asciz "%d model file%s"
	.globl aJpeg
aJpeg:
	.asciz ".jpeg"
	.globl aLua
aLua:
	.asciz ".lua"
	.globl aZtd
aZtd:
	.asciz ".ztd"
	.globl aWininetDll
aWininetDll:
	.asciz "wininet.dll"
	.globl aIsNotContiguou
aIsNotContiguou:
	.asciz "is not contiguous"
	.globl a25
a25:
	.asciz "%25"
	.globl aGameVersionS
aGameVersionS:
	.asciz "game version: %s\n"
	.globl aTheFirstBytesO_0
aTheFirstBytesO_0:
	.asciz "the first bytes of the draw list function are not the expected ones\n"
	.globl aS02x
aS02x:
	.asciz "%s%02x"
	.globl aBadAcHuff
aBadAcHuff:
	.asciz "bad AC huff"
	.globl aInGamePartMove
aInGamePartMove:
	.asciz "in-game part moved by 0x%llx: %llu addresses\n"
	.globl aErrorNoMemoryF
aErrorNoMemoryF:
	.asciz "error: no memory for the mods' files\n"
	.globl aTheLargeDlls
aTheLargeDlls:
	.asciz "the large DLLs"
	.globl aFirstDrawingOf
aFirstDrawingOf:
	.asciz "first drawing of the game"
	.globl aTargetOutOfRea
aTargetOutOfRea:
	.asciz "target out of reach\n"
	.globl aTwoGeometriesS
aTwoGeometriesS:
	.asciz "two geometries share a list and want different bones"
	.globl aUnableToInitia
aUnableToInitia:
	.asciz "Unable to initialize patches"
	.globl aStrncmp_0
aStrncmp_0:
	.asciz "strncmp"
	.globl aLibsceicuSprx
aLibsceicuSprx:
	.asciz "libSceIcu.sprx"
	.globl aLibscenpgamein
aLibscenpgamein:
	.asciz "libSceNpGameIntent.sprx"
	.globl aLibscevnainter
aLibscevnainter:
	.asciz "libSceVnaInternal.sprx"
	.globl aLibpng16Sprx
aLibpng16Sprx:
	.asciz "libpng16.sprx"
	.globl data_d2228
data_d2228:
	.zero 1
	.globl aLibunwindUnwin_0
aLibunwindUnwin_0:
	.asciz "libunwind: unwind_phase1(ex_obj=%p): pc=0x%lx, start_ip=0x%lx, func=%s, lsda=0x%lx, personality=0x%lx\n"
	.globl aLibunwindMalfo_0
aLibunwindMalfo_0:
	.asciz "libunwind: malformed DW_CFA_offset_extended DWARF unwind, reg too big\n"
	.globl aXmm1
aXmm1:
	.asciz "xmm1"
	.globl aFdeHasZeroLeng
aFdeHasZeroLeng:
	.asciz "FDE has zero length"
	.globl aAdd
aAdd:
	.asciz "add"
	.globl aActionsUaSearc_0
aActionsUaSearc_0:
	.asciz "actions & (_UA_SEARCH_PHASE | _UA_FORCE_UNWIND)"
	.globl aNametype
aNametype:
	.asciz "NameType"
	.globl aMemberlikefrie
aMemberlikefrie:
	.asciz "MemberLikeFriendName"
	.globl aZ_2
aZ_2:
	.asciz "_Z"
	.globl aSo
aSo:
	.asciz "so"
	.globl aSp
aSp:
	.asciz "sP"
	.globl aLongDouble
aLongDouble:
	.asciz "long double"
	.globl aComplex
aComplex:
	.asciz " complex"
	.globl aUnsigned
aUnsigned:
	.asciz "unsigned "
	.globl aNoConversion
aNoConversion:
	.asciz ": no conversion"
	.globl aRecursiveMutex_0
aRecursiveMutex_0:
	.asciz "recursive_mutex lock failed"
	.globl aGoodloaderElf
aGoodloaderElf:
	.asciz "GoodLoader.elf"
	.globl aTheListOfProce
aTheListOfProce:
	.asciz "the list of processes cannot be read: %s\n"
	.globl aLib
aLib:
	.asciz "lib"
	.globl aComdlg32Dll
aComdlg32Dll:
	.asciz "comdlg32.dll"
	.globl aWs232Dll
aWs232Dll:
	.asciz "ws2_32.dll"
	.globl aOpengl32Dll
aOpengl32Dll:
	.asciz "opengl32.dll"
	.globl aYMDHM
aYMDHM:
	.asciz "%Y-%m-%d %H:%M"
	.globl aAtWork
aAtWork:
	.asciz "at work"
	.globl aTheSdkSaysAnot
aTheSdkSaysAnot:
	.asciz "the SDK says another one"
	.globl aPage0xLlxEmpty
aPage0xLlxEmpty:
	.asciz "page 0x%llx: empty, cannot be checked\n"
	.globl a2b
a2b:
	.asciz "%2B"
	.globl aSIsNotSavedNoF
aSIsNotSavedNoF:
	.asciz "%s is not saved: no file whose name ends in .tmp is"
	.globl aCannotBeRead
aCannotBeRead:
	.asciz "cannot be read"
	.globl aUnknown
aUnknown:
	.asciz "unknown"
	.globl aFrom
aFrom:
	.asciz "from"
	.globl aNew
aNew:
	.asciz ".new"
	.globl aItsIndexIsBrok
aItsIndexIsBrok:
	.asciz "its index is broken"
	.globl aPicturesU
aPicturesU:
	.asciz "pictures: %u\n"
	.globl aAtTheGameSFirs
aAtTheGameSFirs:
	.asciz "at the game's first drawing"
	.globl aCouldNotGiveTh
aCouldNotGiveTh:
	.asciz "could not give the status slot back\n"
	.globl aInstallLockSAf
aInstallLockSAf:
	.asciz "install lock: %s after %d ms, going on\n"
	.globl aTd
aTd:
	.asciz "td"
	.globl aModelsSZuModel
aModelsSZuModel:
	.asciz "models: %s, %zu models in %.1f s, %zu left out, %.2f GB"
	.globl aStartGoodloade
aStartGoodloade:
	.asciz ". Start GoodLoader again."
	.globl text_d2588
text_d2588:
	.asciz "."
	.globl aSNotASharedObj
aSNotASharedObj:
	.asciz "%s: Not a shared object\n"
	.globl aScekernelstopu
aScekernelstopu:
	.asciz "sceKernelStopUnloadModule"
	.globl aLibsceappdbshe
aLibsceappdbshe:
	.asciz "libSceAppDbShellCoreClient.sprx"
	.globl aLibscebackupre
aLibscebackupre:
	.asciz "libSceBackupRestoreUtil.sprx"
	.globl aLibscembusSprx
aLibscembusSprx:
	.asciz "libSceMbus.sprx"
	.globl aLibsceshareint
aLibsceshareint:
	.asciz "libSceShareInternal.native.sprx"
	.globl aLibsceuserserv
aLibsceuserserv:
	.asciz "libSceUserService.sprx"
	.globl aLibscevdecsavc
aLibscevdecsavc:
	.asciz "libSceVdecSavc2.native.sprx"
	.globl aLibscewebkit2s
aLibscewebkit2s:
	.asciz "libSceWebKit2Secure.sprx"
	.globl aTerminateHandl
aTerminateHandl:
	.asciz "terminate_handler unexpectedly returned"
	.globl aLibunwindUnwin_27
aLibunwindUnwin_27:
	.asciz "libunwind: _Unwind_GetLanguageSpecificData(context=%p) => 0x%lx\n"
	.globl aLibunwindUnwin_28
aLibunwindUnwin_28:
	.asciz "libunwind: _Unwind_GetRegionStart(context=%p) => 0x%lx\n"
	.globl aLibunwindUnwSe_0
aLibunwindUnwSe_0:
	.asciz "libunwind: __unw_set_fpreg(cursor=%p, regNum=%d, value=%g)\n"
	.globl aLibunwindUnwIs_0
aLibunwindUnwIs_0:
	.asciz "libunwind: __unw_is_signal_frame(cursor=%p)\n"
	.globl aLibunwindMalfo_14
aLibunwindMalfo_14:
	.asciz "libunwind: malformed DW_CFA_restore DWARF unwind, reg (%lu) out of range\n"
	.globl aTruncatedUleb1
aTruncatedUleb1:
	.asciz "truncated uleb128 expression"
	.globl aLibunwindUnsup_0
aLibunwindUnsup_0:
	.asciz "libunwind: unsupported .eh_frame_hdr version: %u at %lx\n"
	.globl aXmm13
aXmm13:
	.asciz "xmm13"
	.globl aQualtype
aQualtype:
	.asciz "QualType"
	.globl aPixelvectortyp
aPixelvectortyp:
	.asciz "PixelVectorType"
	.globl aNodePrecPtrmem
aNodePrecPtrmem:
	.asciz "Node::Prec::PtrMem"
	.globl aSizeofparampac
aSizeofparampac:
	.asciz "SizeofParamPackExpr"
	.globl aDoubleliteral
aDoubleliteral:
	.asciz "DoubleLiteral"
	.globl aLongdoublelite
aLongdoublelite:
	.asciz "LongDoubleLiteral"
	.globl aExprrequiremen
aExprrequiremen:
	.asciz "ExprRequirement"
	.globl aNonVirtualThun
aNonVirtualThun:
	.asciz "non-virtual thunk to "
	.globl aInvalidAccess
aInvalidAccess:
	.asciz "Invalid access!"
	.globl aOperator_7
aOperator_7:
	.asciz "operator&&"
	.globl aDynamicCast_0
aDynamicCast_0:
	.asciz "dynamic_cast"
	.globl aPoppingEmptyVe
aPoppingEmptyVe:
	.asciz "Popping empty vector!"
	.globl aNoexcept_0
aNoexcept_0:
	.asciz "noexcept"
	.globl aRecursiveMutex
aRecursiveMutex:
	.asciz "recursive_mutex constructor failed"
	.globl aFuture
aFuture:
	.asciz "future"
	.globl a7z
a7z:
	.asciz ".7z"
	.globl aSwitchedOffInS
aSwitchedOffInS:
	.asciz "switched off in switches.cfg"
	.globl aMsacm32Dll
aMsacm32Dll:
	.asciz "msacm32.dll"
	.globl aScriptsAnother
aScriptsAnother:
	.asciz "scripts, another mod runs them"
	.globl aSS_2
aSS_2:
	.asciz "%s, %s"
	.globl aTexts
aTexts:
	.asciz "texts"
	.globl aMemoryQueries
aMemoryQueries:
	.asciz "memory queries"
	.globl a2e
a2e:
	.asciz "%2E"
	.globl aDataLeonidaMod_6
aDataLeonidaMod_6:
	.asciz "/data/leonida/mods/thirdparty/.goodloader/pictures.pak"
	.globl aModsDFilesOfCo
aModsDFilesOfCo:
	.asciz "mods: %d files of code (%s), %d files in memory (%zu KB) and %d on the disk, %d left out, %d pictures, %d models, %llu KB of code\n"
	.globl new
new:
	.asciz "/data/leonida/mods/thirdparty/.goodloader/saves/older"
	.globl aTimeSLluMsAfte
aTimeSLluMsAfte:
	.asciz "time: %s, %llu ms after the game was opened\n"
	.globl aTheNewLoader
aTheNewLoader:
	.asciz "the new loader"
	.globl a0xLlxItsPageEn
a0xLlxItsPageEn:
	.asciz "0x%llx: its page entry does not add up, left alone\n"
	.globl aMemoryASystemF
aMemoryASystemF:
	.asciz "memory: a system function is missing\n"
	.globl aLargeDllSUKbAt
aLargeDllSUKbAt:
	.asciz "large DLL: %s, %u KB at 0x%llx, %llu KB of it code"
	.globl aErrorCouldNotP
aErrorCouldNotP:
	.asciz "error: could not put %s into memory"
	.globl aPatchFailed
aPatchFailed:
	.asciz "patch failed\n"
	.globl aSnprintf_0
aSnprintf_0:
	.asciz "snprintf"
	.globl aMemcpy_0
aMemcpy_0:
	.asciz "memcpy"
	.globl aLibsceregmgrSp
aLibsceregmgrSp:
	.asciz "libSceRegMgr.sprx"
	.globl aLibscevnawebso
aLibscevnawebso:
	.asciz "libSceVnaWebsocket.sprx"
	.globl aLibscevoicecom
aLibscevoicecom:
	.asciz "libSceVoiceCommand.sprx"
	.globl aUncaught
aUncaught:
	.asciz "uncaught"
	.globl aCannotAllocate
aCannotAllocate:
	.asciz "cannot allocate __cxa_eh_globals"
	.globl aExecuteOnceFai
aExecuteOnceFai:
	.asciz "execute once failure in __cxa_get_globals_fast()"
	.globl aDwCfaOffsetExt_0
aDwCfaOffsetExt_0:
	.asciz "DW_CFA_offset_extended_sf(reg=%lu, offset=%ld)\n"
	.globl aDwCfaValExpres
aDwCfaValExpres:
	.asciz "DW_CFA_val_expression(reg=%lu, expression=0x%lx, length=%lu)\n"
	.globl aUnsupportedRes
aUnsupportedRes:
	.asciz "unsupported restore location for register"
	.globl aGettableentrys
aGettableentrys:
	.asciz "getTableEntrySize"
	.globl aSpecialsubstit
aSpecialsubstit:
	.asciz "SpecialSubstitution"
	.globl aClosuretypenam
aClosuretypenam:
	.asciz "ClosureTypeName"
	.globl aTypeinfoNameFo
aTypeinfoNameFo:
	.asciz "typeinfo name for "
	.globl aOperatorCoAwai_1
aOperatorCoAwai_1:
	.asciz "operator co_await"
	.globl aReinterpretCas
aReinterpretCas:
	.asciz "reinterpret_cast"
	.globl text_d2d25
text_d2d25:
	.asciz "&"
	.globl text_d2d27
text_d2d27:
	.asciz "&&"
	.globl aCxaGuardReleas_0
aCxaGuardReleas_0:
	.asciz "__cxa_guard_release"
	.globl aConditionVaria_0
aConditionVaria_0:
	.asciz "condition_variable wait failed"
	.globl block_d2d5d
block_d2d5d:
	.ascii "The associated promise has been "
	.globl block_d2d7d
block_d2d7d:
	.ascii "destructed prior to the "
	.globl data_d2d95
data_d2d95:
	.ascii "associat"
	.globl aEdStateBecomin
aEdStateBecomin:
	.asciz "ed state becoming ready."
	.globl aS_14
aS_14:
	.asciz "s"
	.globl aMd
aMd:
	.asciz ".md"
	.globl aMsvcr
aMsvcr:
	.asciz "msvcr"
	.globl aIsNotInTheMap
aIsNotInTheMap:
	.asciz "is not in the map"
	.globl aNotThere
aNotThere:
	.asciz "not there"
	.globl aCodeIsChangedT
aCodeIsChangedT:
	.asciz "code is changed, the mode file asks for it"
	.globl aBadZlibHeader
aBadZlibHeader:
	.asciz "bad zlib header"
	.globl aSysarch
aSysarch:
	.asciz "sysarch"
	.globl aTheSystemSPool
aTheSystemSPool:
	.asciz "the system's pool"
	.globl aBoot
aBoot:
	.asciz "boot"
	.globl aNoChunks
aNoChunks:
	.asciz "no chunks"
	.globl aAChunkDoesNotD
aAChunkDoesNotD:
	.asciz "a chunk does not decompress"
	.globl aATextureWhoseV
aATextureWhoseV:
	.asciz "a texture whose view lies elsewhere"
	.globl aSystemExCommon
aSystemExCommon:
	.asciz "/system_ex/common_ex/lib/%s"
	.globl aSCommonLibS
aSCommonLibS:
	.asciz "/%s/common/lib/%s"
	.globl aFree_0
aFree_0:
	.asciz "free"
	.globl aLibsceajmiSprx
aLibsceajmiSprx:
	.asciz "libSceAjmi.sprx"
	.globl aLibsceembedded
aLibsceembedded:
	.asciz "libSceEmbeddedTts.sprx"
	.globl aLibscegputrace
aLibscegputrace:
	.asciz "libSceGpuTrace.sprx"
	.globl aLibsceposixfor
aLibsceposixfor:
	.asciz "libScePosixForWebKit.sprx"
	.globl aLibscesystemlo_0
aLibscesystemlo_0:
	.asciz "libSceSystemLogger2Delivery.sprx"
	.globl aNoTimeLeft
aNoTimeLeft:
	.asciz "no time left"
	.globl aTruncatedSleb1
aTruncatedSleb1:
	.asciz "truncated sleb128 expression"
	.globl aDwOpPieceNotIm
aDwOpPieceNotIm:
	.asciz "DW_OP_piece not implemented"
	.globl aLibunwindFindu_0
aLibunwindFindu_0:
	.asciz "libunwind: findUnwindSections: index section %p length %p\n"
	.globl aXmm14
aXmm14:
	.asciz "xmm14"
	.globl aLibunwindLockU
aLibunwindLockU:
	.asciz "libunwind: _lock.unlock() failed in %s\n"
	.globl aStdBadAlloc
aStdBadAlloc:
	.asciz "std::bad_alloc"
	.globl aPostfixqualifi
aPostfixqualifi:
	.asciz "PostfixQualifiedType"
	.globl aTemplateparamq
aTemplateparamq:
	.asciz "TemplateParamQualifiedArg"
	.globl aConstrainedtyp
aConstrainedtyp:
	.asciz "ConstrainedTypeTemplateParamDecl"
	.globl aSpecialsubkind_4
aSpecialsubkind_4:
	.asciz "SpecialSubKind::iostream"
	.globl aSubobjectexpr
aSubobjectexpr:
	.asciz "SubobjectExpr"
	.globl aOperator_5
aOperator_5:
	.asciz "operator&="
	.globl aOperator_23
aOperator_23:
	.asciz "operator[]"
	.globl aOperator_27
aOperator_27:
	.asciz "operator<"
	.globl aOperatorNew
aOperatorNew:
	.asciz "operator new[]"
	.globl aOperator_34
aOperator_34:
	.byte 0x6f, 0x70, 0x65, 0x72, 0x61, 0x74, 0x6f, 0x72, 0x7c, 0x3d, 0, 0x20, 0x3f, 0x20, 0
	.globl text_d309e
text_d309e:
	.asciz "..."
	.globl aDecimal128
aDecimal128:
	.asciz "decimal128"
	.globl aFloat_2
aFloat_2:
	.asciz "_Float"
	.globl aUnion
aUnion:
	.asciz "union"
	.globl aVersion01IsRea
aVersion01IsRea:
	.asciz "version 0.1 is ready.\nMods folder: /data/leonida/mods/thirdparty%s"
	.globl block_d30fd
block_d30fd:
	.ascii "/data/leonida/"
	.globl data_d310b
data_d310b:
	.byte 0x6c, 0x6f
	.globl aGsGoodloader
aGsGoodloader:
	.asciz "gs/goodloader"
	.globl text_d311b
text_d311b:
	.asciz "["
	.globl aEbootBin
aEbootBin:
	.asciz "eboot.bin"
	.globl aPdb
aPdb:
	.asciz ".pdb"
	.globl aOpensixLiteTxt
aOpensixLiteTxt:
	.asciz "opensix-lite.txt"
	.globl aScriptsLib
aScriptsLib:
	.asciz "scripts/lib/"
	.globl aOle
aOle:
	.asciz "ole"
	.globl aPsapiDll
aPsapiDll:
	.asciz "psapi.dll"
	.globl aClosedTheGame
aClosedTheGame:
	.asciz "closed the game"
	.globl s2
s2:
	.asciz "PPSA"
	.globl text_d316d
text_d316d:
	.asciz ","
	.globl aUnknownModeDoi
aUnknownModeDoi:
	.asciz "unknown mode: doing nothing\n"
	.globl aMmap
aMmap:
	.asciz "mmap"
	.globl aGameFilesItsFo
aGameFilesItsFo:
	.asciz "game files: its folder was not found\n"
	.globl aCannotBeRead_0
aCannotBeRead_0:
	.asciz " cannot be read"
	.globl aLayerLooseTxt
aLayerLooseTxt:
	.asciz "layer/loose.txt"
	.globl aDataLeonidaMod_18
aDataLeonidaMod_18:
	.asciz "/data/leonida/mods/thirdparty/.goodloader/rows_off.txt"
	.globl aModsPictureEmp
aModsPictureEmp:
	.asciz "mods: picture empty or broken: %s\n"
	.globl aCanTMergeDcAnd
aCanTMergeDcAnd:
	.asciz "can't merge dc and ac"
	.globl aItsSandboxWasN
aItsSandboxWasN:
	.asciz "its sandbox was not found"
	.globl aErrorNoGameAdd
aErrorNoGameAdd:
	.asciz "error: no game address at 0x%x of the in-game part\n"
	.globl aTheInGamePartW
aTheInGamePartW:
	.asciz "the in-game part was not written correctly: it is not started\n"
	.globl aNoPicturePacka
aNoPicturePacka:
	.asciz "no picture package\n"
	.globl aWatchD0xLlxS
aWatchD0xLlxS:
	.asciz "watch %d: 0x%llx %s\n"
	.globl aItHasNoBlockMa
aItHasNoBlockMa:
	.asciz "it has no block map"
	.globl aDoorDsideF
aDoorDsideF:
	.asciz "door_dside_f"
	.globl aItsFileIsNotIn
aItsFileIsNotIn:
	.asciz "its file is not in the mod"
	.globl aUnknownOrderIn
aUnknownOrderIn:
	.asciz "unknown order in the mod list"
	.globl aEnd
aEnd:
	.asciz "end\n"
	.globl aZ
aZ:
	.asciz ".z"
	.globl aGetargc
aGetargc:
	.asciz "getargc"
	.globl aRead_0
aRead_0:
	.asciz "read"
	.globl aLibsceagcvshde
aLibsceagcvshde:
	.asciz "libSceAgcVshDebug.sprx"
	.globl aLibsceajmNativ
aLibsceajmNativ:
	.asciz "libSceAjm.native.sprx"
	.globl aLibsceiduSprx
aLibsceiduSprx:
	.asciz "libSceIdu.sprx"
	.globl aLibscenpremote
aLibscenpremote:
	.asciz "libSceNpRemotePlaySessionSignaling.sprx"
	.globl aLibscenpwebapi_0
aLibscenpwebapi_0:
	.asciz "libSceNpWebApi2.sprx"
	.globl aLibscesocialsc
aLibscesocialsc:
	.asciz "libSceSocialScreen.sprx"
	.globl aLibscesslSprx
aLibscesslSprx:
	.asciz "libSceSsl.sprx"
	.globl aLibscesysutilS
aLibscesysutilS:
	.asciz "libSceSysUtil.sprx"
	.globl aTerminatingDue_1
aTerminatingDue_1:
	.asciz "terminating due to %s exception of type %s"
	.globl aLibunwindLsdaA
aLibunwindLsdaA:
	.asciz "libunwind: lsda at 0x%lx does not start with 0xFF\n"
	.globl aAnonymous
aAnonymous:
	.asciz ".anonymous."
	.globl aLibunwindPrint_0
aLibunwindPrint_0:
	.asciz "LIBUNWIND_PRINT_UNWINDING"
	.globl aDwCfaNop
aDwCfaNop:
	.asciz "DW_CFA_nop\n"
	.globl aEvaluateexpres
aEvaluateexpres:
	.asciz "evaluateExpression"
	.globl aA
aA:
	.asciz "%a"
	.globl aPointertomembe
aPointertomembe:
	.asciz "PointerToMemberType"
	.globl aFunctionencodi
aFunctionencodi:
	.asciz "FunctionEncoding"
	.globl aQualifiedname
aQualifiedname:
	.asciz "QualifiedName"
	.globl aTemplateargume
aTemplateargume:
	.asciz "TemplateArgumentPack"
	.globl aTemplateargs
aTemplateargs:
	.asciz "TemplateArgs"
	.globl aSpecialsubkind_0
aSpecialsubkind_0:
	.asciz "SpecialSubKind::ostream"
	.globl aTyperequiremen
aTyperequiremen:
	.asciz "TypeRequirement"
	.globl aOperatorDelete
aOperatorDelete:
	.asciz "operator delete[]"
	.globl text_d3554
text_d3554:
	.asciz "l"
	.globl aLl
aLl:
	.asciz "ll"
	.globl aTk
aTk:
	.asciz "Tk"
	.globl aSizeof_1
aSizeof_1:
	.asciz "sizeof..."
	.globl aAsi_2
aAsi_2:
	.asciz "asi"
	.globl aYes_1
aYes_1:
	.asciz "yes"
	.globl aScripts_0
aScripts_0:
	.asciz "scripts"
	.globl aWinmmDll
aWinmmDll:
	.asciz "winmm.dll"
	.globl aBcrypt
aBcrypt:
	.asciz "bcrypt"
	.globl aModsUUMsAFrame
aModsUUMsAFrame:
	.asciz "mods: %u.%u ms a frame:"
	.globl old
old:
	.asciz "/data/leonida/mods/thirdparty/.goodloader/saves/old"
	.globl aAndItsCodeCoul
aAndItsCodeCoul:
	.asciz " and its code could not be read"
	.globl aCouldNotChange
aCouldNotChange:
	.asciz "could not change the script slots\n"
	.globl aCouldNotReadTh
aCouldNotReadTh:
	.asciz "could not read the game's memory map\n"
	.globl aApp0Patch0Unio
aApp0Patch0Unio:
	.asciz "app0-patch0-union"
	.globl aFspath
aFspath:
	.asciz "fspath"
	.globl aErrorDataHostB
aErrorDataHostB:
	.asciz "error: /data/host.bin is not an in-game part\n"
	.globl aGoingOnWithout
aGoingOnWithout:
	.asciz "going on without it: the mod cannot read its pictures and large files by itself\n"
	.globl aScekernelavail
aScekernelavail:
	.asciz "sceKernelAvailableFlexibleMemorySize"
	.globl aCouldNotTakeTh
aCouldNotTakeTh:
	.asciz "could not take the draw hook out\n"
	.globl aBoneIndicesInA
aBoneIndicesInA:
	.asciz "bone indices in an unknown form"
	.globl aRedirect
aRedirect:
	.asciz "redirect"
	.globl aUnknownChunkMo
aUnknownChunkMo:
	.asciz "unknown chunk mode"
	.globl text_d3757
text_d3757:
	.asciz ". "
	.globl a016llx
a016llx:
	.asciz "%016llx"
	.globl aPidD
aPidD:
	.asciz "pid:%d"
	.globl aStrcpy_0
aStrcpy_0:
	.asciz "strcpy"
	.globl aClose_0
aClose_0:
	.asciz "close"
	.globl aLibsceagcresou
aLibsceagcresou:
	.asciz "libSceAgcResourceRegistration.sprx"
	.globl aLibscedbgSprx
aLibscedbgSprx:
	.asciz "libSceDbg.sprx"
	.globl aLibscegifparse
aLibscegifparse:
	.asciz "libSceGifParser.sprx"
	.globl aLibscejitbridg
aLibscejitbridg:
	.asciz "libSceJitBridge.sprx"
	.globl aLibscelibressl
aLibscelibressl:
	.asciz "libSceLibreSsl.sprx"
	.globl aLibscemarlinSp
aLibscemarlinSp:
	.asciz "libSceMarlin.sprx"
	.globl aLibscepngparse
aLibscepngparse:
	.asciz "libScePngParser.sprx"
	.globl aLibscewebSprx
aLibscewebSprx:
	.asciz "libSceWeb.sprx"
	.globl aLibcairoSprx
aLibcairoSprx:
	.asciz "libcairo.sprx"
	.globl aItCannotBeRead
aItCannotBeRead:
	.asciz "it cannot be read, or is not complete"
	.globl aUnwindPhase2
aUnwindPhase2:
	.asciz "unwind_phase2"
	.globl aDwCfaAdvanceLo
aDwCfaAdvanceLo:
	.asciz "DW_CFA_advance_loc1: new offset=%lu\n"
	.globl aDwCfaDefCfaReg
aDwCfaDefCfaReg:
	.asciz "DW_CFA_def_cfa_register(%lu)\n"
	.globl aMalformedUleb1
aMalformedUleb1:
	.asciz "malformed uleb128 expression"
	.globl aParsecie
aParsecie:
	.asciz "parseCIE"
	.globl aAdjustedptrCat
aAdjustedptrCat:
	.asciz "adjustedPtr && \"catching a class without an object?\""
	.globl aS_0
aS_0:
	.asciz "\"%.*s\""
	.globl aParameterpacke
aParameterpacke:
	.asciz "ParameterPackExpansion"
	.globl aCtordtorname
aCtordtorname:
	.asciz "CtorDtorName"
	.globl aSizeof
aSizeof:
	.asciz "sizeof... "
	.globl aConstCast
aConstCast:
	.asciz "const_cast"
	.globl aOperator_11
aOperator_11:
	.asciz "operator~"
	.globl aOperator_44
aOperator_44:
	.asciz "operator>>="
	.globl aShort
aShort:
	.asciz "short"
	.globl aUnsignedInt128
aUnsignedInt128:
	.asciz "unsigned __int128"
	.globl aRq_0
aRq_0:
	.asciz "rq"
	.globl aTu
aTu:
	.asciz "Tu"
	.globl aAnotherProgram
aAnotherProgram:
	.asciz "another program has taken our entry out of this game: the mods stand still until the game is opened again\n"
	.globl aDataLeonidaMod_0
aDataLeonidaMod_0:
	.asciz "/data/leonida/mods/thirdparty/%s/README.txt"
	.globl aMods
aMods:
	.asciz "mods/"
	.globl aPng
aPng:
	.asciz ".png"
	.globl aVicehookDll_0
aVicehookDll_0:
	.asciz "ViceHook.dll"
	.globl aZdd
aZdd:
	.asciz ".zdd"
	.globl aGdi
aGdi:
	.asciz "gdi"
	.globl aShcoreDll
aShcoreDll:
	.asciz "shcore.dll"
	.globl aMscoreeDll
aMscoreeDll:
	.asciz "mscoree.dll"
	.globl aUU
aUU:
	.asciz " | %u.%u\n"
	.globl aAndItHasNeverA
aAndItHasNeverA:
	.asciz ", and it has never asked whether it is covered"
	.globl aNotForTheFirst
aNotForTheFirst:
	.asciz "not for the first time: the next start is without mods"
	.globl aNoLongerUsedSK
aNoLongerUsedSK:
	.asciz "no longer used: %s, kept for a while as %s"
	.globl aThroughDataThe
aThroughDataThe:
	.asciz "through data: the game starts at 0x%llx; script slots: %s\n"
	.globl aBadDnlLen
aBadDnlLen:
	.asciz "bad DNL len"
	.globl aBadSosComponen
aBadSosComponen:
	.asciz "bad SOS component count"
	.globl aNotPossible
aNotPossible:
	.asciz "not possible"
	.globl aErrorTheInGame
aErrorTheInGame:
	.asciz "error: the in-game part is version %u and this loader is %u: %s is needed. The game is left alone\n"
	.globl aErrorThisInGam_0
aErrorThisInGam_0:
	.asciz "error: this in-game part needs its files.pak at /data/leonida/mods/thirdparty/.goodloader/files.pak: the game is left alone\n"
	.globl aCopiedOnlyInPa
aCopiedOnlyInPa:
	.asciz "copied only in part"
	.globl aCouldNotWriteI
aCouldNotWriteI:
	.asciz "could not write into the game's padding (step %d)\n"
	.globl aMemoryTheGameD
aMemoryTheGameD:
	.asciz "memory: the game does not give %llu KB for %s\n"
	.globl aRowsOfTheModsI
aRowsOfTheModsI:
	.asciz "rows of the mods in the menus: %s\n"
	.globl aAnotherProgram_0
aAnotherProgram_0:
	.asciz "another program reads the pad already: going in front of it and passing the call on\n"
	.globl aDoorDsideR
aDoorDsideR:
	.asciz "door_dside_r"
	.globl aBft
aBft:
	.asciz "bft"
	.globl aLluS
aLluS:
	.asciz "%llu\t%s\n"
	.globl aPc016llxLluSS
aPc016llxLluSS:
	.asciz "pc\t%016llx\t%llu\t%s\t%s\n"
	.globl aSystemExPrivEx
aSystemExPrivEx:
	.asciz "/system_ex/priv_ex/lib/%s"
	.globl aStrlen_0
aStrlen_0:
	.asciz "strlen"
	.globl aLibscebgsstora
aLibscebgsstora:
	.asciz "libSceBgsStorage.sprx"
	.globl aLibscecommondi
aLibscecommondi:
	.asciz "libSceCommonDialog.sprx"
	.globl aLibscesystemtt
aLibscesystemtt:
	.asciz "libSceSystemTts.sprx"
	.globl aLibunwindUnwin_1
aLibunwindUnwin_1:
	.asciz "libunwind: unwind_phase1(ex_obj=%p): calling personality function %p\n"
	.globl aLibunwindUnwin_14
aLibunwindUnwin_14:
	.asciz "libunwind: unwind_phase2(ex_obj=%p): __unw_step_stage2 failed => _URC_FATAL_PHASE1_ERROR\n"
	.globl aLibunwindUnwin_21
aLibunwindUnwin_21:
	.asciz "libunwind: unwind_phase2_forced(ex_obj=%p): personality returned _URC_INSTALL_CONTEXT\n"
	.globl aLibunwindUnwin_25
aLibunwindUnwin_25:
	.asciz "libunwind: unwind_phase2_forced(ex_obj=%p): personality returned %d, _URC_FATAL_PHASE2_ERROR\n"
	.globl aLibunwindUnwRe
aLibunwindUnwRe:
	.asciz "libunwind: __unw_resume(cursor=%p)\n"
	.globl aLibunwindPrint_1
aLibunwindPrint_1:
	.asciz "LIBUNWIND_PRINT_DWARF"
	.globl aDwCfaOffsetExt
aDwCfaOffsetExt:
	.asciz "DW_CFA_offset_extended(reg=%lu, offset=%ld)\n"
	.globl aLibunwindMalfo_13
aLibunwindMalfo_13:
	.asciz "libunwind: malformed DW_CFA_register DWARF unwind, reg2 too big\n"
	.globl aDwEhPeAlignedP
aDwEhPeAlignedP:
	.asciz "DW_EH_PE_aligned pointer encoding not supported"
	.globl aGetsavedregist
aGetsavedregist:
	.asciz "getSavedRegister"
	.globl aStdBadExceptio
aStdBadExceptio:
	.asciz "std::bad_exception"
	.globl aDecltype
aDecltype:
	.asciz "decltype"
	.globl aOperator_16
aOperator_16:
	.asciz "operator."
	.globl aOperator_30
aOperator_30:
	.asciz "operator-"
	.globl aOperatorNameDo
aOperatorNameDo:
	.asciz "operator name does not start with 'operator'"
	.globl aTt
aTt:
	.asciz "$TT"
	.globl aBasic
aBasic:
	.asciz "basic_"
	.globl aDouble
aDouble:
	.asciz "double"
	.globl aTe
aTe:
	.asciz "Te"
	.globl aThreadDetachFa
aThreadDetachFa:
	.asciz "thread::detach failed"
	.globl aS_1
aS_1:
	.asciz "%s"
	.globl aOff
aOff:
	.asciz "off"
	.globl aSSSS_0
aSSSS_0:
	.asciz "%s = %s%s%s\n"
	.globl aLib_1
aLib_1:
	.asciz "lib/"
	.globl aRpcrt4Dll
aRpcrt4Dll:
	.asciz "rpcrt4.dll"
	.globl aLoaded_3
aLoaded_3:
	.asciz "loaded"
	.globl aDrawing
aDrawing:
	.asciz "drawing"
	.globl aTheModsFolderI
aTheModsFolderI:
	.asciz "the mods' folder in the game's sandbox: %s\n"
	.globl aFolderRead
aFolderRead:
	.asciz "folder read"
	.globl aModeInitNothin
aModeInitNothin:
	.asciz "mode init: nothing is hooked\n"
	.globl aTheScriptSlots_0
aTheScriptSlots_0:
	.asciz "the script slots"
	.globl aDifferent
aDifferent:
	.asciz "different"
	.globl aSSS_1
aSSS_1:
	.asciz "%s/%s%s"
	.globl aDataLeonidaMod_15
aDataLeonidaMod_15:
	.asciz "/data/leonida/mods/thirdparty/"
	.globl aBadSizeList
aBadSizeList:
	.asciz "bad size list"
	.globl aUnsupported
aUnsupported:
	.asciz "unsupported"
	.globl aErrorTheInGame_1
aErrorTheInGame_1:
	.asciz "error: the in-game part is incomplete\n"
	.globl aWithoutThatDll
aWithoutThatDll:
	.asciz "without that DLL there is no mod: the game is left alone\n"
	.globl aMemoryNoRoomFo
aMemoryNoRoomFo:
	.asciz "memory: no room for %s\n"
	.globl aDrawHook
aDrawHook:
	.asciz "draw hook"
	.globl aModsLoaded
aModsLoaded:
	.asciz "mods loaded\n"
	.globl aBrokenLineInTh
aBrokenLineInTh:
	.asciz "broken line in the mod list"
	.globl aModelsZuFileSO
aModelsZuFileSO:
	.asciz "models: %zu file%s of the PC made fit for the PS5 in %.1f s (%.1f MB), %d left out"
	.globl aSPrivLibS
aSPrivLibS:
	.asciz "/%s/priv/lib/%s"
	.globl aLibsceagcSprx
aLibsceagcSprx:
	.asciz "libSceAgc.sprx"
	.globl aLibsceavsettin
aLibsceavsettin:
	.asciz "libSceAvSetting.sprx"
	.globl aLibscernpsappm
aLibscernpsappm:
	.asciz "libSceRnpsAppMgr.sprx"
	.globl aLibscevisionma
aLibscevisionma:
	.asciz "libSceVisionManager.sprx"
	.globl aLibunwindUnwin_6
aLibunwindUnwin_6:
	.asciz "libunwind: unwind_phase1(ex_obj=%p): __unw_get_proc_info failed => _URC_FATAL_PHASE1_ERROR\n"
	.globl aLibunwindUnwin_8
aLibunwindUnwin_8:
	.asciz "libunwind: unwind_phase2(ex_obj=%p)\n"
	.globl aLibunwindUnwin_19
aLibunwindUnwin_19:
	.asciz "libunwind: unwind_phase2_forced(ex_obj=%p): calling personality function %p\n"
	.globl aGetregister
aGetregister:
	.asciz "getRegister"
	.globl aNoX8664FloatRe
aNoX8664FloatRe:
	.asciz "no x86_64 float registers"
	.globl aDwCfaRegisterR
aDwCfaRegisterR:
	.asciz "DW_CFA_register(reg=%lu, reg2=%lu)\n"
	.globl aTmpTmp8nl3sbag_1
aTmpTmp8nl3sbag_1:
	.asciz "/tmp/tmp.8nl3SbAGCF/llvm-project-18.1.8.src/libunwind/src/DwarfParser.hpp"
	.globl aLibunwindLockU_0
aLibunwindLockU_0:
	.asciz "libunwind: _lock.unlock_shared() failed in %s\n"
	.globl aRsi
aRsi:
	.asciz "rsi"
	.globl aFdeIsReallyACi
aFdeIsReallyACi:
	.asciz "FDE is really a CIE"
	.globl aTransformedtyp
aTransformedtyp:
	.asciz "TransformedType"
	.globl aReferencekindR
aReferencekindR:
	.asciz "ReferenceKind::RValue"
	.globl aTrue
aTrue:
	.asciz "true"
	.globl aNodePrecDefaul
aNodePrecDefaul:
	.asciz "Node::Prec::Default"
	.globl aInitializerFor
aInitializerFor:
	.asciz "initializer for module "
	.globl aAnonymousNames
aAnonymousNames:
	.asciz "(anonymous namespace)"
	.globl aOperator_47
aOperator_47:
	.asciz "operator<=>"
	.globl aB1e
aB1e:
	.asciz "b1E"
	.globl aTy
aTy:
	.asciz "Ty"
	.globl aLf
aLf:
	.asciz "%Lf"
	.globl aStringViewSubs
aStringViewSubs:
	.asciz "string_view::substr"
	.globl block_d44f8
block_d44f8:
	.ascii "unspecified fu"
	.globl data_d4506
data_d4506:
	.byte 0x74, 0x75
	.globl aReErrcValue
aReErrcValue:
	.asciz "re_errc value\n"
	.globl aNewGamePidD
aNewGamePidD:
	.asciz "new game, pid %d\n"
	.globl aReadmeTxt
aReadmeTxt:
	.asciz "readme.txt"
	.globl aZft
aZft:
	.asciz ".zft"
	.globl aDxgi
aDxgi:
	.asciz "dxgi"
	.globl aMfplat
aMfplat:
	.asciz "mfplat"
	.globl aAdvapi32Dll
aAdvapi32Dll:
	.asciz "advapi32.dll"
	.globl aImagehlpDll
aImagehlpDll:
	.asciz "imagehlp.dll"
	.globl aGameExe_7
aGameExe_7:
	.asciz "game.exe"
	.globl aExitD
aExitD:
	.asciz "exit %d"
	.globl aPage0xLlxSLeft
aPage0xLlxSLeft:
	.asciz "page 0x%llx: %s, left alone (0x%016llx, level %d)\n"
	.globl aIsCode
aIsCode:
	.asciz "is code"
	.globl text_d45ab
text_d45ab:
	.byte 0xd, 0xa, 0
	.globl aPpsa38500
aPpsa38500:
	.asciz "PPSA38500"
	.globl aInPlace
aInPlace:
	.asciz "in place"
	.globl aSPfsmnt
aSPfsmnt:
	.asciz "%s/pfsmnt"
	.globl aBadDcHuff
aBadDcHuff:
	.asciz "bad DC huff"
	.globl aBelongsToAnoth
aBelongsToAnoth:
	.asciz "belongs to another build"
	.globl aItIsTooLarge
aItIsTooLarge:
	.asciz "it is too large"
	.globl aTheListOfVerti
aTheListOfVerti:
	.asciz "the list of vertices or triangles does not fit into 17 bits"
	.globl aLluN
aLluN:
	.asciz "%llu\t%n"
	.globl text_d4644
text_d4644:
	.asciz ".."
	.globl aVsnprintf_0
aVsnprintf_0:
	.asciz "vsnprintf"
	.globl aLibsceasyncsto
aLibsceasyncsto:
	.asciz "libSceAsyncStorageInternal.sprx"
	.globl aLibscedtsencSp
aLibscedtsencSp:
	.asciz "libSceDtsEnc.sprx"
	.globl aLibscelibressl_0
aLibscelibressl_0:
	.asciz "libSceLibreSsl3.sprx"
	.globl aLibsceopuscelt_0
aLibsceopuscelt_0:
	.asciz "libSceOpusCeltEnc.sprx"
	.globl aUnableToResolv_0
aUnableToResolv_0:
	.asciz "Unable to resolve '%s'\n"
	.globl aStrerror_1
aStrerror_1:
	.asciz "_Strerror"
	.globl aTerminatingDue
aTerminatingDue:
	.asciz "terminating due to %s foreign exception"
	.globl aCannotZeroOutT
aCannotZeroOutT:
	.asciz "cannot zero out thread value for __cxa_get_globals()"
	.globl aLibunwindUnwin_29
aLibunwindUnwin_29:
	.asciz "libunwind: _Unwind_DeleteException(ex_obj=%p)\n"
	.globl aLibunwindUnwin_5
aLibunwindUnwin_5:
	.asciz "libunwind: unwind_phase1(ex_obj=%p): __unw_step failed => _URC_FATAL_PHASE1_ERROR\n"
	.globl aLibunwindUnwin_2
aLibunwindUnwin_2:
	.asciz "libunwind: unwind_phase1(ex_obj=%p): _URC_CONTINUE_UNWIND\n"
	.globl aLibunwindUnwSt_0
aLibunwindUnwSt_0:
	.asciz "libunwind: __unw_step_stage2(cursor=%p)\n"
	.globl aDwCfaGnuNegati
aDwCfaGnuNegati:
	.asciz "DW_CFA_GNU_negative_offset_extended(%ld)\n"
	.globl aLibunwindLockL_0
aLibunwindLockL_0:
	.asciz "libunwind: _lock.lock_shared() failed in %s\n"
	.globl aRsp
aRsp:
	.asciz "rsp"
	.globl aDynamicexcepti
aDynamicexcepti:
	.asciz "DynamicExceptionSpec"
	.globl aModuleentity
aModuleentity:
	.asciz "ModuleEntity"
	.globl aNamewithtempla
aNamewithtempla:
	.asciz "NameWithTemplateArgs"
	.globl aSpecialsubkind_2
aSpecialsubkind_2:
	.asciz "SpecialSubKind::istream"
	.globl aNodePrecRelati
aNodePrecRelati:
	.asciz "Node::Prec::Relational"
	.globl aThreadLocalIni
aThreadLocalIni:
	.asciz "thread-local initialization routine for "
	.globl aGuardVariableF
aGuardVariableF:
	.asciz "guard variable for "
	.globl aAlignof
aAlignof:
	.asciz "alignof "
	.globl aOperator_14
aOperator_14:
	.byte 0x6f, 0x70, 0x65, 0x72, 0x61, 0x74, 0x6f, 0x72, 0x2a, 0, 0x3e, 0x3e, 0
	.globl aUnsignedChar
aUnsignedChar:
	.asciz "unsigned char"
	.globl aTp
aTp:
	.asciz "Tp"
	.globl aTypename_0
aTypename_0:
	.byte 0x3e, 0x20, 0x74, 0x79, 0x70, 0x65, 0x6e, 0x61, 0x6d, 0x65, 0x20, 0, 0x20, 0x3d, 0x20, 0, 0x20, 0x26, 0x26, 0
	.globl aOe
aOe:
	.asciz "OE"
	.globl modes
modes:
	.asciz "rb"
	.globl aS_2
aS_2:
	.asciz "%.*s"
	.globl aSMods
aSMods:
	.asciz "%s/mods"
	.globl aUrlmonDll
aUrlmonDll:
	.asciz "urlmon.dll"
	.globl aPowrprofDll
aPowrprofDll:
	.asciz "powrprof.dll"
	.globl aSLiesOneFolder
aSLiesOneFolder:
	.asciz "%s lies one folder too deep: move it and its folder out of here, up into asi or dll"
	.globl aSSS_0
aSSS_0:
	.asciz "%s: %s. %s"
	.globl aTheGameEndedTw
aTheGameEndedTw:
	.asciz "the game ended twice shortly after its start, this mod ran last"
	.globl aHandlingAnEven
aHandlingAnEven:
	.asciz "handling an event"
	.globl aSSDataLeonidaM
aSSDataLeonidaM:
	.asciz "%s/%s/data/leonida/mods/thirdparty"
	.globl aGoodloader
aGoodloader:
	.asciz "GoodLoader"
	.globl aLluLettersOfTh
aLluLettersOfTh:
	.asciz "%llu letters of the log are lost, they came too fast"
	.globl aSIsGoneInTheGa
aSIsGoneInTheGa:
	.asciz "%s is gone in the game, but could not be put away: it stays"
	.globl aInGamePartInst_0
aInGamePartInst_0:
	.asciz "in-game part installed: pid %d base 0x%llx target 0x%llx drawing %s\n"
	.globl aApp0Patch0
aApp0Patch0:
	.asciz "app0-patch0"
	.globl aStillTaken
aStillTaken:
	.asciz "still taken"
	.globl aGateLeonidaIsI
aGateLeonidaIsI:
	.asciz "gate: Leonida is in the script interpreter's table already, we go behind it\n"
	.globl aSetInTheGate
aSetInTheGate:
	.asciz "set in the gate"
	.globl aDoorPsideR
aDoorPsideR:
	.asciz "door_pside_r"
	.globl aTheListOfPiece
aTheListOfPiece:
	.asciz "the list of pieces does not start with its header"
	.globl aNoRoomForTheMe
aNoRoomForTheMe:
	.asciz "no room for the meshes"
	.globl aMalloc_0
aMalloc_0:
	.asciz "malloc"
	.globl aLibscegpucaptu
aLibscegpucaptu:
	.asciz "libSceGpuCapture.sprx"
	.globl aLibsceremotepl
aLibsceremotepl:
	.asciz "libSceRemotePlayClientIpc.sprx"
	.globl aLibscevideoout
aLibscevideoout:
	.asciz "libSceVideoOut.sprx"
	.globl aTerminateHandl_0
aTerminateHandl_0:
	.asciz "terminate_handler unexpectedly threw an exception"
	.globl aUnexpected
aUnexpected:
	.asciz "unexpected"
	.globl aLibunwindUnwSe
aLibunwindUnwSe:
	.asciz "libunwind: __unw_set_reg(cursor=%p, regNum=%d, value=0x%lx)\n"
	.globl aLibunwindUnwIt
aLibunwindUnwIt:
	.asciz "libunwind: __unw_iterate_dwarf_unwind_cache(func=%p)\n"
	.globl name
name:
	.asciz "LIBUNWIND_PRINT_APIS"
	.globl aUnsupportedX86
aUnsupportedX86:
	.asciz "unsupported x86_64 register"
	.globl aSetfloatregist
aSetfloatregist:
	.asciz "setFloatRegister"
	.globl aDwCfaUndefined
aDwCfaUndefined:
	.asciz "DW_CFA_undefined(reg=%lu)\n"
	.globl aLibunwindMalfo_7
aLibunwindMalfo_7:
	.asciz "libunwind: malformed DW_CFA_expression DWARF unwind, reg too big\n"
	.globl aDwCfaAdvanceLo_2
aDwCfaAdvanceLo_2:
	.asciz "DW_CFA_advance_loc: new offset=%lu\n"
	.globl aRdx
aRdx:
	.asciz "rdx"
	.globl aXmm5
aXmm5:
	.asciz "xmm5"
	.globl aXmm15
aXmm15:
	.asciz "xmm15"
	.globl aActionsUaSearc_1
aActionsUaSearc_1:
	.asciz "actions & _UA_SEARCH_PHASE"
	.globl aDtorname
aDtorname:
	.asciz "DtorName"
	.globl aPointertomembe_0
aPointertomembe_0:
	.asciz "PointerToMemberConversionExpr"
	.globl aIntegerliteral
aIntegerliteral:
	.asciz "IntegerLiteral"
	.globl aVtableFor
aVtableFor:
	.asciz "vtable for "
	.globl aPi
aPi:
	.asciz "pi"
	.globl aOperator_29
aOperator_29:
	.asciz "operator*="
	.globl aChar
aChar:
	.asciz "char"
	.globl aUl
aUl:
	.asciz "Ul"
	.globl aNoexcept_3
aNoexcept_3:
	.asciz " noexcept"
	.globl aThrow_0
aThrow_0:
	.asciz "throw "
	.globl aStringLiteral
aStringLiteral:
	.asciz "string literal"
	.globl aInt_1
aInt_1:
	.asciz "int"
	.globl aChar32T
aChar32T:
	.asciz "char32_t"
	.globl aDo
aDo:
	.asciz "Do"
	.globl aDw
aDw:
	.asciz "Dw"
	.globl aMutexLockFaile
aMutexLockFaile:
	.asciz "mutex lock failed"
	.globl aLog
aLog:
	.asciz ".log"
	.globl aDsoundDll
aDsoundDll:
	.asciz "dsound.dll"
	.globl aZdr
aZdr:
	.asciz ".zdr"
	.globl aModsAlsoInS
aModsAlsoInS:
	.asciz "mods: also in %s\n"
	.globl aErrorTheInGame_0
aErrorTheInGame_0:
	.asciz "error: the in-game part has an odd header\n"
	.globl aFilesPakSS
aFilesPakSS:
	.asciz "files.pak: %s (%s)\n"
	.globl aMemoryLargeDll
aMemoryLargeDll:
	.asciz "memory: large DLLs %llu KB at 0x%llx\n"
	.globl aRightsAt0xLlx0
aRightsAt0xLlx0:
	.asciz "rights at 0x%llx: 0x%x -> 0x%x\n"
	.globl aIsTooLong
aIsTooLong:
	.asciz "is too long"
	.globl aAPieceDoesNotS
aAPieceDoesNotS:
	.asciz "a piece does not start where the one before it ends"
	.globl aUnknownKernelI
aUnknownKernelI:
	.asciz "Unknown kernel I/O error"
	.globl aLibsceaudiodec
aLibsceaudiodec:
	.asciz "libSceAudiodecCpuDtsHdMa.sprx"
	.globl aLibsceipmiSprx
aLibsceipmiSprx:
	.asciz "libSceIpmi.sprx"
	.globl aLibscematSprx
aLibscematSprx:
	.asciz "libSceMat.sprx"
	.globl aLibscesystemlo_1
aLibscesystemlo_1:
	.asciz "libSceSystemLogger2Game.sprx"
	.globl aItIsCompressed
aItIsCompressed:
	.asciz "it is compressed"
	.globl aLibunwindUnwin_10
aLibunwindUnwin_10:
	.asciz "libunwind: unwind_phase2(ex_obj=%p): _URC_CONTINUE_UNWIND\n"
	.globl aLibunwindPerso
aLibunwindPerso:
	.asciz "libunwind: personality function returned unknown result %d\n"
	.globl aLibunwindMalfo_8
aLibunwindMalfo_8:
	.asciz "libunwind: malformed DW_CFA_offset_extended_sf DWARF unwind, reg too big\n"
	.globl aLibunwindMalfo_15
aLibunwindMalfo_15:
	.asciz "libunwind: malformed DW_CFA_offset DWARF unwind, reg (%lu) out of range\n"
	.globl aDwCfaOffsetReg
aDwCfaOffsetReg:
	.asciz "DW_CFA_offset(reg=%d, offset=%ld)\n"
	.globl aRbx
aRbx:
	.asciz "rbx"
	.globl aR9
aR9:
	.asciz "r9"
	.globl aXmm2
aXmm2:
	.asciz "xmm2"
	.globl aXmm3
aXmm3:
	.asciz "xmm3"
	.globl aXmm9
aXmm9:
	.asciz "xmm9"
	.globl aXmm11
aXmm11:
	.asciz "xmm11"
	.globl aRareg255Return
aRareg255Return:
	.asciz "raReg < 255 && \"return address register too large\""
	.globl aActionsUaClean
aActionsUaClean:
	.asciz "actions & _UA_CLEANUP_PHASE"
	.globl aTmpTmp8nl3sbag_5
aTmpTmp8nl3sbag_5:
	.asciz "/tmp/tmp.8nl3SbAGCF/llvm-project-18.1.8.src/libcxxabi/src/demangle/ItaniumDemangle.h"
	.globl aNodearraynode
aNodearraynode:
	.asciz "NodeArrayNode"
	.globl aVendorextqualt
aVendorextqualt:
	.asciz "VendorExtQualType"
	.globl aQualconst
aQualconst:
	.asciz "QualConst"
	.globl aReferencetype
aReferencetype:
	.asciz "ReferenceType"
	.globl aLlu
aLlu:
	.asciz "%llu"
	.globl aForwardtemplat
aForwardtemplat:
	.asciz "ForwardTemplateReference("
	.globl aNodePrecPostfi
aNodePrecPostfi:
	.asciz "Node::Prec::Postfix"
	.globl aNodePrecAndif
aNodePrecAndif:
	.asciz "Node::Prec::AndIf"
	.globl aPostfixexpr
aPostfixexpr:
	.asciz "PostfixExpr"
	.globl aDeleteexpr
aDeleteexpr:
	.asciz "DeleteExpr"
	.globl aTypeinfoFor
aTypeinfoFor:
	.asciz "typeinfo for "
	.globl aShrinktosizeCa
aShrinktosizeCa:
	.asciz "shrinkToSize() can't expand!"
	.globl aWaitingForTheG
aWaitingForTheG:
	.asciz "waiting for the game\n"
	.globl aTheModsInThisG
aTheModsInThisG:
	.asciz ": the mods in this game keep running, but nothing they save reaches the disk any more"
	.globl aUnknownGameGiv
aUnknownGameGiv:
	.asciz "unknown game: giving up\n"
	.globl a1
a1:
	.asciz "1"
	.globl aPlugins
aPlugins:
	.asciz "plugins"
	.globl aKernel32Dll_1
aKernel32Dll_1:
	.asciz "kernel32.dll"
	.globl aWsock32Dll
aWsock32Dll:
	.asciz "wsock32.dll"
	.globl aIphlpapiDll
aIphlpapiDll:
	.asciz "iphlpapi.dll"
	.globl aUnknownGameItI
aUnknownGameItI:
	.asciz "unknown game: it is left alone. Known:"
	.globl aAndItsCodeIsPr
aAndItsCodeIsPr:
	.asciz " and its code is protected"
	.globl a01002001
a01002001:
	.asciz "01.002.001"
	.globl filename
filename:
	.asciz "/data/leonida/mods/thirdparty/.goodloader/loose.txt"
	.globl aSIsNotNeededHe
aSIsNotNeededHe:
	.asciz "%s is not needed here and not used"
	.globl aBadDist
aBadDist:
	.asciz "bad dist"
	.globl aFstype
aFstype:
	.asciz "fstype"
	.globl aErrorThisInGam
aErrorThisInGam:
	.asciz "error: this in-game part cannot be moved\n"
	.globl aTheHooks
aTheHooks:
	.asciz "the hooks"
	.globl aMemoryTheSyste_0
aMemoryTheSyste_0:
	.asciz "memory: the system's pool gave 0x%llx instead of 0x%llx\n"
	.globl aHookInPlace
aHookInPlace:
	.asciz "hook in place"
	.globl aTooManyPieces
aTooManyPieces:
	.asciz "too many pieces"
	.globl aModelsZuFilesO_0
aModelsZuFilesO_0:
	.asciz "models: %zu files of the PC are ready for the PS5, %d left out"
	.globl aCouldNotBePrep
aCouldNotBePrep:
	.asciz " could not be prepared: "
	.globl a118SSS
a118SSS:
	.asciz "<118>[%s] %s: %s\n"
	.globl aSCommonExLibS
aSCommonExLibS:
	.asciz "/%s/common_ex/lib/%s"
	.globl aLibscenkwebSpr
aLibscenkwebSpr:
	.asciz "libSceNKWeb.sprx"
	.globl aLibscenkwebkit
aLibscenkwebkit:
	.asciz "libSceNKWebKit.sprx"
	.globl aLibscenetctlSp
aLibscenetctlSp:
	.asciz "libSceNetCtl.sprx"
	.globl aLibscenpsnsSpr
aLibscenpsnsSpr:
	.asciz "libSceNpSns.sprx"
	.globl aLibsceopussilk
aLibsceopussilk:
	.asciz "libSceOpusSilkEnc.sprx"
	.globl aLibsceresource
aLibsceresource:
	.asciz "libSceResourceArbitrator.sprx"
	.globl aLibscevdecshev
aLibscevdecshev:
	.asciz "libSceVdecShevc.native.sprx"
	.globl aLibunwindUnwin_31
aLibunwindUnwin_31:
	.asciz "libunwind: _Unwind_SetGR(context=%p, reg=%d, value=0x%0lx)\n"
	.globl aLibunwindUnwRe_0
aLibunwindUnwRe_0:
	.asciz "libunwind: __unw_regname(cursor=%p, regNum=%d)\n"
	.globl aDwCfaDefCfaOff
aDwCfaDefCfaOff:
	.asciz "DW_CFA_def_cfa_offset(%d)\n"
	.globl aUnknownPointer
aUnknownPointer:
	.asciz "unknown pointer encoding"
	.globl aGetsleb128
aGetsleb128:
	.asciz "getSLEB128"
	.globl aDwOpDerefSizeW
aDwOpDerefSizeW:
	.asciz "DW_OP_deref_size with bad size"
	.globl aR12
aR12:
	.asciz "r12"
	.globl aXmm0
aXmm0:
	.asciz "xmm0"
	.globl aFunctionparam
aFunctionparam:
	.asciz "FunctionParam"
	.globl aFloatliteral
aFloatliteral:
	.asciz "FloatLiteral"
	.globl aSp_0
aSp_0:
	.asciz "sp"
	.globl aOperator_25
aOperator_25:
	.asciz "operator<="
	.globl aDx
aDx:
	.asciz "Dx"
	.globl aBitint
aBitint:
	.asciz "_BitInt"
	.globl aEnum
aEnum:
	.asciz "enum"
	.globl aObjcObject
aObjcObject:
	.asciz "objc_object"
	.globl aXinput910Dll
aXinput910Dll:
	.asciz "xinput9_1_0.dll"
	.globl aSetupapiDll
aSetupapiDll:
	.asciz "setupapi.dll"
	.globl aSecur32Dll
aSecur32Dll:
	.asciz "secur32.dll"
	.globl aMainLua
aMainLua:
	.asciz "main.lua"
	.globl reject
reject:
	.asciz "/\\"
	.globl aSS_4
aSS_4:
	.asciz "%.*s%s"
	.globl aDbgInLluTickLl
aDbgInLluTickLl:
	.asciz "dbg in %llu tick %llu body %llu out %llu | frames %llu drawn %llu busy %llu\n"
	.globl aGivingUpOnThis
aGivingUpOnThis:
	.asciz "giving up on this game\n"
	.globl aTheHookPageCha
aTheHookPageCha:
	.asciz "the hook page changed during the start: nothing is hooked\n"
	.globl aStepMakingTheM
aStepMakingTheM:
	.asciz "step: making the memory executable\n"
	.globl aDataLeonidaRun_0
aDataLeonidaRun_0:
	.asciz "/data/leonida/run/install.lock"
	.globl aTwoBuffersLieO
aTwoBuffersLieO:
	.asciz "two buffers lie over each other"
	.globl block_d57e1
block_d57e1:
	.ascii " is missing the "
	.globl data_d57f1
data_d57f1:
	.ascii "file with the mo"
	.globl aDelsO6tail
aDelsO6tail:
	.asciz "dels (.o6tail). "
	.globl aCouldNotReadTh_0
aCouldNotReadTh_0:
	.asciz "Could not read the mod "
	.globl aProgname
aProgname:
	.asciz "__progname"
	.globl aLibsceabstract_2
aLibsceabstract_2:
	.asciz "libSceAbstractTwitter.sprx"
	.globl aLibscecomposit_0
aLibscecomposit_0:
	.asciz "libSceCompositeExt.sprx"
	.globl aLibscenpmanage
aLibscenpmanage:
	.asciz "libSceNpManager.sprx"
	.globl aLibscevcodecSp
aLibscevcodecSp:
	.asciz "libSceVcodec.sprx"
	.globl aDuringPhase1Pe
aDuringPhase1Pe:
	.asciz "during phase1 personality function said it would stop here, but now in phase2 it did not stop here"
	.globl aDwCfaAdvanceLo_1
aDwCfaAdvanceLo_1:
	.asciz "DW_CFA_advance_loc2: new offset=%lu\n"
	.globl a0GetcfaUnknown
a0GetcfaUnknown:
	.asciz "0 && \"getCFA(): unknown location\""
	.globl aLibunwindUnsup
aLibunwindUnsup:
	.asciz "libunwind: unsupported .eh_frame_hdr at %lx: need at least 4 bytes of data but only got %zd\n"
	.globl aFunctionrefqua_1
aFunctionrefqua_1:
	.asciz "FunctionRefQual::FrefQualLValue"
	.globl aGlobalqualifie
aGlobalqualifie:
	.asciz "GlobalQualifiedName"
	.globl aSpecialsubkind_1
aSpecialsubkind_1:
	.asciz "SpecialSubKind::string"
	.globl aConversionexpr
aConversionexpr:
	.asciz "ConversionExpr"
	.globl aBoolexpr
aBoolexpr:
	.asciz "BoolExpr"
	.globl aZ_3
aZ_3:
	.asciz "___Z"
	.globl aOperator_31
aOperator_31:
	.asciz "operator--"
	.globl block_d5a09
block_d5a09:
	.ascii "<char, std::c"
	.globl data_d5a16
data_d5a16:
	.byte 0x68, 0x61, 0x72
	.globl aTraitsChar
aTraitsChar:
	.asciz "_traits<char>"
	.globl aRe
aRe:
	.asciz "RE"
	.globl aTs
aTs:
	.asciz "Ts"
	.globl aClockGettimeCl
aClockGettimeCl:
	.asciz "clock_gettime(CLOCK_REALTIME) failed"
	.globl text_d5a52
text_d5a52:
	.asciz "] "
	.globl aSS_1
aSS_1:
	.asciz "%s%s/"
	.globl aPackages_1
aPackages_1:
	.asciz "packages"
	.globl aExe
aExe:
	.asciz ".exe"
	.globl aUcrtbase
aUcrtbase:
	.asciz "ucrtbase"
	.globl aAvrtDll
aAvrtDll:
	.asciz "avrt.dll"
	.globl aDataLeonidaMod_3
aDataLeonidaMod_3:
	.asciz "/data/leonida/mods/thirdparty/.goodloader/suspects.txt"
	.globl aTheGameGoesOnA
aTheGameGoesOnA:
	.asciz "the game goes on after that note: nobody is switched off"
	.globl aSavedToTheDisk
aSavedToTheDisk:
	.asciz "saved to the disk: %s (%u bytes)"
	.globl aWayInSTheGameS
aWayInSTheGameS:
	.asciz "way in: %s. The game starts at 0x%llx\n"
	.globl aFirstPage0x016
aFirstPage0x016:
	.asciz "\nfirst page: 0x%016llx\n"
	.globl aStepS
aStepS:
	.asciz "step: %s\n"
	.globl aHookOnTheScrip
aHookOnTheScrip:
	.asciz "hook on the scripts' turn"
	.globl aError_0
aError_0:
	.asciz "__error"
	.globl aLibkernelWebSp_0
aLibkernelWebSp_0:
	.asciz "libkernel_web.sprx"
	.globl aUnknownFormat
aUnknownFormat:
	.asciz "unknown format"
	.globl aTranslated
aTranslated:
	.asciz "translated"
	.globl aSCannotBeReadO
aSCannotBeReadO:
	.asciz "%s cannot be read, or there is no memory for it"
	.globl aDataLeonidaMod_17
aDataLeonidaMod_17:
	.asciz "/data/leonida/mods/thirdparty/.goodloader/ask.txt"
	.globl aZlibCorrupt
aZlibCorrupt:
	.asciz "zlib corrupt"
	.globl aErrnoD
aErrnoD:
	.asciz " (errno %d)"
	.globl aMemoryReady
aMemoryReady:
	.asciz "memory ready"
	.globl aMemoryTheGameS
aMemoryTheGameS:
	.asciz "memory: the game's own budget refuses %llu KB at 0x%llx (0x%llx, error %u)%s\n"
	.globl aNotPossibleNob
aNotPossibleNob:
	.asciz "not possible, nobody will know when they are chosen"
	.globl aNoGeometryFoun
aNoGeometryFoun:
	.asciz "no geometry found"
	.globl aDoorPsideF
aDoorPsideF:
	.asciz "door_pside_f"
	.globl aDr
aDr:
	.asciz "dr"
	.globl aThereIsSomethi
aThereIsSomethi:
	.asciz "there is something else between the mesh buffers"
	.globl block_d5d01
block_d5d01:
	.ascii " is missing its "
	.globl aModels
aModels:
	.asciz "models. "
	.globl aSPrivExLibS
aSPrivExLibS:
	.asciz "/%s/priv_ex/lib/%s"
	.globl aLibsceabstract
aLibsceabstract:
	.asciz "libSceAbstractLocal.sprx"
	.globl aLibscekbemulat
aLibscekbemulat:
	.asciz "libSceKbEmulate.sprx"
	.globl aLibscemetadata
aLibscemetadata:
	.asciz "libSceMetadataReaderWriter.sprx"
	.globl aLibscertcSprx
aLibscertcSprx:
	.asciz "libSceRtc.sprx"
	.globl aUnsupportedPlt_0
aUnsupportedPlt_0:
	.asciz "Unsupported plt type %x\n"
	.globl aLibunwindUnwin_30
aLibunwindUnwin_30:
	.asciz "libunwind: _Unwind_GetGR(context=%p, reg=%d) => 0x%lx\n"
	.globl aLibunwindUnwGe_2
aLibunwindUnwGe_2:
	.asciz "libunwind: __unw_get_proc_name(cursor=%p, &buf=%p, bufLen=%lu)\n"
	.globl aSetregister
aSetregister:
	.asciz "setRegister"
	.globl aDeletedVirtual
aDeletedVirtual:
	.asciz "Deleted virtual function called!"
	.globl aAbitagattr
aAbitagattr:
	.asciz "AbiTagAttr"
	.globl aEnableifattr
aEnableifattr:
	.asciz "EnableIfAttr"
	.globl aLambdaexpr
aLambdaexpr:
	.asciz "LambdaExpr"
	.globl aZ_4
aZ_4:
	.asciz "____Z"
	.globl aUll
aUll:
	.asciz "ull"
	.globl aUb
aUb:
	.asciz "Ub"
	.globl aConst_1
aConst_1:
	.asciz " const"
	.globl aDecimal32
aDecimal32:
	.asciz "decimal32"
	.globl aCxaGuardAbort_0
aCxaGuardAbort_0:
	.asciz "__cxa_guard_abort"
	.globl aStold
aStold:
	.asciz "stold"
	.globl aItClosedTheGam
aItClosedTheGam:
	.asciz "it closed the game"
	.globl aCrypt
aCrypt:
	.asciz "crypt"
	.globl aDwriteDll
aDwriteDll:
	.asciz "dwrite.dll"
	.globl aD2d1Dll
aD2d1Dll:
	.asciz "d2d1.dll"
	.globl text_d5ecd
text_d5ecd:
	.byte 0xa, 0
	.globl aItStaysOffAsLo
aItStaysOffAsLo:
	.asciz "It stays off as long as GoodLoader runs, and no longer: switches.cfg could not be written"
	.globl aSSAndIsSwitche
aSSAndIsSwitche:
	.asciz "%s %s and is switched off now.\nTo try it again, switch it on in /data/leonida/mods/thirdparty/switches.cfg"
	.globl aInItsTurn
aInItsTurn:
	.asciz "in its turn"
	.globl aErrorSIsTooLar
aErrorSIsTooLar:
	.asciz "error: %s is too large to be saved (%u bytes)"
	.globl aPadFilterS
aPadFilterS:
	.asciz "pad filter: %s\n"
	.globl aLeftOutAnother
aLeftOutAnother:
	.asciz "left out, another program has changed the slot since"
	.globl aS0xLlxS
aS0xLlxS:
	.asciz "%s: 0x%llx (%s)\n"
	.globl aItsTableDoesNo
aItsTableDoesNo:
	.asciz "its table does not fit"
	.globl aItsOffsetsDoNo
aItsOffsetsDoNo:
	.asciz "its offsets do not add up"
	.globl aModsWithTheReq
aModsWithTheReq:
	.asciz "mods: with the requests of /data/leonida/mods/thirdparty/.goodloader/ask.txt\n"
	.globl aSigaction
aSigaction:
	.asciz "sigaction"
	.globl aHooksOutOfReac
aHooksOutOfReac:
	.asciz "hooks out of reach\n"
	.globl aTheHookPageWas
aTheHookPageWas:
	.asciz "the hook page was not written correctly: nothing is hooked\n"
	.globl aItsIndexDoesNo
aItsIndexDoesNo:
	.asciz "its index does not fit"
	.globl aCouldNotMakeTh
aCouldNotMakeTh:
	.asciz "could not make the padding in the data executable\n"
	.globl aNotOneOfTheScr
aNotOneOfTheScr:
	.asciz "not one of the scripts' natives, not possible when entering through data"
	.globl aAModel
aAModel:
	.asciz "a model"
	.globl aGetpid_0
aGetpid_0:
	.asciz "getpid"
	.globl aSystemCommonLi
aSystemCommonLi:
	.asciz "/system/common/lib/%s"
	.globl aLibsceloginmgr
aLibsceloginmgr:
	.asciz "libSceLoginMgrServer.sprx"
	.globl aLibscerazorcpu
aLibscerazorcpu:
	.asciz "libSceRazorCpu_debug.sprx"
	.globl aLibscesulphadr
aLibscesulphadr:
	.asciz "libSceSulphaDrv.sprx"
	.globl aLibunwindUnwin_3
aLibunwindUnwin_3:
	.asciz "libunwind: unwind_phase1(ex_obj=%p): __unw_step() reached bottom => _URC_END_OF_STACK\n"
	.globl aLibunwindUnwin_4
aLibunwindUnwin_4:
	.asciz "libunwind: unwind_phase1(ex_obj=%p): _URC_HANDLER_FOUND\n"
	.globl aLibunwindUnwin_24
aLibunwindUnwin_24:
	.asciz "libunwind: unwind_phase2_forced(ex_obj=%p): stopped by stop function\n"
	.globl aLibunwindMalfo_5
aLibunwindMalfo_5:
	.asciz "libunwind: malformed DW_CFA_restore_extended DWARF unwind, reg too big\n"
	.globl aDwEhPeTextrelP
aDwEhPeTextrelP:
	.asciz "DW_EH_PE_textrel pointer encoding not supported"
	.globl aDwarfOpcodeNot
aDwarfOpcodeNot:
	.asciz "DWARF opcode not implemented"
	.globl aR8
aR8:
	.asciz "r8"
	.globl aUnknownManglin
aUnknownManglin:
	.asciz "unknown mangling node kind"
	.globl text_d6387
text_d6387:
	.asciz " | "
	.globl aThreadLocalWra
aThreadLocalWra:
	.asciz "thread-local wrapper routine for "
	.globl aGlobalN
aGlobalN:
	.asciz "_GLOBAL__N"
	.globl aOperator_9
aOperator_9:
	.asciz "operator()"
	.globl aNew_0
aNew_0:
	.asciz "new"
	.globl aConditionVaria_2
aConditionVaria_2:
	.asciz "condition_variable timed_wait failed"
	.globl block_d63ec
block_d63ec:
	.ascii "The state of t"
	.globl data_d63fa
data_d63fa:
	.ascii "he promise has alr"
	.globl aEadyBeenSet
aEadyBeenSet:
	.asciz "eady been set."
	.globl aDataLeonidaMod_1
aDataLeonidaMod_1:
	.asciz "/data/leonida/mods/thirdparty/.goodloader/converted"
	.globl aGoodloader_4
aGoodloader_4:
	.asciz "GoodLoader: "
	.globl aS1
aS1:
	.asciz "%s.1"
	.globl aModsOnlyTheFir
aModsOnlyTheFir:
	.asciz "mods: only the first %d entries of asi and dll have a place, without the files that go with one: %s and all that follow are left out\n"
	.globl aO6tailPart
aO6tailPart:
	.asciz ".o6tail.part"
	.globl aHidDll
aHidDll:
	.asciz "hid.dll"
	.globl aCfgmgr32Dll
aCfgmgr32Dll:
	.asciz "cfgmgr32.dll"
	.globl aTheGameEndedUS
aTheGameEndedUS:
	.asciz "the game ended %u s after the mods were started: %s, last drawing %u ms before%s, %s"
	.globl aIfTheGameEndsL
aIfTheGameEndsL:
	.asciz "if the game ends like that once more, it is started without mods"
	.globl aNoMemory
aNoMemory:
	.asciz "no memory"
	.globl aD
aD:
	.asciz "%d"
	.globl aDataLeonidaMod_11
aDataLeonidaMod_11:
	.asciz "/data/leonida/mods/thirdparty/.goodloader/saves/old/%s"
	.globl aMemoryAt0xLlxF
aMemoryAt0xLlxF:
	.asciz "memory at 0x%llx for %zu bytes (%llu in all)\n"
	.globl aScekernelmprot
aScekernelmprot:
	.asciz "sceKernelMprotect"
	.globl aNotAPackageOfT
aNotAPackageOfT:
	.asciz "not a package of this version"
	.globl aMemoryHooksAnd
aMemoryHooksAnd:
	.asciz "memory: hooks and PC image come from %s\n"
	.globl aCouldNotHandTh
aCouldNotHandTh:
	.asciz "could not hand the data over\n"
	.globl aOddPadSlot0xLl
aOddPadSlot0xLl:
	.asciz "odd pad slot (0x%llx): the buttons are not filtered\n"
	.globl aTheQuestionWhe_0
aTheQuestionWhe_0:
	.asciz "the question whether the game is covered: not heard, the slot cannot be written\n"
	.globl aDiskCannotDeli
aDiskCannotDeli:
	.asciz "disk: cannot deliver %s"
	.globl aSSSSSS
aSSSSSS:
	.asciz "%s%s%s%s%s%s"
	.globl aATriangleUsesA
aATriangleUsesA:
	.asciz "a triangle uses a vertex of another piece"
	.globl aThePiecesDoNot
aThePiecesDoNot:
	.asciz "the pieces do not add up to what the header says"
	.globl aAO6tailCouldNo
aAO6tailCouldNo:
	.asciz "a .o6tail could not be read"
	.globl aUnsupportedPlt
aUnsupportedPlt:
	.asciz "Unsupported plt relocation type %x\n"
	.globl aLibscecameraSp
aLibscecameraSp:
	.asciz "libSceCamera.sprx"
	.globl aLibscedatatran
aLibscedatatran:
	.asciz "libSceDataTransfer.sprx"
	.globl aLibscemediafra
aLibscemediafra:
	.asciz "libSceMediaFrameworkInterface.sprx"
	.globl aLibunwindUnwin_7
aLibunwindUnwin_7:
	.asciz "libunwind: unwind_phase1(ex_obj=%p): _URC_FATAL_PHASE1_ERROR\n"
	.globl aLibunwindUnwGe_1
aLibunwindUnwGe_1:
	.asciz "libunwind: __unw_get_proc_info(cursor=%p, &info=%p)\n"
	.globl aLibunwindMalfo
aLibunwindMalfo:
	.asciz "libunwind: malformed DW_CFA_val_expression DWARF unwind, reg too big\n"
	.globl aActionsUaSearc
aActionsUaSearc:
	.asciz "actions & (_UA_SEARCH_PHASE | _UA_HANDLER_FRAME | _UA_FORCE_UNWIND)"
	.globl aSpecialname
aSpecialname:
	.asciz "SpecialName"
	.globl aLocalname
aLocalname:
	.asciz "LocalName"
	.globl aNoexcept
aNoexcept:
	.asciz "noexcept "
	.globl aOperatorDelete_0
aOperatorDelete_0:
	.asciz "operator delete"
	.globl aTt_0
aTt_0:
	.byte 0x54, 0x74, 0, 0x20, 0x2e, 0x2e, 0x2e, 0x20, 0
	.globl aAtOffset
aAtOffset:
	.asciz " at offset "
	.globl aSr
aSr:
	.asciz "sr"
	.globl aAllocator
aAllocator:
	.asciz "allocator"
	.globl aUnsignedInt
aUnsignedInt:
	.asciz "unsigned int"
	.globl aDo_0
aDo_0:
	.asciz "DO"
	.globl aUnknownErrorD
aUnknownErrorD:
	.asciz "Unknown error %d"
	.globl aCxaGuardAcquir_0
aCxaGuardAcquir_0:
	.asciz "__cxa_guard_acquire"
	.globl aNo
aNo:
	.asciz "no"
	.globl aPackages_0
aPackages_0:
	.asciz "packages/"
	.globl aRar
aRar:
	.asciz ".rar"
	.globl aSMainLua
aSMainLua:
	.asciz "%s/main.lua"
	.globl aExtMs
aExtMs:
	.asciz "ext-ms-"
	.globl aWtsapi32Dll
aWtsapi32Dll:
	.asciz "wtsapi32.dll"
	.globl aNobody
aNobody:
	.asciz "/nobody"
	.globl aNullfs
aNullfs:
	.asciz "nullfs"
	.globl aEverythingRead
aEverythingRead:
	.asciz "everything ready to ask for memory"
	.globl aLibkernelSysSp
aLibkernelSysSp:
	.asciz "libkernel_sys.sprx"
	.globl aThereAreNewMod
aThereAreNewMod:
	.asciz "there are new models to prepare. Close the game and wait for the notice."
	.globl aApp0_0
aApp0_0:
	.asciz "app0"
	.globl aSCannotBeReadL
aSCannotBeReadL:
	.asciz "%s cannot be read: left out"
	.globl aSCannotBeUsedO
aSCannotBeUsedO:
	.asciz "%s: cannot be used on the PS5"
	.globl aTheBorrowedCal
aTheBorrowedCal:
	.asciz "the borrowed call's code stays in the game (0x%llx, state %llu)\n"
	.globl aTheGameClosedD
aTheGameClosedD:
	.asciz "the game closed during the start\n"
	.globl aSwitchedOffAft
aSwitchedOffAft:
	.asciz "\nSwitched off after a crash: "
	.globl aLooseModels
aLooseModels:
	.asciz "Loose models"
	.globl aR
aR:
	.asciz "r"
	.globl aLseek_0
aLseek_0:
	.asciz "lseek"
	.globl aLibsceagcdrive
aLibsceagcdrive:
	.asciz "libSceAgcDriver.sprx"
	.globl aLibscebgftSprx
aLibscebgftSprx:
	.asciz "libSceBgft.sprx"
	.globl aLibscengs2Sprx
aLibscengs2Sprx:
	.asciz "libSceNgs2.sprx"
	.globl aLibsceopusdecS
aLibsceopusdecS:
	.asciz "libSceOpusDec.sprx"
	.globl aLibscevdeccore
aLibscevdeccore:
	.asciz "libSceVdecCore.native.sprx"
	.globl aLargerThan256M
aLargerThan256M:
	.asciz "larger than 256 MB"
	.globl aVector
aVector:
	.asciz "vector"
	.globl aDwCfaSameValue
aDwCfaSameValue:
	.asciz "DW_CFA_same_value(reg=%lu)\n"
	.globl aDwCfaDefCfaReg_0
aDwCfaDefCfaReg_0:
	.asciz "DW_CFA_def_cfa(reg=%lu, offset=%lu)\n"
	.globl aRip
aRip:
	.asciz "rip"
	.globl aRax
aRax:
	.asciz "rax"
	.globl aR14
aR14:
	.asciz "r14"
	.globl aUnknownRegiste
aUnknownRegiste:
	.asciz "unknown register"
	.globl aRemoveallin
aRemoveallin:
	.asciz "removeAllIn"
	.globl aAf
aAf:
	.asciz "%af"
	.globl aNull
aNull:
	.asciz "<null>"
	.globl aArraytype
aArraytype:
	.asciz "ArrayType"
	.globl aNoexceptspec
aNoexceptspec:
	.asciz "NoexceptSpec"
	.globl aTemplateparamk_0
aTemplateparamk_0:
	.asciz "TemplateParamKind::NonType"
	.globl aNontypetemplat
aNontypetemplat:
	.asciz "NonTypeTemplateParamDecl"
	.globl aStd
aStd:
	.asciz "std"
	.globl aBlockLiteral
aBlockLiteral:
	.asciz "'block-literal'"
	.globl aOn
aOn:
	.asciz "on"
	.globl aBasicIostream
aBasicIostream:
	.asciz "basic_iostream"
	.globl aAsi
aAsi:
	.asciz ".asi"
	.globl a0
a0:
	.asciz "0"
	.globl aVcruntime
aVcruntime:
	.asciz "vcruntime"
	.globl aShlwapiDll
aShlwapiDll:
	.asciz "shlwapi.dll"
	.globl aCombaseDll
aCombaseDll:
	.asciz "combase.dll"
	.globl aPackages
aPackages:
	.asciz "/packages/"
	.globl aEndedTheGameBy
aEndedTheGameBy:
	.asciz "ended the game by itself"
	.globl aInASoundCallba
aInASoundCallba:
	.asciz "in a sound callback"
	.globl aLu
aLu:
	.asciz "#%lu "
	.globl aFreePlaceNearb
aFreePlaceNearb:
	.asciz "free place nearby: 0x%llx\n"
	.globl aAsOnPc
aAsOnPc:
	.asciz "as on PC"
	.globl aXXXLlxLlxS
aXXXLlxLlxS:
	.asciz "%x %x %x %llx %llx %s\n"
	.globl aLogs
aLogs:
	.asciz "logs+"
	.globl aCouldNotGiveTh_1
aCouldNotGiveTh_1:
	.asciz "could not give the game its import slot back\n"
	.globl aLibscesystemse
aLibscesystemse:
	.asciz "libSceSystemService.sprx"
	.globl aTheModelsWillN
aTheModelsWillN:
	.asciz "the models will not show up: the game cannot see their files. Check /data/leonida/logs/goodloader.log"
	.globl aWatchD0xLlxDoe
aWatchD0xLlxDoe:
	.asciz "watch %d: 0x%llx does not start as expected\n"
	.globl aBonnet
aBonnet:
	.asciz "bonnet"
	.globl aUnableToInitia_0
aUnableToInitia_0:
	.asciz "Unable to initialize rtld"
	.globl aLibsceaudiodec_1
aLibsceaudiodec_1:
	.asciz "libSceAudiodecCpuTrhd.sprx"
	.globl aLibscedipswSpr
aLibscedipswSpr:
	.asciz "libSceDipsw.sprx"
	.globl aLibscehttpcach
aLibscehttpcach:
	.asciz "libSceHttpCache.sprx"
	.globl aLibscejpegpars
aLibscejpegpars:
	.asciz "libSceJpegParser.sprx"
	.globl aTerminatingDue_0
aTerminatingDue_0:
	.asciz "terminating due to %s exception of type %s: %s"
	.globl aTmpTmp8nl3sbag_2
aTmpTmp8nl3sbag_2:
	.asciz "/tmp/tmp.8nl3SbAGCF/llvm-project-18.1.8.src/libunwind/src/DwarfInstructions.hpp"
	.globl aDwCfaExpressio
aDwCfaExpressio:
	.asciz "DW_CFA_expression(reg=%lu, expression=0x%lx, length=%lu)\n"
	.globl aDwEhPeDatarelI
aDwEhPeDatarelI:
	.asciz "DW_EH_PE_datarel is invalid with a datarelBase of 0"
	.globl aUnknownDwarfEn
aUnknownDwarfEn:
	.asciz "Unknown DWARF encoding for search table."
	.globl aLal
aLal:
	.asciz "%LaL"
	.globl aTemplateparamp
aTemplateparamp:
	.asciz "TemplateParamPackDecl"
	.globl aStructuredbind
aStructuredbind:
	.asciz "StructuredBindingName"
	.globl aNodePrecAnd
aNodePrecAnd:
	.asciz "Node::Prec::And"
	.globl aInvocationFunc
aInvocationFunc:
	.asciz "invocation function for block in "
	.globl aCovariantRetur
aCovariantRetur:
	.asciz "covariant return thunk to "
	.globl aTr
aTr:
	.asciz "tr"
	.globl aOperator_45
aOperator_45:
	.asciz "operator%"
	.globl aSignedChar
aSignedChar:
	.byte 0x73, 0x69, 0x67, 0x6e, 0x65, 0x64, 0x20, 0x63, 0x68, 0x61, 0x72, 0, 0x7b, 0x2e, 0x2e, 0x2e, 0x7d, 0
	.globl aSt
aSt:
	.asciz "St"
	.globl aLongLong
aLongLong:
	.asciz "long long"
	.globl aDecimal64
aDecimal64:
	.asciz "decimal64"
	.globl aHalf
aHalf:
	.byte 0x68, 0x61, 0x6c, 0x66, 0, 0x3a, 0x3a, 0x2a, 0
	.globl aOutOfRange
aOutOfRange:
	.asciz ": out of range"
	.globl block_d7074
block_d7074:
	.ascii "/data/leonida/mo"
	.globl data_d7084
data_d7084:
	.ascii "ds/thirdparty/.g"
	.globl aOodloaderSaves
aOodloaderSaves:
	.asciz "oodloader/saves"
	.globl aDll_2
aDll_2:
	.byte 0x64, 0x6c, 0x6c, 0, 0xef, 0xbb, 0xbf, 0
	.globl aSNew
aSNew:
	.asciz "%s.new"
	.globl aMissingSNeeded
aMissingSNeeded:
	.asciz "\nMissing: %s, needed by %s"
	.globl aZip
aZip:
	.asciz ".zip"
	.globl aMods_0
aMods_0:
	.asciz "mods"
	.globl aMainLua_0
aMainLua_0:
	.asciz "/main.lua"
	.globl aInAThreadOfIts
aInAThreadOfIts:
	.asciz "in a thread of its own"
	.globl aHandlingAKey
aHandlingAKey:
	.asciz "handling a key"
	.globl aPage0xLlxSPhys
aPage0xLlxSPhys:
	.asciz "page 0x%llx: %s (physical 0x%llx)\n"
	.globl aPageOfTheGameS
aPageOfTheGameS:
	.asciz "page of the game's code: 0x%016llx level %d\n"
	.globl aSTheGameCannot
aSTheGameCannot:
	.asciz "%s: the game cannot read it from there"
	.globl aErrorTheAddres
aErrorTheAddres:
	.asciz "error: the address list of the in-game part is broken\n"
	.globl aCouldNotStartT
aCouldNotStartT:
	.asciz "could not start the mods\n"
	.globl aPt
aPt:
	.asciz "pt"
	.globl aAVertexBelongs
aAVertexBelongs:
	.asciz "a vertex belongs to a bone that does not exist"
	.globl aAChunkHasTheWr
aAChunkHasTheWr:
	.asciz "a chunk has the wrong size"
	.globl aModelsS
aModelsS:
	.asciz "models: %s"
	.globl aPreparingModsD
aPreparingModsD:
	.asciz "Preparing mods. Do not open the game yet."
	.globl aUnableToResolv
aUnableToResolv:
	.asciz "Unable to resolve the symbol '__isthreaded'"
	.globl aStrcmp_0
aStrcmp_0:
	.asciz "strcmp"
	.globl aLibsceaudiosys
aLibsceaudiosys:
	.asciz "libSceAudioSystem.sprx"
	.globl aLibsceembedded_0
aLibsceembedded_0:
	.asciz "libSceEmbeddedTtsCoreG3.sprx"
	.globl aLibscesystemlo
aLibscesystemlo:
	.asciz "libSceSystemLogger2.sprx"
	.globl aBasicString
aBasicString:
	.asciz "basic_string"
	.globl aLibunwindUnwin_20
aLibunwindUnwin_20:
	.asciz "libunwind: unwind_phase2_forced(ex_obj=%p): personality returned _URC_CONTINUE_UNWIND\n"
	.globl aLibunwindMalfo_11
aLibunwindMalfo_11:
	.asciz "libunwind: malformed DW_CFA_GNU_negative_offset_extended DWARF unwind, reg too big\n"
	.globl aR13
aR13:
	.asciz "r13"
	.globl aObjcprotoname
aObjcprotoname:
	.asciz "ObjCProtoName"
	.globl aSpecialsubkind
aSpecialsubkind:
	.asciz "SpecialSubKind::allocator"
	.globl aThrowexpr
aThrowexpr:
	.asciz "ThrowExpr"
	.globl aBracedrangeexp
aBracedrangeexp:
	.asciz "BracedRangeExpr"
	.globl aTemplateParame
aTemplateParame:
	.asciz "template parameter object for "
	.globl block_d73ef
block_d73ef:
	.ascii "construction vta"
	.globl aBleFor
aBleFor:
	.asciz "ble for "
	.globl aIl
aIl:
	.asciz "il"
	.globl aMc
aMc:
	.asciz "mc"
	.globl aNx
aNx:
	.asciz "nx"
	.globl aOperator_13
aOperator_13:
	.asciz "operator/="
	.globl aOperator_33
aOperator_33:
	.asciz "operator!"
	.globl aOperator_39
aOperator_39:
	.asciz "operator->*"
	.globl aFpt
aFpt:
	.asciz "fpT"
	.globl block_d7436
block_d7436:
	.ascii ", std::allocator"
	.globl aChar_2
aChar_2:
	.asciz "<char>"
	.globl aBadWeakPtr
aBadWeakPtr:
	.asciz "bad_weak_ptr"
	.globl text_d745a
text_d745a:
	.asciz "=|/\\"
	.globl aSSS
aSSS:
	.asciz "%s%s%s"
	.globl aSIsLeftOutItsN
aSIsLeftOutItsN:
	.asciz "%s is left out: its name is too long"
	.globl aSuspectedTheGa
aSuspectedTheGa:
	.asciz "suspected: the game ended %u s after the mods were started, and this mod ran last"
	.globl aStarting_1
aStarting_1:
	.asciz "starting"
	.globl aTakenAway
aTakenAway:
	.asciz "taken away"
	.globl aDataLeonidaMod_9
aDataLeonidaMod_9:
	.asciz "/data/leonida/mods/thirdparty"
	.globl aThisConsolePro
aThisConsolePro:
	.asciz "this console protects the game code. It will open without mods."
	.globl aTheScriptSlots
aTheScriptSlots:
	.asciz "the script slots do not hold what is expected: the game is still opening, or another program is in them\n"
	.globl a0x09llx0x09llx
a0x09llx0x09llx:
	.asciz "  0x%09llx-0x%09llx %d\n"
	.globl aPaddingCode0xL
aPaddingCode0xL:
	.asciz "padding: code 0x%llx data 0x%llx\n"
	.globl aBadHuffmanCode
aBadHuffmanCode:
	.asciz "bad huffman code"
	.globl aBadDnlHeight
aBadDnlHeight:
	.asciz "bad DNL height"
	.globl aSDataLeonidaMo
aSDataLeonidaMo:
	.asciz "%s/data/leonida/mods/thirdparty"
	.globl aErrorSLldBytes
aErrorSLldBytes:
	.asciz "error: %s (%lld bytes) does not fit or cannot be read: the mod starts without it, and it stays as it is"
	.globl aWhileTheGameLo
aWhileTheGameLo:
	.asciz "while the game loads"
	.globl aBdd
aBdd:
	.asciz "bdd"
	.globl aScekerneldlsym
aScekerneldlsym:
	.asciz "sceKernelDlsym"
	.globl aStrcat
aStrcat:
	.asciz "strcat"
	.globl aLibscejemspace
aLibscejemspace:
	.asciz "libSceJemspace.sprx"
	.globl aLibscejscSprx
aLibscejscSprx:
	.asciz "libSceJsc.sprx"
	.globl aLibscenptcsSpr
aLibscenptcsSpr:
	.asciz "libSceNpTcs.sprx"
	.globl aItDoesNotSayIt
aItDoesNotSayIt:
	.asciz "it does not say its name"
	.globl aAFileCouldNotB
aAFileCouldNotB:
	.asciz "a file could not be created"
	.globl aStdLibcppTlsSe
aStdLibcppTlsSe:
	.asciz "std::__libcpp_tls_set failure in __cxa_get_globals()"
	.globl aLibunwindUnwIs
aLibunwindUnwIs:
	.asciz "libunwind: __unw_is_fpreg(cursor=%p, regNum=%d)\n"
	.globl aDwCfaRestoreEx
aDwCfaRestoreEx:
	.asciz "DW_CFA_restore_extended(reg=%lu)\n"
	.globl aLibunwindMalfo_9
aLibunwindMalfo_9:
	.asciz "libunwind: malformed DW_CFA_register DWARF unwind, reg too big\n"
	.globl aLibunwindMalfo_3
aLibunwindMalfo_3:
	.asciz "libunwind: malformed DW_CFA_def_cfa_register DWARF unwind, reg too big\n"
	.globl aGetcfa
aGetcfa:
	.asciz "getCFA"
	.globl aRdi
aRdi:
	.asciz "rdi"
	.globl aXmm10
aXmm10:
	.asciz "xmm10"
	.globl aDotsuffix
aDotsuffix:
	.asciz "DotSuffix"
	.globl aEnclosingexpr
aEnclosingexpr:
	.asciz "EnclosingExpr"
	.globl aBracedexpr
aBracedexpr:
	.asciz "BracedExpr"
	.globl aTl
aTl:
	.asciz "tl"
	.globl aThrow
aThrow:
	.asciz "throw"
	.globl aTw
aTw:
	.asciz "tw"
	.globl aUuidof
aUuidof:
	.asciz "__uuidof"
	.globl aOperator_12
aOperator_12:
	.asciz "operator"
	.globl aOperator_17
aOperator_17:
	.asciz "operator/"
	.globl aOperator_42
aOperator_42:
	.asciz "operator?"
	.globl aNullptr
aNullptr:
	.asciz "nullptr"
	.globl aTypename_1
aTypename_1:
	.asciz " typename "
	.globl aSrn
aSrn:
	.asciz "srN"
	.globl aOperator_48
aOperator_48:
	.asciz "operator\"\" "
	.globl aFloat
aFloat:
	.asciz "float"
	.globl aTmpTmp8nl3sbag_6
aTmpTmp8nl3sbag_6:
	.asciz "/tmp/tmp.8nl3SbAGCF/llvm-project-18.1.8.src/libcxxabi/src/demangle/Utility.h"
	.globl aSwitchesSSSays
aSwitchesSSSays:
	.asciz "switches: \"%s = %s\" says neither on, off nor crashed: that mod is on"
	.globl aModsSHasToBeUn
aModsSHasToBeUn:
	.asciz "mods: %s has to be unpacked first\n"
	.globl aXinput
aXinput:
	.asciz "xinput"
	.globl aMfreadwrite
aMfreadwrite:
	.asciz "mfreadwrite"
	.globl aDbghelpDll
aDbghelpDll:
	.asciz "dbghelp.dll"
	.globl aPropsysDll
aPropsysDll:
	.asciz "propsys.dll"
	.globl aWintrustDll
aWintrustDll:
	.asciz "wintrust.dll"
	.globl aNoModIsNamed
aNoModIsNamed:
	.asciz "no mod is named"
	.globl aSUUOfIt
aSUUOfIt:
	.asciz "; %s %u.%u of it"
	.globl aLibkernelSprx
aLibkernelSprx:
	.asciz "libkernel.sprx"
	.globl aPpzz
aPpzz:
	.asciz "pPzZ"
	.globl aUnexpectedEnd
aUnexpectedEnd:
	.asciz "unexpected end"
	.globl aInPlaceReadOnl
aInPlaceReadOnl:
	.asciz "in place, read only"
	.globl aANewInGamePart
aANewInGamePart:
	.asciz "a new in-game part"
	.globl aCouldNotPrepar
aCouldNotPrepar:
	.asciz "could not prepare the gate\n"
	.globl aMemoryTheSyste
aMemoryTheSyste:
	.asciz "memory: the system's pool refuses %llu KB (0x%x)\n"
	.globl aTheInGamePartI
aTheInGamePartI:
	.asciz "the in-game part is in, %llu ms after the game was opened: loose files are put in place from now on\n"
	.globl aCouldNotGiveTh_0
aCouldNotGiveTh_0:
	.asciz "could not give the pad slot back\n"
	.globl aInstallLockNoF
aInstallLockNoF:
	.asciz "install lock: no file (%s), going on without it\n"
	.globl aNoModsInDataLe
aNoModsInDataLe:
	.asciz "no mods in /data/leonida/mods/thirdparty/asi or /dll"
	.globl aNextPrimeOverf
aNextPrimeOverf:
	.asciz "__next_prime overflow"
	.globl aEnviron
aEnviron:
	.asciz "environ"
	.globl aSystemPrivLibS
aSystemPrivLibS:
	.asciz "/system/priv/lib/%s"
	.globl aSUnableToResol
aSUnableToResol:
	.asciz "%s: unable to resolve '%s'\n"
	.globl aScekernelloads
aScekernelloads:
	.asciz "sceKernelLoadStartModule"
	.globl aLibsceabstract_0
aLibsceabstract_0:
	.asciz "libSceAbstractStorage.sprx"
	.globl aLibsceavcap2Sp
aLibsceavcap2Sp:
	.asciz "libSceAvcap2.sprx"
	.globl aLibscehttpSprx
aLibscehttpSprx:
	.asciz "libSceHttp.sprx"
	.globl aLibscejxrSprx
aLibscejxrSprx:
	.asciz "libSceJxr.sprx"
	.globl aLibsceteeclien
aLibsceteeclien:
	.asciz "libSceTEEClient.sprx"
	.globl aItIsMadeForAno
aItIsMadeForAno:
	.asciz "it is made for another version of the game"
	.globl aAFileCouldNotB_0
aAFileCouldNotB_0:
	.asciz "a file could not be written"
	.globl aUnwindResume_0
aUnwindResume_0:
	.asciz "_Unwind_Resume"
	.globl aLibunwindUnwin_17
aLibunwindUnwin_17:
	.asciz "libunwind: unwind_phase2_forced(ex_obj=%p): start_ip=0x%lx, func=%s, lsda=0x%lx, personality=0x%lx\n"
	.globl aLibunwindUnwin_18
aLibunwindUnwin_18:
	.asciz "libunwind: unwind_phase2_forced(ex_obj=%p): stop function returned %d\n"
	.globl aLibunwindUnwin_22
aLibunwindUnwin_22:
	.asciz "libunwind: unwind_phase2_forced(ex_obj=%p): calling stop function with _UA_END_OF_STACK\n"
	.globl aLibunwindMalfo_6
aLibunwindMalfo_6:
	.asciz "libunwind: malformed DW_CFA_undefined DWARF unwind, reg too big\n"
	.globl aDwCfaValOffset_0
aDwCfaValOffset_0:
	.asciz "DW_CFA_val_offset_sf(reg=%lu, offset=%ld\n"
	.globl aUnknownCfaOpco
aUnknownCfaOpco:
	.asciz "unknown CFA opcode 0x%02X\n"
	.globl aR10
aR10:
	.asciz "r10"
	.globl aCieIdIsNotZero
aCieIdIsNotZero:
	.asciz "CIE ID is not zero"
	.globl aAssertionFaile
aAssertionFaile:
	.asciz "Assertion failed: (%s), file %s, line %d.\n"
	.globl aConversionoper
aConversionoper:
	.asciz "ConversionOperatorType"
	.globl aElaboratedtype
aElaboratedtype:
	.asciz "ElaboratedTypeSpefType"
	.globl aTemplateparamk
aTemplateparamk:
	.asciz "TemplateParamKind::Type"
	.globl aNodePrecXor
aNodePrecXor:
	.asciz "Node::Prec::Xor"
	.globl aCallexpr
aCallexpr:
	.asciz "CallExpr"
	.globl aZ_5
aZ_5:
	.asciz "__Z"
	.globl aOperator_24
aOperator_24:
	.asciz "operator<<="
	.globl aOperator_43
aOperator_43:
	.asciz "operator%="
	.globl aLambda
aLambda:
	.asciz "'lambda"
	.globl aFl
aFl:
	.asciz "fL"
	.globl aOperator_49
aOperator_49:
	.asciz "operator "
	.globl aBasicOstream
aBasicOstream:
	.asciz "basic_ostream"
	.globl aVolatile_1
aVolatile_1:
	.asciz " volatile"
	.globl aAuto
aAuto:
	.asciz " auto"
	.globl aSystem
aSystem:
	.asciz "system"
	.globl aStoul
aStoul:
	.asciz "stoul"
	.globl aNotNeededGoodl
aNotNeededGoodl:
	.asciz "not needed: GoodLoader does the work of %s itself"
	.globl aDxgiDll
aDxgiDll:
	.asciz "dxgi.dll"
	.globl aPlugins_0
aPlugins_0:
	.asciz "plugins/"
	.globl aConcrt
aConcrt:
	.asciz "concrt"
	.globl aStartsWithTheG
aStartsWithTheG:
	.asciz "starts with the game"
	.globl aCannotBeReadFr
aCannotBeReadFr:
	.asciz "cannot be read from the game"
	.globl aTheGameStartsA
aTheGameStartsA:
	.asciz "the game starts at 0x%llx%s\n"
	.globl aPpsa01547
aPpsa01547:
	.asciz "PPSA01547"
	.globl aThisVersionOfT
aThisVersionOfT:
	.asciz "this version of the game is not supported. It will open without mods."
	.globl aSIsNotA64BitWi_0
aSIsNotA64BitWi_0:
	.asciz "%s is not a 64-bit Windows mod, or not copied completely"
	.globl aOutofmem
aOutofmem:
	.asciz "outofmem"
	.globl aErrorThereIsNo
aErrorThereIsNo:
	.asciz "error: there is no in-game part for %s: the game is left alone\n"
	.globl aFilesReady
aFilesReady:
	.asciz "files ready"
	.globl aSigaltstack
aSigaltstack:
	.asciz "sigaltstack"
	.globl aMemoryTheListO
aMemoryTheListO:
	.asciz "memory: the list of PC pieces is not valid\n"
	.globl aThePcImage
aThePcImage:
	.asciz "the PC image"
	.globl aTheBorrowedCal_0
aTheBorrowedCal_0:
	.asciz "the borrowed call does not come back\n"
	.globl aThePadSlot
aThePadSlot:
	.asciz "the pad slot"
	.globl aAFileThatDoesN
aAFileThatDoesN:
	.asciz "a file that does not exist"
	.globl aNoModToStartSe
aNoModToStartSe:
	.asciz "no mod to start, see state.txt"
	.globl aTheBodyDoesNot
aTheBodyDoesNot:
	.asciz "the body does not have the size its sections say"
	.globl aSeveralBonesPe
aSeveralBonesPe:
	.asciz "several bones per vertex and no weights"
	.globl aW
aW:
	.asciz "w"
	.globl aLdLibraryPath
aLdLibraryPath:
	.asciz "LD_LIBRARY_PATH"
	.globl aLibscejxrparse
aLibscejxrparse:
	.asciz "libSceJxrParser.sprx"
	.globl aLibscepadSprx
aLibscepadSprx:
	.asciz "libScePad.sprx"
	.globl aLibscesystemlo_2
aLibscesystemlo_2:
	.asciz "libSceSystemLogger2NativeQueueClient.sprx"
	.globl aLibcurlSprx
aLibcurlSprx:
	.asciz "libcurl.sprx"
	.globl aOutOfMemory
aOutOfMemory:
	.asciz "out of memory"
	.globl aCannotCreateTh
aCannotCreateTh:
	.asciz "cannot create thread specific key for __cxa_get_globals()"
	.globl aLibunwindUnwin_9
aLibunwindUnwin_9:
	.asciz "libunwind: unwind_phase2(ex_obj=%p): start_ip=0x%lx, func=%s, sp=0x%lx, lsda=0x%lx, personality=0x%lx\n"
	.globl aXmm6
aXmm6:
	.asciz "xmm6"
	.globl aIteratecacheen
aIteratecacheen:
	.asciz "iterateCacheEntries"
	.globl aCieStartDoesNo
aCieStartDoesNo:
	.asciz "CIE start does not match"
	.globl aTmpTmp8nl3sbag_3
aTmpTmp8nl3sbag_3:
	.asciz "/tmp/tmp.8nl3SbAGCF/llvm-project-18.1.8.src/libcxxabi/src/cxa_personality.cpp"
	.globl aReadencodedpoi
aReadencodedpoi:
	.asciz "readEncodedPointer"
	.globl aStdBadTypeid
aStdBadTypeid:
	.asciz "std::bad_typeid"
	.globl aNestedname
aNestedname:
	.asciz "NestedName"
	.globl aBinaryexpr
aBinaryexpr:
	.asciz "BinaryExpr"
	.globl aNodePrecCast
aNodePrecCast:
	.asciz "Node::Prec::Cast"
	.globl aOperator_19
aOperator_19:
	.asciz "operator^"
	.globl aOperator_32
aOperator_32:
	.asciz "operator!="
	.globl aUl_0
aUl_0:
	.asciz "ul"
	.globl aTn
aTn:
	.asciz "Tn"
	.globl aRestrict_1
aRestrict_1:
	.asciz " restrict"
	.globl aVoid
aVoid:
	.asciz "void"
	.globl aUnsignedLong
aUnsignedLong:
	.asciz "unsigned long"
	.globl text_d83a9
text_d83a9:
	.asciz ": "
	.globl aSFailedToBroad
aSFailedToBroad:
	.asciz "%s failed to broadcast"
	.globl aConditionVaria
aConditionVaria:
	.asciz "condition_variable::wait: mutex not locked"
	.globl aUniqueLockUnlo
aUniqueLockUnlo:
	.asciz "unique_lock::unlock: not locked"
	.globl needle
needle:
	.asciz ": PC mods for GTA VI on the PS5"
	.globl text_d842e
text_d842e:
	.asciz "   # "
	.globl aWhatIsThereCan
aWhatIsThereCan:
	.asciz "what is there cannot be read"
	.globl aSScripts
aSScripts:
	.asciz "%s/scripts"
	.globl aD3d11Dll
aD3d11Dll:
	.asciz "d3d11.dll"
	.globl aX3daudio
aX3daudio:
	.asciz "x3daudio"
	.globl aKernelbaseDll
aKernelbaseDll:
	.asciz "kernelbase.dll"
	.globl aWindowscodecsD
aWindowscodecsD:
	.asciz "windowscodecs.dll"
	.globl aStateCouldNotW
aStateCouldNotW:
	.asciz "state: could not write /data/leonida/mods/thirdparty/state.txt: %s"
	.globl aSSItIsOffOnlyU
aSSItIsOffOnlyU:
	.asciz "%s %s. It is off only until GoodLoader is started again: /data/leonida/mods/thirdparty/switches.cfg could not be written (%s).\nTake the mod out of its folder, or make room and write \"%s = off\" there"
	.globl aItStaysOnIfTha
aItStaysOnIfTha:
	.asciz ". It stays on; if that happens again at the next start, it is switched off"
	.globl aInAHook
aInAHook:
	.asciz "in a hook"
	.globl aModeSD
aModeSD:
	.asciz "mode '%.*s' -> %d\n"
	.globl aSavedFileSZuBy
aSavedFileSZuBy:
	.asciz "saved file: %s (%zu bytes)"
	.globl aCouldNotWriteT_0
aCouldNotWriteT_0:
	.asciz "could not write the hook page\n"
	.globl aThePicturePack
aThePicturePack:
	.asciz "the picture package is broken: going on without it\n"
	.globl aStartStageLluO
aStartStageLluO:
	.asciz "start: stage %llu of %u\n"
	.globl aGoodloaderDidN
aGoodloaderDidN:
	.asciz "GoodLoader did not get into the game, the log says why"
	.globl aNotRunningSeeS
aNotRunningSeeS:
	.asciz "\nNot running, see state.txt: "
	.globl aTheListNamesAV
aTheListNamesAV:
	.asciz "the list names a vertex that does not exist"
	.globl aCouldNotWriteT_1
aCouldNotWriteT_1:
	.asciz "Could not write to "
	.globl aModsReadyYouCa
aModsReadyYouCa:
	.asciz "Mods ready. You can open the game now."
	.globl aScesysmodulelo_0
aScesysmodulelo_0:
	.asciz "sceSysmoduleLoadModuleInternal"
	.globl aLibsceimageuti
aLibsceimageuti:
	.asciz "libSceImageUtil.sprx"
	.globl aLibicuSprx
aLibicuSprx:
	.asciz "libicu.sprx"
	.globl aUnableToLoadS_0
aUnableToLoadS_0:
	.asciz "unable to load '%s'\n"
	.globl aFunctionrefqua
aFunctionrefqua:
	.asciz "FunctionRefQual::FrefQualNone"
	.globl aLiteraloperato
aLiteraloperato:
	.asciz "LiteralOperator"
	.globl aModulename
aModulename:
	.asciz "ModuleName"
	.globl aOperator_22
aOperator_22:
	.asciz "operator>"
	.globl aUt
aUt:
	.asciz "Ut"
	.globl aTemplate
aTemplate:
	.asciz "template<"
	.globl aBasicIstream
aBasicIstream:
	.asciz "basic_istream"
	.globl aPixelVector
aPixelVector:
	.asciz "pixel vector["
	.globl aDataLeonidaMod_2
aDataLeonidaMod_2:
	.asciz "/data/leonida/mods/thirdparty/.goodloader/stop"
	.globl aPft
aPft:
	.asciz ".pft"
	.globl aNtdllDll
aNtdllDll:
	.asciz "ntdll.dll"
	.globl aUser32Dll
aUser32Dll:
	.asciz "user32.dll"
	.globl aImm32Dll
aImm32Dll:
	.asciz "imm32.dll"
	.globl aSignalD
aSignalD:
	.asciz "signal %d"
	.globl aAModIsNamed
aAModIsNamed:
	.asciz "a mod is named"
	.globl aFaults
aFaults:
	.asciz "faults"
	.globl aDataTtdbUiTtdb
aDataTtdbUiTtdb:
	.asciz "data/ttdb/ui/ttdb_ui.ttpf"
	.globl stbi__process_marker_tag
stbi__process_marker_tag:
	.asciz "JFIF"
	.globl aNoPresetDict
aNoPresetDict:
	.asciz "no preset dict"
	.globl aOutputBufferLi
aOutputBufferLi:
	.asciz "output buffer limit"
	.globl aRefusedAProgra
aRefusedAProgra:
	.asciz "refused: a program among the files of the mods: %s\n"
	.globl aFilesPakUFiles
aFilesPakUFiles:
	.asciz "files.pak: %u files on the disk, index of %u KB\n"
	.globl aStepWritingInt
aStepWritingInt:
	.asciz "step: writing into the game's padding and asking the game for the memory (%d)\n"
	.globl aAndThisFirmwar
aAndThisFirmwar:
	.asciz ", and this firmware has no other pool to ask"
	.globl aThePadSlotHold
aThePadSlotHold:
	.asciz "the pad slot holds a call that another loader makes just now (0x%llx): waiting until it is over\n"
	.globl aTheQuestionWhe
aTheQuestionWhe:
	.asciz "the question whether the game is covered: not heard, the slot holds 0x%llx and the function is 0x%llx\n"
	.globl aTheListOfTheGa
aTheListOfTheGa:
	.asciz "the list of the game's mappings %s: the in-game part has to ask by itself\n"
	.globl aDataLeonidaRun
aDataLeonidaRun:
	.asciz "/data/leonida/run"
	.globl aInstallLockLeo
aInstallLockLeo:
	.asciz "install lock: Leonida's loader is working in the game, waiting for it\n"
	.globl aABoneComesBefo
aABoneComesBefo:
	.asciz "a bone comes before its parent"
	.globl aAListOfPiecesW
aAListOfPiecesW:
	.asciz "a list of pieces without its geometry"
	.globl aNotEnoughSpace
aNotEnoughSpace:
	.asciz "Not enough space on the console: %.0f GB free are needed and there are %.0f. Free up some space and start GoodLoader again."
	.globl aInThatFolder
aInThatFolder:
	.asciz " in that folder."
	.globl aPreparingModsU
aPreparingModsU:
	.asciz "Preparing mods: %u of %u.\nDo not open the game yet."
	.globl aATextureInTile
aATextureInTile:
	.asciz "a texture in tiles the PS5 lays out in another way"
	.globl aSprx
aSprx:
	.asciz ".sprx"
	.globl aSUnableToLoadS
aSUnableToLoadS:
	.asciz "%s: unable to load '%s'\n"
	.globl aLibsceaudioout
aLibsceaudioout:
	.asciz "libSceAudioOut.sprx"
	.globl aLibscecomposit
aLibscecomposit:
	.asciz "libSceComposite.sprx"
	.globl aLibsceglslimvs
aLibsceglslimvs:
	.asciz "libSceGLSlimVSH.sprx"
	.globl aLibscejsccompi
aLibscejsccompi:
	.asciz "libSceJscCompiler.sprx"
	.globl aLibscenpcommon
aLibscenpcommon:
	.asciz "libSceNpCommon.sprx"
	.globl aLibscevideoout_0
aLibscevideoout_0:
	.asciz "libSceVideoOutSecondary.sprx"
	.globl aLibcAbi
aLibcAbi:
	.asciz "libc++abi: "
	.globl aLibunwindUnwin_15
aLibunwindUnwin_15:
	.asciz "libunwind: unwind_phase2(ex_obj=%p): __unw_get_proc_info failed => _URC_FATAL_PHASE1_ERROR\n"
	.globl aDwCfaRememberS
aDwCfaRememberS:
	.asciz "DW_CFA_remember_state\n"
	.globl aLibunwindMalfo_1
aLibunwindMalfo_1:
	.asciz "libunwind: malformed DW_CFA_val_offset_sf DWARF unwind, reg too big\n"
	.globl aGetencodedp
aGetencodedp:
	.asciz "getEncodedP"
	.globl aDwOpFbregNotIm
aDwOpFbregNotIm:
	.asciz "DW_OP_fbreg not implemented"
	.globl aAssertionFaile_0
aAssertionFaile_0:
	.asciz "Assertion failed: (%s), function %s, file %s, line %d.\n"
	.globl aResultsReasonU
aResultsReasonU:
	.asciz "results.reason == _URC_HANDLER_FOUND"
	.globl aPointertype
aPointertype:
	.asciz "PointerType"
	.globl aReferencekindL
aReferencekindL:
	.asciz "ReferenceKind::LValue"
	.globl aBinaryfptype
aBinaryfptype:
	.asciz "BinaryFPType"
	.globl aSynthetictempl
aSynthetictempl:
	.asciz "SyntheticTemplateParamName"
	.globl aNodePrecEquali
aNodePrecEquali:
	.asciz "Node::Prec::Equality"
	.globl aVirtualThunkTo
aVirtualThunkTo:
	.asciz "virtual thunk to "
	.globl aOperatorNew_0
aOperatorNew_0:
	.asciz "operator new"
	.globl aOperator_35
aOperator_35:
	.asciz "operator||"
	.globl aOperator_38
aOperator_38:
	.asciz "operator+"
	.globl aTypeid
aTypeid:
	.asciz "typeid "
	.globl aDelete
aDelete:
	.asciz "delete"
	.globl aU
aU:
	.asciz "u"
	.globl aRequires
aRequires:
	.asciz " requires "
	.globl aThis
aThis:
	.asciz "this"
	.globl aStd_0
aStd_0:
	.asciz "std::"
	.globl aChar16T
aChar16T:
	.asciz "char16_t"
	.globl aDataLeonidaMod
aDataLeonidaMod:
	.asciz "/data/leonida/mods/thirdparty/%s"
	.globl aLib_0
aLib_0:
	.asciz ".lib"
	.globl aVersionDll
aVersionDll:
	.asciz "version.dll"
	.globl aD3d
aD3d:
	.asciz "d3d"
	.globl aWinhttpDll
aWinhttpDll:
	.asciz "winhttp.dll"
	.globl aMsimg32Dll
aMsimg32Dll:
	.asciz "msimg32.dll"
	.globl aMntSandbox
aMntSandbox:
	.asciz "/mnt/sandbox"
	.globl aItsPhysicalPag
aItsPhysicalPag:
	.asciz "its physical page cannot be read"
	.globl aInGamePartInst
aInGamePartInst:
	.asciz "in-game part installed through data: pid %d base 0x%llx gate 0x%llx\n"
	.globl aTheModsFolderI_0
aTheModsFolderI_0:
	.asciz "the mods' folder in the game's sandbox: %s"
	.globl aErrorTheLargeD
aErrorTheLargeD:
	.asciz "error: the large DLLs take %llu KB and %u fit\n"
	.globl file
file:
	.asciz "/data/leonida/mods/thirdparty/.goodloader/files.pak"
	.globl aMemoryCodeLluK
aMemoryCodeLluK:
	.asciz "memory: code %llu KB at 0x%llx, hooks at 0x%llx, PC image at 0x%llx\n"
	.globl aScekernelmapna
aScekernelmapna:
	.asciz "sceKernelMapNamedSystemFlexibleMemory"
	.globl aTheGameSOwnBud
aTheGameSOwnBud:
	.asciz "the game's own budget"
	.globl aStartNotFinish
aStartNotFinish:
	.asciz "start NOT finished: taking the hook out\n"
	.globl aTheQuestionWhe_1
aTheQuestionWhe_1:
	.asciz "the question whether the game is covered: heard\n"
	.globl aDataDelivered
aDataDelivered:
	.asciz "data delivered"
	.globl aBdr
aBdr:
	.asciz "bdr"
	.globl aTheBonesRunOut
aTheBonesRunOut:
	.asciz "the bones run out of their buffer"
	.globl aModelsSIsLeftO
aModelsSIsLeftO:
	.asciz "models: %s is left out: %s"
	.globl aUnsupportedRel
aUnsupportedRel:
	.asciz "Unsupported relocation type %x\n"
	.globl aLibsceabstract_1
aLibsceabstract_1:
	.asciz "libSceAbstractTcs.sprx"
	.globl aLibsceappcheck
aLibsceappcheck:
	.asciz "libSceAppChecker.sprx"
	.globl aLibscedseehxSp
aLibscedseehxSp:
	.asciz "libSceDseehx.sprx"
	.globl aLibsceopuscelt
aLibsceopuscelt:
	.asciz "libSceOpusCeltDec.sprx"
	.globl aTerminating
aTerminating:
	.asciz "terminating"
	.globl aLibunwindUnwin_33
aLibunwindUnwin_33:
	.asciz "libunwind: _Unwind_SetIP(context=%p, value=0x%0lx)\n"
	.globl aLibunwindUnwIn
aLibunwindUnwIn:
	.asciz "libunwind: __unw_init_local(cursor=%p, context=%p)\n"
	.globl aParsefdeinstru
aParsefdeinstru:
	.asciz "parseFDEInstructions(instructions=0x%0lx)\n"
	.globl aLibunwindMalfo_10
aLibunwindMalfo_10:
	.asciz "libunwind: malformed DW_CFA_same_value DWARF unwind, reg too big\n"
	.globl aLibunwindFindu
aLibunwindFindu:
	.asciz "libunwind: findUnwindSections: section %p length %p\n"
	.globl aXmm4
aXmm4:
	.asciz "xmm4"
	.globl aXmm8
aXmm8:
	.asciz "xmm8"
	.globl aGxxPersonality_0
aGxxPersonality_0:
	.asciz "__gxx_personality_v0"
	.globl aTemplateparamk_1
aTemplateparamk_1:
	.asciz "TemplateParamKind::Template"
	.globl aUnnamedtypenam
aUnnamedtypenam:
	.asciz "UnnamedTypeName"
	.globl aEnumliteral
aEnumliteral:
	.asciz "EnumLiteral"
	.globl aReferenceTempo
aReferenceTempo:
	.asciz "reference temporary for "
	.globl aOperator_18
aOperator_18:
	.asciz "operator^="
	.globl aOperator_28
aOperator_28:
	.asciz "operator-="
	.globl aOperator_41
aOperator_41:
	.asciz "operator->"
	.globl aStruct
aStruct:
	.asciz "struct"
	.globl aGeneric
aGeneric:
	.asciz "generic"
	.globl aSwitchesCouldN
aSwitchesCouldN:
	.asciz "switches: could not write /data/leonida/mods/thirdparty/switches.cfg: %s"
	.globl aDinput8Dll
aDinput8Dll:
	.asciz "dinput8.dll"
	.globl aViseViseLuauAs
aViseViseLuauAs:
	.asciz "VISE (vise-luau.asi)"
	.globl aMntUsbDLeonida
aMntUsbDLeonida:
	.asciz "/mnt/usb%d/leonida/mods/thirdparty/%s"
	.globl aLookS
aLookS:
	.asciz "look: %s\n"
	.globl aNoFreePaddingL
aNoFreePaddingL:
	.asciz "no free padding left in the game's code\n"
	.globl aDataLeonidaMod_14
aDataLeonidaMod_14:
	.asciz "/data/leonida/mods/thirdparty/.goodloader/saves/older/%s"
	.globl aApp0
aApp0:
	.asciz "/app0"
	.globl aBadSos
aBadSos:
	.asciz "bad SOS"
	.globl aBadDelta
aBadDelta:
	.asciz "bad delta"
	.globl aMemoryTheGameH
aMemoryTheGameH:
	.byte 0x6d, 0x65, 0x6d, 0x6f, 0x72, 0x79, 0x3a, 0x20, 0x74, 0x68, 0x65, 0x20, 0x67, 0x61, 0x6d, 0x65, 0x20, 0x68, 0x61, 0x73, 0x20, 0x25, 0x6c, 0x6c
	.byte 0x75, 0x20, 0x4b, 0x42, 0x20, 0x6f, 0x66, 0x20, 0x66, 0x6c, 0x65, 0x78, 0x69, 0x62, 0x6c, 0x65, 0x20, 0x6d, 0x65, 0x6d, 0x6f, 0x72, 0x79, 0x20
	.byte 0x6c, 0x65, 0x66, 0x74, 0xa, 0, 0x53, 0x57, 0x56, 0x48, 0x8d, 0x1d, 0
	.globl aScesystemservi
aScesystemservi:
	.asciz "sceSystemServiceGetStatus"
	.globl aWatchDCouldNot
aWatchDCouldNot:
	.asciz "watch %d: could not hook it\n"
	.globl aTheRecordOfPie
aTheRecordOfPie:
	.asciz "the record of pieces does not match the list"
	.globl aTheListOfPiece_0
aTheListOfPiece_0:
	.asciz "the list of pieces is shorter than it says"
	.globl aTwoObjectsShar
aTwoObjectsShar:
	.asciz "two objects share a buffer and want it different"
	.globl aImpossibleChun
aImpossibleChun:
	.asciz "impossible chunk"
	.globl aExit
aExit:
	.asciz "exit"
	.globl a118SS
a118SS:
	.asciz "<118>[%s] %s"
	.globl aStrerror_0
aStrerror_0:
	.asciz "strerror"
	.globl aLibsceamprSprx
aLibsceamprSprx:
	.asciz "libSceAmpr.sprx"
	.globl aLibsceaudiodec_0
aLibsceaudiodec_0:
	.asciz "libSceAudiodecCpuLpcm.sprx"
	.globl _ZN7convert12_GLOBAL__N_14kEndE
_ZN7convert12_GLOBAL__N_14kEndE:
	.asciz ".pft"
	.zero 3
	.globl jpt_476D
jpt_476D:
	.byte 0x67, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x92, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff
	.byte 0x7c, 0xb1, 0xf2, 0xff, 0x4a, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff
	.byte 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff
	.byte 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff
	.byte 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff
	.byte 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff
	.byte 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff
	.byte 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x4e, 0xb1, 0xf2, 0xff, 0x73, 0xb1, 0xf2, 0xff
	.globl jpt_492A
jpt_492A:
	.byte 0x68, 0xb2, 0xf2, 0xff, 0x70, 0xb2, 0xf2, 0xff, 0xb3, 0xb2, 0xf2, 0xff, 0x93, 0xb2, 0xf2, 0xff, 0xcb, 0xb2, 0xf2, 0xff, 0xdb, 0xb2, 0xf2, 0xff
	.byte 0xbb, 0xb2, 0xf2, 0xff, 0xee, 0xb2, 0xf2, 0xff, 0xa3, 0xb2, 0xf2, 0xff, 0x68, 0xb2, 0xf2, 0xff, 0x8b, 0xb2, 0xf2, 0xff, 0x9b, 0xb2, 0xf2, 0xff
	.byte 0xd3, 0xb2, 0xf2, 0xff, 0x83, 0xb2, 0xf2, 0xff, 0xab, 0xb2, 0xf2, 0xff, 0x7b, 0xb2, 0xf2, 0xff, 0xc3, 0xb2, 0xf2, 0xff, 0xe3, 0xb2, 0xf2, 0xff
	.byte 0x70, 0xb2, 0xf2, 0xff
	.globl jpt_4A1A
jpt_4A1A:
	.byte 0xc, 0xb3, 0xf2, 0xff, 0x14, 0xb3, 0xf2, 0xff, 0x57, 0xb3, 0xf2, 0xff, 0x37, 0xb3, 0xf2, 0xff, 0x6f, 0xb3, 0xf2, 0xff, 0x7f, 0xb3, 0xf2, 0xff
	.byte 0x5f, 0xb3, 0xf2, 0xff, 0x92, 0xb3, 0xf2, 0xff, 0x47, 0xb3, 0xf2, 0xff, 0xc, 0xb3, 0xf2, 0xff, 0x2f, 0xb3, 0xf2, 0xff, 0x3f, 0xb3, 0xf2, 0xff
	.byte 0x77, 0xb3, 0xf2, 0xff, 0x27, 0xb3, 0xf2, 0xff, 0x4f, 0xb3, 0xf2, 0xff, 0x1f, 0xb3, 0xf2, 0xff, 0x67, 0xb3, 0xf2, 0xff, 0x87, 0xb3, 0xf2, 0xff
	.byte 0x14, 0xb3, 0xf2, 0xff
	.globl jpt_51ED
jpt_51ED:
	.byte 0xd7, 0xba, 0xf2, 0xff, 0x93, 0xba, 0xf2, 0xff, 0x1e, 0xbb, 0xf2, 0xff, 0x39, 0xbb, 0xf2, 0xff, 0xf7, 0xba, 0xf2, 0xff, 0x54, 0xbb, 0xf2, 0xff
	.byte 0x6f, 0xbb, 0xf2, 0xff, 0x48, 0xbb, 0xf2, 0xff, 0x87, 0xbb, 0xf2, 0xff, 0x12, 0xbb, 0xf2, 0xff, 0x7b, 0xbb, 0xf2, 0xff, 0xeb, 0xba, 0xf2, 0xff
	.byte 6, 0xbb, 0xf2, 0xff, 0x63, 0xbb, 0xf2, 0xff, 0xdf, 0xba, 0xf2, 0xff, 0x2d, 0xbb, 0xf2, 0xff, 0xd0, 0xba, 0xf2, 0xff
	.globl jpt_521E
jpt_521E:
	.byte 0xd4, 0xbb, 0xf2, 0xff, 0x80, 0xba, 0xf2, 0xff, 0x85, 0xbb, 0xf2, 0xff, 0x97, 0xbb, 0xf2, 0xff, 0x6a, 0xbb, 0xf2, 0xff, 0xa9, 0xbb, 0xf2, 0xff
	.byte 0xbb, 0xbb, 0xf2, 0xff, 0xa0, 0xbb, 0xf2, 0xff, 0xcd, 0xbb, 0xf2, 0xff, 0x7c, 0xbb, 0xf2, 0xff, 0xc4, 0xbb, 0xf2, 0xff, 0x61, 0xbb, 0xf2, 0xff
	.byte 0x73, 0xbb, 0xf2, 0xff, 0xb2, 0xbb, 0xf2, 0xff, 0x58, 0xbb, 0xf2, 0xff, 0x8e, 0xbb, 0xf2, 0xff, 0x4f, 0xbb, 0xf2, 0xff
	.globl jpt_5613
jpt_5613:
	.byte 0x31, 0xbe, 0xf2, 0xff, 0x70, 0xc3, 0xf2, 0xff, 0x91, 0xc0, 0xf2, 0xff, 0x3a, 0xc3, 0xf2, 0xff, 0xc7, 0xc0, 0xf2, 0xff, 0x68, 0xc2, 0xf2, 0xff
	.byte 0x3e, 0xc4, 0xf2, 0xff, 0x91, 0xc4, 0xf2, 0xff, 0xcc, 0xc5, 0xf2, 0xff, 0x57, 0xc5, 0xf2, 0xff, 0x48, 0xc0, 0xf2, 0xff, 0xf2, 0xc2, 0xf2, 0xff
	.byte 0x87, 0xc1, 0xf2, 0xff, 0xdb, 0xbf, 0xf2, 0xff, 0xe1, 0xc4, 0xf2, 0xff, 0x10, 0xc5, 0xf2, 0xff, 0xfb, 0xc6, 0xf2, 0xff, 0x1c, 0xc6, 0xf2, 0xff
	.byte 0x50, 0xbe, 0xf2, 0xff, 0xda, 0xc1, 0xf2, 0xff, 0x86, 0xc7, 0xf2, 0xff, 0xfc, 0xbe, 0xf2, 0xff, 0xfc, 0xc0, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff
	.byte 0xc, 0xc8, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff
	.byte 0xc, 0xc8, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff
	.byte 0xc, 0xc8, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff
	.byte 0xc, 0xc8, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff, 0xc, 0xc8, 0xf2, 0xff, 0x16, 0xc0, 0xf2, 0xff, 0xad, 0xc3, 0xf2, 0xff
	.globl jpt_6B52
jpt_6B52:
	.byte 0xb0, 0xd2, 0xf2, 0xff, 0xb6, 0xd2, 0xf2, 0xff, 0xe6, 0xd2, 0xf2, 0xff, 0xce, 0xd2, 0xf2, 0xff, 0xe, 0xd3, 0xf2, 0xff, 0x1a, 0xd3, 0xf2, 0xff
	.byte 2, 0xd3, 0xf2, 0xff, 0x26, 0xd3, 0xf2, 0xff, 0xda, 0xd2, 0xf2, 0xff, 0xb0, 0xd2, 0xf2, 0xff, 0xc8, 0xd2, 0xf2, 0xff, 0xd4, 0xd2, 0xf2, 0xff
	.byte 0x14, 0xd3, 0xf2, 0xff, 0xc2, 0xd2, 0xf2, 0xff, 0xe0, 0xd2, 0xf2, 0xff, 0xbc, 0xd2, 0xf2, 0xff, 8, 0xd3, 0xf2, 0xff, 0x20, 0xd3, 0xf2, 0xff
	.byte 0xb6, 0xd2, 0xf2, 0xff
	.globl jpt_6C6A
jpt_6C6A:
	.byte 0xb3, 0xd3, 0xf2, 0xff, 0x7c, 0xd3, 0xf2, 0xff, 0x7c, 0xd3, 0xf2, 0xff, 0x43, 0xd4, 0xf2, 0xff, 0xbc, 0xd3, 0xf2, 0xff, 0x8b, 0xd3, 0xf2, 0xff
	.byte 0xa1, 0xd3, 0xf2, 0xff
	.globl jpt_6CC9
jpt_6CC9:
	.byte 0xbf, 0xd3, 0xf2, 0xff, 0xc5, 0xd3, 0xf2, 0xff, 0x1d, 0xd4, 0xf2, 0xff, 0xdd, 0xd3, 0xf2, 0xff, 1, 0xd4, 0xf2, 0xff, 0xd, 0xd4, 0xf2, 0xff
	.byte 0xf5, 0xd3, 0xf2, 0xff, 0x19, 0xd4, 0xf2, 0xff, 0xe9, 0xd3, 0xf2, 0xff, 0xbf, 0xd3, 0xf2, 0xff, 0xd7, 0xd3, 0xf2, 0xff, 0xe3, 0xd3, 0xf2, 0xff
	.byte 7, 0xd4, 0xf2, 0xff, 0xd1, 0xd3, 0xf2, 0xff, 0xef, 0xd3, 0xf2, 0xff, 0xcb, 0xd3, 0xf2, 0xff, 0xfb, 0xd3, 0xf2, 0xff, 0x13, 0xd4, 0xf2, 0xff
	.byte 0xc5, 0xd3, 0xf2, 0xff
	.globl jpt_6DB9
jpt_6DB9:
	.byte 0x63, 0xd4, 0xf2, 0xff, 0x9a, 0xd4, 0xf2, 0xff, 0x77, 0xd4, 0xf2, 0xff, 0x7c, 0xd4, 0xf2, 0xff, 0x63, 0xd4, 0xf2, 0xff, 0x99, 0xd5, 0xf2, 0xff
	.byte 0x99, 0xd5, 0xf2, 0xff, 0x99, 0xd5, 0xf2, 0xff, 0x99, 0xd5, 0xf2, 0xff, 0xb3, 0xd4, 0xf2, 0xff, 0x8a, 0xd4, 0xf2, 0xff, 0x72, 0xd4, 0xf2, 0xff
	.byte 0x63, 0xd4, 0xf2, 0xff
	.globl jpt_6E90
jpt_6E90:
	.byte 9, 0xd5, 0xf2, 0xff, 6, 0xd5, 0xf2, 0xff, 0x83, 0xd5, 0xf2, 0xff, 0x1b, 0xd5, 0xf2, 0xff, 0xbf, 0xd5, 0xf2, 0xff, 0xa1, 0xd5, 0xf2, 0xff
	.globl jpt_7296
jpt_7296:
	.byte 0xaf, 0xd8, 0xf2, 0xff, 0x79, 0xe0, 0xf2, 0xff, 0x79, 0xe0, 0xf2, 0xff, 0xa1, 0xdc, 0xf2, 0xff, 0x79, 0xe0, 0xf2, 0xff, 0x7e, 0xdc, 0xf2, 0xff
	.byte 0x3d, 0xdc, 0xf2, 0xff, 0x94, 0xdc, 0xf2, 0xff, 0x37, 0xdb, 0xf2, 0xff, 0x72, 0xdc, 0xf2, 0xff, 6, 0xdc, 0xf2, 0xff, 0xaf, 0xd8, 0xf2, 0xff
	.byte 0xaf, 0xd8, 0xf2, 0xff, 0x4d, 0xdc, 0xf2, 0xff, 0x82, 0xdb, 0xf2, 0xff, 0x44, 0xdc, 0xf2, 0xff, 0x8b, 0xdc, 0xf2, 0xff, 0xd9, 0xdc, 0xf2, 0xff
	.byte 0xf4, 0xdc, 0xf2, 0xff, 0xe2, 0xdc, 0xf2, 0xff, 0xb1, 0xdc, 0xf2, 0xff, 0xc1, 0xdd, 0xf2, 0xff, 0x24, 0xdc, 0xf2, 0xff, 0xe3, 0xdb, 0xf2, 0xff
	.byte 0xca, 0xdc, 0xf2, 0xff, 0xe0, 0xdd, 0xf2, 0xff, 0xe, 0xdb, 0xf2, 0xff, 0xca, 0xdd, 0xf2, 0xff, 2, 0xde, 0xf2, 0xff, 0x11, 0xdd, 0xf2, 0xff
	.byte 0xf1, 0xdd, 0xf2, 0xff, 0x3e, 0xdd, 0xf2, 0xff, 0x86, 0xdd, 0xf2, 0xff, 0x1a, 0xdd, 0xf2, 0xff, 0x2c, 0xdd, 0xf2, 0xff, 0xaf, 0xdd, 0xf2, 0xff
	.byte 0x13, 0xdc, 0xf2, 0xff, 0x45, 0xdb, 0xf2, 0xff, 0x25, 0xdb, 0xf2, 0xff, 0x70, 0xdb, 0xf2, 0xff, 0xf4, 0xdb, 0xf2, 0xff, 0xfc, 0xda, 0xf2, 0xff
	.byte 0xea, 0xda, 0xf2, 0xff, 0xb, 0xde, 0xf2, 0xff, 0x25, 0xde, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff
	.byte 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff
	.byte 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff
	.byte 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff
	.byte 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff
	.byte 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0xf4, 0xd8, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff
	.byte 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff
	.byte 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff
	.byte 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff
	.byte 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff
	.byte 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff, 0x9c, 0xd9, 0xf2, 0xff
	.byte 0x9c, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff
	.byte 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff
	.byte 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff
	.byte 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff
	.byte 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff
	.byte 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0xc, 0xd9, 0xf2, 0xff, 0x38, 0xde, 0xf2, 0xff, 0xb5, 0xe0, 0xf2, 0xff, 0x3b, 0xda, 0xf2, 0xff
	.byte 0x97, 0xe0, 0xf2, 0xff, 0x4f, 0xdd, 0xf2, 0xff
	.globl jpt_771C
jpt_771C:
	.byte 0x32, 0xdb, 0xf2, 0xff, 0xf1, 0xdc, 0xf2, 0xff, 0x8e, 0xde, 0xf2, 0xff, 0xfd, 0xdc, 0xf2, 0xff, 0x8e, 0xde, 0xf2, 0xff, 0x8e, 0xde, 0xf2, 0xff
	.byte 0x8e, 0xde, 0xf2, 0xff, 0x5d, 0xda, 0xf2, 0xff
	.globl jpt_7480
jpt_7480:
	.byte 0x76, 0xd8, 0xf2, 0xff, 0xe8, 0xdc, 0xf2, 0xff, 0xef, 0xdc, 0xf2, 0xff, 0x1d, 0xdd, 0xf2, 0xff, 0x67, 0xdd, 0xf2, 0xff, 0x7f, 0xdd, 0xf2, 0xff
	.byte 0x50, 0xdd, 0xf2, 0xff, 0x96, 0xdd, 0xf2, 0xff, 0x35, 0xdd, 0xf2, 0xff, 0x76, 0xd8, 0xf2, 0xff, 0x11, 0xdd, 0xf2, 0xff, 0x29, 0xdd, 0xf2, 0xff
	.byte 0x73, 0xdd, 0xf2, 0xff, 2, 0xdd, 0xf2, 0xff, 0x41, 0xdd, 0xf2, 0xff, 0xf7, 0xdc, 0xf2, 0xff, 0x5c, 0xdd, 0xf2, 0xff, 0x8b, 0xdd, 0xf2, 0xff
	.byte 0xe8, 0xdc, 0xf2, 0xff
	.globl jpt_732F
jpt_732F:
	.byte 0xd9, 0xd6, 0xf2, 0xff, 0x13, 0xd7, 0xf2, 0xff, 0x78, 0xd7, 0xf2, 0xff, 0x30, 0xd7, 0xf2, 0xff, 0x56, 0xd7, 0xf2, 0xff, 0x62, 0xd7, 0xf2, 0xff
	.byte 0x4b, 0xd7, 0xf2, 0xff, 0x6d, 0xd7, 0xf2, 0xff, 0x3c, 0xd7, 0xf2, 0xff, 0xd9, 0xd6, 0xf2, 0xff, 0x2a, 0xd7, 0xf2, 0xff, 0x36, 0xd7, 0xf2, 0xff
	.byte 0x5c, 0xd7, 0xf2, 0xff, 0x21, 0xd7, 0xf2, 0xff, 0x42, 0xd7, 0xf2, 0xff, 0x1c, 0xd7, 0xf2, 0xff, 0x51, 0xd7, 0xf2, 0xff, 0x68, 0xd7, 0xf2, 0xff
	.byte 0x13, 0xd7, 0xf2, 0xff
	.globl jpt_7819
jpt_7819:
	.byte 0x77, 0xdb, 0xf2, 0xff, 0x83, 0xdb, 0xf2, 0xff, 0x8a, 0xdb, 0xf2, 0xff, 0xbb, 0xd6, 0xf2, 0xff, 0xd3, 0xdb, 0xf2, 0xff, 0xea, 0xdb, 0xf2, 0xff
	.byte 0xac, 0xdb, 0xf2, 0xff, 1, 0xdc, 0xf2, 0xff, 0xd, 0xdc, 0xf2, 0xff, 0x77, 0xdb, 0xf2, 0xff, 0x19, 0xdc, 0xf2, 0xff, 0xc7, 0xdb, 0xf2, 0xff
	.byte 0x25, 0xdc, 0xf2, 0xff, 0x9d, 0xdb, 0xf2, 0xff, 0xb8, 0xdb, 0xf2, 0xff, 0xf6, 0xdb, 0xf2, 0xff, 0x92, 0xdb, 0xf2, 0xff, 0xdf, 0xdb, 0xf2, 0xff
	.byte 0x83, 0xdb, 0xf2, 0xff
	.globl jpt_735D
jpt_735D:
	.byte 0x3e, 0xdb, 0xf2, 0xff, 0x6f, 0xd6, 0xf2, 0xff, 0x87, 0xdb, 0xf2, 0xff, 0x9e, 0xdb, 0xf2, 0xff, 0x60, 0xdb, 0xf2, 0xff, 0xb5, 0xdb, 0xf2, 0xff
	.byte 0xc1, 0xdb, 0xf2, 0xff, 0x2b, 0xdb, 0xf2, 0xff, 0xcd, 0xdb, 0xf2, 0xff, 0x7b, 0xdb, 0xf2, 0xff, 0xd9, 0xdb, 0xf2, 0xff, 0x51, 0xdb, 0xf2, 0xff
	.byte 0x6c, 0xdb, 0xf2, 0xff, 0xaa, 0xdb, 0xf2, 0xff, 0x46, 0xdb, 0xf2, 0xff, 0x93, 0xdb, 0xf2, 0xff, 0x37, 0xdb, 0xf2, 0xff
	.globl jpt_821E
jpt_821E:
	.byte 0x10, 0xe5, 0xf2, 0xff, 0xec, 0xe4, 0xf2, 0xff, 4, 0xe5, 0xf2, 0xff, 0xf8, 0xe4, 0xf2, 0xff, 0x2e, 0xe5, 0xf2, 0xff, 0x2e, 0xe5, 0xf2, 0xff
	.byte 0x2e, 0xe5, 0xf2, 0xff, 0x2e, 0xe5, 0xf2, 0xff, 0x10, 0xe5, 0xf2, 0xff, 0xec, 0xe4, 0xf2, 0xff, 4, 0xe5, 0xf2, 0xff, 0xf8, 0xe4, 0xf2, 0xff
	.globl data_d9d64
data_d9d64:
	.byte 7, 0xab, 0xff, 0xff, 0x8f, 0xce, 0xff, 0xff, 0x93, 0xce, 0xff, 0xff, 0x37, 0xb0, 0xff, 0xff, 0x82, 0x6b, 0xff, 0xff, 0x9b, 0xb3, 0xff, 0xff
	.byte 0xe4, 0xa6, 0xff, 0xff, 0xe5, 0xda, 0xff, 0xff, 0x6e, 0x63, 0xff, 0xff, 7, 0xab, 0xff, 0xff, 5, 0xc6, 0xff, 0xff, 0x9f, 0xb3, 0xff, 0xff
	.byte 0xa8, 0xe0, 0xff, 0xff, 0xa2, 0x81, 0xff, 0xff, 0xf0, 0xb8, 0xff, 0xff, 0x26, 0xd6, 0xff, 0xff, 0x97, 0xce, 0xff, 0xff, 0x25, 0x7c, 0xff, 0xff
	.byte 0x8f, 0xce, 0xff, 0xff, 0xf4, 0xb8, 0xff, 0xff, 0x73, 0x85, 0xff, 0xff, 0xa2, 0xb3, 0xff, 0xff, 0xa7, 0xb3, 0xff, 0xff, 0x94, 0xf5, 0xff, 0xff
	.byte 0x3b, 0xb0, 0xff, 0xff, 0x43, 0xe5, 0xff, 0xff, 0x29, 0x7c, 0xff, 0xff, 0x99, 0xf5, 0xff, 0xff, 0xac, 0xb3, 0xff, 0xff, 0xe9, 0xda, 0xff, 0xff
	.byte 0xb1, 0xb3, 0xff, 0xff, 0xac, 0x76, 0xff, 0xff, 0xbc, 0x8a, 0xff, 0xff, 0x48, 0x92, 0xff, 0xff, 0x40, 0xb0, 0xff, 0xff
	.globl jpt_956D
jpt_956D:
	.byte 0x7f, 0xf7, 0xf2, 0xff, 0xe0, 0xf7, 0xf2, 0xff, 0xaa, 0xf7, 0xf2, 0xff, 0xb0, 0xf7, 0xf2, 0xff, 0x7f, 0xf7, 0xf2, 0xff, 0xc7, 0xf8, 0xf2, 0xff
	.byte 0xc7, 0xf8, 0xf2, 0xff, 0xc7, 0xf8, 0xf2, 0xff, 0xc7, 0xf8, 0xf2, 0xff, 0x62, 0xf8, 0xf2, 0xff, 0xc9, 0xf7, 0xf2, 0xff, 0xa5, 0xf7, 0xf2, 0xff
	.byte 0x7f, 0xf7, 0xf2, 0xff, 0, 0, 0, 0
	.globl data_d9e28
data_d9e28:
	.byte 0xf8, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xf8, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xfe, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
	.byte 0xfc, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xf8, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xf8, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
	.byte 0xf8, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xf8, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xf8, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
	.byte 0xf8, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xfe, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xfc, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
	.byte 0xf8, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
	.globl _ZTSSt9exception
_ZTSSt9exception:
	.asciz "St9exception"
	.globl _ZTSSt13bad_exception
_ZTSSt13bad_exception:
	.asciz "St13bad_exception"
	.globl _ZTSSt20bad_array_new_length
_ZTSSt20bad_array_new_length:
	.asciz "St20bad_array_new_length"
	.globl _ZTSSt9bad_alloc
_ZTSSt9bad_alloc:
	.asciz "St9bad_alloc"
	.globl _ZTSN10__cxxabiv116__shim_type_infoE
_ZTSN10__cxxabiv116__shim_type_infoE:
	.asciz "N10__cxxabiv116__shim_type_infoE"
	.globl _ZTSN10__cxxabiv117__class_type_infoE
_ZTSN10__cxxabiv117__class_type_infoE:
	.asciz "N10__cxxabiv117__class_type_infoE"
	.globl _ZTSN10__cxxabiv117__pbase_type_infoE
_ZTSN10__cxxabiv117__pbase_type_infoE:
	.asciz "N10__cxxabiv117__pbase_type_infoE"
	.globl _ZTSN10__cxxabiv119__pointer_type_infoE
_ZTSN10__cxxabiv119__pointer_type_infoE:
	.asciz "N10__cxxabiv119__pointer_type_infoE"
	.globl _ZTSN10__cxxabiv120__function_type_infoE
_ZTSN10__cxxabiv120__function_type_infoE:
	.asciz "N10__cxxabiv120__function_type_infoE"
	.globl _ZTSN10__cxxabiv129__pointer_to_member_type_infoE
_ZTSN10__cxxabiv129__pointer_to_member_type_infoE:
	.asciz "N10__cxxabiv129__pointer_to_member_type_infoE"
	.zero 7
	.globl data_d9fb8
data_d9fb8:
	.zero 16
	.globl data_d9fc8
data_d9fc8:
	.byte 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
	.globl _ZTSN10__cxxabiv123__fundamental_type_infoE
_ZTSN10__cxxabiv123__fundamental_type_infoE:
	.asciz "N10__cxxabiv123__fundamental_type_infoE"
	.globl _ZTSv
_ZTSv:
	.asciz "v"
	.globl _ZTSPv
_ZTSPv:
	.asciz "Pv"
	.globl _ZTSPKv
_ZTSPKv:
	.asciz "PKv"
	.globl _ZTSDn
_ZTSDn:
	.asciz "Dn"
	.globl _ZTSPDn
_ZTSPDn:
	.asciz "PDn"
	.globl _ZTSPKDn
_ZTSPKDn:
	.asciz "PKDn"
	.globl _ZTSb
_ZTSb:
	.asciz "b"
	.globl _ZTSPb
_ZTSPb:
	.asciz "Pb"
	.globl _ZTSPKb
_ZTSPKb:
	.asciz "PKb"
	.globl _ZTSw
_ZTSw:
	.asciz "w"
	.globl _ZTSPw
_ZTSPw:
	.asciz "Pw"
	.globl _ZTSPKw
_ZTSPKw:
	.asciz "PKw"
	.globl _ZTSc
_ZTSc:
	.asciz "c"
	.globl _ZTSPc
_ZTSPc:
	.asciz "Pc"
	.globl _ZTSPKc
_ZTSPKc:
	.asciz "PKc"
	.globl _ZTSh
_ZTSh:
	.asciz "h"
	.globl _ZTSPh
_ZTSPh:
	.asciz "Ph"
	.globl _ZTSPKh
_ZTSPKh:
	.asciz "PKh"
	.globl _ZTSa
_ZTSa:
	.asciz "a"
	.globl _ZTSPa
_ZTSPa:
	.asciz "Pa"
	.globl _ZTSPKa
_ZTSPKa:
	.asciz "PKa"
	.globl _ZTSs
_ZTSs:
	.asciz "s"
	.globl _ZTSPs
_ZTSPs:
	.asciz "Ps"
	.globl _ZTSPKs
_ZTSPKs:
	.asciz "PKs"
	.globl _ZTSt
_ZTSt:
	.asciz "t"
	.globl _ZTSPt
_ZTSPt:
	.asciz "Pt"
	.globl _ZTSPKt
_ZTSPKt:
	.asciz "PKt"
	.globl _ZTSi
_ZTSi:
	.asciz "i"
	.globl _ZTSPi
_ZTSPi:
	.asciz "Pi"
	.globl _ZTSPKi
_ZTSPKi:
	.asciz "PKi"
	.globl _ZTSj
_ZTSj:
	.asciz "j"
	.globl _ZTSPj
_ZTSPj:
	.asciz "Pj"
	.globl _ZTSPKj
_ZTSPKj:
	.asciz "PKj"
	.globl _ZTSl
_ZTSl:
	.asciz "l"
	.globl _ZTSPl
_ZTSPl:
	.asciz "Pl"
	.globl _ZTSPKl
_ZTSPKl:
	.asciz "PKl"
	.globl _ZTSm
_ZTSm:
	.asciz "m"
	.globl _ZTSPm
_ZTSPm:
	.asciz "Pm"
	.globl _ZTSPKm
_ZTSPKm:
	.asciz "PKm"
	.globl _ZTSx
_ZTSx:
	.asciz "x"
	.globl _ZTSPx
_ZTSPx:
	.asciz "Px"
	.globl _ZTSPKx
_ZTSPKx:
	.asciz "PKx"
	.globl _ZTSy
_ZTSy:
	.asciz "y"
	.globl _ZTSPy
_ZTSPy:
	.asciz "Py"
	.globl _ZTSPKy
_ZTSPKy:
	.asciz "PKy"
	.globl _ZTSn
_ZTSn:
	.asciz "n"
	.globl _ZTSPn
_ZTSPn:
	.asciz "Pn"
	.globl _ZTSPKn
_ZTSPKn:
	.asciz "PKn"
	.globl _ZTSo
_ZTSo:
	.asciz "o"
	.globl _ZTSPo
_ZTSPo:
	.asciz "Po"
	.globl _ZTSPKo
_ZTSPKo:
	.asciz "PKo"
	.globl _ZTSDh
_ZTSDh:
	.asciz "Dh"
	.globl _ZTSPDh
_ZTSPDh:
	.asciz "PDh"
	.globl _ZTSPKDh
_ZTSPKDh:
	.asciz "PKDh"
	.globl _ZTSf
_ZTSf:
	.asciz "f"
	.globl _ZTSPf
_ZTSPf:
	.asciz "Pf"
	.globl _ZTSPKf
_ZTSPKf:
	.asciz "PKf"
	.globl _ZTSd
_ZTSd:
	.asciz "d"
	.globl _ZTSPd
_ZTSPd:
	.asciz "Pd"
	.globl _ZTSPKd
_ZTSPKd:
	.asciz "PKd"
	.globl _ZTSe
_ZTSe:
	.asciz "e"
	.globl _ZTSPe
_ZTSPe:
	.asciz "Pe"
	.globl _ZTSPKe
_ZTSPKe:
	.asciz "PKe"
	.globl _ZTSg
_ZTSg:
	.asciz "g"
	.globl _ZTSPg
_ZTSPg:
	.asciz "Pg"
	.globl _ZTSPKg
_ZTSPKg:
	.asciz "PKg"
	.globl _ZTSDu
_ZTSDu:
	.asciz "Du"
	.globl _ZTSPDu
_ZTSPDu:
	.asciz "PDu"
	.globl _ZTSPKDu
_ZTSPKDu:
	.asciz "PKDu"
	.globl _ZTSDs
_ZTSDs:
	.asciz "Ds"
	.globl _ZTSPDs
_ZTSPDs:
	.asciz "PDs"
	.globl _ZTSPKDs
_ZTSPKDs:
	.asciz "PKDs"
	.globl _ZTSDi
_ZTSDi:
	.asciz "Di"
	.globl _ZTSPDi
_ZTSPDi:
	.asciz "PDi"
	.globl _ZTSPKDi
_ZTSPKDi:
	.asciz "PKDi"
	.globl _ZTSN10__cxxabiv117__array_type_infoE
_ZTSN10__cxxabiv117__array_type_infoE:
	.asciz "N10__cxxabiv117__array_type_infoE"
	.globl _ZTSN10__cxxabiv116__enum_type_infoE
_ZTSN10__cxxabiv116__enum_type_infoE:
	.asciz "N10__cxxabiv116__enum_type_infoE"
	.globl _ZTSN10__cxxabiv120__si_class_type_infoE
_ZTSN10__cxxabiv120__si_class_type_infoE:
	.asciz "N10__cxxabiv120__si_class_type_infoE"
	.globl _ZTSN10__cxxabiv121__vmi_class_type_infoE
_ZTSN10__cxxabiv121__vmi_class_type_infoE:
	.asciz "N10__cxxabiv121__vmi_class_type_infoE"
	.globl _ZTSSt9type_info
_ZTSSt9type_info:
	.asciz "St9type_info"
	.globl _ZTSSt8bad_cast
_ZTSSt8bad_cast:
	.asciz "St8bad_cast"
	.globl _ZTSSt10bad_typeid
_ZTSSt10bad_typeid:
	.asciz "St10bad_typeid"
	.zero 2
	.globl jpt_B364
jpt_B364:
	.byte 0xc6, 0x11, 0xf3, 0xff, 1, 0x16, 0xf3, 0xff, 0x84, 0x15, 0xf3, 0xff, 0xcf, 0x15, 0xf3, 0xff, 0xbc, 0x14, 0xf3, 0xff, 0xb0, 0x16, 0xf3, 0xff
	.byte 0x2d, 0x17, 0xf3, 0xff, 0xe8, 0x15, 0xf3, 0xff, 0x78, 0x17, 0xf3, 0xff, 0x39, 0x15, 0xf3, 0xff, 0x5f, 0x17, 0xf3, 0xff, 0x71, 0x14, 0xf3, 0xff
	.byte 0x20, 0x15, 0xf3, 0xff, 0x14, 0x17, 0xf3, 0xff, 0, 0x14, 0xf3, 0xff, 0x9d, 0x15, 0xf3, 0xff, 0xbb, 0x13, 0xf3, 0xff, 0x33, 0x16, 0xf3, 0xff
	.byte 0x46, 0x17, 0xf3, 0xff, 0x3a, 0x18, 0xf3, 0xff, 0x7e, 0x16, 0xf3, 0xff, 0xfb, 0x16, 0xf3, 0xff, 0xef, 0x17, 0xf3, 0xff, 0x9e, 0x18, 0xf3, 0xff
	.byte 0x6b, 0x15, 0xf3, 0xff, 0x52, 0x15, 0xf3, 0xff, 2, 0x19, 0xf3, 0xff, 0x89, 0x13, 0xf3, 0xff, 0xb7, 0x18, 0xf3, 0xff, 0xd0, 0x18, 0xf3, 0xff
	.byte 0x8b, 0x17, 0xf3, 0xff, 0x1a, 0x16, 0xf3, 0xff, 0xa4, 0x17, 0xf3, 0xff, 0x19, 0x14, 0xf3, 0xff, 0xa2, 0x13, 0xf3, 0xff, 0x3e, 0x13, 0xf3, 0xff
	.byte 0x57, 0x13, 0xf3, 0xff, 0xc7, 0x12, 0xf3, 0xff, 0xe9, 0x18, 0xf3, 0xff, 0x21, 0x18, 0xf3, 0xff, 0xd5, 0x14, 0xf3, 0xff, 0x4c, 0x16, 0xf3, 0xff
	.byte 0x6c, 0x18, 0xf3, 0xff, 0x69, 0x12, 0xf3, 0xff, 0xe7, 0x13, 0xf3, 0xff, 0xbd, 0x17, 0xf3, 0xff, 0x7f, 0x19, 0xf3, 0xff, 0xf9, 0x12, 0xf3, 0xff
	.byte 0x2c, 0x14, 0xf3, 0xff, 0xa3, 0x14, 0xf3, 0xff, 0x50, 0x12, 0xf3, 0xff, 0xdd, 0x19, 0xf3, 0xff, 0x66, 0x19, 0xf3, 0xff, 0xe0, 0x12, 0xf3, 0xff
	.byte 0x1b, 0x19, 0xf3, 0xff, 0x4d, 0x19, 0xf3, 0xff, 0xc, 0x13, 0xf3, 0xff, 0x53, 0x18, 0xf3, 0xff, 0x3f, 0x14, 0xf3, 0xff, 0x85, 0x18, 0xf3, 0xff
	.byte 0xee, 0x14, 0xf3, 0xff, 0x97, 0x16, 0xf3, 0xff, 0xe2, 0x16, 0xf3, 0xff, 0xb6, 0x15, 0xf3, 0xff, 7, 0x15, 0xf3, 0xff, 0xc9, 0x16, 0xf3, 0xff
	.byte 0x82, 0x12, 0xf3, 0xff, 0xd4, 0x13, 0xf3, 0xff, 3, 0x1a, 0xf3, 0xff, 0x70, 0x13, 0xf3, 0xff, 0x24, 0x12, 0xf3, 0xff, 0xae, 0x12, 0xf3, 0xff
	.byte 0x34, 0x19, 0xf3, 0xff, 0x98, 0x19, 0xf3, 0xff, 0xc4, 0x19, 0xf3, 0xff, 0x25, 0x13, 0xf3, 0xff, 0x65, 0x16, 0xf3, 0xff, 0x3d, 0x12, 0xf3, 0xff
	.byte 0xf0, 0x19, 0xf3, 0xff, 0x11, 0x12, 0xf3, 0xff, 0x9b, 0x12, 0xf3, 0xff, 0x8a, 0x14, 0xf3, 0xff, 0x58, 0x14, 0xf3, 0xff, 0xf8, 0x11, 0xf3, 0xff
	.byte 0xdf, 0x11, 0xf3, 0xff, 0xd6, 0x17, 0xf3, 0xff, 8, 0x18, 0xf3, 0xff, 0xab, 0x19, 0xf3, 0xff
	.globl jpt_10239
jpt_10239:
	.byte 0x3b, 0x5f, 0xf3, 0xff, 0xbf, 0x5f, 0xf3, 0xff, 0x7d, 0x5f, 0xf3, 0xff, 0x9e, 0x5f, 0xf3, 0xff, 0x5c, 0x5f, 0xf3, 0xff, 0xe0, 0x5f, 0xf3, 0xff
	.globl jpt_10A3D
jpt_10A3D:
	.byte 0x27, 0x67, 0xf3, 0xff, 0x29, 0x68, 0xf3, 0xff, 0xd9, 0x67, 0xf3, 0xff, 1, 0x68, 0xf3, 0xff, 0x9d, 0x67, 0xf3, 0xff, 0x49, 0x68, 0xf3, 0xff
	.byte 0x6b, 0x68, 0xf3, 0xff, 0x15, 0x68, 0xf3, 0xff, 0x9e, 0x68, 0xf3, 0xff, 0xc5, 0x67, 0xf3, 0xff, 0x8d, 0x68, 0xf3, 0xff, 0x89, 0x67, 0xf3, 0xff
	.byte 0xb1, 0x67, 0xf3, 0xff, 0x5a, 0x68, 0xf3, 0xff, 0x75, 0x67, 0xf3, 0xff, 0xed, 0x67, 0xf3, 0xff, 0x61, 0x67, 0xf3, 0xff, 0x38, 0x68, 0xf3, 0xff
	.byte 0x7c, 0x68, 0xf3, 0xff, 0xaf, 0x68, 0xf3, 0xff
	.globl jpt_12DCE
jpt_12DCE:
	.byte 0x68, 0x8a, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff, 0xc7, 0x91, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff
	.byte 0x44, 0x8d, 0xf3, 0xff, 0x6b, 0x91, 0xf3, 0xff, 0x9c, 0x92, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff
	.byte 0x44, 0x8d, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff
	.byte 0xc2, 0x92, 0xf3, 0xff, 0x9a, 0x91, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff, 0x3f, 0x92, 0xf3, 0xff, 0x69, 0x92, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff
	.byte 0x44, 0x8d, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff
	.byte 0x44, 0x8d, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff, 0x44, 0x8d, 0xf3, 0xff, 0xeb, 0x92, 0xf3, 0xff
	.globl jpt_139EC
jpt_139EC:
	.byte 0x6f, 0x9c, 0xf3, 0xff, 0x88, 0xa3, 0xf3, 0xff, 0xa2, 0x9e, 0xf3, 0xff, 0x68, 0xa0, 0xf3, 0xff, 0x88, 0xa3, 0xf3, 0xff, 0x94, 0xa0, 0xf3, 0xff
	.byte 0xce, 0x9e, 0xf3, 0xff, 0x88, 0xa3, 0xf3, 0xff, 0x88, 0xa3, 0xf3, 0xff, 0x88, 0xa3, 0xf3, 0xff, 0xfa, 0x95, 0xf3, 0xff, 0x88, 0xa3, 0xf3, 0xff
	.byte 0x69, 0xa1, 0xf3, 0xff, 0x88, 0xa3, 0xf3, 0xff, 0xfa, 0x9e, 0xf3, 0xff, 0x3d, 0xa1, 0xf3, 0xff, 0x88, 0xa3, 0xf3, 0xff, 0x44, 0xa4, 0xf3, 0xff
	.byte 0x74, 0xa3, 0xf3, 0xff, 0xb, 0xa0, 0xf3, 0xff, 0xf9, 0x9d, 0xf3, 0xff, 0xfa, 0x95, 0xf3, 0xff, 0x88, 0xa3, 0xf3, 0xff, 0x88, 0xa3, 0xf3, 0xff
	.byte 0x88, 0xa3, 0xf3, 0xff, 0x88, 0xa3, 0xf3, 0xff, 0x88, 0xa3, 0xf3, 0xff, 0x88, 0xa3, 0xf3, 0xff, 0x88, 0xa3, 0xf3, 0xff, 0x88, 0xa3, 0xf3, 0xff
	.byte 0x88, 0xa3, 0xf3, 0xff, 0x88, 0xa3, 0xf3, 0xff, 0x8d, 0x99, 0xf3, 0xff, 0x17, 0xa5, 0xf3, 0xff, 0x1b, 0x9a, 0xf3, 0xff, 0xb3, 0xa5, 0xf3, 0xff
	.byte 0x45, 0x9b, 0xf3, 0xff, 0xae, 0xa1, 0xf3, 0xff, 0xf1, 0x98, 0xf3, 0xff, 0xe1, 0x9b, 0xf3, 0xff, 0xa1, 0xa0, 0xf3, 0xff, 6, 0x9e, 0xf3, 0xff
	.byte 0x88, 0xa3, 0xf3, 0xff, 0x4a, 0xa2, 0xf3, 0xff, 0xd9, 0x9c, 0xf3, 0xff, 0x55, 0x98, 0xf3, 0xff, 0xb9, 0x97, 0xf3, 0xff, 0x88, 0xa3, 0xf3, 0xff
	.byte 0x88, 0xa3, 0xf3, 0xff, 0x75, 0x9d, 0xf3, 0xff, 0x21, 0x9f, 0xf3, 0xff, 0xd8, 0xa2, 0xf3, 0xff, 0xaf, 0x9f, 0xf3, 0xff, 0x9d, 0x96, 0xf3, 0xff
	.byte 0xa9, 0x9a, 0xf3, 0xff, 0x7b, 0xa4, 0xf3, 0xff, 1, 0x96, 0xf3, 0xff, 0x2b, 0x97, 0xf3, 0xff
	.globl jpt_14486
jpt_14486:
	.byte 0x67, 0xa7, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0x77, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff
	.byte 0xc4, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0xf6, 0xa6, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff
	.byte 0xc4, 0xa8, 0xf3, 0xff, 0xac, 0x9f, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff
	.byte 0x5a, 0xa7, 0xf3, 0xff, 0x67, 0xa7, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff
	.byte 0xc4, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff
	.byte 0xc4, 0xa8, 0xf3, 0xff, 0x1e, 0xa9, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0x66, 0xa9, 0xf3, 0xff, 0xfa, 0xa8, 0xf3, 0xff, 0x53, 0xa8, 0xf3, 0xff
	.byte 0xd3, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0xed, 0xa8, 0xf3, 0xff, 0xe0, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0xf6, 0xa6, 0xf3, 0xff
	.byte 0xc4, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff, 0x73, 0xa9, 0xf3, 0xff, 0xac, 0x9f, 0xf3, 0xff, 0x26, 0xa8, 0xf3, 0xff, 0xc4, 0xa8, 0xf3, 0xff
	.byte 0xc4, 0xa8, 0xf3, 0xff, 0x42, 0xa9, 0xf3, 0xff, 0x5a, 0xa7, 0xf3, 0xff, 0xf5, 0xa7, 0xf3, 0xff, 0x19, 0xa8, 0xf3, 0xff, 0xac, 0x9f, 0xf3, 0xff
	.byte 0xac, 0x9f, 0xf3, 0xff
	.globl jpt_15308
jpt_15308:
	.byte 0x52, 0xad, 0xf3, 0xff, 0x8a, 0xad, 0xf3, 0xff, 0x8a, 0xad, 0xf3, 0xff, 0x8a, 0xad, 0xf3, 0xff, 0x8a, 0xad, 0xf3, 0xff, 0x2c, 0xaf, 0xf3, 0xff
	.byte 0x8a, 0xad, 0xf3, 0xff, 0x8a, 0xad, 0xf3, 0xff, 0x8a, 0xad, 0xf3, 0xff, 0x8a, 0xad, 0xf3, 0xff, 0x8a, 0xad, 0xf3, 0xff, 0x8a, 0xad, 0xf3, 0xff
	.byte 0x8a, 0xad, 0xf3, 0xff, 0x8a, 0xad, 0xf3, 0xff, 0x8a, 0xad, 0xf3, 0xff, 0x77, 0xae, 0xf3, 0xff, 0xa, 0xb0, 0xf3, 0xff
	.globl jpt_158AE
jpt_158AE:
	.byte 0xb4, 0xb2, 0xf3, 0xff, 0xa7, 0xb4, 0xf3, 0xff, 0x91, 0xb4, 0xf3, 0xff, 0x91, 0xb4, 0xf3, 0xff, 0x91, 0xb4, 0xf3, 0xff, 0x8d, 0xb3, 0xf3, 0xff
	.byte 0x91, 0xb4, 0xf3, 0xff, 0xda, 0xb4, 0xf3, 0xff
	.globl jpt_18235
jpt_18235:
	.byte 8, 0xdd, 0xf3, 0xff, 0x1b, 0xdc, 0xf3, 0xff, 0x5f, 0xdc, 0xf3, 0xff, 0xee, 0xdc, 0xf3, 0xff, 0x5f, 0xdc, 0xf3, 0xff, 0x5f, 0xdc, 0xf3, 0xff
	.byte 0x5f, 0xdc, 0xf3, 0xff, 0x5f, 0xdc, 0xf3, 0xff, 0xfc, 0xdc, 0xf3, 0xff, 0x5f, 0xdc, 0xf3, 0xff, 0x5f, 0xdc, 0xf3, 0xff, 0x5f, 0xdc, 0xf3, 0xff
	.byte 0x5f, 0xdc, 0xf3, 0xff, 0x5f, 0xdc, 0xf3, 0xff, 3, 0xdd, 0xf3, 0xff, 0x5f, 0xdc, 0xf3, 0xff, 0x5f, 0xdc, 0xf3, 0xff, 0x5f, 0xdc, 0xf3, 0xff
	.byte 0xf5, 0xdc, 0xf3, 0xff
	.globl jpt_1924A
jpt_1924A:
	.byte 0xe4, 0xeb, 0xf3, 0xff, 0xff, 0xf0, 0xf3, 0xff, 0x6b, 0xef, 0xf3, 0xff, 0xc7, 0xef, 0xf3, 0xff, 0x8c, 0xee, 0xf3, 0xff, 0x5f, 0xf1, 0xf3, 0xff
	.byte 0x48, 0xf2, 0xf3, 0xff, 0x17, 0xf0, 0xf3, 0xff, 0xb, 0xf3, 0xf3, 0xff, 2, 0xef, 0xf3, 0xff, 0xac, 0xe8, 0xf3, 0xff, 0x38, 0xee, 0xf3, 0xff
	.byte 0xe0, 0xee, 0xf3, 0xff
	.globl jpt_1A910
jpt_1A910:
	.byte 0x76, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0x1b, 6, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff
	.byte 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff
	.byte 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff
	.byte 0xb8, 2, 0xf4, 0xff, 0x2d, 0xb, 0xf4, 0xff, 0xbe, 5, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff
	.byte 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff
	.byte 4, 5, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0x94, 5, 0xf4, 0xff, 0x82, 6, 0xf4, 0xff, 0xcc, 6, 0xf4, 0xff, 0x43, 9, 0xf4, 0xff
	.byte 0xe, 7, 0xf4, 0xff, 0xa7, 3, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0xa9, 5, 0xf4, 0xff, 0x6d, 5, 0xf4, 0xff, 0x97, 3, 0xf4, 0xff
	.byte 0xb8, 2, 0xf4, 0xff, 0xe1, 6, 0xf4, 0xff, 0xf9, 6, 0xf4, 0xff, 0x4e, 0xb, 0xf4, 0xff, 0x3c, 0xb, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff
	.byte 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0x6d, 3, 0xf4, 0xff, 0x7f, 5, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff, 0xb8, 2, 0xf4, 0xff
	.byte 0x60, 0xb, 0xf4, 0xff, 0x82, 3, 0xf4, 0xff, 0x58, 5, 0xf4, 0xff
	.globl int_da780
int_da780:
	.long 0x1010101
	.globl int_da784
int_da784:
	.long 0x11c8f9c3
	.globl int_da788
int_da788:
	.long 0x1010000
	.globl int_da78c
int_da78c:
	.long 9
	.globl int_da790
int_da790:
	.long 0x3f47ae14
	.globl int_da794
int_da794:
	.long 0x4f000000
	.globl int_da798
int_da798:
	.long 0xff
	.globl int_da79c
int_da79c:
	.long 0xf0b0703
	.globl int_da7a0
int_da7a0:
	.long 0x3f800000
	.globl int_da7a4
int_da7a4:
	.long 0x1000000
	.globl int_da7a8
int_da7a8:
	.long 0x200
	.globl int_da7ac
int_da7ac:
	.long 0xd090501
	.globl int_da7b0
int_da7b0:
	.long 0xc0000000
	.globl int_da7b4
int_da7b4:
	.long 0x437e8000
	.globl int_da7b8
int_da7b8:
	.long 0xe09ee565
	.globl int_da7bc
int_da7bc:
	.long 0xf9c31a9d
	.globl int_da7c0
int_da7c0:
	.long 0xbf800000
	.globl int_da7c4
int_da7c4:
	.long 0x41f00000
	.globl int_da7c8
int_da7c8:
	.long 0x3f000000
	.globl int_da7cc
int_da7cc:
	.long 0xeb1a08a9
	.globl int_da7d0
int_da7d0:
	.long 2
	.globl int_da7d4
int_da7d4:
	.long 0x40000000
	.globl int_da7d8
int_da7d8:
	.long 3
	.globl int_da7dc
int_da7dc:
	.long 0x5f000000
	.globl int_da7e0
int_da7e0:
	.long 0x80000000
	.globl int_da7e4
int_da7e4:
	.long 0x45f70800
	.globl int_da7e8
int_da7e8:
	.long 0x41f80000
	.globl int_da7ec
int_da7ec:
	.long 0xe9cf12d0
	.globl int_da7f0
int_da7f0:
	.long 0x1fffff
	.globl int_da7f4
int_da7f4:
	.long 0x8a914e8
	.globl int_da7f8
int_da7f8:
	.long 0x42fe0000
	.globl int_da7fc
int_da7fc:
	.long 0x1f
	.globl int_da800
int_da800:
	.long 0x467b0400
	.globl int_da804
int_da804:
	.long 1
	.globl int_da808
int_da808:
	.long 0x11c8e09e
	.globl int_da80c
int_da80c:
	.long 0xc080400
	.globl int_da810
int_da810:
	.long 0x7149f2ca
	.globl int_da814
int_da814:
	.long 0x20
	.globl int_da818
int_da818:
	.long 0xc0400000
	.globl int_da81c
int_da81c:
	.long 0x3d800000
	.globl int_da820
int_da820:
	.long 0x437f0000
	.globl int_da824
int_da824:
	.long 8
	.globl int_da828
int_da828:
	.long 0x3f13b646
	.globl int_da82c
int_da82c:
	.long 0x3c800000
	.globl int_da830
int_da830:
	.long 0x40400000
	.globl int_da834
int_da834:
	.long 0x12d0046b
	.globl int_da838
int_da838:
	.long 0x40490fdb
	.globl int_da83c
int_da83c:
	.long 0x38d1b717
	.globl int_da840
int_da840:
	.long 0xfffffffe
	.globl int_da844
int_da844:
	.long 0x427c0000
	.globl int_da848
int_da848:
	.long 0xe0a0602
	.globl int_da84c
int_da84c:
	.long 0x6040200
	.globl int_da850
int_da850:
	.long 0xffffffd0
	.globl int_da854
int_da854:
	.ascii "_p\2110"
	.globl byte_da858
byte_da858:
	.byte 0xa9
	.globl byte_da859
byte_da859:
	.byte 0xa9
	.globl byte_da85a
byte_da85a:
	.byte 0xa9, 0
	.globl jpt_24501
jpt_24501:
	.byte 0x42, 0x9d, 0xf4, 0xff, 0xec, 0x9c, 0xf4, 0xff, 0x23, 0x9d, 0xf4, 0xff, 9, 0x9d, 0xf4, 0xff, 0xfb, 0x9c, 0xf4, 0xff, 0x17, 0x9d, 0xf4, 0xff
	.globl jpt_24641
jpt_24641:
	.byte 0xcf, 0x9d, 0xf4, 0xff, 6, 0x9e, 0xf4, 0xff, 0xea, 0x9d, 0xf4, 0xff, 0xf8, 0x9d, 0xf4, 0xff, 0xdc, 0x9d, 0xf4, 0xff, 0x13, 0x9e, 0xf4, 0xff
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle11SpecialNameE
_ZTSN12_GLOBAL__N_116itanium_demangle11SpecialNameE:
	.asciz "N12_GLOBAL__N_116itanium_demangle11SpecialNameE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle4NodeE
_ZTSN12_GLOBAL__N_116itanium_demangle4NodeE:
	.asciz "N12_GLOBAL__N_116itanium_demangle4NodeE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle21CtorVtableSpecialNameE
_ZTSN12_GLOBAL__N_116itanium_demangle21CtorVtableSpecialNameE:
	.asciz "N12_GLOBAL__N_116itanium_demangle21CtorVtableSpecialNameE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle8NameTypeE
_ZTSN12_GLOBAL__N_116itanium_demangle8NameTypeE:
	.asciz "N12_GLOBAL__N_116itanium_demangle8NameTypeE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle10ModuleNameE
_ZTSN12_GLOBAL__N_116itanium_demangle10ModuleNameE:
	.asciz "N12_GLOBAL__N_116itanium_demangle10ModuleNameE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle24ForwardTemplateReferenceE
_ZTSN12_GLOBAL__N_116itanium_demangle24ForwardTemplateReferenceE:
	.asciz "N12_GLOBAL__N_116itanium_demangle24ForwardTemplateReferenceE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle10BinaryExprE
_ZTSN12_GLOBAL__N_116itanium_demangle10BinaryExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle10BinaryExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle10PrefixExprE
_ZTSN12_GLOBAL__N_116itanium_demangle10PrefixExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle10PrefixExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle11PostfixExprE
_ZTSN12_GLOBAL__N_116itanium_demangle11PostfixExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle11PostfixExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle18ArraySubscriptExprE
_ZTSN12_GLOBAL__N_116itanium_demangle18ArraySubscriptExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle18ArraySubscriptExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle10MemberExprE
_ZTSN12_GLOBAL__N_116itanium_demangle10MemberExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle10MemberExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle7NewExprE
_ZTSN12_GLOBAL__N_116itanium_demangle7NewExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle7NewExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle10DeleteExprE
_ZTSN12_GLOBAL__N_116itanium_demangle10DeleteExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle10DeleteExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle8CallExprE
_ZTSN12_GLOBAL__N_116itanium_demangle8CallExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle8CallExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle14ConversionExprE
_ZTSN12_GLOBAL__N_116itanium_demangle14ConversionExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle14ConversionExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle15ConditionalExprE
_ZTSN12_GLOBAL__N_116itanium_demangle15ConditionalExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle15ConditionalExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle8CastExprE
_ZTSN12_GLOBAL__N_116itanium_demangle8CastExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle8CastExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle13EnclosingExprE
_ZTSN12_GLOBAL__N_116itanium_demangle13EnclosingExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle13EnclosingExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle14IntegerLiteralE
_ZTSN12_GLOBAL__N_116itanium_demangle14IntegerLiteralE:
	.asciz "N12_GLOBAL__N_116itanium_demangle14IntegerLiteralE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle8BoolExprE
_ZTSN12_GLOBAL__N_116itanium_demangle8BoolExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle8BoolExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIfEE
_ZTSN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIfEE:
	.asciz "N12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIfEE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIdEE
_ZTSN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIdEE:
	.asciz "N12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIdEE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIeEE
_ZTSN12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIeEE:
	.asciz "N12_GLOBAL__N_116itanium_demangle16FloatLiteralImplIeEE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle13StringLiteralE
_ZTSN12_GLOBAL__N_116itanium_demangle13StringLiteralE:
	.asciz "N12_GLOBAL__N_116itanium_demangle13StringLiteralE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle15UnnamedTypeNameE
_ZTSN12_GLOBAL__N_116itanium_demangle15UnnamedTypeNameE:
	.asciz "N12_GLOBAL__N_116itanium_demangle15UnnamedTypeNameE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle26SyntheticTemplateParamNameE
_ZTSN12_GLOBAL__N_116itanium_demangle26SyntheticTemplateParamNameE:
	.asciz "N12_GLOBAL__N_116itanium_demangle26SyntheticTemplateParamNameE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle21TypeTemplateParamDeclE
_ZTSN12_GLOBAL__N_116itanium_demangle21TypeTemplateParamDeclE:
	.asciz "N12_GLOBAL__N_116itanium_demangle21TypeTemplateParamDeclE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle32ConstrainedTypeTemplateParamDeclE
_ZTSN12_GLOBAL__N_116itanium_demangle32ConstrainedTypeTemplateParamDeclE:
	.asciz "N12_GLOBAL__N_116itanium_demangle32ConstrainedTypeTemplateParamDeclE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle24NonTypeTemplateParamDeclE
_ZTSN12_GLOBAL__N_116itanium_demangle24NonTypeTemplateParamDeclE:
	.asciz "N12_GLOBAL__N_116itanium_demangle24NonTypeTemplateParamDeclE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle25TemplateTemplateParamDeclE
_ZTSN12_GLOBAL__N_116itanium_demangle25TemplateTemplateParamDeclE:
	.asciz "N12_GLOBAL__N_116itanium_demangle25TemplateTemplateParamDeclE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle21TemplateParamPackDeclE
_ZTSN12_GLOBAL__N_116itanium_demangle21TemplateParamPackDeclE:
	.asciz "N12_GLOBAL__N_116itanium_demangle21TemplateParamPackDeclE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle15ClosureTypeNameE
_ZTSN12_GLOBAL__N_116itanium_demangle15ClosureTypeNameE:
	.asciz "N12_GLOBAL__N_116itanium_demangle15ClosureTypeNameE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle10LambdaExprE
_ZTSN12_GLOBAL__N_116itanium_demangle10LambdaExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle10LambdaExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle11EnumLiteralE
_ZTSN12_GLOBAL__N_116itanium_demangle11EnumLiteralE:
	.asciz "N12_GLOBAL__N_116itanium_demangle11EnumLiteralE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle13FunctionParamE
_ZTSN12_GLOBAL__N_116itanium_demangle13FunctionParamE:
	.asciz "N12_GLOBAL__N_116itanium_demangle13FunctionParamE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle8FoldExprE
_ZTSN12_GLOBAL__N_116itanium_demangle8FoldExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle8FoldExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle22ParameterPackExpansionE
_ZTSN12_GLOBAL__N_116itanium_demangle22ParameterPackExpansionE:
	.asciz "N12_GLOBAL__N_116itanium_demangle22ParameterPackExpansionE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle10BracedExprE
_ZTSN12_GLOBAL__N_116itanium_demangle10BracedExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle10BracedExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle15BracedRangeExprE
_ZTSN12_GLOBAL__N_116itanium_demangle15BracedRangeExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle15BracedRangeExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle12InitListExprE
_ZTSN12_GLOBAL__N_116itanium_demangle12InitListExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle12InitListExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle29PointerToMemberConversionExprE
_ZTSN12_GLOBAL__N_116itanium_demangle29PointerToMemberConversionExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle29PointerToMemberConversionExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle15ExprRequirementE
_ZTSN12_GLOBAL__N_116itanium_demangle15ExprRequirementE:
	.asciz "N12_GLOBAL__N_116itanium_demangle15ExprRequirementE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle15TypeRequirementE
_ZTSN12_GLOBAL__N_116itanium_demangle15TypeRequirementE:
	.asciz "N12_GLOBAL__N_116itanium_demangle15TypeRequirementE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle17NestedRequirementE
_ZTSN12_GLOBAL__N_116itanium_demangle17NestedRequirementE:
	.asciz "N12_GLOBAL__N_116itanium_demangle17NestedRequirementE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle12RequiresExprE
_ZTSN12_GLOBAL__N_116itanium_demangle12RequiresExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle12RequiresExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle13SubobjectExprE
_ZTSN12_GLOBAL__N_116itanium_demangle13SubobjectExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle13SubobjectExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle19SizeofParamPackExprE
_ZTSN12_GLOBAL__N_116itanium_demangle19SizeofParamPackExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle19SizeofParamPackExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle13NodeArrayNodeE
_ZTSN12_GLOBAL__N_116itanium_demangle13NodeArrayNodeE:
	.asciz "N12_GLOBAL__N_116itanium_demangle13NodeArrayNodeE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle9ThrowExprE
_ZTSN12_GLOBAL__N_116itanium_demangle9ThrowExprE:
	.asciz "N12_GLOBAL__N_116itanium_demangle9ThrowExprE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle13QualifiedNameE
_ZTSN12_GLOBAL__N_116itanium_demangle13QualifiedNameE:
	.asciz "N12_GLOBAL__N_116itanium_demangle13QualifiedNameE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle8DtorNameE
_ZTSN12_GLOBAL__N_116itanium_demangle8DtorNameE:
	.asciz "N12_GLOBAL__N_116itanium_demangle8DtorNameE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle22ConversionOperatorTypeE
_ZTSN12_GLOBAL__N_116itanium_demangle22ConversionOperatorTypeE:
	.asciz "N12_GLOBAL__N_116itanium_demangle22ConversionOperatorTypeE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle15LiteralOperatorE
_ZTSN12_GLOBAL__N_116itanium_demangle15LiteralOperatorE:
	.asciz "N12_GLOBAL__N_116itanium_demangle15LiteralOperatorE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle19GlobalQualifiedNameE
_ZTSN12_GLOBAL__N_116itanium_demangle19GlobalQualifiedNameE:
	.asciz "N12_GLOBAL__N_116itanium_demangle19GlobalQualifiedNameE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle19SpecialSubstitutionE
_ZTSN12_GLOBAL__N_116itanium_demangle19SpecialSubstitutionE:
	.asciz "N12_GLOBAL__N_116itanium_demangle19SpecialSubstitutionE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle27ExpandedSpecialSubstitutionE
_ZTSN12_GLOBAL__N_116itanium_demangle27ExpandedSpecialSubstitutionE:
	.asciz "N12_GLOBAL__N_116itanium_demangle27ExpandedSpecialSubstitutionE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle10AbiTagAttrE
_ZTSN12_GLOBAL__N_116itanium_demangle10AbiTagAttrE:
	.asciz "N12_GLOBAL__N_116itanium_demangle10AbiTagAttrE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle21StructuredBindingNameE
_ZTSN12_GLOBAL__N_116itanium_demangle21StructuredBindingNameE:
	.asciz "N12_GLOBAL__N_116itanium_demangle21StructuredBindingNameE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle12CtorDtorNameE
_ZTSN12_GLOBAL__N_116itanium_demangle12CtorDtorNameE:
	.asciz "N12_GLOBAL__N_116itanium_demangle12CtorDtorNameE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle12ModuleEntityE
_ZTSN12_GLOBAL__N_116itanium_demangle12ModuleEntityE:
	.asciz "N12_GLOBAL__N_116itanium_demangle12ModuleEntityE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle20MemberLikeFriendNameE
_ZTSN12_GLOBAL__N_116itanium_demangle20MemberLikeFriendNameE:
	.asciz "N12_GLOBAL__N_116itanium_demangle20MemberLikeFriendNameE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle10NestedNameE
_ZTSN12_GLOBAL__N_116itanium_demangle10NestedNameE:
	.asciz "N12_GLOBAL__N_116itanium_demangle10NestedNameE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle9LocalNameE
_ZTSN12_GLOBAL__N_116itanium_demangle9LocalNameE:
	.asciz "N12_GLOBAL__N_116itanium_demangle9LocalNameE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle13ParameterPackE
_ZTSN12_GLOBAL__N_116itanium_demangle13ParameterPackE:
	.asciz "N12_GLOBAL__N_116itanium_demangle13ParameterPackE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle12TemplateArgsE
_ZTSN12_GLOBAL__N_116itanium_demangle12TemplateArgsE:
	.asciz "N12_GLOBAL__N_116itanium_demangle12TemplateArgsE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle20NameWithTemplateArgsE
_ZTSN12_GLOBAL__N_116itanium_demangle20NameWithTemplateArgsE:
	.asciz "N12_GLOBAL__N_116itanium_demangle20NameWithTemplateArgsE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle20TemplateArgumentPackE
_ZTSN12_GLOBAL__N_116itanium_demangle20TemplateArgumentPackE:
	.asciz "N12_GLOBAL__N_116itanium_demangle20TemplateArgumentPackE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle25TemplateParamQualifiedArgE
_ZTSN12_GLOBAL__N_116itanium_demangle25TemplateParamQualifiedArgE:
	.asciz "N12_GLOBAL__N_116itanium_demangle25TemplateParamQualifiedArgE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle12EnableIfAttrE
_ZTSN12_GLOBAL__N_116itanium_demangle12EnableIfAttrE:
	.asciz "N12_GLOBAL__N_116itanium_demangle12EnableIfAttrE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle23ExplicitObjectParameterE
_ZTSN12_GLOBAL__N_116itanium_demangle23ExplicitObjectParameterE:
	.asciz "N12_GLOBAL__N_116itanium_demangle23ExplicitObjectParameterE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle16FunctionEncodingE
_ZTSN12_GLOBAL__N_116itanium_demangle16FunctionEncodingE:
	.asciz "N12_GLOBAL__N_116itanium_demangle16FunctionEncodingE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle9DotSuffixE
_ZTSN12_GLOBAL__N_116itanium_demangle9DotSuffixE:
	.asciz "N12_GLOBAL__N_116itanium_demangle9DotSuffixE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle12NoexceptSpecE
_ZTSN12_GLOBAL__N_116itanium_demangle12NoexceptSpecE:
	.asciz "N12_GLOBAL__N_116itanium_demangle12NoexceptSpecE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle20DynamicExceptionSpecE
_ZTSN12_GLOBAL__N_116itanium_demangle20DynamicExceptionSpecE:
	.asciz "N12_GLOBAL__N_116itanium_demangle20DynamicExceptionSpecE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle12FunctionTypeE
_ZTSN12_GLOBAL__N_116itanium_demangle12FunctionTypeE:
	.asciz "N12_GLOBAL__N_116itanium_demangle12FunctionTypeE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle13ObjCProtoNameE
_ZTSN12_GLOBAL__N_116itanium_demangle13ObjCProtoNameE:
	.asciz "N12_GLOBAL__N_116itanium_demangle13ObjCProtoNameE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle17VendorExtQualTypeE
_ZTSN12_GLOBAL__N_116itanium_demangle17VendorExtQualTypeE:
	.asciz "N12_GLOBAL__N_116itanium_demangle17VendorExtQualTypeE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle8QualTypeE
_ZTSN12_GLOBAL__N_116itanium_demangle8QualTypeE:
	.asciz "N12_GLOBAL__N_116itanium_demangle8QualTypeE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle15TransformedTypeE
_ZTSN12_GLOBAL__N_116itanium_demangle15TransformedTypeE:
	.asciz "N12_GLOBAL__N_116itanium_demangle15TransformedTypeE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle12BinaryFPTypeE
_ZTSN12_GLOBAL__N_116itanium_demangle12BinaryFPTypeE:
	.asciz "N12_GLOBAL__N_116itanium_demangle12BinaryFPTypeE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle10BitIntTypeE
_ZTSN12_GLOBAL__N_116itanium_demangle10BitIntTypeE:
	.asciz "N12_GLOBAL__N_116itanium_demangle10BitIntTypeE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle20PostfixQualifiedTypeE
_ZTSN12_GLOBAL__N_116itanium_demangle20PostfixQualifiedTypeE:
	.asciz "N12_GLOBAL__N_116itanium_demangle20PostfixQualifiedTypeE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle15PixelVectorTypeE
_ZTSN12_GLOBAL__N_116itanium_demangle15PixelVectorTypeE:
	.asciz "N12_GLOBAL__N_116itanium_demangle15PixelVectorTypeE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle10VectorTypeE
_ZTSN12_GLOBAL__N_116itanium_demangle10VectorTypeE:
	.asciz "N12_GLOBAL__N_116itanium_demangle10VectorTypeE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle9ArrayTypeE
_ZTSN12_GLOBAL__N_116itanium_demangle9ArrayTypeE:
	.asciz "N12_GLOBAL__N_116itanium_demangle9ArrayTypeE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle19PointerToMemberTypeE
_ZTSN12_GLOBAL__N_116itanium_demangle19PointerToMemberTypeE:
	.asciz "N12_GLOBAL__N_116itanium_demangle19PointerToMemberTypeE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle22ElaboratedTypeSpefTypeE
_ZTSN12_GLOBAL__N_116itanium_demangle22ElaboratedTypeSpefTypeE:
	.asciz "N12_GLOBAL__N_116itanium_demangle22ElaboratedTypeSpefTypeE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle11PointerTypeE
_ZTSN12_GLOBAL__N_116itanium_demangle11PointerTypeE:
	.asciz "N12_GLOBAL__N_116itanium_demangle11PointerTypeE"
	.globl _ZTSN12_GLOBAL__N_116itanium_demangle13ReferenceTypeE
_ZTSN12_GLOBAL__N_116itanium_demangle13ReferenceTypeE:
	.asciz "N12_GLOBAL__N_116itanium_demangle13ReferenceTypeE"
	.zero 1
	.globl text_dba90
text_dba90:
	.byte 9, 0, 0, 0, 0, 0, 0, 0, 0xc, 0, 0, 0, 0, 0, 0, 0, 0xc, 0, 0, 0, 0, 0, 0, 0
	.byte 0xd, 0, 0, 0, 0, 0, 0, 0, 0xd, 0, 0, 0, 0, 0, 0, 0, 0xe, 0, 0, 0, 0, 0, 0, 0
	.globl data_dbac0
data_dbac0:
	.byte 0xa0, 0xae, 0xff, 0xff, 0x12, 0xb8, 0xff, 0xff, 0x12, 0xb8, 0xff, 0xff, 0x2a, 0xcd, 0xff, 0xff, 0x1d, 0xc4, 0xff, 0xff, 0xc9, 0xb1, 0xff, 0xff
	.byte 0, 1
	.globl _ZTSNSt3__112system_errorE
_ZTSNSt3__112system_errorE:
	.asciz "NSt3__112system_errorE"
	.globl _ZTSNSt3__112__do_messageE
_ZTSNSt3__112__do_messageE:
	.asciz "NSt3__112__do_messageE"
	.globl _ZTSNSt3__124__generic_error_categoryE
_ZTSNSt3__124__generic_error_categoryE:
	.asciz "NSt3__124__generic_error_categoryE"
	.globl _ZTSNSt3__123__system_error_categoryE
_ZTSNSt3__123__system_error_categoryE:
	.asciz "NSt3__123__system_error_categoryE"
	.globl _ZTSSt12domain_error
_ZTSSt12domain_error:
	.asciz "St12domain_error"
	.globl _ZTSSt11logic_error
_ZTSSt11logic_error:
	.asciz "St11logic_error"
	.globl _ZTSSt16invalid_argument
_ZTSSt16invalid_argument:
	.asciz "St16invalid_argument"
	.globl _ZTSSt12length_error
_ZTSSt12length_error:
	.asciz "St12length_error"
	.globl _ZTSSt12out_of_range
_ZTSSt12out_of_range:
	.asciz "St12out_of_range"
	.globl _ZTSSt11range_error
_ZTSSt11range_error:
	.asciz "St11range_error"
	.globl _ZTSSt13runtime_error
_ZTSSt13runtime_error:
	.asciz "St13runtime_error"
	.globl _ZTSSt14overflow_error
_ZTSSt14overflow_error:
	.asciz "St14overflow_error"
	.globl _ZTSSt15underflow_error
_ZTSSt15underflow_error:
	.byte 0x53, 0x74, 0x31, 0x35, 0x75, 0x6e, 0x64, 0x65, 0x72, 0x66, 0x6c, 0x6f, 0x77, 0x5f, 0x65, 0x72, 0x72, 0x6f, 0x72, 0, 0, 0, 0xff, 0xff
	.byte 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
	.globl text_dbc00
text_dbc00:
	.byte 0x25, 0, 0x66, 0, 0, 0
	.globl text_dbc06
text_dbc06:
	.byte 0x25, 0, 0x4c, 0, 0x66, 0, 0, 0, 0, 0
	.globl data_dbc10
data_dbc10:
	.byte 0, 0, 0, 0, 0xa, 0, 0, 0, 0x64, 0, 0, 0, 0xe8, 3, 0, 0, 0x10, 0x27, 0, 0, 0xa0, 0x86, 1, 0
	.byte 0x40, 0x42, 0xf, 0, 0x80, 0x96, 0x98, 0, 0, 0xe1, 0xf5, 5, 0, 0xca, 0x9a, 0x3b, 0, 0, 0, 0, 0, 0, 0, 0
	.globl _ZNSt3__16__itoa16__digits_base_10E
_ZNSt3__16__itoa16__digits_base_10E:
	.asciz "00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.zero 7
	.globl data_dbd10
data_dbd10:
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0xa, 0, 0, 0, 0, 0, 0, 0, 0x64, 0, 0, 0, 0, 0, 0, 0
	.byte 0xe8, 3, 0, 0, 0, 0, 0, 0, 0x10, 0x27, 0, 0, 0, 0, 0, 0, 0xa0, 0x86, 1, 0, 0, 0, 0, 0
	.byte 0x40, 0x42, 0xf, 0, 0, 0, 0, 0, 0x80, 0x96, 0x98, 0, 0, 0, 0, 0, 0, 0xe1, 0xf5, 5, 0, 0, 0, 0
	.byte 0, 0xca, 0x9a, 0x3b, 0, 0, 0, 0, 0, 0xe4, 0xb, 0x54, 2, 0, 0, 0, 0, 0xe8, 0x76, 0x48, 0x17, 0, 0, 0
	.byte 0, 0x10, 0xa5, 0xd4, 0xe8, 0, 0, 0, 0, 0xa0, 0x72, 0x4e, 0x18, 9, 0, 0, 0, 0x40, 0x7a, 0x10, 0xf3, 0x5a, 0, 0
	.byte 0, 0x80, 0xc6, 0xa4, 0x7e, 0x8d, 3, 0, 0, 0, 0xc1, 0x6f, 0xf2, 0x86, 0x23, 0, 0, 0, 0x8a, 0x5d, 0x78, 0x45, 0x63, 1
	.byte 0, 0, 0x64, 0xa7, 0xb3, 0xb6, 0xe0, 0xd, 0, 0, 0xe8, 0x89, 4, 0x23, 0xc7, 0x8a
	.globl _ZTSNSt3__114error_categoryE
_ZTSNSt3__114error_categoryE:
	.asciz "NSt3__114error_categoryE"
	.zero 3
	.globl jpt_355E2
jpt_355E2:
	.byte 0x18, 0x98, 0xf5, 0xff, 0xa9, 0x98, 0xf5, 0xff, 0xf4, 0x98, 0xf5, 0xff, 0x65, 0x98, 0xf5, 0xff, 0x18, 0x98, 0xf5, 0xff
	.globl _ZTSNSt3__112future_errorE
_ZTSNSt3__112future_errorE:
	.asciz "NSt3__112future_errorE"
	.globl _ZTSNSt3__117__assoc_sub_stateE
_ZTSNSt3__117__assoc_sub_stateE:
	.asciz "NSt3__117__assoc_sub_stateE"
	.globl _ZTSNSt3__123__future_error_categoryE
_ZTSNSt3__123__future_error_categoryE:
	.asciz "NSt3__123__future_error_categoryE"
	.globl _ZTSSt16nested_exception
_ZTSSt16nested_exception:
	.asciz "St16nested_exception"
	.globl _ZTSNSt3__112bad_weak_ptrE
_ZTSNSt3__112bad_weak_ptrE:
	.asciz "NSt3__112bad_weak_ptrE"
	.globl _ZTSNSt3__114__shared_countE
_ZTSNSt3__114__shared_countE:
	.asciz "NSt3__114__shared_countE"
	.globl _ZTSNSt3__119__shared_weak_countE
_ZTSNSt3__119__shared_weak_countE:
	.asciz "NSt3__119__shared_weak_countE"
	.zero 8
	.globl block_dbea0
block_dbea0:
	.byte 0, 0, 0, 0, 0, 1, 8, 9, 0, 0, 0, 0, 2, 3, 0xa, 0xb, 0, 0, 0, 0, 4, 5, 0xc, 0xd
	.byte 0, 0, 0, 0, 6, 7, 0xe, 0xf
	.globl block_dbec0
block_dbec0:
	.byte 0, 1, 8, 9, 0, 0, 0, 0, 2, 3, 0xa, 0xb, 0, 0, 0, 0, 4, 5, 0xc, 0xd, 0, 0, 0, 0
	.byte 6, 7, 0xe, 0xf, 0, 0, 0, 0
	.globl block_dbee0
block_dbee0:
	.byte 0x40, 0, 0, 0, 0x3c, 0, 0, 0, 0x37, 0, 0, 0, 0x33, 0, 0, 0, 0x2f, 0, 0, 0, 0x2b, 0, 0, 0
	.byte 0x26, 0, 0, 0, 0x22, 0, 0, 0, 0x10, 0, 0x10, 0, 0x10, 0, 0x10, 0, 0x10, 0, 0x10, 0, 0x10, 0, 0x10, 0
	.byte 0x10, 0, 0x10, 0, 0x10, 0, 0x10, 0, 0x10, 0, 0x10, 0, 0x10, 0, 0x10, 0
	.globl block_dbf20
block_dbf20:
	.byte 0, 0, 0, 0, 4, 0, 0, 0, 9, 0, 0, 0, 0xd, 0, 0, 0, 0x11, 0, 0, 0, 0x15, 0, 0, 0
	.byte 0x1a, 0, 0, 0, 0x1e, 0, 0, 0, 2, 0, 2, 0, 2, 0, 2, 0, 2, 0, 2, 0, 2, 0, 2, 0
	.byte 2, 0, 2, 0, 2, 0, 2, 0, 2, 0, 2, 0, 2, 0, 2, 0
	.globl block_dbf60
block_dbf60:
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 4, 5, 8, 9, 0xc, 0xd, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 0x10, 0x11, 0x14, 0x15, 0x18, 0x19, 0x1c, 0x1d, 1, 3, 5, 7, 9, 0xb, 0xd, 0xf, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 1, 3, 5, 7, 9, 0xb, 0xd, 0xf, 0, 0, 0, 0, 0, 0, 0, 0
	.globl block_dbfa0
block_dbfa0:
	.byte 0x1e, 0, 0, 0, 0x1a, 0, 0, 0, 0x15, 0, 0, 0, 0x11, 0, 0, 0, 0xd, 0, 0, 0, 9, 0, 0, 0
	.byte 4, 0, 0, 0, 0, 0, 0, 0, 0x20, 0, 0x20, 0, 0x20, 0, 0x20, 0, 0x20, 0, 0x20, 0, 0x20, 0, 0x20, 0
	.byte 0x20, 0, 0x20, 0, 0x20, 0, 0x20, 0, 0x20, 0, 0x20, 0, 0x20, 0, 0x20, 0, 0, 1, 4, 5, 8, 9, 0xc, 0xd
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.globl block_dc000
block_dc000:
	.byte 3, 0, 0, 0, 0, 0, 0, 0, 0x12, 0x50, 0, 0, 0, 0, 0, 0, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 4, 6, 8, 0xa, 0xc, 0xe, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 0, 2, 4, 6, 8, 0xa, 0xc, 0xe, 0, 0, 0, 0, 0, 0, 0, 0
	.globl block_dc040
block_dc040:
	.byte 0x22, 0, 0, 0, 0x26, 0, 0, 0, 0x2b, 0, 0, 0, 0x2f, 0, 0, 0, 0x33, 0, 0, 0, 0x37, 0, 0, 0
	.byte 0x3c, 0, 0, 0, 0x40, 0, 0, 0
	.globl block_dc060
block_dc060:
	.byte 0, 1, 4, 5, 8, 9, 0xc, 0xd, 2, 3, 6, 7, 0xa, 0xb, 0xe, 0xf, 0x10, 0x11, 0x14, 0x15, 0x18, 0x19, 0x1c, 0x1d
	.byte 0x12, 0x13, 0x16, 0x17, 0x1a, 0x1b, 0x1e, 0x1f, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 4, 6, 8, 0xa, 0xc, 0xe
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 4, 6, 8, 0xa, 0xc, 0xe, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc
	.byte 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc, 0xcc
	.globl block_dc0c0
block_dc0c0:
	.byte 0, 0, 1, 0, 2, 0, 3, 0, 4, 0, 5, 0, 6, 0, 7, 0, 8, 0, 9, 0, 0xa, 0, 0xb, 0
	.byte 0xc, 0, 0xd, 0, 0xe, 0, 0xf, 0
	.globl block_dc0e0
block_dc0e0:
	.zero 32
	.globl block_dc100
block_dc100:
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0
	.byte 3, 0, 0, 0, 0, 0, 0, 0, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf
	.byte 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf, 0xbf
	.globl block_dc140
block_dc140:
	.byte 0, 1, 4, 5, 8, 9, 0xc, 0xd, 0, 0, 0, 0, 0, 0, 0, 0, 0x10, 0x11, 0x14, 0x15, 0x18, 0x19, 0x1c, 0x1d
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20
	.byte 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20
	.globl block_dc180
block_dc180:
	.byte 8, 0, 0, 0, 0x10, 0, 0, 0, 0x20, 0, 0, 0, 0x40, 0, 0, 0, 0x80, 0, 0, 0, 0, 1, 0, 0
	.byte 0, 2, 0, 0, 0, 4, 0, 0, 0, 3, 6, 9, 0xc, 0xf, 2, 5, 8, 0xb, 0xe, 1, 4, 7, 0xa, 0xd
	.byte 0, 3, 6, 9, 0xc, 0xf, 2, 5, 8, 0xb, 0xe, 1, 4, 7, 0xa, 0xd, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f
	.byte 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f, 0x7f
	.globl block_dc1e0
block_dc1e0:
	.asciz "how is not known"
	.zero 15
	.globl block_dc200
block_dc200:
	.byte 0, 1, 4, 5, 8, 9, 0xc, 0xd, 8, 9, 0xc, 0xd, 0xc, 0xd, 0xe, 0xf, 0x10, 0x11, 0x14, 0x15, 0x18, 0x19, 0x1c, 0x1d
	.byte 0x18, 0x19, 0x1c, 0x1d, 0x1c, 0x1d, 0x1e, 0x1f, 0, 0, 0, 0, 0, 0, 0, 0, 1, 3, 5, 7, 9, 0xb, 0xd, 0xf
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 1, 3, 5, 7, 9, 0xb, 0xd, 0xf, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0x10, 0x11, 0x14, 0x15, 0x18, 0x19, 0x1c, 0x1d, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19
	.byte 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19
	.globl block_dc280
block_dc280:
	.byte 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 0xa, 0xb, 0xc, 0xd, 0xe, 0xf, 0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17
	.byte 0x18, 0x19, 0x1a, 0x1b, 0x1c, 0x1d, 0x1e, 0x1f, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0, 0, 0, 0, 0
	.byte 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0, 0, 0, 0, 0, 0xff, 0, 0xff, 0, 0xff, 0, 0xff, 0
	.byte 0xff, 0, 0xff, 0, 0xff, 0, 0xff, 0, 0xff, 0, 0xff, 0, 0xff, 0, 0xff, 0, 0xff, 0, 0xff, 0, 0xff, 0, 0xff, 0
	.globl block_dc2e0
block_dc2e0:
	.byte 4, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0
	.byte 7, 0, 0, 0, 0, 0, 0, 0
	.globl byte_dc300
byte_dc300:
	.byte 0xcc
	.globl byte_dc301
byte_dc301:
	.byte 0xcc
	.globl short_dc302
short_dc302:
	.short 0xff
	.globl byte_dc304
byte_dc304:
	.byte 0xff
	.globl byte_dc305
byte_dc305:
	.byte 0xf
	.globl short_dc306
short_dc306:
	.short 0xff
	.globl byte_dc308
byte_dc308:
	.byte 0x7f, 0
	.globl byte_dc30a
byte_dc30a:
	.byte 0x80, 0
	.globl short_dc30c
short_dc30c:
	.short 0x166f
	.globl short_dc30e
short_dc30e:
	.short 0xfa7e
	.globl short_dc310
short_dc310:
	.short 0x1c5a
	.globl short_dc312
short_dc312:
	.short 0xf493
	.globl short_dc314
short_dc314:
	.short 0xff
	.globl short_dc316
short_dc316:
	.short 8
	.globl short_dc318
short_dc318:
	.short 0xff
	.globl short_dc31a
short_dc31a:
	.short 2
	.globl byte_dc31c
byte_dc31c:
	.byte 0xcc, 0, 0, 0
	.globl jpt_45520
jpt_45520:
	.byte 2, 0x92, 0xf6, 0xff, 0xc8, 0x92, 0xf6, 0xff, 0x76, 0x92, 0xf6, 0xff, 0xab, 0x92, 0xf6, 0xff, 0x54, 0x92, 0xf6, 0xff
	.globl jpt_55745
jpt_55745:
	.byte 0x14, 0x94, 0xf7, 0xff, 0xb5, 0x95, 0xf7, 0xff, 0xe, 0x95, 0xf7, 0xff, 0x58, 0x95, 0xf7, 0xff, 0xad, 0x94, 0xf7, 0xff, 0x7d, 0x96, 0xf7, 0xff
	.byte 0, 0, 0, 0
	.globl block_dc350
block_dc350:
	.byte 0, 0x40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0
	.globl kReadme
kReadme:
	.incbin "assets/goodloader/kReadme.bin"
	.globl block_dc920
block_dc920:
	.byte 1, 0, 0, 0, 0xe, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0
	.globl mods_add_in_kLua
mods_add_in_kLua:
	.asciz "mods/scripts/"
	.zero 2
	.globl kLuaInside
kLuaInside:
	.asciz "attempt to compare"
	.globl aPe
aPe:
	.asciz "PE"
	.zero 2
	.globl data_dc958
data_dc958:
	.byte 0xec, 0x40, 0xff, 0xff, 0xf6, 0x51, 0xff, 0xff, 0xb5, 0x89, 0xff, 0xff, 0x17, 0xbb, 0xff, 0xff, 0xe2, 0xbe, 0xff, 0xff, 0xec, 0xbe, 0xff, 0xff
	.byte 0xed, 0x7b, 0xff, 0xff, 0xda, 0x38, 0xff, 0xff, 0x51, 0xa3, 0xff, 0xff, 0xd1, 0x70, 0xff, 0xff, 0xf9, 0x40, 0xff, 0xff, 0x7b, 0x5a, 0xff, 0xff
	.byte 0x5d, 0xa3, 0xff, 0xff, 0x88, 0x5a, 0xff, 0xff, 0xc2, 0x89, 0xff, 0xff, 0xc, 0x57, 0xff, 0xff, 0xd0, 0xc5, 0xff, 0xff, 8, 0x80, 0xff, 0xff
	.byte 0xce, 0x89, 0xff, 0xff, 6, 0x41, 0xff, 0xff, 0xc0, 0xc5, 0xff, 0xff, 0xf6, 0x67, 0xff, 0xff, 0x41, 0xb0, 0xff, 0xff, 0xfa, 0x7b, 0xff, 0xff
	.byte 0xf7, 0xbe, 0xff, 0xff, 0x61, 0x45, 0xff, 0xff, 0x61, 0x95, 0xff, 0xff, 0x6c, 0x95, 0xff, 0xff, 0x1b, 0x52, 0xff, 0xff, 0x9c, 0x9b, 0xff, 0xff
	.byte 0x5a, 0x8d, 0xff, 0xff, 0xa4, 0x9b, 0xff, 0xff, 0x89, 0xca, 0xff, 0xff, 0xf, 0x85, 0xff, 0xff, 0x93, 0x5a, 0xff, 0xff, 0x67, 0x8d, 0xff, 0xff
	.byte 0x31, 0x77, 0xff, 0xff, 0xe6, 0x38, 0xff, 0xff, 0x13, 0x80, 0xff, 0xff, 0x26, 0xbb, 0xff, 0xff, 0x4d, 0xb0, 0xff, 0xff, 0x1a, 0x91, 0xff, 0xff
	.byte 0xe6, 0x5f, 0xff, 0xff, 0xdc, 0xc5, 0xff, 0xff, 0x59, 0xb0, 0xff, 0xff, 0x6d, 0xa0, 0xff, 0xff, 0xdc, 0x70, 0xff, 0xff, 7, 0x7c, 0xff, 0xff
	.byte 0, 0, 0, 0, 0, 0, 0, 0
	.globl kSwitches
kSwitches:
	.asciz "# GoodLoader: which mods are on. One line per mod: name = on | off | crashed\n# It is read at every start of the game. The name is that of the file without .asi / .dll, or of the folder. A mod without a line is on.\n# crashed: GoodLoader switched the mod off because it closed the game. Write on to try it again.\n"
	.zero 8
	.globl mods_wait_kWhy
mods_wait_kWhy:
	.asciz "waits: the game closed twice within a minute and nothing names a mod. Back at the next start after a minute of play without mods"
	.zero 3
	.globl data_dcbe4
data_dcbe4:
	.byte 0xa2, 0xa0, 0xff, 0xff, 0x8f, 0x74, 0xff, 0xff, 0xb0, 0x74, 0xff, 0xff, 0xd9, 0x49, 0xff, 0xff, 0x62, 0x4f, 0xff, 0xff
	.globl data_dcbf8
data_dcbf8:
	.byte 0xe5, 0xa8, 0xff, 0xff, 0x9c, 0x3a, 0xff, 0xff, 0xea, 0xa4, 0xff, 0xff, 0x9c, 0x93, 0xff, 0xff, 1, 0xa5, 0xff, 0xff, 0x1f, 0x7e, 0xff, 0xff
	.byte 0xa3, 0x74, 0xff, 0xff, 0xed, 0xb9, 0xff, 0xff, 0xed, 0xa0, 0xff, 0xff
	.globl shared_end_kLua
shared_end_kLua:
	.asciz "mods/scripts/"
	.zero 6
	.globl vp_mode_from_text_kModes
vp_mode_from_text_kModes:
	.byte 0x66, 0x75, 0x6c, 0x6c, 0, 0, 0, 0, 0, 0, 0, 0, 0x6e, 0x6f, 0x62, 0x6f, 0x64, 0x79, 0, 0, 1, 0, 0, 0
	.byte 0x74, 0x69, 0x63, 0x6b, 0, 0, 0, 0, 2, 0, 0, 0, 0x73, 0x69, 0x6e, 0x75, 0x69, 0, 0, 0, 5, 0, 0, 0
	.byte 0x7a, 0x65, 0x6e, 0, 0, 0, 0, 0, 6, 0, 0, 0, 0x76, 0x61, 0x63, 0x69, 0x6f, 0, 0, 0, 7, 0, 0, 0
	.byte 0x69, 0x6e, 0x69, 0x74, 0, 0, 0, 0, 8, 0, 0, 0, 0x72, 0x61, 0x77, 0, 0, 0, 0, 0, 9, 0, 0, 0
	.byte 0x61, 0x73, 0x6d, 0, 0, 0, 0, 0, 0xa, 0, 0, 0, 0x6c, 0x6f, 0x6f, 0x6b, 0, 0, 0, 0, 0xb, 0, 0, 0
	.byte 0x72, 0x65, 0x73, 0x65, 0x72, 0x76, 0x65, 0, 0xc, 0, 0, 0, 0x63, 0x6f, 0x64, 0x65, 0, 0, 0, 0, 0xd, 0, 0, 0
	.globl kPrologue
kPrologue:
	.ascii "UH\211\345AW"
	.globl leonida_page_kStart
leonida_page_kStart:
	.byte 0x57, 0xff, 0x15, 0x39, 0, 0, 0, 0x5f, 0xff, 0x25, 0x3a, 0, 0, 0, 0xc3, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 0, 0
	.globl data_dcce0
data_dcce0:
	.byte 0, 1, 8, 0x10, 9, 2, 3, 0xa, 0x11, 0x18, 0x20, 0x19, 0x12, 0xb, 4, 5, 0xc, 0x13, 0x1a, 0x21, 0x28, 0x30, 0x29, 0x22
	.byte 0x1b, 0x14, 0xd, 6, 7, 0xe, 0x15, 0x1c, 0x23, 0x2a, 0x31, 0x38, 0x39, 0x32
	.globl long_dcd06
long_dcd06:
	.quad 0x251e170f161d242b
	.globl long_dcd0e
long_dcd0e:
	.quad 0x1f262d343b3a332c, 0x372f363d3c352e27, 0x3f3f3f3f3f3f3f3e, 0x3f3f3f3f3f3f3f3f
	.byte 63
	.globl data_dcd2f
data_dcd2f:
	.byte 0x52, 0x47, 0x42
	.globl data_dcd32
data_dcd32:
	.byte 0, 0xff, 0x55, 0, 0x11, 0, 0, 0, 1, 0, 0, 0, 0, 0
	.globl data_dcd40
data_dcd40:
	.byte 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8
	.byte 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8
	.byte 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8
	.byte 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8
	.byte 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8
	.byte 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8
	.byte 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9
	.byte 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9
	.byte 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9
	.byte 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9
	.byte 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 7, 7, 7, 7, 7, 7, 7, 7
	.byte 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 8, 8, 8
	.globl data_dce60
data_dce60:
	.byte 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5
	.byte 5, 5, 5, 5, 5, 5, 5, 5
	.globl data_dce80
data_dce80:
	.byte 0x10, 0x11, 0x12, 0, 8, 7, 9, 6, 0xa, 5, 0xb, 4, 0xc, 3, 0xd, 2, 0xe, 1, 0xf, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0
	.globl data_dcea0
data_dcea0:
	.byte 3, 0, 0, 0, 4, 0, 0, 0, 5, 0, 0, 0, 6, 0, 0, 0, 7, 0, 0, 0, 8, 0, 0, 0
	.byte 9, 0, 0, 0, 0xa, 0, 0, 0, 0xb, 0, 0, 0, 0xd, 0, 0, 0, 0xf, 0, 0, 0, 0x11, 0, 0, 0
	.byte 0x13, 0, 0, 0, 0x17, 0, 0, 0, 0x1b, 0, 0, 0, 0x1f, 0, 0, 0, 0x23, 0, 0, 0, 0x2b, 0, 0, 0
	.byte 0x33, 0, 0, 0, 0x3b, 0, 0, 0, 0x43, 0, 0, 0, 0x53, 0, 0, 0, 0x63, 0, 0, 0, 0x73, 0, 0, 0
	.byte 0x83, 0, 0, 0, 0xa3, 0, 0, 0, 0xc3, 0, 0, 0, 0xe3, 0, 0, 0, 2, 1, 0, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0
	.globl data_dcf20
data_dcf20:
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0
	.byte 2, 0, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 3, 0, 0, 0, 3, 0, 0, 0
	.byte 3, 0, 0, 0, 3, 0, 0, 0, 4, 0, 0, 0, 4, 0, 0, 0, 4, 0, 0, 0, 4, 0, 0, 0
	.byte 5, 0, 0, 0, 5, 0, 0, 0, 5, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0
	.globl data_dcfa0
data_dcfa0:
	.byte 1, 0, 0, 0, 2, 0, 0, 0, 3, 0, 0, 0, 4, 0, 0, 0, 5, 0, 0, 0, 7, 0, 0, 0
	.byte 9, 0, 0, 0, 0xd, 0, 0, 0, 0x11, 0, 0, 0, 0x19, 0, 0, 0, 0x21, 0, 0, 0, 0x31, 0, 0, 0
	.byte 0x41, 0, 0, 0, 0x61, 0, 0, 0, 0x81, 0, 0, 0, 0xc1, 0, 0, 0, 1, 1, 0, 0, 0x81, 1, 0, 0
	.byte 1, 2, 0, 0, 1, 3, 0, 0, 1, 4, 0, 0, 1, 6, 0, 0, 1, 8, 0, 0, 1, 0xc, 0, 0
	.byte 1, 0x10, 0, 0, 1, 0x18, 0, 0, 1, 0x20, 0, 0, 1, 0x30, 0, 0, 1, 0x40, 0, 0, 1, 0x60, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0
	.globl data_dd020
data_dd020:
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0
	.byte 2, 0, 0, 0, 2, 0, 0, 0, 3, 0, 0, 0, 3, 0, 0, 0, 4, 0, 0, 0, 4, 0, 0, 0
	.byte 5, 0, 0, 0, 5, 0, 0, 0, 6, 0, 0, 0, 6, 0, 0, 0, 7, 0, 0, 0, 7, 0, 0, 0
	.byte 8, 0, 0, 0, 8, 0, 0, 0, 9, 0, 0, 0, 9, 0, 0, 0, 0xa, 0, 0, 0, 0xa, 0, 0, 0
	.byte 0xb, 0, 0, 0, 0xb, 0, 0, 0, 0xc, 0, 0, 0, 0xc, 0, 0, 0, 0xd, 0, 0, 0, 0xd, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0
	.globl data_dd0a0
data_dd0a0:
	.byte 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0
	.globl data_dd0c0
data_dd0c0:
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.globl data_dd0e0
data_dd0e0:
	.byte 8, 0, 0, 0, 8, 0, 0, 0, 4, 0, 0, 0, 4, 0, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.globl data_dd100
data_dd100:
	.byte 8, 0, 0, 0, 8, 0, 0, 0, 8, 0, 0, 0, 4, 0, 0, 0, 4, 0, 0, 0, 2, 0, 0, 0
	.byte 2, 0, 0, 0
	.globl data_dd11c
data_dd11c:
	.byte 0, 1, 0, 5, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.globl data_dd130
data_dd130:
	.byte 0, 0, 0, 0, 1, 0, 0, 0, 3, 0, 0, 0, 7, 0, 0, 0, 0xf, 0, 0, 0, 0x1f, 0, 0, 0
	.byte 0x3f, 0, 0, 0, 0x7f, 0, 0, 0, 0xff, 0, 0, 0, 0xff, 1, 0, 0, 0xff, 3, 0, 0, 0xff, 7, 0, 0
	.byte 0xff, 0xf, 0, 0, 0xff, 0x1f, 0, 0, 0xff, 0x3f, 0, 0, 0xff, 0x7f, 0, 0, 0xff, 0xff, 0, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0
	.globl data_dd180
data_dd180:
	.byte 0, 0, 0, 0, 0xff, 0xff, 0xff, 0xff, 0xfd, 0xff, 0xff, 0xff, 0xf9, 0xff, 0xff, 0xff, 0xf1, 0xff, 0xff, 0xff, 0xe1, 0xff, 0xff, 0xff
	.byte 0xc1, 0xff, 0xff, 0xff, 0x81, 0xff, 0xff, 0xff, 1, 0xff, 0xff, 0xff, 1, 0xfe, 0xff, 0xff, 1, 0xfc, 0xff, 0xff, 1, 0xf8, 0xff, 0xff
	.byte 1, 0xf0, 0xff, 0xff, 1, 0xe0, 0xff, 0xff, 1, 0xc0, 0xff, 0xff, 1, 0x80, 0xff, 0xff
	.globl data_dd1c0
data_dd1c0:
	.byte 0, 0, 0, 0, 4, 0, 0, 0, 9, 0, 0, 0, 0xd, 0, 0, 0, 0x11, 0, 0, 0, 0x15, 0, 0, 0
	.byte 0x1a, 0, 0, 0, 0x1e, 0, 0, 0, 0x22, 0, 0, 0, 0x26, 0, 0, 0, 0x2b, 0, 0, 0, 0x2f, 0, 0, 0
	.byte 0x33, 0, 0, 0, 0x37, 0, 0, 0, 0x3c, 0, 0, 0, 0x40, 0, 0, 0
	.globl data_dd200
data_dd200:
	.byte 0x47, 0x60, 0xff, 0xff, 0x94, 0x4a, 0xff, 0xff, 2, 0xa8, 0xff, 0xff, 0x3a, 0x69, 0xff, 0xff
	.globl borrow_code_kCode
borrow_code_kCode:
	.byte 0x55, 0x48, 0x89, 0xe5, 0x50, 0x57, 0x56, 0x52, 0x51, 0x41, 0x50, 0x41, 0x51, 0x41, 0x52, 0x41, 0x53, 0x53, 0x48, 0xbb, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0x48, 0x83, 0x3b, 1
	.globl block_dd230
block_dd230:
	.byte 0x75, 0x4d, 0xb8, 1, 0, 0, 0, 0xb9, 2, 0, 0, 0, 0xf0, 0x48, 0xf, 0xb1, 0xb, 0x75, 0x3c, 0x48, 0x81, 0xec, 0, 2
	.byte 0, 0, 0xf, 0xae, 4, 0x24, 0x48, 0x8b
	.globl block_dd250
block_dd250:
	.byte 0x7b, 0x10, 0x48, 0x8b, 0x73, 0x18, 0x48, 0x8b, 0x53, 0x20, 0x48, 0x8b, 0x4b, 0x28, 0x4c, 0x8b, 0x43, 0x30, 0x4c, 0x8b, 0x4b, 0x38, 0xff, 0x53
	.byte 8, 0x48, 0x89, 0x43, 0x40, 0xf
	.globl data_dd26e
data_dd26e:
	.byte 0xae, 0xc
	.globl block_dd270
block_dd270:
	.byte 0x24, 0x48, 0x81, 0xc4, 0, 2, 0, 0, 0x48, 0xc7, 3, 3
	.globl data_dd27c
data_dd27c:
	.byte 0, 0, 0, 0x5b, 0x41, 0x5b, 0x41, 0x5a, 0x41, 0x59, 0x41, 0x58, 0x59, 0x5a, 0x5e, 0x5f, 0x58, 0x5d, 0, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0x49, 0xbb, 0, 0, 0, 0, 0, 0, 0, 0, 0x41, 0xff, 0xe3, 0xcc, 0, 0
	.byte 0, 0, 0, 0
	.globl data_dd2b0
data_dd2b0:
	.zero 144
	.globl make_gate_code
make_gate_code:
	.byte 0x89, 0xd0, 0xc1, 0xe8, 4, 0xf, 0xb6, 0xc0, 0x48, 0x8d, 0xd, 0, 0, 0, 0, 0xf, 0xb6
	.globl data_dd351
data_dd351:
	.byte 0x34, 1, 0x85, 0xf6, 0x74, 0x14, 0x48, 0x8d, 0xd, 0, 0, 0, 0, 0x39, 0x14, 0xf1
	.globl data_dd361
data_dd361:
	.byte 0x74, 4, 0xff, 0xc0, 0xeb, 0xde, 0x8b, 0x54, 0xf1, 4, 0xff, 0x25, 0, 0, 0, 0, 0xff, 0x25, 0, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0
	.globl kEntries
kEntries:
	.asciz "UH\211\345AWUH\211\345AVUH\211\345SP"
	.zero 1
	.globl jpt_607BA
jpt_607BA:
	.byte 0x83, 0x3a, 0xf8, 0xff, 0x83, 0x3a, 0xf8, 0xff, 0x28, 0x34, 0xf8, 0xff, 0x55, 0x34, 0xf8, 0xff, 0xaa, 0x35, 0xf8, 0xff, 0xb1, 0x34, 0xf8, 0xff
	.globl jpt_60E5B
jpt_60E5B:
	.byte 0x78, 0x3e, 0xf8, 0xff, 0x78, 0x3e, 0xf8, 0xff, 0xb1, 0x3a, 0xf8, 0xff, 0xda, 0x3a, 0xf8, 0xff, 0x77, 0x3c, 0xf8, 0xff, 0x31, 0x3b, 0xf8, 0xff
	.globl jpt_6877E
jpt_6877E:
	.byte 0xbc, 0xb3, 0xf8, 0xff, 0xbc, 0xb3, 0xf8, 0xff, 0xe9, 0xb3, 0xf8, 0xff, 0xcb, 0xb3, 0xf8, 0xff, 0x52, 0xb4, 0xf8, 0xff, 0x2c, 0xb4, 0xf8, 0xff
	.globl jpt_690F8
jpt_690F8:
	.byte 0x54, 0xbf, 0xf8, 0xff, 0x54, 0xbf, 0xf8, 0xff, 0x1e, 0xbd, 0xf8, 0xff, 0x66, 0xbd, 0xf8, 0xff, 0x64, 0xbe, 0xf8, 0xff, 0x7b, 0xbd, 0xf8, 0xff
	.globl jpt_697FD
jpt_697FD:
	.byte 0xb, 0xc4, 0xf8, 0xff, 0xb, 0xc4, 0xf8, 0xff, 0x49, 0xc4, 0xf8, 0xff, 0x1a, 0xc4, 0xf8, 0xff, 0x8d, 0xc4, 0xf8, 0xff, 0x61, 0xc4, 0xf8, 0xff
	.globl jpt_69DD1
jpt_69DD1:
	.byte 0x12, 0xcc, 0xf8, 0xff, 0x12, 0xcc, 0xf8, 0xff, 0xc7, 0xc9, 0xf8, 0xff, 0xe4, 0xc9, 0xf8, 0xff, 0x77, 0xca, 0xf8, 0xff, 0x15, 0xca, 0xf8, 0xff
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.globl data_dd430
data_dd430:
	.byte 2, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 1, 0, 0, 0, 2, 0, 0, 0
	.globl jpt_6A546
jpt_6A546:
	.byte 0x23, 0xd3, 0xf8, 0xff, 0x23, 0xd3, 0xf8, 0xff, 0xf4, 0xd0, 0xf8, 0xff, 0xf, 0xd1, 0xf8, 0xff, 0x5c, 0xd1, 0xf8, 0xff, 0x34, 0xd1, 0xf8, 0xff
	.globl jpt_6AC89
jpt_6AC89:
	.byte 0x74, 0xda, 0xf8, 0xff, 0x74, 0xda, 0xf8, 0xff, 0x1f, 0xd8, 0xf8, 0xff, 0x3d, 0xd8, 0xf8, 0xff, 0x8e, 0xd8, 0xf8, 0xff, 0x65, 0xd8, 0xf8, 0xff
	.globl jpt_6B3A6
jpt_6B3A6:
	.byte 0x53, 0xe1, 0xf8, 0xff, 0x53, 0xe1, 0xf8, 0xff, 0x24, 0xdf, 0xf8, 0xff, 0x3f, 0xdf, 0xf8, 0xff, 0x8c, 0xdf, 0xf8, 0xff, 0x64, 0xdf, 0xf8, 0xff
	.globl jpt_6BAA6
jpt_6BAA6:
	.byte 0x3b, 0xe8, 0xf8, 0xff, 0x3b, 0xe8, 0xf8, 0xff, 0xc, 0xe6, 0xf8, 0xff, 0x27, 0xe6, 0xf8, 0xff, 0x74, 0xe6, 0xf8, 0xff, 0x4c, 0xe6, 0xf8, 0xff
	.globl jpt_6C1E9
jpt_6C1E9:
	.byte 0x8c, 0xef, 0xf8, 0xff, 0x8c, 0xef, 0xf8, 0xff, 0x37, 0xed, 0xf8, 0xff, 0x55, 0xed, 0xf8, 0xff, 0xa6, 0xed, 0xf8, 0xff, 0x7d, 0xed, 0xf8, 0xff
	.globl jpt_6C949
jpt_6C949:
	.byte 0xd4, 0xf6, 0xf8, 0xff, 0xd4, 0xf6, 0xf8, 0xff, 0x7f, 0xf4, 0xf8, 0xff, 0x9d, 0xf4, 0xf8, 0xff, 0xee, 0xf4, 0xf8, 0xff, 0xc5, 0xf4, 0xf8, 0xff
	.globl jpt_6D024
jpt_6D024:
	.byte 0x62, 0xfd, 0xf8, 0xff, 0x62, 0xfd, 0xf8, 0xff, 0x42, 0xfb, 0xf8, 0xff, 0x5b, 0xfb, 0xf8, 0xff, 0xa6, 0xfb, 0xf8, 0xff, 0x7d, 0xfb, 0xf8, 0xff
	.globl jpt_6D6D4
jpt_6D6D4:
	.byte 0xfa, 3, 0xf9, 0xff, 0xfa, 3, 0xf9, 0xff, 0xda, 1, 0xf9, 0xff, 0xf3, 1, 0xf9, 0xff, 0x3e, 2, 0xf9, 0xff, 0x15, 2, 0xf9, 0xff
	.globl jpt_6DDD8
jpt_6DDD8:
	.byte 0xf9, 0xa, 0xf9, 0xff, 0xf9, 0xa, 0xf9, 0xff, 0xc6, 8, 0xf9, 0xff, 0xe2, 8, 0xf9, 0xff, 0x30, 9, 0xf9, 0xff, 7, 9, 0xf9, 0xff
	.globl jpt_6E4E8
jpt_6E4E8:
	.byte 0xf1, 0x11, 0xf9, 0xff, 0xf1, 0x11, 0xf9, 0xff, 0xbe, 0xf, 0xf9, 0xff, 0xda, 0xf, 0xf9, 0xff, 0x28, 0x10, 0xf9, 0xff, 0xff, 0xf, 0xf9, 0xff
	.globl jpt_6EBF8
jpt_6EBF8:
	.byte 0xe9, 0x18, 0xf9, 0xff, 0xe9, 0x18, 0xf9, 0xff, 0xb6, 0x16, 0xf9, 0xff, 0xd2, 0x16, 0xf9, 0xff, 0x20, 0x17, 0xf9, 0xff, 0xf7, 0x16, 0xf9, 0xff
	.globl jpt_6F308
jpt_6F308:
	.byte 0xe1, 0x1f, 0xf9, 0xff, 0xe1, 0x1f, 0xf9, 0xff, 0xae, 0x1d, 0xf9, 0xff, 0xca, 0x1d, 0xf9, 0xff, 0x18, 0x1e, 0xf9, 0xff, 0xef, 0x1d, 0xf9, 0xff
	.globl jpt_6FACE
jpt_6FACE:
	.byte 3, 0x28, 0xf9, 0xff, 3, 0x28, 0xf9, 0xff, 0x5c, 0x25, 0xf9, 0xff, 0x7d, 0x25, 0xf9, 0xff, 0xce, 0x25, 0xf9, 0xff, 0xa8, 0x25, 0xf9, 0xff
	.globl jpt_7030E
jpt_7030E:
	.byte 0x2b, 0x30, 0xf9, 0xff, 0x2b, 0x30, 0xf9, 0xff, 0x84, 0x2d, 0xf9, 0xff, 0xa5, 0x2d, 0xf9, 0xff, 0xf6, 0x2d, 0xf9, 0xff, 0xd0, 0x2d, 0xf9, 0xff
	.globl jpt_70B43
jpt_70B43:
	.byte 0x72, 0x38, 0xf9, 0xff, 0x72, 0x38, 0xf9, 0xff, 0xa1, 0x35, 0xf9, 0xff, 0xb7, 0x35, 0xf9, 0xff, 0x11, 0x36, 0xf9, 0xff, 0xe5, 0x35, 0xf9, 0xff
	.globl jpt_70E56
jpt_70E56:
	.byte 0x9c, 0x38, 0xf9, 0xff, 0x9c, 0x38, 0xf9, 0xff, 0xc6, 0x38, 0xf9, 0xff, 0xa1, 0x38, 0xf9, 0xff, 0x32, 0x39, 0xf9, 0xff, 0xdd, 0x38, 0xf9, 0xff
	.globl jpt_71519
jpt_71519:
	.byte 0x47, 0x3f, 0xf9, 0xff, 0x47, 0x3f, 0xf9, 0xff, 0x72, 0x3f, 0xf9, 0xff, 0x4c, 0x3f, 0xf9, 0xff, 0xe9, 0x3f, 0xf9, 0xff, 0x8c, 0x3f, 0xf9, 0xff
	.globl jpt_71C56
jpt_71C56:
	.byte 0x6c, 0x46, 0xf9, 0xff, 0x6c, 0x46, 0xf9, 0xff, 0x96, 0x46, 0xf9, 0xff, 0x71, 0x46, 0xf9, 0xff, 2, 0x47, 0xf9, 0xff, 0xad, 0x46, 0xf9, 0xff
	.globl jpt_72316
jpt_72316:
	.byte 0x14, 0x4d, 0xf9, 0xff, 0x14, 0x4d, 0xf9, 0xff, 0x3e, 0x4d, 0xf9, 0xff, 0x19, 0x4d, 0xf9, 0xff, 0xaa, 0x4d, 0xf9, 0xff, 0x55, 0x4d, 0xf9, 0xff
	.globl jpt_729D9
jpt_729D9:
	.byte 0xbf, 0x53, 0xf9, 0xff, 0xbf, 0x53, 0xf9, 0xff, 0xea, 0x53, 0xf9, 0xff, 0xc4, 0x53, 0xf9, 0xff, 0x61, 0x54, 0xf9, 0xff, 4, 0x54, 0xf9, 0xff
	.globl jpt_73129
jpt_73129:
	.byte 0xf7, 0x5a, 0xf9, 0xff, 0xf7, 0x5a, 0xf9, 0xff, 0x22, 0x5b, 0xf9, 0xff, 0xfc, 0x5a, 0xf9, 0xff, 0x99, 0x5b, 0xf9, 0xff, 0x3c, 0x5b, 0xf9, 0xff
	.globl jpt_7386A
jpt_7386A:
	.byte 0x20, 0x62, 0xf9, 0xff, 0x20, 0x62, 0xf9, 0xff, 0x45, 0x62, 0xf9, 0xff, 0x25, 0x62, 0xf9, 0xff, 0xad, 0x62, 0xf9, 0xff, 0x5a, 0x62, 0xf9, 0xff
	.globl jpt_73EEA
jpt_73EEA:
	.byte 0x88, 0x68, 0xf9, 0xff, 0x88, 0x68, 0xf9, 0xff, 0xad, 0x68, 0xf9, 0xff, 0x8d, 0x68, 0xf9, 0xff, 0x15, 0x69, 0xf9, 0xff, 0xc2, 0x68, 0xf9, 0xff
	.globl jpt_7456A
jpt_7456A:
	.byte 0xf0, 0x6e, 0xf9, 0xff, 0xf0, 0x6e, 0xf9, 0xff, 0x1a, 0x6f, 0xf9, 0xff, 0xf5, 0x6e, 0xf9, 0xff, 0x88, 0x6f, 0xf9, 0xff, 0x32, 0x6f, 0xf9, 0xff
	.globl jpt_74C3A
jpt_74C3A:
	.byte 0xa8, 0x75, 0xf9, 0xff, 0xa8, 0x75, 0xf9, 0xff, 0xd2, 0x75, 0xf9, 0xff, 0xad, 0x75, 0xf9, 0xff, 0x40, 0x76, 0xf9, 0xff, 0xea, 0x75, 0xf9, 0xff
	.globl jpt_7530A
jpt_7530A:
	.byte 0x60, 0x7c, 0xf9, 0xff, 0x60, 0x7c, 0xf9, 0xff, 0x8a, 0x7c, 0xf9, 0xff, 0x65, 0x7c, 0xf9, 0xff, 0xf8, 0x7c, 0xf9, 0xff, 0xa2, 0x7c, 0xf9, 0xff
	.globl jpt_759DA
jpt_759DA:
	.byte 0x18, 0x83, 0xf9, 0xff, 0x18, 0x83, 0xf9, 0xff, 0x42, 0x83, 0xf9, 0xff, 0x1d, 0x83, 0xf9, 0xff, 0xb0, 0x83, 0xf9, 0xff, 0x5a, 0x83, 0xf9, 0xff
	.globl jpt_760A7
jpt_760A7:
	.byte 0xcd, 0x89, 0xf9, 0xff, 0xcd, 0x89, 0xf9, 0xff, 0xfe, 0x89, 0xf9, 0xff, 0xcf, 0x89, 0xf9, 0xff, 0x81, 0x8a, 0xf9, 0xff, 0x1a, 0x8a, 0xf9, 0xff
	.globl jpt_767D7
jpt_767D7:
	.byte 0xe5, 0x90, 0xf9, 0xff, 0xe5, 0x90, 0xf9, 0xff, 0x16, 0x91, 0xf9, 0xff, 0xe7, 0x90, 0xf9, 0xff, 0x99, 0x91, 0xf9, 0xff, 0x32, 0x91, 0xf9, 0xff
	.globl jpt_76F07
jpt_76F07:
	.byte 0xfd, 0x97, 0xf9, 0xff, 0xfd, 0x97, 0xf9, 0xff, 0x1e, 0x98, 0xf9, 0xff, 0xff, 0x97, 0xf9, 0xff, 0x8b, 0x98, 0xf9, 0xff, 0x36, 0x98, 0xf9, 0xff
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.globl vp_host_begin
vp_host_begin:
	.incbin "build/mod_host_1.002.001.bin"
	.globl vp_host_for_1_003_001
vp_host_for_1_003_001:
	.incbin "build/mod_host_1.003.001.bin"
	.globl vp_host_end
vp_host_end:
	.byte 0xb5, 0x9c, 0xa1, 0xff, 0xb5, 0x9c, 0xa1, 0xff, 0xac, 0x8b, 0xa1, 0xff, 0xeb, 0x8b, 0xa1, 0xff, 0x2e, 0x8c, 0xa1, 0xff, 7, 0x8c, 0xa1, 0xff
	.globl jpt_7E1E4
jpt_7E1E4:
	.byte 0xe3, 0xa6, 0xa1, 0xff, 0xe3, 0xa6, 0xa1, 0xff, 0x9e, 0xa3, 0xa1, 0xff, 0xda, 0xa3, 0xa1, 0xff, 0x77, 0xa6, 0xa1, 0xff, 0xf2, 0xa3, 0xa1, 0xff
	.globl _ZN7convert12_GLOBAL__N_19kModelEndE
_ZN7convert12_GLOBAL__N_19kModelEndE:
	.asciz ".pft"
	.zero 11
	.globl _ZN7convert12_GLOBAL__N_16kIndexE
_ZN7convert12_GLOBAL__N_16kIndexE:
	.asciz "opensix-lite.txt"
	.globl _ZN7convert12_GLOBAL__N_15kTailE
_ZN7convert12_GLOBAL__N_15kTailE:
	.asciz ".o6tail"
	.globl data_663e89
data_663e89:
	.zero 7
	.globl data_663e90
data_663e90:
	.byte 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8
	.byte 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8
	.byte 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8
	.byte 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8
	.byte 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8
	.byte 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8
	.byte 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9
	.byte 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9
	.byte 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9
	.byte 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9
	.byte 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 7, 7, 7, 7, 7, 7, 7, 7
	.byte 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 8, 8, 8
	.globl data_663fb0
data_663fb0:
	.byte 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5
	.byte 5, 5, 5, 5, 5, 5, 5, 5
	.globl data_663fd0
data_663fd0:
	.byte 0x10, 0x11, 0x12, 0, 8, 7, 9, 6, 0xa, 5, 0xb, 4, 0xc, 3, 0xd, 2, 0xe, 1, 0xf, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0
	.globl data_663ff0
data_663ff0:
	.byte 3, 0, 0, 0, 4, 0, 0, 0, 5, 0, 0, 0, 6, 0, 0, 0, 7, 0, 0, 0, 8, 0, 0, 0
	.byte 9, 0, 0, 0, 0xa, 0, 0, 0, 0xb, 0, 0, 0, 0xd, 0, 0, 0, 0xf, 0, 0, 0, 0x11, 0, 0, 0
	.byte 0x13, 0, 0, 0, 0x17, 0, 0, 0, 0x1b, 0, 0, 0, 0x1f, 0, 0, 0, 0x23, 0, 0, 0, 0x2b, 0, 0, 0
	.byte 0x33, 0, 0, 0, 0x3b, 0, 0, 0, 0x43, 0, 0, 0, 0x53, 0, 0, 0, 0x63, 0, 0, 0, 0x73, 0, 0, 0
	.byte 0x83, 0, 0, 0, 0xa3, 0, 0, 0, 0xc3, 0, 0, 0, 0xe3, 0, 0, 0, 2, 1, 0, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0
	.globl data_664070
data_664070:
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0
	.byte 2, 0, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 3, 0, 0, 0, 3, 0, 0, 0
	.byte 3, 0, 0, 0, 3, 0, 0, 0, 4, 0, 0, 0, 4, 0, 0, 0, 4, 0, 0, 0, 4, 0, 0, 0
	.byte 5, 0, 0, 0, 5, 0, 0, 0, 5, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0
	.globl data_6640f0
data_6640f0:
	.byte 1, 0, 0, 0, 2, 0, 0, 0, 3, 0, 0, 0, 4, 0, 0, 0, 5, 0, 0, 0, 7, 0, 0, 0
	.byte 9, 0, 0, 0, 0xd, 0, 0, 0, 0x11, 0, 0, 0, 0x19, 0, 0, 0, 0x21, 0, 0, 0, 0x31, 0, 0, 0
	.byte 0x41, 0, 0, 0, 0x61, 0, 0, 0, 0x81, 0, 0, 0, 0xc1, 0, 0, 0, 1, 1, 0, 0, 0x81, 1, 0, 0
	.byte 1, 2, 0, 0, 1, 3, 0, 0, 1, 4, 0, 0, 1, 6, 0, 0, 1, 8, 0, 0, 1, 0xc, 0, 0
	.byte 1, 0x10, 0, 0, 1, 0x18, 0, 0, 1, 0x20, 0, 0, 1, 0x30, 0, 0, 1, 0x40, 0, 0, 1, 0x60, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0
	.globl data_664170
data_664170:
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0
	.byte 2, 0, 0, 0, 2, 0, 0, 0, 3, 0, 0, 0, 3, 0, 0, 0, 4, 0, 0, 0, 4, 0, 0, 0
	.byte 5, 0, 0, 0, 5, 0, 0, 0, 6, 0, 0, 0, 6, 0, 0, 0, 7, 0, 0, 0, 7, 0, 0, 0
	.byte 8, 0, 0, 0, 8, 0, 0, 0, 9, 0, 0, 0, 9, 0, 0, 0, 0xa, 0, 0, 0, 0xa, 0, 0, 0
	.byte 0xb, 0, 0, 0, 0xb, 0, 0, 0, 0xc, 0, 0, 0, 0xc, 0, 0, 0, 0xd, 0, 0, 0, 0xd, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0
	.globl data_6641f0
data_6641f0:
	.zero 8
	.globl jpt_80A18
jpt_80A18:
	.byte 0x7f, 0xc7, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0x22, 0xc8, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff
	.byte 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff
	.byte 0xb7, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff
	.byte 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff
	.byte 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff, 0xf8, 0xcc, 0xa1, 0xff
	.byte 0xae, 0xcc, 0xa1, 0xff
	.globl jpt_85DC4
jpt_85DC4:
	.byte 0x52, 0x1b, 0xa2, 0xff, 0x52, 0x1b, 0xa2, 0xff, 0x7f, 0x1b, 0xa2, 0xff, 0x61, 0x1b, 0xa2, 0xff, 0xff, 0x1b, 0xa2, 0xff, 0xd9, 0x1b, 0xa2, 0xff
	.globl jpt_868E6
jpt_868E6:
	.byte 0x1c, 0x29, 0xa2, 0xff, 0x1c, 0x29, 0xa2, 0xff, 0x5c, 0x26, 0xa2, 0xff, 0xb8, 0x26, 0xa2, 0xff, 0xe2, 0x27, 0xa2, 0xff, 0xcd, 0x26, 0xa2, 0xff
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.globl data_6642b0
data_6642b0:
	.byte 0x3e, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0xff, 0, 0, 0
	.globl data_6642c0
data_6642c0:
	.byte 0x39, 0, 0, 0, 1, 0, 0, 0, 2, 0, 0, 0, 0xff, 0xff, 0, 0
	.globl data_6642d0
data_6642d0:
	.byte 0xc, 0, 0, 0, 4, 0, 0, 0, 2, 0, 0, 0, 0xff, 0xff, 0, 0
	.globl data_6642e0
data_6642e0:
	.byte 0x1e, 0, 0, 0, 4, 0, 0, 0, 1, 0, 0, 0, 0xff, 0, 0, 0
	.globl data_6642f0
data_6642f0:
	.byte 3, 0, 0, 0, 4, 0, 0, 0, 4, 0, 0, 0, 0xff, 0xf, 0, 0
	.globl byte_664300
byte_664300:
	.byte 0xbf
	.globl byte_664301
byte_664301:
	.byte 0x19
	.globl byte_664302
byte_664302:
	.byte 0x20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.globl _ZN7convert12_GLOBAL__N_110kRowColumnE
_ZN7convert12_GLOBAL__N_110kRowColumnE:
	.asciz "BA180AFB232D1B4B="
	.zero 14
	.globl data_664330
data_664330:
	.byte 0, 0, 0, 0, 2, 0, 0, 0, 3, 0, 0, 0, 5, 0, 0, 0, 7, 0, 0, 0, 0xb, 0, 0, 0
	.byte 0xd, 0, 0, 0, 0x11, 0, 0, 0, 0x13, 0, 0, 0, 0x17, 0, 0, 0, 0x1d, 0, 0, 0, 0x1f, 0, 0, 0
	.byte 0x25, 0, 0, 0, 0x29, 0, 0, 0, 0x2b, 0, 0, 0, 0x2f, 0, 0, 0, 0x35, 0, 0, 0, 0x3b, 0, 0, 0
	.byte 0x3d, 0, 0, 0, 0x43, 0, 0, 0, 0x47, 0, 0, 0, 0x49, 0, 0, 0, 0x4f, 0, 0, 0, 0x53, 0, 0, 0
	.byte 0x59, 0, 0, 0, 0x61, 0, 0, 0, 0x65, 0, 0, 0, 0x67, 0, 0, 0, 0x6b, 0, 0, 0, 0x6d, 0, 0, 0
	.byte 0x71, 0, 0, 0, 0x7f, 0, 0, 0, 0x83, 0, 0, 0, 0x89, 0, 0, 0, 0x8b, 0, 0, 0, 0x95, 0, 0, 0
	.byte 0x97, 0, 0, 0, 0x9d, 0, 0, 0, 0xa3, 0, 0, 0, 0xa7, 0, 0, 0, 0xad, 0, 0, 0, 0xb3, 0, 0, 0
	.byte 0xb5, 0, 0, 0, 0xbf, 0, 0, 0, 0xc1, 0, 0, 0, 0xc5, 0, 0, 0, 0xc7, 0, 0, 0, 0xd3, 0, 0, 0
	.globl data_6643f0
data_6643f0:
	.byte 1, 0, 0, 0, 0xb, 0, 0, 0, 0xd, 0, 0, 0, 0x11, 0, 0, 0, 0x13, 0, 0, 0, 0x17, 0, 0, 0
	.byte 0x1d, 0, 0, 0, 0x1f, 0, 0, 0, 0x25, 0, 0, 0, 0x29, 0, 0, 0, 0x2b, 0, 0, 0, 0x2f, 0, 0, 0
	.byte 0x35, 0, 0, 0, 0x3b, 0, 0, 0, 0x3d, 0, 0, 0, 0x43, 0, 0, 0, 0x47, 0, 0, 0, 0x49, 0, 0, 0
	.byte 0x4f, 0, 0, 0, 0x53, 0, 0, 0, 0x59, 0, 0, 0, 0x61, 0, 0, 0, 0x65, 0, 0, 0, 0x67, 0, 0, 0
	.byte 0x6b, 0, 0, 0, 0x6d, 0, 0, 0, 0x71, 0, 0, 0, 0x79, 0, 0, 0, 0x7f, 0, 0, 0, 0x83, 0, 0, 0
	.byte 0x89, 0, 0, 0, 0x8b, 0, 0, 0, 0x8f, 0, 0, 0, 0x95, 0, 0, 0, 0x97, 0, 0, 0, 0x9d, 0, 0, 0
	.byte 0xa3, 0, 0, 0, 0xa7, 0, 0, 0, 0xa9, 0, 0, 0, 0xad, 0, 0, 0, 0xb3, 0, 0, 0, 0xb5, 0, 0, 0
	.byte 0xbb, 0, 0, 0, 0xbf, 0, 0, 0, 0xc1, 0, 0, 0, 0xc5, 0, 0, 0, 0xc7, 0, 0, 0, 0xd1, 0, 0, 0
	.globl _ZN12_GLOBAL__N_15kHomeE
_ZN12_GLOBAL__N_15kHomeE:
	.asciz "/data/"
	.zero 1
	.globl byte_6644b8
byte_6644b8:
	.byte 0x10
	.globl byte_6644b9
byte_6644b9:
	.byte 0x20
	.globl short_6644ba
short_6644ba:
	.short 0x10
	.globl short_6644bc
short_6644bc:
	.short 0x20
	.globl short_6644be
short_6644be:
	.short 8
	.globl jpt_936AA
jpt_936AA:
	.byte 0xec, 0xf1, 0xa2, 0xff, 0xec, 0xf1, 0xa2, 0xff, 0x3b, 0xf2, 0xa2, 0xff, 0xfb, 0xf1, 0xa2, 0xff, 0xf8, 0xf2, 0xa2, 0xff, 0x62, 0xf2, 0xa2, 0xff
	.globl jpt_93BF1
jpt_93BF1:
	.byte 0xd0, 0xf9, 0xa2, 0xff, 0xd0, 0xf9, 0xa2, 0xff, 0x1b, 0xf7, 0xa2, 0xff, 0x45, 0xf7, 0xa2, 0xff, 0x90, 0xf8, 0xa2, 0xff, 0x84, 0xf7, 0xa2, 0xff
	.globl _ZN7convert12_GLOBAL__N_15kNoteE
_ZN7convert12_GLOBAL__N_15kNoteE:
	.asciz ".done.txt"
	.zero 6
	.globl _ZN7convert12_GLOBAL__N_19kHeadLineE
_ZN7convert12_GLOBAL__N_19kHeadLineE:
	.asciz "converted models 1"
	.zero 13
	.globl aAbcdefghijklmn
aAbcdefghijklmn:
	.asciz "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+-"
	.zero 7
	.globl KERNEL_OFFSET_PROC_P_UCRED
KERNEL_OFFSET_PROC_P_UCRED:
	.asciz "@"
	.zero 6
	.globl KERNEL_OFFSET_PROC_P_FD
KERNEL_OFFSET_PROC_P_FD:
	.asciz "H"
	.zero 6
	.globl data_664578
data_664578:
	.byte 0xbc, 0, 0, 0, 0, 0, 0, 0
	.globl data_664580
data_664580:
	.byte 0, 2, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0
	.byte 0xc, 0, 0, 0, 0, 0, 0, 0, 0x14, 0, 0, 0, 0, 0, 0, 0, 0x18, 0, 0, 0, 0, 0, 0, 0
	.byte 0x30, 0, 0, 0, 0, 0, 0, 0, 0x58, 0, 0, 0, 0, 0, 0, 0, 0x60, 0, 0, 0, 0, 0, 0, 0
	.byte 0x80, 0, 0, 0, 0, 0, 0, 0, 0x10, 0, 0, 0, 0, 0, 0, 0, 0x18, 0, 0, 0, 0, 0, 0, 0
	.globl jpt_9EB84
jpt_9EB84:
	.byte 0x60, 0xa6, 0xa3, 0xff, 0x8f, 0xa5, 0xa3, 0xff, 0xa6, 0xa5, 0xa3, 0xff, 0x8f, 0xa5, 0xa3, 0xff, 0x8f, 0xa5, 0xa3, 0xff, 0x41, 0xa6, 0xa3, 0xff
	.byte 0x27, 0xa6, 0xa3, 0xff, 0x8f, 0xa5, 0xa3, 0xff, 0x8f, 0xa5, 0xa3, 0xff, 0x8f, 0xa5, 0xa3, 0xff, 0x8f, 0xa5, 0xa3, 0xff, 0x8f, 0xa5, 0xa3, 0xff
	.byte 0x8f, 0xa5, 0xa3, 0xff, 0x8f, 0xa5, 0xa3, 0xff, 0x8f, 0xa5, 0xa3, 0xff, 0x8f, 0xa5, 0xa3, 0xff, 0x8f, 0xa5, 0xa3, 0xff, 0x8f, 0xa5, 0xa3, 0xff
	.byte 0x8f, 0xa5, 0xa3, 0xff, 0x8f, 0xa5, 0xa3, 0xff, 0x8f, 0xa5, 0xa3, 0xff, 0x8f, 0xa5, 0xa3, 0xff, 0x8f, 0xa5, 0xa3, 0xff, 0xf6, 0xa5, 0xa3, 0xff
	.byte 0x8f, 0xa5, 0xa3, 0xff, 0xcf, 0xa5, 0xa3, 0xff, 0xd, 0xa6, 0xa3, 0xff, 0xe6, 0xa5, 0xa3, 0xff, 0x85, 0xa5, 0xa3, 0xff
	.globl jpt_9EE51
jpt_9EE51:
	.byte 0x1c, 0xa8, 0xa3, 0xff, 0xcb, 0xa9, 0xa3, 0xff, 0xcb, 0xa9, 0xa3, 0xff, 0xcb, 0xa9, 0xa3, 0xff, 0xcb, 0xa9, 0xa3, 0xff, 0xff, 0xa7, 0xa3, 0xff
	.byte 0xff, 0xa7, 0xa3, 0xff, 0xec, 0xa8, 0xa3, 0xff
	.globl jpt_A00B8
jpt_A00B8:
	.byte 0xbd, 0xba, 0xa3, 0xff, 0x2f, 0xba, 0xa3, 0xff, 0x28, 0xba, 0xa3, 0xff, 0x2f, 0xba, 0xa3, 0xff, 0x2f, 0xba, 0xa3, 0xff, 0x46, 0xba, 0xa3, 0xff
	.byte 0x7f, 0xba, 0xa3, 0xff, 0x96, 0xba, 0xa3, 0xff, 0x76, 0xba, 0xa3, 0xff, 0x2f, 0xba, 0xa3, 0xff, 0x2f, 0xba, 0xa3, 0xff, 0x2f, 0xba, 0xa3, 0xff
	.byte 0x2f, 0xba, 0xa3, 0xff, 0x2f, 0xba, 0xa3, 0xff, 0x2f, 0xba, 0xa3, 0xff, 0x2f, 0xba, 0xa3, 0xff, 0x2f, 0xba, 0xa3, 0xff, 0x2f, 0xba, 0xa3, 0xff
	.byte 0x2f, 0xba, 0xa3, 0xff, 0x2f, 0xba, 0xa3, 0xff, 0x2f, 0xba, 0xa3, 0xff, 0x2f, 0xba, 0xa3, 0xff, 0x2f, 0xba, 0xa3, 0xff, 0xa6, 0xba, 0xa3, 0xff
	.globl jpt_A0402
jpt_A0402:
	.byte 0x9c, 0xbd, 0xa3, 0xff, 0x7e, 0xbe, 0xa3, 0xff, 0x7e, 0xbe, 0xa3, 0xff, 0x7e, 0xbe, 0xa3, 0xff, 0x7e, 0xbe, 0xa3, 0xff, 0x30, 0xbd, 0xa3, 0xff
	.byte 0x30, 0xbd, 0xa3, 0xff, 0x1c, 0xbe, 0xa3, 0xff, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.globl data_664700
data_664700:
	.byte 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff

	.section .leonida.init_array,"a",@progbits
	.globl __init_array_start
__init_array_start:
	.quad 0		// filled in when the program is loaded: _GLOBAL__sub_I_prepare_cpp

	.section .leonida.fini_array,"a",@progbits

	.section .leonida.dynamic,"a",@progbits
	.globl record_668000
record_668000:
	.byte 1, 0, 0, 0, 0, 0, 0, 0
	.globl data_668008
data_668008:
	.byte 0xe2, 0x20, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0xf5, 0x20, 0, 0, 0, 0, 0, 0
	.byte 1, 0, 0, 0, 0, 0, 0, 0, 0xd, 0x21, 0, 0, 0, 0, 0, 0, 0xfb, 0xff, 0xff, 0x6f, 0, 0, 0, 0
	.byte 0, 0, 0, 8, 0, 0, 0, 0, 0x15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 7, 0, 0, 0, 0, 0, 0, 0, 0x40, 0xe0, 0xb, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0
	.byte 0xd8, 0xc6, 0, 0, 0, 0, 0, 0, 9, 0, 0, 0, 0, 0, 0, 0, 0x18, 0, 0, 0, 0, 0, 0, 0
	.byte 0xf9, 0xff, 0xff, 0x6f, 0, 0, 0, 0, 0xc4, 7, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0
	.byte 0x68, 0x86, 0xb, 0, 0, 0, 0, 0, 0xb, 0, 0, 0, 0, 0, 0, 0, 0x18, 0, 0, 0, 0, 0, 0, 0
	.byte 5, 0, 0, 0, 0, 0, 0, 0, 0x20, 0xbf, 0xb, 0, 0, 0, 0, 0, 0xa, 0, 0, 0, 0, 0, 0, 0
	.byte 0x1c, 0x21, 0, 0, 0, 0, 0, 0, 0xf5, 0xfe, 0xff, 0x6f, 0, 0, 0, 0, 0x28, 0xb4, 0xb, 0, 0, 0, 0, 0
	.byte 0x20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x21, 0, 0, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0x19, 0, 0, 0, 0, 0, 0, 0, 0x10, 0x47, 0x66, 0, 0, 0, 0, 0
	.byte 0x1b, 0, 0, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0x1a, 0, 0, 0, 0, 0, 0, 0
	.byte 0x18, 0x47, 0x66, 0, 0, 0, 0, 0, 0x1c, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0

	.section .leonida.data,"aw",@progbits
	.quad 0		// filled in when the program is loaded: _ZTISt9exception
	.globl DW_ref___gxx_personality_v0
DW_ref___gxx_personality_v0:
	.quad 0		// filled in when the program is loaded: __gxx_personality_v0
	.globl __cxa_terminate_handler
__cxa_terminate_handler:
	.quad 0		// filled in when the program is loaded: _ZL28demangling_terminate_handlerv
	.globl __cxa_unexpected_handler
__cxa_unexpected_handler:
	.quad 0		// filled in when the program is loaded: _ZL29demangling_unexpected_handlerv
	.globl _ZL5cause
_ZL5cause:
	.quad 0		// filled in when the program is loaded: aUncaught
	.globl unw_local_addr_space
unw_local_addr_space:
	.quad 0		// filled in when the program is loaded: data_671f40
	.globl _ZN9libunwind13DwarfFDECacheINS_17LocalAddressSpaceEE7_bufferE
_ZN9libunwind13DwarfFDECacheINS_17LocalAddressSpaceEE7_bufferE:
	.quad 0		// filled in when the program is loaded: data_671f50
	.globl _ZN9libunwind13DwarfFDECacheINS_17LocalAddressSpaceEE11_bufferUsedE
_ZN9libunwind13DwarfFDECacheINS_17LocalAddressSpaceEE11_bufferUsedE:
	.quad 0		// filled in when the program is loaded: data_671f50
	.globl _ZN9libunwind13DwarfFDECacheINS_17LocalAddressSpaceEE10_bufferEndE
_ZN9libunwind13DwarfFDECacheINS_17LocalAddressSpaceEE10_bufferEndE:
	.quad 0		// filled in when the program is loaded: _ZGVZNSt3__116generic_categoryEvE6helper
	.globl _ZZNSt3__116generic_categoryEvE6helper
_ZZNSt3__116generic_categoryEvE6helper:
	.quad 0		// filled in when the program is loaded: pointer_cdf60
	.globl _ZZNSt3__115system_categoryEvE6helper
_ZZNSt3__115system_categoryEvE6helper:
	.quad 0		// filled in when the program is loaded: pointer_cdfa8
	.globl _ZZNSt3__115future_categoryEvE6helper
_ZZNSt3__115future_categoryEvE6helper:
	.quad 0		// filled in when the program is loaded: pointer_ce358
	.globl _ZZNSt3__112__get_sp_mutEPKvE4muts
_ZZNSt3__112__get_sp_mutEPKvE4muts:
	.quad 0		// filled in when the program is loaded: data_672790
	.quad 0		// filled in when the program is loaded: data_672798
	.quad 0		// filled in when the program is loaded: data_6727a0
	.quad 0		// filled in when the program is loaded: data_6727a8
	.quad 0		// filled in when the program is loaded: data_6727b0
	.quad 0		// filled in when the program is loaded: data_6727b8
	.quad 0		// filled in when the program is loaded: data_6727c0
	.quad 0		// filled in when the program is loaded: data_6727c8
	.quad 0		// filled in when the program is loaded: data_6727d0
	.quad 0		// filled in when the program is loaded: data_6727d8
	.quad 0		// filled in when the program is loaded: data_6727e0
	.quad 0		// filled in when the program is loaded: data_6727e8
	.quad 0		// filled in when the program is loaded: data_6727f0
	.quad 0		// filled in when the program is loaded: data_6727f8
	.quad 0		// filled in when the program is loaded: data_672800
	.quad 0		// filled in when the program is loaded: data_672808
	.quad 0		// filled in when the program is loaded: data_672810
	.quad 0		// filled in when the program is loaded: data_672818
	.quad 0		// filled in when the program is loaded: data_672820
	.quad 0		// filled in when the program is loaded: data_672828
	.quad 0		// filled in when the program is loaded: data_672830
	.quad 0		// filled in when the program is loaded: data_672838
	.quad 0		// filled in when the program is loaded: data_672840
	.quad 0		// filled in when the program is loaded: data_672848
	.quad 0		// filled in when the program is loaded: data_672850
	.quad 0		// filled in when the program is loaded: data_672858
	.quad 0		// filled in when the program is loaded: data_672860
	.quad 0		// filled in when the program is loaded: data_672868
	.quad 0		// filled in when the program is loaded: data_672870
	.quad 0		// filled in when the program is loaded: data_672878
	.quad 0		// filled in when the program is loaded: data_672880
	.quad 0		// filled in when the program is loaded: data_672888
	.globl g_say_all
g_say_all:
	.asciz "/data/leonida/logs/goodloader.log"
	.zero 222
	.globl long_66c260
long_66c260:
	.zero 16392
	.globl g_run
g_run:
	.zero 4
	.globl fd
fd:
	.long 0xffffffff
	.globl long_670270
long_670270:
	.zero 8
	.globl long_670278
long_670278:
	.zero 8
	.globl long_670280
long_670280:
	.zero 8
	.globl long_670288
long_670288:
	.zero 8
	.globl long_670290
long_670290:
	.zero 8
	.globl long_670298
long_670298:
	.zero 8
	.globl int_6702a0
int_6702a0:
	.zero 4
	.globl int_6702a4
int_6702a4:
	.zero 4
	.globl int_6702a8
int_6702a8:
	.zero 4
	.globl int_6702ac
int_6702ac:
	.zero 4
	.globl int_6702b0
int_6702b0:
	.zero 8
	.globl block_6702b8
block_6702b8:
	.zero 4
	.globl data_6702bc
data_6702bc:
	.zero 4
	.globl data_6702c0
data_6702c0:
	.zero 4
	.globl data_6702c4
data_6702c4:
	.zero 4
	.globl data_6702c8
data_6702c8:
	.zero 4
	.globl data_6702cc
data_6702cc:
	.zero 4
	.globl data_6702d0
data_6702d0:
	.zero 4
	.globl data_6702d4
data_6702d4:
	.zero 4
	.globl block_6702d8
block_6702d8:
	.zero 4
	.globl data_6702dc
data_6702dc:
	.zero 28
	.globl block_6702f8
block_6702f8:
	.zero 32
	.globl block_670318
block_670318:
	.zero 32
	.globl block_670338
block_670338:
	.zero 32
	.globl block_670358
block_670358:
	.zero 16
	.globl data_670368
data_670368:
	.zero 4
	.globl data_67036c
data_67036c:
	.zero 4
	.globl data_670370
data_670370:
	.zero 4
	.globl data_670374
data_670374:
	.zero 4
	.globl data_670378
data_670378:
	.zero 159
	.globl byte_670417
byte_670417:
	.zero 1405
	.globl block_670994
block_670994:
	.zero 16
	.globl long_6709a4
long_6709a4:
	.zero 8
	.globl int_6709ac
int_6709ac:
	.zero 8
	.globl int_6709b4
int_6709b4:
	.zero 4708
	.globl g_disk
g_disk:
	.zero 8
	.globl data_671c20
data_671c20:
	.zero 4
	.globl data_671c24
data_671c24:
	.zero 4
	.globl data_671c28
data_671c28:
	.zero 8
	.globl data_671c30
data_671c30:
	.byte 0xff, 0xff, 0xff, 0xff
	.globl data_671c34
data_671c34:
	.byte 0xff, 0xff, 0xff, 0xff
	.globl block_671c38
block_671c38:
	.zero 8
	.globl data_671c40
data_671c40:
	.zero 24
	.globl block_671c58
block_671c58:
	.zero 8
	.globl data_671c60
data_671c60:
	.zero 8
	.globl data_671c68
data_671c68:
	.zero 16
	.globl data_671c78
data_671c78:
	.zero 8
	.globl block_671c80
block_671c80:
	.zero 8
	.globl data_671c88
data_671c88:
	.zero 16
	.globl data_671c98
data_671c98:
	.zero 16
	.globl data_671ca8
data_671ca8:
	.zero 16
	.globl g_data_shown
g_data_shown:
	.long 1
	.globl g_pak
g_pak:
	.long 0xffffffff
	.globl g_install_lock
g_install_lock:
	.long 0xffffffff, 0
	.globl data_671cc8
data_671cc8:
	.byte 8, 0, 0, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.quad 0		// filled in when the program is loaded: data_6641f0
	.quad 0		// filled in when the program is loaded: _ZTISt9exception
	.globl rw_pair_0
rw_pair_0:
	.long 0xffffffff
	.globl rw_pair_1
rw_pair_1:
	.long 0xffffffff
	.globl rw_pipe_0
rw_pipe_0:
	.long 0xffffffff
	.globl rw_pipe_1
rw_pipe_1:
	.long 0xffffffff
	.globl proc_cache_counter
proc_cache_counter:
	.long 0xffffffff
	.globl __crt_reg_backup
__crt_reg_backup:
	.zero 8

	.section .leonida.bss,"aw",@nobits
	.globl data_671d10
data_671d10:
	.skip 8
	.globl _ZN10__cxxabiv112_GLOBAL__N_14key_E
_ZN10__cxxabiv112_GLOBAL__N_14key_E:
	.skip 8
	.globl _ZN10__cxxabiv112_GLOBAL__N_15flag_E
_ZN10__cxxabiv112_GLOBAL__N_15flag_E:
	.skip 16
	.globl _ZN12_GLOBAL__N_110heap_mutexE
_ZN12_GLOBAL__N_110heap_mutexE:
	.skip 8
	.globl data_671d38
data_671d38:
	.skip 8
	.globl data_671d40
data_671d40:
	.skip 12
	.globl data_671d4c
data_671d4c:
	.skip 364
	.globl int_671eb8
int_671eb8:
	.skip 12
	.globl long_671ec4
long_671ec4:
	.skip 124
	.globl data_671f40
data_671f40:
	.skip 1
	.globl _ZZ7logAPIsE7checked
_ZZ7logAPIsE7checked:
	.skip 1
	.globl _ZZ7logAPIsE3log
_ZZ7logAPIsE3log:
	.skip 1
	.globl _ZZ12logUnwindingE7checked
_ZZ12logUnwindingE7checked:
	.skip 1
	.globl _ZZ12logUnwindingE3log
_ZZ12logUnwindingE3log:
	.skip 1
	.globl _ZZ8logDWARFE7checked
_ZZ8logDWARFE7checked:
	.skip 1
	.globl _ZZ8logDWARFE3log
_ZZ8logDWARFE3log:
	.skip 2
	.globl _ZN9libunwind13DwarfFDECacheINS_17LocalAddressSpaceEE5_lockE
_ZN9libunwind13DwarfFDECacheINS_17LocalAddressSpaceEE5_lockE:
	.skip 8
	.globl data_671f50
data_671f50:
	.skip 2048
	.globl _ZGVZNSt3__116generic_categoryEvE6helper
_ZGVZNSt3__116generic_categoryEvE6helper:
	.skip 8
	.globl _ZGVZNSt3__115system_categoryEvE6helper
_ZGVZNSt3__115system_categoryEvE6helper:
	.skip 8
	.globl _ZN10__cxxabiv112_GLOBAL__N_112GlobalStaticINS0_13LibcppCondVarEE8instanceE
_ZN10__cxxabiv112_GLOBAL__N_112GlobalStaticINS0_13LibcppCondVarEE8instanceE:
	.skip 8
	.globl data_672768
data_672768:
	.skip 8
	.globl data_672770
data_672770:
	.skip 8
	.globl data_672778
data_672778:
	.skip 8
	.globl data_672780
data_672780:
	.skip 8
	.globl data_672788
data_672788:
	.skip 8
	.globl data_672790
data_672790:
	.skip 8
	.globl data_672798
data_672798:
	.skip 8
	.globl data_6727a0
data_6727a0:
	.skip 8
	.globl data_6727a8
data_6727a8:
	.skip 8
	.globl data_6727b0
data_6727b0:
	.skip 8
	.globl data_6727b8
data_6727b8:
	.skip 8
	.globl data_6727c0
data_6727c0:
	.skip 8
	.globl data_6727c8
data_6727c8:
	.skip 8
	.globl data_6727d0
data_6727d0:
	.skip 8
	.globl data_6727d8
data_6727d8:
	.skip 8
	.globl data_6727e0
data_6727e0:
	.skip 8
	.globl data_6727e8
data_6727e8:
	.skip 8
	.globl data_6727f0
data_6727f0:
	.skip 8
	.globl data_6727f8
data_6727f8:
	.skip 8
	.globl data_672800
data_672800:
	.skip 8
	.globl data_672808
data_672808:
	.skip 8
	.globl data_672810
data_672810:
	.skip 8
	.globl data_672818
data_672818:
	.skip 8
	.globl data_672820
data_672820:
	.skip 8
	.globl data_672828
data_672828:
	.skip 8
	.globl data_672830
data_672830:
	.skip 8
	.globl data_672838
data_672838:
	.skip 8
	.globl data_672840
data_672840:
	.skip 8
	.globl data_672848
data_672848:
	.skip 8
	.globl data_672850
data_672850:
	.skip 8
	.globl data_672858
data_672858:
	.skip 8
	.globl data_672860
data_672860:
	.skip 8
	.globl data_672868
data_672868:
	.skip 8
	.globl data_672870
data_672870:
	.skip 8
	.globl data_672878
data_672878:
	.skip 8
	.globl data_672880
data_672880:
	.skip 8
	.globl data_672888
data_672888:
	.skip 8
	.globl g_born
g_born:
	.skip 8
	.globl g_game
g_game:
	.skip 8
	.globl base_glob
base_glob:
	.skip 16
	.globl say_part
say_part:
	.skip 1398
	.globl byte_672e26
byte_672e26:
	.skip 2
	.globl say_used
say_used:
	.skip 8
	.globl g_say_lock
g_say_lock:
	.skip 8
	.globl data_672e38
data_672e38:
	.skip 256
	.globl long_672f38
long_672f38:
	.skip 1948
	.globl long_6736d4
long_6736d4:
	.skip 12
	.globl int_6736e0
int_6736e0:
	.skip 5492
	.globl long_674c54
long_674c54:
	.skip 8
	.globl long_674c5c
long_674c5c:
	.skip 8932
	.globl g_loose_refused
g_loose_refused:
	.skip 8
	.globl g_mods
g_mods:
	.skip 352
	.globl s1
s1:
	.skip 11260
	.globl int_679ca4
int_679ca4:
	.skip 4
	.globl int_679ca8
int_679ca8:
	.skip 284
	.globl int_679dc4
int_679dc4:
	.skip 8336
	.globl int_67be54
int_67be54:
	.skip 784
	.globl long_67c164
long_67c164:
	.skip 72
	.globl int_67c1ac
int_67c1ac:
	.skip 1984
	.globl byte_67c96c
byte_67c96c:
	.skip 1
	.globl byte_67c96d
byte_67c96d:
	.skip 71
	.globl long_67c9b4
long_67c9b4:
	.skip 17424
	.globl int_680dc4
int_680dc4:
	.skip 8
	.globl long_680dcc
long_680dcc:
	.skip 8
	.globl byte_680dd4
byte_680dd4:
	.skip 1
	.globl byte_680dd5
byte_680dd5:
	.skip 7
	.globl long_680ddc
long_680ddc:
	.skip 8
	.globl long_680de4
long_680de4:
	.skip 1056
	.globl byte_681204
byte_681204:
	.skip 4
	.globl int_681208
int_681208:
	.skip 4
	.globl int_68120c
int_68120c:
	.skip 8
	.globl long_681214
long_681214:
	.skip 144
	.globl int_6812a4
int_6812a4:
	.skip 4
	.globl int_6812a8
int_6812a8:
	.skip 188
	.globl int_681364
int_681364:
	.skip 4
	.globl int_681368
int_681368:
	.skip 12
	.globl int_681374
int_681374:
	.skip 4
	.globl int_681378
int_681378:
	.skip 3244
	.globl int_682024
int_682024:
	.skip 3600
	.globl int_682e34
int_682e34:
	.skip 4
	.globl int_682e38
int_682e38:
	.skip 4
	.globl int_682e3c
int_682e3c:
	.skip 8
	.globl long_682e44
long_682e44:
	.skip 28
	.globl int_682e60
int_682e60:
	.skip 4
	.globl long_682e64
long_682e64:
	.skip 121060
	.globl int_6a0748
int_6a0748:
	.skip 8
	.globl buf
buf:
	.skip 8
	.globl n
n:
	.skip 8
	.globl int_6a0760
int_6a0760:
	.skip 8
	.globl int_6a0768
int_6a0768:
	.skip 8
	.globl find_process_told
find_process_told:
	.skip 4
	.globl g_code_count
g_code_count:
	.skip 4
	.globl data_6a0778
data_6a0778:
	.skip 8192
	.globl int_6a2778
int_6a2778:
	.skip 8
	.globl data_6a2780
data_6a2780:
	.skip 4
	.globl int_6a2784
int_6a2784:
	.skip 28
	.globl data_6a27a0
data_6a27a0:
	.skip 8
	.globl long_6a27a8
long_6a27a8:
	.skip 24
	.globl data_6a27c0
data_6a27c0:
	.skip 8
	.globl long_6a27c8
long_6a27c8:
	.skip 8
	.globl data_6a27d0
data_6a27d0:
	.skip 8
	.globl block_6a27d8
block_6a27d8:
	.skip 40
	.globl tell_needs_text
tell_needs_text:
	.skip 600
	.globl g_needing
g_needing:
	.skip 8
	.globl data_6a2a60
data_6a2a60:
	.skip 65536
	.globl mod_roots_path
mod_roots_path:
	.skip 64
	.globl s
s:
	.skip 1088
	.globl suspected_known
suspected_known:
	.skip 8
	.globl g_suspects
g_suspects:
	.skip 8
	.globl data_6b2ef0
data_6b2ef0:
	.skip 8
	.globl long_6b2ef8
long_6b2ef8:
	.skip 8
	.globl g_own_authid
g_own_authid:
	.skip 16
	.globl data_6b2f10
data_6b2f10:
	.skip 16
	.globl g_own_known
g_own_known:
	.skip 4
	.globl g_ended_well
g_ended_well:
	.skip 12
	.globl data_6b2f30
data_6b2f30:
	.skip 1
	.globl data_6b2f31
data_6b2f31:
	.skip 3199
	.globl prepare_idle_wait
prepare_idle_wait:
	.skip 16
	.globl data_6b3bc0
data_6b3bc0:
	.skip 4096
	.globl data_6b4bc0
data_6b4bc0:
	.skip 4096
	.globl g_proven
g_proven:
	.skip 4
	.globl g_only_data
g_only_data:
	.skip 4
	.globl g_page_marks
g_page_marks:
	.skip 7
	.globl data_6b5bcf
data_6b5bcf:
	.skip 1
	.globl page_tables_known
page_tables_known:
	.skip 8
	.globl page_tables_tables
page_tables_tables:
	.skip 8
	.globl g_record
g_record:
	.skip 8
	.globl g_record_odd
g_record_odd:
	.skip 4
	.globl g_ours_count
g_ours_count:
	.skip 4
	.globl data_6b5bf0
data_6b5bf0:
	.skip 8
	.globl data_6b5bf8
data_6b5bf8:
	.skip 248
	.globl game_alive_told
game_alive_told:
	.skip 4
	.globl watch_costs_told
watch_costs_told:
	.skip 4
	.globl g_log_seen
g_log_seen:
	.skip 8
	.globl say_ring_line
say_ring_line:
	.skip 1
	.globl nptr
nptr:
	.skip 1399
	.globl say_ring_used
say_ring_used:
	.skip 8
	.globl sync_files_at_t
sync_files_at_t:
	.skip 136
	.globl byte_6b6308
byte_6b6308:
	.skip 12348
	.globl int_6b9344
int_6b9344:
	.skip 22332
	.globl data_6bea80
data_6bea80:
	.skip 10452
	.globl int_6c1354
int_6c1354:
	.skip 8
	.globl int_6c135c
int_6c135c:
	.skip 8
	.globl long_6c1364
long_6c1364:
	.skip 4096
	.globl int_6c2364
int_6c2364:
	.skip 4
	.globl int_6c2368
int_6c2368:
	.skip 4
	.globl int_6c236c
int_6c236c:
	.skip 4
	.globl int_6c2370
int_6c2370:
	.skip 8228
	.globl int_6c4394
int_6c4394:
	.skip 48
	.globl int_6c43c4
int_6c43c4:
	.skip 4
	.globl int_6c43c8
int_6c43c8:
	.skip 64
	.globl byte_6c4408
byte_6c4408:
	.skip 4
	.globl byte_6c440c
byte_6c440c:
	.skip 8
	.globl block_6c4414
block_6c4414:
	.skip 16
	.globl block_6c4424
block_6c4424:
	.skip 16
	.globl block_6c4434
block_6c4434:
	.skip 16
	.globl block_6c4444
block_6c4444:
	.skip 16
	.globl block_6c4454
block_6c4454:
	.skip 16
	.globl block_6c4464
block_6c4464:
	.skip 16
	.globl long_6c4474
long_6c4474:
	.skip 8
	.globl int_6c447c
int_6c447c:
	.skip 1540
	.globl data_6c4a80
data_6c4a80:
	.skip 1024
	.globl g_homes_0
g_homes_0:
	.skip 8
	.globl g_homes_1
g_homes_1:
	.skip 8
	.globl data_6c4e90
data_6c4e90:
	.skip 2048
	.globl g_tmp_told
g_tmp_told:
	.skip 8
	.globl g_left_out_0
g_left_out_0:
	.skip 8
	.globl g_left_out_1
g_left_out_1:
	.skip 8
	.globl g_shift
g_shift:
	.skip 8
	.globl g_hidden
g_hidden:
	.skip 4
	.globl read_mode_told
read_mode_told:
	.skip 4
	.globl hidden_game_seen_pid
hidden_game_seen_pid:
	.skip 8
	.globl hidden_game_since
hidden_game_since:
	.skip 8
	.globl data_6c56c8
data_6c56c8:
	.skip 16
	.globl long_6c56d8
long_6c56d8:
	.skip 40
	.globl long_6c5700
long_6c5700:
	.skip 40
	.globl long_6c5728
long_6c5728:
	.skip 40
	.globl long_6c5750
long_6c5750:
	.skip 40
	.globl long_6c5778
long_6c5778:
	.skip 40
	.globl long_6c57a0
long_6c57a0:
	.skip 40
	.globl block_6c57c8
block_6c57c8:
	.skip 24
	.globl block_6c57e0
block_6c57e0:
	.skip 16
	.globl long_6c57f0
long_6c57f0:
	.skip 8
	.globl long_6c57f8
long_6c57f8:
	.skip 8
	.globl long_6c5800
long_6c5800:
	.skip 8
	.globl long_6c5808
long_6c5808:
	.skip 8
	.globl long_6c5810
long_6c5810:
	.skip 8
	.globl long_6c5818
long_6c5818:
	.skip 8
	.globl long_6c5820
long_6c5820:
	.skip 8
	.globl long_6c5828
long_6c5828:
	.skip 8
	.globl long_6c5830
long_6c5830:
	.skip 8
	.globl block_6c5838
block_6c5838:
	.skip 32
	.globl block_6c5858
block_6c5858:
	.skip 16
	.globl long_6c5868
long_6c5868:
	.skip 40
	.globl long_6c5890
long_6c5890:
	.skip 40
	.globl long_6c58b8
long_6c58b8:
	.skip 40
	.globl long_6c58e0
long_6c58e0:
	.skip 40
	.globl long_6c5908
long_6c5908:
	.skip 40
	.globl long_6c5930
long_6c5930:
	.skip 40
	.globl block_6c5958
block_6c5958:
	.skip 32
	.globl block_6c5978
block_6c5978:
	.skip 16
	.globl can_enter_seen_pid
can_enter_seen_pid:
	.skip 8
	.globl can_enter_since
can_enter_since:
	.skip 8
	.globl g_start
g_start:
	.skip 8
	.globl g_near
g_near:
	.skip 8
	.globl mem_map_last
mem_map_last:
	.skip 8
	.globl g_models_in
g_models_in:
	.skip 8
	.globl g_from_folder_0
g_from_folder_0:
	.skip 8
	.globl g_from_folder_1
g_from_folder_1:
	.skip 8
	.globl g_from_folder_2
g_from_folder_2:
	.skip 8
	.globl mods_dll_head
mods_dll_head:
	.skip 60
	.globl int_6c5a0c
int_6c5a0c:
	.skip 65476
	.globl stbi__g_failure_reason
stbi__g_failure_reason:
	.skip 8
	.globl g_list
g_list:
	.skip 8
	.globl data_6d59e0
data_6d59e0:
	.skip 8
	.globl long_6d59e8
long_6d59e8:
	.skip 8
	.globl g_fetches
g_fetches:
	.skip 8
	.globl g_watches
g_watches:
	.skip 8
	.globl disk_dll_size_l
disk_dll_size_l:
	.skip 3120
	.globl disk_layout_head
disk_layout_head:
	.skip 60
	.globl int_6d666c
int_6d666c:
	.skip 65476
	.globl g_index
g_index:
	.skip 4
	.globl int_6e6634
int_6e6634:
	.skip 4
	.globl int_6e6638
int_6e6638:
	.skip 122444
	.globl long_704484
long_704484:
	.skip 176
	.globl int_704534
int_704534:
	.skip 16
	.globl long_704544
long_704544:
	.skip 8
	.globl long_70454c
long_70454c:
	.skip 8
	.globl long_704554
long_704554:
	.skip 24
	.globl long_70456c
long_70456c:
	.skip 40
	.globl long_704594
long_704594:
	.skip 96
	.globl long_7045f4
long_7045f4:
	.skip 672
	.globl int_704894
int_704894:
	.skip 4
	.globl int_704898
int_704898:
	.skip 4
	.globl long_70489c
long_70489c:
	.skip 408
	.globl long_704a34
long_704a34:
	.skip 8
	.globl long_704a3c
long_704a3c:
	.skip 8
	.globl byte_704a44
byte_704a44:
	.skip 8
	.globl block_704a4c
block_704a4c:
	.skip 16
	.globl block_704a5c
block_704a5c:
	.skip 16
	.globl block_704a6c
block_704a6c:
	.skip 16
	.globl block_704a7c
block_704a7c:
	.skip 16
	.globl block_704a8c
block_704a8c:
	.skip 32
	.globl long_704aac
long_704aac:
	.skip 8
	.globl int_704ab4
int_704ab4:
	.skip 48
	.globl long_704ae4
long_704ae4:
	.skip 16
	.globl long_704af4
long_704af4:
	.skip 256
	.globl long_704bf4
long_704bf4:
	.skip 8
	.globl int_704bfc
int_704bfc:
	.skip 136
	.globl int_704c84
int_704c84:
	.skip 272
	.globl int_704d94
int_704d94:
	.skip 1296
	.globl long_7052a4
long_7052a4:
	.skip 8
	.globl long_7052ac
long_7052ac:
	.skip 8
	.globl long_7052b4
long_7052b4:
	.skip 8
	.globl int_7052bc
int_7052bc:
	.skip 88
	.globl block_705314
block_705314:
	.skip 16
	.globl block_705324
block_705324:
	.skip 976
	.globl long_7056f4
long_7056f4:
	.skip 104
	.globl long_70575c
long_70575c:
	.skip 8
	.globl long_705764
long_705764:
	.skip 8
	.globl long_70576c
long_70576c:
	.skip 248
	.globl int_705864
int_705864:
	.skip 8
	.globl short_70586c
short_70586c:
	.skip 4
	.globl int_705870
int_705870:
	.skip 1708
	.globl long_705f1c
long_705f1c:
	.skip 8
	.globl long_705f24
long_705f24:
	.skip 8
	.globl long_705f2c
long_705f2c:
	.skip 8
	.globl byte_705f34
byte_705f34:
	.skip 8
	.globl long_705f3c
long_705f3c:
	.skip 8
	.globl block_705f44
block_705f44:
	.skip 16
	.globl byte_705f54
byte_705f54:
	.skip 8
	.globl block_705f5c
block_705f5c:
	.skip 16
	.globl int_705f6c
int_705f6c:
	.skip 8
	.globl long_705f74
long_705f74:
	.skip 8
	.globl long_705f7c
long_705f7c:
	.skip 8
	.globl int_705f84
int_705f84:
	.skip 8
	.globl long_705f8c
long_705f8c:
	.skip 8
	.globl int_705f94
int_705f94:
	.skip 4
	.globl byte_705f98
byte_705f98:
	.skip 4
	.globl int_705f9c
int_705f9c:
	.skip 264
	.globl int_7060a4
int_7060a4:
	.skip 8
	.globl long_7060ac
long_7060ac:
	.skip 8
	.globl long_7060b4
long_7060b4:
	.skip 6416
	.globl int_7079c4
int_7079c4:
	.skip 4
	.globl int_7079c8
int_7079c8:
	.skip 25036
	.globl byte_70db94
byte_70db94:
	.skip 4
	.globl int_70db98
int_70db98:
	.skip 4
	.globl block_70db9c
block_70db9c:
	.skip 16
	.globl long_70dbac
long_70dbac:
	.skip 8
	.globl block_70dbb4
block_70dbb4:
	.skip 24
	.globl long_70dbcc
long_70dbcc:
	.skip 8
	.globl block_70dbd4
block_70dbd4:
	.skip 16
	.globl long_70dbe4
long_70dbe4:
	.skip 8
	.globl block_70dbec
block_70dbec:
	.skip 16
	.globl long_70dbfc
long_70dbfc:
	.skip 8
	.globl block_70dc04
block_70dc04:
	.skip 16
	.globl long_70dc14
long_70dc14:
	.skip 8
	.globl block_70dc1c
block_70dc1c:
	.skip 16
	.globl block_70dc2c
block_70dc2c:
	.skip 24
	.globl long_70dc44
long_70dc44:
	.skip 8
	.globl block_70dc4c
block_70dc4c:
	.skip 16
	.globl block_70dc5c
block_70dc5c:
	.skip 16
	.globl long_70dc6c
long_70dc6c:
	.skip 8
	.globl block_70dc74
block_70dc74:
	.skip 16
	.globl long_70dc84
long_70dc84:
	.skip 8
	.globl int_70dc8c
int_70dc8c:
	.skip 8
	.globl long_70dc94
long_70dc94:
	.skip 8
	.globl byte_70dc9c
byte_70dc9c:
	.skip 264
	.globl block_70dda4
block_70dda4:
	.skip 16
	.globl long_70ddb4
long_70ddb4:
	.skip 8
	.globl byte_70ddbc
byte_70ddbc:
	.skip 5128
	.globl long_70f1c4
long_70f1c4:
	.skip 8
	.globl byte_70f1cc
byte_70f1cc:
	.skip 4
	.globl int_70f1d0
int_70f1d0:
	.skip 4
	.globl byte_70f1d4
byte_70f1d4:
	.skip 8
	.globl block_70f1dc
block_70f1dc:
	.skip 16
	.globl long_70f1ec
long_70f1ec:
	.skip 8
	.globl long_70f1f4
long_70f1f4:
	.skip 8
	.globl long_70f1fc
long_70f1fc:
	.skip 8
	.globl long_70f204
long_70f204:
	.skip 8
	.globl block_70f20c
block_70f20c:
	.skip 16
	.globl long_70f21c
long_70f21c:
	.skip 8
	.globl int_70f224
int_70f224:
	.skip 4
	.globl byte_70f228
byte_70f228:
	.skip 1
	.globl byte_70f229
byte_70f229:
	.skip 7435
	.globl int_710f34
int_710f34:
	.skip 48
	.globl int_710f64
int_710f64:
	.skip 4
	.globl int_710f68
int_710f68:
	.skip 4
	.globl int_710f6c
int_710f6c:
	.skip 8
	.globl long_710f74
long_710f74:
	.skip 8
	.globl byte_710f7c
byte_710f7c:
	.skip 8
	.globl long_710f84
long_710f84:
	.skip 2064
	.globl int_711794
int_711794:
	.skip 24336
	.globl int_7176a4
int_7176a4:
	.skip 272
	.globl int_7177b4
int_7177b4:
	.skip 8
	.globl long_7177bc
long_7177bc:
	.skip 8
	.globl byte_7177c4
byte_7177c4:
	.skip 4
	.globl int_7177c8
int_7177c8:
	.skip 12
	.globl int_7177d4
int_7177d4:
	.skip 8448
	.globl int_7198d4
int_7198d4:
	.skip 4
	.globl byte_7198d8
byte_7198d8:
	.skip 4
	.globl int_7198dc
int_7198dc:
	.skip 4
	.globl int_7198e0
int_7198e0:
	.skip 4
	.globl byte_7198e4
byte_7198e4:
	.skip 4
	.globl int_7198e8
int_7198e8:
	.skip 4
	.globl int_7198ec
int_7198ec:
	.skip 3080
	.globl int_71a4f4
int_71a4f4:
	.skip 4
	.globl int_71a4f8
int_71a4f8:
	.skip 4
	.globl int_71a4fc
int_71a4fc:
	.skip 520
	.globl int_71a704
int_71a704:
	.skip 32
	.globl byte_71a724
byte_71a724:
	.skip 4
	.globl int_71a728
int_71a728:
	.skip 4
	.globl int_71a72c
int_71a72c:
	.skip 12296
	.globl int_71d734
int_71d734:
	.skip 6160
	.globl int_71ef44
int_71ef44:
	.skip 8208
	.globl int_720f54
int_720f54:
	.skip 528
	.globl int_721164
int_721164:
	.skip 144
	.globl byte_7211f4
byte_7211f4:
	.skip 4
	.globl int_7211f8
int_7211f8:
	.skip 16396
	.globl int_725204
int_725204:
	.skip 4960
	.globl data_726564
data_726564:
	.skip 19648
	.globl byte_72b224
byte_72b224:
	.skip 144
	.globl block_72b2b4
block_72b2b4:
	.skip 16
	.globl long_72b2c4
long_72b2c4:
	.skip 8
	.globl block_72b2cc
block_72b2cc:
	.skip 24
	.globl long_72b2e4
long_72b2e4:
	.skip 8
	.globl block_72b2ec
block_72b2ec:
	.skip 16
	.globl block_72b2fc
block_72b2fc:
	.skip 16
	.globl long_72b30c
long_72b30c:
	.skip 8
	.globl block_72b314
block_72b314:
	.skip 16
	.globl long_72b324
long_72b324:
	.skip 8
	.globl block_72b32c
block_72b32c:
	.skip 16
	.globl block_72b33c
block_72b33c:
	.skip 16
	.globl int_72b34c
int_72b34c:
	.skip 8
	.globl byte_72b354
byte_72b354:
	.skip 8
	.globl long_72b35c
long_72b35c:
	.skip 8
	.globl long_72b364
long_72b364:
	.skip 8
	.globl byte_72b36c
byte_72b36c:
	.skip 1
	.globl byte_72b36d
byte_72b36d:
	.skip 3
	.globl int_72b370
int_72b370:
	.skip 4
	.globl int_72b374
int_72b374:
	.skip 4
	.globl byte_72b378
byte_72b378:
	.skip 28
	.globl int_72b394
int_72b394:
	.skip 4816
	.globl int_72c664
int_72c664:
	.skip 4
	.globl int_72c668
int_72c668:
	.skip 4
	.globl int_72c66c
int_72c66c:
	.skip 4
	.globl int_72c670
int_72c670:
	.skip 4
	.globl byte_72c674
byte_72c674:
	.skip 16
	.globl byte_72c684
byte_72c684:
	.skip 96
	.globl int_72c6e4
int_72c6e4:
	.skip 4
	.globl int_72c6e8
int_72c6e8:
	.skip 3276
	.globl int_72d3b4
int_72d3b4:
	.skip 816
	.globl int_72d6e4
int_72d6e4:
	.skip 4
	.globl byte_72d6e8
byte_72d6e8:
	.skip 1548
	.globl int_72dcf4
int_72dcf4:
	.skip 4
	.globl byte_72dcf8
byte_72dcf8:
	.skip 4
	.globl int_72dcfc
int_72dcfc:
	.skip 4
	.globl int_72dd00
int_72dd00:
	.skip 4
	.globl int_72dd04
int_72dd04:
	.skip 4
	.globl byte_72dd08
byte_72dd08:
	.skip 4
	.globl long_72dd0c
long_72dd0c:
	.skip 8
	.globl byte_72dd14
byte_72dd14:
	.skip 8
	.globl long_72dd1c
long_72dd1c:
	.skip 8
	.globl byte_72dd24
byte_72dd24:
	.skip 1808
	.globl byte_72e434
byte_72e434:
	.skip 8
	.globl long_72e43c
long_72e43c:
	.skip 8
	.globl byte_72e444
byte_72e444:
	.skip 4
	.globl int_72e448
int_72e448:
	.skip 4
	.globl int_72e44c
int_72e44c:
	.skip 4
	.globl int_72e450
int_72e450:
	.skip 4
	.globl byte_72e454
byte_72e454:
	.skip 8
	.globl long_72e45c
long_72e45c:
	.skip 8
	.globl long_72e464
long_72e464:
	.skip 8
	.globl int_72e46c
int_72e46c:
	.skip 4
	.globl int_72e470
int_72e470:
	.skip 4
	.globl long_72e474
long_72e474:
	.skip 8
	.globl long_72e47c
long_72e47c:
	.skip 8
	.globl int_72e484
int_72e484:
	.skip 8
	.globl long_72e48c
long_72e48c:
	.skip 32
	.globl int_72e4ac
int_72e4ac:
	.skip 4
	.globl byte_72e4b0
byte_72e4b0:
	.skip 18436
	.globl byte_732cb4
byte_732cb4:
	.skip 4
	.globl int_732cb8
int_732cb8:
	.skip 13836
	.globl int_7362c4
int_7362c4:
	.skip 4
	.globl int_7362c8
int_7362c8:
	.skip 4
	.globl byte_7362cc
byte_7362cc:
	.skip 1
	.globl byte_7362cd
byte_7362cd:
	.skip 3
	.globl int_7362d0
int_7362d0:
	.skip 644
	.globl int_736554
int_736554:
	.skip 4
	.globl int_736558
int_736558:
	.skip 4
	.globl byte_73655c
byte_73655c:
	.skip 8
	.globl block_736564
block_736564:
	.skip 16
	.globl long_736574
long_736574:
	.skip 8
	.globl block_73657c
block_73657c:
	.skip 16
	.globl long_73658c
long_73658c:
	.skip 8
	.globl block_736594
block_736594:
	.skip 16
	.globl long_7365a4
long_7365a4:
	.skip 8
	.globl block_7365ac
block_7365ac:
	.skip 16
	.globl long_7365bc
long_7365bc:
	.skip 8
	.globl int_7365c4
int_7365c4:
	.skip 4
	.globl byte_7365c8
byte_7365c8:
	.skip 1
	.globl byte_7365c9
byte_7365c9:
	.skip 3
	.globl int_7365cc
int_7365cc:
	.skip 8
	.globl long_7365d4
long_7365d4:
	.skip 8
	.globl int_7365dc
int_7365dc:
	.skip 4
	.globl int_7365e0
int_7365e0:
	.skip 4
	.globl int_7365e4
int_7365e4:
	.skip 4
	.globl int_7365e8
int_7365e8:
	.skip 4
	.globl long_7365ec
long_7365ec:
	.skip 8
	.globl long_7365f4
long_7365f4:
	.skip 120
	.globl data_73666c
data_73666c:
	.skip 920
	.globl long_736a04
long_736a04:
	.skip 8
	.globl long_736a0c
long_736a0c:
	.skip 12
	.globl int_736a18
int_736a18:
	.skip 4
	.globl int_736a1c
int_736a1c:
	.skip 4
	.globl int_736a20
int_736a20:
	.skip 4
	.globl int_736a24
int_736a24:
	.skip 10256
	.globl long_739234
long_739234:
	.skip 8
	.globl long_73923c
long_73923c:
	.skip 4348
	.globl int_73a338
int_73a338:
	.skip 4236
	.globl long_73b3c4
long_73b3c4:
	.skip 8
	.globl int_73b3cc
int_73b3cc:
	.skip 4
	.globl byte_73b3d0
byte_73b3d0:
	.skip 58884
	.globl int_7499d4
int_7499d4:
	.skip 16400
	.globl long_74d9e4
long_74d9e4:
	.skip 8
	.globl long_74d9ec
long_74d9ec:
	.skip 8
	.globl byte_74d9f4
byte_74d9f4:
	.skip 8
	.globl long_74d9fc
long_74d9fc:
	.skip 8
	.globl byte_74da04
byte_74da04:
	.skip 8
	.globl long_74da0c
long_74da0c:
	.skip 8
	.globl byte_74da14
byte_74da14:
	.skip 8
	.globl long_74da1c
long_74da1c:
	.skip 8
	.globl byte_74da24
byte_74da24:
	.skip 1
	.globl byte_74da25
byte_74da25:
	.skip 1
	.globl byte_74da26
byte_74da26:
	.skip 2
	.globl int_74da28
int_74da28:
	.skip 4
	.globl long_74da2c
long_74da2c:
	.skip 8
	.globl long_74da34
long_74da34:
	.skip 8
	.globl int_74da3c
int_74da3c:
	.skip 8
	.globl long_74da44
long_74da44:
	.skip 8
	.globl int_74da4c
int_74da4c:
	.skip 8
	.globl long_74da54
long_74da54:
	.skip 24
	.globl int_74da6c
int_74da6c:
	.skip 4
	.globl int_74da70
int_74da70:
	.skip 124
	.globl int_74daec
int_74daec:
	.skip 4
	.globl int_74daf0
int_74daf0:
	.skip 4
	.globl long_74daf4
long_74daf4:
	.skip 8
	.globl byte_74dafc
byte_74dafc:
	.skip 264
	.globl long_74dc04
long_74dc04:
	.skip 8
	.globl byte_74dc0c
byte_74dc0c:
	.skip 8
	.globl long_74dc14
long_74dc14:
	.skip 8
	.globl byte_74dc1c
byte_74dc1c:
	.skip 8
	.globl long_74dc24
long_74dc24:
	.skip 8
	.globl byte_74dc2c
byte_74dc2c:
	.skip 36872
	.globl long_756c34
long_756c34:
	.skip 8
	.globl byte_756c3c
byte_756c3c:
	.skip 8
	.globl long_756c44
long_756c44:
	.skip 8
	.globl byte_756c4c
byte_756c4c:
	.skip 8
	.globl long_756c54
long_756c54:
	.skip 8
	.globl byte_756c5c
byte_756c5c:
	.skip 1
	.globl byte_756c5d
byte_756c5d:
	.skip 519
	.globl long_756e64
long_756e64:
	.skip 8
	.globl byte_756e6c
byte_756e6c:
	.skip 8
	.globl long_756e74
long_756e74:
	.skip 8
	.globl byte_756e7c
byte_756e7c:
	.skip 8
	.globl long_756e84
long_756e84:
	.skip 8
	.globl byte_756e8c
byte_756e8c:
	.skip 8
	.globl long_756e94
long_756e94:
	.skip 8
	.globl byte_756e9c
byte_756e9c:
	.skip 72
	.globl int_756ee4
int_756ee4:
	.skip 144
	.globl long_756f74
long_756f74:
	.skip 8
	.globl byte_756f7c
byte_756f7c:
	.skip 8
	.globl int_756f84
int_756f84:
	.skip 928
	.globl long_757324
long_757324:
	.skip 8
	.globl byte_75732c
byte_75732c:
	.skip 8
	.globl long_757334
long_757334:
	.skip 8
	.globl byte_75733c
byte_75733c:
	.skip 8
	.globl long_757344
long_757344:
	.skip 8
	.globl byte_75734c
byte_75734c:
	.skip 264
	.globl int_757454
int_757454:
	.skip 8
	.globl long_75745c
long_75745c:
	.skip 8
	.globl byte_757464
byte_757464:
	.skip 8
	.globl long_75746c
long_75746c:
	.skip 8
	.globl byte_757474
byte_757474:
	.skip 18448
	.globl long_75bc84
long_75bc84:
	.skip 8
	.globl byte_75bc8c
byte_75bc8c:
	.skip 8
	.globl long_75bc94
long_75bc94:
	.skip 8
	.globl byte_75bc9c
byte_75bc9c:
	.skip 8
	.globl long_75bca4
long_75bca4:
	.skip 8
	.globl byte_75bcac
byte_75bcac:
	.skip 8
	.globl long_75bcb4
long_75bcb4:
	.skip 8
	.globl byte_75bcbc
byte_75bcbc:
	.skip 8
	.globl long_75bcc4
long_75bcc4:
	.skip 8
	.globl byte_75bccc
byte_75bccc:
	.skip 8
	.globl long_75bcd4
long_75bcd4:
	.skip 8
	.globl byte_75bcdc
byte_75bcdc:
	.skip 8
	.globl long_75bce4
long_75bce4:
	.skip 8
	.globl byte_75bcec
byte_75bcec:
	.skip 8
	.globl long_75bcf4
long_75bcf4:
	.skip 8
	.globl byte_75bcfc
byte_75bcfc:
	.skip 8
	.globl long_75bd04
long_75bd04:
	.skip 8
	.globl byte_75bd0c
byte_75bd0c:
	.skip 8
	.globl long_75bd14
long_75bd14:
	.skip 8
	.globl byte_75bd1c
byte_75bd1c:
	.skip 8
	.globl long_75bd24
long_75bd24:
	.skip 8
	.globl byte_75bd2c
byte_75bd2c:
	.skip 4
	.globl int_75bd30
int_75bd30:
	.skip 172
	.globl long_75bddc
long_75bddc:
	.skip 8
	.globl byte_75bde4
byte_75bde4:
	.skip 8
	.globl long_75bdec
long_75bdec:
	.skip 8
	.globl byte_75bdf4
byte_75bdf4:
	.skip 16
	.globl int_75be04
int_75be04:
	.skip 16
	.globl int_75be14
int_75be14:
	.skip 8
	.globl int_75be1c
int_75be1c:
	.skip 8
	.globl int_75be24
int_75be24:
	.skip 6160
	.globl byte_75d634
byte_75d634:
	.skip 1
	.globl byte_75d635
byte_75d635:
	.skip 1
	.globl byte_75d636
byte_75d636:
	.skip 2
	.globl int_75d638
int_75d638:
	.skip 4108
	.globl long_75e644
long_75e644:
	.skip 8
	.globl byte_75e64c
byte_75e64c:
	.skip 8
	.globl long_75e654
long_75e654:
	.skip 8
	.globl byte_75e65c
byte_75e65c:
	.skip 4
	.globl int_75e660
int_75e660:
	.skip 4
	.globl long_75e664
long_75e664:
	.skip 8
	.globl byte_75e66c
byte_75e66c:
	.skip 8
	.globl long_75e674
long_75e674:
	.skip 8
	.globl long_75e67c
long_75e67c:
	.skip 8
	.globl long_75e684
long_75e684:
	.skip 8
	.globl long_75e68c
long_75e68c:
	.skip 8
	.globl long_75e694
long_75e694:
	.skip 8
	.globl long_75e69c
long_75e69c:
	.skip 8
	.globl long_75e6a4
long_75e6a4:
	.skip 8
	.globl long_75e6ac
long_75e6ac:
	.skip 8
	.globl long_75e6b4
long_75e6b4:
	.skip 8
	.globl long_75e6bc
long_75e6bc:
	.skip 8
	.globl long_75e6c4
long_75e6c4:
	.skip 8
	.globl long_75e6cc
long_75e6cc:
	.skip 9232
	.globl long_760adc
long_760adc:
	.skip 8
	.globl long_760ae4
long_760ae4:
	.skip 8
	.globl long_760aec
long_760aec:
	.skip 8
	.globl int_760af4
int_760af4:
	.skip 4
	.globl byte_760af8
byte_760af8:
	.skip 1
	.globl byte_760af9
byte_760af9:
	.skip 1
	.globl byte_760afa
byte_760afa:
	.skip 2
	.globl int_760afc
int_760afc:
	.skip 4
	.globl int_760b00
int_760b00:
	.skip 4
	.globl int_760b04
int_760b04:
	.skip 4
	.globl int_760b08
int_760b08:
	.skip 4
	.globl int_760b0c
int_760b0c:
	.skip 4
	.globl int_760b10
int_760b10:
	.skip 20500
	.globl int_765b24
int_765b24:
	.skip 4
	.globl int_765b28
int_765b28:
	.skip 108
	.globl int_765b94
int_765b94:
	.skip 4
	.globl int_765b98
int_765b98:
	.skip 4
	.globl int_765b9c
int_765b9c:
	.skip 4
	.globl byte_765ba0
byte_765ba0:
	.skip 4
	.globl int_765ba4
int_765ba4:
	.skip 48
	.globl int_765bd4
int_765bd4:
	.skip 1296
	.globl int_7660e4
int_7660e4:
	.skip 4
	.globl int_7660e8
int_7660e8:
	.skip 1352
	.globl disk_place_l
disk_place_l:
	.skip 4
	.globl int_766634
int_766634:
	.skip 1728
	.globl int_766cf4
int_766cf4:
	.skip 4
	.globl int_766cf8
int_766cf8:
	.skip 4
	.globl long_766cfc
long_766cfc:
	.skip 8
	.globl long_766d04
long_766d04:
	.skip 8
	.globl byte_766d0c
byte_766d0c:
	.skip 8
	.globl long_766d14
long_766d14:
	.skip 8
	.globl byte_766d1c
byte_766d1c:
	.skip 8
	.globl long_766d24
long_766d24:
	.skip 8
	.globl byte_766d2c
byte_766d2c:
	.skip 8
	.globl long_766d34
long_766d34:
	.skip 8
	.globl byte_766d3c
byte_766d3c:
	.skip 8
	.globl long_766d44
long_766d44:
	.skip 8
	.globl byte_766d4c
byte_766d4c:
	.skip 8
	.globl long_766d54
long_766d54:
	.skip 8
	.globl byte_766d5c
byte_766d5c:
	.skip 8
	.globl long_766d64
long_766d64:
	.skip 8
	.globl byte_766d6c
byte_766d6c:
	.skip 8
	.globl long_766d74
long_766d74:
	.skip 8
	.globl byte_766d7c
byte_766d7c:
	.skip 8
	.globl long_766d84
long_766d84:
	.skip 8
	.globl byte_766d8c
byte_766d8c:
	.skip 8
	.globl long_766d94
long_766d94:
	.skip 8
	.globl byte_766d9c
byte_766d9c:
	.skip 8
	.globl long_766da4
long_766da4:
	.skip 8
	.globl byte_766dac
byte_766dac:
	.skip 8
	.globl long_766db4
long_766db4:
	.skip 8
	.globl byte_766dbc
byte_766dbc:
	.skip 8
	.globl long_766dc4
long_766dc4:
	.skip 8
	.globl byte_766dcc
byte_766dcc:
	.skip 8
	.globl long_766dd4
long_766dd4:
	.skip 8
	.globl byte_766ddc
byte_766ddc:
	.skip 8
	.globl long_766de4
long_766de4:
	.skip 8
	.globl byte_766dec
byte_766dec:
	.skip 8
	.globl long_766df4
long_766df4:
	.skip 8
	.globl byte_766dfc
byte_766dfc:
	.skip 8
	.globl long_766e04
long_766e04:
	.skip 8
	.globl byte_766e0c
byte_766e0c:
	.skip 8
	.globl long_766e14
long_766e14:
	.skip 8
	.globl byte_766e1c
byte_766e1c:
	.skip 8
	.globl long_766e24
long_766e24:
	.skip 8
	.globl byte_766e2c
byte_766e2c:
	.skip 8
	.globl long_766e34
long_766e34:
	.skip 8
	.globl byte_766e3c
byte_766e3c:
	.skip 8
	.globl long_766e44
long_766e44:
	.skip 8
	.globl byte_766e4c
byte_766e4c:
	.skip 8
	.globl long_766e54
long_766e54:
	.skip 8
	.globl byte_766e5c
byte_766e5c:
	.skip 8
	.globl long_766e64
long_766e64:
	.skip 8
	.globl byte_766e6c
byte_766e6c:
	.skip 8
	.globl long_766e74
long_766e74:
	.skip 8
	.globl byte_766e7c
byte_766e7c:
	.skip 8
	.globl long_766e84
long_766e84:
	.skip 8
	.globl byte_766e8c
byte_766e8c:
	.skip 8
	.globl long_766e94
long_766e94:
	.skip 8
	.globl byte_766e9c
byte_766e9c:
	.skip 8
	.globl long_766ea4
long_766ea4:
	.skip 8
	.globl byte_766eac
byte_766eac:
	.skip 8
	.globl long_766eb4
long_766eb4:
	.skip 8
	.globl byte_766ebc
byte_766ebc:
	.skip 8
	.globl long_766ec4
long_766ec4:
	.skip 8
	.globl byte_766ecc
byte_766ecc:
	.skip 8
	.globl long_766ed4
long_766ed4:
	.skip 8
	.globl byte_766edc
byte_766edc:
	.skip 8
	.globl long_766ee4
long_766ee4:
	.skip 8
	.globl byte_766eec
byte_766eec:
	.skip 8
	.globl long_766ef4
long_766ef4:
	.skip 8
	.globl byte_766efc
byte_766efc:
	.skip 8
	.globl long_766f04
long_766f04:
	.skip 8
	.globl byte_766f0c
byte_766f0c:
	.skip 8
	.globl long_766f14
long_766f14:
	.skip 8
	.globl byte_766f1c
byte_766f1c:
	.skip 8
	.globl long_766f24
long_766f24:
	.skip 8
	.globl byte_766f2c
byte_766f2c:
	.skip 8
	.globl long_766f34
long_766f34:
	.skip 8
	.globl byte_766f3c
byte_766f3c:
	.skip 8
	.globl long_766f44
long_766f44:
	.skip 8
	.globl byte_766f4c
byte_766f4c:
	.skip 8
	.globl long_766f54
long_766f54:
	.skip 8
	.globl byte_766f5c
byte_766f5c:
	.skip 8
	.globl long_766f64
long_766f64:
	.skip 8
	.globl byte_766f6c
byte_766f6c:
	.skip 8
	.globl long_766f74
long_766f74:
	.skip 8
	.globl byte_766f7c
byte_766f7c:
	.skip 8
	.globl long_766f84
long_766f84:
	.skip 8
	.globl byte_766f8c
byte_766f8c:
	.skip 8
	.globl long_766f94
long_766f94:
	.skip 8
	.globl byte_766f9c
byte_766f9c:
	.skip 8
	.globl long_766fa4
long_766fa4:
	.skip 8
	.globl byte_766fac
byte_766fac:
	.skip 8
	.globl long_766fb4
long_766fb4:
	.skip 8
	.globl byte_766fbc
byte_766fbc:
	.skip 8
	.globl long_766fc4
long_766fc4:
	.skip 8
	.globl byte_766fcc
byte_766fcc:
	.skip 8
	.globl long_766fd4
long_766fd4:
	.skip 8
	.globl byte_766fdc
byte_766fdc:
	.skip 8
	.globl long_766fe4
long_766fe4:
	.skip 8
	.globl byte_766fec
byte_766fec:
	.skip 8
	.globl long_766ff4
long_766ff4:
	.skip 8
	.globl byte_766ffc
byte_766ffc:
	.skip 8
	.globl long_767004
long_767004:
	.skip 8
	.globl byte_76700c
byte_76700c:
	.skip 8
	.globl long_767014
long_767014:
	.skip 8
	.globl byte_76701c
byte_76701c:
	.skip 8
	.globl long_767024
long_767024:
	.skip 8
	.globl byte_76702c
byte_76702c:
	.skip 8
	.globl long_767034
long_767034:
	.skip 8
	.globl byte_76703c
byte_76703c:
	.skip 8
	.globl long_767044
long_767044:
	.skip 8
	.globl byte_76704c
byte_76704c:
	.skip 8
	.globl long_767054
long_767054:
	.skip 8
	.globl byte_76705c
byte_76705c:
	.skip 8
	.globl long_767064
long_767064:
	.skip 8
	.globl byte_76706c
byte_76706c:
	.skip 8
	.globl long_767074
long_767074:
	.skip 8
	.globl byte_76707c
byte_76707c:
	.skip 8
	.globl long_767084
long_767084:
	.skip 8
	.globl byte_76708c
byte_76708c:
	.skip 8
	.globl long_767094
long_767094:
	.skip 8
	.globl byte_76709c
byte_76709c:
	.skip 8
	.globl long_7670a4
long_7670a4:
	.skip 8
	.globl byte_7670ac
byte_7670ac:
	.skip 436
	.globl data_767260
data_767260:
	.skip 1076
	.globl byte_767694
byte_767694:
	.skip 32
	.globl short_7676b4
short_7676b4:
	.skip 2
	.globl byte_7676b6
byte_7676b6:
	.skip 2
	.globl block_7676b8
block_7676b8:
	.skip 16
	.globl short_7676c8
short_7676c8:
	.skip 2
	.globl int_7676ca
int_7676ca:
	.skip 266
	.globl byte_7677d4
byte_7677d4:
	.skip 8
	.globl long_7677dc
long_7677dc:
	.skip 18952
	.globl int_76c1e4
int_76c1e4:
	.skip 8
	.globl long_76c1ec
long_76c1ec:
	.skip 120
	.globl long_76c264
long_76c264:
	.skip 8
	.globl long_76c26c
long_76c26c:
	.skip 8
	.globl long_76c274
long_76c274:
	.skip 752
	.globl long_76c564
long_76c564:
	.skip 8
	.globl byte_76c56c
byte_76c56c:
	.skip 4
	.globl int_76c570
int_76c570:
	.skip 4
	.globl byte_76c574
byte_76c574:
	.skip 8
	.globl long_76c57c
long_76c57c:
	.skip 8
	.globl long_76c584
long_76c584:
	.skip 8
	.globl long_76c58c
long_76c58c:
	.skip 8
	.globl long_76c594
long_76c594:
	.skip 8
	.globl long_76c59c
long_76c59c:
	.skip 8
	.globl long_76c5a4
long_76c5a4:
	.skip 8
	.globl long_76c5ac
long_76c5ac:
	.skip 8
	.globl long_76c5b4
long_76c5b4:
	.skip 8
	.globl long_76c5bc
long_76c5bc:
	.skip 8
	.globl long_76c5c4
long_76c5c4:
	.skip 8
	.globl long_76c5cc
long_76c5cc:
	.skip 8
	.globl long_76c5d4
long_76c5d4:
	.skip 8
	.globl long_76c5dc
long_76c5dc:
	.skip 8
	.globl long_76c5e4
long_76c5e4:
	.skip 8
	.globl long_76c5ec
long_76c5ec:
	.skip 8
	.globl long_76c5f4
long_76c5f4:
	.skip 8
	.globl long_76c5fc
long_76c5fc:
	.skip 8
	.globl long_76c604
long_76c604:
	.skip 8
	.globl long_76c60c
long_76c60c:
	.skip 1560
	.globl byte_76cc24
byte_76cc24:
	.skip 816
	.globl long_76cf54
long_76cf54:
	.skip 8
	.globl byte_76cf5c
byte_76cf5c:
	.skip 8
	.globl long_76cf64
long_76cf64:
	.skip 8
	.globl byte_76cf6c
byte_76cf6c:
	.skip 8
	.globl long_76cf74
long_76cf74:
	.skip 8
	.globl byte_76cf7c
byte_76cf7c:
	.skip 8
	.globl long_76cf84
long_76cf84:
	.skip 8
	.globl byte_76cf8c
byte_76cf8c:
	.skip 8
	.globl long_76cf94
long_76cf94:
	.skip 8
	.globl byte_76cf9c
byte_76cf9c:
	.skip 8
	.globl long_76cfa4
long_76cfa4:
	.skip 8
	.globl byte_76cfac
byte_76cfac:
	.skip 8
	.globl long_76cfb4
long_76cfb4:
	.skip 8
	.globl byte_76cfbc
byte_76cfbc:
	.skip 41636
	.globl g_gate_index
g_gate_index:
	.skip 32
	.globl block_777280
block_777280:
	.skip 32
	.globl block_7772a0
block_7772a0:
	.skip 32
	.globl block_7772c0
block_7772c0:
	.skip 32
	.globl block_7772e0
block_7772e0:
	.skip 32
	.globl block_777300
block_777300:
	.skip 32
	.globl block_777320
block_777320:
	.skip 32
	.globl block_777340
block_777340:
	.skip 32
	.globl g_gate_count
g_gate_count:
	.skip 8
	.globl g_pad_real
g_pad_real:
	.skip 8
	.globl g_reads
g_reads:
	.skip 8
	.globl g_status_real
g_status_real:
	.skip 8
	.globl data_777380
data_777380:
	.skip 32196
	.globl long_77f144
long_77f144:
	.skip 8
	.globl int_77f14c
int_77f14c:
	.skip 8
	.globl long_77f154
long_77f154:
	.skip 16
	.globl long_77f164
long_77f164:
	.skip 8
	.globl byte_77f16c
byte_77f16c:
	.skip 8
	.globl long_77f174
long_77f174:
	.skip 8
	.globl byte_77f17c
byte_77f17c:
	.skip 8
	.globl long_77f184
long_77f184:
	.skip 8
	.globl byte_77f18c
byte_77f18c:
	.skip 8
	.globl long_77f194
long_77f194:
	.skip 8
	.globl byte_77f19c
byte_77f19c:
	.skip 8
	.globl long_77f1a4
long_77f1a4:
	.skip 8
	.globl byte_77f1ac
byte_77f1ac:
	.skip 8
	.globl long_77f1b4
long_77f1b4:
	.skip 8
	.globl byte_77f1bc
byte_77f1bc:
	.skip 8
	.globl long_77f1c4
long_77f1c4:
	.skip 8
	.globl byte_77f1cc
byte_77f1cc:
	.skip 2056
	.globl long_77f9d4
long_77f9d4:
	.skip 8
	.globl long_77f9dc
long_77f9dc:
	.skip 8
	.globl long_77f9e4
long_77f9e4:
	.skip 8
	.globl byte_77f9ec
byte_77f9ec:
	.skip 1
	.globl byte_77f9ed
byte_77f9ed:
	.skip 1
	.globl byte_77f9ee
byte_77f9ee:
	.skip 1
	.globl byte_77f9ef
byte_77f9ef:
	.skip 5
	.globl long_77f9f4
long_77f9f4:
	.skip 8
	.globl byte_77f9fc
byte_77f9fc:
	.skip 4
	.globl int_77fa00
int_77fa00:
	.skip 4
	.globl byte_77fa04
byte_77fa04:
	.skip 4
	.globl block_77fa08
block_77fa08:
	.skip 20
	.globl long_77fa1c
long_77fa1c:
	.skip 8
	.globl byte_77fa24
byte_77fa24:
	.skip 8
	.globl long_77fa2c
long_77fa2c:
	.skip 8
	.globl byte_77fa34
byte_77fa34:
	.skip 6672
	.globl long_781444
long_781444:
	.skip 8
	.globl byte_78144c
byte_78144c:
	.skip 8
	.globl long_781454
long_781454:
	.skip 8
	.globl int_78145c
int_78145c:
	.skip 28040
	.globl int_7881e4
int_7881e4:
	.skip 576
	.globl int_788424
int_788424:
	.skip 4
	.globl byte_788428
byte_788428:
	.skip 1548
	.globl byte_788a34
byte_788a34:
	.skip 528
	.globl int_788c44
int_788c44:
	.skip 272
	.globl int_788d54
int_788d54:
	.skip 16
	.globl long_788d64
long_788d64:
	.skip 8
	.globl long_788d6c
long_788d6c:
	.skip 8
	.globl long_788d74
long_788d74:
	.skip 8
	.globl long_788d7c
long_788d7c:
	.skip 8
	.globl long_788d84
long_788d84:
	.skip 8
	.globl long_788d8c
long_788d8c:
	.skip 8
	.globl long_788d94
long_788d94:
	.skip 8
	.globl long_788d9c
long_788d9c:
	.skip 8
	.globl long_788da4
long_788da4:
	.skip 8
	.globl long_788dac
long_788dac:
	.skip 8
	.globl long_788db4
long_788db4:
	.skip 8
	.globl long_788dbc
long_788dbc:
	.skip 8
	.globl long_788dc4
long_788dc4:
	.skip 8
	.globl long_788dcc
long_788dcc:
	.skip 8
	.globl long_788dd4
long_788dd4:
	.skip 8
	.globl long_788ddc
long_788ddc:
	.skip 8
	.globl long_788de4
long_788de4:
	.skip 8
	.globl long_788dec
long_788dec:
	.skip 8
	.globl long_788df4
long_788df4:
	.skip 8
	.globl long_788dfc
long_788dfc:
	.skip 8
	.globl long_788e04
long_788e04:
	.skip 8
	.globl long_788e0c
long_788e0c:
	.skip 8
	.globl long_788e14
long_788e14:
	.skip 8
	.globl long_788e1c
long_788e1c:
	.skip 8
	.globl long_788e24
long_788e24:
	.skip 8
	.globl long_788e2c
long_788e2c:
	.skip 8
	.globl long_788e34
long_788e34:
	.skip 8
	.globl long_788e3c
long_788e3c:
	.skip 8
	.globl long_788e44
long_788e44:
	.skip 8
	.globl long_788e4c
long_788e4c:
	.skip 8
	.globl long_788e54
long_788e54:
	.skip 8
	.globl long_788e5c
long_788e5c:
	.skip 8
	.globl long_788e64
long_788e64:
	.skip 8
	.globl long_788e6c
long_788e6c:
	.skip 8
	.globl long_788e74
long_788e74:
	.skip 8
	.globl long_788e7c
long_788e7c:
	.skip 8
	.globl long_788e84
long_788e84:
	.skip 8
	.globl long_788e8c
long_788e8c:
	.skip 8
	.globl long_788e94
long_788e94:
	.skip 8
	.globl long_788e9c
long_788e9c:
	.skip 8
	.globl long_788ea4
long_788ea4:
	.skip 8
	.globl long_788eac
long_788eac:
	.skip 8
	.globl long_788eb4
long_788eb4:
	.skip 8
	.globl long_788ebc
long_788ebc:
	.skip 8
	.globl long_788ec4
long_788ec4:
	.skip 8
	.globl long_788ecc
long_788ecc:
	.skip 8
	.globl long_788ed4
long_788ed4:
	.skip 8
	.globl byte_788edc
byte_788edc:
	.skip 8
	.globl long_788ee4
long_788ee4:
	.skip 8
	.globl long_788eec
long_788eec:
	.skip 8
	.globl long_788ef4
long_788ef4:
	.skip 8
	.globl long_788efc
long_788efc:
	.skip 8
	.globl long_788f04
long_788f04:
	.skip 8
	.globl long_788f0c
long_788f0c:
	.skip 8
	.globl long_788f14
long_788f14:
	.skip 8
	.globl long_788f1c
long_788f1c:
	.skip 8
	.globl long_788f24
long_788f24:
	.skip 8
	.globl long_788f2c
long_788f2c:
	.skip 8
	.globl long_788f34
long_788f34:
	.skip 8
	.globl long_788f3c
long_788f3c:
	.skip 8
	.globl long_788f44
long_788f44:
	.skip 8
	.globl long_788f4c
long_788f4c:
	.skip 8
	.globl long_788f54
long_788f54:
	.skip 8
	.globl long_788f5c
long_788f5c:
	.skip 8
	.globl long_788f64
long_788f64:
	.skip 8
	.globl long_788f6c
long_788f6c:
	.skip 8
	.globl long_788f74
long_788f74:
	.skip 8
	.globl long_788f7c
long_788f7c:
	.skip 8
	.globl long_788f84
long_788f84:
	.skip 8
	.globl long_788f8c
long_788f8c:
	.skip 8
	.globl long_788f94
long_788f94:
	.skip 8
	.globl long_788f9c
long_788f9c:
	.skip 8
	.globl long_788fa4
long_788fa4:
	.skip 8
	.globl long_788fac
long_788fac:
	.skip 8
	.globl long_788fb4
long_788fb4:
	.skip 8
	.globl long_788fbc
long_788fbc:
	.skip 8
	.globl long_788fc4
long_788fc4:
	.skip 8
	.globl long_788fcc
long_788fcc:
	.skip 8
	.globl long_788fd4
long_788fd4:
	.skip 8
	.globl long_788fdc
long_788fdc:
	.skip 8
	.globl long_788fe4
long_788fe4:
	.skip 8
	.globl long_788fec
long_788fec:
	.skip 8
	.globl long_788ff4
long_788ff4:
	.skip 8
	.globl long_788ffc
long_788ffc:
	.skip 8
	.globl long_789004
long_789004:
	.skip 8
	.globl long_78900c
long_78900c:
	.skip 8
	.globl long_789014
long_789014:
	.skip 8
	.globl long_78901c
long_78901c:
	.skip 8
	.globl long_789024
long_789024:
	.skip 8
	.globl long_78902c
long_78902c:
	.skip 8
	.globl long_789034
long_789034:
	.skip 8
	.globl long_78903c
long_78903c:
	.skip 8
	.globl long_789044
long_789044:
	.skip 8
	.globl long_78904c
long_78904c:
	.skip 8
	.globl long_789054
long_789054:
	.skip 8
	.globl byte_78905c
byte_78905c:
	.skip 8
	.globl long_789064
long_789064:
	.skip 8
	.globl long_78906c
long_78906c:
	.skip 8
	.globl long_789074
long_789074:
	.skip 8
	.globl long_78907c
long_78907c:
	.skip 8
	.globl long_789084
long_789084:
	.skip 8
	.globl long_78908c
long_78908c:
	.skip 8
	.globl long_789094
long_789094:
	.skip 8
	.globl long_78909c
long_78909c:
	.skip 8
	.globl long_7890a4
long_7890a4:
	.skip 8
	.globl long_7890ac
long_7890ac:
	.skip 8
	.globl long_7890b4
long_7890b4:
	.skip 8
	.globl long_7890bc
long_7890bc:
	.skip 8
	.globl long_7890c4
long_7890c4:
	.skip 8
	.globl long_7890cc
long_7890cc:
	.skip 8
	.globl long_7890d4
long_7890d4:
	.skip 8
	.globl long_7890dc
long_7890dc:
	.skip 8
	.globl long_7890e4
long_7890e4:
	.skip 8
	.globl long_7890ec
long_7890ec:
	.skip 8
	.globl long_7890f4
long_7890f4:
	.skip 8
	.globl long_7890fc
long_7890fc:
	.skip 8
	.globl long_789104
long_789104:
	.skip 8
	.globl long_78910c
long_78910c:
	.skip 8
	.globl long_789114
long_789114:
	.skip 8
	.globl long_78911c
long_78911c:
	.skip 8
	.globl long_789124
long_789124:
	.skip 8
	.globl long_78912c
long_78912c:
	.skip 8
	.globl long_789134
long_789134:
	.skip 8
	.globl long_78913c
long_78913c:
	.skip 8
	.globl long_789144
long_789144:
	.skip 8
	.globl long_78914c
long_78914c:
	.skip 8
	.globl long_789154
long_789154:
	.skip 8
	.globl long_78915c
long_78915c:
	.skip 8
	.globl long_789164
long_789164:
	.skip 8
	.globl long_78916c
long_78916c:
	.skip 8
	.globl long_789174
long_789174:
	.skip 8
	.globl long_78917c
long_78917c:
	.skip 8
	.globl long_789184
long_789184:
	.skip 8
	.globl long_78918c
long_78918c:
	.skip 8
	.globl long_789194
long_789194:
	.skip 8
	.globl long_78919c
long_78919c:
	.skip 8
	.globl long_7891a4
long_7891a4:
	.skip 8
	.globl long_7891ac
long_7891ac:
	.skip 8
	.globl long_7891b4
long_7891b4:
	.skip 8
	.globl long_7891bc
long_7891bc:
	.skip 8
	.globl long_7891c4
long_7891c4:
	.skip 8
	.globl long_7891cc
long_7891cc:
	.skip 8
	.globl long_7891d4
long_7891d4:
	.skip 8
	.globl byte_7891dc
byte_7891dc:
	.skip 8
	.globl long_7891e4
long_7891e4:
	.skip 8
	.globl byte_7891ec
byte_7891ec:
	.skip 8
	.globl long_7891f4
long_7891f4:
	.skip 8
	.globl byte_7891fc
byte_7891fc:
	.skip 8
	.globl long_789204
long_789204:
	.skip 8
	.globl byte_78920c
byte_78920c:
	.skip 4
	.globl int_789210
int_789210:
	.skip 4
	.globl int_789214
int_789214:
	.skip 32
	.globl long_789234
long_789234:
	.skip 8
	.globl long_78923c
long_78923c:
	.skip 8
	.globl byte_789244
byte_789244:
	.skip 8
	.globl long_78924c
long_78924c:
	.skip 8
	.globl byte_789254
byte_789254:
	.skip 4
	.globl int_789258
int_789258:
	.skip 4
	.globl long_78925c
long_78925c:
	.skip 8
	.globl long_789264
long_789264:
	.skip 8
	.globl int_78926c
int_78926c:
	.skip 4
	.globl int_789270
int_789270:
	.skip 4
	.globl byte_789274
byte_789274:
	.skip 400
	.globl int_789404
int_789404:
	.skip 8
	.globl long_78940c
long_78940c:
	.skip 8
	.globl byte_789414
byte_789414:
	.skip 8
	.globl long_78941c
long_78941c:
	.skip 8
	.globl byte_789424
byte_789424:
	.skip 8
	.globl long_78942c
long_78942c:
	.skip 8
	.globl byte_789434
byte_789434:
	.skip 8
	.globl long_78943c
long_78943c:
	.skip 8
	.globl byte_789444
byte_789444:
	.skip 8
	.globl long_78944c
long_78944c:
	.skip 8
	.globl byte_789454
byte_789454:
	.skip 8
	.globl long_78945c
long_78945c:
	.skip 8
	.globl byte_789464
byte_789464:
	.skip 8
	.globl long_78946c
long_78946c:
	.skip 8
	.globl byte_789474
byte_789474:
	.skip 8
	.globl long_78947c
long_78947c:
	.skip 8
	.globl byte_789484
byte_789484:
	.skip 8
	.globl long_78948c
long_78948c:
	.skip 8
	.globl byte_789494
byte_789494:
	.skip 8
	.globl long_78949c
long_78949c:
	.skip 8
	.globl byte_7894a4
byte_7894a4:
	.skip 8
	.globl long_7894ac
long_7894ac:
	.skip 8
	.globl byte_7894b4
byte_7894b4:
	.skip 8
	.globl long_7894bc
long_7894bc:
	.skip 8
	.globl byte_7894c4
byte_7894c4:
	.skip 2064
	.globl long_789cd4
long_789cd4:
	.skip 8
	.globl byte_789cdc
byte_789cdc:
	.skip 8
	.globl long_789ce4
long_789ce4:
	.skip 8
	.globl byte_789cec
byte_789cec:
	.skip 680
	.globl byte_789f94
byte_789f94:
	.skip 4
	.globl int_789f98
int_789f98:
	.skip 4
	.globl int_789f9c
int_789f9c:
	.skip 8
	.globl long_789fa4
long_789fa4:
	.skip 2048
	.globl long_78a7a4
long_78a7a4:
	.skip 8
	.globl byte_78a7ac
byte_78a7ac:
	.skip 1
	.globl byte_78a7ad
byte_78a7ad:
	.skip 7
	.globl long_78a7b4
long_78a7b4:
	.skip 8
	.globl byte_78a7bc
byte_78a7bc:
	.skip 8
	.globl long_78a7c4
long_78a7c4:
	.skip 8
	.globl byte_78a7cc
byte_78a7cc:
	.skip 5
	.globl byte_78a7d1
byte_78a7d1:
	.skip 3
	.globl long_78a7d4
long_78a7d4:
	.skip 8
	.globl byte_78a7dc
byte_78a7dc:
	.skip 8
	.globl long_78a7e4
long_78a7e4:
	.skip 8
	.globl byte_78a7ec
byte_78a7ec:
	.skip 8
	.globl long_78a7f4
long_78a7f4:
	.skip 8
	.globl long_78a7fc
long_78a7fc:
	.skip 8
	.globl byte_78a804
byte_78a804:
	.skip 8
	.globl long_78a80c
long_78a80c:
	.skip 8
	.globl byte_78a814
byte_78a814:
	.skip 280
	.globl long_78a92c
long_78a92c:
	.skip 8
	.globl byte_78a934
byte_78a934:
	.skip 536
	.globl long_78ab4c
long_78ab4c:
	.skip 8
	.globl byte_78ab54
byte_78ab54:
	.skip 8
	.globl long_78ab5c
long_78ab5c:
	.skip 8
	.globl byte_78ab64
byte_78ab64:
	.skip 8
	.globl long_78ab6c
long_78ab6c:
	.skip 8
	.globl byte_78ab74
byte_78ab74:
	.skip 4
	.globl int_78ab78
int_78ab78:
	.skip 4
	.globl long_78ab7c
long_78ab7c:
	.skip 8
	.globl byte_78ab84
byte_78ab84:
	.skip 8
	.globl long_78ab8c
long_78ab8c:
	.skip 8
	.globl byte_78ab94
byte_78ab94:
	.skip 4
	.globl int_78ab98
int_78ab98:
	.skip 4
	.globl long_78ab9c
long_78ab9c:
	.skip 8
	.globl byte_78aba4
byte_78aba4:
	.skip 8
	.globl long_78abac
long_78abac:
	.skip 8
	.globl byte_78abb4
byte_78abb4:
	.skip 8
	.globl long_78abbc
long_78abbc:
	.skip 8
	.globl byte_78abc4
byte_78abc4:
	.skip 8
	.globl long_78abcc
long_78abcc:
	.skip 8
	.globl byte_78abd4
byte_78abd4:
	.skip 8
	.globl long_78abdc
long_78abdc:
	.skip 8
	.globl byte_78abe4
byte_78abe4:
	.skip 8
	.globl long_78abec
long_78abec:
	.skip 8
	.globl byte_78abf4
byte_78abf4:
	.skip 8
	.globl long_78abfc
long_78abfc:
	.skip 8
	.globl byte_78ac04
byte_78ac04:
	.skip 8
	.globl long_78ac0c
long_78ac0c:
	.skip 8
	.globl byte_78ac14
byte_78ac14:
	.skip 8
	.globl long_78ac1c
long_78ac1c:
	.skip 8
	.globl byte_78ac24
byte_78ac24:
	.skip 8
	.globl long_78ac2c
long_78ac2c:
	.skip 8
	.globl byte_78ac34
byte_78ac34:
	.skip 8
	.globl long_78ac3c
long_78ac3c:
	.skip 8
	.globl byte_78ac44
byte_78ac44:
	.skip 8
	.globl long_78ac4c
long_78ac4c:
	.skip 8
	.globl byte_78ac54
byte_78ac54:
	.skip 8
	.globl long_78ac5c
long_78ac5c:
	.skip 8
	.globl byte_78ac64
byte_78ac64:
	.skip 8
	.globl long_78ac6c
long_78ac6c:
	.skip 8
	.globl byte_78ac74
byte_78ac74:
	.skip 8
	.globl long_78ac7c
long_78ac7c:
	.skip 8
	.globl byte_78ac84
byte_78ac84:
	.skip 8
	.globl long_78ac8c
long_78ac8c:
	.skip 8
	.globl byte_78ac94
byte_78ac94:
	.skip 24
	.globl long_78acac
long_78acac:
	.skip 8
	.globl byte_78acb4
byte_78acb4:
	.skip 8
	.globl long_78acbc
long_78acbc:
	.skip 8
	.globl byte_78acc4
byte_78acc4:
	.skip 8
	.globl long_78accc
long_78accc:
	.skip 8
	.globl byte_78acd4
byte_78acd4:
	.skip 8
	.globl long_78acdc
long_78acdc:
	.skip 8
	.globl byte_78ace4
byte_78ace4:
	.skip 8
	.globl long_78acec
long_78acec:
	.skip 8
	.globl byte_78acf4
byte_78acf4:
	.skip 8
	.globl long_78acfc
long_78acfc:
	.skip 8
	.globl byte_78ad04
byte_78ad04:
	.skip 8
	.globl long_78ad0c
long_78ad0c:
	.skip 8
	.globl byte_78ad14
byte_78ad14:
	.skip 8
	.globl long_78ad1c
long_78ad1c:
	.skip 8
	.globl byte_78ad24
byte_78ad24:
	.skip 8
	.globl long_78ad2c
long_78ad2c:
	.skip 8
	.globl byte_78ad34
byte_78ad34:
	.skip 8
	.globl long_78ad3c
long_78ad3c:
	.skip 8
	.globl byte_78ad44
byte_78ad44:
	.skip 8
	.globl long_78ad4c
long_78ad4c:
	.skip 8
	.globl byte_78ad54
byte_78ad54:
	.skip 8
	.globl long_78ad5c
long_78ad5c:
	.skip 8
	.globl byte_78ad64
byte_78ad64:
	.skip 8
	.globl long_78ad6c
long_78ad6c:
	.skip 8
	.globl byte_78ad74
byte_78ad74:
	.skip 8
	.globl long_78ad7c
long_78ad7c:
	.skip 8
	.globl byte_78ad84
byte_78ad84:
	.skip 8
	.globl long_78ad8c
long_78ad8c:
	.skip 8
	.globl byte_78ad94
byte_78ad94:
	.skip 8
	.globl long_78ad9c
long_78ad9c:
	.skip 8
	.globl byte_78ada4
byte_78ada4:
	.skip 8
	.globl long_78adac
long_78adac:
	.skip 8
	.globl byte_78adb4
byte_78adb4:
	.skip 8
	.globl long_78adbc
long_78adbc:
	.skip 8
	.globl byte_78adc4
byte_78adc4:
	.skip 8
	.globl long_78adcc
long_78adcc:
	.skip 8
	.globl byte_78add4
byte_78add4:
	.skip 8
	.globl long_78addc
long_78addc:
	.skip 8
	.globl byte_78ade4
byte_78ade4:
	.skip 8
	.globl long_78adec
long_78adec:
	.skip 8
	.globl byte_78adf4
byte_78adf4:
	.skip 8
	.globl long_78adfc
long_78adfc:
	.skip 8
	.globl byte_78ae04
byte_78ae04:
	.skip 8
	.globl long_78ae0c
long_78ae0c:
	.skip 8
	.globl byte_78ae14
byte_78ae14:
	.skip 8
	.globl long_78ae1c
long_78ae1c:
	.skip 8
	.globl byte_78ae24
byte_78ae24:
	.skip 8
	.globl long_78ae2c
long_78ae2c:
	.skip 8
	.globl byte_78ae34
byte_78ae34:
	.skip 8
	.globl long_78ae3c
long_78ae3c:
	.skip 8
	.globl byte_78ae44
byte_78ae44:
	.skip 8
	.globl long_78ae4c
long_78ae4c:
	.skip 8
	.globl byte_78ae54
byte_78ae54:
	.skip 8
	.globl long_78ae5c
long_78ae5c:
	.skip 8
	.globl byte_78ae64
byte_78ae64:
	.skip 8
	.globl long_78ae6c
long_78ae6c:
	.skip 8
	.globl byte_78ae74
byte_78ae74:
	.skip 8
	.globl long_78ae7c
long_78ae7c:
	.skip 8
	.globl byte_78ae84
byte_78ae84:
	.skip 8
	.globl long_78ae8c
long_78ae8c:
	.skip 8
	.globl byte_78ae94
byte_78ae94:
	.skip 8
	.globl long_78ae9c
long_78ae9c:
	.skip 8
	.globl byte_78aea4
byte_78aea4:
	.skip 8
	.globl long_78aeac
long_78aeac:
	.skip 8
	.globl byte_78aeb4
byte_78aeb4:
	.skip 8
	.globl long_78aebc
long_78aebc:
	.skip 8
	.globl byte_78aec4
byte_78aec4:
	.skip 8
	.globl long_78aecc
long_78aecc:
	.skip 8
	.globl byte_78aed4
byte_78aed4:
	.skip 8
	.globl long_78aedc
long_78aedc:
	.skip 8
	.globl byte_78aee4
byte_78aee4:
	.skip 8
	.globl long_78aeec
long_78aeec:
	.skip 8
	.globl byte_78aef4
byte_78aef4:
	.skip 8
	.globl long_78aefc
long_78aefc:
	.skip 8
	.globl byte_78af04
byte_78af04:
	.skip 8
	.globl long_78af0c
long_78af0c:
	.skip 8
	.globl byte_78af14
byte_78af14:
	.skip 8
	.globl long_78af1c
long_78af1c:
	.skip 8
	.globl byte_78af24
byte_78af24:
	.skip 8
	.globl long_78af2c
long_78af2c:
	.skip 8
	.globl byte_78af34
byte_78af34:
	.skip 8
	.globl long_78af3c
long_78af3c:
	.skip 8
	.globl byte_78af44
byte_78af44:
	.skip 8
	.globl long_78af4c
long_78af4c:
	.skip 8
	.globl byte_78af54
byte_78af54:
	.skip 8
	.globl long_78af5c
long_78af5c:
	.skip 8
	.globl byte_78af64
byte_78af64:
	.skip 4
	.globl int_78af68
int_78af68:
	.skip 4
	.globl long_78af6c
long_78af6c:
	.skip 8
	.globl byte_78af74
byte_78af74:
	.skip 2064
	.globl long_78b784
long_78b784:
	.skip 8
	.globl byte_78b78c
byte_78b78c:
	.skip 776
	.globl int_78ba94
int_78ba94:
	.skip 4
	.globl int_78ba98
int_78ba98:
	.skip 4
	.globl byte_78ba9c
byte_78ba9c:
	.skip 8
	.globl short_78baa4
short_78baa4:
	.skip 8
	.globl long_78baac
long_78baac:
	.skip 20
	.globl long_78bac0
long_78bac0:
	.skip 8436
	.globl byte_78dbb4
byte_78dbb4:
	.skip 12
	.globl int_78dbc0
int_78dbc0:
	.skip 4
	.globl int_78dbc4
int_78dbc4:
	.skip 4
	.globl byte_78dbc8
byte_78dbc8:
	.skip 1
	.globl byte_78dbc9
byte_78dbc9:
	.skip 1
	.globl byte_78dbca
byte_78dbca:
	.skip 2
	.globl long_78dbcc
long_78dbcc:
	.skip 8
	.globl byte_78dbd4
byte_78dbd4:
	.skip 16
	.globl block_78dbe4
block_78dbe4:
	.skip 16
	.globl int_78dbf4
int_78dbf4:
	.skip 4
	.globl int_78dbf8
int_78dbf8:
	.skip 4
	.globl long_78dbfc
long_78dbfc:
	.skip 7176
	.globl int_78f804
int_78f804:
	.skip 4
	.globl int_78f808
int_78f808:
	.skip 4620
	.globl int_790a14
int_790a14:
	.skip 4
	.globl int_790a18
int_790a18:
	.skip 4
	.globl long_790a1c
long_790a1c:
	.skip 8
	.globl byte_790a24
byte_790a24:
	.skip 1552
	.globl int_791034
int_791034:
	.skip 4
	.globl byte_791038
byte_791038:
	.skip 1
	.globl byte_791039
byte_791039:
	.skip 1
	.globl byte_79103a
byte_79103a:
	.skip 2
	.globl int_79103c
int_79103c:
	.skip 14056
	.globl block_794724
block_794724:
	.skip 16
	.globl block_794734
block_794734:
	.skip 16
	.globl block_794744
block_794744:
	.skip 16
	.globl block_794754
block_794754:
	.skip 16
	.globl block_794764
block_794764:
	.skip 16
	.globl block_794774
block_794774:
	.skip 16
	.globl block_794784
block_794784:
	.skip 16
	.globl block_794794
block_794794:
	.skip 24
	.globl byte_7947ac
byte_7947ac:
	.skip 8
	.globl byte_7947b4
byte_7947b4:
	.skip 4
	.globl int_7947b8
int_7947b8:
	.skip 4
	.globl long_7947bc
long_7947bc:
	.skip 8
	.globl byte_7947c4
byte_7947c4:
	.skip 4
	.globl int_7947c8
int_7947c8:
	.skip 4
	.globl int_7947cc
int_7947cc:
	.skip 4
	.globl byte_7947d0
byte_7947d0:
	.skip 4
	.globl long_7947d4
long_7947d4:
	.skip 8
	.globl int_7947dc
int_7947dc:
	.skip 4
	.globl int_7947e0
int_7947e0:
	.skip 4
	.globl int_7947e4
int_7947e4:
	.skip 4
	.globl int_7947e8
int_7947e8:
	.skip 4
	.globl long_7947ec
long_7947ec:
	.skip 8
	.globl long_7947f4
long_7947f4:
	.skip 8
	.globl long_7947fc
long_7947fc:
	.skip 8
	.globl block_794804
block_794804:
	.skip 16
	.globl block_794814
block_794814:
	.skip 16
	.globl block_794824
block_794824:
	.skip 16
	.globl block_794834
block_794834:
	.skip 16
	.globl long_794844
long_794844:
	.skip 8
	.globl long_79484c
long_79484c:
	.skip 8
	.globl block_794854
block_794854:
	.skip 16
	.globl int_794864
int_794864:
	.skip 8
	.globl int_79486c
int_79486c:
	.skip 4
	.globl int_794870
int_794870:
	.skip 4
	.globl int_794874
int_794874:
	.skip 4
	.globl int_794878
int_794878:
	.skip 4
	.globl long_79487c
long_79487c:
	.skip 8
	.globl long_794884
long_794884:
	.skip 8
	.globl long_79488c
long_79488c:
	.skip 96
	.globl long_7948ec
long_7948ec:
	.skip 8
	.globl long_7948f4
long_7948f4:
	.skip 8
	.globl long_7948fc
long_7948fc:
	.skip 8
	.globl long_794904
long_794904:
	.skip 8208
	.globl block_796914
block_796914:
	.skip 16
	.globl block_796924
block_796924:
	.skip 16
	.globl long_796934
long_796934:
	.skip 2320
	.globl block_797244
block_797244:
	.skip 16
	.globl block_797254
block_797254:
	.skip 16
	.globl long_797264
long_797264:
	.skip 16
	.globl long_797274
long_797274:
	.skip 8
	.globl int_79727c
int_79727c:
	.skip 8
	.globl long_797284
long_797284:
	.skip 8
	.globl long_79728c
long_79728c:
	.skip 8
	.globl long_797294
long_797294:
	.skip 8
	.globl int_79729c
int_79729c:
	.skip 4
	.globl int_7972a0
int_7972a0:
	.skip 4
	.globl int_7972a4
int_7972a4:
	.skip 4
	.globl int_7972a8
int_7972a8:
	.skip 4
	.globl int_7972ac
int_7972ac:
	.skip 4
	.globl int_7972b0
int_7972b0:
	.skip 4
	.globl int_7972b4
int_7972b4:
	.skip 4
	.globl int_7972b8
int_7972b8:
	.skip 4
	.globl int_7972bc
int_7972bc:
	.skip 8
	.globl block_7972c4
block_7972c4:
	.skip 16
	.globl int_7972d4
int_7972d4:
	.skip 4
	.globl int_7972d8
int_7972d8:
	.skip 4
	.globl int_7972dc
int_7972dc:
	.skip 4
	.globl block_7972e0
block_7972e0:
	.skip 16
	.globl block_7972f0
block_7972f0:
	.skip 16
	.globl block_797300
block_797300:
	.skip 16
	.globl int_797310
int_797310:
	.skip 4
	.globl int_797314
int_797314:
	.skip 4
	.globl int_797318
int_797318:
	.skip 4
	.globl int_79731c
int_79731c:
	.skip 8
	.globl block_797324
block_797324:
	.skip 80
	.globl long_797374
long_797374:
	.skip 12
	.globl data_797380
data_797380:
	.skip 4
	.globl long_797384
long_797384:
	.skip 8
	.globl long_79738c
long_79738c:
	.skip 8
	.globl byte_797394
byte_797394:
	.skip 8
	.globl block_79739c
block_79739c:
	.skip 16
	.globl block_7973ac
block_7973ac:
	.skip 16
	.globl long_7973bc
long_7973bc:
	.skip 8
	.globl short_7973c4
short_7973c4:
	.skip 2
	.globl byte_7973c6
byte_7973c6:
	.skip 14
	.globl block_7973d4
block_7973d4:
	.skip 16
	.globl block_7973e4
block_7973e4:
	.skip 16
	.globl block_7973f4
block_7973f4:
	.skip 16
	.globl block_797404
block_797404:
	.skip 16
	.globl block_797414
block_797414:
	.skip 16
	.globl byte_797424
byte_797424:
	.skip 1
	.globl byte_797425
byte_797425:
	.skip 1
	.globl byte_797426
byte_797426:
	.skip 17742
	.globl block_79b974
block_79b974:
	.skip 16
	.globl block_79b984
block_79b984:
	.skip 16
	.globl block_79b994
block_79b994:
	.skip 16
	.globl long_79b9a4
long_79b9a4:
	.skip 8
	.globl byte_79b9ac
byte_79b9ac:
	.skip 8
	.globl long_79b9b4
long_79b9b4:
	.skip 8
	.globl long_79b9bc
long_79b9bc:
	.skip 8
	.globl long_79b9c4
long_79b9c4:
	.skip 8
	.globl int_79b9cc
int_79b9cc:
	.skip 4
	.globl int_79b9d0
int_79b9d0:
	.skip 2180
	.globl block_79c254
block_79c254:
	.skip 24
	.globl long_79c26c
long_79c26c:
	.skip 8
	.globl block_79c274
block_79c274:
	.skip 16
	.globl block_79c284
block_79c284:
	.skip 16
	.globl block_79c294
block_79c294:
	.skip 16
	.globl block_79c2a4
block_79c2a4:
	.skip 16
	.globl block_79c2b4
block_79c2b4:
	.skip 16
	.globl block_79c2c4
block_79c2c4:
	.skip 24
	.globl long_79c2dc
long_79c2dc:
	.skip 8
	.globl block_79c2e4
block_79c2e4:
	.skip 16
	.globl block_79c2f4
block_79c2f4:
	.skip 16
	.globl block_79c304
block_79c304:
	.skip 16
	.globl block_79c314
block_79c314:
	.skip 16
	.globl block_79c324
block_79c324:
	.skip 16
	.globl block_79c334
block_79c334:
	.skip 24
	.globl long_79c34c
long_79c34c:
	.skip 8
	.globl block_79c354
block_79c354:
	.skip 16
	.globl block_79c364
block_79c364:
	.skip 16
	.globl block_79c374
block_79c374:
	.skip 16
	.globl block_79c384
block_79c384:
	.skip 16
	.globl block_79c394
block_79c394:
	.skip 16
	.globl block_79c3a4
block_79c3a4:
	.skip 16
	.globl block_79c3b4
block_79c3b4:
	.skip 16
	.globl long_79c3c4
long_79c3c4:
	.skip 8
	.globl int_79c3cc
int_79c3cc:
	.skip 8
	.globl long_79c3d4
long_79c3d4:
	.skip 8
	.globl long_79c3dc
long_79c3dc:
	.skip 8
	.globl long_79c3e4
long_79c3e4:
	.skip 8
	.globl long_79c3ec
long_79c3ec:
	.skip 8
	.globl int_79c3f4
int_79c3f4:
	.skip 8
	.globl long_79c3fc
long_79c3fc:
	.skip 36
	.globl int_79c420
int_79c420:
	.skip 110432
	.globl wait_and_serve_busy
wait_and_serve_busy:
	.skip 16
	.globl data_7b7390
data_7b7390:
	.skip 65536
	.globl emutls_num_object
emutls_num_object:
	.skip 8
	.globl emutls_init_once_once
emutls_init_once_once:
	.skip 16
	.globl emutls_pthread_key
emutls_pthread_key:
	.skip 8
	.globl emutls_mutex
emutls_mutex:
	.skip 8
	.globl data_7c73b8
data_7c73b8:
	.skip 8
	.globl data_7c73c0
data_7c73c0:
	.skip 8
	.globl data_7c73c8
data_7c73c8:
	.skip 8
	.globl data_7c73d0
data_7c73d0:
	.skip 8
	.globl data_7c73d8
data_7c73d8:
	.skip 8
	.globl long_7c73e0
long_7c73e0:
	.skip 8
	.globl block_7c73e8
block_7c73e8:
	.skip 8
	.globl data_7c73f0
data_7c73f0:
	.skip 7
	.globl data_7c73f7
data_7c73f7:
	.skip 1
	.globl byte_7c73f8
byte_7c73f8:
	.skip 1
	.globl byte_7c73f9
byte_7c73f9:
	.skip 1
	.globl byte_7c73fa
byte_7c73fa:
	.skip 6
	.globl block_7c7400
block_7c7400:
	.skip 8
	.globl data_7c7408
data_7c7408:
	.skip 8
	.globl long_7c7410
long_7c7410:
	.skip 8
	.globl long_7c7418
long_7c7418:
	.skip 8
	.globl block_7c7420
block_7c7420:
	.skip 8
	.globl data_7c7428
data_7c7428:
	.skip 8
	.globl long_7c7430
long_7c7430:
	.skip 8
	.globl block_7c7438
block_7c7438:
	.skip 8
	.globl data_7c7440
data_7c7440:
	.skip 8
	.globl payload_args
payload_args:
	.skip 8
	.globl jmpbuf
jmpbuf:
	.skip 8
	.globl long_7c7458
long_7c7458:
	.skip 8
	.globl long_7c7460
long_7c7460:
	.skip 240
	.globl ptr_syscall
ptr_syscall:
	.skip 8
	.globl vsnprintf_0
vsnprintf_0:
	.skip 8
	.globl snprintf_0
snprintf_0:
	.skip 8
	.globl strerror_0
strerror_0:
	.skip 8
	.globl __error_1
__error_1:
	.skip 8
	.globl __error_0
__error_0:
	.skip 8
	.globl data_7c7580
data_7c7580:
	.skip 8
	.globl data_7c7588
data_7c7588:
	.skip 8
	.globl data_7c7590
data_7c7590:
	.skip 8
	.globl data_7c7598
data_7c7598:
	.skip 8
	.globl data_7c75a0
data_7c75a0:
	.skip 8
	.globl data_7c75a8
data_7c75a8:
	.skip 8
	.globl data_7c75b0
data_7c75b0:
	.skip 8
	.globl data_7c75b8
data_7c75b8:
	.skip 8
	.globl data_7c75c0
data_7c75c0:
	.skip 8
	.globl data_7c75c8
data_7c75c8:
	.skip 8
	.globl data_7c75d0
data_7c75d0:
	.skip 8
	.globl data_7c75d8
data_7c75d8:
	.skip 8
	.globl data_7c75e0
data_7c75e0:
	.skip 8
	.globl data_7c75e8
data_7c75e8:
	.skip 8
	.globl pipe_addr
pipe_addr:
	.skip 16
	.globl proc_cache
proc_cache:
	.skip 16
	.globl data_7c7610
data_7c7610:
	.skip 1584
	.globl strcpy_3
strcpy_3:
	.skip 8
	.globl strcpy_0
strcpy_0:
	.skip 8
	.globl strcpy_1
strcpy_1:
	.skip 8
	.globl strcpy_2
strcpy_2:
	.skip 8
	.globl sprintf
sprintf:
	.skip 8
	.globl getenv_0
getenv_0:
	.skip 8
	.globl strcat
strcat:
	.skip 8
	.globl calloc_4
calloc_4:
	.skip 8
	.globl calloc_0
calloc_0:
	.skip 8
	.globl calloc_1
calloc_1:
	.skip 8
	.globl calloc_2
calloc_2:
	.skip 8
	.globl calloc_3
calloc_3:
	.skip 8
	.globl free_4
free_4:
	.skip 8
	.globl free_0
free_0:
	.skip 8
	.globl free_1
free_1:
	.skip 8
	.globl free_2
free_2:
	.skip 8
	.globl free_3
free_3:
	.skip 8
	.globl strcmp_3
strcmp_3:
	.skip 8
	.globl strcmp_0
strcmp_0:
	.skip 8
	.globl strcmp_1
strcmp_1:
	.skip 8
	.globl strcmp_2
strcmp_2:
	.skip 8
	.globl strncmp_1
strncmp_1:
	.skip 8
	.globl strncmp_0
strncmp_0:
	.skip 8
	.globl strlen_0
strlen_0:
	.skip 8
	.globl malloc_1
malloc_1:
	.skip 8
	.globl malloc_0
malloc_0:
	.skip 8
	.globl memcpy_1
memcpy_1:
	.skip 8
	.globl memcpy_0
memcpy_0:
	.skip 8
	.globl sceKernelLoadStartModule
sceKernelLoadStartModule:
	.skip 8
	.globl sceKernelStopUnloadModule
sceKernelStopUnloadModule:
	.skip 8
	.globl sceSysmoduleLoadModuleInternal
sceSysmoduleLoadModuleInternal:
	.skip 8
	.globl g_dlerrno
g_dlerrno:
	.skip 8
	.globl g_root
g_root:
	.skip 8
	.globl getargc
getargc:
	.skip 8
	.globl getargv
getargv:
	.skip 8
	.globl environ
environ:
	.skip 8
	.globl _Strerror
_Strerror:
	.skip 8
	.globl iommu_mmio_kaddr
iommu_mmio_kaddr:
	.skip 8
	.globl iommu_cb_base
iommu_cb_base:
	.skip 8
	.globl iommu_cb_index
iommu_cb_index:
	.skip 8
