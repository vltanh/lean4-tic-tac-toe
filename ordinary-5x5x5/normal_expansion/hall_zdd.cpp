// Fresh exact coverage reconstruction for the two normal-expansion families.
// Hall/ZDD core adapted from the independently audited exploratory checker.
// No saved graphs, nodes, roots, coverage arrays, or checkpoints are read.
#ifdef NDEBUG
#error "This verifier requires assertions"
#endif
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <array>
#include <set>
#include <stdexcept>
#include <sys/resource.h>
#include <string>
#include <unordered_map>
#include <vector>

using Bits=__uint128_t;
using ID=uint32_t;
struct NodeBudgetExceeded {};
int pop(Bits x) { return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64)); }
struct Hash { size_t operator()(Bits x) const { uint64_t a=x,b=x>>64;return a*0x9e3779b97f4a7c15ULL^(b+(a>>23)); } };
struct Constraint { Bits mask; int cap; };

std::vector<Constraint> hall(const std::vector<Bits>& edges,int degree) {
  int m=edges.size();assert(m<=20);int total=1<<m;
  std::vector<Bits> unions(total);
  std::vector<unsigned> adjacency(m);
  for(int i=0;i<m;++i)for(int j=0;j<m;++j)if(edges[i]&edges[j])adjacency[i]|=1u<<j;
  std::unordered_map<Bits,int,Hash> best;
  for(int s=1;s<total;++s) {
    int i=__builtin_ctz(unsigned(s));Bits u=unions[s&(s-1)]|edges[i];unions[s]=u;
    int slack=pop(u)-2*__builtin_popcount(unsigned(s));assert(slack>=0);
    if(slack>=degree)continue;
    unsigned seen=0,front=unsigned(s)&-unsigned(s);
    while(front) {
      seen|=front;unsigned next=0;
      while(front) {int j=__builtin_ctz(front);front&=front-1;next|=adjacency[j];}
      front=next&unsigned(s)&~seen;
    }
    if(seen!=unsigned(s))continue;
    auto [it,fresh]=best.emplace(u,slack);
    if(!fresh&&slack<it->second)it->second=slack;
  }
  std::vector<Constraint> cs;
  for(auto [mask,cap]:best)cs.push_back({mask,cap});
  std::sort(cs.begin(),cs.end(),[](auto a,auto b){
    if(a.cap!=b.cap)return a.cap<b.cap;
    if(pop(a.mask)!=pop(b.mask))return pop(a.mask)>pop(b.mask);
    return a.mask<b.mask;
  });
  std::vector<Constraint> keep;
  for(auto c:cs) {
    bool dominated=false;
    for(auto a:keep)if(a.cap+pop(c.mask&~a.mask)<=c.cap){dominated=true;break;}
    if(!dominated)keep.push_back(c);
  }
  return keep;
}

