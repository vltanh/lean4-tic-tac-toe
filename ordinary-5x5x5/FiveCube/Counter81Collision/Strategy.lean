import FiveCube.Counter81Collision.Sources

namespace FiveCube.Counter81Collision

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

theorem board8_nonloss (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x8) (BitboardDefense.marks o8) := by
  apply ForcedCounter.two_endpoint_nonloss fuel _ _ (cellOf 24) (cellOf 100)
    (fun p => variants8.testBit (idOf p).val = true)
  · decide +kernel
  · exact (CounterDefense.vacant_cell x8 o8 (cellOf 24)).mp (by decide +kernel)
  · exact (CounterDefense.vacant_cell x8 o8 (cellOf 100)).mp (by decide +kernel)
  · intro p q _ selected legal
    exact ForcedCounter.across_safe_at x8 o8 variants8 quiet_safe8 p q selected legal
  · simpa only [counterO8, BitboardDefense.marks_put] using counter_wins8
  · simpa only [sourceX8_24, sourceO8_24, BitboardDefense.marks_put] using endpoint8_24
  · simpa only [sourceX8_100, sourceO8_100, BitboardDefense.marks_put] using endpoint8_100
  · intro p legal notQuiet n
    have alternatives := arrivals8 (idOf p) ((CounterDefense.vacant_cell x8 o8 p).mpr legal)
    rcases alternatives with selected | impossible
    · exact (notQuiet selected).elim
    · exact impossible.elim

theorem board7_nonloss (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7) (BitboardDefense.marks o7) := by
  apply ForcedCounter.two_endpoint_nonloss fuel _ _ (cellOf 24) (cellOf 100)
    (fun p => variants7.testBit (idOf p).val = true)
  · decide +kernel
  · exact (CounterDefense.vacant_cell x7 o7 (cellOf 24)).mp (by decide +kernel)
  · exact (CounterDefense.vacant_cell x7 o7 (cellOf 100)).mp (by decide +kernel)
  · intro p q _ selected legal
    exact ForcedCounter.across_safe_at x7 o7 variants7 quiet_safe7 p q selected legal
  · simpa only [counterO7, BitboardDefense.marks_put] using counter_wins7
  · simpa only [sourceX7_24, sourceO7_24, BitboardDefense.marks_put] using endpoint7_24
  · simpa only [sourceX7_100, sourceO7_100, BitboardDefense.marks_put] using endpoint7_100
  · intro p legal notQuiet n
    have alternatives := arrivals7 (idOf p) ((CounterDefense.vacant_cell x7 o7 p).mpr legal)
    rcases alternatives with selected | impossible
    · exact (notQuiet selected).elim
    · exact impossible.elim

theorem board6_nonloss (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x6) (BitboardDefense.marks o6) := by
  apply ForcedCounter.two_endpoint_nonloss fuel _ _ (cellOf 24) (cellOf 100)
    (fun p => variants6.testBit (idOf p).val = true)
  · decide +kernel
  · exact (CounterDefense.vacant_cell x6 o6 (cellOf 24)).mp (by decide +kernel)
  · exact (CounterDefense.vacant_cell x6 o6 (cellOf 100)).mp (by decide +kernel)
  · intro p q _ selected legal
    exact ForcedCounter.across_safe_at x6 o6 variants6 quiet_safe6 p q selected legal
  · simpa only [counterO6, BitboardDefense.marks_put] using counter_wins6
  · simpa only [sourceX6_24, sourceO6_24, BitboardDefense.marks_put] using endpoint6_24
  · simpa only [sourceX6_100, sourceO6_100, BitboardDefense.marks_put] using endpoint6_100
  · intro p legal notQuiet n
    have alternatives := arrivals6 (idOf p) ((CounterDefense.vacant_cell x6 o6 p).mpr legal)
    rcases alternatives with selected | impossible
    · exact (notQuiet selected).elim
    · exact impossible.elim

