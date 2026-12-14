"""Three literal exceptional H6 roots with pure defenses for every X7."""
if not __debug__:raise RuntimeError("Assertions required")
from itertools import combinations
from pathlib import Path
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
BASES=(frozenset((0,1,30,60,91,120)),frozenset((0,1,32,60,91,120)),
       frozenset((0,1,34,60,91,120)))
BEFORE_O5=(frozenset((4,31,33,62,90)),frozenset((4,30,31,33,62)),
           frozenset((4,30,31,33,62)))
BEFORES=tuple(o|{20} for o in BEFORE_O5)
NAMES=("h5_30_x6_91","h5_91_x6_32","h5_91_x6_34")
BOOK_IDS=("H5_30_X6_91","H5_91_X6_32","H5_91_X6_34")
PREFIX_MOVES=((30,90,91),(91,30,32),(91,30,34))
FRAME_NAMES=tuple("exceptional_adaptive3_"+name+"_h7" for name in NAMES)
VARIABLES=tuple(tuple(sorted(BOARD-x-o)) for x,o in zip(BASES,BEFORES))
SELECTED=tuple(tuple(range(len(v))) for v in VARIABLES)
ROW_COUNTS=(35,37,40)
SUPPORTS=112
BINDINGS=339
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
    assert type(f) is int and f in range(3)
    return {"name":FRAME_NAMES[f],"base_x":sorted(BASES[f]),"before_o":sorted(BEFORES[f]),
        "degree":1,"variables":list(VARIABLES[f]),"raw":len(VARIABLES[f])}
def decode(f,index):
    assert type(f) is int and f in range(3)
    assert type(index) is int and index in SELECTED[f]
    return BASES[f]|{VARIABLES[f][index]}
def root_index(x6):
    x=cells(x6);matches=[f for f in range(3) if BASES[f]==x]
    assert len(matches)==1,"X6 outside the three literal roots"
    return matches[0]
def scope():
    return {"book_ids":list(BOOK_IDS),"roots":[
        {"id":BOOK_IDS[f],"H5":PREFIX_MOVES[f][0],"O5":PREFIX_MOVES[f][1],"X6":PREFIX_MOVES[f][2],
         "x6":sorted(BASES[f]),"before_o5":sorted(BEFORE_O5[f]),"reply_O6":20,
         "after_o6":sorted(BEFORES[f])} for f in range(3)],
        "frames":[frame(f) for f in range(3)],"selected_indices":[list(v) for v in SELECTED],
        "rank_semantics":"actual_free_cells","max_start_remaining":MAX_REMAINING,
        "pure_children_only":True}
def statistics():
    return {"H6_roots":3,"H7_interfaces":339,"pure_bindings":339,
        "candidate_rows":112,"frame_rows":list(ROW_COUNTS),"row_fixtures":112,
        "pure_fixture_steps":6272,"max_start_remaining":113,
        "rank_semantics":"actual_free_cells"}
def census():
    assert tuple(map(len,VARIABLES))==(113,113,113)
    assert tuple(map(len,SELECTED))==(113,113,113)
    forced=[]
    for f in range(3):
        x,o=BASES[f],BEFORE_O5[f]
        assert len(x)==6 and len(o)==5 and not x&o
        assert not won(x) and not won(o) and not won(BEFORES[f])
        assert holes(x,o)==frozenset() and 20 not in x|o
        h5,o5,x6=PREFIX_MOVES[f]
        assert x==frozenset((0,1,60,120,h5,x6)) and o==frozenset((4,31,33,62,o5))
        for i in SELECTED[f]:
            xx=decode(f,i);assert not won(xx) and not xx&BEFORES[f]
            h=holes(xx,BEFORES[f]);assert len(h)<=1
            if h:forced.append([f,i,VARIABLES[f][i],sorted(h)])
    assert forced==[]
    return {"scope":scope(),"statistics":statistics(),"forced_bindings":forced,
        "all_initial_X7_nonwinning":True,"all_selected_leaf_X_nonwinning":True,
        "all_three_H6_prefixes_legal":True}
