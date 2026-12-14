// Input is the validated board data and symmetry representatives from two_rounds.py.
#include <array>
#include <bitset>
#include <iostream>
#include <vector>

namespace {
using Marks = std::bitset<125>;
constexpr int baseO = -2, baseX = -3;
bool local(int code) { return code <= -10; }

struct Line {
    std::array<int,5> cells;
    Marks mask;
};

struct Root {
    std::array<int,125> code;
    Marks x, o;
};

struct Partial {
    const Root* root;
    Marks x, o;
    int firstLayer, secondLayer;
};

bool canFinish(const Partial& position, int a, int b, const std::vector<Line>& lines) {
    const auto& code = position.root->code;
    int left = code[a], right = code[b];
    // A prescribed O mark must already be owned or be a transverse pair endpoint.
    if ((left < 0 && left != baseO) || (right < 0 && right != baseO) || left == b)
        return false;
    Marks x = position.x, o = position.o;
    o.set(a).set(b);
    if (left >= 0) x.set(left);
    if (right >= 0) x.set(right);
    if ((x & o).any()) return false;

    for (const auto& line : lines) {
        if ((x & line.mask) == line.mask) return false;
        if ((x & line.mask).any()) continue;
        // Each local X move can produce one O reply anywhere in that component.
        // Reject the certificate if any choices of those replies could form a line.
        int u = position.firstLayer, v = position.secondLayer;
        bool possible = true;
        for (int p : line.cells) if (!o[p]) {
            int component = code[p];
            if (!local(component)) { possible = false; break; }
            if (component == u) u = 0;
            else if (component == v) v = 0;
            else { possible = false; break; }
        }
        if (possible) return false;
    }
    return true;
}

std::vector<Partial> afterTwoX(const std::vector<Root>& roots, int a, int b) {
    std::vector<Partial> candidates;
    for (const auto& root : roots) {
        int u = root.code[a], v = root.code[b];
        if (u == baseO || v == baseO || u == b || (local(u) && u == v)) continue;
        Marks x = root.x, o = root.o;
        x.set(a).set(b);
        if (u >= 0) o.set(u);
        if (v >= 0) o.set(v);
        candidates.push_back({&root, x, o, local(u) ? u : 0, local(v) ? v : 0});
    }
    return candidates;
}
}

int main() {
    int lineCount, rootCount, pairCount;
    if (!(std::cin >> lineCount >> rootCount >> pairCount) ||
        lineCount != 109 || rootCount != 960 || pairCount != 97) return 1;
    std::vector<Line> lines(lineCount);
    for (auto& line : lines) for (int& p : line.cells) {
        if (!(std::cin >> p) || p < 0 || p >= 125) return 1;
        line.mask.set(p);
    }
    std::vector<Root> roots(rootCount);
    for (auto& root : roots) for (int p = 0; p < 125; ++p) {
        if (!(std::cin >> root.code[p])) return 1;
        if (root.code[p] == baseO) root.o.set(p);
        if (root.code[p] == baseX) root.x.set(p);
    }
    int checked = 0;
    for (int i = 0; i < pairCount; ++i) {
        int x, y;
        if (!(std::cin >> x >> y)) return 1;
        auto candidates = afterTwoX(roots, x, y);
        for (int a = 0; a < 125; ++a) if (a != x && a != y) {
            for (int b = 0; b < a; ++b) if (b != x && b != y) {
                bool found = false;
                for (const auto& choice : candidates) {
                    if (canFinish(choice, a, b, lines)) { found = true; break; }
                }
                if (!found) {
                    std::cerr << "Uncovered X and O pairs: " << x << ' ' << y
                              << " and " << a << ' ' << b << '\n';
                    return 1;
                }
                ++checked;
            }
        }
    }
    std::cout << "Confirmed legal handoffs for " << checked
              << " positions after symmetry reduction.\n";
    return checked != 727791;
}
