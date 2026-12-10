// Reproduce with: c++ -O3 -std=c++20 check.cpp -o check && ./check
// Optional argument 0, 1, 4, or 13 checks one opening (corner, edge, face, center).
// Cell numbers 0 through 26 run in order x + 3*y + 9*z.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <string_view>
#include <iostream>
#include <vector>
using Mask = std::uint32_t;
using Key = std::uint64_t;
constexpr Mask all_cells = (1u << 27) - 1;
constexpr unsigned cache_bits = 24;
static Key cache[1u << cache_bits];
// added[cell][plane][subset] lists cells that would complete a line with
// the new cell and one previous mark in subset of the indicated plane.
static Mask added[27][3][512];
static std::vector<Mask> lines;

void build_lines() {
    std::array<std::array<Mask, 27>, 27> third{};
    for (int a = 0; a < 27; ++a) {
        for (int c = a + 1; c < 27; ++c) {
            int middle = 0;
            bool integral = true;
            for (int stride : {1, 3, 9}) {
                int sum = a / stride % 3 + c / stride % 3;
                if (sum % 2) integral = false;
                middle += (sum / 2) * stride;
            }
            if (!integral) continue;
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
                added[i][plane][s] = added[i][plane][s & (s - 1)]
                                      | third[i][9 * plane + std::countr_zero(s)];
}

Mask new_threats(int i, Mask mine) {
    return added[i][0][mine & 511] | added[i][1][(mine >> 9) & 511]
           | added[i][2][mine >> 18];
}

struct Move {
    int priority;
    Mask bit;
    Mask forbidden;
};

// Values from the mover's perspective: +1 win, 0 draw, -1 loss.
// Forbidden masks are determined by the stone masks, so they need no cache key.
int value(Mask mine, Mask theirs, Mask forbidden_mine, Mask forbidden_theirs) {
    Mask empty = all_cells & ~(mine | theirs);
    if (!empty) return 0;
    Mask safe = empty & ~forbidden_mine;
    if (!safe) return -1;
    Mask their_safe = empty & ~forbidden_theirs;
    if (!their_safe && std::popcount(empty) > 1) return 1;

    Key key = (Key(mine) << 27) | theirs;
    auto &entry = cache[(key * 11400714819323198485ull) >> (64 - cache_bits)];
    if (entry && (entry >> 2) == key) return int(entry & 3) - 2;

    Move order[27];
    int moves = 0;
    for (Mask left = safe; left; left &= left - 1) {
        Mask bit = left & -left;
        if (bit == their_safe && std::popcount(empty) > 1) return 1;
        int i = std::countr_zero(bit);
        Mask forbidden = forbidden_mine | new_threats(i, mine);
        int priority = 4 * std::popcount(safe & ~forbidden) + bool(their_safe & bit);
        order[moves++] = {priority, bit, forbidden};
    }
    std::sort(order, order + moves, [](const Move &a, const Move &b) {
        return a.priority > b.priority;
    });
    int best = -1;
    for (int i = 0; i < moves; ++i) {
        const Move &m = order[i];
        best = std::max(best, -value(theirs, mine | m.bit, forbidden_theirs, m.forbidden));
        if (best == 1) break;
    }
    entry = (key << 2) | Key(best + 2);
    return best;
}

// With the center claimed, answer every move by reflecting it through the
// center. Any first-player line off the center would mirror a line already
// made by the second player. Any line through the center is split. Check
// that every possible complete assignment of pairs gives the second player
// a losing line, so a draw under this strategy is also impossible.
bool center_wins_by_reflection() {
    for (unsigned choices = 0; choices < (1u << 13); ++choices) {
        Mask second = 0;
        for (int i = 0; i < 13; ++i) {
            int cell = (choices & (1u << i)) ? i : 26 - i;
            second |= 1u << cell;
        }
        if (std::none_of(lines.begin(), lines.end(), [second](Mask line) {
            return (line & second) == line;
        })) return false;
    }
    return true;
}

int main(int argc, char **argv) {
    std::string_view selected = argc > 1 ? argv[1] : "all";
    if (argc > 2 || (selected != "all" && selected != "0" && selected != "1"
                     && selected != "4" && selected != "13")) {
        std::cerr << "Usage: check [0|1|4|13|all]\n";
        return 2;
    }
    build_lines();
    if (selected == "all" || selected == "13") {
        if (!center_wins_by_reflection()) return 1;
        std::cout << "Opening cell 13, value for first player: 1 (reflection)" << std::endl;
    }
    // The cube's rotations and reflections identify all corners (0),
    // all edge centers (1), and all face centers (4), respectively.
    // To refute an opening, one winning second-player reply suffices.
    // Verify all continuations after the indicated reply with the first
    // player to move. The recursive search itself assumes no winning moves.
    const std::array<std::array<int, 2>, 3> tests{{{0, 14}, {1, 3}, {4, 14}}};
    for (auto [i, reply] : tests) {
        if (selected != "all" && (selected.size() != 1 || selected[0] - '0' != i)) continue;
        int result = value(1u << i, 1u << reply, 0, 0);
        std::cout << "Opening " << i << ", reply " << reply
                  << ", value for first player: " << result << std::endl;
        if (result != -1) return 1;
    }
}
