module

public import TicTacToe.«3D».Misere.Three.Endgame

/-! Memoized search for a misère endgame. -/

@[expose] public section

namespace CubicMisere.Replay

open TicTacToe.Bitboard (put)

structure SearchKey where
  fuel : Nat
  first : Nat
  second : Nat
  deriving DecidableEq

structure Entry where
  route : Nat
  state : SearchKey
  value : Bool

def Entry.descend (entry : Entry) : Entry :=
  { entry with route := entry.route >>> 1 }

inductive EndgameCache where
  | empty
  | entry (leaf : Entry)
  | branch (lower upper : EndgameCache)

namespace EndgameCache

def read (route : Nat) (state : SearchKey) : EndgameCache → Option Bool
  | .empty => none
  | .entry leaf => if leaf.state = state then some leaf.value else none
  | .branch lower upper =>
    if route.testBit 0 then read (route >>> 1) state upper else read (route >>> 1) state lower

def write : Nat → Entry → EndgameCache → EndgameCache
  | 0, leaf, _ => .entry leaf
  | _ + 1, leaf, .empty => .entry leaf
  | depth + 1, leaf, .entry old =>
    if old.route == leaf.route then .entry leaf
    else if leaf.route.testBit 0 then
      if old.route.testBit 0 then .branch .empty (write depth leaf.descend (.entry old.descend))
      else .branch (.entry old.descend) (.entry leaf.descend)
    else
      if old.route.testBit 0 then .branch (.entry leaf.descend) (.entry old.descend)
      else .branch (write depth leaf.descend (.entry old.descend)) .empty
  | depth + 1, leaf, .branch lower upper =>
    if leaf.route.testBit 0 then .branch lower (write depth leaf.descend upper)
    else .branch (write depth leaf.descend lower) upper

def Sound (solver : Nat → Nat → Nat → Bool) : EndgameCache → Prop
  | .empty => True
  | .entry leaf => leaf.value = solver leaf.state.fuel leaf.state.first leaf.state.second
  | .branch lower upper => Sound solver lower ∧ Sound solver upper

private theorem read_sound (solver : Nat → Nat → Nat → Bool) (cache : EndgameCache)
    (sound : Sound solver cache) (route : Nat) (state : SearchKey)
    {value : Bool} (found : read route state cache = some value) :
    value = solver state.fuel state.first state.second := by
  induction cache generalizing route with
  | empty => simp [read] at found
  | entry leaf =>
    by_cases h : leaf.state = state
    · have same := Option.some.inj (show some leaf.value = some value by simpa [read, h] using found)
      simpa [same, h, Sound] using sound
    · simp [read, h] at found
  | branch lower upper ihL ihR =>
    cases h : route.testBit 0
    · exact ihL sound.1 _ (by simpa only [read, h, Bool.false_eq_true, ite_false] using found)
    · exact ihR sound.2 _ (by simpa only [read, h, ite_true] using found)

private theorem write_sound (solver : Nat → Nat → Nat → Bool) (depth : Nat) (leaf : Entry) (cache : EndgameCache)
    (soundCache : Sound solver cache) (soundEntry : Sound solver (.entry leaf)) :
    Sound solver (write depth leaf cache) := by
  induction depth generalizing leaf cache with
  | zero => exact soundEntry
  | succ depth ih =>
    cases cache with
    | empty => exact soundEntry
    | entry old =>
      have new : Sound solver (.entry leaf.descend) := soundEntry
      have prev : Sound solver (.entry old.descend) := soundCache
      by_cases same : (old.route == leaf.route) = true
      · simpa [write, same] using soundEntry
      cases bitNew : leaf.route.testBit 0 <;> cases bitOld : old.route.testBit 0
      · simpa [write, same, bitNew, bitOld, Sound] using ih leaf.descend (.entry old.descend) prev new
      · simpa [write, same, bitNew, bitOld, Sound] using And.intro new prev
      · simpa [write, same, bitNew, bitOld, Sound] using And.intro prev new
      · simpa [write, same, bitNew, bitOld, Sound] using ih leaf.descend (.entry old.descend) prev new
    | branch lower upper =>
      have new : Sound solver (.entry leaf.descend) := soundEntry
      cases h : leaf.route.testBit 0
      · simpa only [write, h, Bool.false_eq_true, ite_false, Sound] using
          And.intro (ih leaf.descend lower soundCache.1 new) soundCache.2
      · simpa only [write, h, ite_true, Sound] using
          And.intro soundCache.1 (ih leaf.descend upper soundCache.2 new)

/-- Evaluate a list until a true result is found, threading the endgame cache. -/
def find (f : α → EndgameCache → Bool × EndgameCache) :
    List α → EndgameCache → Bool × EndgameCache
  | [], cache => (false, cache)
  | a :: rest, cache =>
    let result := f a cache
    if result.1 then result else find f rest result.2