theorem board5_nonloss (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x5) (BitboardDefense.marks o5) := by
  apply ForcedCounter.two_endpoint_nonloss fuel _ _ (cellOf 24) (cellOf 100)
    (fun p => variants5.testBit (idOf p).val = true)
  · decide +kernel
  · exact (CounterDefense.vacant_cell x5 o5 (cellOf 24)).mp (by decide +kernel)
  · exact (CounterDefense.vacant_cell x5 o5 (cellOf 100)).mp (by decide +kernel)
  · intro p q _ selected legal
    exact ForcedCounter.across_safe_at x5 o5 variants5 quiet_safe5 p q selected legal
  · simpa only [counterO5, BitboardDefense.marks_put] using counter_wins5
  · simpa only [sourceX5_24, sourceO5_24, BitboardDefense.marks_put] using endpoint5_24
  · simpa only [sourceX5_100, sourceO5_100, BitboardDefense.marks_put] using endpoint5_100
  · intro p legal notQuiet n
    have alternatives := arrivals5 (idOf p) ((CounterDefense.vacant_cell x5 o5 p).mpr legal)
    rcases alternatives with selected | impossible
    · exact (notQuiet selected).elim
    · exact impossible.elim

theorem board4_nonloss (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x4) (BitboardDefense.marks o4) := by
  apply ForcedCounter.two_endpoint_nonloss fuel _ _ (cellOf 24) (cellOf 100)
    (fun p => variants4.testBit (idOf p).val = true)
  · decide +kernel
  · exact (CounterDefense.vacant_cell x4 o4 (cellOf 24)).mp (by decide +kernel)
  · exact (CounterDefense.vacant_cell x4 o4 (cellOf 100)).mp (by decide +kernel)
  · intro p q _ selected legal
    exact ForcedCounter.across_safe_at x4 o4 variants4 quiet_safe4 p q selected legal
  · simpa only [counterO4, BitboardDefense.marks_put] using counter_wins4
  · simpa only [sourceX4_24, sourceO4_24, BitboardDefense.marks_put] using endpoint4_24
  · simpa only [sourceX4_100, sourceO4_100, BitboardDefense.marks_put] using endpoint4_100
  · intro p legal notQuiet n
    have alternatives := arrivals4 (idOf p) ((CounterDefense.vacant_cell x4 o4 p).mpr legal)
    rcases alternatives with selected | move26 | move52 | impossible
    · exact (notQuiet selected).elim
    · have peq : p = cellOf (26 : Fin 125) := by
        simpa only [cell_id] using congrArg cellOf move26
      subst p
      have nextX : put (BitboardDefense.marks x4) (cellOf (26 : Fin 125)) =
          BitboardDefense.marks x6 := by
        rw [← BitboardDefense.marks_put]
        rfl
      have nextO : put (BitboardDefense.marks o4) (cellOf (52 : Fin 125)) =
          BitboardDefense.marks o6 := by
        rw [← BitboardDefense.marks_put]
        rfl
      rw [nextX]
      apply CounterDefense.reply_nonloss n _ _ (cellOf (52 : Fin 125))
      · exact board6_nonloss 0
      · exact (CounterDefense.vacant_cell x6 o4 (cellOf (52 : Fin 125))).mp (by decide +kernel)
      · intro m
        rw [nextO]
        exact board6_nonloss m
    · have peq : p = cellOf (52 : Fin 125) := by
        simpa only [cell_id] using congrArg cellOf move52
      subst p
      have nextX : put (BitboardDefense.marks x4) (cellOf (52 : Fin 125)) =
          BitboardDefense.marks x8 := by
        rw [← BitboardDefense.marks_put]
        rfl
      have nextO : put (BitboardDefense.marks o4) (cellOf (26 : Fin 125)) =
          BitboardDefense.marks o8 := by
        rw [← BitboardDefense.marks_put]
        rfl
      rw [nextX]
      apply CounterDefense.reply_nonloss n _ _ (cellOf (26 : Fin 125))
      · exact board8_nonloss 0
      · exact (CounterDefense.vacant_cell x8 o4 (cellOf (26 : Fin 125))).mp (by decide +kernel)
      · intro m
        rw [nextO]
        exact board8_nonloss m
    · exact impossible.elim

