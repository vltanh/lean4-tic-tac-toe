"""Candidate-only pure-shadow response and exact occupied-O exchange.

No certificate, selector, finite child or historical validity bit is adopted.
The returned tuple is only a proposal: the caller must freshly check the
actual final certificate before its durable journal/install operation.
This helper performs no I/O and instantiates no Finder.
"""
if not __debug__:
    raise RuntimeError("Assertions required")

CACHE_LIMIT=8192

def new_cache():
    return {"checked":set(),"rejected":set()}

def bump(stats,name):
    stats[name]=stats.get(name,0)+1

def remember(cache,kind,key):
    values=cache[kind]
    if len(values)>=CACHE_LIMIT:
        values.clear()
    values.add(key)

def propose(r,g,shadow_x,shadow_o,certificate,arrivals,actual_x,actual_before,cache,stats):
    """Propose an H8/H9 reply from one or two legal pure insertions.

    Start at H7 or H8 after its O move, insert one or two missing X marks,
    and require exact equality of the resulting O set with actual_before
    plus one free reply. No virtual OWIN shortcut is allowed.
    """
    sx,so=g.cells(shadow_x),g.cells(shadow_o)
    target,before=g.cells(actual_x),g.cells(actual_before)
    assert len(sx)==len(so) and len(sx) in (7,8)
    assert len(target) in (8,9) and len(before)==len(target)-1
    assert g.BASE<=sx and g.BEFORE<=so and g.BEFORE<=before
    assert sx<target and not sx&so and not target&before
    assert not g.won(sx) and not g.won(target)
    assert isinstance(arrivals,(tuple,list)) and len(arrivals) in (1,2)
    assert all(type(p) is int and p in g.BOARD for p in arrivals)
    assert len(set(arrivals))==len(arrivals) and set(arrivals)==target-sx
    assert len(sx)+len(arrivals)==len(target)
    assert r.flat(certificate)
    cert=[certificate[0],list(certificate[1])]
    assert set(cache)=={"checked","rejected"} and all(isinstance(v,set) for v in cache.values())
    if so&target:
        bump(stats,"virtual_X_collision_rejections")
        return None
    key=r.encoded([sorted(sx),sorted(so),cert])
    if key in cache["rejected"]:
        bump(stats,"cached_invalid_shadow_rejections")
        return None
    if key not in cache["checked"]:
        try:
            if len(sx)==7:
                r.check_certificate(sx,so,cert)
            else:
                r.v.check_cert(set(sx),set(so),cert)
        except AssertionError:
            remember(cache,"rejected",key)
            bump(stats,"rejected_shadow_certificates")
            return None
        remember(cache,"checked",key)
        bump(stats,"fresh_shadow_checks")
    else:
        bump(stats,"cached_same_board_shadow_checks")
    x,o=sx,so
    virtual_replies=[]
    for offset,xp in enumerate(arrivals):
        assert xp in g.BOARD-x-o
        xx=x|{xp}
        assert not g.won(xx)
        q,nxt=r.proof.response.defensive_response(set(xx),set(o),xp,cert)
        bump(stats,"shadow_response_calls")
        assert type(q) is int and q in g.BOARD-xx-o and r.flat(nxt)
        if q in target:
            bump(stats,"virtual_X_collision_rejections")
            return None
        oo=o|{q}
        assert len(xx)==len(oo) and not xx&oo
        hs=g.holes(xx,o)
        assert len(hs)<=1 and (not hs or hs=={q})
        cert=[nxt[0],list(nxt[1])]
        virtual_replies.append(q)
        if offset+1<len(arrivals):
            r.v.check_cert(set(xx),set(oo),cert)
            bump(stats,"fresh_intermediate_shadow_checks")
        x,o=xx,oo
    assert x==target and len(o)==len(target)
    if not before<=o:
        bump(stats,"exact_O_set_rejections")
        return None
    extra=o-before
    assert len(extra)==1
    q=next(iter(extra))
    assert type(q) is int and q in g.BOARD-target-before
    assert o==before|{q}
    hs=g.holes(target,before)
    assert len(hs)<=1 and (not hs or hs=={q})
    return q,cert,{
        "kind":"checked_pure_shadow_exact_O_exchange",
        "shadow_x":sorted(sx),"shadow_o":sorted(so),
        "shadow_certificate_sha256":r.digest(r.encoded([certificate[0],list(certificate[1])])),
        "inserted_X_order":list(arrivals),"virtual_replies":virtual_replies,
        "final_virtual_o":sorted(o),"actual_before_o":sorted(before),
        "actual_final_certificate_checked_by_caller":False}
