// Independent ordinary-game replay. Reuse only the public verifier's line
// generator, strict integer parser, and exact Hall/matching implementation.
#define main public_bulk_checker_main
#if __has_include("../bulk_verify/check.cpp")
#include "../bulk_verify/check.cpp"
#elif __has_include("../ordinary-5x5x5/bulk_verify/check.cpp")
#include "../ordinary-5x5x5/bulk_verify/check.cpp"
#elif __has_include("../../ordinary-5x5x5/bulk_verify/check.cpp")
#include "../../ordinary-5x5x5/bulk_verify/check.cpp"
#else
#error "Public bulk_verify/check.cpp is required"
#endif
#undef main

struct EndpointLate {
    Bits x=0, o=0;
    bool used=false;
};

static Row endpoint_row(std::istream& input,Bits fixed_x,Bits final_o,
                        const std::vector<Line>& lines){
    Row row;row.final_o=final_o;
    int axis=int(integer(input,2));
    std::array<uint32_t,5> masks{};
    for(auto& m:masks)m=uint32_t(integer(input,(1u<<25)-1));
    for(int p=0;p<125;p++){
        std::array<int,3> xyz{p/25,(p/5)%5,p%5};int layer=xyz[axis],local=0;
        for(int b=0;b<3;b++)if(b!=axis)local=5*local+xyz[b];
        if(masks[layer]>>local&1u)row.local|=bit(p);
    }
    require(!(row.local&(fixed_x|final_o)),"Occupied local support cell");
    for(const auto& line:lines){
        if(line.mask&final_o)continue;
        const int unit=axis==0?25:(axis==1?5:1);
        const int layer=(line.cells[0]/unit)%5;
        bool planar=true;for(int p:line.cells)if((p/unit)%5!=layer)planar=false;
        if(!planar)row.crossing.push_back(line.mask&~(fixed_x|final_o|row.local));
    }
    return row;
}

