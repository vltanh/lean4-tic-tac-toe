"""Complete finite pure LocalBooks for the four H7 fibers.

Exact H8 selectors are either freshly proved flat defenses or forced replies
with complete 109-child flat H9 books. Virtual O wins never terminate a source.
"""
if not __debug__:
    raise RuntimeError("Assertions required.")
from copy import deepcopy
from math import comb
from pathlib import Path
if __package__:
    from . import domains as d
    from . import runtime as runtime
else:
    import domains as d
    import runtime as runtime
proof = runtime.proof
HERE = d.HERE
FORMAT = "EARLY104-OWN100-PAIR-VERIFIED-V1"
SOURCE_FORMAT = "EARLY104-OWN100-ORIGINALS-AND-H9-BOOKS-V1"

def folder(frame):
    assert frame in d.FRAMES
    return HERE/("ghost"+frame.rsplit("_",1)[1])/"own100"

def flat(certificate):
    return (isinstance(certificate,list) and len(certificate) == 2
            and type(certificate[0]) is int and certificate[0] in range(3)
            and isinstance(certificate[1],list) and len(certificate[1]) == 5
            and all(type(m) is int and 0 <= m < 1<<25 for m in certificate[1]))

def cells(raw):
    assert isinstance(raw,(list,tuple,set,frozenset))
    assert all(type(p) is int and p in d.BOARD for p in raw)
    answer = frozenset(raw)
    assert len(answer) == len(raw)
    return answer

def indexed(raw):
    assert isinstance(raw,dict)
    result = {}
    for key,value in raw.items():
        assert isinstance(key,str)
        index = int(key)
        assert str(index) == key and index >= 0 and index not in result
        result[index] = value
    return result

def proof_inputs(frame,root=None):
    assert frame in d.FRAMES
    root = (Path(root) if root is not None else folder(frame)).resolve()
    root.relative_to(d.ROOT)
    paths = [HERE/name for name in
             ("domains.py","runtime.py","pair_source.py","pair_verify.py")]
    paths += [root/"source.json",d.CASE/"early81_guard/proof.py"]
    paths += [d.CASE/name for name in proof.SHARED]
    for path in tuple(paths):
        for parent in path.parents:
            if parent == d.ROOT:
                break
            initializer = parent/"__init__.py"
            if initializer.is_file():
                paths.append(initializer)
    return {str(p.relative_to(d.ROOT)):d.meta(p) for p in sorted(set(paths))}

def completed_receipt(frame,root=None):
    root = (Path(root) if root is not None else folder(frame)).resolve()
    path = root/"verified.json"
    if not path.is_file():
        raise RuntimeError("The complete mixed fiber source receipt is missing.")
    report = d.read(path)
    assert report["format"] == FORMAT and report["frame"] == frame
    assert report["complete_source"] is True and report["complete_third"] is False
    assert report["H7_parents"] == 112 and report["H8_states"] == 6216
    assert report["ordered_H7_H8_bindings"] == 12432
    assert report["forced_H8"] == 15 and report["quiet_forks_H8"] == 4
    late = report["complete_H9_books"]
    assert type(late) is int and 0 <= late <= d.FRAMES[frame][2]
    assert report["fresh_actual_H8_certificates"] == 6216-late
    assert report["fresh_actual_H9_certificates"] == 109*late
    assert report["ordered_H8_H9_bindings"] == 218*late
    assert report["all_final_terminals_flat_pure"] is True
    assert report["source_response_depth"] == (2 if late else 1)
    assert report["maximum_source_handoff_round"] == (9 if late else 8)
    assert report["raw_zero_keys_equal_late_registry"] is True
    assert report["proof_inputs"] == proof_inputs(frame,root)
    return report

