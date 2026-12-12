// Compact runtime lookup: fresh actual matching over the bound original rows.
#include "rows.hpp"
#include <memory>

static thread_local std::string last_error;

struct SourceLookup {
    struct CompactRow {
        Bits local;
        std::array<std::uint32_t,5> masks;
        unsigned char reply,axis;
    };
    DegreeFiveGeometry geometry;
    std::vector<CompactRow> records;
    std::array<std::vector<std::uint32_t>,125> by_reply;
    std::array<std::vector<Bits>,375> crossing;
    explicit SourceLookup(const char* filename) {
        DegreeFivePool pool(filename,geometry);
        records.reserve(pool.rows);
        while(pool.consumed<pool.rows) {
            auto record=pool.next();
            by_reply[record.reply].push_back(std::uint32_t(records.size()));
            records.push_back({record.row.local,record.masks,static_cast<unsigned char>(record.reply),static_cast<unsigned char>(record.axis)});
        }
        pool.finish();
        for(int q=0;q<125;++q)if(!by_reply[q].empty())for(int axis=0;axis<3;++axis) {
            const Bits final_o=geometry.before|bit(q);
            for(const auto& line:geometry.lines)if(!(line.mask&final_o)) {
                auto layer=[&](int p){return axis==0?p/25:axis==1?p/5%5:p%5;};
                bool planar=true;for(int p:line.cells)if(layer(p)!=layer(line.cells[0]))planar=false;
                if(!planar)crossing[3*q+axis].push_back(line.mask&~(geometry.base|final_o));
            }
        }
    }
    bool query(Bits x, std::uint32_t* output) const {
        require(count(x)==8 && (x&geometry.base)==geometry.base && !(x&geometry.before),"Outside source frame");
        require(!won(x,geometry.lines),"Winning X root is excluded");
        Bits holes=0;
        for(const auto& line:geometry.lines)
            if(!(line.mask&geometry.before) && count(line.mask&x)==4) holes|=line.mask&~x;
        require(count(holes)<=1,"Double four is excluded");
        Matching matching;
        Row actual;
        auto attempt=[&](std::uint32_t i) {
            const auto& record=records[i];
            if(x&(bit(record.reply)|record.local))return false;
            actual.crossing.clear();
            for(Bits line:crossing[3*record.reply+record.axis])actual.crossing.push_back(line&~record.local);
            if(!matching.check(actual,x&~geometry.base))return false;
            output[0]=i;output[1]=record.reply;output[2]=record.axis;
            for(int j=0;j<5;++j)output[3+j]=record.masks[j];
            return true;
        };
        if(holes) {
            for(auto i:by_reply[first(holes)])if(attempt(i))return true;
        } else {
            for(std::uint32_t i=0;i<records.size();++i)if(attempt(i))return true;
        }
        return false;
    }
};

extern "C" {
const char* generic_left_error() {return last_error.c_str();}
void* generic_left_new(const char* filename) {
    try {last_error.clear();return new SourceLookup(filename);}
    catch(const std::exception& e){last_error=e.what();return nullptr;}
}
void generic_left_delete(void* handle) {delete static_cast<SourceLookup*>(handle);}
std::uint64_t generic_left_rows(void* handle) {return static_cast<SourceLookup*>(handle)->records.size();}
int generic_left_query(void* handle,std::uint64_t lo,std::uint64_t hi,std::uint32_t* output) {
    try {
        require(handle && output,"Null lookup argument");last_error.clear();
        return static_cast<SourceLookup*>(handle)->query(Bits(lo)|(Bits(hi)<<64),output)?1:0;
    } catch(const std::exception& e){last_error=e.what();return -1;}
}
}
