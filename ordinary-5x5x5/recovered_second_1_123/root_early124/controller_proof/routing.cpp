// Independent ordinary move-order census; no discovery library or table input.
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <string>
#include <tuple>
#include <vector>

using Bits = unsigned __int128;
const Bits BOARD = (Bits(1) << 125) - 1;
Bits bit(int p) { return Bits(1) << p; }
Bits cells(std::initializer_list<int> values) {
    Bits result = 0;
    for (int p : values) result |= bit(p);
    return result;
}
int size(Bits a) { return __builtin_popcountll(uint64_t(a)) + __builtin_popcountll(uint64_t(a >> 64)); }
int first(Bits a) {
    if (!a) throw std::runtime_error("Empty set");
    return uint64_t(a) ? __builtin_ctzll(uint64_t(a)) : 64 + __builtin_ctzll(uint64_t(a >> 64));
}
std::vector<int> list(Bits a) {
    std::vector<int> result;
    while (a) { int p = first(a); result.push_back(p); a &= a - 1; }
    return result;
}
void need(bool value, const std::string &message) {
    if (!value) throw std::runtime_error(message);
}
std::vector<Bits> lines;
bool won(Bits x) {
    for (Bits e : lines) if ((e & x) == e) return true;
    return false;
}
Bits holes(Bits x, Bits o) {
    Bits result = 0;
    for (Bits e : lines) if (!(e & o) && size(e & x) == 4) result |= e & ~x;
    return result;
}
int live_max(Bits x, Bits o) {
    int result = 0;
    for (Bits e : lines) if (!(e & o)) result = std::max(result, size(e & x));
    return result;
}
void active(Bits x, Bits o) {
    need(!(x & o) && !won(x) && !won(o), "Illegal or terminal ordinary state");
}
Bits image(Bits x, bool normal) {
    const int sigma[] = {0, 3, 2, 1, 4};
    Bits result = 0;
    for (int p : list(x)) {
        int q = normal ? 25*sigma[p/25] + 5*sigma[p/5%5] + 4-sigma[p%5]
                       : 25*(p/5%5) + 5*(p/25) + p%5;
        result |= bit(q);
    }
    return result;
}

const Bits B = cells({1,123,124}), O3 = cells({0,31,62});
const Bits O4 = O3 | bit(120), O5 = O4 | bit(4), N6 = O5 | bit(91);
const Bits A = B | bit(33), Q = N6 | bit(93), C = B | cells({91,93}), D = B | bit(4);
struct Frame { Bits base, before; };
std::map<std::string,Frame> frames = {
    {"first_h3_collision",{cells({1,33,63,91,93,123,124}),cells({0,3,4,31,62,120})}},
    {"late93", {A|bit(93), N6}},
    {"early91_main", {B|bit(91), O5|bit(93)}},
    {"early4_main", {D, O4|cells({64,91})}},
    {"early4_91", {D|bit(91), O4|cells({64,93})}},
    {"early4_64", {D|bit(64), O4|cells({34,93})}},
    {"early91_axis_main", {C, O5|cells({63,92})}},
    {"early91_axis92", {C|bit(92), O5|cells({63,90})}},
    {"early91_axis9290", {C|cells({92,90}), O5|cells({63,94})}},
    {"early91_axis63", {C|bit(63), O5|cells({33,92})}},
    {"early91_axis6392", {C|cells({63,92}), O5|cells({33,90})}},
    {"early4_9193_axis", {D|cells({91,93}), O4|cells({64,63,92})}},
    {"early4_9193_axis92", {D|cells({91,92,93}), O4|cells({64,63,90})}},
    {"early4_64_93_h8", {D|cells({64,93}), O4|cells({34,91,104})}},
};
std::map<std::string,std::set<Bits>> arrivals;
std::map<std::string,uint64_t> counts;
void frame(const std::string &label, Bits x, Bits o, bool leaf=false) {
    const auto &f = frames.at(label);
    active(x,o);
    need(o == f.before && (x & f.base) == f.base, "Frame binding mismatch: " + label);
    need(size(x) == size(o) + int(leaf), "Frame move-count mismatch: " + label);
    if (!leaf) need(!holes(x,o), "Unblocked four before a table's next X move");
    arrivals[label].insert(x);
}
std::set<std::pair<Bits,int>> block_roots(Bits base, Bits before, int n, bool late) {
    std::set<std::pair<Bits,int>> result;
    for (Bits e : lines) {
        if (e & before || (late && (e & bit(93)))) continue;
        for (int h : list(e & ~base)) {
            Bits x = base | (e & ~bit(h));
            if (size(x) != n) continue;
            need(holes(x,before) == bit(h), "Nonunique guard hole");
            need(live_max(x,before|bit(h)) <= 3, "Guard does not clear later fours");
            if (!late && h!=3 && h!=33 && h!=63 && h!=93) need(!(e & cells({33,91,93})), "Early guard touches counter");
            result.emplace(x,h);
        }
    }
    return result;
}