theorem board3_nonloss (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x3) (BitboardDefense.marks o3) := by
  apply ForcedCounter.two_endpoint_nonloss fuel _ _ (cellOf 24) (cellOf 100)
    (fun p => variants3.testBit (idOf p).val = true)
  · decide +kernel
  · exact (CounterDefense.vacant_cell x3 o3 (cellOf 24)).mp (by decide +kernel)
  · exact (CounterDefense.vacant_cell x3 o3 (cellOf 100)).mp (by decide +kernel)
  · intro p q _ selected legal
    exact ForcedCounter.across_safe_at x3 o3 variants3 quiet_safe3 p q selected legal
  · simpa only [counterO3, BitboardDefense.marks_put] using counter_wins3
  · simpa only [sourceX3_24, sourceO3_24, BitboardDefense.marks_put] using endpoint3_24
  · simpa only [sourceX3_100, sourceO3_100, BitboardDefense.marks_put] using endpoint3_100
  · intro p legal notQuiet n
    have alternatives := arrivals3 (idOf p) ((CounterDefense.vacant_cell x3 o3 p).mpr legal)
    rcases alternatives with selected | move26 | move52 | impossible
    · exact (notQuiet selected).elim
    · have peq : p = cellOf (26 : Fin 125) := by
        simpa only [cell_id] using congrArg cellOf move26
      subst p
      have nextX : put (BitboardDefense.marks x3) (cellOf (26 : Fin 125)) =
          BitboardDefense.marks x5 := by
        rw [← BitboardDefense.marks_put]
        rfl
      have nextO : put (BitboardDefense.marks o3) (cellOf (52 : Fin 125)) =
          BitboardDefense.marks o5 := by
        rw [← BitboardDefense.marks_put]
        rfl
      rw [nextX]
      apply CounterDefense.reply_nonloss n _ _ (cellOf (52 : Fin 125))
      · exact board5_nonloss 0
      · exact (CounterDefense.vacant_cell x5 o3 (cellOf (52 : Fin 125))).mp (by decide +kernel)
      · intro m
        rw [nextO]
        exact board5_nonloss m
    · have peq : p = cellOf (52 : Fin 125) := by
        simpa only [cell_id] using congrArg cellOf move52
      subst p
      have nextX : put (BitboardDefense.marks x3) (cellOf (52 : Fin 125)) =
          BitboardDefense.marks x7 := by
        rw [← BitboardDefense.marks_put]
        rfl
      have nextO : put (BitboardDefense.marks o3) (cellOf (26 : Fin 125)) =
          BitboardDefense.marks o7 := by
        rw [← BitboardDefense.marks_put]
        rfl
      rw [nextX]
      apply CounterDefense.reply_nonloss n _ _ (cellOf (26 : Fin 125))
      · exact board7_nonloss 0
      · exact (CounterDefense.vacant_cell x7 o3 (cellOf (26 : Fin 125))).mp (by decide +kernel)
      · intro m
        rw [nextO]
        exact board7_nonloss m
    · exact impossible.elim

