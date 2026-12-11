// Candidate discovery only. Final proof must replay source games and matchings.
#define main published_bulk_checker_main
#include "../../../ordinary-5x5x5/bulk_verify/check.cpp"
#undef main
namespace {
const auto lines=board_lines();
const Bits base=bit(0)|bit(1)|bit(91);
const Bits before=bit(4)|bit(20)|bit(33)|bit(43)|bit(62)|bit(104);
std::vector<Bits> roots;
std::vector<std::uint32_t> coverage;
std::vector<int> pending;
Matching matcher;
}
extern "C" {
int small_init(const int* cells,int count) {
 if(count<=0||count>100000)return -1;
 roots.clear();coverage.assign(count,0);pending.clear();
 for(int i=0;i<count;i++) {
  Bits x=0;
  for(int j=0;j<7;j++){int p=cells[7*i+j];if(p<0||p>=125||(x&bit(p)))return -1;x|=bit(p);}
  if((x&base)!=base||(x&before))return -1;
  roots.push_back(x);
 }
 return count;
}
int small_probe(int reply,int axis,const std::uint32_t* masks,int* witness) {
 pending.clear();*witness=-1;
 if(reply<0||reply>=125||((base|before)&bit(reply))||axis<0||axis>2)return -1;
 Row row;row.final_o=before|bit(reply);std::array<int,125> layers{};
 for(int z=0;z<5;z++)if(masks[z]>=(1U<<25))return -1;
 for(int p=0;p<125;p++){
  const int c[3]={p/25,p/5%5,p%5};int local=0;layers[p]=c[axis];
  for(int a=0;a<3;a++)if(a!=axis)local=5*local+c[a];
  if(masks[layers[p]]&(1U<<local))row.local|=bit(p);
 }
 if(row.local&(base|row.final_o))return 0;
 for(const auto& line:lines){
  if(line.mask&row.final_o)continue;bool planar=true;
  for(int p:line.cells)if(layers[p]!=layers[line.cells[0]])planar=false;
  if(!planar)row.crossing.push_back(line.mask&~(base|row.final_o|row.local));
 }
 const auto hall=fivecube_hall::build(row.crossing,4);
 if(!hall.feasible)return 0;
 for(std::size_t i=0;i<roots.size();i++){
  if(coverage[i])continue;
  const Bits x=roots[i],deleted=x&~base;
  if((x&(row.local|row.final_o))||(deleted&hall.mandatory))continue;
  if(hall.supported?hall.accepts(deleted):matcher.check(row,deleted))pending.push_back(i);
 }
 if(!pending.empty())*witness=pending[0];
 return int(pending.size());
}
int small_commit(std::uint32_t token) {
 if(!token)return -1;
 for(int i:pending){if(coverage[i])return -1;coverage[i]=token;}
 const int n=int(pending.size());pending.clear();return n;
}
void small_copy(std::uint32_t* out){std::copy(coverage.begin(),coverage.end(),out);}
std::uint32_t small_get(int i){return i>=0&&i<int(coverage.size())?coverage[i]:0;}
}
