/* L3 for the game a moment later (pad.c), when a plugin asks for it: L3 + another button opens a menu, and in a police
 * car the siren must not answer to that.  Alone, L3 arrives after LATE pictures, or as a short press when it was let go
 * before.  raw: the buttons as they are, *pad: what the game gets. */
#define LATE 14
#define LATE_OTHERS 0xf0f0u /* the four symbols and the D-pad */
static void pad_late(bool on, int64_t frame, uint32_t raw, uint32_t* pad)
{
	static enum { IDLE, WAIT, EAT, PASS, REPLAY } state;
	static int64_t since, until;
	bool down = raw & 2;
	if (state == IDLE) {
		if (!on || !down) return;
		state = WAIT;
		since = frame;
	}
	if (state == WAIT) {
		if (raw & LATE_OTHERS) state = EAT;
		else if (!down) {
			state = REPLAY;
			until = frame + (frame - since < 4 ? 4 : frame - since);
		} else if (frame - since >= LATE) state = PASS;
	}
	if (state == REPLAY) {
		if (frame < until) *pad |= 2;
		else state = IDLE;
		return;
	}
	if (!down) state = IDLE;
	else if (state != PASS) *pad &= ~2u;
}
