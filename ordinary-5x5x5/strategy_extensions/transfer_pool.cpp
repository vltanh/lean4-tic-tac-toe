// Reinterpret the existing normal-table support pool at a different fixed X cell.
#include "../matching_reduction/hall_components.hpp"
#include <fstream>
#include <iostream>
#include <set>
#include <string>

using Mask = fivecube_hall::Mask;
using fivecube_hall::bit;
using fivecube_hall::first;
using fivecube_hall::weight;
using fivecube_hall::require;
struct Line { Mask cells; std::array<int, 5> points; };

static std::vector<Line> make_lines() {
    std::vector<Line> result;
    for(int dx=-1;dx<=1;++dx)for(int dy=-1;dy<=1;++dy)for(int dz=-1;dz<=1;++dz) {
        if((dx?dx:dy?dy:dz)!=1)continue;
        for(int x=0;x<5;++x)for(int y=0;y<5;++y)for(int z=0;z<5;++z) {
            if(x+4*dx<0||x+4*dx>4||y+4*dy<0||y+4*dy>4||z+4*dz<0||z+4*dz>4)continue;
            Line l{};
            for(int t=0;t<5;++t){l.points[t]=25*(x+t*dx)+5*(y+t*dy)+z+t*dz;l.cells|=bit(l.points[t]);}
            result.push_back(l);
        }
    }
    require(result.size()==109,"Wrong line count");return result;
}
static void emit(Mask cells) {
    std::cout<<'[';bool comma=false;
    while(cells){int p=first(cells);cells&=~bit(p);if(comma)std::cout<<',';std::cout<<p;comma=true;}
    std::cout<<']';
}
int main(int argc,char**argv) {
    require(argc==2,"Expected normalized pool input");
    std::ifstream input(argv[1]);require(bool(input),"Cannot read pool");
    std::string magic;int a,n;input>>magic>>a>>n;
    require(magic=="TRANSFER-POOL-V1"&&a>=0&&a<125&&n>0,"Invalid header");
    const Mask board=(Mask(1)<<125)-1;
    const Mask base=bit(1)|bit(a)|bit(93)|bit(120);
    const Mask old_o=bit(0)|bit(4)|bit(31)|bit(33)|bit(62)|bit(91)|bit(124);
    require(weight(base)==4&&!(base&old_o),"Invalid replacement cell");
    const Mask variables=board&~(base|old_o);
    auto lines=make_lines();unsigned overlap=0,infeasible=0,unsupported=0,kept=0;
    unsigned largest=0;std::uint64_t quota_count=0;
    for(int i=0;i<n;++i){
        int id,no;input>>id>>no;require(id==i&&no==8,"Invalid support row");
        Mask o=0;for(int j=0;j<no;++j){int p;input>>p;require(p>=0&&p<125,"Invalid cell");o|=bit(p);}
        int axis;std::array<unsigned,5>masks;input>>axis;for(auto&m:masks)input>>m;
        require(bool(input)&&axis>=0&&axis<3&&weight(o)==8&&(o&old_o)==old_o,"Invalid row data");
        Mask local=0;
        for(int p=0;p<125;++p){
            int c[3]={p/25,p/5%5,p%5},others[2],k=0;
            for(int d=0;d<3;++d)if(d!=axis)others[k++]=c[d];
            if(masks[c[axis]]>>(5*others[0]+others[1])&1U)local|=bit(p);
        }
        if((local|o)&base){++overlap;continue;}
        std::vector<Mask>choices;
        Mask spare=board&~(base|o|local);
        for(const auto&l:lines){
            if(l.cells&o)continue;
            auto coordinate=[&](int p){return axis==0?p/25:axis==1?p/5%5:p%5;};
            bool crosses=false;for(int p:l.points)crosses|=coordinate(p)!=coordinate(l.points[0]);
            if(crosses)choices.push_back(l.cells&spare);
        }
        auto cert=fivecube_hall::build(choices,4);
        if(!cert.feasible){++infeasible;continue;}
        if(!cert.supported){++unsupported;continue;}
        Mask allowed=variables&~(o|local|cert.mandatory);
        if(weight(allowed)<4){++infeasible;continue;}
        largest=std::max(largest,cert.max_component);quota_count+=cert.cuts.size();++kept;
        std::cout<<"{\"row\":"<<id<<",\"allowed\":";emit(allowed);std::cout<<",\"cuts\":[";
        bool comma=false;for(const auto&cut:cert.cuts){
            if(comma)std::cout<<',';std::cout<<'['<<cut.allowance<<',';emit(cut.cells);std::cout<<']';comma=true;
        }
        std::cout<<"]}\n";
    }
    std::cerr<<"POOL a="<<a<<" kept="<<kept<<" overlaps="<<overlap<<" infeasible="<<infeasible
             <<" unsupported="<<unsupported<<" quotas="<<quota_count<<" maxcomponent="<<largest<<'\n';
}
