"""Serial bounded discovery processes and a capped, diagnostic-only log export."""
if not __debug__:
    raise RuntimeError("Assertions required")

import argparse
import base64
import gzip
import hashlib
import json
import os
from pathlib import Path
import signal
import subprocess
import sys
import time

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
MAX_RAW = 32 << 20
MAX_GZIP = 8 << 20
MAX_LOG = 128 << 10


def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"), allow_nan=False)+"\n").encode()


def pin(raw):
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}


def atomic(path, value):
    raw = encoded(value)
    assert len(raw) <= 64 << 10
    temporary = path.with_name(path.name+".next")
    with temporary.open("wb") as stream:
        assert stream.write(raw) == len(raw)
        stream.flush()
        os.fsync(stream.fileno())
    temporary.replace(path)


def group_rss(group):
    total = 0
    members = []
    for path in Path("/proc").iterdir():
        if not path.name.isdigit():
            continue
        pid = int(path.name)
        try:
            if os.getpgid(pid) != group:
                continue
            members.append(pid)
            for line in (path/"status").read_text().splitlines():
                if line.startswith("VmRSS:"):
                    total += int(line.split()[1])
                    break
        except (FileNotFoundError, ProcessLookupError):
            pass
    return total, members


def stop_group(process):
    for sig, seconds in ((signal.SIGTERM, 2.0), (signal.SIGKILL, 3.0)):
        try:
            os.killpg(process.pid, sig)
        except ProcessLookupError:
            pass
        end = time.monotonic()+seconds
        while time.monotonic() < end:
            process.poll()
            _, members = group_rss(process.pid)
            if not members:
                break
            time.sleep(0.1)
    try:
        process.wait(timeout=1)
    except subprocess.TimeoutExpired:
        return False
    return not group_rss(process.pid)[1]


def managed(output, task, number, seconds, rss_limit):
    log = output/f"{task}-{number}.log"
    command = [sys.executable, "-B", str(HERE/"worker.py"), "--task", task,
               "--pass-number", str(number), "--output", str(output)]
    started = time.monotonic()
    peak = 0
    reason = None
    with log.open("wb") as stream:
        process = subprocess.Popen(command, cwd=ROOT, stdout=stream, stderr=subprocess.STDOUT,
                                   start_new_session=True, env={**os.environ, "PYTHONDONTWRITEBYTECODE": "1"})
        try:
            while process.poll() is None:
                rss, _ = group_rss(process.pid)
                peak = max(peak, rss)
                if time.monotonic()-started > seconds:
                    reason = "process_wall_cap"
                elif rss > rss_limit:
                    reason = "process_group_rss_cap"
                elif log.stat().st_size > MAX_LOG:
                    reason = "process_log_cap"
                if reason:
                    break
                time.sleep(0.2)
        finally:
            stopped = stop_group(process)
    if log.stat().st_size > MAX_LOG:
        with log.open("r+b") as stream:
            stream.truncate(MAX_LOG)
        reason = reason or "process_log_cap"
    row = {"task": task, "pass": number, "returncode": process.returncode,
           "stop_reason": reason, "all_children_stopped": stopped,
           "seconds": time.monotonic()-started, "peak_process_group_rss_kib": peak,
           "wall_cap_seconds": seconds, "rss_cap_kib": rss_limit}
    print(json.dumps({"phase": "process", **row}, sort_keys=True), flush=True)
    return row


def export(output, report):
    # Only small regular UTF-8 output files are accepted. Build libraries stay outside.
    files = {}
    total = 0
    skipped = []
    paths = sorted(p for p in output.rglob("*") if p.is_file())
    if len(paths) > 512:
        raise RuntimeError("Discovery export file-count cap")
    for path in paths:
        assert not path.is_symlink()
        rel = str(path.relative_to(output))
        assert ".." not in Path(rel).parts and not rel.startswith("/")
        if path.name.endswith(".next"):
            skipped.append(rel)
            continue
        size = path.stat().st_size
        if size > 2 << 20 or total+size > MAX_RAW:
            skipped.append(rel)
            continue
        raw = path.read_bytes()
        assert len(raw) == size
        # Logs may end mid-UTF8 if capped; base64 keeps every retained byte exact.
        files[rel] = {**pin(raw), "base64": base64.b64encode(raw).decode("ascii")}
        total += size
    bundle = {"format": "COMPANION-DISCOVERY-BUNDLE-V1", "candidate_only": True,
              "complete_source": False, "ordinary_opening_complete": False,
              "output": str(output.relative_to(ROOT)), "source": report["source"],
              "members": files, "member_bytes": total, "skipped_files": skipped,
              "all_children_stopped": all(row["all_children_stopped"] for row in report["processes"])}
    raw = encoded(bundle)
    assert len(raw) <= 48 << 20
    compressed = gzip.compress(raw, compresslevel=6, mtime=0)
    assert len(compressed) <= MAX_GZIP
    header = {"format": "COMPANION-DISCOVERY-LOG-V1", "candidate_only": True,
              "complete_source": False, "gzip": pin(compressed), "raw": pin(raw),
              "members": len(files), "member_bytes": total, "skipped_files": skipped,
              "chunk_characters": 8192}
    text = base64.b64encode(compressed).decode("ascii")
    assert len(text) <= 12 << 20
    print("COMPANION_DISCOVERY_BEGIN "+encoded(header).decode().strip(), flush=True)
    for i, start in enumerate(range(0, len(text), 8192)):
        print(f"COMPANION_DISCOVERY_CHUNK {i} "+text[start:start+8192], flush=True)
    print("COMPANION_DISCOVERY_END "+hashlib.sha256(compressed).hexdigest(), flush=True)


def main(output):
    output = output.resolve()
    assert output.is_relative_to(HERE/"runs") and not output.exists()
    output.mkdir(parents=True)
    source = {"run_id": int(os.environ["GITHUB_RUN_ID"]),
              "run_attempt": int(os.environ["GITHUB_RUN_ATTEMPT"]),
              "head_sha": os.environ["GITHUB_SHA"],
              "workflow_path": ".github/workflows/hard131268_early24_discovery001.yml",
              "inputs": pin((HERE/"pins.json").read_bytes()),
              "candidate_only": True, "complete_source": False}
    report = {"format": "COMPANION-DISCOVERY-DRIVER-V1", "candidate_only": True,
              "complete_source": False, "source": source, "processes": [],
              "error": None, "plan": [["prepare", 1]]+[[name, p] for p in (1, 2)
                              for name in ("h7", "virtual_x32", "virtual_x34")]+[["finalize", 1]]}
    atomic(output/"source.json", source)
    try:
        for task, number in report["plan"]:
            wall = {"prepare": 120, "finalize": 30, "h7": 210, "virtual_x32": 160, "virtual_x34": 100}[task]
            row = managed(output, task, number, wall,
                          393216 if task == "prepare" else 245760)
            report["processes"].append(row)
            atomic(output/"driver_report.json", report)
            if not row["all_children_stopped"]:
                raise RuntimeError("Unreaped discovery process group; no later process may start")
            if task == "prepare" and (row["returncode"] != 0 or row["stop_reason"]):
                raise RuntimeError("Pinned preparation failed")
    except BaseException as exc:
        report["error"] = {"type": type(exc).__name__, "message": str(exc)[:500]}
        raise
    finally:
        atomic(output/"driver_report.json", report)
        export(output, report)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path, required=True)
    main(parser.parse_args().output)
