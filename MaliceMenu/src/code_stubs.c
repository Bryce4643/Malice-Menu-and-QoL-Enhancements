/* The assembly between the game's code and look.c.  Built without LTO (Makefile), as the
 * optimiser does not see what this uses.  A stub entered by a jump leaves by a jump to the
 * instruction after the site: no return address ever points into a changed instruction. */
#define STR2(x) #x
#define STR(x) STR2(x)
#define V(op) \
	op(0) op(1) op(2) op(3) op(4) op(5) op(6) op(7) op(8) op(9) op(10) op(11) op(12) op(13) op(14) op(15)
#define PUT(n) "vmovups %ymm" STR(n) ", 32*" STR(n) "(%rsp)\n"
#define GET(n) "vmovups 32*" STR(n) "(%rsp), %ymm" STR(n) "\n"
/* Every register the C side may use; rdi = the vector registers, rsi = rbx. */
#define KEEP \
	"push %rbp\n mov %rsp, %rbp\n pushfq\n push %rax\n push %rcx\n push %rdx\n push %rsi\n push %rdi\n" \
	"push %r8\n push %r9\n push %r10\n push %r11\n sub $512, %rsp\n and $-32, %rsp\n" V(PUT) \
	"cld\n mov %rsp, %rdi\n mov %rbx, %rsi\n"
#define BACK \
	V(GET) "lea -80(%rbp), %rsp\n pop %r11\n pop %r10\n pop %r9\n pop %r8\n" \
	"pop %rdi\n pop %rsi\n pop %rdx\n pop %rcx\n pop %rax\n popfq\n pop %rbp\n"
#define STUB(name) ".globl " name "\n .hidden " name "\n .p2align 4\n" name ":\n"

__asm__(".text\n"
        ".hidden g_goTemp\n .hidden g_goTint\n .hidden g_goCut\n .hidden g_goNoCut\n .hidden g_goLens\n .hidden g_goStick\n"
        ".hidden g_goCamera\n .hidden g_goStance\n .hidden g_gdRoll\n"
        ".hidden look_temp\n .hidden look_tint\n .hidden look_lens\n .hidden look_stick\n .hidden look_camera\n"
        ".hidden look_stance\n"
        STUB("stub_temp") KEEP "call look_temp\n" BACK "jmp *g_goTemp(%rip)\n"
        STUB("stub_tint") KEEP "call look_tint\n" BACK "jmp *g_goTint(%rip)\n"
        /* xmm0 = the chance, xmm1 = 0, r14 = the hit: only a weapon's hit is raised */
        STUB("stub_chance")
        "cmpl $0, 0x78(%r14)\n je 1f\n vmaxss g_gdRoll(%rip), %xmm0, %xmm0\n"
        "1: vucomiss %xmm1, %xmm0\n jbe 2f\n jmp *g_goCut(%rip)\n 2: jmp *g_goNoCut(%rip)\n"
        /* the game's call, then the frame's angle at rbp - 0xe30 */
        STUB("stub_camera")
        "sub $8, %rsp\n call *g_goCamera(%rip)\n lea -0xe30(%rbp), %rdi\n call look_camera\n add $8, %rsp\n ret\n"
        STUB("stub_lens") KEEP "call look_lens\n" BACK "vmovss %xmm1, 0x6dc(%rbx)\n jmp *g_goLens(%rip)\n"
        /* r15d = the stance; look_stance: 0 as it is, else how far behind the call to go on */
        STUB("stub_stance")
        "sub $8, %rsp\n call *g_goStance(%rip)\n mov %rax, (%rsp)\n mov %r15d, %edi\n mov -0x2c(%rbp), %esi\n"
        "sub $16, %rsp\n call look_stance\n add $16, %rsp\n mov %eax, %ecx\n mov (%rsp), %rax\n add $8, %rsp\n"
        "add %rcx, (%rsp)\n ret\n"
        STUB("stub_stick") "vmovlps %xmm8, 0x38(%rbx)\n" KEEP "call look_stick\n" BACK "jmp *g_goStick(%rip)\n");
