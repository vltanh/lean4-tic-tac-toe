// Fresh selected-board crossing matchings; candidate selectors supply no truth.
#define main published_bulk_checker_main
#include "bulk_verify/check.cpp"
#undef main
constexpr int total=246905,selected_total=186095,mask_bytes=30864;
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
    require(argc==6,"usage: check --select|--check normalized mask coverage flags");
    const bool selecting=std::string(argv[1])=="--select";
    require(selecting||std::string(argv[1])=="--check","mode");
    const auto lines=board_lines();Bits base=0,before=0;
    for(int p:{0,1,60,120})base|=bit(p);
    for(int p:{4,30,31,33,62,91})before|=bit(p);
    require(!(base&before)&&!won(base,lines),"frame");
    std::vector<int> variables;
    for(int p=0;p<125;p++)if(!((base|before)&bit(p)))variables.push_back(p);
    require(variables.size()==115,"variables");
    std::vector<unsigned char> selected(mask_bytes);
    {
        std::ifstream in(argv[3],std::ios::binary);require(bool(in),"mask input");
        in.read(reinterpret_cast<char*>(selected.data()),selected.size());
        require(in.gcount()==mask_bytes&&in.get()==EOF,"exact mask bytes");
        require((selected.back()>>1)==0,"mask padding");
    }
    auto included=[&](int index){return bool(selected[index/8]&(1U<<(index%8)));};
    std::vector<Row> rows;std::vector<int> replies;
    {
        std::ifstream in(argv[2]);require(bool(in),"normalized input");
        const int number=int(integer(in,4096));require(number>0,"empty source");
        rows.reserve(number);replies.reserve(number);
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
        std::string trailing;require(!(in>>trailing),"trailing normalized data");
    }
    std::vector<std::uint32_t> tokens(total,0);
    if(!selecting){
        std::ifstream in(argv[4],std::ios::binary);require(bool(in),"coverage input");
        for(auto& token:tokens)token=read_u32(in);
        require(in.get()==EOF,"trailing coverage");
    }
    std::vector<unsigned char> flags(total);std::array<std::uint64_t,4> counts{},chosen{};
    std::set<std::uint32_t> used;Matching matching;
    std::uint64_t checked=0,forced=0,uncovered=0,selected_count=0;
    int index=0;
    for(int k=2;k<115;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++){
        require(index==i+j*(j-1)/2+k*(k-1)*(k-2)/6,"colex enumeration");
        const Bits extra=bit(variables[i])|bit(variables[j])|bit(variables[k]);
        const Bits x=base|extra;int hole=-1;const int kind=classify(x,before,lines,hole);
        flags[index]=static_cast<unsigned char>(kind);counts[kind]++;
        if(!included(index)){
            require(tokens[index]==0,"token outside selected domain");index++;continue;
        }
        selected_count++;chosen[kind]++;require(kind!=1,"selected X win");
        if(selecting){
            for(std::size_t r=0;r<rows.size();r++){
                const auto& row=rows[r];
                if(extra&(row.local|row.final_o))continue;
                if(kind==2&&replies[r]!=hole)continue;
                if(matching.check(row,extra)){tokens[index]=std::uint32_t(r+1);break;}
            }
        }
        const auto token=tokens[index];
        if(selecting&&!token){uncovered++;index++;continue;}
        require(token>0&&token<=rows.size(),"missing or invalid selected token");
        const int q=replies[token-1];require(!((x|before)&bit(q)),"occupied actual reply");
        if(kind==2){require(q==hole,"nonforced actual reply");forced++;}
        const auto& row=rows[token-1];
        require(!(extra&(row.local|row.final_o)),"actual occupied support or reply");
        if(!selecting)require(matching.check(row,extra),"fresh matching failed at "+std::to_string(index));
        checked++;used.insert(token);index++;
    }
    require(index==total&&counts[1]==0,"exact nonwinning raw frame");
    require(selected_count==selected_total&&chosen[1]==0&&chosen[2]==4,"exact selected domain");
    if(selecting){
        require(checked+uncovered==selected_total,"selection partition");
        std::ofstream out(argv[4],std::ios::binary|std::ios::trunc);require(bool(out),"selection output");
        for(auto token:tokens)for(int byte=0;byte<4;byte++)out.put(char((token>>(8*byte))&255));
        out.close();require(bool(out),"complete selection output");
    }else require(checked==selected_total&&used.size()==rows.size()&&forced==4,"all selected bindings and rows");
    std::ofstream out(argv[5],std::ios::binary|std::ios::trunc);require(bool(out),"flags output");
    out.write(reinterpret_cast<const char*>(flags.data()),flags.size());out.close();require(bool(out),"complete flags");
    std::cout<<"{\"format\":\"ALTERNATE30-DIRECT-H7-NATIVE-V1\",\"complete_matching_binding_gate\":"<<(selecting?"false":"true")
      <<",\"candidate_selection_only\":"<<(selecting?"true":"false")
      <<",\"raw_positions\":246905,\"selected_positions\":186095,\"excluded_positions\":60810"
      <<",\"raw_counts\":["<<counts[0]<<","<<counts[1]<<","<<counts[2]<<","<<counts[3]<<"]"
      <<",\"selected_counts\":["<<chosen[0]<<","<<chosen[1]<<","<<chosen[2]<<","<<chosen[3]<<"]"
      <<",\"uncovered\":"<<uncovered<<",\"direct_positions\":"<<checked
      <<",\"used_originals\":"<<used.size()<<",\"fresh_actual_matchings\":"<<checked
      <<",\"forced_initial_replies_checked\":"<<forced
      <<",\"all_selected_X7_nonwinning\":true,\"saved_matching_truth_used\":false}\n";
    return 0;
}catch(const std::exception& e){std::cerr<<e.what()<<'\n';return 1;}
