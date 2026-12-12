#!/usr/bin/env python3
"""Relay exact bytes from one authenticated completed Actions artifact; no proof replay."""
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
RUN = 48957228457
HEAD = "b0e2c64be5a6921c3cdcffbdfc80ebdbce0a9fe8"
ARTIFACT = 16610581743
ARTIFACT_NAME = "second30-canonical-continue-48957228457-1"
ZIP_BYTES = 123055997
ZIP_SHA256 = "f7de0bc4ec5200955a502f18b21f23414e6c9bcbd1e49d9fed237b44570f8655"
PREFIX = "ordinary-5x5x5/recovered_second_1_30/"
PUBLIC = "c7c2b073bb0961c805b8a913c720519af96573ab"
SOURCE = "99c73aaf4c3cfc9dada65033abebb178c1456e94"
PRIOR_RUN = 48951337010
PENDING = {"early33_controller", "early91_controller", "normal_prefix",
           "collision_controller", "early0_controller", "second30", "second94", "inventory659"}
GATES = [["normal_double","ordinary-5x5x5/recovered_second_1_30/adversarial/normal/double_verified.json","complete_source"],["normal_guards","ordinary-5x5x5/recovered_second_1_30/adversarial/normal/guards/complete/verified.json","complete_source"],["normal_controller","ordinary-5x5x5/recovered_second_1_30/adversarial/normal/controller_proof/verified.json","complete_normal_controller"],["early33_endpoint","ordinary-5x5x5/recovered_second_1_30/winning_attack/early33_endpoint/source_proof/complete/endpoint/verified.json","complete_source"],["early33_midpoint","ordinary-5x5x5/recovered_second_1_30/winning_attack/early33_midpoint/source_proof/complete/midpoint/verified.json","complete_source"],["early33_intercepted4","ordinary-5x5x5/recovered_second_1_30/winning_attack/early33_intercepted4/source_proof/complete/intercepted4/verified.json","complete_source"],["early33_main","ordinary-5x5x5/recovered_second_1_30/winning_attack/early33_main/source_proof/complete/verified.json","complete_source"],["early33_controller","ordinary-5x5x5/recovered_second_1_30/winning_attack/early33_controller/verified.json","complete_ordinary_fifth_family"],["early91_corner","ordinary-5x5x5/recovered_second_1_30/adversarial/early91/source_proof/complete/corner/verified.json","complete_source"],["early91_force90","ordinary-5x5x5/recovered_second_1_30/adversarial/early91/source_proof/complete/force90/verified.json","complete_source"],["early91_force92","ordinary-5x5x5/recovered_second_1_30/adversarial/early91/source_proof/complete/force92/verified.json","complete_source"],["early91_force94","ordinary-5x5x5/recovered_second_1_30/adversarial/early91/source_proof/complete/force94/verified.json","complete_source"],["early91_main24","ordinary-5x5x5/recovered_second_1_30/adversarial/early91/source_proof/complete/main24/verified.json","complete_source"],["early91_controller","ordinary-5x5x5/recovered_second_1_30/adversarial/early91/controller_proof/verified.json","complete_ordinary_family"],["normal_prefix","ordinary-5x5x5/recovered_second_1_30/adversarial/normal_prefix/verified.json","complete_normal_fourth_family"],["collision_ghost43","ordinary-5x5x5/recovered_second_1_30/components/collision/source_proof/complete/ghost43/verified.json","complete_source"],["collision_ghost81","ordinary-5x5x5/recovered_second_1_30/components/collision/source_proof/complete/ghost81/verified.json","complete_source"],["collision_ghost100","ordinary-5x5x5/recovered_second_1_30/components/collision/source_proof/complete/ghost100/verified.json","complete_source"],["collision_both43_81","ordinary-5x5x5/recovered_second_1_30/components/collision/source_proof/complete/both43_81/verified.json","complete_source"],["collision_both43_100","ordinary-5x5x5/recovered_second_1_30/components/collision/source_proof/complete/both43_100/verified.json","complete_source"],["collision_controller","ordinary-5x5x5/recovered_second_1_30/components/collision/controller_proof/verified.json","complete_fourth"],["early0_ordinary_union","ordinary-5x5x5/recovered_second_1_30/root_early0/h7_preemptive/ordinary_union/verified.json","complete_ordinary_adapter"],["early0_main60","ordinary-5x5x5/recovered_second_1_30/root_early0/h7_preemptive/source_proof/complete/main60/verified.json","complete_source"],["early0_force90","ordinary-5x5x5/recovered_second_1_30/root_early0/h7_preemptive/source_proof/complete/force90/verified.json","complete_source"],["early0_force60_owned91","ordinary-5x5x5/recovered_second_1_30/root_early0/h7_preemptive/source_proof/complete/force60_owned91/verified.json","complete_source"],["early0_force90_owned91","ordinary-5x5x5/recovered_second_1_30/root_early0/h7_preemptive/source_proof/complete/force90_owned91/verified.json","complete_source"],["early0_early33_93","ordinary-5x5x5/recovered_second_1_30/root_early0/h7_preemptive/source_proof/complete/early33_93/verified.json","complete_source"],["early0_early33_owned93","ordinary-5x5x5/recovered_second_1_30/root_early0/h7_preemptive/source_proof/complete/early33_owned93/verified.json","complete_source"],["early0_early33_owned93_24","ordinary-5x5x5/recovered_second_1_30/root_early0/h7_preemptive/source_proof/complete/early33_owned93_24/verified.json","complete_source"],["early0_early91_owned93","ordinary-5x5x5/recovered_second_1_30/root_early0/h7_preemptive/source_proof/complete/early91_owned93/verified.json","complete_source"],["early0_early91_owned93_24","ordinary-5x5x5/recovered_second_1_30/root_early0/h7_preemptive/source_proof/complete/early91_owned93_24/verified.json","complete_source"],["early0_both33_120_preempt60","ordinary-5x5x5/recovered_second_1_30/root_early0/h7_preemptive/source_proof/complete/both33_120_preempt60/verified.json","complete_source"],["early0_both33_120_force90","ordinary-5x5x5/recovered_second_1_30/root_early0/h7_preemptive/source_proof/complete/both33_120_force90/verified.json","complete_source"],["early0_both91_120_preempt60","ordinary-5x5x5/recovered_second_1_30/root_early0/h7_preemptive/source_proof/complete/both91_120_preempt60/verified.json","complete_source"],["early0_both91_120_force90","ordinary-5x5x5/recovered_second_1_30/root_early0/h7_preemptive/source_proof/complete/both91_120_force90/verified.json","complete_source"],["early0_controller","ordinary-5x5x5/recovered_second_1_30/root_early0/controller_proof/verified.json","complete_third_position"],["second30","ordinary-5x5x5/recovered_second_1_30/root_opening30/verified.json","complete_second_position"],["second94","ordinary-5x5x5/recovered_second_1_30/root_second94/verified.json","complete_second_position"],["inventory659","ordinary-5x5x5/recovered_second_1_30/inventory_closure001/verified.json","complete_inventory_union"]]
PART_BYTES = 524288
MAX_RAW_BYTES = 192 << 20
API = "https://api.github.com/repos/" + REPO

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

