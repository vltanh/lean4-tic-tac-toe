// Independent conditional routing census. No discovery library or certificate
// is imported: the four stated terminal table domains remain separate gates.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
#ifdef NDEBUG
#error Assertions are required for the ordinary routing proof.
#endif
using U = unsigned __int128;
U bit(int p) { return U(1) << p; }
U cells(std::initializer_list<int> ps) { U b=0; for(int p:ps)b|=bit(p); return b; }
int pop(U b) { return __builtin_popcountll(uint64_t(b))+__builtin_popcountll(uint64_t(b>>64)); }
int point(U b) { assert(pop(b)==1); return uint64_t(b)?__builtin_ctzll(uint64_t(b)):64+__builtin_ctzll(uint64_t(b>>64)); }
const U BOARD=(U(1)<<125)-1;
std::set<U> lines;
bool won(U x) { for(U l:lines) if((l&x)==l)return true; return false; }
U finishers(U x,U o) { U out=0;for(U l:lines)if(!(l&o)&&pop(l&x)==4)out|=l&~x;return out; }
int firstfree(U occupied,const std::vector<int>& choice) { for(int p:choice)if(!(occupied&bit(p)))return p;assert(false);return -1; }
int moved(int p,int flags) {
  int a=p/25,b=p/5%5,c=p%5;
  if(flags&1)std::swap(a,b);
  auto flip=[](int q){return q==0?4:(q==4?0:q);};
  if(flags&2){a=flip(a);b=flip(b);c=flip(c);}
  return 25*a+5*b+c;
}
U moved(U x,int flags) { U y=0;for(int p=0;p<125;++p)if(x&bit(p))y|=bit(moved(p,flags));return y; }
int orientation(int corner) { for(int f=0;f<4;++f)if(moved(corner,f)==24)return f;assert(false);return -1; }
int main() {
  for(int a=0;a<5;++a)for(int b=0;b<5;++b)for(int c=0;c<5;++c)
  for(int da=-1;da<=1;++da)for(int db=-1;db<=1;++db)for(int dc=-1;dc<=1;++dc) {
    if(da==0&&db==0&&dc==0)continue;
    if(a+4*da<0||a+4*da>=5||b+4*db<0||b+4*db>=5||c+4*dc<0||c+4*dc>=5)continue;
    U l=0;for(int j=0;j<5;++j)l|=bit(25*(a+j*da)+5*(b+j*db)+c+j*dc);lines.insert(l);
  }
  assert(lines.size()==109);
  const U B=cells({1,91,93,121}),O5=cells({0,31,33,62,124}),H=cells({90,92,94});
  const U L=cells({90,91,92,93,94});
  assert(!won(B)&&!won(O5));
  std::vector<int> corners={24,20,104,100};
  int pairlines=0;
  for(U l:lines)if(!(l&O5)&&pop(l&B)>1){assert(l==L&&pop(l&B)==2);++pairlines;}
  assert(pairlines==1);
  for(int f=0;f<4;++f) {
    assert(moved(B,f)==B&&moved(O5,f)==O5&&moved(H,f)==H);
    std::set<U> image;for(U l:lines)image.insert(moved(l,f));assert(image==lines);
  }
  for(int h:{90,92,94}) {
    U x=B|(H&~bit(h)),o=O5|bit(h);
    for(U l:lines)if(!(l&o))assert(pop(l&x)<=1);
  }
  uint64_t roots=0,forced=0,histories=0,main=0,late=0,earlylate=0;
  std::map<int,uint64_t> latebyhole;
  std::vector<int> variables;for(int p=0;p<125;++p)if(!((B|O5)&bit(p)))variables.push_back(p);
  assert(variables.size()==116);
  for(size_t i=0;i<variables.size();++i)for(size_t j=i+1;j<variables.size();++j) {
    U x6=B|bit(variables[i])|bit(variables[j]);assert(!won(x6));++roots;
    U holes=finishers(x6,O5);assert(pop(holes)<=1);
    int o6;
    if(holes){++forced;assert(pop(x6&H)==2&&holes==(H&~x6));o6=point(holes);}
    else o6=firstfree(x6|O5,corners);
    U after6=O5|bit(o6);
    assert(!(x6&after6)&&pop(after6)==6&&!won(after6));
    for(int s=0;s<125;++s)if(!((x6|after6)&bit(s))) {
      ++histories;U x7=x6|bit(s);assert(!won(x7));
      if(holes) {
        assert(!finishers(x7,after6));
        int c=firstfree(x7|after6,corners),f=orientation(c),h=moved(o6,f);
        U xx=moved(x7,f),oo=moved(after6|bit(c),f),base=B|(H&~bit(h));
        assert((base&xx)==base&&pop(xx&~base)==1);
        assert(oo==(O5|bit(24)|bit(h))&&!(xx&oo)&&!won(oo));
        ++earlylate;++latebyhole[h];
      } else {
        int f=orientation(o6);U xx=moved(x7,f),oo=moved(after6,f);
        assert(oo==(O5|bit(24))&&(xx&B)==B&&pop(xx&~B)==3&&!(xx&oo));
        U next=finishers(xx,oo);assert(pop(next)<=1);
        if(pop(xx&H)==2) {
          int h=point(H&~xx);assert(next==bit(h));
          U base=B|(H&~bit(h)),final=oo|bit(h);
          assert((base&xx)==base&&pop(xx&~base)==1);
          assert(final==(O5|bit(24)|bit(h))&&!(xx&final)&&!won(final));
          ++late;++latebyhole[h];
        } else {assert(pop(xx&H)<2);++main;}
      }
    }
  }
  assert(roots==6670&&forced==3&&histories==753710);
  assert(main+late+earlylate==histories&&earlylate==339);
  std::cout<<"{\"scope\":\"Conditional routing only; all four continuation tables require independent proof\","
           <<"\"root_positions\":"<<roots<<",\"forced_roots\":"<<forced
           <<",\"histories\":"<<histories<<",\"main_h7\":"<<main
           <<",\"later_four_h8\":"<<late<<",\"early_four_h8\":"<<earlylate
           <<",\"force90\":"<<latebyhole[90]<<",\"force92\":"<<latebyhole[92]
           <<",\"force94\":"<<latebyhole[94]<<"}\n";
  return 0;
}
