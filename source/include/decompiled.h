// The words the decompiled code is written with: short names for sizes, parts of a value, and the vector instructions of the processor.
#pragma once
#define __MM_MALLOC_H      // the header below shall not look for the system's memory functions
#include <smmintrin.h>
typedef unsigned char _BYTE;
typedef unsigned short _WORD;
typedef unsigned int _DWORD;
typedef unsigned long _QWORD;
typedef unsigned __int128 _OWORD;
typedef char _BOOL1;
typedef short _BOOL2;
typedef int _BOOL4;
typedef long _BOOL8;
typedef _BYTE _UNKNOWN;
typedef unsigned int uint;
typedef unsigned char uchar;
typedef unsigned short ushort;
typedef unsigned long ulong;
typedef long double _TBYTE;

// Short names used throughout the source.
typedef unsigned char uint8;
typedef unsigned short uint16;
typedef unsigned int uint32;
typedef unsigned long uint64;
typedef unsigned __int128 uint128;
typedef char int8;
typedef short int16;
typedef int int32;
typedef long int64;
typedef __int128 int128;
// What stands `place` steps behind `base` (bytes, when base is a plain address).
#define AT(type, base, place) (*(type *)((base) + (place)))

#define __int8 char
#define __int16 short
#define __int32 int
#define __int64 long
#define __fastcall
#define __cdecl
#define __stdcall
#define __usercall
#define PC_CALL __attribute__((ms_abi))      // called by mods made for Windows, with its rules
#define __userpurge
#define __noreturn __attribute__((noreturn))
#define __spoils(...)
#define __unaligned
#define __hidden
#ifndef __cplusplus
#define bool _Bool
#define true 1
#define false 0
#endif
#define NULL ((void *)0)

// Parts of a value, by their place in memory.
#define PART(x, type, n) (*((type *)&(x) + (n)))
#define LAST(x, part) (sizeof(x) / sizeof(part) - 1)
#define BYTEn(x, n) PART(x, _BYTE, n)
#define WORDn(x, n) PART(x, _WORD, n)
#define DWORDn(x, n) PART(x, _DWORD, n)
#define LOBYTE(x) BYTEn(x, 0)
#define LOWORD(x) WORDn(x, 0)
#define LODWORD(x) DWORDn(x, 0)
#define LOQWORD(x) PART(x, _QWORD, 0)
#define HIBYTE(x) BYTEn(x, LAST(x, _BYTE))
#define HIWORD(x) WORDn(x, LAST(x, _WORD))
#define HIDWORD(x) DWORDn(x, LAST(x, _DWORD))
#define HIQWORD(x) PART(x, _QWORD, LAST(x, _QWORD))
#define BYTE1(x) BYTEn(x, 1)
#define BYTE2(x) BYTEn(x, 2)
#define BYTE3(x) BYTEn(x, 3)
#define BYTE4(x) BYTEn(x, 4)
#define BYTE5(x) BYTEn(x, 5)
#define BYTE6(x) BYTEn(x, 6)
#define BYTE7(x) BYTEn(x, 7)
#define BYTE8(x) BYTEn(x, 8)
#define BYTE9(x) BYTEn(x, 9)
#define BYTE10(x) BYTEn(x, 10)
#define BYTE11(x) BYTEn(x, 11)
#define BYTE12(x) BYTEn(x, 12)
#define BYTE13(x) BYTEn(x, 13)
#define BYTE14(x) BYTEn(x, 14)
#define BYTE15(x) BYTEn(x, 15)
#define WORD1(x) WORDn(x, 1)
#define WORD2(x) WORDn(x, 2)
#define WORD3(x) WORDn(x, 3)
#define WORD4(x) WORDn(x, 4)
#define WORD5(x) WORDn(x, 5)
#define WORD6(x) WORDn(x, 6)
#define WORD7(x) WORDn(x, 7)
#define DWORD1(x) DWORDn(x, 1)
#define DWORD2(x) DWORDn(x, 2)
#define DWORD3(x) DWORDn(x, 3)
#define SLOBYTE(x) PART(x, signed char, 0)
#define SLOWORD(x) PART(x, short, 0)
#define SLODWORD(x) PART(x, int, 0)
#define SHIBYTE(x) PART(x, signed char, LAST(x, _BYTE))
#define SHIWORD(x) PART(x, short, LAST(x, _WORD))
#define SHIDWORD(x) PART(x, int, LAST(x, _DWORD))
#define SBYTE1(x) PART(x, signed char, 1)
#define SBYTE2(x) PART(x, signed char, 2)
#define SBYTE3(x) PART(x, signed char, 3)
#define SBYTE4(x) PART(x, signed char, 4)
#define SBYTE5(x) PART(x, signed char, 5)
#define SBYTE6(x) PART(x, signed char, 6)
#define SBYTE7(x) PART(x, signed char, 7)
#define SWORD1(x) PART(x, short, 1)
#define SWORD2(x) PART(x, short, 2)
#define SWORD3(x) PART(x, short, 3)
#define SDWORD1(x) PART(x, int, 1)
#define SDWORD2(x) PART(x, int, 2)
#define SDWORD3(x) PART(x, int, 3)

