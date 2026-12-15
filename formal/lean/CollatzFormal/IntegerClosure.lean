import CollatzFormal.Words

namespace Collatz
namespace Word
variable (w : Word)

theorem top_zero : w.top 0 = B w.a w.k := by
  rw [top,show w.rot 0 = w.a by funext j; simp [rot]]

theorem oddD (hd : 0 < w.d) : Odd w.d := by
  have h := w.shift 0 hd
  have o := Nat.odd_iff.mp (w.oddTop 0)
  obtain ⟨m,hm⟩ := Nat.exists_eq_succ_of_ne_zero (w.pos 0).ne'
  rw [hm,pow_succ,mul_right_comm] at h
  rw [Nat.odd_iff]
  omega

theorem divides {p : ℕ} (hd : 0 < w.d) (pd : p ∣ w.d) (pb : p ∣ B w.a w.k)
    (i : ℕ) : p ∣ w.top i := by
  induction i with
  | zero => rwa [top_zero]
  | succ i ih =>
    have odd : Odd p := by
      obtain ⟨b,hb⟩ := pd
      have o := w.oddD hd
      rw [hb] at o
      exact (Nat.odd_mul.mp o).1
    apply ((Nat.coprime_two_left.mpr odd).symm.pow_right (w.a i)).dvd_of_dvd_mul_left
    rw [shift _ _ hd]
    exact dvd_add (dvd_mul_of_dvd_right ih _) pd

def g := Nat.gcd w.d (B w.a w.k)
def q := w.d / w.g
def z (i : ℕ) := w.top i / w.g

theorem gp (hd : 0 < w.d) : 0 < w.g := Nat.gcd_pos_of_pos_left _ hd
theorem gz (hd : 0 < w.d) (i : ℕ) : w.g*w.z i = w.top i :=
  Nat.mul_div_cancel' (w.divides hd (Nat.gcd_dvd_left ..) (Nat.gcd_dvd_right ..) i)
theorem gq : w.g*w.q = w.d := Nat.mul_div_cancel' (Nat.gcd_dvd_left ..)

theorem q_one (hd : 0 < w.d) : w.q = 1 ↔ w.d ∣ B w.a w.k := by
  have h := w.gq
  constructor
  · intro eq
    rw [eq,mul_one] at h
    exact h ▸ (show w.g ∣ B w.a w.k from Nat.gcd_dvd_right ..)
  · intro hdiv
    apply Nat.mul_left_cancel (w.gp hd)
    rw [gq,mul_one]
    exact (Nat.gcd_eq_left hdiv).symm

theorem oddZ (hd : 0 < w.d) (i : ℕ) : Odd (w.z i) := by
  have o := w.oddTop i
  rw [← w.gz hd i] at o
  exact (Nat.odd_mul.mp o).2

theorem normalized (hd : 0 < w.d) (i : ℕ) :
    2^w.a i*w.z (i+1) = 3*w.z i+w.q := by
  apply Nat.mul_left_cancel (w.gp hd)
  rw [mul_add,mul_left_comm w.g 3,mul_left_comm w.g (2^_),gz _ hd,gz _ hd,gq,shift _ _ hd]

theorem coprime (hd : 0 < w.d) (i : ℕ) : Nat.Coprime w.q (w.z i) := by
  have back (j : ℕ) (h : Nat.Coprime w.q (w.z (j+1))) : Nat.Coprime w.q (w.z j) := by
    let p := Nat.gcd w.q (w.z j)
    have pq : p ∣ w.q := Nat.gcd_dvd_left ..
    have op : Odd p := by
      obtain ⟨b,hb⟩ := pq
      have o := w.oddD hd
      rw [← w.gq,hb] at o
      exact (Nat.odd_mul.mp (Nat.odd_mul.mp o).2).1
    have ph : p ∣ 2^w.a j*w.z (j+1) := by
      rw [w.normalized hd]
      exact dvd_add (dvd_mul_of_dvd_right (Nat.gcd_dvd_right ..) _) pq
    have pz := ((Nat.coprime_two_left.mpr op).symm.pow_right _).dvd_of_dvd_mul_left ph
    apply Nat.eq_one_of_dvd_one
    rw [← h.gcd_eq_one]
    exact Nat.dvd_gcd pq pz
  have endpt (n : ℕ) : w.top (w.k*n) = w.top 0 := by
    induction n with
    | zero => simp
    | succ n ih => rw [Nat.mul_succ,perTop,ih]
  have aux (n j : ℕ) (e : j+n = w.k*i) : Nat.Coprime w.q (w.z j) := by
    induction n generalizing j with
    | zero =>
      rw [z,show j = w.k*i by omega,endpt,top_zero]
      exact Nat.coprime_div_gcd_div_gcd (w.gp hd)
    | succ n ih => exact back j (ih (j+1) (by omega))
  exact aux (w.k*i-i) i (by have := w.len; nlinarith [Nat.sub_add_cancel (show i ≤ w.k*i by nlinarith)])

