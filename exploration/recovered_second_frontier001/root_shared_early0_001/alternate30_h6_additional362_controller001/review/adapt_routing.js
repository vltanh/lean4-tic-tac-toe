function adaptH6Additional362Routing(u,derived){
const roots=u.encoded(derived.roots),r=derived.routing;
u.checked(u.bytes(roots),{bytes:5712,sha256:"9bc83561616569a90b5fa5622db9dd883d6e612808ad51bbeba7f9592bc8b718"},65536);
u.ok(u.same(r.role_names,["direct","primary001","alternate","finite26","finite22","finite4","narrow","primary003","primary004"]),"Exact fresh role convention");
u.checked(u.b64decode(r.base64),{bytes:246905,sha256:"a2a0c65646f1fb911016dba923812f3be1ac4178e693a6adfafa67e0de9db378"},246905);
const rename=k=>k==="primary001"?"primary":k==="primary003"?"primary002":k;
const out={...r,format:"O30-H6-362-ROUTING-V1",encoding:"U8-COLEX-ROLE-CODES-V1",role_names:r.role_names.map(rename),provider_domains:Object.fromEntries(Object.entries(r.provider_domains).map(([k,v])=>[rename(k),v])),roots:u.rawMeta(u.bytes(roots))};
const raw=u.encoded(out);u.checked(u.bytes(raw),{bytes:329929,sha256:"45138547e488b3293d1122407613e5b2dd7d801db2c2d2e2773e4e0acab2633f"},1<<20);return raw;
}
