// Independent actual-board geometry and crossing-matching checker for literal finite books.
#include <algorithm>
#include <array>
#include <bitset>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using Board=std::bitset<125>;
static const std::array<int,26> IDS={317,494,703,847,897,902,30480,39040,39465,51129,55798,73563,104270,108053,122453,123718,126593,127881,127903,139473,140853,167063,169605,198066,203837,240463};
static std::vector<std::array<int,5>> lines;
static std::vector<int> variables;
static Board base,before;
static void need(bool value,const char* message){if(!value)throw std::runtime_error(message);}
static int read_int(std::istream& input,int low,int high){
    long long value=-1;need(bool(input>>value),"Missing integer");
    need(low<=value&&value<=high,"Integer outside bounds");return int(value);
}
static void label(std::istream& input,const char* expected){
    std::string value;need(bool(input>>value)&&value==expected,"Unexpected record");
}
static std::array<int,3> xyz(int p){return {p/25,p/5%5,p%5};}
static long long choose2(int n){return 1LL*n*(n-1)/2;}
static long long choose3(int n){return 1LL*n*(n-1)*(n-2)/6;}
static void geometry(){
    for(int p:{0,1,60,120})base.set(p);
    for(int p:{4,30,31,33,62,91})before.set(p);
    for(int p=0;p<125;++p)if(!base[p]&&!before[p])variables.push_back(p);
    need(variables.size()==115,"Variable frame");
    std::set<std::array<int,5>> unique;
    for(int a=-1;a<=1;++a)for(int b=-1;b<=1;++b)for(int c=-1;c<=1;++c){
        std::array<int,3> step={a,b,c};int first=0;
        for(int v:step)if(v){first=v;break;}
        if(first!=1)continue;
        for(int x=0;x<5;++x)for(int y=0;y<5;++y)for(int z=0;z<5;++z){
            std::array<int,3> start={x,y,z};bool inside=true;
            for(int j=0;j<3;++j)inside=inside&&0<=start[j]+4*step[j]&&start[j]+4*step[j]<5;
            if(!inside)continue;
            std::array<int,5> edge;
            for(int k=0;k<5;++k)edge[k]=25*(x+k*a)+5*(y+k*b)+z+k*c;
            std::sort(edge.begin(),edge.end());unique.insert(edge);
        }
    }
    lines.assign(unique.begin(),unique.end());need(lines.size()==109,"Line geometry");
}
static bool win(const Board& x){
    for(const auto& edge:lines){bool all=true;for(int p:edge)all=all&&x[p];if(all)return true;}return false;
}
static std::set<int> holes(const Board& x,const Board& o){
    std::set<int> result;
    for(const auto& edge:lines){int count=0,hole=-1;bool blocked=false;
        for(int p:edge){blocked=blocked||o[p];if(x[p])++count;else hole=p;}
        if(!blocked&&count==4)result.insert(hole);
    }return result;
}
static Board decode(int index){
    Board x=base;bool found=false;
    for(int k=2;k<115;++k)for(int j=1;j<k;++j){
        long long i=index-choose3(k)-choose2(j);
        if(0<=i&&i<j){need(!found,"Repeated colex decode");found=true;x.set(variables[int(i)]);x.set(variables[j]);x.set(variables[k]);}
    }
    need(found&&x.count()==7,"Colex decode");return x;
}
static Board read_board(std::istream& input){
    int n=read_int(input,7,8),last=-1;Board result;
    for(int k=0;k<n;++k){int p=read_int(input,0,124);need(p>last,"Noncanonical board");result.set(p);last=p;}
    return result;
}
struct Edge{int xp,q,kind,child=-1,axis=-1;std::array<std::uint32_t,5> masks={};};
struct Node{Board x,o;std::vector<Edge> edges;};
struct Root{int index,q,node;};
struct Stats{int nodes=0,callbacks=0,pure=0,owin=0,max_depth=0;};
static void matching(const Board& x,const Board& o,const Edge& item){
    Board h;std::array<int,125> layer;
    for(int p=0;p<125;++p){
        auto coord=xyz(p);layer[p]=coord[item.axis];std::array<int,2> local;int count=0;
        for(int a=0;a<3;++a)if(a!=item.axis)local[count++]=coord[a];
        if(item.masks[layer[p]]&(std::uint32_t(1)<<(5*local[0]+local[1])))h.set(p);
    }
    need((h&(x|o)).none(),"Pure local support intersects a mark");
    std::vector<std::vector<int>> slots;
    for(const auto& edge:lines){
        bool blocked=false,planar=true;for(int p:edge){blocked=blocked||o[p];planar=planar&&layer[p]==layer[edge[0]];}
        if(blocked||planar)continue;
        std::vector<int> available;for(int p:edge)if(!x[p]&&!o[p]&&!h[p])available.push_back(p);
        need(available.size()>=2,"Insufficient actual crossing cells");
        slots.push_back(available);slots.push_back(available);
    }
    std::stable_sort(slots.begin(),slots.end(),[](const auto& a,const auto& b){return a.size()<b.size();});
    std::array<int,125> owner,seen;owner.fill(-1);seen.fill(0);int stamp=0;
    std::function<bool(int)> augment=[&](int s){
        for(int p:slots[s])if(seen[p]!=stamp){
            seen[p]=stamp;
            if(owner[p]<0||augment(owner[p])){owner[p]=s;return true;}
        }return false;
    };
    for(int s=0;s<int(slots.size());++s){++stamp;need(augment(s),"No fresh injective crossing matching");}
    std::vector<int> counts(slots.size());
    for(int p=0;p<125;++p)if(owner[p]>=0){
        int s=owner[p];need(!x[p]&&!o[p]&&!h[p],"Invalid matched cell");
        need(std::find(slots[s].begin(),slots[s].end(),p)!=slots[s].end(),"Matching edge mismatch");++counts[s];
    }
    for(int n:counts)need(n==1,"Incomplete matching witness");
}
static Stats walk(int id,int level,const Board& x,const Board& o,const std::vector<Node>& nodes,std::vector<bool>& seen){
    need(0<=id&&id<int(nodes.size())&&!seen[id],"Repeated, cyclic or missing finite node");seen[id]=true;
    const auto& node=nodes[id];need(node.x==x&&node.o==o,"Actual node board mismatch");
    need((x&o).none()&&x.count()==std::size_t(7+level)&&x.count()==o.count(),"Node cardinality");
    need(level<2&&!win(x)&&!win(o),"Invalid finite-node timing");
    need(node.edges.size()==111-2*level,"Exact legal-child cardinality");
    Stats out;out.nodes=1;out.max_depth=1;int prior=-1;
    for(const auto& edge:node.edges){
        int xp=edge.xp,q=edge.q;need(xp>prior&&!x[xp]&&!o[xp],"Illegal or repeated X child");prior=xp;
        Board xx=x;xx.set(xp);need(!win(xx),"Actual X win precedes response");
        need(!xx[q]&&!o[q],"Illegal O response");Board oo=o;oo.set(q);++out.callbacks;
        if(edge.kind==0){
            Stats child=walk(edge.child,level+1,xx,oo,nodes,seen);
            out.nodes+=child.nodes;out.callbacks+=child.callbacks;out.pure+=child.pure;out.owin+=child.owin;
            out.max_depth=std::max(out.max_depth,1+child.max_depth);
        }else if(edge.kind==1){need(!win(oo),"Pure leaf after ordinary O win");matching(xx,oo,edge);++out.pure;}
        else{need(edge.kind==2&&win(oo),"False OWIN leaf");++out.owin;}
    }
    need(out.max_depth<=2-level,"Finite depth bound");return out;
}
int main(int argc,char** argv){
    try{
        need(argc==2,"Usage: source_check source.txt");geometry();std::ifstream input(argv[1]);need(bool(input),"Cannot open source");
        label(input,"FORCED_H7_FINITE_V1");int nr=read_int(input,26,26),nn=read_int(input,28,28);
        std::vector<Root> roots;std::vector<Node> nodes;
        for(int r=0;r<nr;++r){label(input,"R");Root v{read_int(input,0,246904),read_int(input,0,124),read_int(input,0,nn-1)};need(v.index==IDS[r],"Literal root roster");roots.push_back(v);}
        for(int n=0;n<nn;++n){
            label(input,"N");need(read_int(input,0,nn-1)==n,"Canonical node IDs");
            Node node;node.x=read_board(input);node.o=read_board(input);int ne=read_int(input,109,111);
            for(int j=0;j<ne;++j){
                label(input,"E");Edge e;e.xp=read_int(input,0,124);e.q=read_int(input,0,124);e.kind=read_int(input,0,2);
                if(e.kind==0)e.child=read_int(input,0,nn-1);
                if(e.kind==1){e.axis=read_int(input,0,2);for(auto& mask:e.masks)mask=std::uint32_t(read_int(input,0,(1<<25)-1));}
                node.edges.push_back(e);
            }nodes.push_back(node);
        }
        std::string trailing;need(!(input>>trailing),"Trailing source data");
        std::vector<bool> seen(nn);Stats total;std::vector<Stats> per;
        for(const auto& root:roots){
            Board x=decode(root.index);need((x&before).none()&&!win(x)&&!win(before),"Root timing");
            need(!x[root.q]&&!before[root.q]&&holes(x,before)==std::set<int>{root.q},"Unique forced root reply");
            Board o=before;o.set(root.q);Stats s=walk(root.node,0,x,o,nodes,seen);per.push_back(s);
            total.nodes+=s.nodes;total.callbacks+=s.callbacks;total.pure+=s.pure;total.owin+=s.owin;total.max_depth=std::max(total.max_depth,s.max_depth);
        }
        need(std::all_of(seen.begin(),seen.end(),[](bool x){return x;}),"Unreachable extra nodes");
        need(total.nodes==28&&total.callbacks==3104&&total.pure==2886&&total.owin==216&&total.max_depth==2,"Whole literal-domain census");
        std::cout<<"{\"format\":\"FORCED-H7-FINITE-NATIVE-V1\",\"root_count\":26,\"lines\":109,\"finite_nodes\":"<<total.nodes
            <<",\"callbacks\":"<<total.callbacks<<",\"terminals\":"<<total.pure+total.owin<<",\"pure_terminals\":"<<total.pure
            <<",\"OWIN_terminals\":"<<total.owin<<",\"max_remaining\":"<<total.max_depth<<",\"fresh_actual_matchings\":"<<total.pure
            <<",\"all_actual_X_moves_nonwinning\":true,\"all_OWIN_leaves_actual\":true,\"saved_matching_truth_used\":false,\"local_games_checked\":false,\"roots\":[";
        for(int i=0;i<nr;++i){if(i)std::cout<<",";const auto& s=per[i];
            std::cout<<"{\"index\":"<<roots[i].index<<",\"finite_nodes\":"<<s.nodes<<",\"callbacks\":"<<s.callbacks
                <<",\"pure_terminals\":"<<s.pure<<",\"OWIN_terminals\":"<<s.owin<<",\"max_remaining\":"<<s.max_depth<<"}";
        }std::cout<<"]}\n";return 0;
    }catch(const std::exception& error){std::cerr<<error.what()<<"\n";return 1;}
}
