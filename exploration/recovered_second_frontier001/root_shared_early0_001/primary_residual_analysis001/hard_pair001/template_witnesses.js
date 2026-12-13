function checkedTemplateWitnesses(table,templates,needed) {
 const perms=[];function gen(a,left){if(!left.length){perms.push(a);return;}for(const x of left)gen(a.concat(x),left.filter(y=>y!==x));}gen([], [0,1,2,3,4]);
 const best=Array(4096).fill(0),witness=Array(4096).fill(null);
 for(const t of templates){
  if(t.fresh_pass!==true||t.template<0||t.template>=24)throw Error("unaccepted template");const live=4095^t.blocked;
  for(const rows of perms)for(const columns of perms){
   let image=0;for(let i=0;i<5;i++){if(live&(1<<i))image|=1<<rows[i];if(live&(1<<(5+i)))image|=1<<(5+columns[i]);}
   let valid=true;for(let d=0;d<2;d++)if(live&(1<<(10+d))){let main=true,anti=true;for(let i=0;i<5;i++){const c=columns[d?4-i:i];main&&=rows[i]===c;anti&&=rows[i]+c===4;}if(!main&&!anti){valid=false;break;}image|=1<<(main?10:11);}if(!valid)continue;
   for(const transpose of [false,true]){const mapped=transpose?((image&31)<<5)|((image>>5)&31)|(image&(3<<10)):image;const blocked=4095^mapped;if(t.lower>best[blocked]){best[blocked]=t.lower;witness[blocked]={template:t.template,template_blocked:t.blocked,lower:t.lower,rows:[...rows],columns:[...columns],transpose,mapped_live:mapped};}}
  }
 }
 for(let bits=11;bits>=0;bits--)for(let b=0;b<4096;b++){let v=b,n=0;while(v){v&=v-1;n++;}if(n!==bits)continue;for(let i=0;i<12;i++)if(!(b&(1<<i))){const larger=b|(1<<i);if(best[larger]>best[b]){best[b]=best[larger];witness[b]=witness[larger];}}}
 if(best.some((v,i)=>v!==table[i]))throw Error("complete table mismatch");
 const targets=[];for(let r=0;r<5;r++){let mask=0;for(let c=0;c<5;c++)mask|=1<<(5*r+c);targets.push(mask);}for(let c=0;c<5;c++){let mask=0;for(let r=0;r<5;r++)mask|=1<<(5*r+c);targets.push(mask);}targets.push(1|1<<6|1<<12|1<<18|1<<24,1<<4|1<<8|1<<12|1<<16|1<<20);
 const targetLookup=new Map(targets.map((v,i)=>[v,i])),results={};
 for(const b of needed){
  const w=witness[b];let independentlyMapped=0;
  if(w){const template=templates.find(t=>t.template===w.template);for(let i=0;i<12;i++)if(!(template.blocked&(1<<i))){let mapped=0;for(let p=0;p<25;p++)if(targets[i]&(1<<p)){let r=w.rows[Math.floor(p/5)],c=w.columns[p%5];if(w.transpose)[r,c]=[c,r];mapped|=1<<(5*r+c);}const j=targetLookup.get(mapped);if(j===undefined)throw Error("not square target");independentlyMapped|=1<<j;}if(independentlyMapped!==w.mapped_live||(independentlyMapped&b)!==0)throw Error("invalid containment");}
  else if(table[b]!==0)throw Error("missing witness");
  const live=Array.from({length:12},(_,i)=>i).filter(i=>!(b&(1<<i)));let chosen=[];
  function select(i,used,set){if(set.length+live.length-i<=chosen.length)return;if(i===live.length){chosen=[...set];return;}select(i+1,used,set);if(!(used&targets[live[i]]))select(i+1,used|targets[live[i]],set.concat(live[i]));}select(0,0,[]);
  if(chosen.some((i,k)=>chosen.some((j,l)=>k<l&&(targets[i]&targets[j]))))throw Error("not disjoint");
  results[b]={blocked:b,table_lower:table[b],template:w,independently_mapped_live:independentlyMapped,actual_live:4095^b,disjoint_live_target_indices:chosen,disjoint_lower:2*chosen.length};
 }
 return {all_4096_table_values_reconstructed:true,all_used_nonzero_template_images_checked:true,patterns:results,template_count:templates.length};
}
