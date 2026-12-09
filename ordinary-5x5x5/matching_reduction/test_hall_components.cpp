#include "hall_components.hpp"
#include <iostream>
#include <random>

using fivecube_hall::Mask;

// Independent exhaustive Hall oracle. No matching or alternating graph.
static bool direct_hall(const std::vector<Mask>& lines, Mask deleted) {
    const unsigned n = unsigned(lines.size());
    for (unsigned s = 1; s < (1U << n); ++s) {
        Mask neighbors = 0;
        for (unsigned i = 0; i < n; ++i)
            if (s >> i & 1U) neighbors |= lines[i];
        if (fivecube_hall::weight(neighbors & ~deleted) < 2 * std::popcount(s))
            return false;
    }
    return true;
}

int main() {
    std::uint64_t graphs = 0, checks = 0;
    auto check = [&](const std::vector<Mask>& lines, unsigned vertices) {
        const auto cert = fivecube_hall::build(lines, 4);
        ++graphs;
        for (unsigned d = 0; d < (1U << vertices); ++d) {
            if (std::popcount(d) > 4) continue;
            if (cert.accepts(d) != direct_hall(lines, d))
                throw std::runtime_error("Reduced certificate differs from direct Hall oracle");
            ++checks;
        }
    };
    check({}, 4);
    for (unsigned a = 0; a < 16; ++a) {
        check({a}, 4);
        for (unsigned b = a; b < 16; ++b) {
            check({a, b}, 4);
            for (unsigned c = b; c < 16; ++c) check({a, b, c}, 4);
        }
    }
    std::mt19937 random(20261209);
    for (unsigned t = 0; t < 1000; ++t) {
        std::vector<Mask> lines;
        unsigned n = 1 + random() % 7;
        for (unsigned i = 0; i < n; ++i) lines.push_back(random() & 1023U);
        check(lines, 10);
    }
    std::cout << "Verified " << graphs << " graphs and " << checks
              << " deletion sets against exhaustive Hall inequalities.\n";

    // Check the public budget parameter separately from the degree-four
    // census above. These fixtures include harmless cells, mandatory pairs,
    // overlapping components, and an infeasible doubled neighborhood.
    const std::vector<std::vector<Mask>> fixtures{
        {}, {3}, {7, 28}, {15, 60}, {3, 3}
    };
    std::uint64_t budget_checks = 0;
    for (int degree = 0; degree <= 4; ++degree) {
        for (const auto& lines : fixtures) {
            const auto cert = fivecube_hall::build(lines, degree);
            for (unsigned d = 0; d < 64; ++d) {
                if (std::popcount(d) > degree) continue;
                if (cert.accepts(d) != direct_hall(lines, d))
                    throw std::runtime_error("Budget fixture differs from direct Hall oracle");
                ++budget_checks;
            }
        }
        const auto empty = fivecube_hall::build({}, degree);
        bool rejected = false;
        try { empty.accepts((Mask(1) << (degree + 1)) - 1); }
        catch (const std::runtime_error&) { rejected = true; }
        if (!rejected) throw std::runtime_error("Deletion-budget overflow was not rejected");
    }

    // Twenty-three equal neighborhoods on 47 cells have a full 46-slot
    // matching, no mandatory cells, and one connected 23-line component.
    // The resource bound must request fallback, not accept partial cuts.
    const std::vector<Mask> large(23, (Mask(1) << 47) - 1);
    const auto fallback = fivecube_hall::build(large, 4);
    if (!fallback.feasible || fallback.supported || fallback.mandatory ||
        !fallback.cuts.empty() || fallback.max_component != 23)
        throw std::runtime_error("Oversized component did not request exact fallback");
    bool rejected = false;
    try { fallback.accepts(0); }
    catch (const std::runtime_error&) { rejected = true; }
    if (!rejected) throw std::runtime_error("Incomplete Hall expansion was accepted");
    std::cout << "Verified " << budget_checks
              << " extra deletion-budget fixtures, five budget-overflow rejections,"
              << " and the 23-line component fallback.\n";
}
