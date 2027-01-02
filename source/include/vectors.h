// The vector instructions of the processor, each by its own name: v_mulps(a, b) is the instruction vmulps. Made by tools/make_vectors.py.
#pragma once
FN Vec256 v256_addpd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vaddpd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_addps(Vec256 a, Vec256 b) { Vec256 r; __asm__("vaddps %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_andnps(Vec256 a, Vec256 b) { Vec256 r; __asm__("vandnps %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_andpd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vandpd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
#define v256_blendpd(a, b, n) __extension__({ Vec256 a_ = (a); Vec256 b_ = (b); Vec256 r_; __asm__("vblendpd %3, %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "x"(b_.f8), "i"((int)(n))); r_; })
#define v256_blendps(a, b, n) __extension__({ Vec256 a_ = (a); Vec256 b_ = (b); Vec256 r_; __asm__("vblendps %3, %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "x"(b_.f8), "i"((int)(n))); r_; })
FN Vec256 v256_blendvpd(Vec256 a, Vec256 b, Vec256 c) { Vec256 r; __asm__("vblendvpd %3, %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8), "x"(c.f8)); return r; }
FN Vec256 v256_blendvps(Vec256 a, Vec256 b, Vec256 c) { Vec256 r; __asm__("vblendvps %3, %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8), "x"(c.f8)); return r; }
FN Vec256 v256_cmplepd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vcmplepd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_cmpleps(Vec256 a, Vec256 b) { Vec256 r; __asm__("vcmpleps %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_cmpltpd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vcmpltpd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_cmpltps(Vec256 a, Vec256 b) { Vec256 r; __asm__("vcmpltps %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_cmpnltps(Vec256 a, Vec256 b) { Vec256 r; __asm__("vcmpnltps %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_cmpordpd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vcmpordpd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_cmpordps(Vec256 a, Vec256 b) { Vec256 r; __asm__("vcmpordps %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_cmpunordps(Vec256 a, Vec256 b) { Vec256 r; __asm__("vcmpunordps %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_cvtdq2pd(Vec128 a) { Vec256 r; __asm__("vcvtdq2pd %1, %0" : "=x"(r.f8) : "x"(a.f4)); return r; }
FN Vec256 v256_cvtdq2ps(Vec256 a) { Vec256 r; __asm__("vcvtdq2ps %1, %0" : "=x"(r.f8) : "x"(a.f8)); return r; }
FN Vec128 v256_cvtpd2ps(Vec256 a) { Vec128 r; __asm__("vcvtpd2psy %1, %0" : "=x"(r.f4) : "x"(a.f8)); return r; }
FN Vec256 v256_cvtps2pd(Vec128 a) { Vec256 r; __asm__("vcvtps2pd %1, %0" : "=x"(r.f8) : "x"(a.f4)); return r; }
FN Vec128 v256_cvttpd2dq(Vec256 a) { Vec128 r; __asm__("vcvttpd2dqy %1, %0" : "=x"(r.f4) : "x"(a.f8)); return r; }
FN Vec256 v256_cvttps2dq(Vec256 a) { Vec256 r; __asm__("vcvttps2dq %1, %0" : "=x"(r.f8) : "x"(a.f8)); return r; }
FN Vec256 v256_divpd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vdivpd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_divps(Vec256 a, Vec256 b) { Vec256 r; __asm__("vdivps %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_fmadd132ps(Vec256 a, Vec256 b, Vec256 c) { __asm__("vfmadd132ps %2, %1, %0" : "+x"(a.f8) : "x"(b.f8), "x"(c.f8)); return a; }
FN Vec256 v256_fmadd213pd(Vec256 a, Vec256 b, Vec256 c) { __asm__("vfmadd213pd %2, %1, %0" : "+x"(a.f8) : "x"(b.f8), "x"(c.f8)); return a; }
FN Vec256 v256_fmadd213ps(Vec256 a, Vec256 b, Vec256 c) { __asm__("vfmadd213ps %2, %1, %0" : "+x"(a.f8) : "x"(b.f8), "x"(c.f8)); return a; }
FN Vec256 v256_fmadd231pd(Vec256 a, Vec256 b, Vec256 c) { __asm__("vfmadd231pd %2, %1, %0" : "+x"(a.f8) : "x"(b.f8), "x"(c.f8)); return a; }
FN Vec256 v256_fmadd231ps(Vec256 a, Vec256 b, Vec256 c) { __asm__("vfmadd231ps %2, %1, %0" : "+x"(a.f8) : "x"(b.f8), "x"(c.f8)); return a; }
FN Vec256 v256_fmsub213ps(Vec256 a, Vec256 b, Vec256 c) { __asm__("vfmsub213ps %2, %1, %0" : "+x"(a.f8) : "x"(b.f8), "x"(c.f8)); return a; }
FN Vec256 v256_fnmadd213ps(Vec256 a, Vec256 b, Vec256 c) { __asm__("vfnmadd213ps %2, %1, %0" : "+x"(a.f8) : "x"(b.f8), "x"(c.f8)); return a; }
FN Vec256 v256_fnmadd231ps(Vec256 a, Vec256 b, Vec256 c) { __asm__("vfnmadd231ps %2, %1, %0" : "+x"(a.f8) : "x"(b.f8), "x"(c.f8)); return a; }
FN Vec256 v256_maskmovps(Vec256 mask, Vec256 b) { for (unsigned i = 0; i < sizeof(b) / 4; i++) if (((int *)&mask)[i] >= 0) ((int *)&b)[i] = 0; return b; }
FN Vec256 v256_maxps(Vec256 a, Vec256 b) { Vec256 r; __asm__("vmaxps %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_minps(Vec256 a, Vec256 b) { Vec256 r; __asm__("vminps %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_mulpd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vmulpd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_mulps(Vec256 a, Vec256 b) { Vec256 r; __asm__("vmulps %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pabsd(Vec256 a) { Vec256 r; __asm__("vpabsd %1, %0" : "=x"(r.f8) : "x"(a.f8)); return r; }
FN Vec256 v256_packssdw(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpackssdw %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_packsswb(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpacksswb %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_packusdw(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpackusdw %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_packuswb(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpackuswb %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_paddb(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpaddb %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_paddd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpaddd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_paddq(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpaddq %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_paddw(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpaddw %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
#define v256_palignr(a, b, n) __extension__({ Vec256 a_ = (a); Vec256 b_ = (b); Vec256 r_; __asm__("vpalignr %3, %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "x"(b_.f8), "i"((int)(n))); r_; })
FN Vec256 v256_pandn(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpandn %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
#define v256_pblendd(a, b, n) __extension__({ Vec256 a_ = (a); Vec256 b_ = (b); Vec256 r_; __asm__("vpblendd %3, %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "x"(b_.f8), "i"((int)(n))); r_; })
FN Vec256 v256_pblendvb(Vec256 a, Vec256 b, Vec256 c) { Vec256 r; __asm__("vpblendvb %3, %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8), "x"(c.f8)); return r; }
#define v256_pblendw(a, b, n) __extension__({ Vec256 a_ = (a); Vec256 b_ = (b); Vec256 r_; __asm__("vpblendw %3, %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "x"(b_.f8), "i"((int)(n))); r_; })
FN Vec256 v256_pbroadcastb(Vec128 a) { Vec256 r; __asm__("vpbroadcastb %1, %0" : "=x"(r.f8) : "x"(a.f4)); return r; }
FN Vec256 v256_pbroadcastw(Vec128 a) { Vec256 r; __asm__("vpbroadcastw %1, %0" : "=x"(r.f8) : "x"(a.f4)); return r; }
FN Vec256 v256_pcmpeqb(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpcmpeqb %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pcmpeqd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpcmpeqd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pcmpeqq(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpcmpeqq %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pcmpeqw(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpcmpeqw %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pcmpgtb(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpcmpgtb %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pcmpgtd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpcmpgtd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pcmpgtq(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpcmpgtq %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
#define v256_perm2f128(a, b, n) __extension__({ Vec256 a_ = (a); Vec256 b_ = (b); Vec256 r_; __asm__("vperm2f128 %3, %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "x"(b_.f8), "i"((int)(n))); r_; })
#define v256_perm2i128(a, b, n) __extension__({ Vec256 a_ = (a); Vec256 b_ = (b); Vec256 r_; __asm__("vperm2i128 %3, %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "x"(b_.f8), "i"((int)(n))); r_; })
FN Vec256 v256_permd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpermd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
#define v256_permilps(a, n) __extension__({ Vec256 a_ = (a); Vec256 r_; __asm__("vpermilps %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "i"((int)(n))); r_; })
#define v256_permpd(a, n) __extension__({ Vec256 a_ = (a); Vec256 r_; __asm__("vpermpd %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "i"((int)(n))); r_; })
FN Vec256 v256_permps(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpermps %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
#define v256_permq(a, n) __extension__({ Vec256 a_ = (a); Vec256 r_; __asm__("vpermq %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "i"((int)(n))); r_; })
FN Vec256 v256_pmaddubsw(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpmaddubsw %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pmaddwd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpmaddwd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pmaskmovd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpmaskmovd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "m"(b.f8)); return r; }
FN Vec256 v256_pmaxsd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpmaxsd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pmaxub(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpmaxub %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pmaxud(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpmaxud %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pmaxuw(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpmaxuw %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pminsd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpminsd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pminub(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpminub %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pminud(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpminud %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pminuw(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpminuw %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pmovsxbd(Vec128 a) { Vec256 r; __asm__("vpmovsxbd %1, %0" : "=x"(r.f8) : "x"(a.f4)); return r; }
FN Vec256 v256_pmovsxbq(Vec128 a) { Vec256 r; __asm__("vpmovsxbq %1, %0" : "=x"(r.f8) : "x"(a.f4)); return r; }
FN Vec256 v256_pmovsxbw(Vec128 a) { Vec256 r; __asm__("vpmovsxbw %1, %0" : "=x"(r.f8) : "x"(a.f4)); return r; }
FN Vec256 v256_pmovsxdq(Vec128 a) { Vec256 r; __asm__("vpmovsxdq %1, %0" : "=x"(r.f8) : "x"(a.f4)); return r; }
FN Vec256 v256_pmovsxwd(Vec128 a) { Vec256 r; __asm__("vpmovsxwd %1, %0" : "=x"(r.f8) : "x"(a.f4)); return r; }
FN Vec256 v256_pmovzxbd(Vec128 a) { Vec256 r; __asm__("vpmovzxbd %1, %0" : "=x"(r.f8) : "x"(a.f4)); return r; }
FN Vec256 v256_pmovzxbq(Vec128 a) { Vec256 r; __asm__("vpmovzxbq %1, %0" : "=x"(r.f8) : "x"(a.f4)); return r; }
FN Vec256 v256_pmovzxbw(Vec128 a) { Vec256 r; __asm__("vpmovzxbw %1, %0" : "=x"(r.f8) : "x"(a.f4)); return r; }
FN Vec256 v256_pmovzxdq(Vec128 a) { Vec256 r; __asm__("vpmovzxdq %1, %0" : "=x"(r.f8) : "x"(a.f4)); return r; }
FN Vec256 v256_pmovzxwd(Vec128 a) { Vec256 r; __asm__("vpmovzxwd %1, %0" : "=x"(r.f8) : "x"(a.f4)); return r; }
FN Vec256 v256_pmovzxwq(Vec128 a) { Vec256 r; __asm__("vpmovzxwq %1, %0" : "=x"(r.f8) : "x"(a.f4)); return r; }
FN Vec256 v256_pmuldq(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpmuldq %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pmulhuw(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpmulhuw %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pmulld(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpmulld %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pmullw(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpmullw %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pmuludq(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpmuludq %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_pshufb(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpshufb %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
#define v256_pshufd(a, n) __extension__({ Vec256 a_ = (a); Vec256 r_; __asm__("vpshufd %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "i"((int)(n))); r_; })
#define v256_pslld(a, n) __extension__({ Vec256 a_ = (a), r_; __asm__("vpslld %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "i"((int)(n))); r_; })
#define v256_psllq(a, n) __extension__({ Vec256 a_ = (a), r_; __asm__("vpsllq %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "i"((int)(n))); r_; })
FN Vec256 v256_psllvd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpsllvd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_psllvq(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpsllvq %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
#define v256_psllw(a, n) __extension__({ Vec256 a_ = (a), r_; __asm__("vpsllw %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "i"((int)(n))); r_; })
#define v256_psrad(a, n) __extension__({ Vec256 a_ = (a), r_; __asm__("vpsrad %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "i"((int)(n))); r_; })
#define v256_psrld(a, n) __extension__({ Vec256 a_ = (a), r_; __asm__("vpsrld %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "i"((int)(n))); r_; })
#define v256_psrlq(a, n) __extension__({ Vec256 a_ = (a), r_; __asm__("vpsrlq %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "i"((int)(n))); r_; })
FN Vec256 v256_psrlvd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpsrlvd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_psrlvq(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpsrlvq %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
#define v256_psrlw(a, n) __extension__({ Vec256 a_ = (a), r_; __asm__("vpsrlw %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "i"((int)(n))); r_; })
FN Vec256 v256_psubb(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpsubb %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_psubd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpsubd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_psubq(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpsubq %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_psubw(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpsubw %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN int v256_ptestz(Vec256 a, Vec256 b) { int is; __asm__("vptest %2, %1" : "=@ccz"(is) : "x"(a.i8), "x"(b.i8)); return is; }
FN Vec256 v256_punpckhbw(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpunpckhbw %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_punpckhdq(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpunpckhdq %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_punpckhqdq(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpunpckhqdq %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_punpckhwd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpunpckhwd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_punpcklbw(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpunpcklbw %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_punpckldq(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpunpckldq %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_punpcklqdq(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpunpcklqdq %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_punpcklwd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vpunpcklwd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
#define v256_roundpd(a, n) __extension__({ Vec256 a_ = (a); Vec256 r_; __asm__("vroundpd %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "i"((int)(n))); r_; })
#define v256_shufpd(a, b, n) __extension__({ Vec256 a_ = (a); Vec256 b_ = (b); Vec256 r_; __asm__("vshufpd %3, %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "x"(b_.f8), "i"((int)(n))); r_; })
#define v256_shufps(a, b, n) __extension__({ Vec256 a_ = (a); Vec256 b_ = (b); Vec256 r_; __asm__("vshufps %3, %2, %1, %0" : "=x"(r_.f8) : "x"(a_.f8), "x"(b_.f8), "i"((int)(n))); r_; })
FN Vec256 v256_sqrtps(Vec256 a) { Vec256 r; __asm__("vsqrtps %1, %0" : "=x"(r.f8) : "x"(a.f8)); return r; }
FN Vec256 v256_subpd(Vec256 a, Vec256 b) { Vec256 r; __asm__("vsubpd %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_subps(Vec256 a, Vec256 b) { Vec256 r; __asm__("vsubps %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN int v256_testpsz(Vec256 a, Vec256 b) { int is; __asm__("vtestps %2, %1" : "=@ccz"(is) : "x"(a.i8), "x"(b.i8)); return is; }
FN Vec256 v256_unpckhps(Vec256 a, Vec256 b) { Vec256 r; __asm__("vunpckhps %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec256 v256_unpcklps(Vec256 a, Vec256 b) { Vec256 r; __asm__("vunpcklps %2, %1, %0" : "=x"(r.f8) : "x"(a.f8), "x"(b.f8)); return r; }
FN Vec128 v_addpd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vaddpd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_addps(Vec128 a, Vec128 b) { Vec128 r; __asm__("vaddps %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_aesdec(Vec128 a, Vec128 b) { Vec128 r; __asm__("vaesdec %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_aesdeclast(Vec128 a, Vec128 b) { Vec128 r; __asm__("vaesdeclast %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_aesenc(Vec128 a, Vec128 b) { Vec128 r; __asm__("vaesenc %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_aesenclast(Vec128 a, Vec128 b) { Vec128 r; __asm__("vaesenclast %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_aesimc(Vec128 a) { Vec128 r; __asm__("vaesimc %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
#define v_aeskeygenassist(a, n) __extension__({ Vec128 a_ = (a); Vec128 r_; __asm__("vaeskeygenassist %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "i"((int)(n))); r_; })
FN Vec128 v_andnpd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vandnpd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_andnps(Vec128 a, Vec128 b) { Vec128 r; __asm__("vandnps %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
#define v_blendpd(a, b, n) __extension__({ Vec128 a_ = (a); Vec128 b_ = (b); Vec128 r_; __asm__("vblendpd %3, %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "x"(b_.f4), "i"((int)(n))); r_; })
#define v_blendps(a, b, n) __extension__({ Vec128 a_ = (a); Vec128 b_ = (b); Vec128 r_; __asm__("vblendps %3, %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "x"(b_.f4), "i"((int)(n))); r_; })
FN Vec128 v_blendvpd(Vec128 a, Vec128 b, Vec128 c) { Vec128 r; __asm__("vblendvpd %3, %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4), "x"(c.f4)); return r; }
FN Vec128 v_blendvps(Vec128 a, Vec128 b, Vec128 c) { Vec128 r; __asm__("vblendvps %3, %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4), "x"(c.f4)); return r; }
FN Vec128 v_cmpeqsd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpeqsd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpeqss(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpeqss %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmplepd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmplepd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpleps(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpleps %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmplesd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmplesd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpless(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpless %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpltpd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpltpd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpltps(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpltps %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpltsd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpltsd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpltss(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpltss %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpneqpd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpneqpd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpneqps(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpneqps %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpneqsd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpneqsd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpneqss(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpneqss %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpnleps(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpnleps %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpnlesd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpnlesd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpnless(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpnless %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpnltps(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpnltps %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpnltsd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpnltsd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpnltss(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpnltss %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpordsd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpordsd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpordss(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpordss %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cmpunordsd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vcmpunordsd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_cvtdq2pd(Vec128 a) { Vec128 r; __asm__("vcvtdq2pd %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_cvtdq2ps(Vec128 a) { Vec128 r; __asm__("vcvtdq2ps %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_cvtpd2ps(Vec128 a) { Vec128 r; __asm__("vcvtpd2ps %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_cvtps2dq(Vec128 a) { Vec128 r; __asm__("vcvtps2dq %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_cvtps2pd(Vec128 a) { Vec128 r; __asm__("vcvtps2pd %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_cvttpd2dq(Vec128 a) { Vec128 r; __asm__("vcvttpd2dq %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_cvttps2dq(Vec128 a) { Vec128 r; __asm__("vcvttps2dq %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_divpd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vdivpd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_divps(Vec128 a, Vec128 b) { Vec128 r; __asm__("vdivps %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_fmadd132ps(Vec128 a, Vec128 b, Vec128 c) { __asm__("vfmadd132ps %2, %1, %0" : "+x"(a.f4) : "x"(b.f4), "x"(c.f4)); return a; }
FN Vec128 v_fmadd213pd(Vec128 a, Vec128 b, Vec128 c) { __asm__("vfmadd213pd %2, %1, %0" : "+x"(a.f4) : "x"(b.f4), "x"(c.f4)); return a; }
FN Vec128 v_fmadd213ps(Vec128 a, Vec128 b, Vec128 c) { __asm__("vfmadd213ps %2, %1, %0" : "+x"(a.f4) : "x"(b.f4), "x"(c.f4)); return a; }
FN Vec128 v_fmadd231pd(Vec128 a, Vec128 b, Vec128 c) { __asm__("vfmadd231pd %2, %1, %0" : "+x"(a.f4) : "x"(b.f4), "x"(c.f4)); return a; }
FN Vec128 v_fmadd231ps(Vec128 a, Vec128 b, Vec128 c) { __asm__("vfmadd231ps %2, %1, %0" : "+x"(a.f4) : "x"(b.f4), "x"(c.f4)); return a; }
FN Vec128 v_fmsub213ps(Vec128 a, Vec128 b, Vec128 c) { __asm__("vfmsub213ps %2, %1, %0" : "+x"(a.f4) : "x"(b.f4), "x"(c.f4)); return a; }
FN Vec128 v_fmsub231ps(Vec128 a, Vec128 b, Vec128 c) { __asm__("vfmsub231ps %2, %1, %0" : "+x"(a.f4) : "x"(b.f4), "x"(c.f4)); return a; }
FN Vec128 v_fnmadd132ps(Vec128 a, Vec128 b, Vec128 c) { __asm__("vfnmadd132ps %2, %1, %0" : "+x"(a.f4) : "x"(b.f4), "x"(c.f4)); return a; }
FN Vec128 v_fnmadd213pd(Vec128 a, Vec128 b, Vec128 c) { __asm__("vfnmadd213pd %2, %1, %0" : "+x"(a.f4) : "x"(b.f4), "x"(c.f4)); return a; }
FN Vec128 v_fnmadd213ps(Vec128 a, Vec128 b, Vec128 c) { __asm__("vfnmadd213ps %2, %1, %0" : "+x"(a.f4) : "x"(b.f4), "x"(c.f4)); return a; }
FN Vec128 v_fnmadd231ps(Vec128 a, Vec128 b, Vec128 c) { __asm__("vfnmadd231ps %2, %1, %0" : "+x"(a.f4) : "x"(b.f4), "x"(c.f4)); return a; }
FN Vec128 v_haddpd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vhaddpd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_haddps(Vec128 a, Vec128 b) { Vec128 r; __asm__("vhaddps %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_hsubpd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vhsubpd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_hsubps(Vec128 a, Vec128 b) { Vec128 r; __asm__("vhsubps %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_maxpd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vmaxpd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_maxps(Vec128 a, Vec128 b) { Vec128 r; __asm__("vmaxps %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_minpd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vminpd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_minps(Vec128 a, Vec128 b) { Vec128 r; __asm__("vminps %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_movlhps(Vec128 a, Vec128 b) { Vec128 r; __asm__("vmovlhps %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_movshdup(Vec128 a) { Vec128 r; __asm__("vmovshdup %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_mulpd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vmulpd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_mulps(Vec128 a, Vec128 b) { Vec128 r; __asm__("vmulps %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_packssdw(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpackssdw %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_packsswb(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpacksswb %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_packusdw(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpackusdw %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_packuswb(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpackuswb %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_paddb(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpaddb %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_paddd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpaddd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_paddq(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpaddq %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_paddw(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpaddw %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
#define v_palignr(a, b, n) __extension__({ Vec128 a_ = (a); Vec128 b_ = (b); Vec128 r_; __asm__("vpalignr %3, %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "x"(b_.f4), "i"((int)(n))); r_; })
FN Vec128 v_pandn(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpandn %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
#define v_pblendd(a, b, n) __extension__({ Vec128 a_ = (a); Vec128 b_ = (b); Vec128 r_; __asm__("vpblendd %3, %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "x"(b_.f4), "i"((int)(n))); r_; })
FN Vec128 v_pblendvb(Vec128 a, Vec128 b, Vec128 c) { Vec128 r; __asm__("vpblendvb %3, %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4), "x"(c.f4)); return r; }
#define v_pblendw(a, b, n) __extension__({ Vec128 a_ = (a); Vec128 b_ = (b); Vec128 r_; __asm__("vpblendw %3, %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "x"(b_.f4), "i"((int)(n))); r_; })
FN Vec128 v_pbroadcastb(Vec128 a) { Vec128 r; __asm__("vpbroadcastb %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_pbroadcastw(Vec128 a) { Vec128 r; __asm__("vpbroadcastw %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_pcmpeqb(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpcmpeqb %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pcmpeqd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpcmpeqd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pcmpeqq(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpcmpeqq %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pcmpeqw(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpcmpeqw %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pcmpgtb(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpcmpgtb %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pcmpgtd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpcmpgtd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pcmpgtq(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpcmpgtq %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
#define v_permilpd(a, n) __extension__({ Vec128 a_ = (a); Vec128 r_; __asm__("vpermilpd %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "i"((int)(n))); r_; })
#define v_permilps(a, n) __extension__({ Vec128 a_ = (a); Vec128 r_; __asm__("vpermilps %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "i"((int)(n))); r_; })
FN Vec128 v_phaddd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vphaddd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
#define v_pinsrb(a, b, n) __extension__({ Vec128 a_ = (a), b_ = (b), r_; __asm__("vpinsrb %3, %k2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "r"(b_.bits), "i"((int)(n))); r_; })
#define v_pinsrw(a, b, n) __extension__({ Vec128 a_ = (a), b_ = (b), r_; __asm__("vpinsrw %3, %k2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "r"(b_.bits), "i"((int)(n))); r_; })
FN Vec128 v_pmaddwd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpmaddwd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pmaxsd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpmaxsd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pmaxub(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpmaxub %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pmaxud(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpmaxud %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pminsd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpminsd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pminub(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpminub %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pminud(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpminud %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pmovsxbd(Vec128 a) { Vec128 r; __asm__("vpmovsxbd %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_pmovsxbq(Vec128 a) { Vec128 r; __asm__("vpmovsxbq %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_pmovsxbw(Vec128 a) { Vec128 r; __asm__("vpmovsxbw %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_pmovsxdq(Vec128 a) { Vec128 r; __asm__("vpmovsxdq %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_pmovsxwd(Vec128 a) { Vec128 r; __asm__("vpmovsxwd %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_pmovsxwq(Vec128 a) { Vec128 r; __asm__("vpmovsxwq %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_pmovzxbd(Vec128 a) { Vec128 r; __asm__("vpmovzxbd %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_pmovzxbq(Vec128 a) { Vec128 r; __asm__("vpmovzxbq %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_pmovzxbw(Vec128 a) { Vec128 r; __asm__("vpmovzxbw %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_pmovzxdq(Vec128 a) { Vec128 r; __asm__("vpmovzxdq %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_pmovzxwd(Vec128 a) { Vec128 r; __asm__("vpmovzxwd %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_pmuldq(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpmuldq %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pmulhuw(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpmulhuw %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pmulhw(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpmulhw %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pmulld(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpmulld %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pmullw(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpmullw %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pmuludq(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpmuludq %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_psadbw(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpsadbw %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_pshufb(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpshufb %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
#define v_pshufd(a, n) __extension__({ Vec128 a_ = (a); Vec128 r_; __asm__("vpshufd %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "i"((int)(n))); r_; })
#define v_pshufhw(a, n) __extension__({ Vec128 a_ = (a); Vec128 r_; __asm__("vpshufhw %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "i"((int)(n))); r_; })
#define v_pshuflw(a, n) __extension__({ Vec128 a_ = (a); Vec128 r_; __asm__("vpshuflw %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "i"((int)(n))); r_; })
#define v_pslld(a, n) __extension__({ Vec128 a_ = (a), r_; __asm__("vpslld %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "i"((int)(n))); r_; })
#define v_pslldq(a, n) __extension__({ Vec128 a_ = (a); Vec128 r_; __asm__("vpslldq %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "i"((int)(n))); r_; })
#define v_psllq(a, n) __extension__({ Vec128 a_ = (a), r_; __asm__("vpsllq %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "i"((int)(n))); r_; })
FN Vec128 v_psllvd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpsllvd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_psllvq(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpsllvq %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
#define v_psllw(a, n) __extension__({ Vec128 a_ = (a), r_; __asm__("vpsllw %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "i"((int)(n))); r_; })
#define v_psrad(a, n) __extension__({ Vec128 a_ = (a), r_; __asm__("vpsrad %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "i"((int)(n))); r_; })
#define v_psraw(a, n) __extension__({ Vec128 a_ = (a), r_; __asm__("vpsraw %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "i"((int)(n))); r_; })
#define v_psrld(a, n) __extension__({ Vec128 a_ = (a), r_; __asm__("vpsrld %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "i"((int)(n))); r_; })
#define v_psrldq(a, n) __extension__({ Vec128 a_ = (a); Vec128 r_; __asm__("vpsrldq %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "i"((int)(n))); r_; })
#define v_psrlq(a, n) __extension__({ Vec128 a_ = (a), r_; __asm__("vpsrlq %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "i"((int)(n))); r_; })
FN Vec128 v_psrlvd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpsrlvd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_psrlvq(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpsrlvq %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
#define v_psrlw(a, n) __extension__({ Vec128 a_ = (a), r_; __asm__("vpsrlw %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "i"((int)(n))); r_; })
FN Vec128 v_psubb(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpsubb %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_psubd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpsubd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_psubw(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpsubw %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN int v_ptestz(Vec128 a, Vec128 b) { int is; __asm__("vptest %2, %1" : "=@ccz"(is) : "x"(a.i4), "x"(b.i4)); return is; }
FN Vec128 v_punpckhbw(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpunpckhbw %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_punpckhdq(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpunpckhdq %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_punpckhqdq(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpunpckhqdq %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_punpckhwd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpunpckhwd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_punpcklbw(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpunpcklbw %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_punpckldq(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpunpckldq %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_punpcklqdq(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpunpcklqdq %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_punpcklwd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vpunpcklwd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
#define v_roundpd(a, n) __extension__({ Vec128 a_ = (a); Vec128 r_; __asm__("vroundpd %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "i"((int)(n))); r_; })
#define v_roundps(a, n) __extension__({ Vec128 a_ = (a); Vec128 r_; __asm__("vroundps %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "i"((int)(n))); r_; })
#define v_roundsd(a, b, n) __extension__({ Vec128 a_ = (a); Vec128 b_ = (b); Vec128 r_; __asm__("vroundsd %3, %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "x"(b_.f4), "i"((int)(n))); r_; })
#define v_roundss(a, b, n) __extension__({ Vec128 a_ = (a); Vec128 b_ = (b); Vec128 r_; __asm__("vroundss %3, %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "x"(b_.f4), "i"((int)(n))); r_; })
#define v_shufpd(a, b, n) __extension__({ Vec128 a_ = (a); Vec128 b_ = (b); Vec128 r_; __asm__("vshufpd %3, %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "x"(b_.f4), "i"((int)(n))); r_; })
#define v_shufps(a, b, n) __extension__({ Vec128 a_ = (a); Vec128 b_ = (b); Vec128 r_; __asm__("vshufps %3, %2, %1, %0" : "=x"(r_.f4) : "x"(a_.f4), "x"(b_.f4), "i"((int)(n))); r_; })
FN Vec128 v_sqrtpd(Vec128 a) { Vec128 r; __asm__("vsqrtpd %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_sqrtps(Vec128 a) { Vec128 r; __asm__("vsqrtps %1, %0" : "=x"(r.f4) : "x"(a.f4)); return r; }
FN Vec128 v_subpd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vsubpd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_subps(Vec128 a, Vec128 b) { Vec128 r; __asm__("vsubps %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN int v_testpdc(Vec128 a, Vec128 b) { int is; __asm__("vtestpd %2, %1" : "=@ccc"(is) : "x"(a.i4), "x"(b.i4)); return is; }
FN int v_testpdz(Vec128 a, Vec128 b) { int is; __asm__("vtestpd %2, %1" : "=@ccz"(is) : "x"(a.i4), "x"(b.i4)); return is; }
FN int v_testpsc(Vec128 a, Vec128 b) { int is; __asm__("vtestps %2, %1" : "=@ccc"(is) : "x"(a.i4), "x"(b.i4)); return is; }
FN int v_testpsz(Vec128 a, Vec128 b) { int is; __asm__("vtestps %2, %1" : "=@ccz"(is) : "x"(a.i4), "x"(b.i4)); return is; }
FN Vec128 v_unpckhps(Vec128 a, Vec128 b) { Vec128 r; __asm__("vunpckhps %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_unpcklpd(Vec128 a, Vec128 b) { Vec128 r; __asm__("vunpcklpd %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
FN Vec128 v_unpcklps(Vec128 a, Vec128 b) { Vec128 r; __asm__("vunpcklps %2, %1, %0" : "=x"(r.f4) : "x"(a.f4), "x"(b.f4)); return r; }
