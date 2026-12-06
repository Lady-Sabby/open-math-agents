import OMAReductions.R_oeis_a308566_R1


theorem OMA.solution : OMA.R_oeis_a308566_R1.H1 := by
  have : ∀ n < 201, 0 < n → ∃ w < 15, ∃ x < 15, ∃ y < 4, ∃ z < 4, w ^ 2 + x * (x + 1) + 4 ^ y * 5 ^ z = n := by
    decide +kernel
  intro n hn h
  obtain ⟨w, -, x, -, y, -, z, -, e⟩ := this n (by omega) h
  exact ⟨w, x, y, z, e⟩
