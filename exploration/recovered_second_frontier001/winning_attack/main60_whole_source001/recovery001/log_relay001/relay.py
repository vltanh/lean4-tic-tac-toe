"""Read-only relay of one completed source job's exact original log bytes."""
if not __debug__:
    raise RuntimeError("Assertions required")

import argparse
import base64
import codecs
import hashlib
import json
import os
from pathlib import Path
import re
import resource
import signal
import sys
import time
from urllib.error import HTTPError, URLError
from urllib.parse import urlsplit
from urllib.request import Request, build_opener, HTTPRedirectHandler

REPO = "vltanh/lean4-tic-tac-toe"
API = "https://api.github.com/repos/"+REPO
SOURCE = {"run_id": 49058286663, "job_id": 150903582601, "run_attempt": 1,
          "head_sha": "226c73e4ff015e01a40e841285d467b1bc7f72e8",
          "workflow_path": ".github/workflows/main60_whole_source001.yml",
          "job_status": "completed", "job_conclusion": "success"}
WORKFLOW = ".github/workflows/main60_original_log_relay001.yml"
MAX_LOG = 96 << 20
PART = 3 << 20
MAX_METADATA = 4 << 20
MAX_NETWORK = 112 << 20
MAX_PARTS = 32
TAG = "MAIN60_ORIGINAL_LOG_RELAY"
DEADLINE = time.monotonic()+240
DOWNLOADED = 0


class RelayFailure(RuntimeError):
    pass


class NoRedirect(HTTPRedirectHandler):
    def redirect_request(self, *args, **kwargs):
        return None


def fail(message):
    raise RelayFailure(message)


def remaining():
    left = DEADLINE-time.monotonic()
    if left <= 0:
        fail("Relay wall deadline")
    return min(30.0, left)


def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"), allow_nan=False)+"\n").encode()


def pin(raw):
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}


def parse(raw):
    assert len(raw) <= MAX_METADATA
    def pairs(items):
        result = {}
        for key, value in items:
            assert key not in result
            result[key] = value
        return result
    def bad(value):
        fail("Nonfinite JSON")
    return json.loads(raw, object_pairs_hook=pairs, parse_constant=bad)


def exact_pin(value, bound):
    assert set(value) == {"bytes", "sha256"}
    assert type(value["bytes"]) is int and 0 < value["bytes"] <= bound
    assert isinstance(value["sha256"], str) and re.fullmatch("[0-9a-f]{64}", value["sha256"])


def write(path, raw):
    with path.open("xb") as stream:
        assert stream.write(raw) == len(raw)
        stream.flush()
        os.fsync(stream.fileno())


def request(url, token=None, *, api=False, byte_range=None):
    p = urlsplit(url)
    if p.scheme != "https" or not p.hostname or p.username is not None or p.password is not None:
        fail("Unsafe HTTPS location")
    if p.port not in (None, 443) or p.fragment:
        fail("Unsafe HTTPS location")
    headers = {"User-Agent": "main60-original-log-relay/1", "Accept-Encoding": "identity"}
    if api:
        paths = {f"/repos/{REPO}/actions/runs/{SOURCE['run_id']}",
                 f"/repos/{REPO}/actions/jobs/{SOURCE['job_id']}",
                 f"/repos/{REPO}/actions/jobs/{SOURCE['job_id']}/logs"}
        if p.netloc != "api.github.com" or p.path not in paths or p.query:
            fail("Token endpoint rejected")
        assert isinstance(token, str) and token
        headers.update({"Authorization": "Bearer "+token, "Accept": "application/vnd.github+json",
                        "X-GitHub-Api-Version": "2022-11-28"})
    else:
        if not (p.hostname.endswith(".blob.core.windows.net") or
                p.hostname.endswith(".actions.githubusercontent.com")):
            fail("Signed-log host rejected")
        assert token is None
        if byte_range is not None:
            headers["Range"] = f"bytes={byte_range[0]}-{byte_range[1]}"
        assert not {"Authorization", "Cookie", "Referer"} & set(headers)
    try:
        return build_opener(NoRedirect()).open(Request(url, headers=headers), timeout=remaining())
    except HTTPError as exc:
        if exc.code in (301, 302, 303, 307, 308):
            return exc
        code = exc.code
        exc.close()
        fail("HTTPS status "+str(code))
    except (URLError, OSError, ValueError):
        fail("HTTPS request failed")


