/* Malice Menu in one file: hands the menu's auto loader and then the radio payload to the PS5's own ELF loader,
 * the same way each would be sent from a PC.  GPL-3. */
#include <netinet/in.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/time.h>
#include <unistd.h>

extern const uint8_t menu_start[], menu_end[], radio_start[], radio_end[];
int sceKernelSendNotificationRequest(int, void *, unsigned long, int);

static void notify(const char *text)
{
	static char box[0xc30];
	memset(box, 0, sizeof(box));
	snprintf(box + 0x2d, sizeof(box) - 0x2d, "%s", text);
	sceKernelSendNotificationRequest(0, box, sizeof(box), 0);
}

static int launch(const uint8_t *at, const uint8_t *end)
{
	struct sockaddr_in to = {0};
	to.sin_family = AF_INET;
	to.sin_port = htons(9021);
	to.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
	int s = socket(AF_INET, SOCK_STREAM, 0);
	if (s < 0 || connect(s, (struct sockaddr *)&to, sizeof(to)) != 0) {
		if (s >= 0) close(s);
		return 0;
	}
	while (at < end) {
		long n = write(s, at, end - at > 0x40000 ? 0x40000 : (size_t)(end - at));
		if (n <= 0) {
			close(s);
			return 0;
		}
		at += n;
	}
	shutdown(s, SHUT_WR);
	struct timeval wait = {1, 0};
	setsockopt(s, SOL_SOCKET, SO_RCVTIMEO, &wait, sizeof(wait));
	char said[512];
	for (int i = 0; i < 5; ++i) /* what it prints at its start */
		if (read(s, said, sizeof(said)) == 0) break;
	close(s);
	return 1;
}

int main(void)
{
	signal(SIGPIPE, SIG_IGN);
	if (!launch(menu_start, menu_end)) {
		notify("Malice Menu: the ELF loader (port 9021) did not answer");
		return 1;
	}
	if (!launch(radio_start, radio_end)) {
		notify("Malice Radio could not be started");
		return 1;
	}
	return 0;
}
