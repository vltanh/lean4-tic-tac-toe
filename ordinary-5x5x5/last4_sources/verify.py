"""Fresh complete primary source gate; no discovery code or saved game answers."""
if not __debug__:
    raise RuntimeError("Assertions required.")
import argparse
import gc
import hashlib
import json
import os
from pathlib import Path
import resource
import subprocess
import sys
import tempfile
import time
sys.dont_write_bytecode = True
if __package__:
    from . import source as s, actual
else:
    sys.path.insert(0,str(Path(__file__).resolve().parent))
    import source as s
    import actual
d,v = s.d,s.v

def canonical(value):
    return (json.dumps(value,sort_keys=True,indent=2,allow_nan=False)+"\n").encode()

def runtime_state():
    from four_round import verify as four
    import threat_closure_replay as replay
    refs = (v.defender,four.defender,replay.defender,v.local_setup,
            s.proof.lift_response.defender,s.proof.response.defender,
            s.proof.lift_response.setup,s.proof.response.setup,
            v.cache,v.verified_nodes)
    return tuple(map(id,refs)),(v.nodes,v.terminals,v.max_round),resource.getrlimit(resource.RLIMIT_AS)

def compile_native(folder):
    binary = folder/"check"
    subprocess.run(["g++","-std=c++20","-O3","-DNDEBUG","-I",str(s.CASE),
                    str(s.HERE/"source_check.cpp"),"-o",str(binary)],
                   check=True,timeout=180)
    return binary

def geometry(ghost):
    frame = d.Frame(ghost)
    assert set(d.LINES) == set(map(frozenset,v.LINES))
    flags = frame.classify()
    assert sum(1 for _ in frame.initial_x6()) == 6555
    with tempfile.TemporaryDirectory(prefix="last4-primary-geometry-") as name:
        root = Path(name)
        binary = compile_native(root)
        output = root/"flags.bin"
        result = subprocess.run([str(binary),"--geometry",str(ghost),str(output)],
                                check=True,capture_output=True,text=True,timeout=180)
        report = json.loads(result.stdout,object_pairs_hook=v.unique_object)
        assert report == {"geometry_only":True,"complete_source":False,
                          "ghost":ghost,"positions":d.TOTAL,"quiet":d.QUIET,"fours":d.FORCED}
        assert output.read_bytes() == flags
    return {**report,"independent_flags_identical":True,
            "classification_sha256":hashlib.sha256(flags).hexdigest(),
            "initial_quiet_X6":6555,"source_data_not_admitted":True}

def native_check(family,flags):
    f = family.frame
    with tempfile.TemporaryDirectory(prefix="last4-primary-proof-") as name:
        root = Path(name)
        normalized = root/"source.txt"
        with normalized.open("w") as out:
            out.write(f"4 6 {len(family.rows)}\n")
            out.write(" ".join(map(str,sorted(f.base)))+"\n")
            out.write(" ".join(map(str,sorted(f.before)))+"\n")
            for raw_o,axis,masks in family.rows:
                q, = frozenset(raw_o)-f.before
                out.write(" ".join(map(str,[q,axis,*masks]))+"\n")
        late = root/"late.txt"
        late.write_text(str(len(family.late))+"\n"+
                        " ".join(map(str,sorted(family.late)))+"\n")
        binary = compile_native(root)
        output = root/"flags.bin"
        result = subprocess.run([str(binary),str(normalized),
                                 str(s.folder(f.ghost)/"source.coverage"),
                                 str(late),str(output)],check=True,
                                capture_output=True,text=True,timeout=1800)
        report = json.loads(result.stdout,object_pairs_hook=v.unique_object)
        assert report["complete_direct_and_late_binding"] is True
        assert report["ghost"] == f.ghost
        assert report["raw_positions"] == report["source_positions"] == d.TOTAL
        assert report["direct_positions"] == d.QUIET
        assert report["fresh_direct_matchings"] == d.QUIET
        assert report["late_positions"] == d.FORCED
        assert report["used_originals"] == len(family.rows)
        assert report["quiet_positions"] == d.QUIET and report["current_fours"] == d.FORCED
        assert report["quiet_forks"] == 0 and output.read_bytes() == flags
        return report

