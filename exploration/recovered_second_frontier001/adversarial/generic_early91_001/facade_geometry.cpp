// Independent exhaustive selector and ordinary-prefix geometry. No source data.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using U=__uint128_t;
using namespace std;
U bit(int p){assert(0<=p&&p<125);return U(1)<<p;}
int count(U a){return popcount(uint64_t(a))+popcount(uint64_t(a>>64));}
int first(U a){assert(a);return uint64_t(a)?countr_zero(uint64_t(a)):64+countr_zero(uint64_t(a>>64));}
U mask(initializer_list<int> a){U r=0;for(int p:a)r|=bit(p);return r;}
const U BOARD=(U(1)<<125)-1,B=mask({1,91,93}),O5=mask({0,31,33,62,124}),H=mask({90,92,94});
uint64_t choose[126][5];
vector<U> lines;
int xy(int p){return 25*(p/5%5)+5*(p/25)+p%5;}
U image(U a){U r=0;while(a){int p=first(a);a^=bit(p);r|=bit(xy(p));}return r;}
void initialize(){
  for(int n=0;n<=125;n++){choose[n][0]=1;for(int k=1;k<=4;k++)choose[n][k]=n?choose[n-1][k]+choose[n-1][k-1]:0;}
  set<U> ls;
  for(int a=0;a<125;a++)for(int dx=-1;dx<=1;dx++)for(int dy=-1;dy<=1;dy++)for(int dz=-1;dz<=1;dz++){
    if(!dx&&!dy&&!dz)continue;int x=a/25,y=a/5%5,z=a%5;
    if(x+4*dx<0||x+4*dx>=5||y+4*dy<0||y+4*dy>=5||z+4*dz<0||z+4*dz>=5)continue;
    U e=0;for(int k=0;k<5;k++)e|=bit(25*(x+k*dx)+5*(y+k*dy)+z+k*dz);ls.insert(e);
  }
  assert(ls.size()==109);lines.assign(ls.begin(),ls.end());
  for(U e:lines){assert(ls.count(image(e)));for(U f:lines)assert(e==f||count(e&f)<=1);}
  assert(image(B)==B&&image(O5)==O5&&image(H)==H);
}
vector<U> live(U o){vector<U> r;for(U e:lines)if(!(e&o))r.push_back(e);return r;}
struct Tactic{int kind,hole;};
Tactic classify(U x,const vector<U>& ls){
  U holes=0,seen=0;bool fork=false;
  for(U e:ls){int n=count(e&x);if(n==5)return {1,-1};if(n==4)holes|=e&~x;
    if(n==3){U tail=e&~x;fork|=bool(tail&seen);seen|=tail;}}
  assert(count(holes)<=1);if(holes)return {2,first(holes)};return {fork?3:0,-1};
}
int selector(U x){for(int q:{24,104,20})if(!(x&bit(q)))return q;return -1;}
struct Frame{
  U base,before;int degree;vector<int> vars;array<int,125> rank{};uint64_t total;
  Frame(U b,U o,int k):base(b),before(o),degree(k){assert(!(b&o));rank.fill(-1);
    for(int p=0;p<125;p++)if(!((b|o)&bit(p))){rank[p]=vars.size();vars.push_back(p);}total=choose[vars.size()][k];}
  uint64_t index(U x)const{assert((x&base)==base&&!(x&before)&&count(x)==count(base)+degree);
    U extra=x&~base;uint64_t i=0;int k=1;while(extra){int p=first(extra);extra^=bit(p);assert(rank[p]>=0);i+=choose[rank[p]][k++];}
    assert(k==degree+1&&i<total);return i;}
  template<class F>void each(F f)const{
    uint64_t seen=0;auto visit=[&](U x){assert(index(x)==seen);f(seen++,x);};
    int n=vars.size();
    if(degree==1){for(int a=0;a<n;a++)visit(base|bit(vars[a]));}
    else if(degree==2){for(int b=1;b<n;b++)for(int a=0;a<b;a++)visit(base|bit(vars[a])|bit(vars[b]));}
    else if(degree==3){for(int c=2;c<n;c++)for(int b=1;b<c;b++)for(int a=0;a<b;a++)visit(base|bit(vars[a])|bit(vars[b])|bit(vars[c]));}
    else{assert(degree==4);for(int d=3;d<n;d++)for(int c=2;c<d;c++)for(int b=1;b<c;b++)for(int a=0;a<b;a++)visit(base|bit(vars[a])|bit(vars[b])|bit(vars[c])|bit(vars[d]));}
    assert(seen==total);
  }
};
void write(const filesystem::path& p,const vector<uint8_t>& data){ofstream s(p,ios::binary);assert(s);s.write((const char*)data.data(),data.size());assert(s.good());}
void array_json(const array<uint64_t,5>& a){cout<<'[';for(int i=0;i<5;i++){if(i)cout<<',';cout<<a[i];}cout<<']';}
int main(int argc,char**argv){
  assert(argc==2||argc==3);initialize();filesystem::path out=argv[1];filesystem::create_directories(out);
  bool prefix=argc==3;assert(!prefix||string(argv[2])=="prefix");
  if(prefix){
    Frame f(B,O5,3);auto ls=live(O5);vector<uint8_t> choices(2*f.total);array<uint64_t,5> initial{};
    array<uint64_t,3> selected{};uint64_t calls=0,forced=0,literal=0,swaps=0;
    f.each([&](uint64_t i,U x){Tactic t=classify(x,ls);initial[t.kind]++;
      if(t.kind==1){choices[2*i]=255;choices[2*i+1]=255;return;}
      int q=t.kind==2?t.hole:selector(x),kind=t.kind==2?1:0;
      if(q<0){assert(x==(B|mask({20,24,104})));q=4;kind=2;}
      choices[2*i]=q;choices[2*i+1]=kind;assert(!((x|O5)&bit(q)));
      U o=O5|bit(q),free=BOARD&~(x|o);assert(count(free)==113);auto after=live(o);
      while(free){int xp=first(free);free^=bit(xp);U xx=x|bit(xp);Tactic now=classify(xx,after);assert(now.kind!=1);calls++;
        if(kind==2){assert((xx&(B|mask({20,24,104})))==(B|mask({20,24,104})));assert(now.kind==0);literal++;continue;}
        int qs=selector(xx);assert(qs>=0);selected[qs==24?0:qs==104?1:2]++;
        if(kind==1){assert(now.kind==0);forced++;assert(qs!=q);Tactic v=classify(xx,live(O5|bit(qs)));assert(v.kind==2&&v.hole==q);swaps++;}
        else assert(qs==q);
      }
    });
    assert(initial[0]==259747&&initial[1]==1&&initial[2]==382&&initial[3]==0);
    assert(calls==260129ULL*113&&forced==43166&&literal==113&&swaps==forced);
    write(out/"initial_choices.bin",choices);
    cout<<"{\"format\":\"SHARED-EARLY91-PREFIX-NATIVE-V1\",\"lines\":109,\"raw_X6\":"<<f.total<<",\"initial_flags\":";array_json(initial);
    cout<<",\"nonwinning_X6\":260129,\"ordered_X7_bindings\":"<<calls<<",\"forced_X7_swaps\":"<<swaps<<",\"literal_X7_bindings\":"<<literal<<",\"selector_arrivals\":["<<selected[0]<<','<<selected[1]<<','<<selected[2]<<"],\"ordinary_prefix_geometry_only\":true}"<<endl;return 0;
  }
  array<Frame,3> sf={Frame(B,O5|bit(24),4),Frame(B|bit(24),O5|bit(104),3),Frame(B|mask({24,104}),O5|bit(20),2)};
  array<Frame,3> force={Frame(B|mask({92,94}),O5|mask({24,90}),3),Frame(B|mask({90,94}),O5|mask({24,92}),3),Frame(B|mask({90,92}),O5|mask({24,94}),3)};
  array<array<vector<uint8_t>,3>,2> multiplicity;
  for(auto& a:multiplicity)for(int h=0;h<3;h++)a[h].resize(force[h].total);
  array<array<uint64_t,5>,3> flags_count{};array<uint64_t,3> pending{},callbacks{};
  for(int group=0;group<3;group++){
    Frame& f=sf[group];int q=group==0?24:group==1?104:20;auto ls=live(f.before);vector<uint8_t> flags(f.total);
    f.each([&](uint64_t i,U x){assert(selector(x)==q);Tactic t=classify(x,ls);int kind=t.kind;
      bool delegate=group<2&&kind==2&&count(x&H)==2;
      if(delegate){assert((H&~x)==bit(t.hole));kind=4;}
      flags[i]=kind;flags_count[group][kind]++;
      if(!delegate)return;
      pending[group]++;U canonical=group==1?image(x):x;int h=t.hole,hi=h==90?0:h==92?1:2;
      Frame& ff=force[hi];assert(ff.before==(group==1?image(f.before|bit(h)):f.before|bit(h)));
      U free=BOARD&~(x|f.before|bit(h));assert(count(free)==111);
      while(free){int xp=first(free);free^=bit(xp);U xx=canonical|bit(group==1?xy(xp):xp);auto fi=ff.index(xx);
        assert(classify(xx,live(ff.before)).kind!=1);auto& n=multiplicity[group][hi][fi];assert(n<3);n++;callbacks[group]++;}
    });
    write(out/("selector"+to_string(q)+".flags"),flags);
  }
  assert(flags_count[0]==(array<uint64_t,5>{7136248,123,4770,120,18984}));
  assert(flags_count[2]==(array<uint64_t,5>{6435,0,6,0,0}));
  assert(pending[0]==18984&&pending[1]==336&&pending[2]==0);
  for(int flip=0;flip<2;flip++)for(int hi=0;hi<3;hi++){
    int h=90+2*hi;uint64_t sum=0,nonzero=0;force[hi].each([&](uint64_t i,U x){int n=multiplicity[flip][hi][i];
      assert(n==(flip?((x&bit(104))?2:0):3));sum+=n;nonzero+=bool(n);});
    assert(sum==(flip?12432:702408));assert(nonzero==(flip?6216:234136));
    write(out/("pending"+to_string(flip)+"_"+to_string(h)+".counts"),multiplicity[flip][hi]);
  }
  cout<<"{\"format\":\"SHARED-EARLY91-FACADE-NATIVE-V1\",\"lines\":109,\"selector_groups\":[";
  for(int k=0;k<3;k++){if(k)cout<<',';cout<<"{\"q6\":"<<(k==0?24:k==1?104:20)<<",\"raw\":"<<sf[k].total<<",\"flags\":";array_json(flags_count[k]);cout<<",\"pending_H7\":"<<pending[k]<<",\"pending_X8_bindings\":"<<callbacks[k]<<'}';}
  cout<<"],\"all_pending_multiplicities_checked\":true,\"geometry_only\":true}"<<endl;
}
