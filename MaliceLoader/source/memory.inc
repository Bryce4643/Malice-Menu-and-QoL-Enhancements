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
};
extern const uint8_t memory_stub[], memory_stub_mail[], memory_stub_end[];

/* The rest of the last page of the game's code: behind the code, all zero, and not where ViceTuner has its own. */
#define MEMORY_ROOM 0x200
static const uint32_t memory_rooms[] = {0x8eca000, 0x8ec9800, 0x8eca800};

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
	if (open) dbg_write(PID, room, code, sizeof(code));
	if (!open || !peek(room, now, sizeof(now)) || memcmp(now, code, sizeof(now))) {
		LOG("stopped: no room for the memory request, the menu was not connected");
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
