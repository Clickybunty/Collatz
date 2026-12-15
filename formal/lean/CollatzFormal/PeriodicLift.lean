import CollatzFormal.Lifts
import CollatzFormal.LocalJump

namespace Collatz
noncomputable section

theorem Schedule.boundB (s : Schedule) (k : ℕ) :
    B s.a k < 2^S s.a k * 2^S s.a k := by
  induction k with
  | zero => simp [B,S]
  | succ k ih =>
    let p := 2^S s.a k
    have pe : 0 < p := by unfold p; positivity
    have h : 2 ≤ 2^s.a k := by
      simpa using Nat.pow_le_pow_right (by decide : 0 < 2) (s.pos k)
    have g := Nat.mul_le_mul_left p h
    rw [B, show S s.a (k+1) = S s.a k + s.a k from Finset.sum_range_succ _ _,pow_add]
    apply lt_of_lt_of_le _ (Nat.mul_le_mul g g)
    change B s.a k < p*p at ih
    change 3*B s.a k + p < p*2*(p*2)
    nlinarith

namespace Word
variable (w : Word)
def sched : Schedule := ⟨w.a,w.pos⟩

theorem blockClose (hd : 0 < w.d) (j : ℕ) (hj : w.k ≤ j)
    (flat : w.sched.rep (j+w.k) = w.sched.rep j) :
    U^[w.k] (w.sched.rep j) = w.sched.rep j ∧ w.q = 1 := by
  let n := w.sched.rep j
  have o : Odd n := (w.sched.repSpec j).1
  have path : pattern w.a (j+w.k) n := by
    unfold n
    rw [← flat]
    exact (w.sched.repSpec _).2.2
  have back : pattern w.a j (U^[w.k] n) := by
    intro i hi
    rw [← Function.iterate_add_apply,path (i+w.k) (by omega),w.per]
  obtain ⟨t,ht⟩ := (w.sched.classIff _ j (oddAt o w.k)).mp back
  have e := (maskIff w.a n w.k _ o (oddAt o w.k) (fun i _ => w.pos i)).mpr
    ⟨rfl,fun i hi => path i (by omega)⟩
  have d : 2^S w.a w.k = w.d+3^w.k := by unfold d at *; omega
  have ret : U^[w.k] n = n := by
    by_cases z : t = 0
    · simpa [z] using ht
    have sm : S w.a w.k ≤ S w.a j := Finset.sum_le_sum_of_subset
      (Finset.range_mono hj)
    have m : 2^S w.a w.k ≤ w.sched.modulus j*t := by
      apply le_trans _ (Nat.le_mul_of_pos_right _ (by omega : 0 < t))
      change 2^S w.a w.k ≤ 2 * 2^S w.a j
      have := Nat.pow_le_pow_right (by decide : 0 < 2) sm
      omega
    change U^[w.k] n = n + _ at ht
    have low := Nat.mul_le_mul_left (2^S w.a w.k) m
    have b : B w.a w.k < 2^S w.a w.k * 2^S w.a w.k := w.sched.boundB w.k
    have r := Nat.mul_le_mul_right n (show 3^w.k ≤ 2^S w.a w.k by omega)
    rw [ht,mul_add] at e
    omega
  refine ⟨ret,(w.q_one hd).mpr ⟨n,?_⟩⟩
  rw [ret,d,add_mul] at e
  omega

theorem flatIff (pr : Primitive w) (hd : 0 < w.d) (j : ℕ) (hj : w.k+w.k ≤ j) :
    w.sched.rep (j+w.k) = w.sched.rep j ↔ w.q = 1 := by
  refine ⟨fun h => (w.blockClose hd j (by omega) h).2,?_⟩
  intro q
  have cast : D w.a w.k = (w.d:ℤ) := by
    unfold d at hd
    unfold D d
    rw [Int.ofNat_sub (by omega)]
    push_cast
    rfl
  have dv := (w.q_one hd).mp q
  obtain ⟨n,o,_,ret,_,path⟩ := (wordRealization w pr).mp (by
    rw [cast]
    exact ⟨by exact_mod_cast hd, by exact_mod_cast dv⟩)
  have e := (maskIff w.a n w.k n o o (fun i _ => w.pos i)).mpr ⟨ret,fun i _ => path i⟩
  have d : 2^S w.a w.k = w.d+3^w.k := by unfold d at *; omega
  rw [d,add_mul] at e
  have small : n < 2^S w.a w.k * 2^S w.a w.k := by
    apply lt_of_le_of_lt _ (w.sched.boundB w.k)
    have := Nat.le_mul_of_pos_left n hd
    change n ≤ B w.a w.k
    omega
  have twice : S w.a (w.k+w.k) = S w.a w.k + S w.a w.k := by
    rw [S,Finset.sum_range_add]
    simp only [Nat.add_comm w.k,w.per,S]
  have same (l : ℕ) (hl : w.k+w.k ≤ l) : w.sched.rep l = n := by
    apply w.sched.eventualRep o path
    have sm : S w.a (w.k+w.k) ≤ S w.a l := Finset.sum_le_sum_of_subset (Finset.range_mono hl)
    rw [twice] at sm
    have le := Nat.pow_le_pow_right (by decide : 0 < 2) sm
    rw [pow_add] at le
    change n < 2 * 2^S w.a l
    omega
  rw [same _ (by omega),same _ hj]

theorem flatHit (hd : 0 < w.d) (j : ℕ) (hj : w.k ≤ j)
    (flat : w.sched.rep (j+w.k) = w.sched.rep j) :
    C^[clockAt w.a w.k - 1] (w.sched.rep j) = 2*w.sched.rep j := by
  have sp := w.sched.repSpec j
  have h := (w.blockClose hd j hj flat).1
  have e := (maskIff w.a _ w.k _ sp.1 sp.1 (fun i _ => w.pos i)).mpr
    ⟨h,fun i hi => sp.2.2 i (by omega)⟩
  exact ((timedMask w.a _ w.k _ sp.1 sp.1 (fun i _ => w.pos i)
    (Nat.zero_lt_of_lt w.len)).mp e).1

end Word
end
end Collatz
