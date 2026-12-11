// Candidate propagation only. Final verification must check every actual state.
#define main published_bulk_checker_main
#include "bulk_verify/check.cpp"
#undef main

namespace compact_candidate {
class Coverage {
public:
    Bits base=0,before=0;
    int nx=0,no=0,degree=0;
    std::vector<Bits> roots;
    std::vector<std::uint8_t> flags;
    std::vector<std::uint32_t> coverage;
    std::vector<int> pending;
    std::vector<Line> lines=board_lines();
    Matching matching;
    std::uint64_t nonce=0,covered=0;
    std::uint32_t committed=0;

    Coverage(const int* cells,int n,int count_x,const int* fixed,int nf,
             const int* occupied,int count_o):nx(count_x),no(count_o) {
        require(n>0&&n<=300000&&nx>=6&&nx<=9,"root dimensions");
        require((no==nx||no+1==nx)&&nf>=3&&nf<nx,"frame dimensions");
        for(int j=0;j<nf;j++){
            int p=fixed[j];require(p>=0&&p<125&&!(base&bit(p)),"base cell");base|=bit(p);
        }
        for(int j=0;j<no;j++){
            int p=occupied[j];require(p>=0&&p<125&&!(before&bit(p)),"O cell");before|=bit(p);
        }
        require(!(base&before),"base/O overlap");degree=nx-nf;
        require(degree>=1&&degree<=5,"deletion degree");
        Bits common=(Bits(1)<<125)-1;std::set<Bits> seen;
        for(int i=0;i<n;i++){
            Bits x=0;
            for(int j=0;j<nx;j++){
                int p=cells[nx*i+j];require(p>=0&&p<125&&!(x&bit(p)),"X cell");x|=bit(p);
            }
            require((x&base)==base&&!(x&before)&&seen.insert(x).second,"actual root");
            require(!won(x,lines),"winning X excluded from this source");
            common&=x;roots.push_back(x);
            Bits holes=0;std::vector<Bits> tails;
            for(const auto& line:lines)if(!(line.mask&before)){
                int k=count(line.mask&x);
                if(k==4)holes|=line.mask&~x;
                else if(k==3)tails.push_back(line.mask&~x);
            }
            require(count(holes)<=1,"multiple four holes");
            bool fork=false;
            if(!holes)for(std::size_t a=0;a<tails.size();a++)for(std::size_t b=0;b<a;b++)
                if(tails[a]!=tails[b]&&(tails[a]&tails[b]))fork=true;
            flags.push_back(holes?1:fork?2:0);
        }
        require(common==base,"exact base intersection");coverage.assign(n,0);
    }

    int probe(int reply,int axis,const std::uint32_t* masks,
              std::uint64_t* lease,int* witness,std::uint64_t* stats) {
        pending.clear();nonce++;*lease=nonce;*witness=-1;std::fill(stats,stats+5,0);
        require(axis>=0&&axis<3,"axis");
        Row row;row.final_o=before;
        if(no==nx)require(reply==-1,"equal-turn source has no initial reply");
        else{
            require(reply>=0&&reply<125&&!((base|before)&bit(reply)),"legal initial reply");
            row.final_o|=bit(reply);
        }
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
        fivecube_hall::Certificate hall;bool use_hall=false;
        if(degree<=4){
            hall=fivecube_hall::build(row.crossing,degree);
            stats[0]=hall.feasible;stats[1]=hall.supported;stats[2]=hall.hall_subsets;
            if(!hall.feasible)return 0;
            use_hall=hall.supported;
        }else{
            stats[0]=matching.check(row,0);stats[3]++;
            if(!stats[0])return 0;
        }
        for(std::size_t i=0;i<roots.size();i++){
            if(coverage[i])continue;
            Bits x=roots[i],extra=x&~base;
            if(x&(row.local|row.final_o))continue;
            bool yes;
            if(use_hall)yes=hall.accepts(extra);
            else{yes=matching.check(row,extra);stats[3]++;}
            if(!yes)continue;
            if(pending.empty()){
                require(matching.check(row,extra),"fresh matching/Hall disagreement");
                stats[4]++;*witness=int(i);
            }
            pending.push_back(int(i));
        }
        return int(pending.size());
    }

    int commit(std::uint64_t lease,std::uint32_t token) {
        require(lease==nonce&&!pending.empty(),"stale/empty probe");
        require(token==committed+1&&token<0xfffffffeU,"original token order");
        for(int i:pending)require(!coverage[i],"staged state changed");
        int gain=int(pending.size());
        for(int i:pending)coverage[i]=token;
        covered+=gain;committed=token;pending.clear();nonce++;return gain;
    }
    void discard(std::uint64_t lease) {
        require(lease==nonce,"stale discard");pending.clear();nonce++;
    }
};
}

extern "C" {
void* compact_new(const int* cells,int n,int nx,const int* fixed,int nf,const int* o,int no){
 try{return new compact_candidate::Coverage(cells,n,nx,fixed,nf,o,no);}catch(...){return nullptr;}
}
void compact_delete(void* raw){delete static_cast<compact_candidate::Coverage*>(raw);}
int compact_probe(void* raw,int q,int axis,const std::uint32_t* masks,
                  std::uint64_t* lease,int* witness,std::uint64_t* stats){
 try{return static_cast<compact_candidate::Coverage*>(raw)->probe(q,axis,masks,lease,witness,stats);}catch(...){return -1;}
}
int compact_commit(void* raw,std::uint64_t lease,std::uint32_t token){
 try{return static_cast<compact_candidate::Coverage*>(raw)->commit(lease,token);}catch(...){return -1;}
}
int compact_discard(void* raw,std::uint64_t lease){
 try{static_cast<compact_candidate::Coverage*>(raw)->discard(lease);return 0;}catch(...){return -1;}
}
std::uint64_t compact_copy(void* raw,std::uint32_t* out){
 auto* c=static_cast<compact_candidate::Coverage*>(raw);std::copy(c->coverage.begin(),c->coverage.end(),out);return c->covered;
}
void compact_flags(void* raw,std::uint8_t* out){
 auto* c=static_cast<compact_candidate::Coverage*>(raw);std::copy(c->flags.begin(),c->flags.end(),out);
}
std::uint32_t compact_get(void* raw,int index){
 auto* c=static_cast<compact_candidate::Coverage*>(raw);return index>=0&&index<int(c->roots.size())?c->coverage[index]:0xffffffffU;
}
}