#define __PASTE16__(h, l) ((_WORD)((_WORD)(_BYTE)(h) << 8 | (_BYTE)(l)))
#define __PAIR16__(h, l) __PASTE16__(h, l)
#define __PAIR32__(h, l) ((_DWORD)(_WORD)(h) << 16 | (_WORD)(l))
#define __PAIR64__(h, l) ((_QWORD)(_DWORD)(h) << 32 | (_DWORD)(l))
#define __PAIR128__(h, l) ((_OWORD)(_QWORD)(h) << 64 | (_QWORD)(l))
#define __SPAIR64__(h, l) ((long)__PAIR64__(h, l))
#define __SPAIR128__(h, l) ((__int128)__PAIR128__(h, l))
#define FN static inline __attribute__((always_inline))
FN _BYTE __ROL1__(_BYTE v, int n) { n &= 7; return v << n | v >> (-n & 7); }
FN _WORD __ROL2__(_WORD v, int n) { n &= 15; return v << n | v >> (-n & 15); }
FN _DWORD __ROL4__(_DWORD v, int n) { n &= 31; return v << n | v >> (-n & 31); }
FN _QWORD __ROL8__(_QWORD v, int n) { n &= 63; return v << n | v >> (-n & 63); }
FN _BYTE __ROR1__(_BYTE v, int n) { return __ROL1__(v, -n & 7); }
FN _WORD __ROR2__(_WORD v, int n) { return __ROL2__(v, -n & 15); }
FN _DWORD __ROR4__(_DWORD v, int n) { return __ROL4__(v, -n & 31); }
FN _QWORD __ROR8__(_QWORD v, int n) { return __ROL8__(v, -n & 63); }
#define _byteswap_ushort(x) __builtin_bswap16(x)
#define _byteswap_ulong(x) __builtin_bswap32(x)
#define _byteswap_uint64(x) __builtin_bswap64(x)
#define __popcnt(x) ((unsigned)__builtin_popcount(x))
#define __popcnt64(x) ((unsigned long)__builtin_popcountl(x))
#define __CFADD__(x, y) __extension__({ __typeof__((x) + (y)) carry_; __builtin_add_overflow((sizeof(x) == 8 ? (_QWORD)(x) : (_DWORD)(x)), (y), &carry_) ? 1 : 0; })
#define __OFADD__(x, y) __extension__({ __typeof__((x) + (y)) over_; (int)__builtin_add_overflow((x), (y), &over_); })
#define __OFSUB__(x, y) __extension__({ __typeof__((x) - (y)) over_; (int)__builtin_sub_overflow((x), (y), &over_); })
#define __CFSHL__(x, n) ((int)(((x) >> (8 * sizeof(x) - (n))) & 1))
#define __CFSHR__(x, n) ((int)(((x) >> ((n) - 1)) & 1))
FN _BYTE _bittest_(const int *a, int b) { return *a >> (b & 31) & 1; }
#define _bittest(a, b) _bittest_((const int *)(a), b)
FN _BYTE _bittest64_(const long *a, long b) { return *a >> (b & 63) & 1; }
#define _bittest64(a, b) _bittest64_((const long *)(a), b)
#define _BitScanForward(i, v) __extension__({ unsigned v_ = (v); if (v_) *(i) = __builtin_ctz(v_); (_BYTE)(v_ != 0); })
#define _BitScanForward64(i, v) __extension__({ unsigned long v_ = (v); if (v_) *(i) = __builtin_ctzl(v_); (_BYTE)(v_ != 0); })
#define _BitScanReverse(i, v) __extension__({ unsigned v_ = (v); if (v_) *(i) = 31 - __builtin_clz(v_); (_BYTE)(v_ != 0); })
#define _BitScanReverse64(i, v) __extension__({ unsigned long v_ = (v); if (v_) *(i) = 63 - __builtin_clzl(v_); (_BYTE)(v_ != 0); })
#define abs32(x) __builtin_abs(x)
#define abs64(x) __builtin_labs(x)

