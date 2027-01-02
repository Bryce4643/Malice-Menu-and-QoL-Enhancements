#!/usr/bin/env python3
"""Finds the C functions that the compiler turns into exactly the bytes of the original, and writes their names into src/PROGRAM/matched.txt.
Those are the ones Compile.bat takes from the C files; all others come from exact/. Only needed when the project itself is made anew; Compile.bat finds what you change by itself."""
import glob, json, os, struct, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
os.chdir(ROOT)


def read(path):
    """The functions of an object file: name -> (code, places the linker fills in)"""
    d = open(path, 'rb').read()
    start, = struct.unpack_from('<Q', d, 40)
    count, names = struct.unpack_from('<HH', d, 60)
    S = [struct.unpack_from('<IIQQQQIIQQ', d, start + 64 * i) for i in range(count)]
    text = lambda table, at: d[S[table][4] + at:d.index(b'\0', S[table][4] + at)].decode()
    symbols = []
    for s in S:
        if s[1] == 2:
            for i in range(s[5] // 24):
                n, info, _, section, value, size = struct.unpack_from('<IBBHQQ', d, s[4] + 24 * i)
                symbols.append((text(s[6], n), info & 15, section, value, size))
    found = {}
    for i, s in enumerate(S):
        name = text(names, s[0])
        if name.startswith('.text.') and s[5]:
            places = []
            for r in S:
                if r[1] == 4 and r[7] == i:
                    places += [(at, info & 0xffffffff, symbols[info >> 32], add) for at, info, add in (struct.unpack_from('<QQq', d, r[4] + 24 * k) for k in range(r[5] // 24))]
            found[name[6:]] = (d[s[4]:s[4] + s[5]], places)
    return found


def linked(path):
    """name -> address, and the code, of a program that was linked before"""
    d = open(path, 'rb').read()
    start, = struct.unpack_from('<Q', d, 40)
    count, _ = struct.unpack_from('<HH', d, 60)
    S = [struct.unpack_from('<IIQQQQIIQQ', d, start + 64 * i) for i in range(count)]
    where = {}
    for s in S:
        if s[1] == 2:
            base = S[s[6]][4]
            for i in range(s[5] // 24):
                n, info, _, section, value, size = struct.unpack_from('<IBBHQQ', d, s[4] + 24 * i)
                where[d[base + n:d.index(b'\0', base + n)].decode()] = (value, size, info & 15)
    code = next(s for s in S if s[2] & 4 and s[1] == 1)
    return where, d[code[4]:code[4] + code[5]]


def filler(code):
    """Bytes between two functions that do nothing: 90, cc, or longer instructions of the same kind."""
    at = 0
    while at < len(code):
        start = at
        while at < len(code) and code[at] in (0x66, 0x2e):
            at += 1
        if code[at:at + 1] in (b'\x90', b'\xcc'):
            at += 1
        elif code[at:at + 2] == b'\x0f\x1f' and at + 2 < len(code):
            at += {0x00: 3, 0x40: 4, 0x44: 5, 0x80: 7, 0x84: 8}.get(code[at + 2], 99)
        else:
            return False
    return at == len(code)


def same(code, places, name, where, original):
    """False, or the filler bytes that follow the function in the original."""
    if name not in where:
        return False
    at, size, _ = where[name]
    rest = original[at + len(code):at + size]
    if size < len(code) or not filler(rest):
        return False
    size = len(code)
    mine = bytearray(code)
    for place, kind, (symbol, _, _, _, _), add in places:
        if symbol not in where:
            return False                                  # a text or number of its own: the original has it elsewhere
        target = where[symbol][0] + add
        if kind in (2, 4, 9, 41, 42):                     # counted from here
            struct.pack_into('<I', mine, place, (target - at - place) & 0xffffffff)
        elif kind in (10, 11):
            struct.pack_into('<I', mine, place, target & 0xffffffff)
        else:
            return False
    return rest.hex() or '-' if bytes(mine) == original[at:at + size] else False


# First everything from the exact code alone: that is what the C is compared with.
for program in ('menu', 'modhost', 'goodloader', 'loader'):
    open('src/%s/matched.txt' % program, 'w').close()
    if os.path.exists('src/%s/original.json' % program):
        os.remove('src/%s/original.json' % program)
subprocess.run([sys.executable, 'tools/build.py'], check=True)

for program, folders in (('menu', ['build/menu_1002', 'build/menu_1003']), ('modhost', ['build/modhost_1002', 'build/modhost_1003']), ('goodloader', ['build/goodloader']), ('loader', ['build/loader'])):
    good = None
    total = 0
    for folder in folders:
        if not os.path.exists(folder + '/linked.elf'):
            continue
        where, original = linked(folder + '/linked.elf')
        here = {}
        for o in glob.glob(folder + '/*.c.o'):
            for name, (code, places) in read(o).items():
                total += 1
                rest = same(code, places, name, where, original)
                if rest:
                    here[name] = rest
        good = here if good is None else {n: r for n, r in good.items() if here.get(n) == r}
    if good is None:
        continue
    old = 'src/%s/matched.txt' % program
    open(old, 'w', newline='\n').write('\n'.join(n if r == '-' else n + ' ' + r for n, r in sorted(good.items())) + '\n')
    print('  %-11s %5d functions come from C, byte for byte (of %d in the C files)' % (program, len(good), total // len(folders)))

# And once more, now with those functions from C.
subprocess.run([sys.executable, 'tools/build.py', '--keep', '--remember'], check=True)
