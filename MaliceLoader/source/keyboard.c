/*
 * Keyboard and mouse, read from USB for the menu.
 *
 * The PS5 gives a game no keyboard or mouse, and the game itself cannot open USB devices.  So while the menu's switch is
 * on, this takes them from the PS5's own driver, reads them, and writes their state into the menu's memory; the menu
 * makes controller input out of it.  One thread reads, another writes: a slow write must not hold up the mouse.
 *
 * Based on PS5-KBM-Bridge (src/kbm_bridge.c) in ps5-gta6-rawaim, https://github.com/soldsawn/ps5-gta6-rawaim,
 * SPDX-License-Identifier: GPL-3.0-or-later.  Changed for Malice Menu on 2027-01-01: one reading thread for all devices,
 * the state goes to the menu instead of a made-up controller, no Xbox controllers and no web page.  The files in
 * third_party/kbm are from there as they are.
 */
#include "keyboard.h"

#include <string.h>

/* ---- what is held ---- */
#define SHORTEST 45000000ull

static void key_set(struct kbm_state *s, int device, unsigned key, bool down)
{
	uint32_t bit = 1u << (key & 31), *held = &s->held[device][key >> 5];
	if (down && !(*held & bit)) s->pressed[key] = 1; /* state_take puts the time in */
	if (down) *held |= bit;
	else *held &= ~bit;
}

void state_keyboard(struct kbm_state *s, int device, const uint8_t *r, uint32_t size)
{
	uint32_t now[8] = {0};
	if (size < 8) return;
	for (int i = 2; i < 8; ++i)
		if (r[i] >= 1 && r[i] <= 3) return; /* too many keys at once: nothing new is known */
	now[7] = r[0]; /* 0xe0 to 0xe7 */
	for (int i = 2; i < 8; ++i)
		if (r[i] >= 4 && r[i] < 0xe0) now[r[i] >> 5] |= 1u << (r[i] & 31);
	for (unsigned key = 4; key < 0xe8; ++key) key_set(s, device, key, now[key >> 5] >> (key & 31) & 1);
}

void state_mouse(struct kbm_state *s, int device, const uint8_t *r, uint32_t size)
{
	if (size < 3) return;
	for (int b = 0; b < 5; ++b) key_set(s, device, KEY_MOUSE + b, r[0] >> b & 1);
	s->mail.x += (int8_t)r[1];
	s->mail.y += (int8_t)r[2];
	if (size > 3) s->mail.wheel += (int8_t)r[3];
}

void state_gone(struct kbm_state *s, int device)
{
	memset(s->held[device], 0, sizeof(s->held[device]));
}

void state_take(struct kbm_state *s, uint64_t now, struct kbm_mail *out)
{
	memset(s->mail.keys, 0, sizeof(s->mail.keys));
	for (int i = 0; i < 8; ++i)
		for (int d = 0; d < 4; ++d) s->mail.keys[i] |= s->held[d][i];
	for (unsigned key = 0; key < 256; ++key) {
		if (s->pressed[key] == 1) s->pressed[key] = now;
		if (s->pressed[key] && now - s->pressed[key] < SHORTEST) s->mail.keys[key >> 5] |= 1u << (key & 31);
		else s->pressed[key] = 0;
	}
	*out = s->mail;
}

#ifndef KEYBOARD_TEST
#include <errno.h>
#include <fcntl.h>
#include <netinet/in.h>
#include <netinet/tcp.h>
#include <poll.h>
#include <pthread.h>
#include <signal.h>
#include <stdio.h>
#include <sys/socket.h>
#include <sys/sysctl.h>
#include <sys/user.h>
#include <time.h>
#include <unistd.h>
#include <dev/usb/usb.h>
#include <dev/usb/usb_endian.h>
#include <dev/usb/usb_ioctl.h>

#include "hid_boot.h"
#include "kbm_hidfix.h"
#include "kbm_usbfs.h"

