// Candidate census only. Original local games are not replayed.
// Rebuild the entire degree-five support union from original planar masks.
// Python independently checks every local game. This checker reads no coverage,
// graph witness, cached matching, decision diagram, or discovery checkpoint.
#include "candidate_rows.hpp"

struct CoverageBits {
    std::uint64_t total;
    std::vector<std::uint64_t> words;
    explicit CoverageBits(std::uint64_t n): total(n), words((n + 63) / 64 + 3) {}
    bool get(std::uint64_t i) const { return (words[i / 64] >> (i % 64)) & 1; }
    void set(std::uint64_t i) {
        require(i < total, "Coverage index overflow");
        words[i / 64] |= 1ULL << (i % 64);
    }
    Bits window(std::uint64_t start) const {
        require(start < total, "Coverage window overflow");
        const auto n = start / 64;
        const unsigned shift = start % 64;
        if (!shift) return Bits(words[n]) | (Bits(words[n + 1]) << 64);
        const auto lo = (words[n] >> shift) | (words[n + 1] << (64 - shift));
        const auto hi = (words[n + 1] >> shift) | (words[n + 2] << (64 - shift));
        return Bits(lo) | (Bits(hi) << 64);
    }
    void insert_window(std::uint64_t start, Bits bits) {
        require(start < total, "Coverage insertion overflow");
        const auto n = start / 64;
        const unsigned shift = start % 64;
        const auto lo = std::uint64_t(bits), hi = std::uint64_t(bits >> 64);
        if (!shift) { words[n] |= lo; words[n + 1] |= hi; return; }
        words[n] |= lo << shift;
        words[n + 1] |= (lo >> (64 - shift)) | (hi << shift);
        words[n + 2] |= hi >> (64 - shift);
    }
};

static Bits unrank(const DegreeFiveGeometry& g, std::uint64_t index) {
    require(index < g.choose[115][5], "Colex index outside domain");
    Bits extra = 0;
    int maximum = 114;
    for (int k = 5; k >= 1; --k) {
        while (maximum >= 0 && g.choose[maximum][k] > index) --maximum;
        require(maximum >= 0, "Colex unrank underflow");
        extra |= bit(g.variables[maximum]);
        index -= g.choose[maximum][k];
        --maximum;
    }
    require(!index && count(extra) == 5, "Colex unrank failed");
    return extra;
}

