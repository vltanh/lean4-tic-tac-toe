function auditPushFilters(workflows,paths,branch){
function unquote(s){s=s.trim();return (s[0]==="'"&&s.at(-1)==="'")||(s[0]==='"'&&s.at(-1)==='"')?s.slice(1,-1):s;}
function glob(p,s){let z="^";for(let i=0;i<p.length;i++){const a=p[i];if(a==="*"&&p[i+1]==="*"){z+=".*";i++;}else if(a==="*")z+="[^/]*";else if(a==="?")z+="[^/]";else z+=/[\\^$+?.()|{}[\]]/.test(a)?"\\"+a:a;}return new RegExp(z+"$").test(s);}
function match(ps,s){let a=false;for(const p of ps){const neg=p.startsWith("!");if(glob(neg?p.slice(1):p,s))a=!neg;}return a;}
return workflows.map(w=>{const ls=w.events.split("\n");let i=ls.findIndex(l=>/^  push:[ \t]*$/.test(l));if(i<0)return{path:w.path,branch_allowed:false,matched_paths:[],result:"no push event"};const obj={};let key=null;
for(i++;i<ls.length;i++){const l=ls[i];if(!l.trim()||l.trimStart().startsWith("#"))continue;if(/^\S|^  \S/.test(l))break;let m=/^    ([a-z-]+):[ \t]*(.*)$/.exec(l);if(m){key=m[1];if(!["branches","branches-ignore","paths","paths-ignore","tags","tags-ignore"].includes(key))throw Error("Unreviewed push key "+key);obj[key]=[];if(m[2]){if(!(m[2].startsWith("[")&&m[2].endsWith("]")))throw Error("Unreviewed inline list");obj[key]=m[2].slice(1,-1).split(",").filter(Boolean).map(unquote);}continue;}m=/^      -[ \t]+(.+)$/.exec(l);if(!m||!key)throw Error("Unreviewed event syntax "+w.path+" "+l);obj[key].push(unquote(m[1]));}
const ba=(!obj.branches||match(obj.branches,branch))&&(!obj["branches-ignore"]||!match(obj["branches-ignore"],branch))&&(!obj.tags||!!obj.branches);
const matched=paths.filter(p=>(!obj.paths||match(obj.paths,p))&&(!obj["paths-ignore"]||!match(obj["paths-ignore"],p)));
return{path:w.path,branch_allowed:ba,matched_paths:matched,result:ba&&matched.length?"triggered":"excluded"};});
}
