"""One canonical H5=91/X6=109 book with six forced pure continuations."""
if not __debug__:raise RuntimeError("Assertions required")
from itertools import combinations
from pathlib import Path
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
X5=frozenset((0,1,60,91,120))
ROOT_X6=(109,)
ROOT_COUNT,FRAME_COUNT=1,7
COUNTERS=((0,27,1),(0,53,2),(0,93,3),(0,105,4),(0,106,5),(0,108,6))
COUNTER_FRAMES={(root,x7):f for root,x7,f in COUNTERS}
BASES=tuple(X5|{x6} for x6 in ROOT_X6)
BASES+=tuple(BASES[root]|{x7} for root,x7,_ in COUNTERS)
BEFORE_O5=frozenset((4,30,31,33,62))
BEFORES=(BEFORE_O5|{20},)+(BEFORE_O5|{20,32},)*6
A,B=34,32
FORCED_REPLIES={1:41,2:43,3:41,4:41,5:41,6:41}
NAMES=("h5_91_x6_109_direct","h5_91_x6_109_x7_27_forced","h5_91_x6_109_x7_53_forced","h5_91_x6_109_x7_93_forced","h5_91_x6_109_x7_105_forced","h5_91_x6_109_x7_106_forced","h5_91_x6_109_x7_108_forced")
BOOK_IDS=tuple("H5_91_X6_"+str(x6) for x6 in ROOT_X6)
FRAME_NAMES=tuple("exceptional_adaptive6_"+name+("_h7" if f<ROOT_COUNT else "_h8") for f,name in enumerate(NAMES))
VARIABLES=tuple(tuple(sorted(BOARD-x-o)) for x,o in zip(BASES,BEFORES))
SELECTED=tuple(tuple(i for i,p in enumerate(VARIABLES[f]) if (f,p) not in COUNTER_FRAMES) for f in range(ROOT_COUNT))
SELECTED+=tuple((VARIABLES[f].index(A),) for f in range(ROOT_COUNT,FRAME_COUNT))
ROW_COUNTS=(31,1,1,1,1,1,1)
SUPPORTS,BINDINGS=37,113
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
    assert type(f) is int and f in range(FRAME_COUNT)
    return {"name":FRAME_NAMES[f],"base_x":sorted(BASES[f]),"before_o":sorted(BEFORES[f]),
        "degree":1,"variables":list(VARIABLES[f]),"raw":len(VARIABLES[f])}
def decode(f,index):
    assert type(f) is int and f in range(FRAME_COUNT)
    assert type(index) is int and index in SELECTED[f]
    return BASES[f]|{VARIABLES[f][index]}
def root_index(x6):
    x=cells(x6)
    assert x in BASES[:ROOT_COUNT],"X6 outside canonical H5=91/X6=109"
    return BASES[:ROOT_COUNT].index(x)
def pending_frame(x,o):
    matches=[f for _,_,f in COUNTERS if x==BASES[f] and o==BEFORES[f]]
    assert len(matches)==1,"Pending board outside the exact six counter prefixes"
    return matches[0]
def scope():
    return {"book_ids":list(BOOK_IDS),"roots":[
        {"id":BOOK_IDS[f],"H5":91,"O5":30,"X6":x6,"x6":sorted(BASES[f]),
         "before_o5":sorted(BEFORE_O5),"reply_O6":20,"after_o6":sorted(BEFORES[f])}
        for f,x6 in enumerate(ROOT_X6)],
        "frames":[frame(f) for f in range(FRAME_COUNT)],"selected_indices":[list(v) for v in SELECTED],
        "rank_semantics":"actual_free_cells","max_start_remaining":MAX_REMAINING,
        "pure_children_only":False,"counters":[
        {"root":root,"book_id":BOOK_IDS[root],"frame":f,"initial_X7":x7,"reply_O7":32,
         "forced_X8":34,"forced_reply_O8":FORCED_REPLIES[f],"other_legal_X8":110,"other_reply_O8":34,
         "forced_handoff_remaining":109,"terminal_remaining":0,"winning_line":[30,31,32,33,34]}
        for root,x7,f in COUNTERS]}
def statistics():
    return {"H6_roots":1,"H7_interfaces":113,"counter_H8_interfaces":666,"direct_pure_callbacks":107,"counter_callbacks":6,"pure_bindings":113,"candidate_rows":37,"frame_rows":[31,1,1,1,1,1,1],"row_fixtures":37,"pure_fixture_steps":2066,"ordinary_root_fixtures":773,"counter_immediate_OWIN":660,"forced_pure_handoffs":6,"max_start_remaining":113,"rank_semantics":"actual_free_cells"}
def census():
    assert tuple(map(len,VARIABLES))==(113,111,111,111,111,111,111)
    assert tuple(map(len,SELECTED))==(107,1,1,1,1,1,1)
    assert all(SELECTED[f]==(VARIABLES[f].index(A),) for f in range(ROOT_COUNT,FRAME_COUNT))
    assert X5==frozenset((0,1,60,91,120)) and BEFORE_O5==frozenset((4,31,33,62,30))
    # Candidate searches used O5=20/O6=30. This source rechecks the literal
    # canonical O5=30/O6=20 prefix; only the equal post-O6 boards are reused.
    assert len(X5)==5 and len(BEFORE_O5)==5 and not X5&BEFORE_O5
    assert not won(X5) and not won(BEFORE_O5) and not won(BEFORE_O5-{30})
    assert 30 not in X5|(BEFORE_O5-{30})
    for root in range(ROOT_COUNT):
        x,o=BASES[root],BEFORES[root]
        assert len(x)==6 and len(o)==6 and not x&o
        assert x==X5|{ROOT_X6[root]} and not won(x) and not won(o)
        assert not holes(x,BEFORE_O5) and 20 not in x|BEFORE_O5
        assert o==(BEFORE_O5-{30})|{20,30}
        for xp in VARIABLES[root]:
            xx=x|{xp};assert not won(xx) and not holes(xx,o)
    for root,x7,f in COUNTERS:
        assert BASES[f]==BASES[root]|{x7} and BEFORES[f]==BEFORES[root]|{B}
        assert not won(BEFORES[f]) and holes(BEFORES[f],BASES[f])==frozenset((A,))
    assert frozenset((30,31,32,33,34)) in LINES
    forced=[]
    for f in range(FRAME_COUNT):
        for i in SELECTED[f]:
            xx=decode(f,i);assert not won(xx) and not xx&BEFORES[f]
            h=holes(xx,BEFORES[f]);assert len(h)<=1
            if h:forced.append([f,i,VARIABLES[f][i],sorted(h)])
    assert forced==[]
    counter=[]
    for root,x7,f in COUNTERS:
        for xp in VARIABLES[f]:
            xx=BASES[f]|{xp};assert not won(xx)
            if xp==A:
                assert FORCED_REPLIES[f] in BOARD-xx-BEFORES[f] and not won(BEFORES[f]|{FORCED_REPLIES[f]})
                counter.append([root,x7,xp,FORCED_REPLIES[f],"pure",109])
            else:
                assert A in BOARD-xx-BEFORES[f] and won(BEFORES[f]|{A})
                counter.append([root,x7,xp,A,"OWIN",0])
    assert len(counter)==666 and sum(v[4]=="OWIN" for v in counter)==660
    return {"scope":scope(),"statistics":statistics(),"forced_bindings":forced,
        "counter_interfaces":counter,"all_initial_X7_nonwinning":True,
        "all_counter_X8_nonwinning":True,"all_selected_leaf_X_nonwinning":True,
        "literal_H6_prefix_legal":True}
