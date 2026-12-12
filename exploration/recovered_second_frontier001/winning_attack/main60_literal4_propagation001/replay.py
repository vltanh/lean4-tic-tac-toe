"""Fresh native propagation of four exact, independently checked H7 allocations.

The historical selector is a byte-comparison target only. No Finder runs.
The measurement and final equality gate execute in separate fresh processes.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from contextlib import contextmanager
import gc
import hashlib
import signal
import time

FORMAT="MAIN60-LITERAL4"
FRAME="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31"

@contextmanager
def deadline(seconds,r):
    assert seconds==600
    old=signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def stop(*_):raise r.BudgetStop()
    signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,seconds)
    try:yield
    finally:
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

def live(r):
    value=r.runtime.current_rss()
    assert type(value) is int and 0<value<=245760,("RSS ceiling",value)
    return value

def literals(spec,r,api):
    roles=spec["literal"]
    candidate=api.read(api.safe(roles["candidate"]).read_bytes())
    receipt=api.read(api.safe(roles["receipt"]).read_bytes())
    indices=[z["index"] for z in spec["cases"]]
    assert indices==[2369,2373,1088383,1088405]
    assert candidate["format"]=="MAIN60-FOUR-QUIET-CANDIDATE-V1"
    assert candidate["candidate_only"] is True and candidate["complete_source"] is False
    assert candidate["complete_candidate"] is True and candidate["unknown_indices"]==[]
    assert candidate["target_indices"]==indices and set(candidate["entries"])==set(map(str,indices))
    assert candidate["base_x"]==[0,1,120] and candidate["before_o6"]==[4,31,33,60,62,91]
    assert receipt["format"]=="MAIN60-FOUR-QUIET-COLD-SUBSET-V1"
    assert receipt["complete_exact_subset"] is True and receipt["all_four_literal_roots_complete"] is True
    assert receipt["complete_indices"]==indices and receipt["unknown_indices"]==[]
    assert receipt["root_count"]==receipt["actual_terminal_occurrences"]==4
    assert receipt["actual_callbacks"]==receipt["finite_nodes"]==receipt["max_reply_remaining"]==0
    assert receipt["whole_main60_complete"] is False and receipt["new_opening_claimed"] is False
    assert receipt["terminal_signature_sha256"]==spec["expected"]["source_terminal_sha256"]
    assert len(receipt["proof_inputs"])==25
    for name,pin in receipt["proof_inputs"].items():
        assert api.part(spec["files"][name])==pin==api.meta(api.safe(name)),name
    result=[];seen=set();signature=hashlib.sha256()
    for case in spec["cases"]:
        index=case["index"];x=r.d.decode(index)
        assert sorted(x)==case["x7"] and not r.d.won(x) and not r.d.holes(x)
        entry=candidate["entries"][str(index)]
        assert set(entry)=={"reply","policy"} and type(entry["reply"]) is int
        assert entry["reply"]==case["reply"] and r.flat(entry["policy"])
        q=entry["reply"];o=r.d.BEFORE|{q}
        assert q in r.d.BOARD-x-r.d.BEFORE and len(x)==len(o)==7
        row=r.normalize([sorted(o),entry["policy"][0],entry["policy"][1]])
        key=r.encoded(row);assert key not in seen;seen.add(key)
        signature.update(r.encoded([sorted(x),sorted(o),row[1:]]))
        result.append({"index":index,"x7":sorted(x),"reply":q,"row":row,
            "row_sha256":r.digest(key)})
    assert signature.hexdigest()==receipt["terminal_signature_sha256"]
    return result

def release_flags(cover,d):
    assert d.flags.cache_info().currsize==1
    assert type(cover.flags) is bytes and len(cover.flags)==7160245
    assert cover.flags is not d.flags() and cover.flags==d.flags()
    d.flags.cache_clear()
    assert d.flags.cache_info().currsize==0

def baseline(spec,out,folder,cover,r,stream,api,cross,cs,cases):
    expected=spec["expected"];seen=set();consumed=0
    new_keys={r.encoded(z["row"]) for z in cases}
    def rows():
        nonlocal consumed
        with (out/"seed/positive.jsonl").open("rb") as source:
            for line in source:
                row=cross.bridge(cs).original(line,r);key=r.encoded(row)
                assert key not in seen and key not in new_keys
                seen.add(key);consumed+=1
                yield row
    retained=cover.reconstruct(rows(),fresh=False)
    assert consumed==45689 and cover.statistics["probes"]==45689
    assert len(retained)==45494 and cover.next_token==45495
    seen.clear();gc.collect()
    count,gaps,buffer=stream.write_selector(folder/"baseline_selector.bin",cover,7153168,
        r.runtime.collect_and_check,excluded_flags=(1,))
    assert count==7153168
    assert api.meta(folder/"baseline_selector.bin")==expected["baseline_files"]["selector.bin"]
    assert api.meta_bytes(cover.flags)==expected["baseline_files"]["classification.bin"]
    assert dict(gaps)=={int(k):v for k,v in expected["baseline_remaining_by_flag"].items()}
    api.exact(folder/"baseline_retained.json",r.encoded(retained))
    assert api.meta(folder/"baseline_retained.json")==expected["baseline_files"]["retained.json"]
    old=api.read(api.safe(spec["cross"]["remaining"]).read_bytes())
    assert old["candidate_only"] is True and old["complete_source"] is False
    indices=old["indices"];assert indices==sorted(set(indices)) and len(indices)==7066
    assert 7160234-count==len(indices)
    assert all(type(i) is int and 0<=i<7160245 and cover.flags[i]!=1 and cover.get(i)==0 for i in indices)
    assert all(z["index"] in indices and cover.flags[z["index"]]==0 for z in cases)
    return retained,indices,{"input_originals":consumed,"retained_originals":len(retained),
        "covered":count,"remaining_required":len(indices),"remaining_by_flag":dict(gaps),
        "selector":api.meta(folder/"baseline_selector.bin"),
        "retained":api.meta(folder/"baseline_retained.json"),
        "classification":api.meta_bytes(cover.flags),"statistics":dict(cover.statistics),
        "stream":buffer}

def read_originals(path,lease,api):
    assert path.stat().st_size<=65536
    values=[];tip="0"*64
    with path.open("rb") as stream:
        for line in stream:
            assert line.endswith(b"\n") and len(line)<=16384
            item=api.read(line);assert api.encoded(item)==line
            assert item["format"]==FORMAT+"-ORIGINAL-V1" and item["candidate_only"] is True
            assert item["sequence"]==len(values) and item["previous_sha256"]==tip
            assert item["lease_sha256"]==lease
            tip=hashlib.sha256(line).hexdigest();values.append(item)
    assert len(values)==4
    return values,tip

def snapshot(folder,cover,retained,old_indices,gain,r,stream,api):
    covered=7153168+gain
    remaining=[i for i in old_indices if cover.get(i)==0]
    assert covered==7160234-len(remaining)
    count,gaps,buffer=stream.write_selector(folder/"selector.bin",cover,covered,
        r.runtime.collect_and_check,excluded_flags=(1,))
    assert count==covered and cover.next_token==len(retained)+1
    assert gaps[1]==11 and sum(n for flag,n in gaps.items() if flag!=1)==len(remaining)
    api.exact(folder/"classification.bin",cover.flags)
    api.exact(folder/"retained.json",r.encoded(retained))
    api.exact(folder/"remaining.json",r.encoded({"format":FORMAT+"-REMAINING-V1",
        "candidate_only":True,"complete_source":False,"indices":remaining,
        "remaining_by_flag":dict(gaps),"baseline_required_zeros":7066,
        "source_or_opening_completion_claim":False}))
    return {"covered":covered,"new_candidate_positions":gain,
        "retained_originals":len(retained),"remaining_required":len(remaining),
        "remaining_by_flag":{str(flag):count for flag,count in gaps.items()},"stream":buffer,
        "files":{name:api.meta(folder/name) for name in
            ("selector.bin","classification.bin","retained.json","remaining.json")}}

def run(spec,out,api,verify=False):
    pins,r,m,stream,cross,cs=api.runtime(spec,out)
    cases=literals(spec,r,api);folder=out/("check" if verify else "measure")
    assert not folder.exists();folder.mkdir()
    old=r.runtime.state();started=time.monotonic();error=None;complete=False
    counts={"actual_literal_checks":0,"fresh_native_public_checks":0,"native_commits":0}
    records=[];gain=0;expected_records=None;old_report=None
    lease_path=out/"work/inputs.json";journal=out/"work/originals.jsonl"
    try:
        with r.runtime.bounded_runtime():
            with m.Coverage() as cover:
                before_clear=r.runtime.collect_and_check()
                release_flags(cover,r.d);after_clear=r.runtime.collect_and_check()
                with deadline(600,r):
                    retained,indices,base=baseline(spec,out,folder,cover,r,stream,api,cross,cs,cases)
                    lease={"format":FORMAT+"-LEASE-V1","candidate_only":True,"complete_source":False,
                        "inputs":pins,"seed":api.meta(out/"seed.json"),
                        "positive_seed":api.meta(out/"seed/positive.jsonl"),
                        "source_candidate":api.meta(api.safe(spec["literal"]["candidate"])),
                        "source_receipt":api.meta(api.safe(spec["literal"]["receipt"])),
                        "cases":cases,"baseline":{"covered":7153168,"retained_originals":45494,
                            "selector":base["selector"],"retained":base["retained"],
                            "classification":base["classification"]},
                        "limits":spec["limits"],"original_only_reconstruction":True,
                        "saved_selectors_used":False,"native_game_queries":0}
                    if verify:
                        assert api.read(lease_path.read_bytes())==lease
                        old_report=api.read((out/"measure/report.json").read_bytes())
                        assert old_report["format"]==FORMAT+"-MEASUREMENT-V1"
                        assert old_report["measurement_complete"] is True
                        assert old_report["inputs"]==pins and old_report["error"] is None
                        assert old_report["lease"]==api.meta(lease_path)
                    else:
                        assert not lease_path.exists() and not journal.exists()
                        api.exact(lease_path,api.encoded(lease));api.exact(journal,b"")
                    lease_hash=api.meta(lease_path)["sha256"];tip="0"*64
                    if verify:
                        expected_records,expected_tip=read_originals(journal,lease_hash,api)
                        assert old_report["original_journal"]==api.meta(journal)
                    for ordinal,case in enumerate(cases):
                        index=case["index"];x=r.d.decode(index);row=case["row"]
                        live(r)
                        # A prior receipt is provenance only. Replay this actual
                        # literal certificate on both measurement and final gate.
                        r.check_certificate(x,frozenset(row[0]),row[1:])
                        counts["actual_literal_checks"]+=1;live(r)
                        before_token=cover.get(index);ticket=None
                        try:
                            ticket=cover.probe(row)
                            assert ticket["row"]==row and ticket["row_sha256"]==case["row_sha256"]
                            assert type(ticket["gain"]) is int and ticket["gain"]>=0
                            if not before_token:
                                assert ticket["gain"]>0,"Public-valid current zero missed by native coverage"
                            if ticket["gain"]:
                                cover.check(ticket)
                                counts["fresh_native_public_checks"]+=1
                            else:
                                assert ticket["witness"]==-1 and before_token>0
                            live(r)
                            record={"format":FORMAT+"-ORIGINAL-V1","candidate_only":True,
                                "sequence":ordinal,"previous_sha256":tip,"lease_sha256":lease_hash,
                                "frame_sha256":FRAME,"row":row,"row_sha256":case["row_sha256"],
                                "witness":index,"witness_x":case["x7"],"public_checked":True,
                                "native_witness":ticket["witness"],
                                "native_witness_x":sorted(r.d.decode(ticket["witness"])) if ticket["gain"] else None,
                                "native_public_checked":bool(ticket["gain"]),
                                "candidate_gain":ticket["gain"],"prior_target_token":before_token,
                                "origin":{"kind":"completed_literal_four","source_index":index,
                                    "source_candidate":api.meta(api.safe(spec["literal"]["candidate"])),
                                    "source_receipt":api.meta(api.safe(spec["literal"]["receipt"])),
                                    "actual_target_public_checked":True}}
                            if verify:
                                assert record==expected_records[ordinal]
                            with api.protected():
                                if not verify:r.append(journal,record)
                                if ticket["gain"]:
                                    added=ticket["gain"];assigned=cover.commit(ticket);ticket=None
                                    retained.append(row);counts["native_commits"]+=1;gain+=added
                                    assert assigned==len(retained) and cover.next_token==assigned+1
                                    assert cover.get(index)==(before_token or assigned)
                                else:
                                    cover.discard(ticket);ticket=None
                                assert cover.get(index)>0
                                tip=r.digest(r.encoded(record));records.append(record)
                        finally:
                            if ticket is not None:cover.discard(ticket)
                        r.runtime.collect_and_check()
                    assert counts["actual_literal_checks"]==len(records)==4
                    assert len(retained)==45494+counts["native_commits"]
                    assert counts["native_commits"]==counts["fresh_native_public_checks"]
                    assert cover.statistics["probes"]==45693 and gain==sum(z["candidate_gain"] for z in records)
                    if verify:assert tip==expected_tip
                    result=snapshot(folder,cover,retained,indices,gain,r,stream,api)
                    assert all(cover.get(z["index"])>0 for z in cases)
                    statistics=dict(cover.statistics);final_rss=r.runtime.collect_and_check()
                    assert r.d.flags.cache_info().currsize==0
                    if verify:
                        assert result["files"]==old_report["result"]["files"]
                        for key in ("covered","new_candidate_positions","retained_originals",
                                    "remaining_required","remaining_by_flag"):
                            assert result[key]==old_report["result"][key],key
                        assert counts==old_report["checks"] and statistics==old_report["statistics"]
                    complete=True
        assert r.runtime.state()==old
        api.recheck(pins);loaded=api.loaded(pins)
        report={"format":FORMAT+("-FRESH-VERIFICATION-V1" if verify else "-MEASUREMENT-V1"),
            "candidate_only":True,"complete_source":False,"measurement_complete":complete,
            "inputs":pins,"lease":api.meta(lease_path),"seed":api.meta(out/"seed.json"),
            "original_journal":api.meta(journal),"original_journal_tip":tip,
            "baseline":base,"result":result,"checks":counts,"statistics":statistics,
            "input_originals":45693,"new_actual_originals":4,
            "all_literal_certificates_freshly_checked":True,
            "every_positive_native_gain_has_fresh_public_witness":True,
            "fsynced_original_before_nonce_commit":True,
            "saved_selectors_used":False,"native_game_queries":0,
            "separate_fresh_process":verify,"full_selector_and_retained_equality":verify,
            "runtime_restored":True,"loaded_repository_python":loaded,
            "before_clear":before_clear,"after_clear":after_clear,"final_rss":final_rss,
            "error":None,"seconds":time.monotonic()-started,
            "source_or_opening_completion_claim":False}
        if verify:report["measurement_report"]=api.meta(out/"measure/report.json")
        api.exact(folder/"report.json",api.encoded(report))
        api.exact(folder/"manifest.json",api.encoded({"candidate_only":True,"complete_source":False,
            "files":{**result["files"],"report.json":api.meta(folder/"report.json")}}))
        if verify:
            api.exact(out/"verified.json",api.encoded({"format":FORMAT+"-PROPAGATION-CHECK-V1",
                "candidate_only":True,"complete_source":False,"measurement_validated":True,
                "full_domain_selector_and_retained_equality":True,"native_game_queries":0,
                "baseline_covered":7153168,"covered":result["covered"],
                "new_candidate_positions":gain,"input_originals":45693,
                "retained_originals":len(retained),"remaining_required":result["remaining_required"],
                "remaining_by_flag":result["remaining_by_flag"],"new_actual_originals":4,
                "fresh_literal_checks_per_process":4,"fresh_native_witness_checks_per_process":counts["native_commits"],
                "measurement":api.meta(out/"measure/report.json"),"verification":api.meta(folder/"report.json"),
                "original_journal":api.meta(journal),"proof_inputs":pins,
                "source_or_opening_completion_claim":False}))
        print(api.encoded({"phase":"verify" if verify else "measure","complete":True,
            "covered":result["covered"],"gain":gain,"retained":len(retained),
            "remaining_by_flag":result["remaining_by_flag"],"native_game_queries":0}).decode(),end="",flush=True)
    except BaseException as exc:
        error=type(exc).__name__+": "+str(exc)
        raise
    finally:
        assert r.runtime.state()==old
        api.recheck(pins)
        api.atomic(folder/"status.json",{"candidate_only":True,"complete_source":False,
            "phase":"verify" if verify else "measure","measurement_complete":complete,
            "error":error,"checks":counts,"journal":api.meta(journal) if journal.exists() else None,
            "runtime_restored":True,"native_game_queries":0,"seconds":time.monotonic()-started})
