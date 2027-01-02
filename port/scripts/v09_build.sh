# The menu: a copy of the 0.8 source (../source), unlocked and restyled, built, then our own code and header
# videos patched in -> out/malice-menu.elf.  Needs LLVM 23.1.6 in ../source/toolchain/llvm (see ../source/README.md).
set -e
here="$(cd "$(dirname "$0")/.." && pwd)"
P="${PYTHON:-python}"
[ -d "$here/out/v08-build" ] || { mkdir -p "$here/out"; cp -r "$here/../source" "$here/out/v08-build"; }
cd "$here/out/v08-build"
for f in $(cd ../../../source/exact && ls menu/*.s loader/*.s); do cp "../../../source/exact/$f" "exact/$f"; done
if [ ! -f ../v08-exact.elf ]; then   # the untouched build, once: the videos are found by what stood there
  $P -E -s -B tools/build.py --exact > ../v08-exact.log 2>&1 || { tail -20 ../v08-exact.log; exit 1; }
  cp LeonidaLoader_v0.8.elf ../v08-exact.elf
fi
$P ../../scripts/v08_unlock.py .
$P ../../scripts/v09_design.py asm .
$P -E -s -B tools/build.py --exact > ../v09-build.log 2>&1 || { tail -20 ../v09-build.log; exit 1; }
tail -4 ../v09-build.log
$P ../../scripts/v09_malice.py . LeonidaLoader_v0.8.elf
$P ../../scripts/v09_design.py video LeonidaLoader_v0.8.elf ../v08-exact.elf ../../header ../malice-menu.elf
