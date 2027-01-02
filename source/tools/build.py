#!/usr/bin/env python3
"""Builds LeonidaLoader_v0.8.elf from the source in this folder with the PS5 payload SDK and clang.

  1  every C file of src/ is compiled (functions that come out exactly like the original go into the ELF from C)
  2  the exact assembly of exact/ is assembled, without the functions that come from C
     A function that somebody changed in src/ is found by itself and takes the place of the original one.
  3  both menus and GoodLoader are linked, then the loader, which carries them inside
  4  the result is compared with the checksum of the original
"""
import concurrent.futures as cf, glob as glob_, hashlib, json, os, re, struct, shutil, subprocess, sys, time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
os.chdir(ROOT)
OUT = 'build'
QUICK = '--exact' in sys.argv           # only the exact code, without compiling the C files
REMEMBER = '--remember' in sys.argv     # what is in src/ now counts as unchanged from here on
KEEP = '--keep' in sys.argv             # what did not change is not assembled again


def files(pattern):
    return [f.replace('\\', '/') for f in glob_.glob(pattern)]


def tool(name):
    """clang and lld: the ones in this folder if they are there, else the ones of the system."""
    path = ROOT.replace('\\', '/') + '/toolchain/llvm/bin/' + name + '.exe'
    if os.path.exists(path):
        return path
    for other in [name, name + '-18'] + ['%s-%d' % (name, v) for v in range(23, 14, -1)]:
        if shutil.which(other):
            return shutil.which(other)
    sys.exit('  FAIL  %s is missing: put it into toolchain/llvm/bin or install it.' % name)


CLANG, LLD = tool('clang'), tool('ld.lld')
# Only this compiler makes the bytes of the original from the C files. With another one, what nobody changed comes from exact/ and only changed functions are compiled.
SAME_COMPILER = 'clang version 23.1.6' in subprocess.run([CLANG, '--version'], capture_output=True, text=True).stdout
SDK = ROOT.replace('\\', '/') + '/toolchain/ps5-payload-sdk'
TARGET = ['-target', 'x86_64-sie-ps5']
C_FLAGS = TARGET + ['-std=gnu17', '-march=znver2', '-fms-extensions', '-fno-builtin', '-fno-strict-aliasing', '-ffp-contract=fast', '-fwrapv', '-ffunction-sections', '-fno-inline',
                    '-fno-math-errno', '-fno-exceptions', '-fno-asynchronous-unwind-tables', '-fno-stack-protector', '-fno-omit-frame-pointer', '-w', '-Wno-error=int-conversion',
                    '-Wno-error=incompatible-pointer-types', '-Wno-error=implicit-int', '-Wno-error=implicit-function-declaration', '-ferror-limit=5', '-Iinclude']

# how the original was compiled: what is loaded into the game small, what runs beside it fast
# the mod host has functions with the rules of Windows, which only the plain target knows
LEVEL = {'menu': ['-Oz'], 'modhost': ['-Oz', '-target', 'x86_64-unknown-freebsd', '-fPIC', '-ffreestanding'], 'goodloader': ['-O2', '-fno-plt'], 'loader': ['-O2', '-fno-plt']}


def run(*command):
    done = subprocess.run(command, capture_output=True, text=True, encoding='utf8', errors='replace')
    if done.returncode:
        raise RuntimeError(done.stderr[:1500])
    return done


def newer(target, *sources):
    return KEEP and os.path.exists(target) and all(os.path.getmtime(s) < os.path.getmtime(target) for s in sources)


def sections(path):
    """name -> (address, bytes) of a linked file"""
    data = open(path, 'rb').read()
    start, = struct.unpack_from('<Q', data, 40)
    count, names = struct.unpack_from('<HH', data, 60)
    table = [struct.unpack_from('<IIQQQQIIQQ', data, start + 64 * i) for i in range(count)]
    text = data[table[names][4]:table[names][4] + table[names][5]]
    return {text[s[0]:text.index(b'\0', s[0])].decode(): (s[3], b'' if s[1] == 8 else data[s[4]:s[4] + s[5]]) for s in table}


def functions(path):
    """The functions of a C file: name -> its text, with the "extern" lines right before it."""
    found, start, skip, before, lines = {}, None, False, [], open(path, encoding='utf8').read().split('\n')
    for i, line in enumerate(lines):
        if line.startswith('#ifdef TO_READ'):
            skip = True
        elif line.startswith('#endif'):
            skip = False
        elif skip:
            continue
        elif start is None:
            if line.startswith('extern '):
                before.append(line)
            elif re.match(r'[A-Za-z_]', line) and not line.startswith('typedef'):
                start = i
        if start is not None and not skip:
            if line == '}':
                text = '\n'.join(lines[start:i + 1])
                name = re.search(r'(\w+)\(', text)
                if name:
                    found[name[1]] = '\n'.join(before + [text])
                start, before = None, []
            elif line.endswith(';') and not any(x.endswith('{') for x in lines[start:i + 1]):
                start, before = None, []                       # only a declaration or a variable
    return found


