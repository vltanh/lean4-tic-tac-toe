"""Literal H5 quad39/47/59/107; the additional184 H6 premise remains unbound."""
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
SELECTED=(39,47,59,107)
ROOTS=tuple(BASE|{p} for p in SELECTED)
ROLES=("o30","o30_3100","o30_362","o30_184","narrow90")
ROLE_COUNTS={"o30":138,"o30_3100":286,"o30_362":22,"o30_184":10,"narrow90":4}
O30_3100_INDICES=frozenset((26796,26799,26801,26802,26803,26805,26806,26807,26808,26809,26810,26811,26812,26816,26817,26819,26820,26822,26826,26829,26864,26972,27010,27049,27089,27099,27100,27101,27102,27104,27105,27106,27107,27109,27110,27111,27115,27118,27119,27120,27121,27126,27127,27128,27130,27133,27134,27135,27136,27172,27180,27215,27259,27267,27304,27312,27350,27358,27397,27405,27445,27453,27494,27502,27552,27666,27669,27670,27672,27673,27674,27675,27676,27677,27678,27679,27681,27682,27685,27686,27687,27689,27691,27692,27696,27701,27703,27704,27705,27706,27707,27708,27709,27711,27713,27714,27715,27716,27719,34028,34036,34048,35759,37509,37529,39339,39347,39359,41230,41250,43191,43203,45199,45207,45219,47279,47287,47299,49424,49432,49444,51635,51655,53913,53921,53933,56259,56267,56279,58682,58694,61159,61167,61179,63715,63723,63735,66343,66363,71819,74669,74677,74689,77595,77603,77615,80598,80618,83679,83687,86839,86859,90079,90087,90099,93400,93408,93420,103867,107514,107534,111255,111275,115083,115103,118999,119019,123004,123012,123024,127099,127107,127119,131293,139934,144399,144419,148959,148967,148979,153615,153623,153635,158368,158388,163187,163188,163189,163190,163192,163193,163194,163195,163196,163197,163198,163199,163200,163201,163202,163206,163208,163209,163210,163211,163215,163216,163219,163223,163224,163225,163231,163232,163233,163234,163235,163236,163237,163239,163525,163646,163708,163771,163900,164170,164240,164311,164605,164681,164758,164836,165076,165410,165583,165850,165941,166220,166508,168169,168189,171655,173239,178370,178378,181856,183623,183643,187109,188979,188987,188999,192465,194439,194459,197925,200004,200024,205675,205683,205695,211453,211473,217339,217359,223334,223342,223354,226820,229439,229447,229459,232925,235655,235675,241991,245469,248424,248432,248444,251910,254987,258465,))
O30_362_INDICES=frozenset((26800,26804,26821,26935,27117,27671,27680,27683,27690,27700,27712,43183,58674,71839,131285,166411,178390,241983,242003,254979,254999,))
O30_184_INDICES=frozenset((26813,26827,27113,27137,27717,115091,131305,166033,166606,214939,))
assert len(O30_3100_INDICES)==282 and len(O30_362_INDICES)==21 and len(O30_184_INDICES)==10
assert not O30_3100_INDICES&O30_362_INDICES
assert not O30_184_INDICES&(O30_3100_INDICES|O30_362_INDICES)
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
    role="narrow90" if 30 in x else "o30_184" if index in O30_184_INDICES else "o30_362" if index in O30_362_INDICES else "o30_3100" if index in O30_3100_INDICES else "o30"
    return role,index,90 if role=="narrow90" else 30
def frame():
    return {"base_x":sorted(BASE),"before_o4":sorted(BEFORE),"selected_X5":list(SELECTED),
        "selected_O5":O5,"selected_H5_roots":4,"legal_X6_interfaces":460,"local_H5_only":True}
