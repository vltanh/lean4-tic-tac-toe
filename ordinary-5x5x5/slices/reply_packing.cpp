// Exclude the surviving seven-round O configuration in reply_bound.cpp.
#include "square_game.hpp"
#include <algorithm>
#include <array>
#include <iostream>
#include <set>
#include <vector>

namespace {
constexpr std::array<int,7> opening{5,12,41,52,81,120,124};
constexpr std::array<int,5> sizes{10,10,10,16,13};
constexpr Mask fullSquare = (1u << 25) - 1;
using Permutation = std::array<int,25>;

Mask permute(Mask mask, const Permutation& permutation) {
    Mask result = 0;
    for (; mask; mask &= mask-1) result |= 1u << permutation[std::countr_zero(mask)];
    return result;
}

std::vector<Permutation> symmetries(const std::set<Mask>& lines, bool middle) {
    std::vector<Permutation> result;
    std::array<int,5> ranks{0,1,2,3,4};
    do {
        bool reversible = true;
        for (int t = 0; t < 5; ++t) if (ranks[4-t] != 4-ranks[t]) reversible = false;
        if (!reversible) continue;
        for (int transpose = 0; transpose < 2; ++transpose)
            for (int rx = 0; rx < 2; ++rx) for (int ry = 0; ry < 2; ++ry) {
                Permutation permutation;
                for (int p = 0; p < 25; ++p) {
                    int x = ranks[p/5], y = ranks[p%5];
                    if (rx) x = 4-x;
                    if (ry) y = 4-y;
                    if (transpose) std::swap(x,y);
                    permutation[p] = 5*x+y;
                }
                std::set<Mask> image;
                for (Mask target : lines) image.insert(permute(target, permutation));
                if (image == lines && (!middle || permutation[12] == 12))
                    result.push_back(permutation);
            }
    } while (std::next_permutation(ranks.begin(), ranks.end()));
    return result;
}

std::vector<Mask> supports(int z) {
    std::array<Mask,12> planar{};
    for (int p = 0; p < 25; ++p) {
        Mask bit = 1u << p;
        planar[p/5] |= bit;
        planar[5+p%5] |= bit;
        if (p/5 == p%5) planar[10] |= bit;
        if (p/5+p%5 == 4) planar[11] |= bit;
    }
    Mask blocked = 0, active = 0;
    for (int o : opening) if (o%5 == z) blocked |= 1u << (o/5);
    SquareGame targets;
    for (Mask line : planar) if (!(line & blocked)) {
        targets.targets[targets.count++] = line;
        active |= line;
    }
    if (z == 2) active &= ~(1u << 12);
    auto permutations = symmetries({targets.targets.begin(), targets.targets.begin()+targets.count}, z == 2);
    std::vector<bool> seen(1u << 25);
    std::set<Mask> possible;
    for (Mask support = active; support; support = (support-1) & active) {
        if (std::popcount(support) != sizes[z] || seen[support]) continue;
        SquareGame game = targets;
        bool viable = true;
        for (int i = 0; i < game.count; ++i) {
            game.targets[i] &= support;
            if (std::popcount(game.targets[i]) <= 1) { viable = false; break; }
        }
        if (!viable) continue;
        for (const auto& permutation : permutations) seen[permute(support, permutation)] = true;
        if (game.forcedAttack() || game.attack(1) || game.attack(2) || game.attack(3)) continue;
        for (const auto& permutation : permutations) possible.insert(permute(support, permutation));
    }
    return {possible.begin(), possible.end()};
}

struct Choice {
    Mask support;
    Mask unavailableLines;
};

struct Packing {
    std::vector<std::array<int,5>> lines;
    std::array<std::vector<Choice>,5> choices;
    std::array<Mask,5> selected{};
    std::array<bool,125> blocked{}, available{};
    std::array<int,125> mate{}, seen{};
    int epoch = 0;
    std::vector<bool> avoids = std::vector<bool>(1u << 25);

