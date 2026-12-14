// Independent enumeration and exact Hall conditions for a bulk handoff table.
// The Python wrapper checks local games before invoking this program.
// One independently constructed matching per support identifies mandatory
// cells. Component Hall inequalities then handle every assigned X subset.
// --fresh-matchings retains the original per-position check; --audit-hall
// compares both methods on every entry. No discovery code is imported.
#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
#include "../matching_reduction/hall_components.hpp"

using Bits = unsigned __int128;

#ifdef FIVECUBE_BULK_ALLOW_DEFERRED
static constexpr bool allow_deferred = true;
#else
static constexpr bool allow_deferred = false;
#endif

static Bits bit(int p) { return Bits(1) << p; }
static int count(Bits b) {
    return std::popcount(std::uint64_t(b)) + std::popcount(std::uint64_t(b >> 64));
}
static int first(Bits b) {
    const auto low = std::uint64_t(b);
    return low ? std::countr_zero(low) : 64 + std::countr_zero(std::uint64_t(b >> 64));
}
static void require(bool condition, const std::string &message) {
    if (!condition) throw std::runtime_error(message);
}
static std::uint64_t integer(std::istream &input, std::uint64_t maximum) {
    std::string token;
    require(bool(input >> token) && !token.empty(), "Missing integer in normalized table");
    std::uint64_t value = 0;
    for (const char c : token) {
        require(c >= '0' && c <= '9', "Invalid integer in normalized table");
        const auto digit = std::uint64_t(c - '0');
        require(digit <= maximum && value <= (maximum - digit) / 10,
                "Integer outside the permitted range");
        value = value * 10 + digit;
    }
    return value;
}
static Bits read_cells(std::istream &input, int number, std::vector<int> *out = nullptr) {
    Bits result = 0;
    int previous = -1;
    for (int i = 0; i < number; ++i) {
        const int p = int(integer(input, 124));
        require(p > previous, "Cell lists must be sorted and distinct");
        result |= bit(p);
        if (out) out->push_back(p);
        previous = p;
    }
    return result;
}

struct Line {
    std::array<int, 5> cells;
    Bits mask = 0;
};

static std::vector<Line> board_lines() {
    std::vector<Line> result;
    std::set<std::array<int, 5>> distinct;
    for (int dx = -1; dx <= 1; ++dx)
    for (int dy = -1; dy <= 1; ++dy)
    for (int dz = -1; dz <= 1; ++dz) {
        const int leading = dx ? dx : (dy ? dy : dz);
        if (leading != 1) continue;
        for (int x = 0; x < 5; ++x)
        for (int y = 0; y < 5; ++y)
        for (int z = 0; z < 5; ++z) {
            if (x + 4 * dx < 0 || x + 4 * dx >= 5 ||
                y + 4 * dy < 0 || y + 4 * dy >= 5 ||
                z + 4 * dz < 0 || z + 4 * dz >= 5) continue;
            Line line;
            for (int t = 0; t < 5; ++t) {
                const int p = 25 * (x + t * dx) + 5 * (y + t * dy) + z + t * dz;
                line.cells[t] = p;
                line.mask |= bit(p);
            }
            auto sorted = line.cells;
            std::sort(sorted.begin(), sorted.end());
            require(count(line.mask) == 5 && distinct.insert(sorted).second,
                    "Line generator produced an invalid or duplicate line");
            result.push_back(line);
        }
    }
    require(result.size() == 109, "Line generator did not produce 109 lines");
    return result;
}

static bool won(Bits marks, const std::vector<Line> &lines) {
    for (const auto &line : lines)
        if ((line.mask & marks) == line.mask) return true;
    return false;
}

struct Row {
    Bits final_o = 0;
    Bits local = 0;
    // Crossing cells after removing fixed X, final O, and local support.
    // Variable X cells are removed afresh for every table entry.
    std::vector<Bits> crossing;
    bool hall_ready = false;
    fivecube_hall::Certificate hall;
};