struct Node { int var;ID lo,hi;uint64_t count;unsigned char maxsize; };
class ZDD {
  std::unordered_map<Bits,ID,Hash> unique;
  std::unordered_map<uint64_t,ID> unions,differences;
public:
  std::vector<Node> nodes;
  size_t node_limit=std::numeric_limits<size_t>::max();
  ZDD() {nodes.push_back({125,0,0,0,0});nodes.push_back({125,1,1,1,0});}
  ID make(int var,ID lo,ID hi) {
    if(!hi)return lo;
    assert(var<nodes[lo].var&&var<nodes[hi].var);
    Bits key=Bits(var)<<64|Bits(lo)<<32|hi;
    auto it=unique.find(key);if(it!=unique.end())return it->second;
    if(nodes.size()>=node_limit)throw NodeBudgetExceeded{};
    assert(nodes.size()<std::numeric_limits<ID>::max());
    ID result=nodes.size();
    nodes.push_back({var,lo,hi,nodes[lo].count+nodes[hi].count,
                    (unsigned char)std::max<int>(nodes[lo].maxsize,nodes[hi].maxsize+1)});
    unique.emplace(key,result);return result;
  }
  ID unite(ID a,ID b) {
    if(a==b||!b)return a;if(!a)return b;
    if(a>b)std::swap(a,b);
    uint64_t key=uint64_t(a)<<32|b;
    auto it=unions.find(key);if(it!=unions.end())return it->second;
    Node x=nodes[a],y=nodes[b];ID r;
    if(x.var==y.var)r=make(x.var,unite(x.lo,y.lo),unite(x.hi,y.hi));
    else if(x.var<y.var)r=make(x.var,unite(x.lo,b),x.hi);
    else r=make(y.var,unite(a,y.lo),y.hi);
    unions.emplace(key,r);return r;
  }
  ID subtract(ID a,ID b) {
    if(!a||a==b)return 0;if(!b)return a;
    uint64_t key=uint64_t(a)<<32|b;
    auto it=differences.find(key);if(it!=differences.end())return it->second;
    Node x=nodes[a],y=nodes[b];ID r;
    if(x.var==y.var)r=make(x.var,subtract(x.lo,y.lo),subtract(x.hi,y.hi));
    else if(x.var<y.var)r=make(x.var,subtract(x.lo,b),x.hi);
    else r=subtract(a,y.lo);
    differences.emplace(key,r);return r;
  }
  ID choose(const std::vector<int>& variables,int degree) {
    std::vector<ID> previous(degree+1),next(degree+1);previous[0]=1;
    for(auto it=variables.rbegin();it!=variables.rend();++it) {
      next[0]=1;
      for(int k=1;k<=degree;++k)next[k]=make(*it,previous[k],previous[k-1]);
      previous.swap(next);
    }
    return previous[degree];
  }
  ID bound(ID root,Bits mask,int cap) {
    std::unordered_map<uint64_t,ID> memo;
    int last=0;for(int p=0;p<125;++p)if(mask>>p&1)last=p;
    auto visit=[&](auto&& self,ID a,int c)->ID {
      if(c<0)return 0;
      if(a<2||nodes[a].var>last||c>=nodes[a].maxsize)return a;
      uint64_t key=uint64_t(a)<<3|unsigned(c);
      auto it=memo.find(key);if(it!=memo.end())return it->second;
      Node x=nodes[a];
      ID r=make(x.var,self(self,x.lo,c),self(self,x.hi,c-int(mask>>x.var&1)));
      memo.emplace(key,r);return r;
    };
    return visit(visit,root,cap);
  }
  void clear_caches() {unions.clear();differences.clear();}
  void release_caches() {
    decltype(unions){}.swap(unions);decltype(differences){}.swap(differences);
  }
  void collect(std::vector<ID*>& roots) {
    release_caches();
    std::vector<unsigned char> seen(nodes.size());seen[0]=seen[1]=1;
    std::vector<ID> todo;for(auto p:roots)todo.push_back(*p);
    while(!todo.empty()){ID a=todo.back();todo.pop_back();if(seen[a])continue;seen[a]=1;
      todo.push_back(nodes[a].lo);todo.push_back(nodes[a].hi);}
    std::vector<ID> renumber(nodes.size());renumber[1]=1;
    std::vector<Node> replacement;replacement.reserve(std::count(seen.begin(),seen.end(),1));
    replacement.push_back(nodes[0]);replacement.push_back(nodes[1]);
    for(ID i=2;i<nodes.size();++i)if(seen[i]) {
      Node x=nodes[i];assert(x.lo<i&&x.hi<i);
      x.lo=renumber[x.lo];x.hi=renumber[x.hi];renumber[i]=replacement.size();replacement.push_back(x);
    }
    for(auto p:roots)*p=renumber[*p];
    nodes.swap(replacement);replacement.clear();replacement.shrink_to_fit();
    unique.clear();unique.reserve(nodes.size());
    for(ID i=2;i<nodes.size();++i) {
      auto x=nodes[i];Bits key=Bits(x.var)<<64|Bits(x.lo)<<32|x.hi;
      assert(unique.emplace(key,i).second);
    }
  }
  void collect(ID& root) {
    std::vector<ID*> roots{&root};collect(roots);
  }
  std::vector<std::vector<int>> examples(ID root,int limit) {
    std::vector<std::vector<int>> result;std::vector<int> current;
    auto visit=[&](auto&& self,ID a)->void {
      if(!a||int(result.size())>=limit)return;
      if(a==1){result.push_back(current);return;}
      Node x=nodes[a];current.push_back(x.var);self(self,x.hi);current.pop_back();self(self,x.lo);
    };visit(visit,root);return result;
  }
};


constexpr int DEGREE=4;
constexpr size_t NODE_LIMIT=2000000;
constexpr rlim_t MEMORY_LIMIT=512ULL*1024*1024;
constexpr uint64_t DOMAIN_COUNT=6672876, COVERED_COUNT=6672864;
const Bits BOARD=(Bits(1)<<125)-1;

