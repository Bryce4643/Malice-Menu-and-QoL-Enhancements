// ============================================================================
//  Model Converter
//  Turns models and textures made for the PC into what the PS5 wants.
//
//  In this file:
//    Model Converter                              28
// ============================================================================

#include "functions.h"

// ============================================================================
//  Model Converter
// ============================================================================

int64 convert__cost_of(int64 arg_1) {
    return 2LL * AT(uint64, arg_1, 40) + 0x800000;
}

int64 convert__models_of(void *pointer_1, int64 arg_1) {
    uint64 value_1;
    int64 value_2, value_4;
    bool value_3;
    int128 wide_1, wide_2;
    uint32 *pointer_2;
    uint32 *pointer_3;
    void *ptr;

    *((uint64 *)pointer_1 + 2) = 0;
    *(uint128 *)pointer_1 = 0u;
    pointer_2 = *(uint32 **)arg_1;
    pointer_3 = *(uint32 **)(arg_1 + 8);
    if (*(uint32 **)arg_1 != pointer_3) {
        do {
            if (pointer_2[10] == 3) {
                *(uint64 *)&wide_1 = arg_1;
                *((uint64 *)&wide_1 + 1) = pointer_2;
                ptr = 0;
                wide_2 = 0u;
                value_1 = *((uint64 *)pointer_1 + 1);
                value_4 = (pointer_2[8] & 0x7FFFFFF0) + (pointer_2[9] & 0x7FFFFFF0u);
                if (value_1 < *((uint64 *)pointer_1 + 2)) {
                    *(uint128 *)value_1 = wide_1;
                    AT(uint64, value_1, 32) = ptr;
                    AT(uint128, value_1, 16) = wide_2;
                    wide_2 = 0u;
                    ptr = 0;
                    AT(uint64, value_1, 40) = value_4;
                    *((uint64 *)pointer_1 + 1) = value_1 + 48;
                } else {
                    value_2 = _ZNSt3__16vectorIN7convert4ItemENS_9allocatorIS2_EEE21__push_back_slow_pathIS2_E((void **)pointer_1, &wide_1);
                    value_3 = (wide_2 & 1) == 0;
                    *((uint64 *)pointer_1 + 1) = value_2;
                    if (!value_3)
                        cxx_delete(ptr);
                }
            }
            pointer_2 += 22;
        } while (pointer_2 != pointer_3);
    }
    return (int64)pointer_1;
}

void convert(void **this) {
    void *pointer_1;
    void *pointer_2;

    if (((uint8)this[7] & 1) != 0)
        cxx_delete(this[9]);
    pointer_1 = this[4];
    if (pointer_1) {
        this[5] = pointer_1;
        cxx_delete(pointer_1);
    }
    pointer_2 = this[1];
    if (pointer_2) {
        this[2] = pointer_2;
        cxx_delete(pointer_2);
    }
}

int64 convert__Body__follow(int64 arg_1, int64 arg_2, int arg_3) {
    uint64 value_1, value_2;
    int64 result;
    uint32 value_3;

    value_1 = AT(uint32, arg_1, 8);
    if (arg_2 + 8 <= value_1)
        value_2 = *(uint64 *)(**(uint64 **)arg_1 + arg_2);
    else
        value_2 = 0;
    result = 0xFFFFFFFFLL;
    if (value_2 >> 28 == arg_3) {
        value_3 = value_2 & 0xFFFFFFF;
        if (arg_3 != 5)
            LOW32(value_1) = AT(uint32, arg_1, 12);
        if (value_3 < (uint32)value_1)
            return value_3;
    }
    return result;
}

char convert__Body__buffer(void *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1, value_4, value_6, value_7, value_8;
    uint64 value_2;
    uint32 value_3, value_5;
    char result;

    value_1 = (uint32)arg_1;
    value_2 = *((uint32 *)pointer_1 + 2);
    value_3 = -1;
    if (value_1 + 32 <= value_2) {
        value_4 = *(uint64 *)(**(uint64 **)pointer_1 + value_1 + 24);
        if ((value_4 & 0xFFFFFFFFF0000000LL) == 0x60000000) {
            value_5 = value_4 & 0xFFFFFFF;
            if (value_5 < *((uint32 *)pointer_1 + 3))
                value_3 = value_5;
        }
    }
    if (value_1 + 12 <= value_2)
        value_6 = *(uint32 *)(**(uint64 **)pointer_1 + value_1 + 8);
    else
        value_6 = 0;
    if (value_1 + 14 <= value_2) {
        value_7 = *(uint16 *)(**(uint64 **)pointer_1 + value_1 + 12);
        if (value_3 == -1)
            return 0;
    } else {
        value_7 = 0;
        if (value_3 == -1)
            return 0;
    }
    value_8 = value_6 * value_7;
    if (value_8 + (uint64)value_3 > *((uint32 *)pointer_1 + 3))
        return 0;
    *(uint32 *)arg_2 = value_3;
    result = 1;
    AT(uint32, arg_2, 4) = value_8;
    return result;
}

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/model_converter.s.
int64 *convert__objects(int64 *pointer_1, int64 **pointer_2) {
    uint64 value_2, value_19, value_23;
    uint32 value_3, value_10;
    int64 value_4, value_5, value_6, value_7, value_8, value_9, value_11, value_20, value_21, value_22, value_24, value_25, value_26;
    int value_12, value_15, value_17, value_18, value_27, value_28;
    int16 value_13, value_16;
    char value_14;
    int128 wide_1;
    int64 *value_1;
    char *text_1;
    char *text_2;
    int64 *pointer_3;

    pointer_1[2] = 0;
    value_1 = pointer_1;
    *(uint128 *)pointer_1 = 0u;
    value_2 = *((uint32 *)pointer_2 + 2);
    if (value_2 >= 0x50) {
        text_1 = 0;
        value_3 = *((uint32 *)pointer_2 + 2);
        value_4 = 0;
        LOW32(value_5) = 0;
        do {
            value_6 = **pointer_2;
            if (!AT(uint64, value_6, value_4)) {
                value_7 = (uint32)(value_5 + 32);
                if (value_7 + 8 > value_2 || !AT(uint64, value_6, value_7)) {
                    value_8 = (uint32)(value_5 + 24);
                    if (value_8 + 8 <= value_2) {
                        value_9 = AT(uint64, value_6, value_8);
                        if ((value_9 & 0xFFFFFFFFF0000000LL) == 0x60000000) {
                            value_10 = value_9 & 0xFFFFFFF;
                            if (value_10 < *((uint32 *)pointer_2 + 3)) {
                                value_11 = (uint32)(value_5 + 14);
                                value_12 = 0;
                                value_13 = 0;
                                if (value_11 + 2 <= value_2)
                                    value_13 = AT(uint16, value_6, value_11);
                                if (((uint32)(value_5 + 16) | 4uLL) <= value_2)
                                    value_12 = *(uint32 *)(value_6 + (uint32)(value_5 + 16));
                                switch (value_13) {
                                case 4:
                                    value_14 = -1;
                                    if (value_12 == 5632)
                                        goto LABEL_27;
                                    break;
                                case 8:
                                    if (value_12 == 2432 || value_12 == 2434) {
                                        value_14 = *(uint8 *)(value_6 + (uint32)(value_5 + 64));
                                    LABEL_27:
                                        value_15 = 0;
                                        if (((uint32)(value_5 + 8) | 4uLL) <= value_2)
                                            value_15 = *(uint32 *)(value_6 + (uint32)(value_5 + 8));
                                        if (((uint32)(value_5 + 12) | 2uLL) <= value_2)
                                            value_16 = *(uint16 *)(value_6 + (uint32)(value_5 + 12));
                                        else
                                            value_16 = 0;
                                        value_17 = 4096;
                                        value_18 = (value_16 & 0xFFF) * value_15;
                                        value_19 = value_1[2];
                                        if (!value_14)
                                            value_17 = 256;
                                        if (value_14 == -1)
                                            value_17 = 16;
                                        if ((uint64)text_1 >= value_19) {
                                            pointer_3 = value_1;
                                            text_2 = (char *)*value_1;
                                            value_21 = (text_1 - text_2) >> 4;
                                            if ((uint64)(value_21 + 1) >> 60)
                                                _ZNKSt3__16vectorIN7convert6ObjectENS_9allocatorIS2_EEE20__throw_length_errorB8n();
                                            value_22 = value_19 - (uint64)text_2;
                                            value_23 = value_22 >> 3;
                                            if (value_22 >> 3 <= (uint64)(value_21 + 1))
                                                value_23 = value_21 + 1;
                                            if ((uint64)value_22 >= 0x7FFFFFFFFFFFFFF0LL)
                                                value_23 = 0xFFFFFFFFFFFFFFFLL;
                                            if (value_23) {
                                                value_28 = value_17;
                                                value_27 = value_18;
                                                if (value_23 > 0xFFFFFFFFFFFFFFFLL)
                                                    uint8[abi:ne180100]();
                                                value_24 = cxx_new(16 * value_23);
                                                value_18 = value_27;
                                                value_17 = value_28;
                                            } else {
                                                value_24 = 0;
                                            }
                                            value_25 = 16 * value_21;
                                            value_26 = value_24 + value_25;
                                            AT(uint32, value_24, value_25) = value_5;
                                            *(uint32 *)(value_24 + value_25 + 4) = value_10;
                                            *(uint32 *)(value_24 + value_25 + 8) = value_18;
                                            *(uint32 *)(value_24 + value_25 + 12) = value_17;
                                            if (text_1 == text_2) {
                                                value_1 = pointer_3;
                                            } else {
                                                do {
                                                    wide_1 = *((uint128 *)text_1 - 1);
                                                    text_1 -= 16;
                                                    *(uint128 *)(value_26 - 16) = wide_1;
                                                    value_26 -= 16;
                                                } while (text_1 != text_2);
                                                value_1 = pointer_3;
                                                text_1 = (char *)*pointer_3;
                                            }
                                            value_20 = value_24 + value_25 + 16;
                                            *value_1 = value_26;
                                            value_1[1] = value_20;
                                            value_1[2] = value_24 + 16 * value_23;
                                            if (text_1)
                                                cxx_delete(text_1);
                                        } else {
                                            *(uint32 *)text_1 = value_5;
                                            *((uint32 *)text_1 + 1) = value_10;
                                            *((uint32 *)text_1 + 2) = value_18;
                                            *((uint32 *)text_1 + 3) = value_17;
                                            value_20 = (int64)(text_1 + 16);
                                        }
                                        value_1[1] = value_20;
                                        text_1 = (char *)value_20;
                                        value_3 = *((uint32 *)pointer_2 + 2);
                                        break;
                                    }
                                    value_14 = -1;
                                    if (value_12 == 4992)
                                        goto LABEL_27;
                                    break;
                                case 9:
                                    value_14 = -1;
                                    if (value_12 == 5633)
                                        goto LABEL_27;
                                    break;
                                }
                            }
                        }
                    }
                }
            }
            value_5 = (uint32)(value_5 + 8);
            value_2 = value_3;
            value_4 = value_5;
        } while (value_5 + 80 <= (uint64)value_3);
    }
    return value_1;
}
#endif

