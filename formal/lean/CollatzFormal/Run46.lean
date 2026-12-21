import CollatzFormal.Visits46
namespace Collatz.R46
set_option maxHeartbeats 6000000

theorem fourLength {N x y d s : ℕ} (pn : 0<N) (bx : Band N x) (by' : Band N y)
    (a : Leg x y d s) (h : 8*d=5*s+4) (l : 48≤d) (u : d≤68) : d=53 := by
  obtain ⟨L,H⟩ := limits pn bx by' a
  have choices : d=48 ∧ s=76 ∨ d=53 ∧ s=84 ∨ d=58 ∧ s=92 ∨
      d=63 ∧ s=100 ∨ d=68 ∧ s=108 := by omega
  rcases choices with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact False.elim ((by decide +kernel : ¬ _) L)
  · rfl
  all_goals exfalso; exact (by decide +kernel : ¬ _) H

theorem offset {N : ℕ} {x : ℕ → ℕ} (pn : 0<N) (i : ℕ)
    (b : ∀ j≤22, Band N (x j)) (D S : ℕ → ℕ)
    (step : ∀ j<22, D j+12≤D (j+1) ∧ D (j+1)≤D j+17)
    (leg : ∀ j k, j<k → k≤22 → ∃ d s, D k=D j+d ∧ S k=S j+s ∧
        Leg (x j) (x k) d s ∧ 8*d+ j=5*s+k) (hi : i≤18) :
    D (i+4)=D i+53 := by
  obtain ⟨d,s,e,_,a,h⟩ := leg i (i+4) (by omega) (by omega)
  have := step i (by omega)
  have := step (i+1) (by omega)
  have := step (i+2) (by omega)
  have := step (i+3) (by omega)
  norm_num [Nat.add_assoc] at *
  have := fourLength pn (b i (by omega)) (b (i+4) (by omega)) a (by omega) (by omega) (by omega)
  omega

theorem no22 {N : ℕ} {x : ℕ → ℕ} (pn : 0<N)
    (b : ∀ j≤22, Band N (x j)) (D S : ℕ → ℕ)
    (step : ∀ j<22, D j+12≤D (j+1) ∧ D (j+1)≤D j+17)
    (leg : ∀ j k, j<k → k≤22 → ∃ d s, D k=D j+d ∧ S k=S j+s ∧
        Leg (x j) (x k) d s ∧ 8*d+j=5*s+k) : False := by
  have t := fun i => offset pn i b D S step leg
  have f (i : ℕ) (hi : i≤3) : D (i+19) ≥ D i+253 := by
    obtain ⟨d,s,e,_,a,h⟩ := leg i (i+19) (by omega) (by omega)
    have := t i (by omega)
    have := t (i+4) (by omega)
    have := t (i+8) (by omega)
    have := t (i+12) (by omega)
    have := step (i+16) (by omega)
    have := step (i+17) (by omega)
    have := step (i+18) (by omega)
    by_contra! h'
    norm_num [Nat.add_assoc] at *
    have g : d=248 ∧ s=393 := by omega
    obtain ⟨l,r⟩ := g
    have low := (limits pn (b i (by omega)) (b (i+19) (by omega)) a).1
    rw [l,r] at low
    exact (by decide +kernel : ¬ _) low
  have g (i : ℕ) (hi : i≤3) : D (i+3) ≥ D i+41 := by
    have := f i hi
    have := t (i+3) (by omega)
    have := t (i+7) (by omega)
    have := t (i+11) (by omega)
    have := t (i+15) (by omega)
    norm_num [Nat.add_assoc] at *
    omega
  have := g 0 (by decide)
  have := g 1 (by decide)
  have := g 2 (by decide)
  have := g 3 (by decide)
  have := t 0 (by decide)
  have := t 1 (by decide)
  have := t 2 (by decide)
  norm_num at *
  omega
end Collatz.R46
