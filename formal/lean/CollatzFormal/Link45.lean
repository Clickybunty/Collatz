import CollatzFormal.Adaptive45
import CollatzFormal.Elimination43

namespace Collatz.R45

theorem unboundedWindow (n : ℕ) : (∃ I R, Window n I R) ↔ R42.join n := by
  constructor
  · rintro ⟨_,_,z,i,b,_,_,_,o,l,e⟩
    exact ⟨z,o,l,i,b,e⟩
  · rintro ⟨z,o,l,i,b,e⟩
    exact ⟨i,b,z,i,b,le_rfl,by omega,by have := Nat.odd_iff.mp o; omega,o,l,e⟩

theorem inductionStep {n I R : ℕ} (p : R43.P (n-1)) (o : Odd n)
    (w : Window n I R) : reachesOne n :=
  R43.fromJoin p o ((unboundedWindow n).mp ⟨I,R,w⟩)

theorem refinedStage (j L : ℕ) : ∃ n, L<n ∧ uval n=2 ∧ rval n=0 ∧ R43.K j n := by
  obtain ⟨n,l,p,o,u,r,h⟩ := fixedPair j j L
  refine ⟨n,l,u,r,p,o,?_⟩
  rintro ⟨z,oz,zn,i,hi,b,hb,e⟩
  exact h i hi b (by omega) z (by have := Nat.odd_iff.mp oz; omega) oz zn e

end Collatz.R45
