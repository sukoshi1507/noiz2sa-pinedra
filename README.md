# Noiz2sa for MiSTer (Pinedra)

[Noiz2sa](https://github.com/ledyba/noiz2sa), the abstract shoot 'em up by Kenta Cho (ABA Games, 2002), on the MiSTer FPGA with [Pinedra Collection](https://github.com/pinedra-collection/collection). An unofficial port; the game is free and included.

> **A fan port.** It is made with respect for the independent spirit of the game and the work of its author. Its aim is to help more people discover titles that are usually known only to players in Japan.

![Two moments of the game](screenshot.png)

*Pictures from the same code built for the PC. [En français plus bas.](#en-français)*

It is not part of Pinedra Collection and not made by ABA Games: please report problems with it [here](https://github.com/sukoshi1507/noiz2sa-pinedra/issues).

## Installing

You need a MiSTer with Pinedra Collection installed and set up (`pinedra_setup` run once).

**With update_all** (keeps it up to date):

1. Download [`downloader_noiz2sa_pinedra.ini`](https://github.com/sukoshi1507/noiz2sa-pinedra/releases/latest/download/downloader_noiz2sa_pinedra.ini) into the SD card's top folder, next to `downloader.ini`.
2. Run `update_all`.
3. In MiSTer's menu: **Pinedra Collection**, then **Noiz2sa**.

**By hand:** unpack the zip of the [latest release](https://github.com/sukoshi1507/noiz2sa-pinedra/releases/latest) into the SD card's top folder.

Pinedra Collection's own page of games does not show Noiz2sa: start it from MiSTer's menu.

## Playing

| | Pad | Keyboard |
|---|---|---|
| Move | D-pad or left stick | Arrows |
| Shoot, choose | A or Y | Z |
| Slow down | B or X | X |
| Pause | Start or Select | P |
| Leave | MiSTer's menu | Esc |

Green stars are bonus items, worth more when taken in a row. An extra ship comes at 200,000 points, then at 500,000 and every 500,000 after that.

Scores are kept in `games/pinedra/noiz2sa/noiz2sa.prf`, on the drive Pinedra Collection uses for its games.

## Tested

On one MiSTer, automated tests with temporary saves verified that a new record survives
a restart after game over or stage clear. A lower score kept the record. A truncated file
restored the defaults.

Played on one MiSTer with Pinedra Collection: smooth. Other MiSTers, processor speeds, 15 kHz CRTs and resolutions have not been checked. Reports are welcome.

## Removing

Take `downloader_noiz2sa_pinedra.ini` off the card, then delete `pinedra/noiz2sa`, `pinedra/cores.d/noiz2sa.txt` and `_Pinedra Collection/Noiz2sa.mgl`.

## What the patch changes
- At 640×480 the playfield and the two side panels use separate textures. Only changed
  panels are uploaded. The title and scaled output use a full frame.
- The smoke effect reuses two buffers and looks up the horizontal and vertical offsets
  separately. ARM NEON processes 16 pixels at a time. Other builds use the scalar path.
- Barrages are loaded in the order of their names, so that a stage is the same on every disk.
- Scores are saved at game over, at stage clear, and on exit.
  The game writes a temporary file before replacing the previous one. Truncated files and invalid
  menu selections fall back to the defaults.
- Buttons for a pad, pause included; a shorter sound buffer.
- A piece of music that cannot be read no longer silences the effects.
- The music is encoded again when building: its 2002 Vorbis form is refused by Pinedra's SDL2_mixer.

## Building
Pinedra Collection's own `build.sh WORKDIR` first (runtime and the `pinedra-arm` container), then `./build.sh WORKDIR`; ffmpeg with libvorbis is needed. `./deploy.sh WORKDIR HOST` puts it on a MiSTer.

## Credits
Noiz2sa is by Kenta Cho, the SDL2 version by ledyba. See `LICENSE-Noiz2sa.txt` and `LICENSES-libraries.txt`.

libBulletML is by shinichiro.h. Pinedra GPU and Pinedra Collection are by catallo and their contributors. The port was made by sukoshi1507.

## En français

> **Portage de fan.** Cette adaptation non officielle respecte le caractère indépendant du jeu et le travail de son auteur. Son but est de faire découvrir des titres habituellement connus du seul public japonais.

Portage non officiel de Noiz2sa sur MiSTer. Il faut Pinedra Collection déjà installé. Le jeu est gratuit et fourni.

1. Mets [`downloader_noiz2sa_pinedra.ini`](https://github.com/sukoshi1507/noiz2sa-pinedra/releases/latest/download/downloader_noiz2sa_pinedra.ini) à la racine de la carte SD, à côté de `downloader.ini`.
2. Lance `update_all`.
3. Dans le menu du MiSTer : **Pinedra Collection**, puis **Noiz2sa**.

Sans `update_all`, décompresse le zip de la dernière version à la racine de la carte SD.

A ou Y tire, B ou X ralentit le vaisseau, Start met en pause.
