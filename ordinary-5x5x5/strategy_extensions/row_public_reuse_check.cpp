// Exact occupied-set and published-token binding for the row-cut extension.
// Local games and every original source-table entry are replayed separately
// by the Python wrapper. This program never accepts a source outcome flag.
#define main row_public_unused_bulk_main
#include "../bulk_verify/check.cpp"
#undef main
#include <filesystem>
#include <functional>
#include <map>

static const Bits BOARD125 = (Bits(1) << 125)-1;
static Bits set(std::initializer_list<int> ps) { Bits r=0; for(int p:ps)r|=bit(p);return r; }
static const Bits K=set({4,33,62,91}), O5=K|bit(0), F=set({1,57,120,124});
static const Bits FULL_ROW=set({1,120,121,122,123,124});
static std::vector<Line> geometry_lines;
static std::array<std::array<std::uint64_t,5>,126> combinations{};
static bool geometry_only=false;
static std::uint64_t bindings=0, guard_bindings=0, late_bindings=0;
static std::map<std::string,std::uint64_t> routes, used_tables;

static Bits source_base(int axis) {
    require(axis==121||axis==122||axis==123,"Invalid row block");
    return F|(axis!=122?bit(122):0)|(axis==123?bit(121):0);
}
static int free_choice(Bits x,Bits o,std::initializer_list<int> candidates) {
    for(int p:candidates)if(!((x|o)&bit(p)))return p;
    throw std::runtime_error("No legal scheduled reply");
}
struct Threat { int line=-1,hole=-1; };
static Threat threat(Bits x,Bits o) {
    Threat result;
    for(int i=0;i<109;i++) {
        Bits line=geometry_lines[i].mask;
        if(line&o)continue;
        int n=count(line&x);
        require(n<5,"X has already won before a reply");
        if(n==4) {require(result.line<0,"Two live X fours");result={i,first(line&~x)};}
    }
    return result;
}
static int max_live(Bits x,Bits o) {
    int result=0;for(const auto&l:geometry_lines)if(!(l.mask&o))result=std::max(result,count(l.mask&x));return result;
}
static void subsets(Bits available,int degree,const std::function<void(Bits)>& visit) {
    std::vector<int> cells;while(available){int p=first(available);available&=available-1;cells.push_back(p);}
    std::function<void(int,int,Bits)> go=[&](int start,int left,Bits chosen){
        if(!left){visit(chosen);return;}
        for(int i=start;i+left<=int(cells.size());i++)go(i+1,left-1,chosen|bit(cells[i]));
    };go(0,degree,0);
}

struct BoundTable {
    Bits x=0,o=0; int degree=0;
    std::array<int,125> rank{};
    std::vector<Bits> finals;
    std::vector<std::uint32_t> coverage;
    explicit BoundTable(const std::filesystem::path& text,const std::filesystem::path& binary) {
        rank.fill(-1);std::ifstream input(text);require(bool(input),"Missing normalized source table");
        std::string format;input>>format;require(format=="FIVECUBE-BULK-V1","Wrong source format");
        degree=int(integer(input,4));int nx=int(integer(input,125)),no=int(integer(input,125));
        int nv=int(integer(input,125));auto nr=integer(input,0xfffffffeU);
        require(degree>=1&&nx+degree==no+1,"Invalid source turn counts");
        x=read_cells(input,nx);o=read_cells(input,no);
        require(!(x&o),"Overlapping source occupied sets");
        std::vector<int> variables;Bits all=read_cells(input,nv,&variables);
        require(all==(BOARD125&~(x|o)),"Source omits a variable cell");
        for(int i=0;i<nv;i++)rank[variables[i]]=i;
        for(std::uint64_t i=0;i<nr;i++) {
            int n=int(integer(input,125));Bits final=read_cells(input,n);
            require(n==no+1&&(final&o)==o&&!(final&x),"Invalid source reply");
            integer(input,2);for(int k=0;k<5;k++)integer(input,(1U<<25)-1);
            finals.push_back(final);
        }
        input>>std::ws;require(input.eof(),"Trailing normalized source fields");
        const auto total=combinations[nv][degree];
        std::ifstream values(binary,std::ios::binary|std::ios::ate);
        require(bool(values)&&values.tellg()==std::streamoff(4*total),"Wrong source coverage length");
        values.seekg(0);coverage.resize(total);
        for(auto&token:coverage){unsigned char b[4];require(bool(values.read(reinterpret_cast<char*>(b),4)),"Short coverage");
            token=std::uint32_t(b[0])|(std::uint32_t(b[1])<<8)|(std::uint32_t(b[2])<<16)|(std::uint32_t(b[3])<<24);}
    }
    std::uint64_t index(Bits actual_x,Bits actual_o)const {
        require(actual_o==o&&(actual_x&x)==x&&!(actual_x&actual_o),"Source occupied-set mismatch");
        Bits extra=actual_x&~x;require(count(extra)==degree&&count(actual_x)==count(o)+1,"Source degree mismatch");
        std::uint64_t result=0;int k=1;
        while(extra){int p=first(extra);extra&=extra-1;require(rank[p]>=0,"Unknown variable");result+=combinations[rank[p]][k++];}
        require(result<coverage.size(),"Source colex out of range");return result;
    }
    int direct(Bits actual_x,Bits actual_o)const {
        auto i=index(actual_x,actual_o);auto token=coverage[i];
        require(token>=1&&token<=finals.size(),"Missing, deferred or winning source token on actual branch");
        Bits final=finals[token-1];require(!(final&actual_x),"Source reply is already X");
        require((final&actual_o)==actual_o&&count(final^actual_o)==1,"Source O set mismatch");
        bindings++;return first(final&~actual_o);
    }
};
static std::map<std::string,BoundTable> tables;
struct Late { int reply;std::string child; };
static std::map<std::pair<std::string,std::uint64_t>,Late> later;
struct Guard { Bits x,o;int reply; };
static std::map<std::pair<Bits,int>,Guard> guards;

