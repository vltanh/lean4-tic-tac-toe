// Exact component Hall certificates with deletion budget at most five.
// Exact Hall conditions for deleting at most k cells from a double matching.
// A separate local-game check must validate the five reserved planar boards.
#ifndef FIVECUBE_HALL_COMPONENTS_HPP
#define FIVECUBE_HALL_COMPONENTS_HPP
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <stdexcept>
#include <utility>
#include <vector>

namespace fivecube_hall {
using Mask = unsigned __int128;
inline int weight(Mask x) {
    return std::popcount(std::uint64_t(x)) + std::popcount(std::uint64_t(x >> 64));
}
inline int first(Mask x) {
    const auto lo = std::uint64_t(x);
    return lo ? std::countr_zero(lo) : 64 + std::countr_zero(std::uint64_t(x >> 64));
}
inline Mask bit(int p) { return Mask(1) << p; }
inline void require(bool b, const char* message) {
    if (!b) throw std::runtime_error(message);
}

struct Cut {
    Mask cells = 0;
    int allowance = 0;
};

struct Certificate {
    bool feasible = false;
    bool supported = true;
    int degree = 0;
    Mask mandatory = 0;
    std::vector<Cut> cuts;
    std::uint64_t hall_subsets = 0;
    unsigned max_component = 0;
    unsigned active_lines = 0;

    bool accepts(Mask deleted) const {
        require(supported, "Hall component expansion unavailable; use fresh matching");
        require(weight(deleted) <= degree, "Hall certificate deletion budget exceeded");
        if (!feasible || (deleted & mandatory)) return false;
        for (const Cut& cut : cuts)
            if (weight(deleted & cut.cells) > cut.allowance) return false;
        return true;
    }
};

// The input contains one cell mask per transverse line; both slots of a line
// have this same neighborhood. All cells outside the union are harmless.
inline Certificate build(const std::vector<Mask>& choices, int degree) {
    require(degree >= 0 && degree <= 5, "Unsupported Hall deletion degree");
    require(choices.size() <= 109, "Too many transverse lines");
    Certificate result;
    result.degree = degree;
    const int n = int(choices.size());
    std::array<int, 125> owner;
    owner.fill(-1);
    std::vector<int> matched(2 * n, -1);
    Mask universe = 0;
    for (Mask c : choices) {
        require((c >> 125) == 0, "Cell outside five-cube board");
        universe |= c;
    }
    auto augment = [&](auto&& self, int slot, Mask& seen) -> bool {
        Mask available = choices[slot / 2];
        while (available) {
            const int p = first(available);
            available &= ~bit(p);
            if (seen & bit(p)) continue;
            seen |= bit(p);
            const int old = owner[p];
            if (old < 0 || self(self, old, seen)) {
                owner[p] = slot;
                matched[slot] = p;
                return true;
            }
        }
        return false;
    };
    for (int slot = 0; slot < 2 * n; ++slot) {
        Mask seen = 0;
        if (!augment(augment, slot, seen)) return result;
    }
    Mask occupied = 0;
    for (int slot = 0; slot < 2 * n; ++slot) {
        require(matched[slot] >= 0 && (choices[slot / 2] & bit(matched[slot])),
                "Invalid constructed matching");
        require(!(occupied & bit(matched[slot])), "Constructed matching overlaps");
        occupied |= bit(matched[slot]);
    }

    // Reverse alternating reachability. Its complement is the union of all
    // mandatory Hall-tight blocks, and every such block uses whole lines.
    Mask safe = universe & ~occupied;
    bool changed = true;
    while (changed) {
        const Mask before = safe;
        for (int line = 0; line < n; ++line)
            if (choices[line] & safe)
                safe |= bit(matched[2 * line]) | bit(matched[2 * line + 1]);
        changed = before != safe;
    }
    result.mandatory = occupied & ~safe;
    std::vector<Mask> active;
    for (int line = 0; line < n; ++line) {
        const Mask pair = bit(matched[2 * line]) | bit(matched[2 * line + 1]);
        if (pair & result.mandatory) {
            require((pair & result.mandatory) == pair &&
                    !(choices[line] & ~result.mandatory),
                    "Mandatory-cell closure failed");
        } else {
            active.push_back(choices[line] & ~result.mandatory);
        }
    }
    result.active_lines = unsigned(active.size());

    // Different incidence components have disjoint neighborhoods. Hall's
    // inequalities split additively, so each component is checked separately.
    while (!active.empty()) {
        std::vector<Mask> component{active.back()};
        Mask cells = active.back();
        active.pop_back();
        for (;;) {
            auto it = std::find_if(active.begin(), active.end(),
                                   [&](Mask c) { return bool(c & cells); });
            if (it == active.end()) break;
            cells |= *it;
            component.push_back(*it);
            active.erase(it);
        }
        const unsigned m = unsigned(component.size());
        result.max_component = std::max(result.max_component, m);
        // A caller must use its ordinary fresh matching for this template if
        // expansion is unavailable. No partial list of cuts is accepted.
        // Larger components use the independent fresh-matching fallback.
        if (m > 22) {
            result.feasible = true;
            result.supported = false;
            result.cuts.clear();
            return result;
        }
        const std::uint64_t total = std::uint64_t(1) << m;
        result.hall_subsets += total - 1;
        std::vector<Mask> unions(total);
        std::vector<Cut> candidates;
        for (std::uint64_t s = 1; s < total; ++s) {
            const std::uint64_t previous = s & (s - 1);
            unions[s] = unions[previous] | component[std::countr_zero(s)];
            const int slack = weight(unions[s]) - 2 * std::popcount(s);
            require(slack >= 1, "Nonmandatory component contains a tight Hall block");
            if (slack < degree) candidates.push_back({unions[s], slack});
        }
        // A larger neighborhood with no larger allowance implies the smaller
        // cut. Retain only non-dominated conditions; ties use integer order.
        std::sort(candidates.begin(), candidates.end(), [](const Cut& a, const Cut& b) {
            if (a.allowance != b.allowance) return a.allowance < b.allowance;
            const int wa = weight(a.cells), wb = weight(b.cells);
            if (wa != wb) return wa > wb;
            return a.cells < b.cells;
        });
        std::vector<Cut> kept;
        for (const Cut& c : candidates) {
            bool dominated = false;
            for (const Cut& k : kept)
                if (k.allowance <= c.allowance && !(c.cells & ~k.cells)) {
                    dominated = true;
                    break;
                }
            if (!dominated) kept.push_back(c);
        }
        result.cuts.insert(result.cuts.end(), kept.begin(), kept.end());
    }
    result.feasible = true;
    return result;
}
}  // namespace fivecube_hall
#endif
