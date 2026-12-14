// Independent all-positive pure-core replay. Zero safe states remain unproved.
// This checker makes no whole-family completion claim.
#define main published_bulk_checker_main
#include "../../../../ordinary-5x5x5/bulk_verify/check.cpp"
#undef main
#include <sys/resource.h>

static int kind(Bits x, Bits o, const std::vector<Line>& lines) {
    bool four=false;
    std::vector<Bits> tails;
    for(const auto& line:lines) {
        if(line.mask&o) continue;
        const int n=count(line.mask&x);
        if(n==5) return 1;
        if(n==4) four=true;
        if(n==3) tails.push_back(line.mask&~x);
    }
    if(four) return 2;
    for(std::size_t i=0;i<tails.size();i++) for(std::size_t j=0;j<i;j++)
        if(tails[i]!=tails[j] && (tails[i]&tails[j])) return 3;
    return 0;
}

int main(int argc,char** argv) try {
    require(argc==3,"usage: core_check normalized_input coverage");
    const int ghost=83;
    rlimit limit{512ULL<<20,512ULL<<20};
    require(setrlimit(RLIMIT_AS,&limit)==0,"memory cap");
    const auto lines=board_lines();
    std::ifstream input(argv[1]);require(bool(input),"input open");
    const int nx=int(integer(input,7)),no=int(integer(input,7));
    const int number=int(integer(input,200000));
    require(nx==4 && no==7 && number>0,"normalized source dimensions");
    const Bits base=read_cells(input,nx),o=read_cells(input,no);
    Bits expected_x=0,expected_o=0;
    for(int p:{0,1,91,ghost})expected_x|=bit(p);
    for(int p:{4,20,33,43,62,104})expected_o|=bit(p);
    expected_o|=bit(ghost==41?83:41);
    require(base==expected_x && o==expected_o && !(base&o),"exact source frame");
    std::vector<int> variables;
    for(int p=0;p<125;p++)if(!((base|o)&bit(p)))variables.push_back(p);
    require(variables.size()==114,"variable domain");
    std::vector<Row> rows;
    for(int r=0;r<number;r++) {
        const int axis=int(integer(input,2));
        std::array<std::uint32_t,5> masks{};
        for(auto& mask:masks)mask=std::uint32_t(integer(input,(1U<<25)-1));
        Row row;row.final_o=o;std::array<int,125> layer{};
        for(int p=0;p<125;p++) {
            const std::array<int,3> xyz{p/25,p/5%5,p%5};
            layer[p]=xyz[axis];int local=0;
            for(int a=0;a<3;a++)if(a!=axis)local=5*local+xyz[a];
            if(masks[layer[p]]&(1U<<local))row.local|=bit(p);
        }
        require(!(row.local&(base|o)),"fixed marks in local support");
        for(const auto& line:lines) {
            if(line.mask&o)continue;
            bool planar=true;
            for(int p:line.cells)if(layer[p]!=layer[line.cells[0]])planar=false;
            if(!planar)row.crossing.push_back(line.mask&~(base|o|row.local));
        }
        rows.push_back(std::move(row));
    }
    std::string extra;require(!(input>>extra),"trailing normalized input");
    constexpr int total=240464;
    std::ifstream binary(argv[2],std::ios::binary);require(bool(binary),"coverage open");
    std::vector<std::uint32_t> coverage(total);
    for(auto& token:coverage) {
        token=0;
        for(int byte=0;byte<4;byte++) {
            const int c=binary.get();require(c!=EOF,"short coverage");
            token|=std::uint32_t(static_cast<unsigned char>(c))<<(8*byte);
        }
    }
    require(binary.get()==EOF,"trailing coverage bytes");
    Matching matching;
    std::set<std::uint32_t> used;
    std::array<std::uint64_t,4> counts{};
    std::uint64_t fresh=0,hall_checks=0,unsupported=0,missing=0;
    int index=0;
    for(int k=2;k<114;k++) for(int j=1;j<k;j++) for(int i=0;i<j;i++) {
        require(index==i+j*(j-1)/2+k*(k-1)*(k-2)/6,"colex order");
        const Bits removed=bit(variables[i])|bit(variables[j])|bit(variables[k]);
        const int reason=kind(base|removed,o,lines);
        counts[reason]++;
        const auto token=coverage[index++];
        if(reason) {
            require(token==0,"invalid exact excluded state");continue;
        }
        if(!token){missing++;continue;}
        require(token>0 && token<=rows.size(),"safe state missing original allocation");
        auto& row=rows[token-1];
        require(!(removed&row.local),"actual X in local support");
        const bool actual=matching.check(row,removed);fresh++;
        require(actual,"fresh actual crossing matching failed at index "+std::to_string(index-1));
        if(!row.hall_ready) {
            row.hall=fivecube_hall::build(row.crossing,3);row.hall_ready=true;
        }
        if(row.hall.supported) {
            require(row.hall.accepts(removed)==actual,"fresh Hall/matching disagreement");hall_checks++;
        } else unsupported++;
        used.insert(token);
    }
    const std::uint64_t required=ghost==41?239738:239750;
    require(index==total && fresh+missing==required && counts[0]==required,"safe domain count");
    require(counts[1]==2 && counts[2]==706 && counts[3]==(ghost==41?18:6),"exact exclusion census");
    require(used.size()==rows.size(),"unused exported original allocation");
    std::cout<<"{\"complete_subset\":true,\"whole_source_complete\":false,\"ghost\":"<<ghost
      <<",\"raw_positions\":"<<total<<",\"safe_positions\":"<<required
      <<",\"fresh_actual_matchings\":"<<fresh<<",\"unproved_safe_zeros\":"<<missing
      <<",\"Hall_agreement_checks\":"<<hall_checks<<",\"unsupported_Hall_matching_only\":"<<unsupported
      <<",\"X_wins\":"<<counts[1]<<",\"current_fours\":"<<counts[2]<<",\"quiet_forks\":"<<counts[3]
      <<",\"used_originals\":"<<used.size()<<"}\n";
    return 0;
} catch(const std::exception& e) {std::cerr<<e.what()<<'\n';return 1;}
