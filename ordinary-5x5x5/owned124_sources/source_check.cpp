// Independent fixed-final-O7 matching replay. No discovery kernel is linked.
#define main published_bulk_checker_main
#include "bulk_verify/check.cpp"
#undef main

static std::uint32_t read_u32(std::istream& in) {
    std::uint32_t result=0;
    for(int b=0;b<4;b++) { const int c=in.get(); require(c!=EOF,"short coverage");
        result|=std::uint32_t(static_cast<unsigned char>(c))<<(8*b); }
    return result;
}

static int classify(Bits x, Bits o, const std::vector<Line>& lines) {
    std::set<Bits> holes; std::vector<Bits> tails;
    for(const auto& line:lines) {
        if(line.mask&o) continue;
        const int n=count(line.mask&x);
        if(n==5) return 1;
        if(n==4) holes.insert(line.mask&~x);
        if(n==3) tails.push_back(line.mask&~x);
    }
    require(holes.size()<=1,"multiple finishing holes");
    if(!holes.empty()) return 2;
    for(std::size_t a=0;a<tails.size();a++) for(std::size_t b=0;b<a;b++)
        if(tails[a]!=tails[b] && (tails[a]&tails[b])) return 3;
    return 0;
}

static int geometry_only(const std::string& ghost_arg, const char* output) {
    require(ghost_arg=="41" || ghost_arg=="83","geometry ghost");
    const int ghost=ghost_arg=="41"?41:83;
    const auto lines=board_lines();
    Bits base=0,o=0;
    for(int p:{1,120,124,ghost}) base|=bit(p);
    for(int p:{0,20,33,62,91,104,124-ghost}) o|=bit(p);
    require(!(base&o) && !won(base,lines) && !won(o,lines),"geometry frame");
    std::vector<int> variables;
    for(int p=0;p<125;p++) if(p!=4 && !((base|o)&bit(p))) variables.push_back(p);
    require(variables.size()==113,"geometry variables");
    std::vector<unsigned char> flags;
    std::array<std::uint64_t,4> counts{};
    for(int k=2;k<113;k++) for(int j=1;j<k;j++) for(int i=0;i<j;i++) {
        require(flags.size()==std::size_t(i+j*(j-1)/2+k*(k-1)*(k-2)/6),"geometry colex");
        const int kind=classify(base|bit(variables[i])|bit(variables[j])|bit(variables[k]),o,lines);
        flags.push_back(static_cast<unsigned char>(kind));counts[kind]++;
    }
    require(flags.size()==234136 && counts==std::array<std::uint64_t,4>{233764,1,371,0},"geometry exact census");
    std::ofstream out(output,std::ios::binary|std::ios::trunc);require(bool(out),"geometry output");
    out.write(reinterpret_cast<const char*>(flags.data()),flags.size());out.close();require(bool(out),"geometry output complete");
    std::cout<<"{\"complete_source\":false,\"certificate_replay\":false,\"ghost\":"<<ghost
      <<",\"raw_positions\":234136,\"safe_positions\":233764,\"current_fours\":371,\"X_wins\":1,\"quiet_forks\":0}\n";
    return 0;
}

