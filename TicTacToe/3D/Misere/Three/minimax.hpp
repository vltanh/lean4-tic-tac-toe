#pragma once

#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <vector>

namespace cubic_misere {

using Mask = std::uint32_t;
using Key = std::uint64_t;
constexpr Mask all_cells = (1u << 27) - 1;
constexpr unsigned cache_bits = 24;
inline Key cache[1u << cache_bits];
// added[cell][plane][subset] lists cells that would complete a line with
// the new cell and one previous mark in subset of the indicated plane.
inline Mask added[27][3][512];
inline std::vector<Mask> lines;

inline void build_lines() {
    std::array<std::array<Mask, 27>, 27> third{};
    for (int a = 0; a < 27; ++a) {
        for (int c = a + 1; c < 27; ++c) {
            int middle = 0;
            bool integral = true;
            for (int stride : {1, 3, 9}) {
                int sum = a / stride % 3 + c / stride % 3;
                if (sum % 2)
                    integral = false;
                middle += (sum / 2) * stride;
            }
            if (!integral)
                continue;
            lines.push_back((1u << a) | (1u << middle) | (1u << c));
            std::array<int, 3> line{a, middle, c};
            for (int i : line)
                for (int j : line)
                    for (int k : line)
                        if (i != j && i != k && j != k)
                            third[i][j] |= 1u << k;
        }
    }
    assert(lines.size() == 49);
    for (int i = 0; i < 27; ++i)
        for (int plane = 0; plane < 3; ++plane)
            for (unsigned s = 1; s < 512; ++s)
                added[i][plane][s] =
                    added[i][plane][s & (s - 1)] | third[i][9 * plane + std::countr_zero(s)];
}

inline Mask new_threats(int i, Mask mine) {
    return added[i][0][mine & 511] | added[i][1][(mine >> 9) & 511] | added[i][2][mine >> 18];
}

struct Move {
    int priority;
    Mask bit;
    Mask forbidden;
};

// Values from the mover's perspective: +1 win, 0 draw, -1 loss.
// Forbidden masks are determined by the stone masks, so they need no cache key.
inline int value(Mask mine, Mask theirs, Mask forbidden_mine, Mask forbidden_theirs) {
    Mask empty = all_cells & ~(mine | theirs);
    if (!empty)
        return 0;
    Mask safe = empty & ~forbidden_mine;
    if (!safe)
        return -1;
    Mask their_safe = empty & ~forbidden_theirs;
    if (!their_safe && std::popcount(empty) > 1)
        return 1;

    Key key = (Key(mine) << 27) | theirs;
    auto &entry = cache[(key * 11400714819323198485ull) >> (64 - cache_bits)];
    if (entry && (entry >> 2) == key)
        return int(entry & 3) - 2;

    Move order[27];
    int moves = 0;
    for (Mask left = safe; left; left &= left - 1) {
        Mask bit = left & -left;
        if (bit == their_safe && std::popcount(empty) > 1)
            return 1;
        int i = std::countr_zero(bit);
        Mask forbidden = forbidden_mine | new_threats(i, mine);
        int priority = 4 * std::popcount(safe & ~forbidden) + bool(their_safe & bit);
        order[moves++] = {priority, bit, forbidden};
    }
    std::sort(order, order + moves,
              [](const Move &a, const Move &b) { return a.priority > b.priority; });
    int best = -1;
    for (int i = 0; i < moves; ++i) {
        const Move &m = order[i];
        best = std::max(best, -value(theirs, mine | m.bit, forbidden_theirs, m.forbidden));
        if (best == 1)
            break;
    }
    entry = (key << 2) | Key(best + 2);
    return best;
}

} // namespace cubic_misere
