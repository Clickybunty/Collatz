import CollatzFormal.Height47
import CollatzFormal.Run46
open Finset
namespace Collatz.R47
open R46
set_option maxHeartbeats 6000000

structure Strip (n : ℕ) where
  y : ℕ → ℕ
  a : ℕ → ℕ
  lo : ∀ i, n ≤ y i
  hi : ∀ i, y i < 2*n
  pos : ∀ i, 1 ≤ a i
  mul : ∀ i, 3*y i ≤ 2^a i*y (i+1)
  top : ∀ i, 20000*2^a i*y (i+1) ≤ 60001*y i

theorem Strip.leg {n : ℕ} (f : Strip n) (i d : ℕ) :
    Leg (f.y i) (f.y (i+d)) d (total f.a i d) := by
  induction d with
  | zero => constructor <;> simp [total]
  | succ d ih =>
    rw [← Nat.add_assoc,total]
    apply ih.append
    constructor
    · simpa using f.mul (i+d)
    · simpa [mul_comm 20000] using f.top (i+d)
    · exact f.pos _

def hit {n : ℕ} (f : Strip n) (i : ℕ) := 20*f.y i ≤ 21*n

theorem spliceLocal (a : ℕ → ℕ) (i d t : ℕ) :
    total a i (d+t)=total a i d+total a (i+d) t := by
  induction t with
  | zero => simp [total]
  | succ t ih => rw [← Nat.add_assoc,total,ih,total,Nat.add_assoc i,Nat.add_assoc]

theorem firstPair {n i d : ℕ} (f : Strip n) (hn : 0<n)
    (start : hit f i) (hd : 0<d) (fin : hit f (i+d))
    (gap : ∀ t, 0<t → t<d → ¬hit f (i+t)) :
    (d=12 ∧ total f.a i d=19) ∨ (d=17 ∧ total f.a i d=27) ∨
    (d=29 ∧ total f.a i d=46) := by
  unfold hit at *
  have short (t s : ℕ) (gt : 2^s ≤ 3^t)
      (lt : 21*60001^t < 20*20000^t*2^(s+1)) :
      total f.a i t=s := by
    have e := f.leg i t
    have a := (Nat.mul_le_mul_right n gt).trans
      ((Nat.mul_le_mul_left (3^t) (f.lo i)).trans e.low)
    have b := f.hi (i+t)
    have p : s≤total f.a i t := by
      by_contra! h
      have u := Nat.pow_le_pow_right (by decide : 0<2)
        (show total f.a i t+1≤s by omega)
      rw [pow_succ] at u
      nlinarith only [a,Nat.mul_le_mul_right n u,
        Nat.mul_lt_mul_of_pos_left b (by positivity : 0<2^(total f.a i t))]
    by_contra ne
    have u := Nat.pow_le_pow_right (by decide : 0<2)
      (show s+1≤total f.a i t by omega)
    have c := Nat.mul_le_mul_right (20000^t) u
    have v := Nat.mul_le_mul_left (2^(total f.a i t)*20000^t) (f.lo (i+t))
    nlinarith only [Nat.mul_lt_mul_of_pos_right lt hn,Nat.mul_le_mul_right n c,
      v,e.high,Nat.mul_le_mul_left (60001^t) start]
  have twelve := short 12 19 (by decide) (by decide +kernel)
  have miss (p : 12<d) : 21*n < 20*f.y (i+12) := by
    exact Nat.lt_of_not_ge (gap 12 (by decide) p)
  have end29 : d≤29 := by
    by_contra! h
    have l := (f.leg (i+12) 17).low
    have p := miss (by omega)
    have e := (f.leg i 29).high
    have s := spliceLocal f.a i 12 17
    rw [twelve] at s
    by_cases q : total f.a (i+12) 17 ≤ 26
    · have u := Nat.pow_le_pow_right (by decide : 0<2) q
      have v := l.trans (Nat.mul_le_mul_right _ u)
      have := f.hi (i+29)
      norm_num [Nat.add_assoc] at v
      omega
    · have u := Nat.pow_le_pow_right (by decide : 0<2)
        (show 46≤total f.a i 29 by norm_num at s; omega)
      have v := (Nat.mul_le_mul_right (f.y (i+29)) (Nat.mul_le_mul_right (20000^29) u)).trans e
      have := gap 29 (by decide) h
      norm_num at v
      omega
  obtain ⟨lo,hi⟩ := limits hn ⟨f.lo _,start⟩ ⟨f.lo _,fin⟩ (f.leg i d)
  obtain ⟨p,q⟩ := cone hd lo hi
  by_cases h : d=24
  · subst d
    have s := spliceLocal f.a i 12 12
    rw [twelve] at s
    have t : total f.a (i+12) 12=19 := by norm_num at s; omega
    have l := (f.leg (i+12) 12).low
    rw [t] at l
    norm_num [Nat.add_assoc] at l
    have := miss (by decide)
    omega
  have pr := price hd p q
  by_cases e : 8*d=5*total f.a i d+1
  · exact (pr.2.2.2 e).imp_right Or.inl
  have two : 8*d=5*total f.a i d+2 := by omega
  have tri : d=24 ∨ d=29 := by omega
  omega

