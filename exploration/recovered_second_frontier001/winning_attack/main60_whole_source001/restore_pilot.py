"""Restore exact historical pilot inputs from durable current bytes.

This reconstructs provenance only. Every derived file must match its old byte
pin before installation. No previous validity or coverage claim is adopted.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
import gc
import hashlib
import importlib.util
from itertools import combinations
import os
from pathlib import Path
import sys
if __package__:
    from . import common as b
else:
    import common as b

def put(plan,name,raw):
    assert name in plan["pilot_restoration"]["outputs"]
    assert name in plan["bootstrap_inputs"]
    b.exact(b.relative(name),raw,allowed=plan["bootstrap_inputs"])

def journal(plan,recipe):
    source=b.load(b.safe(recipe["manifest"]))
    assert source["format"]=="MAIN60-PILOT-LOSSLESS-JOURNAL-RANGES-V1"
    name=source["original_path"];pin=plan["bootstrap_inputs"][name]
    assert name in recipe["outputs"] and b.part(source["original"])==b.part(pin)
    parts=source["parts"]
    assert len(parts)==17
    path=b.relative(name)
    if path.exists():
        assert b.meta(path)==b.part(pin)
        return
    path.parent.mkdir(parents=True,exist_ok=True)
    temporary=path.with_name(path.name+".next")
    assert not temporary.exists()
    digest=hashlib.sha256();offset=0
    try:
        with temporary.open("xb") as target:
            for number,item in enumerate(parts):
                assert item["part"]==number and item["offset"]==offset
                assert type(item["bytes"]) is int and 0<item["bytes"]<=1<<20
                part_name=recipe["parts_prefix"]+"/"+item["path"]
                assert b.part(plan["proof_inputs"][part_name])==b.part(item)
                raw=b.safe(part_name).read_bytes();b.check_raw(raw,item)
                assert target.write(raw)==len(raw)
                digest.update(raw);offset+=len(raw)
            target.flush();os.fsync(target.fileno())
        assert {"bytes":offset,"sha256":digest.hexdigest()}==b.part(pin)
        os.replace(temporary,path)
    finally:
        if temporary.exists():temporary.unlink()
    assert b.meta(path)==b.part(pin)

def restore(plan):
    recipe=plan["pilot_restoration"]
    assert recipe["format"]=="MAIN60-PILOT-PROVENANCE-RESTORATION-V1"
    assert recipe["candidate_reconstruction_requires_exact_hashes"] is True
    assert len(recipe["outputs"])==len(set(recipe["outputs"]))==12
    assert len(recipe["copies"])==6
    for item in recipe["copies"]:
        source=b.safe(item["source"]);destination=item["destination"]
        assert b.part(plan["proof_inputs"][item["source"]])==b.part(plan["bootstrap_inputs"][destination])
        put(plan,destination,source.read_bytes())
    journal(plan,recipe)
    old_prefix=recipe["old_output"]
    baseline=plan["baseline"]
    for item in baseline.values():
        assert b.meta(b.safe(item["path"]))==b.part(item)
    put(plan,old_prefix+"/classification.bin",
        b.safe(baseline["classification.bin"]["path"]).read_bytes())
    rows=b.load(b.safe(baseline["retained.json"]["path"]))
    count=recipe["retained_prefix_count"]
    assert count==43631 and len(rows)==45498
    rows=rows[:count]
    put(plan,old_prefix+"/retained.json",b.encoded(rows))
    tokens=b.binary(b.safe(baseline["selector.bin"]["path"]))
    assert all(0<=token<=45498 for token in tokens)
    for i,token in enumerate(tokens):
        if token>count:tokens[i]=0
    assert sum(bool(token) for token in tokens)==recipe["old_direct_count"]==7151149
    assert set(tokens)-{0}==set(range(1,count+1))
    if sys.byteorder!="little":tokens.byteswap()
    put(plan,old_prefix+"/fresh.coverage",tokens.tobytes())
    if sys.byteorder!="little":tokens.byteswap()
    # Pinned endpoint geometry creates the same finite obligations used before.
    module_name="_main60_pilot_provenance_geometry"
    assert module_name not in sys.modules
    geometry=b.safe(recipe["geometry"])
    assert b.meta(geometry)==b.part(plan["proof_inputs"][recipe["geometry"]])
    spec=importlib.util.spec_from_file_location(module_name,geometry)
    g=importlib.util.module_from_spec(spec);sys.modules[module_name]=g
    spec.loader.exec_module(g)
    targets=b.load(b.safe(recipe["targets"]))
    assert targets["format"]=="MAIN60-FORCING-PILOT-TARGETS-V1"
    structure=g.structure(targets["targets"])
    assert structure["summary"]==targets["geometry"]
    put(plan,old_prefix+"/obligations.json",b.encoded(structure))
    used={};states={};uncovered=set()
    def offer(shadow,target):
        index=g.index_of(shadow);token=tokens[index]
        if not token:
            uncovered.add(index);return
        assert 1<=token<=len(rows)
        row=rows[token-1];q,=frozenset(row[0])-g.BEFORE
        if q in target:return
        assert not shadow&frozenset(row[0])
        used[token]=row;states[index]=token
    for row in structure["h8"].values():
        x=g.cells(row["x8"])
        for erased in sorted(x-g.BASE):offer(x-{erased},x)
    for row in structure["h9"].values():
        x=g.cells(row["x9"])
        for pair in combinations(sorted(x-g.BASE),2):offer(x-frozenset(pair),x)
    remap={token:i+1 for i,token in enumerate(sorted(used))}
    hints={"format":"MAIN60-FORCING-PILOT-SHADOW-HINTS-V1","candidate_only":True,
           "complete_source":False,"base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
           "supports":[used[token] for token in sorted(used)],
           "states":{str(i):remap[token] for i,token in sorted(states.items())},
           "uncovered_shadow_indices":sorted(uncovered),
           "fresh_reconstruction_only":True,"historical_selector_adopted":False,
           "certificate_validity_assumed":False,"native_game_queries":0}
    put(plan,old_prefix+"/shadow_hints.json",b.encoded(hints))
    b.recheck({name:plan["bootstrap_inputs"][name] for name in recipe["outputs"]})
    result={"format":"MAIN60-PILOT-PROVENANCE-RESTORED-V1",
            "files":{name:b.meta(b.safe(name)) for name in recipe["outputs"]},
            "all_twelve_old_byte_pins_matched":True,
            "historical_validity_adopted":False,"new_search_queries":0}
    del structure,hints,rows,tokens,used,states
    gc.collect();b.rss()
    return result