def body_read(response, count):
    global DOWNLOADED
    remaining()
    count = min(count, MAX_NETWORK-DOWNLOADED+1)
    if count <= 0:
        fail("Aggregate network cap")
    try:
        block = response.read(count)
    except (OSError, URLError):
        fail("HTTPS body read failed")
    DOWNLOADED += len(block)
    if DOWNLOADED > MAX_NETWORK:
        fail("Aggregate network cap")
    return block


def body_headers(response, limit, expected_length=None):
    if response.headers.get("Content-Encoding", "identity").lower() not in ("", "identity"):
        fail("Unexpected HTTP content encoding")
    length = response.headers.get("Content-Length")
    if length is not None:
        try:
            length = int(length)
        except ValueError:
            fail("Bad Content-Length")
        if length < 0 or length > limit:
            fail("Content-Length exceeds bound")
        if expected_length is not None and length != expected_length:
            fail("Unexpected Content-Length")
    return length


def metadata(url, token):
    response = request(url, token, api=True)
    try:
        if response.status != 200:
            fail("Metadata redirect rejected")
        length = body_headers(response, MAX_METADATA)
        chunks = []
        total = 0
        while True:
            block = body_read(response, min(65536, MAX_METADATA-total+1))
            if not block:
                break
            total += len(block)
            if total > MAX_METADATA:
                fail("Metadata body cap")
            chunks.append(block)
        if length is not None and total != length:
            fail("Truncated metadata")
        raw = b"".join(chunks)
        return parse(raw), raw
    finally:
        response.close()


def authenticate(token, output):
    run, run_raw = metadata(API+"/actions/runs/"+str(SOURCE["run_id"]), token)
    job, job_raw = metadata(API+"/actions/jobs/"+str(SOURCE["job_id"]), token)
    assert run["id"] == SOURCE["run_id"] and run["run_attempt"] == SOURCE["run_attempt"]
    assert run["head_sha"] == SOURCE["head_sha"] and run["path"] == SOURCE["workflow_path"]
    assert run["status"] == "completed" and run["conclusion"] == "success"
    assert job["id"] == SOURCE["job_id"] and job["run_id"] == SOURCE["run_id"]
    assert job["head_sha"] == SOURCE["head_sha"] and job["status"] == "completed"
    assert job["conclusion"] == "success"
    if "run_attempt" in job:
        assert job["run_attempt"] == SOURCE["run_attempt"]
    assert job["run_url"] == API+"/actions/runs/"+str(SOURCE["run_id"])
    write(output/"source_run_api.json", run_raw)
    write(output/"source_job_api.json", job_raw)
    return {"run": pin(run_raw), "job": pin(job_raw)}


def open_log(token, byte_range=None):
    response = request(API+"/actions/jobs/"+str(SOURCE["job_id"])+"/logs", token, api=True)
    hosts = []
    try:
        for _ in range(5):
            if response.status in (200, 206):
                return response, hosts
            if response.status not in (301, 302, 303, 307, 308):
                fail("Log redirect status")
            location = response.headers.get("Location")
            if not isinstance(location, str):
                fail("Missing signed-log location")
            response.close()
            response = request(location, byte_range=byte_range)
            hosts.append(urlsplit(location).hostname)
        fail("Signed-log redirect cap")
    except BaseException:
        response.close()
        raise


def relay_identity(script):
    return {"run_id": int(os.environ["GITHUB_RUN_ID"]),
            "run_attempt": int(os.environ["GITHUB_RUN_ATTEMPT"]),
            "head_sha": os.environ["GITHUB_SHA"], "workflow_path": WORKFLOW,
            "script": script}


