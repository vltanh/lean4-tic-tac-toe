(function(){const need=(v,m)=>{if(!v)throw Error(m);};return function parseUnique(text){
 need(typeof text==="string"&&text.length<=5*1024*1024,"JSON size");
 let at=0,nodes=0;
 function ws(){while(at<text.length&&/[\x20\t\r\n]/.test(text[at]))at++;}
 function string(){
  const start=at;need(text[at++]==='"',"Expected string");
  while(at<text.length){const ch=text[at++];if(ch==='"')return JSON.parse(text.slice(start,at));if(ch==="\\"){need(at<text.length,"Escape");at++;}}
  throw Error("Unterminated string");
 }
 function value(depth){
  need(depth<=32&&++nodes<=500000,"JSON structural limit");ws();const ch=text[at];
  if(ch==='"')return string();
  if(ch==="{"){
   at++;ws();const out=Object.create(null),seen=new Set();if(text[at]==="}"){at++;return out;}
   while(true){ws();const key=string();need(!seen.has(key),"Duplicate JSON key");seen.add(key);ws();need(text[at++]===":","Expected colon");out[key]=value(depth+1);ws();
    if(text[at]==="}"){at++;return out;}need(text[at++]===",","Expected comma");}
  }
  if(ch==="["){
   at++;ws();const out=[];if(text[at]==="]"){at++;return out;}
   while(true){out.push(value(depth+1));ws();if(text[at]==="]"){at++;return out;}need(text[at++]===",","Expected array comma");}
  }
  for(const [token,v] of [["true",true],["false",false],["null",null]])if(text.slice(at,at+token.length)===token){at+=token.length;return v;}
  const m=/^-?(?:0|[1-9][0-9]*)(?:\.[0-9]+)?(?:[eE][+-]?[0-9]+)?/.exec(text.slice(at));
  need(m,"Expected JSON value");at+=m[0].length;const n=Number(m[0]);need(Number.isFinite(n)&&(!Number.isInteger(n)||Number.isSafeInteger(n)),"Unsafe JSON number");return n;
 }
 const out=value(0);ws();need(at===text.length,"Trailing JSON bytes");return out;
};})()
