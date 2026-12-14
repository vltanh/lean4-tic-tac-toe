"""One literal fourth exceptional H6 root with direct and forced pure leaves."""
if not __debug__:raise RuntimeError("Assertions required")
from itertools import combinations
from pathlib import Path
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
BASES=(frozenset((0,1,60,90,91,120)),frozenset((0,1,60,90,91,93,120)))
BEFORE_O5=frozenset((4,30,31,33,62))
BEFORES=(BEFORE_O5|{20},BEFORE_O5|{20,32})
X6,O6=BASES[0],BEFORES[0]
SPECIAL,A,B,FORCED_REPLY=93,34,32,41
NAMES=("h5_90_x6_91_direct","h5_90_x6_91_forced")
BOOK_IDS=("H5_90_X6_91",)
FRAME_NAMES=("exceptional_adaptive4_h5_90_x6_91_direct_h7",
             "exceptional_adaptive4_h5_90_x6_91_forced_h8")
VARIABLES=tuple(tuple(sorted(BOARD-x-o)) for x,o in zip(BASES,BEFORES))
SELECTED=(tuple(i for i,p in enumerate(VARIABLES[0]) if p!=SPECIAL),(VARIABLES[1].index(A),))
ROW_COUNTS=(40,1)
SUPPORTS=41
BINDINGS=113
MAX_REMAINING=113
THEOREM="ordinary-5x5x5/FiveCube/CounterDefenseGeneral.lean"
def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    result=frozenset(raw);assert len(result)==len(raw);return result
def bits(raw):return sum(1<<p for p in raw)
def lines():
    result=set()
    for a,b in combinations(range(125),2):
        x=(a//25,a//5%5,a%5);y=(b//25,b//5%5,b%5)
        delta=tuple(y[j]-x[j] for j in range(3))
        if any(v%4 for v in delta):continue
        step=tuple(v//4 for v in delta)
        if all(-1<=v<=1 for v in step):
            result.add(frozenset(25*(x[0]+k*step[0])+5*(x[1]+k*step[1])+x[2]+k*step[2] for k in range(5)))
    assert len(result)==109
    return tuple(sorted(result,key=lambda edge:tuple(sorted(edge))))
LINES=lines()
MASKS=tuple(map(bits,LINES))
def won(raw):
    x=bits(cells(raw));return any(x&edge==edge for edge in MASKS)
def holes(x,o):
    x,o=cells(x),cells(o);assert not x&o
    return frozenset(next(iter(edge-x)) for edge in LINES if not edge&o and len(edge&x)==4)
def frame(f):
    assert type(f) is int and f in range(2)
    return {"name":FRAME_NAMES[f],"base_x":sorted(BASES[f]),"before_o":sorted(BEFORES[f]),
        "degree":1,"variables":list(VARIABLES[f]),"raw":len(VARIABLES[f])}
def decode(f,index):
    assert type(f) is int and f in range(2)
    assert type(index) is int and index in SELECTED[f]
    return BASES[f]|{VARIABLES[f][index]}
def root_index(x6):
    assert cells(x6)==X6,"X6 outside the literal fourth root"
    return 0
def scope():
    return {"book_ids":list(BOOK_IDS),"roots":[
        {"id":BOOK_IDS[0],"H5":90,"O5":30,"X6":91,"x6":sorted(X6),
         "before_o5":sorted(BEFORE_O5),"reply_O6":20,"after_o6":sorted(O6)}],
        "frames":[frame(f) for f in range(2)],"selected_indices":[list(v) for v in SELECTED],
        "rank_semantics":"actual_free_cells","max_start_remaining":MAX_REMAINING,
        "pure_children_only":False,"counter":{"initial_X7":93,"reply_O7":32,"forced_X8":34,
        "forced_reply_O8":41,"other_legal_X8":110,"other_reply_O8":34,
        "forced_handoff_remaining":109,"terminal_remaining":0,"winning_line":[30,31,32,33,34]}}
def statistics():
    return {"H6_roots":1,"H7_interfaces":113,"counter_H8_interfaces":111,
        "direct_pure_callbacks":112,"counter_callbacks":1,"pure_bindings":113,
        "candidate_rows":41,"frame_rows":[40,1],"row_fixtures":41,"pure_fixture_steps":2295,
        "ordinary_root_fixtures":223,"counter_immediate_OWIN":110,"forced_pure_handoffs":1,
        "max_start_remaining":113,"rank_semantics":"actual_free_cells"}
def census():
    assert tuple(map(len,VARIABLES))==(113,111) and tuple(map(len,SELECTED))==(112,1)
    assert VARIABLES[0][82]==SPECIAL and VARIABLES[1][26]==A and SELECTED[1]==(26,)
    assert X6==frozenset((0,1,60,120,90,91)) and BEFORE_O5==frozenset((4,31,33,62,30))
    assert len(X6)==6 and len(BEFORE_O5)==5 and not X6&BEFORE_O5
    assert not won(X6) and not won(BEFORE_O5) and not won(O6)
    assert holes(X6,BEFORE_O5)==frozenset() and 20 not in X6|BEFORE_O5
    assert BASES[1]==X6|{SPECIAL} and BEFORES[1]==O6|{B}
    assert not won(BEFORES[1]) and frozenset((30,31,32,33,34)) in LINES
    assert holes(BEFORES[1],BASES[1])==frozenset((A,))
    for xp in VARIABLES[0]:
        xx=X6|{xp};assert not won(xx) and not holes(xx,O6)
    forced=[]
    for f in range(2):
        for i in SELECTED[f]:
            xx=decode(f,i);assert not won(xx) and not xx&BEFORES[f]
            h=holes(xx,BEFORES[f]);assert len(h)<=1
            if h:forced.append([f,i,VARIABLES[f][i],sorted(h)])
    assert forced==[]
    counter=[]
    for xp in VARIABLES[1]:
        xx=BASES[1]|{xp};assert not won(xx)
        if xp==A:
            assert FORCED_REPLY in BOARD-xx-BEFORES[1] and not won(BEFORES[1]|{FORCED_REPLY})
            counter.append([xp,FORCED_REPLY,"pure",109])
        else:
            assert A in BOARD-xx-BEFORES[1] and won(BEFORES[1]|{A})
            counter.append([xp,A,"OWIN",0])
    assert len(counter)==111 and sum(v[2]=="OWIN" for v in counter)==110
    return {"scope":scope(),"statistics":statistics(),"forced_bindings":forced,
        "counter_interfaces":counter,"all_initial_X7_nonwinning":True,
        "all_counter_X8_nonwinning":True,"all_selected_leaf_X_nonwinning":True,
        "literal_H6_prefix_legal":True}
