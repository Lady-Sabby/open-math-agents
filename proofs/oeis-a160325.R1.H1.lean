import OMAReductions.R_oeis_a160325_R1

theorem OMA.solution : OMA.R_oeis_a160325_R1.H1 := by
  have : ∀ n < 201, ∃ t < 20, ∃ j < 8, ∃ k < 12, t * (t + 1) / 2 + (2 * j) ^ 2 + k * (3 * k - 1) / 2 = n := by
    decide +kernel
  intro n hn
  obtain ⟨t, -, j, -, k, -, h⟩ := this n (by omega)
  exact ⟨t, j, k, h⟩
