// Exact bounded complement coverage for small fixed-cardinality set families.
// Input is normalized by transfer_zdd.py; this file has no JSON dependency.
#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <random>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>

using Id = uint32_t;
struct Node { uint8_t v; Id lo, hi; };
struct CapExceeded : std::runtime_error {
  CapExceeded() : std::runtime_error("ZDD node cap reached") {}
};

// 0 is the empty family; 1 is the family containing just the empty set.
// Suppressing a node with hi=0 is the only reduction besides unique interning.
class Zdd {
 public:
  int n;
  size_t cap;
  size_t peak = 2, collections = 0;
  std::vector<Node> nodes;
  std::unordered_map<uint64_t, Id> unique;
  explicit Zdd(int count, size_t limit = 2000000) : n(count), cap(limit) {
    if (n < 0 || n > 125 || cap < 2 || cap > (1u << 21))
      throw std::runtime_error("invalid ZDD limits");
    nodes.push_back({uint8_t(n), 0, 0});
    nodes.push_back({uint8_t(n), 0, 0});
    unique.reserve(std::min<size_t>(cap, 500000));
  }
  Id make(int v, Id lo, Id hi) {
    if (!hi) return lo;
    if (v < 0 || v >= n || nodes[lo].v <= v || nodes[hi].v <= v)
      throw std::runtime_error("unordered ZDD node");
    uint64_t key = (uint64_t(v) << 42) | (uint64_t(lo) << 21) | hi;
    auto it = unique.find(key);
    if (it != unique.end()) return it->second;
    if (nodes.size() == cap) throw CapExceeded();
    Id r = Id(nodes.size());
    nodes.push_back({uint8_t(v), lo, hi}); unique.emplace(key, r);
    peak = std::max(peak, nodes.size()); return r;
  }
  Id choose(int k, const std::vector<bool>& required = {}) {
    std::vector<std::vector<Id>> memo(n + 1, std::vector<Id>(k + 1, UINT32_MAX));
    auto rec = [&](auto&& self, int p, int left) -> Id {
      if (left < 0 || n - p < left) return 0;
      if (p == n) return left == 0;
      Id& ans = memo[p][left];
      if (ans != UINT32_MAX) return ans;
      if (!required.empty() && required[p])
        return ans = make(p, 0, self(self, p + 1, left - 1));
      return ans = make(p, self(self, p + 1, left), self(self, p + 1, left - 1));
    };
    return rec(rec, 0, k);
  }
  Id allowed(Id root, const std::vector<bool>& mask) {
    std::unordered_map<Id, Id> memo;
    auto rec = [&](auto&& self, Id p) -> Id {
      if (p < 2) return p;
      auto it = memo.find(p); if (it != memo.end()) return it->second;
      Node x = nodes[p];
      Id r = mask[x.v] ? make(x.v, self(self, x.lo), self(self, x.hi))
                      : self(self, x.lo);
      memo.emplace(p, r); return r;
    };
    return rec(rec, root);
  }
  Id quota(Id root, const std::vector<bool>& mask, int maximum) {
    std::vector<int> suffix(n + 1, 0);
    for (int i = n - 1; i >= 0; --i) suffix[i] = suffix[i + 1] + mask[i];
    std::unordered_map<uint64_t, Id> memo;
    auto rec = [&](auto&& self, Id p, int left) -> Id {
      if (left < 0) return 0;
      if (p < 2 || suffix[nodes[p].v] <= left) return p;
      uint64_t key = (uint64_t(p) << 3) | left;
      auto it = memo.find(key); if (it != memo.end()) return it->second;
      Node x = nodes[p];
      Id r = make(x.v, self(self, x.lo, left),
                  self(self, x.hi, left - mask[x.v]));
      memo.emplace(key, r); return r;
    };
    return rec(rec, root, maximum);
  }
  Id subtract(Id a, Id b) {
    std::unordered_map<uint64_t, Id> memo;
    auto rec = [&](auto&& self, Id p, Id q) -> Id {
      if (!p || p == q) return 0;
      if (!q) return p;
      uint64_t key = (uint64_t(p) << 32) | q;
      auto it = memo.find(key); if (it != memo.end()) return it->second;
      Node x = nodes[p], y = nodes[q]; Id r;
      if (x.v == y.v)
        r = make(x.v, self(self, x.lo, y.lo), self(self, x.hi, y.hi));
      else if (x.v < y.v)
        r = make(x.v, self(self, x.lo, q), x.hi);
      else r = self(self, p, y.lo);
      memo.emplace(key, r); return r;
    };
    return rec(rec, a, b);
  }
  uint64_t count(Id root) const {
    std::vector<uint64_t> memo(nodes.size(), UINT64_MAX); memo[0]=0; memo[1]=1;
    auto rec = [&](auto&& self, Id p) -> uint64_t {
      if (memo[p] != UINT64_MAX) return memo[p];
      return memo[p] = self(self, nodes[p].lo) + self(self, nodes[p].hi);
    };
    return rec(rec, root);
  }
  bool member(Id root, uint64_t set) const {
    if (n > 63) throw std::runtime_error("member is only a small-test helper");
    while (root >= 2) {
      Node x=nodes[root]; uint64_t bit=uint64_t(1)<<x.v;
      if (set & (bit-1)) return false;
      root = set & bit ? x.hi : x.lo; set &= ~bit;
    }
    return root == 1 && set == 0;
  }
  std::vector<std::vector<int>> witnesses(Id root, size_t limit) const {
    std::vector<std::vector<int>> out; std::vector<int> prefix;
    auto rec = [&](auto&& self, Id p) -> void {
      if (!p || out.size() == limit) return;
      if (p == 1) { out.push_back(prefix); return; }
      Node x=nodes[p];
      prefix.push_back(x.v); self(self, x.hi); prefix.pop_back();
      self(self, x.lo);
    };
    rec(rec, root); return out;
  }
  // Between rows all temporary roots are dead. Compact only the uncovered DAG.
  Id collect(Id root) {
    Zdd next(n, cap);
    std::vector<Id> memo(nodes.size(), UINT32_MAX); memo[0]=0; memo[1]=1;
    auto rec = [&](auto&& self, Id p) -> Id {
      if (memo[p] != UINT32_MAX) return memo[p];
      Node x = nodes[p];
      return memo[p] = next.make(x.v, self(self,x.lo), self(self,x.hi));
    };
    Id r = rec(rec, root);
    nodes.swap(next.nodes); unique.swap(next.unique); ++collections;
    return r;
  }
};

