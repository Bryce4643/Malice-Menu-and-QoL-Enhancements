"""Malice's look on the 0.8 source (assembly build), after v08_unlock.py.  Sizes never change.
   v09_design.py asm <copy of source>                   colours, names, VI2Gether and Theme rows
   v09_design.py video <built elf> <original elf> <dir> <out elf>   the four header/footer videos"""
import re, sys, struct


def asm(root):
    def read(path):
        return open(root + '/' + path, encoding='utf8', errors='surrogateescape', newline='').read()

    def write(path, text):
        open(root + '/' + path, 'w', encoding='utf8', errors='surrogateescape', newline='').write(text)

    def once(text, old, new, what):
        n = text.count(old)
        if n != 1:
            sys.exit('%s: expected 1, found %d' % (what, n))
        return text.replace(old, new)

    # the toasts' "Leonida: " is written into the buffer by the two notify functions, not kept as a string
    text = read('exact/loader/notifications.s')
    first = int.from_bytes(b'Malice M', 'little')
    pattern = (r'movabs rax, 4206753930927891788(.*?)lea rdi, \[rbp - 3290\]\n\tmov esi, 3066(.*?)'
               r'mov word ptr \[rbp - 3291\], 32\n\tmov qword ptr \[rbp - 3299\], rax\n')
    text, n = re.subn(pattern, lambda m: 'movabs rax, %d%slea rdi, [rbp - 3286]\n\tmov esi, 3062%s'
                      'mov dword ptr [rbp - 3291], %d\n\tmov word ptr [rbp - 3287], 32\n\tmov qword ptr [rbp - 3299], rax\n'
                      % (first, m[1], m[2], int.from_bytes(b'enu:', 'little')), text.replace('\r\n', '\n'), flags=re.S)
    if n != 2:
        sys.exit('toast name: expected 2, found %d' % n)
    # nothing may move (the loader has instructions with fixed distances): the 10 bytes come out of the int3 padding
    lines, owed, done = text.split('\n'), 0, 0
    for i, line in enumerate(lines):
        if 'mov word ptr [rbp - 3287], 32' in line:
            owed = 10
        elif owed and line == '\tint3':
            lines[i], owed = None, owed - 1
            done += 1
    if done != 20:
        sys.exit('toast name: %d bytes of padding taken, wanted 20' % done)
    text = '\n'.join(l for l in lines if l is not None)
    write('exact/loader/notifications.s', text)

    keep = ('Leonida State Prison', 'Leonida stars & stripes')      # places in the game's world
    for data in ('exact/menu/data_1002.s', 'exact/menu/data_1003.s', 'exact/loader/data.s'):
        text = read(data)
        count = 0

        def rename(m):
            nonlocal count
            old = m[2]
            new = old
            if old == '<i>LEONIDA</i>':
                new = '<i>MALICE</i>'
            elif old == '<i>v0.8':
                new = '<i>v1.0'
            elif ' ' in old and '/data/' not in old and not old.startswith(('/', '--', '<?xml', '==')) and old not in keep:
                new = old.replace('Leonida Menu', 'Malice Menu').replace('Leonida', 'Malice')
            if new == old:
                return m[0]
            count += 1
            gone = len(old) - len(new)          # only plain ASCII is removed, so characters are bytes
            return '%s"%s"%s' % (m[1], new, '\n\t.zero %d' % gone if gone else '')

        text = re.sub(r'(\.asciz )"((?:[^"\\\r\n]|\\.)*)"', rename, text)
        # the same in strings that are one piece of a longer one: exact length (a space makes up the shorter name)
        for old, new in (('~BLIP_EMOJI_FIRE~ ~b~Leonida Menu~b~ ', '~BLIP_EMOJI_FIRE~ ~r~Malice Menu~r~  '),
                         ('Leonida Menu~b~ ', 'Malice Menu~b~  '), ('<i>v0.8', '<i>v1.0')):
            count += text.count('.ascii "%s"' % old)
            text = text.replace('.ascii "%s"' % old, '.ascii "%s"' % new)
        print('  %s: %d names' % (data, count))

        if data.startswith('exact/menu'):
            # the default theme in Malice's reds (bytes are B G R 0)
            head = re.search(r'^data_2665a0:\r?\n\t\.byte ', text, re.M)
            old = '0xff, 0x5b, 0x1e, 0, 0x5e, 0x1a, 0xa, 0, 0xff, 0x5b, 0x1e, 0, 0x5e, 0x1a, 0xa, 0, 0xae, 0x3a, 0x14, 0, '
            new = '0x3a, 0x1f, 0xd6, 0, 0x20, 0x12, 0x5a, 0, 0x3a, 0x1f, 0xd6, 0, 0x20, 0x12, 0x5a, 0, 0x26, 0x14, 0x8f, 0, '
            if text[head.end():head.end() + len(old)] != old:
                sys.exit('theme colours not where expected')
            text = text[:head.end()] + new + text[head.end() + len(old):]

            # main page: the Settings record takes VI2Gether's place (17 rows, see menu_pages.s)
            at = text.index('.quad aSettingsMenu')
            start = text.rfind('.quad ', 0, at)          # VI2Gether's label
            preamble = text.rfind('\n\t.byte ', 0, start) + 1
            lines = text[preamble:].split('\n', 6)
            before, label, tail, mid, slabel, stail = lines[:6]
            assert label.strip().startswith('.quad') and 'aSettingsMenu' in slabel, lines[:6]
            text = text[:preamble] + '\n'.join([mid, slabel, stail, mid, slabel, stail, lines[6]])

            # Settings page: no Theme row (the table of row numbers, and its count of 12 via integrity.s)
            text = once(text, '.byte 0xe, 0x11, 0, 1, 2, 0x10, 0x44, 0x80, 0xc, 0xd, 0x81, 9, 0xa, 0x82,',
                        '.byte 0xe, 0x11, 1, 2, 0x10, 0x44, 0x80, 0xc, 0xd, 0x81, 9, 0xa, 0xa, 0x82,', 'settings rows')
            m = re.search(r'^jpt_1B48CD:\r?\n\t\.byte (0x\w+, 0x\w+, 0xf6, 0xff), ', text, re.M)
            text = text[:m.start()] + 'jpt_1B48CD:\n\t.long malice_settings_rows - jpt_1B48CD\n\t.byte ' + text[m.end():]
        write(data, text)

    path = 'exact/menu/menu_pages.s'
    text = read(path)
    text = once(text, '.L1b457b:\n\tpush 18\n', '.L1b457b:\n\tpush 17\n', 'main page count')
    text = once(text, '\n.L1b3d35:\n', '\n\t.globl malice_rows_done\nmalice_rows_done:\n.L1b3d35:\n', 'count exit')
    write(path, text)

    path = 'exact/menu/integrity.s'          # room left over in a check that does nothing now
    text = read(path)
    text = once(text, 'verify_seal_header:\n\txor eax, eax\n\tret\n', 'verify_seal_header:\n\txor eax, eax\n\tret\n'
                '\t.globl malice_settings_rows\nmalice_settings_rows:\n\tpush 12\n\tpop r14\n\tjmp malice_rows_done\n', 'stub')
    text, n = re.subn(r'(jmp malice_rows_done\n\t\.fill \d+ - \(\. - verify_seal_header\))', r'\1', text)
    assert n == 1
    write(path, text)

    path = 'exact/menu/settings.s'
    text = read(path)
    mask = (2054975 & ~0x1FFF) | (0x1FFF & ~(1 << 5 | 1 << 6 | 1 << 9))
    write(path, once(text, 'mov ecx, 2054975\n', 'mov ecx, %d\n' % mask, 'row mask'))

    # only theme 0
    path = 'exact/menu/themes.s'
    text = read(path)
    head = re.search(r'^get_selected_theme_id:\r?\n', text, re.M)
    end = re.compile(r'^\t\.size get_selected_theme_id,', re.M).search(text, head.end())
    import os
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    from v08_unlock_sizes import size_of
    size = size_of(root + '/build/menu_1003/themes.exact.o', 'get_selected_theme_id')
    write(path, text[:head.end()] + '\txor eax, eax\n\tret\n\t.fill %d - (. - get_selected_theme_id), 1, 0xcc\n' % size + text[end.start():])


