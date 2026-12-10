// Extract the reply graph for the noncentral opening representatives.
#include "minimax.hpp"

#include <fstream>
#include <iostream>
#include <numeric>
#include <optional>
#include <string>
#include <string_view>
#include <unordered_map>
#include <unordered_set>

using namespace cubic_misere;

extern "C" void canonical_game(int, int, int, const std::uint32_t *, int *);
struct Normalized {
    std::string code;
    std::vector<int> from;
    std::vector<Mask> own, opp;
};
std::unordered_map<std::string, std::pair<unsigned, bool>> known;
std::ofstream out;
unsigned wins = 0, losses = 0;
void minimal(std::vector<Mask> &family) {
    std::sort(family.begin(), family.end());
    std::size_t used = 0;
    for (Mask e : family) {
        bool covered = false;
        for (std::size_t j = 0; j < used; ++j)
            if ((family[j] & e) == family[j]) {
                covered = true;
                break;
            }
        if (!covered)
            family[used++] = e;
    }
    family.resize(used);
}
Normalized reduce(Mask a, Mask b, Mask badA, Mask badB) {
    Normalized n;
    std::vector<int> base;
    std::array<int, 27> reverse{};
    Mask valid = all_cells & ~(a | b);
    Mask retired = valid & badA & badB;
    for (Mask live = valid & ~retired; live; live &= live - 1) {
        int p = std::countr_zero(live);
        reverse[p] = base.size();
        base.push_back(p);
    }
    auto remap = [&](Mask mask) {
        Mask packed = 0;
        for (; mask; mask &= mask - 1)
            packed |= Mask(1) << reverse[std::countr_zero(mask)];
        return packed;
    };
    for (Mask line : lines) {
        if (!(line & (b | retired)))
            n.own.push_back(remap(line & ~a));
        if (!(line & (a | retired)))
            n.opp.push_back(remap(line & ~b));
    }
    minimal(n.own);
    minimal(n.opp);
    std::vector<Mask> all = n.own;
    all.insert(all.end(), n.opp.begin(), n.opp.end());
    std::array<int, 27> labels;
    if (!base.empty() && !all.empty())
        canonical_game(base.size(), n.own.size(), n.opp.size(), all.data(), labels.data());
    else
        std::iota(labels.begin(), labels.end(), 0);
    n.from.resize(base.size());
    for (unsigned i = 0; i < base.size(); ++i) {
        n.from[i] = base[labels[i]];
        reverse[labels[i]] = i;
    }
    for (auto *family : {&n.own, &n.opp}) {
        for (auto &line : *family)
            line = remap(line);
        std::sort(family->begin(), family->end());
    }
    n.code.push_back(base.size());
    n.code.push_back(n.own.size());
    n.code.push_back(n.opp.size());
    for (auto *family : {&n.own, &n.opp})
        for (Mask m : *family)
            n.code.append(reinterpret_cast<const char *>(&m), sizeof(m));
    return n;
}

Mask singletonPoison(const std::vector<Mask> &family) {
    Mask bad = 0;
    for (Mask c : family)
        if (std::has_single_bit(c))
            bad |= c;
    return bad;
}
Mask greedyIndependent(const std::vector<Mask> &family, Mask allowed) {
    if (!allowed)
        return 0;
    Mask start = allowed;
    for (Mask t : family)
        if ((start & t) == t) {
            unsigned best = 0;
            int high = -1;
            for (Mask x = t; x; x &= x - 1) {
                int p = std::countr_zero(x);
                int score = 0;
                for (Mask e : family)
                    if ((start & e) == e && ((e >> p) & 1))
                        ++score;
                if (score > high) {
                    best = p;
                    high = score;
                }
            }
            start &= ~(1u << best);
        }
    return start;
}
Mask maxIndependent(const std::vector<Mask> &family, Mask allowed) {
    Mask target = 0;
    for (Mask t : family)
        if ((t & allowed) == t && (!target || std::popcount(t) < std::popcount(target)))
            target = t;
    if (!target)
        return allowed;
    Mask best = 0;
    for (Mask x = target; x; x &= x - 1) {
        Mask candidate = maxIndependent(family, allowed & ~(x & -x));
        if (std::popcount(candidate) > std::popcount(best))
            best = candidate;
        if (std::popcount(best) == std::popcount(allowed) - 1)
            return best;
    }
    return best;
}
struct Quota {
    bool value;
    Mask reserve;
    unsigned bound;
};