struct Cut { int q; std::vector<bool> mask; };
struct Row { long long source; std::vector<bool> allowed; std::vector<Cut> cuts; };

Id remove_row(Zdd& z, Id root, const Row& row) {
  Id covered=z.allowed(root,row.allowed);
  for (const auto& cut:row.cuts) {
    if (!covered) break;
    covered=z.quota(covered,cut.mask,cut.q);
  }
  return z.subtract(root,covered);
}

void selftest() {
  std::mt19937 rng(91027); uint64_t families=0, memberships=0;
  for(int n=0;n<=11;++n) for(int k=0;k<=std::min(n,4);++k) {
    Zdd z(n,20000);Id root=z.choose(k);std::unordered_set<uint64_t> expected;
    for(uint64_t s=0;s<(uint64_t(1)<<n);++s) if(std::popcount(s)==k) expected.insert(s);
    auto audit=[&]() {
      if(z.count(root)!=expected.size()) throw std::runtime_error("test count mismatch");
      for(uint64_t s=0;s<(uint64_t(1)<<n);++s) {
        ++memberships;
        if(z.member(root,s)!=bool(expected.count(s))) throw std::runtime_error("test membership mismatch");
      }
      auto ws=z.witnesses(root,expected.size()+1);
      if(ws.size()!=expected.size()) throw std::runtime_error("test witness mismatch");
      for(const auto& w:ws){uint64_t s=0;for(int p:w)s|=uint64_t(1)<<p;
        if(!expected.count(s))throw std::runtime_error("test invalid witness");}
      ++families;
    };
    audit();
    for(int iteration=0;iteration<20;++iteration) {
      Row row;row.allowed.assign(n,false);
      for(int p=0;p<n;++p)row.allowed[p]=rng()%5!=0;
      for(int j=0;j<3;++j){Cut c;c.q=rng()%5;c.mask.assign(n,false);
        for(int p=0;p<n;++p)c.mask[p]=rng()%2;row.cuts.push_back(c);}
      root=remove_row(z,root,row);
      for(auto it=expected.begin();it!=expected.end();) {
        uint64_t s=*it;bool covered=true;
        for(int p=0;p<n;++p)if((s>>p&1)&&!row.allowed[p])covered=false;
        for(const auto& c:row.cuts){int hits=0;for(int p=0;p<n;++p)hits+=(s>>p&1)&&c.mask[p];
          if(hits>c.q)covered=false;}
        if(covered)it=expected.erase(it);else++it;
      }
      audit();root=z.collect(root);audit();
    }
    // Required elements exclude precisely the sets containing all of them.
    root=z.choose(k);std::vector<bool> req(n,false);if(n)req[n/2]=true;
    Id excluded=z.choose(k,req);root=z.subtract(root,excluded);
    uint64_t need=n?(uint64_t(1)<<(n/2)):0;
    expected.clear();for(uint64_t s=0;s<(uint64_t(1)<<n);++s)
      if(std::popcount(s)==k&&(s&need)!=need)expected.insert(s);
    audit();
  }
  // Overflow is explicit and collection can recover the pre-operation root.
  Zdd capped(20,70);Id original=capped.choose(4);bool overflow=false;
  try {for(int p=0;p<20;++p){std::vector<bool> mask(20,true);mask[p]=false;
      capped.allowed(original,mask);}}catch(const CapExceeded&){overflow=true;}
  if(!overflow)throw std::runtime_error("missing overflow test");
  original=capped.collect(original);
  if(capped.count(original)!=4845)throw std::runtime_error("overflow recovery mismatch");
  std::cout<<"SELFTEST "<<families<<" families, "<<memberships
           <<" membership checks, explicit node-cap recovery passed\n";
}

