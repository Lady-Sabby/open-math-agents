import OMAReductions.R_oeis_a276825_R1

theorem OMA.solution : OMA.R_oeis_a276825_R1.H1 := by
  have : ∀ n < 301, 1 < n → ∃ x < 7, 0 < x ∧ x ^ 3 < n ∧ (n - x ^ 3).primeFactorsList.length ≤ 2 := by
    decide +kernel
  intro n hn h
  obtain ⟨x, -, h1, h2, h3⟩ := this n (by omega) h
  exact ⟨x, _, h1, by omega, h3, by omega⟩