unsigned weight(Mask occupied, Mask reserve) {
    return std::popcount(occupied) + std::popcount(occupied & reserve);
}
unsigned greedyBound(const std::vector<Mask> &family, Mask allowed, Mask reserve) {
    unsigned bound = weight(allowed, reserve);
    for (unsigned cost : {2, 1}) {
        for (Mask t : family)
            if ((t & allowed) == t && ((t & reserve) == t ? 2 : 1) == cost) {
                bound -= cost;
                allowed &= ~t;
            }
    }
    return bound;
}
bool checkBound(const std::vector<Mask> &family, Mask allowed, Mask reserve, unsigned bound) {
    if (weight(allowed, reserve) <= bound)
        return true;
    if (greedyBound(family, allowed, reserve) <= bound)
        return true;
    Mask t = 0;
    for (Mask e : family)
        if ((e & allowed) == e && (!t || std::popcount(e) < std::popcount(t)))
            t = e;
    if (!t)
        return false;
    for (Mask f = t; f; f &= f - 1)
        if (!checkBound(family, allowed & ~(f & -f), reserve, bound))
            return false;
    return true;
}
std::optional<Quota> cutoff(const Normalized &position) {
    Mask full = (1u << position.from.size()) - 1;
    Mask a = full & ~singletonPoison(position.own);
    Mask b = full & ~singletonPoison(position.opp);
    for (bool w : {true, false}) {
        Mask self = w ? a : b, opponent = w ? b : a;
        auto &own = w ? position.own : position.opp;
        auto &other = w ? position.opp : position.own;
        Mask solo = self & ~opponent;
        auto check = [&](Mask r) -> std::optional<Quota> {
            unsigned size = std::popcount(r);
            if (size < unsigned(w))
                return std::nullopt;
            if (greedyBound(other, opponent, r) <= size - w ||
                (std::popcount(opponent) < 16 && checkBound(other, opponent, r, size - w)))
                return Quota{w, r, size - w};
            return std::nullopt;
        };
        if (auto c = check(greedyIndependent(own, solo)))
            return c;
        if (auto c = check(greedyIndependent(own, self)))
            return c;
        if (std::popcount(self) < 14 && solo) {
            Mask base = maxIndependent(own, solo);
            if (auto c = check(base))
                return c;
            for (Mask rest = (self & opponent); rest; rest &= rest - 1) {
                Mask r = base | (rest & -rest);
                bool independent = true;
                for (Mask l : own)
                    if ((l & r) == l) {
                        independent = false;
                        break;
                    }
                if (independent)
                    if (auto c = check(r))
                        return c;
            }
        }
    }
    return std::nullopt;
}
using Family = std::vector<Mask>;
std::uint64_t random_value(std::uint64_t &state) {
    state ^= state >> 12;
    state ^= state << 25;
    state ^= state >> 27;
    return state * 0x2545F4914F6CDD1DULL;
}

Mask take(Mask bits, std::uint64_t &state) {
    unsigned rank = random_value(state) % std::popcount(bits);
    while (rank--)
        bits &= bits - 1;
    return bits & -bits;
}

class Restricted {
    const Family &threats;
    unsigned width;
    Mask all, stock;
    std::unordered_map<std::uint64_t, bool> memo;
    unsigned work = 0;
    bool limited = false;

    Mask forbidden(Mask marks) const {
        Mask result = 0;
        for (Mask t : threats) {
            Mask missing = t & ~marks;
            if (!missing)
                return all;
            if (std::has_single_bit(missing))
                result |= missing;
        }
        return result;
    }

