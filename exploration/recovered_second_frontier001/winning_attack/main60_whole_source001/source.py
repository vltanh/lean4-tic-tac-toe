"""Opaque replies for the complete fixed main60 H7 frame."""
if not __debug__:
    raise RuntimeError("Assertions required")
from dataclasses import dataclass
import hashlib
from pathlib import Path
import sys
if __package__:
    from . import common as b
    from . import policy as p
else:
    import common as b
    import policy as p
d=b.d
BASE=d.BASE
BEFORE=d.BEFORE

@dataclass(frozen=True)
class _State:
    owner: object
    x: frozenset
    o: frozenset
    remaining: int
    policy: object

class Family:
    def __init__(self,root=None):
        self._open(root,require_completed=True)

    @classmethod
    def _for_verifier(cls,root):
        self=cls.__new__(cls)
        self._open(root,require_completed=False)
        return self

    def _open(self,root,require_completed):
        default=None
        if root is None:
            default=b.load(b.HERE/"complete.json")
            assert default["format"]=="MAIN60-WHOLE-DEFAULT-V1"
            self.root=b.relative(default["root"])
        else:self.root=Path(root)
        assert self.root.resolve()==self.root and self.root.is_relative_to(b.HERE/"runs")
        self._closed=False;self._owner=object();self._stream=None;self._runtime=None
        self._spec=b.authority();self._plan=b.premises(self._spec)
        self._pins=b.prepared_inputs(self._spec,self._plan)
        for name in b.DATA:
            path=self.root/name
            self._pins[str(path.relative_to(b.ROOT))]=b.meta(path)
        index=b.load(self.root/"index.json",8<<20)
        assert index["format"]=="MAIN60-WHOLE-INDEX-V1"
        assert index["candidate_only"] is True and index["complete_source"] is False
        assert index["base_x"]==sorted(BASE) and index["before_o6"]==sorted(BEFORE)
        assert index["root_count"]==p.FINITE_ROOTS and index["expected"]==p.FINITE_EXPECTED
        assert index["policies"]==b.meta(self.root/"policies.jsonl")
        indices=index["root_indices"]
        assert indices==b.finite_indices(self._plan)
        rows=index["entries"];assert isinstance(rows,list) and len(rows)==p.FINITE_ROOTS
        self._entries={};end=0
        for row,i in zip(rows,indices):
            assert set(row)=={"index","provider","bytes","sha256","reply","remaining","statistics","offset"}
            assert row["index"]==i
            assert type(row["offset"]) is int and row["offset"]==end
            assert type(row["bytes"]) is int and 0<row["bytes"]<=1<<20
            assert isinstance(row["sha256"],str) and len(row["sha256"])==64
            assert type(row["reply"]) is int and row["reply"] in d.BOARD
            assert type(row["remaining"]) is int and row["remaining"] in (1,2)
            assert row["statistics"]["max_remaining"]==row["remaining"]
            assert row["statistics"]["roots"]==1 and row["statistics"]["root_child_bindings"]==111
            self._entries[i]=row;end+=row["bytes"]
        assert end==index["policies"]["bytes"]
        raw=b.load(self.root/"source.json",8<<20)
        assert set(raw)=={"format","frame","supports"}
        assert raw["format"]=="MAIN60-WHOLE-DIRECT-V1" and raw["frame"]==d.frame()
        self._rows=[p.normalize(row) for row in raw["supports"]]
        assert len(self._rows)==len({b.encoded(row) for row in self._rows})
        self._replies=[next(iter(frozenset(row[0])-BEFORE)) for row in self._rows]
        self._tokens=b.binary(self.root/"source.coverage")
        self._flags=d.flags()
        used=set();direct=0
        for i,token in enumerate(self._tokens):
            assert 0<=token<=len(self._rows)
            assert bool(token)+int(i in self._entries)==int(self._flags[i]!=1)
            if token:used.add(token);direct+=1
        assert used==set(range(1,len(self._rows)+1)) and direct==p.DIRECT_ROOTS
        self._receipt=None
        if require_completed:
            receipt=b.load(self.root/"verified.json",16<<20)
            assert receipt["format"]=="MAIN60-WHOLE-COMPLETE-V1"
            assert receipt["complete_source"] is True and receipt["local_H7_only"] is True
            assert receipt["base_x"]==sorted(BASE) and receipt["before_o6"]==sorted(BEFORE)
            assert receipt["raw_positions"]==d.TOTAL and receipt["nonwinning_positions"]==d.NONWINNING
            assert receipt["direct_positions"]==p.DIRECT_ROOTS and receipt["finite_positions"]==p.FINITE_ROOTS
            assert receipt["finite_statistics"]==p.FINITE_EXPECTED
            assert receipt["runtime_interface_callbacks_checked"]==p.FINITE_EXPECTED["callbacks"]
            assert receipt["runtime_terminal_occurrences_checked"]==p.FINITE_EXPECTED["terminals"]
            assert receipt["excluded_X_win_indices"]==sorted(d.WINS)
            assert receipt["runtime_safe_replies"]==d.NONWINNING
            assert receipt["runtime_X_win_rejections"]==len(d.WINS)
            assert receipt["forced_initial_replies_checked"]==d.COUNTS[2]
            assert receipt["fork_positions_included"]==d.COUNTS[3]
            assert receipt["max_reply_remaining"]==2
            for key in b.COMPLETION_FLAGS:
                assert receipt[key] is True,key
            assert receipt["ordinary_opening_complete"] is False
            assert receipt["concrete_Lean_instance"] is False
            expected=b.receipt_inputs(self._spec,self._plan,self.root)
            assert receipt["proof_inputs"]==expected
            self._pins=expected
            self._pins[str((self.root/"verified.json").relative_to(b.ROOT))]=b.meta(self.root/"verified.json")
            self._receipt=receipt
        if default is not None:
            assert require_completed
            assert default["authority"]==b.meta(b.HERE/"authority.json")
            assert default["verified"]==b.meta(self.root/"verified.json")
            self._pins[str((b.HERE/"complete.json").relative_to(b.ROOT))]=b.meta(b.HERE/"complete.json")
        self.pin_check()
        self._stream=(self.root/"policies.jsonl").open("rb")

    def _row(self,index):
        assert not self._closed and index in self._entries
        item=self._entries[index]
        self._stream.seek(item["offset"]);raw=self._stream.read(item["bytes"])
        assert b.raw_meta(raw)==b.part(item)
        row=b.read(raw);assert b.encoded(row)==raw
        assert set(row)=={"index","reply","node"} and row["index"]==index and row["reply"]==item["reply"]
        return row,item

    def _state(self,x,o,policy,remaining):
        x,o=d.cells(x),d.cells(o)
        assert not x&o and len(x)==len(o) and not d.won(x)
        if isinstance(policy,dict):
            assert type(remaining) is int and remaining in (1,2)
            assert set(policy)=={"x","o","book","unknown"} and policy["unknown"]==[]
            assert policy["x"]==sorted(x) and policy["o"]==sorted(o)
            assert set(policy["book"])=={str(v) for v in d.BOARD-x-o}
        else:
            p.flat(policy);remaining=0
        return _State(self._owner,x,o,remaining,policy)

    def reply(self,x7):
        assert not self._closed
        x=d.cells(x7);index=d.index_of(x)
        assert self._flags[index]!=1,"A prior X win is outside this local source"
        token=self._tokens[index]
        if token:
            oo,axis,masks=self._rows[token-1];q=self._replies[token-1]
            assert q in d.BOARD-x-BEFORE
            # Flags are independently reconstructed and every actual binding is gated.
            state=_State(self._owner,x,BEFORE|{q},0,[axis,list(masks)])
        else:
            row,item=self._row(index);q=row["reply"]
            assert p.safe_reply(x,BEFORE,q)
            state=self._state(x,BEFORE|{q},row["node"],item["remaining"])
        if self._flags[index]==2:
            assert d.holes(x,BEFORE)=={q}
        return q,state

    def _public(self):
        assert not self._closed
        if self._runtime is None:
            sys.dont_write_bytecode=True
            sys.path[:0]=[str(b.CASE),str(b.CASE/"strategy_extensions")]
            from last4_early104_guards import runtime
            assert set(map(frozenset,runtime.proof.v.LINES))==set(d.LINES)
            assert Path(runtime.__file__).resolve()==b.CASE/"last4_early104_guards/runtime.py"
            self._runtime=runtime
            b.loaded_bound(self._pins)
        return self._runtime

    def step(self,state,xp):
        assert not self._closed and isinstance(state,_State) and state.owner is self._owner
        assert type(xp) is int and xp in d.BOARD-state.x-state.o
        xx=state.x|{xp};assert not d.won(xx)
        if isinstance(state.policy,dict):
            assert state.remaining in (1,2)
            q,child=state.policy["book"][str(xp)]
            assert p.safe_reply(xx,state.o,q)
            result=self._state(xx,state.o|{q},child,state.remaining-1)
            assert result.remaining<state.remaining
            return q,result
        assert state.remaining==0;p.flat(state.policy)
        runtime=self._public()
        q,child=runtime.proof.response.defensive_response(set(xx),set(state.o),xp,state.policy)
        if q is None:
            assert child=="DRAW" and xx|state.o==d.BOARD
            assert len(xx)==63 and len(state.o)==62
            return None,"DRAW"
        assert type(q) is int and q in d.BOARD-xx-state.o
        return q,self._state(xx,state.o|{q},child,0)

    def completed_receipt(self):
        assert not self._closed and self._receipt is not None,"Completed source receipt required"
        self.pin_check()
        return b.read(b.encoded(self._receipt))

    def proof_inputs(self):
        assert not self._closed and self._receipt is not None,"Completed source receipt required"
        self.pin_check()
        return {name:dict(pin) for name,pin in sorted(self._pins.items())}

    def pin_check(self):
        assert not self._closed
        b.recheck(self._pins)

    def close(self):
        if not self._closed:
            if self._stream is not None:self._stream.close()
            self._closed=True
            for name in ("_tokens","_flags","_rows","_replies","_entries","_stream","_runtime"):
                setattr(self,name,None)

def completed_receipt(root=None):
    family=Family(root)
    try:return family.completed_receipt()
    finally:family.close()

def proof_inputs(root=None):
    family=Family(root)
    try:return family.proof_inputs()
    finally:family.close()
