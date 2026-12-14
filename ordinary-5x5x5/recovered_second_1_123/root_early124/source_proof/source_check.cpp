// Independent source replay: fresh geometry and matching at every actual state.
#define main published_bulk_checker_main
#include "bulk_verify/check.cpp"
#undef main
#include <map>
static int choose(int n,int k){
    if(k==0)return 1;if(k==1)return n;if(k==2)return n*(n-1)/2;
    require(k==3,"degree");return n*(n-1)*(n-2)/6;
}
static std::uint32_t read_u32(std::istream& in){
    std::uint32_t r=0;for(int b=0;b<4;b++){int c=in.get();require(c!=EOF,"short coverage");
        r|=std::uint32_t(static_cast<unsigned char>(c))<<(8*b);}return r;
}
static int classify(Bits x,Bits o,const std::vector<Line>& lines,int& hole){
    std::set<int> holes;std::vector<Bits> tails;hole=-1;
    for(const auto& line:lines){if(line.mask&o)continue;const int n=count(line.mask&x);
        if(n==5)return 1;
        if(n==4){const Bits rest=line.mask&~x;require(count(rest)==1,"unique cell");
            for(int p:line.cells)if(rest&bit(p))holes.insert(p);}
        else if(n==3)tails.push_back(line.mask&~x);
    }
    require(holes.size()<=1,"multiple current holes");
    if(!holes.empty()){hole=*holes.begin();return 2;}
    for(std::size_t i=0;i<tails.size();i++)for(std::size_t j=0;j<i;j++)
        if(tails[i]!=tails[j]&&(tails[i]&tails[j]))return 3;
    return 0;
}
int main(int argc,char** argv) try{
    require(argc==5,"usage: checker frame normalized coverage flags; geometry: frame --geometry-only unused flags");
    const std::string name=argv[1];const bool geometry=std::string(argv[2])=="--geometry-only";
    const auto lines=board_lines();Bits base=0,before=0;
    std::array<std::uint64_t,4> expected{};
    if(name=="late93") {
        for(int p:{1,33,93,123,124})base|=bit(p);
        for(int p:{0,4,31,62,91,120})before|=bit(p);
        expected={6216,1,224,0};
    }
    else if(name=="early4_main") {
        for(int p:{1,4,123,124})base|=bit(p);
        for(int p:{0,31,62,64,91,120})before|=bit(p);
        expected={246853,0,52,0};
    }
    else if(name=="early4_91") {
        for(int p:{1,4,91,123,124})base|=bit(p);
        for(int p:{0,31,62,64,93,120})before|=bit(p);
        expected={6441,0,0,0};
    }
    else if(name=="early4_64") {
        for(int p:{1,4,64,123,124})base|=bit(p);
        for(int p:{0,31,34,62,93,120})before|=bit(p);
        expected={6441,0,0,0};
    }
    else if(name=="early91_axis_main") {
        for(int p:{1,91,93,123,124})base|=bit(p);
        for(int p:{0,4,31,62,63,92,120})before|=bit(p);
        expected={234072,0,64,0};
    }
    else if(name=="early91_axis92") {
        for(int p:{1,91,92,93,123,124})base|=bit(p);
        for(int p:{0,4,31,62,63,90,120})before|=bit(p);
        expected={6216,0,0,0};
    }
    else if(name=="early91_axis9290") {
        for(int p:{1,90,91,92,93,123,124})base|=bit(p);
        for(int p:{0,4,31,62,63,94,120})before|=bit(p);
        expected={111,0,0,0};
    }
    else if(name=="early91_axis63") {
        for(int p:{1,63,91,93,123,124})base|=bit(p);
        for(int p:{0,4,31,33,62,92,120})before|=bit(p);
        expected={6216,0,0,0};
    }
    else if(name=="early91_axis6392") {
        for(int p:{1,63,91,92,93,123,124})base|=bit(p);
        for(int p:{0,4,31,33,62,90,120})before|=bit(p);
        expected={111,0,0,0};
    }
    else if(name=="early4_9193_axis") {
        for(int p:{1,4,91,93,123,124})base|=bit(p);
        for(int p:{0,31,62,63,64,92,120})before|=bit(p);
        expected={6216,0,0,0};
    }
    else if(name=="early4_9193_axis92") {
        for(int p:{1,4,91,92,93,123,124})base|=bit(p);
        for(int p:{0,31,62,63,64,90,120})before|=bit(p);
        expected={111,0,0,0};
    }
    else if(name=="early4_64_93_h8") {
        for(int p:{1,4,64,93,123,124})base|=bit(p);
        for(int p:{0,31,34,62,91,104,120})before|=bit(p);
        expected={6213,0,3,0};
    }
    else if(name=="first_h3_collision") {
        for(int p:{1,33,63,91,93,123,124})base|=bit(p);
        for(int p:{0,3,4,31,62,120})before|=bit(p);
        expected={1,0,0,0};
    }
    else throw std::runtime_error("Unknown early124 frame");
    const int degree=count(before)+1-count(base);require(degree>=0&&degree<=3,"degree range");
    const int total=choose(125-count(base)-count(before),degree),required=total-int(expected[1]);
    require(!(base&before)&&!won(base,lines),"frame");
    require(count(base)+degree==count(before)+1,"turn count");
    std::vector<int> variables;for(int p=0;p<125;p++)if(!((base|before)&bit(p)))variables.push_back(p);
    require(choose(int(variables.size()),degree)==total,"raw count");
    std::vector<Row> rows;std::vector<int> replies;std::map<int,int> late;
    std::vector<std::uint32_t> tokens(total,0);
    if(!geometry){
        std::ifstream in(argv[2]);require(bool(in),"normalized input");
        const int number=int(integer(in,total)),later=int(integer(in,total));
        require(number+later>0,"empty source");rows.reserve(number);replies.reserve(number);
        for(int r=0;r<number;r++){
            const int q=int(integer(in,124)),axis=int(integer(in,2));
            require(!((base|before)&bit(q)),"occupied original reply");
            std::array<std::uint32_t,5> masks{};for(auto& m:masks)m=std::uint32_t(integer(in,(1U<<25)-1));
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
        std::ifstream inbits(argv[3],std::ios::binary);require(bool(inbits),"coverage input");
        for(auto& token:tokens)token=read_u32(inbits);require(inbits.get()==EOF,"trailing coverage");
    }
    std::vector<unsigned char> flags(total);std::array<std::uint64_t,4> counts{};
    std::set<int> seen_late;std::set<std::uint32_t> used;
    Matching matching;std::uint64_t checked=0,hall_checked=0,unsupported=0,forced=0;
    int next=0;
    auto visit=[&](int index,Bits extra){
        require(index==next++,"exact colex index");
        const Bits x=base|extra;int hole=-1;int kind=classify(x,before,lines,hole);
        flags[index]=static_cast<unsigned char>(kind);counts[kind]++;
        if(kind==1)require(name=="late93"&&x==(base|bit(3)|bit(63)),"genuine winning exclusion");
        if(geometry)return;
        const auto token=tokens[index];
        if(kind==1){require(token==0&&!late.count(index),"response on excluded state");return;}
        int q;
        if(late.count(index)){
            require(token==0,"late state has direct token");q=late.at(index);seen_late.insert(index);
        }else{require(token>0&&token<=rows.size(),"missing or invalid direct token");q=replies[token-1];}
        require(!((x|before)&bit(q)),"occupied actual reply");
        if(kind==2){require(q==hole,"nonforced actual reply");forced++;}
        if(token){
            auto& row=rows[token-1];require(!(extra&(row.local|row.final_o)),"actual occupied support/reply");
            const bool valid=matching.check(row,extra);
            require(valid,"fresh matching failed at "+std::to_string(index));checked++;
            if(!row.hall_ready){row.hall=fivecube_hall::build(row.crossing,degree);row.hall_ready=true;}
            if(row.hall.supported){require(row.hall.accepts(extra)==valid,"Hall/matching disagreement");hall_checked++;}
            else unsupported++;
            used.insert(token);
        }
    };
    const int n=int(variables.size());
    if(degree==0)visit(0,0);
    if(degree==1)for(int i=0;i<n;i++)visit(i,bit(variables[i]));
    if(degree==2)for(int j=1;j<n;j++)for(int i=0;i<j;i++)visit(i+choose(j,2),bit(variables[i])|bit(variables[j]));
    if(degree==3)for(int k=2;k<n;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++)
        visit(i+choose(j,2)+choose(k,3),bit(variables[i])|bit(variables[j])|bit(variables[k]));
    require(next==total&&counts==expected,"exact independent census");
    if(!geometry){
        require(checked+seen_late.size()==std::uint64_t(required)&&seen_late.size()==late.size(),"complete partition");
        require(used.size()==rows.size()&&forced==expected[2],"used originals/forced count");
    }
    std::ofstream out(argv[4],std::ios::binary|std::ios::trunc);require(bool(out),"flags output");
    out.write(reinterpret_cast<const char*>(flags.data()),flags.size());out.close();require(bool(out),"complete flags");
    std::cout<<"{\"complete_matching_binding_gate\":"<<(geometry?"false":"true")
        <<",\"geometry_only\":"<<(geometry?"true":"false")
        <<",\"raw_positions\":"<<total<<",\"nonwinning_positions\":"<<required
        <<",\"quiet_positions\":"<<counts[0]<<",\"current_fours\":"<<counts[2]
        <<",\"quiet_forks\":"<<counts[3]<<",\"excluded_X_wins\":"<<counts[1]
        <<",\"direct_positions\":"<<checked<<",\"late_positions\":"<<seen_late.size()
        <<",\"used_originals\":"<<used.size()<<",\"fresh_actual_matchings\":"<<checked
        <<",\"forced_replies_checked\":"<<forced<<",\"Hall_comparisons\":"<<hall_checked
        <<",\"unsupported_Hall_matching_only\":"<<unsupported<<"}\n";
    return 0;
}catch(const std::exception& e){std::cerr<<e.what()<<'\n';return 1;}
