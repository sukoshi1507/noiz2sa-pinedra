// Build with -ffunction-sections -fdata-sections -Wl,--gc-sections,
// -I pointing to the patched src directory, degutil.c, clrtbl.c and -lm.
// Include screen.c to exercise its private tables without a video device.
#include "screen.c"
#include <assert.h>

static Uint8 first[LAYER_WIDTH * LAYER_HEIGHT], second[sizeof first];

int main(void) {
  initDegutil();
  pitch = LAYER_WIDTH;
  makeSmokeBuf();
  for (int pass = 0; pass < 64; ++pass) {
    for (int i = 0; i < lyrSize; ++i) {
      first[i] = l1buf[i] = (i + 13*pass) & 255;
      second[i] = l2buf[i] = (i*103 + pass*17 + i/pitch) & 255;
    }
    smokeScreen();
    for (int y = 0; y < LAYER_HEIGHT; ++y) {
      for (int x = 0; x < LAYER_WIDTH; ++x) {
        int i = x + y*pitch;
        int mx = x + sctbl[(x*8) & (DIV-1)]/128;
        int my = y + sctbl[(y*8) & (DIV-1)]/128;
        int valid = mx >= 0 && mx < LAYER_WIDTH && my >= 0 && my < LAYER_HEIGHT;
        int c = valid ? second[mx + my*pitch] : 0;
        assert(l1buf[i] == colorDfs[first[i]]);
        assert(l2buf[i] == colorDfs[c]);
      }
    }
  }
  puts("Smoke layers match the reference lookup.");
  return 0;
}
