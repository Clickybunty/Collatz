import CollatzFormal.Cover36

namespace Collatz.R37
open R36
set_option maxHeartbeats 4000000
def code : ℕ := 5286808718613584754210373376390408642061039599707161406819968355540528805966422736456155830980823558845779209757730416008168914236840684462049248893378168941825849614548422376854410714631368916993789429848278502500830969464550180431656514815535523854514423076985674135331853544800981237918219041672908069656165078339867631657276376746176872857203788729284573877022877091597270565148713061449947857006379266673859158961595699161027365883449141891140151085399055779983109040332895278932386231918517502448771736287965814272132940746203145841781029241498311999677617490159342336699033483658047861783120974399594075284104355120974181226041481790740795226926191951282159220834494842305703550220252034578779159360783348458465584020851383495726255623797311404299715692589258992482617072643677532993537745275113830006156324911381951434719744
def wideTotal (j : ℕ) := (code / 512^j)%512
def wideDigit (j : ℕ) := wideTotal (j+1) - wideTotal j
def wideBlock (p j : ℕ) := wideTotal (p+j) - wideTotal p

theorem readWide {w : Word} (hw : ∀ i < 306, w.a i = wideDigit i)
    (p j : ℕ) (bound : p+j ≤ 306) :
    S (fun i => w.a (p+i)) j = wideBlock p j := by
  have aux : S (fun i => w.a (p+i)) j + wideTotal p = wideTotal (p+j) := by
    induction j with
    | zero => simp [S]
    | succ j ih =>
      rw [R33.nextSum]
      have h := hw (p+j) (by omega)
      have a := w.pos (p+j)
      unfold wideDigit at h
      specialize ih (by omega)
      rw [← Nat.add_assoc p j 1]
      omega
  unfold wideBlock
  omega

