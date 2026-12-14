function enumerateFiveSixStraightLines(){
const results=[];
for(const side of[5,6]){const lines=[],counts=Array(side**3).fill(0);
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){const dir=[dx,dy,dz];if(!dir.some(Boolean)||dir.find(x=>x!==0)!==1)continue;
for(let x=0;x<side;x++)for(let y=0;y<side;y++)for(let z=0;z<side;z++){const start=[x,y,z];if(!dir.every((d,i)=>d===0||start[i]===(d>0?0:side-1)))continue;const line=Array.from({length:side},(_,t)=>{const p=start.map((a,i)=>a+t*dir[i]);return p[0]*side*side+p[1]*side+p[2];});lines.push(line);for(const p of line)counts[p]++;}}
results.push({side,cells:side**3,lines:lines.length,max_lines_through_one_cell:Math.max(...counts),center:side%2?counts[((side-1)/2)*(side*side+side+1)]:null,definition:"Full straight length-side winning lines with each coordinate constant, increasing or decreasing."});}return results;
}