// A fresh owner array is constructed for each position. Every crossing line
// contributes two separate left vertices; ordinary augmenting paths find an
// injective assignment to available board cells.
class Matching {
    std::array<Bits, 109> choices{};
    std::array<int, 125> owner{};
    Bits used = 0;

    bool augment(int slot, Bits &seen) {
        const Bits available = choices[slot / 2];
        const Bits free = available & ~used & ~seen;
        if (free) {
            const int p = first(free);
            owner[p] = slot;
            used |= bit(p);
            seen |= bit(p);
            return true;
        }
        Bits remaining = available;
        while (remaining) {
            const int p = first(remaining);
            const Bits cell = bit(p);
            remaining &= ~cell;
            // Recursion can visit a cell which was unvisited when the local
            // candidate list was formed. Test the current shared seen set.
            if (seen & cell) continue;
            seen |= cell;
            const int previous = owner[p];
            if (previous < 0 || augment(previous, seen)) {
                owner[p] = slot;
                used |= cell;
                return true;
            }
        }
        return false;
    }

public:
    bool check(const Row &row, Bits variable_x) {
        owner.fill(-1);
        used = 0;
        const int n = int(row.crossing.size());
        std::array<int, 109> sizes{};
        std::array<int, 6> frequency{};
        Bits all_available = 0;
        for (int i = 0; i < n; ++i) {
            choices[i] = row.crossing[i] & ~variable_x;
            sizes[i] = count(choices[i]);
            if (sizes[i] < 2) return false;
            ++frequency[sizes[i]];
            all_available |= choices[i];
        }
        if (count(all_available) < 2 * n) return false;
        std::array<int, 6> start{};
        for (int s = 3; s <= 5; ++s) start[s] = start[s - 1] + 2 * frequency[s - 1];
        std::array<int, 218> order{};
        for (int i = 0; i < n; ++i) {
            order[start[sizes[i]]++] = 2 * i;
            order[start[sizes[i]]++] = 2 * i + 1;
        }
        for (int j = 0; j < 2 * n; ++j) {
            Bits seen = 0;
            if (!augment(order[j], seen)) return false;
        }
        return true;
    }
};

class Checker {
    const std::vector<Line> lines = board_lines();
    std::array<std::array<std::uint64_t, 5>, 126> choose{};
    Bits base_x = 0, base_o = 0;
    int degree = 0;
    std::vector<int> variables;
    std::vector<Row> rows;
    std::vector<Bits> possible_wins;
    std::vector<std::uint32_t> coverage;
    std::uint64_t checked = 0, certified = 0, excluded = 0, deferred = 0;
    std::array<int, 4> selected{};
    Matching matching;
    bool fresh_matchings = false, audit_hall = false;
    std::uint64_t template_checks = 0, hall_checks = 0, fresh_checks = 0;
    std::uint64_t hall_subsets = 0, hall_cuts = 0;
    unsigned max_component = 0;
    std::chrono::steady_clock::time_point started;

    std::string location() const {
        std::string result = "entry " + std::to_string(checked) + ", variable X={";
        for (int i = 0; i < degree; ++i) {
            if (i) result += ',';
            result += std::to_string(variables[selected[i]]);
        }
        return result + "}";
    }

