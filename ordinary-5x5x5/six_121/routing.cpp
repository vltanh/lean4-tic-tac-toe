// Complete finite routing audit for the self-dual six-round frame.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#ifdef NDEBUG
#error Assertions must remain enabled.
#endif
using B=__uint128_t;
B bit(int p){return B(1)<<p;}
B mask(std::initializer_list<int>ps){B b=0;for(int p:ps)b|=bit(p);return b;}
int pop(B b){return std::popcount(uint64_t(b))+std::popcount(uint64_t(b>>64));}
int low(B b){assert(b);return uint64_t(b)?std::countr_zero(uint64_t(b)):64+std::countr_zero(uint64_t(b>>64));}
int g(int p){constexpr int rho[5]={4,1,2,3,0};return 25*rho[p/5%5]+5*rho[p/25]+rho[p%5];}
B image(B x){B y=0;while(x){int p=low(x);x&=x-1;y|=bit(g(p));}return y;}

int main(int argc,char**argv){
  assert(argc==2);auto started=std::chrono::steady_clock::now();
  const B full=(B(1)<<125)-1,A=mask({1,93,121}),R=bit(120),S=bit(4),
    O=mask({0,31,33,62,91,124}),O5=O&~bit(91),Q=O|S,A4=A|R,A5=A|R|S;
  std::vector<B>lines,live,live5;
  for(int dx=-1;dx<=1;++dx)for(int dy=-1;dy<=1;++dy)for(int dz=-1;dz<=1;++dz){
    int first=dx?dx:dy?dy:dz;if(first!=1)continue;
    for(int x=0;x<5;++x)for(int y=0;y<5;++y)for(int z=0;z<5;++z){
      int u=x+4*dx,v=y+4*dy,w=z+4*dz;if(u<0||u>4||v<0||v>4||w<0||w>4)continue;
      B e=0;for(int t=0;t<5;++t)e|=bit(25*(x+t*dx)+5*(y+t*dy)+z+t*dz);lines.push_back(e);
      if(!(e&O))live.push_back(e);
      if(!(e&O5))live5.push_back(e);
    }
  }
  std::sort(lines.begin(),lines.end());assert(lines.size()==109&&std::adjacent_find(lines.begin(),lines.end())==lines.end());
  assert(image(O)==O&&image(A)==A&&image(R)==S&&image(S)==R);
  for(B e:lines){
    assert(std::binary_search(lines.begin(),lines.end(),image(e)));
    if(!(e&O))assert(pop(e&A5)<=1);
    if(!(e&O5))assert(pop(e&A)<=1);
  }
  std::vector<B>vars;for(int p=0;p<125;++p)if(!(bit(p)&(A|O)))vars.push_back(bit(p));assert(vars.size()==116);
  auto won=[&](B x){for(B e:lines)if((e&x)==e)return true;return false;};
  auto four=[&](B x){B hole=0,line=0;for(B e:live)if(pop(e&x)==4){assert(!hole);hole=e&~x;line=e;assert(pop(hole)==1);}return std::pair<B,B>{hole,line};};
  uint64_t six=0,sixbad=0,early_at91=0;
  for(int a=0;a<116;++a)for(int b=a+1;b<116;++b)for(int c=b+1;c<116;++c){
    B x=A|vars[a]|vars[b]|vars[c];assert(pop(x)==6&&!won(x));++six;
    auto [h,e]=four(x);
    if(h){
      assert(!(e&Q)&&!(e&R)&&!(h&(Q|R))&&!(x&(R|S)));
      for(B other:live5)if(!(other&h))assert(pop(other&x)<=2);
      ++sixbad;
    }
    B h5=0;
    for(B e5:live5)if(pop(e5&x)==4){assert(!h5);h5=e5&~x;}
    if(h5==bit(91)){assert(!h);++early_at91;}
    else assert(h5==h);
  }
  assert(six==253460&&sixbad==32&&early_at91==1);
  // Route indices: 0 both endpoints/direct H7, 1 normal delayed,
  // 2 first hole R, 3 occupied R, 4 occupied S by g,
  // 5 quiet R -> normal H8, 6 quiet S -> g-normal H8,
  // 7 no endpoint -> finish Q and force R (or win).
  std::array<uint64_t,8>count{};uint64_t total=0,wins=0;
  for(int a=0;a<116;++a)for(int b=a+1;b<116;++b)for(int c=b+1;c<116;++c)for(int dd=c+1;dd<116;++dd){
    B x=A|vars[a]|vars[b]|vars[c]|vars[dd];assert(pop(x)==7&&!(x&O));++total;
    if(won(x)){assert(!(x&(R|S)));++wins;continue;}
    auto [h,e]=four(x);const bool xr=bool(x&R),xs=bool(x&S);
    if(xr&&xs){assert((x&A5)==A5&&!h&&pop(x&~A5)==2);++count[0];}
    else if(xr){
      assert((x&A4)==A4&&!(x&Q));
      if(h){assert(!(h&Q)&&!(e&Q));++count[3];}
      else{++count[5];}
    }else if(xs){
      B gx=image(x),gh=image(h),ge=image(e);
      assert((gx&A4)==A4&&!(gx&Q)&&!won(gx));
      if(h){assert(!(gh&Q)&&!(ge&Q));++count[4];}
      else{++count[6];}
    }else if(h==R){
      assert(!(e&Q)&&pop(x&~A)==4);++count[2];
    }else if(h&&h!=S){
      assert(!(h&Q)&&!(e&Q)&&!(x&(Q|R))&&pop(x&~A)==4);
      assert(!won(x|R)&&!won(image(x|S)));++count[1];
    }else{
      // No current four survives O7=S. The opponent must then take R
      // or allow an immediate O win, before a normal source handoff.
      assert(!(x&(Q|R))&&!won(x|R)&&((x|R)&A4)==A4);++count[7];
    }
  }
  const std::array<uint64_t,8>expected{6441,3780,4,48,48,240416,240416,6669084};
  assert(count==expected&&total==7160245&&wins==8);
  uint64_t sum=0;for(auto n:count)sum+=n;assert(sum==total-wins);
  std::ofstream out(argv[1]);assert(out);
  out<<"{\"pre_o6_nonlosing\":"<<six<<",\"pre_o6_default91\":"<<six-sixbad
     <<",\"pre_o6_outside_blocks\":"<<sixbad<<",\"pre_o6_four_at91\":"<<early_at91
     <<",\"post_o6_total\":"<<six<<",\"post_o6_four_exclusions\":"<<sixbad<<",\"post_o6_nonlosing\":"<<six-sixbad
     <<",\"post_x7_total\":"<<total<<",\"post_x7_winning_exclusions\":"<<wins<<",\"post_x7_nonwinning\":"<<sum<<",\"routes\":[";
  for(int i=0;i<8;++i){if(i)out<<',';out<<count[i];}out<<"]}\n";
  std::cout<<"VERIFIED all "<<sum<<" nonwinning X7 routes and "<<six-sixbad<<" nonthreatening post-O6 roots in "
           <<std::chrono::duration<double>(std::chrono::steady_clock::now()-started).count()<<" seconds.\n";
  std::cout<<"VERIFIED all "<<six<<" earlier pre-O6 roots with 91 free; "<<sixbad<<" require the outside-block extension.\n";
}
