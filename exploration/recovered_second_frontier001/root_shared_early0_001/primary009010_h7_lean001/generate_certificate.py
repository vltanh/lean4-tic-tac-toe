"""Generate explicit kernel-checkable books for exactly 10 Primary009010 H7 starts.

Candidate rows and selected bindings are untrusted proof-search inputs.
LocalFamilies/LocalMoves check every local response, component embedding and
crossing pair.  A proved one-endpoint counter lemma supplies ordinary O7=32
nonloss from each forced X8=34 book plus one explicit X-safety check.
"""
if not __debug__:raise RuntimeError("Assertions required")
from functools import lru_cache
from itertools import combinations
from pathlib import Path
import argparse
import base64
import hashlib
import importlib.util
import json
import resource
import signal
import sys
import time
import pynauty

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
MODULE="FiveCube.Primary009010H7"
OUTPUT=CASE/"FiveCube/Primary009010H7"
AUDIT=CASE/"scripts/AuditPrimary009010H7.lean"
BOARD=frozenset(range(125))
BASE_X=frozenset((0,1,60,120))
O6=frozenset((4,30,31,33,62,91))
REPLY_O7=32
FORCED_X8=34
O7=O6|{REPLY_O7}
H7_VARIABLES=tuple(sorted(BOARD-BASE_X-O6))
H8_VARIABLES=tuple(sorted(BOARD-BASE_X-{FORCED_X8}-O7))
H7_MASK_SHA="6965584aca6cc1c3a34b08314ce55dc91a0ab902d394b9bfc719165763458a4a"
H8_MASK_SHA="87d8abb0cfc1cc213d40229205ffcbdee0aa6ca040f9b1c57f54c36b89e47ea4"
MAX_NODES=10000
MAX_FILES=128
MAX_BYTES=16<<20
MAX_FILE_BYTES=4<<20

