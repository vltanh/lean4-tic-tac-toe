// Candidate coverage only: local games are checked by discovery admission and
// must be replayed by a future independent complete-source gate.
#define DEGREE5_UNION_NO_MAIN
#include "candidate_union.cpp"

int main(int argc, char** argv) try {
    require(argc == 4, "Usage: mark_tail TAIL_INDICES ORIGINAL_ROW_POOL REPORT");
    DegreeFiveGeometry g;
    std::ifstream input(argv[1], std::ios::binary);
    require(bool(input), "Cannot open candidate tail");
    unsigned char header[16];
    input.read(reinterpret_cast<char*>(header), 16);
    require(input.gcount() == 16 && std::string(reinterpret_cast<char*>(header),8)
            == std::string("D5TAIL1\0",8), "Invalid tail header");
    const auto total = d5_little(header+8,8);
    require(total && total <= g.choose[115][5], "Invalid tail count");
    std::vector<std::uint64_t> indices;
    std::vector<Bits> extras;
    std::vector<unsigned char> covered(total,0);
    for (std::uint64_t i=0; i<total; ++i) {
        unsigned char raw[8]; input.read(reinterpret_cast<char*>(raw),8);
        require(input.gcount()==8, "Truncated tail");
        const auto index=d5_little(raw,8);
        require(indices.empty() || indices.back()<index, "Tail must be sorted and unique");
        const Bits extra=unrank(g,index), x=g.base|extra;
        require(g.index(extra)==index && count(x)==8 && !won(x,g.lines), "Invalid tail root");
        Bits holes=0;
        for (const auto& line:g.lines)
            if (!(line.mask&g.before) && count(line.mask&x)==4) holes|=line.mask&~x;
        require(count(holes)<=1, "Double-four is outside candidate target");
        indices.push_back(index); extras.push_back(extra);
    }
    require(input.peek()==std::char_traits<char>::eof(), "Trailing tail data");
    DegreeFivePool pool(argv[2],g);
    Matching matching;
    std::uint64_t count_covered=0, feasible=0, fresh_matching=0;
    std::vector<std::uint64_t> gains;
    auto started=std::chrono::steady_clock::now();
    while (pool.consumed<pool.rows) {
        const auto record=pool.next();
        const auto hall=fivecube_hall::build(record.row.crossing,5);
        std::uint64_t gain=0;
        if (hall.feasible) {
            ++feasible;
            const Bits forbidden=record.row.final_o|record.row.local|hall.mandatory;
            for (std::uint64_t i=0; i<total; ++i) {
                if (covered[i] || (extras[i]&forbidden)) continue;
                bool accepted=true;
                if (hall.supported) {
                    for (const auto& cut:hall.cuts)
                        if (count(extras[i]&cut.cells)>cut.allowance) { accepted=false; break; }
                } else {
                    ++fresh_matching;
                    accepted=matching.check(record.row,extras[i]);
                }
                if (accepted) { covered[i]=1; ++gain; ++count_covered; }
            }
        }
        gains.push_back(gain);
    }
    pool.finish();
    std::uint64_t counted=0;
    for (auto item:covered) counted+=item;
    require(counted==count_covered, "Tail population mismatch");
    const double seconds=std::chrono::duration<double>(std::chrono::steady_clock::now()-started).count();
    std::ofstream out(argv[3]); require(bool(out),"Cannot write candidate union");
    out << "{\"candidate_only\":true,\"complete_source\":false,\"fresh_local_games_replayed\":false"
        << ",\"input_tail\":" << total << ",\"rows\":" << pool.rows
        << ",\"newly_matched\":" << count_covered << ",\"remaining\":" << total-count_covered
        << ",\"feasible_rows\":" << feasible << ",\"fresh_matchings\":" << fresh_matching
        << ",\"seconds\":" << seconds << ",\"row_gains\":[";
    for (std::size_t i=0;i<gains.size();++i) { if(i)out<<','; out<<gains[i]; }
    out << "],\"remaining_indices\":[";
    bool first_item=true;
    for (std::size_t i=0;i<indices.size();++i) if(!covered[i]) {
        if(!first_item)out<<','; first_item=false; out<<indices[i];
    }
    out << "]}\n"; out.close(); require(bool(out),"Candidate report write failed");
    std::cout << "CANDIDATE tail matched " << count_covered << '/' << total
              << "; remaining=" << total-count_covered << "; seconds=" << seconds << std::endl;
    return 0;
} catch(const std::exception& error) {
    std::cerr << "Candidate scan failed: " << error.what() << std::endl;
    return 1;
}
