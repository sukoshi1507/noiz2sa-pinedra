#!/bin/sh
# Noiz2sa on the Pinedra GPU (the Pinedra core loaded). The game's files (images, sounds and the
# barrages' folders) come with the program, in data/. The scores (noiz2sa.prf) go to the game's data
# folder, games/pinedra/noiz2sa on the drive Pinedra Collection uses.
cd "$(dirname "$0")" || exit 1
PKG=$PWD
export LD_LIBRARY_PATH=/media/fat/pinedra/lib
[ -f /media/fat/pinedra/settings.sh ] && . /media/fat/pinedra/settings.sh "${PND_GAME:-noiz2sa}"
[ "${pnd_data_ok-1}" ] || exit 1
D=${pnd_data:-/media/fat/games/pinedra/noiz2sa}
mkdir -p "$D" || exit 1
export NOIZ2SA_PREF="$D/noiz2sa.prf"
export PND_MODE="${PND_MODE:-${pnd_w:-640}x${pnd_h:-480}}"
[ "${pnd_fps:-0}" = 1 ] && export PND_HUD="${PND_HUD-1}"
cd "$PKG/data" || { echo "Noiz2sa's files are not in $PKG/data" >&2; exit 1; }
exec "$PKG/noiz2sa" "$@"
