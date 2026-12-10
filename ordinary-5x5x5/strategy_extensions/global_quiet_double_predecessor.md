# Uniform endpoint predecessor: eight ordinary source families still required

This is a conditional reduction for every legal fourth move in

\[
X_4=\{1,4,120,a\},\qquad O_3=\{33,62,91\}.
\]

There are 119 such positions. The reduction supplies a legal ordinary
controller that creates a counter pair by O6. If complete ordinary nonloss
policies are supplied for the eight source families below, its adapter
reaches one of those policies, or a real O win, by O9. Literal permanent
Maker–Breaker policies are also accepted through a separate adapter.
**The source defenses are not supplied.** Four-free and fork-free positions
are necessary source conditions, not a proof of nonloss.

The source families contain 29,289 positions in total. This replaces a
separate continuation construction for every value of a with eight fixed
occupied-set frames, each having only two variable X marks. No additional
source family is needed for delayed forced blocks.

## Two disjoint forks

Let B={1,4,120}, and let

\[
R=\{0,1,2,3,4\},\qquad L_0=\{0,30,60,90,120\}.
\]

The only O3-live line containing two B marks is R. The only O3-live line
through 120 meeting R outside B is L0.

For each pivot p in {41,43}, consider the two complete winning lines
through {p,33} and {p,91}. Their seven-cell supports, excluding the old O
marks 33 and 91, are disjoint. Both supports avoid B, R and L0. Within a
fork, no winning line joins the two arms away from their common pivot.

| Pivot | Arm through 33 | Arm through 91 |
|---:|---|---|
|41|{29,33,37,41,45}|{16,41,66,91,116}|
|43|{28,33,38,43,48}|{19,43,67,91,115}|

Use pivot 41 unless a lies in its support; then use pivot 43. Thus O4 is
always legal, and the chosen entire support avoids X4. Exactly 112 values
of a use the first pivot and seven use the second.

After X5=b, the only possible four is on R, requiring a and b to be two
of {0,2,3}. There are six ordered histories of this form. O5 blocks its
remaining cell h. Otherwise O can create the counter immediately.

## A completely clean arm exists

In the direct case, every live triple outside R must contain both a and b:
each such line contains at most one B mark. There is therefore at most one
triple outside R. The chosen fork is disjoint from R.

If b lies in a fork arm, the other arm is unhit. Any new exterior triple
contains b and cannot join the two arms, so it cannot touch the other arm.
If b lies outside the fork, both arms are unhit, and the sole exterior
triple can meet at most one arm. In either case there is an unhit arm
avoiding every live triple.

In the delayed case, four X marks lie on the now-blocked R, and 120 is the
only other X mark before X6=c. Every surviving triple must contain 120 and
c, so there is at most one. The same argument selects a completely clean
arm after c.

On that arm, the old O mark and pivot occupy its inner positions. Put the
next O mark at its midpoint. The two outer endpoints form the counter
pair. Both virtual endpoint assignments are four-free because the arm
avoids every current triple.

## The eight direct source frames

A frame is indexed by pivot p, old O mark t in {33,91}, and ghost X
endpoint u of the selected arm. Let m be its midpoint and v its other
outer endpoint. The source is

\[
X_6=B\cup\{u\}\cup T,\qquad
O_6=\{33,62,91,p,m,v\},\qquad |T|=2.
\]

The 115-cell variable universe excludes these fixed X and O marks.
For pivot 41, require that T is not entirely inside the first fork support.
For pivot 43, require that T meets the first fork support. These are the
unordered forms of the initial pivot choice. Exclude every source with a
current four. No source has an already completed X line.

| Pivot | Old O | Ghost X endpoint | Source positions |
|---:|---:|---:|---:|
|41|33|29|6,546|
|41|33|45|6,546|
|41|91|16|6,543|
|41|91|116|6,546|
|43|33|28|777|
|43|33|48|777|
|43|91|19|777|
|43|91|115|777|

The first four unfiltered domains have 6,552 positions: all C(115,2)
pairs except the three pairs lying entirely in the unused arm. A source
four uses both variable marks and two fixed marks, so its excluded roots
come directly from its carrier. The fallback domains have
C(115,2)−C(108,2)=777 positions and contain no current fours.

## Every four-free source is also fork-free

Write the three non-B X marks as {a,b,u}. Every live triple except R uses
at least two of these three marks. Thus any two such triples share an
X-owned cell; their unique intersection cannot be a free fork site.

If R is a triple, exactly one of a,b lies on it, because u is outside R
and current fours are excluded. A second triple meeting R at a free cell
cannot use either B mark already on R. If it contains no B mark, it uses
all three extra marks and meets R at the owned extra mark. The only
remaining possibility uses 120 and the two extra marks outside R. Its
carrier would have to be L0. But u is outside L0. This excludes the last
possible fork.

This is an incidence argument for the whole source domains, rather than
a test of a few representative positions. It does not imply that the
sources have permanent defenses.

