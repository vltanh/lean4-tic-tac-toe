"""Generate concrete kernel-checkable LocalBooks for the hard early-O6=24 root.

Candidate rows and row choices are untrusted proof-search inputs.  Every emitted
local reply, disjoint component, crossing pair, board reply and domain cover is
checked by Lean proof terms using the existing LocalFamilies/LocalMoves bridge.
The final ordinary theorem uses CounterDefenseGeneral with two explicit books.
"""
if not __debug__:raise RuntimeError("Assertions required")
from functools import lru_cache
from itertools import combinations
from pathlib import Path
import argparse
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
MODULE="FiveCube.Hard131268Early24"
OUTPUT=CASE/"FiveCube/Hard131268Early24"
AUDIT=CASE/"scripts/AuditHard131268Early24.lean"
BOARD=frozenset(range(125))
X6=frozenset((0,1,20,60,100,120))
O5=frozenset((4,31,33,62,91))
O6=O5|{24}
SPECIAL=90
CX=X6|{SPECIAL}
CO=O6|{30}
BASES=(X6,CX|{32},CX|{34})
BEFORES=(O6,CO|{34},CO|{32})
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
    assert spec["format"]=="HARD131268-EARLY24-LEAN-AUTHORITY-V1"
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
    assert candidate["format"]=="HARD131268-EARLY24-CONTINUATION-SEEDS-V1"
    assert data["format"]=="HARD131268-EARLY24-COLD-BINDINGS-V1"
    rows=data["rows"];bindings=data["bindings"]
    assert rows==[[f,row] for f,frame in enumerate(candidate["frames"]) for row in frame["supports"]]
    assert len(rows)==105 and [len(f["supports"]) for f in candidate["frames"]]==[34,33,38]
    variables=[sorted(BOARD-x-o) for x,o in zip(BASES,BEFORES)]
    expected=[(f,i,p) for f,v in enumerate(variables) for i,p in enumerate(v) if f!=0 or p!=SPECIAL]
    assert len(expected)==330 and [(r["frame"],r["index"],r["cell"]) for r in bindings]==expected
    renderer_path=ROOT/spec["renderer"]["path"]
    renderer_spec=importlib.util.spec_from_file_location("hard24_lean_renderer",renderer_path)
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
        f,xp,token,q=binding["frame"],binding["cell"],binding["token"],binding["reply"]
        assert type(token) is int and 1<=token<=len(rows)
        rf,row=rows[token-1];assert rf==f
        oo,axis,masks=row
        assert type(axis) is int and axis in range(3) and len(masks)==5
        assert all(type(m) is int and 0<=m<1<<25 for m in masks)
        x=BASES[f]|{xp};o=frozenset(oo)
        assert o==BEFORES[f]|{q} and q in BOARD-x-BEFORES[f] and not x&o
        assert not any(edge<=x for edge in LINES)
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
        leaves.append((f,xp,q,parts));used.add(token)
    assert len(leaves)==330 and len(used)==96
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
    positions=header(["FiveCube.CounterDefenseGeneral"])
    positions += [f"def x6 : Nat := {mask(X6):#x}",f"def o5 : Nat := {mask(O5):#x}",
        "def reply6 : Fin 125 := 24","def o6 : Nat := TicTacToe.Bitboard.put o5 reply6",
        "def counter_x : Nat := TicTacToe.Bitboard.put x6 (90 : Fin 125)",
        "def counter_o : Nat := TicTacToe.Bitboard.put o6 (30 : Fin 125)",
        "def counter_win : Nat := TicTacToe.Bitboard.put (TicTacToe.Bitboard.put counter_o (32 : Fin 125)) (34 : Fin 125)","",
        "def base_x0 : Nat := x6","def base_o0 : Nat := o6",
        "def base_x1 : Nat := TicTacToe.Bitboard.put counter_x (32 : Fin 125)",
        "def base_o1 : Nat := TicTacToe.Bitboard.put counter_o (34 : Fin 125)",
        "def base_x2 : Nat := TicTacToe.Bitboard.put counter_x (34 : Fin 125)",
        "def base_o2 : Nat := TicTacToe.Bitboard.put counter_o (32 : Fin 125)","",
        "theorem counter_wins : HasLine (BitboardDefense.marks counter_win) := by",
        "  apply (CounterDefense.common_iff counter_win).mp",
        "  apply (TicTacToe.Bitboard.hasLine_iff ..).mp","  decide +kernel",""]
    for f in (1,2):
        moves=[(xp,q) for ff,xp,q,_ in leaves if ff==f]
        positions += [f"def moves{f} : List (Fin 125 × Fin 125) :=",f"  {moves}","",
            f"theorem moves_checked{f} : checksMoves BitboardDefense.targets base_x{f} base_o{f} moves{f} = true := by",
            "  decide +kernel",""]
    cases=" ∨ ".join("p = "+str(p) for p in variables[0])
    positions += ["set_option synthInstance.maxSize 2048 in",
        "theorem initial_free_cases : ∀ p : Fin 125,",
        "    TicTacToe.Bitboard.vacant x6 o6 p = true →","    "+cases+" := by","  decide +kernel"]
    save("Positions",positions)
    modules=[]
    for offset in range(0,len(leaves),16):
        name="Leaves"+str(offset//16);previous=modules[-1] if modules else last_local
        modules.append(MODULE+"."+name);text=header([previous,MODULE+".Positions"])
        for i,(f,xp,q,bindings0) in enumerate(leaves[offset:offset+16],offset):
            parts=[renderer.part(layout,family) for family,layout in bindings0]
            proofs=[f"defense{labels[family]}" for family,_ in bindings0]
            a=f"(TicTacToe.Bitboard.put base_x{f} ({xp} : Fin 125))"
            b=f"(TicTacToe.Bitboard.put base_o{f} ({q} : Fin 125))"
            text += [f"def parts{i} : List (Part 125) :=","  ["+",\n   ".join(parts)+"]","",
                f"theorem parts{i}_defended : PartsProofs parts{i} :=","  "+renderer.proof_tuple(proofs),"",
                f"theorem response{i} : SixCube.LocalBook (@Win 125 BitboardDefense.targets)",
                f"    (marked {a}) (marked {b}) :=",
                f"  compose BitboardDefense.targets {a} {b} parts{i} parts{i}_defended (by decide +kernel)",""]
        save(name,text)
    text=header([modules[-1]])
    for f in (1,2):
        proofs=["response"+str(i) for i,(ff,_,_,_) in enumerate(leaves) if ff==f]
        text += [f"theorem all_responses{f} : MoveProofs BitboardDefense.targets base_x{f} base_o{f} moves{f} :=",
            "  "+renderer.proof_tuple(proofs),"",
            f"theorem numeric_book{f} : SixCube.LocalBook (@Win 125 BitboardDefense.targets)",
            f"    (marked base_x{f}) (marked base_o{f}) :=",
            f"  with_moves BitboardDefense.targets base_x{f} base_o{f} moves{f} moves_checked{f} all_responses{f}","",
            f"theorem complete_book{f} : SixCube.LocalBook HasLine",
            f"    (BitboardDefense.marks base_x{f}) (BitboardDefense.marks base_o{f}) :=",
            f"  BitboardDefense.book base_x{f} base_o{f} numeric_book{f}",""]
    text += ["theorem counter_nonloss (fuel : Nat) :",
        "    ¬XWins fuel true (BitboardDefense.marks counter_x) (BitboardDefense.marks counter_o) := by",
        "  apply CounterDefense.two_endpoint_nonloss_of_books fuel _ _ (cellOf 32) (cellOf 34)",
        "  · decide +kernel",
        "  · exact (CounterDefense.vacant_cell counter_x counter_o (cellOf 32)).mp (by decide +kernel)",
        "  · exact (CounterDefense.vacant_cell counter_x counter_o (cellOf 34)).mp (by decide +kernel)",
        "  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins",
        "  · simpa only [base_x1, base_o1, BitboardDefense.marks_put] using complete_book1",
        "  · simpa only [base_x2, base_o2, BitboardDefense.marks_put] using complete_book2","",
        "theorem special_reply_nonloss (fuel : Nat) :",
        "    ¬XWins fuel false (BitboardDefense.marks counter_x) (BitboardDefense.marks o6) := by",
        "  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 30)",
        "  · exact counter_nonloss 0",
        "  · exact (CounterDefense.vacant_cell counter_x o6 (cellOf 30)).mp (by decide +kernel)",
        "  · intro n",
        "    simpa only [counter_o, BitboardDefense.marks_put] using counter_nonloss n",""]
    for i,(f,xp,q,_) in enumerate(leaves):
        if f!=0:continue
        a=f"(TicTacToe.Bitboard.put base_x0 ({xp} : Fin 125))"
        b=f"(TicTacToe.Bitboard.put base_o0 ({q} : Fin 125))"
        text += [f"theorem direct_reply_{xp} (fuel : Nat) :",
            f"    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 ({xp} : Fin 125)))",
            "      (BitboardDefense.marks o6) := by",
            f"  apply LocalDefense.reply_nonloss fuel _ _ (cellOf {q})",
            f"  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 ({xp} : Fin 125)) o6 (cellOf {q})).mp (by decide +kernel)",
            f"  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using",
            f"      (BitboardDefense.book {a} {b} response{i})",""]
    text += ["theorem all_initial_replies (p : Fin 125)",
        "    (legal : TicTacToe.Bitboard.vacant x6 o6 p = true) (fuel : Nat) :",
        "    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 p))",
        "      (BitboardDefense.marks o6) := by",
        "  rcases initial_free_cases p legal with "+" | ".join("rfl" for _ in variables[0])]
    for p in variables[0]:
        text += ["  · "+("exact special_reply_nonloss fuel" if p==SPECIAL else f"exact direct_reply_{p} fuel")]
    text += ["","theorem initial_safe : ¬HasLine (BitboardDefense.marks x6) := by",
        "  intro win",
        "  have later : HasLine (put (BitboardDefense.marks x6) (cellOf 2)) :=",
        "    CounterDefense.line_mono (fun _ marked => Or.inr marked) win",
        "  exact direct_reply_2 0 (by simpa only [XWins, BitboardDefense.marks_put] using later)","",
        "theorem nonloss_after_O6 (fuel : Nat) :",
        "    ¬XWins fuel true (BitboardDefense.marks x6) (BitboardDefense.marks o6) := by",
        "  apply CounterDefense.replies_nonloss fuel _ _ initial_safe",
        "  intro p hp n",
        "  have legal := (CounterDefense.vacant_cell x6 o6 p).mpr hp",
        "  simpa only [BitboardDefense.marks_put, cell_id] using all_initial_replies (idOf p) legal n","",
        "theorem nonloss_before_O6 (fuel : Nat) :",
        "    ¬XWins fuel false (BitboardDefense.marks x6) (BitboardDefense.marks o5) := by",
        "  apply CounterDefense.reply_nonloss fuel _ _ (cellOf reply6)",
        "  · exact nonloss_after_O6 0",
        "  · exact (CounterDefense.vacant_cell x6 o5 (cellOf reply6)).mp (by decide +kernel)",
        "  · intro n",
        "    simpa only [o6, BitboardDefense.marks_put] using nonloss_after_O6 n"]
    save("Strategy",text)
    audit=(HERE/"AuditHard131268Early24.lean").read_bytes()
    assert len(audit)<=MAX_FILE_BYTES and not AUDIT.exists()
    AUDIT.parent.mkdir(parents=True,exist_ok=True);AUDIT.write_bytes(audit)
    generated[str(AUDIT.relative_to(ROOT))]=meta(AUDIT)
    assert len(generated)<=MAX_FILES and sum(p["bytes"] for p in generated.values())<=MAX_BYTES
    for name,pin in spec["files"].items():checked(ROOT/name,pin)
    report={"format":"HARD131268-EARLY24-LEAN-GENERATION-V1","module":MODULE,
        "initial_X6":sorted(X6),"before_O5":sorted(O5),"reply_O6":24,
        "pure_leaf_bindings":330,"direct_H7_bindings":112,"virtual_books":2,"virtual_book_children":[109,109],
        "candidate_rows":105,"used_supports":len(used),"local_proofs":len(local_rows),
        "maximum_local_cells":max(max(f).bit_length() if f else 0 for f in local_rows),
        "component_uses":sum(len(x[3]) for x in leaves),"crossing_pairs":crossing_count,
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
