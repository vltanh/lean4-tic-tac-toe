// Fresh finite bound: five historical outside four-lines need at least 12 X.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#ifdef NDEBUG
#error Run the independent checker with assertions enabled.
#endif
using B=__uint128_t;
B bit(int p){return B(1)<<p;}
int count(B b){return std::popcount(uint64_t(b))+std::popcount(uint64_t(b>>64));}
B mask(std::initializer_list<int> ps){B b=0;for(int p:ps)b|=bit(p);return b;}
int main(){
  const B prohibited=mask({0,4,31,33,62,91,120,124});
  std::vector<B> all,lines;
  for(int dx=-1;dx<=1;++dx)for(int dy=-1;dy<=1;++dy)for(int dz=-1;dz<=1;++dz){
    int first=dx?dx:dy?dy:dz;if(first!=1)continue;
    for(int x=0;x<5;++x)for(int y=0;y<5;++y)for(int z=0;z<5;++z){
      int u=x+4*dx,v=y+4*dy,w=z+4*dz;
      if(u<0||u>4||v<0||v>4||w<0||w>4)continue;
      B e=0;for(int t=0;t<5;++t)e|=bit(25*(x+t*dx)+5*(y+t*dy)+z+t*dz);
      assert(count(e)==5);all.push_back(e);
      if(!(e&prohibited))lines.push_back(e);
    }
  }
  std::sort(all.begin(),all.end());
  assert(all.size()==109&&std::adjacent_find(all.begin(),all.end())==all.end());
  for(size_t i=0;i<all.size();++i)for(size_t j=0;j<i;++j)assert(count(all[i]&all[j])<=1);
  assert(lines.size()==60);
  int minimum=125;uint64_t visited=0;
  for(int a=0;a<60;++a)for(int b=a+1;b<60;++b)for(int c=b+1;c<60;++c)
  for(int d=c+1;d<60;++d)for(int e=d+1;e<60;++e){
    ++visited;std::array<B,5>ls{lines[a],lines[b],lines[c],lines[d],lines[e]};
    B joined=0;for(B l:ls)joined|=l;
    const int required=count(joined)-5;
    if(required>=minimum)continue;
    bool possible=true;
    for(int i=0;i<5;++i){
      B others=0;for(int j=0;j<5;++j)if(i!=j)others|=ls[j];
      if(!(ls[i]&~others)){possible=false;break;}
    }
    if(possible)minimum=required;
  }
  assert(visited==5461512&&minimum==12);
  std::cout<<"VERIFIED five-block bound: "<<visited
           <<" five-line sets; minimum X-union after five private holes = "<<minimum<<".\n";
}
