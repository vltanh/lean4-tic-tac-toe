// Six-round five-slice lower bounds, given the necessary O mark at the center.
#include "square_game.hpp"

#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <utility>
#include <vector>

using Planes = std::array<unsigned, 5>;
using Perm = std::array<int, 5>;
using Crossing = std::uint64_t;

struct Cell {
    int layer;
    unsigned planar;
    Crossing across;
    bool centralPlane;
};

// Bits 0–4 are rows, 5–9 columns, 10–11 the two diagonals. Each entry
// specifies blocked lines and a lower bound for the required free cells.
constexpr std::pair<unsigned,int> bounds[] = {
    {0,16}, {34,13}, {36,13}, {42,12}, {99,11}, {101,11}, {105,11}, {170,11},
    {337,12}, {1057,13}, {1059,12}, {1123,10}, {1129,10}, {1131,9},
    {1144,10}, {1145,9}, {1261,8}, {1276,8}, {3105,12}, {3107,11},
    {3111,10}, {3171,9}, {3175,8}, {3303,7}
};

int diagonalImage(const Perm& rows, const Perm& columns, bool reverse) {
    bool main = true, other = true;
    for (int i = 0; i < 5; ++i) {
        int j = columns[reverse ? 4-i : i];
        main &= rows[i] == j;
        other &= rows[i] + j == 4;
    }
    return main ? 10 : other ? 11 : -1;
}

void propagate(unsigned live, int lower, std::array<int,4096>& capacity) {
    Perm rows{0,1,2,3,4};
    do {
        Perm columns{0,1,2,3,4};
        do {
            unsigned mapped = 0;
            for (int i = 0; i < 5; ++i) {
                if ((live >> i) & 1u) mapped |= 1u << rows[i];
                if ((live >> (5+i)) & 1u) mapped |= 1u << (5+columns[i]);
            }
            bool valid = true;
            for (int d = 0; d < 2; ++d) if ((live >> (10+d)) & 1u) {
                int image = diagonalImage(rows, columns, d == 1);
                if (image < 0) { valid = false; break; }
                mapped |= 1u << image;
            }
            if (!valid) continue;
            unsigned transposed = ((mapped & 31u) << 5) | ((mapped >> 5) & 31u) |
                                  (mapped & (3u << 10));
            for (unsigned image : {mapped, transposed})
                capacity[4095u ^ image] = std::max(capacity[4095u ^ image], lower);
        } while (std::next_permutation(columns.begin(), columns.end()));
    } while (std::next_permutation(rows.begin(), rows.end()));
}

std::array<int,4096> planarBounds(const Targets& lines) {
    std::array<int,4096> capacity{};
    for (auto [blocked, lower] : bounds) {
        SquareGame game;
        for (int i = 0; i < 12; ++i)
            if (!(blocked & (1u << i))) game.targets[game.count++] = lines[i];
        if (!checkSupports(game, lower - 1, 2))
            throw std::runtime_error("invalid planar capacity bound");
        propagate(4095u ^ blocked, lower, capacity);
    }
    return capacity;
}

int axisBound(unsigned blocked) {
    int rows = 5 - std::popcount(blocked & 31u);
    int cols = 5 - std::popcount((blocked >> 5) & 31u);
    int small = std::min(rows, cols), large = std::max(rows, cols);
    int needed = std::max(3*small, 2*large);
    if (small == 5) needed = std::max(needed, 16);
    if (small >= 3 && large >= 4) needed = std::max(needed, 10);
    return needed;
}

struct Census {
    const std::array<int,4096>& capacity;
    std::vector<Cell> points;
    int coarse = 0, refined = 0, withCentralPlane = 0;

    void visit(int start, int left, Crossing hit, Planes& blocked, bool centralPlane) {
        if (left == 0) {
            int pairs = 2*(49 - std::popcount(hit));
            int local = 0;
            for (auto plane : blocked) local += axisBound(plane);
            if (pairs + local > 113) return;
            ++coarse;
            local = 0;
            for (auto plane : blocked) {
                if (capacity[plane] == 0) throw std::runtime_error("missing planar pattern");
                local += capacity[plane];
            }
            if (pairs + local <= 113) {
                ++refined;
                if (centralPlane) ++withCentralPlane;
            }
            return;
        }
        for (int i = start; i+left <= static_cast<int>(points.size()); ++i) {
            const Cell& p = points[i];
            // The universal 57-cell planar bound leaves 56 pair cells, so
            // at least 21 of 49 crossing lines must already contain O.
            if (std::popcount(hit) + left*std::popcount(p.across) < 21) break;
            unsigned saved = blocked[p.layer];
            blocked[p.layer] |= p.planar;
            visit(i+1, left-1, hit | p.across, blocked, centralPlane || p.centralPlane);
            blocked[p.layer] = saved;
        }
    }
};

int main() {
    Targets lines{};
    for (int x = 0; x < 5; ++x) for (int y = 0; y < 5; ++y) {
        Mask p = 1u << (5*x+y);
        lines[x] |= p;
        lines[5+y] |= p;
        if (x == y) lines[10] |= p;
        if (x+y == 4) lines[11] |= p;
    }
    auto capacity = planarBounds(lines);
    Census census{capacity, {}};
    Planes blocked{};
    Crossing hit = 0;
    for (int x = 0; x < 5; ++x) for (int y = 0; y < 5; ++y) for (int z = 0; z < 5; ++z) {
        unsigned planar = 0;
        for (int i = 0; i < 12; ++i)
            if (lines[i] & (1u << (5*x+y))) planar |= 1u << i;
        Crossing across = 0;
        auto coord = [z](int i) { return i < 5 ? i : i == 5 ? z : 4-z; };
        for (int a = 0; a < 7; ++a) for (int b = 0; b < 7; ++b)
            if (coord(a) == x && coord(b) == y) across |= Crossing{1} << (7*a+b);
        if (x == 2 && y == 2 && z == 2) {
            blocked[z] = planar;
            hit = across;
        } else {
            census.points.push_back({z, planar, across, x == 2 || y == 2 || z == 2});
        }
    }
    std::sort(census.points.begin(), census.points.end(), [](const Cell& a, const Cell& b) {
        return std::popcount(a.across) > std::popcount(b.across);
    });
    census.visit(0, 5, hit, blocked, false);
    std::cout << "O sets after coarse / full planar bounds: " << census.coarse << " / "
              << census.refined << "\nSurvivors with another mark on a central coordinate plane: "
              << census.withCentralPlane << '\n';
    return census.coarse != 182944 || census.refined != 768 || census.withCentralPlane != 0;
}
