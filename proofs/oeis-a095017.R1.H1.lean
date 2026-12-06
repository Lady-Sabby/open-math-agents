import OMAReductions.R_oeis_a095017_R1
import Mathlib.Tactic.NormNum.Prime

theorem OMA.solution : OMA.R_oeis_a095017_R1.H1 := by
  intro n h1 h2
  refine ⟨[3, 5, 11, 17, 41, 71, 137, 269, 521, 1031, 2081, 4127, 8219, 16451, 32801, 65537, 131111,
    262151, 524351, 1048889, 2097257, 4194581, 8388617, 16777289][n-1]!, ?_⟩
  interval_cases n <;> norm_num
