#include "nauty.h"
#include <assert.h>
#include <stdint.h>

void canonical_game(int points, int first, int second, const uint32_t *masks, int *labels) {
    int count = first + second;
    int size = points + count;
    int words = SETWORDSNEEDED(size);
    assert(size <= 128 && words * size <= 256);
    graph input[256], output[256];
    int lab[128], ptn[128], orbits[128];
    statsblk stats;
    DEFAULTOPTIONS_GRAPH(options);
    options.getcanon = TRUE;
    options.defaultptn = FALSE;
    EMPTYGRAPH(input, words, size);
    for (int i = 0; i < size; ++i) {
        lab[i] = i;
        ptn[i] = i != points - 1 && i != points + first - 1 && i != size - 1;
    }
    for (int j = 0; j < count; ++j) {
        uint32_t bits = masks[j];
        while (bits) {
            int p = __builtin_ctz(bits);
            ADDONEEDGE(input, p, points + j, words);
            bits &= bits - 1;
        }
    }
    densenauty(input, lab, ptn, orbits, &options, &stats, words, size, output);
    for (int i = 0; i < points; ++i)
        labels[i] = lab[i];
}
