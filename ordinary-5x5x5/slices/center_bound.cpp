// Finite checks for the assertion that every six-round slice handoff needs O at the center.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <vector>

using Mask = std::uint32_t;
using Targets = std::array<Mask, 12>;

struct SquareGame {
    Targets targets{};
    int count = 0;

    SquareGame after(Mask x, Mask o) const {
        SquareGame child;
        for (int i = 0; i < count; ++i) {
            if ((targets[i] & o) == 0)
                child.targets[child.count++] = targets[i] & ~x;
        }
        return child;
    }

    // On a two-cell target Maker can force the reply at the opposite endpoint.
    bool forcedAttack() const {
        for (int i = 0; i < count; ++i)
            if (std::popcount(targets[i]) <= 1) return true;
        for (int i = 0; i < count; ++i) {
            Mask pair = targets[i];
            if (std::popcount(pair) != 2) continue;
            Mask a = pair & -pair;
            Mask b = pair ^ a;
            if (after(a, b).forcedAttack() || after(b, a).forcedAttack()) return true;
        }
        return false;
    }

    // Allow a few general Maker moves before finishing with forced replies.
    bool attack(int depth) const {
        if (forcedAttack()) return true;
        if (depth == 0) return false;
        Mask active = 0;
        for (int i = 0; i < count; ++i) active |= targets[i];
        for (Mask xs = active; xs; xs &= xs - 1) {
            Mask x = xs & -xs;
            bool coversAllReplies = true;
            for (Mask os = active ^ x; os; os &= os - 1) {
                Mask o = os & -os;
                if (!after(x, o).attack(depth - 1)) {
                    coversAllReplies = false;
                    break;
                }
            }
            if (coversAllReplies) return true;
        }
        return false;
    }
};

bool checkSupports(const SquareGame& square, int limit, int depth) {
    // Cells off every target have no effect. Breaker passing is dominated by
    // taking a free active cell, since deleting targets can only help Breaker.
    Mask active = 0;
    for (int i = 0; i < square.count; ++i) active |= square.targets[i];
    for (Mask support = active; ; support = (support - 1) & active) {
        if (std::popcount(support) <= limit) {
            SquareGame game = square;
            for (int i = 0; i < game.count; ++i) game.targets[i] &= support;
            bool won = game.forcedAttack();
            for (int d = 1; !won && d <= depth; ++d) won = game.attack(d);
            if (!won) return false;
        }
        if (support == 0) return true;
    }
}

struct Cell {
    std::uint64_t transverse = 0;
    Mask row = 0, column = 0;
};

struct Census {
    std::vector<Cell> cells;
    int possibleByAxes = 0;
    int possibleBySquares = 0;

    void visit(int first, int remaining, std::uint64_t hit, Mask rows, Mask columns) {
        if (remaining == 0) {
            int byAxes = 0, bySquares = 0;
            for (int z = 0; z < 5; ++z) {
                int r = 5 - std::popcount((rows >> (5*z)) & 31u);
                int c = 5 - std::popcount((columns >> (5*z)) & 31u);
                int cost = std::max(3 * std::min(r,c), 2 * std::max(r,c));
                byAxes += cost;
                if (r == 5 && c == 5) cost = std::max(cost, 16);
                if (std::min(r,c) >= 3 && std::max(r,c) >= 4) cost = std::max(cost, 10);
                bySquares += cost;
            }
            int pairs = 2 * (49 - std::popcount(hit));
            possibleByAxes += pairs + byAxes <= 113;
            possibleBySquares += pairs + bySquares <= 113;
            return;
        }
        for (int i = first; i + remaining <= static_cast<int>(cells.size()); ++i) {
            const Cell& p = cells[i];
            // Even the weakest planar bound needs 75 - 3*6 = 57 cells.
            // Thus at least 21 transverse lines must have been hit.
            if (std::popcount(hit) + remaining * std::popcount(p.transverse) < 21) break;
            visit(i + 1, remaining - 1, hit | p.transverse, rows | p.row, columns | p.column);
        }
    }
};

int main() {
    SquareGame full, rectangle;
    full.count = 12;
    for (int x = 0; x < 5; ++x) {
        for (int y = 0; y < 5; ++y) {
            Mask bit = 1u << (5*x + y);
            full.targets[x] |= bit;
            full.targets[5+y] |= bit;
            if (x == y) full.targets[10] |= bit;
            if (x + y == 4) full.targets[11] |= bit;
        }
    }
    for (int i : {0,1,2,3,5,6,7}) rectangle.targets[rectangle.count++] = full.targets[i];
    if (!checkSupports(rectangle, 9, 0) || !checkSupports(full, 15, 2)) return 1;

    Census census;
    for (int x = 0; x < 5; ++x) for (int y = 0; y < 5; ++y) for (int z = 0; z < 5; ++z) {
        if (x == 2 && y == 2 && z == 2) continue;
        Cell p;
        p.row = 1u << (5*z+x);
        p.column = 1u << (5*z+y);
        // A transverse line has z=t. Each of x,y is constant, t, or 4-t.
        auto coordinate = [z](int k) { return k < 5 ? k : k == 5 ? z : 4-z; };
        for (int a = 0; a < 7; ++a) for (int b = 0; b < 7; ++b)
            if (coordinate(a) == x && coordinate(b) == y)
                p.transverse |= std::uint64_t{1} << (7*a+b);
        census.cells.push_back(p);
    }
    std::sort(census.cells.begin(), census.cells.end(), [](const Cell& a, const Cell& b) {
        return std::popcount(a.transverse) > std::popcount(b.transverse);
    });
    census.visit(0, 6, 0, 0, 0);
    std::cout << "Six noncentral O marks, candidates under axis / strengthened bounds: "
              << census.possibleByAxes << " / " << census.possibleBySquares << '\n';
    return census.possibleByAxes != 800 || census.possibleBySquares != 0;
}
