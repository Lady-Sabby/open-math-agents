import OMAReductions.R_oeis_a303235_R1

theorem OMA.solution : OMA.R_oeis_a303235_R1.H1 := by
  have : ∀ n < 201, 1 < n → ∃ x < 8, ∃ y < 8, ∃ a < 20, ∃ b < 20, x ≤ y ∧
      n = 2 ^ x + 2 ^ y + a * (a + 1) / 2 + b * (b + 1) / 2 := by
    decide +kernel
  intro n hn h
  obtain ⟨x, -, y, -, a, -, b, -, e⟩ := this n (by omega) h
  exact ⟨x, y, a, b, e⟩
