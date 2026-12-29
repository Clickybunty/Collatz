import PrefixA
namespace Collatz.Supplement
set_option maxHeartbeats 1500000
set_option maxRecDepth 8000

abbrev Pair := List ℕ × List ℕ
def weight (i : ℕ) := 3^(190536-i)*2^(grid i-1)
def cost (l : List ℕ) := (l.map weight).sum
def rotate (p r b : ℕ) := ((b <<< r) ||| ((b % 2^p) >>> (p-r))) % 2^p
def bits (p : ℕ) : List Pair → ℕ
  | [] => 1
  | (x,y)::l =>
    let b := bits p l
    rotate p (cost x % p) b ||| rotate p (cost y % p) b

inductive Pick : List Pair → List ℕ → Prop where
  | nil : Pick [] []
  | cons {x y t l z} : (z=x ∨ z=y) → Pick l t → Pick ((x,y)::l) (z++t)

theorem spin {p b i c : ℕ} (hp : 0 < p) (hi : i < p)
    (h : (rotate p (c%p) b).testBit i = true) :
    ∃ j < p, b.testBit j = true ∧ (c+j)%p = i := by
  have hr := Nat.mod_lt c hp
  simp only [rotate,Nat.testBit_mod_two_pow,Nat.testBit_or,Nat.testBit_shiftLeft,
    Nat.testBit_shiftRight,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at h
  rcases h.2 with ⟨le,t⟩ | ⟨lt,t⟩
  · refine ⟨i-c%p,by omega,t,?_⟩
    rw [← Nat.mod_add_mod,Nat.add_sub_of_le le,Nat.mod_eq_of_lt hi]
  · refine ⟨p-c%p+i,lt,t,?_⟩
    rw [← Nat.mod_add_mod,show c%p+(p-c%p+i)=p+i by omega,Nat.add_mod_left,Nat.mod_eq_of_lt hi]

theorem sound (p : ℕ) (hp : 0 < p) (l : List Pair) (i : ℕ) (hi : i < p)
    (h : (bits p l).testBit i = true) : ∃ t, Pick l t ∧ cost t % p = i := by
  induction l generalizing i with
  | nil =>
    rw [bits,show 1 = (2:ℕ)^1-1 by decide,Nat.testBit_two_pow_sub_one,decide_eq_true_eq] at h
    have h : i = 0 := by omega
    exact ⟨[],.nil,by simp [cost,h]⟩
  | cons xy l ih =>
    obtain ⟨x,y⟩ := xy
    have aux (z : List ℕ) (hz : z=x ∨ z=y)
        (hh : (rotate p (cost z%p) (bits p l)).testBit i = true) :
        ∃ t, Pick ((x,y)::l) t ∧ cost t % p = i := by
      obtain ⟨j,hj,b,e⟩ := spin hp hi hh
      obtain ⟨t,ht,et⟩ := ih j hj b
      refine ⟨z++t,.cons hz ht,?_⟩
      rw [show cost (z++t)=cost z+cost t by simp [cost],← Nat.add_mod_mod,et,e]
    rw [bits,Nat.testBit_or,Bool.or_eq_true] at h
    exact h.elim (aux x (.inl rfl)) (aux y (.inr rfl))

def one : List Pair := [
  ([190488], [189074]),
  ([190062], [189994]),
  ([190247], [190240]),
  ([189127], [189818]),
  ([189681], [189553]),
  ([189797], [190281]),
  ([190534], [189751]),
  ([190392], [189693]),
  ([190430], [190462]),
  ([189768], [189226]),
  ([190223], [189539]),
  ([189710], [190423]),
  ([189252], [189192]),
  ([189703], [189833]),
  ([190206], [190040]),
  ([190187], [190483]),
  ([189503], [189387])]
def two : List Pair := [
  ([189040, 190406, 190512, 189975, 189698, 189900], [189040, 190259, 189062, 189975, 189604, 189351]),
  ([189433, 189235, 190151, 189686, 190028, 190144], [189433, 189765, 190151, 190088, 189498, 189457]),
  ([189050, 189611, 190245, 190197, 189100, 190257], [189050, 189611, 190245, 189100, 189317, 190045]),
  ([190009, 190527, 190447, 189729, 189315, 190529], [190009, 190447, 189315, 189756, 189069, 189206]),
  ([189185, 189645, 189917, 189958, 189464, 189582], [189185, 189645, 189715, 189944, 190351, 190411]),
  ([189146, 189081, 189987, 189727, 189093, 190100], [189146, 189081, 189987, 189411, 189399, 190288]),
  ([189397, 189657, 190211, 189664, 190074, 189616], [189397, 189459, 189587, 189052, 190418, 189274]),
  ([189700, 190124, 189580, 189474, 189951, 189544], [189700, 190124, 190452, 189426, 190276, 189823]),
  ([190375, 189450, 189262, 190156, 189857, 189534], [190375, 189763, 190156, 189806, 190315, 189122]),
  ([190105, 190098, 189970, 190004, 190052, 190006], [190105, 190098, 189132, 189211, 190004, 190474]),
  ([189910, 189153, 190303, 189898, 189038, 189638], [189910, 190303, 189038, 189363, 189445, 189428]),
  ([189739, 189510, 189358, 190047, 189279, 190021], [189739, 189510, 190363, 189570, 189264, 189115]),
  ([190459, 189609, 189744, 189835, 189732, 189568], [190459, 189609, 189732, 189546, 189659, 189228]),
  ([189247, 189199, 189187, 189650, 189086, 189794], [189247, 189199, 190033, 189669, 190445, 190093]),
  ([190346, 189594, 190180, 190435, 189515, 189151], [190346, 189594, 189770, 189047, 190059, 190153]),
  ([190517, 189840, 189905, 189103, 189105, 189623], [190517, 190409, 190050, 189905, 189341, 189893]),
  ([190076, 189876, 189440, 189353, 189269, 189163], [190076, 189876, 189440, 189688, 189640, 190327]),
  ([189652, 189585, 189382, 189563, 190250, 190298], [189652, 189585, 189382, 189551, 190524, 189712]),
  ([189811, 190086, 190218, 189385, 189392, 189500], [189811, 189385, 189486, 190274, 190163, 189941]),
  ([190380, 190127, 189691, 189194, 189216, 189864], [190380, 189691, 190428, 190158, 189527, 190329]),
  ([189223, 190035, 190216, 190192, 189221, 190365], [189223, 190035, 190216, 189722, 189852, 190252]),
  ([189276, 190209, 189621, 189775, 190397, 190515], [189276, 190209, 189734, 189182, 190493, 189929]),
  ([190016, 190177, 190464, 189120, 190011, 189633], [190016, 190177, 189792, 190235, 189517, 190168]),
  ([189076, 189674, 189717, 190262, 189869, 189045], [189076, 189717, 190233, 190356, 189144, 190324])]

theorem coverOne : bits 15661 one = 2^15661-1 := by decide +kernel
theorem coverTwo : bits 714517 two = 2^714517-1 := by decide +kernel

def fixedCost : List Pair → ℕ
  | [] => 0
  | (x,_)::l => cost x + fixedCost l
def stable : List Pair → Bool
  | [] => true
  | (x,y)::l => (cost x % 15661 == cost y % 15661) && stable l

theorem invariant {l t} (pick : Pick l t) (h : stable l = true) :
    Nat.ModEq 15661 (cost t) (fixedCost l) := by
  induction pick with
  | nil => exact Nat.ModEq.refl _
  | @cons x y t l z hz _ ih =>
    simp only [stable,Bool.and_eq_true,beq_iff_eq] at h
    rw [fixedCost,show cost (z++t)=cost z+cost t by simp [cost]]
    refine Nat.ModEq.add ?_ (ih h.2)
    rcases hz with rfl | rfl
    · exact Nat.ModEq.refl _
    · exact h.1.symm

theorem reach (p : ℕ) (hp : 0 < p) (l : List Pair) (h : bits p l = 2^p-1)
    (n a : ℕ) : ∃ t, Pick l t ∧ Nat.ModEq p (a+cost t) n := by
  let i := (n+p-a%p)%p
  have hi : i < p := Nat.mod_lt _ hp
  obtain ⟨t,ht,et⟩ := sound p hp l i hi (by rw [h,Nat.testBit_two_pow_sub_one]; exact decide_eq_true hi)
  refine ⟨t,ht,?_⟩
  have ha := Nat.mod_lt a hp
  change (a+cost t)%p=n%p
  rw [Nat.add_mod,et,show i=(n+p-a%p)%p from rfl,Nat.add_mod_mod,
    show a%p+(n+p-a%p)=n+p by omega,Nat.add_mod_right]

theorem join {l t} (h : Pick l t) {r u} (k : Pick r u) : Pick (l++r) (t++u) := by
  induction h with
  | nil => exact k
  | cons hz _ ih => rw [List.cons_append,List.append_assoc]; exact .cons hz ih

theorem simultaneous (n : ℕ) :
    ∃ t, Pick (one++two) t ∧ Nat.ModEq 11190050737 (cost t) n := by
  obtain ⟨a,ha,pa⟩ := reach 15661 (by decide) one coverOne n (fixedCost two)
  obtain ⟨b,hb,qb⟩ := reach 714517 (by decide) two coverTwo n (cost a)
  refine ⟨a++b,join ha hb,?_⟩
  rw [show cost (a++b)=cost a+cost b by simp [cost]]
  apply (Nat.modEq_and_modEq_iff_modEq_mul (by decide : Nat.Coprime 15661 714517)).mp
  rw [add_comm] at pa
  exact ⟨((Nat.ModEq.refl _).add (invariant hb (by decide +kernel))).trans pa,qb⟩

end Collatz.Supplement
