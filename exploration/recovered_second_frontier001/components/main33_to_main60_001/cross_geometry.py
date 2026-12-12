"""Exact cross-frame row transport. Every returned row is only a proposal."""
if not __debug__:
    raise RuntimeError("Assertions required")
from array import array
import gc
import hashlib
from itertools import product

BOARD=frozenset(range(125))
BASE=frozenset((0,1,120))
BEFORE=frozenset((4,31,33,60,62,91))
SOURCE_BASE=frozenset((1,33,93))
SOURCE_BEFORE=frozenset((0,4,31,62,63,124))
ROWS=26020
MOTIONS=(
    ((1,0,2,4,3),(0,1,2),4),
    ((1,0,2,4,3),(1,0,2),4),
    ((1,4,2,0,3),(0,1,2),3),
    ((1,4,2,0,3),(1,0,2),3),
)
COORDS=tuple((p//25,(p//5)%5,p%5) for p in range(125))
def cell(v):
    return 25*v[0]+5*v[1]+v[2]
def mask(cells):
    value=0
    for p in cells:
        assert type(p) is int and p in BOARD
        value|=1<<p
    return value

def lines():
    result=set()
    for direction in product((-1,0,1),repeat=3):
        if direction==(0,0,0) or next(x for x in direction if x)!=1:
            continue
        for start in COORDS:
            end=tuple(start[k]+4*direction[k] for k in range(3))
            if not all(0<=v<5 for v in end):
                continue
            line=tuple(sorted(cell(tuple(start[k]+i*direction[k] for k in range(3))) for i in range(5)))
            result.add(line)
    assert len(result)==109
    return tuple(sorted(result))
LINES=lines()
LINE_MASKS=tuple(mask(v) for v in LINES)
BEFORE_MASK=mask(BEFORE)

def motion(description):
    ranks,axes,flips=description
    assert sorted(ranks)==list(range(5)) and sorted(axes)==list(range(3))
    assert type(flips) is int and 0<=flips<8
    assert all(ranks[4-i]==4-ranks[i] for i in range(5))
    result=[]
    for v in COORDS:
        w=[ranks[v[k]] for k in axes]
        for k in range(3):
            if flips&(1<<k):
                w[k]=4-w[k]
        result.append(cell(w))
    assert sorted(result)==list(range(125))
    expected=set(LINES)
    assert {tuple(sorted(result[p] for p in line)) for line in LINES}==expected
    return tuple(result)
MAPS=tuple(motion(m) for m in MOTIONS)
INVERSES=tuple(tuple(m.index(p) for p in range(125)) for m in MAPS)

def axis_images(mapping):
    result=[]
    for axis in range(3):
        endpoint=[0,0,0];endpoint[axis]=1
        a,b=COORDS[mapping[0]],COORDS[mapping[cell(endpoint)]]
        changed=[k for k in range(3) if a[k]!=b[k]]
        assert len(changed)==1
        result.append(changed[0])
    assert sorted(result)==list(range(3))
    return tuple(result)
AXES=tuple(axis_images(m) for m in MAPS)
INVERSE_AXES=tuple(axis_images(m) for m in INVERSES)
DOMAINS=tuple(tuple(tuple(cell(tuple(plane if k==axis else
    (bit//5 if k==[j for j in range(3) if j!=axis][0] else bit%5)
    for k in range(3))) for bit in range(25)) for plane in range(5)) for axis in range(3))
BASE_IMAGES=tuple(mask(m[p] for p in SOURCE_BASE) for m in MAPS)

def row_shape(row,before=None):
    assert isinstance(row,list) and len(row)==3
    o,axis,masks=row
    assert isinstance(o,list) and len(o)==7 and o==sorted(set(o))
    assert all(type(p) is int and p in BOARD for p in o)
    assert type(axis) is int and axis in (0,1,2)
    assert isinstance(masks,list) and len(masks)==5
    assert all(type(v) is int and 0<=v<(1<<25) for v in masks)
    if before is not None:
        assert before<frozenset(o)
    return row

def transport(row,mapping,axes):
    row_shape(row)
    o,axis,masks=row;target_axis=axes[axis]
    others=tuple(k for k in range(3) if k!=target_axis)
    transformed=[0]*5
    for plane,bits in enumerate(masks):
        while bits:
            one=bits&-bits;bit=one.bit_length()-1;bits-=one
            p=mapping[DOMAINS[axis][plane][bit]]
            v=COORDS[p]
            transformed[v[target_axis]]|=1<<(5*v[others[0]]+v[others[1]])
    return [sorted(mapping[p] for p in o),target_axis,transformed]

def image(row,motion_index):
    assert type(motion_index) is int and 0<=motion_index<4
    return transport(row,MAPS[motion_index],AXES[motion_index])

def support(row):
    o,axis,masks=row_shape(row)
    value=mask(o)
    for plane,bits in enumerate(masks):
        while bits:
            one=bits&-bits;bit=one.bit_length()-1;bits-=one
            value|=1<<DOMAINS[axis][plane][bit]
    return value

class Catalog:
    """Compact data are constructed before native Coverage is allocated."""
    def __init__(self,raw,read,encoded):
        value=read(raw)
        assert value["format"]=="MAIN33-ORDERED-ALLOCATION-CATALOG-V1"
        assert value["candidate_only"] is True and value["complete_source"] is False
        assert value["base_x"]==sorted(SOURCE_BASE) and value["before_o6"]==sorted(SOURCE_BEFORE)
        assert value["row_count"]==value["distinct_rows"]==ROWS
        rows=value["rows"];assert len(rows)==ROWS
        assert hashlib.sha256(encoded(rows)).hexdigest()==value["ordered_rows_sha256"]
        seen=set();packed=array("I");assert packed.itemsize==4
        for row in rows:
            row_shape(row,SOURCE_BEFORE)
            key=encoded(row);assert key not in seen;seen.add(key)
            packed.extend(row[0]+[row[1]]+row[2])
        assert len(packed)==ROWS*13
        self.values=packed
        self.ordered_rows_sha256=value["ordered_rows_sha256"]
        self.catalog_bytes=len(raw)
        del rows,value,seen
        gc.collect()

    def row(self,index):
        assert type(index) is int and 0<=index<ROWS
        v=list(self.values[13*index:13*(index+1)])
        return [v[:7],v[7],v[8:]]

def ranking(raw,read,encoded,catalog):
    value=read(raw)
    assert value["format"]=="MAIN33-TO-MAIN60-SUPPORT-AVOIDANCE-CENSUS-V1"
    assert value["candidate_only"] is True and value["complete_source"] is False
    assert value["actual_certificate_or_native_check"] is False and value["new_coverage_claim"] is False
    assert value["source_rows"]==ROWS and value["current_targets"]==9085
    assert value["intersection_targets"]==7087 and value["independent_lines"]==109
    assert hashlib.sha256(encoded(value["bindings"])).hexdigest()==value["bindings_sha256"]
    assert len(value["motions"])==4
    for i,item in enumerate(value["motions"]):
        m=item["description"];ranks,axes,flips=MOTIONS[i]
        assert item["motion"]==i
        assert (tuple(m["p"]),tuple(m["axes"]),m["flips"])==(ranks,axes,flips)
    pairs=value["useful_donors"];assert len(pairs)==46297
    seen=set()
    for item in pairs:
        assert isinstance(item,list) and len(item)==4
        mi,ri,q,frequency=item
        assert all(type(v) is int for v in item)
        assert 0<=mi<4 and 0<=ri<ROWS and q in BOARD and 0<frequency<=9085
        assert (mi,ri) not in seen;seen.add((mi,ri))
        image_o=frozenset(MAPS[mi][p] for p in catalog.row(ri)[0])
        assert image_o==BEFORE|{q} and q not in BEFORE
    pairs.sort(key=lambda p:(-p[3],p[0],p[1]))
    # Give each of the four distinct transports an early, bounded opportunity.
    first=[];chosen=set()
    for mi in range(4):
        selected=[p for p in pairs if p[0]==mi][:3]
        for p in selected:
            first.append(p);chosen.add((p[0],p[1]))
    ordered=first+[p for p in pairs if (p[0],p[1]) not in chosen]
    packed=array("I",(v for p in ordered for v in p));assert packed.itemsize==4
    assert len(packed)==4*46297
    del value,pairs,seen,ordered,first,chosen
    gc.collect()
    return packed

def ranked(packed):
    assert len(packed)%4==0
    for i in range(0,len(packed),4):
        yield tuple(packed[i:i+4])

def current_targets(indices,d,cover):
    assert indices==sorted(set(indices))
    records=[]
    for index in indices:
        assert type(index) is int and 0<=index<d.TOTAL
        x=d.decode(index);assert len(x)==7 and BASE<=x and not x&BEFORE
        assert cover.flags[index] in (0,2,3) and cover.get(index)==0
        xx=mask(x);holes=[]
        for line in LINE_MASKS:
            if line&BEFORE_MASK:
                continue
            assert line&xx!=line
            if (line&xx).bit_count()==4:
                holes.append((line&~xx).bit_length()-1)
        holes=sorted(set(holes));assert len(holes)<=1
        assert bool(holes)==(cover.flags[index]==2)
        records.append((index,xx,holes[0] if holes else -1))
    return records

def candidate_targets(row,mi,targets):
    """Finite order hints only; caller rechecks zero status and every certificate."""
    oo=frozenset(row_shape(row,BEFORE)[0])
    q,=oo-BEFORE
    assert not oo&BASE
    used=support(row);aligned=[];other=[]
    for index,x,hole in targets:
        if used&x or (hole>=0 and q!=hole):
            continue
        (aligned if BASE_IMAGES[mi]&x==BASE_IMAGES[mi] else other).append(index)
    priority=[]
    for group in (aligned,other):
        if group:
            priority.extend((group[0],group[len(group)//2],group[-1]))
    seen=set()
    for index in priority+aligned+other:
        if index not in seen:
            seen.add(index);yield index

def preflight(catalog):
    assert len(LINES)==109
    checks=0
    for index in range(ROWS):
        row=catalog.row(index);source_support=support(row)
        for mi in range(4):
            transformed=image(row,mi)
            assert transport(transformed,INVERSES[mi],INVERSE_AXES[mi])==row
            assert sum(v.bit_count() for v in transformed[2])==sum(v.bit_count() for v in row[2])
            expected=mask(MAPS[mi][p] for p in BOARD if source_support&(1<<p))
            assert support(transformed)==expected
            checks+=1
    return {"format":"MAIN33-TO-MAIN60-TRANSPORT-GEOMETRY-V1","candidate_only":True,
        "complete_source":False,"lines":109,"motions":4,"source_rows":ROWS,
        "full_row_round_trips":checks,"certificate_or_coverage_acceptance":False}
