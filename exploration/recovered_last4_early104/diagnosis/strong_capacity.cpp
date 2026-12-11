// Diagnostic reuse of the published finite lower-bound templates.
// --check N freshly validates template N; the census itself is not a new proof.
#define main published_noncentral_census_main
#include "slices/noncentral_bound.cpp"
#undef main
#include <string>
#include <set>
#include <chrono>

int main(int argc,char**argv) {
    Targets square{};
    for(int r=0;r<5;r++)for(int c=0;c<5;c++){
        unsigned b=1U<<(5*r+c);square[r]|=b;square[5+c]|=b;
        if(r==c)square[10]|=b;if(r+c==4)square[11]|=b;
    }
    if(argc==3&&std::string(argv[1])=="--check"){
        int i=std::stoi(argv[2]);if(i<0||i>=int(std::size(bounds)))return 2;
        auto[blocked,lower]=bounds[i];SquareGame game;
        for(int j=0;j<12;j++)if(!(blocked&(1U<<j)))game.targets[game.count++]=square[j];
        const bool ok=checkSupports(game,lower-1,2);
        std::cout<<"{\"template\":"<<i<<",\"blocked\":"<<blocked<<",\"lower\":"<<lower<<",\"fresh_pass\":"<<(ok?"true":"false")<<"}\n";
        return ok?0:1;
    }
    std::array<int,4096> capacity{};
    for(auto[blocked,lower]:bounds)propagate(4095U^blocked,lower,capacity);
    for(int bits=11;bits>=0;bits--)for(unsigned b=0;b<4096;b++)if(std::popcount(b)==bits)
        for(int i=0;i<12;i++)if(!(b&(1U<<i)))capacity[b]=std::max(capacity[b],capacity[b|(1U<<i)]);
    if(argc==2&&std::string(argv[1])=="--table"){
        std::cout<<"[";for(int i=0;i<4096;i++){if(i)std::cout<<",";std::cout<<capacity[i];}std::cout<<"]\n";return 0;
    }
    std::vector<std::array<int,5>> lines;
    for(int dx=-1;dx<=1;dx++)for(int dy=-1;dy<=1;dy++)for(int dz=-1;dz<=1;dz++){
        if((dx?dx:dy?dy:dz)!=1)continue;
        for(int x=0;x<5;x++)for(int y=0;y<5;y++)for(int z=0;z<5;z++){
            if(x+4*dx<0||x+4*dx>4||y+4*dy<0||y+4*dy>4||z+4*dz<0||z+4*dz>4)continue;
            std::array<int,5> line{};for(int t=0;t<5;t++)line[t]=25*(x+t*dx)+5*(y+t*dy)+z+t*dz;
            lines.push_back(line);
        }
    }
    for(int ghost:{63,123}){
        std::set<int>x{0,1,4,104,ghost},before{3,20,33,62,93,186-ghost};
        for(int q=0;q<125;q++){
            if(x.contains(q)||before.contains(q))continue;
            auto o=before;o.insert(q);std::array<int,3> totals{};
            std::array<std::array<unsigned,5>,3> patterns{};
            for(int axis=0;axis<3;axis++){
                for(int p:o){
                    std::array<int,3>c{p/25,p/5%5,p%5};int other[2],k=0;
                    for(int a=0;a<3;a++)if(a!=axis)other[k++]=c[a];
                    unsigned block=(1U<<other[0])|(1U<<(5+other[1]));
                    if(other[0]==other[1])block|=1U<<10;
                    if(other[0]+other[1]==4)block|=1U<<11;
                    patterns[axis][c[axis]]|=block;
                }
                for(auto pattern:patterns[axis])totals[axis]+=std::max(axisBound(pattern),capacity[pattern]);
                for(auto line:lines){
                    bool live=true,planar=true;int z=-1;
                    for(int p:line){if(o.contains(p))live=false;int c[3]={p/25,p/5%5,p%5};if(z<0)z=c[axis];else if(z!=c[axis])planar=false;}
                    if(live&&!planar)totals[axis]+=2;
                }
            }
            std::cout<<"{\"ghost\":"<<ghost<<",\"reply\":"<<q<<",\"lower\":["<<totals[0]<<","<<totals[1]<<","<<totals[2]<<"],\"patterns\":[";
            for(int a=0;a<3;a++){if(a)std::cout<<",";std::cout<<"[";for(int z=0;z<5;z++){if(z)std::cout<<",";std::cout<<patterns[a][z];}std::cout<<"]";}
            std::cout<<"]}\n";
        }
    }
}