int main(int argc,char** argv){
    try{
        require(argc==3||argc==4,"Usage: endpoint_check normalized coverage [--allow-partial]");
        const bool allow_partial=argc==4&&std::string(argv[3])=="--allow-partial";
        require(argc!=4||allow_partial,"Unknown option");
        std::ifstream input(argv[1]);require(bool(input),"Cannot open normalized artifact");
        std::string format;require(bool(input>>format)&&format=="FIVECUBE-ENDPOINT-V1","Unknown normalized format");
        const auto lines=board_lines();const Bits board=(Bits(1)<<125)-1;
        const int nx=int(integer(input,125)),no=int(integer(input,125)),nv=int(integer(input,125));
        const auto nr=integer(input,0x7ffffffeu),nn=integer(input,0x7ffffffeu);
        require(nx==4&&no==6&&nv==115,"Incorrect endpoint dimensions");
        Bits base_x=read_cells(input,nx),base_o=read_cells(input,no);
        require(base_x==(bit(1)|bit(4)|bit(57)|bit(93)),"Incorrect fixed X root");
        require(base_o==(bit(0)|bit(31)|bit(33)|bit(62)|bit(91)|bit(124)),"Incorrect fixed O root");
        std::vector<int> variables;
        require(read_cells(input,nv,&variables)==(board&~(base_x|base_o)),"Incomplete variable universe");
        std::vector<Row> rows;rows.reserve(size_t(nr));
        for(uint64_t i=0;i<nr;i++){
            int q=int(integer(input,124));require(!(bit(q)&(base_x|base_o)),"Illegal direct O7 reply");
            rows.push_back(endpoint_row(input,base_x,base_o|bit(q),lines));
        }
        std::vector<EndpointLate> nodes;nodes.reserve(size_t(nn));
        Matching matching;
        uint64_t leaves=0;
        for(uint64_t i=0;i<nn;i++){
            require(integer(input,125)==7,"Late node X count must be seven");
            Bits x=read_cells(input,7);
            require(integer(input,125)==7,"Late node O count must be seven");
            Bits o=read_cells(input,7);
            require((x&base_x)==base_x&&(o&base_o)==base_o&&!(x&o),"Invalid late-node root");
            require(!won(x,lines)&&!won(o,lines),"Terminal late-node root");
            const uint64_t count_moves=integer(input,125);
            require(count_moves==111,"A late node must cover all 111 legal X8 moves");
            Bits seen=0;int previous=-1;
            for(uint64_t j=0;j<count_moves;j++){
                const int b=int(integer(input,124));
                require(b>previous&&!(bit(b)&(x|o)),"Illegal or duplicate X8 move");
                previous=b;seen|=bit(b);const Bits xx=x|bit(b);
                require(!won(xx,lines),"X wins at X8 before O can reply");
                const int p=int(integer(input,124));
                require(!(bit(p)&(xx|o)),"Illegal O8 reply");
                const Bits oo=o|bit(p);
                const int kind=int(integer(input,1));
                if(kind){require(won(oo,lines),"False O-win leaf");}
                else{
                    Row row=endpoint_row(input,x,oo,lines);
                    require(!(row.local&bit(b)),"X8 lies in the local support");
                    require(matching.check(row,bit(b)),"Late leaf has no full transversal matching");
                }
                ++leaves;
            }
            require(seen==(board&~(x|o)),"Missing legal X8 response");
            nodes.push_back({x,o,false});
        }
        std::string trailing;require(!(input>>trailing),"Trailing normalized data");
        std::array<std::array<uint64_t,4>,126> choose{};
        for(int n=0;n<126;n++){choose[n][0]=1;for(int k=1;k<4;k++)choose[n][k]=n&&k<=n?choose[n-1][k-1]+choose[n-1][k]:0;}
        const uint64_t total=choose[nv][3];require(total==246905,"Incorrect total");
        std::ifstream file(argv[2],std::ios::binary);require(bool(file),"Cannot open root coverage");
        std::vector<uint32_t> coverage;coverage.reserve(size_t(total));
        for(uint64_t i=0;i<total;i++){
            std::array<unsigned char,4> bytes{};file.read(reinterpret_cast<char*>(bytes.data()),4);
            require(file.gcount()==4,"Coverage file is truncated");
            coverage.push_back(uint32_t(bytes[0])|(uint32_t(bytes[1])<<8)|(uint32_t(bytes[2])<<16)|(uint32_t(bytes[3])<<24));
        }
        char extra;require(!file.get(extra),"Coverage file has trailing bytes");
        uint64_t checked=0,direct_count=0,late_count=0,holes=0;
        for(int c=2;c<nv;c++)for(int b=1;b<c;b++)for(int a=0;a<b;a++){
            uint64_t code=choose[c][3]+choose[b][2]+a;
            require(code==checked++,"Colex enumeration mismatch");
            Bits variable_x=bit(variables[a])|bit(variables[b])|bit(variables[c]);
            Bits x=base_x|variable_x;
            require(count(x)==7&&!won(x,lines),"Invalid or already-winning X7 position");
            uint32_t token=coverage[code];
            if(!token){require(allow_partial,"Missing endpoint predecessor");++holes;continue;}
            if(token&0x80000000u){
                uint32_t id=token&0x7fffffffu;
                require(id&&id<=nodes.size(),"Invalid late-node ID");auto& node=nodes[id-1];
                require(!node.used&&node.x==x,"Late-node metadata differs from actual predecessor");
                require((node.o&base_o)==base_o&&count(node.o^base_o)==1&&!(node.o&x),"Illegal actual O7 move");
                node.used=true;++late_count;
            }else{
                require(token<=rows.size(),"Invalid direct support ID");const Row& row=rows[token-1];
                require(!(variable_x&(row.final_o|row.local)),"Direct reply or local support overlaps X7");
                require(matching.check(row,variable_x),"Direct H7 leaf has no full transversal matching");
                ++direct_count;
            }
        }
        require(checked==total,"Incomplete predecessor enumeration");
        for(const auto& node:nodes)require(node.used,"Unreferenced late-node data");
        std::cout<<(holes?"PARTIAL REPLAY: ":"COMPLETE REPLAY: ")<<direct_count<<" direct H7 positions, "
                 <<late_count<<" full O7 continuations, "<<leaves<<" H8 leaves; "
                 <<holes<<" explicit unresolved predecessors; maximum round "<<(nodes.empty()?7:8)<<'.'<<std::endl;
        return 0;
    }catch(const std::exception& error){std::cerr<<"Verification failed: "<<error.what()<<std::endl;return 1;}
}
