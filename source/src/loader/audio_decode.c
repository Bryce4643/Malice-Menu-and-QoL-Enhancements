// ============================================================================
//  Audio Decode
//  Plays music folders: opens songs of each format, decodes Apple Lossless,
//  and reads titles and covers.
//
//  In this file:
//    Player Threads                               2
//    Song Decoders                                6
//    Apple Lossless                               3
//    Tags And Covers                              8
// ============================================================================

#include "functions.h"

// ============================================================================
//  Player Threads
// ============================================================================

extern Vec256 ymmword_53FFC80;
extern Vec256 ymmword_53B0048;
extern Vec256 ymmword_53B0068;
extern Vec256 ymmword_53B0088;
extern Vec256 ymmword_53B00A8;
extern Vec256 ymmword_53B00C8;
extern Vec256 ymmword_53B00E8;
extern Vec256 ymmword_53B0108;
extern Vec256 ymmword_53B0128;
extern Vec256 ymmword_53B0148;
extern Vec256 ymmword_53B0168;
extern Vec256 ymmword_53B0188;
extern Vec256 ymmword_53FFC60;

// Thread that plays the MP3 files of the music folder as a radio station.
// LEOSTRIP: removed (custom radio: folder station).
void *folder_station_thread() {
    return (void *)0;
}

// Thread that plays the player and radio station folders into the game. Careful: this C does not know where the
// original gets eax, xmm4_8, xmm5_8 from; the ELF uses the exact code.
// LEOSTRIP: removed (custom radio: Leonida Player).
void *music_player_thread(vec_f4 vector_1_in, double amount_1, double amount_2, vec_f4 vector_2_in) {
    return (void *)0;
}

// ============================================================================
//  Song Decoders
// ============================================================================

// Returns a code for mp3, flac, wav or ogg by extension.
int64 get_song_file_type(const char *text) {
    int64 result;
    char *text_1;

    text_1 = strrchr(text, 46);
    result = 0;
    if (text_1 && text_1 != text) {
        if (!strcasecmp(text_1, ".mp3")) {
            return 1;
        } else if (!strcasecmp(text_1, ".flac")) {
            return 2;
        } else if (!strcasecmp(text_1, ".wav")) {
            return 3;
        } else {
            return 4 * (uint32)(strcasecmp(text_1, ".ogg") == 0);
        }
    }
    return result;
}

// Opens a song with the matching decoder and reads its title and artist.
// clang-format off
uint32 * open_song_decoder(char *filename, char *dest, uint8 *pointer_1, uint64 arg_1, uint32 *pointer_2, uint64 *pointer_3)
{
  __int64 _AX;
  __int64 _RSI;
  __int64 _R14;
  __int64 _RBX;
  uint32 song_file_type, value_1, value_4, value_6, value_8, value_11, stb_vorbis_stream_length_2, value_15, value_16, value_19, value_20, value_23, value_24, value_34;
  uint32 value_48, value_49, value_50, value_51, value_52, value_55, value_61, value_62, value_63, value_71, value_78, value_81, value_95, value_97;
  uint32 value_98, value_100;
  int64 text, value_9, stb_vorbis_open_filename_2, value_10, value_12, stb_vorbis_stream_length, value_13, value_25, value_26, value_36, value_38, malloc_thunk_4, value_44, malloc_thunk_7;
  int64 value_45, value_46, value_60, value_66, value_67, value_68, malloc_thunk_14, malloc_thunk_15, value_76, value_77, value_79, value_83, value_84, value_90;
  int64 size, off;
  bool value_2, value_17, value_75;
  uint64 pcm_frame_count, value_3, value_14, value_18, value_28, value_29, value_30, value_31, value_32, value_33, value_35, value_41, value_43, value_47;
  uint64 value_56, value_57, value_58, value_64, value_65, value_72, value_74, value_85, value_86, value_87, value_89, value_91, value_92, value_93;
  uint64 value_94, value_101, value_102, value_103, value_104, value_108;
  int value_7, value_27, value_37, value_42, value_59, drflac_decode_flac_frame, value_99;
  uint8 value_21, value_22, value_39, value_96;
  int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
  int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21;
  char malloc_thunk_3, value_40, value_70, ptr_, value_105, value_106, value_107;
  uint32 value_53, value_54;
  int16 value_73;
  int64 value_88;
  uint32 *pointer_4;
  uint32 *current_song_file_type;
  uint64 *pointer_5;
  void *pointer_6;
  void *pointer_7;
  uint64 *current_pcm_frame_count;
  uint32 *current_song_file_type_2;
  void *pointer_8;
  void ( *value_5)(int64, uint64 *, uint64);
  char *text_1;
  char *text_2;
  uint8 *pointer_9;
  char *text_3;
  char *text_4;
  char *text_5;
  void *pointer_10;
  void *pointer_11;
  void *pointer_12;
  int128 *pointer_13;
  uint32 *malloc_thunk_2;
  void *pointer_14;
  char *text_6;
  char *text_7;
  char *text_8;
  char *text_9;
  uint32 *malloc_thunk_5;
  uint32 *malloc_thunk_6;
  uint32 *malloc_thunk_8;
  void *malloc_thunk_9;
  void *malloc_thunk_10;
  void *malloc_thunk_11;
  uint32 *malloc_thunk_12;
  uint32 *pointer_15;
  char *text_10;
  uint32 *pointer_16;
  void *malloc_thunk_13;
  void *pointer_17;
  void ( *value_69)(int64, uint64);
  void *malloc_thunk_16;
  uint32 ( *value_80)(int64, int64, int64);
  void ( *value_82)(int64, uint64);
  uint128 *pointer_18;
  void *pointer_19;
  uint64 s[514];
  uint64 buffer_1[3];
  uint32 *pointer_20;
  uint64 buffer_2[2];
  void *pointer_21;
  void *pointer_22;
  void *malloc_thunk_17;
  uint64 buffer_3[3];
  uint64 *pointer_23;
  void *desta;
  uint32 *current_song_file_type_3;
  void *malloc_thunk_18;
  void *malloc_thunk_19;

  pointer_23 = pointer_3;
  pointer_20 = pointer_2;
  pointer_4 = (uint32 *)calloc(1u, 0x8048u);
  buffer_1[0] = dest;
  buffer_1[1] = pointer_1;
  buffer_1[2] = arg_1;
  *pointer_1 = 0;
  value_103 = arg_1;
  *dest = 0;
  if ( !pointer_4 )
    return 0;
  current_song_file_type = pointer_4;
  song_file_type = get_song_file_type(filename);
  *current_song_file_type = song_file_type;
  switch ( song_file_type )
  {
    case 1u:
      if ( !filename )
        goto LABEL_240;
      pointer_5 = pointer_23;
      pointer_6 = fopen(filename, "rb");
      if ( !pointer_6 )
        goto LABEL_70;
      pointer_7 = pointer_6;
      text = (int64)drmp3__on_read_stdio;
      if ( !(uint32)drmp3_init_internal(
                            (int)current_song_file_type + 432,
                            (uint32)drmp3__on_read_stdio,
                            (uint32)drmp3__on_seek_stdio,
                            (uint32)drmp3__on_tell_stdio,
                            (uint32)read_mp3_tag_callback,
                            (uint32)pointer_6,
                            (int64)buffer_1,
                            0) )
      {
        pointer_12 = pointer_7;
        goto LABEL_189;
      }
      value_1 = current_song_file_type[5841];
      current_song_file_type[1] = current_song_file_type[5840];
      current_song_file_type[8208] = value_1;
      value_2 = 1;
      pcm_frame_count = *((uint64 *)current_song_file_type + 4091);
      if ( pcm_frame_count == -1 )
      {
        pcm_frame_count = drmp3_get_pcm_frame_count((int64)(current_song_file_type + 108));
        value_2 = *((uint64 *)current_song_file_type + 4091) != -1;
      }
      current_pcm_frame_count = pointer_5;
      *((uint64 *)current_song_file_type + 4103) = pcm_frame_count;
      if ( value_2 )
      {
        current_song_file_type_2 = current_song_file_type;
        value_3 = current_song_file_type[8179] + (uint64)current_song_file_type[8180];
        if ( pcm_frame_count > value_3 )
        {
          *((uint64 *)current_song_file_type + 4103) = pcm_frame_count - value_3;
          pcm_frame_count -= value_3;
        }
      }
      else
      {
        current_song_file_type_2 = current_song_file_type;
      }
      goto LABEL_67;
    case 2u:
      buffer_3[0] = dest;
      buffer_3[1] = pointer_1;
      buffer_3[2] = value_103;
      *pointer_1 = 0;
      *dest = 0;
      if ( !filename )
        goto LABEL_240;
      pointer_10 = fopen(filename, "rb");
      if ( !pointer_10 )
      {
LABEL_70:
        __error();
        goto LABEL_240;
      }
      pointer_11 = pointer_10;
      current_song_file_type_3 = current_song_file_type;
      memset(s, 0, sizeof(s));
      wide_12 = 0u;
      if ( fread(&ptr_, 1u, 4u, pointer_11) != 4 )
        goto LABEL_239;
      while ( ptr_ == 73 && value_105 == 68 && value_106 == 51 )
      {
        if ( fread(buffer_2, 1u, 6u, pointer_11) == 6 )
        {
          value_23 = swap_bytes32(*(uint32 *)((char *)buffer_2 + 2));
          value_24 = ((value_23 >> 3) & 0xFE00000 | (value_23 >> 2) & 0x1FC000 | value_23 & 0x7F) + ((value_23 >> 1) & 0x3F80);
          value_25 = value_24 + 10;
          if ( (buffer_2[0] & 0x1000LL) == 0 )
            value_25 = value_24;
          if ( !fseek(pointer_11, value_25, 1) && fread(&ptr_, 1u, 4u, pointer_11) == 4 )
            continue;
        }
        goto LABEL_239;
      }
      if ( ptr_ != 102 )
        goto LABEL_239;
      if ( value_105 != 76 )
        goto LABEL_239;
      if ( value_106 != 97 )
        goto LABEL_239;
      if ( value_107 != 67 )
        goto LABEL_239;
      if ( fread(&value_98, 1u, 4u, pointer_11) != 4 )
        goto LABEL_239;
      value_27 = swap_bytes32(value_98);
      if ( (value_27 & 0x7FFFFFFF) != 0x22 )
        goto LABEL_239;
      value_92 = 0;
      if ( fread(&value_97, 1u, 4u, pointer_11) != 4 )
        goto LABEL_239;
      if ( fread(&value_92, 1u, 6u, pointer_11) != 6 )
        goto LABEL_239;
      if ( fread(&value_86, 1u, 8u, pointer_11) != 8 )
        goto LABEL_239;
      pointer_13 = &wide_13;
      if ( fread(&wide_13, 1u, 0x10u, pointer_11) != 16 )
        goto LABEL_239;
      value_28 = swap_bytes64(value_86);
      value_29 = swap_bytes64(value_92);
      LOW8(pointer_13) = 36;
      LOW32(desta) = swap_bytes32(value_97);
      value_30 = value_28 >> 41;
      value_31 = value_28 >> 36;
      value_89 = value_28 >> 44;
      value_88 = _bzhi_u64(value_28, (int)pointer_13);
      LOW8(value_30) = ((value_28 >> 41) & 7) + 1;
      LOW8(value_31) = ((value_28 >> 36) & 0x1F) + 1;
      wide_16 = wide_13;
      buffer_2[0] = 0;
      pointer_21 = 0;
      LOW16(wide_14) = WORD1(desta);
      WORD1(wide_14) = (uint16)desta;
      DWORD1(wide_14) = value_29 >> 40;
      DWORD2(wide_14) = (value_29 >> 16) & 0xFFFFFF;
      HIGH32(wide_14) = value_28 >> 44;
      LOW8(wide_15) = value_30;
      BYTE1(wide_15) = value_31;
      *((uint64 *)&wide_15 + 1) = value_88;
      value_101 = value_30;
      read_flac_comment_tags(buffer_3, buffer_2);
      value_87 = value_31;
      value_90 = ((((uint16)desta >> (4 - ((uint8)value_31 == 32))) - ((((uint32)desta & (8 * ((uint8)value_31 != 32) + 7)) == 0) - 1))
            * (uint32)(uint8)value_101) << 6;
      value_102 = (uint32)(value_90 + 4576);
      if ( value_27 < 0 )
      {
        value_104 = 0;
        value_70 = 1;
        value_71 = 0;
        value_108 = 42;
        goto LABEL_196;
      }
      value_93 = 0;
      value_99 = fseek(pointer_11, 0, 2);
      if ( !value_99 && (value_93 = ftell(pointer_11), fseek(pointer_11, 42, 0)) || fread(&wide_13, 1u, 4u, pointer_11) != 4 )
      {
LABEL_239:
        fclose(pointer_11);
        current_song_file_type = current_song_file_type_3;
        goto LABEL_240;
      }
      value_104 = 0;
      value_100 = 0;
      value_108 = 42;
LABEL_88:
      value_108 += 4LL;
      LOW32(value_103) = swap_bytes32(wide_13);
      off = value_103 & 0xFFFFFF;
      if ( !value_99 && (value_93 < value_108 || value_93 - value_108 < (uint32)off) )
        goto LABEL_194;
      break;
    case 3u:
      if ( (uint32)drwav_fopen(s, filename, "rb") )
        goto LABEL_240;
      pointer_8 = (void *)s[0];
      current_pcm_frame_count = pointer_23;
      current_song_file_type_2 = current_song_file_type;
      text = 0;
      *((uint128 *)current_song_file_type + 25) = 0u;
      *((uint128 *)current_song_file_type + 26) = 0u;
      *((uint128 *)current_song_file_type + 2) = 0u;
      *((uint128 *)current_song_file_type + 3) = 0u;
      *((uint128 *)current_song_file_type + 4) = 0u;
      *((uint128 *)current_song_file_type + 5) = 0u;
      *((uint128 *)current_song_file_type + 24) = 0u;
      *((uint128 *)current_song_file_type + 25) = 0u;
      *((uint128 *)current_song_file_type + 22) = 0u;
      *((uint128 *)current_song_file_type + 23) = 0u;
      *((uint128 *)current_song_file_type + 20) = 0u;
      *((uint128 *)current_song_file_type + 21) = 0u;
      *((uint128 *)current_song_file_type + 18) = 0u;
      *((uint128 *)current_song_file_type + 19) = 0u;
      *((uint128 *)current_song_file_type + 16) = 0u;
      *((uint128 *)current_song_file_type + 17) = 0u;
      *((uint128 *)current_song_file_type + 14) = 0u;
      *((uint128 *)current_song_file_type + 15) = 0u;
      *((uint128 *)current_song_file_type + 12) = 0u;
      *((uint128 *)current_song_file_type + 13) = 0u;
      *((uint128 *)current_song_file_type + 10) = 0u;
      *((uint128 *)current_song_file_type + 11) = 0u;
      *((uint128 *)current_song_file_type + 8) = 0u;
      *((uint128 *)current_song_file_type + 9) = 0u;
      *((uint128 *)current_song_file_type + 6) = 0u;
      *((uint128 *)current_song_file_type + 7) = 0u;
      *((uint64 *)current_song_file_type + 3) = drwav__on_read_stdio;
      *((uint64 *)current_song_file_type + 5) = drwav__on_seek_stdio;
      *((uint64 *)current_song_file_type + 6) = drwav__on_tell_stdio;
      *((uint64 *)current_song_file_type + 7) = pointer_8;
      *((uint64 *)current_song_file_type + 9) = malloc_thunk_wav;
      *((uint64 *)current_song_file_type + 10) = realloc_thunk_wav;
      *((uint64 *)current_song_file_type + 11) = drwav_free_thunk;
      if ( (uint32)((int64 (*)())drwav_init__internal)(current_song_file_type + 6, 0, 0, 0, 0.0) )
      {
        value_4 = *((uint16 *)current_song_file_type + 72);
        current_song_file_type[1] = value_4;
        current_song_file_type[8208] = current_song_file_type[35];
        pcm_frame_count = *((uint64 *)current_song_file_type + 19);
        *((uint64 *)current_song_file_type + 4103) = pcm_frame_count;
        if ( (uint16)(value_4 - 9) > 0xFFF7u )
          goto LABEL_67;
        value_5 = (void ( *)(int64, uint64 *, uint64))*((uint64 *)current_song_file_type + 4);
        if ( value_5 )
        {
          if ( current_song_file_type[50] )
          {
            value_6 = current_song_file_type[24];
            value_7 = 7;
            if ( !value_6 )
              value_7 = 1;
            if ( value_6 == 3 )
              value_7 = 1;
            value_8 = current_song_file_type[40] & value_7;
            if ( value_8 )
            {
              value_9 = *((uint64 *)current_song_file_type + 7);
              s[0] = 0;
              value_5(value_9, s, value_8);
            }
          }
        }
        else
        {
          value_68 = *((uint64 *)current_song_file_type + 26);
          if ( value_68 )
          {
            value_69 = (void ( *)(int64, uint64))*((uint64 *)current_song_file_type + 11);
            if ( value_69 )
              value_69(value_68, *((uint64 *)current_song_file_type + 8));
          }
        }
        if ( *((int64 ( **)(FILE *, void *))current_song_file_type + 3) == drwav__on_read_stdio
          || *((uint64 ( **)(FILE *, void *, uint64))current_song_file_type + 4) == drwav__on_write_stdio )
        {
          pointer_12 = (void *)*((uint64 *)current_song_file_type + 7);
LABEL_189:
          fclose(pointer_12);
        }
      }
      else
      {
        fclose(pointer_8);
      }
      goto LABEL_240;
    case 4u:
      text = (int64)s;
      stb_vorbis_open_filename_2 = ((int64 (*)())stb_vorbis_open_filename)(filename, s, 0);
      *((uint64 *)current_song_file_type + 2) = stb_vorbis_open_filename_2;
      if ( !stb_vorbis_open_filename_2 )
        goto LABEL_240;
      value_10 = AT(uint64, stb_vorbis_open_filename_2, 40);
      value_11 = *(uint32 *)stb_vorbis_open_filename_2;
      value_12 = AT(int, stb_vorbis_open_filename_2, 32);
      current_song_file_type[1] = 2;
      desta = pointer_1;
      off = value_10;
      current_song_file_type[8208] = value_11;
      stb_vorbis_stream_length = stb_vorbis_stream_length_in_samples(stb_vorbis_open_filename_2);
      stb_vorbis_stream_length_2 = -1;
      current_song_file_type_2 = current_song_file_type;
      value_108 = value_12;
      if ( stb_vorbis_stream_length < 0xFFFFFFFFLL )
        stb_vorbis_stream_length_2 = stb_vorbis_stream_length;
      value_102 = stb_vorbis_stream_length_2;
      *((uint64 *)current_song_file_type + 4103) = stb_vorbis_stream_length_2;
      if ( value_12 <= 0 )
        goto LABEL_66;
      value_13 = 0;
      current_song_file_type_3 = current_song_file_type;
      LOW32(value_101) = value_103 - 1;
      do
      {
        text_1 = *(char **)(off + 8 * value_13);
        if ( !strncasecmp(text_1, "TITLE=", 6u) && !*dest )
        {
          text_3 = text_1 + 6;
          value_18 = (uint32)strlen(text_3);
          if ( value_103 <= value_18 )
          {
            value_19 = value_101;
            value_20 = value_101;
            while ( 1 )
            {
              value_17 = value_20-- == 0;
              if ( value_17 )
                break;
              value_18 = value_19;
              value_19 = value_20;
              if ( text_3[value_18] >= -64 )
                goto LABEL_43;
            }
            value_18 = 0;
          }
LABEL_43:
          text = (int64)text_3;
          memcpy(dest, text_3, value_18);
          dest[value_18] = 0;
          current_song_file_type_2 = current_song_file_type_3;
          value_21 = *dest;
          if ( *dest )
          {
            text_4 = dest + 1;
            do
            {
              if ( value_21 <= 0x1Fu )
                *(text_4 - 1) = 32;
              value_21 = *text_4++;
            }
            while ( value_21 );
          }
        }
        else
        {
          text = "ARTIST=";
          if ( !strncasecmp(text_1, "ARTIST=", 7u) && !*(uint8 *)desta )
          {
            text_2 = text_1 + 7;
            pointer_9 = (uint8 *)desta;
            value_14 = (uint32)strlen(text_2);
            if ( value_103 <= value_14 )
            {
              value_15 = value_101;
              value_16 = value_101;
              while ( 1 )
              {
                value_17 = value_16-- == 0;
                if ( value_17 )
                  break;
                value_14 = value_15;
                value_15 = value_16;
                if ( text_2[value_14] >= -64 )
                  goto LABEL_49;
              }
              value_14 = 0;
            }
LABEL_49:
            text = (int64)text_2;
            memcpy(desta, text_2, value_14);
            pointer_9[value_14] = 0;
            value_22 = *pointer_9;
            current_song_file_type_2 = current_song_file_type_3;
            if ( value_22 )
            {
              text_5 = (char *)desta + 1;
              do
              {
                if ( value_22 <= 0x1Fu )
                  *(text_5 - 1) = 32;
                value_22 = *text_5++;
              }
              while ( value_22 );
            }
          }
        }
        ++value_13;
      }
      while ( value_13 != value_108 );
LABEL_66:
      current_pcm_frame_count = pointer_23;
      pcm_frame_count = value_102;
      goto LABEL_67;
    default:
      goto LABEL_240;
  }
  buffer_2[0] = BYTE3(value_103) & 0x7FLL;
  buffer_2[1] = value_108;
  pointer_21 = 0;
  switch ( BYTE3(value_103) & 0x7F )
  {
    case 1:
      LOW32(wide_14) = 0;
      if ( fseek(pointer_11, (uint32)off, 1) )
        goto LABEL_239;
      goto LABEL_154;
    case 2:
      if ( (uint32)off < 4 )
        goto LABEL_194;
      value_47 = (uint32)off;
      malloc_thunk_8 = (uint32 *)malloc_thunk((uint32)off);
      if ( !malloc_thunk_8 )
        goto LABEL_239;
      _RBX = malloc_thunk_8;
      if ( fread(malloc_thunk_8, 1u, value_47, pointer_11) != value_47 )
        goto LABEL_205;
      value_48 = *(_QWORD *)(_RBX);
      pointer_21 = _RBX;
      HIGH32(buffer_2[0]) = off;
      LOW32(wide_14) = swap_bytes32(value_48);
      *((uint64 *)&wide_14 + 1) = _RBX + 1;
      LOW32(wide_15) = off - 4;
      goto LABEL_127;
    case 3:
      if ( __ROR4__(954437177 * off, 1) > 0xE38E38Eu )
        goto LABEL_194;
      value_43 = (238609295 * (uint64)(uint32)off) >> 32;
      value_44 = (uint32)(8 * value_43);
      value_104 = value_43;
      malloc_thunk_19 = (void *)(uint32)(24 * value_43);
      malloc_thunk_7 = malloc_thunk(malloc_thunk_19);
      if ( !malloc_thunk_7 )
        goto LABEL_239;
      _RBX = (uint32 *)malloc_thunk_7;
      if ( (uint32)off < 0x12 )
        goto LABEL_118;
      value_45 = 3 * value_44;
      _R14 = 0;
      malloc_thunk_18 = (void *)value_45;
      do
      {
        if ( fread(&((char *)_R14)[(uint64)_RBX], 1u, 0x12u, pointer_11) != 18 )
          goto LABEL_205;
        *(Vec128 *)&((char *)_R14)[(uint64)_RBX] = v_pshufb(*(Vec128 *)&((char *)_R14)[(uint64)_RBX], (Vec128)block_ab5b90);
        _AX = *(uint16 *)&((char *)_R14)[(uint64)_RBX + 16];
        __asm { movbe   [rbx+r14+10h], ax }
        _R14 += 24;
      }
      while ( malloc_thunk_18 != _R14 );
LABEL_118:
      pointer_21 = _RBX;
      HIGH32(buffer_2[0]) = (uint32)malloc_thunk_19;
      LOW32(wide_14) = value_104;
      *((uint64 *)&wide_14 + 1) = _RBX;
      read_flac_comment_tags(buffer_3, buffer_2);
      free_thunk(_RBX);
      value_100 = off;
      value_104 = value_108;
      goto LABEL_176;
    case 4:
      if ( (uint32)off <= 7 )
      {
        if ( !(uint32)off )
          goto LABEL_176;
        value_46 = (uint32)off;
        if ( fread(&wide_13, 1u, (uint32)off, pointer_11) == value_46 )
          goto LABEL_176;
        goto LABEL_239;
      }
      value_57 = (uint32)off;
      malloc_thunk_12 = (uint32 *)malloc_thunk((uint32)off);
      if ( !malloc_thunk_12 )
        goto LABEL_239;
      _RBX = malloc_thunk_12;
      if ( fread(malloc_thunk_12, 1u, value_57, pointer_11) == value_57 )
      {
        value_58 = *(_QWORD *)(_RBX);
        pointer_21 = _RBX;
        HIGH32(buffer_2[0]) = off;
        LOW32(wide_14) = value_58;
        if ( value_57 - 8 >= value_58 )
        {
          *((uint64 *)&wide_14 + 1) = _RBX + 1;
          LOW32(wide_15) = *(uint32 *)((char *)_RBX + value_58 + 4);
          value_59 = wide_15;
          if ( (value_57 - 8 - value_58) >> 2 >= (uint32)wide_15 )
          {
            pointer_15 = (uint32 *)((char *)_RBX + value_58 + 8);
            *((uint64 *)&wide_15 + 1) = pointer_15;
            if ( (uint32)wide_15 )
            {
              text_10 = (char *)_RBX + value_57;
              while ( text_10 - (char *)pointer_15 >= 4 )
              {
                value_60 = *pointer_15;
                pointer_16 = pointer_15 + 1;
                if ( text_10 - (char *)pointer_16 < value_60 )
                  break;
                pointer_15 = (uint32 *)((char *)pointer_16 + value_60);
                if ( !--value_59 )
                  goto LABEL_127;
              }
            }
            else
            {
LABEL_127:
              read_flac_comment_tags(buffer_3, buffer_2);
            }
          }
        }
        free_thunk(_RBX);
        goto LABEL_176;
      }
LABEL_205:
      malloc_thunk_16 = _RBX;
      goto LABEL_238;
    case 5:
      if ( (uint32)off < 0x18C )
        goto LABEL_194;
      value_33 = (uint32)off;
      malloc_thunk_19 = (void *)malloc_thunk((uint32)off);
      if ( !malloc_thunk_19 )
        goto LABEL_239;
      if ( fread(malloc_thunk_19, 1u, value_33, pointer_11) != value_33 )
        goto LABEL_247;
      wide_2 = *((uint128 *)malloc_thunk_19 + 1);
      wide_1 = *(uint128 *)malloc_thunk_19;
      wide_4 = *((uint128 *)malloc_thunk_19 + 3);
      wide_3 = *((uint128 *)malloc_thunk_19 + 2);
      wide_6 = *((uint128 *)malloc_thunk_19 + 5);
      wide_5 = *((uint128 *)malloc_thunk_19 + 4);
      wide_8 = *((uint128 *)malloc_thunk_19 + 7);
      wide_7 = *((uint128 *)malloc_thunk_19 + 6);
      value_34 = *((uint8 *)malloc_thunk_19 + 136);
      pointer_21 = malloc_thunk_19;
      value_35 = *((uint64 *)malloc_thunk_19 + 16);
      pointer_14 = (void *)*((uint8 *)malloc_thunk_19 + 395);
      HIGH32(buffer_2[0]) = off;
      malloc_thunk_18 = pointer_14;
      wide_20 = wide_7;
      wide_21 = wide_8;
      wide_18 = wide_5;
      wide_19 = wide_6;
      wide_16 = wide_3;
      wide_17 = wide_4;
      wide_14 = wide_1;
      wide_15 = wide_2;
      value_94 = swap_bytes64(value_35);
      value_95 = value_34 >> 7;
      value_96 = (uint8)pointer_14;
      pointer_22 = 0;
      value_36 = 5LL * (uint32)(8 * (uint32)pointer_14);
      if ( !pointer_14 )
      {
        malloc_thunk_5 = (uint32 *)malloc_thunk(value_36);
        if ( malloc_thunk_5 )
          goto LABEL_156;
LABEL_247:
        malloc_thunk_16 = malloc_thunk_19;
LABEL_238:
        free_thunk(malloc_thunk_16);
        goto LABEL_239;
      }
      text_6 = (char *)malloc_thunk_19 + 396;
      text_7 = (char *)malloc_thunk_19 + value_33;
      malloc_thunk_3 = (char)malloc_thunk_18;
      text_8 = (char *)malloc_thunk_19 + 396;
      do
      {
        if ( text_7 - text_8 < 36 || (value_37 = (uint8)text_8[35], text_9 = text_8 + 36, value_38 = 3LL * (uint32)(4 * value_37), text_7 - text_9 < value_38) )
        {
          free_thunk(malloc_thunk_19);
          goto LABEL_194;
        }
        text_8 = &text_9[value_38];
        value_36 += (uint32)(16 * value_37);
        --malloc_thunk_3;
      }
      while ( malloc_thunk_3 );
      malloc_thunk_4 = malloc_thunk(value_36);
      if ( !malloc_thunk_4 )
        goto LABEL_247;
      malloc_thunk_5 = (uint32 *)malloc_thunk_4;
      value_39 = 0;
      malloc_thunk_6 = malloc_thunk_5;
      do
      {
        wide_10 = *((uint128 *)text_6 + 1);
        wide_9 = *(uint128 *)text_6;
        malloc_thunk_6[8] = *((uint32 *)text_6 + 8);
        value_40 = text_6[35];
        text_6 += 36;
        *(uint128 *)malloc_thunk_6 = wide_9;
        *((uint128 *)malloc_thunk_6 + 1) = wide_10;
        malloc_thunk_6 += 10;
        if ( value_40 )
        {
          do
          {
            value_41 = *(uint64 *)text_6;
            value_42 = *((uint32 *)text_6 + 2);
            text_6 += 12;
            *(uint64 *)malloc_thunk_6 = value_41;
            malloc_thunk_6[2] = value_42;
            *(uint64 *)malloc_thunk_6 = swap_bytes64(value_41);
            malloc_thunk_6 += 4;
            --value_40;
          }
          while ( value_40 );
          malloc_thunk_18 = (void *)value_96;
        }
        ++value_39;
      }
      while ( value_39 < (uint8)malloc_thunk_18 );
LABEL_156:
      pointer_22 = malloc_thunk_5;
      read_flac_comment_tags(buffer_3, buffer_2);
      free_thunk(malloc_thunk_19);
      free_thunk(malloc_thunk_5);
LABEL_176:
      value_108 += (uint32)off;
      if ( (value_103 & 0x80000000) == 0LL )
      {
        if ( fread(&wide_13, 1u, 4u, pointer_11) != 4 )
          goto LABEL_239;
        goto LABEL_88;
      }
      value_70 = 1;
      value_71 = value_100 / 0x12;
      goto LABEL_195;
    case 6:
      if ( (uint32)off < 0x20 )
        goto LABEL_194;
      if ( fread(&wide_14, 1u, 4u, pointer_11) != 4 )
        goto LABEL_239;
      LOW32(wide_14) = swap_bytes32(wide_14);
      if ( fread((char *)&wide_14 + 4, 1u, 4u, pointer_11) != 4 )
        goto LABEL_239;
      value_49 = DWORD1(wide_14);
      DWORD1(wide_14) = swap_bytes32(DWORD1(wide_14));
      value_50 = swap_bytes32(value_49);
      value_51 = off - 8 - value_50;
      if ( (int)off - 8 < value_50 )
        goto LABEL_194;
      malloc_thunk_18 = (void *)malloc_thunk(value_50 + 1);
      if ( !malloc_thunk_18 )
        goto LABEL_239;
      if ( fread(malloc_thunk_18, 1u, value_50, pointer_11) != value_50 )
        goto LABEL_243;
      malloc_thunk_9 = malloc_thunk_18;
      LOW32(malloc_thunk_19) = -33;
      *((uint8 *)malloc_thunk_18 + value_50) = 0;
      *((uint64 *)&wide_14 + 1) = malloc_thunk_9;
      if ( value_51 < 4 )
        goto LABEL_244;
      if ( fread(&wide_15, 1u, 4u, pointer_11) != 4 )
      {
LABEL_243:
        LOW32(malloc_thunk_19) = -1;
LABEL_244:
        free_thunk(malloc_thunk_18);
        goto LABEL_245;
      }
      value_52 = wide_15;
      value_53 = value_51 - 4;
      LOW32(wide_15) = swap_bytes32(wide_15);
      value_54 = swap_bytes32(value_52);
      value_17 = value_53 < value_54;
      value_55 = value_53 - value_54;
      if ( value_17 )
        goto LABEL_244;
      malloc_thunk_10 = (void *)malloc_thunk(value_54 + 1);
      LOW32(malloc_thunk_19) = -1;
      malloc_thunk_17 = malloc_thunk_10;
      if ( !malloc_thunk_10 )
        goto LABEL_244;
      value_56 = fread(malloc_thunk_17, 1u, value_54, pointer_11);
      LOW32(malloc_thunk_19) = -1;
      if ( value_56 != value_54 )
        goto LABEL_171;
      malloc_thunk_11 = malloc_thunk_17;
      *((uint8 *)malloc_thunk_17 + value_54) = 0;
      *((uint64 *)&wide_15 + 1) = malloc_thunk_11;
      if ( value_55 < 4 )
      {
LABEL_141:
        size = 0;
        LOW32(malloc_thunk_19) = -33;
LABEL_172:
        pointer_17 = 0;
        goto LABEL_173;
      }
      if ( fread(&wide_16, 1u, 4u, pointer_11) != 4 )
        goto LABEL_171;
      value_61 = value_55 & 0xFFFFFFFC;
      LOW32(wide_16) = swap_bytes32(wide_16);
      if ( (value_55 & 0xFFFFFFFC) == 4 )
        goto LABEL_141;
      if ( fread((char *)&wide_16 + 4, 1u, 4u, pointer_11) != 4 )
        goto LABEL_171;
      DWORD1(wide_16) = swap_bytes32(DWORD1(wide_16));
      if ( value_61 == 8 )
        goto LABEL_141;
      if ( fread((char *)&wide_16 + 8, 1u, 4u, pointer_11) != 4 )
        goto LABEL_171;
      DWORD2(wide_16) = swap_bytes32(DWORD2(wide_16));
      if ( value_61 == 12 )
        goto LABEL_141;
      if ( fread((char *)&wide_16 + 12, 1u, 4u, pointer_11) != 4 )
        goto LABEL_171;
      HIGH32(wide_16) = swap_bytes32(HIGH32(wide_16));
      if ( value_61 == 16 )
        goto LABEL_141;
      if ( fread(&wide_17, 1u, 4u, pointer_11) != 4 )
        goto LABEL_171;
      value_62 = wide_17;
      value_63 = value_55 - 20;
      LOW32(wide_17) = swap_bytes32(wide_17);
      LOW32(size) = swap_bytes32(value_62);
      if ( value_63 < (uint32)size )
        goto LABEL_141;
      value_64 = value_108 + (uint32)off - value_63;
      value_65 = (uint32)size;
      value_91 = value_64;
      *((uint64 *)&wide_17 + 1) = value_64;
      malloc_thunk_13 = (void *)malloc_thunk((uint32)size);
      pointer_17 = malloc_thunk_13;
      if ( malloc_thunk_13 )
      {
        if ( fread(malloc_thunk_13, 1u, value_65, pointer_11) != value_65 )
        {
          size = 0;
          goto LABEL_173;
        }
        *(uint64 *)&wide_18 = pointer_17;
        goto LABEL_181;
      }
      LOW32(value_66) = fseek(pointer_11, (int)size, 1);
      if ( (uint32)value_66 )
      {
LABEL_171:
        size = 0;
        goto LABEL_172;
      }
      *(uint64 *)&wide_18 = 0;
      if ( value_91 )
      {
LABEL_181:
        read_flac_comment_tags(buffer_3, buffer_2);
        LOW8(value_67) = 1;
        LOW32(malloc_thunk_19) = 0;
        size = value_67;
        goto LABEL_173;
      }
      LOW8(value_66) = 1;
      LOW32(malloc_thunk_19) = 0;
      pointer_17 = 0;
      size = value_66;
LABEL_173:
      free_thunk(malloc_thunk_18);
      free_thunk(malloc_thunk_17);
      if ( pointer_17 )
        free_thunk(pointer_17);
      if ( (uint8)size )
        goto LABEL_176;
LABEL_245:
      if ( (uint32)malloc_thunk_19 != -33 )
        goto LABEL_239;
LABEL_194:
      value_71 = 0;
      value_70 = 0;
      value_104 = 0;
      value_108 = 42;
LABEL_195:
      value_102 = (uint32)value_102 + 24 * value_71;
LABEL_196:
      malloc_thunk_14 = malloc_thunk((uint32)value_102);
      if ( !malloc_thunk_14 )
        goto LABEL_239;
      malloc_thunk_15 = malloc_thunk_14;
      memset((void *)(malloc_thunk_14 + 64), 0, 0x1160u);
      wide_11 = wide_12;
      text = (int64)s;
      AT(uint64, malloc_thunk_15, 320) = drflac__on_read_stdio;
      AT(uint64, malloc_thunk_15, 328) = drflac__on_seek_stdio;
      AT(uint64, malloc_thunk_15, 336) = drflac__on_tell_stdio;
      AT(uint64, malloc_thunk_15, 344) = pointer_11;
      AT(uint128, malloc_thunk_15, 352) = wide_11;
      AT(uint64, malloc_thunk_15, 368) = 0x4000000200LL;
      memcpy((void *)(malloc_thunk_15 + 376), s, 0x1010u);
      value_72 = value_108;
      AT(uint128, malloc_thunk_15, 4488) = 0u;
      *(uint64 *)malloc_thunk_15 = read_flac_comment_tags;
      AT(uint64, malloc_thunk_15, 8) = buffer_3;
      value_73 = (int16)desta;
      AT(uint16, malloc_thunk_15, 54) = (uint16)desta;
      AT(uint16, malloc_thunk_15, 288) = value_73;
      AT(uint32, malloc_thunk_15, 48) = value_89;
      AT(uint8, malloc_thunk_15, 52) = value_101;
      AT(uint8, malloc_thunk_15, 53) = value_87;
      AT(uint64, malloc_thunk_15, 56) = value_88;
      AT(uint64, malloc_thunk_15, 16) = 0;
      AT(uint64, malloc_thunk_15, 24) = malloc_thunk_flac;
      AT(uint64, malloc_thunk_15, 32) = realloc_thunk_flac;
      AT(uint64, malloc_thunk_15, 40) = free_thunk_flac;
      value_74 = (malloc_thunk_15 + 4567) & 0xFFFFFFFFFFFFFFC0LL;
      value_75 = value_104 == 0;
      AT(uint64, malloc_thunk_15, 272) = value_74;
      AT(uint64, malloc_thunk_15, 240) = value_72;
      if ( !value_75 )
      {
        value_76 = (uint32)value_90;
        text = (int)value_104;
        AT(uint32, malloc_thunk_15, 68) = value_71;
        AT(uint64, malloc_thunk_15, 296) = value_76 + value_74;
        if ( fseek(pointer_11, text, 0) )
        {
          AT(uint64, malloc_thunk_15, 296) = 0;
          AT(uint32, malloc_thunk_15, 68) = 0;
        }
        else
        {
          if ( value_71 )
          {
            _RSI = AT(uint64, malloc_thunk_15, 296);
            _R14 = 0;
            value_77 = 24LL * value_71;
            while ( (*(int64 ( **)(uint64, int64, int64))(malloc_thunk_15 + 320))(AT(uint64, malloc_thunk_15, 344), _R14 + _RSI, 18) == 18 )
            {
              _RSI = AT(uint64, malloc_thunk_15, 296);
              AT(Vec128, _RSI, _R14) = v_pshufb(AT(Vec128, _RSI, _R14), (Vec128)block_ab5b90);
              _AX = *(uint16 *)(_RSI + _R14 + 16);
              __asm { movbe   [rsi+r14+10h], ax }
              _R14 += 24;
              if ( value_77 == _R14 )
                goto LABEL_208;
            }
            AT(uint64, malloc_thunk_15, 296) = 0;
            AT(uint32, malloc_thunk_15, 68) = 0;
          }
LABEL_208:
          text = AT(uint32, malloc_thunk_15, 240);
          if ( !(*(uint32 ( **)(uint64, int64, uint64))(malloc_thunk_15 + 328))(AT(uint64, malloc_thunk_15, 344), text, 0) )
            goto LABEL_235;
        }
      }
      if ( !value_70 )
      {
        value_79 = AT(uint64, malloc_thunk_15, 344);
        value_80 = *(uint32 ( **)(int64, int64, int64))(malloc_thunk_15 + 328);
        if ( value_108 >> 31 )
        {
          if ( !value_80(value_79, 0x7FFFFFFF, 0) )
          {
LABEL_235:
            pointer_19 = *(void **)(malloc_thunk_15 + 280);
            if ( pointer_19 )
              free_thunk(pointer_19);
            malloc_thunk_16 = (void *)malloc_thunk_15;
            goto LABEL_238;
          }
          value_108 -= 0x7FFFFFFFLL;
          while ( 1 )
          {
            value_80 = *(uint32 ( **)(int64, int64, int64))(malloc_thunk_15 + 328);
            value_79 = AT(uint64, malloc_thunk_15, 344);
            if ( (value_108 & 0xFFFFFFFF80000000LL) == 0 )
              break;
            value_81 = value_80(value_79, 0x7FFFFFFF, 1);
            value_108 -= 0x7FFFFFFFLL;
            if ( !value_81 )
              goto LABEL_235;
          }
          value_85 = value_108;
          value_84 = 1;
        }
        else
        {
          value_84 = 0;
          value_85 = value_108;
        }
        if ( value_80(value_79, value_85, value_84) )
        {
          pointer_18 = (uint128 *)(malloc_thunk_15 + 104);
          AT(uint64, malloc_thunk_15, 368) = 0x4000000200LL;
          AT(uint64, malloc_thunk_15, 4472) = 0;
          AT(uint64, malloc_thunk_15, 4488) = 0;
          AT(uint32, malloc_thunk_15, 4496) = 0;
          AT(uint128, malloc_thunk_15, 352) = 0u;
          while ( 1 )
          {
            text = AT(uint8, malloc_thunk_15, 53);
            if ( !(uint32)drflac__read_next_flac_frame_header(malloc_thunk_15 + 320, text, malloc_thunk_15 + 72) )
              break;
            drflac_decode_flac_frame = drflac__decode_flac_frame(malloc_thunk_15);
            if ( !drflac_decode_flac_frame )
              goto LABEL_210;
            AT(uint128, malloc_thunk_15, 200) = 0u;
            AT(uint128, malloc_thunk_15, 216) = 0u;
            AT(uint128, malloc_thunk_15, 168) = 0u;
            AT(uint128, malloc_thunk_15, 184) = 0u;
            AT(uint128, malloc_thunk_15, 136) = 0u;
            AT(uint128, malloc_thunk_15, 152) = 0u;
            *pointer_18 = 0u;
            AT(uint128, malloc_thunk_15, 120) = 0u;
            if ( drflac_decode_flac_frame != -100 )
              goto LABEL_235;
          }
          AT(uint128, malloc_thunk_15, 200) = 0u;
          AT(uint128, malloc_thunk_15, 216) = 0u;
          AT(uint128, malloc_thunk_15, 168) = 0u;
          AT(uint128, malloc_thunk_15, 184) = 0u;
          AT(uint128, malloc_thunk_15, 136) = 0u;
          AT(uint128, malloc_thunk_15, 152) = 0u;
          *pointer_18 = 0u;
          AT(uint128, malloc_thunk_15, 120) = 0u;
        }
        goto LABEL_235;
      }
LABEL_210:
      value_78 = AT(uint32, malloc_thunk_15, 48);
      if ( value_78 - 384001 < 0xFFFA433F || !AT(uint8, malloc_thunk_15, 52) )
      {
        if ( *(int64 ( **)(FILE *, void *))(malloc_thunk_15 + 320) == drflac__on_read_stdio )
          fclose(*(void **)(malloc_thunk_15 + 344));
        value_82 = *(void ( **)(int64, uint64))(malloc_thunk_15 + 40);
        value_83 = AT(uint64, malloc_thunk_15, 280);
        if ( !value_83 )
          goto LABEL_224;
        current_song_file_type = current_song_file_type_3;
        if ( value_82 )
        {
          value_82(value_83, AT(uint64, malloc_thunk_15, 16));
          value_82 = *(void ( **)(int64, uint64))(malloc_thunk_15 + 40);
LABEL_224:
          current_song_file_type = current_song_file_type_3;
          if ( value_82 )
            value_82(malloc_thunk_15, AT(uint64, malloc_thunk_15, 16));
        }
LABEL_240:
        free_thunk(current_song_file_type);
        return 0;
      }
      current_song_file_type_2 = current_song_file_type_3;
      current_song_file_type_3[8208] = value_78;
      *((uint64 *)current_song_file_type_2 + 1) = malloc_thunk_15;
      pcm_frame_count = AT(uint64, malloc_thunk_15, 56);
      current_pcm_frame_count = pointer_23;
      current_song_file_type_2[1] = 2;
      *((uint64 *)current_song_file_type_2 + 4103) = pcm_frame_count;
LABEL_67:
      value_26 = current_song_file_type_2[8208];
      if ( (uint32)(value_26 - 384001) <= 0xFFFA433E )
      {
        close_song_decoder((int *)current_song_file_type_2, text, value_26);
        return 0;
      }
      *pointer_20 = value_26;
      *current_pcm_frame_count = pcm_frame_count;
      return current_song_file_type_2;
    default:
      if ( (BYTE3(value_103) & 0x7F) == 0x7F )
        goto LABEL_194;
      value_32 = (uint32)off;
      malloc_thunk_2 = (uint32 *)malloc_thunk((uint32)off);
      if ( !malloc_thunk_2 )
      {
        if ( !fseek(pointer_11, value_32, 1) )
        {
          pointer_21 = 0;
          HIGH32(buffer_2[0]) = off;
LABEL_154:
          read_flac_comment_tags(buffer_3, buffer_2);
          goto LABEL_176;
        }
        goto LABEL_239;
      }
      _RBX = malloc_thunk_2;
      if ( fread(malloc_thunk_2, 1u, value_32, pointer_11) != value_32 )
        goto LABEL_205;
      pointer_21 = _RBX;
      HIGH32(buffer_2[0]) = off;
      goto LABEL_127;
  }
}
// clang-format on

