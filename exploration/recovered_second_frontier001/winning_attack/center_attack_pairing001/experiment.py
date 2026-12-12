#!/usr/bin/env python3
"""Small matched-budget pairing A/B experiment; every search miss stays UNKNOWN."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
from collections import OrderedDict
import fcntl
import gc
import gzip
import base64
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import resource
import signal
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"TicTacToe").is_dir() and (p/"ordinary-5x5x5").is_dir())
PILOT = ROOT/"exploration/recovered_second_frontier001/winning_attack/center_attack_pilot001"
STOP = False
MODES = ("off", "observe", "prune")
MAX_PAIR_BYTES = 2 << 20

def stopped(signum, frame):
    global STOP
    STOP = True

def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"), allow_nan=False)+"\n").encode()

def read_json(raw):
    def unique(items):
        value = dict(items)
        assert len(value) == len(items), "Duplicate JSON key"
        return value
    def bad(value):
        raise ValueError(value)
    return json.loads(raw, object_pairs_hook=unique, parse_constant=bad)

def meta(raw):
    return {"bytes":len(raw), "sha256":hashlib.sha256(raw).hexdigest()}

def atomic(path, raw):
    path.parent.mkdir(parents=True, exist_ok=True)
    temp = path.with_name(path.name+".tmp")
    with temp.open("wb") as stream:
        assert stream.write(raw) == len(raw)
        stream.flush()
        os.fsync(stream.fileno())
    os.replace(temp,path)

def append(path, raw):
    with path.open("ab", buffering=0) as stream:
        offset = 0
        while offset < len(raw):
            count = stream.write(raw[offset:])
            assert count
            offset += count
        os.fsync(stream.fileno())

def authority(expected):
    raw = (HERE/"proposal_manifest.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest() == expected
    p = read_json(raw)
    assert p["format"] == "CENTER-X-PAIRING-AB-PROPOSAL-V1"
    assert set(p["files"]) == {"experiment.py","pairing.py","cases.json","README.md"}
    pins = {str((HERE/"proposal_manifest.json").relative_to(ROOT)):meta(raw)}
    for name,pin in p["files"].items():
        path = HERE/name
        assert path.is_file() and not path.is_symlink() and meta(path.read_bytes()) == pin
        pins[str(path.relative_to(ROOT))] = pin
    for name,pin in {**p["pilot_inputs"], **p["pairing_basis"]}.items():
        path = ROOT/name
        assert path.resolve().is_relative_to(ROOT) and path.is_file() and not path.is_symlink()
        assert meta(path.read_bytes()) == pin
        assert name not in pins or pins[name] == pin
        pins[name] = pin
    assert p["pilot_proposal_sha256"] == "174023d6e222f83fd30772b774ab46a74fba39d1c2c96754c5857d118531ff6d"
    assert p["pilot_inputs"][str((PILOT/"proposal_manifest.json").relative_to(ROOT))]["sha256"] == p["pilot_proposal_sha256"]
    assert p["visit_limit"] == 5000 and p["seconds_per_attempt"] == 30 and p["modes"] == list(MODES)
    assert p["no_root_loss_or_whole_opening_claim"] is True
    return p,dict(sorted(pins.items()))

def check_loaded(pins):
    for name,pin in pins.items():
        assert meta((ROOT/name).read_bytes()) == pin
    for module in tuple(sys.modules.values()):
        file = getattr(module,"__file__",None)
        if not file:
            continue
        path = Path(file).resolve()
        if path.suffix == ".py" and path.is_relative_to(ROOT):
            assert pins.get(str(path.relative_to(ROOT))) == meta(path.read_bytes()), ("Unbound code",str(path))

def load_module(name,path):
    assert name not in sys.modules
    spec = importlib.util.spec_from_file_location(name,path)
    assert spec and spec.loader
    module = importlib.util.module_from_spec(spec)
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module

def load_basis():
    # The frozen search module imports this exact checker by the name verify.
    checker = load_module("verify",PILOT/"verify.py")
    search = load_module("center_pairing_basis_search",PILOT/"search.py")
    pairing = load_module("center_pairing_oracle",HERE/"pairing.py")
    assert tuple(tuple(sorted(l)) for l in checker.LINES) == pairing.LINES
    return checker,search,pairing

def preflight(path,proposal):
    raw = Path(path).read_bytes()
    p = read_json(raw)
    assert p["format"] == "CENTER-X-PILOT-PREFLIGHT-V1" and p["preflight_passed"] is True
    assert p["input_pins"] == proposal["pilot_inputs"]
    assert p["geometry"] == {"lines":109,"motions":192,"first_o_replies":124,
                            "first_o_orbits":5,"x2_orbit_representatives":147}
    assert p["no_opening_search_or_result"] is True
    return raw

def make_attack(search,pairing):
    class Probe(search.Attack):
        def __init__(self,geometry,journal,mode,pairfile):
            super().__init__(geometry,journal,lambda:STOP)
            self.mode,self.pairfile = mode,pairfile
            self.cache,self.certificate_ids = OrderedDict(),set()
            self.pairbytes,self.defended = 0,False
            self.stats = {"mode":mode,"board_calls":0,"ticks_in_verified_defended_subtree":0,
                "oracle_calls":0,"oracle_cache_hits":0,"density_rejects":0,"matching_calls":0,
                "matching_failures":0,"matching_edge_visits":0,"oracle_seconds":0.0,
                "certificates_freshly_checked":0,"certified_cutoffs":0,
                "no_pairing_certificate_is_not_a_game_loss":True,"by_x_count":{}}
        def tick(self):
            if self.defended:
                self.stats["ticks_in_verified_defended_subtree"] += 1
            return super().tick()
        def oracle(self,x,o):
            key = (x,o)
            if key in self.cache:
                self.stats["oracle_cache_hits"] += 1
                result = self.cache.pop(key)
                self.cache[key] = result
                return result
            started = time.perf_counter()
            self.stats["oracle_calls"] += 1
            found = pairing.find_certificate(x,o)
            self.stats["matching_edge_visits"] += found["edge_visits"]
            level = self.stats["by_x_count"].setdefault(str(x.bit_count()),
                        {"calls":0,"density_rejects":0,"certificates":0})
            level["calls"] += 1
            positive = found["status"] == "PAIRING_PROPOSAL"
            if found.get("reason") == "density":
                self.stats["density_rejects"] += 1
                level["density_rejects"] += 1
            else:
                self.stats["matching_calls"] += 1
                if found.get("reason") == "matching":
                    self.stats["matching_failures"] += 1
            if positive:
                certificate = found["certificate"]
                assert certificate["x"] == hex(x) and certificate["o"] == hex(o)
                pairing.check_certificate(certificate)
                ident = hashlib.sha256(encoded(certificate)).hexdigest()
                if ident not in self.certificate_ids:
                    row = encoded({"id":ident,"certificate":certificate})
                    if self.pairbytes + len(row) > MAX_PAIR_BYTES:
                        raise search.Budget("Pairing certificate journal cap reached")
                    # Actual board validation precedes fsync and any pruning/cache commit.
                    append(self.pairfile,row)
                    self.certificate_ids.add(ident)
                    self.pairbytes += len(row)
                    self.stats["certificates_freshly_checked"] += 1
                    level["certificates"] += 1
            self.stats["oracle_seconds"] += time.perf_counter()-started
            self.cache[key] = positive
            if len(self.cache) > 4096:
                self.cache.popitem(last=False)
            return positive
        def prove(self,x,o,left):
            self.stats["board_calls"] += 1
            old = self.defended
            paired = False
            known = self.proved.get((x,o))
            # Exact tactical/horizon/cache returns precede the new oracle, as in the base.
            eligible = (self.mode != "off" and left > 1 and not STOP
                and not (known is not None and known[1] <= left)
                and (x,o,left) not in self.misses
                and not self.won(x) and not self.won(o)
                and not self.finishers(x,o)
                and self.finishers(o,x).bit_count() <= 1)
            if eligible:
                paired = self.oracle(x,o)
                if paired and self.mode == "prune":
                    # Preserve the base visit budget's one entry tick.
                    self.tick()
                    self.stats["certified_cutoffs"] += 1
                    return None
            self.defended = old or paired
            try:
                return super().prove(x,o,left)
            finally:
                self.defended = old
    return Probe

def verify_mode(folder,o,mode,pins,checker,pairing):
    report = read_json((folder/"report.json").read_bytes())
    proof_raw = (folder/"proof.json").read_bytes()
    proof = read_json(proof_raw)
    assert report["mode"] == mode and report["o"] == o and report["input_pins"] == pins
    assert report["proof"] == meta(proof_raw) and proof["input_pins"] == pins
    assert proof["o_representative"] == o and proof["status"] == report["attempt"]["status"]
    assert proof["root"] == report["attempt"]["root"]
    result = checker.proof_check(proof)  # New independent Checker, never Attack's cache.
    positive_raw = (folder/"positive.jsonl").read_bytes()
    assert not positive_raw or positive_raw.endswith(b"\n")
    records = [read_json(line) for line in positive_raw.splitlines()]
    assert all(set(row) == {"id","node"} for row in records)
    assert len(records) == len({row["id"] for row in records})
    assert {row["id"]:row["node"] for row in records} == proof["nodes"]
    assert report["positive_journal"] == meta(positive_raw)
    pairraw = (folder/"pairings.jsonl").read_bytes()
    assert len(pairraw) <= MAX_PAIR_BYTES and (not pairraw or pairraw.endswith(b"\n"))
    ids = set()
    for line in pairraw.splitlines():
        row = read_json(line)
        assert set(row) == {"id","certificate"}
        assert row["id"] == hashlib.sha256(encoded(row["certificate"])).hexdigest()
        assert row["id"] not in ids
        ids.add(row["id"])
        pairing.check_certificate(row["certificate"])
    assert report["pairing_journal"] == meta(pairraw)
    assert len(ids) == report["statistics"]["certificates_freshly_checked"]
    assert mode != "off" or (not ids and report["statistics"]["certified_cutoffs"] == 0)
    assert mode != "observe" or report["statistics"]["certified_cutoffs"] == 0
    return {"mode":mode,"o":o,"fresh_ordinary_win_dag_check":result,
            "fresh_pairing_certificates":len(ids),"root_loss_claimed":False,
            "whole_opening_claimed":False,"report":meta((folder/"report.json").read_bytes())}

def run(args,proposal,pins,checker,search,pairing):
    assert not args.output.exists()
    args.output.mkdir(parents=True)
    with (args.output/"writer.lock").open("a+b") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        baseline = preflight(args.preflight,proposal)
        atomic(args.output/"baseline_preflight.json",baseline)
        cases = read_json((HERE/"cases.json").read_bytes())
        task, = [t for t in cases["cases"] if t["o"] == args.o]
        assert set(task) == {"o","x2","absolute_x_horizon","beam","seed"}
        assert task["absolute_x_horizon"] == 27 and task["beam"] == 24
        geometry = read_json((PILOT/"geometry.json").read_bytes())
        checker.geometry_check(geometry)
        fresh_pairing = pairing.selftest()
        assert fresh_pairing["negative_mutations"] == 5
        lease = {"format":"CENTER-X-PAIRING-AB-LEASE-V1","task":task,"modes":list(MODES),
                 "input_pins":pins,"baseline_preflight":meta(baseline),
                 "fresh_pairing_preflight":fresh_pairing,
                 "visit_limit":5000,"seconds_per_attempt":30,
                 "fresh_empty_caches_per_mode":True,"no_ordinary_root_loss_claim":True}
        atomic(args.output/"lease.json",encoded(lease))
        Probe = make_attack(search,pairing)
        previous = {sig:signal.signal(sig,stopped) for sig in (signal.SIGTERM,signal.SIGINT)}
        limit = resource.getrlimit(resource.RLIMIT_AS)
        soft = 512<<20
        if limit[1] != resource.RLIM_INFINITY:
            soft = min(soft,limit[1])
        resource.setrlimit(resource.RLIMIT_AS,(soft,limit[1]))
        reports = []
        try:
            for mode in MODES:
                if STOP:
                    break
                folder = args.output/mode
                folder.mkdir()
                atomic(folder/"positive.jsonl",b"")
                atomic(folder/"pairings.jsonl",b"")
                engine = Probe(geometry,folder/"positive.jsonl",mode,folder/"pairings.jsonl")
                engine.root_choices[(1<<62,1<<args.o)] = {task["x2"]}
                result = engine.attempt(1<<62,1<<args.o,26,24,task["seed"],30,5000)
                proof = {"format":"CENTER-X-ORDINARY-WIN-DAG-V1",
                         "o_representative":args.o,"input_pins":pins,
                         "status":result["status"],"root":result["root"],"nodes":engine.nodes}
                proof_raw = encoded(proof)
                atomic(folder/"proof.json",proof_raw)
                report = {"format":"CENTER-X-PAIRING-AB-ATTEMPT-V1","o":args.o,"mode":mode,
                          "task":task,"attempt":result,"statistics":engine.stats,"input_pins":pins,
                          "proof":meta(proof_raw),
                          "positive_journal":meta((folder/"positive.jsonl").read_bytes()),
                          "pairing_journal":meta((folder/"pairings.jsonl").read_bytes()),
                          "root_loss_claimed":False,"whole_opening_claimed":False,
                          "peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
                atomic(folder/"report.json",encoded(report))
                fresh = verify_mode(folder,args.o,mode,pins,checker,pairing)
                atomic(folder/"verified.json",encoded(fresh))
                reports.append(report)
                print("CENTER_PAIRING_MODE "+encoded({"mode":mode,"o":args.o,
                    "attempt":result,"statistics":engine.stats}).decode().rstrip(),flush=True)
                del engine,proof
                gc.collect()
                check_loaded(pins)
        finally:
            resource.setrlimit(resource.RLIMIT_AS,limit)
            for sig,old in previous.items():
                signal.signal(sig,old)
        check_loaded(pins)
        transparent = False
        if len(reports) >= 2 and all(r["attempt"]["visits"] == 5001 for r in reports[:2]):
            assert [r["mode"] for r in reports[:2]] == ["off","observe"]
            left = read_json((args.output/"off"/"proof.json").read_bytes())
            right = read_json((args.output/"observe"/"proof.json").read_bytes())
            assert left == right, "Observe-only oracle changed the bounded proof result"
            transparent = True
        atomic(args.output/"summary.json",encoded({
            "format":"CENTER-X-PAIRING-AB-SUMMARY-V1","o":args.o,"completed_modes":len(reports),
            "all_three_modes_finished":len(reports)==3,"stopped":STOP,
            "input_pins":pins,"attempts":[{"mode":r["mode"],"attempt":r["attempt"],
              "statistics":r["statistics"]} for r in reports],
            "root_loss_claimed":False,"whole_opening_claimed":False,
            "ordinary_win_checker_unchanged":True,"runtime_limits_restored":True,
            "observe_only_same_visit_proof_comparison":transparent}))
        if len(reports) != 3:
            raise RuntimeError("Partial experiment only")

def fresh_verify(args,pins,checker,pairing):
    with (args.output/"writer.lock").open("a+b") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        summary = read_json((args.output/"summary.json").read_bytes())
        assert summary["all_three_modes_finished"] is True and summary["input_pins"] == pins
        assert summary["o"] == args.o
        reports = [verify_mode(args.output/m,args.o,m,pins,checker,pairing) for m in MODES]
        check_loaded(pins)
        atomic(args.output/"fresh_verified.json",encoded({
            "format":"CENTER-X-PAIRING-AB-FRESH-REPLAY-V1","o":args.o,"modes":reports,
            "input_pins":pins,"root_loss_claimed":False,"whole_opening_claimed":False}))

def export(args,pins):
    if not args.output.is_dir():
        print("CENTER_PAIRING_NO_OUTPUT",flush=True)
        return
    with (args.output/"writer.lock").open("a+b") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        groups = [("summary",args.output),*((m,args.output/m) for m in MODES)]
        for label,folder in groups:
            if not folder.is_dir():
                continue
            files = {}
            for path in sorted(folder.iterdir()):
                if path.is_file() and path.name != "writer.lock" and path.suffix in (".json",".jsonl"):
                    assert not path.is_symlink()
                    raw = path.read_bytes()
                    assert len(raw) <= 8<<20
                    files[path.name] = {**meta(raw),"encoding":"base64","content":base64.b64encode(raw).decode()}
            payload = {"format":"CENTER-X-PAIRING-AB-RECOVERY-V1","o":args.o,"label":label,
                       "input_pins":pins,"files":files,"root_loss_claimed":False,"whole_opening_claimed":False}
            raw = encoded(payload)
            packed = gzip.compress(raw,compresslevel=9,mtime=0)
            assert len(raw)<=16<<20 and len(packed)<=1<<20, "Bounded log export exceeded"
            target = args.output/"exports"
            atomic(target/(label+".json.gz"),packed)
            text = base64.b64encode(packed).decode()
            chunks = [text[i:i+16384] for i in range(0,len(text),16384)]
            info = {"label":label,"o":args.o,"raw":meta(raw),"gzip":meta(packed),"chunks":len(chunks)}
            print("CENTER_PAIRING_BUNDLE_BEGIN "+encoded(info).decode().rstrip(),flush=True)
            for i,chunk in enumerate(chunks):
                print("CENTER_PAIRING_BUNDLE_CHUNK "+encoded({"label":label,"o":args.o,
                    "index":i,"total":len(chunks),"gzip_sha256":info["gzip"]["sha256"],
                    "base64":chunk}).decode().rstrip(),flush=True)
            print("CENTER_PAIRING_BUNDLE_END "+encoded(info).decode().rstrip(),flush=True)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action",choices=("authenticate","run","verify","export"))
    parser.add_argument("--manifest-sha256",required=True)
    parser.add_argument("--output",type=Path)
    parser.add_argument("--preflight",type=Path)
    parser.add_argument("--o",type=int,choices=(0,1,2,7,12))
    args = parser.parse_args()
    assert sys.version_info[:2] == (3,11)
    proposal,pins = authority(args.manifest_sha256)
    if args.action == "authenticate":
        print("CENTER_PAIRING_AUTHENTICATED "+encoded({"inputs":len(pins)}).decode().rstrip(),flush=True)
        return
    assert args.output is not None and args.o is not None
    args.output = args.output.resolve()
    assert not args.output.is_relative_to(ROOT), "Fresh output outside source checkout required"
    if args.action == "export":
        export(args,pins)
        return
    checker,search,pairing = load_basis()
    check_loaded(pins)
    if args.action == "run":
        assert args.preflight is not None
        run(args,proposal,pins,checker,search,pairing)
    else:
        fresh_verify(args,pins,checker,pairing)

if __name__ == "__main__":
    main()