#define DEVICES 4
#define BUSES 3
#define ADDRESSES 32
#define SONY 0x054c /* controllers are left alone */
#define DBG_PORT 744
#define DBG_MAGIC 0xffaabbccu
#define DBG_WRITE 0xbdaa0003u
#define DBG_OK 0x80000000u

static struct {
	pthread_t reader, writer;
	pthread_mutex_t lock;
	volatile bool run, want;
	bool started;
	int pid;
	uint64_t at;
	void (*log)(const char *);
	struct kbm_state state;
	bool changed;
} g_kb = {.lock = PTHREAD_MUTEX_INITIALIZER};

static struct device {
	bool used;
	int fd, number, bus, address;
	uint16_t maker, product;
	HidBootLayout layout;
	KbmUsbFs usb;
	KbmMouseFmt format;
	uint64_t looked; /* when it was last checked that the PS5 has not taken it back */
	int taken;
} s_device[DEVICES];

static uint64_t nanos(void)
{
	struct timespec t;
	clock_gettime(CLOCK_MONOTONIC, &t);
	return (uint64_t)t.tv_sec * 1000000000ull + (uint64_t)t.tv_nsec;
}
static int usb_ioctl(int fd, unsigned long request, void *arg)
{
	return ioctl(fd, request, arg);
}

static int protocol(int fd, int iface, bool set)
{
	struct usb_ctl_request r;
	uint8_t v = 0xff;
	memset(&r, 0, sizeof(r));
	r.ucr_request.bmRequestType = set ? UT_WRITE_CLASS_INTERFACE : UT_READ_CLASS_INTERFACE;
	r.ucr_request.bRequest = set ? 0x0b : 0x03;
	USETW(r.ucr_request.wValue, 0); /* the simple protocol every keyboard and mouse knows */
	USETW(r.ucr_request.wIndex, (uint16_t)iface);
	USETW(r.ucr_request.wLength, set ? 0 : 1);
	if (!set) r.ucr_data = &v;
	if (ioctl(fd, USB_DO_REQUEST, &r) != 0) return -1;
	return set ? 0 : v;
}
static bool simple_protocol(int fd, int iface)
{
	for (int tries = 0; tries < 4; ++tries) {
		if (tries) usleep(100000);
		if (protocol(fd, iface, true) == 0 && protocol(fd, iface, false) <= 0) return true;
	}
	return false;
}

static int report(void *user, int kind, const uint8_t *r, uint32_t size, uint64_t now)
{
	struct device *d = user;
	uint8_t simple[4];
	(void)now;
	pthread_mutex_lock(&g_kb.lock);
	if (kind == KBM_KIND_MOUSE) {
		if (kbm_mouse_fix(&d->format, r, size, simple, NULL)) r = simple, size = 4;
		state_mouse(&g_kb.state, d->number, r, size);
	} else if (!kbm_keyboard_ignore(size, d->layout.mouse_ep >= 0))
		state_keyboard(&g_kb.state, d->number, r, size);
	g_kb.changed = true;
	pthread_mutex_unlock(&g_kb.lock);
	return 0;
}

static void have_update(void)
{
	uint32_t have = 0;
	for (int i = 0; i < DEVICES; ++i)
		if (s_device[i].used) have |= (s_device[i].layout.keyboard_ep >= 0) | (s_device[i].layout.mouse_ep >= 0) << 1;
	pthread_mutex_lock(&g_kb.lock);
	g_kb.state.mail.have = have;
	g_kb.changed = true;
	pthread_mutex_unlock(&g_kb.lock);
}

static void device_close(struct device *d, bool give_back)
{
	kbm_usbfs_teardown(&d->usb);
	int nothing = 0;
	if (give_back) (void)ioctl(d->fd, USB_DEVICEENUMERATE, &nothing); /* as if plugged in again: the PS5 takes it */
	close(d->fd);
	d->used = false;
	pthread_mutex_lock(&g_kb.lock);
	state_gone(&g_kb.state, d->number);
	pthread_mutex_unlock(&g_kb.lock);
	have_update();
}

