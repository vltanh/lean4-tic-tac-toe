"""Bounded read-only GitHub API transport; credentials never follow redirects."""
import hashlib
import os
import time
from urllib.error import HTTPError, URLError
from urllib.parse import urlsplit
from urllib.request import Request, build_opener, HTTPRedirectHandler
API="https://api.github.com"
REPO="/repos/vltanh/lean4-tic-tac-toe"
RUN=49033182951
MAX_LOG=16<<20
MAX_DOWNLOADS=192<<20

class DownloadFailure(RuntimeError):pass
class NoRedirect(HTTPRedirectHandler):
    def redirect_request(self,*args,**kwargs):return None

def remaining(deadline):
    left=deadline-time.monotonic()
    if left<=0:raise TimeoutError("Observer total deadline")
    return min(30.0,left)

def open_request(url,token,deadline,*,api=False):
    p=urlsplit(url)
    if p.scheme!="https" or not p.hostname or p.username is not None or p.password is not None or p.fragment:
        raise DownloadFailure("Unsafe HTTPS location")
    if p.port not in (None,443):raise DownloadFailure("Unsafe HTTPS port")
    headers={"User-Agent":"main60-fanout-residual-observer/1","Accept-Encoding":"identity"}
    if api:
        if p.netloc!="api.github.com" or not p.path.startswith(REPO+"/actions/"):
            raise DownloadFailure("Token endpoint rejected")
        headers.update({"Accept":"application/vnd.github+json","X-GitHub-Api-Version":"2022-11-28",
                        "Authorization":"Bearer "+token})
    else:
        if not (p.hostname.endswith(".blob.core.windows.net") or p.hostname.endswith(".actions.githubusercontent.com")):
            raise DownloadFailure("Signed-log host rejected")
        assert "Authorization" not in headers and "Cookie" not in headers and "Referer" not in headers
    try:
        return build_opener(NoRedirect()).open(Request(url,headers=headers),timeout=remaining(deadline))
    except HTTPError as exc:
        if exc.code in (301,302,303,307,308):return exc
        code=exc.code;exc.close()
        raise DownloadFailure("HTTPS status "+str(code)+" from "+p.hostname) from None
    except (URLError,OSError,ValueError):
        raise DownloadFailure("HTTPS request failed for "+p.hostname) from None

def read_response(response,limit,deadline,*,destination=None,budget=None):
    if response.status!=200:raise DownloadFailure("Expected HTTP200")
    encoding=response.headers.get("Content-Encoding","identity").lower()
    if encoding not in ("","identity"):raise DownloadFailure("Unexpected HTTP content encoding")
    length=response.headers.get("Content-Length")
    if length is not None:
        try:n=int(length)
        except ValueError:raise DownloadFailure("Bad Content-Length") from None
        if n<0 or n>limit:raise DownloadFailure("Content-Length exceeds bound")
        if budget is not None and n>MAX_DOWNLOADS-budget["downloaded_log_bytes"]:
            raise DownloadFailure("Aggregate log-download cap before body")
    chunks=[];size=0;digest=hashlib.sha256()
    while True:
        remaining(deadline)
        count=min(65536,limit-size+1)
        if budget is not None:
            left=MAX_DOWNLOADS-budget["downloaded_log_bytes"]
            if left<=0:
                if length is not None and size==int(length):break
                raise DownloadFailure("Aggregate log-download cap")
            count=min(count,left)
        try:block=response.read(count)
        except (OSError,URLError):raise DownloadFailure("HTTPS body read failed") from None
        if not block:break
        if budget is not None:
            budget["downloaded_log_bytes"]+=len(block)
            if budget["downloaded_log_bytes"]>MAX_DOWNLOADS:raise DownloadFailure("Aggregate log-download cap")
        size+=len(block)
        if size>limit:raise DownloadFailure("Response size cap")
        digest.update(block)
        if destination is None:chunks.append(block)
        else:
            assert destination.write(block)==len(block)
    if length is not None and size!=int(length):raise DownloadFailure("Truncated HTTP body")
    return (b"".join(chunks) if destination is None else None),{"bytes":size,"sha256":digest.hexdigest()}

def metadata(kind,token,deadline):
    assert kind in ("run","jobs")
    suffix=str(RUN) if kind=="run" else str(RUN)+"/jobs?per_page=100"
    url=API+REPO+"/actions/runs/"+suffix
    response=open_request(url,token,deadline,api=True)
    try:
        if response.status!=200:raise DownloadFailure("Unexpected metadata redirect")
        return read_response(response,4<<20,deadline)[0]
    finally:response.close()

def job_log(job,token,path,deadline,budget):
    assert type(job) is int and job>0
    url=API+REPO+"/actions/jobs/"+str(job)+"/logs"
    response=open_request(url,token,deadline,api=True);hosts=[]
    try:
        for _ in range(5):
            if response.status==200:break
            if response.status not in (301,302,303,307,308):raise DownloadFailure("Log redirect status")
            location=response.headers.get("Location")
            if not isinstance(location,str):raise DownloadFailure("Missing signed-log location")
            response.close()
            # A new Request is built with no credential, cookie or referer header.
            response=open_request(location,None,deadline,api=False)
            hosts.append(urlsplit(location).hostname)
        else:raise DownloadFailure("Signed-log redirect limit")
        with path.open("xb") as stream:
            _,pin=read_response(response,MAX_LOG,deadline,destination=stream,budget=budget)
            stream.flush();os.fsync(stream.fileno())
        return {"log":pin,"signed_hosts":hosts,"credential_forwarded":False}
    finally:response.close()
