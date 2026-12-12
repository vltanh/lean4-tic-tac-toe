// Independent finite geometry. No allocation, saved selector, or source import.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using Bits=__uint128_t;
Bits bit(int p){return Bits(1)<<p;}
int count(Bits b){return __builtin_popcountll((std::uint64_t)b)+__builtin_popcountll((std::uint64_t)(b>>64));}
void require(bool yes,const char* message){if(!yes)throw std::runtime_error(message);}
Bits marks(std::initializer_list<int> cells){Bits b=0;for(int p:cells)b|=bit(p);return b;}
std::vector<int> cells(Bits b){std::vector<int> out;for(int p=0;p<125;p++)if(b&bit(p))out.push_back(p);return out;}
std::vector<Bits> lines;
struct Tactical{bool won=false;int hole=-1;int holes=0;};
Tactical tactical(Bits x,Bits o){
    Tactical t;Bits holes=0;
    for(Bits e:lines)if(!(e&o)){
        int n=count(e&x);
        if(n==5)t.won=true;
        else if(n==4)holes|=e&~x;
    }
    t.holes=count(holes);
    if(t.holes==1)t.hole=cells(holes).front();
    return t;
}
bool won(Bits x){for(Bits e:lines)if((e&x)==e)return true;return false;}
int live_max(Bits x,Bits o){int n=0;for(Bits e:lines)if(!(e&o))n=std::max(n,count(e&x));return n;}
void array_json(Bits x){std::cout<<'[';bool comma=false;for(int p:cells(x)){if(comma)std::cout<<',';comma=true;std::cout<<p;}std::cout<<']';}
struct Task{Bits x;int h;std::string kind;};

