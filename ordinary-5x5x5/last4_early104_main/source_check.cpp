// Independent main100 H8 direct-certificate replay. Tokens select witnesses only.
#define main published_bulk_checker_main
#include "bulk_verify/check.cpp"
#undef main
#include <sys/resource.h>

static std::uint32_t read_u32(std::istream& in) {
    std::uint32_t value=0;
    for(int b=0;b<4;b++) {
        const int c=in.get(); require(c!=EOF,"short uint32 input");
        value|=std::uint32_t(static_cast<unsigned char>(c))<<(8*b);
    }
    return value;
}

static int classification(Bits x,Bits o,const std::vector<Line>& lines,int& hole) {
    std::set<int> holes; std::vector<Bits> tails; hole=-1;
    for(const auto& line:lines) {
        if(line.mask&o) continue;
        const int n=count(line.mask&x);
        if(n==5) return 1;
        if(n==4) {
            Bits rest=line.mask&~x;
            require(count(rest)==1,"four hole");
            for(int p:line.cells) if(rest&bit(p)) holes.insert(p);
        } else if(n==3) tails.push_back(line.mask&~x);
    }
    require(holes.size()<=1,"multiple current finishing holes");
    if(!holes.empty()) {hole=*holes.begin();return 2;}
    for(std::size_t i=0;i<tails.size();i++) for(std::size_t j=0;j<i;j++)
        if(tails[i]!=tails[j] && (tails[i]&tails[j])) return 3;
    return 0;
}

