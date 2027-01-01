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
        /* the wheel looks up a text by its hash (esi); the station's comes back with our words */
        ".hidden g_goText\n .hidden g_goTrack\n .hidden g_trackLock\n .hidden g_stStation\n .hidden station_text\n"
        ".hidden g_txOn\n .hidden g_txN\n .hidden g_txSeen\n"
        STUB("stub_text")
        "cmpl $0, g_txOn(%rip)\n je 2f\n mov $1, %eax\n lock xadd %eax, g_txN(%rip)\n and $1023, %eax\n"
        "lea g_txSeen(%rip), %r10\n mov %esi, (%r10,%rax,4)\n 2: "
        "cmp $0xfd094486, %esi\n jne 1f\n sub $8, %rsp\n call 1f\n mov %rax, %rdi\n call station_text\n add $8, %rsp\n ret\n"
        "1: push %rbp\n mov %rsp, %rbp\n push %r15\n jmp *g_goText(%rip)\n"
        /* "what plays on this station" (rdi): on ours nothing, or the wheel shows the song of the game's */
        STUB("stub_track")
        "test %rdi, %rdi\n je 1f\n cmp g_stStation(%rip), %rdi\n jne 1f\n"
        "pop %rbx\n pop %r14\n pop %rbp\n xor %eax, %eax\n ret\n"
        "1: mov g_trackLock(%rip), %rax\n cmpq $0, (%rax)\n jmp *g_goTrack(%rip)\n"
        /* our picture is made where the game draws its own */
        ".hidden g_lgAsk\n .hidden g_lgKey\n .hidden g_lgReal\n .hidden g_lgTexture\n .hidden logo_make\n"
        ".hidden g_goDraw\n .hidden g_goSort\n .hidden g_goWrap\n"
        STUB("stub_draw")
        "cmpl $0, g_lgAsk(%rip)\n je 1f\n" KEEP "call logo_make\n" BACK "1: jmp *g_goDraw(%rip)\n"
        /* rdi to rsi: the keys of files to load.  Ours has no file: the one it was made from stands in. */
        STUB("stub_sort")
        "mov g_lgKey(%rip), %rax\n mov g_lgReal(%rip), %rcx\n test %rax, %rax\n je 3f\n mov %rdi, %r8\n"
        "1: cmp %rsi, %r8\n jae 3f\n cmp %rax, (%r8)\n jne 2f\n mov %rcx, (%r8)\n 2: add $8, %r8\n jmp 1b\n"
        "3: jmp *g_goSort(%rip)\n"
        /* rsi = the texture, r9 = the key it was asked by */
        STUB("stub_wrap")
        "test %r9, %r9\n je 1f\n cmp g_lgKey(%rip), %r9\n jne 1f\n mov g_lgTexture(%rip), %rsi\n 1: jmp *g_goWrap(%rip)\n"
        /* rdi asks about rsi: nobody else is a friend of the player's while g_ffMe is the player */
        ".hidden g_ffMe\n .hidden g_goFriend\n"
        STUB("stub_friend")
        "cmp g_ffMe(%rip), %rdi\n jne 1f\n cmp %rsi, %rdi\n je 1f\n xor %eax, %eax\n ret\n"
        "1: push %rbp\n mov %rsp, %rbp\n push %r15\n jmp *g_goFriend(%rip)\n"
        /* rbx = the camera's helper, at its start the turn for this picture.  Several cameras may ask in one picture: all
         * get the same share of the mouse.  Three instructions of the game's are done here. */
        ".hidden kbm_late\n .hidden g_kmHits\n .hidden g_kmClock\n .hidden g_kmHold\n .hidden g_kmTurn\n .hidden g_kmFrame\n"
        ".hidden g_goClock\n .hidden g_goTime\n .hidden g_goFollow\n .hidden g_goFollowEnd\n"
        STUB("stub_aim")
        "vmovups 0x30(%rbx), %xmm0\n vmulps (%rbx), %xmm0, %xmm0\n push %rax\n push %rcx\n incl g_kmHits(%rip)\n"
        "mov g_goClock(%rip), %rax\n mov (%rax), %ecx\n cmp g_kmClock(%rip), %ecx\n je 1f\n mov %ecx, g_kmClock(%rip)\n"
        KEEP "call kbm_late\n" BACK
        "xor %eax, %eax\n xchg %rax, g_kmTurn(%rip)\n mov %rax, g_kmFrame(%rip)\n"
        "1: vmovq g_kmFrame(%rip), %xmm1\n vaddps %xmm1, %xmm0, %xmm0\n vmovups %xmm0, (%rbx)\n"
        "pop %rcx\n pop %rax\n addq $8, (%rsp)\n ret\n"
        /* rbx = the part that turns the camera back, eax = how many places it has.  Held: its springs at rest where the
         * camera is, fully blocked, and the release starts from now. */
        STUB("stub_follow")
        "test %eax, %eax\n je 2f\n cmpl $0, g_kmHold(%rip)\n jne 1f\n jmp *g_goFollow(%rip)\n"
        "1: mov 0xd8(%rbx), %rcx\n mov (%rcx), %edx\n mov 0xe0(%rbx), %rcx\n mov (%rcx), %esi\n xor %ecx, %ecx\n"
        "mov $0x3f800000, %eax\n mov %rcx, 0x48(%rbx)\n mov %rcx, 0x58(%rbx)\n mov %eax, 0x60(%rbx)\n"
        "mov %rcx, 0x64(%rbx)\n mov %ecx, 0x74(%rbx)\n mov %eax, 0x7c(%rbx)\n mov %edx, 0x80(%rbx)\n"
        "mov %ecx, 0x84(%rbx)\n mov %edx, 0x90(%rbx)\n mov %eax, 0x98(%rbx)\n mov %esi, 0x9c(%rbx)\n"
        "mov %ecx, 0xa0(%rbx)\n mov %esi, 0xac(%rbx)\n mov %eax, 0xb4(%rbx)\n mov %ecx, 0x178(%rbx)\n"
        "mov %eax, 0x17c(%rbx)\n mov g_goTime(%rip), %rax\n mov (%rax), %eax\n mov %eax, 0x180(%rbx)\n"
        "2: jmp *g_goFollowEnd(%rip)\n"
        STUB("stub_stick") "vmovlps %xmm8, 0x38(%rbx)\n" KEEP "call look_stick\n" BACK "jmp *g_goStick(%rip)\n");