theorem ends25727 {w : Word} (C : Cycle w) (len : w.k=306)
    (hw : ∀ i < 306, w.a i = wideDigit i) (x0 : C.x 0 = 25727) :
    C.x 14 = 117359 ∧ C.x 292 = 11828202157 := by
  have x306 := C.per 0
  rw [zero_add,len,x0] at x306
  have h0 := C.step 0
  rw [hw _ (by decide +kernel),show wideDigit 0=1 by decide +kernel] at h0
  norm_num at h0
  have x1 : C.x 1 = 38591 := by clear * - x0 h0; omega
  have h1 := C.step 1
  rw [hw _ (by decide +kernel),show wideDigit 1=1 by decide +kernel] at h1
  norm_num at h1
  have x2 : C.x 2 = 57887 := by clear * - x1 h1; omega
  have h2 := C.step 2
  rw [hw _ (by decide +kernel),show wideDigit 2=1 by decide +kernel] at h2
  norm_num at h2
  have x3 : C.x 3 = 86831 := by clear * - x2 h2; omega
  have h3 := C.step 3
  rw [hw _ (by decide +kernel),show wideDigit 3=1 by decide +kernel] at h3
  norm_num at h3
  have x4 : C.x 4 = 130247 := by clear * - x3 h3; omega
  have h4 := C.step 4
  rw [hw _ (by decide +kernel),show wideDigit 4=1 by decide +kernel] at h4
  norm_num at h4
  have x5 : C.x 5 = 195371 := by clear * - x4 h4; omega
  have h5 := C.step 5
  rw [hw _ (by decide +kernel),show wideDigit 5=1 by decide +kernel] at h5
  norm_num at h5
  have x6 : C.x 6 = 293057 := by clear * - x5 h5; omega
  have h6 := C.step 6
  rw [hw _ (by decide +kernel),show wideDigit 6=2 by decide +kernel] at h6
  norm_num at h6
  have x7 : C.x 7 = 219793 := by clear * - x6 h6; omega
  have h7 := C.step 7
  rw [hw _ (by decide +kernel),show wideDigit 7=2 by decide +kernel] at h7
  norm_num at h7
  have x8 : C.x 8 = 164845 := by clear * - x7 h7; omega
  have h8 := C.step 8
  rw [hw _ (by decide +kernel),show wideDigit 8=3 by decide +kernel] at h8
  norm_num at h8
  have x9 : C.x 9 = 61817 := by clear * - x8 h8; omega
  have h9 := C.step 9
  rw [hw _ (by decide +kernel),show wideDigit 9=2 by decide +kernel] at h9
  norm_num at h9
  have x10 : C.x 10 = 46363 := by clear * - x9 h9; omega
  have h10 := C.step 10
  rw [hw _ (by decide +kernel),show wideDigit 10=1 by decide +kernel] at h10
  norm_num at h10
  have x11 : C.x 11 = 69545 := by clear * - x10 h10; omega
  have h11 := C.step 11
  rw [hw _ (by decide +kernel),show wideDigit 11=2 by decide +kernel] at h11
  norm_num at h11
  have x12 : C.x 12 = 52159 := by clear * - x11 h11; omega
  have h12 := C.step 12
  rw [hw _ (by decide +kernel),show wideDigit 12=1 by decide +kernel] at h12
  norm_num at h12
  have x13 : C.x 13 = 78239 := by clear * - x12 h12; omega
  have h13 := C.step 13
  rw [hw _ (by decide +kernel),show wideDigit 13=1 by decide +kernel] at h13
  norm_num at h13
  have x14 : C.x 14 = 117359 := by clear * - x13 h13; omega
  have h305 := C.step 305
  rw [hw _ (by decide +kernel),show wideDigit 305=3 by decide +kernel] at h305
  norm_num at h305
  have x305 : C.x 305 = 68605 := by clear * - x306 h305; omega
  have h304 := C.step 304
  rw [hw _ (by decide +kernel),show wideDigit 304=4 by decide +kernel] at h304
  norm_num at h304
  have x304 : C.x 304 = 365893 := by clear * - x305 h304; omega
  have h303 := C.step 303
  rw [hw _ (by decide +kernel),show wideDigit 303=4 by decide +kernel] at h303
  norm_num at h303
  have x303 : C.x 303 = 1951429 := by clear * - x304 h303; omega
  have h302 := C.step 302
  rw [hw _ (by decide +kernel),show wideDigit 302=2 by decide +kernel] at h302
  norm_num at h302
  have x302 : C.x 302 = 2601905 := by clear * - x303 h302; omega
  have h301 := C.step 301
  rw [hw _ (by decide +kernel),show wideDigit 301=3 by decide +kernel] at h301
  norm_num at h301
  have x301 : C.x 301 = 6938413 := by clear * - x302 h301; omega
  have h300 := C.step 300
  rw [hw _ (by decide +kernel),show wideDigit 300=4 by decide +kernel] at h300
  norm_num at h300
  have x300 : C.x 300 = 37004869 := by clear * - x301 h300; omega
  have h299 := C.step 299
  rw [hw _ (by decide +kernel),show wideDigit 299=2 by decide +kernel] at h299
  norm_num at h299
  have x299 : C.x 299 = 49339825 := by clear * - x300 h299; omega
  have h298 := C.step 298
  rw [hw _ (by decide +kernel),show wideDigit 298=4 by decide +kernel] at h298
  norm_num at h298
  have x298 : C.x 298 = 263145733 := by clear * - x299 h298; omega
  have h297 := C.step 297
  rw [hw _ (by decide +kernel),show wideDigit 297=4 by decide +kernel] at h297
  norm_num at h297
  have x297 : C.x 297 = 1403443909 := by clear * - x298 h297; omega
  have h296 := C.step 296
  rw [hw _ (by decide +kernel),show wideDigit 296=2 by decide +kernel] at h296
  norm_num at h296
  have x296 : C.x 296 = 1871258545 := by clear * - x297 h296; omega
  have h295 := C.step 295
  rw [hw _ (by decide +kernel),show wideDigit 295=2 by decide +kernel] at h295
  norm_num at h295
  have x295 : C.x 295 = 2495011393 := by clear * - x296 h295; omega
  have h294 := C.step 294
  rw [hw _ (by decide +kernel),show wideDigit 294=2 by decide +kernel] at h294
  norm_num at h294
  have x294 : C.x 294 = 3326681857 := by clear * - x295 h294; omega
  have h293 := C.step 293
  rw [hw _ (by decide +kernel),show wideDigit 293=2 by decide +kernel] at h293
  norm_num at h293
  have x293 : C.x 293 = 4435575809 := by clear * - x294 h293; omega
  have h292 := C.step 292
  rw [hw _ (by decide +kernel),show wideDigit 292=3 by decide +kernel] at h292
  norm_num at h292
  have x292 : C.x 292 = 11828202157 := by clear * - x293 h292; omega
  exact ⟨x14,x292⟩

