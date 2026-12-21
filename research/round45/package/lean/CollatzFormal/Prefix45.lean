import CollatzFormal.Definitions
import Mathlib.Data.Nat.ModEq

namespace Collatz.R45

set_option maxHeartbeats 1500000

def Pattern (n u I : ℕ) : Prop :=
  (∀ j<I, v (U^[j] n) = if j+1=u then 2 else 1) ∧
  ∀ j≤I, n ≤ U^[j] n

theorem ones (l k n : ℕ) (e : n+1=2^(l+1)*k) :
    (∀ j<l, v (U^[j] n)=1) ∧ (∀ j≤l, n≤U^[j] n) ∧
    U^[l] n+1=2*(3^l*k) := by
  induction l generalizing k n with
  | zero => simp at e; exact ⟨by simp,by simp,by simpa using e⟩
  | succ l ih =>
    have eq : n+1=4*(2^l*k) := by rw [e,pow_succ,pow_succ]; ring
    obtain ⟨y,ey⟩ : ∃ y, y+1=6*(2^l*k) := ⟨6*(2^l*k)-1,by omega⟩
    obtain ⟨a,b⟩ := uniqueStep (x:=n) (y:=y) (a:=1)
      (Nat.odd_iff.mpr (by omega)) (by rw [pow_one]; omega)
    subst y
    obtain ⟨v1,gr,last⟩ := ih (3*k) (U n) (by rw [ey,pow_succ]; ring)
    refine ⟨?_,?_,?_⟩
    · rintro (_|j) hj
      · exact a.symm
      · rw [Function.iterate_succ_apply]; exact v1 j (by omega)
    · rintro (_|j) hj
      · exact le_rfl
      · rw [Function.iterate_succ_apply]
        exact le_trans (by omega : n ≤ U n) (gr j (by omega))
    · rw [Function.iterate_succ_apply,last,pow_succ]; ring

