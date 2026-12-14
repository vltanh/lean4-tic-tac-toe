// Tests every eight-mark planar pattern in the two obstruction classes.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <set>
#include <unordered_map>
#include <utility>
#include <vector>

using Mask = std::uint32_t;
using Pattern = std::pair<Mask, Mask>;  // Final planar X cells and required live lines.
using LineTable = std::array<Mask, 12>;
constexpr Mask firstBit(Mask bits) { return bits & -bits; }

LineTable squareLines() {
    LineTable lines{};
    for (int x = 0; x < 5; ++x) {
        for (int y = 0; y < 5; ++y) {
            Mask p = 1u << (5*x+y);
            lines[x] |= p;
            lines[5+y] |= p;
            if (x == y) lines[10] |= p;
            if (x+y == 4) lines[11] |= p;
        }
    }
    return lines;
}

struct Fork {
    Mask edges;  // A pair of supporting lines.
    Mask site;   // Their free intersection.
};

struct Patterns {
    std::set<Pattern> threatAndFork;
    std::set<Pattern> independentForks;

    void inspect(const LineTable &lines, Mask x) {
        std::vector<Fork> forks;
        for (int i = 0; i < 12; ++i) {
            if (std::popcount(lines[i] & x) != 3) continue;
            for (int j = 0; j < i; ++j) {
                Mask site = lines[i] & lines[j] & ~x;
                if (site && std::popcount(lines[j] & x) == 3)
                    forks.push_back({(1u<<i)|(1u<<j), site});
            }
        }
        for (Fork f : forks) {
            int i = std::countr_zero(f.edges);
            int j = std::countr_zero(f.edges & (f.edges-1));
            Mask supportingCells = lines[i] | lines[j];
            for (int k = 0; k < 12; ++k) {
                if (std::popcount(lines[k] & x) != 4) continue;
                Mask requiredBlock = lines[k] & ~x;
                if (!(requiredBlock & supportingCells)) threatAndFork.emplace(x, f.edges|(1u<<k));
            }
            for (Fork g : forks)
                if (f.site != g.site && !(f.edges & g.edges)) independentForks.emplace(x, f.edges|g.edges);
        }
    }
};

Patterns enumerate(const LineTable &lines) {
    Patterns result;
    // The successor of a mask in increasing order among masks of equal popcount.
    for (Mask x = (1u << 8)-1; x < (1u << 25);) {
        result.inspect(lines, x);
        Mask low = firstBit(x), next = x+low;
        x = next | (((x^next)/low) >> 2);
    }
    return result;
}

class PrefixSearch {
    const LineTable &lines;
    const std::array<int,12> &weights;
    Mask final, required;
    std::unordered_map<std::uint64_t, bool> cache;

    std::vector<Mask> choices(Mask x, Mask removed) const {
        // Only model the removal(s) necessary for the priority rule. The
        // relaxed player can leave every other incident line available.
        std::array<int,12> ranks{};
        int best = 0;
        Mask disposableTriples = 0;
        for (int i = 0; i < 12; ++i) {
            if (removed & (1u<<i)) continue;
            int n = std::popcount(lines[i] & x);
            ranks[i] = 10*n + weights[i];
            best = std::max(best, ranks[i]);
            if (n == 3 && !(required & (1u<<i))) disposableTriples |= 1u<<i;
        }
        std::vector<Mask> replies;
        if (best < 30) {
            replies.push_back(removed);
        } else {
            for (int i = 0; i < 12; ++i)
                if (ranks[i] == best && !(required & (1u<<i))) replies.push_back(removed | (1u<<i));
        }

        // The real strategy can take a fork site. In the relaxation this
        // also remains available when an extra, virtual line outranks it.
        for (Mask a = disposableTriples; a; a &= a - 1) {
            int i = std::countr_zero(a);
            for (Mask b = a & (a-1); b; b &= b - 1) {
                int j = std::countr_zero(b);
                if (lines[i] & lines[j] & ~x) replies.push_back(removed | (1u<<i) | (1u<<j));
            }
        }
        return replies;
    }

    bool possible(Mask x, Mask removed) {
        if (x == final) return true;  // No reply is required at the last prefix.
        std::uint64_t key = (std::uint64_t(removed)<<25) | x;
        if (auto it = cache.find(key); it != cache.end()) return it->second;
        for (Mask next : choices(x, removed)) {
            for (Mask options = final & ~x; options; options &= options - 1) {
                if (possible(x | firstBit(options), next)) {
                    cache.emplace(key, true);
                    return true;
                }
            }
        }
        cache.emplace(key, false);
        return false;
    }

public:
    PrefixSearch(const LineTable &l, const std::array<int,12> &w, Pattern p) :
        lines(l), weights(w), final(p.first), required(p.second) {}
    bool run() { return possible(0,0); }
};

int main() {
    LineTable lines = squareLines();
    Patterns patterns = enumerate(lines);
    std::cout << "Patterns: " << patterns.threatAndFork.size() << " threat/fork and "
              << patterns.independentForks.size() << " independent fork pairs\n";
    if (patterns.threatAndFork.size() != 3888 || patterns.independentForks.size() != 384) return 1;

    for (std::array<int,3> direction : {std::array{1,1,2}, std::array{1,2,3}, std::array{2,1,3}}) {
        std::array<int,12> weights{};
        for (int i = 0; i < 12; ++i) weights[i] = direction[i < 5 ? 0 : i < 10 ? 1 : 2];
        for (const auto *family : {&patterns.threatAndFork, &patterns.independentForks}) {
            for (Pattern p : *family) {
                if (PrefixSearch(lines, weights, p).run()) {
                    std::cerr << "Compatible pattern: X=" << p.first << ", required=" << p.second << '\n';
                    return 1;
                }
            }
        }
        std::cout << "PASS: weights " << direction[0] << ',' << direction[1] << ',' << direction[2]
                  << ", no compatible pattern of either kind\n";
    }
}