int main(int argc, char **argv) try {
    need(argc == 2, "Usage: routing REPORT.json");
    std::set<Bits> unique;
    for (int dx=-1;dx<=1;++dx) for (int dy=-1;dy<=1;++dy) for (int dz=-1;dz<=1;++dz) {
        int first_nonzero = dx ? dx : dy ? dy : dz;
        if (first_nonzero <= 0) continue;
        for (int x=0;x<5;++x) for (int y=0;y<5;++y) for (int z=0;z<5;++z) {
            if (x+4*dx<0 || x+4*dx>4 || y+4*dy<0 || y+4*dy>4 || z+4*dz<0 || z+4*dz>4) continue;
            Bits e=0;
            for (int t=0;t<5;++t) e |= bit(25*(x+t*dx)+5*(y+t*dy)+z+t*dz);
            unique.insert(e);
        }
    }
    lines.assign(unique.begin(),unique.end());
    need(lines.size()==109,"Wrong line count");
    for (size_t i=0;i<lines.size();++i) for (size_t j=0;j<i;++j)
        need(size(lines[i]&lines[j])<=1,"Multiple line intersection");
    for (Bits e:lines) for (bool normal:{false,true})
        need(unique.count(image(e,normal)),"Invalid symmetry");
    need(image(cells({1,93,120,123}),true)==A,"Normal fixed-X transport");
    need(image(cells({0,4,31,33,62,91,124}),true)==Q,"Normal O transport");
    need(live_max(B,O4)==1 && live_max(A,Q)==1,"Required independence");
    for (const auto &[name,f]:frames) {
        int degree=size(f.before)+1-size(f.base);
        active(f.base,f.before);
        need(degree>=0 && degree<=3,"Frame degree: "+name);
        if(name!="late93")need(live_max(f.base,f.before)+degree<5,"Unexpected frame winning exclusion: "+name);
    }
    const auto first_blocks=block_roots(B,O5,6,false), late_blocks=block_roots(A,N6,7,true);
    need(first_blocks.size()==36 && late_blocks.size()==48,"Wrong guard counts");
    std::set<std::pair<Bits,int>> reached_first;
    std::set<std::tuple<Bits,Bits,int>> carriers;
    auto variables=list(BOARD & ~(B|O4));
    need(variables.size()==118,"Wrong initial root domain");
    counts["initial_x4_roots"]=variables.size();
    for (size_t i=0;i<variables.size();++i) for (size_t j=0;j<i;++j) {
        Bits x5=B|bit(variables[i])|bit(variables[j]);
        active(x5,O4); need(live_max(x5,O4)<=3,"X5 has an early four");
        int q5 = (x5&bit(4)) ? ((x5&bit(64)) ? 34 : 64) : 4;
        need(!(bit(q5)&(x5|O4)),"Illegal O5");
        Bits o5=O4|bit(q5); active(x5,o5);
        need(!holes(x5,o5),"O5 leaves an immediate X6 win");
        ++counts["unordered_x5_roots"];
        for (int p:list(BOARD & ~(x5|o5))) {
            Bits x6=x5|bit(p); active(x6,o5);
            ++counts["x5_x6_histories"];
            if (q5==4) {
                Bits hs=holes(x6,o5);
                need(size(hs)<=1,"X6 double four");
                if (hs) {
                    int h=first(hs);
                    need(first_blocks.count({x6,h}),"Unknown first guard");
                    reached_first.emplace(x6,h);
                } else if (!(x6&bit(91))) {
                    active(x6,N6); need(!holes(x6,N6),"Normal O6 leaves a four");
                    need((x6&bit(33)) || won(N6|bit(33)),"Missing counter");
                    ++counts["normal_o6_histories"];
                } else if (!(x6&bit(93))) frame("early91_main",x6,o5|bit(93));
                else {
                    int q6=(x6&bit(63))?33:63;
                    Bits o6=o5|bit(q6); active(x6,o6);
                    need(!holes(x6,o6),"Early91 O6 leaves a four");
                    carriers.emplace(x6,o6,q6==63?0:1);
                }
            } else if (q5==64) {
                need(!holes(x6,o5),"Early4 X6 has a four");
                if (!(x6&bit(91))) frame("early4_main",x6,o5|bit(91));
                else if (!(x6&bit(93))) frame("early4_91",x6,o5|bit(93));
                else {
                    need(x6==(D|cells({91,93})),"Wrong double endpoint root");
                    carriers.emplace(x6,o5|bit(63),2);
                }
            } else {
                need(q5==34 && (x5&(D|bit(64)))==(D|bit(64)),"Wrong early64 route");
                if (!(x6&bit(93))) frame("early4_64",x6,o5|bit(93));
                else {
                    need(x6==(D|cells({64,93})),"Wrong early64/93 collision");
                    carriers.emplace(x6,o5|bit(91),3);
                }
            }
        }
    }
    need(counts["unordered_x5_roots"]==6903 && counts["x5_x6_histories"]==793845,
         "Incomplete predecessor histories");
    need(reached_first==first_blocks,"First-guard domain is not exact");
    for (const auto &[x6,o6,mode]:carriers) {
        active(x6,o6); need(!holes(x6,o6),"Carrier root has an early X win");
        for (int p:list(BOARD & ~(x6|o6))) {
            Bits x7=x6|bit(p); active(x7,o6);
            ++counts["carrier_x7_continuations"];
            if (mode==0) {
                int q=!(x7&bit(92))?92:!(x7&bit(90))?90:94;
                std::string label=q==92?"early91_axis_main":q==90?"early91_axis92":"early91_axis9290";
                need(!(bit(q)&(x7|o6)),"Illegal carrier block");
                frame(label,x7,o6|bit(q));
            } else if (mode==1 || mode==2) {
                int q=!(x7&bit(92))?92:90;
                std::string label=mode==1?(q==92?"early91_axis63":"early91_axis6392"):
                                             (q==92?"early4_9193_axis":"early4_9193_axis92");
                need(!(bit(q)&(x7|o6)),"Illegal collision block");
                frame(label,x7,o6|bit(q));
            } else {
                need(mode==3,"Invalid carrier mode");
                int q=!(x7&bit(104))?104:24;
                need(!(bit(q)&(x7|o6)),"No free normalization corner");
                Bits oo=o6|bit(q);
                if (q==24) { x7=image(x7,false); oo=image(oo,false); }
                frame("early4_64_93_h8",x7,oo);
            }
        }
    }
    auto seven_variables=list(BOARD & ~(A|N6));
    for (size_t i=0;i<seven_variables.size();++i) for (size_t j=0;j<i;++j) for (size_t k=0;k<j;++k) {
        Bits x7=A|bit(seven_variables[i])|bit(seven_variables[j])|bit(seven_variables[k]);
        ++counts["normal_x7_roots"];
        if(won(x7)){
            need(x7==(A|cells({3,63,93})),"Exact normal genuine win");
            ++counts["normal_unreachable_X_wins"];
            for(int erased:list(x7&~B)){
                const Bits prior=x7&~bit(erased);
                need(size(prior)==6 && holes(prior,O5)==bit(erased) && erased!=91,"Winning arrival has an unblocked predecessor");
                need(first_blocks.count({prior,erased}),"Winning predecessor missing forced route");
                ++counts["winning_predecessors_prevented"];
            }
            continue;
        }
        active(x7,N6); ++counts["normal_nonwinning_x7_roots"];
        Bits hs=holes(x7,N6); need(size(hs)<=1,"Normal X7 double four");
        if (hs) ++counts["normal_x7_fours"];
        if (x7&bit(93)) { frame("late93",x7,N6,true); continue; }
        if (!hs || hs==bit(93)) {
            active(x7,Q); need(!holes(x7,Q),"Default O7 leaves a win at X8");
            ++counts["normal_default93"];
            continue;
        }
        int h=first(hs);
        need(late_blocks.count({x7,h}),"Unknown late outside block");
        Bits actual=N6|bit(h); active(x7,actual);
        for (int p:list(BOARD & ~(x7|actual))) {
            Bits x8=x7|bit(p); active(x8,actual);
            if (p==93) ++counts["late_collision_bindings"];
            else {
                need(!(x8&Q) && holes(x8,Q)==bit(h),"Invalid normal forced reply");
                need((actual|bit(93))==(Q|bit(h)),"Late final-O mismatch");
                ++counts["late_normal_retimings"];
            }
        }
    }
    need(counts["normal_x7_roots"]==246905 && counts["normal_x7_fours"]==384 && counts["normal_unreachable_X_wins"]==1 && counts["winning_predecessors_prevented"]==4,
         "Wrong normal seven domain");
    for (const auto &[x6,h]:first_blocks) {
        Bits o6=O5|bit(h);
        for (int p:list(BOARD & ~(x6|o6))) {
            Bits x7=x6|bit(p); active(x7,o6);
            ++counts["first_guard_x7_continuations"];
            if(h==3 || h==33 || h==63 || h==93){
                if(p!=91){
                    if(h==33){need(won(o6|bit(91)),"New carrier immediate win");++counts["carrier_first_O7_wins"];}
                    else if(h==93){
                        need((o6|bit(91))==Q,"Carrier h93 final O");
                        active(x7,Q);need((x7&A)==A&&!holes(x7,Q),"Carrier normal wait");
                        ++counts["carrier_first_normal_waits"];
                    }else{
                        frame("late93",x7,N6,true);need(holes(x7,N6)==bit(h),"Carrier late93 forced reply");
                        need((o6|bit(91))==(N6|bit(h)),"Carrier late93 final O exchange");
                        ++counts["carrier_first_late93_retimings"];
                    }
                }else if(h==93){frame("early91_main",x7,o6,true);++counts["carrier_first_inner_adoptions"];}
                else if(h==3){frame("first_h3_collision",x7,o6,true);++counts["carrier_first_literal_adoptions"];}
                else{
                    const std::string name=h==63?"early91_axis_main":"early91_axis63";
                    frame(name,x7,o6|bit(92));++counts["carrier_first_axis_waits"];
                }
                continue;
            }
            if (p==91) {
                frame("early91_main",x7,O5|bit(93),true);
                need(holes(x7,O5|bit(93))==bit(h),"Wrong first-guard H7 forced reply");
                need((o6|bit(93))==(O5|cells({93,h})),"First-guard final-O mismatch");
                ++counts["first_guard_h7_retimings"];
                continue;
            }
            Bits o7=o6|bit(91); active(x7,o7);
            need(!holes(x7,o7),"First guard leaves a win at X8");
            if (p==33) {
                need(late_blocks.count({x7,h}),"First guard does not reach late domain");
                ++counts["first_guard_late_routes"];
                continue;
            }
            need(!(x7&bit(33)) && won(o7|bit(33)),"First-guard counter missing");
            Bits x8=x7|bit(33); active(x8,o7);
            if (p==93) {
                need(late_blocks.count({x6|bit(33),h}),"Wrong first-guard collision");
                ++counts["first_guard_collision_bindings"];
            } else {
                need(!(x8&Q) && holes(x8,Q)==bit(h),"First-guard normal binding failed");
                need((o7|bit(93))==(Q|bit(h)),"First-guard normal final-O mismatch");
                ++counts["first_guard_normal_retimings"];
            }
        }
    }
    need(counts["first_guard_x7_continuations"]==4068 && counts["late_collision_bindings"]==48,
         "Incomplete delayed continuations");
    counts["ordered_x4_x5_x6_histories"]=2*counts["x5_x6_histories"];
    counts["first_guard_roots"]=first_blocks.size(); counts["late_guard_roots"]=late_blocks.size();
    std::ofstream out(argv[1]); need(bool(out),"Cannot open report");
    out << "{\n"; bool comma=false;
    for (const auto &[name,count]:counts) { if(comma)out<<",\n"; comma=true;out<<'"'<<name<<"\":"<<count; }
    out << ",\n\"frame_arrivals\":{"; comma=false;
    for (const auto &[name,states]:arrivals) { if(comma)out<<',';comma=true;out<<'"'<<name<<"\":"<<states.size(); }
    out << "}}\n";
    std::cout << "VERIFIED 118 conditional X4 roots, all 1587690 ordered X4/X5/X6 histories, "
                 "246904 nonwinning normal X7 roots, and every delayed binding.\n";
    return 0;
} catch(const std::exception &error) {
    std::cerr << "FAIL: " << error.what() << '\n'; return 1;
}
