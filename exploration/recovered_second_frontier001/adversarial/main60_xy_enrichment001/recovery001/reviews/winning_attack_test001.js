function reviewXYConsumer(consumer,codec){
 const ok=(x,s)=>{if(!x)throw Error(s);},same=(a,b)=>JSON.stringify(a)===JSON.stringify(b),xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],cell=q=>25*q[0]+5*q[1]+q[2],xy=p=>{const[x,y,z]=xyz(p);return cell([y,x,z]);},key=a=>a.slice().sort((a,b)=>a-b).join(",");
 const lines=new Set();
 for(let p=0;p<125;p++)for(let q=p+1;q<125;q++){const x=xyz(p),y=xyz(q),d=y.map((v,j)=>v-x[j]);if(!d.every(v=>v===0||Math.abs(v)===4))continue;const line=Array.from({length:5},(_,k)=>cell(x.map((v,j)=>v+k*d[j]/4)));lines.add(key(line));}
 ok(lines.size===109&&consumer.independent_lines.length===109,"lines");ok(consumer.independent_lines.every(l=>lines.has(key(l))),"independent endpoints");
 for(const l of lines)ok(lines.has(key(l.split(",").map(Number).map(xy))),"XY lines");
 for(let k=0;k<4096;k++){const i=Math.floor(k*7160244/4095),x=consumer.decodeIndex(i);ok(consumer.indexOf(x)===i,"rank");ok(consumer.mirrorIndex(i)===consumer.indexOf(x.map(xy))&&consumer.mirrorIndex(consumer.mirrorIndex(i))===i,"mirror rank");}
 const slot=(axis,p)=>{const[x,y,z]=xyz(p);return axis===0?[x,5*y+z]:axis===1?[y,5*x+z]:[z,5*x+y];};
 for(let axis=0;axis<3;axis++)for(let p=0;p<125;p++){const[s,b]=slot(axis,p),m=[0,0,0,0,0];m[s]=1<<b;const row=[[],axis,m],out=consumer.image(row),want=slot([1,0,2][axis],xy(p));ok(out[1]===[1,0,2][axis]&&out[2].every((v,k)=>v===(k===want[0]?1<<want[1]:0)),"mask XY");ok(same(consumer.image(out),row),"row involution");}
 const names=["preparation.json","seed.json","geometry.json","census.json","work/inputs.json","work/positive.jsonl","work/events.jsonl"];
 const entry=t=>{const bytes=codec.utf8Bytes(t);return{bytes,pin:{bytes:bytes.length,sha256:codec.sha256Bytes(bytes)}};};
 const fixture=()=>({header:{gzip:{bytes:1,sha256:"0".repeat(64)},json:{bytes:1,sha256:"0".repeat(64)}},files:Object.fromEntries(names.map(n=>[n,entry(n.endsWith(".jsonl")?"record\n":"{}\n")]))});
 const x=fixture(),y=fixture();y.files["work/positive.jsonl"]=entry("record\nnext\n");consumer.compareEnvelopes(x,y,0);
 const rejected=[];for(const n of names){const x=fixture(),y=fixture();delete y.files[n];let bad=false;try{consumer.compareEnvelopes(x,y,0);}catch{bad=true;}ok(bad,"deletion "+n);rejected.push("delete "+n);}
 for(const [label,mut]of[["journal prefix",y=>y.files["work/events.jsonl"]=entry("changed\n")],["immutable pin",y=>y.files["seed.json"]=entry('{"changed":true}\n')]]){let bad=false;const x=fixture(),y=fixture();mut(y);try{consumer.compareEnvelopes(x,y,0);}catch{bad=true;}ok(bad,label);rejected.push(label);}
 return{independent_endpoint_lines:109,line_motion_checks:109,colex_involution_samples:4096,coordinate_mask_slots:375,protected_progress_positive:true,retention_negative_mutations:rejected,actual_output_or_certificate_replay:false};
}