Bits bit(int p) {assert(p>=0&&p<125);return Bits(1)<<p;}
Bits mask_of(const std::vector<int>& cells) {
  Bits result=0;for(int p:cells){assert(!(result&bit(p)));result|=bit(p);}return result;
}
std::vector<int> cells_of(Bits mask) {
  std::vector<int> result;for(int p=0;p<125;++p)if(mask&bit(p))result.push_back(p);return result;
}
int cell(int x,int y,int z) {return 25*x+5*y+z;}
std::vector<Bits> geometric_lines() {
  std::set<Bits> lines;
  for(int dx=-1;dx<=1;++dx)for(int dy=-1;dy<=1;++dy)for(int dz=-1;dz<=1;++dz) {
    int first=dx?dx:(dy?dy:dz);if(first!=1)continue;
    for(int x=0;x<5;++x)for(int y=0;y<5;++y)for(int z=0;z<5;++z) {
      int ex=x+4*dx,ey=y+4*dy,ez=z+4*dz;
      if(ex<0||ex>=5||ey<0||ey>=5||ez<0||ez>=5)continue;
      Bits line=0;
      for(int t=0;t<5;++t)line|=bit(cell(x+t*dx,y+t*dy,z+t*dz));
      assert(pop(line)==5);assert(lines.insert(line).second);
    }
  }
  assert(lines.size()==109);return {lines.begin(),lines.end()};
}
int oriented(int p,int axis) {
  std::array<int,3> xyz{p/25,(p/5)%5,p%5};std::vector<int> coordinates;
  for(int i=0;i<3;++i)if(i!=axis)coordinates.push_back(xyz[i]);
  coordinates.push_back(xyz[axis]);return cell(coordinates[0],coordinates[1],coordinates[2]);
}
bool won(Bits marks,const std::vector<Bits>& lines) {
  for(Bits e:lines)if((e&marks)==e)return true;return false;
}
struct Graph {Bits domain;std::vector<Bits> edges;};
Graph reconstruct(Bits x,Bits o,int axis,const std::array<uint32_t,5>& masks,
                  const std::vector<Bits>& lines) {
  Bits local=0;
  for(int p=0;p<125;++p){int q=oriented(p,axis);if(masks[q%5]>>(q/5)&1)local|=bit(p);}
  assert(!(local&(x|o)));
  Graph graph{BOARD&~(x|o|local),{}};
  for(Bits e:lines) {
    if(e&o)continue;
    int layer=-1;bool cross=false;
    for(int p:cells_of(e)) {
      int next=oriented(p,axis)%5;
      if(layer<0)layer=next;else if(layer!=next)cross=true;
    }
    if(cross){Bits available=e&graph.domain;assert(pop(available)>=2);graph.edges.push_back(available);}
  }
  // A two-cell edge must own both cells in every two-per-line matching.
  // Reserve them, delete that edge, and propagate their unavailability.
  while(true) {
    auto it=std::find_if(graph.edges.begin(),graph.edges.end(),[](Bits e){return pop(e)==2;});
    if(it==graph.edges.end())break;
    Bits pair=*it;graph.edges.erase(it);assert((pair&graph.domain)==pair);
    graph.domain&=~pair;
    for(Bits& e:graph.edges){e&=~pair;assert(pop(e)>=2);}
  }
  for(Bits e:graph.edges)assert(pop(e)>=3&&pop(e)<=5&&(e&graph.domain)==e);
  assert(graph.edges.size()<=20);
  return graph;
}

