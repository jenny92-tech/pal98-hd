#!/bin/sh
# Bundle an existing GLES build with matching runtime libraries.
set -eu
runtime=$(cd "${1:?runtime directory required}" && pwd)
name=仙剑98重置版
output=$PWD/$name.zip
src=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
game=$tmp/pal98hd_linux
mkdir -p "$game/lib" "$game/data"
cp "$src/$name.sh" "$tmp/"
chmod +x "$tmp/$name.sh"
cp -R "$src/../../LICENSE" "$runtime/licenses" "$runtime/LICENSE-SDL.txt" "$game/"
cp -L "$runtime/libSDL3.so.0" "$runtime"/art/*.so* "$game/lib/"
cp "$src/../sdlpal-direct" "$game/"
chmod +x "$game/sdlpal-direct"
echo '将一份原始 .pal98pak 放在本目录下，运行期间请勿移动或删除。存档在 direct-save/。' > "$game/data/README.txt"
# zipfile sets the UTF-8 filename bit even under the C locale.
(cd "$tmp" && python3 -IB -m zipfile -c package.zip "$name.sh" pal98hd_linux)
mv "$tmp/package.zip" "$output"
