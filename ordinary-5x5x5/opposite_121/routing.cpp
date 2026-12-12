// Independently regenerate all ordinary routes into the two complete tables.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#ifdef NDEBUG
#error Assertions must remain enabled.
#endif
using B=__uint128_t;
B bit(int p){return B(1)<<p;}
B mask(std::initializer_list<int> ps){B b=0;for(int p:ps)b|=bit(p);return b;}
int pop(B b){return std::popcount(uint64_t(b))+std::popcount(uint64_t(b>>64));}
int rho(int x){return x==0?4:x==4?0:x;}
int motion(int p,int k){int x=p/25,y=p/5%5,z=p%5;return k==1?25*rho(x)+5*rho(y)+rho(z):k==2?25*y+5*x+z:p;}
B image(B b,int k){B r=0;for(int p=0;p<125;++p)if(b&bit(p))r|=bit(motion(p,k));return r;}
int main(){
 std::vector<B> lines;
 for(int dx=-1;dx<=1;++dx)for(int dy=-1;dy<=1;++dy)for(int dz=-1;dz<=1;++dz){
  int first=dx?dx:dy?dy:dz;if(first!=1)continue;
  for(int x=0;x<5;++x)for(int y=0;y<5;++y)for(int z=0;z<5;++z){
   int u=x+4*dx,v=y+4*dy,w=z+4*dz;if(u<0||u>4||v<0||v>4||w<0||w>4)continue;
   B e=0;for(int t=0;t<5;++t)e|=bit(25*(x+t*dx)+5*(y+t*dy)+z+t*dz);lines.push_back(e);
  }
 }
 std::sort(lines.begin(),lines.end());assert(lines.size()==109&&std::adjacent_find(lines.begin(),lines.end())==lines.end());
 for(int k=0;k<3;++k)for(B e:lines)assert(std::binary_search(lines.begin(),lines.end(),image(e,k)));
 const B opposite=mask({0,1,121,124}),oppositeo=mask({4,31,62,120});
 // Opposite-corner root: the first counter either wins at O6 or reaches
 // one of two five-fixed-X H7 tables, with an exact corner transport.
 for(B e:lines)if(!(e&oppositeo))assert(pop(e&opposite)<=1);
 auto won=[&](B b){for(B e:lines)if((b&e)==e)return true;return false;};
 uint64_t x5roots=0,x6hist=0,counter_wins=0,fam91=0,fam33=0,x7hist=0;
 for(int a=0;a<125;++a)if(!(bit(a)&(opposite|oppositeo))){
  ++x5roots;B x5=opposite|bit(a);int q5=a==33?91:33;B o5=oppositeo|bit(q5);
  assert(!(x5&o5)&&!won(x5)&&!won(o5));
  for(int b=0;b<125;++b)if(!(bit(b)&(x5|o5))){
   B x6=x5|bit(b);++x6hist;assert(!won(x6));
   if(a!=33&&!(x6&bit(91))){assert(!(o5&bit(91))&&won(o5|bit(91)));++counter_wins;continue;}
   int endpoint=a==33?33:91;B fixed=opposite|bit(endpoint);assert((x6&fixed)==fixed);
   int q6=x6&bit(20)?100:20,k=q6==100?2:0;B o6=o5|bit(q6);
   assert(!(x6&o6)&&!won(o6));B xx=image(x6,k),oo=image(o6,k);
   B expected=oppositeo|bit(endpoint==91?33:91)|bit(20);
   assert(oo==expected&&(xx&fixed)==fixed);if(endpoint==91)++fam91;else++fam33;
   for(B e:lines)if(!(e&oo))assert(pop(e&fixed)<=1);
   for(int c=0;c<125;++c)if(!(bit(c)&(x6|o6))){
    B x7=x6|bit(c);assert(!won(x7));B mapped=image(x7,k);
    assert(pop(mapped&~fixed)==2&&!(mapped&oo));++x7hist;
   }
  }
 }
 assert(x5roots==117&&x6hist==13455&&counter_wins==13110&&fam91==230&&fam33==115&&x7hist==38985);
 std::cout<<"{\"x5\":117,\"x6\":13455,\"counter_wins\":13110,\"endpoint91\":230,\"endpoint33\":115,\"x7\":38985}\n";
}
