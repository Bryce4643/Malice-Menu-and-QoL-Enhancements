"""Puts Malice's own code (port-work/malice) into the 1.003 menu inside a built loader.  Nothing moves: the code lies in
the body of the online session's tick, which this build has no use for, and is reached from its first instruction and
from the place where the menu writes its buttons into the pad.   usage: v09_malice.py <build dir> <loader elf>"""
import os, struct, subprocess, sys

build, loader = sys.argv[1], sys.argv[2]
here = os.path.dirname(os.path.abspath(__file__))
src = here + '/../malice'
llvm = build + '/toolchain/llvm/bin/'
folder = build + '/build/menu_1003'
sys.path.insert(0, here)
from menusyms import symbols

S = symbols(folder + '/linked.elf')
tick, size = S['tick_online_session'], 56183


def loader_fixups(table):
    """Places in the menu where the loader adds the game's base address as it loads it (1.003 table)."""
    i = at = 0
    sites = []
    while i < 0x12E9:
        v = shift = 0
        while True:
            b = table[i]
            i += 1
            v |= (b & 127) << shift
            shift += 7
            if b < 128:
                break
        at += v >> 1
        sites.append(at)
    return sites


FIXUPS = loader_fixups(open(build + '/assets/loader/menu_delivery_data_b47330.bin', 'rb').read())


def touched(first, length):
    return [x for x in FIXUPS if first - 3 <= x < first + length]


# the two longest stretches of the tick that the loader leaves alone: one for the drawing, one for the rest
inside = touched(tick + 5, size - 5)
stretches = sorted(((e - ((b + 31) & ~31), (b + 31) & ~31)
                    for b, e in zip([tick + 5] + [x + 4 for x in inside], inside + [tick + size])), reverse=True)
BSS, BSS_END = 0x31D800, 0x320000


def run(*command):
    done = subprocess.run(command, capture_output=True, text=True)
    if done.returncode:
        sys.exit(done.stderr)


objects = []
for name in ('qol.c', 'draw.c', 'feats.c', 'rows.c', 'typing.c', 'bar.c', 'hooks.c', 'thunk.s'):
    out = '%s/build/%s.o' % (src, name)
    os.makedirs(src + '/build', exist_ok=True)
    if name.endswith('.c'):
        run(llvm + 'clang', '-target', 'x86_64-sie-ps5', '-march=znver2', '-Oz', '-std=gnu17', '-Wall', '-Werror', '-ffreestanding', '-fno-builtin',
            '-fPIE', '-fdirect-access-external-data', '-fvisibility=hidden',
            *(['-mgeneral-regs-only'] if name in ('qol.c', 'rows.c', 'hooks.c') else []), '-ffunction-sections', '-fdata-sections', '-fno-stack-protector', '-fno-asynchronous-unwind-tables', '-fno-strict-aliasing', '-c', src + '/' + name, '-o', out)
    else:
        run(llvm + 'clang', '-target', 'x86_64-sie-ps5', '-x', 'assembler', '-masm=intel', '-Wa,-msyntax=intel,-mnoprefix', '-c', src + '/' + name, '-o', out) \
            if False else open(src + '/build/thunk.in.s', 'w').write('\t.intel_syntax noprefix\n' + open(src + '/' + name).read())
        run(llvm + 'clang', '-target', 'x86_64-sie-ps5', '-c', src + '/build/thunk.in.s', '-o', out)
    objects.append(out)



def sections(path):
    """(name, size, alignment) of what an object file wants in memory."""
    d = open(path, 'rb').read()
    sh, = struct.unpack_from('<Q', d, 40)
    count, names = struct.unpack_from('<HH', d, 60)
    T = [struct.unpack_from('<IIQQQQIIQQ', d, sh + 64 * i) for i in range(count)]
    for x in T:
        name = d[T[names][4] + x[0]:d.index(b'\0', T[names][4] + x[0])].decode()
        if x[2] & 2 and x[5] and not name.startswith('.eh_frame'):
            yield name, x[5], max(x[8], 1)


# every function and table goes into the first stretch that still has room for it, the big ones first
wanted = [(size_ + align, os.path.basename(o), name) for o in objects for name, size_, align in sections(o)
          if not name.startswith('.bss') or o.endswith('hooks.c.o')]  # (the room behind the menu is nearly full)
bins = []
for size_, obj, name in sorted(wanted, reverse=True):
    for b in bins:
        if b[0] >= size_:
            break
    else:
        assert len(bins) < len(stretches) and stretches[len(bins)][0] >= size_, ('no room for', obj, name, size_)
        bins.append([stretches[len(bins)][0], stretches[len(bins)][1], []])
        b = bins[-1]
    b[0] -= size_
    b[2].append('*%s(%s)' % (obj, name))
script = src + '/build/malice.ld'
places = ['  .malice%d 0x%x : { %s }\n' % (k, at_, ' '.join(inside_)) for k, (_, at_, inside_) in enumerate(bins)]
open(script, 'w').write('SECTIONS {\n%s  .malice_bss 0x%x (NOLOAD) : { *(.bss .bss.*) *(COMMON) }\n'
                        '  /DISCARD/ : { *(.comment) *(.note*) *(.eh_frame) *(.llvm*) }\n}\n'
                        % (''.join(sorted(places, key=lambda l: int(l.split()[1], 16))), BSS))
linked = src + '/build/malice.elf'
run(llvm + 'ld.lld', '-m', 'elf_x86_64', '-static', '--build-id=none', '-z', 'max-page-size=1', '-T', script,
    '--just-symbols=' + folder + '/linked.elf', '-o', linked, *objects)