int main(int argc,char** argv) {
  try {
    if(argc==2&&std::string(argv[1])=="--selftest"){selftest();return 0;}
    if(argc<2){std::cerr<<"usage: transfer_zdd_bin input.txt [node-cap]\n";return 2;}
    std::ifstream in(argv[1]);std::string magic;int n,k,nwins;size_t nrows;
    in>>magic>>n>>k>>nwins>>nrows;
    if(!in||magic!="TRANSFER-ZDD-V1"||k<0||k>4)throw std::runtime_error("invalid input header");
    size_t cap=argc>2?std::stoull(argv[2]):2000000;
    std::vector<int> labels(n);for(int& p:labels)in>>p;
    Zdd z(n,cap);Id root=z.choose(k);
    for(int i=0;i<nwins;++i){int size;in>>size;std::vector<bool> req(n,false);
      for(int j=0;j<size;++j){int p;in>>p;if(p<0||p>=n)throw std::runtime_error("bad required variable");req[p]=true;}
      root=z.subtract(root,z.choose(k,req));}
    root=z.collect(root);uint64_t initial=z.count(root);
    auto started=std::chrono::steady_clock::now();size_t processed=0,changed=0;
    std::cerr<<"START "<<initial<<" sets, "<<nrows<<" domains\n";
    bool capped=false;
    for(size_t i=0;i<nrows;++i){Row row;int size,ncuts;in>>row.source>>size>>ncuts;
      row.allowed.assign(n,false);for(int j=0;j<size;++j){int p;in>>p;
        if(p<0||p>=n)throw std::runtime_error("bad allowed variable");row.allowed[p]=true;}
      for(int j=0;j<ncuts;++j){Cut c;int count;in>>c.q>>count;c.mask.assign(n,false);
        if(c.q<0||c.q>4)throw std::runtime_error("bad quota");
        for(int h=0;h<count;++h){int p;in>>p;if(p<0||p>=n)throw std::runtime_error("bad quota variable");c.mask[p]=true;}
        row.cuts.push_back(std::move(c));}
      if(!in)throw std::runtime_error("truncated domain input");
      if(!root){processed=nrows;break;}
      bool retried=false;
      while(true){
        try {Id next=remove_row(z,root,row);changed+=next!=root;root=next;break;}
        catch(const CapExceeded&){
          if(retried){capped=true;break;}
          root=z.collect(root);retried=true;
        }
      }
      if(capped)break;
      processed=i+1;
      // Avoid frequent full DAG walks; compact when accumulated garbage is large.
      if(z.nodes.size()>cap*3/4)root=z.collect(root);
      if(processed%1000==0||processed==nrows){
        double seconds=std::chrono::duration<double>(std::chrono::steady_clock::now()-started).count();
        std::cerr<<"PROGRESS "<<processed<<" remaining "<<z.count(root)
                 <<" nodes "<<z.nodes.size()<<" collections "<<z.collections
                 <<" seconds "<<seconds<<'\n';
      }
    }
    root=z.collect(root);
    double seconds=std::chrono::duration<double>(std::chrono::steady_clock::now()-started).count();
    std::cout<<"{\"status\":\""<<(capped?"node_cap":root?"uncovered":"covered")
             <<"\",\"initial\":"<<initial<<",\"remaining\":"<<z.count(root)
             <<",\"processed\":"<<processed<<",\"domains\":"<<nrows
             <<",\"changed\":"<<changed<<",\"nodes\":"<<z.nodes.size()
             <<",\"peak_nodes\":"<<z.peak<<",\"collections\":"<<z.collections
             <<",\"seconds\":"<<seconds<<",\"witnesses\":[";
    bool first=true;for(const auto& w:z.witnesses(root,20)){
      if(!first)std::cout<<',';first=false;std::cout<<'[';
      for(size_t j=0;j<w.size();++j){if(j)std::cout<<',';std::cout<<labels[w[j]];}
      std::cout<<']';}std::cout<<"]}\n";
    return capped?3:0;
  }catch(const std::exception& e){std::cerr<<"ERROR "<<e.what()<<'\n';return 1;}
}