    bool refute(Mask a, Mask b) {
        if (++work > 25000) {
            limited = true;
            return false;
        }
        const Mask free = all & ~(a | b);
        const Mask legal = free & ~forbidden(a);
        if (!legal)
            return true;
        const Mask reserve = stock & free;
        if (!reserve)
            return false;
        if (weight(legal, reserve) <= unsigned(std::popcount(reserve)))
            return true;
        const auto key = (std::uint64_t(a) << width) | b;
        if (const auto seen = memo.find(key); seen != memo.end())
            return seen->second;
        for (Mask moves = legal; moves; moves &= moves - 1) {
            Mask first = moves & -moves;
            Mask next_safe = legal & ~(first | forbidden(a | first));
            Mask response = reserve & ~first;
            bool works = false;
            for (Mask phase : {response & next_safe, response & ~next_safe}) {
                for (Mask options = phase; options; options &= options - 1) {
                    Mask point = options & -options;
                    if (refute(a | first, b | point)) {
                        works = true;
                        break;
                    }
                    if (limited)
                        return false;
                }
                if (works)
                    break;
            }
            if (!works) {
                memo.emplace(key, false);
                return false;
            }
        }
        memo.emplace(key, true);
        return true;
    }

  public:
    Restricted(const Family &threats, unsigned width, Mask stock)
        : threats(threats), width(width), all((1u << width) - 1), stock(stock) {}
    bool solve() { return refute(0, 0); }
};

std::optional<Mask> try_fixed_stock(const Family &defender, const Family &first, unsigned width,
                                    std::uint64_t &random) {
    Mask own_safe = ((1u << width) - 1) & ~singletonPoison(defender);
    std::vector<Mask> attempted;
    for (int i = 0; i < 16; ++i) {
        Mask cover = 0;
        for (Mask options = own_safe; options;) {
            Mask p = take(options, random);
            options ^= p;
            cover |= p;
            if (std::any_of(defender.begin(), defender.end(),
                            [=](Mask t) { return (t & cover) == t; }))
                cover ^= p;
        }
        if (std::find(attempted.begin(), attempted.end(), cover) != attempted.end())
            continue;
        attempted.push_back(cover);
        if (Restricted(first, width, cover).solve())
            return cover;
    }
    return std::nullopt;
}

namespace matching_strategy {
constexpr int forbidden = -1;
constexpr int available = -2;

struct Matching {
    int n = 0;
    int work = 0;
    Mask full = 0;
    Mask firstUnsafe = 0;
    Mask secondUnsafe = 0;
    std::vector<Mask> first;
    std::vector<Mask> second;
    std::vector<int> mate;

    static Mask one(int i) { return Mask(1) << i; }

    bool containsFirst(Mask t) const {
        for (Mask s : first) {
            if ((t & s) == s)
                return true;
        }
        return false;
    }

    bool validSoFar() const {
        for (Mask t : second) {
            Mask image = 0;
            bool assigned = true;
            bool possible = true;
            for (Mask cells = t; cells; cells &= cells - 1) {
                const int q = std::countr_zero(cells);
                const int p = mate[q];
                if (p == available) {
                    assigned = false;
                } else if (p == forbidden || (firstUnsafe & one(p)) || (t & one(p))) {
                    possible = false;
                    break;
                } else {
                    image |= one(p);
                }
            }
            if (possible && assigned && !containsFirst(image))
                return false;
        }
        return true;
    }

    Mask candidates(int p, Mask unused) const {
        Mask options = (unused ^ one(p)) & ~secondUnsafe;
        if (secondUnsafe & one(p))
            options &= firstUnsafe;
        return options;
    }

    bool search(Mask remaining, int budget) {
        if (++work > budget)
            return false;
        if (!validSoFar())
            return false;
        Mask mustPair = remaining & ~firstUnsafe;
        if (!mustPair) {
            for (Mask cells = remaining; cells; cells &= cells - 1)
                mate[std::countr_zero(cells)] = forbidden;
            return true;
        }
        int p = std::countr_zero(mustPair);
        Mask options = candidates(p, remaining);
        for (Mask cells = mustPair & (mustPair - 1); cells; cells &= cells - 1) {
            const int i = std::countr_zero(cells);
            const Mask found = candidates(i, remaining);
            if (std::popcount(found) < std::popcount(options)) {
                p = i;
                options = found;
            }
        }
        for (Mask allowed : {options & firstUnsafe, options & ~firstUnsafe}) {
            for (Mask cells = allowed; cells; cells &= cells - 1) {
                const int q = std::countr_zero(cells);
                mate[p] = q;
                mate[q] = p;
                if (search(remaining ^ one(p) ^ one(q), budget))
                    return true;
                mate[p] = available;
                mate[q] = available;
            }
        }
        return false;
    }

