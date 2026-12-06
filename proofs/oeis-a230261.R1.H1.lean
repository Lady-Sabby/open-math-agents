import OMAReductions.R_oeis_a230261_R1
import Mathlib


theorem OMA.solution : OMA.R_oeis_a230261_R1.H1 := by
  intro n h1 h2
  obtain ⟨q, h⟩ : ∃ q, 0 < q ∧ (2 * n - 1 - q).Prime ∧ (2 * n - 1 - q + 6).Prime ∧ (q ^ 4 + 1).Prime ∧ q < 2 * n :=
    ⟨[2, 2, 4, 2, 2, 4, 2, 4, 6, 2, 4, 6, 20, 2, 4, 6, 2, 4, 2, 4, 6, 2, 4, 6, 2, 4, 6, 20, 2, 4, 6,
    2, 4, 6, 2, 4, 6, 20, 16, 2, 4, 6, 24, 20, 28, 24, 2, 4, 2, 2, 4, 2, 4, 6, 48, 16, 16, 20, 16,
    24, 20, 28, 24, 2, 4, 6, 56, 34, 46, 48][n-4]!, by interval_cases n <;> norm_num⟩
  exact ⟨_, q, h.1, h.2.1, h.2.2.1, h.2.2.2.1, by omega⟩
