((raw,path)=>{
function ws(s,i){while(i<s.length&&/\s/.test(s[i]))i++;return i;}
function end(s,i){i=ws(s,i);const start=i;
if(s[i]==='"'){i++;while(i<s.length){if(s[i]==="\\"){i+=2;continue;}if(s[i++]==='"')return i;}throw Error("Unclosed string");}
if(s[i]==="{"||s[i]==="["){const closing=s[i++]==="{"?"}":"]";for(;;){i=ws(s,i);if(s[i]===closing)return i+1;if(i>=s.length)throw Error("Unclosed container");if(s[i]===","||s[i]===":"){i++;continue;}i=end(s,i);}}
while(i<s.length&&!/[\s,\]}]/.test(s[i]))i++;if(i===start)throw Error("Empty value");return i;}
let value=raw.trim();
for(const wanted of path){let i=ws(value,0),found=null;if(value[i++]!=="{")throw Error("Object expected");
while(true){i=ws(value,i);if(value[i]==="}")break;const finish=end(value,i),key=JSON.parse(value.slice(i,finish));i=ws(value,finish);if(value[i++]!==":")throw Error("Colon expected");i=ws(value,i);const last=end(value,i);if(key===wanted){if(found!==null)throw Error("Duplicate key");found=value.slice(i,last);}i=ws(value,last);if(value[i]===","){i++;continue;}if(value[i]!=="}")throw Error("Object terminator");break;}
if(found===null)throw Error("Missing "+wanted);value=found;}
return value;})