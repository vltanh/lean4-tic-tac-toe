// Solve a finite Maker-Breaker subgame, supplied as hexadecimal goal masks.
// Every goal is a subset of the local free cells. Maker moves first.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using U=std::uint64_t;

// Each surviving goal gets two distinct empty cells. If no cell is reused,
// Breaker can take the other cell of each pair whenever Maker enters it.
bool can_pair(const std::vector<U>& goals, U available){
    if(2*goals.size()>std::popcount(available))return false;
    std::array<int,36> owner; owner.fill(-1);
    auto augment=[&](auto&& self,int left,U&visited)->bool{
        U choices=goals[left/2]&~visited;
        while(choices){
            U cell=choices&-choices;choices^=cell;
            if(cell&visited)continue;
            visited|=cell;
            int k=std::countr_zero(cell);
            if(owner[k]<0||self(self,owner[k],visited)){
                owner[k]=left;return true;
            }
        }
        return false;
    };
    for(int left=0;left<2*int(goals.size());++left){
        U visited=0;
        if(!augment(augment,left,visited))return false;
    }
    return true;
}

struct Game {
    std::vector<U> goals;
    int cells;
    std::unordered_map<U,bool> memo;
    bool maker_win(U mine,U theirs,bool maker){
        U active=0, relevant=0;
        U live=0,forced=0;
        std::vector<U> surviving;
        std::array<int,36> priorities{};
        for(unsigned i=0;i<goals.size();++i){
            U row=goals[i];
            if(row&theirs)continue;
            active|=U(1)<<i;
            relevant|=row;
            U needed=row&~mine;
            if(!needed)return true;
            live|=needed;
            surviving.push_back(needed);
            if(std::has_single_bit(needed))forced|=needed;
            for(U cells=needed;cells;cells&=cells-1)
                priorities[std::countr_zero(cells)]+=1<<(6-std::popcount(needed));
        }
        if(!live)return false;
        // A surviving goal contains no Breaker mark. Its remaining cells
        // depend only on which goals survive and the Maker marks on them.
        U key=((active<<cells)|(mine&relevant))*2+maker;
        if(auto found=memo.find(key);found!=memo.end())return found->second;
        if(forced&&(maker||!std::has_single_bit(forced)))return true;
        if(!forced&&can_pair(surviving,live))return false;
        if(forced)live=forced;
        std::vector<int> moves;
        for(;live;live&=live-1)moves.push_back(std::countr_zero(live));
        std::sort(moves.begin(),moves.end(),[&](int a,int b){return priorities[a]>priorities[b];});
        for(int i:moves){
            U bit=U(1)<<i;
            bool outcome=maker?maker_win(mine|bit,theirs,false):maker_win(mine,theirs|bit,true);
            if(outcome==maker){memo[key]=outcome;return outcome;}
        }
        memo[key]=!maker;return !maker;
    }
};
int main(){
    int n;
    while(std::cin>>std::dec>>n){
        if(n < 1 || n > 62) {
            std::cerr << "invalid target count\n";
            return 2;
        }
        Game g{}; U united=0;
        std::vector<U> masks(n);
        for(auto &m:masks) {
            if(!(std::cin >> std::hex >> m) || !m || std::popcount(m)>6) {
                std::cerr << "expected a nonempty target of at most six cells\n";
                return 2;
            }
            united|=m;
        }
        g.cells=std::popcount(united);
        if(g.cells>30||g.cells+n>62){std::cerr<<"local board too big for cache key\n";return 2;}
        for(U row:masks){
            U remapped=0;int k=0;
            for(U r=united;r;r&=r-1,++k)
                if(row&(r&-r))remapped |= U(1)<<k;
            g.goals.push_back(remapped);
        }
        std::cout<<(g.maker_win(0,0,true)?1:0)<<"\n"<<std::flush;
    }
}