void convert_66aa0(void *this) {
    void *pointer_1;
    void *pointer_2;
    void *pointer_3;

    pointer_1 = (void *)*((uint64 *)this + 7);
    if (pointer_1) {
        *((uint64 *)this + 8) = pointer_1;
        cxx_delete(pointer_1);
    }
    pointer_2 = (void *)*((uint64 *)this + 4);
    if (pointer_2) {
        *((uint64 *)this + 5) = pointer_2;
        cxx_delete(pointer_2);
    }
    pointer_3 = (void *)*((uint64 *)this + 1);
    if (pointer_3) {
        *((uint64 *)this + 2) = pointer_3;
        cxx_delete(pointer_3);
    }
}

void convert_66b70(void *this) {
    int64 value_1, value_2;
    void *pointer_1;
    void *pointer_2;
    void *pointer_3;
    void *pointer_4;
    void *pointer_5;

    pointer_1 = (void *)*((uint64 *)this + 9);
    if (pointer_1) {
        *((uint64 *)this + 10) = pointer_1;
        cxx_delete(pointer_1);
    }
    value_1 = *((uint64 *)this + 6);
    if (value_1) {
        value_2 = *((uint64 *)this + 7);
        pointer_2 = (void *)*((uint64 *)this + 6);
        if (value_2 != value_1) {
            do {
                pointer_3 = *(void **)(value_2 - 24);
                if (pointer_3) {
                    *(uint64 *)(value_2 - 16) = pointer_3;
                    cxx_delete(pointer_3);
                }
                pointer_4 = *(void **)(value_2 - 48);
                if (pointer_4) {
                    *(uint64 *)(value_2 - 40) = pointer_4;
                    cxx_delete(pointer_4);
                }
                value_2 -= 48;
            } while (value_2 != value_1);
            pointer_2 = (void *)*((uint64 *)this + 6);
        }
        *((uint64 *)this + 7) = value_1;
        cxx_delete(pointer_2);
    }
    pointer_5 = (void *)*((uint64 *)this + 3);
    if (pointer_5) {
        *((uint64 *)this + 4) = pointer_5;
        cxx_delete(pointer_5);
    }
    _ZNSt3__16vectorINS_10unique_ptrIN7convert12_GLOBAL__N_14CageENS_14default_delet((void **)this);
}

extern Vec256 ymmword_DC100;

// Careful: this C does not know where the original gets ymm5 from; the ELF uses the exact code.
// clang-format off
int64  convert__Least__add(int64 arg_1, int128 *pointer_1, Vec128 *pointer_2)
{
  Vec256 _YMM13;
  __int64 _R9;
  __int64 _RSI;
  __int64 _RCX;
  Vec256 vector_1, vector_2, vector_9, vector_10;
  int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
  int128 wide_15, wide_16, wide_17, wide_18;
  int64 result, value_1, value_2;
  Vec128 vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;
  double amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
  Vec256 vector_11, vector_12;

  // Never set in the original either: leftovers of the registers.
  memset_zero(vector_1);
  wide_1 = *pointer_1;
  wide_2 = pointer_1[1];
  wide_3 = pointer_1[2];
  wide_4 = pointer_1[3];
  wide_5 = *(uint128 *)ymmword_DC100.m256_f32;
  wide_6 = *(uint128 *)&ymmword_DC100.m256_f32[4];
  result = 11;
  _RCX = &vector_11;
  vector_2 = v256_pcmpeqd(vector_1, vector_1);
  _RSI = arg_1;
  *(uint128 *)vector_12.m256_f32 = wide_3;
  *(uint128 *)&vector_12.m256_f32[4] = wide_4;
  *(uint128 *)vector_11.m256_f32 = wide_1;
  *(uint128 *)&vector_11.m256_f32[4] = wide_2;
  vector_3 = *pointer_2;
  amount_1 = pointer_2[1].m128d_f64[0];
  ++AT(uint32, arg_1, 704);
  value_1 = 0;
  do
  {
    amount_3 = *(double *)&vector_11.m256_f32[2 * value_1];
    if ( amount_3 != 0.0 )
    {
      amount_4 = *(double *)(arg_1 + (value_1 << 6) + 8 * value_1);
      _R9 = 0;
      amount_5 = sqrt(amount_4 * amount_4 + amount_3 * amount_3);
      amount_6 = amount_4 / amount_5;
      amount_7 = amount_3 / amount_5;
      *(double *)&wide_7 = amount_3 / amount_5;
      *((double *)&wide_7 + 1) = amount_3 / amount_5;
      wide_8 = wide_7 ^ block_cfef0;
      do
      {
        *(uint64 *)&wide_11 = _R9;
        *((uint64 *)&wide_11 + 1) = _R9 | *((uint64 *)&wide_5 + 1);
        *(uint64 *)&wide_12 = _R9 | 2;
        *((uint64 *)&wide_12 + 1) = _R9 | *((uint64 *)&wide_6 + 1);
        wide_9 = wide_11;
        wide_10 = wide_12;
        *(uint64 *)&wide_13 = (7 - value_1) ^ 0x8000000000000000LL;
        *((uint64 *)&wide_13 + 1) = wide_13;
        *(uint64 *)&wide_14 = wide_13;
        *((uint64 *)&wide_14 + 1) = wide_13;
        *(uint128 *)vector_9.m256i_i8 = wide_13;
        *(uint128 *)&vector_9.m256i_u64[2] = wide_14;
        *(uint64 *)&wide_15 = _R9 ^ 0x8000000000000000LL;
        *((uint64 *)&wide_15 + 1) = *((uint64 *)&wide_9 + 1) ^ 0x8000000000000000LL;
        *(uint64 *)&wide_16 = (_R9 | 2) ^ 0x8000000000000000LL;
        *((uint64 *)&wide_16 + 1) = *((uint64 *)&wide_10 + 1) ^ 0x8000000000000000LL;
        *(uint128 *)vector_10.m256i_i8 = wide_15;
        *(uint128 *)&vector_10.m256i_u64[2] = wide_16;
        _YMM13 = v256_pcmpgtq(vector_10, vector_9);
        *(uint64 *)&wide_17 = _YMM13.m256i_i64[0] ^ vector_2.m256i_i64[0];
        *((uint64 *)&wide_17 + 1) = _YMM13.m256i_i64[1] ^ vector_2.m256i_i64[1];
        *(uint64 *)&wide_18 = _YMM13.m256i_i64[2] ^ vector_2.m256i_i64[2];
        *((uint64 *)&wide_18 + 1) = _YMM13.m256i_i64[3] ^ vector_2.m256i_i64[3];
        *(uint128 *)_YMM13.m256i_i8 = wide_17;
        *(uint128 *)&_YMM13.m256i_u64[2] = wide_18;
        __asm
        {
          vmaskmovpd ymmword ptr [rsi+r9*8], ymm13, ymm3
          vmaskmovpd ymmword ptr [rcx+r9*8], ymm13, ymm14
        }
        _R9 += 4;
      }
      while ( (result & 0xFFFFFFFFFFFFFFFCLL) != _R9 );
      value_2 = 3 * value_1;
      vector_4.m128d_f64[0] = amount_7;
      vector_4.m128d_f64[1] = amount_7;
      vector_5.m128d_f64[0] = amount_6;
      vector_5.m128d_f64[1] = amount_6;
      *(uint64 *)&vector_6.m128d_f64[0] = wide_7 ^ 0x8000000000000000LL;
      *(uint64 *)&vector_6.m128d_f64[1] = wide_7 ^ 0x8000000000000000LL;
      vector_7 = *(Vec128 *)(arg_1 + 24 * value_1 + 512);
      vector_8 = v_fmadd231pd(v_mulpd(vector_4, vector_3), vector_5, vector_7);
      vector_3 = v_fmadd213pd(vector_3, vector_5, v_mulpd(vector_7, vector_6));
      *(Vec128 *)(arg_1 + 8 * value_2 + 512) = vector_8;
      vector_8.m128d_f64[0] = *(double *)(arg_1 + 24 * value_1 + 528);
      amount_2 = amount_6 * vector_8.m128d_f64[0] + amount_7 * amount_1;
      amount_1 = amount_6 * amount_1 + vector_8.m128d_f64[0] * *(double *)&wide_8;
      *(double *)(arg_1 + 8 * value_2 + 528) = amount_2;
    }
    ++value_1;
    --result;
    _RSI += 72;
    _RCX = (Vec256 *)((char *)_RCX + 8);
  }
  while ( value_1 != 8 );
  return result;
}
// clang-format on

