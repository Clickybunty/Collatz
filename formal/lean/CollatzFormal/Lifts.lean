import CollatzFormal.Distribution
import CollatzFormal.OrbitDrift

namespace Collatz
noncomputable section

structure Schedule where
  a : ℕ → ℕ
  pos : ∀ i, 0 < a i

namespace Schedule
variable (s : Schedule)

def idx (k : ℕ) := Classical.choose (patternClass s.a k (fun i _ => s.pos i))
def modulus (k : ℕ) := 2 * 2^S s.a k
def rep (k : ℕ) := 2*s.idx k+1
def Stable := ∃ n K, ∀ k ≥ K, s.rep k = n
def Jumps := ∀ K, ∃ k ≥ K, s.rep k < s.rep (k+1)
def Low := ∀ k, 3^k * 2^S s.a k ≤ 10^k

theorem size (k : ℕ) : k ≤ S s.a k := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [show S s.a (k+1) = S s.a k + s.a k from Finset.sum_range_succ _ _]
    have := s.pos k
    omega

theorem repSpec (k : ℕ) :
    Odd (s.rep k) ∧ s.rep k < s.modulus k ∧ pattern s.a k (s.rep k) := by
  have e := Classical.choose_spec (patternClass s.a k (fun i _ => s.pos i))
  change s.idx k < 2^S s.a k ∧ ∀ j, pattern s.a k (2*j+1) ↔ j%2^S s.a k = s.idx k at e
  exact ⟨⟨s.idx k,rfl⟩,by unfold rep modulus; omega,(e.2 _).mpr (Nat.mod_eq_of_lt e.1)⟩

theorem classIff (n k : ℕ) (o : Odd n) :
    pattern s.a k n ↔ ∃ t : ℕ, n = s.rep k + s.modulus k*t := by
  obtain ⟨j,rfl⟩ := o
  have e := Classical.choose_spec (patternClass s.a k (fun i _ => s.pos i))
  change s.idx k < 2^S s.a k ∧ ∀ j, pattern s.a k (2*j+1) ↔ j%2^S s.a k = s.idx k at e
  rw [e.2]
  unfold rep modulus
  constructor
  · intro h
    refine ⟨j/2^S s.a k,?_⟩
    rw [mul_assoc]
    have := Nat.mod_add_div j (2^S s.a k)
    omega
  · rintro ⟨t,h⟩
    rw [mul_assoc] at h
    rw [show j = s.idx k + 2^S s.a k*t by omega,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt e.1]

theorem leastRep {n k : ℕ} (o : Odd n) (p : pattern s.a k n) :
    s.rep k ≤ n := by
  obtain ⟨_,h⟩ := (s.classIff n k o).mp p
  omega

theorem nested {k l : ℕ} (h : k ≤ l) :
    ∃ t : ℕ, s.rep l = s.rep k + s.modulus k*t := by
  have b := s.repSpec l
  exact (s.classIff _ _ b.1).mp (fun i hi => b.2.2 i (by omega))

theorem increasing : Monotone s.rep := by
  intro k l h
  obtain ⟨_,e⟩ := s.nested h
  omega

theorem digit (k : ℕ) :
    ∃ t < 2^s.a k, s.rep (k+1) = s.rep k + s.modulus k*t := by
  obtain ⟨t,e⟩ := s.nested (Nat.le_succ k)
  change s.rep (k+1) = _ at e
  refine ⟨t,?_,e⟩
  have h := (s.repSpec (k+1)).2.1
  rw [show s.modulus (k+1) = s.modulus k * 2^s.a k by
    unfold modulus
    rw [show S s.a (k+1) = S s.a k + s.a k from Finset.sum_range_succ _ _,pow_add,mul_assoc]] at h
  by_contra! g
  have := Nat.mul_le_mul_left (s.modulus k) g
  omega

theorem stay (k : ℕ) :
    s.rep (k+1) = s.rep k ↔ v (U^[k] (s.rep k)) = s.a k := by
  constructor
  · intro h
    rw [← h]
    exact (s.repSpec (k+1)).2.2 k (by omega)
  · intro h
    have e := s.repSpec k
    apply le_antisymm _ (s.increasing (Nat.le_succ k))
    apply s.leastRep e.1
    intro i hi
    by_cases q : i = k
    · exact q ▸ h
    exact e.2.2 _ (by omega)

theorem eventualRep {n : ℕ} (o : Odd n) (p : ∀ i, v (U^[i] n) = s.a i)
    (k : ℕ) (b : n < s.modulus k) : s.rep k = n := by
  obtain ⟨t,h⟩ := (s.classIff n k o).mp (fun i _ => p i)
  by_cases z : t = 0
  · simpa [z] using h.symm
  have := Nat.le_mul_of_pos_right (s.modulus k) (by omega : 0 < t)
  omega

theorem stableIff : s.Stable ↔ ∃ n, Odd n ∧ ∀ i, v (U^[i] n) = s.a i := by
  constructor
  · rintro ⟨n,K,h⟩
    refine ⟨n,by rw [← h K le_rfl]; exact (s.repSpec K).1,fun i => ?_⟩
    rw [← h (K+i+1) (by omega)]
    exact (s.repSpec _).2.2 i (by omega)
  · rintro ⟨n,o,p⟩
    refine ⟨n,n,fun k hk => s.eventualRep o p k ?_⟩
    have h : S s.a k < 2^S s.a k := Nat.lt_two_pow_self
    have := s.size k
    unfold modulus
    omega

theorem jumpsIff : s.Jumps ↔ ¬ s.Stable := by
  constructor
  · rintro h ⟨_,K,e⟩
    obtain ⟨k,hk,g⟩ := h K
    rw [e k hk,e _ (by omega)] at g
    omega
  · intro h K
    by_contra! b
    apply h
    refine ⟨s.rep K,K,fun k hk => ?_⟩
    induction k, hk using Nat.le_induction with
    | base => rfl
    | succ k hk ih => exact (le_antisymm (b k hk) (s.increasing (Nat.le_succ k))).trans ih
end Schedule

def Exceptional (n : ℕ) := Odd n ∧ 1 < n ∧ ∀ k, 3^k*2^budgetAt n k ≤ 10^k

theorem emptyExceptional :
    (∀ n : ℕ, 0 < n → reachesOne n) ↔ ∀ n, ¬ Exceptional n := by
  rw [universalBalance]
  unfold Exceptional
  simp only [not_and,not_forall,not_le]

theorem lowJumps :
    (∀ n : ℕ, 0 < n → reachesOne n) ↔ ∀ s : Schedule, s.Low → s.Jumps := by
  rw [emptyExceptional]
  constructor
  · intro h s l
    rw [s.jumpsIff,s.stableIff]
    rintro ⟨n,o,p⟩
    have z : 1 < n := by
      have b := l 1
      simp [S,← p] at b
      by_cases e : n = 1
      · simp [e,v_one] at b
      rw [Nat.odd_iff] at o
      omega
    apply h n
    refine ⟨o,z,fun k => ?_⟩
    unfold budgetAt
    rw [show (fun i => v (U^[i] n)) = s.a from funext p]
    exact l k
  · intro h n e
    let s : Schedule := ⟨fun i => v (U^[i] n),fun i => posV (oddAt e.1 i)⟩
    exact (s.jumpsIff.mp (h s e.2.2)) (s.stableIff.mpr ⟨n,e.1,fun _ => rfl⟩)

end
end Collatz