// Steps that no other thread can come in between.
#define _InterlockedExchange(p, v) __atomic_exchange_n((p), (v), __ATOMIC_SEQ_CST)
#define _InterlockedExchange8(p, v) __atomic_exchange_n((p), (v), __ATOMIC_SEQ_CST)
#define _InterlockedExchange64(p, v) __atomic_exchange_n((p), (v), __ATOMIC_SEQ_CST)
#define _InterlockedIncrement(p) __atomic_add_fetch((p), 1, __ATOMIC_SEQ_CST)
#define _InterlockedDecrement(p) __atomic_sub_fetch((p), 1, __ATOMIC_SEQ_CST)
#define _InterlockedIncrement64(p) __atomic_add_fetch((p), 1, __ATOMIC_SEQ_CST)
#define _InterlockedDecrement64(p) __atomic_sub_fetch((p), 1, __ATOMIC_SEQ_CST)
#define _InterlockedAdd(p, v) __atomic_add_fetch((p), (v), __ATOMIC_SEQ_CST)
#define _InterlockedAdd64(p, v) __atomic_add_fetch((p), (v), __ATOMIC_SEQ_CST)
#define _InterlockedExchangeAdd(p, v) __atomic_fetch_add((p), (v), __ATOMIC_SEQ_CST)
#define _InterlockedExchangeAdd64(p, v) __atomic_fetch_add((p), (v), __ATOMIC_SEQ_CST)
#define _InterlockedOr(p, v) __atomic_fetch_or((p), (v), __ATOMIC_SEQ_CST)
#define _InterlockedAnd(p, v) __atomic_fetch_and((p), (v), __ATOMIC_SEQ_CST)
#define _InterlockedOr64(p, v) __atomic_fetch_or((p), (v), __ATOMIC_SEQ_CST)
#define _InterlockedAnd64(p, v) __atomic_fetch_and((p), (v), __ATOMIC_SEQ_CST)
#define _InterlockedCompareExchange(p, n, o) __extension__({ __typeof__(*(p)) old_ = (o); __atomic_compare_exchange_n((p), &old_, (n), 0, __ATOMIC_SEQ_CST, __ATOMIC_SEQ_CST); old_; })
#define _InterlockedCompareExchange64 _InterlockedCompareExchange
#define _InterlockedCompareExchange8 _InterlockedCompareExchange

