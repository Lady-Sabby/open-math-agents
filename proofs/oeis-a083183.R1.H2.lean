import OMAReductions.R_oeis_a083183_R1

set_option maxRecDepth 100000 in
theorem OMA.solution : OMA.R_oeis_a083183_R1.H2 := by
  intro p hp hle
  interval_cases p <;> norm_num at hp <;> norm_num <;> exact .of_reverse_eq rfl