static void detach(struct device *d)
{
	int iface[2] = {d->layout.keyboard_iface, d->layout.mouse_iface};
	for (int i = 0; i < 2; ++i)
		if (iface[i] >= 0 && !(i && iface[1] == iface[0])) (void)ioctl(d->fd, USB_IFACE_DRIVER_DETACH, &iface[i]);
}
static bool attached(struct device *d)
{
	int a = d->layout.keyboard_iface, b = d->layout.mouse_iface;
	return (a >= 0 && ioctl(d->fd, USB_IFACE_DRIVER_ACTIVE, &a) == 0) || (b >= 0 && ioctl(d->fd, USB_IFACE_DRIVER_ACTIVE, &b) == 0);
}
static bool simple_both(struct device *d)
{
	return (d->layout.keyboard_iface < 0 || simple_protocol(d->fd, d->layout.keyboard_iface)) &&
	       (d->layout.mouse_iface < 0 || simple_protocol(d->fd, d->layout.mouse_iface));
}

static void device_open(const char *path, int bus, int address, const HidBootLayout *layout, uint16_t maker, uint16_t product)
{
	char line[200];
	struct device *d = NULL;
	for (int i = 0; i < DEVICES && !d; ++i)
		if (!s_device[i].used) d = &s_device[i], d->number = i;
	if (!d) return;
	d->layout = *layout;
	d->bus = bus, d->address = address;
	d->maker = maker, d->product = product;
	d->taken = 0;
	kbm_mouse_fmt_init(&d->format, maker, product);
	const char *failed = NULL;
	d->fd = open(path, O_RDWR);
	if (d->fd < 0) {
		snprintf(line, sizeof(line), "keyboard/mouse %04x:%04x: cannot be opened (%d)", maker, product, errno);
		g_kb.log(line);
		return;
	}
	detach(d);
	if (kbm_usbfs_init(&d->usb, d->fd, usb_ioctl, report, d) != 0) failed = "cannot be read";
	else if (!simple_both(d)) failed = "does not take the simple protocol";
	else {
		int n = 0;
		if (layout->keyboard_ep >= 0 && kbm_usbfs_open_ep(&d->usb, n++, (uint8_t)layout->keyboard_ep, KBM_KIND_KEYBOARD) != 0) failed = "the keyboard part cannot be opened";
		if (layout->mouse_ep >= 0 && !failed && kbm_usbfs_open_ep(&d->usb, n++, (uint8_t)layout->mouse_ep, KBM_KIND_MOUSE) != 0) failed = "the mouse part cannot be opened";
		for (int i = 0; i < n && !failed; ++i)
			if (kbm_usbfs_arm(&d->usb, i) < 0) failed = "does not answer";
	}
	snprintf(line, sizeof(line), "%s%s%s %04x:%04x: %s", layout->keyboard_ep >= 0 ? "keyboard" : "",
	         layout->keyboard_ep >= 0 && layout->mouse_ep >= 0 ? " and " : "", layout->mouse_ep >= 0 ? "mouse" : "", maker, product,
	         failed ? failed : "in use");
	g_kb.log(line);
	d->used = true;
	d->looked = nanos();
	if (failed) device_close(d, true);
	else have_update();
}

/* Every device is looked at once; one that is not ours is left alone until it is unplugged. */
static bool s_known[BUSES][ADDRESSES];
static void look_around(void)
{
	static uint8_t data[2048];
	for (int bus = 0; bus < BUSES; ++bus)
		for (int address = 2; address < ADDRESSES && g_kb.run; ++address) {
			char path[32];
			snprintf(path, sizeof(path), "/dev/ugen%d.%d", bus, address);
			if (access(path, F_OK) != 0) {
				s_known[bus][address] = false;
				continue;
			}
			if (s_known[bus][address]) continue;
			int fd = open(path, O_RDONLY | O_NONBLOCK);
			if (fd < 0) continue;
			struct usb_device_descriptor what;
			struct usb_gen_descriptor all;
			HidBootLayout layout;
			memset(&what, 0, sizeof(what));
			memset(&all, 0, sizeof(all));
			all.ugd_data = data;
			all.ugd_maxlen = sizeof(data);
			bool ours = ioctl(fd, USB_GET_DEVICE_DESC, &what) == 0 && UGETW(what.idVendor) != SONY && ioctl(fd, USB_GET_FULL_DESC, &all) == 0 &&
			            all.ugd_actlen <= sizeof(data) && hid_boot_find(data, all.ugd_actlen, &layout);
			close(fd);
			s_known[bus][address] = true;
			if (ours) device_open(path, bus, address, &layout, UGETW(what.idVendor), UGETW(what.idProduct));
		}
}

