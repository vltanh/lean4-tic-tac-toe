// Candidate search only. Every returned certificate must be independently replayed.
// No failed or interrupted query is an impossibility result.
#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <cstring>
#include <random>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace {
using Mask=std::uint32_t;
using Bits=unsigned __int128;
using Edges=std::vector<Mask>;
using Clock=std::chrono::steady_clock;
constexpr Mask FULL=(Mask(1)<<25)-1;
int pc(Mask x){return std::popcount(x);}
int pc128(Bits x){return std::popcount(std::uint64_t(x))+std::popcount(std::uint64_t(x>>64));}
int first(Bits x){auto lo=std::uint64_t(x);return lo?std::countr_zero(lo):64+std::countr_zero(std::uint64_t(x>>64));}
Bits bit(int x){return Bits(1)<<x;}
struct Budget{};

struct KeyHash {
 std::size_t operator()(const std::string& s)const noexcept {
  std::size_t h=1469598103934665603ull;
  for(unsigned char c:s){h^=c;h*=1099511628211ull;}return h;
 }
};
std::string key(const Edges& es){
 std::string r(es.size()*sizeof(Mask),'\0');
 if(!es.empty())std::memcpy(r.data(),es.data(),r.size());return r;
}
Edges reduce(Edges es){
 std::sort(es.begin(),es.end(),[](Mask a,Mask b){return pc(a)!=pc(b)?pc(a)<pc(b):a<b;});
 Edges r;for(Mask e:es){bool redundant=false;for(Mask a:r)if((a&e)==a){redundant=true;break;}if(!redundant)r.push_back(e);}
 std::sort(r.begin(),r.end());return r;
}
Edges representatives(Mask active,const Edges& es){
 std::unordered_set<Mask> seen;std::vector<std::pair<int,Mask>> choices;
 while(active){Mask p=active&-active;active^=p;Mask sig=0;
  for(unsigned i=0;i<es.size();i++)if(es[i]&p)sig|=Mask(1)<<i;
  if(seen.insert(sig).second)choices.push_back({-pc(sig),p});}
 std::sort(choices.begin(),choices.end());Edges out;for(auto [n,p]:choices)out.push_back(p);return out;
}
bool pairable(const Edges& es){
 Mask active=0;for(Mask e:es)active|=e;if(pc(active)<int(2*es.size()))return false;
 Edges slots;for(Mask e:es){slots.push_back(e);slots.push_back(e);}std::sort(slots.begin(),slots.end(),[](Mask a,Mask b){return pc(a)<pc(b);});
 std::array<int,25> owner;owner.fill(-1);
 auto aug=[&](auto&& self,int i,Mask& seen)->bool {
  Mask a=slots[i];while(a){Mask p=a&-a;a^=p;if(seen&p)continue;seen|=p;int q=std::countr_zero(p);
   if(owner[q]<0||self(self,owner[q],seen)){owner[q]=i;return true;}}
  return false;
 };
 for(unsigned i=0;i<slots.size();i++){Mask seen=0;if(!aug(aug,i,seen))return false;}return true;
}
struct Line{std::array<int,5> cells;Bits mask=0;};
struct Option{Mask mask;Bits physical;int cost;std::uint32_t tie;};

class Finder {
public:
 std::vector<Mask> pool;
 std::array<Mask,12> planar{};
 std::vector<Line> lines;
 std::array<std::array<int,125>,3> layer{},local{};
 std::array<std::array<std::array<int,25>,5>,3> inverse{};
 std::unordered_map<std::string,bool,KeyHash> memo,completed;
 std::unordered_map<std::uint64_t,Edges> profiles;
 std::mt19937 rng;
 Clock::time_point deadline;
 std::uint64_t local_calls=0,total_calls=0,packing_nodes=0,solved=0,cutoffs=0;
 std::uint64_t local_limit=50000;
 int option_limit=128;

