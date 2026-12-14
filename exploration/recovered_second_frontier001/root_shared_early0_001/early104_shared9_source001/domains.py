"""Nine exact early-O6=104 families and their issued-state XY projections."""
if not __debug__:raise RuntimeError("Assertions required")
from itertools import combinations
from pathlib import Path
from types import MappingProxyType
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
FAMILY_INFO=tuple(tuple(row) for row in [[41,26882,132596,43,66],[61,29222,131361,60,49],[64,32358,131474,59,50],[79,63698,131267,53,56],[81,69027,131287,58,51],[84,77578,131290,74,35],[93,103842,133476,72,37],[121,235638,238469,69,40],[123,248407,251238,70,39]])
VALUES=tuple(item[0] for item in FAMILY_INFO)
VALUE_SET=frozenset(VALUES)
SHARED_X=frozenset((0,1,20,60,120))
O5=frozenset((4,31,33,62,91))
O6=O5|{104}
XY_O6=O5|{24}
SPECIAL=90
O7=O6|{30}
A,B=32,34
BASES=(SHARED_X,SHARED_X|{SPECIAL,A},SHARED_X|{SPECIAL,B})
BEFORES=(O6,O7|{B},O7|{A})
NAMES=("h7","virtual_x32","virtual_x34")
FRAME_NAMES=("early104_shared44_h7","early104_shared44_virtual_x32","early104_shared44_virtual_x34")
VARIABLES=tuple(tuple(sorted(BOARD-x-o)) for x,o in zip(BASES,BEFORES))
PAIRS=tuple(tuple((vs[a],vs[z]) for z in range(1,len(vs)) for a in range(z)) for vs in VARIABLES)
PAIR_INDEX=tuple(MappingProxyType({pair:i for i,pair in enumerate(pairs)}) for pairs in PAIRS)
SELECTED=tuple(tuple(i for i,pair in enumerate(pairs) if VALUE_SET.intersection(pair)
    and not(f==0 and SPECIAL in pair)) for f,pairs in enumerate(PAIRS))
