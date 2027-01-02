/*
 * The menu's memory, asked for by the game itself.
 *
 * ps5debug can ask as well, but it stops the game and borrows a thread for that.  In a game in play that closed it now
 * and then (2 of 21 starts), right after its start it made the PS5's age check fail.  So a small piece of code
 * (memory_stub.S) takes the place of the controller function for one call, on the game's own thread.
 */
struct memory_mail {
	uint64_t state; /* 0 not reached, 1 at work, 2 done */
	uint64_t go_on, mmap, mlock;
	struct {
		uint64_t hint, size, got;
	} block[3];
	/* sceKernelMapNamedSystemFlexibleMemory for the first block (0: none); result 0: system_got is it */
	uint64_t fn_system, system_size, system_got, system_result;
};
extern const uint8_t memory_stub[], memory_stub_mail[], memory_stub_end[];

/* The rest of the last page of the game's data (that ends at 0xe6e1da8): nobody's, all zero.  Not behind the code any
 * more, where nothing can be written in a copy from the store. */
#define MEMORY_ROOM 0x200
static const uint32_t memory_rooms[] = {0xe6e2000, 0xe6e2800, 0xe6e3000};

/*
 * A write into the game's code that has to arrive.  ps5debug's own way can lose one without a word: the page was open,
 * the text not there (2026-12-27).  So it is read back and tried again, then by the kernel's own way.
 */
static bool sure_write(const char *what, uint64_t at, const void *data, uint32_t size)
{
	uint8_t now[MEMORY_ROOM];
	if (size > sizeof(now)) return false;
	for (int tries = 0; tries < 20; ++tries) {
		bool kernel = tries % 2;
		if (tries > 1) usleep(50000);
		if (kernel) (void)mdbg_copyin(PID, data, (intptr_t)at, size);
		else dbg_write(PID, at, data, (int)size);
		if (!peek(at, now, size) || memcmp(now, data, size)) continue;
		if (tries) {
			char msg[128];
			snprintf(msg, sizeof(msg), "%s: written at try %d, by %s", what, tries + 1, kernel ? "the kernel" : "ps5debug");
			LOG(msg);
		}
		return true;
	}
	return false;
}

/* 0: all three are there.  9: the game did not come by, nothing was changed.  3: refused. */
static int ask_memory(struct memory_mail *mail)
{
	uint8_t code[MEMORY_ROOM] = {0}, now[MEMORY_ROOM];
	static const uint8_t zero[MEMORY_ROOM];
	uint32_t size = (uint32_t)(memory_stub_end - memory_stub), at_mail = (uint32_t)(memory_stub_mail - memory_stub);
	uint64_t slot = GAME(GAME_PAD_CALLBACK_SLOT), room = 0;
	if (size > sizeof(code) || memory_stub_end - memory_stub_mail != sizeof(*mail)) return 3;
	for (int i = 0; i < 3 && !room; ++i)
		if (peek(GAME(memory_rooms[i]), now, sizeof(now)) && !memcmp(now, zero, sizeof(now))) room = GAME(memory_rooms[i]);
	mail->state = 0;
	mail->mmap = (uint64_t)resolve("BPE9s9vQQXo");
	mail->mlock = (uint64_t)resolve("mTBZfEal2Bw");
	if (!room || !mail->mmap || !mail->mlock || !peek(slot, &mail->go_on, 8) || !mail->go_on) {
		char msg[128];
		snprintf(msg, sizeof(msg), "stopped: cannot ask for memory (room 0x%lx, mmap 0x%lx, mlock 0x%lx), nothing was changed", room, mail->mmap, mail->mlock);
		LOG(msg);
		return 3;
	}
	memcpy(code, memory_stub, size);
	memcpy(code + at_mail, mail, sizeof(*mail));
	bool open = false;
	for (int tries = 0; tries < 5 && !open; ++tries) {
		if (tries) usleep(100000);
		open = dbg_protect(PID, room & ~0x3fffull, 0x4000);
	}
	if (!open || !sure_write("memory request", room, code, sizeof(code))) {
		LOG(open ? "stopped: the memory request could not be written, the menu was not connected"
		         : "stopped: the page for the memory request could not be opened, the menu was not connected");
		return 3;
	}
	uint64_t state = 0, holder = 0;
	put64(slot, room);
	for (int i = 0; i < 300 && state != 2; ++i) {
		usleep(10000);
		if (!peek(room + at_mail, &state, 8)) state = 0;
		if (!state && i >= 200) break;
	}
	/* Somebody else may have put their own function there by now; theirs may still go on to this code. */
	bool ours = peek(slot, &holder, 8) && holder == room;
	if (ours) put64(slot, mail->go_on);
	usleep(300000); /* a thread may still be on its way through */
	if (!peek(room + at_mail, mail, sizeof(*mail))) return 3;
	if (ours && mail->state != 1) dbg_write(PID, room, zero, sizeof(zero));
	if (!mail->state) {
		LOG("stopped: the game did not read the controller (paused?), nothing was changed");
		return 9;
	}
	if (mail->state != 2) {
		LOG("stopped: the memory request did not come back - restart the game");
		return 3;
	}
	return 0;
}
