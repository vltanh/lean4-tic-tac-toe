function runPrimary011OrdinaryRange(u,refs,from,to){
"use strict";
const pins={"reference":{"bytes":4966,"sha256":"2ab33db1381d77d0b26193eabfc25a7077fcabea01f175d41fee3cebd16d9b73","git_blob":"52d4028a666b9df7f5778d9c3d9e16dbd688aebc"},"seeds":{"bytes":1098,"sha256":"cb9edf80840a5cb6bb258162feb62857d4bb3356d90b4d626bfd5b09d64e65f7","git_blob":"518f149ef18f92653f8a42238474b6c3f10f6d32"},"engine":{"bytes":6075,"sha256":"82dcaee36672d4cad9b6576196e0d69d2727ed3877b40942035e434b73abfd9f","git_blob":"f56f949ece5a9609cf895aa75a89b1ae846c8fb8"},"literal":{"bytes":1247,"sha256":"507e968e17436e86ebe823d40692f1821ff902e204b7080acbb538a05da0edb7","git_blob":"3d89cc6aacf47f89797af3d08f1ccb3b23ce4e62"}};
for(const[k,p]of Object.entries(pins))u.checked(u.bytes(refs[k]),p,1<<20);
u.ok(Number.isSafeInteger(from)&&Number.isSafeInteger(to)&&from>=0&&to<=222&&to>from&&to-from<=32,"Bounded independent range");
const factory=eval("("+refs.reference+")"),engine=eval("("+refs.engine+")"),literal=eval("("+refs.literal+")"),seeds=u.parse(refs.seeds);
return factory(u,seeds,engine,literal,{maxNodes:80000000,maxMillis:45000}).run(from,to);
}
