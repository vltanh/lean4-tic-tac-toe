"""Exhaustive ordinary routing. The public verifier first replays every named continuation."""
from collections import Counter,defaultdict
from itertools import combinations
from math import comb
from time import monotonic
import json
from early91.domains import B,O4,CORE,CORE_PRIORITY,CORE_GUARDED_LINES,BOARD,LINES,domains,default_reply,BASE,commutation_exceptions

FULL=(1<<125)-1
def bits(s):return sum(1<<p for p in s)
def points(m):
    while m:
        b=m&-m;yield b.bit_length()-1;m-=b
LS=tuple(bits(l) for l in LINES)
BM,OM=bits(B),bits(O4)
TABLES={k:(bits(x),bits(o)) for k,(x,o) in domains().items()}
def won(x):return any(l&x==l for l in LS)
def holes(x,o):
    result=0
    for l in LS:
        if l&o:continue
        n=(l&x).bit_count()
        assert n<5
        if n==4:result|=l&~x
    return result
def maximum(x,o):return max(((l&x).bit_count() for l in LS if not l&o),default=0)
def table(name,x7,o7,forced=None):
    xb,ob=TABLES[name]
    assert ob==o7 and not x7&o7 and x7.bit_count()==7 and o7.bit_count()==7
    if forced is None:
        assert xb&~x7==0
        assert not holes(x7,o7)
    else:
        p=1<<forced
        assert xb&~x7==p and not (x7|o7)&p
        assert won(o7|p) and not holes(x7,o7)
        assert not won(x7|p)


def threatened_extensions(base,o,degree,guarded=()):
    """All fixed-size extensions with a live line containing >=4 X marks.

    Every such extension contains a seed completing some live line to four;
    conversely every returned extension contains its generating seed.  This
    exact union replaces enumeration of extensions having no possible threat.
    Lines in guarded are omitted; the caller must separately prove them safe.
    """
    variables=BOARD-base-o;result=set()
    for raw in LINES:
        line=set(raw)
        if line&o or bits(line) in guarded:continue
        need=max(0,4-len(line&base))
        if need>degree:continue
        for seed in combinations(sorted(line-base),need):
            for rest in combinations(sorted(variables-set(seed)),degree-need):
                result.add(bits(base|set(seed)|set(rest)))
    return result