static BoundTable& table(const std::string& name) {
    auto i=tables.find(name);require(i!=tables.end(),"Unknown source table: "+name);return i->second;
}
static int bind_response(const std::string& name,Bits x,Bits o) {
    used_tables[name]++;return table(name).direct(x,o);
}
static std::string normal(int axis){return "body124-"+std::to_string(axis)+"-default31";}
static std::string collision(int axis,int q){return "body124-collision-"+std::to_string(axis)+"-"+std::to_string(q);}
struct Plan { int reply,kind,line;std::string source; };
static Plan plan(int axis,Bits x) {
    Bits o=O5|bit(axis),base=source_base(axis);
    require(count(x)==7&&(x&base)==base&&!(x&o),"Wrong canonical cut");
    auto f=threat(x,o);
    if(x&bit(31)) {
        int q=free_choice(x,o,{83,5,109});require(f.line<0||f.hole==q,"Collision misses current four");
        if(axis==122&&q==5)return {q,3,-1,""};
        return {q,1,-1,collision(axis,q)};
    }
    if(f.line>=0&&f.hole!=31) {
        Bits l=geometry_lines[f.line].mask;
        require(axis==122&&count(l&F)==1&&!(l&bit(31)),"Unlisted outside guard");
        require(x==(F|(l&~F&~bit(f.hole))),"Incorrect outside-four root");
        return {f.hole,2,f.line,""};
    }
    return {31,0,-1,normal(axis)};
}

static void canonical(int axis,Bits x7) {
    Bits o6=O5|bit(axis);auto p=plan(axis,x7);Bits o7=o6|bit(p.reply);
    require(!((x7|o6)&bit(p.reply))&&!won(o7,geometry_lines),"Illegal/terminal prefix reply");
    require(max_live(x7,o7)<=3,"X could win at X8 before source reply");
    routes["axis"+std::to_string(axis)+"-kind"+std::to_string(p.kind)]++;
    if(geometry_only)return;
    if(p.kind==3) {
        require(o7==(O5|set({122,5}))&&(x7&(F|set({31,83})))==(F|set({31,83})),"Wrong ninth-round prefix");
        require(max_live(F|set({31,83}),o7)<=1,"Corner live base is not independent");
        for(Bits a=BOARD125&~(x7|o7);a;a&=a-1) {
            Bits x8=x7|bit(first(a));int q8=free_choice(x8,o7,{24,100,104});Bits o8=o7|bit(q8);
            require(max_live(x8,o8)<=3,"Corner permits an earlier X win");
            std::string name="collision9-122-5-"+std::to_string(q8);
            for(Bits b=BOARD125&~(x8|o8);b;b&=b-1)bind_response(name,x8|bit(first(b)),o8);
        }
        return;
    }
    if(p.kind==2) {
        require(max_live(x7,o7)<=2,"Outside block leaves another dangerous line");
        for(Bits a=BOARD125&~(x7|o7);a;a&=a-1) {
            int xp=first(a);Bits x8=x7|bit(xp);
            if(xp==31) {
                auto it=guards.find({geometry_lines[p.line].mask,p.reply});require(it!=guards.end(),"Missing literal guard");
                const auto&g=it->second;require(g.x==x8&&g.o==o7&&!((x8|o7)&bit(g.reply)),"Literal guard binding mismatch");
                guard_bindings++;
            } else {
                Bits virtual_o=o6|bit(31);int q=bind_response(normal(axis),x8,virtual_o);
                require(q==p.reply&&(virtual_o|bit(q))==(o7|bit(31)),"Wrong forced O8 under commutation");
            }
        }
        return;
    }
    for(Bits a=BOARD125&~(x7|o7);a;a&=a-1)bind_response(p.source,x7|bit(first(a)),o7);
}

