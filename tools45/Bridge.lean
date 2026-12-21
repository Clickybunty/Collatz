import Escape44
import CollatzFormal.Link45
namespace Collatz.R45
theorem stagesAndEscape :
    (∀ j L : ℕ, ∃ n, L<n ∧ uval n=2 ∧ rval n=0 ∧ R43.K j n) ∧
    ((∀ L : ℕ, ∃ j, ∀ n, R43.K j n → L<n) ↔ R42.full) :=
  ⟨refinedStage,R44.escapeIff⟩
#print axioms stagesAndEscape
end Collatz.R45
