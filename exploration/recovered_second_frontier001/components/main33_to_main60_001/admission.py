"""Actual target admission for cross-frame candidate rows.

A rejected public certificate is UNKNOWN. A public-valid current zero that the
unchanged native propagation does not select is a hard disagreement.
"""
if not __debug__:
    raise RuntimeError("Assertions required")

RSS_KIB=240*1024

def live_rss(r):
    rss=r.runtime.current_rss()
    assert type(rss) is int and 0<rss<=RSS_KIB,("RSS ceiling exceeded",rss)
    return rss

def checked_target(row,index,cover,r,*,proposal):
    """Return a checked native ticket, or None for one invalid proposal.

    This function never writes a journal or commits a native token. The caller
    must fsync the exact positive record before nonce commit, inside the
    unchanged protected commit section. On fresh accepted-row replay, proposal
    must be False: no rejection may be converted into UNKNOWN.
    """
    assert type(proposal) is bool
    assert r.normalize(row)==row
    d=r.d
    assert type(index) is int and 0<=index<d.TOTAL
    assert cover.flags[index] in (0,2,3) and cover.get(index)==0
    x=d.decode(index);o=frozenset(row[0]);q,=o-d.BEFORE
    assert len(x)==len(o)==7 and d.BASE<=x and not x&o
    assert q in d.BOARD-x-d.BEFORE
    holes=d.holes(x)
    assert not holes or holes=={q}
    live_rss(r)
    # Only certificate assertions are proposal rejection. RSS assertions,
    # deadline exceptions, MemoryError and all native checks are outside this
    # catch. The frozen public check_cert does not perform memory checks.
    try:
        r.check_certificate(x,o,row[1:])
    except AssertionError:
        live_rss(r)
        if proposal:
            return None
        raise
    live_rss(r)
    ticket=None
    try:
        ticket=cover.probe(row)
        assert ticket["row"]==row and ticket["gain"]>0,(
            "Public-valid current target was not covered by native proposal",index)
        assert ticket["row_sha256"]==r.digest(r.encoded(row))
        # This independently checks the actual first native witness. It is
        # mandatory even if that witness equals the separately checked target.
        cover.check(ticket)
        live_rss(r)
        return ticket
    except BaseException:
        if ticket is not None:
            cover.discard(ticket)
        raise

def committed_target(ticket,index,assigned,cover,retained,r):
    """Call immediately after fsync, nonce commit and retained-row append."""
    assert ticket["public_checked"] is True
    assert type(assigned) is int and assigned==len(retained)
    assert cover.next_token==assigned+1
    assert retained[-1]==ticket["row"]
    assert cover.get(index)==assigned,(
        "Public-valid actual target absent from committed native row",index,assigned)
    live_rss(r)