char convert__Least__solve(void *this, double (*arg_1)[3], int64 arg_2) {
    uint64 value_1, value_4, value_8;
    int128 wide_1, wide_2, wide_3, wide_4;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    uint32 value_2;
    int64 value_3, value_6, value_7, value_9, value_10;
    int value_5;
    double amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    double amount_15, amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, amount_24, amount_25,
        amount_26, amount_27, amount_28;
    double amount_29, amount_30, amount_31, amount_32, amount_33, amount_34, amount_35, amount_36, amount_37, amount_38, amount_39,
        amount_40, amount_41, amount_42;
    double amount_43, amount_44, amount_45, amount_46, amount_47, amount_48, amount_49, amount_50, amount_51, amount_52, amount_53,
        amount_54, amount_55, amount_56;
    double amount_57, amount_58, amount_59, amount_60, amount_61, amount_62, amount_63, amount_64;
    char result;
    Vec256 vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_16,
        vector_17, vector_18;
    Vec256 vector_19, vector_20;
    Vec256 *pointer_1;
    Vec256 *pointer_2;
    uint128 *pointer_3;
    uint128 *pointer_4;
    Vec256 *pointer_5;
    uint128 *pointer_6;
    double *pointer_7;
    uint128 buffer_1[4];
    uint128 buffer_2[28];
    double buffer_3[15];

    value_1 = 0;
    memset(&vector_20, 0, sizeof(vector_20));
    memset(&vector_19, 0, sizeof(vector_19));
    memset(&vector_18, 0, sizeof(vector_18));
    memset(&vector_17, 0, sizeof(vector_17));
    memset(&vector_16, 0, sizeof(vector_16));
    memset(&vector_15, 0, sizeof(vector_15));
    memset(&vector_14, 0, sizeof(vector_14));
    memset(&vector_13, 0, sizeof(vector_13));
    memset(&vector_12, 0, sizeof(vector_12));
    memset(&vector_11, 0, sizeof(vector_11));
    memset(&vector_10, 0, sizeof(vector_10));
    memset(&vector_9, 0, sizeof(vector_9));
    memset(&vector_8, 0, sizeof(vector_8));
    memset(&vector_7, 0, sizeof(vector_7));
    memset(&vector_6, 0, sizeof(vector_6));
    memset(&vector_5, 0, sizeof(vector_5));
    do {
        *(uint64 *)&wide_1 = *((uint64 *)this + value_1);
        *(uint64 *)&wide_2 = *((uint64 *)this + value_1 + 16);
        *((uint64 *)&wide_1 + 1) = *((uint64 *)this + value_1 + 8);
        *((uint64 *)&wide_2 + 1) = *((uint64 *)this + value_1 + 24);
        buffer_1[value_1 / 0x10 + 1] = wide_2;
        buffer_1[value_1 / 0x10] = wide_1;
        *(uint64 *)&wide_1 = *((uint64 *)this + value_1 + 1);
        *(uint64 *)&wide_2 = *((uint64 *)this + value_1 + 17);
        *((uint64 *)&wide_1 + 1) = *((uint64 *)this + value_1 + 9);
        *((uint64 *)&wide_2 + 1) = *((uint64 *)this + value_1 + 25);
        buffer_2[value_1 / 0x10 + 1] = wide_2;
        buffer_2[value_1 / 0x10] = wide_1;
        *(uint64 *)&wide_1 = *((uint64 *)this + value_1 + 2);
        *(uint64 *)&wide_2 = *((uint64 *)this + value_1 + 18);
        *((uint64 *)&wide_1 + 1) = *((uint64 *)this + value_1 + 10);
        *((uint64 *)&wide_2 + 1) = *((uint64 *)this + value_1 + 26);
        buffer_2[value_1 / 0x10 + 5] = wide_2;
        buffer_2[value_1 / 0x10 + 4] = wide_1;
        *(uint64 *)&wide_1 = *((uint64 *)this + value_1 + 3);
        *(uint64 *)&wide_2 = *((uint64 *)this + value_1 + 19);
        *((uint64 *)&wide_1 + 1) = *((uint64 *)this + value_1 + 11);
        *((uint64 *)&wide_2 + 1) = *((uint64 *)this + value_1 + 27);
        buffer_2[value_1 / 0x10 + 9] = wide_2;
        buffer_2[value_1 / 0x10 + 8] = wide_1;
        *(uint64 *)&wide_1 = *((uint64 *)this + value_1 + 4);
        *(uint64 *)&wide_2 = *((uint64 *)this + value_1 + 20);
        *((uint64 *)&wide_1 + 1) = *((uint64 *)this + value_1 + 12);
        *((uint64 *)&wide_2 + 1) = *((uint64 *)this + value_1 + 28);
        buffer_2[value_1 / 0x10 + 13] = wide_2;
        buffer_2[value_1 / 0x10 + 12] = wide_1;
        *(uint64 *)&wide_1 = *((uint64 *)this + value_1 + 5);
        *(uint64 *)&wide_2 = *((uint64 *)this + value_1 + 21);
        *((uint64 *)&wide_1 + 1) = *((uint64 *)this + value_1 + 13);
        *((uint64 *)&wide_2 + 1) = *((uint64 *)this + value_1 + 29);
        buffer_2[value_1 / 0x10 + 17] = wide_2;
        buffer_2[value_1 / 0x10 + 16] = wide_1;
        *(uint64 *)&wide_1 = *((uint64 *)this + value_1 + 6);
        *(uint64 *)&wide_2 = *((uint64 *)this + value_1 + 22);
        *((uint64 *)&wide_1 + 1) = *((uint64 *)this + value_1 + 14);
        *((uint64 *)&wide_2 + 1) = *((uint64 *)this + value_1 + 30);
        buffer_2[value_1 / 0x10 + 21] = wide_2;
        buffer_2[value_1 / 0x10 + 20] = wide_1;
        *(uint64 *)&wide_1 = *((uint64 *)this + value_1 + 7);
        *(uint64 *)&wide_2 = *((uint64 *)this + value_1 + 23);
        *((uint64 *)&wide_1 + 1) = *((uint64 *)this + value_1 + 15);
        *((uint64 *)&wide_2 + 1) = *((uint64 *)this + value_1 + 31);
        buffer_2[value_1 / 0x10 + 25] = wide_2;
        buffer_2[value_1 / 0x10 + 24] = wide_1;
        value_1 += 32LL;
    } while (value_1 != 64);
    vector_1.m128d_f64[0] = 1.0;
    vector_1.m128d_f64[1] = 1.0;
    vector_2.m128d_f64[0] = -1.0;
    vector_2.m128d_f64[1] = -1.0;
    value_2 = 0;
    *(uint64 *)vector_5.m256_f32 = 0x3FF0000000000000LL;
    *(uint64 *)&vector_7.m256_f32[2] = 0x3FF0000000000000LL;
    *(uint64 *)&vector_9.m256_f32[4] = 0x3FF0000000000000LL;
    *(uint64 *)&vector_11.m256_f32[6] = 0x3FF0000000000000LL;
    *(uint64 *)vector_14.m256_f32 = 0x3FF0000000000000LL;
    *(uint64 *)&vector_16.m256_f32[2] = 0x3FF0000000000000LL;
    *(uint64 *)&vector_18.m256_f32[4] = 0x3FF0000000000000LL;
    *(uint64 *)&vector_20.m256_f32[6] = 0x3FF0000000000000LL;
    do {
        value_3 = 1;
        pointer_1 = &vector_7;
        pointer_2 = &vector_5;
        pointer_3 = buffer_2;
        pointer_4 = buffer_1;
        value_4 = 0;
        value_5 = 0;
        do {
            if (value_4 <= 6) {
                pointer_5 = pointer_1;
                pointer_6 = pointer_3;
                pointer_7 = (double *)&buffer_1[4 * value_4];
                value_6 = value_3;
                do {
                    amount_1 = pointer_7[1];
                    amount_2 = *(double *)&buffer_1[4 * value_6];
                    amount_3 = *((double *)&buffer_1[4 * value_6] + 1);
                    amount_4 = amount_2 * amount_2 + 0.0;
                    amount_5 = amount_1 * amount_1 + *pointer_7 * *pointer_7 + 0.0;
                    amount_6 = amount_1 * amount_3 + *pointer_7 * amount_2 + 0.0;
                    amount_7 = amount_3 * amount_3 + amount_4;
                    amount_8 = pointer_7[2];
                    amount_9 = *(double *)&buffer_1[4 * value_6 + 1];
                    amount_10 = amount_8 * amount_8 + amount_5;
                    amount_11 = amount_8 * amount_9 + amount_6;
                    amount_12 = amount_9 * amount_9 + amount_7;
                    amount_13 = pointer_7[3];
                    amount_14 = *((double *)&buffer_1[4 * value_6 + 1] + 1);
                    amount_15 = amount_13 * amount_13 + amount_10;
                    amount_16 = amount_13 * amount_14 + amount_11;
                    amount_17 = amount_14 * amount_14 + amount_12;
                    amount_18 = pointer_7[4];
                    amount_19 = *(double *)&buffer_1[4 * value_6 + 2];
                    amount_20 = amount_18 * amount_18 + amount_15;
                    amount_21 = amount_18 * amount_19 + amount_16;
                    amount_22 = amount_19 * amount_19 + amount_17;
                    amount_23 = pointer_7[5];
                    amount_24 = *((double *)&buffer_1[4 * value_6 + 2] + 1);
                    amount_25 = amount_23 * amount_23 + amount_20;
                    amount_26 = amount_23 * amount_24 + amount_21;
                    amount_27 = amount_24 * amount_24 + amount_22;
                    amount_28 = pointer_7[6];
                    amount_29 = *(double *)&buffer_1[4 * value_6 + 3];
                    amount_30 = amount_28 * amount_28 + amount_25;
                    amount_31 = amount_28 * amount_29 + amount_26;
                    amount_32 = amount_29 * amount_29 + amount_27;
                    amount_33 = pointer_7[7];
                    amount_34 = *((double *)&buffer_1[4 * value_6 + 3] + 1);
                    amount_35 = amount_33 * amount_33 + amount_30;
                    amount_36 = amount_34 * amount_34 + amount_32;
                    amount_37 = amount_33 * amount_34 + amount_31;
                    if (sqrt(amount_36 * amount_35) * 2.220446049250313e-16 < AS_DOUBLE(*(uint64 *)&amount_37 & 0x7FFFFFFFFFFFFFFFLL) &&
                        amount_37 != 0.0) {
                        value_7 = 0;
                        amount_38 =
                            v_blendvpd(vector_1, vector_2,
                                       v_cmpltsd((Vec128)AS_UINT64((amount_36 - amount_35) / (amount_37 + amount_37)), (Vec128)0LL))
                                .m128d_f64[0] /
                            (fabs((amount_36 - amount_35) / (amount_37 + amount_37)) +
                             sqrt((amount_36 - amount_35) / (amount_37 + amount_37) * ((amount_36 - amount_35) / (amount_37 + amount_37)) +
                                  1.0));
                        amount_39 = 1.0 / sqrt(amount_38 * amount_38 + 1.0);
                        amount_40 = amount_38 * amount_39;
                        *(uint64 *)&amount_41 = *(uint64 *)&amount_40 ^ 0x8000000000000000LL;
                        do {
                            amount_42 = *(double *)((char *)pointer_6 + value_7 * 4);
                            wide_3 = *(uint64 *)((char *)pointer_4 + value_7 * 4);
                            amount_43 = *(double *)&pointer_5->m256_f32[value_7];
                            wide_4 = *(uint64 *)&pointer_2->m256_f32[value_7];
                            *(double *)((char *)pointer_4 + value_7 * 4) = amount_39 * *(double *)&wide_3 + amount_42 * amount_41;
                            *(double *)((char *)pointer_6 + value_7 * 4) = amount_40 * *(double *)&wide_3 + amount_42 * amount_39;
                            *(double *)&pointer_2->m256_f32[value_7] = amount_39 * *(double *)&wide_4 + amount_43 * amount_41;
                            *(double *)&pointer_5->m256_f32[value_7] = amount_40 * *(double *)&wide_4 + amount_43 * amount_39;
                            value_7 += 2;
                        } while (value_7 != 16);
                        value_5 = 1;
                    }
                    ++value_6;
                    pointer_6 += 4;
                    pointer_5 += 2;
                } while (value_6 != 8);
            }
            ++value_4;
            ++value_3;
            pointer_4 += 4;
            pointer_3 += 4;
            pointer_2 += 2;
            pointer_1 += 2;
        } while (value_4 != 8);
        if (value_2 > 0x26)
            break;
        ++value_2;
    } while (value_5);
    value_8 = 0;
    vector_3 = (Vec128)0LL;
    do {
        vector_4 = (Vec128) * ((uint64 *)&buffer_1[value_8 / 2 + 3] + 1);
        vector_4.m128d_f64[0] = sqrt(vector_4.m128d_f64[0] * vector_4.m128d_f64[0] +
                                     *(double *)&buffer_1[value_8 / 2 + 3] * *(double *)&buffer_1[value_8 / 2 + 3] +
                                     *((double *)&buffer_1[value_8 / 2 + 2] + 1) * *((double *)&buffer_1[value_8 / 2 + 2] + 1) +
                                     *(double *)&buffer_1[value_8 / 2 + 2] * *(double *)&buffer_1[value_8 / 2 + 2] +
                                     *((double *)&buffer_1[value_8 / 2 + 1] + 1) * *((double *)&buffer_1[value_8 / 2 + 1] + 1) +
                                     *(double *)&buffer_1[value_8 / 2 + 1] * *(double *)&buffer_1[value_8 / 2 + 1] +
                                     *((double *)&buffer_1[value_8 / 2] + 1) * *((double *)&buffer_1[value_8 / 2] + 1) +
                                     *(double *)&buffer_1[value_8 / 2] * *(double *)&buffer_1[value_8 / 2] + 0.0);
        buffer_3[value_8 / 8] = vector_4.m128d_f64[0];
        value_8 += 8LL;
        vector_3 = v_blendvpd((Vec128)AS_UINT64(max_double(vector_4.m128d_f64[0], vector_3.m128d_f64[0])), vector_4,
                              v_cmpunordsd(vector_3, vector_3));
    } while (value_8 != 64);
    result = 1;
    value_9 = 0;
    *(uint128 *)&(*arg_1)[20] = 0u;
    *(uint128 *)&(*arg_1)[22] = 0u;
    *(uint128 *)&(*arg_1)[16] = 0u;
    *(uint128 *)&(*arg_1)[18] = 0u;
    *(uint128 *)&(*arg_1)[12] = 0u;
    *(uint128 *)&(*arg_1)[14] = 0u;
    *(uint128 *)&(*arg_1)[8] = 0u;
    *(uint128 *)&(*arg_1)[10] = 0u;
    *(uint128 *)&(*arg_1)[4] = 0u;
    *(uint128 *)&(*arg_1)[6] = 0u;
    *(uint128 *)&(*arg_1)[0] = 0u;
    *(uint128 *)&(*arg_1)[2] = 0u;
    amount_44 = vector_3.m128d_f64[0] * 1.0e-12;
    amount_61 = vector_3.m128d_f64[0] * 1.0e-12;
    do {
        amount_45 = buffer_3[value_9];
        if (amount_45 <= amount_44) {
            result = 0;
        } else {
            amount_46 = amount_45 * amount_45;
            value_10 = -3;
            amount_47 = *((double *)&buffer_1[4 * value_9 + 2] + 1);
            amount_48 = *(double *)&buffer_1[4 * value_9 + 3];
            amount_49 = *((double *)&buffer_1[4 * value_9 + 3] + 1);
            amount_50 = *(double *)&vector_5.m256_f32[16 * value_9];
            amount_51 = *(double *)&vector_5.m256_f32[16 * value_9 + 2];
            amount_52 = *(double *)&vector_5.m256_f32[16 * value_9 + 4];
            amount_53 = *(double *)&vector_5.m256_f32[16 * value_9 + 6];
            amount_54 = *(double *)&vector_6.m256_f32[16 * value_9];
            amount_55 = *(double *)&vector_6.m256_f32[16 * value_9 + 2];
            amount_56 = *(double *)&vector_6.m256_f32[16 * value_9 + 4];
            amount_57 = *(double *)&buffer_1[4 * value_9];
            amount_58 = *((double *)&buffer_1[4 * value_9] + 1);
            amount_64 = *(double *)&buffer_1[4 * value_9 + 1];
            amount_63 = *((double *)&buffer_1[4 * value_9 + 1] + 1);
            amount_62 = *(double *)&buffer_1[4 * value_9 + 2];
            amount_59 = *(double *)&vector_6.m256_f32[16 * value_9 + 6];
            do {
                amount_60 = amount_49 * *((double *)this + value_10 + 88) + amount_48 * *((double *)this + value_10 + 85) +
                            amount_47 * *((double *)this + value_10 + 82) + amount_62 * *((double *)this + value_10 + 79) +
                            amount_63 * *((double *)this + value_10 + 76) + amount_64 * *((double *)this + value_10 + 73) +
                            amount_58 * *((double *)this + value_10 + 70) + amount_57 * *((double *)this + value_10 + 67) + 0.0;
                (*arg_1)[value_10 + 3] = amount_50 * amount_60 / amount_46 + (*arg_1)[value_10 + 3];
                (*arg_1)[value_10 + 6] = amount_51 * amount_60 / amount_46 + (*arg_1)[value_10 + 6];
                (*arg_1)[value_10 + 9] = amount_52 * amount_60 / amount_46 + (*arg_1)[value_10 + 9];
                (*arg_1)[value_10 + 12] = amount_53 * amount_60 / amount_46 + (*arg_1)[value_10 + 12];
                (*arg_1)[value_10 + 15] = amount_54 * amount_60 / amount_46 + (*arg_1)[value_10 + 15];
                (*arg_1)[value_10 + 18] = amount_55 * amount_60 / amount_46 + (*arg_1)[value_10 + 18];
                (*arg_1)[value_10 + 21] = amount_56 * amount_60 / amount_46 + (*arg_1)[value_10 + 21];
                (*arg_1)[value_10 + 24] = amount_60 * amount_59 / amount_46 + (*arg_1)[value_10 + 24];
                ++value_10;
            } while (value_10);
            amount_44 = amount_61;
        }
        ++value_9;
    } while (value_9 != 8);
    return result;
}