def check_cores():
    """Prove all core routes using 11 families, 148 threats and 1 win witness.

    See routing_quotient/README.md for the universal argument: first-free
    priority domains partition the cardinality family; every position outside
    threatened_extensions has no unguarded four. A first-free priority reply
    blocks each guarded line and enters its table immediately.
    """
    source=commutation_exceptions()
    repairs={(bits(r['x7']),bits(r['o6'])):r for r in source.values()}
    assert len(repairs)==147
    used=set();totals={};explicit=0;covered=0;wins_checked=0
    for label,(base,o) in CORE.items():
        xm,om=bits(base),bits(o);variables=BOARD-base-o
        assert len(base)==4 and len(o)==6 and len(variables)==115
        assert not base&o and not won(xm) and not won(om)
        rules=CORE_PRIORITY[label];priority=[q for q,_ in rules]
        assert len(priority)==len(set(priority)) and set(priority)<=variables
        guarded=()
        if label in CORE_GUARDED_LINES:
            # The priorities are exactly the unowned cells of one winning
            # line. Any legal priority reply therefore blocks that line.
            line=bits(CORE_GUARDED_LINES[label])
            assert line in LS and not line&om and bits(priority)==line&~xm
            guarded=(line,)
        family_total=0;required=set(base)
        for index,(q,name) in enumerate(rules):
            # Universal branch: X contains base and all earlier priorities,
            # excludes q, and has exactly seven marks.  Every other X cell
            # is arbitrary.  The table's base is exactly this required set.
            assert index<=3 and TABLES[name]==(bits(required),om|(1<<q))
            assert len(required)==4+index and q not in required
            family_total+=comb(len(variables)-index-1,3-index)
            required.add(q)
        unresolved=max(0,3-len(priority))
        no_reply_count=(comb(len(variables)-len(priority),unresolved)
                        if len(priority)<=3 else 0)
        if no_reply_count:
            # The only exhausted priority list is 90,92,94 together with
            # base cell 91 and fixed cell 93.  X has already won that line.
            assert len(priority)==3 and no_reply_count==1 and won(bits(required))
        total=comb(len(variables),3)
        assert family_total+no_reply_count==total==246905
        threatened=threatened_extensions(base,o,3,guarded)
        assert len(threatened)=={'force93':48,'force124':48,'early0':52}[label]
        assert no_reply_count==0 or bits(required) not in threatened
        counts=Counter();counts['table']=total-len(threatened)-no_reply_count
        if no_reply_count:
            counts['already_won']=no_reply_count;wins_checked+=no_reply_count
        # All omitted nonwinning states have no unguarded four. The free
        # priority reply blocks the guarded line, and its table contains X.
        for x in sorted(threatened):
            assert x.bit_count()==7 and not x&om and xm&~x==0
            assert not won(x)
            hs=holes(x,om)
            assert hs.bit_count()==1
            q,name=default_reply(label,set(points(x)));qb=1<<q
            assert not qb&(x|om)
            if hs!=qb:
                key=x,om;row=repairs[key];used.add(key)
                assert row['core']==label and row['forced']==hs.bit_length()-1
                assert row['default']==q and row['table']==name
                assert bits(row['x'])==x|qb and bits(row['o'])==om|hs
                counts['commutation']+=1
            else:
                table(name,x,om|qb)
                counts['table']+=1
        assert counts['already_won']==(1 if label=='force93' else 0)
        assert sum(counts.values())==total
        totals[label]=dict(counts);explicit+=len(threatened);covered+=total
        print('CORE ROUTED SYMBOLICALLY',label,dict(counts),
              '; explicit threat positions',len(threatened),flush=True)
    assert used==set(repairs) and explicit==148 and wins_checked==1 and covered==740715
    return totals


def check_cores_exhaustive():
    source=commutation_exceptions()
    repairs={(bits(r['x7']),bits(r['o6'])):r for r in source.values()}
    assert len(repairs)==147
    used=set();totals={}
    for label,(xb,oo) in CORE.items():
        xm,om=bits(xb),bits(oo);vv=sorted(BOARD-xb-oo)
        live=[l for l in LS if not l&om];counts=Counter()
        for a,b,c in combinations(vv,3):
            x=xm|(1<<a)|(1<<b)|(1<<c);hs=0;terminal=False
            for l in live:
                n=(l&x).bit_count()
                if n==5:terminal=True;break
                if n==4:hs|=l&~x
            if terminal:counts['already_won']+=1;continue
            assert hs.bit_count()<=1
            xx=set(points(x));q,name=default_reply(label,xx);qb=1<<q
            assert not qb&(x|om)
            if hs and hs!=qb:
                key=x,om;row=repairs[key];used.add(key)
                assert row['core']==label and row['forced']==hs.bit_length()-1
                assert row['default']==q and row['table']==name
                assert bits(row['x'])==x|qb and bits(row['o'])==om|hs
                # All legal X8 replies in this branch will be checked in
                # the materialized ordinary response book.
                counts['commutation']+=1
            else:
                table(name,x,om|qb)
                counts['table']+=1
        assert counts['already_won']==(1 if label=='force93' else 0)
        assert sum(counts.values())==246905
        totals[label]=dict(counts)
        print('CORE ROUTED',label,dict(counts),flush=True)
    assert used==set(repairs)
    return totals


def check_prefix():
    """Symbolic default; the original position loop is retained below for audit."""
    from routing_quotient.sparse_prefix import check_prefix_sparse
    return check_prefix_sparse()


