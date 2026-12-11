"""Exact-board entry and transported-original assessment; hints only.

Only original allocation masks are collected. No coverage selector is used.
Every eventual candidate must pass an actual-board public certificate check.
"""
if not __debug__:
    raise RuntimeError('Assertions required')

from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations, product
from pathlib import Path
import ast
import gc
import gzip
import hashlib
import json
import tarfile
import time
import domains as d
import common as r

CASE=d.ROOT/'ordinary-5x5x5'
LIMIT=16<<20


def points(value):
    return (isinstance(value,list) and all(type(p)is int and p in d.BOARD for p in value)
            and len(value)==len(set(value)))


def flat(value):
    return (isinstance(value,list) and len(value)==2 and type(value[0])is int
            and value[0] in range(3) and isinstance(value[1],list) and len(value[1])==5
            and all(type(h)is int and 0<=h<1<<25 for h in value[1]))


def motions():
    ranks=[p for p in permutations(range(5)) if all(p[4-i]==4-p[i] for i in range(5))]
    answer=set()
    for rank in ranks:
        for axes in permutations(range(3)):
            for flips in product((False,True),repeat=3):
                row=[]
                for p in range(125):
                    c=(p//25,p//5%5,p%5)
                    z=[4-rank[c[a]] if f else rank[c[a]] for a,f in zip(axes,flips)]
                    row.append(25*z[0]+5*z[1]+z[2])
                answer.add(tuple(row))
    result=tuple(sorted(answer));assert len(result)==192
    for row in result:
        assert {frozenset(row[p] for p in line) for line in d.LINES}==set(d.LINES)
    return result


MOTIONS=motions()
INVERSES=tuple(tuple(m.index(p) for p in range(125)) for m in MOTIONS)


def coord(p):return p//25,p//5%5,p%5


@lru_cache(maxsize=768)
def mask_transport(mi,axis):
    m=MOTIONS[mi]
    target,=[a for a in range(3) if len({coord(m[p])[a] for p in range(125)
                                       if coord(p)[axis]==0})==1]
    mapping=[]
    for p in range(125):
        c=coord(p);other=[a for a in range(3) if a!=axis]
        local=5*c[other[0]]+c[other[1]]
        q=m[p];z=coord(q);rest=[a for a in range(3) if a!=target]
        mapping.append((c[axis],local,q,z[target],5*z[rest[0]]+z[rest[1]]))
    return target,tuple(mapping)


@lru_cache(maxsize=4096)
def matching_o7(o):
    answer=[]
    for mi,m in enumerate(MOTIONS):
        actual=frozenset(m[p] for p in o)
        if d.BEFORE<actual and not actual&d.BASE:
            answer.append((mi,tuple(sorted(actual))))
    return tuple(answer)


@lru_cache(maxsize=4096)
def matching_o6(o):
    return tuple(mi for mi,m in enumerate(MOTIONS)
                 if frozenset(m[p] for p in o)==d.BEFORE)


def main():
    started=time.monotonic();rows={};entry_hits={};abstract=[];pins={};members={};skipped=[]
    counts=Counter();source_name=''
    def retain(o,cert,pointer):
        if not points(o) or len(o)!=7 or not flat(cert):return
        counts['original_occurrences_with_O7']+=1
        axis,masks=cert
        for mi,actual_o in matching_o7(tuple(sorted(o))):
            target,mapping=mask_transport(mi,axis);out=[0]*5
            forbidden=d.BASE|frozenset(actual_o)
            for layer,local,q,nlayer,nlocal in mapping:
                if q not in forbidden and masks[layer]>>local&1:
                    out[nlayer]|=1<<nlocal
            key=(actual_o,target,tuple(out))
            rows.setdefault(key,{'path':source_name,'pointer':pointer,'motion':mi})
    def entry(node,pointer):
        if not all(k in node for k in ('x','o','book')):return
        x,o=node['x'],node['o'];book=node['book']
        if not(points(x) and points(o) and len(x)==len(o)==6 and isinstance(book,dict)):return
        if node.get('unknown',[])!=[] or set(x)&set(o):return
        try:children={int(p) for p in book}
        except (ValueError,TypeError):return
        if children != d.BOARD-set(x)-set(o):return
        for mi in matching_o6(tuple(sorted(o))):
            m=MOTIONS[mi];sx=frozenset(m[p] for p in x);union=sx|d.BASE
            if len(union)>7 or union&d.BEFORE:continue
            choices=(union|{p} for p in sorted(d.BOARD-union-d.BEFORE)) if len(union)==6 else (union,)
            for actual in choices:
                xp,=actual-sx;oldp=INVERSES[mi][xp];child=book[str(oldp)]
                if not(isinstance(child,list) and len(child)==2 and type(child[0])is int):continue
                q=m[child[0]]
                if q not in d.BOARD-actual-d.BEFORE:continue
                idx=d.index(actual)
                if d.classify(d.bits(actual),d.LIVE)[0]=='win':continue
                entry_hits.setdefault(idx,{'path':source_name,'pointer':pointer,'motion':mi,
                    'source_x6':x,'source_o6':o,'actual_x6':sorted(sx),
                    'source_X7_move':oldp,'actual_X7_move':xp,'actual_O7':q,
                    'flat_child':flat(child[1])})
    def walk(obj,context=None,pointer=''):
        if flat(obj):retain(context,obj,pointer);return
        if isinstance(obj,list):
            if len(obj)==3 and points(obj[0]) and flat(obj[1:]):
                retain(obj[0],obj[1:],pointer);return
            if len(obj)==3 and type(obj[0])is int and flat(obj[1:]) and points(context):
                retain(context+[obj[0]],obj[1:],pointer);return
            for n,value in enumerate(obj):walk(value,context,pointer+'/'+str(n))
            return
        if not isinstance(obj,dict):return
        # Original allocation hints only; no completed-book entry premise is imported.
        o=next((obj[k] for k in ('o','fixed_o','final_o7','base_o','before_o6','before_o7',
            'normal_o6','before','o6','o7') if k in obj and points(obj[k])),context)
        bx=next((obj[k] for k in ('base_x','fixed_x') if points(obj.get(k))),None)
        if points(o) and len(o)==6 and bx is not None and len(bx)<=6:
            for mi in matching_o6(tuple(sorted(o))):
                base=frozenset(MOTIONS[mi][p] for p in bx)
                if len(base|d.BASE)<=7 and not(base&d.BEFORE):
                    abstract.append({'path':source_name,'pointer':pointer,'motion':mi,
                        'source_base':bx,'source_before':o,'actual_base':sorted(base),
                        'union_fixed_x_count':len(base|d.BASE),
                        'source_exclusions_not_bound_here':True})
        if flat(obj.get('certificate')):
            actual_o=o
            if points(o) and len(o)==6:
                q=next((obj[k] for k in ('reply','reply7','q') if type(obj.get(k))is int),None)
                if q is not None:actual_o=o+[q]
            retain(actual_o,obj['certificate'],pointer+'/certificate')
        if isinstance(obj.get('normal'),dict) and points(obj.get('normal_o6')):
            for ghost,table in obj['normal'].items():
                if ghost in ('41','83') and isinstance(table,dict):
                    for p,cert in table.items():
                        retain(obj['normal_o6']+[124-int(ghost)],cert,pointer+'/normal/'+ghost+'/'+p)
        for key,value in obj.items():
            if key in ('coverage','certificate','proof_inputs','inputs','files','primitives',
                       'roots','manifest','masks','classifications'):continue
            if key=='book' and isinstance(value,dict) and points(o):
                if len(o)>=7:continue
                for p,child in value.items():
                    if isinstance(child,list) and len(child)==2 and type(child[0])is int:
                        if flat(child[1]):retain(o+[child[0]],child[1],pointer+'/book/'+p)
                        else:walk(child[1],o+[child[0]],pointer+'/book/'+p+'/1')
                    else:walk(child,o,pointer+'/book/'+p)
            else:walk(value,o,pointer+'/'+key)

    def scan(raw,name):
        nonlocal source_name
        if len(raw)>LIMIT:
            skipped.append({'path':name,'reason':'expanded_file_above_16MiB'});return
        source_name=name
        obj=json.loads(raw)
        walk(obj)
        counts['parsed_members']+=1
    paths=sorted(p for p in CASE.rglob('*') if p.is_file() and
                 p.name.endswith(('.json','.json.gz','.tar.gz')) and
                 p.name not in ('verified.json','manifest.json','release.json') and
                 not p.name.endswith(('_replay.json','_verified.json','_audit.json')))
    for number,path in enumerate(paths,1):
        name=str(path.relative_to(d.ROOT));before=r.meta(path);pins[name]=before
        if path.name.endswith('.tar.gz'):
            selected=[]
            with tarfile.open(path,'r|gz') as archive:
                for item in archive:
                    if item.isfile() and item.name.endswith('.json'):
                        if item.size>LIMIT:
                            skipped.append({'path':name+'::'+item.name,'reason':'expanded_file_above_16MiB'});continue
                        raw=archive.extractfile(item).read(LIMIT+1);assert len(raw)==item.size
                        scan(raw,name+'::'+item.name)
                        selected.append({'name':item.name,'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()})
            members[name]=selected
        elif path.name.endswith('.json.gz'):
            with gzip.open(path,'rb') as stream:scan(stream.read(LIMIT+1),name)
        elif path.stat().st_size<=LIMIT:scan(path.read_bytes(),name)
        else:skipped.append({'path':name,'reason':'file_above_16MiB'})
        assert r.meta(path)==before
        if number%32==0:
            gc.collect()
            print(json.dumps({'files':number,'transported_original_hints':len(rows),
                'syntactic_exact_H7_entries':len(entry_hits),'seconds':time.monotonic()-started}),flush=True)
    pins[str(Path(__file__).relative_to(d.ROOT))]=r.meta(Path(__file__))
    pins[str(Path(d.__file__).relative_to(d.ROOT))]=r.meta(Path(d.__file__))
    keys=sorted(rows)
    result={'format':'THIRD31-EXACT-O7-ORIGINAL-HINTS-V1',
        'candidate_only':True,'complete_source':False,'old_source_receipts_bound':False,
        'all_source_API_entries_exhausted':False,'saved_selectors_used':False,
        'base_x':sorted(d.BASE),'before_o6':sorted(d.BEFORE),'verified_line_motions':len(MOTIONS),
        'supports':[[list(o),a,list(h)] for o,a,h in keys],
        'original_hint_origins':[rows[k] for k in keys],
        'syntactic_complete_book_entries':{str(i):v for i,v in sorted(entry_hits.items())},
        'abstract_frame_transports':abstract,'counts':dict(counts),
        'skipped':skipped,'archive_members':members,'inputs':pins}
    target=d.HERE/'transport_hints001.json';assert not target.exists()
    target.write_bytes(r.encoded(result))
    print(json.dumps({'report':str(target.relative_to(d.ROOT)),**r.meta(target),
        'transported_original_hints':len(keys),'syntactic_exact_H7_entries':len(entry_hits),
        'abstract_frame_transports':len(abstract),'skipped':len(skipped),
        'seconds':time.monotonic()-started},sort_keys=True),flush=True)


if __name__=='__main__':
    with r.runtime.bounded_runtime():
        main()
