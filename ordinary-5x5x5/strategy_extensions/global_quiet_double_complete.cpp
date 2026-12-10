// Fresh actual-position replay for the complete double-interception family.
// Local Maker--Breaker games are checked independently by the Python gate.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

using Mask = __uint128_t;
static Mask bit(int p) { return Mask(1) << p; }
static int weight(Mask m) {
    return std::popcount(std::uint64_t(m)) + std::popcount(std::uint64_t(m >> 64));
}
static int first(Mask m) {
    auto low = std::uint64_t(m);
    return low ? std::countr_zero(low) : 64 + std::countr_zero(std::uint64_t(m >> 64));
}
static void require(bool ok, const char* message) {
    if (!ok) throw std::runtime_error(message);
}
static constexpr int TOTAL = 246905;
static const Mask BOARD = (Mask(1) << 125) - 1;
static const Mask BASE_X = bit(1) | bit(4) | bit(93) | bit(120);
static const Mask BASE_O = bit(0) | bit(31) | bit(33) | bit(62) | bit(91) | bit(124);

struct Line { Mask cells = 0; std::array<int,5> points{}; };
struct Row {
    int kind = 0, reply = -1, axis = -1;
    Mask occupied_o = 0, support = 0;
    std::vector<Mask> crossing;
};

static std::vector<Line> make_lines() {
    std::vector<Line> lines;
    for (int dx=-1; dx<=1; ++dx) for (int dy=-1; dy<=1; ++dy)
    for (int dz=-1; dz<=1; ++dz) {
        if ((dx ? dx : dy ? dy : dz) != 1) continue;
        for (int x=0; x<5; ++x) for (int y=0; y<5; ++y) for (int z=0; z<5; ++z) {
            if (x+4*dx<0 || x+4*dx>4 || y+4*dy<0 || y+4*dy>4 || z+4*dz<0 || z+4*dz>4)
                continue;
            Line line;
            for (int t=0; t<5; ++t) {
                int p=25*(x+t*dx)+5*(y+t*dy)+z+t*dz;
                line.points[t]=p; line.cells |= bit(p);
            }
            require(weight(line.cells)==5, "Malformed winning line");
            lines.push_back(line);
        }
    }
    require(lines.size()==109, "Wrong winning-line count");
    int live=0, stars=0;
    for (std::size_t i=0; i<lines.size(); ++i) {
        for (std::size_t j=0; j<i; ++j)
            require(weight(lines[i].cells & lines[j].cells)<=1, "Winning lines are not linear");
        if (!(lines[i].cells & BASE_O)) {
            ++live;
            int anchors=weight(lines[i].cells & BASE_X);
            require(anchors<=1, "Fixed anchors violate the safe domain");
            stars += anchors;
        }
    }
    require(live==68 && stars==14, "Wrong residual geometry");
    return lines;
}

static int coordinate(int p, int axis) {
    return axis==0 ? p/25 : axis==1 ? p/5%5 : p%5;
}

static std::vector<Row> read_rows(std::istream& in, const std::vector<Line>& lines) {
    std::string magic; int n=0, total=0;
    in >> magic >> n >> total;
    require(magic=="GLOBAL-QUIET-DOUBLE-V1" && n>0 && n<=10000 && total==TOTAL,
            "Bad normalized input header");
    std::vector<Row> rows;
    for (int r=0; r<n; ++r) {
        Row row;
        in >> row.kind >> row.reply;
        require(in && (row.kind==0 || row.kind==1) && row.reply>=0 && row.reply<125,
                "Invalid row kind or reply");
        require(!(bit(row.reply) & (BASE_X | BASE_O)), "Reply overlaps the fixed marks");
        row.occupied_o=BASE_O | bit(row.reply);
        if (row.kind==0) {
            std::array<std::uint32_t,5> masks{};
            in >> row.axis;
            require(row.axis>=0 && row.axis<3, "Invalid slicing axis");
            for (auto& m:masks) { in >> m; require(m<(1U<<25), "Invalid support mask"); }
            for (int p=0; p<125; ++p) {
                int c[3]={p/25,p/5%5,p%5}, other[2], k=0;
                for (int a=0; a<3; ++a) if (a!=row.axis) other[k++]=c[a];
                if (masks[c[row.axis]] >> (5*other[0]+other[1]) & 1U) row.support |= bit(p);
            }
            for (const auto& line:lines) {
                if (line.cells & row.occupied_o) continue;
                bool crosses=false;
                for (int p:line.points)
                    crosses |= coordinate(p,row.axis)!=coordinate(line.points[0],row.axis);
                if (crosses) row.crossing.push_back(line.cells);
                else require(weight(line.cells & row.support)>=2, "Insufficient planar target");
            }
        } else {
            int components=0; in >> components;
            require(components>0 && components<=63, "Invalid component count");
            std::vector<Mask> targets;
            for (int c=0; c<components; ++c) {
                int count=0; in >> count;
                require(count>0 && count<=109, "Invalid target count");
                Mask local=0;
                std::vector<Mask> seen;
                for (int t=0; t<count; ++t) {
                    int length=0; in >> length;
                    require(length>=2 && length<=5, "Invalid target size");
                    Mask target=0;
                    for (int j=0; j<length; ++j) {
                        int p=-1; in >> p;
                        require(p>=0 && p<125 && !(target & bit(p)), "Invalid target cell");
                        target |= bit(p);
                    }
                    require(std::find(seen.begin(),seen.end(),target)==seen.end(), "Repeated target");
                    seen.push_back(target);
                    int carriers=0;
                    for (const auto& line:lines) carriers += (target & line.cells)==target;
                    require(carriers==1, "A target has no unique full carrier");
                    local |= target; targets.push_back(target);
                }
                require(!(local & row.support), "Overlapping component supports");
                row.support |= local;
            }
            for (const auto& line:lines) {
                if (line.cells & row.occupied_o) continue;
                bool covered=false;
                for (Mask target:targets) covered |= (target & line.cells)==target;
                require(covered, "A literal row misses a live line");
            }
        }
        require(in && !(row.support & (BASE_X | row.occupied_o)), "Invalid occupied support");
        rows.push_back(row);
    }
    std::string extra; require(!(in >> extra), "Trailing normalized input");
    return rows;
}

