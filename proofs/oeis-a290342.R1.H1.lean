import OMAReductions.R_oeis_a290342_R1

theorem OMA.solution : OMA.R_oeis_a290342_R1.H1 := by
  have : ∀ n < 201, 2 < n → ∃ x < 15, ∃ y < 10, ∃ z < 8, 0 < y ∧ 0 < z ∧ x ^ 2 + 2 * y ^ 2 + z * (z + 1) / 2 = n := by
    decide +kernel
  intro n hn h
  obtain ⟨x, -, y, -, z, -, e⟩ := this n (by omega) h
  exact ⟨x, y, z, e⟩
