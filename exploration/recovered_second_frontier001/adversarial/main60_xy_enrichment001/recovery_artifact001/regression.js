// Regression of the artifact transport boundary against authenticated relay logs.
// No candidate or certificate execution. eval(source) returns run(receiver, observation, logs, context).
(function run(rx,obs,logs,context) {
"use strict";
const results=[];
function rejected(name,fn){let error=null;try{fn();}catch(e){error=String(e.message);}if(!error)throw Error("mutation accepted: "+name);results.push({name,rejected:true,error});}
function clone(x){return JSON.parse(JSON.stringify(x));}
function changedFirst(edit){
 const list=logs.map(x=>({...x,observed:{...x.observed}})),p=rx.scan(list[0].log,"MAIN60_XY_RELAY").complete.at(-1);
 const h=clone(p.header);edit(h);
 list[0].log="MAIN60_XY_RELAY_BEGIN "+JSON.stringify(h)+"\n"+p.chunks.map((c,i)=>"MAIN60_XY_RELAY_CHUNK "+i+" "+c).join("\n")+"\nMAIN60_XY_RELAY_END "+p.header.payload.sha256+"\n";
 return list;
}
rejected("missing range",()=>rx.assemble(obs,logs.slice(1),context));
rejected("duplicate range index",()=>{const z=logs.map(x=>({...x}));z[1]={...z[0]};rx.assemble(obs,z,context);});
rejected("wrong observed job",()=>{const z=logs.map(x=>({...x,observed:{...x.observed}}));z[0].observed.job++;rx.assemble(obs,z,context);});
rejected("wrong observed source head",()=>{const z=logs.map(x=>({...x,observed:{...x.observed}}));z[0].observed.head="0".repeat(40);rx.assemble(obs,z,context);});
rejected("wrong source run",()=>rx.assemble(obs,changedFirst(h=>h.source_run++),context));
rejected("wrong source artifact",()=>rx.assemble(obs,changedFirst(h=>h.artifact.id++),context));
rejected("wrong selection hash",()=>rx.assemble(obs,changedFirst(h=>h.selection_sha256="0".repeat(64)),context));
rejected("shifted interval",()=>rx.assemble(obs,changedFirst(h=>h.begin++),context));
rejected("wrong total gzip",()=>rx.assemble(obs,changedFirst(h=>h.full_gzip.sha256="0".repeat(64)),context));
rejected("wrong full JSON",()=>rx.assemble(obs,changedFirst(h=>h.full_json.sha256="0".repeat(64)),context));
rejected("source completion claim",()=>rx.assemble(obs,changedFirst(h=>h.complete_source=true),context));
rejected("artifact relabelled stdout",()=>rx.assemble(obs,changedFirst(h=>h.original_stdout_reconstruction=true),context));
rejected("wrong payload hash",()=>rx.assemble(obs,changedFirst(h=>h.payload.sha256="0".repeat(64)),context));
rejected("wrong chunk count",()=>rx.assemble(obs,changedFirst(h=>h.chunks++),context));
rejected("truncated END",()=>{const z=logs.map(x=>({...x}));z[0].log=z[0].log.replace(/MAIN60_XY_RELAY_END [a-f0-9]{64}/,"INTERRUPTED");rx.assemble(obs,z,context);});
rejected("duplicate chunk order",()=>{const z=logs.map(x=>({...x}));z[0].log=z[0].log.replace("MAIN60_XY_RELAY_CHUNK 1 ","MAIN60_XY_RELAY_CHUNK 0 ");rx.assemble(obs,z,context);});
return {format:"MAIN60-XY-ARTIFACT-TRANSPORT-REGRESSION-V1",negative_cases:results.length,results,actual_complete_range_partition_previously_checked:true,native_execution:false,certificate_replay:false};
})
