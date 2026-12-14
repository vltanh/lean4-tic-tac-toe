function packExceptionalAdaptive4Fixture(f,u,gzip){
"use strict";const members={};
for(const[n,v]of Object.entries(f.data)){const b=u.bytes(u.encoded(v));members[n]={...u.rawMeta(b),base64:u.b64encode(b)};}
for(const[n,v]of Object.entries(f.logs)){const b=u.bytes(v);members[n]={...u.rawMeta(b),base64:u.b64encode(b)};}
const bundle={format:"COMPANION-DISCOVERY-BUNDLE-V1",candidate_only:true,complete_source:false,ordinary_opening_complete:false,output:f.binding.output,source:f.data["source.json"],members,member_bytes:Object.values(members).reduce((n,p)=>n+p.bytes,0),skipped_files:f.skipped_files,all_children_stopped:f.data["driver_report.json"].processes.every(p=>p.all_children_stopped)};
const raw=u.bytes(u.encoded(bundle));u.ok(raw.length<=4*1048576,"Bounded synthetic exceptional bundle");const compressed=gzip(raw),gp=u.rawMeta(compressed),header={format:"COMPANION-DISCOVERY-LOG-V1",candidate_only:true,complete_source:false,gzip:gp,raw:u.rawMeta(raw),members:Object.keys(members).length,member_bytes:bundle.member_bytes,skipped_files:bundle.skipped_files,chunk_characters:8192},base64=u.b64encode(compressed);
let log="COMPANION_DISCOVERY_BEGIN "+u.encoded(header).trimEnd()+"\n";for(let i=0;i<Math.ceil(base64.length/8192);i++)log+="COMPANION_DISCOVERY_CHUNK "+i+" "+base64.slice(8192*i,8192*(i+1))+"\n";log+="COMPANION_DISCOVERY_END "+gp.sha256+"\n";
return{log,bundle,header,synthetic_only:true,production_execution:false};
}
