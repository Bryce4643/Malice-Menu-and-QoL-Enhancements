"""Writes prelude.c from prelude.lua.  Run it after every change of prelude.lua, before make."""
import os
here = os.path.dirname(os.path.abspath(__file__))
b = open(os.path.join(here, "prelude.lua"), "rb").read().replace(b"\r\n", b"\n")
rows = "\n".join("\t" + " ".join("%d," % c for c in b[i:i + 24]) for i in range(0, len(b), 24))
with open(os.path.join(here, "prelude.c"), "w", newline="\n") as f:
    f.write("/* Made by gen_plugin_tables.py from prelude.lua. */\nconst unsigned kPreludeSize = %d;\nconst char kPrelude[] = {\n%s\n};\n" % (len(b), rows))