    void position(Bits variable_x, std::uint64_t colex) {
        require(colex == checked && checked < coverage.size(), "Colex enumeration mismatch");
        const auto token = coverage[checked];
        bool x_won = false;
        for (Bits missing : possible_wins)
            if ((missing & variable_x) == missing) { x_won = true; break; }
        if (token == 0xffffffffU) {
            if (!x_won) throw std::runtime_error(location() + ": exclusion sentinel on a nonwinning X set");
            ++excluded;
        } else if (allow_deferred && token == 0xfffffffeU) {
            if (x_won) throw std::runtime_error(location() + ": deferred book on already-winning X set");
            ++deferred; // The mixed-table Python verifier binds and replays each book.
        } else {
            if (token < 1 || token > rows.size())
                throw std::runtime_error(location() + ": missing or invalid support ID");
            if (x_won) throw std::runtime_error(location() + ": X has already won before O's reply");
            auto &row = rows[token - 1];
            if (variable_x & (row.final_o | row.local))
                throw std::runtime_error(location() + ": X overlaps O's reply or local support");
            bool accepted;
            if (fresh_matchings) {
                ++fresh_checks;
                accepted = matching.check(row, variable_x);
            } else {
                if (!row.hall_ready) {
                    row.hall = fivecube_hall::build(row.crossing, degree);
                    row.hall_ready = true;
                    ++template_checks;
                    hall_subsets += row.hall.hall_subsets;
                    hall_cuts += row.hall.cuts.size();
                    max_component = std::max(max_component, row.hall.max_component);
                }
                if (row.hall.supported) {
                    ++hall_checks;
                    accepted = row.hall.accepts(variable_x);
                } else {
                    ++fresh_checks;
                    accepted = matching.check(row, variable_x);
                }
                if (audit_hall) {
                    ++fresh_checks;
                    require(accepted == matching.check(row, variable_x),
                            location() + ": Hall/fresh matching disagreement");
                }
            }
            if (!accepted)
                throw std::runtime_error(location() + ": no full transversal matching for support " + std::to_string(token));
            ++certified;
        }
        ++checked;
        if (checked % 1000000 == 0) {
            const auto seconds = std::chrono::duration<double>(std::chrono::steady_clock::now() - started).count();
            std::cout << "Checked " << checked << '/' << coverage.size()
                      << " entries (" << seconds << "s)." << std::endl;
        }
    }

