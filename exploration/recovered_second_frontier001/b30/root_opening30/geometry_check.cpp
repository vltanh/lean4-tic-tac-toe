// Independent endpoint-based enumeration of the complete third/fourth prefix.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
using Cells=std::set<int>;
using Line=std::array<int,5>;
std::array<int,3> xyz(int p){return {p/25,p/5%5,p%5};}
int rankmap(int p){
    const int r[]={1,0,2,4,3};auto a=xyz(p);
    return 25*r[a[1]]+5*r[a[0]]+r[a[2]];
}
Cells image(const Cells& x){Cells out;for(int p:x)out.insert(rankmap(p));return out;}
bool disjoint(const Cells& x,const Cells& y){for(int p:x)if(y.count(p))return false;return true;}
bool subset(const Cells& x,const Cells& y){for(int p:x)if(!y.count(p))return false;return true;}
int main(){
    std::set<Line> lines;
    for(int p=0;p<125;++p)for(int q=p+1;q<125;++q){
        auto a=xyz(p),b=xyz(q);bool good=true;
        for(int j=0;j<3;++j)if(b[j]!=a[j]&&std::abs(b[j]-a[j])!=4)good=false;
        if(!good)continue;
        Line line{};
        for(int t=0;t<5;++t){
            auto c=a;for(int j=0;j<3;++j)c[j]+=t*(b[j]-a[j])/4;
            line[t]=25*c[0]+5*c[1]+c[2];
        }
        std::sort(line.begin(),line.end());lines.insert(line);
    }
    assert(lines.size()==109);
    std::set<Line> mapped;
    for(auto line:lines){for(int& p:line)p=rankmap(p);std::sort(line.begin(),line.end());mapped.insert(line);}
    assert(mapped==lines);
    for(int p=0;p<125;++p)assert(rankmap(rankmap(p))==p);
    const Cells base{1,30},o2{31,62},o3{0,31,62},normal{0,31,62,124};
    assert(image(base)==base&&image(o3)==o3&&rankmap(124)==93);
    std::vector<std::vector<int>> rows;
    std::set<Cells> direct,transported,collision;
    int thirds=0,early=0;
    for(int a=0;a<125;++a){
        if(base.count(a)||o2.count(a))continue;
        ++thirds;Cells x3=base;x3.insert(a);Cells before=o2;
        int q3=a==0?4:0;assert(!x3.count(q3)&&!before.count(q3));before.insert(q3);
        for(int b=0;b<125;++b){
            if(x3.count(b)||before.count(b))continue;
            Cells x=x3;x.insert(b);int q4=0,route=0;Cells canonical=x;
            if(a==0){q4=b==33?91:33;route=4;++early;}
            else if(!x.count(124)){q4=124;route=1;direct.insert(x);}
            else if(!x.count(93)){q4=93;route=2;canonical=image(x);transported.insert(x);}
            else{assert((x==Cells{1,30,93,124}));q4=24;route=3;collision.insert(x);}
            assert(!x.count(q4)&&!before.count(q4));Cells after=before;after.insert(q4);
            if(route==1||route==2){
                assert(subset(base,canonical)&&disjoint(canonical,normal));
                assert((route==1?after:image(after))==normal);
            }
            for(auto line:lines){
                int nx=0,no=0;for(int p:line){nx+=x.count(p);no+=after.count(p);}
                assert(nx!=5&&!(nx==4&&no==0));
            }
            std::vector<int> row{a,b,q3,q4,route};row.insert(row.end(),canonical.begin(),canonical.end());rows.push_back(row);
        }
    }
    assert(thirds==121&&rows.size()==14399&&early==119);
    assert(direct.size()==7021&&transported.size()==118&&collision.size()==1);
    std::cout<<"{\"lines\":109,\"thirds\":121,\"fourths\":14399,\"rows\":[";
    bool comma=false;for(auto row:rows){if(comma)std::cout<<',';comma=true;std::cout<<'[';
        for(size_t i=0;i<row.size();++i){if(i)std::cout<<',';std::cout<<row[i];}std::cout<<']';}
    std::cout<<"]}\n";
}