def validate_manifest(value, relay):
    assert set(value) == {"format", "source", "relay", "original_log", "parts",
                          "part_bytes", "max_log_bytes", "source_api", "download",
                          "source_rerun", "source_completion_adopted"}
    assert value["format"] == "MAIN60-ORIGINAL-LOG-RELAY-PLAN-V1"
    assert value["source"] == SOURCE and value["relay"] == relay
    assert value["source_rerun"] is False and value["source_completion_adopted"] is False
    assert value["part_bytes"] == PART and value["max_log_bytes"] == MAX_LOG
    exact_pin(value["original_log"], MAX_LOG)
    parts = value["parts"]
    total = value["original_log"]["bytes"]
    assert isinstance(parts, list) and len(parts) == (total+PART-1)//PART <= MAX_PARTS
    for i, item in enumerate(parts):
        assert set(item) == {"index", "offset", "bytes", "sha256"}
        assert item["index"] == i and item["offset"] == i*PART
        assert item["bytes"] == min(PART, total-i*PART)
        exact_pin({k: item[k] for k in ("bytes", "sha256")}, PART)
    assert value["download"]["credential_forwarded"] is False
    assert all(h.endswith(".blob.core.windows.net") or h.endswith(".actions.githubusercontent.com")
               for h in value["download"]["signed_hosts"])


