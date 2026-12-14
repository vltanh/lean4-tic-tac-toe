// Fresh matching on112 direct X7 boards and the sole forced X8=34 leaf.
#define main published_bulk_checker_main
#include "bulk_verify/check.cpp"
#undef main
constexpr int supports=41,bindings_total=113;
struct Entry {int frame,index,cell,token,reply;};
struct Witness {int token,frame,index,cell;};
static Bits holes(Bits x,Bits o,const std::vector<Line>& lines){
    Bits out=0;
    for(const auto& line:lines)if(!(line.mask&o)&&count(line.mask&x)==4)out|=line.mask&~x;
    return out;
}
int main(int argc,char** argv) try{
    require(argc==3,"usage: source_check --select|--check normalized");
    const bool selecting=std::string(argv[1])=="--select";
    require(selecting||std::string(argv[1])=="--check","mode");
    const auto lines=board_lines();
    std::array<Bits,2> base{},before{};
    const std::array<std::vector<int>,2> xs{{{0,1,60,90,91,120},{0,1,60,90,91,93,120}}};
    const std::array<std::vector<int>,2> os{{{4,20,30,31,33,62},{4,20,30,31,32,33,62}}};
    const std::array<int,2> row_counts{40,1};
    std::array<std::vector<int>,2> vars;int initial=0,counter=0;
    for(int f=0;f<2;f++){
        for(int p:xs[f])base[f]|=bit(p);
        for(int p:os[f])before[f]|=bit(p);
        require(!(base[f]&before[f])&&!won(base[f],lines)&&!won(before[f],lines),"actual frame prefix");
        require(count(base[f])==6+f&&count(before[f])==6+f&&(before[f]&bit(20)),"actual placement counts");
        for(int p=0;p<125;p++)if(!((base[f]|before[f])&bit(p)))vars[f].push_back(p);
        require(vars[f].size()==std::size_t(113-2*f),"complete actual callback domain");
        for(int p:vars[f]){
            const Bits x=base[f]|bit(p);require(!won(x,lines),"actual X before O win");
            if(f==0){require(!holes(x,before[f],lines),"no initial X four");initial++;}
            else{
                counter++;
                if(p==34)require(!((x|before[f])&bit(41))&&!won(before[f]|bit(41),lines),"forced pure O8");
                else require(!((x|before[f])&bit(34))&&won(before[f]|bit(34),lines),"actual O8 immediate win");
            }
        }
    }
    require(base[1]==(base[0]|bit(93))&&before[1]==(before[0]|bit(32)),"exact counter prefix");
    require(vars[0][82]==93&&vars[1][26]==34&&holes(before[1],base[1],lines)==bit(34),"single actual O winning hole");
    std::vector<Row> rows;std::vector<int> frames,replies;
    std::vector<Entry> supplied;std::vector<Witness> supplied_witnesses;
    {
        std::ifstream in(argv[2]);require(bool(in),"normalized input");
        require(integer(in,supports)==supports,"exact41 support rows");
        for(int f=0;f<2;f++)for(int j=0;j<row_counts[f];j++){
            require(integer(in,1)==f,"canonical frame grouping");
            const int q=int(integer(in,124)),axis=int(integer(in,2));
            require(!((base[f]|before[f])&bit(q)),"occupied fixed reply");
            if(f==1)require(q==41,"sole forced O8 reply");
            std::array<std::uint32_t,5> masks{};
            for(auto& mask:masks)mask=std::uint32_t(integer(in,(1U<<25)-1));
            Row row;row.final_o=before[f]|bit(q);
            require(!won(row.final_o,lines),"initial flat leaf O is nonterminal");
            std::array<int,125> layer{};
            for(int p=0;p<125;p++){
                const std::array<int,3> xyz{p/25,p/5%5,p%5};layer[p]=xyz[axis];int local=0;
                for(int a=0;a<3;a++)if(a!=axis)local=5*local+xyz[a];
                if(masks[layer[p]]&(1U<<local))row.local|=bit(p);
            }
            require(!(row.local&(base[f]|row.final_o)),"occupied fixed local support");
            for(const auto& line:lines){
                if(line.mask&row.final_o)continue;bool planar=true;
                for(int p:line.cells)if(layer[p]!=layer[line.cells[0]])planar=false;
                if(!planar)row.crossing.push_back(line.mask&~(base[f]|row.final_o|row.local));
            }
            rows.push_back(std::move(row));frames.push_back(f);replies.push_back(q);
        }
        if(!selecting){
            require(integer(in,bindings_total)==bindings_total,"113 selected bindings");
            for(int k=0;k<bindings_total;k++)supplied.push_back({
                int(integer(in,1)),int(integer(in,112)),int(integer(in,124)),
                int(integer(in,supports)),int(integer(in,124))});
            require(integer(in,supports)==supports,"41 row witnesses");
            for(int k=0;k<supports;k++)supplied_witnesses.push_back({
                int(integer(in,supports)),int(integer(in,1)),
                int(integer(in,112)),int(integer(in,124))});
        }
        std::string trailing;require(!(in>>trailing),"trailing normalized input");
    }
    Matching matching;std::vector<Entry> selected;std::vector<Witness> witnesses(supports,{0,0,0,0});
    std::set<int> used;int examined=0,unresolved=0,forced=0;
    for(int f=0;f<2;f++)for(int i=0;i<int(vars[f].size());i++){
        const int p=vars[f][i];if((f==0&&p==93)||(f==1&&p!=34))continue;
        const Bits extra=bit(p),x=base[f]|extra;
        require(!won(x,lines)&&!(x&before[f]),"actual selected X board");
        int token=0,q=-1;
        for(int r=0;r<supports;r++){
            if(frames[r]!=f)continue;examined++;
            if(extra&(rows[r].local|rows[r].final_o))continue;
            if(!matching.check(rows[r],extra))continue;
            if(!witnesses[r].token)witnesses[r]={r+1,f,i,p};
            if(!token){token=r+1;q=replies[r];}
        }
        if(!token){unresolved++;selected.push_back({f,i,p,0,-1});continue;}
        require(!((x|before[f])&bit(q)),"legal selected reply");
        const Bits need=holes(x,before[f],lines);
        require(!need||need==bit(q),"selected reply blocks actual unique four");if(need)forced++;
        if(!selecting){
            const Entry e=supplied[selected.size()];
            require(e.frame==f&&e.index==i&&e.cell==p&&e.token==token&&e.reply==q,"fresh deterministic selected binding");
        }
        selected.push_back({f,i,p,token,q});used.insert(token);
    }
    require(selected.size()==113&&initial==113&&counter==111&&examined==4481,"complete selected domains");
    if(!selecting){
        require(unresolved==0&&used.size()==41&&forced==0,"complete actual selection");
        for(int r=0;r<supports;r++){
            const auto w=witnesses[r],v=supplied_witnesses[r];
            require(w.token==r+1&&v.token==w.token&&v.frame==w.frame&&v.index==w.index&&v.cell==w.cell,"fresh exact row witness");
            require(matching.check(rows[r],bit(w.cell)),"independent current row matching");
        }
        for(const auto& e:selected)require(matching.check(rows[e.token-1],bit(e.cell)),"independent current binding matching");
    }
    std::cout<<"{\"format\":\"EXCEPTIONAL-H5-ADAPTIVE4-NATIVE-V1\",\"candidate_selection_only\":"<<(selecting?"true":"false")
       <<",\"complete_matching_binding_gate\":"<<(selecting?"false":"true")
       <<",\"support_rows\":41,\"selected_bindings\":113,\"frame_rows\":[40,1]"
       <<",\"frame_bindings\":[112,1],\"row_board_pairs_examined\":4481"
       <<",\"unresolved\":"<<unresolved<<",\"used_supports\":"<<used.size()<<",\"forced_leaf_bindings\":"<<forced
       <<",\"actual_H7_interfaces\":113,\"actual_H6_roots\":1,\"actual_counter_H8_interfaces\":111"
       <<",\"counter_immediate_OWIN\":110,\"forced_handoffs\":1"
       <<",\"all_initial_X7_nonwinning\":true,\"all_counter_X8_nonwinning\":true,\"all_selected_X_nonwinning\":true"
       <<",\"saved_candidate_selector_used\":false,\"bindings\":[";
    for(std::size_t k=0;k<selected.size();k++){
        if(k)std::cout<<",";const auto& e=selected[k];
        std::cout<<"{\"frame\":"<<e.frame<<",\"index\":"<<e.index<<",\"cell\":"<<e.cell
          <<",\"token\":"<<e.token<<",\"reply\":"<<e.reply<<"}";
    }
    std::cout<<"],\"row_witnesses\":[";
    for(int r=0;r<supports;r++){
        if(r)std::cout<<",";const auto& w=witnesses[r];
        std::cout<<"{\"token\":"<<w.token<<",\"frame\":"<<w.frame<<",\"index\":"<<w.index<<",\"cell\":"<<w.cell<<"}";
    }
    std::cout<<"]}\n";return 0;
}catch(const std::exception& e){std::cerr<<e.what()<<'\n';return 1;}
