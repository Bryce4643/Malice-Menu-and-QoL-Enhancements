"""Builds the radio's module (build/module.bin) from Malice's sources, then the payload that carries it."""
import os, struct, subprocess, sys
here = os.path.dirname(os.path.abspath(__file__))
os.chdir(here)
os.makedirs('build', exist_ok=True)
# the repository's root: next to port/, or in Malice-Menu/ in the working folder
root = '../../Malice-Menu' if os.path.isdir('../../Malice-Menu') else '../..'
src = root + '/MaliceMenu/src'
llvm = '../out/v08-build/toolchain/llvm/bin/'


def run(*command):
    done = subprocess.run(command, capture_output=True, text=True)
    if done.returncode:
        sys.exit(done.stderr or done.stdout)
    if done.stderr:
        print(done.stderr)


# the stubs between the game's code and the station, taken from the menu's code_stubs.c as they are
text = open(src + '/code_stubs.c', encoding='utf-8').read()
head = text[text.index('#define STR2'):text.index('#define STUB')] + text[text.index('#define STUB'):].split('\n')[0] + '\n'
first = text.index('STUB("stub_text")')
start = text.rfind('__asm__', 0, first)
body = text[text.index('STUB("stub_text")'):text.index('STUB("stub_friend")')]
body = body[:body.rfind('/*')] if body.rstrip().endswith('*/') else body
hidden = ['g_txOn', 'g_txN', 'g_txSeen', 'g_goText', 'g_goTrack', 'g_trackLock', 'g_stStation', 'station_text',
          'g_lgAsk', 'g_lgKey', 'g_lgReal', 'g_lgTexture', 'logo_make', 'g_goDraw', 'g_goSort', 'g_goWrap']
open('build/stubs.c', 'w', encoding='utf-8').write(
    '#include <stdint.h>\n' + head +
    '__asm__(".text\\n"\n' + ''.join('".hidden %s\\n"\n' % n for n in hidden) + body + ');\n')

flags = ['-target', 'x86_64-sie-ps5', '-march=znver2', '-Oz', '-std=gnu17', '-ffreestanding', '-fno-builtin', '-fPIE',
         '-fdirect-access-external-data', '-fvisibility=hidden', '-fno-stack-protector', '-fno-asynchronous-unwind-tables',
         '-fno-strict-aliasing', '-I', src, '-I', here]
import glob
objects = []


def compile_(path, name, *more):
    out = 'build/%s.o' % name
    run(llvm + 'clang', *flags, *more, '-c', path, '-o', out)
    objects.append(out)


defs = ['-ffunction-sections', '-fdata-sections', '-include', '../plugins/plug_defs.h']
compile_('glue.c', 'glue', *defs)
compile_('build/stubs.c', 'stubs', *defs)
compile_('../plugins/plug.c', 'plug', *defs)
compile_('../plugins/plug_teleport.c', 'plug_teleport', *defs)
# code_stubs and visual: the menu's own hooks, not wanted (the station's are above).  teleport: through plug_teleport.
for path in sorted(glob.glob(src + '/*.c') + glob.glob(src + '/tables/*.c')):
    if os.path.basename(path) not in ('code_stubs.c', 'visual.c', 'teleport.c'):
        compile_(path, 'm_' + os.path.basename(path)[:-2], *defs)
run(llvm + 'ld.lld', '-m', 'elf_x86_64', '-static', '--build-id=none', '--gc-sections', '-e', 'g_module', '-T', 'module.ld', '-o', 'build/module.elf', *objects)
d = open('build/module.elf', 'rb').read()
sh, = struct.unpack_from('<Q', d, 40)
count, names = struct.unpack_from('<HH', d, 60)
T = [struct.unpack_from('<IIQQQQIIQQ', d, sh + 64 * i) for i in range(count)]
sec = {d[T[names][4] + s[0]:d.index(b'\0', T[names][4] + s[0])].decode(): s for s in T}
extra = [n for n, s in sec.items() if s[2] & 2 and s[5] and n not in ('.image', '.bss')]
assert not extra, 'sections that would be missing: %s' % extra
image, bss = sec['.image'], sec['.bss']
assert image[3] == 0x9201000000
size = bss[3] + bss[5] - image[3]
data = bytearray(d[image[4]:image[4] + image[5]])
struct.pack_into('<I', data, 4, size)
open('build/module.bin', 'wb').write(data)
print('module: %d bytes of code and tables, %d with variables' % (len(data), size))

# the payload
sys.path.insert(0, here + '/../scripts')
from menusyms import symbols
tick = symbols('../out/v08-build/build/menu_1003/linked.elf')['tick_online_session']
pointer = symbols('../malice/build/malice.elf')['g_module']
open('build/menu.h', 'w').write('#define MENU_TICK 0x%x\n#define MENU_MODULE 0x%x\n' % (tick, pointer))
run(sys.executable, here + '/make_helper.py')
loader = root + '/MaliceLoader'
sdk = os.environ.get('PS5_PAYLOAD_SDK_WSL', '$HOME/ps5-sdk/ps5-payload-sdk')  # the SDK's path inside WSL


def wsl(path):
    p = os.path.abspath(path).replace('\\', '/')
    return '/mnt/' + p[0].lower() + p[2:]


command = ('export PS5_PAYLOAD_SDK=%s; cd "%s" && %s/bin/prospero-clang -std=gnu17 -O2 -Wall '
           '-Wno-unused-function -Wno-unused-variable -ffile-prefix-map="%s"=. -ffile-prefix-map="%s"=port -I. -Ibuild -I"%s" -I"%s" -I"%s" -o MaliceRadio.elf build/radio_payload.c "%s" module_blob.S "%s" '
           '-lkernel_sys -lpthread') % (sdk, wsl('.'), sdk, wsl(root), wsl('..'), wsl(loader + '/source'), wsl(src), wsl(root + '/MalicePlugins/src'), wsl(loader + '/source/radio.c'), wsl(loader + '/source/memory_stub.S'))
done = subprocess.run(['wsl', 'bash', '-c', command], capture_output=True, text=True)
print((done.stdout + done.stderr)[-3000:])
if done.returncode:
    sys.exit('the payload did not build')
print('payload: %d bytes -> radio/MaliceRadio.elf' % os.path.getsize('MaliceRadio.elf'))
