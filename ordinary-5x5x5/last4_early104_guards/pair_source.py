"""Exact finite pure LocalBooks for the two early104 own100 fibers.

A raw H8 selector is either a flat certificate or a complete finite book. Every
book response is an actual legal move and increases both occupied sets. Its
remaining depth is computed from the tree; virtual O wins are never accepted.
"""
if not __debug__:
    raise RuntimeError("Assertions required.")
from collections import Counter
from copy import deepcopy
from math import comb
from pathlib import Path
if __package__:
    from . import domains as d
    from . import runtime
else:
    import domains as d
    import runtime
proof = runtime.proof
HERE = d.HERE
FORMAT = "EARLY104-OWN100-FINITE-PAIR-VERIFIED-V1"
SOURCE_FORMAT = "EARLY104-OWN100-ORIGINALS-AND-FINITE-BOOKS-V1"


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


def count_map(counter):
    return {str(k):v for k,v in sorted(counter.items()) if v}


def parsed_counts(raw,minimum):
    out = indexed(raw)
    assert all(minimum <= k <= 62 and type(v) is int and v > 0 for k,v in out.items())
    return out


def validate_tree_counts(nodes,terminals,start_round,initial_nodes):
    """Each finite node has every legal X insertion, followed by one O move."""
    assert nodes.get(start_round,0) == initial_nodes
    assert all(start_round <= k <= 61 for k in nodes)
    assert all(start_round+1 <= k <= 62 for k in terminals)
    for child_round in range(start_round+1,63):
        expected = (125-2*(child_round-1))*nodes.get(child_round-1,0)
        assert terminals.get(child_round,0)+nodes.get(child_round,0) == expected
    assert not nodes or terminals


class NodeCatalog:
    """Structural binding only; the independent gate proves every flat leaf.

    Occurrence counters count a shared subtree once for each listed incoming
    history. Runtime lookup uses the whole policy payload, not just its board.
    """
    def __init__(self,frame=None):
        self.frame = frame
        self.nodes = {}
        self.depths = {}
        self.node_counts = Counter()
        self.terminal_counts = Counter()

    def register(self,node,x,o):
        x,o = cells(x),cells(o)
        assert isinstance(node,dict) and set(node) == {"x","o","book","unknown"}
        assert node["x"] == sorted(x) and node["o"] == sorted(o) and node["unknown"] == []
        assert len(x) == len(o) and 7 <= len(x) <= 61 and not x&o
        assert not d.status(x,o)["win"]
        entries = indexed(node["book"])
        children = d.BOARD-x-o
        assert set(entries) == children and len(children) == 125-2*len(x)
        depth = 1
        self.node_counts[len(x)] += 1
        for xp,entry in entries.items():
            assert isinstance(entry,list) and len(entry) == 2
            q,child = entry
            assert type(q) is int and q in children-{xp}
            xx,oo = x|{xp},o|{q}
            state = d.status(xx,o)
            assert not state["win"] and (not state["holes"] or state["holes"] == [q])
            if flat(child):
                self.terminal_counts[len(xx)] += 1
            else:
                depth = max(depth,1+self.register(child,xx,oo))
        assert 1 <= depth <= 62-len(x)
        policy = {"mode":"book","remaining":depth,"x":sorted(x),"o":sorted(o),"node":node}
        if self.frame is not None:
            policy["frame"] = self.frame
        key = d.encoded(node)
        assert key not in self.depths or self.depths[key] == depth
        self.depths[key] = depth
        self.nodes[d.encoded(policy)] = policy
        return depth

    def policy(self,node):
        key = d.encoded(node)
        assert key in self.depths
        policy = {"mode":"book","remaining":self.depths[key],
                  "x":list(node["x"]),"o":list(node["o"]),"node":node}
        if self.frame is not None:
            policy["frame"] = self.frame
        self.accept(policy)
        return deepcopy(policy)

    def accept(self,policy):
        key = d.encoded(policy)
        assert key in self.nodes and policy == self.nodes[key]