// Closes and frees a song decoder of any format.
void close_song_decoder(int *ptr_, int64 arg_1, int64 arg_2) {
    int value_1, value_10, value_11;
    int64 value_2, value_4, value_5, value_6, value_13, value_14;
    uint32 value_12;
    void *pointer_1;
    void (*value_3)(int64, uint64, int64);
    void (*value_7)(int64, uint64, int64);
    void (*value_8)(int64, uint64, int64);
    void (*value_9)(uint64, uint64 *, uint64);
    void (*value_15)(int64, uint64, int64);
    uint64 buffer_1[3];

    value_1 = *ptr_;
    if (*ptr_ == 3) {
        value_9 = (void (*)(uint64, uint64 *, uint64)) * ((uint64 *)ptr_ + 4);
        if (value_9) {
            if (ptr_[50]) {
                value_10 = ptr_[24];
                value_11 = 7;
                if (!value_10)
                    value_11 = 1;
                if (value_10 == 3)
                    value_11 = 1;
                value_12 = ptr_[40] & value_11;
                if (value_12) {
                    buffer_1[0] = 0;
                    value_9(*((uint64 *)ptr_ + 7), buffer_1, value_12);
                }
            }
        } else {
            value_14 = *((uint64 *)ptr_ + 26);
            if (value_14) {
                value_15 = (void (*)(int64, uint64, int64)) * ((uint64 *)ptr_ + 11);
                if (value_15)
                    value_15(value_14, *((uint64 *)ptr_ + 8), arg_2);
            }
        }
        if (*((int64(**)(FILE *, void *))ptr_ + 3) == drwav__on_read_stdio ||
            *((int64(**)(FILE *, void *))ptr_ + 4) == drwav__on_write_stdio) {
            fclose(*((void **)ptr_ + 7));
        }
    } else if (value_1 == 2) {
        value_5 = *((uint64 *)ptr_ + 1);
        if (value_5) {
            if (*(int64(**)(FILE *, void *))(value_5 + 320) == drflac__on_read_stdio)
                fclose(*(void **)(value_5 + 344));
            value_6 = AT(uint64, value_5, 280);
            if (value_6) {
                value_7 = *(void (**)(int64, uint64, int64))(value_5 + 40);
                if (value_7)
                    value_7(value_6, AT(uint64, value_5, 16), arg_2);
            }
            value_8 = *(void (**)(int64, uint64, int64))(value_5 + 40);
            if (value_8)
                value_8(value_5, AT(uint64, value_5, 16), arg_2);
        }
    } else {
        if (value_1 == 1) {
            if (*((int64(**)(FILE *, void *))ptr_ + 2921) == drmp3__on_read_stdio) {
                pointer_1 = (void *)*((uint64 *)ptr_ + 2924);
                if (pointer_1) {
                    fclose(pointer_1);
                    *((uint64 *)ptr_ + 2924) = 0;
                }
            }
            value_2 = *((uint64 *)ptr_ + 4096);
            if (value_2) {
                value_3 = (void (*)(int64, uint64, int64)) * ((uint64 *)ptr_ + 2929);
                if (value_3)
                    value_3(value_2, *((uint64 *)ptr_ + 2926), arg_2);
            }
            value_4 = *((uint64 *)ptr_ + 4101);
            goto LABEL_11;
        }
        value_13 = *((uint64 *)ptr_ + 2);
        if (value_13) {
            vorbis_deinit(*((uint64 *)ptr_ + 2), arg_1, arg_2);
            if (!AT(uint64, value_13, 152)) {
                value_4 = value_13;
            LABEL_11:
                free_thunk(value_4);
            }
        }
    }
    free_thunk(ptr_);
}

