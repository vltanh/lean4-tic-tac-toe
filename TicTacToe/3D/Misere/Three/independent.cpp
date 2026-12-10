// Recomputes losing moves from the current marks and independently enumerates
// the 49 lines by direction. Build with c++ -O3 -std=c++20 independent.cpp.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <vector>

using Mask = std::uint32_t;
using Key = std::uint64_t;
constexpr Mask full = (1u << 27) - 1;
constexpr int cache_bits = 24;
constexpr int layer_states = 1 << 9;
std::array<Key, 1u << cache_bits> cache{};
std::vector<Mask> lines;
Mask third_cell[27][27]{};
Mask within[3][layer_states]{};
Mask across[3][layer_states][layer_states]{};

int number(int x, int y, int z) { return x + 3*y + 9*z; }

void enumerate_lines() {
    for (int a = 0; a < 27; ++a) {
        for (int dx = -1; dx <= 1; ++dx)
        for (int dy = -1; dy <= 1; ++dy)
        for (int dz = -1; dz <= 1; ++dz) {
            int step = number(dx, dy, dz);
            if (step <= 0) continue; // Each pair of directions is used once.
            int x = a % 3 + 2*dx, y = a / 3 % 3 + 2*dy, z = a / 9 + 2*dz;
            if (x < 0 || x >= 3 || y < 0 || y >= 3 || z < 0 || z >= 3) continue;
            std::array<int, 3> pts{a, a + step, a + 2*step};
            Mask line = (1u << pts[0]) | (1u << pts[1]) | (1u << pts[2]);
            lines.push_back(line);
            for (int p : pts)
                for (int q : pts)
                    if (p != q) third_cell[p][q] |= line ^ (1u << p) ^ (1u << q);
        }
    }
}

// Return true if some full two-colouring avoids every monochromatic line.
// Reject a partial colouring as soon as it already contains a line.
bool has_drawn_colouring(int p, Mask x, Mask o) {
    for (Mask line : lines)
        if ((x & line) == line || (o & line) == line) return false;
    if (p == 27) return true;
    Mask bit = 1u << p;
    return has_drawn_colouring(p + 1, x | bit, o) || has_drawn_colouring(p + 1, x, o | bit);
}

// Every pair of marks lies in one 9-cell layer or across two layers.
void build_tables() {
    for (int g = 0; g < 3; ++g) {
        int h = (g + 1) % 3;
        for (Mask s = 1; s < layer_states; ++s) {
            Mask rest = s & (s - 1);
            int p = 9*g + std::countr_zero(s);
            within[g][s] = within[g][rest];
            for (Mask r = rest; r; r &= r - 1)
                within[g][s] |= third_cell[p][9*g + std::countr_zero(r)];
            for (Mask t = 1; t < layer_states; ++t) {
                across[g][s][t] = across[g][rest][t];
                for (Mask r = t; r; r &= r - 1)
                    across[g][s][t] |= third_cell[p][9*h + std::countr_zero(r)];
            }
        }
    }
}

Mask losing_cells(Mask marks) {
    Mask a = marks & 511, b = (marks >> 9) & 511, c = marks >> 18;
    return within[0][a] | within[1][b] | within[2][c]
         | across[0][a][b] | across[1][b][c] | across[2][c][a];
}

struct Move { int score; Mask bit; };

// The caller has checked that no full board can be a draw.
bool mover_wins(Mask mine, Mask theirs) {
    Key key = (Key(mine) << 27) | theirs;
    Key &entry = cache[(key * 11995408973635179863ull) >> (64 - cache_bits)];
    if (entry && (entry >> 1) == key) return entry & 1;

    Mask empty = full & ~(mine | theirs);
    Mask safe = empty & ~losing_cells(mine);
    if (!safe) return false;
    Mask other_safe = empty & ~losing_cells(theirs);
    if (!other_safe) return true;

    std::array<Move,27> moves;
    int count = 0;
    for (Mask rest = safe; rest; rest &= rest - 1) {
        Mask bit = rest & -rest;
        if (other_safe == bit) return true;
        int score = 32*std::popcount(safe & ~losing_cells(mine | bit)) + 24*bool(other_safe & bit);
        moves[count++] = {score, bit};
    }
    std::sort(moves.begin(), moves.begin() + count, [](Move a, Move b) {return a.score > b.score;});
    for (int i = 0; i < count; ++i) {
        if (!mover_wins(theirs, mine | moves[i].bit)) {
            entry = (key << 1) | 1;
            return true;
        }
    }
    entry = key << 1;
    return false;
}

int main() {
    enumerate_lines();
    if (lines.size() != 49 || has_drawn_colouring(0, 0, 0)) return 1;
    std::cout << "Verified 49 lines and no drawn colouring.\n";
    build_tables();
    for (auto [opening, reply] : std::array<std::array<int,2>,3>{{{0,14},{1,3},{4,14}}}) {
        if (mover_wins(1u << opening, 1u << reply)) return 1;
        std::cout << "Verified second-player win after " << opening << ", " << reply << std::endl;
    }
}
