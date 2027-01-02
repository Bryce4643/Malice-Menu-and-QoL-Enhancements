"""Read menu symbol offsets straight out of the built MaliceMenu.elf.

Hardcoding these broke twice: every rebuild shifts them, and a stale table makes
a healthy install look broken.  Always derive them from the ELF that was sent.
"""
import os, struct

_BO = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'build-out')
# Prefer the snapshot taken when the payload was last sent: build-out/ moves ahead
# of the console as soon as anything is rebuilt, and reading symbols from a build
# the console is not running gives silently wrong addresses.
_SNAP = os.path.join(_BO, 'installed', 'MaliceMenu.elf')
ELF = _SNAP if os.path.exists(_SNAP) else os.path.join(_BO, 'MaliceMenu.elf')

def symbols(path=ELF):
    b = open(path, 'rb').read()
    assert b[:4] == b'\x7fELF' and b[4] == 2, 'expected 64-bit ELF'
    e_shoff, = struct.unpack_from('<Q', b, 0x28)
    e_shentsize, e_shnum, e_shstrndx = struct.unpack_from('<HHH', b, 0x3a)
    sh = []
    for i in range(e_shnum):
        o = e_shoff + i * e_shentsize
        name, typ, flags, addr, off, size, link, info, align, entsize = \
            struct.unpack_from('<IIQQQQIIQQ', b, o)
        sh.append(dict(name=name, type=typ, addr=addr, off=off, size=size,
                       link=link, entsize=entsize))
    shstr = sh[e_shstrndx]
    def sname(n):
        end = b.index(b'\0', shstr['off'] + n)
        return b[shstr['off'] + n:end].decode()
    out = {}
    for s in sh:
        if s['type'] not in (2, 11) or not s['entsize']:   # SYMTAB / DYNSYM
            continue
        strtab = sh[s['link']]
        for k in range(s['size'] // s['entsize']):
            o = s['off'] + k * s['entsize']
            st_name, st_info, st_other, st_shndx, st_value, st_size = \
                struct.unpack_from('<IBBHQQ', b, o)
            if not st_name or not st_value:
                continue
            end = b.index(b'\0', strtab['off'] + st_name)
            nm = b[strtab['off'] + st_name:end].decode(errors='replace')
            out.setdefault(nm, st_value)
    return out

if __name__ == '__main__':
    s = symbols()
    want = ['g_orig', 'g_args', 'g_game_base', 'g_acq_orig', 'g_acqIdx',
            'g_padTsc', 'g_frame', 'g_evtPos', 'g_open', 'g_scriptFrame',
            'pad_hook', 'acq_hook', 'script_hook', 'g_sndQueue', 'g_nfReq']
    print(f'{len(s)} symbols in {os.path.normpath(ELF)}\n')
    for w in want:
        print(f'  {w:16s} {hex(s[w]) if w in s else "(absent)"}')
