"use strict";
/* Exact bounded source-domain screen, no source or outcome claim. */
function screen(){
const motions=(
function(){
 const perms=[];function rec(a,left){if(!left.length){perms.push(a);return;}for(const p of left)rec([...a,p],left.filter(q=>q!==p));}rec([],[0,1,2]);
 const ranks=[[0,1,2,3,4],[0,3,2,1,4],[1,0,2,4,3],[1,4,2,0,3]];
 const motions=[];for(const rank of ranks)for(const axes of perms)for(let flips=0;flips<8;flips++){
 const map=Array.from({length:125},(_,p)=>{const a=[Math.floor(p/25),Math.floor(p/5)%5,p%5];return axes.map((j,k)=>((flips>>k)&1)?4-rank[a[j]]:rank[a[j]]).reduce((s,c)=>5*s+c,0);});
 motions.push({rank,axes,flips,map});}
 if(new Set(motions.map(m=>JSON.stringify(m.map))).size!==192)throw Error("motion group");
 return motions;
})();
const lines=[[0,1,2,3,4],[0,25,50,75,100],[0,26,52,78,104],[0,30,60,90,120],[0,31,62,93,124],[0,5,10,15,20],[0,6,12,18,24],[1,26,51,76,101],[1,31,61,91,121],[1,6,11,16,21],[10,11,12,13,14],[10,35,60,85,110],[10,36,62,88,114],[100,101,102,103,104],[100,105,110,115,120],[100,106,112,118,124],[101,106,111,116,121],[102,107,112,117,122],[103,108,113,118,123],[104,108,112,116,120],[104,109,114,119,124],[105,106,107,108,109],[11,36,61,86,111],[110,111,112,113,114],[115,116,117,118,119],[12,37,62,87,112],[120,121,122,123,124],[13,38,63,88,113],[14,38,62,86,110],[14,39,64,89,114],[15,16,17,18,19],[15,40,65,90,115],[15,41,67,93,119],[16,41,66,91,116],[17,42,67,92,117],[18,43,68,93,118],[19,43,67,91,115],[19,44,69,94,119],[2,27,52,77,102],[2,32,62,92,122],[2,7,12,17,22],[20,21,22,23,24],[20,40,60,80,100],[20,41,62,83,104],[20,45,70,95,120],[20,46,72,98,124],[21,41,61,81,101],[21,46,71,96,121],[22,42,62,82,102],[22,47,72,97,122],[23,43,63,83,103],[23,48,73,98,123],[24,43,62,81,100],[24,44,64,84,104],[24,48,72,96,120],[24,49,74,99,124],[25,26,27,28,29],[25,30,35,40,45],[25,31,37,43,49],[26,31,36,41,46],[27,32,37,42,47],[28,33,38,43,48],[29,33,37,41,45],[29,34,39,44,49],[3,28,53,78,103],[3,33,63,93,123],[3,8,13,18,23],[30,31,32,33,34],[35,36,37,38,39],[4,28,52,76,100],[4,29,54,79,104],[4,33,62,91,120],[4,34,64,94,124],[4,8,12,16,20],[4,9,14,19,24],[40,41,42,43,44],[45,46,47,48,49],[5,30,55,80,105],[5,31,57,83,109],[5,6,7,8,9],[50,51,52,53,54],[50,55,60,65,70],[50,56,62,68,74],[51,56,61,66,71],[52,57,62,67,72],[53,58,63,68,73],[54,58,62,66,70],[54,59,64,69,74],[55,56,57,58,59],[6,31,56,81,106],[60,61,62,63,64],[65,66,67,68,69],[7,32,57,82,107],[70,71,72,73,74],[75,76,77,78,79],[75,80,85,90,95],[75,81,87,93,99],[76,81,86,91,96],[77,82,87,92,97],[78,83,88,93,98],[79,83,87,91,95],[79,84,89,94,99],[8,33,58,83,108],[80,81,82,83,84],[85,86,87,88,89],[9,33,57,81,105],[9,34,59,84,109],[90,91,92,93,94],[95,96,97,98,99]];
const lineSet=new Set(lines.map(l=>l.slice().sort((a,b)=>a-b).join(",")));
for(const m of motions){if(new Set(m.map).size!==125)throw Error("non-bijection");for(const l of lines){if(!lineSet.has(l.map(p=>m.map[p]).sort((a,b)=>a-b).join(",")))throw Error("non-line motion");}}
const frames=[{"name":"new123_early124_fourth","base":[1,123,124],"before":[0,31,62,120],"entryX":4},{"name":"new30_normal_prefix_fourth","base":[1,30],"before":[0,31,62,124],"entryX":4},{"name":"new30_collision_fourth","base":[1,30,93,124],"before":[0,24,31,62],"entryX":4},{"name":"new_owned124_pivot_fourth","base":[1,91,120,124],"before":[0,31,33,62],"entryX":4},{"name":"owned124_lifts_canonical_fourth","base":[1,120],"before":[0,33,62,91],"entryX":4,"role":"Complete canonical7021 fourth frame; fifth provider split free/owned124"},{"name":"endpoint_early124_fourth","base":[1,4,57,124],"before":[0,33,62,91],"entryX":4,"role":"Legacy endpoint ordinary fourth compose117 fifths"}];
const x=new Set([1,33,63,124]),o=new Set([0,31,62]);
const board=Array.from({length:125},(_,i)=>i),direct={},next={};
for(const f of frames){direct[f.name]=[];for(let mi=0;mi<motions.length;mi++){const m=motions[mi],bb=f.base.map(p=>m.map[p]),oo=f.before.map(p=>m.map[p]);if(![...o].every(p=>oo.includes(p))||oo.some(p=>x.has(p)))continue;const q=oo.find(p=>!o.has(p));if(bb.every(p=>x.has(p)))direct[f.name].push({motion:mi,O4:q});for(const xp of board.filter(p=>!x.has(p)&&!oo.includes(p))){if(!bb.every(p=>x.has(p)||p===xp))continue;next[q]??={};next[q][xp]??={source:f.name,motion:mi};}}}
if(Object.values(direct).some(a=>a.length))throw Error("unexpected direct entry");
if(JSON.stringify(Object.keys(next).map(Number).sort((a,b)=>a-b))!=="[93,120]")throw Error("O4 support");
if(JSON.stringify(Object.keys(next[93]))!=='["30"]'||JSON.stringify(Object.keys(next[120]))!=='["123"]')throw Error("fifth support");
return {target_x4:[...x],before_o3:[...o],motions:motions.length,frames,direct,next,
legal_O4:118,legal_X5_per_O4:117,largest_next_fifth_coverage:1,
source_reuse_obstruction_only:true,no_game_outcome_claim:true};
}
screen();