void convert_68290(void *this) {
    void *pointer_1;
    void *pointer_2;

    pointer_1 = (void *)*((uint64 *)this + 3);
    if (pointer_1) {
        *((uint64 *)this + 4) = pointer_1;
        cxx_delete(pointer_1);
    }
    pointer_2 = *(void **)this;
    if (*(uint64 *)this) {
        *((uint64 *)this + 1) = pointer_2;
        cxx_delete(pointer_2);
    }
}

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/model_converter.s.
int64 convert__Source___Source(void **this) {
    int64 result, value_1, value_2, value_3;
    void **pointer_1;
    void **pointer_2;
    void **pointer_3;
    void *pointer_4;
    void **pointer_5;
    void **pointer_6;
    void *pointer_7;
    char *text_1;
    void *pointer_8;
    void *pointer_9;
    void **pointer_10;
    void **pointer_11;

    pointer_1 = this;
    if (((uint8)this[18] & 1) != 0)
        cxx_delete(this[20]);
    if (((uint8)this[15] & 1) != 0)
        cxx_delete(this[17]);
    pointer_2 = (void **)this[12];
    if (pointer_2) {
        pointer_3 = (void **)this[13];
        pointer_4 = this[12];
        if (pointer_3 != pointer_2) {
            do {
                if ((*(uint8 *)(pointer_3 - 5) & 1) != 0)
                    cxx_delete(*(pointer_3 - 3));
                if ((*(uint8 *)(pointer_3 - 8) & 1) != 0)
                    cxx_delete(*(pointer_3 - 6));
                pointer_3 -= 8;
            } while (pointer_3 != pointer_2);
            pointer_4 = pointer_1[12];
        }
        pointer_1[13] = pointer_2;
        cxx_delete(pointer_4);
    }
    pointer_5 = (void **)pointer_1[9];
    if (pointer_5) {
        pointer_6 = (void **)pointer_1[10];
        pointer_7 = pointer_1[9];
        if (pointer_6 != pointer_5) {
            do {
                if ((*(uint8 *)(pointer_6 - 5) & 1) != 0)
                    cxx_delete(*(pointer_6 - 3));
                if ((*(uint8 *)(pointer_6 - 8) & 1) != 0)
                    cxx_delete(*(pointer_6 - 6));
                pointer_6 -= 8;
            } while (pointer_6 != pointer_5);
            pointer_7 = pointer_1[9];
        }
        pointer_1[10] = pointer_5;
        cxx_delete(pointer_7);
    }
    result = (int64)pointer_1[6];
    if (result) {
        text_1 = (char *)pointer_1[7];
        pointer_8 = pointer_1[6];
        if (text_1 != (char *)result) {
            pointer_11 = pointer_1;
            value_3 = (int64)pointer_1[6];
            do {
                value_1 = *((uint64 *)text_1 - 3);
                pointer_10 = (void **)(text_1 - 24);
                if (value_1) {
                    value_2 = *((uint64 *)text_1 - 2);
                    pointer_9 = (void *)*((uint64 *)text_1 - 3);
                    if (value_2 != value_1) {
                        do {
                            if ((*(uint8 *)(value_2 - 24) & 1) != 0)
                                cxx_delete(*(void **)(value_2 - 8));
                            value_2 -= 24;
                        } while (value_2 != value_1);
                        pointer_9 = *pointer_10;
                    }
                    *((uint64 *)text_1 - 2) = value_1;
                    cxx_delete(pointer_9);
                    result = value_3;
                }
                text_1 -= 24;
            } while (pointer_10 != (void **)result);
            pointer_1 = pointer_11;
            pointer_8 = pointer_11[6];
        }
        pointer_1[7] = (void *)result;
        result = cxx_delete(pointer_8);
    }
    if (((uint8)pointer_1[3] & 1) != 0)
        result = cxx_delete(pointer_1[5]);
    if ((*(uint8 *)pointer_1 & 1) != 0)
        return cxx_delete(pointer_1[2]);
    return result;
}
#endif

