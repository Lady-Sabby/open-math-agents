import OMAReductions.R_oeis_a072341_R1

open OMA.S_oeis_a072341

set_option maxHeartbeats 0 in
theorem OMA.solution : OMA.R_oeis_a072341_R1.H1 := by
  intro n hn h1
  refine ⟨[1, 2, 1, 4, 1, 1, 2, 2, 4, 1, 1, 1, 2, 3, 3, 10, 1, 2, 2, 1, 3, 1, 3, 1, 10, 1, 1, 2, 1, 1, 3, 2, 2, 2, 2, 6, 5, 1, 2, 2, 1, 1, 2, 4, 1, 1, 2, 3, 4, 4, 1, 2, 2, 2, 1, 2, 3, 2, 1, 2][n-1]!, ?_⟩
  interval_cases n <;> decide +kernel
