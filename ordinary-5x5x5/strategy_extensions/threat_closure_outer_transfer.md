# Outer completion transfer: a valid source always exists, but repair remains

For an outer endpoint u in `{0,124}`, consider the frame

```
fixed X: {1,120,u}
O7:      {4,33,62,91} union ({0,31,93,124} minus {u}).
```

There is a useful complete **source-input selection lemma**: from every
nonwinning X8 in this frame, swapping u with either93 or31 gives an input
to an already complete normal source theorem. The choice is constructive
and needs no search over the five arbitrary X marks.

This does **not** yet defend the actual outer frame. The color exchange
opens five carriers through u while blocking four carriers through the
chosen inner marker. Their defenses still need repair. A small exact
example below shows why an arbitrary source certificate cannot be repaired
while all its untouched components are retained.

## 1. A two-source selector avoids every source exclusion

Try the color exchange `X u / O93 -> X93 / O u` first. It produces

```
fixed X: {1,93,120}
O7:      {0,4,31,33,62,91,124}.
```

If the resulting X8 is nonwinning, it is in the complete
[normal universal family](../normal_universal/README.md). That theorem
covers every nonwinning input with this base, including positions with a
current four.

Suppose instead that the ghost93 creates a winning line R. The actual
outer X8 was nonwinning, so R must contain93. Every live line in this
normal frame contains at most one fixed anchor. Therefore all four other
points of R are among the five extra X marks, leaving only one extra
mark outside R. The winning93-ray is unique: two such rays would need
eight distinct extra marks.

In this case exchange u with31 instead. The resulting frame is

```
fixed X: {1,31,120}
O7:      {0,4,33,62,91,93,124}.
```

Now R is O-blocked at93. Every remaining live line meets its three fixed
anchors at most once, meets R at most once, and can contain the single
extra mark outside R. It consequently has at most three X marks. This
input is in the complete [inner companion source](threat_closure_inner_body.md),
with neither a current win nor a double four.

There are only four live93-rays. For either outer endpoint, a fallback
input is exactly its three fixed anchors, all four other cells of one
such ray, and one of111 remaining cells. These four families are
disjoint, giving **444 fallback positions per outer endpoint**. The gate
checks all888 narrow fallback positions and the incidence argument that
makes this list exhaustive. The large normal source proofs remain prior
dependencies and are not replayed here.

The exchange preserves the entire occupied set. Thus a returned virtual
reply and its reserved supports are still free in the actual position.
Every carrier live in both frames retains the same defensive target.
This identifies the local repair obligation precisely; it does not prove
that the new outer carriers can be added to those supports.

### Why always choosing31 would be invalid

The outer X7 set

```
{0,1,2,6,56,81,120}
```

passes the current-four and next-double-four screen. Replacing0 with31
creates a current four on `{6,31,56,81,106}`. A fixed color exchange
therefore cannot silently assume the completed inner-source hypotheses.
The two-source selector above is applied after X8 and avoids this gap.

## 2. Deleting the joining line does not give a hypergraph isomorphism

The additional two-anchor line is

```
u=0:   {0,30,60,90,120}
u=124: {120,121,122,123,124}.
```

Deleting that line leaves64 carriers in either outer frame, the same
count as an inner frame. In all four cases there are115 free cells.
However, the free-cell degrees in the residual target hypergraph differ:

| Frame | Degree2 cells | Degree3 cells | Degree4 cells |
|---|---:|---:|---:|
|Inner31|43|64|8|
|Inner93|43|64|8|
|Outer0 with joining line removed|47|56|12|
|Outer124 with joining line removed|49|52|14|

Vertex degrees are invariant under hypergraph isomorphism. Thus no
arbitrary bijective relabeling of the free cells identifies these
residual games, even after deleting the joining line. This does not rule
out a weaker simulation or a changed component construction.

## 3. An exact limitation of repairing only the affected components

Use the checked inner source certificate at

```
X8 = {1,3,6,11,16,31,92,120}
O8 = {0,4,21,33,62,91,93,124}.
```

Its O8 reply21 is forced by `{1,6,11,16,21}`. The literal allocation is
the transported second fixture in `threat_closure_inner_body.py`; the
gate freshly reconstructs its local games and crossing pairs.

Exchange0 and31 to obtain the actual outer position

```
X8 = {0,1,3,6,11,16,92,120}
O8 = {4,21,31,33,62,91,93,124}.
```

Reply21 is still forced. In both frames, the X7 predecessor obtained by
removing16 passes the tactical screen. Thus neither source admissibility
nor a differently chosen forced reply explains this obstruction.

Four previously live carriers through31 become O-blocked. Release every
whole component containing a target on any of those carriers. This is
more generous than merely deleting the four targets: three complete
components are released, including their other targets. The untouched
components still reserve84 cells.

The five newly live0-carriers then have these available cells outside the
retained supports and actual occupied sets:

| New carrier | Available cells |
|---|---|
|`{0,5,10,15,20}`|None|
|`{0,6,12,18,24}`|None|
|`{0,25,50,75,100}`|`{25}`|
|`{0,26,52,78,104}`|`{26}`|
|`{0,30,60,90,120}`|None|

None has the two available cells needed for a new Maker-first defensive
target. Consequently one cannot append new disjoint defensive targets or
pairs while retaining these other original component targets and their
reserved cells. This statement concerns only that fixed-reservation form
of repair.

This is a counterexample to that restricted conversion rule for this
valid source certificate. It does **not** rule out adding new protected
targets inside retained components, changing their local policies,
reallocating more cells, or choosing another source allocation. It is not
a proof that broader repairs fail or that X wins the outer game. Those
possibilities need their own checked local argument; the complete source
theorem alone supplies no guarantee about them.

## Reproduction and scope

Run from the repository root:

```bash
python3 -B ordinary-5x5x5/strategy_extensions/threat_closure_outer_transfer.py
```

The [checker](threat_closure_outer_transfer.py) verifies the four-ray
selection proof and all888 fallback inputs, the exact five-new/four-blocked
carrier counts, the fixed-swap witness, the residual degree invariants,
and the fresh source certificate with its deficient free-cell sets. It
uses no optimizer, general game search, or large source enumeration.

`select_virtual(x8, endpoint)` returns the selected virtual and canonical
source inputs. Its result explicitly records that no actual outer
defense has been proved. The missing five-carrier repair remains an
ordinary-source obligation.
