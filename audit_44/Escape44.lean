import CollatzFormal.Elimination43

namespace Collatz.R44

theorem stageUnbounded (j L : ℕ) : ∃ n, L < n ∧ R43.K j n := by
  obtain ⟨n, hn, ho, h⟩ := R42.unbounded j j (max L 1)
  refine ⟨n, lt_of_le_of_lt (le_max_left _ _) hn,
    lt_of_le_of_lt (le_max_right _ _) hn, ho, ?_⟩
  rintro ⟨z, oz, zn, i, hi, b, hb, e⟩
  exact h i hi b (by omega) z zn oz e

/-- E12 uses no assumption that a candidate set has a least element. -/
theorem escapeIff : (∀ L : ℕ, ∃ j, ∀ n, R43.K j n → L < n) ↔ R42.full := by
  refine ⟨R43.escape, ?_⟩
  intro h L
  induction L with
  | zero =>
    exact ⟨0, fun _ hn => lt_trans Nat.zero_lt_one hn.1⟩
  | succ L ih =>
    obtain ⟨j, hj⟩ := ih
    obtain ⟨k, hk⟩ := not_forall.mp (R43.intersection.mpr h (L + 1))
    refine ⟨max j k, ?_⟩
    intro n hn
    have lower := hj n (R43.nested (le_max_left j k) hn)
    have ne : n ≠ L + 1 := by
      intro eq
      subst n
      exact hk (R43.nested (le_max_right j k) hn)
    omega

end Collatz.R44

#print axioms Collatz.R44.escapeIff
#print axioms Collatz.R44.stageUnbounded
