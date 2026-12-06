import OMAReductions.R_oeis_a352632_R1

theorem OMA.solution : OMA.R_oeis_a352632_R1.H1 := by
  have : ∀ n < 201, 0 < n → ∃ a < 11, ∃ b < 10, ∃ c < 4, ∃ d < 4, 0 < a ∧ (a + b) * (a + 2 * b) + c ^ 4 + 2 * d ^ 4 = n := by
    decide +kernel
  intro n hn h
  obtain ⟨a, -, b, -, c, -, d, -, e⟩ := this n (by omega) h
  exact ⟨a, b, c, d, e⟩