def encoded(v):
    return (json.dumps(v,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()
def read(raw):
    def unique(items):
        value=dict(items);assert len(value)==len(items);return value
    return json.loads(raw,object_pairs_hook=unique,parse_constant=lambda x:(_ for _ in ()).throw(ValueError(x)))
def meta(path):
    raw=Path(path).read_bytes()
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}
def checked(path,pin):
    path=Path(path);assert path.resolve()==path and path.is_file() and not path.is_symlink()
    assert path.stat().st_size==pin["bytes"]<=8<<20
    raw=path.read_bytes();assert hashlib.sha256(raw).hexdigest()==pin["sha256"]
    if "git_blob" in pin:
        assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==pin["git_blob"]
    return raw
def authority(expected):
    raw=(HERE/"authority.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="PRIMARY009010-H7-LEAN-AUTHORITY-V1"
    assert spec["prefix"]==str(HERE.relative_to(ROOT))
    assert spec["module"]==MODULE and spec["pynauty_version"]=="2.8.8.1"
    assert pynauty.__version__==spec["pynauty_version"]
    for name,pin in spec["files"].items():
        relative=Path(name)
        assert not relative.is_absolute() and ".." not in relative.parts and str(relative)==name
        checked(ROOT/name,pin)
    return spec
def points(value):
    return tuple(i for i in range(value.bit_length()) if value>>i&1)
def mask(cells):
    return sum(1<<p for p in cells)
def triple(index,variables):
    assert type(index) is int and 0<=index<len(variables)*(len(variables)-1)*(len(variables)-2)//6
    c=2
    while (c+1)*c*(c-1)//6<=index:c+=1
    left=index-c*(c-1)*(c-2)//6;b=1
    while (b+1)*b//2<=left:b+=1
    a=left-b*(b-1)//2
    assert 0<=a<b<c<len(variables)
    return frozenset((variables[a],variables[b],variables[c]))
def rank3(cells,variables):
    ranks={p:i for i,p in enumerate(variables)}
    a,b,c=sorted(ranks[p] for p in cells)
    return a+b*(b-1)//2+c*(c-1)*(c-2)//6
def check_selected_mask(descriptor,indices,size,expected_sha):
    assert descriptor["encoding"]=="LSB0-COLEX-BITSET-V1"
    assert descriptor["universe"]==size and descriptor["set_bits"]==10
    assert descriptor["bytes"]==(size+7)//8 and descriptor["sha256"]==expected_sha
    binary=base64.b64decode(descriptor["base64"],validate=True)
    assert base64.b64encode(binary).decode()==descriptor["base64"]
    expected=bytearray((size+7)//8)
    for index in indices:
        assert type(index) is int and 0<=index<size
        expected[index//8]|=1<<(index%8)
    assert len(set(indices))==10 and binary==bytes(expected)
    assert hashlib.sha256(binary).hexdigest()==expected_sha
def transform(p,axis):
    xyz=(p//25,p//5%5,p%5)
    axes=[j for j in range(3) if j!=axis]+[axis]
    return 25*xyz[axes[0]]+5*xyz[axes[1]]+xyz[axes[2]]
def lines():
    result=set()
    for a,b in combinations(range(125),2):
        aa=(a//25,a//5%5,a%5);bb=(b//25,b//5%5,b%5)
        delta=tuple(bb[i]-aa[i] for i in range(3))
        if any(t%4 for t in delta):continue
        step=tuple(t//4 for t in delta)
        if all(-1<=t<=1 for t in step):
            result.add(frozenset(25*(aa[0]+k*step[0])+5*(aa[1]+k*step[1])+aa[2]+k*step[2] for k in range(5)))
    assert len(result)==109
    return tuple(sorted(result,key=lambda e:tuple(sorted(e))))
LINES=lines()

@lru_cache(maxsize=10000)
def canonical(family):
    if not family:return (),()
    n=max(family).bit_length()
    adjacency={p:[] for p in range(n+len(family))}
    for i,edge in enumerate(family,n):
        for p in points(edge):
            adjacency[p].append(i);adjacency[i].append(p)
    graph=pynauty.Graph(n+len(family),adjacency_dict=adjacency,
        vertex_coloring=[set(range(n)),set(range(n,n+len(family)))])
    order=tuple(pynauty.canon_label(graph)[:n]);assert sorted(order)==list(range(n))
    rank={p:i for i,p in enumerate(order)}
    return tuple(sorted(sum(1<<rank[p] for p in points(edge)) for edge in family)),order
def normalize(edges):
    small=[]
    for edge in sorted(set(edges),key=lambda e:(e.bit_count(),e)):
        if not any(t&edge==t for t in small):small.append(edge)
    active=0
    for edge in small:active|=edge
    layout=points(active)
    compressed=tuple(sorted(sum(1<<i for i,p in enumerate(layout) if edge>>p&1) for edge in small))
    family,order=canonical(compressed)
    return family,tuple(layout[i] for i in order)
def pairing(family):
    if 2*len(family)>max(family).bit_length():return None
    slots=[points(edge) for edge in family for _ in range(2)];owner={}
    def place(i,seen):
        for p in slots[i]:
            if p in seen:continue
            seen.add(p)
            if p not in owner or place(owner[p],seen):
                owner[p]=i;return True
        return False
    if not all(place(i,set()) for i in range(len(slots))):return None
    inverse={i:p for p,i in owner.items()}
    return [sorted((inverse[2*i],inverse[2*i+1])) for i in range(len(family))]
@lru_cache(maxsize=100000)
def defend(edges):
    if not edges:return True
    if any(e.bit_count()<2 for e in edges):return False
    active=0
    for e in edges:active|=e
    for p in points(active):
        short=[e&~(1<<p) for e in edges]
        threats={e for e in short if e.bit_count()==1}
        if len(threats)>1:return False
        replies=points(next(iter(threats))) if threats else points(active&~(1<<p))
        if not any(defend(tuple(sorted({e for e in short if not e>>q&1}))) for q in replies):return False
    return True
def crossing_pairs(edges,spare):
    slots=[tuple(sorted(e&spare)) for e in edges for _ in range(2)];owner={}
    def place(i,seen):
        for p in slots[i]:
            if p in seen:continue
            seen.add(p)
            if p not in owner or place(owner[p],seen):
                owner[p]=i;return True
        return False
    for i in sorted(range(len(slots)),key=lambda j:(len(slots[j]),j)):
        assert place(i,set()),("No crossing matching",i)
    inverse={i:p for p,i in owner.items()}
    pairs=[sorted((inverse[2*i],inverse[2*i+1])) for i in range(len(edges))]
    assert len({p for pair in pairs for p in pair})==2*len(edges)
    assert all(set(pair)<=edge&spare for pair,edge in zip(pairs,edges))
    return pairs

def generate(spec):
    started=time.monotonic()
    assert not OUTPUT.exists() and not AUDIT.exists()
    OUTPUT.mkdir(parents=True)
    candidate=read(checked(ROOT/spec["candidate"]["path"],spec["candidate"]))
    data=read(checked(ROOT/spec["bindings"]["path"],spec["bindings"]))
    domain=read(checked(ROOT/spec["domain"]["path"],spec["domain"]))
    assert candidate["format"]=="PRIMARY009010-ADDITIVE-COLD-PROPOSALS-V1"
    assert domain["format"]=="PRIMARY32-10-COUNTER-DOMAIN-V1"
    assert domain["counter_O7"]==REPLY_O7 and domain["forced_X8"]==FORCED_X8
    assert domain["selected_positions"]==10
    rows=candidate["supports"];bindings=data
    assert len(rows)==4 and len(bindings)==10
    assert [r["index"] for r in bindings]==sorted({r["index"] for r in bindings})
    assert domain["frame"]["base_x"]==sorted(BASE_X) and domain["frame"]["before_o"]==sorted(O6)
    assert domain["frame"]["variables"]==list(H7_VARIABLES) and domain["frame"]["degree"]==3
    assert domain["child_frame"]==candidate["frame"]
    assert candidate["frame"]["base_x"]==sorted(BASE_X|{FORCED_X8})
    assert candidate["frame"]["before_o"]==sorted(O7)
    assert candidate["frame"]["variables"]==list(H8_VARIABLES) and candidate["frame"]["degree"]==3
    check_selected_mask(domain["H7_mask"],[r["index"] for r in bindings],246905,H7_MASK_SHA)
    check_selected_mask(domain["H8_mask"],[r["H8_index"] for r in bindings],234136,H8_MASK_SHA)
    assert any(edge<=O7|{FORCED_X8} for edge in LINES)
    renderer_path=ROOT/spec["renderer"]["path"]
    renderer_spec=importlib.util.spec_from_file_location("primary009010_lean_renderer",renderer_path)
    renderer=importlib.util.module_from_spec(renderer_spec);renderer_spec.loader.exec_module(renderer)
    local_rows={}
    def record(family,value):
        assert len(local_rows)<MAX_NODES
        local_rows[family]=value
    def visit(family):
        if family in local_rows:return
        assert len(local_rows)<MAX_NODES and defend(family),("No local defense",family)
        if not family:record(family,[]);return
        pairs=pairing(family)
        if pairs is not None:record(family,{"pairs":pairs});return
        n=max(family).bit_length()
        assert all(e.bit_count()>=2 for e in family)
        for edge in family:
            if edge.bit_count()!=2:continue
            p,q=points(edge)
            child,layout=normalize(e&~edge for e in family if e&edge!=edge)
            if defend(child):
                assert not child or max(child).bit_length()<n
                visit(child);record(family,[p,q,list(child),list(layout)]);return
        replies=[]
        for p in range(n):
            short=[e&~(1<<p) for e in family]
            threats={e for e in short if e.bit_count()==1};assert len(threats)<=1
            choices=points(next(iter(threats))) if threats else tuple(q for q in range(n) if q!=p)
            for q in choices:
                child,layout=normalize(e for e in short if not e>>q&1)
                if defend(child):
                    assert not child or max(child).bit_length()<n
                    visit(child);replies.append([p,q,list(child),list(layout)]);break
            else:raise AssertionError(("Missing exact local reply",family,p))
        record(family,replies)
    leaves=[];used=set();crossing_count=0
    for binding in bindings:
        index,token,q=binding["index"],binding["token"],binding["reply"]
        assert type(token) is int and 1<=token<=len(rows) and type(q) is int
        row=rows[token-1]
        oo,axis,masks=row
        assert type(axis) is int and axis in range(3) and len(masks)==5
        assert all(type(m) is int and 0<=m<1<<25 for m in masks)
        extra=triple(index,H7_VARIABLES)
        assert not extra&{REPLY_O7,FORCED_X8}
        assert binding["H8_index"]==rank3(extra,H8_VARIABLES)
        x7=BASE_X|extra;x=x7|{FORCED_X8};o=frozenset(oo)
        assert len(x7)==7 and len(x)==8 and len(o)==8 and len(oo)==8
        assert oo==sorted(o) and o==O7|{q} and q in BOARD-x-O7 and not x&o
        assert not any(edge<=x for edge in LINES)
        assert not any(edge<=x7|{q} for edge in LINES)
        mapped={p:transform(p,axis) for p in BOARD}
        support=frozenset(p for p in BOARD if masks[mapped[p]%5]>>(mapped[p]//5)&1)
        assert not support&(x|o)
        components=[];cross=[]
        for layer in range(5):
            local=[edge&support for edge in LINES if not edge&o and {mapped[p]%5 for p in edge}=={layer}]
            if local:components.append(local)
        for edge in LINES:
            if not edge&o and len({mapped[p]%5 for p in edge})>1:cross.append(edge)
        pairs=crossing_pairs(cross,BOARD-x-o-support);crossing_count+=len(pairs)
        components.extend([[frozenset(pair)] for pair in pairs])
        parts=[]
        for component in components:
            occupied=sorted({p for edge in component for p in edge})
            rank={p:i for i,p in enumerate(occupied)}
            family,layout=normalize(sum(1<<rank[p] for p in edge) for edge in component)
            visit(family);parts.append((family,[occupied[i] for i in layout]))
        footprints=[p for _,layout in parts for p in layout]
        assert len(footprints)==len(set(footprints)) and not set(footprints)&(x|o)
        for edge in LINES:
            assert edge&o or any(any({layout[j] for j in points(t)}<=edge for t in family) for family,layout in parts)
        leaves.append((index,q,parts));used.add(token)
    assert len(leaves)==10 and used==set(range(1,5))
    ordered=sorted(local_rows,key=lambda f:(max(f).bit_length() if f else 0,f))
    labels={f:i for i,f in enumerate(ordered)}
    generated={}
    def header(imports):
        return ["import "+m for m in imports]+["","namespace "+MODULE,"",
            "open TicTacToe.LocalFamilies","","set_option maxRecDepth 12000","set_option maxHeartbeats 0",""]
    def save(name,lines):
        raw=("\n".join([*lines,"","end "+MODULE,""])).encode()
        assert len(raw)<=MAX_FILE_BYTES
        assert b"sorry" not in raw and b"native_decide" not in raw and b"axiom " not in raw
        path=OUTPUT/(name+".lean");assert not path.exists()
        path.write_bytes(raw);generated[str(path.relative_to(ROOT))]=meta(path)
        assert len(generated)<=MAX_FILES and sum(p["bytes"] for p in generated.values())<=MAX_BYTES
    for offset in range(0,len(ordered),112):
        number=offset//112
        previous=MODULE+".Local"+str(number-1) if number else "FiveCube.BitboardDefense"
        text=header([previous])
        for family in ordered[offset:offset+112]:
            entry=local_rows[family]
            if isinstance(entry,dict):
                rendered=renderer.family_code(family);pairs=entry["pairs"]
                parts=", ".join(renderer.part(pair,[3]) for pair in pairs)
                proof=renderer.proof_tuple(["split_pair"]*len(pairs))
                text += [f"theorem defense{labels[family]} : Defense {max(family).bit_length()} {rendered} :=",
                    f"  from_parts {rendered} [{parts}] {proof} (by decide +kernel)",""]
            else:text.extend(line.replace("public theorem","theorem") for line in renderer.local_row(family,entry,labels))
        save("Local"+str(number),text)
    assert ordered
    last_local=MODULE+".Local"+str((len(ordered)-1)//112)
    positions=header(["FiveCube.OneEndpointDefense"])
    positions += [f"def o6 : Nat := {mask(O6):#x}",
        "def reply7 : Fin 125 := 32",
        "def o7 : Nat := TicTacToe.Bitboard.put o6 reply7",
        "def counter_win : Nat := TicTacToe.Bitboard.put o7 (34 : Fin 125)","",
        "theorem counter_wins : HasLine (BitboardDefense.marks counter_win) := by",
        "  apply (CounterDefense.common_iff counter_win).mp",
        "  apply (TicTacToe.Bitboard.hasLine_iff ..).mp","  decide +kernel",""]
    for index,_,_ in leaves:
        positions += [f"def x7_{index} : Nat := {mask(BASE_X|triple(index,H7_VARIABLES)):#x}"]
    positions += ["","def admitted : List (Nat × Nat) :=",
        "  ["+", ".join(f"({index}, x7_{index})" for index,_,_ in leaves)+"]","",
        "theorem scope_size : admitted.length = 10 := by decide +kernel",
        "theorem scope_unique : (admitted.map Prod.fst).Nodup := by decide +kernel",
        "theorem positions_unique : (admitted.map Prod.snd).Nodup := by decide +kernel"]
    save("Positions",positions)
    modules=[]
    for offset in range(0,len(leaves),16):
        name="Leaves"+str(offset//16);previous=modules[-1] if modules else last_local
        modules.append(MODULE+"."+name);text=header([previous,MODULE+".Positions"])
        for i,(index,q,bindings0) in enumerate(leaves[offset:offset+16],offset):
            parts=[renderer.part(layout,family) for family,layout in bindings0]
            proofs=[f"defense{labels[family]}" for family,_ in bindings0]
            a=f"(TicTacToe.Bitboard.put x7_{index} (34 : Fin 125))"
            b=f"(TicTacToe.Bitboard.put o7 ({q} : Fin 125))"
            text += [f"def parts{i} : List (Part 125) :=","  ["+",\n   ".join(parts)+"]","",
                f"theorem parts{i}_defended : PartsProofs parts{i} :=","  "+renderer.proof_tuple(proofs),"",
                f"theorem response{i} : SixCube.LocalBook (@Win 125 BitboardDefense.targets)",
                f"    (marked {a}) (marked {b}) :=",
                f"  compose BitboardDefense.targets {a} {b} parts{i} parts{i}_defended (by decide +kernel)",""]
        save(name,text)
    text=header([modules[-1]])
    for i,(index,q,_) in enumerate(leaves):
        a=f"(TicTacToe.Bitboard.put x7_{index} (34 : Fin 125))"
        b=f"(TicTacToe.Bitboard.put o7 ({q} : Fin 125))"
        safe=f"(TicTacToe.Bitboard.put x7_{index} ({q} : Fin 125))"
        text += [f"theorem complete_book_{index} : SixCube.LocalBook HasLine",
            f"    (BitboardDefense.marks {a}) (BitboardDefense.marks {b}) :=",
            f"  BitboardDefense.book {a} {b} response{i}","",
            f"theorem after_O7_{index} (fuel : Nat) :",
            f"    ¬XWins fuel true (BitboardDefense.marks x7_{index}) (BitboardDefense.marks o7) := by",
            f"  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf {q})",
            f"  · exact (CounterDefense.vacant_cell x7_{index} o7 (cellOf 34)).mp (by decide +kernel)",
            "  · simpa only [BitboardDefense.marks_put] using",
            f"      (CounterDefense.vacant_cell {a} o7 (cellOf {q})).mp (by decide +kernel)",
            "  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins",
            "  · simpa only [BitboardDefense.marks_put] using",
            f"      (CounterDefense.no_line_of_bitboard_check {safe} (by decide +kernel))",
            f"  · simpa only [BitboardDefense.marks_put] using complete_book_{index}","",
            f"theorem before_O7_{index} (fuel : Nat) :",
            f"    ¬XWins fuel false (BitboardDefense.marks x7_{index}) (BitboardDefense.marks o6) := by",
            f"  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)",
            f"  · exact after_O7_{index} 0",
            f"  · exact (CounterDefense.vacant_cell x7_{index} o6 (cellOf 32)).mp (by decide +kernel)",
            "  · intro n",
            f"    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_{index} n",""]
    for turn,label,before in (("false","before","o6"),("true","after","o7")):
        text += [f"theorem family_{label}_O7 (fuel : Nat) (entry : Nat × Nat)",
            "    (selected : entry ∈ admitted) :",
            f"    ¬XWins fuel {turn} (BitboardDefense.marks entry.2) (BitboardDefense.marks {before}) := by",
            "  simp only [admitted, List.mem_cons, List.not_mem_nil, or_false] at selected",
            "  rcases selected with "+" | ".join("rfl" for _ in leaves)]
        text += [f"  · exact {label}_O7_{index} fuel" for index,_,_ in leaves]
        text += [""]
    save("Strategy",text)
    audit=(HERE/"AuditPrimary009010H7.lean").read_bytes()
    assert len(audit)<=MAX_FILE_BYTES and not AUDIT.exists()
    AUDIT.parent.mkdir(parents=True,exist_ok=True);AUDIT.write_bytes(audit)
    generated[str(AUDIT.relative_to(ROOT))]=meta(AUDIT)
    assert len(generated)<=MAX_FILES and sum(p["bytes"] for p in generated.values())<=MAX_BYTES
    for name,pin in spec["files"].items():checked(ROOT/name,pin)
    report={"format":"PRIMARY009010-H7-LEAN-GENERATION-V1","module":MODULE,
        "base_X7":sorted(BASE_X),"before_O6":sorted(O6),"reply_O7":32,"forced_X8":34,
        "H7_positions":10,"pure_leaf_bindings":10,"one_endpoint_counter":True,
        "scope_H7_mask_sha256":H7_MASK_SHA,"scope_H8_mask_sha256":H8_MASK_SHA,
        "indices":[index for index,_,_ in leaves],
        "candidate_rows":4,"used_supports":len(used),"local_proofs":len(local_rows),
        "maximum_local_cells":max(max(f).bit_length() if f else 0 for f in local_rows),
        "component_uses":sum(len(x[2]) for x in leaves),"crossing_pairs":crossing_count,
        "files":generated,"total_bytes":sum(p["bytes"] for p in generated.values()),
        "input_authority":meta(HERE/"authority.json"),"pynauty_version":pynauty.__version__,
        "proof_checks":"decide +kernel","local_proofs_are_explicit_terms":True,
        "external_defender_truth_is_not_a_Lean_premise":True,"Lean_build_required":True,
        "concrete_Lean_instance":False,"empty_board_claimed":False,
        "seconds":time.monotonic()-started,"peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    (OUTPUT/"generation.json").write_bytes(encoded(report))
    print(encoded({k:v for k,v in report.items() if k!="files"}).decode(),end="",flush=True)
    return report

def main():
    parser=argparse.ArgumentParser();parser.add_argument("--authority-sha256",required=True)
    args=parser.parse_args()
    def alarm(signum,frame):raise TimeoutError("Lean certificate generation deadline")
    signal.signal(signal.SIGALRM,alarm);signal.alarm(600)
    old=resource.getrlimit(resource.RLIMIT_AS)
    cap=min([768<<20]+[n for n in old if n!=resource.RLIM_INFINITY])
    resource.setrlimit(resource.RLIMIT_AS,(cap,old[1]))
    generate(authority(args.authority_sha256))
if __name__=="__main__":main()
