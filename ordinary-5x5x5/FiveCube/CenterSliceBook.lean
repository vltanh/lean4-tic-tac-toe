import FiveCube.SliceSix

namespace FiveCube.CenterSlices

open FiveCube.SliceSix (Entry validNode planar allLines bm has paired residual bit)

structure Opening where
  o : List Nat
  x : List Nat
  masks : Array Nat
  pairs : List (Nat × Nat)

def targets (d : Opening) (z : Nat) : List Nat :=
  (planar.filter fun l => !(l.any fun p => d.o.contains (5*p+z))).map
    fun l => bm l &&& d.masks[z]!

def entry (book : Array (Array Entry)) (i : Nat) : Entry :=
  book[i/16]![i%16]!

def checkNode (book : Array (Array Entry)) (i : Nat) : Bool :=
  let ⟨es, action⟩ := (entry book i)
  match action with
  | .pairs m => paired m es
  | .replies moves =>
    let active := es.foldl (· ||| ·) 0
    es.all (· != 0) &&
    (List.range 25).all (fun x => !(has active x) || moves.any (fun (v,y,j) =>
       v == x && y != x && has active y && j < i &&
       es.all (· != bit x) && (entry book j).es == residual es x y))

def geometry (d : Opening) (rounds : Nat := 8) : Bool :=
  let occupied := (d.x ++ d.o) ++ d.pairs.flatMap (fun (a,b) => [a,b]) ++
    (List.range 125).filter (fun p => has d.masks[p%5]! (p/5))
  d.x.head? == some 62 && d.x.length == rounds && d.o.length == rounds && d.masks.size == 5 &&
  decide occupied.Nodup && occupied.all (· < 125) &&
  allLines.all (fun l => !(l.all d.x.contains) && !(l.all d.o.contains) &&
    (l.any d.o.contains || d.pairs.any (fun (a,b) => l.contains a && l.contains b) ||
     (List.range 5).any (fun z => planar.any (fun p => (p.map fun t => 5*t+z) == l ||
        (p.reverse.map fun t => 5*t+z) == l))))

set_option maxRecDepth 100000
set_option maxHeartbeats 0

end FiveCube.CenterSlices