static void all_back(void)
{
	for (int i = 0; i < DEVICES; ++i)
		if (s_device[i].used) device_close(&s_device[i], true);
	memset(s_known, 0, sizeof(s_known));
}

static void *reader(void *unused)
{
	uint64_t next = 0;
	while (g_kb.run) {
		uint64_t now = nanos();
		if (!g_kb.want) {
			bool any = false;
			for (int i = 0; i < DEVICES; ++i) any |= s_device[i].used;
			if (any) {
				all_back();
				g_kb.log("keyboard and mouse given back to the PS5");
				sleep(3); /* until it has them, or they would be taken in the middle of that */
			}
			usleep(200000);
			next = 0;
			continue;
		}
		if (now >= next) {
			look_around();
			next = nanos() + 2000000000ull;
		}
		struct pollfd p[DEVICES];
		int n = 0;
		for (int i = 0; i < DEVICES; ++i)
			if (s_device[i].used) p[n++] = (struct pollfd){s_device[i].fd, POLLIN | POLLRDNORM | POLLOUT | POLLWRNORM, 0};
		if (!n) {
			usleep(200000);
			continue;
		}
		uint64_t before = nanos();
		int ready = poll(p, (nfds_t)n, 8), events = 0;
		for (int i = 0; i < DEVICES; ++i) {
			struct device *d = &s_device[i];
			if (!d->used) continue;
			now = nanos();
			int got = kbm_usbfs_service(&d->usb, now, 1);
			if (got < 0) {
				s_known[d->bus][d->address] = false;
				device_close(d, false);
				g_kb.log("a keyboard or mouse was unplugged");
				continue;
			}
			events += got;
			/* Right after it was taken the PS5 sometimes takes it back. */
			if (d->taken < 10 && now - d->looked > 1000000000ull) {
				d->looked = now;
				if (attached(d)) {
					++d->taken;
					detach(d);
					(void)simple_both(d);
				}
			}
		}
		/* "ready" with nothing there, at once and again: do not spin */
		if (ready != 0 && !events && nanos() - before < 500000) usleep(1000);
	}
	all_back();
	return unused;
}

/* ---- into the game ---- */
/* One connection to ps5debug is kept: the kernel's own way reads on 14.23 but does not write. */
static int s_sock = -1;
static bool whole(bool out, void *data, size_t size)
{
	for (uint8_t *p = data; size;) {
		ssize_t n = out ? write(s_sock, p, size) : read(s_sock, p, size);
		if (n <= 0) return false;
		p += n;
		size -= (size_t)n;
	}
	return true;
}
static bool connected(void)
{
	if (s_sock >= 0) return true;
	struct sockaddr_in to = {0};
	struct timeval limit = {2, 0};
	int yes = 1;
	s_sock = socket(AF_INET, SOCK_STREAM, 0);
	if (s_sock < 0) return false;
	to.sin_family = AF_INET;
	to.sin_port = htons(DBG_PORT);
	to.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
	setsockopt(s_sock, IPPROTO_TCP, TCP_NODELAY, &yes, sizeof(yes));
	setsockopt(s_sock, SOL_SOCKET, SO_RCVTIMEO, &limit, sizeof(limit));
	if (connect(s_sock, (struct sockaddr *)&to, sizeof(to)) == 0) return true;
	close(s_sock);
	s_sock = -1;
	return false;
}
/* A write to a program that is gone can take the whole PS5 down. */
static bool game_there(void)
{
	int mib[4] = {CTL_KERN, KERN_PROC, KERN_PROC_PID, g_kb.pid};
	struct kinfo_proc p[2];
	size_t size = sizeof(p);
	return sysctl(mib, 4, p, &size, NULL, 0) == 0 && size >= sizeof(p[0]) && p[0].ki_pid == g_kb.pid && !strcmp(p[0].ki_comm, "eboot.bin");
}
static bool put(const struct kbm_mail *mail)
{
	struct {
		uint32_t magic, command, size, pid;
		uint64_t at;
		uint32_t length;
	} __attribute__((packed)) ask = {DBG_MAGIC, DBG_WRITE, 16, (uint32_t)g_kb.pid, g_kb.at, sizeof(*mail)};
	uint32_t answer = 0;
	if (!game_there() || !connected()) return false;
	if (whole(true, &ask, sizeof(ask)) && whole(false, &answer, 4) && answer == DBG_OK && whole(true, (void *)mail, sizeof(*mail)) &&
	    whole(false, &answer, 4) && answer == DBG_OK)
		return true;
	close(s_sock);
	s_sock = -1;
	return false;
}

