import OMAStatements.S_oeis_a224217

theorem OMA.solution : type_of% @OMA.S_oeis_a224217.main := by
  intro b hp
  obtain ⟨q, r, hr, rfl⟩ : ∃ q r, r < 6 ∧ b = 6 * q + r :=
    ⟨_, _, Nat.mod_lt b (by norm_num), (Nat.div_add_mod b 6).symm⟩
  have := hp.eq_one_or_self_of_dvd 2
  have := hp.eq_one_or_self_of_dvd 3
  interval_cases r <;> simp_all [Nat.dvd_iff_mod_eq_zero, Nat.add_mod, Nat.pow_mod, Nat.mul_mod] <;> omega