theorem board2_nonloss (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x2) (BitboardDefense.marks o2) := by
  apply ForcedCounter.two_endpoint_nonloss fuel _ _ (cellOf 24) (cellOf 100)
    (fun p => variants2.testBit (idOf p).val = true)
  · decide +kernel
  · exact (CounterDefense.vacant_cell x2 o2 (cellOf 24)).mp (by decide +kernel)
  · exact (CounterDefense.vacant_cell x2 o2 (cellOf 100)).mp (by decide +kernel)
  · intro p q _ selected legal
    exact ForcedCounter.across_safe_at x2 o2 variants2 quiet_safe2 p q selected legal
  · simpa only [counterO2, BitboardDefense.marks_put] using counter_wins2
  · simpa only [sourceX2_24, sourceO2_24, BitboardDefense.marks_put] using endpoint2_24
  · simpa only [sourceX2_100, sourceO2_100, BitboardDefense.marks_put] using endpoint2_100
  · intro p legal notQuiet n
    have alternatives := arrivals2 (idOf p) ((CounterDefense.vacant_cell x2 o2 p).mpr legal)
    rcases alternatives with selected | move61 | move121 | impossible
    · exact (notQuiet selected).elim
    · have peq : p = cellOf (61 : Fin 125) := by
        simpa only [cell_id] using congrArg cellOf move61
      subst p
      have nextX : put (BitboardDefense.marks x2) (cellOf (61 : Fin 125)) =
          BitboardDefense.marks x7 := by
        rw [← BitboardDefense.marks_put]
        rfl
      have nextO : put (BitboardDefense.marks o2) (cellOf (121 : Fin 125)) =
          BitboardDefense.marks o7 := by
        rw [← BitboardDefense.marks_put]
        rfl
      rw [nextX]
      apply CounterDefense.reply_nonloss n _ _ (cellOf (121 : Fin 125))
      · exact board7_nonloss 0
      · exact (CounterDefense.vacant_cell x7 o2 (cellOf (121 : Fin 125))).mp (by decide +kernel)
      · intro m
        rw [nextO]
        exact board7_nonloss m
    · have peq : p = cellOf (121 : Fin 125) := by
        simpa only [cell_id] using congrArg cellOf move121
      subst p
      have nextX : put (BitboardDefense.marks x2) (cellOf (121 : Fin 125)) =
          BitboardDefense.marks x8 := by
        rw [← BitboardDefense.marks_put]
        rfl
      have nextO : put (BitboardDefense.marks o2) (cellOf (61 : Fin 125)) =
          BitboardDefense.marks o8 := by
        rw [← BitboardDefense.marks_put]
        rfl
      rw [nextX]
      apply CounterDefense.reply_nonloss n _ _ (cellOf (61 : Fin 125))
      · exact board8_nonloss 0
      · exact (CounterDefense.vacant_cell x8 o2 (cellOf (61 : Fin 125))).mp (by decide +kernel)
      · intro m
        rw [nextO]
        exact board8_nonloss m
    · exact impossible.elim

theorem board1_nonloss (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x1) (BitboardDefense.marks o1) := by
  apply ForcedCounter.two_endpoint_nonloss fuel _ _ (cellOf 24) (cellOf 100)
    (fun p => variants1.testBit (idOf p).val = true)
  · decide +kernel
  · exact (CounterDefense.vacant_cell x1 o1 (cellOf 24)).mp (by decide +kernel)
  · exact (CounterDefense.vacant_cell x1 o1 (cellOf 100)).mp (by decide +kernel)
  · intro p q _ selected legal
    exact ForcedCounter.across_safe_at x1 o1 variants1 quiet_safe1 p q selected legal
  · simpa only [counterO1, BitboardDefense.marks_put] using counter_wins1
  · simpa only [sourceX1_24, sourceO1_24, BitboardDefense.marks_put] using endpoint1_24
  · simpa only [sourceX1_100, sourceO1_100, BitboardDefense.marks_put] using endpoint1_100
  · intro p legal notQuiet n
    have alternatives := arrivals1 (idOf p) ((CounterDefense.vacant_cell x1 o1 p).mpr legal)
    rcases alternatives with selected | move61 | move121 | impossible
    · exact (notQuiet selected).elim
    · have peq : p = cellOf (61 : Fin 125) := by
        simpa only [cell_id] using congrArg cellOf move61
      subst p
      have nextX : put (BitboardDefense.marks x1) (cellOf (61 : Fin 125)) =
          BitboardDefense.marks x5 := by
        rw [← BitboardDefense.marks_put]
        rfl
      have nextO : put (BitboardDefense.marks o1) (cellOf (121 : Fin 125)) =
          BitboardDefense.marks o5 := by
        rw [← BitboardDefense.marks_put]
        rfl
      rw [nextX]
      apply CounterDefense.reply_nonloss n _ _ (cellOf (121 : Fin 125))
      · exact board5_nonloss 0
      · exact (CounterDefense.vacant_cell x5 o1 (cellOf (121 : Fin 125))).mp (by decide +kernel)
      · intro m
        rw [nextO]
        exact board5_nonloss m
    · have peq : p = cellOf (121 : Fin 125) := by
        simpa only [cell_id] using congrArg cellOf move121
      subst p
      have nextX : put (BitboardDefense.marks x1) (cellOf (121 : Fin 125)) =
          BitboardDefense.marks x6 := by
        rw [← BitboardDefense.marks_put]
        rfl
      have nextO : put (BitboardDefense.marks o1) (cellOf (61 : Fin 125)) =
          BitboardDefense.marks o6 := by
        rw [← BitboardDefense.marks_put]
        rfl
      rw [nextX]
      apply CounterDefense.reply_nonloss n _ _ (cellOf (61 : Fin 125))
      · exact board6_nonloss 0
      · exact (CounterDefense.vacant_cell x6 o1 (cellOf (61 : Fin 125))).mp (by decide +kernel)
      · intro m
        rw [nextO]
        exact board6_nonloss m
    · exact impossible.elim

