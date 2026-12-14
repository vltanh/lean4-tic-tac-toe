function screenExceptional91Batch(u,g,local,prepared,state,rowsThisCall){
"use strict";const ok=u.ok,MAX_TOTAL=10000000,MAX_GAME=250000;
ok(prepared.format==="EXCEPTIONAL91-TRANSPLANT-PREPARED-V1"&&prepared.targets.length===113&&prepared.rows.length<=12288,"Prepared bound");ok(Number.isSafeInteger(rowsThisCall)&&rowsThisCall>0&&rowsThisCall<=512,"Chunk bound");
if(state===null)state={format:"EXCEPTIONAL91-TRANSPLANT-SCREEN-STATE-V1",cursor:0,local_cache:{},row_status:[],first_witness:Array(113).fill(0),statistics:{rows_tested:0,rows_local_positive:0,rows_local_false:0,rows_local_unknown:0,local_games:0,local_nodes:0,pairing_shortcuts:0,local_cache_hits:0,crossing_queries:0,actual_selected_witness_checks:0},budget_stopped:false};
const stats=state.statistics,end=Math.min(prepared.rows.length,state.cursor+rowsThisCall),pc=n=>{let s=0;for(;n;n&=n-1)s++;return s;};
for(;state.cursor<end;state.cursor++){
 if(stats.local_nodes>=MAX_TOTAL){state.budget_stopped=true;break;}
 const ordinal=state.cursor+1,proposal=prepared.rows[state.cursor],row=proposal.row,[o,axis,masks]=row,prep=g.prepare(row,prepared.base,prepared.before);ok(prep&&!g.won(o),"Actual row geometry");
 const planar=[[],[],[],[],[]];for(const line of g.L){if(line.some(p=>o.includes(p)))continue;const layer=g.C[line[0]][axis];if(line.every(p=>g.C[p][axis]===layer)){let edge=0;for(const p of line){const c=g.C[p].filter((_,k)=>k!==axis);edge|=1<<(5*c[0]+c[1]);}planar[layer].push(edge&masks[layer]);}}
 let status=1;for(let layer=0;layer<5;layer++){const edges=[...new Set(planar[layer])].sort((a,b)=>a-b),key=edges.join(",");let game=state.local_cache[key];
 if(game!==undefined)stats.local_cache_hits++;else{const remaining=MAX_TOTAL-stats.local_nodes;if(remaining<=0){status=3;state.budget_stopped=true;break;}const answer=local(edges.slice(),{nodes:Math.min(MAX_GAME,remaining)-1,memo:250000,millis:1000000000000});game={result:answer.result,nodes:answer.nodes,memo:answer.memo,pairing:answer.pairing};state.local_cache[key]=game;stats.local_games++;stats.local_nodes+=game.nodes;stats.pairing_shortcuts+=game.pairing;}
 if(game.result!==true){status=game.result==="UNKNOWN"?3:2;break;}}
 state.row_status.push(status);stats.rows_tested++;if(status===2){stats.rows_local_false++;continue;}if(status===3){stats.rows_local_unknown++;continue;}stats.rows_local_positive++;
 for(let t=0;t<prepared.targets.length;t++){if(state.first_witness[t])continue;stats.crossing_queries++;const target=prepared.targets[t];if(g.match(prep,target.x)){ok(!target.x.some(p=>o.includes(p))&&target.x.length===o.length&&!g.won(target.x)&&!g.won(o),"Ordinary pure target starts nonterminal");ok(o.includes(proposal.new_reply)&&!target.x.includes(proposal.new_reply)&&!prepared.before.includes(proposal.new_reply),"Actual O7 legal");state.first_witness[t]=ordinal;stats.actual_selected_witness_checks++;}}
 if(state.first_witness.every(n=>n>0)){state.cursor++;break;}
}
const done=state.cursor===prepared.rows.length||state.first_witness.every(n=>n>0)||state.budget_stopped;return{state,done,covered:state.first_witness.filter(n=>n>0).length,unknown:prepared.targets.filter((t,i)=>!state.first_witness[i]).map(t=>t.X6),h5_90_exception_covered:state.first_witness[prepared.targets.findIndex(t=>t.X6===90)]>0};
}