#!/usr/bin/env python3
"""Observe exact metadata in two pinned candidate artifacts. No search or proof replay."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import gzip
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import sys
import urllib.parse
import urllib.request
import zipfile

REPO = "vltanh/lean4-tic-tac-toe"
API = "https://api.github.com/repos/" + REPO
RUN = 48959622381
HEAD = "ca5f4e1035a1e90b63aef933835c6f62bf39add3"
PACKAGE = "exploration/recovered_second_frontier001/adversarial/generic_early91_001/recovery_candidate002"
FRAME_SHA256 = "e278f73476f432d708c948d1b33772a37ff96e585672c65baaadc56df8b9fb2c"
WRAPPER_SHA256 = "bea777bf224875bd4f20a00e0ad7e8dbfa1132d5c9e0b90109088220c1f04d5e"
SEED = {"bytes":1302493,"sha256":"515b8473913ed6e15d2d1d123edb65ee16f9b8f205c07475a3cf13dd7f69732f","records":4077}
PROFILES = {
    "reply41_axis1": {
        "job":150585688460, "artifact":16611042607,
        "artifact_name":"main24-continuation-reply41_axis1-48959622381-1",
        "zip_bytes":472358242,
        "zip_sha256":"c0be5f90c0dc63dfab6da9570f4e2a25aaab169f2430e6474c9a5845cb6e12de",
        "new_records":5124, "attempt_records":5136},
    "reply43_axis2": {
        "job":150585688493, "artifact":16611082906,
        "artifact_name":"main24-continuation-reply43_axis2-48959622381-1",
        "zip_bytes":468621697,
        "zip_sha256":"5c16ef178bb8b69575ad424717c515ac1548803e79b866ed12b4a18cda8f422b",
        "new_records":3369, "attempt_records":3444}}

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


def authorities(opener, token, profile):
    p = PROFILES[profile]
    run = api_json(opener, API + "/actions/runs/" + str(RUN), token)
    assert run["id"] == RUN and run["head_sha"] == HEAD and run["run_attempt"] == 1
    assert run["status"] == "completed" and run["conclusion"] == "success"
    assert run["repository"]["full_name"] == REPO
    job = api_json(opener, API + "/actions/jobs/" + str(p["job"]), token)
    assert job["id"] == p["job"] and job["run_id"] == RUN
    assert job["name"] == "quiet (" + profile + ")"
    assert job["status"] == "completed" and job["conclusion"] == "success"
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
    selected = {}
    integrity = {}
    with zipfile.ZipFile(path) as archive:
        infos = archive.infolist()
        names = [safe_name(x.filename.rstrip("/")) for x in infos]
        assert len(names) == len(set(names)), "Duplicate ZIP member"
        lookup = {x.filename:x for x in infos}
        assert all(not x.flag_bits & 1 for x in infos), "Encrypted ZIP member"
        def small(name, cap=1 << 20):
            safe_name(name)
            info = lookup[name]
            assert not info.is_dir() and info.file_size <= cap, "Oversized metadata"
            value = archive.read(info)
            assert len(value) == info.file_size
            selected[name] = value
            return value
        def file_pin(name):
            safe_name(name)
            info = lookup[name]
            assert not info.is_dir() and info.file_size <= 128 << 20, "Oversized snapshot input"
            sha = hashlib.sha256()
            git = hashlib.sha1(b"blob " + str(info.file_size).encode() + b"\0")
            count = 0
            with archive.open(info) as stream:
                while True:
                    block = stream.read(1 << 20)
                    if not block:
                        break
                    count += len(block)
                    sha.update(block)
                    git.update(block)
            assert count == info.file_size
            return {"bytes":count,"sha256":sha.hexdigest(),"git_blob":git.hexdigest()}
        def pinned_member(name, pin):
            actual = file_pin(name)
            assert "bytes" in pin and "sha256" in pin
            for key in ("bytes","sha256","git_blob"):
                if key in pin:
                    assert actual[key] == pin[key], "Snapshot/journal hash mismatch"
            integrity[name] = actual
            return actual
        latest = read_json(small("candidate/latest.json"))
        repo_run = PACKAGE + "/actions_runs/" + str(RUN) + "-1/" + profile + "/"
        snapshot = safe_name(latest["snapshot"])
        assert snapshot.startswith(repo_run + "candidate/snapshots/")
        relative = snapshot[len(repo_run):]
        parts = PurePosixPath(relative).parts
        assert len(parts) == 3 and parts[:2] == ("candidate","snapshots")
        assert parts[2].startswith("pass") and parts[2][4:].isdigit()
        manifest_raw = small(relative + "/manifest.json")
        checked(manifest_raw, latest["manifest"])
        manifest = read_json(manifest_raw)
        assert manifest["candidate_only"] is True and manifest["complete_source"] is False
        assert set(manifest["files"]) == {"table.json","table.coverage","classification.bin","report.json"}
        for name, pin in manifest["files"].items():
            pinned_member(relative + "/" + name, pin)
        report_raw = small(relative + "/report.json")
        checked(report_raw, manifest["files"]["report.json"])
        report = read_json(report_raw)
        assert report["candidate_only"] is True and report["complete_source"] is False
        assert type(report["covered"]) is int and 0 <= report["covered"] <= 7160245
        assert type(report["retained_originals"]) is int and report["retained_originals"] > 0
        assert isinstance(report["remaining_by_flag"], dict)
        assert all(type(v) is int and v >= 0 for v in report["remaining_by_flag"].values())
        small("candidate/inputs.json")
        authority_raw = small("authority.json")
        seed_raw = small("seed_receipt.json")
        status_raw = small("run_status.json")
        authority, seed, status = map(read_json, (authority_raw, seed_raw, status_raw))
        assert authority["format"] == "SHARED91-CONTINUATION-AUTHORITY-V1"
        assert authority["candidate_only"] is True and authority["complete_source"] is False
        assert authority["checkout_commit"] == HEAD and authority["frame_sha256"] == FRAME_SHA256
        assert authority["continuation_driver"]["sha256"] == WRAPPER_SHA256
        assert authority["historical_preflight_reused"] is True and authority["new_full_preflight_executed"] is False
        assert authority["all_34_current_preflight_input_pins_rechecked"] is True
        assert len(authority["current_inputs"]) == 34
        assert authority["saved_selectors_seeded"] is False and authority["old_local_games_replayed"] is False
        for key, value in SEED.items():
            assert authority["seed_union"][key] == value
        assert seed["format"] == "SHARED91-CONTINUATION-SEED-V1" and seed["profile"] == profile
        assert seed["candidate_only"] is True and seed["complete_source"] is False
        checked(authority_raw, seed["authority"])
        for key, value in SEED.items():
            assert seed["seed_union"][key] == value
        assert seed["saved_selectors_seeded"] is False and seed["attempt_history_seeded"] is False
        assert seed["historical_preflight_reused"] is True and seed["new_full_preflight_executed"] is False
        assert status["profile"] == profile and status["exitcode"] == 0 and "error" not in status
        assert status["candidate_only"] is True and status["complete_source"] is False
        assert status["current_pins_restored_and_rechecked"] is True
        for name, raw in (("authority.json",authority_raw),("seed_receipt.json",seed_raw),("run_status.json",status_raw)):
            assert small("continuation_export/" + name) == raw, "Exported metadata copy changed"
        export_raw = small("continuation_export/manifest.json")
        export = read_json(export_raw)
        assert export["format"] == "SHARED91-CONTINUATION-EXPORT-V1" and export["profile"] == profile
        assert export["candidate_only"] is True and export["complete_source"] is False
        assert export["seed_installed"] is True and export["completed_source_or_strategy_claim"] is False
        assert export["all_saved_original_records"] == 4077 + p["new_records"]
        assert export["new_original_records"] == p["new_records"]
        assert export["new_attempt_records"] == p["attempt_records"]
        assert export["historical_preflight_reused"] is True and export["new_full_preflight_executed"] is False
        assert export["saved_selectors_seeded"] is False and export["old_local_games_replayed"] is False
        for key, value in SEED.items():
            assert export["seed_union"][key] == value
        pinned_member("candidate/positive.jsonl", export["raw_positive"])
        pinned_member("candidate/attempts.jsonl", export["raw_attempts"])
        small("continuation_export/bounded.tail.log",262144)
        bounded = read_json(small("bounded_export/manifest.json"))
        assert bounded["format"] == "SHARED91-REMOTE-CANDIDATE-EXPORT-V1"
        assert bounded["candidate_only"] is True and bounded["complete_source"] is False
        assert bounded["completed_source_or_strategy_claim"] is False
        for name in ("candidate/latest.json",relative + "/manifest.json",relative + "/report.json"):
            checked(selected[name], bounded["files"][repo_run + name])
    summary = {
        "format":"SHARED91-CANDIDATE-ARTIFACT-OBSERVATION-V1",
        "profile":profile,"repository":REPO,"source_run":RUN,"source_run_attempt":1,
        "source_head":HEAD,"source_job":p["job"],"source_artifact":p["artifact"],
        "artifact_name":p["artifact_name"],
        "artifact_zip":{"bytes":p["zip_bytes"],"sha256":p["zip_sha256"]},
        "candidate_only":True,"complete_source":False,"completed_strategy_claimed":False,
        "latest_snapshot":snapshot,"latest_reference":meta(selected["candidate/latest.json"]),
        "reported_candidate_covered":report["covered"],
        "reported_remaining_by_flag":report["remaining_by_flag"],
        "reported_retained_originals":report["retained_originals"],
        "new_original_records":p["new_records"],"saved_original_records_including_seed":4077+p["new_records"],
        "new_attempt_records":p["attempt_records"],"seed_records":4077,
        "historical_preflight_reused":True,"historical_preflight_replayed_here":False,
        "candidate_coverage_recomputed_here":False,"cross_profile_union_coverage_claimed":False,
        "actual_certificates_checked_here":False,"source_gates_replayed":False,"git_refs_changed":False,
        "all_selected_metadata_and_four_snapshot_content_pins_checked":True,
        "snapshot_and_journal_integrity":integrity,
        "selected_files":{name:meta(raw) for name,raw in sorted(selected.items())}}
    files = []
    for name, raw in sorted(selected.items()):
        try:
            content, encoding = raw.decode("utf-8"), "utf-8"
        except UnicodeDecodeError:
            content, encoding = base64.b64encode(raw).decode("ascii"), "base64"
        files.append({"path":name,**meta(raw),"encoding":encoding,"content":content})
    bundle = encoded({"format":"SHARED91-ARTIFACT-OBSERVATION-BUNDLE-V1","summary":summary,"files":files})
    assert len(bundle) <= 4 << 20, "Oversized selected metadata bundle"
    return summary, bundle

def emit(label, value):
    print(label + " " + encoded(value).decode().rstrip(), flush=True)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--profile",choices=sorted(PROFILES),required=True)
    parser.add_argument("--output",type=Path,required=True)
    args = parser.parse_args()
    assert sys.version_info[:2] == (3,11) and os.environ["GITHUB_REPOSITORY"] == REPO
    token = os.environ["GH_TOKEN"]
    assert token and "\n" not in token
    output = args.output.resolve()
    assert not output.exists(), "Fresh observation output required"
    output.mkdir(parents=True)
    opener = urllib.request.build_opener(HTTPSRedirect())
    url = authorities(opener,token,args.profile)
    path = output / "download.zip"
    download(opener,token,url,path,args.profile)
    summary,bundle = observe(path,args.profile)
    compressed = gzip.compress(bundle,compresslevel=9,mtime=0)
    assert len(compressed) <= 524288, "Metadata too large for one bounded job log"
    (output/"observation.json").write_bytes(encoded(summary))
    (output/"metadata_bundle.json.gz").write_bytes(compressed)
    text = base64.b64encode(compressed).decode("ascii")
    chunks = [text[i:i+16384] for i in range(0,len(text),16384)]
    export = {"format":"SHARED91-ARTIFACT-OBSERVATION-EXPORT-V1","profile":args.profile,
              "raw":meta(bundle),"compressed":meta(compressed),"chunks":len(chunks),
              "candidate_only":True,"complete_source":False,"source_gates_replayed":False}
    (output/"export.json").write_bytes(encoded(export))
    emit("SHARED91_OBSERVER_REPORT",summary)
    emit("SHARED91_OBSERVER_ARCHIVE",export)
    for index,chunk in enumerate(chunks):
        emit("SHARED91_OBSERVER_CHUNK",{"profile":args.profile,"index":index,"total":len(chunks),
              "compressed_sha256":export["compressed"]["sha256"],"base64":chunk})
    path.unlink()
    emit("SHARED91_OBSERVER_DONE",{"profile":args.profile,"observation":meta(encoded(summary)),
                                  "archive":export,"candidate_only":True,"complete_source":False})

if __name__ == "__main__":
    try:
        main()
    except BaseException as exc:
        # Preserve only a non-sensitive failure class; never signed URLs or tokens.
        emit("SHARED91_OBSERVER_ERROR",{"type":type(exc).__name__,"observation_complete":False,
                                      "candidate_only":True,"complete_source":False})
        raise SystemExit(1)