theorem board0_nonloss (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x0) (BitboardDefense.marks o0) := by
  apply ForcedCounter.two_endpoint_nonloss fuel _ _ (cellOf 24) (cellOf 100)
    (fun p => variants0.testBit (idOf p).val = true)
  · decide +kernel
  · exact (CounterDefense.vacant_cell x0 o0 (cellOf 24)).mp (by decide +kernel)
  · exact (CounterDefense.vacant_cell x0 o0 (cellOf 100)).mp (by decide +kernel)
  · intro p q _ selected legal
    exact ForcedCounter.across_safe_at x0 o0 variants0 quiet_safe0 p q selected legal
  · simpa only [counterO0, BitboardDefense.marks_put] using counter_wins0
  · simpa only [sourceX0_24, sourceO0_24, BitboardDefense.marks_put] using endpoint0_24
  · simpa only [sourceX0_100, sourceO0_100, BitboardDefense.marks_put] using endpoint0_100
  · intro p legal notQuiet n
    have alternatives := arrivals0 (idOf p) ((CounterDefense.vacant_cell x0 o0 p).mpr legal)
    rcases alternatives with selected | move26 | move52 | move61 | move121 | impossible
    · exact (notQuiet selected).elim
    · have peq : p = cellOf (26 : Fin 125) := by
        simpa only [cell_id] using congrArg cellOf move26
      subst p
      have nextX : put (BitboardDefense.marks x0) (cellOf (26 : Fin 125)) =
          BitboardDefense.marks x1 := by
        rw [← BitboardDefense.marks_put]
        rfl
      have nextO : put (BitboardDefense.marks o0) (cellOf (52 : Fin 125)) =
          BitboardDefense.marks o1 := by
        rw [← BitboardDefense.marks_put]
        rfl
      rw [nextX]
      apply CounterDefense.reply_nonloss n _ _ (cellOf (52 : Fin 125))
      · exact board1_nonloss 0
      · exact (CounterDefense.vacant_cell x1 o0 (cellOf (52 : Fin 125))).mp (by decide +kernel)
      · intro m
        rw [nextO]
        exact board1_nonloss m
    · have peq : p = cellOf (52 : Fin 125) := by
        simpa only [cell_id] using congrArg cellOf move52
      subst p
      have nextX : put (BitboardDefense.marks x0) (cellOf (52 : Fin 125)) =
          BitboardDefense.marks x2 := by
        rw [← BitboardDefense.marks_put]
        rfl
      have nextO : put (BitboardDefense.marks o0) (cellOf (26 : Fin 125)) =
          BitboardDefense.marks o2 := by
        rw [← BitboardDefense.marks_put]
        rfl
      rw [nextX]
      apply CounterDefense.reply_nonloss n _ _ (cellOf (26 : Fin 125))
      · exact board2_nonloss 0
      · exact (CounterDefense.vacant_cell x2 o0 (cellOf (26 : Fin 125))).mp (by decide +kernel)
      · intro m
        rw [nextO]
        exact board2_nonloss m
    · have peq : p = cellOf (61 : Fin 125) := by
        simpa only [cell_id] using congrArg cellOf move61
      subst p
      have nextX : put (BitboardDefense.marks x0) (cellOf (61 : Fin 125)) =
          BitboardDefense.marks x3 := by
        rw [← BitboardDefense.marks_put]
        rfl
      have nextO : put (BitboardDefense.marks o0) (cellOf (121 : Fin 125)) =
          BitboardDefense.marks o3 := by
        rw [← BitboardDefense.marks_put]
        rfl
      rw [nextX]
      apply CounterDefense.reply_nonloss n _ _ (cellOf (121 : Fin 125))
      · exact board3_nonloss 0
      · exact (CounterDefense.vacant_cell x3 o0 (cellOf (121 : Fin 125))).mp (by decide +kernel)
      · intro m
        rw [nextO]
        exact board3_nonloss m
    · have peq : p = cellOf (121 : Fin 125) := by
        simpa only [cell_id] using congrArg cellOf move121
      subst p
      have nextX : put (BitboardDefense.marks x0) (cellOf (121 : Fin 125)) =
          BitboardDefense.marks x4 := by
        rw [← BitboardDefense.marks_put]
        rfl
      have nextO : put (BitboardDefense.marks o0) (cellOf (61 : Fin 125)) =
          BitboardDefense.marks o4 := by
        rw [← BitboardDefense.marks_put]
        rfl
      rw [nextX]
      apply CounterDefense.reply_nonloss n _ _ (cellOf (61 : Fin 125))
      · exact board4_nonloss 0
      · exact (CounterDefense.vacant_cell x4 o0 (cellOf (61 : Fin 125))).mp (by decide +kernel)
      · intro m
        rw [nextO]
        exact board4_nonloss m
    · exact impossible.elim

