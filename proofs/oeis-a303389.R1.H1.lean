import OMAReductions.R_oeis_a303389_R1

theorem OMA.solution : OMA.R_oeis_a303389_R1.H1 := by
  have : ∀ n < 201, 1 < n → ∃ a < 20, ∃ b < 20, ∃ c < 4, ∃ d < 4, a * (a + 1) / 2 + b * (b + 1) / 2 + 5 ^ c + 5 ^ d = n := by
    decide +kernel
  intro n hn h
  obtain ⟨a, -, b, -, c, -, d, -, e⟩ := this n (by omega) h
  exact ⟨a, b, c, d, e⟩
