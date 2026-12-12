// Independent actual prefix census. All continuation theorems remain premises.
#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
#ifdef NDEBUG
#error Assertions must remain enabled
#endif
using B=__uint128_t;
B bit(int p){return B(1)<<p;}
B mask(std::initializer_list<int> ps){B b=0;for(int p:ps)b|=bit(p);return b;}
int pop(B b){return std::popcount(uint64_t(b))+std::popcount(uint64_t(b>>64));}
int main(){
 std::vector<B> lines;
 for(int dx=-1;dx<=1;++dx)for(int dy=-1;dy<=1;++dy)for(int dz=-1;dz<=1;++dz){
  int first=dx?dx:dy?dy:dz;if(first!=1)continue;
  for(int x=0;x<5;++x)for(int y=0;y<5;++y)for(int z=0;z<5;++z){
   int u=x+4*dx,v=y+4*dy,w=z+4*dz;
   if(u<0||u>4||v<0||v>4||w<0||w>4)continue;
   B e=0;for(int t=0;t<5;++t)e|=bit(25*(x+t*dx)+5*(y+t*dy)+z+t*dz);
   lines.push_back(e);
  }
 }
 std::sort(lines.begin(),lines.end());
 assert(lines.size()==109&&std::adjacent_find(lines.begin(),lines.end())==lines.end());
 auto won=[&](B b){for(B e:lines)if((b&e)==e)return true;return false;};
 auto holes=[&](B x,B o){B h=0;for(B e:lines)if(!(e&o)&&pop(e&x)==4)h|=e&~x;return h;};
 const B pair=mask({1,123}),o2=mask({31,62}),normal=mask({0,31,62,124}),
  earlybase=mask({1,123,124}),earlyo=mask({0,31,62,120}),
  prior=mask({0,120,124});
 assert(!(pair&o2)&&!(prior&(pair|o2))&&pop(prior)==3);
 std::set<B> normal_roots,early_roots;
 uint64_t third=0,hist=0,normal_hist=0,early_hist=0;
 for(int a=0;a<125;++a)if(!(bit(a)&(pair|o2|prior))){
  ++third;B x3=pair|bit(a),o3=o2|bit(0);assert(!(x3&o3));
  for(int b=0;b<125;++b)if(!(bit(b)&(x3|o3))){
   B x=x3|bit(b);int q=b==124?120:124;
   assert(!(bit(q)&(x|o3))&&!won(x));B o=o3|bit(q);++hist;
   if(b==124){assert(o==earlyo&&(x&earlybase)==earlybase);++early_hist;early_roots.insert(x);}
   else{assert(o==normal&&(x&pair)==pair);++normal_hist;normal_roots.insert(x);}
  }
 }
 assert(third==118&&hist==14042&&normal_hist==13924&&early_hist==118);
 assert(normal_roots.size()==7021&&early_roots.size()==118);
 const B A=mask({1,93,123}),o5=normal|bit(33);
 std::set<B> x5sets,early33sets,nextsets;
 uint64_t x5hist=0,o5wins=0,e33hist=0,next_hist=0,forced33hist=0;
 for(B x4:normal_roots)for(int a=0;a<125;++a)if(!(bit(a)&(x4|normal))){
  B x5=x4|bit(a);assert(!won(x5));++x5hist;x5sets.insert(x5);
  if(!(x5&bit(93))){assert(won(normal|bit(93)));++o5wins;continue;}
  assert((x5&A)==A);
  if(x5&bit(33)){++e33hist;early33sets.insert(x5);}
  else{
   B h=holes(x5,normal);assert(!h||h==bit(33));forced33hist+=bool(h);
   assert(!(x5&o5));++next_hist;nextsets.insert(x5);
  }
 }
 assert(x5sets.size()==273819&&x5hist==821457);
 assert(early33sets.size()==117&&nextsets.size()==6786);
 std::set<B> sixsets,early91sets;uint64_t x6hist=0,sixhist=0,e91hist=0;
 for(B x5:nextsets)for(int a=0;a<125;++a)if(!(bit(a)&(x5|o5))){
  B x6=x5|bit(a);assert(!won(x6));++x6hist;
  if(x6&bit(91)){++e91hist;early91sets.insert(x6);}
  else{++sixhist;sixsets.insert(x6);}
 }
 assert(x6hist==780390&&sixhist==760380&&e91hist==20010);
 assert(sixsets.size()==253460&&early91sets.size()==6670);
 std::cout<<"{\"conditional_geometry_only\":true,\"complete_second_opening\":false,"
  <<"\"new_third_choices\":"<<third<<",\"fourth_histories\":"<<hist
  <<",\"normal_fourth_histories\":"<<normal_hist<<",\"early124_histories\":"<<early_hist
  <<",\"normal_x4_sets\":"<<normal_roots.size()<<",\"early124_x4_sets\":"<<early_roots.size()
  <<",\"normal_x5_histories\":"<<x5hist<<",\"normal_x5_sets\":"<<x5sets.size()
  <<",\"actual_O5_win_histories\":"<<o5wins<<",\"early33_histories\":"<<e33hist
  <<",\"early33_x5_sets\":"<<early33sets.size()<<",\"normal_x6_start_histories\":"<<next_hist
  <<",\"normal_x6_start_sets\":"<<nextsets.size()<<",\"forced_O5_33_histories\":"<<forced33hist
  <<",\"normal_x6_histories\":"<<x6hist<<",\"normal_entry_histories\":"<<sixhist
  <<",\"early91_entry_histories\":"<<e91hist<<",\"normal_entry_sets\":"<<sixsets.size()
  <<",\"early91_entry_sets\":"<<early91sets.size()<<"}\n";
}
