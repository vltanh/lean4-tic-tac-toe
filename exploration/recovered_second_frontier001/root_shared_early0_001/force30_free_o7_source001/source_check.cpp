// Independent force30 H7 matching and H6 interfaces. No saved matching truth.
#define main published_bulk_checker_main
#include "bulk_verify/check.cpp"
#undef main
#include <map>

constexpr int total=6441;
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
    const bool selecting=argc==6&&std::string(argv[1])=="--select";
    require(argc==(selecting?6:5),"usage: check [--select] normalized coverage flags multiplicity");
    const int shift=selecting?1:0;
    const bool geometry=std::string(argv[1])=="--geometry-only";
    const auto lines=board_lines();Bits base=0,before=0;
    for(int p:{0,1,60,90,120})base|=bit(p);
    for(int p:{4,30,31,33,62,91})before|=bit(p);
    require(!(base&before)&&!won(base,lines),"frame");
    std::vector<int> variables;
    for(int p=0;p<125;p++)if(!((base|before)&bit(p)))variables.push_back(p);
    require(variables.size()==114,"variables");
    std::vector<Row> rows;std::vector<int> replies;
    std::map<int,int> late;
    std::vector<std::uint32_t> tokens(total,0);
    if(!geometry){
        std::ifstream in(argv[1+shift]);require(bool(in),"normalized input");
        const int number=int(integer(in,8192)),later=int(integer(in,total));
        require(number+later>0||selecting,"empty source");require(!selecting||later==0,"selection has no finite bindings");rows.reserve(number);replies.reserve(number);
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
        if(!selecting){
            std::ifstream inbits(argv[2],std::ios::binary);require(bool(inbits),"coverage input");
            for(auto& token:tokens)token=read_u32(inbits);
            require(inbits.get()==EOF,"trailing coverage");
        }
    }
    std::vector<unsigned char> flags(total);std::array<std::uint64_t,4> counts{};
    std::set<int> wins,seen_late;std::set<std::uint32_t> used;
    Matching matching;std::uint64_t checked=0,forced=0,uncovered=0;
    int index=0;
    for(int j=1;j<114;j++)for(int i=0;i<j;i++){
        require(index==i+j*(j-1)/2,"colex enumeration");
        const Bits extra=bit(variables[i])|bit(variables[j]);
        const Bits x=base|extra;int hole=-1;const int kind=classify(x,before,lines,hole);
        flags[index]=static_cast<unsigned char>(kind);counts[kind]++;
        if(kind==1)wins.insert(index);
        if(geometry){index++;continue;}
        if(selecting){
            for(std::size_t r=0;r<rows.size();r++){
                const auto& row=rows[r];
                if(extra&(row.local|row.final_o))continue;
                if(matching.check(row,extra)){tokens[index]=std::uint32_t(r+1);break;}
            }
        }
        const auto token=tokens[index];
        if(selecting&&!token){uncovered++;index++;continue;}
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
    require(index==total&&counts==std::array<std::uint64_t,4>{6441,0,0,0},"exact quiet census");
    require(wins.empty(),"no excluded X7 wins");
    if(selecting){
        require(checked+uncovered==6441&&seen_late.empty(),"candidate selection partition");
        std::ofstream output(argv[2+shift],std::ios::binary|std::ios::trunc);require(bool(output),"selection output");
        for(auto token:tokens)for(int byte=0;byte<4;byte++)output.put(char((token>>(8*byte))&255));
        output.close();require(bool(output),"complete selection output");
    }else if(!geometry){
        require(checked+seen_late.size()==6441&&seen_late.size()==late.size(),"complete partition");
        require(used.size()==rows.size()&&forced==0,"all originals used and no current fours");
    }
    std::vector<unsigned char> multiplicity(total,0);
    std::uint64_t starts=0,interfaces=0;
    const Bits o5=before&~bit(30);
    for(int a=0;a<114;a++){
        const Bits x6=base|bit(variables[a]);int hole=-1;
        require(count(x6)==6&&!(x6&o5)&&!((x6|o5)&bit(30)),"actual H6 board");
        require(classify(x6,o5,lines,hole)==2&&hole==30,"unique forced O6 reply");
        require(!won(before,lines),"nonwinning O6");
        starts++;
        for(int b=0;b<114;b++)if(a!=b){
            const int xp=variables[b];require(!((x6|before)&bit(xp)),"legal actual X7");
            const Bits x7=x6|bit(xp);require(!won(x7,lines),"actual X7 is nonwinning");
            const int i=std::min(a,b),j=std::max(a,b),idx=i+j*(j-1)/2;
            require(idx>=0&&idx<total,"child index");
            multiplicity[idx]++;interfaces++;
        }
    }
    require(starts==114&&interfaces==12882,"H6 interface census");
    for(auto value:multiplicity)require(value==2,"each H7 board has two predecessors");
    auto write=[&](const char* name,const std::vector<unsigned char>& bytes){
        std::ofstream out(name,std::ios::binary|std::ios::trunc);require(bool(out),"output");
        out.write(reinterpret_cast<const char*>(bytes.data()),bytes.size());out.close();
        require(bool(out),"complete output");
    };
    write(argv[3+shift],flags);write(argv[4+shift],multiplicity);
    std::cout<<"{\"format\":\"FORCE30-FREE-O7-NATIVE-V1\",\"complete_matching_binding_gate\":"<<((geometry||selecting)?"false":"true")
      <<",\"candidate_selection_only\":"<<(selecting?"true":"false")<<",\"uncovered\":"<<uncovered
      <<",\"geometry_only\":"<<(geometry?"true":"false")
      <<",\"raw_positions\":6441,\"nonwinning_positions\":6441,\"quiet_positions\":6441"
      <<",\"current_fours\":0,\"quiet_forks\":0,\"excluded_X_wins\":0"
      <<",\"direct_positions\":"<<checked<<",\"finite_positions\":"<<seen_late.size()
      <<",\"used_originals\":"<<used.size()<<",\"fresh_actual_matchings\":"<<checked
      <<",\"H6_starts\":"<<starts<<",\"H6_X7_interfaces\":"<<interfaces
      <<",\"H7_predecessor_multiplicity\":2,\"actual_X7_nonwinning\":true"
      <<",\"finite_policy_validity_checked_elsewhere\":true,\"saved_matching_truth_used\":false}\n";
    return 0;
}catch(const std::exception& e){std::cerr<<e.what()<<'\n';return 1;}