def authorities(opener, token):
    run = api_json(opener, API + "/actions/runs/" + str(RUN), token)
    assert run["id"] == RUN and run["head_sha"] == HEAD and run["run_attempt"] == 1
    assert run["status"] == "completed" and run["conclusion"] == "success"
    assert run["repository"]["full_name"] == REPO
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

def complete_bundle(path):
    with zipfile.ZipFile(path) as archive:
        members = archive.infolist()
        names = [safe_name(item.filename) for item in members]
        assert len(names) == len(set(names)) == 3
        assert set(names) == {"summary.json", "second30_recovery.tar.gz", "text_bundle.json.gz"}
        assert all(not item.is_dir() and not item.flag_bits & 1 for item in members)
        assert archive.getinfo("summary.json").file_size <= 2 << 20
        assert archive.getinfo("text_bundle.json.gz").file_size <= 64 << 20
        summary_raw = archive.read("summary.json")
        compressed = archive.read("text_bundle.json.gz")
    with gzip.GzipFile(fileobj=io.BytesIO(compressed), mode="rb") as stream:
        raw = stream.read(MAX_RAW_BYTES + 1)
    assert len(raw) <= MAX_RAW_BYTES, "Oversized text bundle"
    bundle = read_json(raw)
    assert bundle["format"] == "SECOND30-CONTINUATION-TEXT-BUNDLE-V1"
    summary = bundle["summary"]
    assert summary == read_json(summary_raw), "ZIP and bundle summaries differ"
    expected = {item[0] for item in GATES}
    assert len(expected) == 39
    assert summary["format"] == "SECOND30-ACTIONS-RECOVERY-EXPORT-V1"
    assert summary["complete_canonical_replay"] is True and summary["gates_expected"] == 39
    assert len(summary["gates_passed"]) == 39 and set(summary["gates_passed"]) == expected
    assert summary["gates_failed"] == {} and summary["error"] is None
    assert summary["omitted_changed_or_unavailable_files"] == {}
    assert summary["public_base"] == PUBLIC and summary["completed_source_commit"] == SOURCE
    assert summary["prior_fresh_actions_run"] == PRIOR_RUN
    assert summary["historical_research_receipts_adopted"] is False
    assert summary["all_39_replayed_in_this_run"] is False
    assert summary["git_refs_or_publication_mutated"] is False
    prior = summary["prior_fresh_canonical_receipts_revalidated"]
    assert len(prior) == 31 and set(prior) == expected - PENDING
    for field in ("new_gates_scheduled_here", "new_gates_passed_here"):
        assert len(summary[field]) == 8 and set(summary[field]) == PENDING
    files = {}
    for item in bundle["files"]:
        name = safe_name(item["path"])
        assert name.startswith(PREFIX) and name not in files
        value = decode(item)
        checked(value, summary["files"][name])
        files[name] = value
    assert set(files) == set(summary["files"]) and len(files) == 212
    release_path = PREFIX + "release.json"
    release_raw = files[release_path]
    release = read_json(release_raw)
    assert release["format"] == "SECOND30-CANONICAL-PUBLIC-RELEASE-V1"
    for field in ("complete_canonical_replay", "all_39_receipts_fresh",
                  "all_proof_inputs_public", "initializer_presence_and_absence_frozen"):
        assert release[field] is True
    assert release["historical_receipts_installed"] is False and release["public_base"] == PUBLIC
    assert set(release["proof_files"]) | {release_path} == set(files)
    assert release["proof_file_count"] == len(release["proof_files"]) == 211
    for name, pin in release["proof_files"].items():
        checked(files[name], pin)
    comparisons = {item["gate"]: item for item in release["semantic_relocation_comparisons"]}
    assert len(release["semantic_relocation_comparisons"]) == len(comparisons) == 39
    assert set(comparisons) == expected
    new_receipts = {}
    for ident, name, field in GATES:
        comparison = comparisons[ident]
        assert comparison["canonical_receipt"]["path"] == name
        checked(files[name], comparison["canonical_receipt"])
        assert comparison["all_other_semantic_fields_exact"] is True
        assert comparison["complete_field"] == field
        assert comparison["mode"] == ("module" if ident == "early33_controller" else "file")
        receipt = read_json(files[name])
        assert receipt[field] is True and receipt.get("unresolved", []) == []
        assert isinstance(receipt["proof_inputs"], dict) and receipt["proof_inputs"]
        if ident in PENDING:
            new_receipts[ident] = {"path": name, **meta(files[name])}
    for name, item in bundle["recovery_files"].items():
        safe_name(name)
        decode(item)
    return compressed, raw, summary_raw, release_raw, new_receipts