#ifndef DEGREE5_UNION_NO_MAIN
int main(int argc, char** argv) try {
    require(argc == 5, "Usage: candidate_union POOL REPORT BUDGET_SECONDS");
    const double budget=std::stod(argv[3]);
    require(budget>0 && budget<=3600, "Bad diagnostic budget");
    rlimit memory{512ULL << 20, 512ULL << 20};
    require(!setrlimit(RLIMIT_AS, &memory), "Memory cap failed");
    DegreeFiveGeometry g;
    DegreeFivePool pool(argv[1], g);
    const std::uint64_t total = g.choose[115][5];
    CoverageBits coverage(total);

    // With at most one fixed X on each live line, a winning completion needs
    // either all five variable marks or four plus any distinct fifth mark.
    // Enumerating those possibilities gives the exact exclusion, not a sample.
    std::set<std::uint64_t> winning;
    for (const auto& line : g.lines) if (!(line.mask & g.before)) {
        require(count(line.mask & g.base) <= 1, "Non-independent fixed X base");
        const Bits need = line.mask & ~g.base;
        if (count(need) == 5) {
            require(winning.insert(g.index(need)).second, "Duplicate winning set");
        } else {
            require(count(need) == 4, "Unexpected winning requirement");
            for (int p : g.variables) if (!(need & bit(p)))
                require(winning.insert(g.index(need | bit(p))).second,
                        "Overlapping winning families");
        }
    }
    require(winning.size() == 1164, "Wrong exact winning complement");
    for (auto index : winning) {
        require(won(g.base | unrank(g, index), g.lines), "Nonwinning exclusion");
        coverage.set(index);
    }
    std::set<std::uint64_t> double_fours;
    for (std::size_t ai=0; ai<g.lines.size(); ++ai) {
        const auto& a=g.lines[ai];
        if ((a.mask&g.before) || count(a.mask&g.base)!=1) continue;
        for (std::size_t bi=ai+1; bi<g.lines.size(); ++bi) {
            const auto& b=g.lines[bi];
            if ((b.mask&g.before) || count(b.mask&g.base)!=1) continue;
            for (int ha:a.cells) if (!(g.base&bit(ha)))
                for (int hb:b.cells) if (!(g.base&bit(hb))) {
                    const Bits x=g.base|(a.mask&~bit(ha))|(b.mask&~bit(hb));
                    if (count(x)!=8 || won(x,g.lines)) continue;
                    require(ha!=hb && !(x&bit(ha)) && !(x&bit(hb)), "Bad double four");
                    double_fours.insert(g.index(x&~g.base));
                }
        }
    }
    require(double_fours.size()==18, "Wrong exact double-four exclusion");
    for (auto index:double_fours) {
        require(!winning.count(index), "Overlapping exclusions");
        coverage.set(index);
    }
    const std::uint64_t target = total-winning.size()-double_fours.size();
    require(target==153474966, "Wrong candidate domain size");

    std::array<Bits, 125> projected{};
    for (int p : g.variables) projected[p] = Bits(1) << g.rank[p];
    auto project = [&](Bits x) {
        Bits result = 0;
        while (x) {
            const int p = first(x);
            x &= x - 1;
            require(g.rank[p] >= 0, "Projection outside variables");
            result |= projected[p];
        }
        return result;
    };
    std::uint64_t covered = 0, feasible = 0, unsupported = 0;
    std::uint64_t conditions = 0, blocks = 0, active_blocks = 0, matchings = 0;
    auto started = std::chrono::steady_clock::now();
    Matching matcher;
    std::ofstream originals(argv[4], std::ios::binary);
    require(bool(originals), "Cannot write compact originals");
    originals.write("D5POOL1",8);
    for(int i=0;i<8;++i) originals.put(0);
    std::uint64_t retained=0;
    while (pool.consumed < pool.rows) {
        if (pool.consumed % 100 == 0 && std::chrono::duration<double>(
            std::chrono::steady_clock::now()-started).count() >= budget) break;
        const auto record = pool.next();
        const auto covered_before=covered;
        const auto hall = fivecube_hall::build(record.row.crossing, 5);
        if (hall.feasible) {
            ++feasible;
            conditions += hall.cuts.size();
            if (!hall.supported) ++unsupported;
            const Bits domain = g.variables_mask
                & ~(record.row.final_o | record.row.local | hall.mandatory);
            const Bits rank_domain = project(domain);
            std::vector<int> ds;
            for (int p : g.variables) if (domain & bit(p)) ds.push_back(g.rank[p]);
            std::vector<fivecube_hall::Cut> rank_cuts;
            for (const auto& cut : hall.cuts)
                rank_cuts.push_back({project(cut.cells), cut.allowance});
            const int n = ds.size();
            if (covered < target)
            for (int e = 4; e < n; ++e) for (int d = 3; d < e; ++d) {
                const Bits de = (Bits(1) << ds[d]) | (Bits(1) << ds[e]);
                const auto base = g.choose[ds[e]][5] + g.choose[ds[d]][4];
                for (int c = 2; c < d; ++c) {
                    const Bits cde = de | (Bits(1) << ds[c]);
                    const auto basec = base + g.choose[ds[c]][3];
                    for (int b = 1; b < c; ++b) {
                        ++blocks;
                        const int rb = ds[b];
                        const auto index = basec + g.choose[rb][2];
                        Bits allowed = rank_domain & ((Bits(1) << rb) - 1)
                            & ~coverage.window(index);
                        if (!allowed) continue;
                        ++active_blocks;
                        const Bits partial = cde | (Bits(1) << rb);
                        if (hall.supported) {
                            for (const auto& cut : rank_cuts) {
                                const int used = count(partial & cut.cells);
                                if (used > cut.allowance) { allowed = 0; break; }
                                if (used == cut.allowance) {
                                    allowed &= ~cut.cells;
                                    if (!allowed) break;
                                }
                            }
                        } else {
                            Bits actual = 0;
                            for (Bits a = partial; a; a &= a - 1)
                                actual |= bit(g.variables[first(a)]);
                            Bits remaining = allowed;
                            while (remaining) {
                                const int r = first(remaining);
                                remaining &= remaining - 1;
                                ++matchings;
                                if (!matcher.check(record.row, actual | bit(g.variables[r])))
                                    allowed &= ~(Bits(1) << r);
                            }
                        }
                        if (allowed) {
                            covered += count(allowed);
                            coverage.insert_window(index, allowed);
                        }
                    }
                }
            }
        }
        if (covered>covered_before) {
            originals.put(record.reply); originals.put(record.axis);
            for(auto mask:record.masks) for(int i=0;i<4;++i) originals.put((mask>>(8*i))&255);
            ++retained;
        }
        if (pool.consumed % 10000 == 0) {
            const double seconds = std::chrono::duration<double>(
                std::chrono::steady_clock::now() - started).count();
            std::cout << "UNION " << pool.consumed << '/' << pool.rows
                      << " covered=" << covered << '/' << target
                      << " missing=" << (target - covered)
                      << " seconds=" << seconds << std::endl;
        }
    }
    require(pool.consumed==pool.rows,"Full compaction scan required");
    pool.finish();
    originals.seekp(8);
    for(int i=0;i<8;++i) originals.put((retained>>(8*i))&255);
    originals.close(); require(bool(originals),"Compact archive write failed");
    std::uint64_t counted = 0;
    for (auto word : coverage.words) counted += std::popcount(word);
    require(counted == covered + winning.size() + double_fours.size(), "Coverage population mismatch");
    for (std::uint64_t i = total; i < coverage.words.size() * 64; ++i)
        require(!coverage.get(i), "Coverage bit outside domain");
    rusage usage;
    getrusage(RUSAGE_SELF,&usage);
    const double seconds=std::chrono::duration<double>(
        std::chrono::steady_clock::now()-started).count();
    // Incompleteness is UNKNOWN; this is never a source proof.
    std::ofstream out(argv[2]); require(bool(out), "Cannot write diagnostic report");
    out << "{\"scope\":\"candidate_left_mask_union\",\"complete_source\":false,\"candidate_only\":true,"
        << "\"coverage_complete\":" << (covered==target?"true":"false")
        << ",\"base_x\":[1,4,93],\"base_o\":[0,31,33,62,91,120,124]"
        << ",\"rows\":" << pool.rows << ",\"retained_rows\":" << retained << ",\"scanned_rows\":" << pool.consumed << ",\"total\":" << total
        << ",\"winning_exclusions\":" << winning.size()
        << ",\"double_four_exclusions\":" << double_fours.size()
        << ",\"covered\":" << covered << ",\"target\":" << target
        << ",\"missing\":" << target-covered << ",\"feasible_rows\":" << feasible
        << ",\"unsupported_rows\":" << unsupported << ",\"native_seconds\":" << seconds
        << ",\"peak_kib\":" << usage.ru_maxrss << ",\"sample_uncovered\":[";
    int samples=0;
    for (std::uint64_t i=0;i<total && samples<100;++i) if (!coverage.get(i)) {
        if (samples++) out << ',';
        out << i;
    }
    out << "]}\n"; out.close(); require(bool(out), "Report write failed");
    std::cout << "CANDIDATE UNION covered " << covered << '/' << target
              << "; missing=" << target-covered << "; seconds=" << seconds << std::endl;
    return 0;
} catch (const std::exception& error) {
    std::cerr << "Verification failed: " << error.what() << std::endl;
    return 1;
}
#endif
