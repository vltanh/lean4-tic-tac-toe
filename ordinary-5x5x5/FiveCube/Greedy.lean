import FiveCube.Pairing
import FiveCube.GreedyData

namespace FiveCube.Greedy

/-- A point set uses bit 25*x + 5*y + z. -/
private def bit (p : Nat) := 1 <<< p
private def mask (ls : List Nat) := ls.foldl (fun a i => a ||| bit i) 0

private structure LineInfo where
  cells : List Nat
  full : Nat
  pairs : Array Nat
  deriving Inhabited

private def geometry : List LineInfo := Pairing.lines.map fun l =>
  let pts := l.map Fin.val
  let pairs := (List.range 5).flatMap fun i => ((List.range 5).filter (i < ·)).map
    fun j => bit pts[i]! ||| bit pts[j]!
  ⟨pts, mask pts, pairs.toArray⟩

/-- Bit plane j records all cells whose score has bit j set. Adding a line
    mask implements ordinary binary addition simultaneously at every cell. -/
private def carry (m : Nat) : List Nat → List Nat
  | [] => [m]
  | b::bs => (b ^^^ m) :: (if b &&& m == 0 then bs else carry (b &&& m) bs)

private def addAt : Nat → Nat → List Nat → List Nat
  | 0, m, bs => carry m bs
  | k+1, m, [] => 0 :: addAt k m []
  | k+1, m, b::bs => b :: addAt k m bs

private def pop : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, m => if m == 0 then 0 else 1 + pop k (m &&& (m-1))

/-- Precomputed masks avoid rebuilding geometric coordinates at every book node.
    Their equality with the generated full lines is checked below. -/
private def masks : List Nat := [
  31, 992, 31744, 1015808, 32505856, 1082401, 2164802, 4329604, 8659208, 17318416, 17043521,
  1118480, 1040187392, 33285996544, 1065151889408, 34084860461056, 1090715534753792,
  36319350751232, 72638701502464, 145277403004928, 290554806009856, 581109612019712,
  571885666435072, 37529961103360, 34902897112121344, 1116892707587883008,
  35740566642812256256, 1143698132569992200192, 36598340242239750406144,
  1218675185066363060224, 2437350370132726120448, 4874700740265452240896,
  9749401480530904481792, 19498802961061808963584, 19189298706170305839104,
  1259296527805338091520, 1171146887751672012996608, 37476700408053504415891456,
  1199254413057712141308526592, 38376141217846788521872850944,
  1228036518971097232699931230208, 40891953627396694791598112768,
  81783907254793389583196225536, 163567814509586779166392451072,
  327135629019173558332784902144, 654271258038347116665569804288,
  643886018563879507697418108928, 42254979710080326228917616640,
  39297168607075111446397799366656, 1257509395426403566284729579732992,
  40240300653644914121111346551455744, 1287689620916637251875563089646583808,
  41206067869332392060018018868690681856, 1372106277337635732409433046202187776,
  2744212554675271464818866092404375552, 5488425109350542929637732184808751104,
  10976850218701085859275464369617502208, 21953700437402171718550928739235004416,
  21605229625652432597226492511593168896, 1417841843343270020986032601148948480,
  1267650638007162390353805312001, 2535301276014324780707610624002,
  5070602552028649561415221248004, 10141205104057299122830442496008,
  20282410208114598245660884992016, 20282409905883129831204239441921,
  1267650675786097631010922430480, 40564820416229196491321769984032,
  81129640832458392982643539968064, 162259281664916785965287079936128,
  324518563329833571930574159872256, 649037126659667143861148319744512,
  649037116988260154598535662141472, 40564821625155124192349517775360,
  1298074253319334287722296639489024, 2596148506638668575444593278978048,
  5192297013277337150889186557956096, 10384594026554674301778373115912192,
  20769188053109348603556746231824384, 20769187743624324947153141188527104,
  1298074292004963974155184568811520, 41538376106218697207113492463648768,
  83076752212437394414226984927297536, 166153504424874788828453969854595072,
  332307008849749577656907939709190144, 664614017699499155313815879418380288,
  664614007795978398308900518032867328, 41538377344158847172965906201968640,
  1329228035398998310627631758836760576, 2658456070797996621255263517673521152,
  5316912141595993242510527035347042304, 10633824283191986485021054070694084608,
  21267648566383972970042108141388169216, 21267648249471308745884816577051754496,
  1329228075013083109534908998462996480, 1329227997022855913342108840860057601,
  2658455994045711826684217681720115202, 5316911988091423653368435363440230404,
  10633823976182847306736870726880460808, 21267647952365694613473741453760921616,
  21267647942462174285355641184253378561, 1329227998260795956086253637095915536,
  1267651809155201938729997434880, 2535303618310403877459994869760,
  5070607236620807754919989739520, 10141214473241615509839979479040,
  20282428946483231019679958958080, 20282419275062839029198100627456,
  1267653018084480325569589805056]

