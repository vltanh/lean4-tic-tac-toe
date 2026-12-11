"""Bounded adaptive discovery; candidate token arrays only schedule queries."""
import argparse, hashlib, json, subprocess, sys
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())

def read(path):
    return json.loads(path.read_text())

def pin(path):
    raw = path.read_bytes()
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}

def relative(path):
    return path.resolve().relative_to(ROOT).as_posix()

def write_new(path, value):
    raw = (json.dumps(value,sort_keys=True,separators=(",",":"))+"\n").encode()
    if path.exists():
        raise ValueError("Adaptive task already exists")
    path.parent.mkdir(parents=True,exist_ok=True)
    path.write_bytes(raw)

def main(args):
    if not 1 <= args.cycles <= 16 or not 1 <= args.task_count <= 4096:
        raise ValueError("Bounded cycle/task limits")
    if not 1 <= args.shards <= 8 or not 0 <= args.shard < args.shards:
        raise ValueError("Bounded shard index")
    directory = args.destination.resolve()
    directory.relative_to(HERE)
    directory.mkdir(parents=True,exist_ok=True)
    baseline = HERE/"propagation001"
    attempted = Counter()
    history=set(directory.glob("native*/attempts.jsonl"))
    history.update((HERE/"adaptive003").glob("native*/attempts.jsonl"))
    for path in sorted(history):
        for line in path.read_bytes().splitlines(keepends=True):
            if line.endswith(b"\n"):
                attempted[json.loads(line)["index"]] += 1
    for iteration in range(args.cycles):
        latest = read(baseline/"latest.json")
        snapshot = (ROOT/latest["snapshot"]).resolve()
        snapshot.relative_to(baseline)
        if pin(snapshot/"manifest.json") != latest["manifest"]:
            raise ValueError("Latest manifest mismatch")
        manifest = read(snapshot/"manifest.json")
        for name, expected in manifest["files"].items():
            if pin(snapshot/name) != expected:
                raise ValueError("Latest candidate data mismatch")
        table = read(snapshot/"table.json")
        if table["complete_source_claim"] is not False:
            raise ValueError("Candidate scope required")
        raw = (snapshot/"table.coverage").read_bytes()
        flags = (snapshot/"classification.bin").read_bytes()
        if len(raw) != 4*len(flags) or len(flags) != 246905:
            raise ValueError("Candidate array shape")
        uncovered = [i for i in range(len(flags))
                     if i % args.shards == args.shard and flags[i] != 1
                     and int.from_bytes(raw[4*i:4*i+4],"little") == 0]
        uncovered.sort(key=lambda i:(flags[i] != 0, attempted[i], i))
        if not uncovered:
            print("Candidate shard filled; full source and final fresh gate remain required.",flush=True)
            break
        task_indices = sorted(uncovered[:args.task_count])
        number = 1
        while (directory/f"task{number:03d}.json").exists():
            number += 1
        task = directory/f"task{number:03d}.json"
        write_new(task,{"format":"TAKE31-FINITE-TASK-V1","frame":table["frame"],
                       "candidate_search_only":True,"indices":task_indices,
                       "candidate_baseline":pin(snapshot/"table.json"),
                       "scheduling_tokens_are_not_proof":True})
        output = directory/f"native{number:03d}"
        command = [sys.executable,"-B","-u",str(HERE/"remote_expanded.py"),"run",str(task),
                   "--destination",str(output),"--seconds","170","--queries","2048",
                   "--query-seconds","0.8","--seed-trials","0","--growth","2",
                   "--nodes","100000","--max-replies","6","--seed",str(71300+10000*args.shard+number),
                   "--mask-file",str(HERE/"reframed_catalog001.json"),
                   "--mask-file",str(snapshot/"table.json")]
        subprocess.run(command,check=True,cwd=ROOT)
        attempt_path = output/"attempts.jsonl"
        if attempt_path.exists():
            for line in attempt_path.read_bytes().splitlines(keepends=True):
                if line.endswith(b"\n"):
                    attempted[json.loads(line)["index"]] += 1
        original_snapshot = ROOT/read(output/"latest.json")["snapshot"]
        command = [sys.executable,"-B","-u",str(HERE/"propagate.py"),
                   "--destination",str(baseline),"--source",str(original_snapshot/"allocations.json"),
                   "--seconds","170","--rows","8192","--task-count","512"]
        subprocess.run(command,check=True,cwd=ROOT)
        after = ROOT/read(baseline/"latest.json")["snapshot"]
        result = read(after/"table.json")
        print("ADAPTIVE_TAKE31_STATUS "+json.dumps({
            "cycle":iteration+1,"shard":args.shard,"shards":args.shards,"task":relative(task),
            "candidate_positions":result["candidate_positions"],
            "required_nonwinning":246904,"originals":len(result["supports"]),
            "complete_source_claim":False},sort_keys=True),flush=True)

if __name__ == "__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--destination",type=Path,required=True)
    parser.add_argument("--cycles",type=int,default=8)
    parser.add_argument("--task-count",type=int,default=384)
    parser.add_argument("--shard",type=int,default=0)
    parser.add_argument("--shards",type=int,default=1)
    main(parser.parse_args())
