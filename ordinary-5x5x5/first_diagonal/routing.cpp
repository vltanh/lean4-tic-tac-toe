// Independent ordinary-move routing for the proposed D0 opening continuation.
// This checks the composition only. The referenced complete tables and all
// exceptional leaves must separately pass their independent certificate checks.
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
#include <algorithm>

using U=unsigned __int128;
U bit(int p){return U(1)<<p;}
int count(U m){return std::popcount(uint64_t(m))+std::popcount(uint64_t(m>>64));}
int first(U m){return uint64_t(m)?std::countr_zero(uint64_t(m)):64+std::countr_zero(uint64_t(m>>64));}
U cells(std::initializer_list<int> ps){U m=0;for(int p:ps)m|=bit(p);return m;}
void need(bool ok,const char* message){if(!ok)throw std::runtime_error(message);}
const U BOARD=(U(1)<<125)-1,B=cells({1,57,120}),O5=cells({0,4,33,62,91});
const U BODY=cells({31,93,124}),F=B|bit(124),D0=cells({0,31,62,93,124});
struct Line{U mask;std::array<int,5> points;};
std::vector<Line> lines;
std::array<std::vector<int>,125> incident;
void geometry(){
  for(int dx=-1;dx<=1;dx++)for(int dy=-1;dy<=1;dy++)for(int dz=-1;dz<=1;dz++){
    if((dx?dx:dy?dy:dz)!=1)continue;
    for(int x=0;x<5;x++)for(int y=0;y<5;y++)for(int z=0;z<5;z++){
      if(x+4*dx<0||x+4*dx>=5||y+4*dy<0||y+4*dy>=5||z+4*dz<0||z+4*dz>=5)continue;
      Line l{};for(int t=0;t<5;t++){int p=25*(x+t*dx)+5*(y+t*dy)+z+t*dz;l.points[t]=p;l.mask|=bit(p);}
      for(int p:l.points)incident[p].push_back(lines.size());lines.push_back(l);
    }
  }
  need(lines.size()==109,"Wrong geometric line count");
  for(int i=0;i<109;i++)for(int j=0;j<i;j++)need(count(lines[i].mask&lines[j].mask)<=1,"Lines share two cells");
}
struct Threat{int line=-1,hole=-1;};
Threat threat(U x,U o,const std::vector<int>& domain){
  Threat r;
  for(int i:domain){U l=lines[i].mask;if(l&o)continue;int n=count(l&x);
    need(n<5,"X wins before O's reply");
    if(n==4){need(r.line<0,"Two simultaneous X fours");r={i,first(l&~x)};}
  }
  return r;
}
int free_choice(U x,U o,std::initializer_list<int> choices){
  for(int p:choices)if(!((x|o)&bit(p)))return p;
  throw std::runtime_error("No legal prescribed reply");
}
void family(U x7,U o7,U fixed_x,U fixed_o,int degree){
  need(count(x7)==7&&count(o7)==7&&!(x7&o7),"Invalid ordinary seventh-round position");
  need((x7&fixed_x)==fixed_x&&o7==fixed_o,"Incorrect table family");
  need(count(fixed_x)+degree==8&&degree>=1&&degree<=4,"Incorrect table degree");
  need(count(x7&~fixed_x)==degree-1,"Incorrect variable X count before X8");
}
std::array<uint64_t,10> routed{};
std::array<uint64_t,10> weighted{};
uint64_t weight=0;
void tick(int kind){routed[kind]++;weighted[kind]+=weight;}

