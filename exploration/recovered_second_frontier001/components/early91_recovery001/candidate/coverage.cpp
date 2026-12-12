// Candidate propagation only. Never a source proof or a saved-bitmap premise.
#define main published_bulk_checker_main
#include "bulk_verify/check.cpp"
#undef main
#include <cstring>

namespace recovered_early91_candidate {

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

    static int choose(int n,int k){
        if(k==0)return 1;if(k==1)return n;if(k==2)return n*(n-1)/2;
        require(k==3,"degree");return n*(n-1)*(n-2)/6;
    }
    Coverage(int nb,const int* bb,int no,const int* oo) {
        require(nb>=1&&no>=1&&no<63,"frame sizes");
        for(int i=0;i<nb;i++){require(bb[i]>=0&&bb[i]<125,"base cell");base|=bit(bb[i]);}
        for(int i=0;i<no;i++){require(oo[i]>=0&&oo[i]<125,"O cell");before|=bit(oo[i]);}
        require(count(base)==nb&&count(before)==no&&!(base&before),"frame disjointness");
        degree=no+1-nb;require(degree>=0&&degree<=3,"degree range");
        for(int p=0;p<125;p++)if(!((base|before)&bit(p)))variables.push_back(p);
        const int n=int(variables.size());total=choose(n,degree);
        deleted.reserve(total);flags.reserve(total);coverage.assign(total,0);
        auto append=[&](Bits extra){deleted.push_back(extra);flags.push_back(classify(base|extra));};
        if(degree==0)append(0);
        if(degree==1)for(int i=0;i<n;i++)append(bit(variables[i]));
        if(degree==2)for(int j=1;j<n;j++)for(int i=0;i<j;i++){
            require(int(deleted.size())==i+choose(j,2),"colex2");
            append(bit(variables[i])|bit(variables[j]));
        }
        if(degree==3)for(int k=2;k<n;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++){
            require(int(deleted.size())==i+choose(j,2)+choose(k,3),"colex3");
            append(bit(variables[i])|bit(variables[j])|bit(variables[k]));
        }
        require(int(deleted.size())==total,"raw count");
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
        if(four){
            Bits expected_base=bit(1)|bit(91)|bit(93)|bit(123);
            Bits expected_o=bit(0)|bit(24)|bit(31)|bit(33)|bit(62)|bit(124);
            if(base==expected_base&&before==expected_o&&count(x&(bit(90)|bit(92)|bit(94)))==2)return 4;
            return 2;
        }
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
        const auto hall=fivecube_hall::build(row.crossing,degree);
        stats[0]=hall.feasible;stats[1]=hall.supported;stats[2]=hall.hall_subsets;
        if(!hall.feasible)return 0;
        const Bits forbidden=row.local|bit(reply)|hall.mandatory;
        for(int index=0;index<total;index++){
            // Only actual X wins and exact carrier delegations are excluded.
            if(flags[index]==1||flags[index]==4||coverage[index])continue;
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
        for(int index:pending)require(!coverage[index]&&flags[index]!=1&&flags[index]!=4,"staged state changed");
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
void* recovered_early91_new(int nb,const int* bb,int no,const int* oo){try{return new recovered_early91_candidate::Coverage(nb,bb,no,oo);}catch(...){return nullptr;}}
void recovered_early91_delete(void* raw){delete static_cast<recovered_early91_candidate::Coverage*>(raw);}
int recovered_early91_probe(void* raw,int q,int axis,const std::uint32_t* masks,
                 std::uint64_t* lease,int* witness,std::uint64_t* stats){
    try{return static_cast<recovered_early91_candidate::Coverage*>(raw)->probe(q,axis,masks,lease,witness,stats);}
    catch(...){return -1;}
}
int recovered_early91_commit(void* raw,std::uint64_t lease,std::uint32_t token){
    try{return static_cast<recovered_early91_candidate::Coverage*>(raw)->commit(lease,token);}
    catch(...){return -1;}
}
int recovered_early91_discard(void* raw,std::uint64_t lease){
    try{static_cast<recovered_early91_candidate::Coverage*>(raw)->discard(lease);return 0;}
    catch(...){return -1;}
}
std::uint64_t recovered_early91_copy(void* raw,std::uint32_t* out){
    auto* c=static_cast<recovered_early91_candidate::Coverage*>(raw);
    std::copy(c->coverage.begin(),c->coverage.end(),out);return c->covered;
}
void recovered_early91_flags(void* raw,std::uint8_t* out){
    auto* c=static_cast<recovered_early91_candidate::Coverage*>(raw);
    std::copy(c->flags.begin(),c->flags.end(),out);
}
std::uint32_t recovered_early91_get(void* raw,int index){
    auto* c=static_cast<recovered_early91_candidate::Coverage*>(raw);
    return index>=0&&index<c->total?c->coverage[index]:0xffffffffU;
}
}
