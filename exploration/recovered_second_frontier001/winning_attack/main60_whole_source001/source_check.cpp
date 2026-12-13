// Independent complete main60 matching replay. No discovery kernel or saved matching truth.
#define main published_bulk_checker_main
#include "bulk_verify/check.cpp"
#undef main
#include <map>

constexpr int total=7160245;
static std::uint32_t read_u32(std::istream& in) {
    std::uint32_t result=0;
    for(int b=0;b<4;b++){const int c=in.get();require(c!=EOF,"short coverage");
        result|=std::uint32_t(static_cast<unsigned char>(c))<<(8*b);}
    return result;
}
static int classify(Bits x,Bits o,const std::vector<Line>& lines,int& hole){
    std::set<int> holes;std::vector<Bits> tails;hole=-1;
    for(const auto& line:lines){
        if(line.mask&o)continue;
        const int n=count(line.mask&x);
        if(n==5)return 1;
        if(n==4){const Bits b=line.mask&~x;require(count(b)==1,"unique cell");
            for(int p:line.cells)if(b&bit(p))holes.insert(p);}
        else if(n==3)tails.push_back(line.mask&~x);
    }
    require(holes.size()<=1,"multiple finishing holes");
    if(!holes.empty()){hole=*holes.begin();return 2;}
    for(std::size_t i=0;i<tails.size();i++)for(std::size_t j=0;j<i;j++)
        if(tails[i]!=tails[j]&&(tails[i]&tails[j]))return 3;
    return 0;
}
int main(int argc,char** argv) try {
    require(argc==4,"usage: check normalized coverage flags; or check --geometry-only unused flags");
    const bool geometry=std::string(argv[1])=="--geometry-only";
    const auto lines=board_lines();Bits base=0,before=0;
    for(int p:{0,1,120})base|=bit(p);
    for(int p:{4,31,33,60,62,91})before|=bit(p);
    require(!(base&before)&&!won(base,lines),"frame");
    std::vector<int> variables;
    for(int p=0;p<125;p++)if(!((base|before)&bit(p)))variables.push_back(p);
    require(variables.size()==116,"variables");
    std::vector<Row> rows;std::vector<int> replies;
    std::map<int,int> late;
    std::vector<std::uint32_t> tokens(total,0);
    if(!geometry){
        std::ifstream in(argv[1]);require(bool(in),"normalized input");
        const int number=int(integer(in,total)),later=int(integer(in,total));
        require(number+later>0,"empty source");rows.reserve(number);replies.reserve(number);
        for(int r=0;r<number;r++){
            const int q=int(integer(in,124)),axis=int(integer(in,2));
            require(!((base|before)&bit(q)),"occupied original reply");
            std::array<std::uint32_t,5> masks{};
            for(auto& m:masks)m=std::uint32_t(integer(in,(1U<<25)-1));
            Row row;row.final_o=before|bit(q);std::array<int,125> layer{};
            for(int p=0;p<125;p++){
                const std::array<int,3> xyz{p/25,p/5%5,p%5};layer[p]=xyz[axis];int local=0;
                for(int a=0;a<3;a++)if(a!=axis)local=5*local+xyz[a];
                if(masks[layer[p]]&(1U<<local))row.local|=bit(p);
            }
            require(!(row.local&(base|row.final_o)),"occupied fixed local support");
            for(const auto& line:lines){
                if(line.mask&row.final_o)continue;bool planar=true;
                for(int p:line.cells)if(layer[p]!=layer[line.cells[0]])planar=false;
                if(!planar)row.crossing.push_back(line.mask&~(base|row.final_o|row.local));
            }
            rows.push_back(std::move(row));replies.push_back(q);
        }
        for(int i=0;i<later;i++){
            const int index=int(integer(in,total-1)),q=int(integer(in,124));
            require(late.emplace(index,q).second,"duplicate late index");
        }
        std::string trailing;require(!(in>>trailing),"trailing normalized data");
        std::ifstream inbits(argv[2],std::ios::binary);require(bool(inbits),"coverage input");
        for(auto& token:tokens)token=read_u32(inbits);
        require(inbits.get()==EOF,"trailing coverage");
    }
    std::vector<unsigned char> flags(total);std::array<std::uint64_t,4> counts{};
    std::set<int> wins,seen_late;std::set<std::uint32_t> used;
    Matching matching;std::uint64_t checked=0,forced=0;
    int index=0;
    for(int l=3;l<116;l++)for(int k=2;k<l;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++){
        require(index==i+j*(j-1)/2+k*(k-1)*(k-2)/6+l*(l-1)*(l-2)*(l-3)/24,"colex enumeration");
        const Bits extra=bit(variables[i])|bit(variables[j])|bit(variables[k])|bit(variables[l]);
        const Bits x=base|extra;int hole=-1;const int kind=classify(x,before,lines,hole);
        flags[index]=static_cast<unsigned char>(kind);counts[kind]++;
        if(kind==1)wins.insert(index);
        if(geometry){index++;continue;}
        const auto token=tokens[index];
        if(kind==1){require(token==0&&!late.count(index),"response on excluded X win");index++;continue;}
        int q;
        if(late.count(index)){
            require(token==0,"late state also has a direct token");q=late.at(index);seen_late.insert(index);
        }else{
            require(token>0&&token<=rows.size(),"missing or invalid direct token");q=replies[token-1];
        }
        require(!((x|before)&bit(q)),"occupied actual reply");
        if(kind==2){require(q==hole,"nonforced actual reply");forced++;}
        if(token){
            auto& row=rows[token-1];require(!(extra&(row.local|row.final_o)),"actual occupied support or reply");
            const bool valid=matching.check(row,extra);
            require(valid,"fresh matching failed at "+std::to_string(index));checked++;
            used.insert(token);
        }
        index++;
    }
    require(index==total&&counts==std::array<std::uint64_t,4>{7154957,11,5223,54},"exact census");
    require(wins==std::set<int>{2623,3377,6479,2266403,2376494,2845283,2973187,3380219,5337058,5546245,7160244},"exact genuine wins");
    if(!geometry){
        require(checked+seen_late.size()==7160234&&seen_late.size()==late.size(),"complete nonwin partition");
        require(used.size()==rows.size()&&forced==5223,"complete used originals and forced replies");
    }
    std::ofstream out(argv[3],std::ios::binary|std::ios::trunc);require(bool(out),"flag output");
    out.write(reinterpret_cast<const char*>(flags.data()),flags.size());out.close();require(bool(out),"complete flag output");
    std::cout<<"{\"complete_matching_binding_gate\":"<<(geometry?"false":"true")
      <<",\"geometry_only\":"<<(geometry?"true":"false")
      <<",\"raw_positions\":7160245,\"nonwinning_positions\":7160234,\"quiet_positions\":7154957"
      <<",\"current_fours\":5223,\"quiet_forks\":54,\"excluded_X_wins\":11"
      <<",\"direct_positions\":"<<checked<<",\"late_positions\":"<<seen_late.size()
      <<",\"used_originals\":"<<used.size()<<",\"fresh_actual_matchings\":"<<checked
      <<",\"forced_replies_checked\":"<<forced<<",\"saved_matching_truth_used\":false}\n";
    return 0;
}catch(const std::exception& e){std::cerr<<e.what()<<'\n';return 1;}