int main(int argc, char** argv) try {
    require(argc==4,"usage: source_check normalized coverage native_flags");
    if(std::string(argv[1])=="--geometry-only") return geometry_only(argv[2],argv[3]);
    const auto lines=board_lines();
    std::ifstream in(argv[1]); require(bool(in),"normalized input");
    const int ghost=int(integer(in,83)); require(ghost==41 || ghost==83,"ghost");
    const int number=int(integer(in,233764)); require(number>0,"original count");
    Bits base=0,o=0;
    for(int p:{1,120,124,ghost}) base|=bit(p);
    for(int p:{0,20,33,62,91,104,124-ghost}) o|=bit(p);
    require(!(base&o) && !won(base,lines) && !won(o,lines),"exact fixed frame");
    std::vector<int> variables;
    for(int p=0;p<125;p++) if(p!=4 && !((base|o)&bit(p))) variables.push_back(p);
    require(variables.size()==113,"exact variable universe");
    std::vector<Row> rows; rows.reserve(number);
    for(int r=0;r<number;r++) {
        const int axis=int(integer(in,2));
        std::array<std::uint32_t,5> masks{};
        for(auto& mask:masks) mask=std::uint32_t(integer(in,(1U<<25)-1));
        Row row; row.final_o=o;
        std::array<int,125> layers{};
        for(int p=0;p<125;p++) {
            const std::array<int,3> xyz{p/25,p/5%5,p%5};
            layers[p]=xyz[axis]; int local=0;
            for(int a=0;a<3;a++) if(a!=axis) local=5*local+xyz[a];
            if(masks[layers[p]]&(1U<<local)) row.local|=bit(p);
        }
        require(!(row.local&(base|o)),"occupied fixed local support");
        for(const auto& line:lines) {
            if(line.mask&o) continue;
            bool planar=true;
            for(int p:line.cells) if(layers[p]!=layers[line.cells[0]]) planar=false;
            if(!planar) row.crossing.push_back(line.mask&~(base|o|row.local));
        }
        rows.push_back(std::move(row));
    }
    std::string trailing; require(!(in>>trailing),"trailing normalized input");
    std::ifstream binary(argv[2],std::ios::binary); require(bool(binary),"coverage input");
    constexpr int total=234136;
    std::vector<std::uint32_t> tokens(total);
    for(auto& token:tokens) token=read_u32(binary);
    require(binary.get()==EOF,"trailing coverage");
    std::vector<unsigned char> flags(total);
    std::array<std::uint64_t,4> counts{};
    std::set<std::uint32_t> used;
    Matching matching;
    std::uint64_t checked=0,hall_checked=0,unsupported=0;
    int index=0;
    for(int k=2;k<113;k++) for(int j=1;j<k;j++) for(int i=0;i<j;i++) {
        require(index==i+j*(j-1)/2+k*(k-1)*(k-2)/6,"colex enumeration");
        const Bits extra=bit(variables[i])|bit(variables[j])|bit(variables[k]);
        const int kind=classify(base|extra,o,lines);
        flags[index]=static_cast<unsigned char>(kind);counts[kind]++;
        const auto token=tokens[index++];
        if(kind!=0) { require(token==0,"token on excluded source state");continue; }
        require(token>0 && token<=rows.size(),"missing or invalid safe source token");
        auto& row=rows[token-1];
        require(!(extra&row.local),"actual variable X in local support");
        const bool valid=matching.check(row,extra);
        require(valid,"actual fresh matching failed at "+std::to_string(index-1));checked++;
        if(!row.hall_ready) { row.hall=fivecube_hall::build(row.crossing,3);row.hall_ready=true; }
        if(row.hall.supported) { require(row.hall.accepts(extra)==valid,"Hall/fresh disagreement");hall_checked++; }
        else unsupported++;
        used.insert(token);
    }
    require(index==total && counts==std::array<std::uint64_t,4>{233764,1,371,0},"exact complete census");
    require(checked==233764 && used.size()==rows.size(),"complete used originals and matchings");
    std::ofstream out(argv[3],std::ios::binary|std::ios::trunc);require(bool(out),"flag output");
    out.write(reinterpret_cast<const char*>(flags.data()),flags.size());out.close();require(bool(out),"complete flag output");
    std::cout<<"{\"complete_matching_gate\":true,\"ghost\":"<<ghost
      <<",\"raw_positions\":234136,\"safe_positions\":"<<checked
      <<",\"used_originals\":"<<used.size()<<",\"current_fours\":371,\"X_wins\":1,\"quiet_forks\":0"
      <<",\"fresh_actual_matchings\":"<<checked<<",\"Hall_comparisons\":"<<hall_checked
      <<",\"unsupported_Hall_matching_only\":"<<unsupported<<"}\n";
    return 0;
} catch(const std::exception& error) {
    std::cerr<<error.what()<<'\n';return 1;
}
