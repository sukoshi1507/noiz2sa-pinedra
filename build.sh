#!/bin/bash
# build.sh WORKDIR - Noiz2sa (Kenta Cho, 2002) for the MiSTer, shown through the Pinedra GPU.
# WORKDIR has Pinedra Collection's runtime (its own build.sh WORKDIR puts it there) and the
# container image pinedra-arm exists.
#
# Noiz2sa: ledyba's SDL2 version, github.com/ledyba/noiz2sa at 15a7392, with noiz2sa-pinedra.patch
# (see README.md). BulletML's library comes with it as source.
# Out: WORKDIR/noiz2sa-card/, the files as they go onto the MiSTer's card.
# With COLLECTION=1: WORKDIR/noiz2sa-mister/, the program alone for Pinedra Collection.
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
W=$(cd "${1:?WORKDIR}" && pwd)
[ -f "$W/runtime/lib/libSDL2-2.0.so.0" ] || { echo "no runtime in $W: run Pinedra Collection's build.sh $W first"; exit 1; }
if [[ ${COLLECTION:-0} != 1 ]]; then
    ffmpeg -hide_banner -encoders 2>/dev/null | grep libvorbis >/dev/null ||
        { echo "ffmpeg with libvorbis is needed (the music)"; exit 1; }
fi
rm -rf "$W/noiz2sa-src" && git init -q "$W/noiz2sa-src"
git -C "$W/noiz2sa-src" config core.autocrlf false
git -C "$W/noiz2sa-src" fetch -q --depth 1 https://github.com/ledyba/noiz2sa.git 15a739226b3a3bda2639d99ce61b5f69afd9f178
git -C "$W/noiz2sa-src" checkout -q FETCH_HEAD
git -C "$W/noiz2sa-src" apply --whitespace=nowarn "$HERE/noiz2sa-pinedra.patch"

docker run --rm --network none -u "$(id -u):$(id -g)" -v "$W:/w" -v "$HERE:/port:ro" -w /w pinedra-arm bash -ec '
rm -rf noiz2sa-obj
make -j"$(nproc)" -f /port/Makefile SRC=/w/noiz2sa-src OUT=/w/noiz2sa-obj \
    CC=arm-linux-gnueabihf-gcc CXX=arm-linux-gnueabihf-g++ ARCH="-mcpu=cortex-a9 -mfpu=neon -mfloat-abi=hard" \
    SDL_CFLAGS="-I/w/runtime/sdl2/include -I/w/runtime/sdl2/include/SDL2" SDL_LIBS="-lSDL2_mixer -lSDL2" \
    LDFLAGS="-L/w/runtime/lib -Wl,-rpath-link,/w/runtime/lib -static-libstdc++ -static-libgcc"
arm-linux-gnueabihf-strip noiz2sa-obj/noiz2sa
'
# Collection installs the player's assets separately and generates the menu entry.
if [[ ${COLLECTION:-0} == 1 ]]; then
    G="$W/noiz2sa-mister"
    mkdir "$G"
    cp "$W/noiz2sa-obj/noiz2sa" "$HERE/run.sh" "$HERE/VERSION" "$HERE/LICENSE-Noiz2sa.txt" "$HERE/LICENSES-libraries.txt" "$G/"
    chmod +x "$G/run.sh" "$G/noiz2sa"
    exit 0
fi
C=$W/noiz2sa-card G=$W/noiz2sa-card/pinedra/noiz2sa
rm -rf "$C"
mkdir -p "$G/data" "$C/pinedra/cores.d" "$C/_Pinedra Collection"
cp "$W/noiz2sa-obj/noiz2sa" "$HERE/run.sh" "$HERE/VERSION" "$HERE/LICENSE-Noiz2sa.txt" "$HERE/LICENSES-libraries.txt" "$G/"
chmod +x "$G/run.sh" "$G/noiz2sa"
for d in images sounds zako middle boss; do cp -r "$W/noiz2sa-src/$d" "$G/data/"; done
# The music is from 2002 (libVorbis 1.0 RC1), in a form that Pinedra's SDL2_mixer (stb_vorbis) refuses:
# encoded again, same rate and channels.
for f in "$W"/noiz2sa-src/sounds/*.ogg; do
    ffmpeg -v error -nostdin -y -i "$f" -map 0:a -c:a libvorbis -q:a 5 -fflags +bitexact -flags:a +bitexact "$G/data/sounds/${f##*/}"
done
echo 'p_Noiz2sa|/media/fat/pinedra/noiz2sa/run.sh' > "$C/pinedra/cores.d/noiz2sa.txt"
printf '<mistergamedescription>\n  <rbf>%s</rbf>\n  <setname>p_Noiz2sa</setname>\n</mistergamedescription>\n' \
    'pinedra/config/Pinedra Collection' > "$C/_Pinedra Collection/Noiz2sa.mgl"
ls -l "$G"; du -sh "$C"