uint64 convert__sign_of(uint64 *pointer_1) {
    uint32 value_1;
    int64 value_2, value_4, value_5, i, value_6;
    uint64 value_3, value_7;
    char *text_1;

    value_1 = *(uint8 *)pointer_1;
    if ((value_1 & 1) != 0)
        value_2 = pointer_1[1];
    else
        value_2 = value_1 >> 1;
    value_3 = 0x89CD31291D2AEFA4LL;
    value_4 = value_2 + 1;
    if (value_4) {
        if ((value_1 & 1) != 0)
            text_1 = (char *)pointer_1[2];
        else
            text_1 = (char *)pointer_1 + 1;
        for (i = 0; i != value_4; ++i) {
            value_6 = (uint8)text_1[i];
            value_5 = 0x100000001B3LL * (value_3 ^ value_6);
            value_3 = value_5;
        }
    } else {
        value_5 = 0x89CD31291D2AEFA4LL;
    }
    value_7 = pointer_1[7];
    return 0x100000001B3LL *
           (HIGH8(value_7) ^
            (0x100000001B3LL *
             ((0x100000001B3LL *
               ((0x100000001B3LL *
                 ((0x100000001B3LL *
                   (BYTE3(value_7) ^
                    (0x100000001B3LL *
                     ((0x100000001B3LL *
                       ((0x100000001B3LL *
                         ((0x100000001B3LL *
                           (HIGH8(pointer_1[6]) ^
                            (0x100000001B3LL *
                             ((0x100000001B3LL *
                               ((0x100000001B3LL *
                                 ((0x100000001B3LL *
                                   (BYTE3(pointer_1[6]) ^
                                    (0x100000001B3LL * ((0x100000001B3LL * ((0x100000001B3LL * (value_5 ^ (uint8)pointer_1[6])) ^
                                                                            (uint8)BYTE1(pointer_1[6]))) ^
                                                        (uint8)BYTE2(pointer_1[6]))))) ^
                                  (uint8)BYTE4(pointer_1[6]))) ^
                                (uint8)((uint16)WORD2(pointer_1[6]) >> 8))) ^
                              (uint8)BYTE6(pointer_1[6]))))) ^
                          (uint8)value_7)) ^
                        BYTE1(value_7))) ^
                      BYTE2(value_7))))) ^
                  BYTE4(value_7))) ^
                BYTE5(value_7))) ^
              BYTE6(value_7))));
}

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/model_converter.s.
int64 convert__print_of(int64 arg_1, uint32 arg_2) {
    int64 value_1, value_4, value_5, value_7, value_8, value_9, value_11, value_12, value_13, value_14, i, value_15, value_16, value_17;
    int64 value_20, value_21, value_22, value_25, value_26, value_27, value_28, value_29, value_30, value_31, value_32;
    uint32 value_2, value_10, value_24;
    uint64 value_3, value_6, value_18, value_19, value_23, value_33, value_34, value_35, value_36, value_38;
    bool value_37;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint64 *pointer_3;
    uint64 *pointer_4;
    char *text_1;
    uint8 *pointer_5;
    char *text_2;
    char *text_3;
    int128 wide_1; // rdx OVERLAPPED
    int64 value_39;
    int64 value_40;
    int64 value_41;
    int64 value_42;
    uint8 value_43;
    char value_44;
    int64 value_45;
    void *ptr;
    int64 value_46;
    int64 value_47;
    int fd[12];

    value_1 = BYTE1(arg_2);
    value_2 = AT(uint8, arg_1, 144);
    value_3 = 0x100000001B3LL * ((uint8)arg_2 ^ 0xCBF29CE484222325LL);
    value_4 = BYTE2(arg_2);
    value_5 = HIGH8(arg_2);
    value_6 = value_3 ^ value_1;
    pointer_1 = (uint8 *)(arg_1 + 144);
    value_7 = 0x100000001B3LL * ((0x100000001B3LL * value_6) ^ value_4);
    if ((value_2 & 1) != 0)
        value_8 = AT(uint64, arg_1, 152);
    else
        value_8 = value_2 >> 1;
    value_9 = value_5 ^ value_7;
    if (!value_8)
        pointer_1 = (uint8 *)(arg_1 + 24);
    value_10 = *pointer_1;
    if ((value_10 & 1) != 0)
        value_11 = *((uint64 *)pointer_1 + 1);
    else
        value_11 = value_10 >> 1;
    value_12 = 0xCAEE32A7D4F6A63LL * value_9;
    value_13 = value_11 + 1;
    if (value_13) {
        if ((value_10 & 1) != 0)
            pointer_2 = (uint8 *)*((uint64 *)pointer_1 + 2);
        else
            pointer_2 = pointer_1 + 1;
        for (i = 0; i != value_13; ++i) {
            value_15 = pointer_2[i];
            value_14 = 0x100000001B3LL * (value_12 ^ value_15);
            value_12 = value_14;
        }
    } else {
        value_14 = value_12;
    }
    if (value_8)
        return (value_14 == 0) + value_14;
    pointer_3 = *(uint64 **)(arg_1 + 96);
    pointer_4 = *(uint64 **)(arg_1 + 104);
    *(uint64 *)fd = arg_1;
    while (pointer_3 != pointer_4) {
        value_24 = *(uint8 *)pointer_3;
        if ((value_24 & 1) != 0) {
            value_25 = pointer_3[1] + 1LL;
            if (pointer_3[1] != -1)
                goto LABEL_26;
        } else {
            value_25 = (value_24 >> 1) + 1LL;
            if (value_24 >> 1 != -1) {
            LABEL_26:
                if ((value_24 & 1) != 0)
                    text_1 = (char *)pointer_3[2];
                else
                    text_1 = (char *)pointer_3 + 1;
                value_26 = 0;
                do {
                    value_27 = (uint8)text_1[value_26++];
                    value_17 = 0x100000001B3LL * (value_14 ^ value_27);
                    value_14 = value_17;
                } while (value_25 != value_26);
                goto LABEL_21;
            }
        }
        value_17 = value_14;
    LABEL_21:
        value_18 = pointer_3[6];
        value_19 = HIGH8(value_18);
        value_20 = BYTE5(value_18);
        value_21 = (0x100000001B3LL *
                    (BYTE3(value_18) ^
                     (0x100000001B3LL *
                      ((0x100000001B3LL * ((0x100000001B3LL * (value_17 ^ (uint8)value_18)) ^ BYTE1(value_18))) ^ BYTE2(value_18))))) ^
                   BYTE4(value_18);
        value_22 = BYTE6(value_18);
        value_23 = pointer_3[7];
        pointer_3 += 8;
        value_14 =
            0x100000001B3LL *
            (HIGH8(value_23) ^
             (0x100000001B3LL *
              ((0x100000001B3LL *
                ((0x100000001B3LL *
                  ((0x100000001B3LL *
                    (BYTE3(value_23) ^
                     (0x100000001B3LL *
                      ((0x100000001B3LL *
                        ((0x100000001B3LL *
                          ((0x100000001B3LL *
                            (value_19 ^ (0x100000001B3LL * ((0x100000001B3LL * ((0x100000001B3LL * value_21) ^ value_20)) ^ value_22)))) ^
                           (uint8)value_23)) ^
                         BYTE1(value_23))) ^
                       BYTE2(value_23))))) ^
                   BYTE4(value_23))) ^
                 BYTE5(value_23))) ^
               BYTE6(value_23))));
    }
    pointer_5 = (uint8 *)cxx_new(0x1000u);
    memset(pointer_5, 0, 0x1000u);
    value_28 = *(uint64 *)(*(uint64 *)fd + 72LL);
    value_46 = *(uint64 *)(*(uint64 *)fd + 80LL);
    if (value_28 == value_46) {
    LABEL_60:
        value_16 = (value_14 == 0) + value_14;
        goto LABEL_62;
    }
    while (1) {
        text_2 = (*(uint8 *)value_28 & 1) != 0 ? *(char **)(value_28 + 16) : (char *)(value_28 + 1);
        fd[0] = open(text_2, 0);
        uint8(&value_43);
        if ((value_43 & 1) != 0) {
            value_29 = value_45 + 1;
            if (value_45 == -1)
                goto LABEL_44;
        } else {
            value_29 = (value_43 >> 1) + 1LL;
            if (value_43 >> 1 == -1) {
            LABEL_44:
                value_32 = value_14;
                goto LABEL_45;
            }
        }
        text_3 = &value_44;
        if ((value_43 & 1) != 0)
            text_3 = (char *)ptr;
        value_30 = 0;
        do {
            value_31 = (uint8)text_3[value_30++];
            value_32 = 0x100000001B3LL * (value_14 ^ value_31);
            value_14 = value_32;
        } while (value_29 != value_30);
    LABEL_45:
        value_33 = AT(uint64, value_28, 48);
        if ((value_43 & 1) != 0)
            cxx_delete(ptr);
        if (fd[0] < 0)
            break;
        value_47 = value_28;
        value_34 = 0;
        value_14 = 0x100000001B3LL *
                   (HIGH8(value_33) ^
                    (0x100000001B3LL *
                     ((0x100000001B3LL *
                       ((0x100000001B3LL *
                         ((0x100000001B3LL *
                           (BYTE3(value_33) ^
                            (0x100000001B3LL * ((0x100000001B3LL * ((0x100000001B3LL * (value_32 ^ (uint8)value_33)) ^ BYTE1(value_33))) ^
                                                BYTE2(value_33))))) ^
                          BYTE4(value_33))) ^
                        BYTE5(value_33))) ^
                      BYTE6(value_33))));
        do {
            value_35 = 0;
            value_36 = AT(uint64, value_47, 48);
            value_37 = value_36 < 0x1000;
            value_38 = value_36 - 4096;
            if (!value_37)
                value_35 = value_38;
            wide_1 = value_35;
            *(int128 *)((char *)&wide_1 - 8) = 0x410410410410411uLL;
            value_39 =
                pread(fd[0], pointer_5, 0x1000u,
                      value_34 * ((uint64)(((wide_1 * (uint128)0x410410410410411uLL) >> 64) +
                                           ((uint64)(*((uint64 *)&wide_1 + 1) - ((wide_1 * (uint128)0x410410410410411uLL) >> 64)) >> 1)) >>
                                  5));
            if (value_39 > 0) {
                value_40 = 0;
                value_41 = value_14;
                do {
                    value_42 = pointer_5[value_40++];
                    value_14 = 0x100000001B3LL * (value_41 ^ value_42);
                    value_41 = value_14;
                } while (value_39 != value_40);
            }
            if (value_39 < 0)
                break;
            value_37 = value_34++ < 0x3F;
        } while (value_37);
        if (fd[0] >= 0)
            close(fd[0]);
        if (value_39 < 0)
            break;
        value_28 = value_47 + 64;
        if (value_47 + 64 == value_46)
            goto LABEL_60;
    }
    value_16 = 0;
LABEL_62:
    cxx_delete(pointer_5);
    return value_16;
}
#endif