SELECTED_SETS=tuple(frozenset(indices) for indices in SELECTED)
ROW_COUNTS=(188,195,157)
SUPPORTS=540
BINDINGS=2862
FAMILY_BINDINGS=2970
MATCHING_PAIRS=515376
CERTIFICATE_CHECKS=3402
MAX_REMAINING=113
PUBLIC_BATCH_SIZE=128
PUBLIC_BATCHES=5
RUNTIME_BATCHES=9
STATIC_INPUTS=32
EXPECTED_CLOSURES={"static":32,"initial":33,"prepared":37,"receipt":53,"explicit":54,"default":55}
PURE_FIXTURES=MappingProxyType({41:177,61:107,64:92,79:76,81:28,84:11,93:4,121:24,123:21})
PURE_STEPS=MappingProxyType({41:9696,61:5830,64:5028,79:4146,81:1544,84:606,93:218,121:1328,123:1140})
THEOREM="ordinary-5x5x5/FiveCube/CounterDefenseGeneral.lean"
def xy_cell(p):
    assert type(p) is int and p in BOARD
    return 25*(p//5%5)+5*(p//25)+p%5
def xy_cells(raw):return frozenset(map(xy_cell,cells(raw)))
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

def root_x(value):
    assert type(value) is int and value in VALUE_SET
    return SHARED_X|{value}
def counter_x(value):return root_x(value)|{SPECIAL}
def family_base(value,f):
    assert type(value) is int and value in VALUE_SET and type(f) is int and f in range(3)
    return BASES[f]|{value}
def initial_moves(value):return tuple(sorted(BOARD-root_x(value)-O6))
CANONICAL_ROOTS=MappingProxyType({root_x(v):v for v in VALUES})
MIRRORED_ROOTS=MappingProxyType({xy_cells(root_x(v)):v for v in VALUES})
assert len(CANONICAL_ROOTS)==len(MIRRORED_ROOTS)==9
assert set(CANONICAL_ROOTS).isdisjoint(MIRRORED_ROOTS)
def frame(f):
    assert type(f) is int and f in range(3)
    return {"name":FRAME_NAMES[f],"base_x":sorted(BASES[f]),"before_o":sorted(BEFORES[f]),
        "degree":2,"variables":list(VARIABLES[f]),"raw":len(PAIRS[f])}
def index(f,value,move):
    assert type(value) is int and value in VALUE_SET
    assert type(move) is int and move in BOARD and move!=value
    result=PAIR_INDEX[f][tuple(sorted((value,move)))]
    assert result in SELECTED_SETS[f]
    return result
def decode(f,index):
    assert type(f) is int and f in range(3)
    assert type(index) is int and index in SELECTED_SETS[f]
    return BASES[f]|frozenset(PAIRS[f][index])
def family_for_index(f,index):
    assert type(index) is int and index in SELECTED_SETS[f]
    return min(VALUE_SET.intersection(PAIRS[f][index]))
def family_scope(value):
    row=next(item for item in FAMILY_INFO if item[0]==value)
    return {"family_value":value,"H6_index":row[1],"x6":sorted(root_x(value)),
        "before_o5":sorted(O5),"reply_O6":104,
        "XY_companion":{"H6_index":row[2],"x6":sorted(xy_cells(root_x(value))),
            "before_o5":sorted(O5),"reply_O6":24,"mapping":"coordinate_xy_swap"}}
def counter_counts(value):
    row=next(item for item in FAMILY_INFO if item[0]==value)
    return {"endpoint":2,"equal":row[3],"unequal":row[4],"full_pass":0}
def public_tokens(batch):
    assert type(batch) is int and 0<=batch<PUBLIC_BATCHES
    return tuple(range(batch*PUBLIC_BATCH_SIZE+1,min(SUPPORTS,(batch+1)*PUBLIC_BATCH_SIZE)+1))
def scope():
    return {"family_values":list(VALUES),"families":[family_scope(v) for v in VALUES],
        "frames":[frame(f) for f in range(3)],"selected_indices":[list(v) for v in SELECTED],
        "special_X7":SPECIAL,"special_O7":30,"counter_endpoints":[A,B],
        "rank_semantics":"actual_free_cells","max_start_remaining":MAX_REMAINING,
        "supported_H6_roots":18,"unique_selected_shared_boards":BINDINGS,
        "per_family_selected_bindings":FAMILY_BINDINGS,"shared_degree":2}
def statistics():
    return {"H6_roots":18,"canonical_H6_roots":9,"mirrored_H6_roots":9,
        "H7_interfaces":2034,"canonical_H7_interfaces":1017,"mirrored_H7_interfaces":1017,
        "direct_H7_bindings":1008,"virtual_left_bindings":981,"virtual_right_bindings":981,
        "pure_bindings":BINDINGS,"family_pure_bindings":FAMILY_BINDINGS,"mirrored_pure_bindings":BINDINGS,
        "unique_frame_bindings":[972,945,945],"candidate_rows":SUPPORTS,
        "frame_rows":list(ROW_COUNTS),"row_fixtures":SUPPORTS,
        "initial_counter_interfaces":999,"initial_endpoint_adoptions":18,
        "initial_equal_previews":558,"initial_unequal_previews":423,
        "initial_unequal_safeNext_checks":46530,"pending_callbacks":46107,"pending_OWIN":45684,
        "max_start_remaining":113,"rank_semantics":"actual_free_cells",
        "public_batches":PUBLIC_BATCHES,"runtime_batches":RUNTIME_BATCHES}
def census():
    assert xy_cells(O5)==O5 and xy_cells(O6)==XY_O6
    assert {xy_cells(line) for line in LINES}==set(LINES)
    assert all(xy_cell(xy_cell(p))==p for p in BOARD)
    assert tuple(map(len,VARIABLES))==(114,110,110)
    assert tuple(map(len,PAIRS))==(6441,5995,5995)
    assert tuple(map(len,SELECTED))==(972,945,945)
    assert sum(len(SELECTED[f])*ROW_COUNTS[f] for f in range(3))==MATCHING_PAIRS
    first=0
    for value in VALUES:
        x6=root_x(value);x7=counter_x(value)
        assert len(x6)==6 and len(O5)==5 and not x6&O5
        assert not won(x6) and not won(O5) and not won(O6) and holes(x6,O5)==frozenset()
        assert len(initial_moves(value))==113
        for xp in initial_moves(value):assert not won(x6|{xp});first+=1
        assert len(BOARD-x7-O7)==111 and not {A,B}&(x7|O7)
        assert not won(x7) and not won(O7) and won(O7|{A,B})
        assert holes(x7,O6)==frozenset((30,))
        for f in range(3):
            expected=112 if f==0 else 109
            assert sum(value in PAIRS[f][i] for i in SELECTED[f])==expected
    forced=[]
    for f in range(3):
        for i in SELECTED[f]:
            x=decode(f,i);assert not won(x) and not x&BEFORES[f]
            h=holes(x,BEFORES[f]);assert len(h)<=1
            if h:forced.append([f,i,list(PAIRS[f][i]),sorted(h)])
    assert forced==[[0,621,[30,41],[90]],[0,1457,[30,61],[90]],[0,1566,[30,64],[90]],[0,2511,[30,79],[90]],[0,2654,[30,81],[90]],[0,2876,[30,84],[90]],[0,3512,[30,93],[90]],[0,6021,[30,121],[90]],[0,6242,[30,123],[90]]]
    assert first==1017
    return {"scope":scope(),"statistics":statistics(),"forced_bindings":forced,
        "all_initial_X7_nonwinning":True,"all_selected_leaf_X_nonwinning":True,
        "special_forced_reply":30,"actual_two_endpoint_counter":True}
