// Independent actual-board counter timing and fresh crossing matchings.
#define main published_bulk_checker_main
#include "bulk_verify/check.cpp"
#undef main
constexpr int total=246905,selected_total=362,supports=70;
const std::array<int,selected_total> selected_indices={2058,2201,2240,2663,2676,2731,2800,2826,4221,4711,5715,5738,6313,6330,6517,6988,7167,7358,7552,7583,8970,9355,9360,9673,9683,9848,10518,10609,10942,12118,12472,13048,13093,13098,13115,14519,14529,15714,17840,18292,20625,21554,23568,23597,23636,23721,23723,23754,23755,23760,23766,23768,23970,28467,28526,28627,33063,36451,36524,36699,36737,36742,36796,36904,37250,37260,37471,40042,40736,40739,41524,41586,41591,42000,42416,42431,42438,42443,43042,43066,43243,43533,44123,44486,46304,46507,47138,47162,47172,47758,47763,48992,49903,49919,52428,53333,53791,53793,53812,54170,54463,54592,55274,58289,58544,58566,59922,60376,61043,62639,63466,65553,65753,65796,65852,66026,66094,66741,66815,66822,67019,70645,70771,70936,70938,71047,71052,71704,71712,72342,72355,80463,80954,81077,81121,82499,82506,85763,86551,86724,86781,87039,87978,88196,93879,93923,102884,103356,103610,103751,104274,106331,106633,106747,107373,107397,108394,111138,111778,112135,114746,117611,117762,118014,118024,118194,122019,122039,126850,127578,130095,130294,130298,130308,133688,134753,135131,138744,138943,138947,138957,139221,139322,139716,140191,140374,140413,140418,140422,140906,140977,141161,143609,144046,144284,144446,144881,145073,145418,145428,145756,146146,146168,147371,147393,147656,147982,148986,149438,149526,149591,150186,150204,150296,150686,152425,158847,159595,161997,162336,162607,162627,163264,163869,164233,164415,164574,164988,166308,166313,166331,167286,171774,171861,171918,172031,172046,172156,172338,172452,172457,172488,172516,172569,173152,173419,173788,174336,174558,174586,174948,174952,174970,175111,175361,175449,176730,177379,177383,177393,177560,177985,178568,180260,181417,181449,181459,181464,181467,181487,181492,182910,183374,184102,186766,187988,187992,188002,188120,188212,188266,188367,189998,190049,191481,191503,191521,191526,191541,192046,192619,192641,192954,193363,194331,194899,195458,198070,199013,199017,199027,199619,200483,201231,203093,204688,204698,209415,210278,210366,216149,217224,218003,218021,218353,218358,218371,218718,218736,219126,222343,222347,222357,223193,223217,224214,228629,228672,228677,229789,230796,230809,232518,232528,232551,232561,236134,239295,240798,240907,240992,240996,241006,241008,241211,241216,241371,241505,241734,241842,241866,242183,242462,242657,242863,243002,243590,245050,245072,245438,245623,245935};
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
    const Bits child_base=base|bit(32),o7=before|bit(34);
    require(!won(before,lines)&&!won(o7,lines)&&won(o7|bit(32),lines),"actual O counter");
    std::vector<int> variables,child_variables;
    for(int p=0;p<125;p++){
        if(!((base|before)&bit(p)))variables.push_back(p);
        if(!((child_base|o7)&bit(p)))child_variables.push_back(p);
    }
    require(variables.size()==115&&child_variables.size()==113,"frames");
    require(std::is_sorted(selected_indices.begin(),selected_indices.end())&&
        std::adjacent_find(selected_indices.begin(),selected_indices.end())==selected_indices.end(),"literal domain");
    std::vector<Row> rows;std::vector<int> replies;std::vector<Binding> supplied;
    {
        std::ifstream in(argv[2]);require(bool(in),"normalized input");
        require(integer(in,supports)==supports,"exact support count");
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
    std::array<int,5> hist{};int index=0,selected=0,callbacks=0,owins=0,forced=0,checked=0,missing=0;
    for(int k=2;k<115;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++){
        require(index==i+j*(j-1)/2+k*(k-1)*(k-2)/6,"colex enumeration");
        if(selected>=selected_total||index!=selected_indices[selected]){index++;continue;}
        const Bits extra=bit(variables[i])|bit(variables[j])|bit(variables[k]),x=base|extra;
        require(!(x&before)&&!won(x,lines)&&count(x)==7,"actual initial X7");
        require(!((x|before)&(bit(32)|bit(34)))&&live_max(x,before,lines)<4,"safe counter endpoints");
        const Bits x8=x|bit(32);const int h8=rank3(extra,child_variables);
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
            if(xp==32){require(xx==x8,"forced board identity");forced++;}
            else{require(!((xx|o7)&bit(32))&&won(o7|bit(32),lines),"actual O8 win");owins++;}
        }
        bindings.push_back({index,h8,token,q});selected++;index++;
    }
    require(index==total&&selected==selected_total&&callbacks==40182&&owins==39820&&forced==362,"complete counter census");
    require(hist==std::array<int,5>{0,62,292,8,0},"independent H8 census");
    require(checked+missing==362,"matching partition");
    if(!selecting)require(missing==0&&used.size()==supports,"all bindings and retained rows");
    std::cout<<"{\"format\":\"ALTERNATE30-COUNTER362-NATIVE-V1\",\"candidate_selection_only\":"<<(selecting?"true":"false")
      <<",\"complete_matching_binding_gate\":"<<(selecting?"false":"true")
      <<",\"raw_positions\":246905,\"selected_positions\":362,\"excluded_positions\":246543"
      <<",\"actual_X8_callbacks\":40182,\"actual_OWIN_deviations\":39820,\"forced_pure_handoffs\":362"
      <<",\"fresh_actual_matchings\":"<<checked<<",\"unresolved\":"<<missing<<",\"used_supports\":"<<used.size()
      <<",\"H8_live_max\":[0,62,292,8,0],\"all_selected_X7_nonwinning\":true,\"all_actual_X8_nonwinning\":true"
      <<",\"saved_candidate_selector_used\":false,\"bindings\":[";
    for(std::size_t i=0;i<bindings.size();i++){
        if(i)std::cout<<",";const auto& b=bindings[i];
        std::cout<<"{\"index\":"<<b.index<<",\"H8_index\":"<<b.h8<<",\"token\":"<<b.token<<",\"reply\":"<<b.reply<<"}";
    }
    std::cout<<"]}\n";return 0;
}catch(const std::exception& e){std::cerr<<e.what()<<'\n';return 1;}
