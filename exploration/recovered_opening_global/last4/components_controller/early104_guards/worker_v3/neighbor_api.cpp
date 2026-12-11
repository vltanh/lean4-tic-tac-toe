// Discovery only. Every useful resulting full allocation receives public admission.
#include "engine/native_finder.cpp"
extern "C" int guard_local_valid(void* raw,std::uint32_t mask,std::uint32_t o,int milliseconds){
 if(!raw||mask>FULL||o>FULL||(mask&o)||milliseconds<1)return -1;
 auto& f=*static_cast<Finder*>(raw);f.deadline=Clock::now()+std::chrono::milliseconds(milliseconds);f.local_calls=0;
 Edges live;for(Mask e:f.planar)if(!(e&o))live.push_back(e);
 try{return f.valid(mask,live)?1:0;}catch(const Budget&){return 2;}catch(...){return -1;}
}
