// Independent exhaustive critical-line census; no source/data imports.
#include <algorithm>
#include <array>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using Bits=__uint128_t;
Bits bit(int p){return Bits(1)<<p;}
int count(Bits b){return __builtin_popcountll(std::uint64_t(b))+__builtin_popcountll(std::uint64_t(b>>64));}
void need(bool b,const char* text){if(!b)throw std::runtime_error(text);}
Bits marks(std::initializer_list<int> x){Bits b=0;for(int p:x)b|=bit(p);return b;}
std::vector<int> cells(Bits x){std::vector<int> v;for(int p=0;p<125;p++)if(x&bit(p))v.push_back(p);return v;}
std::vector<Bits> lines;
const Bits board=bit(125)-1,base=marks({1,93}),before=marks({0,31,33,62,124});
const Bits o6=before|bit(91),ends=marks({4,120}),both=base|ends;
bool won(Bits x){for(Bits e:lines)if((e&x)==e)return true;return false;}
Bits holes(Bits x,Bits o){Bits out=0;for(Bits e:lines)if(!(e&o)&&count(e&x)==4)out|=e&~x;return out;}
std::uint64_t choose(int n,int k){if(k<0||k>n)return 0;std::uint64_t v=1;for(int i=1;i<=k;i++)v=v*(n-i+1)/i;return v;}
void fill(Bits core,Bits allowed,int total,const std::function<void(Bits)>& fn){
    int missing=total-count(core);if(missing<0)return;
    auto v=cells(allowed&~core);
    std::function<void(int,int,Bits)> go=[&](int at,int n,Bits x){
        if(!n){fn(x);return;}for(int i=at;i+n<=int(v.size());i++)go(i+1,n-1,x|bit(v[i]));
    };go(0,missing,core);
}
std::set<Bits> wins(Bits b,Bits o,int n){
    std::set<Bits> out;
    for(Bits e:lines)if(!(e&o))fill(b|e,board&~o,n,[&](Bits x){out.insert(x);});
    return out;
}
std::map<Bits,int> fours(Bits b,Bits o,int n,Bits avoid=0){
    std::map<Bits,int> out;
    for(Bits e:lines)if(!(e&o))for(int h:cells(e&~b)){
        Bits core=b|(e&~bit(h));if(core&(o|avoid))continue;
        fill(core,board&~(o|avoid|bit(h)),n,[&](Bits x){
            if(won(x))return;
            auto [it,inserted]=out.emplace(x,h);need(inserted||it->second==h,"multiple finishing holes");
        });
    }
    for(auto [x,h]:out)need(holes(x,o)==bit(h),"four enumeration exactness");
    return out;
}
std::set<Bits> doubles(Bits b,Bits o,int n){
    std::set<Bits> out;
    for(std::size_t i=0;i<lines.size();i++)if(!(lines[i]&o))
    for(std::size_t j=0;j<i;j++)if(!(lines[j]&o))
    for(int h:cells(lines[i]&~b))for(int k:cells(lines[j]&~b))if(h!=k){
        Bits core=b|(lines[i]&~bit(h))|(lines[j]&~bit(k));
        if(core&(o|bit(h)|bit(k)))continue;
        fill(core,board&~(o|bit(h)|bit(k)),n,[&](Bits x){if(!won(x)&&count(holes(x,o))>1)out.insert(x);});
    }
    return out;
}
void array_json(Bits x){std::cout<<'[';bool comma=false;for(int p:cells(x)){if(comma)std::cout<<',';comma=true;std::cout<<p;}std::cout<<']';}
std::string quiet_kind(Bits x){int n=count(x&ends);return n==2?"double_quiet":n==0?"neither_quiet":(x&bit(4)?"one4_quiet":"one120_quiet");}

