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

def Sound (P : Position) : EndgameCache → Prop
  | .empty => True
  | .entry leaf => leaf.value = checkEndgame P leaf.state.fuel leaf.state.first leaf.state.second
  | .branch lower upper => Sound P lower ∧ Sound P upper

private theorem read_sound (P : Position) (cache : EndgameCache)
    (sound : Sound P cache) (route : Nat) (state : SearchKey)
    {value : Bool} (found : read route state cache = some value) :
    value = checkEndgame P state.fuel state.first state.second := by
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

private theorem write_sound (P : Position) (depth : Nat) (leaf : Entry) (cache : EndgameCache)
    (soundCache : Sound P cache) (soundEntry : Sound P (.entry leaf)) :
    Sound P (write depth leaf cache) := by
  induction depth generalizing leaf cache with
  | zero => exact soundEntry
  | succ depth ih =>
    cases cache with
    | empty => exact soundEntry
    | entry old =>
      have new : Sound P (.entry leaf.descend) := soundEntry
      have prev : Sound P (.entry old.descend) := soundCache
      by_cases same : (old.route == leaf.route) = true
      · simpa [write, same] using soundEntry
      cases bitNew : leaf.route.testBit 0 <;> cases bitOld : old.route.testBit 0
      · simpa [write, same, bitNew, bitOld, Sound] using ih leaf.descend (.entry old.descend) prev new
      · simpa [write, same, bitNew, bitOld, Sound] using And.intro new prev
      · simpa [write, same, bitNew, bitOld, Sound] using And.intro prev new
      · simpa [write, same, bitNew, bitOld, Sound] using ih leaf.descend (.entry old.descend) prev new
    | branch lower upper =>
      have new : Sound P (.entry leaf.descend) := soundEntry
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

private theorem find_sound (P : Position) (f : α → EndgameCache → Bool × EndgameCache)
    (model : α → Bool) (spec : ∀ a c, Sound P c →
      (f a c).1 = model a ∧ Sound P (f a c).2) (xs : List α) (cache : EndgameCache)
    (sound : Sound P cache) : (find f xs cache).1 = xs.any model ∧ Sound P (find f xs cache).2 := by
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

def search (P : Position) (depth : Nat) : Nat → Nat → Nat → EndgameCache → Bool × EndgameCache
  | 0, a, b, cache => (safeMoves P.size P.first a b == 0, cache)
  | fuel + 1, a, b, cache =>
    let route := routeFor P a b
    let key : SearchKey := ⟨fuel + 1, a, b⟩
    match read route key cache with
    | some known => (known, cache)
    | none =>
      withMask (safeMoves P.size P.first a b) fun first =>
        if first == 0 then (true, cache) else
          withMask (safeMoves P.size P.second b a) fun second =>
            let cells := List.finRange P.size
            let failed := find (fun p memory =>
              if first.testBit p.val then
                let reply := find (fun q owned =>
                  if q != p && second.testBit q.val then
                    search P depth fuel (put a p) (put b q) owned
                  else (false, owned)) cells memory
                (!reply.1, reply.2)
              else (false, memory)) cells cache
            (!failed.1, write depth ⟨route, key, !failed.1⟩ failed.2)

theorem search_sound (P : Position) (depth fuel a b : Nat) (cache : EndgameCache)
    (sound : Sound P cache) :
    (search P depth fuel a b cache).1 = checkEndgame P fuel a b ∧
      Sound P (search P depth fuel a b cache).2 := by
  induction fuel generalizing a b cache with
  | zero => exact ⟨rfl, sound⟩
  | succ fuel ih =>
    let key : SearchKey := ⟨fuel + 1, a, b⟩
    let route := routeFor P a b
    cases cached : read route key cache with
    | some value =>
      have agrees : value = checkEndgame P (fuel + 1) a b := read_sound P cache sound _ _ cached
      have hit : read (routeFor P a b) ⟨fuel + 1, a, b⟩ cache = some value := cached
      simpa only [search, hit] using And.intro agrees sound
    | none =>
      have miss : read (routeFor P a b) ⟨fuel + 1, a, b⟩ cache = none := cached
      let first := safeMoves P.size P.first a b
      cases noneAvailable : first == 0
      · let second := safeMoves P.size P.second b a
        let cells := List.finRange P.size
        let reply (p : Fin P.size) (q : Fin P.size) (owned : EndgameCache) :=
          if q != p && second.testBit q.val then
            search P depth fuel (put a p) (put b q) owned
          else (false, owned)
        let answer (p : Fin P.size) (q : Fin P.size) :=
          (q != p && second.testBit q.val) && checkEndgame P fuel (put a p) (put b q)
        have goodReply (p q : Fin P.size) (owned : EndgameCache) (valid : Sound P owned) :
            (reply p q owned).1 = answer p q ∧ Sound P (reply p q owned).2 := by
          cases h : (q != p && second.testBit q.val)
          · simpa only [reply, answer, h, Bool.false_eq_true, ite_false, Bool.false_and, true_and] using valid
          · simpa only [reply, answer, h, ite_true, Bool.true_and] using ih (put a p) (put b q) owned valid
        let counterexample (p : Fin P.size) (memory : EndgameCache) :=
          if first.testBit p.val then
            let result := find (reply p) cells memory
            (!result.1, result.2)
          else (false, memory)
        let fails (p : Fin P.size) := first.testBit p.val && !(cells.any (answer p))
        have goodFirst (p : Fin P.size) (memory : EndgameCache) (valid : Sound P memory) :
            (counterexample p memory).1 = fails p ∧ Sound P (counterexample p memory).2 := by
          cases hit : first.testBit p.val
          · simpa only [counterexample, fails, hit, Bool.false_eq_true, ite_false,
              Bool.false_and, true_and] using valid
          · obtain ⟨correct, sound⟩ := find_sound P (reply p) (answer p) (goodReply p) cells memory valid
            simpa only [counterexample, fails, hit, ite_true, Bool.true_and, correct, true_and] using sound
        let finished := find counterexample cells cache
        obtain ⟨correct, preserved⟩ :
            finished.1 = cells.any fails ∧ Sound P finished.2 :=
          find_sound P counterexample fails goodFirst cells cache sound
        have eq : (!finished.1) = checkEndgame P (fuel + 1) a b := by
          rw [correct, List.not_any_eq_all_not]
          simp only [checkEndgame, withMask_eq]
          change cells.all (fun p => !fails p) = ((first == 0) ||
            cells.all fun p => !first.testBit p.val || cells.any (answer p))
          simp only [noneAvailable, Bool.false_or, fails, Bool.not_and, Bool.not_not]
        have saved : Sound P (write depth ⟨route, key, !finished.1⟩ finished.2) :=
          write_sound P depth _ _ preserved eq
        have available : (safeMoves P.size P.first a b == 0) = false := noneAvailable
        simp only [search, miss, withMask_eq, available, Bool.false_eq_true, ite_false]
        exact ⟨eq, saved⟩
      · have unavailable : (safeMoves P.size P.first a b == 0) = true := noneAvailable
        simp only [search, miss, withMask_eq, unavailable, ite_true, checkEndgame, Bool.true_or, true_and]
        exact sound

end EndgameCache

/-- Certify a loss using memoized endgame search. -/
theorem checkedMemoEndgame (P : Position) (fuel depth : Nat)
    (check : (EndgameCache.search P depth fuel 0 0 .empty).1 = true) : Certified P := by
  apply checkedEndgame P fuel
  rw [← (EndgameCache.search_sound P depth fuel 0 0 .empty True.intro).1]
  exact check

end CubicMisere.Replay