def video(built, original, videos, out):
    data = bytearray(open(built, 'rb').read())
    old = open(original, 'rb').read()
    for name, at, size in (('intro_head', 0x21170a0, 747937), ('intro_foot', 0x21cda50, 320053),
                           ('loop_head', 0x221bc90, 679338), ('loop_foot', 0x22c1a40, 308972)):
        want = old[at:at + size]
        assert want[4:8] == b'ftyp' and data.count(want) == 1, name
        new = open('%s/%s.mp4' % (videos, name), 'rb').read()
        pad = size - len(new)
        assert pad >= 8, name
        new += struct.pack('>I', pad) + b'free' + bytes(pad - 8)
        where = data.find(want)
        data[where:where + size] = new
        print('  %s at %#x' % (name, where))
    # strings the assembly keeps inside asset blobs; and our own theme file, so a saved blue theme is not read
    for was, now in ((b'  v0.8\0', b'  v1.0\0'), (b'/data/leonida/config/theme.cfg\0', b'/data/leonida/config/malic.cfg\0')):
        assert len(was) == len(now) and data.count(was), was
        print('  %d x %s' % (data.count(was), now[:-1].decode()))
        data = data.replace(was, now)
    open(out, 'wb').write(data)


{'asm': asm, 'video': video}[sys.argv[1]](*sys.argv[2:])