theorem G03 (prim : Primitive w) :
    Nonempty (Cycle w) ↔ 0 < D w.a w.k ∧ D w.a w.k ∣ (B w.a w.k : ℤ) := by
  have cast : (w.d : ℤ) = D w.a w.k ∨ w.d = 0 := by
    unfold d D
    by_cases h : 3^w.k ≤ 2^S w.a w.k
    · left
      rw [Int.ofNat_sub h]
      simp
    · right; omega
  constructor
  · rintro ⟨c⟩
    have h := (closure w.a c.x w.k (fun i _ => c.step i)).mp (by simpa using c.per 0)
    have o := Nat.odd_iff.mp (w.oddTop 0)
    rw [top_zero] at o
    refine ⟨?_,⟨c.x 0,h.symm⟩⟩
    by_contra! h0
    have := mul_nonpos_of_nonpos_of_nonneg h0 (Int.natCast_nonneg (c.x 0))
    omega
  · rintro ⟨h,hb⟩
    have hd : 0 < w.d := by
      unfold D at h
      unfold d
      apply Nat.sub_pos_of_lt
      exact_mod_cast sub_pos.mp h
    rw [← cast.resolve_right hd.ne'] at hb
    have q1 := (w.q_one hd).mpr (by exact_mod_cast hb)
    have step (i : ℕ) : 2^w.a i*w.z (i+1) = 3*w.z i+1 := by rw [normalized _ hd,q1]
    have det (i : ℕ) := uniqueStep (w.oddZ hd (i+1)) (step i)
    have inj (i j : ℕ) (hi : i < w.k) (hj : j < w.k) (e : w.z i = w.z j) : i = j := by
      apply prim i j hi hj
      intro n
      have eq : w.z (i+n) = w.z (j+n) := by
        induction n with
        | zero => exact e
        | succ n ih => rw [← Nat.add_assoc,← Nat.add_assoc j,(det _).2,(det (j+n)).2,ih]
      rw [(det _).1,(det (j+n)).1,eq]
    have per (i : ℕ) : w.z (i+w.k) = w.z i := by simp [z,perTop]
    refine ⟨⟨w.z,?_,w.oddZ hd,step,per,inj⟩⟩
    intro i
    have o := Nat.odd_iff.mp (w.oddZ hd i)
    by_contra! he
    have one : w.z i = 1 := by omega
    have f : U 1 = 1 := (uniqueStep (a := 2) (x := 1) (y := 1) (by decide) (by decide)).2.symm
    have stay (n : ℕ) : w.z (i+n) = 1 := by
      induction n with
      | zero => exact one
      | succ n ih => rw [← Nat.add_assoc,(det _).2,ih,f]
    have ret (n : ℕ) : w.z (w.k*n) = w.z 0 := by
      induction n with
      | zero => simp
      | succ n ih => rw [Nat.mul_succ,per,ih]
    have hk := w.len
    have le : i ≤ w.k*i := by nlinarith
    have e0 := stay (w.k*i-i)
    rw [Nat.add_sub_of_le le,ret] at e0
    exact Nat.zero_ne_one (inj 0 1 (by omega) hk (by rw [(det 0).2,e0,f]))
end Word
end Collatz
