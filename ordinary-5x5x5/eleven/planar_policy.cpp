// Verifies the constrained planar defense used in the eleven-move proof.
// Usage: planar_policy 0 (coordinate plane) or planar_policy 1 (diagonal plane).
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <set>
#include <string_view>
#include <unordered_map>
#include <vector>

using Mask = std::uint32_t;
using Seed = std::pair<Mask, Mask>;  // X cells and the largest possible family of live lines.
constexpr Mask board = (1u << 25) - 1;
constexpr Mask allLines = (1u << 12) - 1;
constexpr Mask firstBit(Mask bits) { return bits & -bits; }

struct Square {
    std::array<Mask, 12> lines{};
    std::array<int, 12> weights{};
    std::array<Mask, 25> incident{};           // Lines through a point.
    std::array<Mask, 1u << 12> lineUnion{};   // Board cells on a family of lines.
    bool allowTranspose;

    explicit Square(bool diagonalPlane) : allowTranspose(!diagonalPlane) {
        for (int x = 0; x < 5; ++x) {
            for (int y = 0; y < 5; ++y) {
                Mask cell = 1u << (5*x + y);
                lines[x] |= cell;
                lines[5+y] |= cell;
                if (x == y) lines[10] |= cell;
                if (x + y == 4) lines[11] |= cell;
            }
        }
        for (int i = 0; i < 12; ++i) {
            weights[i] = i < 5 ? 1 : i < 10 ? (diagonalPlane ? 2 : 1)
                                             : (diagonalPlane ? 3 : 2);
            for (Mask cells = lines[i]; cells; cells &= cells - 1)
                incident[std::countr_zero(cells)] |= 1u << i;
        }
        for (Mask family = 1; family <= allLines; ++family)
            lineUnion[family] = lineUnion[family & (family-1)] | lines[std::countr_zero(family)];
    }

    bool clean(Mask x, Mask live) const {
        Mask previousTips = 0;
        for (; live; live &= live - 1) {
            Mask free = lines[std::countr_zero(live)] & ~x;
            int count = std::popcount(free);
            if (count <= 1) return false;  // X already wins or can win immediately.
            if (count == 2) {
                if (previousTips & free) return false;  // Two triples have a free intersection.
                previousTips |= free;
            }
        }
        return true;
    }

    Mask allowedReplies(Mask x, Mask live) const {
        Mask bestCells = 0, tripleTips = 0, forkSites = 0;
        int best = 0;
        for (Mask family = live; family; family &= family - 1) {
            int i = std::countr_zero(family);
            Mask free = lines[i] & ~x;
            int count = std::popcount(free);
            if (!count) return 0;
            int rank = 10*(5-count) + weights[i];
            if (rank > best) {
                best = rank;
                bestCells = free;
            } else if (rank == best) {
                bestCells |= free;
            }
            if (count == 2) {
                forkSites |= tripleTips & free;
                tripleTips |= free;
            }
        }
        if (best >= 40) return bestCells;
        if (best >= 30) return bestCells | forkSites;
        return lineUnion[live] & ~x;
    }
};

class PlanarDefense {
    const Square &square;
    std::unordered_map<std::uint64_t, bool> cache;

    bool check(Mask x, Mask live, int future) {
        // All cells on a live line are either free or owned by X. Replies that
        // leave the same family of live lines therefore give identical games.
        std::vector<std::pair<int, Mask>> successors;
        for (Mask cells = square.allowedReplies(x, live); cells; cells &= cells - 1) {
            int q = std::countr_zero(cells);
            Mask next = live & ~square.incident[q];
            if (square.clean(x, next)) successors.emplace_back(std::popcount(next), next);
        }
        std::sort(successors.begin(), successors.end());
        successors.erase(std::unique(successors.begin(), successors.end()), successors.end());
        for (auto [lineCount, next] : successors) {
            if (!future || !lineCount) return true;
            // An X move outside the surviving lines adds no relevant X cell.
            if (!defend(x, next, future-1)) continue;
            bool good = true;
            for (Mask cells = square.lineUnion[next] & ~x; cells; cells &= cells - 1) {
                if (!defend(x | firstBit(cells), next, future-1)) {
                    good = false;
                    break;
                }
            }
            if (good) return true;
        }
        return false;
    }

public:
    explicit PlanarDefense(const Square &s) : square(s) {}