private theorem find_sound (solver : Nat → Nat → Nat → Bool) (f : α → EndgameCache → Bool × EndgameCache)
    (model : α → Bool) (spec : ∀ a c, Sound solver c →
      (f a c).1 = model a ∧ Sound solver (f a c).2) (xs : List α) (cache : EndgameCache)
    (sound : Sound solver cache) : (find f xs cache).1 = xs.any model ∧ Sound solver (find f xs cache).2 := by
  induction xs generalizing cache with
  | nil => exact ⟨rfl, sound⟩
  | cons x xs ih =>
    obtain ⟨agrees, kept⟩ := spec x cache sound
    cases h : (f x cache).1
    · have modelFalse : model x = false := agrees.symm.trans h
      simpa only [find, h, Bool.false_eq_true, ite_false, List.any_cons, modelFalse, Bool.false_or]
        using ih (f x cache).2 kept
    · have modelTrue : model x = true := agrees.symm.trans h
      simpa only [find, h, ite_true, List.any_cons, modelTrue, Bool.true_or, true_and] using kept

def routeFor (P : Position) (a b : Nat) : Nat := (a <<< P.size) ||| b

/-- Try replies that occupy a safe first-player cell before the other legal replies. -/
def replyOrder (size first second : Nat) : List (Fin size) :=
  let legal := (List.finRange size).filter fun q => second.testBit q.val
  legal.filter (fun q => first.testBit q.val) ++ legal.filter (fun q => !first.testBit q.val)

private theorem replyOrder_any (size first second : Nat) (answer : Fin size → Bool)
    (legal : ∀ q, answer q = true → second.testBit q.val = true) :
    (replyOrder size first second).any answer = (List.finRange size).any answer := by
  apply Bool.eq_iff_iff.mpr
  simp only [List.any_eq_true]
  constructor
  · rintro ⟨q, _, wins⟩
    exact ⟨q, List.mem_finRange q, wins⟩
  · rintro ⟨q, hq, wins⟩
    have available : q ∈ (List.finRange size).filter (fun p => second.testBit p.val) :=
      List.mem_filter.mpr ⟨hq, legal q wins⟩
    refine ⟨q, List.mem_append.mpr ?_, wins⟩
    cases preferred : first.testBit q.val
    · exact .inr (List.mem_filter.mpr ⟨available, by simp [preferred]⟩)
    · exact .inl (List.mem_filter.mpr ⟨available, preferred⟩)

def searchUsing (P : Position) (replies : Nat → Nat → Nat) (finish : Nat → Nat → Nat → Nat → Bool)
    (depth : Nat) : Nat → Nat → Nat → EndgameCache → Bool × EndgameCache
  | 0, a, b, cache => (safeMoves P.size P.first a b == 0, cache)
  | fuel + 1, a, b, cache =>
    let route := routeFor P a b
    let key : SearchKey := ⟨fuel + 1, a, b⟩
    match read route key cache with
    | some known => (known, cache)
    | none =>
      withMask (safeMoves P.size P.first a b) fun first =>
        if first == 0 then (true, cache) else
          withMask (replies a b) fun second =>
            if finish a b first second then (true, cache)
            else
              let cells := List.finRange P.size
              let answers := replyOrder P.size first second
              let failed := find (fun p memory =>
                if first.testBit p.val then
                  let reply := find (fun q owned =>
                    if q != p && second.testBit q.val then
                      searchUsing P replies finish depth fuel (put a p) (put b q) owned
                    else (false, owned)) answers memory
                  (!reply.1, reply.2)
                else (false, memory)) cells cache
              (!failed.1, write depth ⟨route, key, !failed.1⟩ failed.2)

