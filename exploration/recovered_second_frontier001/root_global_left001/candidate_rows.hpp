// Read original masks; independently regenerate the degree-five geometry.
#include "../../../ordinary-5x5x5/normal_universal/hall.hpp"
#define main degree5_unused_public_bulk_main
#include "../../../ordinary-5x5x5/bulk_verify/check.cpp"
#undef main
#include <sys/resource.h>

static std::uint64_t d5_little(const unsigned char* p, int n) {
    std::uint64_t value = 0;
    for (int i = 0; i < n; ++i) value |= std::uint64_t(p[i]) << (8 * i);
    return value;
}

struct DegreeFiveGeometry {
    const std::vector<Line> lines = board_lines();
    const Bits board = (Bits(1) << 125) - 1;
    Bits base = bit(1) | bit(4) | bit(93), before = 0, variables_mask = 0;
    std::vector<int> variables;
    std::array<int,125> rank{};
    std::uint64_t choose[126][6]{};

    DegreeFiveGeometry() {
        for (int p : {0,31,33,62,91,120,124}) before |= bit(p);
        variables_mask = board & ~(base | before);
        rank.fill(-1);
        for (int p = 0; p < 125; ++p) if (variables_mask & bit(p)) {
            rank[p] = int(variables.size()); variables.push_back(p);
        }
        require(variables.size() == 115, "Wrong variable universe");
        for (int n = 0; n < 126; ++n) {
            choose[n][0] = 1;
            for (int k = 1; k <= 5; ++k)
                choose[n][k] = (n && k <= n) ? choose[n-1][k-1] + choose[n-1][k] : 0;
        }
        require(choose[115][5] == 153476148, "Wrong degree-five domain size");
    }

    std::uint64_t index(Bits extra) const {
        std::uint64_t result = 0; int k = 0;
        while (extra) {
            int p = first(extra); extra &= extra - 1;
            require(rank[p] >= 0 && k < 5, "Cell outside degree-five domain");
            result += choose[rank[p]][++k];
        }
        require(k == 5, "Wrong extra-mark count"); return result;
    }
};

struct DegreeFiveRecord {
    Row row;
    int reply = -1, axis = -1;
    std::array<std::uint32_t,5> masks{};
};

class DegreeFivePool {
    std::ifstream input;
    const DegreeFiveGeometry& geometry;
public:
    std::uint64_t rows = 0, consumed = 0;
    DegreeFivePool(const char* filename, const DegreeFiveGeometry& g)
        : input(filename, std::ios::binary), geometry(g) {
        require(bool(input), "Cannot read pool");
        unsigned char header[16]; input.read(reinterpret_cast<char*>(header),16);
        require(input.gcount()==16 && std::string(reinterpret_cast<char*>(header),8)==std::string("D5POOL1\0",8), "Bad pool header");
        rows = d5_little(header+8,8);
        require(rows && rows <= 5000000, "Bad pool count");
    }

    DegreeFiveRecord next() {
        require(consumed < rows, "Read past pool");
        unsigned char record[22]; input.read(reinterpret_cast<char*>(record),22);
        require(input.gcount()==22, "Truncated pool"); ++consumed;
        DegreeFiveRecord result; result.reply=record[0]; result.axis=record[1];
        require(result.reply<125 && result.axis<3, "Bad pool record");
        for (int i=0;i<5;++i) {
            result.masks[i]=d5_little(record+2+4*i,4);
            require(result.masks[i]<(1U<<25), "Mask outside plane");
        }
        auto& row=result.row;
        row.final_o=geometry.before | bit(result.reply);
        require(count(row.final_o)==8 && !(row.final_o&geometry.base), "Occupied O reply");
        require(!won(row.final_o,geometry.lines), "Unexpected ordinary winning O reply");
        std::array<int,125> layer{};
        for (int p=0;p<125;++p) {
            const std::array<int,3> xyz{p/25,p/5%5,p%5}; int local=0;
            for (int a=0;a<3;++a) if (a!=result.axis) local=5*local+xyz[a];
            layer[p]=xyz[result.axis];
            if (result.masks[layer[p]]&(1U<<local)) row.local|=bit(p);
        }
        require(!(row.local&(geometry.base|row.final_o)), "Occupied local support");
        for (const auto& line:geometry.lines) {
            if (line.mask&row.final_o) continue;
            bool planar=true;
            for (int p:line.cells) if (layer[p]!=layer[line.cells[0]]) planar=false;
            if (!planar) row.crossing.push_back(line.mask & ~(geometry.base|row.final_o|row.local));
        }
        return result;
    }

    void finish() {
        require(consumed==rows, "Incomplete pool scan");
        require(input.peek()==std::char_traits<char>::eof(), "Trailing pool data");
    }
};
