"""Run isolated forced-book shards; preserve originals and inspect real coverage."""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
import argparse
import ast
import json
import os
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
BASE = ROOT/"exploration/recovered_last4_forced"
def run(ghost,residue):
    sys.path.insert(0,str(BASE))
    for path in BASE.glob("*.py"):
        ast.parse(path.read_text(),filename=str(path))
    import domains as d
    import common,marking
    common.engine.build()
    marking.build()
    subprocess.run([sys.executable,"-B",str(BASE/"domains.py")],cwd=ROOT,check=True)
    work = BASE/"work"
    frame = d.frame(ghost)
    selected = [i for i in frame["parents"] if i%4 == residue]
    assert selected
    tag = os.environ.get("CI_RUN_ID","local")
    common_args = [
        "--ghost",str(ghost),"--modulus","4","--residue",str(residue),
        "--output",str(work),
        "--masks",str(ROOT/"exploration/recovered_opening_global/last4/h7_pilot/rich_masks001.json"),
        "--originals",str(BASE/"recovered_tail_rows.json"),
        "--originals",str(ROOT/"exploration/recovery_checkpoint/literal_B/book.json"),
        "--originals",str(ROOT/"exploration/recovery_checkpoint/literal_C_native_complete.json"),
        "--originals",str(BASE/"inputs/literal_A.json"),
        "--quiet-manifest",str(ROOT/"exploration/recovery_checkpoint/forced112_quiet_lookup.json"),
        "--query-seconds","2","--replies","5","--growth","12",
        "--nodes","1000000","--options","768","--local-calls","300000",
        "--per-parent-queries","36","--log-positives"]
    for turn in range(13):
        smoke = turn == 0
        snapshot = f"ci{tag}_{ghost}_{residue}_{turn:02d}"
        command = [sys.executable,"-B","-u",str(BASE/"worker.py"),*common_args,
                   "--snapshot",snapshot,"--seconds","20" if smoke else "170",
                   "--queries","2" if smoke else "300",
                   "--seed",str(12304100+10000*ghost+1000*residue+73*turn)]
        if smoke:
            command += ["--indices",str(selected[0])]
        subprocess.run(command,cwd=ROOT,check=True)
        counts = {}
        for index in selected:
            folder = work/f"ghost{ghost}"/f"parent{index}"
            pointer = folder/"latest.json"
            if pointer.is_file():
                data = json.loads(pointer.read_text())
                counts[index] = int(data["candidate_covered"])
            else:
                counts[index] = 0
        result = {"candidate_only":True,"complete_source":False,"ghost":ghost,
                  "residue":residue,"modulus":4,"selected_parents":len(selected),
                  "complete_parents":sum(n==111 for n in counts.values()),
                  "covered_leaves":sum(counts.values()),"required_leaves":111*len(selected),
                  "per_parent_coverage":counts}
        print("FORCED112_CI_PROGRESS "+json.dumps(result,sort_keys=True),flush=True)
        if result["complete_parents"] == len(selected):
            break
    (work/f"summary_{ghost}_{residue}.json").write_text(json.dumps(result,sort_keys=True,indent=2)+"\n")
    print("FORCED112_CI_FINAL "+json.dumps(result,sort_keys=True),flush=True)

def aggregate():
    sys.path.insert(0,str(BASE))
    import domains as d
    work = BASE/"work"
    counts = {}
    for ghost in d.GHOSTS:
        for index in d.frame(ghost)["parents"]:
            path = work/f"ghost{ghost}"/f"parent{index}"/"latest.json"
            counts[f"{ghost}:{index}"] = json.loads(path.read_text())["candidate_covered"] if path.is_file() else 0
    complete = all(n==111 for n in counts.values()) and len(counts)==112
    summary = {"candidate_only":True,"complete_source":False,"complete_third":False,
               "complete_parents":sum(n==111 for n in counts.values()),
               "required_parents":112,"covered_leaves":sum(counts.values()),
               "required_leaves":12432,
               "unresolved_parents":{i:n for i,n in counts.items() if n!=111}}
    if complete:
        output = BASE/"complete_native001"
        subprocess.run([sys.executable,"-B","-u",str(BASE/"export.py"),
                        "--work",str(work),"--output",str(output)],cwd=ROOT,check=True)
        subprocess.run([sys.executable,"-B","-u",str(BASE/"verify.py"),
                        "--source",str(output/"source.json"),
                        "--report",str(output/"verified.json")],cwd=ROOT,check=True)
        import hashlib
        for path in sorted(output.glob("*.json")):
            raw = path.read_bytes()
            content = raw.decode()
            chunks = [content[i:i+12000] for i in range(0,len(content),12000)]
            for part,text in enumerate(chunks):
                print("FORCED112_PROOF_CHUNK "+json.dumps(
                    {"name":path.name,"content":text,"part":part,"total":len(chunks),
                     "sha256":hashlib.sha256(raw).hexdigest(),"bytes":len(raw)},
                    sort_keys=True),flush=True)
        summary["complete_source"] = True
        summary["candidate_only"] = False
    (BASE/"aggregate_summary.json").write_text(json.dumps(summary,sort_keys=True,indent=2)+"\n")
    print("FORCED112_AGGREGATE "+json.dumps(summary,sort_keys=True),flush=True)

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--ghost",type=int,choices=(41,83))
    parser.add_argument("--residue",type=int,choices=range(4))
    parser.add_argument("--aggregate",action="store_true")
    args = parser.parse_args()
    if args.aggregate:
        assert args.ghost is None and args.residue is None
        aggregate()
    else:
        assert args.ghost is not None and args.residue is not None
        run(args.ghost,args.residue)