theorem searchUsing_sound (P : Position) (replies : Nat → Nat → Nat) (finish : Nat → Nat → Nat → Nat → Bool)
    (depth fuel a b : Nat) (cache : EndgameCache)
    (sound : Sound (searchEndgame P replies finish) cache) :
    (searchUsing P replies finish depth fuel a b cache).1 = searchEndgame P replies finish fuel a b ∧
      Sound (searchEndgame P replies finish) (searchUsing P replies finish depth fuel a b cache).2 := by
  let solver := searchEndgame P replies finish
  induction fuel generalizing a b cache with
  | zero => exact ⟨rfl, sound⟩
  | succ fuel ih =>
    let key : SearchKey := ⟨fuel + 1, a, b⟩
    let route := routeFor P a b
    cases cached : read route key cache with
    | some value =>
      have agrees : value = solver (fuel + 1) a b := read_sound solver cache sound _ _ cached
      have hit : read (routeFor P a b) ⟨fuel + 1, a, b⟩ cache = some value := cached
      simpa only [searchUsing, hit] using And.intro agrees sound
    | none =>
      have miss : read (routeFor P a b) ⟨fuel + 1, a, b⟩ cache = none := cached
      let first := safeMoves P.size P.first a b
      cases noneAvailable : first == 0
      · let second := replies a b
        cases done : finish a b first second
        · have mode : finish a b (safeMoves P.size P.first a b) (replies a b) = false := done
          let cells := List.finRange P.size
          let answers := replyOrder P.size first second
          let reply (p : Fin P.size) (q : Fin P.size) (owned : EndgameCache) :=
            if q != p && second.testBit q.val then
              searchUsing P replies finish depth fuel (put a p) (put b q) owned
            else (false, owned)
          let answer (p : Fin P.size) (q : Fin P.size) :=
            (q != p && second.testBit q.val) && solver fuel (put a p) (put b q)
          have goodReply (p q : Fin P.size) (owned : EndgameCache) (valid : Sound solver owned) :
              (reply p q owned).1 = answer p q ∧ Sound solver (reply p q owned).2 := by
            cases h : (q != p && second.testBit q.val)
            · simpa only [reply, answer, h, Bool.false_eq_true, ite_false, Bool.false_and, true_and] using valid
            · simpa only [reply, answer, h, ite_true, Bool.true_and] using ih (put a p) (put b q) owned valid
          let counterexample (p : Fin P.size) (memory : EndgameCache) :=
            if first.testBit p.val then
              let result := find (reply p) answers memory
              (!result.1, result.2)
            else (false, memory)
          let fails (p : Fin P.size) := first.testBit p.val && !(cells.any (answer p))
          have goodFirst (p : Fin P.size) (memory : EndgameCache) (valid : Sound solver memory) :
              (counterexample p memory).1 = fails p ∧ Sound solver (counterexample p memory).2 := by
            cases hit : first.testBit p.val
            · simpa only [counterexample, fails, hit, Bool.false_eq_true, ite_false,
                Bool.false_and, true_and] using valid
            · obtain ⟨correct, sound⟩ := find_sound solver (reply p) (answer p) (goodReply p) answers memory valid
              have allowed (q : Fin P.size) (yes : answer p q = true) : second.testBit q.val = true :=
                (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp yes).1).2
              have order := replyOrder_any P.size first second (answer p) allowed
              change answers.any (answer p) = cells.any (answer p) at order
              simpa only [counterexample, fails, hit, ite_true, Bool.true_and, correct, order, true_and]
                using sound
          let finished := find counterexample cells cache
          obtain ⟨correct, preserved⟩ :
              finished.1 = cells.any fails ∧ Sound solver finished.2 :=
            find_sound solver counterexample fails goodFirst cells cache sound
          have eq : (!finished.1) = solver (fuel + 1) a b := by
            rw [correct, List.not_any_eq_all_not]
            simp only [solver, searchEndgame, withMask_eq, mode, Bool.false_or]
            change cells.all (fun p => !fails p) = ((first == 0) ||
              cells.all fun p => !first.testBit p.val || cells.any (answer p))
            simp only [noneAvailable, Bool.false_or, fails, Bool.not_and, Bool.not_not]
          have saved : Sound solver (write depth ⟨route, key, !finished.1⟩ finished.2) :=
            write_sound solver depth _ _ preserved eq
          have available : (safeMoves P.size P.first a b == 0) = false := noneAvailable
          simp only [searchUsing, miss, withMask_eq, available, mode, Bool.false_eq_true, ite_false]
          exact ⟨eq, saved⟩
        · have available : (safeMoves P.size P.first a b == 0) = false := noneAvailable
          have mode : finish a b (safeMoves P.size P.first a b) (replies a b) = true := done
          simp only [searchUsing, miss, withMask_eq, available, mode, Bool.false_eq_true, ite_false,
            ite_true, searchEndgame, Bool.false_or, Bool.true_or, true_and]
          exact sound
      · have unavailable : (safeMoves P.size P.first a b == 0) = true := noneAvailable
        simp only [searchUsing, miss, withMask_eq, unavailable, ite_true, searchEndgame,
          Bool.true_or, true_and]
        exact sound

abbrev search (P : Position) (depth : Nat) :
    Nat → Nat → Nat → EndgameCache → Bool × EndgameCache :=
  searchUsing P (fun a b => safeMoves P.size P.second b a) (fun _ _ _ _ => false) depth

end EndgameCache

/-- Certify a loss using memoized endgame search. -/
theorem checkedMemoEndgame (P : Position) (fuel depth : Nat)
    (check : (EndgameCache.search P depth fuel 0 0 .empty).1 = true) : Certified P := by
  apply checkedEndgame P fuel
  have agrees := (EndgameCache.searchUsing_sound P (fun a b => safeMoves P.size P.second b a)
    (fun _ _ _ _ => false) depth fuel 0 0 .empty True.intro).1
  exact agrees.symm.trans check

end CubicMisere.Replay
