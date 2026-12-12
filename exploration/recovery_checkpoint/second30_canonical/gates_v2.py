"""The frozen38-gate plan plus the separate completed659 inventory gate."""
if not __debug__:
    raise RuntimeError('Assertions required')
if __package__:
    from . import gates as old
else:
    import gates as old

GATES=[dict(row) for row in old.GATES]+[{
    'id':'inventory659','script':'inventory_closure001/verify.py',
    'arguments':[],'receipt':'inventory_closure001/verified.json',
    'complete_field':'complete_inventory_union','entry_mode':'file','supports_report':True,
    'declared_dependencies':['second30','second94']}]
assert len(GATES)==39 and sum(row['supports_report'] for row in GATES)==38
PRIOR_RESEARCH='exploration/recovered_second_frontier001/winning_attack/inventory_closure001/'
PRIOR_CANONICAL='ordinary-5x5x5/recovered_second_1_123/winning_attack/inventory_closure001/'
