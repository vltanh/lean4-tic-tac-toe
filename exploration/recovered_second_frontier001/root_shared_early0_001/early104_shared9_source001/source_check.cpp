// Fresh shared degree-two matching and all eighteen actual ordinary starts.
#define main published_bulk_checker_main
#include "bulk_verify/check.cpp"
#undef main
#include <map>
constexpr int supports=540,bindings_total=2862;
struct Entry {int frame,index,a,b,token,reply;};
struct Witness {int token,frame,index,a,b;};
static Bits holes(Bits x,Bits o,const std::vector<Line>& lines){
    Bits out=0;
    for(const auto& line:lines)if(!(line.mask&o)&&count(line.mask&x)==4)out|=line.mask&~x;
    return out;
}
static int xy_cell(int p){return 25*(p/5%5)+5*(p/25)+p%5;}
static Bits xy_bits(Bits cells){
    Bits out=0;for(int p=0;p<125;p++)if(cells&bit(p))out|=bit(xy_cell(p));return out;
}
struct Geometry {int first=0,counter=0,endpoint=0,equal=0,unequal=0,safe=0,pending=0,owin=0,handoff=0;};
int main(int argc,char** argv) try{
    require(argc==3,"usage: source_check --select|--check normalized");
    const bool selecting=std::string(argv[1])=="--select";
    require(selecting||std::string(argv[1])=="--check","mode");
    const auto lines=board_lines();
    std::set<Bits> line_masks,mapped_lines;
    for(const auto& line:lines){line_masks.insert(line.mask);mapped_lines.insert(xy_bits(line.mask));}
    require(line_masks==mapped_lines,"XY preserves every board line");
    for(int p=0;p<125;p++)require(xy_cell(xy_cell(p))==p,"XY board involution");
    const std::array<int,9> families{41,61,64,79,81,84,93,121,123};
    const std::set<int> family_set(families.begin(),families.end());
    const std::array<int,9> expected_equal{43,60,59,53,58,74,72,69,70};
    const std::array<int,9> expected_unequal{66,49,50,56,51,35,37,40,39};
    Bits shared=0,o6=0;for(int p:{0,1,20,60,120})shared|=bit(p);
    for(int p:{4,31,33,62,91,104})o6|=bit(p);
    const Bits o7=o6|bit(30);
    const std::array<Bits,3> base{shared,shared|bit(90)|bit(32),shared|bit(90)|bit(34)};
    const std::array<Bits,3> before{o6,o7|bit(34),o7|bit(32)};
    const std::array<int,3> row_counts{188,195,157};
    std::array<std::vector<int>,3> vars;
    std::array<std::vector<std::pair<int,int>>,3> pairs;
    std::array<std::vector<int>,3> selected_indices;
    for(int f=0;f<3;f++){
        for(int p=0;p<125;p++)if(!((base[f]|before[f])&bit(p)))vars[f].push_back(p);
        for(int z=1;z<int(vars[f].size());z++)for(int a=0;a<z;a++){
            const int p=vars[f][a],q=vars[f][z],i=int(pairs[f].size());
            pairs[f].push_back({p,q});
            if((family_set.count(p)||family_set.count(q))&&!(f==0&&(p==90||q==90)))selected_indices[f].push_back(i);
        }
    }
    require(vars[0].size()==114&&vars[1].size()==110&&vars[2]==vars[1],"three shared domains");
    require(pairs[0].size()==6441&&pairs[1].size()==5995&&pairs[2].size()==5995,"colex domains");
    require(selected_indices[0].size()==972&&selected_indices[1].size()==945&&selected_indices[2].size()==945,"selected physical boards");
    int initial=0;
    for(int v:families){
        const Bits x6=shared|bit(v),x7=x6|bit(90);
        require(!won(x6,lines)&&!won(o6,lines)&&!won(x7,lines)&&!won(o7,lines),"initial ordinary timing");
        require(holes(x7,o6,lines)==bit(30),"special forced O7");
        require(won(o7|bit(32)|bit(34),lines),"actual two-endpoint O counter");
        for(int p=0;p<125;p++)if(!((x6|o6)&bit(p))){require(!won(x6|bit(p),lines),"initial X7 win");initial++;}
    }
    require(initial==1017,"nine initial interfaces");
    std::vector<Row> rows;std::vector<int> frames,replies;
    std::vector<Entry> supplied;std::vector<Witness> supplied_witnesses;
    {
        std::ifstream in(argv[2]);require(bool(in),"normalized input");
        require(integer(in,supports)==supports,"exact declared support rows");
        for(int f=0;f<3;f++)for(int j=0;j<row_counts[f];j++){
            require(integer(in,2)==f,"canonical frame grouping");
            const int q=int(integer(in,124)),axis=int(integer(in,2));
            require(!((base[f]|before[f])&bit(q)),"occupied shared fixed reply");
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
            require(!(row.local&(base[f]|row.final_o)),"occupied shared fixed local support");
            for(const auto& line:lines){
                if(line.mask&row.final_o)continue;bool planar=true;
                for(int p:line.cells)if(layer[p]!=layer[line.cells[0]])planar=false;
                if(!planar)row.crossing.push_back(line.mask&~(base[f]|row.final_o|row.local));
            }
            rows.push_back(std::move(row));frames.push_back(f);replies.push_back(q);
        }
        if(!selecting){
            require(integer(in,bindings_total)==bindings_total,"declared selected bindings");
            for(int k=0;k<bindings_total;k++)supplied.push_back({
                int(integer(in,2)),int(integer(in,6440)),int(integer(in,124)),int(integer(in,124)),
                int(integer(in,supports)),int(integer(in,124))});
            require(integer(in,supports)==supports,"declared row witnesses");
            for(int k=0;k<supports;k++)supplied_witnesses.push_back({
                int(integer(in,supports)),int(integer(in,2)),int(integer(in,6440)),
                int(integer(in,124)),int(integer(in,124))});
        }
        std::string trailing;require(!(in>>trailing),"trailing normalized input");
    }
    Matching matching;std::vector<Entry> selected;std::vector<Witness> witnesses(supports,{0,0,0,0,0});
    std::set<int> used;int examined=0,unresolved=0,forced=0;
    for(int f=0;f<3;f++)for(int i:selected_indices[f]){
        const auto [a,b]=pairs[f][i];const Bits extra=bit(a)|bit(b),x=base[f]|extra;
        require(!won(x,lines)&&!(x&before[f]),"actual selected X board");
        int token=0,q=-1;
        for(int r=0;r<supports;r++){
            if(frames[r]!=f)continue;examined++;
            if(extra&(rows[r].local|rows[r].final_o))continue;
            if(!matching.check(rows[r],extra))continue;
            if(!witnesses[r].token)witnesses[r]={r+1,f,i,a,b};
            if(!token){token=r+1;q=replies[r];}
        }
        if(!token){unresolved++;selected.push_back({f,i,a,b,0,-1});continue;}
        require(!((x|before[f])&bit(q)),"legal selected reply");
        const Bits need=holes(x,before[f],lines);
        require(!need||need==bit(q),"selected reply blocks actual unique four");if(need)forced++;
        if(!selecting){
            const Entry e=supplied[selected.size()];
            require(e.frame==f&&e.index==i&&e.a==a&&e.b==b&&e.token==token&&e.reply==q,"fresh deterministic shared binding");
        }
        selected.push_back({f,i,a,b,token,q});used.insert(token);
    }
    require(selected.size()==bindings_total&&examined==515376,"complete shared selected domains");
    int mirrored_checks=0;
    if(!selecting){
        require(unresolved==0&&used.size()==supports&&forced==9,"complete actual selection");
        for(int r=0;r<supports;r++){
            const auto w=witnesses[r],v=supplied_witnesses[r];
            require(w.token==r+1&&v.token==w.token&&v.frame==w.frame&&v.index==w.index&&v.a==w.a&&v.b==w.b,"fresh exact row witness");
            require(matching.check(rows[r],bit(w.a)|bit(w.b)),"independent current row matching");
        }
        for(const auto& e:selected)require(matching.check(rows[e.token-1],bit(e.a)|bit(e.b)),"independent current binding matching");
        std::vector<Row> mirrored(supports);
        for(int r=0;r<supports;r++){
            mirrored[r].final_o=xy_bits(rows[r].final_o);mirrored[r].local=xy_bits(rows[r].local);
            for(Bits edge:rows[r].crossing)mirrored[r].crossing.push_back(xy_bits(edge));
        }
        auto mirror_check=[&](int f,int token,int a,int b,int reply){
            const auto& row=mirrored[token-1];const Bits extra=bit(xy_cell(a))|bit(xy_cell(b));
            const int q=xy_cell(reply);const Bits xx=xy_bits(base[f])|extra,oo=xy_bits(before[f]);
            require(!won(xx,lines)&&!(xx&row.final_o)&&!(xx&row.local),"mirrored actual selected board");
            require(row.final_o==(oo|bit(q))&&!((xx|oo)&bit(q)),"mirrored legal selected reply");
            const Bits need=holes(xx,oo,lines);require(!need||need==bit(q),"mirrored forced reply");
            require(matching.check(row,extra),"fresh mirrored actual matching");mirrored_checks++;
        };
        for(const auto& w:witnesses)mirror_check(w.frame,w.token,w.a,w.b,replies[w.token-1]);
        for(const auto& e:selected)mirror_check(e.frame,e.token,e.a,e.b,e.reply);
        require(mirrored_checks==3402,"complete mirrored row and binding checks");
    }
    std::array<Geometry,2> geometry{};
    if(!selecting){
        std::map<std::pair<int,int>,Entry> lookup;
        for(const auto& e:selected)require(lookup.emplace(std::make_pair(e.frame,e.index),e).second,"unique selected key");
        auto index=[&](int f,int a,int b){
            auto ia=std::find(vars[f].begin(),vars[f].end(),a),ib=std::find(vars[f].begin(),vars[f].end(),b);
            require(ia!=vars[f].end()&&ib!=vars[f].end()&&ia!=ib,"family colex variables");
            int p=int(ia-vars[f].begin()),q=int(ib-vars[f].begin());if(p>q)std::swap(p,q);
            return q*(q-1)/2+p;
        };
        for(int mirror=0;mirror<2;mirror++){
            auto point=[&](int p){return mirror?xy_cell(p):p;};
            auto board=[&](Bits x){return mirror?xy_bits(x):x;};
            auto legal=[&](Bits xx,Bits oo,int q){return !won(xx,lines)&&!((xx|oo)&bit(q));};
            auto& n=geometry[mirror];
            for(int k=0;k<9;k++){
                const int v=families[k];const Bits x6=shared|bit(v),x7=x6|bit(90);int equal=0,unequal=0,endpoint=0;
                for(int p=0;p<125;p++)if(!((x6|o6)&bit(p))){
                    const int q=p==90?30:lookup.at({0,index(0,v,p)}).reply;
                    require(legal(board(x6|bit(p)),board(o6),point(q)),"actual first ordinary callback");
                    require(!won(board(o6|bit(q)),lines),"first O reply nonterminal");n.first++;
                }
                for(int p=0;p<125;p++)if(!((x7|o7)&bit(p))){
                    const Bits xx=x7|bit(p);int q;
                    if(p==32||p==34){q=p==32?34:32;endpoint++;n.endpoint++;}
                    else{
                        const int ql=lookup.at({1,index(1,v,p)}).reply,qr=lookup.at({2,index(2,v,p)}).reply;
                        require(legal(board(xx|bit(32)),board(o7|bit(34)),point(ql)),"actual left preview board");
                        require(legal(board(xx|bit(34)),board(o7|bit(32)),point(qr)),"actual right preview board");
                        if(ql==qr){q=ql;equal++;n.equal++;}
                        else{
                            q=34;unequal++;n.unequal++;
                            for(int t=0;t<125;t++)if(!((xx|o7)&bit(t))){
                                require(!won(board(xx|bit(t)),lines),"actual safeNext X callback");n.safe++;
                            }
                            const Bits oo=o7|bit(34);
                            for(int t=0;t<125;t++)if(!((xx|oo)&bit(t))){
                                const int reply=t==32?ql:32;const Bits xxx=xx|bit(t);
                                require(legal(board(xxx),board(oo),point(reply)),"actual pending X-before-O callback");
                                require(won(board(oo|bit(reply)),lines)==(t!=32),"actual pending terminal timing");n.pending++;
                                if(t==32)n.handoff++;else n.owin++;
                            }
                        }
                    }
                    require(legal(board(xx),board(o7),point(q))&&!won(board(o7|bit(q)),lines),"initial counter callback");
                    n.counter++;
                }
                require(endpoint==2&&equal==expected_equal[k]&&unequal==expected_unequal[k],"fresh per-family counter census");
            }
            require(n.first==1017&&n.counter==999&&n.endpoint==18&&n.equal==558&&n.unequal==423,"all ordinary initial callbacks");
            require(n.safe==46530&&n.pending==46107&&n.owin==45684&&n.handoff==423,"all pending actual callbacks");
        }
    }
    std::cout<<"{\"format\":\"EARLY104-SHARED9-NATIVE-V1\",\"candidate_selection_only\":"<<(selecting?"true":"false")
       <<",\"complete_matching_binding_gate\":"<<(selecting?"false":"true")
       <<",\"support_rows\":540,\"selected_bindings\":2862,\"family_bindings\":2970,\"frame_rows\":[188,195,157]"
       <<",\"frame_bindings\":[972,945,945],\"row_board_pairs_examined\":515376"
       <<",\"unresolved\":"<<unresolved<<",\"used_supports\":"<<used.size()<<",\"forced_leaf_bindings\":"<<forced
       <<",\"actual_H7_interfaces\":1017,\"special_X7\":90,\"special_O7\":30"
       <<",\"all_initial_X7_nonwinning\":true,\"all_selected_X_nonwinning\":true"
       <<",\"XY_line_automorphism_checked\":true,\"mirrored_actual_matching_checks\":"<<mirrored_checks
       <<",\"mirrored_matching_gate_complete\":"<<(selecting?"false":"true")
       <<",\"initial_and_pending_actual_geometry_checked\":"<<(selecting?"false":"true")
       <<",\"ordinary_geometry\":[";
    for(int m=0;m<2;m++){
        if(m)std::cout<<",";const auto& n=geometry[m];
        std::cout<<"{\"orientation\":\""<<(m?"XY":"canonical")<<"\",\"first\":"<<n.first
            <<",\"counter\":"<<n.counter<<",\"endpoint\":"<<n.endpoint<<",\"equal\":"<<n.equal<<",\"unequal\":"<<n.unequal
            <<",\"safe_next\":"<<n.safe<<",\"pending\":"<<n.pending<<",\"OWIN\":"<<n.owin<<",\"pure_handoff\":"<<n.handoff<<"}";
    }
    std::cout<<"],\"saved_candidate_selector_used\":false,\"bindings\":[";
    for(std::size_t k=0;k<selected.size();k++){
        if(k)std::cout<<",";const auto& e=selected[k];
        std::cout<<"{\"frame\":"<<e.frame<<",\"index\":"<<e.index<<",\"cells\":["<<e.a<<","<<e.b<<"]"
          <<",\"token\":"<<e.token<<",\"reply\":"<<e.reply<<"}";
    }
    std::cout<<"],\"row_witnesses\":[";
    for(int r=0;r<supports;r++){
        if(r)std::cout<<",";const auto& w=witnesses[r];
        std::cout<<"{\"token\":"<<w.token<<",\"frame\":"<<w.frame<<",\"index\":"<<w.index<<",\"cells\":["<<w.a<<","<<w.b<<"]}";
    }
    std::cout<<"]}\n";return 0;
}catch(const std::exception& e){std::cerr<<e.what()<<'\n';return 1;}
