#!/usr/bin/env python3
"""Read two exact failed-worker logs from pinned Actions artifacts; execute no candidate/source code."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import sys
import tempfile
import urllib.parse
import urllib.request
import zipfile

REPO = "vltanh/lean4-tic-tac-toe"
API = "https://api.github.com/repos/" + REPO
RUN = 48969066528
HEAD = "f42a04b350b452da41f0342fef42ad37f263fcff"
PROFILES = {
  "axis0": {
    "job": 150615460340,
    "artifact": 16614842106,
    "artifact_name": "main60-candidate004-axis0-48969066528-1",
    "zip_bytes": 23702037,
    "zip_sha256": "5e507bf1bc50ec2b4b94d68fd83015a075565d639c1fd89cd7299839a8e9d9d8",
    "log": {
      "bytes": 3269,
      "sha256": "0999435d501ea2a3d068bdd0877eb0afb58083b6981e8c9fb8371ee600c063e1"
    }
  },
  "axis1": {
    "job": 150615460644,
    "artifact": 16615205051,
    "artifact_name": "main60-candidate004-axis1-48969066528-1",
    "zip_bytes": 23515295,
    "zip_sha256": "2ef993f77ff305cd2fa2f852af12299094a0790bbb8e8c1a797453c4e4ed33f9",
    "log": {
      "bytes": 2389,
      "sha256": "059c48d2a96ee804754d77e96fd14b89cc724fcf5d1e5faabd909e3a7d6c2a8e"
    }
  }
}
TRANSPORT_DONOR = "0fd5e5901e10005c2195506ab88d45f295f2c672"

def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"), ensure_ascii=False,
                       allow_nan=False) + "\n").encode("utf-8")

def read_json(raw):
    def unique(pairs):
        result = dict(pairs)
        assert len(result) == len(pairs), "Duplicate JSON key"
        return result
    def bad(value):
        raise ValueError("Non-finite JSON number")
    return json.loads(raw, object_pairs_hook=unique, parse_constant=bad)

def meta(raw):
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest(),
            "git_blob": hashlib.sha1(b"blob " + str(len(raw)).encode() + b"\0" + raw).hexdigest()}

def checked(raw, pin):
    value = meta(raw)
    assert "bytes" in pin and "sha256" in pin, "Missing content pin"
    for key in ("bytes", "sha256", "git_blob"):
        if key in pin:
            assert value[key] == pin[key], "Content hash mismatch"
    return raw

def safe_name(name):
    p = PurePosixPath(name)
    assert name and str(p) == name and not p.is_absolute() and ".." not in p.parts
    return name


class HTTPSRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        parsed = urllib.parse.urlsplit(newurl)
        assert parsed.scheme == "https" and parsed.hostname and parsed.username is None
        assert parsed.password is None and parsed.port in (None, 443), "Unsafe redirect"
        result = super().redirect_request(req, fp, code, msg, headers, newurl)
        if result is not None:
            # The token is an unredirected header; strip defensively as well.
            result.remove_header("Authorization")
        return result

def request(url, token):
    assert url.startswith(API + "/"), "Unexpected API origin"
    req = urllib.request.Request(url, headers={
        "Accept": "application/vnd.github+json",
        "X-GitHub-Api-Version": "2022-11-28",
        "User-Agent": "fivecube-readonly-artifact-relay"})
    req.add_unredirected_header("Authorization", "Bearer " + token)
    return req

def api_json(opener, url, token):
    with opener.open(request(url, token), timeout=60) as response:
        raw = response.read((8 << 20) + 1)
    assert len(raw) <= 8 << 20, "Oversized API response"
    return read_json(raw)


def authorities(opener, token, profile):
    p = PROFILES[profile]
    run = api_json(opener, API + "/actions/runs/" + str(RUN), token)
    assert run["id"] == RUN and run["head_sha"] == HEAD and run["run_attempt"] == 1
    assert run["status"] == "completed" and run["conclusion"] == "failure"
    assert run["repository"]["full_name"] == REPO
    job = api_json(opener, API + "/actions/jobs/" + str(p["job"]), token)
    assert job["id"] == p["job"] and job["run_id"] == RUN
    assert job["name"] == "bounded_candidates (" + profile + ")"
    assert job["status"] == "completed" and job["conclusion"] == "failure"
    if "head_sha" in job:
        assert job["head_sha"] == HEAD
    artifact = api_json(opener, API + "/actions/artifacts/" + str(p["artifact"]), token)
    assert artifact["id"] == p["artifact"] and artifact["name"] == p["artifact_name"]
    assert artifact["size_in_bytes"] == p["zip_bytes"] and artifact["expired"] is False
    assert artifact["digest"] == "sha256:" + p["zip_sha256"]
    assert artifact["workflow_run"]["id"] == RUN and artifact["workflow_run"]["head_sha"] == HEAD
    url = API + "/actions/artifacts/" + str(p["artifact"]) + "/zip"
    assert artifact["archive_download_url"] == url
    return url

def download(opener, token, url, path, profile):
    p = PROFILES[profile]
    h = hashlib.sha256()
    count = 0
    with opener.open(request(url, token), timeout=60) as response, path.open("xb") as stream:
        while True:
            chunk = response.read(1 << 20)
            if not chunk:
                break
            count += len(chunk)
            assert count <= p["zip_bytes"], "Artifact exceeds pinned size"
            h.update(chunk)
            stream.write(chunk)
    assert count == p["zip_bytes"] and h.hexdigest() == p["zip_sha256"], "Wrong artifact ZIP"

def observe(path, profile):
    p = PROFILES[profile]
    suffix = "/remote_candidate004/logs/round_01.log"
    with zipfile.ZipFile(path) as archive:
        infos = archive.infolist()
        assert 0 < len(infos) <= 4096, "Unexpected ZIP directory size"
        names = [safe_name(info.filename.rstrip("/")) for info in infos]
        assert len(names) == len(set(names)), "Duplicate ZIP name"
        matches = [info for info in infos if ("/"+info.filename).endswith(suffix)]
        assert len(matches) == 1, "Missing or ambiguous round log"
        info, = matches
        assert not info.is_dir() and not info.flag_bits & 1, "Invalid log member"
        assert info.file_size == p["log"]["bytes"] and info.file_size <= 4096
        raw = archive.read(info)
        checked(raw, p["log"])
        content = raw.decode("utf-8", "strict")
    return {
        "format": "MAIN60-FAILURE004-EXACT-LOG-OBSERVATION-V1",
        "candidate_only": True, "complete_source": False,
        "repository": REPO, "source_run": RUN, "source_head": HEAD,
        "source_job": p["job"], "source_attempt": 1, "profile": profile,
        "artifact": {"id": p["artifact"], "name": p["artifact_name"],
                     "bytes": p["zip_bytes"], "sha256": p["zip_sha256"]},
        "log": {"zip_member": info.filename, **meta(raw), "encoding": "utf-8", "content": content},
        "downloaded_zip_and_selected_log_fully_authenticated": True,
        "candidate_or_proof_code_executed": False,
        "source_or_reference_writes": False,
        "failure_cause_inferred_by_observer": False,
        "transport_donor": TRANSPORT_DONOR,
    }

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--profile", choices=tuple(PROFILES), required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    stage = "authentication"
    try:
        token = os.environ["GH_TOKEN"]
        assert token and not args.output.exists(), "Missing token or existing output"
        opener = urllib.request.build_opener(HTTPSRedirect())
        url = authorities(opener, token, args.profile)
        with tempfile.TemporaryDirectory(prefix="main60-failure004-") as directory:
            path = Path(directory)/"artifact.zip"
            stage = "download"
            download(opener, token, url, path, args.profile)
            stage = "selected_log"
            result = observe(path, args.profile)
        stage = "output"
        raw = encoded(result)
        assert len(raw) < 16384, "Unexpected observation size"
        args.output.parent.mkdir(parents=True, exist_ok=True)
        with args.output.open("xb") as stream:
            assert stream.write(raw) == len(raw)
            stream.flush()
            os.fsync(stream.fileno())
        print("MAIN60_FAILURE004_LOG "+raw.decode().strip(), flush=True)
        return 0
    except Exception as exc:
        # Do not leak authorization headers or signed redirect URLs on failure.
        print("MAIN60_FAILURE004_OBSERVER_ERROR "+json.dumps(
            {"stage": stage, "error_type": type(exc).__name__,
             "no_candidate_or_proof_execution": True}, sort_keys=True), file=sys.stderr, flush=True)
        return 1

if __name__ == "__main__":
    raise SystemExit(main())