theorem cycle25727 {w : Word} (C : Cycle w) (len : w.k=306)
    (hw : ∀ i < 306, w.a i = wideDigit i) (hn : C.x 0 = 25727)
    (lo : ∀ i, 25727 ≤ C.x i) : False := by
  obtain ⟨front,back⟩ := ends25727 C len hw hn
  have q114 : 2648628 ≤ C.x 114 ∧ C.x 114 ≤ 2651158 := by
    have low := (R35.anchor C 25727 114 178 lo).1
    have high := (R35.anchor C 25727 14 100 lo).1
    rw [readWide hw _ _ (by decide +kernel), show wideBlock 114 178 = 270 by decide +kernel,
        show 114+178=292 by decide +kernel,back] at low
    rw [readWide hw _ _ (by decide +kernel), show wideBlock 14 100 = 154 by decide +kernel,
        show 14+100=114 by decide +kernel,front] at high
    constructor
    · by_contra! h
      have m := Nat.mul_le_mul_left (2^154) (show C.x 114 ≤ 2648627 by clear * - h; omega)
      exact (by decide +kernel : ¬ 3^100*117359 ≤ 2^154*2648627) (high.trans m)
    · by_contra! h
      have m := Nat.mul_le_mul_left (3^178) (show 2651159 ≤ C.x 114 by clear * - h; omega)
      exact (by decide +kernel : ¬ 3^178*2651159 ≤ 2^270*11828202157) (m.trans low)
  have q117 : 2234784 ≤ C.x 117 ∧ C.x 117 ≤ 2236918 := by
    have low := (R35.anchor C 25727 117 175 lo).1
    have high := (R35.anchor C 25727 14 103 lo).1
    rw [readWide hw _ _ (by decide +kernel), show wideBlock 117 175 = 265 by decide +kernel,
        show 117+175=292 by decide +kernel,back] at low
    rw [readWide hw _ _ (by decide +kernel), show wideBlock 14 103 = 159 by decide +kernel,
        show 14+103=117 by decide +kernel,front] at high
    constructor
    · by_contra! h
      have m := Nat.mul_le_mul_left (2^159) (show C.x 117 ≤ 2234783 by clear * - h; omega)
      exact (by decide +kernel : ¬ 3^103*117359 ≤ 2^159*2234783) (high.trans m)
    · by_contra! h
      have m := Nat.mul_le_mul_left (3^175) (show 2236919 ≤ C.x 117 by clear * - h; omega)
      exact (by decide +kernel : ¬ 3^175*2236919 ≤ 2^265*11828202157) (m.trans low)
  have q121 : 176772 ≤ C.x 121 ∧ C.x 121 ≤ 176950 := by
    have low := (R35.anchor C 25727 121 171 lo).1
    have high := (R35.anchor C 25727 14 107 lo).1
    rw [readWide hw _ _ (by decide +kernel), show wideBlock 121 171 = 255 by decide +kernel,
        show 121+171=292 by decide +kernel,back] at low
    rw [readWide hw _ _ (by decide +kernel), show wideBlock 14 107 = 169 by decide +kernel,
        show 14+107=121 by decide +kernel,front] at high
    constructor
    · by_contra! h
      have m := Nat.mul_le_mul_left (2^169) (show C.x 121 ≤ 176771 by clear * - h; omega)
      exact (by decide +kernel : ¬ 3^107*117359 ≤ 2^169*176771) (high.trans m)
    · by_contra! h
      have m := Nat.mul_le_mul_left (3^171) (show 176951 ≤ C.x 121 by clear * - h; omega)
      exact (by decide +kernel : ¬ 3^171*176951 ≤ 2^255*11828202157) (m.trans low)
  have h112 := C.step 112
  rw [hw _ (by decide +kernel),show wideDigit 112=1 by decide +kernel] at h112
  norm_num at h112
  have h113 := C.step 113
  rw [hw _ (by decide +kernel),show wideDigit 113=3 by decide +kernel] at h113
  norm_num at h113
  have h114 := C.step 114
  rw [hw _ (by decide +kernel),show wideDigit 114=1 by decide +kernel] at h114
  norm_num at h114
  have h115 := C.step 115
  rw [hw _ (by decide +kernel),show wideDigit 115=3 by decide +kernel] at h115
  norm_num at h115
  have h116 := C.step 116
  rw [hw _ (by decide +kernel),show wideDigit 116=1 by decide +kernel] at h116
  norm_num at h116
  have h117 := C.step 117
  rw [hw _ (by decide +kernel),show wideDigit 117=1 by decide +kernel] at h117
  norm_num at h117
  have h118 := C.step 118
  rw [hw _ (by decide +kernel),show wideDigit 118=4 by decide +kernel] at h118
  norm_num at h118
  have h119 := C.step 119
  rw [hw _ (by decide +kernel),show wideDigit 119=4 by decide +kernel] at h119
  norm_num at h119
  have h120 := C.step 120
  rw [hw _ (by decide +kernel),show wideDigit 120=1 by decide +kernel] at h120
  norm_num at h120
  have h121 := C.step 121
  rw [hw _ (by decide +kernel),show wideDigit 121=1 by decide +kernel] at h121
  norm_num at h121
  have o113 := Nat.odd_iff.mp (C.odd 114)
  let t113 := ((C.x 113:ℤ)-7063037)/48
  have e113 : (C.x 113:ℤ)=7063037+48*t113 := by
    unfold t113
    clear * - h112 h113 o113
    omega
  have o114 := Nat.odd_iff.mp (C.odd 115)
  let t114 := ((C.x 114:ℤ)-2648639)/12
  have e114 : (C.x 114:ℤ)=2648639+12*t114 := by
    unfold t114
    clear * - h113 h114 o114
    omega
  have o115 := Nat.odd_iff.mp (C.odd 116)
  let t115 := ((C.x 115:ℤ)-3972989)/48
  have e115 : (C.x 115:ℤ)=3972989+48*t115 := by
    unfold t115
    clear * - h114 h115 o115
    omega
  have o116 := Nat.odd_iff.mp (C.odd 117)
  let t116 := ((C.x 116:ℤ)-1489859)/12
  have e116 : (C.x 116:ℤ)=1489859+12*t116 := by
    unfold t116
    clear * - h115 h116 o116
    omega
  have o117 := Nat.odd_iff.mp (C.odd 118)
  let t117 := ((C.x 117:ℤ)-2234795)/12
  have e117 : (C.x 117:ℤ)=2234795+12*t117 := by
    unfold t117
    clear * - h116 h117 o117
    omega
  have o118 := Nat.odd_iff.mp (C.odd 119)
  let t118 := ((C.x 118:ℤ)-3352229)/96
  have e118 : (C.x 118:ℤ)=3352229+96*t118 := by
    unfold t118
    clear * - h117 h118 o118
    omega
  have o119 := Nat.odd_iff.mp (C.odd 120)
  let t119 := ((C.x 119:ℤ)-628549)/96
  have e119 : (C.x 119:ℤ)=628549+96*t119 := by
    unfold t119
    clear * - h118 h119 o119
    omega
  have o120 := Nat.odd_iff.mp (C.odd 121)
  let t120 := ((C.x 120:ℤ)-117859)/12
  have e120 : (C.x 120:ℤ)=117859+12*t120 := by
    unfold t120
    clear * - h119 h120 o120
    omega
  have o121 := Nat.odd_iff.mp (C.odd 122)
  let t121 := ((C.x 121:ℤ)-176783)/12
  have e121 : (C.x 121:ℤ)=176783+12*t121 := by
    unfold t121
    clear * - h120 h121 o121
    omega
  zify at h113 h114 h115 h116 h117 h118 h119 h120
  apply wideGap t114 t117 t121
  · clear * - q114 e114; omega
  · clear * - q117 e117; omega
  · clear * - q121 e121; omega
  apply widePhase t113 t114 t115 t116 t117 t118 t119 t120 t121
  · linarith only [h113, h114, h115, e113, e114, e115, e116]
  · linarith only [h114, h115, h116, e114, e115, e116, e117]
  · linarith only [h113, h114, h115, h116, e113, e114, e115, e116, e117]
  · linarith only [h117, h118, h119, h120, e117, e118, e119, e120, e121]
  · linarith only [h118, h119, e118, e119, e120]
  · linarith only [h117, h118, h119, h120, e117, e118, e119, e120, e121]

end Collatz.R37
