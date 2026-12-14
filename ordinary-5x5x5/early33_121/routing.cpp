// Independent finite reduction of E33 to three conditional H7 tables.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#ifdef NDEBUG
#error Assertions are required.
#endif
using B = __uint128_t;
B bit(int p) { return B(1) << p; }
B mask(std::initializer_list<int> xs) { B r=0; for (int p:xs) r|=bit(p); return r; }
int pop(B b) { return std::popcount(uint64_t(b))+std::popcount(uint64_t(b>>64)); }
int rho(int x) { return x==0?4:x==4?0:x; }
int motion(int p,int k) {
  int x=p/25,y=p/5%5,z=p%5;
  if(k==1) return 25*rho(y)+5*rho(x)+rho(z);
  if(k==2) return 25*y+5*x+z;
  return p;
}
B image(B b,int k) { B r=0; for(int p=0;p<125;++p) if(b&bit(p))r|=bit(motion(p,k)); return r; }
int main() {
  const B fixed=mask({1,33,93,121}),o4=mask({0,31,62,124});
  const std::array<B,3> bases{fixed,fixed|bit(63),fixed|mask({4,120})};
  const std::array<B,3> os{o4|mask({4,63}),o4|mask({3,24}),o4|mask({24,63})};
  std::vector<B> lines;
  for(int dx=-1;dx<=1;++dx)for(int dy=-1;dy<=1;++dy)for(int dz=-1;dz<=1;++dz) {
    int first=dx?dx:dy?dy:dz; if(first!=1)continue;
    for(int x=0;x<5;++x)for(int y=0;y<5;++y)for(int z=0;z<5;++z) {
      int u=x+4*dx,v=y+4*dy,w=z+4*dz;
      if(u<0||u>4||v<0||v>4||w<0||w>4)continue;
      B e=0;for(int t=0;t<5;++t)e|=bit(25*(x+t*dx)+5*(y+t*dy)+z+t*dz);
      lines.push_back(e);
    }
  }
  std::sort(lines.begin(),lines.end());
  assert(lines.size()==109&&std::adjacent_find(lines.begin(),lines.end())==lines.end());
  for(int k=0;k<3;++k) {
    for(B e:lines)assert(std::binary_search(lines.begin(),lines.end(),image(e,k)));
    assert(image(fixed,k)==fixed&&image(o4,k)==o4);
  }
  for(int f=0;f<3;++f)for(B e:lines)if(!(e&os[f]))assert(pop(e&bases[f])<=1);
  std::array<uint64_t,3> roots{}, histories{};uint64_t five=0;
  for(int a=0;a<125;++a)if(!(bit(a)&(fixed|o4))) {
    B x5=fixed|bit(a),o5=o4|bit(a==63?3:63);++five;
    assert(!(x5&o5)&&pop(x5)==5&&pop(o5)==5);
    for(B e:lines)if(!(e&o5))assert(pop(e&x5)<=2);
    for(int b=0;b<125;++b)if(!(bit(b)&(x5|o5))) {
      B x6=x5|bit(b);int frame=0,k=0,q=4;
      if(a==63) { frame=1;q=24;if(x6&bit(24)){q=104;k=2;} }
      else if(x6&bit(4)) {
        if(x6&bit(120)){frame=2;q=24;}
        else {q=120;k=1;}
      }
      B o6=o5|bit(q);assert(!(x6&o6)&&pop(o6)==6);
      assert(image(o6,k)==os[frame]&&(image(x6,k)&bases[frame])==bases[frame]);
      for(B e:lines)if(!(e&o6))assert(pop(e&x6)<=3);
      ++roots[frame];
      for(int c=0;c<125;++c)if(!(bit(c)&(x6|o6))) {
        B x7=x6|bit(c),canonical=image(x7,k);
        assert(pop(canonical)==7&&!(canonical&os[frame]));
        assert((canonical&bases[frame])==bases[frame]);
        for(B e:lines)assert((e&x7)!=e);
        ++histories[frame];
      }
    }
  }
  assert(five==117);
  assert((roots==std::array<uint64_t,3>{13338,115,2}));
  assert((histories==std::array<uint64_t,3>{1507194,12995,226}));
  std::cout<<"VERIFIED conditional routing: 117 X5 roots, 13455 X6 histories, "
           <<"1520415 X7 histories. Required tables remain separate obligations.\n";
  std::cout<<"{\"x5\":117,\"x6_routes\":[13338,115,2],\"x7_routes\":[1507194,12995,226]}\n";
}
