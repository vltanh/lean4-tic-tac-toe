"""Two literal H5 boards, actual O5=91, using five accepted child providers."""
if not __debug__:raise RuntimeError("Assertions required")
import json
from itertools import combinations
from math import comb
from pathlib import Path
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
BASE=frozenset((0,1,60,120))
BEFORE=frozenset((4,31,33,62))
O5=91
AFTER=BEFORE|{O5}
SELECTED=(44,84)
ROOTS=tuple(BASE|{p} for p in SELECTED)
FIXED_ROLES=("o30","o30_3100")
ROLES=(*FIXED_ROLES,"narrow90","shared9","family44")
EARLY_ROLES=("shared9","family44")
EARLY_REACHED_VALUES={"shared9":frozenset((84,)),"family44":frozenset((44,))}
SHARED_SOURCE_VALUES=(41,61,64,79,81,84,93,121,123)
SHARED_FAMILIES=[{"H6_index":26882,"XY_companion":{"H6_index":132596,"before_o5":[4,31,33,62,91],"mapping":"coordinate_xy_swap","reply_O6":24,"x6":[0,1,60,81,100,120]},"before_o5":[4,31,33,62,91],"family_value":41,"reply_O6":104,"x6":[0,1,20,41,60,120]},{"H6_index":29222,"XY_companion":{"H6_index":131361,"before_o5":[4,31,33,62,91],"mapping":"coordinate_xy_swap","reply_O6":24,"x6":[0,1,60,61,100,120]},"before_o5":[4,31,33,62,91],"family_value":61,"reply_O6":104,"x6":[0,1,20,60,61,120]},{"H6_index":32358,"XY_companion":{"H6_index":131474,"before_o5":[4,31,33,62,91],"mapping":"coordinate_xy_swap","reply_O6":24,"x6":[0,1,60,64,100,120]},"before_o5":[4,31,33,62,91],"family_value":64,"reply_O6":104,"x6":[0,1,20,60,64,120]},{"H6_index":63698,"XY_companion":{"H6_index":131267,"before_o5":[4,31,33,62,91],"mapping":"coordinate_xy_swap","reply_O6":24,"x6":[0,1,19,60,100,120]},"before_o5":[4,31,33,62,91],"family_value":79,"reply_O6":104,"x6":[0,1,20,60,79,120]},{"H6_index":69027,"XY_companion":{"H6_index":131287,"before_o5":[4,31,33,62,91],"mapping":"coordinate_xy_swap","reply_O6":24,"x6":[0,1,41,60,100,120]},"before_o5":[4,31,33,62,91],"family_value":81,"reply_O6":104,"x6":[0,1,20,60,81,120]},{"H6_index":77578,"XY_companion":{"H6_index":131290,"before_o5":[4,31,33,62,91],"mapping":"coordinate_xy_swap","reply_O6":24,"x6":[0,1,44,60,100,120]},"before_o5":[4,31,33,62,91],"family_value":84,"reply_O6":104,"x6":[0,1,20,60,84,120]},{"H6_index":103842,"XY_companion":{"H6_index":133476,"before_o5":[4,31,33,62,91],"mapping":"coordinate_xy_swap","reply_O6":24,"x6":[0,1,60,93,100,120]},"before_o5":[4,31,33,62,91],"family_value":93,"reply_O6":104,"x6":[0,1,20,60,93,120]},{"H6_index":235638,"XY_companion":{"H6_index":238469,"before_o5":[4,31,33,62,91],"mapping":"coordinate_xy_swap","reply_O6":24,"x6":[0,1,60,100,120,121]},"before_o5":[4,31,33,62,91],"family_value":121,"reply_O6":104,"x6":[0,1,20,60,120,121]},{"H6_index":248407,"XY_companion":{"H6_index":251238,"before_o5":[4,31,33,62,91],"mapping":"coordinate_xy_swap","reply_O6":24,"x6":[0,1,60,100,120,123]},"before_o5":[4,31,33,62,91],"family_value":123,"reply_O6":104,"x6":[0,1,20,60,120,123]}]
FAMILY44_SOURCE_VALUES=(44,)
FAMILY44_FAMILIES=[{"H6_index":26993,"XY_companion":{"H6_index":132824,"before_o5":[4,31,33,62,91],"mapping":"coordinate_xy_swap","reply_O6":24,"x6":[0,1,60,84,100,120]},"before_o5":[4,31,33,62,91],"family_value":44,"reply_O6":104,"x6":[0,1,20,44,60,120]}]
MAX_REMAINING=115
ORDINARY_FIXTURES=50
FIXTURE_BATCHES=4
ROLE_COUNTS={"o30":80,"o30_3100":144,"narrow90":2,"shared9":2,"family44":2}
FIXED_INDICES={name:frozenset(values) for name,values in {"o30":[26976,26977,26978,26981,26988,26991,26994,26995,26998,27004,27005,27008,27012,27014,27054,27220,27309,27600,29244,30784,32380,35744,45204,49429,51640,53918,63720,69049,74674,77561,77562,77563,77569,77573,77577,77579,77580,77581,77583,77586,77589,77590,77593,77597,77599,77613,77671,77727,77784,77901,78477,78687,78906,79057,83684,85218,96808,98342,100294,101828,107519,109053,115088,120538,135568,137102,139939,141473,144404,155154,174758,185162,195978,201543,212992,217344,235660,237194,248429,249963],"o30_3100":[26979,26980,26982,26983,26984,26985,26986,26987,26989,26990,26992,26996,26997,26999,27000,27001,27002,27006,27007,27009,27010,27011,27013,27094,27135,27177,27264,27355,27402,27450,27499,27549,27652,27705,34033,37514,39344,41235,43188,47284,56264,58679,61164,66348,71824,77564,77565,77566,77567,77568,77570,77571,77572,77574,77575,77576,77582,77584,77585,77587,77591,77592,77594,77595,77596,77598,77600,77601,77602,77603,77604,77605,77606,77607,77608,77609,77610,77611,77612,77614,77615,77842,77961,78022,78084,78147,78211,78276,78342,78409,78546,78616,78759,78832,78981,80603,82137,86844,88378,90084,91618,93405,94939,103864,105398,111260,112794,116622,119004,123009,124543,127104,128638,145938,148964,150498,153620,158373,159907,163224,164758,168174,169708,173224,178375,179909,183628,188984,190518,194444,200009,205680,207214,211458,218878,223339,224873,229444,230978,241988,243522,254984,256518]}.items()}
EARLY_ROUTES={int(index):tuple(value) for index,value in {"26993":["family44",104,44,"canonical"],"77578":["shared9",104,84,"canonical"],"131290":["shared9",24,84,"xy"],"132824":["family44",24,44,"xy"]}.items()}
assert len(EARLY_ROUTES)==4 and set(FIXED_INDICES)==set(FIXED_ROLES)
for _r in FIXED_ROLES:
    assert not FIXED_INDICES[_r]&set(EARLY_ROUTES)
    for _s in FIXED_ROLES:
        if _r!=_s:assert not FIXED_INDICES[_r]&FIXED_INDICES[_s]