// Vectors with a name for each part. A number put into one stands in its lowest part.
typedef float vec_f4 __attribute__((vector_size(16)));
typedef long long vec_i4 __attribute__((vector_size(16)));
typedef double vec_d2 __attribute__((vector_size(16)));
typedef float vec_f8 __attribute__((vector_size(32)));
typedef long long vec_i8 __attribute__((vector_size(32)));
typedef double vec_d4 __attribute__((vector_size(32)));
typedef union Vec128 {
	_OWORD whole; vec_f4 f4; vec_i4 i4; vec_d2 d2; float number; double wide; unsigned int bits; int whole32; unsigned long bits64; long whole64; __int128 swhole; unsigned char byte; unsigned short word;
	float m128_f32[4]; unsigned long m128_u64[2]; long m128_i64[2]; unsigned int m128_u32[4]; int m128_i32[4]; unsigned short m128_u16[8]; short m128_i16[8]; unsigned char m128_u8[16]; signed char m128_i8[16]; long long part_ll; unsigned long long part_ull; short part_s; signed char part_c;
	double m128d_f64[2]; signed char m128i_i8[16]; short m128i_i16[8]; int m128i_i32[4]; long m128i_i64[2]; unsigned char m128i_u8[16]; unsigned short m128i_u16[8]; unsigned int m128i_u32[4]; unsigned long m128i_u64[2];
} Vec128;
typedef union Vec256 {
	vec_f8 f8; vec_i8 i8; vec_d4 d4; Vec128 half[2]; _OWORD whole; float number; unsigned int bits; int whole32; unsigned long bits64; long long part_ll; unsigned long long part_ull; double wide;
	float m256_f32[8]; double m256d_f64[4]; signed char m256i_i8[32]; short m256i_i16[16]; int m256i_i32[8]; long m256i_i64[4]; unsigned char m256i_u8[32]; unsigned short m256i_u16[16]; unsigned int m256i_u32[8]; unsigned long m256i_u64[4];
} __attribute__((aligned(16))) Vec256;
#define COERCE_FLOAT(x) __extension__({ __auto_type from_ = (x); *(float *)&from_; })
#define COERCE_DOUBLE(x) __extension__({ __auto_type from_ = (x); *(double *)&from_; })
#define COERCE_UNSIGNED_INT(x) __extension__({ __auto_type from_ = (x); *(unsigned int *)&from_; })
#define COERCE_INT(x) __extension__({ __auto_type from_ = (x); *(int *)&from_; })
#define COERCE_SIGNED_INT32 COERCE_INT
#define COERCE_UNSIGNED_INT64(x) __extension__({ __auto_type from_ = (x); *(unsigned long *)&from_; })
#define COERCE__INT64(x) __extension__({ __auto_type from_ = (x); *(long *)&from_; })
// The same bits seen as another kind of value; what is missing is zero.
#define AS(type, x) __extension__({ __auto_type from_ = (x); type to_ = {0}; __builtin_memcpy(&to_, &from_, sizeof(from_) < sizeof(to_) ? sizeof(from_) : sizeof(to_)); to_; })
// A result put down for a moment, so that its address can be taken.
#define memset_zero(x) ((x) = (__typeof__(x)){0})
#define PUT_DOWN(x) (((__typeof__(x)[1]){x})[0])
typedef __builtin_va_list gcc_va_list;
typedef int BOOL;
#define va_start(list, last) __builtin_va_start(list, last)
#define va_end(list) __builtin_va_end(list)
#define va_copy(to, from) __builtin_va_copy(to, from)
#define NAN __builtin_nanf("")
#define INFINITY __builtin_inff()
#define fabs(x) __builtin_fabs(x)
#define fabsf(x) __builtin_fabsf(x)
#define qmemcpy(to, from, n) __builtin_memcpy((to), (from), (n))
#define __readfsqword(at) (*(unsigned long __seg_fs *)(at))
#define __readfsdword(at) (*(unsigned int __seg_fs *)(at))
FN int mm256_movemask_ps(Vec256 a) { int is; __asm__("vmovmskps %1, %0" : "=r"(is) : "x"(a.f8)); return is; }
FN int mm256_movemask_pd(Vec256 a) { int is; __asm__("vmovmskpd %1, %0" : "=r"(is) : "x"(a.f8)); return is; }
FN int mm256_movemask_epi8(Vec256 a) { int is; __asm__("vpmovmskb %1, %0" : "=r"(is) : "x"(a.f8)); return is; }
#define mm_pause() __builtin_ia32_pause()
#define mm_mfence() __sync_synchronize()
#define _bzhi_u32(a, n) ((unsigned)__builtin_ia32_bzhi_si((a), (n)))
#define _bzhi_u64(a, n) ((unsigned long)__builtin_ia32_bzhi_di((a), (n)))
FN unsigned _tzcnt_u32(unsigned a) { return a ? __builtin_ctz(a) : 32; }
FN unsigned long _tzcnt_u64(unsigned long a) { return a ? __builtin_ctzl(a) : 64; }
#define is_mul_ok(a, b) ({ __typeof__(a) all_; !__builtin_mul_overflow((a), (__typeof__(a))(b), &all_); })     // the product fits
#define __SET_PAIR__(high, low) ((unsigned __int128)(high) << (8 * sizeof(low)) | (low))                        // two halves together
#define __SETP__(a, b) (!__builtin_parity((unsigned char)((a) - (b))))                                         // the parity the processor notes
#define continue_at(place) ((void (*)(void))(void *)&place)()                                               // jumps into the middle of another function
#define BUG() __builtin_trap()                                                                                // a place nobody may reach
#include "vectors.h"
#include "simd.h"