    Packing() {
        for (int o : opening) blocked[o] = true;
        for (int a = 0; a < 7; ++a) for (int b = 0; b < 7; ++b) {
            std::array<int,5> line;
            bool live = true;
            for (int z = 0; z < 5; ++z) {
                auto coordinate = [z](int v) { return v < 5 ? v : v == 5 ? z : 4-z; };
                line[z] = 25*coordinate(a)+5*coordinate(b)+z;
                if (blocked[line[z]]) live = false;
            }
            if (live) lines.push_back(line);
        }
        blocked[62] = true;
        for (int z = 0; z < 5; ++z) {
            for (Mask support : supports(z)) {
                Mask unavailable = 0;
                for (unsigned i = 0; i < lines.size(); ++i) {
                    int p = lines[i][z];
                    if (blocked[p] || (support & (1u << (p/5)))) unavailable |= 1u << i;
                }
                choices[z].push_back({support, unavailable});
            }
        }
        // avoids[m] says some candidate support in the last layer avoids every cell of m.
        for (const Choice& choice : choices[3]) avoids[fullSquare ^ choice.support] = true;
        for (int p = 0; p < 25; ++p)
            for (Mask m = 0; m <= fullSquare; ++m)
                if ((m & (1u << p)) && avoids[m]) avoids[m ^ (1u << p)] = true;
    }

    bool augment(int copy) {
        for (int p : lines[copy/2]) {
            if (!available[p] || seen[p] == epoch) continue;
            seen[p] = epoch;
            if (mate[p] == -1 || augment(mate[p])) { mate[p] = copy; return true; }
        }
        return false;
    }

    bool matching() {
        mate.fill(-1);
        for (unsigned copy = 0; copy < 2*lines.size(); ++copy) {
            ++epoch;
            if (!augment(copy)) return false;
        }
        return true;
    }

    bool lastLayer(Mask alreadyMissesThree) {
        Mask mustAvoid = 0;
        for (unsigned i = 0; i < lines.size(); ++i)
            if (alreadyMissesThree & (1u << i)) mustAvoid |= 1u << (lines[i][3]/5);
        if (!avoids[mustAvoid]) return false;
        for (int p = 0; p < 125; ++p)
            available[p] = !blocked[p] && (p%5 == 3 || !(selected[p%5] & (1u << (p/5))));
        if (!matching()) return false;
        // A cell indispensable even before assigning layer three must stay available.
        for (int i = 0; i < 25; ++i) {
            int p = 5*i+3;
            available[p] = false;
            if (!matching()) mustAvoid |= 1u << i;
            available[p] = true;  // Layer three has no opening mark.
        }
        if (!avoids[mustAvoid]) return false;
        for (const Choice& choice : choices[3]) if (!(choice.support & mustAvoid)) {
            for (int i = 0; i < 25; ++i) available[5*i+3] = !(choice.support & (1u << i));
            if (matching()) return true;
        }
        return false;
    }

    bool combine(int level, Mask one, Mask two, Mask three) {
        constexpr std::array<int,4> order{2,1,0,4};
        if (level == 4) return lastLayer(three);
        int z = order[level];
        for (const Choice& choice : choices[z]) {
            Mask lost = choice.unavailableLines;
            if (three & lost) continue; // A transverse line would have at most one free point.
            selected[z] = choice.support;
            if (combine(level+1, one|lost, two|(one&lost), three|(two&lost))) return true;
        }
        return false;
    }
};
}

int main() {
    Packing test;
    std::cout << "Candidate supports per layer:";
    for (const auto& choices : test.choices) std::cout << ' ' << choices.size();
    bool fits = test.combine(0,0,0,0);
    std::cout << "\nDisjoint transverse pairs feasible: " << std::boolalpha << fits << '\n';
    return test.lines.size() != 26 || fits;
}
