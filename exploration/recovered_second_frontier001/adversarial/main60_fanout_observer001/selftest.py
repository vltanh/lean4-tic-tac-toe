"""Offline protocol/credential regressions. No HTTP, candidate imports or proof replay."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
import base64
import gzip
from pathlib import Path
import tempfile
import time
import observer as o
import protocol as p
import transport as t

def main():
    parser=argparse.ArgumentParser();parser.add_argument("--authority-sha256",required=True)
    a=parser.parse_args();spec,authority,plan,jobs=o.authenticate(a.authority_sha256)
    checks=[]
    def rejected(name,call):
        try:call()
        except (AssertionError,ValueError,TypeError,t.DownloadFailure):checks.append(name);return
        raise AssertionError("Negative accepted: "+name)
    requests=[];old=t.build_opener
    class Response:
        def close(self):pass
    class Opener:
        def open(self,request,timeout):
            requests.append((request.full_url,dict(request.header_items()),timeout));return Response()
    t.build_opener=lambda *args,**kwargs:Opener()
    try:
        api=t.API+t.REPO+"/actions/jobs/150821770573/logs"
        t.open_request(api,"not-a-real-token",time.monotonic()+60,api=True)
        t.open_request("https://synthetic.blob.core.windows.net/log?signature=example",None,time.monotonic()+60,api=False)
        assert requests[0][1]["Authorization"]=="Bearer not-a-real-token"
        assert all(k.lower() not in {"authorization","cookie","referer"} for k in requests[1][1])
        assert all(0<r[2]<=30 for r in requests);checks.append("token_absent_on_signed_request")
        for name,url,api_mode in (
            ("http","http://api.github.com"+t.REPO+"/actions/runs/1",True),
            ("foreign_api","https://api.github.com.evil.example"+t.REPO+"/actions/runs/1",True),
            ("wrong_api_path","https://api.github.com/user",True),
            ("signed_foreign","https://evil.example/log",False),
            ("signed_userinfo","https://person:secret@synthetic.blob.core.windows.net/log",False),
            ("signed_port","https://synthetic.blob.core.windows.net:444/log",False)):
            rejected(name,lambda u=url,k=api_mode:t.open_request(u,"unused",time.monotonic()+60,api=k))
    finally:t.build_opener=old
    source=p.read(authority);fixed={n:p.pin(v) for n,v in source["files"].items()}
    fixed[p.SOURCE+"/authority.json"]=p.meta(authority);assert len(fixed)==219
    member=p.encoded({})
    value={"format":"MAIN60-FORCING-FANOUT-EXPORT-V1","candidate_only":True,"complete_source":False,
        "whole_main60_complete":False,"native_game_queries":0,"batch":0,"source_run":str(p.RUN),
        "source_attempt":"1","source_head":p.HEAD,"output":p.SOURCE+"/runs/actions-"+str(p.RUN)+"-1/batch-00",
        "authority":p.meta(authority),"inputs":fixed,
        "files":{name:{**p.meta(member),"encoding":"base64","content":base64.b64encode(member).decode()} for name in p.NEEDED},
        "cold_checked_indices":[],"preparation_valid":True,"preparation_error":None,
        "candidate_validation_error":None,"complete_exact_subset":False}
    raw=p.encoded(value);packed=gzip.compress(raw,mtime=0)
    text=base64.b64encode(packed).decode();parts=[text[i:i+4096] for i in range(0,len(text),4096)]
    h={"format":"MAIN60-FORCING-FANOUT-LOG-V1","candidate_only":True,"complete_source":False,
        "batch":0,"gzip":p.meta(packed),"json":p.meta(raw),"members":len(value["files"]),
        "chunks":len(parts),"cold_checked_roots":0,"complete_exact_subset":False,
        "preparation_error":None,"candidate_validation_error":None}
    lines=[p.TAG+"_BEGIN "+p.encoded(h).decode().strip()]
    lines += [p.TAG+"_CHUNK "+str(i)+" "+part for i,part in enumerate(parts)]
    lines += [p.TAG+"_END "+h["gzip"]["sha256"]]
    envelope="\n".join(lines)+"\n"
    def decode(log):
        with tempfile.TemporaryDirectory() as directory:return p.decode(log.encode(),0,authority,Path(directory))
    _,e=decode(envelope+envelope);assert e["complete_envelopes"]==2;checks.append("identical_envelopes")
    _,e=decode("\ufeff2026-12-12T00:00:00Z "+envelope.replace("\n","\n2026-12-12T00:00:00Z ").rstrip()+"\n")
    assert e["complete_envelopes"]==1;checks.append("timestamp_BOM")
    torn=lines[0]+"\n"+lines[1]+"\n##[error]interrupted\n"
    _,e=decode(torn+envelope);assert e["complete_envelopes"]==1 and len(e["envelope_attempts"])==2
    checks.append("diagnostic_then_complete_retry")
    rejected("orphan_chunk",lambda:decode(lines[1]+"\n"+envelope))
    rejected("orphan_end",lambda:decode(lines[-1]+"\n"))
    rejected("wrong_end",lambda:decode(envelope.replace(h["gzip"]["sha256"]+"\n","0"*64+"\n")))
    rejected("wrong_ordinal",lambda:decode(envelope.replace(p.TAG+"_CHUNK 0 ",p.TAG+"_CHUNK 1 ",1)))
    rejected("wrong_batch",lambda:decode(envelope.replace('"batch":0','"batch":1',1)))
    rejected("duplicate_json",lambda:p.read('{"x":1,"x":2}'))
    rejected("nonfinite_json",lambda:p.read('{"x":NaN}'))
    rejected("traversal_member",lambda:p.member_name("materialized/../escape"))
    rejected("noncanonical_base64",lambda:p.b64("AB=="))
    rejected("gzip_wrong_size",lambda:p.raw_bundle(packed,{"gzip":p.meta(packed),"json":{"bytes":len(raw)-1,"sha256":p.meta(raw)["sha256"]}}))
    rejected("gzip_trailing",lambda:p.raw_bundle(packed+b"x",{"gzip":p.meta(packed+b"x"),"json":p.meta(raw)}))
    assert len(checks)==21
    print(p.encoded({"format":"MAIN60-FANOUT-OBSERVER-OFFLINE-TEST-V1","passed":True,
        "checks":checks,"no_http_requests":True,"no_candidate_or_certificate_execution":True}).decode(),end="",flush=True)
if __name__=="__main__":main()
