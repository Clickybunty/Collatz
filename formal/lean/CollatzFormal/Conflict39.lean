import CollatzFormal.Bridge39

namespace Collatz.R39
open Finset

-- A choice t meets a test p exactly when bad t p is false.
def conflict {T : Type} (bad : T → ℕ → Prop) (P : Finset ℕ) :=
  ∀ t, ∃ p ∈ P, bad t p

theorem lowerCertificate {T : Type} (bad : T → ℕ → Prop) (P : Finset ℕ)
    (h : conflict bad P) {r : ℕ} (w : Fin r → T)
    (disjoint : ∀ i j p, bad (w i) p → bad (w j) p → i=j) : r ≤ P.card := by
  classical
  choose f mem fail using fun i => h (w i)
  let g : Fin r → P := fun i => ⟨f i,mem i⟩
  have inj : Function.Injective g := by
    intro i j e
    have eq : f i=f j := congrArg Subtype.val e
    exact disjoint i j (f i) (fail i) (eq.symm ▸ fail j)
  simpa using Fintype.card_le_of_injective g inj

theorem minimalCertificate {T : Type} (bad : T → ℕ → Prop) (P : Finset ℕ)
    (upper : conflict bad P) (pool : Set T)
    (lower : ∀ Q : Finset ℕ, Q.card < P.card → ∃ t ∈ pool, ∀ p ∈ Q, ¬bad t p) :
    conflict bad P ∧ ∀ Q, conflict bad Q → P.card ≤ Q.card := by
  refine ⟨upper,?_⟩
  intro Q h
  by_contra! l
  obtain ⟨t,_,ok⟩ := lower Q l
  obtain ⟨p,hp,e⟩ := h t
  exact ok p hp e

-- Row 9 after projecting onto the four balances.
-- a,b,c,d,e,f are indicators of 1595,1121,1295,1943,2407,2455.
theorem fourCut (a b c d e f : ℤ) (hc : 0 ≤ c) (hd : d ≤ 1) (hf : 0 ≤ f)
    (p29 : -a+2*b+c-d-e+f=0) (p157 : e=0) (p229 : b-1=0)
    (p2393 : a=0) : False := by omega

theorem squareCut (t : ℕ) (cell : t=1121 ∨ t=1145)
    (no229 : ¬229 ∣ t) (noSquare : ¬29^2 ∣ 3*t+1) : False := by
  rcases cell with rfl|rfl
  · exact noSquare (by decide)
  · exact no229 (by decide)

-- A residue pairing can only overshoot if the target interval is short.
theorem liftLower {n q x y : ℕ} (lo : n ≤ y) (hi : x < n+q)
    (phase : x ≡ y [MOD q]) : x ≤ y := by
  by_contra! h
  have d : q ∣ x-y := (Nat.modEq_iff_dvd' h.le).mp phase.symm
  have := Nat.le_of_dvd (by omega : 0 < x-y) d
  omega

theorem noWrap {n q k : ℕ} (x y : ℕ → ℕ)
    (lo : ∀ i<k, n ≤ y i) (hi : ∀ i<k, x i < n+q)
    (phase : ∀ i<k, x i ≡ y i [MOD q])
    (mass : ∑ i ∈ range k, y i ≤ ∑ i ∈ range k, x i) :
    ∀ i<k, x i=y i := by
  have le (i) (h : i ∈ range k) := liftLower (lo i (mem_range.mp h))
    (hi i (mem_range.mp h)) (phase i (mem_range.mp h))
  intro i hi'
  by_contra h
  have m := mem_range.mpr hi'
  exact (not_lt_of_ge mass) (sum_lt_sum le ⟨i,m,lt_of_le_of_ne (le i m) h⟩)

theorem moment {w : Word} (c : Cycle w) (F : ℕ → ℤ) :
    ∑ i ∈ range w.k, F (U (c.x i)) = ∑ i ∈ range w.k, F (c.x i) := by
  have e (i : ℕ) : U (c.x i)=c.x (i+1) := (uniqueStep (c.odd _) (c.step i)).2.symm
  simp only [e]
  have eq := (sum_range_succ' (fun i => F (c.x i)) w.k).symm.trans
    (sum_range_succ (fun i => F (c.x i)) w.k)
  have r : c.x w.k=c.x 0 := by simpa using c.per 0
  rw [r] at eq
  exact add_right_cancel eq

theorem layers {w : Word} (c : Cycle w) (q r : ℕ) :
    ∑ i ∈ range w.k, (if U (c.x i)%q=r then (1:ℤ) else 0) =
    ∑ i ∈ range w.k, (if c.x i%q=r then (1:ℤ) else 0) :=
  moment c (fun t => if t%q=r then 1 else 0)

end Collatz.R39
