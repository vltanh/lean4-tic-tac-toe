// Independent exhaustive small-prefix census. No source data is read.
#include <array>
#include <bit>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
using Bits=__uint128_t;
Bits bit(int p){return Bits(1)<<p;}
int count(Bits b){return std::popcount((unsigned long long)b)+std::popcount((unsigned long long)(b>>64));}
int cell(Bits b){assert(count(b)==1);for(int p=0;p<125;p++)if(b&bit(p))return p;return-1;}
Bits mask(std::initializer_list<int>a){Bits b=0;for(int p:a)b|=bit(p);return b;}
int main(){
 std::set<Bits> unique;
 for(int a=0;a<125;a++)for(int b=a+1;b<125;b++){
  std::array<int,3>x{a/25,a/5%5,a%5},y{b/25,b/5%5,b%5},d{};bool ok=true;
  for(int j=0;j<3;j++){int z=y[j]-x[j];if(z!=0&&z!=4&&z!=-4)ok=false;d[j]=z/4;}
  if(!ok)continue;Bits line=0;
  for(int t=0;t<5;t++)line|=bit(25*(x[0]+t*d[0])+5*(x[1]+t*d[1])+x[2]+t*d[2]);
  assert(count(line)==5);unique.insert(line);
 }
 assert(unique.size()==109);std::vector<Bits>lines(unique.begin(),unique.end());
 auto scan=[&](Bits base,Bits before){
  std::vector<int>vars;for(int p=0;p<125;p++)if(!((base|before)&bit(p)))vars.push_back(p);
  std::vector<std::pair<Bits,int>> roots;
  for(int a=0;a<int(vars.size());a++)for(int b=a+1;b<int(vars.size());b++)for(int c=b+1;c<int(vars.size());c++){
   Bits x=base|bit(vars[a])|bit(vars[b])|bit(vars[c]);bool win=false;std::set<int>holes;
   for(Bits e:lines){if((e&x)==e)win=true;if(!(e&before)&&count(e&x)==4)holes.insert(cell(e&~x));}
   if(win)continue;assert(holes.size()<=1);if(!holes.empty())roots.push_back({x,*holes.begin()});
  }
  return roots;
 };
 auto fourth=scan(mask({1}),mask({0,31,62}));
 auto fifth=scan(mask({1,93}),mask({0,31,62,124}));
 assert(fourth.size()==8&&fifth.size()==32);
 auto emit=[](const auto&rows){std::cout<<'[';bool first=true;for(auto[x,h]:rows){
  if(!first)std::cout<<',';first=false;std::cout<<"{\"x\":[";bool a=true;
  for(int p=0;p<125;p++)if(x&bit(p)){if(!a)std::cout<<',';a=false;std::cout<<p;}
  std::cout<<"],\"hole\":"<<h<<'}';}std::cout<<']';};
 std::cout<<"{\"lines\":109,\"fourth\":";emit(fourth);std::cout<<",\"fifth\":";emit(fifth);std::cout<<"}\n";
}