int checked_int(std::istream& in,int low,int high) {
  long long value;assert(bool(in>>value));assert(value>=low&&value<=high);return int(value);
}
void write_rows(std::ostream& out,const std::vector<std::vector<int>>& rows) {
  out<<'[';bool first=true;
  for(const auto& row:rows){if(!first)out<<',';first=false;out<<'[';bool inner=true;
    for(int p:row){if(!inner)out<<',';inner=false;out<<p;}out<<']';}out<<']';
}
int run(int argc,char**argv) {
  assert(argc==3);
  rlimit budget{MEMORY_LIMIT,MEMORY_LIMIT};assert(setrlimit(RLIMIT_AS,&budget)==0);
  std::ifstream input(argv[1]);assert(input.good());
  std::string format;assert(bool(input>>format)&&format=="NORMAL_EXPANSION_V1");
  int variant=checked_int(input,121,122);
  int expected_rows=variant==121?44054:39612;
  int count=checked_int(input,expected_rows,expected_rows);
  Bits x=mask_of({1,93,120,variant}),o7=mask_of({0,4,31,33,62,91,124});
  assert(pop(x)==4&&pop(o7)==7&&!(x&o7));
  const auto lines=geometric_lines();assert(!won(x,lines)&&!won(o7,lines));
  auto variables=cells_of(BOARD&~(x|o7));assert(variables.size()==114);
  std::vector<std::vector<int>> wins;
  for(Bits e:lines)if(!(e&o7)) {
    assert(pop(e&x)<=1);
    if(pop(e&x)==1){auto quad=cells_of(e&~x);assert(quad.size()==4);wins.push_back(quad);}
  }
  std::sort(wins.begin(),wins.end());assert(wins.size()==12);
  assert(std::adjacent_find(wins.begin(),wins.end())==wins.end());

  ZDD z;z.node_limit=NODE_LIMIT;ID covered=0;size_t peak_nodes=2;
  auto start=std::chrono::steady_clock::now();
  for(int i=0;i<count;++i) {
    int reply=checked_int(input,0,124),axis=checked_int(input,0,2);
    assert(!(bit(reply)&(x|o7)));
    std::array<uint32_t,5> masks;
    for(auto& m:masks)m=checked_int(input,0,(1<<25)-1);
    Bits o=o7|bit(reply);assert(pop(o)==8&&!won(o,lines));
    auto graph=reconstruct(x,o,axis,masks,lines);
    auto constraints=hall(graph.edges,DEGREE);
    ID family=z.choose(cells_of(graph.domain),DEGREE);
    for(auto c:constraints)family=z.bound(family,c.mask,c.cap);
    covered=z.unite(covered,family);
    assert(z.nodes[covered].count<=DOMAIN_COUNT);
    peak_nodes=std::max(peak_nodes,z.nodes.size());z.clear_caches();
    if((i+1)%50==0)z.collect(covered);
    if((i+1)%1000==0) {
      double seconds=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
      std::cout<<"pair1,"<<variant<<": "<<i+1<<'/'<<count<<" supports; "
               <<z.nodes[covered].count<<" covered; "<<z.nodes.size()<<" live nodes; "
               <<seconds<<" seconds"<<std::endl;
    }
  }
  input>>std::ws;assert(input.peek()==std::char_traits<char>::eof());
  z.collect(covered);
  ID target=z.choose(variables,DEGREE),expected=0;
  for(const auto& quad:wins)expected=z.unite(expected,z.choose(quad,DEGREE));
  ID missing=z.subtract(target,covered);
  // Canonical reduced ZDD equality compares the entire families, not samples.
  assert(missing==expected);
  assert(z.nodes[target].count==DOMAIN_COUNT);
  assert(z.nodes[covered].count==COVERED_COUNT&&z.nodes[missing].count==12);
  assert(z.nodes[covered].count+z.nodes[missing].count==z.nodes[target].count);
  auto complement=z.examples(missing,13);std::sort(complement.begin(),complement.end());
  assert(complement==wins);
  double seconds=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
  rusage usage{};assert(getrusage(RUSAGE_SELF,&usage)==0);
  std::ofstream output(argv[2]);assert(output.good());
  output<<"{\"variant\":"<<variant<<",\"supports\":"<<count<<",\"degree\":4,\"covered\":"
        <<z.nodes[covered].count<<",\"domain\":"<<z.nodes[target].count<<",\"peak_nodes\":"
        <<peak_nodes<<",\"max_rss_kib\":"<<usage.ru_maxrss<<",\"seconds\":"<<seconds
        <<",\"complement\":";write_rows(output,complement);output<<"}\n";
  output.close();assert(output.good());
  std::cout<<"VERIFIED pair1,"<<variant<<": "<<COVERED_COUNT<<'/'<<DOMAIN_COUNT
           <<" covered; exact complement = 12 regenerated X-winning quads; peak RSS "
           <<usage.ru_maxrss<<" KiB"<<std::endl;
  return 0;
}
int main(int argc,char**argv) {
  try{return run(argc,argv);}
  catch(const NodeBudgetExceeded&){std::cerr<<"FAILED: 2,000,000-node budget exhausted; no proof result.\n";}
  catch(const std::bad_alloc&){std::cerr<<"FAILED: 512 MiB memory budget exhausted; no proof result.\n";}
  catch(const std::exception& e){std::cerr<<"FAILED: "<<e.what()<<"; no proof result.\n";}
  return 1;
}