void convert__File___File(void **this) {
    if (((uint8)this[3] & 1) != 0)
        cxx_delete(this[5]);
    if ((*(uint8 *)this & 1) != 0)
        cxx_delete(this[2]);
}

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/model_converter.s.
bool convert__inflate(int64 arg_1, int arg_2, int64 arg_3, uint32 arg_4) {
    int value_1, value_2, value_3;
    uint64 buffer_1[4];

    buffer_1[0] = arg_1;
    buffer_1[1] = arg_1 + arg_2;
    value_1 = stbi__do_zlib(buffer_1, arg_3, arg_4, 1);
    return (value_1 == 0 ? -1 : value_2 - value_3) == arg_4;
}
#endif

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/model_converter.s.
bool convert__inflate_raw(int64 arg_1, int arg_2, int64 arg_3, uint32 arg_4) {
    int value_1, value_2, value_3;
    uint64 buffer_1[4];

    buffer_1[0] = arg_1;
    buffer_1[1] = arg_1 + arg_2;
    value_1 = stbi__do_zlib(buffer_1, arg_3, arg_4, 0);
    return (value_1 == 0 ? -1 : value_2 - value_3) == arg_4;
}
#endif

bool convert__Tail__read(int64 *pointer_1, uint64 arg_1, char *text_1, uint64 arg_2) {
    int64 value_1, value_2, value_4, value_8, value_9;
    uint64 value_3, value_5, value_7;
    bool value_6;

    value_1 = *pointer_1;
    value_2 = pointer_1[1];
    if (*pointer_1 == value_2)
        return arg_2 == 0;
    value_9 = pointer_1[1];
    while (!arg_2) {
        arg_2 = 0;
    LABEL_4:
        value_1 += 24;
        if (value_1 == value_2)
            return arg_2 == 0;
    }
    while (1) {
        value_3 = AT(uint64, value_1, 8);
        value_4 = arg_1 - value_3;
        if (arg_1 < value_3)
            goto LABEL_13;
        value_5 = AT(uint64, value_1, 16) + value_3;
        value_6 = value_5 <= arg_1;
        value_7 = value_5 - arg_1;
        if (value_6)
            goto LABEL_13;
        if (value_7 >= arg_2)
            value_7 = arg_2;
        value_8 = pread(*(uint32 *)value_1, text_1, value_7, value_4);
        if (value_8 <= 0)
            return 0;
        text_1 += value_8;
        arg_1 += value_8;
        arg_2 -= value_8;
        if (!arg_2) {
            arg_2 = 0;
        LABEL_13:
            value_2 = value_9;
            goto LABEL_4;
        }
    }
}

