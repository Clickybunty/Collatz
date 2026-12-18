import CollatzFormal.Tables39
namespace Collatz.R39
open R37
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

def cells9 := (List.range row9.k).flatMap row9.grid

theorem cellsChecked : row9.grid 31=[1121,1145] ∧ cells9.length=105 ∧
    (cells9.all fun x => x%841 != 0 && (3*x+1)%229 != 0)=true := by
  decide +kernel

def Bad9 (x : {n // n ∈ row9.grid 31}) (q : ℕ) :=
  (q=229 ∧ 229 ∣ x.val ∧ ∀ z ∈ cells9, ¬229 ∣ 3*z+1) ∨
  (q=841 ∧ 841 ∣ 3*x.val+1 ∧ ∀ z ∈ cells9, ¬841 ∣ z)

theorem minimal9 : conflict Bad9 {229,841} ∧
    ∀ Q, conflict Bad9 Q → 2 ≤ Q.card := by
  have clean (z) (hz : z ∈ cells9) : ¬841 ∣ z ∧ ¬229 ∣ 3*z+1 := by
    have e := List.all_eq_true.mp cellsChecked.2.2 z hz
    simpa only [Bool.and_eq_true,bne_iff_ne,Nat.dvd_iff_mod_eq_zero] using e
  constructor
  · intro x
    by_cases h : 229 ∣ x.val
    · exact ⟨229,by simp,Or.inl ⟨rfl,h,fun z hz => (clean z hz).2⟩⟩
    have g : x.val=1121 ∨ x.val=1145 := by
      simpa only [cellsChecked.1,List.mem_cons,List.not_mem_nil,or_false] using x.property
    exact ⟨841,by simp,Or.inr ⟨rfl,Classical.byContradiction fun t => squareCut _ g h t,
      fun z hz => (clean z hz).1⟩⟩
  · intro Q h
    obtain ⟨p,hp,e⟩ := h ⟨1121,by rw [cellsChecked.1]; simp⟩
    obtain ⟨q,hq,f⟩ := h ⟨1145,by rw [cellsChecked.1]; simp⟩
    have a : p=841 := e.elim (fun t => False.elim ((by decide : ¬229 ∣ 1121) t.2.1)) And.left
    have b : q=229 := f.elim And.left (fun t => False.elim ((by decide : ¬841 ∣ 3*1145+1) t.2.1))
    have sub : ({p,q} : Finset ℕ) ⊆ Q := by
      intro z hz
      simp only [Finset.mem_insert,Finset.mem_singleton] at hz
      rcases hz with rfl|rfl
      · exact hp
      · exact hq
    have r := Finset.card_le_card sub
    rw [a,b] at r
    exact le_trans (by decide : 2 ≤ ({841,229} : Finset ℕ).card) r

end Collatz.R39
