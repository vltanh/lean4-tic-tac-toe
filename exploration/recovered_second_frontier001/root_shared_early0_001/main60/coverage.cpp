// Candidate-only degree-four Hall propagation with a fresh matched witness.
// No saved selector or coverage bitmap is accepted as an input premise.
#define main published_bulk_checker_main
#include "bulk_verify/check.cpp"
#undef main
#include <cstring>

namespace shared_early0_main60_candidate {
constexpr int total=7160245;
struct PackedCoverage {
    std::vector<std::uint64_t> words=std::vector<std::uint64_t>((total+63)/64+3);
    void set(int i){require(i>=0&&i<total,"bit index");words[i/64]|=1ULL<<(i%64);}
    Bits window(std::uint64_t start)const{
        require(start<total,"window index");const auto n=start/64;const unsigned s=start%64;
        if(!s)return Bits(words[n])|(Bits(words[n+1])<<64);
        const auto lo=(words[n]>>s)|(words[n+1]<<(64-s));
        const auto hi=(words[n+1]>>s)|(words[n+2]<<(64-s));
        return Bits(lo)|(Bits(hi)<<64);
    }
};
class Coverage {
public:
    Bits base=0,before=0,variables_mask=0;
    std::vector<int> variables;
    std::array<int,125> rank{};
    std::uint64_t choose[117][5]{};
    std::vector<std::uint8_t> flags;
    std::vector<std::uint32_t> coverage;
    std::vector<int> pending;
    std::vector<Line> lines=board_lines();
    Matching matching;PackedCoverage marked;
    std::uint64_t nonce=0,covered=0;
    std::uint32_t committed_rows=0;