def manifest_for(compressed, raw, summary_raw, release_raw, new_receipts):
    count = max(16, math.ceil(len(compressed) / PART_BYTES))
    assert count <= 128, "Too many relay parts"
    width = math.ceil(len(compressed) / count)
    assert width <= PART_BYTES
    parts = []
    for index in range(count):
        start = index * width
        end = min(start + width, len(compressed))
        assert start < end
        parts.append({"index": index, "offset": start, **meta(compressed[start:end])})
    manifest = {
        "format": "SECOND30-READONLY-ARTIFACT-RELAY-MANIFEST-V1",
        "repository": REPO, "source_run": RUN, "source_run_attempt": 1, "source_head": HEAD,
        "source_artifact": ARTIFACT, "source_artifact_name": ARTIFACT_NAME,
        "artifact_zip": {"bytes": ZIP_BYTES, "sha256": ZIP_SHA256},
        "zip_member": "text_bundle.json.gz", "compressed": meta(compressed), "raw": meta(raw),
        "raw_within_frozen_publication_guard_96MiB_cap": len(raw) <= 96 << 20,
        "summary": meta(summary_raw), "release": meta(release_raw),
        "canonical_file_count": 212, "complete39_metadata_checked": True,
        "prior_fresh_actions_run": PRIOR_RUN, "prior_fresh_receipts": 31,
        "new_fresh_receipts": new_receipts, "part_count": count, "parts": parts,
        "old_public_proof_archives_replayed": False, "source_gates_replayed": False,
        "git_refs_changed": False, "publication_performed": False,
        "relay_is_byte_authentication_not_a_new_proof_gate": True}
    return encoded(manifest)