theorem masks_match_lines : geometry.map LineInfo.full = masks := by decide +kernel

private def bestMask (x o : Nat) : Nat :=
  let scores := masks.foldl (fun acc l => if l &&& o == 0 then
    addAt (pop 5 (l &&& x)) l acc else acc) []
  let free := ((1 <<< 125) - 1) ^^^ (x ||| o)
  scores.foldr (fun b candidates => if b &&& candidates == 0 then candidates else b &&& candidates) free

/-- Read a decimal digit for each live line, in board order. The ten digits
    correspond to the ten pairs of its five cells in lexicographic order. -/
private def checkPairs : List LineInfo → Nat → Nat → Nat → Bool
  | [], _, _, digits => digits == 1
  | l::ls, o, used, digits =>
    if l.full &&& o != 0 then checkPairs ls o used digits
    else
      let pq := l.pairs[digits % 10]!
      used &&& pq == 0 && checkPairs ls o (used ||| pq) (digits / 10)

/-- A complete branch is successful only with a checked full-board pairing.
    The first X cell is specified. All later maximum-score ties are mandatory.
    The fuel bound counts complete X/O rounds. -/
private def replay (g : List LineInfo) (data : Array Entry) (first : Nat) :
    Nat → Nat → Nat → Nat → Bool
  | fuel, x, o, idx => Id.run do
    let some node := data[idx]? | return false
    match node with
    | .pairing digits => return checkPairs g o (x ||| o) digits
    | .replies moves =>
      match fuel with
      | 0 => return false
      | k+1 =>
        let legalX := if x == 0 then bit first else bestMask x o
        if legalX == 0 || mask (moves.map (·.1)) != legalX then return false
        return moves.all fun (p,q,child) =>
          let xp := x ||| bit p
          p < 125 && q < 125 && p != q &&
          !(x ||| o).testBit p && !(x ||| o).testBit q &&
          !(masks.any fun l => l &&& xp == l) &&
          replay g data first k xp (o ||| bit q) child

def bookOK (first : Nat) (book : Array Entry) : Bool :=
  replay geometry book first 12 0 0 (book.size - 1)

set_option maxRecDepth 20000
set_option maxHeartbeats 0

theorem opening_0 : bookOK 0 book0 = true := by decide +kernel
theorem opening_1 : bookOK 1 book1 = true := by decide +kernel
theorem opening_2 : bookOK 2 book2 = true := by decide +kernel
theorem opening_7 : bookOK 7 book7 = true := by decide +kernel
theorem opening_12 : bookOK 12 book12 = true := by decide +kernel
theorem opening_62 : bookOK 62 book62 = true := by decide +kernel

/-- Finishing cells for a side with marks m, after deleting lines hit by its opponent. -/
private def finishers (m opponent : Nat) : Nat := masks.foldl (fun acc line =>
  let missing := line ^^^ (line &&& m)
  if line &&& opponent == 0 && missing != 0 && missing &&& (missing-1) == 0
  then acc ||| missing else acc) 0

private def lowest (m : Nat) : Nat := ((List.range 125).find? m.testBit).getD 125

/-- X follows the supplied moves. O takes an immediate win, blocks an immediate
    X win, then maximizes removed danger, using the lowest cell ID for ties.
    Every O move in recorded play precedes the terminal double threat. -/
private def tacticTrace : List Nat → Nat → Nat → Bool
  | [], _, _ => false
  | p::rest, x, o =>
    let xp := x ||| bit p
    let tips := finishers xp o
    let common := p < 125 && !(x ||| o).testBit p &&
      !masks.any (fun l => l &&& xp == l) && finishers o xp == 0
    match rest with
    | [] => common && tips &&& (tips-1) != 0
    | q::next =>
      let choice := if tips == 0 then bestMask xp o else tips
      common && q == lowest choice && q < 125 && !(xp ||| o).testBit q &&
        tacticTrace next xp (o ||| bit q)

def counterplay : List Nat :=
  [62,0,39,33,44,24,41,83,36,37,61,64,122,86,66,56,67,91,69,65,
   119,93,29,19,92,2,42,117,102,82,101,21,104,100,54,70,52,72,114,
   10,51,26,111,53,116,79,120,112,121,106,124]

theorem counterplay_checked : counterplay.length = 51 ∧ tacticTrace counterplay 0 0 = true := by
  decide +kernel

end FiveCube.Greedy