static void row_cut(int hole,Bits x7) {
    Bits base=FULL_ROW&~bit(hole),o6=O5|bit(hole);
    require(count(x7)==7&&(x7&base)==base&&!(x7&o6),"Wrong row-top source cut");
    require(max_live(base,K|bit(hole))<=1,"Row-top source is not independent");
    int q=free_choice(x7,o6,{31,24,100});Bits o7=o6|bit(q);
    std::string label=q==31?"main":q==24?"b":"bc";
    routes["row"+std::to_string(hole)+"-"+label]++;
    if(geometry_only)return;
    const std::string name="row-"+std::to_string(hole)+"-"+label;
    auto&t=table(name);
    for(Bits a=BOARD125&~(x7|o7);a;a&=a-1) {
        Bits x8=x7|bit(first(a));auto index=t.index(x8,o7);
        if(t.coverage[index]) {bind_response(name,x8,o7);continue;}
        auto it=later.find({name,index});require(it!=later.end(),"Unbound source deferred entry");
        const auto&book=it->second;Bits o8=o7|bit(book.reply);
        require(!((x8|o7)&bit(book.reply))&&!won(x8,geometry_lines)&&!won(o8,geometry_lines),"Invalid deferred turn");
        require(max_live(x8,o8)<=3,"X could win before the deferred O9 reply");
        auto&child=table(book.child);require(child.x==x8&&child.o==o8&&child.degree==1,"Wrong deferred book root");
        for(Bits b=BOARD125&~(x8|o8);b;b&=b-1) {bind_response(book.child,x8|bit(first(b)),o8);late_bindings++;}
    }
}

static int motion(int kind,int p) {
    int x=p/25,y=p/5%5,z=p%5;
    if(kind&2){const int r[5]={0,3,2,1,4};x=r[x];y=r[y];z=r[z];}
    if(kind&1)std::swap(x,y);return 25*x+5*y+z;
}
static Bits image(int kind,Bits x) {Bits r=0;while(x){int p=first(x);x&=x-1;r|=bit(motion(kind,p));}return r;}
static bool target_predicate(int axis,Bits x) {
    if(axis==121)return (x&bit(122))&&(x&set({123,37,57}));
    if(axis==122)return (x&set({123,37,57}))||((x&bit(3))&&(x&set({67,87})));
    return true;
}
static std::map<int,std::uint64_t> targets;
static void target_census() {
    for(int kind=0;kind<4;kind++) {
        require(image(kind,O5)==O5,"Motion changes shared O5");
        for(int p=0;p<125;p++)require(motion(kind,motion(kind,p))==p,"Motion not involutive");
        for(const auto&l:geometry_lines) {
            Bits moved=image(kind,l.mask);bool found=false;for(const auto&t:geometry_lines)if(t.mask==moved)found=true;
            require(found,"Motion does not preserve all lines");
        }
    }
    for(int axis:{121,122,123}) {
        Bits base=set({1,120,124})|(axis!=121?bit(121):0)|(axis==123?bit(122):0),o=O5|bit(axis);
        std::vector<Bits> witnesses{FULL_ROW&~bit(axis)};
        for(int kind=0;kind<4;kind++)for(int other:{121,122,123})
            if(image(kind,O5|bit(other))==o)witnesses.push_back(image(kind,source_base(other)));
        subsets(BOARD125&~(base|o),7-count(base),[&](Bits extra){
            Bits x=base|extra;bool predicate=target_predicate(axis,x),source=false;
            for(Bits fixed:witnesses)if((x&fixed)==fixed)source=true;
            require(predicate==source,"Target predicate and exact source union differ");
            if(!predicate)return;
            require(threat(x,o).line<0,"Selected row cut unexpectedly has a four");targets[axis]++;
        });
    }
    require(targets[121]==18985&&targets[122]==19204&&targets[123]==6441,"Wrong exact target counts");
}

