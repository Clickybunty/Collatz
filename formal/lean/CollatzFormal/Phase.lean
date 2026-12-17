import CollatzFormal.Capacity

namespace Collatz.R36
open Finset

theorem generalPhase (a b c d f E G H J t : ℤ)
    (l : E+4*b-3*a=J+4*f-3*d) (r : G+8*c-6*b=H+4*d-6*c)
    (s : t= -(E+4*b-3*a+ (G+8*c-6*b))) :
    (4*t-10*(c-b)-(-4*(E+G)+12*(J-E)+3*(G-H)))%48=0 := by
  have eq : a-d-(J-E)=4*(a-d-b+f) := by omega
  have eq' : 4*t-10*(c-b)-(-4*(E+G)+12*(J-E)+3*(G-H))=48*(a-d-b+f) := by omega
  rw [eq']
  simp

theorem phase (a b c d f t : ℤ)
    (l : -1+4*b-3*a= -1+4*f-3*d) (r : 2+8*c-6*b=2+4*d-6*c)
    (s : t= -(-1+4*b-3*a+ (2+8*c-6*b))) :
    (c-b-10*(t+1))%24=0 := by
  have h := generalPhase a b c d f (-1) 2 2 (-1) t l r s
  generalize he : 4*t-10*(c-b)-(-4*((-1:ℤ)+2)+12*(-1- -1)+3*(2-2)) = z at h
  have hz : z=48*(z/48) := by omega
  have aux : c-b-10*(t+1)=24*(-5*(z/48)-(c-b)) := by omega
  rw [aux]
  simp

theorem phaseGap (a b c d f : ℤ) (span : -7 ≤ c-b ∧ c-b ≤ 5)
    (l : -1+4*b-3*a= -1+4*f-3*d) (r : 2+8*c-6*b=2+4*d-6*c)
    (s : -1+4*b-3*a+ (2+8*c-6*b)=0) : False := by
  have u := phase a b c d f 0 l r (by omega)
  omega

theorem modularCut {ι : Type} (I : Finset ι) (p lhs rhs : ι → ℤ)
    (m v z : ℤ) (eq : ∀ i ∈ I, lhs i=rhs i)
    (elim : m ∣ v-∑ i ∈ I, p i*lhs i)
    (target : z=∑ i ∈ I, p i*rhs i) : m ∣ v-z := by
  have h : (∑ i ∈ I, p i*lhs i)=∑ i ∈ I, p i*rhs i :=
    sum_congr rfl fun i hi => by rw [eq i hi]
  rwa [h, ← target] at elim

theorem crtStop {ι : Type} (T : Finset ℤ) (B : Finset ι)
    (bad : ι → ℤ → Prop) (few : ∀ i ∈ B, ∀ x ∈ T, ∀ y ∈ T, bad i x → bad i y → x=y)
    (many : B.card < T.card) : ∃ t ∈ T, ∀ i ∈ B, ¬bad i t := by
  classical
  by_contra! h
  obtain ⟨t,ht⟩ := card_pos.mp (Nat.zero_lt_of_lt many)
  obtain ⟨k,_⟩ := h t ht
  let _ : Nonempty ι := ⟨k⟩
  choose! g hg using h
  have inj : Set.InjOn g T := by
    intro x hx y hy he
    exact few (g x) (hg x hx).1 x hx y hy (hg x hx).2 (by rw [he]; exact (hg y hy).2)
  exact (not_le.mpr many) (card_le_card_of_injOn g (fun x hx => (hg x hx).1) inj)

theorem productDual {ι σ : Type} [DecidableEq σ] (I : Finset ι) (V : Finset σ)
    (f : ι → σ) (u : ι → ℚ) (v : σ → ℚ) (cost : ι → σ → ℚ)
    (inj : Set.InjOn f I) (mem : ∀ i ∈ I, f i ∈ V)
    (pos : ∀ s ∈ V, 1 ≤ v s) (hu : ∀ i ∈ I, 0 ≤ u i)
    (hc : ∀ i ∈ I, 0 ≤ cost i (f i)) (edge : ∀ i ∈ I, cost i (f i) ≤ u i*v (f i)) :
    ∏ i ∈ I, cost i (f i) ≤ (∏ i ∈ I, u i)*(∏ s ∈ V, v s) := by
  have sub : I.image f ⊆ V := by
    intro x h
    obtain ⟨i,hi,rfl⟩ := mem_image.mp h
    exact mem i hi
  calc
    _ ≤ ∏ i ∈ I, u i*v (f i) := prod_le_prod₀ hc edge
    _ = (∏ i ∈ I, u i)*(∏ s ∈ I.image f, v s) := by rw [prod_mul_distrib,prod_image inj]
    _ ≤ _ := by
      apply mul_le_mul_of_nonneg_left _ (prod_nonneg hu)
      exact prod_le_prod_of_subset_of_one_le₀ sub
        (fun i hi => le_trans zero_le_one (pos i (sub hi))) (fun i hi _ => pos i hi)

theorem seam {α : Type} (A B : Set α) (gap : Disjoint A B)
    (y : α) (l : y ∈ A) (r : y ∈ B) : False := Set.disjoint_left.mp gap l r

theorem shift (x y v w D t : ℤ) (hom : D*w=3*v) :
    D*(y+t*w)-3*(x+t*v)-1=D*y-3*x-1 := by
  linear_combination t*hom

end Collatz.R36

namespace Collatz.R36
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
set_option exponentiation.threshold 512

-- Base 512 encodes all prefix sums, starting with the empty prefix.
def code : ℕ := 5286830092424205085355138997077659534700730095648340883533862440781573969952291513748301474179904229221918387580211687462020313967739495256083006462974106938946983973559475887631749339354553377624469160582060573978888356114351960006914726524304254817494068036557364177537263713720638073082647961629324550339993121352142165729312144661273473365052221238942500138224115752912842830652032060220940627537601851123402356184130559276879961537773551372771267402753515484106779581313863773181568207882561254794889697038460507449535105608875713168608986263083567349998269083981038485483520120072888675679318129365302193090136858185800255923630484422362857681252850098496939181860330635262041475065987011244109862696133737457503180830363080426957108985536098205532147895832527200054684100600665269537202211972964503454534776464047327475663360
def total (j : ℕ) := (code / 512^j)%512
def digit (j : ℕ) := total (j+1) - total j
def block (p j : ℕ) := total (p+j) - total p

theorem readBlock {w : Word} (hw : ∀ i < 306, w.a i = digit i)
    (p j : ℕ) (bound : p+j ≤ 306) :
    S (fun i => w.a (p+i)) j = block p j := by
  have aux : S (fun i => w.a (p+i)) j + total p = total (p+j) := by
    induction j with
    | zero => simp [S]
    | succ j ih =>
      rw [R33.nextSum]
      have h := hw (p+j) (by omega)
      have a := w.pos (p+j)
      unfold digit at h
      specialize ih (by omega)
      rw [← Nat.add_assoc p j 1]
      omega
  unfold block
  omega

theorem ends66943 {w : Word} (C : Cycle w) (len : w.k=306)
    (hw : ∀ i < 306, w.a i = digit i) (hn : C.x 0 = 66943) :
    C.x 14 = 1221439 ∧ C.x 292 = 61555103917 := by
  have back := C.per 0
  rw [zero_add,len,hn] at back
  have h0 := C.step 0
  rw [hw _ (by decide +kernel),show digit 0=1 by decide +kernel] at h0
  norm_num at h0
  have x1 : C.x 1 = 100415 := by clear * - hn h0; omega
  have h1 := C.step 1
  rw [hw _ (by decide +kernel),show digit 1=1 by decide +kernel] at h1
  norm_num at h1
  have x2 : C.x 2 = 150623 := by clear * - x1 h1; omega
  have h2 := C.step 2
  rw [hw _ (by decide +kernel),show digit 2=1 by decide +kernel] at h2
  norm_num at h2
  have x3 : C.x 3 = 225935 := by clear * - x2 h2; omega
  have h3 := C.step 3
  rw [hw _ (by decide +kernel),show digit 3=1 by decide +kernel] at h3
  norm_num at h3
  have x4 : C.x 4 = 338903 := by clear * - x3 h3; omega
  have h4 := C.step 4
  rw [hw _ (by decide +kernel),show digit 4=1 by decide +kernel] at h4
  norm_num at h4
  have x5 : C.x 5 = 508355 := by clear * - x4 h4; omega
  have h5 := C.step 5
  rw [hw _ (by decide +kernel),show digit 5=1 by decide +kernel] at h5
  norm_num at h5
  have x6 : C.x 6 = 762533 := by clear * - x5 h5; omega
  have h6 := C.step 6
  rw [hw _ (by decide +kernel),show digit 6=4 by decide +kernel] at h6
  norm_num at h6
  have x7 : C.x 7 = 142975 := by clear * - x6 h6; omega
  have h7 := C.step 7
  rw [hw _ (by decide +kernel),show digit 7=1 by decide +kernel] at h7
  norm_num at h7
  have x8 : C.x 8 = 214463 := by clear * - x7 h7; omega
  have h8 := C.step 8
  rw [hw _ (by decide +kernel),show digit 8=1 by decide +kernel] at h8
  norm_num at h8
  have x9 : C.x 9 = 321695 := by clear * - x8 h8; omega
  have h9 := C.step 9
  rw [hw _ (by decide +kernel),show digit 9=1 by decide +kernel] at h9
  norm_num at h9
  have x10 : C.x 10 = 482543 := by clear * - x9 h9; omega
  have h10 := C.step 10
  rw [hw _ (by decide +kernel),show digit 10=1 by decide +kernel] at h10
  norm_num at h10
  have x11 : C.x 11 = 723815 := by clear * - x10 h10; omega
  have h11 := C.step 11
  rw [hw _ (by decide +kernel),show digit 11=1 by decide +kernel] at h11
  norm_num at h11
  have x12 : C.x 12 = 1085723 := by clear * - x11 h11; omega
  have h12 := C.step 12
  rw [hw _ (by decide +kernel),show digit 12=1 by decide +kernel] at h12
  norm_num at h12
  have x13 : C.x 13 = 1628585 := by clear * - x12 h12; omega
  have h13 := C.step 13
  rw [hw _ (by decide +kernel),show digit 13=2 by decide +kernel] at h13
  norm_num at h13
  have x14 : C.x 14 = 1221439 := by clear * - x13 h13; omega
  have h305 := C.step 305
  rw [hw _ (by decide +kernel),show digit 305=2 by decide +kernel] at h305
  norm_num at h305
  have x305 : C.x 305 = 89257 := by clear * - back h305; omega
  have h304 := C.step 304
  rw [hw _ (by decide +kernel),show digit 304=2 by decide +kernel] at h304
  norm_num at h304
  have x304 : C.x 304 = 119009 := by clear * - x305 h304; omega
  have h303 := C.step 303
  rw [hw _ (by decide +kernel),show digit 303=3 by decide +kernel] at h303
  norm_num at h303
  have x303 : C.x 303 = 317357 := by clear * - x304 h303; omega
  have h302 := C.step 302
  rw [hw _ (by decide +kernel),show digit 302=5 by decide +kernel] at h302
  norm_num at h302
  have x302 : C.x 302 = 3385141 := by clear * - x303 h302; omega
  have h301 := C.step 301
  rw [hw _ (by decide +kernel),show digit 301=4 by decide +kernel] at h301
  norm_num at h301
  have x301 : C.x 301 = 18054085 := by clear * - x302 h301; omega
  have h300 := C.step 300
  rw [hw _ (by decide +kernel),show digit 300=2 by decide +kernel] at h300
  norm_num at h300
  have x300 : C.x 300 = 24072113 := by clear * - x301 h300; omega
  have h299 := C.step 299
  rw [hw _ (by decide +kernel),show digit 299=3 by decide +kernel] at h299
  norm_num at h299
  have x299 : C.x 299 = 64192301 := by clear * - x300 h299; omega
  have h298 := C.step 298
  rw [hw _ (by decide +kernel),show digit 298=5 by decide +kernel] at h298
  norm_num at h298
  have x298 : C.x 298 = 684717877 := by clear * - x299 h298; omega
  have h297 := C.step 297
  rw [hw _ (by decide +kernel),show digit 297=2 by decide +kernel] at h297
  norm_num at h297
  have x297 : C.x 297 = 912957169 := by clear * - x298 h297; omega
  have h296 := C.step 296
  rw [hw _ (by decide +kernel),show digit 296=2 by decide +kernel] at h296
  norm_num at h296
  have x296 : C.x 296 = 1217276225 := by clear * - x297 h296; omega
  have h295 := C.step 295
  rw [hw _ (by decide +kernel),show digit 295=5 by decide +kernel] at h295
  norm_num at h295
  have x295 : C.x 295 = 12984279733 := by clear * - x296 h295; omega
  have h294 := C.step 294
  rw [hw _ (by decide +kernel),show digit 294=2 by decide +kernel] at h294
  norm_num at h294
  have x294 : C.x 294 = 17312372977 := by clear * - x295 h294; omega
  have h293 := C.step 293
  rw [hw _ (by decide +kernel),show digit 293=2 by decide +kernel] at h293
  norm_num at h293
  have x293 : C.x 293 = 23083163969 := by clear * - x294 h293; omega
  have h292 := C.step 292
  rw [hw _ (by decide +kernel),show digit 292=3 by decide +kernel] at h292
  norm_num at h292
  have x292 : C.x 292 = 61555103917 := by clear * - x293 h292; omega
  exact ⟨x14,x292⟩

theorem cycle66943 {w : Word} (C : Cycle w) (len : w.k=306)
    (hw : ∀ i < 306, w.a i = digit i) (hn : C.x 0 = 66943)
    (lo : ∀ i, 66943 ≤ C.x i) : False := by
  obtain ⟨front,back⟩ := ends66943 C len hw hn
  have q104 : 478069 ≤ C.x 104 ∧ C.x 104 ≤ 478255 := by
    have low := (R35.anchor C 66943 104 188 lo).2
    have high := (R35.anchor C 66943 14 90 lo).2
    rw [readBlock hw _ _ (by decide +kernel), show block 104 188 = 281 by decide +kernel,
        show 104+188=292 by decide +kernel,back] at low
    rw [readBlock hw _ _ (by decide +kernel), show block 14 90 = 144 by decide +kernel,
        show 14+90=104 by decide +kernel,front] at high
    constructor
    · by_contra! h
      have m := Nat.mul_le_mul_left (200830^188) (show C.x 104 ≤ 478068 by clear * - h; omega)
      exact (by decide +kernel : ¬ 66943^188*(2^281*61555103917) ≤ 200830^188*478068) (low.trans m)
    · by_contra! h
      have m := Nat.mul_le_mul_left (66943^90) (Nat.mul_le_mul_left (2^144)
        (show 478256 ≤ C.x 104 by clear * - h; omega))
      exact (by decide +kernel : ¬ 66943^90*(2^144*478256) ≤ 200830^90*1221439) (m.trans high)
  have q105 : 358554 ≤ C.x 105 ∧ C.x 105 ≤ 358693 := by
    have low := (R35.anchor C 66943 105 187 lo).2
    have high := (R35.anchor C 66943 14 91 lo).2
    rw [readBlock hw _ _ (by decide +kernel), show block 105 187 = 279 by decide +kernel,
        show 105+187=292 by decide +kernel,back] at low
    rw [readBlock hw _ _ (by decide +kernel), show block 14 91 = 146 by decide +kernel,
        show 14+91=105 by decide +kernel,front] at high
    constructor
    · by_contra! h
      have m := Nat.mul_le_mul_left (200830^187) (show C.x 105 ≤ 358553 by clear * - h; omega)
      exact (by decide +kernel : ¬ 66943^187*(2^279*61555103917) ≤ 200830^187*358553) (low.trans m)
    · by_contra! h
      have m := Nat.mul_le_mul_left (66943^91) (Nat.mul_le_mul_left (2^146)
        (show 358694 ≤ C.x 105 by clear * - h; omega))
      exact (by decide +kernel : ¬ 66943^91*(2^146*358694) ≤ 200830^91*1221439) (m.trans high)
  have h102 := C.step 102
  rw [hw _ (by decide +kernel),show digit 102=3 by decide +kernel] at h102
  norm_num at h102
  have h103 := C.step 103
  rw [hw _ (by decide +kernel),show digit 103=1 by decide +kernel] at h103
  norm_num at h103
  have h104 := C.step 104
  rw [hw _ (by decide +kernel),show digit 104=2 by decide +kernel] at h104
  norm_num at h104
  have h105 := C.step 105
  rw [hw _ (by decide +kernel),show digit 105=2 by decide +kernel] at h105
  norm_num at h105
  have h106 := C.step 106
  rw [hw _ (by decide +kernel),show digit 106=1 by decide +kernel] at h106
  norm_num at h106
  have h107 := C.step 107
  rw [hw _ (by decide +kernel),show digit 107=2 by decide +kernel] at h107
  norm_num at h107
  have o104 := Nat.odd_iff.mp (C.odd 104)
  let t103 := ((C.x 103:ℤ)-318719)/12
  have e103 : (C.x 103:ℤ)=318719+12*t103 := by
    unfold t103
    clear * - h102 h103 o104
    omega
  have o105 := Nat.odd_iff.mp (C.odd 105)
  let t104 := ((C.x 104:ℤ)-478073)/24
  have e104 : (C.x 104:ℤ)=478073+24*t104 := by
    unfold t104
    clear * - h103 h104 o105
    omega
  have o106 := Nat.odd_iff.mp (C.odd 106)
  let t105 := ((C.x 105:ℤ)-358561)/24
  have e105 : (C.x 105:ℤ)=358561+24*t105 := by
    unfold t105
    clear * - h104 h105 o106
    omega
  have o107 := Nat.odd_iff.mp (C.odd 107)
  let t106 := ((C.x 106:ℤ)-268927)/12
  have e106 : (C.x 106:ℤ)=268927+12*t106 := by
    unfold t106
    clear * - h105 h106 o107
    omega
  have o108 := Nat.odd_iff.mp (C.odd 108)
  let t107 := ((C.x 107:ℤ)-403385)/24
  have e107 : (C.x 107:ℤ)=403385+24*t107 := by
    unfold t107
    clear * - h106 h107 o108
    omega

  clear * - q104 q105 h103 h104 h105 h106 e103 e104 e105 e106 e107
  exact phaseGap t103 t104 t105 t106 t107 (by omega) (by omega) (by omega) (by omega)

end Collatz.R36
