// Independent actual-board counter timing and fresh crossing matchings.
#define main published_bulk_checker_main
#include "bulk_verify/check.cpp"
#undef main
#include "selected_mask.hpp"
constexpr int total=246905,selected_total=53262,candidate_supports=3800,retained_supports=3761;
struct Binding {int index,h8,token,reply;};
static int live_max(Bits x,Bits o,const std::vector<Line>& lines){
    int result=0;for(const auto& line:lines)if(!(line.mask&o))result=std::max(result,count(line.mask&x));return result;
}
static int rank3(Bits extra,const std::vector<int>& vars){
    std::array<int,3> rank{};int n=0;
    for(int i=0;i<int(vars.size());i++)if(extra&bit(vars[i])){require(n<3,"degree");rank[n++]=i;}
    require(n==3,"three actual variables");
    return rank[0]+rank[1]*(rank[1]-1)/2+rank[2]*(rank[2]-1)*(rank[2]-2)/6;
}
int main(int argc,char** argv) try{
    require(argc==3,"usage: check --select|--check normalized");
    const bool selecting=std::string(argv[1])=="--select";
    require(selecting||std::string(argv[1])=="--check","mode");
    const auto lines=board_lines();Bits base=0,before=0;
    for(int p:{0,1,60,120})base|=bit(p);
    for(int p:{4,30,31,33,62,91})before|=bit(p);
    const Bits child_base=base|bit(34),o7=before|bit(32);
    require(!won(before,lines)&&!won(o7,lines)&&won(o7|bit(34),lines),"actual O counter");
    std::vector<int> variables,child_variables;
    for(int p=0;p<125;p++){
        if(!((base|before)&bit(p)))variables.push_back(p);
        if(!((child_base|o7)&bit(p)))child_variables.push_back(p);
    }
    require(variables.size()==115&&child_variables.size()==113,"frames");
    int mask_count=0;for(unsigned char value:selected_h8_mask)mask_count+=__builtin_popcount(unsigned(value));
    require(mask_count==selected_total,"literal mask domain");
    std::vector<Row> rows;std::vector<int> replies;std::vector<Binding> supplied;int supports=0;
    {
        std::ifstream in(argv[2]);require(bool(in),"normalized input");
        supports=int(integer(in,candidate_supports));
        require(supports==(selecting?candidate_supports:retained_supports),"exact support count");
        for(int r=0;r<supports;r++){
            const int q=int(integer(in,124)),axis=int(integer(in,2));
            require(!((child_base|o7)&bit(q)),"occupied fixed O8");
            std::array<std::uint32_t,5> masks{};
            for(auto& mask:masks)mask=std::uint32_t(integer(in,(1U<<25)-1));
            Row row;row.final_o=o7|bit(q);require(!won(row.final_o,lines),"pure leaf begins nonterminal");
            std::array<int,125> layers{};
            for(int p=0;p<125;p++){
                const std::array<int,3> xyz{p/25,p/5%5,p%5};layers[p]=xyz[axis];int local=0;
                for(int a=0;a<3;a++)if(a!=axis)local=5*local+xyz[a];
                if(masks[layers[p]]&(1U<<local))row.local|=bit(p);
            }
            require(!(row.local&(child_base|row.final_o)),"occupied fixed support");
            for(const auto& line:lines){
                if(line.mask&row.final_o)continue;bool planar=true;
                for(int p:line.cells)if(layers[p]!=layers[line.cells[0]])planar=false;
                if(!planar)row.crossing.push_back(line.mask&~(child_base|row.final_o|row.local));
            }
            rows.push_back(std::move(row));replies.push_back(q);
        }
        if(!selecting){
            require(integer(in,selected_total)==selected_total,"binding count");
            for(int r=0;r<selected_total;r++)supplied.push_back({
                int(integer(in,total-1)),int(integer(in,234135)),
                int(integer(in,supports)),int(integer(in,124))});
        }
        std::string trailing;require(!(in>>trailing),"trailing normalized input");
    }
    std::vector<Binding> bindings;Matching matching;std::set<int> used;
    std::array<int,5> hist{},parent_hist{};int index=0,selected=0,callbacks=0,owins=0,forced=0,checked=0,missing=0;
    for(int k=2;k<115;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++){
        require(index==i+j*(j-1)/2+k*(k-1)*(k-2)/6,"colex enumeration");
        const Bits extra=bit(variables[i])|bit(variables[j])|bit(variables[k]),x=base|extra;
        if(extra&(bit(32)|bit(34))){index++;continue;}
        const int h8=rank3(extra,child_variables);
        if(!(selected_h8_mask[h8>>3]&(1U<<(h8&7)))){index++;continue;}
        require(!(extra&bit(90)),"selected parent has no fixed90");
        require(!(x&before)&&!won(x,lines)&&count(x)==7,"actual initial X7");
        const int parent_maximum=live_max(x,before,lines);
        require(!((x|before)&(bit(32)|bit(34)))&&parent_maximum<4,"safe counter endpoints");parent_hist[parent_maximum]++;
        const Bits x8=x|bit(34);
        require(!won(x8,lines)&&count(x8)==8,"actual forced X8");
        const int maximum=live_max(x8,o7,lines);require(maximum<4,"quiet H8");hist[maximum]++;
        int token=0,q=-1;
        if(selecting){
            for(int r=0;r<supports;r++){
                if(extra&(rows[r].local|rows[r].final_o))continue;
                if(matching.check(rows[r],extra)){token=r+1;q=replies[r];break;}
            }
        }else{
            const Binding b=supplied[selected];
            require(b.index==index&&b.h8==h8&&b.token>0,"exact actual binding");
            token=b.token;q=replies[token-1];require(b.reply==q,"actual selected O8");
            require(!(extra&(rows[token-1].local|rows[token-1].final_o)),"actual occupied support");
            require(matching.check(rows[token-1],extra),"fresh selected matching");
        }
        if(token){require(!((x8|o7)&bit(q)),"legal selected O8");checked++;used.insert(token);}
        else missing++;
        for(int xp=0;xp<125;xp++){
            if((x|o7)&bit(xp))continue;
            const Bits xx=x|bit(xp);require(!won(xx,lines),"X wins before O8");callbacks++;
            if(xp==34){require(xx==x8,"forced board identity");forced++;}
            else{require(!((xx|o7)&bit(34))&&won(o7|bit(34),lines),"actual O8 win");owins++;}
        }
        bindings.push_back({index,h8,token,q});selected++;index++;
    }
    require(index==total&&selected==selected_total&&callbacks==5912082&&owins==5858820&&forced==53262,"complete counter census");
    require(parent_hist==std::array<int,5>{0,5461,44260,3541,0},"independent H7 census");
    require(hist==std::array<int,5>{0,4063,45548,3651,0},"independent H8 census");
    require(checked+missing==53262,"matching partition");
    if(!selecting)require(missing==0&&used.size()==supports,"all bindings and retained rows");
    std::cout<<"{\"format\":\"PRIMARY32-COUNTER-NATIVE-V1\",\"candidate_selection_only\":"<<(selecting?"true":"false")
      <<",\"complete_matching_binding_gate\":"<<(selecting?"false":"true")
      <<",\"raw_positions\":246905,\"selected_positions\":53262,\"excluded_positions\":193643"
      <<",\"actual_X8_callbacks\":5912082,\"actual_OWIN_deviations\":5858820,\"forced_pure_handoffs\":53262"
      <<",\"fresh_actual_matchings\":"<<checked<<",\"unresolved\":"<<missing<<",\"used_supports\":"<<used.size()
      <<",\"H7_live_max\":[0,5461,44260,3541,0],\"H8_live_max\":[0,4063,45548,3651,0],\"all_selected_X7_nonwinning\":true,\"all_actual_X8_nonwinning\":true"
      <<",\"saved_candidate_selector_used\":false,\"bindings\":[";
    for(std::size_t i=0;i<bindings.size();i++){
        if(i)std::cout<<",";const auto& b=bindings[i];
        std::cout<<"{\"index\":"<<b.index<<",\"H8_index\":"<<b.h8<<",\"token\":"<<b.token<<",\"reply\":"<<b.reply<<"}";
    }
    std::cout<<"]}\n";return 0;
}catch(const std::exception& e){std::cerr<<e.what()<<'\n';return 1;}
