import Transport
namespace Collatz.S03
open Grain
set_option maxHeartbeats 12000000
set_option maxRecDepth 32000
def decode (n k : ℕ) (p : 0 < k) : Tape where
  a i := n / 16^(i%k) % 16 + 1
  k := k
  len := p
  pos _ := Nat.succ_pos _
  per _ := by simp
def tiny := decode 0x30000 5 (by decide)
def big := decode 0x431344234133323242313354001001001112001010011010010100000100031110000000020010101102100000100100001200000100000111110101001000001110012001001014010011010001010100100120111110010110011000100200101110010101111100100020000000000002010000110100000000000000010100010000000000000010100000000000100100000000001000 306 (by decide)
def four (i j k l : ℕ) : Weights := [(1,i),(1,j),(-1,k),(-1,l)]
def tri : Weights := [(1,4),(1,5),(-2,6)]
def best := four 16 19 2 4
theorem tinyData : d tiny=13 ∧ top tiny 0=211 ∧ top tiny 1=323 ∧ top tiny 2=491 ∧
    top tiny 3=743 ∧ top tiny 4=1121 ∧ H tiny (four 0 3 1 2)=35 := by decide +kernel
theorem tinyAll : ∀ i j k l : Fin 5, i<j → i<k → k<l → j≠k → j≠l →
    35 ≤ H tiny (four i j k l) := by decide +kernel
theorem tinyExclusion : ¬ d tiny ∣ top tiny 0 := by
  obtain ⟨a,_,_,_,_,_,b⟩ := tinyData
  apply five tiny (by rw [a]; decide) (four 0 3 1 2) <;> omega
theorem columns : ∀ j < 26, col big best j = 0 := by
  have a : ∀ j : Fin 26, col big best j = 0 := by decide +kernel
  exact fun j h => a ⟨j,h⟩
theorem bit28 : lin big best 0 ≠ 0 ∧ (2:ℤ)^28 ∣ lin big best 0 ∧
    ¬ (2:ℤ)^29 ∣ lin big best 0 := by
  apply oddBoundary big best 26 28 columns
  · intro z hz
    simp [best,four] at hz
    rcases hz with h|h|h|h <;> subst z <;> decide +kernel
  · decide +kernel
theorem rebound : (2:ℤ)^16*lin big best 14 = 3^14*lin big best 0 := by
  apply columnTransfer big best 14 16 (fun j h => columns j (by omega))
  intro z hz
  simp [best,four] at hz
  rcases hz with h|h|h|h <;> subst z <;> decide +kernel
def fast (a : ℕ → ℕ) : ℕ → ℕ × ℕ
 | 0 => (0,0)
 | n+1 => let z := fast a n; (z.1+a n,3*z.2+2^z.1)
theorem fastSpec (a : ℕ → ℕ) (n : ℕ) : fast a n = (S a n,B a n) := by
  induction n with
  | zero => simp [fast,S,B]
  | succ n ih =>
    rw [fast,ih,B,show S a (n+1)=S a n+a n from Finset.sum_range_succ _ _]
theorem fastTop (i : ℕ) : top big i = (fast (rot big i) 306).2 := by rw [fastSpec]; rfl
theorem depth : S big.a big.k = 485 := by
  change S big.a 306 = 485
  rw [← show (fast big.a 306).1 = S big.a 306 by rw [fastSpec]]
  decide +kernel
theorem bigData : 0 < d big ∧ d big < H big tri ∧ H big tri < 5*d big := by
  unfold H
  simp only [lin,tri,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,Nat.add_zero,fastTop]
  rw [d,depth]
  decide +kernel
theorem bigExclusion : ¬ d big ∣ top big 0 := by
  obtain ⟨a,b,c⟩ := bigData
  exact five big a tri (by omega) c (by omega)
theorem bigCycle : ¬ Nonempty (Cycle (S02.word big (by decide))) :=
  S02.noCycle big bigData.1 _ bigExclusion
end Collatz.S03