/-- The actual equal-turn board after playing O6=81. -/
theorem nonloss_after_O6 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks initialX)
      (BitboardDefense.marks (TicTacToe.Bitboard.put initialO setup)) :=
  board0_nonloss fuel

/-- The exact six-X/five-O entry has the legal nonlosing reply 81. -/
theorem nonloss_before_O6 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks initialX) (BitboardDefense.marks initialO) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf setup)
  · exact nonloss_after_O6 0
  · exact (CounterDefense.vacant_cell initialX initialO (cellOf setup)).mp (by decide +kernel)
  · intro n
    simpa only [BitboardDefense.marks_put] using nonloss_after_O6 n

def retimedO26 : Nat := 0x4010080200100010

/-- Reverse the forced 52/81 order at the exact X7 entry. -/
theorem retimed_26_nonloss (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x1) (BitboardDefense.marks retimedO26) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf setup)
  · exact board1_nonloss 0
  · exact (CounterDefense.vacant_cell x1 retimedO26 (cellOf setup)).mp (by decide +kernel)
  · intro n
    have same : put (BitboardDefense.marks retimedO26) (cellOf setup) =
        BitboardDefense.marks o1 := by
      rw [← BitboardDefense.marks_put]
      rfl
    rw [same]
    exact board1_nonloss n

def retimedO52 : Nat := 0x4000080204100010

/-- Reverse the forced 26/81 order at the exact X7 entry. -/
theorem retimed_52_nonloss (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x2) (BitboardDefense.marks retimedO52) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf setup)
  · exact board2_nonloss 0
  · exact (CounterDefense.vacant_cell x2 retimedO52 (cellOf setup)).mp (by decide +kernel)
  · intro n
    have same : put (BitboardDefense.marks retimedO52) (cellOf setup) =
        BitboardDefense.marks o2 := by
      rw [← BitboardDefense.marks_put]
      rfl
    rw [same]
    exact board2_nonloss n

def retimedO61 : Nat := 0x2000000000000004000080200100010

/-- Reverse the forced 121/81 order at the exact X7 entry. -/
theorem retimed_61_nonloss (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x3) (BitboardDefense.marks retimedO61) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf setup)
  · exact board3_nonloss 0
  · exact (CounterDefense.vacant_cell x3 retimedO61 (cellOf setup)).mp (by decide +kernel)
  · intro n
    have same : put (BitboardDefense.marks retimedO61) (cellOf setup) =
        BitboardDefense.marks o3 := by
      rw [← BitboardDefense.marks_put]
      rfl
    rw [same]
    exact board3_nonloss n

def retimedO121 : Nat := 0x6000080200100010

/-- Reverse the forced 61/81 order at the exact X7 entry. -/
theorem retimed_121_nonloss (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x4) (BitboardDefense.marks retimedO121) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf setup)
  · exact board4_nonloss 0
  · exact (CounterDefense.vacant_cell x4 retimedO121 (cellOf setup)).mp (by decide +kernel)
  · intro n
    have same : put (BitboardDefense.marks retimedO121) (cellOf setup) =
        BitboardDefense.marks o4 := by
      rw [← BitboardDefense.marks_put]
      rfl
    rw [same]
    exact board4_nonloss n


end FiveCube.Counter81Collision