void body31(U x7,U o7,int q){
  U fixed=B|bit(31);
  if(q!=83)fixed|=bit(83);
  if(q==109)fixed|=bit(5);
  need(q==83||q==5||q==109,"Invalid body31 block");
  family(x7,o7,fixed,O5|bit(124)|bit(q),8-count(fixed));tick(2);
}
void edge_normal(U x7,U o7,int axis){
  U fixed=F;
  if(axis!=122)fixed|=bit(122);
  if(axis==123)fixed|=bit(121);
  need(axis==122||axis==121||axis==123,"Invalid axis block");
  family(x7,o7,fixed,O5|bit(axis)|bit(31),8-count(fixed));tick(5);
}
void edge_collision(U x7,U o7,int axis,int q){
  U fixed=F|bit(31);
  if(axis!=122)fixed|=bit(122);
  if(axis==123)fixed|=bit(121);
  if(q!=83)fixed|=bit(83);
  if(q==109)fixed|=bit(5);
  need(q==83||q==5||q==109,"Invalid collision block");
  need(count(fixed)<=7,"Collision outside six specified families");
  family(x7,o7,fixed,O5|bit(axis)|bit(q),8-count(fixed));tick(6);
}
void edge_guard(U x7,U o7,int line,int hole){
  U l=lines[line].mask;
  need(!(l&(O5|bit(122)))&&count(l&F)==1&&!(l&bit(31)),"Guard outside48-line domain");
  need(x7==(F|(l&~F&~bit(hole)))&&o7==(O5|bit(122)|bit(hole)),"Wrong guard position");
  need(count(l&x7)==4&&!(l&o7&~bit(hole)),"Guard lacks its forced block");
  // In the virtual normal table O7=31, the only possible X8 win completes
  // this line at hole. Actual O7 already occupies hole. For every actual
  // X8 other than31, the normal table therefore supplies forced O8=hole;
  // exchange the two O moves and play31 at actual O8. The remaining
  // X8=31 position is precisely one of the48 independently checked leaves.
  need(!(x7&bit(31))&&!(o7&bit(31)),"Guard's exceptional cell is occupied");
  for(const auto& other:lines)if(!(other.mask&(O5|bit(122)))&&other.mask!=l)
    need(count(other.mask&x7)<=2,"Another line can win during commutation");
  tick(7);
}
void pair_table(U x7,U o7,int line,int hole){
  U l=lines[line].mask;
  need(!(l&(O5|bit(124)))&&count(l&B)==1,"Pair table outside36-frame domain");
  U fixed=B|(l&~B&~bit(hole));
  family(x7,o7,fixed,O5|bit(124)|bit(hole),2);tick(0);
}
void single_table(U x7,U o7,int line,int hole){
  U l=lines[line].mask;
  need(!(l&(O5|bit(124)))&&!(l&B),"Single table outside295-frame domain");
  family(x7,o7,B|(l&~bit(hole)),O5|bit(124)|bit(hole),1);tick(1);
}

