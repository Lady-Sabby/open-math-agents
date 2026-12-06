import OMAReductions.R_oeis_a275656_R1

theorem OMA.solution : OMA.R_oeis_a275656_R1.H1 := by
  have : ∀ n < 201, 0 < n → ∃ k < 4, ∃ x < 9, ∃ y < 10, ∃ z < 15, x ≤ y ∧ y ≤ z ∧ 4 ^ k * (1 + x ^ 2 + y ^ 2) + z ^ 2 = n := by
    decide +kernel
  intro n hn h
  obtain ⟨k, -, x, -, y, -, z, -, e⟩ := this n (by omega) h
  exact ⟨k, x, y, z, e⟩
