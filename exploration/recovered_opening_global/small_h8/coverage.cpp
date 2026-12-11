// Candidate H8 propagation only. No source-completeness theorem is encoded.
#define main published_bulk_checker_main
#include "bulk_verify/check.cpp"
#undef main

namespace small_h8_candidate {
class Coverage {
public:
    Bits base=0,before=0;
    int degree=0;
    std::vector<Bits> roots;
    std::vector<std::uint8_t> flags;
    std::vector<std::uint32_t> coverage;
    std::vector<int> pending;
    std::vector<Line> lines=board_lines();
    Matching matching;
    std::uint64_t nonce=0,covered=0;
    std::uint32_t committed_rows=0;

    Coverage(const int* cells,int n,const int* fixed,int nf,const int* occupied,int no) {
        require(n>0&&n<=100000&&nf>=3&&nf<=7&&no==7,"group dimensions");
        for(int j=0;j<nf;j++){
            int p=fixed[j];require(p>=0&&p<125&&!(base&bit(p)),"base cells");base|=bit(p);
        }
        for(int j=0;j<no;j++){
            int p=occupied[j];require(p>=0&&p<125&&!(before&bit(p)),"O cells");before|=bit(p);
        }
        require(!(base&before),"base/O disjointness");
        degree=8-nf;require(degree>=1&&degree<=5,"deletion degree");
        Bits intersection=(Bits(1)<<125)-1;std::set<Bits> seen;
        for(int i=0;i<n;i++){
            Bits x=0;
            for(int j=0;j<8;j++){
                int p=cells[8*i+j];require(p>=0&&p<125&&!(x&bit(p)),"X cells");x|=bit(p);
            }
            require((x&base)==base&&!(x&before)&&seen.insert(x).second,"actual X root");
            require(!won(x,lines),"already-winning X");
            roots.push_back(x);intersection&=x;
            Bits holes=0;std::vector<Bits> tails;
            for(const auto& line:lines)if(!(line.mask&before)){
                int c=count(line.mask&x);
                if(c==4)holes|=line.mask&~x;
                else if(c==3)tails.push_back(line.mask&~x);
            }
            require(count(holes)<=1,"double four in required domain");
            bool fork=false;
            if(!holes)for(std::size_t a=0;a<tails.size();a++)for(std::size_t b=0;b<a;b++)
                if(tails[a]!=tails[b]&&(tails[a]&tails[b]))fork=true;
            require(!fork,"quiet fork in required domain");
            flags.push_back(holes?1:0);
        }
        require(intersection==base,"base must be exact root intersection");
        coverage.assign(n,0);
    }

    Row make_row(Bits o,Bits fixed,int axis,const std::uint32_t* masks) const {
        require(axis>=0&&axis<3,"axis");
        Row row;row.final_o=o;std::array<int,125> layer{};
        for(int z=0;z<5;z++)require(masks[z]<(1U<<25),"mask range");
        for(int p=0;p<125;p++){
            const int c[3]={p/25,p/5%5,p%5};layer[p]=c[axis];int local=0;
            for(int a=0;a<3;a++)if(a!=axis)local=5*local+c[a];
            if(masks[layer[p]]&(1U<<local))row.local|=bit(p);
        }
        for(const auto& line:lines){
            if(line.mask&o)continue;
            bool planar=true;
            for(int p:line.cells)if(layer[p]!=layer[line.cells[0]])planar=false;
            if(!planar)row.crossing.push_back(line.mask&~(fixed|o|row.local));
        }
        return row;
    }