def run(ghost):
    started = time.monotonic()
    before_runtime = runtime_state()
    with s.bounded_runtime():
        family = s._SourceFamily(ghost)
        f,pins = family.frame,family.inputs
        assert set(d.LINES) == set(map(frozenset,v.LINES))
        flags = f.classify()
        witnesses = {}
        for index,token in enumerate(family.tokens):
            if token:
                assert flags[index] == 0
                witnesses.setdefault(token,index)
            else:
                assert flags[index] == 2 and index in family.late
        assert set(witnesses) == set(range(1,len(family.rows)+1))
        witness_digest,terminal_digest = hashlib.sha256(),hashlib.sha256()
        terminals = 0
        last = time.monotonic()
        for token,row in enumerate(family.rows,1):
            x = f.decode(witnesses[token])
            raw_o,axis,masks = row
            o = frozenset(raw_o)
            q, = o-f.before
            assert q in s.BOARD-x-f.before and not v.won(set(x))
            assert d.status(x,f.before)["kind"] == "quiet"
            v.check_cert(set(x),set(o),[axis,masks])
            witness_digest.update(json.dumps([token,witnesses[token],row],
                                             separators=(",",":")).encode())
            if time.monotonic()-last >= 10:
                gc.collect()
                print(json.dumps({"phase":"fresh_original_games","ghost":ghost,
                                  "originals":token,"total":len(family.rows),
                                  "seconds":time.monotonic()-started}),flush=True)
                last = time.monotonic()
        native = native_check(family,flags)
        gc.collect()
        print(json.dumps({"phase":"every_direct_matching_passed",**native}),flush=True)
        for parent_index,record in sorted(family.late.items()):
            x,q7 = f.decode(parent_index),record["reply"]
            o = f.before | {q7}
            book = s.validate_late(f,parent_index,record)
            assert flags[parent_index] == 2 and not v.won(set(x))
            q,policy = family.reply(x)
            assert q == q7 and policy["node"] == record["node"]
            for xp,(yp,certificate) in sorted(book.items()):
                xx,oo = x | {xp},o | {yp}
                assert len(xx) == len(oo) == 8 and not xx & oo
                assert not v.won(set(xx)) and yp in s.BOARD-xx-o
                s.flat(certificate)
                v.check_cert(set(xx),set(oo),certificate)
                actual_q,child = family.step(policy,xp)
                assert actual_q == yp and child == s.pure_policy(xx,oo,certificate)
                terminals += 1
                terminal_digest.update(json.dumps(
                    [parent_index,xp,yp,certificate],separators=(",",":")).encode())
            if time.monotonic()-last >= 10:
                gc.collect()
                print(json.dumps({"phase":"fresh_actual_H8_leaves","ghost":ghost,
                                  "terminals":terminals,"seconds":time.monotonic()-started}),flush=True)
                last = time.monotonic()
        assert terminals == 6216
        actual_report = actual.verify(family)
        family.pin_check()
        # Re-enter and raise inside the runtime, then prove both inner and outer restoration.
        inner_before = runtime_state()
        try:
            with s.bounded_runtime():
                raise RuntimeError("intentional restoration probe")
        except RuntimeError as error:
            assert str(error) == "intentional restoration probe"
        assert runtime_state() == inner_before
    assert runtime_state() == before_runtime
    assert s.proof_inputs(ghost) == pins
    gc.collect()
    assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss <= 240*1024
    report = {
        "format":s.VERIFIED,"complete":True,"ghost":ghost,
        "source_positions":d.TOTAL,"direct_source_positions":d.QUIET,
        "complete_H8_books":d.FORCED,"fresh_H8_terminals":terminals,
        "retained_originals":len(family.rows),"maximum_source_round":8,
        "fresh_all_original_local_games":True,
        "fresh_every_direct_matching":True,"fresh_every_book_terminal":True,
        "complete_actual_controller_gate":True,
        "initial_quiet_X6":actual_report["initial_quiet_X6"],
        "actual_X6_X7_histories":actual_report["actual_X6_X7_histories"],
        "original_witness_sha256":witness_digest.hexdigest(),
        "actual_H8_terminal_sha256":terminal_digest.hexdigest(),
        "classification_sha256":hashlib.sha256(flags).hexdigest(),
        "native":native,"actual":actual_report,
        "saved_matching_or_minimax_answers_used":False,
        "discovery_modules_imported":False,"prior_source_receipt_used":False,
        "lean_kernel_checked":False,
        "runtime_aliases_counters_and_AS_restored":True,
        "nested_exception_runtime_restored":True,"proof_inputs":pins}
    return report,{"seconds":time.monotonic()-started,
                   "peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}

def install(path,encoded):
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():
        assert path.read_bytes() == encoded,"Existing output differs; left unchanged."
        return
    with tempfile.NamedTemporaryFile(dir=path.parent,prefix=".last4-primary-",delete=False) as out:
        temporary = Path(out.name)
        out.write(encoded)
        out.flush()
        os.fsync(out.fileno())
    try:
        try:
            os.link(temporary,path)
        except FileExistsError:
            assert path.read_bytes() == encoded
    finally:
        temporary.unlink(missing_ok=True)

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--ghost",type=int,choices=(41,83),required=True)
    parser.add_argument("--geometry-only",action="store_true")
    parser.add_argument("--report",type=Path)
    args = parser.parse_args()
    if args.geometry_only:
        assert args.report is None,"Geometry-only mode cannot write a source receipt."
        print(json.dumps(geometry(args.ghost),sort_keys=True),flush=True)
        return
    target = (args.report if args.report is not None else s.folder(args.ghost)/"verified.json").resolve()
    before = s.proof_inputs(args.ghost)
    assert target not in {(s.ROOT/name).resolve() for name in before}
    report,metrics = run(args.ghost)
    assert report["proof_inputs"] == before
    encoded = canonical(report)
    install(target,encoded)
    if target == (s.folder(args.ghost)/"verified.json").resolve():
        s.Family(args.ghost).pin_check()
    print(json.dumps({"complete":True,"ghost":args.ghost,"receipt":str(target),
                      "receipt_sha256":hashlib.sha256(encoded).hexdigest(),
                      "source_positions":d.TOTAL,**metrics},sort_keys=True),flush=True)

if __name__ == "__main__":
    main()