    // It is O's turn. 'future' counts remaining X moves through X9.
    bool defend(Mask x, Mask live, int future) {
        if (!live) return true;
        x &= square.lineUnion[live];  // Discard X marks that cannot matter again.
        std::uint64_t key = (std::uint64_t(future) << 40) | (std::uint64_t(live) << 25) | x;
        if (auto found = cache.find(key); found != cache.end()) return found->second;
        bool answer = check(x, live, future);
        cache.emplace(key, answer);
        return answer;
    }
    std::size_t positionsChecked() const { return cache.size(); }
};

Mask carrier(int a, int b) {
    Mask result = 0;
    for (int p = 0; p < 25; ++p) {
        if ((p/5-a/5)*(b%5-a%5) == (p%5-a%5)*(b/5-a/5)) result |= 1u << p;
    }
    return result;
}

Mask transform(Mask cells, bool transpose, bool flipX, bool flipY) {
    Mask image = 0;
    for (; cells; cells &= cells - 1) {
        int p = std::countr_zero(cells), x = p/5, y = p%5;
        if (transpose) std::swap(x,y);
        if (flipX) x = 4-x;
        if (flipY) y = 4-y;
        image |= 1u << (5*x+y);
    }
    return image;
}

Seed representative(const Square &s, Mask x, Mask live) {
    Seed best{x,live};
    for (int swap = 0; swap <= int(s.allowTranspose); ++swap)
        for (int flipX = 0; flipX <= 1; ++flipX)
            for (int flipY = 0; flipY <= 1; ++flipY) {
                Mask imageLines = 0;
                for (Mask family = live; family; family &= family - 1) {
                    int i = std::countr_zero(family);
                    Mask image = transform(s.lines[i], swap, flipX, flipY);
                    auto it = std::find(s.lines.begin(), s.lines.end(), image);
                    imageLines |= 1u << (it-s.lines.begin());
                }
                best = std::min(best, Seed{transform(x, swap, flipX, flipY), imageLines});
            }
    return best;
}

std::set<Seed> openingSeeds(const Square &s) {
    std::set<Mask> carriers;
    for (int a = 0; a < 25; ++a)
        for (int b = 0; b < a; ++b) carriers.insert(carrier(a,b));

    std::set<Seed> seeds;
    for (Mask line : carriers) {
        for (Mask x = line; x; x = (x-1) & line) {
            int count = std::popcount(x);
            if (count < 2 || count > 3) continue;
            if (count == 3 && std::popcount(line) < 4) continue;
            std::vector<Mask> initialO;
            Mask other = line & ~x;
            if (!other || count == 3) {
                initialO.push_back(other);
            } else {
                // With just two carrier marks, O chose one more carrier cell.
                for (Mask q = other; q; q &= q - 1) initialO.push_back(firstBit(q));
            }
            for (Mask o : initialO) {
                Mask live = allLines;
                for (int i = 0; i < 12; ++i)
                    if ((s.lines[i] & o) || s.lines[i] == line) live &= ~(1u << i);
                for (Mask p = board & ~line; p; p &= p - 1)
                    seeds.insert(representative(s, x | firstBit(p), live));
            }
        }
    }
    return seeds;
}

int main(int argc, char **argv) {
    if (argc != 2 || (std::string_view(argv[1]) != "0" && std::string_view(argv[1]) != "1")) {
        std::cerr << "Usage: planar_policy 0|1\n";
        return 2;
    }
    bool diagonalPlane = argv[1][0] == '1';
    Square square(diagonalPlane);
    auto seeds = openingSeeds(square);
    PlanarDefense strategy(square);
    std::uint64_t checked = 0;
    for (auto [x, upper] : seeds) {
        for (Mask live = upper; ; live = (live-1) & upper) {
            ++checked;
            if (!strategy.defend(x, live, 9-std::popcount(x))) {
                std::cerr << "Failed seed: X=" << x << ", live=" << live << '\n';
                return 1;
            }
            if (!live) break;
        }
    }
    std::cout << "PASS: seeds " << seeds.size() << ", subfamilies " << checked
              << ", memoized positions " << strategy.positionsChecked() << '\n';
}
