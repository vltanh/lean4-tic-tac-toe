// Independent exhaustive H6 admission and every legal X7 interface.
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using Bits=unsigned __int128;
static Bits bit(int p){return Bits(1)<<p;}
static int count(Bits x){return __builtin_popcountll(std::uint64_t(x))+__builtin_popcountll(std::uint64_t(x>>64));}
static void require(bool value,const std::string& why){if(!value)throw std::runtime_error(why);}
static std::uint64_t choose(int n,int k){
    if(n<k)return 0;
    std::uint64_t result=1;
    for(int j=1;j<=k;j++)result=result*(n-j+1)/j;
    return result;
}
struct Line{std::array<int,5> cells;Bits mask;};
static std::vector<Line> lines(){
    std::set<std::array<int,5>> unique;
    for(int dx=-1;dx<=1;dx++)for(int dy=-1;dy<=1;dy++)for(int dz=-1;dz<=1;dz++){
        const int first=dx?dx:dy?dy:dz;
        if(first!=1)continue;
        for(int x=0;x<5;x++)for(int y=0;y<5;y++)for(int z=0;z<5;z++){
            if(x+4*dx<0||x+4*dx>=5||y+4*dy<0||y+4*dy>=5||z+4*dz<0||z+4*dz>=5)continue;
            std::array<int,5> edge{};
            for(int k=0;k<5;k++)edge[k]=25*(x+k*dx)+5*(y+k*dy)+z+k*dz;
            std::sort(edge.begin(),edge.end());unique.insert(edge);
        }
    }
    require(unique.size()==109,"109 distinct lines");
    std::vector<Line> result;
    for(const auto& cells:unique){Bits mask=0;for(int p:cells)mask|=bit(p);result.push_back({cells,mask});}
    return result;
}
static bool won(Bits x,const std::vector<Line>& all){
    for(const auto& edge:all)if((x&edge.mask)==edge.mask)return true;
    return false;
}
static Bits holes(Bits x,Bits o,const std::vector<Line>& all){
    Bits result=0;
    for(const auto& edge:all)if(!(o&edge.mask)&&count(x&edge.mask)==4)result|=edge.mask&~x;
    return result;
}
static void write(const char* path,const std::vector<unsigned char>& bytes){
    std::ofstream stream(path,std::ios::binary|std::ios::trunc);require(bool(stream),"output open");
    stream.write(reinterpret_cast<const char*>(bytes.data()),bytes.size());stream.close();
    require(bool(stream),"complete output");
}
int main(int argc,char**argv)try{
    require(argc==3,"usage: geometry_check h6_flags.bin x7_multiplicity.bin");
    const auto all=lines();Bits base=0,before=0;
    for(int p:{0,1,120})base|=bit(p);
    for(int p:{4,31,33,62,91})before|=bit(p);
    const Bits after=before|bit(60);
    require(!won(before,all)&&!won(after,all),"No initial O win");
    std::vector<int> variables,child_variables;std::array<int,125> child_rank{};child_rank.fill(-1);
    for(int p=0;p<125;p++){
        if(!((base|before)&bit(p)))variables.push_back(p);
        if(!((base|after)&bit(p))){child_rank[p]=child_variables.size();child_variables.push_back(p);}
    }
    require(variables.size()==117&&child_variables.size()==116,"frames");
    const std::set<int> wins{2623,3377,6479,2266403,2376494,2845283,2973187,3380219,5337058,5546245,7160244};
    std::vector<unsigned char> flags(260130),multiplicity(7160245,0);
    std::array<std::uint64_t,4> counts{};std::uint64_t admitted=0,interfaces=0,forced=0;
    int index=0;
    for(int k=2;k<117;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++){
        require(index==int(i+choose(j,2)+choose(k,3)),"H6 colex");
        const Bits x=base|bit(variables[i])|bit(variables[j])|bit(variables[k]);
        const bool winning=won(x,all);const Bits hs=holes(x,before,all);
        require(winning||count(hs)<=1,"H6 multiple holes");
        int kind=winning?0:(x&bit(60))?2:(hs&~bit(60))?3:1;
        flags[index++]=kind;counts[kind]++;
        if(kind!=1)continue;
        require(count(x)==6&&!(x&after)&&!won(x,all)&&!holes(x,after,all),"admitted H6 guard");
        admitted++;if(hs==bit(60))forced++;
        int children=0;
        for(int xp=0;xp<125;xp++)if(!((x|after)&bit(xp))){
            const Bits xx=x|bit(xp);
            require(count(xx)==7&&!(xx&after)&&!won(xx,all),"actual legal X7 frame and no win");
            std::array<int,4> ranks{};int used=0;
            for(int p=0;p<125;p++)if((xx&~base)&bit(p)){
                require(child_rank[p]>=0&&used<4,"child variable");ranks[used++]=child_rank[p];
            }
            require(used==4,"four variables");
            const int child=int(ranks[0]+choose(ranks[1],2)+choose(ranks[2],3)+choose(ranks[3],4));
            require(0<=child&&child<7160245&&!wins.count(child),"excluded X7 wins unreachable");
            require(multiplicity[child]<4,"at most four predecessors");
            multiplicity[child]++;interfaces++;children++;
        }
        require(children==113,"exact legal X7 set");
    }
    require(index==260130&&counts==std::array<std::uint64_t,4>{1,253416,6669,44},"exact H6 census");
    require(admitted==253416&&interfaces==28636008&&forced==114,"admitted interfaces");
    std::array<std::uint64_t,5> histogram{};
    for(int i=0;i<7160245;i++){
        require(multiplicity[i]<=4,"multiplicity bound");histogram[multiplicity[i]]++;
        require((multiplicity[i]==0)==bool(wins.count(i)),"precise absent children");
    }
    require(histogram==std::array<std::uint64_t,5>{11,0,0,4928,7155306},"exact multiplicity census");
    write(argv[1],flags);write(argv[2],multiplicity);
    std::cout<<"{\"format\":\"MAIN60-H6-NATIVE-INTERFACES-V1\",\"geometry_only\":true,"
       <<"\"raw_H6\":260130,\"admitted_H6\":253416,\"excluded_X6_wins\":1,"
       <<"\"occupied_60_nonwinning\":6669,\"retiming_excluded\":44,\"forced_60_roots\":114,"
       <<"\"legal_X7_interfaces\":28636008,\"all_actual_X7_nonwinning\":true,"
       <<"\"excluded_X7_wins_unreachable\":true,\"multiplicity\":{\"0\":11,\"1\":0,\"2\":0,\"3\":4928,\"4\":7155306},"
       <<"\"whole_H6_router_complete\":false}\n";
    return 0;
}catch(const std::exception& error){std::cerr<<error.what()<<'\n';return 1;}
