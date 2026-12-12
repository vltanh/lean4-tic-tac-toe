#!/usr/bin/env python3
"""Relay one authenticated final quiet33 candidate bundle; never replay source code."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import gzip
import hashlib
import io
import json
import math
import os
from pathlib import Path, PurePosixPath
import sys
import urllib.parse
import urllib.request
import zipfile

REPO = "vltanh/lean4-tic-tac-toe"
RUN = 48959622353
HEAD = "ca5f4e1035a1e90b63aef933835c6f62bf39add3"
JOB = 150585555460
JOB_NAME = "Bounded candidates (main_0)"
ARTIFACT = 16611201940
ARTIFACT_NAME = "quiet33-candidates-main_0-48959622353-1"
ZIP_BYTES = 25851259
ZIP_SHA256 = "05c6c24ff0dc09b017253f0e25ebe52666f28b5e67d46fa7ab9e1529d8d17402"
BASE = "5279888b1570ea6da9961609257b2dcfebdc423f"
BUNDLE_MEMBER = "final/recovery.json.gz"
SUMMARY_MEMBER = "final/summary.json"
RESUME_FILES = {"inputs.json", "positive.jsonl", "attempts.jsonl", "restart.json"}
PART_BYTES = 393216
MAX_GZIP_BYTES = 16 << 20
MAX_RAW_BYTES = 64 << 20
API = "https://api.github.com/repos/" + REPO
EXPORT_CONTRACT = {"driver":{"git_blob":"a3a5242de11b916928df6271f25cc80035398bc8","bytes":25302,"sha256":"0cd879a85de4083dc692843d8b0c1ee07eb4af25fa573835cb4f558cab338e16"},"workflow":{"git_blob":"3eb3229a8e68cbe6a06f6740a3f87df7a0edf5df","bytes":8385,"sha256":"1b8eda5a4aa6fe18f166aa0cecc8f5e4233abdd6571f04f28a2028f66195622a"},"proposal_git_blob":"db1e811119d9ca95ebc08b2bf3dcdb720dec354a"}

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

def decode(item):
    assert item["encoding"] in ("utf-8", "base64"), "Unexpected encoding"
    raw = (item["content"].encode("utf-8") if item["encoding"] == "utf-8"
           else base64.b64decode(item["content"], validate=True))
    return checked(raw, item)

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

def source_encoded(value):
    # This is the frozen producer's default-ASCII JSON encoding for lease hashes.
    return (json.dumps(value, sort_keys=True, separators=(",", ":"),
                       allow_nan=False) + "\n").encode("utf-8")

def basic_meta(raw):
    return {k: meta(raw)[k] for k in ("bytes", "sha256")}

def valid_pin(pin):
    assert isinstance(pin, dict) and set(pin) == {"bytes", "sha256"}
    assert type(pin["bytes"]) is int and pin["bytes"] >= 0
    assert isinstance(pin["sha256"], str) and len(pin["sha256"]) == 64
    assert all(c in "0123456789abcdef" for c in pin["sha256"])

def authorities(opener, token):
    run = api_json(opener, API + "/actions/runs/" + str(RUN), token)
    assert run["id"] == RUN and run["head_sha"] == HEAD and run["run_attempt"] == 1
    assert run["status"] == "completed" and run["conclusion"] == "success"
    assert run["repository"]["full_name"] == REPO
    job = api_json(opener, API + "/actions/jobs/" + str(JOB), token)
    assert job["id"] == JOB and job["run_id"] == RUN and job["head_sha"] == HEAD
    assert job["name"] == JOB_NAME
    assert job["status"] == "completed" and job["conclusion"] == "success"
    artifact = api_json(opener, API + "/actions/artifacts/" + str(ARTIFACT), token)
    assert artifact["id"] == ARTIFACT and artifact["name"] == ARTIFACT_NAME
    assert artifact["size_in_bytes"] == ZIP_BYTES and artifact["expired"] is False
    assert artifact["digest"] == "sha256:" + ZIP_SHA256
    assert artifact["workflow_run"]["id"] == RUN and artifact["workflow_run"]["head_sha"] == HEAD
    url = API + "/actions/artifacts/" + str(ARTIFACT) + "/zip"
    assert artifact["archive_download_url"] == url
    return url

def download(opener, token, url, path):
    h = hashlib.sha256()
    total = 0
    with opener.open(request(url, token), timeout=60) as response, path.open("xb") as out:
        while True:
            block = response.read(1 << 20)
            if not block:
                break
            total += len(block)
            assert total <= ZIP_BYTES, "Artifact larger than pinned ZIP"
            h.update(block)
            out.write(block)
    assert total == ZIP_BYTES and h.hexdigest() == ZIP_SHA256, "Wrong artifact ZIP"

def selected_members(archive):
    with zipfile.ZipFile(archive) as zipped:
        infos = zipped.infolist()
        assert 2 <= len(infos) <= 512
        members = {}
        for item in infos:
            name = item.filename
            safe_name(name[:-1] if item.is_dir() else name)
            assert name not in members, "Duplicate ZIP member"
            assert ((item.external_attr >> 16) & 0o170000) != 0o120000, "Symlink in ZIP"
            members[name] = item
        assert BUNDLE_MEMBER in members and SUMMARY_MEMBER in members
        for name, limit in ((BUNDLE_MEMBER, MAX_GZIP_BYTES), (SUMMARY_MEMBER, 1 << 20)):
            item = members[name]
            assert not item.is_dir() and not (item.flag_bits & 1)
            assert 0 < item.file_size <= limit
        # No extraction, no prior-round bundle, and no checkpoint.tar.gz access.
        compressed = zipped.read(BUNDLE_MEMBER)
        summary_raw = zipped.read(SUMMARY_MEMBER)
    assert 0 < len(compressed) <= MAX_GZIP_BYTES and len(summary_raw) <= 1 << 20
    with gzip.GzipFile(fileobj=io.BytesIO(compressed), mode="rb") as stream:
        raw = stream.read(MAX_RAW_BYTES + 1)
    assert 0 < len(raw) <= MAX_RAW_BYTES, "Oversized candidate JSON"
    return compressed, raw, summary_raw

def validate_bundle(compressed, raw, summary_raw):
    bundle = read_json(raw)
    summary = read_json(summary_raw)
    assert bundle["format"] == "QUIET33-CANDIDATE-RECOVERY-BUNDLE-V1"
    assert bundle["candidate_only"] is True and bundle["complete_source"] is False
    assert bundle["checkpoint"] == BASE and bundle["job"] == "main_0"
    assert bundle["frame"] == "main" and bundle["label"] == "final"
    assert bundle["error"] is None, "Successful final export required"
    assert bundle["saved_selectors_exported_as_proof"] is False
    assert bundle["historical_local_coverage_recovered"] is False
    assert type(bundle["budget_stopped"]) is bool
    assert type(bundle["passed_rounds"]) is int and 0 <= bundle["passed_rounds"] <= 8
    assert type(bundle["import_cursor"]) is int and bundle["import_cursor"] >= 0
    coverage = bundle["covered_candidates"]
    assert coverage is None or (type(coverage) is int and 0 <= coverage <= 7160245)
    assert type(bundle["seconds"]) in (int, float) and math.isfinite(bundle["seconds"])
    assert bundle["seconds"] >= 0
    assert set(bundle["prepared"]) == {"copied_inputs", "catalog"}
    for item in bundle["prepared"].values():
        valid_pin(item)
    assert set(bundle["files"]) == RESUME_FILES, "Complete resumable file set required"
    decoded = {}
    for name, item in bundle["files"].items():
        assert item["encoding"] == "utf-8" and isinstance(item["content"], str)
        assert set(item) == {"encoding", "content", "bytes", "sha256"}
        valid_pin({k: item[k] for k in ("bytes", "sha256")})
        decoded[name] = checked(item["content"].encode("utf-8"), item)
    identity = read_json(decoded["inputs.json"])
    restart = read_json(decoded["restart.json"])
    assert isinstance(identity, dict) and identity
    assert restart["format"] == "QUIET33-CANDIDATE-RESTART-V1"
    assert restart["candidate_only"] is True and restart["complete_source"] is False
    assert restart["inputs_sha256"] == hashlib.sha256(source_encoded(identity)).hexdigest()
    assert type(restart["import_cursor"]) is int
    assert restart["import_cursor"] == bundle["import_cursor"]
    assert restart["positive_prefix"] == basic_meta(decoded["positive.jsonl"])
    assert set(bundle["partial_final_journal_bytes"]) == {"positive.jsonl", "attempts.jsonl"}
    journal_info = {}
    for name in ("positive.jsonl", "attempts.jsonl"):
        value = decoded[name]
        assert not value or value.endswith(b"\n"), "Incomplete exported journal line"
        partial = bundle["partial_final_journal_bytes"][name]
        assert set(partial) == {"bytes", "raw"}
        assert type(partial["bytes"]) is int and partial["bytes"] >= 0
        valid_pin(partial["raw"])
        assert partial["raw"]["bytes"] == len(value) + partial["bytes"]
        if partial["bytes"] == 0:
            assert partial["raw"] == basic_meta(value)
        count = 0
        results = {"POSITIVE": 0, "UNKNOWN": 0}
        for line in value.splitlines():
            item = read_json(line)
            assert isinstance(item, dict)
            if name == "positive.jsonl":
                assert item["candidate_only"] is True and item["public_checked"] is True
            else:
                assert item["result"] in results
                results[item["result"]] += 1
            count += 1
        journal_info[name] = {"records": count, **basic_meta(value),
                              "excluded_partial_tail_bytes": partial["bytes"]}
        if name == "attempts.jsonl":
            journal_info[name]["recorded_results"] = results
    expected_summary = {k: v for k, v in bundle.items() if k != "files"}
    expected_summary["files"] = {name: basic_meta(value) for name, value in decoded.items()}
    expected_summary["bundle"] = {"uncompressed": basic_meta(raw), "compressed": basic_meta(compressed)}
    assert summary == expected_summary, "Final summary and bundle disagree"
    observation = {
        "candidate_only": True, "complete_source": False, "job": "main_0", "frame": "main",
        "saved_candidate_coverage": coverage, "coverage_recomputed": False,
        "passed_rounds": bundle["passed_rounds"], "budget_stopped": bundle["budget_stopped"],
        "import_cursor": bundle["import_cursor"], "journal_records": journal_info,
        "restart_lease_hash_checked": True, "prepared_pins": bundle["prepared"],
        "prepared_inputs_replayed": False, "actual_certificates_replayed": False}
    return observation

def manifest_for(compressed, raw, summary_raw, observation):
    count = math.ceil(len(compressed) / PART_BYTES)
    assert 1 <= count <= 64
    width = math.ceil(len(compressed) / count)
    assert width <= PART_BYTES
    parts = []
    for index in range(count):
        start = index * width
        end = min(start + width, len(compressed))
        assert start < end
        parts.append({"index": index, "offset": start, **meta(compressed[start:end])})
    manifest = {
        "format": "QUIET33-FINAL-READONLY-ARTIFACT-RELAY-MANIFEST-V1",
        "repository": REPO, "source_run": RUN, "source_run_attempt": 1, "source_head": HEAD,
        "source_job": JOB, "source_job_name": JOB_NAME,
        "source_artifact": ARTIFACT, "source_artifact_name": ARTIFACT_NAME,
        "artifact_zip": {"bytes": ZIP_BYTES, "sha256": ZIP_SHA256},
        "export_contract": EXPORT_CONTRACT, "checkpoint": BASE,
        "zip_member": BUNDLE_MEMBER, "summary_member": SUMMARY_MEMBER,
        "compressed": meta(compressed), "raw": meta(raw), "summary": meta(summary_raw),
        "candidate_observation": observation, "part_count": count, "parts": parts,
        "only_final_bundle_selected": True, "gzip_bytes_recompressed": False,
        "source_gates_replayed": False, "candidate_search_run": False,
        "git_refs_changed": False, "publication_performed": False,
        "relay_is_byte_authentication_not_a_new_proof_gate": True}
    return encoded(manifest)

def emit(kind, value):
    print(kind + " " + encoded(value).decode("utf-8").rstrip(), flush=True)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--mode", choices=("inspect", "part"), required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--index", type=int)
    parser.add_argument("--expected-manifest-sha256")
    args = parser.parse_args()
    assert sys.version_info[:2] == (3, 11)
    assert os.environ["GITHUB_REPOSITORY"] == REPO
    token = os.environ["GH_TOKEN"]
    assert token and "\n" not in token
    if args.mode == "inspect":
        assert args.index is None and args.expected_manifest_sha256 is None
    else:
        assert args.index is not None and 0 <= args.index < 64
        assert isinstance(args.expected_manifest_sha256, str)
        assert len(args.expected_manifest_sha256) == 64
        assert all(c in "0123456789abcdef" for c in args.expected_manifest_sha256)
    output = args.output.resolve()
    assert not output.exists(), "Fresh relay output required"
    assert not output.is_relative_to(Path(os.environ["GITHUB_WORKSPACE"]).resolve())
    output.mkdir(parents=True)
    archive = output / "download.zip"
    try:
        opener = urllib.request.build_opener(HTTPSRedirect())
        url = authorities(opener, token)
        download(opener, token, url, archive)
        compressed, raw, summary_raw = selected_members(archive)
        observation = validate_bundle(compressed, raw, summary_raw)
        manifest_raw = manifest_for(compressed, raw, summary_raw, observation)
        manifest = read_json(manifest_raw)
        manifest_pin = meta(manifest_raw)
        if args.mode == "part":
            assert args.expected_manifest_sha256 == manifest_pin["sha256"], "Changed inspection authority"
            assert args.index < manifest["part_count"]
        (output / "relay_manifest.json").write_bytes(manifest_raw)
        emit("QUIET33_FINAL_RELAY_MANIFEST", {"manifest": manifest_pin, **manifest})
        if args.mode == "inspect":
            (output / "summary.json").write_bytes(summary_raw)
            (output / "recovery.json.gz").write_bytes(compressed)
            matrix = {"include": [{"index": part["index"]} for part in manifest["parts"]]}
            with Path(os.environ["GITHUB_OUTPUT"]).open("a", encoding="utf-8") as stream:
                stream.write("matrix=" + json.dumps(matrix, separators=(",", ":")) + "\n")
                stream.write("manifest_sha256=" + manifest_pin["sha256"] + "\n")
        else:
            part = manifest["parts"][args.index]
            value = compressed[part["offset"]:part["offset"] + part["bytes"]]
            checked(value, part)
            (output / ("part_%03d.bin" % args.index)).write_bytes(value)
            payload = base64.b64encode(value).decode("ascii")
            chunks = [payload[i:i + 16384] for i in range(0, len(payload), 16384)]
            emit("QUIET33_FINAL_RELAY_PART", {
                "manifest_sha256": manifest_pin["sha256"],
                "compressed_sha256": manifest["compressed"]["sha256"],
                "part_count": manifest["part_count"], "chunks": len(chunks), **part})
            for index, chunk in enumerate(chunks):
                emit("QUIET33_FINAL_RELAY_CHUNK", {
                    "part": args.index, "index": index, "total": len(chunks),
                    "part_sha256": part["sha256"], "base64": chunk})
        emit("QUIET33_FINAL_RELAY_DONE", {
            "mode": args.mode, "part": args.index, "manifest": manifest_pin,
            "candidate_only": True, "complete_source": False, "source_gates_replayed": False})
    finally:
        if archive.exists():
            archive.unlink()

if __name__ == "__main__":
    try:
        main()
    except BaseException as exc:
        # Never expose authentication headers or signed redirect URLs in tracebacks.
        emit("QUIET33_FINAL_RELAY_ERROR", {"type": type(exc).__name__, "complete_relay": False})
        raise SystemExit(1)
