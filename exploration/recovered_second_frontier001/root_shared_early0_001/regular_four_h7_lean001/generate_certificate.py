"""Generate explicit kernel-checkable adaptive books for four literal regular H7 starts.

Frozen selectors are untrusted proof-search inputs. LocalFamilies checks every
local response and all436 actual pure embeddings. Checked109-entry move books
compose the adaptive X9 layer; the accepted one-endpoint counter lemma then
handles forced X8=34 and every off-hole OWIN with an explicit X-safety check.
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
MODULE="FiveCube.RegularFourH7"
OUTPUT=CASE/"FiveCube/RegularFourH7"
AUDIT=CASE/"scripts/AuditRegularFourH7.lean"
BOARD=frozenset(range(125))
BASE_X=frozenset((0,1,60,120))
O6=frozenset((4,30,31,33,62,91))
REPLY_O7=32
FORCED_X8=34
O7=O6|{REPLY_O7}
H7_VARIABLES=tuple(sorted(BOARD-BASE_X-O6))
H8_VARIABLES=tuple(sorted(BOARD-BASE_X-{FORCED_X8}-O7))
H7_MASK_SHA="0775938b51bf0529da0f311e78e1f4d8d24a077aaffb7f87d78adab5495798b9"
H8_MASK_SHA="5a353c168b2d194ef3e390ebf4f9d12bc6ea08e0e82821c3f9ba4513092a09a3"
MAX_NODES=10000
MAX_FILES=129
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
    assert spec["format"]=="REGULAR-FOUR-H7-LEAN-AUTHORITY-V1"
    assert spec["prefix"]==str(HERE.relative_to(ROOT))
    assert spec["module"]==MODULE and spec["pynauty_version"]=="2.8.8.1"
    assert spec["expected"]["max_local_cells"]==17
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
    assert descriptor["universe"]==size and descriptor["set_bits"]==4
    assert descriptor["bytes"]==(size+7)//8 and descriptor["sha256"]==expected_sha
    binary=base64.b64decode(descriptor["base64"],validate=True)
    assert base64.b64encode(binary).decode()==descriptor["base64"]
    expected=bytearray((size+7)//8)
    for index in indices:
        assert type(index) is int and 0<=index<size
        expected[index//8]|=1<<(index%8)
    assert len(set(indices))==4 and binary==bytes(expected)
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
    bindings=read(checked(ROOT/spec["bindings"]["path"],spec["bindings"]))
    domain=read(checked(ROOT/spec["domain"]["path"],spec["domain"]))
    assert candidate["format"]=="REGULAR-H7-CANDIDATE-SEED-V1"
    assert domain["format"]=="REGULAR-FOUR-H7-LEAN-DOMAIN-V1"
    assert domain["counter_O7"]==REPLY_O7 and domain["forced_X8"]==FORCED_X8
    assert domain["selected_positions"]==candidate["root_count"]==4
    roots=candidate["roots"];rows=candidate["support_rows"]
    assert len(roots)==4 and len(rows)==candidate["support_row_count"]==178
    assert [r["H7"] for r in roots]==candidate["H7"]==[52621,142524,240757,244563]
    assert [r["H8"] for r in roots]==candidate["H8"]==[48132,133696,228213,231840]
    assert [r["O8"] for r in roots]==candidate["O8"]==[2,2,2,2]
    assert domain["H7_indices"]==candidate["H7"] and domain["H8_indices"]==candidate["H8"]
    assert domain["O8"]==candidate["O8"] and domain["selected_pure_leaf_bindings"]==436
    assert domain["frame"]["base_x"]==sorted(BASE_X) and domain["frame"]["before_o"]==sorted(O6)
    assert domain["frame"]["variables"]==list(H7_VARIABLES) and domain["frame"]["degree"]==3
    assert domain["child_frame"]["base_x"]==sorted(BASE_X|{FORCED_X8})
    assert domain["child_frame"]["before_o"]==sorted(O7)
    assert domain["child_frame"]["variables"]==list(H8_VARIABLES) and domain["child_frame"]["degree"]==3
    check_selected_mask(domain["H7_mask"],candidate["H7"],246905,H7_MASK_SHA)
    check_selected_mask(domain["H8_mask"],candidate["H8"],234136,H8_MASK_SHA)
    assert any(edge<=O7|{FORCED_X8} for edge in LINES)
    expected_bindings=[];counter_timing_checks=0
    for ordinal,root in enumerate(roots):
        assert root["root"]==ordinal and root["O7"]==32 and root["forced_X8"]==34
        assert root["variables"]==[[20,24,77],[17,100,104],[20,27,124],[7,100,124]][ordinal]
        extra=triple(root["H7"],H7_VARIABLES);x7=BASE_X|extra
        assert extra==frozenset(root["variables"])
        x8=x7|{34};o8=O7|{root["O8"]}
        assert root["H8"]==rank3(extra,H8_VARIABLES)
        assert root["X7"]==sorted(x7) and root["before_O7"]==sorted(O6)
        assert root["frame"]=={"x":sorted(x8),"o":sorted(o8)}
        assert len(x7)==7 and len(x8)==len(o8)==8 and not x8&o8
        assert not any(edge<=x7 or edge<=O6 or edge<=O7 or edge<=x8 or edge<=o8 for edge in LINES)
        assert not any(edge<=x7|{root["O8"]} for edge in LINES)
        first=sorted(BOARD-x7-O7);assert len(first)==111
        for p in first:
            q=root["O8"] if p==34 else 34
            assert q in BOARD-(x7|{p})-O7
            assert not any(edge<=x7|{p} for edge in LINES)
            assert any(edge<=O7|{q} for edge in LINES)==(p!=34)
            counter_timing_checks+=1
        selectors=root["selectors"]
        assert [r[0] for r in selectors]==sorted(BOARD-x8-o8) and len(selectors)==109
        assert root["selected_support_tokens"]==sorted({r[1] for r in selectors})
        for p,token,q in selectors:
            assert type(p) is int and type(token) is int and type(q) is int
            expected_bindings.append({"index":root["H7"],"H8_index":root["H8"],
                "X9":p,"O8":root["O8"],"token":token,"reply":q})
    assert bindings==expected_bindings and len(bindings)==436 and counter_timing_checks==444
    renderer_path=ROOT/spec["renderer"]["path"]
    renderer_spec=importlib.util.spec_from_file_location("regular_four_lean_renderer",renderer_path)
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
        p,q8=binding["X9"],binding["O8"]
        assert type(token) is int and 1<=token<=len(rows) and type(q) is int
        oo,axis,masks=rows[token-1]
        assert type(axis) is int and axis in range(3) and len(masks)==5
        assert all(type(m) is int and 0<=m<1<<25 for m in masks)
        extra=triple(index,H7_VARIABLES)
        assert not extra&{REPLY_O7,FORCED_X8}
        assert binding["H8_index"]==rank3(extra,H8_VARIABLES)
        x7=BASE_X|extra;x8=x7|{FORCED_X8};o8=O7|{q8}
        assert p in BOARD-x8-o8 and q in BOARD-(x8|{p})-o8
        x=x8|{p};o=frozenset(oo)
        assert len(x7)==7 and len(x8)==8 and len(x)==len(o)==len(oo)==9
        assert oo==sorted(o) and o==o8|{q} and not x&o
        assert not any(edge<=x or edge<=o for edge in LINES)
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
        leaves.append((index,p,q8,q,parts));used.add(token)
    assert len(leaves)==436 and used==set(range(1,179))
    assert sum(len(row[4]) for row in leaves)==11772 and crossing_count==9592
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
    for root in roots:
        index=root["H7"]
        positions += [f"def x7_{index} : Nat := {mask(BASE_X|triple(index,H7_VARIABLES)):#x}"]
    positions += ["","def admitted : List (Nat × Nat) :=",
        "  ["+", ".join(f"({root['H7']}, x7_{root['H7']})" for root in roots)+"]","",
        "theorem scope_size : admitted.length = 4 := by decide +kernel",
        "theorem scope_unique : (admitted.map Prod.fst).Nodup := by decide +kernel",
        "theorem positions_unique : (admitted.map Prod.snd).Nodup := by decide +kernel"]
    save("Positions",positions)
    modules=[]
    for offset in range(0,len(leaves),32):
        name="Leaves"+str(offset//32);previous=modules[-1] if modules else last_local
        modules.append(MODULE+"."+name);text=header([previous,MODULE+".Positions"])
        for i,(index,p,q8,q,bindings0) in enumerate(leaves[offset:offset+32],offset):
            parts=[renderer.part(layout,family) for family,layout in bindings0]
            proofs=[f"defense{labels[family]}" for family,_ in bindings0]
            a=f"(TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_{index} (34 : Fin 125)) ({p} : Fin 125))"
            b=f"(TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 ({q8} : Fin 125)) ({q} : Fin 125))"
            text += [f"def parts{i} : List (Part 125) :=","  ["+",\n   ".join(parts)+"]","",
                f"theorem parts{i}_defended : PartsProofs parts{i} :=","  "+renderer.proof_tuple(proofs),"",
                f"theorem response{i} : SixCube.LocalBook (@Win 125 BitboardDefense.targets)",
                f"    (marked {a}) (marked {b}) :=",
                f"  compose BitboardDefense.targets {a} {b} parts{i} parts{i}_defended (by decide +kernel)",""]
        save(name,text)
    books=header([modules[-1]])
    for root in roots:
        index,q8=root["H7"],root["O8"]
        selected=[(i,row) for i,row in enumerate(leaves) if row[0]==index]
        assert len(selected)==109
        moves="["+", ".join(f"({row[1]}, {row[3]})" for _,row in selected)+"]"
        a=f"(TicTacToe.Bitboard.put x7_{index} (34 : Fin 125))"
        b=f"(TicTacToe.Bitboard.put o7 ({q8} : Fin 125))"
        books += [f"def moves_{index} : List (Fin 125 × Fin 125) :=","  "+moves,"",
            f"theorem moves_{index}_proofs : MoveProofs BitboardDefense.targets",
            f"    {a} {b} moves_{index} :=",
            "  "+renderer.proof_tuple([f"response{i}" for i,_ in selected]),"",
            f"theorem complete_book_{index} : SixCube.LocalBook HasLine",
            f"    (BitboardDefense.marks {a}) (BitboardDefense.marks {b}) :=",
            f"  BitboardDefense.moves_book {a} {b} moves_{index}",
            f"    (by decide +kernel) moves_{index}_proofs",""]
    save("Books",books)
    text=header([MODULE+".Books"])
    for root in roots:
        index,q=root["H7"],root["O8"]
        a=f"(TicTacToe.Bitboard.put x7_{index} (34 : Fin 125))"
        b=f"(TicTacToe.Bitboard.put o7 ({q} : Fin 125))"
        safe=f"(TicTacToe.Bitboard.put x7_{index} ({q} : Fin 125))"
        text += [f"theorem after_O7_{index} (fuel : Nat) :",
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
            "  rcases selected with "+" | ".join("rfl" for _ in roots)]
        text += [f"  · exact {label}_O7_{root['H7']} fuel" for root in roots]
        text += [""]
    save("Strategy",text)
    audit=(HERE/"AuditRegularFourH7.lean").read_bytes()
    assert len(audit)<=MAX_FILE_BYTES and not AUDIT.exists()
    AUDIT.parent.mkdir(parents=True,exist_ok=True);AUDIT.write_bytes(audit)
    generated[str(AUDIT.relative_to(ROOT))]=meta(AUDIT)
    assert len(generated)<=MAX_FILES and sum(p["bytes"] for p in generated.values())<=MAX_BYTES
    for name,pin in spec["files"].items():checked(ROOT/name,pin)
    report={"format":"REGULAR-FOUR-H7-LEAN-GENERATION-V1","module":MODULE,
        "base_X7":sorted(BASE_X),"before_O6":sorted(O6),"reply_O7":32,"forced_X8":34,
        "H7_positions":4,"pure_leaf_bindings":436,"one_endpoint_counter":True,
        "adaptive_move_books":4,"adaptive_replies_per_book":109,"counter_timing_checks":counter_timing_checks,
        "frozen_436_selectors_preserved":True,
        "scope_H7_mask_sha256":H7_MASK_SHA,"scope_H8_mask_sha256":H8_MASK_SHA,
        "indices":[root["H7"] for root in roots],
        "candidate_rows":178,"used_supports":len(used),"local_proofs":len(local_rows),
        "maximum_local_cells":max(max(f).bit_length() if f else 0 for f in local_rows),
        "component_uses":sum(len(x[4]) for x in leaves),"crossing_pairs":crossing_count,
        "files":generated,"total_bytes":sum(p["bytes"] for p in generated.values()),
        "input_authority":meta(HERE/"authority.json"),"pynauty_version":pynauty.__version__,
        "proof_checks":"decide +kernel","local_proofs_are_explicit_terms":True,
        "external_defender_truth_is_not_a_Lean_premise":True,"Lean_build_required":True,
        "concrete_Lean_instance":False,"empty_board_claimed":False,
        "seconds":time.monotonic()-started,"peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    assert report["maximum_local_cells"]==17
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