static void *writer(void *unused)
{
	uint64_t last = 0, longest = 0, total = 0;
	unsigned count = 0, lost = 0;
	uint32_t beat = 0;
	bool told = false;
	while (g_kb.run) {
		struct kbm_mail mail;
		static uint32_t keys[8];
		uint64_t now = nanos();
		if (!g_kb.want && !g_kb.state.mail.have) {
			usleep(100000);
			continue;
		}
		pthread_mutex_lock(&g_kb.lock);
		state_take(&g_kb.state, now, &mail);
		bool changed = g_kb.changed || memcmp(keys, mail.keys, sizeof(keys));
		if (changed || now - last > 150000000ull) g_kb.changed = false;
		else {
			pthread_mutex_unlock(&g_kb.lock);
			usleep(1000);
			continue;
		}
		pthread_mutex_unlock(&g_kb.lock);
		mail.beat = ++beat ? beat : ++beat;
		if (!put(&mail)) {
			pthread_mutex_lock(&g_kb.lock);
			g_kb.changed = true;
			pthread_mutex_unlock(&g_kb.lock);
			if (++lost == 20) g_kb.log("keyboard and mouse: nothing reaches the menu");
			usleep(100000);
			continue;
		}
		memcpy(keys, mail.keys, sizeof(keys));
		last = now;
		uint64_t took = nanos() - now;
		if (took > longest) longest = took;
		total += took;
		if (++count == 1000 && !told) { /* once: how fast this really is */
			char line[120];
			snprintf(line, sizeof(line), "keyboard and mouse: %llu us a write, %llu at most", (unsigned long long)(total / count / 1000), (unsigned long long)(longest / 1000));
			g_kb.log(line);
			told = true;
		}
		if (took < 3000000) usleep(3000 - (useconds_t)(took / 1000)); /* 300 a second is more than the game asks for */
	}
	if (s_sock >= 0) close(s_sock);
	s_sock = -1;
	return unused;
}

void keyboard_start(int pid, uint64_t mail, void (*log)(const char *))
{
	keyboard_stop();
	memset(&g_kb.state, 0, sizeof(g_kb.state));
	g_kb.pid = pid;
	g_kb.at = mail;
	g_kb.log = log;
	g_kb.want = false;
	g_kb.run = true;
	if (pthread_create(&g_kb.reader, NULL, reader, NULL) != 0) {
		g_kb.run = false;
		log("keyboard and mouse: could not start");
		return;
	}
	if (pthread_create(&g_kb.writer, NULL, writer, NULL) != 0) {
		g_kb.run = false;
		pthread_join(g_kb.reader, NULL);
		log("keyboard and mouse: could not start");
		return;
	}
	g_kb.started = true;
}

void keyboard_want(bool on)
{
	g_kb.want = on;
}

void keyboard_stop(void)
{
	if (!g_kb.started) return;
	g_kb.run = false;
	pthread_join(g_kb.reader, NULL);
	pthread_join(g_kb.writer, NULL);
	g_kb.started = false;
}
#endif
