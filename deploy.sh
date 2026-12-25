#!/bin/bash
# deploy.sh WORKDIR HOST - puts a build on a MiSTer that has Pinedra Collection, over SSH.
# It changes none of Pinedra's own files. Scores stay.
set -euo pipefail
C=$(cd "${1:?WORKDIR}/noiz2sa-card" && pwd) HOST=${2:?HOST}
tar -b 2048 -C "$C" -cf - pinedra "_Pinedra Collection" | ssh "root@$HOST" 'set -e
[ -f /media/fat/pinedra/pinedrad.sh ] || { echo "no Pinedra Collection on this MiSTer"; exit 1; }
[ -z "$(pidof noiz2sa)" ] || { echo "Noiz2sa is running: leave it first"; exit 1; }
tar -B -b 2048 -xof - -C /media/fat; sync
echo "Noiz2sa $(cat /media/fat/pinedra/noiz2sa/VERSION) installed"'
