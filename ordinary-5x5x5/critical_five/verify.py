"""Replay the complete ordinary defense at the critical five-round position."""
import gzip
import json
from pathlib import Path
import sys

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT))
from three_round import verify as replay


def verify():
    if not __debug__:
        raise RuntimeError('Run the independent verifier with assertions enabled.')
    with gzip.open(Path(__file__).with_name('strategy.json.gz'),'rt',encoding='utf-8') as f:
        data=json.load(f,object_pairs_hook=replay.unique_object)
    expected=({31,34,52,120,124},{0,4,33,62,91})
    replay.verify_node(data,expected)
    direct=sum(not isinstance(row[1],dict) for row in data['book'].values())
    assert len(data['book'])==115 and direct==78
    assert (replay.nodes,replay.terminals,replay.max_round)==(38,4259,7)
    print('Verified all 115 sixth X moves: 78 immediate defenses and 37 complete seventh-move books.')
    print('Checked',replay.nodes,'positions and',replay.terminals,'terminal replies; maximum round',replay.max_round)


if __name__=='__main__':
    verify()