class _RawFamily:
    """Strict normalized loader for the independent fresh source gate only."""
    def __init__(self,frame,root):
        assert frame in d.FRAMES
        self.name,self.root = frame,Path(root).resolve()
        path = self.root/"source.json"
        assert path.stat().st_size <= 16<<20
        data = d.read(path)
        assert set(data) == {"format","candidate_only","frame","base_x6","before_o7",
                             "variables","supports","coverage","late"}
        assert data["format"] == SOURCE_FORMAT and data["candidate_only"] is True
        assert data["frame"] == frame
        self.domain = d.frame(frame)
        self.base,self.before = self.domain["base"],self.domain["before"]
        self.variables,self.roots = self.domain["variables"],self.domain["roots"]
        assert data["base_x6"] == sorted(self.base) and data["before_o7"] == sorted(self.before)
        assert data["variables"] == list(self.variables)
        self.rows,self.coverage = data["supports"],data["coverage"]
        assert isinstance(self.rows,list) and 1 <= len(self.rows) <= 6216
        assert isinstance(self.coverage,list) and len(self.coverage) == 6216
        assert all(type(t) is int and 0 <= t <= len(self.rows) for t in self.coverage)
        assert set(self.coverage)-{0} == set(range(1,len(self.rows)+1))
        assert len({d.encoded(row) for row in self.rows}) == len(self.rows)
        for row in self.rows:
            assert isinstance(row,list) and len(row) == 3
            raw_o,axis,masks = row
            o = cells(raw_o)
            assert raw_o == sorted(o) and len(o) == 8 and self.before < o
            assert not o & self.base and flat([axis,masks])
        self.late = indexed(data["late"])
        assert set(self.late) == {i for i,t in enumerate(self.coverage) if not t}
        assert set(self.late) <= set(self.domain["forced"])
        self.late_markers = set()
        for index,item in self.late.items():
            assert 0 <= index < 6216 and isinstance(item,dict)
            assert set(item) == {"reply","node"}
            x,q = self.roots[index],item["reply"]
            assert type(q) is int and q in d.BOARD-x-self.before
            assert self.domain["forced"][index] == q
            assert d.status(x,self.before)["holes"] == [q]
            o = self.before|{q}
            node = item["node"]
            assert isinstance(node,dict) and set(node) == {"x","o","book","unknown"}
            assert node["x"] == sorted(x) and node["o"] == sorted(o) and node["unknown"] == []
            entries = indexed(node["book"])
            children = d.BOARD-x-o
            assert set(entries) == children and len(children) == 109
            for xp,entry in entries.items():
                assert isinstance(entry,list) and len(entry) == 2
                r,cert = entry
                assert type(r) is int and r in children-{xp} and flat(cert)
                assert not proof.v.won(x|{xp})
            self.late_markers |= x-self.base
        self._books = {}

    def index(self,x8):
        x = cells(x8)
        assert len(x) == 8 and self.base <= x and not x & self.before
        i,j = sorted(self.variables.index(p) for p in x-self.base)
        index = i+comb(j,2)
        assert self.roots[index] == x
        return index

    def reply(self,x8):
        index = self.index(x8)
        x = self.roots[index]
        token = self.coverage[index]
        if not token:
            item = self.late[index]
            q = item["reply"]
            return q,{"mode":"book","remaining":1,"frame":self.name,
                      "x":sorted(x),"o":sorted(self.before|{q}),
                      "node":deepcopy(item["node"])}
        raw_o,axis,masks = self.rows[token-1]
        o = frozenset(raw_o)
        q, = o-self.before
        assert q in d.BOARD-x-self.before
        holes = d.status(x,self.before)["holes"]
        assert not holes or holes == [q]
        return q,{"mode":"pure","remaining":0,"x":sorted(x),"o":sorted(o),
                  "certificate":[axis,list(masks)]}

    def start(self,x7):
        x = cells(x7)
        assert len(x) == 7 and self.base <= x and not x & self.before
        p, = x-self.base
        assert p in self.variables
        if p in self.late_markers:
            return {"mode":"dispatch","remaining":2,"frame":self.name,
                    "x":sorted(x),"o":sorted(self.before)}
        if p not in self._books:
            book = {}
            for xp in sorted(d.BOARD-x-self.before):
                q,child = self.reply(x|{xp})
                assert child["mode"] == "pure" and child["remaining"] == 0
                book[str(xp)] = [q,child["certificate"]]
            assert len(book) == 111
            self._books[p] = {"x":sorted(x),"o":sorted(self.before),"book":book,"unknown":[]}
        return {"mode":"book","remaining":1,"frame":self.name,"x":sorted(x),
                "o":sorted(self.before),"node":deepcopy(self._books[p])}

    def step(self,policy,xp):
        x,o = cells(policy["x"]),cells(policy["o"])
        assert len(x) == len(o) and not x & o and not proof.v.won(x)
        assert type(xp) is int and xp in d.BOARD-x-o
        xx = x|{xp}
        assert not proof.v.won(xx)
        mode = policy["mode"]
        if mode == "dispatch":
            assert policy == self.start(x) and policy["remaining"] == 2
            return self.reply(xx)
        if mode == "book":
            assert policy["remaining"] == 1 and policy["frame"] == self.name
            if len(x) == 7:
                assert policy == self.start(x) and o == self.before
                q,child = self.reply(xx)
                assert child["mode"] == "pure" and child["remaining"] == 0
                assert policy["node"]["book"][str(xp)] == [q,child["certificate"]]
                proof.v.check_cert(set(xx),set(o|{q}),child["certificate"])
                return q,child
            assert len(x) == 8
            index = self.index(x)
            assert index in self.late and not self.coverage[index]
            _,expected = self.reply(x)
            assert policy == expected
            q,cert = deepcopy(policy["node"]["book"][str(xp)])
            assert q in d.BOARD-xx-o and flat(cert)
            proof.v.check_cert(set(xx),set(o|{q}),cert)
            return q,{"mode":"pure","remaining":0,"x":sorted(xx),"o":sorted(o|{q}),
                      "certificate":cert}
        assert mode == "pure" and policy["remaining"] == 0 and flat(policy["certificate"])
        q,cert = proof.response.defensive_response(xx,o,xp,policy["certificate"])
        if q is None:
            assert cert == "DRAW" and xx|o == d.BOARD and len(xx) == 63 and len(o) == 62
            return None,{"mode":"DRAW","remaining":0,"x":sorted(xx),"o":sorted(o)}
        assert type(q) is int and q in d.BOARD-xx-o and flat(cert)
        proof.v.check_cert(set(xx),set(o|{q}),cert)
        return q,{"mode":"pure","remaining":0,"x":sorted(xx),"o":sorted(o|{q}),
                  "certificate":cert}

class Family(_RawFamily):
    def __init__(self,frame,root=None):
        root = Path(root) if root is not None else folder(frame)
        self.receipt = completed_receipt(frame,root)
        super().__init__(frame,root)
        assert self.receipt["proof_inputs"] == proof_inputs(frame,root)

    def proof_inputs(self):
        pins = proof_inputs(self.name,self.root)
        path = self.root/"verified.json"
        pins[str(path.relative_to(d.ROOT))] = d.meta(path)
        return dict(sorted(pins.items()))