int main(int argc,char** argv) try {
    if(argc==4 && std::string(argv[1])=="--geometry") {
        const int ghost=std::stoi(argv[2]);
        require(ghost==63 || ghost==123,"geometry ghost");
        const auto lines=board_lines(); require(lines.size()==109,"109 lines");
        Bits base=0,before=0;
        for(int p:{0,1,4,104,ghost}) base|=bit(p);
        for(int p:{3,20,33,62,93,100,186-ghost}) before|=bit(p);
        std::vector<int> variables;
        for(int p=0;p<125;p++) if(!((base|before)&bit(p))) variables.push_back(p);
        require(variables.size()==113,"geometry variables");
        std::vector<unsigned char> flags;
        std::array<std::uint64_t,4> counts{};
        for(int k=2;k<113;k++) for(int j=1;j<k;j++) for(int i=0;i<j;i++) {
            int hole=-1;
            const int reason=classification(base|bit(variables[i])|bit(variables[j])|
                                             bit(variables[k]),before,lines,hole);
            flags.push_back(static_cast<unsigned char>(reason)); counts[reason]++;
        }
        require(flags.size()==234136 &&
                counts==std::array<std::uint64_t,4>{233416,2,712,6},"geometry census");
        std::ofstream out(argv[3],std::ios::binary|std::ios::trunc);
        require(bool(out),"geometry flags output");
        out.write(reinterpret_cast<const char*>(flags.data()),flags.size());
        out.close(); require(bool(out),"geometry flags complete");
        std::cout<<"{\"geometry_only\":true,\"complete_source\":false,\"ghost\":"<<ghost
                 <<",\"positions\":234136,\"quiet\":233416,\"fours\":712,\"forks\":6,\"wins\":2}\n";
        return 0;
    }
    require(argc==5,"usage: source_check normalized source.coverage late_indices native_flags");
    rlimit limit{512ULL<<20,512ULL<<20};
    require(setrlimit(RLIMIT_AS,&limit)==0,"address-space cap");
    const auto lines=board_lines(); require(lines.size()==109,"109 lines");
    std::ifstream in(argv[1]); require(bool(in),"normalized input");
    const int nx=int(integer(in,5)),no=int(integer(in,7));
    const int number=int(integer(in,200000));
    require(nx==5 && no==7,"frame dimensions");
    const Bits base=read_cells(in,nx),before=read_cells(in,no);
    Bits x63=0,o63=0,x123=0,o123=0;
    for(int p:{0,1,4,63,104})x63|=bit(p);
    for(int p:{3,20,33,62,93,100,123})o63|=bit(p);
    for(int p:{0,1,4,104,123})x123|=bit(p);
    for(int p:{3,20,33,62,63,93,100})o123|=bit(p);
    const int ghost=(base==x63&&before==o63)?63:123;
    require(((base==x63&&before==o63)||(base==x123&&before==o123))&&!(base&before),"exact H8 frame");
    require(!won(base,lines) && !won(before,lines),"nonterminal fixed frame");
    std::vector<int> variables;
    for(int p=0;p<125;p++) if(!((base|before)&bit(p))) variables.push_back(p);
    require(variables.size()==113,"113 variables");

    std::vector<Row> rows; std::vector<int> replies;
    rows.reserve(number); replies.reserve(number);
    for(int r=0;r<number;r++) {
        const int q=int(integer(in,124)),axis=int(integer(in,2));
        require(!((base|before)&bit(q)),"fixed reply occupied");
        std::array<std::uint32_t,5> masks{};
        for(auto& mask:masks) mask=std::uint32_t(integer(in,(1U<<25)-1));
        Row row; row.final_o=before|bit(q);
        std::array<int,125> layer{};
        for(int p=0;p<125;p++) {
            const std::array<int,3> xyz{p/25,p/5%5,p%5};
            layer[p]=xyz[axis]; int local=0;
            for(int a=0;a<3;a++) if(a!=axis) local=5*local+xyz[a];
            if(masks[layer[p]]&(1U<<local)) row.local|=bit(p);
        }
        require(!(row.local&(base|row.final_o)),"fixed mark in local support");
        for(const auto& line:lines) {
            if(line.mask&row.final_o) continue;
            bool planar=true;
            for(int p:line.cells) if(layer[p]!=layer[line.cells[0]]) planar=false;
            if(!planar) row.crossing.push_back(line.mask&~(base|row.final_o|row.local));
        }
        rows.push_back(std::move(row)); replies.push_back(q);
    }
    std::string trailing; require(!(in>>trailing),"trailing normalized input");

    constexpr int total=234136;
    std::ifstream binary(argv[2],std::ios::binary); require(bool(binary),"coverage input");
    std::vector<std::uint32_t> tokens(total);
    for(auto& token:tokens) token=read_u32(binary);
    require(binary.get()==EOF,"trailing coverage");
    std::ifstream late_input(argv[3]); require(bool(late_input),"late index input");
    const int late_count=int(integer(late_input,total-1));
    std::set<int> late;
    int previous=-1;
    for(int j=0;j<late_count;j++) {
        const int i=int(integer(late_input,total-1));
        require(i>previous,"late indices sorted/distinct"); previous=i; late.insert(i);
    }
    require(!(late_input>>trailing),"trailing late input");

    Matching matching;
    std::set<std::uint32_t> used;
    std::set<int> actual_late;
    std::array<std::uint64_t,4> counts{};
    std::vector<unsigned char> flags(total);
    std::uint64_t checked=0,hall_checked=0,unsupported=0,forced_checked=0,wins=0;
    int index=0;
    for(int k=2;k<113;k++) for(int j=1;j<k;j++) for(int i=0;i<j;i++) {
        require(index==i+j*(j-1)/2+k*(k-1)*(k-2)/6,"colex index");
        const Bits extra=bit(variables[i])|bit(variables[j])|bit(variables[k]);
        const Bits x=base|extra; int hole=-1;
        const int reason=classification(x,before,lines,hole);
        flags[index]=static_cast<unsigned char>(reason); counts[reason]++;
        const auto token=tokens[index];
        require((reason==1)==(index==55796||index==58307),"exact unreachable wins");
        if(reason==1){require(token==0xffffffffU&&!late.contains(index),"win token");wins++;index++;continue;}
        if(!token){require(late.contains(index),"unbound nonwinning zero at "+std::to_string(index));actual_late.insert(index);index++;continue;}
        require(!late.contains(index)&&token<=rows.size(),"direct token or late collision");
        auto& row=rows[token-1]; const int q=replies[token-1];
        require(!(x&row.final_o),"actual X occupies chosen O8");
        require(!(extra&row.local),"actual X in local support");
        if(reason==2){require(q==hole,"unique current four must be blocked");forced_checked++;}
        const bool valid=matching.check(row,extra); checked++;
        require(valid,"fresh direct matching failed at "+std::to_string(index));
        if(!row.hall_ready) {
            row.hall=fivecube_hall::build(row.crossing,3); row.hall_ready=true;
        }
        if(row.hall.supported) {
            require(row.hall.accepts(extra)==valid,"Hall/fresh-matching disagreement");
            hall_checked++;
        } else unsupported++;
        used.insert(token); index++;
    }
    require(index==total && counts==std::array<std::uint64_t,4>{233416,2,712,6},"full census");
    require(actual_late==late&&wins==2&&checked+late.size()==234134&&checked+late.size()+wins==total,"complete source domain");
    require(used.size()==rows.size(),"unused original allocation");
    std::ofstream flags_out(argv[4],std::ios::binary|std::ios::trunc);
    require(bool(flags_out),"flags output");
    flags_out.write(reinterpret_cast<const char*>(flags.data()),flags.size());
    flags_out.close(); require(bool(flags_out),"flags output complete");
    std::cout<<"{\"complete_direct_and_late_binding\":true,\"raw_positions\":"<<total
      <<",\"ghost\":"<<ghost<<",\"source_positions\":234134,\"direct_positions\":"<<checked
      <<",\"late_positions\":"<<late.size()<<",\"fresh_direct_matchings\":"<<checked
      <<",\"used_originals\":"<<used.size()<<",\"direct_forced_replies_checked\":"<<forced_checked
      <<",\"Hall_cross_checks\":"<<hall_checked<<",\"unsupported_Hall_matching_only\":"<<unsupported
      <<",\"quiet_positions\":233416,\"current_fours\":712,\"quiet_forks\":6,\"unreachable_wins\":2"
      <<",\"late_leaf_proof_delegated_to_Python\":true}\n";
    return 0;
} catch(const std::exception& error) {
    std::cerr<<error.what()<<'\n'; return 1;
}