    void enumerate(int remaining, int upper, Bits variable_x, std::uint64_t colex) {
        if (!remaining) {
            position(variable_x, colex);
            return;
        }
        for (int rank = remaining - 1; rank < upper; ++rank) {
            selected[remaining - 1] = rank;
            enumerate(remaining - 1, rank, variable_x | bit(variables[rank]),
                      colex + choose[rank][remaining]);
        }
    }

public:
    Checker(const std::string &table_path, const std::string &coverage_path,
            bool fresh = false, bool audit = false)
        : fresh_matchings(fresh), audit_hall(audit) {
        std::ifstream input(table_path);
        require(bool(input), "Cannot open normalized table");
        std::string format;
        require(bool(input >> format) && format == "FIVECUBE-BULK-V1", "Unknown normalized format");
        degree = int(integer(input, 4));
        require(degree >= 1, "degree must be at least one");
        const int nx = int(integer(input, 125)), no = int(integer(input, 125));
        const int nv = int(integer(input, 125));
        const auto nr = integer(input, allow_deferred ? 0xfffffffdU : 0xfffffffeU);
        require(nx + degree == no + 1 && nv >= degree, "Invalid ordinary move counts");
        base_x = read_cells(input, nx);
        base_o = read_cells(input, no);
        require(!(base_x & base_o) && !won(base_x, lines) && !won(base_o, lines),
                "Invalid or terminal fixed occupied sets");
        const Bits variable_mask = read_cells(input, nv, &variables);
        const Bits board = (Bits(1) << 125) - 1;
        require(variable_mask == (board & ~(base_x | base_o)), "Incomplete variable universe");
        rows.reserve(std::size_t(nr));
        for (std::uint64_t r = 0; r < nr; ++r) {
            Row row;
            const int final_count = int(integer(input, 125));
            require(final_count == no + 1, "Support has incorrect O count");
            row.final_o = read_cells(input, final_count);
            require((row.final_o & base_o) == base_o && !(row.final_o & base_x),
                    "Support does not add one legal O reply");
            const int axis = int(integer(input, 2));
            std::array<std::uint32_t, 5> masks{};
            for (auto &m : masks) m = std::uint32_t(integer(input, (1U << 25) - 1));
            std::array<int, 125> layer{};
            for (int p = 0; p < 125; ++p) {
                const std::array<int, 3> coordinate{p / 25, (p / 5) % 5, p % 5};
                int local_index = 0;
                for (int a = 0; a < 3; ++a)
                    if (a != axis) local_index = 5 * local_index + coordinate[a];
                layer[p] = coordinate[axis];
                if (masks[layer[p]] & (1U << local_index)) row.local |= bit(p);
            }
            require(!(row.local & (base_x | row.final_o)), "Occupied local support cell");
            for (const auto &line : lines) {
                if (line.mask & row.final_o) continue;
                bool planar = true;
                for (const int p : line.cells)
                    if (layer[p] != layer[line.cells[0]]) planar = false;
                if (!planar) {
                    const Bits available = line.mask & ~(base_x | row.final_o | row.local);
                    require(count(available) >= 2, "Support cannot pair a crossing line even before variable X moves");
                    row.crossing.push_back(available);
                }
            }
            rows.push_back(std::move(row));
        }
        input >> std::ws;
        require(input.eof(), "Unexpected trailing normalized data");
        for (int n = 0; n <= 125; ++n) {
            choose[n][0] = 1;
            for (int k = 1; k <= 4 && k <= n; ++k)
                choose[n][k] = (n ? choose[n - 1][k - 1] + choose[n - 1][k] : 0);
        }
        const auto total = choose[nv][degree];
        std::ifstream binary(coverage_path, std::ios::binary | std::ios::ate);
        require(bool(binary), "Cannot open coverage file");
        require(binary.tellg() == std::streamoff(4 * total), "Incorrect coverage file length");
        binary.seekg(0);
        std::vector<unsigned char> bytes(std::size_t(4 * total));
        require(bool(binary.read(reinterpret_cast<char *>(bytes.data()), std::streamsize(bytes.size()))),
                "Cannot read coverage file");
        coverage.resize(std::size_t(total));
        for (std::size_t i = 0; i < coverage.size(); ++i)
            coverage[i] = std::uint32_t(bytes[4 * i]) | (std::uint32_t(bytes[4 * i + 1]) << 8) |
                          (std::uint32_t(bytes[4 * i + 2]) << 16) | (std::uint32_t(bytes[4 * i + 3]) << 24);
        for (const auto &line : lines) {
            if (line.mask & base_o) continue;
            const Bits missing = line.mask & ~base_x;
            if (count(missing) <= degree) possible_wins.push_back(missing);
        }
    }

    void run() {
        started = std::chrono::steady_clock::now();
        enumerate(degree, int(variables.size()), 0, 0);
        require(checked == coverage.size() && certified + excluded + deferred == checked,
                "Incomplete table enumeration");
        const auto seconds = std::chrono::duration<double>(std::chrono::steady_clock::now() - started).count();
        std::cout << "Verified " << certified << " handoffs and " << excluded
                  << " already-winning X exclusions and " << deferred
                  << " deferred books; all " << checked
                  << " colex entries checked (" << seconds << "s).\n"
                  << "Matching reduction: " << template_checks << " template matchings; "
                  << hall_checks << " exact Hall checks; " << fresh_checks
                  << " fresh position matchings; " << hall_cuts << " retained quotas; "
                  << hall_subsets << " component subsets; largest component "
                  << max_component << " lines." << std::endl;
    }
};

int main(int argc, char **argv) {
    try {
        const bool fresh = argc == 4 && std::string(argv[3]) == "--fresh-matchings";
        const bool audit = argc == 4 && std::string(argv[3]) == "--audit-hall";
        require(argc == 3 || fresh || audit,
                "Usage: check NORMALIZED_TABLE COVERAGE [--fresh-matchings|--audit-hall]");
        Checker checker(argv[1], argv[2], fresh, audit);
        checker.run();
        return 0;
    } catch (const std::exception &error) {
        std::cerr << "Verification failed: " << error.what() << '\n';
        return 1;
    }
}