// Decodes the next 16 bit samples from any supported format.
int64 read_song_samples(int *pointer_1, int64 arg_1, int arg_2) {
    int value_1, value_8, value_11, drflac_decode_flac_frame, value_30, value_74, value_75, value_90, value_104, value_105, value_112,
        value_113, pcm_frames_raw, pcm_frames_s16;
    int value_122, value_131, value_141, value_150;
    int64 value_2, value_3, value_9, value_10, value_16, value_17, value_21, value_22, value_23, value_24, value_26, value_27, value_28,
        value_29;
    int64 value_31, value_32, value_33, value_34, value_36, value_39, value_41, value_44, value_47, value_50, value_53, value_58, value_60,
        value_62;
    int64 value_63, value_65, value_66, value_67, value_68, value_70, value_71, value_72, value_73, value_78, value_81, value_83, value_85,
        value_86;
    int64 value_87, value_88, value_93, value_96, value_98, value_99, value_101, value_102, value_103, value_106, value_108, value_109,
        value_111, value_114;
    int64 value_116, value_117, value_118, value_119, value_123, value_125, value_126, value_128, value_130, value_132, result, value_136,
        value_148, value_149;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23, wide_24, wide_25, wide_26, wide_27, wide_28;
    int128 wide_29, wide_30, wide_31, wide_32, wide_33, wide_34, wide_35, wide_36, wide_37, wide_38, wide_39, wide_40, wide_41, wide_42;
    int128 wide_43, wide_44, wide_45, wide_46, wide_47, wide_48, wide_49;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_13, vector_14, vector_16,
        vector_18, vector_27;
    Vec128 vector_28, vector_68, vector_77, vector_78, vector_80, vector_83, vector_90, vector_123, vector_124, vector_129, vector_130,
        vector_132, vector_136, vector_143;
    Vec128 vector_163, vector_164, vector_174, vector_175, vector_177, vector_181, vector_188, vector_209, vector_210;
    uint64 value_4, value_5, value_7, value_14, value_15, value_18, value_25, value_37, value_42, value_43, value_46, value_48, value_49,
        value_51;
    uint64 value_54, value_56, value_57, value_59, value_61, value_64, value_69, value_76, value_77, value_80, value_82, value_91, value_92,
        value_95;
    uint64 value_97, value_100, value_107, value_110, value_115, value_121, value_124, value_127, value_129, value_144, value_151;
    int64 value_6;
    char value_12, value_13, value_45, value_79, value_94;
    uint32 value_19, value_35, value_40;
    int32 value_20, value_38, value_84, value_137, value_138, value_139, value_140, value_142, value_143;
    Vec256 vector_10, vector_11, vector_12, vector_15, vector_17, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24,
        vector_25, vector_26, vector_29;
    Vec256 vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39, vector_40,
        vector_41, vector_42, vector_43;
    Vec256 vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53, vector_54,
        vector_55, vector_56, vector_57;
    Vec256 vector_58, vector_59, vector_60, vector_61, vector_62, vector_63, vector_64, vector_65, vector_66, vector_67, vector_69,
        vector_70, vector_71, vector_72;
    Vec256 vector_73, vector_74, vector_75, vector_76, vector_79, vector_81, vector_82, vector_84, vector_85, vector_86, vector_87,
        vector_88, vector_89, vector_91;
    Vec256 vector_92, vector_93, vector_94, vector_95, vector_96, vector_97, vector_98, vector_99, vector_100, vector_101, vector_102,
        vector_103, vector_104, vector_105;
    Vec256 vector_106, vector_107, vector_108, vector_109, vector_110, vector_111, vector_112, vector_113, vector_114, vector_115,
        vector_116, vector_117, vector_118, vector_119;
    Vec256 vector_120, vector_121, vector_122, vector_125, vector_126, vector_127, vector_128, vector_131, vector_133, vector_134,
        vector_135, vector_137, vector_138, vector_139;
    Vec256 vector_140, vector_141, vector_142, vector_144, vector_145, vector_146, vector_147, vector_148, vector_149, vector_150,
        vector_151, vector_152, vector_153, vector_154;
    Vec256 vector_155, vector_156, vector_157, vector_158, vector_159, vector_160, vector_161, vector_162, vector_165, vector_166,
        vector_167, vector_168, vector_169, vector_170;
    Vec256 vector_171, vector_172, vector_173, vector_176, vector_178, vector_179, vector_180, vector_182, vector_183, vector_184,
        vector_185, vector_186, vector_187, vector_189;
    Vec256 vector_190, vector_191, vector_192, vector_193, vector_194, vector_195, vector_196, vector_197, vector_198, vector_199,
        vector_200, vector_201, vector_202, vector_203;
    Vec256 vector_204, vector_205, vector_206, vector_207, vector_208, vector_211, vector_212, vector_213, vector_214, vector_215,
        vector_216, vector_217, vector_218, vector_219;
    Vec256 vector_220, vector_221, vector_222, vector_223, vector_224, vector_225, vector_226, vector_227, vector_228, vector_229,
        vector_230, vector_231, vector_232, vector_233;
    Vec256 vector_234, vector_235, vector_236, vector_237, vector_238, vector_239, vector_240, vector_241, vector_242, vector_243,
        vector_244;
    uint8 value_52, value_55, value_135, value_145, value_146;
    bool value_89, value_134;
    int16 value_120, value_133;
    Vec256 vector_245, vector_246, vector_247, vector_248, vector_249, vector_250, vector_251, vector_252, vector_253, vector_254,
        vector_255, vector_256, vector_257, vector_258;
    Vec256 vector_259, vector_260, vector_261, vector_262, vector_263, vector_264, vector_265, vector_266, vector_267;
    int64 value_147;
    int *pointer_2;
    Vec256 *pointer_3;
    uint16 *pointer_4;
    Vec256 *pointer_5;
    Vec256 *pointer_6;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    uint16 *pointer_7;
    int *pointer_8;
    uint16 *pointer_9;
    Vec256 buffer_1[129];

    value_1 = *pointer_1;
    pointer_2 = pointer_1;
    if (*pointer_1 == 4) {
        LOW32(value_3) = stb_vorbis_get_samples_short_interleaved(*((uint64 *)pointer_1 + 2), 2, arg_1, 2 * arg_2);
        goto LABEL_187;
    }
    if (value_1 == 2) {
        value_2 = *((uint64 *)pointer_1 + 1);
        *(uint64 *)&wide_1 = 0x400000000LL;
        *((uint64 *)&wide_1 + 1) = 0x400000000LL;
        *(uint64 *)&wide_2 = 0x400000000LL;
        *((uint64 *)&wide_2 + 1) = 0x400000000LL;
        *(uint64 *)&wide_3 = 0x500000001LL;
        *((uint64 *)&wide_3 + 1) = 0x500000001LL;
        *(uint64 *)&wide_4 = 0x500000001LL;
        *((uint64 *)&wide_4 + 1) = 0x500000001LL;
        *(uint64 *)&wide_5 = 0x600000002LL;
        *((uint64 *)&wide_5 + 1) = 0x600000002LL;
        *(uint64 *)&wide_6 = 0x600000002LL;
        *((uint64 *)&wide_6 + 1) = 0x600000002LL;
        *(uint64 *)&wide_7 = 0x700000003LL;
        *((uint64 *)&wide_7 + 1) = 0x700000003LL;
        *(uint64 *)&wide_8 = 0x700000003LL;
        *((uint64 *)&wide_8 + 1) = 0x700000003LL;
        vector_1 = (Vec128)audio_decode_block_ab7b50;
        value_135 = AT(uint8, value_2, 52);
        *(uint128 *)vector_266.m256_f32 = wide_1;
        *(uint128 *)&vector_266.m256_f32[4] = wide_2;
        *(uint128 *)vector_265.m256_f32 = wide_3;
        *(uint128 *)&vector_265.m256_f32[4] = wide_4;
        *(uint128 *)vector_264.m256_f32 = wide_5;
        *(uint128 *)&vector_264.m256_f32[4] = wide_6;
        *(uint128 *)vector_245.m256_f32 = wide_7;
        *(uint128 *)&vector_245.m256_f32[4] = wide_8;
        LOW32(value_3) = 0;
        value_148 = 2 * (uint32)value_135;
        value_147 = value_135 >= 2u;
        while (1) {
            value_4 = (uint32)(arg_2 - value_3);
            if (arg_2 <= (int)value_3) {
            LABEL_164:
                pointer_2 = pointer_1;
                goto LABEL_187;
            }
            if (AT(uint8, value_2, 53) > 0x20u)
                assert_fail("drflac_read_pcm_frames_s16", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 11596,
                            "pFlac->bitsPerSample <= 32");
            pointer_3 = &vector_267;
            value_141 = 0;
            if ((int)value_4 >= 256)
                value_4 = 256;
            while (2) {
                while (1) {
                    value_5 = AT(uint32, value_2, 96);
                    if (AT(uint32, value_2, 96))
                        break;
                    value_18 = value_4;
                    while (1) {
                        if (!(uint32)drflac__read_next_flac_frame_header(value_2 + 320, AT(uint8, value_2, 53), value_2 + 72)) {
                            AT(uint128, value_2, 200) = 0u;
                            AT(uint128, value_2, 216) = 0u;
                            AT(uint128, value_2, 168) = 0u;
                            AT(uint128, value_2, 184) = 0u;
                            AT(uint128, value_2, 136) = 0u;
                            AT(uint128, value_2, 152) = 0u;
                            AT(uint128, value_2, 104) = 0u;
                            AT(uint128, value_2, 120) = 0u;
                        LABEL_148:
                            vector_1 = (Vec128)audio_decode_block_ab7b50;
                            goto LABEL_149;
                        }
                        drflac_decode_flac_frame = drflac__decode_flac_frame(value_2);
                        if (!drflac_decode_flac_frame)
                            break;
                        AT(uint128, value_2, 200) = 0u;
                        AT(uint128, value_2, 216) = 0u;
                        AT(uint128, value_2, 168) = 0u;
                        AT(uint128, value_2, 184) = 0u;
                        AT(uint128, value_2, 136) = 0u;
                        AT(uint128, value_2, 152) = 0u;
                        AT(uint128, value_2, 104) = 0u;
                        AT(uint128, value_2, 120) = 0u;
                        if (drflac_decode_flac_frame != -100)
                            goto LABEL_148;
                    }
                    vector_1 = (Vec128)audio_decode_block_ab7b50;
                    value_4 = value_18;
                    if (!value_18)
                        goto LABEL_149;
                }
                value_6 = AT(char, value_2, 90);
                if (value_6 >= 11)
                    assert_fail("drflac__get_channel_count_from_channel_assignment", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h",
                                5770, "channelAssignment <= 10");
                value_7 = AT(uint32, value_2, 96);
                value_151 = value_4;
                value_150 = AT(uint32, value_2, 96);
                value_8 = data_3483a9a[value_6];
                value_9 = AT(uint16, value_2, 88) - (uint32)value_5;
                if (value_4 < value_5)
                    value_7 = value_4;
                value_149 = data_3483a9a[value_6];
                if (AT(uint8, value_2, 53) == 32) {
                    value_10 = AT(uint8, value_2, 52);
                    if (value_10 == 2) {
                        if ((uint8)(value_6 - 1) > 9u || (value_11 = 897, !_bittest(&value_11, (uint8)(value_6 - 1))))
                            assert_fail("drflac__decode_stereo_sample_s64", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 10431,
                                        "!\"Invalid stereo channel assignment\"");
                        value_12 = AT(uint8, value_2, 105);
                        value_13 = AT(uint8, value_2, 121);
                        pointer_4 = (uint16 *)pointer_3->m256_f32 + 1;
                        value_14 = value_7;
                        do {
                            value_15 = *(uint64 *)(AT(uint64, value_2, 112) + 8 * value_9) << value_12;
                            value_16 = *(uint64 *)(AT(uint64, value_2, 128) + 8 * value_9) << value_13;
                            if ((uint8)value_6 == 10) {
                                value_17 = ((*(uint64 *)(AT(uint64, value_2, 128) + 8 * value_9) << value_13) & 1LL) + 2 * value_15;
                                value_15 = (uint64)(value_17 + value_16) >> 1;
                                WORD1(value_16) = (uint64)(value_17 - value_16) >> 17;
                            } else if ((uint8)value_6 == 9) {
                                LOW32(value_15) = value_16 + value_15;
                            } else if ((uint8)value_6 == 8) {
                                LOW32(value_16) = value_15 - value_16;
                            }
                            ++value_9;
                            *(pointer_4 - 1) = WORD1(value_15);
                            *pointer_4 = WORD1(value_16);
                            pointer_4 += 2;
                            --value_14;
                        } while (value_14);
                    } else {
                        value_27 = (uint32)(2 * value_10);
                        pointer_5 = pointer_3;
                        value_28 = 0;
                        do {
                            if (value_10) {
                                value_29 = 0;
                                do {
                                    *(uint16 *)((char *)pointer_5->m256_f32 + value_29) =
                                        (uint32)(*(uint64 *)(*(uint64 *)(value_2 + 8 * value_29 + 112) + 8 * value_9 + 8 * value_28)
                                                 << *(uint8 *)(value_2 + 8 * value_29 + 105)) >>
                                        16;
                                    value_29 += 2;
                                } while (value_27 != value_29);
                            }
                            ++value_28;
                            pointer_5 = (Vec256 *)((char *)pointer_5 + value_27);
                        } while (value_28 != value_7);
                    }
                } else {
                    value_19 = AT(uint8, value_2, 91);
                    if (value_19 >= 0x20)
                        assert_fail("drflac_read_pcm_frames_s16__decode", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 11534,
                                    "pFlac->currentFLACFrame.header.bitsPerSample < 32");
                    value_20 = 32 - value_19;
                    value_21 = 1794;
                    if (_bittest64(&value_21, value_6)) {
                        value_22 = AT(uint64, value_2, 112);
                        value_23 = value_22 + 4 * value_9;
                        value_136 = AT(uint64, value_2, 128);
                        value_24 = value_136 + 4 * value_9;
                        switch ((char)value_6) {
                        case 1:
                            value_25 = value_7 >> 2;
                            vector_2.m128i_i32[0] = value_20;
                            vector_2.m128i_i32[1] = value_20;
                            vector_2.m128i_i32[2] = value_20;
                            vector_2.m128i_i32[3] = value_20;
                            vector_3 = v_paddd(vector_2,
                                               v_pmovzxbd(v_pinsrb((Vec128)AT(uint8, value_2, 105), (Vec128)AT(uint8, value_2, 121), 1)));
                            if (!(value_7 >> 2))
                                goto LABEL_84;
                            if (value_7 < 0x20) {
                                value_26 = 0;
                            LABEL_82:
                                vector_111.m256i_i64[0] = vector_3.m128i_i64[0];
                                vector_111.m256i_i64[1] = vector_3.m128i_i64[0];
                                vector_111.m256i_i64[2] = vector_3.m128i_i64[0];
                                vector_111.m256i_i64[3] = vector_3.m128i_i64[0];
                                value_57 = value_25 - value_26;
                                value_58 = 4 * value_26;
                                do {
                                    *(uint128 *)vector_112.m256i_i8 = *(uint128 *)(value_24 + value_58 * 4);
                                    *(uint128 *)&vector_112.m256i_u64[2] = *(uint128 *)vector_112.m256i_i8;
                                    *(uint128 *)vector_113.m256i_i8 = *(uint128 *)(value_23 + value_58 * 4);
                                    *(uint128 *)&vector_113.m256i_u64[2] = *(uint128 *)vector_113.m256i_i8;
                                    vector_114 = v256_psrld(
                                        v256_psllvd(v256_punpckldq(v256_permq(vector_113, 216), v256_permq(vector_112, 216)), vector_111),
                                        16);
                                    *(Vec128 *)&pointer_3->m256_f32[value_58] =
                                        v_packusdw(*(Vec128 *)vector_114.m256i_i8, *(Vec128 *)&vector_114.m256i_u64[2]);
                                    value_58 += 4;
                                    --value_57;
                                } while (value_57);
                                goto LABEL_84;
                            }
                            LOW32(wide_32) = vector_3.m128i_i32[0];
                            DWORD1(wide_32) = vector_3.m128i_i32[0];
                            DWORD2(wide_32) = vector_3.m128i_i32[0];
                            HIGH32(wide_32) = vector_3.m128i_i32[0];
                            LOW32(wide_33) = vector_3.m128i_i32[0];
                            DWORD1(wide_33) = vector_3.m128i_i32[0];
                            DWORD2(wide_33) = vector_3.m128i_i32[0];
                            HIGH32(wide_33) = vector_3.m128i_i32[0];
                            value_56 = 0;
                            LOW32(wide_34) = v_pshufd(vector_3, 85).m128i_u32[0];
                            DWORD1(wide_34) = wide_34;
                            DWORD2(wide_34) = wide_34;
                            HIGH32(wide_34) = wide_34;
                            LOW32(wide_35) = wide_34;
                            DWORD1(wide_35) = wide_34;
                            DWORD2(wide_35) = wide_34;
                            HIGH32(wide_35) = wide_34;
                            value_26 = (value_7 >> 2) & 0x3FFFFFF8;
                            *(uint128 *)vector_253.m256_f32 = wide_32;
                            *(uint128 *)&vector_253.m256_f32[4] = wide_33;
                            *(uint128 *)vector_249.m256_f32 = wide_34;
                            *(uint128 *)&vector_249.m256_f32[4] = wide_35;
                            do {
                                vector_74 = *(Vec256 *)(value_23 + value_56 + 64);
                                vector_75 = *(Vec256 *)(value_23 + value_56 + 96);
                                vector_76 = *(Vec256 *)(value_23 + value_56 + 32);
                                vector_77 = AT(Vec128, value_23, value_56);
                                vector_78 = *(Vec128 *)(value_23 + value_56 + 16);
                                *(Vec128 *)vector_79.m256i_i8 = vector_77;
                                *(Vec128 *)&vector_79.m256i_u64[2] = vector_78;
                                vector_80 = *(Vec128 *)vector_76.m256i_i8;
                                vector_81 = *(Vec256 *)(value_24 + value_56 + 32);
                                *(Vec128 *)vector_82.m256i_i8 =
                                    v_pblendd(v_punpckldq(vector_77, vector_78), AS(Vec128, v256_permd((Vec256)vector_266, vector_76)), 12);
                                vector_82.m256i_i64[2] = 0;
                                vector_82.m256i_i64[3] = 0;
                                vector_261 = (Vec256)v256_pblendd(
                                    vector_82,
                                    v256_pblendd(v256_permd((Vec256)vector_266, vector_74), v256_permd((Vec256)vector_266, vector_75), 192),
                                    240);
                                vector_83 = *(Vec128 *)&vector_76.m256i_u64[2];
                                *(Vec128 *)vector_84.m256i_i8 =
                                    v_pblendd(AS(Vec128, v256_permd((Vec256)vector_265, vector_79)),
                                              v_punpckldq(*(Vec128 *)vector_76.m256i_i8, *(Vec128 *)&vector_76.m256i_u64[2]), 12);
                                vector_84.m256i_i64[2] = 0;
                                vector_84.m256i_i64[3] = 0;
                                vector_257 = (Vec256)v256_pblendd(
                                    vector_84,
                                    v256_pblendd(v256_permd((Vec256)vector_265, vector_74), v256_permd((Vec256)vector_265, vector_75), 192),
                                    240);
                                vector_85 = v256_permd((Vec256)vector_264, vector_74);
                                vector_86 =
                                    v256_pblendd(v256_permd((Vec256)vector_245, vector_74), v256_permd((Vec256)vector_245, vector_75), 192);
                                vector_87 = *(Vec256 *)(value_24 + value_56 + 96);
                                *(Vec128 *)vector_76.m256i_i8 =
                                    v_pblendd(v_punpckhdq(vector_77, vector_78), AS(Vec128, v256_permd((Vec256)vector_264, vector_76)), 12);
                                vector_76.m256i_i64[2] = 0;
                                vector_76.m256i_i64[3] = 0;
                                vector_88 = v256_pblendd(vector_85, v256_permd((Vec256)vector_264, vector_75), 192);
                                *(Vec128 *)vector_79.m256i_i8 =
                                    v_pblendd(AS(Vec128, v256_permd((Vec256)vector_245, vector_79)), v_punpckhdq(vector_80, vector_83), 12);
                                vector_79.m256i_i64[2] = 0;
                                vector_79.m256i_i64[3] = 0;
                                vector_89 = *(Vec256 *)(value_24 + value_56 + 64);
                                vector_90 = *(Vec128 *)(value_24 + value_56 + 16);
                                vector_91 = v256_pblendd(vector_79, vector_86, 240);
                                *(uint128 *)vector_86.m256i_i8 = AT(uint128, value_24, value_56);
                                *(Vec128 *)&vector_86.m256i_u64[2] = vector_90;
                                *(Vec128 *)vector_92.m256i_i8 = v_pblendd(v_punpckldq(*(Vec128 *)vector_86.m256i_i8, vector_90),
                                                                          AS(Vec128, v256_permd((Vec256)vector_266, vector_81)), 12);
                                vector_92.m256i_i64[2] = 0;
                                vector_92.m256i_i64[3] = 0;
                                vector_93 = v256_pblendd(
                                    vector_92,
                                    v256_pblendd(v256_permd((Vec256)vector_266, vector_89), v256_permd((Vec256)vector_266, vector_87), 192),
                                    240);
                                *(Vec128 *)vector_94.m256i_i8 =
                                    v_pblendd(AS(Vec128, v256_permd((Vec256)vector_265, vector_86)),
                                              v_punpckldq(*(Vec128 *)vector_81.m256i_i8, *(Vec128 *)&vector_81.m256i_u64[2]), 12);
                                vector_94.m256i_i64[2] = 0;
                                vector_94.m256i_i64[3] = 0;
                                vector_95 = v256_pblendd(
                                    vector_94,
                                    v256_pblendd(v256_permd((Vec256)vector_265, vector_89), v256_permd((Vec256)vector_265, vector_87), 192),
                                    240);
                                *(Vec128 *)vector_96.m256i_i8 = v_pblendd(v_punpckhdq(*(Vec128 *)vector_86.m256i_i8, vector_90),
                                                                          AS(Vec128, v256_permd((Vec256)vector_264, vector_81)), 12);
                                vector_96.m256i_i64[2] = 0;
                                vector_96.m256i_i64[3] = 0;
                                vector_97 = v256_pblendd(
                                    vector_96,
                                    v256_pblendd(v256_permd((Vec256)vector_264, vector_89), v256_permd((Vec256)vector_264, vector_87), 192),
                                    240);
                                *(Vec128 *)vector_86.m256i_i8 =
                                    v_pblendd(AS(Vec128, v256_permd((Vec256)vector_245, vector_86)),
                                              v_punpckhdq(*(Vec128 *)vector_81.m256i_i8, *(Vec128 *)&vector_81.m256i_u64[2]), 12);
                                vector_86.m256i_i64[2] = 0;
                                vector_86.m256i_i64[3] = 0;
                                vector_98 = v256_pblendd(
                                    vector_86,
                                    v256_pblendd(v256_permd((Vec256)vector_245, vector_89), v256_permd((Vec256)vector_245, vector_87), 192),
                                    240);
                                vector_99 = v256_psllvd(vector_93, (Vec256)vector_249);
                                vector_100 = v256_psllvd(vector_98, (Vec256)vector_249);
                                vector_101 = v256_packusdw(v256_psrld(v256_psllvd((Vec256)vector_257, (Vec256)vector_253), 16),
                                                           v256_psrld(v256_psllvd(vector_95, (Vec256)vector_249), 16));
                                vector_102 = v256_packusdw(v256_psrld(v256_psllvd((Vec256)vector_261, (Vec256)vector_253), 16),
                                                           v256_psrld(vector_99, 16));
                                vector_103 =
                                    v256_packusdw(v256_psrld(v256_psllvd(v256_pblendd(vector_76, vector_88, 240), (Vec256)vector_253), 16),
                                                  v256_psrld(v256_psllvd(vector_97, (Vec256)vector_249), 16));
                                vector_104 =
                                    v256_packusdw(v256_psrld(v256_psllvd(vector_91, (Vec256)vector_253), 16), v256_psrld(vector_100, 16));
                                vector_105 = v256_permq(vector_104, 68);
                                vector_106 = v256_permq(vector_103, 68);
                                vector_107 = v256_permq(vector_104, 238);
                                vector_108 = v256_permq(vector_103, 238);
                                vector_109 = v256_pblendd(v256_pshufb(vector_106, (Vec256)audio_decode_block_aebc00),
                                                          v256_pshufb(vector_105, (Vec256)audio_decode_block_ae8b00), 136);
                                vector_110 = v256_pblendd(v256_pshufb(vector_106, (Vec256)audio_decode_block_aed800),
                                                          v256_pshufb(vector_105, (Vec256)audio_decode_block_aea2c0), 136);
                                *(Vec128 *)vector_89.m256i_i8 =
                                    v_punpckldq(v_pshufb(*(Vec128 *)vector_102.m256i_i8, (Vec128)audio_decode_block_ab83b0),
                                                v_pshufb(*(Vec128 *)vector_101.m256i_i8, (Vec128)audio_decode_block_ab83b0));
                                vector_89.m256i_i64[2] = 0;
                                vector_89.m256i_i64[3] = 0;
                                *(Vec128 *)vector_106.m256i_i8 =
                                    v_punpckldq(v_pshufb(*(Vec128 *)vector_102.m256i_i8, (Vec128)audio_decode_block_ab6130),
                                                v_pshufb(*(Vec128 *)vector_101.m256i_i8, (Vec128)audio_decode_block_ab6130));
                                vector_106.m256i_i64[2] = 0;
                                vector_106.m256i_i64[3] = 0;
                                pointer_3[value_56 / 0x20 + 1] = (Vec256)v256_pblendd(v256_permq(vector_89, 212), vector_109, 204);
                                pointer_3[value_56 / 0x20] = (Vec256)v256_pblendd(v256_permq(vector_106, 212), vector_110, 204);
                                pointer_3[value_56 / 0x20 + 3] = (Vec256)v256_pblendd(
                                    v256_permq(v256_pblendd(v256_pshufb(vector_102, (Vec256)audio_decode_block_aeb120),
                                                            v256_pshufb(vector_101, (Vec256)audio_decode_block_aeb120), 170),
                                               246),
                                    v256_pblendd(v256_pshufb(vector_108, (Vec256)audio_decode_block_aebc00),
                                                 v256_pshufb(vector_107, (Vec256)audio_decode_block_ae8b00), 136),
                                    204);
                                pointer_3[value_56 / 0x20 + 2] = (Vec256)v256_pblendd(
                                    v256_permq(v256_pblendd(v256_pshufb(vector_102, (Vec256)audio_decode_block_aebc20),
                                                            v256_pshufb(vector_101, (Vec256)audio_decode_block_aebc20), 170),
                                               246),
                                    v256_pblendd(v256_pshufb(vector_108, (Vec256)audio_decode_block_aed800),
                                                 v256_pshufb(vector_107, (Vec256)audio_decode_block_aea2c0), 136),
                                    204);
                                value_56 += 128LL;
                            } while (value_7 >> 5 << 7 != value_56);
                            vector_1 = (Vec128)audio_decode_block_ab7b50;
                            if (value_25 != value_26)
                                goto LABEL_82;
                        LABEL_84:
                            value_59 = (uint32)value_7 & 0xFFFFFFFC;
                            if (value_59 != value_7) {
                                value_60 = value_59 | 1;
                                if (value_7 > (value_59 | 1))
                                    value_60 = value_7;
                                value_61 = value_60 - value_59;
                                if (value_61 < 8)
                                    goto LABEL_196;
                                value_62 = 16 * value_25;
                                vector_115.m256i_i32[0] = vector_3.m128i_i32[0];
                                vector_115.m256i_i32[1] = vector_3.m128i_i32[0];
                                vector_115.m256i_i32[2] = vector_3.m128i_i32[0];
                                vector_115.m256i_i32[3] = vector_3.m128i_i32[0];
                                vector_115.m256i_i32[4] = vector_3.m128i_i32[0];
                                vector_115.m256i_i32[5] = vector_3.m128i_i32[0];
                                vector_115.m256i_i32[6] = vector_3.m128i_i32[0];
                                vector_115.m256i_i32[7] = vector_3.m128i_i32[0];
                                value_63 = value_62 + 4 * value_9;
                                value_64 = value_61 & 0xFFFFFFFFFFFFFFF8LL;
                                vector_116.m256i_i32[0] = v_pshufd(vector_3, 85).m128i_u32[0];
                                vector_116.m256i_i32[1] = vector_116.m256i_i32[0];
                                vector_116.m256i_i32[2] = vector_116.m256i_i32[0];
                                vector_116.m256i_i32[3] = vector_116.m256i_i32[0];
                                vector_116.m256i_i32[4] = vector_116.m256i_i32[0];
                                vector_116.m256i_i32[5] = vector_116.m256i_i32[0];
                                vector_116.m256i_i32[6] = vector_116.m256i_i32[0];
                                vector_116.m256i_i32[7] = vector_116.m256i_i32[0];
                                text_1 = (char *)pointer_3 + value_62;
                                value_59 += value_61 & 0xFFFFFFFFFFFFFFF8LL;
                                value_65 = value_63 + value_22;
                                value_66 = value_63 + value_136;
                                value_67 = 0;
                                do {
                                    *(Vec256 *)&text_1[4 * value_67] =
                                        v256_pblendw(v256_psrld(v256_psllvd(*(Vec256 *)(value_65 + 4 * value_67), vector_115), 16),
                                                     v256_psllvd(*(Vec256 *)(value_66 + 4 * value_67), vector_116), 170);
                                    value_67 += 8;
                                } while (value_64 != value_67);
                                if (value_61 != value_64) {
                                LABEL_196:
                                    do {
                                        LOW16(pointer_3->m256_f32[value_59]) =
                                            *(uint32 *)(value_23 + 4 * value_59) << vector_3.m128i_i8[0] >> 16;
                                        HIGH16(pointer_3->m256_f32[value_59]) =
                                            *(uint32 *)(value_24 + 4 * value_59) << vector_3.m128i_i8[4] >> 16;
                                        ++value_59;
                                    } while (value_59 < value_7);
                                }
                            }
                            break;
                        case 8:
                            value_138 = value_20 + AT(uint8, value_2, 121);
                            if (value_138 != 32) {
                                value_45 = value_20 + AT(uint8, value_2, 121);
                                value_46 = value_7 >> 2;
                                value_143 = value_20 + AT(uint8, value_2, 105);
                                if (value_7 >> 2) {
                                    vector_8.m128i_i32[0] = value_20 + AT(uint8, value_2, 105);
                                    vector_9.m128i_i32[0] = value_20 + AT(uint8, value_2, 121);
                                    if (value_7 < 0x20) {
                                        value_47 = 0;
                                        goto LABEL_119;
                                    }
                                    LOW32(wide_46) = value_20 + AT(uint8, value_2, 105);
                                    DWORD1(wide_46) = wide_46;
                                    DWORD2(wide_46) = wide_46;
                                    HIGH32(wide_46) = wide_46;
                                    LOW32(wide_47) = wide_46;
                                    DWORD1(wide_47) = wide_46;
                                    DWORD2(wide_47) = wide_46;
                                    HIGH32(wide_47) = wide_46;
                                    LOW32(wide_48) = value_20 + AT(uint8, value_2, 121);
                                    DWORD1(wide_48) = wide_48;
                                    DWORD2(wide_48) = wide_48;
                                    HIGH32(wide_48) = wide_48;
                                    LOW32(wide_49) = wide_48;
                                    DWORD1(wide_49) = wide_48;
                                    DWORD2(wide_49) = wide_48;
                                    HIGH32(wide_49) = wide_48;
                                    value_91 = 0;
                                    value_47 = (value_7 >> 2) & 0x3FFFFFF8;
                                    *(uint128 *)vector_255.m256_f32 = wide_46;
                                    *(uint128 *)&vector_255.m256_f32[4] = wide_47;
                                    *(uint128 *)vector_251.m256_f32 = wide_48;
                                    *(uint128 *)&vector_251.m256_f32[4] = wide_49;
                                    do {
                                        vector_170 = *(Vec256 *)(value_23 + value_91 + 64);
                                        vector_171 = (Vec256)vector_266;
                                        vector_172 = *(Vec256 *)(value_23 + value_91 + 96);
                                        vector_173 = *(Vec256 *)(value_23 + value_91 + 32);
                                        vector_174 = AT(Vec128, value_23, value_91);
                                        vector_175 = *(Vec128 *)(value_23 + value_91 + 16);
                                        *(Vec128 *)vector_176.m256i_i8 = vector_174;
                                        *(Vec128 *)&vector_176.m256i_u64[2] = vector_175;
                                        vector_177 = *(Vec128 *)vector_173.m256i_i8;
                                        vector_178 = *(Vec256 *)(value_24 + value_91 + 32);
                                        *(Vec128 *)vector_179.m256i_i8 =
                                            v_pblendd(v_punpckldq(vector_174, vector_175),
                                                      AS(Vec128, v256_permd((Vec256)vector_266, vector_173)), 12);
                                        vector_179.m256i_i64[2] = 0;
                                        vector_179.m256i_i64[3] = 0;
                                        vector_180 = (Vec256)vector_265;
                                        vector_263 = (Vec256)v256_pblendd(
                                            vector_179,
                                            v256_pblendd(v256_permd(vector_171, vector_170), v256_permd(vector_171, vector_172), 192), 240);
                                        vector_181 = *(Vec128 *)&vector_173.m256i_u64[2];
                                        *(Vec128 *)vector_182.m256i_i8 =
                                            v_pblendd(AS(Vec128, v256_permd((Vec256)vector_265, vector_176)),
                                                      v_punpckldq(*(Vec128 *)vector_173.m256i_i8, *(Vec128 *)&vector_173.m256i_u64[2]), 12);
                                        vector_182.m256i_i64[2] = 0;
                                        vector_182.m256i_i64[3] = 0;
                                        vector_259 = (Vec256)v256_pblendd(
                                            vector_182,
                                            v256_pblendd(v256_permd(vector_180, vector_170), v256_permd(vector_180, vector_172), 192), 240);
                                        vector_183 = v256_permd((Vec256)vector_264, vector_170);
                                        vector_184 = v256_pblendd(v256_permd((Vec256)vector_245, vector_170),
                                                                  v256_permd((Vec256)vector_245, vector_172), 192);
                                        vector_185 = *(Vec256 *)(value_24 + value_91 + 96);
                                        *(Vec128 *)vector_173.m256i_i8 =
                                            v_pblendd(v_punpckhdq(vector_174, vector_175),
                                                      AS(Vec128, v256_permd((Vec256)vector_264, vector_173)), 12);
                                        vector_173.m256i_i64[2] = 0;
                                        vector_173.m256i_i64[3] = 0;
                                        vector_186 = v256_pblendd(vector_183, v256_permd((Vec256)vector_264, vector_172), 192);
                                        *(Vec128 *)vector_176.m256i_i8 = v_pblendd(AS(Vec128, v256_permd((Vec256)vector_245, vector_176)),
                                                                                   v_punpckhdq(vector_177, vector_181), 12);
                                        vector_176.m256i_i64[2] = 0;
                                        vector_176.m256i_i64[3] = 0;
                                        vector_187 = *(Vec256 *)(value_24 + value_91 + 64);
                                        vector_188 = *(Vec128 *)(value_24 + value_91 + 16);
                                        vector_189 = v256_pblendd(vector_176, vector_184, 240);
                                        *(uint128 *)vector_184.m256i_i8 = AT(uint128, value_24, value_91);
                                        *(Vec128 *)&vector_184.m256i_u64[2] = vector_188;
                                        *(Vec128 *)vector_190.m256i_i8 =
                                            v_pblendd(v_punpckldq(*(Vec128 *)vector_184.m256i_i8, vector_188),
                                                      AS(Vec128, v256_permd((Vec256)vector_266, vector_178)), 12);
                                        vector_190.m256i_i64[2] = 0;
                                        vector_190.m256i_i64[3] = 0;
                                        vector_191 = v256_pblendd(
                                            vector_190,
                                            v256_pblendd(v256_permd(vector_171, vector_187), v256_permd(vector_171, vector_185), 192), 240);
                                        *(Vec128 *)vector_192.m256i_i8 =
                                            v_pblendd(AS(Vec128, v256_permd((Vec256)vector_265, vector_184)),
                                                      v_punpckldq(*(Vec128 *)vector_178.m256i_i8, *(Vec128 *)&vector_178.m256i_u64[2]), 12);
                                        vector_192.m256i_i64[2] = 0;
                                        vector_192.m256i_i64[3] = 0;
                                        *(Vec128 *)vector_171.m256i_i8 =
                                            v_pblendd(AS(Vec128, v256_permd((Vec256)vector_245, vector_184)),
                                                      v_punpckhdq(*(Vec128 *)vector_178.m256i_i8, *(Vec128 *)&vector_178.m256i_u64[2]), 12);
                                        vector_171.m256i_i64[2] = 0;
                                        vector_171.m256i_i64[3] = 0;
                                        vector_193 = v256_pblendd(
                                            vector_192,
                                            v256_pblendd(v256_permd(vector_180, vector_187), v256_permd(vector_180, vector_185), 192), 240);
                                        *(Vec128 *)vector_180.m256i_i8 =
                                            v_pblendd(v_punpckhdq(*(Vec128 *)vector_184.m256i_i8, vector_188),
                                                      AS(Vec128, v256_permd((Vec256)vector_264, vector_178)), 12);
                                        vector_180.m256i_i64[2] = 0;
                                        vector_180.m256i_i64[3] = 0;
                                        vector_194 = v256_pblendd(vector_180,
                                                                  v256_pblendd(v256_permd((Vec256)vector_264, vector_187),
                                                                               v256_permd((Vec256)vector_264, vector_185), 192),
                                                                  240);
                                        vector_195 = v256_psllvd((Vec256)vector_263, (Vec256)vector_255);
                                        vector_196 = v256_psllvd(v256_pblendd(vector_173, vector_186, 240), (Vec256)vector_255);
                                        vector_197 = v256_psllvd(vector_189, (Vec256)vector_255);
                                        vector_198 = v256_psllvd((Vec256)vector_259, (Vec256)vector_255);
                                        vector_199 = v256_packusdw(
                                            v256_psrld(vector_198, 16),
                                            v256_psrld(v256_psubd(vector_198, v256_psllvd(vector_193, (Vec256)vector_251)), 16));
                                        vector_200 = v256_packusdw(
                                            v256_psrld(vector_195, 16),
                                            v256_psrld(v256_psubd(vector_195, v256_psllvd(vector_191, (Vec256)vector_251)), 16));
                                        vector_201 = v256_packusdw(
                                            v256_psrld(vector_197, 16),
                                            v256_psrld(
                                                v256_psubd(
                                                    vector_197,
                                                    v256_psllvd(v256_pblendd(vector_171,
                                                                             v256_pblendd(v256_permd((Vec256)vector_245, vector_187),
                                                                                          v256_permd((Vec256)vector_245, vector_185), 192),
                                                                             240),
                                                                (Vec256)vector_251)),
                                                16));
                                        vector_202 = v256_packusdw(
                                            v256_psrld(vector_196, 16),
                                            v256_psrld(v256_psubd(vector_196, v256_psllvd(vector_194, (Vec256)vector_251)), 16));
                                        vector_203 = v256_permq(vector_201, 68);
                                        vector_204 = v256_permq(vector_201, 238);
                                        vector_205 = v256_permq(vector_202, 68);
                                        vector_206 = v256_permq(vector_202, 238);
                                        vector_207 = v256_pblendd(v256_pshufb(vector_205, (Vec256)audio_decode_block_aebc00),
                                                                  v256_pshufb(vector_203, (Vec256)audio_decode_block_ae8b00), 136);
                                        vector_208 = v256_pblendd(v256_pshufb(vector_205, (Vec256)audio_decode_block_aed800),
                                                                  v256_pshufb(vector_203, (Vec256)audio_decode_block_aea2c0), 136);
                                        *(Vec128 *)vector_195.m256i_i8 =
                                            v_punpckldq(v_pshufb(*(Vec128 *)vector_200.m256i_i8, (Vec128)audio_decode_block_ab83b0),
                                                        v_pshufb(*(Vec128 *)vector_199.m256i_i8, (Vec128)audio_decode_block_ab83b0));
                                        vector_195.m256i_i64[2] = 0;
                                        vector_195.m256i_i64[3] = 0;
                                        *(Vec128 *)vector_205.m256i_i8 =
                                            v_punpckldq(v_pshufb(*(Vec128 *)vector_200.m256i_i8, (Vec128)audio_decode_block_ab6130),
                                                        v_pshufb(*(Vec128 *)vector_199.m256i_i8, (Vec128)audio_decode_block_ab6130));
                                        vector_205.m256i_i64[2] = 0;
                                        vector_205.m256i_i64[3] = 0;
                                        pointer_3[value_91 / 0x20 + 1] = (Vec256)v256_pblendd(v256_permq(vector_195, 212), vector_207, 204);
                                        pointer_3[value_91 / 0x20] = (Vec256)v256_pblendd(v256_permq(vector_205, 212), vector_208, 204);
                                        pointer_3[value_91 / 0x20 + 2] = (Vec256)v256_pblendd(
                                            v256_permq(v256_pblendd(v256_pshufb(vector_200, (Vec256)audio_decode_block_aebc20),
                                                                    v256_pshufb(vector_199, (Vec256)audio_decode_block_aebc20), 170),
                                                       246),
                                            v256_pblendd(v256_pshufb(vector_206, (Vec256)audio_decode_block_aed800),
                                                         v256_pshufb(vector_204, (Vec256)audio_decode_block_aea2c0), 136),
                                            204);
                                        pointer_3[value_91 / 0x20 + 3] = (Vec256)v256_pblendd(
                                            v256_permq(v256_pblendd(v256_pshufb(vector_200, (Vec256)audio_decode_block_aeb120),
                                                                    v256_pshufb(vector_199, (Vec256)audio_decode_block_aeb120), 170),
                                                       246),
                                            v256_pblendd(v256_pshufb(vector_206, (Vec256)audio_decode_block_aebc00),
                                                         v256_pshufb(vector_204, (Vec256)audio_decode_block_ae8b00), 136),
                                            204);
                                        value_91 += 128LL;
                                    } while (value_7 >> 5 << 7 != value_91);
                                    vector_1 = (Vec128)audio_decode_block_ab7b50;
                                    vector_8.m128i_i32[0] = value_143;
                                    vector_9.m128i_i32[0] = value_138;
                                    value_45 = value_138;
                                    if (value_46 != value_47) {
                                    LABEL_119:
                                        vector_8.m128i_i32[1] = vector_8.m128i_i32[0];
                                        vector_8.m128i_i32[2] = vector_8.m128i_i32[0];
                                        vector_8.m128i_i32[3] = vector_8.m128i_i32[0];
                                        vector_9.m128i_i32[1] = vector_9.m128i_i32[0];
                                        vector_9.m128i_i32[2] = vector_9.m128i_i32[0];
                                        vector_9.m128i_i32[3] = vector_9.m128i_i32[0];
                                        value_92 = value_46 - value_47;
                                        value_93 = 4 * value_47;
                                        do {
                                            vector_209 = v_psllvd(*(Vec128 *)(value_23 + value_93 * 4), vector_8);
                                            vector_210 = v_psubd(vector_209, v_psllvd(*(Vec128 *)(value_24 + value_93 * 4), vector_9));
                                            *(Vec128 *)vector_211.m256i_i8 = v_punpckldq(vector_209, vector_210);
                                            *(Vec128 *)&vector_211.m256i_u64[2] = v_punpckhdq(vector_209, vector_210);
                                            vector_212 = v256_psrld(vector_211, 16);
                                            *(Vec128 *)&pointer_3->m256_f32[value_93] =
                                                v_packusdw(*(Vec128 *)vector_212.m256i_i8, *(Vec128 *)&vector_212.m256i_u64[2]);
                                            value_93 += 4;
                                            --value_92;
                                        } while (value_92);
                                    }
                                }
                                value_94 = value_143;
                                value_95 = (uint32)value_7 & 0xFFFFFFFC;
                                if (value_95 != value_7) {
                                    value_96 = value_95 | 1;
                                    if (value_7 > (value_95 | 1))
                                        value_96 = value_7;
                                    value_97 = value_96 - value_95;
                                    if (value_97 < 8)
                                        goto LABEL_197;
                                    value_98 = 16 * value_46;
                                    text_4 = (char *)pointer_3 + value_98;
                                    value_99 = value_98 + 4 * value_9;
                                    value_100 = value_97 & 0xFFFFFFFFFFFFFFF8LL;
                                    value_95 += value_97 & 0xFFFFFFFFFFFFFFF8LL;
                                    value_101 = value_99 + value_22;
                                    vector_213.m256i_i32[0] = value_143;
                                    vector_213.m256i_i32[1] = value_143;
                                    vector_213.m256i_i32[2] = value_143;
                                    vector_213.m256i_i32[3] = value_143;
                                    vector_213.m256i_i32[4] = value_143;
                                    vector_213.m256i_i32[5] = value_143;
                                    vector_213.m256i_i32[6] = value_143;
                                    vector_213.m256i_i32[7] = value_143;
                                    value_102 = value_99 + value_136;
                                    value_103 = 0;
                                    vector_214.m256i_i32[0] = value_138;
                                    vector_214.m256i_i32[1] = value_138;
                                    vector_214.m256i_i32[2] = value_138;
                                    vector_214.m256i_i32[3] = value_138;
                                    vector_214.m256i_i32[4] = value_138;
                                    vector_214.m256i_i32[5] = value_138;
                                    vector_214.m256i_i32[6] = value_138;
                                    vector_214.m256i_i32[7] = value_138;
                                    do {
                                        vector_215 = v256_psllvd(*(Vec256 *)(value_101 + 4 * value_103), vector_213);
                                        *(Vec256 *)&text_4[4 * value_103] = v256_pblendw(
                                            v256_psrld(vector_215, 16),
                                            v256_psubd(vector_215, v256_psllvd(*(Vec256 *)(value_102 + 4 * value_103), vector_214)), 170);
                                        value_103 += 8;
                                    } while (value_100 != value_103);
                                    value_94 = value_143;
                                    value_89 = value_97 == value_100;
                                    value_45 = value_138;
                                    if (!value_89) {
                                    LABEL_197:
                                        do {
                                            value_104 = *(uint32 *)(value_24 + 4 * value_95) << value_45;
                                            value_105 = *(uint32 *)(value_23 + 4 * value_95) << value_94;
                                            LOW16(pointer_3->m256_f32[value_95]) = HIGH16(value_105);
                                            HIGH16(pointer_3->m256_f32[value_95++]) = (uint32)(value_105 - value_104) >> 16;
                                        } while (value_95 < value_7);
                                    }
                                }
                                break;
                            }
                            value_40 = value_20 + AT(uint8, value_2, 105);
                            if (value_40 > 0x1F)
                            LABEL_192:
                                assert_fail("drflac_read_pcm_frames_s16__decode_duplicate_mono",
                                            "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 10822, "shift < 32");
                            if (value_7 < 4) {
                                value_41 = 0;
                                goto LABEL_144;
                            }
                            vector_124.m128i_i32[0] = value_20 + AT(uint8, value_2, 105);
                            if (value_7 < 0x20) {
                                value_41 = 0;
                            LABEL_141:
                                value_111 = value_41;
                                vector_124.m128i_i32[1] = value_40;
                                vector_124.m128i_i32[2] = value_40;
                                vector_124.m128i_i32[3] = value_40;
                                value_41 = (uint32)value_7 & 0xFFFFFFFC;
                                do {
                                    *(Vec128 *)&pointer_3->m256_f32[value_111] =
                                        v_pshufb(v_psllvd(*(Vec128 *)(value_23 + 4 * value_111), vector_124), vector_1);
                                    value_111 += 4;
                                } while (value_41 != value_111);
                                goto LABEL_143;
                            }
                            vector_224.m256i_i32[0] = value_20 + AT(uint8, value_2, 105);
                            vector_224.m256i_i32[1] = vector_224.m256i_i32[0];
                            vector_224.m256i_i32[2] = vector_224.m256i_i32[0];
                            vector_224.m256i_i32[3] = vector_224.m256i_i32[0];
                            vector_224.m256i_i32[4] = vector_224.m256i_i32[0];
                            vector_224.m256i_i32[5] = vector_224.m256i_i32[0];
                            vector_224.m256i_i32[6] = vector_224.m256i_i32[0];
                            vector_224.m256i_i32[7] = vector_224.m256i_i32[0];
                            value_109 = value_22 + 4 * value_9 + 96;
                            value_110 = 0;
                            value_41 = (uint32)value_7 & 0xFFFFFFE0;
                            do {
                                vector_225 = *(Vec256 *)(value_109 + value_110 - 64);
                                vector_226 = *(Vec256 *)(value_109 + value_110 - 32);
                                vector_227 = AT(Vec256, value_109, value_110);
                                vector_228 = v256_psllvd(*(Vec256 *)(value_109 + value_110 - 96), vector_224);
                                pointer_3[value_110 / 0x20] = (Vec256)v256_pblendw(v256_psrld(vector_228, 16), vector_228, 170);
                                vector_229 = v256_psllvd(vector_225, vector_224);
                                pointer_3[value_110 / 0x20 + 1] = (Vec256)v256_pblendw(v256_psrld(vector_229, 16), vector_229, 170);
                                vector_230 = v256_psllvd(vector_226, vector_224);
                                pointer_3[value_110 / 0x20 + 2] = (Vec256)v256_pblendw(v256_psrld(vector_230, 16), vector_230, 170);
                                vector_231 = v256_psllvd(vector_227, vector_224);
                                pointer_3[value_110 / 0x20 + 3] = (Vec256)v256_pblendw(v256_psrld(vector_231, 16), vector_231, 170);
                                value_110 += 128LL;
                            } while (value_7 >> 5 << 7 != value_110);
                            if (value_7 != value_41) {
                                if ((value_7 & 0x1C) != 0)
                                    goto LABEL_141;
                                do {
                                LABEL_144:
                                    value_112 = *(uint32 *)(value_23 + 4 * value_41) << value_40 >> 16;
                                    LOW16(pointer_3->m256_f32[value_41]) = value_112;
                                    HIGH16(pointer_3->m256_f32[value_41++]) = value_112;
                                LABEL_143:;
                                } while (value_7 != value_41);
                            }
                            break;
                        case 9:
                            value_137 = value_20 + AT(uint8, value_2, 105);
                            if (value_137 != 32) {
                                LOW32(value_42) = value_20 + AT(uint8, value_2, 105);
                                value_43 = value_7 >> 2;
                                value_142 = value_20 + AT(uint8, value_2, 121);
                                if (value_7 >> 2) {
                                    vector_6.m128i_i32[0] = value_20 + AT(uint8, value_2, 121);
                                    vector_7.m128i_i32[0] = value_20 + AT(uint8, value_2, 105);
                                    if (value_7 < 0x20) {
                                        value_44 = 0;
                                        goto LABEL_105;
                                    }
                                    LOW32(wide_42) = value_20 + AT(uint8, value_2, 105);
                                    DWORD1(wide_42) = wide_42;
                                    DWORD2(wide_42) = wide_42;
                                    HIGH32(wide_42) = wide_42;
                                    LOW32(wide_43) = wide_42;
                                    DWORD1(wide_43) = wide_42;
                                    DWORD2(wide_43) = wide_42;
                                    HIGH32(wide_43) = wide_42;
                                    LOW32(wide_44) = value_20 + AT(uint8, value_2, 121);
                                    DWORD1(wide_44) = wide_44;
                                    DWORD2(wide_44) = wide_44;
                                    HIGH32(wide_44) = wide_44;
                                    LOW32(wide_45) = wide_44;
                                    DWORD1(wide_45) = wide_44;
                                    DWORD2(wide_45) = wide_44;
                                    HIGH32(wide_45) = wide_44;
                                    value_76 = 0;
                                    value_44 = (value_7 >> 2) & 0x3FFFFFF8;
                                    *(uint128 *)vector_254.m256_f32 = wide_42;
                                    *(uint128 *)&vector_254.m256_f32[4] = wide_43;
                                    *(uint128 *)vector_250.m256_f32 = wide_44;
                                    *(uint128 *)&vector_250.m256_f32[4] = wide_45;
                                    do {
                                        vector_125 = *(Vec256 *)(value_23 + value_76 + 64);
                                        vector_126 = (Vec256)vector_266;
                                        vector_127 = *(Vec256 *)(value_23 + value_76 + 96);
                                        vector_128 = *(Vec256 *)(value_23 + value_76 + 32);
                                        vector_129 = AT(Vec128, value_23, value_76);
                                        vector_130 = *(Vec128 *)(value_23 + value_76 + 16);
                                        *(Vec128 *)vector_131.m256i_i8 = vector_129;
                                        *(Vec128 *)&vector_131.m256i_u64[2] = vector_130;
                                        vector_132 = *(Vec128 *)vector_128.m256i_i8;
                                        vector_133 = *(Vec256 *)(value_24 + value_76 + 32);
                                        *(Vec128 *)vector_134.m256i_i8 =
                                            v_pblendd(v_punpckldq(vector_129, vector_130),
                                                      AS(Vec128, v256_permd((Vec256)vector_266, vector_128)), 12);
                                        vector_134.m256i_i64[2] = 0;
                                        vector_134.m256i_i64[3] = 0;
                                        vector_135 = (Vec256)vector_265;
                                        vector_262 = (Vec256)v256_pblendd(
                                            vector_134,
                                            v256_pblendd(v256_permd(vector_126, vector_125), v256_permd(vector_126, vector_127), 192), 240);
                                        vector_136 = *(Vec128 *)&vector_128.m256i_u64[2];
                                        *(Vec128 *)vector_137.m256i_i8 =
                                            v_pblendd(AS(Vec128, v256_permd((Vec256)vector_265, vector_131)),
                                                      v_punpckldq(*(Vec128 *)vector_128.m256i_i8, *(Vec128 *)&vector_128.m256i_u64[2]), 12);
                                        vector_137.m256i_i64[2] = 0;
                                        vector_137.m256i_i64[3] = 0;
                                        vector_258 = (Vec256)v256_pblendd(
                                            vector_137,
                                            v256_pblendd(v256_permd(vector_135, vector_125), v256_permd(vector_135, vector_127), 192), 240);
                                        vector_138 = v256_permd((Vec256)vector_264, vector_125);
                                        vector_139 = v256_pblendd(v256_permd((Vec256)vector_245, vector_125),
                                                                  v256_permd((Vec256)vector_245, vector_127), 192);
                                        vector_140 = *(Vec256 *)(value_24 + value_76 + 96);
                                        *(Vec128 *)vector_128.m256i_i8 =
                                            v_pblendd(v_punpckhdq(vector_129, vector_130),
                                                      AS(Vec128, v256_permd((Vec256)vector_264, vector_128)), 12);
                                        vector_128.m256i_i64[2] = 0;
                                        vector_128.m256i_i64[3] = 0;
                                        vector_141 = v256_pblendd(vector_138, v256_permd((Vec256)vector_264, vector_127), 192);
                                        *(Vec128 *)vector_131.m256i_i8 = v_pblendd(AS(Vec128, v256_permd((Vec256)vector_245, vector_131)),
                                                                                   v_punpckhdq(vector_132, vector_136), 12);
                                        vector_131.m256i_i64[2] = 0;
                                        vector_131.m256i_i64[3] = 0;
                                        vector_142 = *(Vec256 *)(value_24 + value_76 + 64);
                                        vector_143 = *(Vec128 *)(value_24 + value_76 + 16);
                                        vector_144 = v256_pblendd(vector_131, vector_139, 240);
                                        *(uint128 *)vector_139.m256i_i8 = AT(uint128, value_24, value_76);
                                        *(Vec128 *)&vector_139.m256i_u64[2] = vector_143;
                                        *(Vec128 *)vector_145.m256i_i8 =
                                            v_pblendd(v_punpckldq(*(Vec128 *)vector_139.m256i_i8, vector_143),
                                                      AS(Vec128, v256_permd((Vec256)vector_266, vector_133)), 12);
                                        vector_145.m256i_i64[2] = 0;
                                        vector_145.m256i_i64[3] = 0;
                                        vector_146 = v256_pblendd(
                                            vector_145,
                                            v256_pblendd(v256_permd(vector_126, vector_142), v256_permd(vector_126, vector_140), 192), 240);
                                        *(Vec128 *)vector_147.m256i_i8 =
                                            v_pblendd(AS(Vec128, v256_permd((Vec256)vector_265, vector_139)),
                                                      v_punpckldq(*(Vec128 *)vector_133.m256i_i8, *(Vec128 *)&vector_133.m256i_u64[2]), 12);
                                        vector_147.m256i_i64[2] = 0;
                                        vector_147.m256i_i64[3] = 0;
                                        *(Vec128 *)vector_126.m256i_i8 =
                                            v_pblendd(AS(Vec128, v256_permd((Vec256)vector_245, vector_139)),
                                                      v_punpckhdq(*(Vec128 *)vector_133.m256i_i8, *(Vec128 *)&vector_133.m256i_u64[2]), 12);
                                        vector_126.m256i_i64[2] = 0;
                                        vector_126.m256i_i64[3] = 0;
                                        vector_148 = v256_pblendd(
                                            vector_147,
                                            v256_pblendd(v256_permd(vector_135, vector_142), v256_permd(vector_135, vector_140), 192), 240);
                                        *(Vec128 *)vector_135.m256i_i8 =
                                            v_pblendd(v_punpckhdq(*(Vec128 *)vector_139.m256i_i8, vector_143),
                                                      AS(Vec128, v256_permd((Vec256)vector_264, vector_133)), 12);
                                        vector_135.m256i_i64[2] = 0;
                                        vector_135.m256i_i64[3] = 0;
                                        vector_149 = v256_psllvd(vector_148, (Vec256)vector_250);
                                        vector_150 = v256_psllvd(v256_pblendd(vector_126,
                                                                              v256_pblendd(v256_permd((Vec256)vector_245, vector_142),
                                                                                           v256_permd((Vec256)vector_245, vector_140), 192),
                                                                              240),
                                                                 (Vec256)vector_250);
                                        vector_151 = v256_psllvd(v256_pblendd(vector_135,
                                                                              v256_pblendd(v256_permd((Vec256)vector_264, vector_142),
                                                                                           v256_permd((Vec256)vector_264, vector_140), 192),
                                                                              240),
                                                                 (Vec256)vector_250);
                                        vector_152 = v256_psllvd(vector_146, (Vec256)vector_250);
                                        vector_153 = v256_packusdw(
                                            v256_psrld(v256_paddd(vector_149, v256_psllvd((Vec256)vector_258, (Vec256)vector_254)), 16),
                                            v256_psrld(vector_149, 16));
                                        vector_154 = v256_packusdw(
                                            v256_psrld(v256_paddd(vector_152, v256_psllvd((Vec256)vector_262, (Vec256)vector_254)), 16),
                                            v256_psrld(vector_152, 16));
                                        vector_155 = v256_packusdw(
                                            v256_psrld(v256_paddd(vector_150, v256_psllvd(vector_144, (Vec256)vector_254)), 16),
                                            v256_psrld(vector_150, 16));
                                        vector_156 = v256_packusdw(
                                            v256_psrld(v256_paddd(vector_151, v256_psllvd(v256_pblendd(vector_128, vector_141, 240),
                                                                                          (Vec256)vector_254)),
                                                       16),
                                            v256_psrld(vector_151, 16));
                                        vector_157 = v256_permq(vector_155, 68);
                                        vector_158 = v256_permq(vector_155, 238);
                                        vector_159 = v256_permq(vector_156, 68);
                                        vector_160 = v256_permq(vector_156, 238);
                                        vector_161 = v256_pblendd(v256_pshufb(vector_159, (Vec256)audio_decode_block_aebc00),
                                                                  v256_pshufb(vector_157, (Vec256)audio_decode_block_ae8b00), 136);
                                        vector_162 = v256_pblendd(v256_pshufb(vector_159, (Vec256)audio_decode_block_aed800),
                                                                  v256_pshufb(vector_157, (Vec256)audio_decode_block_aea2c0), 136);
                                        *(Vec128 *)vector_139.m256i_i8 =
                                            v_punpckldq(v_pshufb(*(Vec128 *)vector_154.m256i_i8, (Vec128)audio_decode_block_ab83b0),
                                                        v_pshufb(*(Vec128 *)vector_153.m256i_i8, (Vec128)audio_decode_block_ab83b0));
                                        vector_139.m256i_i64[2] = 0;
                                        vector_139.m256i_i64[3] = 0;
                                        *(Vec128 *)vector_159.m256i_i8 =
                                            v_punpckldq(v_pshufb(*(Vec128 *)vector_154.m256i_i8, (Vec128)audio_decode_block_ab6130),
                                                        v_pshufb(*(Vec128 *)vector_153.m256i_i8, (Vec128)audio_decode_block_ab6130));
                                        vector_159.m256i_i64[2] = 0;
                                        vector_159.m256i_i64[3] = 0;
                                        pointer_3[value_76 / 0x20 + 1] = (Vec256)v256_pblendd(v256_permq(vector_139, 212), vector_161, 204);
                                        pointer_3[value_76 / 0x20] = (Vec256)v256_pblendd(v256_permq(vector_159, 212), vector_162, 204);
                                        pointer_3[value_76 / 0x20 + 2] = (Vec256)v256_pblendd(
                                            v256_permq(v256_pblendd(v256_pshufb(vector_154, (Vec256)audio_decode_block_aebc20),
                                                                    v256_pshufb(vector_153, (Vec256)audio_decode_block_aebc20), 170),
                                                       246),
                                            v256_pblendd(v256_pshufb(vector_160, (Vec256)audio_decode_block_aed800),
                                                         v256_pshufb(vector_158, (Vec256)audio_decode_block_aea2c0), 136),
                                            204);
                                        pointer_3[value_76 / 0x20 + 3] = (Vec256)v256_pblendd(
                                            v256_permq(v256_pblendd(v256_pshufb(vector_154, (Vec256)audio_decode_block_aeb120),
                                                                    v256_pshufb(vector_153, (Vec256)audio_decode_block_aeb120), 170),
                                                       246),
                                            v256_pblendd(v256_pshufb(vector_160, (Vec256)audio_decode_block_aebc00),
                                                         v256_pshufb(vector_158, (Vec256)audio_decode_block_ae8b00), 136),
                                            204);
                                        value_76 += 128LL;
                                    } while (value_7 >> 5 << 7 != value_76);
                                    vector_1 = (Vec128)audio_decode_block_ab7b50;
                                    vector_7.m128i_i32[0] = value_137;
                                    vector_6.m128i_i32[0] = value_142;
                                    LOW32(value_42) = value_137;
                                    if (value_43 != value_44) {
                                    LABEL_105:
                                        vector_7.m128i_i32[1] = vector_7.m128i_i32[0];
                                        vector_7.m128i_i32[2] = vector_7.m128i_i32[0];
                                        vector_7.m128i_i32[3] = vector_7.m128i_i32[0];
                                        vector_6.m128i_i32[1] = vector_6.m128i_i32[0];
                                        vector_6.m128i_i32[2] = vector_6.m128i_i32[0];
                                        vector_6.m128i_i32[3] = vector_6.m128i_i32[0];
                                        value_77 = value_43 - value_44;
                                        value_78 = 4 * value_44;
                                        do {
                                            vector_163 = v_psllvd(*(Vec128 *)(value_24 + value_78 * 4), vector_6);
                                            vector_164 = v_paddd(vector_163, v_psllvd(*(Vec128 *)(value_23 + value_78 * 4), vector_7));
                                            *(Vec128 *)vector_165.m256i_i8 = v_punpckldq(vector_164, vector_163);
                                            *(Vec128 *)&vector_165.m256i_u64[2] = v_punpckhdq(vector_164, vector_163);
                                            vector_166 = v256_psrld(vector_165, 16);
                                            *(Vec128 *)&pointer_3->m256_f32[value_78] =
                                                v_packusdw(*(Vec128 *)vector_166.m256i_i8, *(Vec128 *)&vector_166.m256i_u64[2]);
                                            value_78 += 4;
                                            --value_77;
                                        } while (value_77);
                                    }
                                }
                                value_79 = value_142;
                                value_80 = (uint32)value_7 & 0xFFFFFFFC;
                                if (value_80 != value_7) {
                                    value_81 = value_80 | 1;
                                    if (value_7 > (value_80 | 1))
                                        value_81 = value_7;
                                    value_82 = value_81 - value_80;
                                    if (value_82 < 8)
                                        goto LABEL_198;
                                    value_83 = 16 * value_43;
                                    value_84 = value_42;
                                    text_3 = (char *)pointer_3 + value_83;
                                    value_85 = value_83 + 4 * value_9;
                                    value_42 = value_82 & 0xFFFFFFFFFFFFFFF8LL;
                                    value_80 += value_82 & 0xFFFFFFFFFFFFFFF8LL;
                                    value_86 = value_85 + value_22;
                                    vector_167.m256i_i32[0] = value_84;
                                    vector_167.m256i_i32[1] = value_84;
                                    vector_167.m256i_i32[2] = value_84;
                                    vector_167.m256i_i32[3] = value_84;
                                    vector_167.m256i_i32[4] = value_84;
                                    vector_167.m256i_i32[5] = value_84;
                                    vector_167.m256i_i32[6] = value_84;
                                    vector_167.m256i_i32[7] = value_84;
                                    value_87 = value_85 + value_136;
                                    value_88 = 0;
                                    vector_168.m256i_i32[0] = value_142;
                                    vector_168.m256i_i32[1] = value_142;
                                    vector_168.m256i_i32[2] = value_142;
                                    vector_168.m256i_i32[3] = value_142;
                                    vector_168.m256i_i32[4] = value_142;
                                    vector_168.m256i_i32[5] = value_142;
                                    vector_168.m256i_i32[6] = value_142;
                                    vector_168.m256i_i32[7] = value_142;
                                    do {
                                        vector_169 = v256_psllvd(*(Vec256 *)(value_87 + 4 * value_88), vector_168);
                                        *(Vec256 *)&text_3[4 * value_88] = v256_pblendw(
                                            v256_psrld(
                                                v256_paddd(vector_169, v256_psllvd(*(Vec256 *)(value_86 + 4 * value_88), vector_167)), 16),
                                            vector_169, 170);
                                        value_88 += 8;
                                    } while (value_42 != value_88);
                                    value_79 = value_142;
                                    value_89 = value_82 == value_42;
                                    LOW8(value_42) = value_137;
                                    if (!value_89) {
                                    LABEL_198:
                                        do {
                                            value_90 = *(uint32 *)(value_24 + 4 * value_80) << value_79;
                                            LOW16(pointer_3->m256_f32[value_80]) =
                                                (uint32)(value_90 + (*(uint32 *)(value_23 + 4 * value_80) << value_42)) >> 16;
                                            HIGH16(pointer_3->m256_f32[value_80++]) = HIGH16(value_90);
                                        } while (value_80 < value_7);
                                    }
                                }
                                break;
                            }
                            value_35 = value_20 + AT(uint8, value_2, 121);
                            if (value_35 > 0x1F)
                                goto LABEL_192;
                            if (value_7 < 4) {
                                value_36 = 0;
                                goto LABEL_146;
                            }
                            vector_123.m128i_i32[0] = value_20 + AT(uint8, value_2, 121);
                            if (value_7 < 0x20) {
                                value_36 = 0;
                            LABEL_134:
                                value_108 = value_36;
                                vector_123.m128i_i32[1] = value_35;
                                vector_123.m128i_i32[2] = value_35;
                                vector_123.m128i_i32[3] = value_35;
                                value_36 = (uint32)value_7 & 0xFFFFFFFC;
                                do {
                                    *(Vec128 *)&pointer_3->m256_f32[value_108] =
                                        v_pshufb(v_psllvd(*(Vec128 *)(value_24 + 4 * value_108), vector_123), vector_1);
                                    value_108 += 4;
                                } while (value_36 != value_108);
                                goto LABEL_145;
                            }
                            vector_216.m256i_i32[0] = value_20 + AT(uint8, value_2, 121);
                            vector_216.m256i_i32[1] = vector_216.m256i_i32[0];
                            vector_216.m256i_i32[2] = vector_216.m256i_i32[0];
                            vector_216.m256i_i32[3] = vector_216.m256i_i32[0];
                            vector_216.m256i_i32[4] = vector_216.m256i_i32[0];
                            vector_216.m256i_i32[5] = vector_216.m256i_i32[0];
                            vector_216.m256i_i32[6] = vector_216.m256i_i32[0];
                            vector_216.m256i_i32[7] = vector_216.m256i_i32[0];
                            value_36 = (uint32)value_7 & 0xFFFFFFE0;
                            value_106 = value_136 + 4 * value_9 + 96;
                            value_107 = 0;
                            do {
                                vector_217 = *(Vec256 *)(value_106 + value_107 - 64);
                                vector_218 = *(Vec256 *)(value_106 + value_107 - 32);
                                vector_219 = AT(Vec256, value_106, value_107);
                                vector_220 = v256_psllvd(*(Vec256 *)(value_106 + value_107 - 96), vector_216);
                                pointer_3[value_107 / 0x20] = (Vec256)v256_pblendw(v256_psrld(vector_220, 16), vector_220, 170);
                                vector_221 = v256_psllvd(vector_217, vector_216);
                                pointer_3[value_107 / 0x20 + 1] = (Vec256)v256_pblendw(v256_psrld(vector_221, 16), vector_221, 170);
                                vector_222 = v256_psllvd(vector_218, vector_216);
                                pointer_3[value_107 / 0x20 + 2] = (Vec256)v256_pblendw(v256_psrld(vector_222, 16), vector_222, 170);
                                vector_223 = v256_psllvd(vector_219, vector_216);
                                pointer_3[value_107 / 0x20 + 3] = (Vec256)v256_pblendw(v256_psrld(vector_223, 16), vector_223, 170);
                                value_107 += 128LL;
                            } while (value_7 >> 5 << 7 != value_107);
                            if (value_7 != value_36) {
                                if ((value_7 & 0x1C) != 0)
                                    goto LABEL_134;
                                do {
                                LABEL_146:
                                    value_113 = *(uint32 *)(value_24 + 4 * value_36) << value_35 >> 16;
                                    LOW16(pointer_3->m256_f32[value_36]) = value_113;
                                    HIGH16(pointer_3->m256_f32[value_36++]) = value_113;
                                LABEL_145:;
                                } while (value_7 != value_36);
                            }
                            break;
                        case 10:
                            value_37 = value_7 >> 2;
                            if (!(value_7 >> 2))
                                goto LABEL_74;
                            value_38 = value_20 - 1;
                            vector_4.m128i_i32[0] = AT(uint8, value_2, 105);
                            vector_5.m128i_i32[0] = AT(uint8, value_2, 121);
                            if (value_7 < 0x20) {
                                value_39 = 0;
                            LABEL_72:
                                vector_67.m256i_i32[0] = value_38;
                                vector_67.m256i_i32[1] = value_38;
                                vector_67.m256i_i32[2] = value_38;
                                vector_67.m256i_i32[3] = value_38;
                                vector_67.m256i_i32[4] = value_38;
                                vector_67.m256i_i32[5] = value_38;
                                vector_67.m256i_i32[6] = value_38;
                                vector_67.m256i_i32[7] = value_38;
                                vector_4.m128i_i32[1] = vector_4.m128i_i32[0];
                                vector_4.m128i_i32[2] = vector_4.m128i_i32[0];
                                vector_4.m128i_i32[3] = vector_4.m128i_i32[0];
                                vector_5.m128i_i32[1] = vector_5.m128i_i32[0];
                                vector_5.m128i_i32[2] = vector_5.m128i_i32[0];
                                vector_5.m128i_i32[3] = vector_5.m128i_i32[0];
                                value_49 = value_37 - value_39;
                                value_50 = 4 * value_39;
                                do {
                                    LOW32(wide_31) = 1;
                                    DWORD1(wide_31) = 1;
                                    DWORD2(wide_31) = 1;
                                    HIGH32(wide_31) = 1;
                                    vector_68 = v_psllvd(*(Vec128 *)(value_23 + value_50 * 4), vector_4);
                                    *(Vec128 *)vector_69.m256i_i8 = v_psllvd(*(Vec128 *)(value_24 + value_50 * 4), vector_5);
                                    vector_69.m256i_i64[2] = 0;
                                    vector_69.m256i_i64[3] = 0;
                                    *(uint128 *)vector_70.m256i_i8 =
                                        *(uint128 *)vector_69.m256i_i8 & wide_31 | *(uint128 *)&PUT_DOWN(v_paddd(vector_68, vector_68));
                                    vector_70.m256i_i64[2] = 0;
                                    vector_70.m256i_i64[3] = 0;
                                    vector_71 = v256_pshufd(v256_permq(vector_69, 216), 80);
                                    vector_72 = v256_pshufd(v256_permq(vector_70, 216), 80);
                                    vector_73 = v256_psrld(
                                        v256_psllvd(v256_pblendd(v256_paddd(vector_72, vector_71), v256_psubd(vector_72, vector_71), 170),
                                                    vector_67),
                                        16);
                                    *(Vec128 *)&pointer_3->m256_f32[value_50] =
                                        v_packusdw(*(Vec128 *)vector_73.m256i_i8, *(Vec128 *)&vector_73.m256i_u64[2]);
                                    value_50 += 4;
                                    --value_49;
                                } while (value_49);
                                goto LABEL_74;
                            }
                            value_140 = AT(uint8, value_2, 105);
                            LOW32(wide_9) = value_140;
                            DWORD1(wide_9) = value_140;
                            DWORD2(wide_9) = value_140;
                            HIGH32(wide_9) = value_140;
                            LOW32(wide_10) = value_140;
                            DWORD1(wide_10) = value_140;
                            DWORD2(wide_10) = value_140;
                            HIGH32(wide_10) = value_140;
                            LOW32(wide_11) = AT(uint8, value_2, 121);
                            DWORD1(wide_11) = wide_11;
                            DWORD2(wide_11) = wide_11;
                            HIGH32(wide_11) = wide_11;
                            LOW32(wide_12) = wide_11;
                            DWORD1(wide_12) = wide_11;
                            DWORD2(wide_12) = wide_11;
                            HIGH32(wide_12) = wide_11;
                            value_139 = wide_11;
                            LOW32(wide_13) = value_20 - 1;
                            DWORD1(wide_13) = value_20 - 1;
                            DWORD2(wide_13) = value_20 - 1;
                            HIGH32(wide_13) = value_20 - 1;
                            LOW32(wide_14) = value_20 - 1;
                            DWORD1(wide_14) = value_20 - 1;
                            DWORD2(wide_14) = value_20 - 1;
                            HIGH32(wide_14) = value_20 - 1;
                            value_48 = 0;
                            value_39 = (value_7 >> 2) & 0x3FFFFFF8;
                            *(uint128 *)vector_248.m256_f32 = wide_9;
                            *(uint128 *)&vector_248.m256_f32[4] = wide_10;
                            *(uint128 *)vector_246.m256_f32 = wide_11;
                            *(uint128 *)&vector_246.m256_f32[4] = wide_12;
                            *(uint128 *)vector_247.m256_f32 = wide_13;
                            *(uint128 *)&vector_247.m256_f32[4] = wide_14;
                            do {
                                vector_10 = *(Vec256 *)(value_23 + value_48 + 64);
                                vector_11 = *(Vec256 *)(value_23 + value_48 + 96);
                                vector_12 = *(Vec256 *)(value_23 + value_48 + 32);
                                vector_13 = AT(Vec128, value_23, value_48);
                                vector_14 = *(Vec128 *)(value_23 + value_48 + 16);
                                *(Vec128 *)vector_15.m256i_i8 = vector_13;
                                *(Vec128 *)&vector_15.m256i_u64[2] = vector_14;
                                vector_16 = *(Vec128 *)&vector_12.m256i_u64[2];
                                *(Vec128 *)vector_17.m256i_i8 =
                                    v_pblendd(v_punpckldq(vector_13, vector_14), AS(Vec128, v256_permd((Vec256)vector_266, vector_12)), 12);
                                vector_17.m256i_i64[2] = 0;
                                vector_17.m256i_i64[3] = 0;
                                vector_260 = (Vec256)v256_pblendd(
                                    vector_17,
                                    v256_pblendd(v256_permd((Vec256)vector_266, vector_10), v256_permd((Vec256)vector_266, vector_11), 192),
                                    240);
                                vector_18 = *(Vec128 *)vector_12.m256i_i8;
                                *(Vec128 *)vector_19.m256i_i8 =
                                    v_pblendd(AS(Vec128, v256_permd((Vec256)vector_265, vector_15)),
                                              v_punpckldq(*(Vec128 *)vector_12.m256i_i8, *(Vec128 *)&vector_12.m256i_u64[2]), 12);
                                vector_19.m256i_i64[2] = 0;
                                vector_19.m256i_i64[3] = 0;
                                vector_252 = (Vec256)v256_pblendd(
                                    vector_19,
                                    v256_pblendd(v256_permd((Vec256)vector_265, vector_10), v256_permd((Vec256)vector_265, vector_11), 192),
                                    240);
                                *(Vec128 *)vector_20.m256i_i8 =
                                    v_pblendd(v_punpckhdq(vector_13, vector_14), AS(Vec128, v256_permd((Vec256)vector_264, vector_12)), 12);
                                vector_20.m256i_i64[2] = 0;
                                vector_20.m256i_i64[3] = 0;
                                vector_21 = v256_pblendd(
                                    vector_20,
                                    v256_pblendd(v256_permd((Vec256)vector_264, vector_10), v256_permd((Vec256)vector_264, vector_11), 192),
                                    240);
                                vector_22 = v256_permd((Vec256)vector_245, vector_11);
                                vector_23 = v256_permd((Vec256)vector_245, vector_10);
                                vector_24 = *(Vec256 *)(value_24 + value_48 + 64);
                                vector_25 = AT(Vec256, value_24, value_48);
                                vector_26 = v256_pblendd(vector_23, vector_22, 192);
                                vector_27 = v_punpckhdq(vector_18, vector_16);
                                vector_28 = *(Vec128 *)(value_24 + value_48 + 32);
                                *(Vec128 *)vector_23.m256i_i8 =
                                    v_pblendd(AS(Vec128, v256_permd((Vec256)vector_245, vector_15)), vector_27, 12);
                                vector_23.m256i_i64[2] = 0;
                                vector_23.m256i_i64[3] = 0;
                                *(Vec128 *)vector_15.m256i_i8 = vector_28;
                                *(uint128 *)&vector_15.m256i_u64[2] = *(uint128 *)(value_24 + value_48 + 48);
                                vector_256 = (Vec256)v256_pblendd(vector_23, vector_26, 240);
                                vector_29 = *(Vec256 *)(value_24 + value_48 + 96);
                                *(Vec128 *)vector_26.m256i_i8 =
                                    v_pblendd(v_punpckldq(*(Vec128 *)vector_25.m256i_i8, *(Vec128 *)&vector_25.m256i_u64[2]),
                                              AS(Vec128, v256_permd((Vec256)vector_266, vector_15)), 12);
                                vector_26.m256i_i64[2] = 0;
                                vector_26.m256i_i64[3] = 0;
                                vector_30 = v256_pblendd(
                                    vector_26,
                                    v256_pblendd(v256_permd((Vec256)vector_266, vector_24), v256_permd((Vec256)vector_266, vector_29), 192),
                                    240);
                                *(Vec128 *)vector_31.m256i_i8 = v_pblendd(AS(Vec128, v256_permd((Vec256)vector_265, vector_25)),
                                                                          v_punpckldq(vector_28, *(Vec128 *)&vector_15.m256i_u64[2]), 12);
                                vector_31.m256i_i64[2] = 0;
                                vector_31.m256i_i64[3] = 0;
                                vector_32 = v256_pblendd(
                                    vector_31,
                                    v256_pblendd(v256_permd((Vec256)vector_265, vector_24), v256_permd((Vec256)vector_265, vector_29), 192),
                                    240);
                                *(Vec128 *)vector_19.m256i_i8 =
                                    v_pblendd(v_punpckhdq(*(Vec128 *)vector_25.m256i_i8, *(Vec128 *)&vector_25.m256i_u64[2]),
                                              AS(Vec128, v256_permd((Vec256)vector_264, vector_15)), 12);
                                vector_19.m256i_i64[2] = 0;
                                vector_19.m256i_i64[3] = 0;
                                vector_33 = v256_pblendd(
                                    vector_19,
                                    v256_pblendd(v256_permd((Vec256)vector_264, vector_24), v256_permd((Vec256)vector_264, vector_29), 192),
                                    240);
                                *(Vec128 *)vector_31.m256i_i8 = v_pblendd(AS(Vec128, v256_permd((Vec256)vector_245, vector_25)),
                                                                          v_punpckhdq(vector_28, *(Vec128 *)&vector_15.m256i_u64[2]), 12);
                                vector_31.m256i_i64[2] = 0;
                                vector_31.m256i_i64[3] = 0;
                                vector_34 = v256_pblendd(
                                    vector_31,
                                    v256_pblendd(v256_permd((Vec256)vector_245, vector_24), v256_permd((Vec256)vector_245, vector_29), 192),
                                    240);
                                vector_35 = v256_psllvd((Vec256)vector_260, (Vec256)vector_248);
                                vector_36 = v256_psllvd(vector_21, (Vec256)vector_248);
                                vector_37 = v256_paddd(vector_35, vector_35);
                                vector_35.m256i_i32[0] = 1;
                                vector_35.m256i_i32[1] = 1;
                                vector_35.m256i_i32[2] = 1;
                                vector_35.m256i_i32[3] = 1;
                                vector_35.m256i_i32[4] = 1;
                                vector_35.m256i_i32[5] = 1;
                                vector_35.m256i_i32[6] = 1;
                                vector_35.m256i_i32[7] = 1;
                                vector_38 = v256_paddd(vector_36, vector_36);
                                vector_39 = v256_psllvd((Vec256)vector_252, (Vec256)vector_248);
                                vector_40 = v256_paddd(vector_39, vector_39);
                                vector_41 = v256_psllvd(vector_30, (Vec256)vector_246);
                                vector_42 = v256_psllvd(vector_32, (Vec256)vector_246);
                                vector_43 = v256_psllvd(vector_33, (Vec256)vector_246);
                                vector_44 = v256_psllvd(vector_34, (Vec256)vector_246);
                                vector_45 = (Vec256)vector_247;
                                vector_46 = v256_psllvd((Vec256)vector_256, (Vec256)vector_248);
                                *(uint64 *)&wide_15 = vector_41.m256i_i64[0] & vector_35.m256i_i64[0];
                                *((uint64 *)&wide_15 + 1) = vector_41.m256i_i64[1] & vector_35.m256i_i64[1];
                                *(uint64 *)&wide_16 = vector_41.m256i_i64[2] & vector_35.m256i_i64[2];
                                *((uint64 *)&wide_16 + 1) = vector_41.m256i_i64[3] & vector_35.m256i_i64[3];
                                *(uint128 *)vector_25.m256i_i8 = wide_15;
                                *(uint128 *)&vector_25.m256i_u64[2] = wide_16;
                                *(uint64 *)&wide_17 = vector_41.m256i_i64[0] & vector_35.m256i_i64[0] | vector_37.m256i_i64[0];
                                *((uint64 *)&wide_17 + 1) = vector_25.m256i_i64[1] | vector_37.m256i_i64[1];
                                *(uint64 *)&wide_18 = vector_41.m256i_i64[2] & vector_35.m256i_i64[2] | vector_37.m256i_i64[2];
                                *((uint64 *)&wide_18 + 1) = vector_25.m256i_i64[3] | vector_37.m256i_i64[3];
                                *(uint128 *)vector_37.m256i_i8 = wide_17;
                                *(uint128 *)&vector_37.m256i_u64[2] = wide_18;
                                *(uint64 *)&wide_19 = vector_42.m256i_i64[0] & vector_35.m256i_i64[0];
                                *((uint64 *)&wide_19 + 1) = vector_42.m256i_i64[1] & vector_35.m256i_i64[1];
                                *(uint64 *)&wide_20 = vector_42.m256i_i64[2] & vector_35.m256i_i64[2];
                                *((uint64 *)&wide_20 + 1) = vector_42.m256i_i64[3] & vector_35.m256i_i64[3];
                                *(uint128 *)vector_25.m256i_i8 = wide_19;
                                *(uint128 *)&vector_25.m256i_u64[2] = wide_20;
                                *(uint64 *)&wide_21 = vector_42.m256i_i64[0] & vector_35.m256i_i64[0] | vector_40.m256i_i64[0];
                                *((uint64 *)&wide_21 + 1) = vector_25.m256i_i64[1] | vector_40.m256i_i64[1];
                                *(uint64 *)&wide_22 = vector_42.m256i_i64[2] & vector_35.m256i_i64[2] | vector_40.m256i_i64[2];
                                *((uint64 *)&wide_22 + 1) = vector_25.m256i_i64[3] | vector_40.m256i_i64[3];
                                *(uint128 *)vector_40.m256i_i8 = wide_21;
                                *(uint128 *)&vector_40.m256i_u64[2] = wide_22;
                                *(uint64 *)&wide_23 = vector_43.m256i_i64[0] & vector_35.m256i_i64[0];
                                *((uint64 *)&wide_23 + 1) = vector_43.m256i_i64[1] & vector_35.m256i_i64[1];
                                *(uint64 *)&wide_24 = vector_43.m256i_i64[2] & vector_35.m256i_i64[2];
                                *((uint64 *)&wide_24 + 1) = vector_43.m256i_i64[3] & vector_35.m256i_i64[3];
                                *(uint128 *)vector_25.m256i_i8 = wide_23;
                                *(uint128 *)&vector_25.m256i_u64[2] = wide_24;
                                *(uint64 *)&wide_25 = vector_44.m256i_i64[0] & vector_35.m256i_i64[0];
                                *((uint64 *)&wide_25 + 1) = vector_44.m256i_i64[1] & vector_35.m256i_i64[1];
                                *(uint64 *)&wide_26 = vector_44.m256i_i64[2] & vector_35.m256i_i64[2];
                                *((uint64 *)&wide_26 + 1) = vector_44.m256i_i64[3] & vector_35.m256i_i64[3];
                                *(uint128 *)vector_35.m256i_i8 = wide_25;
                                *(uint128 *)&vector_35.m256i_u64[2] = wide_26;
                                vector_47 = v256_paddd(vector_46, vector_46);
                                *(uint64 *)&wide_27 = wide_23 | vector_38.m256i_i64[0];
                                *((uint64 *)&wide_27 + 1) = vector_25.m256i_i64[1] | vector_38.m256i_i64[1];
                                *(uint64 *)&wide_28 = wide_24 | vector_38.m256i_i64[2];
                                *((uint64 *)&wide_28 + 1) = vector_25.m256i_i64[3] | vector_38.m256i_i64[3];
                                *(uint128 *)vector_38.m256i_i8 = wide_27;
                                *(uint128 *)&vector_38.m256i_u64[2] = wide_28;
                                *(uint64 *)&wide_29 = wide_25 | vector_47.m256i_i64[0];
                                *((uint64 *)&wide_29 + 1) = vector_35.m256i_i64[1] | vector_47.m256i_i64[1];
                                *(uint64 *)&wide_30 = wide_26 | vector_47.m256i_i64[2];
                                *((uint64 *)&wide_30 + 1) = vector_35.m256i_i64[3] | vector_47.m256i_i64[3];
                                *(uint128 *)vector_35.m256i_i8 = wide_29;
                                *(uint128 *)&vector_35.m256i_u64[2] = wide_30;
                                vector_48 = v256_paddd(vector_37, vector_41);
                                vector_49 = v256_psubd(vector_37, vector_41);
                                vector_50 = v256_paddd(vector_40, vector_42);
                                vector_51 = v256_psubd(vector_40, vector_42);
                                vector_52 = v256_paddd(vector_38, vector_43);
                                vector_53 = v256_psubd(vector_38, vector_43);
                                vector_54 = v256_paddd(vector_35, vector_44);
                                vector_55 = v256_psllvd(v256_psubd(vector_35, vector_44), (Vec256)vector_247);
                                vector_56 = v256_packusdw(v256_psrld(v256_psllvd(vector_50, vector_45), 16),
                                                          v256_psrld(v256_psllvd(vector_51, vector_45), 16));
                                vector_57 = v256_packusdw(v256_psrld(v256_psllvd(vector_48, vector_45), 16),
                                                          v256_psrld(v256_psllvd(vector_49, vector_45), 16));
                                vector_58 = v256_packusdw(v256_psrld(v256_psllvd(vector_52, (Vec256)vector_247), 16),
                                                          v256_psrld(v256_psllvd(vector_53, (Vec256)vector_247), 16));
                                vector_59 =
                                    v256_packusdw(v256_psrld(v256_psllvd(vector_54, (Vec256)vector_247), 16), v256_psrld(vector_55, 16));
                                vector_60 = v256_permq(vector_59, 68);
                                vector_61 = v256_permq(vector_58, 68);
                                vector_62 = v256_permq(vector_58, 238);
                                vector_63 = v256_permq(vector_59, 238);
                                vector_64 = v256_pshufb(vector_60, (Vec256)audio_decode_block_ae8b00);
                                *(Vec128 *)vector_52.m256i_i8 =
                                    v_punpckldq(v_pshufb(*(Vec128 *)vector_57.m256i_i8, (Vec128)audio_decode_block_ab83b0),
                                                v_pshufb(*(Vec128 *)vector_56.m256i_i8, (Vec128)audio_decode_block_ab83b0));
                                vector_52.m256i_i64[2] = 0;
                                vector_52.m256i_i64[3] = 0;
                                vector_65 = v256_pblendd(v256_pshufb(vector_61, (Vec256)audio_decode_block_aed800),
                                                         v256_pshufb(vector_60, (Vec256)audio_decode_block_aea2c0), 136);
                                vector_66 = v256_pblendd(
                                    v256_permq(vector_52, 212),
                                    v256_pblendd(v256_pshufb(vector_61, (Vec256)audio_decode_block_aebc00), vector_64, 136), 204);
                                *(Vec128 *)vector_61.m256i_i8 =
                                    v_punpckldq(v_pshufb(*(Vec128 *)vector_57.m256i_i8, (Vec128)audio_decode_block_ab6130),
                                                v_pshufb(*(Vec128 *)vector_56.m256i_i8, (Vec128)audio_decode_block_ab6130));
                                vector_61.m256i_i64[2] = 0;
                                vector_61.m256i_i64[3] = 0;
                                pointer_3[value_48 / 0x20 + 1] = (Vec256)vector_66;
                                pointer_3[value_48 / 0x20] = (Vec256)v256_pblendd(v256_permq(vector_61, 212), vector_65, 204);
                                pointer_3[value_48 / 0x20 + 2] = (Vec256)v256_pblendd(
                                    v256_permq(v256_pblendd(v256_pshufb(vector_57, (Vec256)audio_decode_block_aebc20),
                                                            v256_pshufb(vector_56, (Vec256)audio_decode_block_aebc20), 170),
                                               246),
                                    v256_pblendd(v256_pshufb(vector_62, (Vec256)audio_decode_block_aed800),
                                                 v256_pshufb(vector_63, (Vec256)audio_decode_block_aea2c0), 136),
                                    204);
                                pointer_3[value_48 / 0x20 + 3] = (Vec256)v256_pblendd(
                                    v256_permq(v256_pblendd(v256_pshufb(vector_57, (Vec256)audio_decode_block_aeb120),
                                                            v256_pshufb(vector_56, (Vec256)audio_decode_block_aeb120), 170),
                                               246),
                                    v256_pblendd(v256_pshufb(vector_62, (Vec256)audio_decode_block_aebc00),
                                                 v256_pshufb(vector_63, (Vec256)audio_decode_block_ae8b00), 136),
                                    204);
                                value_48 += 128LL;
                            } while (value_7 >> 5 << 7 != value_48);
                            vector_1 = (Vec128)audio_decode_block_ab7b50;
                            vector_4.m128i_i32[0] = value_140;
                            vector_5.m128i_i32[0] = value_139;
                            value_38 = value_20 - 1;
                            value_37 = value_7 >> 2;
                            if (value_7 >> 2 != value_39)
                                goto LABEL_72;
                        LABEL_74:
                            value_51 = (uint32)value_7 & 0xFFFFFFFC;
                            if (value_51 == value_7)
                                break;
                            value_52 = AT(uint8, value_2, 105);
                            value_53 = value_51 | 1;
                            if (value_7 > (value_51 | 1))
                                value_53 = value_7;
                            value_54 = value_53 - value_51;
                            if (value_54 < 8) {
                                value_55 = AT(uint8, value_2, 121);
                                do {
                                LABEL_96:
                                    value_74 = *(uint32 *)(value_24 + 4 * value_51) << value_55;
                                    value_75 = (value_74 & 1) + 2 * (*(uint32 *)(value_23 + 4 * value_51) << value_52);
                                    LOW16(pointer_3->m256_f32[value_51]) = (uint32)((value_75 + value_74) >> 1 << value_20) >> 16;
                                    HIGH16(pointer_3->m256_f32[value_51++]) = (uint32)((value_75 - value_74) >> 1 << value_20) >> 16;
                                } while (value_51 < value_7);
                                break;
                            }
                            value_68 = 16 * value_37;
                            value_146 = AT(uint8, value_2, 105);
                            value_145 = AT(uint8, value_2, 121);
                            value_144 = value_54;
                            value_69 = value_54 & 0xFFFFFFFFFFFFFFF8LL;
                            value_70 = value_68 + 4 * value_9;
                            text_2 = (char *)pointer_3 + value_68;
                            value_51 += value_69;
                            vector_117.m256i_i32[0] = value_146;
                            vector_117.m256i_i32[1] = value_146;
                            vector_117.m256i_i32[2] = value_146;
                            vector_117.m256i_i32[3] = value_146;
                            vector_117.m256i_i32[4] = value_146;
                            vector_117.m256i_i32[5] = value_146;
                            vector_117.m256i_i32[6] = value_146;
                            vector_117.m256i_i32[7] = value_146;
                            vector_118.m256i_i32[0] = value_145;
                            vector_118.m256i_i32[1] = value_145;
                            vector_118.m256i_i32[2] = value_145;
                            vector_118.m256i_i32[3] = value_145;
                            vector_118.m256i_i32[4] = value_145;
                            vector_118.m256i_i32[5] = value_145;
                            vector_118.m256i_i32[6] = value_145;
                            vector_118.m256i_i32[7] = value_145;
                            vector_119.m256i_i32[0] = value_20;
                            vector_119.m256i_i32[1] = value_20;
                            vector_119.m256i_i32[2] = value_20;
                            vector_119.m256i_i32[3] = value_20;
                            vector_119.m256i_i32[4] = value_20;
                            vector_119.m256i_i32[5] = value_20;
                            vector_119.m256i_i32[6] = value_20;
                            vector_119.m256i_i32[7] = value_20;
                            value_71 = value_70 + value_22;
                            value_72 = value_70 + value_136;
                            value_73 = 0;
                            do {
                                vector_120 = v256_psllvd(*(Vec256 *)(value_71 + 4 * value_73), vector_117);
                                vector_121 = v256_psllvd(*(Vec256 *)(value_72 + 4 * value_73), vector_118);
                                vector_122 = v256_paddd(vector_120, vector_120);
                                *(uint64 *)&wide_38 = vector_121.m256i_i64[0] & 0x100000001LL;
                                *((uint64 *)&wide_38 + 1) = vector_121.m256i_i64[1] & 0x100000001LL;
                                *(uint64 *)&wide_39 = vector_121.m256i_i64[2] & 0x100000001LL;
                                *((uint64 *)&wide_39 + 1) = vector_121.m256i_i64[3] & 0x100000001LL;
                                wide_36 = wide_38;
                                wide_37 = wide_39;
                                *(uint64 *)&wide_40 = vector_121.m256i_i64[0] & 0x100000001LL | vector_122.m256i_i64[0];
                                *((uint64 *)&wide_40 + 1) = *((uint64 *)&wide_36 + 1) | vector_122.m256i_i64[1];
                                *(uint64 *)&wide_41 = vector_121.m256i_i64[2] & 0x100000001LL | vector_122.m256i_i64[2];
                                *((uint64 *)&wide_41 + 1) = *((uint64 *)&wide_37 + 1) | vector_122.m256i_i64[3];
                                *(uint128 *)vector_122.m256i_i8 = wide_40;
                                *(uint128 *)&vector_122.m256i_u64[2] = wide_41;
                                *(Vec256 *)&text_2[4 * value_73] =
                                    v256_pblendw(v256_psrld(v256_psllvd(v256_psrad(v256_paddd(vector_122, vector_121), 1), vector_119), 16),
                                                 v256_psllvd(v256_psrad(v256_psubd(vector_122, vector_121), 1), vector_119), 170);
                                value_73 += 8;
                            } while (value_69 != value_73);
                            value_52 = value_146;
                            value_55 = value_145;
                            if (value_144 != value_69)
                                goto LABEL_96;
                            break;
                        default:
                            assert_fail("drflac_read_pcm_frames_s16__decode", "../tools/airplay_rx/../../vendor/dr_libs/dr_flac.h", 11565,
                                        "!\"Invalid stereo channel assignment\"");
                        }
                    } else {
                        value_30 = 1;
                        value_31 = (uint32)(2 * value_8);
                        if ((uint8)value_8 >= 2u)
                            value_30 = value_8;
                        pointer_6 = pointer_3;
                        value_32 = 0;
                        value_33 = (uint32)(2 * value_30);
                        do {
                            value_34 = 0;
                            do {
                                *(uint16 *)((char *)pointer_6->m256_f32 + value_34) =
                                    *(uint32 *)(*(uint64 *)(value_2 + 8 * value_34 + 112) + 4 * value_9 + 4 * value_32)
                                        << (value_20 + *(uint8 *)(value_2 + 8 * value_34 + 105)) >>
                                    16;
                                value_34 += 2;
                            } while (value_33 != value_34);
                            ++value_32;
                            pointer_6 = (Vec256 *)((char *)pointer_6 + value_31);
                        } while (value_32 != value_7);
                    }
                }
                value_141 += value_7;
                AT(uint64, value_2, 232) += value_7;
                value_4 = value_151 - value_7;
                pointer_3 = (Vec256 *)((char *)pointer_3 + 2 * value_7 * value_149);
                AT(uint32, value_2, 96) = value_150 - value_7;
                if (value_151 != value_7)
                    continue;
                break;
            }
        LABEL_149:
            if (value_141 <= 0)
                goto LABEL_164;
            value_114 = (int)value_3;
            value_115 = value_141 & 0x7FFFFFFF;
            if (value_135 == 1 && value_115 >= 0x10) {
                value_116 = 0;
                value_117 = value_141 & 0x7FFFFFF0;
                value_3 = value_117 + (int)value_3;
                value_118 = arg_1 + 4 * value_114;
                do {
                    vector_232 = *(Vec256 *)((char *)&vector_267 + 2 * value_116);
                    vector_233 = *(Vec256 *)((char *)&vector_267 + 2 * value_116 + value_147 * 2);
                    vector_234 = v256_punpckhwd(vector_232, vector_233);
                    vector_235 = v256_punpcklwd(vector_232, vector_233);
                    *(Vec256 *)(value_118 + 4 * value_116 + 32) = v256_perm2i128(vector_235, vector_234, 49);
                    *(Vec256 *)(value_118 + 4 * value_116) = v256_perm2i128(vector_235, vector_234, 32);
                    value_116 += 16;
                } while (value_117 != value_116);
                if ((uint32)value_115 == (uint32)value_117)
                    goto LABEL_4;
            } else {
                value_3 = (int)value_3;
                value_117 = 0;
            }
            value_119 = value_115 - value_117;
            pointer_7 = (uint16 *)((char *)&vector_267 + value_148 * value_117);
            do {
                *(uint16 *)(arg_1 + 4 * value_3) = *pointer_7;
                value_120 = pointer_7[value_147];
                pointer_7 = (uint16 *)((char *)pointer_7 + value_148);
                *(uint16 *)(arg_1 + 4 * value_3++ + 2) = value_120;
                --value_119;
            } while (value_119);
        LABEL_4:
            if ((uint32)value_141 < 0x100)
                goto LABEL_164;
        }
    }
    if (pointer_1[1] > 2) {
        LOW32(value_3) = 0;
        pointer_9 = (uint16 *)(pointer_1 + 6);
        while (1) {
            value_121 = (uint32)(arg_2 - value_3);
            if (arg_2 <= (int)value_3)
                goto LABEL_180;
            if ((int)value_121 >= 256)
                value_121 = 256;
            pcm_frames_s16 = drwav_read_pcm_frames_s16(pointer_9, value_121, &vector_267);
            if (pcm_frames_s16 <= 0) {
            LABEL_180:
                pointer_2 = pointer_1;
                goto LABEL_187;
            }
            value_122 = pointer_1[1];
            value_123 = (int)value_3;
            value_124 = pcm_frames_s16 & 0x7FFFFFFF;
            if (value_124 >= 0x20 && value_122 == 1) {
                value_125 = pcm_frames_s16 & 0x7FFFFFE0;
                value_3 = value_125 + (int)value_3;
                value_126 = arg_1 + 64 + 4 * value_123;
                value_127 = 0;
                do {
                    vector_236 = *(Vec256 *)((char *)&vector_267 + 2 * value_127);
                    vector_237 = *(Vec256 *)((char *)&vector_267 + 2 * value_127 + 2);
                    vector_238 = (Vec256)buffer_1[value_127 / 0x10];
                    vector_239 = *(Vec256 *)((char *)&buffer_1[value_127 / 0x10] + 2);
                    vector_240 = v256_punpckhwd(vector_236, vector_237);
                    vector_241 = v256_punpcklwd(vector_236, vector_237);
                    vector_242 = v256_perm2i128(vector_241, vector_240, 32);
                    *(Vec256 *)(value_126 + 4 * value_127 - 32) = v256_perm2i128(vector_241, vector_240, 49);
                    vector_243 = v256_punpckhwd(vector_238, vector_239);
                    vector_244 = v256_punpcklwd(vector_238, vector_239);
                    *(Vec256 *)(value_126 + 4 * value_127 - 64) = vector_242;
                    *(Vec256 *)(value_126 + 4 * value_127 + 32) = v256_perm2i128(vector_244, vector_243, 49);
                    *(Vec256 *)(value_126 + 4 * value_127) = v256_perm2i128(vector_244, vector_243, 32);
                    value_127 += 32LL;
                } while (value_125 != value_127);
                if ((uint32)value_124 == (uint32)value_125)
                    goto LABEL_166;
            } else {
                value_3 = (int)value_3;
                value_125 = 0;
            }
            value_128 = value_124 - value_125;
            value_129 = value_122 * (uint64)(uint32)(2 * value_125);
            value_130 = 2LL * value_122;
            pointer_8 = (int *)((char *)&vector_267 + value_129);
            do {
                value_131 = *pointer_8;
                pointer_8 = (int *)((char *)pointer_8 + value_130);
                *(uint32 *)(arg_1 + 4 * value_3++) = value_131;
                --value_128;
            } while (value_128);
        LABEL_166:
            if ((uint32)pcm_frames_s16 < 0x100)
                goto LABEL_180;
        }
    }
    if (value_1 == 1) {
        if (!*((uint64 *)pointer_1 + 2921)) {
            LOW32(value_3) = 0;
            goto LABEL_187;
        }
        pcm_frames_raw = drmp3_read_pcm_frames_raw((int64)(pointer_1 + 108), arg_2, arg_1);
    } else {
        pcm_frames_raw = drwav_read_pcm_frames_s16((uint16 *)pointer_1 + 12, arg_2, arg_1);
    }
    LOW32(value_3) = pcm_frames_raw;
    if (pointer_1[1] == 1 && pcm_frames_raw > 0) {
        value_132 = (pcm_frames_raw & 0x7FFFFFFF) + 1LL;
        do {
            value_133 = *(uint16 *)(arg_1 + 2 * value_132 - 4);
            *(uint16 *)(arg_1 + 4 * value_132 - 6) = value_133;
            *(uint16 *)(arg_1 + 4 * value_132 - 8) = value_133;
            value_134 = value_132-- == 1;
        } while (!value_134 && value_132 != 1);
    }
LABEL_187:
    result = (int)value_3;
    *((uint64 *)pointer_2 + 4102) += (int)value_3;
    return result;
}

// Seeks a song of any format to a frame. Careful: this C does not know where the original gets xmm0_8 from; the
// ELF uses the exact code.
int64 seek_song_decoder(int *song_decoder, uint64 arg_1) {
    double amount_1;
    int value_1, value_5, value_7;
    int64 result, malloc_thunk_2, value_6;
    uint64 value_2, value_3;
    uint32 value_4;
    int buffer_1[5];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    value_1 = *song_decoder;
    if (*song_decoder == 3) {
        result = drwav_seek_to_pcm_frame((int64)(song_decoder + 6), arg_1);
        if (!(uint32)result)
            return result;
        goto LABEL_11;
    }
    if (value_1 == 2) {
        result = drflac_seek_to_pcm_frame(*((uint64 *)song_decoder + 1), arg_1, amount_1);
        if (!(uint32)result)
            return result;
        goto LABEL_11;
    }
    if (value_1 != 1) {
        result = stb_vorbis_seek(*((uint64 *)song_decoder + 2), (uint32)arg_1);
        if (!(uint32)result)
            return result;
    LABEL_11:
        *((uint64 *)song_decoder + 4102) = arg_1;
        return result;
    }
    if (arg_1 < *((uint64 *)song_decoder + 4102) && !*((uint64 *)song_decoder + 4101)) {
        value_2 = *((uint64 *)song_decoder + 4103);
        value_3 = 10LL * song_decoder[8208];
        if ((value_3 | value_2) >> 32)
            value_2 /= value_3;
        else
            LOW32(value_2) = (uint32)value_2 / (uint32)value_3;
        value_4 = value_2 + 1;
        value_5 = 2048;
        if (value_4 < 0x800)
            value_5 = value_4;
        buffer_1[0] = value_5;
        malloc_thunk_2 = malloc_thunk((uint32)(24 * value_5));
        *((uint64 *)song_decoder + 4101) = malloc_thunk_2;
        if (malloc_thunk_2 && (uint32)drmp3_calculate_seek_points(song_decoder + 108, buffer_1, malloc_thunk_2)) {
            value_6 = 0;
            value_7 = buffer_1[0];
            if (!*((uint64 *)song_decoder + 4101))
                value_7 = 0;
            if (buffer_1[0])
                value_6 = *((uint64 *)song_decoder + 4101);
            song_decoder[8178] = value_7;
            *((uint64 *)song_decoder + 4088) = value_6;
        }
    }
    result = drmp3_seek_to_pcm_frame((int64)(song_decoder + 108), arg_1);
    if ((uint32)result)
        goto LABEL_11;
    return result;
}

// Decodes an audio packet, resamples it and hands it to the caller.
int64 decode_audio_packet(uint64 **pointer_1) {
    int value_1, value_2, value_4, value_6;
    int64 value_3, value_7, value_8, value_9, value_12, value_13, value_14, value_15;
    uint32 value_5, value_10, value_11, value_18;
    bool value_16;
    int value_17;
    uint64 *pointer_2;
    uint64 **pointer_3;
    uint64 *pointer_4;
    uint64 *realloc_thunk_2;
    uint64 *pointer_5;
    char *text_1;
    uint64 *pointer_6;
    char *text_2;
    uint64 *pointer_7;
    uint64 *pointer_8;
    uint64 *pointer_9;
    void (*value_19)(char *, ...);
    int value_20;
    int128 wide_1;
    int64 value_21;
    uint64 *pointer_10;
    int value_22;

    value_1 = ((long (*)())sub_1FBC60)(pointer_1[5]);
    if (value_1 < 0) {
        value_18 = *((uint32 *)pointer_1 + 2133);
        *((uint32 *)pointer_1 + 2133) = value_18 + 1;
        value_19 = (void (*)(char *, ...))ffmpeg_log_function;
        if (value_18 < 5 && ffmpeg_log_function != 0) {
            value_20 = value_1;
            sub_830E80((uint32)value_1, media_decoder_error_text, 80);
            value_19("dec: audio send_packet: %d (%s)", value_20, media_decoder_error_text);
            return 0;
        }
        return 0;
    }
    pointer_2 = pointer_1[10];
    if ((uint32)library_1f9160(pointer_1[5], pointer_2))
        return 0;
    pointer_3 = pointer_1 + 1044;
    value_2 = (uint32)pointer_2 + 384;
    while (1) {
        ++*((uint32 *)pointer_1 + 2132);
        if (!__OFSUB__(0, pointer_2[17])) {
            value_3 = *((uint32 *)pointer_2 + 28);
            if ((int)value_3 > 0) {
                value_4 = *((uint32 *)pointer_2 + 45);
                if (value_4 > 0)
                    break;
            }
        }
        sub_832760(pointer_2);
    LABEL_5:
        if ((uint32)library_1f9160(pointer_1[5], pointer_2))
            return 0;
    }
    pointer_4 = *pointer_3;
    if (!*pointer_3 || *((uint32 *)pointer_1 + 2090) != value_4 || *((uint32 *)pointer_1 + 2091) != *((uint32 *)pointer_2 + 29) ||
        *((uint32 *)pointer_1 + 2092) != *((uint32 *)pointer_2 + 97)) {
        sub_80B9AF(pointer_3);
        value_21 = 0;
        wide_1 = audio_decode_block_34842a8;
        if ((int)sub_80B7A0((uint32)pointer_3, (uint32)&wide_1, 1, 48000, value_2, *((uint32 *)pointer_2 + 29), *((uint32 *)pointer_2 + 45),
                            0, 0) < 0 ||
            (int)sub_80BCB5(*pointer_3) < 0) {
            sub_80B9AF(pointer_3);
            sub_832760(pointer_2);
            value_10 = *((uint32 *)pointer_1 + 2134);
            *((uint32 *)pointer_1 + 2134) = value_10 + 1;
            if (value_10 < 3 && ffmpeg_log_function != 0)
                ffmpeg_log_function("dec: swr init FAILED (rate %d fmt %d ch %d)", *((uint32 *)pointer_1 + 2090),
                                    *((uint32 *)pointer_1 + 2091), *((uint32 *)pointer_1 + 2092));
            goto LABEL_5;
        }
        *((uint32 *)pointer_1 + 2090) = *((uint32 *)pointer_2 + 45);
        *((uint32 *)pointer_1 + 2091) = *((uint32 *)pointer_2 + 29);
        *((uint32 *)pointer_1 + 2092) = *((uint32 *)pointer_2 + 97);
        pointer_4 = pointer_1[1044];
        value_3 = *((uint32 *)pointer_2 + 28);
    }
    value_5 = sub_80E920(pointer_4, value_3);
    realloc_thunk_2 = pointer_1[1047];
    if ((int)value_5 > *((uint32 *)pointer_1 + 2096)) {
        realloc_thunk_2 = (uint64 *)realloc_thunk(pointer_1[1047], 4LL * (int)value_5);
        if (!realloc_thunk_2) {
            sub_832760(pointer_2);
            value_2 = (uint32)pointer_2 + 384;
            goto LABEL_5;
        }
        pointer_1[1047] = realloc_thunk_2;
        *((uint32 *)pointer_1 + 2096) = value_5;
    }
    *(uint64 *)&wide_1 = realloc_thunk_2;
    value_22 = sub_80C940(pointer_1[1044], &wide_1, value_5, pointer_2[12], *((uint32 *)pointer_2 + 28));
    pointer_5 = pointer_1[7];
    if (!pointer_5)
        pointer_5 = pointer_1[2];
    value_6 = *((uint32 *)pointer_1 + 2118);
    value_7 = 15LL * (uint64)pointer_1[1058] + 7;
    if (15 * (int64)pointer_1[1058] >= 0)
        value_7 = 15LL * (uint64)pointer_1[1058];
    text_1 = (char *)pointer_1[1053] + (value_7 >> 3);
    value_8 = sub_83A000(pointer_2[17], *(uint64 *)(*(uint64 *)(pointer_5[6] + 8LL * *((int *)pointer_1 + 13)) + 32LL), 0x15F9000000001LL);
    pointer_6 = pointer_1[1050];
    text_2 = (char *)pointer_6 + value_8;
    if (value_6) {
        pointer_3 = pointer_1 + 1044;
        value_9 = text_2 - text_1;
        if ((uint64)(text_2 - text_1 - 90001) <= 0xFFFFFFFFFFFDF0A6LL) {
            pointer_7 = pointer_1[1049];
            pointer_8 = (uint64 *)((char *)pointer_6 - value_9);
            if ((uint8 *)((char *)0x2BF1FLL + (uint64)pointer_7 + value_8 - (uint64)text_1) < 0x57E3FLL)
                pointer_8 = pointer_1[1049];
            if (pointer_7 == pointer_6)
                pointer_8 = (uint64 *)((char *)pointer_6 - value_9);
            pointer_1[1050] = pointer_8;
            ++*((uint32 *)pointer_1 + 2102);
            text_2 = (char *)pointer_8 + value_8;
        }
    } else {
        pointer_3 = pointer_1 + 1044;
    }
    sub_832760(pointer_2);
    value_11 = value_22;
    if (value_22 <= 0) {
    LABEL_51:
        value_2 = (uint32)pointer_2 + 384;
        goto LABEL_5;
    }
    pointer_9 = pointer_1[1047];
    value_12 = 8 * (text_2 - (char *)pointer_1[1053]);
    value_13 = value_12 / 15 - (uint64)pointer_1[1058];
    value_14 = 0;
    if (value_13 < 96001)
        value_14 = value_12 / 15 - (uint64)pointer_1[1058];
    if (*((uint32 *)pointer_1 + 2118))
        value_14 = value_12 / 15 - (uint64)pointer_1[1058];
    if (value_14 < 2401) {
        if (value_14 <= -2401) {
            if (-value_14 >= (uint64)(uint32)value_22) {
                ++*((uint32 *)pointer_1 + 2135);
                value_2 = (uint32)pointer_2 + 384;
                goto LABEL_5;
            }
            pointer_9 = (uint64 *)((char *)pointer_9 - 4 * value_14);
            value_11 = value_14 + value_22;
        }
        goto LABEL_49;
    }
    if (value_13 <= 0) {
    LABEL_49:
        *((uint32 *)pointer_1 + 2118) = 1;
        value_17 = value_11;
        if (((int (*)(uint64, uint64 *, uint64))(*pointer_1)[7])(**pointer_1, pointer_9, value_11) < 0)
            return 0xFFFFFFFFLL;
        pointer_1[1058] = (uint64 *)((char *)pointer_1[1058] + value_17);
        goto LABEL_51;
    }
    pointer_10 = pointer_1[1047];
    while (1) {
        value_15 = 2048;
        if ((uint64)value_13 < 0x800)
            value_15 = value_13;
        if (((int (*)(uint64, void *, uint64))(*pointer_1)[7])(**pointer_1, &audio_decode_data_34842c0, (uint32)value_15) < 0)
            return 0xFFFFFFFFLL;
        pointer_1[1058] = (uint64 *)((char *)pointer_1[1058] + value_15);
        value_16 = value_13 <= value_15;
        value_13 -= value_15;
        if (value_16) {
            value_11 = value_22;
            pointer_9 = pointer_10;
            goto LABEL_49;
        }
    }
}

// ============================================================================
//  Apple Lossless
// ============================================================================

// Checks and stores the ALAC stream parameters.
int64 alac_init(uint32 *pointer_1, int arg_1, int arg_2, int arg_3, uint32 arg_4, int arg_5) {
    int64 result;
    uint32 value_1;
    int value_2;

    if (!pointer_1)
        return 0xFFFFFFFFLL;
    result = 4294967294LL;
    if ((uint32)(arg_1 - 4097) >= 0xFFFFF000) {
        value_1 = __ROR4__(arg_2 - 16, 2);
        result = 4294967293LL;
        if (value_1 <= 4 && value_1 != 3) {
            result = 4294967292LL;
            if ((uint32)(value_2 - 3) >= 0xFFFFFFFE) {
                result = 4294967291LL;
                if ((arg_3 | arg_4) < 0x100 && (uint32)(arg_5 - 31) >= 0xFFFFFFE2) {
                    *pointer_1 = arg_1;
                    pointer_1[1] = arg_2;
                    pointer_1[2] = arg_3;
                    pointer_1[3] = arg_4;
                    pointer_1[4] = arg_5;
                    pointer_1[5] = value_2;
                    return 0;
                }
            }
        }
    }
    return result;
}

// Decodes one Apple Lossless frame to samples.
int64 alac_decode_frame(uint32 *pointer_1, int64 arg_1, uint32 arg_2, int64 arg_3, int arg_4) {
    int value_1, value_4, alac_peek_bits_2, alac_peek_bits_3, alac_peek_bits_4, value_14, alac_peek_bits_7, value_18, alac_peek_bits_9,
        alac_peek_bits_10, value_23, alac_peek_bits_13, value_31, value_35;
    int value_36, value_37, value_38, value_43, value_48, value_56, value_60, value_61, value_63, value_64, value_68, value_73, value_80,
        value_81;
    int value_82, value_84, value_85, value_87, value_88, value_90, value_91, value_93, value_94, alac_peek_bits_20, alac_peek_bits_21,
        alac_peek_bits_22, value_111, value_112;
    int value_116, alac_peek_bits_25, value_121, value_122;
    bool value_2, value_6, value_8;
    int64 value_3, value_7, value_10, value_11, value_12, value_20, alac_peek_bits_12, i, value_26, value_27, value_28, value_29, value_33,
        value_34;
    int64 value_39, value_51, value_58, value_59, value_62, value_67, value_69, value_70, value_71, value_72, value_75, value_77, value_78,
        value_79;
    int64 value_83, value_89, value_102, value_103, value_104, value_105, value_106, value_107, value_108, value_109, value_110, value_115,
        value_119;
    uint64 value_5, value_16, value_17, value_19, value_21, value_22, value_24, value_25, value_46, value_53, value_95, value_96, value_97,
        value_98;
    uint64 value_99, value_100, value_101, value_114, value_118, value_124, value_126, value_127;
    uint32 alac_peek_bits_5, alac_peek_bits_6, value_13, value_15, alac_peek_bits_11, value_40, value_41, value_42, alac_peek_bits_14,
        alac_peek_bits_15, value_47, alac_peek_bits_16, value_50, value_52;
    uint32 alac_peek_bits_17, alac_peek_bits_18, value_54, alac_peek_bits_19, value_66, value_113, alac_peek_bits_24, value_117, value_120,
        value_125;
    BOOL value_9, value_49, value_86, value_92;
    char alac_peek_bits_8, value_30, value_32, value_57, value_65;
    int64 value_44, value_123;
    int value_45, value_55;
    int32 value_74;
    uint32 value_76;
    Vec128 vector_1, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25;
    Vec256 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13,
        vector_14, vector_15;
    Vec256 vector_16, vector_17, vector_18, vector_19;
    int16 alac_peek_bits_23;
    uint32 *pointer_2;
    uint8 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;
    uint32 *pointer_6;
    char *text_1;
    uint8 *pointer_7;
    int *pointer_8;
    int *pointer_9;
    int *pointer_10;
    int *pointer_11;
    int *pointer_12;
    int *pointer_13;
    Vec128 *pointer_14;
    uint64 *pointer_15;
    int *pointer_16;
    int *pointer_17;
    int *pointer_18;
    uint32 *pointer_19;
    int *pointer_20;
    uint8 buffer_1[48];
    uint8 buffer_2[112];
    uint32 *pointer_21;
    uint64 buffer_3[2];
    Vec128 *pointer_22;
    uint32 *pointer_23;
    int *pointer_24;
    int *pointer_25;
    uint32 *pointer_26;
    int *pointer_27;
    uint32 *pointer_28;
    uint64 buffer_4[2];

    value_1 = -1;
    value_102 = arg_3;
    if (pointer_1 == 0 || arg_1 == 0 || (int)arg_2 <= 0 || arg_3 == 0)
        return (uint32)value_1;
    value_2 = (int)*pointer_1 <= 0;
    value_111 = arg_4;
    pointer_28 = pointer_1;
    if (value_2)
        return (uint32)value_1;
    buffer_4[0] = arg_1;
    value_3 = 3;
    value_4 = -1;
    value_127 = 0;
    buffer_4[1] = arg_2;
    value_126 = 0;
    value_114 = 8LL * arg_2;
    pointer_21 = pointer_28 + 10;
    pointer_26 = pointer_28 + 4106;
    pointer_23 = pointer_28 + 8202;
LABEL_4:
    alac_peek_bits_2 = alac_peek_bits(buffer_4, 3);
    value_1 = -4;
    value_126 = value_3;
    alac_peek_bits_3 = alac_peek_bits_2;
    switch (alac_peek_bits_2) {
    case 0:
    case 1:
    case 3:
        if (value_4 >= 0) {
            return (uint32)-3;
        } else {
            value_5 = value_127;
            value_6 = alac_peek_bits_2 == 1;
            buffer_3[0] = pointer_21;
            buffer_3[1] = pointer_26;
            value_126 = value_127 + 7;
            alac_peek_bits_4 = alac_peek_bits(buffer_4, 12);
            value_126 = value_5 + 19;
            if (alac_peek_bits_4) {
                return (uint32)-10;
            } else {
                alac_peek_bits_25 = alac_peek_bits_3;
                alac_peek_bits_5 = alac_peek_bits(buffer_4, 4);
                pointer_2 = pointer_28;
                value_126 = value_5 + 23;
                value_124 = value_5 + 23;
                value_7 = *pointer_28;
                if (alac_peek_bits_5 < 8 ||
                    (alac_peek_bits_6 = alac_peek_bits(buffer_4, 32), value_126 = value_5 + 55, value_124 = value_5 + 55,
                     value_8 = alac_peek_bits_6 - 1 < (uint32)value_7, value_7 = alac_peek_bits_6, pointer_2 = pointer_28, value_8)) {
                    if ((int)value_7 > value_111) {
                        return (uint32)-12;
                    } else {
                        value_9 = value_6;
                        value_10 = pointer_2[1];
                        value_119 = value_7;
                        value_11 = (uint32)(value_9 + 1);
                        value_110 = value_11;
                        if ((alac_peek_bits_5 & 1) != 0) {
                            if ((int)value_7 > 0) {
                                value_25 = (uint32)value_7;
                                value_26 = (uint32)value_110;
                                value_27 = 0;
                                value_127 = value_25;
                                do {
                                    value_28 = 0;
                                    do {
                                        if ((int)value_10 > 0) {
                                            alac_peek_bits_13 = alac_peek_bits(buffer_4, value_10);
                                            value_124 += value_10;
                                            value_126 = value_124;
                                        } else {
                                            alac_peek_bits_13 = 0;
                                        }
                                        value_29 = buffer_3[value_28++];
                                        *(uint32 *)(value_29 + 4 * value_27) = alac_peek_bits_13 << (32 - value_10) >> (32 - value_10);
                                    } while (value_26 != value_28);
                                    ++value_27;
                                } while (value_27 != value_127);
                            }
                            if (value_124 <= value_114) {
                                pointer_4 = pointer_28;
                                pointer_5 = pointer_26;
                                value_1 = value_119;
                                value_121 = 0;
                                value_30 = 1;
                                value_127 = value_124;
                                value_116 = 0;
                                value_125 = 0;
                                goto LABEL_29;
                            }
                            return (uint32)-16;
                        } else {
                            value_12 = (alac_peek_bits_5 >> 1) & 3;
                            value_13 = 8 * value_12;
                            value_14 = value_10 - 8 * value_12;
                            if ((uint32)(value_11 + value_14 - 34) < 0xFFFFFFE0) {
                                return (uint32)-13;
                            } else {
                                value_15 = value_11;
                                value_108 = value_12;
                                alac_peek_bits_7 = alac_peek_bits(buffer_4, 8);
                                value_16 = value_124;
                                value_121 = alac_peek_bits_7;
                                value_126 = value_124 + 8;
                                alac_peek_bits_8 = alac_peek_bits(buffer_4, 8);
                                value_17 = value_16 + 16;
                                value_126 = value_17;
                                if (value_121 <= 31) {
                                    value_18 = value_15 + value_14 - 1;
                                    value_19 = 0;
                                    value_124 = value_17;
                                    value_125 = value_13;
                                    value_116 = alac_peek_bits_8;
                                    value_20 = value_15;
                                    pointer_3 = buffer_1;
                                    value_117 = value_18;
                                    value_109 = value_20;
                                    do {
                                        alac_peek_bits_9 = alac_peek_bits(buffer_4, 8);
                                        value_21 = value_124;
                                        *(uint32 *)&buffer_2[4 * value_19 + 88] = alac_peek_bits_9 & 0xF;
                                        *(uint32 *)&buffer_2[4 * value_19 + 80] = alac_peek_bits_9 >> 4;
                                        value_126 = value_21 + 8;
                                        alac_peek_bits_10 = alac_peek_bits(buffer_4, 8);
                                        value_22 = value_19;
                                        value_23 = alac_peek_bits_10 >> 5;
                                        alac_peek_bits_11 = alac_peek_bits_10 & 0x1F;
                                        value_24 = value_21 + 16;
                                        value_126 = value_21 + 16;
                                        value_127 = value_22;
                                        *(uint32 *)&buffer_2[4 * value_22 + 96] = value_23;
                                        *(uint32 *)&buffer_2[4 * value_22 + 104] = alac_peek_bits_11;
                                        if (alac_peek_bits_11) {
                                            alac_peek_bits_12 = alac_peek_bits_11;
                                            for (i = 0; i != alac_peek_bits_12; ++i) {
                                                alac_peek_bits_11 = alac_peek_bits(buffer_4, 16);
                                                value_24 += 16LL;
                                                *(uint16 *)&pointer_3[2 * i] = alac_peek_bits_11;
                                                value_126 = value_24;
                                            }
                                        }
                                        value_124 = value_24;
                                        pointer_3 += 64;
                                        value_19 = value_127 + 1;
                                    } while (value_127 + 1 != value_109);
                                    value_1 = value_119;
                                    pointer_4 = pointer_28;
                                    LOW8(alac_peek_bits_11) = alac_peek_bits_25 == 1;
                                    alac_peek_bits_24 = alac_peek_bits_11;
                                    value_127 = value_124 + (value_125 << (alac_peek_bits_25 == 1)) * (int64)(int)value_119;
                                    value_126 = value_127;
                                    value_120 = 32 - value_117;
                                    value_105 = (uint32)value_119;
                                    value_103 = value_117;
                                    pointer_7 = buffer_1;
                                    value_112 = value_119 - 1;
                                    value_113 = value_119 - 2;
                                    pointer_22 = (Vec128 *)buffer_2;
                                    value_39 = 0;
                                    while (1) {
                                        pointer_8 = (int *)buffer_3[value_39];
                                        value_118 = (uint64)pointer_7;
                                        value_115 = value_39;
                                        pointer_27 = pointer_8;
                                        if (value_1 <= 0)
                                            goto LABEL_79;
                                        value_40 = pointer_4[2] * *(uint32 *)&buffer_2[4 * value_39 + 96];
                                        value_41 = pointer_4[4];
                                        value_42 = pointer_4[3];
                                        value_43 = 0;
                                        value_44 = 0;
                                        LOW32(pointer_24) = value_41;
                                        LOW32(pointer_25) = value_40 >> 2;
                                        value_122 = -1 << value_41;
                                        do {
                                            value_123 = value_44;
                                            value_45 = __lzcnt((value_42 >> 9) + 3) ^ 0x1F;
                                            if (value_45 >= (int)pointer_24)
                                                value_45 = (int)pointer_24;
                                            alac_peek_bits_14 = alac_peek_bits(buffer_4, 32);
                                            if (alac_peek_bits_14 < 0xFF800000) {
                                                value_47 = __lzcnt(~alac_peek_bits_14);
                                                value_48 = ~(-1 << value_45);
                                                value_127 += value_47 + 1LL;
                                                value_126 = value_127;
                                                if (value_45 > 1) {
                                                    alac_peek_bits_16 = alac_peek_bits(buffer_4, value_45);
                                                    if (alac_peek_bits_16 > 1) {
                                                        alac_peek_bits_15 = value_48 * value_47 + alac_peek_bits_16 - 1;
                                                        value_127 += (uint32)value_45;
                                                    } else {
                                                        alac_peek_bits_15 = value_48 * value_47;
                                                        value_127 += (uint32)(value_45 - 1);
                                                    }
                                                    value_126 = value_127;
                                                } else {
                                                    alac_peek_bits_15 = value_48 * value_47;
                                                }
                                            } else {
                                                value_46 = value_127;
                                                value_126 = value_127 + 9;
                                                alac_peek_bits_15 = alac_peek_bits(buffer_4, value_117);
                                                value_127 = value_46 + value_103 + 9;
                                                value_126 = value_127;
                                            }
                                            value_49 = alac_peek_bits_15 + value_123;
                                            value_50 = (alac_peek_bits_15 + (uint32)value_123) >> 1;
                                            if ((uint8)alac_peek_bits_15 + value_123)
                                                value_50 = -((alac_peek_bits_15 + (uint32)value_123 + 1) >> 1);
                                            value_51 = value_43++;
                                            pointer_27[value_51] = value_50;
                                            value_42 = (uint32)pointer_25 * value_49 + value_42 - (((uint32)pointer_25 * value_42) >> 9);
                                            if (alac_peek_bits_15 >= 0x10000)
                                                value_42 = 0xFFFF;
                                            value_44 = 0;
                                            if ((value_42 & 0x3FFFFF80) == 0) {
                                                value_52 = value_119 - value_43;
                                                if ((int)value_119 > value_43) {
                                                    alac_peek_bits_17 = alac_peek_bits(buffer_4, 32);
                                                    if (alac_peek_bits_17 < 0xFF800000) {
                                                        value_54 = __lzcnt(~alac_peek_bits_17);
                                                        value_55 = __lzcnt(value_42) + ((value_42 + 16) >> 6) - 24;
                                                        value_127 += value_54 + 1LL;
                                                        value_126 = value_127;
                                                        value_56 = ~(value_122 | (-1 << value_55));
                                                        if (value_55 > 1) {
                                                            alac_peek_bits_19 = alac_peek_bits(buffer_4, value_55);
                                                            if (alac_peek_bits_19 > 1) {
                                                                alac_peek_bits_18 = value_56 * value_54 + alac_peek_bits_19 - 1;
                                                                value_127 += (uint32)value_55;
                                                            } else {
                                                                alac_peek_bits_18 = value_56 * value_54;
                                                                value_127 += (uint32)(value_55 - 1);
                                                            }
                                                            value_126 = value_127;
                                                        } else {
                                                            alac_peek_bits_18 = value_56 * value_54;
                                                        }
                                                    } else {
                                                        value_53 = value_127;
                                                        value_126 = value_127 + 9;
                                                        alac_peek_bits_18 = alac_peek_bits(buffer_4, 16);
                                                        value_127 = value_53 + 25;
                                                        value_126 = value_53 + 25;
                                                    }
                                                    if (alac_peek_bits_18 > value_52)
                                                        return (uint32)-15;
                                                    value_42 = 0;
                                                    memset(&pointer_27[value_43], 0, 4LL * alac_peek_bits_18);
                                                    value_43 += alac_peek_bits_18;
                                                    value_44 = alac_peek_bits_18 < 0xFFFF;
                                                }
                                            }
                                            value_57 = value_120;
                                            if (value_127 > value_114)
                                                return (uint32)-15;
                                        } while (value_43 < (int)value_119);
                                        value_1 = value_119;
                                        if ((int)value_119 < 2) {
                                            value_39 = value_115;
                                            pointer_4 = pointer_28;
                                        } else {
                                            value_39 = value_115;
                                            value_58 = value_105;
                                            pointer_4 = pointer_28;
                                            if (*(uint32 *)&buffer_2[4 * value_115 + 80]) {
                                                pointer_9 = pointer_27;
                                                value_59 = 1;
                                                value_60 = *pointer_27;
                                                do {
                                                    value_60 = (pointer_9[value_59] + value_60) << value_57 >> value_57;
                                                    pointer_9[value_59++] = value_60;
                                                } while (value_58 != value_59);
                                                value_39 = value_115;
                                            }
                                        }
                                    LABEL_79:
                                        value_61 = *(uint32 *)&buffer_2[4 * value_39 + 88];
                                        value_62 = *(int *)&buffer_2[4 * value_39 + 104];
                                        value_63 = 1 << (value_61 - 1);
                                        if (!value_61)
                                            value_63 = 0;
                                        value_64 = *(uint32 *)&buffer_2[4 * value_39 + 104];
                                        if (value_62 == 31)
                                            value_64 = value_112;
                                        value_122 = value_63;
                                        if (value_62) {
                                            value_65 = value_120;
                                            pointer_10 = pointer_27;
                                            if (value_1 >= 2 && value_64 > 0) {
                                                value_66 = value_64 - 1;
                                                value_67 = 1;
                                                if (value_66 >= value_113)
                                                    value_66 = value_113;
                                                value_68 = *pointer_27;
                                                value_69 = value_66 + 2;
                                                do {
                                                    value_68 = (pointer_10[value_67] + value_68) << value_65 >> value_65;
                                                    pointer_10[value_67++] = value_68;
                                                } while (value_69 != value_67);
                                            }
                                            if ((uint32)value_62 != 31) {
                                                value_70 = value_62 + 1;
                                                if ((int)value_62 + 1 < value_1) {
                                                    value_71 = (uint32)value_62;
                                                    value_123 = value_62;
                                                    value_106 = value_62 & 0x7FFFFFE0;
                                                    value_104 = value_62 & 0x7FFFFFFC;
                                                    value_72 = -value_104;
                                                    value_107 = -value_106;
                                                    pointer_11 = &pointer_27[value_70];
                                                    pointer_12 = pointer_11 - 8;
                                                    pointer_13 = pointer_11 - 4;
                                                    pointer_24 = pointer_11 - 1;
                                                    value_73 = value_62;
                                                    pointer_25 = &pointer_11[-value_62];
                                                    while (1) {
                                                        value_74 = pointer_27[value_73 - (int)value_62];
                                                        if ((int)value_62 > 0)
                                                            break;
                                                        value_76 = 0;
                                                    LABEL_110:
                                                        value_82 = pointer_27[value_70];
                                                        pointer_27[value_70] =
                                                            (value_74 + value_82 + ((int)(value_122 + value_76) >> value_61))
                                                                << value_120 >>
                                                            value_120;
                                                        if (value_82 <= 0) {
                                                            if (value_82 < 0) {
                                                                pointer_18 = pointer_25;
                                                                value_89 = value_123;
                                                                value_90 = -1;
                                                                do {
                                                                    if (value_89 <= 0)
                                                                        break;
                                                                    value_91 = value_74 - *pointer_18;
                                                                    value_92 = value_74 != *pointer_18++;
                                                                    value_93 = (value_91 >> 31) | value_92;
                                                                    *(uint16 *)(value_118 + 2 * value_89-- - 2) += value_93;
                                                                    value_94 = value_90 * (-(value_91 * value_93) >> value_61);
                                                                    --value_90;
                                                                    value_82 += value_94;
                                                                } while (value_82 < 0);
                                                            }
                                                        } else {
                                                            pointer_17 = pointer_25;
                                                            value_83 = value_123;
                                                            value_84 = -1;
                                                            do {
                                                                if (value_83 <= 0)
                                                                    break;
                                                                value_85 = value_74 - *pointer_17;
                                                                value_86 = value_74 != *pointer_17++;
                                                                value_87 = (value_85 >> 31) | value_86;
                                                                *(uint16 *)(value_118 + 2 * value_83-- - 2) -= value_87;
                                                                value_88 = value_84 * ((value_85 * value_87) >> value_61);
                                                                --value_84;
                                                                value_82 += value_88;
                                                            } while (value_82 > 0);
                                                        }
                                                        ++pointer_24;
                                                        ++pointer_25;
                                                        value_1 = value_119;
                                                        pointer_4 = pointer_28;
                                                        LOW32(value_62) = value_123;
                                                        value_73 = value_70++;
                                                        ++pointer_12;
                                                        ++pointer_13;
                                                        if ((uint32)value_119 == (uint32)value_70)
                                                            goto LABEL_42;
                                                    }
                                                    if ((uint32)value_62 < 4) {
                                                        value_75 = 0;
                                                        value_76 = 0;
                                                    LABEL_108:
                                                        pointer_16 = &pointer_24[-value_75];
                                                        do {
                                                            value_80 = *pointer_16;
                                                            value_81 = *(int16 *)(value_118 + 2 * value_75++);
                                                            --pointer_16;
                                                            value_76 += value_81 * (value_80 - value_74);
                                                        } while (value_71 != value_75);
                                                        goto LABEL_110;
                                                    }
                                                    vector_1.m128i_i32[0] = value_74;
                                                    if ((uint32)value_62 >= 0x20) {
                                                        pointer_14 = pointer_22;
                                                        vector_2.m256i_i32[0] = value_74;
                                                        vector_2.m256i_i32[1] = value_74;
                                                        vector_2.m256i_i32[2] = value_74;
                                                        vector_2.m256i_i32[3] = value_74;
                                                        vector_2.m256i_i32[4] = value_74;
                                                        vector_2.m256i_i32[5] = value_74;
                                                        vector_2.m256i_i32[6] = value_74;
                                                        vector_2.m256i_i32[7] = value_74;
                                                        *(uint128 *)vector_3.m256i_i8 = 0u;
                                                        vector_3.m256i_i64[2] = 0;
                                                        vector_3.m256i_i64[3] = 0;
                                                        value_78 = 0;
                                                        *(uint128 *)vector_4.m256i_i8 = 0u;
                                                        vector_4.m256i_i64[2] = 0;
                                                        vector_4.m256i_i64[3] = 0;
                                                        *(uint128 *)vector_5.m256i_i8 = 0u;
                                                        vector_5.m256i_i64[2] = 0;
                                                        vector_5.m256i_i64[3] = 0;
                                                        *(uint128 *)vector_6.m256i_i8 = 0u;
                                                        vector_6.m256i_i64[2] = 0;
                                                        vector_6.m256i_i64[3] = 0;
                                                        do {
                                                            vector_7 = *(Vec256 *)&pointer_12[value_78];
                                                            vector_8 = *(Vec256 *)&pointer_12[value_78 - 8];
                                                            vector_9 = *(Vec256 *)&pointer_12[value_78 - 16];
                                                            vector_10 = v256_pmovsxwd(pointer_14[-3]);
                                                            vector_11 = *(Vec256 *)&pointer_12[value_78 - 24];
                                                            vector_12 = v256_pmovsxwd(pointer_14[-2]);
                                                            vector_13 = v256_pmovsxwd(pointer_14[-1]);
                                                            vector_14 = v256_pmovsxwd(*pointer_14);
                                                            value_78 -= 32;
                                                            pointer_14 += 4;
                                                            vector_15 = v256_pmulld(
                                                                v256_psubd(v256_permq(v256_pshufd(vector_7, 27), 78), vector_2), vector_10);
                                                            vector_16 = v256_pmulld(
                                                                v256_psubd(v256_permq(v256_pshufd(vector_8, 27), 78), vector_2), vector_12);
                                                            vector_17 = v256_pmulld(
                                                                v256_psubd(v256_permq(v256_pshufd(vector_9, 27), 78), vector_2), vector_13);
                                                            vector_18 = v256_pmulld(
                                                                v256_psubd(v256_permq(v256_pshufd(vector_11, 27), 78), vector_2),
                                                                vector_14);
                                                            *(Vec128 *)vector_15.m256i_i8 =
                                                                v_phaddd(*(Vec128 *)vector_15.m256i_i8, *(Vec128 *)&vector_15.m256i_u64[2]);
                                                            vector_15.m256i_i64[2] = 0;
                                                            vector_15.m256i_i64[3] = 0;
                                                            vector_3 = v256_paddd(vector_15, vector_3);
                                                            *(Vec128 *)vector_15.m256i_i8 =
                                                                v_phaddd(*(Vec128 *)vector_16.m256i_i8, *(Vec128 *)&vector_16.m256i_u64[2]);
                                                            vector_15.m256i_i64[2] = 0;
                                                            vector_15.m256i_i64[3] = 0;
                                                            vector_4 = v256_paddd(vector_15, vector_4);
                                                            *(Vec128 *)vector_15.m256i_i8 =
                                                                v_phaddd(*(Vec128 *)vector_17.m256i_i8, *(Vec128 *)&vector_17.m256i_u64[2]);
                                                            vector_15.m256i_i64[2] = 0;
                                                            vector_15.m256i_i64[3] = 0;
                                                            vector_5 = v256_paddd(vector_15, vector_5);
                                                            *(Vec128 *)vector_15.m256i_i8 =
                                                                v_phaddd(*(Vec128 *)vector_18.m256i_i8, *(Vec128 *)&vector_18.m256i_u64[2]);
                                                            vector_15.m256i_i64[2] = 0;
                                                            vector_15.m256i_i64[3] = 0;
                                                            vector_6 = v256_paddd(vector_15, vector_6);
                                                        } while (value_107 != value_78);
                                                        value_75 = value_106;
                                                        vector_19 =
                                                            v256_paddd(vector_6, v256_paddd(vector_5, v256_paddd(vector_4, vector_3)));
                                                        vector_20 =
                                                            v_paddd(*(Vec128 *)vector_19.m256i_i8, *(Vec128 *)&vector_19.m256i_u64[2]);
                                                        vector_21 = v_paddd(vector_20, v_pshufd(vector_20, 238));
                                                        value_76 = v_paddd(vector_21, v_pshufd(vector_21, 85)).m128i_u32[0];
                                                        if ((uint32)value_106 == (uint32)value_71)
                                                            goto LABEL_110;
                                                        value_77 = value_106;
                                                        if ((value_71 & 0x1C) == 0)
                                                            goto LABEL_108;
                                                    } else {
                                                        value_77 = 0;
                                                        value_76 = 0;
                                                    }
                                                    vector_22 = (Vec128)value_76;
                                                    pointer_15 = (uint64 *)(value_118 + 2 * value_77);
                                                    vector_1.m128i_i32[1] = value_74;
                                                    vector_1.m128i_i32[2] = value_74;
                                                    vector_1.m128i_i32[3] = value_74;
                                                    value_79 = -value_77;
                                                    do {
                                                        vector_23 = v_pshufd(*(Vec128 *)&pointer_13[value_79], 27);
                                                        vector_24 = v_pmovsxwd((Vec128)*pointer_15);
                                                        value_79 -= 4;
                                                        ++pointer_15;
                                                        vector_22 = v_paddd(v_pmulld(v_psubd(vector_23, vector_1), vector_24), vector_22);
                                                    } while (value_72 != value_79);
                                                    vector_25 = v_paddd(vector_22, v_pshufd(vector_22, 238));
                                                    value_76 = v_paddd(vector_25, v_pshufd(vector_25, 85)).m128i_u32[0];
                                                    value_75 = value_104;
                                                    if ((uint32)value_104 == (uint32)value_71)
                                                        goto LABEL_110;
                                                    goto LABEL_108;
                                                }
                                            }
                                        }
                                    LABEL_42:
                                        pointer_22 += 4;
                                        value_39 = value_115 + 1;
                                        pointer_7 = (uint8 *)(value_118 + 64);
                                        if (value_115 + 1 == value_109) {
                                            pointer_5 = pointer_26;
                                            if (value_127 > value_114)
                                                return (uint32)-16;
                                            if ((uint32)value_108) {
                                                pointer_19 = pointer_23;
                                                value_126 = value_124;
                                                if (value_1 << alac_peek_bits_24 > 0) {
                                                    pointer_20 = 0;
                                                    pointer_27 = (int *)(uint32)(value_1 << alac_peek_bits_24);
                                                    value_101 = value_125 + value_124;
                                                    value_118 = value_125;
                                                    do {
                                                        alac_peek_bits_23 = alac_peek_bits(buffer_4, value_125);
                                                        value_126 = value_101;
                                                        value_101 += value_118;
                                                        *((uint16 *)pointer_19 + (uint64)pointer_20) = alac_peek_bits_23;
                                                        pointer_20 = (int *)((char *)pointer_20 + 1);
                                                    } while (pointer_27 != pointer_20);
                                                }
                                                pointer_4 = pointer_28;
                                                pointer_5 = pointer_26;
                                                value_126 = value_127;
                                                value_30 = 0;
                                            } else {
                                                value_125 = 0;
                                                value_30 = 1;
                                            }
                                        LABEL_29:
                                            pointer_6 = pointer_23;
                                            if (value_1 > 0) {
                                                value_31 = pointer_4[1] - 16;
                                                text_1 = (char *)pointer_23 + 2 * (uint32)value_110;
                                                value_32 = alac_peek_bits_25 == 1;
                                                value_33 = 0;
                                                while (1) {
                                                    value_35 = pointer_5[value_33 - 4096];
                                                    if (alac_peek_bits_25 == 1)
                                                        break;
                                                    value_36 = pointer_5[value_33 - 4096];
                                                    if (!value_30)
                                                        goto LABEL_38;
                                                LABEL_31:
                                                    value_34 = value_102;
                                                    *(uint16 *)(value_102 + 4 * value_33) = value_35 >> value_31;
                                                    *(uint16 *)(value_34 + 4 * value_33++ + 2) = value_36 >> value_31;
                                                    if (value_1 == value_33)
                                                        goto LABEL_39;
                                                }
                                                value_36 = pointer_5[value_33];
                                                if (value_116) {
                                                    value_37 = (value_116 * value_36) >> value_121;
                                                    value_38 = value_35 - value_37;
                                                    value_35 += value_36 - value_37;
                                                    value_36 = value_38;
                                                    pointer_5 = pointer_26;
                                                }
                                                if (value_30)
                                                    goto LABEL_31;
                                            LABEL_38:
                                                pointer_5 = pointer_26;
                                                value_35 = (value_35 << value_125) | *((uint16 *)pointer_6 + (value_33 << value_32));
                                                value_36 = (value_36 << value_125) | *(uint16 *)&text_1[2 * (value_33 << value_32) - 2];
                                                goto LABEL_31;
                                            }
                                        LABEL_39:
                                            if (value_1 < 0)
                                                return (uint32)value_1;
                                        LABEL_128:
                                            value_4 = value_1;
                                            value_1 = -2;
                                            value_3 = value_127 + 3;
                                            if (value_127 + 3 > value_114)
                                                return (uint32)value_1;
                                            goto LABEL_4;
                                        }
                                    }
                                }
                                return (uint32)-14;
                            }
                        }
                    }
                } else {
                    return (uint32)-11;
                }
            }
        }
    case 4:
        value_98 = value_127;
        value_126 = value_127 + 7;
        alac_peek_bits_21 = alac_peek_bits(buffer_4, 1);
        value_126 = value_98 + 8;
        alac_peek_bits_22 = alac_peek_bits(buffer_4, 8);
        value_99 = value_98 + 16;
        value_126 = value_98 + 16;
        if (alac_peek_bits_22 == 255) {
            alac_peek_bits_22 = alac_peek_bits(buffer_4, 8) + 255;
            value_99 = value_98 + 24;
        }
        value_100 = (value_99 + 7) & 0xFFFFFFFFFFFFFFF8LL;
        if (!alac_peek_bits_21)
            value_100 = value_99;
        value_97 = value_100 + 8LL * alac_peek_bits_22;
        goto LABEL_127;
    case 6:
        alac_peek_bits_20 = alac_peek_bits(buffer_4, 4);
        value_95 = value_127;
        value_96 = value_127 + 7;
        value_126 = value_127 + 7;
        if (alac_peek_bits_20 == 15) {
            alac_peek_bits_20 = alac_peek_bits(buffer_4, 8) + 14;
            value_96 = value_95 + 15;
        }
        value_97 = value_96 + 8LL * alac_peek_bits_20;
    LABEL_127:
        value_1 = value_4;
        value_127 = value_97;
        value_126 = value_97;
        goto LABEL_128;
    case 7:
        return value_4 & (uint32) ~(value_4 >> 31);
    default:
        return (uint32)value_1;
    }
}

// Reads the next bits of the ALAC bit stream.
uint64 alac_peek_bits(uint64 *pointer_1, char arg_1) {
    uint64 value_1, value_2, value_3, value_5, value_7, value_8, value_9, value_10, value_11;
    int value_4, value_6;

    value_1 = pointer_1[2];
    value_2 = pointer_1[1];
    value_3 = value_1 >> 3;
    if ((value_1 >> 3) + 8 <= value_2) {
        value_5 = ((((((uint64)((*(uint8 *)(*pointer_1 + value_3) << 16) | (*(uint8 *)(*pointer_1 + value_3 + 1) << 8) |
                                (uint32) * (uint8 *)(*pointer_1 + value_3 + 2))
                       << 16) |
                      (*(uint8 *)(*pointer_1 + value_3 + 3) << 8) | *(uint8 *)(*pointer_1 + value_3 + 4))
                     << 16) |
                    (*(uint8 *)(*pointer_1 + value_3 + 5) << 8) | *(uint8 *)(*pointer_1 + value_3 + 6))
                   << 8) |
                  *(uint8 *)(*pointer_1 + value_3 + 7);
    } else {
        if (value_3 >= value_2)
            value_4 = 0;
        else
            value_4 = *(uint8 *)(*pointer_1 + value_3) << 8;
        if (value_3 + 1 < value_2)
            value_4 |= *(uint8 *)(*pointer_1 + value_3 + 1);
        value_6 = value_4 << 8;
        if (value_3 + 2 < value_2)
            value_6 |= *(uint8 *)(*pointer_1 + value_3 + 2);
        value_7 = (uint32)(value_6 << 8);
        if (value_3 + 3 < value_2)
            value_7 |= *(uint8 *)(*pointer_1 + value_3 + 3);
        value_8 = value_7 << 8;
        if (value_3 + 4 < value_2)
            value_8 |= *(uint8 *)(*pointer_1 + value_3 + 4);
        value_9 = value_8 << 8;
        if (value_3 + 5 < value_2)
            value_9 |= *(uint8 *)(*pointer_1 + value_3 + 5);
        value_10 = value_9 << 8;
        if (value_3 + 6 < value_2)
            value_10 |= *(uint8 *)(*pointer_1 + value_3 + 6);
        value_5 = value_10 << 8;
        value_11 = value_3 + 7;
        if (value_11 < value_2)
            value_5 |= *(uint8 *)(*pointer_1 + value_11);
    }
    return value_5 << (value_1 & 7) >> -arg_1;
}

// ============================================================================
//  Tags And Covers
// ============================================================================

// Takes title and artist from ID3 metadata.
void read_mp3_tag_callback(int64 arg_1, int64 arg_2) {
    uint64 value_1, value_3, value_7, value_8, i, j, value_16, value_20, value_21;
    int64 value_2, value_4, value_5, value_6, value_9, value_11, value_12, value_13, value_17, value_18, value_19, value_22, value_23;
    Vec128 vector_1, vector_2, vector_3;
    char value_10;
    int128 wide_1, wide_2;
    uint8 value_14;
    int value_15;
    char *text_1;
    char *text;
    char *text_2;
    uint8 *pointer_1;
    char *text_3;
    char buffer_1[128];
    char buffer_2[128];
    uint8 buffer_3[31];
    char *text_4;
    char *text_5;
    char *text_6;
    uint8 buffer_4[8];

    if (*(uint32 *)arg_2 <= 1u) {
        text_1 = *(char **)arg_1;
        if (!**(uint8 **)arg_1) {
            value_1 = AT(uint64, arg_1, 16);
            value_2 = AT(uint64, arg_2, 8);
            value_3 = AT(uint64, arg_2, 16);
            value_4 = 128;
            buffer_1[0] = 0;
            buffer_2[0] = 0;
            if (value_1 < 0x80)
                value_4 = value_1;
            if (value_3 >= 0xB) {
                if (*(uint16 *)value_2 ^ 0x4449 | AT(uint8, value_2, 2) ^ 0x33)
                    goto LABEL_18;
                value_5 = AT(uint8, value_2, 3);
                if ((uint8)(value_5 - 2) > 2u)
                    goto LABEL_18;
                value_6 = 10;
                vector_1.m128i_i64[1] = AT(uint8, value_2, 9) & 0x7F;
                value_7 = ((uint8)(AT(uint8, value_2, 8) & 0x7F) << 7) +
                          (vector_1.m128i_i64[1] | ((AT(uint8, value_2, 6) & 0x7F) << 21) | ((uint8)(AT(uint8, value_2, 7) & 0x7F) << 14)) +
                          10;
                if (value_7 >= value_3)
                    value_7 = value_3;
                value_23 = 4LL * ((uint8)value_5 != 2) + 6;
                if ((uint8)value_5 != 2 && (AT(uint8, value_2, 5) & 0x40) != 0 && value_7 >= 0xE) {
                    vector_1.m128i_i64[0] = AT(uint8, value_2, 10);
                    if ((uint8)value_5 == 3) {
                        value_8 = ((vector_1.m128i_i32[0] << 24) | (AT(uint8, value_2, 11) << 16) | (AT(uint8, value_2, 12) << 8)) +
                                  (uint64)AT(uint8, value_2, 13) + 4;
                    } else {
                        vector_2 = v_psllvd(v_pmovzxbd((Vec128)(*(uint128 *)&PUT_DOWN(v_pinsrb(
                                                                    v_pinsrb(v_pmovzxbw((Vec128)AT(uint16, value_2, 11)), vector_1, 1),
                                                                    (Vec128)AT(uint8, value_2, 13), 3)) &
                                                                audio_decode_block_ab6c10)),
                                            (Vec128)audio_decode_block_ab65e0);
                        vector_3 = (Vec128)(*(uint128 *)&vector_2 | *(uint128 *)&PUT_DOWN(v_pshufd(vector_2, 238)));
                        value_8 = vector_3.m128i_i32[0] | v_pshufd(vector_3, 85).m128i_u32[0];
                    }
                    value_6 = value_8 + 10;
                }
                value_9 = value_6 + value_23;
                if (value_6 + value_23 > value_7) {
                LABEL_18:
                    value_10 = 0;
                } else {
                    value_12 = 0;
                    text = "TIT2";
                    text_6 = text_1;
                    text_2 = "TPE1";
                    value_20 = value_3;
                    value_22 = value_4;
                    value_18 = value_5;
                    value_19 = value_2;
                    if ((uint8)value_5 == 2) {
                        text = "TT2";
                        text_2 = "TP1";
                    }
                    text_4 = text;
                    text_5 = text_2;
                    LOW8(value_12) = (uint8)value_5 != 2;
                    value_21 = value_12 + 3;
                    do {
                        if (!AT(uint8, value_2, value_6))
                            break;
                        pointer_1 = (uint8 *)(value_2 + value_6);
                        if ((uint8)value_5 == 2) {
                            value_13 = (pointer_1[3] << 16) | (pointer_1[4] << 8);
                            value_14 = pointer_1[5];
                        } else {
                            value_15 = pointer_1[4];
                            if ((uint8)value_5 == 3) {
                                value_13 = (value_15 << 24) | (pointer_1[5] << 16) | (pointer_1[6] << 8);
                                value_14 = pointer_1[7];
                            } else {
                                value_13 = ((value_15 & 0x7F) << 21) | ((pointer_1[5] & 0x7F) << 14) | ((uint8)(pointer_1[6] & 0x7F) << 7);
                                value_14 = pointer_1[7] & 0x7F;
                            }
                        }
                        value_16 = value_13 | value_14;
                        if (value_16 > value_7 - value_9)
                            break;
                        value_17 = arg_1;
                        text_3 = buffer_2;
                        if (memcmp((void *)(value_2 + value_6), text_4, value_21)) {
                            text_3 = buffer_1;
                            if (memcmp(pointer_1, text_5, value_21))
                                continue;
                        }
                        decode_id3_text(text_3, value_22, &pointer_1[value_23], value_16);
                        value_2 = value_19;
                        LOW8(value_5) = value_18;
                        arg_1 = value_17;
                        value_6 += value_16 + value_23;
                        value_9 = value_6 + value_23;
                    } while (value_6 + value_23 <= value_7);
                    value_10 = buffer_2[0];
                    value_4 = value_22;
                    text_1 = text_6;
                    value_3 = value_20;
                }
                if (value_10 == 0 && value_3 >= 0x80) {
                    if (*(uint16 *)(value_2 + value_3 - 128) ^ 0x4154 | *(uint8 *)(value_2 + value_3 - 126) ^ 0x47)
                        return;
                    text_6 = text_1;
                    *(uint128 *)buffer_3 = 0u;
                    value_11 = value_3 + value_2;
                    wide_1 = *(uint128 *)(value_3 + value_2 - 125);
                    *(uint128 *)&buffer_3[15] = *(uint128 *)(value_3 + value_2 - 111);
                    *(uint128 *)&buffer_3[1] = wide_1;
                    decode_id3_text(buffer_2, value_4, buffer_3, 31);
                    for (i = strlen(buffer_2); i; buffer_1[i-- + 127] = 0) {
                        if (buffer_1[i + 127] != 32)
                            break;
                    }
                    wide_2 = *(uint128 *)(value_11 - 95);
                    *(uint128 *)&buffer_3[15] = *(uint128 *)(value_11 - 81);
                    *(uint128 *)&buffer_3[1] = wide_2;
                    decode_id3_text(buffer_1, value_4, buffer_3, 31);
                    for (j = strlen(buffer_1); j; buffer_4[j-- - 401] = 0) {
                        if (buffer_4[j - 401] != 32)
                            break;
                    }
                    value_10 = buffer_2[0];
                    text_1 = text_6;
                }
                if (value_10) {
                    strcpy(text_1, buffer_2);
                    strcpy(*(char **)(arg_1 + 8), buffer_1);
                }
            }
        }
    }
}

// Extracts the cover picture from a song file's tags.
int64 read_embedded_cover(const char *text, uint64 arg_1, uint64 *pointer_1) {
    int song_file_type, value_1;
    FILE *pointer_2;
    int128 wide_1; // rdx OVERLAPPED
    uint64 value_2;
    uint32 *pointer_3;
    uint64 value_3;
    uint64 value_4;
    uint64 value_5;
    uint64 value_6;
    uint64 value_7;
    uint64 value_8;
    uint64 value_9;
    uint64 value_10;
    bool value_11;
    int64 realloc_thunk_2;
    uint32 *pointer_4;
    int value_12;
    int value_13;
    char *text_1;
    uint64 value_14;
    uint64 value_15;
    uint64 value_16;
    int64 value_17;
    int value_18;
    int64 value_19;
    int64 value_20;
    int current_song_file_type;
    int64 value_21;
    int64 value_22;
    char value_23;
    uint64 value_24;
    int64 malloc_thunk_2;
    void *malloc_thunk_3;
    int64 value_25;
    int64 value_26;
    int64 value_27;
    uint64 value_28;
    uint32 *pointer_5;
    int64 malloc_thunk_4;
    void *malloc_thunk_5;
    int64 value_29;
    uint32 value_30;
    int value_31;
    int64 value_32;
    int value_33;
    int value_34;
    char s1[4];
    uint32 value_35;
    int value_36;
    uint64 *pointer_6;
    uint64 size;
    Vec256 vector_1;
    uint32 ptr_[6];
    uint8 value_37;
    uint64 value_38;
    uint32 *pointer_7;
    uint64 value_39;
    FILE *stream;

    pointer_2 = (FILE *)fopen(text, "rb");
    memset(&vector_1, 0, sizeof(vector_1));
    *(uint64 *)&vector_1.m256_f32[4] = arg_1;
    song_file_type = get_song_file_type(text);
    stream = pointer_2;
    if (!pointer_2)
        return 0;
    pointer_6 = pointer_1;
    if (song_file_type == 3) {
        if (fread(s1, 1u, 0xCu, stream) == 12 && *(uint32 *)s1 == 1179011410 && value_36 == 1163280727) {
            value_20 = 12;
            if (!fseek(stream, 12, 0)) {
                while (fread(s1, 1u, 8u, stream) == 8) {
                    if (!strncasecmp(s1, "id3 ", 4u)) {
                        ((char (*)())read_id3_cover_picture)(stream);
                        break;
                    }
                    value_20 += (value_35 & 1) + (uint64)value_35 + 8;
                    if (fseek(stream, value_20, 0))
                        break;
                }
            }
        }
    } else if (song_file_type == 4) {
        value_1 = 0;
        wide_1 = arg_1;
        *(int128 *)((char *)&wide_1 - 8) = 0xAAAAAAAAAAAAAAABLL;
        value_2 = (wide_1 * (uint128)0xAAAAAAAAAAAAAAABLL) >> 64;
        if (!fseek(stream, 0, 0)) {
            pointer_3 = 0;
            value_3 = 0;
            value_4 = 0;
            size = 4 * (value_2 >> 1) + 0x100000;
            do {
                value_39 = value_4;
                if (fread(ptr_, 1u, 0x1Bu, stream) != 27)
                    goto LABEL_67;
                if (ptr_[0] != 1399285583)
                    goto LABEL_67;
                value_5 = value_37;
                if (fread(s1, 1u, value_37, stream) != value_5)
                    goto LABEL_67;
                value_6 = value_5;
                if (value_5) {
                    value_7 = value_39;
                    value_8 = 1;
                    value_38 = value_6;
                    while (1) {
                        value_9 = (uint8)s1[value_8 - 1];
                        if (value_1) {
                            value_10 = value_7 + value_9;
                            if (value_7 + value_9 <= value_3) {
                                pointer_4 = pointer_3;
                            } else {
                                value_11 = value_3 == 0;
                                value_3 *= 2LL;
                                if (value_11)
                                    value_3 = 0x10000;
                                if (value_3 >= size)
                                    value_3 = size;
                                if (value_10 > value_3)
                                    goto LABEL_67;
                                realloc_thunk_2 = realloc_thunk(pointer_3, value_3);
                                value_10 = value_7 + value_9;
                                pointer_4 = (uint32 *)realloc_thunk_2;
                                if (!realloc_thunk_2)
                                    goto LABEL_67;
                            }
                            text_1 = (char *)pointer_4 + value_7;
                            value_14 = value_10;
                            value_15 = fread(text_1, 1u, value_9, stream);
                            value_4 = value_14;
                            value_13 = 1;
                            pointer_3 = pointer_4;
                            if (value_15 != value_9)
                                goto LABEL_67;
                        } else {
                            value_12 = fseek(stream, (uint8)s1[value_8 - 1], 1);
                            value_4 = value_7;
                            value_13 = 3 * (value_12 != 0);
                        }
                        value_1 = value_13 + ((uint32)value_9 != 255);
                        if (value_8 < value_38) {
                            ++value_8;
                            value_7 = value_4;
                            if ((uint32)value_1 < 2)
                                continue;
                        }
                        goto LABEL_27;
                    }
                }
                value_4 = value_39;
            LABEL_27:;
            } while (value_1 < 2);
            if (value_1 == 2 && value_4 >= 0x10 && !(*pointer_3 ^ 0x726F7603 | *(uint32 *)((char *)pointer_3 + 3) ^ 0x73696272)) {
                value_16 = *(uint32 *)((char *)pointer_3 + 7);
                if (value_4 - 15 >= value_16) {
                    value_17 = (uint32)(value_16 + 4);
                    value_18 = *(uint32 *)((char *)pointer_3 + value_17 + 7);
                    if (value_18) {
                        value_19 = value_17 + 11;
                        pointer_7 = pointer_3;
                        value_39 = value_4;
                        value_38 = value_4 - 4;
                        do {
                            if (LOW32(vector_1.m256_f32[6]))
                                break;
                            if (value_19 + 4 > value_4)
                                break;
                            value_28 = *(uint32 *)((char *)pointer_3 + value_19);
                            if (value_38 - value_19 < value_28)
                                break;
                            if ((uint32)value_28 >= 0x18) {
                                pointer_5 = (uint32 *)((char *)pointer_3 + value_19);
                                if (!strncasecmp((char *)pointer_3 + value_19 + 4, "METADATA_BLOCK_PICTURE=", 0x17u)) {
                                    malloc_thunk_4 = malloc_thunk(value_28);
                                    pointer_3 = pointer_7;
                                    value_4 = value_39;
                                    if (malloc_thunk_4) {
                                        malloc_thunk_5 = (void *)malloc_thunk_4;
                                        value_29 = 0;
                                        value_30 = 0;
                                        value_31 = 0;
                                        value_32 = 0;
                                        while (1) {
                                            value_33 = *((uint8 *)pointer_5 + value_32 + 27);
                                            if ((uint8)(value_33 - 65) <= 0x19u) {
                                                value_34 = value_33 - 65;
                                                goto LABEL_92;
                                            }
                                            if ((uint8)(value_33 - 97) <= 0x19u) {
                                                value_34 = value_33 - 71;
                                                goto LABEL_92;
                                            }
                                            if ((uint8)(value_33 - 48) <= 9u) {
                                                value_34 = value_33 + 4;
                                                goto LABEL_92;
                                            }
                                            if (value_33 == 43)
                                                break;
                                            if (value_33 == 47) {
                                                value_34 = 63;
                                                goto LABEL_92;
                                            }
                                        LABEL_81:
                                            if (value_28 - 23 == ++value_32) {
                                                ((void (*)())read_flac_picture_block)(malloc_thunk_4, value_29, &vector_1, 0.0);
                                                free_thunk(malloc_thunk_5);
                                                LOW32(value_28) = *pointer_5;
                                                goto LABEL_71;
                                            }
                                        }
                                        value_34 = 62;
                                    LABEL_92:
                                        value_30 = value_34 | (value_30 << 6);
                                        if (value_31 >= 2) {
                                            value_31 -= 2;
                                            *(uint8 *)(malloc_thunk_4 + value_29++) = value_30 >> value_31;
                                        } else {
                                            value_31 += 6;
                                        }
                                        goto LABEL_81;
                                    }
                                } else {
                                LABEL_71:
                                    pointer_3 = pointer_7;
                                    value_4 = value_39;
                                }
                            }
                            value_19 += (uint32)(value_28 + 4);
                            --value_18;
                        } while (value_18);
                    }
                }
            }
        LABEL_67:
            free_thunk(pointer_3);
        }
    } else {
        current_song_file_type = song_file_type;
        if (fread(s1, 1u, 0xAu, stream) == 10 && !(*(uint16 *)s1 ^ 0x4449 | (uint8)s1[2] ^ 0x33)) {
            value_25 = ((BYTE2(value_35) & 0x7F) << 21) | ((HIGH8(value_35) & 0x7F) << 14) | ((uint8)(value_36 & 0x7F) << 7);
            value_26 = BYTE1(value_36) & 0x7F;
            value_27 = value_26 + value_25 + 10;
            if ((value_35 & 0x1000) == 0)
                value_27 = value_26 + value_25;
            value_21 = value_27 + 10;
        } else {
            value_21 = 0;
        }
        ((char (*)())read_id3_cover_picture)(stream);
        if (current_song_file_type == 2 && !LOW32(vector_1.m256_f32[6]) && !fseek(stream, value_21, 0) &&
            fread(ptr_, 1u, 4u, stream) == 4 && ptr_[0] == 1130450022) {
            value_22 = value_21 + 4;
            do {
                if (fseek(stream, value_22, 0) || fread(ptr_, 1u, 4u, stream) != 4)
                    break;
                value_23 = ptr_[0];
                value_24 = (BYTE1(ptr_[0]) << 16) | (BYTE2(ptr_[0]) << 8) | (uint32)HIGH8(ptr_[0]);
                if ((ptr_[0] & 0x7F) == 6 && *(uint64 *)&vector_1.m256_f32[4] + 0x10000LL >= value_24) {
                    malloc_thunk_2 = malloc_thunk((value_24 == 0) + value_24);
                    if (malloc_thunk_2) {
                        malloc_thunk_3 = (void *)malloc_thunk_2;
                        if (!fseek(stream, value_22 + 4, 0) && fread(malloc_thunk_3, 1u, value_24, stream) == value_24)
                            ((void (*)())read_flac_picture_block)(malloc_thunk_3, value_24, &vector_1, 0.0);
                        free_thunk(malloc_thunk_3);
                    }
                }
                if (value_23 < 0)
                    break;
                value_22 += value_24 + 4;
            } while (!LOW32(vector_1.m256_f32[6]));
        }
    }
    fclose(stream);
    *pointer_6 = *(uint64 *)&vector_1.m256_f32[2];
    return *(uint64 *)vector_1.m256_f32;
}

// Finds the picture frame of an ID3 tag.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/loader/audio_decode.s.
char read_id3_cover_picture(FILE *stream, int64 arg_1, int64 arg_2) {
    uint64 malloc_thunk_2, value_3, value_5, value_7, value_8, value_11, value_13, value_15, value_20, value_22, value_27, value_29,
        value_30, value_34;
    uint64 value_36, value_37, value_39, value_42, value_44, value_45, value_46, n, value_47, value_49, value_54;
    uint8 value_1, value_16, value_17, value_38, value_50, value_51;
    Vec128 vector_1, vector_2;
    uint32 value_2;
    int value_4, value_14, value_21, value_31, value_32, value_33, value_48;
    char value_6, value_9, value_52, value_56;
    int64 value_10, decode_id3_syncsafe_size_2, value_12, value_18, value_19, value_23, value_24, value_25, value_26, value_35, value_40,
        value_43, value_55;
    bool value_28;
    int64 value_41;
    uint16 ptr_;
    uint32 value_53;
    uint32 *malloc_thunk_3;
    char *text;
    uint8 *pointer_1;
    uint8 *pointer_2;
    char *s2;
    void *malloc_thunk_4;

    LOW32(malloc_thunk_2) = fseek(stream, arg_1, 0);
    if (!(uint32)malloc_thunk_2) {
        malloc_thunk_2 = fread(&ptr_, 1u, 0xAu, stream);
        if (malloc_thunk_2 == 10) {
            value_1 = value_51;
            LOW8(malloc_thunk_2) = (ptr_ ^ 0x4449 | value_50 ^ 0x33) != 0;
            if (!((uint8)malloc_thunk_2 | ((uint8)(value_51 - 5) < 0xFDu))) {
                malloc_thunk_2 = value_51 != 2;
                value_49 = 4 * malloc_thunk_2 + 6;
                vector_1 = v_psllvd(v_pmovzxbd((Vec128)(value_53 & (uint128)audio_decode_block_ab6c10)), (Vec128)audio_decode_block_ab8dc0);
                vector_2 = (Vec128)(*(uint128 *)&vector_1 | *(uint128 *)&PUT_DOWN(v_pshufd(vector_1, 238)));
                value_2 = v_pshufd(vector_2, 85).m128i_u32[0];
                value_3 = vector_2.m128i_i32[0] | value_2;
                if (value_49 <= value_3) {
                    malloc_thunk_2 = AT(uint64, arg_2, 16) + 0x100000LL;
                    if (malloc_thunk_2 >= value_3) {
                        malloc_thunk_2 = (uint64)malloc_thunk(vector_2.m128i_i32[0] | value_2);
                        if (malloc_thunk_2) {
                            malloc_thunk_4 = (void *)malloc_thunk_2;
                            value_4 = fseek(stream, arg_1 + 10, 0);
                            malloc_thunk_3 = (uint32 *)malloc_thunk_4;
                            if (value_4)
                                goto LABEL_26;
                            value_5 = fread(malloc_thunk_4, 1u, vector_2.m128i_i32[0] | value_2, stream);
                            malloc_thunk_3 = (uint32 *)malloc_thunk_4;
                            if (value_5 != value_3)
                                goto LABEL_26;
                            value_6 = value_52;
                            if (value_52 < 0 && value_1 < 4u) {
                                value_7 = 0;
                                value_8 = 0;
                                do {
                                    value_9 = *((uint8 *)malloc_thunk_3 + value_8);
                                    *((uint8 *)malloc_thunk_3 + value_7) = value_9;
                                    if (value_9 == -1 && value_8 + 1 < value_3 && !*((uint8 *)malloc_thunk_3 + value_8 + 1))
                                        ++value_8;
                                    ++value_8;
                                    ++value_7;
                                } while (value_8 < value_3);
                            } else {
                                value_7 = vector_2.m128i_i32[0] | value_2;
                            }
                            value_10 = 0;
                            if ((value_6 & 0x40) != 0 && value_1 >= 3u && value_7 >= 4) {
                                if (value_1 == 3) {
                                    value_10 = swap_bytes32(*malloc_thunk_3) + 4LL;
                                } else {
                                    decode_id3_syncsafe_size_2 = decode_id3_syncsafe_size(malloc_thunk_3);
                                    malloc_thunk_3 = (uint32 *)malloc_thunk_4;
                                    value_10 = decode_id3_syncsafe_size_2;
                                }
                            }
                            value_56 = value_6;
                            value_11 = value_10 + value_49;
                            if (value_10 + value_49 > value_7) {
                            LABEL_26:
                                LOW8(malloc_thunk_2) = free_thunk(malloc_thunk_3);
                                return malloc_thunk_2;
                            }
                            value_12 = 0;
                            text = "APIC";
                            if (value_1 == 2)
                                text = "PIC";
                            LOW8(value_12) = value_1 != 2;
                            s2 = text;
                            value_13 = value_12 + 3;
                            value_14 = 192;
                            if (value_1 == 4)
                                value_14 = 12;
                            n = value_13;
                            value_48 = value_14;
                            while (1) {
                                if (!*((uint8 *)malloc_thunk_3 + value_10) || AT(uint32, arg_2, 24))
                                    goto LABEL_26;
                                pointer_1 = (uint8 *)malloc_thunk_3 + value_10;
                                value_16 = *((uint8 *)malloc_thunk_3 + value_10 + 4);
                                if (value_1 == 2) {
                                    value_17 = pointer_1[6];
                                    LOW8(value_18) = pointer_1[7];
                                    value_19 = pointer_1[5];
                                    value_20 = value_19 | (pointer_1[3] << 16) | (value_16 << 8);
                                } else {
                                    LOW8(value_19) = pointer_1[5];
                                    value_17 = pointer_1[6];
                                    value_18 = pointer_1[7];
                                    value_20 = value_18 | (value_16 << 24) | ((uint8)value_19 << 16) | (value_17 << 8);
                                }
                                if (value_1 == 4 && ((value_16 | value_18 | value_17 | value_19) & 0x80u) == 0LL) {
                                    value_21 = value_16 & 0x7F;
                                    value_22 = value_11;
                                    value_23 = value_18 & 0x7F;
                                    value_24 = (uint32)(value_21 << 21);
                                    value_25 = (uint8)(value_19 & 0x7F) << 14;
                                    value_26 = (uint8)(value_17 & 0x7F) << 7;
                                    value_55 = value_22;
                                    value_27 = (value_23 | value_26 | (value_25 + value_24)) + value_22;
                                    value_47 = value_23 | value_26 | (value_25 + value_24);
                                    value_28 = value_27 + 4 <= value_7;
                                    value_29 = value_27 + 4;
                                    if (value_27 < 0xFFFFFFFFFFFFFFFCLL && value_29 <= value_7) {
                                        value_30 = value_23 + value_55 + value_24 + value_26 + value_25 + 1;
                                        do {
                                            value_28 = (uint8)(*((uint8 *)malloc_thunk_3 + value_30 - 1) - 65) < 0x1Au ||
                                                       (uint8)(*((uint8 *)malloc_thunk_3 + value_30 - 1) - 48) < 0xAu;
                                            if (!value_28)
                                                break;
                                        } while (value_30++ < value_29);
                                    }
                                    if (value_27 >= value_7) {
                                        value_11 = value_55;
                                    } else {
                                        value_11 = value_55;
                                        if (!value_28) {
                                            while (!*((uint8 *)malloc_thunk_3 + value_27)) {
                                                if (++value_27 >= value_7)
                                                    goto LABEL_54;
                                            }
                                        }
                                    }
                                    if (value_27 == value_7 || value_28 ||
                                        (value_54 = value_20,
                                         value_31 = is_id3_frame_or_padding(malloc_thunk_3, value_20 + value_11, value_7),
                                         value_11 = value_55, value_20 = value_54, malloc_thunk_3 = (uint32 *)malloc_thunk_4, !value_31)) {
                                    LABEL_54:
                                        value_20 = value_47;
                                    }
                                }
                                if (value_20 > value_7 - value_11)
                                    goto LABEL_26;
                                value_54 = value_20;
                                value_55 = value_10;
                                value_32 = 0;
                                if (value_1 >= 3u)
                                    value_32 = pointer_1[9];
                                value_33 = memcmp(pointer_1, s2, n);
                                malloc_thunk_3 = (uint32 *)malloc_thunk_4;
                                value_15 = value_54;
                                if (!(value_33 | value_48 & value_32))
                                    break;
                            LABEL_33:
                                value_10 = value_15 + value_49 + value_55;
                                value_11 = value_10 + value_49;
                                if (value_10 + value_49 > value_7)
                                    goto LABEL_26;
                            }
                            pointer_2 = &pointer_1[value_49];
                            if (value_1 == 4) {
                                value_34 = value_54 - 4;
                                value_35 = (uint8)value_32 & (value_54 >= 4);
                                pointer_2 += 4 * value_35;
                                if (!(uint8)value_35)
                                    value_34 = value_54;
                                if (value_56 >= 0 && (value_32 & 2) == 0)
                                    goto LABEL_73;
                                if (!value_34) {
                                    value_34 = 0;
                                    value_39 = 2;
                                    value_41 = 0;
                                    goto LABEL_81;
                                }
                                value_36 = 0;
                                value_37 = 0;
                                do {
                                    value_38 = pointer_2[value_36];
                                    pointer_2[value_37] = value_38;
                                    if (value_38 == 0xFF && value_36 + 1 < value_34 && !pointer_2[value_36 + 1])
                                        ++value_36;
                                    ++value_36;
                                    ++value_37;
                                } while (value_36 < value_34);
                            } else {
                                value_37 = value_54;
                            }
                            value_39 = 4;
                            value_34 = value_37;
                            if (value_1 == 2) {
                            LABEL_79:
                                value_41 = 0;
                                if (value_39 < value_34)
                                    value_41 = pointer_2[value_39] == 3;
                            LABEL_81:
                                value_42 = value_39 + 1024;
                                if (value_34 < value_39 + 1024)
                                    value_42 = value_34;
                                if (value_39 + 1 < value_42) {
                                    value_43 = (int64)&pointer_2[value_39 + 1];
                                    value_44 = ~value_39;
                                    value_45 = value_44 + value_42;
                                    value_46 = value_34 + value_44;
                                    while (value_46 < 9 || *(uint16 *)value_43 ^ 0xD8FF | AT(uint8, value_43, 2) ^ 0xFF &&
                                                               *(uint64 *)value_43 != 0xA1A0A0D474E5089LL) {
                                        ++value_43;
                                        --value_46;
                                        if (!--value_45)
                                            goto LABEL_33;
                                    }
                                    keep_cover_picture((void *)arg_2, value_43, value_46, value_41);
                                    value_15 = value_54;
                                    malloc_thunk_3 = (uint32 *)malloc_thunk_4;
                                }
                                goto LABEL_33;
                            }
                        LABEL_73:
                            value_39 = 2;
                            if (value_34 >= 2) {
                                value_40 = 1;
                                while (pointer_2[value_40]) {
                                    if (value_34 == ++value_40) {
                                        value_40 = value_34;
                                        break;
                                    }
                                }
                                value_39 = value_40 + 1;
                            }
                            goto LABEL_79;
                        }
                    }
                }
            }
        }
    }
    return malloc_thunk_2;
}
#endif

// Turns a four byte syncsafe number into an integer.
int64 decode_id3_syncsafe_size(uint32 *pointer_1) {
    Vec128 vector_1, vector_2;

    vector_1 = v_psllvd(v_pmovzxbd((Vec128)(*pointer_1 & (uint128)audio_decode_block_ab6c10)), (Vec128)audio_decode_block_ab8dc0);
    vector_2 = (Vec128)(*(uint128 *)&vector_1 | *(uint128 *)&PUT_DOWN(v_pshufd(vector_1, 238)));
    return vector_2.m128i_i32[0] | v_pshufd(vector_2, 85).m128i_u32[0];
}

// Converts an ID3 text field of any encoding to UTF-8.
void decode_id3_text(char *text_1, uint64 arg_1, char *text_2, uint64 arg_2) {
    char value_1, value_11, value_15;
    uint64 value_2, value_6, value_7, value_12, value_13, value_14;
    bool value_3;
    int value_4, value_8, value_9;
    int64 value_5, value_16;
    uint32 value_10;

    if (!arg_2) {
        *text_1 = 0;
        return;
    }
    value_1 = *text_2;
    value_2 = arg_2 - 1;
    value_3 = *text_2 == 2;
    if (*text_2 != 1 || arg_2 < 3) {
        value_5 = 0;
        if (arg_2 != 1)
            goto LABEL_13;
    LABEL_42:
        value_6 = 0;
        goto LABEL_50;
    }
    value_4 = (uint8)text_2[1];
    if (value_4 == 254) {
        if (text_2[2] == -1)
            goto LABEL_6;
    } else if (value_4 == 255 && text_2[2] == -2) {
    LABEL_6:
        value_5 = 2;
        value_3 = (uint8)value_4 == 0xFE;
        if (value_2 <= 2)
            goto LABEL_42;
        goto LABEL_13;
    }
    value_5 = 0;
    value_3 = 0;
    if (!value_2)
        goto LABEL_42;
LABEL_13:
    value_6 = 0;
    while (1) {
        value_7 = value_5 + 1;
        if ((uint8)(value_1 - 1) > 1u) {
            value_10 = (uint8)text_2[value_5 + 1];
        } else {
            if (value_7 >= value_2)
                goto LABEL_50;
            value_8 = (uint8)text_2[value_5 + 1];
            if (value_3) {
                value_9 = (uint8)text_2[value_7 + 1];
                value_8 <<= 8;
            } else {
                value_9 = (uint8)text_2[value_7 + 1] << 8;
            }
            value_10 = value_8 | value_9;
            value_11 = 63;
            value_7 = value_5 + 2;
            if ((value_10 & 0xF800) == 0xD800)
                goto LABEL_29;
        }
        if (!value_10) {
            value_12 = value_6;
        LABEL_34:
            if (value_1 != 3)
                goto LABEL_49;
            goto LABEL_37;
        }
        if (value_1 != 3 && value_10 > 0x7F) {
            if (value_10 > 0x7FF) {
                value_12 = value_6 + 3;
                if (value_6 + 3 >= arg_1)
                    goto LABEL_50;
                text_1[value_6] = (value_10 >> 12) | 0xE0;
                text_1[value_6 + 1] = (value_10 >> 6) & 0x3F | 0x80;
                text_1[value_6 + 2] = value_10 & 0x3F | 0x80;
            } else {
                value_12 = value_6 + 2;
                if (value_6 + 2 >= arg_1)
                    goto LABEL_50;
                text_1[value_6] = (value_10 >> 6) | 0xC0;
                text_1[value_6 + 1] = value_10 & 0x3F | 0x80;
            }
            goto LABEL_14;
        }
        value_11 = value_10;
    LABEL_29:
        value_12 = value_6 + 1;
        if (value_6 + 1 >= arg_1)
            break;
        text_1[value_6] = value_11;
    LABEL_14:
        value_5 = value_7;
        value_6 = value_12;
        if (value_7 >= value_2)
            goto LABEL_34;
    }
    value_12 = value_6;
    if (value_1 != 3)
        goto LABEL_49;
LABEL_37:
    if (!value_12)
        goto LABEL_42;
    value_13 = value_12 - 1;
    while (1) {
        value_14 = value_13;
        if (value_13-- == 0)
            break;
        value_15 = text_1[value_14];
        if (value_15 >= -64)
            goto LABEL_44;
    }
    value_15 = *text_1;
LABEL_44:
    value_16 = 1;
    if (value_15 < 0) {
        value_16 = 4;
        if ((uint8)value_15 <= 0xEFu)
            value_16 = 2 - (((uint8)value_15 < 0xE0u) - 1LL);
    }
    if (value_14 + value_16 > value_12)
        value_12 = value_14;
LABEL_49:
    value_6 = value_12;
LABEL_50:
    text_1[value_6] = 0;
}

// Takes TITLE and ARTIST from FLAC comment metadata.
void read_flac_comment_tags(int64 arg_1, int64 arg_2) {
    int value_1;
    uint64 value_2, value_3, value_4, value_8, value_9;
    uint32 value_5, value_6, value_10, value_11;
    bool value_7;
    uint8 value_12, value_13;
    char *text_1;
    uint8 *pointer_1;
    uint8 *pointer_2;
    char *text_2;
    char *text_3;
    uint8 *pointer_3;
    uint8 *pointer_4;

    if (*(uint32 *)arg_2 == 4) {
        value_1 = AT(uint32, arg_2, 40);
        if (value_1) {
            text_1 = *(char **)(arg_2 + 48);
            if (text_1) {
                do {
                    value_2 = *(int *)text_1;
                    if (value_2 >= 7) {
                        if (!strncasecmp(text_1 + 4, "TITLE=", 6u) && (pointer_1 = *(uint8 **)arg_1, !**(uint8 **)arg_1)) {
                            text_3 = (char *)(text_1 + 10);
                            value_8 = (uint32)(value_2 - 6);
                            value_9 = AT(uint64, arg_1, 16);
                            if (value_9 <= value_8) {
                                value_10 = value_9 - 1;
                                value_11 = value_10;
                                while (1) {
                                    value_7 = value_11-- == 0;
                                    if (value_7)
                                        break;
                                    value_8 = value_10;
                                    value_10 = value_11;
                                    if (text_3[value_8] >= -64)
                                        goto LABEL_23;
                                }
                                value_8 = 0;
                            }
                        LABEL_23:
                            memcpy(*(void **)arg_1, text_3, value_8);
                            pointer_1[value_8] = 0;
                            value_12 = *pointer_1;
                            if (*pointer_1) {
                                pointer_3 = pointer_1 + 1;
                                do {
                                    if (value_12 <= 0x1Fu)
                                        *(pointer_3 - 1) = 32;
                                    value_12 = *pointer_3++;
                                } while (value_12);
                            }
                        } else if ((uint32)value_2 != 7 && !strncasecmp(text_1 + 4, "ARTIST=", 7u)) {
                            pointer_2 = *(uint8 **)(arg_1 + 8);
                            if (!*pointer_2) {
                                text_2 = (char *)(text_1 + 11);
                                value_3 = (uint32)(value_2 - 7);
                                value_4 = AT(uint64, arg_1, 16);
                                if (value_4 <= value_3) {
                                    value_5 = value_4 - 1;
                                    value_6 = value_5;
                                    while (1) {
                                        value_7 = value_6-- == 0;
                                        if (value_7)
                                            break;
                                        value_3 = value_5;
                                        value_5 = value_6;
                                        if (text_2[value_3] >= -64)
                                            goto LABEL_29;
                                    }
                                    value_3 = 0;
                                }
                            LABEL_29:
                                memcpy(*(void **)(arg_1 + 8), text_2, value_3);
                                pointer_2[value_3] = 0;
                                value_13 = *pointer_2;
                                if (*pointer_2) {
                                    pointer_4 = pointer_2 + 1;
                                    do {
                                        if (value_13 <= 0x1Fu)
                                            *(pointer_4 - 1) = 32;
                                        value_13 = *pointer_4++;
                                    } while (value_13);
                                }
                            }
                        }
                    }
                    --value_1;
                    text_1 += value_2 + 4;
                } while (value_1);
            }
        }
    }
}

// Copies a JPEG or PNG cover if it fits and ranks high enough.
void keep_cover_picture(void *pointer_1, int64 arg_1, int arg_2, int64 arg_3) {
    int value_1;
    uint64 value_2, value_3, value_4;
    void *pointer_2;
    void *malloc_thunk_2;
    void *malloc_thunk_3;

    if (*(uint64 *)&arg_2 >= 9u && (!(*(uint16 *)arg_1 ^ 0xD8FF | AT(uint8, arg_1, 2) ^ 0xFF) || *(uint64 *)arg_1 == 0xA1A0A0D474E5089LL) &&
        *(uint64 *)&arg_2 <= *((uint64 *)pointer_1 + 2)) {
        pointer_2 = *(void **)pointer_1;
        if (*(uint64 *)pointer_1 == 0 || (uint32)arg_3 != 0) {
            value_1 = arg_3;
            value_2 = *(uint64 *)&arg_2;
            malloc_thunk_2 = (void *)malloc_thunk(arg_2);
            if (malloc_thunk_2) {
                value_3 = value_2;
                value_4 = value_2;
                malloc_thunk_3 = malloc_thunk_2;
                memcpy(malloc_thunk_2, (void *)arg_1, value_4);
                free_thunk(pointer_2);
                *(uint64 *)pointer_1 = malloc_thunk_3;
                *((uint64 *)pointer_1 + 1) = value_3;
                *((uint32 *)pointer_1 + 6) = value_1;
            }
        }
    }
}

// Checks that a position holds a frame ID, zero padding or the tag's end.
int64 is_id3_frame_or_padding(int64 arg_1, uint64 arg_2, uint64 arg_3) {
    bool value_1;
    uint64 value_2;

    value_1 = arg_2 + 4 <= arg_3;
    if (value_1 && arg_2 < 0xFFFFFFFFFFFFFFFCLL) {
        value_2 = arg_2 + 1;
        do {
            value_1 = (uint8)(*(uint8 *)(arg_1 + value_2 - 1) - 65) < 0x1Au || (uint8)(*(uint8 *)(arg_1 + value_2 - 1) - 48) < 0xAu;
            if (!value_1)
                break;
        } while (value_2++ < arg_2 + 4);
    }
    if (!value_1 && arg_2 < arg_3) {
        do {
            if (AT(uint8, arg_1, arg_2))
                break;
            ++arg_2;
        } while (arg_2 < arg_3);
    }
    return (arg_2 == arg_3) | (uint8)value_1;
}
