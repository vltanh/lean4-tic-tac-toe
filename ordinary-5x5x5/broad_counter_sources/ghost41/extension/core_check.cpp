// Independent direct-core replay and complete one-response child census.
// No discovery kernel, saved flags, saved matching, or projected seed is used.
#define main published_bulk_checker_main
#include "../../../../ordinary-5x5x5/bulk_verify/check.cpp"
#undef main
#include <sys/resource.h>

static int classify_state(Bits x, Bits o, const std::vector<Line>& lines) {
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

static std::uint32_t read_u32(std::istream& in) {
    std::uint32_t value=0;
    for(int b=0;b<4;b++) {
        const int c=in.get();require(c!=EOF,"short uint32 input");
        value|=std::uint32_t(static_cast<unsigned char>(c))<<(8*b);
    }
    return value;
}

static void write_u32(std::ostream& out,std::uint32_t value) {
    for(int b=0;b<4;b++)out.put(char((value>>(8*b))&255));
}

struct Choice {
    std::uint32_t quartet,seed,parent,token;
};

int main(int argc,char** argv) try {
    require(argc==5,"usage: core_check normalized core.coverage hard_indices choices.bin");
    rlimit limit{512ULL<<20,512ULL<<20};
    require(setrlimit(RLIMIT_AS,&limit)==0,"memory cap");
    const auto lines=board_lines();
    require(lines.size()==109,"line count");
    std::ifstream input(argv[1]);require(bool(input),"normalized input open");
    const int nx=int(integer(input,7)),no=int(integer(input,7));
    const int number=int(integer(input,200000));
    require(nx==4 && no==7 && number>0,"source dimensions");
    const Bits base=read_cells(input,nx),o=read_cells(input,no);
    Bits expected_x=0,expected_o=0;
    for(int p:{0,1,41,91})expected_x|=bit(p);
    for(int p:{4,20,33,43,62,83,104})expected_o|=bit(p);
    require(base==expected_x && o==expected_o && !(base&o),"exact frame");
    std::vector<int> variables;
    for(int p=0;p<125;p++)if(!((base|o)&bit(p)))variables.push_back(p);
    require(variables.size()==114,"variables");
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
    constexpr int total=240464,quartets=6672876;
    constexpr std::uint32_t absent=std::numeric_limits<std::uint32_t>::max();
    std::ifstream binary(argv[2],std::ios::binary);require(bool(binary),"core open");
    std::vector<std::uint32_t> coverage(total);
    for(auto& token:coverage)token=read_u32(binary);
    require(binary.get()==EOF,"trailing core bytes");
    std::ifstream hi(argv[3]);require(bool(hi),"hard list open");
    const int nhard=int(integer(hi,quartets));
    std::set<std::uint32_t> expected_hard;
    int previous=-1;
    for(int z=0;z<nhard;z++) {
        const int q=int(integer(hi,quartets-1));
        require(q>previous,"hard list sorted/distinct");previous=q;expected_hard.insert(q);
    }
    require(!(hi>>extra),"trailing hard list");
    Matching matching;
    std::set<std::uint32_t> used;
    std::array<std::uint64_t,4> counts{};
    std::vector<unsigned char> flags(total);
    std::vector<std::uint32_t> arrivals(total);
    std::uint64_t fresh=0,hall_checks=0,unsupported=0,gaps=0;
    int index=0;
    for(int k=2;k<114;k++) for(int j=1;j<k;j++) for(int i=0;i<j;i++) {
        require(index==i+j*(j-1)/2+k*(k-1)*(k-2)/6,"colex triple order");
        const Bits removed=bit(variables[i])|bit(variables[j])|bit(variables[k]);
        const int reason=classify_state(base|removed,o,lines);
        flags[index]=reason;counts[reason]++;
        const auto token=coverage[index++];
        if(reason) {require(token==0,"nonzero exact exclusion");continue;}
        if(!token){gaps++;continue;}
        require(token<=rows.size(),"core token bound");
        auto& row=rows[token-1];
        require(!(removed&row.local),"actual X in local support");
        const bool actual=matching.check(row,removed);fresh++;
        require(actual,"fresh core matching failed at index "+std::to_string(index-1));
        if(!row.hall_ready) {
            row.hall=fivecube_hall::build(row.crossing,3);row.hall_ready=true;
        }
        if(row.hall.supported) {
            require(row.hall.accepts(removed)==actual,"Hall/matching disagreement");hall_checks++;
        } else unsupported++;
        used.insert(token);
    }
    require(index==total && fresh+gaps==239738 && counts[0]==239738,"safe domain");
    require(counts[1]==2 && counts[2]==706 && counts[3]==18,"exclusion census");
    require(used.size()==rows.size(),"unused original");
    std::array<std::uint32_t,114> c2{},c3{},c4{};
    for(int i=0;i<114;i++) {
        c2[i]=i*(i-1)/2;c3[i]=i*(i-1)*(i-2)/6;
        c4[i]=std::uint64_t(i)*(i-1)*(i-2)*(i-3)/24;
    }
    std::vector<Choice> choices;
    std::set<std::uint32_t> actual_hard;
    std::uint64_t ordered=0,projected_ordered=0,hard_ordered=0,projected=0,enumerated=0;
    for(int l=3;l<114;l++)for(int k=2;k<l;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++) {
        const auto quartet=std::uint32_t(i+c2[j]+c3[k]+c4[l]);
        require(quartet==enumerated++,"colex quartet order");
        const std::array<std::uint32_t,4> parents{j+c2[k]+c3[l],i+c2[k]+c3[l],
                                                i+c2[j]+c3[l],i+c2[j]+c3[k]};
        std::uint32_t seed=absent,token=absent,representative=absent;
        int open=0;
        for(auto p:parents) {
            if(!flags[p] && !coverage[p]) {open++;arrivals[p]++;representative=std::min(representative,p);}
            if(coverage[p] && (coverage[p]<token || (coverage[p]==token && p<seed))) {
                token=coverage[p];seed=p;
            }
        }
        if(!open)continue;
        const Bits x=base|bit(variables[i])|bit(variables[j])|bit(variables[k])|bit(variables[l]);
        for(const auto& line:lines)require((line.mask&x)!=line.mask,"winning actual X8");
        ordered+=open;
        if(seed==absent) {
            require(expected_hard.contains(quartet),"unbound actual H8 quartet");
            actual_hard.insert(quartet);hard_ordered+=open;
        } else {
            require(!flags[seed] && coverage[seed]==token,"nonpure seed");
            projected++;projected_ordered+=open;
        }
        choices.push_back({quartet,seed,representative,token});
    }
    require(enumerated==quartets && ordered==gaps*111,"complete response count");
    require(actual_hard==expected_hard,"exact hard domain");
    for(int p=0;p<total;p++)require(arrivals[p]==(!flags[p]&&!coverage[p]?111:0),"parent child domain");
    std::sort(choices.begin(),choices.end(),[](const Choice& a,const Choice& b) {
        return a.token!=b.token?a.token<b.token:a.quartet<b.quartet;
    });
    std::ofstream output(argv[4],std::ios::binary|std::ios::trunc);require(bool(output),"choices output");
    for(const auto& choice:choices) {
        write_u32(output,choice.quartet);write_u32(output,choice.seed);write_u32(output,choice.parent);
    }
    output.close();require(bool(output),"choices write complete");
    std::cout<<"{\"direct_core_complete\":true,\"binding_geometry_complete\":true,\"ghost\":41"
      <<",\"raw_positions\":"<<total<<",\"safe_positions\":239738,\"direct_pure_positions\":"<<fresh
      <<",\"extension_roots\":"<<gaps<<",\"fresh_actual_matchings\":"<<fresh
      <<",\"Hall_agreement_checks\":"<<hall_checks<<",\"unsupported_Hall_matching_only\":"<<unsupported
      <<",\"X_wins\":"<<counts[1]<<",\"current_fours\":"<<counts[2]<<",\"quiet_forks\":"<<counts[3]
      <<",\"used_originals\":"<<used.size()<<",\"all_quartets_enumerated\":"<<enumerated
      <<",\"ordered_X8_bindings\":"<<ordered<<",\"unique_X8_callbacks\":"<<choices.size()
      <<",\"projected_unique_quartets\":"<<projected<<",\"literal_unique_quartets\":"<<actual_hard.size()
      <<",\"projected_ordered_bindings\":"<<projected_ordered<<",\"literal_ordered_bindings\":"<<hard_ordered
      <<",\"no_projected_seed_used\":true,\"excluded\":[";
    bool first_excluded=true;
    for(int p=0;p<total;p++)if(flags[p]) {
        if(!first_excluded)std::cout<<',';first_excluded=false;
        std::cout<<'['<<p<<','<<int(flags[p])<<']';
    }
    std::cout<<"]}\n";
    return 0;
} catch(const std::exception& e) {std::cerr<<e.what()<<'\n';return 1;}
