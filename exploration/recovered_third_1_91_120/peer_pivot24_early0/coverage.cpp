// Candidate propagation only. Never a source proof or a saved-bitmap premise.
#define main published_bulk_checker_main
#include "bulk_verify/check.cpp"
#undef main
#include <cstring>

namespace pivot24_candidate {
class Coverage {
public:
    int total=0,degree=0;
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

    explicit Coverage(int which) {
        require(which==43||which==81||which==100,"frame");
        for(int p:{0,1,91,120})base|=bit(p);base|=bit(which);
        for(int p:{24,31,33,62,124})before|=bit(p);
        for(int p:{43,81,100})if(p!=which)before|=bit(p);
        degree=2;total=6328;
        require(!(base&before),"frame disjointness");
        for(int p=0;p<125;p++)if(!((base|before)&bit(p)))variables.push_back(p);
        require(variables.size()==113,"variable count");
        deleted.reserve(total);flags.reserve(total);coverage.assign(total,0);
        int fours=0;
        for(int j=1;j<113;j++)for(int i=0;i<j;i++){
            require(deleted.size()==std::size_t(i+j*(j-1)/2),"colex order");
            const Bits extra=bit(variables[i])|bit(variables[j]);
            const auto kind=classify(base|extra);
            require(kind==0||kind==2,"unexpected source classification");
            fours+=(kind==2);deleted.push_back(extra);flags.push_back(kind);
        }
        require(fours==(which==100?12:9),"four count");
        require(deleted.size()==std::size_t(total),"raw count");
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
        require(reply==-1,"fixed O7 source");
        require(axis>=0&&axis<3,"axis");
        Row row;row.final_o=before;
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
        const auto hall=fivecube_hall::build(row.crossing,degree);
        stats[0]=hall.feasible;stats[1]=hall.supported;stats[2]=hall.hall_subsets;
        if(!hall.feasible)return 0;
        const Bits forbidden=row.local|hall.mandatory;
        for(int index=0;index<total;index++){
            // Exact current-four exclusions remain zero; only quiet roots enter.
            if(flags[index]!=0||coverage[index])continue;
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
        for(int index:pending)require(!coverage[index]&&flags[index]==0,"staged state changed");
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
void* pivot24_new(int which){try{return new pivot24_candidate::Coverage(which);}catch(...){return nullptr;}}
void pivot24_delete(void* raw){delete static_cast<pivot24_candidate::Coverage*>(raw);}
int pivot24_probe(void* raw,int q,int axis,const std::uint32_t* masks,
                 std::uint64_t* lease,int* witness,std::uint64_t* stats){
    try{return static_cast<pivot24_candidate::Coverage*>(raw)->probe(q,axis,masks,lease,witness,stats);}
    catch(...){return -1;}
}
int pivot24_commit(void* raw,std::uint64_t lease,std::uint32_t token){
    try{return static_cast<pivot24_candidate::Coverage*>(raw)->commit(lease,token);}
    catch(...){return -1;}
}
int pivot24_discard(void* raw,std::uint64_t lease){
    try{static_cast<pivot24_candidate::Coverage*>(raw)->discard(lease);return 0;}
    catch(...){return -1;}
}
std::uint64_t pivot24_copy(void* raw,std::uint32_t* out){
    auto* c=static_cast<pivot24_candidate::Coverage*>(raw);
    std::copy(c->coverage.begin(),c->coverage.end(),out);return c->covered;
}
void pivot24_flags(void* raw,std::uint8_t* out){
    auto* c=static_cast<pivot24_candidate::Coverage*>(raw);
    std::copy(c->flags.begin(),c->flags.end(),out);
}
std::uint32_t pivot24_get(void* raw,int index){
    auto* c=static_cast<pivot24_candidate::Coverage*>(raw);
    return index>=0&&index<c->total?c->coverage[index]:0xffffffffU;
}
}