def lev (N x : ℕ) := Nat.log 2 (x/N)

theorem levelBounds {N x : ℕ} (p : 0<N) (l : N≤x) :
    2^lev N x*N≤x ∧ x<2^(lev N x+1)*N := by
  have a : 0<x/N := Nat.div_pos l p
  exact ⟨(Nat.le_div_iff_mul_le p).mp (Nat.pow_log_le_self _ a.ne'),
    (Nat.div_lt_iff_lt_mul p).mp (Nat.lt_pow_succ_log_self (by decide : 1<2) _)⟩

theorem normalize {w : Word} (C : Cycle w) {N : ℕ}
    (big : 20000≤N) (mn : ∀ i,N≤C.x i) :
    ∃ (M : ℕ) (f : Strip (2^M*N)),
      (∀ i, f.y (i+w.k)=f.y i) ∧
      (∀ i, f.y i*2^lev N (C.x i)=2^M*C.x i) ∧
      (∀ i, f.a i+lev N (C.x i)=w.a i+lev N (C.x (i+1))) ∧
      (∀ i, N*2^f.a i*f.y (i+1)≤(3*N+1)*f.y i) := by
  have pn : 0<N := by omega
  let h (i : ℕ) := lev N (C.x i)
  obtain ⟨j,_,hj⟩ := exists_max_image (range w.k) h
    ⟨0,mem_range.mpr (by have := w.len;omega)⟩
  let M := h j
  have bound (i : ℕ) : h i≤M := by
    have := hj (i%w.k) (mem_range.mpr (Nat.mod_lt i (by have := w.len;omega)))
    unfold h at *
    rw [periodic C.per] at this
    exact this
  let y (i : ℕ) := 2^(M-h i)*C.x i
  have sc (i : ℕ) : y i*2^h i=2^M*C.x i := by
    unfold y
    rw [mul_right_comm,← pow_add,Nat.sub_add_cancel (bound i)]
  have l (i : ℕ) : 2^M*N≤y i := by
    have a := Nat.mul_le_mul_left (2^(M-h i)) (levelBounds pn (mn i)).1
    change 2^(M-h i)*(2^h i*N) ≤ y i at a
    rwa [← mul_assoc,← pow_add,Nat.sub_add_cancel (bound i)] at a
  have u (i : ℕ) : y i<2*(2^M*N) := by
    have a := Nat.mul_lt_mul_of_pos_left (levelBounds pn (mn i)).2
      (by positivity : 0<2^(M-h i))
    change y i<2^(M-h i)*(2^(h i+1)*N) at a
    rwa [← mul_assoc,← pow_add,← Nat.add_assoc,Nat.sub_add_cancel (bound i),
      pow_succ',mul_assoc] at a
  have raw (i : ℕ) :
      2^(w.a i+h (i+1))*y (i+1)=2^h i*(3*y i)+2^M := by
    rw [pow_add,mul_assoc,mul_comm (2^h (i+1)),sc,mul_left_comm,C.step]
    nlinarith only [sc i]
  have gt (i : ℕ) : h i < w.a i+h (i+1) := by
    by_contra! h'
    have r := Nat.mul_le_mul_right (y (i+1)) (Nat.pow_le_pow_right (by decide : 0<2) h')
    rw [raw] at r
    have s := Nat.mul_lt_mul_of_pos_left ((u (i+1)).trans_le (Nat.mul_le_mul_left 2 (l i)))
      (by positivity : 0<2^h i)
    exact (Nat.not_lt_of_ge ((Nat.mul_le_mul_left (2^h i) (show 2*y i≤3*y i by omega)).trans (Nat.le_add_right _ _))) (r.trans_lt s)
  let a (i : ℕ) := w.a i+h (i+1)-h i
  have eq (i : ℕ) : a i+h i=w.a i+h (i+1) := Nat.sub_add_cancel (gt i).le
  have r (i : ℕ) : 2^h i*(2^a i*y (i+1))=2^h i*(3*y i)+2^M := by
    rw [← mul_assoc,mul_comm (2^h i),← pow_add,eq,raw]
  have low (i : ℕ) : 3*y i ≤ 2^a i*y (i+1) := by
    apply Nat.le_of_mul_le_mul_left _ (by positivity : 0<2^h i)
    rw [r];exact Nat.le_add_right _ _
  have upper (i B : ℕ) (hb : B≤N) : B*2^a i*y (i+1)≤(3*B+1)*y i := by
    apply Nat.le_of_mul_le_mul_left _ (by positivity : 0<2^h i)
    have t := Nat.mul_le_mul_left (2^M) (hb.trans (mn i))
    rw [← sc] at t
    nlinarith only [Nat.mul_le_mul_left B (r i).le,t]
  refine ⟨M,⟨y,a,l,u,fun i => by have := gt i;unfold a;omega,low,
      fun i => by simpa using upper i 20000 big⟩,?_,sc,eq,fun i => upper i N le_rfl⟩
  intro i
  change y (i+w.k)=y i
  unfold y h
  rw [C.per]

end Collatz.R47
