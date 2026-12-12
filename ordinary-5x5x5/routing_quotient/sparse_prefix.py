"""Symbolic early-91 prefix routing, with only 36 explicit X6 positions.

This is a routing proof. The continuation tables and commutation books still
require their independent certificate replay. See README.md for the argument.
"""
from collections import Counter
from math import comb
from early91.domains import B,O4,CORE,BOARD,commutation_exceptions
from early91.routing import (FULL,LS,BM,OM,TABLES,bits,points,won,holes,maximum,
                             table,threatened_extensions)


def _safe_family(name,base,o,degree):
    """Certify every completion of base by degree cells outside base union o."""
    xb,ob=TABLES[name]
    assert len(base)+degree==len(o)==7 and not base&o
    assert xb&~bits(base)==0 and ob==bits(o)
    # One added mark increases a line occupancy by at most one.
    assert maximum(bits(base),bits(o))+degree<=3
    return comb(125-len(base)-len(o),degree)


def check_prefix_sparse():
    assert len(B)==3 and len(O4)==4 and 31 in O4
    assert all(l&OM or (l&BM).bit_count()<=1 for l in LS)
    assert {0,93,104,124}.isdisjoint(B|O4)
    # O5=0: every unordered triple has 3 choices of X6 and 2 X4/X5 orders.
    # O5=124: X5 already contains 0, giving 2 choices of X6 and 2 orders.
    # O5=104: X4/X5 are exactly {0,124}, giving just their 2 orders.
    families=[(B,O4|{0},3,6),(B|{0},O4|{124},2,4),
              (B|{0,124},O4|{104},1,2)]
    state_count=history_count=0
    for base,o,degree,weight in families:
        assert not base&o and len(base)+degree==6 and len(o)==5
        number=comb(125-len(base)-len(o),degree)
        state_count+=number;history_count+=weight*number
        assert not won(bits(o))
    assert state_count==266915 and history_count==1587690
    assert 2*(comb(117,2)+116+1)==13806
    # The last two families cannot contain a live four at all.
    assert maximum(bits(B|{0}),bits(O4|{124}))+2<=3
    assert maximum(bits(B|{0,124}),bits(O4|{104}))+1<=3
    early=threatened_extensions(B,O4|{0},3)
    assert len(early)==36
    assert all(not x&((1<<0)|(1<<124)) for x in early)
    early_without93=sum(not x&(1<<93) for x in early)
    early_with93=len(early)-early_without93
    assert early_without93==33 and early_with93==3
    counts=Counter();after8=Counter();branches=Counter()

    # O5=0, X6 omits124: O6=124 threatens93. If X6 already has93, all
    # X7 replies enter that core; otherwise only X7=93 avoids O's win.
    core_x,core_o=map(bits,CORE['force93'])
    assert core_x==BM|(1<<93) and core_o==OM|1|(1<<124)
    assert won(core_o|(1<<93))
    ordinary_without93=comb(115,3)-early_without93
    ordinary_with93=comb(115,2)-early_with93
    counts['main_o7_win']+=112*6*ordinary_without93
    counts['core_force93']+=6*ordinary_without93+113*6*ordinary_with93
    # O5=0, X6 owns124 but omits93: O6=93 enters the force124 core.
    core_x,core_o=map(bits,CORE['force124'])
    assert core_x==BM|(1<<124) and core_o==OM|1|(1<<93)
    counts['core_force124']+=113*6*comb(115,2)
    # O5=124 and X6 omits93: O6=93 enters the early0 core.
    core_x,core_o=map(bits,CORE['early0'])
    assert core_x==BM|1 and core_o==OM|(1<<124)|(1<<93)
    counts['core_early0']+=113*4*comb(115,2)

    # Both corner r and93 are X-owned. X6 has just one other variable.
    # If that variable is92, O6=94; otherwise O6=92. At X7 the first
    # branch has two unordered variables, each reachable in two orders.
    for r,corner,first,second,weight in [(0,124,60,30,4),(124,0,122,123,6)]:
        root=B|{r,93}
        assert len(root)==5 and not root&(O4|{corner,92,94})
        o6=O4|{corner,92}
        assert maximum(bits(root),bits(o6))<=1
        required=set(root);subtotal=0
        for index,(reply,suffix) in enumerate([(120,'default120'),(first,'pin120'),
                                                (second,'pin120_first')]):
            name=f'paired{r}_93_r92_'+suffix
            number=_safe_family(name,required,o6|{reply},2-index)
            assert number==comb(113-index,2-index)
            histories=number*2*weight
            counts['paired']+=histories;branches[name]+=histories
            subtotal+=number;required=required|{reply}
        assert subtotal==comb(114,2)
        root=root|{92};o6=O4|{corner,94}
        assert maximum(bits(root),bits(o6))<=1
        subtotal=0;required=set(root)
        for index,(reply,suffix) in enumerate([(120,'default120'),(first,'pin120')]):
            name=f'paired{r}_93_r94_'+suffix
            number=_safe_family(name,required,o6|{reply},1-index)
            histories=number*weight
            counts['paired']+=histories;branches[name]+=histories
            subtotal+=number;required=required|{reply}
        assert subtotal==113
    assert counts['paired']==(115*6+115*4)*113

    # Doublecorner: X4/X5={0,124}, O5=104. If X6 differs from20,
    # O6=20 and X6/X7 are two unordered variables with two possible orders.
    root=B|{0,124};o6=O4|{104,20};o7=o6|{83}
    assert maximum(bits(root),bits(o6))<=1
    assert TABLES['doublecorner_force41']==(bits(root|{41}),bits(o7))
    assert won(bits(o7|{41})) and 41 not in root|o7
    # If41 is missing, O7=83 forces X8=41. With only two variables X7
    # has at most3 on a live line, and X8 has at most4, so X cannot win first.
    forced=4*comb(112,2)
    assert maximum(bits(root),bits(o7))+2<=3
    assert maximum(bits(root),bits(o7))+3<=4
    direct=4*_safe_family('doublecorner_force41',root|{41},o7,1)
    branches['doublecorner_force41']+=forced+direct
    counts['doublecorner']+=forced+direct
    after8['doublecorner_o8_win']+=110*forced
    after8['doublecorner_handoff']+=forced+111*direct
    for name,base,oo,degree,weight in [
        ('doublecorner_preempt83',root|{83},o6|{41},1,4),
        ('doublecorner_pair41_83',root|{41,83},o6|{24},0,4),
        ('doublecorner_preempt20',root|{20},O4|{104,83,41},1,2),
        ('doublecorner_pair20_41',root|{20,41},O4|{104,83,24},0,2),
    ]:
        histories=weight*_safe_family(name,base,oo,degree)
        counts['doublecorner']+=histories;branches[name]+=histories
        after8['doublecorner_handoff']+=111*histories
    assert counts['doublecorner']==115*113*2

    # Only these36 X6 positions need explicit geometry. Their X7/X8 replies
    # are grouped by the two special cells93 and124; all other moves commute
    # into the same already-checked response book.
    repairs={(bits(r['x7']),bits(r['o6'])):r for r in commutation_exceptions().values()}
    o5=OM|1;weight=6
    for x in sorted(early):
        hs=holes(x,o5);assert hs.bit_count()==1
        q6=hs.bit_length()-1;o6=o5|hs
        assert not (x&o6) and x.bit_count()==6 and o6.bit_count()==6
        assert not won(o6) and maximum(x,o6)<=2
        assert not (x|o6)&((1<<24)|(1<<124))
        line=next(l for l in LS if not l&o5 and (l&x).bit_count()==4)
        assert BM|(line&~BM&~hs)==x
        tag='early6_'+'_'.join(map(str,points(line)))+'_q'+str(q6)
        if q6!=93 and not x&(1<<93):
            virtual_x7=x|(1<<124);virtual_o6=o5|(1<<93)
            row=repairs[virtual_x7,virtual_o6]
            assert row['core']=='force124' and row['forced']==q6
            actual_o7=o6|(1<<93)
            assert actual_o7==virtual_o6|hs and won(actual_o7|(1<<124))
            # X7=93 enters the force93 repair; X7=124 enters force124.
            other=repairs[x|(1<<93),o5|(1<<124)]
            assert other['core']=='force93' and other['forced']==q6
            assert o6|(1<<124)==(o5|(1<<124))|hs
            counts['early_retimed_force93']+=weight
            counts['early_retimed_force124']+=weight
            # For all other p: (x union {p}) union {124} equals
            # (x union {124}) union {p}. The legal p domains also agree.
            generic=FULL&~(x|o6|(1<<93)|(1<<124))
            assert generic==FULL&~(virtual_x7|actual_o7)
            assert generic.bit_count()==111
            assert maximum(x,actual_o7)+1<=3
            assert maximum(x,actual_o7)+2<=4
            histories=111*weight
            counts['early_counterthreat']+=histories
            after8['early_counterthreat_o8_win']+=110*histories
            after8['early_counterthreat_book']+=histories
            continue
        if won(o6|(1<<124)):
            assert q6==93
            counts['early_o7_win']+=112*weight
        else:
            assert x&(1<<93) and TABLES[tag]==(x,o6|(1<<124))
            # X7 differs from124, so O7=124 is legal; the fixed6-cell X
            # set has maximum live occupancy2 and X7 adds only one mark.
            assert maximum(x,o6|(1<<124))+1<=3
            counts['early_table']+=112*weight
        x7=x|(1<<124)
        if q6==93:
            assert bits(CORE['force124'][0])&~x7==0
            assert o6==bits(CORE['force124'][1]) and not holes(x7,o6)
        elif q6 in (92,94):
            table(f'paired124_93_r{q6}_default120',x7,o6|(1<<120))
        else:
            assert q6==90
            table(tag+'_x7_124_retimed',x7,o6|(1<<120))
        counts['early_collision']+=weight

    assert sum(counts.values())==179408970
    print('PREFIX ROUTED SYMBOLICALLY',state_count,'states;36 explicit threats;',
          dict(counts),flush=True)
    return {'post_x4_roots':118,'x4_x5_histories':13806,
            'x4_x5_x6_histories':history_count,
            'x4_x5_x6_x7_histories':sum(counts.values()),
            'distinct_x6_o5_states':state_count,'counts':dict(counts),
            'small_frames':dict(branches),'doublecorner_x8_counts':dict(after8)}
