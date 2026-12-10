// Exact Maker-Breaker evaluator. C ABI: 0 = Breaker, 1 = Maker,
// -1 = budget exhausted, -2 = invalid mask count. A budget <=0 is unbounded.
// Every input edge is its intersection with the available component cells.
// Compile: c++ -O3 -std=c++20 -fPIC -shared component_reference.cpp -o ref.so
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <limits>
#include <unordered_map>
#include <vector>
namespace {
using U=std::uint64_t;
using Family=std::vector<U>;
struct Hash {
    std::size_t operator()(const Family& es) const noexcept {
        U h=0x9e3779b97f4a7c15ull;
        for(U e:es) h=(h^(e+(h>>23)))*0xbf58476d1ce4e5b9ull;
        return h;
    }
};
struct Search {
    std::unordered_map<Family, unsigned char, Hash> mem;
    long long nodes=0, cap=0;
    static void reduce(Family &e) {
        // Supersets of other winning sets are redundant.
        std::sort(e.begin(),e.end(),[](U x,U y){
            int a=std::popcount(x),b=std::popcount(y);
            return a<b || (a==b && x<y);
        });
        size_t kept=0;
        for(U edge:e) {
            bool dominated=false;
            for(size_t j=0;j<kept;++j)if((e[j]&edge)==e[j]){dominated=true;break;}
            if(!dominated)e[kept++]=edge;
        }
        e.resize(kept);
        if(e.empty() || std::popcount(e.front())<2)return;
        for (;;) {
            std::array<U,64> support{};
            for(size_t j=0;j<e.size();++j)
                for(U a=e[j];a;a&=a-1)support[std::countr_zero(a)]|=U(1)<<j;
            // Twin cells occur in exactly the same edges. A matching pair
            // covers all of those edges and neither cell is used elsewhere.
            U remove=0;
            for(size_t j=0;j<64;++j)if(support[j])
                for(size_t k=0;k<j;++k)if(support[j]==support[k]){remove|=support[j];break;}
            if(!remove)return;
            size_t n=0;
            for(size_t j=0;j<e.size();++j)if(!(remove>>j&1))e[n++]=e[j];
            e.resize(n);if(e.empty())return;
        }
    }
    static std::vector<int> choices(const Family &edges) {
        std::array<U,64> incident{};
        std::array<int,64> priority{};
        for(size_t j=0;j<edges.size();++j) {
            int n=std::popcount(edges[j]);
            for(U t=edges[j];t;t&=t-1) {
                int i=std::countr_zero(t);
                incident[i]|=U(1)<<j;
                priority[i]+=1000/std::max(n*n*n,1);
            }
        }
        std::vector<int> moves;
        for(int i=0;i<64;++i)if(incident[i]) {
            // For either player a point whose incident family strictly
            // contains another's dominates that point; identical supports
            // are interchangeable. Swapping the two labels after the move
            // proves the dominance for Maker. For Breaker the weaker point
            // vanishes from all surviving edges after the stronger reply.
            bool dominated=false;
            for(int j=0;j<64;++j)if(i!=j && !(incident[i]&~incident[j]) &&
                    (incident[i]!=incident[j] || j<i)){dominated=true;break;}
            if(!dominated)moves.push_back(i);
        }
        std::sort(moves.begin(),moves.end(),[&](int a,int b){
            return priority[a]>priority[b] || (priority[a]==priority[b] && a<b);
        });
        return moves;
    }
    int play(Family edges) {
        if(++nodes>cap)return -1;
        reduce(edges);
        if(edges.empty())return 0;
        if(std::popcount(edges.front())<=1)return 1;
        auto it=mem.find(edges);if(it!=mem.end())return it->second;
        auto remember=[&](int r){if(r>=0)mem.emplace(edges,r);return r;};
        bool unknown_move=false;
        for(int ix:choices(edges)) {
            U stone=U(1)<<ix;
            Family shortened=edges;
            U forced=0;
            for(U &e:shortened) {
                e&=~stone;
                if(!e)return remember(1);
                if(std::has_single_bit(e))forced|=e;
            }
            if(std::popcount(forced)>1)return remember(1);
            // Only the indicated cell can avert a one-step win.
            std::vector<int> replies=forced ? std::vector<int>{std::countr_zero(forced)} : choices(shortened);
            bool defended=false,unknown_reply=false;
            for(int iy:replies) {
                U stone2=U(1)<<iy;Family residual;
                for(U e:shortened)if(!(e&stone2))residual.push_back(e);
                int r=play(std::move(residual));
                if(r==0){defended=true;break;}
                if(r<0){unknown_reply=true;break;}
            }
            if(!defended && !unknown_reply)return remember(1);
            if(unknown_reply)unknown_move=true;
            if(nodes>cap)return -1;
        }
        return unknown_move?-1:remember(0);
    }
};
}
extern "C" int evaluate(int count,const std::uint64_t *masks,int budget) {
    if(count<0 || count>64)return -2;
    Search s;
    s.cap=budget>0?budget:std::numeric_limits<long long>::max();
    Family e;if(count)e.assign(masks,masks+count);
    return s.play(std::move(e));
}
