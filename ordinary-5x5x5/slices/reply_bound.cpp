// Seven-round five-slice capacity after X opens at the center.
// Compile as C++20 alongside square_game.hpp.
#include "square_game.hpp"
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>

using Transverse = std::uint64_t;
using Blocked = std::array<unsigned, 5>;

struct Cell {
    int id;
    unsigned planar;
    Transverse transverse;
};

struct ReplyCensus {
    std::array<Mask, 12> lines{};
    std::array<std::array<int, 4096>, 2> capacities;
    std::vector<Cell> cells;
    int possibleByAxes = 0;
    int possibleBySquares = 0;
    std::array<int, 7> marks{};
    using Survivor = std::pair<std::array<int,7>, std::array<int,5>>;
    std::set<Survivor> survivors;

    ReplyCensus() {
        for (auto& entries : capacities) entries.fill(-1);
        for (int x = 0; x < 5; ++x) for (int y = 0; y < 5; ++y) {
            Mask point = 1u << (5*x+y);
            lines[x] |= point;
            lines[5+y] |= point;
            if (x == y) lines[10] |= point;
            if (x+y == 4) lines[11] |= point;
        }
    }

    static int axisBound(unsigned blocked) {
        int r = 5 - std::popcount(blocked & 31u);
        int c = 5 - std::popcount((blocked >> 5) & 31u);
        return std::max(3*std::min(r,c), 2*std::max(r,c));
    }

    int supportBound(int z, unsigned blocked) {
        int& cached = capacities[z == 2][blocked];
        if (cached >= 0) return cached;
        SquareGame targets;
        Mask active = 0;
        for (int i = 0; i < 12; ++i) if (!(blocked & (1u << i))) {
            targets.targets[targets.count++] = lines[i];
            active |= lines[i];
        }
        if (targets.count == 0) return cached = 0;
        if (z == 2) active &= ~(1u << 12);
        for (int k = std::max(2, axisBound(blocked)); k <= std::popcount(active); ++k) {
            // Enumerate the k-element subsets of 25 local cells in increasing order.
            for (Mask support = (1u << k)-1; support < (1u << 25); ) {
                if (!(support & ~active)) {
                    SquareGame game = targets;
                    bool viable = true;
                    for (int i = 0; i < game.count; ++i) {
                        game.targets[i] &= support;
                        if (std::popcount(game.targets[i]) <= 1) { viable = false; break; }
                    }
                    if (viable && !game.forcedAttack() && !game.attack(1) && !game.attack(2) && !game.attack(3))
                        return cached = k;
                }
                Mask lowest = support & -support;
                Mask carry = support + lowest;
                support = carry | (((carry ^ support) / lowest) >> 2);
            }
        }
        return cached = 26;
    }

    void check(Transverse hit, const Blocked& blocked) {
        int pairCost = 2*(49-std::popcount(hit));
        int used = pairCost;
        for (auto plane : blocked) used += axisBound(plane);
        if (used > 111) return;
        ++possibleByAxes;
        used = pairCost;
        std::array<int,5> minima;
        for (int z = 0; z < 5; ++z) {
            minima[z] = supportBound(z, blocked[z]);
            used += minima[z];
            if (used > 111) return;
        }
        ++possibleBySquares;
        auto position = marks;
        std::sort(position.begin(), position.end());
        survivors.insert({position, minima});
    }

    void visit(int start, int remaining, Transverse hit, Blocked& blocked) {
        if (remaining == 0) { check(hit, blocked); return; }
        for (int i = start; i+remaining <= static_cast<int>(cells.size()); ++i) {
            const Cell& cell = cells[i];
            // At least 75-3*7=54 local cells are needed, so at least 21
            // transverse lines must be struck to fit in 111 empty cells.
            if (std::popcount(hit) + remaining*std::popcount(cell.transverse) < 21) break;
            unsigned& plane = blocked[cell.id % 5];
            unsigned previous = plane;
            plane |= cell.planar;
            marks[remaining] = cell.id;
            visit(i+1, remaining-1, hit | cell.transverse, blocked);
            plane = previous;
        }
    }

    bool run(int first, int expected, std::set<Survivor> positions = {}) {
        survivors.clear();
        marks[0] = first;
        cells.clear();
        possibleByAxes = possibleBySquares = 0;
        Blocked blocked{};
        Transverse hit = 0;
        for (int p = 0; p < 125; ++p) if (p != 62) {
            int x = p/25, y = p/5%5, z = p%5;
            Cell cell{p, 0, 0};
            for (int i = 0; i < 12; ++i)
                if (lines[i] & (1u << (5*x+y))) cell.planar |= 1u << i;
            auto coordinate = [z](int a) { return a < 5 ? a : a == 5 ? z : 4-z; };
            for (int a = 0; a < 7; ++a) for (int b = 0; b < 7; ++b)
                if (coordinate(a) == x && coordinate(b) == y)
                    cell.transverse |= Transverse{1} << (7*a+b);
            if (p == first) { blocked[z] = cell.planar; hit = cell.transverse; }
            else cells.push_back(cell);
        }
        std::sort(cells.begin(), cells.end(), [](const Cell& a, const Cell& b) {
            return std::popcount(a.transverse) > std::popcount(b.transverse);
        });
        visit(0, 6, hit, blocked);
        std::cout << "O1 " << first << ", candidates by axes / squares: "
                  << possibleByAxes << " / " << possibleBySquares << '\n';
        return possibleByAxes == expected && survivors == positions;
    }
};

int main() {
    ReplyCensus census;
    return !(census.run(7, 29246) && census.run(11, 26080) && census.run(1, 16668) &&
        census.run(5, 137550, {{{5, 12, 41, 52, 81, 120, 124}, {10, 10, 10, 16, 13}},
                               {{5, 12, 33, 72, 93, 100, 104}, {10, 16, 10, 10, 13}}}));
}