int main(){try{
    std::set<Bits> unique;
    for(int x=0;x<5;x++)for(int y=0;y<5;y++)for(int z=0;z<5;z++)
    for(int a=-1;a<=1;a++)for(int b=-1;b<=1;b++)for(int c=-1;c<=1;c++){
        if(a==0&&b==0&&c==0)continue;
        if(x+4*a<0||x+4*a>4||y+4*b<0||y+4*b>4||z+4*c<0||z+4*c>4)continue;
        Bits e=0;for(int i=0;i<5;i++)e|=bit(25*(x+i*a)+5*(y+i*b)+z+i*c);unique.insert(e);
    }
    lines.assign(unique.begin(),unique.end());require(lines.size()==109,"line census");
    for(std::size_t i=0;i<lines.size();i++)for(std::size_t j=0;j<i;j++)require(count(lines[i]&lines[j])<=1,"line intersections");
    const Bits base=marks({1,30,93}),before=marks({0,31,33,62,124}),o6=before|bit(91),ends=marks({4,120});
    const Bits universe=(bit(125)-1),q=o6|bit(4);
    const std::array<int,125> rho{91,94,92,90,93,76,79,77,75,78,86,89,87,85,88,96,99,97,95,98,81,84,82,80,83,16,19,17,15,18,1,4,2,0,3,11,14,12,10,13,21,24,22,20,23,6,9,7,5,8,66,69,67,65,68,51,54,52,50,53,61,64,62,60,63,71,74,72,70,73,56,59,57,55,58,116,119,117,115,118,101,104,102,100,103,111,114,112,110,113,121,124,122,120,123,106,109,107,105,108,41,44,42,40,43,26,29,27,25,28,36,39,37,35,38,46,49,47,45,48,31,34,32,30,33};
    auto image=[&](Bits b){Bits out=0;for(int p:cells(b))out|=bit(rho[p]);return out;};
    std::set<Bits> mapped;for(Bits e:lines)mapped.insert(image(e));require(mapped==unique,"rho line automorphism");
    require(image(o6|bit(120))==q,"universal inverse O frame");
    require((image(base|bit(4))&marks({1,93,120}))==marks({1,93,120}),"universal inverse fixed X");
    require(live_max(base|bit(120),q)==1,"universal fixed-four bound");
    require(live_max(image(base|bit(4)),q)==1,"second universal fixed-four bound");
    // Distinct lines intersect in at most one cell. With <=1 fixed X per
    // line, two distinct fours would require >=3+3-1=5 variable X cells;
    // every endpoint source board here has only four variable X cells.
    const auto vars=cells(universe&~(base|o6));require(vars.size()==116,"116 variables");
    std::uint64_t entries=0,first_forced=0,first_hole91=0;
    std::vector<Task> first,forced;std::vector<Bits> wins;std::set<Bits> winning_predecessors;
    for(int k=2;k<116;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++){
        Bits x=base|bit(vars[i])|bit(vars[j])|bit(vars[k]);auto t=tactical(x,before);
        require(!t.won&&t.holes<=1,"initial X6 tactics");int reply=t.holes?t.hole:91;
        auto after=tactical(x,before|bit(reply));require(!after.won&&after.holes==0,"initial forced block");
        if(t.holes){first_forced++;if(reply==91)first_hole91++;else first.push_back({x,reply,"first_block"});}
        entries++;
    }
    // New b30 census is reported below, independently checked by Python.
    std::map<std::string,std::uint64_t> routes;
    std::uint64_t h7=0,forced_source_bindings=0,occupied_mate_orders=0;
    std::set<std::pair<Bits,int>> mate_boards;
    for(int l=3;l<116;l++)for(int k=2;k<l;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++){
        Bits extra=bit(vars[i])|bit(vars[j])|bit(vars[k])|bit(vars[l]);Bits x=base|extra;
        auto t=tactical(x,o6);h7++;
        if(t.won){
            wins.push_back(x);routes["X_win_unreachable"]++;
            for(int p:cells(extra)){
                auto prior=tactical(x&~bit(p),before);
                require(!prior.won&&prior.holes==1&&prior.hole==p,"winning predecessor must force its arrival");
                winning_predecessors.insert(x&~bit(p));
            }
            continue;
        }
        require(t.holes<=1,"unique H7 finishing hole");
        int owned=count(x&ends);std::string kind;
        if(owned==2){require(t.holes==0,"both endpoints quiet");kind="double";}
        else if(owned==1){
            int r=(x&bit(120))?120:4,mate=124-r;
            if(!t.holes)kind=r==120?"one120_quiet":"one4_quiet";
            else{
                require(t.hole!=4&&t.hole!=120,"occupied endpoint hole outside pair");
                kind=r==120?"one120_forced":"one4_forced";
                for(int p:cells(universe&~(x|o6|bit(t.hole)))){
                    Bits xx=x|bit(p);require(!won(xx),"occupied-block actual X8 nonwin");
                    if(p==mate){mate_boards.insert({xx,t.hole});occupied_mate_orders++;continue;}
                    auto virtual_t=tactical(xx,o6|bit(mate));
                    require(!virtual_t.won&&virtual_t.holes==1&&virtual_t.hole==t.hole,"occupied source forced reply");
                    forced_source_bindings++;
                }
            }
        }else if(!t.holes)kind="neither_quiet";
        else if(t.hole==4||t.hole==120)kind=t.hole==4?"neither_hole4":"neither_hole120";
        else{
            kind="neither_outside_four";
            for(int r:{4,120}){
                auto virtual_t=tactical(x|bit(r),o6|bit(124-r));
                require(!virtual_t.won&&virtual_t.holes==1&&virtual_t.hole==t.hole,"dual virtual forced reply");
                forced_source_bindings++;
            }
        }
        routes[kind]++;
        if(t.holes)forced.push_back({x,t.hole,kind});
    }
    // New b30 census is reported below, independently checked by Python.
    // New b30 census is reported below, independently checked by Python.
    // New b30 census is reported below, independently checked by Python.
    // New b30 census is reported below, independently checked by Python.
    // New b30 census is reported below, independently checked by Python.
    // New b30 census is reported below, independently checked by Python.
    std::uint64_t first_bindings=0,first91_bindings=0;
    for(auto task:first){
        Bits actual_o=before|bit(task.h);
        for(int p:cells(universe&~(task.x|actual_o))){
            Bits xx=task.x|bit(p);require(!won(xx),"first block actual X7 nonwin");
            if(p==91){require(tactical(xx,actual_o).holes==0,"first91 guard quiet");first91_bindings++;}
            else{auto t=tactical(xx,o6);require(!t.won&&t.holes==1&&t.hole==task.h,"first-block h/91 exchange");}
            first_bindings++;
        }
    }
    // New b30 census is reported below, independently checked by Python.
    std::cout<<"{\"independent_geometry\":true,\"line_count\":109,\"entry_X6_positions\":"<<entries
             <<",\"initial_forced_roots\":"<<first_forced<<",\"initial_hole91_roots\":"<<first_hole91
             <<",\"H7_positions\":"<<h7<<",\"nonwinning_H7_positions\":"<<h7-wins.size()
             <<",\"winning_X7_predecessors_forced\":"<<winning_predecessors.size()
             <<",\"occupied_mate_orderings\":"<<occupied_mate_orders<<",\"occupied_mate_boards\":"<<mate_boards.size()
             <<",\"forced_virtual_source_bindings\":"<<forced_source_bindings
             <<",\"first_block_bindings\":"<<first_bindings<<",\"first91_guard_bindings\":"<<first91_bindings
             <<",\"quiet_source_completion_argument\":\"No X7 four implies no winning next X insertion; fixed four has at most one mark on each live line, so four additional marks cannot make two distinct fours.\""
             <<",\"routes\":{";
    bool comma=false;for(auto [name,n]:routes){if(comma)std::cout<<',';comma=true;std::cout<<'"'<<name<<"\":"<<n;}std::cout<<"},\"first_forced\":[";
    comma=false;for(auto task:first){if(comma)std::cout<<',';comma=true;std::cout<<"{\"x\":";array_json(task.x);std::cout<<",\"hole\":"<<task.h<<'}';}
    std::cout<<"],\"forced_H7\":[";comma=false;
    for(auto task:forced){if(comma)std::cout<<',';comma=true;std::cout<<"{\"x\":";array_json(task.x);std::cout<<",\"hole\":"<<task.h<<",\"route\":\""<<task.kind<<"\"}";}
    std::cout<<"],\"X7_wins\":[";comma=false;for(Bits x:wins){if(comma)std::cout<<',';comma=true;array_json(x);}std::cout<<"]}\n";
    return 0;
}catch(const std::exception& e){std::cerr<<e.what()<<'\n';return 1;}}
