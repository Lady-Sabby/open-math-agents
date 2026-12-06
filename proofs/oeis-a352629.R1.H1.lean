import OMAReductions.R_oeis_a352629_R1

theorem OMA.solution : OMA.R_oeis_a352629_R1.H1 := by
  have : ∀ n < 201, ∃ a < 15, ∃ b < 11, ∃ c < 4, ∃ d < 3, a ^ 2 + 2 * b ^ 2 + c ^ 4 + 9 * d ^ 4 + 3 * c ^ 2 * d ^ 2 = n := by
    decide +kernel
  intro n hn
  obtain ⟨a, -, b, -, c, -, d, -, e⟩ := this n (by omega)
  exact ⟨a, b, c, d, e⟩