d = open(linked, 'rb').read()
sh, = struct.unpack_from('<Q', d, 40)
count, names = struct.unpack_from('<HH', d, 60)
T = [struct.unpack_from('<IIQQQQIIQQ', d, sh + 64 * i) for i in range(count)]
sec = {d[T[names][4] + s[0]:d.index(b'\0', T[names][4] + s[0])].decode(): s for s in T}
# anything else that takes room in memory (an address table, say) would not be in the menu: stop
extra = [n for n, x in sec.items() if x[2] & 2 and x[5] and n not in ['.malice%d' % k for k in range(len(bins))] + ['.malice_bss']]
assert not extra, 'sections that would be missing: %s' % extra
codes = []
for k, (_, at_, _) in enumerate(bins):
    x = sec['.malice%d' % k]
    c = bytes(x[5]) if x[1] == 8 else d[x[4]:][:x[5]]
    room = next(r for r, a_ in stretches if a_ == at_)
    assert len(c) <= room, 'too much in stretch %d: %d, room %d' % (k, len(c), room)
    assert not touched(at_, len(c))
    codes.append((at_, c, room))
assert not touched(tick, 5)
assert '.malice_bss' not in sec or BSS + sec['.malice_bss'][5] <= BSS_END, 'too many variables'
ours = symbols(linked)

menu = open(build + '/build/menu_1.003.001.elf', 'rb').read()
data = bytearray(open(loader, 'rb').read())
assert data.count(menu) == 1, 'the 1.003 menu is not in the loader exactly once'
base = data.find(menu) + 0x1000          # file offset of the menu's address 0


def rel(at, target):
    return struct.pack('<i', target - (at + 5))


for at_, c, _ in codes:
    data[base + at_:base + at_ + len(c)] = c
for old_, new_ in (('count_page_options', 'malice_count'), ('get_page_row', 'malice_page_row'),
                   ('hook_pad_read_main_tick', 'malice_pad_main')):
    v = S[old_]
    assert data[base + v:base + v + 6] == b'\x55\x48\x89\xe5\x41\x57' and not touched(v, 6), old_
    data[base + v:base + v + 6] = b'\xe9' + rel(v, ours[new_]) + b'\x90'
data[base + tick:base + tick + 5] = b'\xe9' + rel(tick, ours['malice_tick'])

# mov eax,[forced buttons]; mov rcx,[rsp+24]; or [rcx],eax  ->  mov rcx,[rsp+24]; call our thunk
want, at, sites = S['main_loop_int_300018'], -1, []
while (at := menu.find(b'\x48\x8b\x4c\x24\x18\x09\x01', at + 1)) >= 0:
    first = at - 6
    if menu[first:first + 2] == b'\x8b\x05' and first - 0x1000 + 6 + struct.unpack_from('<i', menu, first + 2)[0] == want:
        sites.append(first - 0x1000)
assert len(sites) == 1, sites
site = sites[0]
new = b'\x48\x8b\x4c\x24\x18' + b'\xe8' + rel(site + 5, ours['malice_pad_thunk']) + b'\x90\x90\x90'
assert len(new) == 13
assert not touched(site, 13), 'the loader rewrites the pad place'
data[base + site:base + site + 13] = new


def redirect(old, new, opcode, what):
    """The one jmp or call in the menu that goes to `old` now goes to `new`."""
    found, at = [], 0x1000 - 1
    while (at := menu.find(bytes([opcode]), at + 1, 0x1000 + 0x2228CC)) >= 0:
        here_ = at - 0x1000
        if here_ + 5 + struct.unpack_from('<i', menu, at + 1)[0] == old:
            found.append(here_)
    assert len(found) == 1 and not touched(found[0], 5), (what, found)
    data[base + found[0]:base + found[0] + 5] = bytes([opcode]) + rel(found[0], new)


redirect(S['draw_menu_with_flash'], ours['malice_draw_thunk'], 0xE8, 'the menu draw')
redirect(S['handle_menu_frame'], ours['malice_buttons'], 0xE8, 'the menu buttons')
# a pressed row: every call that acts on it goes through ours
act, presses, at = S['activate_menu_option'], [], 0x1000 - 1
while (at := menu.find(b'\xe8', at + 1, 0x1000 + 0x2228CC)) >= 0:
    c = at - 0x1000
    if c + 5 + struct.unpack_from('<i', menu, at + 1)[0] == act:
        assert not touched(c, 5), ('a call of the row action', hex(c))
        data[base + c:base + c + 5] = b'\xe8' + rel(c, ours['malice_activate'])
        presses.append(c)
assert presses, 'no call acts on a row'
print('  %d calls act on a pressed row' % len(presses))
# the creator's name and site: every call that reads the protected text goes to ours
fetch, calls, at = S['get_protected_string'], [], 0x1000 - 1
while (at := menu.find(b'\xe8', at + 1, 0x1000 + 0x2228CC)) >= 0:
    c = at - 0x1000
    if c + 5 + struct.unpack_from('<i', menu, at + 1)[0] == fetch:
        assert not touched(c, 5), ('a read of the protected text', hex(c))
        data[base + c:base + c + 5] = b'\xe8' + rel(c, ours['malice_protected'])
        calls.append(c)
assert len(calls) >= 12, calls
print('  %d reads of the protected text go to ours' % len(calls))
assert data.count(b'https://goodfeelings.cc\0')
data = data.replace(b'https://goodfeelings.cc\0', bytes(24))
open(loader, 'wb').write(data)
print('  malice: %s; %d of variables; tick %#x, pad %#x'
      % (', '.join('%d of %d at %#x' % (len(c), r, a) for a, c, r in codes), sec['.malice_bss'][5], tick, site))
