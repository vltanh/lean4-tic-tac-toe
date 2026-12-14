function encodePythonAsciiJson(value){
"use strict";
function enc(v){
 if(v===null)return"null";
 if(typeof v==="boolean")return v?"true":"false";
 if(typeof v==="number"){if(!Number.isSafeInteger(v)||Object.is(v,-0))throw Error("Only exact integer JSON is admitted");return String(v);}
 if(typeof v==="string"){if([...v].some(c=>c.charCodeAt(0)>127))throw Error("Only ASCII strings are admitted");return JSON.stringify(v);}
 if(Array.isArray(v))return"["+v.map(enc).join(",")+"]";
 if(v&&typeof v==="object"&&(Object.getPrototypeOf(v)===null||Object.getPrototypeOf(v)===Object.prototype))return"{"+Object.keys(v).sort().map(k=>enc(k)+":"+enc(v[k])).join(",")+"}";
 throw Error("Unsupported JSON value");
}
return enc(value)+"\n";
}