    Coverage(){
        for(int p:{0,1,120})base|=bit(p);
        for(int p:{4,31,33,60,62,91})before|=bit(p);
        rank.fill(-1);
        for(int p=0;p<125;p++)if(!((base|before)&bit(p))){rank[p]=variables.size();variables.push_back(p);variables_mask|=bit(p);}
        require(variables.size()==116,"variable count");
        for(int n=0;n<=116;n++){
            choose[n][0]=1;
            for(int k=1;k<=4;k++)if(n)choose[n][k]=choose[n-1][k]+choose[n-1][k-1];
        }
        require(choose[116][4]==total,"raw count");
        flags.resize(total);coverage.assign(total,0);std::array<std::uint64_t,4> counts{};
        int index=0;
        for(int l=3;l<116;l++)for(int k=2;k<l;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++){
            require(index==i+choose[j][2]+choose[k][3]+choose[l][4],"colex order");
            Bits extra=bit(variables[i])|bit(variables[j])|bit(variables[k])|bit(variables[l]);
            auto kind=classify(base|extra);flags[index]=kind;counts[kind]++;
            if(kind==1)marked.set(index);
            index++;
        }
        require(index==total&&counts==std::array<std::uint64_t,4>{7154957,11,5223,54},"independent complete census");
    }
    std::uint8_t classify(Bits x)const{
        bool four=false;std::vector<Bits> tails;
        for(const auto& line:lines){
            if(line.mask&before)continue;const int n=count(line.mask&x);
            if(n==5)return 1;
            if(n==4)four=true;else if(n==3)tails.push_back(line.mask&~x);
        }
        if(four)return 2;
        for(std::size_t i=0;i<tails.size();i++)for(std::size_t j=0;j<i;j++)
            if(tails[i]!=tails[j]&&(tails[i]&tails[j]))return 3;
        return 0;
    }
    Bits project(Bits x)const{
        Bits result=0;
        while(x){int p;
            if(std::uint64_t(x))p=__builtin_ctzll(std::uint64_t(x));
            else p=64+__builtin_ctzll(std::uint64_t(x>>64));
            x&=x-1;require(rank[p]>=0,"project outside variables");result|=Bits(1)<<rank[p];}
        return result;
    }
    Bits actual(Bits x)const{
        Bits result=0;
        while(x){int p;
            if(std::uint64_t(x))p=__builtin_ctzll(std::uint64_t(x));
            else p=64+__builtin_ctzll(std::uint64_t(x>>64));
            x&=x-1;require(p<116,"rank range");result|=bit(variables[p]);}
        return result;
    }
    int probe(int reply,int axis,const std::uint32_t* masks,
              std::uint64_t* lease,int* witness,std::uint64_t* stats){
        pending.clear();nonce++;*lease=nonce;*witness=-1;std::fill(stats,stats+5,0);
        require(reply>=0&&reply<125&&!((base|before)&bit(reply)),"legal fixed reply");
        require(axis>=0&&axis<3,"axis");Row row;row.final_o=before|bit(reply);
        std::array<int,125> layer{};
        for(int z=0;z<5;z++)require(masks[z]<(1U<<25),"mask range");
        for(int p=0;p<125;p++){
            const int c[3]={p/25,p/5%5,p%5};layer[p]=c[axis];int local=0;
            for(int a=0;a<3;a++)if(a!=axis)local=5*local+c[a];
            if(masks[layer[p]]&(1U<<local))row.local|=bit(p);
        }
        if(row.local&(base|row.final_o))return 0;
        for(const auto& line:lines){
            if(line.mask&row.final_o)continue;bool planar=true;
            for(int p:line.cells)if(layer[p]!=layer[line.cells[0]])planar=false;
            if(!planar)row.crossing.push_back(line.mask&~(base|row.final_o|row.local));
        }
        const auto hall=fivecube_hall::build(row.crossing,4);
        stats[0]=hall.feasible;stats[1]=hall.supported;stats[2]=hall.hall_subsets;
        if(!hall.feasible)return 0;
        const Bits domain=variables_mask&~(row.local|row.final_o|hall.mandatory);
        const Bits ranked=project(domain);std::vector<int> ds;
        for(int p:variables)if(domain&bit(p))ds.push_back(rank[p]);
        std::vector<fivecube_hall::Cut> cuts;
        for(const auto& cut:hall.cuts)cuts.push_back({project(cut.cells),cut.allowance});
        const int n=ds.size();
        for(int dd=3;dd<n;dd++)for(int cc=2;cc<dd;cc++){
            const Bits cd=(Bits(1)<<ds[cc])|(Bits(1)<<ds[dd]);
            const auto base_index=choose[ds[dd]][4]+choose[ds[cc]][3];
            for(int bb=1;bb<cc;bb++){
                const int rb=ds[bb];const auto start=base_index+choose[rb][2];
                Bits allowed=ranked&((Bits(1)<<rb)-1)&~marked.window(start);
                if(!allowed)continue;
                const Bits partial=cd|(Bits(1)<<rb);
                if(hall.supported){
                    for(const auto& cut:cuts){
                        const int used=count(partial&cut.cells);
                        if(used>cut.allowance){allowed=0;break;}
                        if(used==cut.allowance){allowed&=~cut.cells;if(!allowed)break;}
                    }
                }else{
                    const Bits fixed=actual(partial);Bits remaining=allowed;
                    while(remaining){
                        int r;
                        if(std::uint64_t(remaining))r=__builtin_ctzll(std::uint64_t(remaining));
                        else r=64+__builtin_ctzll(std::uint64_t(remaining>>64));
                        remaining&=remaining-1;stats[3]++;
                        if(!matching.check(row,fixed|bit(variables[r])))allowed&=~(Bits(1)<<r);
                    }
                }
                while(allowed){
                    int r;
                    if(std::uint64_t(allowed))r=__builtin_ctzll(std::uint64_t(allowed));
                    else r=64+__builtin_ctzll(std::uint64_t(allowed>>64));
                    allowed&=allowed-1;const int index=int(start+r);
                    require(index>=0&&index<total&&!coverage[index]&&flags[index]!=1,"candidate window binding");
                    if(pending.empty()){
                        require(matching.check(row,actual(partial|(Bits(1)<<r))),"fresh witness/Hall disagreement");
                        stats[4]++;*witness=index;
                    }
                    pending.push_back(index);
                }
            }
        }
        return pending.size();
    }
    int commit(std::uint64_t lease,std::uint32_t token){
        require(lease==nonce&&!pending.empty(),"stale or empty commit");
        require(token==committed_rows+1&&token<0xfffffffeU,"token order");
        for(int index:pending)require(!coverage[index]&&flags[index]!=1,"staged state changed");
        const int gain=pending.size();
        for(int index:pending){coverage[index]=token;marked.set(index);}
        covered+=gain;committed_rows=token;pending.clear();nonce++;return gain;
    }
    void discard(std::uint64_t lease){require(lease==nonce,"stale discard");pending.clear();nonce++;}
};
}
extern "C"{
void* shared_early0_main60_new(){try{return new shared_early0_main60_candidate::Coverage();}catch(...){return nullptr;}}
void shared_early0_main60_delete(void* raw){delete static_cast<shared_early0_main60_candidate::Coverage*>(raw);}
int shared_early0_main60_probe(void* raw,int q,int axis,const std::uint32_t* masks,std::uint64_t* lease,int* witness,std::uint64_t* stats){
    try{return static_cast<shared_early0_main60_candidate::Coverage*>(raw)->probe(q,axis,masks,lease,witness,stats);}catch(...){return -1;}}
int shared_early0_main60_commit(void* raw,std::uint64_t lease,std::uint32_t token){
    try{return static_cast<shared_early0_main60_candidate::Coverage*>(raw)->commit(lease,token);}catch(...){return -1;}}
int shared_early0_main60_discard(void* raw,std::uint64_t lease){
    try{static_cast<shared_early0_main60_candidate::Coverage*>(raw)->discard(lease);return 0;}catch(...){return -1;}}
std::uint64_t shared_early0_main60_copy(void* raw,std::uint32_t* out){auto* c=static_cast<shared_early0_main60_candidate::Coverage*>(raw);std::copy(c->coverage.begin(),c->coverage.end(),out);return c->covered;}
void shared_early0_main60_flags(void* raw,std::uint8_t* out){auto* c=static_cast<shared_early0_main60_candidate::Coverage*>(raw);std::copy(c->flags.begin(),c->flags.end(),out);}
std::uint32_t shared_early0_main60_get(void* raw,int index){auto* c=static_cast<shared_early0_main60_candidate::Coverage*>(raw);return index>=0&&index<shared_early0_main60_candidate::total?c->coverage[index]:0xffffffffU;}
}
