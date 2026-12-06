import OMAReductions.R_oeis_a062251_R1


theorem OMA.solution : OMA.R_oeis_a062251_R1.H1 := by
  intro n hn h1
  obtain ⟨q, h, k⟩ : ∃ q, (n * (q + 1) - 1).Prime ∧ q.Prime :=
    ⟨[2, 2, 3, 2, 3, 2, 5, 2, 5, 2, 3, 3, 7, 2, 3, 2, 3, 2, 5, 2, 3, 5, 5, 2, 5, 3, 3, 2, 5, 2, 13,
    3, 3, 2, 3, 2, 11, 2, 5, 5, 3, 3, 5, 2, 3, 2, 5, 3, 5, 2, 19, 5, 3, 7, 7, 2, 3, 2, 5, 2, 7,
    11, 3, 2, 5, 2, 5, 3, 11, 5, 3, 5, 13, 5, 5, 2, 3, 2, 7, 2, 7, 5, 3, 2, 5, 2, 3, 2, 17, 2, 7,
    3, 5, 2, 3, 3, 11, 2, 5, 5][n-1]!, by interval_cases n <;> norm_num⟩
  exact ⟨_, q, h, k, by have := h.two_le; omega⟩