def emit(kind, raw, manifest, manifest_pin, relay, *, part=None, download=None):
    payload = pin(raw)
    header = {"format": "MAIN60-ORIGINAL-LOG-RELAY-ENVELOPE-V1", "kind": kind,
              "source": SOURCE, "relay": relay, "manifest": manifest_pin,
              "original_log": manifest["original_log"], "part": part, "payload": payload,
              "chunks": (4*((len(raw)+2)//3)+8191)//8192,
              "source_rerun": False, "source_completion_adopted": False,
              "download": download}
    assert len(encoded(header)) < 16384
    text = base64.b64encode(raw).decode("ascii")
    print(TAG+"_BEGIN "+encoded(header).decode().strip(), flush=True)
    for i, at in enumerate(range(0, len(text), 8192)):
        print(TAG+f"_CHUNK {i} "+text[at:at+8192], flush=True)
    print(TAG+"_END "+payload["sha256"], flush=True)


def plan(token, output, relay, source_api):
    response, hosts = open_log(token)
    digest = hashlib.sha256()
    decoder = codecs.getincrementaldecoder("utf-8")("strict")
    parts = []
    pending = bytearray()
    total = 0
    try:
        if response.status != 200:
            fail("Plan requires original HTTP200 body")
        length = body_headers(response, MAX_LOG)
        with (output/"original.log").open("xb") as stream:
            while True:
                block = body_read(response, min(65536, MAX_LOG-total+1))
                if not block:
                    break
                total += len(block)
                if total > MAX_LOG:
                    fail("Original log byte cap")
                decoder.decode(block, final=False)
                digest.update(block)
                assert stream.write(block) == len(block)
                pending.extend(block)
                if len(pending) >= PART:
                    raw = bytes(pending[:PART])
                    parts.append({"index": len(parts), "offset": len(parts)*PART, **pin(raw)})
                    del pending[:PART]
            decoder.decode(b"", final=True)
            stream.flush()
            os.fsync(stream.fileno())
        if length is not None and total != length:
            fail("Truncated original log")
        if pending:
            parts.append({"index": len(parts), "offset": len(parts)*PART, **pin(bytes(pending))})
        assert 0 < total <= MAX_LOG
    finally:
        response.close()
    manifest = {"format": "MAIN60-ORIGINAL-LOG-RELAY-PLAN-V1", "source": SOURCE, "relay": relay,
                "original_log": {"bytes": total, "sha256": digest.hexdigest()},
                "parts": parts, "part_bytes": PART, "max_log_bytes": MAX_LOG,
                "source_api": source_api,
                "download": {"signed_hosts": hosts, "credential_forwarded": False, "mode": "http_full"},
                "source_rerun": False, "source_completion_adopted": False}
    validate_manifest(manifest, relay)
    raw = encoded(manifest)
    assert len(raw) <= 32768
    write(output/"manifest.json", raw)
    with Path(os.environ["GITHUB_OUTPUT"]).open("a") as stream:
        stream.write("matrix="+json.dumps({"part": list(range(len(parts)))}, separators=(",", ":"))+"\n")
        stream.write("manifest_b64="+base64.b64encode(raw).decode("ascii")+"\n")
        stream.write("manifest_sha256="+hashlib.sha256(raw).hexdigest()+"\n")
    emit("plan", raw, manifest, pin(raw), relay, download=manifest["download"])


def part(token, output, relay, index):
    text = os.environ["RELAY_MANIFEST_B64"]
    assert len(text) <= 44000
    raw = base64.b64decode(text, validate=True)
    assert base64.b64encode(raw).decode("ascii") == text
    assert hashlib.sha256(raw).hexdigest() == os.environ["RELAY_MANIFEST_SHA256"]
    manifest = parse(raw)
    validate_manifest(manifest, relay)
    assert type(index) is int and 0 <= index < len(manifest["parts"])
    chosen = manifest["parts"][index]
    start, count = chosen["offset"], chosen["bytes"]
    end = start+count-1
    response, hosts = open_log(token, (start, end))
    got = bytearray()
    downloaded_before = DOWNLOADED
    try:
        if response.status == 206:
            mode = "http_range"
            assert response.headers.get("Content-Range") == f"bytes {start}-{end}/{manifest['original_log']['bytes']}"
            length = body_headers(response, count, count)
            while True:
                block = body_read(response, min(65536, count-len(got)+1))
                if not block:
                    break
                got.extend(block)
                if len(got) > count:
                    fail("Range body cap")
            if length is not None and len(got) != length:
                fail("Truncated range")
        elif response.status == 200:
            # The signed host may ignore Range. Consume only the required prefix,
            # then hash the extracted part against the plan's original-byte pin.
            mode = "http_prefix"
            body_headers(response, MAX_LOG, manifest["original_log"]["bytes"])
            position = 0
            while position <= end:
                block = body_read(response, min(65536, end+1-position))
                if not block:
                    fail("Truncated original-log prefix")
                next_position = position+len(block)
                if next_position > start:
                    got.extend(block[max(0, start-position):])
                position = next_position
            assert position == end+1
        else:
            fail("Unexpected part HTTP status")
    finally:
        response.close()
    payload = bytes(got)
    assert pin(payload) == {k: chosen[k] for k in ("bytes", "sha256")}
    write(output/f"part-{index:02d}.bin", payload)
    write(output/"manifest.json", raw)
    download = {"mode": mode, "signed_hosts": hosts, "credential_forwarded": False,
                "body_bytes": DOWNLOADED-downloaded_before}
    write(output/"part.json", encoded({"part": chosen, "manifest": pin(raw), "download": download}))
    emit("part", payload, manifest, pin(raw), relay, part=chosen, download=download)


def main():
    def stop(*_):
        fail("Relay wall deadline")
    signal.signal(signal.SIGALRM, stop)
    signal.setitimer(signal.ITIMER_REAL, 240)
    resource.setrlimit(resource.RLIMIT_AS, (384 << 20, 384 << 20))
    resource.setrlimit(resource.RLIMIT_FSIZE, (104 << 20, 104 << 20))
    parser = argparse.ArgumentParser()
    parser.add_argument("--mode", choices=("plan", "part"), required=True)
    parser.add_argument("--part", type=int)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    script = pin(Path(__file__).read_bytes())
    assert script["sha256"] == os.environ["RELAY_SCRIPT_SHA256"]
    output = args.output.resolve()
    assert not output.exists()
    output.mkdir(parents=True)
    token = os.environ["GITHUB_TOKEN"]
    relay = relay_identity(script)
    source_api = authenticate(token, output)
    if args.mode == "plan":
        assert args.part is None
        plan(token, output, relay, source_api)
    else:
        part(token, output, relay, args.part)
    signal.setitimer(signal.ITIMER_REAL, 0)


if __name__ == "__main__":
    try:
        main()
    except BaseException as exc:
        # URLs and credentials never enter error text, including urllib exceptions.
        print("MAIN60_ORIGINAL_LOG_RELAY_FAILURE "+type(exc).__name__, flush=True)
        raise SystemExit(1)
