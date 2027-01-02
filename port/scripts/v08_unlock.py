"""Removes Leonida 0.8's tamper checks from the assembly of a copy of its source.
Every patch keeps the code's size, so nothing else in the programs moves.   usage: v08_unlock.py <copy of source>"""
import re, sys

root = sys.argv[1]


def read(path):
    return open(root + '/' + path, encoding='utf8', newline='').read()


def write(path, text):
    open(root + '/' + path, 'w', encoding='utf8', newline='').write(text)


def sizes(path, name):
    """The old size in bytes, from the linked original."""
    import struct
    data = open(path, 'rb').read()
    start, = struct.unpack_from('<Q', data, 40)
    count, names = struct.unpack_from('<HH', data, 60)
    table = [struct.unpack_from('<IIQQQQIIQQ', data, start + 64 * i) for i in range(count)]
    for s in table:
        at = table[names][4] + s[0]
        if data[at:data.index(b'\0', at)].decode() == '.text.' + name:
            return s[5]
    sys.exit('no section for ' + name)


def patch(program, source, obj, name, body):
    size = sizes('%s/build/%s/%s.exact.o' % (root, program, obj), name)
    text = read(source)
    head = re.search(r'^%s:\r?\n' % name, text, re.M)
    end = re.compile(r'^\t\.size %s,' % name, re.M).search(text, head.end())
    new = ''.join('\t%s\n' % line for line in body)
    new += '\t.fill %d - (. - %s), 1, 0xcc\n' % (size, name)
    write(source, text[:head.end()] + new + text[end.start():])
    print('  %s: %s replaced (%d bytes)' % (source, name, size))


def replace(path, old, new, count):
    text = read(path)
    found = len(re.findall(old, text, re.M))
    if found != count:
        sys.exit('%s: expected %d of %r, found %d' % (path, count, old, found))
    write(path, re.sub(old, new, text, flags=re.M))
    print('  %s: %d x %s' % (path, count, new.strip().splitlines()[-1]))


# menu: the lock and its checks do nothing; the self hash hands back the stored hash of the original (the native call key comes from it)
for program in ('menu_1002', 'menu_1003'):
    patch_args = (program, 'exact/menu/integrity.s', 'integrity')
    if program == 'menu_1002':
        patch(*patch_args, 'flag_integrity_failure', ['xor eax, eax', 'ret'])
        patch(*patch_args, 'verify_seal_header', ['xor eax, eax', 'ret'])
        patch(*patch_args, 'verify_menu_integrity', ['mov eax, 256', 'ret'])
        patch(*patch_args, 'hash_image_in_steps', [
            'movups xmm0, xmmword ptr [rip + integrity_seal_magic + 8]', 'movups xmmword ptr [rdi + 120], xmm0',
            'movups xmm0, xmmword ptr [rip + integrity_seal_magic + 24]', 'movups xmmword ptr [rdi + 136], xmm0',
            'mov dword ptr [rdi + 116], 0', 'mov eax, 1', 'ret'])

# loader: the signature, seal and hash result (error E-31) counts as good; the menu in game memory is not hashed
replace('exact/loader/startup.s', r'^(\tlea eax, \[rax \+ 4\*rcx\]\r?\n)\ttest eax, eax\r?\n', r'\1\txor eax, eax\n', 2)
# loader: the menu in game memory is not hashed
for name in ('handle_menu_control_page', 'handle_menu_control_page_908f0'):
    patch('loader', 'exact/loader/helper_requests.s', 'helper_requests', name, ['xor eax, eax', 'ret'])

# menu: the key for calls into the game mixes in a value the loader leaves for the menu. In a genuine run it comes
# to zero (read from a running game); with anything changed it does not, and the first such call crashes the game.
replace('exact/menu/main_loop.s', r'test dword ptr \[rdi - 1676\], 4(?=\r?$)', 'test dword ptr [rdi - 1676], 0', 1)
