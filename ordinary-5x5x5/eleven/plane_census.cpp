#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>

using Cell = std::array<int, 3>;
using Plane = std::array<int, 4>;  // Normal and constant term.
using Line = std::array<Cell, 5>;

Plane planeThrough(Cell a, Cell b, Cell c) {
    Cell u, v;
    for (int i = 0; i < 3; ++i) {
        u[i] = b[i] - a[i];
        v[i] = c[i] - a[i];
    }
    Plane result{};
    for (int i = 0; i < 3; ++i) {
        int j = (i + 1) % 3, k = (i + 2) % 3;
        result[i] = u[j] * v[k] - u[k] * v[j];
        result[3] -= result[i] * a[i];
    }
    int divisor = 0;
    for (int n : result) divisor = std::gcd(divisor, n);
    if (divisor == 0) return result;
    auto first = std::find_if(result.begin(), result.end(), [](int n) { return n != 0; });
    if (*first < 0) divisor = -divisor;
    for (int &n : result) n /= divisor;
    return result;
}

bool onPlane(Cell point, Plane plane) {
    int dot = plane[3];
    for (int i = 0; i < 3; ++i) dot += point[i] * plane[i];
    return dot == 0;
}

int main() {
    std::vector<Cell> cells;
    for (int x = 0; x < 5; ++x)
        for (int y = 0; y < 5; ++y)
            for (int z = 0; z < 5; ++z) cells.push_back({x, y, z});

    std::vector<Line> lines;
    for (Cell a : cells) for (Cell b : cells) {
        if (a >= b) continue;
        bool spansCube = true;
        for (int i = 0; i < 3; ++i)
            if (a[i] != b[i] && std::abs(a[i] - b[i]) != 4) spansCube = false;
        if (!spansCube) continue;
        Line line;
        for (int t = 0; t < 5; ++t)
            for (int i = 0; i < 3; ++i) line[t][i] = a[i] + t * (b[i] - a[i]) / 4;
        lines.push_back(line);
    }
    if (lines.size() != 109) return 1;

    std::set<Plane> planes;
    // Every pair of distinct full lines that meet do so at a board point
    // or possibly a non-board point. Here only board-point forks matter.
    for (const Line &a : lines) for (const Line &b : lines) {
        if (a >= b) continue;
        for (Cell p : b) if (std::find(a.begin(), a.end(), p) != a.end()) {
            Cell q = b.front() == p ? b.back() : b.front();
            planes.insert(planeThrough(a.front(), a.back(), q));
        }
    }
    std::map<std::pair<int, int>, int> counts;
    for (Plane plane : planes) {
        int points = std::count_if(cells.begin(), cells.end(),
            [&](Cell p) { return onPlane(p, plane); });
        std::vector<Line> inPlane;
        for (const Line &l : lines)
            if (onPlane(l.front(), plane) && onPlane(l.back(), plane)) inPlane.push_back(l);
        ++counts[{points, static_cast<int>(inPlane.size())}];
        if (inPlane.size() <= 3) continue;
        if (points != 25 || inPlane.size() != 12) return 1;

        // Project by dropping one coordinate with a nonzero plane coefficient.
        int drop = 0;
        while (plane[drop] == 0) ++drop;
        int x = (drop + 1) % 3, y = (drop + 2) % 3;
        auto project = [&](Cell p) { return p[x] * 5 + p[y]; };
        std::set<int> images;
        for (Cell p : cells) if (onPlane(p, plane)) images.insert(project(p));
        if (images.size() != 25) return 1;
        std::array<std::set<int>, 3> weights;
        std::array<int, 3> directionCounts{};
        std::set<uint32_t> projectedLines;
        for (const auto &l : inPlane) {
            int weight = 0;
            for (int j = 0; j < 3; ++j) weight += l.front()[j] != l.back()[j];
            int dir = l.front()[x] == l.back()[x] ? 0 : l.front()[y] == l.back()[y] ? 1 : 2;
            if (dir == 2)
                for (Cell p : l)
                    if (p[x] != p[y] && p[x] + p[y] != 4) return 1;
            ++directionCounts[dir];
            weights[dir].insert(weight);
            uint32_t mask = 0;
            for (Cell p : l) mask |= 1u << project(p);
            projectedLines.insert(mask);
        }
        if (projectedLines.size() != 12 || directionCounts != std::array{5, 5, 2}) return 1;
        for (const auto &w : weights) if (w.size() != 1) return 1;
        int a = *weights[0].begin(), b = *weights[1].begin(), d = *weights[2].begin();
        if (a > b) std::swap(a, b);
        if (!(a == 1 && ((b == 1 && d == 2) || (b == 2 && d == 3)))) return 1;
    }
    std::map<std::pair<int,int>,int> expected = {
        {{13,2},12}, {{15,3},8}, {{18,3},8}, {{19,3},4}, {{25,12},21}
    };
    for (auto [key, n] : counts)
        std::cout << key.first << " cells, " << key.second << " lines: " << n << " planes\n";
    return counts != expected;
}
