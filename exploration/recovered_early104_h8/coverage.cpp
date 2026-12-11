// Candidate propagation only. Never a source proof or a saved-bitmap premise.
#define main published_bulk_checker_main
#include "../../ordinary-5x5x5/bulk_verify/check.cpp"
#undef main
#include <cstring>

namespace early104_candidate {
constexpr int total=234136;
class Coverage {
public:
    Bits base=0,before=0;
    std::vector<int> variables;
    std::vector<Bits> deleted;
    std::vector<std::uint8_t> flags;
    std::vector<std::uint32_t> coverage;
    std::vector<int> pending;
    std::vector<Line> lines=board_lines();
    Matching matching;
    std::uint64_t nonce=0,covered=0;
    std::uint32_t committed_rows=0;

    Coverage(int ghost) {
        require(ghost==63||ghost==123,"ghost");
        for(int p:{0,1,4,104,ghost})base|=bit(p);
        for(int p:{3,20,33,62,93,186-ghost,100})before|=bit(p);
        require(!(base&before),"frame disjointness");
        for(int p=0;p<125;p++)if(!((base|before)&bit(p)))variables.push_back(p);
        require(variables.size()==113,"variable count");
        deleted.reserve(total);flags.reserve(total);coverage.assign(total,0);
        std::array<int,4> counts{};
        int index=0;
        for(int k=2;k<113;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++){
            require(index==i+j*(j-1)/2+k*(k-1)*(k-2)/6,"colex order");
            Bits extra=bit(variables[i])|bit(variables[j])|bit(variables[k]);
            auto kind=classify(base|extra);
            deleted.push_back(extra);flags.push_back(kind);counts[kind]++;index++;
        }
        require(index==total,"raw count");
        for(int i=0;i<total;i++)require((flags[i]==1)==(i==55796||i==58307),"exact X-win exclusions");
        require(counts==std::array<int,4>{233416,2,712,6},"independent geometry counts");
    }

    std::uint8_t classify(Bits x) const {
        bool four=false;
        std::vector<Bits> tails;
        for(const auto& line:lines){
            if(line.mask&before)continue;
            int n=count(line.mask&x);
            if(n==5)return 1;
            if(n==4)four=true;
            else if(n==3)tails.push_back(line.mask&~x);
        }
        if(four)return 2;
        for(std::size_t i=0;i<tails.size();i++)for(std::size_t j=0;j<i;j++)
            if(tails[i]!=tails[j]&&(tails[i]&tails[j]))return 3;
        return 0;
    }

    int probe(int reply,int axis,const std::uint32_t* masks,
              std::uint64_t* lease,int* witness,std::uint64_t* stats) {
        pending.clear();nonce++;*lease=nonce;*witness=-1;
        std::fill(stats,stats+5,0);
        require(reply>=0&&reply<125&&!((base|before)&bit(reply)),"legal fixed reply");
        require(axis>=0&&axis<3,"axis");
        Row row;row.final_o=before|bit(reply);
        std::array<int,125> layer{};
        for(int z=0;z<5;z++)require(masks[z]<(1U<<25),"mask range");
        for(int p=0;p<125;p++){
            const int c[3]={p/25,p/5%5,p%5};layer[p]=c[axis];int local=0;
            for(int a=0;a<3;a++)if(a!=axis)local=5*local+c[a];
            if(masks[layer[p]]&(1U<<local))row.local|=bit(p);
        }
        if(row.local&(base|row.final_o))return 0;
        for(const auto& line:lines){
            if(line.mask&row.final_o)continue;
            bool planar=true;
            for(int p:line.cells)if(layer[p]!=layer[line.cells[0]])planar=false;
            if(!planar)row.crossing.push_back(line.mask&~(base|row.final_o|row.local));
        }
        const auto hall=fivecube_hall::build(row.crossing,3);
        stats[0]=hall.feasible;stats[1]=hall.supported;stats[2]=hall.hall_subsets;
        if(!hall.feasible)return 0;
        const Bits forbidden=row.local|bit(reply)|hall.mandatory;
        for(int index=0;index<total;index++){
            // Ordinary H8 source: retain all nonwinning states, including forced holes and forks.
            if(flags[index]==1||coverage[index])continue;
            const Bits extra=deleted[index];
            if(extra&forbidden)continue;
            bool yes;
            if(hall.supported)yes=hall.accepts(extra);
            else{yes=matching.check(row,extra);stats[3]++;}
            if(!yes)continue;
            if(pending.empty()){
                require(matching.check(row,extra),"fresh witness/Hall disagreement");
                stats[4]++;*witness=index;
            }
            pending.push_back(index);
        }
        return int(pending.size());
    }

    int commit(std::uint64_t lease,std::uint32_t token) {
        require(lease==nonce,"stale probe lease");
        require(!pending.empty(),"empty probe commit");
        require(token==committed_rows+1&&token<0xfffffffeU,"original token order");
        // Check the whole staged set before writing even one token.
        for(int index:pending)require(!coverage[index]&&flags[index]!=1,"staged state changed");
        const int gain=int(pending.size());
        for(int index:pending)coverage[index]=token;
        covered+=gain;committed_rows=token;pending.clear();nonce++;
        return gain;
    }

    void discard(std::uint64_t lease) {
        require(lease==nonce,"stale discard lease");
        pending.clear();nonce++;
    }
};
}

extern "C" {
void* early104_new(int ghost){try{return new early104_candidate::Coverage(ghost);}catch(...){return nullptr;}}
void early104_delete(void* raw){delete static_cast<early104_candidate::Coverage*>(raw);}
int early104_probe(void* raw,int q,int axis,const std::uint32_t* masks,
                 std::uint64_t* lease,int* witness,std::uint64_t* stats){
    try{return static_cast<early104_candidate::Coverage*>(raw)->probe(q,axis,masks,lease,witness,stats);}
    catch(...){return -1;}
}
int early104_commit(void* raw,std::uint64_t lease,std::uint32_t token){
    try{return static_cast<early104_candidate::Coverage*>(raw)->commit(lease,token);}
    catch(...){return -1;}
}
int early104_discard(void* raw,std::uint64_t lease){
    try{static_cast<early104_candidate::Coverage*>(raw)->discard(lease);return 0;}
    catch(...){return -1;}
}
std::uint64_t early104_copy(void* raw,std::uint32_t* out){
    auto* c=static_cast<early104_candidate::Coverage*>(raw);
    std::copy(c->coverage.begin(),c->coverage.end(),out);return c->covered;
}
void early104_flags(void* raw,std::uint8_t* out){
    auto* c=static_cast<early104_candidate::Coverage*>(raw);
    std::copy(c->flags.begin(),c->flags.end(),out);
}
std::uint32_t early104_get(void* raw,int index){
    auto* c=static_cast<early104_candidate::Coverage*>(raw);
    return index>=0&&index<early104_candidate::total?c->coverage[index]:0xffffffffU;
}
}
