// Exhaust every force30 H6/X7 interface and every delayed actual X8 deviation.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <set>
#include <stdexcept>
#include <vector>
using Bits=unsigned __int128;
static Bits bit(int p){return Bits(1)<<p;}
static int count(Bits x){return __builtin_popcountll(std::uint64_t(x))+__builtin_popcountll(std::uint64_t(x>>64));}
static void require(bool value,const char* why){if(!value)throw std::runtime_error(why);}
struct Line{std::array<int,5> cells;Bits mask;};
static std::vector<Line> lines(){
    std::set<std::array<int,5>> unique;
    for(int dx=-1;dx<=1;dx++)for(int dy=-1;dy<=1;dy++)for(int dz=-1;dz<=1;dz++){
        int first=dx?dx:dy?dy:dz;if(first!=1)continue;
        for(int x=0;x<5;x++)for(int y=0;y<5;y++)for(int z=0;z<5;z++){
            if(x+4*dx<0||x+4*dx>4||y+4*dy<0||y+4*dy>4||z+4*dz<0||z+4*dz>4)continue;
            std::array<int,5> a{};
            for(int k=0;k<5;k++)a[k]=25*(x+k*dx)+5*(y+k*dy)+z+k*dz;
            std::sort(a.begin(),a.end());unique.insert(a);
        }
    }
    require(unique.size()==109,"line count");std::vector<Line> result;
    for(const auto& a:unique){Bits mask=0;for(int p:a)mask|=bit(p);result.push_back({a,mask});}
    return result;
}
static bool won(Bits x,const std::vector<Line>& all){
    for(const auto& line:all)if((x&line.mask)==line.mask)return true;return false;
}
static Bits holes(Bits x,Bits o,const std::vector<Line>& all){
    Bits result=0;for(const auto& line:all)if(!(o&line.mask)&&count(x&line.mask)==4)result|=line.mask&~x;return result;
}
static int live_max(Bits x,Bits o,const std::vector<Line>& all){
    int maximum=0;for(const auto& line:all)if(!(o&line.mask))maximum=std::max(maximum,count(x&line.mask));return maximum;
}
int main()try{
    const auto all=lines();Bits base=0,before=0;
    for(int p:{0,1,60,90,120})base|=bit(p);
    for(int p:{4,31,33,62,91})before|=bit(p);
    const Bits after=before|bit(30);
    require(live_max(base,after,all)==1&&!won(after,all)&&won(after|bit(32)|bit(34),all),"counter basis");
    std::array<std::uint64_t,8> counts{};
    std::set<std::array<int,2>> unordered_delayed;
    std::vector<std::array<int,2>> roots;
    for(int v=0;v<125;v++)if(!((base|after)&bit(v))){
        Bits x=base|bit(v);int maximum=live_max(x,after,all);
        require(count(x)==6&&!(x&after)&&!won(x,all)&&holes(x,before,all)==bit(30),"H6 admission");
        require(maximum<=2,"two future X marks safe");counts[0]++;roots.push_back({v,maximum});
        int children=0;
        for(int p=0;p<125;p++)if(!((x|after)&bit(p))){
            const Bits xx=x|bit(p);require(count(xx)==7&&!won(xx,all),"actual X7 no win");
            counts[1]++;children++;
            if(v==32||v==34){
                if(p==66-v){require(xx==(base|bit(32)|bit(34)),"collision frame");counts[4]++;}
                else{
                    require(p!=32&&p!=34&&!((base|after)&bit(p)),"exceptional endpoint variable");
                    require(xx==(base|bit(p)|bit(v))&&!((xx|after)&bit(66-v)),"exceptional endpoint frame");
                    counts[3]++;
                }
                continue;
            }
            if(p==32||p==34){
                require(!((xx|after)&bit(66-p)),"immediate endpoint legal");
                counts[2]++;continue;
            }
            const Bits virtual_x=base|bit(v)|bit(34),o7=after|bit(32);
            require(!(xx&bit(32))&&!(virtual_x&bit(p))&&!(o7&bit(p)),"pending legal");
            require(count(virtual_x)==7&&!won(virtual_x,all)&&!won(o7,all),"virtual endpoint geometry");
            counts[5]++;int later=0;
            for(int xp=0;xp<125;xp++)if(!((xx|o7)&bit(xp))){
                const Bits xxx=xx|bit(xp);later++;
                require(count(xxx)==8&&!won(xxx,all),"actual X8 safe");
                if(xp==34){
                    require(xxx==(virtual_x|bit(p)),"replay saved X7, not already virtual34");
                    counts[6]++;std::array<int,2> key{v,p};std::sort(key.begin(),key.end());unordered_delayed.insert(key);
                }else{
                    require(!((xxx|o7)&bit(34))&&won(o7|bit(34),all),"actual O8 win after34");
                    counts[7]++;
                }
            }
            require(later==111,"complete legal X8 set");
        }
        require(children==113,"complete legal X7 set");
    }
    require(counts==std::array<std::uint64_t,8>{114,12882,224,224,2,12432,12432,1367520},"complete route census");
    require(unordered_delayed.size()==6216,"distinct delayed X8");
    std::cout<<"{\"format\":\"FORCE30-H6-NATIVE-GEOMETRY-V1\",\"geometry_only\":true,"
       <<"\"roots\":114,\"X7_interfaces\":12882,\"immediate_endpoint_bindings\":224,"
       <<"\"exceptional_endpoint_bindings\":224,\"collision_bindings\":2,"
       <<"\"delayed_states\":12432,\"delayed_handoffs\":12432,\"O8_win_branches\":1367520,"
       <<"\"distinct_delayed_X8\":6216,\"all_actual_X7_X8_nonwinning\":true,"
       <<"\"all_actual_O8_wins_checked\":true,\"root_bounds\":[";
    for(std::size_t i=0;i<roots.size();i++){
        if(i)std::cout<<',';std::cout<<"{\"v\":"<<roots[i][0]<<",\"max_live_X6\":"<<roots[i][1]<<'}';
    }
    std::cout<<"],\"lines\":[";
    for(std::size_t i=0;i<all.size();i++){
        if(i)std::cout<<',';std::cout<<'[';
        for(int j=0;j<5;j++){if(j)std::cout<<',';std::cout<<all[i].cells[j];}std::cout<<']';
    }
    std::cout<<"],\"complete_controller\":false}\n";return 0;
}catch(const std::exception& error){std::cerr<<error.what()<<'\n';return 1;}
