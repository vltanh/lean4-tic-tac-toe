// Independent finite ordinary-prefix census. No source data or Python is loaded.
#include <array>
#include <algorithm>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using Bits=unsigned __int128;
static Bits bit(int p){return Bits(1)<<p;}
static int count(Bits x){return __builtin_popcountll(std::uint64_t(x))+__builtin_popcountll(std::uint64_t(x>>64));}
static void need(bool x,const std::string& why){if(!x)throw std::runtime_error(why);}
static Bits mask(std::initializer_list<int> cells){Bits x=0;for(int p:cells)x|=bit(p);return x;}
static std::vector<int> cells(Bits x){std::vector<int> out;for(int p=0;p<125;p++)if(x&bit(p))out.push_back(p);return out;}
static int choose(int n,int k){if(k==0)return 1;if(k==1)return n;if(k==2)return n*(n-1)/2;need(k==3,"degree");return n*(n-1)*(n-2)/6;}
static std::vector<Bits> lines;
static bool won(Bits x){for(auto line:lines)if((line&x)==line)return true;return false;}
static std::set<int> holes(Bits x,Bits o){std::set<int> out;for(auto line:lines)if(!(line&o)&&count(line&x)==4){auto p=cells(line&~x);need(p.size()==1,"hole");out.insert(p[0]);}return out;}
static int classify(Bits x,Bits o){
    std::vector<Bits> tails;auto hs=holes(x,o);need(hs.size()<=1,"double four");
    if(won(x))return 1;if(!hs.empty())return 2;
    for(auto line:lines)if(!(line&o)&&count(line&x)==3)tails.push_back(line&~x);
    for(std::size_t i=0;i<tails.size();i++)for(std::size_t j=0;j<i;j++)if(tails[i]!=tails[j]&&(tails[i]&tails[j]))return 3;
    return 0;
}
struct Frame{
    Bits base,before;int size,degree,total;std::vector<int> vars;std::array<int,125> rank;
    Frame(Bits b,Bits o,int n):base(b),before(o),size(n){
        need(!(b&o),"frame overlap");degree=size-count(b);need(degree>=1&&degree<=3,"frame degree");
        rank.fill(-1);for(int p=0;p<125;p++)if(!((b|o)&bit(p))){rank[p]=int(vars.size());vars.push_back(p);}
        total=choose(int(vars.size()),degree);
    }
    int index(Bits x)const{
        need(count(x)==size&&(base&x)==base&&!(x&before),"actual source membership");
        auto extra=cells(x&~base);need(int(extra.size())==degree,"extra count");int index=0;
        for(int j=0;j<degree;j++){need(rank[extra[j]]>=0,"rank");index+=choose(rank[extra[j]],j+1);}
        need(index>=0&&index<total,"colex range");return index;
    }
    void each(const std::function<void(Bits,int)>& visit)const{
        if(degree==1)for(int i=0;i<int(vars.size());i++)visit(base|bit(vars[i]),i);
        if(degree==2)for(int j=1;j<int(vars.size());j++)for(int i=0;i<j;i++)visit(base|bit(vars[i])|bit(vars[j]),i+choose(j,2));
        if(degree==3)for(int k=2;k<int(vars.size());k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++)visit(base|bit(vars[i])|bit(vars[j])|bit(vars[k]),i+choose(j,2)+choose(k,3));
    }
};
static Bits B=mask({0,1,30}),O3=mask({4,31,62});
static std::pair<int,std::string> fifth(Bits x,Bits o){
    auto hs=holes(x,o);need(hs.size()<=1,"fifth double four");
    if(!hs.empty()){
        int h=*hs.begin();need(o==(O3|bit(33))&&(h==60||h==90||h==120),"forced fifth");
        need(x==(B|(mask({60,90,120})&~bit(h))),"exact fifth carrier");
        return {h,h==120?"counter91":"forced"+std::to_string(h)};
    }
    if(x&bit(33))return x&bit(120)?std::pair<int,std::string>{24,"both33_120"}:std::pair<int,std::string>{120,"early33"};
    if(x&bit(91))return x&bit(120)?std::pair<int,std::string>{24,"both91_120"}:std::pair<int,std::string>{120,"early91"};
    return {91,"counter120"};
}
static std::string sixth_frame(const std::string& route,Bits x){
    if(route=="counter120")return x&bit(120)?"main120":"";
    if(route=="counter91")return x&bit(91)?"early91":"";
    return route;
}
static std::pair<int,std::string> sixth(const std::string& name,Bits x){
    if(name=="main120")return x&bit(60)?std::pair<int,std::string>{90,"force90"}:std::pair<int,std::string>{60,"main60"};
    if(name=="early33"||name=="early91"){
        if(x&bit(93))return x&bit(24)?std::pair<int,std::string>{100,name+"_owned93_24"}:std::pair<int,std::string>{24,name+"_owned93"};
        return {93,name=="early91"?"early91_union":"early33_93"};
    }
    if(name=="forced60"||name=="forced90"){
        if(x&bit(91))return {124,name=="forced60"?"force60_owned91":"force90_owned91"};
        return {91,name=="forced60"?"main60":"force90"};
    }
    need(name=="both33_120"||name=="both91_120","unknown H6 route");
    return x&bit(60)?std::pair<int,std::string>{90,name+"_force90"}:std::pair<int,std::string>{60,name+"_preempt60"};
}
static void ints(const std::vector<int>& value){std::cout<<'[';bool first=true;for(auto p:value){if(!first)std::cout<<',';first=false;std::cout<<p;}std::cout<<']';}
template<class K,class V> static void numeric_map(const std::map<K,V>& value){std::cout<<'{';bool first=true;for(const auto& [k,v]:value){if(!first)std::cout<<',';first=false;std::cout<<'"'<<k<<"\":"<<v;}std::cout<<'}';}
int main()try{
    std::set<Bits> unique;
    for(int a=-1;a<=1;a++)for(int b=-1;b<=1;b++)for(int c=-1;c<=1;c++){
        std::array<int,3> step{a,b,c};int first=0;for(int v:step)if(v){first=v;break;}if(first!=1)continue;
        for(int x=0;x<5;x++)for(int y=0;y<5;y++)for(int z=0;z<5;z++){
            std::array<int,3> start{x,y,z};bool ok=true;for(int j=0;j<3;j++)if(start[j]+4*step[j]<0||start[j]+4*step[j]>=5)ok=false;
            if(!ok)continue;Bits line=0;for(int k=0;k<5;k++)line|=bit(25*(x+k*a)+5*(y+k*b)+z+k*c);unique.insert(line);
        }
    }
    need(unique.size()==109,"109 lines");lines.assign(unique.begin(),unique.end());
    std::map<std::string,Frame> h6{
        {"main120",Frame(B|bit(120),mask({4,31,33,62,91}),6)},
        {"early33",Frame(B|bit(33),mask({4,31,62,91,120}),6)},
        {"early91",Frame(B|bit(91),mask({4,31,33,62,120}),6)},
        {"both33_120",Frame(B|mask({33,120}),mask({4,24,31,62,91}),6)},
        {"both91_120",Frame(B|mask({91,120}),mask({4,24,31,33,62}),6)},
        {"forced60",Frame(B|mask({90,120}),mask({4,31,33,60,62}),6)},
        {"forced90",Frame(B|mask({60,120}),mask({4,31,33,62,90}),6)}};
    std::map<std::string,Frame> h7{
        {"main60",Frame(mask({0,1,30,120}),mask({4,31,33,60,62,91}),7)},
        {"force90",Frame(mask({0,1,30,60,120}),mask({4,31,33,62,90,91}),7)},
        {"force60_owned91",Frame(mask({0,1,30,90,91,120}),mask({4,31,33,60,62,124}),7)},
        {"force90_owned91",Frame(mask({0,1,30,60,91,120}),mask({4,31,33,62,90,124}),7)},
        {"early33_93",Frame(mask({0,1,30,33}),mask({4,31,62,91,93,120}),7)},
        {"early33_owned93",Frame(mask({0,1,30,33,93}),mask({4,24,31,62,91,120}),7)},
        {"early33_owned93_24",Frame(mask({0,1,24,30,33,93}),mask({4,31,62,91,100,120}),7)},
        {"early91_union",Frame(mask({0,1,30,91}),mask({4,31,33,62,93,120}),7)},
        {"early91_owned93",Frame(mask({0,1,30,91,93}),mask({4,24,31,33,62,120}),7)},
        {"early91_owned93_24",Frame(mask({0,1,24,30,91,93}),mask({4,31,33,62,100,120}),7)},
        {"both33_120_preempt60",Frame(mask({0,1,30,33,120}),mask({4,24,31,60,62,91}),7)},
        {"both33_120_force90",Frame(mask({0,1,30,33,60,120}),mask({4,24,31,62,90,91}),7)},
        {"both91_120_preempt60",Frame(mask({0,1,30,91,120}),mask({4,24,31,33,60,62}),7)},
        {"both91_120_force90",Frame(mask({0,1,30,60,91,120}),mask({4,24,31,33,62,90}),7)}};
    std::map<std::string,std::uint64_t> prefix,routes,h6_count,h7_h6;
    std::map<std::string,std::set<Bits>> seen6;
    std::map<std::pair<Bits,Bits>,std::string> fifths;
    for(int p4=0;p4<125;p4++)if(!((B|O3)&bit(p4))){
        int q4=p4==33?91:33;Bits x4=B|bit(p4),o4=O3|bit(q4);
        need(!(x4&o4)&&!won(x4)&&!won(o4)&&holes(x4,o4).empty(),"fourth safety");prefix["X4_entries"]++;
        for(int p5=0;p5<125;p5++)if(!((x4|o4)&bit(p5))){
            Bits x5=x4|bit(p5);auto[q5,route]=fifth(x5,o4);Bits o5=o4|bit(q5);
            need(!((x5|o4)&bit(q5))&&!won(x5)&&!won(o5)&&holes(x5,o5).empty(),"fifth safety");
            prefix["X4_X5_histories"]++;routes[route]++;
            auto key=std::pair<Bits,Bits>{x5,o5};if(fifths.count(key))need(fifths.at(key)==route,"same fifth board route");fifths[key]=route;
            for(int p6=0;p6<125;p6++)if(!((x5|o5)&bit(p6))){
                Bits x6=x5|bit(p6);need(!won(x6),"actual X6 win");prefix["X4_X5_X6_histories"]++;
                auto name=sixth_frame(route,x6);
                if(name.empty()){
                    int q=route=="counter120"?120:91;
                    need(!((x6|o5)&bit(q))&&won(o5|bit(q)),"actual O6 win");prefix["actual_O6_win_histories"]++;
                }else{
                    need(h6.count(name),"H6 frame name");const auto& f=h6.at(name);
                    need((x6&f.base)==f.base&&o5==f.before,"H6 exact membership");
                    prefix[name+"_H6_bindings"]++;seen6[name].insert(x6);
                    auto[q,source]=sixth(name,x6);Bits o6=o5|bit(q);
                    need(!((x6|o5)&bit(q))&&!won(o6)&&holes(x6,o6).empty(),"O6 preemption safety");
                    const auto& dst=h7.at(source);need((x6&dst.base)==dst.base&&o6==dst.before,"H7 exact frame");
                }
            }
        }
    }
    std::map<std::string,std::uint64_t> expected{{"X4_entries",119},{"X4_X5_histories",13923},{"X4_X5_X6_histories",1601145},
      {"actual_O6_win_histories",1520760},{"main120_H6_bindings",39558},{"early33_H6_bindings",13340},{"early91_H6_bindings",26682},
      {"both33_120_H6_bindings",115},{"both91_120_H6_bindings",230},{"forced60_H6_bindings",230},{"forced90_H6_bindings",230}};
    need(prefix==expected&&fifths.size()==7020,"exact prefix census");
    std::map<std::string,std::vector<std::uint32_t>> arrivals;
    for(const auto& [name,f]:h7)arrivals[name].resize(f.total);
    std::uint64_t six_total=0,seventh_ordered=0;
    for(const auto& [name,f]:h6){
        std::set<Bits> required;
        f.each([&](Bits x,int){if(won(x)){need(name=="main120"&&x==mask({0,1,30,60,90,120}),"sole excluded X6");return;}required.insert(x);});
        need(required==seen6[name],"exact reachable H6 domain");h6_count[name]=required.size();six_total+=required.size();
        for(Bits x:required){
            auto[q,source]=sixth(name,x);const auto& next=h7.at(source);Bits o=f.before|bit(q);
            need(next.before==o&&holes(x,o).empty(),"post-O6 source");h7_h6[source]++;
            for(int p=0;p<125;p++)if(!((x|o)&bit(p))){
                int i=next.index(x|bit(p));arrivals[source][i]++;seventh_ordered++;
            }
        }
    }
    need(six_total==20469&&seventh_ordered==2312997,"H6/H7 ordered interface totals");
    struct Summary{std::array<std::uint64_t,4> kinds{};std::map<std::uint32_t,std::uint64_t> mult;std::uint64_t sum=0,fnv=14695981039346656037ULL;};
    std::map<std::string,Summary> summaries;
    std::uint64_t total=0,fours=0;
    for(const auto& [name,f]:h7){
        auto& out=summaries[name];const auto& got=arrivals.at(name);
        f.each([&](Bits x,int i){need(f.index(x)==i&&got[i]>0,"all source roots exactly reached");int kind=classify(x,f.before);need(kind!=1&&kind!=3,"H7 tactical exclusion");out.kinds[kind]++;});
        for(auto n:got){out.mult[n]++;out.sum+=n;for(int b=0;b<4;b++){out.fnv^=(n>>(8*b))&255;out.fnv*=1099511628211ULL;}}
        need(out.sum==113*h7_h6[name],"ordered H7 count");total+=f.total;fours+=out.kinds[2];
    }
    need(total==773598&&fours==154,"complete source census");
    std::cout<<"{\"prefix_counts\":";numeric_map(prefix);
    std::cout<<",\"fifth_route_histories\":";numeric_map(routes);
    std::cout<<",\"distinct_post_O5_boards\":"<<fifths.size()<<",\"H6_required\":";numeric_map(h6_count);
    std::cout<<",\"H6_interfaces\":"<<six_total<<",\"ordered_H7_arrivals\":"<<seventh_ordered<<",\"H7_source_roots\":"<<total<<",\"H7_frames\":{";
    bool first=true;for(const auto& [name,f]:h7){if(!first)std::cout<<',';first=false;const auto& z=summaries.at(name);
        std::cout<<'"'<<name<<"\":{\"base_x\":";ints(cells(f.base));std::cout<<",\"before_o\":";ints(cells(f.before));
        std::cout<<",\"degree\":"<<f.degree<<",\"raw\":"<<f.total<<",\"quiet\":"<<z.kinds[0]<<",\"current_fours\":"<<z.kinds[2]
            <<",\"X_wins\":"<<z.kinds[1]<<",\"forks\":"<<z.kinds[3]<<",\"double_fours\":0,\"H6_interfaces\":"<<h7_h6[name]
            <<",\"ordered_H7_arrivals\":"<<z.sum<<",\"arrival_multiplicities\":";numeric_map(z.mult);
        std::cout<<",\"arrival_fnv64\":\""<<z.fnv<<"\"}";
    }
    std::cout<<"}}\n";return 0;
}catch(const std::exception& e){std::cerr<<e.what()<<'\n';return 1;}