def fingerprint(text):
    """Of a function without its comments and spaces: tidying up is no change."""
    text = re.sub(r'"(?:\\.|[^"\\])*"|/\*.*?\*/|//[^\n]*', lambda m: m[0] if m[0][0] == '"' else ' ', text, flags=re.S)
    return hashlib.sha1(re.sub(r'\s+', '', text).encode()).hexdigest()[:16]


class Program:
    """One of the four programs: its assembly, its C files, how it is laid out."""

    def __init__(self, name, target, version=None):
        self.name, self.target, self.version = name, target, version
        self.tag = name + ('_' + version if version else '')
        self.folder = '%s/%s' % (OUT, self.tag)
        self.layout = json.load(open('exact/%s/layout.json' % name))[0 if version in (None, '1002') else 1]
        matched = 'src/%s/matched.txt' % name
        lines = [] if QUICK or not SAME_COMPILER or not os.path.exists(matched) else [x.split() for x in open(matched) if x.strip()]
        self.matched = {x[0] for x in lines}
        self.filler = {x[0]: bytes.fromhex(x[1]) for x in lines if len(x) > 1}        # what stands between it and the next function
        os.makedirs(self.folder, exist_ok=True)
        self.changed = {} if QUICK else self.find_changed()
        self.matched -= set(self.changed)

    def find_changed(self):
        """What is in src/ and does not say the same as when the project was made: name -> text."""
        list_ = 'src/%s/original.json' % self.name
        now = {}
        for source in files('src/%s/*.c' % self.name):
            now.update(functions(source))
        if REMEMBER:
            json.dump({n: fingerprint(t) for n, t in sorted(now.items())}, open(list_, 'w', newline='\n'), indent=0)
        if not os.path.exists(list_):
            return {}
        known = json.load(open(list_))
        return {n: t for n, t in now.items() if known.get(n) != fingerprint(t)}

    def jobs(self):
        self.objects = []
        suffix = '_' + self.version if self.version else ''
        flags = self.folder + '/from_c.inc'
        text = ''.join('.set FROM_C_%s, 1\n' % n for n in sorted(self.matched)) + '.set GAME_VERSION, %s\n' % (self.version or '0')
        if not os.path.exists(flags) or open(flags).read() != text:
            open(flags, 'w', newline='\n').write(text)
        for source in sorted(files('exact/%s/*.s' % self.name)):
            base = os.path.basename(source)[:-2]
            if base.startswith('data') and base != 'data' + suffix:
                continue
            if base == 'imports' and not self.changed:
                continue
            target = '%s/%s.exact.o' % (self.folder, base)
            self.objects.append(target)
            if not newer(target, source, flags):
                yield source, [CLANG, *TARGET, '-c', '-x', 'assembler', '-Wa,-mrelax-relocations=no', '-Iexact', '-Wa,-I' + self.folder, '-o', target, self.with_flags(source, base)]
        # The menu runs without any library; the other programs use the headers of the SDK.
        system = [] if self.name in ('menu', 'modhost') else ['-isystem', SDK + '/target/include']
        if not QUICK and SAME_COMPILER:
            for source in sorted(files('src/%s/*.c' % self.name)):
                target = '%s/%s.c.o' % (self.folder, os.path.basename(source)[:-2])
                if self.matched:
                    self.objects.append(target)
                if not newer(target, source, *files('include/*.h'), *files('src/%s/*.h' % self.name)):
                    yield source, [CLANG, *C_FLAGS, *LEVEL[self.name], *system, '-Isrc/' + self.name, '-DGAME_VERSION=%s' % (self.version or '0'), '-c', source, '-o', target]

        if self.changed:
            source, target = self.folder + '/changed.c', self.folder + '/changed.o'
            open(source, 'w', encoding='utf8', newline='\n').write('#pragma GCC visibility push(hidden)\n#include "functions.h"\n\n' + '\n\n'.join(t for _, t in sorted(self.changed.items())) + '\n')
            self.objects.append(target)
            yield source, [CLANG, *C_FLAGS, *[x for x in LEVEL[self.name] if x != '-fno-plt'], '-fno-jump-tables', *system, '-Isrc/' + self.name, '-DGAME_VERSION=%s' % (self.version or '0'), '-c', source, '-o', target]

    def make_room(self):
        """Where the changed functions go: into the place of the original one, or into free room with a jump there. Nothing else moves."""
        data = open(self.folder + '/changed.o', 'rb').read()
        start, = struct.unpack_from('<Q', data, 40)
        count, names = struct.unpack_from('<HH', data, 60)
        table = [struct.unpack_from('<IIQQQQIIQQ', data, start + 64 * i) for i in range(count)]
        name = lambda s: data[table[names][4] + s[0]:data.index(b'\0', table[names][4] + s[0])].decode()
        symbols = next(s for s in table if s[1] == 2)
        text = table[symbols[6]][4]
        missing = set()                                        # functions of the system that the new code calls
        for i in range(symbols[5] // 24):
            n, _, _, section = struct.unpack_from('<IBBH', data, symbols[4] + 24 * i)
            if n and not section:
                missing.add(data[text + n:data.index(b'\0', text + n)].decode())
        parts = [(name(s), s[5], max(s[8], 1)) for s in table if s[2] & 2 and s[5] and not name(s).startswith(('.eh_frame', '.note', '.comment'))]
        bad = [n for n, size, _ in parts if n.startswith(('.data', '.bss', '.tbss'))]
        if bad:
            raise RuntimeError('a new variable (%s) has no room in the program: use "const", or one of the variables of data.h' % ', '.join(bad))
        place = json.load(open('exact/%s/places%s.json' % (self.name, '_' + self.version if self.version else '')))
        imports = 'exact/%s/imports.s' % self.name
        known = re.findall(r'\.globl (\w+)', open(imports).read()) if os.path.exists(imports) else []
        parts += [('.text.' + n, 6, 1) for n in known if n in missing]
        self.bridges = {'.text.' + n for n in known if n in missing}
        end = min(address for _, address, _, size, _ in self.layout['sections'] if address >= self.layout['text'][0])
        free, script, rest = [[self.layout['text'][0], end]], [], []
        for n, size, align in parts:
            slot = place.get(n[6:]) if n.startswith('.text.') else None
            if slot and size <= slot[1]:
                script.append((slot[0], n, None))
                free.append([slot[0] + size, slot[0] + slot[1]])
            else:
                if slot:
                    free.append([slot[0] + 5, slot[0] + slot[1]])
                rest.append((size, align, n, slot))
        for size, align, n, slot in sorted(rest, reverse=True):
            for room in sorted(free, key=lambda x: x[1] - x[0]):
                at = (room[0] + align - 1) // align * align
                if at + size <= room[1]:
                    room[0] = at + size
                    script.append((at, n, slot))
                    break
            else:
                largest = max(b - a for a, b in free)
                raise RuntimeError('%s needs %d bytes, and the largest free room in this program has %d. Make it shorter, or shorten another function you change.' % (n, size, largest))
        return script

    def with_flags(self, source, base):
        """The assembler gets the version and the list of what comes from C before the file itself."""
        path = '%s/%s.in.s' % (self.folder, base)
        text = '.include "%s/from_c.inc"\n.include "%s"\n' % (self.folder, source)
        if not os.path.exists(path) or open(path).read() != text:
            open(path, 'w', newline='\n').write(text)
        return path

    def place_line(self, name):
        if name not in self.matched:
            return '    *.exact.o(.text.%s)' % name
        return '    *.c.o(.text.%s)' % name + ''.join(' BYTE(%d)' % b for b in self.filler.get(name, b''))

    def link(self):
        suffix = '_' + self.version if self.version else ''
        order = open('exact/%s/order%s.txt' % (self.name, suffix)).read().split()
        script = ['SECTIONS {', '  .text 0 : {'] + [self.place_line(n) for n in order] + ['    *(.text.libraries)', '  }']
        for name, address, _, size, nobits in self.layout['sections']:
            script.append('  %s 0x%x%s : SUBALIGN(1) { *(%s) }' % (name, address, ' (NOLOAD)' if nobits else '', name))
        moved = self.make_room() if self.changed else []
        for k, (address, name, _) in enumerate(sorted(moved)):
            script.append('  .changed_%d 0x%x : SUBALIGN(1) { "%s/%s"(%s) }' % (k, address, self.folder, 'imports.exact.o' if name in self.bridges else 'changed.o', name))
        script += ['  %s = 0x%x;' % edge for edge in self.layout['edges'].items()]
        script += ['  /DISCARD/ : { *(.text.*) *(.comment) *(.note*) *(.llvm*) *(.rodata .rodata.*) *(.data.*) *(.eh_frame) }', '}']
        path = self.folder + '/layout.ld'
        open(path, 'w', newline='\n').write('\n'.join(script) + '\n')
        linked = self.folder + '/linked.elf'
        response = self.folder + '/objects.rsp'
        open(response, 'w').write('\n'.join('"%s"' % o for o in self.objects))
        run(LLD, '-m', 'elf_x86_64', '-static', '--no-relax', '--build-id=none', '--no-check-sections', '--allow-multiple-definition', '-z', 'max-page-size=1', '-T', path, '-o', linked, '@' + response)
        parts = sections(linked)
        image = bytearray(self.layout['size'])
        for position, file in self.layout['parts']:
            data = open('exact/%s/%s' % (self.name, file), 'rb').read()
            image[position:position + len(data)] = data
        text = parts['.text'][1][:self.layout['text'][0]]
        begin = self.layout['text'][1]
        image[begin:begin + len(text)] = text
        last = len(text)
        for k, (address, name, slot) in enumerate(sorted(moved)):
            code = parts['.changed_%d' % k][1]
            if slot:                                           # the original place only jumps to the new one
                image[begin + slot[0]:begin + slot[0] + slot[1]] = (b'\xe9' + struct.pack('<i', address - slot[0] - 5)).ljust(slot[1], b'\xcc')
            last = max(last, address + len(code))
        for k, (address, name, slot) in enumerate(sorted(moved)):
            own = json.load(open('exact/%s/places%s.json' % (self.name, '_' + self.version if self.version else ''))).get(name[6:])
            code = parts['.changed_%d' % k][1]
            if own and not slot:
                image[begin + own[0]:begin + own[0] + own[1]] = code.ljust(own[1], b'\xcc')
        for k, (address, name, slot) in enumerate(sorted(moved)):
            code = parts['.changed_%d' % k][1]
            image[begin + address:begin + address + len(code)] = code
        if last > len(text) and image[:4] == b'\x7fELF':        # the code became longer: the head of the file says so
            head, = struct.unpack_from('<Q', image, 32)
            struct.pack_into('<QQ', image, head + 32, last, last)
        for name, _, offset, size, nobits in self.layout['sections']:
            if not nobits:
                data = parts[name][1]
                if len(data) != size:
                    raise RuntimeError('%s: section %s has %d bytes instead of %d' % (self.tag, name, len(data), size))
                image[offset:offset + size] = data
        os.makedirs(os.path.dirname(self.target) or '.', exist_ok=True)
        self.moved = moved
        open(self.target, 'wb').write(image)
        return hashlib.sha256(image).hexdigest() == self.layout['sha256']


def main():
    begun = time.time()
    chosen = [a for a in sys.argv[1:] if not a.startswith('-')]
    steps = [[('menu', OUT + '/menu_1.002.001.elf', '1002'), ('menu', OUT + '/menu_1.003.001.elf', '1003'),
              ('modhost', OUT + '/mod_host_1.002.001.bin', '1002'), ('modhost', OUT + '/mod_host_1.003.001.bin', '1003')],
             [('goodloader', OUT + '/goodloader.elf', None)],
             [('loader', 'LeonidaLoader_v0.8.elf', None)]]
    # what stands in a later step carries the results of the one before
    groups = [[Program(*w) for w in step if not chosen or w[0] in chosen] for step in steps]
    good, failed = True, False
    for group in groups:
        todo = [(p, *j) for p in group for j in p.jobs()]
        with cf.ThreadPoolExecutor(max(2, (os.cpu_count() or 4) - 4)) as pool:
            waiting = {pool.submit(run, *command): (p, source) for p, source, command in todo}
            for done in cf.as_completed(waiting):
                p, source = waiting[done]
                if done.exception():
                    failed = True
                    print('  FAIL  %s (%s)\n%s' % (source, p.tag, done.exception()))
        if failed:
            sys.exit('\n  Stopped: these files have to be right first. The last good ELF was kept.')
        for p in group:
            try:
                same = p.link()
            except RuntimeError as problem:
                sys.exit('  FAIL  %s\n        %s\n\n  Stopped. The last good ELF was kept.' % (p.target, problem))
            good = good and same
            print('  %-29s %5d files  %s' % (p.target, len(p.objects), 'byte for byte the original' if same else 'NOT the original any more'))
            if p.changed:
                print('  %-29s changed by you: %s' % ('', ', '.join(sorted(p.changed))))
    print('\n  %s in %d seconds.' % ('Built' if good else 'Built with changes', time.time() - begun))
    return good


if __name__ == '__main__':
    if not os.path.isdir(SDK):
        sys.exit('  FAIL  the PS5 payload SDK is missing: %s' % SDK)
    main()