def emit(kind, value):
    print(kind + " " + encoded(value).decode().rstrip(), flush=True)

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
    output = args.output.resolve()
    assert not output.exists(), "Fresh relay output required"
    output.mkdir(parents=True)
    opener = urllib.request.build_opener(HTTPSRedirect())
    archive = output / "download.zip"
    url = authorities(opener, token)
    download(opener, token, url, archive)
    compressed, raw, summary_raw, release_raw, new_receipts = complete_bundle(archive)
    manifest_raw = manifest_for(compressed, raw, summary_raw, release_raw, new_receipts)
    manifest = read_json(manifest_raw)
    manifest_pin = meta(manifest_raw)
    (output / "relay_manifest.json").write_bytes(manifest_raw)
    emit("SECOND30_RELAY_MANIFEST", {"manifest": manifest_pin, **manifest})
    if args.mode == "inspect":
        assert args.index is None and args.expected_manifest_sha256 is None
        (output / "summary.json").write_bytes(summary_raw)
        (output / "release.json").write_bytes(release_raw)
        (output / "text_bundle.json.gz").write_bytes(compressed)
        matrix = {"include": [{"index": x["index"]} for x in manifest["parts"]]}
        with Path(os.environ["GITHUB_OUTPUT"]).open("a", encoding="utf-8") as stream:
            stream.write("matrix=" + json.dumps(matrix, separators=(",", ":")) + "\n")
            stream.write("manifest_sha256=" + manifest_pin["sha256"] + "\n")
    else:
        assert args.expected_manifest_sha256 == manifest_pin["sha256"], "Changed inspection authority"
        assert args.index is not None and 0 <= args.index < manifest["part_count"]
        part = manifest["parts"][args.index]
        value = compressed[part["offset"]:part["offset"] + part["bytes"]]
        checked(value, part)
        (output / ("part_%03d.bin" % args.index)).write_bytes(value)
        text = base64.b64encode(value).decode("ascii")
        chunks = [text[i:i + 16384] for i in range(0, len(text), 16384)]
        emit("SECOND30_RELAY_PART", {"manifest_sha256": manifest_pin["sha256"],
                                    "compressed_sha256": manifest["compressed"]["sha256"],
                                    "part_count": manifest["part_count"], "chunks": len(chunks), **part})
        for index, chunk in enumerate(chunks):
            emit("SECOND30_RELAY_CHUNK", {"part": args.index, "index": index, "total": len(chunks),
                                         "part_sha256": part["sha256"], "base64": chunk})
    archive.unlink()
    emit("SECOND30_RELAY_DONE", {"mode": args.mode, "part": args.index,
                                "manifest": manifest_pin, "source_gates_replayed": False})

if __name__ == "__main__":
    try:
        main()
    except BaseException as exc:
        # Do not leak signed redirect URLs or authentication headers in tracebacks.
        emit("SECOND30_RELAY_ERROR", {"type": type(exc).__name__, "complete_relay": False})
        raise SystemExit(1)