 Finder(const Mask* p,int n,std::uint32_t seed,int cap,int opts):rng(seed),local_limit(cap),option_limit(opts){
  if(n<0||cap<1||opts<1||opts>2048)throw std::runtime_error("limits");
  pool.assign(p,p+n);for(Mask m:pool)if(m>FULL)throw std::runtime_error("mask");
  std::sort(pool.begin(),pool.end());pool.erase(std::unique(pool.begin(),pool.end()),pool.end());
  for(int a=0;a<3;a++)for(int p=0;p<125;p++){
   int c[3]={p/25,p/5%5,p%5};layer[a][p]=c[a];int b[2],j=0;
   for(int k=0;k<3;k++)if(k!=a)b[j++]=c[k];local[a][p]=5*b[0]+b[1];inverse[a][c[a]][local[a][p]]=p;
  }
  for(int p=0;p<25;p++){Mask b=Mask(1)<<p;planar[p/5]|=b;planar[5+p%5]|=b;if(p/5==p%5)planar[10]|=b;if(p/5+p%5==4)planar[11]|=b;}
  for(int dx=-1;dx<=1;dx++)for(int dy=-1;dy<=1;dy++)for(int dz=-1;dz<=1;dz++){
   if((dx?dx:dy?dy:dz)!=1)continue;
   for(int x=0;x<5;x++)for(int y=0;y<5;y++)for(int z=0;z<5;z++){
    if(x+4*dx<0||x+4*dx>4||y+4*dy<0||y+4*dy>4||z+4*dz<0||z+4*dz>4)continue;
    Line l;for(int t=0;t<5;t++){int p=25*(x+t*dx)+5*(y+t*dy)+z+t*dz;l.cells[t]=p;l.mask|=bit(p);}lines.push_back(l);
   }}
  if(lines.size()!=109)throw std::runtime_error("geometry");
 }
 void tick(){if(Clock::now()>deadline)throw Budget();}
 bool defend(Edges es){
  total_calls++;if(++local_calls>local_limit)throw Budget();if((total_calls&1023)==0)tick();
  es=reduce(std::move(es));if(es.empty())return true;
  Mask active=0;for(Mask e:es){if(pc(e)<2)return false;active|=e;}
  auto k=key(es);auto it=memo.find(k);if(it!=memo.end())return it->second;
  bool answer=true;
  if(!pairable(es))for(Mask xp:representatives(active,es)){
   Edges shorted;Mask forced=0;
   for(Mask e:es){e&=~xp;shorted.push_back(e);if(pc(e)==1){if(forced&&forced!=e){answer=false;break;}forced=e;}}
   if(!answer)break;bool found=false;
   Edges replies=forced?Edges{forced}:representatives(active&~xp,shorted);
   for(Mask yp:replies){Edges next;for(Mask e:shorted)if(!(e&yp))next.push_back(e);if(defend(std::move(next))){found=true;break;}}
   if(!found){answer=false;break;}
  }
  if(memo.size()<150000)memo.emplace(std::move(k),answer);return answer;
 }
 bool valid(Mask mask,const Edges& live){
  Edges es;for(Mask e:live){e&=mask;if(pc(e)<2)return false;es.push_back(e);}es=reduce(std::move(es));
  auto k=key(es);auto it=completed.find(k);if(it!=completed.end())return it->second;
  bool yes=defend(std::move(es));solved++;if(completed.size()>=50000)completed.clear();completed.emplace(std::move(k),yes);return yes;
 }
 Edges candidates(Mask x,Mask o,int growth){
  Edges live;Mask active=0;int flags=0;
  for(int i=0;i<12;i++)if(!(planar[i]&o)){live.push_back(planar[i]);active|=planar[i];flags|=1<<i;}
  if(live.empty())return {0};x&=active;std::uint64_t profile=x|(std::uint64_t(flags)<<25);
  auto old=profiles.find(profile);if(old!=profiles.end()&&!growth&&old->second.size()>=std::size_t(option_limit))return old->second;
  Edges good=old==profiles.end()?Edges{}:old->second;Mask free=active&~(x|o);
  // A wall deadline must not discard already completed local wins.
  // Saved vectors remain candidate hints, never a final proof receipt.
  auto save_profile=[&](){
   std::sort(good.begin(),good.end(),[](Mask a,Mask b){return pc(a)!=pc(b)?pc(a)<pc(b):a<b;});
   Edges minimal;for(Mask h:good){bool redundant=false;for(Mask a:minimal)if((a&h)==a){redundant=true;break;}if(!redundant)minimal.push_back(h);}
   if(profiles.size()>=4096)profiles.clear();profiles[profile]=minimal;return minimal;
  };
  try {
  std::unordered_set<Mask> seen;Edges options;
  auto consider=[&](Mask h){h&=free;if(!seen.insert(h).second)return;for(Mask e:live)if(pc(e&h)<2)return;options.push_back(h);};
  for(Mask h:pool)consider(h);consider(free);
  // Discovery-only diversity: keep cost priority, randomize equal-cost hints.
  std::shuffle(options.begin(),options.end(),rng);
  std::stable_sort(options.begin(),options.end(),[](Mask a,Mask b){return pc(a)<pc(b);});
  local_calls=0;
  for(Mask h:options){tick();if(good.size()>=std::size_t(option_limit))break;bool redundant=false;
   for(Mask a:good)if((a&h)==a){redundant=true;break;}if(redundant)continue;
   local_calls=0;try{if(valid(h,live))good.push_back(h);}catch(const Budget&){cutoffs++;tick();continue;}
  }
  for(int t=0;t<growth;t++){
   local_calls=0;try{Mask h=free;if(!valid(h,live))break;Edges bits;
    for(Mask a=h;a;){Mask p=a&-a;a^=p;bits.push_back(p);}std::shuffle(bits.begin(),bits.end(),rng);
    for(Mask p:bits)if(valid(h&~p,live))h&=~p;
    if(std::find(good.begin(),good.end(),h)==good.end())good.push_back(h);
   }catch(const Budget&){cutoffs++;tick();}
  }
  } catch(const Budget&) { save_profile(); throw; }
  return save_profile();
 }
 bool match(const std::vector<Bits>& crossing,Bits occupied){
  std::vector<Bits> choices;Bits all=0;
  for(Bits e:crossing){e&=~occupied;if(pc128(e)<2)return false;choices.push_back(e);all|=e;}
  if(pc128(all)<int(2*choices.size()))return false;
  std::sort(choices.begin(),choices.end(),[](Bits a,Bits b){return pc128(a)<pc128(b);});
  std::array<int,125> owner;owner.fill(-1);
  auto aug=[&](auto&& self,int slot,Bits& seen)->bool {
   Bits a=choices[slot/2];while(a){int p=first(a);a&=~bit(p);if(seen&bit(p))continue;seen|=bit(p);
    if(owner[p]<0||self(self,owner[p],seen)){owner[p]=slot;return true;}}
   return false;
  };
  for(unsigned i=0;i<2*choices.size();i++){Bits seen=0;if(!aug(aug,i,seen))return false;}return true;
 }
 // Discovery-only learned Hall cuts. Independent public acceptance is unchanged.
 bool learned_pack(const std::vector<Bits>& cross,Bits occupied,
                   const std::array<std::vector<Option>,5>& options,
                   std::array<Mask,5>& chosen,int node_limit) {
  using Domains=std::array<std::vector<int>,5>;
  struct Cut{Bits cells;int cap;std::array<std::vector<std::uint8_t>,5> amounts;};
  std::vector<Cut> cuts;cuts.reserve(1024);
  const Bits free=((Bits(1)<<125)-1)&~occupied;
  std::uint64_t visits=0,scans=0;
  auto poll=[&](){if((++scans&16383)==0)tick();};
  auto add_cut=[&](Bits cells,int cap){
   cells&=free;
   for(const auto& c:cuts)if(c.cells==cells&&c.cap<=cap)return;
   if(cuts.size()>=1024)return;
   Cut c;c.cells=cells;c.cap=cap;
   for(int z=0;z<5;z++)for(const auto& o:options[z])c.amounts[z].push_back(pc128(o.physical&cells));
   cuts.push_back(std::move(c));
  };
  add_cut(free,pc128(free)-int(2*cross.size()));
  for(Bits e:cross){Bits u=e&free;add_cut(u,pc128(u)-2);}
  auto matching_cut=[&](Bits reserved)->bool {
   std::vector<int> order;std::vector<Bits> choices;
   for(unsigned i=0;i<cross.size();i++){
    Bits a=cross[i]&free&~reserved;
    if(pc128(a)<2){Bits u=cross[i]&free;add_cut(u,pc128(u)-2);return false;}
    choices.push_back(a);order.push_back(i);
   }
   std::sort(order.begin(),order.end(),[&](int a,int b){return pc128(choices[a])<pc128(choices[b]);});
   std::vector<int> slots;for(int i:order){slots.push_back(i);slots.push_back(i);}
   std::array<int,125> owner;owner.fill(-1);
   auto aug=[&](auto&& self,int slot,Bits& seen,std::vector<std::uint8_t>& reached)->bool {
    if(reached[slot])return false;reached[slot]=1;
    Bits a=choices[slots[slot]];
    while(a){int p=first(a);a&=~bit(p);if(seen&bit(p))continue;seen|=bit(p);
     if(owner[p]<0||self(self,owner[p],seen,reached)){owner[p]=slot;return true;}
    }return false;
   };
   for(unsigned i=0;i<slots.size();i++){
    Bits seen=0;std::vector<std::uint8_t> reached(slots.size(),0);
    if(!aug(aug,i,seen,reached)){
     // Close the alternating set to both clones of each reached line.
     // Their original free union U requires two cells per line, hence
     // local supports may reserve at most |U|-2k cells of U.
     std::vector<std::uint8_t> lines_seen(cross.size(),0);Bits u=0;int k=0;
     for(unsigned j=0;j<reached.size();j++)if(reached[j]&&!lines_seen[slots[j]]){
      lines_seen[slots[j]]=1;k++;u|=cross[slots[j]]&free;
     }
     const int cap=pc128(u)-2*k;
     if(pc128(u&reserved)>cap)add_cut(u,cap);
     return false;
    }
   }return true;
  };
  auto propagate=[&](Domains& domains)->bool {
   bool changed=true;
   while(changed){
    changed=false;
    for(const auto& cut:cuts){
     std::array<int,5> minimum{};int sum=0;
     for(int z=0;z<5;z++){
      if(domains[z].empty())return false;
      int best=126;for(int i:domains[z]){poll();best=std::min(best,int(cut.amounts[z][i]));}
      minimum[z]=best;sum+=best;
     }
     if(sum>cut.cap)return false;
     for(int z=0;z<5;z++){
      const int bound=cut.cap-(sum-minimum[z]);auto& domain=domains[z];
      const auto before=domain.size();
      domain.erase(std::remove_if(domain.begin(),domain.end(),[&](int i){poll();return cut.amounts[z][i]>bound;}),domain.end());
      if(domain.empty())return false;if(domain.size()!=before)changed=true;
     }
    }
   }return true;
  };
  Domains initial;
  for(int z=0;z<5;z++)for(unsigned i=0;i<options[z].size();i++)initial[z].push_back(i);
  auto dfs=[&](auto&& self,Domains domains)->bool {
   if(++visits>std::uint64_t(node_limit))return false;
   packing_nodes++;if((visits&63)==0)tick();
   if(!propagate(domains))return false;
   Bits reserved=0;int fixed=0,branch=-1;
   for(int z=0;z<5;z++){
    if(domains[z].size()==1){fixed++;reserved|=options[z][domains[z][0]].physical;}
    else if(branch<0||domains[z].size()<domains[branch].size())branch=z;
   }
   if(fixed>=2&&!matching_cut(reserved))return false;
   if(branch<0){
    if(!match(cross,occupied|reserved))return false;
    for(int z=0;z<5;z++)chosen[z]=options[z][domains[z][0]].mask;
    return true;
   }
   const auto alternatives=domains[branch];
   for(int i:alternatives){
    if(std::find(domains[branch].begin(),domains[branch].end(),i)==domains[branch].end())continue;
    Domains child=domains;child[branch]={i};
    if(self(self,std::move(child)))return true;
    if(visits>std::uint64_t(node_limit))return false;
    if(!propagate(domains))return false;
   }return false;
  };
  return dfs(dfs,std::move(initial));
 }
 int fixed(Bits x,Bits o,int milliseconds,int growth,int node_limit,const int* axes,int na,Mask* result){
  deadline=Clock::now()+std::chrono::milliseconds(milliseconds);local_calls=0;packing_nodes=0;
  if((x&o)||milliseconds<1||growth<0||node_limit<1)throw std::runtime_error("query");
  for(const auto& l:lines)if((l.mask&x)==l.mask)return -2;
  try{
   for(int j=0;j<na;j++){
    tick();int axis=axes[j];if(axis<0||axis>2)throw std::runtime_error("axis");
    std::vector<Bits> cross;
    for(const auto& l:lines)if(!(l.mask&o)){int z=layer[axis][l.cells[0]];bool planar=true;for(int p:l.cells)if(layer[axis][p]!=z)planar=false;if(!planar)cross.push_back(l.mask);}
    const int budget=125-pc128(x|o)-int(2*cross.size());
    std::array<std::vector<Option>,5> options;std::array<int,5> minimum{},order{0,1,2,3,4};std::array<Mask,5> chosen{};bool possible=true;
    for(int z=0;z<5;z++){
     Mask xx=0,oo=0;for(int p=0;p<125;p++)if(layer[axis][p]==z){if(x&bit(p))xx|=Mask(1)<<local[axis][p];if(o&bit(p))oo|=Mask(1)<<local[axis][p];}
     Edges masks=candidates(xx,oo,growth);if(masks.empty()){possible=false;break;}
     for(Mask m:masks){Bits physical=0;for(Mask a=m;a;){Mask b=a&-a;a^=b;physical|=bit(inverse[axis][z][std::countr_zero(b)]);}options[z].push_back({m,physical,pc(m),rng()});}
     std::sort(options[z].begin(),options[z].end(),[](const Option&a,const Option&b){return a.cost!=b.cost?a.cost<b.cost:a.tie<b.tie;});minimum[z]=options[z][0].cost;
    }
    if(!possible)continue;int sum=0;for(int a:minimum)sum+=a;if(sum>budget)continue;
    if(learned_pack(cross,x|o,options,chosen,node_limit)){
     result[0]=axis;for(int z=0;z<5;z++)result[z+1]=chosen[z];return 1;
    }
   }
  }catch(const Budget&){cutoffs++;return 0;}
  return 0;
 }
};
Bits cells(const int* p,int n){if(n<0||n>125)throw std::runtime_error("size");Bits b=0;for(int i=0;i<n;i++){if(p[i]<0||p[i]>=125||(b&bit(p[i])))throw std::runtime_error("cell");b|=bit(p[i]);}return b;}
}

extern "C" {
void* recovered_new(const std::uint32_t* pool,int n,std::uint32_t seed,int local_cap,int option_limit){try{return new Finder(pool,n,seed,local_cap,option_limit);}catch(...){return nullptr;}}
void recovered_delete(void* raw){delete static_cast<Finder*>(raw);}
int recovered_fixed(void* raw,const int*x,int nx,const int*o,int no,int ms,int growth,int nodes,const int*axes,int na,std::uint32_t*out,std::uint64_t*stats){
 if(!raw)return -1;auto& f=*static_cast<Finder*>(raw);int status=-1;
 try{status=f.fixed(cells(x,nx),cells(o,no),ms,growth,nodes,axes,na,out);}catch(...){status=-1;}
 stats[0]=f.total_calls;stats[1]=f.memo.size();stats[2]=f.completed.size();stats[3]=f.profiles.size();stats[4]=f.solved;stats[5]=f.packing_nodes;stats[6]=f.cutoffs;return status;
}
}