int convert__Tail__close(int **this) {
    int result;
    int *pointer_1;
    int *pointer_2;

    pointer_1 = *this;
    pointer_2 = this[1];
    if (*this != pointer_2) {
        do {
            result = close(*pointer_1);
            pointer_1 += 6;
        } while (pointer_1 != pointer_2);
        pointer_1 = *this;
    }
    this[1] = pointer_1;
    this[3] = 0;
    return result;
}

void convert__Entry___Entry(void *this) {
    void *pointer_1;

    pointer_1 = (void *)*((uint64 *)this + 6);
    if (pointer_1) {
        *((uint64 *)this + 7) = pointer_1;
        cxx_delete(pointer_1);
    }
    if ((*(uint8 *)this & 1) != 0)
        cxx_delete(*((void **)this + 2));
}

void convert__Note___Note(void *this) {
    int64 value_1, value_2;
    void *pointer_1;
    void **pointer_2;
    void **pointer_3;
    void **pointer_4;
    void **pointer_5;

    pointer_5 = (void **)((char *)this + 48);
    _ZNSt3__16vectorIN7convert4MadeENS_9allocatorIS2_EEE16__destroy_vectorclB8ne1801(&pointer_5);
    value_1 = *((uint64 *)this + 3);
    if (value_1) {
        value_2 = *((uint64 *)this + 4);
        pointer_1 = (void *)*((uint64 *)this + 3);
        if (value_2 != value_1) {
            do {
                if ((*(uint8 *)(value_2 - 24) & 1) != 0)
                    cxx_delete(*(void **)(value_2 - 8));
                if ((*(uint8 *)(value_2 - 48) & 1) != 0)
                    cxx_delete(*(void **)(value_2 - 32));
                value_2 -= 48;
            } while (value_2 != value_1);
            pointer_1 = (void *)*((uint64 *)this + 3);
        }
        *((uint64 *)this + 4) = value_1;
        cxx_delete(pointer_1);
    }
    pointer_2 = *(void ***)this;
    if (*(uint64 *)this) {
        pointer_3 = (void **)*((uint64 *)this + 1);
        pointer_4 = *(void ***)this;
        if (pointer_3 != pointer_2) {
            do {
                if ((*(uint8 *)(pointer_3 - 4) & 1) != 0)
                    cxx_delete(*(pointer_3 - 2));
                pointer_3 -= 4;
            } while (pointer_3 != pointer_2);
            pointer_4 = *(void ***)this;
        }
        *((uint64 *)this + 1) = pointer_2;
        cxx_delete(pointer_4);
    }
}

void convert__Refused___Refused(void **this) {
    if (((uint8)this[3] & 1) != 0)
        cxx_delete(this[5]);
    if ((*(uint8 *)this & 1) != 0)
        cxx_delete(this[2]);
}

void convert__Made___Made(void **this) {
    if (((uint8)this[6] & 1) != 0) {
        cxx_delete(this[8]);
        if (((uint8)this[3] & 1) == 0) {
        LABEL_3:
            if ((*(uint8 *)this & 1) == 0)
                return;
        LABEL_7:
            cxx_delete(this[2]);
            return;
        }
    } else if (((uint8)this[3] & 1) == 0) {
        goto LABEL_3;
    }
    cxx_delete(this[5]);
    if ((*(uint8 *)this & 1) != 0)
        goto LABEL_7;
}

void convert__Job___Job(void **this) {
    if (((uint8)this[3] & 1) != 0)
        cxx_delete(this[5]);
    if ((*(uint8 *)this & 1) != 0)
        cxx_delete(this[2]);
}

