import OMAReductions.R_oeis_a350021_R1

theorem OMA.solution : OMA.R_oeis_a350021_R1.H1 := by
  have : ∀ n < 251, 0 < n → ∃ w < 4, ∃ y < 16, ∃ k < 8, ∃ z < 16, w ^ 4 + (y + 2 ^ k) ^ 2 + y ^ 2 + z ^ 2 = n := by
    decide +kernel
  intro n h0 hn
  obtain ⟨w, -, y, -, k, -, z, -, h⟩ := this n (by omega) h0
  exact ⟨w, _, y, z, k, rfl, h⟩
