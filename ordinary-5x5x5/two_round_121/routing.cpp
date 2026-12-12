// Exact prefix composition, conditional on the separately checked defenses.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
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
 const B pair=mask({1,121}),o2=mask({31,62}),normal=mask({0,31,62,124}),
  earlybase=mask({1,121,124}),earlyo=mask({0,31,62,120}),
  opposite=mask({0,1,121,124}),oppositeo=mask({4,31,62,120});
 for(B e:lines)if(!(e&o2))assert(pop(e&pair)<=1);
 std::set<B> normal_roots;
 uint64_t third=0,hist=0,normal_hist=0,early_hist=0,opposite_hist=0,reflected_four=0;
 for(int a=0;a<125;++a)if(!(bit(a)&(pair|o2))){
  ++third;int q3=a==0?4:a==124?120:a==120?124:0;
  B x3=pair|bit(a),o3=o2|bit(q3);assert(!(x3&o3));
  for(int b=0;b<125;++b)if(!(bit(b)&(x3|o3))){
   B x=x3|bit(b);int q4,k=0,route=0;
   if(a==0||a==124){k=a==0?1:0;B xx=image(x,k);
    if(xx&bit(0)){q4=motion(4,k);route=2;}
    else{q4=motion(0,k);route=1;}
   }else if(a==120){
    if(b==0){q4=4;k=1;route=1;++reflected_four;}else q4=0;
   }else if(b==124){q4=120;route=1;}else q4=124;
   assert(!(bit(q4)&(x|o3)));B o=o3|bit(q4);++hist;
   if(route==0){assert(o==normal&&(x&pair)==pair);++normal_hist;normal_roots.insert(x);}
   else if(route==1){B xx=image(x,k),oo=image(o,k);assert(oo==earlyo&&(xx&earlybase)==earlybase&&!(xx&bit(120)));++early_hist;}
   else{assert(x==opposite&&o==oppositeo);++opposite_hist;}
  }
 }
 assert(third==121&&hist==14399&&normal_hist==14042&&early_hist==355&&opposite_hist==2&&reflected_four==1);

 assert(normal_roots.size()==7021);
 auto won=[&](B b){for(B e:lines)if((b&e)==e)return true;return false;};
 const B A=mask({1,93,121}),o5=normal|bit(33),early33=A|bit(33),early91=A|bit(91);
 for(B e:lines)if(!(e&normal))assert(pop(e&A)<=1);
 std::set<B> x5sets,early33sets,nextsets;
 uint64_t x5hist=0,o5wins=0,e33hist=0,next_hist=0;
 for(B x4:normal_roots)for(int a=0;a<125;++a)if(!(bit(a)&(x4|normal))){
  B x5=x4|bit(a);assert(!won(x5));++x5hist;x5sets.insert(x5);
  if(!(x5&bit(93))){assert(won(normal|bit(93)));++o5wins;continue;}
  assert((x5&A)==A);
  if(x5&bit(33)){assert((x5&early33)==early33);++e33hist;early33sets.insert(x5);}
  else{assert(!(x5&o5));++next_hist;nextsets.insert(x5);}
 }
 assert(x5sets.size()==273819&&x5hist==821457&&o5wins==800748);
 assert(e33hist==351&&early33sets.size()==117&&next_hist==20358&&nextsets.size()==6786);
 std::set<B> sixsets,early91sets;uint64_t x6hist=0,sixhist=0,e91hist=0;
 for(B x5:nextsets)for(int a=0;a<125;++a)if(!(bit(a)&(x5|o5))){
  B x6=x5|bit(a);assert(!won(x6));++x6hist;
  if(x6&bit(91)){assert((x6&early91)==early91);++e91hist;early91sets.insert(x6);}
  else{assert((x6&A)==A);++sixhist;sixsets.insert(x6);}
 }
 assert(x6hist==780390&&sixhist==760380&&e91hist==20010);
 assert(sixsets.size()==253460&&early91sets.size()==6670);
 std::cout<<"{\"third_choices\":121,\"fourth_histories\":14399,\"normal_histories\":14042,\"early124_histories\":355,\"opposite_histories\":2,\"reflected_early4\":1,\"normal_x4_sets\":7021,\"normal_x5_histories\":821457,\"normal_x5_sets\":273819,\"o5_wins\":800748,\"early33_histories\":351,\"early33_sets\":117,\"normal_x6_start_histories\":20358,\"normal_x6_start_sets\":6786,\"normal_x6_histories\":780390,\"six_histories\":760380,\"early91_histories\":20010,\"six_sets\":253460,\"early91_sets\":6670}\n";
}
