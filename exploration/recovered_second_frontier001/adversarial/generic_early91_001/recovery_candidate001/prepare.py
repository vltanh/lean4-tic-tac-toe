"""Build a new candidate-only main24 worker from authenticated checkpoint041 files.

This is a documented specialization, not byte recovery of the unavailable v3/v4
main24 discovery code. It never changes the six frozen source-proof files.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path, PurePosixPath
import argparse
import ast
import hashlib
import json
import tarfile

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
P="exploration/recovered_second_frontier001/"
DONOR=ROOT/P/"root_shared_early0_001/main60"
TARGET=HERE/"candidate"
CHECKPOINT="5279888b1570ea6da9961609257b2dcfebdc423f"
ARCHIVE_MANIFEST=ROOT/"exploration/recovery_checkpoint/progress041/four_final_and_shadows001.json"
ARCHIVE_MANIFEST_BLOB="a0b3fed204c3f988cdec607098d9f4fd0fdc4c32"
ARCHIVE_SHA256="f45c8d818802a51c7edfb95d78b4889405c5788498189806533fe18d053f6488"
BASELINE_REL=P+"root_shared91_fours001/discovery001/snapshots/pass048"
DONOR_BLOBS={
    "common.py":"f895f274f6d0ebef2cf32edd165964b001b857eb",
    "marking_v2.py":"ced5556f165725547446021886b832e2b9efa3a6",
    "worker_v3.py":"d8f881263ab3e77218e5686904abc16ca642cc76",
    "coverage.cpp":"cdec713f1a0cde42f627598a0b44cdbf85d110f3",
    "engine/engine.py":"e2b603291b16b2869f425b4d30687e743d2b26ec",
    "engine/native_finder.cpp":"150117b67dcebab1cd1dc2b5d771aaf73cb1e9a0",
}
PROOF_DOMAINS=ROOT/P/"adversarial/generic_early91_001/source_proof/domains.py"
PROOF_DOMAINS_BLOB="3f3067bfcad08686bf5db4612a02cbbce6093b43"

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def git_blob(raw):
    return hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()

def write_exact(path,raw):
    path=Path(path)
    assert path.resolve().is_relative_to(ROOT)
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():
        assert path.is_file() and not path.is_symlink() and path.read_bytes()==raw,("Existing output differs",str(path))
    else:
        with path.open("xb") as stream:
            assert stream.write(raw)==len(raw)

def restore_archive():
    raw=ARCHIVE_MANIFEST.read_bytes()
    assert git_blob(raw)==ARCHIVE_MANIFEST_BLOB
    record=json.loads(raw)
    assert record["format"]=="ROOT-FOUR-SNAPSHOT-RECOVERY-V1"
    assert record["candidate_only"] is True and record["complete_source"] is False
    assert record["file_count"]==len(record["files"])==72
    archive=ROOT/record["archive"]["path"]
    raw_archive=archive.read_bytes()
    assert meta(raw_archive)=={k:record["archive"][k] for k in ("bytes","sha256")}
    assert record["archive"]["sha256"]==ARCHIVE_SHA256 and len(raw_archive)==9390098
    del raw_archive
    allowed=record["files"]
    assert sum(pin["bytes"] for pin in allowed.values())<64<<20
    with tarfile.open(archive,"r:gz") as tar:
        members=tar.getmembers()
        names=[item.name for item in members]
        assert len(names)==len(set(names))==72 and set(names)==set(allowed)
        for item in members:
            path=PurePosixPath(item.name)
            assert not path.is_absolute() and ".." not in path.parts
            assert item.name.startswith(P+"root_shared91_fours001/")
            assert item.isfile() and not item.issym() and not item.islnk()
            pin=allowed[item.name]
            assert item.size==pin["bytes"] and item.size<=32<<20
            stream=tar.extractfile(item)
            assert stream is not None
            raw=stream.read(item.size+1)
            assert meta(raw)==pin
            write_exact(ROOT/item.name,raw)
    return record

def replace(text,old,new,count=1):
    assert text.count(old)==count,("Unexpected donor text",old,text.count(old),count)
    return text.replace(old,new)

def prepare():
    archive=restore_archive()
    inputs={str(ARCHIVE_MANIFEST.relative_to(ROOT)):meta(ARCHIVE_MANIFEST.read_bytes()),
            str(PROOF_DOMAINS.relative_to(ROOT)):meta(PROOF_DOMAINS.read_bytes()),
            str((HERE/"domains_template.py").relative_to(ROOT)):meta((HERE/"domains_template.py").read_bytes()),
            str(Path(__file__).relative_to(ROOT)):meta(Path(__file__).read_bytes())}
    assert git_blob(PROOF_DOMAINS.read_bytes())==PROOF_DOMAINS_BLOB
    donor={}
    for name,blob in DONOR_BLOBS.items():
        raw=(DONOR/name).read_bytes()
        assert git_blob(raw)==blob
        inputs[str((DONOR/name).relative_to(ROOT))]=meta(raw)
        donor[name]=raw.decode()
    common=replace(donor["common.py"],
        "paths=[Path(__file__),Path(d.__file__),",
        "paths=[Path(__file__),Path(d.__file__),d.SOURCE_DOMAINS,")
    native=donor["coverage.cpp"].replace("shared_early0_main60","shared_early91_recovery")
    native=replace(native,"for(int p:{0,1,120})base|=bit(p);","for(int p:{1,91,93})base|=bit(p);")
    native=replace(native,"for(int p:{4,31,33,60,62,91})before|=bit(p);",
                          "for(int p:{0,24,31,33,62,124})before|=bit(p);")
    native=replace(native,"std::array<std::uint64_t,4> counts{};","std::array<std::uint64_t,5> counts{};")
    native=replace(native,"if(kind==1)marked.set(index);","if(kind==1||kind==4)marked.set(index);")
    native=replace(native,"std::array<std::uint64_t,4>{7154957,11,5223,54}",
                          "std::array<std::uint64_t,5>{7136248,123,4770,120,18984}")
    native=replace(native,"if(four)return 2;",
        "if(four)return count(x&(bit(90)|bit(92)|bit(94)))==2?4:2;")
    native=replace(native,"flags[index]!=1","(flags[index]!=1&&flags[index]!=4)",2)
    marking=donor["marking_v2.py"].replace("shared_early0_main60","shared_early91_recovery")
    marking=replace(marking,"self.flags[witness.value] != 1","self.flags[witness.value] not in (1,4)")
    marking=replace(marking,"if flag == 1)","if flag in (1,4))")
    worker=donor["worker_v3.py"].replace("shared_early0_main60","shared_early91_recovery")
    worker=worker.replace("SHARED-EARLY0-MAIN60","SHARED-EARLY91-RECOVERY")
    worker=replace(worker,"from marking_v2 import Coverage,little_endian,native_inputs",
                          "from marking import Coverage,little_endian,native_inputs")
    begin=worker.index("def old_hints():\n")
    end=worker.index("\ndef actual_hint(raw):",begin)
    new_hints='''def old_hints():
    baseline=d.ROOT/"'''+BASELINE_REL+'''"
    manifest=r.read(baseline/"manifest.json")
    assert r.meta(baseline/"manifest.json")=={"bytes":496,"sha256":"eed5e41650f17866d1970ab7e663d409ba44ed649b1d88c14fb0c66559a3615f"}
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert set(manifest["files"])=={"table.json","table.coverage","classification.bin","report.json"}
    for name,pin in manifest["files"].items():
        assert r.meta(baseline/name)==pin
    path=baseline/"table.json"
    obj=r.read(path)
    assert obj["frame"]==d.frame() and obj["candidate_only"] is True
    assert obj["complete_source"] is False and obj["covered"]==6555318
    rows=[r.normalize(row) for row in obj["supports"]]
    assert len(rows)==17283 and len({r.encoded(row) for row in rows})==17283
    # Only original rows are rebuilt. Old selectors are hash-bound provenance,
    # not coverage, source, or local-minimax premises.
    return path,rows,{h for row in rows for h in row[2]}

'''
    worker=worker[:begin]+new_hints+worker[end+1:]
    worker=replace(worker,"started=time.monotonic();source,imports,masks=old_hints()",
                          "started=time.monotonic();source,baseline_rows,masks=old_hints();imports=[]")
    worker=replace(worker,
        "paths=[Path(__file__),HERE/'marking_v2.py',HERE/'copied_inputs.json',HERE/'worker_v2_delta.json',HERE/'worker_v3_delta.json',",
        "paths=[Path(__file__),HERE/'marking.py',HERE/'copied_inputs.json',\n"
        "           source.parent/'manifest.json',source.parent/'table.coverage',source.parent/'classification.bin',source.parent/'report.json',")
    worker=replace(worker,
        "preferred=tuple(q for q,_ in Counter(next(iter(set(row[0])-d.BEFORE)) for row in imports).most_common())",
        "frequency=tuple(q for q,_ in Counter(next(iter(set(row[0])-d.BEFORE)) for row in baseline_rows+imports).most_common())\n"
        "    preferred=tuple(dict.fromkeys((*a.preferred,*frequency)))")
    worker=replace(worker,"oldrows=[];oldseen=set()",
        "oldrows=baseline_rows;oldseen={r.encoded(row) for row in oldrows};baseline_rows=[]")
    worker=replace(worker,
        "initial_values,initial=cover.copy();del initial_values;ready=True",
        "initial_values,initial=cover.copy();del initial_values\n"
        "                    assert initial>=6555318,'Original-only baseline reconstruction lost candidates'\n"
        "                    ready=True")
    worker=replace(worker,"kinds={'all':{0,2,3},'quiet':{0,3},'four':{2}}[a.kind]",
                          "kinds={'all':{0,2,3},'quiet':{0},'four':{2},'fork':{3}}[a.kind]")
    worker=replace(worker,"choices=('all','quiet','four')","choices=('all','quiet','four','fork')")
    worker=replace(worker,"p.add_argument('--axes',type=int,nargs='+',default=[0,1,2])",
        "p.add_argument('--axes',type=int,nargs='+',default=[0,1,2])\n"
        "    p.add_argument('--preferred',type=int,nargs='*',default=[])")
    worker=replace(worker,"assert a.axes and set(a.axes)<=set(range(3))",
        "assert a.axes and set(a.axes)<=set(range(3))\n"
        "    assert len(a.preferred)==len(set(a.preferred)) and set(a.preferred)<=d.BOARD")
    generated={"domains.py":(HERE/"domains_template.py").read_text(),
               "common.py":common,"coverage.cpp":native,"marking.py":marking,
               "worker.py":worker,"engine/engine.py":donor["engine/engine.py"],
               "engine/native_finder.cpp":donor["engine/native_finder.cpp"]}
    for name,code in generated.items():
        if name.endswith(".py"):ast.parse(code,filename=name)
        write_exact(TARGET/name,code.encode())
    record={"format":"SHARED91-RECOVERY-CANDIDATE-CODE-V1","candidate_only":True,
        "complete_source":False,"checkpoint":CHECKPOINT,"source_inputs":inputs,
        "archive":archive["archive"],"baseline":BASELINE_REL,
        "baseline_originals":17283,"baseline_reported_candidates":6555318,
        "historical_selectors_used_as_proof":False,"old_worker_byte_recovery_claim":False,
        "six_frozen_source_proof_files_modified":False,
        "changes":["Exact independent main24 domain and 123-win/18984-carrier exclusions",
                   "Authenticated baseline original-only native reconstruction",
                   "Preferred reply CLI and disjoint quiet/four/fork scheduling",
                   "Imported baseline remains candidate-only; every new actual witness is freshly checked",
                   "Unchanged Hall/matching, public admission, fsync-before-nonce and runtime ceilings"],
        "generated":{name:meta(code.encode()) for name,code in generated.items()}}
    write_exact(TARGET/"copied_inputs.json",encoded(record))
    print(json.dumps({"candidate_directory":str(TARGET.relative_to(ROOT)),
        "generated_files":len(generated),"baseline":BASELINE_REL,"candidate_only":True},sort_keys=True))

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.parse_args()
    prepare()
