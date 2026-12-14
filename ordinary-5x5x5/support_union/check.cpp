// Rebuild a complete degree-four support union from original masks.
// No discovery library, coverage input, saved graph or saved diagram is used.
#define main original_bulk_check_main
#include "../bulk_verify/check.cpp"
#undef main
#include <sys/resource.h>

struct Gap { std::uint64_t index; Bits extra; };

int main(int argc,char** argv){
  try {
    require(argc==2,"Usage: support_union_exact NORMALIZED_TABLE");
    rlimit memory{512ULL<<20,512ULL<<20};require(!setrlimit(RLIMIT_AS,&memory),"Cannot set memory limit");
    std::ifstream input(argv[1]);require(bool(input),"Cannot open table");
    std::string magic;input>>magic;require(magic=="FIVECUBE-BULK-V1","Unknown normalized format");
    int degree=integer(input,4),nx=integer(input,125),no=integer(input,125),nv=integer(input,125);
    auto nr=integer(input,250000);require(degree==4&&nx==4&&no==7&&nv==114&&nr>0,"Wrong position domain");
    Bits bx=read_cells(input,nx),bo=read_cells(input,no);std::vector<int> variables;
    Bits vm=read_cells(input,nv,&variables),board=(Bits(1)<<125)-1;
    require(!(bx&bo)&&vm==(board&~(bx|bo)),"Incomplete variable universe");
    auto lines=board_lines();require(!won(bx,lines)&&!won(bo,lines),"Terminal fixed position");
    std::array<int,125> ranks;ranks.fill(-1);for(int i=0;i<nv;++i)ranks[variables[i]]=i;
    std::uint64_t choose[126][5]{};for(int n=0;n<126;++n){choose[n][0]=1;for(int k=1;k<=4;++k)choose[n][k]=(n&&k<=n)?choose[n-1][k-1]+choose[n-1][k]:0;}
    auto index_of=[&](Bits x){std::uint64_t index=0;int k=0;while(x){int p=first(x);x&=x-1;require(ranks[p]>=0,"Variable outside domain");index+=choose[ranks[p]][++k];}require(k==4,"Wrong subset size");return index;};
    std::vector<std::uint64_t> winning;
    for(const auto& line:lines)if(!(line.mask&bo)){
      require(count(line.mask&bx)<=1,"Fixed X base is not independent");
      Bits need=line.mask&~bx;if(count(need)==4)winning.push_back(index_of(need));
    }
    std::sort(winning.begin(),winning.end());require(std::adjacent_find(winning.begin(),winning.end())==winning.end(),"Duplicate winning quad");
    std::uint64_t total=choose[nv][4],covered=0;require(total==6672876,"Unexpected domain size");
    std::vector<unsigned char> coverage(total);
    std::vector<Gap> gaps;
    bool sparse=false;std::uint64_t constraints=0,enumerated=0,matchings=0;
    Matching matcher;auto start=std::chrono::steady_clock::now();
    auto make_gaps=[&](){
      if(sparse){std::erase_if(gaps,[&](const Gap& g){return bool(coverage[g.index]);});return;}
      gaps.reserve(total-covered);
      for(int d=3;d<nv;++d)for(int c=2;c<d;++c)for(int b=1;b<c;++b)for(int a=0;a<b;++a){
        auto index=choose[d][4]+choose[c][3]+choose[b][2]+a;
        if(!coverage[index])gaps.push_back({index,bit(variables[a])|bit(variables[b])|bit(variables[c])|bit(variables[d])});
      }
      require(gaps.size()==total-covered,"Incomplete uncovered-family enumeration");sparse=true;
    };
    for(std::uint64_t number=0;number<nr;++number){
      Row row;int final_count=integer(input,125);require(final_count==8,"Incorrect O reply size");
      row.final_o=read_cells(input,8);require((row.final_o&bo)==bo&&!(row.final_o&bx),"Illegal O reply");
      require(!won(row.final_o,lines),"Unexpected ordinary O-win row");
      int axis=integer(input,2);std::array<std::uint32_t,5> masks{};for(auto&m:masks)m=integer(input,(1U<<25)-1);
      std::array<int,125> layer{};
      for(int p=0;p<125;++p){std::array<int,3> xyz{p/25,(p/5)%5,p%5};int local=0;for(int a=0;a<3;++a)if(a!=axis)local=5*local+xyz[a];layer[p]=xyz[axis];if(masks[layer[p]]&(1U<<local))row.local|=bit(p);}
      require(!(row.local&(bx|row.final_o)),"Occupied local support cell");
      for(auto&line:lines){if(line.mask&row.final_o)continue;bool planar=true;for(int p:line.cells)if(layer[p]!=layer[line.cells[0]])planar=false;if(!planar)row.crossing.push_back(line.mask&~(bx|row.final_o|row.local));}
      auto hall=fivecube_hall::build(row.crossing,4);require(hall.feasible,"No base transversal matching");
      constraints+=hall.cuts.size();
      Bits domain=vm&~(row.final_o|row.local|hall.mandatory);
      auto check=[&](Bits extra,std::uint64_t index){
        if(coverage[index])return;++enumerated;
        bool accepted;
        if(hall.supported)accepted=hall.accepts(extra);
        else{++matchings;accepted=matcher.check(row,extra);}
        if(accepted){coverage[index]=1;++covered;}
      };
      if(total-covered<100000){
        if(!sparse||total-covered<gaps.size()/2)make_gaps();
        for(auto&g:gaps)if(!coverage[g.index]&&!(g.extra&~domain))check(g.extra,g.index);
      }else{
        std::vector<int> ds;for(int p:variables)if(domain&bit(p))ds.push_back(p);
        int n=ds.size();
        for(int d=3;d<n;++d)for(int c=2;c<d;++c){Bits cd=bit(ds[c])|bit(ds[d]);auto base=choose[ranks[ds[d]]][4]+choose[ranks[ds[c]]][3];
          for(int b=1;b<c;++b){Bits bcd=cd|bit(ds[b]);auto index=base+choose[ranks[ds[b]]][2];
            for(int a=0;a<b;++a)check(bcd|bit(ds[a]),index+ranks[ds[a]]);
          }
        }
      }
      if((number+1)%2000==0)std::cout<<"UNION "<<number+1<<'/'<<nr<<" covered="<<covered<<'/'<<total<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<std::endl;
    }
    input>>std::ws;require(input.eof(),"Trailing normalized data");
    std::vector<std::uint64_t> missing;for(std::uint64_t i=0;i<total;++i)if(!coverage[i])missing.push_back(i);
    require(missing==winning,"The fresh union complement is not exactly the X-winning family");
    require(covered+winning.size()==total,"Coverage count mismatch");
    std::cout<<"VERIFIED fresh union "<<covered<<'/'<<total<<"; exact winning complement="<<winning.size()<<"; Hall conditions="<<constraints<<"; candidate checks="<<enumerated<<"; fallback matchings="<<matchings<<"; seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<std::endl;
    return 0;
  }catch(const std::exception&e){std::cerr<<"Verification failed: "<<e.what()<<std::endl;return 1;}
}
