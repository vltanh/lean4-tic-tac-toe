"""Literal early-O6=104 root and two pure virtual endpoint books."""
if not __debug__:raise RuntimeError("Assertions required")
from itertools import combinations
from pathlib import Path
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
X6=frozenset((0,1,20,60,116,120))
O5=frozenset((4,31,33,62,91))
O6=O5|{104}
SPECIAL=90
O7=O6|{30}
COUNTER_X=X6|{SPECIAL}
A,B=32,34
BASES=(X6,COUNTER_X|{A},COUNTER_X|{B})
BEFORES=(O6,O7|{B},O7|{A})
NAMES=("h7","virtual_x32","virtual_x34")
FRAME_NAMES=("earlier_parent116_early104_h7","earlier_parent116_virtual_x32_h9","earlier_parent116_virtual_x34_h9")
VARIABLES=tuple(tuple(sorted(BOARD-x-o)) for x,o in zip(BASES,BEFORES))
SELECTED=tuple(tuple(i for i,p in enumerate(v) if not(f==0 and p==SPECIAL))
               for f,v in enumerate(VARIABLES))
ROW_COUNTS=(32,35,35)
SUPPORTS=102
BINDINGS=330
MAX_REMAINING=113
THEOREM="ordinary-5x5x5/FiveCube/CounterDefenseGeneral.lean"
def xy_cell(p):
    assert type(p) is int and p in BOARD
    return 25*(p//5%5)+5*(p//25)+p%5
def xy_cells(raw):return frozenset(map(xy_cell,cells(raw)))
XY_X6=frozenset((0,1,60,96,100,120))
XY_O6=O5|{24}
def xy_row(row):
    oo,axis,masks=row;other=tuple(a for a in range(3) if a!=axis)
    new_axis=(1,0,2)[axis];new_other=tuple(a for a in range(3) if a!=new_axis)
    new_masks=[0]*5
    for point in range(125):
        c=(point//25,point//5%5,point%5)
        if masks[c[axis]]&(1<<(5*c[other[0]]+c[other[1]])):
            q=xy_cell(point);z=(q//25,q//5%5,q%5)
            new_masks[z[new_axis]]|=1<<(5*z[new_other[0]]+z[new_other[1]])
    return [sorted(map(xy_cell,oo)),new_axis,new_masks]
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
def scope():
    return {"H6_index":211436,"x6":sorted(X6),"before_o5":sorted(O5),"reply_O6":104,
        "frames":[frame(f) for f in range(3)],"selected_indices":[list(v) for v in SELECTED],
        "special_X7":SPECIAL,"special_O7":30,"counter_endpoints":[A,B],
        "rank_semantics":"actual_free_cells","max_start_remaining":MAX_REMAINING,
        "supported_H6_roots":2,"XY_companion":{"H6_index":133737,"x6":sorted(XY_X6),
            "before_o5":sorted(O5),"reply_O6":24,"mapping":"coordinate_xy_swap"}}
def statistics():
    return {"H6_roots":2,"canonical_H6_roots":1,"mirrored_H6_roots":1,
        "H7_interfaces":226,"canonical_H7_interfaces":113,"mirrored_H7_interfaces":113,"direct_H7_bindings":112,
        "virtual_left_bindings":109,"virtual_right_bindings":109,"pure_bindings":330,"mirrored_pure_bindings":330,
        "candidate_rows":102,"frame_rows":list(ROW_COUNTS),"row_fixtures":102,
        "initial_counter_interfaces":111,"initial_endpoint_adoptions":2,
        "initial_equal_previews":65,"initial_unequal_previews":44,
        "initial_unequal_safeNext_checks":4840,"max_start_remaining":113,
        "rank_semantics":"actual_free_cells"}
def census():
    assert xy_cells(X6)==XY_X6 and xy_cells(O5)==O5 and xy_cells(O6)==XY_O6
    assert {xy_cells(line) for line in LINES}==set(LINES)
    assert all(xy_cell(xy_cell(p))==p for p in BOARD)
    assert len(X6)==6 and len(O5)==5 and not X6&O5
    assert not won(X6) and not won(O5) and not won(O6) and holes(X6,O5)==frozenset()
    assert tuple(map(len,VARIABLES))==(113,109,109)
    assert tuple(map(len,SELECTED))==(112,109,109)
    assert len(BOARD-COUNTER_X-O7)==111 and not {A,B}&(COUNTER_X|O7)
    assert not won(COUNTER_X) and not won(O7) and won(O7|{A,B})
    forced=[]
    for f in range(3):
        for i in SELECTED[f]:
            x=decode(f,i);assert not won(x) and not x&BEFORES[f]
            h=holes(x,BEFORES[f]);assert len(h)<=1
            if h:forced.append([f,i,VARIABLES[f][i],sorted(h)])
    assert holes(COUNTER_X,O6)==frozenset((30,))
    assert forced==[[0,26,30,[90]]]
    return {"scope":scope(),"statistics":statistics(),"forced_bindings":forced,
        "all_initial_X7_nonwinning":True,"all_selected_leaf_X_nonwinning":True,
        "special_forced_reply":30,"actual_two_endpoint_counter":True}
