"""Marker114 ordinary controller; source completeness is separately required."""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from copy import deepcopy
from . import sources as s

BOARD,F,O5,R=s.BOARD,s.F,s.O5,s.R
O4=O5-{20}
A=BOARD-F-O5
assert len(A)==116


def cells(raw):return frozenset(s.v.cells(raw))


class _Engine(s._SourceFamily):
    def unsafe(self,x,o):
        return s.v.won(x) or bool(s.holes(x,o,self.lines)) or s.fork(x,o,self.lines)

    def adopt(self,q,policy):
        x,o=cells(policy['x']),cells(policy['o'])
        assert len(x)==len(o) and not x&o and not s.v.won(x)
        if s.v.won(o):
            return {'kind':'OWIN','reply':q,'x':sorted(x),'o':sorted(o)}
        if policy['mode']=='pure':
            return {'kind':'handoff','reply':q,'x':sorted(x),'o':sorted(o),
                    'certificate':policy['certificate']}
        assert policy['mode']=='book' and len(o)==7
        return {'kind':'source','reply':q,'x':sorted(x),'o':sorted(o),'policy':policy}

    def public(self,q,policy):
        kind=policy['mode'];x,o=cells(policy['x']),cells(policy['o'])
        assert len(x)==len(o) and not x&o and not s.v.won(x)
        if kind in ('handoff','OWIN'):
            out={'kind':kind,'reply':q,'x':sorted(x),'o':sorted(o)}
            if kind=='handoff':
                s.v.check_cert(x,o,policy['certificate'])
                out['certificate']=policy['certificate']
            else:assert s.v.won(o)
            return out
        assert kind in ('dual','counter') and len(o)<9
        return {'kind':kind,'reply':q,'x':sorted(x),'o':sorted(o),'policy':policy}

    def counter(self,x,o,endpoints,policies,reply):
        r,t=sorted(endpoints)
        assert {r,t}<=BOARD-x-o
        assert any({r,t}<=line<=o|{r,t} for line in self.lines)
        for endpoint,mate in ((r,t),(t,r)):
            policy=policies[endpoint]
            assert cells(policy['x'])==x|{endpoint} and cells(policy['o'])==o|{mate}
        if all(policy['mode']=='pure' for policy in policies.values()):
            data={'mode':'dual','x':sorted(x),'o':sorted(o),'r':r,'s':t,
                  'r_certificate':policies[r]['certificate'],
                  's_certificate':policies[t]['certificate']}
            s.response.validate_dual(data)
            return self.public(reply,data)
        return {'kind':'finite_dual','reply':reply,'x':sorted(x),'o':sorted(o),
                'endpoints':[r,t],'policies':{str(p):v for p,v in policies.items()}}

    def start(self,raw):
        x=cells(raw);assert len(x)==5 and F<=x and not x&O4
        a,=x-F;assert a in A and not s.v.won(x)
        return {'kind':'sixth','reply':20,'x':sorted(x),'o':sorted(O5)}

    def postblock(self,x6,h,xp):
        x7=x6|{xp};before=O5|{h}
        assert s.holes(x6,O5,self.lines)=={h}
        assert xp in BOARD-x6-before and not s.v.won(x7)
        if xp in (41,83):
            q,policy=self.small_reply(x7)
            assert q==h and cells(policy['o'])==before|{104}
            return self.adopt(104,policy)
        if xp==104:
            if h==31:
                q,policy=self.owned104_reply('take31',x7)
                assert cells(policy['o'])==before|{q}
                return self.adopt(q,policy)
            q,which=(78,'owns31') if 31 in x7 else (31,'take31')
            forced,policy=self.owned104_reply(which,x7)
            assert forced==h and cells(policy['o'])==before|{q}
            return self.adopt(q,policy)
        original=x6-F;assert len(original)==2
        for q in (104,41,83):
            assert q in BOARD-x7-before
            policies={}
            for u in sorted(R-{q}):
                target=x7|{u};vo=O5|(R-{u})
                if s.holes(target,vo,self.lines)!={h}:
                    break
                for erased in sorted(original):
                    source=target-{erased}
                    if self.unsafe(source,vo):continue
                    if u==104 and tuple(sorted(source)) not in self.special104:continue
                    policy=self.ghost(u,source)
                    actual,child=self.step(policy,erased)
                    assert actual==h and child['mode']=='pure'
                    assert cells(child['x'])==target and cells(child['o'])==vo|{h}
                    policies[u]=child;break
                if u not in policies:break
            if len(policies)==2:
                return self.counter(x7,before|{q},R-{q},policies,q)
        raise AssertionError('Unbound postblock source')

    def advance(self,state,xp):
        x,o=cells(state['x']),cells(state['o'])
        assert len(x)==len(o) and not x&o and not s.v.won(x) and not s.v.won(o)
        assert type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not s.v.won(xx)
        kind=state['kind']
        if kind=='handoff':
            q,cert=s.response.defensive_response(xx,o,xp,state['certificate'])
            if q is None:
                assert cert=='DRAW' and xx|o==BOARD
                return {'kind':'DRAW','reply':None,'x':sorted(xx),'o':sorted(o)}
            return self.adopt(q,s.pure(xx,o|{q},cert))
        if kind=='source':
            assert cells(state['policy']['x'])==x and cells(state['policy']['o'])==o
            q,policy=self.step(state['policy'],xp)
            return self.adopt(q,policy)
        if kind in ('dual','counter'):
            policy=state['policy'];assert cells(policy['x'])==x and cells(policy['o'])==o
            function=s.response.advance if kind=='dual' else s.response.settle_counter
            q,child=function(policy,xp)
            return self.public(q,child)
        if kind=='sixth':
            assert state==self.start(sorted(x))
            hs=s.holes(xx,O5,self.lines);assert len(hs)<=1
            if hs:
                h,=hs
                return {'kind':'forced','reply':h,'x':sorted(xx),'o':sorted(O5|{h}),'hole':h}
            owned=xx&R
            if owned:
                if 104 in owned:
                    q,which=(78,'owns31') if 31 in xx else (31,'take31')
                    return {'kind':'interception104','reply':q,'x':sorted(xx),
                            'o':sorted(O5|{q}),'which':which}
                return {'kind':'interception_pair','reply':104,'x':sorted(xx),
                        'o':sorted(O5|{104}),'owned':min(owned)}
            bad=[u for u in R if self.unsafe(xx|{u},O5|(R-{u}))]
            assert len(bad)<=1
            q=bad[0] if bad else 104
            policies={u:self.ghost(u,xx|{u}) for u in R-{q}}
            return self.counter(xx,O5|{q},R-{q},policies,q)
        if kind=='forced':
            assert o==O5|{state['hole']}
            return self.postblock(x,state['hole'],xp)
        if kind=='interception_pair':
            u=state['owned'];assert u in (41,83) and o==O5|{104}
            if tuple(sorted(xx)) in self.small:
                q,policy=self.small_reply(xx)
                return self.adopt(q,policy)
            mate,=R-{u,104};assert mate in BOARD-xx-o
            policy=self.ghost(u,xx)
            assert cells(policy['o'])==o|{mate}
            return self.adopt(mate,policy)
        if kind=='interception104':
            q,policy=self.owned104_reply(state['which'],xx)
            assert cells(policy['o'])==o|{q}
            return self.adopt(q,policy)
        assert kind=='finite_dual' and len(o)==6
        r,t=state['endpoints'];assert {r,t}<=BOARD-x-o
        policies={int(k):v for k,v in state['policies'].items()}
        for endpoint,mate in ((r,t),(t,r)):
            assert cells(policies[endpoint]['x'])==x|{endpoint}
            assert cells(policies[endpoint]['o'])==o|{mate}
        if xp in (r,t):
            mate=t if xp==r else r
            return self.adopt(mate,policies[xp])
        rr,rc=self.step(policies[r],xp);tr,tc=self.step(policies[t],xp)
        assert rc['mode']==tc['mode']=='pure'
        hs=s.holes(xx,o,self.lines);assert len(hs)<=1 and not hs&{r,t}
        if hs:
            h,=hs;assert rr==tr==h
            return self.counter(xx,o|{h},{r,t},{r:rc,t:tc},h)
        oo=o|{t}
        if s.v.won(oo):return {'kind':'OWIN','reply':t,'x':sorted(xx),'o':sorted(oo)}
        assert r in s.response.finishers(oo,xx)
        policy={'mode':'counter','x':sorted(xx),'o':sorted(oo),'forced_x':r,
                'pending_reply':rr,'certificate':rc['certificate']}
        return self.public(t,policy)


def start(x5,family):return family.start(x5)
def advance(state,xp,family):return family.advance(state,xp)

proof_inputs=s.proof_inputs

class Family(_Engine):
    """Executable guard, available only after its complete byte-bound gate."""
    def __init__(self):
        from .verify import completed_receipt
        completed_receipt()
        super().__init__()