    int probe(int reply,int axis,const std::uint32_t* masks,
              std::uint64_t* lease,int* witness,std::uint64_t* stats) {
        pending.clear();nonce++;*lease=nonce;*witness=-1;std::fill(stats,stats+5,0);
        require(reply>=0&&reply<125&&!((base|before)&bit(reply)),"fixed reply");
        Row row=make_row(before|bit(reply),base,axis,masks);
        if(row.local&(base|row.final_o))return 0;
        fivecube_hall::Certificate hall;
        bool use_hall=false;
        if(degree<=4){
            hall=fivecube_hall::build(row.crossing,degree);
            stats[0]=hall.feasible;stats[1]=hall.supported;stats[2]=hall.hall_subsets;
            if(!hall.feasible)return 0;
            use_hall=hall.supported;
        }else{
            // build() deliberately never receives unsupported degree five.
            stats[0]=matching.check(row,0);stats[3]++;
            if(!stats[0])return 0;
        }
        for(std::size_t i=0;i<roots.size();i++){
            if(coverage[i])continue;
            Bits x=roots[i],deleted=x&~base;
            if(x&(row.local|row.final_o))continue;
            bool yes;
            if(use_hall)yes=hall.accepts(deleted);
            else{yes=matching.check(row,deleted);stats[3]++;}
            if(!yes)continue;
            if(pending.empty()){
                require(matching.check(row,deleted),"fresh witness/Hall disagreement");
                stats[4]++;*witness=int(i);
            }
            pending.push_back(int(i));
        }
        return int(pending.size());
    }

    int commit(std::uint64_t lease,std::uint32_t token) {
        require(lease==nonce&&!pending.empty(),"stale or empty probe");
        require(token==committed_rows+1&&token<0xfffffffeU,"token order");
        for(int i:pending)require(!coverage[i],"staged state changed");
        const int gain=int(pending.size());
        for(int i:pending)coverage[i]=token;
        covered+=gain;committed_rows=token;pending.clear();nonce++;
        return gain;
    }
    void discard(std::uint64_t lease) {
        require(lease==nonce,"stale discard");pending.clear();nonce++;
    }

    // Filter only. Python must independently check the complete seven-X shadow
    // even when its erased point belongs to the fixed base (0,1,91 included).
    int shadow(int index,int axis,const std::uint32_t* masks,int* erased) {
        require(index>=0&&index<int(roots.size()),"shadow root");
        const Bits x=roots[index];
        Row row=make_row(before,0,axis,masks);
        if(row.local&before)return 0;
        Bits conflict=x&row.local;
        if(count(conflict)>1)return 0;
        Bits choices=conflict?conflict:x;int n=0;
        while(choices){
            int p=first(choices);choices&=~bit(p);
            Bits smaller=x&~bit(p);
            if(won(smaller,lines)||!matching.check(row,smaller))continue;
            erased[n++]=p;
        }
        return n;
    }
};
}
extern "C" {
void* h8_new(const int* cells,int n,const int* base,int nb,const int* before,int no){
 try{return new small_h8_candidate::Coverage(cells,n,base,nb,before,no);}catch(...){return nullptr;}
}
void h8_delete(void* raw){delete static_cast<small_h8_candidate::Coverage*>(raw);}
int h8_probe(void* raw,int q,int axis,const std::uint32_t* masks,
             std::uint64_t* lease,int* witness,std::uint64_t* stats){
 try{return static_cast<small_h8_candidate::Coverage*>(raw)->probe(q,axis,masks,lease,witness,stats);}
 catch(...){return -1;}
}
int h8_commit(void* raw,std::uint64_t lease,std::uint32_t token){
 try{return static_cast<small_h8_candidate::Coverage*>(raw)->commit(lease,token);}catch(...){return -1;}
}
int h8_discard(void* raw,std::uint64_t lease){
 try{static_cast<small_h8_candidate::Coverage*>(raw)->discard(lease);return 0;}catch(...){return -1;}
}
int h8_shadow(void* raw,int index,int axis,const std::uint32_t* masks,int* erased){
 try{return static_cast<small_h8_candidate::Coverage*>(raw)->shadow(index,axis,masks,erased);}
 catch(...){return -1;}
}
std::uint64_t h8_copy(void* raw,std::uint32_t* out){
 auto* c=static_cast<small_h8_candidate::Coverage*>(raw);
 std::copy(c->coverage.begin(),c->coverage.end(),out);return c->covered;
}
void h8_flags(void* raw,std::uint8_t* out){
 auto* c=static_cast<small_h8_candidate::Coverage*>(raw);
 std::copy(c->flags.begin(),c->flags.end(),out);
}
std::uint32_t h8_get(void* raw,int index){
 auto* c=static_cast<small_h8_candidate::Coverage*>(raw);
 return index>=0&&index<int(c->roots.size())?c->coverage[index]:0xffffffffU;
}
}
