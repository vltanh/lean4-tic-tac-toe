"""Targeted stronger flat search, followed by complete public replay if supplied."""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
import argparse
import ast
import hashlib
import json
import os
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[2]
BASE = ROOT/"exploration/recovered_opening_global/last4/components_controller"
IMPORTS = {"both_primary_63":{"path":"exploration/recovery_checkpoint/fiber_native001_both_primary_63.jsonl","sha256":"664027f2e47a88ae6cf74a3fd1833141fb24d1844d57b18b2141d63dd66b404c","records":466},"early93_43":{"path":"exploration/recovery_checkpoint/fiber_native001_early93_43.jsonl","sha256":"0d572b778965a4915d52ea7f5188a7e38bb59ac082924f0b6051dcc4e5922cae","records":466},"early93_81":{"path":"exploration/recovery_checkpoint/fiber_native001_early93_81.jsonl","sha256":"cc46b279b9e64072c3f535f637b67d3e0f16040dcce344e8bf897933bccb46ff","records":500}}
def run(frame):
    sys.path.insert(0,str(BASE))
    for path in BASE.glob("*.py"):
        ast.parse(path.read_text(),filename=str(path))
    import fiber_domains as domains
    import marking_extensions as marking
    from fiber_common import engine
    assert frame in IMPORTS
    engine.build()
    marking.build()
    folder = BASE/"extensions"/frame
    folder.mkdir(parents=True,exist_ok=True)
    imported = IMPORTS[frame]
    raw = (ROOT/imported["path"]).read_bytes()
    assert hashlib.sha256(raw).hexdigest() == imported["sha256"] and raw.endswith(b"\n")
    records = [json.loads(line) for line in raw.splitlines()]
    assert len(records) == imported["records"]
    assert all(r["frame"] == frame and r["public_checked"] is True for r in records)
    journal = folder/"positive.jsonl"
    assert not journal.exists()
    journal.write_bytes(raw)
    # No saved trusted prefix is installed: every imported original replays.
    masks = ROOT/"exploration/recovered_opening_global/last4/h7_pilot/rich_masks001.json"
    tag = os.environ.get("CI_RUN_ID","local")
    seed = 835000+10000*sorted(IMPORTS).index(frame)
    for turn in range(4):
        name = f"strong{tag}_{turn:02d}"
        subprocess.run([sys.executable,"-B","-u",str(BASE/"fill_extensions.py"),
                        "--frame",frame,"--masks",str(masks),"--snapshot",name,
                        "--seconds","175","--queries","80","--query-seconds","8",
                        "--replies","3","--growth","32","--nodes","2000000",
                        "--options","2048","--local-calls","2000000",
                        "--seed",str(seed+211*turn),"--log-positives"],
                       cwd=ROOT,check=True)
        assert (folder/"latest.json").is_file(),"Imported originals did not finish replay."
        pointer = json.loads((folder/"latest.json").read_text())
        latest = folder/pointer["snapshot"]
        progress = json.loads((latest/"progress.json").read_text())
        print("FIBER_STRONG_PROGRESS "+json.dumps(progress,sort_keys=True),flush=True)
        if progress["covered"] == progress["required"]:
            break
    complete = progress["covered"] == progress["required"]
    report = {"candidate_only":True,"complete_source":False,"frame":frame,
              "latest":str(latest.relative_to(ROOT)),"progress":progress}
    if complete:
        subprocess.run([sys.executable,"-B","-u",str(BASE/"fiber_finalize.py"),
                        "--frame",frame,"--snapshot",str(latest)],cwd=ROOT,check=True)
        subprocess.run([sys.executable,"-B","-u",str(BASE/"fiber_verify.py"),
                        "--frame",frame],cwd=ROOT,check=True)
        complete_folder = folder/"complete"
        for name in ("source.json","assembly.json","verified.json"):
            raw = (complete_folder/name).read_bytes()
            content = raw.decode()
            chunks = [content[i:i+12000] for i in range(0,len(content),12000)]
            for part,text in enumerate(chunks):
                print("FIBER_PROOF_CHUNK "+json.dumps(
                    {"frame":frame,"name":name,"content":text,"part":part,"total":len(chunks),
                     "sha256":hashlib.sha256(raw).hexdigest(),"bytes":len(raw)},
                    sort_keys=True),flush=True)
        report["complete_source"] = True
        report["candidate_only"] = False
        report["complete_third"] = False
    (folder/"strong_summary.json").write_text(json.dumps(report,sort_keys=True,indent=2)+"\n")
    print("FIBER_STRONG_FINAL "+json.dumps(report,sort_keys=True),flush=True)

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--frame",choices=sorted(IMPORTS),required=True)
    run(parser.parse_args().frame)