int64 convert_91980(void *pointer_1, int64 arg_1) {
    int64 value_1, value_2, value_4;
    Vec256 vector_1, vector_2, vector_3, vector_4;
    uint64 value_3;
    Vec128 vector_5;
    int128 wide_1;
    int64 value_5, value_6, result, i, value_8, value_9, value_11;
    int value_7;
    int16 value_10;
    Vec256 vector_6;
    Vec256 buffer_1[7];
    uint64 buffer_2[18];

    *(uint32 *)arg_1 = 0;
    AT(uint32, arg_1, 4) = *((uint32 *)pointer_1 + 4);
    value_1 = *((int *)pointer_1 + 3);
    if (value_1 > 0) {
        if ((uint32)value_1 < 8) {
            value_2 = 0;
            goto LABEL_13;
        }
        if ((uint32)value_1 >= 0x20) {
            vector_1 = (Vec256)block_dc0c0;
            vector_2 = v256_pbroadcastw(*(Vec128 *)&short_6644ba);
            vector_3 = v256_pbroadcastw(*(Vec128 *)&short_6644bc);
            value_3 = 0;
            value_2 = value_1 & 0x7FFFFFE0;
            do {
                vector_4 = v256_paddw(vector_1, vector_2);
                *(Vec256 *)((char *)&vector_6 + value_3) = vector_1;
                vector_1 = v256_paddw(vector_1, vector_3);
                buffer_1[value_3 / 0x20] = (Vec256)vector_4;
                value_3 += 64LL;
            } while ((uint32)value_1 >> 5 << 6 != value_3);
            if (value_2 == (uint32)value_1)
                goto LABEL_14;
            if ((value_1 & 0x18) == 0) {
                do {
                LABEL_13:
                    *((uint16 *)vector_6.m256_f32 + value_2) = value_2;
                    ++value_2;
                } while ((uint32)value_1 != value_2);
                goto LABEL_14;
            }
        } else {
            value_2 = 0;
        }
        value_4 = value_2;
        vector_5 = v_pbroadcastw((Vec128)8u);
        value_2 = value_1 & 0x7FFFFFF8;
        wide_1 = *(uint128 *)&PUT_DOWN(v_pbroadcastw((Vec128)(uint32)value_4)) | block_cfd00;
        do {
            *(uint128 *)((char *)vector_6.m256_f32 + 2 * value_4) = wide_1;
            value_4 += 8LL;
            wide_1 = (int128)AS(long, v_paddw((Vec128)wide_1, vector_5));
        } while (value_2 != value_4);
        if (value_2 != (uint32)value_1)
            goto LABEL_13;
    }
LABEL_14:
    value_5 = 0;
    buffer_2[0] = pointer_1;
    value_6 = (2 * (uint32)__lzcnt(value_1)) ^ 0x7ELL;
    if ((uint32)value_1)
        value_5 = value_6;
    _ZNSt3__111__introsortINS_17_ClassicAlgPolicyERZN7convert12_GLOBAL__N_14nameERKN(&vector_6, (char *)&vector_6 + 2 * value_1, buffer_2,
                                                                                     value_5, 1);
    result = *((uint32 *)pointer_1 + 3);
    if ((int)result > 0) {
        value_7 = *(uint32 *)arg_1;
        for (i = 0; i != result; ++i) {
            value_8 = *((uint16 *)vector_6.m256_f32 + i);
            value_9 = value_7;
            value_10 = *((uint16 *)pointer_1 + value_8 + 10);
            if (!value_7 || *(uint16 *)(arg_1 + 2LL * value_7 + 6) != value_10) {
                *(uint32 *)arg_1 = ++value_7;
                *(uint16 *)(arg_1 + 2 * value_9 + 8) = value_10;
            }
            *((uint8 *)buffer_2 + value_8) = value_7 - 1;
        }
    }
    if (*((int *)pointer_1 + 4) > 0) {
        result = 0;
        value_11 = 0;
        do {
            ++value_11;
            *(uint8 *)(arg_1 + result + 264) = *((uint8 *)buffer_2 + *((uint8 *)pointer_1 + result + 276));
            *(uint8 *)(arg_1 + result + 265) = *((uint8 *)buffer_2 + *((uint8 *)pointer_1 + result + 277));
            *(uint8 *)(arg_1 + result + 266) = *((uint8 *)buffer_2 + *((uint8 *)pointer_1 + result + 278));
            result += 3;
        } while (value_11 < *((int *)pointer_1 + 4));
    }
    return result;
}

int64 convert_93fb0(char *text_1, int64 arg_1, int arg_2, int64 arg_3, uint8 *pointer_1) {
    uint64 value_1, value_4;
    char value_2, value_13, value_15;
    uint32 value_3, value_6;
    int64 value_5, value_9, value_10, value_12;
    int value_7, value_8, value_11, n;
    int16 value_14;
    char *text_2;
    char *text_3;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 n_7[3];
    uint8 s[43];

    s[0] = *text_1;
    if (s[0] == text_1[1]) {
        n = 1;
        value_1 = 1;
    } else {
        value_1 = 2;
        s[1] = text_1[1];
        n = 2;
    }
    value_2 = text_1[2];
    text_2 = &s[value_1];
    text_3 = (char *)memchr(s, value_2, value_1);
    if (!text_3 || text_3 == text_2) {
        *text_2 = value_2;
        value_3 = n + 1;
    } else {
        value_3 = n;
    }
    value_4 = value_3;
    value_5 = 0;
    value_6 = 0;
    value_15 = 0;
    value_14 = 0;
    do {
        value_7 = *(uint16 *)(arg_1 + 2LL * (uint8)s[value_5]) >> 15;
        *((uint8 *)&value_14 + value_5) = value_7;
        value_6 += value_7;
        ++value_5;
    } while (value_4 != value_5);
    while (1) {
        value_8 = -1;
        value_9 = 0;
        do {
            if (!*((uint8 *)&value_14 + value_9) && (int)(*(int16 *)(arg_1 + 2LL * (uint8)s[value_9]) - (value_6 + arg_2)) <= -30 &&
                (value_8 < 0 || *(uint16 *)(arg_1 + 2LL * (uint8)s[value_9]) < *(uint16 *)(arg_1 + 2LL * (uint8)s[value_8]))) {
                value_8 = value_9;
            }
            ++value_9;
        } while (value_4 != value_9);
        if (value_8 < 0)
            break;
        ++value_6;
        *((uint8 *)&value_14 + (uint32)value_8) = 1;
    }
    value_10 = 0;
    value_11 = 0;
    do {
        if (*((uint8 *)&value_14 + value_10)) {
            value_12 = value_11;
            value_13 = value_11++ + arg_2;
            AT(uint8, arg_3, value_12) = s[value_10];
        } else {
            value_13 = *(uint8 *)(arg_1 + 2LL * (uint8)s[value_10]);
        }
        n_7[value_10++] = value_13;
    } while (value_4 != value_10);
    if (pointer_1) {
        pointer_2 = memchr(s, *text_1, value_4);
        if (!pointer_2)
            pointer_2 = &s[value_4];
        *pointer_1 = n_7[pointer_2 - s];
        pointer_3 = memchr(s, text_1[1], value_4);
        if (!pointer_3)
            pointer_3 = &s[value_4];
        pointer_1[1] = n_7[pointer_3 - s];
        pointer_4 = memchr(s, text_1[2], value_4);
        if (!pointer_4)
            pointer_4 = &s[value_4];
        pointer_1[2] = n_7[pointer_4 - s];
    }
    return value_6;
}

int64 convert__Made__Made(int64 arg_1, int64 arg_2) {
    int64 result;
    uint128 *pointer_1;

    if ((*(uint8 *)arg_2 & 1) != 0) {
        _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_cto(arg_1, AT(uint64, arg_2, 16),
                                                                                         AT(uint64, arg_2, 8));
    } else {
        AT(uint64, arg_1, 16) = AT(uint64, arg_2, 16);
        *(uint128 *)arg_1 = *(uint128 *)arg_2;
    }
    if ((AT(uint8, arg_2, 24) & 1) != 0) {
        _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_cto(arg_1 + 24, AT(uint64, arg_2, 40),
                                                                                         AT(uint64, arg_2, 32));
    } else {
        AT(uint64, arg_1, 40) = AT(uint64, arg_2, 40);
        AT(uint128, arg_1, 24) = AT(uint128, arg_2, 24);
    }
    pointer_1 = (uint128 *)(arg_1 + 48);
    if ((AT(uint8, arg_2, 48) & 1) != 0) {
        result = _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_cto(pointer_1, AT(uint64, arg_2, 64),
                                                                                                  AT(uint64, arg_2, 56));
    } else {
        result = arg_2 + 48;
        AT(uint64, arg_1, 64) = AT(uint64, arg_2, 64);
        *pointer_1 = AT(uint128, arg_2, 48);
    }
    AT(uint128, arg_1, 72) = AT(uint128, arg_2, 72);
    return result;
}

void convert_98760(void *this) {
    int value_1;

    value_1 = *(uint32 *)this;
    if (value_1 >= 0)
        close(value_1);
}
