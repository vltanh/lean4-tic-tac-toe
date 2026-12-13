// Independent ordinary-counter geometry. No candidate certificate truth.
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <stdexcept>
#include <vector>
using Bits=unsigned __int128;
static Bits bit(int p){return Bits(1)<<p;}
static void need(bool v,const char* s){if(!v)throw std::runtime_error(s);}
static int count(Bits v){return __builtin_popcountll((std::uint64_t)v)+__builtin_popcountll((std::uint64_t)(v>>64));}
struct Line{Bits mask;std::array<int,5> cells;};
static std::vector<Line> geometry(){
    std::vector<Line> result;
    for(int a=0;a<125;a++)for(int z=a+1;z<125;z++){
        std::array<int,3>x{a/25,a/5%5,a%5},y{z/25,z/5%5,z%5},d{};
        bool valid=true;
        for(int j=0;j<3;j++){int delta=y[j]-x[j];if(delta%4){valid=false;break;}
            d[j]=delta/4;if(d[j]<-1||d[j]>1)valid=false;}
        if(!valid)continue;
        Line line{};for(int k=0;k<5;k++){int p=25*(x[0]+k*d[0])+5*(x[1]+k*d[1])+x[2]+k*d[2];
            need(p>=0&&p<125,"line cell");line.cells[k]=p;line.mask|=bit(p);}
        need(count(line.mask)==5,"line size");result.push_back(line);
    }
    need(result.size()==109,"109 lines");return result;
}
static bool won(Bits x,const std::vector<Line>& lines){
    for(const auto& e:lines)if((e.mask&x)==e.mask)return true;return false;
}
struct Info{int kind=0,maximum=0;std::set<int> holes;};
static Info info(Bits x,Bits o,const std::vector<Line>& lines){
    Info result;std::vector<Bits> tails;
    for(const auto& e:lines){if(e.mask&o)continue;int n=count(e.mask&x);
        result.maximum=std::max(result.maximum,n);
        if(n==5)result.kind=1;
        else if(n==4){Bits hole=e.mask&~x;need(count(hole)==1,"one hole");
            for(int p:e.cells)if(hole&bit(p))result.holes.insert(p);}
        else if(n==3)tails.push_back(e.mask&~x);}
    if(result.kind==1)return result;
    if(!result.holes.empty()){result.kind=2;return result;}
    for(std::size_t i=0;i<tails.size();i++)for(std::size_t j=0;j<i;j++)
        if(tails[i]!=tails[j]&&(tails[i]&tails[j])){result.kind=3;return result;}
    return result;
}
static int c2(int n){return n*(n-1)/2;}
static int c3(int n){return n*(n-1)*(n-2)/6;}
static void write(const char* name,const std::vector<unsigned char>& v){
    std::ofstream out(name,std::ios::binary);need(bool(out),"output open");
    out.write(reinterpret_cast<const char*>(v.data()),v.size());need(bool(out),"output bytes");
}
int main(int argc,char** argv)try{
    need(argc==3,"usage: interface_check parent.flags.bin H8.routes.bin");
    const auto lines=geometry();std::array<std::vector<int>,125> through;
    for(std::size_t i=0;i<lines.size();i++)for(int p:lines[i].cells)through[p].push_back(int(i));
    Bits base=bit(0)|bit(1)|bit(60)|bit(120),before=bit(4)|bit(30)|bit(31)|bit(33)|bit(62)|bit(91);
    std::vector<int> variables,h8_variables;std::array<int,125> h8_rank;h8_rank.fill(-1);
    for(int p=0;p<125;p++)if(!((base|before)&bit(p))){
        variables.push_back(p);if(p!=32&&p!=34){h8_rank[p]=int(h8_variables.size());h8_variables.push_back(p);}}
    need(variables.size()==115&&h8_variables.size()==113,"frame variable counts");
    std::vector<unsigned char> parents(246905,0),children(234136,0);
    std::uint64_t raw=0,admitted=0,interfaces=0,wins=0,handoffs=0,primary=0,alternate=0,delegated90=0;
    std::uint64_t unsafe_fours=0,endpoint_owned=0;
    std::set<int> switched;
    for(int k=2;k<115;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++){
        const int index=i+c2(j)+c3(k),a=variables[i],b=variables[j],c=variables[k];
        Bits x=base|bit(a)|bit(b)|bit(c);need(count(x)==7&&!(x&before),"actual H7");raw++;
        const auto pinfo=info(x,before,lines);need(pinfo.kind!=1&&pinfo.kind!=3,"H7 no win/fork");
        if(x&bit(90)){delegated90++;continue;}
        if(x&(bit(32)|bit(34))){endpoint_owned++;continue;}
        if(!pinfo.holes.empty()){unsafe_fours++;continue;}
        need(pinfo.maximum<=3,"ordinary X8 safety");admitted++;
        int q=32,forced=34;
        auto next=info(x|bit(34),before|bit(32),lines);
        if(next.kind!=0){
            need(next.kind==2,"default exception is a four");
            q=34;forced=32;next=info(x|bit(32),before|bit(34),lines);
            need(next.kind==0&&next.maximum==1,"alternative is quiet");switched.insert(index);
        }
        need(next.kind==0,"selected H8 quiet");
        Bits oo=before|bit(q);need(!(x&oo)&&!won(oo,lines),"nonterminal O7");
        const int ai=h8_rank[a],bi=h8_rank[b],ci=h8_rank[c];
        need(ai>=0&&ai<bi&&bi<ci,"H8 rank");
        const int child=ai+c2(bi)+c3(ci);
        need(child>=0&&child<234136&&children[child]==0,"unique H8 target");
        parents[index]=q;children[child]=q;
        if(q==32)primary++;else alternate++;
        for(int xp=0;xp<125;xp++){
            if((x|oo)&bit(xp))continue;
            const Bits xx=x|bit(xp);need(count(xx)==8,"actual X8 size");interfaces++;
            for(int e:through[xp])need((lines[e].mask&xx)!=lines[e].mask,"actual X8 nonwin");
            if(xp==forced){need(xx==(x|bit(forced))&&!(xx&oo),"exact H8 handoff");handoffs++;}
            else{
                need(!((xx|oo)&bit(forced)),"actual O8 move free");
                const Bits after=oo|bit(forced);
                need(count(after)==8&&won(after,lines)&&!(after&xx),"actual O8 win");wins++;
            }
        }
    }
    const std::set<int> expected{8990,12895,13070,13077,71684,163084,164556,164603};
    need(raw==246905&&delegated90==6441&&endpoint_owned==12544&&unsafe_fours==56,"parent partition");
    need(admitted==227864&&primary==227856&&alternate==8&&switched==expected,"counter route partition");
    need(interfaces==25292904&&wins==25065040&&handoffs==227864,"ordinary interface census");
    need(std::count(parents.begin(),parents.end(),32)==227856&&std::count(parents.begin(),parents.end(),34)==8,"parent flags");
    need(std::count(children.begin(),children.end(),32)==227856&&std::count(children.begin(),children.end(),34)==8,"H8 flags");
    write(argv[1],parents);write(argv[2],children);
    std::cout<<"{\"format\":\"ALTERNATE30-COUNTER-NATIVE-V1\",\"parent_raw\":246905,"
        "\"delegated_X90_parents\":6441,\"endpoint_owned_without90\":12544,\"unsafe_fours\":56,"
        "\"admitted_H7\":227864,\"primary_H8\":227856,\"alternate_H8\":8,"
        "\"legal_X8_interfaces\":25292904,\"actual_off_counter_O8_wins\":25065040,"
        "\"forced_H8_handoffs\":227864,\"all_actual_X8_nonwinning\":true,"
        "\"all_selected_H8_quiet\":true,\"winning_lines\":109,"
        "\"H8_provider_validity_replayed\":false,\"whole_H6_router_complete\":false}\n";
    return 0;
}catch(const std::exception& error){std::cerr<<error.what()<<"\n";return 2;}
