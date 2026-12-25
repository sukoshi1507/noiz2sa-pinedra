# Noiz2sa for MiSTer (Pinedra)

[Noiz2sa](https://github.com/ledyba/noiz2sa), the abstract shoot 'em up by Kenta Cho (ABA Games, 2002), on the MiSTer FPGA with [Pinedra Collection](https://github.com/pinedra-collection/collection). An unofficial port; the game is free and included.

| | Pad | Keyboard |
|---|---|---|
| Move | D-pad or left stick | Arrows |
| Shoot, choose | A or Y | Z |
| Slow down | B or X | X |
| Pause | Start or Select | P |
| Leave | MiSTer's menu | Esc |

## What the patch changes
- The picture goes into one texture kept for the whole game, instead of a new one each frame.
- Barrages are loaded in the order of their names, so that a stage is the same on every disk.
- Scores are saved at each game over and stage clear, first thing on leaving, and never half written.
- Buttons for a pad, pause included; a shorter sound buffer.
- A piece of music that cannot be read no longer silences the effects.
- The music is encoded again when building: its 2002 Vorbis form is refused by Pinedra's SDL2_mixer.

## Building
Pinedra Collection's own `build.sh WORKDIR` first (runtime and the `pinedra-arm` container), then `./build.sh WORKDIR`; ffmpeg with libvorbis is needed. `./deploy.sh WORKDIR HOST` puts it on a MiSTer.

## Credits
Noiz2sa is by Kenta Cho, the SDL2 version by ledyba. See `LICENSE-Noiz2sa.txt` and `LICENSES-libraries.txt`.