GLOBAL_BASE=frozenset((0,1,120))
GLOBAL_VARIABLES=tuple(sorted(BOARD-GLOBAL_BASE-AFTER))
GLOBAL_RANK={p:i for i,p in enumerate(GLOBAL_VARIABLES)}
def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()
def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in BOARD for p in raw)
    result=frozenset(raw);assert len(result)==len(raw)
    return result
def lines():
    result=set()
    for a,z in combinations(range(125),2):
        x=(a//25,a//5%5,a%5);y=(z//25,z//5%5,z%5)
        delta=tuple(y[j]-x[j] for j in range(3))
        if any(v%4 for v in delta):continue
        step=tuple(v//4 for v in delta)
        if all(-1<=v<=1 for v in step):
            result.add(frozenset(25*(x[0]+k*step[0])+5*(x[1]+k*step[1])+x[2]+k*step[2] for k in range(5)))
    assert len(result)==109
    return tuple(sorted(result,key=lambda row:tuple(sorted(row))))
LINES=lines()
def won(raw):
    x=cells(raw);return any(line<=x for line in LINES)
def holes(x,o):
    x,o=cells(x),cells(o);assert not x&o
    return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}
def global_index(raw):
    x=cells(raw);assert len(x)==6 and GLOBAL_BASE<=x and not x&AFTER
    i,j,k=sorted(GLOBAL_RANK[p] for p in x-GLOBAL_BASE)
    return i+comb(j,2)+comb(k,3)
def start(raw):
    x=cells(raw);assert x in ROOTS and len(x)==5 and not x&BEFORE
    assert O5 not in x|BEFORE and not won(x) and not won(BEFORE) and not won(AFTER)
    assert not holes(x,AFTER)
    return x
def route(x6):
    x=cells(x6);assert len(x)==6 and BASE<=x and any(root<=x for root in ROOTS)
    assert not x&AFTER and not won(x)
    index=global_index(x)
    if index in EARLY_ROUTES:
        role,reply,_,_=EARLY_ROUTES[index]
    elif 30 in x:
        role,reply="narrow90",90
    else:
        roles=[role for role in FIXED_ROLES if index in FIXED_INDICES[role]]
        assert len(roles)==1,"Unlisted fixed-O30 handoff"
        role,reply=roles[0],30
    return role,index,reply
def frame():
    return {"base_x":sorted(BASE),"before_o4":sorted(BEFORE),"selected_X5":list(SELECTED),
        "selected_O5":O5,"selected_H5_roots":2,"legal_X6_interfaces":230,"local_H5_only":True,
        "rank_semantics":"actual_free_cells","max_start_remaining":MAX_REMAINING}