static bool augment(int slot, const std::vector<Mask>& choices, std::array<int,125>& owner, Mask& seen) {
    Mask available=choices[slot];
    while (available) {
        int p=first(available); available &= ~bit(p);
        if (seen & bit(p)) continue;
        seen |= bit(p);
        if (owner[p]<0 || augment(owner[p],choices,owner,seen)) { owner[p]=slot; return true; }
    }
    return false;
}

static bool matching(const Row& row, Mask x) {
    Mask spare=BOARD & ~(x | row.occupied_o | row.support);
    std::vector<Mask> choices;
    for (Mask line:row.crossing) {
        Mask cells=line & spare;
        if (weight(cells)<2) return false;
        choices.push_back(cells); choices.push_back(cells);
    }
    std::array<int,125> owner; owner.fill(-1);
    for (std::size_t slot=0; slot<choices.size(); ++slot) {
        Mask seen=0;
        if (!augment(int(slot),choices,owner,seen)) return false;
    }
    // Replay the actual reservation witness.
    std::vector<int> counts(choices.size());
    for (int p=0; p<125; ++p) if (owner[p]>=0) {
        require(choices[owner[p]] & bit(p), "Invalid matching witness"); ++counts[owner[p]];
    }
    return std::all_of(counts.begin(),counts.end(),[](int n){return n==1;});
}

static std::uint32_t token(std::istream& in) {
    unsigned char b[4]{};
    in.read(reinterpret_cast<char*>(b),4);
    require(bool(in), "Truncated coverage instructions");
    return std::uint32_t(b[0]) | std::uint32_t(b[1])<<8 | std::uint32_t(b[2])<<16 | std::uint32_t(b[3])<<24;
}

int main(int argc, char** argv) {
    try {
        require(argc==3, "Expected normalized rows and coverage paths");
        auto lines=make_lines();
        std::ifstream input(argv[1]); require(bool(input), "Cannot open normalized rows");
        auto rows=read_rows(input,lines);
        std::ifstream coverage(argv[2],std::ios::binary); require(bool(coverage), "Cannot open coverage");
        std::vector<int> variables;
        for (int p=0; p<125; ++p) if (!(bit(p)&(BASE_X|BASE_O))) variables.push_back(p);
        require(variables.size()==115, "Wrong free-variable count");
        std::vector<bool> used(rows.size());
        unsigned checked=0, forced=0, slice_positions=0, literal_positions=0;
        for (int z=2; z<115; ++z) for (int y=1; y<z; ++y) for (int a=0; a<y; ++a) {
            require(checked==unsigned(a+y*(y-1)/2+z*(z-1)*(z-2)/6), "Wrong colex index");
            Mask x=BASE_X | bit(variables[a]) | bit(variables[y]) | bit(variables[z]);
            auto index=token(coverage);
            require(index>=1 && index<=rows.size(), "Missing or invalid coverage instruction");
            const Row& row=rows[index-1]; used[index-1]=true;
            require(!(x & (row.occupied_o | row.support)), "Actual X hits the reply or reserved support");
            int fours=0;
            for (const auto& line:lines) if (!(line.cells & BASE_O)) {
                int marks=weight(line.cells & x);
                require(marks<5, "The actual root is already won by X");
                if (marks==4) {
                    ++fours;
                    require((line.cells & ~x)==bit(row.reply), "The reply misses a forced hole");
                }
            }
            require(fours<=1, "Unexpected multiple-four root");
            forced += fours;
            if (row.kind==0) { require(matching(row,x), "Fresh actual-position matching failed"); ++slice_positions; }
            else ++literal_positions;
            ++checked;
        }
        require(checked==TOTAL && forced==56, "Incomplete domain or wrong forced-root count");
        char extra; require(!coverage.get(extra), "Trailing coverage bytes");
        require(std::all_of(used.begin(),used.end(),[](bool x){return x;}), "Unused archived row");
        std::cout << "{\"actual_positions\":" << checked << ",\"forced_roots\":" << forced
                  << ",\"quiet_roots\":" << checked-forced << ",\"slice_positions\":" << slice_positions
                  << ",\"literal_positions\":" << literal_positions << ",\"used_rows\":" << rows.size() << "}\n";
    } catch (const std::exception& e) {
        std::cerr << e.what() << '\n'; return 1;
    }
}