def check_prefix_exhaustive():
    assert len(B)==3 and len(O4)==4 and 31 in O4
    assert all(l&OM or (l&BM).bit_count()<=1 for l in LS)
    variables=sorted(BOARD-B-O4);assert len(variables)==118
    records=Counter();x5_count=0
    for a,b in combinations(variables,2):
        x5=BM|(1<<a)|(1<<b);x5_count+=2
        q5=104 if x5&(1<<0) and x5&(1<<124) else 124 if x5&1 else 0
        o5=OM|(1<<q5);assert not x5&o5 and not won(o5)
        for p in points(FULL&~(x5|o5)):records[x5|(1<<p),o5]+=2
    assert x5_count==13806 and sum(records.values())==1587690
    repairs=commutation_exceptions()
    repairs={(bits(r['x7']),bits(r['o6'])):r for r in repairs.values()}
    counts=Counter();after8=Counter();branches=Counter()
    early=set();small=set();live=tuple(map(set,LINES))
    for (x,o5),multiplicity in records.items():
        h=holes(x,o5);assert h.bit_count()<=1
        is_early=bool(h)
        if h:q6=h.bit_length()-1
        elif o5&(1<<104):q6=83 if x&(1<<20) else 20
        elif x&(1<<93) and (x&1 or x&(1<<124)):
            q6=next(p for p in (92,94,90) if not x&(1<<p))
        elif x&1 or x&(1<<124):q6=93
        else:q6=124
        o6=o5|(1<<q6)
        assert o6.bit_count()==6 and x.bit_count()==6 and not x&o6 and not won(o6)
        assert not holes(x,o6)
        if is_early:
            line=next(l for l in LS if not l&o5 and (l&x).bit_count()==4)
            assert bits(B)|(line&~bits(B)&~(1<<q6))==x
            assert maximum(x,o6)<=2 and not (x|o6)&((1<<24)|(1<<124))
            tag='early6_'+'_'.join(map(str,points(line)))+'_q'+str(q6)
            if q6!=93 and not x&(1<<93):
                # Swap the future forced X124 with the arbitrary X7.
                # At the handoff, the occupied sets are exactly those
                # of an already checked force124 commutation book.
                virtual_x7=x|(1<<124);virtual_o6=o5|(1<<93)
                row=repairs[virtual_x7,virtual_o6]
                assert row['core']=='force124' and row['forced']==q6
                for p in points(FULL&~(x|o6)):
                    xx=x|(1<<p);assert maximum(xx,o6)<=3
                    if p==93:
                        virtual=o5|(1<<124);other=repairs[xx,virtual]
                        assert other['core']=='force93' and other['forced']==q6
                        assert o6|(1<<124)==virtual|(1<<q6)
                        counts['early_retimed_force93']+=multiplicity
                    else:
                        actual_o7=o6|(1<<93)
                        assert actual_o7==virtual_o6|(1<<q6)
                        assert not holes(xx,actual_o7)
                        if p==124:
                            assert xx==virtual_x7
                            counts['early_retimed_force124']+=multiplicity
                        else:
                            assert not (xx|actual_o7)&(1<<124)
                            assert won(actual_o7|(1<<124))
                            actual_x8=xx|(1<<124)
                            assert actual_x8==virtual_x7|(1<<p)
                            assert not won(actual_x8)
                            assert not (virtual_x7|actual_o7)&(1<<p)
                            counts['early_counterthreat']+=multiplicity
                            after8['early_counterthreat_o8_win']+=110*multiplicity
                            after8['early_counterthreat_book']+=multiplicity
                early.add((x,o5));continue
            if won(o6|(1<<124)):
                assert q6==93;counts['early_o7_win']+=112*multiplicity
            else:
                assert x&(1<<93) and TABLES[tag]==(x,o6|(1<<124))
                counts['early_table']+=112*multiplicity
            x7=x|(1<<124)
            if q6==93:
                # This is already a position in the force124 core.
                assert bits(CORE['force124'][0])&~x7==0
                assert o6==bits(CORE['force124'][1]) and not holes(x7,o6)
            elif not x&(1<<93):
                # O6=q,O7=93 reaches exactly the continuation obtained
                # virtually from O6=93 and its forced O7=q.
                virtual=o5|(1<<93)
                row=repairs[x7,virtual]
                assert row['core']=='force124' and row['forced']==q6
                assert o6|(1<<93)==virtual|(1<<q6)
            elif q6 in (92,94):
                name=f'paired124_93_r{q6}_default120'
                table(name,x7,o6|(1<<120))
            else:
                assert q6==90
                table(tag+'_x7_124_retimed',x7,o6|(1<<120))
            counts['early_collision']+=multiplicity;early.add((x,o5))
            continue
        if o5&(1<<104):
            assert BM|1|(1<<124)<=FULL and (BM|1|(1<<124))&~x==0
            for p in points(FULL&~(x|o6)):
                xx=x|(1<<p);assert not holes(xx,o6)
                if q6==20:
                    if xx&(1<<83):
                        if xx&(1<<41):q7,name=24,'doublecorner_pair41_83'
                        else:q7,name=41,'doublecorner_preempt83'
                    else:q7,name=83,'doublecorner_force41'
                else:
                    assert q6==83 and x&(1<<20)
                    if xx&(1<<41):q7,name=24,'doublecorner_pair20_41'
                    else:q7,name=41,'doublecorner_preempt20'
                forced=41 if name=='doublecorner_force41' and not xx&(1<<41) else None
                table(name,xx,o6|(1<<q7),forced)
                counts['doublecorner']+=multiplicity;branches[name]+=multiplicity
                if forced is not None:
                    after8['doublecorner_o8_win']+=110*multiplicity
                    after8['doublecorner_handoff']+=multiplicity
                else:after8['doublecorner_handoff']+=111*multiplicity
            small.add((x,o5));continue
        if q6 in (92,94,90):
            assert q6 in (92,94) and x&(1<<93)
            r=0 if x&1 else 124;corner=124 if r==0 else 0
            base=BM|(1<<r)|(1<<93)|((1<<92) if q6==94 else 0)
            assert base&~x==0 and o6==OM|(1<<corner)|(1<<q6)
            assert maximum(base,o6)<=1
            first,second=(60,30) if r==0 else (122,123)
            tag=f'paired{r}_93_r{q6}'
            for p in points(FULL&~(x|o6)):
                xx=x|(1<<p)
                if not xx&(1<<120):q7,name=120,tag+'_default120'
                elif not xx&(1<<first):q7,name=first,tag+'_pin120'
                else:q7,name=second,tag+'_pin120_first'
                table(name,xx,o6|(1<<q7))
                counts['paired']+=multiplicity;branches[name]+=multiplicity
            small.add((x,o5));continue
        if q6==124:
            label='force93';r=93
            assert o6==bits(CORE[label][1])
            if not x&(1<<r):
                assert not (x|o6)&(1<<r) and won(o6|(1<<r))
                assert bits(CORE[label][0])&~(x|(1<<r))==0
                counts['main_o7_win']+=112*multiplicity
                counts['core_force93']+=multiplicity
            else:counts['core_force93']+=113*multiplicity
        else:
            assert q6==93
            label='early0' if x&1 else 'force124'
            assert bits(CORE[label][0])&~x==0 and o6==bits(CORE[label][1])
            counts['core_'+label]+=113*multiplicity
    assert len(early)==36 and sum(counts.values())==179408970
    print('PREFIX ROUTED',len(records),'distinct X6/O5 states;',dict(counts),flush=True)
    print('SMALL FRAME USES',dict(branches),flush=True)
    print('NEXT ROUND COUNTS',dict(after8),flush=True)
    return {'post_x4_roots':118,'x4_x5_histories':x5_count,'x4_x5_x6_histories':sum(records.values()),
            'x4_x5_x6_x7_histories':sum(counts.values()),'distinct_x6_o5_states':len(records),
            'counts':dict(counts),'small_frames':dict(branches),'doublecorner_x8_counts':dict(after8)}