int main(){try{
    std::set<Bits> unique;
    for(int x=0;x<5;x++)for(int y=0;y<5;y++)for(int z=0;z<5;z++)
    for(int a=-1;a<=1;a++)for(int b=-1;b<=1;b++)for(int c=-1;c<=1;c++){
        if(!a&&!b&&!c)continue;
        if(x+4*a<0||x+4*a>4||y+4*b<0||y+4*b>4||z+4*c<0||z+4*c>4)continue;
        Bits e=0;for(int t=0;t<5;t++)e|=bit(25*(x+t*a)+5*(y+t*b)+z+t*c);unique.insert(e);
    }
    lines.assign(unique.begin(),unique.end());need(lines.size()==109,"109 lines");
    for(std::size_t i=0;i<lines.size();i++)for(std::size_t j=0;j<i;j++)need(count(lines[i]&lines[j])<=1,"linear incidence");
    auto win6=wins(base,o6,6),win7=wins(base,o6,7);
    auto four6=fours(base,before,6,bit(91)),four7=fours(base,o6,7),double_four=fours(both,o6,7);
    need(win6.size()==6&&win7.size()==740,"winning exclusions");
    need(four6.size()==3140&&double_four.size()==56,"small critical counts");
    need(doubles(base,o6,7).empty(),"no ordinary H7 double four");
    auto bad_left=doubles(base|bit(4),o6|bit(120),8);
    need(bad_left.size()==18,"left source exclusions");
    std::set<Bits> guard72;
    for(Bits x:bad_left)for(int p:cells(x&~base))guard72.insert(x&~bit(p));
    need(guard72.size()==72,"all ordinary/virtual left predecessors");
    std::uint64_t guard_forced=0;
    for(Bits x:guard72){need(!won(x)&&!(x&o6)&&count(x)==7,"actual72 domain");guard_forced+=bool(holes(x,o6));}
    need(guard_forced==54,"54 forced guards");
    for(Bits e:lines)if(!(e&o6))need(count(e&both)<=1,"double frame incidence bound");
    need(wins(both,o6,7).empty()&&doubles(both,o6,7).empty(),"double source admissibility");
    // At most one fixed mark per live line and only three variable marks:
    // no quiet source member has two future finishing holes.
    auto bad_double=doubles(both,o6,8);need(bad_double.empty(),"double frame no quiet forks");

    std::map<std::string,std::uint64_t> routes{{"double_quiet",choose(115,3)},
        {"one4_quiet",choose(115,4)},{"one120_quiet",choose(115,4)},{"neither_quiet",choose(115,5)}};
    std::map<std::string,std::pair<Bits,int>> examples;
    std::uint64_t winning_predecessors=0,previous_wins=0;
    for(Bits x:win7){routes[quiet_kind(x)]--;for(int p:cells(x&~base)){
        Bits prior=x&~bit(p);
        if(won(prior)){previous_wins++;continue;}
        need(holes(prior,before)==bit(p),"winning arrival was earlier forced reply");winning_predecessors++;
    }}
    std::uint64_t forced_virtual=0,occupied_orders=0,occupied_regular=0,mate_holes=0;
    std::set<std::pair<Bits,int>> mates;
    for(auto [x,h]:four7){
        routes[quiet_kind(x)]--;int owned=count(x&ends);std::string kind;
        if(guard72.count(x))kind="guard72_four";
        else if(owned==2)kind="double_four";
        else if(owned==1){
            int r=(x&bit(4))?4:120,mate=124-r;
            if(h==mate){kind=r==4?"one4_mate_hole":"one120_mate_hole";mate_holes++;}
            else{
                need(h!=4&&h!=120,"outside occupied hole");kind=r==4?"one4_forced":"one120_forced";
                for(int p:cells(board&~(x|o6|bit(h)))){
                    Bits xx=x|bit(p);need(!won(xx),"occupied actual arrival nonwinning");
                    if(p==mate){mates.insert({xx,h});occupied_orders++;continue;}
                    Bits virtual_o=o6|bit(mate);
                    need(!(xx&virtual_o)&&holes(xx,virtual_o)==bit(h),"occupied h/mate source swap");
                    if(r==4)need(!bad_left.count(xx),"occupied left source safe");
                    occupied_regular++;forced_virtual++;
                }
            }
        }else if(h==4||h==120)kind=h==4?"neither_hole4":"neither_hole120";
        else{
            kind="dual_after_block";
            for(int r:{4,120}){
                Bits xx=x|bit(r),virtual_o=o6|bit(124-r);
                need(!(xx&virtual_o)&&!won(xx)&&holes(xx,virtual_o)==bit(h),"dual source forced hole");
                if(r==4)need(!bad_left.count(xx),"dual left source safe");
                forced_virtual++;
            }
        }
        routes[kind]++;examples.try_emplace(kind,x,h);
    }
    for(Bits x:guard72)if(!holes(x,o6)){routes[quiet_kind(x)]--;routes["guard72_quiet"]++;examples.try_emplace("guard72_quiet",x,-1);}
    need(occupied_orders==9384&&mates.size()==6468&&mate_holes==8,"occupied exact bindings");
    std::uint64_t reduced=0,newguards=0;std::vector<std::pair<Bits,int>> guards270;
    for(auto [x,h]:mates){
        need(!won(x)&&!holes(x,o6|bit(h)),"actual mate guard quiet");
        bool found=false;for(int p:cells(x&~both))if(holes(x&~bit(p),o6)==bit(h)){
            auto it=double_four.find(x&~bit(p));need(it!=double_four.end()&&it->second==h,"exact double source predecessor");
            found=true;break;
        }
        if(found)reduced++;
        else{
            int carriers=0;for(Bits e:lines)if(!(e&(o6|both))&&(e&bit(h))&&x==(both|(e&~bit(h))))carriers++;
            need(carriers==1,"remaining nonstar carrier");newguards++;guards270.push_back({x,h});
        }
    }
    need(reduced==6198&&newguards==270,"exact mate guard reduction");
    std::uint64_t first=0,first91=0,first_regular=0,hole91=0;std::map<std::string,std::uint64_t> selector;
    std::vector<std::pair<Bits,int>> first_tasks;
    for(auto [x,h]:four6){
        if(h==91){hole91++;continue;}first_tasks.push_back({x,h});
        for(int p:cells(board&~(x|before|bit(h)))){
            Bits xx=x|bit(p);need(!won(xx),"first block actual next X nonwinning");
            if(p==91){
                need(!holes(xx,before|bit(h)),"first91 actual board quiet");
                int q=!(xx&bit(24))?24:!(xx&bit(104))?104:20;
                need(!(xx&bit(q)),"first91 selected reply free");
                if(q!=h)need(holes(xx,before|bit(q))==bit(h),"first91 selected source swap");
                selector[std::to_string(q)+(q==h?":same":":swap")]++;first91++;
            }else{need(holes(xx,o6)==bit(h),"first block h/91 exchange");first_regular++;}
            first++;
        }
    }
    need(first_tasks.size()==3022&&first91==3022&&hole91==118,"initial finite guards");
    need(first==3022*113&&first_regular==3022*112,"first actual bindings");
    std::uint64_t sum=win7.size();for(auto [k,v]:routes)sum+=v;need(sum==choose(117,5),"complete H7 route partition");
    // Quiet source inclusions are universal: an X8 win would already be an
    // X7 four. The only nonwinning left exclusions have every predecessor in
    // guard72. Both endpoint and finite branches were enumerated above.
    std::cout<<"{\"format\":\"GENERIC-NORMAL-INDEPENDENT-GEOMETRY-V1\",\"line_count\":109"
      <<",\"input_X6_raw\":"<<choose(117,4)<<",\"excluded_X6_wins\":"<<win6.size()
      <<",\"input_X6_nonwinning\":"<<choose(117,4)-win6.size()<<",\"initial_fours\":"<<four6.size()
      <<",\"initial_hole91\":"<<hole91<<",\"independent_H7_raw\":"<<choose(117,5)
      <<",\"excluded_X7_wins\":"<<win7.size()<<",\"H7_fours\":"<<four7.size()
      <<",\"winning_arrivals_previously_forced\":"<<winning_predecessors<<",\"winning_predecessors_already_excluded\":"<<previous_wins
      <<",\"guard72\":72,\"double_source_H7\":246905,\"double_source_fours\":56,\"left_double_exclusions\":18"
      <<",\"occupied_mate_orderings\":"<<occupied_orders<<",\"occupied_mate_targets\":"<<mates.size()
      <<",\"occupied_regular_source_bindings\":"<<occupied_regular<<",\"forced_virtual_source_bindings\":"<<forced_virtual
      <<",\"double_source_step_targets\":"<<reduced<<",\"new_H8_guards\":"<<newguards
      <<",\"first_block_bindings\":"<<first<<",\"first91_bindings\":"<<first91<<",\"first_regular_bindings\":"<<first_regular
      <<",\"routes\":{";
    bool comma=false;for(auto [k,v]:routes){if(comma)std::cout<<',';comma=true;std::cout<<'"'<<k<<"\":"<<v;}std::cout<<"},\"first91_selector\":{";
    comma=false;for(auto [k,v]:selector){if(comma)std::cout<<',';comma=true;std::cout<<'"'<<k<<"\":"<<v;}std::cout<<"},\"examples\":{";
    comma=false;for(auto [k,v]:examples){if(comma)std::cout<<',';comma=true;std::cout<<'"'<<k<<"\":{\"x\":";array_json(v.first);std::cout<<",\"hole\":"<<v.second<<'}';}
    std::cout<<"},\"X6_wins\":[";comma=false;for(Bits x:win6){if(comma)std::cout<<',';comma=true;array_json(x);}
    std::cout<<"],\"guards270\":[";comma=false;for(auto [x,h]:guards270){if(comma)std::cout<<',';comma=true;std::cout<<"{\"x8\":";array_json(x);std::cout<<",\"hole\":"<<h<<'}';}
    std::cout<<"]}\n";return 0;
}catch(const std::exception&e){std::cerr<<e.what()<<'\n';return 1;}}
