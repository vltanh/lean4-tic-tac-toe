// Fresh actual-board matching and all three literal LocalBook domains.
#define main published_bulk_checker_main
#include "bulk_verify/check.cpp"
#undef main
constexpr int supports=102,bindings_total=330;
struct Entry {int frame,index,cell,token,reply;};
struct Witness {int token,frame,index,cell;};
static Bits holes(Bits x,Bits o,const std::vector<Line>& lines){
    Bits out=0;
    for(const auto& line:lines)if(!(line.mask&o)&&count(line.mask&x)==4)out|=line.mask&~x;
    return out;
}
static int xy_cell(int p){return 25*(p/5%5)+5*(p/25)+p%5;}
static Bits xy_bits(Bits cells){
    Bits out=0;for(int p=0;p<125;p++)if(cells&bit(p))out|=bit(xy_cell(p));return out;
}
int main(int argc,char** argv) try{
    require(argc==3,"usage: source_check --select|--check normalized");
    const bool selecting=std::string(argv[1])=="--select";
    require(selecting||std::string(argv[1])=="--check","mode");
    const auto lines=board_lines();
    std::set<Bits> line_masks,mapped_lines;
    for(const auto& line:lines){line_masks.insert(line.mask);mapped_lines.insert(xy_bits(line.mask));}
    require(line_masks==mapped_lines,"XY preserves every board line");
    for(int p=0;p<125;p++)require(xy_cell(xy_cell(p))==p,"XY board involution");
    Bits x6=0,o6=0;for(int p:{0,1,20,60,106,120})x6|=bit(p);
    for(int p:{4,31,33,62,91,104})o6|=bit(p);
    const Bits x7=x6|bit(90),o7=o6|bit(30);
    const std::array<Bits,3> base{x6,x7|bit(32),x7|bit(34)};
    const std::array<Bits,3> before{o6,o7|bit(34),o7|bit(32)};
    const std::array<int,3> row_counts{35,31,36};
    std::array<std::vector<int>,3> vars;
    for(int f=0;f<3;f++)for(int p=0;p<125;p++)if(!((base[f]|before[f])&bit(p)))vars[f].push_back(p);
    require(vars[0].size()==113&&vars[1].size()==109&&vars[2]==vars[1],"three exact domains");
    require(!won(x6,lines)&&!won(o6,lines)&&!won(x7,lines)&&!won(o7,lines),"initial ordinary timing");
    require(holes(x7,o6,lines)==bit(30),"special forced O7");
    require(won(o7|bit(32)|bit(34),lines),"actual two-endpoint O counter");
    int initial=0;
    for(int p:vars[0]){require(!won(x6|bit(p),lines),"initial X7 win");initial++;}
    std::vector<Row> rows;std::vector<int> frames,replies;
    std::vector<Entry> supplied;std::vector<Witness> supplied_witnesses;
    {
        std::ifstream in(argv[2]);require(bool(in),"normalized input");
        require(integer(in,supports)==supports,"exact102 support rows");
        for(int f=0;f<3;f++)for(int j=0;j<row_counts[f];j++){
            require(integer(in,2)==f,"canonical frame grouping");
            const int q=int(integer(in,124)),axis=int(integer(in,2));
            require(!((base[f]|before[f])&bit(q)),"occupied fixed reply");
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
            require(integer(in,bindings_total)==bindings_total,"330 selected bindings");
            for(int k=0;k<bindings_total;k++)supplied.push_back({
                int(integer(in,2)),int(integer(in,112)),int(integer(in,124)),
                int(integer(in,supports)),int(integer(in,124))});
            require(integer(in,supports)==supports,"102 row witnesses");
            for(int k=0;k<supports;k++)supplied_witnesses.push_back({
                int(integer(in,supports)),int(integer(in,2)),
                int(integer(in,112)),int(integer(in,124))});
        }
        std::string trailing;require(!(in>>trailing),"trailing normalized input");
    }
    Matching matching;std::vector<Entry> selected;std::vector<Witness> witnesses(supports,{0,0,0,0});
    std::set<int> used;int examined=0,unresolved=0,forced=0;
    for(int f=0;f<3;f++)for(int i=0;i<int(vars[f].size());i++){
        const int p=vars[f][i];if(f==0&&p==90)continue;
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
    require(selected.size()==330&&initial==113&&examined==11223,"complete selected domains");
    int mirrored_checks=0;
    if(!selecting){
        require(unresolved==0&&used.size()==102&&forced==1,"complete actual selection");
        for(int r=0;r<supports;r++){
            const auto w=witnesses[r],v=supplied_witnesses[r];
            require(w.token==r+1&&v.token==w.token&&v.frame==w.frame&&v.index==w.index&&v.cell==w.cell,"fresh exact row witness");
            require(matching.check(rows[r],bit(w.cell)),"independent current row matching");
        }
        for(const auto& e:selected)require(matching.check(rows[e.token-1],bit(e.cell)),"independent current binding matching");
        std::vector<Row> mirrored(supports);
        for(int r=0;r<supports;r++){
            mirrored[r].final_o=xy_bits(rows[r].final_o);mirrored[r].local=xy_bits(rows[r].local);
            for(Bits edge:rows[r].crossing)mirrored[r].crossing.push_back(xy_bits(edge));
        }
        auto mirror_check=[&](int f,int token,int cell,int reply){
            const auto& row=mirrored[token-1];const int xp=xy_cell(cell),q=xy_cell(reply);
            const Bits xx=xy_bits(base[f])|bit(xp),oo=xy_bits(before[f]);
            require(!won(xx,lines)&&!(xx&row.final_o)&&!(xx&row.local),"mirrored actual selected board");
            require(row.final_o==(oo|bit(q))&&!((xx|oo)&bit(q)),"mirrored legal selected reply");
            const Bits need=holes(xx,oo,lines);require(!need||need==bit(q),"mirrored forced reply");
            require(matching.check(row,bit(xp)),"fresh mirrored actual matching");mirrored_checks++;
        };
        for(const auto& w:witnesses)mirror_check(w.frame,w.token,w.cell,replies[w.token-1]);
        for(const auto& e:selected)mirror_check(e.frame,e.token,e.cell,e.reply);
        require(mirrored_checks==432,"complete mirrored row and binding checks");
        for(int xp:vars[0])require(!won(xy_bits(x6|bit(xp)),lines),"mirrored initial X7 board");
    }
    std::cout<<"{\"format\":\"EARLIER-PARENT106-EARLY104-NATIVE-V1\",\"candidate_selection_only\":"<<(selecting?"true":"false")
       <<",\"complete_matching_binding_gate\":"<<(selecting?"false":"true")
       <<",\"support_rows\":102,\"selected_bindings\":330,\"frame_rows\":[35,31,36]"
       <<",\"frame_bindings\":[112,109,109],\"row_board_pairs_examined\":11223"
       <<",\"unresolved\":"<<unresolved<<",\"used_supports\":"<<used.size()<<",\"forced_leaf_bindings\":"<<forced
       <<",\"actual_H7_interfaces\":113,\"special_X7\":90,\"special_O7\":30"
       <<",\"all_initial_X7_nonwinning\":true,\"all_selected_X_nonwinning\":true"
       <<",\"XY_line_automorphism_checked\":true,\"mirrored_actual_matching_checks\":"<<mirrored_checks
       <<",\"mirrored_matching_gate_complete\":"<<(selecting?"false":"true")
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