static void load_sources(const std::filesystem::path& directory) {
    std::ifstream in(directory/"sources.txt");std::string tag;in>>tag;require(tag=="ROW-PUBLIC-SOURCES-V1","Missing source inventory");
    int n=int(integer(in,1000));for(int i=0;i<n;i++) {
        std::string name;in>>name;require(!name.empty()&&!tables.contains(name),"Duplicate source table name");
        tables.emplace(name,BoundTable(directory/(name+".txt"),directory/(name+".coverage")));
    }
    int nl=int(integer(in,1000));for(int i=0;i<nl;i++) {
        std::string name,child;in>>name;auto index=integer(in,10000000);int q=int(integer(in,124));in>>child;
        require(later.emplace(std::make_pair(name,index),Late{q,child}).second,"Duplicate deferred source");
    }
    in>>std::ws;require(in.eof(),"Trailing source inventory data");
    std::ifstream gs(directory/"guards.txt");require(integer(gs,48)==48,"Missing guard list");
    for(int i=0;i<48;i++) {
        Bits line=read_cells(gs,5);int h=int(integer(gs,124));Bits x=read_cells(gs,8),o=read_cells(gs,7);int q=int(integer(gs,124));
        require(guards.emplace(std::make_pair(line,h),Guard{x,o,q}).second,"Duplicate literal guard");
    }
    gs>>std::ws;require(gs.eof(),"Trailing guard data");
}

int main(int argc,char**argv) {
    try {
        require(argc==3||argc==4,"Usage: row_public_reuse_check SOURCE_DIRECTORY REPORT [--geometry-only]");
        geometry_only=argc==4;require(!geometry_only||std::string(argv[3])=="--geometry-only","Unknown option");
        geometry_lines=board_lines();
        for(int n=0;n<=125;n++){combinations[n][0]=1;for(int k=1;k<=4&&k<=n;k++)combinations[n][k]=n?combinations[n-1][k-1]+combinations[n-1][k]:0;}
        if(!geometry_only)load_sources(argv[1]);
        for(int axis:{121,122,123}) {
            Bits base=source_base(axis),o=O5|bit(axis);
            require(max_live(base,o)==1,"Canonical base is not independent");
            subsets(BOARD125&~(base|o),7-count(base),[&](Bits extra){canonical(axis,base|extra);});
            Bits row=FULL_ROW&~bit(axis);
            subsets(BOARD125&~(row|o),2,[&](Bits extra){row_cut(axis,row|extra);});
        }
        require(routes["axis121-kind0"]==6328&&routes["axis121-kind1"]==113,"Wrong pinned121 route count");
        require(routes["axis123-kind0"]==112&&routes["axis123-kind1"]==1,"Wrong pinned123 route count");
        require(routes["axis122-kind0"]==240416&&routes["axis122-kind1"]==6329&&routes["axis122-kind2"]==48&&routes["axis122-kind3"]==112,"Wrong axis122 routes");
        for(int axis:{121,122,123})require(routes["row"+std::to_string(axis)+"-main"]==6328&&routes["row"+std::to_string(axis)+"-b"]==112&&routes["row"+std::to_string(axis)+"-bc"]==1,"Wrong row-source counts");
        target_census();
        if(!geometry_only)require(guard_bindings==48,"Incomplete actual guard bindings");
        std::ofstream report(argv[2]);require(bool(report),"Cannot write report");
        report<<"{\n  \"geometry_only\":"<<(geometry_only?"true":"false")<<",\n  \"source_bindings_checked\":"<<(geometry_only?"false":"true")<<",\n  \"canonical_diagonal_cuts\":253459,\n  \"canonical_row_cuts\":19323,\n  \"target_roots\":{\"121\":18985,\"122\":19204,\"123\":6441},\n  \"total_target_roots\":44630,\n  \"table_response_bindings\":"<<bindings<<",\n  \"literal_guard_bindings\":"<<guard_bindings<<",\n  \"late_ninth_bindings\":"<<late_bindings<<",\n  \"maximum_round\":9,\n  \"routes\":{";
        bool comma=false;for(const auto&[name,n]:routes){if(comma)report<<',';comma=true;report<<'\"'<<name<<"\":"<<n;}report<<"}\n}\n";
        std::cout<<(geometry_only?"GEOMETRY ONLY":"SOURCE BINDING COMPLETE")<<": 44,630 actual row cuts; "<<bindings<<" exact table responses; "<<guard_bindings<<" literal guards; maximum O9."<<std::endl;
        return 0;
    } catch(const std::exception&e) {std::cerr<<"Row reuse verification failed: "<<e.what()<<'\n';return 1;}
}