    bool solve(int budget) {
        full = one(n) - 1;
        for (Mask t : first)
            if (std::has_single_bit(t))
                firstUnsafe |= t;
        for (Mask t : second)
            if (std::has_single_bit(t))
                secondUnsafe |= t;
        mate.assign(n, available);
        return search(full, budget);
    }
};

} // namespace matching_strategy

std::optional<std::vector<int>> find_pairing(const Normalized &P, int budget) {
    if (P.from.size() < 3 || P.from.size() > 20)
        return std::nullopt;
    matching_strategy::Matching trial;
    trial.n = P.from.size();
    trial.first = P.own;
    trial.second = P.opp;
    if (trial.solve(budget))
        return std::move(trial.mate);
    return std::nullopt;
}

std::size_t restricted_count = 0, matched_count = 0;
std::uint64_t random_state = 0x94d049bb133111ebULL;
std::size_t quota_count = 0;
unsigned extract(Mask a, Mask b, Mask badA, Mask badB, bool w,
                 std::optional<Mask> declaredReserve = {}) {
    auto state = reduce(a, b, badA, badB);
    auto prev = known.find(state.code);
    if (prev != known.end()) {
        assert(prev->second.second == w);
        return prev->second.first;
    }
    unsigned id = known.size();
    known.emplace(state.code, std::pair{id, w});
    if (id % 100000 == 0)
        std::cerr << "classes " << id << std::endl;
    std::array<int, 27> into;
    for (unsigned i = 0; i < state.from.size(); ++i)
        into[state.from[i]] = i;
    std::vector<std::vector<unsigned>> edges;
    Mask valid = all_cells & ~(a | b);
    Mask options = valid & ~badA;
    auto connect = [&](int p, Mask badAfter, bool opposite, std::optional<Mask> reserve = {}) {
        Mask a2 = a | (Mask(1) << p);
        auto child = reduce(b, a2, badB, badAfter);
        unsigned childId = extract(b, a2, badB, badAfter, opposite, reserve);
        std::vector<unsigned> edge = {unsigned(into[p]), childId};
        for (int i : child.from)
            edge.push_back(into[i]);
        edges.push_back(edge);
    };

    auto quota = cutoff(state);
    if (declaredReserve) {
        assert(!w);
        Mask normalized = 0;
        for (unsigned i = 0; i < state.from.size(); ++i)
            if ((*declaredReserve >> state.from[i]) & 1u)
                normalized |= Mask(1) << i;
        assert(std::popcount(normalized) == std::popcount(*declaredReserve));
        for (Mask t : state.opp)
            assert((normalized & t) != t);
        Mask allowed = ((1u << state.from.size()) - 1u) & ~singletonPoison(state.own);
        assert(checkBound(state.own, allowed, normalized, std::popcount(normalized)));
        quota = Quota{false, normalized, unsigned(std::popcount(normalized))};
    }
    auto matched = !quota && !w ? find_pairing(state, 700) : std::nullopt;
    std::optional<Mask> restricted;
    if (!quota && !matched && !w && state.from.size() >= 5 && state.from.size() <= 17)
        restricted = try_fixed_stock(state.opp, state.own, state.from.size(), random_state);
    if (matched) {
        ++losses;
        ++matched_count;
    } else if (restricted) {
        ++losses;
        ++restricted_count;
    } else if (quota) {
        assert(quota->value == w);
        if (w) {
            assert(quota->reserve);
            int move = std::countr_zero(quota->reserve);
            int point = state.from[move];
            Mask spare = 0;
            for (Mask rest = quota->reserve & ~(1u << move); rest; rest &= rest - 1)
                spare |= Mask(1) << state.from[std::countr_zero(rest)];
            connect(point, badA | new_threats(point, a), false, spare);
            quota.reset();
            ++wins;
        } else {
            ++quota_count;
            ++losses;
        }
    } else if (w) {
        ++wins;
        std::vector<Move> order;
        for (Mask left = options; left; left &= left - 1) {
            Mask set = left & -left;
            int x = std::countr_zero(set);
            Mask now = badA | new_threats(x, a);
            order.push_back(
                {4 * std::popcount(options & ~now) + bool((valid & ~badB) & set), set, now});
        }
        std::sort(order.begin(), order.end(),
                  [](Move a, Move b) { return a.priority > b.priority; });
        std::optional<Move> matching;
        for (Move m : order) {
            auto child = reduce(b, a | m.bit, badB, m.forbidden);
            auto hit = known.find(child.code);
            if (hit != known.end()) {
                if (hit->second.second)
                    continue;
                connect(std::countr_zero(m.bit), m.forbidden, false);
                break;
            }
            if (!matching && state.from.size() <= 21 && find_pairing(child, 90))
                matching = m;
        }
        if (edges.empty() && matching)
            connect(std::countr_zero(matching->bit), matching->forbidden, false);
        for (Move m : order) {
            if (!edges.empty())
                break;
            auto child = reduce(b, a | m.bit, badB, m.forbidden);
            auto hit = known.find(child.code);
            if (auto leaf = cutoff(child); leaf && !leaf->value) {
                connect(std::countr_zero(m.bit), m.forbidden, false);
                break;
            }
            if (hit != known.end() ? !hit->second.second
                                   : value(b, a | m.bit, badB, m.forbidden) < 0) {
                connect(std::countr_zero(m.bit), m.forbidden, false);
                break;
            }
        }
        assert(edges.size() == 1);
    } else {
        ++losses;
        for (Mask left = options; left; left &= left - 1) {
            int p = std::countr_zero(left);
            connect(p, badA | new_threats(p, a), true);
        }
    }
    out << id << ' ' << w << ' ' << state.from.size() << ' ' << state.own.size() << ' '
        << state.opp.size();
    for (Mask m : state.own)
        out << ' ' << m;
    for (Mask m : state.opp)
        out << ' ' << m;
    if (quota)
        out << ' ' << -1 << ' ' << quota->reserve << ' ' << quota->bound;
    if (restricted)
        out << ' ' << -3 << ' ' << *restricted;
    if (matched) {
        out << ' ' << -5;
        for (int q : *matched)
            out << ' ' << q;
    }
    for (auto &edge : edges) {
        out << ' ' << edge.size();
        for (unsigned k : edge)
            out << ' ' << k;
    }
    out << '\n';
    return id;
}
int main(int argc, char **argv) {
    if (argc != 3 && argc != 4) {
        std::cerr << "Usage: certificate_graph OPENING OUTPUT_PREFIX [EDGE_REPLY]\n";
        return 2;
    }
    const std::string_view selected = argv[1];
    if (selected != "all" && selected != "0" && selected != "1" && selected != "4") {
        std::cerr << "OPENING must be all, 0, 1, or 4.\n";
        return 2;
    }
    int edgeReply = 3;
    if (argc == 4) {
        const std::string_view reply = argv[3];
        if ((selected != "all" && selected != "1") ||
            (reply != "0" && reply != "3" && reply != "4")) {
            std::cerr << "EDGE_REPLY must be 0, 3, or 4 for an edge replay.\n";
            return 2;
        }
        edgeReply = reply[0] - '0';
    }
    const int requested = selected == "all" ? -1 : selected[0] - '0';
    const std::string prefix = argv[2];
    build_lines();
    out.open(prefix + "_graph.txt");
    std::ofstream opens(prefix + "_roots.txt");
    if (!out || !opens) {
        std::cerr << "Could not open the certificate output files.\n";
        return 1;
    }
    for (auto [a, b] : std::array<std::pair<int, int>, 3>{{{4, 14}, {0, 14}, {1, edgeReply}}}) {
        if (requested >= 0 && a != requested)
            continue;
        Normalized n = reduce(1u << a, 1u << b, 0, 0);
        unsigned id = extract(1u << a, 1u << b, 0, 0, false);
        opens << a << ' ' << b << ' ' << id;
        for (int p : n.from)
            opens << ' ' << p;
        opens << '\n';
        std::cerr << "root " << a << ", classes " << known.size() << ", win " << wins << ", loss "
                  << losses << ", quota " << quota_count << ", restricted " << restricted_count
                  << ", matched " << matched_count << std::endl;
    }
    out.flush();
    opens.flush();
    return (out && opens) ? 0 : 1;
}