## A delayed block needs the same sources

Suppose X5=b created the four on R and O5=h blocked it. After X6=c, the
controller creates the counter on its selected arm. Its virtual completion
has seven X and seven O marks. Delete b and h from that virtual position.
The remaining six-X/six-O position belongs to one of the four primary
source frames above.

A permanent Maker–Breaker policy at that source must answer the replayed
X move b by h, because it recreates the four on R. This returns the policy
to exactly the delayed virtual occupied sets. The replay ignores virtual
O wins, as required by the ordinary counter composition.

`materialize(state, permanent_source)` performs this construction: it
checks the source's actual marks and literal components, performs the
forced replay when needed, and calls the already checked counter-pair
adapter. No saved reply is accepted without its defensive components.

The generic adapter then handles all later real moves. A free endpoint
move resolves the counter immediately; a quiet exterior move lets O force
an endpoint; an exterior four forces a common block in both virtual
policies. There are only finitely many free exterior cells, so a valid
pair of permanent sources guarantees ordinary nonloss.

## Verification and present limit

The draft checker reconstructs all 109 winning lines and proves the finite
incidence facts. It also exercises all 13,923 X4/X5 histories. There are
13,917 direct counter setups, six forced row blocks, and 690 delayed
counter setups. Every actual source call is four-free and fork-free, and
every delayed call identifies its exact forced replay.

A representative frame is

\[
X_6=\{1,4,29,50,70,120\},\qquad
O_6=\{33,37,41,45,62,91\}.
\]

The current parallel-slice catalog cannot fit this position: its local
minimum exceeds the crossing-pair budget by 12 cells in each orientation.
A broader global-component relaxation has minimum cost 109.042 against 113
free cells, so that catalog has enough fractional capacity. This numerical
relaxation is a discovery diagnostic, not a defensive certificate. A
checked integer cover is still required before expanding any source book.

## Ordinary source policies suffice

For these particular eight frames, the mathematical reduction also works
with complete ordinary nonloss policies, even if their virtual O wins are
not followed by further play. This does not supply any such policies.

The six source O marks lie on two lines: three on the original central
line and four on the selected arm, with one shared mark. The central line
is blocked by the fixed X marks 4 and 120. The arm is blocked by the ghost
X endpoint u. Every other line meets each of those lines at most once,
so a source line still open to O initially contains at most two O marks.
Consequently a virtual O win cannot occur on the source's first two
responses, O7 and O8.

Starting from a real counter state with five X marks, at most two
consecutive exterior forced blocks are possible. The first X four has
four of the resulting six X marks on its carrier. After its block, every
other carrier meets it at most once. A surviving triple must therefore
contain both outside X marks, so there is at most one. If it becomes a
second four, it contains those two outside marks, its newly played X mark,
and one mark on the first carrier. The two blocked carriers together now
contain all seven X marks. Every surviving line meets each at most once,
so it contains at most two X marks. The next exterior X move is quiet.

Thus every virtual response that must be used as an actual forced block
occurs before a virtual O win is possible. At the next quiet move, make
the ghost endpoint assignment real first, retaining the selected virtual
reply as pending. X must take the remaining endpoint or O wins on the
counter line. After compliance, the pending reply has exactly its virtual
occupied sets and is legal as a real reply, including an O9 winning reply.
The ordinary source policy can then be delegated without any phantom
marks. A voluntary earlier endpoint move hands off sooner.

The delayed R-block branch has already consumed the first forced reply
in its source replay. At most one further exterior block remains, so the
same bound applies. This gives a handoff to the ordinary source, or an
actual win, by O9. It does not assert a bound on when the delegated source
subsequently obtains a permanent component defense.

### Conditional executable interface

`ordinary_materialize(state, source_start, source_step)` instantiates both
virtual policies after the counter setup. A provider must already have
proved nonloss for every source state it returns. `source_start(key, x6)`
returns its policy state at the exact six-X/six-O frame.
`source_step(policy, xp)` returns `(reply, child_policy)` for one legal
X/O turn. Both states expose their exact `x` and `o` lists; other provider
data is opaque to this adapter.

`ordinary_advance(state, xp, source_step)` then performs one actual turn.
It checks every occupied-set transition, every forced block, and the
equality of actual and virtual marks before delegation. During a quiet
move it stores the selected virtual reply, makes the counter assignment
real, and only then plays that reply. A virtual winning reply is never
reported as an actual win before this equality holds. After delegation,
subsequent calls go directly to the source policy. The terminal states
`OWIN` and `DRAW` refer only to actual board marks.

The checker verifies the two-block and no-early-virtual-win guards and
replays direct and delayed two-block prefixes. Its finite-prefix callback
fixtures test move-order bookkeeping only: they are deliberately labelled
as unproved and are not source defenses. The report explicitly records
that neither permanent nor ordinary sources have been supplied, and that
no complete defense or empty-board solution is claimed.
