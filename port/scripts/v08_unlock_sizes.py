"""Size of a function in an object file (one section per function)."""
import struct, sys


def size_of(path, name):
    data = open(path, 'rb').read()
    start, = struct.unpack_from('<Q', data, 40)
    count, names = struct.unpack_from('<HH', data, 60)
    table = [struct.unpack_from('<IIQQQQIIQQ', data, start + 64 * i) for i in range(count)]
    for s in table:
        at = table[names][4] + s[0]
        if data[at:data.index(b'\0', at)].decode() == '.text.' + name:
            return s[5]
    sys.exit('no section for ' + name)
