// Complete geometric binding and fresh matching of the finite H8 residual.
// The pure core and the fixed81 published policy are independently bound by Python.
#define main public_bulk_main
#include "../../../../ordinary-5x5x5/bulk_verify/check.cpp"
#undef main
#include <sys/resource.h>
#include <tuple>
static int c2(int n){return n*(n-1)/2;}
static int c3(int n){return n*(n-1)*(n-2)/6;}
static int c4(int n){return n*(n-1)*(n-2)*(n-3)/24;}
static int i3(int a,int b,int c){return a+c2(b)+c3(c);}
static int category(Bits x,Bits o,const std::vector<Line>&lines){
    bool four=false;std::vector<Bits>tails;
    for(const auto&line:lines){if(line.mask&o)continue;int n=count(line.mask&x);
        if(n==5)return 1;if(n==4)four=true;if(n==3)tails.push_back(line.mask&~x);}
    if(four)return 2;
    for(std::size_t i=0;i<tails.size();i++)for(std::size_t j=0;j<i;j++)
        if(tails[i]!=tails[j]&&(tails[i]&tails[j]))return 3;
    return 0;
}
static std::vector<std::uint32_t> binary(const char*name,int n){
    std::ifstream in(name,std::ios::binary);require(bool(in),"binary input");std::vector<std::uint32_t>out(n);
    for(auto&t:out){t=0;for(int b=0;b<4;b++){int c=in.get();require(c!=EOF,"short binary");t|=std::uint32_t((unsigned char)c)<<(8*b);}}
    require(in.get()==EOF,"trailing binary");return out;
}
static void u32(std::ostream&out,std::uint32_t v){for(int j=0;j<4;j++)out.put(char((v>>(8*j))&255));}
int main(int argc,char**argv)try{
    require(argc==5,"usage: extension_check core.coverage h8_input h8.coverage callbacks.bin");
    rlimit cap{512ULL<<20,512ULL<<20};require(setrlimit(RLIMIT_AS,&cap)==0,"AS cap");
    const auto lines=board_lines();Bits base=0,o=0;
    for(int p:{0,1,83,91})base|=bit(p);for(int p:{4,20,33,41,43,62,104})o|=bit(p);
    std::vector<int>vars;for(int p=0;p<125;p++)if(!((base|o)&bit(p)))vars.push_back(p);
    require(vars.size()==114,"variables");auto core=binary(argv[1],c3(114));
    std::vector<std::uint8_t>flags(c3(114)),known(c3(114)),needs(c3(114));
    std::array<int,4>classes{};int direct=0,prior=0,projected=0;
    for(int k=2;k<114;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++){
        int n=i3(i,j,k);Bits x=base|bit(vars[i])|bit(vars[j])|bit(vars[k]);flags[n]=category(x,o,lines);classes[flags[n]]++;
        require(!core[n]||!flags[n],"unsafe core entry");known[n]=!flags[n]&&bool(x&bit(81));
        if(core[n])direct++;else if(!flags[n]){if(known[n])prior++;else{needs[n]=1;projected++;}}
    }
    require(classes==std::array<int,4>{239750,2,706,6},"full independent source census");
    std::ifstream in(argv[2]);require(bool(in),"normalized H8 input");
    int nr=int(integer(in,100000)),ni=int(integer(in,c4(114)));require(nr>0&&ni>0,"H8 dimensions");
    std::vector<Row>rows;std::vector<int>replies;
    for(int r=0;r<nr;r++){
        int q=int(integer(in,124)),axis=int(integer(in,2));require(!((base|o)&bit(q)),"occupied H8 reply");
        std::array<std::uint32_t,5>masks{};for(auto&m:masks)m=std::uint32_t(integer(in,(1U<<25)-1));
        Row row;row.final_o=o|bit(q);std::array<int,125>layer{};
        for(int p=0;p<125;p++){
            std::array<int,3>c{p/25,p/5%5,p%5};layer[p]=c[axis];int local=0;
            for(int a=0;a<3;a++)if(a!=axis)local=5*local+c[a];
            if(masks[layer[p]]&(1U<<local))row.local|=bit(p);
        }
        require(!(row.local&(base|row.final_o)),"fixed local collision");
        for(const auto&line:lines){
            if(line.mask&row.final_o)continue;bool planar=true;
            for(int p:line.cells)if(layer[p]!=layer[line.cells[0]])planar=false;
            if(!planar)row.crossing.push_back(line.mask&~(base|row.final_o|row.local));
        }
        rows.push_back(std::move(row));replies.push_back(q);
    }
    std::vector<int>indices(ni);int prev=-1;for(auto&i:indices){i=int(integer(in,c4(114)-1));require(i>prev,"H8 index order");prev=i;}
    std::string extra;require(!(in>>extra),"trailing H8 input");auto tokens=binary(argv[3],ni);
    for(auto t:tokens)require(t>0&&t<=rows.size(),"incomplete H8 token");
    struct Callback{std::uint32_t token,seed,quartet;};std::vector<Callback>callbacks;
    std::set<int>used;Matching match;int h8cursor=0;std::uint64_t ordered=0,quadruples=0,core_calls=0,known_calls=0,hallchecks=0;
    for(int z=3;z<114;z++)for(int c=2;c<z;c++)for(int b=1;b<c;b++)for(int a=0;a<b;a++){
        int qi=a+c2(b)+c3(c)+c4(z);std::array<int,4>ts{i3(a,b,c),i3(a,b,z),i3(a,c,z),i3(b,c,z)};
        int required=0;for(int t:ts)required+=needs[t];if(!required)continue;
        ordered+=required;quadruples++;Bits x=base|bit(vars[a])|bit(vars[b])|bit(vars[c])|bit(vars[z]);
        require(!won(x,lines),"safe predecessor produced an X win");
        std::pair<std::uint32_t,int>best{0xffffffffU,-1};int old=-1;
        for(int t:ts){if(core[t]&&std::pair<std::uint32_t,int>{core[t],t}<best)best={core[t],t};if(known[t]&&(old<0||t<old))old=t;}
        if(best.second>=0){callbacks.push_back({best.first,std::uint32_t(best.second),std::uint32_t(qi)});core_calls++;continue;}
        if(old>=0){callbacks.push_back({0xffffffffU,std::uint32_t(old),std::uint32_t(qi)});known_calls++;continue;}
        require(h8cursor<ni&&indices[h8cursor]==qi,"exact H8 residual domain");
        int token=tokens[h8cursor++];auto&row=rows[token-1];Bits removed=x&~base;
        require(!(x&bit(replies[token-1]))&&!(removed&row.local),"actual H8 occupied collision");
        require(match.check(row,removed),"actual H8 fresh matching failed");
        if(!row.hall_ready){row.hall=fivecube_hall::build(row.crossing,4);row.hall_ready=true;}
        if(row.hall.supported){require(row.hall.accepts(removed),"H8 Hall disagreement");hallchecks++;}
        used.insert(token);
    }
    require(h8cursor==ni&&used.size()==rows.size(),"unused H8 entry or original");
    require(ordered==std::uint64_t(projected)*111,"all ordered projected child bindings");
    std::sort(callbacks.begin(),callbacks.end(),[](const auto&a,const auto&b){return std::tie(a.token,a.seed,a.quartet)<std::tie(b.token,b.seed,b.quartet);});
    std::ofstream out(argv[4],std::ios::binary);require(bool(out),"callback output");
    for(auto r:callbacks){u32(out,r.token);u32(out,r.seed);u32(out,r.quartet);}require(bool(out),"callback output failure");
    std::cout<<"{\"binding_complete\":true,\"safe_roots\":239750,\"pure_core_roots\":"<<direct
      <<",\"published_fixed81_roots\":"<<prior<<",\"new_projection_roots\":"<<projected
      <<",\"ordered_projection_child_bindings\":"<<ordered<<",\"unique_projection_quartets\":"<<quadruples
      <<",\"pure_core_callback_quartets\":"<<core_calls<<",\"published_callback_quartets\":"<<known_calls
      <<",\"fresh_H8_matchings\":"<<ni<<",\"H8_Hall_agreement\":"<<hallchecks
      <<",\"used_H8_originals\":"<<used.size()<<",\"callback_records\":"<<callbacks.size()<<"}\n";
    return 0;
}catch(const std::exception&e){std::cerr<<e.what()<<'\n';return 1;}