int main(){try{
  geometry();std::vector<int> all,variables;
  for(int i=0;i<109;i++)all.push_back(i);
  for(int p=0;p<125;p++)if(!((B|O5)&bit(p)))variables.push_back(p);
  need(variables.size()==117,"Wrong initial variable universe");
  int initial=0,pairs=0,singles=0,guards=0;
  for(const auto& l:lines){
    if(!(l.mask&O5))need(count(l.mask&B)<=1,"Initial X base is not independent");
    if(!(l.mask&(O5|bit(124)))){if(count(l.mask&B)==1)pairs+=4;else singles+=5;}
    if(!(l.mask&(O5|bit(122)))&&count(l.mask&F)==1&&!(l.mask&bit(31)))guards+=4;
  }
  need(pairs==36&&singles==295&&guards==48,"Incorrect complete tactical domains");
  for(int a:variables)for(int b:variables)if(a<b&&!((bit(a)|bit(b))&BODY))initial++;
  need(initial==6441,"Wrong X5 family size");
  uint64_t states6=0,ordered6=0,states7=0,ordered7=0;
  for(int i=0;i<117;i++)for(int j=i+1;j<117;j++)for(int k=j+1;k<117;k++){
    U extra=bit(variables[i])|bit(variables[j])|bit(variables[k]);
    if(count(extra&BODY)>1)continue;
    weight=(extra&BODY)?1:3;U x6=B|extra;
    // Each allowed occupied set comes from exactly weight initial T/X6
    // histories. O's reply depends only on this occupied set.
    auto f6=threat(x6,O5,all);
    int q6=f6.line>=0?f6.hole:(extra&bit(124))?free_choice(x6,O5,{122,121,123}):124;
    need(!((x6|O5)&bit(q6)),"Illegal O6");U o6=O5|bit(q6);
    need(threat(x6,o6,all).line<0,"O6 leaves a live four");
    bool edge=extra&bit(124),early=!edge&&q6!=124;
    if(edge)need(q6==free_choice(x6,O5,{122,121,123}),"Wrong edge choice");
    if(early)need(f6.line>=0,"Nonstandard reply without a threat");
    states6++;ordered6+=weight;
    for(U available=BOARD&~(x6|o6);available;available&=available-1){
      int p=first(available);U x7=x6|bit(p);auto f7=threat(x7,o6,incident[p]);
      states7++;ordered7+=weight;
      if(early){
        need(f7.line<0,"Another four after the early forced block");
        if(p!=124){pair_table(x7,o6|bit(124),f6.line,q6);continue;}
        need(!(x7&bit(122)),"Early endpoint exception occupies122");U o7=o6|bit(122);
        if(q6==31)edge_normal(x7,o7,122);
        else if(x7&bit(31)){
          need(q6==free_choice(x7,O5|bit(122),{83,5,109}),"Wrong early collision block");
          edge_collision(x7,o7,122,q6);
        }else edge_guard(x7,o7,f6.line,q6);
        continue;
      }
      if(!edge){
        need(q6==124,"Standard branch lacks124");
        if(f7.line>=0){
          U o7=o6|bit(f7.hole);
          if(lines[f7.line].mask&B)pair_table(x7,o7,f7.line,f7.hole);
          else single_table(x7,o7,f7.line,f7.hole);
        }else if(x7&bit(31)){
          int q=free_choice(x7,o6,{83,5,109});body31(x7,o6|bit(q),q);
        }else{
          U o7=o6|bit(31);
          if(x7&bit(93)){family(x7,o7,B|bit(93),O5|cells({31,124}),4);tick(3);}
          else{
            need(!(x7&bit(93))&&((o7|bit(93))&D0)==D0,"Counterthreat is not a win");
            need(count(x7&~B)==4,"Wrong forced normal-table variables");tick(4);
          }
        }
        continue;
      }
      if(p==31){
        int q=free_choice(x7,o6,{83,5,109});
        need(f7.line<0||f7.hole==q,"Collision reply leaves a four");
        edge_collision(x7,o6|bit(q),q6,q);
      }else if(f7.line>=0&&f7.hole!=31){
        need(q6==122,"Pinned edge base unexpectedly makes a four");
        edge_guard(x7,o6|bit(f7.hole),f7.line,f7.hole);
      }else edge_normal(x7,o6|bit(31),q6);
    }
  }
  need(states6==259787&&ordered6==uint64_t(initial)*115,"Incomplete X6 domain");
  need(states7==states6*113&&ordered7==ordered6*113,"Incomplete X7 domain");
  uint64_t total=0;for(auto n:routed)total+=n;need(total==states7,"Unrouted X7 state");
  const char* labels[]={"pair","singleton","body31","normal93","forced93","edge-normal","edge-collision","edge-guard"};
  for(int i=0;i<8;i++)std::cout<<labels[i]<<": "<<routed[i]<<" occupied-set routes; "<<weighted[i]<<" ordered histories\n";
  std::cout<<"Verified routing for "<<initial<<" X5 positions, "<<states6<<" X6 sets and "<<states7<<" X6/X7 continuations ("<<ordered7<<" ordered X5/X6/X7 histories).\n";
  std::cout<<"Routing only: the complete table, guard, and ninth-round checks are required by verify.py.\n";
  return 0;
}catch(const std::exception& e){std::cerr<<"Routing verification failed: "<<e.what()<<'\n';return 1;}}