def proof_inputs(frame,root=None):
    assert frame in d.FRAMES
    root = (Path(root) if root is not None else folder(frame)).resolve()
    root.relative_to(d.ROOT)
    paths = [HERE/name for name in ("domains.py","runtime.py","pair_source.py","pair_verify.py")]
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
        raise RuntimeError("The complete finite fiber source receipt is missing.")
    report = d.read(path)
    assert report["format"] == FORMAT and report["frame"] == frame
    assert report["complete_source"] is True and report["complete_third"] is False
    assert report["H7_parents"] == 112 and report["H8_states"] == 6216
    assert report["ordered_H7_H8_bindings"] == 12432
    assert report["forced_H8"] == 15 and report["quiet_forks_H8"] == 4
    late = indexed(report["late_replies"])
    assert set(late) <= set(range(6216))
    domain = d.frame(frame)
    for i,q in late.items():
        assert type(q) is int and q in d.BOARD-domain["roots"][i]-domain["before"]
        assert i not in domain["forced"] or domain["forced"][i] == q
    nodes = parsed_counts(report["finite_nodes_by_round"],8)
    terminals = parsed_counts(report["pure_terminals_by_round"],8)
    assert terminals.get(8,0) == 6216-len(late)
    validate_tree_counts(nodes,{k:v for k,v in terminals.items() if k > 8},8,len(late))
    ordered = parsed_counts(report["ordered_finite_bindings_by_round"],9)
    expected = {r+1:2*(125-2*r)*n for r,n in nodes.items()}
    assert ordered == expected
    maximum = max(terminals)
    assert report["source_response_depth"] == maximum-7
    assert report["maximum_source_handoff_round"] == maximum
    assert report["all_final_terminals_flat_pure"] is True
    assert report["raw_zero_keys_equal_late_registry"] is True
    assert report["virtual_O_wins_ignored"] is True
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
        assert isinstance(self.rows,list) and 0 <= len(self.rows) <= 6216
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
        self.late_markers,self.late_depths = set(),{}
        self.catalog = NodeCatalog(frame)
        for index,item in self.late.items():
            assert 0 <= index < 6216 and isinstance(item,dict)
            assert set(item) == {"reply","node"}
            x,q = self.roots[index],item["reply"]
            assert type(q) is int and q in d.BOARD-x-self.before
            state = d.status(x,self.before)
            assert not state["win"] and (not state["holes"] or state["holes"] == [q])
            self.late_depths[index] = self.catalog.register(item["node"],x,self.before|{q})
            self.late_markers |= x-self.base
        self.marker_depth = {p:1+max(self.late_depths[i] for i in self.late
                                    if p in self.roots[i]-self.base)
                             for p in self.late_markers}
        self._books = {}

    def summary(self):
        terminals = Counter(self.catalog.terminal_counts)
        terminals[8] += 6216-len(self.late)
        maximum = max(r for r,n in terminals.items() if n)
        return {"late_replies":{str(i):self.late[i]["reply"] for i in sorted(self.late)},
                "finite_nodes_by_round":count_map(self.catalog.node_counts),
                "pure_terminals_by_round":count_map(terminals),
                "source_response_depth":maximum-7,"maximum_source_handoff_round":maximum}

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
            return item["reply"],self.catalog.policy(item["node"])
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
            return {"mode":"dispatch","remaining":self.marker_depth[p],"frame":self.name,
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
        assert len(x) == len(o) and not x&o and not proof.v.won(x)
        assert type(xp) is int and xp in d.BOARD-x-o
        xx = x|{xp}
        assert not proof.v.won(xx)
        mode = policy["mode"]
        if mode == "dispatch":
            assert policy == self.start(x) and type(policy["remaining"]) is int
            assert 2 <= policy["remaining"] <= 62-len(x)
            q,child = self.reply(xx)
            assert child["remaining"] < policy["remaining"]
            return q,child
        if mode == "book":
            assert policy["frame"] == self.name
            if len(x) == 7:
                assert policy == self.start(x) and o == self.before and policy["remaining"] == 1
                q,child = self.reply(xx)
                assert child["mode"] == "pure" and child["remaining"] == 0
                assert policy["node"]["book"][str(xp)] == [q,child["certificate"]]
                proof.v.check_cert(set(xx),set(o|{q}),child["certificate"])
                return q,child
            self.catalog.accept(policy)
            q,entry = deepcopy(policy["node"]["book"][str(xp)])
            assert q in d.BOARD-xx-o
            oo = o|{q}
            if flat(entry):
                proof.v.check_cert(set(xx),set(oo),entry)
                child = {"mode":"pure","remaining":0,"x":sorted(xx),"o":sorted(oo),"certificate":entry}
            else:
                child = self.catalog.policy(entry)
                assert child["x"] == sorted(xx) and child["o"] == sorted(oo)
            assert child["remaining"] < policy["remaining"]
            return q,child
        assert mode == "pure" and policy["remaining"] == 0 and flat(policy["certificate"])
        q,cert = proof.response.defensive_response(xx,o,xp,policy["certificate"])
        if q is None:
            assert cert == "DRAW" and xx|o == d.BOARD and len(xx) == 63 and len(o) == 62
            return None,{"mode":"DRAW","remaining":0,"x":sorted(xx),"o":sorted(o)}
        assert type(q) is int and q in d.BOARD-xx-o and flat(cert)
        proof.v.check_cert(set(xx),set(o|{q}),cert)
        return q,{"mode":"pure","remaining":0,"x":sorted(xx),"o":sorted(o|{q}),"certificate":cert}


class Family(_RawFamily):
    def __init__(self,frame,root=None):
        root = Path(root) if root is not None else folder(frame)
        self.receipt = completed_receipt(frame,root)
        super().__init__(frame,root)
        for key,value in self.summary().items():
            assert self.receipt[key] == value
        assert self.receipt["proof_inputs"] == proof_inputs(frame,root)

    def proof_inputs(self):
        pins = proof_inputs(self.name,self.root)
        path = self.root/"verified.json"
        pins[str(path.relative_to(d.ROOT))] = d.meta(path)
        return dict(sorted(pins.items()))