theorem binary {u k n l : ℕ} (hu : 2≤u) (e : n+1=2^u*k)
    (d : 2^(l+2) ∣ 3^u*k+1) : Pattern n u (u+l) ∧ multiplicity 2 (n+1)=u := by
  obtain ⟨s,hs⟩ : ∃ s, u=s+1 := ⟨u-1,by omega⟩
  subst u
  obtain ⟨w,ew⟩ := d
  have eq : 3^(s+1)*k+1=4*(2^l*w) := by rw [ew,pow_succ,pow_succ]; ring
  obtain ⟨vx,gx,lx⟩ := ones s k n e
  have eq' : 3*(3^s*k)+1=4*(2^l*w) := by rw [← eq,pow_succ]; ring
  let y := U^[s] n
  change y+1=_ at lx
  obtain ⟨z,ez⟩ : ∃ z, z+1=2^(l+1)*w := by
    rw [pow_succ, mul_right_comm (2^l) 2 w]
    exact ⟨2*(2^l*w)-1,by omega⟩
  have ez' : z+1=2*(2^l*w) := by rw [ez,pow_succ]; ring
  obtain ⟨a,b⟩ := uniqueStep (x:=y) (y:=z) (a:=2)
    (Nat.odd_iff.mpr (by omega)) (by norm_num; omega)
  have last : U^[s+1] n=z := by rw [Function.iterate_succ_apply']; exact b.symm
  have large : 2*2^(s+1) ≤ 3^(s+1) := by
    obtain ⟨t,ht⟩ : ∃ t,s=t+1 := ⟨s-1,by omega⟩
    rw [ht, pow_succ,pow_succ,pow_succ 3,pow_succ 3]
    have := Nat.pow_le_pow_left (by decide : 2≤3) t
    omega
  have nz : n≤z := by
    have gg := Nat.mul_le_mul_right k large
    rw [mul_assoc,← e] at gg
    omega
  obtain ⟨vz,gz,_⟩ := ones l w z ez
  refine ⟨⟨?_,?_⟩,?_⟩
  · intro j hj
    split
    · next h => have : j=s := by omega
                subst j
                exact a.symm
    · next h =>
        by_cases c : j<s
        · exact vx j c
        · obtain ⟨t,ht⟩ : ∃ t,j=t+(s+1) := ⟨j-(s+1),by omega⟩
          rw [ht,Function.iterate_add_apply,last]
          exact vz t (by omega)
  · intro j hj
    by_cases c : j≤s
    · exact gx j c
    · obtain ⟨t,ht⟩ : ∃ t,j=t+(s+1) := ⟨j-(s+1),by omega⟩
      rw [ht,Function.iterate_add_apply,last]
      exact nz.trans (gz t (by omega))
  · apply multiplicity_eq_of_dvd_of_not_dvd ⟨k,e⟩
    rintro ⟨a,ha⟩
    rw [e,pow_succ _ (s+1),mul_assoc] at ha
    have h := Nat.eq_of_mul_eq_mul_left (show 0<2^(s+1) by positivity) ha
    rw [h,show 3^(s+1)*(2*a)=2*(3^(s+1)*a) by ring] at eq
    omega

theorem solve {a b : ℕ} (co : a.Coprime b) (v : ℕ) :
    ∃ k, a*k ≡ v [MOD b] := by
  obtain ⟨x,dx,ex⟩ := Nat.chineseRemainder co 0 v
  obtain ⟨k,hk⟩ := Nat.modEq_zero_iff_dvd.mp dx
  exact ⟨k,hk ▸ ex⟩

theorem simultaneous (u l R : ℕ) :
    ∃ a : ℕ, ∀ t : ℕ,
      let k := a + (2^(l+2)*3^(R+1))*t
      (2^(l+2) ∣ 3^u*k+1) ∧ (3^(R+1) ∣ (2^u*k-2)) ∧ (2^u*k ≡ 2 [MOD 3^(R+1)]) := by
  let M := 2^(l+2)
  let D := 3^(R+1)
  have cp : Nat.Coprime 2 3 := by decide
  obtain ⟨x,hx⟩ := solve (cp.symm.pow u (l+2)) (M-1)
  obtain ⟨y,hy⟩ := solve (cp.pow u (R+1)) 2
  obtain ⟨a,ax,ay⟩ := Nat.chineseRemainder (cp.pow (l+2) (R+1)) x y
  refine ⟨a,?_⟩
  intro t
  let k := a + (M*D)*t
  have km : k ≡ a [MOD M] := Nat.add_modEq_left_iff.mpr (dvd_mul_of_dvd_left (dvd_mul_right _ _) _)
  have kd : k ≡ a [MOD D] := Nat.add_modEq_left_iff.mpr (dvd_mul_of_dvd_left (dvd_mul_left _ _) _)
  have b : 3^u*k+1 ≡ M-1+1 [MOD M] := (((km.trans ax).mul_left _).trans hx).add_right _
  rw [Nat.sub_add_cancel (show 1≤M by unfold M; exact Nat.succ_le_of_lt (by positivity))] at b
  have c : 2^u*k ≡ 2 [MOD D] := ((kd.trans ay).mul_left _).trans hy
  refine ⟨Nat.modEq_zero_iff_dvd.mp (b.trans (dvd_refl M).modEq_zero_nat),?_,c⟩
  by_cases h : 2≤2^u*k
  · exact (Nat.modEq_iff_dvd' h).mp c.symm
  · change D ∣ 2^u*k-2
    rw [Nat.sub_eq_zero_of_le (by omega)]
    exact dvd_zero _

theorem starts (u I R L : ℕ) (hu : 2≤u) :
    ∃ n, L<n ∧ 1<n ∧ Odd n ∧ multiplicity 2 (n+1)=u ∧
      multiplicity 3 n=0 ∧ 3^R ∣ n-1 ∧ Pattern n u I := by
  obtain ⟨a,h⟩ := simultaneous u I R
  let k := a + (2^(I+2)*3^(R+1))*(L+3)
  obtain ⟨bin,ter,_⟩ := h (L+3)
  have hk : L+3 ≤ k := le_trans (Nat.le_mul_of_pos_left _ (by positivity : 0<2^(I+2)*3^(R+1))) (Nat.le_add_left _ _)
  have big := hk.trans (Nat.le_mul_of_pos_left k (by positivity : 0<2^u))
  let n := 2^u*k-1
  have e : n+1=2^u*k := by unfold n; omega
  have dv : 2 ∣ n+1 := by rw [e]; exact dvd_mul_of_dvd_left (dvd_pow_self _ (by omega)) _
  have g : 3^(R+1) ∣ n-1 := by
    rw [show n-1=2^u*k-2 by omega]
    exact ter
  have h3 : 3 ∣ n-1 := dvd_trans (dvd_pow_self _ (by omega)) g
  obtain ⟨⟨vx,gx⟩,mul⟩ := binary hu e (l:=I) bin
  refine ⟨n,by omega,by omega,Nat.odd_iff.mpr (by omega),mul,?_,
    dvd_trans (pow_dvd_pow _ (by omega : R≤R+1)) g,?_,?_⟩
  · apply multiplicity_eq_of_dvd_of_not_dvd
    · simp
    · change ¬ (3:ℕ) ∣ n; omega
  · exact fun j hj => vx j (by omega)
  · exact fun j hj => gx j (by omega)

end Collatz.R45