// Square roots, the smaller and the larger, exactly as the processor does them (of a number and none it takes the second).
FN float sqrtf_(float a) { return __builtin_sqrtf(a); }
FN double sqrt_(double a) { return __builtin_sqrt(a); }
#define sqrtf sqrtf_
#define sqrt sqrt_
FN float min_x86f(float a, float b) { return a < b ? a : b; }
FN float max_x86f(float a, float b) { return a > b ? a : b; }
FN double min_x86(double a, double b) { return a < b ? a : b; }
FN double max_x86(double a, double b) { return a > b ? a : b; }

// The same words in plain language.
#define LOW32 LODWORD
#define HIGH32 HIDWORD
#define LOW8 LOBYTE
#define HIGH8 HIBYTE
#define LOW16 LOWORD
#define HIGH16 HIWORD
#define LOW64 LOQWORD
#define HIGH64 HIQWORD
#define LOW_INT32 SLODWORD
#define HIGH_INT32 SHIDWORD
#define LOW_INT8 SLOBYTE
#define HIGH_INT8 SHIBYTE
#define LOW_INT16 SLOWORD
#define HIGH_INT16 SHIWORD
#define JOIN64 __PAIR64__
#define JOIN128 __PAIR128__
#define JOIN32 __PAIR32__
#define JOIN16 __PAIR16__
#define AS_FLOAT COERCE_FLOAT
#define AS_DOUBLE COERCE_DOUBLE
#define AS_UINT32 COERCE_UNSIGNED_INT
#define AS_INT32 COERCE_INT
#define AS_UINT64 COERCE_UNSIGNED_INT64
#define swap_bytes32 _byteswap_ulong
#define swap_bytes64 _byteswap_uint64
#define swap_bytes16 _byteswap_ushort
#define atomic_exchange _InterlockedExchange
#define atomic_increment _InterlockedIncrement
#define atomic_decrement _InterlockedDecrement
#define atomic_add _InterlockedAdd
#define atomic_fetch_add _InterlockedExchangeAdd
#define atomic_or _InterlockedOr
#define atomic_and _InterlockedAnd
#define atomic_compare_exchange _InterlockedCompareExchange
#define copy_memory qmemcpy
#define minf min_x86f
#define maxf max_x86f
#define min_double min_x86
#define max_double max_x86
