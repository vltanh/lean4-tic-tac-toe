#include "nauty.h"
#include <stdint.h>

void canonical_family(int points, int count, const uint64_t *masks, int *labels) {
    int size = points + count;
    int words = SETWORDSNEEDED(size);
    graph input[256], output[256];
    int lab[128], ptn[128], orbits[128];
    statsblk stats;
    DEFAULTOPTIONS_GRAPH(options);
    options.getcanon = TRUE;
    options.defaultptn = FALSE;
    EMPTYGRAPH(input, words, size);
    for (int i = 0; i < size; ++i) {
        lab[i] = i;
        ptn[i] = i != points - 1 && i != size - 1;
    }
    for (int j = 0; j < count; ++j) {
        uint64_t bits = masks[j];
        while (bits) {
            int p = __builtin_ctzll(bits);
            ADDONEEDGE(input, p, points + j, words);
            bits &= bits - 1;
        }
    }
    densenauty(input, lab, ptn, orbits, &options, &stats, words, size, output);
    for (int p = 0; p < points; ++p) labels[p] = lab[p];
}
